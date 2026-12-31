# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_arb.v:321 (fixed configuration)
class NvNvdlaMcifWriteIgArbPipe < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_ARB_pipe"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :bpt2arb_cmd_pd, width: 45
  input :bpt2arb_cmd_valid
  output :bpt2arb_cmd_ready
  output :src_cmd_pd, width: 45
  output :src_cmd_vld
  input :src_cmd_rdy

  wire :pipe_bpt2arb_cmd_valid
  wire :pipe_bpt2arb_cmd_pd, width: 45
  wire :pipe_bpt2arb_cmd_ready

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_bpt2arb_cmd_valid: 0 } do
    pipe_bpt2arb_cmd_valid <= mux(bpt2arb_cmd_ready, bpt2arb_cmd_valid, pipe_bpt2arb_cmd_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_bpt2arb_cmd_pd <= mux((bpt2arb_cmd_ready & bpt2arb_cmd_valid), bpt2arb_cmd_pd, pipe_bpt2arb_cmd_pd)
  end

  behavior do
    bpt2arb_cmd_ready <= (pipe_bpt2arb_cmd_ready | (~pipe_bpt2arb_cmd_valid))
    pipe_bpt2arb_cmd_ready <= src_cmd_rdy
    src_cmd_vld <= pipe_bpt2arb_cmd_valid
    src_cmd_pd <= pipe_bpt2arb_cmd_pd
  end
end
