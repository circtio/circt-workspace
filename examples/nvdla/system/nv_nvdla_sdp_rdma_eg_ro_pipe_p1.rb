# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_RDMA_EG_ro.v:348 (fixed configuration)
class NvNvdlaSdpRdmaEgRoPipeP1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_RDMA_EG_RO_pipe_p1"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :out_pd, width: 129
  input :out_vld
  output :out_rdy
  input :sdp_rdma2dp_ready
  output :sdp_rdma2dp_pd, width: 129
  output :sdp_rdma2dp_valid

  wire :skid_flop_out_rdy
  wire :skid_flop_out_vld
  wire :skid_flop_out_pd, width: 129
  wire :pipe_skid_out_vld
  wire :pipe_skid_out_pd, width: 129
  wire :skid_out_vld
  wire :skid_out_pd, width: 129
  wire :skid_out_rdy
  wire :pipe_skid_out_rdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_rdy: 1, skid_flop_out_rdy: 1 } do
    out_rdy <= skid_out_rdy
    skid_flop_out_rdy <= skid_out_rdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_out_vld: 0 } do
    skid_flop_out_vld <= mux(skid_flop_out_rdy, out_vld, skid_flop_out_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_out_pd <= mux((skid_flop_out_rdy & out_vld), out_pd, skid_flop_out_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_out_vld: 0 } do
    pipe_skid_out_vld <= mux(skid_out_rdy, skid_out_vld, pipe_skid_out_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_out_pd <= mux((skid_out_rdy & skid_out_vld), skid_out_pd, pipe_skid_out_pd)
  end

  behavior do
    skid_out_vld <= mux(skid_flop_out_rdy, out_vld, skid_flop_out_vld)
    skid_out_pd <= mux(skid_flop_out_rdy, out_pd, skid_flop_out_pd)
    skid_out_rdy <= (pipe_skid_out_rdy | (~pipe_skid_out_vld))
    pipe_skid_out_rdy <= sdp_rdma2dp_ready
    sdp_rdma2dp_valid <= pipe_skid_out_vld
    sdp_rdma2dp_pd <= pipe_skid_out_pd
  end
end
