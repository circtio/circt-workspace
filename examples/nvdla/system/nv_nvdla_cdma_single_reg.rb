# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_single_reg.v:2 (fixed configuration)
class NvNvdlaCdmaSingleReg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_single_reg"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :arb_weight, width: 4
  output :arb_wmb, width: 4
  output :producer
  input :flush_done
  input :consumer
  input :status_0, width: 2
  input :status_1, width: 2

  wire :nvdla_cdma_s_arbiter_0_out, width: 32
  wire :nvdla_cdma_s_cbuf_flush_status_0_out, width: 32
  wire :nvdla_cdma_s_pointer_0_out, width: 32
  wire :nvdla_cdma_s_status_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_cdma_s_arbiter_0_wren
  wire :nvdla_cdma_s_cbuf_flush_status_0_wren
  wire :nvdla_cdma_s_pointer_0_wren
  wire :nvdla_cdma_s_status_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { arb_weight: 15, arb_wmb: 3, producer: 0 } do
    arb_weight <= mux(nvdla_cdma_s_arbiter_0_wren, reg_wr_data[3..0], arb_weight)
    arb_wmb <= mux(nvdla_cdma_s_arbiter_0_wren, reg_wr_data[19..16], arb_wmb)
    producer <= mux(nvdla_cdma_s_pointer_0_wren, reg_wr_data[0], producer)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_cdma_s_arbiter_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_cdma_s_cbuf_flush_status_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_cdma_s_pointer_0_wren <= ((reg_offset_wr == lit(4, width: 32)) & reg_wr_en)
    nvdla_cdma_s_status_0_wren <= ((reg_offset_wr == lit(0, width: 32)) & reg_wr_en)
    nvdla_cdma_s_arbiter_0_out <= cat(lit(0, width: 12), arb_wmb, lit(0, width: 12), arb_weight)
    nvdla_cdma_s_cbuf_flush_status_0_out <= cat(lit(0, width: 31), flush_done)
    nvdla_cdma_s_pointer_0_out <= cat(lit(0, width: 15), consumer, lit(0, width: 15), producer)
    nvdla_cdma_s_status_0_out <= cat(lit(0, width: 14), status_1, lit(0, width: 14), status_0)
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      8 => nvdla_cdma_s_arbiter_0_out,
      12 => nvdla_cdma_s_cbuf_flush_status_0_out,
      4 => nvdla_cdma_s_pointer_0_out,
      0 => nvdla_cdma_s_status_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
