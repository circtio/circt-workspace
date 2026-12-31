# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csb_master/NV_NVDLA_CSB_MASTER_falcon2csb_fifo.v:421 (fixed configuration)
class NvNvdlaCsbMasterFalcon2csbFifoGrayCntrStrict < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_CSB_MASTER_falcon2csb_fifo_gray_cntr_strict"
  end

  input :gray, width: 3
  output :gray_next, width: 3

  wire :polarity

  behavior do
    polarity <= ((gray[0] ^ gray[1]) ^ gray[2])
    gray_next <= cat(
      (gray[2] ^ (polarity & (~gray[0]))), (gray[1] ^ (polarity & gray[0])), (gray[0] ^ (~polarity))
    )
  end
end
