# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_CVT_cell.v:2 (fixed configuration)
class NvNvdlaCdmaCvtCell < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_CDMA_CVT_cell"
  end

  input :cfg_mul_in_rsc_z, width: 16
  input :cfg_in_precision, width: 2
  input :cfg_out_precision, width: 2
  input :cfg_truncate, width: 6
  input :chn_alu_in_rsc_vz
  input :chn_alu_in_rsc_z, width: 16
  input :chn_data_in_rsc_vz
  input :chn_data_in_rsc_z, width: 17
  input :chn_data_out_rsc_vz
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :chn_alu_in_rsc_lz
  output :chn_data_in_rsc_lz
  output :chn_data_out_rsc_lz
  output :chn_data_out_rsc_z, width: 16

  wire :cfg_mul_in, width: 16
  wire :chn_alu_ext, width: 18
  wire :chn_alu_in, width: 16
  wire :chn_alu_prdy
  wire :chn_alu_pvld
  wire :chn_data_ext, width: 18
  wire :chn_data_in, width: 17
  wire :chn_data_out, width: 16
  wire :chn_dout, width: 16
  wire :chn_in_prdy
  wire :chn_in_pvld
  wire :chn_out_prdy
  wire :chn_out_pvld
  wire :chn_sync_prdy
  wire :chn_sync_pvld
  wire :dout_int16_sat, width: 16
  wire :dout_int8_sat, width: 8
  wire :mon_sub_c
  wire :mul_data_out, width: 34
  wire :mul_dout, width: 34
  wire :mul_out_prdy
  wire :mul_out_pvld
  wire :sub_data_out, width: 18
  wire :sub_dout, width: 18
  wire :sub_out_prdy
  wire :sub_out_pvld
  wire :tru_data_out, width: 17
  wire :tru_dout, width: 17
  wire :tru_out_prdy
  wire :tru_out_pvld
  wire :pipe_p1_sub_data_out, width: 18
  wire :pipe_p2_mul_data_out, width: 34
  wire :u_shiftright_su_data_out, width: 17
  wire :u_saturate_int16_data_out, width: 16
  wire :u_saturate_int8_data_out, width: 8
  wire :pipe_p3_chn_data_out, width: 16

  instance :pipe_p1, NvNvdlaCdmaCvtCellPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :chn_sync_pvld => [:pipe_p1, :chn_sync_pvld]
  port :sub_dout => [:pipe_p1, :sub_dout]
  port :sub_out_prdy => [:pipe_p1, :sub_out_prdy]
  port [:pipe_p1, :chn_sync_prdy] => :chn_sync_prdy
  port [:pipe_p1, :sub_data_out] => :pipe_p1_sub_data_out
  port [:pipe_p1, :sub_out_pvld] => :sub_out_pvld

  instance :pipe_p2, NvNvdlaCdmaCvtCellPipeP2
  port :nvdla_core_clk => [:pipe_p2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p2, :nvdla_core_rstn]
  port :mul_dout => [:pipe_p2, :mul_dout]
  port :mul_out_prdy => [:pipe_p2, :mul_out_prdy]
  port :sub_out_pvld => [:pipe_p2, :sub_out_pvld]
  port [:pipe_p2, :mul_data_out] => :pipe_p2_mul_data_out
  port [:pipe_p2, :mul_out_pvld] => :mul_out_pvld
  port [:pipe_p2, :sub_out_prdy] => :sub_out_prdy

  instance :u_shiftright_su, NvNvdlaHlsShiftrightsu
  port :mul_data_out => [:u_shiftright_su, :data_in]
  port :cfg_truncate => [:u_shiftright_su, :shift_num]
  port [:u_shiftright_su, :data_out] => :u_shiftright_su_data_out

  instance :u_saturate_int16, NvNvdlaHlsSaturate
  port :tru_data_out => [:u_saturate_int16, :data_in]
  port [:u_saturate_int16, :data_out] => :u_saturate_int16_data_out

  instance :u_saturate_int8, NvNvdlaHlsSaturate6
  port :tru_data_out => [:u_saturate_int8, :data_in]
  port [:u_saturate_int8, :data_out] => :u_saturate_int8_data_out

  instance :pipe_p3, NvNvdlaCdmaCvtCellPipeP3
  port :nvdla_core_clk => [:pipe_p3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p3, :nvdla_core_rstn]
  port :chn_dout => [:pipe_p3, :chn_dout]
  port :chn_out_prdy => [:pipe_p3, :chn_out_prdy]
  port :tru_out_pvld => [:pipe_p3, :tru_out_pvld]
  port [:pipe_p3, :chn_data_out] => :pipe_p3_chn_data_out
  port [:pipe_p3, :chn_out_pvld] => :chn_out_pvld
  port [:pipe_p3, :tru_out_prdy] => :tru_out_prdy

  behavior do
    chn_in_pvld <= chn_data_in_rsc_vz
    chn_alu_pvld <= chn_alu_in_rsc_vz
    chn_data_in <= chn_data_in_rsc_z
    chn_alu_in <= chn_alu_in_rsc_z
    cfg_mul_in <= cfg_mul_in_rsc_z
    chn_out_prdy <= chn_data_out_rsc_vz
    chn_data_in_rsc_lz <= chn_in_prdy
    chn_alu_in_rsc_lz <= chn_alu_prdy
    chn_data_out_rsc_lz <= chn_out_pvld
    chn_data_out_rsc_z <= chn_data_out
    chn_sync_pvld <= (chn_alu_pvld & chn_in_pvld)
    chn_alu_prdy <= (chn_sync_prdy & chn_in_pvld)
    chn_in_prdy <= (chn_sync_prdy & chn_alu_pvld)
    chn_data_ext <= cat(chn_data_in[16].replicate(1), chn_data_in)
    chn_alu_ext <= cat(chn_alu_in[15].replicate(2), chn_alu_in)
    sub_dout <= (chn_data_ext.resize(19, signed: true) - chn_alu_ext.resize(19, signed: true))[17..0]
    mon_sub_c <= (chn_data_ext.resize(19, signed: true) - chn_alu_ext.resize(19, signed: true))[18]
    mul_dout <= (sub_data_out.resize(34, signed: true) * cfg_mul_in.resize(34, signed: true)).resize(34)
    tru_data_out <= tru_dout
    tru_out_pvld <= mul_out_pvld
    mul_out_prdy <= tru_out_prdy
    chn_dout <= mux((cfg_out_precision.resize(32) == lit(1, width: 32)), dout_int16_sat, cat(dout_int8_sat[7].replicate(8), dout_int8_sat))
    sub_data_out <= pipe_p1_sub_data_out
    mul_data_out <= pipe_p2_mul_data_out
    tru_dout <= u_shiftright_su_data_out
    dout_int16_sat <= u_saturate_int16_data_out
    dout_int8_sat <= u_saturate_int8_data_out
    chn_data_out <= pipe_p3_chn_data_out
  end
end
