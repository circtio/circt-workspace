# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_bpt.v:246 (fixed configuration)
class NvNvdlaMcifWriteIgBptPipeP1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_BPT_pipe_p1"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dma2bpt_req_pd, width: 66
  input :dma2bpt_req_valid
  input :ipipe_rdy_p
  output :dma2bpt_req_ready
  output :ipipe_pd_p, width: 66
  output :ipipe_vld_p

  wire :skid_flop_dma2bpt_req_ready
  wire :skid_flop_dma2bpt_req_valid
  wire :skid_flop_dma2bpt_req_pd, width: 66
  wire :pipe_skid_dma2bpt_req_valid
  wire :pipe_skid_dma2bpt_req_pd, width: 66
  wire :skid_dma2bpt_req_valid
  wire :skid_dma2bpt_req_pd, width: 66
  wire :skid_dma2bpt_req_ready
  wire :pipe_skid_dma2bpt_req_ready

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dma2bpt_req_ready: 1, skid_flop_dma2bpt_req_ready: 1 } do
    dma2bpt_req_ready <= skid_dma2bpt_req_ready
    skid_flop_dma2bpt_req_ready <= skid_dma2bpt_req_ready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_dma2bpt_req_valid: 0 } do
    skid_flop_dma2bpt_req_valid <= mux(skid_flop_dma2bpt_req_ready, dma2bpt_req_valid, skid_flop_dma2bpt_req_valid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_dma2bpt_req_pd <= mux((skid_flop_dma2bpt_req_ready & dma2bpt_req_valid), dma2bpt_req_pd, skid_flop_dma2bpt_req_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_dma2bpt_req_valid: 0 } do
    pipe_skid_dma2bpt_req_valid <= mux(skid_dma2bpt_req_ready, skid_dma2bpt_req_valid, pipe_skid_dma2bpt_req_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_dma2bpt_req_pd <= mux((skid_dma2bpt_req_ready & skid_dma2bpt_req_valid), skid_dma2bpt_req_pd, pipe_skid_dma2bpt_req_pd)
  end

  behavior do
    skid_dma2bpt_req_valid <= mux(skid_flop_dma2bpt_req_ready, dma2bpt_req_valid, skid_flop_dma2bpt_req_valid)
    skid_dma2bpt_req_pd <= mux(skid_flop_dma2bpt_req_ready, dma2bpt_req_pd, skid_flop_dma2bpt_req_pd)
    skid_dma2bpt_req_ready <= (pipe_skid_dma2bpt_req_ready | (~pipe_skid_dma2bpt_req_valid))
    pipe_skid_dma2bpt_req_ready <= ipipe_rdy_p
    ipipe_vld_p <= pipe_skid_dma2bpt_req_valid
    ipipe_pd_p <= pipe_skid_dma2bpt_req_pd
  end
end
