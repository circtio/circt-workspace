# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cmac/NV_NVDLA_CMAC_CORE_rt_in.v:2 (fixed configuration)
class NvNvdlaCmacCoreRtIn < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CMAC_CORE_rt_in"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :sc2mac_dat_data0, width: 8
  input :sc2mac_dat_data1, width: 8
  input :sc2mac_dat_data2, width: 8
  input :sc2mac_dat_data3, width: 8
  input :sc2mac_dat_data4, width: 8
  input :sc2mac_dat_data5, width: 8
  input :sc2mac_dat_data6, width: 8
  input :sc2mac_dat_data7, width: 8
  output :in_dat_data0, width: 8
  output :in_dat_data1, width: 8
  output :in_dat_data2, width: 8
  output :in_dat_data3, width: 8
  output :in_dat_data4, width: 8
  output :in_dat_data5, width: 8
  output :in_dat_data6, width: 8
  output :in_dat_data7, width: 8
  input :sc2mac_dat_mask, width: 8
  input :sc2mac_dat_pd, width: 9
  input :sc2mac_dat_pvld
  input :sc2mac_wt_data0, width: 8
  input :sc2mac_wt_data1, width: 8
  input :sc2mac_wt_data2, width: 8
  input :sc2mac_wt_data3, width: 8
  input :sc2mac_wt_data4, width: 8
  input :sc2mac_wt_data5, width: 8
  input :sc2mac_wt_data6, width: 8
  input :sc2mac_wt_data7, width: 8
  output :in_wt_data0, width: 8
  output :in_wt_data1, width: 8
  output :in_wt_data2, width: 8
  output :in_wt_data3, width: 8
  output :in_wt_data4, width: 8
  output :in_wt_data5, width: 8
  output :in_wt_data6, width: 8
  output :in_wt_data7, width: 8
  input :sc2mac_wt_mask, width: 8
  input :sc2mac_wt_pvld
  input :sc2mac_wt_sel, width: 4
  output :in_dat_mask, width: 8
  output :in_dat_pd, width: 9
  output :in_dat_pvld
  output :in_dat_stripe_end
  output :in_dat_stripe_st
  output :in_wt_mask, width: 8
  output :in_wt_pvld
  output :in_wt_sel, width: 4

  wire :in_rt_dat_pvld_d0
  wire :in_rt_dat_mask_d0, width: 8
  wire :in_rt_dat_pd_d0, width: 9
  wire :in_rt_dat_data_d0, width: 64
  wire :in_rt_dat_pvld_d1
  wire :in_rt_dat_mask_d1, width: 8
  wire :in_rt_dat_pd_d1, width: 9
  wire :in_rt_dat_data_d1, width: 64
  wire :in_rt_dat_pvld_d2
  wire :in_rt_dat_mask_d2, width: 8
  wire :in_rt_dat_pd_d2, width: 9
  wire :in_rt_dat_data_d2, width: 64
  wire :in_rt_wt_data_d0, width: 64
  wire :in_rt_wt_mask_d0, width: 8
  wire :in_rt_wt_pvld_d0
  wire :in_rt_wt_sel_d0, width: 4
  wire :in_rt_wt_data_d1, width: 64
  wire :in_rt_wt_mask_d1, width: 8
  wire :in_rt_wt_pvld_d1
  wire :in_rt_wt_sel_d1, width: 4
  wire :in_rt_wt_data_d2, width: 64
  wire :in_rt_wt_mask_d2, width: 8
  wire :in_rt_wt_pvld_d2
  wire :in_rt_wt_sel_d2, width: 4
  wire :in_rt_dat_data0_d0, width: 8
  wire :in_rt_dat_data1_d0, width: 8
  wire :in_rt_dat_data2_d0, width: 8
  wire :in_rt_dat_data3_d0, width: 8
  wire :in_rt_dat_data4_d0, width: 8
  wire :in_rt_dat_data5_d0, width: 8
  wire :in_rt_dat_data6_d0, width: 8
  wire :in_rt_dat_data7_d0, width: 8
  wire :in_rt_wt_data0_d0, width: 8
  wire :in_rt_wt_data1_d0, width: 8
  wire :in_rt_wt_data2_d0, width: 8
  wire :in_rt_wt_data3_d0, width: 8
  wire :in_rt_wt_data4_d0, width: 8
  wire :in_rt_wt_data5_d0, width: 8
  wire :in_rt_wt_data6_d0, width: 8
  wire :in_rt_wt_data7_d0, width: 8
  wire :in_rt_dat_data0_d1, width: 8
  wire :in_rt_dat_data1_d1, width: 8
  wire :in_rt_dat_data2_d1, width: 8
  wire :in_rt_dat_data3_d1, width: 8
  wire :in_rt_dat_data4_d1, width: 8
  wire :in_rt_dat_data5_d1, width: 8
  wire :in_rt_dat_data6_d1, width: 8
  wire :in_rt_dat_data7_d1, width: 8
  wire :in_rt_wt_data0_d1, width: 8
  wire :in_rt_wt_data1_d1, width: 8
  wire :in_rt_wt_data2_d1, width: 8
  wire :in_rt_wt_data3_d1, width: 8
  wire :in_rt_wt_data4_d1, width: 8
  wire :in_rt_wt_data5_d1, width: 8
  wire :in_rt_wt_data6_d1, width: 8
  wire :in_rt_wt_data7_d1, width: 8
  wire :in_rt_dat_data0_d2, width: 8
  wire :in_rt_dat_data1_d2, width: 8
  wire :in_rt_dat_data2_d2, width: 8
  wire :in_rt_dat_data3_d2, width: 8
  wire :in_rt_dat_data4_d2, width: 8
  wire :in_rt_dat_data5_d2, width: 8
  wire :in_rt_dat_data6_d2, width: 8
  wire :in_rt_dat_data7_d2, width: 8
  wire :in_rt_wt_data0_d2, width: 8
  wire :in_rt_wt_data1_d2, width: 8
  wire :in_rt_wt_data2_d2, width: 8
  wire :in_rt_wt_data3_d2, width: 8
  wire :in_rt_wt_data4_d2, width: 8
  wire :in_rt_wt_data5_d2, width: 8
  wire :in_rt_wt_data6_d2, width: 8
  wire :in_rt_wt_data7_d2, width: 8

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_dat_pvld_d1: 0 } do
    in_rt_dat_pvld_d1 <= in_rt_dat_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_dat_mask_d1: 0 } do
    in_rt_dat_mask_d1 <= case_expr((in_rt_dat_pvld_d0 | in_rt_dat_pvld_d1), {
      1 => in_rt_dat_mask_d0,
      0 => in_rt_dat_mask_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_dat_pd_d1: 0 } do
    in_rt_dat_pd_d1 <= case_expr((in_rt_dat_pvld_d0 | in_rt_dat_pvld_d1), {
      1 => in_rt_dat_pd_d0,
      0 => in_rt_dat_pd_d1
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data0_d1 <= case_expr(in_rt_dat_mask_d0[0], {
      1 => in_rt_dat_data0_d0,
      0 => in_rt_dat_data0_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data1_d1 <= case_expr(in_rt_dat_mask_d0[1], {
      1 => in_rt_dat_data1_d0,
      0 => in_rt_dat_data1_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data2_d1 <= case_expr(in_rt_dat_mask_d0[2], {
      1 => in_rt_dat_data2_d0,
      0 => in_rt_dat_data2_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data3_d1 <= case_expr(in_rt_dat_mask_d0[3], {
      1 => in_rt_dat_data3_d0,
      0 => in_rt_dat_data3_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data4_d1 <= case_expr(in_rt_dat_mask_d0[4], {
      1 => in_rt_dat_data4_d0,
      0 => in_rt_dat_data4_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data5_d1 <= case_expr(in_rt_dat_mask_d0[5], {
      1 => in_rt_dat_data5_d0,
      0 => in_rt_dat_data5_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data6_d1 <= case_expr(in_rt_dat_mask_d0[6], {
      1 => in_rt_dat_data6_d0,
      0 => in_rt_dat_data6_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data7_d1 <= case_expr(in_rt_dat_mask_d0[7], {
      1 => in_rt_dat_data7_d0,
      0 => in_rt_dat_data7_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_wt_pvld_d1: 0 } do
    in_rt_wt_pvld_d1 <= in_rt_wt_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_wt_mask_d1: 0 } do
    in_rt_wt_mask_d1 <= case_expr((in_rt_wt_pvld_d0 | in_rt_wt_pvld_d1), {
      1 => in_rt_wt_mask_d0,
      0 => in_rt_wt_mask_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_wt_sel_d1: 0 } do
    in_rt_wt_sel_d1 <= case_expr((in_rt_wt_pvld_d0 | in_rt_wt_pvld_d1), {
      1 => in_rt_wt_sel_d0,
      0 => in_rt_wt_sel_d1
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data0_d1 <= case_expr(in_rt_wt_mask_d0[0], {
      1 => in_rt_wt_data0_d0,
      0 => in_rt_wt_data0_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data1_d1 <= case_expr(in_rt_wt_mask_d0[1], {
      1 => in_rt_wt_data1_d0,
      0 => in_rt_wt_data1_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data2_d1 <= case_expr(in_rt_wt_mask_d0[2], {
      1 => in_rt_wt_data2_d0,
      0 => in_rt_wt_data2_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data3_d1 <= case_expr(in_rt_wt_mask_d0[3], {
      1 => in_rt_wt_data3_d0,
      0 => in_rt_wt_data3_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data4_d1 <= case_expr(in_rt_wt_mask_d0[4], {
      1 => in_rt_wt_data4_d0,
      0 => in_rt_wt_data4_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data5_d1 <= case_expr(in_rt_wt_mask_d0[5], {
      1 => in_rt_wt_data5_d0,
      0 => in_rt_wt_data5_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data6_d1 <= case_expr(in_rt_wt_mask_d0[6], {
      1 => in_rt_wt_data6_d0,
      0 => in_rt_wt_data6_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data7_d1 <= case_expr(in_rt_wt_mask_d0[7], {
      1 => in_rt_wt_data7_d0,
      0 => in_rt_wt_data7_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_dat_pvld_d2: 0 } do
    in_rt_dat_pvld_d2 <= in_rt_dat_pvld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_dat_mask_d2: 0 } do
    in_rt_dat_mask_d2 <= case_expr((in_rt_dat_pvld_d1 | in_rt_dat_pvld_d2), {
      1 => in_rt_dat_mask_d1,
      0 => in_rt_dat_mask_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_dat_pd_d2: 0 } do
    in_rt_dat_pd_d2 <= case_expr((in_rt_dat_pvld_d1 | in_rt_dat_pvld_d2), {
      1 => in_rt_dat_pd_d1,
      0 => in_rt_dat_pd_d2
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data0_d2 <= case_expr(in_rt_dat_mask_d1[0], {
      1 => in_rt_dat_data0_d1,
      0 => in_rt_dat_data0_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data1_d2 <= case_expr(in_rt_dat_mask_d1[1], {
      1 => in_rt_dat_data1_d1,
      0 => in_rt_dat_data1_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data2_d2 <= case_expr(in_rt_dat_mask_d1[2], {
      1 => in_rt_dat_data2_d1,
      0 => in_rt_dat_data2_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data3_d2 <= case_expr(in_rt_dat_mask_d1[3], {
      1 => in_rt_dat_data3_d1,
      0 => in_rt_dat_data3_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data4_d2 <= case_expr(in_rt_dat_mask_d1[4], {
      1 => in_rt_dat_data4_d1,
      0 => in_rt_dat_data4_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data5_d2 <= case_expr(in_rt_dat_mask_d1[5], {
      1 => in_rt_dat_data5_d1,
      0 => in_rt_dat_data5_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data6_d2 <= case_expr(in_rt_dat_mask_d1[6], {
      1 => in_rt_dat_data6_d1,
      0 => in_rt_dat_data6_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_dat_data7_d2 <= case_expr(in_rt_dat_mask_d1[7], {
      1 => in_rt_dat_data7_d1,
      0 => in_rt_dat_data7_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_wt_pvld_d2: 0 } do
    in_rt_wt_pvld_d2 <= in_rt_wt_pvld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_wt_mask_d2: 0 } do
    in_rt_wt_mask_d2 <= case_expr((in_rt_wt_pvld_d1 | in_rt_wt_pvld_d2), {
      1 => in_rt_wt_mask_d1,
      0 => in_rt_wt_mask_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { in_rt_wt_sel_d2: 0 } do
    in_rt_wt_sel_d2 <= case_expr((in_rt_wt_pvld_d1 | in_rt_wt_pvld_d2), {
      1 => in_rt_wt_sel_d1,
      0 => in_rt_wt_sel_d2
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data0_d2 <= case_expr(in_rt_wt_mask_d1[0], {
      1 => in_rt_wt_data0_d1,
      0 => in_rt_wt_data0_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data1_d2 <= case_expr(in_rt_wt_mask_d1[1], {
      1 => in_rt_wt_data1_d1,
      0 => in_rt_wt_data1_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data2_d2 <= case_expr(in_rt_wt_mask_d1[2], {
      1 => in_rt_wt_data2_d1,
      0 => in_rt_wt_data2_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data3_d2 <= case_expr(in_rt_wt_mask_d1[3], {
      1 => in_rt_wt_data3_d1,
      0 => in_rt_wt_data3_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data4_d2 <= case_expr(in_rt_wt_mask_d1[4], {
      1 => in_rt_wt_data4_d1,
      0 => in_rt_wt_data4_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data5_d2 <= case_expr(in_rt_wt_mask_d1[5], {
      1 => in_rt_wt_data5_d1,
      0 => in_rt_wt_data5_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data6_d2 <= case_expr(in_rt_wt_mask_d1[6], {
      1 => in_rt_wt_data6_d1,
      0 => in_rt_wt_data6_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    in_rt_wt_data7_d2 <= case_expr(in_rt_wt_mask_d1[7], {
      1 => in_rt_wt_data7_d1,
      0 => in_rt_wt_data7_d2
    }, default: lit(0, width: 8), width: 8)
  end

  behavior do
    in_rt_dat_pvld_d0 <= sc2mac_dat_pvld
    in_rt_dat_mask_d0 <= sc2mac_dat_mask
    in_rt_dat_pd_d0 <= sc2mac_dat_pd
    in_rt_wt_pvld_d0 <= sc2mac_wt_pvld
    in_rt_wt_mask_d0 <= sc2mac_wt_mask
    in_rt_wt_sel_d0 <= sc2mac_wt_sel
    in_rt_dat_data0_d0 <= sc2mac_dat_data0
    in_rt_dat_data1_d0 <= sc2mac_dat_data1
    in_rt_dat_data2_d0 <= sc2mac_dat_data2
    in_rt_dat_data3_d0 <= sc2mac_dat_data3
    in_rt_dat_data4_d0 <= sc2mac_dat_data4
    in_rt_dat_data5_d0 <= sc2mac_dat_data5
    in_rt_dat_data6_d0 <= sc2mac_dat_data6
    in_rt_dat_data7_d0 <= sc2mac_dat_data7
    in_rt_wt_data0_d0 <= sc2mac_wt_data0
    in_rt_wt_data1_d0 <= sc2mac_wt_data1
    in_rt_wt_data2_d0 <= sc2mac_wt_data2
    in_rt_wt_data3_d0 <= sc2mac_wt_data3
    in_rt_wt_data4_d0 <= sc2mac_wt_data4
    in_rt_wt_data5_d0 <= sc2mac_wt_data5
    in_rt_wt_data6_d0 <= sc2mac_wt_data6
    in_rt_wt_data7_d0 <= sc2mac_wt_data7
    in_dat_pvld <= in_rt_dat_pvld_d2
    in_dat_mask <= in_rt_dat_mask_d2
    in_dat_pd <= in_rt_dat_pd_d2
    in_wt_pvld <= in_rt_wt_pvld_d2
    in_wt_mask <= in_rt_wt_mask_d2
    in_wt_sel <= in_rt_wt_sel_d2
    in_dat_data0 <= in_rt_dat_data0_d2
    in_dat_data1 <= in_rt_dat_data1_d2
    in_dat_data2 <= in_rt_dat_data2_d2
    in_dat_data3 <= in_rt_dat_data3_d2
    in_dat_data4 <= in_rt_dat_data4_d2
    in_dat_data5 <= in_rt_dat_data5_d2
    in_dat_data6 <= in_rt_dat_data6_d2
    in_dat_data7 <= in_rt_dat_data7_d2
    in_wt_data0 <= in_rt_wt_data0_d2
    in_wt_data1 <= in_rt_wt_data1_d2
    in_wt_data2 <= in_rt_wt_data2_d2
    in_wt_data3 <= in_rt_wt_data3_d2
    in_wt_data4 <= in_rt_wt_data4_d2
    in_wt_data5 <= in_rt_wt_data5_d2
    in_wt_data6 <= in_rt_wt_data6_d2
    in_wt_data7 <= in_rt_wt_data7_d2
    in_dat_stripe_st <= in_dat_pd[5]
    in_dat_stripe_end <= in_dat_pd[6]
  end
end
