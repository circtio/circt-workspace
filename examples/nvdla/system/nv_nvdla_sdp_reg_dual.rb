# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_REG_dual.v:2 (fixed configuration)
class NvNvdlaSdpRegDual < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_REG_dual"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :cvt_offset, width: 32
  output :cvt_scale, width: 16
  output :cvt_shift, width: 6
  output :channel, width: 13
  output :height, width: 13
  output :width, width: 13
  output :out_precision, width: 2
  output :proc_precision, width: 2
  output :bn_alu_shift_value, width: 6
  output :bn_alu_src
  output :bn_alu_operand, width: 16
  output :bn_alu_algo, width: 2
  output :bn_alu_bypass
  output :bn_bypass
  output :bn_mul_bypass
  output :bn_mul_prelu
  output :bn_relu_bypass
  output :bn_mul_shift_value, width: 8
  output :bn_mul_src
  output :bn_mul_operand, width: 16
  output :bs_alu_shift_value, width: 6
  output :bs_alu_src
  output :bs_alu_operand, width: 16
  output :bs_alu_algo, width: 2
  output :bs_alu_bypass
  output :bs_bypass
  output :bs_mul_bypass
  output :bs_mul_prelu
  output :bs_relu_bypass
  output :bs_mul_shift_value, width: 8
  output :bs_mul_src
  output :bs_mul_operand, width: 16
  output :ew_alu_cvt_bypass
  output :ew_alu_src
  output :ew_alu_cvt_offset, width: 32
  output :ew_alu_cvt_scale, width: 16
  output :ew_alu_cvt_truncate, width: 6
  output :ew_alu_operand, width: 32
  output :ew_alu_algo, width: 2
  output :ew_alu_bypass
  output :ew_bypass
  output :ew_lut_bypass
  output :ew_mul_bypass
  output :ew_mul_prelu
  output :ew_mul_cvt_bypass
  output :ew_mul_src
  output :ew_mul_cvt_offset, width: 32
  output :ew_mul_cvt_scale, width: 16
  output :ew_mul_cvt_truncate, width: 6
  output :ew_mul_operand, width: 32
  output :ew_truncate, width: 10
  output :dst_base_addr_high, width: 32
  output :dst_base_addr_low, width: 32
  output :dst_batch_stride, width: 32
  output :dst_ram_type
  output :dst_line_stride, width: 32
  output :dst_surface_stride, width: 32
  output :batch_number, width: 5
  output :flying_mode
  output :nan_to_zero
  output :output_dst
  output :winograd
  output :op_en_trigger
  output :perf_dma_en
  output :perf_lut_en
  output :perf_nan_inf_count_en
  output :perf_sat_en
  input :op_en
  input :lut_hybrid, width: 32
  input :lut_le_hit, width: 32
  input :lut_lo_hit, width: 32
  input :lut_oflow, width: 32
  input :lut_uflow, width: 32
  input :out_saturation, width: 32
  input :wdma_stall, width: 32
  input :status_unequal
  input :status_inf_input_num, width: 32
  input :status_nan_input_num, width: 32
  input :status_nan_output_num, width: 32

  wire :nvdla_sdp_d_cvt_offset_0_out, width: 32
  wire :nvdla_sdp_d_cvt_scale_0_out, width: 32
  wire :nvdla_sdp_d_cvt_shift_0_out, width: 32
  wire :nvdla_sdp_d_data_cube_channel_0_out, width: 32
  wire :nvdla_sdp_d_data_cube_height_0_out, width: 32
  wire :nvdla_sdp_d_data_cube_width_0_out, width: 32
  wire :nvdla_sdp_d_data_format_0_out, width: 32
  wire :nvdla_sdp_d_dp_bn_alu_cfg_0_out, width: 32
  wire :nvdla_sdp_d_dp_bn_alu_src_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_bn_cfg_0_out, width: 32
  wire :nvdla_sdp_d_dp_bn_mul_cfg_0_out, width: 32
  wire :nvdla_sdp_d_dp_bn_mul_src_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_bs_alu_cfg_0_out, width: 32
  wire :nvdla_sdp_d_dp_bs_alu_src_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_bs_cfg_0_out, width: 32
  wire :nvdla_sdp_d_dp_bs_mul_cfg_0_out, width: 32
  wire :nvdla_sdp_d_dp_bs_mul_src_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_alu_cfg_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_alu_cvt_offset_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_alu_cvt_scale_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_alu_cvt_truncate_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_alu_src_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_cfg_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_mul_cfg_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_mul_cvt_offset_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_mul_cvt_scale_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_mul_cvt_truncate_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_mul_src_value_0_out, width: 32
  wire :nvdla_sdp_d_dp_ew_truncate_value_0_out, width: 32
  wire :nvdla_sdp_d_dst_base_addr_high_0_out, width: 32
  wire :nvdla_sdp_d_dst_base_addr_low_0_out, width: 32
  wire :nvdla_sdp_d_dst_batch_stride_0_out, width: 32
  wire :nvdla_sdp_d_dst_dma_cfg_0_out, width: 32
  wire :nvdla_sdp_d_dst_line_stride_0_out, width: 32
  wire :nvdla_sdp_d_dst_surface_stride_0_out, width: 32
  wire :nvdla_sdp_d_feature_mode_cfg_0_out, width: 32
  wire :nvdla_sdp_d_op_enable_0_out, width: 32
  wire :nvdla_sdp_d_perf_enable_0_out, width: 32
  wire :nvdla_sdp_d_perf_lut_hybrid_0_out, width: 32
  wire :nvdla_sdp_d_perf_lut_le_hit_0_out, width: 32
  wire :nvdla_sdp_d_perf_lut_lo_hit_0_out, width: 32
  wire :nvdla_sdp_d_perf_lut_oflow_0_out, width: 32
  wire :nvdla_sdp_d_perf_lut_uflow_0_out, width: 32
  wire :nvdla_sdp_d_perf_out_saturation_0_out, width: 32
  wire :nvdla_sdp_d_perf_wdma_write_stall_0_out, width: 32
  wire :nvdla_sdp_d_status_0_out, width: 32
  wire :nvdla_sdp_d_status_inf_input_num_0_out, width: 32
  wire :nvdla_sdp_d_status_nan_input_num_0_out, width: 32
  wire :nvdla_sdp_d_status_nan_output_num_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_sdp_d_cvt_offset_0_wren
  wire :nvdla_sdp_d_cvt_scale_0_wren
  wire :nvdla_sdp_d_cvt_shift_0_wren
  wire :nvdla_sdp_d_data_cube_channel_0_wren
  wire :nvdla_sdp_d_data_cube_height_0_wren
  wire :nvdla_sdp_d_data_cube_width_0_wren
  wire :nvdla_sdp_d_data_format_0_wren
  wire :nvdla_sdp_d_dp_bn_alu_cfg_0_wren
  wire :nvdla_sdp_d_dp_bn_alu_src_value_0_wren
  wire :nvdla_sdp_d_dp_bn_cfg_0_wren
  wire :nvdla_sdp_d_dp_bn_mul_cfg_0_wren
  wire :nvdla_sdp_d_dp_bn_mul_src_value_0_wren
  wire :nvdla_sdp_d_dp_bs_alu_cfg_0_wren
  wire :nvdla_sdp_d_dp_bs_alu_src_value_0_wren
  wire :nvdla_sdp_d_dp_bs_cfg_0_wren
  wire :nvdla_sdp_d_dp_bs_mul_cfg_0_wren
  wire :nvdla_sdp_d_dp_bs_mul_src_value_0_wren
  wire :nvdla_sdp_d_dp_ew_alu_cfg_0_wren
  wire :nvdla_sdp_d_dp_ew_alu_cvt_offset_value_0_wren
  wire :nvdla_sdp_d_dp_ew_alu_cvt_scale_value_0_wren
  wire :nvdla_sdp_d_dp_ew_alu_cvt_truncate_value_0_wren
  wire :nvdla_sdp_d_dp_ew_alu_src_value_0_wren
  wire :nvdla_sdp_d_dp_ew_cfg_0_wren
  wire :nvdla_sdp_d_dp_ew_mul_cfg_0_wren
  wire :nvdla_sdp_d_dp_ew_mul_cvt_offset_value_0_wren
  wire :nvdla_sdp_d_dp_ew_mul_cvt_scale_value_0_wren
  wire :nvdla_sdp_d_dp_ew_mul_cvt_truncate_value_0_wren
  wire :nvdla_sdp_d_dp_ew_mul_src_value_0_wren
  wire :nvdla_sdp_d_dp_ew_truncate_value_0_wren
  wire :nvdla_sdp_d_dst_base_addr_high_0_wren
  wire :nvdla_sdp_d_dst_base_addr_low_0_wren
  wire :nvdla_sdp_d_dst_batch_stride_0_wren
  wire :nvdla_sdp_d_dst_dma_cfg_0_wren
  wire :nvdla_sdp_d_dst_line_stride_0_wren
  wire :nvdla_sdp_d_dst_surface_stride_0_wren
  wire :nvdla_sdp_d_feature_mode_cfg_0_wren
  wire :nvdla_sdp_d_op_enable_0_wren
  wire :nvdla_sdp_d_perf_enable_0_wren
  wire :nvdla_sdp_d_perf_lut_hybrid_0_wren
  wire :nvdla_sdp_d_perf_lut_le_hit_0_wren
  wire :nvdla_sdp_d_perf_lut_lo_hit_0_wren
  wire :nvdla_sdp_d_perf_lut_oflow_0_wren
  wire :nvdla_sdp_d_perf_lut_uflow_0_wren
  wire :nvdla_sdp_d_perf_out_saturation_0_wren
  wire :nvdla_sdp_d_perf_wdma_write_stall_0_wren
  wire :nvdla_sdp_d_status_0_wren
  wire :nvdla_sdp_d_status_inf_input_num_0_wren
  wire :nvdla_sdp_d_status_nan_input_num_0_wren
  wire :nvdla_sdp_d_status_nan_output_num_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cvt_offset: 0, cvt_scale: 0, cvt_shift: 0, channel: 0, height: 0, width: 0, out_precision: 0, proc_precision: 0, bn_alu_shift_value: 0, bn_alu_src: 0, bn_alu_operand: 0, bn_alu_algo: 0, bn_alu_bypass: 1, bn_bypass: 1, bn_mul_bypass: 1, bn_mul_prelu: 0, bn_relu_bypass: 1, bn_mul_shift_value: 0, bn_mul_src: 0, bn_mul_operand: 0, bs_alu_shift_value: 0, bs_alu_src: 0, bs_alu_operand: 0, bs_alu_algo: 0, bs_alu_bypass: 1, bs_bypass: 1, bs_mul_bypass: 1, bs_mul_prelu: 1, bs_relu_bypass: 1, bs_mul_shift_value: 0, bs_mul_src: 0, bs_mul_operand: 0, ew_alu_cvt_bypass: 1, ew_alu_src: 0, ew_alu_cvt_offset: 0, ew_alu_cvt_scale: 0, ew_alu_cvt_truncate: 0, ew_alu_operand: 0, ew_alu_algo: 0, ew_alu_bypass: 1, ew_bypass: 1, ew_lut_bypass: 1, ew_mul_bypass: 1, ew_mul_prelu: 0, ew_mul_cvt_bypass: 1, ew_mul_src: 0, ew_mul_cvt_offset: 0, ew_mul_cvt_scale: 0, ew_mul_cvt_truncate: 0, ew_mul_operand: 0, ew_truncate: 0, dst_base_addr_high: 0, dst_base_addr_low: 0, dst_batch_stride: 0, dst_ram_type: 0, dst_line_stride: 0, dst_surface_stride: 0, batch_number: 0, flying_mode: 0, nan_to_zero: 0, output_dst: 0, winograd: 0, perf_dma_en: 0, perf_lut_en: 0, perf_nan_inf_count_en: 0, perf_sat_en: 0 } do
    cvt_offset <= mux(nvdla_sdp_d_cvt_offset_0_wren, reg_wr_data, cvt_offset)
    cvt_scale <= mux(nvdla_sdp_d_cvt_scale_0_wren, reg_wr_data[15..0], cvt_scale)
    cvt_shift <= mux(nvdla_sdp_d_cvt_shift_0_wren, reg_wr_data[5..0], cvt_shift)
    channel <= mux(nvdla_sdp_d_data_cube_channel_0_wren, reg_wr_data[12..0], channel)
    height <= mux(nvdla_sdp_d_data_cube_height_0_wren, reg_wr_data[12..0], height)
    width <= mux(nvdla_sdp_d_data_cube_width_0_wren, reg_wr_data[12..0], width)
    out_precision <= mux(nvdla_sdp_d_data_format_0_wren, reg_wr_data[3..2], out_precision)
    proc_precision <= mux(nvdla_sdp_d_data_format_0_wren, reg_wr_data[1..0], proc_precision)
    bn_alu_shift_value <= mux(nvdla_sdp_d_dp_bn_alu_cfg_0_wren, reg_wr_data[13..8], bn_alu_shift_value)
    bn_alu_src <= mux(nvdla_sdp_d_dp_bn_alu_cfg_0_wren, reg_wr_data[0], bn_alu_src)
    bn_alu_operand <= mux(nvdla_sdp_d_dp_bn_alu_src_value_0_wren, reg_wr_data[15..0], bn_alu_operand)
    bn_alu_algo <= mux(nvdla_sdp_d_dp_bn_cfg_0_wren, reg_wr_data[3..2], bn_alu_algo)
    bn_alu_bypass <= mux(nvdla_sdp_d_dp_bn_cfg_0_wren, reg_wr_data[1], bn_alu_bypass)
    bn_bypass <= mux(nvdla_sdp_d_dp_bn_cfg_0_wren, reg_wr_data[0], bn_bypass)
    bn_mul_bypass <= mux(nvdla_sdp_d_dp_bn_cfg_0_wren, reg_wr_data[4], bn_mul_bypass)
    bn_mul_prelu <= mux(nvdla_sdp_d_dp_bn_cfg_0_wren, reg_wr_data[5], bn_mul_prelu)
    bn_relu_bypass <= mux(nvdla_sdp_d_dp_bn_cfg_0_wren, reg_wr_data[6], bn_relu_bypass)
    bn_mul_shift_value <= mux(nvdla_sdp_d_dp_bn_mul_cfg_0_wren, reg_wr_data[15..8], bn_mul_shift_value)
    bn_mul_src <= mux(nvdla_sdp_d_dp_bn_mul_cfg_0_wren, reg_wr_data[0], bn_mul_src)
    bn_mul_operand <= mux(nvdla_sdp_d_dp_bn_mul_src_value_0_wren, reg_wr_data[15..0], bn_mul_operand)
    bs_alu_shift_value <= mux(nvdla_sdp_d_dp_bs_alu_cfg_0_wren, reg_wr_data[13..8], bs_alu_shift_value)
    bs_alu_src <= mux(nvdla_sdp_d_dp_bs_alu_cfg_0_wren, reg_wr_data[0], bs_alu_src)
    bs_alu_operand <= mux(nvdla_sdp_d_dp_bs_alu_src_value_0_wren, reg_wr_data[15..0], bs_alu_operand)
    bs_alu_algo <= mux(nvdla_sdp_d_dp_bs_cfg_0_wren, reg_wr_data[3..2], bs_alu_algo)
    bs_alu_bypass <= mux(nvdla_sdp_d_dp_bs_cfg_0_wren, reg_wr_data[1], bs_alu_bypass)
    bs_bypass <= mux(nvdla_sdp_d_dp_bs_cfg_0_wren, reg_wr_data[0], bs_bypass)
    bs_mul_bypass <= mux(nvdla_sdp_d_dp_bs_cfg_0_wren, reg_wr_data[4], bs_mul_bypass)
    bs_mul_prelu <= mux(nvdla_sdp_d_dp_bs_cfg_0_wren, reg_wr_data[5], bs_mul_prelu)
    bs_relu_bypass <= mux(nvdla_sdp_d_dp_bs_cfg_0_wren, reg_wr_data[6], bs_relu_bypass)
    bs_mul_shift_value <= mux(nvdla_sdp_d_dp_bs_mul_cfg_0_wren, reg_wr_data[15..8], bs_mul_shift_value)
    bs_mul_src <= mux(nvdla_sdp_d_dp_bs_mul_cfg_0_wren, reg_wr_data[0], bs_mul_src)
    bs_mul_operand <= mux(nvdla_sdp_d_dp_bs_mul_src_value_0_wren, reg_wr_data[15..0], bs_mul_operand)
    ew_alu_cvt_bypass <= mux(nvdla_sdp_d_dp_ew_alu_cfg_0_wren, reg_wr_data[1], ew_alu_cvt_bypass)
    ew_alu_src <= mux(nvdla_sdp_d_dp_ew_alu_cfg_0_wren, reg_wr_data[0], ew_alu_src)
    ew_alu_cvt_offset <= mux(nvdla_sdp_d_dp_ew_alu_cvt_offset_value_0_wren, reg_wr_data, ew_alu_cvt_offset)
    ew_alu_cvt_scale <= mux(nvdla_sdp_d_dp_ew_alu_cvt_scale_value_0_wren, reg_wr_data[15..0], ew_alu_cvt_scale)
    ew_alu_cvt_truncate <= mux(nvdla_sdp_d_dp_ew_alu_cvt_truncate_value_0_wren, reg_wr_data[5..0], ew_alu_cvt_truncate)
    ew_alu_operand <= mux(nvdla_sdp_d_dp_ew_alu_src_value_0_wren, reg_wr_data, ew_alu_operand)
    ew_alu_algo <= mux(nvdla_sdp_d_dp_ew_cfg_0_wren, reg_wr_data[3..2], ew_alu_algo)
    ew_alu_bypass <= mux(nvdla_sdp_d_dp_ew_cfg_0_wren, reg_wr_data[1], ew_alu_bypass)
    ew_bypass <= mux(nvdla_sdp_d_dp_ew_cfg_0_wren, reg_wr_data[0], ew_bypass)
    ew_lut_bypass <= mux(nvdla_sdp_d_dp_ew_cfg_0_wren, reg_wr_data[6], ew_lut_bypass)
    ew_mul_bypass <= mux(nvdla_sdp_d_dp_ew_cfg_0_wren, reg_wr_data[4], ew_mul_bypass)
    ew_mul_prelu <= mux(nvdla_sdp_d_dp_ew_cfg_0_wren, reg_wr_data[5], ew_mul_prelu)
    ew_mul_cvt_bypass <= mux(nvdla_sdp_d_dp_ew_mul_cfg_0_wren, reg_wr_data[1], ew_mul_cvt_bypass)
    ew_mul_src <= mux(nvdla_sdp_d_dp_ew_mul_cfg_0_wren, reg_wr_data[0], ew_mul_src)
    ew_mul_cvt_offset <= mux(nvdla_sdp_d_dp_ew_mul_cvt_offset_value_0_wren, reg_wr_data, ew_mul_cvt_offset)
    ew_mul_cvt_scale <= mux(nvdla_sdp_d_dp_ew_mul_cvt_scale_value_0_wren, reg_wr_data[15..0], ew_mul_cvt_scale)
    ew_mul_cvt_truncate <= mux(nvdla_sdp_d_dp_ew_mul_cvt_truncate_value_0_wren, reg_wr_data[5..0], ew_mul_cvt_truncate)
    ew_mul_operand <= mux(nvdla_sdp_d_dp_ew_mul_src_value_0_wren, reg_wr_data, ew_mul_operand)
    ew_truncate <= mux(nvdla_sdp_d_dp_ew_truncate_value_0_wren, reg_wr_data[9..0], ew_truncate)
    dst_base_addr_high <= mux(nvdla_sdp_d_dst_base_addr_high_0_wren, reg_wr_data, dst_base_addr_high)
    dst_base_addr_low <= mux(nvdla_sdp_d_dst_base_addr_low_0_wren, reg_wr_data, dst_base_addr_low)
    dst_batch_stride <= mux(nvdla_sdp_d_dst_batch_stride_0_wren, reg_wr_data, dst_batch_stride)
    dst_ram_type <= mux(nvdla_sdp_d_dst_dma_cfg_0_wren, reg_wr_data[0], dst_ram_type)
    dst_line_stride <= mux(nvdla_sdp_d_dst_line_stride_0_wren, reg_wr_data, dst_line_stride)
    dst_surface_stride <= mux(nvdla_sdp_d_dst_surface_stride_0_wren, reg_wr_data, dst_surface_stride)
    batch_number <= mux(nvdla_sdp_d_feature_mode_cfg_0_wren, reg_wr_data[12..8], batch_number)
    flying_mode <= mux(nvdla_sdp_d_feature_mode_cfg_0_wren, reg_wr_data[0], flying_mode)
    nan_to_zero <= mux(nvdla_sdp_d_feature_mode_cfg_0_wren, reg_wr_data[3], nan_to_zero)
    output_dst <= mux(nvdla_sdp_d_feature_mode_cfg_0_wren, reg_wr_data[1], output_dst)
    winograd <= mux(nvdla_sdp_d_feature_mode_cfg_0_wren, reg_wr_data[2], winograd)
    perf_dma_en <= mux(nvdla_sdp_d_perf_enable_0_wren, reg_wr_data[0], perf_dma_en)
    perf_lut_en <= mux(nvdla_sdp_d_perf_enable_0_wren, reg_wr_data[1], perf_lut_en)
    perf_nan_inf_count_en <= mux(nvdla_sdp_d_perf_enable_0_wren, reg_wr_data[3], perf_nan_inf_count_en)
    perf_sat_en <= mux(nvdla_sdp_d_perf_enable_0_wren, reg_wr_data[2], perf_sat_en)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_sdp_d_cvt_offset_0_wren <= ((reg_offset_wr == lit(192, width: 32)) & reg_wr_en)
    nvdla_sdp_d_cvt_scale_0_wren <= ((reg_offset_wr == lit(196, width: 32)) & reg_wr_en)
    nvdla_sdp_d_cvt_shift_0_wren <= ((reg_offset_wr == lit(200, width: 32)) & reg_wr_en)
    nvdla_sdp_d_data_cube_channel_0_wren <= ((reg_offset_wr == lit(68, width: 32)) & reg_wr_en)
    nvdla_sdp_d_data_cube_height_0_wren <= ((reg_offset_wr == lit(64, width: 32)) & reg_wr_en)
    nvdla_sdp_d_data_cube_width_0_wren <= ((reg_offset_wr == lit(60, width: 32)) & reg_wr_en)
    nvdla_sdp_d_data_format_0_wren <= ((reg_offset_wr == lit(188, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_bn_alu_cfg_0_wren <= ((reg_offset_wr == lit(112, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_bn_alu_src_value_0_wren <= ((reg_offset_wr == lit(116, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_bn_cfg_0_wren <= ((reg_offset_wr == lit(108, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_bn_mul_cfg_0_wren <= ((reg_offset_wr == lit(120, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_bn_mul_src_value_0_wren <= ((reg_offset_wr == lit(124, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_bs_alu_cfg_0_wren <= ((reg_offset_wr == lit(92, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_bs_alu_src_value_0_wren <= ((reg_offset_wr == lit(96, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_bs_cfg_0_wren <= ((reg_offset_wr == lit(88, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_bs_mul_cfg_0_wren <= ((reg_offset_wr == lit(100, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_bs_mul_src_value_0_wren <= ((reg_offset_wr == lit(104, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_alu_cfg_0_wren <= ((reg_offset_wr == lit(132, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_alu_cvt_offset_value_0_wren <= ((reg_offset_wr == lit(140, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_alu_cvt_scale_value_0_wren <= ((reg_offset_wr == lit(144, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_alu_cvt_truncate_value_0_wren <= ((reg_offset_wr == lit(148, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_alu_src_value_0_wren <= ((reg_offset_wr == lit(136, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_cfg_0_wren <= ((reg_offset_wr == lit(128, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_mul_cfg_0_wren <= ((reg_offset_wr == lit(152, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_mul_cvt_offset_value_0_wren <= ((reg_offset_wr == lit(160, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_mul_cvt_scale_value_0_wren <= ((reg_offset_wr == lit(164, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_mul_cvt_truncate_value_0_wren <= ((reg_offset_wr == lit(168, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_mul_src_value_0_wren <= ((reg_offset_wr == lit(156, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dp_ew_truncate_value_0_wren <= ((reg_offset_wr == lit(172, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dst_base_addr_high_0_wren <= ((reg_offset_wr == lit(76, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dst_base_addr_low_0_wren <= ((reg_offset_wr == lit(72, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dst_batch_stride_0_wren <= ((reg_offset_wr == lit(184, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dst_dma_cfg_0_wren <= ((reg_offset_wr == lit(180, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dst_line_stride_0_wren <= ((reg_offset_wr == lit(80, width: 32)) & reg_wr_en)
    nvdla_sdp_d_dst_surface_stride_0_wren <= ((reg_offset_wr == lit(84, width: 32)) & reg_wr_en)
    nvdla_sdp_d_feature_mode_cfg_0_wren <= ((reg_offset_wr == lit(176, width: 32)) & reg_wr_en)
    nvdla_sdp_d_op_enable_0_wren <= ((reg_offset_wr == lit(56, width: 32)) & reg_wr_en)
    nvdla_sdp_d_perf_enable_0_wren <= ((reg_offset_wr == lit(220, width: 32)) & reg_wr_en)
    nvdla_sdp_d_perf_lut_hybrid_0_wren <= ((reg_offset_wr == lit(240, width: 32)) & reg_wr_en)
    nvdla_sdp_d_perf_lut_le_hit_0_wren <= ((reg_offset_wr == lit(244, width: 32)) & reg_wr_en)
    nvdla_sdp_d_perf_lut_lo_hit_0_wren <= ((reg_offset_wr == lit(248, width: 32)) & reg_wr_en)
    nvdla_sdp_d_perf_lut_oflow_0_wren <= ((reg_offset_wr == lit(232, width: 32)) & reg_wr_en)
    nvdla_sdp_d_perf_lut_uflow_0_wren <= ((reg_offset_wr == lit(228, width: 32)) & reg_wr_en)
    nvdla_sdp_d_perf_out_saturation_0_wren <= ((reg_offset_wr == lit(236, width: 32)) & reg_wr_en)
    nvdla_sdp_d_perf_wdma_write_stall_0_wren <= ((reg_offset_wr == lit(224, width: 32)) & reg_wr_en)
    nvdla_sdp_d_status_0_wren <= ((reg_offset_wr == lit(204, width: 32)) & reg_wr_en)
    nvdla_sdp_d_status_inf_input_num_0_wren <= ((reg_offset_wr == lit(212, width: 32)) & reg_wr_en)
    nvdla_sdp_d_status_nan_input_num_0_wren <= ((reg_offset_wr == lit(208, width: 32)) & reg_wr_en)
    nvdla_sdp_d_status_nan_output_num_0_wren <= ((reg_offset_wr == lit(216, width: 32)) & reg_wr_en)
    nvdla_sdp_d_cvt_offset_0_out <= cvt_offset
    nvdla_sdp_d_cvt_scale_0_out <= cat(lit(0, width: 16), cvt_scale)
    nvdla_sdp_d_cvt_shift_0_out <= cat(lit(0, width: 26), cvt_shift)
    nvdla_sdp_d_data_cube_channel_0_out <= cat(lit(0, width: 19), channel)
    nvdla_sdp_d_data_cube_height_0_out <= cat(lit(0, width: 19), height)
    nvdla_sdp_d_data_cube_width_0_out <= cat(lit(0, width: 19), width)
    nvdla_sdp_d_data_format_0_out <= cat(lit(0, width: 28), out_precision, proc_precision)
    nvdla_sdp_d_dp_bn_alu_cfg_0_out <= cat(lit(0, width: 18), bn_alu_shift_value, lit(0, width: 7), bn_alu_src)
    nvdla_sdp_d_dp_bn_alu_src_value_0_out <= cat(lit(0, width: 16), bn_alu_operand)
    nvdla_sdp_d_dp_bn_cfg_0_out <= cat(
      lit(0, width: 25), bn_relu_bypass, bn_mul_prelu, bn_mul_bypass, bn_alu_algo, bn_alu_bypass,
      bn_bypass
    )
    nvdla_sdp_d_dp_bn_mul_cfg_0_out <= cat(lit(0, width: 16), bn_mul_shift_value, lit(0, width: 7), bn_mul_src)
    nvdla_sdp_d_dp_bn_mul_src_value_0_out <= cat(lit(0, width: 16), bn_mul_operand)
    nvdla_sdp_d_dp_bs_alu_cfg_0_out <= cat(lit(0, width: 18), bs_alu_shift_value, lit(0, width: 7), bs_alu_src)
    nvdla_sdp_d_dp_bs_alu_src_value_0_out <= cat(lit(0, width: 16), bs_alu_operand)
    nvdla_sdp_d_dp_bs_cfg_0_out <= cat(
      lit(0, width: 25), bs_relu_bypass, bs_mul_prelu, bs_mul_bypass, bs_alu_algo, bs_alu_bypass,
      bs_bypass
    )
    nvdla_sdp_d_dp_bs_mul_cfg_0_out <= cat(lit(0, width: 16), bs_mul_shift_value, lit(0, width: 7), bs_mul_src)
    nvdla_sdp_d_dp_bs_mul_src_value_0_out <= cat(lit(0, width: 16), bs_mul_operand)
    nvdla_sdp_d_dp_ew_alu_cfg_0_out <= cat(lit(0, width: 30), ew_alu_cvt_bypass, ew_alu_src)
    nvdla_sdp_d_dp_ew_alu_cvt_offset_value_0_out <= ew_alu_cvt_offset
    nvdla_sdp_d_dp_ew_alu_cvt_scale_value_0_out <= cat(lit(0, width: 16), ew_alu_cvt_scale)
    nvdla_sdp_d_dp_ew_alu_cvt_truncate_value_0_out <= cat(lit(0, width: 26), ew_alu_cvt_truncate)
    nvdla_sdp_d_dp_ew_alu_src_value_0_out <= ew_alu_operand
    nvdla_sdp_d_dp_ew_cfg_0_out <= cat(
      lit(0, width: 25), ew_lut_bypass, ew_mul_prelu, ew_mul_bypass, ew_alu_algo, ew_alu_bypass,
      ew_bypass
    )
    nvdla_sdp_d_dp_ew_mul_cfg_0_out <= cat(lit(0, width: 30), ew_mul_cvt_bypass, ew_mul_src)
    nvdla_sdp_d_dp_ew_mul_cvt_offset_value_0_out <= ew_mul_cvt_offset
    nvdla_sdp_d_dp_ew_mul_cvt_scale_value_0_out <= cat(lit(0, width: 16), ew_mul_cvt_scale)
    nvdla_sdp_d_dp_ew_mul_cvt_truncate_value_0_out <= cat(lit(0, width: 26), ew_mul_cvt_truncate)
    nvdla_sdp_d_dp_ew_mul_src_value_0_out <= ew_mul_operand
    nvdla_sdp_d_dp_ew_truncate_value_0_out <= cat(lit(0, width: 22), ew_truncate)
    nvdla_sdp_d_dst_base_addr_high_0_out <= dst_base_addr_high
    nvdla_sdp_d_dst_base_addr_low_0_out <= dst_base_addr_low
    nvdla_sdp_d_dst_batch_stride_0_out <= dst_batch_stride
    nvdla_sdp_d_dst_dma_cfg_0_out <= cat(lit(0, width: 31), dst_ram_type)
    nvdla_sdp_d_dst_line_stride_0_out <= dst_line_stride
    nvdla_sdp_d_dst_surface_stride_0_out <= dst_surface_stride
    nvdla_sdp_d_feature_mode_cfg_0_out <= cat(
      lit(0, width: 19), batch_number, lit(0, width: 4), nan_to_zero, winograd, output_dst,
      flying_mode
    )
    nvdla_sdp_d_op_enable_0_out <= cat(lit(0, width: 31), op_en)
    nvdla_sdp_d_perf_enable_0_out <= cat(lit(0, width: 28), perf_nan_inf_count_en, perf_sat_en, perf_lut_en, perf_dma_en)
    nvdla_sdp_d_perf_lut_hybrid_0_out <= lut_hybrid
    nvdla_sdp_d_perf_lut_le_hit_0_out <= lut_le_hit
    nvdla_sdp_d_perf_lut_lo_hit_0_out <= lut_lo_hit
    nvdla_sdp_d_perf_lut_oflow_0_out <= lut_oflow
    nvdla_sdp_d_perf_lut_uflow_0_out <= lut_uflow
    nvdla_sdp_d_perf_out_saturation_0_out <= out_saturation
    nvdla_sdp_d_perf_wdma_write_stall_0_out <= wdma_stall
    nvdla_sdp_d_status_0_out <= cat(lit(0, width: 31), status_unequal)
    nvdla_sdp_d_status_inf_input_num_0_out <= status_inf_input_num
    nvdla_sdp_d_status_nan_input_num_0_out <= status_nan_input_num
    nvdla_sdp_d_status_nan_output_num_0_out <= status_nan_output_num
    op_en_trigger <= nvdla_sdp_d_op_enable_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      192 => nvdla_sdp_d_cvt_offset_0_out,
      196 => nvdla_sdp_d_cvt_scale_0_out,
      200 => nvdla_sdp_d_cvt_shift_0_out,
      68 => nvdla_sdp_d_data_cube_channel_0_out,
      64 => nvdla_sdp_d_data_cube_height_0_out,
      60 => nvdla_sdp_d_data_cube_width_0_out,
      188 => nvdla_sdp_d_data_format_0_out,
      112 => nvdla_sdp_d_dp_bn_alu_cfg_0_out,
      116 => nvdla_sdp_d_dp_bn_alu_src_value_0_out,
      108 => nvdla_sdp_d_dp_bn_cfg_0_out,
      120 => nvdla_sdp_d_dp_bn_mul_cfg_0_out,
      124 => nvdla_sdp_d_dp_bn_mul_src_value_0_out,
      92 => nvdla_sdp_d_dp_bs_alu_cfg_0_out,
      96 => nvdla_sdp_d_dp_bs_alu_src_value_0_out,
      88 => nvdla_sdp_d_dp_bs_cfg_0_out,
      100 => nvdla_sdp_d_dp_bs_mul_cfg_0_out,
      104 => nvdla_sdp_d_dp_bs_mul_src_value_0_out,
      132 => nvdla_sdp_d_dp_ew_alu_cfg_0_out,
      140 => nvdla_sdp_d_dp_ew_alu_cvt_offset_value_0_out,
      144 => nvdla_sdp_d_dp_ew_alu_cvt_scale_value_0_out,
      148 => nvdla_sdp_d_dp_ew_alu_cvt_truncate_value_0_out,
      136 => nvdla_sdp_d_dp_ew_alu_src_value_0_out,
      128 => nvdla_sdp_d_dp_ew_cfg_0_out,
      152 => nvdla_sdp_d_dp_ew_mul_cfg_0_out,
      160 => nvdla_sdp_d_dp_ew_mul_cvt_offset_value_0_out,
      164 => nvdla_sdp_d_dp_ew_mul_cvt_scale_value_0_out,
      168 => nvdla_sdp_d_dp_ew_mul_cvt_truncate_value_0_out,
      156 => nvdla_sdp_d_dp_ew_mul_src_value_0_out,
      172 => nvdla_sdp_d_dp_ew_truncate_value_0_out,
      76 => nvdla_sdp_d_dst_base_addr_high_0_out,
      72 => nvdla_sdp_d_dst_base_addr_low_0_out,
      184 => nvdla_sdp_d_dst_batch_stride_0_out,
      180 => nvdla_sdp_d_dst_dma_cfg_0_out,
      80 => nvdla_sdp_d_dst_line_stride_0_out,
      84 => nvdla_sdp_d_dst_surface_stride_0_out,
      176 => nvdla_sdp_d_feature_mode_cfg_0_out,
      56 => nvdla_sdp_d_op_enable_0_out,
      220 => nvdla_sdp_d_perf_enable_0_out,
      240 => nvdla_sdp_d_perf_lut_hybrid_0_out,
      244 => nvdla_sdp_d_perf_lut_le_hit_0_out,
      248 => nvdla_sdp_d_perf_lut_lo_hit_0_out,
      232 => nvdla_sdp_d_perf_lut_oflow_0_out,
      228 => nvdla_sdp_d_perf_lut_uflow_0_out,
      236 => nvdla_sdp_d_perf_out_saturation_0_out,
      224 => nvdla_sdp_d_perf_wdma_write_stall_0_out,
      204 => nvdla_sdp_d_status_0_out,
      212 => nvdla_sdp_d_status_inf_input_num_0_out,
      208 => nvdla_sdp_d_status_nan_input_num_0_out,
      216 => nvdla_sdp_d_status_nan_output_num_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
