# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_bpt.v:440 (fixed configuration)
class NvNvdlaMcifWriteIgBptDfifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_BPT_dfifo"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :dfifo_wr_prdy
  input :dfifo_wr_pvld
  input :dfifo_wr_pd, width: 64
  input :dfifo_rd_prdy
  output :dfifo_rd_pvld
  output :dfifo_rd_pd, width: 64

  wire :skid_flop_dfifo_wr_prdy
  wire :skid_flop_dfifo_wr_pvld
  wire :skid_flop_dfifo_wr_pd, width: 64
  wire :pipe_skid_dfifo_wr_pvld
  wire :pipe_skid_dfifo_wr_pd, width: 64
  wire :skid_dfifo_wr_pvld
  wire :skid_dfifo_wr_pd, width: 64
  wire :skid_dfifo_wr_prdy
  wire :pipe_skid_dfifo_wr_prdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dfifo_wr_prdy: 1, skid_flop_dfifo_wr_prdy: 1 } do
    dfifo_wr_prdy <= skid_dfifo_wr_prdy
    skid_flop_dfifo_wr_prdy <= skid_dfifo_wr_prdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_dfifo_wr_pvld: 0 } do
    skid_flop_dfifo_wr_pvld <= mux(skid_flop_dfifo_wr_prdy, dfifo_wr_pvld, skid_flop_dfifo_wr_pvld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_dfifo_wr_pd <= mux((skid_flop_dfifo_wr_prdy & dfifo_wr_pvld), dfifo_wr_pd, skid_flop_dfifo_wr_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_dfifo_wr_pvld: 0 } do
    pipe_skid_dfifo_wr_pvld <= mux(skid_dfifo_wr_prdy, skid_dfifo_wr_pvld, pipe_skid_dfifo_wr_pvld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_dfifo_wr_pd <= mux((skid_dfifo_wr_prdy & skid_dfifo_wr_pvld), skid_dfifo_wr_pd, pipe_skid_dfifo_wr_pd)
  end

  behavior do
    skid_dfifo_wr_pvld <= mux(skid_flop_dfifo_wr_prdy, dfifo_wr_pvld, skid_flop_dfifo_wr_pvld)
    skid_dfifo_wr_pd <= mux(skid_flop_dfifo_wr_prdy, dfifo_wr_pd, skid_flop_dfifo_wr_pd)
    skid_dfifo_wr_prdy <= (pipe_skid_dfifo_wr_prdy | (~pipe_skid_dfifo_wr_pvld))
    pipe_skid_dfifo_wr_prdy <= dfifo_rd_prdy
    dfifo_rd_pvld <= pipe_skid_dfifo_wr_pvld
    dfifo_rd_pd <= pipe_skid_dfifo_wr_pd
  end
end
