# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_regfile.v:2 (fixed configuration)
class NvNvdlaCdmaRegfile < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_regfile"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :csb2cdma_req_pd, width: 63
  input :csb2cdma_req_pvld
  input :dp2reg_dat_flush_done
  input :dp2reg_dc_rd_latency, width: 32
  input :dp2reg_dc_rd_stall, width: 32
  input :dp2reg_done
  input :dp2reg_img_rd_latency, width: 32
  input :dp2reg_img_rd_stall, width: 32
  input :dp2reg_inf_data_num, width: 32
  input :dp2reg_inf_weight_num, width: 32
  input :dp2reg_nan_data_num, width: 32
  input :dp2reg_nan_weight_num, width: 32
  input :dp2reg_wg_rd_latency, width: 32
  input :dp2reg_wg_rd_stall, width: 32
  input :dp2reg_wt_flush_done
  input :dp2reg_wt_rd_latency, width: 32
  input :dp2reg_wt_rd_stall, width: 32
  output :cdma2csb_resp_pd, width: 34
  output :cdma2csb_resp_valid
  output :csb2cdma_req_prdy
  output :dp2reg_consumer
  output :reg2dp_arb_weight, width: 4
  output :reg2dp_arb_wmb, width: 4
  output :reg2dp_batch_stride, width: 32
  output :reg2dp_batches, width: 5
  output :reg2dp_byte_per_kernel, width: 18
  output :reg2dp_conv_mode
  output :reg2dp_conv_x_stride, width: 3
  output :reg2dp_conv_y_stride, width: 3
  output :reg2dp_cvt_en
  output :reg2dp_cvt_offset, width: 16
  output :reg2dp_cvt_scale, width: 16
  output :reg2dp_cvt_truncate, width: 6
  output :reg2dp_cya, width: 32
  output :reg2dp_data_bank, width: 5
  output :reg2dp_data_reuse
  output :reg2dp_datain_addr_high_0, width: 32
  output :reg2dp_datain_addr_high_1, width: 32
  output :reg2dp_datain_addr_low_0, width: 32
  output :reg2dp_datain_addr_low_1, width: 32
  output :reg2dp_datain_channel, width: 13
  output :reg2dp_datain_format
  output :reg2dp_datain_height, width: 13
  output :reg2dp_datain_height_ext, width: 13
  output :reg2dp_datain_ram_type
  output :reg2dp_datain_width, width: 13
  output :reg2dp_datain_width_ext, width: 13
  output :reg2dp_dma_en
  output :reg2dp_entries, width: 14
  output :reg2dp_grains, width: 12
  output :reg2dp_in_precision, width: 2
  output :reg2dp_line_packed
  output :reg2dp_line_stride, width: 32
  output :reg2dp_mean_ax, width: 16
  output :reg2dp_mean_bv, width: 16
  output :reg2dp_mean_format
  output :reg2dp_mean_gu, width: 16
  output :reg2dp_mean_ry, width: 16
  output :reg2dp_nan_to_zero
  output :reg2dp_op_en
  output :reg2dp_pad_bottom, width: 6
  output :reg2dp_pad_left, width: 5
  output :reg2dp_pad_right, width: 6
  output :reg2dp_pad_top, width: 5
  output :reg2dp_pad_value, width: 16
  output :reg2dp_pixel_format, width: 6
  output :reg2dp_pixel_mapping
  output :reg2dp_pixel_sign_override
  output :reg2dp_pixel_x_offset, width: 5
  output :reg2dp_pixel_y_offset, width: 3
  output :reg2dp_proc_precision, width: 2
  output :reg2dp_rsv_height, width: 3
  output :reg2dp_rsv_per_line, width: 10
  output :reg2dp_rsv_per_uv_line, width: 10
  output :reg2dp_rsv_y_index, width: 5
  output :reg2dp_skip_data_rls
  output :reg2dp_skip_weight_rls
  output :reg2dp_surf_packed
  output :reg2dp_surf_stride, width: 32
  output :reg2dp_uv_line_stride, width: 32
  output :reg2dp_weight_addr_high, width: 32
  output :reg2dp_weight_addr_low, width: 32
  output :reg2dp_weight_bank, width: 5
  output :reg2dp_weight_bytes, width: 32
  output :reg2dp_weight_format
  output :reg2dp_weight_kernel, width: 13
  output :reg2dp_weight_ram_type
  output :reg2dp_weight_reuse
  output :reg2dp_wgs_addr_high, width: 32
  output :reg2dp_wgs_addr_low, width: 32
  output :reg2dp_wmb_addr_high, width: 32
  output :reg2dp_wmb_addr_low, width: 32
  output :reg2dp_wmb_bytes, width: 28
  output :slcg_op_en, width: 8

  wire :csb_rresp_error
  wire :csb_rresp_pd_w, width: 34
  wire :csb_rresp_rdat, width: 32
  wire :csb_wresp_error
  wire :csb_wresp_pd_w, width: 34
  wire :csb_wresp_rdat, width: 32
  wire :d0_reg_offset, width: 24
  wire :d0_reg_rd_data, width: 32
  wire :d0_reg_wr_data, width: 32
  wire :d0_reg_wr_en
  wire :d1_reg_offset, width: 24
  wire :d1_reg_rd_data, width: 32
  wire :d1_reg_wr_data, width: 32
  wire :d1_reg_wr_en
  wire :dp2reg_consumer_w
  wire :reg2dp_d0_batch_stride, width: 32
  wire :reg2dp_d0_batches, width: 5
  wire :reg2dp_d0_byte_per_kernel, width: 18
  wire :reg2dp_d0_conv_mode
  wire :reg2dp_d0_conv_x_stride, width: 3
  wire :reg2dp_d0_conv_y_stride, width: 3
  wire :reg2dp_d0_cvt_en
  wire :reg2dp_d0_cvt_offset, width: 16
  wire :reg2dp_d0_cvt_scale, width: 16
  wire :reg2dp_d0_cvt_truncate, width: 6
  wire :reg2dp_d0_cya, width: 32
  wire :reg2dp_d0_data_bank, width: 5
  wire :reg2dp_d0_data_reuse
  wire :reg2dp_d0_datain_addr_high_0, width: 32
  wire :reg2dp_d0_datain_addr_high_1, width: 32
  wire :reg2dp_d0_datain_addr_low_0, width: 32
  wire :reg2dp_d0_datain_addr_low_1, width: 32
  wire :reg2dp_d0_datain_channel, width: 13
  wire :reg2dp_d0_datain_format
  wire :reg2dp_d0_datain_height, width: 13
  wire :reg2dp_d0_datain_height_ext, width: 13
  wire :reg2dp_d0_datain_ram_type
  wire :reg2dp_d0_datain_width, width: 13
  wire :reg2dp_d0_datain_width_ext, width: 13
  wire :reg2dp_d0_dma_en
  wire :reg2dp_d0_entries, width: 14
  wire :reg2dp_d0_grains, width: 12
  wire :reg2dp_d0_in_precision, width: 2
  wire :reg2dp_d0_line_packed
  wire :reg2dp_d0_line_stride, width: 32
  wire :reg2dp_d0_mean_ax, width: 16
  wire :reg2dp_d0_mean_bv, width: 16
  wire :reg2dp_d0_mean_format
  wire :reg2dp_d0_mean_gu, width: 16
  wire :reg2dp_d0_mean_ry, width: 16
  wire :reg2dp_d0_nan_to_zero
  wire :reg2dp_d0_op_en_trigger
  wire :reg2dp_d0_pad_bottom, width: 6
  wire :reg2dp_d0_pad_left, width: 5
  wire :reg2dp_d0_pad_right, width: 6
  wire :reg2dp_d0_pad_top, width: 5
  wire :reg2dp_d0_pad_value, width: 16
  wire :reg2dp_d0_pixel_format, width: 6
  wire :reg2dp_d0_pixel_mapping
  wire :reg2dp_d0_pixel_sign_override
  wire :reg2dp_d0_pixel_x_offset, width: 5
  wire :reg2dp_d0_pixel_y_offset, width: 3
  wire :reg2dp_d0_proc_precision, width: 2
  wire :reg2dp_d0_rsv_height, width: 3
  wire :reg2dp_d0_rsv_per_line, width: 10
  wire :reg2dp_d0_rsv_per_uv_line, width: 10
  wire :reg2dp_d0_rsv_y_index, width: 5
  wire :reg2dp_d0_skip_data_rls
  wire :reg2dp_d0_skip_weight_rls
  wire :reg2dp_d0_surf_packed
  wire :reg2dp_d0_surf_stride, width: 32
  wire :reg2dp_d0_uv_line_stride, width: 32
  wire :reg2dp_d0_weight_addr_high, width: 32
  wire :reg2dp_d0_weight_addr_low, width: 32
  wire :reg2dp_d0_weight_bank, width: 5
  wire :reg2dp_d0_weight_bytes, width: 32
  wire :reg2dp_d0_weight_format
  wire :reg2dp_d0_weight_kernel, width: 13
  wire :reg2dp_d0_weight_ram_type
  wire :reg2dp_d0_weight_reuse
  wire :reg2dp_d0_wgs_addr_high, width: 32
  wire :reg2dp_d0_wgs_addr_low, width: 32
  wire :reg2dp_d0_wmb_addr_high, width: 32
  wire :reg2dp_d0_wmb_addr_low, width: 32
  wire :reg2dp_d0_wmb_bytes, width: 28
  wire :reg2dp_d1_batch_stride, width: 32
  wire :reg2dp_d1_batches, width: 5
  wire :reg2dp_d1_byte_per_kernel, width: 18
  wire :reg2dp_d1_conv_mode
  wire :reg2dp_d1_conv_x_stride, width: 3
  wire :reg2dp_d1_conv_y_stride, width: 3
  wire :reg2dp_d1_cvt_en
  wire :reg2dp_d1_cvt_offset, width: 16
  wire :reg2dp_d1_cvt_scale, width: 16
  wire :reg2dp_d1_cvt_truncate, width: 6
  wire :reg2dp_d1_cya, width: 32
  wire :reg2dp_d1_data_bank, width: 5
  wire :reg2dp_d1_data_reuse
  wire :reg2dp_d1_datain_addr_high_0, width: 32
  wire :reg2dp_d1_datain_addr_high_1, width: 32
  wire :reg2dp_d1_datain_addr_low_0, width: 32
  wire :reg2dp_d1_datain_addr_low_1, width: 32
  wire :reg2dp_d1_datain_channel, width: 13
  wire :reg2dp_d1_datain_format
  wire :reg2dp_d1_datain_height, width: 13
  wire :reg2dp_d1_datain_height_ext, width: 13
  wire :reg2dp_d1_datain_ram_type
  wire :reg2dp_d1_datain_width, width: 13
  wire :reg2dp_d1_datain_width_ext, width: 13
  wire :reg2dp_d1_dma_en
  wire :reg2dp_d1_entries, width: 14
  wire :reg2dp_d1_grains, width: 12
  wire :reg2dp_d1_in_precision, width: 2
  wire :reg2dp_d1_line_packed
  wire :reg2dp_d1_line_stride, width: 32
  wire :reg2dp_d1_mean_ax, width: 16
  wire :reg2dp_d1_mean_bv, width: 16
  wire :reg2dp_d1_mean_format
  wire :reg2dp_d1_mean_gu, width: 16
  wire :reg2dp_d1_mean_ry, width: 16
  wire :reg2dp_d1_nan_to_zero
  wire :reg2dp_d1_op_en_trigger
  wire :reg2dp_d1_pad_bottom, width: 6
  wire :reg2dp_d1_pad_left, width: 5
  wire :reg2dp_d1_pad_right, width: 6
  wire :reg2dp_d1_pad_top, width: 5
  wire :reg2dp_d1_pad_value, width: 16
  wire :reg2dp_d1_pixel_format, width: 6
  wire :reg2dp_d1_pixel_mapping
  wire :reg2dp_d1_pixel_sign_override
  wire :reg2dp_d1_pixel_x_offset, width: 5
  wire :reg2dp_d1_pixel_y_offset, width: 3
  wire :reg2dp_d1_proc_precision, width: 2
  wire :reg2dp_d1_rsv_height, width: 3
  wire :reg2dp_d1_rsv_per_line, width: 10
  wire :reg2dp_d1_rsv_per_uv_line, width: 10
  wire :reg2dp_d1_rsv_y_index, width: 5
  wire :reg2dp_d1_skip_data_rls
  wire :reg2dp_d1_skip_weight_rls
  wire :reg2dp_d1_surf_packed
  wire :reg2dp_d1_surf_stride, width: 32
  wire :reg2dp_d1_uv_line_stride, width: 32
  wire :reg2dp_d1_weight_addr_high, width: 32
  wire :reg2dp_d1_weight_addr_low, width: 32
  wire :reg2dp_d1_weight_bank, width: 5
  wire :reg2dp_d1_weight_bytes, width: 32
  wire :reg2dp_d1_weight_format
  wire :reg2dp_d1_weight_kernel, width: 13
  wire :reg2dp_d1_weight_ram_type
  wire :reg2dp_d1_weight_reuse
  wire :reg2dp_d1_wgs_addr_high, width: 32
  wire :reg2dp_d1_wgs_addr_low, width: 32
  wire :reg2dp_d1_wmb_addr_high, width: 32
  wire :reg2dp_d1_wmb_addr_low, width: 32
  wire :reg2dp_d1_wmb_bytes, width: 28
  wire :reg2dp_op_en_reg_w, width: 3
  wire :reg2dp_producer
  wire :reg_offset, width: 24
  wire :reg_rd_data, width: 32
  wire :reg_rd_en
  wire :reg_wr_data, width: 32
  wire :reg_wr_en
  wire :req_addr, width: 22
  wire :req_level, width: 2
  wire :req_nposted
  wire :req_srcpriv
  wire :req_wdat, width: 32
  wire :req_wrbe, width: 4
  wire :req_write
  wire :s_reg_offset, width: 24
  wire :s_reg_rd_data, width: 32
  wire :s_reg_wr_data, width: 32
  wire :s_reg_wr_en
  wire :select_d0
  wire :select_d1
  wire :select_s
  wire :slcg_op_en_d0, width: 8
  wire :dp2reg_d0_clr
  wire :dp2reg_d0_dat_rd_latency, width: 32
  wire :dp2reg_d0_dat_rd_latency_w, width: 32
  wire :dp2reg_d0_dat_rd_stall, width: 32
  wire :dp2reg_d0_dat_rd_stall_w, width: 32
  wire :dp2reg_d0_inf_data_num, width: 32
  wire :dp2reg_d0_inf_data_num_w, width: 32
  wire :dp2reg_d0_inf_weight_num, width: 32
  wire :dp2reg_d0_inf_weight_num_w, width: 32
  wire :dp2reg_d0_nan_data_num, width: 32
  wire :dp2reg_d0_nan_data_num_w, width: 32
  wire :dp2reg_d0_nan_weight_num, width: 32
  wire :dp2reg_d0_nan_weight_num_w, width: 32
  wire :dp2reg_d0_reg
  wire :dp2reg_d0_set
  wire :dp2reg_d0_wt_rd_latency, width: 32
  wire :dp2reg_d0_wt_rd_latency_w, width: 32
  wire :dp2reg_d0_wt_rd_stall, width: 32
  wire :dp2reg_d0_wt_rd_stall_w, width: 32
  wire :dp2reg_d1_clr
  wire :dp2reg_d1_dat_rd_latency, width: 32
  wire :dp2reg_d1_dat_rd_latency_w, width: 32
  wire :dp2reg_d1_dat_rd_stall, width: 32
  wire :dp2reg_d1_dat_rd_stall_w, width: 32
  wire :dp2reg_d1_inf_data_num, width: 32
  wire :dp2reg_d1_inf_data_num_w, width: 32
  wire :dp2reg_d1_inf_weight_num, width: 32
  wire :dp2reg_d1_inf_weight_num_w, width: 32
  wire :dp2reg_d1_nan_data_num, width: 32
  wire :dp2reg_d1_nan_data_num_w, width: 32
  wire :dp2reg_d1_nan_weight_num, width: 32
  wire :dp2reg_d1_nan_weight_num_w, width: 32
  wire :dp2reg_d1_reg
  wire :dp2reg_d1_set
  wire :dp2reg_d1_wt_rd_latency, width: 32
  wire :dp2reg_d1_wt_rd_latency_w, width: 32
  wire :dp2reg_d1_wt_rd_stall, width: 32
  wire :dp2reg_d1_wt_rd_stall_w, width: 32
  wire :dp2reg_flush_done
  wire :dp2reg_status_0, width: 2
  wire :dp2reg_status_1, width: 2
  wire :reg2dp_d0_op_en
  wire :reg2dp_d0_op_en_w
  wire :reg2dp_d1_op_en
  wire :reg2dp_d1_op_en_w
  wire :reg2dp_op_en_ori
  wire :reg2dp_op_en_reg, width: 3
  wire :req_pd, width: 63
  wire :req_pvld
  wire :slcg_op_en_d1, width: 8
  wire :slcg_op_en_d2, width: 8
  wire :slcg_op_en_d3, width: 8
  wire :u_single_reg_reg_rd_data, width: 32
  wire :u_single_reg_reg_offset, width: 12
  wire :u_single_reg_arb_weight, width: 4
  wire :u_single_reg_arb_wmb, width: 4
  wire :u_dual_reg_d0_reg_rd_data, width: 32
  wire :u_dual_reg_d0_reg_offset, width: 12
  wire :u_dual_reg_d0_data_bank, width: 5
  wire :u_dual_reg_d0_weight_bank, width: 5
  wire :u_dual_reg_d0_batches, width: 5
  wire :u_dual_reg_d0_batch_stride, width: 32
  wire :u_dual_reg_d0_conv_x_stride, width: 3
  wire :u_dual_reg_d0_conv_y_stride, width: 3
  wire :u_dual_reg_d0_cvt_truncate, width: 6
  wire :u_dual_reg_d0_cvt_offset, width: 16
  wire :u_dual_reg_d0_cvt_scale, width: 16
  wire :u_dual_reg_d0_cya, width: 32
  wire :u_dual_reg_d0_datain_addr_high_0, width: 32
  wire :u_dual_reg_d0_datain_addr_high_1, width: 32
  wire :u_dual_reg_d0_datain_addr_low_0, width: 32
  wire :u_dual_reg_d0_datain_addr_low_1, width: 32
  wire :u_dual_reg_d0_pixel_format, width: 6
  wire :u_dual_reg_d0_datain_height, width: 13
  wire :u_dual_reg_d0_datain_width, width: 13
  wire :u_dual_reg_d0_datain_channel, width: 13
  wire :u_dual_reg_d0_datain_height_ext, width: 13
  wire :u_dual_reg_d0_datain_width_ext, width: 13
  wire :u_dual_reg_d0_entries, width: 14
  wire :u_dual_reg_d0_grains, width: 12
  wire :u_dual_reg_d0_line_stride, width: 32
  wire :u_dual_reg_d0_uv_line_stride, width: 32
  wire :u_dual_reg_d0_mean_gu, width: 16
  wire :u_dual_reg_d0_mean_ry, width: 16
  wire :u_dual_reg_d0_mean_ax, width: 16
  wire :u_dual_reg_d0_mean_bv, width: 16
  wire :u_dual_reg_d0_in_precision, width: 2
  wire :u_dual_reg_d0_proc_precision, width: 2
  wire :u_dual_reg_d0_pixel_x_offset, width: 5
  wire :u_dual_reg_d0_pixel_y_offset, width: 3
  wire :u_dual_reg_d0_rsv_per_line, width: 10
  wire :u_dual_reg_d0_rsv_per_uv_line, width: 10
  wire :u_dual_reg_d0_rsv_height, width: 3
  wire :u_dual_reg_d0_rsv_y_index, width: 5
  wire :u_dual_reg_d0_surf_stride, width: 32
  wire :u_dual_reg_d0_weight_addr_high, width: 32
  wire :u_dual_reg_d0_weight_addr_low, width: 32
  wire :u_dual_reg_d0_weight_bytes, width: 32
  wire :u_dual_reg_d0_byte_per_kernel, width: 18
  wire :u_dual_reg_d0_weight_kernel, width: 13
  wire :u_dual_reg_d0_wgs_addr_high, width: 32
  wire :u_dual_reg_d0_wgs_addr_low, width: 32
  wire :u_dual_reg_d0_wmb_addr_high, width: 32
  wire :u_dual_reg_d0_wmb_addr_low, width: 32
  wire :u_dual_reg_d0_wmb_bytes, width: 28
  wire :u_dual_reg_d0_pad_bottom, width: 6
  wire :u_dual_reg_d0_pad_left, width: 5
  wire :u_dual_reg_d0_pad_right, width: 6
  wire :u_dual_reg_d0_pad_top, width: 5
  wire :u_dual_reg_d0_pad_value, width: 16
  wire :u_dual_reg_d1_reg_rd_data, width: 32
  wire :u_dual_reg_d1_reg_offset, width: 12
  wire :u_dual_reg_d1_data_bank, width: 5
  wire :u_dual_reg_d1_weight_bank, width: 5
  wire :u_dual_reg_d1_batches, width: 5
  wire :u_dual_reg_d1_batch_stride, width: 32
  wire :u_dual_reg_d1_conv_x_stride, width: 3
  wire :u_dual_reg_d1_conv_y_stride, width: 3
  wire :u_dual_reg_d1_cvt_truncate, width: 6
  wire :u_dual_reg_d1_cvt_offset, width: 16
  wire :u_dual_reg_d1_cvt_scale, width: 16
  wire :u_dual_reg_d1_cya, width: 32
  wire :u_dual_reg_d1_datain_addr_high_0, width: 32
  wire :u_dual_reg_d1_datain_addr_high_1, width: 32
  wire :u_dual_reg_d1_datain_addr_low_0, width: 32
  wire :u_dual_reg_d1_datain_addr_low_1, width: 32
  wire :u_dual_reg_d1_pixel_format, width: 6
  wire :u_dual_reg_d1_datain_height, width: 13
  wire :u_dual_reg_d1_datain_width, width: 13
  wire :u_dual_reg_d1_datain_channel, width: 13
  wire :u_dual_reg_d1_datain_height_ext, width: 13
  wire :u_dual_reg_d1_datain_width_ext, width: 13
  wire :u_dual_reg_d1_entries, width: 14
  wire :u_dual_reg_d1_grains, width: 12
  wire :u_dual_reg_d1_line_stride, width: 32
  wire :u_dual_reg_d1_uv_line_stride, width: 32
  wire :u_dual_reg_d1_mean_gu, width: 16
  wire :u_dual_reg_d1_mean_ry, width: 16
  wire :u_dual_reg_d1_mean_ax, width: 16
  wire :u_dual_reg_d1_mean_bv, width: 16
  wire :u_dual_reg_d1_in_precision, width: 2
  wire :u_dual_reg_d1_proc_precision, width: 2
  wire :u_dual_reg_d1_pixel_x_offset, width: 5
  wire :u_dual_reg_d1_pixel_y_offset, width: 3
  wire :u_dual_reg_d1_rsv_per_line, width: 10
  wire :u_dual_reg_d1_rsv_per_uv_line, width: 10
  wire :u_dual_reg_d1_rsv_height, width: 3
  wire :u_dual_reg_d1_rsv_y_index, width: 5
  wire :u_dual_reg_d1_surf_stride, width: 32
  wire :u_dual_reg_d1_weight_addr_high, width: 32
  wire :u_dual_reg_d1_weight_addr_low, width: 32
  wire :u_dual_reg_d1_weight_bytes, width: 32
  wire :u_dual_reg_d1_byte_per_kernel, width: 18
  wire :u_dual_reg_d1_weight_kernel, width: 13
  wire :u_dual_reg_d1_wgs_addr_high, width: 32
  wire :u_dual_reg_d1_wgs_addr_low, width: 32
  wire :u_dual_reg_d1_wmb_addr_high, width: 32
  wire :u_dual_reg_d1_wmb_addr_low, width: 32
  wire :u_dual_reg_d1_wmb_bytes, width: 28
  wire :u_dual_reg_d1_pad_bottom, width: 6
  wire :u_dual_reg_d1_pad_left, width: 5
  wire :u_dual_reg_d1_pad_right, width: 6
  wire :u_dual_reg_d1_pad_top, width: 5
  wire :u_dual_reg_d1_pad_value, width: 16

  instance :u_single_reg, NvNvdlaCdmaSingleReg
  port [:u_single_reg, :reg_rd_data] => :u_single_reg_reg_rd_data
  port :u_single_reg_reg_offset => [:u_single_reg, :reg_offset]
  port :s_reg_wr_data => [:u_single_reg, :reg_wr_data]
  port :s_reg_wr_en => [:u_single_reg, :reg_wr_en]
  port :nvdla_core_clk => [:u_single_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_single_reg, :nvdla_core_rstn]
  port [:u_single_reg, :arb_weight] => :u_single_reg_arb_weight
  port [:u_single_reg, :arb_wmb] => :u_single_reg_arb_wmb
  port [:u_single_reg, :producer] => :reg2dp_producer
  port :dp2reg_flush_done => [:u_single_reg, :flush_done]
  port :dp2reg_consumer => [:u_single_reg, :consumer]
  port :dp2reg_status_0 => [:u_single_reg, :status_0]
  port :dp2reg_status_1 => [:u_single_reg, :status_1]

  instance :u_dual_reg_d0, NvNvdlaCdmaDualReg
  port [:u_dual_reg_d0, :reg_rd_data] => :u_dual_reg_d0_reg_rd_data
  port :u_dual_reg_d0_reg_offset => [:u_dual_reg_d0, :reg_offset]
  port :d0_reg_wr_data => [:u_dual_reg_d0, :reg_wr_data]
  port :d0_reg_wr_en => [:u_dual_reg_d0, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d0, :nvdla_core_rstn]
  port [:u_dual_reg_d0, :data_bank] => :u_dual_reg_d0_data_bank
  port [:u_dual_reg_d0, :weight_bank] => :u_dual_reg_d0_weight_bank
  port [:u_dual_reg_d0, :batches] => :u_dual_reg_d0_batches
  port [:u_dual_reg_d0, :batch_stride] => :u_dual_reg_d0_batch_stride
  port [:u_dual_reg_d0, :conv_x_stride] => :u_dual_reg_d0_conv_x_stride
  port [:u_dual_reg_d0, :conv_y_stride] => :u_dual_reg_d0_conv_y_stride
  port [:u_dual_reg_d0, :cvt_en] => :reg2dp_d0_cvt_en
  port [:u_dual_reg_d0, :cvt_truncate] => :u_dual_reg_d0_cvt_truncate
  port [:u_dual_reg_d0, :cvt_offset] => :u_dual_reg_d0_cvt_offset
  port [:u_dual_reg_d0, :cvt_scale] => :u_dual_reg_d0_cvt_scale
  port [:u_dual_reg_d0, :cya] => :u_dual_reg_d0_cya
  port [:u_dual_reg_d0, :datain_addr_high_0] => :u_dual_reg_d0_datain_addr_high_0
  port [:u_dual_reg_d0, :datain_addr_high_1] => :u_dual_reg_d0_datain_addr_high_1
  port [:u_dual_reg_d0, :datain_addr_low_0] => :u_dual_reg_d0_datain_addr_low_0
  port [:u_dual_reg_d0, :datain_addr_low_1] => :u_dual_reg_d0_datain_addr_low_1
  port [:u_dual_reg_d0, :line_packed] => :reg2dp_d0_line_packed
  port [:u_dual_reg_d0, :surf_packed] => :reg2dp_d0_surf_packed
  port [:u_dual_reg_d0, :datain_ram_type] => :reg2dp_d0_datain_ram_type
  port [:u_dual_reg_d0, :datain_format] => :reg2dp_d0_datain_format
  port [:u_dual_reg_d0, :pixel_format] => :u_dual_reg_d0_pixel_format
  port [:u_dual_reg_d0, :pixel_mapping] => :reg2dp_d0_pixel_mapping
  port [:u_dual_reg_d0, :pixel_sign_override] => :reg2dp_d0_pixel_sign_override
  port [:u_dual_reg_d0, :datain_height] => :u_dual_reg_d0_datain_height
  port [:u_dual_reg_d0, :datain_width] => :u_dual_reg_d0_datain_width
  port [:u_dual_reg_d0, :datain_channel] => :u_dual_reg_d0_datain_channel
  port [:u_dual_reg_d0, :datain_height_ext] => :u_dual_reg_d0_datain_height_ext
  port [:u_dual_reg_d0, :datain_width_ext] => :u_dual_reg_d0_datain_width_ext
  port [:u_dual_reg_d0, :entries] => :u_dual_reg_d0_entries
  port [:u_dual_reg_d0, :grains] => :u_dual_reg_d0_grains
  port [:u_dual_reg_d0, :line_stride] => :u_dual_reg_d0_line_stride
  port [:u_dual_reg_d0, :uv_line_stride] => :u_dual_reg_d0_uv_line_stride
  port [:u_dual_reg_d0, :mean_format] => :reg2dp_d0_mean_format
  port [:u_dual_reg_d0, :mean_gu] => :u_dual_reg_d0_mean_gu
  port [:u_dual_reg_d0, :mean_ry] => :u_dual_reg_d0_mean_ry
  port [:u_dual_reg_d0, :mean_ax] => :u_dual_reg_d0_mean_ax
  port [:u_dual_reg_d0, :mean_bv] => :u_dual_reg_d0_mean_bv
  port [:u_dual_reg_d0, :conv_mode] => :reg2dp_d0_conv_mode
  port [:u_dual_reg_d0, :data_reuse] => :reg2dp_d0_data_reuse
  port [:u_dual_reg_d0, :in_precision] => :u_dual_reg_d0_in_precision
  port [:u_dual_reg_d0, :proc_precision] => :u_dual_reg_d0_proc_precision
  port [:u_dual_reg_d0, :skip_data_rls] => :reg2dp_d0_skip_data_rls
  port [:u_dual_reg_d0, :skip_weight_rls] => :reg2dp_d0_skip_weight_rls
  port [:u_dual_reg_d0, :weight_reuse] => :reg2dp_d0_weight_reuse
  port [:u_dual_reg_d0, :nan_to_zero] => :reg2dp_d0_nan_to_zero
  port [:u_dual_reg_d0, :op_en_trigger] => :reg2dp_d0_op_en_trigger
  port [:u_dual_reg_d0, :dma_en] => :reg2dp_d0_dma_en
  port [:u_dual_reg_d0, :pixel_x_offset] => :u_dual_reg_d0_pixel_x_offset
  port [:u_dual_reg_d0, :pixel_y_offset] => :u_dual_reg_d0_pixel_y_offset
  port [:u_dual_reg_d0, :rsv_per_line] => :u_dual_reg_d0_rsv_per_line
  port [:u_dual_reg_d0, :rsv_per_uv_line] => :u_dual_reg_d0_rsv_per_uv_line
  port [:u_dual_reg_d0, :rsv_height] => :u_dual_reg_d0_rsv_height
  port [:u_dual_reg_d0, :rsv_y_index] => :u_dual_reg_d0_rsv_y_index
  port [:u_dual_reg_d0, :surf_stride] => :u_dual_reg_d0_surf_stride
  port [:u_dual_reg_d0, :weight_addr_high] => :u_dual_reg_d0_weight_addr_high
  port [:u_dual_reg_d0, :weight_addr_low] => :u_dual_reg_d0_weight_addr_low
  port [:u_dual_reg_d0, :weight_bytes] => :u_dual_reg_d0_weight_bytes
  port [:u_dual_reg_d0, :weight_format] => :reg2dp_d0_weight_format
  port [:u_dual_reg_d0, :weight_ram_type] => :reg2dp_d0_weight_ram_type
  port [:u_dual_reg_d0, :byte_per_kernel] => :u_dual_reg_d0_byte_per_kernel
  port [:u_dual_reg_d0, :weight_kernel] => :u_dual_reg_d0_weight_kernel
  port [:u_dual_reg_d0, :wgs_addr_high] => :u_dual_reg_d0_wgs_addr_high
  port [:u_dual_reg_d0, :wgs_addr_low] => :u_dual_reg_d0_wgs_addr_low
  port [:u_dual_reg_d0, :wmb_addr_high] => :u_dual_reg_d0_wmb_addr_high
  port [:u_dual_reg_d0, :wmb_addr_low] => :u_dual_reg_d0_wmb_addr_low
  port [:u_dual_reg_d0, :wmb_bytes] => :u_dual_reg_d0_wmb_bytes
  port [:u_dual_reg_d0, :pad_bottom] => :u_dual_reg_d0_pad_bottom
  port [:u_dual_reg_d0, :pad_left] => :u_dual_reg_d0_pad_left
  port [:u_dual_reg_d0, :pad_right] => :u_dual_reg_d0_pad_right
  port [:u_dual_reg_d0, :pad_top] => :u_dual_reg_d0_pad_top
  port [:u_dual_reg_d0, :pad_value] => :u_dual_reg_d0_pad_value
  port :dp2reg_d0_inf_data_num => [:u_dual_reg_d0, :inf_data_num]
  port :dp2reg_d0_inf_weight_num => [:u_dual_reg_d0, :inf_weight_num]
  port :dp2reg_d0_nan_data_num => [:u_dual_reg_d0, :nan_data_num]
  port :dp2reg_d0_nan_weight_num => [:u_dual_reg_d0, :nan_weight_num]
  port :reg2dp_d0_op_en => [:u_dual_reg_d0, :op_en]
  port :dp2reg_d0_dat_rd_latency => [:u_dual_reg_d0, :dat_rd_latency]
  port :dp2reg_d0_dat_rd_stall => [:u_dual_reg_d0, :dat_rd_stall]
  port :dp2reg_d0_wt_rd_latency => [:u_dual_reg_d0, :wt_rd_latency]
  port :dp2reg_d0_wt_rd_stall => [:u_dual_reg_d0, :wt_rd_stall]

  instance :u_dual_reg_d1, NvNvdlaCdmaDualReg
  port [:u_dual_reg_d1, :reg_rd_data] => :u_dual_reg_d1_reg_rd_data
  port :u_dual_reg_d1_reg_offset => [:u_dual_reg_d1, :reg_offset]
  port :d1_reg_wr_data => [:u_dual_reg_d1, :reg_wr_data]
  port :d1_reg_wr_en => [:u_dual_reg_d1, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d1, :nvdla_core_rstn]
  port [:u_dual_reg_d1, :data_bank] => :u_dual_reg_d1_data_bank
  port [:u_dual_reg_d1, :weight_bank] => :u_dual_reg_d1_weight_bank
  port [:u_dual_reg_d1, :batches] => :u_dual_reg_d1_batches
  port [:u_dual_reg_d1, :batch_stride] => :u_dual_reg_d1_batch_stride
  port [:u_dual_reg_d1, :conv_x_stride] => :u_dual_reg_d1_conv_x_stride
  port [:u_dual_reg_d1, :conv_y_stride] => :u_dual_reg_d1_conv_y_stride
  port [:u_dual_reg_d1, :cvt_en] => :reg2dp_d1_cvt_en
  port [:u_dual_reg_d1, :cvt_truncate] => :u_dual_reg_d1_cvt_truncate
  port [:u_dual_reg_d1, :cvt_offset] => :u_dual_reg_d1_cvt_offset
  port [:u_dual_reg_d1, :cvt_scale] => :u_dual_reg_d1_cvt_scale
  port [:u_dual_reg_d1, :cya] => :u_dual_reg_d1_cya
  port [:u_dual_reg_d1, :datain_addr_high_0] => :u_dual_reg_d1_datain_addr_high_0
  port [:u_dual_reg_d1, :datain_addr_high_1] => :u_dual_reg_d1_datain_addr_high_1
  port [:u_dual_reg_d1, :datain_addr_low_0] => :u_dual_reg_d1_datain_addr_low_0
  port [:u_dual_reg_d1, :datain_addr_low_1] => :u_dual_reg_d1_datain_addr_low_1
  port [:u_dual_reg_d1, :line_packed] => :reg2dp_d1_line_packed
  port [:u_dual_reg_d1, :surf_packed] => :reg2dp_d1_surf_packed
  port [:u_dual_reg_d1, :datain_ram_type] => :reg2dp_d1_datain_ram_type
  port [:u_dual_reg_d1, :datain_format] => :reg2dp_d1_datain_format
  port [:u_dual_reg_d1, :pixel_format] => :u_dual_reg_d1_pixel_format
  port [:u_dual_reg_d1, :pixel_mapping] => :reg2dp_d1_pixel_mapping
  port [:u_dual_reg_d1, :pixel_sign_override] => :reg2dp_d1_pixel_sign_override
  port [:u_dual_reg_d1, :datain_height] => :u_dual_reg_d1_datain_height
  port [:u_dual_reg_d1, :datain_width] => :u_dual_reg_d1_datain_width
  port [:u_dual_reg_d1, :datain_channel] => :u_dual_reg_d1_datain_channel
  port [:u_dual_reg_d1, :datain_height_ext] => :u_dual_reg_d1_datain_height_ext
  port [:u_dual_reg_d1, :datain_width_ext] => :u_dual_reg_d1_datain_width_ext
  port [:u_dual_reg_d1, :entries] => :u_dual_reg_d1_entries
  port [:u_dual_reg_d1, :grains] => :u_dual_reg_d1_grains
  port [:u_dual_reg_d1, :line_stride] => :u_dual_reg_d1_line_stride
  port [:u_dual_reg_d1, :uv_line_stride] => :u_dual_reg_d1_uv_line_stride
  port [:u_dual_reg_d1, :mean_format] => :reg2dp_d1_mean_format
  port [:u_dual_reg_d1, :mean_gu] => :u_dual_reg_d1_mean_gu
  port [:u_dual_reg_d1, :mean_ry] => :u_dual_reg_d1_mean_ry
  port [:u_dual_reg_d1, :mean_ax] => :u_dual_reg_d1_mean_ax
  port [:u_dual_reg_d1, :mean_bv] => :u_dual_reg_d1_mean_bv
  port [:u_dual_reg_d1, :conv_mode] => :reg2dp_d1_conv_mode
  port [:u_dual_reg_d1, :data_reuse] => :reg2dp_d1_data_reuse
  port [:u_dual_reg_d1, :in_precision] => :u_dual_reg_d1_in_precision
  port [:u_dual_reg_d1, :proc_precision] => :u_dual_reg_d1_proc_precision
  port [:u_dual_reg_d1, :skip_data_rls] => :reg2dp_d1_skip_data_rls
  port [:u_dual_reg_d1, :skip_weight_rls] => :reg2dp_d1_skip_weight_rls
  port [:u_dual_reg_d1, :weight_reuse] => :reg2dp_d1_weight_reuse
  port [:u_dual_reg_d1, :nan_to_zero] => :reg2dp_d1_nan_to_zero
  port [:u_dual_reg_d1, :op_en_trigger] => :reg2dp_d1_op_en_trigger
  port [:u_dual_reg_d1, :dma_en] => :reg2dp_d1_dma_en
  port [:u_dual_reg_d1, :pixel_x_offset] => :u_dual_reg_d1_pixel_x_offset
  port [:u_dual_reg_d1, :pixel_y_offset] => :u_dual_reg_d1_pixel_y_offset
  port [:u_dual_reg_d1, :rsv_per_line] => :u_dual_reg_d1_rsv_per_line
  port [:u_dual_reg_d1, :rsv_per_uv_line] => :u_dual_reg_d1_rsv_per_uv_line
  port [:u_dual_reg_d1, :rsv_height] => :u_dual_reg_d1_rsv_height
  port [:u_dual_reg_d1, :rsv_y_index] => :u_dual_reg_d1_rsv_y_index
  port [:u_dual_reg_d1, :surf_stride] => :u_dual_reg_d1_surf_stride
  port [:u_dual_reg_d1, :weight_addr_high] => :u_dual_reg_d1_weight_addr_high
  port [:u_dual_reg_d1, :weight_addr_low] => :u_dual_reg_d1_weight_addr_low
  port [:u_dual_reg_d1, :weight_bytes] => :u_dual_reg_d1_weight_bytes
  port [:u_dual_reg_d1, :weight_format] => :reg2dp_d1_weight_format
  port [:u_dual_reg_d1, :weight_ram_type] => :reg2dp_d1_weight_ram_type
  port [:u_dual_reg_d1, :byte_per_kernel] => :u_dual_reg_d1_byte_per_kernel
  port [:u_dual_reg_d1, :weight_kernel] => :u_dual_reg_d1_weight_kernel
  port [:u_dual_reg_d1, :wgs_addr_high] => :u_dual_reg_d1_wgs_addr_high
  port [:u_dual_reg_d1, :wgs_addr_low] => :u_dual_reg_d1_wgs_addr_low
  port [:u_dual_reg_d1, :wmb_addr_high] => :u_dual_reg_d1_wmb_addr_high
  port [:u_dual_reg_d1, :wmb_addr_low] => :u_dual_reg_d1_wmb_addr_low
  port [:u_dual_reg_d1, :wmb_bytes] => :u_dual_reg_d1_wmb_bytes
  port [:u_dual_reg_d1, :pad_bottom] => :u_dual_reg_d1_pad_bottom
  port [:u_dual_reg_d1, :pad_left] => :u_dual_reg_d1_pad_left
  port [:u_dual_reg_d1, :pad_right] => :u_dual_reg_d1_pad_right
  port [:u_dual_reg_d1, :pad_top] => :u_dual_reg_d1_pad_top
  port [:u_dual_reg_d1, :pad_value] => :u_dual_reg_d1_pad_value
  port :dp2reg_d1_inf_data_num => [:u_dual_reg_d1, :inf_data_num]
  port :dp2reg_d1_inf_weight_num => [:u_dual_reg_d1, :inf_weight_num]
  port :dp2reg_d1_nan_data_num => [:u_dual_reg_d1, :nan_data_num]
  port :dp2reg_d1_nan_weight_num => [:u_dual_reg_d1, :nan_weight_num]
  port :reg2dp_d1_op_en => [:u_dual_reg_d1, :op_en]
  port :dp2reg_d1_dat_rd_latency => [:u_dual_reg_d1, :dat_rd_latency]
  port :dp2reg_d1_dat_rd_stall => [:u_dual_reg_d1, :dat_rd_stall]
  port :dp2reg_d1_wt_rd_latency => [:u_dual_reg_d1, :wt_rd_latency]
  port :dp2reg_d1_wt_rd_stall => [:u_dual_reg_d1, :wt_rd_stall]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_consumer: 0 } do
    dp2reg_consumer <= case_expr(dp2reg_done, {
      1 => dp2reg_consumer_w,
      0 => dp2reg_consumer
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_d0_op_en: 0 } do
    reg2dp_d0_op_en <= reg2dp_d0_op_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_d1_op_en: 0 } do
    reg2dp_d1_op_en <= reg2dp_d1_op_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_op_en_reg: 0 } do
    reg2dp_op_en_reg <= reg2dp_op_en_reg_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d1: 0 } do
    slcg_op_en_d1 <= slcg_op_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d2: 0 } do
    slcg_op_en_d2 <= slcg_op_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d3: 0 } do
    slcg_op_en_d3 <= slcg_op_en_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pvld: 0 } do
    req_pvld <= csb2cdma_req_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pd: 0 } do
    req_pd <= case_expr(csb2cdma_req_pvld, {
      1 => csb2cdma_req_pd,
      0 => req_pd
    }, default: lit(0, width: 63), width: 63)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma2csb_resp_pd: 0 } do
    cdma2csb_resp_pd <= mux(reg_rd_en, csb_rresp_pd_w, mux((reg_wr_en & req_nposted), csb_wresp_pd_w, cdma2csb_resp_pd))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma2csb_resp_valid: 0 } do
    cdma2csb_resp_valid <= ((reg_wr_en & req_nposted) | reg_rd_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_flush_done: 0 } do
    dp2reg_flush_done <= (dp2reg_wt_flush_done & dp2reg_dat_flush_done)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_nan_weight_num: 0 } do
    dp2reg_d0_nan_weight_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_nan_weight_num_w,
      0 => dp2reg_d0_nan_weight_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_inf_weight_num: 0 } do
    dp2reg_d0_inf_weight_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_inf_weight_num_w,
      0 => dp2reg_d0_inf_weight_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_nan_data_num: 0 } do
    dp2reg_d0_nan_data_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_nan_data_num_w,
      0 => dp2reg_d0_nan_data_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_inf_data_num: 0 } do
    dp2reg_d0_inf_data_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_inf_data_num_w,
      0 => dp2reg_d0_inf_data_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_nan_weight_num: 0 } do
    dp2reg_d1_nan_weight_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_nan_weight_num_w,
      0 => dp2reg_d1_nan_weight_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_inf_weight_num: 0 } do
    dp2reg_d1_inf_weight_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_inf_weight_num_w,
      0 => dp2reg_d1_inf_weight_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_nan_data_num: 0 } do
    dp2reg_d1_nan_data_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_nan_data_num_w,
      0 => dp2reg_d1_nan_data_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_inf_data_num: 0 } do
    dp2reg_d1_inf_data_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_inf_data_num_w,
      0 => dp2reg_d1_inf_data_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_wt_rd_stall: 0 } do
    dp2reg_d0_wt_rd_stall <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_wt_rd_stall_w,
      0 => dp2reg_d0_wt_rd_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_wt_rd_latency: 0 } do
    dp2reg_d0_wt_rd_latency <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_wt_rd_latency_w,
      0 => dp2reg_d0_wt_rd_latency
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_dat_rd_stall: 0 } do
    dp2reg_d0_dat_rd_stall <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_dat_rd_stall_w,
      0 => dp2reg_d0_dat_rd_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_dat_rd_latency: 0 } do
    dp2reg_d0_dat_rd_latency <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_dat_rd_latency_w,
      0 => dp2reg_d0_dat_rd_latency
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_wt_rd_stall: 0 } do
    dp2reg_d1_wt_rd_stall <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_wt_rd_stall_w,
      0 => dp2reg_d1_wt_rd_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_wt_rd_latency: 0 } do
    dp2reg_d1_wt_rd_latency <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_wt_rd_latency_w,
      0 => dp2reg_d1_wt_rd_latency
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_dat_rd_stall: 0 } do
    dp2reg_d1_dat_rd_stall <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_dat_rd_stall_w,
      0 => dp2reg_d1_dat_rd_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_dat_rd_latency: 0 } do
    dp2reg_d1_dat_rd_latency <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_dat_rd_latency_w,
      0 => dp2reg_d1_dat_rd_latency
    }, default: lit(0, width: 32), width: 32)
  end

  behavior do
    dp2reg_consumer_w <= (~dp2reg_consumer)
    dp2reg_status_0 <= mux((reg2dp_d0_op_en == lit(0, width: 1)), lit(0, width: 2), mux((dp2reg_consumer == lit(1, width: 1)), lit(2, width: 2), lit(1, width: 2)))
    dp2reg_status_1 <= mux((reg2dp_d1_op_en == lit(0, width: 1)), lit(0, width: 2), mux((dp2reg_consumer == lit(0, width: 1)), lit(2, width: 2), lit(1, width: 2)))
    reg2dp_d0_op_en_w <= mux(((~reg2dp_d0_op_en) & reg2dp_d0_op_en_trigger), reg_wr_data[0], mux((dp2reg_done & (dp2reg_consumer == lit(0, width: 1))), lit(0, width: 1), reg2dp_d0_op_en))
    reg2dp_d1_op_en_w <= mux(((~reg2dp_d1_op_en) & reg2dp_d1_op_en_trigger), reg_wr_data[0], mux((dp2reg_done & (dp2reg_consumer == lit(1, width: 1))), lit(0, width: 1), reg2dp_d1_op_en))
    reg2dp_op_en_ori <= mux(dp2reg_consumer, reg2dp_d1_op_en, reg2dp_d0_op_en)
    reg2dp_op_en_reg_w <= mux(dp2reg_done, lit(0, width: 3), cat(reg2dp_op_en_reg[1..0], reg2dp_op_en_ori))
    reg2dp_op_en <= reg2dp_op_en_reg[2]
    slcg_op_en_d0 <= reg2dp_op_en_ori.replicate(8)
    slcg_op_en <= slcg_op_en_d3
    select_s <= (reg_offset[11..0].resize(32) < lit(16, width: 32))
    select_d0 <= (reg_offset[11..0].resize(32).uge(lit(16, width: 32)) & (reg2dp_producer == lit(0, width: 1)))
    select_d1 <= (reg_offset[11..0].resize(32).uge(lit(16, width: 32)) & (reg2dp_producer == lit(1, width: 1)))
    s_reg_wr_en <= (reg_wr_en & select_s)
    d0_reg_wr_en <= ((reg_wr_en & select_d0) & (~reg2dp_d0_op_en))
    d1_reg_wr_en <= ((reg_wr_en & select_d1) & (~reg2dp_d1_op_en))
    s_reg_offset <= reg_offset
    d0_reg_offset <= reg_offset
    d1_reg_offset <= reg_offset
    s_reg_wr_data <= reg_wr_data
    d0_reg_wr_data <= reg_wr_data
    d1_reg_wr_data <= reg_wr_data
    reg_rd_data <= (((select_s.replicate(32) & s_reg_rd_data) | (select_d0.replicate(32) & d0_reg_rd_data)) | (select_d1.replicate(32) & d1_reg_rd_data))
    req_addr <= req_pd[21..0]
    req_wdat <= req_pd[53..22]
    req_write <= req_pd[54]
    req_nposted <= req_pd[55]
    req_srcpriv <= req_pd[56]
    req_wrbe <= req_pd[60..57]
    req_level <= req_pd[62..61]
    csb2cdma_req_prdy <= lit(1, width: 1)
    reg_offset <= cat(req_addr, lit(0, width: 2))
    reg_wr_data <= req_wdat
    reg_wr_en <= (req_pvld & req_write)
    reg_rd_en <= (req_pvld & (~req_write))
    csb_rresp_rdat <= reg_rd_data
    csb_rresp_error <= lit(0, width: 1)
    csb_wresp_rdat <= lit(0, width: 32)
    csb_wresp_error <= lit(0, width: 1)
    reg2dp_data_bank <= mux(dp2reg_consumer, reg2dp_d1_data_bank, reg2dp_d0_data_bank)
    reg2dp_weight_bank <= mux(dp2reg_consumer, reg2dp_d1_weight_bank, reg2dp_d0_weight_bank)
    reg2dp_batches <= mux(dp2reg_consumer, reg2dp_d1_batches, reg2dp_d0_batches)
    reg2dp_batch_stride <= mux(dp2reg_consumer, reg2dp_d1_batch_stride, reg2dp_d0_batch_stride)
    reg2dp_conv_x_stride <= mux(dp2reg_consumer, reg2dp_d1_conv_x_stride, reg2dp_d0_conv_x_stride)
    reg2dp_conv_y_stride <= mux(dp2reg_consumer, reg2dp_d1_conv_y_stride, reg2dp_d0_conv_y_stride)
    reg2dp_cvt_en <= mux(dp2reg_consumer, reg2dp_d1_cvt_en, reg2dp_d0_cvt_en)
    reg2dp_cvt_truncate <= mux(dp2reg_consumer, reg2dp_d1_cvt_truncate, reg2dp_d0_cvt_truncate)
    reg2dp_cvt_offset <= mux(dp2reg_consumer, reg2dp_d1_cvt_offset, reg2dp_d0_cvt_offset)
    reg2dp_cvt_scale <= mux(dp2reg_consumer, reg2dp_d1_cvt_scale, reg2dp_d0_cvt_scale)
    reg2dp_cya <= mux(dp2reg_consumer, reg2dp_d1_cya, reg2dp_d0_cya)
    reg2dp_datain_addr_high_0 <= mux(dp2reg_consumer, reg2dp_d1_datain_addr_high_0, reg2dp_d0_datain_addr_high_0)
    reg2dp_datain_addr_high_1 <= mux(dp2reg_consumer, reg2dp_d1_datain_addr_high_1, reg2dp_d0_datain_addr_high_1)
    reg2dp_datain_addr_low_0 <= mux(dp2reg_consumer, reg2dp_d1_datain_addr_low_0, reg2dp_d0_datain_addr_low_0)
    reg2dp_datain_addr_low_1 <= mux(dp2reg_consumer, reg2dp_d1_datain_addr_low_1, reg2dp_d0_datain_addr_low_1)
    reg2dp_line_packed <= mux(dp2reg_consumer, reg2dp_d1_line_packed, reg2dp_d0_line_packed)
    reg2dp_surf_packed <= mux(dp2reg_consumer, reg2dp_d1_surf_packed, reg2dp_d0_surf_packed)
    reg2dp_datain_ram_type <= mux(dp2reg_consumer, reg2dp_d1_datain_ram_type, reg2dp_d0_datain_ram_type)
    reg2dp_datain_format <= mux(dp2reg_consumer, reg2dp_d1_datain_format, reg2dp_d0_datain_format)
    reg2dp_pixel_format <= mux(dp2reg_consumer, reg2dp_d1_pixel_format, reg2dp_d0_pixel_format)
    reg2dp_pixel_mapping <= mux(dp2reg_consumer, reg2dp_d1_pixel_mapping, reg2dp_d0_pixel_mapping)
    reg2dp_pixel_sign_override <= mux(dp2reg_consumer, reg2dp_d1_pixel_sign_override, reg2dp_d0_pixel_sign_override)
    reg2dp_datain_height <= mux(dp2reg_consumer, reg2dp_d1_datain_height, reg2dp_d0_datain_height)
    reg2dp_datain_width <= mux(dp2reg_consumer, reg2dp_d1_datain_width, reg2dp_d0_datain_width)
    reg2dp_datain_channel <= mux(dp2reg_consumer, reg2dp_d1_datain_channel, reg2dp_d0_datain_channel)
    reg2dp_datain_height_ext <= mux(dp2reg_consumer, reg2dp_d1_datain_height_ext, reg2dp_d0_datain_height_ext)
    reg2dp_datain_width_ext <= mux(dp2reg_consumer, reg2dp_d1_datain_width_ext, reg2dp_d0_datain_width_ext)
    reg2dp_entries <= mux(dp2reg_consumer, reg2dp_d1_entries, reg2dp_d0_entries)
    reg2dp_grains <= mux(dp2reg_consumer, reg2dp_d1_grains, reg2dp_d0_grains)
    reg2dp_line_stride <= mux(dp2reg_consumer, reg2dp_d1_line_stride, reg2dp_d0_line_stride)
    reg2dp_uv_line_stride <= mux(dp2reg_consumer, reg2dp_d1_uv_line_stride, reg2dp_d0_uv_line_stride)
    reg2dp_mean_format <= mux(dp2reg_consumer, reg2dp_d1_mean_format, reg2dp_d0_mean_format)
    reg2dp_mean_gu <= mux(dp2reg_consumer, reg2dp_d1_mean_gu, reg2dp_d0_mean_gu)
    reg2dp_mean_ry <= mux(dp2reg_consumer, reg2dp_d1_mean_ry, reg2dp_d0_mean_ry)
    reg2dp_mean_ax <= mux(dp2reg_consumer, reg2dp_d1_mean_ax, reg2dp_d0_mean_ax)
    reg2dp_mean_bv <= mux(dp2reg_consumer, reg2dp_d1_mean_bv, reg2dp_d0_mean_bv)
    reg2dp_conv_mode <= mux(dp2reg_consumer, reg2dp_d1_conv_mode, reg2dp_d0_conv_mode)
    reg2dp_data_reuse <= mux(dp2reg_consumer, reg2dp_d1_data_reuse, reg2dp_d0_data_reuse)
    reg2dp_in_precision <= mux(dp2reg_consumer, reg2dp_d1_in_precision, reg2dp_d0_in_precision)
    reg2dp_proc_precision <= mux(dp2reg_consumer, reg2dp_d1_proc_precision, reg2dp_d0_proc_precision)
    reg2dp_skip_data_rls <= mux(dp2reg_consumer, reg2dp_d1_skip_data_rls, reg2dp_d0_skip_data_rls)
    reg2dp_skip_weight_rls <= mux(dp2reg_consumer, reg2dp_d1_skip_weight_rls, reg2dp_d0_skip_weight_rls)
    reg2dp_weight_reuse <= mux(dp2reg_consumer, reg2dp_d1_weight_reuse, reg2dp_d0_weight_reuse)
    reg2dp_nan_to_zero <= mux(dp2reg_consumer, reg2dp_d1_nan_to_zero, reg2dp_d0_nan_to_zero)
    reg2dp_dma_en <= mux(dp2reg_consumer, reg2dp_d1_dma_en, reg2dp_d0_dma_en)
    reg2dp_pixel_x_offset <= mux(dp2reg_consumer, reg2dp_d1_pixel_x_offset, reg2dp_d0_pixel_x_offset)
    reg2dp_pixel_y_offset <= mux(dp2reg_consumer, reg2dp_d1_pixel_y_offset, reg2dp_d0_pixel_y_offset)
    reg2dp_rsv_per_line <= mux(dp2reg_consumer, reg2dp_d1_rsv_per_line, reg2dp_d0_rsv_per_line)
    reg2dp_rsv_per_uv_line <= mux(dp2reg_consumer, reg2dp_d1_rsv_per_uv_line, reg2dp_d0_rsv_per_uv_line)
    reg2dp_rsv_height <= mux(dp2reg_consumer, reg2dp_d1_rsv_height, reg2dp_d0_rsv_height)
    reg2dp_rsv_y_index <= mux(dp2reg_consumer, reg2dp_d1_rsv_y_index, reg2dp_d0_rsv_y_index)
    reg2dp_surf_stride <= mux(dp2reg_consumer, reg2dp_d1_surf_stride, reg2dp_d0_surf_stride)
    reg2dp_weight_addr_high <= mux(dp2reg_consumer, reg2dp_d1_weight_addr_high, reg2dp_d0_weight_addr_high)
    reg2dp_weight_addr_low <= mux(dp2reg_consumer, reg2dp_d1_weight_addr_low, reg2dp_d0_weight_addr_low)
    reg2dp_weight_bytes <= mux(dp2reg_consumer, reg2dp_d1_weight_bytes, reg2dp_d0_weight_bytes)
    reg2dp_weight_format <= mux(dp2reg_consumer, reg2dp_d1_weight_format, reg2dp_d0_weight_format)
    reg2dp_weight_ram_type <= mux(dp2reg_consumer, reg2dp_d1_weight_ram_type, reg2dp_d0_weight_ram_type)
    reg2dp_byte_per_kernel <= mux(dp2reg_consumer, reg2dp_d1_byte_per_kernel, reg2dp_d0_byte_per_kernel)
    reg2dp_weight_kernel <= mux(dp2reg_consumer, reg2dp_d1_weight_kernel, reg2dp_d0_weight_kernel)
    reg2dp_wgs_addr_high <= mux(dp2reg_consumer, reg2dp_d1_wgs_addr_high, reg2dp_d0_wgs_addr_high)
    reg2dp_wgs_addr_low <= mux(dp2reg_consumer, reg2dp_d1_wgs_addr_low, reg2dp_d0_wgs_addr_low)
    reg2dp_wmb_addr_high <= mux(dp2reg_consumer, reg2dp_d1_wmb_addr_high, reg2dp_d0_wmb_addr_high)
    reg2dp_wmb_addr_low <= mux(dp2reg_consumer, reg2dp_d1_wmb_addr_low, reg2dp_d0_wmb_addr_low)
    reg2dp_wmb_bytes <= mux(dp2reg_consumer, reg2dp_d1_wmb_bytes, reg2dp_d0_wmb_bytes)
    reg2dp_pad_bottom <= mux(dp2reg_consumer, reg2dp_d1_pad_bottom, reg2dp_d0_pad_bottom)
    reg2dp_pad_left <= mux(dp2reg_consumer, reg2dp_d1_pad_left, reg2dp_d0_pad_left)
    reg2dp_pad_right <= mux(dp2reg_consumer, reg2dp_d1_pad_right, reg2dp_d0_pad_right)
    reg2dp_pad_top <= mux(dp2reg_consumer, reg2dp_d1_pad_top, reg2dp_d0_pad_top)
    reg2dp_pad_value <= mux(dp2reg_consumer, reg2dp_d1_pad_value, reg2dp_d0_pad_value)
    dp2reg_d0_set <= (reg2dp_d0_op_en & (~reg2dp_d0_op_en_w))
    dp2reg_d0_clr <= ((~reg2dp_d0_op_en) & reg2dp_d0_op_en_w)
    dp2reg_d0_reg <= (reg2dp_d0_op_en ^ reg2dp_d0_op_en_w)
    dp2reg_d1_set <= (reg2dp_d1_op_en & (~reg2dp_d1_op_en_w))
    dp2reg_d1_clr <= ((~reg2dp_d1_op_en) & reg2dp_d1_op_en_w)
    dp2reg_d1_reg <= (reg2dp_d1_op_en ^ reg2dp_d1_op_en_w)
    dp2reg_d0_nan_weight_num_w <= mux(dp2reg_d0_set, dp2reg_nan_weight_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_nan_weight_num))
    dp2reg_d0_inf_weight_num_w <= mux(dp2reg_d0_set, dp2reg_inf_weight_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_inf_weight_num))
    dp2reg_d0_nan_data_num_w <= mux(dp2reg_d0_set, dp2reg_nan_data_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_nan_data_num))
    dp2reg_d0_inf_data_num_w <= mux(dp2reg_d0_set, dp2reg_inf_data_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_inf_data_num))
    dp2reg_d1_nan_weight_num_w <= mux(dp2reg_d1_set, dp2reg_nan_weight_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_nan_weight_num))
    dp2reg_d1_inf_weight_num_w <= mux(dp2reg_d1_set, dp2reg_inf_weight_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_inf_weight_num))
    dp2reg_d1_nan_data_num_w <= mux(dp2reg_d1_set, dp2reg_nan_data_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_nan_data_num))
    dp2reg_d1_inf_data_num_w <= mux(dp2reg_d1_set, dp2reg_inf_data_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_inf_data_num))
    dp2reg_d0_wt_rd_stall_w <= mux(dp2reg_d0_set, dp2reg_wt_rd_stall, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_wt_rd_stall))
    dp2reg_d0_wt_rd_latency_w <= mux(dp2reg_d0_set, dp2reg_wt_rd_latency, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_wt_rd_latency))
    dp2reg_d0_dat_rd_stall_w <= mux(dp2reg_d0_set, ((dp2reg_dc_rd_stall | dp2reg_wg_rd_stall) | dp2reg_img_rd_stall), mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_dat_rd_stall))
    dp2reg_d0_dat_rd_latency_w <= mux(dp2reg_d0_set, ((dp2reg_dc_rd_latency | dp2reg_wg_rd_latency) | dp2reg_img_rd_latency), mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_dat_rd_latency))
    dp2reg_d1_wt_rd_stall_w <= mux(dp2reg_d1_set, dp2reg_wt_rd_stall, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_wt_rd_stall))
    dp2reg_d1_wt_rd_latency_w <= mux(dp2reg_d1_set, dp2reg_wt_rd_latency, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_wt_rd_latency))
    dp2reg_d1_dat_rd_stall_w <= mux(dp2reg_d1_set, ((dp2reg_dc_rd_stall | dp2reg_wg_rd_stall) | dp2reg_img_rd_stall), mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_dat_rd_stall))
    dp2reg_d1_dat_rd_latency_w <= mux(dp2reg_d1_set, ((dp2reg_dc_rd_latency | dp2reg_wg_rd_latency) | dp2reg_img_rd_latency), mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_dat_rd_latency))
    s_reg_rd_data <= u_single_reg_reg_rd_data
    u_single_reg_reg_offset <= s_reg_offset[11..0]
    reg2dp_arb_weight <= u_single_reg_arb_weight
    reg2dp_arb_wmb <= u_single_reg_arb_wmb
    d0_reg_rd_data <= u_dual_reg_d0_reg_rd_data
    u_dual_reg_d0_reg_offset <= d0_reg_offset[11..0]
    reg2dp_d0_data_bank <= u_dual_reg_d0_data_bank
    reg2dp_d0_weight_bank <= u_dual_reg_d0_weight_bank
    reg2dp_d0_batches <= u_dual_reg_d0_batches
    reg2dp_d0_batch_stride <= u_dual_reg_d0_batch_stride
    reg2dp_d0_conv_x_stride <= u_dual_reg_d0_conv_x_stride
    reg2dp_d0_conv_y_stride <= u_dual_reg_d0_conv_y_stride
    reg2dp_d0_cvt_truncate <= u_dual_reg_d0_cvt_truncate
    reg2dp_d0_cvt_offset <= u_dual_reg_d0_cvt_offset
    reg2dp_d0_cvt_scale <= u_dual_reg_d0_cvt_scale
    reg2dp_d0_cya <= u_dual_reg_d0_cya
    reg2dp_d0_datain_addr_high_0 <= u_dual_reg_d0_datain_addr_high_0
    reg2dp_d0_datain_addr_high_1 <= u_dual_reg_d0_datain_addr_high_1
    reg2dp_d0_datain_addr_low_0 <= u_dual_reg_d0_datain_addr_low_0
    reg2dp_d0_datain_addr_low_1 <= u_dual_reg_d0_datain_addr_low_1
    reg2dp_d0_pixel_format <= u_dual_reg_d0_pixel_format
    reg2dp_d0_datain_height <= u_dual_reg_d0_datain_height
    reg2dp_d0_datain_width <= u_dual_reg_d0_datain_width
    reg2dp_d0_datain_channel <= u_dual_reg_d0_datain_channel
    reg2dp_d0_datain_height_ext <= u_dual_reg_d0_datain_height_ext
    reg2dp_d0_datain_width_ext <= u_dual_reg_d0_datain_width_ext
    reg2dp_d0_entries <= u_dual_reg_d0_entries
    reg2dp_d0_grains <= u_dual_reg_d0_grains
    reg2dp_d0_line_stride <= u_dual_reg_d0_line_stride
    reg2dp_d0_uv_line_stride <= u_dual_reg_d0_uv_line_stride
    reg2dp_d0_mean_gu <= u_dual_reg_d0_mean_gu
    reg2dp_d0_mean_ry <= u_dual_reg_d0_mean_ry
    reg2dp_d0_mean_ax <= u_dual_reg_d0_mean_ax
    reg2dp_d0_mean_bv <= u_dual_reg_d0_mean_bv
    reg2dp_d0_in_precision <= u_dual_reg_d0_in_precision
    reg2dp_d0_proc_precision <= u_dual_reg_d0_proc_precision
    reg2dp_d0_pixel_x_offset <= u_dual_reg_d0_pixel_x_offset
    reg2dp_d0_pixel_y_offset <= u_dual_reg_d0_pixel_y_offset
    reg2dp_d0_rsv_per_line <= u_dual_reg_d0_rsv_per_line
    reg2dp_d0_rsv_per_uv_line <= u_dual_reg_d0_rsv_per_uv_line
    reg2dp_d0_rsv_height <= u_dual_reg_d0_rsv_height
    reg2dp_d0_rsv_y_index <= u_dual_reg_d0_rsv_y_index
    reg2dp_d0_surf_stride <= u_dual_reg_d0_surf_stride
    reg2dp_d0_weight_addr_high <= u_dual_reg_d0_weight_addr_high
    reg2dp_d0_weight_addr_low <= u_dual_reg_d0_weight_addr_low
    reg2dp_d0_weight_bytes <= u_dual_reg_d0_weight_bytes
    reg2dp_d0_byte_per_kernel <= u_dual_reg_d0_byte_per_kernel
    reg2dp_d0_weight_kernel <= u_dual_reg_d0_weight_kernel
    reg2dp_d0_wgs_addr_high <= u_dual_reg_d0_wgs_addr_high
    reg2dp_d0_wgs_addr_low <= u_dual_reg_d0_wgs_addr_low
    reg2dp_d0_wmb_addr_high <= u_dual_reg_d0_wmb_addr_high
    reg2dp_d0_wmb_addr_low <= u_dual_reg_d0_wmb_addr_low
    reg2dp_d0_wmb_bytes <= u_dual_reg_d0_wmb_bytes
    reg2dp_d0_pad_bottom <= u_dual_reg_d0_pad_bottom
    reg2dp_d0_pad_left <= u_dual_reg_d0_pad_left
    reg2dp_d0_pad_right <= u_dual_reg_d0_pad_right
    reg2dp_d0_pad_top <= u_dual_reg_d0_pad_top
    reg2dp_d0_pad_value <= u_dual_reg_d0_pad_value
    d1_reg_rd_data <= u_dual_reg_d1_reg_rd_data
    u_dual_reg_d1_reg_offset <= d1_reg_offset[11..0]
    reg2dp_d1_data_bank <= u_dual_reg_d1_data_bank
    reg2dp_d1_weight_bank <= u_dual_reg_d1_weight_bank
    reg2dp_d1_batches <= u_dual_reg_d1_batches
    reg2dp_d1_batch_stride <= u_dual_reg_d1_batch_stride
    reg2dp_d1_conv_x_stride <= u_dual_reg_d1_conv_x_stride
    reg2dp_d1_conv_y_stride <= u_dual_reg_d1_conv_y_stride
    reg2dp_d1_cvt_truncate <= u_dual_reg_d1_cvt_truncate
    reg2dp_d1_cvt_offset <= u_dual_reg_d1_cvt_offset
    reg2dp_d1_cvt_scale <= u_dual_reg_d1_cvt_scale
    reg2dp_d1_cya <= u_dual_reg_d1_cya
    reg2dp_d1_datain_addr_high_0 <= u_dual_reg_d1_datain_addr_high_0
    reg2dp_d1_datain_addr_high_1 <= u_dual_reg_d1_datain_addr_high_1
    reg2dp_d1_datain_addr_low_0 <= u_dual_reg_d1_datain_addr_low_0
    reg2dp_d1_datain_addr_low_1 <= u_dual_reg_d1_datain_addr_low_1
    reg2dp_d1_pixel_format <= u_dual_reg_d1_pixel_format
    reg2dp_d1_datain_height <= u_dual_reg_d1_datain_height
    reg2dp_d1_datain_width <= u_dual_reg_d1_datain_width
    reg2dp_d1_datain_channel <= u_dual_reg_d1_datain_channel
    reg2dp_d1_datain_height_ext <= u_dual_reg_d1_datain_height_ext
    reg2dp_d1_datain_width_ext <= u_dual_reg_d1_datain_width_ext
    reg2dp_d1_entries <= u_dual_reg_d1_entries
    reg2dp_d1_grains <= u_dual_reg_d1_grains
    reg2dp_d1_line_stride <= u_dual_reg_d1_line_stride
    reg2dp_d1_uv_line_stride <= u_dual_reg_d1_uv_line_stride
    reg2dp_d1_mean_gu <= u_dual_reg_d1_mean_gu
    reg2dp_d1_mean_ry <= u_dual_reg_d1_mean_ry
    reg2dp_d1_mean_ax <= u_dual_reg_d1_mean_ax
    reg2dp_d1_mean_bv <= u_dual_reg_d1_mean_bv
    reg2dp_d1_in_precision <= u_dual_reg_d1_in_precision
    reg2dp_d1_proc_precision <= u_dual_reg_d1_proc_precision
    reg2dp_d1_pixel_x_offset <= u_dual_reg_d1_pixel_x_offset
    reg2dp_d1_pixel_y_offset <= u_dual_reg_d1_pixel_y_offset
    reg2dp_d1_rsv_per_line <= u_dual_reg_d1_rsv_per_line
    reg2dp_d1_rsv_per_uv_line <= u_dual_reg_d1_rsv_per_uv_line
    reg2dp_d1_rsv_height <= u_dual_reg_d1_rsv_height
    reg2dp_d1_rsv_y_index <= u_dual_reg_d1_rsv_y_index
    reg2dp_d1_surf_stride <= u_dual_reg_d1_surf_stride
    reg2dp_d1_weight_addr_high <= u_dual_reg_d1_weight_addr_high
    reg2dp_d1_weight_addr_low <= u_dual_reg_d1_weight_addr_low
    reg2dp_d1_weight_bytes <= u_dual_reg_d1_weight_bytes
    reg2dp_d1_byte_per_kernel <= u_dual_reg_d1_byte_per_kernel
    reg2dp_d1_weight_kernel <= u_dual_reg_d1_weight_kernel
    reg2dp_d1_wgs_addr_high <= u_dual_reg_d1_wgs_addr_high
    reg2dp_d1_wgs_addr_low <= u_dual_reg_d1_wgs_addr_low
    reg2dp_d1_wmb_addr_high <= u_dual_reg_d1_wmb_addr_high
    reg2dp_d1_wmb_addr_low <= u_dual_reg_d1_wmb_addr_low
    reg2dp_d1_wmb_bytes <= u_dual_reg_d1_wmb_bytes
    reg2dp_d1_pad_bottom <= u_dual_reg_d1_pad_bottom
    reg2dp_d1_pad_left <= u_dual_reg_d1_pad_left
    reg2dp_d1_pad_right <= u_dual_reg_d1_pad_right
    reg2dp_d1_pad_top <= u_dual_reg_d1_pad_top
    reg2dp_d1_pad_value <= u_dual_reg_d1_pad_value
    csb_rresp_pd_w <= cat(lit(0, width: 1), csb_rresp_error, csb_rresp_rdat)
    csb_wresp_pd_w <= cat(lit(1, width: 1), csb_wresp_error, csb_wresp_rdat)
  end
end
