# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_DMAIF_rdrsp.v:2 (fixed configuration)
class NvNvdlaDmaifRdrsp < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_DMAIF_rdrsp"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :mcif_rd_rsp_pd, width: 65
  input :mcif_rd_rsp_valid
  output :mcif_rd_rsp_ready
  output :dmaif_rd_rsp_pd, width: 65
  output :dmaif_rd_rsp_pvld
  input :dmaif_rd_rsp_prdy

  wire :dma_rd_rsp_rdy
  wire :dma_rd_rsp_vld
  wire :dma_rd_rsp_pd, width: 65
  wire :skid_flop_mcif_rd_rsp_ready
  wire :skid_flop_mcif_rd_rsp_valid
  wire :skid_flop_mcif_rd_rsp_pd, width: 65
  wire :pipe_skid_mcif_rd_rsp_valid
  wire :pipe_skid_mcif_rd_rsp_pd, width: 65
  wire :skid_mcif_rd_rsp_valid
  wire :skid_mcif_rd_rsp_pd, width: 65
  wire :skid_mcif_rd_rsp_ready
  wire :pipe_skid_mcif_rd_rsp_ready
  wire :mcif_rd_rsp_valid_d0
  wire :mcif_rd_rsp_pd_d0, width: 65
  wire :dma_rd_rsp_rdy_f
  wire :skid_flop_dma_rd_rsp_rdy_f
  wire :skid_flop_dma_rd_rsp_vld
  wire :skid_flop_dma_rd_rsp_pd, width: 65
  wire :pipe_skid_dma_rd_rsp_vld
  wire :pipe_skid_dma_rd_rsp_pd, width: 65
  wire :skid_dma_rd_rsp_vld
  wire :skid_dma_rd_rsp_pd, width: 65
  wire :skid_dma_rd_rsp_rdy_f
  wire :pipe_skid_dma_rd_rsp_rdy_f

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mcif_rd_rsp_ready: 1, skid_flop_mcif_rd_rsp_ready: 1 } do
    mcif_rd_rsp_ready <= skid_mcif_rd_rsp_ready
    skid_flop_mcif_rd_rsp_ready <= skid_mcif_rd_rsp_ready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_mcif_rd_rsp_valid: 0 } do
    skid_flop_mcif_rd_rsp_valid <= mux(skid_flop_mcif_rd_rsp_ready, mcif_rd_rsp_valid, skid_flop_mcif_rd_rsp_valid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_mcif_rd_rsp_pd <= mux((skid_flop_mcif_rd_rsp_ready & mcif_rd_rsp_valid), mcif_rd_rsp_pd, skid_flop_mcif_rd_rsp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_mcif_rd_rsp_valid: 0 } do
    pipe_skid_mcif_rd_rsp_valid <= mux(skid_mcif_rd_rsp_ready, skid_mcif_rd_rsp_valid, pipe_skid_mcif_rd_rsp_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_mcif_rd_rsp_pd <= mux((skid_mcif_rd_rsp_ready & skid_mcif_rd_rsp_valid), skid_mcif_rd_rsp_pd, pipe_skid_mcif_rd_rsp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dma_rd_rsp_rdy_f: 1, skid_flop_dma_rd_rsp_rdy_f: 1 } do
    dma_rd_rsp_rdy_f <= skid_dma_rd_rsp_rdy_f
    skid_flop_dma_rd_rsp_rdy_f <= skid_dma_rd_rsp_rdy_f
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_dma_rd_rsp_vld: 0 } do
    skid_flop_dma_rd_rsp_vld <= mux(skid_flop_dma_rd_rsp_rdy_f, dma_rd_rsp_vld, skid_flop_dma_rd_rsp_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_dma_rd_rsp_pd <= mux((skid_flop_dma_rd_rsp_rdy_f & dma_rd_rsp_vld), dma_rd_rsp_pd, skid_flop_dma_rd_rsp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_dma_rd_rsp_vld: 0 } do
    pipe_skid_dma_rd_rsp_vld <= mux(skid_dma_rd_rsp_rdy_f, skid_dma_rd_rsp_vld, pipe_skid_dma_rd_rsp_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_dma_rd_rsp_pd <= mux((skid_dma_rd_rsp_rdy_f & skid_dma_rd_rsp_vld), skid_dma_rd_rsp_pd, pipe_skid_dma_rd_rsp_pd)
  end

  behavior do
    skid_mcif_rd_rsp_valid <= mux(skid_flop_mcif_rd_rsp_ready, mcif_rd_rsp_valid, skid_flop_mcif_rd_rsp_valid)
    skid_mcif_rd_rsp_pd <= mux(skid_flop_mcif_rd_rsp_ready, mcif_rd_rsp_pd, skid_flop_mcif_rd_rsp_pd)
    skid_mcif_rd_rsp_ready <= (pipe_skid_mcif_rd_rsp_ready | (~pipe_skid_mcif_rd_rsp_valid))
    pipe_skid_mcif_rd_rsp_ready <= dma_rd_rsp_rdy
    mcif_rd_rsp_valid_d0 <= pipe_skid_mcif_rd_rsp_valid
    mcif_rd_rsp_pd_d0 <= pipe_skid_mcif_rd_rsp_pd
    dma_rd_rsp_vld <= mcif_rd_rsp_valid_d0
    dma_rd_rsp_pd <= (mcif_rd_rsp_valid_d0.replicate(65) & mcif_rd_rsp_pd_d0)
    skid_dma_rd_rsp_vld <= mux(skid_flop_dma_rd_rsp_rdy_f, dma_rd_rsp_vld, skid_flop_dma_rd_rsp_vld)
    skid_dma_rd_rsp_pd <= mux(skid_flop_dma_rd_rsp_rdy_f, dma_rd_rsp_pd, skid_flop_dma_rd_rsp_pd)
    skid_dma_rd_rsp_rdy_f <= (pipe_skid_dma_rd_rsp_rdy_f | (~pipe_skid_dma_rd_rsp_vld))
    pipe_skid_dma_rd_rsp_rdy_f <= dmaif_rd_rsp_prdy
    dmaif_rd_rsp_pvld <= pipe_skid_dma_rd_rsp_vld
    dmaif_rd_rsp_pd <= pipe_skid_dma_rd_rsp_pd
    dma_rd_rsp_rdy <= dma_rd_rsp_rdy_f
  end
end
