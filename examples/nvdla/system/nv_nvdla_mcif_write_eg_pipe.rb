# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_eg.v:146 (fixed configuration)
class NvNvdlaMcifWriteEgPipe < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_EG_pipe"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :iflop_axi_axid, width: 3
  output :iflop_axi_vld
  input :iflop_axi_rdy
  input :noc2mcif_axi_b_bid, width: 3
  input :noc2mcif_axi_b_bvalid
  output :noc2mcif_axi_b_bready

  wire :skid_flop_noc2mcif_axi_b_bready
  wire :skid_flop_noc2mcif_axi_b_bvalid
  wire :skid_flop_noc2mcif_axi_b_bid, width: 3
  wire :pipe_skid_noc2mcif_axi_b_bvalid
  wire :pipe_skid_noc2mcif_axi_b_bid, width: 3
  wire :skid_noc2mcif_axi_b_bvalid
  wire :skid_noc2mcif_axi_b_bid, width: 3
  wire :skid_noc2mcif_axi_b_bready
  wire :pipe_skid_noc2mcif_axi_b_bready

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { noc2mcif_axi_b_bready: 1, skid_flop_noc2mcif_axi_b_bready: 1 } do
    noc2mcif_axi_b_bready <= skid_noc2mcif_axi_b_bready
    skid_flop_noc2mcif_axi_b_bready <= skid_noc2mcif_axi_b_bready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_noc2mcif_axi_b_bvalid: 0 } do
    skid_flop_noc2mcif_axi_b_bvalid <= mux(skid_flop_noc2mcif_axi_b_bready, noc2mcif_axi_b_bvalid, skid_flop_noc2mcif_axi_b_bvalid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_noc2mcif_axi_b_bid <= mux((skid_flop_noc2mcif_axi_b_bready & noc2mcif_axi_b_bvalid), noc2mcif_axi_b_bid, skid_flop_noc2mcif_axi_b_bid)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_noc2mcif_axi_b_bvalid: 0 } do
    pipe_skid_noc2mcif_axi_b_bvalid <= mux(skid_noc2mcif_axi_b_bready, skid_noc2mcif_axi_b_bvalid, pipe_skid_noc2mcif_axi_b_bvalid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_noc2mcif_axi_b_bid <= mux((skid_noc2mcif_axi_b_bready & skid_noc2mcif_axi_b_bvalid), skid_noc2mcif_axi_b_bid, pipe_skid_noc2mcif_axi_b_bid)
  end

  behavior do
    skid_noc2mcif_axi_b_bvalid <= mux(skid_flop_noc2mcif_axi_b_bready, noc2mcif_axi_b_bvalid, skid_flop_noc2mcif_axi_b_bvalid)
    skid_noc2mcif_axi_b_bid <= mux(skid_flop_noc2mcif_axi_b_bready, noc2mcif_axi_b_bid, skid_flop_noc2mcif_axi_b_bid)
    skid_noc2mcif_axi_b_bready <= (pipe_skid_noc2mcif_axi_b_bready | (~pipe_skid_noc2mcif_axi_b_bvalid))
    pipe_skid_noc2mcif_axi_b_bready <= iflop_axi_rdy
    iflop_axi_vld <= pipe_skid_noc2mcif_axi_b_bvalid
    iflop_axi_axid <= pipe_skid_noc2mcif_axi_b_bid
  end
end
