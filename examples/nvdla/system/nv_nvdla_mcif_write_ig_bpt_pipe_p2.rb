# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_bpt.v:321 (fixed configuration)
class NvNvdlaMcifWriteIgBptPipeP2 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_BPT_pipe_p2"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :ipipe_pd_p, width: 66
  input :ipipe_rdy
  input :ipipe_vld_p
  output :ipipe_pd, width: 66
  output :ipipe_rdy_p
  output :ipipe_vld

  wire :skid_flop_ipipe_rdy_p
  wire :skid_flop_ipipe_vld_p
  wire :skid_flop_ipipe_pd_p, width: 66
  wire :pipe_skid_ipipe_vld_p
  wire :pipe_skid_ipipe_pd_p, width: 66
  wire :skid_ipipe_vld_p
  wire :skid_ipipe_pd_p, width: 66
  wire :skid_ipipe_rdy_p
  wire :pipe_skid_ipipe_rdy_p

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ipipe_rdy_p: 1, skid_flop_ipipe_rdy_p: 1 } do
    ipipe_rdy_p <= skid_ipipe_rdy_p
    skid_flop_ipipe_rdy_p <= skid_ipipe_rdy_p
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_ipipe_vld_p: 0 } do
    skid_flop_ipipe_vld_p <= mux(skid_flop_ipipe_rdy_p, ipipe_vld_p, skid_flop_ipipe_vld_p)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_ipipe_pd_p <= mux((skid_flop_ipipe_rdy_p & ipipe_vld_p), ipipe_pd_p, skid_flop_ipipe_pd_p)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_ipipe_vld_p: 0 } do
    pipe_skid_ipipe_vld_p <= mux(skid_ipipe_rdy_p, skid_ipipe_vld_p, pipe_skid_ipipe_vld_p)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_ipipe_pd_p <= mux((skid_ipipe_rdy_p & skid_ipipe_vld_p), skid_ipipe_pd_p, pipe_skid_ipipe_pd_p)
  end

  behavior do
    skid_ipipe_vld_p <= mux(skid_flop_ipipe_rdy_p, ipipe_vld_p, skid_flop_ipipe_vld_p)
    skid_ipipe_pd_p <= mux(skid_flop_ipipe_rdy_p, ipipe_pd_p, skid_flop_ipipe_pd_p)
    skid_ipipe_rdy_p <= (pipe_skid_ipipe_rdy_p | (~pipe_skid_ipipe_vld_p))
    pipe_skid_ipipe_rdy_p <= ipipe_rdy
    ipipe_vld <= pipe_skid_ipipe_vld_p
    ipipe_pd <= pipe_skid_ipipe_pd_p
  end
end
