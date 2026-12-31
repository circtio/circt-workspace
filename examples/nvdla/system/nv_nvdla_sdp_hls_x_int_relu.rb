# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_X_int_relu.v:2 (fixed configuration)
class NvNvdlaSdpHlsXIntRelu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_X_int_relu"
  end

  input :cfg_relu_bypass
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :relu_out_prdy
  input :trt_data_out, width: 32
  input :trt_out_pvld
  output :relu_data_out, width: 32
  output :relu_out_pvld
  output :trt_out_prdy

  wire :relu_dout, width: 32
  wire :relu_out, width: 32
  wire :u_x_relu_data_out, width: 32
  wire :pipe_p1_relu_data_out, width: 32

  instance :u_x_relu, NvNvdlaSdpHlsRelu
  port :trt_data_out => [:u_x_relu, :data_in]
  port [:u_x_relu, :data_out] => :u_x_relu_data_out

  instance :pipe_p1, NvNvdlaSdpHlsXIntReluPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :relu_dout => [:pipe_p1, :relu_dout]
  port :relu_out_prdy => [:pipe_p1, :relu_out_prdy]
  port :trt_out_pvld => [:pipe_p1, :trt_out_pvld]
  port [:pipe_p1, :relu_data_out] => :pipe_p1_relu_data_out
  port [:pipe_p1, :relu_out_pvld] => :relu_out_pvld
  port [:pipe_p1, :trt_out_prdy] => :trt_out_prdy

  behavior do
    relu_dout <= mux(cfg_relu_bypass, trt_data_out, relu_out)
    relu_out <= u_x_relu_data_out
    relu_data_out <= pipe_p1_relu_data_out
  end
end
