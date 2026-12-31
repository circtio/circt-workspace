# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_NRDMA_gate.v:2 (fixed configuration)
class NvNvdlaSdpNrdmaGate < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_NRDMA_gate"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :nrdma_disable
  input :nrdma_slcg_op_en
  input :tmc2slcg_disable_clock_gating
  output :nvdla_gated_clk

  wire :nrdma_enable
  wire :cfg_clk_en
  wire :nvdla_core_clk_slcg_0_en

  instance :nvdla_core_clk_slcg_0, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_slcg_0, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_slcg_0, :reset_]
  port :nvdla_core_clk_slcg_0_en => [:nvdla_core_clk_slcg_0, :clk_en]
  port [:nvdla_core_clk_slcg_0, :clk_gated] => :nvdla_gated_clk

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { nrdma_enable: 0 } do
    nrdma_enable <= (~nrdma_disable)
  end

  behavior do
    cfg_clk_en <= (nrdma_slcg_op_en & nrdma_enable)
    nvdla_core_clk_slcg_0_en <= ((cfg_clk_en | dla_clk_ovr_on_sync) | (tmc2slcg_disable_clock_gating | global_clk_ovr_on_sync))
  end
end
