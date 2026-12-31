# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/top/NV_NVDLA_partition_m.v:2 (fixed configuration)
class NvNvdlaPartitionM < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_partition_m"
  end

  input :csb2cmac_a_req_pd, width: 63
  input :csb2cmac_a_req_pvld
  input :direct_reset_
  input :dla_reset_rstn
  input :global_clk_ovr_on
  input :nvdla_clk_ovr_on
  input :nvdla_core_clk
  input :sc2mac_dat_data0, width: 8
  input :sc2mac_dat_data1, width: 8
  input :sc2mac_dat_data2, width: 8
  input :sc2mac_dat_data3, width: 8
  input :sc2mac_dat_data4, width: 8
  input :sc2mac_dat_data5, width: 8
  input :sc2mac_dat_data6, width: 8
  input :sc2mac_dat_data7, width: 8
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
  input :sc2mac_wt_mask, width: 8
  input :sc2mac_wt_pvld
  input :sc2mac_wt_sel, width: 4
  input :test_mode
  input :tmc2slcg_disable_clock_gating
  output :cmac_a2csb_resp_pd, width: 34
  output :cmac_a2csb_resp_valid
  output :csb2cmac_a_req_prdy
  output :mac2accu_data0, width: 19
  output :mac2accu_data1, width: 19
  output :mac2accu_data2, width: 19
  output :mac2accu_data3, width: 19
  output :mac2accu_mask, width: 4
  output :mac2accu_mode
  output :mac2accu_pd, width: 9
  output :mac2accu_pvld

  wire :dla_clk_ovr_on_sync
  wire :global_clk_ovr_on_sync
  wire :nvdla_core_rstn

  instance :u_partition_m_reset, NvNvdlaReset
  port :dla_reset_rstn => [:u_partition_m_reset, :dla_reset_rstn]
  port :direct_reset_ => [:u_partition_m_reset, :direct_reset_]
  port :test_mode => [:u_partition_m_reset, :test_mode]
  port [:u_partition_m_reset, :synced_rstn] => :nvdla_core_rstn
  port :nvdla_core_clk => [:u_partition_m_reset, :nvdla_clk]

  instance :u_dla_clk_ovr_on_sync, NvNvdlaSync3d
  port :nvdla_core_clk => [:u_dla_clk_ovr_on_sync, :clk]
  port :nvdla_clk_ovr_on => [:u_dla_clk_ovr_on_sync, :sync_i]
  port [:u_dla_clk_ovr_on_sync, :sync_o] => :dla_clk_ovr_on_sync

  instance :u_global_clk_ovr_on_sync, NvNvdlaSync3dS
  port :nvdla_core_clk => [:u_global_clk_ovr_on_sync, :clk]
  port :nvdla_core_rstn => [:u_global_clk_ovr_on_sync, :prst]
  port :global_clk_ovr_on => [:u_global_clk_ovr_on_sync, :sync_i]
  port [:u_global_clk_ovr_on_sync, :sync_o] => :global_clk_ovr_on_sync

  instance :u_NV_NVDLA_cmac, NvNvdlaCmac
  port :csb2cmac_a_req_pd => [:u_NV_NVDLA_cmac, :csb2cmac_a_req_pd]
  port :csb2cmac_a_req_pvld => [:u_NV_NVDLA_cmac, :csb2cmac_a_req_pvld]
  port :dla_clk_ovr_on_sync => [:u_NV_NVDLA_cmac, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_NV_NVDLA_cmac, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_NV_NVDLA_cmac, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_cmac, :nvdla_core_rstn]
  port :sc2mac_dat_data0 => [:u_NV_NVDLA_cmac, :sc2mac_dat_data0]
  port :sc2mac_dat_data1 => [:u_NV_NVDLA_cmac, :sc2mac_dat_data1]
  port :sc2mac_dat_data2 => [:u_NV_NVDLA_cmac, :sc2mac_dat_data2]
  port :sc2mac_dat_data3 => [:u_NV_NVDLA_cmac, :sc2mac_dat_data3]
  port :sc2mac_dat_data4 => [:u_NV_NVDLA_cmac, :sc2mac_dat_data4]
  port :sc2mac_dat_data5 => [:u_NV_NVDLA_cmac, :sc2mac_dat_data5]
  port :sc2mac_dat_data6 => [:u_NV_NVDLA_cmac, :sc2mac_dat_data6]
  port :sc2mac_dat_data7 => [:u_NV_NVDLA_cmac, :sc2mac_dat_data7]
  port :sc2mac_dat_mask => [:u_NV_NVDLA_cmac, :sc2mac_dat_mask]
  port :sc2mac_dat_pd => [:u_NV_NVDLA_cmac, :sc2mac_dat_pd]
  port :sc2mac_dat_pvld => [:u_NV_NVDLA_cmac, :sc2mac_dat_pvld]
  port :sc2mac_wt_data0 => [:u_NV_NVDLA_cmac, :sc2mac_wt_data0]
  port :sc2mac_wt_data1 => [:u_NV_NVDLA_cmac, :sc2mac_wt_data1]
  port :sc2mac_wt_data2 => [:u_NV_NVDLA_cmac, :sc2mac_wt_data2]
  port :sc2mac_wt_data3 => [:u_NV_NVDLA_cmac, :sc2mac_wt_data3]
  port :sc2mac_wt_data4 => [:u_NV_NVDLA_cmac, :sc2mac_wt_data4]
  port :sc2mac_wt_data5 => [:u_NV_NVDLA_cmac, :sc2mac_wt_data5]
  port :sc2mac_wt_data6 => [:u_NV_NVDLA_cmac, :sc2mac_wt_data6]
  port :sc2mac_wt_data7 => [:u_NV_NVDLA_cmac, :sc2mac_wt_data7]
  port :sc2mac_wt_mask => [:u_NV_NVDLA_cmac, :sc2mac_wt_mask]
  port :sc2mac_wt_pvld => [:u_NV_NVDLA_cmac, :sc2mac_wt_pvld]
  port :sc2mac_wt_sel => [:u_NV_NVDLA_cmac, :sc2mac_wt_sel]
  port :tmc2slcg_disable_clock_gating => [:u_NV_NVDLA_cmac, :tmc2slcg_disable_clock_gating]
  port [:u_NV_NVDLA_cmac, :cmac_a2csb_resp_pd] => :cmac_a2csb_resp_pd
  port [:u_NV_NVDLA_cmac, :cmac_a2csb_resp_valid] => :cmac_a2csb_resp_valid
  port [:u_NV_NVDLA_cmac, :csb2cmac_a_req_prdy] => :csb2cmac_a_req_prdy
  port [:u_NV_NVDLA_cmac, :mac2accu_data0] => :mac2accu_data0
  port [:u_NV_NVDLA_cmac, :mac2accu_data1] => :mac2accu_data1
  port [:u_NV_NVDLA_cmac, :mac2accu_data2] => :mac2accu_data2
  port [:u_NV_NVDLA_cmac, :mac2accu_data3] => :mac2accu_data3
  port [:u_NV_NVDLA_cmac, :mac2accu_mask] => :mac2accu_mask
  port [:u_NV_NVDLA_cmac, :mac2accu_mode] => :mac2accu_mode
  port [:u_NV_NVDLA_cmac, :mac2accu_pd] => :mac2accu_pd
  port [:u_NV_NVDLA_cmac, :mac2accu_pvld] => :mac2accu_pvld
end
