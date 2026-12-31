# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_cdp.v:2 (fixed configuration)
class NvNvdlaCdp < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_cdp"
  end

  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :tmc2slcg_disable_clock_gating
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :cdp2csb_resp_valid
  output :cdp2csb_resp_pd, width: 34
  output :cdp2glb_done_intr_pd, width: 2
  output :cdp2mcif_rd_cdt_lat_fifo_pop
  output :cdp2mcif_rd_req_valid
  input :cdp2mcif_rd_req_ready
  output :cdp2mcif_rd_req_pd, width: 47
  output :cdp2mcif_wr_req_valid
  input :cdp2mcif_wr_req_ready
  output :cdp2mcif_wr_req_pd, width: 66
  output :cdp_rdma2csb_resp_valid
  output :cdp_rdma2csb_resp_pd, width: 34
  input :csb2cdp_rdma_req_pvld
  output :csb2cdp_rdma_req_prdy
  input :csb2cdp_rdma_req_pd, width: 63
  input :csb2cdp_req_pvld
  output :csb2cdp_req_prdy
  input :csb2cdp_req_pd, width: 63
  input :mcif2cdp_rd_rsp_valid
  output :mcif2cdp_rd_rsp_ready
  input :mcif2cdp_rd_rsp_pd, width: 65
  input :mcif2cdp_wr_rsp_complete
  input :pwrbus_ram_pd, width: 32

  wire :cdp_dp2wdma_pd, width: 25
  wire :cdp_dp2wdma_ready
  wire :cdp_dp2wdma_valid
  wire :cdp_rdma2dp_pd, width: 33
  wire :cdp_rdma2dp_ready
  wire :cdp_rdma2dp_valid
  wire :dp2reg_d0_out_saturation, width: 32
  wire :dp2reg_d0_perf_lut_hybrid, width: 32
  wire :dp2reg_d0_perf_lut_le_hit, width: 32
  wire :dp2reg_d0_perf_lut_lo_hit, width: 32
  wire :dp2reg_d0_perf_lut_oflow, width: 32
  wire :dp2reg_d0_perf_lut_uflow, width: 32
  wire :dp2reg_d0_perf_write_stall, width: 32
  wire :dp2reg_d1_out_saturation, width: 32
  wire :dp2reg_d1_perf_lut_hybrid, width: 32
  wire :dp2reg_d1_perf_lut_le_hit, width: 32
  wire :dp2reg_d1_perf_lut_lo_hit, width: 32
  wire :dp2reg_d1_perf_lut_oflow, width: 32
  wire :dp2reg_d1_perf_lut_uflow, width: 32
  wire :dp2reg_d1_perf_write_stall, width: 32
  wire :dp2reg_done
  wire :dp2reg_inf_input_num, width: 32
  wire :dp2reg_lut_data, width: 16
  wire :dp2reg_nan_input_num, width: 32
  wire :mon_op_en_neg
  wire :mon_op_en_pos
  wire :nan_preproc_pd, width: 33
  wire :nan_preproc_prdy
  wire :nan_preproc_pvld
  wire :nvdla_op_gated_clk_core
  wire :nvdla_op_gated_clk_wdma
  wire :reg2dp_cya, width: 32
  wire :reg2dp_datin_offset, width: 16
  wire :reg2dp_datin_scale, width: 16
  wire :reg2dp_datin_shifter, width: 5
  wire :reg2dp_datout_offset, width: 32
  wire :reg2dp_datout_scale, width: 16
  wire :reg2dp_datout_shifter, width: 6
  wire :reg2dp_dma_en
  wire :reg2dp_dst_base_addr_high, width: 32
  wire :reg2dp_dst_base_addr_low, width: 32
  wire :reg2dp_dst_line_stride, width: 32
  wire :reg2dp_dst_ram_type
  wire :reg2dp_dst_surface_stride, width: 32
  wire :reg2dp_interrupt_ptr
  wire :reg2dp_lut_access_type
  wire :reg2dp_lut_addr, width: 10
  wire :reg2dp_lut_data, width: 16
  wire :reg2dp_lut_data_trigger
  wire :reg2dp_lut_en
  wire :reg2dp_lut_hybrid_priority
  wire :reg2dp_lut_le_end_high, width: 6
  wire :reg2dp_lut_le_end_low, width: 32
  wire :reg2dp_lut_le_function
  wire :reg2dp_lut_le_index_offset, width: 8
  wire :reg2dp_lut_le_index_select, width: 8
  wire :reg2dp_lut_le_slope_oflow_scale, width: 16
  wire :reg2dp_lut_le_slope_oflow_shift, width: 5
  wire :reg2dp_lut_le_slope_uflow_scale, width: 16
  wire :reg2dp_lut_le_slope_uflow_shift, width: 5
  wire :reg2dp_lut_le_start_high, width: 6
  wire :reg2dp_lut_le_start_low, width: 32
  wire :reg2dp_lut_lo_end_high, width: 6
  wire :reg2dp_lut_lo_end_low, width: 32
  wire :reg2dp_lut_lo_index_select, width: 8
  wire :reg2dp_lut_lo_slope_oflow_scale, width: 16
  wire :reg2dp_lut_lo_slope_oflow_shift, width: 5
  wire :reg2dp_lut_lo_slope_uflow_scale, width: 16
  wire :reg2dp_lut_lo_slope_uflow_shift, width: 5
  wire :reg2dp_lut_lo_start_high, width: 6
  wire :reg2dp_lut_lo_start_low, width: 32
  wire :reg2dp_lut_oflow_priority
  wire :reg2dp_lut_table_id
  wire :reg2dp_lut_uflow_priority
  wire :reg2dp_mul_bypass
  wire :reg2dp_nan_to_zero
  wire :reg2dp_normalz_len, width: 2
  wire :reg2dp_op_en
  wire :reg2dp_sqsum_bypass
  wire :slcg_op_en, width: 4
  wire :mon_gap_between_layers, width: 32
  wire :mon_layer_end_flg
  wire :mon_op_en_dly
  wire :mon_reg2dp_lut_le_function
  wire :mon_reg2dp_mul_bypass
  wire :mon_reg2dp_nan_to_zero
  wire :mon_reg2dp_normalz_len, width: 2
  wire :mon_reg2dp_sqsum_bypass
  wire :u_rdma_cdp_rdma2csb_resp_pd, width: 34
  wire :u_slcg_core_slcg_en_src
  wire :u_slcg_wdma_slcg_en_src
  wire :u_DP_nan_dp2reg_inf_input_num, width: 32
  wire :u_DP_nan_dp2reg_nan_input_num, width: 32
  wire :u_wdma_cdp2glb_done_intr_pd, width: 2
  wire :u_wdma_dp2reg_d0_perf_write_stall, width: 32
  wire :u_wdma_dp2reg_d1_perf_write_stall, width: 32
  wire :u_dp_dp2reg_d0_out_saturation, width: 32
  wire :u_dp_dp2reg_d0_perf_lut_hybrid, width: 32
  wire :u_dp_dp2reg_d0_perf_lut_le_hit, width: 32
  wire :u_dp_dp2reg_d0_perf_lut_lo_hit, width: 32
  wire :u_dp_dp2reg_d0_perf_lut_oflow, width: 32
  wire :u_dp_dp2reg_d0_perf_lut_uflow, width: 32
  wire :u_dp_dp2reg_d1_out_saturation, width: 32
  wire :u_dp_dp2reg_d1_perf_lut_hybrid, width: 32
  wire :u_dp_dp2reg_d1_perf_lut_le_hit, width: 32
  wire :u_dp_dp2reg_d1_perf_lut_lo_hit, width: 32
  wire :u_dp_dp2reg_d1_perf_lut_oflow, width: 32
  wire :u_dp_dp2reg_d1_perf_lut_uflow, width: 32
  wire :u_dp_dp2reg_lut_data, width: 16
  wire :u_reg_dp2reg_nan_output_num, width: 32
  wire :u_reg_cdp2csb_resp_pd, width: 34
  wire :u_reg_reg2dp_cya, width: 32
  wire :u_reg_reg2dp_datin_offset, width: 16
  wire :u_reg_reg2dp_datin_scale, width: 16
  wire :u_reg_reg2dp_datin_shifter, width: 5
  wire :u_reg_reg2dp_datout_offset, width: 32
  wire :u_reg_reg2dp_datout_scale, width: 16
  wire :u_reg_reg2dp_datout_shifter, width: 6
  wire :u_reg_reg2dp_dst_base_addr_high, width: 32
  wire :u_reg_reg2dp_dst_base_addr_low, width: 32
  wire :u_reg_reg2dp_dst_line_stride, width: 32
  wire :u_reg_reg2dp_dst_surface_stride, width: 32
  wire :u_reg_reg2dp_lut_addr, width: 10
  wire :u_reg_reg2dp_lut_data, width: 16
  wire :u_reg_reg2dp_lut_le_end_high, width: 6
  wire :u_reg_reg2dp_lut_le_end_low, width: 32
  wire :u_reg_reg2dp_lut_le_index_offset, width: 8
  wire :u_reg_reg2dp_lut_le_index_select, width: 8
  wire :u_reg_reg2dp_lut_le_slope_oflow_scale, width: 16
  wire :u_reg_reg2dp_lut_le_slope_oflow_shift, width: 5
  wire :u_reg_reg2dp_lut_le_slope_uflow_scale, width: 16
  wire :u_reg_reg2dp_lut_le_slope_uflow_shift, width: 5
  wire :u_reg_reg2dp_lut_le_start_high, width: 6
  wire :u_reg_reg2dp_lut_le_start_low, width: 32
  wire :u_reg_reg2dp_lut_lo_end_high, width: 6
  wire :u_reg_reg2dp_lut_lo_end_low, width: 32
  wire :u_reg_reg2dp_lut_lo_index_select, width: 8
  wire :u_reg_reg2dp_lut_lo_slope_oflow_scale, width: 16
  wire :u_reg_reg2dp_lut_lo_slope_oflow_shift, width: 5
  wire :u_reg_reg2dp_lut_lo_slope_uflow_scale, width: 16
  wire :u_reg_reg2dp_lut_lo_slope_uflow_shift, width: 5
  wire :u_reg_reg2dp_lut_lo_start_high, width: 6
  wire :u_reg_reg2dp_lut_lo_start_low, width: 32
  wire :u_reg_reg2dp_normalz_len, width: 2
  wire :u_reg_slcg_op_en, width: 4

  instance :u_rdma, NvNvdlaCdpRdma
  port :nvdla_core_clk => [:u_rdma, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_rdma, :nvdla_core_rstn]
  port [:u_rdma, :cdp2mcif_rd_cdt_lat_fifo_pop] => :cdp2mcif_rd_cdt_lat_fifo_pop
  port [:u_rdma, :cdp2mcif_rd_req_valid] => :cdp2mcif_rd_req_valid
  port :cdp2mcif_rd_req_ready => [:u_rdma, :cdp2mcif_rd_req_ready]
  port [:u_rdma, :cdp2mcif_rd_req_pd] => :cdp2mcif_rd_req_pd
  port [:u_rdma, :cdp_rdma2csb_resp_valid] => :cdp_rdma2csb_resp_valid
  port [:u_rdma, :cdp_rdma2csb_resp_pd] => :u_rdma_cdp_rdma2csb_resp_pd
  port [:u_rdma, :cdp_rdma2dp_valid] => :cdp_rdma2dp_valid
  port :cdp_rdma2dp_ready => [:u_rdma, :cdp_rdma2dp_ready]
  port [:u_rdma, :cdp_rdma2dp_pd] => :cdp_rdma2dp_pd
  port :csb2cdp_rdma_req_pvld => [:u_rdma, :csb2cdp_rdma_req_pvld]
  port [:u_rdma, :csb2cdp_rdma_req_prdy] => :csb2cdp_rdma_req_prdy
  port :csb2cdp_rdma_req_pd => [:u_rdma, :csb2cdp_rdma_req_pd]
  port :mcif2cdp_rd_rsp_valid => [:u_rdma, :mcif2cdp_rd_rsp_valid]
  port [:u_rdma, :mcif2cdp_rd_rsp_ready] => :mcif2cdp_rd_rsp_ready
  port :mcif2cdp_rd_rsp_pd => [:u_rdma, :mcif2cdp_rd_rsp_pd]
  port :pwrbus_ram_pd => [:u_rdma, :pwrbus_ram_pd]
  port :dla_clk_ovr_on_sync => [:u_rdma, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_rdma, :global_clk_ovr_on_sync]
  port :tmc2slcg_disable_clock_gating => [:u_rdma, :tmc2slcg_disable_clock_gating]

  instance :u_slcg_core, NvNvdlaCdpSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_core, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_core, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_core, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_core, :nvdla_core_rstn]
  port :u_slcg_core_slcg_en_src => [:u_slcg_core, :slcg_en_src]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_core, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_core, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_core

  instance :u_slcg_wdma, NvNvdlaCdpSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_wdma, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_wdma, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_wdma, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_wdma, :nvdla_core_rstn]
  port :u_slcg_wdma_slcg_en_src => [:u_slcg_wdma, :slcg_en_src]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_wdma, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_wdma, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_wdma

  instance :u_DP_nan, NvNvdlaCdpDpNan
  port :nvdla_op_gated_clk_core => [:u_DP_nan, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_DP_nan, :nvdla_core_rstn]
  port :cdp_rdma2dp_pd => [:u_DP_nan, :cdp_rdma2dp_pd]
  port :cdp_rdma2dp_valid => [:u_DP_nan, :cdp_rdma2dp_valid]
  port :dp2reg_done => [:u_DP_nan, :dp2reg_done]
  port :nan_preproc_prdy => [:u_DP_nan, :nan_preproc_prdy]
  port :reg2dp_nan_to_zero => [:u_DP_nan, :reg2dp_nan_to_zero]
  port :reg2dp_op_en => [:u_DP_nan, :reg2dp_op_en]
  port [:u_DP_nan, :cdp_rdma2dp_ready] => :cdp_rdma2dp_ready
  port [:u_DP_nan, :dp2reg_inf_input_num] => :u_DP_nan_dp2reg_inf_input_num
  port [:u_DP_nan, :dp2reg_nan_input_num] => :u_DP_nan_dp2reg_nan_input_num
  port [:u_DP_nan, :nan_preproc_pd] => :nan_preproc_pd
  port [:u_DP_nan, :nan_preproc_pvld] => :nan_preproc_pvld

  instance :u_wdma, NvNvdlaCdpWdma
  port :nvdla_op_gated_clk_wdma => [:u_wdma, :nvdla_core_clk]
  port :nvdla_core_clk => [:u_wdma, :nvdla_core_clk_orig]
  port :nvdla_core_rstn => [:u_wdma, :nvdla_core_rstn]
  port :cdp2mcif_wr_req_ready => [:u_wdma, :cdp2mcif_wr_req_ready]
  port :cdp_dp2wdma_pd => [:u_wdma, :cdp_dp2wdma_pd]
  port :cdp_dp2wdma_valid => [:u_wdma, :cdp_dp2wdma_valid]
  port :mcif2cdp_wr_rsp_complete => [:u_wdma, :mcif2cdp_wr_rsp_complete]
  port :pwrbus_ram_pd => [:u_wdma, :pwrbus_ram_pd]
  port :reg2dp_dma_en => [:u_wdma, :reg2dp_dma_en]
  port :reg2dp_dst_base_addr_high => [:u_wdma, :reg2dp_dst_base_addr_high]
  port :reg2dp_dst_base_addr_low => [:u_wdma, :reg2dp_dst_base_addr_low]
  port :reg2dp_dst_line_stride => [:u_wdma, :reg2dp_dst_line_stride]
  port :reg2dp_dst_ram_type => [:u_wdma, :reg2dp_dst_ram_type]
  port :reg2dp_dst_surface_stride => [:u_wdma, :reg2dp_dst_surface_stride]
  port :reg2dp_interrupt_ptr => [:u_wdma, :reg2dp_interrupt_ptr]
  port :reg2dp_op_en => [:u_wdma, :reg2dp_op_en]
  port [:u_wdma, :cdp2glb_done_intr_pd] => :u_wdma_cdp2glb_done_intr_pd
  port [:u_wdma, :cdp2mcif_wr_req_pd] => :cdp2mcif_wr_req_pd
  port [:u_wdma, :cdp2mcif_wr_req_valid] => :cdp2mcif_wr_req_valid
  port [:u_wdma, :cdp_dp2wdma_ready] => :cdp_dp2wdma_ready
  port [:u_wdma, :dp2reg_d0_perf_write_stall] => :u_wdma_dp2reg_d0_perf_write_stall
  port [:u_wdma, :dp2reg_d1_perf_write_stall] => :u_wdma_dp2reg_d1_perf_write_stall
  port [:u_wdma, :dp2reg_done] => :dp2reg_done

  instance :u_dp, NvNvdlaCdpDp
  port :nvdla_op_gated_clk_core => [:u_dp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dp, :nvdla_core_rstn]
  port :cdp_dp2wdma_ready => [:u_dp, :cdp_dp2wdma_ready]
  port :nan_preproc_pd => [:u_dp, :cdp_rdma2dp_pd]
  port :nan_preproc_pvld => [:u_dp, :cdp_rdma2dp_valid]
  port :dp2reg_done => [:u_dp, :dp2reg_done]
  port :nvdla_core_clk => [:u_dp, :nvdla_core_clk_orig]
  port :pwrbus_ram_pd => [:u_dp, :pwrbus_ram_pd]
  port :reg2dp_datin_offset => [:u_dp, :reg2dp_datin_offset]
  port :reg2dp_datin_scale => [:u_dp, :reg2dp_datin_scale]
  port :reg2dp_datin_shifter => [:u_dp, :reg2dp_datin_shifter]
  port :reg2dp_datout_offset => [:u_dp, :reg2dp_datout_offset]
  port :reg2dp_datout_scale => [:u_dp, :reg2dp_datout_scale]
  port :reg2dp_datout_shifter => [:u_dp, :reg2dp_datout_shifter]
  port :reg2dp_lut_access_type => [:u_dp, :reg2dp_lut_access_type]
  port :reg2dp_lut_addr => [:u_dp, :reg2dp_lut_addr]
  port :reg2dp_lut_data => [:u_dp, :reg2dp_lut_data]
  port :reg2dp_lut_data_trigger => [:u_dp, :reg2dp_lut_data_trigger]
  port :reg2dp_lut_hybrid_priority => [:u_dp, :reg2dp_lut_hybrid_priority]
  port :reg2dp_lut_le_end_high => [:u_dp, :reg2dp_lut_le_end_high]
  port :reg2dp_lut_le_end_low => [:u_dp, :reg2dp_lut_le_end_low]
  port :reg2dp_lut_le_function => [:u_dp, :reg2dp_lut_le_function]
  port :reg2dp_lut_le_index_offset => [:u_dp, :reg2dp_lut_le_index_offset]
  port :reg2dp_lut_le_index_select => [:u_dp, :reg2dp_lut_le_index_select]
  port :reg2dp_lut_le_slope_oflow_scale => [:u_dp, :reg2dp_lut_le_slope_oflow_scale]
  port :reg2dp_lut_le_slope_oflow_shift => [:u_dp, :reg2dp_lut_le_slope_oflow_shift]
  port :reg2dp_lut_le_slope_uflow_scale => [:u_dp, :reg2dp_lut_le_slope_uflow_scale]
  port :reg2dp_lut_le_slope_uflow_shift => [:u_dp, :reg2dp_lut_le_slope_uflow_shift]
  port :reg2dp_lut_le_start_high => [:u_dp, :reg2dp_lut_le_start_high]
  port :reg2dp_lut_le_start_low => [:u_dp, :reg2dp_lut_le_start_low]
  port :reg2dp_lut_lo_end_high => [:u_dp, :reg2dp_lut_lo_end_high]
  port :reg2dp_lut_lo_end_low => [:u_dp, :reg2dp_lut_lo_end_low]
  port :reg2dp_lut_lo_index_select => [:u_dp, :reg2dp_lut_lo_index_select]
  port :reg2dp_lut_lo_slope_oflow_scale => [:u_dp, :reg2dp_lut_lo_slope_oflow_scale]
  port :reg2dp_lut_lo_slope_oflow_shift => [:u_dp, :reg2dp_lut_lo_slope_oflow_shift]
  port :reg2dp_lut_lo_slope_uflow_scale => [:u_dp, :reg2dp_lut_lo_slope_uflow_scale]
  port :reg2dp_lut_lo_slope_uflow_shift => [:u_dp, :reg2dp_lut_lo_slope_uflow_shift]
  port :reg2dp_lut_lo_start_high => [:u_dp, :reg2dp_lut_lo_start_high]
  port :reg2dp_lut_lo_start_low => [:u_dp, :reg2dp_lut_lo_start_low]
  port :reg2dp_lut_oflow_priority => [:u_dp, :reg2dp_lut_oflow_priority]
  port :reg2dp_lut_table_id => [:u_dp, :reg2dp_lut_table_id]
  port :reg2dp_lut_uflow_priority => [:u_dp, :reg2dp_lut_uflow_priority]
  port :reg2dp_mul_bypass => [:u_dp, :reg2dp_mul_bypass]
  port :reg2dp_normalz_len => [:u_dp, :reg2dp_normalz_len]
  port :reg2dp_sqsum_bypass => [:u_dp, :reg2dp_sqsum_bypass]
  port [:u_dp, :cdp_dp2wdma_pd] => :cdp_dp2wdma_pd
  port [:u_dp, :cdp_dp2wdma_valid] => :cdp_dp2wdma_valid
  port [:u_dp, :cdp_rdma2dp_ready] => :nan_preproc_prdy
  port [:u_dp, :dp2reg_d0_out_saturation] => :u_dp_dp2reg_d0_out_saturation
  port [:u_dp, :dp2reg_d0_perf_lut_hybrid] => :u_dp_dp2reg_d0_perf_lut_hybrid
  port [:u_dp, :dp2reg_d0_perf_lut_le_hit] => :u_dp_dp2reg_d0_perf_lut_le_hit
  port [:u_dp, :dp2reg_d0_perf_lut_lo_hit] => :u_dp_dp2reg_d0_perf_lut_lo_hit
  port [:u_dp, :dp2reg_d0_perf_lut_oflow] => :u_dp_dp2reg_d0_perf_lut_oflow
  port [:u_dp, :dp2reg_d0_perf_lut_uflow] => :u_dp_dp2reg_d0_perf_lut_uflow
  port [:u_dp, :dp2reg_d1_out_saturation] => :u_dp_dp2reg_d1_out_saturation
  port [:u_dp, :dp2reg_d1_perf_lut_hybrid] => :u_dp_dp2reg_d1_perf_lut_hybrid
  port [:u_dp, :dp2reg_d1_perf_lut_le_hit] => :u_dp_dp2reg_d1_perf_lut_le_hit
  port [:u_dp, :dp2reg_d1_perf_lut_lo_hit] => :u_dp_dp2reg_d1_perf_lut_lo_hit
  port [:u_dp, :dp2reg_d1_perf_lut_oflow] => :u_dp_dp2reg_d1_perf_lut_oflow
  port [:u_dp, :dp2reg_d1_perf_lut_uflow] => :u_dp_dp2reg_d1_perf_lut_uflow
  port [:u_dp, :dp2reg_lut_data] => :u_dp_dp2reg_lut_data

  instance :u_reg, NvNvdlaCdpReg
  port :nvdla_core_clk => [:u_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_reg, :nvdla_core_rstn]
  port :csb2cdp_req_pd => [:u_reg, :csb2cdp_req_pd]
  port :csb2cdp_req_pvld => [:u_reg, :csb2cdp_req_pvld]
  port :dp2reg_d0_out_saturation => [:u_reg, :dp2reg_d0_out_saturation]
  port :dp2reg_d0_perf_lut_hybrid => [:u_reg, :dp2reg_d0_perf_lut_hybrid]
  port :dp2reg_d0_perf_lut_le_hit => [:u_reg, :dp2reg_d0_perf_lut_le_hit]
  port :dp2reg_d0_perf_lut_lo_hit => [:u_reg, :dp2reg_d0_perf_lut_lo_hit]
  port :dp2reg_d0_perf_lut_oflow => [:u_reg, :dp2reg_d0_perf_lut_oflow]
  port :dp2reg_d0_perf_lut_uflow => [:u_reg, :dp2reg_d0_perf_lut_uflow]
  port :dp2reg_d0_perf_write_stall => [:u_reg, :dp2reg_d0_perf_write_stall]
  port :dp2reg_d1_out_saturation => [:u_reg, :dp2reg_d1_out_saturation]
  port :dp2reg_d1_perf_lut_hybrid => [:u_reg, :dp2reg_d1_perf_lut_hybrid]
  port :dp2reg_d1_perf_lut_le_hit => [:u_reg, :dp2reg_d1_perf_lut_le_hit]
  port :dp2reg_d1_perf_lut_lo_hit => [:u_reg, :dp2reg_d1_perf_lut_lo_hit]
  port :dp2reg_d1_perf_lut_oflow => [:u_reg, :dp2reg_d1_perf_lut_oflow]
  port :dp2reg_d1_perf_lut_uflow => [:u_reg, :dp2reg_d1_perf_lut_uflow]
  port :dp2reg_d1_perf_write_stall => [:u_reg, :dp2reg_d1_perf_write_stall]
  port :dp2reg_done => [:u_reg, :dp2reg_done]
  port :dp2reg_inf_input_num => [:u_reg, :dp2reg_inf_input_num]
  port :dp2reg_lut_data => [:u_reg, :dp2reg_lut_data]
  port :dp2reg_nan_input_num => [:u_reg, :dp2reg_nan_input_num]
  port :u_reg_dp2reg_nan_output_num => [:u_reg, :dp2reg_nan_output_num]
  port [:u_reg, :cdp2csb_resp_pd] => :u_reg_cdp2csb_resp_pd
  port [:u_reg, :cdp2csb_resp_valid] => :cdp2csb_resp_valid
  port [:u_reg, :csb2cdp_req_prdy] => :csb2cdp_req_prdy
  port [:u_reg, :reg2dp_cya] => :u_reg_reg2dp_cya
  port [:u_reg, :reg2dp_datin_offset] => :u_reg_reg2dp_datin_offset
  port [:u_reg, :reg2dp_datin_scale] => :u_reg_reg2dp_datin_scale
  port [:u_reg, :reg2dp_datin_shifter] => :u_reg_reg2dp_datin_shifter
  port [:u_reg, :reg2dp_datout_offset] => :u_reg_reg2dp_datout_offset
  port [:u_reg, :reg2dp_datout_scale] => :u_reg_reg2dp_datout_scale
  port [:u_reg, :reg2dp_datout_shifter] => :u_reg_reg2dp_datout_shifter
  port [:u_reg, :reg2dp_dma_en] => :reg2dp_dma_en
  port [:u_reg, :reg2dp_dst_base_addr_high] => :u_reg_reg2dp_dst_base_addr_high
  port [:u_reg, :reg2dp_dst_base_addr_low] => :u_reg_reg2dp_dst_base_addr_low
  port [:u_reg, :reg2dp_dst_line_stride] => :u_reg_reg2dp_dst_line_stride
  port [:u_reg, :reg2dp_dst_ram_type] => :reg2dp_dst_ram_type
  port [:u_reg, :reg2dp_dst_surface_stride] => :u_reg_reg2dp_dst_surface_stride
  port [:u_reg, :reg2dp_interrupt_ptr] => :reg2dp_interrupt_ptr
  port [:u_reg, :reg2dp_lut_access_type] => :reg2dp_lut_access_type
  port [:u_reg, :reg2dp_lut_addr] => :u_reg_reg2dp_lut_addr
  port [:u_reg, :reg2dp_lut_data] => :u_reg_reg2dp_lut_data
  port [:u_reg, :reg2dp_lut_data_trigger] => :reg2dp_lut_data_trigger
  port [:u_reg, :reg2dp_lut_en] => :reg2dp_lut_en
  port [:u_reg, :reg2dp_lut_hybrid_priority] => :reg2dp_lut_hybrid_priority
  port [:u_reg, :reg2dp_lut_le_end_high] => :u_reg_reg2dp_lut_le_end_high
  port [:u_reg, :reg2dp_lut_le_end_low] => :u_reg_reg2dp_lut_le_end_low
  port [:u_reg, :reg2dp_lut_le_function] => :reg2dp_lut_le_function
  port [:u_reg, :reg2dp_lut_le_index_offset] => :u_reg_reg2dp_lut_le_index_offset
  port [:u_reg, :reg2dp_lut_le_index_select] => :u_reg_reg2dp_lut_le_index_select
  port [:u_reg, :reg2dp_lut_le_slope_oflow_scale] => :u_reg_reg2dp_lut_le_slope_oflow_scale
  port [:u_reg, :reg2dp_lut_le_slope_oflow_shift] => :u_reg_reg2dp_lut_le_slope_oflow_shift
  port [:u_reg, :reg2dp_lut_le_slope_uflow_scale] => :u_reg_reg2dp_lut_le_slope_uflow_scale
  port [:u_reg, :reg2dp_lut_le_slope_uflow_shift] => :u_reg_reg2dp_lut_le_slope_uflow_shift
  port [:u_reg, :reg2dp_lut_le_start_high] => :u_reg_reg2dp_lut_le_start_high
  port [:u_reg, :reg2dp_lut_le_start_low] => :u_reg_reg2dp_lut_le_start_low
  port [:u_reg, :reg2dp_lut_lo_end_high] => :u_reg_reg2dp_lut_lo_end_high
  port [:u_reg, :reg2dp_lut_lo_end_low] => :u_reg_reg2dp_lut_lo_end_low
  port [:u_reg, :reg2dp_lut_lo_index_select] => :u_reg_reg2dp_lut_lo_index_select
  port [:u_reg, :reg2dp_lut_lo_slope_oflow_scale] => :u_reg_reg2dp_lut_lo_slope_oflow_scale
  port [:u_reg, :reg2dp_lut_lo_slope_oflow_shift] => :u_reg_reg2dp_lut_lo_slope_oflow_shift
  port [:u_reg, :reg2dp_lut_lo_slope_uflow_scale] => :u_reg_reg2dp_lut_lo_slope_uflow_scale
  port [:u_reg, :reg2dp_lut_lo_slope_uflow_shift] => :u_reg_reg2dp_lut_lo_slope_uflow_shift
  port [:u_reg, :reg2dp_lut_lo_start_high] => :u_reg_reg2dp_lut_lo_start_high
  port [:u_reg, :reg2dp_lut_lo_start_low] => :u_reg_reg2dp_lut_lo_start_low
  port [:u_reg, :reg2dp_lut_oflow_priority] => :reg2dp_lut_oflow_priority
  port [:u_reg, :reg2dp_lut_table_id] => :reg2dp_lut_table_id
  port [:u_reg, :reg2dp_lut_uflow_priority] => :reg2dp_lut_uflow_priority
  port [:u_reg, :reg2dp_mul_bypass] => :reg2dp_mul_bypass
  port [:u_reg, :reg2dp_nan_to_zero] => :reg2dp_nan_to_zero
  port [:u_reg, :reg2dp_normalz_len] => :u_reg_reg2dp_normalz_len
  port [:u_reg, :reg2dp_op_en] => :reg2dp_op_en
  port [:u_reg, :reg2dp_sqsum_bypass] => :reg2dp_sqsum_bypass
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
             reset_values: { mon_reg2dp_lut_le_function: 0 } do
    mon_reg2dp_lut_le_function <= case_expr(mon_op_en_pos, {
      1 => reg2dp_lut_le_function,
      0 => mon_reg2dp_lut_le_function
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_mul_bypass: 0 } do
    mon_reg2dp_mul_bypass <= case_expr(mon_op_en_pos, {
      1 => reg2dp_mul_bypass,
      0 => mon_reg2dp_mul_bypass
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_nan_to_zero: 0 } do
    mon_reg2dp_nan_to_zero <= case_expr(mon_op_en_pos, {
      1 => reg2dp_nan_to_zero,
      0 => mon_reg2dp_nan_to_zero
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_normalz_len: 0 } do
    mon_reg2dp_normalz_len <= case_expr(mon_op_en_pos, {
      1 => reg2dp_normalz_len,
      0 => mon_reg2dp_normalz_len
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_reg2dp_sqsum_bypass: 0 } do
    mon_reg2dp_sqsum_bypass <= case_expr(mon_op_en_pos, {
      1 => reg2dp_sqsum_bypass,
      0 => mon_reg2dp_sqsum_bypass
    }, default: lit(0, width: 1), width: 1)
  end

  behavior do
    mon_op_en_pos <= (reg2dp_op_en & (~mon_op_en_dly))
    mon_op_en_neg <= ((~reg2dp_op_en) & mon_op_en_dly)
    cdp_rdma2csb_resp_pd <= u_rdma_cdp_rdma2csb_resp_pd
    u_slcg_core_slcg_en_src <= slcg_op_en[0]
    u_slcg_wdma_slcg_en_src <= slcg_op_en[1]
    dp2reg_inf_input_num <= u_DP_nan_dp2reg_inf_input_num
    dp2reg_nan_input_num <= u_DP_nan_dp2reg_nan_input_num
    cdp2glb_done_intr_pd <= u_wdma_cdp2glb_done_intr_pd
    dp2reg_d0_perf_write_stall <= u_wdma_dp2reg_d0_perf_write_stall
    dp2reg_d1_perf_write_stall <= u_wdma_dp2reg_d1_perf_write_stall
    dp2reg_d0_out_saturation <= u_dp_dp2reg_d0_out_saturation
    dp2reg_d0_perf_lut_hybrid <= u_dp_dp2reg_d0_perf_lut_hybrid
    dp2reg_d0_perf_lut_le_hit <= u_dp_dp2reg_d0_perf_lut_le_hit
    dp2reg_d0_perf_lut_lo_hit <= u_dp_dp2reg_d0_perf_lut_lo_hit
    dp2reg_d0_perf_lut_oflow <= u_dp_dp2reg_d0_perf_lut_oflow
    dp2reg_d0_perf_lut_uflow <= u_dp_dp2reg_d0_perf_lut_uflow
    dp2reg_d1_out_saturation <= u_dp_dp2reg_d1_out_saturation
    dp2reg_d1_perf_lut_hybrid <= u_dp_dp2reg_d1_perf_lut_hybrid
    dp2reg_d1_perf_lut_le_hit <= u_dp_dp2reg_d1_perf_lut_le_hit
    dp2reg_d1_perf_lut_lo_hit <= u_dp_dp2reg_d1_perf_lut_lo_hit
    dp2reg_d1_perf_lut_oflow <= u_dp_dp2reg_d1_perf_lut_oflow
    dp2reg_d1_perf_lut_uflow <= u_dp_dp2reg_d1_perf_lut_uflow
    dp2reg_lut_data <= u_dp_dp2reg_lut_data
    u_reg_dp2reg_nan_output_num <= lit(0, width: 32)
    cdp2csb_resp_pd <= u_reg_cdp2csb_resp_pd
    reg2dp_cya <= u_reg_reg2dp_cya
    reg2dp_datin_offset <= u_reg_reg2dp_datin_offset
    reg2dp_datin_scale <= u_reg_reg2dp_datin_scale
    reg2dp_datin_shifter <= u_reg_reg2dp_datin_shifter
    reg2dp_datout_offset <= u_reg_reg2dp_datout_offset
    reg2dp_datout_scale <= u_reg_reg2dp_datout_scale
    reg2dp_datout_shifter <= u_reg_reg2dp_datout_shifter
    reg2dp_dst_base_addr_high <= u_reg_reg2dp_dst_base_addr_high
    reg2dp_dst_base_addr_low <= u_reg_reg2dp_dst_base_addr_low
    reg2dp_dst_line_stride <= u_reg_reg2dp_dst_line_stride
    reg2dp_dst_surface_stride <= u_reg_reg2dp_dst_surface_stride
    reg2dp_lut_addr <= u_reg_reg2dp_lut_addr
    reg2dp_lut_data <= u_reg_reg2dp_lut_data
    reg2dp_lut_le_end_high <= u_reg_reg2dp_lut_le_end_high
    reg2dp_lut_le_end_low <= u_reg_reg2dp_lut_le_end_low
    reg2dp_lut_le_index_offset <= u_reg_reg2dp_lut_le_index_offset
    reg2dp_lut_le_index_select <= u_reg_reg2dp_lut_le_index_select
    reg2dp_lut_le_slope_oflow_scale <= u_reg_reg2dp_lut_le_slope_oflow_scale
    reg2dp_lut_le_slope_oflow_shift <= u_reg_reg2dp_lut_le_slope_oflow_shift
    reg2dp_lut_le_slope_uflow_scale <= u_reg_reg2dp_lut_le_slope_uflow_scale
    reg2dp_lut_le_slope_uflow_shift <= u_reg_reg2dp_lut_le_slope_uflow_shift
    reg2dp_lut_le_start_high <= u_reg_reg2dp_lut_le_start_high
    reg2dp_lut_le_start_low <= u_reg_reg2dp_lut_le_start_low
    reg2dp_lut_lo_end_high <= u_reg_reg2dp_lut_lo_end_high
    reg2dp_lut_lo_end_low <= u_reg_reg2dp_lut_lo_end_low
    reg2dp_lut_lo_index_select <= u_reg_reg2dp_lut_lo_index_select
    reg2dp_lut_lo_slope_oflow_scale <= u_reg_reg2dp_lut_lo_slope_oflow_scale
    reg2dp_lut_lo_slope_oflow_shift <= u_reg_reg2dp_lut_lo_slope_oflow_shift
    reg2dp_lut_lo_slope_uflow_scale <= u_reg_reg2dp_lut_lo_slope_uflow_scale
    reg2dp_lut_lo_slope_uflow_shift <= u_reg_reg2dp_lut_lo_slope_uflow_shift
    reg2dp_lut_lo_start_high <= u_reg_reg2dp_lut_lo_start_high
    reg2dp_lut_lo_start_low <= u_reg_reg2dp_lut_lo_start_low
    reg2dp_normalz_len <= u_reg_reg2dp_normalz_len
    slcg_op_en <= u_reg_slcg_op_en
  end
end
