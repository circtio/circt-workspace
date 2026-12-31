# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_dp.v:2 (fixed configuration)
class NvNvdlaCdpDp < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_dp"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cdp_dp2wdma_ready
  input :cdp_rdma2dp_pd, width: 33
  input :cdp_rdma2dp_valid
  input :dp2reg_done
  input :nvdla_core_clk_orig
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_datin_offset, width: 16
  input :reg2dp_datin_scale, width: 16
  input :reg2dp_datin_shifter, width: 5
  input :reg2dp_datout_offset, width: 32
  input :reg2dp_datout_scale, width: 16
  input :reg2dp_datout_shifter, width: 6
  input :reg2dp_lut_access_type
  input :reg2dp_lut_addr, width: 10
  input :reg2dp_lut_data, width: 16
  input :reg2dp_lut_data_trigger
  input :reg2dp_lut_hybrid_priority
  input :reg2dp_lut_le_end_high, width: 6
  input :reg2dp_lut_le_end_low, width: 32
  input :reg2dp_lut_le_function
  input :reg2dp_lut_le_index_offset, width: 8
  input :reg2dp_lut_le_index_select, width: 8
  input :reg2dp_lut_le_slope_oflow_scale, width: 16
  input :reg2dp_lut_le_slope_oflow_shift, width: 5
  input :reg2dp_lut_le_slope_uflow_scale, width: 16
  input :reg2dp_lut_le_slope_uflow_shift, width: 5
  input :reg2dp_lut_le_start_high, width: 6
  input :reg2dp_lut_le_start_low, width: 32
  input :reg2dp_lut_lo_end_high, width: 6
  input :reg2dp_lut_lo_end_low, width: 32
  input :reg2dp_lut_lo_index_select, width: 8
  input :reg2dp_lut_lo_slope_oflow_scale, width: 16
  input :reg2dp_lut_lo_slope_oflow_shift, width: 5
  input :reg2dp_lut_lo_slope_uflow_scale, width: 16
  input :reg2dp_lut_lo_slope_uflow_shift, width: 5
  input :reg2dp_lut_lo_start_high, width: 6
  input :reg2dp_lut_lo_start_low, width: 32
  input :reg2dp_lut_oflow_priority
  input :reg2dp_lut_table_id
  input :reg2dp_lut_uflow_priority
  input :reg2dp_mul_bypass
  input :reg2dp_normalz_len, width: 2
  input :reg2dp_sqsum_bypass
  output :cdp_dp2wdma_pd, width: 25
  output :cdp_dp2wdma_valid
  output :cdp_rdma2dp_ready
  output :dp2reg_d0_out_saturation, width: 32
  output :dp2reg_d0_perf_lut_hybrid, width: 32
  output :dp2reg_d0_perf_lut_le_hit, width: 32
  output :dp2reg_d0_perf_lut_lo_hit, width: 32
  output :dp2reg_d0_perf_lut_oflow, width: 32
  output :dp2reg_d0_perf_lut_uflow, width: 32
  output :dp2reg_d1_out_saturation, width: 32
  output :dp2reg_d1_perf_lut_hybrid, width: 32
  output :dp2reg_d1_perf_lut_le_hit, width: 32
  output :dp2reg_d1_perf_lut_lo_hit, width: 32
  output :dp2reg_d1_perf_lut_oflow, width: 32
  output :dp2reg_d1_perf_lut_uflow, width: 32
  output :dp2reg_lut_data, width: 16

  wire :sqsum_bypass_en
  wire :bufin_pd, width: 26
  wire :cvt2buf_pd, width: 26
  wire :cvt2sync_pd, width: 26
  wire :cvtin_out_int8_ext, width: 21
  wire :lutctrl_in_pd, width: 21
  wire :mul2ocvt_pd, width: 25
  wire :sum2itp_pd, width: 21
  wire :sum2sync_pd, width: 21
  wire :sync2itp_pd, width: 21
  wire :sync2mul_pd, width: 9
  wire :bufin_prdy
  wire :bufin_pvld
  wire :cvt2buf_prdy
  wire :cvt2buf_pvld
  wire :cvt2sync_prdy
  wire :cvt2sync_pvld
  wire :cvtin_out_int8_0, width: 9
  wire :dp2lut_X_entry_0, width: 10
  wire :dp2lut_Xinfo_0, width: 18
  wire :dp2lut_Y_entry_0, width: 10
  wire :dp2lut_Yinfo_0, width: 18
  wire :dp2lut_prdy
  wire :dp2lut_pvld
  wire :intp2mul_pd_0, width: 17
  wire :lut2intp_X_data_00, width: 32
  wire :lut2intp_X_data_00_17b, width: 17
  wire :lut2intp_X_data_01, width: 32
  wire :lut2intp_X_info_0, width: 20
  wire :intp2mul_prdy
  wire :intp2mul_pvld
  wire :lut2intp_X_sel
  wire :lut2intp_Y_sel
  wire :lut2intp_prdy
  wire :lut2intp_pvld
  wire :lutctrl_in_pvld
  wire :mul2ocvt_prdy
  wire :mul2ocvt_pvld
  wire :normalz_buf_data, width: 98
  wire :normalz_buf_data_prdy
  wire :normalz_buf_data_pvld
  wire :sum2itp_prdy
  wire :sum2itp_pvld
  wire :sum2sync_prdy
  wire :sum2sync_pvld
  wire :sync2itp_prdy
  wire :sync2itp_pvld
  wire :sync2mul_prdy
  wire :sync2mul_pvld
  wire :sync2ocvt_pd, width: 17
  wire :sync2ocvt_prdy
  wire :sync2ocvt_pvld
  wire :u_NV_NVDLA_CDP_DP_syncfifo_sync2ocvt_pd, width: 17
  wire :u_NV_NVDLA_CDP_DP_lut_dp2reg_lut_data, width: 16
  wire :u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_hybrid, width: 32
  wire :u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_le_hit, width: 32
  wire :u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_lo_hit, width: 32
  wire :u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_oflow, width: 32
  wire :u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_uflow, width: 32
  wire :u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_hybrid, width: 32
  wire :u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_le_hit, width: 32
  wire :u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_lo_hit, width: 32
  wire :u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_oflow, width: 32
  wire :u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_uflow, width: 32
  wire :u_NV_NVDLA_CDP_DP_intp_intp2mul_pd_0, width: 17

  instance :u_NV_NVDLA_CDP_DP_cvtin, NvNvdlaCdpDpCvtin
  port :nvdla_core_clk => [:u_NV_NVDLA_CDP_DP_cvtin, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDP_DP_cvtin, :nvdla_core_rstn]
  port :cdp_rdma2dp_pd => [:u_NV_NVDLA_CDP_DP_cvtin, :cdp_rdma2dp_pd]
  port :cdp_rdma2dp_valid => [:u_NV_NVDLA_CDP_DP_cvtin, :cdp_rdma2dp_valid]
  port :cvt2buf_prdy => [:u_NV_NVDLA_CDP_DP_cvtin, :cvt2buf_prdy]
  port :cvt2sync_prdy => [:u_NV_NVDLA_CDP_DP_cvtin, :cvt2sync_prdy]
  port :reg2dp_datin_offset => [:u_NV_NVDLA_CDP_DP_cvtin, :reg2dp_datin_offset]
  port :reg2dp_datin_scale => [:u_NV_NVDLA_CDP_DP_cvtin, :reg2dp_datin_scale]
  port :reg2dp_datin_shifter => [:u_NV_NVDLA_CDP_DP_cvtin, :reg2dp_datin_shifter]
  port [:u_NV_NVDLA_CDP_DP_cvtin, :cdp_rdma2dp_ready] => :cdp_rdma2dp_ready
  port [:u_NV_NVDLA_CDP_DP_cvtin, :cvt2buf_pd] => :cvt2buf_pd
  port [:u_NV_NVDLA_CDP_DP_cvtin, :cvt2buf_pvld] => :cvt2buf_pvld
  port [:u_NV_NVDLA_CDP_DP_cvtin, :cvt2sync_pd] => :cvt2sync_pd
  port [:u_NV_NVDLA_CDP_DP_cvtin, :cvt2sync_pvld] => :cvt2sync_pvld

  instance :u_NV_NVDLA_CDP_DP_syncfifo, NvNvdlaCdpDpSyncfifo
  port :nvdla_core_clk => [:u_NV_NVDLA_CDP_DP_syncfifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDP_DP_syncfifo, :nvdla_core_rstn]
  port :cvt2sync_pd => [:u_NV_NVDLA_CDP_DP_syncfifo, :cvt2sync_pd]
  port :cvt2sync_pvld => [:u_NV_NVDLA_CDP_DP_syncfifo, :cvt2sync_pvld]
  port :pwrbus_ram_pd => [:u_NV_NVDLA_CDP_DP_syncfifo, :pwrbus_ram_pd]
  port :sum2sync_pd => [:u_NV_NVDLA_CDP_DP_syncfifo, :sum2sync_pd]
  port :sum2sync_pvld => [:u_NV_NVDLA_CDP_DP_syncfifo, :sum2sync_pvld]
  port :sync2itp_prdy => [:u_NV_NVDLA_CDP_DP_syncfifo, :sync2itp_prdy]
  port :sync2mul_prdy => [:u_NV_NVDLA_CDP_DP_syncfifo, :sync2mul_prdy]
  port :sync2ocvt_prdy => [:u_NV_NVDLA_CDP_DP_syncfifo, :sync2ocvt_prdy]
  port [:u_NV_NVDLA_CDP_DP_syncfifo, :cvt2sync_prdy] => :cvt2sync_prdy
  port [:u_NV_NVDLA_CDP_DP_syncfifo, :sum2sync_prdy] => :sum2sync_prdy
  port [:u_NV_NVDLA_CDP_DP_syncfifo, :sync2itp_pd] => :sync2itp_pd
  port [:u_NV_NVDLA_CDP_DP_syncfifo, :sync2itp_pvld] => :sync2itp_pvld
  port [:u_NV_NVDLA_CDP_DP_syncfifo, :sync2mul_pd] => :sync2mul_pd
  port [:u_NV_NVDLA_CDP_DP_syncfifo, :sync2mul_pvld] => :sync2mul_pvld
  port [:u_NV_NVDLA_CDP_DP_syncfifo, :sync2ocvt_pd] => :u_NV_NVDLA_CDP_DP_syncfifo_sync2ocvt_pd
  port [:u_NV_NVDLA_CDP_DP_syncfifo, :sync2ocvt_pvld] => :sync2ocvt_pvld

  instance :u_NV_NVDLA_CDP_DP_bufferin, NvNvdlaCdpDpBufferinTp1
  port :nvdla_core_clk => [:u_NV_NVDLA_CDP_DP_bufferin, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDP_DP_bufferin, :nvdla_core_rstn]
  port :bufin_pd => [:u_NV_NVDLA_CDP_DP_bufferin, :cdp_rdma2dp_pd]
  port :bufin_pvld => [:u_NV_NVDLA_CDP_DP_bufferin, :cdp_rdma2dp_valid]
  port :normalz_buf_data_prdy => [:u_NV_NVDLA_CDP_DP_bufferin, :normalz_buf_data_prdy]
  port [:u_NV_NVDLA_CDP_DP_bufferin, :cdp_rdma2dp_ready] => :bufin_prdy
  port [:u_NV_NVDLA_CDP_DP_bufferin, :normalz_buf_data] => :normalz_buf_data
  port [:u_NV_NVDLA_CDP_DP_bufferin, :normalz_buf_data_pvld] => :normalz_buf_data_pvld

  instance :u_NV_NVDLA_CDP_DP_sum, NvNvdlaCdpDpSum
  port :nvdla_core_clk => [:u_NV_NVDLA_CDP_DP_sum, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDP_DP_sum, :nvdla_core_rstn]
  port :normalz_buf_data => [:u_NV_NVDLA_CDP_DP_sum, :normalz_buf_data]
  port :normalz_buf_data_pvld => [:u_NV_NVDLA_CDP_DP_sum, :normalz_buf_data_pvld]
  port :reg2dp_normalz_len => [:u_NV_NVDLA_CDP_DP_sum, :reg2dp_normalz_len]
  port :sum2itp_prdy => [:u_NV_NVDLA_CDP_DP_sum, :sum2itp_prdy]
  port [:u_NV_NVDLA_CDP_DP_sum, :normalz_buf_data_prdy] => :normalz_buf_data_prdy
  port [:u_NV_NVDLA_CDP_DP_sum, :sum2itp_pd] => :sum2itp_pd
  port [:u_NV_NVDLA_CDP_DP_sum, :sum2itp_pvld] => :sum2itp_pvld

  instance :u_NV_NVDLA_CDP_DP_LUT_ctrl, NvNvdlaCdpDpLutCtrl
  port :nvdla_core_clk => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :nvdla_core_rstn]
  port :dp2lut_prdy => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :dp2lut_prdy]
  port :reg2dp_lut_le_function => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :reg2dp_lut_le_function]
  port :reg2dp_lut_le_index_offset => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :reg2dp_lut_le_index_offset]
  port :reg2dp_lut_le_index_select => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :reg2dp_lut_le_index_select]
  port :reg2dp_lut_le_start_high => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :reg2dp_lut_le_start_high]
  port :reg2dp_lut_le_start_low => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :reg2dp_lut_le_start_low]
  port :reg2dp_lut_lo_index_select => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :reg2dp_lut_lo_index_select]
  port :reg2dp_lut_lo_start_high => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :reg2dp_lut_lo_start_high]
  port :reg2dp_lut_lo_start_low => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :reg2dp_lut_lo_start_low]
  port :reg2dp_sqsum_bypass => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :reg2dp_sqsum_bypass]
  port :lutctrl_in_pd => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :sum2itp_pd]
  port :lutctrl_in_pvld => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :sum2itp_pvld]
  port :sum2sync_prdy => [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :sum2sync_prdy]
  port [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :dp2lut_X_entry_0] => :dp2lut_X_entry_0
  port [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :dp2lut_Xinfo_0] => :dp2lut_Xinfo_0
  port [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :dp2lut_Y_entry_0] => :dp2lut_Y_entry_0
  port [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :dp2lut_Yinfo_0] => :dp2lut_Yinfo_0
  port [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :dp2lut_pvld] => :dp2lut_pvld
  port [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :sum2itp_prdy] => :sum2itp_prdy
  port [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :sum2sync_pd] => :sum2sync_pd
  port [:u_NV_NVDLA_CDP_DP_LUT_ctrl, :sum2sync_pvld] => :sum2sync_pvld

  instance :u_NV_NVDLA_CDP_DP_lut, NvNvdlaCdpDpLut
  port :nvdla_core_clk => [:u_NV_NVDLA_CDP_DP_lut, :nvdla_core_clk]
  port :nvdla_core_clk_orig => [:u_NV_NVDLA_CDP_DP_lut, :nvdla_core_clk_orig]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDP_DP_lut, :nvdla_core_rstn]
  port :dp2lut_X_entry_0 => [:u_NV_NVDLA_CDP_DP_lut, :dp2lut_X_entry_0]
  port :dp2lut_Xinfo_0 => [:u_NV_NVDLA_CDP_DP_lut, :dp2lut_Xinfo_0]
  port :dp2lut_Y_entry_0 => [:u_NV_NVDLA_CDP_DP_lut, :dp2lut_Y_entry_0]
  port :dp2lut_Yinfo_0 => [:u_NV_NVDLA_CDP_DP_lut, :dp2lut_Yinfo_0]
  port :dp2lut_pvld => [:u_NV_NVDLA_CDP_DP_lut, :dp2lut_pvld]
  port :lut2intp_prdy => [:u_NV_NVDLA_CDP_DP_lut, :lut2intp_prdy]
  port :reg2dp_lut_access_type => [:u_NV_NVDLA_CDP_DP_lut, :reg2dp_lut_access_type]
  port :reg2dp_lut_addr => [:u_NV_NVDLA_CDP_DP_lut, :reg2dp_lut_addr]
  port :reg2dp_lut_data => [:u_NV_NVDLA_CDP_DP_lut, :reg2dp_lut_data]
  port :reg2dp_lut_data_trigger => [:u_NV_NVDLA_CDP_DP_lut, :reg2dp_lut_data_trigger]
  port :reg2dp_lut_hybrid_priority => [:u_NV_NVDLA_CDP_DP_lut, :reg2dp_lut_hybrid_priority]
  port :reg2dp_lut_oflow_priority => [:u_NV_NVDLA_CDP_DP_lut, :reg2dp_lut_oflow_priority]
  port :reg2dp_lut_table_id => [:u_NV_NVDLA_CDP_DP_lut, :reg2dp_lut_table_id]
  port :reg2dp_lut_uflow_priority => [:u_NV_NVDLA_CDP_DP_lut, :reg2dp_lut_uflow_priority]
  port [:u_NV_NVDLA_CDP_DP_lut, :dp2lut_prdy] => :dp2lut_prdy
  port [:u_NV_NVDLA_CDP_DP_lut, :dp2reg_lut_data] => :u_NV_NVDLA_CDP_DP_lut_dp2reg_lut_data
  port [:u_NV_NVDLA_CDP_DP_lut, :lut2intp_X_data_00] => :lut2intp_X_data_00
  port [:u_NV_NVDLA_CDP_DP_lut, :lut2intp_X_data_00_17b] => :lut2intp_X_data_00_17b
  port [:u_NV_NVDLA_CDP_DP_lut, :lut2intp_X_data_01] => :lut2intp_X_data_01
  port [:u_NV_NVDLA_CDP_DP_lut, :lut2intp_X_info_0] => :lut2intp_X_info_0
  port [:u_NV_NVDLA_CDP_DP_lut, :lut2intp_X_sel] => :lut2intp_X_sel
  port [:u_NV_NVDLA_CDP_DP_lut, :lut2intp_Y_sel] => :lut2intp_Y_sel
  port [:u_NV_NVDLA_CDP_DP_lut, :lut2intp_pvld] => :lut2intp_pvld

  instance :u_NV_NVDLA_CDP_DP_intp, NvNvdlaCdpDpIntp
  port :nvdla_core_clk => [:u_NV_NVDLA_CDP_DP_intp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDP_DP_intp, :nvdla_core_rstn]
  port :dp2reg_done => [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_done]
  port :intp2mul_prdy => [:u_NV_NVDLA_CDP_DP_intp, :intp2mul_prdy]
  port :lut2intp_X_data_00 => [:u_NV_NVDLA_CDP_DP_intp, :lut2intp_X_data_00]
  port :lut2intp_X_data_00_17b => [:u_NV_NVDLA_CDP_DP_intp, :lut2intp_X_data_00_17b]
  port :lut2intp_X_data_01 => [:u_NV_NVDLA_CDP_DP_intp, :lut2intp_X_data_01]
  port :lut2intp_X_info_0 => [:u_NV_NVDLA_CDP_DP_intp, :lut2intp_X_info_0]
  port :lut2intp_X_sel => [:u_NV_NVDLA_CDP_DP_intp, :lut2intp_X_sel]
  port :lut2intp_Y_sel => [:u_NV_NVDLA_CDP_DP_intp, :lut2intp_Y_sel]
  port :lut2intp_pvld => [:u_NV_NVDLA_CDP_DP_intp, :lut2intp_pvld]
  port :pwrbus_ram_pd => [:u_NV_NVDLA_CDP_DP_intp, :pwrbus_ram_pd]
  port :reg2dp_lut_le_end_high => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_le_end_high]
  port :reg2dp_lut_le_end_low => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_le_end_low]
  port :reg2dp_lut_le_function => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_le_function]
  port :reg2dp_lut_le_index_offset => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_le_index_offset]
  port :reg2dp_lut_le_slope_oflow_scale => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_le_slope_oflow_scale]
  port :reg2dp_lut_le_slope_oflow_shift => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_le_slope_oflow_shift]
  port :reg2dp_lut_le_slope_uflow_scale => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_le_slope_uflow_scale]
  port :reg2dp_lut_le_slope_uflow_shift => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_le_slope_uflow_shift]
  port :reg2dp_lut_le_start_high => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_le_start_high]
  port :reg2dp_lut_le_start_low => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_le_start_low]
  port :reg2dp_lut_lo_end_high => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_lo_end_high]
  port :reg2dp_lut_lo_end_low => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_lo_end_low]
  port :reg2dp_lut_lo_slope_oflow_scale => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_lo_slope_oflow_scale]
  port :reg2dp_lut_lo_slope_oflow_shift => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_lo_slope_oflow_shift]
  port :reg2dp_lut_lo_slope_uflow_scale => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_lo_slope_uflow_scale]
  port :reg2dp_lut_lo_slope_uflow_shift => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_lo_slope_uflow_shift]
  port :reg2dp_lut_lo_start_high => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_lo_start_high]
  port :reg2dp_lut_lo_start_low => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_lut_lo_start_low]
  port :reg2dp_sqsum_bypass => [:u_NV_NVDLA_CDP_DP_intp, :reg2dp_sqsum_bypass]
  port :sync2itp_pd => [:u_NV_NVDLA_CDP_DP_intp, :sync2itp_pd]
  port :sync2itp_pvld => [:u_NV_NVDLA_CDP_DP_intp, :sync2itp_pvld]
  port [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_d0_perf_lut_hybrid] => :u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_hybrid
  port [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_d0_perf_lut_le_hit] => :u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_le_hit
  port [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_d0_perf_lut_lo_hit] => :u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_lo_hit
  port [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_d0_perf_lut_oflow] => :u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_oflow
  port [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_d0_perf_lut_uflow] => :u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_uflow
  port [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_d1_perf_lut_hybrid] => :u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_hybrid
  port [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_d1_perf_lut_le_hit] => :u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_le_hit
  port [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_d1_perf_lut_lo_hit] => :u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_lo_hit
  port [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_d1_perf_lut_oflow] => :u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_oflow
  port [:u_NV_NVDLA_CDP_DP_intp, :dp2reg_d1_perf_lut_uflow] => :u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_uflow
  port [:u_NV_NVDLA_CDP_DP_intp, :intp2mul_pd_0] => :u_NV_NVDLA_CDP_DP_intp_intp2mul_pd_0
  port [:u_NV_NVDLA_CDP_DP_intp, :intp2mul_pvld] => :intp2mul_pvld
  port [:u_NV_NVDLA_CDP_DP_intp, :lut2intp_prdy] => :lut2intp_prdy
  port [:u_NV_NVDLA_CDP_DP_intp, :sync2itp_prdy] => :sync2itp_prdy

  instance :u_NV_NVDLA_CDP_DP_mul, NvNvdlaCdpDpMul
  port :nvdla_core_clk => [:u_NV_NVDLA_CDP_DP_mul, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDP_DP_mul, :nvdla_core_rstn]
  port :intp2mul_pd_0 => [:u_NV_NVDLA_CDP_DP_mul, :intp2mul_pd_0]
  port :intp2mul_pvld => [:u_NV_NVDLA_CDP_DP_mul, :intp2mul_pvld]
  port :mul2ocvt_prdy => [:u_NV_NVDLA_CDP_DP_mul, :mul2ocvt_prdy]
  port :reg2dp_mul_bypass => [:u_NV_NVDLA_CDP_DP_mul, :reg2dp_mul_bypass]
  port :sync2mul_pd => [:u_NV_NVDLA_CDP_DP_mul, :sync2mul_pd]
  port :sync2mul_pvld => [:u_NV_NVDLA_CDP_DP_mul, :sync2mul_pvld]
  port [:u_NV_NVDLA_CDP_DP_mul, :intp2mul_prdy] => :intp2mul_prdy
  port [:u_NV_NVDLA_CDP_DP_mul, :mul2ocvt_pd] => :mul2ocvt_pd
  port [:u_NV_NVDLA_CDP_DP_mul, :mul2ocvt_pvld] => :mul2ocvt_pvld
  port [:u_NV_NVDLA_CDP_DP_mul, :sync2mul_prdy] => :sync2mul_prdy

  instance :u_NV_NVDLA_CDP_DP_cvtout, NvNvdlaCdpDpCvtout
  port :nvdla_core_clk => [:u_NV_NVDLA_CDP_DP_cvtout, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDP_DP_cvtout, :nvdla_core_rstn]
  port :cdp_dp2wdma_ready => [:u_NV_NVDLA_CDP_DP_cvtout, :cvtout_prdy]
  port :mul2ocvt_pd => [:u_NV_NVDLA_CDP_DP_cvtout, :mul2ocvt_pd]
  port :mul2ocvt_pvld => [:u_NV_NVDLA_CDP_DP_cvtout, :mul2ocvt_pvld]
  port :reg2dp_datout_offset => [:u_NV_NVDLA_CDP_DP_cvtout, :reg2dp_datout_offset]
  port :reg2dp_datout_scale => [:u_NV_NVDLA_CDP_DP_cvtout, :reg2dp_datout_scale]
  port :reg2dp_datout_shifter => [:u_NV_NVDLA_CDP_DP_cvtout, :reg2dp_datout_shifter]
  port :sync2ocvt_pd => [:u_NV_NVDLA_CDP_DP_cvtout, :sync2ocvt_pd]
  port :sync2ocvt_pvld => [:u_NV_NVDLA_CDP_DP_cvtout, :sync2ocvt_pvld]
  port [:u_NV_NVDLA_CDP_DP_cvtout, :cvtout_pd] => :cdp_dp2wdma_pd
  port [:u_NV_NVDLA_CDP_DP_cvtout, :cvtout_pvld] => :cdp_dp2wdma_valid
  port [:u_NV_NVDLA_CDP_DP_cvtout, :mul2ocvt_prdy] => :mul2ocvt_prdy
  port [:u_NV_NVDLA_CDP_DP_cvtout, :sync2ocvt_prdy] => :sync2ocvt_prdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sqsum_bypass_en: 0 } do
    sqsum_bypass_en <= (reg2dp_sqsum_bypass == lit(1, width: 1))
  end

  behavior do
    dp2reg_d0_out_saturation <= lit(0, width: 32)
    dp2reg_d1_out_saturation <= lit(0, width: 32)
    cvt2buf_prdy <= mux(sqsum_bypass_en, sum2itp_prdy, bufin_prdy)
    bufin_pd <= mux(sqsum_bypass_en, lit(0, width: 32), cvt2buf_pd.resize(32)).resize(26)
    bufin_pvld <= mux(sqsum_bypass_en, lit(0, width: 32), cvt2buf_pvld.resize(32)).resize(1)
    cvtin_out_int8_0 <= cvt2buf_pd[8..0]
    cvtin_out_int8_ext <= cat(cvtin_out_int8_0[8].replicate(12), cvtin_out_int8_0)
    lutctrl_in_pd <= mux(sqsum_bypass_en, cvtin_out_int8_ext, sum2itp_pd)
    lutctrl_in_pvld <= mux(sqsum_bypass_en, cvt2buf_pvld, sum2itp_pvld)
    sync2ocvt_pd <= u_NV_NVDLA_CDP_DP_syncfifo_sync2ocvt_pd
    dp2reg_lut_data <= u_NV_NVDLA_CDP_DP_lut_dp2reg_lut_data
    dp2reg_d0_perf_lut_hybrid <= u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_hybrid
    dp2reg_d0_perf_lut_le_hit <= u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_le_hit
    dp2reg_d0_perf_lut_lo_hit <= u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_lo_hit
    dp2reg_d0_perf_lut_oflow <= u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_oflow
    dp2reg_d0_perf_lut_uflow <= u_NV_NVDLA_CDP_DP_intp_dp2reg_d0_perf_lut_uflow
    dp2reg_d1_perf_lut_hybrid <= u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_hybrid
    dp2reg_d1_perf_lut_le_hit <= u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_le_hit
    dp2reg_d1_perf_lut_lo_hit <= u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_lo_hit
    dp2reg_d1_perf_lut_oflow <= u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_oflow
    dp2reg_d1_perf_lut_uflow <= u_NV_NVDLA_CDP_DP_intp_dp2reg_d1_perf_lut_uflow
    intp2mul_pd_0 <= u_NV_NVDLA_CDP_DP_intp_intp2mul_pd_0
  end
end
