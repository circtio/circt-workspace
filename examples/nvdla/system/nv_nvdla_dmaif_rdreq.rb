# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_DMAIF_rdreq.v:2 (fixed configuration)
class NvNvdlaDmaifRdreq < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_DMAIF_rdreq"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :reg2dp_src_ram_type
  output :mcif_rd_req_pd, width: 47
  output :mcif_rd_req_valid
  input :mcif_rd_req_ready
  input :dmaif_rd_req_pd, width: 47
  input :dmaif_rd_req_vld
  output :dmaif_rd_req_rdy

  wire :mc_dma_rd_req_vld
  wire :mc_dma_rd_req_rdy
  wire :mc_rd_req_rdyi
  wire :dma_rd_req_ram_type
  wire :rd_req_rdyi
  wire :mc_dma_rd_req_rdy_f
  wire :skid_flop_mc_dma_rd_req_rdy_f
  wire :skid_flop_mc_dma_rd_req_vld
  wire :skid_flop_dmaif_rd_req_pd, width: 47
  wire :pipe_skid_mc_dma_rd_req_vld
  wire :pipe_skid_dmaif_rd_req_pd, width: 47
  wire :skid_mc_dma_rd_req_vld
  wire :skid_dmaif_rd_req_pd, width: 47
  wire :skid_mc_dma_rd_req_rdy_f
  wire :pipe_skid_mc_dma_rd_req_rdy_f

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mc_dma_rd_req_rdy_f: 1, skid_flop_mc_dma_rd_req_rdy_f: 1 } do
    mc_dma_rd_req_rdy_f <= skid_mc_dma_rd_req_rdy_f
    skid_flop_mc_dma_rd_req_rdy_f <= skid_mc_dma_rd_req_rdy_f
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_mc_dma_rd_req_vld: 0 } do
    skid_flop_mc_dma_rd_req_vld <= mux(skid_flop_mc_dma_rd_req_rdy_f, mc_dma_rd_req_vld, skid_flop_mc_dma_rd_req_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_dmaif_rd_req_pd <= mux((skid_flop_mc_dma_rd_req_rdy_f & mc_dma_rd_req_vld), dmaif_rd_req_pd, skid_flop_dmaif_rd_req_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_mc_dma_rd_req_vld: 0 } do
    pipe_skid_mc_dma_rd_req_vld <= mux(skid_mc_dma_rd_req_rdy_f, skid_mc_dma_rd_req_vld, pipe_skid_mc_dma_rd_req_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_dmaif_rd_req_pd <= mux((skid_mc_dma_rd_req_rdy_f & skid_mc_dma_rd_req_vld), skid_dmaif_rd_req_pd, pipe_skid_dmaif_rd_req_pd)
  end

  behavior do
    dma_rd_req_ram_type <= reg2dp_src_ram_type
    mc_dma_rd_req_vld <= (dmaif_rd_req_vld & (dma_rd_req_ram_type == lit(1, width: 1)))
    mc_rd_req_rdyi <= (mc_dma_rd_req_rdy & (dma_rd_req_ram_type == lit(1, width: 1)))
    dmaif_rd_req_rdy <= rd_req_rdyi
    skid_mc_dma_rd_req_vld <= mux(skid_flop_mc_dma_rd_req_rdy_f, mc_dma_rd_req_vld, skid_flop_mc_dma_rd_req_vld)
    skid_dmaif_rd_req_pd <= mux(skid_flop_mc_dma_rd_req_rdy_f, dmaif_rd_req_pd, skid_flop_dmaif_rd_req_pd)
    skid_mc_dma_rd_req_rdy_f <= (pipe_skid_mc_dma_rd_req_rdy_f | (~pipe_skid_mc_dma_rd_req_vld))
    pipe_skid_mc_dma_rd_req_rdy_f <= mcif_rd_req_ready
    mcif_rd_req_valid <= pipe_skid_mc_dma_rd_req_vld
    mcif_rd_req_pd <= pipe_skid_dmaif_rd_req_pd
    mc_dma_rd_req_rdy <= mc_dma_rd_req_rdy_f
    rd_req_rdyi <= mc_rd_req_rdyi
  end
end
