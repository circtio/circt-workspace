# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cacc/NV_NVDLA_CACC_calculator.v:2 (fixed configuration)
class NvNvdlaCaccCalculator < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CACC_calculator"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :abuf_rd_data, width: 272
  input :accu_ctrl_pd, width: 13
  input :accu_ctrl_ram_valid
  input :accu_ctrl_valid
  input :cfg_in_en_mask
  input :cfg_is_wg
  input :cfg_truncate, width: 5
  input :mac_a2accu_data0, width: 19
  input :mac_a2accu_data1, width: 19
  input :mac_a2accu_data2, width: 19
  input :mac_a2accu_data3, width: 19
  input :mac_a2accu_mask, width: 4
  input :mac_a2accu_mode
  input :mac_a2accu_pvld
  input :mac_b2accu_data0, width: 19
  input :mac_b2accu_data1, width: 19
  input :mac_b2accu_data2, width: 19
  input :mac_b2accu_data3, width: 19
  input :mac_b2accu_mask, width: 4
  input :mac_b2accu_mode
  input :mac_b2accu_pvld
  input :nvdla_cell_clk
  output :abuf_wr_addr, width: 4
  output :abuf_wr_data, width: 272
  output :abuf_wr_en
  output :dlv_data, width: 256
  output :dlv_mask
  output :dlv_pd, width: 2
  output :dlv_valid
  output :dp2reg_sat_count, width: 32

  wire :abuf_in_data_0, width: 34
  wire :abuf_in_data_1, width: 34
  wire :abuf_in_data_2, width: 34
  wire :abuf_in_data_3, width: 34
  wire :abuf_in_data_4, width: 34
  wire :abuf_in_data_5, width: 34
  wire :abuf_in_data_6, width: 34
  wire :abuf_in_data_7, width: 34
  wire :accu_ctrl_pd_d1, width: 13
  wire :calc_valid_in
  wire :calc_valid_in_d1
  wire :calc_valid_in_d2
  wire :calc_valid_in_d3
  wire :calc_valid
  wire :calc_addr, width: 6
  wire :calc_mode, width: 3
  wire :calc_stripe_end
  wire :calc_channel_end
  wire :calc_layer_end
  wire :calc_dlv_elem_mask
  wire :calc_elem_0, width: 19
  wire :calc_elem_1, width: 19
  wire :calc_elem_2, width: 19
  wire :calc_elem_3, width: 19
  wire :calc_elem_4, width: 19
  wire :calc_elem_5, width: 19
  wire :calc_elem_6, width: 19
  wire :calc_elem_7, width: 19
  wire :calc_in_mask, width: 8
  wire :calc_op_en, width: 8
  wire :calc_op1_vld, width: 8
  wire :calc_dlv_valid
  wire :calc_wr_en
  wire :calc_op0_0, width: 22
  wire :calc_op1_0, width: 34
  wire :calc_op0_1, width: 22
  wire :calc_op1_1, width: 34
  wire :calc_op0_2, width: 22
  wire :calc_op1_2, width: 34
  wire :calc_op0_3, width: 22
  wire :calc_op1_3, width: 34
  wire :calc_op0_4, width: 22
  wire :calc_op1_4, width: 34
  wire :calc_op0_5, width: 22
  wire :calc_op1_5, width: 34
  wire :calc_op0_6, width: 22
  wire :calc_op1_6, width: 34
  wire :calc_op0_7, width: 22
  wire :calc_op1_7, width: 34
  wire :calc_fout_sat, width: 8
  wire :calc_pout_vld, width: 8
  wire :calc_fout_vld, width: 8
  wire :calc_pout_0_sum, width: 34
  wire :calc_fout_0_sum, width: 32
  wire :calc_pout_1_sum, width: 34
  wire :calc_fout_1_sum, width: 32
  wire :calc_pout_2_sum, width: 34
  wire :calc_fout_2_sum, width: 32
  wire :calc_pout_3_sum, width: 34
  wire :calc_fout_3_sum, width: 32
  wire :calc_pout_4_sum, width: 34
  wire :calc_fout_4_sum, width: 32
  wire :calc_pout_5_sum, width: 34
  wire :calc_fout_5_sum, width: 32
  wire :calc_pout_6_sum, width: 34
  wire :calc_fout_6_sum, width: 32
  wire :calc_pout_7_sum, width: 34
  wire :calc_fout_7_sum, width: 32
  wire :calc_valid_d0
  wire :calc_wr_en_d0
  wire :calc_addr_d0, width: 6
  wire :calc_dlv_valid_d0
  wire :calc_stripe_end_d0
  wire :calc_layer_end_d0
  wire :calc_valid_d1
  wire :calc_wr_en_d1
  wire :calc_addr_d1, width: 6
  wire :calc_valid_d2
  wire :calc_wr_en_d2
  wire :calc_addr_d2, width: 6
  wire :calc_valid_out
  wire :calc_wr_en_out
  wire :calc_addr_out, width: 6
  wire :calc_dlv_valid_d1
  wire :calc_stripe_end_d1
  wire :calc_layer_end_d1
  wire :calc_dlv_valid_d2
  wire :calc_stripe_end_d2
  wire :calc_layer_end_d2
  wire :calc_dlv_valid_out
  wire :calc_stripe_end_out
  wire :calc_layer_end_out
  wire :calc_pout_0, width: 34
  wire :calc_pout_1, width: 34
  wire :calc_pout_2, width: 34
  wire :calc_pout_3, width: 34
  wire :calc_pout_4, width: 34
  wire :calc_pout_5, width: 34
  wire :calc_pout_6, width: 34
  wire :calc_pout_7, width: 34
  wire :calc_fout_0, width: 32
  wire :calc_fout_1, width: 32
  wire :calc_fout_2, width: 32
  wire :calc_fout_3, width: 32
  wire :calc_fout_4, width: 32
  wire :calc_fout_5, width: 32
  wire :calc_fout_6, width: 32
  wire :calc_fout_7, width: 32
  wire :abuf_wr_data_w, width: 272
  wire :dlv_data_w, width: 256
  wire :dlv_stripe_end
  wire :dlv_layer_end
  wire :dlv_sat_end_d1
  wire :dlv_sat_bit, width: 8
  wire :dlv_sat_end
  wire :dlv_sat_clr
  wire :dlv_sat_vld_d1
  wire :dlv_sat_bit_d1, width: 8
  wire :dlv_sat_clr_d1
  wire :sat_sum, width: 3
  wire :sat_count_inc, width: 32
  wire :sat_count, width: 32
  wire :sat_carry
  wire :sat_count_w, width: 32
  wire :sat_reg_en
  wire :u_cell_int8_0_in_op_valid
  wire :u_cell_int8_0_in_valid
  wire :u_cell_int8_0_out_final_sat
  wire :u_cell_int8_0_out_final_valid
  wire :u_cell_int8_0_out_partial_valid
  wire :u_cell_int8_1_in_op_valid
  wire :u_cell_int8_1_in_valid
  wire :u_cell_int8_1_out_final_sat
  wire :u_cell_int8_1_out_final_valid
  wire :u_cell_int8_1_out_partial_valid
  wire :u_cell_int8_2_in_op_valid
  wire :u_cell_int8_2_in_valid
  wire :u_cell_int8_2_out_final_sat
  wire :u_cell_int8_2_out_final_valid
  wire :u_cell_int8_2_out_partial_valid
  wire :u_cell_int8_3_in_op_valid
  wire :u_cell_int8_3_in_valid
  wire :u_cell_int8_3_out_final_sat
  wire :u_cell_int8_3_out_final_valid
  wire :u_cell_int8_3_out_partial_valid
  wire :u_cell_int8_4_in_op_valid
  wire :u_cell_int8_4_in_valid
  wire :u_cell_int8_4_out_final_sat
  wire :u_cell_int8_4_out_final_valid
  wire :u_cell_int8_4_out_partial_valid
  wire :u_cell_int8_5_in_op_valid
  wire :u_cell_int8_5_in_valid
  wire :u_cell_int8_5_out_final_sat
  wire :u_cell_int8_5_out_final_valid
  wire :u_cell_int8_5_out_partial_valid
  wire :u_cell_int8_6_in_op_valid
  wire :u_cell_int8_6_in_valid
  wire :u_cell_int8_6_out_final_sat
  wire :u_cell_int8_6_out_final_valid
  wire :u_cell_int8_6_out_partial_valid
  wire :u_cell_int8_7_in_op_valid
  wire :u_cell_int8_7_in_valid
  wire :u_cell_int8_7_out_final_sat
  wire :u_cell_int8_7_out_final_valid
  wire :u_cell_int8_7_out_partial_valid

  instance :u_cell_int8_0, NvNvdlaCaccCalcInt8
  port :nvdla_cell_clk => [:u_cell_int8_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_int8_0, :nvdla_core_rstn]
  port :cfg_truncate => [:u_cell_int8_0, :cfg_truncate]
  port :calc_op0_0 => [:u_cell_int8_0, :in_data]
  port :calc_op1_0 => [:u_cell_int8_0, :in_op]
  port :u_cell_int8_0_in_op_valid => [:u_cell_int8_0, :in_op_valid]
  port :calc_dlv_valid => [:u_cell_int8_0, :in_sel]
  port :u_cell_int8_0_in_valid => [:u_cell_int8_0, :in_valid]
  port [:u_cell_int8_0, :out_final_data] => :calc_fout_0_sum
  port [:u_cell_int8_0, :out_final_sat] => :u_cell_int8_0_out_final_sat
  port [:u_cell_int8_0, :out_final_valid] => :u_cell_int8_0_out_final_valid
  port [:u_cell_int8_0, :out_partial_data] => :calc_pout_0_sum
  port [:u_cell_int8_0, :out_partial_valid] => :u_cell_int8_0_out_partial_valid

  instance :u_cell_int8_1, NvNvdlaCaccCalcInt8
  port :nvdla_cell_clk => [:u_cell_int8_1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_int8_1, :nvdla_core_rstn]
  port :cfg_truncate => [:u_cell_int8_1, :cfg_truncate]
  port :calc_op0_1 => [:u_cell_int8_1, :in_data]
  port :calc_op1_1 => [:u_cell_int8_1, :in_op]
  port :u_cell_int8_1_in_op_valid => [:u_cell_int8_1, :in_op_valid]
  port :calc_dlv_valid => [:u_cell_int8_1, :in_sel]
  port :u_cell_int8_1_in_valid => [:u_cell_int8_1, :in_valid]
  port [:u_cell_int8_1, :out_final_data] => :calc_fout_1_sum
  port [:u_cell_int8_1, :out_final_sat] => :u_cell_int8_1_out_final_sat
  port [:u_cell_int8_1, :out_final_valid] => :u_cell_int8_1_out_final_valid
  port [:u_cell_int8_1, :out_partial_data] => :calc_pout_1_sum
  port [:u_cell_int8_1, :out_partial_valid] => :u_cell_int8_1_out_partial_valid

  instance :u_cell_int8_2, NvNvdlaCaccCalcInt8
  port :nvdla_cell_clk => [:u_cell_int8_2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_int8_2, :nvdla_core_rstn]
  port :cfg_truncate => [:u_cell_int8_2, :cfg_truncate]
  port :calc_op0_2 => [:u_cell_int8_2, :in_data]
  port :calc_op1_2 => [:u_cell_int8_2, :in_op]
  port :u_cell_int8_2_in_op_valid => [:u_cell_int8_2, :in_op_valid]
  port :calc_dlv_valid => [:u_cell_int8_2, :in_sel]
  port :u_cell_int8_2_in_valid => [:u_cell_int8_2, :in_valid]
  port [:u_cell_int8_2, :out_final_data] => :calc_fout_2_sum
  port [:u_cell_int8_2, :out_final_sat] => :u_cell_int8_2_out_final_sat
  port [:u_cell_int8_2, :out_final_valid] => :u_cell_int8_2_out_final_valid
  port [:u_cell_int8_2, :out_partial_data] => :calc_pout_2_sum
  port [:u_cell_int8_2, :out_partial_valid] => :u_cell_int8_2_out_partial_valid

  instance :u_cell_int8_3, NvNvdlaCaccCalcInt8
  port :nvdla_cell_clk => [:u_cell_int8_3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_int8_3, :nvdla_core_rstn]
  port :cfg_truncate => [:u_cell_int8_3, :cfg_truncate]
  port :calc_op0_3 => [:u_cell_int8_3, :in_data]
  port :calc_op1_3 => [:u_cell_int8_3, :in_op]
  port :u_cell_int8_3_in_op_valid => [:u_cell_int8_3, :in_op_valid]
  port :calc_dlv_valid => [:u_cell_int8_3, :in_sel]
  port :u_cell_int8_3_in_valid => [:u_cell_int8_3, :in_valid]
  port [:u_cell_int8_3, :out_final_data] => :calc_fout_3_sum
  port [:u_cell_int8_3, :out_final_sat] => :u_cell_int8_3_out_final_sat
  port [:u_cell_int8_3, :out_final_valid] => :u_cell_int8_3_out_final_valid
  port [:u_cell_int8_3, :out_partial_data] => :calc_pout_3_sum
  port [:u_cell_int8_3, :out_partial_valid] => :u_cell_int8_3_out_partial_valid

  instance :u_cell_int8_4, NvNvdlaCaccCalcInt8
  port :nvdla_cell_clk => [:u_cell_int8_4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_int8_4, :nvdla_core_rstn]
  port :cfg_truncate => [:u_cell_int8_4, :cfg_truncate]
  port :calc_op0_4 => [:u_cell_int8_4, :in_data]
  port :calc_op1_4 => [:u_cell_int8_4, :in_op]
  port :u_cell_int8_4_in_op_valid => [:u_cell_int8_4, :in_op_valid]
  port :calc_dlv_valid => [:u_cell_int8_4, :in_sel]
  port :u_cell_int8_4_in_valid => [:u_cell_int8_4, :in_valid]
  port [:u_cell_int8_4, :out_final_data] => :calc_fout_4_sum
  port [:u_cell_int8_4, :out_final_sat] => :u_cell_int8_4_out_final_sat
  port [:u_cell_int8_4, :out_final_valid] => :u_cell_int8_4_out_final_valid
  port [:u_cell_int8_4, :out_partial_data] => :calc_pout_4_sum
  port [:u_cell_int8_4, :out_partial_valid] => :u_cell_int8_4_out_partial_valid

  instance :u_cell_int8_5, NvNvdlaCaccCalcInt8
  port :nvdla_cell_clk => [:u_cell_int8_5, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_int8_5, :nvdla_core_rstn]
  port :cfg_truncate => [:u_cell_int8_5, :cfg_truncate]
  port :calc_op0_5 => [:u_cell_int8_5, :in_data]
  port :calc_op1_5 => [:u_cell_int8_5, :in_op]
  port :u_cell_int8_5_in_op_valid => [:u_cell_int8_5, :in_op_valid]
  port :calc_dlv_valid => [:u_cell_int8_5, :in_sel]
  port :u_cell_int8_5_in_valid => [:u_cell_int8_5, :in_valid]
  port [:u_cell_int8_5, :out_final_data] => :calc_fout_5_sum
  port [:u_cell_int8_5, :out_final_sat] => :u_cell_int8_5_out_final_sat
  port [:u_cell_int8_5, :out_final_valid] => :u_cell_int8_5_out_final_valid
  port [:u_cell_int8_5, :out_partial_data] => :calc_pout_5_sum
  port [:u_cell_int8_5, :out_partial_valid] => :u_cell_int8_5_out_partial_valid

  instance :u_cell_int8_6, NvNvdlaCaccCalcInt8
  port :nvdla_cell_clk => [:u_cell_int8_6, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_int8_6, :nvdla_core_rstn]
  port :cfg_truncate => [:u_cell_int8_6, :cfg_truncate]
  port :calc_op0_6 => [:u_cell_int8_6, :in_data]
  port :calc_op1_6 => [:u_cell_int8_6, :in_op]
  port :u_cell_int8_6_in_op_valid => [:u_cell_int8_6, :in_op_valid]
  port :calc_dlv_valid => [:u_cell_int8_6, :in_sel]
  port :u_cell_int8_6_in_valid => [:u_cell_int8_6, :in_valid]
  port [:u_cell_int8_6, :out_final_data] => :calc_fout_6_sum
  port [:u_cell_int8_6, :out_final_sat] => :u_cell_int8_6_out_final_sat
  port [:u_cell_int8_6, :out_final_valid] => :u_cell_int8_6_out_final_valid
  port [:u_cell_int8_6, :out_partial_data] => :calc_pout_6_sum
  port [:u_cell_int8_6, :out_partial_valid] => :u_cell_int8_6_out_partial_valid

  instance :u_cell_int8_7, NvNvdlaCaccCalcInt8
  port :nvdla_cell_clk => [:u_cell_int8_7, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cell_int8_7, :nvdla_core_rstn]
  port :cfg_truncate => [:u_cell_int8_7, :cfg_truncate]
  port :calc_op0_7 => [:u_cell_int8_7, :in_data]
  port :calc_op1_7 => [:u_cell_int8_7, :in_op]
  port :u_cell_int8_7_in_op_valid => [:u_cell_int8_7, :in_op_valid]
  port :calc_dlv_valid => [:u_cell_int8_7, :in_sel]
  port :u_cell_int8_7_in_valid => [:u_cell_int8_7, :in_valid]
  port [:u_cell_int8_7, :out_final_data] => :calc_fout_7_sum
  port [:u_cell_int8_7, :out_final_sat] => :u_cell_int8_7_out_final_sat
  port [:u_cell_int8_7, :out_final_valid] => :u_cell_int8_7_out_final_valid
  port [:u_cell_int8_7, :out_partial_data] => :calc_pout_7_sum
  port [:u_cell_int8_7, :out_partial_valid] => :u_cell_int8_7_out_partial_valid

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { accu_ctrl_pd_d1: 0 } do
    accu_ctrl_pd_d1 <= case_expr(accu_ctrl_valid, {
      1 => accu_ctrl_pd,
      0 => accu_ctrl_pd_d1
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk do
    calc_valid_in_d1 <= calc_valid_in
  end

  sequential clock: :nvdla_core_clk do
    calc_valid_in_d2 <= calc_valid_in_d1
  end

  sequential clock: :nvdla_core_clk do
    calc_valid_in_d3 <= calc_valid_in_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_valid_d1: 0 } do
    calc_valid_d1 <= calc_valid_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_wr_en_d1: 0 } do
    calc_wr_en_d1 <= calc_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_addr_d1: 0 } do
    calc_addr_d1 <= case_expr(calc_valid_d0, {
      1 => calc_addr_d0,
      0 => calc_addr_d1
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_valid_d2: 0 } do
    calc_valid_d2 <= calc_valid_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_wr_en_d2: 0 } do
    calc_wr_en_d2 <= calc_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_addr_d2: 0 } do
    calc_addr_d2 <= case_expr(calc_valid_d1, {
      1 => calc_addr_d1,
      0 => calc_addr_d2
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_dlv_valid_d1: 0 } do
    calc_dlv_valid_d1 <= calc_dlv_valid_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_stripe_end_d1: 0 } do
    calc_stripe_end_d1 <= case_expr(calc_dlv_valid_d0, {
      1 => calc_stripe_end_d0,
      0 => calc_stripe_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_layer_end_d1: 0 } do
    calc_layer_end_d1 <= case_expr(calc_dlv_valid_d0, {
      1 => calc_layer_end_d0,
      0 => calc_layer_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_dlv_valid_d2: 0 } do
    calc_dlv_valid_d2 <= calc_dlv_valid_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_stripe_end_d2: 0 } do
    calc_stripe_end_d2 <= case_expr(calc_dlv_valid_d1, {
      1 => calc_stripe_end_d1,
      0 => calc_stripe_end_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { calc_layer_end_d2: 0 } do
    calc_layer_end_d2 <= case_expr(calc_dlv_valid_d1, {
      1 => calc_layer_end_d1,
      0 => calc_layer_end_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { abuf_wr_en: 0 } do
    abuf_wr_en <= calc_wr_en_out
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { abuf_wr_addr: 0 } do
    abuf_wr_addr <= case_expr(calc_wr_en_out, {
      1 => calc_addr_out[3..0],
      0 => abuf_wr_addr
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk do
    abuf_wr_data <= case_expr(calc_wr_en_out, {
      1 => abuf_wr_data_w,
      0 => abuf_wr_data
    }, default: lit(0, width: 272), width: 272)
  end

  sequential clock: :nvdla_core_clk do
    dlv_data <= case_expr(calc_dlv_valid_out, {
      1 => dlv_data_w,
      0 => dlv_data
    }, default: lit(0, width: 256), width: 256)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_valid: 0 } do
    dlv_valid <= calc_dlv_valid_out
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_mask: 0 } do
    dlv_mask <= calc_dlv_valid_out
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_stripe_end: 0 } do
    dlv_stripe_end <= case_expr(calc_dlv_valid_out, {
      1 => calc_stripe_end_out,
      0 => dlv_stripe_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_layer_end: 0 } do
    dlv_layer_end <= case_expr(calc_dlv_valid_out, {
      1 => calc_layer_end_out,
      0 => dlv_layer_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_sat_vld_d1: 0 } do
    dlv_sat_vld_d1 <= calc_dlv_valid_out
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_sat_end_d1: 1 } do
    dlv_sat_end_d1 <= case_expr(calc_dlv_valid_out, {
      1 => dlv_sat_end,
      0 => dlv_sat_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_sat_bit_d1: 0 } do
    dlv_sat_bit_d1 <= case_expr(calc_dlv_valid_out, {
      1 => dlv_sat_bit,
      0 => dlv_sat_bit_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_sat_clr_d1: 0 } do
    dlv_sat_clr_d1 <= dlv_sat_clr
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sat_count: 0 } do
    sat_count <= case_expr(sat_reg_en, {
      1 => sat_count_w,
      0 => sat_count
    }, default: lit(0, width: 32), width: 32)
  end

  behavior do
    abuf_in_data_0 <= abuf_rd_data[33..0]
    abuf_in_data_1 <= abuf_rd_data[67..34]
    abuf_in_data_2 <= abuf_rd_data[101..68]
    abuf_in_data_3 <= abuf_rd_data[135..102]
    abuf_in_data_4 <= abuf_rd_data[169..136]
    abuf_in_data_5 <= abuf_rd_data[203..170]
    abuf_in_data_6 <= abuf_rd_data[237..204]
    abuf_in_data_7 <= abuf_rd_data[271..238]
    calc_valid_in <= (mac_b2accu_pvld | mac_a2accu_pvld)
    calc_valid <= calc_valid_in_d3
    calc_addr <= accu_ctrl_pd_d1[5..0]
    calc_mode <= accu_ctrl_pd_d1[8..6]
    calc_stripe_end <= accu_ctrl_pd_d1[9]
    calc_channel_end <= accu_ctrl_pd_d1[10]
    calc_layer_end <= accu_ctrl_pd_d1[11]
    calc_dlv_elem_mask <= accu_ctrl_pd_d1[12]
    calc_elem_0 <= mac_a2accu_data0
    calc_elem_1 <= mac_a2accu_data1
    calc_elem_2 <= mac_a2accu_data2
    calc_elem_3 <= mac_a2accu_data3
    calc_elem_4 <= mac_b2accu_data0
    calc_elem_5 <= mac_b2accu_data1
    calc_elem_6 <= mac_b2accu_data2
    calc_elem_7 <= mac_b2accu_data3
    calc_in_mask <= cat(mac_b2accu_mask, mac_a2accu_mask)
    calc_op_en <= (calc_in_mask & cfg_in_en_mask.replicate(8))
    calc_op1_vld <= (calc_in_mask & (cfg_in_en_mask & accu_ctrl_ram_valid).replicate(8))
    calc_dlv_valid <= (calc_valid & calc_channel_end)
    calc_wr_en <= (calc_valid & (~calc_channel_end))
    calc_op0_0 <= cat(calc_elem_0[18].replicate(3), calc_elem_0)
    calc_op1_0 <= abuf_in_data_0
    calc_op0_1 <= cat(calc_elem_1[18].replicate(3), calc_elem_1)
    calc_op1_1 <= abuf_in_data_1
    calc_op0_2 <= cat(calc_elem_2[18].replicate(3), calc_elem_2)
    calc_op1_2 <= abuf_in_data_2
    calc_op0_3 <= cat(calc_elem_3[18].replicate(3), calc_elem_3)
    calc_op1_3 <= abuf_in_data_3
    calc_op0_4 <= cat(calc_elem_4[18].replicate(3), calc_elem_4)
    calc_op1_4 <= abuf_in_data_4
    calc_op0_5 <= cat(calc_elem_5[18].replicate(3), calc_elem_5)
    calc_op1_5 <= abuf_in_data_5
    calc_op0_6 <= cat(calc_elem_6[18].replicate(3), calc_elem_6)
    calc_op1_6 <= abuf_in_data_6
    calc_op0_7 <= cat(calc_elem_7[18].replicate(3), calc_elem_7)
    calc_op1_7 <= abuf_in_data_7
    calc_valid_d0 <= calc_valid
    calc_wr_en_d0 <= calc_wr_en
    calc_addr_d0 <= calc_addr
    calc_dlv_valid_d0 <= calc_dlv_valid
    calc_stripe_end_d0 <= calc_stripe_end
    calc_layer_end_d0 <= calc_layer_end
    calc_valid_out <= calc_valid_d2
    calc_wr_en_out <= calc_wr_en_d2
    calc_addr_out <= calc_addr_d2
    calc_dlv_valid_out <= calc_dlv_valid_d2
    calc_stripe_end_out <= calc_stripe_end_d2
    calc_layer_end_out <= calc_layer_end_d2
    calc_pout_0 <= (u_cell_int8_0_out_partial_valid.replicate(34) & calc_pout_0_sum)
    calc_pout_1 <= (u_cell_int8_1_out_partial_valid.replicate(34) & calc_pout_1_sum)
    calc_pout_2 <= (u_cell_int8_2_out_partial_valid.replicate(34) & calc_pout_2_sum)
    calc_pout_3 <= (u_cell_int8_3_out_partial_valid.replicate(34) & calc_pout_3_sum)
    calc_pout_4 <= (u_cell_int8_4_out_partial_valid.replicate(34) & calc_pout_4_sum)
    calc_pout_5 <= (u_cell_int8_5_out_partial_valid.replicate(34) & calc_pout_5_sum)
    calc_pout_6 <= (u_cell_int8_6_out_partial_valid.replicate(34) & calc_pout_6_sum)
    calc_pout_7 <= (u_cell_int8_7_out_partial_valid.replicate(34) & calc_pout_7_sum)
    calc_fout_0 <= (u_cell_int8_0_out_final_valid.replicate(32) & calc_fout_0_sum)
    calc_fout_1 <= (u_cell_int8_1_out_final_valid.replicate(32) & calc_fout_1_sum)
    calc_fout_2 <= (u_cell_int8_2_out_final_valid.replicate(32) & calc_fout_2_sum)
    calc_fout_3 <= (u_cell_int8_3_out_final_valid.replicate(32) & calc_fout_3_sum)
    calc_fout_4 <= (u_cell_int8_4_out_final_valid.replicate(32) & calc_fout_4_sum)
    calc_fout_5 <= (u_cell_int8_5_out_final_valid.replicate(32) & calc_fout_5_sum)
    calc_fout_6 <= (u_cell_int8_6_out_final_valid.replicate(32) & calc_fout_6_sum)
    calc_fout_7 <= (u_cell_int8_7_out_final_valid.replicate(32) & calc_fout_7_sum)
    dlv_sat_bit <= calc_fout_sat
    dlv_sat_end <= (calc_layer_end_out & calc_stripe_end_out)
    dlv_sat_clr <= ((calc_dlv_valid_out & (~dlv_sat_end)) & dlv_sat_end_d1)
    _sat_sum_1 = ((dlv_sat_bit_d1[0].resize(3) + dlv_sat_bit_d1[1].resize(3)).resize(3) + dlv_sat_bit_d1[2].resize(3)).resize(3)
    _sat_sum_2 = (((_sat_sum_1 + dlv_sat_bit_d1[3].resize(3)).resize(3) + dlv_sat_bit_d1[4].resize(3)).resize(3) + dlv_sat_bit_d1[5].resize(3)).resize(3)
    sat_sum <= ((_sat_sum_2 + dlv_sat_bit_d1[6].resize(3)).resize(3) + dlv_sat_bit_d1[7].resize(3)).resize(3)
    sat_count_inc <= (sat_count.resize(33) + sat_sum.resize(33)).resize(33)[31..0]
    sat_carry <= (sat_count.resize(33) + sat_sum.resize(33)).resize(33)[32]
    sat_count_w <= mux(dlv_sat_clr_d1, cat(lit(0, width: 24), sat_sum).resize(32), mux(sat_carry, lit(0xffffffff, width: 32), sat_count_inc))
    sat_reg_en <= (dlv_sat_vld_d1 & (reduce_or(sat_sum) | dlv_sat_clr_d1))
    dp2reg_sat_count <= sat_count
    u_cell_int8_0_in_op_valid <= calc_op1_vld[0]
    u_cell_int8_0_in_valid <= calc_op_en[0]
    u_cell_int8_1_in_op_valid <= calc_op1_vld[1]
    u_cell_int8_1_in_valid <= calc_op_en[1]
    u_cell_int8_2_in_op_valid <= calc_op1_vld[2]
    u_cell_int8_2_in_valid <= calc_op_en[2]
    u_cell_int8_3_in_op_valid <= calc_op1_vld[3]
    u_cell_int8_3_in_valid <= calc_op_en[3]
    u_cell_int8_4_in_op_valid <= calc_op1_vld[4]
    u_cell_int8_4_in_valid <= calc_op_en[4]
    u_cell_int8_5_in_op_valid <= calc_op1_vld[5]
    u_cell_int8_5_in_valid <= calc_op_en[5]
    u_cell_int8_6_in_op_valid <= calc_op1_vld[6]
    u_cell_int8_6_in_valid <= calc_op_en[6]
    u_cell_int8_7_in_op_valid <= calc_op1_vld[7]
    u_cell_int8_7_in_valid <= calc_op_en[7]
    abuf_wr_data_w <= cat(
      calc_pout_7, calc_pout_6, calc_pout_5, calc_pout_4, calc_pout_3, calc_pout_2, calc_pout_1,
      calc_pout_0
    )
    dlv_data_w <= cat(
      calc_fout_7, calc_fout_6, calc_fout_5, calc_fout_4, calc_fout_3, calc_fout_2, calc_fout_1,
      calc_fout_0
    )
    dlv_pd <= cat(dlv_layer_end, dlv_stripe_end)
    calc_fout_sat <= cat(
      u_cell_int8_7_out_final_sat, u_cell_int8_6_out_final_sat, u_cell_int8_5_out_final_sat,
      u_cell_int8_4_out_final_sat, u_cell_int8_3_out_final_sat, u_cell_int8_2_out_final_sat,
      u_cell_int8_1_out_final_sat, u_cell_int8_0_out_final_sat
    )
    calc_fout_vld <= cat(
      u_cell_int8_7_out_final_valid, u_cell_int8_6_out_final_valid, u_cell_int8_5_out_final_valid,
      u_cell_int8_4_out_final_valid, u_cell_int8_3_out_final_valid, u_cell_int8_2_out_final_valid,
      u_cell_int8_1_out_final_valid, u_cell_int8_0_out_final_valid
    )
    calc_pout_vld <= cat(
      u_cell_int8_7_out_partial_valid, u_cell_int8_6_out_partial_valid,
      u_cell_int8_5_out_partial_valid, u_cell_int8_4_out_partial_valid,
      u_cell_int8_3_out_partial_valid, u_cell_int8_2_out_partial_valid,
      u_cell_int8_1_out_partial_valid, u_cell_int8_0_out_partial_valid
    )
  end
end
