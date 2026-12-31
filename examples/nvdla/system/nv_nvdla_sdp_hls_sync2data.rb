# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_sync2data.v:2 (reusable configuration)
class NvNvdlaSdpHlsSync2data < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_sync2data"
  end

  parameter :DATA1_WIDTH, default: 16
  parameter :DATA2_WIDTH, default: 32

  input :chn1_en
  input :chn1_in_pvld
  input :chn2_en
  input :chn2_in_pvld
  input :chn_out_prdy
  input :data1_in, width: :DATA1_WIDTH
  input :data2_in, width: :DATA2_WIDTH
  output :chn1_in_prdy
  output :chn2_in_prdy
  output :chn_out_pvld
  output :data1_out, width: :DATA1_WIDTH
  output :data2_out, width: :DATA2_WIDTH

  def self.define_logic
    behavior do
      chn_out_pvld <= mux((chn1_en & chn2_en), (chn1_in_pvld & chn2_in_pvld), mux(chn2_en, chn2_in_pvld, mux(chn1_en, chn1_in_pvld, lit(0, width: 1))))
      chn1_in_prdy <= mux((chn1_en & chn2_en), (chn_out_prdy & chn2_in_pvld), mux(chn2_en, lit(1, width: 1), chn_out_prdy))
      chn2_in_prdy <= mux((chn1_en & chn2_en), (chn_out_prdy & chn1_in_pvld), mux(chn2_en, chn_out_prdy, lit(1, width: 1)))
      data1_out <= mux(chn1_en, data1_in, lit(0, width: param(:DATA1_WIDTH)))
      data2_out <= mux(chn2_en, data2_in, lit(0, width: param(:DATA2_WIDTH)))
    end
  end

  define_logic
end
