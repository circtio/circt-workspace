# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_reg.v:2 (fixed configuration)
class NvNvdlaPdpReg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_reg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :csb2pdp_req_pd, width: 63
  input :csb2pdp_req_pvld
  input :dp2reg_d0_perf_write_stall, width: 32
  input :dp2reg_d1_perf_write_stall, width: 32
  input :dp2reg_done
  input :dp2reg_inf_input_num, width: 32
  input :dp2reg_nan_input_num, width: 32
  input :dp2reg_nan_output_num, width: 32
  output :csb2pdp_req_prdy
  output :pdp2csb_resp_pd, width: 34
  output :pdp2csb_resp_valid
  output :reg2dp_cube_in_channel, width: 13
  output :reg2dp_cube_in_height, width: 13
  output :reg2dp_cube_in_width, width: 13
  output :reg2dp_cube_out_channel, width: 13
  output :reg2dp_cube_out_height, width: 13
  output :reg2dp_cube_out_width, width: 13
  output :reg2dp_cya, width: 32
  output :reg2dp_dma_en
  output :reg2dp_dst_base_addr_high, width: 32
  output :reg2dp_dst_base_addr_low, width: 32
  output :reg2dp_dst_line_stride, width: 32
  output :reg2dp_dst_ram_type
  output :reg2dp_dst_surface_stride, width: 32
  output :reg2dp_flying_mode
  output :reg2dp_input_data, width: 2
  output :reg2dp_interrupt_ptr
  output :reg2dp_kernel_height, width: 4
  output :reg2dp_kernel_stride_height, width: 4
  output :reg2dp_kernel_stride_width, width: 4
  output :reg2dp_kernel_width, width: 4
  output :reg2dp_nan_to_zero
  output :reg2dp_op_en
  output :reg2dp_pad_bottom, width: 3
  output :reg2dp_pad_left, width: 3
  output :reg2dp_pad_right, width: 3
  output :reg2dp_pad_top, width: 3
  output :reg2dp_pad_value_1x, width: 19
  output :reg2dp_pad_value_2x, width: 19
  output :reg2dp_pad_value_3x, width: 19
  output :reg2dp_pad_value_4x, width: 19
  output :reg2dp_pad_value_5x, width: 19
  output :reg2dp_pad_value_6x, width: 19
  output :reg2dp_pad_value_7x, width: 19
  output :reg2dp_partial_width_in_first, width: 10
  output :reg2dp_partial_width_in_last, width: 10
  output :reg2dp_partial_width_in_mid, width: 10
  output :reg2dp_partial_width_out_first, width: 10
  output :reg2dp_partial_width_out_last, width: 10
  output :reg2dp_partial_width_out_mid, width: 10
  output :reg2dp_pooling_method, width: 2
  output :reg2dp_recip_kernel_height, width: 17
  output :reg2dp_recip_kernel_width, width: 17
  output :reg2dp_split_num, width: 8
  output :reg2dp_src_base_addr_high, width: 32
  output :reg2dp_src_base_addr_low, width: 32
  output :reg2dp_src_line_stride, width: 32
  output :reg2dp_src_surface_stride, width: 32
  output :slcg_op_en, width: 3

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
  wire :reg2dp_d0_cube_in_channel, width: 13
  wire :reg2dp_d0_cube_in_height, width: 13
  wire :reg2dp_d0_cube_in_width, width: 13
  wire :reg2dp_d0_cube_out_channel, width: 13
  wire :reg2dp_d0_cube_out_height, width: 13
  wire :reg2dp_d0_cube_out_width, width: 13
  wire :reg2dp_d0_cya, width: 32
  wire :reg2dp_d0_dma_en
  wire :reg2dp_d0_dst_base_addr_high, width: 32
  wire :reg2dp_d0_dst_base_addr_low, width: 32
  wire :reg2dp_d0_dst_line_stride, width: 32
  wire :reg2dp_d0_dst_ram_type
  wire :reg2dp_d0_dst_surface_stride, width: 32
  wire :reg2dp_d0_flying_mode
  wire :reg2dp_d0_input_data, width: 2
  wire :reg2dp_d0_kernel_height, width: 4
  wire :reg2dp_d0_kernel_stride_height, width: 4
  wire :reg2dp_d0_kernel_stride_width, width: 4
  wire :reg2dp_d0_kernel_width, width: 4
  wire :reg2dp_d0_nan_to_zero
  wire :reg2dp_d0_op_en_trigger
  wire :reg2dp_d0_pad_bottom, width: 3
  wire :reg2dp_d0_pad_left, width: 3
  wire :reg2dp_d0_pad_right, width: 3
  wire :reg2dp_d0_pad_top, width: 3
  wire :reg2dp_d0_pad_value_1x, width: 19
  wire :reg2dp_d0_pad_value_2x, width: 19
  wire :reg2dp_d0_pad_value_3x, width: 19
  wire :reg2dp_d0_pad_value_4x, width: 19
  wire :reg2dp_d0_pad_value_5x, width: 19
  wire :reg2dp_d0_pad_value_6x, width: 19
  wire :reg2dp_d0_pad_value_7x, width: 19
  wire :reg2dp_d0_partial_width_in_first, width: 10
  wire :reg2dp_d0_partial_width_in_last, width: 10
  wire :reg2dp_d0_partial_width_in_mid, width: 10
  wire :reg2dp_d0_partial_width_out_first, width: 10
  wire :reg2dp_d0_partial_width_out_last, width: 10
  wire :reg2dp_d0_partial_width_out_mid, width: 10
  wire :reg2dp_d0_pooling_method, width: 2
  wire :reg2dp_d0_recip_kernel_height, width: 17
  wire :reg2dp_d0_recip_kernel_width, width: 17
  wire :reg2dp_d0_split_num, width: 8
  wire :reg2dp_d0_src_base_addr_high, width: 32
  wire :reg2dp_d0_src_base_addr_low, width: 32
  wire :reg2dp_d0_src_line_stride, width: 32
  wire :reg2dp_d0_src_surface_stride, width: 32
  wire :reg2dp_d1_cube_in_channel, width: 13
  wire :reg2dp_d1_cube_in_height, width: 13
  wire :reg2dp_d1_cube_in_width, width: 13
  wire :reg2dp_d1_cube_out_channel, width: 13
  wire :reg2dp_d1_cube_out_height, width: 13
  wire :reg2dp_d1_cube_out_width, width: 13
  wire :reg2dp_d1_cya, width: 32
  wire :reg2dp_d1_dma_en
  wire :reg2dp_d1_dst_base_addr_high, width: 32
  wire :reg2dp_d1_dst_base_addr_low, width: 32
  wire :reg2dp_d1_dst_line_stride, width: 32
  wire :reg2dp_d1_dst_ram_type
  wire :reg2dp_d1_dst_surface_stride, width: 32
  wire :reg2dp_d1_flying_mode
  wire :reg2dp_d1_input_data, width: 2
  wire :reg2dp_d1_kernel_height, width: 4
  wire :reg2dp_d1_kernel_stride_height, width: 4
  wire :reg2dp_d1_kernel_stride_width, width: 4
  wire :reg2dp_d1_kernel_width, width: 4
  wire :reg2dp_d1_nan_to_zero
  wire :reg2dp_d1_op_en_trigger
  wire :reg2dp_d1_pad_bottom, width: 3
  wire :reg2dp_d1_pad_left, width: 3
  wire :reg2dp_d1_pad_right, width: 3
  wire :reg2dp_d1_pad_top, width: 3
  wire :reg2dp_d1_pad_value_1x, width: 19
  wire :reg2dp_d1_pad_value_2x, width: 19
  wire :reg2dp_d1_pad_value_3x, width: 19
  wire :reg2dp_d1_pad_value_4x, width: 19
  wire :reg2dp_d1_pad_value_5x, width: 19
  wire :reg2dp_d1_pad_value_6x, width: 19
  wire :reg2dp_d1_pad_value_7x, width: 19
  wire :reg2dp_d1_partial_width_in_first, width: 10
  wire :reg2dp_d1_partial_width_in_last, width: 10
  wire :reg2dp_d1_partial_width_in_mid, width: 10
  wire :reg2dp_d1_partial_width_out_first, width: 10
  wire :reg2dp_d1_partial_width_out_last, width: 10
  wire :reg2dp_d1_partial_width_out_mid, width: 10
  wire :reg2dp_d1_pooling_method, width: 2
  wire :reg2dp_d1_recip_kernel_height, width: 17
  wire :reg2dp_d1_recip_kernel_width, width: 17
  wire :reg2dp_d1_split_num, width: 8
  wire :reg2dp_d1_src_base_addr_high, width: 32
  wire :reg2dp_d1_src_base_addr_low, width: 32
  wire :reg2dp_d1_src_line_stride, width: 32
  wire :reg2dp_d1_src_surface_stride, width: 32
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
  wire :slcg_op_en_d0, width: 3
  wire :dp2reg_consumer
  wire :dp2reg_d0_clr
  wire :dp2reg_d0_inf_input_num, width: 32
  wire :dp2reg_d0_inf_input_num_w, width: 32
  wire :dp2reg_d0_nan_input_num, width: 32
  wire :dp2reg_d0_nan_input_num_w, width: 32
  wire :dp2reg_d0_nan_output_num, width: 32
  wire :dp2reg_d0_nan_output_num_w, width: 32
  wire :dp2reg_d0_reg
  wire :dp2reg_d0_set
  wire :dp2reg_d1_clr
  wire :dp2reg_d1_inf_input_num, width: 32
  wire :dp2reg_d1_inf_input_num_w, width: 32
  wire :dp2reg_d1_nan_input_num, width: 32
  wire :dp2reg_d1_nan_input_num_w, width: 32
  wire :dp2reg_d1_nan_output_num, width: 32
  wire :dp2reg_d1_nan_output_num_w, width: 32
  wire :dp2reg_d1_reg
  wire :dp2reg_d1_set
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
  wire :slcg_op_en_d1, width: 3
  wire :slcg_op_en_d2, width: 3
  wire :slcg_op_en_d3, width: 3
  wire :u_single_reg_reg_rd_data, width: 32
  wire :u_single_reg_reg_offset, width: 12
  wire :u_dual_reg_d0_reg_rd_data, width: 32
  wire :u_dual_reg_d0_reg_offset, width: 12
  wire :u_dual_reg_d0_cya, width: 32
  wire :u_dual_reg_d0_cube_in_channel, width: 13
  wire :u_dual_reg_d0_cube_in_height, width: 13
  wire :u_dual_reg_d0_cube_in_width, width: 13
  wire :u_dual_reg_d0_cube_out_channel, width: 13
  wire :u_dual_reg_d0_cube_out_height, width: 13
  wire :u_dual_reg_d0_cube_out_width, width: 13
  wire :u_dual_reg_d0_input_data, width: 2
  wire :u_dual_reg_d0_dst_base_addr_high, width: 32
  wire :u_dual_reg_d0_dst_base_addr_low, width: 32
  wire :u_dual_reg_d0_dst_line_stride, width: 32
  wire :u_dual_reg_d0_dst_surface_stride, width: 32
  wire :u_dual_reg_d0_pooling_method, width: 2
  wire :u_dual_reg_d0_split_num, width: 8
  wire :u_dual_reg_d0_partial_width_in_first, width: 10
  wire :u_dual_reg_d0_partial_width_in_last, width: 10
  wire :u_dual_reg_d0_partial_width_in_mid, width: 10
  wire :u_dual_reg_d0_partial_width_out_first, width: 10
  wire :u_dual_reg_d0_partial_width_out_last, width: 10
  wire :u_dual_reg_d0_partial_width_out_mid, width: 10
  wire :u_dual_reg_d0_kernel_height, width: 4
  wire :u_dual_reg_d0_kernel_stride_height, width: 4
  wire :u_dual_reg_d0_kernel_stride_width, width: 4
  wire :u_dual_reg_d0_kernel_width, width: 4
  wire :u_dual_reg_d0_pad_bottom, width: 3
  wire :u_dual_reg_d0_pad_left, width: 3
  wire :u_dual_reg_d0_pad_right, width: 3
  wire :u_dual_reg_d0_pad_top, width: 3
  wire :u_dual_reg_d0_pad_value_1x, width: 19
  wire :u_dual_reg_d0_pad_value_2x, width: 19
  wire :u_dual_reg_d0_pad_value_3x, width: 19
  wire :u_dual_reg_d0_pad_value_4x, width: 19
  wire :u_dual_reg_d0_pad_value_5x, width: 19
  wire :u_dual_reg_d0_pad_value_6x, width: 19
  wire :u_dual_reg_d0_pad_value_7x, width: 19
  wire :u_dual_reg_d0_recip_kernel_height, width: 17
  wire :u_dual_reg_d0_recip_kernel_width, width: 17
  wire :u_dual_reg_d0_src_base_addr_high, width: 32
  wire :u_dual_reg_d0_src_base_addr_low, width: 32
  wire :u_dual_reg_d0_src_line_stride, width: 32
  wire :u_dual_reg_d0_src_surface_stride, width: 32
  wire :u_dual_reg_d1_reg_rd_data, width: 32
  wire :u_dual_reg_d1_reg_offset, width: 12
  wire :u_dual_reg_d1_cya, width: 32
  wire :u_dual_reg_d1_cube_in_channel, width: 13
  wire :u_dual_reg_d1_cube_in_height, width: 13
  wire :u_dual_reg_d1_cube_in_width, width: 13
  wire :u_dual_reg_d1_cube_out_channel, width: 13
  wire :u_dual_reg_d1_cube_out_height, width: 13
  wire :u_dual_reg_d1_cube_out_width, width: 13
  wire :u_dual_reg_d1_input_data, width: 2
  wire :u_dual_reg_d1_dst_base_addr_high, width: 32
  wire :u_dual_reg_d1_dst_base_addr_low, width: 32
  wire :u_dual_reg_d1_dst_line_stride, width: 32
  wire :u_dual_reg_d1_dst_surface_stride, width: 32
  wire :u_dual_reg_d1_pooling_method, width: 2
  wire :u_dual_reg_d1_split_num, width: 8
  wire :u_dual_reg_d1_partial_width_in_first, width: 10
  wire :u_dual_reg_d1_partial_width_in_last, width: 10
  wire :u_dual_reg_d1_partial_width_in_mid, width: 10
  wire :u_dual_reg_d1_partial_width_out_first, width: 10
  wire :u_dual_reg_d1_partial_width_out_last, width: 10
  wire :u_dual_reg_d1_partial_width_out_mid, width: 10
  wire :u_dual_reg_d1_kernel_height, width: 4
  wire :u_dual_reg_d1_kernel_stride_height, width: 4
  wire :u_dual_reg_d1_kernel_stride_width, width: 4
  wire :u_dual_reg_d1_kernel_width, width: 4
  wire :u_dual_reg_d1_pad_bottom, width: 3
  wire :u_dual_reg_d1_pad_left, width: 3
  wire :u_dual_reg_d1_pad_right, width: 3
  wire :u_dual_reg_d1_pad_top, width: 3
  wire :u_dual_reg_d1_pad_value_1x, width: 19
  wire :u_dual_reg_d1_pad_value_2x, width: 19
  wire :u_dual_reg_d1_pad_value_3x, width: 19
  wire :u_dual_reg_d1_pad_value_4x, width: 19
  wire :u_dual_reg_d1_pad_value_5x, width: 19
  wire :u_dual_reg_d1_pad_value_6x, width: 19
  wire :u_dual_reg_d1_pad_value_7x, width: 19
  wire :u_dual_reg_d1_recip_kernel_height, width: 17
  wire :u_dual_reg_d1_recip_kernel_width, width: 17
  wire :u_dual_reg_d1_src_base_addr_high, width: 32
  wire :u_dual_reg_d1_src_base_addr_low, width: 32
  wire :u_dual_reg_d1_src_line_stride, width: 32
  wire :u_dual_reg_d1_src_surface_stride, width: 32

  instance :u_single_reg, NvNvdlaPdpRegSingle
  port [:u_single_reg, :reg_rd_data] => :u_single_reg_reg_rd_data
  port :u_single_reg_reg_offset => [:u_single_reg, :reg_offset]
  port :s_reg_wr_data => [:u_single_reg, :reg_wr_data]
  port :s_reg_wr_en => [:u_single_reg, :reg_wr_en]
  port :nvdla_core_clk => [:u_single_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_single_reg, :nvdla_core_rstn]
  port [:u_single_reg, :producer] => :reg2dp_producer
  port :dp2reg_consumer => [:u_single_reg, :consumer]
  port :dp2reg_status_0 => [:u_single_reg, :status_0]
  port :dp2reg_status_1 => [:u_single_reg, :status_1]

  instance :u_dual_reg_d0, NvNvdlaPdpRegDual
  port [:u_dual_reg_d0, :reg_rd_data] => :u_dual_reg_d0_reg_rd_data
  port :u_dual_reg_d0_reg_offset => [:u_dual_reg_d0, :reg_offset]
  port :d0_reg_wr_data => [:u_dual_reg_d0, :reg_wr_data]
  port :d0_reg_wr_en => [:u_dual_reg_d0, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d0, :nvdla_core_rstn]
  port [:u_dual_reg_d0, :cya] => :u_dual_reg_d0_cya
  port [:u_dual_reg_d0, :cube_in_channel] => :u_dual_reg_d0_cube_in_channel
  port [:u_dual_reg_d0, :cube_in_height] => :u_dual_reg_d0_cube_in_height
  port [:u_dual_reg_d0, :cube_in_width] => :u_dual_reg_d0_cube_in_width
  port [:u_dual_reg_d0, :cube_out_channel] => :u_dual_reg_d0_cube_out_channel
  port [:u_dual_reg_d0, :cube_out_height] => :u_dual_reg_d0_cube_out_height
  port [:u_dual_reg_d0, :cube_out_width] => :u_dual_reg_d0_cube_out_width
  port [:u_dual_reg_d0, :input_data] => :u_dual_reg_d0_input_data
  port [:u_dual_reg_d0, :dst_base_addr_high] => :u_dual_reg_d0_dst_base_addr_high
  port [:u_dual_reg_d0, :dst_base_addr_low] => :u_dual_reg_d0_dst_base_addr_low
  port [:u_dual_reg_d0, :dst_line_stride] => :u_dual_reg_d0_dst_line_stride
  port [:u_dual_reg_d0, :dst_ram_type] => :reg2dp_d0_dst_ram_type
  port [:u_dual_reg_d0, :dst_surface_stride] => :u_dual_reg_d0_dst_surface_stride
  port [:u_dual_reg_d0, :nan_to_zero] => :reg2dp_d0_nan_to_zero
  port [:u_dual_reg_d0, :flying_mode] => :reg2dp_d0_flying_mode
  port [:u_dual_reg_d0, :pooling_method] => :u_dual_reg_d0_pooling_method
  port [:u_dual_reg_d0, :split_num] => :u_dual_reg_d0_split_num
  port [:u_dual_reg_d0, :op_en_trigger] => :reg2dp_d0_op_en_trigger
  port [:u_dual_reg_d0, :partial_width_in_first] => :u_dual_reg_d0_partial_width_in_first
  port [:u_dual_reg_d0, :partial_width_in_last] => :u_dual_reg_d0_partial_width_in_last
  port [:u_dual_reg_d0, :partial_width_in_mid] => :u_dual_reg_d0_partial_width_in_mid
  port [:u_dual_reg_d0, :partial_width_out_first] => :u_dual_reg_d0_partial_width_out_first
  port [:u_dual_reg_d0, :partial_width_out_last] => :u_dual_reg_d0_partial_width_out_last
  port [:u_dual_reg_d0, :partial_width_out_mid] => :u_dual_reg_d0_partial_width_out_mid
  port [:u_dual_reg_d0, :dma_en] => :reg2dp_d0_dma_en
  port [:u_dual_reg_d0, :kernel_height] => :u_dual_reg_d0_kernel_height
  port [:u_dual_reg_d0, :kernel_stride_height] => :u_dual_reg_d0_kernel_stride_height
  port [:u_dual_reg_d0, :kernel_stride_width] => :u_dual_reg_d0_kernel_stride_width
  port [:u_dual_reg_d0, :kernel_width] => :u_dual_reg_d0_kernel_width
  port [:u_dual_reg_d0, :pad_bottom] => :u_dual_reg_d0_pad_bottom
  port [:u_dual_reg_d0, :pad_left] => :u_dual_reg_d0_pad_left
  port [:u_dual_reg_d0, :pad_right] => :u_dual_reg_d0_pad_right
  port [:u_dual_reg_d0, :pad_top] => :u_dual_reg_d0_pad_top
  port [:u_dual_reg_d0, :pad_value_1x] => :u_dual_reg_d0_pad_value_1x
  port [:u_dual_reg_d0, :pad_value_2x] => :u_dual_reg_d0_pad_value_2x
  port [:u_dual_reg_d0, :pad_value_3x] => :u_dual_reg_d0_pad_value_3x
  port [:u_dual_reg_d0, :pad_value_4x] => :u_dual_reg_d0_pad_value_4x
  port [:u_dual_reg_d0, :pad_value_5x] => :u_dual_reg_d0_pad_value_5x
  port [:u_dual_reg_d0, :pad_value_6x] => :u_dual_reg_d0_pad_value_6x
  port [:u_dual_reg_d0, :pad_value_7x] => :u_dual_reg_d0_pad_value_7x
  port [:u_dual_reg_d0, :recip_kernel_height] => :u_dual_reg_d0_recip_kernel_height
  port [:u_dual_reg_d0, :recip_kernel_width] => :u_dual_reg_d0_recip_kernel_width
  port [:u_dual_reg_d0, :src_base_addr_high] => :u_dual_reg_d0_src_base_addr_high
  port [:u_dual_reg_d0, :src_base_addr_low] => :u_dual_reg_d0_src_base_addr_low
  port [:u_dual_reg_d0, :src_line_stride] => :u_dual_reg_d0_src_line_stride
  port [:u_dual_reg_d0, :src_surface_stride] => :u_dual_reg_d0_src_surface_stride
  port :dp2reg_d0_inf_input_num => [:u_dual_reg_d0, :inf_input_num]
  port :dp2reg_d0_nan_input_num => [:u_dual_reg_d0, :nan_input_num]
  port :dp2reg_d0_nan_output_num => [:u_dual_reg_d0, :nan_output_num]
  port :reg2dp_d0_op_en => [:u_dual_reg_d0, :op_en]
  port :dp2reg_d0_perf_write_stall => [:u_dual_reg_d0, :perf_write_stall]

  instance :u_dual_reg_d1, NvNvdlaPdpRegDual
  port [:u_dual_reg_d1, :reg_rd_data] => :u_dual_reg_d1_reg_rd_data
  port :u_dual_reg_d1_reg_offset => [:u_dual_reg_d1, :reg_offset]
  port :d1_reg_wr_data => [:u_dual_reg_d1, :reg_wr_data]
  port :d1_reg_wr_en => [:u_dual_reg_d1, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d1, :nvdla_core_rstn]
  port [:u_dual_reg_d1, :cya] => :u_dual_reg_d1_cya
  port [:u_dual_reg_d1, :cube_in_channel] => :u_dual_reg_d1_cube_in_channel
  port [:u_dual_reg_d1, :cube_in_height] => :u_dual_reg_d1_cube_in_height
  port [:u_dual_reg_d1, :cube_in_width] => :u_dual_reg_d1_cube_in_width
  port [:u_dual_reg_d1, :cube_out_channel] => :u_dual_reg_d1_cube_out_channel
  port [:u_dual_reg_d1, :cube_out_height] => :u_dual_reg_d1_cube_out_height
  port [:u_dual_reg_d1, :cube_out_width] => :u_dual_reg_d1_cube_out_width
  port [:u_dual_reg_d1, :input_data] => :u_dual_reg_d1_input_data
  port [:u_dual_reg_d1, :dst_base_addr_high] => :u_dual_reg_d1_dst_base_addr_high
  port [:u_dual_reg_d1, :dst_base_addr_low] => :u_dual_reg_d1_dst_base_addr_low
  port [:u_dual_reg_d1, :dst_line_stride] => :u_dual_reg_d1_dst_line_stride
  port [:u_dual_reg_d1, :dst_ram_type] => :reg2dp_d1_dst_ram_type
  port [:u_dual_reg_d1, :dst_surface_stride] => :u_dual_reg_d1_dst_surface_stride
  port [:u_dual_reg_d1, :nan_to_zero] => :reg2dp_d1_nan_to_zero
  port [:u_dual_reg_d1, :flying_mode] => :reg2dp_d1_flying_mode
  port [:u_dual_reg_d1, :pooling_method] => :u_dual_reg_d1_pooling_method
  port [:u_dual_reg_d1, :split_num] => :u_dual_reg_d1_split_num
  port [:u_dual_reg_d1, :op_en_trigger] => :reg2dp_d1_op_en_trigger
  port [:u_dual_reg_d1, :partial_width_in_first] => :u_dual_reg_d1_partial_width_in_first
  port [:u_dual_reg_d1, :partial_width_in_last] => :u_dual_reg_d1_partial_width_in_last
  port [:u_dual_reg_d1, :partial_width_in_mid] => :u_dual_reg_d1_partial_width_in_mid
  port [:u_dual_reg_d1, :partial_width_out_first] => :u_dual_reg_d1_partial_width_out_first
  port [:u_dual_reg_d1, :partial_width_out_last] => :u_dual_reg_d1_partial_width_out_last
  port [:u_dual_reg_d1, :partial_width_out_mid] => :u_dual_reg_d1_partial_width_out_mid
  port [:u_dual_reg_d1, :dma_en] => :reg2dp_d1_dma_en
  port [:u_dual_reg_d1, :kernel_height] => :u_dual_reg_d1_kernel_height
  port [:u_dual_reg_d1, :kernel_stride_height] => :u_dual_reg_d1_kernel_stride_height
  port [:u_dual_reg_d1, :kernel_stride_width] => :u_dual_reg_d1_kernel_stride_width
  port [:u_dual_reg_d1, :kernel_width] => :u_dual_reg_d1_kernel_width
  port [:u_dual_reg_d1, :pad_bottom] => :u_dual_reg_d1_pad_bottom
  port [:u_dual_reg_d1, :pad_left] => :u_dual_reg_d1_pad_left
  port [:u_dual_reg_d1, :pad_right] => :u_dual_reg_d1_pad_right
  port [:u_dual_reg_d1, :pad_top] => :u_dual_reg_d1_pad_top
  port [:u_dual_reg_d1, :pad_value_1x] => :u_dual_reg_d1_pad_value_1x
  port [:u_dual_reg_d1, :pad_value_2x] => :u_dual_reg_d1_pad_value_2x
  port [:u_dual_reg_d1, :pad_value_3x] => :u_dual_reg_d1_pad_value_3x
  port [:u_dual_reg_d1, :pad_value_4x] => :u_dual_reg_d1_pad_value_4x
  port [:u_dual_reg_d1, :pad_value_5x] => :u_dual_reg_d1_pad_value_5x
  port [:u_dual_reg_d1, :pad_value_6x] => :u_dual_reg_d1_pad_value_6x
  port [:u_dual_reg_d1, :pad_value_7x] => :u_dual_reg_d1_pad_value_7x
  port [:u_dual_reg_d1, :recip_kernel_height] => :u_dual_reg_d1_recip_kernel_height
  port [:u_dual_reg_d1, :recip_kernel_width] => :u_dual_reg_d1_recip_kernel_width
  port [:u_dual_reg_d1, :src_base_addr_high] => :u_dual_reg_d1_src_base_addr_high
  port [:u_dual_reg_d1, :src_base_addr_low] => :u_dual_reg_d1_src_base_addr_low
  port [:u_dual_reg_d1, :src_line_stride] => :u_dual_reg_d1_src_line_stride
  port [:u_dual_reg_d1, :src_surface_stride] => :u_dual_reg_d1_src_surface_stride
  port :dp2reg_d1_inf_input_num => [:u_dual_reg_d1, :inf_input_num]
  port :dp2reg_d1_nan_input_num => [:u_dual_reg_d1, :nan_input_num]
  port :dp2reg_d1_nan_output_num => [:u_dual_reg_d1, :nan_output_num]
  port :reg2dp_d1_op_en => [:u_dual_reg_d1, :op_en]
  port :dp2reg_d1_perf_write_stall => [:u_dual_reg_d1, :perf_write_stall]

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
    req_pvld <= csb2pdp_req_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pd: 0 } do
    req_pd <= case_expr(csb2pdp_req_pvld, {
      1 => csb2pdp_req_pd,
      0 => req_pd
    }, default: lit(0, width: 63), width: 63)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp2csb_resp_pd: 0 } do
    pdp2csb_resp_pd <= mux(reg_rd_en, csb_rresp_pd_w, mux((reg_wr_en & req_nposted), csb_wresp_pd_w, pdp2csb_resp_pd))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp2csb_resp_valid: 0 } do
    pdp2csb_resp_valid <= ((reg_wr_en & req_nposted) | reg_rd_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_nan_input_num: 0 } do
    dp2reg_d0_nan_input_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_nan_input_num_w,
      0 => dp2reg_d0_nan_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_inf_input_num: 0 } do
    dp2reg_d0_inf_input_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_inf_input_num_w,
      0 => dp2reg_d0_inf_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_nan_output_num: 0 } do
    dp2reg_d0_nan_output_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_nan_output_num_w,
      0 => dp2reg_d0_nan_output_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_nan_input_num: 0 } do
    dp2reg_d1_nan_input_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_nan_input_num_w,
      0 => dp2reg_d1_nan_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_inf_input_num: 0 } do
    dp2reg_d1_inf_input_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_inf_input_num_w,
      0 => dp2reg_d1_inf_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_nan_output_num: 0 } do
    dp2reg_d1_nan_output_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_nan_output_num_w,
      0 => dp2reg_d1_nan_output_num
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
    slcg_op_en_d0 <= reg2dp_op_en_ori.replicate(3)
    slcg_op_en <= slcg_op_en_d3
    select_s <= (reg_offset[11..0].resize(32) < lit(8, width: 32))
    select_d0 <= (reg_offset[11..0].resize(32).uge(lit(8, width: 32)) & (reg2dp_producer == lit(0, width: 1)))
    select_d1 <= (reg_offset[11..0].resize(32).uge(lit(8, width: 32)) & (reg2dp_producer == lit(1, width: 1)))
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
    csb2pdp_req_prdy <= lit(1, width: 1)
    reg_offset <= cat(req_addr, lit(0, width: 2))
    reg_wr_data <= req_wdat
    reg_wr_en <= (req_pvld & req_write)
    reg_rd_en <= (req_pvld & (~req_write))
    csb_rresp_rdat <= reg_rd_data
    csb_rresp_error <= lit(0, width: 1)
    csb_wresp_rdat <= lit(0, width: 32)
    csb_wresp_error <= lit(0, width: 1)
    reg2dp_cya <= mux(dp2reg_consumer, reg2dp_d1_cya, reg2dp_d0_cya)
    reg2dp_cube_in_channel <= mux(dp2reg_consumer, reg2dp_d1_cube_in_channel, reg2dp_d0_cube_in_channel)
    reg2dp_cube_in_height <= mux(dp2reg_consumer, reg2dp_d1_cube_in_height, reg2dp_d0_cube_in_height)
    reg2dp_cube_in_width <= mux(dp2reg_consumer, reg2dp_d1_cube_in_width, reg2dp_d0_cube_in_width)
    reg2dp_cube_out_channel <= mux(dp2reg_consumer, reg2dp_d1_cube_out_channel, reg2dp_d0_cube_out_channel)
    reg2dp_cube_out_height <= mux(dp2reg_consumer, reg2dp_d1_cube_out_height, reg2dp_d0_cube_out_height)
    reg2dp_cube_out_width <= mux(dp2reg_consumer, reg2dp_d1_cube_out_width, reg2dp_d0_cube_out_width)
    reg2dp_input_data <= mux(dp2reg_consumer, reg2dp_d1_input_data, reg2dp_d0_input_data)
    reg2dp_dst_base_addr_high <= mux(dp2reg_consumer, reg2dp_d1_dst_base_addr_high, reg2dp_d0_dst_base_addr_high)
    reg2dp_dst_base_addr_low <= mux(dp2reg_consumer, reg2dp_d1_dst_base_addr_low, reg2dp_d0_dst_base_addr_low)
    reg2dp_dst_line_stride <= mux(dp2reg_consumer, reg2dp_d1_dst_line_stride, reg2dp_d0_dst_line_stride)
    reg2dp_dst_ram_type <= mux(dp2reg_consumer, reg2dp_d1_dst_ram_type, reg2dp_d0_dst_ram_type)
    reg2dp_dst_surface_stride <= mux(dp2reg_consumer, reg2dp_d1_dst_surface_stride, reg2dp_d0_dst_surface_stride)
    reg2dp_nan_to_zero <= mux(dp2reg_consumer, reg2dp_d1_nan_to_zero, reg2dp_d0_nan_to_zero)
    reg2dp_flying_mode <= mux(dp2reg_consumer, reg2dp_d1_flying_mode, reg2dp_d0_flying_mode)
    reg2dp_pooling_method <= mux(dp2reg_consumer, reg2dp_d1_pooling_method, reg2dp_d0_pooling_method)
    reg2dp_split_num <= mux(dp2reg_consumer, reg2dp_d1_split_num, reg2dp_d0_split_num)
    reg2dp_partial_width_in_first <= mux(dp2reg_consumer, reg2dp_d1_partial_width_in_first, reg2dp_d0_partial_width_in_first)
    reg2dp_partial_width_in_last <= mux(dp2reg_consumer, reg2dp_d1_partial_width_in_last, reg2dp_d0_partial_width_in_last)
    reg2dp_partial_width_in_mid <= mux(dp2reg_consumer, reg2dp_d1_partial_width_in_mid, reg2dp_d0_partial_width_in_mid)
    reg2dp_partial_width_out_first <= mux(dp2reg_consumer, reg2dp_d1_partial_width_out_first, reg2dp_d0_partial_width_out_first)
    reg2dp_partial_width_out_last <= mux(dp2reg_consumer, reg2dp_d1_partial_width_out_last, reg2dp_d0_partial_width_out_last)
    reg2dp_partial_width_out_mid <= mux(dp2reg_consumer, reg2dp_d1_partial_width_out_mid, reg2dp_d0_partial_width_out_mid)
    reg2dp_dma_en <= mux(dp2reg_consumer, reg2dp_d1_dma_en, reg2dp_d0_dma_en)
    reg2dp_kernel_height <= mux(dp2reg_consumer, reg2dp_d1_kernel_height, reg2dp_d0_kernel_height)
    reg2dp_kernel_stride_height <= mux(dp2reg_consumer, reg2dp_d1_kernel_stride_height, reg2dp_d0_kernel_stride_height)
    reg2dp_kernel_stride_width <= mux(dp2reg_consumer, reg2dp_d1_kernel_stride_width, reg2dp_d0_kernel_stride_width)
    reg2dp_kernel_width <= mux(dp2reg_consumer, reg2dp_d1_kernel_width, reg2dp_d0_kernel_width)
    reg2dp_pad_bottom <= mux(dp2reg_consumer, reg2dp_d1_pad_bottom, reg2dp_d0_pad_bottom)
    reg2dp_pad_left <= mux(dp2reg_consumer, reg2dp_d1_pad_left, reg2dp_d0_pad_left)
    reg2dp_pad_right <= mux(dp2reg_consumer, reg2dp_d1_pad_right, reg2dp_d0_pad_right)
    reg2dp_pad_top <= mux(dp2reg_consumer, reg2dp_d1_pad_top, reg2dp_d0_pad_top)
    reg2dp_pad_value_1x <= mux(dp2reg_consumer, reg2dp_d1_pad_value_1x, reg2dp_d0_pad_value_1x)
    reg2dp_pad_value_2x <= mux(dp2reg_consumer, reg2dp_d1_pad_value_2x, reg2dp_d0_pad_value_2x)
    reg2dp_pad_value_3x <= mux(dp2reg_consumer, reg2dp_d1_pad_value_3x, reg2dp_d0_pad_value_3x)
    reg2dp_pad_value_4x <= mux(dp2reg_consumer, reg2dp_d1_pad_value_4x, reg2dp_d0_pad_value_4x)
    reg2dp_pad_value_5x <= mux(dp2reg_consumer, reg2dp_d1_pad_value_5x, reg2dp_d0_pad_value_5x)
    reg2dp_pad_value_6x <= mux(dp2reg_consumer, reg2dp_d1_pad_value_6x, reg2dp_d0_pad_value_6x)
    reg2dp_pad_value_7x <= mux(dp2reg_consumer, reg2dp_d1_pad_value_7x, reg2dp_d0_pad_value_7x)
    reg2dp_recip_kernel_height <= mux(dp2reg_consumer, reg2dp_d1_recip_kernel_height, reg2dp_d0_recip_kernel_height)
    reg2dp_recip_kernel_width <= mux(dp2reg_consumer, reg2dp_d1_recip_kernel_width, reg2dp_d0_recip_kernel_width)
    reg2dp_src_base_addr_high <= mux(dp2reg_consumer, reg2dp_d1_src_base_addr_high, reg2dp_d0_src_base_addr_high)
    reg2dp_src_base_addr_low <= mux(dp2reg_consumer, reg2dp_d1_src_base_addr_low, reg2dp_d0_src_base_addr_low)
    reg2dp_src_line_stride <= mux(dp2reg_consumer, reg2dp_d1_src_line_stride, reg2dp_d0_src_line_stride)
    reg2dp_src_surface_stride <= mux(dp2reg_consumer, reg2dp_d1_src_surface_stride, reg2dp_d0_src_surface_stride)
    reg2dp_interrupt_ptr <= dp2reg_consumer
    dp2reg_d0_set <= (reg2dp_d0_op_en & (~reg2dp_d0_op_en_w))
    dp2reg_d0_clr <= ((~reg2dp_d0_op_en) & reg2dp_d0_op_en_w)
    dp2reg_d0_reg <= (reg2dp_d0_op_en ^ reg2dp_d0_op_en_w)
    dp2reg_d1_set <= (reg2dp_d1_op_en & (~reg2dp_d1_op_en_w))
    dp2reg_d1_clr <= ((~reg2dp_d1_op_en) & reg2dp_d1_op_en_w)
    dp2reg_d1_reg <= (reg2dp_d1_op_en ^ reg2dp_d1_op_en_w)
    dp2reg_d0_nan_input_num_w <= mux(dp2reg_d0_set, dp2reg_nan_input_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_nan_input_num))
    dp2reg_d0_inf_input_num_w <= mux(dp2reg_d0_set, dp2reg_inf_input_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_inf_input_num))
    dp2reg_d0_nan_output_num_w <= mux(dp2reg_d0_set, dp2reg_nan_output_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_nan_output_num))
    dp2reg_d1_nan_input_num_w <= mux(dp2reg_d1_set, dp2reg_nan_input_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_nan_input_num))
    dp2reg_d1_inf_input_num_w <= mux(dp2reg_d1_set, dp2reg_inf_input_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_inf_input_num))
    dp2reg_d1_nan_output_num_w <= mux(dp2reg_d1_set, dp2reg_nan_output_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_nan_output_num))
    s_reg_rd_data <= u_single_reg_reg_rd_data
    u_single_reg_reg_offset <= s_reg_offset[11..0]
    d0_reg_rd_data <= u_dual_reg_d0_reg_rd_data
    u_dual_reg_d0_reg_offset <= d0_reg_offset[11..0]
    reg2dp_d0_cya <= u_dual_reg_d0_cya
    reg2dp_d0_cube_in_channel <= u_dual_reg_d0_cube_in_channel
    reg2dp_d0_cube_in_height <= u_dual_reg_d0_cube_in_height
    reg2dp_d0_cube_in_width <= u_dual_reg_d0_cube_in_width
    reg2dp_d0_cube_out_channel <= u_dual_reg_d0_cube_out_channel
    reg2dp_d0_cube_out_height <= u_dual_reg_d0_cube_out_height
    reg2dp_d0_cube_out_width <= u_dual_reg_d0_cube_out_width
    reg2dp_d0_input_data <= u_dual_reg_d0_input_data
    reg2dp_d0_dst_base_addr_high <= u_dual_reg_d0_dst_base_addr_high
    reg2dp_d0_dst_base_addr_low <= u_dual_reg_d0_dst_base_addr_low
    reg2dp_d0_dst_line_stride <= u_dual_reg_d0_dst_line_stride
    reg2dp_d0_dst_surface_stride <= u_dual_reg_d0_dst_surface_stride
    reg2dp_d0_pooling_method <= u_dual_reg_d0_pooling_method
    reg2dp_d0_split_num <= u_dual_reg_d0_split_num
    reg2dp_d0_partial_width_in_first <= u_dual_reg_d0_partial_width_in_first
    reg2dp_d0_partial_width_in_last <= u_dual_reg_d0_partial_width_in_last
    reg2dp_d0_partial_width_in_mid <= u_dual_reg_d0_partial_width_in_mid
    reg2dp_d0_partial_width_out_first <= u_dual_reg_d0_partial_width_out_first
    reg2dp_d0_partial_width_out_last <= u_dual_reg_d0_partial_width_out_last
    reg2dp_d0_partial_width_out_mid <= u_dual_reg_d0_partial_width_out_mid
    reg2dp_d0_kernel_height <= u_dual_reg_d0_kernel_height
    reg2dp_d0_kernel_stride_height <= u_dual_reg_d0_kernel_stride_height
    reg2dp_d0_kernel_stride_width <= u_dual_reg_d0_kernel_stride_width
    reg2dp_d0_kernel_width <= u_dual_reg_d0_kernel_width
    reg2dp_d0_pad_bottom <= u_dual_reg_d0_pad_bottom
    reg2dp_d0_pad_left <= u_dual_reg_d0_pad_left
    reg2dp_d0_pad_right <= u_dual_reg_d0_pad_right
    reg2dp_d0_pad_top <= u_dual_reg_d0_pad_top
    reg2dp_d0_pad_value_1x <= u_dual_reg_d0_pad_value_1x
    reg2dp_d0_pad_value_2x <= u_dual_reg_d0_pad_value_2x
    reg2dp_d0_pad_value_3x <= u_dual_reg_d0_pad_value_3x
    reg2dp_d0_pad_value_4x <= u_dual_reg_d0_pad_value_4x
    reg2dp_d0_pad_value_5x <= u_dual_reg_d0_pad_value_5x
    reg2dp_d0_pad_value_6x <= u_dual_reg_d0_pad_value_6x
    reg2dp_d0_pad_value_7x <= u_dual_reg_d0_pad_value_7x
    reg2dp_d0_recip_kernel_height <= u_dual_reg_d0_recip_kernel_height
    reg2dp_d0_recip_kernel_width <= u_dual_reg_d0_recip_kernel_width
    reg2dp_d0_src_base_addr_high <= u_dual_reg_d0_src_base_addr_high
    reg2dp_d0_src_base_addr_low <= u_dual_reg_d0_src_base_addr_low
    reg2dp_d0_src_line_stride <= u_dual_reg_d0_src_line_stride
    reg2dp_d0_src_surface_stride <= u_dual_reg_d0_src_surface_stride
    d1_reg_rd_data <= u_dual_reg_d1_reg_rd_data
    u_dual_reg_d1_reg_offset <= d1_reg_offset[11..0]
    reg2dp_d1_cya <= u_dual_reg_d1_cya
    reg2dp_d1_cube_in_channel <= u_dual_reg_d1_cube_in_channel
    reg2dp_d1_cube_in_height <= u_dual_reg_d1_cube_in_height
    reg2dp_d1_cube_in_width <= u_dual_reg_d1_cube_in_width
    reg2dp_d1_cube_out_channel <= u_dual_reg_d1_cube_out_channel
    reg2dp_d1_cube_out_height <= u_dual_reg_d1_cube_out_height
    reg2dp_d1_cube_out_width <= u_dual_reg_d1_cube_out_width
    reg2dp_d1_input_data <= u_dual_reg_d1_input_data
    reg2dp_d1_dst_base_addr_high <= u_dual_reg_d1_dst_base_addr_high
    reg2dp_d1_dst_base_addr_low <= u_dual_reg_d1_dst_base_addr_low
    reg2dp_d1_dst_line_stride <= u_dual_reg_d1_dst_line_stride
    reg2dp_d1_dst_surface_stride <= u_dual_reg_d1_dst_surface_stride
    reg2dp_d1_pooling_method <= u_dual_reg_d1_pooling_method
    reg2dp_d1_split_num <= u_dual_reg_d1_split_num
    reg2dp_d1_partial_width_in_first <= u_dual_reg_d1_partial_width_in_first
    reg2dp_d1_partial_width_in_last <= u_dual_reg_d1_partial_width_in_last
    reg2dp_d1_partial_width_in_mid <= u_dual_reg_d1_partial_width_in_mid
    reg2dp_d1_partial_width_out_first <= u_dual_reg_d1_partial_width_out_first
    reg2dp_d1_partial_width_out_last <= u_dual_reg_d1_partial_width_out_last
    reg2dp_d1_partial_width_out_mid <= u_dual_reg_d1_partial_width_out_mid
    reg2dp_d1_kernel_height <= u_dual_reg_d1_kernel_height
    reg2dp_d1_kernel_stride_height <= u_dual_reg_d1_kernel_stride_height
    reg2dp_d1_kernel_stride_width <= u_dual_reg_d1_kernel_stride_width
    reg2dp_d1_kernel_width <= u_dual_reg_d1_kernel_width
    reg2dp_d1_pad_bottom <= u_dual_reg_d1_pad_bottom
    reg2dp_d1_pad_left <= u_dual_reg_d1_pad_left
    reg2dp_d1_pad_right <= u_dual_reg_d1_pad_right
    reg2dp_d1_pad_top <= u_dual_reg_d1_pad_top
    reg2dp_d1_pad_value_1x <= u_dual_reg_d1_pad_value_1x
    reg2dp_d1_pad_value_2x <= u_dual_reg_d1_pad_value_2x
    reg2dp_d1_pad_value_3x <= u_dual_reg_d1_pad_value_3x
    reg2dp_d1_pad_value_4x <= u_dual_reg_d1_pad_value_4x
    reg2dp_d1_pad_value_5x <= u_dual_reg_d1_pad_value_5x
    reg2dp_d1_pad_value_6x <= u_dual_reg_d1_pad_value_6x
    reg2dp_d1_pad_value_7x <= u_dual_reg_d1_pad_value_7x
    reg2dp_d1_recip_kernel_height <= u_dual_reg_d1_recip_kernel_height
    reg2dp_d1_recip_kernel_width <= u_dual_reg_d1_recip_kernel_width
    reg2dp_d1_src_base_addr_high <= u_dual_reg_d1_src_base_addr_high
    reg2dp_d1_src_base_addr_low <= u_dual_reg_d1_src_base_addr_low
    reg2dp_d1_src_line_stride <= u_dual_reg_d1_src_line_stride
    reg2dp_d1_src_surface_stride <= u_dual_reg_d1_src_surface_stride
    csb_rresp_pd_w <= cat(lit(0, width: 1), csb_rresp_error, csb_rresp_rdat)
    csb_wresp_pd_w <= cat(lit(1, width: 1), csb_wresp_error, csb_wresp_rdat)
  end
end
