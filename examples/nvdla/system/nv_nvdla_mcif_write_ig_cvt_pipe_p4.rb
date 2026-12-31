# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_cvt.v:458 (fixed configuration)
class NvNvdlaMcifWriteIgCvtPipeP4 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_CVT_pipe_p4"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :axi_dat_pd, width: 73
  input :axi_dat_vld
  output :axi_dat_rdy
  output :axi_w_pd, width: 73
  output :mcif2noc_axi_w_wvalid
  input :mcif2noc_axi_w_wready

  wire :skid_flop_axi_dat_rdy
  wire :skid_flop_axi_dat_vld
  wire :skid_flop_axi_dat_pd, width: 73
  wire :pipe_skid_axi_dat_vld
  wire :pipe_skid_axi_dat_pd, width: 73
  wire :skid_axi_dat_vld
  wire :skid_axi_dat_pd, width: 73
  wire :skid_axi_dat_rdy
  wire :pipe_skid_axi_dat_rdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { axi_dat_rdy: 1, skid_flop_axi_dat_rdy: 1 } do
    axi_dat_rdy <= skid_axi_dat_rdy
    skid_flop_axi_dat_rdy <= skid_axi_dat_rdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_axi_dat_vld: 0 } do
    skid_flop_axi_dat_vld <= mux(skid_flop_axi_dat_rdy, axi_dat_vld, skid_flop_axi_dat_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_axi_dat_pd <= mux((skid_flop_axi_dat_rdy & axi_dat_vld), axi_dat_pd, skid_flop_axi_dat_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_axi_dat_vld: 0 } do
    pipe_skid_axi_dat_vld <= mux(skid_axi_dat_rdy, skid_axi_dat_vld, pipe_skid_axi_dat_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_axi_dat_pd <= mux((skid_axi_dat_rdy & skid_axi_dat_vld), skid_axi_dat_pd, pipe_skid_axi_dat_pd)
  end

  behavior do
    skid_axi_dat_vld <= mux(skid_flop_axi_dat_rdy, axi_dat_vld, skid_flop_axi_dat_vld)
    skid_axi_dat_pd <= mux(skid_flop_axi_dat_rdy, axi_dat_pd, skid_flop_axi_dat_pd)
    skid_axi_dat_rdy <= (pipe_skid_axi_dat_rdy | (~pipe_skid_axi_dat_vld))
    pipe_skid_axi_dat_rdy <= mcif2noc_axi_w_wready
    mcif2noc_axi_w_wvalid <= pipe_skid_axi_dat_vld
    axi_w_pd <= pipe_skid_axi_dat_pd
  end
end
