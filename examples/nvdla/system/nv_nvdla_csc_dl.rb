# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csc/NV_NVDLA_CSC_dl.v:16 (fixed configuration)
class NvNvdlaCscDl < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CSC_dl"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :sg2dl_pvld
  input :sg2dl_pd, width: 31
  input :sc_state, width: 2
  input :sg2dl_reuse_rls
  input :sc2cdma_dat_pending_req
  input :cdma2sc_dat_updt
  input :cdma2sc_dat_entries, width: 15
  input :cdma2sc_dat_slices, width: 14
  output :sc2cdma_dat_updt
  output :sc2cdma_dat_entries, width: 15
  output :sc2cdma_dat_slices, width: 14
  output :sc2buf_dat_rd_en
  output :sc2buf_dat_rd_addr, width: 14
  input :sc2buf_dat_rd_valid
  input :sc2buf_dat_rd_data, width: 64
  output :sc2buf_dat_rd_shift, width: 7
  output :sc2buf_dat_rd_next1_en
  output :sc2buf_dat_rd_next1_addr, width: 14
  output :sc2mac_dat_a_pvld
  output :sc2mac_dat_a_mask, width: 8
  output :sc2mac_dat_a_data0, width: 8
  output :sc2mac_dat_a_data1, width: 8
  output :sc2mac_dat_a_data2, width: 8
  output :sc2mac_dat_a_data3, width: 8
  output :sc2mac_dat_a_data4, width: 8
  output :sc2mac_dat_a_data5, width: 8
  output :sc2mac_dat_a_data6, width: 8
  output :sc2mac_dat_a_data7, width: 8
  output :sc2mac_dat_a_pd, width: 9
  output :sc2mac_dat_b_pvld
  output :sc2mac_dat_b_mask, width: 8
  output :sc2mac_dat_b_data0, width: 8
  output :sc2mac_dat_b_data1, width: 8
  output :sc2mac_dat_b_data2, width: 8
  output :sc2mac_dat_b_data3, width: 8
  output :sc2mac_dat_b_data4, width: 8
  output :sc2mac_dat_b_data5, width: 8
  output :sc2mac_dat_b_data6, width: 8
  output :sc2mac_dat_b_data7, width: 8
  output :sc2mac_dat_b_pd, width: 9
  input :nvdla_core_ng_clk
  input :nvdla_wg_clk
  input :reg2dp_op_en
  input :reg2dp_conv_mode
  input :reg2dp_batches, width: 5
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_datain_format
  input :reg2dp_skip_data_rls
  input :reg2dp_datain_channel_ext, width: 13
  input :reg2dp_datain_height_ext, width: 13
  input :reg2dp_datain_width_ext, width: 13
  input :reg2dp_y_extension, width: 2
  input :reg2dp_weight_channel_ext, width: 13
  input :reg2dp_entries, width: 14
  input :reg2dp_dataout_width, width: 13
  input :reg2dp_rls_slices, width: 12
  input :reg2dp_conv_x_stride_ext, width: 3
  input :reg2dp_conv_y_stride_ext, width: 3
  input :reg2dp_x_dilation_ext, width: 5
  input :reg2dp_y_dilation_ext, width: 5
  input :reg2dp_pad_left, width: 5
  input :reg2dp_pad_top, width: 5
  input :reg2dp_pad_value, width: 16
  input :reg2dp_data_bank, width: 5
  input :reg2dp_pra_truncate, width: 2
  output :slcg_wg_en

  wire :batch_cmp, width: 5
  wire :batch_cnt, width: 5
  wire :c_bias, width: 14
  wire :c_bias_d1, width: 14
  wire :conv_x_stride, width: 4
  wire :conv_y_stride, width: 4
  wire :dat_entry_avl, width: 15
  wire :dat_entry_end, width: 15
  wire :dat_entry_st, width: 15
  wire :dat_exec_valid_d1
  wire :dat_exec_valid_d2
  wire :dat_l0c0_dummy
  wire :dat_l0c0, width: 64
  wire :dat_l0c1_dummy
  wire :dat_l0c1, width: 64
  wire :dat_l1c0_dummy
  wire :dat_l1c0, width: 64
  wire :dat_l1c1_dummy
  wire :dat_l1c1, width: 64
  wire :dat_l2c0_dummy
  wire :dat_l2c0, width: 64
  wire :dat_l2c1_dummy
  wire :dat_l2c1, width: 64
  wire :dat_l3c0_dummy
  wire :dat_l3c0, width: 64
  wire :dat_l3c1_dummy
  wire :dat_l3c1, width: 64
  wire :dat_out_bypass_data, width: 64
  wire :dat_out_bypass_data_lane_0, width: 8
  wire :dat_out_bypass_data_lane_8, width: 8
  wire :dat_out_bypass_data_lane_16, width: 8
  wire :dat_out_bypass_data_lane_24, width: 8
  wire :dat_out_bypass_data_lane_32, width: 8
  wire :dat_out_bypass_data_lane_40, width: 8
  wire :dat_out_bypass_data_lane_48, width: 8
  wire :dat_out_bypass_data_lane_56, width: 8
  wire :dat_out_bypass_mask, width: 8
  wire :dat_out_flag, width: 9
  wire :dat_out_pvld
  wire :dat_pipe_local_valid
  wire :dat_pipe_valid_d1
  wire :dat_pipe_valid_d2
  wire :dat_req_bytes_d1, width: 8
  wire :dat_req_bytes_d2, width: 8
  wire :dat_req_ch_end_d1
  wire :dat_req_ch_end_d2
  wire :dat_req_cur_sub_h_d1, width: 2
  wire :dat_req_cur_sub_h_d2, width: 2
  wire :dat_req_dummy_d1
  wire :dat_req_dummy_d2
  wire :dat_req_flag_d1, width: 9
  wire :dat_req_flag_d2, width: 9
  wire :dat_req_rls_d1
  wire :dat_req_rls_d2
  wire :dat_req_sub_c_d1
  wire :dat_req_sub_c_d2
  wire :dat_req_sub_h_0_addr, width: 14
  wire :dat_req_sub_h_1_addr, width: 14
  wire :dat_req_sub_h_2_addr, width: 14
  wire :dat_req_sub_h_3_addr, width: 14
  wire :dat_req_sub_h_d1, width: 2
  wire :dat_req_sub_h_d2, width: 2
  wire :dat_req_sub_w_d1, width: 2
  wire :dat_req_sub_w_d2, width: 2
  wire :dat_req_sub_w_st_d1
  wire :dat_req_sub_w_st_d2
  wire :dat_req_valid_d1
  wire :dat_rsp_l0_sft, width: 64
  wire :dat_rsp_l0_sft_d1, width: 64
  wire :dat_rsp_l0_sft_d2, width: 64
  wire :dat_rsp_l0_sft_d3, width: 64
  wire :dat_rsp_l1_sft, width: 64
  wire :dat_rsp_l1_sft_d2, width: 64
  wire :dat_rsp_l1_sft_d3, width: 64
  wire :dat_rsp_l2_sft, width: 64
  wire :dat_rsp_l2_sft_d3, width: 64
  wire :dat_rsp_l3_sft, width: 64
  wire :dat_rsp_pd_d1, width: 27
  wire :dat_rsp_pd_d2, width: 27
  wire :dat_rsp_pd_d3, width: 27
  wire :dat_rsp_pd_d4, width: 27
  wire :dat_rsp_pra_en_d1, width: 4
  wire :dat_rsp_pvld_d1
  wire :dat_rsp_pvld_d2
  wire :dat_rsp_pvld_d3
  wire :dat_rsp_pvld_d4
  wire :dat_rsp_wg_ch0_d1, width: 256
  wire :dat_rsp_wg_ch1_d1, width: 256
  wire :dat_rsp_wg_ch2_d1, width: 256
  wire :dat_rsp_wg_ch3_d1, width: 256
  wire :dat_slice_avl, width: 14
  wire :data_bank, width: 5
  wire :data_batch, width: 6
  wire :datain_c_cnt, width: 11
  wire :datain_channel_cmp, width: 11
  wire :datain_h_cnt, width: 14
  wire :datain_h_ori, width: 14
  wire :datain_height_cmp, width: 13
  wire :datain_w_cnt, width: 14
  wire :datain_w_ori, width: 14
  wire :datain_width, width: 14
  wire :datain_width_cmp, width: 13
  wire :dataout_w_cnt, width: 13
  wire :dataout_w_ori, width: 13
  wire :dataout_width_cmp, width: 13
  wire :dl_out_flag, width: 9
  wire :dl_out_mask, width: 8
  wire :dl_out_pvld
  wire :dl_out_pvld_d1
  wire :dl_pd_d1, width: 31
  wire :dl_pd_d2, width: 31
  wire :dl_pd_d3, width: 31
  wire :dl_pd_d4, width: 31
  wire :dl_pvld_d1
  wire :dl_pvld_d2
  wire :dl_pvld_d3
  wire :dl_pvld_d4
  wire :entries, width: 15
  wire :entries_batch, width: 15
  wire :entries_cmp, width: 15
  wire :h_bias_0_d1, width: 14
  wire :h_bias_0_stride, width: 14
  wire :h_bias_1_d1, width: 14
  wire :h_bias_1_stride, width: 14
  wire :h_bias_2_d1, width: 14
  wire :h_bias_2_stride, width: 14
  wire :h_bias_3_d1, width: 14
  wire :h_bias_3_stride, width: 14
  wire :h_offset_slice, width: 14
  wire :is_img_d1, width: 34
  wire :is_sg_running_d1
  wire :is_winograd_d1, width: 22
  wire :last_entries, width: 15
  wire :last_slices, width: 14
  wire :layer_st_d1
  wire :pad_value, width: 16
  wire :pixel_ch_stride, width: 12
  wire :pixel_force_clr_d1
  wire :pixel_force_fetch_d1
  wire :pixel_w_ch_ori, width: 16
  wire :pixel_w_cnt, width: 16
  wire :pixel_w_ori, width: 16
  wire :pixel_x_add, width: 7
  wire :pixel_x_byte_stride, width: 7
  wire :pixel_x_init, width: 6
  wire :pixel_x_init_offset, width: 7
  wire :pixel_x_stride_odd
  wire :pra_precision, width: 8
  wire :pra_truncate, width: 8
  wire :rls_entries, width: 15
  wire :rls_slices, width: 14
  wire :rsp_sft_cnt_l0, width: 8
  wire :rsp_sft_cnt_l0_ori, width: 8
  wire :rsp_sft_cnt_l1, width: 8
  wire :rsp_sft_cnt_l1_ori, width: 8
  wire :rsp_sft_cnt_l2, width: 8
  wire :rsp_sft_cnt_l2_ori, width: 8
  wire :rsp_sft_cnt_l3, width: 8
  wire :rsp_sft_cnt_l3_ori, width: 8
  wire :slcg_wg_en_d1
  wire :slcg_wg_en_d2
  wire :slcg_wg_en_d3
  wire :slice_left, width: 14
  wire :stripe_cnt, width: 7
  wire :sub_h_cmp_g0, width: 3
  wire :sub_h_cmp_g1, width: 3
  wire :sub_h_cnt, width: 2
  wire :sub_h_total_g0, width: 3
  wire :sub_h_total_g1, width: 3
  wire :sub_h_total_g10, width: 3
  wire :sub_h_total_g11, width: 3
  wire :sub_h_total_g2, width: 2
  wire :sub_h_total_g3, width: 3
  wire :sub_h_total_g4, width: 3
  wire :sub_h_total_g5, width: 3
  wire :sub_h_total_g6, width: 3
  wire :sub_h_total_g7, width: 3
  wire :sub_h_total_g8, width: 3
  wire :sub_h_total_g9, width: 3
  wire :w_bias_d1, width: 14
  wire :x_dilate, width: 6
  wire :y_dilate, width: 6
  wire :batch_cmp_w, width: 5
  wire :batch_cnt_w, width: 5
  wire :c_bias_add, width: 14
  wire :c_bias_d1_reg_en
  wire :c_bias_reg_en
  wire :c_bias_w, width: 14
  wire :cbuf_reset
  wire :conv_x_stride_w, width: 4
  wire :conv_y_stride_w, width: 4
  wire :dat_conv_req_dummy
  wire :dat_dummy_l0_en
  wire :dat_dummy_l1_en
  wire :dat_dummy_l2_en
  wire :dat_dummy_l3_en
  wire :dat_entry_avl_add, width: 15
  wire :dat_entry_avl_sub, width: 15
  wire :dat_entry_avl_w, width: 15
  wire :dat_entry_end_inc, width: 15
  wire :dat_entry_end_inc_wrap, width: 15
  wire :dat_entry_end_w, width: 15
  wire :dat_entry_st_inc, width: 15
  wire :dat_entry_st_inc_wrap, width: 15
  wire :dat_entry_st_w, width: 15
  wire :mon_dat_entry_end_inc
  wire :mon_dat_entry_st_inc
  wire :dat_exec_valid
  wire :dat_img_req_dummy
  wire :dat_img_req_skip
  wire :dat_l0_set
  wire :dat_l0c0_dummy_w
  wire :dat_l0c0_en
  wire :dat_l0c1_dummy_w
  wire :dat_l0c1_en
  wire :dat_l1_set
  wire :dat_l1c0_dummy_w
  wire :dat_l1c0_en
  wire :dat_l1c0_hi_en
  wire :dat_l1c1_dummy_w
  wire :dat_l1c1_en
  wire :dat_l1c1_hi_en
  wire :dat_l2_set
  wire :dat_l2c0_dummy_w
  wire :dat_l2c0_en
  wire :dat_l2c1_dummy_w
  wire :dat_l2c1_en
  wire :dat_l3_set
  wire :dat_l3c0_dummy_w
  wire :dat_l3c0_en
  wire :dat_l3c1_dummy_w
  wire :dat_l3c1_en
  wire :dat_out_bypass_data_w, width: 64
  wire :dat_out_bypass_mask_w, width: 8
  wire :dat_out_bypass_p0_vld_w
  wire :dat_out_data, width: 64
  wire :dat_out_flag_l0, width: 9
  wire :dat_out_flag_w, width: 9
  wire :dat_out_mask, width: 8
  wire :dat_out_pvld_l0
  wire :dat_out_pvld_w
  wire :dat_out_wg_8b, width: 64
  wire :dat_out_wg_data, width: 64
  wire :dat_out_wg_mask, width: 8
  wire :dat_out_wg_mask_int8, width: 8
  wire :dat_pipe_local_valid_w
  wire :dat_pipe_valid
  wire :dat_pra_dat, width: 64
  wire :dat_pra_dat_ch0, width: 256
  wire :dat_pra_dat_ch1, width: 256
  wire :dat_pra_dat_ch2, width: 256
  wire :dat_pra_dat_ch3, width: 256
  wire :dat_req_addr_last, width: 14
  wire :dat_req_addr_sum, width: 15
  wire :dat_req_addr_w, width: 14
  wire :dat_req_addr_wrap, width: 14
  wire :dat_req_base_d1, width: 14
  wire :mon_dat_req_addr_sum
  wire :dat_req_batch_index, width: 5
  wire :dat_req_bytes, width: 8
  wire :dat_req_channel_end
  wire :dat_req_dummy
  wire :dat_req_exec_dummy
  wire :dat_req_exec_pvld
  wire :dat_req_exec_sub_h, width: 2
  wire :dat_req_flag_w, width: 9
  wire :dat_req_layer_end
  wire :dat_req_pipe_bytes, width: 8
  wire :dat_req_pipe_ch_end
  wire :dat_req_pipe_cur_sub_h, width: 2
  wire :dat_req_pipe_dummy
  wire :dat_req_pipe_flag, width: 9
  wire :dat_req_pipe_pd, width: 29
  wire :dat_req_pipe_pvld
  wire :dat_req_pipe_rls
  wire :dat_req_pipe_sub_c
  wire :dat_req_pipe_sub_h, width: 2
  wire :dat_req_pipe_sub_w, width: 2
  wire :dat_req_pipe_sub_w_st
  wire :dat_req_skip
  wire :dat_req_stripe_end
  wire :dat_req_stripe_st
  wire :dat_req_sub_c_w
  wire :dat_req_sub_h_0_addr_en
  wire :dat_req_sub_h_1_addr_en
  wire :dat_req_sub_h_2_addr_en
  wire :dat_req_sub_h_3_addr_en
  wire :dat_req_sub_w_st_en
  wire :dat_req_sub_w_w, width: 2
  wire :dat_req_valid
  wire :dat_rls
  wire :dat_rsp_batch_index, width: 5
  wire :dat_rsp_bytes, width: 8
  wire :dat_rsp_ch_end
  wire :dat_rsp_channel_end
  wire :dat_rsp_conv, width: 64
  wire :dat_rsp_conv_8b, width: 64
  wire :dat_rsp_cur_h_e2_mask_8b, width: 8
  wire :dat_rsp_cur_h_e4_mask_8b, width: 8
  wire :dat_rsp_cur_h_mask_p1, width: 8
  wire :dat_rsp_cur_h_mask_p2, width: 32
  wire :dat_rsp_cur_h_mask_p3, width: 32
  wire :dat_rsp_cur_sub_h, width: 2
  wire :dat_rsp_data_w, width: 64
  wire :dat_rsp_exec_dummy
  wire :dat_rsp_exec_dummy_d0
  wire :dat_rsp_exec_pvld
  wire :dat_rsp_exec_pvld_d0
  wire :dat_rsp_exec_sub_h, width: 2
  wire :dat_rsp_exec_sub_h_d0, width: 2
  wire :dat_rsp_flag, width: 9
  wire :dat_rsp_img, width: 64
  wire :dat_rsp_img_8b, width: 64
  wire :dat_rsp_l0_block_end
  wire :dat_rsp_l0_flag, width: 9
  wire :dat_rsp_l0_pvld
  wire :dat_rsp_l0_sft_in, width: 128
  wire :dat_rsp_l0_stripe_end
  wire :dat_rsp_l0_sub_c
  wire :dat_rsp_l0c0, width: 64
  wire :dat_rsp_l0c1, width: 64
  wire :dat_rsp_l1_block_end
  wire :dat_rsp_l1_flag, width: 9
  wire :dat_rsp_l1_pvld
  wire :dat_rsp_l1_sft_in, width: 128
  wire :dat_rsp_l1_stripe_end
  wire :dat_rsp_l1_sub_c
  wire :dat_rsp_l1c0, width: 64
  wire :dat_rsp_l1c1, width: 64
  wire :dat_rsp_l2_block_end
  wire :dat_rsp_l2_flag, width: 9
  wire :dat_rsp_l2_pvld
  wire :dat_rsp_l2_sft_in, width: 128
  wire :dat_rsp_l2_stripe_end
  wire :dat_rsp_l2_sub_c
  wire :dat_rsp_l2c0, width: 64
  wire :dat_rsp_l2c1, width: 64
  wire :dat_rsp_l3_block_end
  wire :dat_rsp_l3_flag, width: 9
  wire :dat_rsp_l3_pvld
  wire :dat_rsp_l3_sft_in, width: 128
  wire :dat_rsp_l3_stripe_end
  wire :dat_rsp_l3_sub_c
  wire :dat_rsp_l3c0, width: 64
  wire :dat_rsp_l3c1, width: 64
  wire :dat_rsp_layer_end
  wire :dat_rsp_mask_8b, width: 8
  wire :dat_rsp_mask_val_int8, width: 8
  wire :dat_rsp_mask_w, width: 8
  wire :dat_rsp_ori_mask, width: 8
  wire :dat_rsp_p0_vld_w
  wire :dat_rsp_p1_vld_w
  wire :dat_rsp_pad_value, width: 64
  wire :dat_rsp_pd, width: 27
  wire :dat_rsp_pd_d0, width: 27
  wire :dat_rsp_pipe_bytes, width: 8
  wire :dat_rsp_pipe_ch_end
  wire :dat_rsp_pipe_cur_sub_h, width: 2
  wire :dat_rsp_pipe_dummy
  wire :dat_rsp_pipe_flag, width: 9
  wire :dat_rsp_pipe_pd, width: 29
  wire :dat_rsp_pipe_pd_d0, width: 29
  wire :dat_rsp_pipe_pvld
  wire :dat_rsp_pipe_pvld_d0
  wire :dat_rsp_pipe_rls
  wire :dat_rsp_pipe_sub_c
  wire :dat_rsp_pipe_sub_h, width: 2
  wire :dat_rsp_pipe_sub_w, width: 2
  wire :dat_rsp_pipe_sub_w_st
  wire :dat_rsp_pra_en
  wire :dat_rsp_pvld
  wire :dat_rsp_pvld_d0
  wire :dat_rsp_rls
  wire :dat_rsp_stripe_end
  wire :dat_rsp_stripe_st
  wire :dat_rsp_sub_c
  wire :dat_rsp_sub_h, width: 2
  wire :dat_rsp_sub_w, width: 2
  wire :dat_rsp_wg, width: 64
  wire :dat_rsp_wg_ch0, width: 256
  wire :dat_rsp_wg_ch1, width: 256
  wire :dat_rsp_wg_ch2, width: 256
  wire :dat_rsp_wg_ch3, width: 256
  wire :dat_rsp_wg_lb, width: 64
  wire :dat_rsp_wg_lt, width: 64
  wire :dat_rsp_wg_rb, width: 64
  wire :dat_rsp_wg_rt, width: 64
  wire :dat_rsp_wg_sel_8b_hi
  wire :dat_rsp_wg_sel_8b_lo
  wire :dat_rsp_wg_sel_lb
  wire :dat_rsp_wg_sel_lt
  wire :dat_rsp_wg_sel_rb
  wire :dat_rsp_wg_sel_rt
  wire :dat_slice_avl_add, width: 14
  wire :dat_slice_avl_sub, width: 14
  wire :dat_slice_avl_w, width: 14
  wire :dat_wg, width: 2304
  wire :dat_wg_8b_ch0, width: 256
  wire :dat_wg_8b_ch1, width: 256
  wire :dat_wg_8b_ch2, width: 256
  wire :dat_wg_8b_ch3, width: 256
  wire :dat_wg_8b_ch4, width: 256
  wire :dat_wg_8b_ch5, width: 256
  wire :dat_wg_8b_ch6, width: 256
  wire :dat_wg_8b_ch7, width: 256
  wire :dat_wg_adv
  wire :dat_wg_req_dummy
  wire :dat_wg_req_skip
  wire :data_bank_w, width: 5
  wire :data_batch_w, width: 6
  wire :datain_c_cnt_inc, width: 11
  wire :datain_c_cnt_reg_en
  wire :datain_c_cnt_w, width: 11
  wire :datain_channel_cmp_w, width: 11
  wire :datain_h_cnt_inc, width: 14
  wire :datain_h_cnt_reg_en
  wire :datain_h_cnt_st, width: 14
  wire :datain_h_cnt_w, width: 14
  wire :datain_h_cur, width: 14
  wire :datain_h_ori_reg_en
  wire :datain_height_cmp_w, width: 13
  wire :datain_w_cnt_inc, width: 14
  wire :datain_w_cnt_reg_en
  wire :datain_w_cnt_st, width: 14
  wire :datain_w_cnt_w, width: 14
  wire :datain_w_cur, width: 14
  wire :datain_w_ori_reg_en
  wire :datain_width_cmp_w, width: 13
  wire :datain_width_w, width: 14
  wire :dataout_w_add, width: 3
  wire :dataout_w_cnt_inc, width: 13
  wire :dataout_w_cnt_reg_en
  wire :dataout_w_cnt_w, width: 13
  wire :dataout_w_init, width: 13
  wire :dataout_w_ori_reg_en
  wire :dataout_width_cmp_w, width: 13
  wire :dbg_csc_dat, width: 64
  wire :dbg_csc_dat_0, width: 8
  wire :dbg_csc_dat_1, width: 8
  wire :dbg_csc_dat_2, width: 8
  wire :dbg_csc_dat_3, width: 8
  wire :dbg_csc_dat_4, width: 8
  wire :dbg_csc_dat_5, width: 8
  wire :dbg_csc_dat_6, width: 8
  wire :dbg_csc_dat_7, width: 8
  wire :dl_block_end
  wire :dl_channel_end
  wire :dl_channel_size, width: 7
  wire :dl_cur_sub_h, width: 2
  wire :dl_dat_release
  wire :dl_group_end
  wire :dl_h_offset, width: 5
  wire :dl_h_offset_ext, width: 10
  wire :dl_in_pd, width: 31
  wire :dl_in_pd_d0, width: 31
  wire :dl_in_pvld
  wire :dl_in_pvld_d0
  wire :dl_layer_end
  wire :dl_pd, width: 31
  wire :dl_pd_d0, width: 31
  wire :dl_pvld
  wire :dl_pvld_d0
  wire :dl_stripe_length, width: 7
  wire :dl_w_offset, width: 5
  wire :dl_w_offset_ext, width: 10
  wire :entries_batch_w, width: 15
  wire :entries_single_w, width: 15
  wire :entries_w, width: 15
  wire :h_bias_0_stride_w, width: 14
  wire :h_bias_0_w, width: 14
  wire :h_bias_1_stride_w, width: 14
  wire :h_bias_1_w, width: 14
  wire :h_bias_2_w, width: 14
  wire :h_bias_3_w, width: 14
  wire :h_bias_d1, width: 14
  wire :h_bias_reg_en, width: 2
  wire :h_offset_slice_w, width: 14
  wire :is_batch_end
  wire :is_conv
  wire :is_dat_entry_end_wrap
  wire :is_dat_entry_st_wrap
  wire :is_dat_req_addr_wrap
  wire :is_img
  wire :is_last_channel
  wire :is_pixel
  wire :is_running_first
  wire :is_sg_done
  wire :is_sg_idle
  wire :is_sg_running
  wire :is_stripe_end
  wire :is_stripe_equal
  wire :is_sub_h_end
  wire :is_w_end
  wire :is_w_end_ahead
  wire :is_winograd
  wire :layer_st
  wire :mon_batch_cnt_w
  wire :mon_c_bias_w
  wire :mon_dat_entry_avl_w
  wire :mon_dat_entry_end_inc_wrap
  wire :mon_dat_entry_st_inc_wrap
  wire :mon_dat_out_pra_vld, width: 4
  wire :mon_dat_req_addr_wrap, width: 2
  wire :mon_dat_rsp_l0_sft, width: 64
  wire :mon_dat_rsp_l1_sft, width: 64
  wire :mon_dat_rsp_l2_sft, width: 64
  wire :mon_dat_rsp_l3_sft, width: 64
  wire :mon_dat_rsp_pra_rdy, width: 4
  wire :mon_dat_slice_avl_w
  wire :mon_data_bank_w
  wire :mon_datain_c_cnt_inc
  wire :mon_datain_h_cnt_inc
  wire :mon_datain_h_cur
  wire :mon_datain_w_cnt_inc
  wire :mon_datain_w_cur
  wire :mon_dataout_w_cnt_inc
  wire :mon_entries_batch_w, width: 6
  wire :mon_entries_single_w
  wire :mon_entries_w
  wire :mon_h_bias_0_stride_w, width: 6
  wire :mon_h_bias_0_w, width: 14
  wire :mon_h_bias_1_stride_w, width: 13
  wire :mon_h_bias_1_w, width: 5
  wire :mon_h_bias_2_w, width: 5
  wire :mon_h_bias_3_w, width: 2
  wire :mon_h_bias_d1
  wire :mon_pixel_w_cnt_w
  wire :mon_pixel_x_init_w, width: 2
  wire :mon_rls_slices_w
  wire :mon_rsp_sft_cnt_l0_w
  wire :mon_rsp_sft_cnt_l1_w
  wire :mon_rsp_sft_cnt_l2_w
  wire :mon_rsp_sft_cnt_l3_w
  wire :mon_slice_entries_w, width: 14
  wire :mon_slice_left_w, width: 2
  wire :mon_stripe_cnt_inc
  wire :mon_sub_h_total_w, width: 3
  wire :pixel_ch_ori_reg_en
  wire :pixel_ch_stride_w, width: 12
  wire :pixel_force_clr
  wire :pixel_force_fetch
  wire :pixel_w_cnt_reg_en
  wire :pixel_w_cnt_w, width: 16
  wire :pixel_w_cur, width: 15
  wire :pixel_w_ori_reg_en
  wire :pixel_x_add_w, width: 8
  wire :pixel_x_byte_stride_w, width: 7
  wire :pixel_x_cnt_add, width: 7
  wire :pixel_x_init_offset_w, width: 7
  wire :pixel_x_init_w, width: 6
  wire :pixel_x_stride_w, width: 6
  wire :pra_precision_0, width: 2
  wire :pra_precision_1, width: 2
  wire :pra_precision_2, width: 2
  wire :pra_precision_3, width: 2
  wire :pra_truncate_0, width: 2
  wire :pra_truncate_1, width: 2
  wire :pra_truncate_2, width: 2
  wire :pra_truncate_3, width: 2
  wire :pra_truncate_w, width: 2
  wire :reuse_rls
  wire :rls_slices_w, width: 14
  wire :rsp_sft_cnt_l0_en
  wire :rsp_sft_cnt_l0_inc, width: 8
  wire :rsp_sft_cnt_l0_ori_en
  wire :rsp_sft_cnt_l0_sub, width: 8
  wire :rsp_sft_cnt_l0_w, width: 8
  wire :rsp_sft_cnt_l1_en
  wire :rsp_sft_cnt_l1_inc, width: 8
  wire :rsp_sft_cnt_l1_ori_en
  wire :rsp_sft_cnt_l1_sub, width: 8
  wire :rsp_sft_cnt_l1_w, width: 8
  wire :rsp_sft_cnt_l2_en
  wire :rsp_sft_cnt_l2_inc, width: 8
  wire :rsp_sft_cnt_l2_ori_en
  wire :rsp_sft_cnt_l2_sub, width: 8
  wire :rsp_sft_cnt_l2_w, width: 8
  wire :rsp_sft_cnt_l3_en
  wire :rsp_sft_cnt_l3_inc, width: 8
  wire :rsp_sft_cnt_l3_ori_en
  wire :rsp_sft_cnt_l3_sub, width: 8
  wire :rsp_sft_cnt_l3_w, width: 8
  wire :rsp_sft_l1_sel_1
  wire :rsp_sft_l1_sel_2
  wire :rsp_sft_l1_sel_3
  wire :rsp_sft_l2_sel_1
  wire :rsp_sft_l2_sel_2
  wire :rsp_sft_l2_sel_3
  wire :rsp_sft_l3_sel_1
  wire :rsp_sft_l3_sel_2
  wire :rsp_sft_l3_sel_3
  wire :sc2buf_dat_rd_en_w
  wire :sc2cdma_dat_entries_w, width: 15
  wire :sc2cdma_dat_slices_w, width: 14
  wire :sc2mac_dat_pd_w, width: 9
  wire :slcg_wg_en_w
  wire :slice_entries_w, width: 15
  wire :slice_left_w, width: 14
  wire :slices_oprand, width: 14
  wire :stripe_cnt_inc, width: 7
  wire :stripe_cnt_reg_en
  wire :stripe_cnt_w, width: 7
  wire :sub_h_cmp_w, width: 3
  wire :sub_h_cnt_inc, width: 3
  wire :sub_h_cnt_reg_en
  wire :sub_h_cnt_w, width: 2
  wire :sub_h_total_w, width: 3
  wire :sub_rls
  wire :w_bias_int8, width: 15
  wire :w_bias_reg_en
  wire :w_bias_w, width: 14
  wire :x_dilate_w, width: 6
  wire :y_dilate_w, width: 6
  wire :dl_in_pvld_d1
  wire :dl_in_pd_d1, width: 31
  wire :dl_in_pvld_d2
  wire :dl_in_pd_d2, width: 31
  wire :dl_in_pvld_d3
  wire :dl_in_pd_d3, width: 31
  wire :dl_in_pvld_d4
  wire :dl_in_pd_d4, width: 31
  wire :dl_in_pvld_d5
  wire :dl_in_pd_d5, width: 31
  wire :total_channel_op, width: 13
  wire :channel_op_cnt, width: 13
  wire :mon_channel_op_cnt_nxt
  wire :channel_op_cnt_nxt, width: 13
  wire :next_is_last_channel
  wire :dat_req_addr_minus1, width: 14
  wire :mon_dat_req_addr_minus1
  wire :is_dat_req_addr_minus1_wrap
  wire :dat_req_addr_minus1_wrap, width: 14
  wire :dat_req_addr_minus1_real, width: 14
  wire :sc2buf_dat_rd_shift_w, width: 7
  wire :mon_sc2buf_dat_rd_shift_w
  wire :sc2buf_dat_rd_next1_en_w
  wire :dat_req_addr_last_plus1, width: 14
  wire :dat_req_addr_last_plus1_real, width: 14
  wire :is_dat_req_addr_last_plus1_wrap
  wire :dat_req_addr_last_plus1_wrap, width: 14
  wire :mon_dat_req_addr_last_plus1_wrap
  wire :pixel_w_cnt_plus1, width: 4
  wire :stripe_begin_disable_jump_w
  wire :stripe_begin_disable_jump
  wire :pixel_w_cnt_plus1_d1, width: 4
  wire :sc2buf_dat_rd_addr_w, width: 14
  wire :sc2buf_dat_rd_next1_addr_w, width: 14
  wire :dat_rsp_pipe_pvld_d1
  wire :dat_rsp_pipe_pd_d1, width: 29
  wire :dat_rsp_exec_pvld_d1
  wire :dat_rsp_exec_dummy_d1
  wire :dat_rsp_exec_sub_h_d1, width: 2
  wire :dat_rsp_pipe_pvld_d2
  wire :dat_rsp_pipe_pd_d2, width: 29
  wire :dat_rsp_exec_pvld_d2
  wire :dat_rsp_exec_dummy_d2
  wire :dat_rsp_exec_sub_h_d2, width: 2
  wire :dat_rsp_pipe_pvld_d3
  wire :dat_rsp_pipe_pd_d3, width: 29
  wire :dat_rsp_exec_pvld_d3
  wire :dat_rsp_exec_dummy_d3
  wire :dat_rsp_exec_sub_h_d3, width: 2
  wire :dat_rsp_pipe_pvld_d4
  wire :dat_rsp_pipe_pd_d4, width: 29
  wire :dat_rsp_exec_pvld_d4
  wire :dat_rsp_exec_dummy_d4
  wire :dat_rsp_exec_sub_h_d4, width: 2
  wire :dat_rsp_pipe_pvld_d5
  wire :dat_rsp_pipe_pd_d5, width: 29
  wire :dat_rsp_exec_pvld_d5
  wire :dat_rsp_exec_dummy_d5
  wire :dat_rsp_exec_sub_h_d5, width: 2
  wire :dat_rsp_pipe_pvld_d6
  wire :dat_rsp_pipe_pd_d6, width: 29
  wire :dat_rsp_exec_pvld_d6
  wire :dat_rsp_exec_dummy_d6
  wire :dat_rsp_exec_sub_h_d6, width: 2
  wire :dat_rsp_sft_d1_en
  wire :dat_rsp_sft_d2_en
  wire :dat_rsp_sft_d3_en
  wire :dat_out_pvld_l1
  wire :dat_out_flag_l1, width: 9
  wire :dat_out_pvld_l2
  wire :dat_out_flag_l2, width: 9
  wire :dat_out_pvld_l3
  wire :dat_out_flag_l3, width: 9
  wire :dat_out_pvld_l4
  wire :dat_out_flag_l4, width: 9
  wire :dat_out_pvld_l5
  wire :dat_out_flag_l5, width: 9
  wire :dl_out_data0, width: 8
  wire :dl_out_data1, width: 8
  wire :dl_out_data2, width: 8
  wire :dl_out_data3, width: 8
  wire :dl_out_data4, width: 8
  wire :dl_out_data5, width: 8
  wire :dl_out_data6, width: 8
  wire :dl_out_data7, width: 8
  wire :h_offset_slice_w_11_0, width: 12
  wire :h_bias_reg_en_1_1

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_sg_running_d1: 0 } do
    is_sg_running_d1 <= is_sg_running
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { layer_st_d1: 0 } do
    layer_st_d1 <= layer_st
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_winograd_d1: 0 } do
    is_winograd_d1 <= case_expr(layer_st, {
      1 => is_winograd.replicate(22),
      0 => is_winograd_d1
    }, default: lit(0, width: 22), width: 22)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_img_d1: 0 } do
    is_img_d1 <= case_expr(layer_st, {
      1 => is_img.replicate(34),
      0 => is_img_d1
    }, default: lit(0, width: 34), width: 34)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_bank: 0 } do
    data_bank <= case_expr(layer_st, {
      1 => data_bank_w,
      0 => data_bank
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datain_width: 0 } do
    datain_width <= case_expr(layer_st, {
      1 => datain_width_w,
      0 => datain_width
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datain_width_cmp: 0 } do
    datain_width_cmp <= case_expr(layer_st, {
      1 => datain_width_cmp_w,
      0 => datain_width_cmp
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datain_height_cmp: 0 } do
    datain_height_cmp <= case_expr(layer_st, {
      1 => datain_height_cmp_w,
      0 => datain_height_cmp
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datain_channel_cmp: 0 } do
    datain_channel_cmp <= case_expr(layer_st, {
      1 => datain_channel_cmp_w,
      0 => datain_channel_cmp
    }, default: lit(0, width: 11), width: 11)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g0: 1 } do
    sub_h_total_g0 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g0
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g1: 1 } do
    sub_h_total_g1 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g1
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g2: 1 } do
    sub_h_total_g2 <= case_expr(layer_st, {
      1 => sub_h_total_w[2..1],
      0 => sub_h_total_g2
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g3: 1 } do
    sub_h_total_g3 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g3
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g4: 1 } do
    sub_h_total_g4 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g4
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g5: 1 } do
    sub_h_total_g5 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g5
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g6: 1 } do
    sub_h_total_g6 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g6
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g7: 1 } do
    sub_h_total_g7 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g7
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g8: 1 } do
    sub_h_total_g8 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g8
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g9: 1 } do
    sub_h_total_g9 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g9
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g10: 1 } do
    sub_h_total_g10 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g10
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total_g11: 1 } do
    sub_h_total_g11 <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total_g11
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_cmp_g0: 1 } do
    sub_h_cmp_g0 <= case_expr(layer_st, {
      1 => sub_h_cmp_w,
      0 => sub_h_cmp_g0
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_cmp_g1: 1 } do
    sub_h_cmp_g1 <= case_expr(layer_st, {
      1 => sub_h_cmp_w,
      0 => sub_h_cmp_g1
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { conv_x_stride: 0 } do
    conv_x_stride <= case_expr(layer_st, {
      1 => conv_x_stride_w,
      0 => conv_x_stride
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { conv_y_stride: 0 } do
    conv_y_stride <= case_expr(layer_st, {
      1 => conv_y_stride_w,
      0 => conv_y_stride
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_x_stride_odd: 0 } do
    pixel_x_stride_odd <= case_expr(layer_st, {
      1 => pixel_x_stride_w[0],
      0 => pixel_x_stride_odd
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_batch: 0 } do
    data_batch <= case_expr(layer_st, {
      1 => data_batch_w,
      0 => data_batch
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { batch_cmp: 0 } do
    batch_cmp <= case_expr(layer_st, {
      1 => batch_cmp_w,
      0 => batch_cmp
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_x_init: 0 } do
    pixel_x_init <= case_expr(layer_st, {
      1 => pixel_x_init_w,
      0 => pixel_x_init
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_x_init_offset: 0 } do
    pixel_x_init_offset <= case_expr(layer_st, {
      1 => pixel_x_init_offset_w,
      0 => pixel_x_init_offset
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_x_add: 0 } do
    pixel_x_add <= case_expr(layer_st, {
      1 => pixel_x_add_w[6..0],
      0 => pixel_x_add
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_x_byte_stride: 0 } do
    pixel_x_byte_stride <= case_expr(layer_st, {
      1 => pixel_x_byte_stride_w,
      0 => pixel_x_byte_stride
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_ch_stride: 0 } do
    pixel_ch_stride <= case_expr(layer_st, {
      1 => pixel_ch_stride_w,
      0 => pixel_ch_stride
    }, default: lit(0, width: 12), width: 12)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { x_dilate: 0 } do
    x_dilate <= case_expr(layer_st, {
      1 => x_dilate_w,
      0 => x_dilate
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { y_dilate: 0 } do
    y_dilate <= case_expr(layer_st, {
      1 => y_dilate_w,
      0 => y_dilate
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pad_value: 0 } do
    pad_value <= case_expr(layer_st, {
      1 => reg2dp_pad_value,
      0 => pad_value
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { entries: 0 } do
    entries <= case_expr(layer_st, {
      1 => entries_w,
      0 => entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { entries_batch: 0 } do
    entries_batch <= case_expr(layer_st, {
      1 => entries_batch_w,
      0 => entries_batch
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { entries_cmp: 0 } do
    entries_cmp <= case_expr(layer_st, {
      1 => cat(lit(0, width: 1), reg2dp_entries),
      0 => entries_cmp
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { h_offset_slice: 0 } do
    h_offset_slice <= case_expr(layer_st, {
      1 => h_offset_slice_w,
      0 => h_offset_slice
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { h_bias_0_stride: 0 } do
    h_bias_0_stride <= case_expr(layer_st_d1, {
      1 => h_bias_0_stride_w,
      0 => h_bias_0_stride
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { h_bias_1_stride: 0 } do
    h_bias_1_stride <= case_expr(layer_st_d1, {
      1 => h_bias_1_stride_w,
      0 => h_bias_1_stride
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { h_bias_2_stride: 0 } do
    h_bias_2_stride <= case_expr(layer_st_d1, {
      1 => entries[13..0],
      0 => h_bias_2_stride
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { h_bias_3_stride: 0 } do
    h_bias_3_stride <= case_expr(layer_st_d1, {
      1 => entries[13..0],
      0 => h_bias_3_stride
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rls_slices: 0 } do
    rls_slices <= case_expr(layer_st, {
      1 => rls_slices_w,
      0 => rls_slices
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rls_entries: 0 } do
    rls_entries <= case_expr(layer_st_d1, {
      1 => slice_entries_w,
      0 => rls_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slice_left: 0 } do
    slice_left <= case_expr(layer_st, {
      1 => slice_left_w,
      0 => slice_left
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_slices: 0 } do
    last_slices <= case_expr(is_sg_done, {
      1 => slice_left,
      0 => last_slices
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_entries: 0 } do
    last_entries <= case_expr(is_sg_done, {
      1 => slice_entries_w,
      0 => last_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dataout_width_cmp: 0 } do
    dataout_width_cmp <= case_expr(layer_st, {
      1 => dataout_width_cmp_w,
      0 => dataout_width_cmp
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pra_truncate: 0 } do
    pra_truncate <= case_expr(layer_st, {
      1 => pra_truncate_w.replicate(4),
      0 => pra_truncate
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pra_precision: 0 } do
    pra_precision <= case_expr(layer_st, {
      1 => reg2dp_proc_precision.replicate(4),
      0 => pra_precision
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_wg_en_d1: 0 } do
    slcg_wg_en_d1 <= slcg_wg_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_wg_en_d2: 0 } do
    slcg_wg_en_d2 <= slcg_wg_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_wg_en_d3: 0 } do
    slcg_wg_en_d3 <= slcg_wg_en_d2
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slice_avl: 0 } do
    dat_slice_avl <= case_expr(((cdma2sc_dat_updt | dat_rls) | cbuf_reset), {
      1 => dat_slice_avl_w,
      0 => dat_slice_avl
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entry_avl: 0 } do
    dat_entry_avl <= case_expr(((cdma2sc_dat_updt | dat_rls) | cbuf_reset), {
      1 => dat_entry_avl_w,
      0 => dat_entry_avl
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entry_st: 0 } do
    dat_entry_st <= case_expr((cbuf_reset | dat_rls), {
      1 => dat_entry_st_w,
      0 => dat_entry_st
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entry_end: 0 } do
    dat_entry_end <= case_expr((cbuf_reset | cdma2sc_dat_updt), {
      1 => dat_entry_end_w,
      0 => dat_entry_end
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2cdma_dat_updt: 0 } do
    sc2cdma_dat_updt <= dat_rls
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2cdma_dat_slices: 0 } do
    sc2cdma_dat_slices <= case_expr(dat_rls, {
      1 => sc2cdma_dat_slices_w,
      0 => sc2cdma_dat_slices
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2cdma_dat_entries: 0 } do
    sc2cdma_dat_entries <= case_expr(dat_rls, {
      1 => sc2cdma_dat_entries_w,
      0 => sc2cdma_dat_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_in_pvld_d1: 0 } do
    dl_in_pvld_d1 <= dl_in_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_in_pd_d1: 0 } do
    dl_in_pd_d1 <= case_expr(dl_in_pvld_d0, {
      1 => dl_in_pd_d0,
      0 => dl_in_pd_d1
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_in_pvld_d2: 0 } do
    dl_in_pvld_d2 <= dl_in_pvld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_in_pd_d2: 0 } do
    dl_in_pd_d2 <= case_expr(dl_in_pvld_d1, {
      1 => dl_in_pd_d1,
      0 => dl_in_pd_d2
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_in_pvld_d3: 0 } do
    dl_in_pvld_d3 <= dl_in_pvld_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_in_pd_d3: 0 } do
    dl_in_pd_d3 <= case_expr(dl_in_pvld_d2, {
      1 => dl_in_pd_d2,
      0 => dl_in_pd_d3
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_in_pvld_d4: 0 } do
    dl_in_pvld_d4 <= dl_in_pvld_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_in_pd_d4: 0 } do
    dl_in_pd_d4 <= case_expr(dl_in_pvld_d3, {
      1 => dl_in_pd_d3,
      0 => dl_in_pd_d4
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_in_pvld_d5: 0 } do
    dl_in_pvld_d5 <= dl_in_pvld_d4
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_in_pd_d5: 0 } do
    dl_in_pd_d5 <= case_expr(dl_in_pvld_d4, {
      1 => dl_in_pd_d4,
      0 => dl_in_pd_d5
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_pvld_d1: 0 } do
    dl_pvld_d1 <= dl_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_pd_d1: 0 } do
    dl_pd_d1 <= case_expr(dl_pvld_d0, {
      1 => dl_pd_d0,
      0 => dl_pd_d1
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_pvld_d2: 0 } do
    dl_pvld_d2 <= dl_pvld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_pd_d2: 0 } do
    dl_pd_d2 <= case_expr(dl_pvld_d1, {
      1 => dl_pd_d1,
      0 => dl_pd_d2
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_pvld_d3: 0 } do
    dl_pvld_d3 <= dl_pvld_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_pd_d3: 0 } do
    dl_pd_d3 <= case_expr(dl_pvld_d2, {
      1 => dl_pd_d2,
      0 => dl_pd_d3
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_pvld_d4: 0 } do
    dl_pvld_d4 <= dl_pvld_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_pd_d4: 0 } do
    dl_pd_d4 <= case_expr(dl_pvld_d3, {
      1 => dl_pd_d3,
      0 => dl_pd_d4
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { batch_cnt: 0 } do
    batch_cnt <= case_expr((layer_st | dat_exec_valid), {
      1 => batch_cnt_w,
      0 => batch_cnt
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_cnt: 0 } do
    sub_h_cnt <= case_expr(sub_h_cnt_reg_en, {
      1 => sub_h_cnt_w,
      0 => sub_h_cnt
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stripe_cnt: 0 } do
    stripe_cnt <= case_expr(stripe_cnt_reg_en, {
      1 => stripe_cnt_w,
      0 => stripe_cnt
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pipe_local_valid: 0 } do
    dat_pipe_local_valid <= dat_pipe_local_valid_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pipe_valid_d1: 0 } do
    dat_pipe_valid_d1 <= dat_pipe_valid
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_exec_valid_d1: 0 } do
    dat_exec_valid_d1 <= dat_exec_valid
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_bytes_d1: 0 } do
    dat_req_bytes_d1 <= case_expr(dat_exec_valid, {
      1 => dat_req_bytes,
      0 => dat_req_bytes_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dataout_w_cnt: 0 } do
    dataout_w_cnt <= case_expr(dataout_w_cnt_reg_en, {
      1 => dataout_w_cnt_w,
      0 => dataout_w_cnt
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dataout_w_ori: 0 } do
    dataout_w_ori <= case_expr(dataout_w_ori_reg_en, {
      1 => dataout_w_cnt_w,
      0 => dataout_w_ori
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datain_c_cnt: 0 } do
    datain_c_cnt <= case_expr(datain_c_cnt_reg_en, {
      1 => datain_c_cnt_w,
      0 => datain_c_cnt
    }, default: lit(0, width: 11), width: 11)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { channel_op_cnt: 2 } do
    channel_op_cnt <= channel_op_cnt_nxt
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datain_w_cnt: 0 } do
    datain_w_cnt <= case_expr(datain_w_cnt_reg_en, {
      1 => datain_w_cnt_w,
      0 => datain_w_cnt
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datain_w_ori: 0 } do
    datain_w_ori <= case_expr(datain_w_ori_reg_en, {
      1 => datain_w_cnt_w,
      0 => datain_w_ori
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_w_cnt: 0 } do
    pixel_w_cnt <= case_expr(pixel_w_cnt_reg_en, {
      1 => pixel_w_cnt_w,
      0 => pixel_w_cnt
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_w_ori: 0 } do
    pixel_w_ori <= case_expr(pixel_w_ori_reg_en, {
      1 => pixel_w_cnt_w,
      0 => pixel_w_ori
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_w_ch_ori: 0 } do
    pixel_w_ch_ori <= case_expr(pixel_ch_ori_reg_en, {
      1 => pixel_w_cnt_w,
      0 => pixel_w_ch_ori
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datain_h_cnt: 0 } do
    datain_h_cnt <= case_expr(datain_h_cnt_reg_en, {
      1 => datain_h_cnt_w,
      0 => datain_h_cnt
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { datain_h_ori: 0 } do
    datain_h_ori <= case_expr(datain_h_ori_reg_en, {
      1 => datain_h_cnt_w,
      0 => datain_h_ori
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_valid_d1: 0 } do
    dat_req_valid_d1 <= dat_req_valid
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_w_d1: 0 } do
    dat_req_sub_w_d1 <= case_expr(dat_exec_valid, {
      1 => dat_req_sub_w_w,
      0 => dat_req_sub_w_d1
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_h_d1: 0 } do
    dat_req_sub_h_d1 <= case_expr(dat_exec_valid, {
      1 => sub_h_cnt,
      0 => dat_req_sub_h_d1
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_c_d1: 0 } do
    dat_req_sub_c_d1 <= case_expr(dat_exec_valid, {
      1 => dat_req_sub_c_w,
      0 => dat_req_sub_c_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_ch_end_d1: 0 } do
    dat_req_ch_end_d1 <= case_expr(dat_exec_valid, {
      1 => is_last_channel,
      0 => dat_req_ch_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_dummy_d1: 0 } do
    dat_req_dummy_d1 <= case_expr(dat_exec_valid, {
      1 => dat_req_dummy,
      0 => dat_req_dummy_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_cur_sub_h_d1: 0 } do
    dat_req_cur_sub_h_d1 <= case_expr(dat_exec_valid, {
      1 => dl_cur_sub_h,
      0 => dat_req_cur_sub_h_d1
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_w_st_d1: 0 } do
    dat_req_sub_w_st_d1 <= case_expr(dat_req_sub_w_st_en, {
      1 => dat_req_stripe_st,
      0 => dat_req_sub_w_st_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_flag_d1: 0 } do
    dat_req_flag_d1 <= case_expr(dat_exec_valid, {
      1 => dat_req_flag_w,
      0 => dat_req_flag_d1
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_rls_d1: 0 } do
    dat_req_rls_d1 <= case_expr(dat_exec_valid, {
      1 => ((dl_dat_release & is_stripe_equal) & dat_pipe_valid),
      0 => dat_req_rls_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_force_fetch_d1: 0 } do
    pixel_force_fetch_d1 <= case_expr(dat_exec_valid, {
      1 => pixel_force_fetch,
      0 => pixel_force_fetch_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_force_clr_d1: 0 } do
    pixel_force_clr_d1 <= case_expr(dat_exec_valid, {
      1 => pixel_force_clr,
      0 => pixel_force_clr_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { c_bias: 0 } do
    c_bias <= case_expr(c_bias_reg_en, {
      1 => c_bias_w,
      0 => c_bias
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { c_bias_d1: 0 } do
    c_bias_d1 <= case_expr(c_bias_d1_reg_en, {
      1 => c_bias,
      0 => c_bias_d1
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { h_bias_0_d1: 0 } do
    h_bias_0_d1 <= case_expr(dat_exec_valid, {
      1 => h_bias_0_w,
      0 => h_bias_0_d1
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { h_bias_1_d1: 0 } do
    h_bias_1_d1 <= case_expr(dat_exec_valid, {
      1 => h_bias_1_w,
      0 => h_bias_1_d1
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { h_bias_2_d1: 0 } do
    h_bias_2_d1 <= case_expr(dat_exec_valid, {
      1 => h_bias_2_w,
      0 => h_bias_2_d1
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { h_bias_3_d1: 0 } do
    h_bias_3_d1 <= case_expr(h_bias_reg_en_1_1, {
      1 => h_bias_3_w,
      0 => h_bias_3_d1
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { w_bias_d1: 0 } do
    w_bias_d1 <= case_expr(w_bias_reg_en, {
      1 => w_bias_w,
      0 => w_bias_d1
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stripe_begin_disable_jump: 0 } do
    stripe_begin_disable_jump <= stripe_begin_disable_jump_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_w_cnt_plus1_d1: 0 } do
    pixel_w_cnt_plus1_d1 <= pixel_w_cnt_plus1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2buf_dat_rd_next1_en: 0 } do
    sc2buf_dat_rd_next1_en <= sc2buf_dat_rd_next1_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2buf_dat_rd_shift: 0 } do
    sc2buf_dat_rd_shift <= sc2buf_dat_rd_shift_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_h_0_addr: 0x3fff } do
    dat_req_sub_h_0_addr <= case_expr(dat_req_sub_h_0_addr_en, {
      1 => dat_req_addr_w,
      0 => dat_req_sub_h_0_addr
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_h_1_addr: 0x3fff } do
    dat_req_sub_h_1_addr <= case_expr(dat_req_sub_h_1_addr_en, {
      1 => dat_req_addr_w,
      0 => dat_req_sub_h_1_addr
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_h_2_addr: 0x3fff } do
    dat_req_sub_h_2_addr <= case_expr(dat_req_sub_h_2_addr_en, {
      1 => dat_req_addr_w,
      0 => dat_req_sub_h_2_addr
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_h_3_addr: 0x3fff } do
    dat_req_sub_h_3_addr <= case_expr(dat_req_sub_h_3_addr_en, {
      1 => dat_req_addr_w,
      0 => dat_req_sub_h_3_addr
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2buf_dat_rd_en: 0 } do
    sc2buf_dat_rd_en <= sc2buf_dat_rd_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2buf_dat_rd_addr: 0x3fff } do
    sc2buf_dat_rd_addr <= case_expr((layer_st | sc2buf_dat_rd_en_w), {
      1 => sc2buf_dat_rd_addr_w,
      0 => sc2buf_dat_rd_addr
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2buf_dat_rd_next1_addr: 0x3fff } do
    sc2buf_dat_rd_next1_addr <= case_expr((layer_st | sc2buf_dat_rd_en_w), {
      1 => sc2buf_dat_rd_next1_addr_w,
      0 => sc2buf_dat_rd_next1_addr
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pipe_valid_d2: 0 } do
    dat_pipe_valid_d2 <= dat_pipe_valid_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_exec_valid_d2: 0 } do
    dat_exec_valid_d2 <= dat_exec_valid_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_w_d2: 0 } do
    dat_req_sub_w_d2 <= case_expr(dat_exec_valid_d1, {
      1 => dat_req_sub_w_d1,
      0 => dat_req_sub_w_d2
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_h_d2: 0 } do
    dat_req_sub_h_d2 <= case_expr(dat_exec_valid_d1, {
      1 => dat_req_sub_h_d1,
      0 => dat_req_sub_h_d2
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_c_d2: 0 } do
    dat_req_sub_c_d2 <= case_expr(dat_exec_valid_d1, {
      1 => dat_req_sub_c_d1,
      0 => dat_req_sub_c_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_ch_end_d2: 0 } do
    dat_req_ch_end_d2 <= case_expr(dat_exec_valid_d1, {
      1 => dat_req_ch_end_d1,
      0 => dat_req_ch_end_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_bytes_d2: 0 } do
    dat_req_bytes_d2 <= case_expr(dat_exec_valid_d1, {
      1 => dat_req_bytes_d1,
      0 => dat_req_bytes_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_dummy_d2: 0 } do
    dat_req_dummy_d2 <= case_expr(dat_exec_valid_d1, {
      1 => dat_req_dummy_d1,
      0 => dat_req_dummy_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_cur_sub_h_d2: 0 } do
    dat_req_cur_sub_h_d2 <= case_expr(dat_exec_valid_d1, {
      1 => dat_req_cur_sub_h_d1,
      0 => dat_req_cur_sub_h_d2
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_sub_w_st_d2: 0 } do
    dat_req_sub_w_st_d2 <= case_expr(dat_exec_valid_d1, {
      1 => dat_req_sub_w_st_d1,
      0 => dat_req_sub_w_st_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_rls_d2: 0 } do
    dat_req_rls_d2 <= case_expr(dat_exec_valid_d1, {
      1 => dat_req_rls_d1,
      0 => dat_req_rls_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_req_flag_d2: 0 } do
    dat_req_flag_d2 <= case_expr(dat_exec_valid_d1, {
      1 => dat_req_flag_d1,
      0 => dat_req_flag_d2
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pvld_d1: 0 } do
    dat_rsp_pipe_pvld_d1 <= dat_rsp_pipe_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pd_d1: 0 } do
    dat_rsp_pipe_pd_d1 <= case_expr(dat_rsp_pipe_pvld_d0, {
      1 => dat_rsp_pipe_pd_d0,
      0 => dat_rsp_pipe_pd_d1
    }, default: lit(0, width: 29), width: 29)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_pvld_d1: 0 } do
    dat_rsp_exec_pvld_d1 <= dat_rsp_exec_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_dummy_d1: 0 } do
    dat_rsp_exec_dummy_d1 <= case_expr(dat_rsp_exec_pvld_d0, {
      1 => dat_rsp_exec_dummy_d0,
      0 => dat_rsp_exec_dummy_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_sub_h_d1: 0 } do
    dat_rsp_exec_sub_h_d1 <= case_expr(dat_rsp_exec_pvld_d0, {
      1 => dat_rsp_exec_sub_h_d0,
      0 => dat_rsp_exec_sub_h_d1
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pvld_d2: 0 } do
    dat_rsp_pipe_pvld_d2 <= dat_rsp_pipe_pvld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pd_d2: 0 } do
    dat_rsp_pipe_pd_d2 <= case_expr(dat_rsp_pipe_pvld_d1, {
      1 => dat_rsp_pipe_pd_d1,
      0 => dat_rsp_pipe_pd_d2
    }, default: lit(0, width: 29), width: 29)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_pvld_d2: 0 } do
    dat_rsp_exec_pvld_d2 <= dat_rsp_exec_pvld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_dummy_d2: 0 } do
    dat_rsp_exec_dummy_d2 <= case_expr(dat_rsp_exec_pvld_d1, {
      1 => dat_rsp_exec_dummy_d1,
      0 => dat_rsp_exec_dummy_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_sub_h_d2: 0 } do
    dat_rsp_exec_sub_h_d2 <= case_expr(dat_rsp_exec_pvld_d1, {
      1 => dat_rsp_exec_sub_h_d1,
      0 => dat_rsp_exec_sub_h_d2
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pvld_d3: 0 } do
    dat_rsp_pipe_pvld_d3 <= dat_rsp_pipe_pvld_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pd_d3: 0 } do
    dat_rsp_pipe_pd_d3 <= case_expr(dat_rsp_pipe_pvld_d2, {
      1 => dat_rsp_pipe_pd_d2,
      0 => dat_rsp_pipe_pd_d3
    }, default: lit(0, width: 29), width: 29)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_pvld_d3: 0 } do
    dat_rsp_exec_pvld_d3 <= dat_rsp_exec_pvld_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_dummy_d3: 0 } do
    dat_rsp_exec_dummy_d3 <= case_expr(dat_rsp_exec_pvld_d2, {
      1 => dat_rsp_exec_dummy_d2,
      0 => dat_rsp_exec_dummy_d3
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_sub_h_d3: 0 } do
    dat_rsp_exec_sub_h_d3 <= case_expr(dat_rsp_exec_pvld_d2, {
      1 => dat_rsp_exec_sub_h_d2,
      0 => dat_rsp_exec_sub_h_d3
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pvld_d4: 0 } do
    dat_rsp_pipe_pvld_d4 <= dat_rsp_pipe_pvld_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pd_d4: 0 } do
    dat_rsp_pipe_pd_d4 <= case_expr(dat_rsp_pipe_pvld_d3, {
      1 => dat_rsp_pipe_pd_d3,
      0 => dat_rsp_pipe_pd_d4
    }, default: lit(0, width: 29), width: 29)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_pvld_d4: 0 } do
    dat_rsp_exec_pvld_d4 <= dat_rsp_exec_pvld_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_dummy_d4: 0 } do
    dat_rsp_exec_dummy_d4 <= case_expr(dat_rsp_exec_pvld_d3, {
      1 => dat_rsp_exec_dummy_d3,
      0 => dat_rsp_exec_dummy_d4
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_sub_h_d4: 0 } do
    dat_rsp_exec_sub_h_d4 <= case_expr(dat_rsp_exec_pvld_d3, {
      1 => dat_rsp_exec_sub_h_d3,
      0 => dat_rsp_exec_sub_h_d4
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pvld_d5: 0 } do
    dat_rsp_pipe_pvld_d5 <= dat_rsp_pipe_pvld_d4
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pd_d5: 0 } do
    dat_rsp_pipe_pd_d5 <= case_expr(dat_rsp_pipe_pvld_d4, {
      1 => dat_rsp_pipe_pd_d4,
      0 => dat_rsp_pipe_pd_d5
    }, default: lit(0, width: 29), width: 29)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_pvld_d5: 0 } do
    dat_rsp_exec_pvld_d5 <= dat_rsp_exec_pvld_d4
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_dummy_d5: 0 } do
    dat_rsp_exec_dummy_d5 <= case_expr(dat_rsp_exec_pvld_d4, {
      1 => dat_rsp_exec_dummy_d4,
      0 => dat_rsp_exec_dummy_d5
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_sub_h_d5: 0 } do
    dat_rsp_exec_sub_h_d5 <= case_expr(dat_rsp_exec_pvld_d4, {
      1 => dat_rsp_exec_sub_h_d4,
      0 => dat_rsp_exec_sub_h_d5
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pvld_d6: 0 } do
    dat_rsp_pipe_pvld_d6 <= dat_rsp_pipe_pvld_d5
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pipe_pd_d6: 0 } do
    dat_rsp_pipe_pd_d6 <= case_expr(dat_rsp_pipe_pvld_d5, {
      1 => dat_rsp_pipe_pd_d5,
      0 => dat_rsp_pipe_pd_d6
    }, default: lit(0, width: 29), width: 29)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_pvld_d6: 0 } do
    dat_rsp_exec_pvld_d6 <= dat_rsp_exec_pvld_d5
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_dummy_d6: 0 } do
    dat_rsp_exec_dummy_d6 <= case_expr(dat_rsp_exec_pvld_d5, {
      1 => dat_rsp_exec_dummy_d5,
      0 => dat_rsp_exec_dummy_d6
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_exec_sub_h_d6: 0 } do
    dat_rsp_exec_sub_h_d6 <= case_expr(dat_rsp_exec_pvld_d5, {
      1 => dat_rsp_exec_sub_h_d5,
      0 => dat_rsp_exec_sub_h_d6
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_l0c0_dummy: 1 } do
    dat_l0c0_dummy <= dat_l0c0_dummy_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_l1c0_dummy: 1 } do
    dat_l1c0_dummy <= dat_l1c0_dummy_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_l2c0_dummy: 1 } do
    dat_l2c0_dummy <= dat_l2c0_dummy_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_l3c0_dummy: 1 } do
    dat_l3c0_dummy <= dat_l3c0_dummy_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_l0c1_dummy: 1 } do
    dat_l0c1_dummy <= dat_l0c1_dummy_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_l1c1_dummy: 1 } do
    dat_l1c1_dummy <= dat_l1c1_dummy_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_l2c1_dummy: 1 } do
    dat_l2c1_dummy <= dat_l2c1_dummy_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_l3c1_dummy: 1 } do
    dat_l3c1_dummy <= dat_l3c1_dummy_w
  end

  sequential clock: :nvdla_core_clk do
    dat_l0c0 <= case_expr(dat_l0c0_en, {
      1 => sc2buf_dat_rd_data,
      0 => dat_l0c0
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_l1c0 <= case_expr(dat_l1c0_en, {
      1 => sc2buf_dat_rd_data,
      0 => dat_l1c0
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_l2c0 <= case_expr(dat_l2c0_en, {
      1 => sc2buf_dat_rd_data,
      0 => dat_l2c0
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_l3c0 <= case_expr(dat_l3c0_en, {
      1 => sc2buf_dat_rd_data,
      0 => dat_l3c0
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_l0c1 <= case_expr(dat_l0c1_en, {
      1 => dat_l0c0,
      0 => dat_l0c1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_l1c1 <= case_expr(dat_l1c1_en, {
      1 => dat_l1c0,
      0 => dat_l1c1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_l2c1 <= case_expr(dat_l2c1_en, {
      1 => dat_l2c0,
      0 => dat_l2c1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_l3c1 <= case_expr(dat_l3c1_en, {
      1 => dat_l3c0,
      0 => dat_l3c1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pvld_d1: 0 } do
    dat_rsp_pvld_d1 <= dat_rsp_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pd_d1: 0 } do
    dat_rsp_pd_d1 <= case_expr(dat_rsp_pvld_d0, {
      1 => dat_rsp_pd_d0,
      0 => dat_rsp_pd_d1
    }, default: lit(0, width: 27), width: 27)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pvld_d2: 0 } do
    dat_rsp_pvld_d2 <= dat_rsp_pvld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pd_d2: 0 } do
    dat_rsp_pd_d2 <= case_expr(dat_rsp_pvld_d1, {
      1 => dat_rsp_pd_d1,
      0 => dat_rsp_pd_d2
    }, default: lit(0, width: 27), width: 27)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pvld_d3: 0 } do
    dat_rsp_pvld_d3 <= dat_rsp_pvld_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pd_d3: 0 } do
    dat_rsp_pd_d3 <= case_expr(dat_rsp_pvld_d2, {
      1 => dat_rsp_pd_d2,
      0 => dat_rsp_pd_d3
    }, default: lit(0, width: 27), width: 27)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pvld_d4: 0 } do
    dat_rsp_pvld_d4 <= dat_rsp_pvld_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rsp_pd_d4: 0 } do
    dat_rsp_pd_d4 <= case_expr(dat_rsp_pvld_d3, {
      1 => dat_rsp_pd_d3,
      0 => dat_rsp_pd_d4
    }, default: lit(0, width: 27), width: 27)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_sft_cnt_l0: 0 } do
    rsp_sft_cnt_l0 <= case_expr(rsp_sft_cnt_l0_en, {
      1 => rsp_sft_cnt_l0_w,
      0 => rsp_sft_cnt_l0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_sft_cnt_l1: 0 } do
    rsp_sft_cnt_l1 <= case_expr(rsp_sft_cnt_l1_en, {
      1 => rsp_sft_cnt_l1_w,
      0 => rsp_sft_cnt_l1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_sft_cnt_l2: 0 } do
    rsp_sft_cnt_l2 <= case_expr(rsp_sft_cnt_l2_en, {
      1 => rsp_sft_cnt_l2_w,
      0 => rsp_sft_cnt_l2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_sft_cnt_l3: 0 } do
    rsp_sft_cnt_l3 <= case_expr(rsp_sft_cnt_l3_en, {
      1 => rsp_sft_cnt_l3_w,
      0 => rsp_sft_cnt_l3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_sft_cnt_l0_ori: 0 } do
    rsp_sft_cnt_l0_ori <= case_expr(rsp_sft_cnt_l0_ori_en, {
      1 => rsp_sft_cnt_l0_w,
      0 => rsp_sft_cnt_l0_ori
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_sft_cnt_l1_ori: 0 } do
    rsp_sft_cnt_l1_ori <= case_expr(rsp_sft_cnt_l1_ori_en, {
      1 => rsp_sft_cnt_l1_w,
      0 => rsp_sft_cnt_l1_ori
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_sft_cnt_l2_ori: 0 } do
    rsp_sft_cnt_l2_ori <= case_expr(rsp_sft_cnt_l2_ori_en, {
      1 => rsp_sft_cnt_l2_w,
      0 => rsp_sft_cnt_l2_ori
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_sft_cnt_l3_ori: 0 } do
    rsp_sft_cnt_l3_ori <= case_expr(rsp_sft_cnt_l3_ori_en, {
      1 => rsp_sft_cnt_l3_w,
      0 => rsp_sft_cnt_l3_ori
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_rsp_l0_sft_d1 <= case_expr(dat_rsp_sft_d1_en, {
      1 => dat_rsp_l0_sft,
      0 => dat_rsp_l0_sft_d1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_rsp_l0_sft_d2 <= case_expr(dat_rsp_sft_d2_en, {
      1 => dat_rsp_l0_sft_d1,
      0 => dat_rsp_l0_sft_d2
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_rsp_l0_sft_d3 <= case_expr(dat_rsp_sft_d3_en, {
      1 => dat_rsp_l0_sft_d2,
      0 => dat_rsp_l0_sft_d3
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_rsp_l1_sft_d2 <= case_expr(dat_rsp_sft_d2_en, {
      1 => dat_rsp_l1_sft,
      0 => dat_rsp_l1_sft_d2
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_rsp_l1_sft_d3 <= case_expr(dat_rsp_sft_d3_en, {
      1 => dat_rsp_l1_sft_d2,
      0 => dat_rsp_l1_sft_d3
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    dat_rsp_l2_sft_d3 <= case_expr(dat_rsp_sft_d3_en, {
      1 => dat_rsp_l2_sft,
      0 => dat_rsp_l2_sft_d3
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_pvld_l1: 0 } do
    dat_out_pvld_l1 <= dat_out_pvld_l0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_flag_l1: 0 } do
    dat_out_flag_l1 <= case_expr(dat_out_pvld_l0, {
      1 => dat_out_flag_l0,
      0 => dat_out_flag_l1
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_pvld_l2: 0 } do
    dat_out_pvld_l2 <= dat_out_pvld_l1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_flag_l2: 0 } do
    dat_out_flag_l2 <= case_expr(dat_out_pvld_l1, {
      1 => dat_out_flag_l1,
      0 => dat_out_flag_l2
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_pvld_l3: 0 } do
    dat_out_pvld_l3 <= dat_out_pvld_l2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_flag_l3: 0 } do
    dat_out_flag_l3 <= case_expr(dat_out_pvld_l2, {
      1 => dat_out_flag_l2,
      0 => dat_out_flag_l3
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_pvld_l4: 0 } do
    dat_out_pvld_l4 <= dat_out_pvld_l3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_flag_l4: 0 } do
    dat_out_flag_l4 <= case_expr(dat_out_pvld_l3, {
      1 => dat_out_flag_l3,
      0 => dat_out_flag_l4
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_pvld_l5: 0 } do
    dat_out_pvld_l5 <= dat_out_pvld_l4
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_flag_l5: 0 } do
    dat_out_flag_l5 <= case_expr(dat_out_pvld_l4, {
      1 => dat_out_flag_l4,
      0 => dat_out_flag_l5
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_pvld: 0 } do
    dat_out_pvld <= dat_out_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_flag: 0 } do
    dat_out_flag <= case_expr(dat_out_pvld_w, {
      1 => dat_out_flag_w,
      0 => dat_out_flag
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_out_bypass_mask: 0 } do
    dat_out_bypass_mask <= case_expr(dat_out_bypass_p0_vld_w, {
      1 => dat_out_bypass_mask_w,
      0 => dat_out_bypass_mask
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_out_bypass_data_lane_0 <= case_expr((dat_out_bypass_p0_vld_w & dat_out_bypass_mask_w[0]), {
      1 => dat_out_bypass_data_w[7..0],
      0 => dat_out_bypass_data_lane_0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_out_bypass_data_lane_8 <= case_expr((dat_out_bypass_p0_vld_w & dat_out_bypass_mask_w[1]), {
      1 => dat_out_bypass_data_w[15..8],
      0 => dat_out_bypass_data_lane_8
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_out_bypass_data_lane_16 <= case_expr((dat_out_bypass_p0_vld_w & dat_out_bypass_mask_w[2]), {
      1 => dat_out_bypass_data_w[23..16],
      0 => dat_out_bypass_data_lane_16
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_out_bypass_data_lane_24 <= case_expr((dat_out_bypass_p0_vld_w & dat_out_bypass_mask_w[3]), {
      1 => dat_out_bypass_data_w[31..24],
      0 => dat_out_bypass_data_lane_24
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_out_bypass_data_lane_32 <= case_expr((dat_out_bypass_p0_vld_w & dat_out_bypass_mask_w[4]), {
      1 => dat_out_bypass_data_w[39..32],
      0 => dat_out_bypass_data_lane_32
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_out_bypass_data_lane_40 <= case_expr((dat_out_bypass_p0_vld_w & dat_out_bypass_mask_w[5]), {
      1 => dat_out_bypass_data_w[47..40],
      0 => dat_out_bypass_data_lane_40
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_out_bypass_data_lane_48 <= case_expr((dat_out_bypass_p0_vld_w & dat_out_bypass_mask_w[6]), {
      1 => dat_out_bypass_data_w[55..48],
      0 => dat_out_bypass_data_lane_48
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dat_out_bypass_data_lane_56 <= case_expr((dat_out_bypass_p0_vld_w & dat_out_bypass_mask_w[7]), {
      1 => dat_out_bypass_data_w[63..56],
      0 => dat_out_bypass_data_lane_56
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_out_pvld: 0 } do
    dl_out_pvld <= dat_out_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_out_mask: 0 } do
    dl_out_mask <= case_expr((dat_out_pvld | dl_out_pvld), {
      1 => dat_out_mask,
      0 => dl_out_mask
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_out_flag: 0 } do
    dl_out_flag <= case_expr(dat_out_pvld, {
      1 => dat_out_flag,
      0 => dl_out_flag
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk do
    dl_out_data0 <= case_expr(dat_out_mask[0], {
      1 => dat_out_data[7..0],
      0 => dl_out_data0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dl_out_data1 <= case_expr(dat_out_mask[1], {
      1 => dat_out_data[15..8],
      0 => dl_out_data1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dl_out_data2 <= case_expr(dat_out_mask[2], {
      1 => dat_out_data[23..16],
      0 => dl_out_data2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dl_out_data3 <= case_expr(dat_out_mask[3], {
      1 => dat_out_data[31..24],
      0 => dl_out_data3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dl_out_data4 <= case_expr(dat_out_mask[4], {
      1 => dat_out_data[39..32],
      0 => dl_out_data4
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dl_out_data5 <= case_expr(dat_out_mask[5], {
      1 => dat_out_data[47..40],
      0 => dl_out_data5
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dl_out_data6 <= case_expr(dat_out_mask[6], {
      1 => dat_out_data[55..48],
      0 => dl_out_data6
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    dl_out_data7 <= case_expr(dat_out_mask[7], {
      1 => dat_out_data[63..56],
      0 => dl_out_data7
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dl_out_pvld_d1: 0 } do
    dl_out_pvld_d1 <= dl_out_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_dat_a_pvld: 0 } do
    sc2mac_dat_a_pvld <= dl_out_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_dat_b_pvld: 0 } do
    sc2mac_dat_b_pvld <= dl_out_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_dat_a_pd: 0 } do
    sc2mac_dat_a_pd <= case_expr((dl_out_pvld | dl_out_pvld_d1), {
      1 => sc2mac_dat_pd_w,
      0 => sc2mac_dat_a_pd
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_dat_b_pd: 0 } do
    sc2mac_dat_b_pd <= case_expr((dl_out_pvld | dl_out_pvld_d1), {
      1 => sc2mac_dat_pd_w,
      0 => sc2mac_dat_b_pd
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_dat_a_mask: 0 } do
    sc2mac_dat_a_mask <= case_expr((dl_out_pvld | dl_out_pvld_d1), {
      1 => dl_out_mask,
      0 => sc2mac_dat_a_mask
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_dat_b_mask: 0 } do
    sc2mac_dat_b_mask <= case_expr((dl_out_pvld | dl_out_pvld_d1), {
      1 => dl_out_mask,
      0 => sc2mac_dat_b_mask
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_a_data0 <= case_expr(dl_out_mask[0], {
      1 => dl_out_data0,
      0 => sc2mac_dat_a_data0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_a_data1 <= case_expr(dl_out_mask[1], {
      1 => dl_out_data1,
      0 => sc2mac_dat_a_data1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_a_data2 <= case_expr(dl_out_mask[2], {
      1 => dl_out_data2,
      0 => sc2mac_dat_a_data2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_a_data3 <= case_expr(dl_out_mask[3], {
      1 => dl_out_data3,
      0 => sc2mac_dat_a_data3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_a_data4 <= case_expr(dl_out_mask[4], {
      1 => dl_out_data4,
      0 => sc2mac_dat_a_data4
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_a_data5 <= case_expr(dl_out_mask[5], {
      1 => dl_out_data5,
      0 => sc2mac_dat_a_data5
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_a_data6 <= case_expr(dl_out_mask[6], {
      1 => dl_out_data6,
      0 => sc2mac_dat_a_data6
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_a_data7 <= case_expr(dl_out_mask[7], {
      1 => dl_out_data7,
      0 => sc2mac_dat_a_data7
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_b_data0 <= case_expr(dl_out_mask[0], {
      1 => dl_out_data0,
      0 => sc2mac_dat_b_data0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_b_data1 <= case_expr(dl_out_mask[1], {
      1 => dl_out_data1,
      0 => sc2mac_dat_b_data1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_b_data2 <= case_expr(dl_out_mask[2], {
      1 => dl_out_data2,
      0 => sc2mac_dat_b_data2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_b_data3 <= case_expr(dl_out_mask[3], {
      1 => dl_out_data3,
      0 => sc2mac_dat_b_data3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_b_data4 <= case_expr(dl_out_mask[4], {
      1 => dl_out_data4,
      0 => sc2mac_dat_b_data4
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_b_data5 <= case_expr(dl_out_mask[5], {
      1 => dl_out_data5,
      0 => sc2mac_dat_b_data5
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_b_data6 <= case_expr(dl_out_mask[6], {
      1 => dl_out_data6,
      0 => sc2mac_dat_b_data6
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_dat_b_data7 <= case_expr(dl_out_mask[7], {
      1 => dl_out_data7,
      0 => sc2mac_dat_b_data7
    }, default: lit(0, width: 8), width: 8)
  end

  behavior do
    is_sg_idle <= (sc_state.resize(32) == lit(0, width: 32))
    is_sg_running <= (sc_state.resize(32) == lit(2, width: 32))
    is_sg_done <= (sc_state.resize(32) == lit(3, width: 32))
    layer_st <= (reg2dp_op_en & is_sg_idle)
    is_pixel <= (reg2dp_datain_format == lit(1, width: 1))
    is_winograd <= lit(0, width: 1)
    is_conv <= (reg2dp_conv_mode == lit(0, width: 1))
    is_img <= (is_conv & is_pixel)
    data_bank_w <= (reg2dp_data_bank.resize(6) + lit(1, width: 6)).resize(6)[4..0]
    mon_data_bank_w <= (reg2dp_data_bank.resize(6) + lit(1, width: 6)).resize(6)[5]
    data_batch_w <= lit(1, width: 6)
    batch_cmp_w <= lit(0, width: 5)
    _datain_width_w_1 = (cat(lit(0, width: 2), reg2dp_datain_width_ext[12..2]).resize(14) + lit(1, width: 14)).resize(14)
    datain_width_w <= mux(is_winograd, _datain_width_w_1, (reg2dp_datain_width_ext.resize(14) + lit(1, width: 14)).resize(14))
    datain_width_cmp_w <= reg2dp_datain_width_ext
    datain_height_cmp_w <= reg2dp_datain_height_ext
    datain_channel_cmp_w <= mux(is_winograd, reg2dp_weight_channel_ext[12..2], cat(lit(0, width: 1).replicate(1), reg2dp_weight_channel_ext[12..3]))
    mon_sub_h_total_w <= mux(is_img, (lit(9, width: 6) << reg2dp_y_extension), lit(8, width: 6))[2..0]
    sub_h_total_w <= mux(is_img, (lit(9, width: 6) << reg2dp_y_extension), lit(8, width: 6))[5..3]
    sub_h_cmp_w <= mux(is_img, sub_h_total_w, mux(is_winograd, lit(2, width: 3), lit(1, width: 3)))
    dataout_w_init <= (sub_h_cmp_w.resize(13) - lit(1, width: 13))
    conv_x_stride_w <= mux(is_winograd, lit(1, width: 4), (reg2dp_conv_x_stride_ext.resize(4) + lit(1, width: 4)).resize(4))
    pixel_x_stride_w <= case_expr(reg2dp_datain_channel_ext[1..0], {
      3 => cat(conv_x_stride_w, lit(0, width: 2)),
      2 => (cat(conv_x_stride_w, lit(0, width: 1)).resize(6) + conv_x_stride_w.resize(6)).resize(6)
    }, default: cat(lit(0, width: 2), conv_x_stride_w), width: 6)
    _pixel_x_init_w_2 = ((cat(pixel_x_stride_w, lit(0, width: 1)).resize(8) + pixel_x_stride_w.resize(8)).resize(8) + reg2dp_weight_channel_ext[5..0].resize(8)).resize(8)
    _pixel_x_init_w_3 = mux(reg2dp_weight_channel_ext.uge(lit(8, width: 13)), lit(7, width: 8), reg2dp_weight_channel_ext[2..0].resize(8))
    _pixel_x_init_w_4 = case_expr(reg2dp_y_extension, {
      2 => _pixel_x_init_w_2,
      1 => (pixel_x_stride_w.resize(8) + reg2dp_weight_channel_ext[5..0].resize(8)).resize(8)
    }, default: _pixel_x_init_w_3, width: 8)
    pixel_x_init_w <= _pixel_x_init_w_4[5..0]
    mon_pixel_x_init_w <= _pixel_x_init_w_4[7..6]
    pixel_x_init_offset_w <= (reg2dp_weight_channel_ext[2..0].resize(7) + lit(1, width: 7)).resize(7)
    pixel_x_add_w <= case_expr(reg2dp_y_extension, {
      2 => cat(pixel_x_stride_w, lit(0, width: 2)),
      1 => cat(lit(0, width: 1), pixel_x_stride_w, lit(0, width: 1))
    }, default: cat(lit(0, width: 2), pixel_x_stride_w), width: 8)
    pixel_x_byte_stride_w <= cat(lit(0, width: 1), pixel_x_stride_w)
    pixel_ch_stride_w <= cat(pixel_x_stride_w, lit(0, width: 1).replicate(4)).resize(12)
    conv_y_stride_w <= mux(is_winograd, lit(1, width: 4), (reg2dp_conv_y_stride_ext.resize(4) + lit(1, width: 4)).resize(4))
    x_dilate_w <= mux((is_winograd | is_img), lit(1, width: 6), (reg2dp_x_dilation_ext.resize(6) + lit(1, width: 6)).resize(6))
    y_dilate_w <= mux((is_winograd | is_img), lit(1, width: 6), (reg2dp_y_dilation_ext.resize(6) + lit(1, width: 6)).resize(6))
    entries_single_w <= (reg2dp_entries.resize(16) + lit(1, width: 16)).resize(16)[14..0]
    mon_entries_single_w <= (reg2dp_entries.resize(16) + lit(1, width: 16)).resize(16)[15]
    entries_batch_w <= (entries_single_w.resize(21) * data_batch_w.resize(21)).resize(21)[14..0]
    mon_entries_batch_w <= (entries_single_w.resize(21) * data_batch_w.resize(21)).resize(21)[20..15]
    _entries_w_5 = mux(is_winograd, (cat(reg2dp_entries[12..0], lit(0, width: 2)).resize(16) + lit(4, width: 16)).resize(16), entries_single_w.resize(16))
    entries_w <= _entries_w_5[14..0]
    mon_entries_w <= _entries_w_5[15]
    h_bias_0_stride_w <= (entries.resize(20) * data_batch.resize(20)).resize(20)[13..0]
    mon_h_bias_0_stride_w <= (entries.resize(20) * data_batch.resize(20)).resize(20)[19..14]
    h_bias_1_stride_w <= (entries.resize(27) * h_offset_slice.resize(27)).resize(27)[13..0]
    mon_h_bias_1_stride_w <= (entries.resize(27) * h_offset_slice.resize(27)).resize(27)[26..14]
    rls_slices_w <= (reg2dp_rls_slices.resize(15) + lit(1, width: 15)).resize(15)[13..0]
    mon_rls_slices_w <= (reg2dp_rls_slices.resize(15) + lit(1, width: 15)).resize(15)[14]
    _slice_left_w_6 = mux(reg2dp_skip_data_rls, (reg2dp_datain_height_ext.resize(16) + lit(1, width: 16)).resize(16), (reg2dp_datain_height_ext.resize(16) - reg2dp_rls_slices.resize(16)))
    slice_left_w <= _slice_left_w_6[13..0]
    mon_slice_left_w <= _slice_left_w_6[15..14]
    slices_oprand <= mux(layer_st_d1, rls_slices, slice_left)
    slice_entries_w <= (entries_batch.resize(29) * slices_oprand.resize(29)).resize(29)[14..0]
    mon_slice_entries_w <= (entries_batch.resize(29) * slices_oprand.resize(29)).resize(29)[28..15]
    dataout_width_cmp_w <= reg2dp_dataout_width
    pra_truncate_w <= mux((reg2dp_pra_truncate == lit(3, width: 2)), lit(2, width: 2), reg2dp_pra_truncate)
    slcg_wg_en_w <= (reg2dp_op_en & is_winograd)
    slcg_wg_en <= slcg_wg_en_d3
    cbuf_reset <= sc2cdma_dat_pending_req
    is_running_first <= (is_sg_running & (~is_sg_running_d1))
    dat_slice_avl_add <= mux(cdma2sc_dat_updt, cdma2sc_dat_slices, lit(0, width: 14))
    dat_slice_avl_sub <= mux(dat_rls, sc2cdma_dat_slices_w, lit(0, width: 14))
    _dat_slice_avl_w_7 = ((dat_slice_avl.resize(15) + dat_slice_avl_add.resize(15)).resize(15) - dat_slice_avl_sub.resize(15))
    dat_slice_avl_w <= mux(cbuf_reset, lit(0, width: 15), _dat_slice_avl_w_7)[13..0]
    mon_dat_slice_avl_w <= mux(cbuf_reset, lit(0, width: 15), _dat_slice_avl_w_7)[14]
    dat_entry_avl_add <= mux(cdma2sc_dat_updt, cdma2sc_dat_entries, lit(0, width: 15))
    dat_entry_avl_sub <= mux(dat_rls, sc2cdma_dat_entries_w, lit(0, width: 15))
    _dat_entry_avl_w_8 = ((dat_entry_avl.resize(16) + dat_entry_avl_add.resize(16)).resize(16) - dat_entry_avl_sub.resize(16))
    dat_entry_avl_w <= mux(cbuf_reset, lit(0, width: 16), _dat_entry_avl_w_8)[14..0]
    mon_dat_entry_avl_w <= mux(cbuf_reset, lit(0, width: 16), _dat_entry_avl_w_8)[15]
    dat_entry_st_inc <= (dat_entry_st.resize(16) + dat_entry_avl_sub.resize(16)).resize(16)[14..0]
    mon_dat_entry_st_inc <= (dat_entry_st.resize(16) + dat_entry_avl_sub.resize(16)).resize(16)[15]
    dat_entry_st_inc_wrap <= (dat_entry_st_inc.resize(16) - cat(data_bank, lit(0, width: 1).replicate(9)).resize(16))[14..0]
    mon_dat_entry_st_inc_wrap <= (dat_entry_st_inc.resize(16) - cat(data_bank, lit(0, width: 1).replicate(9)).resize(16))[15]
    is_dat_entry_st_wrap <= dat_entry_st_inc.uge(cat(lit(0, width: 1), data_bank, lit(0, width: 1).replicate(9)))
    dat_entry_st_w <= mux(cbuf_reset, lit(0, width: 15), mux(is_dat_entry_st_wrap, dat_entry_st_inc_wrap, dat_entry_st_inc))
    dat_entry_end_inc <= (dat_entry_end.resize(16) + dat_entry_avl_add.resize(16)).resize(16)[14..0]
    mon_dat_entry_end_inc <= (dat_entry_end.resize(16) + dat_entry_avl_add.resize(16)).resize(16)[15]
    dat_entry_end_inc_wrap <= (dat_entry_end_inc.resize(16) - cat(data_bank, lit(0, width: 1).replicate(9)).resize(16))[14..0]
    mon_dat_entry_end_inc_wrap <= (dat_entry_end_inc.resize(16) - cat(data_bank, lit(0, width: 1).replicate(9)).resize(16))[15]
    is_dat_entry_end_wrap <= dat_entry_end_inc.uge(cat(lit(0, width: 1), data_bank, lit(0, width: 1).replicate(9)))
    dat_entry_end_w <= mux(cbuf_reset, lit(0, width: 15), mux(is_dat_entry_end_wrap, dat_entry_end_inc_wrap, dat_entry_end_inc))
    sub_rls <= (dat_rsp_pvld & dat_rsp_rls)
    reuse_rls <= sg2dl_reuse_rls
    dat_rls <= ((reuse_rls & reduce_or(last_slices)) | (sub_rls & reduce_or(rls_slices)))
    sc2cdma_dat_slices_w <= mux(sub_rls, rls_slices, last_slices)
    sc2cdma_dat_entries_w <= mux(sub_rls, rls_entries, last_entries)
    dl_in_pvld_d0 <= sg2dl_pvld
    dl_in_pd_d0 <= sg2dl_pd
    dl_in_pvld <= mux(is_winograd_d1[0], dl_in_pvld_d0, dl_in_pvld_d5)
    dl_in_pd <= mux(is_winograd_d1[1], dl_in_pd_d0, dl_in_pd_d5)
    dl_pvld_d0 <= dl_in_pvld
    dl_pd_d0 <= dl_in_pd
    dl_pvld <= (((sub_h_total_g0[2] & dl_pvld_d1) | (sub_h_total_g0[1] & dl_pvld_d3)) | (sub_h_total_g0[0] & dl_pvld_d4))
    dl_pd <= (((sub_h_total_g1[2].replicate(31) & dl_pd_d1) | (sub_h_total_g1[1].replicate(31) & dl_pd_d3)) | (sub_h_total_g1[0].replicate(31) & dl_pd_d4))
    dl_w_offset <= dl_pd[4..0]
    dl_h_offset <= dl_pd[9..5]
    dl_channel_size <= dl_pd[16..10]
    dl_stripe_length <= dl_pd[23..17]
    dl_cur_sub_h <= dl_pd[25..24]
    dl_block_end <= dl_pd[26]
    dl_channel_end <= dl_pd[27]
    dl_group_end <= dl_pd[28]
    dl_layer_end <= dl_pd[29]
    dl_dat_release <= dl_pd[30]
    _batch_cnt_w_9 = mux(layer_st, lit(0, width: 6), mux(is_batch_end, lit(0, width: 6), (batch_cnt.resize(6) + lit(1, width: 6)).resize(6)))
    batch_cnt_w <= _batch_cnt_w_9[4..0]
    mon_batch_cnt_w <= _batch_cnt_w_9[5]
    is_batch_end <= (batch_cnt == batch_cmp)
    sub_h_cnt_inc <= (sub_h_cnt.resize(3) + lit(1, width: 3)).resize(3)
    sub_h_cnt_w <= mux((layer_st | is_sub_h_end), lit(0, width: 2), sub_h_cnt_inc[1..0])
    is_sub_h_end <= (sub_h_cnt_inc == sub_h_cmp_g0)
    sub_h_cnt_reg_en <= (layer_st | ((is_winograd_d1[2] | reduce_or(reg2dp_y_extension)) & dat_exec_valid))
    stripe_cnt_inc <= (stripe_cnt.resize(8) + lit(1, width: 8)).resize(8)[6..0]
    mon_stripe_cnt_inc <= (stripe_cnt.resize(8) + lit(1, width: 8)).resize(8)[7]
    _stripe_cnt_w_10 = mux((is_stripe_equal & (~is_sub_h_end)), stripe_cnt, mux(is_stripe_end, lit(0, width: 7), stripe_cnt_inc))
    stripe_cnt_w <= mux(layer_st, lit(0, width: 7), _stripe_cnt_w_10)
    is_stripe_equal <= (is_batch_end & (stripe_cnt_inc == dl_stripe_length))
    is_stripe_end <= (is_stripe_equal & is_sub_h_end)
    stripe_cnt_reg_en <= (layer_st | (dat_exec_valid & is_batch_end))
    dat_pipe_local_valid_w <= mux((dat_pipe_valid & is_stripe_equal), lit(0, width: 1), mux(dl_pvld, lit(1, width: 1), dat_pipe_local_valid))
    dat_pipe_valid <= (dl_pvld | dat_pipe_local_valid)
    _dat_exec_valid_11 = mux((((~reduce_or(stripe_cnt)) & (~reduce_or(sub_h_cnt))) & (~reduce_or(batch_cnt))), lit(0, width: 1), dat_exec_valid_d1)
    dat_exec_valid <= mux(dl_pvld, lit(1, width: 1), _dat_exec_valid_11)
    dat_req_bytes <= cat(lit(0, width: 1), dl_channel_size)
    dataout_w_add <= sub_h_cmp_g1
    dataout_w_cnt_inc <= (dataout_w_cnt.resize(14) + dataout_w_add.resize(14)).resize(14)[12..0]
    mon_dataout_w_cnt_inc <= (dataout_w_cnt.resize(14) + dataout_w_add.resize(14)).resize(14)[13]
    is_w_end <= ((is_batch_end & is_sub_h_end) & dataout_w_cnt.uge(dataout_width_cmp))
    is_w_end_ahead <= (is_batch_end & dataout_w_cnt.uge(dataout_width_cmp))
    _dataout_w_cnt_w_12 = mux((is_stripe_end & (~dl_channel_end)), dataout_w_ori, mux(is_w_end, dataout_w_init, dataout_w_cnt_inc))
    dataout_w_cnt_w <= mux(layer_st, dataout_w_init, _dataout_w_cnt_w_12)
    dataout_w_cnt_reg_en <= (layer_st | ((dat_exec_valid & is_batch_end) & is_sub_h_end))
    dataout_w_ori_reg_en <= (layer_st | ((dat_exec_valid & is_stripe_end) & dl_channel_end))
    datain_c_cnt_inc <= (datain_c_cnt.resize(12) + lit(1, width: 12)).resize(12)[10..0]
    mon_datain_c_cnt_inc <= (datain_c_cnt.resize(12) + lit(1, width: 12)).resize(12)[11]
    is_last_channel <= (datain_c_cnt == datain_channel_cmp)
    datain_c_cnt_w <= mux(layer_st, lit(0, width: 11), mux(dl_channel_end, lit(0, width: 11), datain_c_cnt_inc))
    datain_c_cnt_reg_en <= (layer_st | ((dat_exec_valid & is_stripe_end) & dl_block_end))
    datain_w_cnt_st <= mux(is_img, lit(0, width: 14), mux(is_winograd, lit(2, width: 14), (lit(0, width: 14) - reg2dp_pad_left.resize(14))))
    _datain_w_cnt_inc_13 = mux(is_winograd_d1[3], (datain_w_cnt.resize(15) + lit(2, width: 15)).resize(15), (datain_w_cnt.resize(15) + conv_x_stride.resize(15)).resize(15))
    datain_w_cnt_inc <= _datain_w_cnt_inc_13[13..0]
    mon_datain_w_cnt_inc <= _datain_w_cnt_inc_13[14]
    _datain_w_cnt_w_14 = mux((is_stripe_end & (~dl_channel_end)), datain_w_ori, mux(is_w_end, datain_w_cnt_st, datain_w_cnt_inc))
    datain_w_cnt_w <= mux(layer_st, datain_w_cnt_st, _datain_w_cnt_w_14)
    dl_w_offset_ext <= (dl_w_offset.resize(10) * x_dilate.resize(10)).resize(10)
    datain_w_cur <= (datain_w_cnt.resize(15) + dl_w_offset_ext.resize(15)).resize(15)[13..0]
    mon_datain_w_cur <= (datain_w_cnt.resize(15) + dl_w_offset_ext.resize(15)).resize(15)[14]
    datain_w_cnt_reg_en <= (layer_st | (((dat_exec_valid & is_batch_end) & is_sub_h_end) & (~is_img_d1[0])))
    datain_w_ori_reg_en <= (layer_st | (((dat_exec_valid & is_stripe_end) & dl_channel_end) & (~is_img_d1[1])))
    pixel_x_cnt_add <= mux(is_sub_h_end, pixel_x_add, lit(0, width: 7))
    total_channel_op <= mux((reg2dp_weight_channel_ext[2..0] == lit(0, width: 3)), reg2dp_weight_channel_ext[12..3].resize(13), (reg2dp_weight_channel_ext[12..3].resize(13) + lit(1, width: 13)).resize(13))
    _channel_op_cnt_nxt_15 = mux((dl_block_end & is_stripe_end), (channel_op_cnt.resize(14) + lit(1, width: 14)).resize(14), channel_op_cnt.resize(14))
    channel_op_cnt_nxt <= mux((dl_channel_end & is_stripe_end), lit(2, width: 14), _channel_op_cnt_nxt_15)[12..0]
    mon_channel_op_cnt_nxt <= mux((dl_channel_end & is_stripe_end), lit(2, width: 14), _channel_op_cnt_nxt_15)[13]
    next_is_last_channel <= channel_op_cnt.uge(total_channel_op)
    _pixel_w_cnt_w_16 = mux((is_stripe_end & (~dl_block_end)), cat(lit(0, width: 1), pixel_w_ori), (pixel_w_cnt.resize(17) + pixel_x_cnt_add.resize(17)).resize(17))
    _pixel_w_cnt_w_17 = mux(((is_stripe_end & dl_block_end) & (~next_is_last_channel)), (pixel_w_ori.resize(17) + lit(8, width: 17)).resize(17), _pixel_w_cnt_w_16)
    _pixel_w_cnt_w_18 = mux(((is_stripe_end & dl_block_end) & next_is_last_channel), (pixel_w_ori.resize(17) + pixel_x_init_offset.resize(17)).resize(17), _pixel_w_cnt_w_17)
    _pixel_w_cnt_w_19 = mux((((is_stripe_end & dl_block_end) & dl_channel_end) & (~is_w_end)), (pixel_w_ch_ori.resize(17) + pixel_ch_stride.resize(17)).resize(17), _pixel_w_cnt_w_18)
    _pixel_w_cnt_w_20 = mux((((is_stripe_end & dl_block_end) & dl_channel_end) & is_w_end), cat(lit(0, width: 1).replicate(11), pixel_x_init), _pixel_w_cnt_w_19)
    pixel_w_cnt_w <= mux(layer_st_d1, cat(lit(0, width: 1).replicate(11), pixel_x_init), _pixel_w_cnt_w_20)[15..0]
    mon_pixel_w_cnt_w <= mux(layer_st_d1, cat(lit(0, width: 1).replicate(11), pixel_x_init), _pixel_w_cnt_w_20)[16]
    pixel_w_cur <= cat(lit(0, width: 1).replicate(2), pixel_w_cnt[15..3])
    pixel_w_cnt_reg_en <= (layer_st_d1 | ((dat_exec_valid & is_img_d1[2]) & (is_sub_h_end | is_w_end)))
    pixel_w_ori_reg_en <= (layer_st_d1 | (((dat_exec_valid & is_img_d1[3]) & is_stripe_end) & dl_block_end))
    pixel_ch_ori_reg_en <= (layer_st_d1 | ((((dat_exec_valid & is_img_d1[4]) & is_stripe_end) & dl_block_end) & dl_channel_end))
    pixel_force_fetch <= mux((is_img_d1[0] & dat_req_stripe_st), lit(1, width: 1), mux(pixel_force_clr_d1, lit(0, width: 1), pixel_force_fetch_d1))
    pixel_force_clr <= ((is_img_d1[0] & is_sub_h_end) & (pixel_force_fetch | pixel_force_fetch_d1))
    datain_h_cnt_st <= mux(is_winograd, lit(0, width: 14), (lit(0, width: 14) - reg2dp_pad_top.resize(14)))
    datain_h_cnt_inc <= (datain_h_cnt.resize(15) + conv_y_stride.resize(15)).resize(15)[13..0]
    mon_datain_h_cnt_inc <= (datain_h_cnt.resize(15) + conv_y_stride.resize(15)).resize(15)[14]
    _datain_h_cnt_w_21 = mux((is_stripe_end & (~dl_channel_end)), datain_h_ori, mux(is_w_end, datain_h_cnt_inc, datain_h_cnt))
    datain_h_cnt_w <= mux((layer_st | (is_stripe_end & dl_group_end)), datain_h_cnt_st, _datain_h_cnt_w_21)
    datain_h_cnt_reg_en <= (layer_st | (dat_exec_valid & ((is_stripe_end & (~dl_channel_end)) | is_w_end)))
    datain_h_ori_reg_en <= (layer_st | ((dat_exec_valid & is_stripe_end) & dl_channel_end))
    dl_h_offset_ext <= (dl_h_offset.resize(10) * y_dilate.resize(10)).resize(10)
    _datain_h_cur_22 = ((datain_h_cnt.resize(15) + dl_h_offset_ext.resize(15)).resize(15) + sub_h_cnt.resize(15)).resize(15)
    datain_h_cur <= _datain_h_cur_22[13..0]
    mon_datain_h_cur <= _datain_h_cur_22[14]
    _dat_conv_req_dummy_23 = ((datain_w_cur[13] | (datain_w_cur > cat(lit(0, width: 1), datain_width_cmp))) | datain_h_cur[13])
    dat_conv_req_dummy <= (_dat_conv_req_dummy_23 | (datain_h_cur > cat(lit(0, width: 1), datain_height_cmp)))
    dat_wg_req_dummy <= lit(0, width: 1)
    dat_wg_req_skip <= ((reduce_or(datain_w_cur[13..2]) & datain_w_cur[1]) & reduce_or(stripe_cnt[6..1]))
    dat_img_req_dummy <= (datain_h_cur[13] | (datain_h_cur > cat(lit(0, width: 1), datain_height_cmp)))
    dat_img_req_skip <= (cat(lit(0, width: 1).replicate(3), w_bias_w[13..2]) > entries_cmp)
    dat_req_dummy <= mux(is_img_d1[5], dat_img_req_dummy, mux(is_winograd_d1[4], dat_wg_req_dummy, dat_conv_req_dummy))
    dat_req_skip <= ((is_winograd_d1[5] & dat_wg_req_skip) | (is_img_d1[6] & dat_img_req_skip))
    dat_req_valid <= ((dat_exec_valid & (~dat_req_dummy)) & (~dat_req_skip))
    dat_req_sub_c_w <= mux((~is_img_d1[7]), datain_c_cnt[0], dl_block_end)
    dat_req_sub_w_w <= mux(is_winograd_d1[6], cat(lit(0, width: 1), (~datain_w_cur[1])), datain_w_cur[1..0])
    dat_req_sub_w_st_en <= (dat_exec_valid & (sub_h_cnt == lit(0, width: 2)))
    dat_req_batch_index <= batch_cnt
    dat_req_stripe_st <= dl_pvld
    dat_req_stripe_end <= (is_stripe_equal & dat_pipe_valid)
    dat_req_channel_end <= dl_channel_end
    dat_req_layer_end <= dl_layer_end
    c_bias_add <= mux((~is_img_d1[8]), datain_width[11..0].resize(14), lit(0, width: 14))
    _c_bias_w_24 = mux((is_stripe_end & dl_channel_end), lit(0, width: 15), (c_bias.resize(15) + c_bias_add.resize(15)).resize(15))
    c_bias_w <= mux(layer_st, lit(0, width: 15), _c_bias_w_24)[13..0]
    mon_c_bias_w <= mux(layer_st, lit(0, width: 15), _c_bias_w_24)[14]
    c_bias_reg_en <= (layer_st | ((dat_exec_valid & is_stripe_end) & dl_block_end))
    c_bias_d1_reg_en <= (c_bias != c_bias_d1)
    h_bias_0_w <= (datain_h_cnt.resize(28) * h_bias_0_stride.resize(28)).resize(28)[13..0]
    mon_h_bias_0_w <= (datain_h_cnt.resize(28) * h_bias_0_stride.resize(28)).resize(28)[27..14]
    h_bias_1_w <= (dl_h_offset.resize(19) * h_bias_1_stride.resize(19)).resize(19)[13..0]
    mon_h_bias_1_w <= (dl_h_offset.resize(19) * h_bias_1_stride.resize(19)).resize(19)[18..14]
    h_bias_2_w <= (batch_cnt.resize(19) * h_bias_2_stride.resize(19)).resize(19)[13..0]
    mon_h_bias_2_w <= (batch_cnt.resize(19) * h_bias_2_stride.resize(19)).resize(19)[18..14]
    _h_bias_3_w_25 = mux(layer_st, lit(0, width: 16), (sub_h_cnt.resize(16) * h_bias_3_stride.resize(16)).resize(16))
    h_bias_3_w <= _h_bias_3_w_25[13..0]
    mon_h_bias_3_w <= _h_bias_3_w_25[15..14]
    _w_bias_int8_26 = mux(is_winograd_d1[8], cat(lit(0, width: 1), datain_w_cnt), cat(lit(0, width: 2), datain_w_cur[12..0]))
    w_bias_int8 <= mux(is_img_d1[10], pixel_w_cur, _w_bias_int8_26)
    w_bias_w <= w_bias_int8[13..0]
    w_bias_reg_en <= dat_exec_valid
    dat_req_base_d1 <= dat_entry_st[13..0]
    _h_bias_d1_27 = ((h_bias_0_d1.resize(15) + h_bias_1_d1.resize(15)).resize(15) + h_bias_2_d1.resize(15)).resize(15)
    h_bias_d1 <= (_h_bias_d1_27 + h_bias_3_d1.resize(15)).resize(15)[13..0]
    mon_h_bias_d1 <= (_h_bias_d1_27 + h_bias_3_d1.resize(15)).resize(15)[14]
    _dat_req_addr_sum_28 = ((dat_req_base_d1.resize(15) + c_bias_d1.resize(15)).resize(15) + h_bias_d1.resize(15)).resize(15)
    dat_req_addr_sum <= (_dat_req_addr_sum_28 + w_bias_d1.resize(15)).resize(15)
    is_dat_req_addr_wrap <= dat_req_addr_sum.uge(cat(lit(0, width: 1), data_bank, lit(0, width: 1).replicate(9)))
    _dat_req_addr_wrap_29 = (dat_req_addr_sum.resize(16) - cat(lit(0, width: 1), data_bank, lit(0, width: 1).replicate(9)).resize(16))
    dat_req_addr_wrap <= _dat_req_addr_wrap_29[13..0]
    mon_dat_req_addr_wrap <= _dat_req_addr_wrap_29[15..14]
    dat_req_addr_w <= mux((layer_st | dat_req_dummy_d1), lit(0x3fff, width: 14), mux(is_dat_req_addr_wrap, dat_req_addr_wrap, dat_req_addr_sum[13..0]))
    dat_req_addr_minus1 <= (dat_req_addr_w.resize(15) - lit(1, width: 15))[13..0]
    mon_dat_req_addr_minus1 <= (dat_req_addr_w.resize(15) - lit(1, width: 15))[14]
    is_dat_req_addr_minus1_wrap <= dat_req_addr_minus1.uge(cat(data_bank, lit(0, width: 1).replicate(9)))
    dat_req_addr_minus1_wrap <= cat(data_bank, lit(1, width: 1).replicate(9))
    dat_req_addr_minus1_real <= mux(is_dat_req_addr_minus1_wrap, dat_req_addr_minus1_wrap, dat_req_addr_minus1)
    sc2buf_dat_rd_en_w <= (dat_req_valid_d1 & ((dat_req_addr_last != dat_req_addr_w) | pixel_force_fetch_d1))
    dat_req_addr_last <= case_expr(dat_req_sub_h_d1, {
      0 => dat_req_sub_h_0_addr,
      1 => dat_req_sub_h_1_addr,
      2 => dat_req_sub_h_2_addr
    }, default: dat_req_sub_h_3_addr, width: 14)
    dat_req_sub_h_0_addr_en <= (layer_st | ((dat_req_valid_d1 | dat_req_dummy_d1) & (dat_req_sub_h_d1 == lit(0, width: 2))))
    dat_req_sub_h_1_addr_en <= (layer_st | ((dat_req_valid_d1 | dat_req_dummy_d1) & (dat_req_sub_h_d1 == lit(1, width: 2))))
    dat_req_sub_h_2_addr_en <= (layer_st | ((dat_req_valid_d1 | dat_req_dummy_d1) & (dat_req_sub_h_d1 == lit(2, width: 2))))
    dat_req_sub_h_3_addr_en <= (layer_st | ((dat_req_valid_d1 | dat_req_dummy_d1) & (dat_req_sub_h_d1 == lit(3, width: 2))))
    _stripe_begin_disable_jump_w_30 = mux(sub_h_total_g0[1], (stripe_cnt[6..1] == lit(0, width: 6)), (stripe_cnt == lit(0, width: 7)))
    stripe_begin_disable_jump_w <= mux(sub_h_total_g0[2], (stripe_cnt[6..2] == lit(0, width: 5)), _stripe_begin_disable_jump_w_30)
    dat_req_addr_last_plus1 <= (dat_req_addr_last + lit(1, width: 14)).resize(14)
    is_dat_req_addr_last_plus1_wrap <= dat_req_addr_last_plus1.uge(cat(data_bank, lit(0, width: 1).replicate(9)))
    dat_req_addr_last_plus1_wrap <= (dat_req_addr_last_plus1.resize(15) - cat(data_bank, lit(0, width: 1).replicate(9)).resize(15))[13..0]
    mon_dat_req_addr_last_plus1_wrap <= (dat_req_addr_last_plus1.resize(15) - cat(data_bank, lit(0, width: 1).replicate(9)).resize(15))[14]
    dat_req_addr_last_plus1_real <= mux(is_dat_req_addr_last_plus1_wrap, dat_req_addr_last_plus1_wrap, dat_req_addr_last_plus1)
    _sc2buf_dat_rd_next1_en_w_31 = (((is_img_d1[10] & sc2buf_dat_rd_en_w) & (pixel_x_byte_stride.resize(8) > lit(8, width: 8))) & (pixel_w_cnt_plus1_d1 < dat_req_pipe_bytes[3..0]))
    sc2buf_dat_rd_next1_en_w <= (_sc2buf_dat_rd_next1_en_w_31 & (~stripe_begin_disable_jump))
    pixel_w_cnt_plus1 <= (pixel_w_cnt[2..0].resize(4) + lit(1, width: 4)).resize(4)
    _sc2buf_dat_rd_shift_w_32 = ((is_img_d1[10] & (pixel_w_cnt_plus1_d1 > dat_req_pipe_bytes[3..0])) & (~stripe_begin_disable_jump))
    _sc2buf_dat_rd_shift_w_33 = mux((_sc2buf_dat_rd_shift_w_32 & (pixel_x_byte_stride.resize(8) > lit(8, width: 8))), (pixel_w_cnt_plus1_d1.resize(8) - dat_req_pipe_bytes[3..0].resize(8)), lit(0, width: 8))
    _sc2buf_dat_rd_shift_w_34 = mux(sc2buf_dat_rd_next1_en_w, ((pixel_w_cnt_plus1_d1[2..0].resize(8) + lit(8, width: 8)).resize(8) - dat_req_pipe_bytes), _sc2buf_dat_rd_shift_w_33)
    sc2buf_dat_rd_shift_w <= _sc2buf_dat_rd_shift_w_34[6..0]
    mon_sc2buf_dat_rd_shift_w <= _sc2buf_dat_rd_shift_w_34[7]
    sc2buf_dat_rd_addr_w <= mux(sc2buf_dat_rd_next1_en_w, dat_req_addr_minus1_real, dat_req_addr_w)
    sc2buf_dat_rd_next1_addr_w <= mux(sc2buf_dat_rd_next1_en_w, dat_req_addr_w, lit(0, width: 14))
    dat_req_pipe_pvld <= dat_pipe_valid_d2
    dat_req_pipe_sub_w <= dat_req_sub_w_d2
    dat_req_pipe_sub_h <= dat_req_sub_h_d2
    dat_req_pipe_sub_c <= dat_req_sub_c_d2
    dat_req_pipe_ch_end <= dat_req_ch_end_d2
    dat_req_pipe_bytes <= dat_req_bytes_d2
    dat_req_pipe_dummy <= dat_req_dummy_d2
    dat_req_pipe_cur_sub_h <= dat_req_cur_sub_h_d2
    dat_req_pipe_sub_w_st <= dat_req_sub_w_st_d2
    dat_req_pipe_rls <= dat_req_rls_d2
    dat_req_pipe_flag <= dat_req_flag_d2
    dat_req_exec_pvld <= dat_exec_valid_d2
    dat_req_exec_dummy <= dat_req_dummy_d2
    dat_req_exec_sub_h <= dat_req_sub_h_d2
    dat_rsp_pipe_pvld_d0 <= dat_req_pipe_pvld
    dat_rsp_pipe_pd_d0 <= dat_req_pipe_pd
    dat_rsp_exec_pvld_d0 <= dat_req_exec_pvld
    dat_rsp_exec_dummy_d0 <= dat_req_exec_dummy
    dat_rsp_exec_sub_h_d0 <= dat_req_exec_sub_h
    dat_rsp_pipe_pvld <= dat_rsp_pipe_pvld_d6
    dat_rsp_pipe_pd <= dat_rsp_pipe_pd_d6
    dat_rsp_exec_pvld <= dat_rsp_exec_pvld_d6
    dat_rsp_exec_dummy <= dat_rsp_exec_dummy_d6
    dat_rsp_exec_sub_h <= dat_rsp_exec_sub_h_d6
    dat_rsp_pipe_sub_w <= dat_rsp_pipe_pd[1..0]
    dat_rsp_pipe_sub_h <= dat_rsp_pipe_pd[3..2]
    dat_rsp_pipe_sub_c <= dat_rsp_pipe_pd[4]
    dat_rsp_pipe_ch_end <= dat_rsp_pipe_pd[5]
    dat_rsp_pipe_bytes <= dat_rsp_pipe_pd[14..7]
    dat_rsp_pipe_cur_sub_h <= dat_rsp_pipe_pd[16..15]
    dat_rsp_pipe_dummy <= dat_rsp_pipe_pd[17]
    dat_rsp_pipe_sub_w_st <= dat_rsp_pipe_pd[18]
    dat_rsp_pipe_rls <= dat_rsp_pipe_pd[19]
    dat_rsp_pipe_flag <= dat_rsp_pipe_pd[28..20]
    dat_l0c0_en <= (sc2buf_dat_rd_valid & (dat_rsp_exec_sub_h == lit(0, width: 2)))
    dat_l1c0_en <= (sc2buf_dat_rd_valid & (dat_rsp_exec_sub_h == lit(1, width: 2)))
    dat_l2c0_en <= (sc2buf_dat_rd_valid & (dat_rsp_exec_sub_h == lit(2, width: 2)))
    dat_l3c0_en <= (sc2buf_dat_rd_valid & (dat_rsp_exec_sub_h == lit(3, width: 2)))
    dat_l0c1_en <= ((dat_wg_adv & (~dat_rsp_exec_sub_h[0])) | ((is_img_d1[12] & dat_l0c0_en) & (~dat_l0c0_dummy)))
    dat_l1c1_en <= ((dat_wg_adv & dat_rsp_exec_sub_h[0]) | ((is_img_d1[13] & dat_l1c0_en) & (~dat_l1c0_dummy)))
    dat_l2c1_en <= ((is_img_d1[15] & dat_l2c0_en) & (~dat_l2c0_dummy))
    dat_l3c1_en <= ((is_img_d1[16] & dat_l3c0_en) & (~dat_l3c0_dummy))
    dat_dummy_l0_en <= ((dat_rsp_exec_pvld & dat_rsp_exec_dummy) & (dat_rsp_exec_sub_h == lit(0, width: 2)))
    dat_dummy_l1_en <= ((dat_rsp_exec_pvld & dat_rsp_exec_dummy) & (dat_rsp_exec_sub_h == lit(1, width: 2)))
    dat_dummy_l2_en <= ((dat_rsp_exec_pvld & dat_rsp_exec_dummy) & (dat_rsp_exec_sub_h == lit(2, width: 2)))
    dat_dummy_l3_en <= ((dat_rsp_exec_pvld & dat_rsp_exec_dummy) & (dat_rsp_exec_sub_h == lit(3, width: 2)))
    dat_wg_adv <= ((sc2buf_dat_rd_valid & is_winograd_d1[11]) & (~dat_rsp_pipe_sub_w_st))
    dat_l0c0_dummy_w <= mux(dat_l0c0_en, lit(0, width: 1), mux(dat_dummy_l0_en, lit(1, width: 1), dat_l0c0_dummy))
    dat_l1c0_dummy_w <= mux(dat_l1c0_en, lit(0, width: 1), mux(dat_dummy_l1_en, lit(1, width: 1), dat_l1c0_dummy))
    dat_l2c0_dummy_w <= mux(dat_l2c0_en, lit(0, width: 1), mux(dat_dummy_l2_en, lit(1, width: 1), dat_l2c0_dummy))
    dat_l3c0_dummy_w <= mux(dat_l3c0_en, lit(0, width: 1), mux(dat_dummy_l3_en, lit(1, width: 1), dat_l3c0_dummy))
    dat_l0c1_dummy_w <= mux(dat_l0c1_en, lit(0, width: 1), mux(dat_l0_set, dat_l0c0_dummy, dat_l0c1_dummy))
    dat_l1c1_dummy_w <= mux(dat_l1c1_en, lit(0, width: 1), mux((dat_l1_set & reduce_or(sub_h_total_g2)), dat_l1c0_dummy, dat_l1c1_dummy))
    dat_l2c1_dummy_w <= mux(dat_l2c1_en, lit(0, width: 1), mux((dat_l2_set & sub_h_total_g2[1]), dat_l2c0_dummy, dat_l2c1_dummy))
    dat_l3c1_dummy_w <= mux(dat_l3c1_en, lit(0, width: 1), mux((dat_l3_set & sub_h_total_g2[1]), dat_l3c0_dummy, dat_l3c1_dummy))
    dat_l0_set <= (dat_l0c0_en | dat_dummy_l0_en)
    dat_l1_set <= (dat_l1c0_en | dat_dummy_l1_en)
    dat_l2_set <= (dat_l2c0_en | dat_dummy_l2_en)
    dat_l3_set <= (dat_l3c0_en | dat_dummy_l3_en)
    dat_rsp_pvld_d0 <= dat_rsp_pipe_pvld
    dat_rsp_pvld <= (((sub_h_total_g3[2] & dat_rsp_pvld_d4) | (sub_h_total_g3[1] & dat_rsp_pvld_d2)) | (sub_h_total_g3[0] & dat_rsp_pvld_d1))
    dat_rsp_l0_pvld <= dat_rsp_pvld_d1
    dat_rsp_l1_pvld <= dat_rsp_pvld_d2
    dat_rsp_l2_pvld <= dat_rsp_pvld_d3
    dat_rsp_l3_pvld <= dat_rsp_pvld_d4
    _dat_rsp_pd_35 = ((sub_h_total_g4[2].replicate(27) & dat_rsp_pd_d4) | (sub_h_total_g4[1].replicate(27) & dat_rsp_pd_d2))
    dat_rsp_pd <= (_dat_rsp_pd_35 | (sub_h_total_g4[0].replicate(27) & dat_rsp_pd_d1))
    dat_rsp_l0_sub_c <= dat_rsp_pd_d1[4]
    dat_rsp_l1_sub_c <= dat_rsp_pd_d2[4]
    dat_rsp_l2_sub_c <= dat_rsp_pd_d3[4]
    dat_rsp_l3_sub_c <= dat_rsp_pd_d4[4]
    dat_rsp_l0_flag <= dat_rsp_pd_d1[26..18]
    dat_rsp_l1_flag <= dat_rsp_pd_d2[26..18]
    dat_rsp_l2_flag <= dat_rsp_pd_d3[26..18]
    dat_rsp_l3_flag <= dat_rsp_pd_d4[26..18]
    dat_rsp_l0_stripe_end <= dat_rsp_l0_flag[6]
    dat_rsp_l1_stripe_end <= dat_rsp_l1_flag[6]
    dat_rsp_l2_stripe_end <= dat_rsp_l2_flag[6]
    dat_rsp_l3_stripe_end <= dat_rsp_l3_flag[6]
    dat_rsp_sub_w <= dat_rsp_pd[1..0]
    dat_rsp_sub_h <= dat_rsp_pd[3..2]
    dat_rsp_sub_c <= dat_rsp_pd[4]
    dat_rsp_ch_end <= dat_rsp_pd[5]
    dat_rsp_bytes <= dat_rsp_pd[14..7]
    dat_rsp_cur_sub_h <= dat_rsp_pd[16..15]
    dat_rsp_rls <= dat_rsp_pd[17]
    dat_rsp_flag <= dat_rsp_pd[26..18]
    dat_rsp_batch_index <= dat_rsp_flag[4..0]
    dat_rsp_stripe_st <= dat_rsp_flag[5]
    dat_rsp_stripe_end <= dat_rsp_flag[6]
    dat_rsp_channel_end <= dat_rsp_flag[7]
    dat_rsp_layer_end <= dat_rsp_flag[8]
    rsp_sft_cnt_l0_sub <= mux(dat_l0c0_en, lit(8, width: 8), lit(0, width: 8))
    rsp_sft_cnt_l1_sub <= mux(dat_l1c0_en, lit(8, width: 8), lit(0, width: 8))
    rsp_sft_cnt_l2_sub <= mux(dat_l2c0_en, lit(8, width: 8), lit(0, width: 8))
    rsp_sft_cnt_l3_sub <= mux(dat_l3c0_en, lit(8, width: 8), lit(0, width: 8))
    _rsp_sft_cnt_l0_inc_36 = ((rsp_sft_cnt_l0.resize(9) + pixel_x_byte_stride.resize(9)).resize(9) - rsp_sft_cnt_l0_sub.resize(9))
    _rsp_sft_cnt_l0_inc_37 = mux((pixel_x_byte_stride.resize(8) > lit(8, width: 8)), lit(8, width: 9), _rsp_sft_cnt_l0_inc_36)
    rsp_sft_cnt_l0_inc <= _rsp_sft_cnt_l0_inc_37[7..0]
    mon_rsp_sft_cnt_l0_w <= _rsp_sft_cnt_l0_inc_37[8]
    _rsp_sft_cnt_l1_inc_38 = ((rsp_sft_cnt_l1.resize(9) + pixel_x_byte_stride.resize(9)).resize(9) - rsp_sft_cnt_l1_sub.resize(9))
    _rsp_sft_cnt_l1_inc_39 = mux((pixel_x_byte_stride.resize(8) > lit(8, width: 8)), lit(8, width: 9), _rsp_sft_cnt_l1_inc_38)
    rsp_sft_cnt_l1_inc <= _rsp_sft_cnt_l1_inc_39[7..0]
    mon_rsp_sft_cnt_l1_w <= _rsp_sft_cnt_l1_inc_39[8]
    _rsp_sft_cnt_l2_inc_40 = ((rsp_sft_cnt_l2.resize(9) + pixel_x_byte_stride.resize(9)).resize(9) - rsp_sft_cnt_l2_sub.resize(9))
    _rsp_sft_cnt_l2_inc_41 = mux((pixel_x_byte_stride.resize(8) > lit(8, width: 8)), lit(8, width: 9), _rsp_sft_cnt_l2_inc_40)
    rsp_sft_cnt_l2_inc <= _rsp_sft_cnt_l2_inc_41[7..0]
    mon_rsp_sft_cnt_l2_w <= _rsp_sft_cnt_l2_inc_41[8]
    _rsp_sft_cnt_l3_inc_42 = ((rsp_sft_cnt_l3.resize(9) + pixel_x_byte_stride.resize(9)).resize(9) - rsp_sft_cnt_l3_sub.resize(9))
    _rsp_sft_cnt_l3_inc_43 = mux((pixel_x_byte_stride.resize(8) > lit(8, width: 8)), lit(8, width: 9), _rsp_sft_cnt_l3_inc_42)
    rsp_sft_cnt_l3_inc <= _rsp_sft_cnt_l3_inc_43[7..0]
    mon_rsp_sft_cnt_l3_w <= _rsp_sft_cnt_l3_inc_43[8]
    dat_rsp_l0_block_end <= dat_rsp_l0_sub_c
    dat_rsp_l1_block_end <= dat_rsp_l1_sub_c
    dat_rsp_l2_block_end <= dat_rsp_l2_sub_c
    dat_rsp_l3_block_end <= dat_rsp_l3_sub_c
    _rsp_sft_cnt_l0_w_44 = mux((dat_rsp_l0_stripe_end & dat_rsp_l0_block_end), lit(8, width: 8), mux(dat_dummy_l0_en, (rsp_sft_cnt_l0_inc & lit(7, width: 8)), rsp_sft_cnt_l0_inc))
    _rsp_sft_cnt_l0_w_45 = mux((dat_rsp_l0_stripe_end & (~dat_rsp_l0_block_end)), rsp_sft_cnt_l0_ori, _rsp_sft_cnt_l0_w_44)
    rsp_sft_cnt_l0_w <= mux(layer_st, lit(8, width: 8), _rsp_sft_cnt_l0_w_45)
    _rsp_sft_cnt_l1_w_46 = mux((dat_rsp_l1_stripe_end & dat_rsp_l1_block_end), lit(8, width: 8), mux(dat_dummy_l1_en, (rsp_sft_cnt_l1_inc & lit(7, width: 8)), rsp_sft_cnt_l1_inc))
    _rsp_sft_cnt_l1_w_47 = mux((dat_rsp_l1_stripe_end & (~dat_rsp_l1_block_end)), rsp_sft_cnt_l1_ori, _rsp_sft_cnt_l1_w_46)
    rsp_sft_cnt_l1_w <= mux(layer_st, lit(8, width: 8), _rsp_sft_cnt_l1_w_47)
    _rsp_sft_cnt_l2_w_48 = mux((dat_rsp_l2_stripe_end & dat_rsp_l2_block_end), lit(8, width: 8), mux(dat_dummy_l2_en, (rsp_sft_cnt_l2_inc & lit(7, width: 8)), rsp_sft_cnt_l2_inc))
    _rsp_sft_cnt_l2_w_49 = mux((dat_rsp_l2_stripe_end & (~dat_rsp_l2_block_end)), rsp_sft_cnt_l2_ori, _rsp_sft_cnt_l2_w_48)
    rsp_sft_cnt_l2_w <= mux(layer_st, lit(8, width: 8), _rsp_sft_cnt_l2_w_49)
    _rsp_sft_cnt_l3_w_50 = mux((dat_rsp_l3_stripe_end & dat_rsp_l3_block_end), lit(8, width: 8), mux(dat_dummy_l3_en, (rsp_sft_cnt_l3_inc & lit(7, width: 8)), rsp_sft_cnt_l3_inc))
    _rsp_sft_cnt_l3_w_51 = mux((dat_rsp_l3_stripe_end & (~dat_rsp_l3_block_end)), rsp_sft_cnt_l3_ori, _rsp_sft_cnt_l3_w_50)
    rsp_sft_cnt_l3_w <= mux(layer_st, lit(8, width: 8), _rsp_sft_cnt_l3_w_51)
    rsp_sft_cnt_l0_en <= (layer_st | (is_img_d1[17] & dat_rsp_l0_pvld))
    rsp_sft_cnt_l1_en <= (layer_st | ((is_img_d1[18] & dat_rsp_l1_pvld) & (sub_h_total_g5 != lit(1, width: 3))))
    rsp_sft_cnt_l2_en <= (layer_st | ((is_img_d1[19] & dat_rsp_l2_pvld) & (sub_h_total_g5 == lit(4, width: 3))))
    rsp_sft_cnt_l3_en <= (layer_st | ((is_img_d1[20] & dat_rsp_l3_pvld) & (sub_h_total_g5 == lit(4, width: 3))))
    rsp_sft_cnt_l0_ori_en <= (layer_st | (((is_img_d1[21] & dat_rsp_l0_pvld) & dat_rsp_l0_stripe_end) & dat_rsp_l0_block_end))
    _rsp_sft_cnt_l1_ori_en_52 = ((((is_img_d1[22] & dat_rsp_l1_pvld) & dat_rsp_l1_stripe_end) & dat_rsp_l1_block_end) & (sub_h_total_g6 != lit(1, width: 3)))
    rsp_sft_cnt_l1_ori_en <= (layer_st | _rsp_sft_cnt_l1_ori_en_52)
    _rsp_sft_cnt_l2_ori_en_53 = ((((is_img_d1[23] & dat_rsp_l2_pvld) & dat_rsp_l2_stripe_end) & dat_rsp_l2_block_end) & (sub_h_total_g6 == lit(4, width: 3)))
    rsp_sft_cnt_l2_ori_en <= (layer_st | _rsp_sft_cnt_l2_ori_en_53)
    _rsp_sft_cnt_l3_ori_en_54 = ((((is_img_d1[24] & dat_rsp_l3_pvld) & dat_rsp_l3_stripe_end) & dat_rsp_l3_block_end) & (sub_h_total_g6 == lit(4, width: 3)))
    rsp_sft_cnt_l3_ori_en <= (layer_st | _rsp_sft_cnt_l3_ori_en_54)
    dat_rsp_pad_value <= pad_value[7..0].replicate(8)
    dat_rsp_l0c0 <= mux(dat_l0c0_dummy, dat_rsp_pad_value, dat_l0c0)
    dat_rsp_l1c0 <= mux(dat_l1c0_dummy, dat_rsp_pad_value, dat_l1c0)
    dat_rsp_l2c0 <= mux(dat_l2c0_dummy, dat_rsp_pad_value, dat_l2c0)
    dat_rsp_l3c0 <= mux(dat_l3c0_dummy, dat_rsp_pad_value, dat_l3c0)
    dat_rsp_l0c1 <= mux(dat_l0c1_dummy, dat_rsp_pad_value, dat_l0c1)
    dat_rsp_l1c1 <= mux(dat_l1c1_dummy, dat_rsp_pad_value, dat_l1c1)
    dat_rsp_l2c1 <= mux(dat_l2c1_dummy, dat_rsp_pad_value, dat_l2c1)
    dat_rsp_l3c1 <= mux(dat_l3c1_dummy, dat_rsp_pad_value, dat_l3c1)
    dat_rsp_conv_8b <= mux((is_winograd_d1[14] | is_img_d1[26]), lit(0, width: 64), dat_rsp_l0c0)
    dat_rsp_conv <= dat_rsp_conv_8b
    dat_rsp_l0_sft_in <= mux((~is_img_d1[27]), lit(0, width: 128), cat(dat_rsp_l0c0, dat_rsp_l0c1))
    dat_rsp_l1_sft_in <= mux((~is_img_d1[28]), lit(0, width: 128), cat(dat_rsp_l1c0, dat_rsp_l1c1))
    dat_rsp_l2_sft_in <= mux((~is_img_d1[29]), lit(0, width: 128), cat(dat_rsp_l2c0, dat_rsp_l2c1))
    dat_rsp_l3_sft_in <= mux((~is_img_d1[30]), lit(0, width: 128), cat(dat_rsp_l3c0, dat_rsp_l3c1))
    dat_rsp_l0_sft <= (dat_rsp_l0_sft_in >> cat(rsp_sft_cnt_l0, lit(0, width: 3)))[63..0]
    mon_dat_rsp_l0_sft <= (dat_rsp_l0_sft_in >> cat(rsp_sft_cnt_l0, lit(0, width: 3)))[127..64]
    dat_rsp_l1_sft <= (dat_rsp_l1_sft_in >> cat(rsp_sft_cnt_l1, lit(0, width: 3)))[63..0]
    mon_dat_rsp_l1_sft <= (dat_rsp_l1_sft_in >> cat(rsp_sft_cnt_l1, lit(0, width: 3)))[127..64]
    dat_rsp_l2_sft <= (dat_rsp_l2_sft_in >> cat(rsp_sft_cnt_l2, lit(0, width: 3)))[63..0]
    mon_dat_rsp_l2_sft <= (dat_rsp_l2_sft_in >> cat(rsp_sft_cnt_l2, lit(0, width: 3)))[127..64]
    dat_rsp_l3_sft <= (dat_rsp_l3_sft_in >> cat(rsp_sft_cnt_l3, lit(0, width: 3)))[63..0]
    mon_dat_rsp_l3_sft <= (dat_rsp_l3_sft_in >> cat(rsp_sft_cnt_l3, lit(0, width: 3)))[127..64]
    _dat_rsp_img_8b_55 = cat(
      dat_rsp_l3_sft[15..0], dat_rsp_l2_sft_d3[15..0], dat_rsp_l1_sft_d3[15..0],
      dat_rsp_l0_sft_d3[15..0]
    )
    _dat_rsp_img_8b_56 = case_expr(sub_h_total_g8, {
      4 => _dat_rsp_img_8b_55,
      2 => cat(dat_rsp_l1_sft[31..0], dat_rsp_l0_sft_d1[31..0])
    }, default: dat_rsp_l0_sft, width: 64)
    dat_rsp_img_8b <= mux((~is_img_d1[32]), lit(0, width: 64), _dat_rsp_img_8b_56)
    dat_rsp_img <= dat_rsp_img_8b
    dat_rsp_sft_d1_en <= (dat_rsp_l0_pvld & (sub_h_total_g9 != lit(1, width: 3)))
    dat_rsp_sft_d2_en <= (dat_rsp_l1_pvld & (sub_h_total_g9 == lit(4, width: 3)))
    dat_rsp_sft_d3_en <= (dat_rsp_l2_pvld & (sub_h_total_g9 == lit(4, width: 3)))
    dat_rsp_ori_mask <= (~(lit(255, width: 8) << dat_rsp_bytes))
    dat_rsp_cur_h_mask_p1 <= mux(dat_rsp_cur_sub_h.uge(lit(1, width: 2)), lit(255, width: 32), lit(0, width: 32)).resize(8)
    dat_rsp_cur_h_mask_p2 <= mux(dat_rsp_cur_sub_h.uge(lit(2, width: 2)), lit(15, width: 32), lit(0, width: 32))
    dat_rsp_cur_h_mask_p3 <= mux((dat_rsp_cur_sub_h == lit(3, width: 2)), lit(15, width: 32), lit(0, width: 32))
    dat_rsp_cur_h_e2_mask_8b <= cat(dat_rsp_cur_h_mask_p1[3..0], lit(1, width: 1).replicate(4))
    dat_rsp_cur_h_e4_mask_8b <= cat(
      dat_rsp_cur_h_mask_p3[1..0], dat_rsp_cur_h_mask_p2[1..0], dat_rsp_cur_h_mask_p1[1..0],
      lit(1, width: 1).replicate(2)
    )
    dat_rsp_mask_8b <= case_expr(sub_h_total_g11, {
      4 => (dat_rsp_ori_mask[1..0].replicate(4) & dat_rsp_cur_h_e4_mask_8b),
      2 => (dat_rsp_ori_mask[3..0].replicate(2) & dat_rsp_cur_h_e2_mask_8b)
    }, default: dat_rsp_ori_mask, width: 8)
    dat_rsp_data_w <= mux(is_img_d1[33], dat_rsp_img, dat_rsp_conv)
    dat_rsp_mask_val_int8 <= cat(
      reduce_or(dat_rsp_data_w[63..56]), reduce_or(dat_rsp_data_w[55..48]),
      reduce_or(dat_rsp_data_w[47..40]), reduce_or(dat_rsp_data_w[39..32]),
      reduce_or(dat_rsp_data_w[31..24]), reduce_or(dat_rsp_data_w[23..16]),
      reduce_or(dat_rsp_data_w[15..8]), reduce_or(dat_rsp_data_w[7..0])
    )
    dat_rsp_mask_w <= (dat_rsp_mask_8b & dat_rsp_mask_val_int8)
    dat_rsp_p1_vld_w <= lit(0, width: 1)
    dat_rsp_p0_vld_w <= (dat_rsp_pvld & (~is_winograd_d1[16]))
    dat_out_pvld_l0 <= dat_rsp_pvld
    dat_out_flag_l0 <= dat_rsp_flag
    dat_out_pvld_w <= mux(is_winograd_d1[17], dat_out_pvld_l5, dat_rsp_pvld)
    dat_out_flag_w <= mux(is_winograd_d1[18], dat_out_flag_l5, dat_rsp_flag)
    dat_out_bypass_p0_vld_w <= dat_rsp_p0_vld_w
    dat_out_bypass_mask_w <= dat_rsp_mask_w
    dat_out_bypass_data_w <= dat_rsp_data_w
    dat_out_wg_data <= lit(0, width: 64)
    dat_out_wg_mask <= lit(0, width: 8)
    dat_out_data <= mux(is_winograd_d1[20], dat_out_wg_data, dat_out_bypass_data)
    _dat_out_mask_57 = mux((~dat_out_pvld), lit(0, width: 32), mux(is_winograd_d1[21], dat_out_wg_mask.resize(32), dat_out_bypass_mask.resize(32)))
    dat_out_mask <= _dat_out_mask_57.resize(8)
    sc2mac_dat_pd_w <= mux((~dl_out_pvld), lit(0, width: 9), dl_out_flag)
    dat_out_bypass_data <= cat(
      dat_out_bypass_data_lane_56, dat_out_bypass_data_lane_48, dat_out_bypass_data_lane_40,
      dat_out_bypass_data_lane_32, dat_out_bypass_data_lane_24, dat_out_bypass_data_lane_16,
      dat_out_bypass_data_lane_8, dat_out_bypass_data_lane_0
    )
    h_offset_slice_w_11_0 <= (data_batch_w.resize(12) * y_dilate_w.resize(12)).resize(12)
    h_offset_slice_w <= cat(lit(0, width: 2), h_offset_slice_w_11_0)
    dat_req_flag_w <= cat(
      dat_req_layer_end, dat_req_channel_end, dat_req_stripe_end, dat_req_stripe_st,
      dat_req_batch_index
    )
    h_bias_reg_en_1_1 <= (layer_st | (dat_exec_valid & (is_winograd_d1[7] | is_img_d1[9])))
    h_bias_reg_en <= cat(h_bias_reg_en_1_1, dat_exec_valid)
    dat_req_pipe_pd <= cat(
      dat_req_pipe_flag, dat_req_pipe_rls, dat_req_pipe_sub_w_st, dat_req_pipe_dummy,
      dat_req_pipe_cur_sub_h, dat_req_pipe_bytes, lit(0, width: 1), dat_req_pipe_ch_end,
      dat_req_pipe_sub_c, dat_req_pipe_sub_h, dat_req_pipe_sub_w
    )
    dat_rsp_pd_d0 <= cat(
      dat_rsp_pipe_flag, dat_rsp_pipe_rls, dat_rsp_pipe_cur_sub_h, dat_rsp_pipe_bytes,
      lit(0, width: 1), dat_rsp_pipe_ch_end, dat_rsp_pipe_sub_c, dat_rsp_pipe_sub_h,
      dat_rsp_pipe_sub_w
    )
  end
end
