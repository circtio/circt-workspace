# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csb_master/NV_NVDLA_CSB_MASTER_csb2falcon_fifo.v:380 (fixed configuration)
class NvNvdlaCsbMasterCsb2falconFifoGrayCntr < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CSB_MASTER_csb2falcon_fifo_gray_cntr"
  end

  input :clk
  input :reset_
  input :inc
  output :gray, width: 2

  wire :polarity

  sequential clock: :clk, reset: :reset_, reset_active_low: true,
             reset_values: { gray: 0 } do
    gray <= mux(inc, cat((gray[1] ^ polarity), (gray[0] ^ (~polarity))), gray)
  end

  behavior do
    polarity <= (gray[0] ^ gray[1])
  end
end
