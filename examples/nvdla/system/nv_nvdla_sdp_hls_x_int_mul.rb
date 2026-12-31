# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_X_int_mul.v:2 (fixed configuration)
class NvNvdlaSdpHlsXIntMul < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_X_int_mul"
  end

  input :alu_data_out, width: 33
  input :alu_out_pvld
  input :cfg_mul_bypass
  input :cfg_mul_op, width: 16
  input :cfg_mul_prelu
  input :cfg_mul_src
  input :chn_mul_op, width: 16
  input :mul_op_pvld
  input :mul_out_prdy
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :alu_out_prdy
  output :bypass_trt_out
  output :mul_data_out, width: 49
  output :mul_op_prdy
  output :mul_out_pvld

  wire :alu_out_srdy
  wire :bypass_trt
  wire :bypass_trt_reg
  wire :mul_data_final, width: 49
  wire :mul_data_in, width: 33
  wire :mul_data_sync, width: 33
  wire :mul_final_prdy
  wire :mul_final_pvld
  wire :mul_op_in, width: 16
  wire :mul_op_sync, width: 16
  wire :mul_prelu_out, width: 49
  wire :mul_sync_prdy
  wire :mul_sync_pvld
  wire :x_mul_sync2data_chn1_en
  wire :x_mul_sync2data_chn2_en
  wire :x_mul_sync2data_data1_out, width: 16
  wire :x_mul_sync2data_data2_out, width: 33
  wire :x_mul_prelu_data_out, width: 49
  wire :pipe_p1_mul_data_final, width: 49

  instance :x_mul_sync2data, NvNvdlaSdpHlsSync2data31, DATA1_WIDTH: 16, DATA2_WIDTH: 33
  port :x_mul_sync2data_chn1_en => [:x_mul_sync2data, :chn1_en]
  port :mul_op_pvld => [:x_mul_sync2data, :chn1_in_pvld]
  port :x_mul_sync2data_chn2_en => [:x_mul_sync2data, :chn2_en]
  port :alu_out_pvld => [:x_mul_sync2data, :chn2_in_pvld]
  port :mul_sync_prdy => [:x_mul_sync2data, :chn_out_prdy]
  port :chn_mul_op => [:x_mul_sync2data, :data1_in]
  port :alu_data_out => [:x_mul_sync2data, :data2_in]
  port [:x_mul_sync2data, :chn1_in_prdy] => :mul_op_prdy
  port [:x_mul_sync2data, :chn2_in_prdy] => :alu_out_srdy
  port [:x_mul_sync2data, :chn_out_pvld] => :mul_sync_pvld
  port [:x_mul_sync2data, :data1_out] => :x_mul_sync2data_data1_out
  port [:x_mul_sync2data, :data2_out] => :x_mul_sync2data_data2_out

  instance :x_mul_prelu, NvNvdlaSdpHlsPrelu
  port :cfg_mul_prelu => [:x_mul_prelu, :cfg_prelu_en]
  port :mul_data_in => [:x_mul_prelu, :data_in]
  port :mul_op_in => [:x_mul_prelu, :op_in]
  port [:x_mul_prelu, :data_out] => :x_mul_prelu_data_out

  instance :pipe_p1, NvNvdlaSdpHlsXIntMulPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :bypass_trt => [:pipe_p1, :bypass_trt]
  port :mul_final_prdy => [:pipe_p1, :mul_final_prdy]
  port :mul_prelu_out => [:pipe_p1, :mul_prelu_out]
  port :mul_sync_pvld => [:pipe_p1, :mul_sync_pvld]
  port [:pipe_p1, :bypass_trt_reg] => :bypass_trt_reg
  port [:pipe_p1, :mul_data_final] => :pipe_p1_mul_data_final
  port [:pipe_p1, :mul_final_pvld] => :mul_final_pvld
  port [:pipe_p1, :mul_sync_prdy] => :mul_sync_prdy

  behavior do
    bypass_trt <= (cfg_mul_prelu & (~mul_data_sync[32]))
    mul_op_in <= mux((cfg_mul_src.resize(32) == lit(0, width: 32)), cfg_mul_op, mul_op_sync)
    mul_data_in <= mul_data_sync
    alu_out_prdy <= mux(cfg_mul_bypass, mul_out_prdy, alu_out_srdy)
    mul_final_prdy <= mux(cfg_mul_bypass, lit(1, width: 1), mul_out_prdy)
    mul_out_pvld <= mux(cfg_mul_bypass, alu_out_pvld, mul_final_pvld)
    bypass_trt_out <= mux(cfg_mul_bypass, lit(0, width: 1), bypass_trt_reg)
    mul_data_out <= mux(cfg_mul_bypass, cat(alu_data_out[32].replicate(16), alu_data_out), mul_data_final)
    x_mul_sync2data_chn1_en <= ((~cfg_mul_bypass) & cfg_mul_src)
    x_mul_sync2data_chn2_en <= (~cfg_mul_bypass)
    mul_op_sync <= x_mul_sync2data_data1_out
    mul_data_sync <= x_mul_sync2data_data2_out
    mul_prelu_out <= x_mul_prelu_data_out
    mul_data_final <= pipe_p1_mul_data_final
  end
end
