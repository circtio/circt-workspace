# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_REG_dual.v:2 (fixed configuration)
class NvNvdlaPdpRegDual < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_REG_dual"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :cya, width: 32
  output :cube_in_channel, width: 13
  output :cube_in_height, width: 13
  output :cube_in_width, width: 13
  output :cube_out_channel, width: 13
  output :cube_out_height, width: 13
  output :cube_out_width, width: 13
  output :input_data, width: 2
  output :dst_base_addr_high, width: 32
  output :dst_base_addr_low, width: 32
  output :dst_line_stride, width: 32
  output :dst_ram_type
  output :dst_surface_stride, width: 32
  output :nan_to_zero
  output :flying_mode
  output :pooling_method, width: 2
  output :split_num, width: 8
  output :op_en_trigger
  output :partial_width_in_first, width: 10
  output :partial_width_in_last, width: 10
  output :partial_width_in_mid, width: 10
  output :partial_width_out_first, width: 10
  output :partial_width_out_last, width: 10
  output :partial_width_out_mid, width: 10
  output :dma_en
  output :kernel_height, width: 4
  output :kernel_stride_height, width: 4
  output :kernel_stride_width, width: 4
  output :kernel_width, width: 4
  output :pad_bottom, width: 3
  output :pad_left, width: 3
  output :pad_right, width: 3
  output :pad_top, width: 3
  output :pad_value_1x, width: 19
  output :pad_value_2x, width: 19
  output :pad_value_3x, width: 19
  output :pad_value_4x, width: 19
  output :pad_value_5x, width: 19
  output :pad_value_6x, width: 19
  output :pad_value_7x, width: 19
  output :recip_kernel_height, width: 17
  output :recip_kernel_width, width: 17
  output :src_base_addr_high, width: 32
  output :src_base_addr_low, width: 32
  output :src_line_stride, width: 32
  output :src_surface_stride, width: 32
  input :inf_input_num, width: 32
  input :nan_input_num, width: 32
  input :nan_output_num, width: 32
  input :op_en
  input :perf_write_stall, width: 32

  wire :nvdla_pdp_d_cya_0_out, width: 32
  wire :nvdla_pdp_d_data_cube_in_channel_0_out, width: 32
  wire :nvdla_pdp_d_data_cube_in_height_0_out, width: 32
  wire :nvdla_pdp_d_data_cube_in_width_0_out, width: 32
  wire :nvdla_pdp_d_data_cube_out_channel_0_out, width: 32
  wire :nvdla_pdp_d_data_cube_out_height_0_out, width: 32
  wire :nvdla_pdp_d_data_cube_out_width_0_out, width: 32
  wire :nvdla_pdp_d_data_format_0_out, width: 32
  wire :nvdla_pdp_d_dst_base_addr_high_0_out, width: 32
  wire :nvdla_pdp_d_dst_base_addr_low_0_out, width: 32
  wire :nvdla_pdp_d_dst_line_stride_0_out, width: 32
  wire :nvdla_pdp_d_dst_ram_cfg_0_out, width: 32
  wire :nvdla_pdp_d_dst_surface_stride_0_out, width: 32
  wire :nvdla_pdp_d_inf_input_num_0_out, width: 32
  wire :nvdla_pdp_d_nan_flush_to_zero_0_out, width: 32
  wire :nvdla_pdp_d_nan_input_num_0_out, width: 32
  wire :nvdla_pdp_d_nan_output_num_0_out, width: 32
  wire :nvdla_pdp_d_op_enable_0_out, width: 32
  wire :nvdla_pdp_d_operation_mode_cfg_0_out, width: 32
  wire :nvdla_pdp_d_partial_width_in_0_out, width: 32
  wire :nvdla_pdp_d_partial_width_out_0_out, width: 32
  wire :nvdla_pdp_d_perf_enable_0_out, width: 32
  wire :nvdla_pdp_d_perf_write_stall_0_out, width: 32
  wire :nvdla_pdp_d_pooling_kernel_cfg_0_out, width: 32
  wire :nvdla_pdp_d_pooling_padding_cfg_0_out, width: 32
  wire :nvdla_pdp_d_pooling_padding_value_1_cfg_0_out, width: 32
  wire :nvdla_pdp_d_pooling_padding_value_2_cfg_0_out, width: 32
  wire :nvdla_pdp_d_pooling_padding_value_3_cfg_0_out, width: 32
  wire :nvdla_pdp_d_pooling_padding_value_4_cfg_0_out, width: 32
  wire :nvdla_pdp_d_pooling_padding_value_5_cfg_0_out, width: 32
  wire :nvdla_pdp_d_pooling_padding_value_6_cfg_0_out, width: 32
  wire :nvdla_pdp_d_pooling_padding_value_7_cfg_0_out, width: 32
  wire :nvdla_pdp_d_recip_kernel_height_0_out, width: 32
  wire :nvdla_pdp_d_recip_kernel_width_0_out, width: 32
  wire :nvdla_pdp_d_src_base_addr_high_0_out, width: 32
  wire :nvdla_pdp_d_src_base_addr_low_0_out, width: 32
  wire :nvdla_pdp_d_src_line_stride_0_out, width: 32
  wire :nvdla_pdp_d_src_surface_stride_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_pdp_d_cya_0_wren
  wire :nvdla_pdp_d_data_cube_in_channel_0_wren
  wire :nvdla_pdp_d_data_cube_in_height_0_wren
  wire :nvdla_pdp_d_data_cube_in_width_0_wren
  wire :nvdla_pdp_d_data_cube_out_channel_0_wren
  wire :nvdla_pdp_d_data_cube_out_height_0_wren
  wire :nvdla_pdp_d_data_cube_out_width_0_wren
  wire :nvdla_pdp_d_data_format_0_wren
  wire :nvdla_pdp_d_dst_base_addr_high_0_wren
  wire :nvdla_pdp_d_dst_base_addr_low_0_wren
  wire :nvdla_pdp_d_dst_line_stride_0_wren
  wire :nvdla_pdp_d_dst_ram_cfg_0_wren
  wire :nvdla_pdp_d_dst_surface_stride_0_wren
  wire :nvdla_pdp_d_inf_input_num_0_wren
  wire :nvdla_pdp_d_nan_flush_to_zero_0_wren
  wire :nvdla_pdp_d_nan_input_num_0_wren
  wire :nvdla_pdp_d_nan_output_num_0_wren
  wire :nvdla_pdp_d_operation_mode_cfg_0_wren
  wire :nvdla_pdp_d_op_enable_0_wren
  wire :nvdla_pdp_d_partial_width_in_0_wren
  wire :nvdla_pdp_d_partial_width_out_0_wren
  wire :nvdla_pdp_d_perf_enable_0_wren
  wire :nvdla_pdp_d_perf_write_stall_0_wren
  wire :nvdla_pdp_d_pooling_kernel_cfg_0_wren
  wire :nvdla_pdp_d_pooling_padding_cfg_0_wren
  wire :nvdla_pdp_d_pooling_padding_value_1_cfg_0_wren
  wire :nvdla_pdp_d_pooling_padding_value_2_cfg_0_wren
  wire :nvdla_pdp_d_pooling_padding_value_3_cfg_0_wren
  wire :nvdla_pdp_d_pooling_padding_value_4_cfg_0_wren
  wire :nvdla_pdp_d_pooling_padding_value_5_cfg_0_wren
  wire :nvdla_pdp_d_pooling_padding_value_6_cfg_0_wren
  wire :nvdla_pdp_d_pooling_padding_value_7_cfg_0_wren
  wire :nvdla_pdp_d_recip_kernel_height_0_wren
  wire :nvdla_pdp_d_recip_kernel_width_0_wren
  wire :nvdla_pdp_d_src_base_addr_high_0_wren
  wire :nvdla_pdp_d_src_base_addr_low_0_wren
  wire :nvdla_pdp_d_src_line_stride_0_wren
  wire :nvdla_pdp_d_src_surface_stride_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cya: 0, cube_in_channel: 0, cube_in_height: 0, cube_in_width: 0, cube_out_channel: 0, cube_out_height: 0, cube_out_width: 0, input_data: 0, dst_base_addr_high: 0, dst_base_addr_low: 0, dst_line_stride: 0, dst_ram_type: 0, dst_surface_stride: 0, nan_to_zero: 0, flying_mode: 0, pooling_method: 0, split_num: 0, partial_width_in_first: 0, partial_width_in_last: 0, partial_width_in_mid: 0, partial_width_out_first: 0, partial_width_out_last: 0, partial_width_out_mid: 0, dma_en: 0, kernel_height: 0, kernel_stride_height: 0, kernel_stride_width: 0, kernel_width: 0, pad_bottom: 0, pad_left: 0, pad_right: 0, pad_top: 0, pad_value_1x: 0, pad_value_2x: 0, pad_value_3x: 0, pad_value_4x: 0, pad_value_5x: 0, pad_value_6x: 0, pad_value_7x: 0, recip_kernel_height: 0, recip_kernel_width: 0, src_base_addr_high: 0, src_base_addr_low: 0, src_line_stride: 0, src_surface_stride: 0 } do
    cya <= mux(nvdla_pdp_d_cya_0_wren, reg_wr_data, cya)
    cube_in_channel <= mux(nvdla_pdp_d_data_cube_in_channel_0_wren, reg_wr_data[12..0], cube_in_channel)
    cube_in_height <= mux(nvdla_pdp_d_data_cube_in_height_0_wren, reg_wr_data[12..0], cube_in_height)
    cube_in_width <= mux(nvdla_pdp_d_data_cube_in_width_0_wren, reg_wr_data[12..0], cube_in_width)
    cube_out_channel <= mux(nvdla_pdp_d_data_cube_out_channel_0_wren, reg_wr_data[12..0], cube_out_channel)
    cube_out_height <= mux(nvdla_pdp_d_data_cube_out_height_0_wren, reg_wr_data[12..0], cube_out_height)
    cube_out_width <= mux(nvdla_pdp_d_data_cube_out_width_0_wren, reg_wr_data[12..0], cube_out_width)
    input_data <= mux(nvdla_pdp_d_data_format_0_wren, reg_wr_data[1..0], input_data)
    dst_base_addr_high <= mux(nvdla_pdp_d_dst_base_addr_high_0_wren, reg_wr_data, dst_base_addr_high)
    dst_base_addr_low <= mux(nvdla_pdp_d_dst_base_addr_low_0_wren, reg_wr_data, dst_base_addr_low)
    dst_line_stride <= mux(nvdla_pdp_d_dst_line_stride_0_wren, reg_wr_data, dst_line_stride)
    dst_ram_type <= mux(nvdla_pdp_d_dst_ram_cfg_0_wren, reg_wr_data[0], dst_ram_type)
    dst_surface_stride <= mux(nvdla_pdp_d_dst_surface_stride_0_wren, reg_wr_data, dst_surface_stride)
    nan_to_zero <= mux(nvdla_pdp_d_nan_flush_to_zero_0_wren, reg_wr_data[0], nan_to_zero)
    flying_mode <= mux(nvdla_pdp_d_operation_mode_cfg_0_wren, reg_wr_data[4], flying_mode)
    pooling_method <= mux(nvdla_pdp_d_operation_mode_cfg_0_wren, reg_wr_data[1..0], pooling_method)
    split_num <= mux(nvdla_pdp_d_operation_mode_cfg_0_wren, reg_wr_data[15..8], split_num)
    partial_width_in_first <= mux(nvdla_pdp_d_partial_width_in_0_wren, reg_wr_data[9..0], partial_width_in_first)
    partial_width_in_last <= mux(nvdla_pdp_d_partial_width_in_0_wren, reg_wr_data[19..10], partial_width_in_last)
    partial_width_in_mid <= mux(nvdla_pdp_d_partial_width_in_0_wren, reg_wr_data[29..20], partial_width_in_mid)
    partial_width_out_first <= mux(nvdla_pdp_d_partial_width_out_0_wren, reg_wr_data[9..0], partial_width_out_first)
    partial_width_out_last <= mux(nvdla_pdp_d_partial_width_out_0_wren, reg_wr_data[19..10], partial_width_out_last)
    partial_width_out_mid <= mux(nvdla_pdp_d_partial_width_out_0_wren, reg_wr_data[29..20], partial_width_out_mid)
    dma_en <= mux(nvdla_pdp_d_perf_enable_0_wren, reg_wr_data[0], dma_en)
    kernel_height <= mux(nvdla_pdp_d_pooling_kernel_cfg_0_wren, reg_wr_data[11..8], kernel_height)
    kernel_stride_height <= mux(nvdla_pdp_d_pooling_kernel_cfg_0_wren, reg_wr_data[23..20], kernel_stride_height)
    kernel_stride_width <= mux(nvdla_pdp_d_pooling_kernel_cfg_0_wren, reg_wr_data[19..16], kernel_stride_width)
    kernel_width <= mux(nvdla_pdp_d_pooling_kernel_cfg_0_wren, reg_wr_data[3..0], kernel_width)
    pad_bottom <= mux(nvdla_pdp_d_pooling_padding_cfg_0_wren, reg_wr_data[14..12], pad_bottom)
    pad_left <= mux(nvdla_pdp_d_pooling_padding_cfg_0_wren, reg_wr_data[2..0], pad_left)
    pad_right <= mux(nvdla_pdp_d_pooling_padding_cfg_0_wren, reg_wr_data[10..8], pad_right)
    pad_top <= mux(nvdla_pdp_d_pooling_padding_cfg_0_wren, reg_wr_data[6..4], pad_top)
    pad_value_1x <= mux(nvdla_pdp_d_pooling_padding_value_1_cfg_0_wren, reg_wr_data[18..0], pad_value_1x)
    pad_value_2x <= mux(nvdla_pdp_d_pooling_padding_value_2_cfg_0_wren, reg_wr_data[18..0], pad_value_2x)
    pad_value_3x <= mux(nvdla_pdp_d_pooling_padding_value_3_cfg_0_wren, reg_wr_data[18..0], pad_value_3x)
    pad_value_4x <= mux(nvdla_pdp_d_pooling_padding_value_4_cfg_0_wren, reg_wr_data[18..0], pad_value_4x)
    pad_value_5x <= mux(nvdla_pdp_d_pooling_padding_value_5_cfg_0_wren, reg_wr_data[18..0], pad_value_5x)
    pad_value_6x <= mux(nvdla_pdp_d_pooling_padding_value_6_cfg_0_wren, reg_wr_data[18..0], pad_value_6x)
    pad_value_7x <= mux(nvdla_pdp_d_pooling_padding_value_7_cfg_0_wren, reg_wr_data[18..0], pad_value_7x)
    recip_kernel_height <= mux(nvdla_pdp_d_recip_kernel_height_0_wren, reg_wr_data[16..0], recip_kernel_height)
    recip_kernel_width <= mux(nvdla_pdp_d_recip_kernel_width_0_wren, reg_wr_data[16..0], recip_kernel_width)
    src_base_addr_high <= mux(nvdla_pdp_d_src_base_addr_high_0_wren, reg_wr_data, src_base_addr_high)
    src_base_addr_low <= mux(nvdla_pdp_d_src_base_addr_low_0_wren, reg_wr_data, src_base_addr_low)
    src_line_stride <= mux(nvdla_pdp_d_src_line_stride_0_wren, reg_wr_data, src_line_stride)
    src_surface_stride <= mux(nvdla_pdp_d_src_surface_stride_0_wren, reg_wr_data, src_surface_stride)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_pdp_d_cya_0_wren <= ((reg_offset_wr == lit(156, width: 32)) & reg_wr_en)
    nvdla_pdp_d_data_cube_in_channel_0_wren <= ((reg_offset_wr == lit(20, width: 32)) & reg_wr_en)
    nvdla_pdp_d_data_cube_in_height_0_wren <= ((reg_offset_wr == lit(16, width: 32)) & reg_wr_en)
    nvdla_pdp_d_data_cube_in_width_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_pdp_d_data_cube_out_channel_0_wren <= ((reg_offset_wr == lit(32, width: 32)) & reg_wr_en)
    nvdla_pdp_d_data_cube_out_height_0_wren <= ((reg_offset_wr == lit(28, width: 32)) & reg_wr_en)
    nvdla_pdp_d_data_cube_out_width_0_wren <= ((reg_offset_wr == lit(24, width: 32)) & reg_wr_en)
    nvdla_pdp_d_data_format_0_wren <= ((reg_offset_wr == lit(132, width: 32)) & reg_wr_en)
    nvdla_pdp_d_dst_base_addr_high_0_wren <= ((reg_offset_wr == lit(116, width: 32)) & reg_wr_en)
    nvdla_pdp_d_dst_base_addr_low_0_wren <= ((reg_offset_wr == lit(112, width: 32)) & reg_wr_en)
    nvdla_pdp_d_dst_line_stride_0_wren <= ((reg_offset_wr == lit(120, width: 32)) & reg_wr_en)
    nvdla_pdp_d_dst_ram_cfg_0_wren <= ((reg_offset_wr == lit(128, width: 32)) & reg_wr_en)
    nvdla_pdp_d_dst_surface_stride_0_wren <= ((reg_offset_wr == lit(124, width: 32)) & reg_wr_en)
    nvdla_pdp_d_inf_input_num_0_wren <= ((reg_offset_wr == lit(136, width: 32)) & reg_wr_en)
    nvdla_pdp_d_nan_flush_to_zero_0_wren <= ((reg_offset_wr == lit(40, width: 32)) & reg_wr_en)
    nvdla_pdp_d_nan_input_num_0_wren <= ((reg_offset_wr == lit(140, width: 32)) & reg_wr_en)
    nvdla_pdp_d_nan_output_num_0_wren <= ((reg_offset_wr == lit(144, width: 32)) & reg_wr_en)
    nvdla_pdp_d_operation_mode_cfg_0_wren <= ((reg_offset_wr == lit(36, width: 32)) & reg_wr_en)
    nvdla_pdp_d_op_enable_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_pdp_d_partial_width_in_0_wren <= ((reg_offset_wr == lit(44, width: 32)) & reg_wr_en)
    nvdla_pdp_d_partial_width_out_0_wren <= ((reg_offset_wr == lit(48, width: 32)) & reg_wr_en)
    nvdla_pdp_d_perf_enable_0_wren <= ((reg_offset_wr == lit(148, width: 32)) & reg_wr_en)
    nvdla_pdp_d_perf_write_stall_0_wren <= ((reg_offset_wr == lit(152, width: 32)) & reg_wr_en)
    nvdla_pdp_d_pooling_kernel_cfg_0_wren <= ((reg_offset_wr == lit(52, width: 32)) & reg_wr_en)
    nvdla_pdp_d_pooling_padding_cfg_0_wren <= ((reg_offset_wr == lit(64, width: 32)) & reg_wr_en)
    nvdla_pdp_d_pooling_padding_value_1_cfg_0_wren <= ((reg_offset_wr == lit(68, width: 32)) & reg_wr_en)
    nvdla_pdp_d_pooling_padding_value_2_cfg_0_wren <= ((reg_offset_wr == lit(72, width: 32)) & reg_wr_en)
    nvdla_pdp_d_pooling_padding_value_3_cfg_0_wren <= ((reg_offset_wr == lit(76, width: 32)) & reg_wr_en)
    nvdla_pdp_d_pooling_padding_value_4_cfg_0_wren <= ((reg_offset_wr == lit(80, width: 32)) & reg_wr_en)
    nvdla_pdp_d_pooling_padding_value_5_cfg_0_wren <= ((reg_offset_wr == lit(84, width: 32)) & reg_wr_en)
    nvdla_pdp_d_pooling_padding_value_6_cfg_0_wren <= ((reg_offset_wr == lit(88, width: 32)) & reg_wr_en)
    nvdla_pdp_d_pooling_padding_value_7_cfg_0_wren <= ((reg_offset_wr == lit(92, width: 32)) & reg_wr_en)
    nvdla_pdp_d_recip_kernel_height_0_wren <= ((reg_offset_wr == lit(60, width: 32)) & reg_wr_en)
    nvdla_pdp_d_recip_kernel_width_0_wren <= ((reg_offset_wr == lit(56, width: 32)) & reg_wr_en)
    nvdla_pdp_d_src_base_addr_high_0_wren <= ((reg_offset_wr == lit(100, width: 32)) & reg_wr_en)
    nvdla_pdp_d_src_base_addr_low_0_wren <= ((reg_offset_wr == lit(96, width: 32)) & reg_wr_en)
    nvdla_pdp_d_src_line_stride_0_wren <= ((reg_offset_wr == lit(104, width: 32)) & reg_wr_en)
    nvdla_pdp_d_src_surface_stride_0_wren <= ((reg_offset_wr == lit(108, width: 32)) & reg_wr_en)
    nvdla_pdp_d_cya_0_out <= cya
    nvdla_pdp_d_data_cube_in_channel_0_out <= cat(lit(0, width: 19), cube_in_channel)
    nvdla_pdp_d_data_cube_in_height_0_out <= cat(lit(0, width: 19), cube_in_height)
    nvdla_pdp_d_data_cube_in_width_0_out <= cat(lit(0, width: 19), cube_in_width)
    nvdla_pdp_d_data_cube_out_channel_0_out <= cat(lit(0, width: 19), cube_out_channel)
    nvdla_pdp_d_data_cube_out_height_0_out <= cat(lit(0, width: 19), cube_out_height)
    nvdla_pdp_d_data_cube_out_width_0_out <= cat(lit(0, width: 19), cube_out_width)
    nvdla_pdp_d_data_format_0_out <= cat(lit(0, width: 30), input_data)
    nvdla_pdp_d_dst_base_addr_high_0_out <= dst_base_addr_high
    nvdla_pdp_d_dst_base_addr_low_0_out <= dst_base_addr_low
    nvdla_pdp_d_dst_line_stride_0_out <= dst_line_stride
    nvdla_pdp_d_dst_ram_cfg_0_out <= cat(lit(0, width: 31), dst_ram_type)
    nvdla_pdp_d_dst_surface_stride_0_out <= dst_surface_stride
    nvdla_pdp_d_inf_input_num_0_out <= inf_input_num
    nvdla_pdp_d_nan_flush_to_zero_0_out <= cat(lit(0, width: 31), nan_to_zero)
    nvdla_pdp_d_nan_input_num_0_out <= nan_input_num
    nvdla_pdp_d_nan_output_num_0_out <= nan_output_num
    nvdla_pdp_d_operation_mode_cfg_0_out <= cat(
      lit(0, width: 16), split_num, lit(0, width: 3), flying_mode, lit(0, width: 2), pooling_method
    )
    nvdla_pdp_d_op_enable_0_out <= cat(lit(0, width: 31), op_en)
    nvdla_pdp_d_partial_width_in_0_out <= cat(lit(0, width: 2), partial_width_in_mid, partial_width_in_last, partial_width_in_first)
    nvdla_pdp_d_partial_width_out_0_out <= cat(lit(0, width: 2), partial_width_out_mid, partial_width_out_last, partial_width_out_first)
    nvdla_pdp_d_perf_enable_0_out <= cat(lit(0, width: 31), dma_en)
    nvdla_pdp_d_perf_write_stall_0_out <= perf_write_stall
    nvdla_pdp_d_pooling_kernel_cfg_0_out <= cat(
      lit(0, width: 8), kernel_stride_height, kernel_stride_width, lit(0, width: 4), kernel_height,
      lit(0, width: 4), kernel_width
    )
    nvdla_pdp_d_pooling_padding_cfg_0_out <= cat(
      lit(0, width: 17), pad_bottom, lit(0, width: 1), pad_right, lit(0, width: 1), pad_top,
      lit(0, width: 1), pad_left
    )
    nvdla_pdp_d_pooling_padding_value_1_cfg_0_out <= cat(lit(0, width: 13), pad_value_1x)
    nvdla_pdp_d_pooling_padding_value_2_cfg_0_out <= cat(lit(0, width: 13), pad_value_2x)
    nvdla_pdp_d_pooling_padding_value_3_cfg_0_out <= cat(lit(0, width: 13), pad_value_3x)
    nvdla_pdp_d_pooling_padding_value_4_cfg_0_out <= cat(lit(0, width: 13), pad_value_4x)
    nvdla_pdp_d_pooling_padding_value_5_cfg_0_out <= cat(lit(0, width: 13), pad_value_5x)
    nvdla_pdp_d_pooling_padding_value_6_cfg_0_out <= cat(lit(0, width: 13), pad_value_6x)
    nvdla_pdp_d_pooling_padding_value_7_cfg_0_out <= cat(lit(0, width: 13), pad_value_7x)
    nvdla_pdp_d_recip_kernel_height_0_out <= cat(lit(0, width: 15), recip_kernel_height)
    nvdla_pdp_d_recip_kernel_width_0_out <= cat(lit(0, width: 15), recip_kernel_width)
    nvdla_pdp_d_src_base_addr_high_0_out <= src_base_addr_high
    nvdla_pdp_d_src_base_addr_low_0_out <= src_base_addr_low
    nvdla_pdp_d_src_line_stride_0_out <= src_line_stride
    nvdla_pdp_d_src_surface_stride_0_out <= src_surface_stride
    op_en_trigger <= nvdla_pdp_d_op_enable_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      156 => nvdla_pdp_d_cya_0_out,
      20 => nvdla_pdp_d_data_cube_in_channel_0_out,
      16 => nvdla_pdp_d_data_cube_in_height_0_out,
      12 => nvdla_pdp_d_data_cube_in_width_0_out,
      32 => nvdla_pdp_d_data_cube_out_channel_0_out,
      28 => nvdla_pdp_d_data_cube_out_height_0_out,
      24 => nvdla_pdp_d_data_cube_out_width_0_out,
      132 => nvdla_pdp_d_data_format_0_out,
      116 => nvdla_pdp_d_dst_base_addr_high_0_out,
      112 => nvdla_pdp_d_dst_base_addr_low_0_out,
      120 => nvdla_pdp_d_dst_line_stride_0_out,
      128 => nvdla_pdp_d_dst_ram_cfg_0_out,
      124 => nvdla_pdp_d_dst_surface_stride_0_out,
      136 => nvdla_pdp_d_inf_input_num_0_out,
      40 => nvdla_pdp_d_nan_flush_to_zero_0_out,
      140 => nvdla_pdp_d_nan_input_num_0_out,
      144 => nvdla_pdp_d_nan_output_num_0_out,
      36 => nvdla_pdp_d_operation_mode_cfg_0_out,
      8 => nvdla_pdp_d_op_enable_0_out,
      44 => nvdla_pdp_d_partial_width_in_0_out,
      48 => nvdla_pdp_d_partial_width_out_0_out,
      148 => nvdla_pdp_d_perf_enable_0_out,
      152 => nvdla_pdp_d_perf_write_stall_0_out,
      52 => nvdla_pdp_d_pooling_kernel_cfg_0_out,
      64 => nvdla_pdp_d_pooling_padding_cfg_0_out,
      68 => nvdla_pdp_d_pooling_padding_value_1_cfg_0_out,
      72 => nvdla_pdp_d_pooling_padding_value_2_cfg_0_out,
      76 => nvdla_pdp_d_pooling_padding_value_3_cfg_0_out,
      80 => nvdla_pdp_d_pooling_padding_value_4_cfg_0_out,
      84 => nvdla_pdp_d_pooling_padding_value_5_cfg_0_out,
      88 => nvdla_pdp_d_pooling_padding_value_6_cfg_0_out,
      92 => nvdla_pdp_d_pooling_padding_value_7_cfg_0_out,
      60 => nvdla_pdp_d_recip_kernel_height_0_out,
      56 => nvdla_pdp_d_recip_kernel_width_0_out,
      100 => nvdla_pdp_d_src_base_addr_high_0_out,
      96 => nvdla_pdp_d_src_base_addr_low_0_out,
      104 => nvdla_pdp_d_src_line_stride_0_out,
      108 => nvdla_pdp_d_src_surface_stride_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
