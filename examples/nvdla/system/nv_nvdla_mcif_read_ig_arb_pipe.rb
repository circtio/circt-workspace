# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_READ_IG_arb.v:304 (fixed configuration)
class NvNvdlaMcifReadIgArbPipe < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_READ_IG_ARB_pipe"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :bpt2arb_req_pd, width: 43
  input :bpt2arb_req_valid
  output :bpt2arb_req_ready
  output :arb_src_pd, width: 43
  output :arb_src_vld
  input :arb_src_rdy

  wire :skid_flop_bpt2arb_req_ready
  wire :skid_flop_bpt2arb_req_valid
  wire :skid_flop_bpt2arb_req_pd, width: 43
  wire :pipe_skid_bpt2arb_req_valid
  wire :pipe_skid_bpt2arb_req_pd, width: 43
  wire :skid_bpt2arb_req_valid
  wire :skid_bpt2arb_req_pd, width: 43
  wire :skid_bpt2arb_req_ready
  wire :pipe_skid_bpt2arb_req_ready

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { bpt2arb_req_ready: 1, skid_flop_bpt2arb_req_ready: 1 } do
    bpt2arb_req_ready <= skid_bpt2arb_req_ready
    skid_flop_bpt2arb_req_ready <= skid_bpt2arb_req_ready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_bpt2arb_req_valid: 0 } do
    skid_flop_bpt2arb_req_valid <= mux(skid_flop_bpt2arb_req_ready, bpt2arb_req_valid, skid_flop_bpt2arb_req_valid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_bpt2arb_req_pd <= mux((skid_flop_bpt2arb_req_ready & bpt2arb_req_valid), bpt2arb_req_pd, skid_flop_bpt2arb_req_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_bpt2arb_req_valid: 0 } do
    pipe_skid_bpt2arb_req_valid <= mux(skid_bpt2arb_req_ready, skid_bpt2arb_req_valid, pipe_skid_bpt2arb_req_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_bpt2arb_req_pd <= mux((skid_bpt2arb_req_ready & skid_bpt2arb_req_valid), skid_bpt2arb_req_pd, pipe_skid_bpt2arb_req_pd)
  end

  behavior do
    skid_bpt2arb_req_valid <= mux(skid_flop_bpt2arb_req_ready, bpt2arb_req_valid, skid_flop_bpt2arb_req_valid)
    skid_bpt2arb_req_pd <= mux(skid_flop_bpt2arb_req_ready, bpt2arb_req_pd, skid_flop_bpt2arb_req_pd)
    skid_bpt2arb_req_ready <= (pipe_skid_bpt2arb_req_ready | (~pipe_skid_bpt2arb_req_valid))
    pipe_skid_bpt2arb_req_ready <= arb_src_rdy
    arb_src_vld <= pipe_skid_bpt2arb_req_valid
    arb_src_pd <= pipe_skid_bpt2arb_req_pd
  end
end
