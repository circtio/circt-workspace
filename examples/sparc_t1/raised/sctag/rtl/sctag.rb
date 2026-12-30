# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# design/sys/iop/sctag/rtl/sctag.v:6 (fixed configuration)
class Sctag < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag"
  end

  input :phase_10ps
  output :sctag_cpx_req_cq, width: 8
  output :sctag_cpx_atom_cq
  output :sctag_cpx_data_ca, width: 145
  output :sctag_pcx_stall_pq
  output :sctag_jbi_por_req
  output :sctag_scdata_way_sel_c2, width: 12
  output :sctag_scdata_rd_wr_c2
  output :sctag_scdata_set_c2, width: 10
  output :sctag_scdata_col_offset_c2, width: 4
  output :sctag_scdata_word_en_c2, width: 16
  output :sctag_scdata_fbrd_c3
  output :sctag_scdata_fb_hit_c3
  output :sctag_scdata_stdecc_c2, width: 78
  output :sctag_scbuf_stdecc_c3, width: 78
  output :sctag_scbuf_fbrd_en_c3
  output :sctag_scbuf_fbrd_wl_c3, width: 3
  output :sctag_scbuf_fbwr_wen_r2, width: 16
  output :sctag_scbuf_fbwr_wl_r2, width: 3
  output :sctag_scbuf_fbd_stdatasel_c3
  output :sctag_scbuf_wbwr_wen_c6, width: 4
  output :sctag_scbuf_wbwr_wl_c6, width: 3
  output :sctag_scbuf_wbrd_en_r0
  output :sctag_scbuf_wbrd_wl_r0, width: 3
  output :sctag_scbuf_ev_dword_r0, width: 3
  output :sctag_scbuf_evict_en_r0
  output :sctag_scbuf_rdma_wren_s2, width: 16
  output :sctag_scbuf_rdma_wrwl_s2, width: 2
  output :sctag_scbuf_rdma_rdwl_r0, width: 2
  output :sctag_scbuf_rdma_rden_r0
  output :sctag_scbuf_ctag_en_c7
  output :sctag_scbuf_ctag_c7, width: 15
  output :sctag_scbuf_word_c7, width: 4
  output :sctag_scbuf_req_en_c7
  output :sctag_scbuf_word_vld_c7
  output :sctag_dram_rd_req
  output :sctag_dram_rd_dummy_req
  output :sctag_dram_rd_req_id, width: 3
  output :sctag_dram_addr, width: 35
  output :sctag_dram_wr_req
  output :sctag_jbi_iq_dequeue
  output :sctag_jbi_wib_dequeue
  output :sctag_dbgbus_out, width: 41
  output :sctag_clk_tr
  output :sctag_ctu_mbistdone
  output :sctag_ctu_mbisterr
  output :sctag_ctu_scanout
  output :sctag_scbuf_scanout
  output :sctag_efc_fuse_data
  input :pcx_sctag_data_rdy_px1
  input :pcx_sctag_data_px2, width: 124
  input :pcx_sctag_atm_px1
  input :cpx_sctag_grant_cx, width: 8
  input :scdata_sctag_decc_c6, width: 156
  input :scbuf_sctag_ev_uerr_r5
  input :scbuf_sctag_ev_cerr_r5
  input :scbuf_sctag_rdma_uerr_c10
  input :scbuf_sctag_rdma_cerr_c10
  input :dram_sctag_rd_ack
  input :dram_sctag_wr_ack
  input :dram_sctag_chunk_id_r0, width: 2
  input :dram_sctag_data_vld_r0
  input :dram_sctag_rd_req_id_r0, width: 3
  input :dram_sctag_secc_err_r2
  input :dram_sctag_mecc_err_r2
  input :dram_sctag_scb_mecc_err
  input :dram_sctag_scb_secc_err
  input :jbi_sctag_req_vld
  input :jbi_sctag_req, width: 32
  input :arst_l
  input :grst_l
  input :adbginit_l
  input :gdbginit_l
  input :cluster_cken
  input :cmp_gclk
  input :global_shift_enable
  input :ctu_sctag_mbisten
  input :ctu_sctag_scanin
  input :scdata_sctag_scanout
  input :ctu_tst_macrotest
  input :ctu_tst_pre_grst_l
  input :ctu_tst_scan_disable
  input :ctu_tst_scanmode
  input :ctu_tst_short_chain
  input :efc_sctag_fuse_clk1
  input :efc_sctag_fuse_clk2
  input :efc_sctag_fuse_ashift
  input :efc_sctag_fuse_dshift
  input :efc_sctag_fuse_data

  wire :mux_drive_disable
  wire :areset_l_0_buf_f
  wire :areset_l_1_buf_f
  wire :scan_enable_0_buf_f
  wire :scan_enable_1_buf_f
  wire :sehold_0_buf_f
  wire :sehold_1_buf_f
  wire :mux_drive_disable_0_buf_f
  wire :mux_drive_disable_1_buf_f
  wire :mem_write_disable_0_buf_f
  wire :mem_write_disable_1_buf_f
  wire :areset_l_0_buf_c
  wire :areset_l_1_buf_c
  wire :scan_enable_0_buf_c
  wire :scan_enable_1_buf_c
  wire :sehold_0_buf_c
  wire :sehold_1_buf_c
  wire :mux_drive_disable_0_buf_c
  wire :mux_drive_disable_1_buf_c
  wire :mem_write_disable_0_buf_c
  wire :mem_write_disable_1_buf_c
  wire :areset_l_0_buf_d
  wire :scan_enable_0_buf_d
  wire :sehold_0_buf_d
  wire :sehold_1_buf_d
  wire :mux_drive_disable_0_buf_d
  wire :mem_write_disable_0_buf_d
  wire :areset_l_0_buf_b
  wire :areset_l_1_buf_b
  wire :scan_enable_0_buf_b
  wire :scan_enable_1_buf_b
  wire :sehold_0_buf_b
  wire :sehold_1_buf_b
  wire :mux_drive_disable_0_buf_b
  wire :mux_drive_disable_1_buf_b
  wire :mem_write_disable_0_buf_b
  wire :mem_write_disable_1_buf_b
  wire :areset_l_0_buf_a
  wire :areset_l_1_buf_a
  wire :scan_enable_0_buf_a
  wire :scan_enable_1_buf_a
  wire :sehold_0_buf_a
  wire :sehold_1_buf_a
  wire :mux_drive_disable_0_buf_a
  wire :mux_drive_disable_1_buf_a
  wire :mem_write_disable_0_buf_a
  wire :mem_write_disable_1_buf_a
  wire :areset_l_0_buf_g
  wire :areset_l_1_buf_g
  wire :greset_l_0_buf_g
  wire :scan_enable_0_buf_g
  wire :scan_enable_1_buf_g
  wire :sehold_0_buf_g
  wire :sehold_1_buf_g
  wire :mux_drive_disable_0_buf_g
  wire :mux_drive_disable_1_buf_g
  wire :mem_write_disable_0_buf_g
  wire :mem_write_disable_1_buf_g
  wire :areset_l_0_buf_h
  wire :areset_l_1_buf_h
  wire :scan_enable_0_buf_h
  wire :scan_enable_1_buf_h
  wire :sehold_0_buf_h
  wire :sehold_1_buf_h
  wire :mux_drive_disable_0_buf_h
  wire :mux_drive_disable_1_buf_h
  wire :mem_write_disable_0_buf_h
  wire :mem_write_disable_1_buf_h
  wire :greset_l_0_buf_h
  wire :areset_l_0_buf_i
  wire :areset_l_1_buf_i
  wire :scan_enable_0_buf_i
  wire :scan_enable_1_buf_i
  wire :sehold_0_buf_i
  wire :sehold_1_buf_i
  wire :mux_drive_disable_0_buf_i
  wire :mux_drive_disable_1_buf_i
  wire :mem_write_disable_0_buf_i
  wire :mem_write_disable_1_buf_i
  wire :greset_l_0_buf_i
  wire :areset_l_0_buf_j
  wire :areset_l_1_buf_j
  wire :scan_enable_0_buf_j
  wire :scan_enable_1_buf_j
  wire :sehold_0_buf_j
  wire :sehold_1_buf_j
  wire :mux_drive_disable_0_buf_j
  wire :mux_drive_disable_1_buf_j
  wire :mem_write_disable_0_buf_j
  wire :mem_write_disable_1_buf_j
  wire :greset_l_0_buf_j
  wire :areset_l_0_buf_k
  wire :areset_l_1_buf_k
  wire :scan_enable_0_buf_k
  wire :scan_enable_1_buf_k
  wire :sehold_0_buf_k
  wire :sehold_1_buf_k
  wire :mux_drive_disable_0_buf_k
  wire :mux_drive_disable_1_buf_k
  wire :mem_write_disable_0_buf_k
  wire :mem_write_disable_1_buf_k
  wire :greset_l_0_buf_k
  wire :areset_l_0_buf_l
  wire :areset_l_1_buf_l
  wire :scan_enable_0_buf_l
  wire :scan_enable_1_buf_l
  wire :sehold_0_buf_l
  wire :sehold_1_buf_l
  wire :mux_drive_disable_0_buf_l
  wire :mux_drive_disable_1_buf_l
  wire :mem_write_disable_0_buf_l
  wire :mem_write_disable_1_buf_l
  wire :greset_l_0_buf_l
  wire :areset_l_0_buf_m
  wire :areset_l_1_buf_m
  wire :scan_enable_0_buf_m
  wire :scan_enable_1_buf_m
  wire :sehold_0_buf_m
  wire :sehold_1_buf_m
  wire :mux_drive_disable_0_buf_m
  wire :mux_drive_disable_1_buf_m
  wire :mem_write_disable_0_buf_m
  wire :mem_write_disable_1_buf_m
  wire :areset_l_0_buf_n
  wire :areset_l_1_buf_n
  wire :scan_enable_0_buf_n
  wire :scan_enable_1_buf_n
  wire :sehold_0_buf_n
  wire :sehold_1_buf_n
  wire :mux_drive_disable_0_buf_n
  wire :mux_drive_disable_1_buf_n
  wire :mem_write_disable_0_buf_n
  wire :mem_write_disable_1_buf_n
  wire :cluster_grst_l
  wire :testmode_l
  wire :mem_write_disable
  wire :sehold
  wire :se
  wire :scanin_buf
  wire :mbdata_wr_en_c8_minbuf
  wire :mbctl_mbentry_c8_minbuf, width: 4
  wire :mbctl_tecc_c8_minbuf
  wire :mbctl_dep_c8_minbuf
  wire :mbctl_evict_c8_minbuf
  wire :mbdata_ecc_minbuf, width: 6
  wire :scannet_0
  wire :scannet_1
  wire :scannet_2
  wire :scannet_3
  wire :scannet_4
  wire :scannet_5
  wire :scannet_6
  wire :scannet_7
  wire :scannet_8
  wire :scannet_9
  wire :scannet_10
  wire :scannet_11
  wire :scannet_12
  wire :scannet_13
  wire :scannet_14
  wire :scannet_15
  wire :scannet_16
  wire :scannet_17
  wire :scannet_18
  wire :scannet_19
  wire :scannet_20
  wire :scannet_21
  wire :scannet_22
  wire :scannet_23
  wire :scannet_24
  wire :scannet_25
  wire :scannet_26
  wire :scannet_27
  wire :scannet_28
  wire :scannet_29
  wire :scannet_30
  wire :scannet_31
  wire :scannet_32
  wire :scannet_33
  wire :scannet_34
  wire :scannet_35
  wire :scannet_36
  wire :scannet_37
  wire :scannet_38
  wire :scannet_39
  wire :scannet_40
  wire :scannet_41
  wire :scannet_42
  wire :scannet_43
  wire :scannet_44
  wire :scannet_45
  wire :scannet_46
  wire :scannet_47
  wire :scannet_48
  wire :scannet_49
  wire :scannet_50
  wire :scannet_51
  wire :scannet_52
  wire :scannet_53
  wire :scannet_54
  wire :scannet_55
  wire :scannet_56
  wire :scannet_57
  wire :scannet_58
  wire :scannet_59
  wire :scannet_60
  wire :scannet_61
  wire :scannet_62
  wire :scannet_63
  wire :scannet_64
  wire :scannet_65
  wire :scannet_66
  wire :scannet_67
  wire :scannet_68
  wire :scannet_69
  wire :scannet_70
  wire :scannet_71
  wire :scannet_72
  wire :scannet_73
  wire :scannet_74
  wire :scannet_75
  wire :scannet_76
  wire :scannet_77
  wire :scannet_78
  wire :scannet_79
  wire :scannet_80
  wire :scannet_81
  wire :scannet_82
  wire :scannet_83
  wire :scannet_84
  wire :scannet_85
  wire :scannet_86
  wire :scannet_87
  wire :scannet_88
  wire :scannet_89
  wire :scannet_90
  wire :scannet_91
  wire :scannet_92
  wire :scannet_93
  wire :scannet_94
  wire :scannet_95
  wire :scannet_96
  wire :scannet_97
  wire :scannet_98
  wire :scannet_99
  wire :scannet_100
  wire :scannet_101
  wire :scannet_102
  wire :scannet_103
  wire :scannet_104
  wire :scannet_105
  wire :scannet_106
  wire :scannet_107
  wire :scannet_108
  wire :scannet_109
  wire :scannet_109_buf
  wire :scannet_110
  wire :scannet_86_a
  wire :scannet_92_a
  wire :scannet_86_d3
  wire :scannet_86_d2
  wire :scannet_86_d1
  wire :cluster_grst_l_buf_g
  wire :cluster_grst_l_buf_i
  wire :cluster_grst_l_buf_h
  wire :cluster_grst_l_buf_j
  wire :cluster_grst_l_buf_l
  wire :cluster_grst_l_buf_k
  wire :dbginit_l
  wire :global_shift_enable_buf1
  wire :ctu_tst_scan_disable_buf1
  wire :ctu_tst_scanmode_buf1
  wire :ctu_tst_macrotest_buf1
  wire :ctu_tst_short_chain_buf1
  wire :ctu_sctag_mbisten_buf1
  wire :ctu_tst_pre_grst_l_buf1
  wire :ctu_sctag_scanin_buf1
  wire :sctag_ctu_mbisterr_prev
  wire :sctag_ctu_mbistdone_prev
  wire :sctag_ctu_scanout_prev
  wire :csr_bist_read_data, width: 11
  wire :ic_cam_en_row0, width: 4
  wire :ic_cam_en_row1, width: 4
  wire :ic_cam_en_row2, width: 4
  wire :ic_cam_en_row3, width: 4
  wire :ic_rd_en_row0, width: 4
  wire :ic_rd_en_row1, width: 4
  wire :ic_rd_en_row2, width: 4
  wire :ic_rd_en_row3, width: 4
  wire :ic_wr_en_row0, width: 4
  wire :ic_wr_en_row1, width: 4
  wire :ic_wr_en_row2, width: 4
  wire :ic_wr_en_row3, width: 4
  wire :ic_lkup_en_c4_buf_row0, width: 4
  wire :ic_lkup_en_c4_buf_row1, width: 4
  wire :ic_lkup_en_c4_buf_row2, width: 4
  wire :ic_lkup_en_c4_buf_row3, width: 4
  wire :ic_rw_dec_c4_buf_row0, width: 4
  wire :ic_rw_dec_c4_buf_row1, width: 4
  wire :ic_rw_dec_c4_buf_row2, width: 4
  wire :ic_rw_dec_c4_buf_row3, width: 4
  wire :dc_cam_en_row0, width: 4
  wire :dc_cam_en_row1, width: 4
  wire :dc_cam_en_row2, width: 4
  wire :dc_cam_en_row3, width: 4
  wire :dc_rd_en_row0, width: 4
  wire :dc_rd_en_row1, width: 4
  wire :dc_rd_en_row2, width: 4
  wire :dc_rd_en_row3, width: 4
  wire :dc_wr_en_row0, width: 4
  wire :dc_wr_en_row1, width: 4
  wire :dc_wr_en_row2, width: 4
  wire :dc_wr_en_row3, width: 4
  wire :dc_lkup_en_c4_buf_row0, width: 4
  wire :dc_lkup_en_c4_buf_row1, width: 4
  wire :dc_lkup_en_c4_buf_row2, width: 4
  wire :dc_lkup_en_c4_buf_row3, width: 4
  wire :dc_rw_dec_c4_buf_row0, width: 4
  wire :dc_rw_dec_c4_buf_row1, width: 4
  wire :dc_rw_dec_c4_buf_row2, width: 4
  wire :dc_rw_dec_c4_buf_row3, width: 4
  wire :csr_bist_wr_data_c8, width: 7
  wire :rclk
  wire :arbdata_wr_data_c2, width: 34
  wire :vuad_dp_diag_data_c7_buf, width: 26
  wire :write_data_top, width: 52
  wire :write_data_bottom, width: 52
  wire :arbdp_dbg_addr_c3, width: 4
  wire :arbctl_mb_camen_px2
  wire :arbdp_cam_addr_px2, width: 40
  wire :arbctl_inst_vld_c1
  wire :parity_c4, width: 4
  wire :snpq_arbdp_inst_px2, width: 22
  wire :arbdp_inst_c8, width: 23
  wire :fbctl_buf_rd_en
  wire :fbctl_fbtag_rd_ptr, width: 8
  wire :fbctl_fbtag_wr_en
  wire :fbctl_fbtag_wr_ptr, width: 8
  wire :iq_array_rd_en
  wire :iq_array_rd_wl, width: 4
  wire :iq_array_wr_en
  wire :iq_array_wr_wl, width: 4
  wire :mb_write_wl, width: 16
  wire :mbctl_dep_c8
  wire :mbctl_evict_c8
  wire :mbctl_mbentry_c8, width: 4
  wire :mbctl_tecc_c8
  wire :mbdata_inst_data_c8, width: 64
  wire :mbdata_inst_tecc_c8, width: 6
  wire :mbtag_wr_en_c2
  wire :mb_read_wl, width: 16
  wire :mb_data_write_wl, width: 16
  wire :mbdata_wr_en_c8
  wire :oq_array_data_in, width: 145
  wire :oqarray_rd_en
  wire :oqarray_rd_ptr, width: 4
  wire :oqarray_wr_en
  wire :oqarray_wr_ptr, width: 4
  wire :rdma_read_data, width: 40
  wire :wb_read_data, width: 40
  wire :fb_cam_match, width: 16
  wire :fb_read_data, width: 40
  wire :iqdp_iqarray_data_in, width: 125
  wire :iq_array_rd_data_c1, width: 160
  wire :mb_cam_match, width: 16
  wire :mb_cam_match_idx, width: 16
  wire :mb_read_data, width: 40
  wire :oq_array_data_out, width: 160
  wire :wb_cam_match_c2, width: 16
  wire :rdmat_cam_match_c2, width: 16
  wire :rdmat_wr_wl_s2, width: 4
  wire :rdmatag_wr_addr_s2, width: 34
  wire :rdmatag_wr_en_s2
  wire :rdmat_read_wl, width: 4
  wire :rdmat_read_en
  wire :ic_cam_hit, width: 128
  wire :ic_inval_vld_c7
  wire :dc_cam_hit, width: 128
  wire :dc_inval_vld_c7
  wire :mbist_start
  wire :mbist_userdata_mode
  wire :mbist_bisi_mode
  wire :mbist_loop_mode
  wire :mbist_loop_on_address
  wire :mbist_stop_on_fail
  wire :mbist_done
  wire :mbist_l2vuad_fail
  wire :mbist_l2tag_fail
  wire :mbist_l2data_fail
  wire :mb_data_write_wl_9_rep1
  wire :mb_data_write_wl_1_rep1
  wire :mbctl_buf_rd_en_rep1
  wire :mb_write_wl_15_rep1
  wire :mb_write_wl_12_rep1
  wire :mb_write_wl_11_rep1
  wire :mb_write_wl_7_rep1
  wire :mb_write_wl_6_rep1
  wire :tagctl_nonmem_comp_c6_rep1
  wire :tagctl_rdma_wr_comp_c4_rep1
  wire :fbctl_fbtag_rd_ptr_5_rep1
  wire :wb_read_wl_3_rep1
  wire :wb_read_wl_7_rep1
  wire :scannet_92_a_rep1
  wire :adbginit_l_rep1
  wire :lkup_row_addr_icd_c3, width: 3
  wire :lkup_row_addr_dcd_c3, width: 3
  wire :tagdp_lkup_addr_c4, width: 30
  wire :mb_write_addr, width: 40
  wire :lkup_addr_c1, width: 32
  wire :wb_read_en
  wire :wb_read_wl, width: 8
  wire :wb_write_addr, width: 40
  wire :wbtag_write_en_c4
  wire :wbtag_write_wl_c4, width: 8
  wire :retdp_data_c6_tmp, width: 128
  wire :retdp_ecc_c6_tmp, width: 28
  wire :retdp_data_c7_buf, width: 128
  wire :retdp_ecc_c7_buf, width: 28
  wire :retdp_data_c7, width: 128
  wire :retdp_ecc_c7, width: 28
  wire :sctag_fuse_data
  wire :evict_vld_c2_buf1
  wire :evict_vld_c2_buf2
  wire :evict_vld_c2_buf3
  wire :mbctl_buf_rd_en_buf
  wire :mbdata_wr_en_c8_buf
  wire :mb_data_write_wl_buf, width: 16
  wire :mb_read_wl_buf, width: 16
  wire :mbctl_buf_rd_en
  wire :alloc_rd_parity_c2
  wire :alloc_rst_cond_c3
  wire :alloc_set_cond_c3
  wire :alt_tagctl_miss_unqual_c3
  wire :arbaddr_addr22_c2
  wire :arbaddr_idx_c3, width: 10
  wire :arbaddrdp_addr2_c8
  wire :arbctl_acc_ua_c2
  wire :arbctl_acc_vd_c2
  wire :arbctl_coloff_inst_vld_c2
  wire :arbctl_csr_rd_en_c3
  wire :arbctl_csr_rd_en_c7
  wire :arbctl_csr_st_c2
  wire :arbctl_csr_wr_en_c3
  wire :arbctl_csr_wr_en_c7
  wire :arbctl_data_diag_st_c2
  wire :arbctl_data_ecc_active_c3
  wire :arbctl_dbgdp_inst_vld_c3
  wire :arbctl_dbginit_l
  wire :arbctl_dc_rd_en_c3
  wire :arbctl_dc_wr_en_c3
  wire :arbctl_decc_data_sel_c9
  wire :arbctl_diag_complete_c3
  wire :arbctl_dir_panel_dcd_c3, width: 5
  wire :arbctl_dir_panel_icd_c3, width: 5
  wire :arbctl_dir_vld_c3_l
  wire :arbctl_dir_wr_en_c4
  wire :arbctl_evict_c3
  wire :arbctl_evict_c4
  wire :arbctl_evict_c5
  wire :arbctl_evict_tecc_vld_c2
  wire :arbctl_fbctl_fbsel_c1
  wire :arbctl_fbctl_hit_off_c1
  wire :arbctl_fbctl_inst_vld_c2
  wire :arbctl_fill_vld_c2
  wire :arbctl_ic_rd_en_c3
  wire :arbctl_ic_wr_en_c3
  wire :arbctl_imiss_hit_c10
  wire :arbctl_imiss_hit_c4
  wire :arbctl_imiss_vld_c2
  wire :arbctl_inst_diag_c1
  wire :arbctl_inst_diag_c2
  wire :arbctl_inst_l2data_vld_c6
  wire :arbctl_inst_l2tag_vld_c6
  wire :arbctl_inst_l2vuad_vld_c3
  wire :arbctl_inst_l2vuad_vld_c6
  wire :arbctl_inst_vld_c2
  wire :arbctl_inval_inst_c2
  wire :arbctl_inval_mask_dcd_c3, width: 8
  wire :arbctl_inval_mask_icd_c3, width: 8
  wire :arbctl_iqsel_px2
  wire :arbctl_l2tag_vld_c4
  wire :arbctl_lkup_bank_ena_dcd_c3, width: 4
  wire :arbctl_lkup_bank_ena_icd_c3, width: 4
  wire :arbctl_mbctl_cas1_hit_c8
  wire :arbctl_mbctl_ctrue_c9
  wire :arbctl_mbctl_hit_off_c1
  wire :arbctl_mbctl_inst_vld_c2
  wire :arbctl_mbctl_inval_inst_c2
  wire :arbctl_mbctl_mbsel_c1
  wire :arbctl_normal_tagacc_c2
  wire :arbctl_pst_ctrue_en_c8
  wire :arbctl_rdwr_inst_vld_c2
  wire :arbctl_snpsel_c1
  wire :arbctl_tag_rd_px2
  wire :arbctl_tag_rd_px2_buf
  wire :arbctl_tag_way_px2, width: 12
  wire :arbctl_tag_way_px2_buf, width: 12
  wire :arbctl_tag_wr_px2
  wire :arbctl_tag_wr_px2_buf
  wire :arbctl_tagctl_inst_vld_c2
  wire :arbctl_tagctl_pst_with_ctrue_c1
  wire :arbctl_tagdp_perr_vld_c2
  wire :arbctl_tagdp_tecc_c2
  wire :arbctl_tecc_c2
  wire :arbctl_tecc_way_c2, width: 4
  wire :arbctl_vuad_acc_px2
  wire :arbctl_vuad_idx2_sel_px2_n
  wire :arbctl_waysel_gate_c2
  wire :arbctl_waysel_inst_vld_c2
  wire :arbctl_wbctl_hit_off_c1
  wire :arbctl_wbctl_inst_vld_c2
  wire :arbctl_wr_dc_dir_entry_c3, width: 5
  wire :arbctl_wr_ic_dir_entry_c3, width: 5
  wire :arbdec_ctag_c6, width: 15
  wire :arbdec_dbgdp_inst_c3, width: 9
  wire :arbdp_addr11to8_c3, width: 4
  wire :arbdp_addr22_c7
  wire :arbdp_addr3to2_c1, width: 2
  wire :arbdp_addr5to4_c1, width: 2
  wire :arbdp_addr5to4_c2, width: 2
  wire :arbdp_addr5to4_c3, width: 2
  wire :arbdp_addr_c1c2comp_c1
  wire :arbdp_addr_c1c3comp_c1
  wire :arbdp_addr_start_c2
  wire :arbdp_async_bit_c8
  wire :arbdp_byte_addr_c6, width: 2
  wire :arbdp_cpuid_c3, width: 3
  wire :arbdp_cpuid_c4, width: 3
  wire :arbdp_cpuid_c5, width: 3
  wire :arbdp_cpuid_c6, width: 3
  wire :arbdp_csr_addr_c9, width: 36
  wire :arbdp_diag_wr_way_c2, width: 4
  wire :arbdp_dir_wr_par_c3
  wire :arbdp_dword_st_c2
  wire :arbdp_evict_c1
  wire :arbdp_inst_bufid1_c1
  wire :arbdp_inst_bufidhi_c1
  wire :arbdp_inst_bufidlo_c2
  wire :arbdp_inst_byte_addr_c7, width: 3
  wire :arbdp_inst_cpuid_c7, width: 3
  wire :arbdp_inst_ctrue_c1
  wire :arbdp_inst_dep_c2
  wire :arbdp_inst_fb_c1
  wire :arbdp_inst_fb_c2
  wire :arbdp_inst_fb_c3
  wire :arbdp_inst_l1way_c7, width: 2
  wire :arbdp_inst_mb_c1
  wire :arbdp_inst_mb_c2
  wire :arbdp_inst_mb_c3
  wire :arbdp_inst_mb_entry_c1, width: 4
  wire :arbdp_inst_nc_c1
  wire :arbdp_inst_nc_c3
  wire :arbdp_inst_nc_c7
  wire :arbdp_inst_rqtyp_c1, width: 5
  wire :arbdp_inst_rqtyp_c2, width: 5
  wire :arbdp_inst_rqtyp_c6, width: 5
  wire :arbdp_inst_rsvd_c1
  wire :arbdp_inst_size_c1, width: 3
  wire :arbdp_inst_size_c7, width: 3
  wire :arbdp_inst_tecc_c3
  wire :arbdp_inst_tid_c7, width: 2
  wire :arbdp_inst_way_c1, width: 4
  wire :arbdp_inst_way_c2, width: 4
  wire :arbdp_inst_way_c3, width: 4
  wire :arbdp_int_bcast_c5
  wire :arbdp_ioaddr_c1, width: 8
  wire :arbdp_l1way_c3, width: 2
  wire :arbdp_line_addr_c7, width: 2
  wire :arbdp_mbctl_pst_no_ctrue_c2
  wire :arbdp_new_addr5to4_px2, width: 2
  wire :arbdp_oqdp_int_ret_c7, width: 18
  wire :arbdp_oqdp_l1_index_c7, width: 6
  wire :arbdp_poison_c1
  wire :arbdp_pst_with_ctrue_c2
  wire :arbdp_rdma_entry_c3, width: 2
  wire :arbdp_rdma_inst_c1
  wire :arbdp_rdma_inst_c2
  wire :arbdp_rdmatctl_addr_c6, width: 4
  wire :arbdp_store_data_c2, width: 78
  wire :arbdp_store_data_c2_buf, width: 78
  wire :arbdp_tag_idx_px2, width: 10
  wire :arbdp_tag_idx_px2_buf, width: 10
  wire :arbdp_tagctl_pst_no_ctrue_c2
  wire :arbdp_tagdata_px2, width: 22
  wire :arbdp_tecc_c1
  wire :arbdp_tecc_inst_mb_c8
  wire :arbdp_vuad_idx1_px2, width: 10
  wire :arbdp_vuad_idx2_px2, width: 10
  wire :arbdp_vuadctl_pst_no_ctrue_c2
  wire :arbdp_waddr_c6, width: 2
  wire :arbdp_word_addr_c1, width: 2
  wire :arbdp_word_addr_c6, width: 3
  wire :atm_inst_ack_c7
  wire :atomic_req_c3
  wire :bist_or_diag_acc_c1
  wire :bist_vuad_index, width: 10
  wire :bist_vuad_vd
  wire :bist_vuad_wr_data, width: 8
  wire :bist_vuad_write
  wire :bistordiag_ua_data, width: 26
  wire :bistordiag_vd_data, width: 26
  wire :bistordiag_wr_ua_c4
  wire :bistordiag_wr_vd_c4
  wire :c1_addr_eq_wb_c4
  wire :cerr_ack_tmp_c4
  wire :check0_c7, width: 6
  wire :check1_c7, width: 6
  wire :check2_c7, width: 6
  wire :check3_c7, width: 6
  wire :csr_addr_wr_en
  wire :csr_async_wr_en
  wire :csr_bist_wr_en_c8
  wire :csr_ctl_wr_en_c8
  wire :csr_dbginit_l
  wire :csr_erren_wr_en_c8
  wire :csr_errinj_wr_en_c8
  wire :csr_errstate_wr_en_c8
  wire :csr_fbctl_l2off
  wire :csr_fbctl_scrub_ready
  wire :csr_inst_wr_data_c8, width: 64
  wire :csr_mbctl_l2off
  wire :csr_rd_data_c8, width: 64
  wire :csr_rd_mux1_sel_c7, width: 4
  wire :csr_rd_mux2_sel_c7
  wire :csr_rd_mux3_sel_c7, width: 2
  wire :csr_synd_wr_en
  wire :csr_tagctl_l2off
  wire :csr_tid_wr_en
  wire :csr_vuad_l2off
  wire :csr_wbctl_l2off
  wire :csr_wr_dirpinj_en
  wire :data_ecc_active_c3
  wire :data_ecc_idx, width: 10
  wire :data_ecc_idx_en
  wire :data_ecc_idx_reset
  wire :data_in_h_r0, width: 108
  wire :data_in_h_r1, width: 108
  wire :data_in_h_r10, width: 108
  wire :data_in_h_r11, width: 108
  wire :data_in_h_r12, width: 108
  wire :data_in_h_r13, width: 108
  wire :data_in_h_r14, width: 108
  wire :data_in_h_r15, width: 108
  wire :data_in_h_r2, width: 108
  wire :data_in_h_r3, width: 108
  wire :data_in_h_r4, width: 108
  wire :data_in_h_r5, width: 108
  wire :data_in_h_r6, width: 108
  wire :data_in_h_r7, width: 108
  wire :data_in_h_r8, width: 108
  wire :data_in_h_r9, width: 108
  wire :data_out_col_r0, width: 26
  wire :data_out_col_r10, width: 26
  wire :data_out_col_r12, width: 26
  wire :data_out_col_r14, width: 26
  wire :data_out_col_r2, width: 26
  wire :data_out_col_r4, width: 26
  wire :data_out_col_r6, width: 26
  wire :data_out_col_r8, width: 26
  wire :dc_dir_clear_c4
  wire :dc_dir_clear_c4_buf_row0
  wire :dc_dir_clear_c4_buf_row2
  wire :dc_inv_mask_0145, width: 8
  wire :dc_inv_mask_2367, width: 8
  wire :dc_inv_mask_89cd, width: 8
  wire :dc_inv_mask_abef, width: 8
  wire :dc_inv_mask_c4_buf_row0, width: 8
  wire :dc_inv_mask_c4_buf_row2, width: 8
  wire :dc_lkup_panel_dec_c4, width: 4
  wire :dc_lkup_row_dec_c4, width: 4
  wire :dc_lkup_wr_data_c4_row0, width: 33
  wire :dc_lkup_wr_data_c4_row2, width: 33
  wire :dc_parity_in, width: 3
  wire :dc_parity_out, width: 4
  wire :dc_rd_data04_row0, width: 32
  wire :dc_rd_data04_row1, width: 32
  wire :dc_rd_data15_row0, width: 32
  wire :dc_rd_data15_row1, width: 32
  wire :dc_rd_data26_row0, width: 32
  wire :dc_rd_data26_row1, width: 32
  wire :dc_rd_data37_row0, width: 32
  wire :dc_rd_data37_row1, width: 32
  wire :dc_rd_data8c_row2, width: 32
  wire :dc_rd_data8c_row3, width: 32
  wire :dc_rd_data9d_row2, width: 32
  wire :dc_rd_data9d_row3, width: 32
  wire :dc_rd_data_sel_0
  wire :dc_rd_data_sel_04
  wire :dc_rd_data_sel_1
  wire :dc_rd_data_sel_15
  wire :dc_rd_data_sel_2
  wire :dc_rd_data_sel_26
  wire :dc_rd_data_sel_3
  wire :dc_rd_data_sel_37
  wire :dc_rd_data_sel_8
  wire :dc_rd_data_sel_8c
  wire :dc_rd_data_sel_9
  wire :dc_rd_data_sel_9d
  wire :dc_rd_data_sel_a
  wire :dc_rd_data_sel_ae
  wire :dc_rd_data_sel_b
  wire :dc_rd_data_sel_bf
  wire :dc_rd_dataae_row2, width: 32
  wire :dc_rd_dataae_row3, width: 32
  wire :dc_rd_databf_row2, width: 32
  wire :dc_rd_databf_row3, width: 32
  wire :dc_rd_en_c4
  wire :dc_rd_en_c4_buf_row0
  wire :dc_rd_en_c4_buf_row2
  wire :dc_rddata_out_04, width: 32
  wire :dc_rddata_out_15, width: 32
  wire :dc_rddata_out_26, width: 32
  wire :dc_rddata_out_37, width: 32
  wire :dc_rddata_out_8c, width: 32
  wire :dc_rddata_out_9d, width: 32
  wire :dc_rddata_out_ae, width: 32
  wire :dc_rddata_out_bf, width: 32
  wire :dc_rdwr_panel_dec_c4, width: 4
  wire :dc_rdwr_row_en_c4, width: 4
  wire :dc_rw_addr_0145, width: 6
  wire :dc_rw_addr_2367, width: 6
  wire :dc_rw_addr_89cd, width: 6
  wire :dc_rw_addr_abef, width: 6
  wire :dc_rw_entry_c4_buf_row0, width: 6
  wire :dc_rw_entry_c4_buf_row2, width: 6
  wire :dc_warm_rst_0145
  wire :dc_warm_rst_2367
  wire :dc_warm_rst_89cd
  wire :dc_warm_rst_abef
  wire :dc_wr_data04, width: 33
  wire :dc_wr_data15, width: 33
  wire :dc_wr_data26, width: 33
  wire :dc_wr_data37, width: 33
  wire :dc_wr_data8c, width: 33
  wire :dc_wr_data9d, width: 33
  wire :dc_wr_dataae, width: 33
  wire :dc_wr_databf, width: 33
  wire :dc_wr_en_c4
  wire :dc_wr_en_c4_buf_row0
  wire :dc_wr_en_c4_buf_row2
  wire :decc_bscd_corr_err_c8
  wire :decc_bscd_uncorr_err_c8
  wire :decc_data_ecc_active_c3
  wire :decc_scrd_corr_err_c8
  wire :decc_scrd_uncorr_err_c8
  wire :decc_spcd_corr_err_c8
  wire :decc_spcd_uncorr_err_c8
  wire :decc_spcfb_corr_err_c8
  wire :decc_spcfb_uncorr_err_c8
  wire :decc_tag_acc_en_px2
  wire :decc_uncorr_err_c8
  wire :deccdp_arbdp_data_c8, width: 64
  wire :decdp_atm_inst_c6
  wire :decdp_bis_inst_c3
  wire :decdp_cas1_inst_c2
  wire :decdp_cas2_from_mb_c2
  wire :decdp_cas2_from_mb_ctrue_c2
  wire :decdp_cas2_inst_c2
  wire :decdp_fwd_req_c2
  wire :decdp_imiss_inst_c2
  wire :decdp_inst_int_c1
  wire :decdp_inst_int_c2
  wire :decdp_ld64_inst_c1
  wire :decdp_ld64_inst_c2
  wire :decdp_ld_inst_c2
  wire :decdp_pf_inst_c5
  wire :decdp_pst_inst_c2
  wire :decdp_rmo_st_c3
  wire :decdp_st_inst_c2
  wire :decdp_st_inst_c3
  wire :decdp_st_with_ctrue_c2
  wire :decdp_strld_inst_c6
  wire :decdp_strst_inst_c2
  wire :decdp_swap_inst_c2
  wire :decdp_tagctl_wr_c1
  wire :decdp_wr64_inst_c2
  wire :decdp_wr8_inst_c2
  wire :diag_or_tecc_write_px2
  wire :diag_rd_ua_out, width: 26
  wire :diag_rd_vd_out, width: 26
  wire :diag_wr_en
  wire :dir_addr_c9, width: 11
  wire :dir_cam_addr_c3, width: 32
  wire :dir_error_c8
  wire :dir_vld_c4_l
  wire :dirdp_inval_pckt_c7, width: 112
  wire :dirdp_req_vec_c6, width: 8
  wire :dirdp_way_info_c7, width: 3
  wire :dirrep_dir_wr_par_c4
  wire :dirty_evict_c3
  wire :dirty_rd_parity_c2
  wire :dram_scb_mecc_err_d1
  wire :dram_scb_secc_err_d1
  wire :dram_sctag_chunk_id_r1, width: 2
  wire :dram_sctag_data_vld_r1
  wire :dword_mask_c8, width: 8
  wire :dword_sel_c7
  wire :err_state_in, width: 19
  wire :err_state_in_mec
  wire :err_state_in_meu
  wire :err_state_in_rw
  wire :error_ceen
  wire :error_nceen
  wire :error_rw_en
  wire :error_status_vec
  wire :error_status_veu
  wire :ev_cerr_r6
  wire :ev_uerr_r6
  wire :evict_addr, width: 34
  wire :evict_c3
  wire :evicttag_addr_px2, width: 40
  wire :fb_count_eq_0
  wire :fbctl_arb_l2rd_en
  wire :fbctl_arbctl_vld_px1
  wire :fbctl_arbdp_entry_px2, width: 3
  wire :fbctl_arbdp_tecc_px2
  wire :fbctl_arbdp_way_px2, width: 4
  wire :fbctl_bsc_corr_err_c12
  wire :fbctl_corr_err_c8
  wire :fbctl_dbginit_l
  wire :fbctl_decc_bscd_corr_err_c8
  wire :fbctl_decc_bscd_uncorr_err_c8
  wire :fbctl_decc_scrd_corr_err_c8
  wire :fbctl_decc_scrd_uncorr_err_c8
  wire :fbctl_dis_cerr_c3
  wire :fbctl_dis_uerr_c3
  wire :fbctl_fbd_rd_en_c2
  wire :fbctl_fbd_rd_entry_c2, width: 3
  wire :fbctl_fbd_wr_entry_r1, width: 3
  wire :fbctl_l2_dir_map_on
  wire :fbctl_ld64_fb_hit_c12
  wire :fbctl_mbctl_entry_avail
  wire :fbctl_mbctl_fbid_d2, width: 3
  wire :fbctl_mbctl_match_c2
  wire :fbctl_mbctl_nofill_d2
  wire :fbctl_mbctl_stinst_match_c2
  wire :fbctl_spc_corr_err_c7
  wire :fbctl_spc_rd_vld_c7
  wire :fbctl_spc_uncorr_err_c7
  wire :fbctl_tagctl_hit_c2
  wire :fbctl_uncorr_err_c8
  wire :fbctl_vuad_bypassed_c3
  wire :fbf_enc_dep_mbid_c4, width: 4
  wire :fbf_enc_ld_mbid_r1, width: 4
  wire :fbf_ready_miss_r1
  wire :fbf_st_or_dep_rdy_c4
  wire :fill_way_c3, width: 12
  wire :fuse_l2t_repair_en, width: 2
  wire :fuse_l2t_repair_value, width: 8
  wire :fuse_l2t_rid, width: 6
  wire :fuse_l2t_wren
  wire :fwd_req_ret_c7
  wire :hit_wayvld_c3, width: 12
  wire :ic_dir_clear_c4
  wire :ic_dir_clear_c4_buf_row0
  wire :ic_dir_clear_c4_buf_row2
  wire :ic_inv_mask_0145, width: 8
  wire :ic_inv_mask_2367, width: 8
  wire :ic_inv_mask_89cd, width: 8
  wire :ic_inv_mask_abef, width: 8
  wire :ic_inv_mask_c4_buf_row0, width: 8
  wire :ic_inv_mask_c4_buf_row2, width: 8
  wire :ic_lkup_panel_dec_c4, width: 4
  wire :ic_lkup_row_dec_c4, width: 4
  wire :ic_lkup_wr_data_c4_row0, width: 33
  wire :ic_lkup_wr_data_c4_row2, width: 33
  wire :ic_parity_in, width: 3
  wire :ic_parity_out, width: 4
  wire :ic_rd_data04_row0, width: 32
  wire :ic_rd_data04_row1, width: 32
  wire :ic_rd_data15_row0, width: 32
  wire :ic_rd_data15_row1, width: 32
  wire :ic_rd_data26_row0, width: 32
  wire :ic_rd_data26_row1, width: 32
  wire :ic_rd_data37_row0, width: 32
  wire :ic_rd_data37_row1, width: 32
  wire :ic_rd_data8c_row2, width: 32
  wire :ic_rd_data8c_row3, width: 32
  wire :ic_rd_data9d_row2, width: 32
  wire :ic_rd_data9d_row3, width: 32
  wire :ic_rd_data_sel_0
  wire :ic_rd_data_sel_04
  wire :ic_rd_data_sel_1
  wire :ic_rd_data_sel_15
  wire :ic_rd_data_sel_2
  wire :ic_rd_data_sel_26
  wire :ic_rd_data_sel_3
  wire :ic_rd_data_sel_37
  wire :ic_rd_data_sel_8
  wire :ic_rd_data_sel_8c
  wire :ic_rd_data_sel_9
  wire :ic_rd_data_sel_9d
  wire :ic_rd_data_sel_a
  wire :ic_rd_data_sel_ae
  wire :ic_rd_data_sel_b
  wire :ic_rd_data_sel_bf
  wire :ic_rd_dataae_row2, width: 32
  wire :ic_rd_dataae_row3, width: 32
  wire :ic_rd_databf_row2, width: 32
  wire :ic_rd_databf_row3, width: 32
  wire :ic_rd_en_c4
  wire :ic_rd_en_c4_buf_row0
  wire :ic_rd_en_c4_buf_row2
  wire :ic_rddata_out_04, width: 32
  wire :ic_rddata_out_15, width: 32
  wire :ic_rddata_out_26, width: 32
  wire :ic_rddata_out_37, width: 32
  wire :ic_rddata_out_8c, width: 32
  wire :ic_rddata_out_9d, width: 32
  wire :ic_rddata_out_ae, width: 32
  wire :ic_rddata_out_bf, width: 32
  wire :ic_rdwr_panel_dec_c4, width: 4
  wire :ic_rdwr_row_en_c4, width: 4
  wire :ic_rw_addr_0145, width: 6
  wire :ic_rw_addr_2367, width: 6
  wire :ic_rw_addr_89cd, width: 6
  wire :ic_rw_addr_abef, width: 6
  wire :ic_rw_entry_c4_buf_row0, width: 6
  wire :ic_rw_entry_c4_buf_row2, width: 6
  wire :ic_warm_rst_0145
  wire :ic_warm_rst_2367
  wire :ic_warm_rst_89cd
  wire :ic_warm_rst_abef
  wire :ic_wr_data04, width: 33
  wire :ic_wr_data15, width: 33
  wire :ic_wr_data26, width: 33
  wire :ic_wr_data37, width: 33
  wire :ic_wr_data8c, width: 33
  wire :ic_wr_data9d, width: 33
  wire :ic_wr_dataae, width: 33
  wire :ic_wr_databf, width: 33
  wire :ic_wr_en_c4
  wire :ic_wr_en_c4_buf_row0
  wire :ic_wr_en_c4_buf_row2
  wire :idx_c1c2comp_c1
  wire :idx_c1c3comp_c1
  wire :idx_c1c4comp_c1
  wire :idx_c1c5comp_c1
  wire :inc_tag_ecc_cnt_c3_n
  wire :inval_mask_dcd_c4, width: 8
  wire :inval_mask_icd_c4, width: 8
  wire :invalid_evict_c3
  wire :iq_arbctl_atm_px2
  wire :iq_arbctl_csr_px2
  wire :iq_arbctl_st_px2
  wire :iq_arbctl_vbit_px2
  wire :iq_arbctl_vld_px2
  wire :iq_arbdp_addr_px2, width: 40
  wire :iq_arbdp_data_px2, width: 64
  wire :iq_arbdp_inst_px2, width: 19
  wire :iqctl_hold_rd
  wire :iqctl_sel_c1
  wire :iqctl_sel_pcx
  wire :l2_bypass_mode_on
  wire :l2_dbg_en
  wire :l2_dir_map_on
  wire :l2_steering_tid, width: 5
  wire :l2t_fuse_repair_en, width: 2
  wire :l2t_fuse_repair_value, width: 7
  wire :lda_syndrome_c9, width: 28
  wire :lkup_addr8_c4
  wire :lkup_tag_c1, width: 27
  wire :lkup_wr_data_dn_buf, width: 33
  wire :lkup_wr_data_up_buf, width: 33
  wire :lru_way_c3, width: 12
  wire :lru_way_sel_c3, width: 12
  wire :mb_data_read_data, width: 128
  wire :mbctl_arb_dramrd_en
  wire :mbctl_arb_l2rd_en
  wire :mbctl_arbctl_cnt12_px2_prev
  wire :mbctl_arbctl_hit_c3
  wire :mbctl_arbctl_snp_cnt8_px1
  wire :mbctl_arbctl_vld_px1
  wire :mbctl_arbdp_ctrue_px2
  wire :mbctl_corr_err_c2
  wire :mbctl_dbginit_l
  wire :mbctl_decc_spcd_corr_err_c8
  wire :mbctl_decc_spcfb_corr_err_c8
  wire :mbctl_fbctl_dram_pick
  wire :mbctl_fbctl_fbid, width: 3
  wire :mbctl_fbctl_next_link_c4, width: 4
  wire :mbctl_fbctl_next_vld_c4
  wire :mbctl_fbctl_way, width: 4
  wire :mbctl_fbctl_way_fbid_vld
  wire :mbctl_hit_c3
  wire :mbctl_hit_c4
  wire :mbctl_l2_dir_map_on
  wire :mbctl_nondep_fbhit_c3
  wire :mbctl_rdma_reg_vld_c2
  wire :mbctl_tagctl_hit_unqual_c2
  wire :mbctl_uncorr_err_c2
  wire :mbctl_wbctl_mbid_c4, width: 4
  wire :mbctl_wr64_miss_comp_c3
  wire :mbf_delete_c4
  wire :mbf_insert_c4
  wire :mbf_insert_mbid_c4, width: 4
  wire :mbist_arb_l2d_en
  wire :mbist_arb_l2d_write
  wire :mbist_arbctl_l2t_write
  wire :mbist_l2d_en
  wire :mbist_l2d_index, width: 10
  wire :mbist_l2d_way, width: 4
  wire :mbist_l2d_word_sel, width: 4
  wire :mbist_l2d_write
  wire :mbist_l2t_dec_way, width: 12
  wire :mbist_l2t_dec_way_buf, width: 12
  wire :mbist_l2t_index, width: 10
  wire :mbist_l2t_index_buf, width: 10
  wire :mbist_l2t_read
  wire :mbist_l2t_read_buf
  wire :mbist_l2t_way, width: 4
  wire :mbist_l2t_write
  wire :mbist_l2t_write_buf
  wire :mbist_l2v_index, width: 10
  wire :mbist_l2v_read
  wire :mbist_l2v_vd
  wire :mbist_l2v_write
  wire :mbist_stop_on_next_fail
  wire :mbist_write_data, width: 8
  wire :mbist_write_data_buf, width: 8
  wire :mux1_addr_sel, width: 4
  wire :mux1_h_sel_r0, width: 4
  wire :mux1_h_sel_r2, width: 4
  wire :mux1_h_sel_r4, width: 4
  wire :mux1_h_sel_r6, width: 4
  wire :mux1_l_sel_r0, width: 4
  wire :mux1_l_sel_r2, width: 4
  wire :mux1_l_sel_r4, width: 4
  wire :mux1_l_sel_r6, width: 4
  wire :mux1_mbsel_px1
  wire :mux1_mbsel_px2
  wire :mux1_sel_data_c7, width: 4
  wire :mux1_synd_sel, width: 2
  wire :mux2_addr_sel, width: 3
  wire :mux2_sel_r0
  wire :mux2_sel_r2
  wire :mux2_sel_r4
  wire :mux2_sel_r6
  wire :mux2_snpsel_px2
  wire :mux2_synd_sel, width: 2
  wire :mux3_bufsel_px2
  wire :mux4_c1sel_px2
  wire :mux_csr_sel_c7
  wire :mux_sel, width: 4
  wire :mux_vec_sel_c6, width: 4
  wire :oneshot_dir_clear_c3
  wire :oqctl_arbctl_full_px2
  wire :oqctl_cerr_ack_c7
  wire :oqctl_diag_acc_c8
  wire :oqctl_imiss_hit_c8
  wire :oqctl_int_ack_c7
  wire :oqctl_l2_miss_c7
  wire :oqctl_pf_ack_c7
  wire :oqctl_rmo_st_c7
  wire :oqctl_rqtyp_rtn_c7, width: 4
  wire :oqctl_st_complete_c7
  wire :oqctl_uerr_ack_c7
  wire :oqdp_tid_c8, width: 5
  wire :or_rdmat_valid
  wire :out_mux1_sel_c7, width: 3
  wire :out_mux2_sel_c7, width: 3
  wire :parity0_c7
  wire :parity1_c7
  wire :parity2_c7
  wire :parity3_c7
  wire :pcx_sctag_atm_px2_p
  wire :prim_req_c3
  wire :rd_addr1_r0, width: 5
  wire :rd_addr1_r1, width: 5
  wire :rd_addr1_r2, width: 5
  wire :rd_addr1_r3, width: 5
  wire :rd_addr1_r4, width: 5
  wire :rd_addr1_r5, width: 5
  wire :rd_addr1_r6, width: 5
  wire :rd_addr1_r7, width: 5
  wire :rd_addr2_r0, width: 5
  wire :rd_addr2_r1, width: 5
  wire :rd_addr2_r2, width: 5
  wire :rd_addr2_r3, width: 5
  wire :rd_addr2_r4, width: 5
  wire :rd_addr2_r5, width: 5
  wire :rd_addr2_r6, width: 5
  wire :rd_addr2_r7, width: 5
  wire :rd_addr_sel_r0
  wire :rd_addr_sel_r1
  wire :rd_addr_sel_r2
  wire :rd_addr_sel_r3
  wire :rd_addr_sel_r4
  wire :rd_addr_sel_r5
  wire :rd_addr_sel_r6
  wire :rd_addr_sel_r7
  wire :rd_en_r0
  wire :rd_en_r1
  wire :rd_en_r2
  wire :rd_en_r3
  wire :rd_en_r4
  wire :rd_en_r5
  wire :rd_en_r6
  wire :rd_en_r7
  wire :rdmad_wr_entry_s2, width: 2
  wire :rdmard_addr_c12, width: 34
  wire :rdmard_cerr_c12
  wire :rdmard_uerr_c12
  wire :rdmat_pick_vec, width: 4
  wire :rdmat_wr_entry_s1, width: 2
  wire :rdmatctl_hit_unqual_c2
  wire :rdmatctl_mbctl_dep_mbid, width: 4
  wire :rdmatctl_mbctl_dep_rdy_en
  wire :rep_store_data_c2, width: 78
  wire :reset_rdmat_vld, width: 4
  wire :retdp_data_c8, width: 128
  wire :retdp_diag_data_c7, width: 39
  wire :retdp_err_c8, width: 3
  wire :scbuf_fbd_stdatasel_c3
  wire :scbuf_fbwr_wen_r2, width: 16
  wire :scdata_col_offset_c2, width: 4
  wire :scdata_fb_hit_c3
  wire :scdata_fbrd_c3
  wire :scdata_rd_wr_c2
  wire :scdata_set_c2, width: 10
  wire :scdata_way_sel_c2, width: 12
  wire :scdata_word_en_c2, width: 16
  wire :scrub_addr_way, width: 4
  wire :sctag_por_req
  wire :sel_array_out_l
  wire :sel_c1reg_over_iqarray
  wire :sel_c2_stall_idx_c1
  wire :sel_decc_addr_px2
  wire :sel_decc_or_bist_idx
  wire :sel_diag0_data_wr_c3
  wire :sel_diag1_data_wr_c3
  wire :sel_diag_addr_px2
  wire :sel_diag_tag_addr_px2
  wire :sel_higher_dword_c7
  wire :sel_higher_word_c7
  wire :sel_inval_c7
  wire :sel_lkup_stalled_tag_px2
  wire :sel_mux1_c6, width: 4
  wire :sel_mux2_c6, width: 4
  wire :sel_mux3_c6
  wire :sel_rdma_inval_vec_c5
  wire :sel_tecc_addr_px2
  wire :sel_ua_wr_data_byp
  wire :sel_vd_wr_data_byp
  wire :sel_vuad_bist_px2
  wire :sel_way_px2
  wire :set_async_c9
  wire :set_rdmat_acked, width: 4
  wire :size_field_c8, width: 2
  wire :snp_data1_wen0_s2
  wire :snp_data1_wen1_s2
  wire :snp_data2_wen0_s3
  wire :snp_data2_wen1_s3
  wire :snp_hdr1_wen0_s0
  wire :snp_hdr1_wen1_s0
  wire :snp_hdr2_wen0_s1
  wire :snp_hdr2_wen1_s1
  wire :snpctl_rd_ptr
  wire :snpctl_wr_ptr
  wire :snpdp_rq_winv_s1
  wire :snpq_arbctl_vld_px1
  wire :snpq_arbdp_addr_px2, width: 40
  wire :snpq_arbdp_data_px2, width: 64
  wire :spc_rd_cond_c3
  wire :st_to_data_array_c3
  wire :store_err_c8
  wire :str_ld_hit_c7
  wire :strst_ack_c7
  wire :tag_error_c8
  wire :tag_parity_c2, width: 12
  wire :tag_quad_muxsel_c3, width: 4
  wire :tag_triad0_c3, width: 28
  wire :tag_triad1_c3, width: 28
  wire :tag_triad2_c3, width: 28
  wire :tag_triad3_c3, width: 28
  wire :tag_way0_tag_c2, width: 28
  wire :tag_way10_tag_c2, width: 28
  wire :tag_way11_tag_c2, width: 28
  wire :tag_way1_tag_c2, width: 28
  wire :tag_way2_tag_c2, width: 28
  wire :tag_way3_tag_c2, width: 28
  wire :tag_way4_tag_c2, width: 28
  wire :tag_way5_tag_c2, width: 28
  wire :tag_way6_tag_c2, width: 28
  wire :tag_way7_tag_c2, width: 28
  wire :tag_way8_tag_c2, width: 28
  wire :tag_way9_tag_c2, width: 28
  wire :tag_way_sel_c2, width: 12
  wire :tag_wrdata_px2, width: 28
  wire :tag_wrdata_px2_buf, width: 28
  wire :tagctl_bsc_rd_vld_c7
  wire :tagctl_cerr_ack_c5
  wire :tagctl_dbginit_l
  wire :tagctl_decc_addr3_c7
  wire :tagctl_decc_data_sel_c8
  wire :tagctl_fwd_req_ld_c6
  wire :tagctl_fwd_req_ret_c5
  wire :tagctl_hit_c3
  wire :tagctl_hit_c5
  wire :tagctl_hit_l2orfb_c3
  wire :tagctl_hit_not_comp_c3
  wire :tagctl_hit_unqual_c2
  wire :tagctl_hit_way_vld_c3, width: 12
  wire :tagctl_imiss_hit_c5
  wire :tagctl_inc_rdma_cnt_c4
  wire :tagctl_inst_mb_c5
  wire :tagctl_int_ack_c5
  wire :tagctl_jbi_req_en_c6
  wire :tagctl_ld_hit_c5
  wire :tagctl_lru_way_c4, width: 4
  wire :tagctl_mbctl_par_err_c3
  wire :tagctl_miss_unqual_c2
  wire :tagctl_nonmem_comp_c6
  wire :tagctl_rd64_complete_c11
  wire :tagctl_rdma_ev_en_c4
  wire :tagctl_rdma_gate_off_c2
  wire :tagctl_rdma_vld_px0_p
  wire :tagctl_rdma_vld_px1
  wire :tagctl_rdma_wr_comp_c4
  wire :tagctl_rmo_st_ack_c5
  wire :tagctl_scrub_rd_vld_c7
  wire :tagctl_set_rdma_reg_vld_c4
  wire :tagctl_spc_rd_vld_c7
  wire :tagctl_st_ack_c5
  wire :tagctl_st_req_c5
  wire :tagctl_st_to_data_array_c3
  wire :tagctl_store_inst_c5
  wire :tagctl_strst_ack_c5
  wire :tagctl_uerr_ack_c5
  wire :tagdp_arbctl_par_err_c3
  wire :tagdp_ctl_dbginit_l
  wire :tagdp_diag_data_c7, width: 28
  wire :tagdp_evict_tag_c4, width: 28
  wire :tagdp_evict_tag_c4_buf, width: 22
  wire :tagdp_l2_dir_map_on
  wire :tagdp_lkup_addr11_c4
  wire :tagdp_lkup_addr11_c5
  wire :tagdp_mbctl_par_err_c3
  wire :tagdp_tagctl_par_err_c3
  wire :tagdp_way_sel_c2, width: 12
  wire :triad0_muxsel_c3, width: 3
  wire :triad1_muxsel_c3, width: 3
  wire :triad2_muxsel_c3, width: 3
  wire :triad3_muxsel_c3, width: 3
  wire :uerr_ack_tmp_c4
  wire :used_rd_parity_c2
  wire :valid_rd_parity_c2
  wire :vuad_array_rd_data_c1, width: 52
  wire :vuad_array_wr_data_c4, width: 52
  wire :vuad_array_wr_en0_c4
  wire :vuad_array_wr_en1_c4
  wire :vuad_dp_alloc_c2, width: 12
  wire :vuad_dp_diag_data_c7, width: 26
  wire :vuad_dp_used_c2, width: 12
  wire :vuad_dp_valid_c2, width: 12
  wire :vuad_error_c8
  wire :vuad_evict_c3
  wire :vuad_idx_c3, width: 10
  wire :vuad_idx_c4, width: 10
  wire :vuad_sel_c2
  wire :vuad_sel_c2_d1
  wire :vuad_sel_c2orc3
  wire :vuad_sel_c4
  wire :vuad_sel_rd
  wire :vuad_syndrome_c9, width: 4
  wire :vuad_tagdp_sel_c2_d1
  wire :vuadctl_no_bypass_px2
  wire :wb_or_rdma_wr_req_en
  wire :wbctl_arbctl_full_px1
  wire :wbctl_dbginit_l
  wire :wbctl_hit_unqual_c2
  wire :wbctl_mbctl_dep_mbid, width: 4
  wire :wbctl_mbctl_dep_rdy_en
  wire :wbctl_wr_addr_sel
  wire :word_en_r0, width: 4
  wire :word_en_r1, width: 4
  wire :word_en_r2, width: 4
  wire :word_en_r3, width: 4
  wire :word_en_r4, width: 4
  wire :word_en_r5, width: 4
  wire :word_en_r6, width: 4
  wire :word_en_r7, width: 4
  wire :word_lower_cmp_c8
  wire :word_upper_cmp_c8
  wire :wr64_inst_c3
  wire :wr8_inst_no_ctrue_c1
  wire :wr_addr_r0, width: 5
  wire :wr_addr_r1, width: 5
  wire :wr_addr_r2, width: 5
  wire :wr_addr_r3, width: 5
  wire :wr_addr_r4, width: 5
  wire :wr_addr_r5, width: 5
  wire :wr_addr_r6, width: 5
  wire :wr_addr_r7, width: 5
  wire :wr_dc_dir_entry_c4, width: 6
  wire :wr_en_r0c0
  wire :wr_en_r0c1
  wire :wr_en_r1c0
  wire :wr_en_r1c1
  wire :wr_en_r2c0
  wire :wr_en_r2c1
  wire :wr_en_r3c0
  wire :wr_en_r3c1
  wire :wr_en_r4c0
  wire :wr_en_r4c1
  wire :wr_en_r5c0
  wire :wr_en_r5c1
  wire :wr_en_r6c0
  wire :wr_en_r6c1
  wire :wr_en_r7c0
  wire :wr_en_r7c1
  wire :wr_enable_tid_c9
  wire :wr_ic_dir_entry_c4, width: 6
  wire :write_req_c3
  wire :unused
  wire :unused2, width: 2
  wire :arbctl_evict_vld_c2
  wire :slow_rep_f_greset_l_0
  wire :slow_rep_f_greset_l_1
  wire :slow_rep_f_sig0
  wire :slow_rep_f_sig1
  wire :slow_rep_f_sig2
  wire :slow_rep_f_sig3
  wire :slow_rep_c_greset_l_0
  wire :slow_rep_c_greset_l_1
  wire :slow_rep_c_sig1
  wire :slow_rep_c_sig2
  wire :slow_rep_c_sig3
  wire :slow_rep_d_areset_l_1
  wire :slow_rep_d_greset_l_0
  wire :slow_rep_d_greset_l_1
  wire :slow_rep_d_scan_enable_1
  wire :slow_rep_d_mux_drive_disable_1
  wire :slow_rep_d_mem_write_disable_1
  wire :slow_rep_d_sig0
  wire :slow_rep_d_sig1
  wire :slow_rep_d_sig2
  wire :slow_rep_d_sig3
  wire :slow_rep_b_greset_l_0
  wire :slow_rep_b_greset_l_1
  wire :slow_rep_b_sig0
  wire :slow_rep_b_sig1
  wire :slow_rep_b_sig2
  wire :slow_rep_b_sig3
  wire :slow_rep_a_greset_l_0
  wire :slow_rep_a_greset_l_1
  wire :slow_rep_a_sig0
  wire :slow_rep_a_sig1
  wire :slow_rep_a_sig2
  wire :slow_rep_a_sig3
  wire :slow_rep_g_greset_l_1
  wire :slow_rep_g_sig0
  wire :slow_rep_g_sig1
  wire :slow_rep_g_sig2
  wire :slow_rep_g_sig3
  wire :slow_rep_h_greset_l_1
  wire :slow_rep_h_sig3
  wire :slow_rep_i_greset_l_1
  wire :slow_rep_i_sig0
  wire :slow_rep_i_sig1
  wire :slow_rep_i_sig2
  wire :slow_rep_i_sig3
  wire :slow_rep_j_greset_l_1
  wire :slow_rep_j_sig0
  wire :slow_rep_j_sig1
  wire :slow_rep_k_sig1
  wire :slow_rep_k_sig2
  wire :slow_rep_k_sig3
  wire :slow_rep_l_sig0
  wire :slow_rep_l_sig1
  wire :slow_rep_l_sig2
  wire :slow_rep_l_sig3
  wire :slow_rep_n_greset_l_0
  wire :slow_rep_n_greset_l_1
  wire :slow_rep_n_sig0
  wire :slow_rep_n_sig1
  wire :slow_rep_n_sig2
  wire :slow_rep_n_sig3
  wire :sig_rptr_1_fast_sig_buf, width: 40
  wire :sig_rptr_1_fast_sig, width: 40
  wire :stdatarep1_sctag_scdata_stdecc_c2, width: 78
  wire :stdatarep2_rep_store_data_c2, width: 78
  wire :stdatarep2_sctag_scdata_stdecc_c2, width: 78
  wire :tagctlrep_sctag_scdata_set_c2, width: 10
  wire :tagctlrep_sctag_scdata_way_sel_c2, width: 12
  wire :tagctlrep_sctag_scdata_col_offset_c2, width: 4
  wire :tagctlrep_sctag_scdata_word_en_c2, width: 16
  wire :vuaddp_ctl_hit_wayvld_c3, width: 12
  wire :vuaddp_ctl_fill_way_c3, width: 12
  wire :vuaddp_ctl_lru_way_c3, width: 12
  wire :vuaddp_ctl_vuad_idx_c4, width: 10
  wire :vuaddp_ctl_parity_c4, width: 4
  wire :vuad_dpm_bistordiag_ua_data, width: 26
  wire :vuad_dpm_bistordiag_vd_data, width: 26
  wire :vuad_dpm_vuad_dp_diag_data_c7, width: 26
  wire :vuad_dpm_vuad_syndrome_c9, width: 4
  wire :vuad_dpm_parity_c4, width: 4
  wire :vuad_dpm_arbdata_wr_data_c2, width: 26
  wire :vd_dp_vuad_array_wr_data_c4, width: 26
  wire :vd_dp_vuad_dp_valid_c2, width: 12
  wire :vd_dp_diag_rd_vd_out, width: 26
  wire :vd_dp_vuad_array_rd_data_c1, width: 26
  wire :ua_dp_vuad_array_wr_data_c4, width: 26
  wire :ua_dp_vuad_dp_used_c2, width: 12
  wire :ua_dp_vuad_dp_alloc_c2, width: 12
  wire :ua_dp_diag_rd_ua_out, width: 26
  wire :ua_dp_vuad_array_rd_data_c1, width: 26
  wire :tag_l2t_fuse_repair_value, width: 7
  wire :tag_l2t_fuse_repair_en, width: 2
  wire :tag_way_sel, width: 12
  wire :tag_way_sel_1, width: 12
  wire :tag_tag_way0, width: 28
  wire :tag_tag_way1, width: 28
  wire :tag_tag_way2, width: 28
  wire :tag_tag_way3, width: 28
  wire :tag_tag_way4, width: 28
  wire :tag_tag_way5, width: 28
  wire :tag_tag_way6, width: 28
  wire :tag_tag_way7, width: 28
  wire :tag_tag_way8, width: 28
  wire :tag_tag_way9, width: 28
  wire :tag_tag_way10, width: 28
  wire :tag_tag_way11, width: 28
  wire :tag_fuse_l2t_repair_value, width: 7
  wire :tagl_dp_1_parity_c2, width: 6
  wire :tagl_dp_1_tag_triad0_c3, width: 28
  wire :tagl_dp_1_tag_triad1_c3, width: 28
  wire :tagl_dp_2_parity_c2, width: 6
  wire :tagl_dp_2_tag_triad0_c3, width: 28
  wire :tagl_dp_2_tag_triad1_c3, width: 28
  wire :tagdp_ctl_triad0_muxsel_c3, width: 3
  wire :tagdp_ctl_triad1_muxsel_c3, width: 3
  wire :tagdp_ctl_triad2_muxsel_c3, width: 3
  wire :tagdp_ctl_triad3_muxsel_c3, width: 3
  wire :tagdp_ctl_tag_quad_muxsel_c3, width: 4
  wire :tagdp_ctl_bist_vuad_wr_data, width: 8
  wire :tagdp_ctl_bist_vuad_index, width: 10
  wire :tagdp_ctl_vuad_dp_diag_data_c7_buf, width: 26
  wire :tagdp_ctl_lru_way_sel_c3, width: 12
  wire :tagdp_tagdp_evict_tag_c4, width: 28
  wire :tagdp_tagdp_diag_data_c7, width: 28
  wire :tagdp_tagdp_lkup_addr_c4, width: 30
  wire :tagdp_lkup_row_addr_dcd_c3, width: 3
  wire :tagdp_lkup_row_addr_icd_c3, width: 3
  wire :tagdp_mbdata_inst_tecc_c8, width: 6
  wire :tagdp_lkup_tag_c1, width: 27
  wire :tagdp_arbdp_tag_idx_px2_buf, width: 10
  wire :tagdp_mbist_l2t_index_buf, width: 10
  wire :tagdp_arbctl_tag_way_px2_buf, width: 12
  wire :tagdp_mbist_l2t_dec_way_buf, width: 12
  wire :tagdp_tag_wrdata_px2_buf, width: 28
  wire :tagdp_mbist_write_data_buf, width: 8
  wire :slow_rep_ctu_mem_write_disable_0
  wire :slow_rep_ctu_sig0
  wire :slow_rep_ctu_sig1
  wire :slow_rep_ctu_sig2
  wire :slow_rep_ctu_sig3
  wire :test_stub_bist_ctl_reg_out, width: 11
  wire :test_stub_short_chain_so_0
  wire :test_stub_long_chain_so_1
  wire :test_stub_short_chain_so_1
  wire :test_stub_long_chain_so_2
  wire :test_stub_short_chain_so_2
  wire :test_stub_mbist_err, width: 3
  wire :mbist_mbist_l2data_index, width: 10
  wire :mbist_mbist_l2data_way, width: 4
  wire :mbist_mbist_l2data_word, width: 4
  wire :mbist_mbist_l2tag_index, width: 10
  wire :mbist_mbist_l2tag_way, width: 4
  wire :mbist_mbist_l2tag_dec_way, width: 12
  wire :mbist_mbist_l2vuad_index, width: 10
  wire :mbist_mbist_write_data, width: 8
  wire :tagctl_tagctl_hit_way_vld_c3, width: 12
  wire :tagctl_tagctl_lru_way_c4, width: 4
  wire :tagctl_scbuf_fbwr_wen_r2, width: 16
  wire :tagctl_scdata_way_sel_c2, width: 12
  wire :tagctl_scdata_col_offset_c2, width: 4
  wire :tagctl_scdata_word_en_c2, width: 16
  wire :tagctl_scrub_addr_way, width: 4
  wire :mbctl_mbctl_wbctl_mbid_c4, width: 4
  wire :mbctl_mbf_insert_mbid_c4, width: 4
  wire :mbctl_mbctl_fbctl_next_link_c4, width: 4
  wire :mbctl_mbctl_fbctl_fbid, width: 3
  wire :mbctl_mbctl_fbctl_way, width: 4
  wire :mbctl_mb_write_wl, width: 16
  wire :mbctl_mb_read_wl, width: 16
  wire :mbctl_mb_data_write_wl, width: 16
  wire :mbctl_mbctl_mbentry_c8, width: 4
  wire :min_rptr_1_sig_buf, width: 16
  wire :min_rptr_1_sig, width: 16
  wire :mbdata_dout, width: 128
  wire :mbdata_din, width: 128
  wire :mbtag_dout, width: 40
  wire :mbtag_match, width: 16
  wire :mbtag_match_idx, width: 16
  wire :mbtag_adr_w, width: 16
  wire :mbtag_key, width: 32
  wire :slow_rep_extra_areset_l_0
  wire :slow_rep_extra_areset_l_1
  wire :slow_rep_extra_greset_l_0
  wire :slow_rep_extra_greset_l_1
  wire :slow_rep_extra_scan_enable_0
  wire :slow_rep_extra_scan_enable_1
  wire :slow_rep_extra_sehold_0
  wire :slow_rep_extra_sehold_1
  wire :slow_rep_extra_mux_drive_disable_0
  wire :slow_rep_extra_mux_drive_disable_1
  wire :slow_rep_extra_mem_write_disable_1
  wire :slow_rep_extra_sig0
  wire :slow_rep_extra_sig1
  wire :slow_rep_extra_sig2
  wire :slow_rep_extra_sig3
  wire :fbctl_fbctl_fbtag_wr_ptr, width: 8
  wire :fbctl_fbctl_fbtag_rd_ptr, width: 8
  wire :fbctl_fbctl_fbd_rd_entry_c2, width: 3
  wire :fbctl_dram_sctag_chunk_id_r1, width: 2
  wire :fbctl_fbctl_fbd_wr_entry_r1, width: 3
  wire :fbctl_sctag_dram_rd_req_id, width: 3
  wire :fbctl_fbctl_mbctl_fbid_d2, width: 3
  wire :fbctl_fbf_enc_ld_mbid_r1, width: 4
  wire :fbctl_fbf_enc_dep_mbid_c4, width: 4
  wire :fbctl_fbctl_arbdp_way_px2, width: 4
  wire :fbctl_fbctl_arbdp_entry_px2, width: 3
  wire :fbctl_mbdata_fbctl_mbf_entry, width: 4
  wire :fbctl_mbdata_fbctl_rqtyp_d1, width: 5
  wire :fbctl_mbdata_fbctl_rsvd_d1
  wire :fbctl_arbdp_inst_mb_entry_c1, width: 3
  wire :fbctl_fb_cam_match, width: 8
  wire :fbtag_dout, width: 40
  wire :fbtag_match, width: 16
  wire :fbtag_adr_w, width: 16
  wire :fbtag_din, width: 40
  wire :fbtag_adr_r, width: 16
  wire :arbdatadp_arbdp_oqdp_int_ret_c7, width: 18
  wire :arbdatadp_arbdp_store_data_c2, width: 78
  wire :arbdatadp_arbdata_wr_data_c2, width: 34
  wire :arbdatadp_mbdata_inst_data_c8, width: 64
  wire :arbdatadp_csr_inst_wr_data_c8, width: 64
  wire :arbdatadp_csr_bist_wr_data_c8, width: 7
  wire :arbdatadp_mb_data_read_data, width: 64
  wire :arbaddrdp_tagdp_evict_tag_c4_buf, width: 22
  wire :arbaddrdp_arbdp_tag_idx_px2, width: 10
  wire :arbaddrdp_arbdp_vuad_idx1_px2, width: 10
  wire :arbaddrdp_arbdp_vuad_idx2_px2, width: 10
  wire :arbaddrdp_arbdp_tagdata_px2, width: 22
  wire :arbaddrdp_arbdp_cam_addr_px2, width: 40
  wire :arbaddrdp_arbdp_new_addr5to4_px2, width: 2
  wire :arbaddrdp_arbdp_word_addr_c1, width: 2
  wire :arbaddrdp_arbdp_ioaddr_c1, width: 8
  wire :arbaddrdp_arbdp_addr5to4_c1, width: 2
  wire :arbaddrdp_arbdp_addr3to2_c1, width: 2
  wire :arbaddrdp_arbdp_diag_wr_way_c2, width: 4
  wire :arbaddrdp_sctag_scdata_set_c2, width: 10
  wire :arbaddrdp_arbdp_addr5to4_c2, width: 2
  wire :arbaddrdp_arbaddr_idx_c3, width: 10
  wire :arbaddrdp_dir_cam_addr_c3, width: 32
  wire :arbaddrdp_arbdp_addr11to8_c3, width: 4
  wire :arbaddrdp_arbdp_addr5to4_c3, width: 2
  wire :arbaddrdp_arbdp_dbg_addr_c3, width: 4
  wire :arbaddrdp_arbdp_rdmatctl_addr_c6, width: 4
  wire :arbaddrdp_arbdp_waddr_c6, width: 2
  wire :arbaddrdp_arbdp_word_addr_c6, width: 3
  wire :arbaddrdp_arbdp_byte_addr_c6, width: 2
  wire :arbaddrdp_arbdp_csr_addr_c9, width: 36
  wire :arbaddrdp_rdmard_addr_c12, width: 34
  wire :arbaddrdp_arbdp_line_addr_c7, width: 2
  wire :arbaddrdp_arbdp_inst_byte_addr_c7, width: 3
  wire :arbaddrdp_arbdp_oqdp_l1_index_c7, width: 6
  wire :arbaddrdp_data_ecc_idx, width: 10
  wire :arbaddrdp_tag_wrdata_px2, width: 28
  wire :arbaddrdp_arbdata_wr_data_c2, width: 28
  wire :arbctl_arbctl_tecc_way_c2, width: 4
  wire :arbctl_dword_mask_c8, width: 8
  wire :arbctl_arbctl_dir_panel_dcd_c3, width: 5
  wire :arbctl_arbctl_dir_panel_icd_c3, width: 5
  wire :arbctl_arbctl_lkup_bank_ena_dcd_c3, width: 4
  wire :arbctl_arbctl_lkup_bank_ena_icd_c3, width: 4
  wire :arbctl_arbctl_inval_mask_dcd_c3, width: 8
  wire :arbctl_arbctl_inval_mask_icd_c3, width: 8
  wire :arbctl_arbctl_wr_dc_dir_entry_c3, width: 5
  wire :arbctl_arbctl_wr_ic_dir_entry_c3, width: 5
  wire :arbctl_dir_addr_c9, width: 11
  wire :arbctl_arbctl_tag_way_px2, width: 12
  wire :arbctl_arbdp_ioaddr_c1_39to37, width: 3
  wire :arbctl_arbdp_ioaddr_c1_35to33, width: 3
  wire :arbctl_arbdp_addr5to4_c2
  wire :arbdecdp_arbdp_inst_c8, width: 23
  wire :arbdecdp_arbdp_inst_way_c1, width: 4
  wire :arbdecdp_arbdp_inst_mb_entry_c1, width: 4
  wire :arbdecdp_arbdp_inst_rqtyp_c1, width: 5
  wire :arbdecdp_arbdp_inst_size_c1, width: 3
  wire :arbdecdp_arbdp_rdma_entry_c3, width: 2
  wire :arbdecdp_arbdp_inst_way_c2, width: 4
  wire :arbdecdp_arbdp_inst_rqtyp_c2, width: 5
  wire :arbdecdp_arbdp_inst_rqtyp_c6, width: 5
  wire :arbdecdp_arbdp_inst_way_c3, width: 4
  wire :arbdecdp_arbdp_l1way_c3, width: 2
  wire :arbdecdp_arbdec_dbgdp_inst_c3, width: 9
  wire :arbdecdp_arbdp_cpuid_c3, width: 3
  wire :arbdecdp_arbdp_cpuid_c4, width: 3
  wire :arbdecdp_arbdp_cpuid_c5, width: 3
  wire :arbdecdp_arbdp_cpuid_c6, width: 3
  wire :arbdecdp_arbdp_inst_l1way_c7, width: 2
  wire :arbdecdp_arbdp_inst_size_c7, width: 3
  wire :arbdecdp_arbdp_inst_tid_c7, width: 2
  wire :arbdecdp_arbdp_inst_cpuid_c7, width: 3
  wire :arbdecdp_arbdec_ctag_c6, width: 15
  wire :arbdecdp_size_field_c8, width: 2
  wire :arbdecdp_snpq_arbdp_inst_px2, width: 22
  wire :arbdecdp_mb_data_read_data, width: 30
  wire :wbctl_wbtag_write_wl_c4, width: 8
  wire :wbctl_wb_read_wl, width: 8
  wire :wbctl_sctag_scbuf_wbwr_wl_c6, width: 3
  wire :wbctl_sctag_scbuf_wbwr_wen_c6, width: 4
  wire :wbctl_sctag_scbuf_wbrd_wl_r0, width: 3
  wire :wbctl_sctag_scbuf_ev_dword_r0, width: 3
  wire :wbctl_wbctl_mbctl_dep_mbid, width: 4
  wire :wbctl_rdmat_read_wl, width: 4
  wire :wbctl_sctag_scbuf_rdma_rdwl_r0, width: 2
  wire :wbctl_reset_rdmat_vld, width: 4
  wire :wbctl_set_rdmat_acked, width: 4
  wire :wbctl_wb_cam_match_c2, width: 8
  wire :wbtag_dout, width: 40
  wire :wbtag_match, width: 16
  wire :wbtag_adr_w, width: 16
  wire :wbtag_adr_r, width: 16
  wire :iqdp_iq_arbdp_data_px2, width: 64
  wire :iqdp_iq_arbdp_addr_px2, width: 40
  wire :iqdp_iq_arbdp_inst_px2, width: 19
  wire :iqdp_iqdp_iqarray_data_in, width: 125
  wire :iqdp_iq_array_rd_data_c1, width: 125
  wire :iqctl_iq_array_wr_wl, width: 4
  wire :iqctl_iq_array_rd_wl, width: 4
  wire :iqarray_dout, width: 160
  wire :iqarray_din, width: 160
  wire :iqarray_word_wen, width: 4
  wire :iqarray_byte_wen, width: 20
  wire :oqctl_sctag_cpx_req_cq, width: 8
  wire :oqctl_oqctl_rqtyp_rtn_c7, width: 4
  wire :oqctl_mux1_sel_data_c7, width: 4
  wire :oqctl_out_mux1_sel_c7, width: 3
  wire :oqctl_out_mux2_sel_c7, width: 3
  wire :oqctl_sel_mux1_c6, width: 4
  wire :oqctl_sel_mux2_c6, width: 4
  wire :oqctl_mux_vec_sel_c6, width: 4
  wire :oqctl_oqarray_wr_ptr, width: 4
  wire :oqctl_oqarray_rd_ptr, width: 4
  wire :oqarray_dout, width: 160
  wire :oqarray_din, width: 160
  wire :oqarray_word_wen, width: 4
  wire :oqarray_byte_wen, width: 20
  wire :oqdp_oq_array_data_in, width: 145
  wire :oqdp_sctag_cpx_data_ca, width: 145
  wire :oqdp_oqdp_tid_c8, width: 5
  wire :oqdp_arbdp_inst_size_c7, width: 2
  wire :oqdp_vuad_dp_diag_data_c7, width: 34
  wire :oqdp_oq_array_data_out, width: 145
  wire :dirvec_dp_dirdp_req_vec_c6, width: 8
  wire :dirvec_dp_dirdp_way_info_c7, width: 3
  wire :dirvec_dp_dirdp_inval_pckt_c7, width: 112
  wire :decc_ctl_retdp_err_c8, width: 3
  wire :decc_ctl_bist_data_waddr_c1, width: 2
  wire :deccdp_retdp_data_c8, width: 128
  wire :deccdp_deccdp_arbdp_data_c8, width: 64
  wire :deccdp_retdp_diag_data_c7, width: 39
  wire :deccdp_lda_syndrome_c9, width: 28
  wire :deccdp_check0_c7, width: 6
  wire :deccdp_check1_c7, width: 6
  wire :deccdp_check2_c7, width: 6
  wire :deccdp_check3_c7, width: 6
  wire :csr_l2_steering_tid, width: 5
  wire :csr_csr_rd_data_c8, width: 64
  wire :csr_csr_bist_read_data, width: 13
  wire :csr_ctl_err_state_in, width: 19
  wire :csr_ctl_mux1_synd_sel, width: 2
  wire :csr_ctl_mux2_synd_sel, width: 2
  wire :csr_ctl_mux1_addr_sel, width: 4
  wire :csr_ctl_mux2_addr_sel, width: 3
  wire :csr_ctl_csr_rd_mux1_sel_c7, width: 4
  wire :csr_ctl_csr_rd_mux3_sel_c7, width: 2
  wire :snpctl_rdmad_wr_entry_s2, width: 2
  wire :snpctl_sctag_scbuf_rdma_wren_s2, width: 16
  wire :snpctl_sctag_scbuf_rdma_wrwl_s2, width: 2
  wire :snpdp_snpq_arbdp_addr_px2, width: 40
  wire :snpdp_snpq_arbdp_inst_px2, width: 22
  wire :snpdp_snpq_arbdp_data_px2, width: 64
  wire :snpdp_rdmatag_wr_addr_s2, width: 34
  wire :evicttag_evicttag_addr_px2, width: 40
  wire :evicttag_evict_addr, width: 34
  wire :evicttag_sctag_dram_addr, width: 35
  wire :evicttag_lkup_addr_c1, width: 32
  wire :evicttag_mb_write_addr, width: 40
  wire :evicttag_wb_write_addr, width: 40
  wire :evicttag_vuad_idx_c3, width: 10
  wire :evicttag_wb_read_data, width: 34
  wire :evicttag_rdma_read_data, width: 34
  wire :rdmatag_dout, width: 40
  wire :rdmatag_match, width: 16
  wire :rdmatag_adr_w, width: 16
  wire :rdmatag_din, width: 40
  wire :rdmatag_adr_r, width: 16
  wire :rdmatctl_rdmat_wr_entry_s1, width: 2
  wire :rdmatctl_rdmat_pick_vec, width: 4
  wire :rdmatctl_rdmatctl_mbctl_dep_mbid, width: 4
  wire :rdmatctl_rdmat_wr_wl_s2, width: 4
  wire :rdmatctl_sctag_scbuf_fbwr_wl_r2, width: 3
  wire :rdmatctl_sctag_scbuf_fbrd_wl_c3, width: 3
  wire :rdmatctl_sctag_scbuf_word_c7, width: 4
  wire :rdmatctl_sctag_scbuf_fbwr_wen_r2, width: 16
  wire :rdmatctl_sctag_scbuf_ctag_c7, width: 15
  wire :rdmatctl_rdmat_cam_match_c2, width: 4
  wire :dbgdp_sctag_dbgbus_out, width: 41
  wire :dbgdp_arbdp_dbg_addr_c3, width: 30
  wire :retbuf1_retdp_data_c7, width: 128
  wire :retbuf1_retdp_ecc_c7, width: 28
  wire :retbuf1_retdp_data_c7_buf, width: 128
  wire :retbuf1_retdp_ecc_c7_buf, width: 28
  wire :retdp_retdp_data_c7_buf, width: 128
  wire :retdp_retdp_ecc_c7_buf, width: 28
  wire :retdp_scdata_sctag_decc_c6, width: 156
  wire :retbuf2_retdp_data_c7, width: 128
  wire :retbuf2_retdp_ecc_c7, width: 28
  wire :scbufrep_sctag_scbuf_stdecc_c3, width: 78
  wire :dirrep_inval_mask_dcd_c4, width: 8
  wire :dirrep_dc_rdwr_row_en_c4, width: 4
  wire :dirrep_dc_rdwr_panel_dec_c4, width: 4
  wire :dirrep_dc_lkup_row_dec_c4, width: 4
  wire :dirrep_dc_lkup_panel_dec_c4, width: 4
  wire :dirrep_wr_dc_dir_entry_c4, width: 6
  wire :dirrep_inval_mask_icd_c4, width: 8
  wire :dirrep_ic_rdwr_row_en_c4, width: 4
  wire :dirrep_ic_rdwr_panel_dec_c4, width: 4
  wire :dirrep_ic_lkup_row_dec_c4, width: 4
  wire :dirrep_ic_lkup_panel_dec_c4, width: 4
  wire :dirrep_wr_ic_dir_entry_c4, width: 6
  wire :subarray_0_dout, width: 108
  wire :subarray_0_din, width: 108
  wire :vuadcol_0_data_out_col, width: 26
  wire :vuadcol_0_data_in_l, width: 104
  wire :vuadcol_0_data_in_h, width: 104
  wire :subarray_1_dout, width: 108
  wire :subarray_1_din, width: 108
  wire :subarray_2_dout, width: 108
  wire :subarray_2_din, width: 108
  wire :vuadcol_2_data_out_col, width: 26
  wire :vuadcol_2_data_in_l, width: 104
  wire :vuadcol_2_data_in_h, width: 104
  wire :subarray_3_dout, width: 108
  wire :subarray_3_din, width: 108
  wire :io_left_data_out_io, width: 26
  wire :io_left_array_data_in_buf_top, width: 26
  wire :io_left_array_data_in_buf_bottom, width: 26
  wire :io_left_array_data_in, width: 26
  wire :subarray_4_dout, width: 108
  wire :subarray_4_din, width: 108
  wire :vuadcol_4_data_out_col, width: 26
  wire :vuadcol_4_data_in_l, width: 104
  wire :vuadcol_4_data_in_h, width: 104
  wire :subarray_5_dout, width: 108
  wire :subarray_5_din, width: 108
  wire :subarray_6_dout, width: 108
  wire :subarray_6_din, width: 108
  wire :vuadcol_6_data_out_col, width: 26
  wire :vuadcol_6_data_in_l, width: 104
  wire :vuadcol_6_data_in_h, width: 104
  wire :subarray_7_dout, width: 108
  wire :subarray_7_din, width: 108
  wire :subarray_8_dout, width: 108
  wire :subarray_8_din, width: 108
  wire :vuadcol_8_data_out_col, width: 26
  wire :vuadcol_8_data_in_l, width: 104
  wire :vuadcol_8_data_in_h, width: 104
  wire :subarray_9_dout, width: 108
  wire :subarray_9_din, width: 108
  wire :subarray_10_dout, width: 108
  wire :subarray_10_din, width: 108
  wire :vuadcol_10_data_out_col, width: 26
  wire :vuadcol_10_data_in_l, width: 104
  wire :vuadcol_10_data_in_h, width: 104
  wire :subarray_11_dout, width: 108
  wire :subarray_11_din, width: 108
  wire :io_right_data_out_io, width: 26
  wire :io_right_array_data_in_buf_top, width: 26
  wire :io_right_array_data_in_buf_bottom, width: 26
  wire :io_right_array_data_in, width: 26
  wire :subarray_12_dout, width: 108
  wire :subarray_12_din, width: 108
  wire :vuadcol_12_data_out_col, width: 26
  wire :vuadcol_12_data_in_l, width: 104
  wire :vuadcol_12_data_in_h, width: 104
  wire :subarray_13_dout, width: 108
  wire :subarray_13_din, width: 108
  wire :subarray_14_dout, width: 108
  wire :subarray_14_din, width: 108
  wire :vuadcol_14_data_out_col, width: 26
  wire :vuadcol_14_data_in_l, width: 104
  wire :vuadcol_14_data_in_h, width: 104
  wire :subarray_15_dout, width: 108
  wire :subarray_15_din, width: 108
  wire :vuad_ctl_rd_addr1_r0, width: 5
  wire :vuad_ctl_rd_addr2_r0, width: 5
  wire :vuad_ctl_wr_addr_r0, width: 5
  wire :vuad_ctl_word_en_r0, width: 4
  wire :vuad_ctl_mux1_h_sel_r0, width: 4
  wire :vuad_ctl_mux1_l_sel_r0, width: 4
  wire :vuad_ctl_rd_addr1_r1, width: 5
  wire :vuad_ctl_rd_addr2_r1, width: 5
  wire :vuad_ctl_wr_addr_r1, width: 5
  wire :vuad_ctl_word_en_r1, width: 4
  wire :vuad_ctl_rd_addr1_r2, width: 5
  wire :vuad_ctl_rd_addr2_r2, width: 5
  wire :vuad_ctl_wr_addr_r2, width: 5
  wire :vuad_ctl_word_en_r2, width: 4
  wire :vuad_ctl_mux1_h_sel_r2, width: 4
  wire :vuad_ctl_mux1_l_sel_r2, width: 4
  wire :vuad_ctl_rd_addr1_r3, width: 5
  wire :vuad_ctl_rd_addr2_r3, width: 5
  wire :vuad_ctl_wr_addr_r3, width: 5
  wire :vuad_ctl_word_en_r3, width: 4
  wire :vuad_ctl_rd_addr1_r4, width: 5
  wire :vuad_ctl_rd_addr2_r4, width: 5
  wire :vuad_ctl_wr_addr_r4, width: 5
  wire :vuad_ctl_word_en_r4, width: 4
  wire :vuad_ctl_mux1_h_sel_r4, width: 4
  wire :vuad_ctl_mux1_l_sel_r4, width: 4
  wire :vuad_ctl_rd_addr1_r5, width: 5
  wire :vuad_ctl_rd_addr2_r5, width: 5
  wire :vuad_ctl_wr_addr_r5, width: 5
  wire :vuad_ctl_word_en_r5, width: 4
  wire :vuad_ctl_rd_addr1_r6, width: 5
  wire :vuad_ctl_rd_addr2_r6, width: 5
  wire :vuad_ctl_wr_addr_r6, width: 5
  wire :vuad_ctl_word_en_r6, width: 4
  wire :vuad_ctl_mux1_h_sel_r6, width: 4
  wire :vuad_ctl_mux1_l_sel_r6, width: 4
  wire :vuad_ctl_rd_addr1_r7, width: 5
  wire :vuad_ctl_rd_addr2_r7, width: 5
  wire :vuad_ctl_wr_addr_r7, width: 5
  wire :vuad_ctl_word_en_r7, width: 4
  wire :vuad_ctl_mux_sel, width: 4
  wire :ic_row0_row_hit, width: 32
  wire :ic_row0_rd_data0, width: 32
  wire :ic_row0_rd_data1, width: 32
  wire :ic_row0_rd_data2, width: 32
  wire :ic_row0_rd_data3, width: 32
  wire :ic_ctl_0145_rd_data_en_c4, width: 4
  wire :ic_ctl_0145_wr_data_en_c4, width: 4
  wire :ic_ctl_0145_cam_en_c4, width: 4
  wire :ic_ctl_0145_rw_entry_c4, width: 6
  wire :ic_ctl_0145_inval_mask_c4, width: 8
  wire :ic_ctl_0145_lkup_en_c4_buf, width: 4
  wire :ic_ctl_0145_rw_dec_c4_buf, width: 4
  wire :ic_ctl_2367_rd_data_en_c4, width: 4
  wire :ic_ctl_2367_wr_data_en_c4, width: 4
  wire :ic_ctl_2367_cam_en_c4, width: 4
  wire :ic_ctl_2367_rw_entry_c4, width: 6
  wire :ic_ctl_2367_inval_mask_c4, width: 8
  wire :ic_ctl_2367_lkup_en_c4_buf, width: 4
  wire :ic_ctl_2367_rw_dec_c4_buf, width: 4
  wire :ic_in_04_lkup_wr_data_c5, width: 33
  wire :ic_in_04_rddata_out_c6, width: 32
  wire :ic_in_15_lkup_wr_data_c5, width: 33
  wire :ic_in_15_rddata_out_c6, width: 32
  wire :ic_in_26_lkup_wr_data_c5, width: 33
  wire :ic_in_26_rddata_out_c6, width: 32
  wire :ic_in_37_lkup_wr_data_c5, width: 33
  wire :ic_in_37_rddata_out_c6, width: 32
  wire :ic_row1_row_hit, width: 32
  wire :ic_row1_rd_data0, width: 32
  wire :ic_row1_rd_data1, width: 32
  wire :ic_row1_rd_data2, width: 32
  wire :ic_row1_rd_data3, width: 32
  wire :out_col0_parity_vld
  wire :out_col0_parity_vld_in, width: 3
  wire :out_col1_parity_vld
  wire :out_col1_parity_vld_in, width: 3
  wire :out_col2_parity_vld
  wire :out_col2_parity_vld_in, width: 3
  wire :out_col3_parity_vld_out, width: 3
  wire :out_col3_parity_vld
  wire :ic_buf_row0_lkup_en_c4_buf, width: 8
  wire :ic_buf_row0_inval_mask_c4_buf, width: 8
  wire :ic_buf_row0_rw_dec_c4_buf, width: 8
  wire :ic_buf_row0_rw_entry_c4_buf, width: 6
  wire :ic_buf_row0_lkup_wr_data_c4_buf, width: 33
  wire :ic_buf_row0_rw_row_en_c4, width: 2
  wire :ic_buf_row0_lkup_row_en_c4, width: 2
  wire :ic_buf_row1_lkup_en_c4_buf, width: 8
  wire :ic_buf_row1_inval_mask_c4_buf, width: 8
  wire :ic_buf_row1_rw_dec_c4_buf, width: 8
  wire :ic_buf_row1_rw_entry_c4_buf, width: 6
  wire :ic_buf_row1_lkup_wr_data_c4_buf, width: 33
  wire :ic_buf_row1_rw_row_en_c4, width: 2
  wire :ic_buf_row1_lkup_row_en_c4, width: 2
  wire :ic_row2_row_hit, width: 32
  wire :ic_row2_rd_data0, width: 32
  wire :ic_row2_rd_data1, width: 32
  wire :ic_row2_rd_data2, width: 32
  wire :ic_row2_rd_data3, width: 32
  wire :ic_ctl_89cd_rd_data_en_c4, width: 4
  wire :ic_ctl_89cd_wr_data_en_c4, width: 4
  wire :ic_ctl_89cd_cam_en_c4, width: 4
  wire :ic_ctl_89cd_rw_entry_c4, width: 6
  wire :ic_ctl_89cd_inval_mask_c4, width: 8
  wire :ic_ctl_89cd_lkup_en_c4_buf, width: 4
  wire :ic_ctl_89cd_rw_dec_c4_buf, width: 4
  wire :ic_ctl_abef_rd_data_en_c4, width: 4
  wire :ic_ctl_abef_wr_data_en_c4, width: 4
  wire :ic_ctl_abef_cam_en_c4, width: 4
  wire :ic_ctl_abef_rw_entry_c4, width: 6
  wire :ic_ctl_abef_inval_mask_c4, width: 8
  wire :ic_ctl_abef_lkup_en_c4_buf, width: 4
  wire :ic_ctl_abef_rw_dec_c4_buf, width: 4
  wire :ic_in_8c_lkup_wr_data_c5, width: 33
  wire :ic_in_8c_rddata_out_c6, width: 32
  wire :ic_in_9d_lkup_wr_data_c5, width: 33
  wire :ic_in_9d_rddata_out_c6, width: 32
  wire :ic_in_ae_lkup_wr_data_c5, width: 33
  wire :ic_in_ae_rddata_out_c6, width: 32
  wire :ic_in_bf_lkup_wr_data_c5, width: 33
  wire :ic_in_bf_rddata_out_c6, width: 32
  wire :ic_row3_row_hit, width: 32
  wire :ic_row3_rd_data0, width: 32
  wire :ic_row3_rd_data1, width: 32
  wire :ic_row3_rd_data2, width: 32
  wire :ic_row3_rd_data3, width: 32
  wire :dc_row0_row_hit, width: 32
  wire :dc_row0_rd_data0, width: 32
  wire :dc_row0_rd_data1, width: 32
  wire :dc_row0_rd_data2, width: 32
  wire :dc_row0_rd_data3, width: 32
  wire :dc_ctl_0145_rd_data_en_c4, width: 4
  wire :dc_ctl_0145_wr_data_en_c4, width: 4
  wire :dc_ctl_0145_cam_en_c4, width: 4
  wire :dc_ctl_0145_rw_entry_c4, width: 6
  wire :dc_ctl_0145_inval_mask_c4, width: 8
  wire :dc_ctl_0145_lkup_en_c4_buf, width: 4
  wire :dc_ctl_0145_rw_dec_c4_buf, width: 4
  wire :dc_ctl_2367_rd_data_en_c4, width: 4
  wire :dc_ctl_2367_wr_data_en_c4, width: 4
  wire :dc_ctl_2367_cam_en_c4, width: 4
  wire :dc_ctl_2367_rw_entry_c4, width: 6
  wire :dc_ctl_2367_inval_mask_c4, width: 8
  wire :dc_ctl_2367_lkup_en_c4_buf, width: 4
  wire :dc_ctl_2367_rw_dec_c4_buf, width: 4
  wire :dc_in_04_lkup_wr_data_c5, width: 33
  wire :dc_in_04_rddata_out_c6, width: 32
  wire :dc_in_15_lkup_wr_data_c5, width: 33
  wire :dc_in_15_rddata_out_c6, width: 32
  wire :dc_in_26_lkup_wr_data_c5, width: 33
  wire :dc_in_26_rddata_out_c6, width: 32
  wire :dc_in_37_lkup_wr_data_c5, width: 33
  wire :dc_in_37_rddata_out_c6, width: 32
  wire :dc_row1_row_hit, width: 32
  wire :dc_row1_rd_data0, width: 32
  wire :dc_row1_rd_data1, width: 32
  wire :dc_row1_rd_data2, width: 32
  wire :dc_row1_rd_data3, width: 32
  wire :dc_out_col0_parity_vld
  wire :dc_out_col0_parity_vld_in, width: 3
  wire :dc_out_col1_parity_vld
  wire :dc_out_col1_parity_vld_in, width: 3
  wire :dc_out_col2_parity_vld
  wire :dc_out_col2_parity_vld_in, width: 3
  wire :dc_out_col3_parity_vld_out, width: 3
  wire :dc_out_col3_parity_vld
  wire :dc_buf_row0_lkup_en_c4_buf, width: 8
  wire :dc_buf_row0_inval_mask_c4_buf, width: 8
  wire :dc_buf_row0_rw_dec_c4_buf, width: 8
  wire :dc_buf_row0_rw_entry_c4_buf, width: 6
  wire :dc_buf_row0_lkup_wr_data_c4_buf, width: 33
  wire :dc_buf_row0_rw_row_en_c4, width: 2
  wire :dc_buf_row0_lkup_row_en_c4, width: 2
  wire :dc_buf_row1_lkup_en_c4_buf, width: 8
  wire :dc_buf_row1_inval_mask_c4_buf, width: 8
  wire :dc_buf_row1_rw_dec_c4_buf, width: 8
  wire :dc_buf_row1_rw_entry_c4_buf, width: 6
  wire :dc_buf_row1_lkup_wr_data_c4_buf, width: 33
  wire :dc_buf_row1_rw_row_en_c4, width: 2
  wire :dc_buf_row1_lkup_row_en_c4, width: 2
  wire :dc_row2_row_hit, width: 32
  wire :dc_row2_rd_data0, width: 32
  wire :dc_row2_rd_data1, width: 32
  wire :dc_row2_rd_data2, width: 32
  wire :dc_row2_rd_data3, width: 32
  wire :dc_ctl_89cd_rd_data_en_c4, width: 4
  wire :dc_ctl_89cd_wr_data_en_c4, width: 4
  wire :dc_ctl_89cd_cam_en_c4, width: 4
  wire :dc_ctl_89cd_rw_entry_c4, width: 6
  wire :dc_ctl_89cd_inval_mask_c4, width: 8
  wire :dc_ctl_89cd_lkup_en_c4_buf, width: 4
  wire :dc_ctl_89cd_rw_dec_c4_buf, width: 4
  wire :dc_ctl_abef_rd_data_en_c4, width: 4
  wire :dc_ctl_abef_wr_data_en_c4, width: 4
  wire :dc_ctl_abef_cam_en_c4, width: 4
  wire :dc_ctl_abef_rw_entry_c4, width: 6
  wire :dc_ctl_abef_inval_mask_c4, width: 8
  wire :dc_ctl_abef_lkup_en_c4_buf, width: 4
  wire :dc_ctl_abef_rw_dec_c4_buf, width: 4
  wire :dc_in_8c_lkup_wr_data_c5, width: 33
  wire :dc_in_8c_rddata_out_c6, width: 32
  wire :dc_in_9d_lkup_wr_data_c5, width: 33
  wire :dc_in_9d_rddata_out_c6, width: 32
  wire :dc_in_ae_lkup_wr_data_c5, width: 33
  wire :dc_in_ae_rddata_out_c6, width: 32
  wire :dc_in_bf_lkup_wr_data_c5, width: 33
  wire :dc_in_bf_rddata_out_c6, width: 32
  wire :dc_row3_row_hit, width: 32
  wire :dc_row3_rd_data0, width: 32
  wire :dc_row3_rd_data1, width: 32
  wire :dc_row3_rd_data2, width: 32
  wire :dc_row3_rd_data3, width: 32
  wire :dirg_buf_lkup_wr_data_up_buf, width: 33
  wire :dirg_buf_lkup_wr_data_dn_buf, width: 33
  wire :red_hdr_fuse_ary_rid, width: 6
  wire :red_hdr_fuse_ary_repair_value, width: 8
  wire :red_hdr_fuse_ary_repair_en, width: 2
  wire :red_hdr_ary_fuse_repair_value, width: 8
  wire :ic_rd_en_row0_1_0, width: 2
  wire :ic_rd_en_row0_3_2, width: 2
  wire :ic_rd_en_row1_1_0, width: 2
  wire :ic_rd_en_row1_3_2, width: 2
  wire :ic_wr_en_row0_1_0, width: 2
  wire :ic_wr_en_row0_3_2, width: 2
  wire :ic_wr_en_row1_1_0, width: 2
  wire :ic_wr_en_row1_3_2, width: 2
  wire :ic_cam_en_row0_1_0, width: 2
  wire :ic_cam_en_row0_3_2, width: 2
  wire :ic_cam_en_row1_1_0, width: 2
  wire :ic_cam_en_row1_3_2, width: 2
  wire :ic_rd_en_row2_1_0, width: 2
  wire :ic_rd_en_row2_3_2, width: 2
  wire :ic_rd_en_row3_1_0, width: 2
  wire :ic_rd_en_row3_3_2, width: 2
  wire :ic_wr_en_row2_1_0, width: 2
  wire :ic_wr_en_row2_3_2, width: 2
  wire :ic_wr_en_row3_1_0, width: 2
  wire :ic_wr_en_row3_3_2, width: 2
  wire :ic_cam_en_row2_1_0, width: 2
  wire :ic_cam_en_row2_3_2, width: 2
  wire :ic_cam_en_row3_1_0, width: 2
  wire :ic_cam_en_row3_3_2, width: 2
  wire :dc_rd_en_row0_1_0, width: 2
  wire :dc_rd_en_row0_3_2, width: 2
  wire :dc_rd_en_row1_1_0, width: 2
  wire :dc_rd_en_row1_3_2, width: 2
  wire :dc_wr_en_row0_1_0, width: 2
  wire :dc_wr_en_row0_3_2, width: 2
  wire :dc_wr_en_row1_1_0, width: 2
  wire :dc_wr_en_row1_3_2, width: 2
  wire :dc_cam_en_row0_1_0, width: 2
  wire :dc_cam_en_row0_3_2, width: 2
  wire :dc_cam_en_row1_1_0, width: 2
  wire :dc_cam_en_row1_3_2, width: 2
  wire :dc_rd_en_row2_1_0, width: 2
  wire :dc_rd_en_row2_3_2, width: 2
  wire :dc_rd_en_row3_1_0, width: 2
  wire :dc_rd_en_row3_3_2, width: 2
  wire :dc_wr_en_row2_1_0, width: 2
  wire :dc_wr_en_row2_3_2, width: 2
  wire :dc_wr_en_row3_1_0, width: 2
  wire :dc_wr_en_row3_3_2, width: 2
  wire :dc_cam_en_row2_1_0, width: 2
  wire :dc_cam_en_row2_3_2, width: 2
  wire :dc_cam_en_row3_1_0, width: 2
  wire :dc_cam_en_row3_3_2, width: 2

  instance :slow_rep_f, SctagSlowRptr
  port [:slow_rep_f, :areset_l_0_buf] => :areset_l_0_buf_f
  port [:slow_rep_f, :areset_l_1_buf] => :areset_l_1_buf_f
  port [:slow_rep_f, :scan_enable_0_buf] => :scan_enable_0_buf_f
  port [:slow_rep_f, :scan_enable_1_buf] => :scan_enable_1_buf_f
  port [:slow_rep_f, :sehold_0_buf] => :sehold_0_buf_f
  port [:slow_rep_f, :sehold_1_buf] => :sehold_1_buf_f
  port [:slow_rep_f, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_f
  port [:slow_rep_f, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_f
  port [:slow_rep_f, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_f
  port [:slow_rep_f, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_f
  port :arst_l => [:slow_rep_f, :areset_l_0]
  port :arst_l => [:slow_rep_f, :areset_l_1]
  port :slow_rep_f_greset_l_0 => [:slow_rep_f, :greset_l_0]
  port :slow_rep_f_greset_l_1 => [:slow_rep_f, :greset_l_1]
  port :se => [:slow_rep_f, :scan_enable_0]
  port :se => [:slow_rep_f, :scan_enable_1]
  port :sehold => [:slow_rep_f, :sehold_0]
  port :sehold => [:slow_rep_f, :sehold_1]
  port :mux_drive_disable => [:slow_rep_f, :mux_drive_disable_0]
  port :mux_drive_disable => [:slow_rep_f, :mux_drive_disable_1]
  port :mem_write_disable => [:slow_rep_f, :mem_write_disable_0]
  port :mem_write_disable => [:slow_rep_f, :mem_write_disable_1]
  port :slow_rep_f_sig0 => [:slow_rep_f, :sig0]
  port :slow_rep_f_sig1 => [:slow_rep_f, :sig1]
  port :slow_rep_f_sig2 => [:slow_rep_f, :sig2]
  port :slow_rep_f_sig3 => [:slow_rep_f, :sig3]

  instance :slow_rep_c, SctagSlowRptr
  port [:slow_rep_c, :areset_l_0_buf] => :areset_l_0_buf_c
  port [:slow_rep_c, :areset_l_1_buf] => :areset_l_1_buf_c
  port [:slow_rep_c, :scan_enable_0_buf] => :scan_enable_0_buf_c
  port [:slow_rep_c, :scan_enable_1_buf] => :scan_enable_1_buf_c
  port [:slow_rep_c, :sehold_0_buf] => :sehold_0_buf_c
  port [:slow_rep_c, :sehold_1_buf] => :sehold_1_buf_c
  port [:slow_rep_c, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_c
  port [:slow_rep_c, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_c
  port [:slow_rep_c, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_c
  port [:slow_rep_c, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_c
  port [:slow_rep_c, :sig0_buf] => :scanin_buf
  port :areset_l_1_buf_f => [:slow_rep_c, :areset_l_0]
  port :areset_l_1_buf_f => [:slow_rep_c, :areset_l_1]
  port :slow_rep_c_greset_l_0 => [:slow_rep_c, :greset_l_0]
  port :slow_rep_c_greset_l_1 => [:slow_rep_c, :greset_l_1]
  port :scan_enable_1_buf_f => [:slow_rep_c, :scan_enable_0]
  port :scan_enable_1_buf_f => [:slow_rep_c, :scan_enable_1]
  port :sehold_1_buf_f => [:slow_rep_c, :sehold_0]
  port :sehold_1_buf_f => [:slow_rep_c, :sehold_1]
  port :mux_drive_disable_1_buf_f => [:slow_rep_c, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_f => [:slow_rep_c, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_f => [:slow_rep_c, :mem_write_disable_0]
  port :mem_write_disable_1_buf_f => [:slow_rep_c, :mem_write_disable_1]
  port :ctu_sctag_scanin_buf1 => [:slow_rep_c, :sig0]
  port :slow_rep_c_sig1 => [:slow_rep_c, :sig1]
  port :slow_rep_c_sig2 => [:slow_rep_c, :sig2]
  port :slow_rep_c_sig3 => [:slow_rep_c, :sig3]

  instance :slow_rep_d, SctagSlowRptr
  port [:slow_rep_d, :areset_l_0_buf] => :areset_l_0_buf_d
  port [:slow_rep_d, :scan_enable_0_buf] => :scan_enable_0_buf_d
  port [:slow_rep_d, :sehold_0_buf] => :sehold_0_buf_d
  port [:slow_rep_d, :sehold_1_buf] => :sehold_1_buf_d
  port [:slow_rep_d, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_d
  port [:slow_rep_d, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_d
  port :areset_l_1_buf_c => [:slow_rep_d, :areset_l_0]
  port :slow_rep_d_areset_l_1 => [:slow_rep_d, :areset_l_1]
  port :slow_rep_d_greset_l_0 => [:slow_rep_d, :greset_l_0]
  port :slow_rep_d_greset_l_1 => [:slow_rep_d, :greset_l_1]
  port :scan_enable_1_buf_c => [:slow_rep_d, :scan_enable_0]
  port :slow_rep_d_scan_enable_1 => [:slow_rep_d, :scan_enable_1]
  port :sehold_1_buf_c => [:slow_rep_d, :sehold_0]
  port :sehold_1_buf_c => [:slow_rep_d, :sehold_1]
  port :mux_drive_disable_1_buf_c => [:slow_rep_d, :mux_drive_disable_0]
  port :slow_rep_d_mux_drive_disable_1 => [:slow_rep_d, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_c => [:slow_rep_d, :mem_write_disable_0]
  port :slow_rep_d_mem_write_disable_1 => [:slow_rep_d, :mem_write_disable_1]
  port :slow_rep_d_sig0 => [:slow_rep_d, :sig0]
  port :slow_rep_d_sig1 => [:slow_rep_d, :sig1]
  port :slow_rep_d_sig2 => [:slow_rep_d, :sig2]
  port :slow_rep_d_sig3 => [:slow_rep_d, :sig3]

  instance :slow_rep_b, SctagSlowRptr
  port [:slow_rep_b, :areset_l_0_buf] => :areset_l_0_buf_b
  port [:slow_rep_b, :areset_l_1_buf] => :areset_l_1_buf_b
  port [:slow_rep_b, :scan_enable_0_buf] => :scan_enable_0_buf_b
  port [:slow_rep_b, :scan_enable_1_buf] => :scan_enable_1_buf_b
  port [:slow_rep_b, :sehold_0_buf] => :sehold_0_buf_b
  port [:slow_rep_b, :sehold_1_buf] => :sehold_1_buf_b
  port [:slow_rep_b, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_b
  port [:slow_rep_b, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_b
  port [:slow_rep_b, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_b
  port [:slow_rep_b, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_b
  port :areset_l_1_buf_f => [:slow_rep_b, :areset_l_0]
  port :areset_l_1_buf_f => [:slow_rep_b, :areset_l_1]
  port :slow_rep_b_greset_l_0 => [:slow_rep_b, :greset_l_0]
  port :slow_rep_b_greset_l_1 => [:slow_rep_b, :greset_l_1]
  port :scan_enable_1_buf_f => [:slow_rep_b, :scan_enable_0]
  port :scan_enable_1_buf_f => [:slow_rep_b, :scan_enable_1]
  port :sehold_0_buf_f => [:slow_rep_b, :sehold_0]
  port :sehold_0_buf_f => [:slow_rep_b, :sehold_1]
  port :mux_drive_disable_1_buf_f => [:slow_rep_b, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_f => [:slow_rep_b, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_f => [:slow_rep_b, :mem_write_disable_0]
  port :mem_write_disable_1_buf_f => [:slow_rep_b, :mem_write_disable_1]
  port :slow_rep_b_sig0 => [:slow_rep_b, :sig0]
  port :slow_rep_b_sig1 => [:slow_rep_b, :sig1]
  port :slow_rep_b_sig2 => [:slow_rep_b, :sig2]
  port :slow_rep_b_sig3 => [:slow_rep_b, :sig3]

  instance :slow_rep_a, SctagSlowRptr
  port [:slow_rep_a, :areset_l_0_buf] => :areset_l_0_buf_a
  port [:slow_rep_a, :areset_l_1_buf] => :areset_l_1_buf_a
  port [:slow_rep_a, :scan_enable_0_buf] => :scan_enable_0_buf_a
  port [:slow_rep_a, :scan_enable_1_buf] => :scan_enable_1_buf_a
  port [:slow_rep_a, :sehold_0_buf] => :sehold_0_buf_a
  port [:slow_rep_a, :sehold_1_buf] => :sehold_1_buf_a
  port [:slow_rep_a, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_a
  port [:slow_rep_a, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_a
  port [:slow_rep_a, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_a
  port [:slow_rep_a, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_a
  port :areset_l_1_buf_b => [:slow_rep_a, :areset_l_0]
  port :areset_l_1_buf_b => [:slow_rep_a, :areset_l_1]
  port :slow_rep_a_greset_l_0 => [:slow_rep_a, :greset_l_0]
  port :slow_rep_a_greset_l_1 => [:slow_rep_a, :greset_l_1]
  port :scan_enable_1_buf_b => [:slow_rep_a, :scan_enable_0]
  port :scan_enable_1_buf_b => [:slow_rep_a, :scan_enable_1]
  port :sehold_1_buf_b => [:slow_rep_a, :sehold_0]
  port :sehold_1_buf_b => [:slow_rep_a, :sehold_1]
  port :mux_drive_disable_1_buf_b => [:slow_rep_a, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_b => [:slow_rep_a, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_b => [:slow_rep_a, :mem_write_disable_0]
  port :mem_write_disable_1_buf_b => [:slow_rep_a, :mem_write_disable_1]
  port :slow_rep_a_sig0 => [:slow_rep_a, :sig0]
  port :slow_rep_a_sig1 => [:slow_rep_a, :sig1]
  port :slow_rep_a_sig2 => [:slow_rep_a, :sig2]
  port :slow_rep_a_sig3 => [:slow_rep_a, :sig3]

  instance :slow_rep_g, SctagSlowRptr
  port [:slow_rep_g, :areset_l_0_buf] => :areset_l_0_buf_g
  port [:slow_rep_g, :areset_l_1_buf] => :areset_l_1_buf_g
  port [:slow_rep_g, :greset_l_0_buf] => :greset_l_0_buf_g
  port [:slow_rep_g, :scan_enable_0_buf] => :scan_enable_0_buf_g
  port [:slow_rep_g, :scan_enable_1_buf] => :scan_enable_1_buf_g
  port [:slow_rep_g, :sehold_0_buf] => :sehold_0_buf_g
  port [:slow_rep_g, :sehold_1_buf] => :sehold_1_buf_g
  port [:slow_rep_g, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_g
  port [:slow_rep_g, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_g
  port [:slow_rep_g, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_g
  port [:slow_rep_g, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_g
  port :areset_l_1_buf_a => [:slow_rep_g, :areset_l_0]
  port :areset_l_1_buf_a => [:slow_rep_g, :areset_l_1]
  port :cluster_grst_l_buf_g => [:slow_rep_g, :greset_l_0]
  port :slow_rep_g_greset_l_1 => [:slow_rep_g, :greset_l_1]
  port :scan_enable_1_buf_a => [:slow_rep_g, :scan_enable_0]
  port :scan_enable_1_buf_a => [:slow_rep_g, :scan_enable_1]
  port :sehold_1_buf_a => [:slow_rep_g, :sehold_0]
  port :sehold_1_buf_a => [:slow_rep_g, :sehold_1]
  port :mux_drive_disable_1_buf_a => [:slow_rep_g, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_a => [:slow_rep_g, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_a => [:slow_rep_g, :mem_write_disable_0]
  port :mem_write_disable_1_buf_a => [:slow_rep_g, :mem_write_disable_1]
  port :slow_rep_g_sig0 => [:slow_rep_g, :sig0]
  port :slow_rep_g_sig1 => [:slow_rep_g, :sig1]
  port :slow_rep_g_sig2 => [:slow_rep_g, :sig2]
  port :slow_rep_g_sig3 => [:slow_rep_g, :sig3]

  instance :slow_rep_h, SctagSlowRptr
  port [:slow_rep_h, :areset_l_0_buf] => :areset_l_0_buf_h
  port [:slow_rep_h, :areset_l_1_buf] => :areset_l_1_buf_h
  port [:slow_rep_h, :greset_l_0_buf] => :greset_l_0_buf_h
  port [:slow_rep_h, :scan_enable_0_buf] => :scan_enable_0_buf_h
  port [:slow_rep_h, :scan_enable_1_buf] => :scan_enable_1_buf_h
  port [:slow_rep_h, :sehold_0_buf] => :sehold_0_buf_h
  port [:slow_rep_h, :sehold_1_buf] => :sehold_1_buf_h
  port [:slow_rep_h, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_h
  port [:slow_rep_h, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_h
  port [:slow_rep_h, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_h
  port [:slow_rep_h, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_h
  port [:slow_rep_h, :sig0_buf] => :scannet_86_d1
  port [:slow_rep_h, :sig1_buf] => :scannet_86_d2
  port [:slow_rep_h, :sig2_buf] => :scannet_86_d3
  port :areset_l_1_buf_f => [:slow_rep_h, :areset_l_0]
  port :areset_l_1_buf_f => [:slow_rep_h, :areset_l_1]
  port :cluster_grst_l_buf_h => [:slow_rep_h, :greset_l_0]
  port :slow_rep_h_greset_l_1 => [:slow_rep_h, :greset_l_1]
  port :scan_enable_1_buf_f => [:slow_rep_h, :scan_enable_0]
  port :scan_enable_1_buf_f => [:slow_rep_h, :scan_enable_1]
  port :sehold_1_buf_f => [:slow_rep_h, :sehold_0]
  port :sehold_1_buf_f => [:slow_rep_h, :sehold_1]
  port :mux_drive_disable_1_buf_f => [:slow_rep_h, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_f => [:slow_rep_h, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_f => [:slow_rep_h, :mem_write_disable_0]
  port :mem_write_disable_1_buf_f => [:slow_rep_h, :mem_write_disable_1]
  port :scannet_86 => [:slow_rep_h, :sig0]
  port :scannet_86_d1 => [:slow_rep_h, :sig1]
  port :scannet_86_d2 => [:slow_rep_h, :sig2]
  port :slow_rep_h_sig3 => [:slow_rep_h, :sig3]

  instance :slow_rep_i, SctagSlowRptr
  port [:slow_rep_i, :areset_l_0_buf] => :areset_l_0_buf_i
  port [:slow_rep_i, :areset_l_1_buf] => :areset_l_1_buf_i
  port [:slow_rep_i, :greset_l_0_buf] => :greset_l_0_buf_i
  port [:slow_rep_i, :scan_enable_0_buf] => :scan_enable_0_buf_i
  port [:slow_rep_i, :scan_enable_1_buf] => :scan_enable_1_buf_i
  port [:slow_rep_i, :sehold_0_buf] => :sehold_0_buf_i
  port [:slow_rep_i, :sehold_1_buf] => :sehold_1_buf_i
  port [:slow_rep_i, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_i
  port [:slow_rep_i, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_i
  port [:slow_rep_i, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_i
  port [:slow_rep_i, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_i
  port :areset_l_1_buf_g => [:slow_rep_i, :areset_l_0]
  port :areset_l_1_buf_g => [:slow_rep_i, :areset_l_1]
  port :cluster_grst_l_buf_i => [:slow_rep_i, :greset_l_0]
  port :slow_rep_i_greset_l_1 => [:slow_rep_i, :greset_l_1]
  port :scan_enable_1_buf_g => [:slow_rep_i, :scan_enable_0]
  port :scan_enable_1_buf_g => [:slow_rep_i, :scan_enable_1]
  port :sehold_1_buf_g => [:slow_rep_i, :sehold_0]
  port :sehold_1_buf_g => [:slow_rep_i, :sehold_1]
  port :mux_drive_disable_1_buf_g => [:slow_rep_i, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_g => [:slow_rep_i, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_g => [:slow_rep_i, :mem_write_disable_0]
  port :mem_write_disable_1_buf_g => [:slow_rep_i, :mem_write_disable_1]
  port :slow_rep_i_sig0 => [:slow_rep_i, :sig0]
  port :slow_rep_i_sig1 => [:slow_rep_i, :sig1]
  port :slow_rep_i_sig2 => [:slow_rep_i, :sig2]
  port :slow_rep_i_sig3 => [:slow_rep_i, :sig3]

  instance :slow_rep_j, SctagSlowRptr
  port [:slow_rep_j, :areset_l_0_buf] => :areset_l_0_buf_j
  port [:slow_rep_j, :areset_l_1_buf] => :areset_l_1_buf_j
  port [:slow_rep_j, :greset_l_0_buf] => :greset_l_0_buf_j
  port [:slow_rep_j, :scan_enable_0_buf] => :scan_enable_0_buf_j
  port [:slow_rep_j, :scan_enable_1_buf] => :scan_enable_1_buf_j
  port [:slow_rep_j, :sehold_0_buf] => :sehold_0_buf_j
  port [:slow_rep_j, :sehold_1_buf] => :sehold_1_buf_j
  port [:slow_rep_j, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_j
  port [:slow_rep_j, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_j
  port [:slow_rep_j, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_j
  port [:slow_rep_j, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_j
  port [:slow_rep_j, :sig2_buf] => :tagctl_nonmem_comp_c6_rep1
  port [:slow_rep_j, :sig3_buf] => :tagctl_rdma_wr_comp_c4_rep1
  port :areset_l_1_buf_i => [:slow_rep_j, :areset_l_0]
  port :areset_l_1_buf_i => [:slow_rep_j, :areset_l_1]
  port :cluster_grst_l_buf_j => [:slow_rep_j, :greset_l_0]
  port :slow_rep_j_greset_l_1 => [:slow_rep_j, :greset_l_1]
  port :scan_enable_1_buf_i => [:slow_rep_j, :scan_enable_0]
  port :scan_enable_1_buf_i => [:slow_rep_j, :scan_enable_1]
  port :sehold_1_buf_i => [:slow_rep_j, :sehold_0]
  port :sehold_1_buf_i => [:slow_rep_j, :sehold_1]
  port :mux_drive_disable_1_buf_i => [:slow_rep_j, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_i => [:slow_rep_j, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_i => [:slow_rep_j, :mem_write_disable_0]
  port :mem_write_disable_1_buf_i => [:slow_rep_j, :mem_write_disable_1]
  port :slow_rep_j_sig0 => [:slow_rep_j, :sig0]
  port :slow_rep_j_sig1 => [:slow_rep_j, :sig1]
  port :tagctl_nonmem_comp_c6 => [:slow_rep_j, :sig2]
  port :tagctl_rdma_wr_comp_c4 => [:slow_rep_j, :sig3]

  instance :slow_rep_k, SctagSlowRptr
  port [:slow_rep_k, :areset_l_0_buf] => :areset_l_0_buf_k
  port [:slow_rep_k, :areset_l_1_buf] => :areset_l_1_buf_k
  port [:slow_rep_k, :greset_l_0_buf] => :greset_l_0_buf_k
  port [:slow_rep_k, :greset_l_1_buf] => :adbginit_l_rep1
  port [:slow_rep_k, :scan_enable_0_buf] => :scan_enable_0_buf_k
  port [:slow_rep_k, :scan_enable_1_buf] => :scan_enable_1_buf_k
  port [:slow_rep_k, :sehold_0_buf] => :sehold_0_buf_k
  port [:slow_rep_k, :sehold_1_buf] => :sehold_1_buf_k
  port [:slow_rep_k, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_k
  port [:slow_rep_k, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_k
  port [:slow_rep_k, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_k
  port [:slow_rep_k, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_k
  port [:slow_rep_k, :sig0_buf] => :scannet_109_buf
  port [:slow_rep_k, :sig1_buf] => :wb_read_wl_3_rep1
  port [:slow_rep_k, :sig2_buf] => :wb_read_wl_7_rep1
  port :areset_l_1_buf_j => [:slow_rep_k, :areset_l_0]
  port :areset_l_1_buf_j => [:slow_rep_k, :areset_l_1]
  port :cluster_grst_l_buf_k => [:slow_rep_k, :greset_l_0]
  port :adbginit_l => [:slow_rep_k, :greset_l_1]
  port :scan_enable_1_buf_j => [:slow_rep_k, :scan_enable_0]
  port :scan_enable_1_buf_j => [:slow_rep_k, :scan_enable_1]
  port :sehold_1_buf_j => [:slow_rep_k, :sehold_0]
  port :sehold_1_buf_j => [:slow_rep_k, :sehold_1]
  port :mux_drive_disable_1_buf_j => [:slow_rep_k, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_j => [:slow_rep_k, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_j => [:slow_rep_k, :mem_write_disable_0]
  port :mem_write_disable_1_buf_j => [:slow_rep_k, :mem_write_disable_1]
  port :scannet_109 => [:slow_rep_k, :sig0]
  port :slow_rep_k_sig1 => [:slow_rep_k, :sig1]
  port :slow_rep_k_sig2 => [:slow_rep_k, :sig2]
  port :slow_rep_k_sig3 => [:slow_rep_k, :sig3]

  instance :slow_rep_l, SctagSlowRptr
  port [:slow_rep_l, :areset_l_0_buf] => :areset_l_0_buf_l
  port [:slow_rep_l, :areset_l_1_buf] => :areset_l_1_buf_l
  port [:slow_rep_l, :greset_l_0_buf] => :greset_l_0_buf_l
  port [:slow_rep_l, :greset_l_1_buf] => :scannet_92_a_rep1
  port [:slow_rep_l, :scan_enable_0_buf] => :scan_enable_0_buf_l
  port [:slow_rep_l, :scan_enable_1_buf] => :scan_enable_1_buf_l
  port [:slow_rep_l, :sehold_0_buf] => :sehold_0_buf_l
  port [:slow_rep_l, :sehold_1_buf] => :sehold_1_buf_l
  port [:slow_rep_l, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_l
  port [:slow_rep_l, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_l
  port [:slow_rep_l, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_l
  port [:slow_rep_l, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_l
  port :areset_l_1_buf_k => [:slow_rep_l, :areset_l_0]
  port :areset_l_1_buf_k => [:slow_rep_l, :areset_l_1]
  port :cluster_grst_l_buf_l => [:slow_rep_l, :greset_l_0]
  port :scannet_92_a => [:slow_rep_l, :greset_l_1]
  port :scan_enable_1_buf_k => [:slow_rep_l, :scan_enable_0]
  port :scan_enable_1_buf_k => [:slow_rep_l, :scan_enable_1]
  port :sehold_1_buf_k => [:slow_rep_l, :sehold_0]
  port :sehold_1_buf_k => [:slow_rep_l, :sehold_1]
  port :mux_drive_disable_1_buf_k => [:slow_rep_l, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_k => [:slow_rep_l, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_k => [:slow_rep_l, :mem_write_disable_0]
  port :mem_write_disable_1_buf_k => [:slow_rep_l, :mem_write_disable_1]
  port :slow_rep_l_sig0 => [:slow_rep_l, :sig0]
  port :slow_rep_l_sig1 => [:slow_rep_l, :sig1]
  port :slow_rep_l_sig2 => [:slow_rep_l, :sig2]
  port :slow_rep_l_sig3 => [:slow_rep_l, :sig3]

  instance :slow_rep_m, SctagSlowRptr
  port [:slow_rep_m, :areset_l_0_buf] => :areset_l_0_buf_m
  port [:slow_rep_m, :areset_l_1_buf] => :areset_l_1_buf_m
  port [:slow_rep_m, :greset_l_0_buf] => :cluster_grst_l_buf_g
  port [:slow_rep_m, :greset_l_1_buf] => :cluster_grst_l_buf_i
  port [:slow_rep_m, :scan_enable_0_buf] => :scan_enable_0_buf_m
  port [:slow_rep_m, :scan_enable_1_buf] => :scan_enable_1_buf_m
  port [:slow_rep_m, :sehold_0_buf] => :sehold_0_buf_m
  port [:slow_rep_m, :sehold_1_buf] => :sehold_1_buf_m
  port [:slow_rep_m, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_m
  port [:slow_rep_m, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_m
  port [:slow_rep_m, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_m
  port [:slow_rep_m, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_m
  port [:slow_rep_m, :sig0_buf] => :cluster_grst_l_buf_h
  port [:slow_rep_m, :sig1_buf] => :cluster_grst_l_buf_j
  port [:slow_rep_m, :sig2_buf] => :cluster_grst_l_buf_l
  port [:slow_rep_m, :sig3_buf] => :cluster_grst_l_buf_k
  port :areset_l_1_buf_l => [:slow_rep_m, :areset_l_0]
  port :areset_l_1_buf_l => [:slow_rep_m, :areset_l_1]
  port :cluster_grst_l => [:slow_rep_m, :greset_l_0]
  port :cluster_grst_l => [:slow_rep_m, :greset_l_1]
  port :scan_enable_1_buf_l => [:slow_rep_m, :scan_enable_0]
  port :scan_enable_1_buf_l => [:slow_rep_m, :scan_enable_1]
  port :sehold_1_buf_l => [:slow_rep_m, :sehold_0]
  port :sehold_1_buf_l => [:slow_rep_m, :sehold_1]
  port :mux_drive_disable_1_buf_l => [:slow_rep_m, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_l => [:slow_rep_m, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_l => [:slow_rep_m, :mem_write_disable_0]
  port :mem_write_disable_1_buf_l => [:slow_rep_m, :mem_write_disable_1]
  port :cluster_grst_l => [:slow_rep_m, :sig0]
  port :cluster_grst_l => [:slow_rep_m, :sig1]
  port :cluster_grst_l => [:slow_rep_m, :sig2]
  port :cluster_grst_l => [:slow_rep_m, :sig3]

  instance :slow_rep_n, SctagSlowRptr
  port [:slow_rep_n, :areset_l_0_buf] => :areset_l_0_buf_n
  port [:slow_rep_n, :areset_l_1_buf] => :areset_l_1_buf_n
  port [:slow_rep_n, :scan_enable_0_buf] => :scan_enable_0_buf_n
  port [:slow_rep_n, :scan_enable_1_buf] => :scan_enable_1_buf_n
  port [:slow_rep_n, :sehold_0_buf] => :sehold_0_buf_n
  port [:slow_rep_n, :sehold_1_buf] => :sehold_1_buf_n
  port [:slow_rep_n, :mux_drive_disable_0_buf] => :mux_drive_disable_0_buf_n
  port [:slow_rep_n, :mux_drive_disable_1_buf] => :mux_drive_disable_1_buf_n
  port [:slow_rep_n, :mem_write_disable_0_buf] => :mem_write_disable_0_buf_n
  port [:slow_rep_n, :mem_write_disable_1_buf] => :mem_write_disable_1_buf_n
  port :areset_l_1_buf_m => [:slow_rep_n, :areset_l_0]
  port :areset_l_1_buf_m => [:slow_rep_n, :areset_l_1]
  port :slow_rep_n_greset_l_0 => [:slow_rep_n, :greset_l_0]
  port :slow_rep_n_greset_l_1 => [:slow_rep_n, :greset_l_1]
  port :scan_enable_1_buf_m => [:slow_rep_n, :scan_enable_0]
  port :scan_enable_1_buf_m => [:slow_rep_n, :scan_enable_1]
  port :sehold_1_buf_m => [:slow_rep_n, :sehold_0]
  port :sehold_1_buf_m => [:slow_rep_n, :sehold_1]
  port :mux_drive_disable_1_buf_m => [:slow_rep_n, :mux_drive_disable_0]
  port :mux_drive_disable_1_buf_m => [:slow_rep_n, :mux_drive_disable_1]
  port :mem_write_disable_1_buf_m => [:slow_rep_n, :mem_write_disable_0]
  port :mem_write_disable_1_buf_m => [:slow_rep_n, :mem_write_disable_1]
  port :slow_rep_n_sig0 => [:slow_rep_n, :sig0]
  port :slow_rep_n_sig1 => [:slow_rep_n, :sig1]
  port :slow_rep_n_sig2 => [:slow_rep_n, :sig2]
  port :slow_rep_n_sig3 => [:slow_rep_n, :sig3]

  instance :header, BwClkClSctagCmp
  port :phase_10ps => [:header, :phase_10ps]
  port [:header, :dbginit_l] => :dbginit_l
  port [:header, :cluster_grst_l] => :cluster_grst_l
  port [:header, :rclk] => :rclk
  port [:header, :so] => :scannet_92_a
  port :cmp_gclk => [:header, :gclk]
  port :cluster_cken => [:header, :cluster_cken]
  port :areset_l_1_buf_l => [:header, :arst_l]
  port :grst_l => [:header, :grst_l]
  port :adbginit_l_rep1 => [:header, :adbginit_l]
  port :gdbginit_l => [:header, :gdbginit_l]
  port :scannet_92 => [:header, :si]
  port :scan_enable_0_buf_l => [:header, :se]

  instance :sig_rptr_1, SctagSigRptr
  port [:sig_rptr_1, :fast_sig_buf] => :sig_rptr_1_fast_sig_buf
  port :sig_rptr_1_fast_sig => [:sig_rptr_1, :fast_sig]

  instance :stdatarep1, SctagStdatarep
  port [:stdatarep1, :sctag_scdata_stdecc_c2] => :stdatarep1_sctag_scdata_stdecc_c2
  port :arbdp_store_data_c2 => [:stdatarep1, :arbdp_store_data_c2]

  instance :stdatarep2, SctagStdatarep
  port [:stdatarep2, :rep_store_data_c2] => :stdatarep2_rep_store_data_c2
  port [:stdatarep2, :sctag_scdata_stdecc_c2] => :stdatarep2_sctag_scdata_stdecc_c2
  port :arbdp_store_data_c2_buf => [:stdatarep2, :arbdp_store_data_c2]

  instance :tagctlrep, SctagTagctlrep
  port [:tagctlrep, :sctag_scdata_set_c2] => :tagctlrep_sctag_scdata_set_c2
  port [:tagctlrep, :sctag_scdata_way_sel_c2] => :tagctlrep_sctag_scdata_way_sel_c2
  port [:tagctlrep, :sctag_scdata_col_offset_c2] => :tagctlrep_sctag_scdata_col_offset_c2
  port [:tagctlrep, :sctag_scdata_rd_wr_c2] => :sctag_scdata_rd_wr_c2
  port [:tagctlrep, :sctag_scdata_word_en_c2] => :tagctlrep_sctag_scdata_word_en_c2
  port [:tagctlrep, :sctag_scdata_fbrd_c3] => :sctag_scdata_fbrd_c3
  port [:tagctlrep, :sctag_scdata_fb_hit_c3] => :sctag_scdata_fb_hit_c3
  port :scdata_set_c2 => [:tagctlrep, :scdata_set_c2]
  port :scdata_way_sel_c2 => [:tagctlrep, :scdata_way_sel_c2]
  port :scdata_col_offset_c2 => [:tagctlrep, :scdata_col_offset_c2]
  port :scdata_rd_wr_c2 => [:tagctlrep, :scdata_rd_wr_c2]
  port :scdata_word_en_c2 => [:tagctlrep, :scdata_word_en_c2]
  port :scdata_fbrd_c3 => [:tagctlrep, :scdata_fbrd_c3]
  port :scdata_fb_hit_c3 => [:tagctlrep, :scdata_fb_hit_c3]

  instance :vuaddp_ctl, SctagVuaddpCtl
  port [:vuaddp_ctl, :so] => :scannet_92
  port [:vuaddp_ctl, :vuad_sel_c2] => :vuad_sel_c2
  port [:vuaddp_ctl, :vuad_sel_c2_d1] => :vuad_sel_c2_d1
  port [:vuaddp_ctl, :vuad_sel_c2orc3] => :vuad_sel_c2orc3
  port [:vuaddp_ctl, :vuad_sel_c4] => :vuad_sel_c4
  port [:vuaddp_ctl, :vuad_sel_rd] => :vuad_sel_rd
  port [:vuaddp_ctl, :vuad_tagdp_sel_c2_d1] => :vuad_tagdp_sel_c2_d1
  port [:vuaddp_ctl, :st_to_data_array_c3] => :st_to_data_array_c3
  port [:vuaddp_ctl, :wr64_inst_c3] => :wr64_inst_c3
  port [:vuaddp_ctl, :vuad_evict_c3] => :vuad_evict_c3
  port [:vuaddp_ctl, :alloc_set_cond_c3] => :alloc_set_cond_c3
  port [:vuaddp_ctl, :alloc_rst_cond_c3] => :alloc_rst_cond_c3
  port [:vuaddp_ctl, :vuad_error_c8] => :vuad_error_c8
  port [:vuaddp_ctl, :hit_wayvld_c3] => :vuaddp_ctl_hit_wayvld_c3
  port [:vuaddp_ctl, :fill_way_c3] => :vuaddp_ctl_fill_way_c3
  port [:vuaddp_ctl, :lru_way_c3] => :vuaddp_ctl_lru_way_c3
  port [:vuaddp_ctl, :bistordiag_wr_vd_c4] => :bistordiag_wr_vd_c4
  port [:vuaddp_ctl, :bistordiag_wr_ua_c4] => :bistordiag_wr_ua_c4
  port [:vuaddp_ctl, :sel_ua_wr_data_byp] => :sel_ua_wr_data_byp
  port [:vuaddp_ctl, :sel_vd_wr_data_byp] => :sel_vd_wr_data_byp
  port [:vuaddp_ctl, :sel_diag0_data_wr_c3] => :sel_diag0_data_wr_c3
  port [:vuaddp_ctl, :sel_diag1_data_wr_c3] => :sel_diag1_data_wr_c3
  port [:vuaddp_ctl, :vuad_array_wr_en0_c4] => :vuad_array_wr_en0_c4
  port [:vuaddp_ctl, :vuad_array_wr_en1_c4] => :vuad_array_wr_en1_c4
  port [:vuaddp_ctl, :vuad_idx_c4] => :vuaddp_ctl_vuad_idx_c4
  port :rclk => [:vuaddp_ctl, :rclk]
  port :scannet_91 => [:vuaddp_ctl, :si]
  port :scan_enable_0_buf_l => [:vuaddp_ctl, :se]
  port :bist_vuad_index => [:vuaddp_ctl, :bist_vuad_idx_c3]
  port :vuad_idx_c3 => [:vuaddp_ctl, :vuad_idx_c3]
  port :bist_vuad_vd => [:vuaddp_ctl, :bist_wr_vd_c3]
  port :tagctl_hit_way_vld_c3 => [:vuaddp_ctl, :tagctl_hit_way_vld_c3]
  port :lru_way_sel_c3 => [:vuaddp_ctl, :lru_way_sel_c3]
  port :tagctl_st_to_data_array_c3 => [:vuaddp_ctl, :tagctl_st_to_data_array_c3]
  port :decdp_wr64_inst_c2 => [:vuaddp_ctl, :decdp_wr64_inst_c2]
  port :evict_c3 => [:vuaddp_ctl, :evict_c3]
  port :arbctl_acc_vd_c2 => [:vuaddp_ctl, :arbctl_acc_vd_c2]
  port :arbctl_acc_ua_c2 => [:vuaddp_ctl, :arbctl_acc_ua_c2]
  port :sehold_0_buf_l => [:vuaddp_ctl, :sehold]
  port :idx_c1c2comp_c1 => [:vuaddp_ctl, :idx_c1c2comp_c1]
  port :idx_c1c3comp_c1 => [:vuaddp_ctl, :idx_c1c3comp_c1]
  port :idx_c1c4comp_c1 => [:vuaddp_ctl, :idx_c1c4comp_c1]
  port :idx_c1c5comp_c1 => [:vuaddp_ctl, :idx_c1c5comp_c1]
  port :decdp_inst_int_c1 => [:vuaddp_ctl, :decdp_inst_int_c1]
  port :csr_vuad_l2off => [:vuaddp_ctl, :l2_bypass_mode_on]
  port :arbctl_inst_diag_c1 => [:vuaddp_ctl, :arbctl_inst_diag_c1]
  port :bist_vuad_write => [:vuaddp_ctl, :bist_vuad_wr_en]
  port :arbctl_inst_vld_c2 => [:vuaddp_ctl, :arbctl_inst_vld_c2]
  port :arbctl_inst_l2vuad_vld_c3 => [:vuaddp_ctl, :arbctl_inst_l2vuad_vld_c3]
  port :decdp_st_inst_c3 => [:vuaddp_ctl, :decdp_st_inst_c3]
  port :arbdp_inst_fb_c2 => [:vuaddp_ctl, :arbdp_inst_fb_c2]
  port :vuaddp_ctl_parity_c4 => [:vuaddp_ctl, :parity_c4]
  port :arbdp_inst_way_c2 => [:vuaddp_ctl, :arbdp_inst_way_c2]
  port :arbdp_vuadctl_pst_no_ctrue_c2 => [:vuaddp_ctl, :arbdp_vuadctl_pst_no_ctrue_c2]
  port :decdp_cas1_inst_c2 => [:vuaddp_ctl, :decdp_cas1_inst_c2]
  port :arbdp_pst_with_ctrue_c2 => [:vuaddp_ctl, :arbdp_pst_with_ctrue_c2]
  port :decdp_cas2_inst_c2 => [:vuaddp_ctl, :decdp_cas2_inst_c2]
  port :arbdp_inst_mb_c2 => [:vuaddp_ctl, :arbdp_inst_mb_c2]
  port :vuadctl_no_bypass_px2 => [:vuaddp_ctl, :vuadctl_no_bypass_px2]

  instance :vuad_dpm, SctagVuadDpm
  port [:vuad_dpm, :so] => :scannet_90
  port [:vuad_dpm, :bistordiag_ua_data] => :vuad_dpm_bistordiag_ua_data
  port [:vuad_dpm, :bistordiag_vd_data] => :vuad_dpm_bistordiag_vd_data
  port [:vuad_dpm, :vuad_dp_diag_data_c7] => :vuad_dpm_vuad_dp_diag_data_c7
  port [:vuad_dpm, :vuad_syndrome_c9] => :vuad_dpm_vuad_syndrome_c9
  port [:vuad_dpm, :parity_c4] => :vuad_dpm_parity_c4
  port :rclk => [:vuad_dpm, :rclk]
  port :scannet_89 => [:vuad_dpm, :si]
  port :scan_enable_0_buf_l => [:vuad_dpm, :se]
  port :diag_rd_ua_out => [:vuad_dpm, :diag_rd_ua_out]
  port :diag_rd_vd_out => [:vuad_dpm, :diag_rd_vd_out]
  port :arbctl_acc_ua_c2 => [:vuad_dpm, :arbctl_acc_ua_c2]
  port :valid_rd_parity_c2 => [:vuad_dpm, :valid_rd_parity_c2]
  port :dirty_rd_parity_c2 => [:vuad_dpm, :dirty_rd_parity_c2]
  port :used_rd_parity_c2 => [:vuad_dpm, :used_rd_parity_c2]
  port :alloc_rd_parity_c2 => [:vuad_dpm, :alloc_rd_parity_c2]
  port :vuad_dpm_arbdata_wr_data_c2 => [:vuad_dpm, :arbdata_wr_data_c2]
  port :bist_vuad_wr_data => [:vuad_dpm, :bist_vuad_data_in]
  port :sel_diag1_data_wr_c3 => [:vuad_dpm, :sel_diag1_data_wr_c3]
  port :sel_diag0_data_wr_c3 => [:vuad_dpm, :sel_diag0_data_wr_c3]

  instance :vd_dp, SctagVdDp
  port [:vd_dp, :so] => :scannet_91
  port [:vd_dp, :vuad_array_wr_data_c4] => :vd_dp_vuad_array_wr_data_c4
  port [:vd_dp, :dirty_evict_c3] => :dirty_evict_c3
  port [:vd_dp, :vuad_dp_valid_c2] => :vd_dp_vuad_dp_valid_c2
  port [:vd_dp, :valid_rd_parity_c2] => :valid_rd_parity_c2
  port [:vd_dp, :dirty_rd_parity_c2] => :dirty_rd_parity_c2
  port [:vd_dp, :diag_rd_vd_out] => :vd_dp_diag_rd_vd_out
  port :rclk => [:vd_dp, :rclk]
  port :scannet_90 => [:vd_dp, :si]
  port :scan_enable_0_buf_l => [:vd_dp, :se]
  port :lru_way_c3 => [:vd_dp, :lru_way_c3]
  port :fill_way_c3 => [:vd_dp, :fill_way_c3]
  port :hit_wayvld_c3 => [:vd_dp, :hit_wayvld_c3]
  port :bistordiag_vd_data => [:vd_dp, :bistordiag_vd_data]
  port :vuad_evict_c3 => [:vd_dp, :vuad_evict_c3]
  port :wr64_inst_c3 => [:vd_dp, :wr64_inst_c3]
  port :st_to_data_array_c3 => [:vd_dp, :st_to_data_array_c3]
  port :vuad_sel_c2 => [:vd_dp, :vuad_sel_c2]
  port :vuad_sel_c2orc3 => [:vd_dp, :vuad_sel_c2orc3]
  port :vuad_sel_c4 => [:vd_dp, :vuad_sel_c4]
  port :vuad_sel_rd => [:vd_dp, :vuad_sel_rd]
  port :vuad_sel_c2_d1 => [:vd_dp, :vuad_sel_c2_d1]
  port :bistordiag_wr_vd_c4 => [:vd_dp, :bistordiag_wr_vd_c4]
  port :sel_vd_wr_data_byp => [:vd_dp, :sel_vd_wr_data_byp]
  port :vd_dp_vuad_array_rd_data_c1 => [:vd_dp, :vuad_array_rd_data_c1]

  instance :ua_dp, SctagUaDp
  port [:ua_dp, :so] => :scannet_89
  port [:ua_dp, :vuad_array_wr_data_c4] => :ua_dp_vuad_array_wr_data_c4
  port [:ua_dp, :vuad_dp_used_c2] => :ua_dp_vuad_dp_used_c2
  port [:ua_dp, :vuad_dp_alloc_c2] => :ua_dp_vuad_dp_alloc_c2
  port [:ua_dp, :used_rd_parity_c2] => :used_rd_parity_c2
  port [:ua_dp, :alloc_rd_parity_c2] => :alloc_rd_parity_c2
  port [:ua_dp, :diag_rd_ua_out] => :ua_dp_diag_rd_ua_out
  port :rclk => [:ua_dp, :rclk]
  port :scannet_88 => [:ua_dp, :si]
  port :scan_enable_0_buf_l => [:ua_dp, :se]
  port :lru_way_sel_c3 => [:ua_dp, :lru_way_sel_c3]
  port :fill_way_c3 => [:ua_dp, :fill_way_c3]
  port :hit_wayvld_c3 => [:ua_dp, :hit_wayvld_c3]
  port :bistordiag_ua_data => [:ua_dp, :bistordiag_ua_data]
  port :vuad_evict_c3 => [:ua_dp, :vuad_evict_c3]
  port :wr64_inst_c3 => [:ua_dp, :wr64_inst_c3]
  port :vuad_sel_c2 => [:ua_dp, :vuad_sel_c2]
  port :vuad_sel_c2orc3 => [:ua_dp, :vuad_sel_c2orc3]
  port :vuad_sel_c4 => [:ua_dp, :vuad_sel_c4]
  port :vuad_sel_rd => [:ua_dp, :vuad_sel_rd]
  port :vuad_sel_c2_d1 => [:ua_dp, :vuad_sel_c2_d1]
  port :bistordiag_wr_ua_c4 => [:ua_dp, :bistordiag_wr_ua_c4]
  port :sel_ua_wr_data_byp => [:ua_dp, :sel_ua_wr_data_byp]
  port :alloc_set_cond_c3 => [:ua_dp, :alloc_set_cond_c3]
  port :alloc_rst_cond_c3 => [:ua_dp, :alloc_rst_cond_c3]
  port :fbctl_vuad_bypassed_c3 => [:ua_dp, :fbctl_vuad_bypassed_c3]
  port :ua_dp_vuad_array_rd_data_c1 => [:ua_dp, :vuad_array_rd_data_c1]

  instance :tag, BwRL2t
  port [:tag, :so] => :scannet_86_a
  port [:tag, :l2t_fuse_repair_value] => :tag_l2t_fuse_repair_value
  port [:tag, :l2t_fuse_repair_en] => :tag_l2t_fuse_repair_en
  port [:tag, :way_sel] => :tag_way_sel
  port [:tag, :way_sel_1] => :tag_way_sel_1
  port [:tag, :tag_way0] => :tag_tag_way0
  port [:tag, :tag_way1] => :tag_tag_way1
  port [:tag, :tag_way2] => :tag_tag_way2
  port [:tag, :tag_way3] => :tag_tag_way3
  port [:tag, :tag_way4] => :tag_tag_way4
  port [:tag, :tag_way5] => :tag_tag_way5
  port [:tag, :tag_way6] => :tag_tag_way6
  port [:tag, :tag_way7] => :tag_tag_way7
  port [:tag, :tag_way8] => :tag_tag_way8
  port [:tag, :tag_way9] => :tag_tag_way9
  port [:tag, :tag_way10] => :tag_tag_way10
  port [:tag, :tag_way11] => :tag_tag_way11
  port :arbdp_tag_idx_px2_buf => [:tag, :index]
  port :mbist_l2t_index_buf => [:tag, :bist_index]
  port :arbctl_tag_rd_px2_buf => [:tag, :rd_en]
  port :mbist_l2t_read_buf => [:tag, :bist_rd_en]
  port :arbctl_tag_way_px2_buf => [:tag, :way]
  port :mbist_l2t_dec_way_buf => [:tag, :bist_way]
  port :arbctl_tag_wr_px2_buf => [:tag, :wr_en]
  port :mbist_l2t_write_buf => [:tag, :bist_wr_en]
  port :tag_wrdata_px2_buf => [:tag, :wrdata0]
  port :mbist_write_data_buf => [:tag, :bist_wrdata0]
  port :tag_wrdata_px2_buf => [:tag, :wrdata1]
  port :mbist_write_data_buf => [:tag, :bist_wrdata1]
  port :lkup_tag_c1 => [:tag, :lkup_tag_d1]
  port :rclk => [:tag, :rclk]
  port :fuse_l2t_wren => [:tag, :fuse_l2t_wren]
  port :fuse_l2t_rid => [:tag, :fuse_l2t_rid]
  port :tag_fuse_l2t_repair_value => [:tag, :fuse_l2t_repair_value]
  port :fuse_l2t_repair_en => [:tag, :fuse_l2t_repair_en]
  port :efc_sctag_fuse_clk1 => [:tag, :efc_sctag_fuse_clk1]
  port :mem_write_disable_0_buf_h => [:tag, :rst_tri_en]
  port :scannet_86_d3 => [:tag, :si]
  port :scan_enable_0_buf_h => [:tag, :se]
  port :areset_l_0_buf_h => [:tag, :arst_l]
  port :sehold_0_buf_h => [:tag, :sehold]

  instance :tagl_dp_1, SctagTaglDp
  port [:tagl_dp_1, :so] => :scannet_85
  port [:tagl_dp_1, :parity_c2] => :tagl_dp_1_parity_c2
  port [:tagl_dp_1, :tag_triad0_c3] => :tagl_dp_1_tag_triad0_c3
  port [:tagl_dp_1, :tag_triad1_c3] => :tagl_dp_1_tag_triad1_c3
  port :tag_way0_tag_c2 => [:tagl_dp_1, :way0_tag_c2]
  port :tag_way1_tag_c2 => [:tagl_dp_1, :way1_tag_c2]
  port :tag_way2_tag_c2 => [:tagl_dp_1, :way2_tag_c2]
  port :tag_way3_tag_c2 => [:tagl_dp_1, :way3_tag_c2]
  port :tag_way4_tag_c2 => [:tagl_dp_1, :way4_tag_c2]
  port :tag_way5_tag_c2 => [:tagl_dp_1, :way5_tag_c2]
  port :rclk => [:tagl_dp_1, :rclk]
  port :scannet_84 => [:tagl_dp_1, :si]
  port :scan_enable_0_buf_h => [:tagl_dp_1, :se]
  port :triad0_muxsel_c3 => [:tagl_dp_1, :triad0_muxsel_c3]
  port :triad1_muxsel_c3 => [:tagl_dp_1, :triad1_muxsel_c3]

  instance :tagl_dp_2, SctagTaglDp
  port [:tagl_dp_2, :so] => :scannet_87
  port [:tagl_dp_2, :parity_c2] => :tagl_dp_2_parity_c2
  port [:tagl_dp_2, :tag_triad0_c3] => :tagl_dp_2_tag_triad0_c3
  port [:tagl_dp_2, :tag_triad1_c3] => :tagl_dp_2_tag_triad1_c3
  port :tag_way6_tag_c2 => [:tagl_dp_2, :way0_tag_c2]
  port :tag_way7_tag_c2 => [:tagl_dp_2, :way1_tag_c2]
  port :tag_way8_tag_c2 => [:tagl_dp_2, :way2_tag_c2]
  port :tag_way9_tag_c2 => [:tagl_dp_2, :way3_tag_c2]
  port :tag_way10_tag_c2 => [:tagl_dp_2, :way4_tag_c2]
  port :tag_way11_tag_c2 => [:tagl_dp_2, :way5_tag_c2]
  port :rclk => [:tagl_dp_2, :rclk]
  port :scannet_86_a => [:tagl_dp_2, :si]
  port :scan_enable_0_buf_h => [:tagl_dp_2, :se]
  port :triad2_muxsel_c3 => [:tagl_dp_2, :triad0_muxsel_c3]
  port :triad3_muxsel_c3 => [:tagl_dp_2, :triad1_muxsel_c3]

  instance :tagdp_ctl, SctagTagdpCtl
  port [:tagdp_ctl, :triad0_muxsel_c3] => :tagdp_ctl_triad0_muxsel_c3
  port [:tagdp_ctl, :triad1_muxsel_c3] => :tagdp_ctl_triad1_muxsel_c3
  port [:tagdp_ctl, :triad2_muxsel_c3] => :tagdp_ctl_triad2_muxsel_c3
  port [:tagdp_ctl, :triad3_muxsel_c3] => :tagdp_ctl_triad3_muxsel_c3
  port [:tagdp_ctl, :tag_quad_muxsel_c3] => :tagdp_ctl_tag_quad_muxsel_c3
  port [:tagdp_ctl, :bist_vuad_wr_data] => :tagdp_ctl_bist_vuad_wr_data
  port [:tagdp_ctl, :bist_vuad_index] => :tagdp_ctl_bist_vuad_index
  port [:tagdp_ctl, :bist_vuad_vd] => :bist_vuad_vd
  port [:tagdp_ctl, :bist_vuad_write] => :bist_vuad_write
  port [:tagdp_ctl, :vuad_dp_diag_data_c7_buf] => :tagdp_ctl_vuad_dp_diag_data_c7_buf
  port [:tagdp_ctl, :tagdp_mbctl_par_err_c3] => :tagdp_mbctl_par_err_c3
  port [:tagdp_ctl, :tagdp_tagctl_par_err_c3] => :tagdp_tagctl_par_err_c3
  port [:tagdp_ctl, :tagdp_arbctl_par_err_c3] => :tagdp_arbctl_par_err_c3
  port [:tagdp_ctl, :tag_error_c8] => :tag_error_c8
  port [:tagdp_ctl, :so] => :scannet_84
  port [:tagdp_ctl, :lru_way_sel_c3] => :tagdp_ctl_lru_way_sel_c3
  port [:tagdp_ctl, :evict_c3] => :evict_c3
  port [:tagdp_ctl, :invalid_evict_c3] => :invalid_evict_c3
  port :vuad_dp_valid_c2 => [:tagdp_ctl, :vuad_dp_valid_c2]
  port :tag_parity_c2 => [:tagdp_ctl, :tag_parity_c2]
  port :tagdp_way_sel_c2 => [:tagdp_ctl, :tag_way_sel_c2]
  port :vuad_tagdp_sel_c2_d1 => [:tagdp_ctl, :vuad_tagdp_sel_c2_d1]
  port :mbist_l2t_way => [:tagdp_ctl, :bist_way_px]
  port :mbist_l2t_read => [:tagdp_ctl, :bist_enable_px]
  port :arbdp_diag_wr_way_c2 => [:tagdp_ctl, :arbdp_diag_wr_way_c2]
  port :arbctl_tecc_way_c2 => [:tagdp_ctl, :arbctl_tecc_way_c2]
  port :arbctl_normal_tagacc_c2 => [:tagdp_ctl, :arbctl_normal_tagacc_c2]
  port :arbctl_tagdp_tecc_c2 => [:tagdp_ctl, :arbctl_tagdp_tecc_c2]
  port :arbctl_tagdp_perr_vld_c2 => [:tagdp_ctl, :arbctl_tagdp_perr_vld_c2]
  port :mbctl_hit_c3 => [:tagdp_ctl, :mbctl_hit_c3]
  port :tagdp_l2_dir_map_on => [:tagdp_ctl, :l2_dir_map_on]
  port :arbctl_l2tag_vld_c4 => [:tagdp_ctl, :arbctl_l2tag_vld_c4]
  port :mux_drive_disable_0_buf_h => [:tagdp_ctl, :rst_tri_en]
  port :mbist_write_data => [:tagdp_ctl, :mbist_write_data]
  port :mbist_l2v_index => [:tagdp_ctl, :mbist_l2v_index]
  port :mbist_l2v_vd => [:tagdp_ctl, :mbist_l2v_vd]
  port :mbist_l2v_write => [:tagdp_ctl, :mbist_l2v_write]
  port :vuad_dp_diag_data_c7 => [:tagdp_ctl, :vuad_dp_diag_data_c7]
  port :rclk => [:tagdp_ctl, :rclk]
  port :scannet_83 => [:tagdp_ctl, :si]
  port :scan_enable_0_buf_h => [:tagdp_ctl, :se]
  port :greset_l_0_buf_h => [:tagdp_ctl, :grst_l]
  port :areset_l_0_buf_h => [:tagdp_ctl, :arst_l]
  port :tagdp_ctl_dbginit_l => [:tagdp_ctl, :dbginit_l]
  port :vuad_dp_used_c2 => [:tagdp_ctl, :vuad_dp_used_c2]
  port :vuad_dp_alloc_c2 => [:tagdp_ctl, :vuad_dp_alloc_c2]
  port :evict_vld_c2_buf1 => [:tagdp_ctl, :arbctl_evict_vld_c2]

  instance :tagdp, SctagTagdp
  port [:tagdp, :tagdp_evict_tag_c4] => :tagdp_tagdp_evict_tag_c4
  port [:tagdp, :tagdp_diag_data_c7] => :tagdp_tagdp_diag_data_c7
  port [:tagdp, :tagdp_lkup_addr_c4] => :tagdp_tagdp_lkup_addr_c4
  port [:tagdp, :lkup_row_addr_dcd_c3] => :tagdp_lkup_row_addr_dcd_c3
  port [:tagdp, :lkup_row_addr_icd_c3] => :tagdp_lkup_row_addr_icd_c3
  port [:tagdp, :tagdp_lkup_addr11_c4] => :tagdp_lkup_addr11_c4
  port [:tagdp, :mbdata_inst_tecc_c8] => :tagdp_mbdata_inst_tecc_c8
  port [:tagdp, :so] => :scannet_86
  port [:tagdp, :lkup_tag_c1] => :tagdp_lkup_tag_c1
  port [:tagdp, :arbdp_tag_idx_px2_buf] => :tagdp_arbdp_tag_idx_px2_buf
  port [:tagdp, :mbist_l2t_index_buf] => :tagdp_mbist_l2t_index_buf
  port [:tagdp, :arbctl_tag_way_px2_buf] => :tagdp_arbctl_tag_way_px2_buf
  port [:tagdp, :mbist_l2t_dec_way_buf] => :tagdp_mbist_l2t_dec_way_buf
  port [:tagdp, :arbctl_tag_rd_px2_buf] => :arbctl_tag_rd_px2_buf
  port [:tagdp, :mbist_l2t_read_buf] => :mbist_l2t_read_buf
  port [:tagdp, :arbctl_tag_wr_px2_buf] => :arbctl_tag_wr_px2_buf
  port [:tagdp, :mbist_l2t_write_buf] => :mbist_l2t_write_buf
  port [:tagdp, :tag_wrdata_px2_buf] => :tagdp_tag_wrdata_px2_buf
  port [:tagdp, :mbist_write_data_buf] => :tagdp_mbist_write_data_buf
  port :dir_cam_addr_c3 => [:tagdp, :dir_cam_addr_c3]
  port :arbaddr_idx_c3 => [:tagdp, :arbaddr_idx_c3]
  port :arbdp_tagdata_px2 => [:tagdp, :arbdp_tagdata_px2]
  port :tag_triad0_c3 => [:tagdp, :tag_triad0_c3]
  port :tag_triad1_c3 => [:tagdp, :tag_triad1_c3]
  port :tag_triad2_c3 => [:tagdp, :tag_triad2_c3]
  port :tag_triad3_c3 => [:tagdp, :tag_triad3_c3]
  port :tag_quad_muxsel_c3 => [:tagdp, :tag_quad_muxsel_c3]
  port :arbdp_tag_idx_px2 => [:tagdp, :arbdp_tag_idx_px2]
  port :mbist_l2t_index => [:tagdp, :mbist_l2t_index]
  port :arbctl_tag_way_px2 => [:tagdp, :arbctl_tag_way_px2]
  port :mbist_l2t_dec_way => [:tagdp, :mbist_l2t_dec_way]
  port :arbctl_tag_rd_px2 => [:tagdp, :arbctl_tag_rd_px2]
  port :mbist_l2t_read => [:tagdp, :mbist_l2t_read]
  port :arbctl_tag_wr_px2 => [:tagdp, :arbctl_tag_wr_px2]
  port :mbist_l2t_write => [:tagdp, :mbist_l2t_write]
  port :tag_wrdata_px2 => [:tagdp, :tag_wrdata_px2]
  port :mbist_write_data => [:tagdp, :mbist_write_data]
  port :arbctl_evict_c3 => [:tagdp, :arbctl_evict_c3]
  port :rclk => [:tagdp, :rclk]
  port :scannet_85 => [:tagdp, :si]
  port :scan_enable_0_buf_h => [:tagdp, :se]
  port :sehold_0_buf_h => [:tagdp, :sehold]

  instance :slow_rep_ctu, SctagSlowRptr
  port [:slow_rep_ctu, :areset_l_0_buf] => :ctu_tst_pre_grst_l_buf1
  port [:slow_rep_ctu, :areset_l_1_buf] => :global_shift_enable_buf1
  port [:slow_rep_ctu, :greset_l_0_buf] => :ctu_tst_scan_disable_buf1
  port [:slow_rep_ctu, :greset_l_1_buf] => :ctu_tst_scanmode_buf1
  port [:slow_rep_ctu, :scan_enable_0_buf] => :ctu_tst_macrotest_buf1
  port [:slow_rep_ctu, :scan_enable_1_buf] => :ctu_tst_short_chain_buf1
  port [:slow_rep_ctu, :sehold_0_buf] => :ctu_sctag_mbisten_buf1
  port [:slow_rep_ctu, :sehold_1_buf] => :sctag_ctu_mbistdone
  port [:slow_rep_ctu, :mux_drive_disable_0_buf] => :sctag_ctu_mbisterr
  port [:slow_rep_ctu, :mux_drive_disable_1_buf] => :sctag_ctu_scanout
  port [:slow_rep_ctu, :mem_write_disable_1_buf] => :ctu_sctag_scanin_buf1
  port :ctu_tst_pre_grst_l => [:slow_rep_ctu, :areset_l_0]
  port :global_shift_enable => [:slow_rep_ctu, :areset_l_1]
  port :ctu_tst_scan_disable => [:slow_rep_ctu, :greset_l_0]
  port :ctu_tst_scanmode => [:slow_rep_ctu, :greset_l_1]
  port :ctu_tst_macrotest => [:slow_rep_ctu, :scan_enable_0]
  port :ctu_tst_short_chain => [:slow_rep_ctu, :scan_enable_1]
  port :ctu_sctag_mbisten => [:slow_rep_ctu, :sehold_0]
  port :sctag_ctu_mbistdone_prev => [:slow_rep_ctu, :sehold_1]
  port :sctag_ctu_mbisterr_prev => [:slow_rep_ctu, :mux_drive_disable_0]
  port :sctag_ctu_scanout_prev => [:slow_rep_ctu, :mux_drive_disable_1]
  port :slow_rep_ctu_mem_write_disable_0 => [:slow_rep_ctu, :mem_write_disable_0]
  port :ctu_sctag_scanin => [:slow_rep_ctu, :mem_write_disable_1]
  port :slow_rep_ctu_sig0 => [:slow_rep_ctu, :sig0]
  port :slow_rep_ctu_sig1 => [:slow_rep_ctu, :sig1]
  port :slow_rep_ctu_sig2 => [:slow_rep_ctu, :sig2]
  port :slow_rep_ctu_sig3 => [:slow_rep_ctu, :sig3]

  instance :test_stub, TestStubBist
  port [:test_stub, :mux_drive_disable] => :mux_drive_disable
  port [:test_stub, :mem_write_disable] => :mem_write_disable
  port [:test_stub, :sehold] => :sehold
  port [:test_stub, :se] => :se
  port [:test_stub, :testmode_l] => :testmode_l
  port [:test_stub, :so_0] => :sctag_ctu_scanout_prev
  port [:test_stub, :so] => :scannet_110
  port [:test_stub, :tst_ctu_mbist_done] => :sctag_ctu_mbistdone_prev
  port [:test_stub, :tst_ctu_mbist_fail] => :sctag_ctu_mbisterr_prev
  port [:test_stub, :bist_ctl_reg_out] => :test_stub_bist_ctl_reg_out
  port [:test_stub, :mbist_bisi_mode] => :mbist_bisi_mode
  port [:test_stub, :mbist_stop_on_next_fail] => :mbist_stop_on_next_fail
  port [:test_stub, :mbist_stop_on_fail] => :mbist_stop_on_fail
  port [:test_stub, :mbist_loop_mode] => :mbist_loop_mode
  port [:test_stub, :mbist_loop_on_addr] => :mbist_loop_on_address
  port [:test_stub, :mbist_data_mode] => :mbist_userdata_mode
  port [:test_stub, :mbist_start] => :mbist_start
  port :ctu_tst_pre_grst_l_buf1 => [:test_stub, :ctu_tst_pre_grst_l]
  port :areset_l_0_buf_h => [:test_stub, :arst_l]
  port :greset_l_0_buf_h => [:test_stub, :cluster_grst_l]
  port :global_shift_enable_buf1 => [:test_stub, :global_shift_enable]
  port :ctu_tst_scan_disable_buf1 => [:test_stub, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode_buf1 => [:test_stub, :ctu_tst_scanmode]
  port :ctu_tst_macrotest_buf1 => [:test_stub, :ctu_tst_macrotest]
  port :ctu_tst_short_chain_buf1 => [:test_stub, :ctu_tst_short_chain]
  port :scannet_110 => [:test_stub, :long_chain_so_0]
  port :test_stub_short_chain_so_0 => [:test_stub, :short_chain_so_0]
  port :test_stub_long_chain_so_1 => [:test_stub, :long_chain_so_1]
  port :test_stub_short_chain_so_1 => [:test_stub, :short_chain_so_1]
  port :test_stub_long_chain_so_2 => [:test_stub, :long_chain_so_2]
  port :test_stub_short_chain_so_2 => [:test_stub, :short_chain_so_2]
  port :scannet_109_buf => [:test_stub, :si]
  port :ctu_sctag_mbisten_buf1 => [:test_stub, :ctu_tst_mbist_enable]
  port :rclk => [:test_stub, :rclk]
  port :csr_bist_wr_data_c8 => [:test_stub, :bist_ctl_reg_in]
  port :csr_bist_wr_en_c8 => [:test_stub, :bist_ctl_reg_wr_en]
  port :mbist_done => [:test_stub, :mbist_done]
  port :test_stub_mbist_err => [:test_stub, :mbist_err]

  instance :mbist, SctagMbist
  port [:mbist, :mbist_l2data_write] => :mbist_l2d_write
  port [:mbist, :mbist_l2tag_read] => :mbist_l2t_read
  port [:mbist, :mbist_l2tag_write] => :mbist_l2t_write
  port [:mbist, :mbist_arbctl_l2t_write] => :mbist_arbctl_l2t_write
  port [:mbist, :mbist_l2vuad_read] => :mbist_l2v_read
  port [:mbist, :mbist_l2vuad_write] => :mbist_l2v_write
  port [:mbist, :mbist_l2data_index] => :mbist_mbist_l2data_index
  port [:mbist, :mbist_l2data_way] => :mbist_mbist_l2data_way
  port [:mbist, :mbist_l2data_word] => :mbist_mbist_l2data_word
  port [:mbist, :mbist_l2tag_index] => :mbist_mbist_l2tag_index
  port [:mbist, :mbist_l2tag_way] => :mbist_mbist_l2tag_way
  port [:mbist, :mbist_l2tag_dec_way] => :mbist_mbist_l2tag_dec_way
  port [:mbist, :mbist_l2vuad_index] => :mbist_mbist_l2vuad_index
  port [:mbist, :mbist_l2vuad_vd] => :mbist_l2v_vd
  port [:mbist, :mbist_write_data] => :mbist_mbist_write_data
  port [:mbist, :mbist_done] => :mbist_done
  port [:mbist, :mbist_l2data_fail] => :mbist_l2data_fail
  port [:mbist, :mbist_l2tag_fail] => :mbist_l2tag_fail
  port [:mbist, :mbist_l2vuad_fail] => :mbist_l2vuad_fail
  port [:mbist, :mbist_arb_l2d_en] => :mbist_arb_l2d_en
  port [:mbist, :mbist_arb_l2d_write] => :mbist_arb_l2d_write
  port [:mbist, :mbist_l2d_en] => :mbist_l2d_en
  port [:mbist, :so] => :scannet_55
  port :rclk => [:mbist, :rclk]
  port :scannet_54 => [:mbist, :si]
  port :scan_enable_0_buf_g => [:mbist, :se]
  port :areset_l_0_buf_g => [:mbist, :arst_l]
  port :greset_l_0_buf_g => [:mbist, :grst_l]
  port :mbist_start => [:mbist, :mbist_start]
  port :mbist_userdata_mode => [:mbist, :mbist_userdata_mode]
  port :mbist_bisi_mode => [:mbist, :mbist_bisi_mode]
  port :mbist_loop_mode => [:mbist, :mbist_loop_mode]
  port :mbist_loop_on_address => [:mbist, :mbist_loop_on_address]
  port :mbist_stop_on_fail => [:mbist, :mbist_stop_on_fail]
  port :mbist_stop_on_next_fail => [:mbist, :mbist_stop_on_next_fail]
  port :retdp_diag_data_c7 => [:mbist, :mbist_l2data_data_in]
  port :tagdp_evict_tag_c4 => [:mbist, :mbist_l2tag_data_in]
  port :vuad_dp_diag_data_c7 => [:mbist, :mbist_l2vuad_data_in]

  instance :tagctl, SctagTagctl
  port [:tagctl, :tagctl_hit_way_vld_c3] => :tagctl_tagctl_hit_way_vld_c3
  port [:tagctl, :tagctl_st_to_data_array_c3] => :tagctl_st_to_data_array_c3
  port [:tagctl, :tagctl_hit_l2orfb_c3] => :tagctl_hit_l2orfb_c3
  port [:tagctl, :tagctl_miss_unqual_c2] => :tagctl_miss_unqual_c2
  port [:tagctl, :tagctl_hit_unqual_c2] => :tagctl_hit_unqual_c2
  port [:tagctl, :tagctl_hit_c3] => :tagctl_hit_c3
  port [:tagctl, :tagctl_lru_way_c4] => :tagctl_tagctl_lru_way_c4
  port [:tagctl, :tagctl_rdma_vld_px0_p] => :tagctl_rdma_vld_px0_p
  port [:tagctl, :tagctl_hit_not_comp_c3] => :tagctl_hit_not_comp_c3
  port [:tagctl, :alt_tagctl_miss_unqual_c3] => :alt_tagctl_miss_unqual_c3
  port [:tagctl, :mbctl_rdma_reg_vld_c2] => :mbctl_rdma_reg_vld_c2
  port [:tagctl, :scbuf_fbwr_wen_r2] => :tagctl_scbuf_fbwr_wen_r2
  port [:tagctl, :scbuf_fbd_stdatasel_c3] => :scbuf_fbd_stdatasel_c3
  port [:tagctl, :scdata_way_sel_c2] => :tagctl_scdata_way_sel_c2
  port [:tagctl, :scdata_col_offset_c2] => :tagctl_scdata_col_offset_c2
  port [:tagctl, :scdata_rd_wr_c2] => :scdata_rd_wr_c2
  port [:tagctl, :scdata_word_en_c2] => :tagctl_scdata_word_en_c2
  port [:tagctl, :tagctl_decc_addr3_c7] => :tagctl_decc_addr3_c7
  port [:tagctl, :decc_tag_acc_en_px2] => :decc_tag_acc_en_px2
  port [:tagctl, :data_ecc_active_c3] => :data_ecc_active_c3
  port [:tagctl, :tagctl_decc_data_sel_c8] => :tagctl_decc_data_sel_c8
  port [:tagctl, :tagctl_scrub_rd_vld_c7] => :tagctl_scrub_rd_vld_c7
  port [:tagctl, :tagctl_spc_rd_vld_c7] => :tagctl_spc_rd_vld_c7
  port [:tagctl, :tagctl_bsc_rd_vld_c7] => :tagctl_bsc_rd_vld_c7
  port [:tagctl, :scrub_addr_way] => :tagctl_scrub_addr_way
  port [:tagctl, :tagctl_imiss_hit_c5] => :tagctl_imiss_hit_c5
  port [:tagctl, :tagctl_ld_hit_c5] => :tagctl_ld_hit_c5
  port [:tagctl, :tagctl_strst_ack_c5] => :tagctl_strst_ack_c5
  port [:tagctl, :tagctl_st_ack_c5] => :tagctl_st_ack_c5
  port [:tagctl, :tagctl_st_req_c5] => :tagctl_st_req_c5
  port [:tagctl, :tagctl_nonmem_comp_c6] => :tagctl_nonmem_comp_c6
  port [:tagctl, :tagctl_uerr_ack_c5] => :tagctl_uerr_ack_c5
  port [:tagctl, :tagctl_cerr_ack_c5] => :tagctl_cerr_ack_c5
  port [:tagctl, :tagctl_int_ack_c5] => :tagctl_int_ack_c5
  port [:tagctl, :tagctl_fwd_req_ret_c5] => :tagctl_fwd_req_ret_c5
  port [:tagctl, :sel_rdma_inval_vec_c5] => :sel_rdma_inval_vec_c5
  port [:tagctl, :tagctl_rdma_wr_comp_c4] => :tagctl_rdma_wr_comp_c4
  port [:tagctl, :tagctl_rmo_st_ack_c5] => :tagctl_rmo_st_ack_c5
  port [:tagctl, :tagctl_inst_mb_c5] => :tagctl_inst_mb_c5
  port [:tagctl, :tagctl_hit_c5] => :tagctl_hit_c5
  port [:tagctl, :tagctl_store_inst_c5] => :tagctl_store_inst_c5
  port [:tagctl, :tagctl_fwd_req_ld_c6] => :tagctl_fwd_req_ld_c6
  port [:tagctl, :tagctl_rdma_gate_off_c2] => :tagctl_rdma_gate_off_c2
  port [:tagctl, :tagctl_rd64_complete_c11] => :tagctl_rd64_complete_c11
  port [:tagctl, :uerr_ack_tmp_c4] => :uerr_ack_tmp_c4
  port [:tagctl, :cerr_ack_tmp_c4] => :cerr_ack_tmp_c4
  port [:tagctl, :spc_rd_cond_c3] => :spc_rd_cond_c3
  port [:tagctl, :tagctl_rdma_vld_px1] => :tagctl_rdma_vld_px1
  port [:tagctl, :tagctl_rdma_ev_en_c4] => :tagctl_rdma_ev_en_c4
  port [:tagctl, :tagctl_inc_rdma_cnt_c4] => :tagctl_inc_rdma_cnt_c4
  port [:tagctl, :tagctl_set_rdma_reg_vld_c4] => :tagctl_set_rdma_reg_vld_c4
  port [:tagctl, :tagctl_jbi_req_en_c6] => :tagctl_jbi_req_en_c6
  port [:tagctl, :so] => :scannet_80
  port [:tagctl, :tagctl_mbctl_par_err_c3] => :tagctl_mbctl_par_err_c3
  port :tag_way_sel_c2 => [:tagctl, :tag_way_sel_c2]
  port :vuad_dp_valid_c2 => [:tagctl, :vuad_dp_valid_c2]
  port :lru_way_sel_c3 => [:tagctl, :lru_way_sel_c3]
  port :tagdp_tagctl_par_err_c3 => [:tagctl, :tagdp_tagctl_par_err_c3]
  port :mbist_l2d_way => [:tagctl, :bist_data_enc_way_sel_c1]
  port :mbist_l2d_en => [:tagctl, :bist_data_enable_c1]
  port :mbist_l2d_write => [:tagctl, :bist_data_wr_enable_c1]
  port :mbist_l2d_word_sel => [:tagctl, :bist_data_waddr_c1]
  port :arbdp_addr5to4_c1 => [:tagctl, :arbdp_addr5to4_c1]
  port :arbdp_addr3to2_c1 => [:tagctl, :arbdp_addr3to2_c1]
  port :arbaddr_addr22_c2 => [:tagctl, :arbaddr_addr22_c2]
  port :arbdp_diag_wr_way_c2 => [:tagctl, :arbdp_diag_wr_way_c2]
  port :arbdp_inst_way_c3 => [:tagctl, :arbdp_inst_way_c3]
  port :decdp_tagctl_wr_c1 => [:tagctl, :decdp_tagctl_wr_c1]
  port :decdp_cas2_from_mb_ctrue_c2 => [:tagctl, :decdp_cas2_from_mb_ctrue_c2]
  port :decdp_cas2_from_mb_c2 => [:tagctl, :decdp_cas2_from_mb_c2]
  port :decdp_strst_inst_c2 => [:tagctl, :decdp_strst_inst_c2]
  port :arbdp_dword_st_c2 => [:tagctl, :arbdp_dword_st_c2]
  port :decdp_rmo_st_c3 => [:tagctl, :decdp_rmo_st_c3]
  port :arbdp_rdma_inst_c1 => [:tagctl, :arbdp_rdma_inst_c1]
  port :decdp_ld64_inst_c1 => [:tagctl, :decdp_ld64_inst_c1]
  port :decdp_wr64_inst_c2 => [:tagctl, :decdp_wr64_inst_c2]
  port :decdp_wr8_inst_c2 => [:tagctl, :decdp_wr8_inst_c2]
  port :arbctl_tagctl_pst_with_ctrue_c1 => [:tagctl, :arbctl_tagctl_pst_with_ctrue_c1]
  port :csr_tagctl_l2off => [:tagctl, :l2_bypass_mode_on]
  port :bist_or_diag_acc_c1 => [:tagctl, :bist_or_diag_acc_c1]
  port :arbctl_fill_vld_c2 => [:tagctl, :arbctl_fill_vld_c2]
  port :arbctl_imiss_vld_c2 => [:tagctl, :arbctl_imiss_vld_c2]
  port :evict_vld_c2_buf2 => [:tagctl, :arbctl_evict_vld_c2]
  port :arbctl_tagctl_inst_vld_c2 => [:tagctl, :arbctl_tagctl_inst_vld_c2]
  port :arbctl_waysel_gate_c2 => [:tagctl, :arbctl_waysel_gate_c2]
  port :arbctl_data_diag_st_c2 => [:tagctl, :arbctl_data_diag_st_c2]
  port :arbctl_csr_wr_en_c3 => [:tagctl, :arbctl_csr_wr_en_c3]
  port :arbctl_csr_rd_en_c3 => [:tagctl, :arbctl_csr_rd_en_c3]
  port :arbctl_diag_complete_c3 => [:tagctl, :arbctl_diag_complete_c3]
  port :fbctl_decc_scrd_uncorr_err_c8 => [:tagctl, :decc_scrd_uncorr_err_c8]
  port :mbctl_tagctl_hit_unqual_c2 => [:tagctl, :mbctl_tagctl_hit_unqual_c2]
  port :mbctl_uncorr_err_c2 => [:tagctl, :mbctl_uncorr_err_c2]
  port :mbctl_corr_err_c2 => [:tagctl, :mbctl_corr_err_c2]
  port :mbctl_wr64_miss_comp_c3 => [:tagctl, :mbctl_wr64_miss_comp_c3]
  port :decdp_swap_inst_c2 => [:tagctl, :decdp_swap_inst_c2]
  port :arbdp_tagctl_pst_no_ctrue_c2 => [:tagctl, :arbdp_tagctl_pst_no_ctrue_c2]
  port :decdp_cas1_inst_c2 => [:tagctl, :decdp_cas1_inst_c2]
  port :decdp_ld_inst_c2 => [:tagctl, :decdp_ld_inst_c2]
  port :arbdp_inst_mb_c2 => [:tagctl, :arbdp_inst_mb_c2]
  port :arbdp_inst_dep_c2 => [:tagctl, :arbdp_inst_dep_c2]
  port :decdp_st_inst_c2 => [:tagctl, :decdp_st_inst_c2]
  port :decdp_st_with_ctrue_c2 => [:tagctl, :decdp_st_with_ctrue_c2]
  port :decdp_inst_int_c2 => [:tagctl, :decdp_inst_int_c2]
  port :decdp_fwd_req_c2 => [:tagctl, :decdp_fwd_req_c2]
  port :arbctl_inst_diag_c2 => [:tagctl, :arbctl_inst_diag_c2]
  port :arbctl_inval_inst_c2 => [:tagctl, :arbctl_inval_inst_c2]
  port :arbctl_waysel_inst_vld_c2 => [:tagctl, :arbctl_waysel_inst_vld_c2]
  port :arbctl_coloff_inst_vld_c2 => [:tagctl, :arbctl_coloff_inst_vld_c2]
  port :arbctl_rdwr_inst_vld_c2 => [:tagctl, :arbctl_rdwr_inst_vld_c2]
  port :wr8_inst_no_ctrue_c1 => [:tagctl, :wr8_inst_no_ctrue_c1]
  port :fbctl_tagctl_hit_c2 => [:tagctl, :fbctl_tagctl_hit_c2]
  port :dram_sctag_chunk_id_r1 => [:tagctl, :dram_sctag_chunk_id_r1]
  port :dram_sctag_data_vld_r1 => [:tagctl, :dram_sctag_data_vld_r1]
  port :fbctl_dis_cerr_c3 => [:tagctl, :fbctl_dis_cerr_c3]
  port :fbctl_dis_uerr_c3 => [:tagctl, :fbctl_dis_uerr_c3]
  port :oqctl_st_complete_c7 => [:tagctl, :oqctl_st_complete_c7]
  port :arbdp_tecc_c1 => [:tagctl, :arbdp_tecc_c1]
  port :areset_l_0_buf_l => [:tagctl, :arst_l]
  port :greset_l_0_buf_l => [:tagctl, :grst_l]
  port :tagctl_dbginit_l => [:tagctl, :dbginit_l]
  port :rclk => [:tagctl, :rclk]
  port :scannet_79 => [:tagctl, :si]
  port :scan_enable_0_buf_l => [:tagctl, :se]
  port :error_nceen => [:tagctl, :error_nceen]
  port :error_ceen => [:tagctl, :error_ceen]
  port :tagdp_mbctl_par_err_c3 => [:tagctl, :tagdp_mbctl_par_err_c3]

  instance :mbctl, SctagMbctl
  port [:mbctl, :so] => :scannet_79
  port [:mbctl, :mbctl_arbctl_cnt12_px2_prev] => :mbctl_arbctl_cnt12_px2_prev
  port [:mbctl, :mbctl_arbctl_snp_cnt8_px1] => :mbctl_arbctl_snp_cnt8_px1
  port [:mbctl, :mbctl_arbctl_vld_px1] => :mbctl_arbctl_vld_px1
  port [:mbctl, :mbctl_nondep_fbhit_c3] => :mbctl_nondep_fbhit_c3
  port [:mbctl, :mbctl_hit_c3] => :mbctl_hit_c3
  port [:mbctl, :mbctl_arbctl_hit_c3] => :mbctl_arbctl_hit_c3
  port [:mbctl, :mbctl_arbdp_ctrue_px2] => :mbctl_arbdp_ctrue_px2
  port [:mbctl, :mbctl_arb_l2rd_en] => :mbctl_arb_l2rd_en
  port [:mbctl, :mbctl_arb_dramrd_en] => :mbctl_arb_dramrd_en
  port [:mbctl, :mbctl_tagctl_hit_unqual_c2] => :mbctl_tagctl_hit_unqual_c2
  port [:mbctl, :mbctl_corr_err_c2] => :mbctl_corr_err_c2
  port [:mbctl, :mbctl_uncorr_err_c2] => :mbctl_uncorr_err_c2
  port [:mbctl, :mbctl_wr64_miss_comp_c3] => :mbctl_wr64_miss_comp_c3
  port [:mbctl, :mbctl_wbctl_mbid_c4] => :mbctl_mbctl_wbctl_mbid_c4
  port [:mbctl, :mbf_insert_mbid_c4] => :mbctl_mbf_insert_mbid_c4
  port [:mbctl, :mbf_insert_c4] => :mbf_insert_c4
  port [:mbctl, :mbctl_hit_c4] => :mbctl_hit_c4
  port [:mbctl, :mbf_delete_c4] => :mbf_delete_c4
  port [:mbctl, :mbctl_fbctl_next_vld_c4] => :mbctl_fbctl_next_vld_c4
  port [:mbctl, :mbctl_fbctl_next_link_c4] => :mbctl_mbctl_fbctl_next_link_c4
  port [:mbctl, :mbctl_fbctl_dram_pick] => :mbctl_fbctl_dram_pick
  port [:mbctl, :mbctl_fbctl_fbid] => :mbctl_mbctl_fbctl_fbid
  port [:mbctl, :mbctl_fbctl_way] => :mbctl_mbctl_fbctl_way
  port [:mbctl, :mbctl_fbctl_way_fbid_vld] => :mbctl_fbctl_way_fbid_vld
  port [:mbctl, :mbtag_wr_en_c2] => :mbtag_wr_en_c2
  port [:mbctl, :mb_write_wl] => :mbctl_mb_write_wl
  port [:mbctl, :mbctl_buf_rd_en] => :mbctl_buf_rd_en
  port [:mbctl, :mb_read_wl] => :mbctl_mb_read_wl
  port [:mbctl, :mbctl_dep_c8] => :mbctl_dep_c8
  port [:mbctl, :mb_data_write_wl] => :mbctl_mb_data_write_wl
  port [:mbctl, :mbctl_evict_c8] => :mbctl_evict_c8
  port [:mbctl, :mbctl_tecc_c8] => :mbctl_tecc_c8
  port [:mbctl, :mbctl_mbentry_c8] => :mbctl_mbctl_mbentry_c8
  port [:mbctl, :mbdata_wr_en_c8] => :mbdata_wr_en_c8
  port [:mbctl, :sctag_dram_rd_req] => :sctag_dram_rd_req
  port [:mbctl, :sctag_dram_rd_dummy_req] => :sctag_dram_rd_dummy_req
  port :tagctl_miss_unqual_c2 => [:mbctl, :tagctl_miss_unqual_c2]
  port :tagctl_hit_unqual_c2 => [:mbctl, :tagctl_hit_unqual_c2]
  port :tagctl_hit_c3 => [:mbctl, :tagctl_hit_c3]
  port :tagctl_lru_way_c4 => [:mbctl, :tagctl_lru_way_c4]
  port :tagctl_rdma_vld_px0_p => [:mbctl, :tagctl_rdma_vld_px0_p]
  port :mbctl_rdma_reg_vld_c2 => [:mbctl, :mbctl_rdma_reg_vld_c2]
  port :tagctl_hit_not_comp_c3 => [:mbctl, :tagctl_hit_not_comp_c3]
  port :alt_tagctl_miss_unqual_c3 => [:mbctl, :alt_tagctl_miss_unqual_c3]
  port :arbdp_pst_with_ctrue_c2 => [:mbctl, :arbdp_pst_with_ctrue_c2]
  port :arbdp_mbctl_pst_no_ctrue_c2 => [:mbctl, :arbdp_mbctl_pst_no_ctrue_c2]
  port :decdp_cas2_inst_c2 => [:mbctl, :decdp_cas2_inst_c2]
  port :arbdp_inst_mb_c2 => [:mbctl, :arbdp_inst_mb_c2]
  port :decdp_pst_inst_c2 => [:mbctl, :decdp_pst_inst_c2]
  port :decdp_cas1_inst_c2 => [:mbctl, :decdp_cas1_inst_c2]
  port :arbdp_inst_mb_entry_c1 => [:mbctl, :arbdp_inst_mb_entry_c1]
  port :arbdp_tecc_inst_mb_c8 => [:mbctl, :arbdp_tecc_inst_mb_c8]
  port :arbdp_rdma_inst_c1 => [:mbctl, :arbdp_rdma_inst_c1]
  port :decdp_ld64_inst_c2 => [:mbctl, :decdp_ld64_inst_c2]
  port :decdp_wr64_inst_c2 => [:mbctl, :decdp_wr64_inst_c2]
  port :decdp_bis_inst_c3 => [:mbctl, :decdp_bis_inst_c3]
  port :arbctl_csr_st_c2 => [:mbctl, :arbctl_csr_st_c2]
  port :evict_vld_c2_buf3 => [:mbctl, :arbctl_evict_vld_c2]
  port :arbctl_mbctl_inst_vld_c2 => [:mbctl, :arbctl_mbctl_inst_vld_c2]
  port :arbctl_pst_ctrue_en_c8 => [:mbctl, :arbctl_pst_ctrue_en_c8]
  port :arbctl_mbctl_hit_off_c1 => [:mbctl, :arbctl_mbctl_hit_off_c1]
  port :arbctl_evict_tecc_vld_c2 => [:mbctl, :arbctl_evict_tecc_vld_c2]
  port :arbdp_inst_dep_c2 => [:mbctl, :arbdp_inst_dep_c2]
  port :arbdp_addr_c1c2comp_c1 => [:mbctl, :arbdp_addr_c1c2comp_c1]
  port :arbdp_addr_c1c3comp_c1 => [:mbctl, :arbdp_addr_c1c3comp_c1]
  port :idx_c1c2comp_c1 => [:mbctl, :idx_c1c2comp_c1]
  port :idx_c1c3comp_c1 => [:mbctl, :idx_c1c3comp_c1]
  port :arbctl_mbctl_cas1_hit_c8 => [:mbctl, :arbctl_mbctl_cas1_hit_c8]
  port :arbctl_mbctl_ctrue_c9 => [:mbctl, :arbctl_mbctl_ctrue_c9]
  port :arbctl_mbctl_mbsel_c1 => [:mbctl, :arbctl_mbctl_mbsel_c1]
  port :mb_cam_match => [:mbctl, :mb_cam_match]
  port :mb_cam_match_idx => [:mbctl, :mb_cam_match_idx]
  port :decc_uncorr_err_c8 => [:mbctl, :decc_uncorr_err_c8]
  port :mbctl_decc_spcd_corr_err_c8 => [:mbctl, :decc_spcd_corr_err_c8]
  port :mbctl_decc_spcfb_corr_err_c8 => [:mbctl, :decc_spcfb_corr_err_c8]
  port :fbctl_mbctl_match_c2 => [:mbctl, :fbctl_mbctl_match_c2]
  port :fbctl_mbctl_stinst_match_c2 => [:mbctl, :fbctl_mbctl_stinst_match_c2]
  port :fbctl_mbctl_entry_avail => [:mbctl, :fbctl_mbctl_entry_avail]
  port :fbf_ready_miss_r1 => [:mbctl, :fbf_ready_miss_r1]
  port :fbf_enc_ld_mbid_r1 => [:mbctl, :fbf_enc_ld_mbid_r1]
  port :fbf_st_or_dep_rdy_c4 => [:mbctl, :fbf_st_or_dep_rdy_c4]
  port :fbf_enc_dep_mbid_c4 => [:mbctl, :fbf_enc_dep_mbid_c4]
  port :fb_count_eq_0 => [:mbctl, :fb_count_eq_0]
  port :fbctl_mbctl_fbid_d2 => [:mbctl, :fbctl_mbctl_fbid_d2]
  port :fbctl_mbctl_nofill_d2 => [:mbctl, :fbctl_mbctl_nofill_d2]
  port :wbctl_hit_unqual_c2 => [:mbctl, :wbctl_hit_unqual_c2]
  port :wbctl_mbctl_dep_rdy_en => [:mbctl, :wbctl_mbctl_dep_rdy_en]
  port :wbctl_mbctl_dep_mbid => [:mbctl, :wbctl_mbctl_dep_mbid]
  port :rdmatctl_hit_unqual_c2 => [:mbctl, :rdmatctl_hit_unqual_c2]
  port :rdmatctl_mbctl_dep_mbid => [:mbctl, :rdmatctl_mbctl_dep_mbid]
  port :rdmatctl_mbctl_dep_rdy_en => [:mbctl, :rdmatctl_mbctl_dep_rdy_en]
  port :tagctl_mbctl_par_err_c3 => [:mbctl, :tagctl_mbctl_par_err_c3]
  port :dram_sctag_rd_ack => [:mbctl, :dram_sctag_rd_ack]
  port :csr_mbctl_l2off => [:mbctl, :l2_bypass_mode_on]
  port :mbctl_l2_dir_map_on => [:mbctl, :l2_dir_map_on]
  port :rclk => [:mbctl, :rclk]
  port :areset_l_0_buf_k => [:mbctl, :arst_l]
  port :greset_l_0_buf_k => [:mbctl, :grst_l]
  port :mbctl_dbginit_l => [:mbctl, :dbginit_l]
  port :scannet_78 => [:mbctl, :si]
  port :scan_enable_0_buf_k => [:mbctl, :se]
  port :mux_drive_disable_0_buf_k => [:mbctl, :rst_tri_en]
  port :arbctl_tecc_c2 => [:mbctl, :arbctl_tecc_c2]
  port :arbctl_mbctl_inval_inst_c2 => [:mbctl, :arbctl_mbctl_inval_inst_c2]

  instance :min_rptr_1, SctagMinRptr
  port [:min_rptr_1, :sig_buf] => :min_rptr_1_sig_buf
  port :min_rptr_1_sig => [:min_rptr_1, :sig]

  instance :mbdata, BwRRf16x128d
  port [:mbdata, :dout] => :mbdata_dout
  port [:mbdata, :so] => :scannet_62
  port :mbdata_din => [:mbdata, :din]
  port :mb_read_wl_buf => [:mbdata, :rd_wl]
  port :mb_data_write_wl_buf => [:mbdata, :wr_wl]
  port :mbctl_buf_rd_en_buf => [:mbdata, :read_en]
  port :mbdata_wr_en_c8_minbuf => [:mbdata, :wr_en]
  port :mem_write_disable_0_buf_i => [:mbdata, :rst_tri_en]
  port :rclk => [:mbdata, :rclk]
  port :scan_enable_0_buf_i => [:mbdata, :se]
  port :scannet_61 => [:mbdata, :si]
  port :areset_l_0_buf_i => [:mbdata, :reset_l]
  port :sehold_0_buf_i => [:mbdata, :sehold]

  instance :mbtag, BwRCm16x40
  port [:mbtag, :dout] => :mbtag_dout
  port [:mbtag, :match] => :mbtag_match
  port [:mbtag, :match_idx] => :mbtag_match_idx
  port [:mbtag, :so] => :scannet_78
  port :mbtag_adr_w => [:mbtag, :adr_w]
  port :mb_write_addr => [:mbtag, :din]
  port :mbtag_wr_en_c2 => [:mbtag, :write_en]
  port :mem_write_disable_0_buf_j => [:mbtag, :rst_tri_en]
  port :mb_read_wl => [:mbtag, :adr_r]
  port :mbctl_buf_rd_en_rep1 => [:mbtag, :read_en]
  port :arbctl_mb_camen_px2 => [:mbtag, :lookup_en]
  port :mbtag_key => [:mbtag, :key]
  port :rclk => [:mbtag, :rclk]
  port :sehold_0_buf_j => [:mbtag, :sehold]
  port :scan_enable_0_buf_j => [:mbtag, :se]
  port :scannet_77 => [:mbtag, :si]
  port :areset_l_0_buf_j => [:mbtag, :rst_l]

  instance :slow_rep_extra, SctagSlowRptr
  port [:slow_rep_extra, :mux_drive_disable_0_buf] => :mb_data_write_wl_9_rep1
  port [:slow_rep_extra, :mux_drive_disable_1_buf] => :mb_data_write_wl_1_rep1
  port [:slow_rep_extra, :mem_write_disable_0_buf] => :mbctl_buf_rd_en_rep1
  port [:slow_rep_extra, :mem_write_disable_1_buf] => :mb_write_wl_15_rep1
  port [:slow_rep_extra, :sig0_buf] => :mb_write_wl_12_rep1
  port [:slow_rep_extra, :sig1_buf] => :mb_write_wl_11_rep1
  port [:slow_rep_extra, :sig2_buf] => :mb_write_wl_7_rep1
  port [:slow_rep_extra, :sig3_buf] => :mb_write_wl_6_rep1
  port :slow_rep_extra_areset_l_0 => [:slow_rep_extra, :areset_l_0]
  port :slow_rep_extra_areset_l_1 => [:slow_rep_extra, :areset_l_1]
  port :slow_rep_extra_greset_l_0 => [:slow_rep_extra, :greset_l_0]
  port :slow_rep_extra_greset_l_1 => [:slow_rep_extra, :greset_l_1]
  port :slow_rep_extra_scan_enable_0 => [:slow_rep_extra, :scan_enable_0]
  port :slow_rep_extra_scan_enable_1 => [:slow_rep_extra, :scan_enable_1]
  port :slow_rep_extra_sehold_0 => [:slow_rep_extra, :sehold_0]
  port :slow_rep_extra_sehold_1 => [:slow_rep_extra, :sehold_1]
  port :slow_rep_extra_mux_drive_disable_0 => [:slow_rep_extra, :mux_drive_disable_0]
  port :slow_rep_extra_mux_drive_disable_1 => [:slow_rep_extra, :mux_drive_disable_1]
  port :mbctl_buf_rd_en => [:slow_rep_extra, :mem_write_disable_0]
  port :slow_rep_extra_mem_write_disable_1 => [:slow_rep_extra, :mem_write_disable_1]
  port :slow_rep_extra_sig0 => [:slow_rep_extra, :sig0]
  port :slow_rep_extra_sig1 => [:slow_rep_extra, :sig1]
  port :slow_rep_extra_sig2 => [:slow_rep_extra, :sig2]
  port :slow_rep_extra_sig3 => [:slow_rep_extra, :sig3]

  instance :fbctl, SctagFbctl
  port [:fbctl, :fbctl_fbtag_wr_ptr] => :fbctl_fbctl_fbtag_wr_ptr
  port [:fbctl, :fbctl_fbtag_wr_en] => :fbctl_fbtag_wr_en
  port [:fbctl, :fbctl_buf_rd_en] => :fbctl_buf_rd_en
  port [:fbctl, :fbctl_fbtag_rd_ptr] => :fbctl_fbctl_fbtag_rd_ptr
  port [:fbctl, :so] => :scannet_74
  port [:fbctl, :fbctl_tagctl_hit_c2] => :fbctl_tagctl_hit_c2
  port [:fbctl, :fbctl_fbd_rd_en_c2] => :fbctl_fbd_rd_en_c2
  port [:fbctl, :fbctl_fbd_rd_entry_c2] => :fbctl_fbctl_fbd_rd_entry_c2
  port [:fbctl, :dram_sctag_chunk_id_r1] => :fbctl_dram_sctag_chunk_id_r1
  port [:fbctl, :dram_sctag_data_vld_r1] => :dram_sctag_data_vld_r1
  port [:fbctl, :fbctl_fbd_wr_entry_r1] => :fbctl_fbctl_fbd_wr_entry_r1
  port [:fbctl, :sctag_dram_rd_req_id] => :fbctl_sctag_dram_rd_req_id
  port [:fbctl, :fb_count_eq_0] => :fb_count_eq_0
  port [:fbctl, :fbctl_mbctl_entry_avail] => :fbctl_mbctl_entry_avail
  port [:fbctl, :fbctl_mbctl_match_c2] => :fbctl_mbctl_match_c2
  port [:fbctl, :fbctl_mbctl_fbid_d2] => :fbctl_fbctl_mbctl_fbid_d2
  port [:fbctl, :fbf_enc_ld_mbid_r1] => :fbctl_fbf_enc_ld_mbid_r1
  port [:fbctl, :fbf_ready_miss_r1] => :fbf_ready_miss_r1
  port [:fbctl, :fbf_enc_dep_mbid_c4] => :fbctl_fbf_enc_dep_mbid_c4
  port [:fbctl, :fbf_st_or_dep_rdy_c4] => :fbf_st_or_dep_rdy_c4
  port [:fbctl, :fbctl_mbctl_nofill_d2] => :fbctl_mbctl_nofill_d2
  port [:fbctl, :fbctl_mbctl_stinst_match_c2] => :fbctl_mbctl_stinst_match_c2
  port [:fbctl, :scdata_fb_hit_c3] => :scdata_fb_hit_c3
  port [:fbctl, :fbctl_vuad_bypassed_c3] => :fbctl_vuad_bypassed_c3
  port [:fbctl, :fbctl_arb_l2rd_en] => :fbctl_arb_l2rd_en
  port [:fbctl, :fbctl_arbdp_way_px2] => :fbctl_fbctl_arbdp_way_px2
  port [:fbctl, :fbctl_arbdp_tecc_px2] => :fbctl_arbdp_tecc_px2
  port [:fbctl, :fbctl_arbdp_entry_px2] => :fbctl_fbctl_arbdp_entry_px2
  port [:fbctl, :fbctl_arbctl_vld_px1] => :fbctl_arbctl_vld_px1
  port [:fbctl, :fbctl_corr_err_c8] => :fbctl_corr_err_c8
  port [:fbctl, :fbctl_uncorr_err_c8] => :fbctl_uncorr_err_c8
  port [:fbctl, :dram_scb_mecc_err_d1] => :dram_scb_mecc_err_d1
  port [:fbctl, :dram_scb_secc_err_d1] => :dram_scb_secc_err_d1
  port [:fbctl, :fbctl_spc_corr_err_c7] => :fbctl_spc_corr_err_c7
  port [:fbctl, :fbctl_spc_uncorr_err_c7] => :fbctl_spc_uncorr_err_c7
  port [:fbctl, :fbctl_spc_rd_vld_c7] => :fbctl_spc_rd_vld_c7
  port [:fbctl, :fbctl_bsc_corr_err_c12] => :fbctl_bsc_corr_err_c12
  port [:fbctl, :fbctl_ld64_fb_hit_c12] => :fbctl_ld64_fb_hit_c12
  port [:fbctl, :fbctl_dis_cerr_c3] => :fbctl_dis_cerr_c3
  port [:fbctl, :fbctl_dis_uerr_c3] => :fbctl_dis_uerr_c3
  port :rdmard_cerr_c12 => [:fbctl, :rdmard_cerr_c12]
  port :rdmard_uerr_c12 => [:fbctl, :rdmard_uerr_c12]
  port :ev_cerr_r6 => [:fbctl, :ev_cerr_r6]
  port :ev_uerr_r6 => [:fbctl, :ev_uerr_r6]
  port :mux_drive_disable_0_buf_k => [:fbctl, :rst_tri_en]
  port :mbctl_fbctl_next_vld_c4 => [:fbctl, :mbctl_fbctl_next_vld_c4]
  port :mbctl_fbctl_next_link_c4 => [:fbctl, :mbctl_fbctl_next_link_c4]
  port :mbf_delete_c4 => [:fbctl, :mbf_delete_c4]
  port :mbctl_hit_c4 => [:fbctl, :mbctl_hit_c4]
  port :mbf_insert_c4 => [:fbctl, :mbf_insert_c4]
  port :fbctl_mbdata_fbctl_mbf_entry => [:fbctl, :mbdata_fbctl_mbf_entry]
  port :mbctl_fbctl_dram_pick => [:fbctl, :mbctl_fbctl_dram_pick]
  port :mbctl_fbctl_fbid => [:fbctl, :mbctl_fbctl_fbid]
  port :mbctl_fbctl_way => [:fbctl, :mbctl_fbctl_way]
  port :mbctl_fbctl_way_fbid_vld => [:fbctl, :mbctl_fbctl_way_fbid_vld]
  port :mbf_insert_mbid_c4 => [:fbctl, :mbf_insert_mbid_c4]
  port :fbctl_mbdata_fbctl_rqtyp_d1 => [:fbctl, :mbdata_fbctl_rqtyp_d1]
  port :fbctl_mbdata_fbctl_rsvd_d1 => [:fbctl, :mbdata_fbctl_rsvd_d1]
  port :decdp_imiss_inst_c2 => [:fbctl, :decdp_imiss_inst_c2]
  port :fbctl_arbdp_inst_mb_entry_c1 => [:fbctl, :arbdp_inst_mb_entry_c1]
  port :decdp_cas1_inst_c2 => [:fbctl, :decdp_cas1_inst_c2]
  port :arbdp_rdma_inst_c1 => [:fbctl, :arbdp_rdma_inst_c1]
  port :mbctl_rdma_reg_vld_c2 => [:fbctl, :mbctl_rdma_reg_vld_c2]
  port :fbctl_decc_scrd_uncorr_err_c8 => [:fbctl, :decc_scrd_uncorr_err_c8]
  port :fbctl_decc_scrd_corr_err_c8 => [:fbctl, :decc_scrd_corr_err_c8]
  port :fbctl_decc_bscd_corr_err_c8 => [:fbctl, :decc_bscd_corr_err_c8]
  port :fbctl_decc_bscd_uncorr_err_c8 => [:fbctl, :decc_bscd_uncorr_err_c8]
  port :tag_error_c8 => [:fbctl, :tag_error_c8]
  port :tagctl_rd64_complete_c11 => [:fbctl, :tagctl_rd64_complete_c11]
  port :cerr_ack_tmp_c4 => [:fbctl, :cerr_ack_tmp_c4]
  port :uerr_ack_tmp_c4 => [:fbctl, :uerr_ack_tmp_c4]
  port :spc_rd_cond_c3 => [:fbctl, :spc_rd_cond_c3]
  port :csr_fbctl_scrub_ready => [:fbctl, :csr_fbctl_scrub_ready]
  port :arbctl_fbctl_fbsel_c1 => [:fbctl, :arbctl_fbctl_fbsel_c1]
  port :arbctl_fill_vld_c2 => [:fbctl, :arbctl_fill_vld_c2]
  port :arbctl_fbctl_hit_off_c1 => [:fbctl, :arbctl_fbctl_hit_off_c1]
  port :arbctl_fbctl_inst_vld_c2 => [:fbctl, :arbctl_fbctl_inst_vld_c2]
  port :decdp_wr8_inst_c2 => [:fbctl, :decdp_wr8_inst_c2]
  port :arbdp_inst_mb_c2 => [:fbctl, :arbdp_inst_mb_c2]
  port :decdp_ld64_inst_c2 => [:fbctl, :decdp_ld64_inst_c2]
  port :fbctl_fb_cam_match => [:fbctl, :fb_cam_match]
  port :csr_fbctl_l2off => [:fbctl, :l2_bypass_mode_on]
  port :fbctl_l2_dir_map_on => [:fbctl, :l2_dir_map_on]
  port :dram_sctag_data_vld_r0 => [:fbctl, :dram_sctag_data_vld_r0]
  port :dram_sctag_rd_req_id_r0 => [:fbctl, :dram_sctag_rd_req_id_r0]
  port :dram_sctag_chunk_id_r0 => [:fbctl, :dram_sctag_chunk_id_r0]
  port :dram_sctag_secc_err_r2 => [:fbctl, :dram_sctag_secc_err_r2]
  port :dram_sctag_mecc_err_r2 => [:fbctl, :dram_sctag_mecc_err_r2]
  port :dram_sctag_scb_mecc_err => [:fbctl, :dram_sctag_scb_mecc_err]
  port :dram_sctag_scb_secc_err => [:fbctl, :dram_sctag_scb_secc_err]
  port :tagctl_rdma_gate_off_c2 => [:fbctl, :tagctl_rdma_gate_off_c2]
  port :areset_l_0_buf_k => [:fbctl, :arst_l]
  port :greset_l_0_buf_k => [:fbctl, :grst_l]
  port :fbctl_dbginit_l => [:fbctl, :dbginit_l]
  port :scannet_73 => [:fbctl, :si]
  port :scan_enable_0_buf_k => [:fbctl, :se]
  port :rclk => [:fbctl, :rclk]

  instance :fbtag, BwRCm16x40b
  port [:fbtag, :dout] => :fbtag_dout
  port [:fbtag, :match] => :fbtag_match
  port [:fbtag, :so] => :scannet_77
  port :fbtag_adr_w => [:fbtag, :adr_w]
  port :fbtag_din => [:fbtag, :din]
  port :fbctl_fbtag_wr_en => [:fbtag, :write_en]
  port :mem_write_disable_0_buf_j => [:fbtag, :rst_tri_en]
  port :fbtag_adr_r => [:fbtag, :adr_r]
  port :fbctl_buf_rd_en => [:fbtag, :read_en]
  port :arbctl_inst_vld_c1 => [:fbtag, :lookup_en]
  port :lkup_addr_c1 => [:fbtag, :key]
  port :rclk => [:fbtag, :rclk]
  port :sehold_0_buf_j => [:fbtag, :sehold]
  port :scan_enable_0_buf_j => [:fbtag, :se]
  port :scannet_76 => [:fbtag, :si]
  port :areset_l_0_buf_j => [:fbtag, :rst_l]

  instance :arbdatadp, SctagArbdatadp
  port [:arbdatadp, :so] => :scannet_58
  port [:arbdatadp, :arbdp_oqdp_int_ret_c7] => :arbdatadp_arbdp_oqdp_int_ret_c7
  port [:arbdatadp, :arbdp_store_data_c2] => :arbdatadp_arbdp_store_data_c2
  port [:arbdatadp, :arbdata_wr_data_c2] => :arbdatadp_arbdata_wr_data_c2
  port [:arbdatadp, :mbdata_inst_data_c8] => :arbdatadp_mbdata_inst_data_c8
  port [:arbdatadp, :csr_inst_wr_data_c8] => :arbdatadp_csr_inst_wr_data_c8
  port [:arbdatadp, :csr_bist_wr_data_c8] => :arbdatadp_csr_bist_wr_data_c8
  port [:arbdatadp, :word_lower_cmp_c8] => :word_lower_cmp_c8
  port [:arbdatadp, :word_upper_cmp_c8] => :word_upper_cmp_c8
  port :iq_arbdp_data_px2 => [:arbdatadp, :iq_arbdp_data_px2]
  port :snpq_arbdp_data_px2 => [:arbdatadp, :snpq_arbdp_data_px2]
  port :arbdatadp_mb_data_read_data => [:arbdatadp, :mb_data_read_data]
  port :mbctl_arb_l2rd_en => [:arbdatadp, :mbctl_arb_l2rd_en]
  port :mux2_snpsel_px2 => [:arbdatadp, :mux2_snpsel_px2]
  port :mux3_bufsel_px2 => [:arbdatadp, :mux3_bufsel_px2]
  port :mux4_c1sel_px2 => [:arbdatadp, :mux4_c1sel_px2]
  port :arbctl_decc_data_sel_c9 => [:arbdatadp, :arbctl_decc_data_sel_c9]
  port :bist_or_diag_acc_c1 => [:arbdatadp, :bist_or_diag_acc_c1]
  port :arbdp_poison_c1 => [:arbdatadp, :arbdp_poison_c1]
  port :mbist_write_data => [:arbdatadp, :bist_data_data_c1]
  port :mbist_arb_l2d_write => [:arbdatadp, :bist_data_enable_c1]
  port :deccdp_arbdp_data_c8 => [:arbdatadp, :deccdp_arbdp_data_c8]
  port :dword_mask_c8 => [:arbdatadp, :dword_mask_c8]
  port :rclk => [:arbdatadp, :rclk]
  port :scannet_57 => [:arbdatadp, :si]
  port :scan_enable_0_buf_j => [:arbdatadp, :se]

  instance :arbaddrdp, SctagArbaddrdp
  port [:arbaddrdp, :tagdp_evict_tag_c4_buf] => :arbaddrdp_tagdp_evict_tag_c4_buf
  port [:arbaddrdp, :so] => :scannet_59
  port [:arbaddrdp, :arbdp_tag_idx_px2] => :arbaddrdp_arbdp_tag_idx_px2
  port [:arbaddrdp, :arbdp_vuad_idx1_px2] => :arbaddrdp_arbdp_vuad_idx1_px2
  port [:arbaddrdp, :arbdp_vuad_idx2_px2] => :arbaddrdp_arbdp_vuad_idx2_px2
  port [:arbaddrdp, :arbdp_tagdata_px2] => :arbaddrdp_arbdp_tagdata_px2
  port [:arbaddrdp, :arbdp_cam_addr_px2] => :arbaddrdp_arbdp_cam_addr_px2
  port [:arbaddrdp, :arbdp_new_addr5to4_px2] => :arbaddrdp_arbdp_new_addr5to4_px2
  port [:arbaddrdp, :arbdp_addr_c1c2comp_c1] => :arbdp_addr_c1c2comp_c1
  port [:arbaddrdp, :arbdp_addr_c1c3comp_c1] => :arbdp_addr_c1c3comp_c1
  port [:arbaddrdp, :idx_c1c2comp_c1] => :idx_c1c2comp_c1
  port [:arbaddrdp, :idx_c1c3comp_c1] => :idx_c1c3comp_c1
  port [:arbaddrdp, :idx_c1c4comp_c1] => :idx_c1c4comp_c1
  port [:arbaddrdp, :idx_c1c5comp_c1] => :idx_c1c5comp_c1
  port [:arbaddrdp, :arbdp_word_addr_c1] => :arbaddrdp_arbdp_word_addr_c1
  port [:arbaddrdp, :arbdp_ioaddr_c1] => :arbaddrdp_arbdp_ioaddr_c1
  port [:arbaddrdp, :arbdp_addr5to4_c1] => :arbaddrdp_arbdp_addr5to4_c1
  port [:arbaddrdp, :arbdp_addr3to2_c1] => :arbaddrdp_arbdp_addr3to2_c1
  port [:arbaddrdp, :arbdp_diag_wr_way_c2] => :arbaddrdp_arbdp_diag_wr_way_c2
  port [:arbaddrdp, :sctag_scdata_set_c2] => :arbaddrdp_sctag_scdata_set_c2
  port [:arbaddrdp, :arbaddr_addr22_c2] => :arbaddr_addr22_c2
  port [:arbaddrdp, :arbdp_addr5to4_c2] => :arbaddrdp_arbdp_addr5to4_c2
  port [:arbaddrdp, :arbdp_addr_start_c2] => :arbdp_addr_start_c2
  port [:arbaddrdp, :arbaddr_idx_c3] => :arbaddrdp_arbaddr_idx_c3
  port [:arbaddrdp, :dir_cam_addr_c3] => :arbaddrdp_dir_cam_addr_c3
  port [:arbaddrdp, :arbdp_dir_wr_par_c3] => :arbdp_dir_wr_par_c3
  port [:arbaddrdp, :arbdp_addr11to8_c3] => :arbaddrdp_arbdp_addr11to8_c3
  port [:arbaddrdp, :arbdp_addr5to4_c3] => :arbaddrdp_arbdp_addr5to4_c3
  port [:arbaddrdp, :arbdp_dbg_addr_c3] => :arbaddrdp_arbdp_dbg_addr_c3
  port [:arbaddrdp, :c1_addr_eq_wb_c4] => :c1_addr_eq_wb_c4
  port [:arbaddrdp, :arbdp_rdmatctl_addr_c6] => :arbaddrdp_arbdp_rdmatctl_addr_c6
  port [:arbaddrdp, :arbdp_waddr_c6] => :arbaddrdp_arbdp_waddr_c6
  port [:arbaddrdp, :arbdp_word_addr_c6] => :arbaddrdp_arbdp_word_addr_c6
  port [:arbaddrdp, :arbdp_byte_addr_c6] => :arbaddrdp_arbdp_byte_addr_c6
  port [:arbaddrdp, :arbdp_addr22_c7] => :arbdp_addr22_c7
  port [:arbaddrdp, :arbdp_csr_addr_c9] => :arbaddrdp_arbdp_csr_addr_c9
  port [:arbaddrdp, :rdmard_addr_c12] => :arbaddrdp_rdmard_addr_c12
  port [:arbaddrdp, :arbdp_line_addr_c7] => :arbaddrdp_arbdp_line_addr_c7
  port [:arbaddrdp, :arbdp_inst_byte_addr_c7] => :arbaddrdp_arbdp_inst_byte_addr_c7
  port [:arbaddrdp, :arbdp_oqdp_l1_index_c7] => :arbaddrdp_arbdp_oqdp_l1_index_c7
  port [:arbaddrdp, :arbaddrdp_addr2_c8] => :arbaddrdp_addr2_c8
  port [:arbaddrdp, :data_ecc_idx] => :arbaddrdp_data_ecc_idx
  port [:arbaddrdp, :tag_wrdata_px2] => :arbaddrdp_tag_wrdata_px2
  port :iq_arbdp_addr_px2 => [:arbaddrdp, :iq_arbdp_addr_px2]
  port :snpq_arbdp_addr_px2 => [:arbaddrdp, :snpq_arbdp_addr_px2]
  port :evicttag_addr_px2 => [:arbaddrdp, :evicttag_addr_px2]
  port :arbaddrdp_arbdata_wr_data_c2 => [:arbaddrdp, :arbdata_wr_data_c2]
  port :tagdp_evict_tag_c4 => [:arbaddrdp, :tagdp_evict_tag_c4]
  port :csr_wr_dirpinj_en => [:arbaddrdp, :csr_wr_dirpinj_en]
  port :mux2_snpsel_px2 => [:arbaddrdp, :mux2_snpsel_px2]
  port :mux3_bufsel_px2 => [:arbaddrdp, :mux3_bufsel_px2]
  port :mux4_c1sel_px2 => [:arbaddrdp, :mux4_c1sel_px2]
  port :inc_tag_ecc_cnt_c3_n => [:arbaddrdp, :inc_tag_ecc_cnt_c3_n]
  port :data_ecc_idx_reset => [:arbaddrdp, :data_ecc_idx_reset]
  port :data_ecc_idx_en => [:arbaddrdp, :data_ecc_idx_en]
  port :sel_vuad_bist_px2 => [:arbaddrdp, :sel_vuad_bist_px2]
  port :sel_decc_or_bist_idx => [:arbaddrdp, :sel_decc_or_bist_idx]
  port :sel_diag_addr_px2 => [:arbaddrdp, :sel_diag_addr_px2]
  port :sel_tecc_addr_px2 => [:arbaddrdp, :sel_tecc_addr_px2]
  port :sel_decc_addr_px2 => [:arbaddrdp, :sel_decc_addr_px2]
  port :sel_diag_tag_addr_px2 => [:arbaddrdp, :sel_diag_tag_addr_px2]
  port :sel_lkup_stalled_tag_px2 => [:arbaddrdp, :sel_lkup_stalled_tag_px2]
  port :arbctl_imiss_hit_c10 => [:arbaddrdp, :arbctl_imiss_hit_c10]
  port :tagctl_rd64_complete_c11 => [:arbaddrdp, :tagctl_rd64_complete_c11]
  port :arbctl_imiss_hit_c4 => [:arbaddrdp, :arbctl_imiss_hit_c4]
  port :sel_c2_stall_idx_c1 => [:arbaddrdp, :sel_c2_stall_idx_c1]
  port :mbist_l2d_index => [:arbaddrdp, :bist_data_set_c1]
  port :mbist_arb_l2d_en => [:arbaddrdp, :bist_data_enable_c1]
  port :mbist_l2v_index => [:arbaddrdp, :bist_vuad_idx_px1]
  port :rclk => [:arbaddrdp, :rclk]
  port :scannet_58 => [:arbaddrdp, :si]
  port :scan_enable_0_buf_j => [:arbaddrdp, :se]
  port :diag_or_tecc_write_px2 => [:arbaddrdp, :diag_or_tecc_write_px2]
  port :sel_way_px2 => [:arbaddrdp, :sel_way_px2]

  instance :arbctl, SctagArbctl
  port [:arbctl, :arbctl_mbctl_inval_inst_c2] => :arbctl_mbctl_inval_inst_c2
  port [:arbctl, :arbctl_acc_vd_c2] => :arbctl_acc_vd_c2
  port [:arbctl, :arbctl_acc_ua_c2] => :arbctl_acc_ua_c2
  port [:arbctl, :so] => :scannet_61
  port [:arbctl, :mux1_mbsel_px2] => :mux1_mbsel_px2
  port [:arbctl, :mux2_snpsel_px2] => :mux2_snpsel_px2
  port [:arbctl, :mux3_bufsel_px2] => :mux3_bufsel_px2
  port [:arbctl, :mux4_c1sel_px2] => :mux4_c1sel_px2
  port [:arbctl, :data_ecc_idx_en] => :data_ecc_idx_en
  port [:arbctl, :data_ecc_idx_reset] => :data_ecc_idx_reset
  port [:arbctl, :sel_tecc_addr_px2] => :sel_tecc_addr_px2
  port [:arbctl, :sel_decc_addr_px2] => :sel_decc_addr_px2
  port [:arbctl, :sel_diag_addr_px2] => :sel_diag_addr_px2
  port [:arbctl, :sel_diag_tag_addr_px2] => :sel_diag_tag_addr_px2
  port [:arbctl, :inc_tag_ecc_cnt_c3_n] => :inc_tag_ecc_cnt_c3_n
  port [:arbctl, :sel_lkup_stalled_tag_px2] => :sel_lkup_stalled_tag_px2
  port [:arbctl, :bist_or_diag_acc_c1] => :bist_or_diag_acc_c1
  port [:arbctl, :sel_decc_or_bist_idx] => :sel_decc_or_bist_idx
  port [:arbctl, :sel_vuad_bist_px2] => :sel_vuad_bist_px2
  port [:arbctl, :arbctl_mbctl_inst_vld_c2] => :arbctl_mbctl_inst_vld_c2
  port [:arbctl, :arbctl_fbctl_inst_vld_c2] => :arbctl_fbctl_inst_vld_c2
  port [:arbctl, :arbctl_inst_vld_c2] => :arbctl_inst_vld_c2
  port [:arbctl, :arbctl_tagctl_inst_vld_c2] => :arbctl_tagctl_inst_vld_c2
  port [:arbctl, :arbctl_wbctl_inst_vld_c2] => :arbctl_wbctl_inst_vld_c2
  port [:arbctl, :arbctl_imiss_hit_c10] => :arbctl_imiss_hit_c10
  port [:arbctl, :arbctl_imiss_hit_c4] => :arbctl_imiss_hit_c4
  port [:arbctl, :arbctl_evict_c3] => :arbctl_evict_c3
  port [:arbctl, :arbctl_evict_c4] => :arbctl_evict_c4
  port [:arbctl, :sel_c2_stall_idx_c1] => :sel_c2_stall_idx_c1
  port [:arbctl, :arbctl_vuad_acc_px2] => :arbctl_vuad_acc_px2
  port [:arbctl, :arbctl_tag_wr_px2] => :arbctl_tag_wr_px2
  port [:arbctl, :arbctl_vuad_idx2_sel_px2_n] => :arbctl_vuad_idx2_sel_px2_n
  port [:arbctl, :arbctl_mb_camen_px2] => :arbctl_mb_camen_px2
  port [:arbctl, :arbctl_fbctl_fbsel_c1] => :arbctl_fbctl_fbsel_c1
  port [:arbctl, :arbctl_mbctl_mbsel_c1] => :arbctl_mbctl_mbsel_c1
  port [:arbctl, :arbctl_iqsel_px2] => :arbctl_iqsel_px2
  port [:arbctl, :arbctl_evict_vld_c2] => :arbctl_evict_vld_c2
  port [:arbctl, :arbctl_inst_diag_c1] => :arbctl_inst_diag_c1
  port [:arbctl, :arbctl_inst_vld_c1] => :arbctl_inst_vld_c1
  port [:arbctl, :scdata_fbrd_c3] => :scdata_fbrd_c3
  port [:arbctl, :arbctl_mbctl_ctrue_c9] => :arbctl_mbctl_ctrue_c9
  port [:arbctl, :arbctl_mbctl_cas1_hit_c8] => :arbctl_mbctl_cas1_hit_c8
  port [:arbctl, :arbctl_decc_data_sel_c9] => :arbctl_decc_data_sel_c9
  port [:arbctl, :arbctl_tecc_way_c2] => :arbctl_arbctl_tecc_way_c2
  port [:arbctl, :arbctl_l2tag_vld_c4] => :arbctl_l2tag_vld_c4
  port [:arbctl, :dword_mask_c8] => :arbctl_dword_mask_c8
  port [:arbctl, :arbctl_fill_vld_c2] => :arbctl_fill_vld_c2
  port [:arbctl, :arbctl_imiss_vld_c2] => :arbctl_imiss_vld_c2
  port [:arbctl, :arbctl_normal_tagacc_c2] => :arbctl_normal_tagacc_c2
  port [:arbctl, :arbctl_tagdp_tecc_c2] => :arbctl_tagdp_tecc_c2
  port [:arbctl, :arbctl_dir_vld_c3_l] => :arbctl_dir_vld_c3_l
  port [:arbctl, :arbctl_dc_rd_en_c3] => :arbctl_dc_rd_en_c3
  port [:arbctl, :arbctl_ic_rd_en_c3] => :arbctl_ic_rd_en_c3
  port [:arbctl, :arbctl_dc_wr_en_c3] => :arbctl_dc_wr_en_c3
  port [:arbctl, :arbctl_ic_wr_en_c3] => :arbctl_ic_wr_en_c3
  port [:arbctl, :arbctl_dir_panel_dcd_c3] => :arbctl_arbctl_dir_panel_dcd_c3
  port [:arbctl, :arbctl_dir_panel_icd_c3] => :arbctl_arbctl_dir_panel_icd_c3
  port [:arbctl, :arbctl_lkup_bank_ena_dcd_c3] => :arbctl_arbctl_lkup_bank_ena_dcd_c3
  port [:arbctl, :arbctl_lkup_bank_ena_icd_c3] => :arbctl_arbctl_lkup_bank_ena_icd_c3
  port [:arbctl, :arbctl_inval_mask_dcd_c3] => :arbctl_arbctl_inval_mask_dcd_c3
  port [:arbctl, :arbctl_inval_mask_icd_c3] => :arbctl_arbctl_inval_mask_icd_c3
  port [:arbctl, :arbctl_wr_dc_dir_entry_c3] => :arbctl_arbctl_wr_dc_dir_entry_c3
  port [:arbctl, :arbctl_wr_ic_dir_entry_c3] => :arbctl_arbctl_wr_ic_dir_entry_c3
  port [:arbctl, :dir_addr_c9] => :arbctl_dir_addr_c9
  port [:arbctl, :arbctl_dir_wr_en_c4] => :arbctl_dir_wr_en_c4
  port [:arbctl, :arbctl_csr_wr_en_c7] => :arbctl_csr_wr_en_c7
  port [:arbctl, :arbctl_csr_rd_en_c7] => :arbctl_csr_rd_en_c7
  port [:arbctl, :arbctl_evict_c5] => :arbctl_evict_c5
  port [:arbctl, :arbctl_waysel_gate_c2] => :arbctl_waysel_gate_c2
  port [:arbctl, :arbctl_data_diag_st_c2] => :arbctl_data_diag_st_c2
  port [:arbctl, :arbctl_inval_inst_c2] => :arbctl_inval_inst_c2
  port [:arbctl, :arbctl_inst_diag_c2] => :arbctl_inst_diag_c2
  port [:arbctl, :decdp_ld64_inst_c1] => :decdp_ld64_inst_c1
  port [:arbctl, :arbctl_waysel_inst_vld_c2] => :arbctl_waysel_inst_vld_c2
  port [:arbctl, :arbctl_coloff_inst_vld_c2] => :arbctl_coloff_inst_vld_c2
  port [:arbctl, :arbctl_rdwr_inst_vld_c2] => :arbctl_rdwr_inst_vld_c2
  port [:arbctl, :ic_inval_vld_c7] => :ic_inval_vld_c7
  port [:arbctl, :dc_inval_vld_c7] => :dc_inval_vld_c7
  port [:arbctl, :arbctl_inst_l2data_vld_c6] => :arbctl_inst_l2data_vld_c6
  port [:arbctl, :arbctl_csr_wr_en_c3] => :arbctl_csr_wr_en_c3
  port [:arbctl, :arbctl_csr_rd_en_c3] => :arbctl_csr_rd_en_c3
  port [:arbctl, :arbctl_diag_complete_c3] => :arbctl_diag_complete_c3
  port [:arbctl, :arbctl_tagctl_pst_with_ctrue_c1] => :arbctl_tagctl_pst_with_ctrue_c1
  port [:arbctl, :arbctl_csr_st_c2] => :arbctl_csr_st_c2
  port [:arbctl, :arbctl_mbctl_hit_off_c1] => :arbctl_mbctl_hit_off_c1
  port [:arbctl, :arbctl_pst_ctrue_en_c8] => :arbctl_pst_ctrue_en_c8
  port [:arbctl, :arbctl_evict_tecc_vld_c2] => :arbctl_evict_tecc_vld_c2
  port [:arbctl, :arbctl_fbctl_hit_off_c1] => :arbctl_fbctl_hit_off_c1
  port [:arbctl, :arbctl_wbctl_hit_off_c1] => :arbctl_wbctl_hit_off_c1
  port [:arbctl, :arbctl_inst_l2vuad_vld_c6] => :arbctl_inst_l2vuad_vld_c6
  port [:arbctl, :arbctl_inst_l2tag_vld_c6] => :arbctl_inst_l2tag_vld_c6
  port [:arbctl, :arbctl_snpsel_c1] => :arbctl_snpsel_c1
  port [:arbctl, :arbctl_dbgdp_inst_vld_c3] => :arbctl_dbgdp_inst_vld_c3
  port [:arbctl, :decdp_tagctl_wr_c1] => :decdp_tagctl_wr_c1
  port [:arbctl, :decdp_pst_inst_c2] => :decdp_pst_inst_c2
  port [:arbctl, :decdp_fwd_req_c2] => :decdp_fwd_req_c2
  port [:arbctl, :decdp_swap_inst_c2] => :decdp_swap_inst_c2
  port [:arbctl, :decdp_imiss_inst_c2] => :decdp_imiss_inst_c2
  port [:arbctl, :decdp_inst_int_c2] => :decdp_inst_int_c2
  port [:arbctl, :decdp_inst_int_c1] => :decdp_inst_int_c1
  port [:arbctl, :decdp_ld64_inst_c2] => :decdp_ld64_inst_c2
  port [:arbctl, :decdp_bis_inst_c3] => :decdp_bis_inst_c3
  port [:arbctl, :decdp_rmo_st_c3] => :decdp_rmo_st_c3
  port [:arbctl, :decdp_strst_inst_c2] => :decdp_strst_inst_c2
  port [:arbctl, :decdp_wr8_inst_c2] => :decdp_wr8_inst_c2
  port [:arbctl, :decdp_wr64_inst_c2] => :decdp_wr64_inst_c2
  port [:arbctl, :decdp_st_inst_c2] => :decdp_st_inst_c2
  port [:arbctl, :decdp_st_inst_c3] => :decdp_st_inst_c3
  port [:arbctl, :decdp_st_with_ctrue_c2] => :decdp_st_with_ctrue_c2
  port [:arbctl, :decdp_ld_inst_c2] => :decdp_ld_inst_c2
  port [:arbctl, :arbdp_dword_st_c2] => :arbdp_dword_st_c2
  port [:arbctl, :arbdp_pst_with_ctrue_c2] => :arbdp_pst_with_ctrue_c2
  port [:arbctl, :decdp_cas1_inst_c2] => :decdp_cas1_inst_c2
  port [:arbctl, :decdp_cas2_inst_c2] => :decdp_cas2_inst_c2
  port [:arbctl, :decdp_cas2_from_mb_c2] => :decdp_cas2_from_mb_c2
  port [:arbctl, :decdp_cas2_from_mb_ctrue_c2] => :decdp_cas2_from_mb_ctrue_c2
  port [:arbctl, :arbctl_inst_l2vuad_vld_c3] => :arbctl_inst_l2vuad_vld_c3
  port [:arbctl, :write_req_c3] => :write_req_c3
  port [:arbctl, :atomic_req_c3] => :atomic_req_c3
  port [:arbctl, :prim_req_c3] => :prim_req_c3
  port [:arbctl, :decdp_pf_inst_c5] => :decdp_pf_inst_c5
  port [:arbctl, :decdp_strld_inst_c6] => :decdp_strld_inst_c6
  port [:arbctl, :decdp_atm_inst_c6] => :decdp_atm_inst_c6
  port [:arbctl, :store_err_c8] => :store_err_c8
  port [:arbctl, :arbdp_tecc_inst_mb_c8] => :arbdp_tecc_inst_mb_c8
  port [:arbctl, :arbctl_tagdp_perr_vld_c2] => :arbctl_tagdp_perr_vld_c2
  port [:arbctl, :arbdp_tagctl_pst_no_ctrue_c2] => :arbdp_tagctl_pst_no_ctrue_c2
  port [:arbctl, :arbdp_mbctl_pst_no_ctrue_c2] => :arbdp_mbctl_pst_no_ctrue_c2
  port [:arbctl, :arbdp_vuadctl_pst_no_ctrue_c2] => :arbdp_vuadctl_pst_no_ctrue_c2
  port [:arbctl, :arbctl_tecc_c2] => :arbctl_tecc_c2
  port [:arbctl, :vuadctl_no_bypass_px2] => :vuadctl_no_bypass_px2
  port [:arbctl, :sel_way_px2] => :sel_way_px2
  port [:arbctl, :diag_or_tecc_write_px2] => :diag_or_tecc_write_px2
  port [:arbctl, :arbctl_tag_rd_px2] => :arbctl_tag_rd_px2
  port [:arbctl, :arbctl_tag_way_px2] => :arbctl_arbctl_tag_way_px2
  port [:arbctl, :mux1_mbsel_px1] => :mux1_mbsel_px1
  port [:arbctl, :wr8_inst_no_ctrue_c1] => :wr8_inst_no_ctrue_c1
  port :oqctl_arbctl_full_px2 => [:arbctl, :oqctl_arbctl_full_px2]
  port :mbctl_arbctl_vld_px1 => [:arbctl, :mbctl_arbctl_vld_px1]
  port :mbctl_arbctl_cnt12_px2_prev => [:arbctl, :mbctl_arbctl_cnt12_px2_prev]
  port :mbctl_arbctl_snp_cnt8_px1 => [:arbctl, :mbctl_arbctl_snp_cnt8_px1]
  port :wbctl_arbctl_full_px1 => [:arbctl, :wbctl_arbctl_full_px1]
  port :mbctl_arbctl_hit_c3 => [:arbctl, :mbctl_arbctl_hit_c3]
  port :fbctl_arbctl_vld_px1 => [:arbctl, :fbctl_arbctl_vld_px1]
  port :iq_arbctl_vld_px2 => [:arbctl, :iq_arbctl_vld_px2]
  port :iq_arbctl_vbit_px2 => [:arbctl, :iq_arbctl_vbit_px2]
  port :iq_arbctl_atm_px2 => [:arbctl, :iq_arbctl_atm_px2]
  port :iq_arbctl_csr_px2 => [:arbctl, :iq_arbctl_csr_px2]
  port :iq_arbctl_st_px2 => [:arbctl, :iq_arbctl_st_px2]
  port :snpq_arbctl_vld_px1 => [:arbctl, :snpq_arbctl_vld_px1]
  port :tagctl_decc_data_sel_c8 => [:arbctl, :tagctl_decc_data_sel_c8]
  port :tagctl_rdma_vld_px1 => [:arbctl, :tagctl_rdma_vld_px1]
  port :arbctl_data_ecc_active_c3 => [:arbctl, :data_ecc_active_c3]
  port :decc_tag_acc_en_px2 => [:arbctl, :decc_tag_acc_en_px2]
  port :mbctl_nondep_fbhit_c3 => [:arbctl, :mbctl_nondep_fbhit_c3]
  port :mbist_arb_l2d_en => [:arbctl, :mbist_arb_l2d_en]
  port :mbist_l2v_read => [:arbctl, :bist_vuad_rd_en_px1]
  port :arbdp_inst_fb_c2 => [:arbctl, :arbdp_inst_fb_c2]
  port :arbctl_arbdp_ioaddr_c1_39to37 => [:arbctl, :arbdp_ioaddr_c1_39to37]
  port :arbctl_arbdp_ioaddr_c1_35to33 => [:arbctl, :arbdp_ioaddr_c1_35to33]
  port :size_field_c8 => [:arbctl, :size_field_c8]
  port :word_lower_cmp_c8 => [:arbctl, :word_lower_cmp_c8]
  port :word_upper_cmp_c8 => [:arbctl, :word_upper_cmp_c8]
  port :arbaddrdp_addr2_c8 => [:arbctl, :arbaddrdp_addr2_c8]
  port :arbdp_inst_size_c7 => [:arbctl, :arbdp_inst_size_c7]
  port :arbdp_diag_wr_way_c2 => [:arbctl, :arbdp_diag_wr_way_c2]
  port :arbdp_inst_byte_addr_c7 => [:arbctl, :arbdp_inst_byte_addr_c7]
  port :arbdp_inst_way_c1 => [:arbctl, :arbdp_inst_way_c1]
  port :arbdp_tecc_c1 => [:arbctl, :arbdp_tecc_c1]
  port :fbctl_arbdp_way_px2 => [:arbctl, :fbctl_arbdp_way_px2]
  port :arbdp_inst_mb_c2 => [:arbctl, :arbdp_inst_mb_c2]
  port :arbdp_inst_fb_c1 => [:arbctl, :arbdp_inst_fb_c1]
  port :arbdp_inst_dep_c2 => [:arbctl, :arbdp_inst_dep_c2]
  port :tagctl_hit_l2orfb_c3 => [:arbctl, :tagctl_hit_l2orfb_c3]
  port :tagdp_arbctl_par_err_c3 => [:arbctl, :tagdp_arbctl_par_err_c3]
  port :invalid_evict_c3 => [:arbctl, :invalid_evict_c3]
  port :arbdp_inst_nc_c3 => [:arbctl, :arbdp_inst_nc_c3]
  port :arbdp_cpuid_c3 => [:arbctl, :arbdp_cpuid_c3]
  port :arbdp_cpuid_c4 => [:arbctl, :arbdp_cpuid_c4]
  port :arbdp_cpuid_c5 => [:arbctl, :arbdp_cpuid_c5]
  port :arbdp_cpuid_c6 => [:arbctl, :arbdp_cpuid_c6]
  port :arbdp_l1way_c3 => [:arbctl, :arbdp_l1way_c3]
  port :arbdp_addr11to8_c3 => [:arbctl, :arbdp_addr11to8_c3]
  port :arbdp_new_addr5to4_px2 => [:arbctl, :arbdp_new_addr5to4_px2]
  port :arbdp_addr5to4_c1 => [:arbctl, :arbdp_addr5to4_c1]
  port :arbctl_arbdp_addr5to4_c2 => [:arbctl, :arbdp_addr5to4_c2]
  port :arbdp_addr5to4_c3 => [:arbctl, :arbdp_addr5to4_c3]
  port :arbdp_inst_fb_c3 => [:arbctl, :arbdp_inst_fb_c3]
  port :arbdp_inst_mb_c3 => [:arbctl, :arbdp_inst_mb_c3]
  port :arbdp_inst_tecc_c3 => [:arbctl, :arbdp_inst_tecc_c3]
  port :arbdp_inst_bufidhi_c1 => [:arbctl, :arbdp_inst_bufidhi_c1]
  port :arbdp_inst_bufid1_c1 => [:arbctl, :arbdp_inst_bufid1_c1]
  port :arbdp_inst_mb_c1 => [:arbctl, :arbdp_inst_mb_c1]
  port :arbdp_evict_c1 => [:arbctl, :arbdp_evict_c1]
  port :arbdp_inst_rqtyp_c1 => [:arbctl, :arbdp_inst_rqtyp_c1]
  port :arbdp_inst_rsvd_c1 => [:arbctl, :arbdp_inst_rsvd_c1]
  port :arbdp_inst_nc_c1 => [:arbctl, :arbdp_inst_nc_c1]
  port :arbdp_word_addr_c1 => [:arbctl, :arbdp_word_addr_c1]
  port :arbdp_inst_ctrue_c1 => [:arbctl, :arbdp_inst_ctrue_c1]
  port :arbdp_inst_size_c1 => [:arbctl, :arbdp_inst_size_c1]
  port :arbdp_addr_start_c2 => [:arbctl, :arbdp_addr_start_c2]
  port :arbdp_rdma_inst_c2 => [:arbctl, :arbdp_rdma_inst_c2]
  port :arbdp_inst_bufidlo_c2 => [:arbctl, :arbdp_inst_bufidlo_c2]
  port :arbdp_inst_rqtyp_c2 => [:arbctl, :arbdp_inst_rqtyp_c2]
  port :arbdp_inst_rqtyp_c6 => [:arbctl, :arbdp_inst_rqtyp_c6]
  port :arbaddr_addr22_c2 => [:arbctl, :arbaddr_addr22_c2]
  port :mbist_l2v_vd => [:arbctl, :bist_acc_vd_px1]
  port :mbist_arbctl_l2t_write => [:arbctl, :mbist_arbctl_l2t_write]
  port :l2_bypass_mode_on => [:arbctl, :l2_bypass_mode_on]
  port :rclk => [:arbctl, :rclk]
  port :greset_l_0_buf_j => [:arbctl, :grst_l]
  port :areset_l_0_buf_j => [:arbctl, :arst_l]
  port :arbctl_dbginit_l => [:arbctl, :dbginit_l]
  port :scannet_60 => [:arbctl, :si]
  port :scan_enable_0_buf_j => [:arbctl, :se]
  port :sehold_0_buf_j => [:arbctl, :sehold]

  instance :arbdecdp, SctagArbdecdp
  port [:arbdecdp, :so] => :scannet_60
  port [:arbdecdp, :arbdp_inst_c8] => :arbdecdp_arbdp_inst_c8
  port [:arbdecdp, :arbdp_inst_way_c1] => :arbdecdp_arbdp_inst_way_c1
  port [:arbdecdp, :arbdp_tecc_c1] => :arbdp_tecc_c1
  port [:arbdecdp, :arbdp_poison_c1] => :arbdp_poison_c1
  port [:arbdecdp, :arbdp_inst_mb_entry_c1] => :arbdecdp_arbdp_inst_mb_entry_c1
  port [:arbdecdp, :arbdp_inst_fb_c1] => :arbdp_inst_fb_c1
  port [:arbdecdp, :arbdp_inst_mb_c1] => :arbdp_inst_mb_c1
  port [:arbdecdp, :arbdp_evict_c1] => :arbdp_evict_c1
  port [:arbdecdp, :arbdp_inst_rqtyp_c1] => :arbdecdp_arbdp_inst_rqtyp_c1
  port [:arbdecdp, :arbdp_inst_rsvd_c1] => :arbdp_inst_rsvd_c1
  port [:arbdecdp, :arbdp_inst_nc_c1] => :arbdp_inst_nc_c1
  port [:arbdecdp, :arbdp_inst_size_c1] => :arbdecdp_arbdp_inst_size_c1
  port [:arbdecdp, :arbdp_inst_bufidhi_c1] => :arbdp_inst_bufidhi_c1
  port [:arbdecdp, :arbdp_inst_bufid1_c1] => :arbdp_inst_bufid1_c1
  port [:arbdecdp, :arbdp_inst_ctrue_c1] => :arbdp_inst_ctrue_c1
  port [:arbdecdp, :arbdp_inst_fb_c2] => :arbdp_inst_fb_c2
  port [:arbdecdp, :arbdp_inst_mb_c2] => :arbdp_inst_mb_c2
  port [:arbdecdp, :arbdp_rdma_entry_c3] => :arbdecdp_arbdp_rdma_entry_c3
  port [:arbdecdp, :arbdp_rdma_inst_c1] => :arbdp_rdma_inst_c1
  port [:arbdecdp, :arbdp_rdma_inst_c2] => :arbdp_rdma_inst_c2
  port [:arbdecdp, :arbdp_inst_dep_c2] => :arbdp_inst_dep_c2
  port [:arbdecdp, :arbdp_inst_way_c2] => :arbdecdp_arbdp_inst_way_c2
  port [:arbdecdp, :arbdp_inst_rqtyp_c2] => :arbdecdp_arbdp_inst_rqtyp_c2
  port [:arbdecdp, :arbdp_inst_bufidlo_c2] => :arbdp_inst_bufidlo_c2
  port [:arbdecdp, :arbdp_inst_rqtyp_c6] => :arbdecdp_arbdp_inst_rqtyp_c6
  port [:arbdecdp, :arbdp_inst_way_c3] => :arbdecdp_arbdp_inst_way_c3
  port [:arbdecdp, :arbdp_inst_fb_c3] => :arbdp_inst_fb_c3
  port [:arbdecdp, :arbdp_inst_mb_c3] => :arbdp_inst_mb_c3
  port [:arbdecdp, :arbdp_inst_tecc_c3] => :arbdp_inst_tecc_c3
  port [:arbdecdp, :arbdp_inst_nc_c3] => :arbdp_inst_nc_c3
  port [:arbdecdp, :arbdp_l1way_c3] => :arbdecdp_arbdp_l1way_c3
  port [:arbdecdp, :arbdec_dbgdp_inst_c3] => :arbdecdp_arbdec_dbgdp_inst_c3
  port [:arbdecdp, :arbdp_cpuid_c3] => :arbdecdp_arbdp_cpuid_c3
  port [:arbdecdp, :arbdp_cpuid_c4] => :arbdecdp_arbdp_cpuid_c4
  port [:arbdecdp, :arbdp_cpuid_c5] => :arbdecdp_arbdp_cpuid_c5
  port [:arbdecdp, :arbdp_cpuid_c6] => :arbdecdp_arbdp_cpuid_c6
  port [:arbdecdp, :arbdp_int_bcast_c5] => :arbdp_int_bcast_c5
  port [:arbdecdp, :arbdp_inst_l1way_c7] => :arbdecdp_arbdp_inst_l1way_c7
  port [:arbdecdp, :arbdp_inst_size_c7] => :arbdecdp_arbdp_inst_size_c7
  port [:arbdecdp, :arbdp_inst_tid_c7] => :arbdecdp_arbdp_inst_tid_c7
  port [:arbdecdp, :arbdp_inst_cpuid_c7] => :arbdecdp_arbdp_inst_cpuid_c7
  port [:arbdecdp, :arbdp_inst_nc_c7] => :arbdp_inst_nc_c7
  port [:arbdecdp, :arbdec_ctag_c6] => :arbdecdp_arbdec_ctag_c6
  port [:arbdecdp, :arbdp_async_bit_c8] => :arbdp_async_bit_c8
  port [:arbdecdp, :size_field_c8] => :arbdecdp_size_field_c8
  port :arbdecdp_snpq_arbdp_inst_px2 => [:arbdecdp, :snpq_arbdp_inst_px2]
  port :iq_arbdp_inst_px2 => [:arbdecdp, :iq_arbdp_inst_px2]
  port :arbdecdp_mb_data_read_data => [:arbdecdp, :mb_data_read_data]
  port :mbctl_arbdp_ctrue_px2 => [:arbdecdp, :mbctl_arbdp_ctrue_px2]
  port :mbctl_arb_l2rd_en => [:arbdecdp, :mbctl_arb_l2rd_en]
  port :fbctl_arbdp_entry_px2 => [:arbdecdp, :fbctl_arbdp_entry_px2]
  port :fbctl_arbdp_tecc_px2 => [:arbdecdp, :fbctl_arbdp_tecc_px2]
  port :l2_steering_tid => [:arbdecdp, :l2_steering_tid]
  port :fbctl_arbdp_way_px2 => [:arbdecdp, :fbctl_arbdp_way_px2]
  port :mux1_mbsel_px2 => [:arbdecdp, :mux1_mbsel_px2]
  port :mux2_snpsel_px2 => [:arbdecdp, :mux2_snpsel_px2]
  port :mux3_bufsel_px2 => [:arbdecdp, :mux3_bufsel_px2]
  port :mux4_c1sel_px2 => [:arbdecdp, :mux4_c1sel_px2]
  port :prim_req_c3 => [:arbdecdp, :prim_req_c3]
  port :write_req_c3 => [:arbdecdp, :write_req_c3]
  port :atomic_req_c3 => [:arbdecdp, :atomic_req_c3]
  port :scannet_59 => [:arbdecdp, :si]
  port :scan_enable_0_buf_j => [:arbdecdp, :se]
  port :rclk => [:arbdecdp, :rclk]
  port :arbdp_byte_addr_c6 => [:arbdecdp, :arbdp_byte_addr_c6]

  instance :wbctl, SctagWbctl
  port [:wbctl, :so] => :scannet_72
  port [:wbctl, :wbtag_write_wl_c4] => :wbctl_wbtag_write_wl_c4
  port [:wbctl, :wbtag_write_en_c4] => :wbtag_write_en_c4
  port [:wbctl, :wb_read_wl] => :wbctl_wb_read_wl
  port [:wbctl, :wb_read_en] => :wb_read_en
  port [:wbctl, :sctag_scbuf_wbwr_wl_c6] => :wbctl_sctag_scbuf_wbwr_wl_c6
  port [:wbctl, :sctag_scbuf_wbwr_wen_c6] => :wbctl_sctag_scbuf_wbwr_wen_c6
  port [:wbctl, :sctag_scbuf_wbrd_wl_r0] => :wbctl_sctag_scbuf_wbrd_wl_r0
  port [:wbctl, :sctag_scbuf_wbrd_en_r0] => :sctag_scbuf_wbrd_en_r0
  port [:wbctl, :sctag_scbuf_ev_dword_r0] => :wbctl_sctag_scbuf_ev_dword_r0
  port [:wbctl, :sctag_scbuf_evict_en_r0] => :sctag_scbuf_evict_en_r0
  port [:wbctl, :sctag_dram_wr_req] => :sctag_dram_wr_req
  port [:wbctl, :wbctl_hit_unqual_c2] => :wbctl_hit_unqual_c2
  port [:wbctl, :wbctl_mbctl_dep_rdy_en] => :wbctl_mbctl_dep_rdy_en
  port [:wbctl, :wbctl_mbctl_dep_mbid] => :wbctl_wbctl_mbctl_dep_mbid
  port [:wbctl, :wbctl_arbctl_full_px1] => :wbctl_arbctl_full_px1
  port [:wbctl, :rdmat_read_wl] => :wbctl_rdmat_read_wl
  port [:wbctl, :rdmat_read_en] => :rdmat_read_en
  port [:wbctl, :wbctl_wr_addr_sel] => :wbctl_wr_addr_sel
  port [:wbctl, :wb_or_rdma_wr_req_en] => :wb_or_rdma_wr_req_en
  port [:wbctl, :sctag_scbuf_rdma_rdwl_r0] => :wbctl_sctag_scbuf_rdma_rdwl_r0
  port [:wbctl, :sctag_scbuf_rdma_rden_r0] => :sctag_scbuf_rdma_rden_r0
  port [:wbctl, :reset_rdmat_vld] => :wbctl_reset_rdmat_vld
  port [:wbctl, :set_rdmat_acked] => :wbctl_set_rdmat_acked
  port [:wbctl, :sctag_jbi_wib_dequeue] => :sctag_jbi_wib_dequeue
  port :scannet_71 => [:wbctl, :si]
  port :scan_enable_0_buf_k => [:wbctl, :se]
  port :rclk => [:wbctl, :rclk]
  port :areset_l_0_buf_k => [:wbctl, :arst_l]
  port :greset_l_0_buf_k => [:wbctl, :grst_l]
  port :wbctl_dbginit_l => [:wbctl, :dbginit_l]
  port :mux_drive_disable_0_buf_k => [:wbctl, :rst_tri_en]
  port :dirty_evict_c3 => [:wbctl, :dirty_evict_c3]
  port :arbdp_inst_fb_c2 => [:wbctl, :arbdp_inst_fb_c2]
  port :mbctl_wbctl_mbid_c4 => [:wbctl, :mbctl_wbctl_mbid_c4]
  port :mbctl_hit_c4 => [:wbctl, :mbctl_hit_c4]
  port :mbctl_fbctl_dram_pick => [:wbctl, :mbctl_fbctl_dram_pick]
  port :csr_wbctl_l2off => [:wbctl, :l2_bypass_mode_on]
  port :wbctl_wb_cam_match_c2 => [:wbctl, :wb_cam_match_c2]
  port :c1_addr_eq_wb_c4 => [:wbctl, :c1_addr_eq_wb_c4]
  port :arbctl_wbctl_hit_off_c1 => [:wbctl, :arbctl_wbctl_hit_off_c1]
  port :arbctl_wbctl_inst_vld_c2 => [:wbctl, :arbctl_wbctl_inst_vld_c2]
  port :dram_sctag_wr_ack => [:wbctl, :dram_sctag_wr_ack]
  port :rdmat_pick_vec => [:wbctl, :rdmat_pick_vec]
  port :or_rdmat_valid => [:wbctl, :or_rdmat_valid]

  instance :wbtag, BwRCm16x40b
  port [:wbtag, :dout] => :wbtag_dout
  port [:wbtag, :match] => :wbtag_match
  port [:wbtag, :so] => :scannet_75
  port :wbtag_adr_w => [:wbtag, :adr_w]
  port :wb_write_addr => [:wbtag, :din]
  port :wbtag_write_en_c4 => [:wbtag, :write_en]
  port :mem_write_disable_0_buf_k => [:wbtag, :rst_tri_en]
  port :wbtag_adr_r => [:wbtag, :adr_r]
  port :wb_read_en => [:wbtag, :read_en]
  port :arbctl_inst_vld_c1 => [:wbtag, :lookup_en]
  port :lkup_addr_c1 => [:wbtag, :key]
  port :rclk => [:wbtag, :rclk]
  port :sehold_0_buf_k => [:wbtag, :sehold]
  port :scan_enable_0_buf_k => [:wbtag, :se]
  port :scannet_74 => [:wbtag, :si]
  port :areset_l_0_buf_k => [:wbtag, :rst_l]

  instance :iqdp, SctagIqdp
  port [:iqdp, :so] => :scannet_66
  port [:iqdp, :iq_arbdp_data_px2] => :iqdp_iq_arbdp_data_px2
  port [:iqdp, :iq_arbdp_addr_px2] => :iqdp_iq_arbdp_addr_px2
  port [:iqdp, :iq_arbdp_inst_px2] => :iqdp_iq_arbdp_inst_px2
  port [:iqdp, :iq_arbctl_atm_px2] => :iq_arbctl_atm_px2
  port [:iqdp, :iq_arbctl_csr_px2] => :iq_arbctl_csr_px2
  port [:iqdp, :iq_arbctl_st_px2] => :iq_arbctl_st_px2
  port [:iqdp, :iq_arbctl_vbit_px2] => :iq_arbctl_vbit_px2
  port [:iqdp, :iqdp_iqarray_data_in] => :iqdp_iqdp_iqarray_data_in
  port :rclk => [:iqdp, :rclk]
  port :scan_enable_0_buf_i => [:iqdp, :se]
  port :scannet_65 => [:iqdp, :si]
  port :pcx_sctag_data_px2 => [:iqdp, :pcx_sctag_data_px2]
  port :pcx_sctag_atm_px2_p => [:iqdp, :pcx_sctag_atm_px2_p]
  port :iqdp_iq_array_rd_data_c1 => [:iqdp, :iq_array_rd_data_c1]
  port :iqctl_sel_pcx => [:iqdp, :iqctl_sel_pcx]
  port :iqctl_sel_c1 => [:iqdp, :iqctl_sel_c1]
  port :iqctl_hold_rd => [:iqdp, :iqctl_hold_rd]
  port :sel_c1reg_over_iqarray => [:iqdp, :sel_c1reg_over_iqarray]

  instance :iqctl, SctagIqctl
  port [:iqctl, :so] => :scannet_65
  port [:iqctl, :iq_array_wr_en] => :iq_array_wr_en
  port [:iqctl, :iq_array_wr_wl] => :iqctl_iq_array_wr_wl
  port [:iqctl, :iq_array_rd_en] => :iq_array_rd_en
  port [:iqctl, :iq_array_rd_wl] => :iqctl_iq_array_rd_wl
  port [:iqctl, :sctag_pcx_stall_pq] => :sctag_pcx_stall_pq
  port [:iqctl, :iq_arbctl_vld_px2] => :iq_arbctl_vld_px2
  port [:iqctl, :pcx_sctag_atm_px2_p] => :pcx_sctag_atm_px2_p
  port [:iqctl, :iqctl_sel_pcx] => :iqctl_sel_pcx
  port [:iqctl, :iqctl_sel_c1] => :iqctl_sel_c1
  port [:iqctl, :iqctl_hold_rd] => :iqctl_hold_rd
  port [:iqctl, :sel_c1reg_over_iqarray] => :sel_c1reg_over_iqarray
  port :rclk => [:iqctl, :rclk]
  port :areset_l_0_buf_i => [:iqctl, :arst_l]
  port :greset_l_0_buf_i => [:iqctl, :grst_l]
  port :scan_enable_0_buf_i => [:iqctl, :se]
  port :scannet_64 => [:iqctl, :si]
  port :pcx_sctag_data_rdy_px1 => [:iqctl, :pcx_sctag_data_rdy_px1]
  port :pcx_sctag_atm_px1 => [:iqctl, :pcx_sctag_atm_px1]
  port :sehold_0_buf_i => [:iqctl, :sehold]
  port :arbctl_iqsel_px2 => [:iqctl, :arbctl_iqsel_px2]

  instance :iqarray, BwRRf16x160
  port [:iqarray, :dout] => :iqarray_dout
  port [:iqarray, :so_w] => :scannet_64
  port [:iqarray, :so_r] => :scannet_63
  port :iqarray_din => [:iqarray, :din]
  port :iq_array_rd_wl => [:iqarray, :rd_adr]
  port :iq_array_wr_wl => [:iqarray, :wr_adr]
  port :iq_array_rd_en => [:iqarray, :read_en]
  port :iq_array_wr_en => [:iqarray, :wr_en]
  port :mem_write_disable_0_buf_i => [:iqarray, :rst_tri_en]
  port :iqarray_word_wen => [:iqarray, :word_wen]
  port :iqarray_byte_wen => [:iqarray, :byte_wen]
  port :rclk => [:iqarray, :rd_clk]
  port :rclk => [:iqarray, :wr_clk]
  port :scan_enable_0_buf_i => [:iqarray, :se]
  port :scannet_62 => [:iqarray, :si_r]
  port :scannet_63 => [:iqarray, :si_w]
  port :areset_l_0_buf_i => [:iqarray, :reset_l]
  port :sehold_0_buf_i => [:iqarray, :sehold]

  instance :oqctl, SctagOqctl
  port [:oqctl, :so] => :scannet_52
  port [:oqctl, :sctag_cpx_req_cq] => :oqctl_sctag_cpx_req_cq
  port [:oqctl, :sctag_cpx_atom_cq] => :sctag_cpx_atom_cq
  port [:oqctl, :oqctl_diag_acc_c8] => :oqctl_diag_acc_c8
  port [:oqctl, :oqctl_rqtyp_rtn_c7] => :oqctl_oqctl_rqtyp_rtn_c7
  port [:oqctl, :oqctl_cerr_ack_c7] => :oqctl_cerr_ack_c7
  port [:oqctl, :oqctl_uerr_ack_c7] => :oqctl_uerr_ack_c7
  port [:oqctl, :str_ld_hit_c7] => :str_ld_hit_c7
  port [:oqctl, :fwd_req_ret_c7] => :fwd_req_ret_c7
  port [:oqctl, :atm_inst_ack_c7] => :atm_inst_ack_c7
  port [:oqctl, :strst_ack_c7] => :strst_ack_c7
  port [:oqctl, :oqctl_int_ack_c7] => :oqctl_int_ack_c7
  port [:oqctl, :oqctl_imiss_hit_c8] => :oqctl_imiss_hit_c8
  port [:oqctl, :oqctl_pf_ack_c7] => :oqctl_pf_ack_c7
  port [:oqctl, :oqctl_rmo_st_c7] => :oqctl_rmo_st_c7
  port [:oqctl, :oqctl_l2_miss_c7] => :oqctl_l2_miss_c7
  port [:oqctl, :mux1_sel_data_c7] => :oqctl_mux1_sel_data_c7
  port [:oqctl, :mux_csr_sel_c7] => :mux_csr_sel_c7
  port [:oqctl, :sel_inval_c7] => :sel_inval_c7
  port [:oqctl, :out_mux1_sel_c7] => :oqctl_out_mux1_sel_c7
  port [:oqctl, :out_mux2_sel_c7] => :oqctl_out_mux2_sel_c7
  port [:oqctl, :sel_array_out_l] => :sel_array_out_l
  port [:oqctl, :sel_mux1_c6] => :oqctl_sel_mux1_c6
  port [:oqctl, :sel_mux2_c6] => :oqctl_sel_mux2_c6
  port [:oqctl, :sel_mux3_c6] => :sel_mux3_c6
  port [:oqctl, :mux_vec_sel_c6] => :oqctl_mux_vec_sel_c6
  port [:oqctl, :oqarray_wr_en] => :oqarray_wr_en
  port [:oqctl, :oqarray_rd_en] => :oqarray_rd_en
  port [:oqctl, :oqarray_wr_ptr] => :oqctl_oqarray_wr_ptr
  port [:oqctl, :oqarray_rd_ptr] => :oqctl_oqarray_rd_ptr
  port [:oqctl, :oqctl_arbctl_full_px2] => :oqctl_arbctl_full_px2
  port [:oqctl, :oqctl_st_complete_c7] => :oqctl_st_complete_c7
  port :arbdp_cpuid_c5 => [:oqctl, :arbdp_cpuid_c5]
  port :arbdp_int_bcast_c5 => [:oqctl, :arbdp_int_bcast_c5]
  port :decdp_strld_inst_c6 => [:oqctl, :decdp_strld_inst_c6]
  port :decdp_atm_inst_c6 => [:oqctl, :decdp_atm_inst_c6]
  port :decdp_pf_inst_c5 => [:oqctl, :decdp_pf_inst_c5]
  port :arbctl_evict_c5 => [:oqctl, :arbctl_evict_c5]
  port :dirdp_req_vec_c6 => [:oqctl, :dirdp_req_vec_c6]
  port :tagctl_imiss_hit_c5 => [:oqctl, :tagctl_imiss_hit_c5]
  port :tagctl_ld_hit_c5 => [:oqctl, :tagctl_ld_hit_c5]
  port :tagctl_nonmem_comp_c6_rep1 => [:oqctl, :tagctl_nonmem_comp_c6]
  port :tagctl_st_ack_c5 => [:oqctl, :tagctl_st_ack_c5]
  port :tagctl_strst_ack_c5 => [:oqctl, :tagctl_strst_ack_c5]
  port :tagctl_uerr_ack_c5 => [:oqctl, :tagctl_uerr_ack_c5]
  port :tagctl_cerr_ack_c5 => [:oqctl, :tagctl_cerr_ack_c5]
  port :tagctl_int_ack_c5 => [:oqctl, :tagctl_int_ack_c5]
  port :tagctl_st_req_c5 => [:oqctl, :tagctl_st_req_c5]
  port :tagctl_fwd_req_ret_c5 => [:oqctl, :tagctl_fwd_req_ret_c5]
  port :sel_rdma_inval_vec_c5 => [:oqctl, :sel_rdma_inval_vec_c5]
  port :tagctl_rdma_wr_comp_c4_rep1 => [:oqctl, :tagctl_rdma_wr_comp_c4]
  port :tagctl_store_inst_c5 => [:oqctl, :tagctl_store_inst_c5]
  port :tagctl_fwd_req_ld_c6 => [:oqctl, :tagctl_fwd_req_ld_c6]
  port :tagctl_rmo_st_ack_c5 => [:oqctl, :tagctl_rmo_st_ack_c5]
  port :tagctl_inst_mb_c5 => [:oqctl, :tagctl_inst_mb_c5]
  port :tagctl_hit_c5 => [:oqctl, :tagctl_hit_c5]
  port :arbctl_inst_l2data_vld_c6 => [:oqctl, :arbctl_inst_l2data_vld_c6]
  port :arbctl_inst_l2tag_vld_c6 => [:oqctl, :arbctl_inst_l2tag_vld_c6]
  port :arbctl_inst_l2vuad_vld_c6 => [:oqctl, :arbctl_inst_l2vuad_vld_c6]
  port :arbctl_csr_rd_en_c7 => [:oqctl, :arbctl_csr_rd_en_c7]
  port :dc_lkup_row_dec_c4 => [:oqctl, :lkup_bank_ena_dcd_c4]
  port :ic_lkup_row_dec_c4 => [:oqctl, :lkup_bank_ena_icd_c4]
  port :mux_drive_disable_0_buf_g => [:oqctl, :rst_tri_en]
  port :sehold_0_buf_g => [:oqctl, :sehold]
  port :cpx_sctag_grant_cx => [:oqctl, :cpx_sctag_grant_cx]
  port :areset_l_0_buf_g => [:oqctl, :arst_l]
  port :greset_l_0_buf_g => [:oqctl, :grst_l]
  port :scannet_51 => [:oqctl, :si]
  port :scan_enable_0_buf_g => [:oqctl, :se]
  port :rclk => [:oqctl, :rclk]

  instance :oqarray, BwRRf16x160
  port [:oqarray, :dout] => :oqarray_dout
  port [:oqarray, :so_w] => :scannet_50
  port [:oqarray, :so_r] => :scannet_49
  port :oqarray_din => [:oqarray, :din]
  port :oqarray_rd_ptr => [:oqarray, :rd_adr]
  port :oqarray_wr_ptr => [:oqarray, :wr_adr]
  port :oqarray_rd_en => [:oqarray, :read_en]
  port :oqarray_wr_en => [:oqarray, :wr_en]
  port :mem_write_disable_0_buf_g => [:oqarray, :rst_tri_en]
  port :oqarray_word_wen => [:oqarray, :word_wen]
  port :oqarray_byte_wen => [:oqarray, :byte_wen]
  port :rclk => [:oqarray, :rd_clk]
  port :rclk => [:oqarray, :wr_clk]
  port :scan_enable_0_buf_g => [:oqarray, :se]
  port :scannet_48 => [:oqarray, :si_r]
  port :scannet_49 => [:oqarray, :si_w]
  port :areset_l_0_buf_g => [:oqarray, :reset_l]
  port :sehold_0_buf_g => [:oqarray, :sehold]

  instance :oqdp, SctagOqdp
  port [:oqdp, :so] => :scannet_51
  port [:oqdp, :oq_array_data_in] => :oqdp_oq_array_data_in
  port [:oqdp, :sctag_cpx_data_ca] => :oqdp_sctag_cpx_data_ca
  port [:oqdp, :oqdp_tid_c8] => :oqdp_oqdp_tid_c8
  port :arbdp_inst_l1way_c7 => [:oqdp, :arbdp_inst_l1way_c7]
  port :oqdp_arbdp_inst_size_c7 => [:oqdp, :arbdp_inst_size_c7]
  port :arbdp_inst_tid_c7 => [:oqdp, :arbdp_inst_tid_c7]
  port :arbdp_inst_nc_c7 => [:oqdp, :arbdp_inst_nc_c7]
  port :arbdp_inst_cpuid_c7 => [:oqdp, :arbdp_inst_cpuid_c7]
  port :oqctl_rqtyp_rtn_c7 => [:oqdp, :oqctl_rqtyp_rtn_c7]
  port :dirdp_way_info_c7 => [:oqdp, :dirdp_way_info_c7]
  port :strst_ack_c7 => [:oqdp, :strst_ack_c7]
  port :arbdp_oqdp_int_ret_c7 => [:oqdp, :arbdp_oqdp_int_ret_c7]
  port :mux_drive_disable_0_buf_g => [:oqdp, :rst_tri_en]
  port :fwd_req_ret_c7 => [:oqdp, :fwd_req_ret_c7]
  port :oqctl_int_ack_c7 => [:oqdp, :oqctl_int_ack_c7]
  port :arbdp_oqdp_l1_index_c7 => [:oqdp, :arbdp_oqdp_l1_index_c7]
  port :oqctl_imiss_hit_c8 => [:oqdp, :oqctl_imiss_hit_c8]
  port :retdp_data_c8 => [:oqdp, :retdp_data_c8]
  port :retdp_err_c8 => [:oqdp, :retdp_err_c8]
  port :dirdp_inval_pckt_c7 => [:oqdp, :dirdp_inval_pckt_c7]
  port :retdp_diag_data_c7 => [:oqdp, :retdp_diag_data_c7]
  port :tagdp_diag_data_c7 => [:oqdp, :tagdp_diag_data_c7]
  port :oqdp_vuad_dp_diag_data_c7 => [:oqdp, :vuad_dp_diag_data_c7]
  port :oqdp_oq_array_data_out => [:oqdp, :oq_array_data_out]
  port :oqctl_pf_ack_c7 => [:oqdp, :oqctl_pf_ack_c7]
  port :oqctl_rmo_st_c7 => [:oqdp, :oqctl_rmo_st_c7]
  port :atm_inst_ack_c7 => [:oqdp, :atm_inst_ack_c7]
  port :str_ld_hit_c7 => [:oqdp, :str_ld_hit_c7]
  port :oqctl_diag_acc_c8 => [:oqdp, :oqctl_diag_acc_c8]
  port :oqctl_cerr_ack_c7 => [:oqdp, :oqctl_cerr_ack_c7]
  port :oqctl_uerr_ack_c7 => [:oqdp, :oqctl_uerr_ack_c7]
  port :mux1_sel_data_c7 => [:oqdp, :mux1_sel_data_c7]
  port :sel_array_out_l => [:oqdp, :sel_array_out_l]
  port :mux_csr_sel_c7 => [:oqdp, :mux_csr_sel_c7]
  port :sel_inval_c7 => [:oqdp, :sel_inval_c7]
  port :out_mux1_sel_c7 => [:oqdp, :out_mux1_sel_c7]
  port :out_mux2_sel_c7 => [:oqdp, :out_mux2_sel_c7]
  port :arbdp_line_addr_c7 => [:oqdp, :arbdp_line_addr_c7]
  port :dc_inval_vld_c7 => [:oqdp, :dc_inval_vld_c7]
  port :ic_inval_vld_c7 => [:oqdp, :ic_inval_vld_c7]
  port :csr_rd_data_c8 => [:oqdp, :csr_rd_data_c8]
  port :oqctl_l2_miss_c7 => [:oqdp, :oqctl_l2_miss_c7]
  port :rclk => [:oqdp, :rclk]
  port :scannet_50 => [:oqdp, :si]
  port :scan_enable_0_buf_g => [:oqdp, :se]

  instance :dirvec_dp, SctagDirvecDp
  port [:dirvec_dp, :dirdp_req_vec_c6] => :dirvec_dp_dirdp_req_vec_c6
  port [:dirvec_dp, :dirdp_way_info_c7] => :dirvec_dp_dirdp_way_info_c7
  port [:dirvec_dp, :dirdp_inval_pckt_c7] => :dirvec_dp_dirdp_inval_pckt_c7
  port [:dirvec_dp, :so] => :scannet_56
  port :scan_enable_0_buf_h => [:dirvec_dp, :se]
  port :scannet_55 => [:dirvec_dp, :si]
  port :ic_cam_hit => [:dirvec_dp, :ic_cam_hit]
  port :dc_cam_hit => [:dirvec_dp, :dc_cam_hit]
  port :tagdp_lkup_addr11_c5 => [:dirvec_dp, :tagdp_lkup_addr11_c5]
  port :sel_mux1_c6 => [:dirvec_dp, :sel_mux1_c6]
  port :sel_mux2_c6 => [:dirvec_dp, :sel_mux2_c6]
  port :sel_mux3_c6 => [:dirvec_dp, :sel_mux3_c6]
  port :mux_vec_sel_c6 => [:dirvec_dp, :mux_vec_sel_c6]
  port :rclk => [:dirvec_dp, :rclk]

  instance :decc_ctl, SctagDeccCtl
  port [:decc_ctl, :decc_bscd_corr_err_c8] => :decc_bscd_corr_err_c8
  port [:decc_ctl, :decc_bscd_uncorr_err_c8] => :decc_bscd_uncorr_err_c8
  port [:decc_ctl, :decc_spcd_corr_err_c8] => :decc_spcd_corr_err_c8
  port [:decc_ctl, :decc_spcd_uncorr_err_c8] => :decc_spcd_uncorr_err_c8
  port [:decc_ctl, :decc_scrd_corr_err_c8] => :decc_scrd_corr_err_c8
  port [:decc_ctl, :decc_scrd_uncorr_err_c8] => :decc_scrd_uncorr_err_c8
  port [:decc_ctl, :decc_spcfb_corr_err_c8] => :decc_spcfb_corr_err_c8
  port [:decc_ctl, :decc_spcfb_uncorr_err_c8] => :decc_spcfb_uncorr_err_c8
  port [:decc_ctl, :decc_uncorr_err_c8] => :decc_uncorr_err_c8
  port [:decc_ctl, :sel_higher_word_c7] => :sel_higher_word_c7
  port [:decc_ctl, :sel_higher_dword_c7] => :sel_higher_dword_c7
  port [:decc_ctl, :dword_sel_c7] => :dword_sel_c7
  port [:decc_ctl, :retdp_err_c8] => :decc_ctl_retdp_err_c8
  port [:decc_ctl, :so] => :scannet_53
  port :tagctl_decc_addr3_c7 => [:decc_ctl, :tagctl_decc_addr3_c7]
  port :arbctl_inst_l2data_vld_c6 => [:decc_ctl, :arbctl_inst_l2data_vld_c6]
  port :decc_data_ecc_active_c3 => [:decc_ctl, :data_ecc_active_c3]
  port :mbist_l2d_en => [:decc_ctl, :bist_data_enable_c1]
  port :decc_ctl_bist_data_waddr_c1 => [:decc_ctl, :bist_data_waddr_c1]
  port :arbdp_addr22_c7 => [:decc_ctl, :arbdp_addr22_c7]
  port :arbdp_waddr_c6 => [:decc_ctl, :arbdp_waddr_c6]
  port :error_ceen => [:decc_ctl, :error_ceen]
  port :error_nceen => [:decc_ctl, :error_nceen]
  port :tagctl_spc_rd_vld_c7 => [:decc_ctl, :tagctl_spc_rd_vld_c7]
  port :tagctl_bsc_rd_vld_c7 => [:decc_ctl, :tagctl_bsc_rd_vld_c7]
  port :tagctl_scrub_rd_vld_c7 => [:decc_ctl, :tagctl_scrub_rd_vld_c7]
  port :fbctl_spc_corr_err_c7 => [:decc_ctl, :fbctl_spc_corr_err_c7]
  port :fbctl_spc_uncorr_err_c7 => [:decc_ctl, :fbctl_spc_uncorr_err_c7]
  port :fbctl_spc_rd_vld_c7 => [:decc_ctl, :fbctl_spc_rd_vld_c7]
  port :rclk => [:decc_ctl, :rclk]
  port :scannet_52 => [:decc_ctl, :si]
  port :scan_enable_0_buf_g => [:decc_ctl, :se]
  port :check0_c7 => [:decc_ctl, :check0_c7]
  port :check1_c7 => [:decc_ctl, :check1_c7]
  port :check2_c7 => [:decc_ctl, :check2_c7]
  port :check3_c7 => [:decc_ctl, :check3_c7]
  port :parity0_c7 => [:decc_ctl, :parity0_c7]
  port :parity1_c7 => [:decc_ctl, :parity1_c7]
  port :parity2_c7 => [:decc_ctl, :parity2_c7]
  port :parity3_c7 => [:decc_ctl, :parity3_c7]

  instance :deccdp, SctagDeccdp
  port [:deccdp, :retdp_data_c8] => :deccdp_retdp_data_c8
  port [:deccdp, :deccdp_arbdp_data_c8] => :deccdp_deccdp_arbdp_data_c8
  port [:deccdp, :retdp_diag_data_c7] => :deccdp_retdp_diag_data_c7
  port [:deccdp, :lda_syndrome_c9] => :deccdp_lda_syndrome_c9
  port [:deccdp, :check0_c7] => :deccdp_check0_c7
  port [:deccdp, :check1_c7] => :deccdp_check1_c7
  port [:deccdp, :check2_c7] => :deccdp_check2_c7
  port [:deccdp, :check3_c7] => :deccdp_check3_c7
  port [:deccdp, :parity0_c7] => :parity0_c7
  port [:deccdp, :parity1_c7] => :parity1_c7
  port [:deccdp, :parity2_c7] => :parity2_c7
  port [:deccdp, :parity3_c7] => :parity3_c7
  port [:deccdp, :so] => :scannet_54
  port :sel_higher_word_c7 => [:deccdp, :sel_higher_word_c7]
  port :sel_higher_dword_c7 => [:deccdp, :sel_higher_dword_c7]
  port :dword_sel_c7 => [:deccdp, :dword_sel_c7]
  port :retdp_data_c7 => [:deccdp, :retdp_data_c7]
  port :retdp_ecc_c7 => [:deccdp, :retdp_ecc_c7]
  port :rclk => [:deccdp, :rclk]
  port :scannet_53 => [:deccdp, :si]
  port :scan_enable_0_buf_g => [:deccdp, :se]

  instance :csr, SctagCsr
  port [:csr, :so] => :scannet_83
  port [:csr, :csr_fbctl_scrub_ready] => :csr_fbctl_scrub_ready
  port [:csr, :l2_bypass_mode_on] => :l2_bypass_mode_on
  port [:csr, :csr_fbctl_l2off] => :csr_fbctl_l2off
  port [:csr, :csr_tagctl_l2off] => :csr_tagctl_l2off
  port [:csr, :csr_wbctl_l2off] => :csr_wbctl_l2off
  port [:csr, :csr_mbctl_l2off] => :csr_mbctl_l2off
  port [:csr, :csr_vuad_l2off] => :csr_vuad_l2off
  port [:csr, :l2_dir_map_on] => :l2_dir_map_on
  port [:csr, :l2_dbg_en] => :l2_dbg_en
  port [:csr, :l2_steering_tid] => :csr_l2_steering_tid
  port [:csr, :error_nceen] => :error_nceen
  port [:csr, :error_ceen] => :error_ceen
  port [:csr, :csr_wr_dirpinj_en] => :csr_wr_dirpinj_en
  port [:csr, :oneshot_dir_clear_c3] => :oneshot_dir_clear_c3
  port [:csr, :csr_rd_data_c8] => :csr_csr_rd_data_c8
  port [:csr, :error_status_veu] => :error_status_veu
  port [:csr, :error_status_vec] => :error_status_vec
  port [:csr, :sctag_clk_tr] => :sctag_clk_tr
  port :csr_inst_wr_data_c8 => [:csr, :csr_inst_wr_data_c8]
  port :csr_csr_bist_read_data => [:csr, :csr_bist_read_data]
  port :areset_l_0_buf_h => [:csr, :arst_l]
  port :greset_l_0_buf_h => [:csr, :grst_l]
  port :scannet_82 => [:csr, :si]
  port :scan_enable_0_buf_h => [:csr, :se]
  port :csr_dbginit_l => [:csr, :dbginit_l]
  port :rclk => [:csr, :rclk]
  port :csr_erren_wr_en_c8 => [:csr, :csr_erren_wr_en_c8]
  port :csr_ctl_wr_en_c8 => [:csr, :csr_ctl_wr_en_c8]
  port :csr_errstate_wr_en_c8 => [:csr, :csr_errstate_wr_en_c8]
  port :csr_errinj_wr_en_c8 => [:csr, :csr_errinj_wr_en_c8]
  port :csr_rd_mux1_sel_c7 => [:csr, :csr_rd_mux1_sel_c7]
  port :csr_rd_mux2_sel_c7 => [:csr, :csr_rd_mux2_sel_c7]
  port :csr_rd_mux3_sel_c7 => [:csr, :csr_rd_mux3_sel_c7]
  port :arbdp_csr_addr_c9 => [:csr, :arbdp_csr_addr_c9]
  port :evict_addr => [:csr, :evict_addr]
  port :rdmard_addr_c12 => [:csr, :rdmard_addr_c12]
  port :dir_addr_c9 => [:csr, :dir_addr_c9]
  port :scrub_addr_way => [:csr, :scrub_addr_way]
  port :data_ecc_idx => [:csr, :data_ecc_idx]
  port :err_state_in_rw => [:csr, :err_state_in_rw]
  port :err_state_in_mec => [:csr, :err_state_in_mec]
  port :err_state_in_meu => [:csr, :err_state_in_meu]
  port :err_state_in => [:csr, :err_state_in]
  port :mux1_synd_sel => [:csr, :mux1_synd_sel]
  port :mux2_synd_sel => [:csr, :mux2_synd_sel]
  port :csr_synd_wr_en => [:csr, :csr_synd_wr_en]
  port :vuad_syndrome_c9 => [:csr, :vuad_syndrome_c9]
  port :lda_syndrome_c9 => [:csr, :lda_syndrome_c9]
  port :wr_enable_tid_c9 => [:csr, :wr_enable_tid_c9]
  port :csr_tid_wr_en => [:csr, :csr_tid_wr_en]
  port :csr_async_wr_en => [:csr, :csr_async_wr_en]
  port :set_async_c9 => [:csr, :set_async_c9]
  port :error_rw_en => [:csr, :error_rw_en]
  port :diag_wr_en => [:csr, :diag_wr_en]
  port :mux1_addr_sel => [:csr, :mux1_addr_sel]
  port :mux2_addr_sel => [:csr, :mux2_addr_sel]
  port :csr_addr_wr_en => [:csr, :csr_addr_wr_en]
  port :arbctl_dir_wr_en_c4 => [:csr, :arbctl_dir_wr_en_c4]
  port :oqdp_tid_c8 => [:csr, :oqdp_tid_c8]

  instance :csr_ctl, SctagCsrCtl
  port [:csr_ctl, :fbctl_decc_scrd_corr_err_c8] => :fbctl_decc_scrd_corr_err_c8
  port [:csr_ctl, :fbctl_decc_scrd_uncorr_err_c8] => :fbctl_decc_scrd_uncorr_err_c8
  port [:csr_ctl, :mbctl_decc_spcfb_corr_err_c8] => :mbctl_decc_spcfb_corr_err_c8
  port [:csr_ctl, :mbctl_decc_spcd_corr_err_c8] => :mbctl_decc_spcd_corr_err_c8
  port [:csr_ctl, :fbctl_decc_bscd_corr_err_c8] => :fbctl_decc_bscd_corr_err_c8
  port [:csr_ctl, :fbctl_decc_bscd_uncorr_err_c8] => :fbctl_decc_bscd_uncorr_err_c8
  port [:csr_ctl, :arbctl_data_ecc_active_c3] => :arbctl_data_ecc_active_c3
  port [:csr_ctl, :decc_data_ecc_active_c3] => :decc_data_ecc_active_c3
  port [:csr_ctl, :tagdp_l2_dir_map_on] => :tagdp_l2_dir_map_on
  port [:csr_ctl, :mbctl_l2_dir_map_on] => :mbctl_l2_dir_map_on
  port [:csr_ctl, :fbctl_l2_dir_map_on] => :fbctl_l2_dir_map_on
  port [:csr_ctl, :arbctl_dbginit_l] => :arbctl_dbginit_l
  port [:csr_ctl, :mbctl_dbginit_l] => :mbctl_dbginit_l
  port [:csr_ctl, :fbctl_dbginit_l] => :fbctl_dbginit_l
  port [:csr_ctl, :tagctl_dbginit_l] => :tagctl_dbginit_l
  port [:csr_ctl, :tagdp_ctl_dbginit_l] => :tagdp_ctl_dbginit_l
  port [:csr_ctl, :csr_dbginit_l] => :csr_dbginit_l
  port [:csr_ctl, :wbctl_dbginit_l] => :wbctl_dbginit_l
  port [:csr_ctl, :so] => :scannet_81
  port [:csr_ctl, :csr_ctl_wr_en_c8] => :csr_ctl_wr_en_c8
  port [:csr_ctl, :csr_erren_wr_en_c8] => :csr_erren_wr_en_c8
  port [:csr_ctl, :csr_errstate_wr_en_c8] => :csr_errstate_wr_en_c8
  port [:csr_ctl, :csr_errinj_wr_en_c8] => :csr_errinj_wr_en_c8
  port [:csr_ctl, :err_state_in_rw] => :err_state_in_rw
  port [:csr_ctl, :err_state_in_mec] => :err_state_in_mec
  port [:csr_ctl, :err_state_in_meu] => :err_state_in_meu
  port [:csr_ctl, :err_state_in] => :csr_ctl_err_state_in
  port [:csr_ctl, :csr_synd_wr_en] => :csr_synd_wr_en
  port [:csr_ctl, :mux1_synd_sel] => :csr_ctl_mux1_synd_sel
  port [:csr_ctl, :mux2_synd_sel] => :csr_ctl_mux2_synd_sel
  port [:csr_ctl, :wr_enable_tid_c9] => :wr_enable_tid_c9
  port [:csr_ctl, :csr_tid_wr_en] => :csr_tid_wr_en
  port [:csr_ctl, :csr_async_wr_en] => :csr_async_wr_en
  port [:csr_ctl, :set_async_c9] => :set_async_c9
  port [:csr_ctl, :error_rw_en] => :error_rw_en
  port [:csr_ctl, :diag_wr_en] => :diag_wr_en
  port [:csr_ctl, :mux1_addr_sel] => :csr_ctl_mux1_addr_sel
  port [:csr_ctl, :mux2_addr_sel] => :csr_ctl_mux2_addr_sel
  port [:csr_ctl, :csr_addr_wr_en] => :csr_addr_wr_en
  port [:csr_ctl, :csr_rd_mux1_sel_c7] => :csr_ctl_csr_rd_mux1_sel_c7
  port [:csr_ctl, :csr_rd_mux2_sel_c7] => :csr_rd_mux2_sel_c7
  port [:csr_ctl, :csr_rd_mux3_sel_c7] => :csr_ctl_csr_rd_mux3_sel_c7
  port [:csr_ctl, :sctag_por_req] => :sctag_por_req
  port [:csr_ctl, :csr_bist_wr_en_c8] => :csr_bist_wr_en_c8
  port :arbctl_csr_wr_en_c7 => [:csr_ctl, :arbctl_csr_wr_en_c7]
  port :arbdp_word_addr_c6 => [:csr_ctl, :arbdp_word_addr_c6]
  port :rclk => [:csr_ctl, :rclk]
  port :scannet_80 => [:csr_ctl, :si]
  port :scan_enable_0_buf_l => [:csr_ctl, :se]
  port :mux_drive_disable_0_buf_l => [:csr_ctl, :rst_tri_en]
  port :vuad_error_c8 => [:csr_ctl, :vuad_error_c8]
  port :dir_error_c8 => [:csr_ctl, :dir_error_c8]
  port :decc_spcd_corr_err_c8 => [:csr_ctl, :decc_spcd_corr_err_c8]
  port :decc_spcd_uncorr_err_c8 => [:csr_ctl, :decc_spcd_uncorr_err_c8]
  port :decc_scrd_corr_err_c8 => [:csr_ctl, :decc_scrd_corr_err_c8]
  port :decc_scrd_uncorr_err_c8 => [:csr_ctl, :decc_scrd_uncorr_err_c8]
  port :decc_spcfb_corr_err_c8 => [:csr_ctl, :decc_spcfb_corr_err_c8]
  port :decc_spcfb_uncorr_err_c8 => [:csr_ctl, :decc_spcfb_uncorr_err_c8]
  port :decc_bscd_corr_err_c8 => [:csr_ctl, :decc_bscd_corr_err_c8]
  port :decc_bscd_uncorr_err_c8 => [:csr_ctl, :decc_bscd_uncorr_err_c8]
  port :tag_error_c8 => [:csr_ctl, :tag_error_c8]
  port :data_ecc_active_c3 => [:csr_ctl, :data_ecc_active_c3]
  port :l2_dir_map_on => [:csr_ctl, :l2_dir_map_on]
  port :dbginit_l => [:csr_ctl, :dbginit_l]
  port :dram_scb_secc_err_d1 => [:csr_ctl, :dram_scb_secc_err_d1]
  port :dram_scb_mecc_err_d1 => [:csr_ctl, :dram_scb_mecc_err_d1]
  port :fbctl_uncorr_err_c8 => [:csr_ctl, :fbctl_uncorr_err_c8]
  port :fbctl_corr_err_c8 => [:csr_ctl, :fbctl_corr_err_c8]
  port :fbctl_bsc_corr_err_c12 => [:csr_ctl, :fbctl_bsc_corr_err_c12]
  port :fbctl_ld64_fb_hit_c12 => [:csr_ctl, :fbctl_ld64_fb_hit_c12]
  port :ev_uerr_r6 => [:csr_ctl, :ev_uerr_r6]
  port :ev_cerr_r6 => [:csr_ctl, :ev_cerr_r6]
  port :rdmard_uerr_c12 => [:csr_ctl, :rdmard_uerr_c12]
  port :rdmard_cerr_c12 => [:csr_ctl, :rdmard_cerr_c12]
  port :error_status_vec => [:csr_ctl, :error_status_vec]
  port :error_status_veu => [:csr_ctl, :error_status_veu]
  port :store_err_c8 => [:csr_ctl, :store_err_c8]
  port :arbdp_async_bit_c8 => [:csr_ctl, :arbdp_async_bit_c8]
  port :str_ld_hit_c7 => [:csr_ctl, :str_ld_hit_c7]

  instance :snpctl, SctagSnpctl
  port [:snpctl, :sctag_jbi_por_req] => :sctag_jbi_por_req
  port [:snpctl, :so] => :scannet_69
  port [:snpctl, :sctag_jbi_iq_dequeue] => :sctag_jbi_iq_dequeue
  port [:snpctl, :snpq_arbctl_vld_px1] => :snpq_arbctl_vld_px1
  port [:snpctl, :snp_hdr1_wen0_s0] => :snp_hdr1_wen0_s0
  port [:snpctl, :snp_hdr2_wen0_s1] => :snp_hdr2_wen0_s1
  port [:snpctl, :snp_data1_wen0_s2] => :snp_data1_wen0_s2
  port [:snpctl, :snp_data2_wen0_s3] => :snp_data2_wen0_s3
  port [:snpctl, :snp_hdr1_wen1_s0] => :snp_hdr1_wen1_s0
  port [:snpctl, :snp_hdr2_wen1_s1] => :snp_hdr2_wen1_s1
  port [:snpctl, :snp_data1_wen1_s2] => :snp_data1_wen1_s2
  port [:snpctl, :snp_data2_wen1_s3] => :snp_data2_wen1_s3
  port [:snpctl, :snpctl_wr_ptr] => :snpctl_wr_ptr
  port [:snpctl, :snpctl_rd_ptr] => :snpctl_rd_ptr
  port [:snpctl, :rdmad_wr_entry_s2] => :snpctl_rdmad_wr_entry_s2
  port [:snpctl, :rdmatag_wr_en_s2] => :rdmatag_wr_en_s2
  port [:snpctl, :sctag_scbuf_rdma_wren_s2] => :snpctl_sctag_scbuf_rdma_wren_s2
  port [:snpctl, :sctag_scbuf_rdma_wrwl_s2] => :snpctl_sctag_scbuf_rdma_wrwl_s2
  port :jbi_sctag_req_vld => [:snpctl, :jbi_req_vld_buf]
  port :arbctl_snpsel_c1 => [:snpctl, :arbctl_snpsel_c1]
  port :snpdp_rq_winv_s1 => [:snpctl, :snpdp_rq_winv_s1]
  port :rdmat_wr_entry_s1 => [:snpctl, :rdmat_wr_entry_s1]
  port :sctag_por_req => [:snpctl, :sctag_por_req]
  port :rclk => [:snpctl, :rclk]
  port :scannet_68 => [:snpctl, :si]
  port :scan_enable_0_buf_i => [:snpctl, :se]
  port :areset_l_0_buf_i => [:snpctl, :arst_l]
  port :greset_l_0_buf_i => [:snpctl, :grst_l]

  instance :snpdp, SctagSnpdp
  port [:snpdp, :so] => :scannet_67
  port [:snpdp, :snpq_arbdp_addr_px2] => :snpdp_snpq_arbdp_addr_px2
  port [:snpdp, :snpq_arbdp_inst_px2] => :snpdp_snpq_arbdp_inst_px2
  port [:snpdp, :snpq_arbdp_data_px2] => :snpdp_snpq_arbdp_data_px2
  port [:snpdp, :snpdp_rq_winv_s1] => :snpdp_rq_winv_s1
  port [:snpdp, :rdmatag_wr_addr_s2] => :snpdp_rdmatag_wr_addr_s2
  port :rclk => [:snpdp, :rclk]
  port :scannet_66 => [:snpdp, :si]
  port :scan_enable_0_buf_i => [:snpdp, :se]
  port :jbi_sctag_req => [:snpdp, :jbi_req_buf]
  port :snp_hdr1_wen0_s0 => [:snpdp, :snp_hdr1_wen0_s0]
  port :snp_hdr2_wen0_s1 => [:snpdp, :snp_hdr2_wen0_s1]
  port :snp_data1_wen0_s2 => [:snpdp, :snp_data1_wen0_s2]
  port :snp_data2_wen0_s3 => [:snpdp, :snp_data2_wen0_s3]
  port :snp_hdr1_wen1_s0 => [:snpdp, :snp_hdr1_wen1_s0]
  port :snp_hdr2_wen1_s1 => [:snpdp, :snp_hdr2_wen1_s1]
  port :snp_data1_wen1_s2 => [:snpdp, :snp_data1_wen1_s2]
  port :snp_data2_wen1_s3 => [:snpdp, :snp_data2_wen1_s3]
  port :snpctl_wr_ptr => [:snpdp, :snpctl_wr_ptr]
  port :snpctl_rd_ptr => [:snpdp, :snpctl_rd_ptr]
  port :rdmad_wr_entry_s2 => [:snpdp, :rdmad_wr_entry_s2]

  instance :evicttag, SctagEvicttagDp
  port [:evicttag, :evicttag_addr_px2] => :evicttag_evicttag_addr_px2
  port [:evicttag, :so] => :scannet_76
  port [:evicttag, :evict_addr] => :evicttag_evict_addr
  port [:evicttag, :sctag_dram_addr] => :evicttag_sctag_dram_addr
  port [:evicttag, :lkup_addr_c1] => :evicttag_lkup_addr_c1
  port [:evicttag, :mb_write_addr] => :evicttag_mb_write_addr
  port [:evicttag, :wb_write_addr] => :evicttag_wb_write_addr
  port [:evicttag, :vuad_idx_c3] => :evicttag_vuad_idx_c3
  port :evicttag_wb_read_data => [:evicttag, :wb_read_data]
  port :evicttag_rdma_read_data => [:evicttag, :rdma_read_data]
  port :mb_read_data => [:evicttag, :mb_read_data]
  port :fb_read_data => [:evicttag, :fb_read_data]
  port :arbdp_cam_addr_px2 => [:evicttag, :arbdp_cam_addr_px2]
  port :tagdp_evict_tag_c4_buf => [:evicttag, :tagdp_evict_tag_c4]
  port :wbctl_wr_addr_sel => [:evicttag, :wbctl_wr_addr_sel]
  port :wb_or_rdma_wr_req_en => [:evicttag, :wb_or_rdma_wr_req_en]
  port :mbctl_arb_l2rd_en => [:evicttag, :mbctl_arb_l2rd_en]
  port :mbctl_arb_dramrd_en => [:evicttag, :mbctl_arb_dramrd_en]
  port :fbctl_arb_l2rd_en => [:evicttag, :fbctl_arb_l2rd_en]
  port :mux1_mbsel_px1 => [:evicttag, :mux1_mbsel_px1]
  port :arbctl_evict_c4 => [:evicttag, :arbctl_evict_c4]
  port :rclk => [:evicttag, :rclk]
  port :scannet_75 => [:evicttag, :si]
  port :scan_enable_0_buf_k => [:evicttag, :se]
  port :sehold_0_buf_k => [:evicttag, :sehold]

  instance :rdmatag, BwRCm16x40b
  port [:rdmatag, :dout] => :rdmatag_dout
  port [:rdmatag, :match] => :rdmatag_match
  port [:rdmatag, :so] => :scannet_70
  port :rdmatag_adr_w => [:rdmatag, :adr_w]
  port :rdmatag_din => [:rdmatag, :din]
  port :rdmatag_wr_en_s2 => [:rdmatag, :write_en]
  port :mem_write_disable_0_buf_k => [:rdmatag, :rst_tri_en]
  port :rdmatag_adr_r => [:rdmatag, :adr_r]
  port :rdmat_read_en => [:rdmatag, :read_en]
  port :arbctl_inst_vld_c1 => [:rdmatag, :lookup_en]
  port :lkup_addr_c1 => [:rdmatag, :key]
  port :rclk => [:rdmatag, :rclk]
  port :sehold_0_buf_k => [:rdmatag, :sehold]
  port :scan_enable_0_buf_k => [:rdmatag, :se]
  port :scannet_69 => [:rdmatag, :si]
  port :areset_l_0_buf_k => [:rdmatag, :rst_l]

  instance :rdmatctl, SctagRdmatctl
  port [:rdmatctl, :rdmat_wr_entry_s1] => :rdmatctl_rdmat_wr_entry_s1
  port [:rdmatctl, :or_rdmat_valid] => :or_rdmat_valid
  port [:rdmatctl, :rdmat_pick_vec] => :rdmatctl_rdmat_pick_vec
  port [:rdmatctl, :rdmatctl_hit_unqual_c2] => :rdmatctl_hit_unqual_c2
  port [:rdmatctl, :rdmatctl_mbctl_dep_rdy_en] => :rdmatctl_mbctl_dep_rdy_en
  port [:rdmatctl, :rdmatctl_mbctl_dep_mbid] => :rdmatctl_rdmatctl_mbctl_dep_mbid
  port [:rdmatctl, :rdmat_wr_wl_s2] => :rdmatctl_rdmat_wr_wl_s2
  port [:rdmatctl, :sctag_scbuf_fbwr_wl_r2] => :rdmatctl_sctag_scbuf_fbwr_wl_r2
  port [:rdmatctl, :sctag_scbuf_fbrd_en_c3] => :sctag_scbuf_fbrd_en_c3
  port [:rdmatctl, :sctag_scbuf_fbrd_wl_c3] => :rdmatctl_sctag_scbuf_fbrd_wl_c3
  port [:rdmatctl, :sctag_scbuf_word_vld_c7] => :sctag_scbuf_word_vld_c7
  port [:rdmatctl, :sctag_scbuf_ctag_en_c7] => :sctag_scbuf_ctag_en_c7
  port [:rdmatctl, :sctag_scbuf_req_en_c7] => :sctag_scbuf_req_en_c7
  port [:rdmatctl, :sctag_scbuf_word_c7] => :rdmatctl_sctag_scbuf_word_c7
  port [:rdmatctl, :rdmard_cerr_c12] => :rdmard_cerr_c12
  port [:rdmatctl, :rdmard_uerr_c12] => :rdmard_uerr_c12
  port [:rdmatctl, :ev_uerr_r6] => :ev_uerr_r6
  port [:rdmatctl, :ev_cerr_r6] => :ev_cerr_r6
  port [:rdmatctl, :so] => :scannet_73
  port [:rdmatctl, :sctag_scbuf_fbwr_wen_r2] => :rdmatctl_sctag_scbuf_fbwr_wen_r2
  port [:rdmatctl, :sctag_scbuf_fbd_stdatasel_c3] => :sctag_scbuf_fbd_stdatasel_c3
  port [:rdmatctl, :sctag_scbuf_ctag_c7] => :rdmatctl_sctag_scbuf_ctag_c7
  port :rdmatag_wr_en_s2 => [:rdmatctl, :rdmatag_wr_en_s2]
  port :reset_rdmat_vld => [:rdmatctl, :reset_rdmat_vld]
  port :set_rdmat_acked => [:rdmatctl, :set_rdmat_acked]
  port :rdmatctl_rdmat_cam_match_c2 => [:rdmatctl, :rdmat_cam_match_c2]
  port :arbctl_wbctl_inst_vld_c2 => [:rdmatctl, :arbctl_wbctl_inst_vld_c2]
  port :arbctl_wbctl_hit_off_c1 => [:rdmatctl, :arbctl_wbctl_hit_off_c1]
  port :arbdp_rdma_entry_c3 => [:rdmatctl, :arbdp_rdma_entry_c3]
  port :mbctl_wbctl_mbid_c4 => [:rdmatctl, :mbctl_wbctl_mbid_c4]
  port :mbctl_hit_c4 => [:rdmatctl, :mbctl_hit_c4]
  port :tagctl_rdma_ev_en_c4 => [:rdmatctl, :tagctl_rdma_ev_en_c4]
  port :scbuf_fbd_stdatasel_c3 => [:rdmatctl, :scbuf_fbd_stdatasel_c3]
  port :scbuf_fbwr_wen_r2 => [:rdmatctl, :scbuf_fbwr_wen_r2]
  port :mux_drive_disable_0_buf_k => [:rdmatctl, :rst_tri_en]
  port :areset_l_0_buf_k => [:rdmatctl, :arst_l]
  port :greset_l_0_buf_k => [:rdmatctl, :grst_l]
  port :rclk => [:rdmatctl, :rclk]
  port :scannet_72 => [:rdmatctl, :si]
  port :scan_enable_0_buf_k => [:rdmatctl, :se]
  port :scbuf_sctag_rdma_cerr_c10 => [:rdmatctl, :scbuf_sctag_rdma_cerr_c10]
  port :scbuf_sctag_rdma_uerr_c10 => [:rdmatctl, :scbuf_sctag_rdma_uerr_c10]
  port :scbuf_sctag_ev_uerr_r5 => [:rdmatctl, :scbuf_sctag_ev_uerr_r5]
  port :scbuf_sctag_ev_cerr_r5 => [:rdmatctl, :scbuf_sctag_ev_cerr_r5]
  port :arbdec_ctag_c6 => [:rdmatctl, :arbdec_ctag_c6]
  port :tagctl_inc_rdma_cnt_c4 => [:rdmatctl, :tagctl_inc_rdma_cnt_c4]
  port :tagctl_set_rdma_reg_vld_c4 => [:rdmatctl, :tagctl_set_rdma_reg_vld_c4]
  port :tagctl_jbi_req_en_c6 => [:rdmatctl, :tagctl_jbi_req_en_c6]
  port :arbdp_rdmatctl_addr_c6 => [:rdmatctl, :arbdp_rdmatctl_addr_c6]
  port :fbctl_fbd_rd_en_c2 => [:rdmatctl, :fbctl_fbd_rd_en_c2]
  port :fbctl_fbd_rd_entry_c2 => [:rdmatctl, :fbctl_fbd_rd_entry_c2]
  port :fbctl_fbd_wr_entry_r1 => [:rdmatctl, :fbctl_fbd_wr_entry_r1]

  instance :dbgdp, SctagDbgdp
  port [:dbgdp, :so] => :scannet_68
  port [:dbgdp, :sctag_dbgbus_out] => :dbgdp_sctag_dbgbus_out
  port :dbgdp_arbdp_dbg_addr_c3 => [:dbgdp, :arbdp_dbg_addr_c3]
  port :arbdec_dbgdp_inst_c3 => [:dbgdp, :arbdec_dbgdp_inst_c3]
  port :arbctl_dbgdp_inst_vld_c3 => [:dbgdp, :arbctl_dbgdp_inst_vld_c3]
  port :l2_dbg_en => [:dbgdp, :l2_dbg_en]
  port :rclk => [:dbgdp, :rclk]
  port :scannet_67 => [:dbgdp, :si]
  port :scan_enable_0_buf_i => [:dbgdp, :se]

  instance :retbuf1, SctagRetbuf
  port [:retbuf1, :retdp_data_c7] => :retbuf1_retdp_data_c7
  port [:retbuf1, :retdp_ecc_c7] => :retbuf1_retdp_ecc_c7
  port :retbuf1_retdp_data_c7_buf => [:retbuf1, :retdp_data_c7_buf]
  port :retbuf1_retdp_ecc_c7_buf => [:retbuf1, :retdp_ecc_c7_buf]

  instance :retdp, SctagRetdp
  port [:retdp, :retdp_data_c7_buf] => :retdp_retdp_data_c7_buf
  port [:retdp, :retdp_ecc_c7_buf] => :retdp_retdp_ecc_c7_buf
  port [:retdp, :so] => :scannet_82
  port :retdp_scdata_sctag_decc_c6 => [:retdp, :scdata_sctag_decc_c6]
  port :rclk => [:retdp, :rclk]
  port :scannet_81 => [:retdp, :si]
  port :scan_enable_0_buf_h => [:retdp, :se]

  instance :retbuf2, SctagRetbuf
  port [:retbuf2, :retdp_data_c7] => :retbuf2_retdp_data_c7
  port [:retbuf2, :retdp_ecc_c7] => :retbuf2_retdp_ecc_c7
  port :retdp_data_c7_buf => [:retbuf2, :retdp_data_c7_buf]
  port :retdp_ecc_c7_buf => [:retbuf2, :retdp_ecc_c7_buf]

  instance :scbufrep, SctagScbufrep
  port [:scbufrep, :sctag_scbuf_stdecc_c3] => :scbufrep_sctag_scbuf_stdecc_c3
  port [:scbufrep, :so] => :scannet_71
  port :rep_store_data_c2 => [:scbufrep, :rep_store_data_c2]
  port :rclk => [:scbufrep, :rclk]
  port :scannet_70 => [:scbufrep, :si]
  port :scan_enable_0_buf_k => [:scbufrep, :se]

  instance :dirrep, SctagDirrep
  port [:dirrep, :dirrep_dir_wr_par_c4] => :dirrep_dir_wr_par_c4
  port [:dirrep, :dir_vld_c4_l] => :dir_vld_c4_l
  port [:dirrep, :dc_rd_en_c4] => :dc_rd_en_c4
  port [:dirrep, :dc_wr_en_c4] => :dc_wr_en_c4
  port [:dirrep, :inval_mask_dcd_c4] => :dirrep_inval_mask_dcd_c4
  port [:dirrep, :dc_rdwr_row_en_c4] => :dirrep_dc_rdwr_row_en_c4
  port [:dirrep, :dc_rdwr_panel_dec_c4] => :dirrep_dc_rdwr_panel_dec_c4
  port [:dirrep, :dc_lkup_row_dec_c4] => :dirrep_dc_lkup_row_dec_c4
  port [:dirrep, :dc_lkup_panel_dec_c4] => :dirrep_dc_lkup_panel_dec_c4
  port [:dirrep, :wr_dc_dir_entry_c4] => :dirrep_wr_dc_dir_entry_c4
  port [:dirrep, :dc_dir_clear_c4] => :dc_dir_clear_c4
  port [:dirrep, :ic_rd_en_c4] => :ic_rd_en_c4
  port [:dirrep, :ic_wr_en_c4] => :ic_wr_en_c4
  port [:dirrep, :inval_mask_icd_c4] => :dirrep_inval_mask_icd_c4
  port [:dirrep, :ic_rdwr_row_en_c4] => :dirrep_ic_rdwr_row_en_c4
  port [:dirrep, :ic_rdwr_panel_dec_c4] => :dirrep_ic_rdwr_panel_dec_c4
  port [:dirrep, :ic_lkup_row_dec_c4] => :dirrep_ic_lkup_row_dec_c4
  port [:dirrep, :ic_lkup_panel_dec_c4] => :dirrep_ic_lkup_panel_dec_c4
  port [:dirrep, :wr_ic_dir_entry_c4] => :dirrep_wr_ic_dir_entry_c4
  port [:dirrep, :ic_dir_clear_c4] => :ic_dir_clear_c4
  port [:dirrep, :lkup_addr8_c4] => :lkup_addr8_c4
  port [:dirrep, :dir_error_c8] => :dir_error_c8
  port [:dirrep, :so] => :scannet_57
  port [:dirrep, :tagdp_lkup_addr11_c5] => :tagdp_lkup_addr11_c5
  port :ic_parity_out => [:dirrep, :ic_parity_out]
  port :dc_parity_out => [:dirrep, :dc_parity_out]
  port :arbdp_dir_wr_par_c3 => [:dirrep, :arbdp_dir_wr_par_c3]
  port :arbctl_dir_vld_c3_l => [:dirrep, :arbctl_dir_vld_c3_l]
  port :arbctl_ic_rd_en_c3 => [:dirrep, :arbctl_ic_rd_en_c3]
  port :arbctl_dc_rd_en_c3 => [:dirrep, :arbctl_dc_rd_en_c3]
  port :arbctl_ic_wr_en_c3 => [:dirrep, :arbctl_ic_wr_en_c3]
  port :arbctl_dc_wr_en_c3 => [:dirrep, :arbctl_dc_wr_en_c3]
  port :arbctl_dir_panel_dcd_c3 => [:dirrep, :arbctl_dir_panel_dcd_c3]
  port :arbctl_dir_panel_icd_c3 => [:dirrep, :arbctl_dir_panel_icd_c3]
  port :arbctl_lkup_bank_ena_dcd_c3 => [:dirrep, :arbctl_lkup_bank_ena_dcd_c3]
  port :arbctl_lkup_bank_ena_icd_c3 => [:dirrep, :arbctl_lkup_bank_ena_icd_c3]
  port :arbctl_inval_mask_dcd_c3 => [:dirrep, :arbctl_inval_mask_dcd_c3]
  port :arbctl_inval_mask_icd_c3 => [:dirrep, :arbctl_inval_mask_icd_c3]
  port :arbctl_wr_dc_dir_entry_c3 => [:dirrep, :arbctl_wr_dc_dir_entry_c3]
  port :arbctl_wr_ic_dir_entry_c3 => [:dirrep, :arbctl_wr_ic_dir_entry_c3]
  port :lkup_row_addr_dcd_c3 => [:dirrep, :lkup_row_addr_dcd_c3]
  port :lkup_row_addr_icd_c3 => [:dirrep, :lkup_row_addr_icd_c3]
  port :oneshot_dir_clear_c3 => [:dirrep, :oneshot_dir_clear_c3]
  port :tagdp_lkup_addr11_c4 => [:dirrep, :tagdp_lkup_addr11_c4]
  port :sehold_0_buf_h => [:dirrep, :sehold]
  port :rclk => [:dirrep, :rclk]
  port :scannet_56 => [:dirrep, :si]
  port :scan_enable_0_buf_h => [:dirrep, :se]

  instance :subarray_0, BwRRf32x108
  port [:subarray_0, :dout] => :subarray_0_dout
  port [:subarray_0, :so] => :scannet_93
  port :subarray_0_din => [:subarray_0, :din]
  port :rd_addr1_r0 => [:subarray_0, :rd_adr1]
  port :rd_addr2_r0 => [:subarray_0, :rd_adr2]
  port :rd_addr_sel_r0 => [:subarray_0, :sel_rdaddr1]
  port :wr_addr_r0 => [:subarray_0, :wr_adr]
  port :rd_en_r0 => [:subarray_0, :read_en]
  port :wr_en_r0c0 => [:subarray_0, :wr_en]
  port :word_en_r0 => [:subarray_0, :word_wen]
  port :mem_write_disable_0_buf_m => [:subarray_0, :rst_tri_en]
  port :rclk => [:subarray_0, :rclk]
  port :scan_enable_0_buf_m => [:subarray_0, :se]
  port :scannet_92_a_rep1 => [:subarray_0, :si]
  port :areset_l_0_buf_m => [:subarray_0, :reset_l]
  port :sehold_0_buf_m => [:subarray_0, :sehold]

  instance :vuadcol_0, SctagVuadcolDp
  port [:vuadcol_0, :data_out_col] => :vuadcol_0_data_out_col
  port :vuadcol_0_data_in_l => [:vuadcol_0, :data_in_l]
  port :mux1_h_sel_r0 => [:vuadcol_0, :mux1_h_sel]
  port :mux1_l_sel_r0 => [:vuadcol_0, :mux1_l_sel]
  port :mux2_sel_r0 => [:vuadcol_0, :mux2_sel]
  port :vuadcol_0_data_in_h => [:vuadcol_0, :data_in_h]

  instance :subarray_1, BwRRf32x108
  port [:subarray_1, :dout] => :subarray_1_dout
  port [:subarray_1, :so] => :scannet_94
  port :subarray_1_din => [:subarray_1, :din]
  port :rd_addr1_r1 => [:subarray_1, :rd_adr1]
  port :rd_addr2_r1 => [:subarray_1, :rd_adr2]
  port :rd_addr_sel_r1 => [:subarray_1, :sel_rdaddr1]
  port :wr_addr_r1 => [:subarray_1, :wr_adr]
  port :rd_en_r1 => [:subarray_1, :read_en]
  port :wr_en_r1c0 => [:subarray_1, :wr_en]
  port :word_en_r1 => [:subarray_1, :word_wen]
  port :mem_write_disable_0_buf_m => [:subarray_1, :rst_tri_en]
  port :rclk => [:subarray_1, :rclk]
  port :scan_enable_0_buf_m => [:subarray_1, :se]
  port :scannet_93 => [:subarray_1, :si]
  port :areset_l_0_buf_m => [:subarray_1, :reset_l]
  port :sehold_0_buf_m => [:subarray_1, :sehold]

  instance :subarray_2, BwRRf32x108
  port [:subarray_2, :dout] => :subarray_2_dout
  port [:subarray_2, :so] => :scannet_95
  port :subarray_2_din => [:subarray_2, :din]
  port :rd_addr1_r2 => [:subarray_2, :rd_adr1]
  port :rd_addr2_r2 => [:subarray_2, :rd_adr2]
  port :rd_addr_sel_r2 => [:subarray_2, :sel_rdaddr1]
  port :wr_addr_r2 => [:subarray_2, :wr_adr]
  port :rd_en_r2 => [:subarray_2, :read_en]
  port :wr_en_r2c0 => [:subarray_2, :wr_en]
  port :word_en_r2 => [:subarray_2, :word_wen]
  port :mem_write_disable_1_buf_m => [:subarray_2, :rst_tri_en]
  port :rclk => [:subarray_2, :rclk]
  port :scan_enable_1_buf_m => [:subarray_2, :se]
  port :scannet_94 => [:subarray_2, :si]
  port :areset_l_1_buf_m => [:subarray_2, :reset_l]
  port :sehold_1_buf_m => [:subarray_2, :sehold]

  instance :vuadcol_2, SctagVuadcolDp
  port [:vuadcol_2, :data_out_col] => :vuadcol_2_data_out_col
  port :vuadcol_2_data_in_l => [:vuadcol_2, :data_in_l]
  port :mux1_h_sel_r2 => [:vuadcol_2, :mux1_h_sel]
  port :mux1_l_sel_r2 => [:vuadcol_2, :mux1_l_sel]
  port :mux2_sel_r2 => [:vuadcol_2, :mux2_sel]
  port :vuadcol_2_data_in_h => [:vuadcol_2, :data_in_h]

  instance :subarray_3, BwRRf32x108
  port [:subarray_3, :dout] => :subarray_3_dout
  port [:subarray_3, :so] => :scannet_96
  port :subarray_3_din => [:subarray_3, :din]
  port :rd_addr1_r3 => [:subarray_3, :rd_adr1]
  port :rd_addr2_r3 => [:subarray_3, :rd_adr2]
  port :rd_addr_sel_r3 => [:subarray_3, :sel_rdaddr1]
  port :wr_addr_r3 => [:subarray_3, :wr_adr]
  port :rd_en_r3 => [:subarray_3, :read_en]
  port :wr_en_r3c0 => [:subarray_3, :wr_en]
  port :word_en_r3 => [:subarray_3, :word_wen]
  port :mem_write_disable_1_buf_m => [:subarray_3, :rst_tri_en]
  port :rclk => [:subarray_3, :rclk]
  port :scan_enable_1_buf_m => [:subarray_3, :se]
  port :scannet_95 => [:subarray_3, :si]
  port :areset_l_1_buf_m => [:subarray_3, :reset_l]
  port :sehold_1_buf_m => [:subarray_3, :sehold]

  instance :io_left, SctagVuadIo
  port [:io_left, :data_out_io] => :io_left_data_out_io
  port [:io_left, :array_data_in_buf_top] => :io_left_array_data_in_buf_top
  port [:io_left, :array_data_in_buf_bottom] => :io_left_array_data_in_buf_bottom
  port :data_out_col_r0 => [:io_left, :data_out_col1]
  port :data_out_col_r2 => [:io_left, :data_out_col2]
  port :data_out_col_r4 => [:io_left, :data_out_col3]
  port :data_out_col_r6 => [:io_left, :data_out_col4]
  port :io_left_array_data_in => [:io_left, :array_data_in]
  port :mux_sel => [:io_left, :mux_sel]

  instance :subarray_4, BwRRf32x108
  port [:subarray_4, :dout] => :subarray_4_dout
  port [:subarray_4, :so] => :scannet_97
  port :subarray_4_din => [:subarray_4, :din]
  port :rd_addr1_r4 => [:subarray_4, :rd_adr1]
  port :rd_addr2_r4 => [:subarray_4, :rd_adr2]
  port :rd_addr_sel_r4 => [:subarray_4, :sel_rdaddr1]
  port :wr_addr_r4 => [:subarray_4, :wr_adr]
  port :rd_en_r4 => [:subarray_4, :read_en]
  port :wr_en_r4c0 => [:subarray_4, :wr_en]
  port :word_en_r4 => [:subarray_4, :word_wen]
  port :mem_write_disable_0_buf_n => [:subarray_4, :rst_tri_en]
  port :rclk => [:subarray_4, :rclk]
  port :scan_enable_0_buf_n => [:subarray_4, :se]
  port :scannet_96 => [:subarray_4, :si]
  port :areset_l_0_buf_n => [:subarray_4, :reset_l]
  port :sehold_0_buf_n => [:subarray_4, :sehold]

  instance :vuadcol_4, SctagVuadcolDp
  port [:vuadcol_4, :data_out_col] => :vuadcol_4_data_out_col
  port :vuadcol_4_data_in_l => [:vuadcol_4, :data_in_l]
  port :mux1_h_sel_r4 => [:vuadcol_4, :mux1_h_sel]
  port :mux1_l_sel_r4 => [:vuadcol_4, :mux1_l_sel]
  port :mux2_sel_r4 => [:vuadcol_4, :mux2_sel]
  port :vuadcol_4_data_in_h => [:vuadcol_4, :data_in_h]

  instance :subarray_5, BwRRf32x108
  port [:subarray_5, :dout] => :subarray_5_dout
  port [:subarray_5, :so] => :scannet_98
  port :subarray_5_din => [:subarray_5, :din]
  port :rd_addr1_r5 => [:subarray_5, :rd_adr1]
  port :rd_addr2_r5 => [:subarray_5, :rd_adr2]
  port :rd_addr_sel_r5 => [:subarray_5, :sel_rdaddr1]
  port :wr_addr_r5 => [:subarray_5, :wr_adr]
  port :rd_en_r5 => [:subarray_5, :read_en]
  port :wr_en_r5c0 => [:subarray_5, :wr_en]
  port :word_en_r5 => [:subarray_5, :word_wen]
  port :mem_write_disable_0_buf_n => [:subarray_5, :rst_tri_en]
  port :rclk => [:subarray_5, :rclk]
  port :scan_enable_0_buf_n => [:subarray_5, :se]
  port :scannet_97 => [:subarray_5, :si]
  port :areset_l_0_buf_n => [:subarray_5, :reset_l]
  port :sehold_0_buf_n => [:subarray_5, :sehold]

  instance :subarray_6, BwRRf32x108
  port [:subarray_6, :dout] => :subarray_6_dout
  port [:subarray_6, :so] => :scannet_99
  port :subarray_6_din => [:subarray_6, :din]
  port :rd_addr1_r6 => [:subarray_6, :rd_adr1]
  port :rd_addr2_r6 => [:subarray_6, :rd_adr2]
  port :rd_addr_sel_r6 => [:subarray_6, :sel_rdaddr1]
  port :wr_addr_r6 => [:subarray_6, :wr_adr]
  port :rd_en_r6 => [:subarray_6, :read_en]
  port :wr_en_r6c0 => [:subarray_6, :wr_en]
  port :word_en_r6 => [:subarray_6, :word_wen]
  port :mem_write_disable_1_buf_n => [:subarray_6, :rst_tri_en]
  port :rclk => [:subarray_6, :rclk]
  port :scan_enable_1_buf_n => [:subarray_6, :se]
  port :scannet_98 => [:subarray_6, :si]
  port :areset_l_1_buf_n => [:subarray_6, :reset_l]
  port :sehold_1_buf_n => [:subarray_6, :sehold]

  instance :vuadcol_6, SctagVuadcolDp
  port [:vuadcol_6, :data_out_col] => :vuadcol_6_data_out_col
  port :vuadcol_6_data_in_l => [:vuadcol_6, :data_in_l]
  port :mux1_h_sel_r6 => [:vuadcol_6, :mux1_h_sel]
  port :mux1_l_sel_r6 => [:vuadcol_6, :mux1_l_sel]
  port :mux2_sel_r6 => [:vuadcol_6, :mux2_sel]
  port :vuadcol_6_data_in_h => [:vuadcol_6, :data_in_h]

  instance :subarray_7, BwRRf32x108
  port [:subarray_7, :dout] => :subarray_7_dout
  port [:subarray_7, :so] => :scannet_100
  port :subarray_7_din => [:subarray_7, :din]
  port :rd_addr1_r7 => [:subarray_7, :rd_adr1]
  port :rd_addr2_r7 => [:subarray_7, :rd_adr2]
  port :rd_addr_sel_r7 => [:subarray_7, :sel_rdaddr1]
  port :wr_addr_r7 => [:subarray_7, :wr_adr]
  port :rd_en_r7 => [:subarray_7, :read_en]
  port :wr_en_r7c0 => [:subarray_7, :wr_en]
  port :word_en_r7 => [:subarray_7, :word_wen]
  port :mem_write_disable_1_buf_n => [:subarray_7, :rst_tri_en]
  port :rclk => [:subarray_7, :rclk]
  port :scan_enable_1_buf_n => [:subarray_7, :se]
  port :scannet_99 => [:subarray_7, :si]
  port :areset_l_1_buf_n => [:subarray_7, :reset_l]
  port :sehold_1_buf_n => [:subarray_7, :sehold]

  instance :subarray_8, BwRRf32x108
  port [:subarray_8, :dout] => :subarray_8_dout
  port [:subarray_8, :so] => :scannet_102
  port :subarray_8_din => [:subarray_8, :din]
  port :rd_addr1_r0 => [:subarray_8, :rd_adr1]
  port :rd_addr2_r0 => [:subarray_8, :rd_adr2]
  port :rd_addr_sel_r0 => [:subarray_8, :sel_rdaddr1]
  port :wr_addr_r0 => [:subarray_8, :wr_adr]
  port :rd_en_r0 => [:subarray_8, :read_en]
  port :wr_en_r0c1 => [:subarray_8, :wr_en]
  port :word_en_r0 => [:subarray_8, :word_wen]
  port :mem_write_disable_0_buf_m => [:subarray_8, :rst_tri_en]
  port :rclk => [:subarray_8, :rclk]
  port :scan_enable_0_buf_m => [:subarray_8, :se]
  port :scannet_101 => [:subarray_8, :si]
  port :areset_l_0_buf_m => [:subarray_8, :reset_l]
  port :sehold_0_buf_m => [:subarray_8, :sehold]

  instance :vuadcol_8, SctagVuadcolDp
  port [:vuadcol_8, :data_out_col] => :vuadcol_8_data_out_col
  port :vuadcol_8_data_in_l => [:vuadcol_8, :data_in_l]
  port :mux1_h_sel_r0 => [:vuadcol_8, :mux1_h_sel]
  port :mux1_l_sel_r0 => [:vuadcol_8, :mux1_l_sel]
  port :mux2_sel_r0 => [:vuadcol_8, :mux2_sel]
  port :vuadcol_8_data_in_h => [:vuadcol_8, :data_in_h]

  instance :subarray_9, BwRRf32x108
  port [:subarray_9, :dout] => :subarray_9_dout
  port [:subarray_9, :so] => :scannet_103
  port :subarray_9_din => [:subarray_9, :din]
  port :rd_addr1_r1 => [:subarray_9, :rd_adr1]
  port :rd_addr2_r1 => [:subarray_9, :rd_adr2]
  port :rd_addr_sel_r1 => [:subarray_9, :sel_rdaddr1]
  port :wr_addr_r1 => [:subarray_9, :wr_adr]
  port :rd_en_r1 => [:subarray_9, :read_en]
  port :wr_en_r1c1 => [:subarray_9, :wr_en]
  port :word_en_r1 => [:subarray_9, :word_wen]
  port :mem_write_disable_0_buf_m => [:subarray_9, :rst_tri_en]
  port :rclk => [:subarray_9, :rclk]
  port :scan_enable_0_buf_m => [:subarray_9, :se]
  port :scannet_102 => [:subarray_9, :si]
  port :areset_l_0_buf_m => [:subarray_9, :reset_l]
  port :sehold_0_buf_m => [:subarray_9, :sehold]

  instance :subarray_10, BwRRf32x108
  port [:subarray_10, :dout] => :subarray_10_dout
  port [:subarray_10, :so] => :scannet_104
  port :subarray_10_din => [:subarray_10, :din]
  port :rd_addr1_r2 => [:subarray_10, :rd_adr1]
  port :rd_addr2_r2 => [:subarray_10, :rd_adr2]
  port :rd_addr_sel_r2 => [:subarray_10, :sel_rdaddr1]
  port :wr_addr_r2 => [:subarray_10, :wr_adr]
  port :rd_en_r2 => [:subarray_10, :read_en]
  port :wr_en_r2c1 => [:subarray_10, :wr_en]
  port :word_en_r2 => [:subarray_10, :word_wen]
  port :mem_write_disable_1_buf_m => [:subarray_10, :rst_tri_en]
  port :rclk => [:subarray_10, :rclk]
  port :scan_enable_1_buf_m => [:subarray_10, :se]
  port :scannet_103 => [:subarray_10, :si]
  port :areset_l_1_buf_m => [:subarray_10, :reset_l]
  port :sehold_1_buf_m => [:subarray_10, :sehold]

  instance :vuadcol_10, SctagVuadcolDp
  port [:vuadcol_10, :data_out_col] => :vuadcol_10_data_out_col
  port :vuadcol_10_data_in_l => [:vuadcol_10, :data_in_l]
  port :mux1_h_sel_r2 => [:vuadcol_10, :mux1_h_sel]
  port :mux1_l_sel_r2 => [:vuadcol_10, :mux1_l_sel]
  port :mux2_sel_r2 => [:vuadcol_10, :mux2_sel]
  port :vuadcol_10_data_in_h => [:vuadcol_10, :data_in_h]

  instance :subarray_11, BwRRf32x108
  port [:subarray_11, :dout] => :subarray_11_dout
  port [:subarray_11, :so] => :scannet_105
  port :subarray_11_din => [:subarray_11, :din]
  port :rd_addr1_r3 => [:subarray_11, :rd_adr1]
  port :rd_addr2_r3 => [:subarray_11, :rd_adr2]
  port :rd_addr_sel_r3 => [:subarray_11, :sel_rdaddr1]
  port :wr_addr_r3 => [:subarray_11, :wr_adr]
  port :rd_en_r3 => [:subarray_11, :read_en]
  port :wr_en_r3c1 => [:subarray_11, :wr_en]
  port :word_en_r3 => [:subarray_11, :word_wen]
  port :mem_write_disable_1_buf_m => [:subarray_11, :rst_tri_en]
  port :rclk => [:subarray_11, :rclk]
  port :scan_enable_1_buf_m => [:subarray_11, :se]
  port :scannet_104 => [:subarray_11, :si]
  port :areset_l_1_buf_m => [:subarray_11, :reset_l]
  port :sehold_1_buf_m => [:subarray_11, :sehold]

  instance :io_right, SctagVuadIo
  port [:io_right, :data_out_io] => :io_right_data_out_io
  port [:io_right, :array_data_in_buf_top] => :io_right_array_data_in_buf_top
  port [:io_right, :array_data_in_buf_bottom] => :io_right_array_data_in_buf_bottom
  port :data_out_col_r8 => [:io_right, :data_out_col1]
  port :data_out_col_r10 => [:io_right, :data_out_col2]
  port :data_out_col_r12 => [:io_right, :data_out_col3]
  port :data_out_col_r14 => [:io_right, :data_out_col4]
  port :io_right_array_data_in => [:io_right, :array_data_in]
  port :mux_sel => [:io_right, :mux_sel]

  instance :subarray_12, BwRRf32x108
  port [:subarray_12, :dout] => :subarray_12_dout
  port [:subarray_12, :so] => :scannet_106
  port :subarray_12_din => [:subarray_12, :din]
  port :rd_addr1_r4 => [:subarray_12, :rd_adr1]
  port :rd_addr2_r4 => [:subarray_12, :rd_adr2]
  port :rd_addr_sel_r4 => [:subarray_12, :sel_rdaddr1]
  port :wr_addr_r4 => [:subarray_12, :wr_adr]
  port :rd_en_r4 => [:subarray_12, :read_en]
  port :wr_en_r4c1 => [:subarray_12, :wr_en]
  port :word_en_r4 => [:subarray_12, :word_wen]
  port :mem_write_disable_0_buf_n => [:subarray_12, :rst_tri_en]
  port :rclk => [:subarray_12, :rclk]
  port :scan_enable_0_buf_n => [:subarray_12, :se]
  port :scannet_105 => [:subarray_12, :si]
  port :areset_l_0_buf_n => [:subarray_12, :reset_l]
  port :sehold_0_buf_n => [:subarray_12, :sehold]

  instance :vuadcol_12, SctagVuadcolDp
  port [:vuadcol_12, :data_out_col] => :vuadcol_12_data_out_col
  port :vuadcol_12_data_in_l => [:vuadcol_12, :data_in_l]
  port :mux1_h_sel_r4 => [:vuadcol_12, :mux1_h_sel]
  port :mux1_l_sel_r4 => [:vuadcol_12, :mux1_l_sel]
  port :mux2_sel_r4 => [:vuadcol_12, :mux2_sel]
  port :vuadcol_12_data_in_h => [:vuadcol_12, :data_in_h]

  instance :subarray_13, BwRRf32x108
  port [:subarray_13, :dout] => :subarray_13_dout
  port [:subarray_13, :so] => :scannet_107
  port :subarray_13_din => [:subarray_13, :din]
  port :rd_addr1_r5 => [:subarray_13, :rd_adr1]
  port :rd_addr2_r5 => [:subarray_13, :rd_adr2]
  port :rd_addr_sel_r5 => [:subarray_13, :sel_rdaddr1]
  port :wr_addr_r5 => [:subarray_13, :wr_adr]
  port :rd_en_r5 => [:subarray_13, :read_en]
  port :wr_en_r5c1 => [:subarray_13, :wr_en]
  port :word_en_r5 => [:subarray_13, :word_wen]
  port :mem_write_disable_0_buf_n => [:subarray_13, :rst_tri_en]
  port :rclk => [:subarray_13, :rclk]
  port :scan_enable_0_buf_n => [:subarray_13, :se]
  port :scannet_106 => [:subarray_13, :si]
  port :areset_l_0_buf_n => [:subarray_13, :reset_l]
  port :sehold_0_buf_n => [:subarray_13, :sehold]

  instance :subarray_14, BwRRf32x108
  port [:subarray_14, :dout] => :subarray_14_dout
  port [:subarray_14, :so] => :scannet_108
  port :subarray_14_din => [:subarray_14, :din]
  port :rd_addr1_r6 => [:subarray_14, :rd_adr1]
  port :rd_addr2_r6 => [:subarray_14, :rd_adr2]
  port :rd_addr_sel_r6 => [:subarray_14, :sel_rdaddr1]
  port :wr_addr_r6 => [:subarray_14, :wr_adr]
  port :rd_en_r6 => [:subarray_14, :read_en]
  port :wr_en_r6c1 => [:subarray_14, :wr_en]
  port :word_en_r6 => [:subarray_14, :word_wen]
  port :mem_write_disable_1_buf_n => [:subarray_14, :rst_tri_en]
  port :rclk => [:subarray_14, :rclk]
  port :scan_enable_1_buf_n => [:subarray_14, :se]
  port :scannet_107 => [:subarray_14, :si]
  port :areset_l_1_buf_n => [:subarray_14, :reset_l]
  port :sehold_1_buf_n => [:subarray_14, :sehold]

  instance :vuadcol_14, SctagVuadcolDp
  port [:vuadcol_14, :data_out_col] => :vuadcol_14_data_out_col
  port :vuadcol_14_data_in_l => [:vuadcol_14, :data_in_l]
  port :mux1_h_sel_r6 => [:vuadcol_14, :mux1_h_sel]
  port :mux1_l_sel_r6 => [:vuadcol_14, :mux1_l_sel]
  port :mux2_sel_r6 => [:vuadcol_14, :mux2_sel]
  port :vuadcol_14_data_in_h => [:vuadcol_14, :data_in_h]

  instance :subarray_15, BwRRf32x108
  port [:subarray_15, :dout] => :subarray_15_dout
  port [:subarray_15, :so] => :scannet_109
  port :subarray_15_din => [:subarray_15, :din]
  port :rd_addr1_r7 => [:subarray_15, :rd_adr1]
  port :rd_addr2_r7 => [:subarray_15, :rd_adr2]
  port :rd_addr_sel_r7 => [:subarray_15, :sel_rdaddr1]
  port :wr_addr_r7 => [:subarray_15, :wr_adr]
  port :rd_en_r7 => [:subarray_15, :read_en]
  port :wr_en_r7c1 => [:subarray_15, :wr_en]
  port :word_en_r7 => [:subarray_15, :word_wen]
  port :mem_write_disable_1_buf_n => [:subarray_15, :rst_tri_en]
  port :rclk => [:subarray_15, :rclk]
  port :scan_enable_1_buf_n => [:subarray_15, :se]
  port :scannet_108 => [:subarray_15, :si]
  port :areset_l_1_buf_n => [:subarray_15, :reset_l]
  port :sehold_1_buf_n => [:subarray_15, :sehold]

  instance :vuad_ctl, SctagVuadCtl
  port [:vuad_ctl, :so] => :scannet_101
  port [:vuad_ctl, :rd_addr1_r0] => :vuad_ctl_rd_addr1_r0
  port [:vuad_ctl, :rd_addr2_r0] => :vuad_ctl_rd_addr2_r0
  port [:vuad_ctl, :rd_addr_sel_r0] => :rd_addr_sel_r0
  port [:vuad_ctl, :wr_addr_r0] => :vuad_ctl_wr_addr_r0
  port [:vuad_ctl, :word_en_r0] => :vuad_ctl_word_en_r0
  port [:vuad_ctl, :wr_en_r0c0] => :wr_en_r0c0
  port [:vuad_ctl, :wr_en_r0c1] => :wr_en_r0c1
  port [:vuad_ctl, :mux1_h_sel_r0] => :vuad_ctl_mux1_h_sel_r0
  port [:vuad_ctl, :mux1_l_sel_r0] => :vuad_ctl_mux1_l_sel_r0
  port [:vuad_ctl, :mux2_sel_r0] => :mux2_sel_r0
  port [:vuad_ctl, :rd_en_r0] => :rd_en_r0
  port [:vuad_ctl, :rd_addr1_r1] => :vuad_ctl_rd_addr1_r1
  port [:vuad_ctl, :rd_addr2_r1] => :vuad_ctl_rd_addr2_r1
  port [:vuad_ctl, :rd_addr_sel_r1] => :rd_addr_sel_r1
  port [:vuad_ctl, :wr_addr_r1] => :vuad_ctl_wr_addr_r1
  port [:vuad_ctl, :word_en_r1] => :vuad_ctl_word_en_r1
  port [:vuad_ctl, :wr_en_r1c0] => :wr_en_r1c0
  port [:vuad_ctl, :wr_en_r1c1] => :wr_en_r1c1
  port [:vuad_ctl, :rd_en_r1] => :rd_en_r1
  port [:vuad_ctl, :rd_addr1_r2] => :vuad_ctl_rd_addr1_r2
  port [:vuad_ctl, :rd_addr2_r2] => :vuad_ctl_rd_addr2_r2
  port [:vuad_ctl, :rd_addr_sel_r2] => :rd_addr_sel_r2
  port [:vuad_ctl, :wr_addr_r2] => :vuad_ctl_wr_addr_r2
  port [:vuad_ctl, :word_en_r2] => :vuad_ctl_word_en_r2
  port [:vuad_ctl, :wr_en_r2c0] => :wr_en_r2c0
  port [:vuad_ctl, :wr_en_r2c1] => :wr_en_r2c1
  port [:vuad_ctl, :mux1_h_sel_r2] => :vuad_ctl_mux1_h_sel_r2
  port [:vuad_ctl, :mux1_l_sel_r2] => :vuad_ctl_mux1_l_sel_r2
  port [:vuad_ctl, :mux2_sel_r2] => :mux2_sel_r2
  port [:vuad_ctl, :rd_en_r2] => :rd_en_r2
  port [:vuad_ctl, :rd_addr1_r3] => :vuad_ctl_rd_addr1_r3
  port [:vuad_ctl, :rd_addr2_r3] => :vuad_ctl_rd_addr2_r3
  port [:vuad_ctl, :rd_addr_sel_r3] => :rd_addr_sel_r3
  port [:vuad_ctl, :wr_addr_r3] => :vuad_ctl_wr_addr_r3
  port [:vuad_ctl, :word_en_r3] => :vuad_ctl_word_en_r3
  port [:vuad_ctl, :wr_en_r3c0] => :wr_en_r3c0
  port [:vuad_ctl, :wr_en_r3c1] => :wr_en_r3c1
  port [:vuad_ctl, :rd_en_r3] => :rd_en_r3
  port [:vuad_ctl, :rd_addr1_r4] => :vuad_ctl_rd_addr1_r4
  port [:vuad_ctl, :rd_addr2_r4] => :vuad_ctl_rd_addr2_r4
  port [:vuad_ctl, :rd_addr_sel_r4] => :rd_addr_sel_r4
  port [:vuad_ctl, :wr_addr_r4] => :vuad_ctl_wr_addr_r4
  port [:vuad_ctl, :word_en_r4] => :vuad_ctl_word_en_r4
  port [:vuad_ctl, :wr_en_r4c0] => :wr_en_r4c0
  port [:vuad_ctl, :wr_en_r4c1] => :wr_en_r4c1
  port [:vuad_ctl, :mux1_h_sel_r4] => :vuad_ctl_mux1_h_sel_r4
  port [:vuad_ctl, :mux1_l_sel_r4] => :vuad_ctl_mux1_l_sel_r4
  port [:vuad_ctl, :mux2_sel_r4] => :mux2_sel_r4
  port [:vuad_ctl, :rd_en_r4] => :rd_en_r4
  port [:vuad_ctl, :rd_addr1_r5] => :vuad_ctl_rd_addr1_r5
  port [:vuad_ctl, :rd_addr2_r5] => :vuad_ctl_rd_addr2_r5
  port [:vuad_ctl, :rd_addr_sel_r5] => :rd_addr_sel_r5
  port [:vuad_ctl, :wr_addr_r5] => :vuad_ctl_wr_addr_r5
  port [:vuad_ctl, :word_en_r5] => :vuad_ctl_word_en_r5
  port [:vuad_ctl, :wr_en_r5c0] => :wr_en_r5c0
  port [:vuad_ctl, :wr_en_r5c1] => :wr_en_r5c1
  port [:vuad_ctl, :rd_en_r5] => :rd_en_r5
  port [:vuad_ctl, :rd_addr1_r6] => :vuad_ctl_rd_addr1_r6
  port [:vuad_ctl, :rd_addr2_r6] => :vuad_ctl_rd_addr2_r6
  port [:vuad_ctl, :rd_addr_sel_r6] => :rd_addr_sel_r6
  port [:vuad_ctl, :wr_addr_r6] => :vuad_ctl_wr_addr_r6
  port [:vuad_ctl, :word_en_r6] => :vuad_ctl_word_en_r6
  port [:vuad_ctl, :wr_en_r6c0] => :wr_en_r6c0
  port [:vuad_ctl, :wr_en_r6c1] => :wr_en_r6c1
  port [:vuad_ctl, :mux1_h_sel_r6] => :vuad_ctl_mux1_h_sel_r6
  port [:vuad_ctl, :mux1_l_sel_r6] => :vuad_ctl_mux1_l_sel_r6
  port [:vuad_ctl, :mux2_sel_r6] => :mux2_sel_r6
  port [:vuad_ctl, :rd_en_r6] => :rd_en_r6
  port [:vuad_ctl, :rd_addr1_r7] => :vuad_ctl_rd_addr1_r7
  port [:vuad_ctl, :rd_addr2_r7] => :vuad_ctl_rd_addr2_r7
  port [:vuad_ctl, :rd_addr_sel_r7] => :rd_addr_sel_r7
  port [:vuad_ctl, :wr_addr_r7] => :vuad_ctl_wr_addr_r7
  port [:vuad_ctl, :word_en_r7] => :vuad_ctl_word_en_r7
  port [:vuad_ctl, :wr_en_r7c0] => :wr_en_r7c0
  port [:vuad_ctl, :wr_en_r7c1] => :wr_en_r7c1
  port [:vuad_ctl, :rd_en_r7] => :rd_en_r7
  port [:vuad_ctl, :mux_sel] => :vuad_ctl_mux_sel
  port :arbdp_vuad_idx1_px2 => [:vuad_ctl, :rd_addr1]
  port :arbdp_vuad_idx2_px2 => [:vuad_ctl, :rd_addr2]
  port :arbctl_vuad_idx2_sel_px2_n => [:vuad_ctl, :rd_addr_sel]
  port :vuad_idx_c4 => [:vuad_ctl, :wr_addr]
  port :vuad_array_wr_en0_c4 => [:vuad_ctl, :wr_en0]
  port :vuad_array_wr_en1_c4 => [:vuad_ctl, :wr_en1]
  port :arbctl_vuad_acc_px2 => [:vuad_ctl, :array_rd_en]
  port :rclk => [:vuad_ctl, :rclk]
  port :scannet_100 => [:vuad_ctl, :si]
  port :scan_enable_0_buf_m => [:vuad_ctl, :se]
  port :sehold_0_buf_m => [:vuad_ctl, :sehold]

  instance :ic_row0, BwRDcm
  port [:ic_row0, :row_hit] => :ic_row0_row_hit
  port [:ic_row0, :rd_data0] => :ic_row0_rd_data0
  port [:ic_row0, :rd_data1] => :ic_row0_rd_data1
  port [:ic_row0, :rd_data2] => :ic_row0_rd_data2
  port [:ic_row0, :rd_data3] => :ic_row0_rd_data3
  port [:ic_row0, :so_0] => :scannet_47
  port [:ic_row0, :so_1] => :scannet_48
  port :ic_cam_en_row0 => [:ic_row0, :cam_en]
  port :ic_inv_mask_0145 => [:ic_row0, :inv_mask0]
  port :ic_inv_mask_0145 => [:ic_row0, :inv_mask1]
  port :ic_inv_mask_2367 => [:ic_row0, :inv_mask2]
  port :ic_inv_mask_2367 => [:ic_row0, :inv_mask3]
  port :scannet_46 => [:ic_row0, :si_0]
  port :scan_enable_0_buf_a => [:ic_row0, :se_0]
  port :scannet_47 => [:ic_row0, :si_1]
  port :scan_enable_0_buf_a => [:ic_row0, :se_1]
  port :sehold_0_buf_a => [:ic_row0, :sehold_0]
  port :sehold_0_buf_a => [:ic_row0, :sehold_1]
  port :rclk => [:ic_row0, :rclk]
  port :ic_rd_en_row0 => [:ic_row0, :rd_en]
  port :ic_rw_addr_0145 => [:ic_row0, :rw_addr0]
  port :ic_rw_addr_0145 => [:ic_row0, :rw_addr1]
  port :ic_rw_addr_2367 => [:ic_row0, :rw_addr2]
  port :ic_rw_addr_2367 => [:ic_row0, :rw_addr3]
  port :areset_l_0_buf_a => [:ic_row0, :rst_l_0]
  port :areset_l_0_buf_a => [:ic_row0, :rst_l_1]
  port :ic_warm_rst_0145 => [:ic_row0, :rst_warm_0]
  port :ic_warm_rst_2367 => [:ic_row0, :rst_warm_1]
  port :ic_wr_en_row0 => [:ic_row0, :wr_en]
  port :mem_write_disable_0_buf_a => [:ic_row0, :rst_tri_en_0]
  port :mem_write_disable_0_buf_a => [:ic_row0, :rst_tri_en_1]
  port :ic_wr_data04 => [:ic_row0, :wr_data0]
  port :ic_wr_data15 => [:ic_row0, :wr_data1]
  port :ic_wr_data26 => [:ic_row0, :wr_data2]
  port :ic_wr_data37 => [:ic_row0, :wr_data3]

  instance :ic_ctl_0145, SctagDirCtl
  port [:ic_ctl_0145, :so] => :scannet_42
  port [:ic_ctl_0145, :rd_data_en_c4] => :ic_ctl_0145_rd_data_en_c4
  port [:ic_ctl_0145, :wr_data_en_c4] => :ic_ctl_0145_wr_data_en_c4
  port [:ic_ctl_0145, :cam_en_c4] => :ic_ctl_0145_cam_en_c4
  port [:ic_ctl_0145, :rw_entry_c4] => :ic_ctl_0145_rw_entry_c4
  port [:ic_ctl_0145, :inval_mask_c4] => :ic_ctl_0145_inval_mask_c4
  port [:ic_ctl_0145, :warm_rst_c4] => :ic_warm_rst_0145
  port [:ic_ctl_0145, :rd_data_sel0_c5] => :ic_rd_data_sel_0
  port [:ic_ctl_0145, :rd_data_sel1_c5] => :ic_rd_data_sel_1
  port [:ic_ctl_0145, :rd_data_sel_right_c6] => :ic_rd_data_sel_15
  port [:ic_ctl_0145, :rd_data_sel_left_c6] => :ic_rd_data_sel_04
  port :ic_ctl_0145_lkup_en_c4_buf => [:ic_ctl_0145, :lkup_en_c4_buf]
  port :ic_inv_mask_c4_buf_row0 => [:ic_ctl_0145, :inval_mask_c4_buf]
  port :ic_ctl_0145_rw_dec_c4_buf => [:ic_ctl_0145, :rw_dec_c4_buf]
  port :ic_rd_en_c4_buf_row0 => [:ic_ctl_0145, :rd_en_c4_buf]
  port :ic_wr_en_c4_buf_row0 => [:ic_ctl_0145, :wr_en_c4_buf]
  port :ic_rw_entry_c4_buf_row0 => [:ic_ctl_0145, :rw_entry_c4_buf]
  port :ic_dir_clear_c4_buf_row0 => [:ic_ctl_0145, :dir_clear_c4_buf]
  port :rclk => [:ic_ctl_0145, :rclk]
  port :scannet_41 => [:ic_ctl_0145, :si]
  port :scan_enable_0_buf_a => [:ic_ctl_0145, :se]
  port :sehold_0_buf_a => [:ic_ctl_0145, :sehold]

  instance :ic_ctl_2367, SctagDirCtl
  port [:ic_ctl_2367, :so] => :scannet_45
  port [:ic_ctl_2367, :rd_data_en_c4] => :ic_ctl_2367_rd_data_en_c4
  port [:ic_ctl_2367, :wr_data_en_c4] => :ic_ctl_2367_wr_data_en_c4
  port [:ic_ctl_2367, :cam_en_c4] => :ic_ctl_2367_cam_en_c4
  port [:ic_ctl_2367, :rw_entry_c4] => :ic_ctl_2367_rw_entry_c4
  port [:ic_ctl_2367, :inval_mask_c4] => :ic_ctl_2367_inval_mask_c4
  port [:ic_ctl_2367, :warm_rst_c4] => :ic_warm_rst_2367
  port [:ic_ctl_2367, :rd_data_sel0_c5] => :ic_rd_data_sel_2
  port [:ic_ctl_2367, :rd_data_sel1_c5] => :ic_rd_data_sel_3
  port [:ic_ctl_2367, :rd_data_sel_right_c6] => :ic_rd_data_sel_37
  port [:ic_ctl_2367, :rd_data_sel_left_c6] => :ic_rd_data_sel_26
  port :ic_ctl_2367_lkup_en_c4_buf => [:ic_ctl_2367, :lkup_en_c4_buf]
  port :ic_inv_mask_c4_buf_row0 => [:ic_ctl_2367, :inval_mask_c4_buf]
  port :ic_ctl_2367_rw_dec_c4_buf => [:ic_ctl_2367, :rw_dec_c4_buf]
  port :ic_rd_en_c4_buf_row0 => [:ic_ctl_2367, :rd_en_c4_buf]
  port :ic_wr_en_c4_buf_row0 => [:ic_ctl_2367, :wr_en_c4_buf]
  port :ic_rw_entry_c4_buf_row0 => [:ic_ctl_2367, :rw_entry_c4_buf]
  port :ic_dir_clear_c4_buf_row0 => [:ic_ctl_2367, :dir_clear_c4_buf]
  port :rclk => [:ic_ctl_2367, :rclk]
  port :scannet_44 => [:ic_ctl_2367, :si]
  port :scan_enable_0_buf_a => [:ic_ctl_2367, :se]
  port :sehold_0_buf_a => [:ic_ctl_2367, :sehold]

  instance :ic_in_04, SctagDirIn
  port [:ic_in_04, :lkup_wr_data_c5] => :ic_in_04_lkup_wr_data_c5
  port [:ic_in_04, :rddata_out_c6] => :ic_in_04_rddata_out_c6
  port [:ic_in_04, :so] => :scannet_41
  port :ic_lkup_wr_data_c4_row0 => [:ic_in_04, :lkup_wr_data_c4]
  port :ic_rd_data04_row0 => [:ic_in_04, :rd_data1_out_c5]
  port :ic_rd_data04_row1 => [:ic_in_04, :rd_data2_out_c5]
  port :ic_rd_data_sel_0 => [:ic_in_04, :rd_enable1_c5]
  port :rclk => [:ic_in_04, :rclk]
  port :scannet_40 => [:ic_in_04, :si]
  port :scan_enable_0_buf_a => [:ic_in_04, :se]
  port :sehold_0_buf_a => [:ic_in_04, :sehold]

  instance :ic_in_15, SctagDirIn
  port [:ic_in_15, :lkup_wr_data_c5] => :ic_in_15_lkup_wr_data_c5
  port [:ic_in_15, :rddata_out_c6] => :ic_in_15_rddata_out_c6
  port [:ic_in_15, :so] => :scannet_43
  port :ic_lkup_wr_data_c4_row0 => [:ic_in_15, :lkup_wr_data_c4]
  port :ic_rd_data15_row0 => [:ic_in_15, :rd_data1_out_c5]
  port :ic_rd_data15_row1 => [:ic_in_15, :rd_data2_out_c5]
  port :ic_rd_data_sel_1 => [:ic_in_15, :rd_enable1_c5]
  port :rclk => [:ic_in_15, :rclk]
  port :scannet_42 => [:ic_in_15, :si]
  port :scan_enable_0_buf_a => [:ic_in_15, :se]
  port :sehold_0_buf_a => [:ic_in_15, :sehold]

  instance :ic_in_26, SctagDirIn
  port [:ic_in_26, :lkup_wr_data_c5] => :ic_in_26_lkup_wr_data_c5
  port [:ic_in_26, :rddata_out_c6] => :ic_in_26_rddata_out_c6
  port [:ic_in_26, :so] => :scannet_44
  port :ic_lkup_wr_data_c4_row0 => [:ic_in_26, :lkup_wr_data_c4]
  port :ic_rd_data26_row0 => [:ic_in_26, :rd_data1_out_c5]
  port :ic_rd_data26_row1 => [:ic_in_26, :rd_data2_out_c5]
  port :ic_rd_data_sel_2 => [:ic_in_26, :rd_enable1_c5]
  port :rclk => [:ic_in_26, :rclk]
  port :scannet_43 => [:ic_in_26, :si]
  port :scan_enable_0_buf_a => [:ic_in_26, :se]
  port :sehold_0_buf_a => [:ic_in_26, :sehold]

  instance :ic_in_37, SctagDirIn
  port [:ic_in_37, :lkup_wr_data_c5] => :ic_in_37_lkup_wr_data_c5
  port [:ic_in_37, :rddata_out_c6] => :ic_in_37_rddata_out_c6
  port [:ic_in_37, :so] => :scannet_46
  port :ic_lkup_wr_data_c4_row0 => [:ic_in_37, :lkup_wr_data_c4]
  port :ic_rd_data37_row0 => [:ic_in_37, :rd_data1_out_c5]
  port :ic_rd_data37_row1 => [:ic_in_37, :rd_data2_out_c5]
  port :ic_rd_data_sel_3 => [:ic_in_37, :rd_enable1_c5]
  port :rclk => [:ic_in_37, :rclk]
  port :scannet_45 => [:ic_in_37, :si]
  port :scan_enable_0_buf_a => [:ic_in_37, :se]
  port :sehold_0_buf_a => [:ic_in_37, :sehold]

  instance :ic_row1, BwRDcm
  port [:ic_row1, :row_hit] => :ic_row1_row_hit
  port [:ic_row1, :rd_data0] => :ic_row1_rd_data0
  port [:ic_row1, :rd_data1] => :ic_row1_rd_data1
  port [:ic_row1, :rd_data2] => :ic_row1_rd_data2
  port [:ic_row1, :rd_data3] => :ic_row1_rd_data3
  port [:ic_row1, :so_0] => :scannet_39
  port [:ic_row1, :so_1] => :scannet_40
  port :ic_cam_en_row1 => [:ic_row1, :cam_en]
  port :ic_inv_mask_0145 => [:ic_row1, :inv_mask0]
  port :ic_inv_mask_0145 => [:ic_row1, :inv_mask1]
  port :ic_inv_mask_2367 => [:ic_row1, :inv_mask2]
  port :ic_inv_mask_2367 => [:ic_row1, :inv_mask3]
  port :scannet_38 => [:ic_row1, :si_0]
  port :scan_enable_0_buf_a => [:ic_row1, :se_0]
  port :scannet_39 => [:ic_row1, :si_1]
  port :scan_enable_0_buf_a => [:ic_row1, :se_1]
  port :sehold_1_buf_a => [:ic_row1, :sehold_0]
  port :sehold_1_buf_a => [:ic_row1, :sehold_1]
  port :rclk => [:ic_row1, :rclk]
  port :ic_rd_en_row1 => [:ic_row1, :rd_en]
  port :ic_rw_addr_0145 => [:ic_row1, :rw_addr0]
  port :ic_rw_addr_0145 => [:ic_row1, :rw_addr1]
  port :ic_rw_addr_2367 => [:ic_row1, :rw_addr2]
  port :ic_rw_addr_2367 => [:ic_row1, :rw_addr3]
  port :areset_l_0_buf_a => [:ic_row1, :rst_l_0]
  port :areset_l_0_buf_a => [:ic_row1, :rst_l_1]
  port :ic_warm_rst_0145 => [:ic_row1, :rst_warm_0]
  port :ic_warm_rst_2367 => [:ic_row1, :rst_warm_1]
  port :ic_wr_en_row1 => [:ic_row1, :wr_en]
  port :mem_write_disable_0_buf_a => [:ic_row1, :rst_tri_en_0]
  port :mem_write_disable_0_buf_a => [:ic_row1, :rst_tri_en_1]
  port :ic_wr_data04 => [:ic_row1, :wr_data0]
  port :ic_wr_data15 => [:ic_row1, :wr_data1]
  port :ic_wr_data26 => [:ic_row1, :wr_data2]
  port :ic_wr_data37 => [:ic_row1, :wr_data3]

  instance :out_col0, SctagDirOut
  port [:out_col0, :so] => :scannet_35
  port [:out_col0, :parity_vld] => :out_col0_parity_vld
  port :ic_rddata_out_04 => [:out_col0, :rddata_out_c6_top]
  port :ic_rddata_out_8c => [:out_col0, :rddata_out_c6_bottom]
  port :ic_rd_data_sel_04 => [:out_col0, :rd_data_sel_c6_top]
  port :ic_rd_data_sel_8c => [:out_col0, :rd_data_sel_c6_bottom]
  port :out_col0_parity_vld_in => [:out_col0, :parity_vld_in]
  port :rclk => [:out_col0, :rclk]
  port :scannet_34 => [:out_col0, :si]
  port :scan_enable_1_buf_b => [:out_col0, :se]

  instance :out_col1, SctagDirOut
  port [:out_col1, :so] => :scannet_36
  port [:out_col1, :parity_vld] => :out_col1_parity_vld
  port :ic_rddata_out_15 => [:out_col1, :rddata_out_c6_top]
  port :ic_rddata_out_9d => [:out_col1, :rddata_out_c6_bottom]
  port :ic_rd_data_sel_15 => [:out_col1, :rd_data_sel_c6_top]
  port :ic_rd_data_sel_9d => [:out_col1, :rd_data_sel_c6_bottom]
  port :out_col1_parity_vld_in => [:out_col1, :parity_vld_in]
  port :rclk => [:out_col1, :rclk]
  port :scannet_35 => [:out_col1, :si]
  port :scan_enable_1_buf_b => [:out_col1, :se]

  instance :out_col2, SctagDirOut
  port [:out_col2, :so] => :scannet_37
  port [:out_col2, :parity_vld] => :out_col2_parity_vld
  port :ic_rddata_out_26 => [:out_col2, :rddata_out_c6_top]
  port :ic_rddata_out_ae => [:out_col2, :rddata_out_c6_bottom]
  port :ic_rd_data_sel_26 => [:out_col2, :rd_data_sel_c6_top]
  port :ic_rd_data_sel_ae => [:out_col2, :rd_data_sel_c6_bottom]
  port :out_col2_parity_vld_in => [:out_col2, :parity_vld_in]
  port :rclk => [:out_col2, :rclk]
  port :scannet_36 => [:out_col2, :si]
  port :scan_enable_1_buf_b => [:out_col2, :se]

  instance :out_col3, SctagDirOut
  port [:out_col3, :parity_vld_out] => :out_col3_parity_vld_out
  port [:out_col3, :so] => :scannet_38
  port [:out_col3, :parity_vld] => :out_col3_parity_vld
  port :ic_rddata_out_37 => [:out_col3, :rddata_out_c6_top]
  port :ic_rddata_out_bf => [:out_col3, :rddata_out_c6_bottom]
  port :ic_rd_data_sel_37 => [:out_col3, :rd_data_sel_c6_top]
  port :ic_rd_data_sel_bf => [:out_col3, :rd_data_sel_c6_bottom]
  port :ic_parity_in => [:out_col3, :parity_vld_in]
  port :rclk => [:out_col3, :rclk]
  port :scannet_37 => [:out_col3, :si]
  port :scan_enable_1_buf_b => [:out_col3, :se]

  instance :ic_buf_row0, SctagDirlBuf
  port [:ic_buf_row0, :lkup_en_c4_buf] => :ic_buf_row0_lkup_en_c4_buf
  port [:ic_buf_row0, :inval_mask_c4_buf] => :ic_buf_row0_inval_mask_c4_buf
  port [:ic_buf_row0, :rw_dec_c4_buf] => :ic_buf_row0_rw_dec_c4_buf
  port [:ic_buf_row0, :rd_en_c4_buf] => :ic_rd_en_c4_buf_row0
  port [:ic_buf_row0, :wr_en_c4_buf] => :ic_wr_en_c4_buf_row0
  port [:ic_buf_row0, :rw_entry_c4_buf] => :ic_buf_row0_rw_entry_c4_buf
  port [:ic_buf_row0, :lkup_wr_data_c4_buf] => :ic_buf_row0_lkup_wr_data_c4_buf
  port [:ic_buf_row0, :dir_clear_c4_buf] => :ic_dir_clear_c4_buf_row0
  port :ic_rd_en_c4 => [:ic_buf_row0, :rd_en_c4]
  port :ic_wr_en_c4 => [:ic_buf_row0, :wr_en_c4]
  port :inval_mask_icd_c4 => [:ic_buf_row0, :inval_mask_c4]
  port :ic_buf_row0_rw_row_en_c4 => [:ic_buf_row0, :rw_row_en_c4]
  port :ic_rdwr_panel_dec_c4 => [:ic_buf_row0, :rw_panel_en_c4]
  port :wr_ic_dir_entry_c4 => [:ic_buf_row0, :rw_entry_c4]
  port :ic_buf_row0_lkup_row_en_c4 => [:ic_buf_row0, :lkup_row_en_c4]
  port :ic_lkup_panel_dec_c4 => [:ic_buf_row0, :lkup_panel_en_c4]
  port :lkup_wr_data_up_buf => [:ic_buf_row0, :lkup_wr_data_c4]
  port :ic_dir_clear_c4 => [:ic_buf_row0, :dir_clear_c4]

  instance :ic_buf_row1, SctagDirlBuf
  port [:ic_buf_row1, :lkup_en_c4_buf] => :ic_buf_row1_lkup_en_c4_buf
  port [:ic_buf_row1, :inval_mask_c4_buf] => :ic_buf_row1_inval_mask_c4_buf
  port [:ic_buf_row1, :rw_dec_c4_buf] => :ic_buf_row1_rw_dec_c4_buf
  port [:ic_buf_row1, :rd_en_c4_buf] => :ic_rd_en_c4_buf_row2
  port [:ic_buf_row1, :wr_en_c4_buf] => :ic_wr_en_c4_buf_row2
  port [:ic_buf_row1, :rw_entry_c4_buf] => :ic_buf_row1_rw_entry_c4_buf
  port [:ic_buf_row1, :lkup_wr_data_c4_buf] => :ic_buf_row1_lkup_wr_data_c4_buf
  port [:ic_buf_row1, :dir_clear_c4_buf] => :ic_dir_clear_c4_buf_row2
  port :ic_rd_en_c4 => [:ic_buf_row1, :rd_en_c4]
  port :ic_wr_en_c4 => [:ic_buf_row1, :wr_en_c4]
  port :inval_mask_icd_c4 => [:ic_buf_row1, :inval_mask_c4]
  port :ic_buf_row1_rw_row_en_c4 => [:ic_buf_row1, :rw_row_en_c4]
  port :ic_rdwr_panel_dec_c4 => [:ic_buf_row1, :rw_panel_en_c4]
  port :wr_ic_dir_entry_c4 => [:ic_buf_row1, :rw_entry_c4]
  port :ic_buf_row1_lkup_row_en_c4 => [:ic_buf_row1, :lkup_row_en_c4]
  port :ic_lkup_panel_dec_c4 => [:ic_buf_row1, :lkup_panel_en_c4]
  port :lkup_wr_data_up_buf => [:ic_buf_row1, :lkup_wr_data_c4]
  port :ic_dir_clear_c4 => [:ic_buf_row1, :dir_clear_c4]

  instance :ic_row2, BwRDcm
  port [:ic_row2, :row_hit] => :ic_row2_row_hit
  port [:ic_row2, :rd_data0] => :ic_row2_rd_data0
  port [:ic_row2, :rd_data1] => :ic_row2_rd_data1
  port [:ic_row2, :rd_data2] => :ic_row2_rd_data2
  port [:ic_row2, :rd_data3] => :ic_row2_rd_data3
  port [:ic_row2, :so_0] => :scannet_33
  port [:ic_row2, :so_1] => :scannet_34
  port :ic_cam_en_row2 => [:ic_row2, :cam_en]
  port :ic_inv_mask_89cd => [:ic_row2, :inv_mask0]
  port :ic_inv_mask_89cd => [:ic_row2, :inv_mask1]
  port :ic_inv_mask_abef => [:ic_row2, :inv_mask2]
  port :ic_inv_mask_abef => [:ic_row2, :inv_mask3]
  port :scannet_32 => [:ic_row2, :si_0]
  port :scan_enable_0_buf_b => [:ic_row2, :se_0]
  port :scannet_33 => [:ic_row2, :si_1]
  port :scan_enable_0_buf_b => [:ic_row2, :se_1]
  port :sehold_0_buf_b => [:ic_row2, :sehold_0]
  port :sehold_0_buf_b => [:ic_row2, :sehold_1]
  port :rclk => [:ic_row2, :rclk]
  port :ic_rd_en_row2 => [:ic_row2, :rd_en]
  port :ic_rw_addr_89cd => [:ic_row2, :rw_addr0]
  port :ic_rw_addr_89cd => [:ic_row2, :rw_addr1]
  port :ic_rw_addr_abef => [:ic_row2, :rw_addr2]
  port :ic_rw_addr_abef => [:ic_row2, :rw_addr3]
  port :areset_l_0_buf_b => [:ic_row2, :rst_l_0]
  port :areset_l_0_buf_b => [:ic_row2, :rst_l_1]
  port :ic_warm_rst_89cd => [:ic_row2, :rst_warm_0]
  port :ic_warm_rst_abef => [:ic_row2, :rst_warm_1]
  port :ic_wr_en_row2 => [:ic_row2, :wr_en]
  port :mem_write_disable_0_buf_b => [:ic_row2, :rst_tri_en_0]
  port :mem_write_disable_0_buf_b => [:ic_row2, :rst_tri_en_1]
  port :ic_wr_data8c => [:ic_row2, :wr_data0]
  port :ic_wr_data9d => [:ic_row2, :wr_data1]
  port :ic_wr_dataae => [:ic_row2, :wr_data2]
  port :ic_wr_databf => [:ic_row2, :wr_data3]

  instance :ic_ctl_89cd, SctagDirCtl
  port [:ic_ctl_89cd, :so] => :scannet_28
  port [:ic_ctl_89cd, :rd_data_en_c4] => :ic_ctl_89cd_rd_data_en_c4
  port [:ic_ctl_89cd, :wr_data_en_c4] => :ic_ctl_89cd_wr_data_en_c4
  port [:ic_ctl_89cd, :cam_en_c4] => :ic_ctl_89cd_cam_en_c4
  port [:ic_ctl_89cd, :rw_entry_c4] => :ic_ctl_89cd_rw_entry_c4
  port [:ic_ctl_89cd, :inval_mask_c4] => :ic_ctl_89cd_inval_mask_c4
  port [:ic_ctl_89cd, :warm_rst_c4] => :ic_warm_rst_89cd
  port [:ic_ctl_89cd, :rd_data_sel0_c5] => :ic_rd_data_sel_8
  port [:ic_ctl_89cd, :rd_data_sel1_c5] => :ic_rd_data_sel_9
  port [:ic_ctl_89cd, :rd_data_sel_right_c6] => :ic_rd_data_sel_9d
  port [:ic_ctl_89cd, :rd_data_sel_left_c6] => :ic_rd_data_sel_8c
  port :ic_ctl_89cd_lkup_en_c4_buf => [:ic_ctl_89cd, :lkup_en_c4_buf]
  port :ic_inv_mask_c4_buf_row2 => [:ic_ctl_89cd, :inval_mask_c4_buf]
  port :ic_ctl_89cd_rw_dec_c4_buf => [:ic_ctl_89cd, :rw_dec_c4_buf]
  port :ic_rd_en_c4_buf_row2 => [:ic_ctl_89cd, :rd_en_c4_buf]
  port :ic_wr_en_c4_buf_row2 => [:ic_ctl_89cd, :wr_en_c4_buf]
  port :ic_rw_entry_c4_buf_row2 => [:ic_ctl_89cd, :rw_entry_c4_buf]
  port :ic_dir_clear_c4_buf_row2 => [:ic_ctl_89cd, :dir_clear_c4_buf]
  port :rclk => [:ic_ctl_89cd, :rclk]
  port :scannet_27 => [:ic_ctl_89cd, :si]
  port :scan_enable_0_buf_b => [:ic_ctl_89cd, :se]
  port :sehold_0_buf_b => [:ic_ctl_89cd, :sehold]

  instance :ic_ctl_abef, SctagDirCtl
  port [:ic_ctl_abef, :so] => :scannet_31
  port [:ic_ctl_abef, :rd_data_en_c4] => :ic_ctl_abef_rd_data_en_c4
  port [:ic_ctl_abef, :wr_data_en_c4] => :ic_ctl_abef_wr_data_en_c4
  port [:ic_ctl_abef, :cam_en_c4] => :ic_ctl_abef_cam_en_c4
  port [:ic_ctl_abef, :rw_entry_c4] => :ic_ctl_abef_rw_entry_c4
  port [:ic_ctl_abef, :inval_mask_c4] => :ic_ctl_abef_inval_mask_c4
  port [:ic_ctl_abef, :warm_rst_c4] => :ic_warm_rst_abef
  port [:ic_ctl_abef, :rd_data_sel0_c5] => :ic_rd_data_sel_a
  port [:ic_ctl_abef, :rd_data_sel1_c5] => :ic_rd_data_sel_b
  port [:ic_ctl_abef, :rd_data_sel_right_c6] => :ic_rd_data_sel_bf
  port [:ic_ctl_abef, :rd_data_sel_left_c6] => :ic_rd_data_sel_ae
  port :ic_ctl_abef_lkup_en_c4_buf => [:ic_ctl_abef, :lkup_en_c4_buf]
  port :ic_inv_mask_c4_buf_row2 => [:ic_ctl_abef, :inval_mask_c4_buf]
  port :ic_ctl_abef_rw_dec_c4_buf => [:ic_ctl_abef, :rw_dec_c4_buf]
  port :ic_rd_en_c4_buf_row2 => [:ic_ctl_abef, :rd_en_c4_buf]
  port :ic_wr_en_c4_buf_row2 => [:ic_ctl_abef, :wr_en_c4_buf]
  port :ic_rw_entry_c4_buf_row2 => [:ic_ctl_abef, :rw_entry_c4_buf]
  port :ic_dir_clear_c4_buf_row2 => [:ic_ctl_abef, :dir_clear_c4_buf]
  port :rclk => [:ic_ctl_abef, :rclk]
  port :scannet_30 => [:ic_ctl_abef, :si]
  port :scan_enable_0_buf_b => [:ic_ctl_abef, :se]
  port :sehold_0_buf_b => [:ic_ctl_abef, :sehold]

  instance :ic_in_8c, SctagDirIn
  port [:ic_in_8c, :lkup_wr_data_c5] => :ic_in_8c_lkup_wr_data_c5
  port [:ic_in_8c, :rddata_out_c6] => :ic_in_8c_rddata_out_c6
  port [:ic_in_8c, :so] => :scannet_27
  port :ic_lkup_wr_data_c4_row2 => [:ic_in_8c, :lkup_wr_data_c4]
  port :ic_rd_data8c_row2 => [:ic_in_8c, :rd_data1_out_c5]
  port :ic_rd_data8c_row3 => [:ic_in_8c, :rd_data2_out_c5]
  port :ic_rd_data_sel_8 => [:ic_in_8c, :rd_enable1_c5]
  port :rclk => [:ic_in_8c, :rclk]
  port :scannet_26 => [:ic_in_8c, :si]
  port :scan_enable_0_buf_b => [:ic_in_8c, :se]
  port :sehold_0_buf_b => [:ic_in_8c, :sehold]

  instance :ic_in_9d, SctagDirIn
  port [:ic_in_9d, :lkup_wr_data_c5] => :ic_in_9d_lkup_wr_data_c5
  port [:ic_in_9d, :rddata_out_c6] => :ic_in_9d_rddata_out_c6
  port [:ic_in_9d, :so] => :scannet_29
  port :ic_lkup_wr_data_c4_row2 => [:ic_in_9d, :lkup_wr_data_c4]
  port :ic_rd_data9d_row2 => [:ic_in_9d, :rd_data1_out_c5]
  port :ic_rd_data9d_row3 => [:ic_in_9d, :rd_data2_out_c5]
  port :ic_rd_data_sel_9 => [:ic_in_9d, :rd_enable1_c5]
  port :rclk => [:ic_in_9d, :rclk]
  port :scannet_28 => [:ic_in_9d, :si]
  port :scan_enable_0_buf_b => [:ic_in_9d, :se]
  port :sehold_0_buf_b => [:ic_in_9d, :sehold]

  instance :ic_in_ae, SctagDirIn
  port [:ic_in_ae, :lkup_wr_data_c5] => :ic_in_ae_lkup_wr_data_c5
  port [:ic_in_ae, :rddata_out_c6] => :ic_in_ae_rddata_out_c6
  port [:ic_in_ae, :so] => :scannet_30
  port :ic_lkup_wr_data_c4_row2 => [:ic_in_ae, :lkup_wr_data_c4]
  port :ic_rd_dataae_row2 => [:ic_in_ae, :rd_data1_out_c5]
  port :ic_rd_dataae_row3 => [:ic_in_ae, :rd_data2_out_c5]
  port :ic_rd_data_sel_a => [:ic_in_ae, :rd_enable1_c5]
  port :rclk => [:ic_in_ae, :rclk]
  port :scannet_29 => [:ic_in_ae, :si]
  port :scan_enable_0_buf_b => [:ic_in_ae, :se]
  port :sehold_0_buf_b => [:ic_in_ae, :sehold]

  instance :ic_in_bf, SctagDirIn
  port [:ic_in_bf, :lkup_wr_data_c5] => :ic_in_bf_lkup_wr_data_c5
  port [:ic_in_bf, :rddata_out_c6] => :ic_in_bf_rddata_out_c6
  port [:ic_in_bf, :so] => :scannet_32
  port :ic_lkup_wr_data_c4_row2 => [:ic_in_bf, :lkup_wr_data_c4]
  port :ic_rd_databf_row2 => [:ic_in_bf, :rd_data1_out_c5]
  port :ic_rd_databf_row3 => [:ic_in_bf, :rd_data2_out_c5]
  port :ic_rd_data_sel_b => [:ic_in_bf, :rd_enable1_c5]
  port :rclk => [:ic_in_bf, :rclk]
  port :scannet_31 => [:ic_in_bf, :si]
  port :scan_enable_0_buf_b => [:ic_in_bf, :se]
  port :sehold_0_buf_b => [:ic_in_bf, :sehold]

  instance :ic_row3, BwRDcm
  port [:ic_row3, :row_hit] => :ic_row3_row_hit
  port [:ic_row3, :rd_data0] => :ic_row3_rd_data0
  port [:ic_row3, :rd_data1] => :ic_row3_rd_data1
  port [:ic_row3, :rd_data2] => :ic_row3_rd_data2
  port [:ic_row3, :rd_data3] => :ic_row3_rd_data3
  port [:ic_row3, :so_0] => :scannet_25
  port [:ic_row3, :so_1] => :scannet_26
  port :ic_cam_en_row3 => [:ic_row3, :cam_en]
  port :ic_inv_mask_89cd => [:ic_row3, :inv_mask0]
  port :ic_inv_mask_89cd => [:ic_row3, :inv_mask1]
  port :ic_inv_mask_abef => [:ic_row3, :inv_mask2]
  port :ic_inv_mask_abef => [:ic_row3, :inv_mask3]
  port :scannet_24 => [:ic_row3, :si_0]
  port :scan_enable_0_buf_b => [:ic_row3, :se_0]
  port :scannet_25 => [:ic_row3, :si_1]
  port :scan_enable_0_buf_b => [:ic_row3, :se_1]
  port :sehold_1_buf_b => [:ic_row3, :sehold_0]
  port :sehold_1_buf_b => [:ic_row3, :sehold_1]
  port :rclk => [:ic_row3, :rclk]
  port :ic_rd_en_row3 => [:ic_row3, :rd_en]
  port :ic_rw_addr_89cd => [:ic_row3, :rw_addr0]
  port :ic_rw_addr_89cd => [:ic_row3, :rw_addr1]
  port :ic_rw_addr_abef => [:ic_row3, :rw_addr2]
  port :ic_rw_addr_abef => [:ic_row3, :rw_addr3]
  port :areset_l_0_buf_b => [:ic_row3, :rst_l_0]
  port :areset_l_0_buf_b => [:ic_row3, :rst_l_1]
  port :ic_warm_rst_89cd => [:ic_row3, :rst_warm_0]
  port :ic_warm_rst_abef => [:ic_row3, :rst_warm_1]
  port :ic_wr_en_row3 => [:ic_row3, :wr_en]
  port :mem_write_disable_0_buf_b => [:ic_row3, :rst_tri_en_0]
  port :mem_write_disable_0_buf_b => [:ic_row3, :rst_tri_en_1]
  port :ic_wr_data8c => [:ic_row3, :wr_data0]
  port :ic_wr_data9d => [:ic_row3, :wr_data1]
  port :ic_wr_dataae => [:ic_row3, :wr_data2]
  port :ic_wr_databf => [:ic_row3, :wr_data3]

  instance :dc_row0, BwRDcm
  port [:dc_row0, :row_hit] => :dc_row0_row_hit
  port [:dc_row0, :rd_data0] => :dc_row0_rd_data0
  port [:dc_row0, :rd_data1] => :dc_row0_rd_data1
  port [:dc_row0, :rd_data2] => :dc_row0_rd_data2
  port [:dc_row0, :rd_data3] => :dc_row0_rd_data3
  port [:dc_row0, :so_0] => :scannet_23
  port [:dc_row0, :so_1] => :scannet_24
  port :dc_cam_en_row0 => [:dc_row0, :cam_en]
  port :dc_inv_mask_0145 => [:dc_row0, :inv_mask0]
  port :dc_inv_mask_0145 => [:dc_row0, :inv_mask1]
  port :dc_inv_mask_2367 => [:dc_row0, :inv_mask2]
  port :dc_inv_mask_2367 => [:dc_row0, :inv_mask3]
  port :scannet_22 => [:dc_row0, :si_0]
  port :scan_enable_0_buf_c => [:dc_row0, :se_0]
  port :scannet_23 => [:dc_row0, :si_1]
  port :scan_enable_0_buf_c => [:dc_row0, :se_1]
  port :sehold_0_buf_c => [:dc_row0, :sehold_0]
  port :sehold_0_buf_c => [:dc_row0, :sehold_1]
  port :rclk => [:dc_row0, :rclk]
  port :dc_rd_en_row0 => [:dc_row0, :rd_en]
  port :dc_rw_addr_0145 => [:dc_row0, :rw_addr0]
  port :dc_rw_addr_0145 => [:dc_row0, :rw_addr1]
  port :dc_rw_addr_2367 => [:dc_row0, :rw_addr2]
  port :dc_rw_addr_2367 => [:dc_row0, :rw_addr3]
  port :areset_l_0_buf_c => [:dc_row0, :rst_l_0]
  port :areset_l_0_buf_c => [:dc_row0, :rst_l_1]
  port :dc_warm_rst_0145 => [:dc_row0, :rst_warm_0]
  port :dc_warm_rst_2367 => [:dc_row0, :rst_warm_1]
  port :dc_wr_en_row0 => [:dc_row0, :wr_en]
  port :mem_write_disable_0_buf_c => [:dc_row0, :rst_tri_en_0]
  port :mem_write_disable_0_buf_c => [:dc_row0, :rst_tri_en_1]
  port :dc_wr_data04 => [:dc_row0, :wr_data0]
  port :dc_wr_data15 => [:dc_row0, :wr_data1]
  port :dc_wr_data26 => [:dc_row0, :wr_data2]
  port :dc_wr_data37 => [:dc_row0, :wr_data3]

  instance :dc_ctl_0145, SctagDirCtl
  port [:dc_ctl_0145, :so] => :scannet_18
  port [:dc_ctl_0145, :rd_data_en_c4] => :dc_ctl_0145_rd_data_en_c4
  port [:dc_ctl_0145, :wr_data_en_c4] => :dc_ctl_0145_wr_data_en_c4
  port [:dc_ctl_0145, :cam_en_c4] => :dc_ctl_0145_cam_en_c4
  port [:dc_ctl_0145, :rw_entry_c4] => :dc_ctl_0145_rw_entry_c4
  port [:dc_ctl_0145, :inval_mask_c4] => :dc_ctl_0145_inval_mask_c4
  port [:dc_ctl_0145, :warm_rst_c4] => :dc_warm_rst_0145
  port [:dc_ctl_0145, :rd_data_sel0_c5] => :dc_rd_data_sel_0
  port [:dc_ctl_0145, :rd_data_sel1_c5] => :dc_rd_data_sel_1
  port [:dc_ctl_0145, :rd_data_sel_right_c6] => :dc_rd_data_sel_15
  port [:dc_ctl_0145, :rd_data_sel_left_c6] => :dc_rd_data_sel_04
  port :dc_ctl_0145_lkup_en_c4_buf => [:dc_ctl_0145, :lkup_en_c4_buf]
  port :dc_inv_mask_c4_buf_row0 => [:dc_ctl_0145, :inval_mask_c4_buf]
  port :dc_ctl_0145_rw_dec_c4_buf => [:dc_ctl_0145, :rw_dec_c4_buf]
  port :dc_rd_en_c4_buf_row0 => [:dc_ctl_0145, :rd_en_c4_buf]
  port :dc_wr_en_c4_buf_row0 => [:dc_ctl_0145, :wr_en_c4_buf]
  port :dc_rw_entry_c4_buf_row0 => [:dc_ctl_0145, :rw_entry_c4_buf]
  port :dc_dir_clear_c4_buf_row0 => [:dc_ctl_0145, :dir_clear_c4_buf]
  port :rclk => [:dc_ctl_0145, :rclk]
  port :scannet_17 => [:dc_ctl_0145, :si]
  port :scan_enable_0_buf_c => [:dc_ctl_0145, :se]
  port :sehold_0_buf_c => [:dc_ctl_0145, :sehold]

  instance :dc_ctl_2367, SctagDirCtl
  port [:dc_ctl_2367, :so] => :scannet_21
  port [:dc_ctl_2367, :rd_data_en_c4] => :dc_ctl_2367_rd_data_en_c4
  port [:dc_ctl_2367, :wr_data_en_c4] => :dc_ctl_2367_wr_data_en_c4
  port [:dc_ctl_2367, :cam_en_c4] => :dc_ctl_2367_cam_en_c4
  port [:dc_ctl_2367, :rw_entry_c4] => :dc_ctl_2367_rw_entry_c4
  port [:dc_ctl_2367, :inval_mask_c4] => :dc_ctl_2367_inval_mask_c4
  port [:dc_ctl_2367, :warm_rst_c4] => :dc_warm_rst_2367
  port [:dc_ctl_2367, :rd_data_sel0_c5] => :dc_rd_data_sel_2
  port [:dc_ctl_2367, :rd_data_sel1_c5] => :dc_rd_data_sel_3
  port [:dc_ctl_2367, :rd_data_sel_right_c6] => :dc_rd_data_sel_37
  port [:dc_ctl_2367, :rd_data_sel_left_c6] => :dc_rd_data_sel_26
  port :dc_ctl_2367_lkup_en_c4_buf => [:dc_ctl_2367, :lkup_en_c4_buf]
  port :dc_inv_mask_c4_buf_row0 => [:dc_ctl_2367, :inval_mask_c4_buf]
  port :dc_ctl_2367_rw_dec_c4_buf => [:dc_ctl_2367, :rw_dec_c4_buf]
  port :dc_rd_en_c4_buf_row0 => [:dc_ctl_2367, :rd_en_c4_buf]
  port :dc_wr_en_c4_buf_row0 => [:dc_ctl_2367, :wr_en_c4_buf]
  port :dc_rw_entry_c4_buf_row0 => [:dc_ctl_2367, :rw_entry_c4_buf]
  port :dc_dir_clear_c4_buf_row0 => [:dc_ctl_2367, :dir_clear_c4_buf]
  port :rclk => [:dc_ctl_2367, :rclk]
  port :scannet_20 => [:dc_ctl_2367, :si]
  port :scan_enable_0_buf_c => [:dc_ctl_2367, :se]
  port :sehold_0_buf_c => [:dc_ctl_2367, :sehold]

  instance :dc_in_04, SctagDirIn
  port [:dc_in_04, :lkup_wr_data_c5] => :dc_in_04_lkup_wr_data_c5
  port [:dc_in_04, :rddata_out_c6] => :dc_in_04_rddata_out_c6
  port [:dc_in_04, :so] => :scannet_17
  port :dc_lkup_wr_data_c4_row0 => [:dc_in_04, :lkup_wr_data_c4]
  port :dc_rd_data04_row0 => [:dc_in_04, :rd_data1_out_c5]
  port :dc_rd_data04_row1 => [:dc_in_04, :rd_data2_out_c5]
  port :dc_rd_data_sel_0 => [:dc_in_04, :rd_enable1_c5]
  port :rclk => [:dc_in_04, :rclk]
  port :scannet_16 => [:dc_in_04, :si]
  port :scan_enable_0_buf_c => [:dc_in_04, :se]
  port :sehold_0_buf_c => [:dc_in_04, :sehold]

  instance :dc_in_15, SctagDirIn
  port [:dc_in_15, :lkup_wr_data_c5] => :dc_in_15_lkup_wr_data_c5
  port [:dc_in_15, :rddata_out_c6] => :dc_in_15_rddata_out_c6
  port [:dc_in_15, :so] => :scannet_19
  port :dc_lkup_wr_data_c4_row0 => [:dc_in_15, :lkup_wr_data_c4]
  port :dc_rd_data15_row0 => [:dc_in_15, :rd_data1_out_c5]
  port :dc_rd_data15_row1 => [:dc_in_15, :rd_data2_out_c5]
  port :dc_rd_data_sel_1 => [:dc_in_15, :rd_enable1_c5]
  port :rclk => [:dc_in_15, :rclk]
  port :scannet_18 => [:dc_in_15, :si]
  port :scan_enable_0_buf_c => [:dc_in_15, :se]
  port :sehold_0_buf_c => [:dc_in_15, :sehold]

  instance :dc_in_26, SctagDirIn
  port [:dc_in_26, :lkup_wr_data_c5] => :dc_in_26_lkup_wr_data_c5
  port [:dc_in_26, :rddata_out_c6] => :dc_in_26_rddata_out_c6
  port [:dc_in_26, :so] => :scannet_20
  port :dc_lkup_wr_data_c4_row0 => [:dc_in_26, :lkup_wr_data_c4]
  port :dc_rd_data26_row0 => [:dc_in_26, :rd_data1_out_c5]
  port :dc_rd_data26_row1 => [:dc_in_26, :rd_data2_out_c5]
  port :dc_rd_data_sel_2 => [:dc_in_26, :rd_enable1_c5]
  port :rclk => [:dc_in_26, :rclk]
  port :scannet_19 => [:dc_in_26, :si]
  port :scan_enable_0_buf_c => [:dc_in_26, :se]
  port :sehold_0_buf_c => [:dc_in_26, :sehold]

  instance :dc_in_37, SctagDirIn
  port [:dc_in_37, :lkup_wr_data_c5] => :dc_in_37_lkup_wr_data_c5
  port [:dc_in_37, :rddata_out_c6] => :dc_in_37_rddata_out_c6
  port [:dc_in_37, :so] => :scannet_22
  port :dc_lkup_wr_data_c4_row0 => [:dc_in_37, :lkup_wr_data_c4]
  port :dc_rd_data37_row0 => [:dc_in_37, :rd_data1_out_c5]
  port :dc_rd_data37_row1 => [:dc_in_37, :rd_data2_out_c5]
  port :dc_rd_data_sel_3 => [:dc_in_37, :rd_enable1_c5]
  port :rclk => [:dc_in_37, :rclk]
  port :scannet_21 => [:dc_in_37, :si]
  port :scan_enable_0_buf_c => [:dc_in_37, :se]
  port :sehold_0_buf_c => [:dc_in_37, :sehold]

  instance :dc_row1, BwRDcm
  port [:dc_row1, :row_hit] => :dc_row1_row_hit
  port [:dc_row1, :rd_data0] => :dc_row1_rd_data0
  port [:dc_row1, :rd_data1] => :dc_row1_rd_data1
  port [:dc_row1, :rd_data2] => :dc_row1_rd_data2
  port [:dc_row1, :rd_data3] => :dc_row1_rd_data3
  port [:dc_row1, :so_0] => :scannet_15
  port [:dc_row1, :so_1] => :scannet_16
  port :dc_cam_en_row1 => [:dc_row1, :cam_en]
  port :dc_inv_mask_0145 => [:dc_row1, :inv_mask0]
  port :dc_inv_mask_0145 => [:dc_row1, :inv_mask1]
  port :dc_inv_mask_2367 => [:dc_row1, :inv_mask2]
  port :dc_inv_mask_2367 => [:dc_row1, :inv_mask3]
  port :scannet_14 => [:dc_row1, :si_0]
  port :scan_enable_0_buf_c => [:dc_row1, :se_0]
  port :scannet_15 => [:dc_row1, :si_1]
  port :scan_enable_0_buf_c => [:dc_row1, :se_1]
  port :sehold_1_buf_c => [:dc_row1, :sehold_0]
  port :sehold_1_buf_c => [:dc_row1, :sehold_1]
  port :rclk => [:dc_row1, :rclk]
  port :dc_rd_en_row1 => [:dc_row1, :rd_en]
  port :dc_rw_addr_0145 => [:dc_row1, :rw_addr0]
  port :dc_rw_addr_0145 => [:dc_row1, :rw_addr1]
  port :dc_rw_addr_2367 => [:dc_row1, :rw_addr2]
  port :dc_rw_addr_2367 => [:dc_row1, :rw_addr3]
  port :areset_l_0_buf_c => [:dc_row1, :rst_l_0]
  port :areset_l_0_buf_c => [:dc_row1, :rst_l_1]
  port :dc_warm_rst_0145 => [:dc_row1, :rst_warm_0]
  port :dc_warm_rst_2367 => [:dc_row1, :rst_warm_1]
  port :dc_wr_en_row1 => [:dc_row1, :wr_en]
  port :mem_write_disable_0_buf_c => [:dc_row1, :rst_tri_en_0]
  port :mem_write_disable_0_buf_c => [:dc_row1, :rst_tri_en_1]
  port :dc_wr_data04 => [:dc_row1, :wr_data0]
  port :dc_wr_data15 => [:dc_row1, :wr_data1]
  port :dc_wr_data26 => [:dc_row1, :wr_data2]
  port :dc_wr_data37 => [:dc_row1, :wr_data3]

  instance :dc_out_col0, SctagDirOut
  port [:dc_out_col0, :so] => :scannet_11
  port [:dc_out_col0, :parity_vld] => :dc_out_col0_parity_vld
  port :dc_rddata_out_04 => [:dc_out_col0, :rddata_out_c6_top]
  port :dc_rddata_out_8c => [:dc_out_col0, :rddata_out_c6_bottom]
  port :dc_rd_data_sel_04 => [:dc_out_col0, :rd_data_sel_c6_top]
  port :dc_rd_data_sel_8c => [:dc_out_col0, :rd_data_sel_c6_bottom]
  port :dc_out_col0_parity_vld_in => [:dc_out_col0, :parity_vld_in]
  port :rclk => [:dc_out_col0, :rclk]
  port :scannet_10 => [:dc_out_col0, :si]
  port :scan_enable_1_buf_c => [:dc_out_col0, :se]

  instance :dc_out_col1, SctagDirOut
  port [:dc_out_col1, :so] => :scannet_12
  port [:dc_out_col1, :parity_vld] => :dc_out_col1_parity_vld
  port :dc_rddata_out_15 => [:dc_out_col1, :rddata_out_c6_top]
  port :dc_rddata_out_9d => [:dc_out_col1, :rddata_out_c6_bottom]
  port :dc_rd_data_sel_15 => [:dc_out_col1, :rd_data_sel_c6_top]
  port :dc_rd_data_sel_9d => [:dc_out_col1, :rd_data_sel_c6_bottom]
  port :dc_out_col1_parity_vld_in => [:dc_out_col1, :parity_vld_in]
  port :rclk => [:dc_out_col1, :rclk]
  port :scannet_11 => [:dc_out_col1, :si]
  port :scan_enable_1_buf_c => [:dc_out_col1, :se]

  instance :dc_out_col2, SctagDirOut
  port [:dc_out_col2, :so] => :scannet_13
  port [:dc_out_col2, :parity_vld] => :dc_out_col2_parity_vld
  port :dc_rddata_out_26 => [:dc_out_col2, :rddata_out_c6_top]
  port :dc_rddata_out_ae => [:dc_out_col2, :rddata_out_c6_bottom]
  port :dc_rd_data_sel_26 => [:dc_out_col2, :rd_data_sel_c6_top]
  port :dc_rd_data_sel_ae => [:dc_out_col2, :rd_data_sel_c6_bottom]
  port :dc_out_col2_parity_vld_in => [:dc_out_col2, :parity_vld_in]
  port :rclk => [:dc_out_col2, :rclk]
  port :scannet_12 => [:dc_out_col2, :si]
  port :scan_enable_1_buf_c => [:dc_out_col2, :se]

  instance :dc_out_col3, SctagDirOut
  port [:dc_out_col3, :parity_vld_out] => :dc_out_col3_parity_vld_out
  port [:dc_out_col3, :so] => :scannet_14
  port [:dc_out_col3, :parity_vld] => :dc_out_col3_parity_vld
  port :dc_rddata_out_37 => [:dc_out_col3, :rddata_out_c6_top]
  port :dc_rddata_out_bf => [:dc_out_col3, :rddata_out_c6_bottom]
  port :dc_rd_data_sel_37 => [:dc_out_col3, :rd_data_sel_c6_top]
  port :dc_rd_data_sel_bf => [:dc_out_col3, :rd_data_sel_c6_bottom]
  port :dc_parity_in => [:dc_out_col3, :parity_vld_in]
  port :rclk => [:dc_out_col3, :rclk]
  port :scannet_13 => [:dc_out_col3, :si]
  port :scan_enable_1_buf_c => [:dc_out_col3, :se]

  instance :dc_buf_row0, SctagDirlBuf
  port [:dc_buf_row0, :lkup_en_c4_buf] => :dc_buf_row0_lkup_en_c4_buf
  port [:dc_buf_row0, :inval_mask_c4_buf] => :dc_buf_row0_inval_mask_c4_buf
  port [:dc_buf_row0, :rw_dec_c4_buf] => :dc_buf_row0_rw_dec_c4_buf
  port [:dc_buf_row0, :rd_en_c4_buf] => :dc_rd_en_c4_buf_row0
  port [:dc_buf_row0, :wr_en_c4_buf] => :dc_wr_en_c4_buf_row0
  port [:dc_buf_row0, :rw_entry_c4_buf] => :dc_buf_row0_rw_entry_c4_buf
  port [:dc_buf_row0, :lkup_wr_data_c4_buf] => :dc_buf_row0_lkup_wr_data_c4_buf
  port [:dc_buf_row0, :dir_clear_c4_buf] => :dc_dir_clear_c4_buf_row0
  port :dc_rd_en_c4 => [:dc_buf_row0, :rd_en_c4]
  port :dc_wr_en_c4 => [:dc_buf_row0, :wr_en_c4]
  port :inval_mask_dcd_c4 => [:dc_buf_row0, :inval_mask_c4]
  port :dc_buf_row0_rw_row_en_c4 => [:dc_buf_row0, :rw_row_en_c4]
  port :dc_rdwr_panel_dec_c4 => [:dc_buf_row0, :rw_panel_en_c4]
  port :wr_dc_dir_entry_c4 => [:dc_buf_row0, :rw_entry_c4]
  port :dc_buf_row0_lkup_row_en_c4 => [:dc_buf_row0, :lkup_row_en_c4]
  port :dc_lkup_panel_dec_c4 => [:dc_buf_row0, :lkup_panel_en_c4]
  port :lkup_wr_data_dn_buf => [:dc_buf_row0, :lkup_wr_data_c4]
  port :dc_dir_clear_c4 => [:dc_buf_row0, :dir_clear_c4]

  instance :dc_buf_row1, SctagDirlBuf
  port [:dc_buf_row1, :lkup_en_c4_buf] => :dc_buf_row1_lkup_en_c4_buf
  port [:dc_buf_row1, :inval_mask_c4_buf] => :dc_buf_row1_inval_mask_c4_buf
  port [:dc_buf_row1, :rw_dec_c4_buf] => :dc_buf_row1_rw_dec_c4_buf
  port [:dc_buf_row1, :rd_en_c4_buf] => :dc_rd_en_c4_buf_row2
  port [:dc_buf_row1, :wr_en_c4_buf] => :dc_wr_en_c4_buf_row2
  port [:dc_buf_row1, :rw_entry_c4_buf] => :dc_buf_row1_rw_entry_c4_buf
  port [:dc_buf_row1, :lkup_wr_data_c4_buf] => :dc_buf_row1_lkup_wr_data_c4_buf
  port [:dc_buf_row1, :dir_clear_c4_buf] => :dc_dir_clear_c4_buf_row2
  port :dc_rd_en_c4 => [:dc_buf_row1, :rd_en_c4]
  port :dc_wr_en_c4 => [:dc_buf_row1, :wr_en_c4]
  port :inval_mask_dcd_c4 => [:dc_buf_row1, :inval_mask_c4]
  port :dc_buf_row1_rw_row_en_c4 => [:dc_buf_row1, :rw_row_en_c4]
  port :dc_rdwr_panel_dec_c4 => [:dc_buf_row1, :rw_panel_en_c4]
  port :wr_dc_dir_entry_c4 => [:dc_buf_row1, :rw_entry_c4]
  port :dc_buf_row1_lkup_row_en_c4 => [:dc_buf_row1, :lkup_row_en_c4]
  port :dc_lkup_panel_dec_c4 => [:dc_buf_row1, :lkup_panel_en_c4]
  port :lkup_wr_data_dn_buf => [:dc_buf_row1, :lkup_wr_data_c4]
  port :dc_dir_clear_c4 => [:dc_buf_row1, :dir_clear_c4]

  instance :dc_row2, BwRDcm
  port [:dc_row2, :row_hit] => :dc_row2_row_hit
  port [:dc_row2, :rd_data0] => :dc_row2_rd_data0
  port [:dc_row2, :rd_data1] => :dc_row2_rd_data1
  port [:dc_row2, :rd_data2] => :dc_row2_rd_data2
  port [:dc_row2, :rd_data3] => :dc_row2_rd_data3
  port [:dc_row2, :so_0] => :scannet_9
  port [:dc_row2, :so_1] => :scannet_10
  port :dc_cam_en_row2 => [:dc_row2, :cam_en]
  port :dc_inv_mask_89cd => [:dc_row2, :inv_mask0]
  port :dc_inv_mask_89cd => [:dc_row2, :inv_mask1]
  port :dc_inv_mask_abef => [:dc_row2, :inv_mask2]
  port :dc_inv_mask_abef => [:dc_row2, :inv_mask3]
  port :scannet_8 => [:dc_row2, :si_0]
  port :scan_enable_0_buf_d => [:dc_row2, :se_0]
  port :scannet_9 => [:dc_row2, :si_1]
  port :scan_enable_0_buf_d => [:dc_row2, :se_1]
  port :sehold_0_buf_d => [:dc_row2, :sehold_0]
  port :sehold_0_buf_d => [:dc_row2, :sehold_1]
  port :rclk => [:dc_row2, :rclk]
  port :dc_rd_en_row2 => [:dc_row2, :rd_en]
  port :dc_rw_addr_89cd => [:dc_row2, :rw_addr0]
  port :dc_rw_addr_89cd => [:dc_row2, :rw_addr1]
  port :dc_rw_addr_abef => [:dc_row2, :rw_addr2]
  port :dc_rw_addr_abef => [:dc_row2, :rw_addr3]
  port :areset_l_0_buf_d => [:dc_row2, :rst_l_0]
  port :areset_l_0_buf_d => [:dc_row2, :rst_l_1]
  port :dc_warm_rst_89cd => [:dc_row2, :rst_warm_0]
  port :dc_warm_rst_abef => [:dc_row2, :rst_warm_1]
  port :dc_wr_en_row2 => [:dc_row2, :wr_en]
  port :mem_write_disable_0_buf_d => [:dc_row2, :rst_tri_en_0]
  port :mem_write_disable_0_buf_d => [:dc_row2, :rst_tri_en_1]
  port :dc_wr_data8c => [:dc_row2, :wr_data0]
  port :dc_wr_data9d => [:dc_row2, :wr_data1]
  port :dc_wr_dataae => [:dc_row2, :wr_data2]
  port :dc_wr_databf => [:dc_row2, :wr_data3]

  instance :dc_ctl_89cd, SctagDirCtl
  port [:dc_ctl_89cd, :so] => :scannet_4
  port [:dc_ctl_89cd, :rd_data_en_c4] => :dc_ctl_89cd_rd_data_en_c4
  port [:dc_ctl_89cd, :wr_data_en_c4] => :dc_ctl_89cd_wr_data_en_c4
  port [:dc_ctl_89cd, :cam_en_c4] => :dc_ctl_89cd_cam_en_c4
  port [:dc_ctl_89cd, :rw_entry_c4] => :dc_ctl_89cd_rw_entry_c4
  port [:dc_ctl_89cd, :inval_mask_c4] => :dc_ctl_89cd_inval_mask_c4
  port [:dc_ctl_89cd, :warm_rst_c4] => :dc_warm_rst_89cd
  port [:dc_ctl_89cd, :rd_data_sel0_c5] => :dc_rd_data_sel_8
  port [:dc_ctl_89cd, :rd_data_sel1_c5] => :dc_rd_data_sel_9
  port [:dc_ctl_89cd, :rd_data_sel_right_c6] => :dc_rd_data_sel_9d
  port [:dc_ctl_89cd, :rd_data_sel_left_c6] => :dc_rd_data_sel_8c
  port :dc_ctl_89cd_lkup_en_c4_buf => [:dc_ctl_89cd, :lkup_en_c4_buf]
  port :dc_inv_mask_c4_buf_row2 => [:dc_ctl_89cd, :inval_mask_c4_buf]
  port :dc_ctl_89cd_rw_dec_c4_buf => [:dc_ctl_89cd, :rw_dec_c4_buf]
  port :dc_rd_en_c4_buf_row2 => [:dc_ctl_89cd, :rd_en_c4_buf]
  port :dc_wr_en_c4_buf_row2 => [:dc_ctl_89cd, :wr_en_c4_buf]
  port :dc_rw_entry_c4_buf_row2 => [:dc_ctl_89cd, :rw_entry_c4_buf]
  port :dc_dir_clear_c4_buf_row2 => [:dc_ctl_89cd, :dir_clear_c4_buf]
  port :rclk => [:dc_ctl_89cd, :rclk]
  port :scannet_3 => [:dc_ctl_89cd, :si]
  port :scan_enable_0_buf_d => [:dc_ctl_89cd, :se]
  port :sehold_0_buf_d => [:dc_ctl_89cd, :sehold]

  instance :dc_ctl_abef, SctagDirCtl
  port [:dc_ctl_abef, :so] => :scannet_7
  port [:dc_ctl_abef, :rd_data_en_c4] => :dc_ctl_abef_rd_data_en_c4
  port [:dc_ctl_abef, :wr_data_en_c4] => :dc_ctl_abef_wr_data_en_c4
  port [:dc_ctl_abef, :cam_en_c4] => :dc_ctl_abef_cam_en_c4
  port [:dc_ctl_abef, :rw_entry_c4] => :dc_ctl_abef_rw_entry_c4
  port [:dc_ctl_abef, :inval_mask_c4] => :dc_ctl_abef_inval_mask_c4
  port [:dc_ctl_abef, :warm_rst_c4] => :dc_warm_rst_abef
  port [:dc_ctl_abef, :rd_data_sel0_c5] => :dc_rd_data_sel_a
  port [:dc_ctl_abef, :rd_data_sel1_c5] => :dc_rd_data_sel_b
  port [:dc_ctl_abef, :rd_data_sel_right_c6] => :dc_rd_data_sel_bf
  port [:dc_ctl_abef, :rd_data_sel_left_c6] => :dc_rd_data_sel_ae
  port :dc_ctl_abef_lkup_en_c4_buf => [:dc_ctl_abef, :lkup_en_c4_buf]
  port :dc_inv_mask_c4_buf_row2 => [:dc_ctl_abef, :inval_mask_c4_buf]
  port :dc_ctl_abef_rw_dec_c4_buf => [:dc_ctl_abef, :rw_dec_c4_buf]
  port :dc_rd_en_c4_buf_row2 => [:dc_ctl_abef, :rd_en_c4_buf]
  port :dc_wr_en_c4_buf_row2 => [:dc_ctl_abef, :wr_en_c4_buf]
  port :dc_rw_entry_c4_buf_row2 => [:dc_ctl_abef, :rw_entry_c4_buf]
  port :dc_dir_clear_c4_buf_row2 => [:dc_ctl_abef, :dir_clear_c4_buf]
  port :rclk => [:dc_ctl_abef, :rclk]
  port :scannet_6 => [:dc_ctl_abef, :si]
  port :scan_enable_0_buf_d => [:dc_ctl_abef, :se]
  port :sehold_0_buf_d => [:dc_ctl_abef, :sehold]

  instance :dc_in_8c, SctagDirIn
  port [:dc_in_8c, :lkup_wr_data_c5] => :dc_in_8c_lkup_wr_data_c5
  port [:dc_in_8c, :rddata_out_c6] => :dc_in_8c_rddata_out_c6
  port [:dc_in_8c, :so] => :scannet_3
  port :dc_lkup_wr_data_c4_row2 => [:dc_in_8c, :lkup_wr_data_c4]
  port :dc_rd_data8c_row2 => [:dc_in_8c, :rd_data1_out_c5]
  port :dc_rd_data8c_row3 => [:dc_in_8c, :rd_data2_out_c5]
  port :dc_rd_data_sel_8 => [:dc_in_8c, :rd_enable1_c5]
  port :rclk => [:dc_in_8c, :rclk]
  port :scannet_2 => [:dc_in_8c, :si]
  port :scan_enable_0_buf_d => [:dc_in_8c, :se]
  port :sehold_0_buf_d => [:dc_in_8c, :sehold]

  instance :dc_in_9d, SctagDirIn
  port [:dc_in_9d, :lkup_wr_data_c5] => :dc_in_9d_lkup_wr_data_c5
  port [:dc_in_9d, :rddata_out_c6] => :dc_in_9d_rddata_out_c6
  port [:dc_in_9d, :so] => :scannet_5
  port :dc_lkup_wr_data_c4_row2 => [:dc_in_9d, :lkup_wr_data_c4]
  port :dc_rd_data9d_row2 => [:dc_in_9d, :rd_data1_out_c5]
  port :dc_rd_data9d_row3 => [:dc_in_9d, :rd_data2_out_c5]
  port :dc_rd_data_sel_9 => [:dc_in_9d, :rd_enable1_c5]
  port :rclk => [:dc_in_9d, :rclk]
  port :scannet_4 => [:dc_in_9d, :si]
  port :scan_enable_0_buf_d => [:dc_in_9d, :se]
  port :sehold_0_buf_d => [:dc_in_9d, :sehold]

  instance :dc_in_ae, SctagDirIn
  port [:dc_in_ae, :lkup_wr_data_c5] => :dc_in_ae_lkup_wr_data_c5
  port [:dc_in_ae, :rddata_out_c6] => :dc_in_ae_rddata_out_c6
  port [:dc_in_ae, :so] => :scannet_6
  port :dc_lkup_wr_data_c4_row2 => [:dc_in_ae, :lkup_wr_data_c4]
  port :dc_rd_dataae_row2 => [:dc_in_ae, :rd_data1_out_c5]
  port :dc_rd_dataae_row3 => [:dc_in_ae, :rd_data2_out_c5]
  port :dc_rd_data_sel_a => [:dc_in_ae, :rd_enable1_c5]
  port :rclk => [:dc_in_ae, :rclk]
  port :scannet_5 => [:dc_in_ae, :si]
  port :scan_enable_0_buf_d => [:dc_in_ae, :se]
  port :sehold_0_buf_d => [:dc_in_ae, :sehold]

  instance :dc_in_bf, SctagDirIn
  port [:dc_in_bf, :lkup_wr_data_c5] => :dc_in_bf_lkup_wr_data_c5
  port [:dc_in_bf, :rddata_out_c6] => :dc_in_bf_rddata_out_c6
  port [:dc_in_bf, :so] => :scannet_8
  port :dc_lkup_wr_data_c4_row2 => [:dc_in_bf, :lkup_wr_data_c4]
  port :dc_rd_databf_row2 => [:dc_in_bf, :rd_data1_out_c5]
  port :dc_rd_databf_row3 => [:dc_in_bf, :rd_data2_out_c5]
  port :dc_rd_data_sel_b => [:dc_in_bf, :rd_enable1_c5]
  port :rclk => [:dc_in_bf, :rclk]
  port :scannet_7 => [:dc_in_bf, :si]
  port :scan_enable_0_buf_d => [:dc_in_bf, :se]
  port :sehold_0_buf_d => [:dc_in_bf, :sehold]

  instance :dc_row3, BwRDcm
  port [:dc_row3, :row_hit] => :dc_row3_row_hit
  port [:dc_row3, :rd_data0] => :dc_row3_rd_data0
  port [:dc_row3, :rd_data1] => :dc_row3_rd_data1
  port [:dc_row3, :rd_data2] => :dc_row3_rd_data2
  port [:dc_row3, :rd_data3] => :dc_row3_rd_data3
  port [:dc_row3, :so_0] => :scannet_1
  port [:dc_row3, :so_1] => :scannet_2
  port :dc_cam_en_row3 => [:dc_row3, :cam_en]
  port :dc_inv_mask_89cd => [:dc_row3, :inv_mask0]
  port :dc_inv_mask_89cd => [:dc_row3, :inv_mask1]
  port :dc_inv_mask_abef => [:dc_row3, :inv_mask2]
  port :dc_inv_mask_abef => [:dc_row3, :inv_mask3]
  port :scanin_buf => [:dc_row3, :si_0]
  port :scan_enable_0_buf_d => [:dc_row3, :se_0]
  port :scannet_1 => [:dc_row3, :si_1]
  port :scan_enable_0_buf_d => [:dc_row3, :se_1]
  port :sehold_1_buf_d => [:dc_row3, :sehold_0]
  port :sehold_1_buf_d => [:dc_row3, :sehold_1]
  port :rclk => [:dc_row3, :rclk]
  port :dc_rd_en_row3 => [:dc_row3, :rd_en]
  port :dc_rw_addr_89cd => [:dc_row3, :rw_addr0]
  port :dc_rw_addr_89cd => [:dc_row3, :rw_addr1]
  port :dc_rw_addr_abef => [:dc_row3, :rw_addr2]
  port :dc_rw_addr_abef => [:dc_row3, :rw_addr3]
  port :areset_l_0_buf_d => [:dc_row3, :rst_l_0]
  port :areset_l_0_buf_d => [:dc_row3, :rst_l_1]
  port :dc_warm_rst_89cd => [:dc_row3, :rst_warm_0]
  port :dc_warm_rst_abef => [:dc_row3, :rst_warm_1]
  port :dc_wr_en_row3 => [:dc_row3, :wr_en]
  port :mem_write_disable_0_buf_d => [:dc_row3, :rst_tri_en_0]
  port :mem_write_disable_0_buf_d => [:dc_row3, :rst_tri_en_1]
  port :dc_wr_data8c => [:dc_row3, :wr_data0]
  port :dc_wr_data9d => [:dc_row3, :wr_data1]
  port :dc_wr_dataae => [:dc_row3, :wr_data2]
  port :dc_wr_databf => [:dc_row3, :wr_data3]

  instance :dirg_buf, SctagDirgBuf
  port [:dirg_buf, :lkup_wr_data_up_buf] => :dirg_buf_lkup_wr_data_up_buf
  port [:dirg_buf, :lkup_wr_data_dn_buf] => :dirg_buf_lkup_wr_data_dn_buf
  port :dirrep_dir_wr_par_c4 => [:dirg_buf, :dirrep_dir_wr_par_c4]
  port :dir_vld_c4_l => [:dirg_buf, :dir_vld_c4_l]
  port :lkup_addr8_c4 => [:dirg_buf, :lkup_addr8_c4]
  port :tagdp_lkup_addr_c4 => [:dirg_buf, :tagdp_lkup_addr_c4]

  instance :red_hdr, CmpSramRedhdr
  port [:red_hdr, :fuse_ary_wren] => :fuse_l2t_wren
  port [:red_hdr, :fuse_ary_rid] => :red_hdr_fuse_ary_rid
  port [:red_hdr, :fuse_ary_repair_value] => :red_hdr_fuse_ary_repair_value
  port [:red_hdr, :fuse_ary_repair_en] => :red_hdr_fuse_ary_repair_en
  port [:red_hdr, :spc_efc_xfuse_data] => :sctag_fuse_data
  port [:red_hdr, :scanout] => :scannet_88
  port :rclk => [:red_hdr, :rclk]
  port :scan_enable_0_buf_h => [:red_hdr, :se]
  port :scannet_87 => [:red_hdr, :scanin]
  port :areset_l_0_buf_h => [:red_hdr, :arst_l]
  port :testmode_l => [:red_hdr, :testmode_l]
  port :efc_sctag_fuse_clk1 => [:red_hdr, :efc_spc_fuse_clk1]
  port :efc_sctag_fuse_clk2 => [:red_hdr, :efc_spc_fuse_clk2]
  port :efc_sctag_fuse_data => [:red_hdr, :efc_spc_xfuse_data]
  port :efc_sctag_fuse_ashift => [:red_hdr, :efc_spc_xfuse_ashift]
  port :efc_sctag_fuse_dshift => [:red_hdr, :efc_spc_xfuse_dshift]
  port :red_hdr_ary_fuse_repair_value => [:red_hdr, :ary_fuse_repair_value]
  port :l2t_fuse_repair_en => [:red_hdr, :ary_fuse_repair_en]

  behavior do
    slow_rep_f_greset_l_0 <= lit(0, width: 1)
    slow_rep_f_greset_l_1 <= lit(0, width: 1)
    slow_rep_f_sig0 <= lit(0, width: 1)
    slow_rep_f_sig1 <= lit(0, width: 1)
    slow_rep_f_sig2 <= lit(0, width: 1)
    slow_rep_f_sig3 <= lit(0, width: 1)
    slow_rep_c_greset_l_0 <= lit(0, width: 1)
    slow_rep_c_greset_l_1 <= lit(0, width: 1)
    slow_rep_c_sig1 <= lit(0, width: 1)
    slow_rep_c_sig2 <= lit(0, width: 1)
    slow_rep_c_sig3 <= lit(0, width: 1)
    slow_rep_d_areset_l_1 <= lit(0, width: 1)
    slow_rep_d_greset_l_0 <= lit(0, width: 1)
    slow_rep_d_greset_l_1 <= lit(0, width: 1)
    slow_rep_d_scan_enable_1 <= lit(0, width: 1)
    slow_rep_d_mux_drive_disable_1 <= lit(0, width: 1)
    slow_rep_d_mem_write_disable_1 <= lit(0, width: 1)
    slow_rep_d_sig0 <= lit(0, width: 1)
    slow_rep_d_sig1 <= lit(0, width: 1)
    slow_rep_d_sig2 <= lit(0, width: 1)
    slow_rep_d_sig3 <= lit(0, width: 1)
    slow_rep_b_greset_l_0 <= lit(0, width: 1)
    slow_rep_b_greset_l_1 <= lit(0, width: 1)
    slow_rep_b_sig0 <= lit(0, width: 1)
    slow_rep_b_sig1 <= lit(0, width: 1)
    slow_rep_b_sig2 <= lit(0, width: 1)
    slow_rep_b_sig3 <= lit(0, width: 1)
    slow_rep_a_greset_l_0 <= lit(0, width: 1)
    slow_rep_a_greset_l_1 <= lit(0, width: 1)
    slow_rep_a_sig0 <= lit(0, width: 1)
    slow_rep_a_sig1 <= lit(0, width: 1)
    slow_rep_a_sig2 <= lit(0, width: 1)
    slow_rep_a_sig3 <= lit(0, width: 1)
    slow_rep_g_greset_l_1 <= lit(0, width: 1)
    slow_rep_g_sig0 <= lit(0, width: 1)
    slow_rep_g_sig1 <= lit(0, width: 1)
    slow_rep_g_sig2 <= lit(0, width: 1)
    slow_rep_g_sig3 <= lit(0, width: 1)
    slow_rep_h_greset_l_1 <= lit(0, width: 1)
    slow_rep_h_sig3 <= lit(0, width: 1)
    slow_rep_i_greset_l_1 <= lit(0, width: 1)
    slow_rep_i_sig0 <= lit(0, width: 1)
    slow_rep_i_sig1 <= lit(0, width: 1)
    slow_rep_i_sig2 <= lit(0, width: 1)
    slow_rep_i_sig3 <= lit(0, width: 1)
    slow_rep_j_greset_l_1 <= lit(0, width: 1)
    slow_rep_j_sig0 <= lit(0, width: 1)
    slow_rep_j_sig1 <= lit(0, width: 1)
    slow_rep_k_sig1 <= wb_read_wl[3]
    slow_rep_k_sig2 <= wb_read_wl[7]
    slow_rep_k_sig3 <= lit(0, width: 1)
    slow_rep_l_sig0 <= lit(0, width: 1)
    slow_rep_l_sig1 <= lit(0, width: 1)
    slow_rep_l_sig2 <= lit(0, width: 1)
    slow_rep_l_sig3 <= lit(0, width: 1)
    slow_rep_n_greset_l_0 <= lit(0, width: 1)
    slow_rep_n_greset_l_1 <= lit(0, width: 1)
    slow_rep_n_sig0 <= lit(0, width: 1)
    slow_rep_n_sig1 <= lit(0, width: 1)
    slow_rep_n_sig2 <= lit(0, width: 1)
    slow_rep_n_sig3 <= lit(0, width: 1)
    sctag_efc_fuse_data <= sig_rptr_1_fast_sig_buf[0]
    evict_vld_c2_buf3 <= sig_rptr_1_fast_sig_buf[1]
    evict_vld_c2_buf2 <= sig_rptr_1_fast_sig_buf[2]
    evict_vld_c2_buf1 <= sig_rptr_1_fast_sig_buf[3]
    mbctl_buf_rd_en_buf <= sig_rptr_1_fast_sig_buf[4]
    mbdata_wr_en_c8_buf <= sig_rptr_1_fast_sig_buf[5]
    mb_data_write_wl_buf <= sig_rptr_1_fast_sig_buf[21..6]
    mb_read_wl_buf <= sig_rptr_1_fast_sig_buf[37..22]
    fbctl_fbtag_rd_ptr_5_rep1 <= sig_rptr_1_fast_sig_buf[38]
    unused <= sig_rptr_1_fast_sig_buf[39]
    sig_rptr_1_fast_sig <= cat(
      lit(0, width: 1), fbctl_fbtag_rd_ptr[5], mb_read_wl, mb_data_write_wl[15..10],
      mb_data_write_wl_9_rep1, mb_data_write_wl[8..2], mb_data_write_wl_1_rep1, mb_data_write_wl[0],
      mbdata_wr_en_c8, mbctl_buf_rd_en, arbctl_evict_vld_c2, arbctl_evict_vld_c2, arbctl_evict_vld_c2,
      sctag_fuse_data
    )
    arbdp_store_data_c2_buf <= stdatarep1_sctag_scdata_stdecc_c2
    rep_store_data_c2 <= stdatarep2_rep_store_data_c2
    sctag_scdata_stdecc_c2 <= stdatarep2_sctag_scdata_stdecc_c2
    sctag_scdata_set_c2 <= tagctlrep_sctag_scdata_set_c2
    sctag_scdata_way_sel_c2 <= tagctlrep_sctag_scdata_way_sel_c2
    sctag_scdata_col_offset_c2 <= tagctlrep_sctag_scdata_col_offset_c2
    sctag_scdata_word_en_c2 <= tagctlrep_sctag_scdata_word_en_c2
    hit_wayvld_c3 <= vuaddp_ctl_hit_wayvld_c3
    fill_way_c3 <= vuaddp_ctl_fill_way_c3
    lru_way_c3 <= vuaddp_ctl_lru_way_c3
    vuad_idx_c4 <= vuaddp_ctl_vuad_idx_c4
    vuaddp_ctl_parity_c4 <= cat(parity_c4[3..2], lit(0, width: 1), parity_c4[0])
    bistordiag_ua_data <= vuad_dpm_bistordiag_ua_data
    bistordiag_vd_data <= vuad_dpm_bistordiag_vd_data
    vuad_dp_diag_data_c7 <= vuad_dpm_vuad_dp_diag_data_c7
    vuad_syndrome_c9 <= vuad_dpm_vuad_syndrome_c9
    parity_c4 <= vuad_dpm_parity_c4
    vuad_dpm_arbdata_wr_data_c2 <= arbdata_wr_data_c2[25..0]
    vuad_dp_valid_c2 <= vd_dp_vuad_dp_valid_c2
    diag_rd_vd_out <= vd_dp_diag_rd_vd_out
    vd_dp_vuad_array_rd_data_c1 <= io_right_data_out_io
    vuad_dp_used_c2 <= ua_dp_vuad_dp_used_c2
    vuad_dp_alloc_c2 <= ua_dp_vuad_dp_alloc_c2
    diag_rd_ua_out <= ua_dp_diag_rd_ua_out
    ua_dp_vuad_array_rd_data_c1 <= io_left_data_out_io
    l2t_fuse_repair_value <= tag_l2t_fuse_repair_value
    l2t_fuse_repair_en <= tag_l2t_fuse_repair_en
    tag_way_sel_c2 <= tag_way_sel
    tagdp_way_sel_c2 <= tag_way_sel_1
    tag_way0_tag_c2 <= tag_tag_way0
    tag_way1_tag_c2 <= tag_tag_way1
    tag_way2_tag_c2 <= tag_tag_way2
    tag_way3_tag_c2 <= tag_tag_way3
    tag_way4_tag_c2 <= tag_tag_way4
    tag_way5_tag_c2 <= tag_tag_way5
    tag_way6_tag_c2 <= tag_tag_way6
    tag_way7_tag_c2 <= tag_tag_way7
    tag_way8_tag_c2 <= tag_tag_way8
    tag_way9_tag_c2 <= tag_tag_way9
    tag_way10_tag_c2 <= tag_tag_way10
    tag_way11_tag_c2 <= tag_tag_way11
    tag_fuse_l2t_repair_value <= fuse_l2t_repair_value[6..0]
    tag_triad0_c3 <= tagl_dp_1_tag_triad0_c3
    tag_triad1_c3 <= tagl_dp_1_tag_triad1_c3
    tag_triad2_c3 <= tagl_dp_2_tag_triad0_c3
    tag_triad3_c3 <= tagl_dp_2_tag_triad1_c3
    triad0_muxsel_c3 <= tagdp_ctl_triad0_muxsel_c3
    triad1_muxsel_c3 <= tagdp_ctl_triad1_muxsel_c3
    triad2_muxsel_c3 <= tagdp_ctl_triad2_muxsel_c3
    triad3_muxsel_c3 <= tagdp_ctl_triad3_muxsel_c3
    tag_quad_muxsel_c3 <= tagdp_ctl_tag_quad_muxsel_c3
    bist_vuad_wr_data <= tagdp_ctl_bist_vuad_wr_data
    bist_vuad_index <= tagdp_ctl_bist_vuad_index
    vuad_dp_diag_data_c7_buf <= tagdp_ctl_vuad_dp_diag_data_c7_buf
    lru_way_sel_c3 <= tagdp_ctl_lru_way_sel_c3
    tagdp_evict_tag_c4 <= tagdp_tagdp_evict_tag_c4
    tagdp_diag_data_c7 <= tagdp_tagdp_diag_data_c7
    tagdp_lkup_addr_c4 <= tagdp_tagdp_lkup_addr_c4
    lkup_row_addr_dcd_c3 <= tagdp_lkup_row_addr_dcd_c3
    lkup_row_addr_icd_c3 <= tagdp_lkup_row_addr_icd_c3
    mbdata_inst_tecc_c8 <= tagdp_mbdata_inst_tecc_c8
    lkup_tag_c1 <= tagdp_lkup_tag_c1
    arbdp_tag_idx_px2_buf <= tagdp_arbdp_tag_idx_px2_buf
    mbist_l2t_index_buf <= tagdp_mbist_l2t_index_buf
    arbctl_tag_way_px2_buf <= tagdp_arbctl_tag_way_px2_buf
    mbist_l2t_dec_way_buf <= tagdp_mbist_l2t_dec_way_buf
    tag_wrdata_px2_buf <= tagdp_tag_wrdata_px2_buf
    mbist_write_data_buf <= tagdp_mbist_write_data_buf
    slow_rep_ctu_mem_write_disable_0 <= lit(0, width: 1)
    slow_rep_ctu_sig0 <= lit(0, width: 1)
    slow_rep_ctu_sig1 <= lit(0, width: 1)
    slow_rep_ctu_sig2 <= lit(0, width: 1)
    slow_rep_ctu_sig3 <= lit(0, width: 1)
    csr_bist_read_data <= test_stub_bist_ctl_reg_out
    test_stub_short_chain_so_0 <= lit(0, width: 1)
    test_stub_long_chain_so_1 <= lit(0, width: 1)
    test_stub_short_chain_so_1 <= lit(0, width: 1)
    test_stub_long_chain_so_2 <= lit(0, width: 1)
    test_stub_short_chain_so_2 <= lit(0, width: 1)
    test_stub_mbist_err <= cat(mbist_l2vuad_fail, mbist_l2tag_fail, mbist_l2data_fail)
    mbist_l2d_index <= mbist_mbist_l2data_index
    mbist_l2d_way <= mbist_mbist_l2data_way
    mbist_l2d_word_sel <= mbist_mbist_l2data_word
    mbist_l2t_index <= mbist_mbist_l2tag_index
    mbist_l2t_way <= mbist_mbist_l2tag_way
    mbist_l2t_dec_way <= mbist_mbist_l2tag_dec_way
    mbist_l2v_index <= mbist_mbist_l2vuad_index
    mbist_write_data <= mbist_mbist_write_data
    tagctl_hit_way_vld_c3 <= tagctl_tagctl_hit_way_vld_c3
    tagctl_lru_way_c4 <= tagctl_tagctl_lru_way_c4
    scbuf_fbwr_wen_r2 <= tagctl_scbuf_fbwr_wen_r2
    scdata_way_sel_c2 <= tagctl_scdata_way_sel_c2
    scdata_col_offset_c2 <= tagctl_scdata_col_offset_c2
    scdata_word_en_c2 <= tagctl_scdata_word_en_c2
    scrub_addr_way <= tagctl_scrub_addr_way
    mbctl_wbctl_mbid_c4 <= mbctl_mbctl_wbctl_mbid_c4
    mbf_insert_mbid_c4 <= mbctl_mbf_insert_mbid_c4
    mbctl_fbctl_next_link_c4 <= mbctl_mbctl_fbctl_next_link_c4
    mbctl_fbctl_fbid <= mbctl_mbctl_fbctl_fbid
    mbctl_fbctl_way <= mbctl_mbctl_fbctl_way
    mb_write_wl <= mbctl_mb_write_wl
    mb_read_wl <= mbctl_mb_read_wl
    mb_data_write_wl <= mbctl_mb_data_write_wl
    mbctl_mbentry_c8 <= mbctl_mbctl_mbentry_c8
    mbdata_wr_en_c8_minbuf <= min_rptr_1_sig_buf[0]
    mbctl_mbentry_c8_minbuf <= min_rptr_1_sig_buf[4..1]
    mbctl_tecc_c8_minbuf <= min_rptr_1_sig_buf[5]
    mbctl_dep_c8_minbuf <= min_rptr_1_sig_buf[6]
    mbctl_evict_c8_minbuf <= min_rptr_1_sig_buf[7]
    mbdata_ecc_minbuf <= min_rptr_1_sig_buf[13..8]
    unused2 <= min_rptr_1_sig_buf[15..14]
    min_rptr_1_sig <= cat(
      lit(0, width: 2), mb_data_read_data[99..94], mbctl_evict_c8, mbctl_dep_c8, mbctl_tecc_c8,
      mbctl_mbentry_c8, mbdata_wr_en_c8_buf
    )
    mb_data_read_data <= mbdata_dout
    mbdata_din <= cat(
      lit(0, width: 28), mbdata_inst_tecc_c8, mbctl_evict_c8_minbuf, mbctl_dep_c8_minbuf,
      mbctl_tecc_c8_minbuf, mbctl_mbentry_c8_minbuf, arbdp_inst_c8, mbdata_inst_data_c8
    )
    mb_read_data <= mbtag_dout
    mb_cam_match <= mbtag_match
    mb_cam_match_idx <= mbtag_match_idx
    mbtag_adr_w <= cat(
      mb_write_wl_15_rep1, mb_write_wl[14..13], mb_write_wl_12_rep1, mb_write_wl_11_rep1,
      mb_write_wl[10..8], mb_write_wl_7_rep1, mb_write_wl_6_rep1, mb_write_wl[5..0]
    )
    mbtag_key <= arbdp_cam_addr_px2[39..8]
    slow_rep_extra_areset_l_0 <= lit(0, width: 1)
    slow_rep_extra_areset_l_1 <= lit(0, width: 1)
    slow_rep_extra_greset_l_0 <= lit(0, width: 1)
    slow_rep_extra_greset_l_1 <= lit(0, width: 1)
    slow_rep_extra_scan_enable_0 <= lit(0, width: 1)
    slow_rep_extra_scan_enable_1 <= lit(0, width: 1)
    slow_rep_extra_sehold_0 <= lit(0, width: 1)
    slow_rep_extra_sehold_1 <= lit(0, width: 1)
    slow_rep_extra_mux_drive_disable_0 <= mb_data_write_wl[9]
    slow_rep_extra_mux_drive_disable_1 <= mb_data_write_wl[1]
    slow_rep_extra_mem_write_disable_1 <= mb_write_wl[15]
    slow_rep_extra_sig0 <= mb_write_wl[12]
    slow_rep_extra_sig1 <= mb_write_wl[11]
    slow_rep_extra_sig2 <= mb_write_wl[7]
    slow_rep_extra_sig3 <= mb_write_wl[6]
    fbctl_fbtag_wr_ptr <= fbctl_fbctl_fbtag_wr_ptr
    fbctl_fbtag_rd_ptr <= fbctl_fbctl_fbtag_rd_ptr
    fbctl_fbd_rd_entry_c2 <= fbctl_fbctl_fbd_rd_entry_c2
    dram_sctag_chunk_id_r1 <= fbctl_dram_sctag_chunk_id_r1
    fbctl_fbd_wr_entry_r1 <= fbctl_fbctl_fbd_wr_entry_r1
    sctag_dram_rd_req_id <= fbctl_sctag_dram_rd_req_id
    fbctl_mbctl_fbid_d2 <= fbctl_fbctl_mbctl_fbid_d2
    fbf_enc_ld_mbid_r1 <= fbctl_fbf_enc_ld_mbid_r1
    fbf_enc_dep_mbid_c4 <= fbctl_fbf_enc_dep_mbid_c4
    fbctl_arbdp_way_px2 <= fbctl_fbctl_arbdp_way_px2
    fbctl_arbdp_entry_px2 <= fbctl_fbctl_arbdp_entry_px2
    fbctl_mbdata_fbctl_mbf_entry <= mb_data_read_data[90..87]
    fbctl_mbdata_fbctl_rqtyp_d1 <= mb_data_read_data[83..79]
    fbctl_mbdata_fbctl_rsvd_d1 <= mb_data_read_data[77]
    fbctl_arbdp_inst_mb_entry_c1 <= arbdp_inst_mb_entry_c1[2..0]
    fbctl_fb_cam_match <= fb_cam_match[7..0]
    fb_read_data <= fbtag_dout
    fb_cam_match <= fbtag_match
    fbtag_adr_w <= cat(lit(0, width: 8), fbctl_fbtag_wr_ptr)
    fbtag_din <= cat(mb_read_data[39..6], mbdata_ecc_minbuf)
    fbtag_adr_r <= cat(
      lit(0, width: 8), fbctl_fbtag_rd_ptr[7..6], fbctl_fbtag_rd_ptr_5_rep1, fbctl_fbtag_rd_ptr[4..0]
    )
    arbdp_oqdp_int_ret_c7 <= arbdatadp_arbdp_oqdp_int_ret_c7
    arbdp_store_data_c2 <= arbdatadp_arbdp_store_data_c2
    arbdata_wr_data_c2 <= arbdatadp_arbdata_wr_data_c2
    mbdata_inst_data_c8 <= arbdatadp_mbdata_inst_data_c8
    csr_inst_wr_data_c8 <= arbdatadp_csr_inst_wr_data_c8
    csr_bist_wr_data_c8 <= arbdatadp_csr_bist_wr_data_c8
    arbdatadp_mb_data_read_data <= mb_data_read_data[63..0]
    tagdp_evict_tag_c4_buf <= arbaddrdp_tagdp_evict_tag_c4_buf
    arbdp_tag_idx_px2 <= arbaddrdp_arbdp_tag_idx_px2
    arbdp_vuad_idx1_px2 <= arbaddrdp_arbdp_vuad_idx1_px2
    arbdp_vuad_idx2_px2 <= arbaddrdp_arbdp_vuad_idx2_px2
    arbdp_tagdata_px2 <= arbaddrdp_arbdp_tagdata_px2
    arbdp_cam_addr_px2 <= arbaddrdp_arbdp_cam_addr_px2
    arbdp_new_addr5to4_px2 <= arbaddrdp_arbdp_new_addr5to4_px2
    arbdp_word_addr_c1 <= arbaddrdp_arbdp_word_addr_c1
    arbdp_ioaddr_c1 <= arbaddrdp_arbdp_ioaddr_c1
    arbdp_addr5to4_c1 <= arbaddrdp_arbdp_addr5to4_c1
    arbdp_addr3to2_c1 <= arbaddrdp_arbdp_addr3to2_c1
    arbdp_diag_wr_way_c2 <= arbaddrdp_arbdp_diag_wr_way_c2
    scdata_set_c2 <= arbaddrdp_sctag_scdata_set_c2
    arbdp_addr5to4_c2 <= arbaddrdp_arbdp_addr5to4_c2
    arbaddr_idx_c3 <= arbaddrdp_arbaddr_idx_c3
    dir_cam_addr_c3 <= arbaddrdp_dir_cam_addr_c3
    arbdp_addr11to8_c3 <= arbaddrdp_arbdp_addr11to8_c3
    arbdp_addr5to4_c3 <= arbaddrdp_arbdp_addr5to4_c3
    arbdp_dbg_addr_c3 <= arbaddrdp_arbdp_dbg_addr_c3
    arbdp_rdmatctl_addr_c6 <= arbaddrdp_arbdp_rdmatctl_addr_c6
    arbdp_waddr_c6 <= arbaddrdp_arbdp_waddr_c6
    arbdp_word_addr_c6 <= arbaddrdp_arbdp_word_addr_c6
    arbdp_byte_addr_c6 <= arbaddrdp_arbdp_byte_addr_c6
    arbdp_csr_addr_c9 <= arbaddrdp_arbdp_csr_addr_c9
    rdmard_addr_c12 <= arbaddrdp_rdmard_addr_c12
    arbdp_line_addr_c7 <= arbaddrdp_arbdp_line_addr_c7
    arbdp_inst_byte_addr_c7 <= arbaddrdp_arbdp_inst_byte_addr_c7
    arbdp_oqdp_l1_index_c7 <= arbaddrdp_arbdp_oqdp_l1_index_c7
    data_ecc_idx <= arbaddrdp_data_ecc_idx
    tag_wrdata_px2 <= arbaddrdp_tag_wrdata_px2
    arbaddrdp_arbdata_wr_data_c2 <= arbdata_wr_data_c2[27..0]
    arbctl_tecc_way_c2 <= arbctl_arbctl_tecc_way_c2
    dword_mask_c8 <= arbctl_dword_mask_c8
    arbctl_dir_panel_dcd_c3 <= arbctl_arbctl_dir_panel_dcd_c3
    arbctl_dir_panel_icd_c3 <= arbctl_arbctl_dir_panel_icd_c3
    arbctl_lkup_bank_ena_dcd_c3 <= arbctl_arbctl_lkup_bank_ena_dcd_c3
    arbctl_lkup_bank_ena_icd_c3 <= arbctl_arbctl_lkup_bank_ena_icd_c3
    arbctl_inval_mask_dcd_c3 <= arbctl_arbctl_inval_mask_dcd_c3
    arbctl_inval_mask_icd_c3 <= arbctl_arbctl_inval_mask_icd_c3
    arbctl_wr_dc_dir_entry_c3 <= arbctl_arbctl_wr_dc_dir_entry_c3
    arbctl_wr_ic_dir_entry_c3 <= arbctl_arbctl_wr_ic_dir_entry_c3
    dir_addr_c9 <= arbctl_dir_addr_c9
    arbctl_tag_way_px2 <= arbctl_arbctl_tag_way_px2
    arbctl_arbdp_ioaddr_c1_39to37 <= arbdp_ioaddr_c1[7..5]
    arbctl_arbdp_ioaddr_c1_35to33 <= arbdp_ioaddr_c1[3..1]
    arbctl_arbdp_addr5to4_c2 <= arbdp_addr5to4_c2[1]
    arbdp_inst_c8 <= arbdecdp_arbdp_inst_c8
    arbdp_inst_way_c1 <= arbdecdp_arbdp_inst_way_c1
    arbdp_inst_mb_entry_c1 <= arbdecdp_arbdp_inst_mb_entry_c1
    arbdp_inst_rqtyp_c1 <= arbdecdp_arbdp_inst_rqtyp_c1
    arbdp_inst_size_c1 <= arbdecdp_arbdp_inst_size_c1
    arbdp_rdma_entry_c3 <= arbdecdp_arbdp_rdma_entry_c3
    arbdp_inst_way_c2 <= arbdecdp_arbdp_inst_way_c2
    arbdp_inst_rqtyp_c2 <= arbdecdp_arbdp_inst_rqtyp_c2
    arbdp_inst_rqtyp_c6 <= arbdecdp_arbdp_inst_rqtyp_c6
    arbdp_inst_way_c3 <= arbdecdp_arbdp_inst_way_c3
    arbdp_l1way_c3 <= arbdecdp_arbdp_l1way_c3
    arbdec_dbgdp_inst_c3 <= arbdecdp_arbdec_dbgdp_inst_c3
    arbdp_cpuid_c3 <= arbdecdp_arbdp_cpuid_c3
    arbdp_cpuid_c4 <= arbdecdp_arbdp_cpuid_c4
    arbdp_cpuid_c5 <= arbdecdp_arbdp_cpuid_c5
    arbdp_cpuid_c6 <= arbdecdp_arbdp_cpuid_c6
    arbdp_inst_l1way_c7 <= arbdecdp_arbdp_inst_l1way_c7
    arbdp_inst_size_c7 <= arbdecdp_arbdp_inst_size_c7
    arbdp_inst_tid_c7 <= arbdecdp_arbdp_inst_tid_c7
    arbdp_inst_cpuid_c7 <= arbdecdp_arbdp_inst_cpuid_c7
    arbdec_ctag_c6 <= arbdecdp_arbdec_ctag_c6
    size_field_c8 <= arbdecdp_size_field_c8
    arbdecdp_snpq_arbdp_inst_px2 <= cat(snpq_arbdp_inst_px2[21..4], lit(1, width: 1), snpq_arbdp_inst_px2[2..0])
    arbdecdp_mb_data_read_data <= mb_data_read_data[93..64]
    wbtag_write_wl_c4 <= wbctl_wbtag_write_wl_c4
    wb_read_wl <= wbctl_wb_read_wl
    sctag_scbuf_wbwr_wl_c6 <= wbctl_sctag_scbuf_wbwr_wl_c6
    sctag_scbuf_wbwr_wen_c6 <= wbctl_sctag_scbuf_wbwr_wen_c6
    sctag_scbuf_wbrd_wl_r0 <= wbctl_sctag_scbuf_wbrd_wl_r0
    sctag_scbuf_ev_dword_r0 <= wbctl_sctag_scbuf_ev_dword_r0
    wbctl_mbctl_dep_mbid <= wbctl_wbctl_mbctl_dep_mbid
    rdmat_read_wl <= wbctl_rdmat_read_wl
    sctag_scbuf_rdma_rdwl_r0 <= wbctl_sctag_scbuf_rdma_rdwl_r0
    reset_rdmat_vld <= wbctl_reset_rdmat_vld
    set_rdmat_acked <= wbctl_set_rdmat_acked
    wbctl_wb_cam_match_c2 <= wb_cam_match_c2[7..0]
    wb_read_data <= wbtag_dout
    wb_cam_match_c2 <= wbtag_match
    wbtag_adr_w <= cat(lit(0, width: 8), wbtag_write_wl_c4)
    wbtag_adr_r <= cat(lit(0, width: 8), wb_read_wl_7_rep1, wb_read_wl[6..4], wb_read_wl_3_rep1, wb_read_wl[2..0])
    iq_arbdp_data_px2 <= iqdp_iq_arbdp_data_px2
    iq_arbdp_addr_px2 <= iqdp_iq_arbdp_addr_px2
    iq_arbdp_inst_px2 <= iqdp_iq_arbdp_inst_px2
    iqdp_iqarray_data_in <= iqdp_iqdp_iqarray_data_in
    iqdp_iq_array_rd_data_c1 <= iq_array_rd_data_c1[124..0]
    iq_array_wr_wl <= iqctl_iq_array_wr_wl
    iq_array_rd_wl <= iqctl_iq_array_rd_wl
    iq_array_rd_data_c1 <= iqarray_dout
    iqarray_din <= cat(lit(0, width: 35), iqdp_iqarray_data_in)
    iqarray_word_wen <= lit(15, width: 4)
    iqarray_byte_wen <= lit(0xfffff, width: 20)
    sctag_cpx_req_cq <= oqctl_sctag_cpx_req_cq
    oqctl_rqtyp_rtn_c7 <= oqctl_oqctl_rqtyp_rtn_c7
    mux1_sel_data_c7 <= oqctl_mux1_sel_data_c7
    out_mux1_sel_c7 <= oqctl_out_mux1_sel_c7
    out_mux2_sel_c7 <= oqctl_out_mux2_sel_c7
    sel_mux1_c6 <= oqctl_sel_mux1_c6
    sel_mux2_c6 <= oqctl_sel_mux2_c6
    mux_vec_sel_c6 <= oqctl_mux_vec_sel_c6
    oqarray_wr_ptr <= oqctl_oqarray_wr_ptr
    oqarray_rd_ptr <= oqctl_oqarray_rd_ptr
    oq_array_data_out <= oqarray_dout
    oqarray_din <= cat(lit(0, width: 15), oq_array_data_in)
    oqarray_word_wen <= lit(15, width: 4)
    oqarray_byte_wen <= lit(0xfffff, width: 20)
    oq_array_data_in <= oqdp_oq_array_data_in
    sctag_cpx_data_ca <= oqdp_sctag_cpx_data_ca
    oqdp_tid_c8 <= oqdp_oqdp_tid_c8
    oqdp_arbdp_inst_size_c7 <= arbdp_inst_size_c7[2..1]
    oqdp_vuad_dp_diag_data_c7 <= cat(lit(0, width: 8), vuad_dp_diag_data_c7_buf)
    oqdp_oq_array_data_out <= oq_array_data_out[144..0]
    dirdp_req_vec_c6 <= dirvec_dp_dirdp_req_vec_c6
    dirdp_way_info_c7 <= dirvec_dp_dirdp_way_info_c7
    dirdp_inval_pckt_c7 <= dirvec_dp_dirdp_inval_pckt_c7
    retdp_err_c8 <= decc_ctl_retdp_err_c8
    decc_ctl_bist_data_waddr_c1 <= mbist_l2d_word_sel[1..0]
    retdp_data_c8 <= deccdp_retdp_data_c8
    deccdp_arbdp_data_c8 <= deccdp_deccdp_arbdp_data_c8
    retdp_diag_data_c7 <= deccdp_retdp_diag_data_c7
    lda_syndrome_c9 <= deccdp_lda_syndrome_c9
    check0_c7 <= deccdp_check0_c7
    check1_c7 <= deccdp_check1_c7
    check2_c7 <= deccdp_check2_c7
    check3_c7 <= deccdp_check3_c7
    l2_steering_tid <= csr_l2_steering_tid
    csr_rd_data_c8 <= csr_csr_rd_data_c8
    csr_csr_bist_read_data <= cat(lit(0, width: 2), csr_bist_read_data)
    err_state_in <= csr_ctl_err_state_in
    mux1_synd_sel <= csr_ctl_mux1_synd_sel
    mux2_synd_sel <= csr_ctl_mux2_synd_sel
    mux1_addr_sel <= csr_ctl_mux1_addr_sel
    mux2_addr_sel <= csr_ctl_mux2_addr_sel
    csr_rd_mux1_sel_c7 <= csr_ctl_csr_rd_mux1_sel_c7
    csr_rd_mux3_sel_c7 <= csr_ctl_csr_rd_mux3_sel_c7
    rdmad_wr_entry_s2 <= snpctl_rdmad_wr_entry_s2
    sctag_scbuf_rdma_wren_s2 <= snpctl_sctag_scbuf_rdma_wren_s2
    sctag_scbuf_rdma_wrwl_s2 <= snpctl_sctag_scbuf_rdma_wrwl_s2
    snpq_arbdp_addr_px2 <= snpdp_snpq_arbdp_addr_px2
    snpq_arbdp_inst_px2 <= snpdp_snpq_arbdp_inst_px2
    snpq_arbdp_data_px2 <= snpdp_snpq_arbdp_data_px2
    rdmatag_wr_addr_s2 <= snpdp_rdmatag_wr_addr_s2
    evicttag_addr_px2 <= evicttag_evicttag_addr_px2
    evict_addr <= evicttag_evict_addr
    sctag_dram_addr <= evicttag_sctag_dram_addr
    lkup_addr_c1 <= evicttag_lkup_addr_c1
    mb_write_addr <= evicttag_mb_write_addr
    wb_write_addr <= evicttag_wb_write_addr
    vuad_idx_c3 <= evicttag_vuad_idx_c3
    evicttag_wb_read_data <= wb_read_data[39..6]
    evicttag_rdma_read_data <= rdma_read_data[39..6]
    rdma_read_data <= rdmatag_dout
    rdmat_cam_match_c2 <= rdmatag_match
    rdmatag_adr_w <= cat(lit(0, width: 12), rdmat_wr_wl_s2)
    rdmatag_din <= cat(rdmatag_wr_addr_s2, lit(0, width: 6))
    rdmatag_adr_r <= cat(lit(0, width: 12), rdmat_read_wl)
    rdmat_wr_entry_s1 <= rdmatctl_rdmat_wr_entry_s1
    rdmat_pick_vec <= rdmatctl_rdmat_pick_vec
    rdmatctl_mbctl_dep_mbid <= rdmatctl_rdmatctl_mbctl_dep_mbid
    rdmat_wr_wl_s2 <= rdmatctl_rdmat_wr_wl_s2
    sctag_scbuf_fbwr_wl_r2 <= rdmatctl_sctag_scbuf_fbwr_wl_r2
    sctag_scbuf_fbrd_wl_c3 <= rdmatctl_sctag_scbuf_fbrd_wl_c3
    sctag_scbuf_word_c7 <= rdmatctl_sctag_scbuf_word_c7
    sctag_scbuf_fbwr_wen_r2 <= rdmatctl_sctag_scbuf_fbwr_wen_r2
    sctag_scbuf_ctag_c7 <= rdmatctl_sctag_scbuf_ctag_c7
    rdmatctl_rdmat_cam_match_c2 <= rdmat_cam_match_c2[3..0]
    sctag_dbgbus_out <= dbgdp_sctag_dbgbus_out
    dbgdp_arbdp_dbg_addr_c3 <= cat(dir_cam_addr_c3[25..0], arbdp_dbg_addr_c3)
    retdp_data_c6_tmp <= retbuf1_retdp_data_c7
    retdp_ecc_c6_tmp <= retbuf1_retdp_ecc_c7
    retbuf1_retdp_data_c7_buf <= cat(
      scdata_sctag_decc_c6[155..124], scdata_sctag_decc_c6[116..85], scdata_sctag_decc_c6[77..46],
      scdata_sctag_decc_c6[38..7]
    )
    retbuf1_retdp_ecc_c7_buf <= cat(
      scdata_sctag_decc_c6[123..117], scdata_sctag_decc_c6[84..78], scdata_sctag_decc_c6[45..39],
      scdata_sctag_decc_c6[6..0]
    )
    retdp_data_c7_buf <= retdp_retdp_data_c7_buf
    retdp_ecc_c7_buf <= retdp_retdp_ecc_c7_buf
    retdp_scdata_sctag_decc_c6 <= cat(
      retdp_data_c6_tmp[127..96], retdp_ecc_c6_tmp[27..21], retdp_data_c6_tmp[95..64],
      retdp_ecc_c6_tmp[20..14], retdp_data_c6_tmp[63..32], retdp_ecc_c6_tmp[13..7],
      retdp_data_c6_tmp[31..0], retdp_ecc_c6_tmp[6..0]
    )
    retdp_data_c7 <= retbuf2_retdp_data_c7
    retdp_ecc_c7 <= retbuf2_retdp_ecc_c7
    sctag_scbuf_stdecc_c3 <= scbufrep_sctag_scbuf_stdecc_c3
    inval_mask_dcd_c4 <= dirrep_inval_mask_dcd_c4
    dc_rdwr_row_en_c4 <= dirrep_dc_rdwr_row_en_c4
    dc_rdwr_panel_dec_c4 <= dirrep_dc_rdwr_panel_dec_c4
    dc_lkup_row_dec_c4 <= dirrep_dc_lkup_row_dec_c4
    dc_lkup_panel_dec_c4 <= dirrep_dc_lkup_panel_dec_c4
    wr_dc_dir_entry_c4 <= dirrep_wr_dc_dir_entry_c4
    inval_mask_icd_c4 <= dirrep_inval_mask_icd_c4
    ic_rdwr_row_en_c4 <= dirrep_ic_rdwr_row_en_c4
    ic_rdwr_panel_dec_c4 <= dirrep_ic_rdwr_panel_dec_c4
    ic_lkup_row_dec_c4 <= dirrep_ic_lkup_row_dec_c4
    ic_lkup_panel_dec_c4 <= dirrep_ic_lkup_panel_dec_c4
    wr_ic_dir_entry_c4 <= dirrep_wr_ic_dir_entry_c4
    data_in_h_r0 <= subarray_0_dout
    subarray_0_din <= cat(
      lit(0, width: 4), io_left_array_data_in_buf_top[25], io_left_array_data_in_buf_top[25],
      io_left_array_data_in_buf_top[25], io_left_array_data_in_buf_top[25],
      io_left_array_data_in_buf_top[24], io_left_array_data_in_buf_top[24],
      io_left_array_data_in_buf_top[24], io_left_array_data_in_buf_top[24],
      io_left_array_data_in_buf_top[23], io_left_array_data_in_buf_top[23],
      io_left_array_data_in_buf_top[23], io_left_array_data_in_buf_top[23],
      io_left_array_data_in_buf_top[22], io_left_array_data_in_buf_top[22],
      io_left_array_data_in_buf_top[22], io_left_array_data_in_buf_top[22],
      io_left_array_data_in_buf_top[21], io_left_array_data_in_buf_top[21],
      io_left_array_data_in_buf_top[21], io_left_array_data_in_buf_top[21],
      io_left_array_data_in_buf_top[20], io_left_array_data_in_buf_top[20],
      io_left_array_data_in_buf_top[20], io_left_array_data_in_buf_top[20],
      io_left_array_data_in_buf_top[19], io_left_array_data_in_buf_top[19],
      io_left_array_data_in_buf_top[19], io_left_array_data_in_buf_top[19],
      io_left_array_data_in_buf_top[18], io_left_array_data_in_buf_top[18],
      io_left_array_data_in_buf_top[18], io_left_array_data_in_buf_top[18],
      io_left_array_data_in_buf_top[17], io_left_array_data_in_buf_top[17],
      io_left_array_data_in_buf_top[17], io_left_array_data_in_buf_top[17],
      io_left_array_data_in_buf_top[16], io_left_array_data_in_buf_top[16],
      io_left_array_data_in_buf_top[16], io_left_array_data_in_buf_top[16],
      io_left_array_data_in_buf_top[15], io_left_array_data_in_buf_top[15],
      io_left_array_data_in_buf_top[15], io_left_array_data_in_buf_top[15],
      io_left_array_data_in_buf_top[14], io_left_array_data_in_buf_top[14],
      io_left_array_data_in_buf_top[14], io_left_array_data_in_buf_top[14],
      io_left_array_data_in_buf_top[13], io_left_array_data_in_buf_top[13],
      io_left_array_data_in_buf_top[13], io_left_array_data_in_buf_top[13],
      io_left_array_data_in_buf_top[12], io_left_array_data_in_buf_top[12],
      io_left_array_data_in_buf_top[12], io_left_array_data_in_buf_top[12],
      io_left_array_data_in_buf_top[11], io_left_array_data_in_buf_top[11],
      io_left_array_data_in_buf_top[11], io_left_array_data_in_buf_top[11],
      io_left_array_data_in_buf_top[10], io_left_array_data_in_buf_top[10],
      io_left_array_data_in_buf_top[10], io_left_array_data_in_buf_top[10],
      io_left_array_data_in_buf_top[9], io_left_array_data_in_buf_top[9],
      io_left_array_data_in_buf_top[9], io_left_array_data_in_buf_top[9],
      io_left_array_data_in_buf_top[8], io_left_array_data_in_buf_top[8],
      io_left_array_data_in_buf_top[8], io_left_array_data_in_buf_top[8],
      io_left_array_data_in_buf_top[7], io_left_array_data_in_buf_top[7],
      io_left_array_data_in_buf_top[7], io_left_array_data_in_buf_top[7],
      io_left_array_data_in_buf_top[6], io_left_array_data_in_buf_top[6],
      io_left_array_data_in_buf_top[6], io_left_array_data_in_buf_top[6],
      io_left_array_data_in_buf_top[5], io_left_array_data_in_buf_top[5],
      io_left_array_data_in_buf_top[5], io_left_array_data_in_buf_top[5],
      io_left_array_data_in_buf_top[4], io_left_array_data_in_buf_top[4],
      io_left_array_data_in_buf_top[4], io_left_array_data_in_buf_top[4],
      io_left_array_data_in_buf_top[3], io_left_array_data_in_buf_top[3],
      io_left_array_data_in_buf_top[3], io_left_array_data_in_buf_top[3],
      io_left_array_data_in_buf_top[2], io_left_array_data_in_buf_top[2],
      io_left_array_data_in_buf_top[2], io_left_array_data_in_buf_top[2],
      io_left_array_data_in_buf_top[1], io_left_array_data_in_buf_top[1],
      io_left_array_data_in_buf_top[1], io_left_array_data_in_buf_top[1],
      io_left_array_data_in_buf_top[0], io_left_array_data_in_buf_top[0],
      io_left_array_data_in_buf_top[0], io_left_array_data_in_buf_top[0]
    )
    data_out_col_r0 <= vuadcol_0_data_out_col
    vuadcol_0_data_in_l <= data_in_h_r1[103..0]
    vuadcol_0_data_in_h <= data_in_h_r0[103..0]
    data_in_h_r1 <= subarray_1_dout
    subarray_1_din <= cat(
      lit(0, width: 4), io_left_array_data_in_buf_top[25], io_left_array_data_in_buf_top[25],
      io_left_array_data_in_buf_top[25], io_left_array_data_in_buf_top[25],
      io_left_array_data_in_buf_top[24], io_left_array_data_in_buf_top[24],
      io_left_array_data_in_buf_top[24], io_left_array_data_in_buf_top[24],
      io_left_array_data_in_buf_top[23], io_left_array_data_in_buf_top[23],
      io_left_array_data_in_buf_top[23], io_left_array_data_in_buf_top[23],
      io_left_array_data_in_buf_top[22], io_left_array_data_in_buf_top[22],
      io_left_array_data_in_buf_top[22], io_left_array_data_in_buf_top[22],
      io_left_array_data_in_buf_top[21], io_left_array_data_in_buf_top[21],
      io_left_array_data_in_buf_top[21], io_left_array_data_in_buf_top[21],
      io_left_array_data_in_buf_top[20], io_left_array_data_in_buf_top[20],
      io_left_array_data_in_buf_top[20], io_left_array_data_in_buf_top[20],
      io_left_array_data_in_buf_top[19], io_left_array_data_in_buf_top[19],
      io_left_array_data_in_buf_top[19], io_left_array_data_in_buf_top[19],
      io_left_array_data_in_buf_top[18], io_left_array_data_in_buf_top[18],
      io_left_array_data_in_buf_top[18], io_left_array_data_in_buf_top[18],
      io_left_array_data_in_buf_top[17], io_left_array_data_in_buf_top[17],
      io_left_array_data_in_buf_top[17], io_left_array_data_in_buf_top[17],
      io_left_array_data_in_buf_top[16], io_left_array_data_in_buf_top[16],
      io_left_array_data_in_buf_top[16], io_left_array_data_in_buf_top[16],
      io_left_array_data_in_buf_top[15], io_left_array_data_in_buf_top[15],
      io_left_array_data_in_buf_top[15], io_left_array_data_in_buf_top[15],
      io_left_array_data_in_buf_top[14], io_left_array_data_in_buf_top[14],
      io_left_array_data_in_buf_top[14], io_left_array_data_in_buf_top[14],
      io_left_array_data_in_buf_top[13], io_left_array_data_in_buf_top[13],
      io_left_array_data_in_buf_top[13], io_left_array_data_in_buf_top[13],
      io_left_array_data_in_buf_top[12], io_left_array_data_in_buf_top[12],
      io_left_array_data_in_buf_top[12], io_left_array_data_in_buf_top[12],
      io_left_array_data_in_buf_top[11], io_left_array_data_in_buf_top[11],
      io_left_array_data_in_buf_top[11], io_left_array_data_in_buf_top[11],
      io_left_array_data_in_buf_top[10], io_left_array_data_in_buf_top[10],
      io_left_array_data_in_buf_top[10], io_left_array_data_in_buf_top[10],
      io_left_array_data_in_buf_top[9], io_left_array_data_in_buf_top[9],
      io_left_array_data_in_buf_top[9], io_left_array_data_in_buf_top[9],
      io_left_array_data_in_buf_top[8], io_left_array_data_in_buf_top[8],
      io_left_array_data_in_buf_top[8], io_left_array_data_in_buf_top[8],
      io_left_array_data_in_buf_top[7], io_left_array_data_in_buf_top[7],
      io_left_array_data_in_buf_top[7], io_left_array_data_in_buf_top[7],
      io_left_array_data_in_buf_top[6], io_left_array_data_in_buf_top[6],
      io_left_array_data_in_buf_top[6], io_left_array_data_in_buf_top[6],
      io_left_array_data_in_buf_top[5], io_left_array_data_in_buf_top[5],
      io_left_array_data_in_buf_top[5], io_left_array_data_in_buf_top[5],
      io_left_array_data_in_buf_top[4], io_left_array_data_in_buf_top[4],
      io_left_array_data_in_buf_top[4], io_left_array_data_in_buf_top[4],
      io_left_array_data_in_buf_top[3], io_left_array_data_in_buf_top[3],
      io_left_array_data_in_buf_top[3], io_left_array_data_in_buf_top[3],
      io_left_array_data_in_buf_top[2], io_left_array_data_in_buf_top[2],
      io_left_array_data_in_buf_top[2], io_left_array_data_in_buf_top[2],
      io_left_array_data_in_buf_top[1], io_left_array_data_in_buf_top[1],
      io_left_array_data_in_buf_top[1], io_left_array_data_in_buf_top[1],
      io_left_array_data_in_buf_top[0], io_left_array_data_in_buf_top[0],
      io_left_array_data_in_buf_top[0], io_left_array_data_in_buf_top[0]
    )
    data_in_h_r2 <= subarray_2_dout
    subarray_2_din <= cat(
      lit(0, width: 4), io_left_array_data_in_buf_top[25], io_left_array_data_in_buf_top[25],
      io_left_array_data_in_buf_top[25], io_left_array_data_in_buf_top[25],
      io_left_array_data_in_buf_top[24], io_left_array_data_in_buf_top[24],
      io_left_array_data_in_buf_top[24], io_left_array_data_in_buf_top[24],
      io_left_array_data_in_buf_top[23], io_left_array_data_in_buf_top[23],
      io_left_array_data_in_buf_top[23], io_left_array_data_in_buf_top[23],
      io_left_array_data_in_buf_top[22], io_left_array_data_in_buf_top[22],
      io_left_array_data_in_buf_top[22], io_left_array_data_in_buf_top[22],
      io_left_array_data_in_buf_top[21], io_left_array_data_in_buf_top[21],
      io_left_array_data_in_buf_top[21], io_left_array_data_in_buf_top[21],
      io_left_array_data_in_buf_top[20], io_left_array_data_in_buf_top[20],
      io_left_array_data_in_buf_top[20], io_left_array_data_in_buf_top[20],
      io_left_array_data_in_buf_top[19], io_left_array_data_in_buf_top[19],
      io_left_array_data_in_buf_top[19], io_left_array_data_in_buf_top[19],
      io_left_array_data_in_buf_top[18], io_left_array_data_in_buf_top[18],
      io_left_array_data_in_buf_top[18], io_left_array_data_in_buf_top[18],
      io_left_array_data_in_buf_top[17], io_left_array_data_in_buf_top[17],
      io_left_array_data_in_buf_top[17], io_left_array_data_in_buf_top[17],
      io_left_array_data_in_buf_top[16], io_left_array_data_in_buf_top[16],
      io_left_array_data_in_buf_top[16], io_left_array_data_in_buf_top[16],
      io_left_array_data_in_buf_top[15], io_left_array_data_in_buf_top[15],
      io_left_array_data_in_buf_top[15], io_left_array_data_in_buf_top[15],
      io_left_array_data_in_buf_top[14], io_left_array_data_in_buf_top[14],
      io_left_array_data_in_buf_top[14], io_left_array_data_in_buf_top[14],
      io_left_array_data_in_buf_top[13], io_left_array_data_in_buf_top[13],
      io_left_array_data_in_buf_top[13], io_left_array_data_in_buf_top[13],
      io_left_array_data_in_buf_top[12], io_left_array_data_in_buf_top[12],
      io_left_array_data_in_buf_top[12], io_left_array_data_in_buf_top[12],
      io_left_array_data_in_buf_top[11], io_left_array_data_in_buf_top[11],
      io_left_array_data_in_buf_top[11], io_left_array_data_in_buf_top[11],
      io_left_array_data_in_buf_top[10], io_left_array_data_in_buf_top[10],
      io_left_array_data_in_buf_top[10], io_left_array_data_in_buf_top[10],
      io_left_array_data_in_buf_top[9], io_left_array_data_in_buf_top[9],
      io_left_array_data_in_buf_top[9], io_left_array_data_in_buf_top[9],
      io_left_array_data_in_buf_top[8], io_left_array_data_in_buf_top[8],
      io_left_array_data_in_buf_top[8], io_left_array_data_in_buf_top[8],
      io_left_array_data_in_buf_top[7], io_left_array_data_in_buf_top[7],
      io_left_array_data_in_buf_top[7], io_left_array_data_in_buf_top[7],
      io_left_array_data_in_buf_top[6], io_left_array_data_in_buf_top[6],
      io_left_array_data_in_buf_top[6], io_left_array_data_in_buf_top[6],
      io_left_array_data_in_buf_top[5], io_left_array_data_in_buf_top[5],
      io_left_array_data_in_buf_top[5], io_left_array_data_in_buf_top[5],
      io_left_array_data_in_buf_top[4], io_left_array_data_in_buf_top[4],
      io_left_array_data_in_buf_top[4], io_left_array_data_in_buf_top[4],
      io_left_array_data_in_buf_top[3], io_left_array_data_in_buf_top[3],
      io_left_array_data_in_buf_top[3], io_left_array_data_in_buf_top[3],
      io_left_array_data_in_buf_top[2], io_left_array_data_in_buf_top[2],
      io_left_array_data_in_buf_top[2], io_left_array_data_in_buf_top[2],
      io_left_array_data_in_buf_top[1], io_left_array_data_in_buf_top[1],
      io_left_array_data_in_buf_top[1], io_left_array_data_in_buf_top[1],
      io_left_array_data_in_buf_top[0], io_left_array_data_in_buf_top[0],
      io_left_array_data_in_buf_top[0], io_left_array_data_in_buf_top[0]
    )
    data_out_col_r2 <= vuadcol_2_data_out_col
    vuadcol_2_data_in_l <= data_in_h_r3[103..0]
    vuadcol_2_data_in_h <= data_in_h_r2[103..0]
    data_in_h_r3 <= subarray_3_dout
    subarray_3_din <= cat(
      lit(0, width: 4), io_left_array_data_in_buf_top[25], io_left_array_data_in_buf_top[25],
      io_left_array_data_in_buf_top[25], io_left_array_data_in_buf_top[25],
      io_left_array_data_in_buf_top[24], io_left_array_data_in_buf_top[24],
      io_left_array_data_in_buf_top[24], io_left_array_data_in_buf_top[24],
      io_left_array_data_in_buf_top[23], io_left_array_data_in_buf_top[23],
      io_left_array_data_in_buf_top[23], io_left_array_data_in_buf_top[23],
      io_left_array_data_in_buf_top[22], io_left_array_data_in_buf_top[22],
      io_left_array_data_in_buf_top[22], io_left_array_data_in_buf_top[22],
      io_left_array_data_in_buf_top[21], io_left_array_data_in_buf_top[21],
      io_left_array_data_in_buf_top[21], io_left_array_data_in_buf_top[21],
      io_left_array_data_in_buf_top[20], io_left_array_data_in_buf_top[20],
      io_left_array_data_in_buf_top[20], io_left_array_data_in_buf_top[20],
      io_left_array_data_in_buf_top[19], io_left_array_data_in_buf_top[19],
      io_left_array_data_in_buf_top[19], io_left_array_data_in_buf_top[19],
      io_left_array_data_in_buf_top[18], io_left_array_data_in_buf_top[18],
      io_left_array_data_in_buf_top[18], io_left_array_data_in_buf_top[18],
      io_left_array_data_in_buf_top[17], io_left_array_data_in_buf_top[17],
      io_left_array_data_in_buf_top[17], io_left_array_data_in_buf_top[17],
      io_left_array_data_in_buf_top[16], io_left_array_data_in_buf_top[16],
      io_left_array_data_in_buf_top[16], io_left_array_data_in_buf_top[16],
      io_left_array_data_in_buf_top[15], io_left_array_data_in_buf_top[15],
      io_left_array_data_in_buf_top[15], io_left_array_data_in_buf_top[15],
      io_left_array_data_in_buf_top[14], io_left_array_data_in_buf_top[14],
      io_left_array_data_in_buf_top[14], io_left_array_data_in_buf_top[14],
      io_left_array_data_in_buf_top[13], io_left_array_data_in_buf_top[13],
      io_left_array_data_in_buf_top[13], io_left_array_data_in_buf_top[13],
      io_left_array_data_in_buf_top[12], io_left_array_data_in_buf_top[12],
      io_left_array_data_in_buf_top[12], io_left_array_data_in_buf_top[12],
      io_left_array_data_in_buf_top[11], io_left_array_data_in_buf_top[11],
      io_left_array_data_in_buf_top[11], io_left_array_data_in_buf_top[11],
      io_left_array_data_in_buf_top[10], io_left_array_data_in_buf_top[10],
      io_left_array_data_in_buf_top[10], io_left_array_data_in_buf_top[10],
      io_left_array_data_in_buf_top[9], io_left_array_data_in_buf_top[9],
      io_left_array_data_in_buf_top[9], io_left_array_data_in_buf_top[9],
      io_left_array_data_in_buf_top[8], io_left_array_data_in_buf_top[8],
      io_left_array_data_in_buf_top[8], io_left_array_data_in_buf_top[8],
      io_left_array_data_in_buf_top[7], io_left_array_data_in_buf_top[7],
      io_left_array_data_in_buf_top[7], io_left_array_data_in_buf_top[7],
      io_left_array_data_in_buf_top[6], io_left_array_data_in_buf_top[6],
      io_left_array_data_in_buf_top[6], io_left_array_data_in_buf_top[6],
      io_left_array_data_in_buf_top[5], io_left_array_data_in_buf_top[5],
      io_left_array_data_in_buf_top[5], io_left_array_data_in_buf_top[5],
      io_left_array_data_in_buf_top[4], io_left_array_data_in_buf_top[4],
      io_left_array_data_in_buf_top[4], io_left_array_data_in_buf_top[4],
      io_left_array_data_in_buf_top[3], io_left_array_data_in_buf_top[3],
      io_left_array_data_in_buf_top[3], io_left_array_data_in_buf_top[3],
      io_left_array_data_in_buf_top[2], io_left_array_data_in_buf_top[2],
      io_left_array_data_in_buf_top[2], io_left_array_data_in_buf_top[2],
      io_left_array_data_in_buf_top[1], io_left_array_data_in_buf_top[1],
      io_left_array_data_in_buf_top[1], io_left_array_data_in_buf_top[1],
      io_left_array_data_in_buf_top[0], io_left_array_data_in_buf_top[0],
      io_left_array_data_in_buf_top[0], io_left_array_data_in_buf_top[0]
    )
    io_left_array_data_in <= ua_dp_vuad_array_wr_data_c4
    data_in_h_r4 <= subarray_4_dout
    subarray_4_din <= cat(
      lit(0, width: 4), io_left_array_data_in_buf_bottom[25], io_left_array_data_in_buf_bottom[25],
      io_left_array_data_in_buf_bottom[25], io_left_array_data_in_buf_bottom[25],
      io_left_array_data_in_buf_bottom[24], io_left_array_data_in_buf_bottom[24],
      io_left_array_data_in_buf_bottom[24], io_left_array_data_in_buf_bottom[24],
      io_left_array_data_in_buf_bottom[23], io_left_array_data_in_buf_bottom[23],
      io_left_array_data_in_buf_bottom[23], io_left_array_data_in_buf_bottom[23],
      io_left_array_data_in_buf_bottom[22], io_left_array_data_in_buf_bottom[22],
      io_left_array_data_in_buf_bottom[22], io_left_array_data_in_buf_bottom[22],
      io_left_array_data_in_buf_bottom[21], io_left_array_data_in_buf_bottom[21],
      io_left_array_data_in_buf_bottom[21], io_left_array_data_in_buf_bottom[21],
      io_left_array_data_in_buf_bottom[20], io_left_array_data_in_buf_bottom[20],
      io_left_array_data_in_buf_bottom[20], io_left_array_data_in_buf_bottom[20],
      io_left_array_data_in_buf_bottom[19], io_left_array_data_in_buf_bottom[19],
      io_left_array_data_in_buf_bottom[19], io_left_array_data_in_buf_bottom[19],
      io_left_array_data_in_buf_bottom[18], io_left_array_data_in_buf_bottom[18],
      io_left_array_data_in_buf_bottom[18], io_left_array_data_in_buf_bottom[18],
      io_left_array_data_in_buf_bottom[17], io_left_array_data_in_buf_bottom[17],
      io_left_array_data_in_buf_bottom[17], io_left_array_data_in_buf_bottom[17],
      io_left_array_data_in_buf_bottom[16], io_left_array_data_in_buf_bottom[16],
      io_left_array_data_in_buf_bottom[16], io_left_array_data_in_buf_bottom[16],
      io_left_array_data_in_buf_bottom[15], io_left_array_data_in_buf_bottom[15],
      io_left_array_data_in_buf_bottom[15], io_left_array_data_in_buf_bottom[15],
      io_left_array_data_in_buf_bottom[14], io_left_array_data_in_buf_bottom[14],
      io_left_array_data_in_buf_bottom[14], io_left_array_data_in_buf_bottom[14],
      io_left_array_data_in_buf_bottom[13], io_left_array_data_in_buf_bottom[13],
      io_left_array_data_in_buf_bottom[13], io_left_array_data_in_buf_bottom[13],
      io_left_array_data_in_buf_bottom[12], io_left_array_data_in_buf_bottom[12],
      io_left_array_data_in_buf_bottom[12], io_left_array_data_in_buf_bottom[12],
      io_left_array_data_in_buf_bottom[11], io_left_array_data_in_buf_bottom[11],
      io_left_array_data_in_buf_bottom[11], io_left_array_data_in_buf_bottom[11],
      io_left_array_data_in_buf_bottom[10], io_left_array_data_in_buf_bottom[10],
      io_left_array_data_in_buf_bottom[10], io_left_array_data_in_buf_bottom[10],
      io_left_array_data_in_buf_bottom[9], io_left_array_data_in_buf_bottom[9],
      io_left_array_data_in_buf_bottom[9], io_left_array_data_in_buf_bottom[9],
      io_left_array_data_in_buf_bottom[8], io_left_array_data_in_buf_bottom[8],
      io_left_array_data_in_buf_bottom[8], io_left_array_data_in_buf_bottom[8],
      io_left_array_data_in_buf_bottom[7], io_left_array_data_in_buf_bottom[7],
      io_left_array_data_in_buf_bottom[7], io_left_array_data_in_buf_bottom[7],
      io_left_array_data_in_buf_bottom[6], io_left_array_data_in_buf_bottom[6],
      io_left_array_data_in_buf_bottom[6], io_left_array_data_in_buf_bottom[6],
      io_left_array_data_in_buf_bottom[5], io_left_array_data_in_buf_bottom[5],
      io_left_array_data_in_buf_bottom[5], io_left_array_data_in_buf_bottom[5],
      io_left_array_data_in_buf_bottom[4], io_left_array_data_in_buf_bottom[4],
      io_left_array_data_in_buf_bottom[4], io_left_array_data_in_buf_bottom[4],
      io_left_array_data_in_buf_bottom[3], io_left_array_data_in_buf_bottom[3],
      io_left_array_data_in_buf_bottom[3], io_left_array_data_in_buf_bottom[3],
      io_left_array_data_in_buf_bottom[2], io_left_array_data_in_buf_bottom[2],
      io_left_array_data_in_buf_bottom[2], io_left_array_data_in_buf_bottom[2],
      io_left_array_data_in_buf_bottom[1], io_left_array_data_in_buf_bottom[1],
      io_left_array_data_in_buf_bottom[1], io_left_array_data_in_buf_bottom[1],
      io_left_array_data_in_buf_bottom[0], io_left_array_data_in_buf_bottom[0],
      io_left_array_data_in_buf_bottom[0], io_left_array_data_in_buf_bottom[0]
    )
    data_out_col_r4 <= vuadcol_4_data_out_col
    vuadcol_4_data_in_l <= data_in_h_r5[103..0]
    vuadcol_4_data_in_h <= data_in_h_r4[103..0]
    data_in_h_r5 <= subarray_5_dout
    subarray_5_din <= cat(
      lit(0, width: 4), io_left_array_data_in_buf_bottom[25], io_left_array_data_in_buf_bottom[25],
      io_left_array_data_in_buf_bottom[25], io_left_array_data_in_buf_bottom[25],
      io_left_array_data_in_buf_bottom[24], io_left_array_data_in_buf_bottom[24],
      io_left_array_data_in_buf_bottom[24], io_left_array_data_in_buf_bottom[24],
      io_left_array_data_in_buf_bottom[23], io_left_array_data_in_buf_bottom[23],
      io_left_array_data_in_buf_bottom[23], io_left_array_data_in_buf_bottom[23],
      io_left_array_data_in_buf_bottom[22], io_left_array_data_in_buf_bottom[22],
      io_left_array_data_in_buf_bottom[22], io_left_array_data_in_buf_bottom[22],
      io_left_array_data_in_buf_bottom[21], io_left_array_data_in_buf_bottom[21],
      io_left_array_data_in_buf_bottom[21], io_left_array_data_in_buf_bottom[21],
      io_left_array_data_in_buf_bottom[20], io_left_array_data_in_buf_bottom[20],
      io_left_array_data_in_buf_bottom[20], io_left_array_data_in_buf_bottom[20],
      io_left_array_data_in_buf_bottom[19], io_left_array_data_in_buf_bottom[19],
      io_left_array_data_in_buf_bottom[19], io_left_array_data_in_buf_bottom[19],
      io_left_array_data_in_buf_bottom[18], io_left_array_data_in_buf_bottom[18],
      io_left_array_data_in_buf_bottom[18], io_left_array_data_in_buf_bottom[18],
      io_left_array_data_in_buf_bottom[17], io_left_array_data_in_buf_bottom[17],
      io_left_array_data_in_buf_bottom[17], io_left_array_data_in_buf_bottom[17],
      io_left_array_data_in_buf_bottom[16], io_left_array_data_in_buf_bottom[16],
      io_left_array_data_in_buf_bottom[16], io_left_array_data_in_buf_bottom[16],
      io_left_array_data_in_buf_bottom[15], io_left_array_data_in_buf_bottom[15],
      io_left_array_data_in_buf_bottom[15], io_left_array_data_in_buf_bottom[15],
      io_left_array_data_in_buf_bottom[14], io_left_array_data_in_buf_bottom[14],
      io_left_array_data_in_buf_bottom[14], io_left_array_data_in_buf_bottom[14],
      io_left_array_data_in_buf_bottom[13], io_left_array_data_in_buf_bottom[13],
      io_left_array_data_in_buf_bottom[13], io_left_array_data_in_buf_bottom[13],
      io_left_array_data_in_buf_bottom[12], io_left_array_data_in_buf_bottom[12],
      io_left_array_data_in_buf_bottom[12], io_left_array_data_in_buf_bottom[12],
      io_left_array_data_in_buf_bottom[11], io_left_array_data_in_buf_bottom[11],
      io_left_array_data_in_buf_bottom[11], io_left_array_data_in_buf_bottom[11],
      io_left_array_data_in_buf_bottom[10], io_left_array_data_in_buf_bottom[10],
      io_left_array_data_in_buf_bottom[10], io_left_array_data_in_buf_bottom[10],
      io_left_array_data_in_buf_bottom[9], io_left_array_data_in_buf_bottom[9],
      io_left_array_data_in_buf_bottom[9], io_left_array_data_in_buf_bottom[9],
      io_left_array_data_in_buf_bottom[8], io_left_array_data_in_buf_bottom[8],
      io_left_array_data_in_buf_bottom[8], io_left_array_data_in_buf_bottom[8],
      io_left_array_data_in_buf_bottom[7], io_left_array_data_in_buf_bottom[7],
      io_left_array_data_in_buf_bottom[7], io_left_array_data_in_buf_bottom[7],
      io_left_array_data_in_buf_bottom[6], io_left_array_data_in_buf_bottom[6],
      io_left_array_data_in_buf_bottom[6], io_left_array_data_in_buf_bottom[6],
      io_left_array_data_in_buf_bottom[5], io_left_array_data_in_buf_bottom[5],
      io_left_array_data_in_buf_bottom[5], io_left_array_data_in_buf_bottom[5],
      io_left_array_data_in_buf_bottom[4], io_left_array_data_in_buf_bottom[4],
      io_left_array_data_in_buf_bottom[4], io_left_array_data_in_buf_bottom[4],
      io_left_array_data_in_buf_bottom[3], io_left_array_data_in_buf_bottom[3],
      io_left_array_data_in_buf_bottom[3], io_left_array_data_in_buf_bottom[3],
      io_left_array_data_in_buf_bottom[2], io_left_array_data_in_buf_bottom[2],
      io_left_array_data_in_buf_bottom[2], io_left_array_data_in_buf_bottom[2],
      io_left_array_data_in_buf_bottom[1], io_left_array_data_in_buf_bottom[1],
      io_left_array_data_in_buf_bottom[1], io_left_array_data_in_buf_bottom[1],
      io_left_array_data_in_buf_bottom[0], io_left_array_data_in_buf_bottom[0],
      io_left_array_data_in_buf_bottom[0], io_left_array_data_in_buf_bottom[0]
    )
    data_in_h_r6 <= subarray_6_dout
    subarray_6_din <= cat(
      lit(0, width: 4), io_left_array_data_in_buf_bottom[25], io_left_array_data_in_buf_bottom[25],
      io_left_array_data_in_buf_bottom[25], io_left_array_data_in_buf_bottom[25],
      io_left_array_data_in_buf_bottom[24], io_left_array_data_in_buf_bottom[24],
      io_left_array_data_in_buf_bottom[24], io_left_array_data_in_buf_bottom[24],
      io_left_array_data_in_buf_bottom[23], io_left_array_data_in_buf_bottom[23],
      io_left_array_data_in_buf_bottom[23], io_left_array_data_in_buf_bottom[23],
      io_left_array_data_in_buf_bottom[22], io_left_array_data_in_buf_bottom[22],
      io_left_array_data_in_buf_bottom[22], io_left_array_data_in_buf_bottom[22],
      io_left_array_data_in_buf_bottom[21], io_left_array_data_in_buf_bottom[21],
      io_left_array_data_in_buf_bottom[21], io_left_array_data_in_buf_bottom[21],
      io_left_array_data_in_buf_bottom[20], io_left_array_data_in_buf_bottom[20],
      io_left_array_data_in_buf_bottom[20], io_left_array_data_in_buf_bottom[20],
      io_left_array_data_in_buf_bottom[19], io_left_array_data_in_buf_bottom[19],
      io_left_array_data_in_buf_bottom[19], io_left_array_data_in_buf_bottom[19],
      io_left_array_data_in_buf_bottom[18], io_left_array_data_in_buf_bottom[18],
      io_left_array_data_in_buf_bottom[18], io_left_array_data_in_buf_bottom[18],
      io_left_array_data_in_buf_bottom[17], io_left_array_data_in_buf_bottom[17],
      io_left_array_data_in_buf_bottom[17], io_left_array_data_in_buf_bottom[17],
      io_left_array_data_in_buf_bottom[16], io_left_array_data_in_buf_bottom[16],
      io_left_array_data_in_buf_bottom[16], io_left_array_data_in_buf_bottom[16],
      io_left_array_data_in_buf_bottom[15], io_left_array_data_in_buf_bottom[15],
      io_left_array_data_in_buf_bottom[15], io_left_array_data_in_buf_bottom[15],
      io_left_array_data_in_buf_bottom[14], io_left_array_data_in_buf_bottom[14],
      io_left_array_data_in_buf_bottom[14], io_left_array_data_in_buf_bottom[14],
      io_left_array_data_in_buf_bottom[13], io_left_array_data_in_buf_bottom[13],
      io_left_array_data_in_buf_bottom[13], io_left_array_data_in_buf_bottom[13],
      io_left_array_data_in_buf_bottom[12], io_left_array_data_in_buf_bottom[12],
      io_left_array_data_in_buf_bottom[12], io_left_array_data_in_buf_bottom[12],
      io_left_array_data_in_buf_bottom[11], io_left_array_data_in_buf_bottom[11],
      io_left_array_data_in_buf_bottom[11], io_left_array_data_in_buf_bottom[11],
      io_left_array_data_in_buf_bottom[10], io_left_array_data_in_buf_bottom[10],
      io_left_array_data_in_buf_bottom[10], io_left_array_data_in_buf_bottom[10],
      io_left_array_data_in_buf_bottom[9], io_left_array_data_in_buf_bottom[9],
      io_left_array_data_in_buf_bottom[9], io_left_array_data_in_buf_bottom[9],
      io_left_array_data_in_buf_bottom[8], io_left_array_data_in_buf_bottom[8],
      io_left_array_data_in_buf_bottom[8], io_left_array_data_in_buf_bottom[8],
      io_left_array_data_in_buf_bottom[7], io_left_array_data_in_buf_bottom[7],
      io_left_array_data_in_buf_bottom[7], io_left_array_data_in_buf_bottom[7],
      io_left_array_data_in_buf_bottom[6], io_left_array_data_in_buf_bottom[6],
      io_left_array_data_in_buf_bottom[6], io_left_array_data_in_buf_bottom[6],
      io_left_array_data_in_buf_bottom[5], io_left_array_data_in_buf_bottom[5],
      io_left_array_data_in_buf_bottom[5], io_left_array_data_in_buf_bottom[5],
      io_left_array_data_in_buf_bottom[4], io_left_array_data_in_buf_bottom[4],
      io_left_array_data_in_buf_bottom[4], io_left_array_data_in_buf_bottom[4],
      io_left_array_data_in_buf_bottom[3], io_left_array_data_in_buf_bottom[3],
      io_left_array_data_in_buf_bottom[3], io_left_array_data_in_buf_bottom[3],
      io_left_array_data_in_buf_bottom[2], io_left_array_data_in_buf_bottom[2],
      io_left_array_data_in_buf_bottom[2], io_left_array_data_in_buf_bottom[2],
      io_left_array_data_in_buf_bottom[1], io_left_array_data_in_buf_bottom[1],
      io_left_array_data_in_buf_bottom[1], io_left_array_data_in_buf_bottom[1],
      io_left_array_data_in_buf_bottom[0], io_left_array_data_in_buf_bottom[0],
      io_left_array_data_in_buf_bottom[0], io_left_array_data_in_buf_bottom[0]
    )
    data_out_col_r6 <= vuadcol_6_data_out_col
    vuadcol_6_data_in_l <= data_in_h_r7[103..0]
    vuadcol_6_data_in_h <= data_in_h_r6[103..0]
    data_in_h_r7 <= subarray_7_dout
    subarray_7_din <= cat(
      lit(0, width: 4), io_left_array_data_in_buf_bottom[25], io_left_array_data_in_buf_bottom[25],
      io_left_array_data_in_buf_bottom[25], io_left_array_data_in_buf_bottom[25],
      io_left_array_data_in_buf_bottom[24], io_left_array_data_in_buf_bottom[24],
      io_left_array_data_in_buf_bottom[24], io_left_array_data_in_buf_bottom[24],
      io_left_array_data_in_buf_bottom[23], io_left_array_data_in_buf_bottom[23],
      io_left_array_data_in_buf_bottom[23], io_left_array_data_in_buf_bottom[23],
      io_left_array_data_in_buf_bottom[22], io_left_array_data_in_buf_bottom[22],
      io_left_array_data_in_buf_bottom[22], io_left_array_data_in_buf_bottom[22],
      io_left_array_data_in_buf_bottom[21], io_left_array_data_in_buf_bottom[21],
      io_left_array_data_in_buf_bottom[21], io_left_array_data_in_buf_bottom[21],
      io_left_array_data_in_buf_bottom[20], io_left_array_data_in_buf_bottom[20],
      io_left_array_data_in_buf_bottom[20], io_left_array_data_in_buf_bottom[20],
      io_left_array_data_in_buf_bottom[19], io_left_array_data_in_buf_bottom[19],
      io_left_array_data_in_buf_bottom[19], io_left_array_data_in_buf_bottom[19],
      io_left_array_data_in_buf_bottom[18], io_left_array_data_in_buf_bottom[18],
      io_left_array_data_in_buf_bottom[18], io_left_array_data_in_buf_bottom[18],
      io_left_array_data_in_buf_bottom[17], io_left_array_data_in_buf_bottom[17],
      io_left_array_data_in_buf_bottom[17], io_left_array_data_in_buf_bottom[17],
      io_left_array_data_in_buf_bottom[16], io_left_array_data_in_buf_bottom[16],
      io_left_array_data_in_buf_bottom[16], io_left_array_data_in_buf_bottom[16],
      io_left_array_data_in_buf_bottom[15], io_left_array_data_in_buf_bottom[15],
      io_left_array_data_in_buf_bottom[15], io_left_array_data_in_buf_bottom[15],
      io_left_array_data_in_buf_bottom[14], io_left_array_data_in_buf_bottom[14],
      io_left_array_data_in_buf_bottom[14], io_left_array_data_in_buf_bottom[14],
      io_left_array_data_in_buf_bottom[13], io_left_array_data_in_buf_bottom[13],
      io_left_array_data_in_buf_bottom[13], io_left_array_data_in_buf_bottom[13],
      io_left_array_data_in_buf_bottom[12], io_left_array_data_in_buf_bottom[12],
      io_left_array_data_in_buf_bottom[12], io_left_array_data_in_buf_bottom[12],
      io_left_array_data_in_buf_bottom[11], io_left_array_data_in_buf_bottom[11],
      io_left_array_data_in_buf_bottom[11], io_left_array_data_in_buf_bottom[11],
      io_left_array_data_in_buf_bottom[10], io_left_array_data_in_buf_bottom[10],
      io_left_array_data_in_buf_bottom[10], io_left_array_data_in_buf_bottom[10],
      io_left_array_data_in_buf_bottom[9], io_left_array_data_in_buf_bottom[9],
      io_left_array_data_in_buf_bottom[9], io_left_array_data_in_buf_bottom[9],
      io_left_array_data_in_buf_bottom[8], io_left_array_data_in_buf_bottom[8],
      io_left_array_data_in_buf_bottom[8], io_left_array_data_in_buf_bottom[8],
      io_left_array_data_in_buf_bottom[7], io_left_array_data_in_buf_bottom[7],
      io_left_array_data_in_buf_bottom[7], io_left_array_data_in_buf_bottom[7],
      io_left_array_data_in_buf_bottom[6], io_left_array_data_in_buf_bottom[6],
      io_left_array_data_in_buf_bottom[6], io_left_array_data_in_buf_bottom[6],
      io_left_array_data_in_buf_bottom[5], io_left_array_data_in_buf_bottom[5],
      io_left_array_data_in_buf_bottom[5], io_left_array_data_in_buf_bottom[5],
      io_left_array_data_in_buf_bottom[4], io_left_array_data_in_buf_bottom[4],
      io_left_array_data_in_buf_bottom[4], io_left_array_data_in_buf_bottom[4],
      io_left_array_data_in_buf_bottom[3], io_left_array_data_in_buf_bottom[3],
      io_left_array_data_in_buf_bottom[3], io_left_array_data_in_buf_bottom[3],
      io_left_array_data_in_buf_bottom[2], io_left_array_data_in_buf_bottom[2],
      io_left_array_data_in_buf_bottom[2], io_left_array_data_in_buf_bottom[2],
      io_left_array_data_in_buf_bottom[1], io_left_array_data_in_buf_bottom[1],
      io_left_array_data_in_buf_bottom[1], io_left_array_data_in_buf_bottom[1],
      io_left_array_data_in_buf_bottom[0], io_left_array_data_in_buf_bottom[0],
      io_left_array_data_in_buf_bottom[0], io_left_array_data_in_buf_bottom[0]
    )
    data_in_h_r8 <= subarray_8_dout
    subarray_8_din <= cat(
      lit(0, width: 4), io_right_array_data_in_buf_top[25], io_right_array_data_in_buf_top[25],
      io_right_array_data_in_buf_top[25], io_right_array_data_in_buf_top[25],
      io_right_array_data_in_buf_top[24], io_right_array_data_in_buf_top[24],
      io_right_array_data_in_buf_top[24], io_right_array_data_in_buf_top[24],
      io_right_array_data_in_buf_top[23], io_right_array_data_in_buf_top[23],
      io_right_array_data_in_buf_top[23], io_right_array_data_in_buf_top[23],
      io_right_array_data_in_buf_top[22], io_right_array_data_in_buf_top[22],
      io_right_array_data_in_buf_top[22], io_right_array_data_in_buf_top[22],
      io_right_array_data_in_buf_top[21], io_right_array_data_in_buf_top[21],
      io_right_array_data_in_buf_top[21], io_right_array_data_in_buf_top[21],
      io_right_array_data_in_buf_top[20], io_right_array_data_in_buf_top[20],
      io_right_array_data_in_buf_top[20], io_right_array_data_in_buf_top[20],
      io_right_array_data_in_buf_top[19], io_right_array_data_in_buf_top[19],
      io_right_array_data_in_buf_top[19], io_right_array_data_in_buf_top[19],
      io_right_array_data_in_buf_top[18], io_right_array_data_in_buf_top[18],
      io_right_array_data_in_buf_top[18], io_right_array_data_in_buf_top[18],
      io_right_array_data_in_buf_top[17], io_right_array_data_in_buf_top[17],
      io_right_array_data_in_buf_top[17], io_right_array_data_in_buf_top[17],
      io_right_array_data_in_buf_top[16], io_right_array_data_in_buf_top[16],
      io_right_array_data_in_buf_top[16], io_right_array_data_in_buf_top[16],
      io_right_array_data_in_buf_top[15], io_right_array_data_in_buf_top[15],
      io_right_array_data_in_buf_top[15], io_right_array_data_in_buf_top[15],
      io_right_array_data_in_buf_top[14], io_right_array_data_in_buf_top[14],
      io_right_array_data_in_buf_top[14], io_right_array_data_in_buf_top[14],
      io_right_array_data_in_buf_top[13], io_right_array_data_in_buf_top[13],
      io_right_array_data_in_buf_top[13], io_right_array_data_in_buf_top[13],
      io_right_array_data_in_buf_top[12], io_right_array_data_in_buf_top[12],
      io_right_array_data_in_buf_top[12], io_right_array_data_in_buf_top[12],
      io_right_array_data_in_buf_top[11], io_right_array_data_in_buf_top[11],
      io_right_array_data_in_buf_top[11], io_right_array_data_in_buf_top[11],
      io_right_array_data_in_buf_top[10], io_right_array_data_in_buf_top[10],
      io_right_array_data_in_buf_top[10], io_right_array_data_in_buf_top[10],
      io_right_array_data_in_buf_top[9], io_right_array_data_in_buf_top[9],
      io_right_array_data_in_buf_top[9], io_right_array_data_in_buf_top[9],
      io_right_array_data_in_buf_top[8], io_right_array_data_in_buf_top[8],
      io_right_array_data_in_buf_top[8], io_right_array_data_in_buf_top[8],
      io_right_array_data_in_buf_top[7], io_right_array_data_in_buf_top[7],
      io_right_array_data_in_buf_top[7], io_right_array_data_in_buf_top[7],
      io_right_array_data_in_buf_top[6], io_right_array_data_in_buf_top[6],
      io_right_array_data_in_buf_top[6], io_right_array_data_in_buf_top[6],
      io_right_array_data_in_buf_top[5], io_right_array_data_in_buf_top[5],
      io_right_array_data_in_buf_top[5], io_right_array_data_in_buf_top[5],
      io_right_array_data_in_buf_top[4], io_right_array_data_in_buf_top[4],
      io_right_array_data_in_buf_top[4], io_right_array_data_in_buf_top[4],
      io_right_array_data_in_buf_top[3], io_right_array_data_in_buf_top[3],
      io_right_array_data_in_buf_top[3], io_right_array_data_in_buf_top[3],
      io_right_array_data_in_buf_top[2], io_right_array_data_in_buf_top[2],
      io_right_array_data_in_buf_top[2], io_right_array_data_in_buf_top[2],
      io_right_array_data_in_buf_top[1], io_right_array_data_in_buf_top[1],
      io_right_array_data_in_buf_top[1], io_right_array_data_in_buf_top[1],
      io_right_array_data_in_buf_top[0], io_right_array_data_in_buf_top[0],
      io_right_array_data_in_buf_top[0], io_right_array_data_in_buf_top[0]
    )
    data_out_col_r8 <= vuadcol_8_data_out_col
    vuadcol_8_data_in_l <= data_in_h_r9[103..0]
    vuadcol_8_data_in_h <= data_in_h_r8[103..0]
    data_in_h_r9 <= subarray_9_dout
    subarray_9_din <= cat(
      lit(0, width: 4), io_right_array_data_in_buf_top[25], io_right_array_data_in_buf_top[25],
      io_right_array_data_in_buf_top[25], io_right_array_data_in_buf_top[25],
      io_right_array_data_in_buf_top[24], io_right_array_data_in_buf_top[24],
      io_right_array_data_in_buf_top[24], io_right_array_data_in_buf_top[24],
      io_right_array_data_in_buf_top[23], io_right_array_data_in_buf_top[23],
      io_right_array_data_in_buf_top[23], io_right_array_data_in_buf_top[23],
      io_right_array_data_in_buf_top[22], io_right_array_data_in_buf_top[22],
      io_right_array_data_in_buf_top[22], io_right_array_data_in_buf_top[22],
      io_right_array_data_in_buf_top[21], io_right_array_data_in_buf_top[21],
      io_right_array_data_in_buf_top[21], io_right_array_data_in_buf_top[21],
      io_right_array_data_in_buf_top[20], io_right_array_data_in_buf_top[20],
      io_right_array_data_in_buf_top[20], io_right_array_data_in_buf_top[20],
      io_right_array_data_in_buf_top[19], io_right_array_data_in_buf_top[19],
      io_right_array_data_in_buf_top[19], io_right_array_data_in_buf_top[19],
      io_right_array_data_in_buf_top[18], io_right_array_data_in_buf_top[18],
      io_right_array_data_in_buf_top[18], io_right_array_data_in_buf_top[18],
      io_right_array_data_in_buf_top[17], io_right_array_data_in_buf_top[17],
      io_right_array_data_in_buf_top[17], io_right_array_data_in_buf_top[17],
      io_right_array_data_in_buf_top[16], io_right_array_data_in_buf_top[16],
      io_right_array_data_in_buf_top[16], io_right_array_data_in_buf_top[16],
      io_right_array_data_in_buf_top[15], io_right_array_data_in_buf_top[15],
      io_right_array_data_in_buf_top[15], io_right_array_data_in_buf_top[15],
      io_right_array_data_in_buf_top[14], io_right_array_data_in_buf_top[14],
      io_right_array_data_in_buf_top[14], io_right_array_data_in_buf_top[14],
      io_right_array_data_in_buf_top[13], io_right_array_data_in_buf_top[13],
      io_right_array_data_in_buf_top[13], io_right_array_data_in_buf_top[13],
      io_right_array_data_in_buf_top[12], io_right_array_data_in_buf_top[12],
      io_right_array_data_in_buf_top[12], io_right_array_data_in_buf_top[12],
      io_right_array_data_in_buf_top[11], io_right_array_data_in_buf_top[11],
      io_right_array_data_in_buf_top[11], io_right_array_data_in_buf_top[11],
      io_right_array_data_in_buf_top[10], io_right_array_data_in_buf_top[10],
      io_right_array_data_in_buf_top[10], io_right_array_data_in_buf_top[10],
      io_right_array_data_in_buf_top[9], io_right_array_data_in_buf_top[9],
      io_right_array_data_in_buf_top[9], io_right_array_data_in_buf_top[9],
      io_right_array_data_in_buf_top[8], io_right_array_data_in_buf_top[8],
      io_right_array_data_in_buf_top[8], io_right_array_data_in_buf_top[8],
      io_right_array_data_in_buf_top[7], io_right_array_data_in_buf_top[7],
      io_right_array_data_in_buf_top[7], io_right_array_data_in_buf_top[7],
      io_right_array_data_in_buf_top[6], io_right_array_data_in_buf_top[6],
      io_right_array_data_in_buf_top[6], io_right_array_data_in_buf_top[6],
      io_right_array_data_in_buf_top[5], io_right_array_data_in_buf_top[5],
      io_right_array_data_in_buf_top[5], io_right_array_data_in_buf_top[5],
      io_right_array_data_in_buf_top[4], io_right_array_data_in_buf_top[4],
      io_right_array_data_in_buf_top[4], io_right_array_data_in_buf_top[4],
      io_right_array_data_in_buf_top[3], io_right_array_data_in_buf_top[3],
      io_right_array_data_in_buf_top[3], io_right_array_data_in_buf_top[3],
      io_right_array_data_in_buf_top[2], io_right_array_data_in_buf_top[2],
      io_right_array_data_in_buf_top[2], io_right_array_data_in_buf_top[2],
      io_right_array_data_in_buf_top[1], io_right_array_data_in_buf_top[1],
      io_right_array_data_in_buf_top[1], io_right_array_data_in_buf_top[1],
      io_right_array_data_in_buf_top[0], io_right_array_data_in_buf_top[0],
      io_right_array_data_in_buf_top[0], io_right_array_data_in_buf_top[0]
    )
    data_in_h_r10 <= subarray_10_dout
    subarray_10_din <= cat(
      lit(0, width: 4), io_right_array_data_in_buf_top[25], io_right_array_data_in_buf_top[25],
      io_right_array_data_in_buf_top[25], io_right_array_data_in_buf_top[25],
      io_right_array_data_in_buf_top[24], io_right_array_data_in_buf_top[24],
      io_right_array_data_in_buf_top[24], io_right_array_data_in_buf_top[24],
      io_right_array_data_in_buf_top[23], io_right_array_data_in_buf_top[23],
      io_right_array_data_in_buf_top[23], io_right_array_data_in_buf_top[23],
      io_right_array_data_in_buf_top[22], io_right_array_data_in_buf_top[22],
      io_right_array_data_in_buf_top[22], io_right_array_data_in_buf_top[22],
      io_right_array_data_in_buf_top[21], io_right_array_data_in_buf_top[21],
      io_right_array_data_in_buf_top[21], io_right_array_data_in_buf_top[21],
      io_right_array_data_in_buf_top[20], io_right_array_data_in_buf_top[20],
      io_right_array_data_in_buf_top[20], io_right_array_data_in_buf_top[20],
      io_right_array_data_in_buf_top[19], io_right_array_data_in_buf_top[19],
      io_right_array_data_in_buf_top[19], io_right_array_data_in_buf_top[19],
      io_right_array_data_in_buf_top[18], io_right_array_data_in_buf_top[18],
      io_right_array_data_in_buf_top[18], io_right_array_data_in_buf_top[18],
      io_right_array_data_in_buf_top[17], io_right_array_data_in_buf_top[17],
      io_right_array_data_in_buf_top[17], io_right_array_data_in_buf_top[17],
      io_right_array_data_in_buf_top[16], io_right_array_data_in_buf_top[16],
      io_right_array_data_in_buf_top[16], io_right_array_data_in_buf_top[16],
      io_right_array_data_in_buf_top[15], io_right_array_data_in_buf_top[15],
      io_right_array_data_in_buf_top[15], io_right_array_data_in_buf_top[15],
      io_right_array_data_in_buf_top[14], io_right_array_data_in_buf_top[14],
      io_right_array_data_in_buf_top[14], io_right_array_data_in_buf_top[14],
      io_right_array_data_in_buf_top[13], io_right_array_data_in_buf_top[13],
      io_right_array_data_in_buf_top[13], io_right_array_data_in_buf_top[13],
      io_right_array_data_in_buf_top[12], io_right_array_data_in_buf_top[12],
      io_right_array_data_in_buf_top[12], io_right_array_data_in_buf_top[12],
      io_right_array_data_in_buf_top[11], io_right_array_data_in_buf_top[11],
      io_right_array_data_in_buf_top[11], io_right_array_data_in_buf_top[11],
      io_right_array_data_in_buf_top[10], io_right_array_data_in_buf_top[10],
      io_right_array_data_in_buf_top[10], io_right_array_data_in_buf_top[10],
      io_right_array_data_in_buf_top[9], io_right_array_data_in_buf_top[9],
      io_right_array_data_in_buf_top[9], io_right_array_data_in_buf_top[9],
      io_right_array_data_in_buf_top[8], io_right_array_data_in_buf_top[8],
      io_right_array_data_in_buf_top[8], io_right_array_data_in_buf_top[8],
      io_right_array_data_in_buf_top[7], io_right_array_data_in_buf_top[7],
      io_right_array_data_in_buf_top[7], io_right_array_data_in_buf_top[7],
      io_right_array_data_in_buf_top[6], io_right_array_data_in_buf_top[6],
      io_right_array_data_in_buf_top[6], io_right_array_data_in_buf_top[6],
      io_right_array_data_in_buf_top[5], io_right_array_data_in_buf_top[5],
      io_right_array_data_in_buf_top[5], io_right_array_data_in_buf_top[5],
      io_right_array_data_in_buf_top[4], io_right_array_data_in_buf_top[4],
      io_right_array_data_in_buf_top[4], io_right_array_data_in_buf_top[4],
      io_right_array_data_in_buf_top[3], io_right_array_data_in_buf_top[3],
      io_right_array_data_in_buf_top[3], io_right_array_data_in_buf_top[3],
      io_right_array_data_in_buf_top[2], io_right_array_data_in_buf_top[2],
      io_right_array_data_in_buf_top[2], io_right_array_data_in_buf_top[2],
      io_right_array_data_in_buf_top[1], io_right_array_data_in_buf_top[1],
      io_right_array_data_in_buf_top[1], io_right_array_data_in_buf_top[1],
      io_right_array_data_in_buf_top[0], io_right_array_data_in_buf_top[0],
      io_right_array_data_in_buf_top[0], io_right_array_data_in_buf_top[0]
    )
    data_out_col_r10 <= vuadcol_10_data_out_col
    vuadcol_10_data_in_l <= data_in_h_r11[103..0]
    vuadcol_10_data_in_h <= data_in_h_r10[103..0]
    data_in_h_r11 <= subarray_11_dout
    subarray_11_din <= cat(
      lit(0, width: 4), io_right_array_data_in_buf_top[25], io_right_array_data_in_buf_top[25],
      io_right_array_data_in_buf_top[25], io_right_array_data_in_buf_top[25],
      io_right_array_data_in_buf_top[24], io_right_array_data_in_buf_top[24],
      io_right_array_data_in_buf_top[24], io_right_array_data_in_buf_top[24],
      io_right_array_data_in_buf_top[23], io_right_array_data_in_buf_top[23],
      io_right_array_data_in_buf_top[23], io_right_array_data_in_buf_top[23],
      io_right_array_data_in_buf_top[22], io_right_array_data_in_buf_top[22],
      io_right_array_data_in_buf_top[22], io_right_array_data_in_buf_top[22],
      io_right_array_data_in_buf_top[21], io_right_array_data_in_buf_top[21],
      io_right_array_data_in_buf_top[21], io_right_array_data_in_buf_top[21],
      io_right_array_data_in_buf_top[20], io_right_array_data_in_buf_top[20],
      io_right_array_data_in_buf_top[20], io_right_array_data_in_buf_top[20],
      io_right_array_data_in_buf_top[19], io_right_array_data_in_buf_top[19],
      io_right_array_data_in_buf_top[19], io_right_array_data_in_buf_top[19],
      io_right_array_data_in_buf_top[18], io_right_array_data_in_buf_top[18],
      io_right_array_data_in_buf_top[18], io_right_array_data_in_buf_top[18],
      io_right_array_data_in_buf_top[17], io_right_array_data_in_buf_top[17],
      io_right_array_data_in_buf_top[17], io_right_array_data_in_buf_top[17],
      io_right_array_data_in_buf_top[16], io_right_array_data_in_buf_top[16],
      io_right_array_data_in_buf_top[16], io_right_array_data_in_buf_top[16],
      io_right_array_data_in_buf_top[15], io_right_array_data_in_buf_top[15],
      io_right_array_data_in_buf_top[15], io_right_array_data_in_buf_top[15],
      io_right_array_data_in_buf_top[14], io_right_array_data_in_buf_top[14],
      io_right_array_data_in_buf_top[14], io_right_array_data_in_buf_top[14],
      io_right_array_data_in_buf_top[13], io_right_array_data_in_buf_top[13],
      io_right_array_data_in_buf_top[13], io_right_array_data_in_buf_top[13],
      io_right_array_data_in_buf_top[12], io_right_array_data_in_buf_top[12],
      io_right_array_data_in_buf_top[12], io_right_array_data_in_buf_top[12],
      io_right_array_data_in_buf_top[11], io_right_array_data_in_buf_top[11],
      io_right_array_data_in_buf_top[11], io_right_array_data_in_buf_top[11],
      io_right_array_data_in_buf_top[10], io_right_array_data_in_buf_top[10],
      io_right_array_data_in_buf_top[10], io_right_array_data_in_buf_top[10],
      io_right_array_data_in_buf_top[9], io_right_array_data_in_buf_top[9],
      io_right_array_data_in_buf_top[9], io_right_array_data_in_buf_top[9],
      io_right_array_data_in_buf_top[8], io_right_array_data_in_buf_top[8],
      io_right_array_data_in_buf_top[8], io_right_array_data_in_buf_top[8],
      io_right_array_data_in_buf_top[7], io_right_array_data_in_buf_top[7],
      io_right_array_data_in_buf_top[7], io_right_array_data_in_buf_top[7],
      io_right_array_data_in_buf_top[6], io_right_array_data_in_buf_top[6],
      io_right_array_data_in_buf_top[6], io_right_array_data_in_buf_top[6],
      io_right_array_data_in_buf_top[5], io_right_array_data_in_buf_top[5],
      io_right_array_data_in_buf_top[5], io_right_array_data_in_buf_top[5],
      io_right_array_data_in_buf_top[4], io_right_array_data_in_buf_top[4],
      io_right_array_data_in_buf_top[4], io_right_array_data_in_buf_top[4],
      io_right_array_data_in_buf_top[3], io_right_array_data_in_buf_top[3],
      io_right_array_data_in_buf_top[3], io_right_array_data_in_buf_top[3],
      io_right_array_data_in_buf_top[2], io_right_array_data_in_buf_top[2],
      io_right_array_data_in_buf_top[2], io_right_array_data_in_buf_top[2],
      io_right_array_data_in_buf_top[1], io_right_array_data_in_buf_top[1],
      io_right_array_data_in_buf_top[1], io_right_array_data_in_buf_top[1],
      io_right_array_data_in_buf_top[0], io_right_array_data_in_buf_top[0],
      io_right_array_data_in_buf_top[0], io_right_array_data_in_buf_top[0]
    )
    io_right_array_data_in <= vd_dp_vuad_array_wr_data_c4
    data_in_h_r12 <= subarray_12_dout
    subarray_12_din <= cat(
      lit(0, width: 4), io_right_array_data_in_buf_bottom[25], io_right_array_data_in_buf_bottom[25],
      io_right_array_data_in_buf_bottom[25], io_right_array_data_in_buf_bottom[25],
      io_right_array_data_in_buf_bottom[24], io_right_array_data_in_buf_bottom[24],
      io_right_array_data_in_buf_bottom[24], io_right_array_data_in_buf_bottom[24],
      io_right_array_data_in_buf_bottom[23], io_right_array_data_in_buf_bottom[23],
      io_right_array_data_in_buf_bottom[23], io_right_array_data_in_buf_bottom[23],
      io_right_array_data_in_buf_bottom[22], io_right_array_data_in_buf_bottom[22],
      io_right_array_data_in_buf_bottom[22], io_right_array_data_in_buf_bottom[22],
      io_right_array_data_in_buf_bottom[21], io_right_array_data_in_buf_bottom[21],
      io_right_array_data_in_buf_bottom[21], io_right_array_data_in_buf_bottom[21],
      io_right_array_data_in_buf_bottom[20], io_right_array_data_in_buf_bottom[20],
      io_right_array_data_in_buf_bottom[20], io_right_array_data_in_buf_bottom[20],
      io_right_array_data_in_buf_bottom[19], io_right_array_data_in_buf_bottom[19],
      io_right_array_data_in_buf_bottom[19], io_right_array_data_in_buf_bottom[19],
      io_right_array_data_in_buf_bottom[18], io_right_array_data_in_buf_bottom[18],
      io_right_array_data_in_buf_bottom[18], io_right_array_data_in_buf_bottom[18],
      io_right_array_data_in_buf_bottom[17], io_right_array_data_in_buf_bottom[17],
      io_right_array_data_in_buf_bottom[17], io_right_array_data_in_buf_bottom[17],
      io_right_array_data_in_buf_bottom[16], io_right_array_data_in_buf_bottom[16],
      io_right_array_data_in_buf_bottom[16], io_right_array_data_in_buf_bottom[16],
      io_right_array_data_in_buf_bottom[15], io_right_array_data_in_buf_bottom[15],
      io_right_array_data_in_buf_bottom[15], io_right_array_data_in_buf_bottom[15],
      io_right_array_data_in_buf_bottom[14], io_right_array_data_in_buf_bottom[14],
      io_right_array_data_in_buf_bottom[14], io_right_array_data_in_buf_bottom[14],
      io_right_array_data_in_buf_bottom[13], io_right_array_data_in_buf_bottom[13],
      io_right_array_data_in_buf_bottom[13], io_right_array_data_in_buf_bottom[13],
      io_right_array_data_in_buf_bottom[12], io_right_array_data_in_buf_bottom[12],
      io_right_array_data_in_buf_bottom[12], io_right_array_data_in_buf_bottom[12],
      io_right_array_data_in_buf_bottom[11], io_right_array_data_in_buf_bottom[11],
      io_right_array_data_in_buf_bottom[11], io_right_array_data_in_buf_bottom[11],
      io_right_array_data_in_buf_bottom[10], io_right_array_data_in_buf_bottom[10],
      io_right_array_data_in_buf_bottom[10], io_right_array_data_in_buf_bottom[10],
      io_right_array_data_in_buf_bottom[9], io_right_array_data_in_buf_bottom[9],
      io_right_array_data_in_buf_bottom[9], io_right_array_data_in_buf_bottom[9],
      io_right_array_data_in_buf_bottom[8], io_right_array_data_in_buf_bottom[8],
      io_right_array_data_in_buf_bottom[8], io_right_array_data_in_buf_bottom[8],
      io_right_array_data_in_buf_bottom[7], io_right_array_data_in_buf_bottom[7],
      io_right_array_data_in_buf_bottom[7], io_right_array_data_in_buf_bottom[7],
      io_right_array_data_in_buf_bottom[6], io_right_array_data_in_buf_bottom[6],
      io_right_array_data_in_buf_bottom[6], io_right_array_data_in_buf_bottom[6],
      io_right_array_data_in_buf_bottom[5], io_right_array_data_in_buf_bottom[5],
      io_right_array_data_in_buf_bottom[5], io_right_array_data_in_buf_bottom[5],
      io_right_array_data_in_buf_bottom[4], io_right_array_data_in_buf_bottom[4],
      io_right_array_data_in_buf_bottom[4], io_right_array_data_in_buf_bottom[4],
      io_right_array_data_in_buf_bottom[3], io_right_array_data_in_buf_bottom[3],
      io_right_array_data_in_buf_bottom[3], io_right_array_data_in_buf_bottom[3],
      io_right_array_data_in_buf_bottom[2], io_right_array_data_in_buf_bottom[2],
      io_right_array_data_in_buf_bottom[2], io_right_array_data_in_buf_bottom[2],
      io_right_array_data_in_buf_bottom[1], io_right_array_data_in_buf_bottom[1],
      io_right_array_data_in_buf_bottom[1], io_right_array_data_in_buf_bottom[1],
      io_right_array_data_in_buf_bottom[0], io_right_array_data_in_buf_bottom[0],
      io_right_array_data_in_buf_bottom[0], io_right_array_data_in_buf_bottom[0]
    )
    data_out_col_r12 <= vuadcol_12_data_out_col
    vuadcol_12_data_in_l <= data_in_h_r13[103..0]
    vuadcol_12_data_in_h <= data_in_h_r12[103..0]
    data_in_h_r13 <= subarray_13_dout
    subarray_13_din <= cat(
      lit(0, width: 4), io_right_array_data_in_buf_bottom[25], io_right_array_data_in_buf_bottom[25],
      io_right_array_data_in_buf_bottom[25], io_right_array_data_in_buf_bottom[25],
      io_right_array_data_in_buf_bottom[24], io_right_array_data_in_buf_bottom[24],
      io_right_array_data_in_buf_bottom[24], io_right_array_data_in_buf_bottom[24],
      io_right_array_data_in_buf_bottom[23], io_right_array_data_in_buf_bottom[23],
      io_right_array_data_in_buf_bottom[23], io_right_array_data_in_buf_bottom[23],
      io_right_array_data_in_buf_bottom[22], io_right_array_data_in_buf_bottom[22],
      io_right_array_data_in_buf_bottom[22], io_right_array_data_in_buf_bottom[22],
      io_right_array_data_in_buf_bottom[21], io_right_array_data_in_buf_bottom[21],
      io_right_array_data_in_buf_bottom[21], io_right_array_data_in_buf_bottom[21],
      io_right_array_data_in_buf_bottom[20], io_right_array_data_in_buf_bottom[20],
      io_right_array_data_in_buf_bottom[20], io_right_array_data_in_buf_bottom[20],
      io_right_array_data_in_buf_bottom[19], io_right_array_data_in_buf_bottom[19],
      io_right_array_data_in_buf_bottom[19], io_right_array_data_in_buf_bottom[19],
      io_right_array_data_in_buf_bottom[18], io_right_array_data_in_buf_bottom[18],
      io_right_array_data_in_buf_bottom[18], io_right_array_data_in_buf_bottom[18],
      io_right_array_data_in_buf_bottom[17], io_right_array_data_in_buf_bottom[17],
      io_right_array_data_in_buf_bottom[17], io_right_array_data_in_buf_bottom[17],
      io_right_array_data_in_buf_bottom[16], io_right_array_data_in_buf_bottom[16],
      io_right_array_data_in_buf_bottom[16], io_right_array_data_in_buf_bottom[16],
      io_right_array_data_in_buf_bottom[15], io_right_array_data_in_buf_bottom[15],
      io_right_array_data_in_buf_bottom[15], io_right_array_data_in_buf_bottom[15],
      io_right_array_data_in_buf_bottom[14], io_right_array_data_in_buf_bottom[14],
      io_right_array_data_in_buf_bottom[14], io_right_array_data_in_buf_bottom[14],
      io_right_array_data_in_buf_bottom[13], io_right_array_data_in_buf_bottom[13],
      io_right_array_data_in_buf_bottom[13], io_right_array_data_in_buf_bottom[13],
      io_right_array_data_in_buf_bottom[12], io_right_array_data_in_buf_bottom[12],
      io_right_array_data_in_buf_bottom[12], io_right_array_data_in_buf_bottom[12],
      io_right_array_data_in_buf_bottom[11], io_right_array_data_in_buf_bottom[11],
      io_right_array_data_in_buf_bottom[11], io_right_array_data_in_buf_bottom[11],
      io_right_array_data_in_buf_bottom[10], io_right_array_data_in_buf_bottom[10],
      io_right_array_data_in_buf_bottom[10], io_right_array_data_in_buf_bottom[10],
      io_right_array_data_in_buf_bottom[9], io_right_array_data_in_buf_bottom[9],
      io_right_array_data_in_buf_bottom[9], io_right_array_data_in_buf_bottom[9],
      io_right_array_data_in_buf_bottom[8], io_right_array_data_in_buf_bottom[8],
      io_right_array_data_in_buf_bottom[8], io_right_array_data_in_buf_bottom[8],
      io_right_array_data_in_buf_bottom[7], io_right_array_data_in_buf_bottom[7],
      io_right_array_data_in_buf_bottom[7], io_right_array_data_in_buf_bottom[7],
      io_right_array_data_in_buf_bottom[6], io_right_array_data_in_buf_bottom[6],
      io_right_array_data_in_buf_bottom[6], io_right_array_data_in_buf_bottom[6],
      io_right_array_data_in_buf_bottom[5], io_right_array_data_in_buf_bottom[5],
      io_right_array_data_in_buf_bottom[5], io_right_array_data_in_buf_bottom[5],
      io_right_array_data_in_buf_bottom[4], io_right_array_data_in_buf_bottom[4],
      io_right_array_data_in_buf_bottom[4], io_right_array_data_in_buf_bottom[4],
      io_right_array_data_in_buf_bottom[3], io_right_array_data_in_buf_bottom[3],
      io_right_array_data_in_buf_bottom[3], io_right_array_data_in_buf_bottom[3],
      io_right_array_data_in_buf_bottom[2], io_right_array_data_in_buf_bottom[2],
      io_right_array_data_in_buf_bottom[2], io_right_array_data_in_buf_bottom[2],
      io_right_array_data_in_buf_bottom[1], io_right_array_data_in_buf_bottom[1],
      io_right_array_data_in_buf_bottom[1], io_right_array_data_in_buf_bottom[1],
      io_right_array_data_in_buf_bottom[0], io_right_array_data_in_buf_bottom[0],
      io_right_array_data_in_buf_bottom[0], io_right_array_data_in_buf_bottom[0]
    )
    data_in_h_r14 <= subarray_14_dout
    subarray_14_din <= cat(
      lit(0, width: 4), io_right_array_data_in_buf_bottom[25], io_right_array_data_in_buf_bottom[25],
      io_right_array_data_in_buf_bottom[25], io_right_array_data_in_buf_bottom[25],
      io_right_array_data_in_buf_bottom[24], io_right_array_data_in_buf_bottom[24],
      io_right_array_data_in_buf_bottom[24], io_right_array_data_in_buf_bottom[24],
      io_right_array_data_in_buf_bottom[23], io_right_array_data_in_buf_bottom[23],
      io_right_array_data_in_buf_bottom[23], io_right_array_data_in_buf_bottom[23],
      io_right_array_data_in_buf_bottom[22], io_right_array_data_in_buf_bottom[22],
      io_right_array_data_in_buf_bottom[22], io_right_array_data_in_buf_bottom[22],
      io_right_array_data_in_buf_bottom[21], io_right_array_data_in_buf_bottom[21],
      io_right_array_data_in_buf_bottom[21], io_right_array_data_in_buf_bottom[21],
      io_right_array_data_in_buf_bottom[20], io_right_array_data_in_buf_bottom[20],
      io_right_array_data_in_buf_bottom[20], io_right_array_data_in_buf_bottom[20],
      io_right_array_data_in_buf_bottom[19], io_right_array_data_in_buf_bottom[19],
      io_right_array_data_in_buf_bottom[19], io_right_array_data_in_buf_bottom[19],
      io_right_array_data_in_buf_bottom[18], io_right_array_data_in_buf_bottom[18],
      io_right_array_data_in_buf_bottom[18], io_right_array_data_in_buf_bottom[18],
      io_right_array_data_in_buf_bottom[17], io_right_array_data_in_buf_bottom[17],
      io_right_array_data_in_buf_bottom[17], io_right_array_data_in_buf_bottom[17],
      io_right_array_data_in_buf_bottom[16], io_right_array_data_in_buf_bottom[16],
      io_right_array_data_in_buf_bottom[16], io_right_array_data_in_buf_bottom[16],
      io_right_array_data_in_buf_bottom[15], io_right_array_data_in_buf_bottom[15],
      io_right_array_data_in_buf_bottom[15], io_right_array_data_in_buf_bottom[15],
      io_right_array_data_in_buf_bottom[14], io_right_array_data_in_buf_bottom[14],
      io_right_array_data_in_buf_bottom[14], io_right_array_data_in_buf_bottom[14],
      io_right_array_data_in_buf_bottom[13], io_right_array_data_in_buf_bottom[13],
      io_right_array_data_in_buf_bottom[13], io_right_array_data_in_buf_bottom[13],
      io_right_array_data_in_buf_bottom[12], io_right_array_data_in_buf_bottom[12],
      io_right_array_data_in_buf_bottom[12], io_right_array_data_in_buf_bottom[12],
      io_right_array_data_in_buf_bottom[11], io_right_array_data_in_buf_bottom[11],
      io_right_array_data_in_buf_bottom[11], io_right_array_data_in_buf_bottom[11],
      io_right_array_data_in_buf_bottom[10], io_right_array_data_in_buf_bottom[10],
      io_right_array_data_in_buf_bottom[10], io_right_array_data_in_buf_bottom[10],
      io_right_array_data_in_buf_bottom[9], io_right_array_data_in_buf_bottom[9],
      io_right_array_data_in_buf_bottom[9], io_right_array_data_in_buf_bottom[9],
      io_right_array_data_in_buf_bottom[8], io_right_array_data_in_buf_bottom[8],
      io_right_array_data_in_buf_bottom[8], io_right_array_data_in_buf_bottom[8],
      io_right_array_data_in_buf_bottom[7], io_right_array_data_in_buf_bottom[7],
      io_right_array_data_in_buf_bottom[7], io_right_array_data_in_buf_bottom[7],
      io_right_array_data_in_buf_bottom[6], io_right_array_data_in_buf_bottom[6],
      io_right_array_data_in_buf_bottom[6], io_right_array_data_in_buf_bottom[6],
      io_right_array_data_in_buf_bottom[5], io_right_array_data_in_buf_bottom[5],
      io_right_array_data_in_buf_bottom[5], io_right_array_data_in_buf_bottom[5],
      io_right_array_data_in_buf_bottom[4], io_right_array_data_in_buf_bottom[4],
      io_right_array_data_in_buf_bottom[4], io_right_array_data_in_buf_bottom[4],
      io_right_array_data_in_buf_bottom[3], io_right_array_data_in_buf_bottom[3],
      io_right_array_data_in_buf_bottom[3], io_right_array_data_in_buf_bottom[3],
      io_right_array_data_in_buf_bottom[2], io_right_array_data_in_buf_bottom[2],
      io_right_array_data_in_buf_bottom[2], io_right_array_data_in_buf_bottom[2],
      io_right_array_data_in_buf_bottom[1], io_right_array_data_in_buf_bottom[1],
      io_right_array_data_in_buf_bottom[1], io_right_array_data_in_buf_bottom[1],
      io_right_array_data_in_buf_bottom[0], io_right_array_data_in_buf_bottom[0],
      io_right_array_data_in_buf_bottom[0], io_right_array_data_in_buf_bottom[0]
    )
    data_out_col_r14 <= vuadcol_14_data_out_col
    vuadcol_14_data_in_l <= data_in_h_r15[103..0]
    vuadcol_14_data_in_h <= data_in_h_r14[103..0]
    data_in_h_r15 <= subarray_15_dout
    subarray_15_din <= cat(
      lit(0, width: 4), io_right_array_data_in_buf_bottom[25], io_right_array_data_in_buf_bottom[25],
      io_right_array_data_in_buf_bottom[25], io_right_array_data_in_buf_bottom[25],
      io_right_array_data_in_buf_bottom[24], io_right_array_data_in_buf_bottom[24],
      io_right_array_data_in_buf_bottom[24], io_right_array_data_in_buf_bottom[24],
      io_right_array_data_in_buf_bottom[23], io_right_array_data_in_buf_bottom[23],
      io_right_array_data_in_buf_bottom[23], io_right_array_data_in_buf_bottom[23],
      io_right_array_data_in_buf_bottom[22], io_right_array_data_in_buf_bottom[22],
      io_right_array_data_in_buf_bottom[22], io_right_array_data_in_buf_bottom[22],
      io_right_array_data_in_buf_bottom[21], io_right_array_data_in_buf_bottom[21],
      io_right_array_data_in_buf_bottom[21], io_right_array_data_in_buf_bottom[21],
      io_right_array_data_in_buf_bottom[20], io_right_array_data_in_buf_bottom[20],
      io_right_array_data_in_buf_bottom[20], io_right_array_data_in_buf_bottom[20],
      io_right_array_data_in_buf_bottom[19], io_right_array_data_in_buf_bottom[19],
      io_right_array_data_in_buf_bottom[19], io_right_array_data_in_buf_bottom[19],
      io_right_array_data_in_buf_bottom[18], io_right_array_data_in_buf_bottom[18],
      io_right_array_data_in_buf_bottom[18], io_right_array_data_in_buf_bottom[18],
      io_right_array_data_in_buf_bottom[17], io_right_array_data_in_buf_bottom[17],
      io_right_array_data_in_buf_bottom[17], io_right_array_data_in_buf_bottom[17],
      io_right_array_data_in_buf_bottom[16], io_right_array_data_in_buf_bottom[16],
      io_right_array_data_in_buf_bottom[16], io_right_array_data_in_buf_bottom[16],
      io_right_array_data_in_buf_bottom[15], io_right_array_data_in_buf_bottom[15],
      io_right_array_data_in_buf_bottom[15], io_right_array_data_in_buf_bottom[15],
      io_right_array_data_in_buf_bottom[14], io_right_array_data_in_buf_bottom[14],
      io_right_array_data_in_buf_bottom[14], io_right_array_data_in_buf_bottom[14],
      io_right_array_data_in_buf_bottom[13], io_right_array_data_in_buf_bottom[13],
      io_right_array_data_in_buf_bottom[13], io_right_array_data_in_buf_bottom[13],
      io_right_array_data_in_buf_bottom[12], io_right_array_data_in_buf_bottom[12],
      io_right_array_data_in_buf_bottom[12], io_right_array_data_in_buf_bottom[12],
      io_right_array_data_in_buf_bottom[11], io_right_array_data_in_buf_bottom[11],
      io_right_array_data_in_buf_bottom[11], io_right_array_data_in_buf_bottom[11],
      io_right_array_data_in_buf_bottom[10], io_right_array_data_in_buf_bottom[10],
      io_right_array_data_in_buf_bottom[10], io_right_array_data_in_buf_bottom[10],
      io_right_array_data_in_buf_bottom[9], io_right_array_data_in_buf_bottom[9],
      io_right_array_data_in_buf_bottom[9], io_right_array_data_in_buf_bottom[9],
      io_right_array_data_in_buf_bottom[8], io_right_array_data_in_buf_bottom[8],
      io_right_array_data_in_buf_bottom[8], io_right_array_data_in_buf_bottom[8],
      io_right_array_data_in_buf_bottom[7], io_right_array_data_in_buf_bottom[7],
      io_right_array_data_in_buf_bottom[7], io_right_array_data_in_buf_bottom[7],
      io_right_array_data_in_buf_bottom[6], io_right_array_data_in_buf_bottom[6],
      io_right_array_data_in_buf_bottom[6], io_right_array_data_in_buf_bottom[6],
      io_right_array_data_in_buf_bottom[5], io_right_array_data_in_buf_bottom[5],
      io_right_array_data_in_buf_bottom[5], io_right_array_data_in_buf_bottom[5],
      io_right_array_data_in_buf_bottom[4], io_right_array_data_in_buf_bottom[4],
      io_right_array_data_in_buf_bottom[4], io_right_array_data_in_buf_bottom[4],
      io_right_array_data_in_buf_bottom[3], io_right_array_data_in_buf_bottom[3],
      io_right_array_data_in_buf_bottom[3], io_right_array_data_in_buf_bottom[3],
      io_right_array_data_in_buf_bottom[2], io_right_array_data_in_buf_bottom[2],
      io_right_array_data_in_buf_bottom[2], io_right_array_data_in_buf_bottom[2],
      io_right_array_data_in_buf_bottom[1], io_right_array_data_in_buf_bottom[1],
      io_right_array_data_in_buf_bottom[1], io_right_array_data_in_buf_bottom[1],
      io_right_array_data_in_buf_bottom[0], io_right_array_data_in_buf_bottom[0],
      io_right_array_data_in_buf_bottom[0], io_right_array_data_in_buf_bottom[0]
    )
    rd_addr1_r0 <= vuad_ctl_rd_addr1_r0
    rd_addr2_r0 <= vuad_ctl_rd_addr2_r0
    wr_addr_r0 <= vuad_ctl_wr_addr_r0
    word_en_r0 <= vuad_ctl_word_en_r0
    mux1_h_sel_r0 <= vuad_ctl_mux1_h_sel_r0
    mux1_l_sel_r0 <= vuad_ctl_mux1_l_sel_r0
    rd_addr1_r1 <= vuad_ctl_rd_addr1_r1
    rd_addr2_r1 <= vuad_ctl_rd_addr2_r1
    wr_addr_r1 <= vuad_ctl_wr_addr_r1
    word_en_r1 <= vuad_ctl_word_en_r1
    rd_addr1_r2 <= vuad_ctl_rd_addr1_r2
    rd_addr2_r2 <= vuad_ctl_rd_addr2_r2
    wr_addr_r2 <= vuad_ctl_wr_addr_r2
    word_en_r2 <= vuad_ctl_word_en_r2
    mux1_h_sel_r2 <= vuad_ctl_mux1_h_sel_r2
    mux1_l_sel_r2 <= vuad_ctl_mux1_l_sel_r2
    rd_addr1_r3 <= vuad_ctl_rd_addr1_r3
    rd_addr2_r3 <= vuad_ctl_rd_addr2_r3
    wr_addr_r3 <= vuad_ctl_wr_addr_r3
    word_en_r3 <= vuad_ctl_word_en_r3
    rd_addr1_r4 <= vuad_ctl_rd_addr1_r4
    rd_addr2_r4 <= vuad_ctl_rd_addr2_r4
    wr_addr_r4 <= vuad_ctl_wr_addr_r4
    word_en_r4 <= vuad_ctl_word_en_r4
    mux1_h_sel_r4 <= vuad_ctl_mux1_h_sel_r4
    mux1_l_sel_r4 <= vuad_ctl_mux1_l_sel_r4
    rd_addr1_r5 <= vuad_ctl_rd_addr1_r5
    rd_addr2_r5 <= vuad_ctl_rd_addr2_r5
    wr_addr_r5 <= vuad_ctl_wr_addr_r5
    word_en_r5 <= vuad_ctl_word_en_r5
    rd_addr1_r6 <= vuad_ctl_rd_addr1_r6
    rd_addr2_r6 <= vuad_ctl_rd_addr2_r6
    wr_addr_r6 <= vuad_ctl_wr_addr_r6
    word_en_r6 <= vuad_ctl_word_en_r6
    mux1_h_sel_r6 <= vuad_ctl_mux1_h_sel_r6
    mux1_l_sel_r6 <= vuad_ctl_mux1_l_sel_r6
    rd_addr1_r7 <= vuad_ctl_rd_addr1_r7
    rd_addr2_r7 <= vuad_ctl_rd_addr2_r7
    wr_addr_r7 <= vuad_ctl_wr_addr_r7
    word_en_r7 <= vuad_ctl_word_en_r7
    mux_sel <= vuad_ctl_mux_sel
    ic_rd_data04_row0 <= ic_row0_rd_data0
    ic_rd_data15_row0 <= ic_row0_rd_data1
    ic_rd_data26_row0 <= ic_row0_rd_data2
    ic_rd_data37_row0 <= ic_row0_rd_data3
    ic_rw_addr_0145 <= ic_ctl_0145_rw_entry_c4
    ic_inv_mask_0145 <= ic_ctl_0145_inval_mask_c4
    ic_ctl_0145_lkup_en_c4_buf <= cat(ic_lkup_en_c4_buf_row1[1..0], ic_lkup_en_c4_buf_row0[1..0])
    ic_ctl_0145_rw_dec_c4_buf <= cat(ic_rw_dec_c4_buf_row1[1..0], ic_rw_dec_c4_buf_row0[1..0])
    ic_rw_addr_2367 <= ic_ctl_2367_rw_entry_c4
    ic_inv_mask_2367 <= ic_ctl_2367_inval_mask_c4
    ic_ctl_2367_lkup_en_c4_buf <= cat(ic_lkup_en_c4_buf_row1[3..2], ic_lkup_en_c4_buf_row0[3..2])
    ic_ctl_2367_rw_dec_c4_buf <= cat(ic_rw_dec_c4_buf_row1[3..2], ic_rw_dec_c4_buf_row0[3..2])
    ic_wr_data04 <= ic_in_04_lkup_wr_data_c5
    ic_rddata_out_04 <= ic_in_04_rddata_out_c6
    ic_wr_data15 <= ic_in_15_lkup_wr_data_c5
    ic_rddata_out_15 <= ic_in_15_rddata_out_c6
    ic_wr_data26 <= ic_in_26_lkup_wr_data_c5
    ic_rddata_out_26 <= ic_in_26_rddata_out_c6
    ic_wr_data37 <= ic_in_37_lkup_wr_data_c5
    ic_rddata_out_37 <= ic_in_37_rddata_out_c6
    ic_rd_data04_row1 <= ic_row1_rd_data0
    ic_rd_data15_row1 <= ic_row1_rd_data1
    ic_rd_data26_row1 <= ic_row1_rd_data2
    ic_rd_data37_row1 <= ic_row1_rd_data3
    out_col0_parity_vld_in <= lit(0, width: 3)
    out_col1_parity_vld_in <= lit(0, width: 3)
    out_col2_parity_vld_in <= lit(0, width: 3)
    ic_lkup_en_c4_buf_row0 <= ic_buf_row0_lkup_en_c4_buf[3..0]
    ic_lkup_en_c4_buf_row1 <= ic_buf_row0_lkup_en_c4_buf[7..4]
    ic_inv_mask_c4_buf_row0 <= ic_buf_row0_inval_mask_c4_buf
    ic_rw_dec_c4_buf_row0 <= ic_buf_row0_rw_dec_c4_buf[3..0]
    ic_rw_dec_c4_buf_row1 <= ic_buf_row0_rw_dec_c4_buf[7..4]
    ic_rw_entry_c4_buf_row0 <= ic_buf_row0_rw_entry_c4_buf
    ic_lkup_wr_data_c4_row0 <= ic_buf_row0_lkup_wr_data_c4_buf
    ic_buf_row0_rw_row_en_c4 <= ic_rdwr_row_en_c4[1..0]
    ic_buf_row0_lkup_row_en_c4 <= ic_lkup_row_dec_c4[1..0]
    ic_lkup_en_c4_buf_row2 <= ic_buf_row1_lkup_en_c4_buf[3..0]
    ic_lkup_en_c4_buf_row3 <= ic_buf_row1_lkup_en_c4_buf[7..4]
    ic_inv_mask_c4_buf_row2 <= ic_buf_row1_inval_mask_c4_buf
    ic_rw_dec_c4_buf_row2 <= ic_buf_row1_rw_dec_c4_buf[3..0]
    ic_rw_dec_c4_buf_row3 <= ic_buf_row1_rw_dec_c4_buf[7..4]
    ic_rw_entry_c4_buf_row2 <= ic_buf_row1_rw_entry_c4_buf
    ic_lkup_wr_data_c4_row2 <= ic_buf_row1_lkup_wr_data_c4_buf
    ic_buf_row1_rw_row_en_c4 <= ic_rdwr_row_en_c4[3..2]
    ic_buf_row1_lkup_row_en_c4 <= ic_lkup_row_dec_c4[3..2]
    ic_rd_data8c_row2 <= ic_row2_rd_data0
    ic_rd_data9d_row2 <= ic_row2_rd_data1
    ic_rd_dataae_row2 <= ic_row2_rd_data2
    ic_rd_databf_row2 <= ic_row2_rd_data3
    ic_rw_addr_89cd <= ic_ctl_89cd_rw_entry_c4
    ic_inv_mask_89cd <= ic_ctl_89cd_inval_mask_c4
    ic_ctl_89cd_lkup_en_c4_buf <= cat(ic_lkup_en_c4_buf_row3[1..0], ic_lkup_en_c4_buf_row2[1..0])
    ic_ctl_89cd_rw_dec_c4_buf <= cat(ic_rw_dec_c4_buf_row3[1..0], ic_rw_dec_c4_buf_row2[1..0])
    ic_rw_addr_abef <= ic_ctl_abef_rw_entry_c4
    ic_inv_mask_abef <= ic_ctl_abef_inval_mask_c4
    ic_ctl_abef_lkup_en_c4_buf <= cat(ic_lkup_en_c4_buf_row3[3..2], ic_lkup_en_c4_buf_row2[3..2])
    ic_ctl_abef_rw_dec_c4_buf <= cat(ic_rw_dec_c4_buf_row3[3..2], ic_rw_dec_c4_buf_row2[3..2])
    ic_wr_data8c <= ic_in_8c_lkup_wr_data_c5
    ic_rddata_out_8c <= ic_in_8c_rddata_out_c6
    ic_wr_data9d <= ic_in_9d_lkup_wr_data_c5
    ic_rddata_out_9d <= ic_in_9d_rddata_out_c6
    ic_wr_dataae <= ic_in_ae_lkup_wr_data_c5
    ic_rddata_out_ae <= ic_in_ae_rddata_out_c6
    ic_wr_databf <= ic_in_bf_lkup_wr_data_c5
    ic_rddata_out_bf <= ic_in_bf_rddata_out_c6
    ic_rd_data8c_row3 <= ic_row3_rd_data0
    ic_rd_data9d_row3 <= ic_row3_rd_data1
    ic_rd_dataae_row3 <= ic_row3_rd_data2
    ic_rd_databf_row3 <= ic_row3_rd_data3
    dc_rd_data04_row0 <= dc_row0_rd_data0
    dc_rd_data15_row0 <= dc_row0_rd_data1
    dc_rd_data26_row0 <= dc_row0_rd_data2
    dc_rd_data37_row0 <= dc_row0_rd_data3
    dc_rw_addr_0145 <= dc_ctl_0145_rw_entry_c4
    dc_inv_mask_0145 <= dc_ctl_0145_inval_mask_c4
    dc_ctl_0145_lkup_en_c4_buf <= cat(dc_lkup_en_c4_buf_row1[1..0], dc_lkup_en_c4_buf_row0[1..0])
    dc_ctl_0145_rw_dec_c4_buf <= cat(dc_rw_dec_c4_buf_row1[1..0], dc_rw_dec_c4_buf_row0[1..0])
    dc_rw_addr_2367 <= dc_ctl_2367_rw_entry_c4
    dc_inv_mask_2367 <= dc_ctl_2367_inval_mask_c4
    dc_ctl_2367_lkup_en_c4_buf <= cat(dc_lkup_en_c4_buf_row1[3..2], dc_lkup_en_c4_buf_row0[3..2])
    dc_ctl_2367_rw_dec_c4_buf <= cat(dc_rw_dec_c4_buf_row1[3..2], dc_rw_dec_c4_buf_row0[3..2])
    dc_wr_data04 <= dc_in_04_lkup_wr_data_c5
    dc_rddata_out_04 <= dc_in_04_rddata_out_c6
    dc_wr_data15 <= dc_in_15_lkup_wr_data_c5
    dc_rddata_out_15 <= dc_in_15_rddata_out_c6
    dc_wr_data26 <= dc_in_26_lkup_wr_data_c5
    dc_rddata_out_26 <= dc_in_26_rddata_out_c6
    dc_wr_data37 <= dc_in_37_lkup_wr_data_c5
    dc_rddata_out_37 <= dc_in_37_rddata_out_c6
    dc_rd_data04_row1 <= dc_row1_rd_data0
    dc_rd_data15_row1 <= dc_row1_rd_data1
    dc_rd_data26_row1 <= dc_row1_rd_data2
    dc_rd_data37_row1 <= dc_row1_rd_data3
    dc_out_col0_parity_vld_in <= lit(0, width: 3)
    dc_out_col1_parity_vld_in <= lit(0, width: 3)
    dc_out_col2_parity_vld_in <= lit(0, width: 3)
    dc_lkup_en_c4_buf_row0 <= dc_buf_row0_lkup_en_c4_buf[3..0]
    dc_lkup_en_c4_buf_row1 <= dc_buf_row0_lkup_en_c4_buf[7..4]
    dc_inv_mask_c4_buf_row0 <= dc_buf_row0_inval_mask_c4_buf
    dc_rw_dec_c4_buf_row0 <= dc_buf_row0_rw_dec_c4_buf[3..0]
    dc_rw_dec_c4_buf_row1 <= dc_buf_row0_rw_dec_c4_buf[7..4]
    dc_rw_entry_c4_buf_row0 <= dc_buf_row0_rw_entry_c4_buf
    dc_lkup_wr_data_c4_row0 <= dc_buf_row0_lkup_wr_data_c4_buf
    dc_buf_row0_rw_row_en_c4 <= dc_rdwr_row_en_c4[1..0]
    dc_buf_row0_lkup_row_en_c4 <= dc_lkup_row_dec_c4[1..0]
    dc_lkup_en_c4_buf_row2 <= dc_buf_row1_lkup_en_c4_buf[3..0]
    dc_lkup_en_c4_buf_row3 <= dc_buf_row1_lkup_en_c4_buf[7..4]
    dc_inv_mask_c4_buf_row2 <= dc_buf_row1_inval_mask_c4_buf
    dc_rw_dec_c4_buf_row2 <= dc_buf_row1_rw_dec_c4_buf[3..0]
    dc_rw_dec_c4_buf_row3 <= dc_buf_row1_rw_dec_c4_buf[7..4]
    dc_rw_entry_c4_buf_row2 <= dc_buf_row1_rw_entry_c4_buf
    dc_lkup_wr_data_c4_row2 <= dc_buf_row1_lkup_wr_data_c4_buf
    dc_buf_row1_rw_row_en_c4 <= dc_rdwr_row_en_c4[3..2]
    dc_buf_row1_lkup_row_en_c4 <= dc_lkup_row_dec_c4[3..2]
    dc_rd_data8c_row2 <= dc_row2_rd_data0
    dc_rd_data9d_row2 <= dc_row2_rd_data1
    dc_rd_dataae_row2 <= dc_row2_rd_data2
    dc_rd_databf_row2 <= dc_row2_rd_data3
    dc_rw_addr_89cd <= dc_ctl_89cd_rw_entry_c4
    dc_inv_mask_89cd <= dc_ctl_89cd_inval_mask_c4
    dc_ctl_89cd_lkup_en_c4_buf <= cat(dc_lkup_en_c4_buf_row3[1..0], dc_lkup_en_c4_buf_row2[1..0])
    dc_ctl_89cd_rw_dec_c4_buf <= cat(dc_rw_dec_c4_buf_row3[1..0], dc_rw_dec_c4_buf_row2[1..0])
    dc_rw_addr_abef <= dc_ctl_abef_rw_entry_c4
    dc_inv_mask_abef <= dc_ctl_abef_inval_mask_c4
    dc_ctl_abef_lkup_en_c4_buf <= cat(dc_lkup_en_c4_buf_row3[3..2], dc_lkup_en_c4_buf_row2[3..2])
    dc_ctl_abef_rw_dec_c4_buf <= cat(dc_rw_dec_c4_buf_row3[3..2], dc_rw_dec_c4_buf_row2[3..2])
    dc_wr_data8c <= dc_in_8c_lkup_wr_data_c5
    dc_rddata_out_8c <= dc_in_8c_rddata_out_c6
    dc_wr_data9d <= dc_in_9d_lkup_wr_data_c5
    dc_rddata_out_9d <= dc_in_9d_rddata_out_c6
    dc_wr_dataae <= dc_in_ae_lkup_wr_data_c5
    dc_rddata_out_ae <= dc_in_ae_rddata_out_c6
    dc_wr_databf <= dc_in_bf_lkup_wr_data_c5
    dc_rddata_out_bf <= dc_in_bf_rddata_out_c6
    dc_rd_data8c_row3 <= dc_row3_rd_data0
    dc_rd_data9d_row3 <= dc_row3_rd_data1
    dc_rd_dataae_row3 <= dc_row3_rd_data2
    dc_rd_databf_row3 <= dc_row3_rd_data3
    lkup_wr_data_up_buf <= dirg_buf_lkup_wr_data_up_buf
    lkup_wr_data_dn_buf <= dirg_buf_lkup_wr_data_dn_buf
    fuse_l2t_rid <= red_hdr_fuse_ary_rid
    fuse_l2t_repair_value <= red_hdr_fuse_ary_repair_value
    fuse_l2t_repair_en <= red_hdr_fuse_ary_repair_en
    red_hdr_ary_fuse_repair_value <= cat(lit(0, width: 1), l2t_fuse_repair_value)
    vuad_array_wr_data_c4 <= cat(ua_dp_vuad_array_wr_data_c4, vd_dp_vuad_array_wr_data_c4)
    tag_parity_c2 <= cat(tagl_dp_2_parity_c2, tagl_dp_1_parity_c2)
    vuad_array_rd_data_c1 <= cat(io_left_data_out_io, io_right_data_out_io)
    write_data_top <= cat(io_left_array_data_in_buf_top, io_right_array_data_in_buf_top)
    write_data_bottom <= cat(io_left_array_data_in_buf_bottom, io_right_array_data_in_buf_bottom)
    ic_cam_hit <= cat(ic_row3_row_hit, ic_row2_row_hit, ic_row1_row_hit, ic_row0_row_hit)
    ic_rd_en_row0_1_0 <= ic_ctl_0145_rd_data_en_c4[1..0]
    ic_rd_en_row0_3_2 <= ic_ctl_2367_rd_data_en_c4[1..0]
    ic_rd_en_row0 <= cat(ic_rd_en_row0_3_2, ic_rd_en_row0_1_0)
    ic_rd_en_row1_1_0 <= ic_ctl_0145_rd_data_en_c4[3..2]
    ic_rd_en_row1_3_2 <= ic_ctl_2367_rd_data_en_c4[3..2]
    ic_rd_en_row1 <= cat(ic_rd_en_row1_3_2, ic_rd_en_row1_1_0)
    ic_wr_en_row0_1_0 <= ic_ctl_0145_wr_data_en_c4[1..0]
    ic_wr_en_row0_3_2 <= ic_ctl_2367_wr_data_en_c4[1..0]
    ic_wr_en_row0 <= cat(ic_wr_en_row0_3_2, ic_wr_en_row0_1_0)
    ic_wr_en_row1_1_0 <= ic_ctl_0145_wr_data_en_c4[3..2]
    ic_wr_en_row1_3_2 <= ic_ctl_2367_wr_data_en_c4[3..2]
    ic_wr_en_row1 <= cat(ic_wr_en_row1_3_2, ic_wr_en_row1_1_0)
    ic_cam_en_row0_1_0 <= ic_ctl_0145_cam_en_c4[1..0]
    ic_cam_en_row0_3_2 <= ic_ctl_2367_cam_en_c4[1..0]
    ic_cam_en_row0 <= cat(ic_cam_en_row0_3_2, ic_cam_en_row0_1_0)
    ic_cam_en_row1_1_0 <= ic_ctl_0145_cam_en_c4[3..2]
    ic_cam_en_row1_3_2 <= ic_ctl_2367_cam_en_c4[3..2]
    ic_cam_en_row1 <= cat(ic_cam_en_row1_3_2, ic_cam_en_row1_1_0)
    ic_parity_in <= cat(out_col2_parity_vld, out_col1_parity_vld, out_col0_parity_vld)
    ic_parity_out <= cat(out_col3_parity_vld_out, out_col3_parity_vld)
    ic_rd_en_row2_1_0 <= ic_ctl_89cd_rd_data_en_c4[1..0]
    ic_rd_en_row2_3_2 <= ic_ctl_abef_rd_data_en_c4[1..0]
    ic_rd_en_row2 <= cat(ic_rd_en_row2_3_2, ic_rd_en_row2_1_0)
    ic_rd_en_row3_1_0 <= ic_ctl_89cd_rd_data_en_c4[3..2]
    ic_rd_en_row3_3_2 <= ic_ctl_abef_rd_data_en_c4[3..2]
    ic_rd_en_row3 <= cat(ic_rd_en_row3_3_2, ic_rd_en_row3_1_0)
    ic_wr_en_row2_1_0 <= ic_ctl_89cd_wr_data_en_c4[1..0]
    ic_wr_en_row2_3_2 <= ic_ctl_abef_wr_data_en_c4[1..0]
    ic_wr_en_row2 <= cat(ic_wr_en_row2_3_2, ic_wr_en_row2_1_0)
    ic_wr_en_row3_1_0 <= ic_ctl_89cd_wr_data_en_c4[3..2]
    ic_wr_en_row3_3_2 <= ic_ctl_abef_wr_data_en_c4[3..2]
    ic_wr_en_row3 <= cat(ic_wr_en_row3_3_2, ic_wr_en_row3_1_0)
    ic_cam_en_row2_1_0 <= ic_ctl_89cd_cam_en_c4[1..0]
    ic_cam_en_row2_3_2 <= ic_ctl_abef_cam_en_c4[1..0]
    ic_cam_en_row2 <= cat(ic_cam_en_row2_3_2, ic_cam_en_row2_1_0)
    ic_cam_en_row3_1_0 <= ic_ctl_89cd_cam_en_c4[3..2]
    ic_cam_en_row3_3_2 <= ic_ctl_abef_cam_en_c4[3..2]
    ic_cam_en_row3 <= cat(ic_cam_en_row3_3_2, ic_cam_en_row3_1_0)
    dc_cam_hit <= cat(dc_row3_row_hit, dc_row2_row_hit, dc_row1_row_hit, dc_row0_row_hit)
    dc_rd_en_row0_1_0 <= dc_ctl_0145_rd_data_en_c4[1..0]
    dc_rd_en_row0_3_2 <= dc_ctl_2367_rd_data_en_c4[1..0]
    dc_rd_en_row0 <= cat(dc_rd_en_row0_3_2, dc_rd_en_row0_1_0)
    dc_rd_en_row1_1_0 <= dc_ctl_0145_rd_data_en_c4[3..2]
    dc_rd_en_row1_3_2 <= dc_ctl_2367_rd_data_en_c4[3..2]
    dc_rd_en_row1 <= cat(dc_rd_en_row1_3_2, dc_rd_en_row1_1_0)
    dc_wr_en_row0_1_0 <= dc_ctl_0145_wr_data_en_c4[1..0]
    dc_wr_en_row0_3_2 <= dc_ctl_2367_wr_data_en_c4[1..0]
    dc_wr_en_row0 <= cat(dc_wr_en_row0_3_2, dc_wr_en_row0_1_0)
    dc_wr_en_row1_1_0 <= dc_ctl_0145_wr_data_en_c4[3..2]
    dc_wr_en_row1_3_2 <= dc_ctl_2367_wr_data_en_c4[3..2]
    dc_wr_en_row1 <= cat(dc_wr_en_row1_3_2, dc_wr_en_row1_1_0)
    dc_cam_en_row0_1_0 <= dc_ctl_0145_cam_en_c4[1..0]
    dc_cam_en_row0_3_2 <= dc_ctl_2367_cam_en_c4[1..0]
    dc_cam_en_row0 <= cat(dc_cam_en_row0_3_2, dc_cam_en_row0_1_0)
    dc_cam_en_row1_1_0 <= dc_ctl_0145_cam_en_c4[3..2]
    dc_cam_en_row1_3_2 <= dc_ctl_2367_cam_en_c4[3..2]
    dc_cam_en_row1 <= cat(dc_cam_en_row1_3_2, dc_cam_en_row1_1_0)
    dc_parity_in <= cat(dc_out_col2_parity_vld, dc_out_col1_parity_vld, dc_out_col0_parity_vld)
    dc_parity_out <= cat(dc_out_col3_parity_vld_out, dc_out_col3_parity_vld)
    dc_rd_en_row2_1_0 <= dc_ctl_89cd_rd_data_en_c4[1..0]
    dc_rd_en_row2_3_2 <= dc_ctl_abef_rd_data_en_c4[1..0]
    dc_rd_en_row2 <= cat(dc_rd_en_row2_3_2, dc_rd_en_row2_1_0)
    dc_rd_en_row3_1_0 <= dc_ctl_89cd_rd_data_en_c4[3..2]
    dc_rd_en_row3_3_2 <= dc_ctl_abef_rd_data_en_c4[3..2]
    dc_rd_en_row3 <= cat(dc_rd_en_row3_3_2, dc_rd_en_row3_1_0)
    dc_wr_en_row2_1_0 <= dc_ctl_89cd_wr_data_en_c4[1..0]
    dc_wr_en_row2_3_2 <= dc_ctl_abef_wr_data_en_c4[1..0]
    dc_wr_en_row2 <= cat(dc_wr_en_row2_3_2, dc_wr_en_row2_1_0)
    dc_wr_en_row3_1_0 <= dc_ctl_89cd_wr_data_en_c4[3..2]
    dc_wr_en_row3_3_2 <= dc_ctl_abef_wr_data_en_c4[3..2]
    dc_wr_en_row3 <= cat(dc_wr_en_row3_3_2, dc_wr_en_row3_1_0)
    dc_cam_en_row2_1_0 <= dc_ctl_89cd_cam_en_c4[1..0]
    dc_cam_en_row2_3_2 <= dc_ctl_abef_cam_en_c4[1..0]
    dc_cam_en_row2 <= cat(dc_cam_en_row2_3_2, dc_cam_en_row2_1_0)
    dc_cam_en_row3_1_0 <= dc_ctl_89cd_cam_en_c4[3..2]
    dc_cam_en_row3_3_2 <= dc_ctl_abef_cam_en_c4[3..2]
    dc_cam_en_row3 <= cat(dc_cam_en_row3_3_2, dc_cam_en_row3_1_0)
    sctag_scbuf_scanout <= lit(0, width: 1)
  end
end
