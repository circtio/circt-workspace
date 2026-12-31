# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_slcg.v:2 (fixed configuration)
class NvNvdlaCdmaSlcg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_CDMA_slcg"
  end

  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :slcg_en_src_0
  input :slcg_en_src_1
  input :slcg_en_src_2
  input :tmc2slcg_disable_clock_gating
  output :nvdla_core_gated_clk

  wire :enable
  wire :nvdla_core_clk_slcg_0_en

  instance :nvdla_core_clk_slcg_0, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_slcg_0, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_slcg_0, :reset_]
  port :nvdla_core_clk_slcg_0_en => [:nvdla_core_clk_slcg_0, :clk_en]
  port [:nvdla_core_clk_slcg_0, :clk_gated] => :nvdla_core_gated_clk

  behavior do
    enable <= ((slcg_en_src_0 & slcg_en_src_1) & slcg_en_src_2)
    nvdla_core_clk_slcg_0_en <= ((enable | dla_clk_ovr_on_sync) | (tmc2slcg_disable_clock_gating | global_clk_ovr_on_sync))
  end
end
