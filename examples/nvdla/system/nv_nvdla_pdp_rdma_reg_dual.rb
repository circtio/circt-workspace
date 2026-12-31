# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_RDMA_REG_dual.v:2 (fixed configuration)
class NvNvdlaPdpRdmaRegDual < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_RDMA_REG_dual"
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
  output :input_data, width: 2
  output :flying_mode
  output :split_num, width: 8
  output :op_en_trigger
  output :partial_width_in_first, width: 10
  output :partial_width_in_last, width: 10
  output :partial_width_in_mid, width: 10
  output :dma_en
  output :kernel_stride_width, width: 4
  output :kernel_width, width: 4
  output :pad_width, width: 4
  output :src_base_addr_high, width: 32
  output :src_base_addr_low, width: 32
  output :src_line_stride, width: 32
  output :src_ram_type
  output :src_surface_stride, width: 32
  input :op_en
  input :perf_read_stall, width: 32

  wire :nvdla_pdp_rdma_d_cya_0_out, width: 32
  wire :nvdla_pdp_rdma_d_data_cube_in_channel_0_out, width: 32
  wire :nvdla_pdp_rdma_d_data_cube_in_height_0_out, width: 32
  wire :nvdla_pdp_rdma_d_data_cube_in_width_0_out, width: 32
  wire :nvdla_pdp_rdma_d_data_format_0_out, width: 32
  wire :nvdla_pdp_rdma_d_flying_mode_0_out, width: 32
  wire :nvdla_pdp_rdma_d_op_enable_0_out, width: 32
  wire :nvdla_pdp_rdma_d_operation_mode_cfg_0_out, width: 32
  wire :nvdla_pdp_rdma_d_partial_width_in_0_out, width: 32
  wire :nvdla_pdp_rdma_d_perf_enable_0_out, width: 32
  wire :nvdla_pdp_rdma_d_perf_read_stall_0_out, width: 32
  wire :nvdla_pdp_rdma_d_pooling_kernel_cfg_0_out, width: 32
  wire :nvdla_pdp_rdma_d_pooling_padding_cfg_0_out, width: 32
  wire :nvdla_pdp_rdma_d_src_base_addr_high_0_out, width: 32
  wire :nvdla_pdp_rdma_d_src_base_addr_low_0_out, width: 32
  wire :nvdla_pdp_rdma_d_src_line_stride_0_out, width: 32
  wire :nvdla_pdp_rdma_d_src_ram_cfg_0_out, width: 32
  wire :nvdla_pdp_rdma_d_src_surface_stride_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_pdp_rdma_d_cya_0_wren
  wire :nvdla_pdp_rdma_d_data_cube_in_channel_0_wren
  wire :nvdla_pdp_rdma_d_data_cube_in_height_0_wren
  wire :nvdla_pdp_rdma_d_data_cube_in_width_0_wren
  wire :nvdla_pdp_rdma_d_data_format_0_wren
  wire :nvdla_pdp_rdma_d_flying_mode_0_wren
  wire :nvdla_pdp_rdma_d_operation_mode_cfg_0_wren
  wire :nvdla_pdp_rdma_d_op_enable_0_wren
  wire :nvdla_pdp_rdma_d_partial_width_in_0_wren
  wire :nvdla_pdp_rdma_d_perf_enable_0_wren
  wire :nvdla_pdp_rdma_d_perf_read_stall_0_wren
  wire :nvdla_pdp_rdma_d_pooling_kernel_cfg_0_wren
  wire :nvdla_pdp_rdma_d_pooling_padding_cfg_0_wren
  wire :nvdla_pdp_rdma_d_src_base_addr_high_0_wren
  wire :nvdla_pdp_rdma_d_src_base_addr_low_0_wren
  wire :nvdla_pdp_rdma_d_src_line_stride_0_wren
  wire :nvdla_pdp_rdma_d_src_ram_cfg_0_wren
  wire :nvdla_pdp_rdma_d_src_surface_stride_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cya: 0, cube_in_channel: 0, cube_in_height: 0, cube_in_width: 0, input_data: 0, flying_mode: 0, split_num: 0, partial_width_in_first: 0, partial_width_in_last: 0, partial_width_in_mid: 0, dma_en: 0, kernel_stride_width: 0, kernel_width: 0, pad_width: 0, src_base_addr_high: 0, src_base_addr_low: 0, src_line_stride: 0, src_ram_type: 0, src_surface_stride: 0 } do
    cya <= mux(nvdla_pdp_rdma_d_cya_0_wren, reg_wr_data, cya)
    cube_in_channel <= mux(nvdla_pdp_rdma_d_data_cube_in_channel_0_wren, reg_wr_data[12..0], cube_in_channel)
    cube_in_height <= mux(nvdla_pdp_rdma_d_data_cube_in_height_0_wren, reg_wr_data[12..0], cube_in_height)
    cube_in_width <= mux(nvdla_pdp_rdma_d_data_cube_in_width_0_wren, reg_wr_data[12..0], cube_in_width)
    input_data <= mux(nvdla_pdp_rdma_d_data_format_0_wren, reg_wr_data[1..0], input_data)
    flying_mode <= mux(nvdla_pdp_rdma_d_flying_mode_0_wren, reg_wr_data[0], flying_mode)
    split_num <= mux(nvdla_pdp_rdma_d_operation_mode_cfg_0_wren, reg_wr_data[7..0], split_num)
    partial_width_in_first <= mux(nvdla_pdp_rdma_d_partial_width_in_0_wren, reg_wr_data[9..0], partial_width_in_first)
    partial_width_in_last <= mux(nvdla_pdp_rdma_d_partial_width_in_0_wren, reg_wr_data[19..10], partial_width_in_last)
    partial_width_in_mid <= mux(nvdla_pdp_rdma_d_partial_width_in_0_wren, reg_wr_data[29..20], partial_width_in_mid)
    dma_en <= mux(nvdla_pdp_rdma_d_perf_enable_0_wren, reg_wr_data[0], dma_en)
    kernel_stride_width <= mux(nvdla_pdp_rdma_d_pooling_kernel_cfg_0_wren, reg_wr_data[7..4], kernel_stride_width)
    kernel_width <= mux(nvdla_pdp_rdma_d_pooling_kernel_cfg_0_wren, reg_wr_data[3..0], kernel_width)
    pad_width <= mux(nvdla_pdp_rdma_d_pooling_padding_cfg_0_wren, reg_wr_data[3..0], pad_width)
    src_base_addr_high <= mux(nvdla_pdp_rdma_d_src_base_addr_high_0_wren, reg_wr_data, src_base_addr_high)
    src_base_addr_low <= mux(nvdla_pdp_rdma_d_src_base_addr_low_0_wren, reg_wr_data, src_base_addr_low)
    src_line_stride <= mux(nvdla_pdp_rdma_d_src_line_stride_0_wren, reg_wr_data, src_line_stride)
    src_ram_type <= mux(nvdla_pdp_rdma_d_src_ram_cfg_0_wren, reg_wr_data[0], src_ram_type)
    src_surface_stride <= mux(nvdla_pdp_rdma_d_src_surface_stride_0_wren, reg_wr_data, src_surface_stride)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_pdp_rdma_d_cya_0_wren <= ((reg_offset_wr == lit(76, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_data_cube_in_channel_0_wren <= ((reg_offset_wr == lit(20, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_data_cube_in_height_0_wren <= ((reg_offset_wr == lit(16, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_data_cube_in_width_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_data_format_0_wren <= ((reg_offset_wr == lit(48, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_flying_mode_0_wren <= ((reg_offset_wr == lit(24, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_operation_mode_cfg_0_wren <= ((reg_offset_wr == lit(52, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_op_enable_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_partial_width_in_0_wren <= ((reg_offset_wr == lit(64, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_perf_enable_0_wren <= ((reg_offset_wr == lit(68, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_perf_read_stall_0_wren <= ((reg_offset_wr == lit(72, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_pooling_kernel_cfg_0_wren <= ((reg_offset_wr == lit(56, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_pooling_padding_cfg_0_wren <= ((reg_offset_wr == lit(60, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_src_base_addr_high_0_wren <= ((reg_offset_wr == lit(32, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_src_base_addr_low_0_wren <= ((reg_offset_wr == lit(28, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_src_line_stride_0_wren <= ((reg_offset_wr == lit(36, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_src_ram_cfg_0_wren <= ((reg_offset_wr == lit(44, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_src_surface_stride_0_wren <= ((reg_offset_wr == lit(40, width: 32)) & reg_wr_en)
    nvdla_pdp_rdma_d_cya_0_out <= cya
    nvdla_pdp_rdma_d_data_cube_in_channel_0_out <= cat(lit(0, width: 19), cube_in_channel)
    nvdla_pdp_rdma_d_data_cube_in_height_0_out <= cat(lit(0, width: 19), cube_in_height)
    nvdla_pdp_rdma_d_data_cube_in_width_0_out <= cat(lit(0, width: 19), cube_in_width)
    nvdla_pdp_rdma_d_data_format_0_out <= cat(lit(0, width: 30), input_data)
    nvdla_pdp_rdma_d_flying_mode_0_out <= cat(lit(0, width: 31), flying_mode)
    nvdla_pdp_rdma_d_operation_mode_cfg_0_out <= cat(lit(0, width: 24), split_num)
    nvdla_pdp_rdma_d_op_enable_0_out <= cat(lit(0, width: 31), op_en)
    nvdla_pdp_rdma_d_partial_width_in_0_out <= cat(lit(0, width: 2), partial_width_in_mid, partial_width_in_last, partial_width_in_first)
    nvdla_pdp_rdma_d_perf_enable_0_out <= cat(lit(0, width: 31), dma_en)
    nvdla_pdp_rdma_d_perf_read_stall_0_out <= perf_read_stall
    nvdla_pdp_rdma_d_pooling_kernel_cfg_0_out <= cat(lit(0, width: 24), kernel_stride_width, kernel_width)
    nvdla_pdp_rdma_d_pooling_padding_cfg_0_out <= cat(lit(0, width: 28), pad_width)
    nvdla_pdp_rdma_d_src_base_addr_high_0_out <= src_base_addr_high
    nvdla_pdp_rdma_d_src_base_addr_low_0_out <= src_base_addr_low
    nvdla_pdp_rdma_d_src_line_stride_0_out <= src_line_stride
    nvdla_pdp_rdma_d_src_ram_cfg_0_out <= cat(lit(0, width: 31), src_ram_type)
    nvdla_pdp_rdma_d_src_surface_stride_0_out <= src_surface_stride
    op_en_trigger <= nvdla_pdp_rdma_d_op_enable_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      76 => nvdla_pdp_rdma_d_cya_0_out,
      20 => nvdla_pdp_rdma_d_data_cube_in_channel_0_out,
      16 => nvdla_pdp_rdma_d_data_cube_in_height_0_out,
      12 => nvdla_pdp_rdma_d_data_cube_in_width_0_out,
      48 => nvdla_pdp_rdma_d_data_format_0_out,
      24 => nvdla_pdp_rdma_d_flying_mode_0_out,
      52 => nvdla_pdp_rdma_d_operation_mode_cfg_0_out,
      8 => nvdla_pdp_rdma_d_op_enable_0_out,
      64 => nvdla_pdp_rdma_d_partial_width_in_0_out,
      68 => nvdla_pdp_rdma_d_perf_enable_0_out,
      72 => nvdla_pdp_rdma_d_perf_read_stall_0_out,
      56 => nvdla_pdp_rdma_d_pooling_kernel_cfg_0_out,
      60 => nvdla_pdp_rdma_d_pooling_padding_cfg_0_out,
      32 => nvdla_pdp_rdma_d_src_base_addr_high_0_out,
      28 => nvdla_pdp_rdma_d_src_base_addr_low_0_out,
      36 => nvdla_pdp_rdma_d_src_line_stride_0_out,
      44 => nvdla_pdp_rdma_d_src_ram_cfg_0_out,
      40 => nvdla_pdp_rdma_d_src_surface_stride_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
