# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_READ_IG_arb.v:379 (fixed configuration)
class NvNvdlaMcifReadIgArbPipeOut < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_READ_IG_ARB_pipe_out"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :arb_out_pd, width: 43
  input :arb_out_vld
  output :arb_out_rdy
  output :arb2spt_req_pd, width: 43
  output :arb2spt_req_valid
  input :arb2spt_req_ready

  wire :skid_flop_arb_out_rdy
  wire :skid_flop_arb_out_vld
  wire :skid_flop_arb_out_pd, width: 43
  wire :pipe_skid_arb_out_vld
  wire :pipe_skid_arb_out_pd, width: 43
  wire :skid_arb_out_vld
  wire :skid_arb_out_pd, width: 43
  wire :skid_arb_out_rdy
  wire :pipe_skid_arb_out_rdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { arb_out_rdy: 1, skid_flop_arb_out_rdy: 1 } do
    arb_out_rdy <= skid_arb_out_rdy
    skid_flop_arb_out_rdy <= skid_arb_out_rdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_arb_out_vld: 0 } do
    skid_flop_arb_out_vld <= mux(skid_flop_arb_out_rdy, arb_out_vld, skid_flop_arb_out_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_arb_out_pd <= mux((skid_flop_arb_out_rdy & arb_out_vld), arb_out_pd, skid_flop_arb_out_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_arb_out_vld: 0 } do
    pipe_skid_arb_out_vld <= mux(skid_arb_out_rdy, skid_arb_out_vld, pipe_skid_arb_out_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_arb_out_pd <= mux((skid_arb_out_rdy & skid_arb_out_vld), skid_arb_out_pd, pipe_skid_arb_out_pd)
  end

  behavior do
    skid_arb_out_vld <= mux(skid_flop_arb_out_rdy, arb_out_vld, skid_flop_arb_out_vld)
    skid_arb_out_pd <= mux(skid_flop_arb_out_rdy, arb_out_pd, skid_flop_arb_out_pd)
    skid_arb_out_rdy <= (pipe_skid_arb_out_rdy | (~pipe_skid_arb_out_vld))
    pipe_skid_arb_out_rdy <= arb2spt_req_ready
    arb2spt_req_valid <= pipe_skid_arb_out_vld
    arb2spt_req_pd <= pipe_skid_arb_out_pd
  end
end
