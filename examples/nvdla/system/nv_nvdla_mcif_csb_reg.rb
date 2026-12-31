# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_CSB_reg.v:2 (fixed configuration)
class NvNvdlaMcifCsbReg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_CSB_reg"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :rd_os_cnt, width: 8
  output :wr_os_cnt, width: 8
  output :rd_weight_bdma, width: 8
  output :rd_weight_cdp, width: 8
  output :rd_weight_pdp, width: 8
  output :rd_weight_sdp, width: 8
  output :rd_weight_cdma_dat, width: 8
  output :rd_weight_sdp_b, width: 8
  output :rd_weight_sdp_e, width: 8
  output :rd_weight_sdp_n, width: 8
  output :rd_weight_cdma_wt, width: 8
  output :rd_weight_rbk, width: 8
  output :rd_weight_rsv_0, width: 8
  output :rd_weight_rsv_1, width: 8
  output :wr_weight_bdma, width: 8
  output :wr_weight_cdp, width: 8
  output :wr_weight_pdp, width: 8
  output :wr_weight_sdp, width: 8
  output :wr_weight_rbk, width: 8
  output :wr_weight_rsv_0, width: 8
  output :wr_weight_rsv_1, width: 8
  output :wr_weight_rsv_2, width: 8
  input :idle

  wire :nvdla_mcif_cfg_outstanding_cnt_0_out, width: 32
  wire :nvdla_mcif_cfg_rd_weight_0_0_out, width: 32
  wire :nvdla_mcif_cfg_rd_weight_1_0_out, width: 32
  wire :nvdla_mcif_cfg_rd_weight_2_0_out, width: 32
  wire :nvdla_mcif_cfg_wr_weight_0_0_out, width: 32
  wire :nvdla_mcif_cfg_wr_weight_1_0_out, width: 32
  wire :nvdla_mcif_status_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_mcif_cfg_outstanding_cnt_0_wren
  wire :nvdla_mcif_cfg_rd_weight_0_0_wren
  wire :nvdla_mcif_cfg_rd_weight_1_0_wren
  wire :nvdla_mcif_cfg_rd_weight_2_0_wren
  wire :nvdla_mcif_cfg_wr_weight_0_0_wren
  wire :nvdla_mcif_cfg_wr_weight_1_0_wren
  wire :nvdla_mcif_status_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_os_cnt: 255, wr_os_cnt: 255, rd_weight_bdma: 1, rd_weight_cdp: 1, rd_weight_pdp: 1, rd_weight_sdp: 1, rd_weight_cdma_dat: 1, rd_weight_sdp_b: 1, rd_weight_sdp_e: 1, rd_weight_sdp_n: 1, rd_weight_cdma_wt: 1, rd_weight_rbk: 1, rd_weight_rsv_0: 1, rd_weight_rsv_1: 1, wr_weight_bdma: 1, wr_weight_cdp: 1, wr_weight_pdp: 1, wr_weight_sdp: 1, wr_weight_rbk: 1, wr_weight_rsv_0: 1, wr_weight_rsv_1: 1, wr_weight_rsv_2: 1 } do
    rd_os_cnt <= mux(nvdla_mcif_cfg_outstanding_cnt_0_wren, reg_wr_data[7..0], rd_os_cnt)
    wr_os_cnt <= mux(nvdla_mcif_cfg_outstanding_cnt_0_wren, reg_wr_data[15..8], wr_os_cnt)
    rd_weight_bdma <= mux(nvdla_mcif_cfg_rd_weight_0_0_wren, reg_wr_data[7..0], rd_weight_bdma)
    rd_weight_cdp <= mux(nvdla_mcif_cfg_rd_weight_0_0_wren, reg_wr_data[31..24], rd_weight_cdp)
    rd_weight_pdp <= mux(nvdla_mcif_cfg_rd_weight_0_0_wren, reg_wr_data[23..16], rd_weight_pdp)
    rd_weight_sdp <= mux(nvdla_mcif_cfg_rd_weight_0_0_wren, reg_wr_data[15..8], rd_weight_sdp)
    rd_weight_cdma_dat <= mux(nvdla_mcif_cfg_rd_weight_1_0_wren, reg_wr_data[31..24], rd_weight_cdma_dat)
    rd_weight_sdp_b <= mux(nvdla_mcif_cfg_rd_weight_1_0_wren, reg_wr_data[7..0], rd_weight_sdp_b)
    rd_weight_sdp_e <= mux(nvdla_mcif_cfg_rd_weight_1_0_wren, reg_wr_data[23..16], rd_weight_sdp_e)
    rd_weight_sdp_n <= mux(nvdla_mcif_cfg_rd_weight_1_0_wren, reg_wr_data[15..8], rd_weight_sdp_n)
    rd_weight_cdma_wt <= mux(nvdla_mcif_cfg_rd_weight_2_0_wren, reg_wr_data[7..0], rd_weight_cdma_wt)
    rd_weight_rbk <= mux(nvdla_mcif_cfg_rd_weight_2_0_wren, reg_wr_data[15..8], rd_weight_rbk)
    rd_weight_rsv_0 <= mux(nvdla_mcif_cfg_rd_weight_2_0_wren, reg_wr_data[31..24], rd_weight_rsv_0)
    rd_weight_rsv_1 <= mux(nvdla_mcif_cfg_rd_weight_2_0_wren, reg_wr_data[23..16], rd_weight_rsv_1)
    wr_weight_bdma <= mux(nvdla_mcif_cfg_wr_weight_0_0_wren, reg_wr_data[7..0], wr_weight_bdma)
    wr_weight_cdp <= mux(nvdla_mcif_cfg_wr_weight_0_0_wren, reg_wr_data[31..24], wr_weight_cdp)
    wr_weight_pdp <= mux(nvdla_mcif_cfg_wr_weight_0_0_wren, reg_wr_data[23..16], wr_weight_pdp)
    wr_weight_sdp <= mux(nvdla_mcif_cfg_wr_weight_0_0_wren, reg_wr_data[15..8], wr_weight_sdp)
    wr_weight_rbk <= mux(nvdla_mcif_cfg_wr_weight_1_0_wren, reg_wr_data[7..0], wr_weight_rbk)
    wr_weight_rsv_0 <= mux(nvdla_mcif_cfg_wr_weight_1_0_wren, reg_wr_data[31..24], wr_weight_rsv_0)
    wr_weight_rsv_1 <= mux(nvdla_mcif_cfg_wr_weight_1_0_wren, reg_wr_data[23..16], wr_weight_rsv_1)
    wr_weight_rsv_2 <= mux(nvdla_mcif_cfg_wr_weight_1_0_wren, reg_wr_data[15..8], wr_weight_rsv_2)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_mcif_cfg_outstanding_cnt_0_wren <= ((reg_offset_wr == lit(20, width: 32)) & reg_wr_en)
    nvdla_mcif_cfg_rd_weight_0_0_wren <= ((reg_offset_wr == lit(0, width: 32)) & reg_wr_en)
    nvdla_mcif_cfg_rd_weight_1_0_wren <= ((reg_offset_wr == lit(4, width: 32)) & reg_wr_en)
    nvdla_mcif_cfg_rd_weight_2_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_mcif_cfg_wr_weight_0_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_mcif_cfg_wr_weight_1_0_wren <= ((reg_offset_wr == lit(16, width: 32)) & reg_wr_en)
    nvdla_mcif_status_0_wren <= ((reg_offset_wr == lit(24, width: 32)) & reg_wr_en)
    nvdla_mcif_cfg_outstanding_cnt_0_out <= cat(lit(0, width: 16), wr_os_cnt, rd_os_cnt)
    nvdla_mcif_cfg_rd_weight_0_0_out <= cat(rd_weight_cdp, rd_weight_pdp, rd_weight_sdp, rd_weight_bdma)
    nvdla_mcif_cfg_rd_weight_1_0_out <= cat(rd_weight_cdma_dat, rd_weight_sdp_e, rd_weight_sdp_n, rd_weight_sdp_b)
    nvdla_mcif_cfg_rd_weight_2_0_out <= cat(rd_weight_rsv_0, rd_weight_rsv_1, rd_weight_rbk, rd_weight_cdma_wt)
    nvdla_mcif_cfg_wr_weight_0_0_out <= cat(wr_weight_cdp, wr_weight_pdp, wr_weight_sdp, wr_weight_bdma)
    nvdla_mcif_cfg_wr_weight_1_0_out <= cat(wr_weight_rsv_0, wr_weight_rsv_1, wr_weight_rsv_2, wr_weight_rbk)
    nvdla_mcif_status_0_out <= cat(lit(0, width: 23), idle, lit(0, width: 8))
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      20 => nvdla_mcif_cfg_outstanding_cnt_0_out,
      0 => nvdla_mcif_cfg_rd_weight_0_0_out,
      4 => nvdla_mcif_cfg_rd_weight_1_0_out,
      8 => nvdla_mcif_cfg_rd_weight_2_0_out,
      12 => nvdla_mcif_cfg_wr_weight_0_0_out,
      16 => nvdla_mcif_cfg_wr_weight_1_0_out,
      24 => nvdla_mcif_status_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
