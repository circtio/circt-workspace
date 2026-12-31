# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_LUT_ctrl.v:2 (fixed configuration)
class NvNvdlaCdpDpLutCtrl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_LUT_ctrl"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dp2lut_prdy
  input :reg2dp_lut_le_function
  input :reg2dp_lut_le_index_offset, width: 8
  input :reg2dp_lut_le_index_select, width: 8
  input :reg2dp_lut_le_start_high, width: 6
  input :reg2dp_lut_le_start_low, width: 32
  input :reg2dp_lut_lo_index_select, width: 8
  input :reg2dp_lut_lo_start_high, width: 6
  input :reg2dp_lut_lo_start_low, width: 32
  input :reg2dp_sqsum_bypass
  input :sum2itp_pd, width: 21
  input :sum2itp_pvld
  input :sum2sync_prdy
  output :dp2lut_X_entry_0, width: 10
  output :dp2lut_Xinfo_0, width: 18
  output :dp2lut_Y_entry_0, width: 10
  output :dp2lut_Yinfo_0, width: 18
  output :dp2lut_pvld
  output :sum2itp_prdy
  output :sum2sync_pd, width: 21
  output :sum2sync_pvld

  wire :dp2lut_X_info_0, width: 18
  wire :dp2lut_X_pd_0, width: 10
  wire :dp2lut_Y_info_0, width: 18
  wire :dp2lut_Y_pd_0, width: 10
  wire :sum2itp_pd_0, width: 21
  wire :dp2lut_rdy
  wire :dp2lut_vld
  wire :sum2itp_rdy
  wire :sum2itp_vld
  wire :u_LUT_CTRL_unit0_dp2lut_pvld
  wire :u_LUT_CTRL_unit0_sum2itp_prdy

  instance :u_LUT_CTRL_unit0, NvNvdlaCdpDpLutCtrlUnit
  port :nvdla_core_clk => [:u_LUT_CTRL_unit0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_LUT_CTRL_unit0, :nvdla_core_rstn]
  port :dp2lut_rdy => [:u_LUT_CTRL_unit0, :dp2lut_prdy]
  port :reg2dp_lut_le_function => [:u_LUT_CTRL_unit0, :reg2dp_lut_le_function]
  port :reg2dp_lut_le_index_offset => [:u_LUT_CTRL_unit0, :reg2dp_lut_le_index_offset]
  port :reg2dp_lut_le_index_select => [:u_LUT_CTRL_unit0, :reg2dp_lut_le_index_select]
  port :reg2dp_lut_le_start_high => [:u_LUT_CTRL_unit0, :reg2dp_lut_le_start_high]
  port :reg2dp_lut_le_start_low => [:u_LUT_CTRL_unit0, :reg2dp_lut_le_start_low]
  port :reg2dp_lut_lo_index_select => [:u_LUT_CTRL_unit0, :reg2dp_lut_lo_index_select]
  port :reg2dp_lut_lo_start_high => [:u_LUT_CTRL_unit0, :reg2dp_lut_lo_start_high]
  port :reg2dp_lut_lo_start_low => [:u_LUT_CTRL_unit0, :reg2dp_lut_lo_start_low]
  port :reg2dp_sqsum_bypass => [:u_LUT_CTRL_unit0, :reg2dp_sqsum_bypass]
  port :sum2itp_pd_0 => [:u_LUT_CTRL_unit0, :sum2itp_pd]
  port :sum2itp_vld => [:u_LUT_CTRL_unit0, :sum2itp_pvld]
  port [:u_LUT_CTRL_unit0, :dp2lut_X_info] => :dp2lut_X_info_0
  port [:u_LUT_CTRL_unit0, :dp2lut_X_pd] => :dp2lut_X_pd_0
  port [:u_LUT_CTRL_unit0, :dp2lut_Y_info] => :dp2lut_Y_info_0
  port [:u_LUT_CTRL_unit0, :dp2lut_Y_pd] => :dp2lut_Y_pd_0
  port [:u_LUT_CTRL_unit0, :dp2lut_pvld] => :u_LUT_CTRL_unit0_dp2lut_pvld
  port [:u_LUT_CTRL_unit0, :sum2itp_prdy] => :u_LUT_CTRL_unit0_sum2itp_prdy

  behavior do
    sum2itp_prdy <= (reduce_and(sum2itp_rdy) & sum2sync_prdy)
    sum2sync_pvld <= (sum2itp_pvld & reduce_and(sum2itp_rdy))
    sum2sync_pd <= sum2itp_pd
    sum2itp_vld <= (sum2itp_pvld & sum2sync_prdy)
    sum2itp_pd_0 <= sum2itp_pd
    dp2lut_X_entry_0 <= dp2lut_X_pd_0
    dp2lut_Y_entry_0 <= dp2lut_Y_pd_0
    dp2lut_Xinfo_0 <= dp2lut_X_info_0
    dp2lut_Yinfo_0 <= dp2lut_Y_info_0
    dp2lut_pvld <= reduce_and(dp2lut_vld)
    dp2lut_rdy <= dp2lut_prdy
    dp2lut_vld <= u_LUT_CTRL_unit0_dp2lut_pvld
    sum2itp_rdy <= u_LUT_CTRL_unit0_sum2itp_prdy
  end
end
