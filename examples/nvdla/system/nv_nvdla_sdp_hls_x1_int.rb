# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_x1_int.v:2 (fixed configuration)
class NvNvdlaSdpHlsX1Int < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_x1_int"
  end

  input :cfg_alu_algo, width: 2
  input :cfg_alu_bypass
  input :cfg_alu_op, width: 16
  input :cfg_alu_shift_value, width: 6
  input :cfg_alu_src
  input :cfg_mul_bypass
  input :cfg_mul_op, width: 16
  input :cfg_mul_prelu
  input :cfg_mul_shift_value, width: 6
  input :cfg_mul_src
  input :cfg_relu_bypass
  input :chn_alu_op, width: 16
  input :chn_alu_op_pvld
  input :chn_data_in, width: 32
  input :chn_in_pvld
  input :chn_mul_op, width: 16
  input :chn_mul_op_pvld
  input :chn_out_prdy
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :chn_alu_op_prdy
  output :chn_data_out, width: 32
  output :chn_in_prdy
  output :chn_mul_op_prdy
  output :chn_out_pvld

  wire :alu_data_out_0, width: 33
  wire :alu_out_prdy_0
  wire :alu_out_pvld_0
  wire :bypass_trt_out_0
  wire :chn_alu_op_0, width: 16
  wire :chn_alu_op_prdy_0
  wire :chn_data_in_0, width: 32
  wire :chn_data_out_0, width: 32
  wire :chn_in_prdy_0
  wire :chn_mul_op_0, width: 16
  wire :chn_mul_op_prdy_0
  wire :chn_out_pvld_0
  wire :mul_data_out_0, width: 49
  wire :mul_out_prdy_0
  wire :mul_out_pvld_0
  wire :trt_data_out_0, width: 32
  wire :trt_out_prdy_0
  wire :trt_out_pvld_0
  wire :u_sdp_x_alu_0_alu_data_out, width: 33
  wire :u_sdp_x_mul_0_mul_data_out, width: 49
  wire :u_sdp_x_trt_0_trt_data_out, width: 32
  wire :u_sdp_x_relu_0_relu_data_out, width: 32

  instance :u_sdp_x_alu_0, NvNvdlaSdpHlsXIntAlu
  port :chn_data_in_0 => [:u_sdp_x_alu_0, :alu_data_in]
  port :chn_in_pvld => [:u_sdp_x_alu_0, :alu_in_pvld]
  port :chn_alu_op_pvld => [:u_sdp_x_alu_0, :alu_op_pvld]
  port :alu_out_prdy_0 => [:u_sdp_x_alu_0, :alu_out_prdy]
  port :cfg_alu_algo => [:u_sdp_x_alu_0, :cfg_alu_algo]
  port :cfg_alu_bypass => [:u_sdp_x_alu_0, :cfg_alu_bypass]
  port :cfg_alu_op => [:u_sdp_x_alu_0, :cfg_alu_op]
  port :cfg_alu_shift_value => [:u_sdp_x_alu_0, :cfg_alu_shift_value]
  port :cfg_alu_src => [:u_sdp_x_alu_0, :cfg_alu_src]
  port :chn_alu_op_0 => [:u_sdp_x_alu_0, :chn_alu_op]
  port :nvdla_core_clk => [:u_sdp_x_alu_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_sdp_x_alu_0, :nvdla_core_rstn]
  port [:u_sdp_x_alu_0, :alu_data_out] => :u_sdp_x_alu_0_alu_data_out
  port [:u_sdp_x_alu_0, :alu_in_prdy] => :chn_in_prdy_0
  port [:u_sdp_x_alu_0, :alu_op_prdy] => :chn_alu_op_prdy_0
  port [:u_sdp_x_alu_0, :alu_out_pvld] => :alu_out_pvld_0

  instance :u_sdp_x_mul_0, NvNvdlaSdpHlsXIntMul
  port :alu_data_out_0 => [:u_sdp_x_mul_0, :alu_data_out]
  port :alu_out_pvld_0 => [:u_sdp_x_mul_0, :alu_out_pvld]
  port :cfg_mul_bypass => [:u_sdp_x_mul_0, :cfg_mul_bypass]
  port :cfg_mul_op => [:u_sdp_x_mul_0, :cfg_mul_op]
  port :cfg_mul_prelu => [:u_sdp_x_mul_0, :cfg_mul_prelu]
  port :cfg_mul_src => [:u_sdp_x_mul_0, :cfg_mul_src]
  port :chn_mul_op_0 => [:u_sdp_x_mul_0, :chn_mul_op]
  port :chn_mul_op_pvld => [:u_sdp_x_mul_0, :mul_op_pvld]
  port :mul_out_prdy_0 => [:u_sdp_x_mul_0, :mul_out_prdy]
  port :nvdla_core_clk => [:u_sdp_x_mul_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_sdp_x_mul_0, :nvdla_core_rstn]
  port [:u_sdp_x_mul_0, :alu_out_prdy] => :alu_out_prdy_0
  port [:u_sdp_x_mul_0, :bypass_trt_out] => :bypass_trt_out_0
  port [:u_sdp_x_mul_0, :mul_data_out] => :u_sdp_x_mul_0_mul_data_out
  port [:u_sdp_x_mul_0, :mul_op_prdy] => :chn_mul_op_prdy_0
  port [:u_sdp_x_mul_0, :mul_out_pvld] => :mul_out_pvld_0

  instance :u_sdp_x_trt_0, NvNvdlaSdpHlsXIntTrt
  port :bypass_trt_out_0 => [:u_sdp_x_trt_0, :bypass_trt_in]
  port :cfg_mul_shift_value => [:u_sdp_x_trt_0, :cfg_mul_shift_value]
  port :mul_data_out_0 => [:u_sdp_x_trt_0, :mul_data_out]
  port :mul_out_pvld_0 => [:u_sdp_x_trt_0, :mul_out_pvld]
  port :nvdla_core_clk => [:u_sdp_x_trt_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_sdp_x_trt_0, :nvdla_core_rstn]
  port :trt_out_prdy_0 => [:u_sdp_x_trt_0, :trt_out_prdy]
  port [:u_sdp_x_trt_0, :mul_out_prdy] => :mul_out_prdy_0
  port [:u_sdp_x_trt_0, :trt_data_out] => :u_sdp_x_trt_0_trt_data_out
  port [:u_sdp_x_trt_0, :trt_out_pvld] => :trt_out_pvld_0

  instance :u_sdp_x_relu_0, NvNvdlaSdpHlsXIntRelu
  port :cfg_relu_bypass => [:u_sdp_x_relu_0, :cfg_relu_bypass]
  port :nvdla_core_clk => [:u_sdp_x_relu_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_sdp_x_relu_0, :nvdla_core_rstn]
  port :chn_out_prdy => [:u_sdp_x_relu_0, :relu_out_prdy]
  port :trt_data_out_0 => [:u_sdp_x_relu_0, :trt_data_out]
  port :trt_out_pvld_0 => [:u_sdp_x_relu_0, :trt_out_pvld]
  port [:u_sdp_x_relu_0, :relu_data_out] => :u_sdp_x_relu_0_relu_data_out
  port [:u_sdp_x_relu_0, :relu_out_pvld] => :chn_out_pvld_0
  port [:u_sdp_x_relu_0, :trt_out_prdy] => :trt_out_prdy_0

  behavior do
    chn_in_prdy <= chn_in_prdy_0
    chn_alu_op_prdy <= chn_alu_op_prdy_0
    chn_mul_op_prdy <= chn_mul_op_prdy_0
    chn_out_pvld <= chn_out_pvld_0
    chn_data_in_0 <= chn_data_in
    chn_alu_op_0 <= chn_alu_op
    chn_mul_op_0 <= chn_mul_op
    chn_data_out <= chn_data_out_0
    alu_data_out_0 <= u_sdp_x_alu_0_alu_data_out
    mul_data_out_0 <= u_sdp_x_mul_0_mul_data_out
    trt_data_out_0 <= u_sdp_x_trt_0_trt_data_out
    chn_data_out_0 <= u_sdp_x_relu_0_relu_data_out
  end
end
