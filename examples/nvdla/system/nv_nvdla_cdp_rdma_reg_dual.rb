# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_RDMA_REG_dual.v:2 (fixed configuration)
class NvNvdlaCdpRdmaRegDual < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_RDMA_REG_dual"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :cya, width: 32
  output :channel, width: 13
  output :height, width: 13
  output :width, width: 13
  output :input_data, width: 2
  output :op_en_trigger
  output :dma_en
  output :src_base_addr_high, width: 32
  output :src_base_addr_low, width: 32
  output :src_ram_type
  output :src_line_stride, width: 32
  output :src_surface_stride, width: 32
  input :op_en
  input :perf_read_stall, width: 32

  wire :nvdla_cdp_rdma_d_cya_0_out, width: 32
  wire :nvdla_cdp_rdma_d_data_cube_channel_0_out, width: 32
  wire :nvdla_cdp_rdma_d_data_cube_height_0_out, width: 32
  wire :nvdla_cdp_rdma_d_data_cube_width_0_out, width: 32
  wire :nvdla_cdp_rdma_d_data_format_0_out, width: 32
  wire :nvdla_cdp_rdma_d_op_enable_0_out, width: 32
  wire :nvdla_cdp_rdma_d_operation_mode_0_out, width: 32
  wire :nvdla_cdp_rdma_d_perf_enable_0_out, width: 32
  wire :nvdla_cdp_rdma_d_perf_read_stall_0_out, width: 32
  wire :nvdla_cdp_rdma_d_src_base_addr_high_0_out, width: 32
  wire :nvdla_cdp_rdma_d_src_base_addr_low_0_out, width: 32
  wire :nvdla_cdp_rdma_d_src_compression_en_0_out, width: 32
  wire :nvdla_cdp_rdma_d_src_dma_cfg_0_out, width: 32
  wire :nvdla_cdp_rdma_d_src_line_stride_0_out, width: 32
  wire :nvdla_cdp_rdma_d_src_surface_stride_0_out, width: 32
  wire :operation_mode, width: 2
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :src_compression_en
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_cdp_rdma_d_cya_0_wren
  wire :nvdla_cdp_rdma_d_data_cube_channel_0_wren
  wire :nvdla_cdp_rdma_d_data_cube_height_0_wren
  wire :nvdla_cdp_rdma_d_data_cube_width_0_wren
  wire :nvdla_cdp_rdma_d_data_format_0_wren
  wire :nvdla_cdp_rdma_d_operation_mode_0_wren
  wire :nvdla_cdp_rdma_d_op_enable_0_wren
  wire :nvdla_cdp_rdma_d_perf_enable_0_wren
  wire :nvdla_cdp_rdma_d_perf_read_stall_0_wren
  wire :nvdla_cdp_rdma_d_src_base_addr_high_0_wren
  wire :nvdla_cdp_rdma_d_src_base_addr_low_0_wren
  wire :nvdla_cdp_rdma_d_src_compression_en_0_wren
  wire :nvdla_cdp_rdma_d_src_dma_cfg_0_wren
  wire :nvdla_cdp_rdma_d_src_line_stride_0_wren
  wire :nvdla_cdp_rdma_d_src_surface_stride_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cya: 0, channel: 0, height: 0, width: 0, input_data: 0, dma_en: 0, src_base_addr_high: 0, src_base_addr_low: 0, src_ram_type: 0, src_line_stride: 0, src_surface_stride: 0 } do
    cya <= mux(nvdla_cdp_rdma_d_cya_0_wren, reg_wr_data, cya)
    channel <= mux(nvdla_cdp_rdma_d_data_cube_channel_0_wren, reg_wr_data[12..0], channel)
    height <= mux(nvdla_cdp_rdma_d_data_cube_height_0_wren, reg_wr_data[12..0], height)
    width <= mux(nvdla_cdp_rdma_d_data_cube_width_0_wren, reg_wr_data[12..0], width)
    input_data <= mux(nvdla_cdp_rdma_d_data_format_0_wren, reg_wr_data[1..0], input_data)
    dma_en <= mux(nvdla_cdp_rdma_d_perf_enable_0_wren, reg_wr_data[0], dma_en)
    src_base_addr_high <= mux(nvdla_cdp_rdma_d_src_base_addr_high_0_wren, reg_wr_data, src_base_addr_high)
    src_base_addr_low <= mux(nvdla_cdp_rdma_d_src_base_addr_low_0_wren, reg_wr_data, src_base_addr_low)
    src_ram_type <= mux(nvdla_cdp_rdma_d_src_dma_cfg_0_wren, reg_wr_data[0], src_ram_type)
    src_line_stride <= mux(nvdla_cdp_rdma_d_src_line_stride_0_wren, reg_wr_data, src_line_stride)
    src_surface_stride <= mux(nvdla_cdp_rdma_d_src_surface_stride_0_wren, reg_wr_data, src_surface_stride)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_cdp_rdma_d_cya_0_wren <= ((reg_offset_wr == lit(64, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_data_cube_channel_0_wren <= ((reg_offset_wr == lit(20, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_data_cube_height_0_wren <= ((reg_offset_wr == lit(16, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_data_cube_width_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_data_format_0_wren <= ((reg_offset_wr == lit(52, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_operation_mode_0_wren <= ((reg_offset_wr == lit(48, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_op_enable_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_perf_enable_0_wren <= ((reg_offset_wr == lit(56, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_perf_read_stall_0_wren <= ((reg_offset_wr == lit(60, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_src_base_addr_high_0_wren <= ((reg_offset_wr == lit(28, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_src_base_addr_low_0_wren <= ((reg_offset_wr == lit(24, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_src_compression_en_0_wren <= ((reg_offset_wr == lit(44, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_src_dma_cfg_0_wren <= ((reg_offset_wr == lit(40, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_src_line_stride_0_wren <= ((reg_offset_wr == lit(32, width: 32)) & reg_wr_en)
    nvdla_cdp_rdma_d_src_surface_stride_0_wren <= ((reg_offset_wr == lit(36, width: 32)) & reg_wr_en)
    operation_mode <= lit(0, width: 2)
    src_compression_en <= lit(0, width: 1)
    nvdla_cdp_rdma_d_cya_0_out <= cya
    nvdla_cdp_rdma_d_data_cube_channel_0_out <= cat(lit(0, width: 19), channel)
    nvdla_cdp_rdma_d_data_cube_height_0_out <= cat(lit(0, width: 19), height)
    nvdla_cdp_rdma_d_data_cube_width_0_out <= cat(lit(0, width: 19), width)
    nvdla_cdp_rdma_d_data_format_0_out <= cat(lit(0, width: 30), input_data)
    nvdla_cdp_rdma_d_operation_mode_0_out <= cat(lit(0, width: 30), operation_mode)
    nvdla_cdp_rdma_d_op_enable_0_out <= cat(lit(0, width: 31), op_en)
    nvdla_cdp_rdma_d_perf_enable_0_out <= cat(lit(0, width: 31), dma_en)
    nvdla_cdp_rdma_d_perf_read_stall_0_out <= perf_read_stall
    nvdla_cdp_rdma_d_src_base_addr_high_0_out <= src_base_addr_high
    nvdla_cdp_rdma_d_src_base_addr_low_0_out <= src_base_addr_low
    nvdla_cdp_rdma_d_src_compression_en_0_out <= cat(lit(0, width: 31), src_compression_en)
    nvdla_cdp_rdma_d_src_dma_cfg_0_out <= cat(lit(0, width: 31), src_ram_type)
    nvdla_cdp_rdma_d_src_line_stride_0_out <= src_line_stride
    nvdla_cdp_rdma_d_src_surface_stride_0_out <= src_surface_stride
    op_en_trigger <= nvdla_cdp_rdma_d_op_enable_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      64 => nvdla_cdp_rdma_d_cya_0_out,
      20 => nvdla_cdp_rdma_d_data_cube_channel_0_out,
      16 => nvdla_cdp_rdma_d_data_cube_height_0_out,
      12 => nvdla_cdp_rdma_d_data_cube_width_0_out,
      52 => nvdla_cdp_rdma_d_data_format_0_out,
      48 => nvdla_cdp_rdma_d_operation_mode_0_out,
      8 => nvdla_cdp_rdma_d_op_enable_0_out,
      56 => nvdla_cdp_rdma_d_perf_enable_0_out,
      60 => nvdla_cdp_rdma_d_perf_read_stall_0_out,
      28 => nvdla_cdp_rdma_d_src_base_addr_high_0_out,
      24 => nvdla_cdp_rdma_d_src_base_addr_low_0_out,
      44 => nvdla_cdp_rdma_d_src_compression_en_0_out,
      40 => nvdla_cdp_rdma_d_src_dma_cfg_0_out,
      32 => nvdla_cdp_rdma_d_src_line_stride_0_out,
      36 => nvdla_cdp_rdma_d_src_surface_stride_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
