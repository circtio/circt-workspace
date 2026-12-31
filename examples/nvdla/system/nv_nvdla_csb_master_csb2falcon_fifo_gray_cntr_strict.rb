# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csb_master/NV_NVDLA_CSB_MASTER_csb2falcon_fifo.v:367 (fixed configuration)
class NvNvdlaCsbMasterCsb2falconFifoGrayCntrStrict < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_CSB_MASTER_csb2falcon_fifo_gray_cntr_strict"
  end

  input :gray, width: 2
  output :gray_next, width: 2

  wire :polarity

  behavior do
    polarity <= (gray[0] ^ gray[1])
    gray_next <= cat((gray[1] ^ polarity), (gray[0] ^ (~polarity)))
  end
end
