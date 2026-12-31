# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_relu.v:2 (fixed configuration)
class NvNvdlaSdpHlsRelu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_relu"
  end

  input :data_in, width: 32
  output :data_out, width: 32

  wire :data_in_sign

  behavior do
    data_in_sign <= data_in[31]
    data_out <= mux((~data_in_sign), data_in, lit(0, width: 32))
  end
end
