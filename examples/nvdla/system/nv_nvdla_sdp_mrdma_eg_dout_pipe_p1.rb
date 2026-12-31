# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_MRDMA_EG_dout.v:432 (fixed configuration)
class NvNvdlaSdpMrdmaEgDoutPipeP1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_MRDMA_EG_DOUT_pipe_p1"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dat_pd, width: 258
  input :dat_vld
  output :dat_rdy
  output :sdp_mrdma2cmux_pd, width: 258
  output :sdp_mrdma2cmux_valid
  input :sdp_mrdma2cmux_ready

  wire :skid_flop_dat_rdy
  wire :skid_flop_dat_vld
  wire :skid_flop_dat_pd, width: 258
  wire :pipe_skid_dat_vld
  wire :pipe_skid_dat_pd, width: 258
  wire :skid_dat_vld
  wire :skid_dat_pd, width: 258
  wire :skid_dat_rdy
  wire :pipe_skid_dat_rdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_rdy: 1, skid_flop_dat_rdy: 1 } do
    dat_rdy <= skid_dat_rdy
    skid_flop_dat_rdy <= skid_dat_rdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_dat_vld: 0 } do
    skid_flop_dat_vld <= mux(skid_flop_dat_rdy, dat_vld, skid_flop_dat_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_dat_pd <= mux((skid_flop_dat_rdy & dat_vld), dat_pd, skid_flop_dat_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_dat_vld: 0 } do
    pipe_skid_dat_vld <= mux(skid_dat_rdy, skid_dat_vld, pipe_skid_dat_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_dat_pd <= mux((skid_dat_rdy & skid_dat_vld), skid_dat_pd, pipe_skid_dat_pd)
  end

  behavior do
    skid_dat_vld <= mux(skid_flop_dat_rdy, dat_vld, skid_flop_dat_vld)
    skid_dat_pd <= mux(skid_flop_dat_rdy, dat_pd, skid_flop_dat_pd)
    skid_dat_rdy <= (pipe_skid_dat_rdy | (~pipe_skid_dat_vld))
    pipe_skid_dat_rdy <= sdp_mrdma2cmux_ready
    sdp_mrdma2cmux_valid <= pipe_skid_dat_vld
    sdp_mrdma2cmux_pd <= pipe_skid_dat_pd
  end
end
