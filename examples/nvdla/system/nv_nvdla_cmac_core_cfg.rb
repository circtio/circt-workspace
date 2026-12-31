# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cmac/NV_NVDLA_CMAC_CORE_cfg.v:2 (fixed configuration)
class NvNvdlaCmacCoreCfg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CMAC_CORE_cfg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dp2reg_done
  input :reg2dp_conv_mode
  input :reg2dp_op_en
  output :cfg_is_wg
  output :cfg_reg_en

  wire :cfg_is_wg_w
  wire :cfg_reg_en_w
  wire :op_en_d1
  wire :op_done_d1
  wire :cfg_reg_en_d1

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { op_en_d1: 0 } do
    op_en_d1 <= reg2dp_op_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { op_done_d1: 0 } do
    op_done_d1 <= dp2reg_done
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_reg_en: 0 } do
    cfg_reg_en <= cfg_reg_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_is_wg: 0 } do
    cfg_is_wg <= cfg_is_wg_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cfg_reg_en_d1: 0 } do
    cfg_reg_en_d1 <= cfg_reg_en
  end

  behavior do
    cfg_reg_en_w <= (((~op_en_d1) | op_done_d1) & reg2dp_op_en)
    cfg_is_wg_w <= lit(0, width: 1)
  end
end
