# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_IMG_pack.v:2 (fixed configuration)
class NvNvdlaCdmaImgPack < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_IMG_pack"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :img2sbuf_p0_rd_data, width: 64
  output :img2sbuf_p0_rd_addr, width: 8
  output :img2sbuf_p0_rd_en
  input :is_running
  input :layer_st
  input :pixel_bank, width: 6
  input :pixel_data_expand
  input :pixel_data_shrink
  input :pixel_early_end
  input :pixel_packed_10b
  input :pixel_planar
  input :pixel_planar0_sft, width: 3
  input :pixel_planar1_sft, width: 3
  input :pixel_precision, width: 2
  input :pixel_uint
  input :reg2dp_datain_channel, width: 13
  input :reg2dp_datain_width, width: 13
  input :reg2dp_mean_ax, width: 16
  input :reg2dp_mean_bv, width: 16
  input :reg2dp_mean_gu, width: 16
  input :reg2dp_mean_ry, width: 16
  input :reg2dp_pad_left, width: 5
  input :reg2dp_pad_right, width: 6
  input :sg2pack_data_entries, width: 15
  input :sg2pack_entry_end, width: 15
  input :sg2pack_entry_mid, width: 15
  input :sg2pack_entry_st, width: 15
  input :sg2pack_height_total, width: 13
  input :sg2pack_img_pd, width: 11
  input :sg2pack_img_pvld
  input :sg2pack_mn_enable
  input :sg2pack_sub_h_end, width: 4
  input :sg2pack_sub_h_mid, width: 4
  input :sg2pack_sub_h_st, width: 4
  input :status2dma_wr_idx, width: 15
  output :img2cvt_dat_wr_addr, width: 17
  output :img2cvt_dat_wr_data, width: 64
  output :img2cvt_mn_wr_data, width: 128
  output :img2cvt_dat_wr_pad_mask, width: 8
  output :img2cvt_dat_wr_en
  output :img2cvt_dat_wr_info_pd, width: 12
  output :img2status_dat_entries, width: 15
  output :img2status_dat_slices, width: 14
  output :img2status_dat_updt
  output :pack_is_done
  output :sg2pack_img_prdy

  wire :data_planar0_add, width: 6
  wire :data_planar0_cur_cnt, width: 14
  wire :data_planar0_p1_flag, width: 3
  wire :data_planar1_add, width: 6
  wire :data_planar1_cur_cnt, width: 14
  wire :data_planar1_p1_flag, width: 3
  wire :data_width_mark_1, width: 14
  wire :data_width_mark_2, width: 14
  wire :is_running_d1
  wire :lp_planar0_mask_sft, width: 3
  wire :lp_planar0_mask_sft_w, width: 3
  wire :lp_planar1_mask_sft, width: 3
  wire :lp_planar1_mask_sft_w, width: 3
  wire :rp_planar0_mask_sft, width: 3
  wire :rp_planar0_mask_sft_w, width: 3
  wire :rp_planar1_mask_sft, width: 3
  wire :rp_planar1_mask_sft_w, width: 3
  wire :zero_planar0_mask_sft, width: 3
  wire :zero_planar0_mask_sft_w, width: 3
  wire :zero_planar1_mask_sft, width: 3
  wire :zero_planar1_mask_sft_w, width: 3
  wire :mask_pad_planar0_c0_d1, width: 8
  wire :mask_pad_planar1_c0_d1, width: 8
  wire :mask_pad_planar1_c1_d1, width: 8
  wire :mn_mask_uv_hi_d1, width: 8
  wire :mn_mask_uv_lo_d1, width: 8
  wire :mn_mask_y_d1, width: 8
  wire :pad_left_d1, width: 5
  wire :pk_out_addr, width: 15
  wire :pk_out_data_entries, width: 15
  wire :pk_out_data_h0, width: 64
  wire :pk_out_data_slices, width: 4
  wire :pk_out_data_updt
  wire :pk_out_ext128
  wire :pk_out_mask, width: 4
  wire :pk_out_mean
  wire :pk_out_pad_mask_h0, width: 8
  wire :pk_out_sub_h, width: 3
  wire :pk_out_uint
  wire :pk_out_vld
  wire :pk_rsp_1st_height_d1
  wire :pk_rsp_layer_end_d1
  wire :pk_rsp_loop_end_d1
  wire :pk_rsp_one_line_end_d1
  wire :pk_rsp_planar0_c0_d1, width: 64
  wire :pk_rsp_planar1_c0_d1, width: 64
  wire :pk_rsp_planar1_c1_d1, width: 64
  wire :pk_rsp_sub_h_d1, width: 3
  wire :pk_rsp_sub_h_end_d1
  wire :pk_rsp_vld_d1
  wire :pk_rsp_wr_base, width: 15
  wire :pk_rsp_wr_cnt, width: 2
  wire :pk_rsp_wr_h_offset, width: 15
  wire :pk_rsp_wr_w_offset, width: 15
  wire :pk_rsp_wr_w_offset_ori, width: 15
  wire :rd_1st_height_d1
  wire :rd_height_cnt, width: 13
  wire :rd_layer_end_d1
  wire :rd_local_vld
  wire :rd_loop_cnt, width: 4
  wire :rd_loop_end_d1
  wire :rd_one_line_end_d1
  wire :rd_p0_addr_d1, width: 8
  wire :rd_p0_pad_mask_d1, width: 8
  wire :rd_p0_planar0_idx, width: 7
  wire :rd_p0_planar0_ori_idx, width: 7
  wire :rd_p0_planar1_idx, width: 7
  wire :rd_p0_planar1_ori_idx, width: 7
  wire :rd_p0_vld_d1
  wire :rd_p0_zero_mask_d1, width: 8
  wire :rd_p1_addr_d1, width: 8
  wire :rd_p1_pad_mask_d1, width: 8
  wire :rd_p1_planar0_idx, width: 7
  wire :rd_p1_planar0_ori_idx, width: 7
  wire :rd_p1_planar1_idx, width: 7
  wire :rd_p1_planar1_ori_idx, width: 7
  wire :rd_p1_vld_d1
  wire :rd_p1_zero_mask_d1, width: 8
  wire :rd_pburst_cnt, width: 2
  wire :rd_planar_cnt
  wire :rd_planar_d1
  wire :rd_sub_h_d1, width: 3
  wire :rd_sub_h_end_d1
  wire :rd_vld_d1
  wire :dat_l0, width: 64
  wire :dat_l1, width: 128
  wire :dat_l1_hi, width: 64
  wire :dat_l1_lo, width: 64
  wire :dat_yuv, width: 192
  wire :dat_8b_yuv, width: 192
  wire :data_planar0_add_w, width: 6
  wire :data_planar0_cur_cnt_w, width: 14
  wire :data_planar0_en
  wire :data_planar0_p0_cnt_w, width: 14
  wire :data_planar0_p0_cur_flag, width: 3
  wire :data_planar0_p0_lp_mask, width: 8
  wire :data_planar0_p0_pad_mask, width: 8
  wire :data_planar0_p0_rp_mask, width: 8
  wire :data_planar0_p0_zero_mask, width: 8
  wire :data_planar0_p1_cnt_w, width: 14
  wire :data_planar0_p1_cur_flag, width: 3
  wire :data_planar0_p1_flag_w, width: 3
  wire :data_planar0_p1_lp_mask, width: 8
  wire :data_planar0_p1_pad_mask, width: 8
  wire :data_planar0_p1_rp_mask, width: 8
  wire :data_planar0_p1_zero_mask, width: 8
  wire :data_planar1_add_w, width: 6
  wire :data_planar1_cur_cnt_w, width: 14
  wire :data_planar1_en
  wire :data_planar1_p0_cnt_w, width: 14
  wire :data_planar1_p0_cur_flag, width: 3
  wire :data_planar1_p0_lp_mask, width: 8
  wire :data_planar1_p0_pad_mask, width: 8
  wire :data_planar1_p0_rp_mask, width: 8
  wire :data_planar1_p0_zero_mask, width: 8
  wire :data_planar1_p1_cnt_w, width: 14
  wire :data_planar1_p1_cur_flag, width: 3
  wire :data_planar1_p1_flag_w, width: 3
  wire :data_planar1_p1_lp_mask, width: 8
  wire :data_planar1_p1_pad_mask, width: 8
  wire :data_planar1_p1_rp_mask, width: 8
  wire :data_planar1_p1_zero_mask, width: 8
  wire :data_width_mark_0, width: 14
  wire :data_width_mark_1_w, width: 14
  wire :data_width_mark_2_w, width: 14
  wire :img_layer_end
  wire :img_line_end
  wire :img_p0_burst, width: 4
  wire :img_p1_burst, width: 5
  wire :img_pd, width: 11
  wire :is_1st_height
  wire :is_addr_wrap
  wire :is_base_wrap
  wire :is_first_running
  wire :is_last_height
  wire :is_last_loop
  wire :is_last_pburst
  wire :is_last_planar
  wire :is_last_sub_h
  wire :mask_pad, width: 8
  wire :mask_zero, width: 8
  wire :mn_ch1, width: 128
  wire :mn_ch4, width: 128
  wire :mn_ch3, width: 384
  wire :mn_8b_myuv, width: 384
  wire :mn_ch1_4, width: 128
  wire :mn_8b_mnorm, width: 128
  wire :pk_rsp_mn_data_h0, width: 128
  wire :pk_mn_out_data_h0, width: 128
  wire :pk_mn_out_data, width: 128
  wire :mn_mask_uv, width: 16
  wire :mn_mask_uv_0_en
  wire :mn_mask_uv_1_en
  wire :mn_mask_uv_hi, width: 8
  wire :mn_mask_uv_lo, width: 8
  wire :mn_mask_y, width: 8
  wire :mn_mask_y_en
  wire :mn_mask_yuv, width: 24
  wire :mon_data_planar0_p0_cnt_w
  wire :mon_data_planar0_p1_cnt_w
  wire :mon_data_planar1_p0_cnt_w
  wire :mon_data_planar1_p1_cnt_w
  wire :mon_lp_planar0_mask_sft_w, width: 3
  wire :mon_lp_planar1_mask_sft_w, width: 3
  wire :mon_pk_rsp_wr_addr_wrap, width: 3
  wire :mon_pk_rsp_wr_base_wrap, width: 2
  wire :mon_pk_rsp_wr_cnt_w
  wire :mon_pk_rsp_wr_h_offset_w
  wire :mon_pk_rsp_wr_w_offset_w
  wire :mon_rd_loop_cnt_inc
  wire :mon_rd_loop_cnt_limit
  wire :mon_rp_planar0_mask_sft_w, width: 3
  wire :mon_rp_planar1_mask_sft_w, width: 3
  wire :mon_zero_planar0_mask_sft_w, width: 3
  wire :mon_zero_planar1_mask_sft_w, width: 3
  wire :pack_is_done_w
  wire :pad_mask_8b_yuv, width: 24
  wire :pad_mask_l0, width: 8
  wire :pad_mask_l1, width: 16
  wire :pad_mask_l1_hi, width: 8
  wire :pad_mask_l1_lo, width: 8
  wire :pad_mask_yuv, width: 24
  wire :pk_out_data, width: 64
  wire :pk_out_info_pd, width: 12
  wire :pk_out_pad_mask, width: 8
  wire :pk_rsp_1st_height
  wire :pk_rsp_cur_1st_height
  wire :pk_rsp_cur_layer_end
  wire :pk_rsp_cur_loop_end
  wire :pk_rsp_cur_one_line_end
  wire :pk_rsp_cur_sub_h, width: 3
  wire :pk_rsp_cur_sub_h_end
  wire :pk_rsp_cur_vld
  wire :pk_rsp_dat_mnorm, width: 64
  wire :pk_rsp_dat_normal, width: 64
  wire :pk_rsp_data_h0, width: 64
  wire :pk_rsp_data_h0_en
  wire :pk_rsp_data_updt
  wire :pk_rsp_early_end
  wire :pk_rsp_layer_end
  wire :pk_rsp_loop_end
  wire :pk_rsp_mn_data_h0_en
  wire :pk_rsp_mn_data_h1_en
  wire :pk_rsp_mn_sel, width: 8
  wire :pk_rsp_one_line_end
  wire :pk_rsp_out_sel, width: 5
  wire :pk_rsp_p0_data, width: 64
  wire :pk_rsp_p0_pad_mask, width: 8
  wire :pk_rsp_p0_zero_mask, width: 8
  wire :pk_rsp_p1_data, width: 64
  wire :pk_rsp_p1_pad_mask, width: 8
  wire :pk_rsp_p1_zero_mask, width: 8
  wire :pk_rsp_pad_mask_h0, width: 8
  wire :pk_rsp_pad_mask_norm, width: 8
  wire :pk_rsp_pipe_sel
  wire :pk_rsp_planar
  wire :pk_rsp_planar0_c0_en
  wire :pk_rsp_planar1_c0_en
  wire :pk_rsp_planar1_c1_en
  wire :pk_rsp_sub_h, width: 3
  wire :pk_rsp_sub_h_end
  wire :pk_rsp_vld
  wire :pk_rsp_vld_d1_w
  wire :pk_rsp_wr_addr, width: 15
  wire :pk_rsp_wr_addr_inc, width: 17
  wire :pk_rsp_wr_addr_wrap, width: 15
  wire :pk_rsp_wr_base_en
  wire :pk_rsp_wr_base_inc, width: 16
  wire :pk_rsp_wr_base_w, width: 15
  wire :pk_rsp_wr_base_wrap, width: 15
  wire :pk_rsp_wr_cnt_w, width: 2
  wire :pk_rsp_wr_entries, width: 15
  wire :pk_rsp_wr_h_offset_en
  wire :pk_rsp_wr_h_offset_w, width: 15
  wire :pk_rsp_wr_mask, width: 4
  wire :pk_rsp_wr_size_ori, width: 3
  wire :pk_rsp_wr_slices, width: 4
  wire :pk_rsp_wr_sub_addr, width: 2
  wire :pk_rsp_wr_vld
  wire :pk_rsp_wr_w_add, width: 3
  wire :pk_rsp_wr_w_offset_en
  wire :pk_rsp_wr_w_offset_ori_en
  wire :pk_rsp_wr_w_offset_w, width: 15
  wire :rd_height_cnt_inc, width: 14
  wire :rd_height_cnt_w, width: 13
  wire :rd_height_en
  wire :rd_height_end
  wire :rd_idx_add, width: 3
  wire :rd_line_end
  wire :rd_local_vld_w
  wire :rd_loop_cnt_inc, width: 4
  wire :rd_loop_cnt_limit, width: 4
  wire :rd_loop_cnt_w, width: 4
  wire :rd_loop_en
  wire :rd_loop_end
  wire :rd_p0_addr, width: 8
  wire :rd_p0_pad_mask, width: 8
  wire :rd_p0_planar0_idx_inc, width: 8
  wire :rd_p0_planar0_idx_w, width: 7
  wire :rd_p0_planar1_idx_inc, width: 8
  wire :rd_p0_planar1_idx_w, width: 7
  wire :rd_p0_vld
  wire :rd_p0_zero_mask, width: 8
  wire :rd_p1_addr, width: 8
  wire :rd_p1_pad_mask, width: 8
  wire :rd_p1_planar0_idx_inc, width: 8
  wire :rd_p1_planar0_idx_w, width: 7
  wire :rd_p1_planar1_idx_inc, width: 8
  wire :rd_p1_planar1_idx_w, width: 7
  wire :rd_p1_vld
  wire :rd_p1_zero_mask, width: 8
  wire :rd_pburst_cnt_w, width: 2
  wire :rd_pburst_en
  wire :rd_pburst_end
  wire :rd_pburst_limit, width: 2
  wire :rd_planar0_burst_end
  wire :rd_planar0_en
  wire :rd_planar0_line_end
  wire :rd_planar0_ori_en
  wire :rd_planar0_rd_mask
  wire :rd_planar1_rd_mask
  wire :rd_rd_mask
  wire :rd_planar1_burst_end
  wire :rd_planar1_en
  wire :rd_planar1_line_end
  wire :rd_planar1_ori_en
  wire :rd_planar_cnt_w
  wire :rd_planar_en
  wire :rd_planar_end
  wire :rd_sub_h_cnt, width: 3
  wire :rd_sub_h_end
  wire :rd_vld
  wire :rdat, width: 64
  wire :data_planar0_p0_flag_nex, width: 2
  wire :data_planar1_p0_flag_nex, width: 2
  wire :data_planar0_cnt_sub, width: 14
  wire :mon_data_planar0_cnt_sub
  wire :data_planar1_cnt_sub, width: 14
  wire :mon_data_planar1_cnt_sub
  wire :rd_vld_d2
  wire :rd_planar_d2
  wire :rd_sub_h_d2, width: 3
  wire :rd_sub_h_end_d2
  wire :rd_loop_end_d2
  wire :rd_one_line_end_d2
  wire :rd_1st_height_d2
  wire :rd_layer_end_d2
  wire :rd_p0_pad_mask_d2, width: 8
  wire :rd_p0_zero_mask_d2, width: 8
  wire :rd_vld_d3
  wire :rd_planar_d3
  wire :rd_sub_h_d3, width: 3
  wire :rd_sub_h_end_d3
  wire :rd_loop_end_d3
  wire :rd_one_line_end_d3
  wire :rd_1st_height_d3
  wire :rd_layer_end_d3
  wire :rd_p0_pad_mask_d3, width: 8
  wire :rd_p0_zero_mask_d3, width: 8
  wire :data_planar0_p0_cur_flag_0_0
  wire :data_planar0_p0_cur_flag_1_1
  wire :data_planar0_p0_cur_flag_2_2
  wire :data_planar1_p0_cur_flag_0_0
  wire :data_planar1_p0_cur_flag_1_1
  wire :data_planar1_p0_cur_flag_2_2
  wire :data_planar0_p0_flag_nex_0_0
  wire :data_planar0_p0_flag_nex_1_1
  wire :data_planar1_p0_flag_nex_0_0
  wire :data_planar1_p0_flag_nex_1_1
  wire :pk_rsp_dat_mnorm_7_0, width: 8
  wire :pk_rsp_dat_mnorm_15_8, width: 8
  wire :pk_rsp_dat_mnorm_23_16, width: 8
  wire :pk_rsp_dat_mnorm_31_24, width: 8
  wire :pk_rsp_dat_mnorm_39_32, width: 8
  wire :pk_rsp_dat_mnorm_47_40, width: 8
  wire :pk_rsp_dat_mnorm_55_48, width: 8
  wire :pk_rsp_dat_mnorm_63_56, width: 8
  wire :pk_rsp_out_sel_1_1
  wire :pk_rsp_out_sel_2_2
  wire :pk_rsp_out_sel_3_3
  wire :pk_rsp_out_sel_4_4
  wire :mn_8b_mnorm_15_0, width: 16
  wire :mn_8b_mnorm_31_16, width: 16
  wire :mn_8b_mnorm_47_32, width: 16
  wire :mn_8b_mnorm_63_48, width: 16
  wire :mn_8b_mnorm_79_64, width: 16
  wire :mn_8b_mnorm_95_80, width: 16
  wire :mn_8b_mnorm_111_96, width: 16
  wire :mn_8b_mnorm_127_112, width: 16
  wire :mn_8b_myuv_15_0, width: 16
  wire :mn_8b_myuv_31_16, width: 16
  wire :mn_8b_myuv_47_32, width: 16
  wire :mn_8b_myuv_63_48, width: 16
  wire :mn_8b_myuv_79_64, width: 16
  wire :mn_8b_myuv_95_80, width: 16
  wire :mn_8b_myuv_111_96, width: 16
  wire :mn_8b_myuv_127_112, width: 16
  wire :mn_8b_myuv_143_128, width: 16
  wire :mn_8b_myuv_159_144, width: 16
  wire :mn_8b_myuv_175_160, width: 16
  wire :mn_8b_myuv_191_176, width: 16
  wire :mn_8b_myuv_207_192, width: 16
  wire :mn_8b_myuv_223_208, width: 16
  wire :mn_8b_myuv_239_224, width: 16
  wire :mn_8b_myuv_255_240, width: 16
  wire :mn_8b_myuv_271_256, width: 16
  wire :mn_8b_myuv_287_272, width: 16
  wire :mn_8b_myuv_303_288, width: 16
  wire :mn_8b_myuv_319_304, width: 16
  wire :mn_8b_myuv_335_320, width: 16
  wire :mn_8b_myuv_351_336, width: 16
  wire :mn_8b_myuv_367_352, width: 16
  wire :mn_8b_myuv_383_368, width: 16
  wire :pk_rsp_mn_sel_0_0
  wire :pk_rsp_mn_sel_1_1
  wire :pk_rsp_mn_sel_2_2
  wire :pk_rsp_mn_sel_3_3
  wire :pk_rsp_mn_sel_4_4
  wire :pk_rsp_mn_sel_5_5
  wire :pk_rsp_mn_sel_6_6
  wire :pk_rsp_mn_sel_7_7

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_running_d1: 0 } do
    is_running_d1 <= is_running
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pad_left_d1: 0 } do
    pad_left_d1 <= case_expr(layer_st, {
      1 => reg2dp_pad_left,
      0 => pad_left_d1
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_width_mark_1: 0 } do
    data_width_mark_1 <= case_expr(layer_st, {
      1 => data_width_mark_1_w,
      0 => data_width_mark_1
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_width_mark_2: 0 } do
    data_width_mark_2 <= case_expr(layer_st, {
      1 => data_width_mark_2_w,
      0 => data_width_mark_2
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lp_planar0_mask_sft: 0 } do
    lp_planar0_mask_sft <= case_expr(is_first_running, {
      1 => lp_planar0_mask_sft_w,
      0 => lp_planar0_mask_sft
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lp_planar1_mask_sft: 0 } do
    lp_planar1_mask_sft <= case_expr(is_first_running, {
      1 => lp_planar1_mask_sft_w,
      0 => lp_planar1_mask_sft
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rp_planar0_mask_sft: 0 } do
    rp_planar0_mask_sft <= case_expr(is_first_running, {
      1 => rp_planar0_mask_sft_w,
      0 => rp_planar0_mask_sft
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rp_planar1_mask_sft: 0 } do
    rp_planar1_mask_sft <= case_expr(is_first_running, {
      1 => rp_planar1_mask_sft_w,
      0 => rp_planar1_mask_sft
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { zero_planar0_mask_sft: 0 } do
    zero_planar0_mask_sft <= case_expr(is_first_running, {
      1 => zero_planar0_mask_sft_w,
      0 => zero_planar0_mask_sft
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { zero_planar1_mask_sft: 0 } do
    zero_planar1_mask_sft <= case_expr(is_first_running, {
      1 => zero_planar1_mask_sft_w,
      0 => zero_planar1_mask_sft
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_planar0_add: 0 } do
    data_planar0_add <= case_expr(is_first_running, {
      1 => data_planar0_add_w,
      0 => data_planar0_add
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_planar1_add: 0 } do
    data_planar1_add <= case_expr(is_first_running, {
      1 => data_planar1_add_w,
      0 => data_planar1_add
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_height_cnt: 0 } do
    rd_height_cnt <= case_expr(rd_height_en, {
      1 => rd_height_cnt_w,
      0 => rd_height_cnt
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_loop_cnt: 0 } do
    rd_loop_cnt <= case_expr(rd_loop_en, {
      1 => rd_loop_cnt_w,
      0 => rd_loop_cnt
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_planar_cnt: 0 } do
    rd_planar_cnt <= case_expr(rd_planar_en, {
      1 => rd_planar_cnt_w,
      0 => rd_planar_cnt
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_pburst_cnt: 0 } do
    rd_pburst_cnt <= case_expr(rd_pburst_en, {
      1 => rd_pburst_cnt_w,
      0 => rd_pburst_cnt
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_local_vld: 0 } do
    rd_local_vld <= rd_local_vld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_vld_d1: 0 } do
    rd_vld_d1 <= rd_vld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_p0_vld_d1: 0 } do
    rd_p0_vld_d1 <= rd_p0_vld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_p0_planar0_idx: 0 } do
    rd_p0_planar0_idx <= case_expr(rd_planar0_en, {
      1 => rd_p0_planar0_idx_w,
      0 => rd_p0_planar0_idx
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_p0_planar1_idx: 0 } do
    rd_p0_planar1_idx <= case_expr(rd_planar1_en, {
      1 => rd_p0_planar1_idx_w,
      0 => rd_p0_planar1_idx
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_p0_planar0_ori_idx: 0 } do
    rd_p0_planar0_ori_idx <= case_expr(rd_planar0_ori_en, {
      1 => rd_p0_planar0_idx_w,
      0 => rd_p0_planar0_ori_idx
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_p0_planar1_ori_idx: 0 } do
    rd_p0_planar1_ori_idx <= case_expr(rd_planar1_ori_en, {
      1 => rd_p0_planar1_idx_w,
      0 => rd_p0_planar1_ori_idx
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_p0_addr_d1: 0 } do
    rd_p0_addr_d1 <= case_expr(rd_p0_vld, {
      1 => rd_p0_addr,
      0 => rd_p0_addr_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_planar0_cur_cnt: 0 } do
    data_planar0_cur_cnt <= case_expr(data_planar0_en, {
      1 => data_planar0_cur_cnt_w,
      0 => data_planar0_cur_cnt
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_planar1_cur_cnt: 0 } do
    data_planar1_cur_cnt <= case_expr(data_planar1_en, {
      1 => data_planar1_cur_cnt_w,
      0 => data_planar1_cur_cnt
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk do
    rd_p0_pad_mask_d1 <= case_expr(rd_vld, {
      1 => rd_p0_pad_mask,
      0 => rd_p0_pad_mask_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    rd_p0_zero_mask_d1 <= case_expr(rd_vld, {
      1 => rd_p0_zero_mask,
      0 => rd_p0_zero_mask_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_planar_d1: 0 } do
    rd_planar_d1 <= case_expr(rd_vld, {
      1 => rd_planar_cnt,
      0 => rd_planar_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_sub_h_d1: 0 } do
    rd_sub_h_d1 <= case_expr(rd_vld, {
      1 => rd_sub_h_cnt,
      0 => rd_sub_h_d1
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_sub_h_end_d1: 0 } do
    rd_sub_h_end_d1 <= case_expr(rd_vld, {
      1 => rd_sub_h_end,
      0 => rd_sub_h_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_loop_end_d1: 0 } do
    rd_loop_end_d1 <= case_expr(rd_vld, {
      1 => rd_loop_end,
      0 => rd_loop_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_one_line_end_d1: 0 } do
    rd_one_line_end_d1 <= case_expr(rd_vld, {
      1 => (((is_last_pburst & is_last_planar) & is_last_loop) & img_line_end),
      0 => rd_one_line_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_1st_height_d1: 0 } do
    rd_1st_height_d1 <= case_expr(rd_vld, {
      1 => is_1st_height,
      0 => rd_1st_height_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_layer_end_d1: 0 } do
    rd_layer_end_d1 <= case_expr(rd_vld, {
      1 => (img_layer_end & rd_height_end),
      0 => rd_layer_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_vld_d2: 0 } do
    rd_vld_d2 <= rd_vld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_planar_d2: 0 } do
    rd_planar_d2 <= case_expr(rd_vld_d1, {
      1 => rd_planar_d1,
      0 => rd_planar_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_sub_h_d2: 0 } do
    rd_sub_h_d2 <= case_expr(rd_vld_d1, {
      1 => rd_sub_h_d1,
      0 => rd_sub_h_d2
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_sub_h_end_d2: 0 } do
    rd_sub_h_end_d2 <= case_expr(rd_vld_d1, {
      1 => rd_sub_h_end_d1,
      0 => rd_sub_h_end_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_loop_end_d2: 0 } do
    rd_loop_end_d2 <= case_expr(rd_vld_d1, {
      1 => rd_loop_end_d1,
      0 => rd_loop_end_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_one_line_end_d2: 0 } do
    rd_one_line_end_d2 <= case_expr(rd_vld_d1, {
      1 => rd_one_line_end_d1,
      0 => rd_one_line_end_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_1st_height_d2: 0 } do
    rd_1st_height_d2 <= case_expr(rd_vld_d1, {
      1 => rd_1st_height_d1,
      0 => rd_1st_height_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_layer_end_d2: 0 } do
    rd_layer_end_d2 <= case_expr(rd_vld_d1, {
      1 => rd_layer_end_d1,
      0 => rd_layer_end_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk do
    rd_p0_pad_mask_d2 <= case_expr(rd_vld_d1, {
      1 => rd_p0_pad_mask_d1,
      0 => rd_p0_pad_mask_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    rd_p0_zero_mask_d2 <= case_expr(rd_vld_d1, {
      1 => rd_p0_zero_mask_d1,
      0 => rd_p0_zero_mask_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_vld_d3: 0 } do
    rd_vld_d3 <= rd_vld_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_planar_d3: 0 } do
    rd_planar_d3 <= case_expr(rd_vld_d2, {
      1 => rd_planar_d2,
      0 => rd_planar_d3
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_sub_h_d3: 0 } do
    rd_sub_h_d3 <= case_expr(rd_vld_d2, {
      1 => rd_sub_h_d2,
      0 => rd_sub_h_d3
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_sub_h_end_d3: 0 } do
    rd_sub_h_end_d3 <= case_expr(rd_vld_d2, {
      1 => rd_sub_h_end_d2,
      0 => rd_sub_h_end_d3
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_loop_end_d3: 0 } do
    rd_loop_end_d3 <= case_expr(rd_vld_d2, {
      1 => rd_loop_end_d2,
      0 => rd_loop_end_d3
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_one_line_end_d3: 0 } do
    rd_one_line_end_d3 <= case_expr(rd_vld_d2, {
      1 => rd_one_line_end_d2,
      0 => rd_one_line_end_d3
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_1st_height_d3: 0 } do
    rd_1st_height_d3 <= case_expr(rd_vld_d2, {
      1 => rd_1st_height_d2,
      0 => rd_1st_height_d3
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_layer_end_d3: 0 } do
    rd_layer_end_d3 <= case_expr(rd_vld_d2, {
      1 => rd_layer_end_d2,
      0 => rd_layer_end_d3
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk do
    rd_p0_pad_mask_d3 <= case_expr(rd_vld_d2, {
      1 => rd_p0_pad_mask_d2,
      0 => rd_p0_pad_mask_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    rd_p0_zero_mask_d3 <= case_expr(rd_vld_d2, {
      1 => rd_p0_zero_mask_d2,
      0 => rd_p0_zero_mask_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_vld_d1: 0 } do
    pk_rsp_vld_d1 <= pk_rsp_vld_d1_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_sub_h_d1: 0 } do
    pk_rsp_sub_h_d1 <= case_expr(pk_rsp_vld_d1_w, {
      1 => pk_rsp_sub_h,
      0 => pk_rsp_sub_h_d1
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_sub_h_end_d1: 0 } do
    pk_rsp_sub_h_end_d1 <= case_expr(pk_rsp_vld_d1_w, {
      1 => pk_rsp_sub_h_end,
      0 => pk_rsp_sub_h_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_loop_end_d1: 0 } do
    pk_rsp_loop_end_d1 <= case_expr(pk_rsp_vld_d1_w, {
      1 => pk_rsp_loop_end,
      0 => pk_rsp_loop_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_one_line_end_d1: 0 } do
    pk_rsp_one_line_end_d1 <= case_expr(pk_rsp_vld_d1_w, {
      1 => pk_rsp_one_line_end,
      0 => pk_rsp_one_line_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_1st_height_d1: 0 } do
    pk_rsp_1st_height_d1 <= case_expr(pk_rsp_vld_d1_w, {
      1 => pk_rsp_1st_height,
      0 => pk_rsp_1st_height_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_layer_end_d1: 0 } do
    pk_rsp_layer_end_d1 <= case_expr(pk_rsp_vld_d1_w, {
      1 => pk_rsp_layer_end,
      0 => pk_rsp_layer_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_wr_cnt: 0 } do
    pk_rsp_wr_cnt <= case_expr(pk_rsp_vld, {
      1 => pk_rsp_wr_cnt_w,
      0 => pk_rsp_wr_cnt
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_out_vld: 0 } do
    pk_out_vld <= pk_rsp_wr_vld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_out_sub_h: 0 } do
    pk_out_sub_h <= case_expr(pk_rsp_wr_vld, {
      1 => pk_rsp_cur_sub_h,
      0 => pk_out_sub_h
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_out_mask: 0 } do
    pk_out_mask <= case_expr(is_first_running, {
      1 => pk_rsp_wr_mask,
      0 => pk_out_mask
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_out_mean: 0 } do
    pk_out_mean <= case_expr(is_first_running, {
      1 => sg2pack_mn_enable,
      0 => pk_out_mean
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_out_uint: 0 } do
    pk_out_uint <= case_expr(is_first_running, {
      1 => pixel_uint,
      0 => pk_out_uint
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_planar0_c0_d1: 0 } do
    pk_rsp_planar0_c0_d1 <= case_expr(pk_rsp_planar0_c0_en, {
      1 => pk_rsp_dat_mnorm,
      0 => pk_rsp_planar0_c0_d1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_planar1_c0_d1: 0 } do
    pk_rsp_planar1_c0_d1 <= case_expr(pk_rsp_planar1_c0_en, {
      1 => pk_rsp_dat_mnorm,
      0 => pk_rsp_planar1_c0_d1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_planar1_c1_d1: 0 } do
    pk_rsp_planar1_c1_d1 <= case_expr(pk_rsp_planar1_c1_en, {
      1 => pk_rsp_dat_mnorm,
      0 => pk_rsp_planar1_c1_d1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mask_pad_planar0_c0_d1: 0 } do
    mask_pad_planar0_c0_d1 <= case_expr(pk_rsp_planar0_c0_en, {
      1 => mask_pad,
      0 => mask_pad_planar0_c0_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mask_pad_planar1_c0_d1: 0 } do
    mask_pad_planar1_c0_d1 <= case_expr(pk_rsp_planar1_c0_en, {
      1 => mask_pad,
      0 => mask_pad_planar1_c0_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mask_pad_planar1_c1_d1: 0 } do
    mask_pad_planar1_c1_d1 <= case_expr(pk_rsp_planar1_c1_en, {
      1 => mask_pad,
      0 => mask_pad_planar1_c1_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    pk_out_data_h0 <= case_expr(pk_rsp_data_h0_en, {
      1 => pk_rsp_data_h0,
      0 => pk_out_data_h0
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_out_pad_mask_h0: 0 } do
    pk_out_pad_mask_h0 <= case_expr(pk_rsp_data_h0_en, {
      1 => pk_rsp_pad_mask_h0,
      0 => pk_out_pad_mask_h0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mn_mask_y_d1: 0 } do
    mn_mask_y_d1 <= case_expr(mn_mask_y_en, {
      1 => mask_zero,
      0 => mn_mask_y_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mn_mask_uv_lo_d1: 0 } do
    mn_mask_uv_lo_d1 <= case_expr(mn_mask_uv_0_en, {
      1 => mask_zero,
      0 => mn_mask_uv_lo_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mn_mask_uv_hi_d1: 0 } do
    mn_mask_uv_hi_d1 <= case_expr(mn_mask_uv_1_en, {
      1 => mask_zero,
      0 => mn_mask_uv_hi_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    pk_mn_out_data_h0 <= case_expr(pk_rsp_mn_data_h0_en, {
      1 => pk_rsp_mn_data_h0,
      0 => pk_mn_out_data_h0
    }, default: lit(0, width: 128), width: 128)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_wr_base: 0 } do
    pk_rsp_wr_base <= case_expr(pk_rsp_wr_base_en, {
      1 => pk_rsp_wr_base_w,
      0 => pk_rsp_wr_base
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_wr_h_offset: 0 } do
    pk_rsp_wr_h_offset <= case_expr(pk_rsp_wr_h_offset_en, {
      1 => pk_rsp_wr_h_offset_w,
      0 => pk_rsp_wr_h_offset
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_wr_w_offset: 0 } do
    pk_rsp_wr_w_offset <= case_expr(pk_rsp_wr_w_offset_en, {
      1 => pk_rsp_wr_w_offset_w,
      0 => pk_rsp_wr_w_offset
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_rsp_wr_w_offset_ori: 0 } do
    pk_rsp_wr_w_offset_ori <= case_expr(pk_rsp_wr_w_offset_ori_en, {
      1 => pk_rsp_wr_w_offset_w,
      0 => pk_rsp_wr_w_offset_ori
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_out_addr: 0 } do
    pk_out_addr <= case_expr(pk_rsp_wr_vld, {
      1 => pk_rsp_wr_addr,
      0 => pk_out_addr
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_out_data_updt: 0 } do
    pk_out_data_updt <= pk_rsp_data_updt
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_out_data_entries: 0 } do
    pk_out_data_entries <= case_expr(pk_rsp_data_updt, {
      1 => pk_rsp_wr_entries,
      0 => pk_out_data_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pk_out_data_slices: 0 } do
    pk_out_data_slices <= case_expr(pk_rsp_data_updt, {
      1 => pk_rsp_wr_slices,
      0 => pk_out_data_slices
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pack_is_done: 1 } do
    pack_is_done <= pack_is_done_w
  end

  behavior do
    img_pd <= mux(sg2pack_img_pvld, sg2pack_img_pd, lit(0, width: 11))
    img_p0_burst <= img_pd[3..0]
    img_p1_burst <= img_pd[8..4]
    img_line_end <= img_pd[9]
    img_layer_end <= img_pd[10]
    is_first_running <= ((~is_running_d1) & is_running)
    data_width_mark_0 <= cat(lit(0, width: 1).replicate(9), pad_left_d1)
    data_width_mark_1_w <= ((reg2dp_pad_left.resize(14) + reg2dp_datain_width.resize(14)).resize(14) + lit(1, width: 14)).resize(14)
    _data_width_mark_2_w_1 = ((reg2dp_pad_left.resize(14) + reg2dp_datain_width.resize(14)).resize(14) + lit(1, width: 14)).resize(14)
    data_width_mark_2_w <= (_data_width_mark_2_w_1 + reg2dp_pad_right.resize(14)).resize(14)
    lp_planar0_mask_sft_w <= (cat(data_width_mark_0[2..0], lit(0, width: 3)) >> pixel_planar0_sft)[2..0]
    mon_lp_planar0_mask_sft_w <= (cat(data_width_mark_0[2..0], lit(0, width: 3)) >> pixel_planar0_sft)[5..3]
    lp_planar1_mask_sft_w <= (cat(data_width_mark_0[2..0], lit(0, width: 3)) >> pixel_planar1_sft)[2..0]
    mon_lp_planar1_mask_sft_w <= (cat(data_width_mark_0[2..0], lit(0, width: 3)) >> pixel_planar1_sft)[5..3]
    rp_planar0_mask_sft_w <= (cat(data_width_mark_1[2..0], lit(0, width: 3)) >> pixel_planar0_sft)[2..0]
    mon_rp_planar0_mask_sft_w <= (cat(data_width_mark_1[2..0], lit(0, width: 3)) >> pixel_planar0_sft)[5..3]
    rp_planar1_mask_sft_w <= (cat(data_width_mark_1[2..0], lit(0, width: 3)) >> pixel_planar1_sft)[2..0]
    mon_rp_planar1_mask_sft_w <= (cat(data_width_mark_1[2..0], lit(0, width: 3)) >> pixel_planar1_sft)[5..3]
    zero_planar0_mask_sft_w <= (cat(data_width_mark_2[2..0], lit(0, width: 3)) >> pixel_planar0_sft)[2..0]
    mon_zero_planar0_mask_sft_w <= (cat(data_width_mark_2[2..0], lit(0, width: 3)) >> pixel_planar0_sft)[5..3]
    zero_planar1_mask_sft_w <= (cat(data_width_mark_2[2..0], lit(0, width: 3)) >> pixel_planar1_sft)[2..0]
    mon_zero_planar1_mask_sft_w <= (cat(data_width_mark_2[2..0], lit(0, width: 3)) >> pixel_planar1_sft)[5..3]
    data_planar0_add_w <= (lit(1, width: 6) << pixel_planar0_sft)
    data_planar1_add_w <= (lit(1, width: 6) << pixel_planar1_sft)
    is_1st_height <= (~reduce_or(rd_height_cnt))
    is_last_height <= (rd_height_cnt == sg2pack_height_total)
    rd_height_cnt_inc <= (rd_height_cnt.resize(14) + lit(1, width: 14)).resize(14)
    rd_height_cnt_w <= mux(is_first_running, lit(0, width: 13), rd_height_cnt_inc[12..0])
    is_last_sub_h <= lit(1, width: 1)
    rd_sub_h_cnt <= lit(0, width: 3)
    rd_loop_cnt_limit <= img_p0_burst
    rd_loop_cnt_inc <= (rd_loop_cnt.resize(5) + lit(1, width: 5)).resize(5)[3..0]
    mon_rd_loop_cnt_inc <= (rd_loop_cnt.resize(5) + lit(1, width: 5)).resize(5)[4]
    is_last_loop <= rd_loop_cnt_inc.uge(rd_loop_cnt_limit)
    rd_loop_cnt_w <= mux((is_first_running | is_last_loop), lit(0, width: 4), rd_loop_cnt_inc)
    rd_planar_cnt_w <= mux((is_first_running | is_last_planar), lit(0, width: 1), (~rd_planar_cnt))
    is_last_planar <= ((~pixel_planar) | rd_planar_cnt)
    rd_pburst_limit <= mux((rd_planar_cnt & ((~is_last_loop) | (~img_p1_burst[0]))), lit(1, width: 2), lit(0, width: 2))
    is_last_pburst <= (rd_pburst_cnt == rd_pburst_limit)
    rd_pburst_cnt_w <= mux((is_first_running | is_last_pburst), lit(0, width: 2), (rd_pburst_cnt + lit(1, width: 2)).resize(2))
    sg2pack_img_prdy <= (rd_vld & rd_sub_h_end)
    rd_vld <= (sg2pack_img_pvld | rd_local_vld)
    rd_local_vld_w <= mux((~is_running), lit(0, width: 1), mux(rd_sub_h_end, lit(0, width: 1), mux(sg2pack_img_pvld, lit(1, width: 1), rd_local_vld)))
    rd_pburst_end <= (rd_vld & is_last_pburst)
    rd_planar_end <= ((rd_vld & is_last_pburst) & is_last_planar)
    rd_loop_end <= (((rd_vld & is_last_pburst) & is_last_planar) & is_last_loop)
    rd_sub_h_end <= ((((rd_vld & is_last_pburst) & is_last_planar) & is_last_loop) & is_last_sub_h)
    rd_line_end <= (((((rd_vld & is_last_pburst) & is_last_planar) & is_last_loop) & is_last_sub_h) & img_line_end)
    _rd_height_end_2 = (((((rd_vld & is_last_pburst) & is_last_planar) & is_last_loop) & is_last_sub_h) & img_line_end)
    rd_height_end <= (_rd_height_end_2 & is_last_height)
    rd_pburst_en <= (is_first_running | rd_vld)
    rd_planar_en <= (is_first_running | (rd_pburst_end & pixel_planar))
    rd_loop_en <= (is_first_running | rd_planar_end)
    rd_height_en <= (is_first_running | rd_line_end)
    rd_planar0_burst_end <= (((rd_vld & is_last_pburst) & (~rd_planar_cnt)) & is_last_loop)
    rd_planar1_burst_end <= (((rd_vld & is_last_pburst) & rd_planar_cnt) & is_last_loop)
    rd_planar0_line_end <= (((((rd_vld & is_last_pburst) & (~rd_planar_cnt)) & is_last_loop) & is_last_sub_h) & img_line_end)
    rd_planar1_line_end <= (((((rd_vld & is_last_pburst) & rd_planar_cnt) & is_last_loop) & is_last_sub_h) & img_line_end)
    rd_planar0_rd_mask <= lit(1, width: 1)
    rd_planar1_rd_mask <= lit(1, width: 1)
    rd_p0_vld <= (rd_vld & rd_rd_mask)
    rd_idx_add <= lit(1, width: 3)
    rd_rd_mask <= mux(rd_planar_cnt, rd_planar1_rd_mask, rd_planar0_rd_mask)
    rd_p0_planar0_idx_inc <= (rd_p0_planar0_idx.resize(8) + rd_idx_add.resize(8)).resize(8)
    rd_p0_planar1_idx_inc <= (rd_p0_planar1_idx.resize(8) + rd_idx_add.resize(8)).resize(8)
    rd_p0_planar0_idx_w <= mux(is_first_running, lit(0, width: 7), rd_p0_planar0_idx_inc[6..0])
    rd_p0_planar1_idx_w <= mux(is_first_running, lit(0, width: 7), rd_p0_planar1_idx_inc[6..0])
    rd_p0_addr <= mux((~rd_planar_cnt), cat(lit(0, width: 1), rd_p0_planar0_idx[0], rd_p0_planar0_idx[6..1]), cat(lit(1, width: 1), rd_p0_planar1_idx[0], rd_p0_planar1_idx[6..1]))
    rd_planar0_en <= (is_first_running | (rd_vld & (~rd_planar_cnt)))
    rd_planar1_en <= (is_first_running | (rd_vld & rd_planar_cnt))
    rd_planar0_ori_en <= is_first_running
    rd_planar1_ori_en <= is_first_running
    _data_planar0_p0_cnt_w_3 = (data_planar0_cur_cnt.resize(32) + (data_planar0_add.resize(32) * lit(1, width: 32)).resize(32)).resize(32)
    data_planar0_p0_cnt_w <= _data_planar0_p0_cnt_w_3.resize(15)[13..0]
    mon_data_planar0_p0_cnt_w <= _data_planar0_p0_cnt_w_3.resize(15)[14]
    _data_planar1_p0_cnt_w_4 = (data_planar1_cur_cnt.resize(32) + (data_planar1_add.resize(32) * lit(1, width: 32)).resize(32)).resize(32)
    data_planar1_p0_cnt_w <= _data_planar1_p0_cnt_w_4.resize(15)[13..0]
    mon_data_planar1_p0_cnt_w <= _data_planar1_p0_cnt_w_4.resize(15)[14]
    data_planar0_cur_cnt_w <= mux((is_first_running | rd_planar0_line_end), lit(0, width: 14), data_planar0_p0_cnt_w)
    data_planar1_cur_cnt_w <= mux((is_first_running | rd_planar1_line_end), lit(0, width: 14), data_planar1_p0_cnt_w)
    data_planar0_cnt_sub <= (data_planar0_p0_cnt_w.resize(15) - cat(lit(0, width: 8), data_planar0_add).resize(15))[13..0]
    mon_data_planar0_cnt_sub <= (data_planar0_p0_cnt_w.resize(15) - cat(lit(0, width: 8), data_planar0_add).resize(15))[14]
    _data_planar0_p0_lp_mask_5 = mux((~data_planar0_p0_flag_nex_0_0), (~(lit(255, width: 8) << lp_planar0_mask_sft)), lit(0, width: 8))
    data_planar0_p0_lp_mask <= mux((~data_planar0_p0_cur_flag_0_0), lit(255, width: 8), _data_planar0_p0_lp_mask_5)
    _data_planar0_p0_rp_mask_6 = mux((~data_planar0_p0_flag_nex_1_1), (lit(255, width: 8) << rp_planar0_mask_sft), lit(255, width: 8))
    data_planar0_p0_rp_mask <= mux((~data_planar0_p0_cur_flag_1_1), lit(0, width: 8), _data_planar0_p0_rp_mask_6)
    data_planar0_p0_zero_mask <= mux((~data_planar0_p0_cur_flag_2_2), lit(0, width: 8), (lit(255, width: 8) << zero_planar0_mask_sft))
    data_planar0_p0_pad_mask <= ((data_planar0_p0_lp_mask | data_planar0_p0_rp_mask) & (~data_planar0_p0_zero_mask))
    data_planar1_cnt_sub <= (data_planar1_p0_cnt_w.resize(15) - cat(lit(0, width: 8), data_planar1_add).resize(15))[13..0]
    mon_data_planar1_cnt_sub <= (data_planar1_p0_cnt_w.resize(15) - cat(lit(0, width: 8), data_planar1_add).resize(15))[14]
    _data_planar1_p0_lp_mask_7 = mux((~data_planar1_p0_flag_nex_0_0), (~(lit(255, width: 8) << lp_planar1_mask_sft)), lit(0, width: 8))
    data_planar1_p0_lp_mask <= mux((~data_planar1_p0_cur_flag_0_0), lit(255, width: 8), _data_planar1_p0_lp_mask_7)
    _data_planar1_p0_rp_mask_8 = mux((~data_planar1_p0_flag_nex_1_1), (lit(255, width: 8) << rp_planar1_mask_sft), lit(255, width: 8))
    data_planar1_p0_rp_mask <= mux((~data_planar1_p0_cur_flag_1_1), lit(0, width: 8), _data_planar1_p0_rp_mask_8)
    data_planar1_p0_zero_mask <= mux((~data_planar1_p0_cur_flag_2_2), lit(0, width: 8), (lit(255, width: 8) << zero_planar1_mask_sft))
    data_planar1_p0_pad_mask <= ((data_planar1_p0_lp_mask | data_planar1_p0_rp_mask) & (~data_planar1_p0_zero_mask))
    rd_p0_pad_mask <= mux((~rd_planar_cnt), data_planar0_p0_pad_mask, data_planar1_p0_pad_mask)
    rd_p0_zero_mask <= mux((~rd_planar_cnt), data_planar0_p0_zero_mask, data_planar1_p0_zero_mask)
    data_planar0_en <= (is_first_running | (rd_vld & (~rd_planar_cnt)))
    data_planar1_en <= (is_first_running | (rd_vld & rd_planar_cnt))
    img2sbuf_p0_rd_en <= rd_p0_vld_d1
    img2sbuf_p0_rd_addr <= rd_p0_addr_d1
    pk_rsp_vld <= rd_vld_d3
    pk_rsp_planar <= rd_planar_d3
    pk_rsp_sub_h <= rd_sub_h_d3
    pk_rsp_sub_h_end <= rd_sub_h_end_d3
    pk_rsp_loop_end <= rd_loop_end_d3
    pk_rsp_one_line_end <= rd_one_line_end_d3
    pk_rsp_1st_height <= rd_1st_height_d3
    pk_rsp_layer_end <= rd_layer_end_d3
    pk_rsp_p0_pad_mask <= rd_p0_pad_mask_d3
    pk_rsp_p0_zero_mask <= rd_p0_zero_mask_d3
    pk_rsp_early_end <= (pixel_early_end & pk_rsp_one_line_end)
    pk_rsp_vld_d1_w <= ((pk_rsp_vld & pixel_planar) & (~pk_rsp_early_end))
    pk_rsp_p0_data <= img2sbuf_p0_rd_data
    pk_rsp_pipe_sel <= ((~pixel_planar) | (pk_rsp_vld & pk_rsp_early_end))
    pk_rsp_cur_vld <= mux(pk_rsp_pipe_sel, pk_rsp_vld, pk_rsp_vld_d1)
    pk_rsp_cur_sub_h <= mux(pk_rsp_pipe_sel, pk_rsp_sub_h, pk_rsp_sub_h_d1)
    pk_rsp_cur_sub_h_end <= mux(pk_rsp_pipe_sel, pk_rsp_sub_h_end, pk_rsp_sub_h_end_d1)
    pk_rsp_cur_loop_end <= mux(pk_rsp_pipe_sel, pk_rsp_loop_end, pk_rsp_loop_end_d1)
    pk_rsp_cur_one_line_end <= mux(pk_rsp_pipe_sel, pk_rsp_one_line_end, pk_rsp_one_line_end_d1)
    pk_rsp_cur_1st_height <= mux(pk_rsp_pipe_sel, pk_rsp_1st_height, pk_rsp_1st_height_d1)
    pk_rsp_cur_layer_end <= mux(pk_rsp_pipe_sel, pk_rsp_layer_end, pk_rsp_layer_end_d1)
    pk_rsp_wr_vld <= pk_rsp_cur_vld
    _pk_rsp_wr_cnt_w_9 = mux((is_first_running | (~pk_rsp_planar)), lit(0, width: 3), (pk_rsp_wr_cnt.resize(3) + lit(1, width: 3)).resize(3))
    pk_rsp_wr_cnt_w <= _pk_rsp_wr_cnt_w_9[1..0]
    mon_pk_rsp_wr_cnt_w <= _pk_rsp_wr_cnt_w_9[2]
    pk_rsp_wr_size_ori <= lit(1, width: 3)
    pk_rsp_wr_mask <= lit(1, width: 4)
    rdat <= pk_rsp_p0_data
    mask_zero <= pk_rsp_p0_zero_mask
    mask_pad <= pk_rsp_p0_pad_mask
    pk_rsp_dat_normal <= rdat
    dat_l0 <= pk_rsp_planar0_c0_d1
    dat_l1_lo <= mux(pk_rsp_planar1_c0_en, pk_rsp_dat_mnorm, pk_rsp_planar1_c0_d1)
    dat_l1_hi <= mux(pk_rsp_planar1_c1_en, pk_rsp_dat_mnorm, pk_rsp_planar1_c1_d1)
    dat_l1 <= cat(dat_l1_hi, dat_l1_lo)
    dat_8b_yuv <= cat(
      dat_l1[127..112], dat_l0[63..56], dat_l1[111..96], dat_l0[55..48], dat_l1[95..80],
      dat_l0[47..40], dat_l1[79..64], dat_l0[39..32], dat_l1[63..48], dat_l0[31..24], dat_l1[47..32],
      dat_l0[23..16], dat_l1[31..16], dat_l0[15..8], dat_l1[15..0], dat_l0[7..0]
    )
    dat_yuv <= dat_8b_yuv
    _pk_rsp_data_h0_10 = ((pk_rsp_out_sel_1_1.replicate(64) & pk_rsp_dat_mnorm) | (pk_rsp_out_sel_2_2.replicate(64) & dat_yuv[63..0]))
    pk_rsp_data_h0 <= ((_pk_rsp_data_h0_10 | (pk_rsp_out_sel_3_3.replicate(64) & dat_yuv[127..64])) | (pk_rsp_out_sel_4_4.replicate(64) & dat_yuv[191..128]))
    pk_rsp_pad_mask_norm <= mask_pad
    pad_mask_l0 <= mask_pad_planar0_c0_d1
    pad_mask_l1_lo <= mux(pk_rsp_planar1_c0_en, mask_pad, mask_pad_planar1_c0_d1)
    pad_mask_l1_hi <= mux(pk_rsp_planar1_c1_en, mask_pad, mask_pad_planar1_c1_d1)
    pad_mask_l1 <= cat(pad_mask_l1_hi, pad_mask_l1_lo)
    pad_mask_8b_yuv <= cat(
      cat(pad_mask_l1[15..14], pad_mask_l0[7]), cat(pad_mask_l1[13..12], pad_mask_l0[6]),
      cat(pad_mask_l1[11..10], pad_mask_l0[5]), cat(pad_mask_l1[9..8], pad_mask_l0[4]),
      cat(pad_mask_l1[7..6], pad_mask_l0[3]), cat(pad_mask_l1[5..4], pad_mask_l0[2]),
      cat(pad_mask_l1[3..2], pad_mask_l0[1]), cat(pad_mask_l1[1..0], pad_mask_l0[0])
    )
    pad_mask_yuv <= pad_mask_8b_yuv
    _pk_rsp_pad_mask_h0_11 = ((pk_rsp_out_sel_1_1.replicate(8) & pk_rsp_pad_mask_norm) | (pk_rsp_out_sel_2_2.replicate(8) & pad_mask_yuv[7..0]))
    pk_rsp_pad_mask_h0 <= ((_pk_rsp_pad_mask_h0_11 | (pk_rsp_out_sel_3_3.replicate(8) & pad_mask_yuv[15..8])) | (pk_rsp_out_sel_4_4.replicate(8) & pad_mask_yuv[23..16]))
    pk_rsp_planar0_c0_en <= ((pk_rsp_vld & pixel_planar) & (~pk_rsp_planar))
    pk_rsp_planar1_c0_en <= (((pk_rsp_vld & pixel_planar) & pk_rsp_planar) & (pk_rsp_wr_cnt == lit(0, width: 2)))
    pk_rsp_planar1_c1_en <= (((pk_rsp_vld & pixel_planar) & pk_rsp_planar) & (pk_rsp_wr_cnt == lit(1, width: 2)))
    pk_rsp_data_h0_en <= pk_rsp_wr_vld
    pk_out_data <= pk_out_data_h0
    pk_out_pad_mask <= pk_out_pad_mask_h0
    mn_mask_y <= mn_mask_y_d1
    mn_mask_uv_lo <= mux(mn_mask_uv_0_en, mask_zero, mn_mask_uv_lo_d1)
    mn_mask_uv_hi <= mux(mn_mask_uv_1_en, mask_zero, mn_mask_uv_hi_d1)
    mn_mask_uv <= cat(mn_mask_uv_hi, mn_mask_uv_lo)
    mn_mask_yuv <= cat(
      mn_mask_uv[15..14], mn_mask_y[7], mn_mask_uv[13..12], mn_mask_y[6], mn_mask_uv[11..10],
      mn_mask_y[5], mn_mask_uv[9..8], mn_mask_y[4], mn_mask_uv[7..6], mn_mask_y[3], mn_mask_uv[5..4],
      mn_mask_y[2], mn_mask_uv[3..2], mn_mask_y[1], mn_mask_uv[1..0], mn_mask_y[0]
    )
    mn_ch1 <= reg2dp_mean_ry.replicate(8)
    mn_ch4 <= cat(reg2dp_mean_ax, reg2dp_mean_bv, reg2dp_mean_gu, reg2dp_mean_ry).replicate(2)
    mn_ch3 <= cat(reg2dp_mean_bv, reg2dp_mean_gu, reg2dp_mean_ry).replicate(8)
    mn_ch1_4 <= mux((~reduce_or(reg2dp_datain_channel)), mn_ch1, mn_ch4)
    _pk_rsp_mn_data_h0_12 = cat(
      mn_8b_myuv_127_112, mn_8b_myuv_111_96, mn_8b_myuv_95_80, mn_8b_myuv_79_64, mn_8b_myuv_63_48,
      mn_8b_myuv_47_32, mn_8b_myuv_31_16, mn_8b_myuv_15_0
    )
    _pk_rsp_mn_data_h0_13 = ((pk_rsp_mn_sel_0_0.replicate(128) & mn_8b_mnorm) | (pk_rsp_mn_sel_2_2.replicate(128) & _pk_rsp_mn_data_h0_12))
    _pk_rsp_mn_data_h0_14 = cat(
      mn_8b_myuv_255_240, mn_8b_myuv_239_224, mn_8b_myuv_223_208, mn_8b_myuv_207_192,
      mn_8b_myuv_191_176, mn_8b_myuv_175_160, mn_8b_myuv_159_144, mn_8b_myuv_143_128
    )
    _pk_rsp_mn_data_h0_15 = cat(
      mn_8b_myuv_383_368, mn_8b_myuv_367_352, mn_8b_myuv_351_336, mn_8b_myuv_335_320,
      mn_8b_myuv_319_304, mn_8b_myuv_303_288, mn_8b_myuv_287_272, mn_8b_myuv_271_256
    )
    pk_rsp_mn_data_h0 <= ((_pk_rsp_mn_data_h0_13 | (pk_rsp_mn_sel_4_4.replicate(128) & _pk_rsp_mn_data_h0_14)) | (pk_rsp_mn_sel_6_6.replicate(128) & _pk_rsp_mn_data_h0_15))
    mn_mask_y_en <= pk_rsp_planar0_c0_en
    mn_mask_uv_0_en <= pk_rsp_planar1_c0_en
    mn_mask_uv_1_en <= pk_rsp_planar1_c1_en
    pk_rsp_mn_data_h0_en <= pk_rsp_wr_vld
    pk_rsp_mn_data_h1_en <= (pk_rsp_wr_vld & ((~reduce_or(pixel_precision)) | pixel_packed_10b))
    pk_mn_out_data <= pk_mn_out_data_h0
    pk_rsp_wr_entries <= mux(pk_rsp_cur_1st_height, sg2pack_entry_st, mux(pk_rsp_cur_layer_end, sg2pack_entry_end, sg2pack_entry_mid))
    pk_rsp_wr_slices <= mux(pk_rsp_cur_1st_height, sg2pack_sub_h_st, mux(pk_rsp_cur_layer_end, sg2pack_sub_h_end, sg2pack_sub_h_mid))
    pk_rsp_wr_base_inc <= mux(is_first_running, cat(lit(0, width: 1), status2dma_wr_idx), (pk_rsp_wr_base.resize(16) + pk_rsp_wr_entries.resize(16)).resize(16))
    is_base_wrap <= pk_rsp_wr_base_inc[15..9].uge(cat(lit(0, width: 1).replicate(1), pixel_bank))
    _pk_rsp_wr_base_wrap_16 = (pk_rsp_wr_base_inc.resize(17) - cat(lit(0, width: 1), pixel_bank, lit(0, width: 1).replicate(9)).resize(17))
    pk_rsp_wr_base_wrap <= _pk_rsp_wr_base_wrap_16[14..0]
    mon_pk_rsp_wr_base_wrap <= _pk_rsp_wr_base_wrap_16[16..15]
    pk_rsp_wr_base_w <= mux(is_base_wrap, pk_rsp_wr_base_wrap, pk_rsp_wr_base_inc[14..0])
    pk_rsp_wr_base_en <= (is_first_running | ((pk_rsp_wr_vld & pk_rsp_cur_one_line_end) & pk_rsp_cur_sub_h_end))
    _pk_rsp_wr_h_offset_w_17 = mux((is_first_running | pk_rsp_cur_sub_h_end), lit(0, width: 16), (pk_rsp_wr_h_offset.resize(16) + sg2pack_data_entries.resize(16)).resize(16))
    pk_rsp_wr_h_offset_w <= _pk_rsp_wr_h_offset_w_17[14..0]
    mon_pk_rsp_wr_h_offset_w <= _pk_rsp_wr_h_offset_w_17[15]
    pk_rsp_wr_h_offset_en <= (is_first_running | (pk_rsp_wr_vld & pk_rsp_cur_loop_end))
    pk_rsp_wr_w_add <= pk_rsp_wr_size_ori
    _pk_rsp_wr_w_offset_w_18 = mux((pk_rsp_cur_loop_end & (~pk_rsp_cur_sub_h_end)), pk_rsp_wr_w_offset_ori.resize(16), (pk_rsp_wr_w_offset.resize(16) + pk_rsp_wr_w_add.resize(16)).resize(16))
    _pk_rsp_wr_w_offset_w_19 = mux((is_first_running | (pk_rsp_cur_one_line_end & pk_rsp_cur_sub_h_end)), lit(0, width: 16), _pk_rsp_wr_w_offset_w_18)
    pk_rsp_wr_w_offset_w <= _pk_rsp_wr_w_offset_w_19[14..0]
    mon_pk_rsp_wr_w_offset_w <= _pk_rsp_wr_w_offset_w_19[15]
    pk_rsp_wr_w_offset_en <= (is_first_running | pk_rsp_wr_vld)
    pk_rsp_wr_w_offset_ori_en <= is_first_running
    pk_rsp_wr_addr_inc <= ((pk_rsp_wr_base.resize(17) + pk_rsp_wr_h_offset.resize(17)).resize(17) + pk_rsp_wr_w_offset.resize(17)).resize(17)
    is_addr_wrap <= pk_rsp_wr_addr_inc[16..9].uge(cat(lit(0, width: 1).replicate(2), pixel_bank))
    _pk_rsp_wr_addr_wrap_20 = (pk_rsp_wr_addr_inc.resize(18) - cat(lit(0, width: 2), pixel_bank, lit(0, width: 1).replicate(9)).resize(18))
    pk_rsp_wr_addr_wrap <= _pk_rsp_wr_addr_wrap_20[14..0]
    mon_pk_rsp_wr_addr_wrap <= _pk_rsp_wr_addr_wrap_20[17..15]
    pk_rsp_wr_addr <= mux(is_addr_wrap, pk_rsp_wr_addr_wrap, pk_rsp_wr_addr_inc[14..0])
    pk_rsp_data_updt <= ((pk_rsp_wr_vld & pk_rsp_cur_one_line_end) & pk_rsp_cur_sub_h_end)
    img2status_dat_updt <= pk_out_data_updt
    img2status_dat_slices <= cat(lit(0, width: 1).replicate(10), pk_out_data_slices)
    img2status_dat_entries <= pk_out_data_entries
    img2cvt_dat_wr_en <= pk_out_vld
    img2cvt_dat_wr_info_pd <= pk_out_info_pd
    img2cvt_dat_wr_addr <= cat(lit(0, width: 2), pk_out_addr)
    img2cvt_dat_wr_data <= pk_out_data
    img2cvt_mn_wr_data <= pk_mn_out_data
    img2cvt_dat_wr_pad_mask <= pk_out_pad_mask
    pack_is_done_w <= mux(is_first_running, lit(0, width: 1), mux((pk_rsp_wr_vld & pk_rsp_cur_layer_end), lit(1, width: 1), pack_is_done))
    data_planar0_p0_cur_flag_0_0 <= (data_planar0_p0_cnt_w > data_width_mark_0)
    data_planar0_p0_cur_flag_1_1 <= (data_planar0_p0_cnt_w > data_width_mark_1)
    data_planar0_p0_cur_flag_2_2 <= (data_planar0_p0_cnt_w > data_width_mark_2)
    data_planar0_p0_cur_flag <= cat(data_planar0_p0_cur_flag_2_2, data_planar0_p0_cur_flag_1_1, data_planar0_p0_cur_flag_0_0)
    data_planar1_p0_cur_flag_0_0 <= (data_planar1_p0_cnt_w > data_width_mark_0)
    data_planar1_p0_cur_flag_1_1 <= (data_planar1_p0_cnt_w > data_width_mark_1)
    data_planar1_p0_cur_flag_2_2 <= (data_planar1_p0_cnt_w > data_width_mark_2)
    data_planar1_p0_cur_flag <= cat(data_planar1_p0_cur_flag_2_2, data_planar1_p0_cur_flag_1_1, data_planar1_p0_cur_flag_0_0)
    data_planar0_p0_flag_nex_0_0 <= (data_planar0_cnt_sub > data_width_mark_0)
    data_planar0_p0_flag_nex_1_1 <= (data_planar0_cnt_sub > data_width_mark_1)
    data_planar0_p0_flag_nex <= cat(data_planar0_p0_flag_nex_1_1, data_planar0_p0_flag_nex_0_0)
    data_planar1_p0_flag_nex_0_0 <= (data_planar1_cnt_sub > data_width_mark_0)
    data_planar1_p0_flag_nex_1_1 <= (data_planar1_cnt_sub > data_width_mark_1)
    data_planar1_p0_flag_nex <= cat(data_planar1_p0_flag_nex_1_1, data_planar1_p0_flag_nex_0_0)
    pk_out_info_pd <= cat(
      pk_out_sub_h, pk_out_uint, pk_out_mean, lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      pk_out_mask
    )
    pk_rsp_dat_mnorm_7_0 <= mux(((pixel_packed_10b | mask_zero[0]) | mask_pad[0]), lit(0, width: 8), pk_rsp_dat_normal[7..0])
    pk_rsp_dat_mnorm_15_8 <= mux(((pixel_packed_10b | mask_zero[1]) | mask_pad[1]), lit(0, width: 8), pk_rsp_dat_normal[15..8])
    pk_rsp_dat_mnorm_23_16 <= mux(((pixel_packed_10b | mask_zero[2]) | mask_pad[2]), lit(0, width: 8), pk_rsp_dat_normal[23..16])
    pk_rsp_dat_mnorm_31_24 <= mux(((pixel_packed_10b | mask_zero[3]) | mask_pad[3]), lit(0, width: 8), pk_rsp_dat_normal[31..24])
    pk_rsp_dat_mnorm_39_32 <= mux(((pixel_packed_10b | mask_zero[4]) | mask_pad[4]), lit(0, width: 8), pk_rsp_dat_normal[39..32])
    pk_rsp_dat_mnorm_47_40 <= mux(((pixel_packed_10b | mask_zero[5]) | mask_pad[5]), lit(0, width: 8), pk_rsp_dat_normal[47..40])
    pk_rsp_dat_mnorm_55_48 <= mux(((pixel_packed_10b | mask_zero[6]) | mask_pad[6]), lit(0, width: 8), pk_rsp_dat_normal[55..48])
    pk_rsp_dat_mnorm_63_56 <= mux(((pixel_packed_10b | mask_zero[7]) | mask_pad[7]), lit(0, width: 8), pk_rsp_dat_normal[63..56])
    pk_rsp_dat_mnorm <= cat(
      pk_rsp_dat_mnorm_63_56, pk_rsp_dat_mnorm_55_48, pk_rsp_dat_mnorm_47_40, pk_rsp_dat_mnorm_39_32,
      pk_rsp_dat_mnorm_31_24, pk_rsp_dat_mnorm_23_16, pk_rsp_dat_mnorm_15_8, pk_rsp_dat_mnorm_7_0
    )
    pk_rsp_out_sel_1_1 <= ((~pixel_planar) & (~pixel_packed_10b))
    pk_rsp_out_sel_2_2 <= (pixel_planar & (pk_rsp_wr_cnt == lit(0, width: 2)))
    pk_rsp_out_sel_3_3 <= (pixel_planar & (pk_rsp_wr_cnt == lit(1, width: 2)))
    pk_rsp_out_sel_4_4 <= (pixel_planar & (pk_rsp_wr_cnt == lit(2, width: 2)))
    pk_rsp_out_sel <= cat(
      pk_rsp_out_sel_4_4, pk_rsp_out_sel_3_3, pk_rsp_out_sel_2_2, pk_rsp_out_sel_1_1,
      pixel_packed_10b
    )
    mn_8b_mnorm_15_0 <= mux(mask_zero[0], lit(0, width: 16), mn_ch1_4[15..0])
    mn_8b_mnorm_31_16 <= mux(mask_zero[1], lit(0, width: 16), mn_ch1_4[31..16])
    mn_8b_mnorm_47_32 <= mux(mask_zero[2], lit(0, width: 16), mn_ch1_4[47..32])
    mn_8b_mnorm_63_48 <= mux(mask_zero[3], lit(0, width: 16), mn_ch1_4[63..48])
    mn_8b_mnorm_79_64 <= mux(mask_zero[4], lit(0, width: 16), mn_ch1_4[79..64])
    mn_8b_mnorm_95_80 <= mux(mask_zero[5], lit(0, width: 16), mn_ch1_4[95..80])
    mn_8b_mnorm_111_96 <= mux(mask_zero[6], lit(0, width: 16), mn_ch1_4[111..96])
    mn_8b_mnorm_127_112 <= mux(mask_zero[7], lit(0, width: 16), mn_ch1_4[127..112])
    mn_8b_mnorm <= cat(
      mn_8b_mnorm_127_112, mn_8b_mnorm_111_96, mn_8b_mnorm_95_80, mn_8b_mnorm_79_64,
      mn_8b_mnorm_63_48, mn_8b_mnorm_47_32, mn_8b_mnorm_31_16, mn_8b_mnorm_15_0
    )
    mn_8b_myuv_15_0 <= mux(mn_mask_yuv[0], lit(0, width: 16), mn_ch3[15..0])
    mn_8b_myuv_31_16 <= mux(mn_mask_yuv[1], lit(0, width: 16), mn_ch3[31..16])
    mn_8b_myuv_47_32 <= mux(mn_mask_yuv[2], lit(0, width: 16), mn_ch3[47..32])
    mn_8b_myuv_63_48 <= mux(mn_mask_yuv[3], lit(0, width: 16), mn_ch3[63..48])
    mn_8b_myuv_79_64 <= mux(mn_mask_yuv[4], lit(0, width: 16), mn_ch3[79..64])
    mn_8b_myuv_95_80 <= mux(mn_mask_yuv[5], lit(0, width: 16), mn_ch3[95..80])
    mn_8b_myuv_111_96 <= mux(mn_mask_yuv[6], lit(0, width: 16), mn_ch3[111..96])
    mn_8b_myuv_127_112 <= mux(mn_mask_yuv[7], lit(0, width: 16), mn_ch3[127..112])
    mn_8b_myuv_143_128 <= mux(mn_mask_yuv[8], lit(0, width: 16), mn_ch3[143..128])
    mn_8b_myuv_159_144 <= mux(mn_mask_yuv[9], lit(0, width: 16), mn_ch3[159..144])
    mn_8b_myuv_175_160 <= mux(mn_mask_yuv[10], lit(0, width: 16), mn_ch3[175..160])
    mn_8b_myuv_191_176 <= mux(mn_mask_yuv[11], lit(0, width: 16), mn_ch3[191..176])
    mn_8b_myuv_207_192 <= mux(mn_mask_yuv[12], lit(0, width: 16), mn_ch3[207..192])
    mn_8b_myuv_223_208 <= mux(mn_mask_yuv[13], lit(0, width: 16), mn_ch3[223..208])
    mn_8b_myuv_239_224 <= mux(mn_mask_yuv[14], lit(0, width: 16), mn_ch3[239..224])
    mn_8b_myuv_255_240 <= mux(mn_mask_yuv[15], lit(0, width: 16), mn_ch3[255..240])
    mn_8b_myuv_271_256 <= mux(mn_mask_yuv[16], lit(0, width: 16), mn_ch3[271..256])
    mn_8b_myuv_287_272 <= mux(mn_mask_yuv[17], lit(0, width: 16), mn_ch3[287..272])
    mn_8b_myuv_303_288 <= mux(mn_mask_yuv[18], lit(0, width: 16), mn_ch3[303..288])
    mn_8b_myuv_319_304 <= mux(mn_mask_yuv[19], lit(0, width: 16), mn_ch3[319..304])
    mn_8b_myuv_335_320 <= mux(mn_mask_yuv[20], lit(0, width: 16), mn_ch3[335..320])
    mn_8b_myuv_351_336 <= mux(mn_mask_yuv[21], lit(0, width: 16), mn_ch3[351..336])
    mn_8b_myuv_367_352 <= mux(mn_mask_yuv[22], lit(0, width: 16), mn_ch3[367..352])
    mn_8b_myuv_383_368 <= mux(mn_mask_yuv[23], lit(0, width: 16), mn_ch3[383..368])
    mn_8b_myuv <= cat(
      mn_8b_myuv_383_368, mn_8b_myuv_367_352, mn_8b_myuv_351_336, mn_8b_myuv_335_320,
      mn_8b_myuv_319_304, mn_8b_myuv_303_288, mn_8b_myuv_287_272, mn_8b_myuv_271_256,
      mn_8b_myuv_255_240, mn_8b_myuv_239_224, mn_8b_myuv_223_208, mn_8b_myuv_207_192,
      mn_8b_myuv_191_176, mn_8b_myuv_175_160, mn_8b_myuv_159_144, mn_8b_myuv_143_128,
      mn_8b_myuv_127_112, mn_8b_myuv_111_96, mn_8b_myuv_95_80, mn_8b_myuv_79_64, mn_8b_myuv_63_48,
      mn_8b_myuv_47_32, mn_8b_myuv_31_16, mn_8b_myuv_15_0
    )
    pk_rsp_mn_sel_0_0 <= ((~pixel_planar) & (pixel_packed_10b | (~reduce_or(pixel_precision))))
    pk_rsp_mn_sel_1_1 <= (((~pixel_planar) & (~pixel_packed_10b)) & reduce_or(pixel_precision))
    pk_rsp_mn_sel_2_2 <= ((pixel_planar & (pk_rsp_wr_cnt == lit(0, width: 2))) & (~reduce_or(pixel_precision)))
    pk_rsp_mn_sel_3_3 <= ((pixel_planar & (pk_rsp_wr_cnt == lit(0, width: 2))) & reduce_or(pixel_precision))
    pk_rsp_mn_sel_4_4 <= ((pixel_planar & (pk_rsp_wr_cnt == lit(1, width: 2))) & (~reduce_or(pixel_precision)))
    pk_rsp_mn_sel_5_5 <= ((pixel_planar & (pk_rsp_wr_cnt == lit(1, width: 2))) & reduce_or(pixel_precision))
    pk_rsp_mn_sel_6_6 <= ((pixel_planar & (pk_rsp_wr_cnt == lit(2, width: 2))) & (~reduce_or(pixel_precision)))
    pk_rsp_mn_sel_7_7 <= ((pixel_planar & (pk_rsp_wr_cnt == lit(2, width: 2))) & reduce_or(pixel_precision))
    pk_rsp_mn_sel <= cat(
      pk_rsp_mn_sel_7_7, pk_rsp_mn_sel_6_6, pk_rsp_mn_sel_5_5, pk_rsp_mn_sel_4_4, pk_rsp_mn_sel_3_3,
      pk_rsp_mn_sel_2_2, pk_rsp_mn_sel_1_1, pk_rsp_mn_sel_0_0
    )
  end
end
