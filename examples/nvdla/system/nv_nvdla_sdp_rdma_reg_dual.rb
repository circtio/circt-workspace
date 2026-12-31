# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_RDMA_REG_dual.v:4 (fixed configuration)
class NvNvdlaSdpRdmaRegDual < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_RDMA_REG_dual"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :bn_base_addr_high, width: 32
  output :bn_base_addr_low, width: 32
  output :bn_batch_stride, width: 32
  output :bn_line_stride, width: 32
  output :bn_surface_stride, width: 32
  output :brdma_data_mode
  output :brdma_data_size
  output :brdma_data_use, width: 2
  output :brdma_disable
  output :brdma_ram_type
  output :bs_base_addr_high, width: 32
  output :bs_base_addr_low, width: 32
  output :bs_batch_stride, width: 32
  output :bs_line_stride, width: 32
  output :bs_surface_stride, width: 32
  output :channel, width: 13
  output :height, width: 13
  output :width, width: 13
  output :erdma_data_mode
  output :erdma_data_size
  output :erdma_data_use, width: 2
  output :erdma_disable
  output :erdma_ram_type
  output :ew_base_addr_high, width: 32
  output :ew_base_addr_low, width: 32
  output :ew_batch_stride, width: 32
  output :ew_line_stride, width: 32
  output :ew_surface_stride, width: 32
  output :batch_number, width: 5
  output :flying_mode
  output :in_precision, width: 2
  output :out_precision, width: 2
  output :proc_precision, width: 2
  output :winograd
  output :nrdma_data_mode
  output :nrdma_data_size
  output :nrdma_data_use, width: 2
  output :nrdma_disable
  output :nrdma_ram_type
  output :op_en_trigger
  output :perf_dma_en
  output :perf_nan_inf_count_en
  output :src_base_addr_high, width: 32
  output :src_base_addr_low, width: 32
  output :src_ram_type
  output :src_line_stride, width: 32
  output :src_surface_stride, width: 32
  input :op_en
  input :brdma_stall, width: 32
  input :erdma_stall, width: 32
  input :mrdma_stall, width: 32
  input :nrdma_stall, width: 32
  input :status_inf_input_num, width: 32
  input :status_nan_input_num, width: 32

  wire :nvdla_sdp_rdma_d_bn_base_addr_high_0_out, width: 32
  wire :nvdla_sdp_rdma_d_bn_base_addr_low_0_out, width: 32
  wire :nvdla_sdp_rdma_d_bn_batch_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_bn_line_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_bn_surface_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_brdma_cfg_0_out, width: 32
  wire :nvdla_sdp_rdma_d_bs_base_addr_high_0_out, width: 32
  wire :nvdla_sdp_rdma_d_bs_base_addr_low_0_out, width: 32
  wire :nvdla_sdp_rdma_d_bs_batch_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_bs_line_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_bs_surface_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_data_cube_channel_0_out, width: 32
  wire :nvdla_sdp_rdma_d_data_cube_height_0_out, width: 32
  wire :nvdla_sdp_rdma_d_data_cube_width_0_out, width: 32
  wire :nvdla_sdp_rdma_d_erdma_cfg_0_out, width: 32
  wire :nvdla_sdp_rdma_d_ew_base_addr_high_0_out, width: 32
  wire :nvdla_sdp_rdma_d_ew_base_addr_low_0_out, width: 32
  wire :nvdla_sdp_rdma_d_ew_batch_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_ew_line_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_ew_surface_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_feature_mode_cfg_0_out, width: 32
  wire :nvdla_sdp_rdma_d_nrdma_cfg_0_out, width: 32
  wire :nvdla_sdp_rdma_d_op_enable_0_out, width: 32
  wire :nvdla_sdp_rdma_d_perf_brdma_read_stall_0_out, width: 32
  wire :nvdla_sdp_rdma_d_perf_enable_0_out, width: 32
  wire :nvdla_sdp_rdma_d_perf_erdma_read_stall_0_out, width: 32
  wire :nvdla_sdp_rdma_d_perf_mrdma_read_stall_0_out, width: 32
  wire :nvdla_sdp_rdma_d_perf_nrdma_read_stall_0_out, width: 32
  wire :nvdla_sdp_rdma_d_src_base_addr_high_0_out, width: 32
  wire :nvdla_sdp_rdma_d_src_base_addr_low_0_out, width: 32
  wire :nvdla_sdp_rdma_d_src_dma_cfg_0_out, width: 32
  wire :nvdla_sdp_rdma_d_src_line_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_src_surface_stride_0_out, width: 32
  wire :nvdla_sdp_rdma_d_status_inf_input_num_0_out, width: 32
  wire :nvdla_sdp_rdma_d_status_nan_input_num_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_sdp_rdma_d_bn_base_addr_high_0_wren
  wire :nvdla_sdp_rdma_d_bn_base_addr_low_0_wren
  wire :nvdla_sdp_rdma_d_bn_batch_stride_0_wren
  wire :nvdla_sdp_rdma_d_bn_line_stride_0_wren
  wire :nvdla_sdp_rdma_d_bn_surface_stride_0_wren
  wire :nvdla_sdp_rdma_d_brdma_cfg_0_wren
  wire :nvdla_sdp_rdma_d_bs_base_addr_high_0_wren
  wire :nvdla_sdp_rdma_d_bs_base_addr_low_0_wren
  wire :nvdla_sdp_rdma_d_bs_batch_stride_0_wren
  wire :nvdla_sdp_rdma_d_bs_line_stride_0_wren
  wire :nvdla_sdp_rdma_d_bs_surface_stride_0_wren
  wire :nvdla_sdp_rdma_d_data_cube_channel_0_wren
  wire :nvdla_sdp_rdma_d_data_cube_height_0_wren
  wire :nvdla_sdp_rdma_d_data_cube_width_0_wren
  wire :nvdla_sdp_rdma_d_erdma_cfg_0_wren
  wire :nvdla_sdp_rdma_d_ew_base_addr_high_0_wren
  wire :nvdla_sdp_rdma_d_ew_base_addr_low_0_wren
  wire :nvdla_sdp_rdma_d_ew_batch_stride_0_wren
  wire :nvdla_sdp_rdma_d_ew_line_stride_0_wren
  wire :nvdla_sdp_rdma_d_ew_surface_stride_0_wren
  wire :nvdla_sdp_rdma_d_feature_mode_cfg_0_wren
  wire :nvdla_sdp_rdma_d_nrdma_cfg_0_wren
  wire :nvdla_sdp_rdma_d_op_enable_0_wren
  wire :nvdla_sdp_rdma_d_perf_brdma_read_stall_0_wren
  wire :nvdla_sdp_rdma_d_perf_enable_0_wren
  wire :nvdla_sdp_rdma_d_perf_erdma_read_stall_0_wren
  wire :nvdla_sdp_rdma_d_perf_mrdma_read_stall_0_wren
  wire :nvdla_sdp_rdma_d_perf_nrdma_read_stall_0_wren
  wire :nvdla_sdp_rdma_d_src_base_addr_high_0_wren
  wire :nvdla_sdp_rdma_d_src_base_addr_low_0_wren
  wire :nvdla_sdp_rdma_d_src_dma_cfg_0_wren
  wire :nvdla_sdp_rdma_d_src_line_stride_0_wren
  wire :nvdla_sdp_rdma_d_src_surface_stride_0_wren
  wire :nvdla_sdp_rdma_d_status_inf_input_num_0_wren
  wire :nvdla_sdp_rdma_d_status_nan_input_num_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bn_base_addr_high: 0, bn_base_addr_low: 0, bn_batch_stride: 0, bn_line_stride: 0, bn_surface_stride: 0, brdma_data_mode: 0, brdma_data_size: 0, brdma_data_use: 0, brdma_disable: 1, brdma_ram_type: 0, bs_base_addr_high: 0, bs_base_addr_low: 0, bs_batch_stride: 0, bs_line_stride: 0, bs_surface_stride: 0, channel: 0, height: 0, width: 0, erdma_data_mode: 0, erdma_data_size: 0, erdma_data_use: 0, erdma_disable: 1, erdma_ram_type: 0, ew_base_addr_high: 0, ew_base_addr_low: 0, ew_batch_stride: 0, ew_line_stride: 0, ew_surface_stride: 0, batch_number: 0, flying_mode: 0, in_precision: 1, out_precision: 0, proc_precision: 1, winograd: 0, nrdma_data_mode: 0, nrdma_data_size: 0, nrdma_data_use: 0, nrdma_disable: 1, nrdma_ram_type: 0, perf_dma_en: 0, perf_nan_inf_count_en: 0, src_base_addr_high: 0, src_base_addr_low: 0, src_ram_type: 0, src_line_stride: 0, src_surface_stride: 0 } do
    bn_base_addr_high <= mux(nvdla_sdp_rdma_d_bn_base_addr_high_0_wren, reg_wr_data, bn_base_addr_high)
    bn_base_addr_low <= mux(nvdla_sdp_rdma_d_bn_base_addr_low_0_wren, reg_wr_data, bn_base_addr_low)
    bn_batch_stride <= mux(nvdla_sdp_rdma_d_bn_batch_stride_0_wren, reg_wr_data, bn_batch_stride)
    bn_line_stride <= mux(nvdla_sdp_rdma_d_bn_line_stride_0_wren, reg_wr_data, bn_line_stride)
    bn_surface_stride <= mux(nvdla_sdp_rdma_d_bn_surface_stride_0_wren, reg_wr_data, bn_surface_stride)
    brdma_data_mode <= mux(nvdla_sdp_rdma_d_brdma_cfg_0_wren, reg_wr_data[4], brdma_data_mode)
    brdma_data_size <= mux(nvdla_sdp_rdma_d_brdma_cfg_0_wren, reg_wr_data[3], brdma_data_size)
    brdma_data_use <= mux(nvdla_sdp_rdma_d_brdma_cfg_0_wren, reg_wr_data[2..1], brdma_data_use)
    brdma_disable <= mux(nvdla_sdp_rdma_d_brdma_cfg_0_wren, reg_wr_data[0], brdma_disable)
    brdma_ram_type <= mux(nvdla_sdp_rdma_d_brdma_cfg_0_wren, reg_wr_data[5], brdma_ram_type)
    bs_base_addr_high <= mux(nvdla_sdp_rdma_d_bs_base_addr_high_0_wren, reg_wr_data, bs_base_addr_high)
    bs_base_addr_low <= mux(nvdla_sdp_rdma_d_bs_base_addr_low_0_wren, reg_wr_data, bs_base_addr_low)
    bs_batch_stride <= mux(nvdla_sdp_rdma_d_bs_batch_stride_0_wren, reg_wr_data, bs_batch_stride)
    bs_line_stride <= mux(nvdla_sdp_rdma_d_bs_line_stride_0_wren, reg_wr_data, bs_line_stride)
    bs_surface_stride <= mux(nvdla_sdp_rdma_d_bs_surface_stride_0_wren, reg_wr_data, bs_surface_stride)
    channel <= mux(nvdla_sdp_rdma_d_data_cube_channel_0_wren, reg_wr_data[12..0], channel)
    height <= mux(nvdla_sdp_rdma_d_data_cube_height_0_wren, reg_wr_data[12..0], height)
    width <= mux(nvdla_sdp_rdma_d_data_cube_width_0_wren, reg_wr_data[12..0], width)
    erdma_data_mode <= mux(nvdla_sdp_rdma_d_erdma_cfg_0_wren, reg_wr_data[4], erdma_data_mode)
    erdma_data_size <= mux(nvdla_sdp_rdma_d_erdma_cfg_0_wren, reg_wr_data[3], erdma_data_size)
    erdma_data_use <= mux(nvdla_sdp_rdma_d_erdma_cfg_0_wren, reg_wr_data[2..1], erdma_data_use)
    erdma_disable <= mux(nvdla_sdp_rdma_d_erdma_cfg_0_wren, reg_wr_data[0], erdma_disable)
    erdma_ram_type <= mux(nvdla_sdp_rdma_d_erdma_cfg_0_wren, reg_wr_data[5], erdma_ram_type)
    ew_base_addr_high <= mux(nvdla_sdp_rdma_d_ew_base_addr_high_0_wren, reg_wr_data, ew_base_addr_high)
    ew_base_addr_low <= mux(nvdla_sdp_rdma_d_ew_base_addr_low_0_wren, reg_wr_data, ew_base_addr_low)
    ew_batch_stride <= mux(nvdla_sdp_rdma_d_ew_batch_stride_0_wren, reg_wr_data, ew_batch_stride)
    ew_line_stride <= mux(nvdla_sdp_rdma_d_ew_line_stride_0_wren, reg_wr_data, ew_line_stride)
    ew_surface_stride <= mux(nvdla_sdp_rdma_d_ew_surface_stride_0_wren, reg_wr_data, ew_surface_stride)
    batch_number <= mux(nvdla_sdp_rdma_d_feature_mode_cfg_0_wren, reg_wr_data[12..8], batch_number)
    flying_mode <= mux(nvdla_sdp_rdma_d_feature_mode_cfg_0_wren, reg_wr_data[0], flying_mode)
    in_precision <= mux(nvdla_sdp_rdma_d_feature_mode_cfg_0_wren, reg_wr_data[3..2], in_precision)
    out_precision <= mux(nvdla_sdp_rdma_d_feature_mode_cfg_0_wren, reg_wr_data[7..6], out_precision)
    proc_precision <= mux(nvdla_sdp_rdma_d_feature_mode_cfg_0_wren, reg_wr_data[5..4], proc_precision)
    winograd <= mux(nvdla_sdp_rdma_d_feature_mode_cfg_0_wren, reg_wr_data[1], winograd)
    nrdma_data_mode <= mux(nvdla_sdp_rdma_d_nrdma_cfg_0_wren, reg_wr_data[4], nrdma_data_mode)
    nrdma_data_size <= mux(nvdla_sdp_rdma_d_nrdma_cfg_0_wren, reg_wr_data[3], nrdma_data_size)
    nrdma_data_use <= mux(nvdla_sdp_rdma_d_nrdma_cfg_0_wren, reg_wr_data[2..1], nrdma_data_use)
    nrdma_disable <= mux(nvdla_sdp_rdma_d_nrdma_cfg_0_wren, reg_wr_data[0], nrdma_disable)
    nrdma_ram_type <= mux(nvdla_sdp_rdma_d_nrdma_cfg_0_wren, reg_wr_data[5], nrdma_ram_type)
    perf_dma_en <= mux(nvdla_sdp_rdma_d_perf_enable_0_wren, reg_wr_data[0], perf_dma_en)
    perf_nan_inf_count_en <= mux(nvdla_sdp_rdma_d_perf_enable_0_wren, reg_wr_data[1], perf_nan_inf_count_en)
    src_base_addr_high <= mux(nvdla_sdp_rdma_d_src_base_addr_high_0_wren, reg_wr_data, src_base_addr_high)
    src_base_addr_low <= mux(nvdla_sdp_rdma_d_src_base_addr_low_0_wren, reg_wr_data, src_base_addr_low)
    src_ram_type <= mux(nvdla_sdp_rdma_d_src_dma_cfg_0_wren, reg_wr_data[0], src_ram_type)
    src_line_stride <= mux(nvdla_sdp_rdma_d_src_line_stride_0_wren, reg_wr_data, src_line_stride)
    src_surface_stride <= mux(nvdla_sdp_rdma_d_src_surface_stride_0_wren, reg_wr_data, src_surface_stride)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_sdp_rdma_d_bn_base_addr_high_0_wren <= ((reg_offset_wr == lit(72, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_bn_base_addr_low_0_wren <= ((reg_offset_wr == lit(68, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_bn_batch_stride_0_wren <= ((reg_offset_wr == lit(84, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_bn_line_stride_0_wren <= ((reg_offset_wr == lit(76, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_bn_surface_stride_0_wren <= ((reg_offset_wr == lit(80, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_brdma_cfg_0_wren <= ((reg_offset_wr == lit(40, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_bs_base_addr_high_0_wren <= ((reg_offset_wr == lit(48, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_bs_base_addr_low_0_wren <= ((reg_offset_wr == lit(44, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_bs_batch_stride_0_wren <= ((reg_offset_wr == lit(60, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_bs_line_stride_0_wren <= ((reg_offset_wr == lit(52, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_bs_surface_stride_0_wren <= ((reg_offset_wr == lit(56, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_data_cube_channel_0_wren <= ((reg_offset_wr == lit(20, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_data_cube_height_0_wren <= ((reg_offset_wr == lit(16, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_data_cube_width_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_erdma_cfg_0_wren <= ((reg_offset_wr == lit(88, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_ew_base_addr_high_0_wren <= ((reg_offset_wr == lit(96, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_ew_base_addr_low_0_wren <= ((reg_offset_wr == lit(92, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_ew_batch_stride_0_wren <= ((reg_offset_wr == lit(108, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_ew_line_stride_0_wren <= ((reg_offset_wr == lit(100, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_ew_surface_stride_0_wren <= ((reg_offset_wr == lit(104, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_feature_mode_cfg_0_wren <= ((reg_offset_wr == lit(112, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_nrdma_cfg_0_wren <= ((reg_offset_wr == lit(64, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_op_enable_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_perf_brdma_read_stall_0_wren <= ((reg_offset_wr == lit(136, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_perf_enable_0_wren <= ((reg_offset_wr == lit(128, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_perf_erdma_read_stall_0_wren <= ((reg_offset_wr == lit(144, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_perf_mrdma_read_stall_0_wren <= ((reg_offset_wr == lit(132, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_perf_nrdma_read_stall_0_wren <= ((reg_offset_wr == lit(140, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_src_base_addr_high_0_wren <= ((reg_offset_wr == lit(28, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_src_base_addr_low_0_wren <= ((reg_offset_wr == lit(24, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_src_dma_cfg_0_wren <= ((reg_offset_wr == lit(116, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_src_line_stride_0_wren <= ((reg_offset_wr == lit(32, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_src_surface_stride_0_wren <= ((reg_offset_wr == lit(36, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_status_inf_input_num_0_wren <= ((reg_offset_wr == lit(124, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_status_nan_input_num_0_wren <= ((reg_offset_wr == lit(120, width: 32)) & reg_wr_en)
    nvdla_sdp_rdma_d_bn_base_addr_high_0_out <= bn_base_addr_high
    nvdla_sdp_rdma_d_bn_base_addr_low_0_out <= bn_base_addr_low
    nvdla_sdp_rdma_d_bn_batch_stride_0_out <= bn_batch_stride
    nvdla_sdp_rdma_d_bn_line_stride_0_out <= bn_line_stride
    nvdla_sdp_rdma_d_bn_surface_stride_0_out <= bn_surface_stride
    nvdla_sdp_rdma_d_brdma_cfg_0_out <= cat(
      lit(0, width: 26), brdma_ram_type, brdma_data_mode, brdma_data_size, brdma_data_use,
      brdma_disable
    )
    nvdla_sdp_rdma_d_bs_base_addr_high_0_out <= bs_base_addr_high
    nvdla_sdp_rdma_d_bs_base_addr_low_0_out <= bs_base_addr_low
    nvdla_sdp_rdma_d_bs_batch_stride_0_out <= bs_batch_stride
    nvdla_sdp_rdma_d_bs_line_stride_0_out <= bs_line_stride
    nvdla_sdp_rdma_d_bs_surface_stride_0_out <= bs_surface_stride
    nvdla_sdp_rdma_d_data_cube_channel_0_out <= cat(lit(0, width: 19), channel)
    nvdla_sdp_rdma_d_data_cube_height_0_out <= cat(lit(0, width: 19), height)
    nvdla_sdp_rdma_d_data_cube_width_0_out <= cat(lit(0, width: 19), width)
    nvdla_sdp_rdma_d_erdma_cfg_0_out <= cat(
      lit(0, width: 26), erdma_ram_type, erdma_data_mode, erdma_data_size, erdma_data_use,
      erdma_disable
    )
    nvdla_sdp_rdma_d_ew_base_addr_high_0_out <= ew_base_addr_high
    nvdla_sdp_rdma_d_ew_base_addr_low_0_out <= ew_base_addr_low
    nvdla_sdp_rdma_d_ew_batch_stride_0_out <= ew_batch_stride
    nvdla_sdp_rdma_d_ew_line_stride_0_out <= ew_line_stride
    nvdla_sdp_rdma_d_ew_surface_stride_0_out <= ew_surface_stride
    nvdla_sdp_rdma_d_feature_mode_cfg_0_out <= cat(
      lit(0, width: 19), batch_number, out_precision, proc_precision, in_precision, winograd,
      flying_mode
    )
    nvdla_sdp_rdma_d_nrdma_cfg_0_out <= cat(
      lit(0, width: 26), nrdma_ram_type, nrdma_data_mode, nrdma_data_size, nrdma_data_use,
      nrdma_disable
    )
    nvdla_sdp_rdma_d_op_enable_0_out <= cat(lit(0, width: 31), op_en)
    nvdla_sdp_rdma_d_perf_brdma_read_stall_0_out <= brdma_stall
    nvdla_sdp_rdma_d_perf_enable_0_out <= cat(lit(0, width: 30), perf_nan_inf_count_en, perf_dma_en)
    nvdla_sdp_rdma_d_perf_erdma_read_stall_0_out <= erdma_stall
    nvdla_sdp_rdma_d_perf_mrdma_read_stall_0_out <= mrdma_stall
    nvdla_sdp_rdma_d_perf_nrdma_read_stall_0_out <= nrdma_stall
    nvdla_sdp_rdma_d_src_base_addr_high_0_out <= src_base_addr_high
    nvdla_sdp_rdma_d_src_base_addr_low_0_out <= src_base_addr_low
    nvdla_sdp_rdma_d_src_dma_cfg_0_out <= cat(lit(0, width: 31), src_ram_type)
    nvdla_sdp_rdma_d_src_line_stride_0_out <= src_line_stride
    nvdla_sdp_rdma_d_src_surface_stride_0_out <= src_surface_stride
    nvdla_sdp_rdma_d_status_inf_input_num_0_out <= status_inf_input_num
    nvdla_sdp_rdma_d_status_nan_input_num_0_out <= status_nan_input_num
    op_en_trigger <= nvdla_sdp_rdma_d_op_enable_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      72 => nvdla_sdp_rdma_d_bn_base_addr_high_0_out,
      68 => nvdla_sdp_rdma_d_bn_base_addr_low_0_out,
      84 => nvdla_sdp_rdma_d_bn_batch_stride_0_out,
      76 => nvdla_sdp_rdma_d_bn_line_stride_0_out,
      80 => nvdla_sdp_rdma_d_bn_surface_stride_0_out,
      40 => nvdla_sdp_rdma_d_brdma_cfg_0_out,
      48 => nvdla_sdp_rdma_d_bs_base_addr_high_0_out,
      44 => nvdla_sdp_rdma_d_bs_base_addr_low_0_out,
      60 => nvdla_sdp_rdma_d_bs_batch_stride_0_out,
      52 => nvdla_sdp_rdma_d_bs_line_stride_0_out,
      56 => nvdla_sdp_rdma_d_bs_surface_stride_0_out,
      20 => nvdla_sdp_rdma_d_data_cube_channel_0_out,
      16 => nvdla_sdp_rdma_d_data_cube_height_0_out,
      12 => nvdla_sdp_rdma_d_data_cube_width_0_out,
      88 => nvdla_sdp_rdma_d_erdma_cfg_0_out,
      96 => nvdla_sdp_rdma_d_ew_base_addr_high_0_out,
      92 => nvdla_sdp_rdma_d_ew_base_addr_low_0_out,
      108 => nvdla_sdp_rdma_d_ew_batch_stride_0_out,
      100 => nvdla_sdp_rdma_d_ew_line_stride_0_out,
      104 => nvdla_sdp_rdma_d_ew_surface_stride_0_out,
      112 => nvdla_sdp_rdma_d_feature_mode_cfg_0_out,
      64 => nvdla_sdp_rdma_d_nrdma_cfg_0_out,
      8 => nvdla_sdp_rdma_d_op_enable_0_out,
      136 => nvdla_sdp_rdma_d_perf_brdma_read_stall_0_out,
      128 => nvdla_sdp_rdma_d_perf_enable_0_out,
      144 => nvdla_sdp_rdma_d_perf_erdma_read_stall_0_out,
      132 => nvdla_sdp_rdma_d_perf_mrdma_read_stall_0_out,
      140 => nvdla_sdp_rdma_d_perf_nrdma_read_stall_0_out,
      28 => nvdla_sdp_rdma_d_src_base_addr_high_0_out,
      24 => nvdla_sdp_rdma_d_src_base_addr_low_0_out,
      116 => nvdla_sdp_rdma_d_src_dma_cfg_0_out,
      32 => nvdla_sdp_rdma_d_src_line_stride_0_out,
      36 => nvdla_sdp_rdma_d_src_surface_stride_0_out,
      124 => nvdla_sdp_rdma_d_status_inf_input_num_0_out,
      120 => nvdla_sdp_rdma_d_status_nan_input_num_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
