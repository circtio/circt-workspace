# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/oneHotClk_async_write_clock.v:2 (fixed configuration)
class OneHotClkAsyncWriteClock < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "oneHotClk_async_write_clock"
  end

  output :enable_w

  wire :one_hot_enable
  wire :tp

  instance :UJ_dft_xclamp_ctrl_asyncfifo_onehotclk_write, NvBlkboxSrc0
  port [:UJ_dft_xclamp_ctrl_asyncfifo_onehotclk_write, :Y] => :one_hot_enable

  instance :UJ_dft_xclamp_scan_asyncfifo_onehotclk_write, NvBlkboxSrc0
  port [:UJ_dft_xclamp_scan_asyncfifo_onehotclk_write, :Y] => :tp

  behavior do
    enable_w <= ((~one_hot_enable) | tp)
  end
end
