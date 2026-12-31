# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_READ_eg.v:434 (fixed configuration)
class NvNvdlaMcifReadEgOutPipe < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_READ_EG_OUT_pipe"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dma_pd, width: 65
  input :dma_vld
  output :dma_rdy
  input :mcif_rd_rsp_ready
  output :mcif_rd_rsp_pd, width: 65
  output :mcif_rd_rsp_valid

  wire :pipe_dma_vld
  wire :pipe_dma_pd, width: 65
  wire :pipe_dma_rdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_dma_vld: 0 } do
    pipe_dma_vld <= mux(dma_rdy, dma_vld, pipe_dma_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_dma_pd <= mux((dma_rdy & dma_vld), dma_pd, pipe_dma_pd)
  end

  behavior do
    dma_rdy <= (pipe_dma_rdy | (~pipe_dma_vld))
    pipe_dma_rdy <= mcif_rd_rsp_ready
    mcif_rd_rsp_valid <= pipe_dma_vld
    mcif_rd_rsp_pd <= pipe_dma_pd
  end
end
