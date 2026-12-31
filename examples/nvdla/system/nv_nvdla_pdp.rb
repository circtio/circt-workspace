# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_pdp.v:2 (fixed configuration)
class NvNvdlaPdp < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_pdp"
  end

  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :tmc2slcg_disable_clock_gating
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :csb2pdp_rdma_req_pvld
  output :csb2pdp_rdma_req_prdy
  input :csb2pdp_rdma_req_pd, width: 63
  input :csb2pdp_req_pvld
  output :csb2pdp_req_prdy
  input :csb2pdp_req_pd, width: 63
  input :mcif2pdp_rd_rsp_valid
  output :mcif2pdp_rd_rsp_ready
  input :mcif2pdp_rd_rsp_pd, width: 65
  input :mcif2pdp_wr_rsp_complete
  output :pdp2csb_resp_valid
  output :pdp2csb_resp_pd, width: 34
  output :pdp2glb_done_intr_pd, width: 2
  output :pdp2mcif_rd_cdt_lat_fifo_pop
  output :pdp2mcif_rd_req_valid
  input :pdp2mcif_rd_req_ready
  output :pdp2mcif_rd_req_pd, width: 47
  output :pdp2mcif_wr_req_valid
  input :pdp2mcif_wr_req_ready
  output :pdp2mcif_wr_req_pd, width: 66
  output :pdp_rdma2csb_resp_valid
  output :pdp_rdma2csb_resp_pd, width: 34
  input :pwrbus_ram_pd, width: 32
  input :sdp2pdp_valid
  output :sdp2pdp_ready
  input :sdp2pdp_pd, width: 8

  wire :aver_pooling_en
  wire :dp2reg_d0_perf_write_stall, width: 32
  wire :dp2reg_d1_perf_write_stall, width: 32
  wire :dp2reg_done
  wire :mon_op_en_neg
  wire :mon_op_en_pos
  wire :nan_preproc_pd, width: 22
  wire :nan_preproc_prdy
  wire :nan_preproc_pvld
  wire :nvdla_op_gated_clk_core
  wire :nvdla_op_gated_clk_wdma
  wire :pdp_dp2wdma_pd, width: 8
  wire :pdp_dp2wdma_ready
  wire :pdp_dp2wdma_valid
  wire :pdp_rdma2dp_pd, width: 22
  wire :pdp_rdma2dp_ready
  wire :pdp_rdma2dp_valid
  wire :rdma2wdma_done
  wire :reg2dp_cube_in_channel, width: 13
  wire :reg2dp_cube_in_height, width: 13
  wire :reg2dp_cube_in_width, width: 13
  wire :reg2dp_cube_out_channel, width: 13
  wire :reg2dp_cube_out_height, width: 13
  wire :reg2dp_cube_out_width, width: 13
  wire :reg2dp_cya, width: 32
  wire :reg2dp_dma_en
  wire :reg2dp_dst_base_addr_high, width: 32
  wire :reg2dp_dst_base_addr_low, width: 32
  wire :reg2dp_dst_line_stride, width: 32
  wire :reg2dp_dst_ram_type
  wire :reg2dp_dst_surface_stride, width: 32
  wire :reg2dp_flying_mode
  wire :reg2dp_interrupt_ptr
  wire :reg2dp_kernel_height, width: 4
  wire :reg2dp_kernel_stride_height, width: 4
  wire :reg2dp_kernel_stride_width, width: 4
  wire :reg2dp_kernel_width, width: 4
  wire :reg2dp_nan_to_zero
  wire :reg2dp_op_en
  wire :reg2dp_pad_bottom, width: 3
  wire :reg2dp_pad_left, width: 3
  wire :reg2dp_pad_right, width: 3
  wire :reg2dp_pad_top, width: 3
  wire :reg2dp_pad_value_1x, width: 19
  wire :reg2dp_pad_value_2x, width: 19
  wire :reg2dp_pad_value_3x, width: 19
  wire :reg2dp_pad_value_4x, width: 19
  wire :reg2dp_pad_value_5x, width: 19
  wire :reg2dp_pad_value_6x, width: 19
  wire :reg2dp_pad_value_7x, width: 19
  wire :reg2dp_partial_width_in_first, width: 10
  wire :reg2dp_partial_width_in_last, width: 10
  wire :reg2dp_partial_width_in_mid, width: 10
  wire :reg2dp_partial_width_out_first, width: 10
  wire :reg2dp_partial_width_out_last, width: 10
  wire :reg2dp_partial_width_out_mid, width: 10
  wire :reg2dp_pooling_method, width: 2
  wire :reg2dp_recip_kernel_height, width: 17
  wire :reg2dp_recip_kernel_width, width: 17
  wire :reg2dp_split_num, width: 8
  wire :reg2dp_src_base_addr_high, width: 32
  wire :reg2dp_src_base_addr_low, width: 32
  wire :reg2dp_src_line_stride, width: 32
  wire :reg2dp_src_surface_stride, width: 32
  wire :slcg_op_en, width: 3
  wire :mon_gap_between_layers, width: 32
  wire :mon_layer_end_flg
  wire :mon_op_en_dly
  wire :mon_reg2dp_cube_in_channel, width: 13
  wire :mon_reg2dp_cube_in_height, width: 13
  wire :mon_reg2dp_cube_in_width, width: 13
  wire :mon_reg2dp_cube_out_channel, width: 13
  wire :mon_reg2dp_cube_out_height, width: 13
  wire :mon_reg2dp_cube_out_width, width: 13
  wire :mon_reg2dp_flying_mode
  wire :mon_reg2dp_kernel_height, width: 4
  wire :mon_reg2dp_kernel_stride_height, width: 4
  wire :mon_reg2dp_kernel_stride_width, width: 4
  wire :mon_reg2dp_kernel_width, width: 4
  wire :mon_reg2dp_nan_to_zero
  wire :mon_reg2dp_pad_bottom, width: 3
  wire :mon_reg2dp_pad_left, width: 3
  wire :mon_reg2dp_pad_right, width: 3
  wire :mon_reg2dp_pad_top, width: 3
  wire :mon_reg2dp_partial_width_in_first, width: 10
  wire :mon_reg2dp_partial_width_in_last, width: 10
  wire :mon_reg2dp_partial_width_in_mid, width: 10
  wire :mon_reg2dp_partial_width_out_first, width: 10
  wire :mon_reg2dp_partial_width_out_last, width: 10
  wire :mon_reg2dp_partial_width_out_mid, width: 10
  wire :mon_reg2dp_pooling_method, width: 2
  wire :mon_reg2dp_split_num, width: 8
  wire :u_rdma_pdp_rdma2csb_resp_pd, width: 34
  wire :u_slcg_core_slcg_en_src
  wire :u_slcg_wdma_slcg_en_src
  wire :u_wdma_dp2reg_d0_perf_write_stall, width: 32
  wire :u_wdma_dp2reg_d1_perf_write_stall, width: 32
  wire :u_wdma_pdp2glb_done_intr_pd, width: 2
  wire :u_core_pooling_size_h_cfg, width: 3
  wire :u_core_pooling_size_v_cfg, width: 3
  wire :u_core_reg2dp_kernel_height, width: 3
  wire :u_core_reg2dp_kernel_width, width: 3
  wire :u_reg_dp2reg_inf_input_num, width: 32
  wire :u_reg_dp2reg_nan_input_num, width: 32
  wire :u_reg_dp2reg_nan_output_num, width: 32
  wire :u_reg_pdp2csb_resp_pd, width: 34
  wire :u_reg_reg2dp_cube_in_channel, width: 13
  wire :u_reg_reg2dp_cube_in_height, width: 13
  wire :u_reg_reg2dp_cube_in_width, width: 13
  wire :u_reg_reg2dp_cube_out_channel, width: 13
  wire :u_reg_reg2dp_cube_out_height, width: 13
  wire :u_reg_reg2dp_cube_out_width, width: 13
  wire :u_reg_reg2dp_cya, width: 32
  wire :u_reg_reg2dp_dst_base_addr_high, width: 32
  wire :u_reg_reg2dp_dst_base_addr_low, width: 32
  wire :u_reg_reg2dp_dst_line_stride, width: 32
  wire :u_reg_reg2dp_dst_surface_stride, width: 32
  wire :u_reg_reg2dp_kernel_height, width: 4
  wire :u_reg_reg2dp_kernel_stride_height, width: 4
  wire :u_reg_reg2dp_kernel_stride_width, width: 4
  wire :u_reg_reg2dp_kernel_width, width: 4
  wire :u_reg_reg2dp_pad_bottom, width: 3
  wire :u_reg_reg2dp_pad_left, width: 3
  wire :u_reg_reg2dp_pad_right, width: 3
  wire :u_reg_reg2dp_pad_top, width: 3
  wire :u_reg_reg2dp_pad_value_1x, width: 19
  wire :u_reg_reg2dp_pad_value_2x, width: 19
  wire :u_reg_reg2dp_pad_value_3x, width: 19
  wire :u_reg_reg2dp_pad_value_4x, width: 19
  wire :u_reg_reg2dp_pad_value_5x, width: 19
  wire :u_reg_reg2dp_pad_value_6x, width: 19
  wire :u_reg_reg2dp_pad_value_7x, width: 19
  wire :u_reg_reg2dp_partial_width_in_first, width: 10
  wire :u_reg_reg2dp_partial_width_in_last, width: 10
  wire :u_reg_reg2dp_partial_width_in_mid, width: 10
  wire :u_reg_reg2dp_partial_width_out_first, width: 10
  wire :u_reg_reg2dp_partial_width_out_last, width: 10
  wire :u_reg_reg2dp_partial_width_out_mid, width: 10
  wire :u_reg_reg2dp_pooling_method, width: 2
  wire :u_reg_reg2dp_recip_kernel_height, width: 17
  wire :u_reg_reg2dp_recip_kernel_width, width: 17
  wire :u_reg_reg2dp_split_num, width: 8
  wire :u_reg_reg2dp_src_base_addr_high, width: 32
  wire :u_reg_reg2dp_src_base_addr_low, width: 32
  wire :u_reg_reg2dp_src_line_stride, width: 32
  wire :u_reg_reg2dp_src_surface_stride, width: 32
  wire :u_reg_slcg_op_en, width: 3

  instance :u_rdma, NvNvdlaPdpRdma
  port :csb2pdp_rdma_req_pd => [:u_rdma, :csb2pdp_rdma_req_pd]
  port :csb2pdp_rdma_req_pvld => [:u_rdma, :csb2pdp_rdma_req_pvld]
  port :dla_clk_ovr_on_sync => [:u_rdma, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_rdma, :global_clk_ovr_on_sync]
  port :mcif2pdp_rd_rsp_pd => [:u_rdma, :mcif2pdp_rd_rsp_pd]
  port :mcif2pdp_rd_rsp_valid => [:u_rdma, :mcif2pdp_rd_rsp_valid]
  port :nvdla_core_clk => [:u_rdma, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_rdma, :nvdla_core_rstn]
  port :pdp2mcif_rd_req_ready => [:u_rdma, :pdp2mcif_rd_req_ready]
  port :pdp_rdma2dp_ready => [:u_rdma, :pdp_rdma2dp_ready]
  port :pwrbus_ram_pd => [:u_rdma, :pwrbus_ram_pd]
  port :tmc2slcg_disable_clock_gating => [:u_rdma, :tmc2slcg_disable_clock_gating]
  port [:u_rdma, :csb2pdp_rdma_req_prdy] => :csb2pdp_rdma_req_prdy
  port [:u_rdma, :mcif2pdp_rd_rsp_ready] => :mcif2pdp_rd_rsp_ready
  port [:u_rdma, :pdp2mcif_rd_cdt_lat_fifo_pop] => :pdp2mcif_rd_cdt_lat_fifo_pop
  port [:u_rdma, :pdp2mcif_rd_req_pd] => :pdp2mcif_rd_req_pd
  port [:u_rdma, :pdp2mcif_rd_req_valid] => :pdp2mcif_rd_req_valid
  port [:u_rdma, :pdp_rdma2csb_resp_pd] => :u_rdma_pdp_rdma2csb_resp_pd
  port [:u_rdma, :pdp_rdma2csb_resp_valid] => :pdp_rdma2csb_resp_valid
  port [:u_rdma, :pdp_rdma2dp_pd] => :pdp_rdma2dp_pd
  port [:u_rdma, :pdp_rdma2dp_valid] => :pdp_rdma2dp_valid
  port [:u_rdma, :rdma2wdma_done] => :rdma2wdma_done

  instance :u_slcg_core, NvNvdlaPdpSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_core, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_core, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_core, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_core, :nvdla_core_rstn]
  port :u_slcg_core_slcg_en_src => [:u_slcg_core, :slcg_en_src]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_core, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_core, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_core

  instance :u_slcg_wdma, NvNvdlaPdpSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_wdma, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_wdma, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_wdma, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_wdma, :nvdla_core_rstn]
  port :u_slcg_wdma_slcg_en_src => [:u_slcg_wdma, :slcg_en_src]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_wdma, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_wdma, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_wdma

  instance :u_nan, NvNvdlaPdpNan
  port :nvdla_op_gated_clk_core => [:u_nan, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_nan, :nvdla_core_rstn]
  port :dp2reg_done => [:u_nan, :dp2reg_done]
  port :nan_preproc_prdy => [:u_nan, :nan_preproc_prdy]
  port :pdp_rdma2dp_pd => [:u_nan, :pdp_rdma2dp_pd]
  port :pdp_rdma2dp_valid => [:u_nan, :pdp_rdma2dp_valid]
  port :reg2dp_flying_mode => [:u_nan, :reg2dp_flying_mode]
  port :reg2dp_nan_to_zero => [:u_nan, :reg2dp_nan_to_zero]
  port :reg2dp_op_en => [:u_nan, :reg2dp_op_en]
  port [:u_nan, :nan_preproc_pd] => :nan_preproc_pd
  port [:u_nan, :nan_preproc_pvld] => :nan_preproc_pvld
  port [:u_nan, :pdp_rdma2dp_ready] => :pdp_rdma2dp_ready

  instance :u_wdma, NvNvdlaPdpWdma
  port :nvdla_op_gated_clk_wdma => [:u_wdma, :nvdla_core_clk]
  port :nvdla_core_clk => [:u_wdma, :nvdla_core_clk_orig]
  port :nvdla_core_rstn => [:u_wdma, :nvdla_core_rstn]
  port :mcif2pdp_wr_rsp_complete => [:u_wdma, :mcif2pdp_wr_rsp_complete]
  port :pdp2mcif_wr_req_ready => [:u_wdma, :pdp2mcif_wr_req_ready]
  port :pdp_dp2wdma_pd => [:u_wdma, :pdp_dp2wdma_pd]
  port :pdp_dp2wdma_valid => [:u_wdma, :pdp_dp2wdma_valid]
  port :pwrbus_ram_pd => [:u_wdma, :pwrbus_ram_pd]
  port :rdma2wdma_done => [:u_wdma, :rdma2wdma_done]
  port :reg2dp_cube_out_channel => [:u_wdma, :reg2dp_cube_out_channel]
  port :reg2dp_cube_out_height => [:u_wdma, :reg2dp_cube_out_height]
  port :reg2dp_cube_out_width => [:u_wdma, :reg2dp_cube_out_width]
  port :reg2dp_dma_en => [:u_wdma, :reg2dp_dma_en]
  port :reg2dp_dst_base_addr_high => [:u_wdma, :reg2dp_dst_base_addr_high]
  port :reg2dp_dst_base_addr_low => [:u_wdma, :reg2dp_dst_base_addr_low]
  port :reg2dp_dst_line_stride => [:u_wdma, :reg2dp_dst_line_stride]
  port :reg2dp_dst_ram_type => [:u_wdma, :reg2dp_dst_ram_type]
  port :reg2dp_dst_surface_stride => [:u_wdma, :reg2dp_dst_surface_stride]
  port :reg2dp_flying_mode => [:u_wdma, :reg2dp_flying_mode]
  port :reg2dp_interrupt_ptr => [:u_wdma, :reg2dp_interrupt_ptr]
  port :reg2dp_op_en => [:u_wdma, :reg2dp_op_en]
  port :reg2dp_partial_width_out_first => [:u_wdma, :reg2dp_partial_width_out_first]
  port :reg2dp_partial_width_out_last => [:u_wdma, :reg2dp_partial_width_out_last]
  port :reg2dp_partial_width_out_mid => [:u_wdma, :reg2dp_partial_width_out_mid]
  port :reg2dp_split_num => [:u_wdma, :reg2dp_split_num]
  port [:u_wdma, :dp2reg_d0_perf_write_stall] => :u_wdma_dp2reg_d0_perf_write_stall
  port [:u_wdma, :dp2reg_d1_perf_write_stall] => :u_wdma_dp2reg_d1_perf_write_stall
  port [:u_wdma, :dp2reg_done] => :dp2reg_done
  port [:u_wdma, :pdp2glb_done_intr_pd] => :u_wdma_pdp2glb_done_intr_pd
  port [:u_wdma, :pdp2mcif_wr_req_pd] => :pdp2mcif_wr_req_pd
  port [:u_wdma, :pdp2mcif_wr_req_valid] => :pdp2mcif_wr_req_valid
  port [:u_wdma, :pdp_dp2wdma_ready] => :pdp_dp2wdma_ready

  instance :u_core, NvNvdlaPdpCore
  port :nvdla_op_gated_clk_core => [:u_core, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_core, :nvdla_core_rstn]
  port :reg2dp_flying_mode => [:u_core, :datin_src_cfg]
  port :dp2reg_done => [:u_core, :dp2reg_done]
  port :reg2dp_pad_left => [:u_core, :padding_h_cfg]
  port :reg2dp_pad_top => [:u_core, :padding_v_cfg]
  port :pdp_dp2wdma_ready => [:u_core, :pdp_dp2wdma_ready]
  port :nan_preproc_pd => [:u_core, :pdp_rdma2dp_pd]
  port :nan_preproc_pvld => [:u_core, :pdp_rdma2dp_valid]
  port :reg2dp_cube_out_channel => [:u_core, :pooling_channel_cfg]
  port :reg2dp_partial_width_in_first => [:u_core, :pooling_fwidth_cfg]
  port :reg2dp_partial_width_in_last => [:u_core, :pooling_lwidth_cfg]
  port :reg2dp_partial_width_in_mid => [:u_core, :pooling_mwidth_cfg]
  port :reg2dp_partial_width_out_first => [:u_core, :pooling_out_fwidth_cfg]
  port :reg2dp_partial_width_out_last => [:u_core, :pooling_out_lwidth_cfg]
  port :reg2dp_partial_width_out_mid => [:u_core, :pooling_out_mwidth_cfg]
  port :u_core_pooling_size_h_cfg => [:u_core, :pooling_size_h_cfg]
  port :u_core_pooling_size_v_cfg => [:u_core, :pooling_size_v_cfg]
  port :reg2dp_split_num => [:u_core, :pooling_splitw_num_cfg]
  port :reg2dp_kernel_stride_width => [:u_core, :pooling_stride_h_cfg]
  port :reg2dp_kernel_stride_height => [:u_core, :pooling_stride_v_cfg]
  port :reg2dp_pooling_method => [:u_core, :pooling_type_cfg]
  port :pwrbus_ram_pd => [:u_core, :pwrbus_ram_pd]
  port :reg2dp_cube_in_channel => [:u_core, :reg2dp_cube_in_channel]
  port :reg2dp_cube_in_height => [:u_core, :reg2dp_cube_in_height]
  port :reg2dp_cube_in_width => [:u_core, :reg2dp_cube_in_width]
  port :reg2dp_cube_out_width => [:u_core, :reg2dp_cube_out_width]
  port :reg2dp_flying_mode => [:u_core, :reg2dp_flying_mode]
  port :u_core_reg2dp_kernel_height => [:u_core, :reg2dp_kernel_height]
  port :reg2dp_kernel_stride_width => [:u_core, :reg2dp_kernel_stride_width]
  port :u_core_reg2dp_kernel_width => [:u_core, :reg2dp_kernel_width]
  port :reg2dp_op_en => [:u_core, :reg2dp_op_en]
  port :reg2dp_pad_bottom => [:u_core, :reg2dp_pad_bottom_cfg]
  port :reg2dp_pad_left => [:u_core, :reg2dp_pad_left]
  port :reg2dp_pad_right => [:u_core, :reg2dp_pad_right]
  port :reg2dp_pad_right => [:u_core, :reg2dp_pad_right_cfg]
  port :reg2dp_pad_top => [:u_core, :reg2dp_pad_top]
  port :reg2dp_pad_value_1x => [:u_core, :reg2dp_pad_value_1x_cfg]
  port :reg2dp_pad_value_2x => [:u_core, :reg2dp_pad_value_2x_cfg]
  port :reg2dp_pad_value_3x => [:u_core, :reg2dp_pad_value_3x_cfg]
  port :reg2dp_pad_value_4x => [:u_core, :reg2dp_pad_value_4x_cfg]
  port :reg2dp_pad_value_5x => [:u_core, :reg2dp_pad_value_5x_cfg]
  port :reg2dp_pad_value_6x => [:u_core, :reg2dp_pad_value_6x_cfg]
  port :reg2dp_pad_value_7x => [:u_core, :reg2dp_pad_value_7x_cfg]
  port :reg2dp_partial_width_out_first => [:u_core, :reg2dp_partial_width_out_first]
  port :reg2dp_partial_width_out_last => [:u_core, :reg2dp_partial_width_out_last]
  port :reg2dp_partial_width_out_mid => [:u_core, :reg2dp_partial_width_out_mid]
  port :reg2dp_recip_kernel_height => [:u_core, :reg2dp_recip_height_cfg]
  port :reg2dp_recip_kernel_width => [:u_core, :reg2dp_recip_width_cfg]
  port :sdp2pdp_pd => [:u_core, :sdp2pdp_pd]
  port :sdp2pdp_valid => [:u_core, :sdp2pdp_valid]
  port [:u_core, :pdp_dp2wdma_pd] => :pdp_dp2wdma_pd
  port [:u_core, :pdp_dp2wdma_valid] => :pdp_dp2wdma_valid
  port [:u_core, :pdp_rdma2dp_ready] => :nan_preproc_prdy
  port [:u_core, :sdp2pdp_ready] => :sdp2pdp_ready

  instance :u_reg, NvNvdlaPdpReg
  port :nvdla_core_clk => [:u_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_reg, :nvdla_core_rstn]
  port :csb2pdp_req_pd => [:u_reg, :csb2pdp_req_pd]
  port :csb2pdp_req_pvld => [:u_reg, :csb2pdp_req_pvld]
  port :dp2reg_d0_perf_write_stall => [:u_reg, :dp2reg_d0_perf_write_stall]
  port :dp2reg_d1_perf_write_stall => [:u_reg, :dp2reg_d1_perf_write_stall]
  port :dp2reg_done => [:u_reg, :dp2reg_done]
  port :u_reg_dp2reg_inf_input_num => [:u_reg, :dp2reg_inf_input_num]
  port :u_reg_dp2reg_nan_input_num => [:u_reg, :dp2reg_nan_input_num]
  port :u_reg_dp2reg_nan_output_num => [:u_reg, :dp2reg_nan_output_num]
  port [:u_reg, :csb2pdp_req_prdy] => :csb2pdp_req_prdy
  port [:u_reg, :pdp2csb_resp_pd] => :u_reg_pdp2csb_resp_pd
  port [:u_reg, :pdp2csb_resp_valid] => :pdp2csb_resp_valid
  port [:u_reg, :reg2dp_cube_in_channel] => :u_reg_reg2dp_cube_in_channel
  port [:u_reg, :reg2dp_cube_in_height] => :u_reg_reg2dp_cube_in_height
  port [:u_reg, :reg2dp_cube_in_width] => :u_reg_reg2dp_cube_in_width
  port [:u_reg, :reg2dp_cube_out_channel] => :u_reg_reg2dp_cube_out_channel
  port [:u_reg, :reg2dp_cube_out_height] => :u_reg_reg2dp_cube_out_height
  port [:u_reg, :reg2dp_cube_out_width] => :u_reg_reg2dp_cube_out_width
  port [:u_reg, :reg2dp_cya] => :u_reg_reg2dp_cya
  port [:u_reg, :reg2dp_dma_en] => :reg2dp_dma_en
  port [:u_reg, :reg2dp_dst_base_addr_high] => :u_reg_reg2dp_dst_base_addr_high
  port [:u_reg, :reg2dp_dst_base_addr_low] => :u_reg_reg2dp_dst_base_addr_low
  port [:u_reg, :reg2dp_dst_line_stride] => :u_reg_reg2dp_dst_line_stride
  port [:u_reg, :reg2dp_dst_ram_type] => :reg2dp_dst_ram_type
  port [:u_reg, :reg2dp_dst_surface_stride] => :u_reg_reg2dp_dst_surface_stride
  port [:u_reg, :reg2dp_flying_mode] => :reg2dp_flying_mode
  port [:u_reg, :reg2dp_interrupt_ptr] => :reg2dp_interrupt_ptr
  port [:u_reg, :reg2dp_kernel_height] => :u_reg_reg2dp_kernel_height
  port [:u_reg, :reg2dp_kernel_stride_height] => :u_reg_reg2dp_kernel_stride_height
  port [:u_reg, :reg2dp_kernel_stride_width] => :u_reg_reg2dp_kernel_stride_width
  port [:u_reg, :reg2dp_kernel_width] => :u_reg_reg2dp_kernel_width
  port [:u_reg, :reg2dp_nan_to_zero] => :reg2dp_nan_to_zero
  port [:u_reg, :reg2dp_op_en] => :reg2dp_op_en
  port [:u_reg, :reg2dp_pad_bottom] => :u_reg_reg2dp_pad_bottom
  port [:u_reg, :reg2dp_pad_left] => :u_reg_reg2dp_pad_left
  port [:u_reg, :reg2dp_pad_right] => :u_reg_reg2dp_pad_right
  port [:u_reg, :reg2dp_pad_top] => :u_reg_reg2dp_pad_top
  port [:u_reg, :reg2dp_pad_value_1x] => :u_reg_reg2dp_pad_value_1x
  port [:u_reg, :reg2dp_pad_value_2x] => :u_reg_reg2dp_pad_value_2x
  port [:u_reg, :reg2dp_pad_value_3x] => :u_reg_reg2dp_pad_value_3x
  port [:u_reg, :reg2dp_pad_value_4x] => :u_reg_reg2dp_pad_value_4x
  port [:u_reg, :reg2dp_pad_value_5x] => :u_reg_reg2dp_pad_value_5x
  port [:u_reg, :reg2dp_pad_value_6x] => :u_reg_reg2dp_pad_value_6x
  port [:u_reg, :reg2dp_pad_value_7x] => :u_reg_reg2dp_pad_value_7x
  port [:u_reg, :reg2dp_partial_width_in_first] => :u_reg_reg2dp_partial_width_in_first
  port [:u_reg, :reg2dp_partial_width_in_last] => :u_reg_reg2dp_partial_width_in_last
  port [:u_reg, :reg2dp_partial_width_in_mid] => :u_reg_reg2dp_partial_width_in_mid
  port [:u_reg, :reg2dp_partial_width_out_first] => :u_reg_reg2dp_partial_width_out_first
  port [:u_reg, :reg2dp_partial_width_out_last] => :u_reg_reg2dp_partial_width_out_last
  port [:u_reg, :reg2dp_partial_width_out_mid] => :u_reg_reg2dp_partial_width_out_mid
  port [:u_reg, :reg2dp_pooling_method] => :u_reg_reg2dp_pooling_method
  port [:u_reg, :reg2dp_recip_kernel_height] => :u_reg_reg2dp_recip_kernel_height
  port [:u_reg, :reg2dp_recip_kernel_width] => :u_reg_reg2dp_recip_kernel_width
  port [:u_reg, :reg2dp_split_num] => :u_reg_reg2dp_split_num
  port [:u_reg, :reg2dp_src_base_addr_high] => :u_reg_reg2dp_src_base_addr_high
  port [:u_reg, :reg2dp_src_base_addr_low] => :u_reg_reg2dp_src_base_addr_low
  port [:u_reg, :reg2dp_src_line_stride] => :u_reg_reg2dp_src_line_stride
  port [:u_reg, :reg2dp_src_surface_stride] => :u_reg_reg2dp_src_surface_stride
  port [:u_reg, :slcg_op_en] => :u_reg_slcg_op_en

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_op_en_dly: 0 } do
    mon_op_en_dly <= reg2dp_op_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_layer_end_flg: 0 } do
    mon_layer_end_flg <= mux(mon_op_en_neg, lit(1, width: 1), mux(mon_op_en_pos, lit(0, width: 1), mon_layer_end_flg))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_gap_between_layers: 0 } do
    mon_gap_between_layers <= mux(mon_layer_end_flg, (mon_gap_between_layers + lit(1, width: 32)).resize(32), lit(0, width: 32))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_cube_in_channel: 0 } do
    mon_reg2dp_cube_in_channel <= case_expr(mon_op_en_pos, {
      1 => reg2dp_cube_in_channel,
      0 => mon_reg2dp_cube_in_channel
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_cube_in_height: 0 } do
    mon_reg2dp_cube_in_height <= case_expr(mon_op_en_pos, {
      1 => reg2dp_cube_in_height,
      0 => mon_reg2dp_cube_in_height
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_cube_in_width: 0 } do
    mon_reg2dp_cube_in_width <= case_expr(mon_op_en_pos, {
      1 => reg2dp_cube_in_width,
      0 => mon_reg2dp_cube_in_width
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_cube_out_channel: 0 } do
    mon_reg2dp_cube_out_channel <= case_expr(mon_op_en_pos, {
      1 => reg2dp_cube_out_channel,
      0 => mon_reg2dp_cube_out_channel
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_cube_out_height: 0 } do
    mon_reg2dp_cube_out_height <= case_expr(mon_op_en_pos, {
      1 => reg2dp_cube_out_height,
      0 => mon_reg2dp_cube_out_height
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_cube_out_width: 0 } do
    mon_reg2dp_cube_out_width <= case_expr(mon_op_en_pos, {
      1 => reg2dp_cube_out_width,
      0 => mon_reg2dp_cube_out_width
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_partial_width_in_first: 0 } do
    mon_reg2dp_partial_width_in_first <= case_expr(mon_op_en_pos, {
      1 => reg2dp_partial_width_in_first,
      0 => mon_reg2dp_partial_width_in_first
    }, default: lit(0, width: 10), width: 10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_partial_width_in_last: 0 } do
    mon_reg2dp_partial_width_in_last <= case_expr(mon_op_en_pos, {
      1 => reg2dp_partial_width_in_last,
      0 => mon_reg2dp_partial_width_in_last
    }, default: lit(0, width: 10), width: 10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_partial_width_in_mid: 0 } do
    mon_reg2dp_partial_width_in_mid <= case_expr(mon_op_en_pos, {
      1 => reg2dp_partial_width_in_mid,
      0 => mon_reg2dp_partial_width_in_mid
    }, default: lit(0, width: 10), width: 10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_partial_width_out_first: 0 } do
    mon_reg2dp_partial_width_out_first <= case_expr(mon_op_en_pos, {
      1 => reg2dp_partial_width_out_first,
      0 => mon_reg2dp_partial_width_out_first
    }, default: lit(0, width: 10), width: 10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_partial_width_out_last: 0 } do
    mon_reg2dp_partial_width_out_last <= case_expr(mon_op_en_pos, {
      1 => reg2dp_partial_width_out_last,
      0 => mon_reg2dp_partial_width_out_last
    }, default: lit(0, width: 10), width: 10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_partial_width_out_mid: 0 } do
    mon_reg2dp_partial_width_out_mid <= case_expr(mon_op_en_pos, {
      1 => reg2dp_partial_width_out_mid,
      0 => mon_reg2dp_partial_width_out_mid
    }, default: lit(0, width: 10), width: 10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_flying_mode: 0 } do
    mon_reg2dp_flying_mode <= case_expr(mon_op_en_pos, {
      1 => reg2dp_flying_mode,
      0 => mon_reg2dp_flying_mode
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_kernel_height: 0 } do
    mon_reg2dp_kernel_height <= case_expr(mon_op_en_pos, {
      1 => reg2dp_kernel_height,
      0 => mon_reg2dp_kernel_height
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_kernel_width: 0 } do
    mon_reg2dp_kernel_width <= case_expr(mon_op_en_pos, {
      1 => reg2dp_kernel_width,
      0 => mon_reg2dp_kernel_width
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_kernel_stride_height: 0 } do
    mon_reg2dp_kernel_stride_height <= case_expr(mon_op_en_pos, {
      1 => reg2dp_kernel_stride_height,
      0 => mon_reg2dp_kernel_stride_height
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_kernel_stride_width: 0 } do
    mon_reg2dp_kernel_stride_width <= case_expr(mon_op_en_pos, {
      1 => reg2dp_kernel_stride_width,
      0 => mon_reg2dp_kernel_stride_width
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_nan_to_zero: 0 } do
    mon_reg2dp_nan_to_zero <= case_expr(mon_op_en_pos, {
      1 => reg2dp_nan_to_zero,
      0 => mon_reg2dp_nan_to_zero
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_pad_bottom: 0 } do
    mon_reg2dp_pad_bottom <= case_expr(mon_op_en_pos, {
      1 => reg2dp_pad_bottom,
      0 => mon_reg2dp_pad_bottom
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_pad_left: 0 } do
    mon_reg2dp_pad_left <= case_expr(mon_op_en_pos, {
      1 => reg2dp_pad_left,
      0 => mon_reg2dp_pad_left
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_pad_right: 0 } do
    mon_reg2dp_pad_right <= case_expr(mon_op_en_pos, {
      1 => reg2dp_pad_right,
      0 => mon_reg2dp_pad_right
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_pad_top: 0 } do
    mon_reg2dp_pad_top <= case_expr(mon_op_en_pos, {
      1 => reg2dp_pad_top,
      0 => mon_reg2dp_pad_top
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_pooling_method: 0 } do
    mon_reg2dp_pooling_method <= case_expr(mon_op_en_pos, {
      1 => reg2dp_pooling_method,
      0 => mon_reg2dp_pooling_method
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_split_num: 0 } do
    mon_reg2dp_split_num <= case_expr(mon_op_en_pos, {
      1 => reg2dp_split_num,
      0 => mon_reg2dp_split_num
    }, default: lit(0, width: 8), width: 8)
  end

  behavior do
    aver_pooling_en <= (reg2dp_pooling_method == lit(0, width: 2))
    mon_op_en_pos <= (reg2dp_op_en & (~mon_op_en_dly))
    mon_op_en_neg <= ((~reg2dp_op_en) & mon_op_en_dly)
    pdp_rdma2csb_resp_pd <= u_rdma_pdp_rdma2csb_resp_pd
    u_slcg_core_slcg_en_src <= slcg_op_en[0]
    u_slcg_wdma_slcg_en_src <= slcg_op_en[1]
    dp2reg_d0_perf_write_stall <= u_wdma_dp2reg_d0_perf_write_stall
    dp2reg_d1_perf_write_stall <= u_wdma_dp2reg_d1_perf_write_stall
    pdp2glb_done_intr_pd <= u_wdma_pdp2glb_done_intr_pd
    u_core_pooling_size_h_cfg <= reg2dp_kernel_width[2..0]
    u_core_pooling_size_v_cfg <= reg2dp_kernel_height[2..0]
    u_core_reg2dp_kernel_height <= reg2dp_kernel_height[2..0]
    u_core_reg2dp_kernel_width <= reg2dp_kernel_width[2..0]
    u_reg_dp2reg_inf_input_num <= lit(0, width: 32)
    u_reg_dp2reg_nan_input_num <= lit(0, width: 32)
    u_reg_dp2reg_nan_output_num <= lit(0, width: 32)
    pdp2csb_resp_pd <= u_reg_pdp2csb_resp_pd
    reg2dp_cube_in_channel <= u_reg_reg2dp_cube_in_channel
    reg2dp_cube_in_height <= u_reg_reg2dp_cube_in_height
    reg2dp_cube_in_width <= u_reg_reg2dp_cube_in_width
    reg2dp_cube_out_channel <= u_reg_reg2dp_cube_out_channel
    reg2dp_cube_out_height <= u_reg_reg2dp_cube_out_height
    reg2dp_cube_out_width <= u_reg_reg2dp_cube_out_width
    reg2dp_cya <= u_reg_reg2dp_cya
    reg2dp_dst_base_addr_high <= u_reg_reg2dp_dst_base_addr_high
    reg2dp_dst_base_addr_low <= u_reg_reg2dp_dst_base_addr_low
    reg2dp_dst_line_stride <= u_reg_reg2dp_dst_line_stride
    reg2dp_dst_surface_stride <= u_reg_reg2dp_dst_surface_stride
    reg2dp_kernel_height <= u_reg_reg2dp_kernel_height
    reg2dp_kernel_stride_height <= u_reg_reg2dp_kernel_stride_height
    reg2dp_kernel_stride_width <= u_reg_reg2dp_kernel_stride_width
    reg2dp_kernel_width <= u_reg_reg2dp_kernel_width
    reg2dp_pad_bottom <= u_reg_reg2dp_pad_bottom
    reg2dp_pad_left <= u_reg_reg2dp_pad_left
    reg2dp_pad_right <= u_reg_reg2dp_pad_right
    reg2dp_pad_top <= u_reg_reg2dp_pad_top
    reg2dp_pad_value_1x <= u_reg_reg2dp_pad_value_1x
    reg2dp_pad_value_2x <= u_reg_reg2dp_pad_value_2x
    reg2dp_pad_value_3x <= u_reg_reg2dp_pad_value_3x
    reg2dp_pad_value_4x <= u_reg_reg2dp_pad_value_4x
    reg2dp_pad_value_5x <= u_reg_reg2dp_pad_value_5x
    reg2dp_pad_value_6x <= u_reg_reg2dp_pad_value_6x
    reg2dp_pad_value_7x <= u_reg_reg2dp_pad_value_7x
    reg2dp_partial_width_in_first <= u_reg_reg2dp_partial_width_in_first
    reg2dp_partial_width_in_last <= u_reg_reg2dp_partial_width_in_last
    reg2dp_partial_width_in_mid <= u_reg_reg2dp_partial_width_in_mid
    reg2dp_partial_width_out_first <= u_reg_reg2dp_partial_width_out_first
    reg2dp_partial_width_out_last <= u_reg_reg2dp_partial_width_out_last
    reg2dp_partial_width_out_mid <= u_reg_reg2dp_partial_width_out_mid
    reg2dp_pooling_method <= u_reg_reg2dp_pooling_method
    reg2dp_recip_kernel_height <= u_reg_reg2dp_recip_kernel_height
    reg2dp_recip_kernel_width <= u_reg_reg2dp_recip_kernel_width
    reg2dp_split_num <= u_reg_reg2dp_split_num
    reg2dp_src_base_addr_high <= u_reg_reg2dp_src_base_addr_high
    reg2dp_src_base_addr_low <= u_reg_reg2dp_src_base_addr_low
    reg2dp_src_line_stride <= u_reg_reg2dp_src_line_stride
    reg2dp_src_surface_stride <= u_reg_reg2dp_src_surface_stride
    slcg_op_en <= u_reg_slcg_op_en
  end
end
