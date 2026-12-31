# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csb_master/NV_NVDLA_CSB_MASTER_falcon2csb_fifo.v:435 (fixed configuration)
class NvNvdlaCsbMasterFalcon2csbFifoGrayCntr < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CSB_MASTER_falcon2csb_fifo_gray_cntr"
  end

  input :clk
  input :reset_
  input :inc
  output :gray, width: 3

  wire :polarity

  sequential clock: :clk, reset: :reset_, reset_active_low: true,
             reset_values: { gray: 0 } do
    _gray_1 = cat(
      (gray[2] ^ (polarity & (~gray[0]))), (gray[1] ^ (polarity & gray[0])), (gray[0] ^ (~polarity))
    )
    gray <= mux(inc, _gray_1, gray)
  end

  behavior do
    polarity <= ((gray[0] ^ gray[1]) ^ gray[2])
  end
end
