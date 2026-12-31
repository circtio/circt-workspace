# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_c.v:2 (fixed configuration)
class NvNvdlaSdpHlsC < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_c"
  end

  input :cfg_mode_eql
  input :cfg_offset, width: 32
  input :cfg_out_precision, width: 2
  input :cfg_scale, width: 16
  input :cfg_truncate, width: 6
  input :cvt_in_pvld
  input :cvt_out_prdy
  input :cvt_pd_in, width: 32
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :cvt_in_prdy
  output :cvt_out_pvld
  output :cvt_pd_out, width: 17

  wire :cvt_pd_out8, width: 8
  wire :cvt_pd_out16, width: 16
  wire :cvt_data_in_0, width: 32
  wire :cvt_data_out_0, width: 16
  wire :cvt_in_prdy_0
  wire :cvt_out_pvld_0
  wire :cvt_sat_out_0
  wire :c_int_0_cvt_data_out, width: 16
  wire :cvt_pd_out_15_0, width: 16

  instance :c_int_0, NvNvdlaSdpHlsCInt
  port :cfg_mode_eql => [:c_int_0, :cfg_mode_eql]
  port :cfg_offset => [:c_int_0, :cfg_offset]
  port :cfg_out_precision => [:c_int_0, :cfg_out_precision]
  port :cfg_scale => [:c_int_0, :cfg_scale]
  port :cfg_truncate => [:c_int_0, :cfg_truncate]
  port :cvt_data_in_0 => [:c_int_0, :cvt_data_in]
  port :cvt_in_pvld => [:c_int_0, :cvt_in_pvld]
  port :cvt_out_prdy => [:c_int_0, :cvt_out_prdy]
  port :nvdla_core_clk => [:c_int_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:c_int_0, :nvdla_core_rstn]
  port [:c_int_0, :cvt_data_out] => :c_int_0_cvt_data_out
  port [:c_int_0, :cvt_in_prdy] => :cvt_in_prdy_0
  port [:c_int_0, :cvt_out_pvld] => :cvt_out_pvld_0
  port [:c_int_0, :cvt_sat_out] => :cvt_sat_out_0

  behavior do
    cvt_data_in_0 <= cvt_pd_in
    cvt_pd_out8 <= cvt_data_out_0[7..0]
    cvt_pd_out16 <= cvt_data_out_0
    cvt_in_prdy <= cvt_in_prdy_0
    cvt_out_pvld <= cvt_out_pvld_0
    cvt_data_out_0 <= c_int_0_cvt_data_out
    cvt_pd_out_15_0 <= mux((cfg_out_precision == lit(0, width: 2)), cat(lit(0, width: 1).replicate(8), cvt_pd_out8), cvt_pd_out16)
    cvt_pd_out <= cat(cvt_sat_out_0, cvt_pd_out_15_0)
  end
end
