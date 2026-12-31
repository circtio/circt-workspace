# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_sync2data.v:2 (reusable configuration)
class NvNvdlaSdpHlsSync2data31 < NvNvdlaSdpHlsSync2data

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_sync2data_31"
  end

  parameter :DATA1_WIDTH, default: 16
  parameter :DATA2_WIDTH, default: 33

  define_logic
end
