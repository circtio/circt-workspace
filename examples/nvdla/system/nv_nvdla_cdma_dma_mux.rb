# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_dma_mux.v:2 (fixed configuration)
class NvNvdlaCdmaDmaMux < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_dma_mux"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dc_dat2mcif_rd_req_valid
  output :dc_dat2mcif_rd_req_ready
  input :dc_dat2mcif_rd_req_pd, width: 47
  input :img_dat2mcif_rd_req_valid
  output :img_dat2mcif_rd_req_ready
  input :img_dat2mcif_rd_req_pd, width: 47
  output :cdma_dat2mcif_rd_req_valid
  input :cdma_dat2mcif_rd_req_ready
  output :cdma_dat2mcif_rd_req_pd, width: 47
  input :mcif2cdma_dat_rd_rsp_valid
  output :mcif2cdma_dat_rd_rsp_ready
  input :mcif2cdma_dat_rd_rsp_pd, width: 65
  output :mcif2dc_dat_rd_rsp_valid
  input :mcif2dc_dat_rd_rsp_ready
  output :mcif2dc_dat_rd_rsp_pd, width: 65
  output :mcif2img_dat_rd_rsp_valid
  input :mcif2img_dat_rd_rsp_ready
  output :mcif2img_dat_rd_rsp_pd, width: 65

  wire :mc_sel_dc_w
  wire :mc_sel_img_w
  wire :req_mc_in_pd, width: 47
  wire :req_mc_in_pvld
  wire :req_mc_out_prdy
  wire :rsp_mc_in_pd, width: 65
  wire :rsp_mc_in_pvld
  wire :rsp_mc_out_prdy
  wire :mc_sel_dc
  wire :mc_sel_img
  wire :req_mc_in_prdy
  wire :skid_flop_req_mc_in_prdy
  wire :skid_flop_req_mc_in_pvld
  wire :skid_flop_req_mc_in_pd, width: 47
  wire :pipe_skid_req_mc_in_pvld
  wire :pipe_skid_req_mc_in_pd, width: 47
  wire :skid_req_mc_in_pvld
  wire :skid_req_mc_in_pd, width: 47
  wire :skid_req_mc_in_prdy
  wire :pipe_skid_req_mc_in_prdy
  wire :req_mc_out_pvld
  wire :req_mc_out_pd, width: 47
  wire :rsp_mc_in_prdy
  wire :skid_flop_rsp_mc_in_prdy
  wire :skid_flop_rsp_mc_in_pvld
  wire :skid_flop_rsp_mc_in_pd, width: 65
  wire :pipe_skid_rsp_mc_in_pvld
  wire :pipe_skid_rsp_mc_in_pd, width: 65
  wire :skid_rsp_mc_in_pvld
  wire :skid_rsp_mc_in_pd, width: 65
  wire :skid_rsp_mc_in_prdy
  wire :pipe_skid_rsp_mc_in_prdy
  wire :rsp_mc_out_pvld
  wire :rsp_mc_out_pd, width: 65

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_mc_in_prdy: 1, skid_flop_req_mc_in_prdy: 1 } do
    req_mc_in_prdy <= skid_req_mc_in_prdy
    skid_flop_req_mc_in_prdy <= skid_req_mc_in_prdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_req_mc_in_pvld: 0 } do
    skid_flop_req_mc_in_pvld <= mux(skid_flop_req_mc_in_prdy, req_mc_in_pvld, skid_flop_req_mc_in_pvld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_req_mc_in_pd <= mux((skid_flop_req_mc_in_prdy & req_mc_in_pvld), req_mc_in_pd, skid_flop_req_mc_in_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_req_mc_in_pvld: 0 } do
    pipe_skid_req_mc_in_pvld <= mux(skid_req_mc_in_prdy, skid_req_mc_in_pvld, pipe_skid_req_mc_in_pvld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_req_mc_in_pd <= mux((skid_req_mc_in_prdy & skid_req_mc_in_pvld), skid_req_mc_in_pd, pipe_skid_req_mc_in_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mc_sel_dc: 0 } do
    mc_sel_dc <= case_expr((req_mc_in_pvld & req_mc_in_prdy), {
      1 => mc_sel_dc_w,
      0 => mc_sel_dc
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mc_sel_img: 0 } do
    mc_sel_img <= case_expr((req_mc_in_pvld & req_mc_in_prdy), {
      1 => mc_sel_img_w,
      0 => mc_sel_img
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_mc_in_prdy: 1, skid_flop_rsp_mc_in_prdy: 1 } do
    rsp_mc_in_prdy <= skid_rsp_mc_in_prdy
    skid_flop_rsp_mc_in_prdy <= skid_rsp_mc_in_prdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_rsp_mc_in_pvld: 0 } do
    skid_flop_rsp_mc_in_pvld <= mux(skid_flop_rsp_mc_in_prdy, rsp_mc_in_pvld, skid_flop_rsp_mc_in_pvld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_rsp_mc_in_pd <= mux((skid_flop_rsp_mc_in_prdy & rsp_mc_in_pvld), rsp_mc_in_pd, skid_flop_rsp_mc_in_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_rsp_mc_in_pvld: 0 } do
    pipe_skid_rsp_mc_in_pvld <= mux(skid_rsp_mc_in_prdy, skid_rsp_mc_in_pvld, pipe_skid_rsp_mc_in_pvld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_rsp_mc_in_pd <= mux((skid_rsp_mc_in_prdy & skid_rsp_mc_in_pvld), skid_rsp_mc_in_pd, pipe_skid_rsp_mc_in_pd)
  end

  behavior do
    mc_sel_dc_w <= dc_dat2mcif_rd_req_valid
    mc_sel_img_w <= img_dat2mcif_rd_req_valid
    req_mc_in_pvld <= (dc_dat2mcif_rd_req_valid | img_dat2mcif_rd_req_valid)
    req_mc_in_pd <= ((mc_sel_dc_w.replicate(47) & dc_dat2mcif_rd_req_pd) | (mc_sel_img_w.replicate(47) & img_dat2mcif_rd_req_pd))
    skid_req_mc_in_pvld <= mux(skid_flop_req_mc_in_prdy, req_mc_in_pvld, skid_flop_req_mc_in_pvld)
    skid_req_mc_in_pd <= mux(skid_flop_req_mc_in_prdy, req_mc_in_pd, skid_flop_req_mc_in_pd)
    skid_req_mc_in_prdy <= (pipe_skid_req_mc_in_prdy | (~pipe_skid_req_mc_in_pvld))
    pipe_skid_req_mc_in_prdy <= req_mc_out_prdy
    req_mc_out_pvld <= pipe_skid_req_mc_in_pvld
    req_mc_out_pd <= pipe_skid_req_mc_in_pd
    dc_dat2mcif_rd_req_ready <= (req_mc_in_prdy & dc_dat2mcif_rd_req_valid)
    img_dat2mcif_rd_req_ready <= (req_mc_in_prdy & img_dat2mcif_rd_req_valid)
    cdma_dat2mcif_rd_req_valid <= req_mc_out_pvld
    cdma_dat2mcif_rd_req_pd <= req_mc_out_pd
    req_mc_out_prdy <= cdma_dat2mcif_rd_req_ready
    rsp_mc_in_pvld <= mcif2cdma_dat_rd_rsp_valid
    rsp_mc_in_pd <= mcif2cdma_dat_rd_rsp_pd
    skid_rsp_mc_in_pvld <= mux(skid_flop_rsp_mc_in_prdy, rsp_mc_in_pvld, skid_flop_rsp_mc_in_pvld)
    skid_rsp_mc_in_pd <= mux(skid_flop_rsp_mc_in_prdy, rsp_mc_in_pd, skid_flop_rsp_mc_in_pd)
    skid_rsp_mc_in_prdy <= (pipe_skid_rsp_mc_in_prdy | (~pipe_skid_rsp_mc_in_pvld))
    pipe_skid_rsp_mc_in_prdy <= rsp_mc_out_prdy
    rsp_mc_out_pvld <= pipe_skid_rsp_mc_in_pvld
    rsp_mc_out_pd <= pipe_skid_rsp_mc_in_pd
    mcif2cdma_dat_rd_rsp_ready <= rsp_mc_in_prdy
    mcif2dc_dat_rd_rsp_valid <= (rsp_mc_out_pvld & mc_sel_dc)
    mcif2img_dat_rd_rsp_valid <= (rsp_mc_out_pvld & mc_sel_img)
    mcif2dc_dat_rd_rsp_pd <= (mc_sel_dc.replicate(65) & rsp_mc_out_pd)
    mcif2img_dat_rd_rsp_pd <= (mc_sel_img.replicate(65) & rsp_mc_out_pd)
    rsp_mc_out_prdy <= ((mc_sel_dc & mcif2dc_dat_rd_rsp_ready) | (mc_sel_img & mcif2img_dat_rd_rsp_ready))
  end
end
