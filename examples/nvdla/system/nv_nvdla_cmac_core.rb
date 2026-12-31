# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cmac/NV_NVDLA_CMAC_core.v:2 (fixed configuration)
class NvNvdlaCmacCore < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CMAC_core"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :reg2dp_conv_mode
  input :reg2dp_op_en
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
  input :slcg_op_en, width: 7
  input :tmc2slcg_disable_clock_gating
  output :dp2reg_done
  output :mac2accu_data0, width: 19
  output :mac2accu_data1, width: 19
  output :mac2accu_data2, width: 19
  output :mac2accu_data3, width: 19
  output :mac2accu_mask, width: 4
  output :mac2accu_mode
  output :mac2accu_pd, width: 9
  output :mac2accu_pvld

  wire :cfg_is_wg
  wire :cfg_reg_en
  wire :nvdla_op_gated_clk_4
  wire :in_dat_pvld
  wire :in_dat_pd, width: 9
  wire :in_wt_mask, width: 8
  wire :in_wt_pvld
  wire :in_wt_sel, width: 4
  wire :in_dat_mask, width: 8
  wire :in_dat_stripe_end
  wire :in_dat_stripe_st
  wire :out_mask, width: 4
  wire :in_dat_data0, width: 8
  wire :in_wt_data0, width: 8
  wire :in_dat_data1, width: 8
  wire :in_wt_data1, width: 8
  wire :in_dat_data2, width: 8
  wire :in_wt_data2, width: 8
  wire :in_dat_data3, width: 8
  wire :in_wt_data3, width: 8
  wire :in_dat_data4, width: 8
  wire :in_wt_data4, width: 8
  wire :in_dat_data5, width: 8
  wire :in_wt_data5, width: 8
  wire :in_dat_data6, width: 8
  wire :in_wt_data6, width: 8
  wire :in_dat_data7, width: 8
  wire :in_wt_data7, width: 8
  wire :dat0_actv_data, width: 64
  wire :dat0_actv_nz, width: 8
  wire :dat0_actv_pvld, width: 8
  wire :dat0_pre_mask, width: 8
  wire :dat0_pre_pvld
  wire :dat0_pre_stripe_end
  wire :dat0_pre_stripe_st
  wire :wt0_actv_data, width: 64
  wire :wt0_actv_nz, width: 8
  wire :wt0_actv_pvld, width: 8
  wire :wt0_sd_mask, width: 8
  wire :wt0_sd_pvld
  wire :dat1_actv_data, width: 64
  wire :dat1_actv_nz, width: 8
  wire :dat1_actv_pvld, width: 8
  wire :dat1_pre_mask, width: 8
  wire :dat1_pre_pvld
  wire :dat1_pre_stripe_end
  wire :dat1_pre_stripe_st
  wire :wt1_actv_data, width: 64
  wire :wt1_actv_nz, width: 8
  wire :wt1_actv_pvld, width: 8
  wire :wt1_sd_mask, width: 8
  wire :wt1_sd_pvld
  wire :dat2_actv_data, width: 64
  wire :dat2_actv_nz, width: 8
  wire :dat2_actv_pvld, width: 8
  wire :dat2_pre_mask, width: 8
  wire :dat2_pre_pvld
  wire :dat2_pre_stripe_end
  wire :dat2_pre_stripe_st
  wire :wt2_actv_data, width: 64
  wire :wt2_actv_nz, width: 8
  wire :wt2_actv_pvld, width: 8
  wire :wt2_sd_mask, width: 8
  wire :wt2_sd_pvld
  wire :dat3_actv_data, width: 64
  wire :dat3_actv_nz, width: 8
  wire :dat3_actv_pvld, width: 8
  wire :dat3_pre_mask, width: 8
  wire :dat3_pre_pvld
  wire :dat3_pre_stripe_end
  wire :dat3_pre_stripe_st
  wire :wt3_actv_data, width: 64
  wire :wt3_actv_nz, width: 8
  wire :wt3_actv_pvld, width: 8
  wire :wt3_sd_mask, width: 8
  wire :wt3_sd_pvld
  wire :in_dat_pd_d1, width: 9
  wire :in_dat_pvld_d1
  wire :in_dat_pd_d2, width: 9
  wire :in_dat_pvld_d2
  wire :out_pd, width: 9
  wire :out_pvld
  wire :nvdla_op_gated_clk_5
  wire :nvdla_op_gated_clk_0
  wire :nvdla_wg_gated_clk_0
  wire :out_data0, width: 19
  wire :nvdla_op_gated_clk_1
  wire :nvdla_wg_gated_clk_1
  wire :out_data1, width: 19
  wire :nvdla_op_gated_clk_2
  wire :nvdla_wg_gated_clk_2
  wire :out_data2, width: 19
  wire :nvdla_op_gated_clk_3
  wire :nvdla_wg_gated_clk_3
  wire :out_data3, width: 19
  wire :nvdla_op_gated_clk_6
  wire :u_mac_0_mac_out_pvld
  wire :u_mac_1_mac_out_pvld
  wire :u_mac_2_mac_out_pvld
  wire :u_mac_3_mac_out_pvld
  wire :u_slcg_op_0_slcg_en_src_0
  wire :u_slcg_op_0_slcg_en_src_1
  wire :u_slcg_op_1_slcg_en_src_0
  wire :u_slcg_op_1_slcg_en_src_1
  wire :u_slcg_op_2_slcg_en_src_0
  wire :u_slcg_op_2_slcg_en_src_1
  wire :u_slcg_op_3_slcg_en_src_0
  wire :u_slcg_op_3_slcg_en_src_1
  wire :u_slcg_op_4_slcg_en_src_0
  wire :u_slcg_op_4_slcg_en_src_1
  wire :u_slcg_op_5_slcg_en_src_0
  wire :u_slcg_op_5_slcg_en_src_1
  wire :u_slcg_op_6_slcg_en_src_0
  wire :u_slcg_op_6_slcg_en_src_1

  instance :u_cfg, NvNvdlaCmacCoreCfg
  port :nvdla_op_gated_clk_4 => [:u_cfg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cfg, :nvdla_core_rstn]
  port :dp2reg_done => [:u_cfg, :dp2reg_done]
  port :reg2dp_conv_mode => [:u_cfg, :reg2dp_conv_mode]
  port :reg2dp_op_en => [:u_cfg, :reg2dp_op_en]
  port [:u_cfg, :cfg_is_wg] => :cfg_is_wg
  port [:u_cfg, :cfg_reg_en] => :cfg_reg_en

  instance :u_rt_in, NvNvdlaCmacCoreRtIn
  port :nvdla_op_gated_clk_4 => [:u_rt_in, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_rt_in, :nvdla_core_rstn]
  port :sc2mac_dat_data0 => [:u_rt_in, :sc2mac_dat_data0]
  port :sc2mac_dat_data1 => [:u_rt_in, :sc2mac_dat_data1]
  port :sc2mac_dat_data2 => [:u_rt_in, :sc2mac_dat_data2]
  port :sc2mac_dat_data3 => [:u_rt_in, :sc2mac_dat_data3]
  port :sc2mac_dat_data4 => [:u_rt_in, :sc2mac_dat_data4]
  port :sc2mac_dat_data5 => [:u_rt_in, :sc2mac_dat_data5]
  port :sc2mac_dat_data6 => [:u_rt_in, :sc2mac_dat_data6]
  port :sc2mac_dat_data7 => [:u_rt_in, :sc2mac_dat_data7]
  port [:u_rt_in, :in_dat_data0] => :in_dat_data0
  port [:u_rt_in, :in_dat_data1] => :in_dat_data1
  port [:u_rt_in, :in_dat_data2] => :in_dat_data2
  port [:u_rt_in, :in_dat_data3] => :in_dat_data3
  port [:u_rt_in, :in_dat_data4] => :in_dat_data4
  port [:u_rt_in, :in_dat_data5] => :in_dat_data5
  port [:u_rt_in, :in_dat_data6] => :in_dat_data6
  port [:u_rt_in, :in_dat_data7] => :in_dat_data7
  port :sc2mac_dat_mask => [:u_rt_in, :sc2mac_dat_mask]
  port :sc2mac_dat_pd => [:u_rt_in, :sc2mac_dat_pd]
  port :sc2mac_dat_pvld => [:u_rt_in, :sc2mac_dat_pvld]
  port :sc2mac_wt_data0 => [:u_rt_in, :sc2mac_wt_data0]
  port :sc2mac_wt_data1 => [:u_rt_in, :sc2mac_wt_data1]
  port :sc2mac_wt_data2 => [:u_rt_in, :sc2mac_wt_data2]
  port :sc2mac_wt_data3 => [:u_rt_in, :sc2mac_wt_data3]
  port :sc2mac_wt_data4 => [:u_rt_in, :sc2mac_wt_data4]
  port :sc2mac_wt_data5 => [:u_rt_in, :sc2mac_wt_data5]
  port :sc2mac_wt_data6 => [:u_rt_in, :sc2mac_wt_data6]
  port :sc2mac_wt_data7 => [:u_rt_in, :sc2mac_wt_data7]
  port [:u_rt_in, :in_wt_data0] => :in_wt_data0
  port [:u_rt_in, :in_wt_data1] => :in_wt_data1
  port [:u_rt_in, :in_wt_data2] => :in_wt_data2
  port [:u_rt_in, :in_wt_data3] => :in_wt_data3
  port [:u_rt_in, :in_wt_data4] => :in_wt_data4
  port [:u_rt_in, :in_wt_data5] => :in_wt_data5
  port [:u_rt_in, :in_wt_data6] => :in_wt_data6
  port [:u_rt_in, :in_wt_data7] => :in_wt_data7
  port :sc2mac_wt_mask => [:u_rt_in, :sc2mac_wt_mask]
  port :sc2mac_wt_pvld => [:u_rt_in, :sc2mac_wt_pvld]
  port :sc2mac_wt_sel => [:u_rt_in, :sc2mac_wt_sel]
  port [:u_rt_in, :in_dat_mask] => :in_dat_mask
  port [:u_rt_in, :in_dat_pd] => :in_dat_pd
  port [:u_rt_in, :in_dat_pvld] => :in_dat_pvld
  port [:u_rt_in, :in_dat_stripe_end] => :in_dat_stripe_end
  port [:u_rt_in, :in_dat_stripe_st] => :in_dat_stripe_st
  port [:u_rt_in, :in_wt_mask] => :in_wt_mask
  port [:u_rt_in, :in_wt_pvld] => :in_wt_pvld
  port [:u_rt_in, :in_wt_sel] => :in_wt_sel

  instance :u_active, NvNvdlaCmacCoreActive
  port :nvdla_op_gated_clk_5 => [:u_active, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_active, :nvdla_core_rstn]
  port :in_dat_data0 => [:u_active, :in_dat_data0]
  port :in_dat_data1 => [:u_active, :in_dat_data1]
  port :in_dat_data2 => [:u_active, :in_dat_data2]
  port :in_dat_data3 => [:u_active, :in_dat_data3]
  port :in_dat_data4 => [:u_active, :in_dat_data4]
  port :in_dat_data5 => [:u_active, :in_dat_data5]
  port :in_dat_data6 => [:u_active, :in_dat_data6]
  port :in_dat_data7 => [:u_active, :in_dat_data7]
  port :in_dat_mask => [:u_active, :in_dat_mask]
  port :in_dat_pvld => [:u_active, :in_dat_pvld]
  port :in_dat_stripe_end => [:u_active, :in_dat_stripe_end]
  port :in_dat_stripe_st => [:u_active, :in_dat_stripe_st]
  port :in_wt_data0 => [:u_active, :in_wt_data0]
  port :in_wt_data1 => [:u_active, :in_wt_data1]
  port :in_wt_data2 => [:u_active, :in_wt_data2]
  port :in_wt_data3 => [:u_active, :in_wt_data3]
  port :in_wt_data4 => [:u_active, :in_wt_data4]
  port :in_wt_data5 => [:u_active, :in_wt_data5]
  port :in_wt_data6 => [:u_active, :in_wt_data6]
  port :in_wt_data7 => [:u_active, :in_wt_data7]
  port :in_wt_mask => [:u_active, :in_wt_mask]
  port :in_wt_pvld => [:u_active, :in_wt_pvld]
  port :in_wt_sel => [:u_active, :in_wt_sel]
  port [:u_active, :dat0_actv_data] => :dat0_actv_data
  port [:u_active, :dat0_actv_nz] => :dat0_actv_nz
  port [:u_active, :dat0_actv_pvld] => :dat0_actv_pvld
  port [:u_active, :dat0_pre_mask] => :dat0_pre_mask
  port [:u_active, :dat0_pre_pvld] => :dat0_pre_pvld
  port [:u_active, :dat0_pre_stripe_end] => :dat0_pre_stripe_end
  port [:u_active, :dat0_pre_stripe_st] => :dat0_pre_stripe_st
  port [:u_active, :dat1_actv_data] => :dat1_actv_data
  port [:u_active, :dat1_actv_nz] => :dat1_actv_nz
  port [:u_active, :dat1_actv_pvld] => :dat1_actv_pvld
  port [:u_active, :dat1_pre_mask] => :dat1_pre_mask
  port [:u_active, :dat1_pre_pvld] => :dat1_pre_pvld
  port [:u_active, :dat1_pre_stripe_end] => :dat1_pre_stripe_end
  port [:u_active, :dat1_pre_stripe_st] => :dat1_pre_stripe_st
  port [:u_active, :dat2_actv_data] => :dat2_actv_data
  port [:u_active, :dat2_actv_nz] => :dat2_actv_nz
  port [:u_active, :dat2_actv_pvld] => :dat2_actv_pvld
  port [:u_active, :dat2_pre_mask] => :dat2_pre_mask
  port [:u_active, :dat2_pre_pvld] => :dat2_pre_pvld
  port [:u_active, :dat2_pre_stripe_end] => :dat2_pre_stripe_end
  port [:u_active, :dat2_pre_stripe_st] => :dat2_pre_stripe_st
  port [:u_active, :dat3_actv_data] => :dat3_actv_data
  port [:u_active, :dat3_actv_nz] => :dat3_actv_nz
  port [:u_active, :dat3_actv_pvld] => :dat3_actv_pvld
  port [:u_active, :dat3_pre_mask] => :dat3_pre_mask
  port [:u_active, :dat3_pre_pvld] => :dat3_pre_pvld
  port [:u_active, :dat3_pre_stripe_end] => :dat3_pre_stripe_end
  port [:u_active, :dat3_pre_stripe_st] => :dat3_pre_stripe_st
  port [:u_active, :wt0_actv_data] => :wt0_actv_data
  port [:u_active, :wt0_actv_nz] => :wt0_actv_nz
  port [:u_active, :wt0_actv_pvld] => :wt0_actv_pvld
  port [:u_active, :wt0_sd_mask] => :wt0_sd_mask
  port [:u_active, :wt0_sd_pvld] => :wt0_sd_pvld
  port [:u_active, :wt1_actv_data] => :wt1_actv_data
  port [:u_active, :wt1_actv_nz] => :wt1_actv_nz
  port [:u_active, :wt1_actv_pvld] => :wt1_actv_pvld
  port [:u_active, :wt1_sd_mask] => :wt1_sd_mask
  port [:u_active, :wt1_sd_pvld] => :wt1_sd_pvld
  port [:u_active, :wt2_actv_data] => :wt2_actv_data
  port [:u_active, :wt2_actv_nz] => :wt2_actv_nz
  port [:u_active, :wt2_actv_pvld] => :wt2_actv_pvld
  port [:u_active, :wt2_sd_mask] => :wt2_sd_mask
  port [:u_active, :wt2_sd_pvld] => :wt2_sd_pvld
  port [:u_active, :wt3_actv_data] => :wt3_actv_data
  port [:u_active, :wt3_actv_nz] => :wt3_actv_nz
  port [:u_active, :wt3_actv_pvld] => :wt3_actv_pvld
  port [:u_active, :wt3_sd_mask] => :wt3_sd_mask
  port [:u_active, :wt3_sd_pvld] => :wt3_sd_pvld

  instance :u_mac_0, NvNvdlaCmacCoreMac
  port :nvdla_op_gated_clk_0 => [:u_mac_0, :nvdla_core_clk]
  port :nvdla_op_gated_clk_0 => [:u_mac_0, :nvdla_wg_clk]
  port :nvdla_core_rstn => [:u_mac_0, :nvdla_core_rstn]
  port :cfg_is_wg => [:u_mac_0, :cfg_is_wg]
  port :cfg_reg_en => [:u_mac_0, :cfg_reg_en]
  port :dat0_actv_data => [:u_mac_0, :dat_actv_data]
  port :dat0_actv_nz => [:u_mac_0, :dat_actv_nz]
  port :dat0_actv_pvld => [:u_mac_0, :dat_actv_pvld]
  port :wt0_actv_data => [:u_mac_0, :wt_actv_data]
  port :wt0_actv_nz => [:u_mac_0, :wt_actv_nz]
  port :wt0_actv_pvld => [:u_mac_0, :wt_actv_pvld]
  port [:u_mac_0, :mac_out_data] => :out_data0
  port [:u_mac_0, :mac_out_pvld] => :u_mac_0_mac_out_pvld

  instance :u_mac_1, NvNvdlaCmacCoreMac
  port :nvdla_op_gated_clk_1 => [:u_mac_1, :nvdla_core_clk]
  port :nvdla_op_gated_clk_1 => [:u_mac_1, :nvdla_wg_clk]
  port :nvdla_core_rstn => [:u_mac_1, :nvdla_core_rstn]
  port :cfg_is_wg => [:u_mac_1, :cfg_is_wg]
  port :cfg_reg_en => [:u_mac_1, :cfg_reg_en]
  port :dat1_actv_data => [:u_mac_1, :dat_actv_data]
  port :dat1_actv_nz => [:u_mac_1, :dat_actv_nz]
  port :dat1_actv_pvld => [:u_mac_1, :dat_actv_pvld]
  port :wt1_actv_data => [:u_mac_1, :wt_actv_data]
  port :wt1_actv_nz => [:u_mac_1, :wt_actv_nz]
  port :wt1_actv_pvld => [:u_mac_1, :wt_actv_pvld]
  port [:u_mac_1, :mac_out_data] => :out_data1
  port [:u_mac_1, :mac_out_pvld] => :u_mac_1_mac_out_pvld

  instance :u_mac_2, NvNvdlaCmacCoreMac
  port :nvdla_op_gated_clk_2 => [:u_mac_2, :nvdla_core_clk]
  port :nvdla_op_gated_clk_2 => [:u_mac_2, :nvdla_wg_clk]
  port :nvdla_core_rstn => [:u_mac_2, :nvdla_core_rstn]
  port :cfg_is_wg => [:u_mac_2, :cfg_is_wg]
  port :cfg_reg_en => [:u_mac_2, :cfg_reg_en]
  port :dat2_actv_data => [:u_mac_2, :dat_actv_data]
  port :dat2_actv_nz => [:u_mac_2, :dat_actv_nz]
  port :dat2_actv_pvld => [:u_mac_2, :dat_actv_pvld]
  port :wt2_actv_data => [:u_mac_2, :wt_actv_data]
  port :wt2_actv_nz => [:u_mac_2, :wt_actv_nz]
  port :wt2_actv_pvld => [:u_mac_2, :wt_actv_pvld]
  port [:u_mac_2, :mac_out_data] => :out_data2
  port [:u_mac_2, :mac_out_pvld] => :u_mac_2_mac_out_pvld

  instance :u_mac_3, NvNvdlaCmacCoreMac
  port :nvdla_op_gated_clk_3 => [:u_mac_3, :nvdla_core_clk]
  port :nvdla_op_gated_clk_3 => [:u_mac_3, :nvdla_wg_clk]
  port :nvdla_core_rstn => [:u_mac_3, :nvdla_core_rstn]
  port :cfg_is_wg => [:u_mac_3, :cfg_is_wg]
  port :cfg_reg_en => [:u_mac_3, :cfg_reg_en]
  port :dat3_actv_data => [:u_mac_3, :dat_actv_data]
  port :dat3_actv_nz => [:u_mac_3, :dat_actv_nz]
  port :dat3_actv_pvld => [:u_mac_3, :dat_actv_pvld]
  port :wt3_actv_data => [:u_mac_3, :wt_actv_data]
  port :wt3_actv_nz => [:u_mac_3, :wt_actv_nz]
  port :wt3_actv_pvld => [:u_mac_3, :wt_actv_pvld]
  port [:u_mac_3, :mac_out_data] => :out_data3
  port [:u_mac_3, :mac_out_pvld] => :u_mac_3_mac_out_pvld

  instance :u_rt_out, NvNvdlaCmacCoreRtOut
  port :nvdla_op_gated_clk_6 => [:u_rt_out, :nvdla_core_clk]
  port :nvdla_op_gated_clk_6 => [:u_rt_out, :nvdla_wg_clk]
  port :nvdla_core_rstn => [:u_rt_out, :nvdla_core_rstn]
  port :cfg_is_wg => [:u_rt_out, :cfg_is_wg]
  port :cfg_reg_en => [:u_rt_out, :cfg_reg_en]
  port :out_data0 => [:u_rt_out, :out_data0]
  port :out_data1 => [:u_rt_out, :out_data1]
  port :out_data2 => [:u_rt_out, :out_data2]
  port :out_data3 => [:u_rt_out, :out_data3]
  port :out_mask => [:u_rt_out, :out_mask]
  port :out_pd => [:u_rt_out, :out_pd]
  port :out_pvld => [:u_rt_out, :out_pvld]
  port [:u_rt_out, :dp2reg_done] => :dp2reg_done
  port [:u_rt_out, :mac2accu_data0] => :mac2accu_data0
  port [:u_rt_out, :mac2accu_data1] => :mac2accu_data1
  port [:u_rt_out, :mac2accu_data2] => :mac2accu_data2
  port [:u_rt_out, :mac2accu_data3] => :mac2accu_data3
  port [:u_rt_out, :mac2accu_mask] => :mac2accu_mask
  port [:u_rt_out, :mac2accu_pd] => :mac2accu_pd
  port [:u_rt_out, :mac2accu_pvld] => :mac2accu_pvld

  instance :u_slcg_op_0, NvNvdlaCmacCoreSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_0, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_0, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_0, :nvdla_core_rstn]
  port :u_slcg_op_0_slcg_en_src_0 => [:u_slcg_op_0, :slcg_en_src_0]
  port :u_slcg_op_0_slcg_en_src_1 => [:u_slcg_op_0, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_0, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_0, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_0

  instance :u_slcg_op_1, NvNvdlaCmacCoreSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_1, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_1, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_1, :nvdla_core_rstn]
  port :u_slcg_op_1_slcg_en_src_0 => [:u_slcg_op_1, :slcg_en_src_0]
  port :u_slcg_op_1_slcg_en_src_1 => [:u_slcg_op_1, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_1, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_1, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_1

  instance :u_slcg_op_2, NvNvdlaCmacCoreSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_2, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_2, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_2, :nvdla_core_rstn]
  port :u_slcg_op_2_slcg_en_src_0 => [:u_slcg_op_2, :slcg_en_src_0]
  port :u_slcg_op_2_slcg_en_src_1 => [:u_slcg_op_2, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_2, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_2, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_2

  instance :u_slcg_op_3, NvNvdlaCmacCoreSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_3, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_3, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_3, :nvdla_core_rstn]
  port :u_slcg_op_3_slcg_en_src_0 => [:u_slcg_op_3, :slcg_en_src_0]
  port :u_slcg_op_3_slcg_en_src_1 => [:u_slcg_op_3, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_3, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_3, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_3

  instance :u_slcg_op_4, NvNvdlaCmacCoreSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_4, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_4, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_4, :nvdla_core_rstn]
  port :u_slcg_op_4_slcg_en_src_0 => [:u_slcg_op_4, :slcg_en_src_0]
  port :u_slcg_op_4_slcg_en_src_1 => [:u_slcg_op_4, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_4, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_4, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_4

  instance :u_slcg_op_5, NvNvdlaCmacCoreSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_5, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_5, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_5, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_5, :nvdla_core_rstn]
  port :u_slcg_op_5_slcg_en_src_0 => [:u_slcg_op_5, :slcg_en_src_0]
  port :u_slcg_op_5_slcg_en_src_1 => [:u_slcg_op_5, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_5, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_5, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_5

  instance :u_slcg_op_6, NvNvdlaCmacCoreSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_6, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_6, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_6, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_6, :nvdla_core_rstn]
  port :u_slcg_op_6_slcg_en_src_0 => [:u_slcg_op_6, :slcg_en_src_0]
  port :u_slcg_op_6_slcg_en_src_1 => [:u_slcg_op_6, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_6, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_6, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_6

  sequential clock: :nvdla_core_clk do
    in_dat_pd_d1 <= mux(in_dat_pvld, in_dat_pd, in_dat_pd_d1)
  end

  sequential clock: :nvdla_core_clk do
    in_dat_pvld_d1 <= in_dat_pvld
  end

  sequential clock: :nvdla_core_clk do
    in_dat_pd_d2 <= mux(in_dat_pvld_d1, in_dat_pd_d1, in_dat_pd_d2)
  end

  sequential clock: :nvdla_core_clk do
    in_dat_pvld_d2 <= in_dat_pvld_d1
  end

  behavior do
    mac2accu_mode <= lit(0, width: 1)
    out_pd <= in_dat_pd_d2
    out_pvld <= in_dat_pvld_d2
    u_slcg_op_0_slcg_en_src_0 <= slcg_op_en[0]
    u_slcg_op_0_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_op_1_slcg_en_src_0 <= slcg_op_en[1]
    u_slcg_op_1_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_op_2_slcg_en_src_0 <= slcg_op_en[2]
    u_slcg_op_2_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_op_3_slcg_en_src_0 <= slcg_op_en[3]
    u_slcg_op_3_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_op_4_slcg_en_src_0 <= slcg_op_en[4]
    u_slcg_op_4_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_op_5_slcg_en_src_0 <= slcg_op_en[5]
    u_slcg_op_5_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_op_6_slcg_en_src_0 <= slcg_op_en[6]
    u_slcg_op_6_slcg_en_src_1 <= lit(1, width: 1)
    out_mask <= cat(u_mac_3_mac_out_pvld, u_mac_2_mac_out_pvld, u_mac_1_mac_out_pvld, u_mac_0_mac_out_pvld)
  end
end
