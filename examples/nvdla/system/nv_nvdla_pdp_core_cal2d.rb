# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_CORE_cal2d.v:4 (fixed configuration)
class NvNvdlaPdpCoreCal2d < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_CORE_cal2d"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :padding_v_cfg, width: 3
  input :pdp_dp2wdma_ready
  input :pdp_op_start
  input :pooling1d_pd, width: 14
  input :pooling1d_pvld
  input :pooling_channel_cfg, width: 13
  input :pooling_out_fwidth_cfg, width: 10
  input :pooling_out_lwidth_cfg, width: 10
  input :pooling_out_mwidth_cfg, width: 10
  input :pooling_size_v_cfg, width: 3
  input :pooling_splitw_num_cfg, width: 8
  input :pooling_stride_v_cfg, width: 4
  input :pooling_type_cfg, width: 2
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_cube_in_height, width: 13
  input :reg2dp_cube_out_width, width: 13
  input :reg2dp_kernel_height, width: 3
  input :reg2dp_kernel_width, width: 3
  input :reg2dp_pad_bottom_cfg, width: 3
  input :reg2dp_pad_top, width: 3
  input :reg2dp_pad_value_1x_cfg, width: 19
  input :reg2dp_pad_value_2x_cfg, width: 19
  input :reg2dp_pad_value_3x_cfg, width: 19
  input :reg2dp_pad_value_4x_cfg, width: 19
  input :reg2dp_pad_value_5x_cfg, width: 19
  input :reg2dp_pad_value_6x_cfg, width: 19
  input :reg2dp_pad_value_7x_cfg, width: 19
  input :reg2dp_partial_width_out_first, width: 10
  input :reg2dp_partial_width_out_last, width: 10
  input :reg2dp_partial_width_out_mid, width: 10
  input :reg2dp_recip_height_cfg, width: 17
  input :reg2dp_recip_width_cfg, width: 17
  output :pdp_dp2wdma_pd, width: 8
  output :pdp_dp2wdma_valid
  output :pooling1d_prdy

  wire :BANK_DEPTH, width: 9
  wire :active_last_line
  wire :average_pooling_en
  wire :bubble_en_end
  wire :bubble_num_dec, width: 3
  wire :buffer_lines_0, width: 4
  wire :buffer_lines_1, width: 4
  wire :buffer_lines_2, width: 4
  wire :buffer_lines_3, width: 4
  wire :cube_in_height_cfg, width: 4
  wire :cur_datin_disable_2d_sync
  wire :data_c_end
  wire :first_out_num, width: 4
  wire :first_out_num_dec2, width: 3
  wire :first_splitw
  wire :flush_in_next_surf, width: 3
  wire :flush_num_dec1, width: 3
  wire :flush_read_en
  wire :h_pt, width: 4
  wire :h_pt_pb, width: 5
  wire :init_cnt
  wire :init_unit2d_set, width: 8
  wire :int_dp2wdma_pd, width: 8
  wire :int_dp2wdma_valid
  wire :int_pout_mem_data, width: 17
  wire :kernel_width_cfg, width: 4
  wire :last_c
  wire :last_line_in
  wire :last_out_done
  wire :last_pooling_flag
  wire :last_splitw
  wire :last_sub_lbuf_done
  wire :line_end
  wire :load_din
  wire :load_din_all
  wire :load_wr_stage1
  wire :load_wr_stage1_all
  wire :load_wr_stage2
  wire :load_wr_stage2_all
  wire :load_wr_stage3
  wire :load_wr_stage3_all
  wire :mem_data_valid, width: 8
  wire :mem_raddr, width: 9
  wire :mem_raddr_2d_sync, width: 6
  wire :mem_rdata_0, width: 18
  wire :mem_rdata_1, width: 18
  wire :mem_rdata_2, width: 18
  wire :mem_rdata_3, width: 18
  wire :mem_rdata_4, width: 18
  wire :mem_rdata_5, width: 18
  wire :mem_rdata_6, width: 18
  wire :mem_rdata_7, width: 18
  wire :mem_re, width: 8
  wire :mem_re1, width: 8
  wire :mem_re1_1st, width: 8
  wire :mem_re2, width: 8
  wire :mem_re2_1st, width: 8
  wire :mem_re2_last, width: 8
  wire :mem_re3, width: 8
  wire :mem_re3_1st, width: 8
  wire :mem_re3_last, width: 8
  wire :mem_re4, width: 8
  wire :mem_re4_1st, width: 8
  wire :mem_re4_last, width: 8
  wire :mem_re_1st, width: 8
  wire :mem_re_1st_2d_sync, width: 8
  wire :mem_re_2d_sync, width: 8
  wire :mem_re_last, width: 8
  wire :mem_waddr_0, width: 9
  wire :mem_waddr_1, width: 9
  wire :mem_waddr_2, width: 9
  wire :mem_waddr_3, width: 9
  wire :mem_waddr_4, width: 9
  wire :mem_waddr_5, width: 9
  wire :mem_waddr_6, width: 9
  wire :mem_waddr_7, width: 9
  wire :mem_wdata_0, width: 18
  wire :mem_wdata_1, width: 18
  wire :mem_wdata_2, width: 18
  wire :mem_wdata_3, width: 18
  wire :mem_wdata_4, width: 18
  wire :mem_wdata_5, width: 18
  wire :mem_wdata_6, width: 18
  wire :mem_wdata_7, width: 18
  wire :mem_we, width: 8
  wire :middle_surface_trig
  wire :mon_first_out_num
  wire :mon_flush_in_next_surf
  wire :mon_flush_num_dec1
  wire :mon_pad_table_index
  wire :mon_pad_value
  wire :mon_pooling_size_minus_sride, width: 2
  wire :mon_rest_height
  wire :mon_strip_ycnt_offset, width: 6
  wire :mon_unit2d_cnt_pooling_max, width: 2
  wire :need_flush
  wire :one_width_bubble_end
  wire :one_width_disable_2d_sync
  wire :one_width_norm_rdy
  wire :pad_l, width: 3
  wire :pad_line_sum, width: 17
  wire :pad_line_sum_prdy
  wire :pad_line_sum_pvld
  wire :pad_r, width: 3
  wire :pad_table_index, width: 3
  wire :pad_value, width: 22
  wire :padding_here
  wire :padding_stride1_num, width: 3
  wire :padding_stride2_num, width: 3
  wire :padding_stride3_num, width: 3
  wire :padding_stride4_num, width: 3
  wire :pooling1d_norm_rdy
  wire :pooling1d_pd_use, width: 14
  wire :pooling1d_prdy_use
  wire :pooling1d_pvld_use
  wire :pooling1d_vld_rebuild
  wire :pooling_2d_info, width: 32
  wire :pooling_2d_info_0, width: 4
  wire :pooling_2d_info_1, width: 4
  wire :pooling_2d_info_2, width: 4
  wire :pooling_2d_info_3, width: 4
  wire :pooling_2d_info_4, width: 4
  wire :pooling_2d_info_5, width: 4
  wire :pooling_2d_info_6, width: 4
  wire :pooling_2d_info_7, width: 4
  wire :pooling_2d_info_sync, width: 32
  wire :pooling_2d_rdy
  wire :pooling_2d_result_0, width: 14
  wire :pooling_2d_result_1, width: 14
  wire :pooling_2d_result_2, width: 14
  wire :pooling_2d_result_3, width: 14
  wire :pooling_2d_result_4, width: 14
  wire :pooling_2d_result_5, width: 14
  wire :pooling_2d_result_6, width: 14
  wire :pooling_2d_result_7, width: 14
  wire :pooling_datin, width: 14
  wire :pooling_datin_ext, width: 14
  wire :pooling_size, width: 4
  wire :pooling_size_minus_sride, width: 3
  wire :pooling_size_v, width: 4
  wire :pooling_stride_big
  wire :pooling_stride_v, width: 5
  wire :pout_data_stage0_prdy
  wire :pout_data_stage1_prdy
  wire :pout_data_stage2_prdy
  wire :pout_data_stage3_prdy
  wire :pout_mem_data, width: 17
  wire :pout_mem_data_last, width: 17
  wire :pout_mem_data_last_sync, width: 17
  wire :pout_mem_data_sel, width: 8
  wire :pout_mem_data_sel_0, width: 8
  wire :pout_mem_data_sel_1, width: 8
  wire :pout_mem_data_sel_1_last, width: 8
  wire :pout_mem_data_sel_2, width: 8
  wire :pout_mem_data_sel_2_last, width: 8
  wire :pout_mem_data_sel_3, width: 8
  wire :pout_mem_data_sel_3_last, width: 8
  wire :pout_mem_data_sel_last, width: 8
  wire :pout_mem_data_sel_last_sync, width: 8
  wire :pout_mem_data_sel_sync, width: 8
  wire :pout_mem_size_v_use, width: 3
  wire :pout_width_cur, width: 13
  wire :rd_comb_lbuf_end
  wire :rd_lbuf_end
  wire :rd_line_out
  wire :rd_line_out_done
  wire :rd_pout_data_en
  wire :rd_pout_data_stage0
  wire :rd_pout_data_stage1
  wire :rd_pout_data_stage1_all
  wire :rd_pout_data_stage2
  wire :rd_pout_data_stage2_all
  wire :rd_sub_lbuf_end
  wire :rest_height, width: 13
  wire :rest_height_use, width: 14
  wire :small_active
  wire :splitw_enable
  wire :stride, width: 5
  wire :stride_1x, width: 5
  wire :stride_2x, width: 6
  wire :stride_3x, width: 7
  wire :stride_4x, width: 7
  wire :stride_5x, width: 8
  wire :stride_6x, width: 8
  wire :stride_7x, width: 8
  wire :stride_end
  wire :stride_trig_end
  wire :strip_ycnt_offset, width: 3
  wire :stripe_receive_done
  wire :sub_lbuf_dout_done
  wire :surface_num, width: 10
  wire :surface_cnt_rd, width: 10
  wire :unit2d_clr, width: 8
  wire :unit2d_cnt_pooling_a1, width: 4
  wire :unit2d_cnt_pooling_a2, width: 4
  wire :unit2d_cnt_pooling_a3, width: 4
  wire :unit2d_cnt_pooling_a4, width: 4
  wire :unit2d_cnt_pooling_a5, width: 4
  wire :unit2d_cnt_pooling_a6, width: 4
  wire :unit2d_cnt_pooling_a7, width: 4
  wire :unit2d_cnt_pooling_end
  wire :unit2d_cnt_pooling_last_end
  wire :unit2d_cnt_pooling_max, width: 3
  wire :unit2d_en_last, width: 8
  wire :unit2d_set, width: 8
  wire :unit2d_set_trig, width: 8
  wire :unit2d_vsize1_0, width: 3
  wire :unit2d_vsize1_1, width: 3
  wire :unit2d_vsize1_2, width: 3
  wire :unit2d_vsize1_3, width: 3
  wire :unit2d_vsize1_4, width: 3
  wire :unit2d_vsize1_5, width: 3
  wire :unit2d_vsize1_6, width: 3
  wire :unit2d_vsize1_7, width: 3
  wire :unit2d_vsize2_0, width: 3
  wire :unit2d_vsize2_1, width: 3
  wire :unit2d_vsize2_2, width: 3
  wire :unit2d_vsize2_3, width: 3
  wire :unit2d_vsize2_4, width: 3
  wire :unit2d_vsize2_5, width: 3
  wire :unit2d_vsize2_6, width: 3
  wire :unit2d_vsize2_7, width: 3
  wire :unit2d_vsize3_0, width: 3
  wire :unit2d_vsize3_1, width: 3
  wire :unit2d_vsize3_2, width: 3
  wire :unit2d_vsize3_3, width: 3
  wire :unit2d_vsize3_4, width: 3
  wire :unit2d_vsize3_5, width: 3
  wire :unit2d_vsize3_6, width: 3
  wire :unit2d_vsize3_7, width: 3
  wire :unit2d_vsize4_0, width: 3
  wire :unit2d_vsize4_1, width: 3
  wire :unit2d_vsize4_2, width: 3
  wire :unit2d_vsize4_3, width: 3
  wire :unit2d_vsize4_4, width: 3
  wire :unit2d_vsize4_5, width: 3
  wire :unit2d_vsize4_6, width: 3
  wire :unit2d_vsize4_7, width: 3
  wire :unit2d_vsize_0, width: 3
  wire :unit2d_vsize_1, width: 3
  wire :unit2d_vsize_2, width: 3
  wire :unit2d_vsize_3, width: 3
  wire :unit2d_vsize_4, width: 3
  wire :unit2d_vsize_5, width: 3
  wire :unit2d_vsize_6, width: 3
  wire :unit2d_vsize_7, width: 3
  wire :up_pnum0, width: 3
  wire :wr_data_stage0_prdy
  wire :wr_data_stage1_prdy
  wire :wr_line_dat_done
  wire :wr_subcube_dat_done
  wire :wr_surface_dat_done
  wire :wr_total_cube_done
  wire :bank_merge_num, width: 4
  wire :bubble_add, width: 3
  wire :bubble_cnt, width: 3
  wire :bubble_num, width: 3
  wire :bubble_num_use, width: 3
  wire :buffer_lines_num, width: 4
  wire :c_cnt, width: 5
  wire :channel_cnt, width: 5
  wire :cube_end_flag
  wire :cur_datin_disable
  wire :cur_datin_disable_2d
  wire :cur_datin_disable_3d
  wire :cur_datin_disable_d
  wire :datin_buf, width: 14
  wire :datin_buf_2d, width: 14
  wire :flush_num, width: 3
  wire :flush_num_cal, width: 3
  wire :flush_read_en_d
  wire :int_mem_waddr, width: 9
  wire :int_mem_wdata_0, width: 18
  wire :int_mem_wdata_1, width: 18
  wire :int_mem_wdata_2, width: 18
  wire :int_mem_wdata_3, width: 18
  wire :int_mem_wdata_4, width: 18
  wire :int_mem_wdata_5, width: 18
  wire :int_mem_wdata_6, width: 18
  wire :int_mem_wdata_7, width: 18
  wire :int_mem_we, width: 8
  wire :is_one_width_in
  wire :last_active_line_2d
  wire :last_active_line_d
  wire :last_out_cnt, width: 3
  wire :last_out_en
  wire :line_cnt, width: 13
  wire :mem_data0, width: 17
  wire :mem_data0_lst, width: 17
  wire :mem_data1, width: 17
  wire :mem_data1_lst, width: 17
  wire :mem_data2, width: 17
  wire :mem_data2_lst, width: 17
  wire :mem_data3, width: 17
  wire :mem_data3_lst, width: 17
  wire :mem_data4, width: 17
  wire :mem_data4_lst, width: 17
  wire :mem_data5, width: 17
  wire :mem_data5_lst, width: 17
  wire :mem_data6, width: 17
  wire :mem_data6_lst, width: 17
  wire :mem_data7, width: 17
  wire :mem_data7_lst, width: 17
  wire :mem_raddr_2d, width: 9
  wire :mem_raddr_d, width: 9
  wire :mem_re1_sel
  wire :mem_re2_sel
  wire :mem_re2_sel_last
  wire :mem_re3_sel
  wire :mem_re3_sel_last
  wire :mem_re4_sel
  wire :mem_re4_sel_last
  wire :mem_re_1st_2d, width: 8
  wire :mem_re_1st_d, width: 8
  wire :mem_re_2d, width: 8
  wire :mem_re_d, width: 8
  wire :mem_re_last_2d, width: 8
  wire :mem_re_last_d, width: 8
  wire :need_bubble
  wire :next2_0, width: 3
  wire :next2_1, width: 3
  wire :next3_0, width: 3
  wire :next3_1, width: 3
  wire :next3_2, width: 3
  wire :next4_0, width: 3
  wire :next4_1, width: 3
  wire :next4_2, width: 3
  wire :next4_3, width: 3
  wire :next5_0, width: 3
  wire :next5_1, width: 3
  wire :next5_2, width: 3
  wire :next5_3, width: 3
  wire :next5_4, width: 3
  wire :next6_0, width: 3
  wire :next6_1, width: 3
  wire :next6_2, width: 3
  wire :next6_3, width: 3
  wire :next6_4, width: 3
  wire :next6_5, width: 3
  wire :next7_0, width: 3
  wire :next7_1, width: 3
  wire :next7_2, width: 3
  wire :next7_3, width: 3
  wire :next7_4, width: 3
  wire :next7_5, width: 3
  wire :next7_6, width: 3
  wire :one_width_bubble_cnt, width: 3
  wire :one_width_disable
  wire :one_width_disable_2d
  wire :one_width_disable_3d
  wire :one_width_disable_d
  wire :pad_r_remain, width: 6
  wire :pad_table_out, width: 19
  wire :padding_stride_num, width: 3
  wire :pnum_flush0, width: 3
  wire :pnum_flush1, width: 3
  wire :pnum_flush2, width: 3
  wire :pnum_flush3, width: 3
  wire :pnum_flush4, width: 3
  wire :pnum_flush5, width: 3
  wire :pnum_flush6, width: 3
  wire :pout_data_stage1_vld
  wire :pout_data_stage2_vld
  wire :pout_data_stage3_vld
  wire :pout_mem_data_0, width: 14
  wire :data_8bit_0, width: 15
  wire :data_8bit_0_ff, width: 15
  wire :mon_data_8bit_0
  wire :mon_data_8bit_0_ff
  wire :pout_data_0_0, width: 15
  wire :data_hmult_8bit_0_ext_ff, width: 31
  wire :data_hmult_8bit_0_ext, width: 31
  wire :i8_less_neg_0_5_0
  wire :i8_more_neg_0_5_0
  wire :mon_i8_neg_add1_0
  wire :i8_neg_add1_0, width: 11
  wire :hmult_8bit_0, width: 11
  wire :data_hmult_8bit_0, width: 11
  wire :data_hmult_stage0_in0, width: 11
  wire :pout_data_stage0_0, width: 11
  wire :data_vmult_8bit_0_ext_ff, width: 28
  wire :data_vmult_8bit_0_ext, width: 28
  wire :i8_vless_neg_0_5_0
  wire :i8_vmore_neg_0_5_0
  wire :mon_i8_neg_vadd1_0
  wire :i8_neg_vadd1_0, width: 8
  wire :vmult_8bit_0, width: 8
  wire :data_vmult_8bit_0, width: 8
  wire :data_mult_stage1_in0, width: 8
  wire :pout_data_stage1_0, width: 8
  wire :pout_mem_data_act, width: 17
  wire :pout_mem_size_v, width: 3
  wire :pout_width_cur_latch, width: 13
  wire :rd_comb_lbuf_cnt, width: 3
  wire :rd_line_out_cnt, width: 9
  wire :rd_pout_data_en_2d
  wire :rd_pout_data_en_3d
  wire :rd_pout_data_en_4d
  wire :rd_pout_data_en_d
  wire :rd_sub_lbuf_cnt, width: 3
  wire :reg2dp_recip_height_use, width: 17
  wire :reg2dp_recip_width_use, width: 17
  wire :samllH_flush_num, width: 3
  wire :strip_ycnt_psize, width: 3
  wire :strip_ycnt_stride, width: 4
  wire :strip_ycnt_stride_f, width: 4
  wire :sub_lbuf_dout_cnt, width: 9
  wire :subend_need_flush_flg
  wire :surfend_need_bubble_flg
  wire :unit2d_cnt_pooling, width: 3
  wire :unit2d_cnt_pooling_last, width: 3
  wire :unit2d_cnt_pooling_last_2d, width: 3
  wire :unit2d_cnt_pooling_last_d, width: 3
  wire :unit2d_cnt_stride, width: 3
  wire :unit2d_en, width: 8
  wire :unit2d_en_lane_0
  wire :unit2d_en_lane_1
  wire :unit2d_en_lane_2
  wire :unit2d_en_lane_3
  wire :unit2d_en_lane_4
  wire :unit2d_en_lane_5
  wire :unit2d_en_lane_6
  wire :unit2d_en_lane_7
  wire :unit2d_mem_1strd, width: 8
  wire :unit2d_mem_1strd_lane_0
  wire :unit2d_mem_1strd_lane_1
  wire :unit2d_mem_1strd_lane_2
  wire :unit2d_mem_1strd_lane_3
  wire :unit2d_mem_1strd_lane_4
  wire :unit2d_mem_1strd_lane_5
  wire :unit2d_mem_1strd_lane_6
  wire :unit2d_mem_1strd_lane_7
  wire :unit2d_vsize_cnt_0, width: 3
  wire :unit2d_vsize_cnt_0_d, width: 3
  wire :unit2d_vsize_cnt_1, width: 3
  wire :unit2d_vsize_cnt_1_d, width: 3
  wire :unit2d_vsize_cnt_2, width: 3
  wire :unit2d_vsize_cnt_2_d, width: 3
  wire :unit2d_vsize_cnt_3, width: 3
  wire :unit2d_vsize_cnt_3_d, width: 3
  wire :unit2d_vsize_cnt_4, width: 3
  wire :unit2d_vsize_cnt_4_d, width: 3
  wire :unit2d_vsize_cnt_5, width: 3
  wire :unit2d_vsize_cnt_5_d, width: 3
  wire :unit2d_vsize_cnt_6, width: 3
  wire :unit2d_vsize_cnt_6_d, width: 3
  wire :unit2d_vsize_cnt_7, width: 3
  wire :unit2d_vsize_cnt_7_d, width: 3
  wire :up_pnum1
  wire :up_pnum2, width: 2
  wire :up_pnum3, width: 2
  wire :up_pnum4, width: 3
  wire :up_pnum5, width: 3
  wire :wr_data_stage0_vld
  wire :wr_data_stage1_vld
  wire :wr_data_stage2_vld
  wire :wr_line_dat_cnt, width: 13
  wire :wr_line_end_2d
  wire :wr_line_end_buf
  wire :wr_splitc_cnt, width: 8
  wire :wr_sub_lbuf_cnt, width: 3
  wire :wr_surface_dat_cnt, width: 13
  wire :wr_surface_dat_done_2d
  wire :wr_surface_dat_done_buf
  wire :bank0_uram_0_ra, width: 7
  wire :bank0_uram_0_re
  wire :bank0_uram_0_wa, width: 7
  wire :bank0_uram_0_we
  wire :bank1_uram_0_ra, width: 7
  wire :bank1_uram_0_re
  wire :bank1_uram_0_wa, width: 7
  wire :bank1_uram_0_we
  wire :bank2_uram_0_ra, width: 7
  wire :bank2_uram_0_re
  wire :bank2_uram_0_wa, width: 7
  wire :bank2_uram_0_we
  wire :bank3_uram_0_ra, width: 7
  wire :bank3_uram_0_re
  wire :bank3_uram_0_wa, width: 7
  wire :bank3_uram_0_we
  wire :bank4_uram_0_ra, width: 7
  wire :bank4_uram_0_re
  wire :bank4_uram_0_wa, width: 7
  wire :bank4_uram_0_we
  wire :bank5_uram_0_ra, width: 7
  wire :bank5_uram_0_re
  wire :bank5_uram_0_wa, width: 7
  wire :bank5_uram_0_we
  wire :bank6_uram_0_ra, width: 7
  wire :bank6_uram_0_re
  wire :bank6_uram_0_wa, width: 7
  wire :bank6_uram_0_we
  wire :bank7_uram_0_ra, width: 7
  wire :bank7_uram_0_re
  wire :bank7_uram_0_wa, width: 7
  wire :bank7_uram_0_we
  wire :init_unit2d_set_0_0
  wire :init_unit2d_set_1_1
  wire :init_unit2d_set_2_2
  wire :init_unit2d_set_3_3
  wire :init_unit2d_set_4_4
  wire :init_unit2d_set_5_5
  wire :init_unit2d_set_6_6
  wire :init_unit2d_set_7_7
  wire :unit2d_set_trig_0_0
  wire :unit2d_set_trig_1_1
  wire :unit2d_set_trig_2_2
  wire :unit2d_set_trig_3_3
  wire :unit2d_set_trig_4_4
  wire :unit2d_set_trig_5_5
  wire :unit2d_set_trig_6_6
  wire :unit2d_set_trig_7_7
  wire :unit2d_set_0_0
  wire :unit2d_set_1_1
  wire :unit2d_set_2_2
  wire :unit2d_set_3_3
  wire :unit2d_set_4_4
  wire :unit2d_set_5_5
  wire :unit2d_set_6_6
  wire :unit2d_set_7_7
  wire :unit2d_clr_0_0
  wire :unit2d_clr_1_1
  wire :unit2d_clr_2_2
  wire :unit2d_clr_3_3
  wire :unit2d_clr_4_4
  wire :unit2d_clr_5_5
  wire :unit2d_clr_6_6
  wire :unit2d_clr_7_7
  wire :mem_re1_0_0
  wire :mem_re1_1_1
  wire :mem_re1_2_2
  wire :mem_re1_3_3
  wire :mem_re1_4_4
  wire :mem_re1_5_5
  wire :mem_re1_6_6
  wire :mem_re1_7_7
  wire :mem_re1_1st_0_0
  wire :mem_re1_1st_1_1
  wire :mem_re1_1st_2_2
  wire :mem_re1_1st_3_3
  wire :mem_re1_1st_4_4
  wire :mem_re1_1st_5_5
  wire :mem_re1_1st_6_6
  wire :mem_re1_1st_7_7
  wire :mem_re2_0_0
  wire :mem_re2_1_1
  wire :mem_re2_2_2
  wire :mem_re2_3_3
  wire :mem_re2_4_4
  wire :mem_re2_5_5
  wire :mem_re2_6_6
  wire :mem_re2_7_7
  wire :mem_re2_1st_0_0
  wire :mem_re2_1st_1_1
  wire :mem_re2_1st_2_2
  wire :mem_re2_1st_3_3
  wire :mem_re2_1st_4_4
  wire :mem_re2_1st_5_5
  wire :mem_re2_1st_6_6
  wire :mem_re2_1st_7_7
  wire :mem_re3_0_0
  wire :mem_re3_1_1
  wire :mem_re3_2_2
  wire :mem_re3_3_3
  wire :mem_re3_4_4
  wire :mem_re3_5_5
  wire :mem_re3_6_6
  wire :mem_re3_7_7
  wire :mem_re3_1st_0_0
  wire :mem_re3_1st_1_1
  wire :mem_re3_1st_2_2
  wire :mem_re3_1st_3_3
  wire :mem_re3_1st_4_4
  wire :mem_re3_1st_5_5
  wire :mem_re3_1st_6_6
  wire :mem_re3_1st_7_7
  wire :mem_re4_0_0
  wire :mem_re4_1_1
  wire :mem_re4_2_2
  wire :mem_re4_3_3
  wire :mem_re4_4_4
  wire :mem_re4_5_5
  wire :mem_re4_6_6
  wire :mem_re4_7_7
  wire :mem_re4_1st_0_0
  wire :mem_re4_1st_1_1
  wire :mem_re4_1st_2_2
  wire :mem_re4_1st_3_3
  wire :mem_re4_1st_4_4
  wire :mem_re4_1st_5_5
  wire :mem_re4_1st_6_6
  wire :mem_re4_1st_7_7
  wire :unit2d_en_last_0_0
  wire :unit2d_en_last_1_1
  wire :unit2d_en_last_2_2
  wire :unit2d_en_last_3_3
  wire :unit2d_en_last_4_4
  wire :unit2d_en_last_5_5
  wire :unit2d_en_last_6_6
  wire :unit2d_en_last_7_7
  wire :mem_re2_last_0_0
  wire :mem_re2_last_1_1
  wire :mem_re2_last_2_2
  wire :mem_re2_last_3_3
  wire :mem_re2_last_4_4
  wire :mem_re2_last_5_5
  wire :mem_re2_last_6_6
  wire :mem_re2_last_7_7
  wire :mem_re3_last_0_0
  wire :mem_re3_last_1_1
  wire :mem_re3_last_2_2
  wire :mem_re3_last_3_3
  wire :mem_re3_last_4_4
  wire :mem_re3_last_5_5
  wire :mem_re3_last_6_6
  wire :mem_re3_last_7_7
  wire :mem_re4_last_0_0
  wire :mem_re4_last_1_1
  wire :mem_re4_last_2_2
  wire :mem_re4_last_3_3
  wire :mem_re4_last_4_4
  wire :mem_re4_last_5_5
  wire :mem_re4_last_6_6
  wire :mem_re4_last_7_7
  wire :pout_mem_data_sel_1_last_0_0
  wire :pout_mem_data_sel_1_last_1_1
  wire :pout_mem_data_sel_1_last_2_2
  wire :pout_mem_data_sel_1_last_3_3
  wire :pout_mem_data_sel_1_last_4_4
  wire :pout_mem_data_sel_1_last_5_5
  wire :pout_mem_data_sel_1_last_6_6
  wire :pout_mem_data_sel_1_last_7_7
  wire :pout_mem_data_sel_2_last_0_0
  wire :pout_mem_data_sel_2_last_1_1
  wire :pout_mem_data_sel_2_last_2_2
  wire :pout_mem_data_sel_2_last_3_3
  wire :pout_mem_data_sel_2_last_4_4
  wire :pout_mem_data_sel_2_last_5_5
  wire :pout_mem_data_sel_2_last_6_6
  wire :pout_mem_data_sel_2_last_7_7
  wire :pout_mem_data_sel_3_last_0_0
  wire :pout_mem_data_sel_3_last_1_1
  wire :pout_mem_data_sel_3_last_2_2
  wire :pout_mem_data_sel_3_last_3_3
  wire :pout_mem_data_sel_3_last_4_4
  wire :pout_mem_data_sel_3_last_5_5
  wire :pout_mem_data_sel_3_last_6_6
  wire :pout_mem_data_sel_3_last_7_7
  wire :pout_mem_data_sel_1_0_0
  wire :pout_mem_data_sel_1_1_1
  wire :pout_mem_data_sel_1_2_2
  wire :pout_mem_data_sel_1_3_3
  wire :pout_mem_data_sel_1_4_4
  wire :pout_mem_data_sel_1_5_5
  wire :pout_mem_data_sel_1_6_6
  wire :pout_mem_data_sel_1_7_7
  wire :pout_mem_data_sel_2_0_0
  wire :pout_mem_data_sel_2_1_1
  wire :pout_mem_data_sel_2_2_2
  wire :pout_mem_data_sel_2_3_3
  wire :pout_mem_data_sel_2_4_4
  wire :pout_mem_data_sel_2_5_5
  wire :pout_mem_data_sel_2_6_6
  wire :pout_mem_data_sel_2_7_7
  wire :pout_mem_data_sel_3_0_0
  wire :pout_mem_data_sel_3_1_1
  wire :pout_mem_data_sel_3_2_2
  wire :pout_mem_data_sel_3_3_3
  wire :pout_mem_data_sel_3_4_4
  wire :pout_mem_data_sel_3_5_5
  wire :pout_mem_data_sel_3_6_6
  wire :pout_mem_data_sel_3_7_7

  instance :bank0_uram_0, NvRamRws128x18
  port :nvdla_core_clk => [:bank0_uram_0, :clk]
  port :bank0_uram_0_ra => [:bank0_uram_0, :ra]
  port :bank0_uram_0_re => [:bank0_uram_0, :re]
  port [:bank0_uram_0, :dout] => :mem_rdata_0
  port :bank0_uram_0_wa => [:bank0_uram_0, :wa]
  port :bank0_uram_0_we => [:bank0_uram_0, :we]
  port :mem_wdata_0 => [:bank0_uram_0, :di]
  port :pwrbus_ram_pd => [:bank0_uram_0, :pwrbus_ram_pd]

  instance :bank1_uram_0, NvRamRws128x18
  port :nvdla_core_clk => [:bank1_uram_0, :clk]
  port :bank1_uram_0_ra => [:bank1_uram_0, :ra]
  port :bank1_uram_0_re => [:bank1_uram_0, :re]
  port [:bank1_uram_0, :dout] => :mem_rdata_1
  port :bank1_uram_0_wa => [:bank1_uram_0, :wa]
  port :bank1_uram_0_we => [:bank1_uram_0, :we]
  port :mem_wdata_1 => [:bank1_uram_0, :di]
  port :pwrbus_ram_pd => [:bank1_uram_0, :pwrbus_ram_pd]

  instance :bank2_uram_0, NvRamRws128x18
  port :nvdla_core_clk => [:bank2_uram_0, :clk]
  port :bank2_uram_0_ra => [:bank2_uram_0, :ra]
  port :bank2_uram_0_re => [:bank2_uram_0, :re]
  port [:bank2_uram_0, :dout] => :mem_rdata_2
  port :bank2_uram_0_wa => [:bank2_uram_0, :wa]
  port :bank2_uram_0_we => [:bank2_uram_0, :we]
  port :mem_wdata_2 => [:bank2_uram_0, :di]
  port :pwrbus_ram_pd => [:bank2_uram_0, :pwrbus_ram_pd]

  instance :bank3_uram_0, NvRamRws128x18
  port :nvdla_core_clk => [:bank3_uram_0, :clk]
  port :bank3_uram_0_ra => [:bank3_uram_0, :ra]
  port :bank3_uram_0_re => [:bank3_uram_0, :re]
  port [:bank3_uram_0, :dout] => :mem_rdata_3
  port :bank3_uram_0_wa => [:bank3_uram_0, :wa]
  port :bank3_uram_0_we => [:bank3_uram_0, :we]
  port :mem_wdata_3 => [:bank3_uram_0, :di]
  port :pwrbus_ram_pd => [:bank3_uram_0, :pwrbus_ram_pd]

  instance :bank4_uram_0, NvRamRws128x18
  port :nvdla_core_clk => [:bank4_uram_0, :clk]
  port :bank4_uram_0_ra => [:bank4_uram_0, :ra]
  port :bank4_uram_0_re => [:bank4_uram_0, :re]
  port [:bank4_uram_0, :dout] => :mem_rdata_4
  port :bank4_uram_0_wa => [:bank4_uram_0, :wa]
  port :bank4_uram_0_we => [:bank4_uram_0, :we]
  port :mem_wdata_4 => [:bank4_uram_0, :di]
  port :pwrbus_ram_pd => [:bank4_uram_0, :pwrbus_ram_pd]

  instance :bank5_uram_0, NvRamRws128x18
  port :nvdla_core_clk => [:bank5_uram_0, :clk]
  port :bank5_uram_0_ra => [:bank5_uram_0, :ra]
  port :bank5_uram_0_re => [:bank5_uram_0, :re]
  port [:bank5_uram_0, :dout] => :mem_rdata_5
  port :bank5_uram_0_wa => [:bank5_uram_0, :wa]
  port :bank5_uram_0_we => [:bank5_uram_0, :we]
  port :mem_wdata_5 => [:bank5_uram_0, :di]
  port :pwrbus_ram_pd => [:bank5_uram_0, :pwrbus_ram_pd]

  instance :bank6_uram_0, NvRamRws128x18
  port :nvdla_core_clk => [:bank6_uram_0, :clk]
  port :bank6_uram_0_ra => [:bank6_uram_0, :ra]
  port :bank6_uram_0_re => [:bank6_uram_0, :re]
  port [:bank6_uram_0, :dout] => :mem_rdata_6
  port :bank6_uram_0_wa => [:bank6_uram_0, :wa]
  port :bank6_uram_0_we => [:bank6_uram_0, :we]
  port :mem_wdata_6 => [:bank6_uram_0, :di]
  port :pwrbus_ram_pd => [:bank6_uram_0, :pwrbus_ram_pd]

  instance :bank7_uram_0, NvRamRws128x18
  port :nvdla_core_clk => [:bank7_uram_0, :clk]
  port :bank7_uram_0_ra => [:bank7_uram_0, :ra]
  port :bank7_uram_0_re => [:bank7_uram_0, :re]
  port [:bank7_uram_0, :dout] => :mem_rdata_7
  port :bank7_uram_0_wa => [:bank7_uram_0, :wa]
  port :bank7_uram_0_we => [:bank7_uram_0, :we]
  port :mem_wdata_7 => [:bank7_uram_0, :di]
  port :pwrbus_ram_pd => [:bank7_uram_0, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { c_cnt: 0 } do
    c_cnt <= mux(load_din, mux(data_c_end, lit(0, width: 5), (c_cnt + lit(1, width: 5)).resize(5)), c_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_line_dat_cnt: 0 } do
    _wr_line_dat_cnt_1 = mux(stripe_receive_done, (wr_line_dat_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(13), wr_line_dat_cnt)
    wr_line_dat_cnt <= mux(wr_line_dat_done, lit(0, width: 13), _wr_line_dat_cnt_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_surface_dat_cnt: 0 } do
    wr_surface_dat_cnt <= mux(wr_surface_dat_done, lit(0, width: 13), mux(wr_line_dat_done, (wr_surface_dat_cnt + lit(1, width: 13)).resize(13), wr_surface_dat_cnt))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { surface_cnt_rd: 0 } do
    _surface_cnt_rd_2 = mux(wr_surface_dat_done, (surface_cnt_rd.resize(32) + lit(1, width: 32)).resize(32).resize(10), surface_cnt_rd)
    surface_cnt_rd <= mux(wr_subcube_dat_done, lit(0, width: 10), _surface_cnt_rd_2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_splitc_cnt: 0 } do
    _wr_splitc_cnt_3 = mux(wr_subcube_dat_done, (wr_splitc_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(8), wr_splitc_cnt)
    wr_splitc_cnt <= mux(wr_total_cube_done, lit(0, width: 8), _wr_splitc_cnt_3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buffer_lines_num: 0 } do
    _buffer_lines_num_4 = case_expr(pooling_stride_v_cfg, {
      0 => buffer_lines_0,
      1 => buffer_lines_1,
      2 => buffer_lines_2
    }, default: buffer_lines_3, width: 4)
    buffer_lines_num <= mux(pdp_op_start, mux(pooling_stride_big, lit(1, width: 4), _buffer_lines_num_4), buffer_lines_num)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { strip_ycnt_stride: 0 } do
    strip_ycnt_stride <= case_expr(((init_cnt | stride_end) | wr_line_dat_done), {
      1 => strip_ycnt_stride_f,
      0 => strip_ycnt_stride
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { strip_ycnt_psize: 0 } do
    _strip_ycnt_psize_5 = mux(wr_line_dat_done, (strip_ycnt_psize.resize(32) + lit(1, width: 32)).resize(32).resize(3), strip_ycnt_psize)
    _strip_ycnt_psize_6 = mux(strip_ycnt_stride_f.ule(cat(lit(0, width: 1), pooling_size_v_cfg)), strip_ycnt_stride_f[2..0], lit(0, width: 3))
    _strip_ycnt_psize_7 = mux(cat(lit(0, width: 1), pooling_size_v_cfg).uge(pooling_stride_v_cfg), mux(pooling_2d_rdy, pooling_size_minus_sride, _strip_ycnt_psize_5), _strip_ycnt_psize_6)
    strip_ycnt_psize <= mux(init_cnt, padding_v_cfg, _strip_ycnt_psize_7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { need_bubble: 0, bubble_num_use: 0 } do
    _need_bubble_8 = mux(cat(lit(0, width: 1), flush_num).uge(first_out_num), lit(1, width: 1), reduce_or(bubble_add))
    need_bubble <= mux(wr_subcube_dat_done, need_flush, mux(last_line_in, _need_bubble_8, need_bubble))
    _bubble_num_use_9 = mux(cat(lit(0, width: 1), flush_num).uge(first_out_num), (((flush_num - first_out_num[2..0]) + lit(1, width: 3)).resize(3) + bubble_add).resize(3), mux(reduce_or(bubble_add), bubble_add, lit(0, width: 3)))
    bubble_num_use <= mux(wr_subcube_dat_done, mux(need_flush, flush_num, lit(0, width: 3)), mux(last_line_in, _bubble_num_use_9, bubble_num_use))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bubble_num: 0 } do
    _bubble_num_10 = mux(cat(lit(0, width: 1), flush_num).uge(first_out_num), ((flush_num - first_out_num[2..0]) + lit(1, width: 3)).resize(3), lit(0, width: 3))
    bubble_num <= mux(pdp_op_start, _bubble_num_10, bubble_num)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bubble_add: 0 } do
    _bubble_add_11 = (((up_pnum0 == next2_1) | (cat(lit(0, width: 2), up_pnum1) == next2_1)) | (cat(lit(0, width: 1), up_pnum2) == next2_1))
    _bubble_add_12 = (((_bubble_add_11 | (cat(lit(0, width: 1), up_pnum3) == next2_1)) | (up_pnum4 == next2_1)) | (up_pnum5 == next2_1))
    _bubble_add_13 = (((up_pnum0 == next2_0) | (cat(lit(0, width: 2), up_pnum1) == next2_0)) | (cat(lit(0, width: 1), up_pnum2) == next2_0))
    _bubble_add_14 = (((_bubble_add_13 | (cat(lit(0, width: 1), up_pnum3) == next2_0)) | (up_pnum4 == next2_0)) | (up_pnum5 == next2_0))
    _bubble_add_15 = (((up_pnum0 == next3_2) | (cat(lit(0, width: 2), up_pnum1) == next3_2)) | (cat(lit(0, width: 1), up_pnum2) == next3_2))
    _bubble_add_16 = (((_bubble_add_15 | (cat(lit(0, width: 1), up_pnum3) == next3_2)) | (up_pnum4 == next3_2)) | (up_pnum5 == next3_2))
    _bubble_add_17 = (((up_pnum0 == next3_1) | (cat(lit(0, width: 2), up_pnum1) == next3_1)) | (cat(lit(0, width: 1), up_pnum2) == next3_1))
    _bubble_add_18 = (((_bubble_add_17 | (cat(lit(0, width: 1), up_pnum3) == next3_1)) | (up_pnum4 == next3_1)) | (up_pnum5 == next3_1))
    _bubble_add_19 = (((up_pnum0 == next3_0) | (cat(lit(0, width: 2), up_pnum1) == next3_0)) | (cat(lit(0, width: 1), up_pnum2) == next3_0))
    _bubble_add_20 = (((_bubble_add_19 | (cat(lit(0, width: 1), up_pnum3) == next3_0)) | (up_pnum4 == next3_0)) | (up_pnum5 == next3_0))
    _bubble_add_21 = mux(_bubble_add_16, lit(3, width: 3), mux(_bubble_add_18, lit(2, width: 3), mux(_bubble_add_20, lit(1, width: 3), lit(0, width: 3))))
    _bubble_add_22 = (((up_pnum0 == next4_3) | (cat(lit(0, width: 2), up_pnum1) == next4_3)) | (cat(lit(0, width: 1), up_pnum2) == next4_3))
    _bubble_add_23 = (((_bubble_add_22 | (cat(lit(0, width: 1), up_pnum3) == next4_3)) | (up_pnum4 == next4_3)) | (up_pnum5 == next4_3))
    _bubble_add_24 = (((up_pnum0 == next4_2) | (cat(lit(0, width: 2), up_pnum1) == next4_2)) | (cat(lit(0, width: 1), up_pnum2) == next4_2))
    _bubble_add_25 = (((_bubble_add_24 | (cat(lit(0, width: 1), up_pnum3) == next4_2)) | (up_pnum4 == next4_2)) | (up_pnum5 == next4_2))
    _bubble_add_26 = (((up_pnum0 == next4_1) | (cat(lit(0, width: 2), up_pnum1) == next4_1)) | (cat(lit(0, width: 1), up_pnum2) == next4_1))
    _bubble_add_27 = (((_bubble_add_26 | (cat(lit(0, width: 1), up_pnum3) == next4_1)) | (up_pnum4 == next4_1)) | (up_pnum5 == next4_1))
    _bubble_add_28 = (((up_pnum0 == next4_0) | (cat(lit(0, width: 2), up_pnum1) == next4_0)) | (cat(lit(0, width: 1), up_pnum2) == next4_0))
    _bubble_add_29 = (((_bubble_add_28 | (cat(lit(0, width: 1), up_pnum3) == next4_0)) | (up_pnum4 == next4_0)) | (up_pnum5 == next4_0))
    _bubble_add_30 = mux(_bubble_add_25, lit(3, width: 3), mux(_bubble_add_27, lit(2, width: 3), mux(_bubble_add_29, lit(1, width: 3), lit(0, width: 3))))
    _bubble_add_31 = (((up_pnum0 == next5_4) | (cat(lit(0, width: 2), up_pnum1) == next5_4)) | (cat(lit(0, width: 1), up_pnum2) == next5_4))
    _bubble_add_32 = (((_bubble_add_31 | (cat(lit(0, width: 1), up_pnum3) == next5_4)) | (up_pnum4 == next5_4)) | (up_pnum5 == next5_4))
    _bubble_add_33 = (((up_pnum0 == next5_3) | (cat(lit(0, width: 2), up_pnum1) == next5_3)) | (cat(lit(0, width: 1), up_pnum2) == next5_3))
    _bubble_add_34 = (((_bubble_add_33 | (cat(lit(0, width: 1), up_pnum3) == next5_3)) | (up_pnum4 == next5_3)) | (up_pnum5 == next5_3))
    _bubble_add_35 = (((up_pnum0 == next5_2) | (cat(lit(0, width: 2), up_pnum1) == next5_2)) | (cat(lit(0, width: 1), up_pnum2) == next5_2))
    _bubble_add_36 = (((_bubble_add_35 | (cat(lit(0, width: 1), up_pnum3) == next5_2)) | (up_pnum4 == next5_2)) | (up_pnum5 == next5_2))
    _bubble_add_37 = (((up_pnum0 == next5_1) | (cat(lit(0, width: 2), up_pnum1) == next5_1)) | (cat(lit(0, width: 1), up_pnum2) == next5_1))
    _bubble_add_38 = (((_bubble_add_37 | (cat(lit(0, width: 1), up_pnum3) == next5_1)) | (up_pnum4 == next5_1)) | (up_pnum5 == next5_1))
    _bubble_add_39 = (((up_pnum0 == next5_0) | (cat(lit(0, width: 2), up_pnum1) == next5_0)) | (cat(lit(0, width: 1), up_pnum2) == next5_0))
    _bubble_add_40 = (((_bubble_add_39 | (cat(lit(0, width: 1), up_pnum3) == next5_0)) | (up_pnum4 == next5_0)) | (up_pnum5 == next5_0))
    _bubble_add_41 = mux(_bubble_add_36, lit(3, width: 3), mux(_bubble_add_38, lit(2, width: 3), mux(_bubble_add_40, lit(1, width: 3), lit(0, width: 3))))
    _bubble_add_42 = (((up_pnum0 == next6_5) | (cat(lit(0, width: 2), up_pnum1) == next6_5)) | (cat(lit(0, width: 1), up_pnum2) == next6_5))
    _bubble_add_43 = (((_bubble_add_42 | (cat(lit(0, width: 1), up_pnum3) == next6_5)) | (up_pnum4 == next6_5)) | (up_pnum5 == next6_5))
    _bubble_add_44 = (((up_pnum0 == next6_4) | (cat(lit(0, width: 2), up_pnum1) == next6_4)) | (cat(lit(0, width: 1), up_pnum2) == next6_4))
    _bubble_add_45 = (((_bubble_add_44 | (cat(lit(0, width: 1), up_pnum3) == next6_4)) | (up_pnum4 == next6_4)) | (up_pnum5 == next6_4))
    _bubble_add_46 = (((up_pnum0 == next6_3) | (cat(lit(0, width: 2), up_pnum1) == next6_3)) | (cat(lit(0, width: 1), up_pnum2) == next6_3))
    _bubble_add_47 = (((_bubble_add_46 | (cat(lit(0, width: 1), up_pnum3) == next6_3)) | (up_pnum4 == next6_3)) | (up_pnum5 == next6_3))
    _bubble_add_48 = (((up_pnum0 == next6_2) | (cat(lit(0, width: 2), up_pnum1) == next6_2)) | (cat(lit(0, width: 1), up_pnum2) == next6_2))
    _bubble_add_49 = (((_bubble_add_48 | (cat(lit(0, width: 1), up_pnum3) == next6_2)) | (up_pnum4 == next6_2)) | (up_pnum5 == next6_2))
    _bubble_add_50 = (((up_pnum0 == next6_1) | (cat(lit(0, width: 2), up_pnum1) == next6_1)) | (cat(lit(0, width: 1), up_pnum2) == next6_1))
    _bubble_add_51 = (((_bubble_add_50 | (cat(lit(0, width: 1), up_pnum3) == next6_1)) | (up_pnum4 == next6_1)) | (up_pnum5 == next6_1))
    _bubble_add_52 = (((up_pnum0 == next6_0) | (cat(lit(0, width: 2), up_pnum1) == next6_0)) | (cat(lit(0, width: 1), up_pnum2) == next6_0))
    _bubble_add_53 = (((_bubble_add_52 | (cat(lit(0, width: 1), up_pnum3) == next6_0)) | (up_pnum4 == next6_0)) | (up_pnum5 == next6_0))
    _bubble_add_54 = mux(_bubble_add_49, lit(3, width: 3), mux(_bubble_add_51, lit(2, width: 3), mux(_bubble_add_53, lit(1, width: 3), lit(0, width: 3))))
    _bubble_add_55 = mux(_bubble_add_43, lit(6, width: 3), mux(_bubble_add_45, lit(5, width: 3), mux(_bubble_add_47, lit(4, width: 3), _bubble_add_54)))
    _bubble_add_56 = (((up_pnum0 == next7_6) | (cat(lit(0, width: 2), up_pnum1) == next7_6)) | (cat(lit(0, width: 1), up_pnum2) == next7_6))
    _bubble_add_57 = (((_bubble_add_56 | (cat(lit(0, width: 1), up_pnum3) == next7_6)) | (up_pnum4 == next7_6)) | (up_pnum5 == next7_6))
    _bubble_add_58 = (((up_pnum0 == next7_5) | (cat(lit(0, width: 2), up_pnum1) == next7_5)) | (cat(lit(0, width: 1), up_pnum2) == next7_5))
    _bubble_add_59 = (((_bubble_add_58 | (cat(lit(0, width: 1), up_pnum3) == next7_5)) | (up_pnum4 == next7_5)) | (up_pnum5 == next7_5))
    _bubble_add_60 = (((up_pnum0 == next7_4) | (cat(lit(0, width: 2), up_pnum1) == next7_4)) | (cat(lit(0, width: 1), up_pnum2) == next7_4))
    _bubble_add_61 = (((_bubble_add_60 | (cat(lit(0, width: 1), up_pnum3) == next7_4)) | (up_pnum4 == next7_4)) | (up_pnum5 == next7_4))
    _bubble_add_62 = (((up_pnum0 == next7_3) | (cat(lit(0, width: 2), up_pnum1) == next7_3)) | (cat(lit(0, width: 1), up_pnum2) == next7_3))
    _bubble_add_63 = (((_bubble_add_62 | (cat(lit(0, width: 1), up_pnum3) == next7_3)) | (up_pnum4 == next7_3)) | (up_pnum5 == next7_3))
    _bubble_add_64 = (((up_pnum0 == next7_2) | (cat(lit(0, width: 2), up_pnum1) == next7_2)) | (cat(lit(0, width: 1), up_pnum2) == next7_2))
    _bubble_add_65 = (((_bubble_add_64 | (cat(lit(0, width: 1), up_pnum3) == next7_2)) | (up_pnum4 == next7_2)) | (up_pnum5 == next7_2))
    _bubble_add_66 = (((up_pnum0 == next7_1) | (cat(lit(0, width: 2), up_pnum1) == next7_1)) | (cat(lit(0, width: 1), up_pnum2) == next7_1))
    _bubble_add_67 = (((_bubble_add_66 | (cat(lit(0, width: 1), up_pnum3) == next7_1)) | (up_pnum4 == next7_1)) | (up_pnum5 == next7_1))
    _bubble_add_68 = (((up_pnum0 == next7_0) | (cat(lit(0, width: 2), up_pnum1) == next7_0)) | (cat(lit(0, width: 1), up_pnum2) == next7_0))
    _bubble_add_69 = (((_bubble_add_68 | (cat(lit(0, width: 1), up_pnum3) == next7_0)) | (up_pnum4 == next7_0)) | (up_pnum5 == next7_0))
    _bubble_add_70 = mux(_bubble_add_65, lit(3, width: 3), mux(_bubble_add_67, lit(2, width: 3), mux(_bubble_add_69, lit(1, width: 3), lit(0, width: 3))))
    _bubble_add_71 = mux(_bubble_add_59, lit(6, width: 3), mux(_bubble_add_61, lit(5, width: 3), mux(_bubble_add_63, lit(4, width: 3), _bubble_add_70)))
    bubble_add <= case_expr(flush_in_next_surf.resize(4), {
      2 => mux(_bubble_add_12, lit(2, width: 3), mux(_bubble_add_14, lit(1, width: 3), lit(0, width: 3))),
      3 => _bubble_add_21,
      4 => mux(_bubble_add_23, lit(4, width: 3), _bubble_add_30),
      5 => mux(_bubble_add_32, lit(5, width: 3), mux(_bubble_add_34, lit(4, width: 3), _bubble_add_41)),
      6 => _bubble_add_55,
      7 => mux(_bubble_add_57, lit(7, width: 3), _bubble_add_71)
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk do
    _pnum_flush0_72 = mux((unit2d_cnt_pooling_a7 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(1, width: 3)).resize(3), pnum_flush0)
    _pnum_flush0_73 = mux((unit2d_cnt_pooling_a6 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(1, width: 3)).resize(3), _pnum_flush0_72)
    _pnum_flush0_74 = mux((unit2d_cnt_pooling_a5 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(1, width: 3)).resize(3), _pnum_flush0_73)
    _pnum_flush0_75 = mux((unit2d_cnt_pooling_a4 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(1, width: 3)).resize(3), _pnum_flush0_74)
    _pnum_flush0_76 = mux((unit2d_cnt_pooling_a3 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(1, width: 3)).resize(3), _pnum_flush0_75)
    _pnum_flush0_77 = mux((unit2d_cnt_pooling_a2 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(1, width: 3)).resize(3), _pnum_flush0_76)
    _pnum_flush0_78 = mux((unit2d_cnt_pooling_a1 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), unit2d_cnt_pooling_max, _pnum_flush0_77)
    pnum_flush0 <= mux(last_line_in, mux((unit2d_cnt_pooling == unit2d_cnt_pooling_max), lit(0, width: 3), _pnum_flush0_78), pnum_flush0)
    _pnum_flush1_79 = mux((unit2d_cnt_pooling_a7 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(2, width: 3)).resize(3), pnum_flush1)
    _pnum_flush1_80 = mux((unit2d_cnt_pooling_a6 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(2, width: 3)).resize(3), _pnum_flush1_79)
    _pnum_flush1_81 = mux((unit2d_cnt_pooling_a5 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(2, width: 3)).resize(3), _pnum_flush1_80)
    _pnum_flush1_82 = mux((unit2d_cnt_pooling_a4 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(2, width: 3)).resize(3), _pnum_flush1_81)
    _pnum_flush1_83 = mux((unit2d_cnt_pooling_a3 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(2, width: 3)).resize(3), _pnum_flush1_82)
    _pnum_flush1_84 = mux((unit2d_cnt_pooling_a2 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), unit2d_cnt_pooling_max, _pnum_flush1_83)
    _pnum_flush1_85 = mux((unit2d_cnt_pooling_a1 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(0, width: 3), _pnum_flush1_84)
    pnum_flush1 <= mux(last_line_in, mux((unit2d_cnt_pooling == unit2d_cnt_pooling_max), lit(1, width: 3), _pnum_flush1_85), pnum_flush1)
    _pnum_flush2_86 = mux((unit2d_cnt_pooling_a7 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(3, width: 3)).resize(3), pnum_flush2)
    _pnum_flush2_87 = mux((unit2d_cnt_pooling_a6 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(3, width: 3)).resize(3), _pnum_flush2_86)
    _pnum_flush2_88 = mux((unit2d_cnt_pooling_a5 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(3, width: 3)).resize(3), _pnum_flush2_87)
    _pnum_flush2_89 = mux((unit2d_cnt_pooling_a4 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(3, width: 3)).resize(3), _pnum_flush2_88)
    _pnum_flush2_90 = mux((unit2d_cnt_pooling_a3 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), unit2d_cnt_pooling_max, _pnum_flush2_89)
    _pnum_flush2_91 = mux((unit2d_cnt_pooling_a2 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(0, width: 3), _pnum_flush2_90)
    _pnum_flush2_92 = mux((unit2d_cnt_pooling_a1 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(1, width: 3), _pnum_flush2_91)
    pnum_flush2 <= mux(last_line_in, mux((unit2d_cnt_pooling == unit2d_cnt_pooling_max), lit(2, width: 3), _pnum_flush2_92), pnum_flush2)
    _pnum_flush3_93 = mux((unit2d_cnt_pooling_a7 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(4, width: 3)).resize(3), pnum_flush3)
    _pnum_flush3_94 = mux((unit2d_cnt_pooling_a6 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(4, width: 3)).resize(3), _pnum_flush3_93)
    _pnum_flush3_95 = mux((unit2d_cnt_pooling_a5 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(4, width: 3)).resize(3), _pnum_flush3_94)
    _pnum_flush3_96 = mux((unit2d_cnt_pooling_a4 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), unit2d_cnt_pooling_max, _pnum_flush3_95)
    _pnum_flush3_97 = mux((unit2d_cnt_pooling_a3 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(0, width: 3), _pnum_flush3_96)
    _pnum_flush3_98 = mux((unit2d_cnt_pooling_a2 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(1, width: 3), _pnum_flush3_97)
    _pnum_flush3_99 = mux((unit2d_cnt_pooling_a1 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(2, width: 3), _pnum_flush3_98)
    pnum_flush3 <= mux(last_line_in, mux((unit2d_cnt_pooling == unit2d_cnt_pooling_max), lit(3, width: 3), _pnum_flush3_99), pnum_flush3)
    _pnum_flush4_100 = mux((unit2d_cnt_pooling_a7 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(5, width: 3)).resize(3), pnum_flush4)
    _pnum_flush4_101 = mux((unit2d_cnt_pooling_a6 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(5, width: 3)).resize(3), _pnum_flush4_100)
    _pnum_flush4_102 = mux((unit2d_cnt_pooling_a5 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), unit2d_cnt_pooling_max, _pnum_flush4_101)
    _pnum_flush4_103 = mux((unit2d_cnt_pooling_a4 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(0, width: 3), _pnum_flush4_102)
    _pnum_flush4_104 = mux((unit2d_cnt_pooling_a3 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(1, width: 3), _pnum_flush4_103)
    _pnum_flush4_105 = mux((unit2d_cnt_pooling_a2 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(2, width: 3), _pnum_flush4_104)
    _pnum_flush4_106 = mux((unit2d_cnt_pooling_a1 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(3, width: 3), _pnum_flush4_105)
    pnum_flush4 <= mux(last_line_in, mux((unit2d_cnt_pooling == unit2d_cnt_pooling_max), lit(4, width: 3), _pnum_flush4_106), pnum_flush4)
    _pnum_flush5_107 = mux((unit2d_cnt_pooling_a7 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), (unit2d_cnt_pooling + lit(6, width: 3)).resize(3), pnum_flush5)
    _pnum_flush5_108 = mux((unit2d_cnt_pooling_a6 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), unit2d_cnt_pooling_max, _pnum_flush5_107)
    _pnum_flush5_109 = mux((unit2d_cnt_pooling_a5 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(0, width: 3), _pnum_flush5_108)
    _pnum_flush5_110 = mux((unit2d_cnt_pooling_a4 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(1, width: 3), _pnum_flush5_109)
    _pnum_flush5_111 = mux((unit2d_cnt_pooling_a3 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(2, width: 3), _pnum_flush5_110)
    _pnum_flush5_112 = mux((unit2d_cnt_pooling_a2 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(3, width: 3), _pnum_flush5_111)
    _pnum_flush5_113 = mux((unit2d_cnt_pooling_a1 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(4, width: 3), _pnum_flush5_112)
    pnum_flush5 <= mux(last_line_in, mux((unit2d_cnt_pooling == unit2d_cnt_pooling_max), lit(5, width: 3), _pnum_flush5_113), pnum_flush5)
    _pnum_flush6_114 = mux((unit2d_cnt_pooling_a7 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), unit2d_cnt_pooling_max, pnum_flush6)
    _pnum_flush6_115 = mux((unit2d_cnt_pooling_a6 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(0, width: 3), _pnum_flush6_114)
    _pnum_flush6_116 = mux((unit2d_cnt_pooling_a5 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(1, width: 3), _pnum_flush6_115)
    _pnum_flush6_117 = mux((unit2d_cnt_pooling_a4 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(2, width: 3), _pnum_flush6_116)
    _pnum_flush6_118 = mux((unit2d_cnt_pooling_a3 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(3, width: 3), _pnum_flush6_117)
    _pnum_flush6_119 = mux((unit2d_cnt_pooling_a2 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(4, width: 3), _pnum_flush6_118)
    _pnum_flush6_120 = mux((unit2d_cnt_pooling_a1 == cat(lit(0, width: 1), unit2d_cnt_pooling_max)), lit(5, width: 3), _pnum_flush6_119)
    pnum_flush6 <= mux(last_line_in, mux((unit2d_cnt_pooling == unit2d_cnt_pooling_max), lit(6, width: 3), _pnum_flush6_120), pnum_flush6)
  end

  sequential clock: :nvdla_core_clk do
    _up_pnum1_121 = mux((stride == lit(1, width: 5)), lit(1, width: 1), ((stride == lit(2, width: 5)) | (stride == lit(3, width: 5))))
    _up_pnum1_122 = case_expr(stride, {
      1 => lit(1, width: 1),
      2 => lit(1, width: 1)
    }, default: ((stride == lit(3, width: 5)) | (stride == lit(4, width: 5))), width: 1)
    _up_pnum1_123 = case_expr(stride, {
      1 => lit(1, width: 1),
      2 => lit(1, width: 1)
    }, default: (((stride == lit(3, width: 5)) | (stride == lit(4, width: 5))) | (stride == lit(5, width: 5))), width: 1)
    up_pnum1 <= case_expr(padding_v_cfg, {
      0 => lit(0, width: 1),
      1 => (stride == lit(1, width: 5)),
      2 => mux((stride == lit(1, width: 5)), lit(1, width: 1), (stride == lit(2, width: 5))),
      3 => _up_pnum1_121,
      4 => _up_pnum1_122,
      5 => _up_pnum1_123
    }, default: up_pnum1, width: 1)
    _up_pnum2_124 = case_expr(stride, {
      1 => lit(2, width: 2),
      2 => lit(2, width: 2)
    }, default: lit(0, width: 2), width: 2)
    up_pnum2 <= case_expr(padding_v_cfg, {
      0 => lit(0, width: 2),
      1 => lit(0, width: 2),
      2 => mux((stride == lit(1, width: 5)), lit(2, width: 2), lit(0, width: 2)),
      3 => mux((stride == lit(1, width: 5)), lit(2, width: 2), lit(0, width: 2)),
      4 => _up_pnum2_124,
      5 => _up_pnum2_124
    }, default: up_pnum2, width: 2)
    up_pnum3 <= case_expr(padding_v_cfg, {
      0 => lit(0, width: 2),
      1 => lit(0, width: 2),
      2 => lit(0, width: 2),
      3 => mux((stride == lit(1, width: 5)), lit(3, width: 2), lit(0, width: 2)),
      4 => mux((stride == lit(1, width: 5)), lit(3, width: 2), lit(0, width: 2)),
      5 => mux((stride == lit(1, width: 5)), lit(3, width: 2), lit(0, width: 2))
    }, default: up_pnum3, width: 2)
    up_pnum4 <= case_expr(padding_v_cfg, {
      0 => lit(0, width: 3),
      1 => lit(0, width: 3),
      2 => lit(0, width: 3),
      3 => lit(0, width: 3),
      4 => mux((stride == lit(1, width: 5)), lit(4, width: 3), lit(0, width: 3)),
      5 => mux((stride == lit(1, width: 5)), lit(4, width: 3), lit(0, width: 3))
    }, default: up_pnum4, width: 3)
    up_pnum5 <= case_expr(padding_v_cfg, {
      0 => lit(0, width: 3),
      1 => lit(0, width: 3),
      2 => lit(0, width: 3),
      3 => lit(0, width: 3),
      4 => lit(0, width: 3),
      5 => mux((stride == lit(1, width: 5)), lit(5, width: 3), lit(0, width: 3))
    }, default: up_pnum5, width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { subend_need_flush_flg: 0 } do
    subend_need_flush_flg <= mux(((wr_subcube_dat_done & need_flush) & is_one_width_in), lit(1, width: 1), mux(one_width_bubble_end, lit(0, width: 1), subend_need_flush_flg))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { surfend_need_bubble_flg: 0 } do
    surfend_need_bubble_flg <= mux(((wr_surface_dat_done & need_bubble) & is_one_width_in), lit(1, width: 1), mux(one_width_bubble_end, lit(0, width: 1), surfend_need_bubble_flg))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_datin_disable: 0 } do
    _cur_datin_disable_125 = (((wr_subcube_dat_done & need_flush) & (~is_one_width_in)) | (subend_need_flush_flg & one_width_bubble_end))
    _cur_datin_disable_126 = (((wr_surface_dat_done & need_bubble) & (~is_one_width_in)) | (surfend_need_bubble_flg & one_width_bubble_end))
    _cur_datin_disable_127 = mux(_cur_datin_disable_126, lit(1, width: 1), mux(bubble_en_end, lit(0, width: 1), cur_datin_disable))
    cur_datin_disable <= mux(_cur_datin_disable_125, lit(1, width: 1), _cur_datin_disable_127)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pout_width_cur_latch: 0 } do
    pout_width_cur_latch <= mux(((wr_subcube_dat_done & need_flush) | (wr_surface_dat_done & need_bubble)), pout_width_cur, pout_width_cur_latch)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { channel_cnt: 0 } do
    _channel_cnt_128 = mux(last_c, lit(0, width: 5), mux(one_width_norm_rdy, (channel_cnt + lit(1, width: 5)).resize(5), channel_cnt))
    channel_cnt <= mux(cur_datin_disable, _channel_cnt_128, lit(0, width: 5))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { line_cnt: 0 } do
    _line_cnt_129 = mux(line_end, lit(0, width: 13), mux(last_c, (line_cnt + lit(1, width: 13)).resize(13), line_cnt))
    line_cnt <= mux(cur_datin_disable, _line_cnt_129, lit(0, width: 13))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bubble_cnt: 0 } do
    _bubble_cnt_130 = mux(bubble_en_end, lit(0, width: 3), mux(line_end, (bubble_cnt + lit(1, width: 3)).resize(3), bubble_cnt))
    bubble_cnt <= mux(cur_datin_disable, _bubble_cnt_130, lit(0, width: 3))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cube_end_flag: 0 } do
    cube_end_flag <= mux(wr_subcube_dat_done, lit(1, width: 1), mux(load_din, lit(0, width: 1), cube_end_flag))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_out_en: 0 } do
    _last_out_en_131 = ((((need_bubble & bubble_en_end) & (~cube_end_flag)) & (bubble_add < flush_in_next_surf)) | ((((~need_bubble) & need_flush) & wr_surface_dat_done) & (~wr_subcube_dat_done)))
    last_out_en <= mux((first_out_num != lit(1, width: 4)), mux(_last_out_en_131, lit(1, width: 1), mux(last_out_done, lit(0, width: 1), last_out_en)), lit(0, width: 1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_out_cnt: 0 } do
    _last_out_cnt_132 = (((last_out_cnt == first_out_num_dec2) & need_bubble) | ((~need_bubble) & (last_out_cnt == flush_num_dec1)))
    _last_out_cnt_133 = mux(wr_line_dat_done, mux(_last_out_cnt_132, lit(0, width: 3), (last_out_cnt + lit(1, width: 3)).resize(3)), last_out_cnt)
    last_out_cnt <= mux(last_out_en, _last_out_cnt_133, lit(0, width: 3))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { one_width_disable: 0 } do
    one_width_disable <= mux((wr_line_dat_done & is_one_width_in), lit(1, width: 1), mux(one_width_bubble_end, lit(0, width: 1), one_width_disable))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { one_width_bubble_cnt: 0 } do
    _one_width_bubble_cnt_134 = mux(pooling1d_norm_rdy, (one_width_bubble_cnt + lit(1, width: 3)).resize(3), one_width_bubble_cnt)
    one_width_bubble_cnt <= mux(one_width_disable, mux(one_width_bubble_end, lit(0, width: 3), _one_width_bubble_cnt_134), lit(0, width: 3))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_cnt_stride: 0 } do
    _unit2d_cnt_stride_135 = mux(stride_trig_end, lit(0, width: 3), (unit2d_cnt_stride.resize(32) + lit(1, width: 32)).resize(32).resize(3))
    unit2d_cnt_stride <= mux(init_cnt, padding_stride_num, mux(stride_end, _unit2d_cnt_stride_135, unit2d_cnt_stride))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_cnt_pooling: 0 } do
    _unit2d_cnt_pooling_136 = mux(unit2d_cnt_pooling_end, lit(0, width: 3), (unit2d_cnt_pooling.resize(32) + lit(1, width: 32)).resize(32).resize(3))
    unit2d_cnt_pooling <= mux(init_cnt, lit(0, width: 3), mux((pooling_2d_rdy | wr_surface_dat_done), _unit2d_cnt_pooling_136, unit2d_cnt_pooling))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_en_lane_0: 0 } do
    unit2d_en_lane_0 <= mux(wr_total_cube_done, lit(0, width: 1), mux(unit2d_set_0_0, lit(1, width: 1), mux(unit2d_clr_0_0, lit(0, width: 1), unit2d_en_lane_0)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_en_lane_1: 0 } do
    unit2d_en_lane_1 <= mux(wr_total_cube_done, lit(0, width: 1), mux(unit2d_set_1_1, lit(1, width: 1), mux(unit2d_clr_1_1, lit(0, width: 1), unit2d_en_lane_1)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_en_lane_2: 0 } do
    unit2d_en_lane_2 <= mux(wr_total_cube_done, lit(0, width: 1), mux(unit2d_set_2_2, lit(1, width: 1), mux(unit2d_clr_2_2, lit(0, width: 1), unit2d_en_lane_2)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_en_lane_3: 0 } do
    unit2d_en_lane_3 <= mux(wr_total_cube_done, lit(0, width: 1), mux(unit2d_set_3_3, lit(1, width: 1), mux(unit2d_clr_3_3, lit(0, width: 1), unit2d_en_lane_3)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_en_lane_4: 0 } do
    unit2d_en_lane_4 <= mux(wr_total_cube_done, lit(0, width: 1), mux(unit2d_set_4_4, lit(1, width: 1), mux(unit2d_clr_4_4, lit(0, width: 1), unit2d_en_lane_4)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_en_lane_5: 0 } do
    unit2d_en_lane_5 <= mux(wr_total_cube_done, lit(0, width: 1), mux(unit2d_set_5_5, lit(1, width: 1), mux(unit2d_clr_5_5, lit(0, width: 1), unit2d_en_lane_5)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_en_lane_6: 0 } do
    unit2d_en_lane_6 <= mux(wr_total_cube_done, lit(0, width: 1), mux(unit2d_set_6_6, lit(1, width: 1), mux(unit2d_clr_6_6, lit(0, width: 1), unit2d_en_lane_6)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_en_lane_7: 0 } do
    unit2d_en_lane_7 <= mux(wr_total_cube_done, lit(0, width: 1), mux(unit2d_set_7_7, lit(1, width: 1), mux(unit2d_clr_7_7, lit(0, width: 1), unit2d_en_lane_7)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datin_buf: 0 } do
    datin_buf <= mux((load_din == lit(1, width: 1)), pooling1d_pd_use, datin_buf)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_line_end_buf: 0 } do
    wr_line_end_buf <= mux((load_din == lit(1, width: 1)), wr_line_dat_done, wr_line_end_buf)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_surface_dat_done_buf: 0 } do
    wr_surface_dat_done_buf <= mux((load_din == lit(1, width: 1)), wr_surface_dat_done, wr_surface_dat_done_buf)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_0: 0 } do
    _unit2d_vsize_cnt_0_137 = mux((unit2d_en_lane_0 & wr_line_dat_done), (unit2d_vsize_cnt_0 + lit(1, width: 3)).resize(3), unit2d_vsize_cnt_0)
    unit2d_vsize_cnt_0 <= mux(unit2d_set_0_0, lit(0, width: 3), _unit2d_vsize_cnt_0_137)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_1: 0 } do
    _unit2d_vsize_cnt_1_138 = mux((unit2d_en_lane_1 & wr_line_dat_done), (unit2d_vsize_cnt_1 + lit(1, width: 3)).resize(3), unit2d_vsize_cnt_1)
    unit2d_vsize_cnt_1 <= mux(unit2d_set_1_1, lit(0, width: 3), _unit2d_vsize_cnt_1_138)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_2: 0 } do
    _unit2d_vsize_cnt_2_139 = mux((unit2d_en_lane_2 & wr_line_dat_done), (unit2d_vsize_cnt_2 + lit(1, width: 3)).resize(3), unit2d_vsize_cnt_2)
    unit2d_vsize_cnt_2 <= mux(unit2d_set_2_2, lit(0, width: 3), _unit2d_vsize_cnt_2_139)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_3: 0 } do
    _unit2d_vsize_cnt_3_140 = mux((unit2d_en_lane_3 & wr_line_dat_done), (unit2d_vsize_cnt_3 + lit(1, width: 3)).resize(3), unit2d_vsize_cnt_3)
    unit2d_vsize_cnt_3 <= mux(unit2d_set_3_3, lit(0, width: 3), _unit2d_vsize_cnt_3_140)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_4: 0 } do
    _unit2d_vsize_cnt_4_141 = mux((unit2d_en_lane_4 & wr_line_dat_done), (unit2d_vsize_cnt_4 + lit(1, width: 3)).resize(3), unit2d_vsize_cnt_4)
    unit2d_vsize_cnt_4 <= mux(unit2d_set_4_4, lit(0, width: 3), _unit2d_vsize_cnt_4_141)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_5: 0 } do
    _unit2d_vsize_cnt_5_142 = mux((unit2d_en_lane_5 & wr_line_dat_done), (unit2d_vsize_cnt_5 + lit(1, width: 3)).resize(3), unit2d_vsize_cnt_5)
    unit2d_vsize_cnt_5 <= mux(unit2d_set_5_5, lit(0, width: 3), _unit2d_vsize_cnt_5_142)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_6: 0 } do
    _unit2d_vsize_cnt_6_143 = mux((unit2d_en_lane_6 & wr_line_dat_done), (unit2d_vsize_cnt_6 + lit(1, width: 3)).resize(3), unit2d_vsize_cnt_6)
    unit2d_vsize_cnt_6 <= mux(unit2d_set_6_6, lit(0, width: 3), _unit2d_vsize_cnt_6_143)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_7: 0 } do
    _unit2d_vsize_cnt_7_144 = mux((unit2d_en_lane_7 & wr_line_dat_done), (unit2d_vsize_cnt_7 + lit(1, width: 3)).resize(3), unit2d_vsize_cnt_7)
    unit2d_vsize_cnt_7 <= mux(unit2d_set_7_7, lit(0, width: 3), _unit2d_vsize_cnt_7_144)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_0_d: 0 } do
    unit2d_vsize_cnt_0_d <= mux(load_din, unit2d_vsize_0, unit2d_vsize_cnt_0_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_1_d: 0 } do
    unit2d_vsize_cnt_1_d <= mux(load_din, unit2d_vsize_1, unit2d_vsize_cnt_1_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_2_d: 0 } do
    unit2d_vsize_cnt_2_d <= mux(load_din, unit2d_vsize_2, unit2d_vsize_cnt_2_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_3_d: 0 } do
    unit2d_vsize_cnt_3_d <= mux(load_din, unit2d_vsize_3, unit2d_vsize_cnt_3_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_4_d: 0 } do
    unit2d_vsize_cnt_4_d <= mux(load_din, unit2d_vsize_4, unit2d_vsize_cnt_4_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_5_d: 0 } do
    unit2d_vsize_cnt_5_d <= mux(load_din, unit2d_vsize_5, unit2d_vsize_cnt_5_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_6_d: 0 } do
    unit2d_vsize_cnt_6_d <= mux(load_din, unit2d_vsize_6, unit2d_vsize_cnt_6_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_vsize_cnt_7_d: 0 } do
    unit2d_vsize_cnt_7_d <= mux(load_din, unit2d_vsize_7, unit2d_vsize_cnt_7_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_mem_1strd_lane_0: 0 } do
    unit2d_mem_1strd_lane_0 <= mux(unit2d_set_0_0, lit(1, width: 1), mux(wr_line_dat_done, lit(0, width: 1), unit2d_mem_1strd_lane_0))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_mem_1strd_lane_1: 0 } do
    unit2d_mem_1strd_lane_1 <= mux(unit2d_set_1_1, lit(1, width: 1), mux(wr_line_dat_done, lit(0, width: 1), unit2d_mem_1strd_lane_1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_mem_1strd_lane_2: 0 } do
    unit2d_mem_1strd_lane_2 <= mux(unit2d_set_2_2, lit(1, width: 1), mux(wr_line_dat_done, lit(0, width: 1), unit2d_mem_1strd_lane_2))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_mem_1strd_lane_3: 0 } do
    unit2d_mem_1strd_lane_3 <= mux(unit2d_set_3_3, lit(1, width: 1), mux(wr_line_dat_done, lit(0, width: 1), unit2d_mem_1strd_lane_3))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_mem_1strd_lane_4: 0 } do
    unit2d_mem_1strd_lane_4 <= mux(unit2d_set_4_4, lit(1, width: 1), mux(wr_line_dat_done, lit(0, width: 1), unit2d_mem_1strd_lane_4))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_mem_1strd_lane_5: 0 } do
    unit2d_mem_1strd_lane_5 <= mux(unit2d_set_5_5, lit(1, width: 1), mux(wr_line_dat_done, lit(0, width: 1), unit2d_mem_1strd_lane_5))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_mem_1strd_lane_6: 0 } do
    unit2d_mem_1strd_lane_6 <= mux(unit2d_set_6_6, lit(1, width: 1), mux(wr_line_dat_done, lit(0, width: 1), unit2d_mem_1strd_lane_6))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_mem_1strd_lane_7: 0 } do
    unit2d_mem_1strd_lane_7 <= mux(unit2d_set_7_7, lit(1, width: 1), mux(wr_line_dat_done, lit(0, width: 1), unit2d_mem_1strd_lane_7))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_re1_sel: 0, mem_re2_sel: 0, mem_re3_sel: 0, mem_re4_sel: 0 } do
    mem_re1_sel <= (buffer_lines_num == lit(1, width: 4))
    mem_re2_sel <= (buffer_lines_num == lit(2, width: 4))
    mem_re3_sel <= ((buffer_lines_num == lit(3, width: 4)) | (buffer_lines_num == lit(4, width: 4)))
    mem_re4_sel <= buffer_lines_num.uge(lit(5, width: 4))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_sub_lbuf_cnt: 0 } do
    _wr_sub_lbuf_cnt_145 = mux(sub_lbuf_dout_done, (wr_sub_lbuf_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(3), wr_sub_lbuf_cnt)
    wr_sub_lbuf_cnt <= mux(((wr_line_dat_done | last_sub_lbuf_done) | line_end), lit(0, width: 3), _wr_sub_lbuf_cnt_145)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_lbuf_dout_cnt: 0 } do
    _sub_lbuf_dout_cnt_146 = mux((load_din | (cur_datin_disable & one_width_norm_rdy)), (sub_lbuf_dout_cnt + lit(1, width: 9)).resize(9), sub_lbuf_dout_cnt)
    sub_lbuf_dout_cnt <= mux(((sub_lbuf_dout_done | wr_line_dat_done) | line_end), lit(0, width: 9), _sub_lbuf_dout_cnt_146)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_data0_lst: 0, mem_data1_lst: 0, mem_data2_lst: 0, mem_data3_lst: 0, mem_data4_lst: 0, mem_data5_lst: 0, mem_data6_lst: 0, mem_data7_lst: 0 } do
    mem_data0_lst <= mux((flush_read_en_d & wr_data_stage0_prdy), mem_rdata_0[16..0], mem_data0_lst)
    mem_data1_lst <= mux((flush_read_en_d & wr_data_stage0_prdy), mem_rdata_1[16..0], mem_data1_lst)
    mem_data2_lst <= mux((flush_read_en_d & wr_data_stage0_prdy), mem_rdata_2[16..0], mem_data2_lst)
    mem_data3_lst <= mux((flush_read_en_d & wr_data_stage0_prdy), mem_rdata_3[16..0], mem_data3_lst)
    mem_data4_lst <= mux((flush_read_en_d & wr_data_stage0_prdy), mem_rdata_4[16..0], mem_data4_lst)
    mem_data5_lst <= mux((flush_read_en_d & wr_data_stage0_prdy), mem_rdata_5[16..0], mem_data5_lst)
    mem_data6_lst <= mux((flush_read_en_d & wr_data_stage0_prdy), mem_rdata_6[16..0], mem_data6_lst)
    mem_data7_lst <= mux((flush_read_en_d & wr_data_stage0_prdy), mem_rdata_7[16..0], mem_data7_lst)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_data0: 0, mem_data1: 0, mem_data2: 0, mem_data3: 0, mem_data4: 0, mem_data5: 0, mem_data6: 0, mem_data7: 0 } do
    _mem_data0_147 = mux(mem_re_1st_d[0], cat(unit2d_vsize_cnt_0_d, datin_buf), cat(unit2d_vsize_cnt_0_d, mem_rdata_0[13..0]))
    mem_data0 <= mux(load_wr_stage1, _mem_data0_147, mem_data0)
    _mem_data1_148 = mux(mem_re_1st_d[1], cat(unit2d_vsize_cnt_1_d, datin_buf), cat(unit2d_vsize_cnt_1_d, mem_rdata_1[13..0]))
    mem_data1 <= mux(load_wr_stage1, _mem_data1_148, mem_data1)
    _mem_data2_149 = mux(mem_re_1st_d[2], cat(unit2d_vsize_cnt_2_d, datin_buf), cat(unit2d_vsize_cnt_2_d, mem_rdata_2[13..0]))
    mem_data2 <= mux(load_wr_stage1, _mem_data2_149, mem_data2)
    _mem_data3_150 = mux(mem_re_1st_d[3], cat(unit2d_vsize_cnt_3_d, datin_buf), cat(unit2d_vsize_cnt_3_d, mem_rdata_3[13..0]))
    mem_data3 <= mux(load_wr_stage1, _mem_data3_150, mem_data3)
    _mem_data4_151 = mux(mem_re_1st_d[4], cat(unit2d_vsize_cnt_4_d, datin_buf), cat(unit2d_vsize_cnt_4_d, mem_rdata_4[13..0]))
    mem_data4 <= mux(load_wr_stage1, _mem_data4_151, mem_data4)
    _mem_data5_152 = mux(mem_re_1st_d[5], cat(unit2d_vsize_cnt_5_d, datin_buf), cat(unit2d_vsize_cnt_5_d, mem_rdata_5[13..0]))
    mem_data5 <= mux(load_wr_stage1, _mem_data5_152, mem_data5)
    _mem_data6_153 = mux(mem_re_1st_d[6], cat(unit2d_vsize_cnt_6_d, datin_buf), cat(unit2d_vsize_cnt_6_d, mem_rdata_6[13..0]))
    mem_data6 <= mux(load_wr_stage1, _mem_data6_153, mem_data6)
    _mem_data7_154 = mux(mem_re_1st_d[7], cat(unit2d_vsize_cnt_7_d, datin_buf), cat(unit2d_vsize_cnt_7_d, mem_rdata_7[13..0]))
    mem_data7 <= mux(load_wr_stage1, _mem_data7_154, mem_data7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datin_buf_2d: 0 } do
    datin_buf_2d <= case_expr(load_wr_stage1, {
      1 => datin_buf,
      0 => datin_buf_2d
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_line_end_2d: 0 } do
    wr_line_end_2d <= case_expr(load_wr_stage1, {
      1 => wr_line_end_buf,
      0 => wr_line_end_2d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_raddr_2d: 0 } do
    mem_raddr_2d <= mux((load_wr_stage1 == lit(1, width: 1)), mem_raddr_d, mem_raddr_2d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_surface_dat_done_2d: 0 } do
    wr_surface_dat_done_2d <= case_expr(load_wr_stage1, {
      1 => wr_surface_dat_done_buf,
      0 => wr_surface_dat_done_2d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_active_line_d: 0 } do
    last_active_line_d <= case_expr(load_din, {
      1 => active_last_line,
      0 => last_active_line_d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_active_line_2d: 0 } do
    last_active_line_2d <= case_expr(load_wr_stage1, {
      1 => last_active_line_d,
      0 => last_active_line_2d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_re_1st_d: 0 } do
    mem_re_1st_d <= case_expr(load_din, {
      1 => mem_re_1st,
      0 => mem_re_1st_d
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_re_1st_2d: 0 } do
    mem_re_1st_2d <= case_expr(load_wr_stage1, {
      1 => mem_re_1st_d,
      0 => mem_re_1st_2d
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_raddr_d: 0 } do
    mem_raddr_d <= mux(((reduce_or(mem_re) | (flush_read_en & one_width_norm_rdy)) == lit(1, width: 1)), mem_raddr, mem_raddr_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_re_d: 0 } do
    mem_re_d <= case_expr(load_din, {
      1 => mem_re,
      0 => mem_re_d
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_re_2d: 0 } do
    mem_re_2d <= case_expr(load_wr_stage1, {
      1 => mem_re_d,
      0 => mem_re_2d
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_data_stage0_vld: 0 } do
    wr_data_stage0_vld <= mux(pooling1d_vld_rebuild, lit(1, width: 1), mux(wr_data_stage0_prdy, lit(0, width: 1), wr_data_stage0_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_data_stage1_vld: 0 } do
    wr_data_stage1_vld <= mux(wr_data_stage0_vld, lit(1, width: 1), mux(wr_data_stage1_prdy, lit(0, width: 1), wr_data_stage1_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_data_stage2_vld: 0 } do
    wr_data_stage2_vld <= mux(wr_data_stage1_vld, lit(1, width: 1), mux(pout_data_stage0_prdy, lit(0, width: 1), wr_data_stage2_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_mem_wdata_0: 0, int_mem_wdata_1: 0, int_mem_wdata_2: 0, int_mem_wdata_3: 0, int_mem_wdata_4: 0, int_mem_wdata_5: 0, int_mem_wdata_6: 0, int_mem_wdata_7: 0 } do
    int_mem_wdata_0 <= mux(load_wr_stage2, cat(pooling_2d_info_0, pooling_2d_result_0), int_mem_wdata_0)
    int_mem_wdata_1 <= mux(load_wr_stage2, cat(pooling_2d_info_1, pooling_2d_result_1), int_mem_wdata_1)
    int_mem_wdata_2 <= mux(load_wr_stage2, cat(pooling_2d_info_2, pooling_2d_result_2), int_mem_wdata_2)
    int_mem_wdata_3 <= mux(load_wr_stage2, cat(pooling_2d_info_3, pooling_2d_result_3), int_mem_wdata_3)
    int_mem_wdata_4 <= mux(load_wr_stage2, cat(pooling_2d_info_4, pooling_2d_result_4), int_mem_wdata_4)
    int_mem_wdata_5 <= mux(load_wr_stage2, cat(pooling_2d_info_5, pooling_2d_result_5), int_mem_wdata_5)
    int_mem_wdata_6 <= mux(load_wr_stage2, cat(pooling_2d_info_6, pooling_2d_result_6), int_mem_wdata_6)
    int_mem_wdata_7 <= mux(load_wr_stage2, cat(pooling_2d_info_7, pooling_2d_result_7), int_mem_wdata_7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_mem_we: 0 } do
    int_mem_we <= case_expr(load_wr_stage2, {
      1 => mem_re_2d,
      0 => int_mem_we
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_mem_waddr: 0 } do
    int_mem_waddr <= mux((load_wr_stage2 == lit(1, width: 1)), mem_raddr_2d, int_mem_waddr)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_cnt_pooling_last: 0, mem_re2_sel_last: 0, mem_re3_sel_last: 0, mem_re4_sel_last: 0 } do
    _unit2d_cnt_pooling_last_155 = mux((unit2d_cnt_pooling == unit2d_cnt_pooling_max), lit(0, width: 3), (unit2d_cnt_pooling + lit(1, width: 3)).resize(3))
    _unit2d_cnt_pooling_last_156 = mux(unit2d_cnt_pooling_last_end, lit(0, width: 3), (unit2d_cnt_pooling_last + lit(1, width: 3)).resize(3))
    _unit2d_cnt_pooling_last_157 = mux((((line_end & cur_datin_disable) | (wr_line_dat_done & last_out_en)) & one_width_norm_rdy), _unit2d_cnt_pooling_last_156, unit2d_cnt_pooling_last)
    unit2d_cnt_pooling_last <= mux(wr_surface_dat_done, _unit2d_cnt_pooling_last_155, _unit2d_cnt_pooling_last_157)
    mem_re2_sel_last <= mux(wr_surface_dat_done, mem_re2_sel, mem_re2_sel_last)
    mem_re3_sel_last <= mux(wr_surface_dat_done, mem_re3_sel, mem_re3_sel_last)
    mem_re4_sel_last <= mux(wr_surface_dat_done, mem_re4_sel, mem_re4_sel_last)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { flush_read_en_d: 0 } do
    flush_read_en_d <= case_expr(((load_din & reduce_or(mem_re_last)) | (cur_datin_disable & one_width_norm_rdy)), {
      1 => flush_read_en,
      0 => flush_read_en_d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_re_last_d: 0 } do
    mem_re_last_d <= case_expr((load_din | (cur_datin_disable & one_width_norm_rdy)), {
      1 => mem_re_last,
      0 => mem_re_last_d
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_cnt_pooling_last_d: 0 } do
    unit2d_cnt_pooling_last_d <= case_expr(((load_din & reduce_or(mem_re_last)) | (cur_datin_disable & one_width_norm_rdy)), {
      1 => unit2d_cnt_pooling_last,
      0 => unit2d_cnt_pooling_last_d
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_datin_disable_d: 0 } do
    cur_datin_disable_d <= case_expr(load_din_all, {
      1 => cur_datin_disable,
      0 => cur_datin_disable_d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { one_width_disable_d: 0 } do
    one_width_disable_d <= case_expr(load_din_all, {
      1 => one_width_disable,
      0 => one_width_disable_d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mem_re_last_2d: 0 } do
    mem_re_last_2d <= case_expr((load_wr_stage1 | (cur_datin_disable_d & wr_data_stage0_prdy)), {
      1 => mem_re_last_d,
      0 => mem_re_last_2d
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { unit2d_cnt_pooling_last_2d: 0 } do
    unit2d_cnt_pooling_last_2d <= case_expr(((load_wr_stage1 & reduce_or(mem_re_last_d)) | (cur_datin_disable_d & wr_data_stage0_prdy)), {
      1 => unit2d_cnt_pooling_last_d,
      0 => unit2d_cnt_pooling_last_2d
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_datin_disable_2d: 0 } do
    cur_datin_disable_2d <= case_expr(load_wr_stage1_all, {
      1 => cur_datin_disable_d,
      0 => cur_datin_disable_2d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { one_width_disable_2d: 0 } do
    one_width_disable_2d <= case_expr(load_wr_stage1_all, {
      1 => one_width_disable_d,
      0 => one_width_disable_2d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_datin_disable_3d: 0 } do
    cur_datin_disable_3d <= case_expr(load_wr_stage2_all, {
      1 => cur_datin_disable_2d,
      0 => cur_datin_disable_3d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { one_width_disable_3d: 0 } do
    one_width_disable_3d <= case_expr(load_wr_stage2_all, {
      1 => one_width_disable_2d,
      0 => one_width_disable_3d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_line_out_cnt: 0 } do
    rd_line_out_cnt <= mux((rd_line_out_done | rd_sub_lbuf_end), lit(0, width: 9), mux(rd_line_out, (rd_line_out_cnt + lit(1, width: 9)).resize(9), rd_line_out_cnt))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_sub_lbuf_cnt: 0 } do
    _rd_sub_lbuf_cnt_158 = mux(rd_sub_lbuf_end, (rd_sub_lbuf_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(3), rd_sub_lbuf_cnt)
    rd_sub_lbuf_cnt <= mux(rd_comb_lbuf_end, lit(0, width: 3), _rd_sub_lbuf_cnt_158)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_comb_lbuf_cnt: 0 } do
    _rd_comb_lbuf_cnt_159 = mux((rd_comb_lbuf_end & last_active_line_2d), (rd_comb_lbuf_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(3), rd_comb_lbuf_cnt)
    rd_comb_lbuf_cnt <= mux((rd_lbuf_end | (wr_surface_dat_done_2d & load_wr_stage2)), lit(0, width: 3), _rd_comb_lbuf_cnt_159)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_pout_data_en_d: 0 } do
    rd_pout_data_en_d <= mux((load_wr_stage2_all == lit(1, width: 1)), rd_pout_data_en, rd_pout_data_en_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pout_data_stage1_vld: 0 } do
    pout_data_stage1_vld <= mux(wr_data_stage2_vld, lit(1, width: 1), mux(pout_data_stage1_prdy, lit(0, width: 1), pout_data_stage1_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_pout_data_en_2d: 0 } do
    rd_pout_data_en_2d <= case_expr(load_wr_stage3_all, {
      1 => rd_pout_data_en_d,
      0 => rd_pout_data_en_2d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pout_data_stage2_vld: 0 } do
    pout_data_stage2_vld <= mux(pout_data_stage1_vld, lit(1, width: 1), mux(pout_data_stage2_prdy, lit(0, width: 1), pout_data_stage2_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_pout_data_en_3d: 0 } do
    rd_pout_data_en_3d <= case_expr(rd_pout_data_stage1_all, {
      1 => rd_pout_data_en_2d,
      0 => rd_pout_data_en_3d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_pout_data_en_4d: 0 } do
    rd_pout_data_en_4d <= case_expr(rd_pout_data_stage2_all, {
      1 => rd_pout_data_en_3d,
      0 => rd_pout_data_en_4d
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pout_data_stage3_vld: 0 } do
    pout_data_stage3_vld <= mux(pout_data_stage2_vld, lit(1, width: 1), mux(pout_data_stage3_prdy, lit(0, width: 1), pout_data_stage3_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pout_mem_data_0: 0, pout_mem_size_v: 0 } do
    pout_mem_data_0 <= mux(rd_pout_data_en, pout_mem_data[13..0], pout_mem_data_0)
    pout_mem_size_v <= mux(rd_pout_data_en, pout_mem_data[16..14], pout_mem_size_v)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pout_data_0_0: 0 } do
    pout_data_0_0 <= mux(average_pooling_en, mux(rd_pout_data_stage0, data_8bit_0, pout_data_0_0), mux(rd_pout_data_stage0, cat(pout_mem_data_0[13], pout_mem_data_0), pout_data_0_0))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_recip_width_use: 0 } do
    reg2dp_recip_width_use <= reg2dp_recip_width_cfg
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_recip_height_use: 0 } do
    reg2dp_recip_height_use <= reg2dp_recip_height_cfg
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pout_data_stage0_0: 0 } do
    pout_data_stage0_0 <= mux(average_pooling_en, mux(rd_pout_data_stage1, data_hmult_stage0_in0, pout_data_stage0_0), mux(rd_pout_data_stage1, pout_data_0_0[10..0], pout_data_stage0_0))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pout_data_stage1_0: 0 } do
    pout_data_stage1_0 <= mux(average_pooling_en, mux(rd_pout_data_stage2, data_mult_stage1_in0, pout_data_stage1_0), mux(rd_pout_data_stage2, pout_data_stage0_0[7..0], pout_data_stage1_0))
  end

  behavior do
    self.BANK_DEPTH <= lit(127, width: 9)
    pooling1d_prdy <= pooling1d_prdy_use
    pooling1d_pvld_use <= pooling1d_pvld
    pooling1d_pd_use <= pooling1d_pd
    pooling1d_prdy_use <= (one_width_norm_rdy & (~cur_datin_disable))
    one_width_norm_rdy <= (pooling1d_norm_rdy & (~one_width_disable))
    load_din <= (pooling1d_prdy_use & pooling1d_pvld_use)
    stripe_receive_done <= (load_din & data_c_end)
    average_pooling_en <= (pooling_type_cfg == lit(0, width: 2))
    data_c_end <= (c_cnt == lit(7, width: 5))
    wr_line_dat_done <= ((wr_line_dat_cnt == pout_width_cur) & stripe_receive_done)
    last_line_in <= (wr_surface_dat_cnt == reg2dp_cube_in_height)
    wr_surface_dat_done <= (wr_line_dat_done & last_line_in)
    surface_num <= pooling_channel_cfg[12..3]
    wr_subcube_dat_done <= ((surface_num == surface_cnt_rd) & wr_surface_dat_done)
    wr_total_cube_done <= ((wr_splitc_cnt == pooling_splitw_num_cfg) & wr_subcube_dat_done)
    splitw_enable <= (pooling_splitw_num_cfg != lit(0, width: 8))
    last_splitw <= ((wr_splitc_cnt == pooling_splitw_num_cfg) & splitw_enable)
    first_splitw <= ((wr_splitc_cnt == lit(0, width: 8)) & splitw_enable)
    _pout_width_cur_160 = mux(first_splitw, cat(lit(0, width: 3), pooling_out_fwidth_cfg), cat(lit(0, width: 3), pooling_out_mwidth_cfg))
    pout_width_cur <= mux((~splitw_enable), reg2dp_cube_out_width, mux(last_splitw, cat(lit(0, width: 3), pooling_out_lwidth_cfg), _pout_width_cur_160))
    buffer_lines_0 <= pooling_size_v
    buffer_lines_1 <= (cat(lit(0, width: 1), pooling_size_v[3..1]) + pooling_size_v[0].resize(4)).resize(4)
    buffer_lines_2 <= mux(lit(5, width: 3).uge(pooling_size_v_cfg), lit(2, width: 4), lit(3, width: 4))
    buffer_lines_3 <= lit(2, width: 4)
    pooling_stride_big <= pooling_stride_v_cfg.uge(cat(lit(0, width: 1), pooling_size_v_cfg))
    _bank_merge_num_161 = mux(((buffer_lines_num == lit(4, width: 4)) | (buffer_lines_num == lit(3, width: 4))), lit(2, width: 4), lit(1, width: 4))
    bank_merge_num <= case_expr(buffer_lines_num, {
      1 => lit(8, width: 4),
      2 => lit(4, width: 4)
    }, default: _bank_merge_num_161, width: 4)
    padding_stride1_num <= padding_v_cfg
    padding_stride2_num <= cat(lit(0, width: 1), padding_v_cfg[2..1])
    padding_stride3_num <= mux(padding_v_cfg.uge(lit(6, width: 3)), lit(2, width: 3), mux(padding_v_cfg.uge(lit(3, width: 3)), lit(1, width: 3), lit(0, width: 3)))
    padding_stride4_num <= mux((cat(lit(0, width: 1), padding_v_cfg) > pooling_stride_v_cfg), lit(1, width: 3), lit(0, width: 3))
    pooling_stride_v <= (pooling_stride_v_cfg.resize(32) + lit(1, width: 32)).resize(32).resize(5)
    padding_stride_num <= case_expr(pooling_stride_v_cfg, {
      0 => padding_stride1_num,
      1 => padding_stride2_num,
      2 => padding_stride3_num
    }, default: padding_stride4_num, width: 3)
    _strip_ycnt_offset_162 = (cat(lit(0, width: 5), padding_v_cfg).resize(9) - (padding_stride_num.resize(9) * pooling_stride_v.resize(9)).resize(9))
    strip_ycnt_offset <= _strip_ycnt_offset_162[2..0]
    mon_strip_ycnt_offset <= _strip_ycnt_offset_162[8..3]
    middle_surface_trig <= (wr_surface_dat_done & (~wr_total_cube_done))
    stride_end <= (wr_line_dat_done & (strip_ycnt_stride == pooling_stride_v_cfg))
    init_cnt <= (middle_surface_trig | pdp_op_start)
    _strip_ycnt_stride_f_163 = mux(wr_line_dat_done, (strip_ycnt_stride.resize(32) + lit(1, width: 32)).resize(32).resize(4), strip_ycnt_stride)
    strip_ycnt_stride_f <= mux(init_cnt, cat(lit(0, width: 1), strip_ycnt_offset), mux(stride_end, lit(0, width: 4), _strip_ycnt_stride_f_163))
    pooling_size_minus_sride <= (cat(lit(0, width: 1), pooling_size_v_cfg).resize(5) - pooling_stride_v_cfg.resize(5))[2..0]
    mon_pooling_size_minus_sride <= (cat(lit(0, width: 1), pooling_size_v_cfg).resize(5) - pooling_stride_v_cfg.resize(5))[4..3]
    pooling_size_v <= (pooling_size_v_cfg.resize(32) + lit(1, width: 32)).resize(32).resize(4)
    pooling_size <= pooling_size_v
    stride <= pooling_stride_v
    pad_l <= padding_v_cfg
    pad_r <= reg2dp_pad_bottom_cfg
    _flush_num_cal_164 = mux((cat(lit(0, width: 5), pad_r) < stride_6x), lit(5, width: 3), mux((cat(lit(0, width: 5), pad_r) < stride_7x), lit(6, width: 3), lit(7, width: 3)))
    _flush_num_cal_165 = mux((cat(lit(0, width: 4), pad_r) < stride_4x), lit(3, width: 3), mux((cat(lit(0, width: 5), pad_r) < stride_5x), lit(4, width: 3), _flush_num_cal_164))
    _flush_num_cal_166 = mux((cat(lit(0, width: 3), pad_r) < stride_2x), lit(1, width: 3), mux((cat(lit(0, width: 4), pad_r) < stride_3x), lit(2, width: 3), _flush_num_cal_165))
    flush_num_cal <= mux((cat(lit(0, width: 2), pad_r) < stride_1x), lit(0, width: 3), _flush_num_cal_166)
    _small_active_167 = ((reg2dp_cube_in_height[2..0].resize(4) + reg2dp_pad_top.resize(4)).resize(4) < cat(lit(0, width: 1), reg2dp_kernel_height))
    small_active <= ((~reduce_or(reg2dp_cube_in_height[12..3])) & _small_active_167)
    h_pt <= (reg2dp_cube_in_height[2..0].resize(4) + reg2dp_pad_top.resize(4)).resize(4)
    h_pt_pb <= (h_pt.resize(5) + cat(lit(0, width: 1), pad_r).resize(5)).resize(5)
    pad_r_remain <= mux(small_active, (h_pt_pb.resize(6) - cat(lit(0, width: 2), reg2dp_kernel_height).resize(6)), lit(0, width: 6))
    _samllh_flush_num_168 = mux((pad_r_remain == stride_2x), lit(2, width: 3), mux((pad_r_remain == cat(lit(0, width: 1), stride_1x)), lit(1, width: 3), lit(0, width: 3)))
    _samllh_flush_num_169 = mux((cat(lit(0, width: 1), pad_r_remain) == stride_3x), lit(3, width: 3), _samllh_flush_num_168)
    _samllh_flush_num_170 = mux((cat(lit(0, width: 1), pad_r_remain) == stride_4x), lit(4, width: 3), _samllh_flush_num_169)
    _samllh_flush_num_171 = mux((cat(lit(0, width: 2), pad_r_remain) == stride_5x), lit(5, width: 3), _samllh_flush_num_170)
    samllH_flush_num <= mux((cat(lit(0, width: 2), pad_r_remain) == stride_6x), lit(6, width: 3), _samllh_flush_num_171)
    flush_num <= mux((flush_num_cal == lit(0, width: 3)), lit(0, width: 3), mux(small_active, samllH_flush_num, flush_num_cal))
    need_flush <= (flush_num != lit(0, width: 3))
    stride_1x <= stride
    stride_2x <= cat(stride, lit(0, width: 1))
    stride_3x <= (stride_2x.resize(7) + cat(lit(0, width: 1), stride).resize(7)).resize(7)
    stride_4x <= cat(stride, lit(0, width: 2))
    stride_5x <= (stride_4x.resize(8) + cat(lit(0, width: 2), stride).resize(8)).resize(8)
    stride_6x <= (stride_3x.resize(8) + stride_3x.resize(8)).resize(8)
    stride_7x <= (stride_4x.resize(8) + stride_3x.resize(8)).resize(8)
    cube_in_height_cfg <= (reg2dp_cube_in_height[2..0].resize(4) + lit(1, width: 4)).resize(4)
    _first_out_num_172 = mux(small_active, cat(lit(0, width: 1), cube_in_height_cfg), (pooling_size.resize(5) - pad_l.resize(5)))
    first_out_num <= _first_out_num_172[3..0]
    mon_first_out_num <= _first_out_num_172[4]
    flush_in_next_surf <= (flush_num.resize(4) - bubble_num.resize(4))[2..0]
    mon_flush_in_next_surf <= (flush_num.resize(4) - bubble_num.resize(4))[3]
    _next2_1_173 = case_expr(bubble_num, {
      0 => pnum_flush1,
      1 => pnum_flush2,
      2 => pnum_flush3,
      3 => pnum_flush4,
      4 => pnum_flush5
    }, default: pnum_flush6, width: 3)
    next2_1 <= mux((flush_in_next_surf.resize(4) == lit(2, width: 4)), _next2_1_173, lit(0, width: 3))
    _next2_0_174 = case_expr(bubble_num, {
      0 => pnum_flush0,
      1 => pnum_flush1,
      2 => pnum_flush2,
      3 => pnum_flush3,
      4 => pnum_flush4
    }, default: pnum_flush5, width: 3)
    next2_0 <= mux((flush_in_next_surf.resize(4) == lit(2, width: 4)), _next2_0_174, lit(0, width: 3))
    _next3_2_175 = case_expr(bubble_num, {
      0 => pnum_flush2,
      1 => pnum_flush3,
      2 => pnum_flush4,
      3 => pnum_flush5
    }, default: pnum_flush6, width: 3)
    next3_2 <= mux((flush_in_next_surf.resize(4) == lit(3, width: 4)), _next3_2_175, lit(0, width: 3))
    _next3_1_176 = case_expr(bubble_num, {
      0 => pnum_flush1,
      1 => pnum_flush2,
      2 => pnum_flush3,
      3 => pnum_flush4
    }, default: pnum_flush5, width: 3)
    next3_1 <= mux((flush_in_next_surf.resize(4) == lit(3, width: 4)), _next3_1_176, lit(0, width: 3))
    _next3_0_177 = case_expr(bubble_num, {
      0 => pnum_flush0,
      1 => pnum_flush1,
      2 => pnum_flush2,
      3 => pnum_flush3
    }, default: pnum_flush4, width: 3)
    next3_0 <= mux((flush_in_next_surf.resize(4) == lit(3, width: 4)), _next3_0_177, lit(0, width: 3))
    _next4_3_178 = case_expr(bubble_num, {
      0 => pnum_flush3,
      1 => pnum_flush4,
      2 => pnum_flush5
    }, default: pnum_flush6, width: 3)
    next4_3 <= mux((flush_in_next_surf.resize(4) == lit(4, width: 4)), _next4_3_178, lit(0, width: 3))
    _next4_2_179 = case_expr(bubble_num, {
      0 => pnum_flush2,
      1 => pnum_flush3,
      2 => pnum_flush4
    }, default: pnum_flush5, width: 3)
    next4_2 <= mux((flush_in_next_surf.resize(4) == lit(4, width: 4)), _next4_2_179, lit(0, width: 3))
    _next4_1_180 = case_expr(bubble_num, {
      0 => pnum_flush1,
      1 => pnum_flush2,
      2 => pnum_flush3
    }, default: pnum_flush4, width: 3)
    next4_1 <= mux((flush_in_next_surf.resize(4) == lit(4, width: 4)), _next4_1_180, lit(0, width: 3))
    _next4_0_181 = case_expr(bubble_num, {
      0 => pnum_flush0,
      1 => pnum_flush1,
      2 => pnum_flush2
    }, default: pnum_flush3, width: 3)
    next4_0 <= mux((flush_in_next_surf.resize(4) == lit(4, width: 4)), _next4_0_181, lit(0, width: 3))
    _next5_4_182 = case_expr(bubble_num, {
      0 => pnum_flush4,
      1 => pnum_flush5
    }, default: pnum_flush6, width: 3)
    next5_4 <= mux((flush_in_next_surf.resize(4) == lit(5, width: 4)), _next5_4_182, lit(0, width: 3))
    _next5_3_183 = case_expr(bubble_num, {
      0 => pnum_flush3,
      1 => pnum_flush4
    }, default: pnum_flush5, width: 3)
    next5_3 <= mux((flush_in_next_surf.resize(4) == lit(5, width: 4)), _next5_3_183, lit(0, width: 3))
    _next5_2_184 = case_expr(bubble_num, {
      0 => pnum_flush2,
      1 => pnum_flush3
    }, default: pnum_flush4, width: 3)
    next5_2 <= mux((flush_in_next_surf.resize(4) == lit(5, width: 4)), _next5_2_184, lit(0, width: 3))
    _next5_1_185 = case_expr(bubble_num, {
      0 => pnum_flush1,
      1 => pnum_flush2
    }, default: pnum_flush3, width: 3)
    next5_1 <= mux((flush_in_next_surf.resize(4) == lit(5, width: 4)), _next5_1_185, lit(0, width: 3))
    _next5_0_186 = case_expr(bubble_num, {
      0 => pnum_flush0,
      1 => pnum_flush1
    }, default: pnum_flush2, width: 3)
    next5_0 <= mux((flush_in_next_surf.resize(4) == lit(5, width: 4)), _next5_0_186, lit(0, width: 3))
    next6_5 <= mux((flush_in_next_surf.resize(4) == lit(6, width: 4)), mux((bubble_num == lit(0, width: 3)), pnum_flush5, pnum_flush6), lit(0, width: 3))
    next6_4 <= mux((flush_in_next_surf.resize(4) == lit(6, width: 4)), mux((bubble_num == lit(0, width: 3)), pnum_flush4, pnum_flush5), lit(0, width: 3))
    next6_3 <= mux((flush_in_next_surf.resize(4) == lit(6, width: 4)), mux((bubble_num == lit(0, width: 3)), pnum_flush3, pnum_flush4), lit(0, width: 3))
    next6_2 <= mux((flush_in_next_surf.resize(4) == lit(6, width: 4)), mux((bubble_num == lit(0, width: 3)), pnum_flush2, pnum_flush3), lit(0, width: 3))
    next6_1 <= mux((flush_in_next_surf.resize(4) == lit(6, width: 4)), mux((bubble_num == lit(0, width: 3)), pnum_flush1, pnum_flush2), lit(0, width: 3))
    next6_0 <= mux((flush_in_next_surf.resize(4) == lit(6, width: 4)), mux((bubble_num == lit(0, width: 3)), pnum_flush0, pnum_flush1), lit(0, width: 3))
    next7_6 <= mux((flush_in_next_surf.resize(4) == lit(7, width: 4)), pnum_flush6, lit(0, width: 3))
    next7_5 <= mux((flush_in_next_surf.resize(4) == lit(7, width: 4)), pnum_flush5, lit(0, width: 3))
    next7_4 <= mux((flush_in_next_surf.resize(4) == lit(7, width: 4)), pnum_flush4, lit(0, width: 3))
    next7_3 <= mux((flush_in_next_surf.resize(4) == lit(7, width: 4)), pnum_flush3, lit(0, width: 3))
    next7_2 <= mux((flush_in_next_surf.resize(4) == lit(7, width: 4)), pnum_flush2, lit(0, width: 3))
    next7_1 <= mux((flush_in_next_surf.resize(4) == lit(7, width: 4)), pnum_flush1, lit(0, width: 3))
    next7_0 <= mux((flush_in_next_surf.resize(4) == lit(7, width: 4)), pnum_flush0, lit(0, width: 3))
    unit2d_cnt_pooling_a1 <= (unit2d_cnt_pooling.resize(4) + lit(1, width: 4)).resize(4)
    unit2d_cnt_pooling_a2 <= (unit2d_cnt_pooling.resize(4) + lit(2, width: 4)).resize(4)
    unit2d_cnt_pooling_a3 <= (unit2d_cnt_pooling.resize(4) + lit(3, width: 4)).resize(4)
    unit2d_cnt_pooling_a4 <= (unit2d_cnt_pooling.resize(4) + lit(4, width: 4)).resize(4)
    unit2d_cnt_pooling_a5 <= (unit2d_cnt_pooling.resize(4) + lit(5, width: 4)).resize(4)
    unit2d_cnt_pooling_a6 <= (unit2d_cnt_pooling.resize(4) + lit(6, width: 4)).resize(4)
    unit2d_cnt_pooling_a7 <= (unit2d_cnt_pooling.resize(4) + lit(7, width: 4)).resize(4)
    up_pnum0 <= lit(0, width: 3)
    last_c <= ((channel_cnt.resize(32) == lit(7, width: 32)) & one_width_norm_rdy)
    line_end <= ((line_cnt == pout_width_cur_latch) & last_c)
    bubble_en_end <= ((bubble_cnt == bubble_num_dec) & line_end)
    bubble_num_dec <= (bubble_num_use - lit(1, width: 3))
    first_out_num_dec2 <= ((flush_num - bubble_num_use) - lit(1, width: 3))
    flush_num_dec1 <= (flush_num.resize(4) - lit(1, width: 4))[2..0]
    mon_flush_num_dec1 <= (flush_num.resize(4) - lit(1, width: 4))[3]
    _last_out_done_187 = (((last_out_cnt == first_out_num_dec2) & need_bubble) | ((~need_bubble) & (last_out_cnt == flush_num_dec1)))
    last_out_done <= ((_last_out_done_187 & wr_line_dat_done) & last_out_en)
    _is_one_width_in_188 = mux((pooling_splitw_num_cfg > lit(1, width: 8)), (reg2dp_partial_width_out_mid == lit(0, width: 10)), lit(0, width: 1))
    _is_one_width_in_189 = mux(first_splitw, (reg2dp_partial_width_out_first == lit(0, width: 10)), mux(last_splitw, (reg2dp_partial_width_out_last == lit(0, width: 10)), _is_one_width_in_188))
    is_one_width_in <= mux((~splitw_enable), (reg2dp_cube_out_width == lit(0, width: 13)), _is_one_width_in_189)
    one_width_bubble_end <= ((one_width_bubble_cnt.resize(32) == lit(2, width: 32)) & pooling1d_norm_rdy)
    pooling_2d_rdy <= (wr_line_dat_done & (strip_ycnt_psize == pooling_size_v_cfg))
    stride_trig_end <= (unit2d_cnt_pooling_max == unit2d_cnt_stride)
    unit2d_cnt_pooling_end <= (unit2d_cnt_pooling == unit2d_cnt_pooling_max)
    unit2d_cnt_pooling_max <= (buffer_lines_num.resize(5) - lit(1, width: 5))[2..0]
    mon_unit2d_cnt_pooling_max <= (buffer_lines_num.resize(5) - lit(1, width: 5))[4..3]
    rest_height <= (reg2dp_cube_in_height.resize(14) - wr_surface_dat_cnt.resize(14))[12..0]
    mon_rest_height <= (reg2dp_cube_in_height.resize(14) - wr_surface_dat_cnt.resize(14))[13]
    rest_height_use <= (rest_height.resize(14) + cat(lit(0, width: 10), reg2dp_pad_bottom_cfg).resize(14)).resize(14)
    last_pooling_flag <= rest_height_use.ule(cat(lit(0, width: 11), pooling_size_v_cfg))
    unit2d_vsize1_0 <= mux(mem_re1_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize1_1 <= mux(mem_re1_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize1_2 <= mux(mem_re1_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize1_3 <= mux(mem_re1_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize1_4 <= mux(mem_re1_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize1_5 <= mux(mem_re1_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize1_6 <= mux(mem_re1_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize1_7 <= mux(mem_re1_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize2_0 <= mux(mem_re2_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize2_1 <= mux(mem_re2_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize2_2 <= mux(mem_re2_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize2_3 <= mux(mem_re2_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize2_4 <= mux(mem_re2_sel, unit2d_vsize_cnt_1, lit(0, width: 3))
    unit2d_vsize2_5 <= mux(mem_re2_sel, unit2d_vsize_cnt_1, lit(0, width: 3))
    unit2d_vsize2_6 <= mux(mem_re2_sel, unit2d_vsize_cnt_1, lit(0, width: 3))
    unit2d_vsize2_7 <= mux(mem_re2_sel, unit2d_vsize_cnt_1, lit(0, width: 3))
    unit2d_vsize3_0 <= mux(mem_re3_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize3_1 <= mux(mem_re3_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize3_2 <= mux(mem_re3_sel, unit2d_vsize_cnt_1, lit(0, width: 3))
    unit2d_vsize3_3 <= mux(mem_re3_sel, unit2d_vsize_cnt_1, lit(0, width: 3))
    unit2d_vsize3_4 <= mux(mem_re3_sel, unit2d_vsize_cnt_2, lit(0, width: 3))
    unit2d_vsize3_5 <= mux(mem_re3_sel, unit2d_vsize_cnt_2, lit(0, width: 3))
    unit2d_vsize3_6 <= mux(mem_re3_sel, unit2d_vsize_cnt_3, lit(0, width: 3))
    unit2d_vsize3_7 <= mux(mem_re3_sel, unit2d_vsize_cnt_3, lit(0, width: 3))
    unit2d_vsize4_0 <= mux(mem_re4_sel, unit2d_vsize_cnt_0, lit(0, width: 3))
    unit2d_vsize4_1 <= mux(mem_re4_sel, unit2d_vsize_cnt_1, lit(0, width: 3))
    unit2d_vsize4_2 <= mux(mem_re4_sel, unit2d_vsize_cnt_2, lit(0, width: 3))
    unit2d_vsize4_3 <= mux(mem_re4_sel, unit2d_vsize_cnt_3, lit(0, width: 3))
    unit2d_vsize4_4 <= mux(mem_re4_sel, unit2d_vsize_cnt_4, lit(0, width: 3))
    unit2d_vsize4_5 <= mux(mem_re4_sel, unit2d_vsize_cnt_5, lit(0, width: 3))
    unit2d_vsize4_6 <= mux(mem_re4_sel, unit2d_vsize_cnt_6, lit(0, width: 3))
    unit2d_vsize4_7 <= mux(mem_re4_sel, unit2d_vsize_cnt_7, lit(0, width: 3))
    unit2d_vsize_0 <= (((unit2d_vsize1_0 | unit2d_vsize2_0) | unit2d_vsize3_0) | unit2d_vsize4_0)
    unit2d_vsize_1 <= (((unit2d_vsize1_1 | unit2d_vsize2_1) | unit2d_vsize3_1) | unit2d_vsize4_1)
    unit2d_vsize_2 <= (((unit2d_vsize1_2 | unit2d_vsize2_2) | unit2d_vsize3_2) | unit2d_vsize4_2)
    unit2d_vsize_3 <= (((unit2d_vsize1_3 | unit2d_vsize2_3) | unit2d_vsize3_3) | unit2d_vsize4_3)
    unit2d_vsize_4 <= (((unit2d_vsize1_4 | unit2d_vsize2_4) | unit2d_vsize3_4) | unit2d_vsize4_4)
    unit2d_vsize_5 <= (((unit2d_vsize1_5 | unit2d_vsize2_5) | unit2d_vsize3_5) | unit2d_vsize4_5)
    unit2d_vsize_6 <= (((unit2d_vsize1_6 | unit2d_vsize2_6) | unit2d_vsize3_6) | unit2d_vsize4_6)
    unit2d_vsize_7 <= (((unit2d_vsize1_7 | unit2d_vsize2_7) | unit2d_vsize3_7) | unit2d_vsize4_7)
    active_last_line <= ((strip_ycnt_psize == pooling_size_v_cfg) | last_line_in)
    mem_re <= (((mem_re1 | mem_re2) | mem_re3) | mem_re4)
    mem_re_1st <= (((mem_re1_1st | mem_re2_1st) | mem_re3_1st) | mem_re4_1st)
    mem_raddr <= sub_lbuf_dout_cnt
    _last_sub_lbuf_done_190 = ((bank_merge_num.resize(32) - lit(1, width: 32)) == cat(lit(0, width: 2), wr_sub_lbuf_cnt).resize(32))
    last_sub_lbuf_done <= (_last_sub_lbuf_done_190 & sub_lbuf_dout_done)
    sub_lbuf_dout_done <= ((sub_lbuf_dout_cnt == self.BANK_DEPTH) & (load_din | (cur_datin_disable & one_width_norm_rdy)))
    pooling1d_norm_rdy <= ((~wr_data_stage0_vld) | wr_data_stage0_prdy)
    pooling1d_vld_rebuild <= mux((one_width_disable | cur_datin_disable), lit(1, width: 1), pooling1d_pvld_use)
    load_din_all <= (pooling1d_norm_rdy & pooling1d_vld_rebuild)
    wr_data_stage0_prdy <= ((~wr_data_stage1_vld) | wr_data_stage1_prdy)
    load_wr_stage1_all <= (wr_data_stage0_vld & wr_data_stage0_prdy)
    load_wr_stage1 <= (((wr_data_stage0_vld & wr_data_stage0_prdy) & (~cur_datin_disable_d)) & (~one_width_disable_d))
    load_wr_stage2_all <= (wr_data_stage1_vld & wr_data_stage1_prdy)
    load_wr_stage2 <= (((wr_data_stage1_vld & wr_data_stage1_prdy) & (~cur_datin_disable_2d)) & (~one_width_disable_2d))
    load_wr_stage3_all <= (wr_data_stage2_vld & pout_data_stage0_prdy)
    load_wr_stage3 <= (((wr_data_stage2_vld & pout_data_stage0_prdy) & (~cur_datin_disable_3d)) & (~one_width_disable_3d))
    pooling_datin <= datin_buf_2d
    mem_data_valid <= mux(load_wr_stage2, mem_re_2d, lit(0, width: 8))
    _pooling_2d_result_0_191 = mux((mem_data0[13..0].sgt(pooling_datin) & mem_data_valid[0]), pooling_datin, mem_data0[13..0]).resize(32)
    _pooling_2d_result_0_192 = mux((pooling_datin.sgt(mem_data0[13..0]) & mem_data_valid[0]), pooling_datin, mem_data0[13..0]).resize(32)
    _pooling_2d_result_0_193 = case_expr(pooling_type_cfg, {
      0 => (mem_data0[13..0] + pooling_datin).resize(14).resize(32),
      2 => _pooling_2d_result_0_191,
      1 => _pooling_2d_result_0_192
    }, default: lit(0, width: 32), width: 32)
    pooling_2d_result_0 <= mux(mem_re_1st_2d[0], pooling_datin, _pooling_2d_result_0_193.resize(14))
    _pooling_2d_result_1_194 = mux((mem_data1[13..0].sgt(pooling_datin) & mem_data_valid[1]), pooling_datin, mem_data1[13..0]).resize(32)
    _pooling_2d_result_1_195 = mux((pooling_datin.sgt(mem_data1[13..0]) & mem_data_valid[1]), pooling_datin, mem_data1[13..0]).resize(32)
    _pooling_2d_result_1_196 = case_expr(pooling_type_cfg, {
      0 => (mem_data1[13..0] + pooling_datin).resize(14).resize(32),
      2 => _pooling_2d_result_1_194,
      1 => _pooling_2d_result_1_195
    }, default: lit(0, width: 32), width: 32)
    pooling_2d_result_1 <= mux(mem_re_1st_2d[1], pooling_datin, _pooling_2d_result_1_196.resize(14))
    _pooling_2d_result_2_197 = mux((mem_data2[13..0].sgt(pooling_datin) & mem_data_valid[2]), pooling_datin, mem_data2[13..0]).resize(32)
    _pooling_2d_result_2_198 = mux((pooling_datin.sgt(mem_data2[13..0]) & mem_data_valid[2]), pooling_datin, mem_data2[13..0]).resize(32)
    _pooling_2d_result_2_199 = case_expr(pooling_type_cfg, {
      0 => (mem_data2[13..0] + pooling_datin).resize(14).resize(32),
      2 => _pooling_2d_result_2_197,
      1 => _pooling_2d_result_2_198
    }, default: lit(0, width: 32), width: 32)
    pooling_2d_result_2 <= mux(mem_re_1st_2d[2], pooling_datin, _pooling_2d_result_2_199.resize(14))
    _pooling_2d_result_3_200 = mux((mem_data3[13..0].sgt(pooling_datin) & mem_data_valid[3]), pooling_datin, mem_data3[13..0]).resize(32)
    _pooling_2d_result_3_201 = mux((pooling_datin.sgt(mem_data3[13..0]) & mem_data_valid[3]), pooling_datin, mem_data3[13..0]).resize(32)
    _pooling_2d_result_3_202 = case_expr(pooling_type_cfg, {
      0 => (mem_data3[13..0] + pooling_datin).resize(14).resize(32),
      2 => _pooling_2d_result_3_200,
      1 => _pooling_2d_result_3_201
    }, default: lit(0, width: 32), width: 32)
    pooling_2d_result_3 <= mux(mem_re_1st_2d[3], pooling_datin, _pooling_2d_result_3_202.resize(14))
    _pooling_2d_result_4_203 = mux((mem_data4[13..0].sgt(pooling_datin) & mem_data_valid[4]), pooling_datin, mem_data4[13..0]).resize(32)
    _pooling_2d_result_4_204 = mux((pooling_datin.sgt(mem_data4[13..0]) & mem_data_valid[4]), pooling_datin, mem_data4[13..0]).resize(32)
    _pooling_2d_result_4_205 = case_expr(pooling_type_cfg, {
      0 => (mem_data4[13..0] + pooling_datin).resize(14).resize(32),
      2 => _pooling_2d_result_4_203,
      1 => _pooling_2d_result_4_204
    }, default: lit(0, width: 32), width: 32)
    pooling_2d_result_4 <= mux(mem_re_1st_2d[4], pooling_datin, _pooling_2d_result_4_205.resize(14))
    _pooling_2d_result_5_206 = mux((mem_data5[13..0].sgt(pooling_datin) & mem_data_valid[5]), pooling_datin, mem_data5[13..0]).resize(32)
    _pooling_2d_result_5_207 = mux((pooling_datin.sgt(mem_data5[13..0]) & mem_data_valid[5]), pooling_datin, mem_data5[13..0]).resize(32)
    _pooling_2d_result_5_208 = case_expr(pooling_type_cfg, {
      0 => (mem_data5[13..0] + pooling_datin).resize(14).resize(32),
      2 => _pooling_2d_result_5_206,
      1 => _pooling_2d_result_5_207
    }, default: lit(0, width: 32), width: 32)
    pooling_2d_result_5 <= mux(mem_re_1st_2d[5], pooling_datin, _pooling_2d_result_5_208.resize(14))
    _pooling_2d_result_6_209 = mux((mem_data6[13..0].sgt(pooling_datin) & mem_data_valid[6]), pooling_datin, mem_data6[13..0]).resize(32)
    _pooling_2d_result_6_210 = mux((pooling_datin.sgt(mem_data6[13..0]) & mem_data_valid[6]), pooling_datin, mem_data6[13..0]).resize(32)
    _pooling_2d_result_6_211 = case_expr(pooling_type_cfg, {
      0 => (mem_data6[13..0] + pooling_datin).resize(14).resize(32),
      2 => _pooling_2d_result_6_209,
      1 => _pooling_2d_result_6_210
    }, default: lit(0, width: 32), width: 32)
    pooling_2d_result_6 <= mux(mem_re_1st_2d[6], pooling_datin, _pooling_2d_result_6_211.resize(14))
    _pooling_2d_result_7_212 = mux((mem_data7[13..0].sgt(pooling_datin) & mem_data_valid[7]), pooling_datin, mem_data7[13..0]).resize(32)
    _pooling_2d_result_7_213 = mux((pooling_datin.sgt(mem_data7[13..0]) & mem_data_valid[7]), pooling_datin, mem_data7[13..0]).resize(32)
    _pooling_2d_result_7_214 = case_expr(pooling_type_cfg, {
      0 => (mem_data7[13..0] + pooling_datin).resize(14).resize(32),
      2 => _pooling_2d_result_7_212,
      1 => _pooling_2d_result_7_213
    }, default: lit(0, width: 32), width: 32)
    pooling_2d_result_7 <= mux(mem_re_1st_2d[7], pooling_datin, _pooling_2d_result_7_214.resize(14))
    pooling_2d_info_0 <= cat(wr_line_end_2d, mem_data0[16..14])
    pooling_2d_info_1 <= cat(wr_line_end_2d, mem_data1[16..14])
    pooling_2d_info_2 <= cat(wr_line_end_2d, mem_data2[16..14])
    pooling_2d_info_3 <= cat(wr_line_end_2d, mem_data3[16..14])
    pooling_2d_info_4 <= cat(wr_line_end_2d, mem_data4[16..14])
    pooling_2d_info_5 <= cat(wr_line_end_2d, mem_data5[16..14])
    pooling_2d_info_6 <= cat(wr_line_end_2d, mem_data6[16..14])
    pooling_2d_info_7 <= cat(wr_line_end_2d, mem_data7[16..14])
    mem_wdata_0 <= int_mem_wdata_0
    mem_wdata_1 <= int_mem_wdata_1
    mem_wdata_2 <= int_mem_wdata_2
    mem_wdata_3 <= int_mem_wdata_3
    mem_wdata_4 <= int_mem_wdata_4
    mem_wdata_5 <= int_mem_wdata_5
    mem_wdata_6 <= int_mem_wdata_6
    mem_wdata_7 <= int_mem_wdata_7
    mem_we <= (int_mem_we & load_wr_stage3.replicate(8))
    mem_waddr_0 <= int_mem_waddr
    mem_waddr_1 <= int_mem_waddr
    mem_waddr_2 <= int_mem_waddr
    mem_waddr_3 <= int_mem_waddr
    mem_waddr_4 <= int_mem_waddr
    mem_waddr_5 <= int_mem_waddr
    mem_waddr_6 <= int_mem_waddr
    mem_waddr_7 <= int_mem_waddr
    unit2d_cnt_pooling_last_end <= (unit2d_cnt_pooling_last == unit2d_cnt_pooling_max)
    flush_read_en <= ((cur_datin_disable | last_out_en) & one_width_norm_rdy)
    mem_re_last <= ((mem_re2_last | mem_re3_last) | mem_re4_last)
    pout_mem_data_sel_last <= ((pout_mem_data_sel_3_last | pout_mem_data_sel_2_last) | pout_mem_data_sel_1_last)
    _pout_mem_data_last_215 = ((mem_data0_lst & pout_mem_data_sel_last[0].replicate(17)) | (mem_data1_lst & pout_mem_data_sel_last[1].replicate(17)))
    _pout_mem_data_last_216 = ((_pout_mem_data_last_215 | (mem_data2_lst & pout_mem_data_sel_last[2].replicate(17))) | (mem_data3_lst & pout_mem_data_sel_last[3].replicate(17)))
    _pout_mem_data_last_217 = ((_pout_mem_data_last_216 | (mem_data4_lst & pout_mem_data_sel_last[4].replicate(17))) | (mem_data5_lst & pout_mem_data_sel_last[5].replicate(17)))
    pout_mem_data_last <= ((_pout_mem_data_last_217 | (mem_data6_lst & pout_mem_data_sel_last[6].replicate(17))) | (mem_data7_lst & pout_mem_data_sel_last[7].replicate(17)))
    rd_line_out_done <= (wr_line_end_2d & rd_line_out)
    rd_sub_lbuf_end <= ((rd_line_out & (rd_line_out_cnt == self.BANK_DEPTH)) | rd_line_out_done)
    _rd_comb_lbuf_end_218 = (cat(lit(0, width: 2), rd_sub_lbuf_cnt).resize(32) == (bank_merge_num.resize(32) - lit(1, width: 32)))
    rd_comb_lbuf_end <= ((rd_sub_lbuf_end & _rd_comb_lbuf_end_218) | rd_line_out_done)
    _rd_lbuf_end_219 = (cat(lit(0, width: 2), rd_comb_lbuf_cnt).resize(32) == (buffer_lines_num.resize(32) - lit(1, width: 32)))
    rd_lbuf_end <= ((_rd_lbuf_end_219 & rd_comb_lbuf_end) & last_active_line_2d)
    rd_line_out <= reduce_or(pout_mem_data_sel)
    rd_pout_data_en <= (rd_line_out | ((load_wr_stage2 & reduce_or(mem_re_last_2d)) | (cur_datin_disable_2d & wr_data_stage1_prdy)))
    wr_data_stage1_prdy <= ((~wr_data_stage2_vld) | pout_data_stage0_prdy)
    rd_pout_data_stage0 <= (load_wr_stage3_all & rd_pout_data_en_d)
    pout_data_stage0_prdy <= ((~pout_data_stage1_vld) | pout_data_stage1_prdy)
    pout_data_stage1_prdy <= ((~pout_data_stage2_vld) | pout_data_stage2_prdy)
    rd_pout_data_stage1_all <= (pout_data_stage1_vld & pout_data_stage1_prdy)
    rd_pout_data_stage1 <= ((pout_data_stage1_vld & pout_data_stage1_prdy) & rd_pout_data_en_2d)
    pout_data_stage2_prdy <= ((~pout_data_stage3_vld) | pout_data_stage3_prdy)
    rd_pout_data_stage2_all <= (pout_data_stage2_vld & pout_data_stage2_prdy)
    rd_pout_data_stage2 <= ((pout_data_stage2_vld & pout_data_stage2_prdy) & rd_pout_data_en_3d)
    pout_mem_data_sel_0 <= (((mem_re_2d & load_wr_stage2.replicate(8)) & mem_re1_sel.replicate(8)) & last_active_line_2d.replicate(8))
    pout_mem_data_sel <= (((pout_mem_data_sel_3 | pout_mem_data_sel_2) | pout_mem_data_sel_1) | pout_mem_data_sel_0)
    pout_mem_data_act <= case_expr(pout_mem_data_sel, {
      1 => cat(pooling_2d_info_0[2..0], pooling_2d_result_0),
      2 => cat(pooling_2d_info_1[2..0], pooling_2d_result_1),
      4 => cat(pooling_2d_info_2[2..0], pooling_2d_result_2),
      8 => cat(pooling_2d_info_3[2..0], pooling_2d_result_3),
      16 => cat(pooling_2d_info_4[2..0], pooling_2d_result_4),
      32 => cat(pooling_2d_info_5[2..0], pooling_2d_result_5),
      64 => cat(pooling_2d_info_6[2..0], pooling_2d_result_6),
      128 => cat(pooling_2d_info_7[2..0], pooling_2d_result_7)
    }, default: lit(0, width: 17), width: 17)
    int_pout_mem_data <= (pout_mem_data_act | pout_mem_data_last)
    pout_mem_data <= int_pout_mem_data
    pout_mem_size_v_use <= pout_mem_size_v
    padding_here <= (average_pooling_en & (pout_mem_size_v_use != pooling_size_v_cfg))
    pad_table_index <= (pooling_size_v_cfg.resize(4) - pout_mem_size_v_use.resize(4))[2..0]
    mon_pad_table_index <= (pooling_size_v_cfg.resize(4) - pout_mem_size_v_use.resize(4))[3]
    pad_table_out <= case_expr(pad_table_index, {
      1 => reg2dp_pad_value_1x_cfg,
      2 => reg2dp_pad_value_2x_cfg,
      3 => reg2dp_pad_value_3x_cfg,
      4 => reg2dp_pad_value_4x_cfg,
      5 => reg2dp_pad_value_5x_cfg,
      6 => reg2dp_pad_value_6x_cfg,
      7 => reg2dp_pad_value_7x_cfg
    }, default: lit(0, width: 19), width: 19)
    kernel_width_cfg <= (reg2dp_kernel_width.resize(4) + lit(1, width: 4)).resize(4)
    _pad_value_220 = (pad_table_out.resize(23, signed: true) * cat(lit(0, width: 1), kernel_width_cfg).resize(23, signed: true)).resize(23)
    pad_value <= _pad_value_220[21..0]
    mon_pad_value <= _pad_value_220[22]
    _data_8bit_0_ff_221 = (cat(pout_mem_data_0[13], pout_mem_data_0).resize(16, signed: true) + cat(pad_value[13], pad_value[13..0]).resize(16, signed: true)).resize(16)
    data_8bit_0_ff <= _data_8bit_0_ff_221[14..0]
    mon_data_8bit_0_ff <= _data_8bit_0_ff_221[15]
    _data_8bit_0_222 = mux(padding_here, cat(mon_data_8bit_0_ff, data_8bit_0_ff), cat(pout_mem_data_0[13].replicate(2), pout_mem_data_0))
    data_8bit_0 <= _data_8bit_0_222[14..0]
    mon_data_8bit_0 <= _data_8bit_0_222[15]
    data_hmult_8bit_0_ext_ff <= (pout_data_0_0.resize(31, signed: true) * cat(lit(0, width: 1), reg2dp_recip_width_use).resize(31, signed: true)).resize(31)
    data_hmult_8bit_0_ext <= mux(average_pooling_en, data_hmult_8bit_0_ext_ff, cat(pout_data_0_0[13], pout_data_0_0[13..0], lit(0, width: 16)))
    _i8_less_neg_0_5_0_223 = ((data_hmult_8bit_0_ext[15] & (~reduce_or(data_hmult_8bit_0_ext[14..0]))) | (~data_hmult_8bit_0_ext[15]))
    i8_less_neg_0_5_0 <= (data_hmult_8bit_0_ext[30] & _i8_less_neg_0_5_0_223)
    i8_more_neg_0_5_0 <= ((data_hmult_8bit_0_ext[30] & data_hmult_8bit_0_ext[15]) & reduce_or(data_hmult_8bit_0_ext[14..0]))
    i8_neg_add1_0 <= (data_hmult_8bit_0_ext[26..16].resize(12) + lit(1, width: 12)).resize(12)[10..0]
    mon_i8_neg_add1_0 <= (data_hmult_8bit_0_ext[26..16].resize(12) + lit(1, width: 12)).resize(12)[11]
    _hmult_8bit_0_224 = mux(i8_more_neg_0_5_0, i8_neg_add1_0, (data_hmult_8bit_0_ext[25..16].resize(11) + data_hmult_8bit_0_ext[15].resize(11)).resize(11))
    hmult_8bit_0 <= mux(i8_less_neg_0_5_0, data_hmult_8bit_0_ext[26..16], _hmult_8bit_0_224)
    data_hmult_8bit_0 <= hmult_8bit_0
    data_hmult_stage0_in0 <= data_hmult_8bit_0
    data_vmult_8bit_0_ext_ff <= (pout_data_stage0_0.resize(28, signed: true) * cat(lit(0, width: 1), reg2dp_recip_height_use).resize(28, signed: true)).resize(28)
    data_vmult_8bit_0_ext <= mux(average_pooling_en, data_vmult_8bit_0_ext_ff, cat(pout_data_stage0_0[10], pout_data_stage0_0, lit(0, width: 16)))
    _i8_vless_neg_0_5_0_225 = ((data_vmult_8bit_0_ext[15] & (~reduce_or(data_vmult_8bit_0_ext[14..0]))) | (~data_vmult_8bit_0_ext[15]))
    i8_vless_neg_0_5_0 <= (data_vmult_8bit_0_ext[27] & _i8_vless_neg_0_5_0_225)
    i8_vmore_neg_0_5_0 <= ((data_vmult_8bit_0_ext[27] & data_vmult_8bit_0_ext[15]) & reduce_or(data_vmult_8bit_0_ext[14..0]))
    i8_neg_vadd1_0 <= (data_vmult_8bit_0_ext[23..16].resize(9) + lit(1, width: 9)).resize(9)[7..0]
    mon_i8_neg_vadd1_0 <= (data_vmult_8bit_0_ext[23..16].resize(9) + lit(1, width: 9)).resize(9)[8]
    _vmult_8bit_0_226 = mux(i8_vmore_neg_0_5_0, i8_neg_vadd1_0, (data_vmult_8bit_0_ext[22..16].resize(8) + data_vmult_8bit_0_ext[15].resize(8)).resize(8))
    vmult_8bit_0 <= mux(i8_vless_neg_0_5_0, data_vmult_8bit_0_ext[23..16], _vmult_8bit_0_226)
    data_vmult_8bit_0 <= vmult_8bit_0
    data_mult_stage1_in0 <= data_vmult_8bit_0
    int_dp2wdma_pd <= pout_data_stage1_0
    int_dp2wdma_valid <= (pout_data_stage3_vld & rd_pout_data_en_4d)
    pout_data_stage3_prdy <= pdp_dp2wdma_ready
    pdp_dp2wdma_pd <= int_dp2wdma_pd
    pdp_dp2wdma_valid <= int_dp2wdma_valid
    bank0_uram_0_ra <= mem_raddr[6..0]
    bank0_uram_0_re <= (mem_re[0] | mem_re_last[0])
    bank0_uram_0_wa <= mem_waddr_0[6..0]
    bank0_uram_0_we <= mem_we[0]
    bank1_uram_0_ra <= mem_raddr[6..0]
    bank1_uram_0_re <= (mem_re[1] | mem_re_last[1])
    bank1_uram_0_wa <= mem_waddr_1[6..0]
    bank1_uram_0_we <= mem_we[1]
    bank2_uram_0_ra <= mem_raddr[6..0]
    bank2_uram_0_re <= (mem_re[2] | mem_re_last[2])
    bank2_uram_0_wa <= mem_waddr_2[6..0]
    bank2_uram_0_we <= mem_we[2]
    bank3_uram_0_ra <= mem_raddr[6..0]
    bank3_uram_0_re <= (mem_re[3] | mem_re_last[3])
    bank3_uram_0_wa <= mem_waddr_3[6..0]
    bank3_uram_0_we <= mem_we[3]
    bank4_uram_0_ra <= mem_raddr[6..0]
    bank4_uram_0_re <= (mem_re[4] | mem_re_last[4])
    bank4_uram_0_wa <= mem_waddr_4[6..0]
    bank4_uram_0_we <= mem_we[4]
    bank5_uram_0_ra <= mem_raddr[6..0]
    bank5_uram_0_re <= (mem_re[5] | mem_re_last[5])
    bank5_uram_0_wa <= mem_waddr_5[6..0]
    bank5_uram_0_we <= mem_we[5]
    bank6_uram_0_ra <= mem_raddr[6..0]
    bank6_uram_0_re <= (mem_re[6] | mem_re_last[6])
    bank6_uram_0_wa <= mem_waddr_6[6..0]
    bank6_uram_0_we <= mem_we[6]
    bank7_uram_0_ra <= mem_raddr[6..0]
    bank7_uram_0_re <= (mem_re[7] | mem_re_last[7])
    bank7_uram_0_wa <= mem_waddr_7[6..0]
    bank7_uram_0_we <= mem_we[7]
    unit2d_en <= cat(
      unit2d_en_lane_7, unit2d_en_lane_6, unit2d_en_lane_5, unit2d_en_lane_4, unit2d_en_lane_3,
      unit2d_en_lane_2, unit2d_en_lane_1, unit2d_en_lane_0
    )
    unit2d_mem_1strd <= cat(
      unit2d_mem_1strd_lane_7, unit2d_mem_1strd_lane_6, unit2d_mem_1strd_lane_5,
      unit2d_mem_1strd_lane_4, unit2d_mem_1strd_lane_3, unit2d_mem_1strd_lane_2,
      unit2d_mem_1strd_lane_1, unit2d_mem_1strd_lane_0
    )
    init_unit2d_set_0_0 <= (init_cnt & padding_stride_num.resize(32).uge(lit(0, width: 32)))
    init_unit2d_set_1_1 <= (init_cnt & padding_stride_num.resize(32).uge(lit(1, width: 32)))
    init_unit2d_set_2_2 <= (init_cnt & padding_stride_num.resize(32).uge(lit(2, width: 32)))
    init_unit2d_set_3_3 <= (init_cnt & padding_stride_num.resize(32).uge(lit(3, width: 32)))
    init_unit2d_set_4_4 <= (init_cnt & padding_stride_num.resize(32).uge(lit(4, width: 32)))
    init_unit2d_set_5_5 <= (init_cnt & padding_stride_num.resize(32).uge(lit(5, width: 32)))
    init_unit2d_set_6_6 <= (init_cnt & padding_stride_num.resize(32).uge(lit(6, width: 32)))
    init_unit2d_set_7_7 <= (init_cnt & padding_stride_num.resize(32).uge(lit(7, width: 32)))
    init_unit2d_set <= cat(
      init_unit2d_set_7_7, init_unit2d_set_6_6, init_unit2d_set_5_5, init_unit2d_set_4_4,
      init_unit2d_set_3_3, init_unit2d_set_2_2, init_unit2d_set_1_1, init_unit2d_set_0_0
    )
    unit2d_set_trig_0_0 <= ((stride_end & stride_trig_end) & (~last_pooling_flag))
    unit2d_set_trig_1_1 <= (((stride_end & (unit2d_cnt_stride == lit(0, width: 3))) & (~stride_trig_end)) & (~last_pooling_flag))
    unit2d_set_trig_2_2 <= (((stride_end & (unit2d_cnt_stride == lit(1, width: 3))) & (~stride_trig_end)) & (~last_pooling_flag))
    unit2d_set_trig_3_3 <= (((stride_end & (unit2d_cnt_stride == lit(2, width: 3))) & (~stride_trig_end)) & (~last_pooling_flag))
    unit2d_set_trig_4_4 <= (((stride_end & (unit2d_cnt_stride == lit(3, width: 3))) & (~stride_trig_end)) & (~last_pooling_flag))
    unit2d_set_trig_5_5 <= (((stride_end & (unit2d_cnt_stride == lit(4, width: 3))) & (~stride_trig_end)) & (~last_pooling_flag))
    unit2d_set_trig_6_6 <= (((stride_end & (unit2d_cnt_stride == lit(5, width: 3))) & (~stride_trig_end)) & (~last_pooling_flag))
    unit2d_set_trig_7_7 <= (((stride_end & (unit2d_cnt_stride == lit(6, width: 3))) & (~stride_trig_end)) & (~last_pooling_flag))
    unit2d_set_trig <= cat(
      unit2d_set_trig_7_7, unit2d_set_trig_6_6, unit2d_set_trig_5_5, unit2d_set_trig_4_4,
      unit2d_set_trig_3_3, unit2d_set_trig_2_2, unit2d_set_trig_1_1, unit2d_set_trig_0_0
    )
    unit2d_set_0_0 <= (unit2d_set_trig_0_0 | init_unit2d_set_0_0)
    unit2d_set_1_1 <= (unit2d_set_trig_1_1 | init_unit2d_set_1_1)
    unit2d_set_2_2 <= (unit2d_set_trig_2_2 | init_unit2d_set_2_2)
    unit2d_set_3_3 <= (unit2d_set_trig_3_3 | init_unit2d_set_3_3)
    unit2d_set_4_4 <= (unit2d_set_trig_4_4 | init_unit2d_set_4_4)
    unit2d_set_5_5 <= (unit2d_set_trig_5_5 | init_unit2d_set_5_5)
    unit2d_set_6_6 <= (unit2d_set_trig_6_6 | init_unit2d_set_6_6)
    unit2d_set_7_7 <= (unit2d_set_trig_7_7 | init_unit2d_set_7_7)
    unit2d_set <= cat(
      unit2d_set_7_7, unit2d_set_6_6, unit2d_set_5_5, unit2d_set_4_4, unit2d_set_3_3, unit2d_set_2_2,
      unit2d_set_1_1, unit2d_set_0_0
    )
    unit2d_clr_0_0 <= ((pooling_2d_rdy & (unit2d_cnt_pooling == lit(0, width: 3))) | wr_surface_dat_done)
    unit2d_clr_1_1 <= ((pooling_2d_rdy & (unit2d_cnt_pooling == lit(1, width: 3))) | wr_surface_dat_done)
    unit2d_clr_2_2 <= ((pooling_2d_rdy & (unit2d_cnt_pooling == lit(2, width: 3))) | wr_surface_dat_done)
    unit2d_clr_3_3 <= ((pooling_2d_rdy & (unit2d_cnt_pooling == lit(3, width: 3))) | wr_surface_dat_done)
    unit2d_clr_4_4 <= ((pooling_2d_rdy & (unit2d_cnt_pooling == lit(4, width: 3))) | wr_surface_dat_done)
    unit2d_clr_5_5 <= ((pooling_2d_rdy & (unit2d_cnt_pooling == lit(5, width: 3))) | wr_surface_dat_done)
    unit2d_clr_6_6 <= ((pooling_2d_rdy & (unit2d_cnt_pooling == lit(6, width: 3))) | wr_surface_dat_done)
    unit2d_clr_7_7 <= ((pooling_2d_rdy & (unit2d_cnt_pooling == lit(7, width: 3))) | wr_surface_dat_done)
    unit2d_clr <= cat(
      unit2d_clr_7_7, unit2d_clr_6_6, unit2d_clr_5_5, unit2d_clr_4_4, unit2d_clr_3_3, unit2d_clr_2_2,
      unit2d_clr_1_1, unit2d_clr_0_0
    )
    mem_re1_0_0 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re1_sel)
    mem_re1_1_1 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re1_sel)
    mem_re1_2_2 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(2, width: 3))) & mem_re1_sel)
    mem_re1_3_3 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(3, width: 3))) & mem_re1_sel)
    mem_re1_4_4 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(4, width: 3))) & mem_re1_sel)
    mem_re1_5_5 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(5, width: 3))) & mem_re1_sel)
    mem_re1_6_6 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(6, width: 3))) & mem_re1_sel)
    mem_re1_7_7 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(7, width: 3))) & mem_re1_sel)
    mem_re1 <= cat(
      mem_re1_7_7, mem_re1_6_6, mem_re1_5_5, mem_re1_4_4, mem_re1_3_3, mem_re1_2_2, mem_re1_1_1,
      mem_re1_0_0
    )
    mem_re1_1st_0_0 <= (unit2d_mem_1strd_lane_0 & mem_re1_sel)
    mem_re1_1st_1_1 <= (unit2d_mem_1strd_lane_0 & mem_re1_sel)
    mem_re1_1st_2_2 <= (unit2d_mem_1strd_lane_0 & mem_re1_sel)
    mem_re1_1st_3_3 <= (unit2d_mem_1strd_lane_0 & mem_re1_sel)
    mem_re1_1st_4_4 <= (unit2d_mem_1strd_lane_0 & mem_re1_sel)
    mem_re1_1st_5_5 <= (unit2d_mem_1strd_lane_0 & mem_re1_sel)
    mem_re1_1st_6_6 <= (unit2d_mem_1strd_lane_0 & mem_re1_sel)
    mem_re1_1st_7_7 <= (unit2d_mem_1strd_lane_0 & mem_re1_sel)
    mem_re1_1st <= cat(
      mem_re1_1st_7_7, mem_re1_1st_6_6, mem_re1_1st_5_5, mem_re1_1st_4_4, mem_re1_1st_3_3,
      mem_re1_1st_2_2, mem_re1_1st_1_1, mem_re1_1st_0_0
    )
    mem_re2_0_0 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re2_sel)
    mem_re2_1_1 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re2_sel)
    mem_re2_2_2 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(2, width: 3))) & mem_re2_sel)
    mem_re2_3_3 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(3, width: 3))) & mem_re2_sel)
    mem_re2_4_4 <= (((unit2d_en_lane_1 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re2_sel)
    mem_re2_5_5 <= (((unit2d_en_lane_1 & load_din) & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re2_sel)
    mem_re2_6_6 <= (((unit2d_en_lane_1 & load_din) & (wr_sub_lbuf_cnt == lit(2, width: 3))) & mem_re2_sel)
    mem_re2_7_7 <= (((unit2d_en_lane_1 & load_din) & (wr_sub_lbuf_cnt == lit(3, width: 3))) & mem_re2_sel)
    mem_re2 <= cat(
      mem_re2_7_7, mem_re2_6_6, mem_re2_5_5, mem_re2_4_4, mem_re2_3_3, mem_re2_2_2, mem_re2_1_1,
      mem_re2_0_0
    )
    mem_re2_1st_0_0 <= (unit2d_mem_1strd_lane_0 & mem_re2_sel)
    mem_re2_1st_1_1 <= (unit2d_mem_1strd_lane_0 & mem_re2_sel)
    mem_re2_1st_2_2 <= (unit2d_mem_1strd_lane_0 & mem_re2_sel)
    mem_re2_1st_3_3 <= (unit2d_mem_1strd_lane_0 & mem_re2_sel)
    mem_re2_1st_4_4 <= (unit2d_mem_1strd_lane_1 & mem_re2_sel)
    mem_re2_1st_5_5 <= (unit2d_mem_1strd_lane_1 & mem_re2_sel)
    mem_re2_1st_6_6 <= (unit2d_mem_1strd_lane_1 & mem_re2_sel)
    mem_re2_1st_7_7 <= (unit2d_mem_1strd_lane_1 & mem_re2_sel)
    mem_re2_1st <= cat(
      mem_re2_1st_7_7, mem_re2_1st_6_6, mem_re2_1st_5_5, mem_re2_1st_4_4, mem_re2_1st_3_3,
      mem_re2_1st_2_2, mem_re2_1st_1_1, mem_re2_1st_0_0
    )
    mem_re3_0_0 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re3_sel)
    mem_re3_1_1 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re3_sel)
    mem_re3_2_2 <= (((unit2d_en_lane_1 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re3_sel)
    mem_re3_3_3 <= (((unit2d_en_lane_1 & load_din) & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re3_sel)
    mem_re3_4_4 <= (((unit2d_en_lane_2 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re3_sel)
    mem_re3_5_5 <= (((unit2d_en_lane_2 & load_din) & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re3_sel)
    mem_re3_6_6 <= (((unit2d_en_lane_3 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re3_sel)
    mem_re3_7_7 <= (((unit2d_en_lane_3 & load_din) & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re3_sel)
    mem_re3 <= cat(
      mem_re3_7_7, mem_re3_6_6, mem_re3_5_5, mem_re3_4_4, mem_re3_3_3, mem_re3_2_2, mem_re3_1_1,
      mem_re3_0_0
    )
    mem_re3_1st_0_0 <= (unit2d_mem_1strd_lane_0 & mem_re3_sel)
    mem_re3_1st_1_1 <= (unit2d_mem_1strd_lane_0 & mem_re3_sel)
    mem_re3_1st_2_2 <= (unit2d_mem_1strd_lane_1 & mem_re3_sel)
    mem_re3_1st_3_3 <= (unit2d_mem_1strd_lane_1 & mem_re3_sel)
    mem_re3_1st_4_4 <= (unit2d_mem_1strd_lane_2 & mem_re3_sel)
    mem_re3_1st_5_5 <= (unit2d_mem_1strd_lane_2 & mem_re3_sel)
    mem_re3_1st_6_6 <= (unit2d_mem_1strd_lane_3 & mem_re3_sel)
    mem_re3_1st_7_7 <= (unit2d_mem_1strd_lane_3 & mem_re3_sel)
    mem_re3_1st <= cat(
      mem_re3_1st_7_7, mem_re3_1st_6_6, mem_re3_1st_5_5, mem_re3_1st_4_4, mem_re3_1st_3_3,
      mem_re3_1st_2_2, mem_re3_1st_1_1, mem_re3_1st_0_0
    )
    mem_re4_0_0 <= (((unit2d_en_lane_0 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel)
    mem_re4_1_1 <= (((unit2d_en_lane_1 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel)
    mem_re4_2_2 <= (((unit2d_en_lane_2 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel)
    mem_re4_3_3 <= (((unit2d_en_lane_3 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel)
    mem_re4_4_4 <= (((unit2d_en_lane_4 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel)
    mem_re4_5_5 <= (((unit2d_en_lane_5 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel)
    mem_re4_6_6 <= (((unit2d_en_lane_6 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel)
    mem_re4_7_7 <= (((unit2d_en_lane_7 & load_din) & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel)
    mem_re4 <= cat(
      mem_re4_7_7, mem_re4_6_6, mem_re4_5_5, mem_re4_4_4, mem_re4_3_3, mem_re4_2_2, mem_re4_1_1,
      mem_re4_0_0
    )
    mem_re4_1st_0_0 <= (unit2d_mem_1strd_lane_0 & mem_re4_sel)
    mem_re4_1st_1_1 <= (unit2d_mem_1strd_lane_1 & mem_re4_sel)
    mem_re4_1st_2_2 <= (unit2d_mem_1strd_lane_2 & mem_re4_sel)
    mem_re4_1st_3_3 <= (unit2d_mem_1strd_lane_3 & mem_re4_sel)
    mem_re4_1st_4_4 <= (unit2d_mem_1strd_lane_4 & mem_re4_sel)
    mem_re4_1st_5_5 <= (unit2d_mem_1strd_lane_5 & mem_re4_sel)
    mem_re4_1st_6_6 <= (unit2d_mem_1strd_lane_6 & mem_re4_sel)
    mem_re4_1st_7_7 <= (unit2d_mem_1strd_lane_7 & mem_re4_sel)
    mem_re4_1st <= cat(
      mem_re4_1st_7_7, mem_re4_1st_6_6, mem_re4_1st_5_5, mem_re4_1st_4_4, mem_re4_1st_3_3,
      mem_re4_1st_2_2, mem_re4_1st_1_1, mem_re4_1st_0_0
    )
    unit2d_en_last_0_0 <= (flush_read_en & (unit2d_cnt_pooling_last == lit(0, width: 3)))
    unit2d_en_last_1_1 <= (flush_read_en & (unit2d_cnt_pooling_last == lit(1, width: 3)))
    unit2d_en_last_2_2 <= (flush_read_en & (unit2d_cnt_pooling_last == lit(2, width: 3)))
    unit2d_en_last_3_3 <= (flush_read_en & (unit2d_cnt_pooling_last == lit(3, width: 3)))
    unit2d_en_last_4_4 <= (flush_read_en & (unit2d_cnt_pooling_last == lit(4, width: 3)))
    unit2d_en_last_5_5 <= (flush_read_en & (unit2d_cnt_pooling_last == lit(5, width: 3)))
    unit2d_en_last_6_6 <= (flush_read_en & (unit2d_cnt_pooling_last == lit(6, width: 3)))
    unit2d_en_last_7_7 <= (flush_read_en & (unit2d_cnt_pooling_last == lit(7, width: 3)))
    unit2d_en_last <= cat(
      unit2d_en_last_7_7, unit2d_en_last_6_6, unit2d_en_last_5_5, unit2d_en_last_4_4,
      unit2d_en_last_3_3, unit2d_en_last_2_2, unit2d_en_last_1_1, unit2d_en_last_0_0
    )
    mem_re2_last_0_0 <= ((unit2d_en_last_0_0 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re2_sel_last)
    mem_re2_last_1_1 <= ((unit2d_en_last_0_0 & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re2_sel_last)
    mem_re2_last_2_2 <= ((unit2d_en_last_0_0 & (wr_sub_lbuf_cnt == lit(2, width: 3))) & mem_re2_sel_last)
    mem_re2_last_3_3 <= ((unit2d_en_last_0_0 & (wr_sub_lbuf_cnt == lit(3, width: 3))) & mem_re2_sel_last)
    mem_re2_last_4_4 <= ((unit2d_en_last_1_1 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re2_sel_last)
    mem_re2_last_5_5 <= ((unit2d_en_last_1_1 & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re2_sel_last)
    mem_re2_last_6_6 <= ((unit2d_en_last_1_1 & (wr_sub_lbuf_cnt == lit(2, width: 3))) & mem_re2_sel_last)
    mem_re2_last_7_7 <= ((unit2d_en_last_1_1 & (wr_sub_lbuf_cnt == lit(3, width: 3))) & mem_re2_sel_last)
    mem_re2_last <= cat(
      mem_re2_last_7_7, mem_re2_last_6_6, mem_re2_last_5_5, mem_re2_last_4_4, mem_re2_last_3_3,
      mem_re2_last_2_2, mem_re2_last_1_1, mem_re2_last_0_0
    )
    mem_re3_last_0_0 <= ((unit2d_en_last_0_0 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re3_sel_last)
    mem_re3_last_1_1 <= ((unit2d_en_last_0_0 & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re3_sel_last)
    mem_re3_last_2_2 <= ((unit2d_en_last_1_1 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re3_sel_last)
    mem_re3_last_3_3 <= ((unit2d_en_last_1_1 & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re3_sel_last)
    mem_re3_last_4_4 <= ((unit2d_en_last_2_2 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re3_sel_last)
    mem_re3_last_5_5 <= ((unit2d_en_last_2_2 & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re3_sel_last)
    mem_re3_last_6_6 <= ((unit2d_en_last_3_3 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re3_sel_last)
    mem_re3_last_7_7 <= ((unit2d_en_last_3_3 & (wr_sub_lbuf_cnt == lit(1, width: 3))) & mem_re3_sel_last)
    mem_re3_last <= cat(
      mem_re3_last_7_7, mem_re3_last_6_6, mem_re3_last_5_5, mem_re3_last_4_4, mem_re3_last_3_3,
      mem_re3_last_2_2, mem_re3_last_1_1, mem_re3_last_0_0
    )
    mem_re4_last_0_0 <= ((unit2d_en_last_0_0 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel_last)
    mem_re4_last_1_1 <= ((unit2d_en_last_1_1 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel_last)
    mem_re4_last_2_2 <= ((unit2d_en_last_2_2 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel_last)
    mem_re4_last_3_3 <= ((unit2d_en_last_3_3 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel_last)
    mem_re4_last_4_4 <= ((unit2d_en_last_4_4 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel_last)
    mem_re4_last_5_5 <= ((unit2d_en_last_5_5 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel_last)
    mem_re4_last_6_6 <= ((unit2d_en_last_6_6 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel_last)
    mem_re4_last_7_7 <= ((unit2d_en_last_7_7 & (wr_sub_lbuf_cnt == lit(0, width: 3))) & mem_re4_sel_last)
    mem_re4_last <= cat(
      mem_re4_last_7_7, mem_re4_last_6_6, mem_re4_last_5_5, mem_re4_last_4_4, mem_re4_last_3_3,
      mem_re4_last_2_2, mem_re4_last_1_1, mem_re4_last_0_0
    )
    _pout_mem_data_sel_1_last_0_0_227 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[0]) & (unit2d_cnt_pooling_last_2d == lit(0, width: 3)))
    pout_mem_data_sel_1_last_0_0 <= (_pout_mem_data_sel_1_last_0_0_227 & mem_re2_sel)
    _pout_mem_data_sel_1_last_1_1_228 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[1]) & (unit2d_cnt_pooling_last_2d == lit(0, width: 3)))
    pout_mem_data_sel_1_last_1_1 <= (_pout_mem_data_sel_1_last_1_1_228 & mem_re2_sel)
    _pout_mem_data_sel_1_last_2_2_229 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[2]) & (unit2d_cnt_pooling_last_2d == lit(0, width: 3)))
    pout_mem_data_sel_1_last_2_2 <= (_pout_mem_data_sel_1_last_2_2_229 & mem_re2_sel)
    _pout_mem_data_sel_1_last_3_3_230 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[3]) & (unit2d_cnt_pooling_last_2d == lit(0, width: 3)))
    pout_mem_data_sel_1_last_3_3 <= (_pout_mem_data_sel_1_last_3_3_230 & mem_re2_sel)
    _pout_mem_data_sel_1_last_4_4_231 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[4]) & (unit2d_cnt_pooling_last_2d == lit(1, width: 3)))
    pout_mem_data_sel_1_last_4_4 <= (_pout_mem_data_sel_1_last_4_4_231 & mem_re2_sel)
    _pout_mem_data_sel_1_last_5_5_232 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[5]) & (unit2d_cnt_pooling_last_2d == lit(1, width: 3)))
    pout_mem_data_sel_1_last_5_5 <= (_pout_mem_data_sel_1_last_5_5_232 & mem_re2_sel)
    _pout_mem_data_sel_1_last_6_6_233 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[6]) & (unit2d_cnt_pooling_last_2d == lit(1, width: 3)))
    pout_mem_data_sel_1_last_6_6 <= (_pout_mem_data_sel_1_last_6_6_233 & mem_re2_sel)
    _pout_mem_data_sel_1_last_7_7_234 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[7]) & (unit2d_cnt_pooling_last_2d == lit(1, width: 3)))
    pout_mem_data_sel_1_last_7_7 <= (_pout_mem_data_sel_1_last_7_7_234 & mem_re2_sel)
    pout_mem_data_sel_1_last <= cat(
      pout_mem_data_sel_1_last_7_7, pout_mem_data_sel_1_last_6_6, pout_mem_data_sel_1_last_5_5,
      pout_mem_data_sel_1_last_4_4, pout_mem_data_sel_1_last_3_3, pout_mem_data_sel_1_last_2_2,
      pout_mem_data_sel_1_last_1_1, pout_mem_data_sel_1_last_0_0
    )
    pout_mem_data_sel_2_last_0_0 <= (_pout_mem_data_sel_1_last_0_0_227 & mem_re3_sel)
    pout_mem_data_sel_2_last_1_1 <= (_pout_mem_data_sel_1_last_1_1_228 & mem_re3_sel)
    _pout_mem_data_sel_2_last_2_2_235 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[2]) & (unit2d_cnt_pooling_last_2d == lit(1, width: 3)))
    pout_mem_data_sel_2_last_2_2 <= (_pout_mem_data_sel_2_last_2_2_235 & mem_re3_sel)
    _pout_mem_data_sel_2_last_3_3_236 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[3]) & (unit2d_cnt_pooling_last_2d == lit(1, width: 3)))
    pout_mem_data_sel_2_last_3_3 <= (_pout_mem_data_sel_2_last_3_3_236 & mem_re3_sel)
    _pout_mem_data_sel_2_last_4_4_237 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[4]) & (unit2d_cnt_pooling_last_2d == lit(2, width: 3)))
    pout_mem_data_sel_2_last_4_4 <= (_pout_mem_data_sel_2_last_4_4_237 & mem_re3_sel)
    _pout_mem_data_sel_2_last_5_5_238 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[5]) & (unit2d_cnt_pooling_last_2d == lit(2, width: 3)))
    pout_mem_data_sel_2_last_5_5 <= (_pout_mem_data_sel_2_last_5_5_238 & mem_re3_sel)
    _pout_mem_data_sel_2_last_6_6_239 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[6]) & (unit2d_cnt_pooling_last_2d == lit(3, width: 3)))
    pout_mem_data_sel_2_last_6_6 <= (_pout_mem_data_sel_2_last_6_6_239 & mem_re3_sel)
    _pout_mem_data_sel_2_last_7_7_240 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[7]) & (unit2d_cnt_pooling_last_2d == lit(3, width: 3)))
    pout_mem_data_sel_2_last_7_7 <= (_pout_mem_data_sel_2_last_7_7_240 & mem_re3_sel)
    pout_mem_data_sel_2_last <= cat(
      pout_mem_data_sel_2_last_7_7, pout_mem_data_sel_2_last_6_6, pout_mem_data_sel_2_last_5_5,
      pout_mem_data_sel_2_last_4_4, pout_mem_data_sel_2_last_3_3, pout_mem_data_sel_2_last_2_2,
      pout_mem_data_sel_2_last_1_1, pout_mem_data_sel_2_last_0_0
    )
    pout_mem_data_sel_3_last_0_0 <= (_pout_mem_data_sel_1_last_0_0_227 & mem_re4_sel)
    _pout_mem_data_sel_3_last_1_1_241 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[1]) & (unit2d_cnt_pooling_last_2d == lit(1, width: 3)))
    pout_mem_data_sel_3_last_1_1 <= (_pout_mem_data_sel_3_last_1_1_241 & mem_re4_sel)
    _pout_mem_data_sel_3_last_2_2_242 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[2]) & (unit2d_cnt_pooling_last_2d == lit(2, width: 3)))
    pout_mem_data_sel_3_last_2_2 <= (_pout_mem_data_sel_3_last_2_2_242 & mem_re4_sel)
    _pout_mem_data_sel_3_last_3_3_243 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[3]) & (unit2d_cnt_pooling_last_2d == lit(3, width: 3)))
    pout_mem_data_sel_3_last_3_3 <= (_pout_mem_data_sel_3_last_3_3_243 & mem_re4_sel)
    _pout_mem_data_sel_3_last_4_4_244 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[4]) & (unit2d_cnt_pooling_last_2d == lit(4, width: 3)))
    pout_mem_data_sel_3_last_4_4 <= (_pout_mem_data_sel_3_last_4_4_244 & mem_re4_sel)
    _pout_mem_data_sel_3_last_5_5_245 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[5]) & (unit2d_cnt_pooling_last_2d == lit(5, width: 3)))
    pout_mem_data_sel_3_last_5_5 <= (_pout_mem_data_sel_3_last_5_5_245 & mem_re4_sel)
    _pout_mem_data_sel_3_last_6_6_246 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[6]) & (unit2d_cnt_pooling_last_2d == lit(6, width: 3)))
    pout_mem_data_sel_3_last_6_6 <= (_pout_mem_data_sel_3_last_6_6_246 & mem_re4_sel)
    _pout_mem_data_sel_3_last_7_7_247 = (((load_wr_stage2 | (cur_datin_disable_2d & wr_data_stage1_prdy)) & mem_re_last_2d[7]) & (unit2d_cnt_pooling_last_2d == lit(7, width: 3)))
    pout_mem_data_sel_3_last_7_7 <= (_pout_mem_data_sel_3_last_7_7_247 & mem_re4_sel)
    pout_mem_data_sel_3_last <= cat(
      pout_mem_data_sel_3_last_7_7, pout_mem_data_sel_3_last_6_6, pout_mem_data_sel_3_last_5_5,
      pout_mem_data_sel_3_last_4_4, pout_mem_data_sel_3_last_3_3, pout_mem_data_sel_3_last_2_2,
      pout_mem_data_sel_3_last_1_1, pout_mem_data_sel_3_last_0_0
    )
    _pout_mem_data_sel_1_0_0_248 = (((mem_re_2d[0] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(0, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_1_0_0 <= (_pout_mem_data_sel_1_0_0_248 & mem_re2_sel)
    _pout_mem_data_sel_1_1_1_249 = (((mem_re_2d[1] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(0, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_1_1_1 <= (_pout_mem_data_sel_1_1_1_249 & mem_re2_sel)
    _pout_mem_data_sel_1_2_2_250 = (((mem_re_2d[2] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(0, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_1_2_2 <= (_pout_mem_data_sel_1_2_2_250 & mem_re2_sel)
    _pout_mem_data_sel_1_3_3_251 = (((mem_re_2d[3] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(0, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_1_3_3 <= (_pout_mem_data_sel_1_3_3_251 & mem_re2_sel)
    _pout_mem_data_sel_1_4_4_252 = (((mem_re_2d[4] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(1, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_1_4_4 <= (_pout_mem_data_sel_1_4_4_252 & mem_re2_sel)
    _pout_mem_data_sel_1_5_5_253 = (((mem_re_2d[5] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(1, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_1_5_5 <= (_pout_mem_data_sel_1_5_5_253 & mem_re2_sel)
    _pout_mem_data_sel_1_6_6_254 = (((mem_re_2d[6] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(1, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_1_6_6 <= (_pout_mem_data_sel_1_6_6_254 & mem_re2_sel)
    _pout_mem_data_sel_1_7_7_255 = (((mem_re_2d[7] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(1, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_1_7_7 <= (_pout_mem_data_sel_1_7_7_255 & mem_re2_sel)
    pout_mem_data_sel_1 <= cat(
      pout_mem_data_sel_1_7_7, pout_mem_data_sel_1_6_6, pout_mem_data_sel_1_5_5,
      pout_mem_data_sel_1_4_4, pout_mem_data_sel_1_3_3, pout_mem_data_sel_1_2_2,
      pout_mem_data_sel_1_1_1, pout_mem_data_sel_1_0_0
    )
    pout_mem_data_sel_2_0_0 <= (_pout_mem_data_sel_1_0_0_248 & mem_re3_sel)
    pout_mem_data_sel_2_1_1 <= (_pout_mem_data_sel_1_1_1_249 & mem_re3_sel)
    _pout_mem_data_sel_2_2_2_256 = (((mem_re_2d[2] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(1, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_2_2_2 <= (_pout_mem_data_sel_2_2_2_256 & mem_re3_sel)
    _pout_mem_data_sel_2_3_3_257 = (((mem_re_2d[3] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(1, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_2_3_3 <= (_pout_mem_data_sel_2_3_3_257 & mem_re3_sel)
    _pout_mem_data_sel_2_4_4_258 = (((mem_re_2d[4] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(2, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_2_4_4 <= (_pout_mem_data_sel_2_4_4_258 & mem_re3_sel)
    _pout_mem_data_sel_2_5_5_259 = (((mem_re_2d[5] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(2, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_2_5_5 <= (_pout_mem_data_sel_2_5_5_259 & mem_re3_sel)
    _pout_mem_data_sel_2_6_6_260 = (((mem_re_2d[6] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(3, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_2_6_6 <= (_pout_mem_data_sel_2_6_6_260 & mem_re3_sel)
    _pout_mem_data_sel_2_7_7_261 = (((mem_re_2d[7] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(3, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_2_7_7 <= (_pout_mem_data_sel_2_7_7_261 & mem_re3_sel)
    pout_mem_data_sel_2 <= cat(
      pout_mem_data_sel_2_7_7, pout_mem_data_sel_2_6_6, pout_mem_data_sel_2_5_5,
      pout_mem_data_sel_2_4_4, pout_mem_data_sel_2_3_3, pout_mem_data_sel_2_2_2,
      pout_mem_data_sel_2_1_1, pout_mem_data_sel_2_0_0
    )
    pout_mem_data_sel_3_0_0 <= (_pout_mem_data_sel_1_0_0_248 & mem_re4_sel)
    _pout_mem_data_sel_3_1_1_262 = (((mem_re_2d[1] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(1, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_3_1_1 <= (_pout_mem_data_sel_3_1_1_262 & mem_re4_sel)
    _pout_mem_data_sel_3_2_2_263 = (((mem_re_2d[2] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(2, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_3_2_2 <= (_pout_mem_data_sel_3_2_2_263 & mem_re4_sel)
    _pout_mem_data_sel_3_3_3_264 = (((mem_re_2d[3] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(3, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_3_3_3 <= (_pout_mem_data_sel_3_3_3_264 & mem_re4_sel)
    _pout_mem_data_sel_3_4_4_265 = (((mem_re_2d[4] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(4, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_3_4_4 <= (_pout_mem_data_sel_3_4_4_265 & mem_re4_sel)
    _pout_mem_data_sel_3_5_5_266 = (((mem_re_2d[5] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(5, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_3_5_5 <= (_pout_mem_data_sel_3_5_5_266 & mem_re4_sel)
    _pout_mem_data_sel_3_6_6_267 = (((mem_re_2d[6] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(6, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_3_6_6 <= (_pout_mem_data_sel_3_6_6_267 & mem_re4_sel)
    _pout_mem_data_sel_3_7_7_268 = (((mem_re_2d[7] & load_wr_stage2) & (rd_comb_lbuf_cnt == lit(7, width: 3))) & last_active_line_2d)
    pout_mem_data_sel_3_7_7 <= (_pout_mem_data_sel_3_7_7_268 & mem_re4_sel)
    pout_mem_data_sel_3 <= cat(
      pout_mem_data_sel_3_7_7, pout_mem_data_sel_3_6_6, pout_mem_data_sel_3_5_5,
      pout_mem_data_sel_3_4_4, pout_mem_data_sel_3_3_3, pout_mem_data_sel_3_2_2,
      pout_mem_data_sel_3_1_1, pout_mem_data_sel_3_0_0
    )
  end
end
