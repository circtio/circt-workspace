# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_cmux.v:103 (fixed configuration)
class NvNvdlaSdpCmuxPipeP1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_CMUX_pipe_p1"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cacc2sdp_pd, width: 34
  input :cacc2sdp_valid
  output :cacc2sdp_ready
  input :cacc_rdy
  output :cacc_pd, width: 34
  output :cacc_vld

  wire :skid_flop_cacc2sdp_ready
  wire :skid_flop_cacc2sdp_valid
  wire :skid_flop_cacc2sdp_pd, width: 34
  wire :pipe_skid_cacc2sdp_valid
  wire :pipe_skid_cacc2sdp_pd, width: 34
  wire :skid_cacc2sdp_valid
  wire :skid_cacc2sdp_pd, width: 34
  wire :skid_cacc2sdp_ready
  wire :pipe_skid_cacc2sdp_ready

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cacc2sdp_ready: 1, skid_flop_cacc2sdp_ready: 1 } do
    cacc2sdp_ready <= skid_cacc2sdp_ready
    skid_flop_cacc2sdp_ready <= skid_cacc2sdp_ready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_cacc2sdp_valid: 0 } do
    skid_flop_cacc2sdp_valid <= mux(skid_flop_cacc2sdp_ready, cacc2sdp_valid, skid_flop_cacc2sdp_valid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_cacc2sdp_pd <= mux((skid_flop_cacc2sdp_ready & cacc2sdp_valid), cacc2sdp_pd, skid_flop_cacc2sdp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_cacc2sdp_valid: 0 } do
    pipe_skid_cacc2sdp_valid <= mux(skid_cacc2sdp_ready, skid_cacc2sdp_valid, pipe_skid_cacc2sdp_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_cacc2sdp_pd <= mux((skid_cacc2sdp_ready & skid_cacc2sdp_valid), skid_cacc2sdp_pd, pipe_skid_cacc2sdp_pd)
  end

  behavior do
    skid_cacc2sdp_valid <= mux(skid_flop_cacc2sdp_ready, cacc2sdp_valid, skid_flop_cacc2sdp_valid)
    skid_cacc2sdp_pd <= mux(skid_flop_cacc2sdp_ready, cacc2sdp_pd, skid_flop_cacc2sdp_pd)
    skid_cacc2sdp_ready <= (pipe_skid_cacc2sdp_ready | (~pipe_skid_cacc2sdp_valid))
    pipe_skid_cacc2sdp_ready <= cacc_rdy
    cacc_vld <= pipe_skid_cacc2sdp_valid
    cacc_pd <= pipe_skid_cacc2sdp_pd
  end
end
