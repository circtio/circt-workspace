# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_MRDMA_EG_din.v:186 (fixed configuration)
class NvNvdlaSdpMrdmaEgPfifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_MRDMA_EG_pfifo"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :pfifo_wr_prdy
  input :pfifo_wr_pvld
  input :pfifo_wr_pd, width: 64
  input :pfifo_rd_prdy
  output :pfifo_rd_pvld
  output :pfifo_rd_pd, width: 64

  wire :skid_flop_pfifo_wr_prdy
  wire :skid_flop_pfifo_wr_pvld
  wire :skid_flop_pfifo_wr_pd, width: 64
  wire :pipe_skid_pfifo_wr_pvld
  wire :pipe_skid_pfifo_wr_pd, width: 64
  wire :skid_pfifo_wr_pvld
  wire :skid_pfifo_wr_pd, width: 64
  wire :skid_pfifo_wr_prdy
  wire :pipe_skid_pfifo_wr_prdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pfifo_wr_prdy: 1, skid_flop_pfifo_wr_prdy: 1 } do
    pfifo_wr_prdy <= skid_pfifo_wr_prdy
    skid_flop_pfifo_wr_prdy <= skid_pfifo_wr_prdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_pfifo_wr_pvld: 0 } do
    skid_flop_pfifo_wr_pvld <= mux(skid_flop_pfifo_wr_prdy, pfifo_wr_pvld, skid_flop_pfifo_wr_pvld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_pfifo_wr_pd <= mux((skid_flop_pfifo_wr_prdy & pfifo_wr_pvld), pfifo_wr_pd, skid_flop_pfifo_wr_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_pfifo_wr_pvld: 0 } do
    pipe_skid_pfifo_wr_pvld <= mux(skid_pfifo_wr_prdy, skid_pfifo_wr_pvld, pipe_skid_pfifo_wr_pvld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_pfifo_wr_pd <= mux((skid_pfifo_wr_prdy & skid_pfifo_wr_pvld), skid_pfifo_wr_pd, pipe_skid_pfifo_wr_pd)
  end

  behavior do
    skid_pfifo_wr_pvld <= mux(skid_flop_pfifo_wr_prdy, pfifo_wr_pvld, skid_flop_pfifo_wr_pvld)
    skid_pfifo_wr_pd <= mux(skid_flop_pfifo_wr_prdy, pfifo_wr_pd, skid_flop_pfifo_wr_pd)
    skid_pfifo_wr_prdy <= (pipe_skid_pfifo_wr_prdy | (~pipe_skid_pfifo_wr_pvld))
    pipe_skid_pfifo_wr_prdy <= pfifo_rd_prdy
    pfifo_rd_pvld <= pipe_skid_pfifo_wr_pvld
    pfifo_rd_pd <= pipe_skid_pfifo_wr_pd
  end
end
