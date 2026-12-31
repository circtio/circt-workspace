# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/NV_BLKBOX_SRC0.v:2 (fixed configuration)
class NvBlkboxSrc0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_BLKBOX_SRC0"
  end

  output :Y

  behavior do
    self.Y <= lit(0, width: 1)
  end
end
