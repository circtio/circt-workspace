# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_cvt.v:295 (fixed configuration)
class NvNvdlaMcifWriteIgCvtPipeP1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_CVT_pipe_p1"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :spt2cvt_cmd_pd, width: 45
  input :spt2cvt_cmd_valid
  output :spt2cvt_cmd_ready
  output :cmd_pd, width: 45
  output :cmd_vld
  input :cmd_rdy

  wire :pipe_spt2cvt_cmd_valid
  wire :pipe_spt2cvt_cmd_pd, width: 45
  wire :pipe_spt2cvt_cmd_ready

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_spt2cvt_cmd_valid: 0 } do
    pipe_spt2cvt_cmd_valid <= mux(spt2cvt_cmd_ready, spt2cvt_cmd_valid, pipe_spt2cvt_cmd_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_spt2cvt_cmd_pd <= mux((spt2cvt_cmd_ready & spt2cvt_cmd_valid), spt2cvt_cmd_pd, pipe_spt2cvt_cmd_pd)
  end

  behavior do
    spt2cvt_cmd_ready <= (pipe_spt2cvt_cmd_ready | (~pipe_spt2cvt_cmd_valid))
    pipe_spt2cvt_cmd_ready <= cmd_rdy
    cmd_vld <= pipe_spt2cvt_cmd_valid
    cmd_pd <= pipe_spt2cvt_cmd_pd
  end
end
