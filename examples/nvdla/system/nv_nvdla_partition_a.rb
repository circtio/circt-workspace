# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/top/NV_NVDLA_partition_a.v:3 (fixed configuration)
class NvNvdlaPartitionA < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_partition_a"
  end

  input :cacc2sdp_ready
  input :csb2cacc_req_pvld
  output :csb2cacc_req_prdy
  input :csb2cacc_req_pd, width: 63
  output :cacc2csb_resp_pd, width: 34
  output :cacc2csb_resp_valid
  output :cacc2glb_done_intr_pd, width: 2
  input :direct_reset_
  input :dla_reset_rstn
  input :global_clk_ovr_on
  input :mac_a2accu_data0, width: 19
  input :mac_a2accu_data1, width: 19
  input :mac_a2accu_data2, width: 19
  input :mac_a2accu_data3, width: 19
  input :mac_a2accu_mask, width: 4
  input :mac_a2accu_mode
  input :mac_a2accu_pd, width: 9
  input :mac_a2accu_pvld
  input :mac_b2accu_data0, width: 19
  input :mac_b2accu_data1, width: 19
  input :mac_b2accu_data2, width: 19
  input :mac_b2accu_data3, width: 19
  input :mac_b2accu_mask, width: 4
  input :mac_b2accu_mode
  input :mac_b2accu_pd, width: 9
  input :mac_b2accu_pvld
  input :nvdla_clk_ovr_on
  input :nvdla_core_clk
  input :pwrbus_ram_pd, width: 32
  input :test_mode
  input :tmc2slcg_disable_clock_gating
  output :accu2sc_credit_size, width: 3
  output :accu2sc_credit_vld
  output :cacc2sdp_pd, width: 34
  output :cacc2sdp_valid

  wire :dla_clk_ovr_on_sync
  wire :global_clk_ovr_on_sync
  wire :nvdla_core_rstn

  instance :u_partition_a_reset, NvNvdlaReset
  port :dla_reset_rstn => [:u_partition_a_reset, :dla_reset_rstn]
  port :direct_reset_ => [:u_partition_a_reset, :direct_reset_]
  port :test_mode => [:u_partition_a_reset, :test_mode]
  port [:u_partition_a_reset, :synced_rstn] => :nvdla_core_rstn
  port :nvdla_core_clk => [:u_partition_a_reset, :nvdla_clk]

  instance :u_dla_clk_ovr_on_sync, NvNvdlaSync3d
  port :nvdla_core_clk => [:u_dla_clk_ovr_on_sync, :clk]
  port :nvdla_clk_ovr_on => [:u_dla_clk_ovr_on_sync, :sync_i]
  port [:u_dla_clk_ovr_on_sync, :sync_o] => :dla_clk_ovr_on_sync

  instance :u_global_clk_ovr_on_sync, NvNvdlaSync3dS
  port :nvdla_core_clk => [:u_global_clk_ovr_on_sync, :clk]
  port :nvdla_core_rstn => [:u_global_clk_ovr_on_sync, :prst]
  port :global_clk_ovr_on => [:u_global_clk_ovr_on_sync, :sync_i]
  port [:u_global_clk_ovr_on_sync, :sync_o] => :global_clk_ovr_on_sync

  instance :u_NV_NVDLA_cacc, NvNvdlaCacc
  port :cacc2sdp_ready => [:u_NV_NVDLA_cacc, :cacc2sdp_ready]
  port :csb2cacc_req_pd => [:u_NV_NVDLA_cacc, :csb2cacc_req_pd]
  port :csb2cacc_req_pvld => [:u_NV_NVDLA_cacc, :csb2cacc_req_pvld]
  port :dla_clk_ovr_on_sync => [:u_NV_NVDLA_cacc, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_NV_NVDLA_cacc, :global_clk_ovr_on_sync]
  port :mac_a2accu_data0 => [:u_NV_NVDLA_cacc, :mac_a2accu_data0]
  port :mac_b2accu_data0 => [:u_NV_NVDLA_cacc, :mac_b2accu_data0]
  port :mac_a2accu_data1 => [:u_NV_NVDLA_cacc, :mac_a2accu_data1]
  port :mac_b2accu_data1 => [:u_NV_NVDLA_cacc, :mac_b2accu_data1]
  port :mac_a2accu_data2 => [:u_NV_NVDLA_cacc, :mac_a2accu_data2]
  port :mac_b2accu_data2 => [:u_NV_NVDLA_cacc, :mac_b2accu_data2]
  port :mac_a2accu_data3 => [:u_NV_NVDLA_cacc, :mac_a2accu_data3]
  port :mac_b2accu_data3 => [:u_NV_NVDLA_cacc, :mac_b2accu_data3]
  port :mac_a2accu_mask => [:u_NV_NVDLA_cacc, :mac_a2accu_mask]
  port :mac_a2accu_mode => [:u_NV_NVDLA_cacc, :mac_a2accu_mode]
  port :mac_a2accu_pd => [:u_NV_NVDLA_cacc, :mac_a2accu_pd]
  port :mac_a2accu_pvld => [:u_NV_NVDLA_cacc, :mac_a2accu_pvld]
  port :mac_b2accu_mask => [:u_NV_NVDLA_cacc, :mac_b2accu_mask]
  port :mac_b2accu_mode => [:u_NV_NVDLA_cacc, :mac_b2accu_mode]
  port :mac_b2accu_pd => [:u_NV_NVDLA_cacc, :mac_b2accu_pd]
  port :mac_b2accu_pvld => [:u_NV_NVDLA_cacc, :mac_b2accu_pvld]
  port :nvdla_core_clk => [:u_NV_NVDLA_cacc, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_cacc, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_NV_NVDLA_cacc, :pwrbus_ram_pd]
  port :tmc2slcg_disable_clock_gating => [:u_NV_NVDLA_cacc, :tmc2slcg_disable_clock_gating]
  port [:u_NV_NVDLA_cacc, :accu2sc_credit_size] => :accu2sc_credit_size
  port [:u_NV_NVDLA_cacc, :accu2sc_credit_vld] => :accu2sc_credit_vld
  port [:u_NV_NVDLA_cacc, :cacc2csb_resp_pd] => :cacc2csb_resp_pd
  port [:u_NV_NVDLA_cacc, :cacc2csb_resp_valid] => :cacc2csb_resp_valid
  port [:u_NV_NVDLA_cacc, :cacc2glb_done_intr_pd] => :cacc2glb_done_intr_pd
  port [:u_NV_NVDLA_cacc, :cacc2sdp_pd] => :cacc2sdp_pd
  port [:u_NV_NVDLA_cacc, :cacc2sdp_valid] => :cacc2sdp_valid
  port [:u_NV_NVDLA_cacc, :csb2cacc_req_prdy] => :csb2cacc_req_prdy
end
