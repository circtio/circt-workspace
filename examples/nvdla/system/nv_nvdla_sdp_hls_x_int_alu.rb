# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_HLS_X_int_alu.v:2 (fixed configuration)
class NvNvdlaSdpHlsXIntAlu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_HLS_X_int_alu"
  end

  input :alu_data_in, width: 32
  input :alu_in_pvld
  input :alu_op_pvld
  input :alu_out_prdy
  input :cfg_alu_algo, width: 2
  input :cfg_alu_bypass
  input :cfg_alu_op, width: 16
  input :cfg_alu_shift_value, width: 6
  input :cfg_alu_src
  input :chn_alu_op, width: 16
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :alu_data_out, width: 33
  output :alu_in_prdy
  output :alu_op_prdy
  output :alu_out_pvld

  wire :alu_sum, width: 33
  wire :alu_dout, width: 33
  wire :mon_sum_c
  wire :alu_data_ext, width: 33
  wire :alu_data_final, width: 33
  wire :alu_data_reg, width: 32
  wire :alu_data_sync, width: 32
  wire :alu_final_prdy
  wire :alu_final_pvld
  wire :alu_in_srdy
  wire :alu_op_in, width: 16
  wire :alu_op_shift, width: 32
  wire :alu_op_sync, width: 16
  wire :alu_shift_prdy
  wire :alu_shift_pvld
  wire :alu_sync_prdy
  wire :alu_sync_pvld
  wire :operand_ext, width: 33
  wire :operand_shift, width: 32
  wire :x_alu_sync2data_chn1_en
  wire :x_alu_sync2data_chn2_en
  wire :x_alu_sync2data_data1_out, width: 16
  wire :x_alu_sync2data_data2_out, width: 32
  wire :x_alu_shiftleft_su_data_out, width: 32
  wire :pipe_p1_alu_data_reg, width: 32
  wire :pipe_p1_operand_shift, width: 32
  wire :pipe_p2_alu_data_final, width: 33

  instance :x_alu_sync2data, NvNvdlaSdpHlsSync2data, DATA1_WIDTH: 16, DATA2_WIDTH: 32
  port :x_alu_sync2data_chn1_en => [:x_alu_sync2data, :chn1_en]
  port :alu_op_pvld => [:x_alu_sync2data, :chn1_in_pvld]
  port :x_alu_sync2data_chn2_en => [:x_alu_sync2data, :chn2_en]
  port :alu_in_pvld => [:x_alu_sync2data, :chn2_in_pvld]
  port :alu_sync_prdy => [:x_alu_sync2data, :chn_out_prdy]
  port :chn_alu_op => [:x_alu_sync2data, :data1_in]
  port :alu_data_in => [:x_alu_sync2data, :data2_in]
  port [:x_alu_sync2data, :chn1_in_prdy] => :alu_op_prdy
  port [:x_alu_sync2data, :chn2_in_prdy] => :alu_in_srdy
  port [:x_alu_sync2data, :chn_out_pvld] => :alu_sync_pvld
  port [:x_alu_sync2data, :data1_out] => :x_alu_sync2data_data1_out
  port [:x_alu_sync2data, :data2_out] => :x_alu_sync2data_data2_out

  instance :x_alu_shiftleft_su, NvNvdlaHlsShiftleftsu
  port :alu_op_in => [:x_alu_shiftleft_su, :data_in]
  port :cfg_alu_shift_value => [:x_alu_shiftleft_su, :shift_num]
  port [:x_alu_shiftleft_su, :data_out] => :x_alu_shiftleft_su_data_out

  instance :pipe_p1, NvNvdlaSdpHlsXIntAluPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :alu_data_sync => [:pipe_p1, :alu_data_sync]
  port :alu_op_shift => [:pipe_p1, :alu_op_shift]
  port :alu_shift_prdy => [:pipe_p1, :alu_shift_prdy]
  port :alu_sync_pvld => [:pipe_p1, :alu_sync_pvld]
  port [:pipe_p1, :alu_data_reg] => :pipe_p1_alu_data_reg
  port [:pipe_p1, :alu_shift_pvld] => :alu_shift_pvld
  port [:pipe_p1, :alu_sync_prdy] => :alu_sync_prdy
  port [:pipe_p1, :operand_shift] => :pipe_p1_operand_shift

  instance :pipe_p2, NvNvdlaSdpHlsXIntAluPipeP2
  port :nvdla_core_clk => [:pipe_p2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p2, :nvdla_core_rstn]
  port :alu_dout => [:pipe_p2, :alu_dout]
  port :alu_final_prdy => [:pipe_p2, :alu_final_prdy]
  port :alu_shift_pvld => [:pipe_p2, :alu_shift_pvld]
  port [:pipe_p2, :alu_data_final] => :pipe_p2_alu_data_final
  port [:pipe_p2, :alu_final_pvld] => :alu_final_pvld
  port [:pipe_p2, :alu_shift_prdy] => :alu_shift_prdy

  behavior do
    alu_op_in <= mux(cfg_alu_src, alu_op_sync, cfg_alu_op)
    operand_ext <= cat(operand_shift[31].replicate(1), operand_shift)
    alu_data_ext <= cat(alu_data_reg[31].replicate(1), alu_data_reg)
    alu_sum <= (alu_data_ext.resize(34, signed: true) + operand_ext.resize(34, signed: true)).resize(34)[32..0]
    mon_sum_c <= (alu_data_ext.resize(34, signed: true) + operand_ext.resize(34, signed: true)).resize(34)[33]
    alu_dout <= case_expr(cfg_alu_algo.resize(32), {
      0 => mux(alu_data_ext.sgt(operand_ext), alu_data_ext, operand_ext),
      1 => mux(alu_data_ext.slt(operand_ext), alu_data_ext, operand_ext)
    }, default: alu_sum, width: 33)
    alu_in_prdy <= mux(cfg_alu_bypass, alu_out_prdy, alu_in_srdy)
    alu_final_prdy <= mux(cfg_alu_bypass, lit(1, width: 1), alu_out_prdy)
    alu_out_pvld <= mux(cfg_alu_bypass, alu_in_pvld, alu_final_pvld)
    alu_data_out <= mux(cfg_alu_bypass, cat(alu_data_in[31].replicate(1), alu_data_in), alu_data_final)
    x_alu_sync2data_chn1_en <= (cfg_alu_src & (~cfg_alu_bypass))
    x_alu_sync2data_chn2_en <= (~cfg_alu_bypass)
    alu_op_sync <= x_alu_sync2data_data1_out
    alu_data_sync <= x_alu_sync2data_data2_out
    alu_op_shift <= x_alu_shiftleft_su_data_out
    alu_data_reg <= pipe_p1_alu_data_reg
    operand_shift <= pipe_p1_operand_shift
    alu_data_final <= pipe_p2_alu_data_final
  end
end
