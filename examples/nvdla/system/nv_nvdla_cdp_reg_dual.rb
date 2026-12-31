# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_REG_dual.v:2 (fixed configuration)
class NvNvdlaCdpRegDual < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_REG_dual"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :cya, width: 32
  output :input_data_type, width: 2
  output :datin_offset, width: 16
  output :datin_scale, width: 16
  output :datin_shifter, width: 5
  output :datout_offset, width: 32
  output :datout_scale, width: 16
  output :datout_shifter, width: 6
  output :dst_base_addr_high, width: 32
  output :dst_base_addr_low, width: 32
  output :dst_ram_type
  output :dst_line_stride, width: 32
  output :dst_surface_stride, width: 32
  output :mul_bypass
  output :sqsum_bypass
  output :normalz_len, width: 2
  output :nan_to_zero
  output :op_en_trigger
  output :dma_en
  output :lut_en
  input :inf_input_num, width: 32
  input :nan_input_num, width: 32
  input :nan_output_num, width: 32
  input :op_en
  input :out_saturation, width: 32
  input :perf_lut_hybrid, width: 32
  input :perf_lut_le_hit, width: 32
  input :perf_lut_lo_hit, width: 32
  input :perf_lut_oflow, width: 32
  input :perf_lut_uflow, width: 32
  input :perf_write_stall, width: 32

  wire :dst_compression_en
  wire :nvdla_cdp_d_cya_0_out, width: 32
  wire :nvdla_cdp_d_data_format_0_out, width: 32
  wire :nvdla_cdp_d_datin_offset_0_out, width: 32
  wire :nvdla_cdp_d_datin_scale_0_out, width: 32
  wire :nvdla_cdp_d_datin_shifter_0_out, width: 32
  wire :nvdla_cdp_d_datout_offset_0_out, width: 32
  wire :nvdla_cdp_d_datout_scale_0_out, width: 32
  wire :nvdla_cdp_d_datout_shifter_0_out, width: 32
  wire :nvdla_cdp_d_dst_base_addr_high_0_out, width: 32
  wire :nvdla_cdp_d_dst_base_addr_low_0_out, width: 32
  wire :nvdla_cdp_d_dst_compression_en_0_out, width: 32
  wire :nvdla_cdp_d_dst_dma_cfg_0_out, width: 32
  wire :nvdla_cdp_d_dst_line_stride_0_out, width: 32
  wire :nvdla_cdp_d_dst_surface_stride_0_out, width: 32
  wire :nvdla_cdp_d_func_bypass_0_out, width: 32
  wire :nvdla_cdp_d_inf_input_num_0_out, width: 32
  wire :nvdla_cdp_d_lrn_cfg_0_out, width: 32
  wire :nvdla_cdp_d_nan_flush_to_zero_0_out, width: 32
  wire :nvdla_cdp_d_nan_input_num_0_out, width: 32
  wire :nvdla_cdp_d_nan_output_num_0_out, width: 32
  wire :nvdla_cdp_d_op_enable_0_out, width: 32
  wire :nvdla_cdp_d_out_saturation_0_out, width: 32
  wire :nvdla_cdp_d_perf_enable_0_out, width: 32
  wire :nvdla_cdp_d_perf_lut_hybrid_0_out, width: 32
  wire :nvdla_cdp_d_perf_lut_le_hit_0_out, width: 32
  wire :nvdla_cdp_d_perf_lut_lo_hit_0_out, width: 32
  wire :nvdla_cdp_d_perf_lut_oflow_0_out, width: 32
  wire :nvdla_cdp_d_perf_lut_uflow_0_out, width: 32
  wire :nvdla_cdp_d_perf_write_stall_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_cdp_d_cya_0_wren
  wire :nvdla_cdp_d_data_format_0_wren
  wire :nvdla_cdp_d_datin_offset_0_wren
  wire :nvdla_cdp_d_datin_scale_0_wren
  wire :nvdla_cdp_d_datin_shifter_0_wren
  wire :nvdla_cdp_d_datout_offset_0_wren
  wire :nvdla_cdp_d_datout_scale_0_wren
  wire :nvdla_cdp_d_datout_shifter_0_wren
  wire :nvdla_cdp_d_dst_base_addr_high_0_wren
  wire :nvdla_cdp_d_dst_base_addr_low_0_wren
  wire :nvdla_cdp_d_dst_compression_en_0_wren
  wire :nvdla_cdp_d_dst_dma_cfg_0_wren
  wire :nvdla_cdp_d_dst_line_stride_0_wren
  wire :nvdla_cdp_d_dst_surface_stride_0_wren
  wire :nvdla_cdp_d_func_bypass_0_wren
  wire :nvdla_cdp_d_inf_input_num_0_wren
  wire :nvdla_cdp_d_lrn_cfg_0_wren
  wire :nvdla_cdp_d_nan_flush_to_zero_0_wren
  wire :nvdla_cdp_d_nan_input_num_0_wren
  wire :nvdla_cdp_d_nan_output_num_0_wren
  wire :nvdla_cdp_d_op_enable_0_wren
  wire :nvdla_cdp_d_out_saturation_0_wren
  wire :nvdla_cdp_d_perf_enable_0_wren
  wire :nvdla_cdp_d_perf_lut_hybrid_0_wren
  wire :nvdla_cdp_d_perf_lut_le_hit_0_wren
  wire :nvdla_cdp_d_perf_lut_lo_hit_0_wren
  wire :nvdla_cdp_d_perf_lut_oflow_0_wren
  wire :nvdla_cdp_d_perf_lut_uflow_0_wren
  wire :nvdla_cdp_d_perf_write_stall_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cya: 0, input_data_type: 1, datin_offset: 0, datin_scale: 1, datin_shifter: 0, datout_offset: 0, datout_scale: 1, datout_shifter: 0, dst_base_addr_high: 0, dst_base_addr_low: 0, dst_ram_type: 0, dst_line_stride: 0, dst_surface_stride: 0, mul_bypass: 0, sqsum_bypass: 0, normalz_len: 0, nan_to_zero: 0, dma_en: 0, lut_en: 0 } do
    cya <= mux(nvdla_cdp_d_cya_0_wren, reg_wr_data, cya)
    input_data_type <= mux(nvdla_cdp_d_data_format_0_wren, reg_wr_data[1..0], input_data_type)
    datin_offset <= mux(nvdla_cdp_d_datin_offset_0_wren, reg_wr_data[15..0], datin_offset)
    datin_scale <= mux(nvdla_cdp_d_datin_scale_0_wren, reg_wr_data[15..0], datin_scale)
    datin_shifter <= mux(nvdla_cdp_d_datin_shifter_0_wren, reg_wr_data[4..0], datin_shifter)
    datout_offset <= mux(nvdla_cdp_d_datout_offset_0_wren, reg_wr_data, datout_offset)
    datout_scale <= mux(nvdla_cdp_d_datout_scale_0_wren, reg_wr_data[15..0], datout_scale)
    datout_shifter <= mux(nvdla_cdp_d_datout_shifter_0_wren, reg_wr_data[5..0], datout_shifter)
    dst_base_addr_high <= mux(nvdla_cdp_d_dst_base_addr_high_0_wren, reg_wr_data, dst_base_addr_high)
    dst_base_addr_low <= mux(nvdla_cdp_d_dst_base_addr_low_0_wren, reg_wr_data, dst_base_addr_low)
    dst_ram_type <= mux(nvdla_cdp_d_dst_dma_cfg_0_wren, reg_wr_data[0], dst_ram_type)
    dst_line_stride <= mux(nvdla_cdp_d_dst_line_stride_0_wren, reg_wr_data, dst_line_stride)
    dst_surface_stride <= mux(nvdla_cdp_d_dst_surface_stride_0_wren, reg_wr_data, dst_surface_stride)
    mul_bypass <= mux(nvdla_cdp_d_func_bypass_0_wren, reg_wr_data[1], mul_bypass)
    sqsum_bypass <= mux(nvdla_cdp_d_func_bypass_0_wren, reg_wr_data[0], sqsum_bypass)
    normalz_len <= mux(nvdla_cdp_d_lrn_cfg_0_wren, reg_wr_data[1..0], normalz_len)
    nan_to_zero <= mux(nvdla_cdp_d_nan_flush_to_zero_0_wren, reg_wr_data[0], nan_to_zero)
    dma_en <= mux(nvdla_cdp_d_perf_enable_0_wren, reg_wr_data[0], dma_en)
    lut_en <= mux(nvdla_cdp_d_perf_enable_0_wren, reg_wr_data[1], lut_en)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_cdp_d_cya_0_wren <= ((reg_offset_wr == lit(184, width: 32)) & reg_wr_en)
    nvdla_cdp_d_data_format_0_wren <= ((reg_offset_wr == lit(104, width: 32)) & reg_wr_en)
    nvdla_cdp_d_datin_offset_0_wren <= ((reg_offset_wr == lit(116, width: 32)) & reg_wr_en)
    nvdla_cdp_d_datin_scale_0_wren <= ((reg_offset_wr == lit(120, width: 32)) & reg_wr_en)
    nvdla_cdp_d_datin_shifter_0_wren <= ((reg_offset_wr == lit(124, width: 32)) & reg_wr_en)
    nvdla_cdp_d_datout_offset_0_wren <= ((reg_offset_wr == lit(128, width: 32)) & reg_wr_en)
    nvdla_cdp_d_datout_scale_0_wren <= ((reg_offset_wr == lit(132, width: 32)) & reg_wr_en)
    nvdla_cdp_d_datout_shifter_0_wren <= ((reg_offset_wr == lit(136, width: 32)) & reg_wr_en)
    nvdla_cdp_d_dst_base_addr_high_0_wren <= ((reg_offset_wr == lit(84, width: 32)) & reg_wr_en)
    nvdla_cdp_d_dst_base_addr_low_0_wren <= ((reg_offset_wr == lit(80, width: 32)) & reg_wr_en)
    nvdla_cdp_d_dst_compression_en_0_wren <= ((reg_offset_wr == lit(100, width: 32)) & reg_wr_en)
    nvdla_cdp_d_dst_dma_cfg_0_wren <= ((reg_offset_wr == lit(96, width: 32)) & reg_wr_en)
    nvdla_cdp_d_dst_line_stride_0_wren <= ((reg_offset_wr == lit(88, width: 32)) & reg_wr_en)
    nvdla_cdp_d_dst_surface_stride_0_wren <= ((reg_offset_wr == lit(92, width: 32)) & reg_wr_en)
    nvdla_cdp_d_func_bypass_0_wren <= ((reg_offset_wr == lit(76, width: 32)) & reg_wr_en)
    nvdla_cdp_d_inf_input_num_0_wren <= ((reg_offset_wr == lit(144, width: 32)) & reg_wr_en)
    nvdla_cdp_d_lrn_cfg_0_wren <= ((reg_offset_wr == lit(112, width: 32)) & reg_wr_en)
    nvdla_cdp_d_nan_flush_to_zero_0_wren <= ((reg_offset_wr == lit(108, width: 32)) & reg_wr_en)
    nvdla_cdp_d_nan_input_num_0_wren <= ((reg_offset_wr == lit(140, width: 32)) & reg_wr_en)
    nvdla_cdp_d_nan_output_num_0_wren <= ((reg_offset_wr == lit(148, width: 32)) & reg_wr_en)
    nvdla_cdp_d_op_enable_0_wren <= ((reg_offset_wr == lit(72, width: 32)) & reg_wr_en)
    nvdla_cdp_d_out_saturation_0_wren <= ((reg_offset_wr == lit(152, width: 32)) & reg_wr_en)
    nvdla_cdp_d_perf_enable_0_wren <= ((reg_offset_wr == lit(156, width: 32)) & reg_wr_en)
    nvdla_cdp_d_perf_lut_hybrid_0_wren <= ((reg_offset_wr == lit(172, width: 32)) & reg_wr_en)
    nvdla_cdp_d_perf_lut_le_hit_0_wren <= ((reg_offset_wr == lit(176, width: 32)) & reg_wr_en)
    nvdla_cdp_d_perf_lut_lo_hit_0_wren <= ((reg_offset_wr == lit(180, width: 32)) & reg_wr_en)
    nvdla_cdp_d_perf_lut_oflow_0_wren <= ((reg_offset_wr == lit(168, width: 32)) & reg_wr_en)
    nvdla_cdp_d_perf_lut_uflow_0_wren <= ((reg_offset_wr == lit(164, width: 32)) & reg_wr_en)
    nvdla_cdp_d_perf_write_stall_0_wren <= ((reg_offset_wr == lit(160, width: 32)) & reg_wr_en)
    dst_compression_en <= lit(0, width: 1)
    nvdla_cdp_d_cya_0_out <= cya
    nvdla_cdp_d_data_format_0_out <= cat(lit(0, width: 30), input_data_type)
    nvdla_cdp_d_datin_offset_0_out <= cat(lit(0, width: 16), datin_offset)
    nvdla_cdp_d_datin_scale_0_out <= cat(lit(0, width: 16), datin_scale)
    nvdla_cdp_d_datin_shifter_0_out <= cat(lit(0, width: 27), datin_shifter)
    nvdla_cdp_d_datout_offset_0_out <= datout_offset
    nvdla_cdp_d_datout_scale_0_out <= cat(lit(0, width: 16), datout_scale)
    nvdla_cdp_d_datout_shifter_0_out <= cat(lit(0, width: 26), datout_shifter)
    nvdla_cdp_d_dst_base_addr_high_0_out <= dst_base_addr_high
    nvdla_cdp_d_dst_base_addr_low_0_out <= dst_base_addr_low
    nvdla_cdp_d_dst_compression_en_0_out <= cat(lit(0, width: 31), dst_compression_en)
    nvdla_cdp_d_dst_dma_cfg_0_out <= cat(lit(0, width: 31), dst_ram_type)
    nvdla_cdp_d_dst_line_stride_0_out <= dst_line_stride
    nvdla_cdp_d_dst_surface_stride_0_out <= dst_surface_stride
    nvdla_cdp_d_func_bypass_0_out <= cat(lit(0, width: 30), mul_bypass, sqsum_bypass)
    nvdla_cdp_d_inf_input_num_0_out <= inf_input_num
    nvdla_cdp_d_lrn_cfg_0_out <= cat(lit(0, width: 30), normalz_len)
    nvdla_cdp_d_nan_flush_to_zero_0_out <= cat(lit(0, width: 31), nan_to_zero)
    nvdla_cdp_d_nan_input_num_0_out <= nan_input_num
    nvdla_cdp_d_nan_output_num_0_out <= nan_output_num
    nvdla_cdp_d_op_enable_0_out <= cat(lit(0, width: 31), op_en)
    nvdla_cdp_d_out_saturation_0_out <= out_saturation
    nvdla_cdp_d_perf_enable_0_out <= cat(lit(0, width: 30), lut_en, dma_en)
    nvdla_cdp_d_perf_lut_hybrid_0_out <= perf_lut_hybrid
    nvdla_cdp_d_perf_lut_le_hit_0_out <= perf_lut_le_hit
    nvdla_cdp_d_perf_lut_lo_hit_0_out <= perf_lut_lo_hit
    nvdla_cdp_d_perf_lut_oflow_0_out <= perf_lut_oflow
    nvdla_cdp_d_perf_lut_uflow_0_out <= perf_lut_uflow
    nvdla_cdp_d_perf_write_stall_0_out <= perf_write_stall
    op_en_trigger <= nvdla_cdp_d_op_enable_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      184 => nvdla_cdp_d_cya_0_out,
      104 => nvdla_cdp_d_data_format_0_out,
      116 => nvdla_cdp_d_datin_offset_0_out,
      120 => nvdla_cdp_d_datin_scale_0_out,
      124 => nvdla_cdp_d_datin_shifter_0_out,
      128 => nvdla_cdp_d_datout_offset_0_out,
      132 => nvdla_cdp_d_datout_scale_0_out,
      136 => nvdla_cdp_d_datout_shifter_0_out,
      84 => nvdla_cdp_d_dst_base_addr_high_0_out,
      80 => nvdla_cdp_d_dst_base_addr_low_0_out,
      100 => nvdla_cdp_d_dst_compression_en_0_out,
      96 => nvdla_cdp_d_dst_dma_cfg_0_out,
      88 => nvdla_cdp_d_dst_line_stride_0_out,
      92 => nvdla_cdp_d_dst_surface_stride_0_out,
      76 => nvdla_cdp_d_func_bypass_0_out,
      144 => nvdla_cdp_d_inf_input_num_0_out,
      112 => nvdla_cdp_d_lrn_cfg_0_out,
      108 => nvdla_cdp_d_nan_flush_to_zero_0_out,
      140 => nvdla_cdp_d_nan_input_num_0_out,
      148 => nvdla_cdp_d_nan_output_num_0_out,
      72 => nvdla_cdp_d_op_enable_0_out,
      152 => nvdla_cdp_d_out_saturation_0_out,
      156 => nvdla_cdp_d_perf_enable_0_out,
      172 => nvdla_cdp_d_perf_lut_hybrid_0_out,
      176 => nvdla_cdp_d_perf_lut_le_hit_0_out,
      180 => nvdla_cdp_d_perf_lut_lo_hit_0_out,
      168 => nvdla_cdp_d_perf_lut_oflow_0_out,
      164 => nvdla_cdp_d_perf_lut_uflow_0_out,
      160 => nvdla_cdp_d_perf_write_stall_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
