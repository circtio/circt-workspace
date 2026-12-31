# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_CORE_gate.v:2 (fixed configuration)
class NvNvdlaSdpCoreGate < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_CORE_gate"
  end

  input :bcore_slcg_en
  input :dla_clk_ovr_on_sync
  input :ecore_slcg_en
  input :global_clk_ovr_on_sync
  input :ncore_slcg_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :tmc2slcg_disable_clock_gating
  output :nvdla_gated_bcore_clk
  output :nvdla_gated_ecore_clk
  output :nvdla_gated_ncore_clk

  wire :nvdla_core_clk_slcg_0_en
  wire :nvdla_core_clk_slcg_1_en
  wire :nvdla_core_clk_slcg_2_en

  instance :nvdla_core_clk_slcg_0, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_slcg_0, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_slcg_0, :reset_]
  port :nvdla_core_clk_slcg_0_en => [:nvdla_core_clk_slcg_0, :clk_en]
  port [:nvdla_core_clk_slcg_0, :clk_gated] => :nvdla_gated_bcore_clk

  instance :nvdla_core_clk_slcg_1, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_slcg_1, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_slcg_1, :reset_]
  port :nvdla_core_clk_slcg_1_en => [:nvdla_core_clk_slcg_1, :clk_en]
  port [:nvdla_core_clk_slcg_1, :clk_gated] => :nvdla_gated_ncore_clk

  instance :nvdla_core_clk_slcg_2, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_slcg_2, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_slcg_2, :reset_]
  port :nvdla_core_clk_slcg_2_en => [:nvdla_core_clk_slcg_2, :clk_en]
  port [:nvdla_core_clk_slcg_2, :clk_gated] => :nvdla_gated_ecore_clk

  behavior do
    nvdla_core_clk_slcg_0_en <= ((bcore_slcg_en | dla_clk_ovr_on_sync) | (tmc2slcg_disable_clock_gating | global_clk_ovr_on_sync))
    nvdla_core_clk_slcg_1_en <= ((ncore_slcg_en | dla_clk_ovr_on_sync) | (tmc2slcg_disable_clock_gating | global_clk_ovr_on_sync))
    nvdla_core_clk_slcg_2_en <= ((ecore_slcg_en | dla_clk_ovr_on_sync) | (tmc2slcg_disable_clock_gating | global_clk_ovr_on_sync))
  end
end
