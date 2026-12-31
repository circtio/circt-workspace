# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_READ_eg.v:359 (fixed configuration)
class NvNvdlaMcifReadEgPipePr < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_READ_EG_pipe_pr"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :noc2mcif_axi_r_pd, width: 68
  input :noc2mcif_axi_r_rvalid
  output :noc2mcif_axi_r_rready
  output :ipipe_axi_pd, width: 68
  output :ipipe_axi_vld
  input :ipipe_axi_rdy

  wire :skid_flop_noc2mcif_axi_r_rready
  wire :skid_flop_noc2mcif_axi_r_rvalid
  wire :skid_flop_noc2mcif_axi_r_pd, width: 68
  wire :pipe_skid_noc2mcif_axi_r_rvalid
  wire :pipe_skid_noc2mcif_axi_r_pd, width: 68
  wire :skid_noc2mcif_axi_r_rvalid
  wire :skid_noc2mcif_axi_r_pd, width: 68
  wire :skid_noc2mcif_axi_r_rready
  wire :pipe_skid_noc2mcif_axi_r_rready

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { noc2mcif_axi_r_rready: 1, skid_flop_noc2mcif_axi_r_rready: 1 } do
    noc2mcif_axi_r_rready <= skid_noc2mcif_axi_r_rready
    skid_flop_noc2mcif_axi_r_rready <= skid_noc2mcif_axi_r_rready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_noc2mcif_axi_r_rvalid: 0 } do
    skid_flop_noc2mcif_axi_r_rvalid <= mux(skid_flop_noc2mcif_axi_r_rready, noc2mcif_axi_r_rvalid, skid_flop_noc2mcif_axi_r_rvalid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_noc2mcif_axi_r_pd <= mux((skid_flop_noc2mcif_axi_r_rready & noc2mcif_axi_r_rvalid), noc2mcif_axi_r_pd, skid_flop_noc2mcif_axi_r_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_noc2mcif_axi_r_rvalid: 0 } do
    pipe_skid_noc2mcif_axi_r_rvalid <= mux(skid_noc2mcif_axi_r_rready, skid_noc2mcif_axi_r_rvalid, pipe_skid_noc2mcif_axi_r_rvalid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_noc2mcif_axi_r_pd <= mux((skid_noc2mcif_axi_r_rready & skid_noc2mcif_axi_r_rvalid), skid_noc2mcif_axi_r_pd, pipe_skid_noc2mcif_axi_r_pd)
  end

  behavior do
    skid_noc2mcif_axi_r_rvalid <= mux(skid_flop_noc2mcif_axi_r_rready, noc2mcif_axi_r_rvalid, skid_flop_noc2mcif_axi_r_rvalid)
    skid_noc2mcif_axi_r_pd <= mux(skid_flop_noc2mcif_axi_r_rready, noc2mcif_axi_r_pd, skid_flop_noc2mcif_axi_r_pd)
    skid_noc2mcif_axi_r_rready <= (pipe_skid_noc2mcif_axi_r_rready | (~pipe_skid_noc2mcif_axi_r_rvalid))
    pipe_skid_noc2mcif_axi_r_rready <= ipipe_axi_rdy
    ipipe_axi_vld <= pipe_skid_noc2mcif_axi_r_rvalid
    ipipe_axi_pd <= pipe_skid_noc2mcif_axi_r_pd
  end
end
