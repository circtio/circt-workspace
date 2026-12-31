# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cmac/NV_NVDLA_CMAC_CORE_rt_out.v:2 (fixed configuration)
class NvNvdlaCmacCoreRtOut < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CMAC_CORE_rt_out"
  end

  input :nvdla_core_clk
  input :nvdla_wg_clk
  input :nvdla_core_rstn
  input :cfg_is_wg
  input :cfg_reg_en
  input :out_data0, width: 19
  input :out_data1, width: 19
  input :out_data2, width: 19
  input :out_data3, width: 19
  input :out_mask, width: 4
  input :out_pd, width: 9
  input :out_pvld
  output :dp2reg_done
  output :mac2accu_data0, width: 19
  output :mac2accu_data1, width: 19
  output :mac2accu_data2, width: 19
  output :mac2accu_data3, width: 19
  output :mac2accu_mask, width: 4
  output :mac2accu_pd, width: 9
  output :mac2accu_pvld

  wire :out_layer_done
  wire :out_rt_done_d0
  wire :cfg_reg_en_d1
  wire :cfg_is_wg_d1
  wire :out_rt_pvld_d0
  wire :out_rt_mask_d0, width: 4
  wire :out_rt_pd_d0, width: 9
  wire :out_rt_data0_d0, width: 19
  wire :out_rt_data1_d0, width: 19
  wire :out_rt_data2_d0, width: 19
  wire :out_rt_data3_d0, width: 19
  wire :out_rt_pvld_d1
  wire :out_rt_mask_d1, width: 4
  wire :out_rt_pd_d1, width: 9
  wire :out_rt_data0_d1, width: 19
  wire :out_rt_data1_d1, width: 19
  wire :out_rt_data2_d1, width: 19
  wire :out_rt_data3_d1, width: 19
  wire :out_rt_pvld_d2
  wire :out_rt_mask_d2, width: 4
  wire :out_rt_pd_d2, width: 9
  wire :out_rt_data0_d2, width: 19
  wire :out_rt_data1_d2, width: 19
  wire :out_rt_data2_d2, width: 19
  wire :out_rt_data3_d2, width: 19
  wire :out_rt_done_d1
  wire :out_rt_done_d2
  wire :out_rt_done_d3

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_reg_en_d1: 0 } do
    cfg_reg_en_d1 <= cfg_reg_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_is_wg_d1: 0 } do
    cfg_is_wg_d1 <= case_expr(cfg_reg_en, {
      1 => cfg_is_wg,
      0 => cfg_is_wg_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_rt_pvld_d1: 0 } do
    out_rt_pvld_d1 <= out_rt_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_rt_mask_d1: 0 } do
    out_rt_mask_d1 <= out_rt_mask_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_rt_pd_d1: 0 } do
    out_rt_pd_d1 <= case_expr(out_rt_pvld_d0, {
      1 => out_rt_pd_d0,
      0 => out_rt_pd_d1
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk do
    out_rt_data0_d1 <= case_expr(out_rt_mask_d0[0], {
      1 => out_rt_data0_d0,
      0 => out_rt_data0_d1
    }, default: lit(0, width: 19), width: 19)
  end

  sequential clock: :nvdla_core_clk do
    out_rt_data1_d1 <= case_expr(out_rt_mask_d0[1], {
      1 => out_rt_data1_d0,
      0 => out_rt_data1_d1
    }, default: lit(0, width: 19), width: 19)
  end

  sequential clock: :nvdla_core_clk do
    out_rt_data2_d1 <= case_expr(out_rt_mask_d0[2], {
      1 => out_rt_data2_d0,
      0 => out_rt_data2_d1
    }, default: lit(0, width: 19), width: 19)
  end

  sequential clock: :nvdla_core_clk do
    out_rt_data3_d1 <= case_expr(out_rt_mask_d0[3], {
      1 => out_rt_data3_d0,
      0 => out_rt_data3_d1
    }, default: lit(0, width: 19), width: 19)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_rt_pvld_d2: 0 } do
    out_rt_pvld_d2 <= out_rt_pvld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_rt_mask_d2: 0 } do
    out_rt_mask_d2 <= out_rt_mask_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_rt_pd_d2: 0 } do
    out_rt_pd_d2 <= case_expr(out_rt_pvld_d1, {
      1 => out_rt_pd_d1,
      0 => out_rt_pd_d2
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk do
    out_rt_data0_d2 <= case_expr(out_rt_mask_d1[0], {
      1 => out_rt_data0_d1,
      0 => out_rt_data0_d2
    }, default: lit(0, width: 19), width: 19)
  end

  sequential clock: :nvdla_core_clk do
    out_rt_data1_d2 <= case_expr(out_rt_mask_d1[1], {
      1 => out_rt_data1_d1,
      0 => out_rt_data1_d2
    }, default: lit(0, width: 19), width: 19)
  end

  sequential clock: :nvdla_core_clk do
    out_rt_data2_d2 <= case_expr(out_rt_mask_d1[2], {
      1 => out_rt_data2_d1,
      0 => out_rt_data2_d2
    }, default: lit(0, width: 19), width: 19)
  end

  sequential clock: :nvdla_core_clk do
    out_rt_data3_d2 <= case_expr(out_rt_mask_d1[3], {
      1 => out_rt_data3_d1,
      0 => out_rt_data3_d2
    }, default: lit(0, width: 19), width: 19)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_rt_done_d1: 0 } do
    out_rt_done_d1 <= out_rt_done_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_rt_done_d2: 0 } do
    out_rt_done_d2 <= out_rt_done_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_rt_done_d3: 0 } do
    out_rt_done_d3 <= out_rt_done_d2
  end

  behavior do
    out_layer_done <= ((out_pd[8] & out_pd[6]) & out_pvld)
    out_rt_pvld_d0 <= out_pvld
    out_rt_mask_d0 <= out_mask
    out_rt_pd_d0 <= out_pd
    out_rt_data0_d0 <= out_data0
    out_rt_data1_d0 <= out_data1
    out_rt_data2_d0 <= out_data2
    out_rt_data3_d0 <= out_data3
    mac2accu_pvld <= out_rt_pvld_d2
    mac2accu_mask <= out_rt_mask_d2
    mac2accu_pd <= out_rt_pd_d2
    mac2accu_data0 <= out_rt_data0_d2
    mac2accu_data1 <= out_rt_data1_d2
    mac2accu_data2 <= out_rt_data2_d2
    mac2accu_data3 <= out_rt_data3_d2
    out_rt_done_d0 <= out_layer_done
    dp2reg_done <= out_rt_done_d3
  end
end
