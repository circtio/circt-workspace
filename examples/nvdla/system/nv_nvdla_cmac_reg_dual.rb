# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cmac/NV_NVDLA_CMAC_REG_dual.v:2 (fixed configuration)
class NvNvdlaCmacRegDual < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CMAC_REG_dual"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :conv_mode
  output :proc_precision, width: 2
  output :op_en_trigger
  input :op_en

  wire :nvdla_cmac_a_d_misc_cfg_0_out, width: 32
  wire :nvdla_cmac_a_d_op_enable_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_cmac_a_d_misc_cfg_0_wren
  wire :nvdla_cmac_a_d_op_enable_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { conv_mode: 0, proc_precision: 1 } do
    conv_mode <= mux(nvdla_cmac_a_d_misc_cfg_0_wren, reg_wr_data[0], conv_mode)
    proc_precision <= mux(nvdla_cmac_a_d_misc_cfg_0_wren, reg_wr_data[13..12], proc_precision)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_cmac_a_d_misc_cfg_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_cmac_a_d_op_enable_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_cmac_a_d_misc_cfg_0_out <= cat(lit(0, width: 18), proc_precision, lit(0, width: 11), conv_mode)
    nvdla_cmac_a_d_op_enable_0_out <= cat(lit(0, width: 31), op_en)
    op_en_trigger <= nvdla_cmac_a_d_op_enable_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      12 => nvdla_cmac_a_d_misc_cfg_0_out,
      8 => nvdla_cmac_a_d_op_enable_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
