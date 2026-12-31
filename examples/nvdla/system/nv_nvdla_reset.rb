# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/car/NV_NVDLA_reset.v:2 (fixed configuration)
class NvNvdlaReset < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_reset"
  end

  input :dla_reset_rstn
  input :direct_reset_
  input :test_mode
  output :synced_rstn
  input :nvdla_clk

  instance :sync_reset_synced_rstn, SyncReset
  port :nvdla_clk => [:sync_reset_synced_rstn, :clk]
  port :dla_reset_rstn => [:sync_reset_synced_rstn, :inreset_]
  port :direct_reset_ => [:sync_reset_synced_rstn, :direct_reset_]
  port :test_mode => [:sync_reset_synced_rstn, :test_mode]
  port [:sync_reset_synced_rstn, :outreset_] => :synced_rstn
end
