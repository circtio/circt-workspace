# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_cvt.v:383 (fixed configuration)
class NvNvdlaMcifWriteIgCvtPipeP3 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_CVT_pipe_p3"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :axi_cmd_pd, width: 38
  input :axi_cmd_vld
  output :axi_cmd_rdy
  output :axi_aw_pd, width: 38
  output :mcif2noc_axi_aw_awvalid
  input :mcif2noc_axi_aw_awready

  wire :skid_flop_axi_cmd_rdy
  wire :skid_flop_axi_cmd_vld
  wire :skid_flop_axi_cmd_pd, width: 38
  wire :pipe_skid_axi_cmd_vld
  wire :pipe_skid_axi_cmd_pd, width: 38
  wire :skid_axi_cmd_vld
  wire :skid_axi_cmd_pd, width: 38
  wire :skid_axi_cmd_rdy
  wire :pipe_skid_axi_cmd_rdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { axi_cmd_rdy: 1, skid_flop_axi_cmd_rdy: 1 } do
    axi_cmd_rdy <= skid_axi_cmd_rdy
    skid_flop_axi_cmd_rdy <= skid_axi_cmd_rdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_axi_cmd_vld: 0 } do
    skid_flop_axi_cmd_vld <= mux(skid_flop_axi_cmd_rdy, axi_cmd_vld, skid_flop_axi_cmd_vld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_axi_cmd_pd <= mux((skid_flop_axi_cmd_rdy & axi_cmd_vld), axi_cmd_pd, skid_flop_axi_cmd_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_axi_cmd_vld: 0 } do
    pipe_skid_axi_cmd_vld <= mux(skid_axi_cmd_rdy, skid_axi_cmd_vld, pipe_skid_axi_cmd_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_axi_cmd_pd <= mux((skid_axi_cmd_rdy & skid_axi_cmd_vld), skid_axi_cmd_pd, pipe_skid_axi_cmd_pd)
  end

  behavior do
    skid_axi_cmd_vld <= mux(skid_flop_axi_cmd_rdy, axi_cmd_vld, skid_flop_axi_cmd_vld)
    skid_axi_cmd_pd <= mux(skid_flop_axi_cmd_rdy, axi_cmd_pd, skid_flop_axi_cmd_pd)
    skid_axi_cmd_rdy <= (pipe_skid_axi_cmd_rdy | (~pipe_skid_axi_cmd_vld))
    pipe_skid_axi_cmd_rdy <= mcif2noc_axi_aw_awready
    mcif2noc_axi_aw_awvalid <= pipe_skid_axi_cmd_vld
    axi_aw_pd <= pipe_skid_axi_cmd_pd
  end
end
