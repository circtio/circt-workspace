# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_bpt.v:396 (fixed configuration)
class NvNvdlaMcifWriteIgBptPipeP3 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_BPT_pipe_p3"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :in_cmd_rdy
  input :ipipe_cmd_pd, width: 46
  input :ipipe_cmd_vld
  output :in_cmd_pd, width: 46
  output :in_cmd_vld
  output :ipipe_cmd_rdy

  wire :pipe_ipipe_cmd_vld
  wire :pipe_ipipe_cmd_pd, width: 46
  wire :pipe_ipipe_cmd_rdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_ipipe_cmd_vld: 0 } do
    pipe_ipipe_cmd_vld <= mux(ipipe_cmd_rdy, ipipe_cmd_vld, pipe_ipipe_cmd_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_ipipe_cmd_pd <= mux((ipipe_cmd_rdy & ipipe_cmd_vld), ipipe_cmd_pd, pipe_ipipe_cmd_pd)
  end

  behavior do
    ipipe_cmd_rdy <= (pipe_ipipe_cmd_rdy | (~pipe_ipipe_cmd_vld))
    pipe_ipipe_cmd_rdy <= in_cmd_rdy
    in_cmd_vld <= pipe_ipipe_cmd_vld
    in_cmd_pd <= pipe_ipipe_cmd_pd
  end
end
