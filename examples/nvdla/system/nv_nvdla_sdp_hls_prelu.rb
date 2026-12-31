# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_prelu.v:2 (fixed configuration)
class NvNvdlaSdpHlsPrelu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_prelu"
  end

  input :cfg_prelu_en
  input :data_in, width: 33
  input :op_in, width: 16
  output :data_out, width: 49

  wire :data_in_sign

  behavior do
    data_in_sign <= data_in[32]
    data_out <= mux((cfg_prelu_en & (~data_in_sign)), cat(lit(0, width: 1).replicate(16), data_in), (data_in.resize(49, signed: true) * op_in.resize(49, signed: true)).resize(49))
  end
end
