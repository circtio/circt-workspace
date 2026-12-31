# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_cvt.v:339 (fixed configuration)
class NvNvdlaMcifWriteIgCvtPipeP2 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_CVT_pipe_p2"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :spt2cvt_dat_pd, width: 65
  input :spt2cvt_dat_valid
  output :spt2cvt_dat_ready
  output :dat_pd, width: 65
  output :dat_vld
  input :dat_rdy

  wire :pipe_spt2cvt_dat_valid
  wire :pipe_spt2cvt_dat_pd, width: 65
  wire :pipe_spt2cvt_dat_ready

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_spt2cvt_dat_valid: 0 } do
    pipe_spt2cvt_dat_valid <= mux(spt2cvt_dat_ready, spt2cvt_dat_valid, pipe_spt2cvt_dat_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_spt2cvt_dat_pd <= mux((spt2cvt_dat_ready & spt2cvt_dat_valid), spt2cvt_dat_pd, pipe_spt2cvt_dat_pd)
  end

  behavior do
    spt2cvt_dat_ready <= (pipe_spt2cvt_dat_ready | (~pipe_spt2cvt_dat_valid))
    pipe_spt2cvt_dat_ready <= dat_rdy
    dat_vld <= pipe_spt2cvt_dat_valid
    dat_pd <= pipe_spt2cvt_dat_pd
  end
end
