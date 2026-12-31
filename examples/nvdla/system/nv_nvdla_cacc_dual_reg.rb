# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cacc/NV_NVDLA_CACC_dual_reg.v:2 (fixed configuration)
class NvNvdlaCaccDualReg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CACC_dual_reg"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :batches, width: 5
  output :clip_truncate, width: 5
  output :cya, width: 32
  output :dataout_addr, width: 32
  output :line_packed
  output :surf_packed
  output :dataout_height, width: 13
  output :dataout_width, width: 13
  output :dataout_channel, width: 13
  output :line_stride, width: 24
  output :conv_mode
  output :proc_precision, width: 2
  output :op_en_trigger
  output :surf_stride, width: 24
  input :op_en
  input :sat_count, width: 32

  wire :nvdla_cacc_d_batch_number_0_out, width: 32
  wire :nvdla_cacc_d_clip_cfg_0_out, width: 32
  wire :nvdla_cacc_d_cya_0_out, width: 32
  wire :nvdla_cacc_d_dataout_addr_0_out, width: 32
  wire :nvdla_cacc_d_dataout_map_0_out, width: 32
  wire :nvdla_cacc_d_dataout_size_0_0_out, width: 32
  wire :nvdla_cacc_d_dataout_size_1_0_out, width: 32
  wire :nvdla_cacc_d_line_stride_0_out, width: 32
  wire :nvdla_cacc_d_misc_cfg_0_out, width: 32
  wire :nvdla_cacc_d_op_enable_0_out, width: 32
  wire :nvdla_cacc_d_out_saturation_0_out, width: 32
  wire :nvdla_cacc_d_surf_stride_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_cacc_d_batch_number_0_wren
  wire :nvdla_cacc_d_clip_cfg_0_wren
  wire :nvdla_cacc_d_cya_0_wren
  wire :nvdla_cacc_d_dataout_addr_0_wren
  wire :nvdla_cacc_d_dataout_map_0_wren
  wire :nvdla_cacc_d_dataout_size_0_0_wren
  wire :nvdla_cacc_d_dataout_size_1_0_wren
  wire :nvdla_cacc_d_line_stride_0_wren
  wire :nvdla_cacc_d_misc_cfg_0_wren
  wire :nvdla_cacc_d_op_enable_0_wren
  wire :nvdla_cacc_d_out_saturation_0_wren
  wire :nvdla_cacc_d_surf_stride_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { batches: 0, clip_truncate: 0, cya: 0, dataout_addr: 0, line_packed: 0, surf_packed: 0, dataout_height: 0, dataout_width: 0, dataout_channel: 0, line_stride: 0, conv_mode: 0, proc_precision: 1, surf_stride: 0 } do
    batches <= mux(nvdla_cacc_d_batch_number_0_wren, reg_wr_data[4..0], batches)
    clip_truncate <= mux(nvdla_cacc_d_clip_cfg_0_wren, reg_wr_data[4..0], clip_truncate)
    cya <= mux(nvdla_cacc_d_cya_0_wren, reg_wr_data, cya)
    dataout_addr <= mux(nvdla_cacc_d_dataout_addr_0_wren, reg_wr_data, dataout_addr)
    line_packed <= mux(nvdla_cacc_d_dataout_map_0_wren, reg_wr_data[0], line_packed)
    surf_packed <= mux(nvdla_cacc_d_dataout_map_0_wren, reg_wr_data[16], surf_packed)
    dataout_height <= mux(nvdla_cacc_d_dataout_size_0_0_wren, reg_wr_data[28..16], dataout_height)
    dataout_width <= mux(nvdla_cacc_d_dataout_size_0_0_wren, reg_wr_data[12..0], dataout_width)
    dataout_channel <= mux(nvdla_cacc_d_dataout_size_1_0_wren, reg_wr_data[12..0], dataout_channel)
    line_stride <= mux(nvdla_cacc_d_line_stride_0_wren, reg_wr_data[23..0], line_stride)
    conv_mode <= mux(nvdla_cacc_d_misc_cfg_0_wren, reg_wr_data[0], conv_mode)
    proc_precision <= mux(nvdla_cacc_d_misc_cfg_0_wren, reg_wr_data[13..12], proc_precision)
    surf_stride <= mux(nvdla_cacc_d_surf_stride_0_wren, reg_wr_data[23..0], surf_stride)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_cacc_d_batch_number_0_wren <= ((reg_offset_wr == lit(28, width: 32)) & reg_wr_en)
    nvdla_cacc_d_clip_cfg_0_wren <= ((reg_offset_wr == lit(44, width: 32)) & reg_wr_en)
    nvdla_cacc_d_cya_0_wren <= ((reg_offset_wr == lit(52, width: 32)) & reg_wr_en)
    nvdla_cacc_d_dataout_addr_0_wren <= ((reg_offset_wr == lit(24, width: 32)) & reg_wr_en)
    nvdla_cacc_d_dataout_map_0_wren <= ((reg_offset_wr == lit(40, width: 32)) & reg_wr_en)
    nvdla_cacc_d_dataout_size_0_0_wren <= ((reg_offset_wr == lit(16, width: 32)) & reg_wr_en)
    nvdla_cacc_d_dataout_size_1_0_wren <= ((reg_offset_wr == lit(20, width: 32)) & reg_wr_en)
    nvdla_cacc_d_line_stride_0_wren <= ((reg_offset_wr == lit(32, width: 32)) & reg_wr_en)
    nvdla_cacc_d_misc_cfg_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_cacc_d_op_enable_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_cacc_d_out_saturation_0_wren <= ((reg_offset_wr == lit(48, width: 32)) & reg_wr_en)
    nvdla_cacc_d_surf_stride_0_wren <= ((reg_offset_wr == lit(36, width: 32)) & reg_wr_en)
    nvdla_cacc_d_batch_number_0_out <= cat(lit(0, width: 27), batches)
    nvdla_cacc_d_clip_cfg_0_out <= cat(lit(0, width: 27), clip_truncate)
    nvdla_cacc_d_cya_0_out <= cya
    nvdla_cacc_d_dataout_addr_0_out <= dataout_addr
    nvdla_cacc_d_dataout_map_0_out <= cat(lit(0, width: 15), surf_packed, lit(0, width: 15), line_packed)
    nvdla_cacc_d_dataout_size_0_0_out <= cat(lit(0, width: 3), dataout_height, lit(0, width: 3), dataout_width)
    nvdla_cacc_d_dataout_size_1_0_out <= cat(lit(0, width: 19), dataout_channel)
    nvdla_cacc_d_line_stride_0_out <= cat(lit(0, width: 8), line_stride)
    nvdla_cacc_d_misc_cfg_0_out <= cat(lit(0, width: 18), proc_precision, lit(0, width: 11), conv_mode)
    nvdla_cacc_d_op_enable_0_out <= cat(lit(0, width: 31), op_en)
    nvdla_cacc_d_out_saturation_0_out <= sat_count
    nvdla_cacc_d_surf_stride_0_out <= cat(lit(0, width: 8), surf_stride)
    op_en_trigger <= nvdla_cacc_d_op_enable_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      28 => nvdla_cacc_d_batch_number_0_out,
      44 => nvdla_cacc_d_clip_cfg_0_out,
      52 => nvdla_cacc_d_cya_0_out,
      24 => nvdla_cacc_d_dataout_addr_0_out,
      40 => nvdla_cacc_d_dataout_map_0_out,
      16 => nvdla_cacc_d_dataout_size_0_0_out,
      20 => nvdla_cacc_d_dataout_size_1_0_out,
      32 => nvdla_cacc_d_line_stride_0_out,
      12 => nvdla_cacc_d_misc_cfg_0_out,
      8 => nvdla_cacc_d_op_enable_0_out,
      48 => nvdla_cacc_d_out_saturation_0_out,
      36 => nvdla_cacc_d_surf_stride_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
