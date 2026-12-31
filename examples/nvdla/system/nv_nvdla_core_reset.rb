# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/car/NV_NVDLA_core_reset.v:2 (fixed configuration)
class NvNvdlaCoreReset < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_core_reset"
  end

  input :dla_reset_rstn
  input :direct_reset_
  input :test_mode
  output :synced_rstn
  input :core_reset_rstn
  input :nvdla_clk

  wire :synced_core_rstn
  wire :synced_dla_rstn
  wire :combined_rstn

  instance :sync_reset_synced_dla_rstn, SyncReset
  port :nvdla_clk => [:sync_reset_synced_dla_rstn, :clk]
  port :dla_reset_rstn => [:sync_reset_synced_dla_rstn, :inreset_]
  port :direct_reset_ => [:sync_reset_synced_dla_rstn, :direct_reset_]
  port :test_mode => [:sync_reset_synced_dla_rstn, :test_mode]
  port [:sync_reset_synced_dla_rstn, :outreset_] => :synced_dla_rstn

  instance :sync_reset_synced_core_rstn, SyncReset
  port :nvdla_clk => [:sync_reset_synced_core_rstn, :clk]
  port :core_reset_rstn => [:sync_reset_synced_core_rstn, :inreset_]
  port :direct_reset_ => [:sync_reset_synced_core_rstn, :direct_reset_]
  port :test_mode => [:sync_reset_synced_core_rstn, :test_mode]
  port [:sync_reset_synced_core_rstn, :outreset_] => :synced_core_rstn

  instance :sync_reset_synced_rstn, SyncReset
  port :nvdla_clk => [:sync_reset_synced_rstn, :clk]
  port :combined_rstn => [:sync_reset_synced_rstn, :inreset_]
  port :direct_reset_ => [:sync_reset_synced_rstn, :direct_reset_]
  port :test_mode => [:sync_reset_synced_rstn, :test_mode]
  port [:sync_reset_synced_rstn, :outreset_] => :synced_rstn

  sequential clock: :nvdla_clk, reset: :synced_dla_rstn, reset_active_low: true,
             reset_values: { combined_rstn: 0 } do
    combined_rstn <= (synced_dla_rstn & synced_core_rstn)
  end
end
