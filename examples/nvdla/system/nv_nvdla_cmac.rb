# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cmac/NV_NVDLA_cmac.v:2 (fixed configuration)
class NvNvdlaCmac < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_cmac"
  end

  input :csb2cmac_a_req_pd, width: 63
  input :csb2cmac_a_req_pvld
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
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

  wire :dp2reg_done
  wire :reg2dp_conv_mode
  wire :reg2dp_op_en
  wire :reg2dp_proc_precision, width: 2
  wire :slcg_op_en, width: 7
  wire :reg2dp_proc_precision_NC, width: 2

  instance :u_core, NvNvdlaCmacCore
  port :nvdla_core_clk => [:u_core, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_core, :nvdla_core_rstn]
  port :dla_clk_ovr_on_sync => [:u_core, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_core, :global_clk_ovr_on_sync]
  port :reg2dp_conv_mode => [:u_core, :reg2dp_conv_mode]
  port :reg2dp_op_en => [:u_core, :reg2dp_op_en]
  port :sc2mac_dat_data0 => [:u_core, :sc2mac_dat_data0]
  port :sc2mac_dat_data1 => [:u_core, :sc2mac_dat_data1]
  port :sc2mac_dat_data2 => [:u_core, :sc2mac_dat_data2]
  port :sc2mac_dat_data3 => [:u_core, :sc2mac_dat_data3]
  port :sc2mac_dat_data4 => [:u_core, :sc2mac_dat_data4]
  port :sc2mac_dat_data5 => [:u_core, :sc2mac_dat_data5]
  port :sc2mac_dat_data6 => [:u_core, :sc2mac_dat_data6]
  port :sc2mac_dat_data7 => [:u_core, :sc2mac_dat_data7]
  port :sc2mac_dat_mask => [:u_core, :sc2mac_dat_mask]
  port :sc2mac_dat_pd => [:u_core, :sc2mac_dat_pd]
  port :sc2mac_dat_pvld => [:u_core, :sc2mac_dat_pvld]
  port :sc2mac_wt_data0 => [:u_core, :sc2mac_wt_data0]
  port :sc2mac_wt_data1 => [:u_core, :sc2mac_wt_data1]
  port :sc2mac_wt_data2 => [:u_core, :sc2mac_wt_data2]
  port :sc2mac_wt_data3 => [:u_core, :sc2mac_wt_data3]
  port :sc2mac_wt_data4 => [:u_core, :sc2mac_wt_data4]
  port :sc2mac_wt_data5 => [:u_core, :sc2mac_wt_data5]
  port :sc2mac_wt_data6 => [:u_core, :sc2mac_wt_data6]
  port :sc2mac_wt_data7 => [:u_core, :sc2mac_wt_data7]
  port :sc2mac_wt_mask => [:u_core, :sc2mac_wt_mask]
  port :sc2mac_wt_pvld => [:u_core, :sc2mac_wt_pvld]
  port :sc2mac_wt_sel => [:u_core, :sc2mac_wt_sel]
  port :slcg_op_en => [:u_core, :slcg_op_en]
  port :tmc2slcg_disable_clock_gating => [:u_core, :tmc2slcg_disable_clock_gating]
  port [:u_core, :dp2reg_done] => :dp2reg_done
  port [:u_core, :mac2accu_data0] => :mac2accu_data0
  port [:u_core, :mac2accu_data1] => :mac2accu_data1
  port [:u_core, :mac2accu_data2] => :mac2accu_data2
  port [:u_core, :mac2accu_data3] => :mac2accu_data3
  port [:u_core, :mac2accu_mask] => :mac2accu_mask
  port [:u_core, :mac2accu_mode] => :mac2accu_mode
  port [:u_core, :mac2accu_pd] => :mac2accu_pd
  port [:u_core, :mac2accu_pvld] => :mac2accu_pvld

  instance :u_reg, NvNvdlaCmacReg
  port :nvdla_core_clk => [:u_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_reg, :nvdla_core_rstn]
  port :csb2cmac_a_req_pd => [:u_reg, :csb2cmac_a_req_pd]
  port :csb2cmac_a_req_pvld => [:u_reg, :csb2cmac_a_req_pvld]
  port :dp2reg_done => [:u_reg, :dp2reg_done]
  port [:u_reg, :cmac_a2csb_resp_pd] => :cmac_a2csb_resp_pd
  port [:u_reg, :cmac_a2csb_resp_valid] => :cmac_a2csb_resp_valid
  port [:u_reg, :csb2cmac_a_req_prdy] => :csb2cmac_a_req_prdy
  port [:u_reg, :reg2dp_conv_mode] => :reg2dp_conv_mode
  port [:u_reg, :reg2dp_op_en] => :reg2dp_op_en
  port [:u_reg, :reg2dp_proc_precision] => :reg2dp_proc_precision_NC
  port [:u_reg, :slcg_op_en] => :slcg_op_en

  behavior do
    reg2dp_proc_precision <= lit(0, width: 2)
  end
end
