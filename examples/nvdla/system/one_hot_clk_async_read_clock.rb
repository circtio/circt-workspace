# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/oneHotClk_async_read_clock.v:2 (fixed configuration)
class OneHotClkAsyncReadClock < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "oneHotClk_async_read_clock"
  end

  output :enable_r

  wire :one_hot_enable
  wire :tp

  instance :UJ_dft_xclamp_ctrl_asyncfifo_onehotclk_read, NvBlkboxSrc0
  port [:UJ_dft_xclamp_ctrl_asyncfifo_onehotclk_read, :Y] => :one_hot_enable

  instance :UJ_dft_xclamp_scan_asyncfifo_onehotclk_read, NvBlkboxSrc0
  port [:UJ_dft_xclamp_scan_asyncfifo_onehotclk_read, :Y] => :tp

  behavior do
    enable_r <= ((~one_hot_enable) | (~tp))
  end
end
