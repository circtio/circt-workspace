# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_X_int_trt.v:2 (fixed configuration)
class NvNvdlaSdpHlsXIntTrt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_X_int_trt"
  end

  input :bypass_trt_in
  input :cfg_mul_shift_value, width: 6
  input :mul_data_out, width: 49
  input :mul_out_pvld
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :trt_out_prdy
  output :mul_out_prdy
  output :trt_data_out, width: 32
  output :trt_out_pvld

  wire :trt_dout, width: 32
  wire :trt_data_final, width: 32
  wire :x_trt_shiftright_su_data_in, width: 49
  wire :x_trt_shiftright_su_data_out, width: 32
  wire :pipe_p1_trt_data_out, width: 32

  instance :x_trt_shiftright_su, NvNvdlaHlsShiftrightsu32
  port :x_trt_shiftright_su_data_in => [:x_trt_shiftright_su, :data_in]
  port :cfg_mul_shift_value => [:x_trt_shiftright_su, :shift_num]
  port [:x_trt_shiftright_su, :data_out] => :x_trt_shiftright_su_data_out

  instance :pipe_p1, NvNvdlaSdpHlsXIntTrtPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :mul_out_pvld => [:pipe_p1, :mul_out_pvld]
  port :trt_dout => [:pipe_p1, :trt_dout]
  port :trt_out_prdy => [:pipe_p1, :trt_out_prdy]
  port [:pipe_p1, :mul_out_prdy] => :mul_out_prdy
  port [:pipe_p1, :trt_data_out] => :pipe_p1_trt_data_out
  port [:pipe_p1, :trt_out_pvld] => :trt_out_pvld

  behavior do
    trt_dout <= mux(bypass_trt_in, mul_data_out[31..0], trt_data_final)
    x_trt_shiftright_su_data_in <= mux(bypass_trt_in, lit(0, width: 49), mul_data_out)
    trt_data_final <= x_trt_shiftright_su_data_out
    trt_data_out <= pipe_p1_trt_data_out
  end
end
