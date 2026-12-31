# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_core.v:788 (fixed configuration)
class NvNvdlaSdpCorePipeP11 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_CORE_pipe_p11"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :core2pdp_pd, width: 8
  input :core2pdp_vld
  input :sdp2pdp_ready
  output :core2pdp_rdy
  output :sdp2pdp_pd, width: 8
  output :sdp2pdp_valid

  wire :skid_flop_core2pdp_rdy
  wire :skid_flop_core2pdp_vld
  wire :skid_flop_core2pdp_pd, width: 8
  wire :pipe_skid_core2pdp_vld
  wire :pipe_skid_core2pdp_pd, width: 8
  wire :skid_core2pdp_vld
  wire :skid_core2pdp_pd, width: 8
  wire :skid_core2pdp_rdy
  wire :pipe_skid_core2pdp_rdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { core2pdp_rdy: 1, skid_flop_core2pdp_rdy: 1 } do
    core2pdp_rdy <= skid_core2pdp_rdy
    skid_flop_core2pdp_rdy <= skid_core2pdp_rdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_core2pdp_vld: 0 } do
    skid_flop_core2pdp_vld <= mux(skid_flop_core2pdp_rdy, core2pdp_vld, skid_flop_core2pdp_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_core2pdp_pd <= mux((skid_flop_core2pdp_rdy & core2pdp_vld), core2pdp_pd, skid_flop_core2pdp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_core2pdp_vld: 0 } do
    pipe_skid_core2pdp_vld <= mux(skid_core2pdp_rdy, skid_core2pdp_vld, pipe_skid_core2pdp_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_core2pdp_pd <= mux((skid_core2pdp_rdy & skid_core2pdp_vld), skid_core2pdp_pd, pipe_skid_core2pdp_pd)
  end

  behavior do
    skid_core2pdp_vld <= mux(skid_flop_core2pdp_rdy, core2pdp_vld, skid_flop_core2pdp_vld)
    skid_core2pdp_pd <= mux(skid_flop_core2pdp_rdy, core2pdp_pd, skid_flop_core2pdp_pd)
    skid_core2pdp_rdy <= (pipe_skid_core2pdp_rdy | (~pipe_skid_core2pdp_vld))
    pipe_skid_core2pdp_rdy <= sdp2pdp_ready
    sdp2pdp_valid <= pipe_skid_core2pdp_vld
    sdp2pdp_pd <= pipe_skid_core2pdp_pd
  end
end
