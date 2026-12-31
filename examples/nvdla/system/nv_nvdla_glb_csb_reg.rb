# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/glb/NV_NVDLA_GLB_CSB_reg.v:2 (fixed configuration)
class NvNvdlaGlbCsbReg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_GLB_CSB_reg"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :bdma_done_mask0
  output :bdma_done_mask1
  output :cacc_done_mask0
  output :cacc_done_mask1
  output :cdma_dat_done_mask0
  output :cdma_dat_done_mask1
  output :cdma_wt_done_mask0
  output :cdma_wt_done_mask1
  output :cdp_done_mask0
  output :cdp_done_mask1
  output :pdp_done_mask0
  output :pdp_done_mask1
  output :rubik_done_mask0
  output :rubik_done_mask1
  output :sdp_done_mask0
  output :sdp_done_mask1
  output :sdp_done_set0_trigger
  output :sdp_done_status0_trigger
  input :bdma_done_set0
  input :bdma_done_set1
  input :cacc_done_set0
  input :cacc_done_set1
  input :cdma_dat_done_set0
  input :cdma_dat_done_set1
  input :cdma_wt_done_set0
  input :cdma_wt_done_set1
  input :cdp_done_set0
  input :cdp_done_set1
  input :pdp_done_set0
  input :pdp_done_set1
  input :rubik_done_set0
  input :rubik_done_set1
  input :sdp_done_set0
  input :sdp_done_set1
  input :bdma_done_status0
  input :bdma_done_status1
  input :cacc_done_status0
  input :cacc_done_status1
  input :cdma_dat_done_status0
  input :cdma_dat_done_status1
  input :cdma_wt_done_status0
  input :cdma_wt_done_status1
  input :cdp_done_status0
  input :cdp_done_status1
  input :pdp_done_status0
  input :pdp_done_status1
  input :rubik_done_status0
  input :rubik_done_status1
  input :sdp_done_status0
  input :sdp_done_status1

  wire :major, width: 8
  wire :minor, width: 16
  wire :nvdla_glb_s_intr_mask_0_out, width: 32
  wire :nvdla_glb_s_intr_set_0_out, width: 32
  wire :nvdla_glb_s_intr_status_0_out, width: 32
  wire :nvdla_glb_s_nvdla_hw_version_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_glb_s_intr_mask_0_wren
  wire :nvdla_glb_s_intr_set_0_wren
  wire :nvdla_glb_s_intr_status_0_wren
  wire :nvdla_glb_s_nvdla_hw_version_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bdma_done_mask0: 0, bdma_done_mask1: 0, cacc_done_mask0: 0, cacc_done_mask1: 0, cdma_dat_done_mask0: 0, cdma_dat_done_mask1: 0, cdma_wt_done_mask0: 0, cdma_wt_done_mask1: 0, cdp_done_mask0: 0, cdp_done_mask1: 0, pdp_done_mask0: 0, pdp_done_mask1: 0, rubik_done_mask0: 0, rubik_done_mask1: 0, sdp_done_mask0: 0, sdp_done_mask1: 0 } do
    bdma_done_mask0 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[6], bdma_done_mask0)
    bdma_done_mask1 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[7], bdma_done_mask1)
    cacc_done_mask0 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[20], cacc_done_mask0)
    cacc_done_mask1 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[21], cacc_done_mask1)
    cdma_dat_done_mask0 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[16], cdma_dat_done_mask0)
    cdma_dat_done_mask1 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[17], cdma_dat_done_mask1)
    cdma_wt_done_mask0 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[18], cdma_wt_done_mask0)
    cdma_wt_done_mask1 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[19], cdma_wt_done_mask1)
    cdp_done_mask0 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[2], cdp_done_mask0)
    cdp_done_mask1 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[3], cdp_done_mask1)
    pdp_done_mask0 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[4], pdp_done_mask0)
    pdp_done_mask1 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[5], pdp_done_mask1)
    rubik_done_mask0 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[8], rubik_done_mask0)
    rubik_done_mask1 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[9], rubik_done_mask1)
    sdp_done_mask0 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[0], sdp_done_mask0)
    sdp_done_mask1 <= mux(nvdla_glb_s_intr_mask_0_wren, reg_wr_data[1], sdp_done_mask1)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_glb_s_intr_mask_0_wren <= ((reg_offset_wr == lit(4, width: 32)) & reg_wr_en)
    nvdla_glb_s_intr_set_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_glb_s_intr_status_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_glb_s_nvdla_hw_version_0_wren <= ((reg_offset_wr == lit(0, width: 32)) & reg_wr_en)
    major <= lit(49, width: 8)
    minor <= lit(0x3030, width: 16)
    nvdla_glb_s_intr_mask_0_out <= cat(
      lit(0, width: 10), cacc_done_mask1, cacc_done_mask0, cdma_wt_done_mask1, cdma_wt_done_mask0,
      cdma_dat_done_mask1, cdma_dat_done_mask0, lit(0, width: 6), rubik_done_mask1, rubik_done_mask0,
      bdma_done_mask1, bdma_done_mask0, pdp_done_mask1, pdp_done_mask0, cdp_done_mask1,
      cdp_done_mask0, sdp_done_mask1, sdp_done_mask0
    )
    nvdla_glb_s_intr_set_0_out <= cat(
      lit(0, width: 10), cacc_done_set1, cacc_done_set0, cdma_wt_done_set1, cdma_wt_done_set0,
      cdma_dat_done_set1, cdma_dat_done_set0, lit(0, width: 6), rubik_done_set1, rubik_done_set0,
      bdma_done_set1, bdma_done_set0, pdp_done_set1, pdp_done_set0, cdp_done_set1, cdp_done_set0,
      sdp_done_set1, sdp_done_set0
    )
    nvdla_glb_s_intr_status_0_out <= cat(
      lit(0, width: 10), cacc_done_status1, cacc_done_status0, cdma_wt_done_status1,
      cdma_wt_done_status0, cdma_dat_done_status1, cdma_dat_done_status0, lit(0, width: 6),
      rubik_done_status1, rubik_done_status0, bdma_done_status1, bdma_done_status0, pdp_done_status1,
      pdp_done_status0, cdp_done_status1, cdp_done_status0, sdp_done_status1, sdp_done_status0
    )
    nvdla_glb_s_nvdla_hw_version_0_out <= cat(lit(0, width: 8), minor, major)
    sdp_done_set0_trigger <= nvdla_glb_s_intr_set_0_wren
    sdp_done_status0_trigger <= nvdla_glb_s_intr_status_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      4 => nvdla_glb_s_intr_mask_0_out,
      8 => nvdla_glb_s_intr_set_0_out,
      12 => nvdla_glb_s_intr_status_0_out,
      0 => nvdla_glb_s_nvdla_hw_version_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
