# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_REG_single.v:2 (fixed configuration)
class NvNvdlaCdpRegSingle < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_REG_single"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :lut_access_type
  output :lut_addr_trigger
  output :lut_table_id
  output :lut_data_trigger
  output :lut_hybrid_priority
  output :lut_le_function
  output :lut_oflow_priority
  output :lut_uflow_priority
  output :lut_le_index_offset, width: 8
  output :lut_le_index_select, width: 8
  output :lut_lo_index_select, width: 8
  output :lut_le_end_high, width: 6
  output :lut_le_end_low, width: 32
  output :lut_le_slope_oflow_scale, width: 16
  output :lut_le_slope_uflow_scale, width: 16
  output :lut_le_slope_oflow_shift, width: 5
  output :lut_le_slope_uflow_shift, width: 5
  output :lut_le_start_high, width: 6
  output :lut_le_start_low, width: 32
  output :lut_lo_end_high, width: 6
  output :lut_lo_end_low, width: 32
  output :lut_lo_slope_oflow_scale, width: 16
  output :lut_lo_slope_uflow_scale, width: 16
  output :lut_lo_slope_oflow_shift, width: 5
  output :lut_lo_slope_uflow_shift, width: 5
  output :lut_lo_start_high, width: 6
  output :lut_lo_start_low, width: 32
  output :producer
  input :lut_addr, width: 10
  input :lut_data, width: 16
  input :consumer
  input :status_0, width: 2
  input :status_1, width: 2

  wire :nvdla_cdp_s_lut_access_cfg_0_out, width: 32
  wire :nvdla_cdp_s_lut_access_data_0_out, width: 32
  wire :nvdla_cdp_s_lut_cfg_0_out, width: 32
  wire :nvdla_cdp_s_lut_info_0_out, width: 32
  wire :nvdla_cdp_s_lut_le_end_high_0_out, width: 32
  wire :nvdla_cdp_s_lut_le_end_low_0_out, width: 32
  wire :nvdla_cdp_s_lut_le_slope_scale_0_out, width: 32
  wire :nvdla_cdp_s_lut_le_slope_shift_0_out, width: 32
  wire :nvdla_cdp_s_lut_le_start_high_0_out, width: 32
  wire :nvdla_cdp_s_lut_le_start_low_0_out, width: 32
  wire :nvdla_cdp_s_lut_lo_end_high_0_out, width: 32
  wire :nvdla_cdp_s_lut_lo_end_low_0_out, width: 32
  wire :nvdla_cdp_s_lut_lo_slope_scale_0_out, width: 32
  wire :nvdla_cdp_s_lut_lo_slope_shift_0_out, width: 32
  wire :nvdla_cdp_s_lut_lo_start_high_0_out, width: 32
  wire :nvdla_cdp_s_lut_lo_start_low_0_out, width: 32
  wire :nvdla_cdp_s_pointer_0_out, width: 32
  wire :nvdla_cdp_s_status_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_cdp_s_lut_access_cfg_0_wren
  wire :nvdla_cdp_s_lut_access_data_0_wren
  wire :nvdla_cdp_s_lut_cfg_0_wren
  wire :nvdla_cdp_s_lut_info_0_wren
  wire :nvdla_cdp_s_lut_le_end_high_0_wren
  wire :nvdla_cdp_s_lut_le_end_low_0_wren
  wire :nvdla_cdp_s_lut_le_slope_scale_0_wren
  wire :nvdla_cdp_s_lut_le_slope_shift_0_wren
  wire :nvdla_cdp_s_lut_le_start_high_0_wren
  wire :nvdla_cdp_s_lut_le_start_low_0_wren
  wire :nvdla_cdp_s_lut_lo_end_high_0_wren
  wire :nvdla_cdp_s_lut_lo_end_low_0_wren
  wire :nvdla_cdp_s_lut_lo_slope_scale_0_wren
  wire :nvdla_cdp_s_lut_lo_slope_shift_0_wren
  wire :nvdla_cdp_s_lut_lo_start_high_0_wren
  wire :nvdla_cdp_s_lut_lo_start_low_0_wren
  wire :nvdla_cdp_s_pointer_0_wren
  wire :nvdla_cdp_s_status_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_access_type: 0, lut_table_id: 0, lut_hybrid_priority: 0, lut_le_function: 0, lut_oflow_priority: 0, lut_uflow_priority: 0, lut_le_index_offset: 0, lut_le_index_select: 0, lut_lo_index_select: 0, lut_le_end_high: 0, lut_le_end_low: 0, lut_le_slope_oflow_scale: 0, lut_le_slope_uflow_scale: 0, lut_le_slope_oflow_shift: 0, lut_le_slope_uflow_shift: 0, lut_le_start_high: 0, lut_le_start_low: 0, lut_lo_end_high: 0, lut_lo_end_low: 0, lut_lo_slope_oflow_scale: 0, lut_lo_slope_uflow_scale: 0, lut_lo_slope_oflow_shift: 0, lut_lo_slope_uflow_shift: 0, lut_lo_start_high: 0, lut_lo_start_low: 0, producer: 0 } do
    lut_access_type <= mux(nvdla_cdp_s_lut_access_cfg_0_wren, reg_wr_data[17], lut_access_type)
    lut_table_id <= mux(nvdla_cdp_s_lut_access_cfg_0_wren, reg_wr_data[16], lut_table_id)
    lut_hybrid_priority <= mux(nvdla_cdp_s_lut_cfg_0_wren, reg_wr_data[6], lut_hybrid_priority)
    lut_le_function <= mux(nvdla_cdp_s_lut_cfg_0_wren, reg_wr_data[0], lut_le_function)
    lut_oflow_priority <= mux(nvdla_cdp_s_lut_cfg_0_wren, reg_wr_data[5], lut_oflow_priority)
    lut_uflow_priority <= mux(nvdla_cdp_s_lut_cfg_0_wren, reg_wr_data[4], lut_uflow_priority)
    lut_le_index_offset <= mux(nvdla_cdp_s_lut_info_0_wren, reg_wr_data[7..0], lut_le_index_offset)
    lut_le_index_select <= mux(nvdla_cdp_s_lut_info_0_wren, reg_wr_data[15..8], lut_le_index_select)
    lut_lo_index_select <= mux(nvdla_cdp_s_lut_info_0_wren, reg_wr_data[23..16], lut_lo_index_select)
    lut_le_end_high <= mux(nvdla_cdp_s_lut_le_end_high_0_wren, reg_wr_data[5..0], lut_le_end_high)
    lut_le_end_low <= mux(nvdla_cdp_s_lut_le_end_low_0_wren, reg_wr_data, lut_le_end_low)
    lut_le_slope_oflow_scale <= mux(nvdla_cdp_s_lut_le_slope_scale_0_wren, reg_wr_data[31..16], lut_le_slope_oflow_scale)
    lut_le_slope_uflow_scale <= mux(nvdla_cdp_s_lut_le_slope_scale_0_wren, reg_wr_data[15..0], lut_le_slope_uflow_scale)
    lut_le_slope_oflow_shift <= mux(nvdla_cdp_s_lut_le_slope_shift_0_wren, reg_wr_data[9..5], lut_le_slope_oflow_shift)
    lut_le_slope_uflow_shift <= mux(nvdla_cdp_s_lut_le_slope_shift_0_wren, reg_wr_data[4..0], lut_le_slope_uflow_shift)
    lut_le_start_high <= mux(nvdla_cdp_s_lut_le_start_high_0_wren, reg_wr_data[5..0], lut_le_start_high)
    lut_le_start_low <= mux(nvdla_cdp_s_lut_le_start_low_0_wren, reg_wr_data, lut_le_start_low)
    lut_lo_end_high <= mux(nvdla_cdp_s_lut_lo_end_high_0_wren, reg_wr_data[5..0], lut_lo_end_high)
    lut_lo_end_low <= mux(nvdla_cdp_s_lut_lo_end_low_0_wren, reg_wr_data, lut_lo_end_low)
    lut_lo_slope_oflow_scale <= mux(nvdla_cdp_s_lut_lo_slope_scale_0_wren, reg_wr_data[31..16], lut_lo_slope_oflow_scale)
    lut_lo_slope_uflow_scale <= mux(nvdla_cdp_s_lut_lo_slope_scale_0_wren, reg_wr_data[15..0], lut_lo_slope_uflow_scale)
    lut_lo_slope_oflow_shift <= mux(nvdla_cdp_s_lut_lo_slope_shift_0_wren, reg_wr_data[9..5], lut_lo_slope_oflow_shift)
    lut_lo_slope_uflow_shift <= mux(nvdla_cdp_s_lut_lo_slope_shift_0_wren, reg_wr_data[4..0], lut_lo_slope_uflow_shift)
    lut_lo_start_high <= mux(nvdla_cdp_s_lut_lo_start_high_0_wren, reg_wr_data[5..0], lut_lo_start_high)
    lut_lo_start_low <= mux(nvdla_cdp_s_lut_lo_start_low_0_wren, reg_wr_data, lut_lo_start_low)
    producer <= mux(nvdla_cdp_s_pointer_0_wren, reg_wr_data[0], producer)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_cdp_s_lut_access_cfg_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_access_data_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_cfg_0_wren <= ((reg_offset_wr == lit(16, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_info_0_wren <= ((reg_offset_wr == lit(20, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_le_end_high_0_wren <= ((reg_offset_wr == lit(36, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_le_end_low_0_wren <= ((reg_offset_wr == lit(32, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_le_slope_scale_0_wren <= ((reg_offset_wr == lit(56, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_le_slope_shift_0_wren <= ((reg_offset_wr == lit(60, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_le_start_high_0_wren <= ((reg_offset_wr == lit(28, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_le_start_low_0_wren <= ((reg_offset_wr == lit(24, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_lo_end_high_0_wren <= ((reg_offset_wr == lit(52, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_lo_end_low_0_wren <= ((reg_offset_wr == lit(48, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_lo_slope_scale_0_wren <= ((reg_offset_wr == lit(64, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_lo_slope_shift_0_wren <= ((reg_offset_wr == lit(68, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_lo_start_high_0_wren <= ((reg_offset_wr == lit(44, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_lo_start_low_0_wren <= ((reg_offset_wr == lit(40, width: 32)) & reg_wr_en)
    nvdla_cdp_s_pointer_0_wren <= ((reg_offset_wr == lit(4, width: 32)) & reg_wr_en)
    nvdla_cdp_s_status_0_wren <= ((reg_offset_wr == lit(0, width: 32)) & reg_wr_en)
    nvdla_cdp_s_lut_access_cfg_0_out <= cat(lit(0, width: 14), lut_access_type, lut_table_id, lit(0, width: 6), lut_addr)
    nvdla_cdp_s_lut_access_data_0_out <= cat(lit(0, width: 16), lut_data)
    nvdla_cdp_s_lut_cfg_0_out <= cat(
      lit(0, width: 25), lut_hybrid_priority, lut_oflow_priority, lut_uflow_priority,
      lit(0, width: 3), lut_le_function
    )
    nvdla_cdp_s_lut_info_0_out <= cat(lit(0, width: 8), lut_lo_index_select, lut_le_index_select, lut_le_index_offset)
    nvdla_cdp_s_lut_le_end_high_0_out <= cat(lit(0, width: 26), lut_le_end_high)
    nvdla_cdp_s_lut_le_end_low_0_out <= lut_le_end_low
    nvdla_cdp_s_lut_le_slope_scale_0_out <= cat(lut_le_slope_oflow_scale, lut_le_slope_uflow_scale)
    nvdla_cdp_s_lut_le_slope_shift_0_out <= cat(lit(0, width: 22), lut_le_slope_oflow_shift, lut_le_slope_uflow_shift)
    nvdla_cdp_s_lut_le_start_high_0_out <= cat(lit(0, width: 26), lut_le_start_high)
    nvdla_cdp_s_lut_le_start_low_0_out <= lut_le_start_low
    nvdla_cdp_s_lut_lo_end_high_0_out <= cat(lit(0, width: 26), lut_lo_end_high)
    nvdla_cdp_s_lut_lo_end_low_0_out <= lut_lo_end_low
    nvdla_cdp_s_lut_lo_slope_scale_0_out <= cat(lut_lo_slope_oflow_scale, lut_lo_slope_uflow_scale)
    nvdla_cdp_s_lut_lo_slope_shift_0_out <= cat(lit(0, width: 22), lut_lo_slope_oflow_shift, lut_lo_slope_uflow_shift)
    nvdla_cdp_s_lut_lo_start_high_0_out <= cat(lit(0, width: 26), lut_lo_start_high)
    nvdla_cdp_s_lut_lo_start_low_0_out <= lut_lo_start_low
    nvdla_cdp_s_pointer_0_out <= cat(lit(0, width: 15), consumer, lit(0, width: 15), producer)
    nvdla_cdp_s_status_0_out <= cat(lit(0, width: 14), status_1, lit(0, width: 14), status_0)
    lut_addr_trigger <= nvdla_cdp_s_lut_access_cfg_0_wren
    lut_data_trigger <= nvdla_cdp_s_lut_access_data_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      8 => nvdla_cdp_s_lut_access_cfg_0_out,
      12 => nvdla_cdp_s_lut_access_data_0_out,
      16 => nvdla_cdp_s_lut_cfg_0_out,
      20 => nvdla_cdp_s_lut_info_0_out,
      36 => nvdla_cdp_s_lut_le_end_high_0_out,
      32 => nvdla_cdp_s_lut_le_end_low_0_out,
      56 => nvdla_cdp_s_lut_le_slope_scale_0_out,
      60 => nvdla_cdp_s_lut_le_slope_shift_0_out,
      28 => nvdla_cdp_s_lut_le_start_high_0_out,
      24 => nvdla_cdp_s_lut_le_start_low_0_out,
      52 => nvdla_cdp_s_lut_lo_end_high_0_out,
      48 => nvdla_cdp_s_lut_lo_end_low_0_out,
      64 => nvdla_cdp_s_lut_lo_slope_scale_0_out,
      68 => nvdla_cdp_s_lut_lo_slope_shift_0_out,
      44 => nvdla_cdp_s_lut_lo_start_high_0_out,
      40 => nvdla_cdp_s_lut_lo_start_low_0_out,
      4 => nvdla_cdp_s_pointer_0_out,
      0 => nvdla_cdp_s_status_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
