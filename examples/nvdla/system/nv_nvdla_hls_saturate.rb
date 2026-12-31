# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/NV_NVDLA_HLS_saturate.v:2 (fixed configuration)
class NvNvdlaHlsSaturate < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_HLS_saturate"
  end

  input :data_in, width: 17
  output :data_out, width: 16

  wire :data_max, width: 16
  wire :data_sign
  wire :tru_need_sat

  behavior do
    data_sign <= data_in[16]
    tru_need_sat <= ((data_sign & (~reduce_and(data_in[15]))) | ((~data_sign) & reduce_or(data_in[15])))
    data_max <= mux(data_sign, lit(0x8000, width: 16), lit(0x7fff, width: 16))
    data_out <= mux(tru_need_sat, data_max, data_in[15..0])
  end
end
