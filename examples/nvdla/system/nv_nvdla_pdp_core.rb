# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_core.v:2 (fixed configuration)
class NvNvdlaPdpCore < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_core"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :datin_src_cfg
  input :dp2reg_done
  input :padding_h_cfg, width: 3
  input :padding_v_cfg, width: 3
  input :pdp_dp2wdma_ready
  input :pdp_rdma2dp_pd, width: 22
  input :pdp_rdma2dp_valid
  input :pooling_channel_cfg, width: 13
  input :pooling_fwidth_cfg, width: 10
  input :pooling_lwidth_cfg, width: 10
  input :pooling_mwidth_cfg, width: 10
  input :pooling_out_fwidth_cfg, width: 10
  input :pooling_out_lwidth_cfg, width: 10
  input :pooling_out_mwidth_cfg, width: 10
  input :pooling_size_h_cfg, width: 3
  input :pooling_size_v_cfg, width: 3
  input :pooling_splitw_num_cfg, width: 8
  input :pooling_stride_h_cfg, width: 4
  input :pooling_stride_v_cfg, width: 4
  input :pooling_type_cfg, width: 2
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_cube_in_channel, width: 13
  input :reg2dp_cube_in_height, width: 13
  input :reg2dp_cube_in_width, width: 13
  input :reg2dp_cube_out_width, width: 13
  input :reg2dp_flying_mode
  input :reg2dp_kernel_height, width: 3
  input :reg2dp_kernel_stride_width, width: 4
  input :reg2dp_kernel_width, width: 3
  input :reg2dp_op_en
  input :reg2dp_pad_bottom_cfg, width: 3
  input :reg2dp_pad_left, width: 3
  input :reg2dp_pad_right, width: 3
  input :reg2dp_pad_right_cfg, width: 3
  input :reg2dp_pad_top, width: 3
  input :reg2dp_pad_value_1x_cfg, width: 19
  input :reg2dp_pad_value_2x_cfg, width: 19
  input :reg2dp_pad_value_3x_cfg, width: 19
  input :reg2dp_pad_value_4x_cfg, width: 19
  input :reg2dp_pad_value_5x_cfg, width: 19
  input :reg2dp_pad_value_6x_cfg, width: 19
  input :reg2dp_pad_value_7x_cfg, width: 19
  input :reg2dp_partial_width_out_first, width: 10
  input :reg2dp_partial_width_out_last, width: 10
  input :reg2dp_partial_width_out_mid, width: 10
  input :reg2dp_recip_height_cfg, width: 17
  input :reg2dp_recip_width_cfg, width: 17
  input :sdp2pdp_pd, width: 8
  input :sdp2pdp_valid
  output :pdp_dp2wdma_pd, width: 8
  output :pdp_dp2wdma_valid
  output :pdp_rdma2dp_ready
  output :sdp2pdp_ready

  wire :pdp_op_start
  wire :pooling1d_pd, width: 14
  wire :pooling1d_prdy
  wire :pooling1d_pvld
  wire :pre2cal1d_pd, width: 22
  wire :pre2cal1d_prdy
  wire :pre2cal1d_pvld
  wire :pooling_type_cfg_d, width: 2

  instance :u_preproc, NvNvdlaPdpCorePreproc
  port :nvdla_core_clk => [:u_preproc, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_preproc, :nvdla_core_rstn]
  port :pre2cal1d_prdy => [:u_preproc, :pre2cal1d_prdy]
  port :pwrbus_ram_pd => [:u_preproc, :pwrbus_ram_pd]
  port :reg2dp_cube_in_channel => [:u_preproc, :reg2dp_cube_in_channel]
  port :reg2dp_cube_in_height => [:u_preproc, :reg2dp_cube_in_height]
  port :reg2dp_cube_in_width => [:u_preproc, :reg2dp_cube_in_width]
  port :reg2dp_flying_mode => [:u_preproc, :reg2dp_flying_mode]
  port :reg2dp_op_en => [:u_preproc, :reg2dp_op_en]
  port :sdp2pdp_pd => [:u_preproc, :sdp2pdp_pd]
  port :sdp2pdp_valid => [:u_preproc, :sdp2pdp_valid]
  port [:u_preproc, :pre2cal1d_pd] => :pre2cal1d_pd
  port [:u_preproc, :pre2cal1d_pvld] => :pre2cal1d_pvld
  port [:u_preproc, :sdp2pdp_ready] => :sdp2pdp_ready

  instance :u_cal1d, NvNvdlaPdpCoreCal1d
  port :nvdla_core_clk => [:u_cal1d, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cal1d, :nvdla_core_rstn]
  port :datin_src_cfg => [:u_cal1d, :datin_src_cfg]
  port :dp2reg_done => [:u_cal1d, :dp2reg_done]
  port :padding_h_cfg => [:u_cal1d, :padding_h_cfg]
  port :pdp_rdma2dp_pd => [:u_cal1d, :pdp_rdma2dp_pd]
  port :pdp_rdma2dp_valid => [:u_cal1d, :pdp_rdma2dp_valid]
  port :pooling1d_prdy => [:u_cal1d, :pooling1d_prdy]
  port :pooling_channel_cfg => [:u_cal1d, :pooling_channel_cfg]
  port :pooling_fwidth_cfg => [:u_cal1d, :pooling_fwidth_cfg]
  port :pooling_lwidth_cfg => [:u_cal1d, :pooling_lwidth_cfg]
  port :pooling_mwidth_cfg => [:u_cal1d, :pooling_mwidth_cfg]
  port :pooling_out_fwidth_cfg => [:u_cal1d, :pooling_out_fwidth_cfg]
  port :pooling_out_lwidth_cfg => [:u_cal1d, :pooling_out_lwidth_cfg]
  port :pooling_out_mwidth_cfg => [:u_cal1d, :pooling_out_mwidth_cfg]
  port :pooling_size_h_cfg => [:u_cal1d, :pooling_size_h_cfg]
  port :pooling_splitw_num_cfg => [:u_cal1d, :pooling_splitw_num_cfg]
  port :pooling_stride_h_cfg => [:u_cal1d, :pooling_stride_h_cfg]
  port :pooling_type_cfg_d => [:u_cal1d, :pooling_type_cfg]
  port :pwrbus_ram_pd => [:u_cal1d, :pwrbus_ram_pd]
  port :reg2dp_cube_in_height => [:u_cal1d, :reg2dp_cube_in_height]
  port :reg2dp_cube_in_width => [:u_cal1d, :reg2dp_cube_in_width]
  port :reg2dp_cube_out_width => [:u_cal1d, :reg2dp_cube_out_width]
  port :reg2dp_kernel_stride_width => [:u_cal1d, :reg2dp_kernel_stride_width]
  port :reg2dp_kernel_width => [:u_cal1d, :reg2dp_kernel_width]
  port :reg2dp_op_en => [:u_cal1d, :reg2dp_op_en]
  port :reg2dp_pad_left => [:u_cal1d, :reg2dp_pad_left]
  port :reg2dp_pad_right => [:u_cal1d, :reg2dp_pad_right]
  port :reg2dp_pad_right_cfg => [:u_cal1d, :reg2dp_pad_right_cfg]
  port :reg2dp_pad_value_1x_cfg => [:u_cal1d, :reg2dp_pad_value_1x_cfg]
  port :reg2dp_pad_value_2x_cfg => [:u_cal1d, :reg2dp_pad_value_2x_cfg]
  port :reg2dp_pad_value_3x_cfg => [:u_cal1d, :reg2dp_pad_value_3x_cfg]
  port :reg2dp_pad_value_4x_cfg => [:u_cal1d, :reg2dp_pad_value_4x_cfg]
  port :reg2dp_pad_value_5x_cfg => [:u_cal1d, :reg2dp_pad_value_5x_cfg]
  port :reg2dp_pad_value_6x_cfg => [:u_cal1d, :reg2dp_pad_value_6x_cfg]
  port :reg2dp_pad_value_7x_cfg => [:u_cal1d, :reg2dp_pad_value_7x_cfg]
  port :pre2cal1d_pd => [:u_cal1d, :sdp2pdp_pd]
  port :pre2cal1d_pvld => [:u_cal1d, :sdp2pdp_valid]
  port [:u_cal1d, :pdp_op_start] => :pdp_op_start
  port [:u_cal1d, :pdp_rdma2dp_ready] => :pdp_rdma2dp_ready
  port [:u_cal1d, :pooling1d_pd] => :pooling1d_pd
  port [:u_cal1d, :pooling1d_pvld] => :pooling1d_pvld
  port [:u_cal1d, :sdp2pdp_ready] => :pre2cal1d_prdy

  instance :u_cal2d, NvNvdlaPdpCoreCal2d
  port :nvdla_core_clk => [:u_cal2d, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cal2d, :nvdla_core_rstn]
  port :padding_v_cfg => [:u_cal2d, :padding_v_cfg]
  port :pdp_dp2wdma_ready => [:u_cal2d, :pdp_dp2wdma_ready]
  port :pdp_op_start => [:u_cal2d, :pdp_op_start]
  port :pooling1d_pd => [:u_cal2d, :pooling1d_pd]
  port :pooling1d_pvld => [:u_cal2d, :pooling1d_pvld]
  port :pooling_channel_cfg => [:u_cal2d, :pooling_channel_cfg]
  port :pooling_out_fwidth_cfg => [:u_cal2d, :pooling_out_fwidth_cfg]
  port :pooling_out_lwidth_cfg => [:u_cal2d, :pooling_out_lwidth_cfg]
  port :pooling_out_mwidth_cfg => [:u_cal2d, :pooling_out_mwidth_cfg]
  port :pooling_size_v_cfg => [:u_cal2d, :pooling_size_v_cfg]
  port :pooling_splitw_num_cfg => [:u_cal2d, :pooling_splitw_num_cfg]
  port :pooling_stride_v_cfg => [:u_cal2d, :pooling_stride_v_cfg]
  port :pooling_type_cfg_d => [:u_cal2d, :pooling_type_cfg]
  port :pwrbus_ram_pd => [:u_cal2d, :pwrbus_ram_pd]
  port :reg2dp_cube_in_height => [:u_cal2d, :reg2dp_cube_in_height]
  port :reg2dp_cube_out_width => [:u_cal2d, :reg2dp_cube_out_width]
  port :reg2dp_kernel_height => [:u_cal2d, :reg2dp_kernel_height]
  port :reg2dp_kernel_width => [:u_cal2d, :reg2dp_kernel_width]
  port :reg2dp_pad_bottom_cfg => [:u_cal2d, :reg2dp_pad_bottom_cfg]
  port :reg2dp_pad_top => [:u_cal2d, :reg2dp_pad_top]
  port :reg2dp_pad_value_1x_cfg => [:u_cal2d, :reg2dp_pad_value_1x_cfg]
  port :reg2dp_pad_value_2x_cfg => [:u_cal2d, :reg2dp_pad_value_2x_cfg]
  port :reg2dp_pad_value_3x_cfg => [:u_cal2d, :reg2dp_pad_value_3x_cfg]
  port :reg2dp_pad_value_4x_cfg => [:u_cal2d, :reg2dp_pad_value_4x_cfg]
  port :reg2dp_pad_value_5x_cfg => [:u_cal2d, :reg2dp_pad_value_5x_cfg]
  port :reg2dp_pad_value_6x_cfg => [:u_cal2d, :reg2dp_pad_value_6x_cfg]
  port :reg2dp_pad_value_7x_cfg => [:u_cal2d, :reg2dp_pad_value_7x_cfg]
  port :reg2dp_partial_width_out_first => [:u_cal2d, :reg2dp_partial_width_out_first]
  port :reg2dp_partial_width_out_last => [:u_cal2d, :reg2dp_partial_width_out_last]
  port :reg2dp_partial_width_out_mid => [:u_cal2d, :reg2dp_partial_width_out_mid]
  port :reg2dp_recip_height_cfg => [:u_cal2d, :reg2dp_recip_height_cfg]
  port :reg2dp_recip_width_cfg => [:u_cal2d, :reg2dp_recip_width_cfg]
  port [:u_cal2d, :pdp_dp2wdma_pd] => :pdp_dp2wdma_pd
  port [:u_cal2d, :pdp_dp2wdma_valid] => :pdp_dp2wdma_valid
  port [:u_cal2d, :pooling1d_prdy] => :pooling1d_prdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_type_cfg_d: 0 } do
    pooling_type_cfg_d <= pooling_type_cfg
  end
end
