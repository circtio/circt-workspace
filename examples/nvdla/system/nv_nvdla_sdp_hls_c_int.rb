# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_C_int.v:2 (fixed configuration)
class NvNvdlaSdpHlsCInt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_C_int"
  end

  input :cfg_mode_eql
  input :cfg_offset, width: 32
  input :cfg_out_precision, width: 2
  input :cfg_scale, width: 16
  input :cfg_truncate, width: 6
  input :cvt_data_in, width: 32
  input :cvt_in_pvld
  input :cvt_out_prdy
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :cvt_data_out, width: 16
  output :cvt_in_prdy
  output :cvt_out_pvld
  output :cvt_sat_out

  wire :cfg_offset_mux, width: 32
  wire :cfg_scale_mux, width: 16
  wire :cvt_data_mux, width: 32
  wire :cvt_dout, width: 16
  wire :cvt_sat
  wire :dout_int16_sat, width: 16
  wire :dout_int8_sat, width: 8
  wire :final_out_prdy
  wire :final_out_pvld
  wire :mul_data_out, width: 49
  wire :mul_dout, width: 49
  wire :mul_out_prdy
  wire :mul_out_pvld
  wire :sat_dout
  wire :sat_out
  wire :sub_data_out, width: 33
  wire :sub_dout, width: 33
  wire :sub_in_prdy
  wire :sub_in_pvld
  wire :sub_out_prdy
  wire :sub_out_pvld
  wire :tru_dout, width: 17
  wire :tru_out, width: 17
  wire :tru_out_prdy
  wire :tru_out_pvld
  wire :pipe_p1_sub_data_out, width: 33
  wire :pipe_p2_mul_data_out, width: 49
  wire :c_shiftrightsat_su_data_out, width: 17
  wire :pipe_p3_tru_out, width: 17
  wire :c_saturate_int16_data_out, width: 16
  wire :c_saturate_int8_data_out, width: 8
  wire :pipe_p4_cvt_data_out, width: 16

  instance :pipe_p1, NvNvdlaSdpHlsCIntPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :sub_dout => [:pipe_p1, :sub_dout]
  port :sub_in_pvld => [:pipe_p1, :sub_in_pvld]
  port :sub_out_prdy => [:pipe_p1, :sub_out_prdy]
  port [:pipe_p1, :sub_data_out] => :pipe_p1_sub_data_out
  port [:pipe_p1, :sub_in_prdy] => :sub_in_prdy
  port [:pipe_p1, :sub_out_pvld] => :sub_out_pvld

  instance :pipe_p2, NvNvdlaSdpHlsCIntPipeP2
  port :nvdla_core_clk => [:pipe_p2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p2, :nvdla_core_rstn]
  port :mul_dout => [:pipe_p2, :mul_dout]
  port :mul_out_prdy => [:pipe_p2, :mul_out_prdy]
  port :sub_out_pvld => [:pipe_p2, :sub_out_pvld]
  port [:pipe_p2, :mul_data_out] => :pipe_p2_mul_data_out
  port [:pipe_p2, :mul_out_pvld] => :mul_out_pvld
  port [:pipe_p2, :sub_out_prdy] => :sub_out_prdy

  instance :c_shiftrightsat_su, NvNvdlaHlsShiftrightsatsu
  port :mul_data_out => [:c_shiftrightsat_su, :data_in]
  port :cfg_truncate => [:c_shiftrightsat_su, :shift_num]
  port [:c_shiftrightsat_su, :data_out] => :c_shiftrightsat_su_data_out
  port [:c_shiftrightsat_su, :sat_out] => :sat_dout

  instance :pipe_p3, NvNvdlaSdpHlsCIntPipeP3
  port :nvdla_core_clk => [:pipe_p3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p3, :nvdla_core_rstn]
  port :mul_out_pvld => [:pipe_p3, :mul_out_pvld]
  port :sat_dout => [:pipe_p3, :sat_dout]
  port :tru_dout => [:pipe_p3, :tru_dout]
  port :tru_out_prdy => [:pipe_p3, :tru_out_prdy]
  port [:pipe_p3, :mul_out_prdy] => :mul_out_prdy
  port [:pipe_p3, :sat_out] => :sat_out
  port [:pipe_p3, :tru_out] => :pipe_p3_tru_out
  port [:pipe_p3, :tru_out_pvld] => :tru_out_pvld

  instance :c_saturate_int16, NvNvdlaHlsSaturate
  port :tru_out => [:c_saturate_int16, :data_in]
  port [:c_saturate_int16, :data_out] => :c_saturate_int16_data_out

  instance :c_saturate_int8, NvNvdlaHlsSaturate6
  port :tru_out => [:c_saturate_int8, :data_in]
  port [:c_saturate_int8, :data_out] => :c_saturate_int8_data_out

  instance :pipe_p4, NvNvdlaSdpHlsCIntPipeP4
  port :nvdla_core_clk => [:pipe_p4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p4, :nvdla_core_rstn]
  port :cvt_dout => [:pipe_p4, :cvt_dout]
  port :cvt_out_prdy => [:pipe_p4, :cvt_out_prdy]
  port :cvt_sat => [:pipe_p4, :cvt_sat]
  port :final_out_pvld => [:pipe_p4, :final_out_pvld]
  port [:pipe_p4, :cvt_data_out] => :pipe_p4_cvt_data_out
  port [:pipe_p4, :cvt_out_pvld] => :cvt_out_pvld
  port [:pipe_p4, :cvt_sat_out] => :cvt_sat_out
  port [:pipe_p4, :final_out_prdy] => :final_out_prdy

  behavior do
    cvt_data_mux <= mux(cfg_mode_eql, lit(0, width: 32), cvt_data_in)
    cfg_offset_mux <= mux(cfg_mode_eql, lit(0, width: 32), cfg_offset)
    cfg_scale_mux <= mux(cfg_mode_eql, lit(0, width: 16), cfg_scale)
    sub_dout <= (cvt_data_mux.resize(33, signed: true) - cfg_offset_mux.resize(33, signed: true))
    mul_dout <= (sub_data_out.resize(49, signed: true) * cfg_scale_mux.resize(49, signed: true)).resize(49)
    sub_in_pvld <= mux(cfg_mode_eql, lit(0, width: 1), cvt_in_pvld)
    cvt_in_prdy <= mux(cfg_mode_eql, final_out_prdy, sub_in_prdy)
    tru_out_prdy <= mux(cfg_mode_eql, lit(1, width: 1), final_out_prdy)
    final_out_pvld <= mux(cfg_mode_eql, cvt_in_pvld, tru_out_pvld)
    _cvt_dout_1 = mux((cfg_out_precision.resize(32) == lit(1, width: 32)), dout_int16_sat, cat(dout_int8_sat[7].replicate(8), dout_int8_sat))
    cvt_dout <= mux(cfg_mode_eql, cvt_data_in[15..0], _cvt_dout_1)
    cvt_sat <= mux(cfg_mode_eql, lit(0, width: 1), sat_out)
    sub_data_out <= pipe_p1_sub_data_out
    mul_data_out <= pipe_p2_mul_data_out
    tru_dout <= c_shiftrightsat_su_data_out
    tru_out <= pipe_p3_tru_out
    dout_int16_sat <= c_saturate_int16_data_out
    dout_int8_sat <= c_saturate_int8_data_out
    cvt_data_out <= pipe_p4_cvt_data_out
  end
end
