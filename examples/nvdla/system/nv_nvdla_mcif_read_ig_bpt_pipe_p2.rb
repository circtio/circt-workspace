# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_READ_IG_bpt.v:290 (fixed configuration)
class NvNvdlaMcifReadIgBptPipeP2 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_READ_IG_BPT_pipe_p2"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :in_pd_p, width: 47
  input :in_vld_p
  output :in_rdy_p
  output :in_pd, width: 47
  output :in_vld
  input :in_rdy

  wire :skid_flop_in_rdy_p
  wire :skid_flop_in_vld_p
  wire :skid_flop_in_pd_p, width: 47
  wire :pipe_skid_in_vld_p
  wire :pipe_skid_in_pd_p, width: 47
  wire :skid_in_vld_p
  wire :skid_in_pd_p, width: 47
  wire :skid_in_rdy_p
  wire :pipe_skid_in_rdy_p

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rdy_p: 1, skid_flop_in_rdy_p: 1 } do
    in_rdy_p <= skid_in_rdy_p
    skid_flop_in_rdy_p <= skid_in_rdy_p
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_in_vld_p: 0 } do
    skid_flop_in_vld_p <= mux(skid_flop_in_rdy_p, in_vld_p, skid_flop_in_vld_p)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_in_pd_p <= mux((skid_flop_in_rdy_p & in_vld_p), in_pd_p, skid_flop_in_pd_p)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_in_vld_p: 0 } do
    pipe_skid_in_vld_p <= mux(skid_in_rdy_p, skid_in_vld_p, pipe_skid_in_vld_p)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_in_pd_p <= mux((skid_in_rdy_p & skid_in_vld_p), skid_in_pd_p, pipe_skid_in_pd_p)
  end

  behavior do
    skid_in_vld_p <= mux(skid_flop_in_rdy_p, in_vld_p, skid_flop_in_vld_p)
    skid_in_pd_p <= mux(skid_flop_in_rdy_p, in_pd_p, skid_flop_in_pd_p)
    skid_in_rdy_p <= (pipe_skid_in_rdy_p | (~pipe_skid_in_vld_p))
    pipe_skid_in_rdy_p <= in_rdy
    in_vld <= pipe_skid_in_vld_p
    in_pd <= pipe_skid_in_pd_p
  end
end
