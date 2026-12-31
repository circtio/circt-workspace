# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/HLS_cdp_ocvt.v:2 (fixed configuration)
class HlsCdpOcvt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "HLS_cdp_ocvt"
  end

  input :cfg_alu_in_rsc_z, width: 25
  input :cfg_mul_in_rsc_z, width: 16
  input :cfg_truncate_rsc_z, width: 6
  input :chn_data_in_rsc_vz
  input :chn_data_in_rsc_z, width: 25
  input :chn_data_out_rsc_vz
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :chn_data_in_rsc_lz
  output :chn_data_out_rsc_lz
  output :chn_data_out_rsc_z, width: 8

  wire :cfg_alu_in, width: 25
  wire :cfg_alu_reg, width: 25
  wire :cfg_mul_in, width: 16
  wire :cfg_truncate, width: 6
  wire :chn_alu_ext, width: 26
  wire :chn_data_ext, width: 26
  wire :chn_data_in, width: 25
  wire :chn_data_out, width: 8
  wire :chn_data_reg, width: 25
  wire :chn_in_prdy
  wire :chn_in_pvld
  wire :chn_out_prdy
  wire :chn_out_pvld
  wire :mon_sub_c
  wire :mul_data_out, width: 42
  wire :mul_dout, width: 42
  wire :mul_out_prdy
  wire :mul_out_pvld
  wire :sub_data_out, width: 26
  wire :sub_dout, width: 26
  wire :sub_in_prdy
  wire :sub_in_pvld
  wire :sub_out_prdy
  wire :sub_out_pvld
  wire :tru_dout, width: 8
  wire :pipe_p1_cfg_alu_reg, width: 25
  wire :pipe_p1_chn_data_reg, width: 25
  wire :pipe_p2_sub_data_out, width: 26
  wire :pipe_p3_mul_data_out, width: 42
  wire :shiftright_su_data_out, width: 8
  wire :pipe_p4_chn_data_out, width: 8

  instance :pipe_p1, HlsCdpOcvtPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :cfg_alu_in => [:pipe_p1, :cfg_alu_in]
  port :chn_data_in => [:pipe_p1, :chn_data_in]
  port :chn_in_pvld => [:pipe_p1, :chn_in_pvld]
  port :sub_in_prdy => [:pipe_p1, :sub_in_prdy]
  port [:pipe_p1, :cfg_alu_reg] => :pipe_p1_cfg_alu_reg
  port [:pipe_p1, :chn_data_reg] => :pipe_p1_chn_data_reg
  port [:pipe_p1, :chn_in_prdy] => :chn_in_prdy
  port [:pipe_p1, :sub_in_pvld] => :sub_in_pvld

  instance :pipe_p2, HlsCdpOcvtPipeP2
  port :nvdla_core_clk => [:pipe_p2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p2, :nvdla_core_rstn]
  port :sub_dout => [:pipe_p2, :sub_dout]
  port :sub_in_pvld => [:pipe_p2, :sub_in_pvld]
  port :sub_out_prdy => [:pipe_p2, :sub_out_prdy]
  port [:pipe_p2, :sub_data_out] => :pipe_p2_sub_data_out
  port [:pipe_p2, :sub_in_prdy] => :sub_in_prdy
  port [:pipe_p2, :sub_out_pvld] => :sub_out_pvld

  instance :pipe_p3, HlsCdpOcvtPipeP3
  port :nvdla_core_clk => [:pipe_p3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p3, :nvdla_core_rstn]
  port :mul_dout => [:pipe_p3, :mul_dout]
  port :mul_out_prdy => [:pipe_p3, :mul_out_prdy]
  port :sub_out_pvld => [:pipe_p3, :sub_out_pvld]
  port [:pipe_p3, :mul_data_out] => :pipe_p3_mul_data_out
  port [:pipe_p3, :mul_out_pvld] => :mul_out_pvld
  port [:pipe_p3, :sub_out_prdy] => :sub_out_prdy

  instance :shiftright_su, NvNvdlaHlsShiftrightsu18
  port :mul_data_out => [:shiftright_su, :data_in]
  port :cfg_truncate => [:shiftright_su, :shift_num]
  port [:shiftright_su, :data_out] => :shiftright_su_data_out

  instance :pipe_p4, HlsCdpOcvtPipeP4
  port :nvdla_core_clk => [:pipe_p4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p4, :nvdla_core_rstn]
  port :chn_out_prdy => [:pipe_p4, :chn_out_prdy]
  port :mul_out_pvld => [:pipe_p4, :mul_out_pvld]
  port :tru_dout => [:pipe_p4, :tru_dout]
  port [:pipe_p4, :chn_data_out] => :pipe_p4_chn_data_out
  port [:pipe_p4, :chn_out_pvld] => :chn_out_pvld
  port [:pipe_p4, :mul_out_prdy] => :mul_out_prdy

  behavior do
    chn_in_pvld <= chn_data_in_rsc_vz
    chn_out_prdy <= chn_data_out_rsc_vz
    chn_data_in <= chn_data_in_rsc_z
    cfg_alu_in <= cfg_alu_in_rsc_z
    cfg_mul_in <= cfg_mul_in_rsc_z
    cfg_truncate <= cfg_truncate_rsc_z
    chn_data_in_rsc_lz <= chn_in_prdy
    chn_data_out_rsc_lz <= chn_out_pvld
    chn_data_out_rsc_z <= chn_data_out
    chn_data_ext <= cat(chn_data_reg[24].replicate(1), chn_data_reg)
    chn_alu_ext <= cat(cfg_alu_reg[24].replicate(1), cfg_alu_reg)
    sub_dout <= (chn_data_ext.resize(27, signed: true) - chn_alu_ext.resize(27, signed: true))[25..0]
    mon_sub_c <= (chn_data_ext.resize(27, signed: true) - chn_alu_ext.resize(27, signed: true))[26]
    mul_dout <= (sub_data_out.resize(42, signed: true) * cfg_mul_in.resize(42, signed: true)).resize(42)
    cfg_alu_reg <= pipe_p1_cfg_alu_reg
    chn_data_reg <= pipe_p1_chn_data_reg
    sub_data_out <= pipe_p2_sub_data_out
    mul_data_out <= pipe_p3_mul_data_out
    tru_dout <= shiftright_su_data_out
    chn_data_out <= pipe_p4_chn_data_out
  end
end
