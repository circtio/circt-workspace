# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_cmux.v:178 (fixed configuration)
class NvNvdlaSdpCmuxPipeP2 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_CMUX_pipe_p2"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cmux2dp_pd, width: 32
  input :cmux2dp_pvld
  output :cmux2dp_prdy
  input :sdp_cmux2dp_ready
  output :sdp_cmux2dp_pd, width: 32
  output :sdp_cmux2dp_valid

  wire :skid_flop_cmux2dp_prdy
  wire :skid_flop_cmux2dp_pvld
  wire :skid_flop_cmux2dp_pd, width: 32
  wire :pipe_skid_cmux2dp_pvld
  wire :pipe_skid_cmux2dp_pd, width: 32
  wire :skid_cmux2dp_pvld
  wire :skid_cmux2dp_pd, width: 32
  wire :skid_cmux2dp_prdy
  wire :pipe_skid_cmux2dp_prdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmux2dp_prdy: 1, skid_flop_cmux2dp_prdy: 1 } do
    cmux2dp_prdy <= skid_cmux2dp_prdy
    skid_flop_cmux2dp_prdy <= skid_cmux2dp_prdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_cmux2dp_pvld: 0 } do
    skid_flop_cmux2dp_pvld <= mux(skid_flop_cmux2dp_prdy, cmux2dp_pvld, skid_flop_cmux2dp_pvld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_cmux2dp_pd <= mux((skid_flop_cmux2dp_prdy & cmux2dp_pvld), cmux2dp_pd, skid_flop_cmux2dp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_cmux2dp_pvld: 0 } do
    pipe_skid_cmux2dp_pvld <= mux(skid_cmux2dp_prdy, skid_cmux2dp_pvld, pipe_skid_cmux2dp_pvld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_cmux2dp_pd <= mux((skid_cmux2dp_prdy & skid_cmux2dp_pvld), skid_cmux2dp_pd, pipe_skid_cmux2dp_pd)
  end

  behavior do
    skid_cmux2dp_pvld <= mux(skid_flop_cmux2dp_prdy, cmux2dp_pvld, skid_flop_cmux2dp_pvld)
    skid_cmux2dp_pd <= mux(skid_flop_cmux2dp_prdy, cmux2dp_pd, skid_flop_cmux2dp_pd)
    skid_cmux2dp_prdy <= (pipe_skid_cmux2dp_prdy | (~pipe_skid_cmux2dp_pvld))
    pipe_skid_cmux2dp_prdy <= sdp_cmux2dp_ready
    sdp_cmux2dp_valid <= pipe_skid_cmux2dp_pvld
    sdp_cmux2dp_pd <= pipe_skid_cmux2dp_pd
  end
end
