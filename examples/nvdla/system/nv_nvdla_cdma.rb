# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_cdma.v:2 (fixed configuration)
class NvNvdlaCdma < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_cdma"
  end

  input :cdma_dat2mcif_rd_req_ready
  input :cdma_wt2mcif_rd_req_ready
  input :csb2cdma_req_pd, width: 63
  input :csb2cdma_req_pvld
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :mcif2cdma_dat_rd_rsp_pd, width: 65
  input :mcif2cdma_dat_rd_rsp_valid
  input :mcif2cdma_wt_rd_rsp_pd, width: 65
  input :mcif2cdma_wt_rd_rsp_valid
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :sc2cdma_dat_entries, width: 15
  input :sc2cdma_dat_pending_req
  input :sc2cdma_dat_slices, width: 14
  input :sc2cdma_dat_updt
  input :sc2cdma_wmb_entries, width: 9
  input :sc2cdma_wt_entries, width: 15
  input :sc2cdma_wt_kernels, width: 14
  input :sc2cdma_wt_pending_req
  input :sc2cdma_wt_updt
  input :tmc2slcg_disable_clock_gating
  output :cdma2buf_dat_wr_en
  output :cdma2buf_dat_wr_addr, width: 17
  output :cdma2buf_dat_wr_data, width: 64
  output :cdma2buf_wt_wr_en
  output :cdma2buf_wt_wr_addr, width: 17
  output :cdma2buf_wt_wr_data, width: 64
  output :cdma2csb_resp_pd, width: 34
  output :cdma2csb_resp_valid
  output :cdma2sc_dat_entries, width: 15
  output :cdma2sc_dat_pending_ack
  output :cdma2sc_dat_slices, width: 14
  output :cdma2sc_dat_updt
  output :cdma2sc_wmb_entries, width: 9
  output :cdma2sc_wt_entries, width: 15
  output :cdma2sc_wt_kernels, width: 14
  output :cdma2sc_wt_pending_ack
  output :cdma2sc_wt_updt
  output :cdma_dat2glb_done_intr_pd, width: 2
  output :cdma_dat2mcif_rd_req_pd, width: 47
  output :cdma_dat2mcif_rd_req_valid
  output :cdma_wt2glb_done_intr_pd, width: 2
  output :cdma_wt2mcif_rd_req_pd, width: 47
  output :cdma_wt2mcif_rd_req_valid
  output :csb2cdma_req_prdy
  output :mcif2cdma_dat_rd_rsp_ready
  output :mcif2cdma_wt_rd_rsp_ready

  wire :cdma2sc_wmb_entries_f, width: 12
  wire :dc2cvt_dat_wr_en
  wire :dc2cvt_dat_wr_addr, width: 17
  wire :dc2cvt_dat_wr_data, width: 64
  wire :dc2cvt_dat_wr_info_pd, width: 12
  wire :dc2sbuf_p0_wr_en
  wire :dc2sbuf_p0_wr_addr, width: 8
  wire :dc2sbuf_p0_wr_data, width: 64
  wire :dc2sbuf_p0_rd_en
  wire :dc2sbuf_p0_rd_addr, width: 8
  wire :dc2sbuf_p0_rd_data, width: 64
  wire :dc2status_dat_entries, width: 15
  wire :dc2status_dat_slices, width: 14
  wire :dc2status_dat_updt
  wire :dc2status_state, width: 2
  wire :dc_dat2mcif_rd_req_pd, width: 47
  wire :dc_dat2mcif_rd_req_ready
  wire :dc_dat2mcif_rd_req_valid
  wire :dp2reg_consumer
  wire :dp2reg_dat_flush_done
  wire :dp2reg_dc_rd_latency, width: 32
  wire :dp2reg_dc_rd_stall, width: 32
  wire :dp2reg_done
  wire :dp2reg_img_rd_latency, width: 32
  wire :dp2reg_img_rd_stall, width: 32
  wire :dp2reg_inf_data_num, width: 32
  wire :dp2reg_inf_weight_num, width: 32
  wire :dp2reg_nan_data_num, width: 32
  wire :dp2reg_nan_weight_num, width: 32
  wire :dp2reg_wg_rd_latency, width: 32
  wire :dp2reg_wg_rd_stall, width: 32
  wire :dp2reg_wt_flush_done
  wire :dp2reg_wt_rd_latency, width: 32
  wire :dp2reg_wt_rd_stall, width: 32
  wire :img2cvt_dat_wr_en
  wire :img2cvt_dat_wr_addr, width: 17
  wire :img2cvt_dat_wr_data, width: 64
  wire :img2cvt_mn_wr_data, width: 128
  wire :img2cvt_dat_wr_pad_mask, width: 8
  wire :img2cvt_dat_wr_info_pd, width: 12
  wire :img2sbuf_p0_wr_en
  wire :img2sbuf_p0_wr_addr, width: 8
  wire :img2sbuf_p0_wr_data, width: 64
  wire :img2sbuf_p0_rd_en
  wire :img2sbuf_p0_rd_addr, width: 8
  wire :img2sbuf_p0_rd_data, width: 64
  wire :img2status_dat_entries, width: 15
  wire :img2status_dat_slices, width: 14
  wire :img2status_dat_updt
  wire :img2status_state, width: 2
  wire :img_dat2mcif_rd_req_pd, width: 47
  wire :img_dat2mcif_rd_req_ready
  wire :img_dat2mcif_rd_req_valid
  wire :mcif2dc_dat_rd_rsp_pd, width: 65
  wire :mcif2dc_dat_rd_rsp_ready
  wire :mcif2dc_dat_rd_rsp_valid
  wire :mcif2img_dat_rd_rsp_pd, width: 65
  wire :mcif2img_dat_rd_rsp_ready
  wire :mcif2img_dat_rd_rsp_valid
  wire :nvdla_hls_gated_clk_cvt
  wire :nvdla_op_gated_clk_buffer
  wire :nvdla_op_gated_clk_cvt
  wire :nvdla_op_gated_clk_dc
  wire :nvdla_op_gated_clk_img
  wire :nvdla_op_gated_clk_mux
  wire :nvdla_op_gated_clk_wt
  wire :reg2dp_arb_weight, width: 4
  wire :reg2dp_arb_wmb, width: 4
  wire :reg2dp_batch_stride, width: 32
  wire :reg2dp_batches, width: 5
  wire :reg2dp_byte_per_kernel, width: 18
  wire :reg2dp_conv_mode
  wire :reg2dp_conv_x_stride, width: 3
  wire :reg2dp_conv_y_stride, width: 3
  wire :reg2dp_cvt_en
  wire :reg2dp_cvt_offset, width: 16
  wire :reg2dp_cvt_scale, width: 16
  wire :reg2dp_cvt_truncate, width: 6
  wire :reg2dp_cya, width: 32
  wire :reg2dp_data_bank, width: 5
  wire :reg2dp_data_reuse
  wire :reg2dp_datain_addr_high_0, width: 32
  wire :reg2dp_datain_addr_high_1, width: 32
  wire :reg2dp_datain_addr_low_0, width: 32
  wire :reg2dp_datain_addr_low_1, width: 32
  wire :reg2dp_datain_channel, width: 13
  wire :reg2dp_datain_format
  wire :reg2dp_datain_height, width: 13
  wire :reg2dp_datain_height_ext, width: 13
  wire :reg2dp_datain_ram_type
  wire :reg2dp_datain_width, width: 13
  wire :reg2dp_datain_width_ext, width: 13
  wire :reg2dp_dma_en
  wire :reg2dp_entries, width: 14
  wire :reg2dp_grains, width: 12
  wire :reg2dp_in_precision, width: 2
  wire :reg2dp_line_packed
  wire :reg2dp_line_stride, width: 32
  wire :reg2dp_mean_ax, width: 16
  wire :reg2dp_mean_bv, width: 16
  wire :reg2dp_mean_format
  wire :reg2dp_mean_gu, width: 16
  wire :reg2dp_mean_ry, width: 16
  wire :reg2dp_nan_to_zero
  wire :reg2dp_op_en
  wire :reg2dp_pad_bottom, width: 6
  wire :reg2dp_pad_left, width: 5
  wire :reg2dp_pad_right, width: 6
  wire :reg2dp_pad_top, width: 5
  wire :reg2dp_pad_value, width: 16
  wire :reg2dp_pixel_format, width: 6
  wire :reg2dp_pixel_mapping
  wire :reg2dp_pixel_sign_override
  wire :reg2dp_pixel_x_offset, width: 5
  wire :reg2dp_pixel_y_offset, width: 3
  wire :reg2dp_proc_precision, width: 2
  wire :reg2dp_rsv_height, width: 3
  wire :reg2dp_rsv_per_line, width: 10
  wire :reg2dp_rsv_per_uv_line, width: 10
  wire :reg2dp_rsv_y_index, width: 5
  wire :reg2dp_skip_data_rls
  wire :reg2dp_skip_weight_rls
  wire :reg2dp_surf_packed
  wire :reg2dp_surf_stride, width: 32
  wire :reg2dp_uv_line_stride, width: 32
  wire :reg2dp_weight_addr_high, width: 32
  wire :reg2dp_weight_addr_low, width: 32
  wire :reg2dp_weight_bank, width: 5
  wire :reg2dp_weight_bytes, width: 32
  wire :reg2dp_weight_format
  wire :reg2dp_weight_kernel, width: 13
  wire :reg2dp_weight_ram_type
  wire :reg2dp_weight_reuse
  wire :reg2dp_wgs_addr_high, width: 32
  wire :reg2dp_wgs_addr_low, width: 32
  wire :reg2dp_wmb_addr_high, width: 32
  wire :reg2dp_wmb_addr_low, width: 32
  wire :reg2dp_wmb_bytes, width: 28
  wire :slcg_dc_gate_img
  wire :slcg_dc_gate_wg
  wire :slcg_hls_en
  wire :slcg_img_gate_dc
  wire :slcg_img_gate_wg
  wire :slcg_op_en, width: 8
  wire :slcg_wg_gate_dc
  wire :slcg_wg_gate_img
  wire :status2dma_free_entries, width: 15
  wire :status2dma_fsm_switch
  wire :status2dma_valid_slices, width: 14
  wire :status2dma_wr_idx, width: 15
  wire :wt2status_state, width: 2
  wire :img2sbuf_p1_wr_en
  wire :img2sbuf_p1_wr_addr, width: 8
  wire :img2sbuf_p1_wr_data, width: 64
  wire :img2sbuf_p1_rd_en
  wire :img2sbuf_p1_rd_addr, width: 8
  wire :u_regfile_cdma2csb_resp_pd, width: 34
  wire :u_regfile_reg2dp_arb_weight, width: 4
  wire :u_regfile_reg2dp_arb_wmb, width: 4
  wire :u_regfile_reg2dp_batch_stride, width: 32
  wire :u_regfile_reg2dp_batches, width: 5
  wire :u_regfile_reg2dp_byte_per_kernel, width: 18
  wire :u_regfile_reg2dp_conv_x_stride, width: 3
  wire :u_regfile_reg2dp_conv_y_stride, width: 3
  wire :u_regfile_reg2dp_cvt_offset, width: 16
  wire :u_regfile_reg2dp_cvt_scale, width: 16
  wire :u_regfile_reg2dp_cvt_truncate, width: 6
  wire :u_regfile_reg2dp_cya, width: 32
  wire :u_regfile_reg2dp_data_bank, width: 5
  wire :u_regfile_reg2dp_datain_addr_high_0, width: 32
  wire :u_regfile_reg2dp_datain_addr_high_1, width: 32
  wire :u_regfile_reg2dp_datain_addr_low_0, width: 32
  wire :u_regfile_reg2dp_datain_addr_low_1, width: 32
  wire :u_regfile_reg2dp_datain_channel, width: 13
  wire :u_regfile_reg2dp_datain_height, width: 13
  wire :u_regfile_reg2dp_datain_height_ext, width: 13
  wire :u_regfile_reg2dp_datain_width, width: 13
  wire :u_regfile_reg2dp_datain_width_ext, width: 13
  wire :u_regfile_reg2dp_entries, width: 14
  wire :u_regfile_reg2dp_grains, width: 12
  wire :u_regfile_reg2dp_in_precision, width: 2
  wire :u_regfile_reg2dp_line_stride, width: 32
  wire :u_regfile_reg2dp_mean_ax, width: 16
  wire :u_regfile_reg2dp_mean_bv, width: 16
  wire :u_regfile_reg2dp_mean_gu, width: 16
  wire :u_regfile_reg2dp_mean_ry, width: 16
  wire :u_regfile_reg2dp_pad_bottom, width: 6
  wire :u_regfile_reg2dp_pad_left, width: 5
  wire :u_regfile_reg2dp_pad_right, width: 6
  wire :u_regfile_reg2dp_pad_top, width: 5
  wire :u_regfile_reg2dp_pad_value, width: 16
  wire :u_regfile_reg2dp_pixel_format, width: 6
  wire :u_regfile_reg2dp_pixel_x_offset, width: 5
  wire :u_regfile_reg2dp_pixel_y_offset, width: 3
  wire :u_regfile_reg2dp_proc_precision, width: 2
  wire :u_regfile_reg2dp_rsv_height, width: 3
  wire :u_regfile_reg2dp_rsv_per_line, width: 10
  wire :u_regfile_reg2dp_rsv_per_uv_line, width: 10
  wire :u_regfile_reg2dp_rsv_y_index, width: 5
  wire :u_regfile_reg2dp_surf_stride, width: 32
  wire :u_regfile_reg2dp_uv_line_stride, width: 32
  wire :u_regfile_reg2dp_weight_addr_high, width: 32
  wire :u_regfile_reg2dp_weight_addr_low, width: 32
  wire :u_regfile_reg2dp_weight_bank, width: 5
  wire :u_regfile_reg2dp_weight_bytes, width: 32
  wire :u_regfile_reg2dp_weight_kernel, width: 13
  wire :u_regfile_reg2dp_wgs_addr_high, width: 32
  wire :u_regfile_reg2dp_wgs_addr_low, width: 32
  wire :u_regfile_reg2dp_wmb_addr_high, width: 32
  wire :u_regfile_reg2dp_wmb_addr_low, width: 32
  wire :u_regfile_reg2dp_wmb_bytes, width: 28
  wire :u_regfile_slcg_op_en, width: 8
  wire :u_wt_reg2dp_weight_addr_low, width: 29
  wire :u_wt_reg2dp_wgs_addr_low, width: 29
  wire :u_wt_reg2dp_wmb_addr_low, width: 29
  wire :u_wt_dp2reg_inf_weight_num, width: 32
  wire :u_wt_dp2reg_nan_weight_num, width: 32
  wire :u_wt_dp2reg_wt_rd_latency, width: 32
  wire :u_wt_dp2reg_wt_rd_stall, width: 32
  wire :u_wt_wt2status_state, width: 2
  wire :u_slcg_wt_slcg_en_src_0
  wire :u_slcg_wt_slcg_en_src_1
  wire :u_slcg_wt_slcg_en_src_2
  wire :u_dc_dc2cvt_dat_wr_info_pd, width: 12
  wire :u_dc_dc2status_state, width: 2
  wire :u_dc_reg2dp_datain_addr_low_0, width: 29
  wire :u_dc_reg2dp_line_stride, width: 29
  wire :u_dc_reg2dp_surf_stride, width: 29
  wire :u_dc_reg2dp_batch_stride, width: 29
  wire :u_dc_reg2dp_entries, width: 17
  wire :u_dc_dp2reg_dc_rd_stall, width: 32
  wire :u_dc_dp2reg_dc_rd_latency, width: 32
  wire :u_slcg_dc_slcg_en_src_0
  wire :u_img_dp2reg_img_rd_latency, width: 32
  wire :u_img_dp2reg_img_rd_stall, width: 32
  wire :u_img_img2cvt_dat_wr_info_pd, width: 12
  wire :u_img_img2status_dat_entries, width: 15
  wire :u_img_img2status_state, width: 2
  wire :u_slcg_img_slcg_en_src_0
  wire :u_slcg_mux_slcg_en_src_0
  wire :u_slcg_mux_slcg_en_src_1
  wire :u_slcg_mux_slcg_en_src_2
  wire :u_cvt_dp2reg_nan_data_num, width: 32
  wire :u_cvt_dp2reg_inf_data_num, width: 32
  wire :u_slcg_cvt_slcg_en_src_0
  wire :u_slcg_cvt_slcg_en_src_1
  wire :u_slcg_cvt_slcg_en_src_2
  wire :u_slcg_hls_slcg_en_src_0
  wire :u_slcg_hls_slcg_en_src_2
  wire :u_shared_buffer_dc2sbuf_p1_wr_en
  wire :u_shared_buffer_dc2sbuf_p1_wr_addr, width: 8
  wire :u_shared_buffer_dc2sbuf_p1_wr_data, width: 64
  wire :u_shared_buffer_dc2sbuf_p1_rd_en
  wire :u_shared_buffer_dc2sbuf_p1_rd_addr, width: 8
  wire :u_slcg_buffer_slcg_en_src_0
  wire :u_slcg_buffer_slcg_en_src_1
  wire :u_slcg_buffer_slcg_en_src_2
  wire :u_status_cdma_dat2glb_done_intr_pd, width: 2
  wire :u_status_cdma_wt2glb_done_intr_pd, width: 2

  instance :u_regfile, NvNvdlaCdmaRegfile
  port :nvdla_core_clk => [:u_regfile, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_regfile, :nvdla_core_rstn]
  port :csb2cdma_req_pd => [:u_regfile, :csb2cdma_req_pd]
  port :csb2cdma_req_pvld => [:u_regfile, :csb2cdma_req_pvld]
  port :dp2reg_dat_flush_done => [:u_regfile, :dp2reg_dat_flush_done]
  port :dp2reg_dc_rd_latency => [:u_regfile, :dp2reg_dc_rd_latency]
  port :dp2reg_dc_rd_stall => [:u_regfile, :dp2reg_dc_rd_stall]
  port :dp2reg_done => [:u_regfile, :dp2reg_done]
  port :dp2reg_img_rd_latency => [:u_regfile, :dp2reg_img_rd_latency]
  port :dp2reg_img_rd_stall => [:u_regfile, :dp2reg_img_rd_stall]
  port :dp2reg_inf_data_num => [:u_regfile, :dp2reg_inf_data_num]
  port :dp2reg_inf_weight_num => [:u_regfile, :dp2reg_inf_weight_num]
  port :dp2reg_nan_data_num => [:u_regfile, :dp2reg_nan_data_num]
  port :dp2reg_nan_weight_num => [:u_regfile, :dp2reg_nan_weight_num]
  port :dp2reg_wg_rd_latency => [:u_regfile, :dp2reg_wg_rd_latency]
  port :dp2reg_wg_rd_stall => [:u_regfile, :dp2reg_wg_rd_stall]
  port :dp2reg_wt_flush_done => [:u_regfile, :dp2reg_wt_flush_done]
  port :dp2reg_wt_rd_latency => [:u_regfile, :dp2reg_wt_rd_latency]
  port :dp2reg_wt_rd_stall => [:u_regfile, :dp2reg_wt_rd_stall]
  port [:u_regfile, :cdma2csb_resp_pd] => :u_regfile_cdma2csb_resp_pd
  port [:u_regfile, :cdma2csb_resp_valid] => :cdma2csb_resp_valid
  port [:u_regfile, :csb2cdma_req_prdy] => :csb2cdma_req_prdy
  port [:u_regfile, :dp2reg_consumer] => :dp2reg_consumer
  port [:u_regfile, :reg2dp_arb_weight] => :u_regfile_reg2dp_arb_weight
  port [:u_regfile, :reg2dp_arb_wmb] => :u_regfile_reg2dp_arb_wmb
  port [:u_regfile, :reg2dp_batch_stride] => :u_regfile_reg2dp_batch_stride
  port [:u_regfile, :reg2dp_batches] => :u_regfile_reg2dp_batches
  port [:u_regfile, :reg2dp_byte_per_kernel] => :u_regfile_reg2dp_byte_per_kernel
  port [:u_regfile, :reg2dp_conv_mode] => :reg2dp_conv_mode
  port [:u_regfile, :reg2dp_conv_x_stride] => :u_regfile_reg2dp_conv_x_stride
  port [:u_regfile, :reg2dp_conv_y_stride] => :u_regfile_reg2dp_conv_y_stride
  port [:u_regfile, :reg2dp_cvt_en] => :reg2dp_cvt_en
  port [:u_regfile, :reg2dp_cvt_offset] => :u_regfile_reg2dp_cvt_offset
  port [:u_regfile, :reg2dp_cvt_scale] => :u_regfile_reg2dp_cvt_scale
  port [:u_regfile, :reg2dp_cvt_truncate] => :u_regfile_reg2dp_cvt_truncate
  port [:u_regfile, :reg2dp_cya] => :u_regfile_reg2dp_cya
  port [:u_regfile, :reg2dp_data_bank] => :u_regfile_reg2dp_data_bank
  port [:u_regfile, :reg2dp_data_reuse] => :reg2dp_data_reuse
  port [:u_regfile, :reg2dp_datain_addr_high_0] => :u_regfile_reg2dp_datain_addr_high_0
  port [:u_regfile, :reg2dp_datain_addr_high_1] => :u_regfile_reg2dp_datain_addr_high_1
  port [:u_regfile, :reg2dp_datain_addr_low_0] => :u_regfile_reg2dp_datain_addr_low_0
  port [:u_regfile, :reg2dp_datain_addr_low_1] => :u_regfile_reg2dp_datain_addr_low_1
  port [:u_regfile, :reg2dp_datain_channel] => :u_regfile_reg2dp_datain_channel
  port [:u_regfile, :reg2dp_datain_format] => :reg2dp_datain_format
  port [:u_regfile, :reg2dp_datain_height] => :u_regfile_reg2dp_datain_height
  port [:u_regfile, :reg2dp_datain_height_ext] => :u_regfile_reg2dp_datain_height_ext
  port [:u_regfile, :reg2dp_datain_ram_type] => :reg2dp_datain_ram_type
  port [:u_regfile, :reg2dp_datain_width] => :u_regfile_reg2dp_datain_width
  port [:u_regfile, :reg2dp_datain_width_ext] => :u_regfile_reg2dp_datain_width_ext
  port [:u_regfile, :reg2dp_dma_en] => :reg2dp_dma_en
  port [:u_regfile, :reg2dp_entries] => :u_regfile_reg2dp_entries
  port [:u_regfile, :reg2dp_grains] => :u_regfile_reg2dp_grains
  port [:u_regfile, :reg2dp_in_precision] => :u_regfile_reg2dp_in_precision
  port [:u_regfile, :reg2dp_line_packed] => :reg2dp_line_packed
  port [:u_regfile, :reg2dp_line_stride] => :u_regfile_reg2dp_line_stride
  port [:u_regfile, :reg2dp_mean_ax] => :u_regfile_reg2dp_mean_ax
  port [:u_regfile, :reg2dp_mean_bv] => :u_regfile_reg2dp_mean_bv
  port [:u_regfile, :reg2dp_mean_format] => :reg2dp_mean_format
  port [:u_regfile, :reg2dp_mean_gu] => :u_regfile_reg2dp_mean_gu
  port [:u_regfile, :reg2dp_mean_ry] => :u_regfile_reg2dp_mean_ry
  port [:u_regfile, :reg2dp_nan_to_zero] => :reg2dp_nan_to_zero
  port [:u_regfile, :reg2dp_op_en] => :reg2dp_op_en
  port [:u_regfile, :reg2dp_pad_bottom] => :u_regfile_reg2dp_pad_bottom
  port [:u_regfile, :reg2dp_pad_left] => :u_regfile_reg2dp_pad_left
  port [:u_regfile, :reg2dp_pad_right] => :u_regfile_reg2dp_pad_right
  port [:u_regfile, :reg2dp_pad_top] => :u_regfile_reg2dp_pad_top
  port [:u_regfile, :reg2dp_pad_value] => :u_regfile_reg2dp_pad_value
  port [:u_regfile, :reg2dp_pixel_format] => :u_regfile_reg2dp_pixel_format
  port [:u_regfile, :reg2dp_pixel_mapping] => :reg2dp_pixel_mapping
  port [:u_regfile, :reg2dp_pixel_sign_override] => :reg2dp_pixel_sign_override
  port [:u_regfile, :reg2dp_pixel_x_offset] => :u_regfile_reg2dp_pixel_x_offset
  port [:u_regfile, :reg2dp_pixel_y_offset] => :u_regfile_reg2dp_pixel_y_offset
  port [:u_regfile, :reg2dp_proc_precision] => :u_regfile_reg2dp_proc_precision
  port [:u_regfile, :reg2dp_rsv_height] => :u_regfile_reg2dp_rsv_height
  port [:u_regfile, :reg2dp_rsv_per_line] => :u_regfile_reg2dp_rsv_per_line
  port [:u_regfile, :reg2dp_rsv_per_uv_line] => :u_regfile_reg2dp_rsv_per_uv_line
  port [:u_regfile, :reg2dp_rsv_y_index] => :u_regfile_reg2dp_rsv_y_index
  port [:u_regfile, :reg2dp_skip_data_rls] => :reg2dp_skip_data_rls
  port [:u_regfile, :reg2dp_skip_weight_rls] => :reg2dp_skip_weight_rls
  port [:u_regfile, :reg2dp_surf_packed] => :reg2dp_surf_packed
  port [:u_regfile, :reg2dp_surf_stride] => :u_regfile_reg2dp_surf_stride
  port [:u_regfile, :reg2dp_uv_line_stride] => :u_regfile_reg2dp_uv_line_stride
  port [:u_regfile, :reg2dp_weight_addr_high] => :u_regfile_reg2dp_weight_addr_high
  port [:u_regfile, :reg2dp_weight_addr_low] => :u_regfile_reg2dp_weight_addr_low
  port [:u_regfile, :reg2dp_weight_bank] => :u_regfile_reg2dp_weight_bank
  port [:u_regfile, :reg2dp_weight_bytes] => :u_regfile_reg2dp_weight_bytes
  port [:u_regfile, :reg2dp_weight_format] => :reg2dp_weight_format
  port [:u_regfile, :reg2dp_weight_kernel] => :u_regfile_reg2dp_weight_kernel
  port [:u_regfile, :reg2dp_weight_ram_type] => :reg2dp_weight_ram_type
  port [:u_regfile, :reg2dp_weight_reuse] => :reg2dp_weight_reuse
  port [:u_regfile, :reg2dp_wgs_addr_high] => :u_regfile_reg2dp_wgs_addr_high
  port [:u_regfile, :reg2dp_wgs_addr_low] => :u_regfile_reg2dp_wgs_addr_low
  port [:u_regfile, :reg2dp_wmb_addr_high] => :u_regfile_reg2dp_wmb_addr_high
  port [:u_regfile, :reg2dp_wmb_addr_low] => :u_regfile_reg2dp_wmb_addr_low
  port [:u_regfile, :reg2dp_wmb_bytes] => :u_regfile_reg2dp_wmb_bytes
  port [:u_regfile, :slcg_op_en] => :u_regfile_slcg_op_en

  instance :u_wt, NvNvdlaCdmaWt
  port :nvdla_op_gated_clk_wt => [:u_wt, :nvdla_core_clk]
  port :nvdla_core_clk => [:u_wt, :nvdla_core_ng_clk]
  port :nvdla_core_rstn => [:u_wt, :nvdla_core_rstn]
  port :cdma_wt2mcif_rd_req_ready => [:u_wt, :cdma_wt2mcif_rd_req_ready]
  port :mcif2cdma_wt_rd_rsp_pd => [:u_wt, :mcif2cdma_wt_rd_rsp_pd]
  port :mcif2cdma_wt_rd_rsp_valid => [:u_wt, :mcif2cdma_wt_rd_rsp_valid]
  port :pwrbus_ram_pd => [:u_wt, :pwrbus_ram_pd]
  port :reg2dp_arb_weight => [:u_wt, :reg2dp_arb_weight]
  port :reg2dp_arb_wmb => [:u_wt, :reg2dp_arb_wmb]
  port :reg2dp_byte_per_kernel => [:u_wt, :reg2dp_byte_per_kernel]
  port :reg2dp_data_bank => [:u_wt, :reg2dp_data_bank]
  port :reg2dp_dma_en => [:u_wt, :reg2dp_dma_en]
  port :reg2dp_nan_to_zero => [:u_wt, :reg2dp_nan_to_zero]
  port :reg2dp_op_en => [:u_wt, :reg2dp_op_en]
  port :reg2dp_proc_precision => [:u_wt, :reg2dp_proc_precision]
  port :reg2dp_skip_weight_rls => [:u_wt, :reg2dp_skip_weight_rls]
  port :reg2dp_weight_addr_high => [:u_wt, :reg2dp_weight_addr_high]
  port :u_wt_reg2dp_weight_addr_low => [:u_wt, :reg2dp_weight_addr_low]
  port :reg2dp_weight_bank => [:u_wt, :reg2dp_weight_bank]
  port :reg2dp_weight_bytes => [:u_wt, :reg2dp_weight_bytes]
  port :reg2dp_weight_format => [:u_wt, :reg2dp_weight_format]
  port :reg2dp_weight_kernel => [:u_wt, :reg2dp_weight_kernel]
  port :reg2dp_weight_ram_type => [:u_wt, :reg2dp_weight_ram_type]
  port :reg2dp_weight_reuse => [:u_wt, :reg2dp_weight_reuse]
  port :reg2dp_wgs_addr_high => [:u_wt, :reg2dp_wgs_addr_high]
  port :u_wt_reg2dp_wgs_addr_low => [:u_wt, :reg2dp_wgs_addr_low]
  port :reg2dp_wmb_addr_high => [:u_wt, :reg2dp_wmb_addr_high]
  port :u_wt_reg2dp_wmb_addr_low => [:u_wt, :reg2dp_wmb_addr_low]
  port :reg2dp_wmb_bytes => [:u_wt, :reg2dp_wmb_bytes]
  port :sc2cdma_wmb_entries => [:u_wt, :sc2cdma_wmb_entries]
  port :sc2cdma_wt_entries => [:u_wt, :sc2cdma_wt_entries]
  port :sc2cdma_wt_kernels => [:u_wt, :sc2cdma_wt_kernels]
  port :sc2cdma_wt_pending_req => [:u_wt, :sc2cdma_wt_pending_req]
  port :sc2cdma_wt_updt => [:u_wt, :sc2cdma_wt_updt]
  port :status2dma_fsm_switch => [:u_wt, :status2dma_fsm_switch]
  port [:u_wt, :cdma2buf_wt_wr_en] => :cdma2buf_wt_wr_en
  port [:u_wt, :cdma2buf_wt_wr_addr] => :cdma2buf_wt_wr_addr
  port [:u_wt, :cdma2buf_wt_wr_data] => :cdma2buf_wt_wr_data
  port [:u_wt, :cdma2sc_wmb_entries] => :cdma2sc_wmb_entries_f
  port [:u_wt, :cdma2sc_wt_entries] => :cdma2sc_wt_entries
  port [:u_wt, :cdma2sc_wt_kernels] => :cdma2sc_wt_kernels
  port [:u_wt, :cdma2sc_wt_pending_ack] => :cdma2sc_wt_pending_ack
  port [:u_wt, :cdma2sc_wt_updt] => :cdma2sc_wt_updt
  port [:u_wt, :cdma_wt2mcif_rd_req_pd] => :cdma_wt2mcif_rd_req_pd
  port [:u_wt, :cdma_wt2mcif_rd_req_valid] => :cdma_wt2mcif_rd_req_valid
  port [:u_wt, :dp2reg_inf_weight_num] => :u_wt_dp2reg_inf_weight_num
  port [:u_wt, :dp2reg_nan_weight_num] => :u_wt_dp2reg_nan_weight_num
  port [:u_wt, :dp2reg_wt_flush_done] => :dp2reg_wt_flush_done
  port [:u_wt, :dp2reg_wt_rd_latency] => :u_wt_dp2reg_wt_rd_latency
  port [:u_wt, :dp2reg_wt_rd_stall] => :u_wt_dp2reg_wt_rd_stall
  port [:u_wt, :mcif2cdma_wt_rd_rsp_ready] => :mcif2cdma_wt_rd_rsp_ready
  port [:u_wt, :wt2status_state] => :u_wt_wt2status_state

  instance :u_slcg_wt, NvNvdlaCdmaSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_wt, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_wt, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_wt, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_wt, :nvdla_core_rstn]
  port :u_slcg_wt_slcg_en_src_0 => [:u_slcg_wt, :slcg_en_src_0]
  port :u_slcg_wt_slcg_en_src_1 => [:u_slcg_wt, :slcg_en_src_1]
  port :u_slcg_wt_slcg_en_src_2 => [:u_slcg_wt, :slcg_en_src_2]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_wt, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_wt, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_wt

  instance :u_dc, NvNvdlaCdmaDc
  port :nvdla_op_gated_clk_dc => [:u_dc, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dc, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_dc, :pwrbus_ram_pd]
  port [:u_dc, :dc_dat2mcif_rd_req_valid] => :dc_dat2mcif_rd_req_valid
  port :dc_dat2mcif_rd_req_ready => [:u_dc, :dc_dat2mcif_rd_req_ready]
  port [:u_dc, :dc_dat2mcif_rd_req_pd] => :dc_dat2mcif_rd_req_pd
  port :mcif2dc_dat_rd_rsp_valid => [:u_dc, :mcif2dc_dat_rd_rsp_valid]
  port [:u_dc, :mcif2dc_dat_rd_rsp_ready] => :mcif2dc_dat_rd_rsp_ready
  port :mcif2dc_dat_rd_rsp_pd => [:u_dc, :mcif2dc_dat_rd_rsp_pd]
  port [:u_dc, :dc2cvt_dat_wr_en] => :dc2cvt_dat_wr_en
  port [:u_dc, :dc2cvt_dat_wr_addr] => :dc2cvt_dat_wr_addr
  port [:u_dc, :dc2cvt_dat_wr_data] => :dc2cvt_dat_wr_data
  port [:u_dc, :dc2cvt_dat_wr_info_pd] => :u_dc_dc2cvt_dat_wr_info_pd
  port [:u_dc, :dc2status_state] => :u_dc_dc2status_state
  port [:u_dc, :dc2status_dat_updt] => :dc2status_dat_updt
  port [:u_dc, :dc2status_dat_entries] => :dc2status_dat_entries
  port [:u_dc, :dc2status_dat_slices] => :dc2status_dat_slices
  port :status2dma_fsm_switch => [:u_dc, :status2dma_fsm_switch]
  port :status2dma_valid_slices => [:u_dc, :status2dma_valid_slices]
  port :status2dma_free_entries => [:u_dc, :status2dma_free_entries]
  port :status2dma_wr_idx => [:u_dc, :status2dma_wr_idx]
  port [:u_dc, :dc2sbuf_p0_wr_en] => :dc2sbuf_p0_wr_en
  port [:u_dc, :dc2sbuf_p0_wr_addr] => :dc2sbuf_p0_wr_addr
  port [:u_dc, :dc2sbuf_p0_wr_data] => :dc2sbuf_p0_wr_data
  port [:u_dc, :dc2sbuf_p0_rd_en] => :dc2sbuf_p0_rd_en
  port [:u_dc, :dc2sbuf_p0_rd_addr] => :dc2sbuf_p0_rd_addr
  port :dc2sbuf_p0_rd_data => [:u_dc, :dc2sbuf_p0_rd_data]
  port :sc2cdma_dat_pending_req => [:u_dc, :sc2cdma_dat_pending_req]
  port :nvdla_core_clk => [:u_dc, :nvdla_core_ng_clk]
  port :reg2dp_op_en => [:u_dc, :reg2dp_op_en]
  port :reg2dp_conv_mode => [:u_dc, :reg2dp_conv_mode]
  port :reg2dp_data_reuse => [:u_dc, :reg2dp_data_reuse]
  port :reg2dp_skip_data_rls => [:u_dc, :reg2dp_skip_data_rls]
  port :reg2dp_datain_format => [:u_dc, :reg2dp_datain_format]
  port :reg2dp_datain_width => [:u_dc, :reg2dp_datain_width]
  port :reg2dp_datain_height => [:u_dc, :reg2dp_datain_height]
  port :reg2dp_datain_channel => [:u_dc, :reg2dp_datain_channel]
  port :reg2dp_datain_ram_type => [:u_dc, :reg2dp_datain_ram_type]
  port :reg2dp_datain_addr_high_0 => [:u_dc, :reg2dp_datain_addr_high_0]
  port :u_dc_reg2dp_datain_addr_low_0 => [:u_dc, :reg2dp_datain_addr_low_0]
  port :u_dc_reg2dp_line_stride => [:u_dc, :reg2dp_line_stride]
  port :u_dc_reg2dp_surf_stride => [:u_dc, :reg2dp_surf_stride]
  port :u_dc_reg2dp_batch_stride => [:u_dc, :reg2dp_batch_stride]
  port :reg2dp_line_packed => [:u_dc, :reg2dp_line_packed]
  port :reg2dp_surf_packed => [:u_dc, :reg2dp_surf_packed]
  port :reg2dp_batches => [:u_dc, :reg2dp_batches]
  port :u_dc_reg2dp_entries => [:u_dc, :reg2dp_entries]
  port :reg2dp_grains => [:u_dc, :reg2dp_grains]
  port :reg2dp_data_bank => [:u_dc, :reg2dp_data_bank]
  port :reg2dp_dma_en => [:u_dc, :reg2dp_dma_en]
  port [:u_dc, :slcg_dc_gate_wg] => :slcg_dc_gate_wg
  port [:u_dc, :slcg_dc_gate_img] => :slcg_dc_gate_img
  port [:u_dc, :dp2reg_dc_rd_stall] => :u_dc_dp2reg_dc_rd_stall
  port [:u_dc, :dp2reg_dc_rd_latency] => :u_dc_dp2reg_dc_rd_latency

  instance :u_slcg_dc, NvNvdlaCdmaSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_dc, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_dc, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_dc, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_dc, :nvdla_core_rstn]
  port :u_slcg_dc_slcg_en_src_0 => [:u_slcg_dc, :slcg_en_src_0]
  port :slcg_wg_gate_dc => [:u_slcg_dc, :slcg_en_src_1]
  port :slcg_img_gate_dc => [:u_slcg_dc, :slcg_en_src_2]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_dc, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_dc, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_dc

  instance :u_img, NvNvdlaCdmaImg
  port :img_dat2mcif_rd_req_ready => [:u_img, :img_dat2mcif_rd_req_ready]
  port :mcif2img_dat_rd_rsp_pd => [:u_img, :mcif2img_dat_rd_rsp_pd]
  port :mcif2img_dat_rd_rsp_valid => [:u_img, :mcif2img_dat_rd_rsp_valid]
  port [:u_img, :img_dat2mcif_rd_req_pd] => :img_dat2mcif_rd_req_pd
  port [:u_img, :img_dat2mcif_rd_req_valid] => :img_dat2mcif_rd_req_valid
  port [:u_img, :mcif2img_dat_rd_rsp_ready] => :mcif2img_dat_rd_rsp_ready
  port :nvdla_op_gated_clk_img => [:u_img, :nvdla_core_clk]
  port :nvdla_core_clk => [:u_img, :nvdla_core_ng_clk]
  port :nvdla_core_rstn => [:u_img, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_img, :pwrbus_ram_pd]
  port :reg2dp_conv_mode => [:u_img, :reg2dp_conv_mode]
  port :reg2dp_data_bank => [:u_img, :reg2dp_data_bank]
  port :reg2dp_data_reuse => [:u_img, :reg2dp_data_reuse]
  port :reg2dp_datain_addr_high_0 => [:u_img, :reg2dp_datain_addr_high_0]
  port :reg2dp_datain_addr_high_1 => [:u_img, :reg2dp_datain_addr_high_1]
  port :reg2dp_datain_addr_low_0 => [:u_img, :reg2dp_datain_addr_low_0]
  port :reg2dp_datain_addr_low_1 => [:u_img, :reg2dp_datain_addr_low_1]
  port :reg2dp_datain_channel => [:u_img, :reg2dp_datain_channel]
  port :reg2dp_datain_format => [:u_img, :reg2dp_datain_format]
  port :reg2dp_datain_height => [:u_img, :reg2dp_datain_height]
  port :reg2dp_datain_ram_type => [:u_img, :reg2dp_datain_ram_type]
  port :reg2dp_datain_width => [:u_img, :reg2dp_datain_width]
  port :reg2dp_dma_en => [:u_img, :reg2dp_dma_en]
  port :reg2dp_entries => [:u_img, :reg2dp_entries]
  port :reg2dp_in_precision => [:u_img, :reg2dp_in_precision]
  port :reg2dp_line_stride => [:u_img, :reg2dp_line_stride]
  port :reg2dp_mean_ax => [:u_img, :reg2dp_mean_ax]
  port :reg2dp_mean_bv => [:u_img, :reg2dp_mean_bv]
  port :reg2dp_mean_format => [:u_img, :reg2dp_mean_format]
  port :reg2dp_mean_gu => [:u_img, :reg2dp_mean_gu]
  port :reg2dp_mean_ry => [:u_img, :reg2dp_mean_ry]
  port :reg2dp_op_en => [:u_img, :reg2dp_op_en]
  port :reg2dp_pad_left => [:u_img, :reg2dp_pad_left]
  port :reg2dp_pad_right => [:u_img, :reg2dp_pad_right]
  port :reg2dp_pixel_format => [:u_img, :reg2dp_pixel_format]
  port :reg2dp_pixel_mapping => [:u_img, :reg2dp_pixel_mapping]
  port :reg2dp_pixel_sign_override => [:u_img, :reg2dp_pixel_sign_override]
  port :reg2dp_pixel_x_offset => [:u_img, :reg2dp_pixel_x_offset]
  port :reg2dp_pixel_y_offset => [:u_img, :reg2dp_pixel_y_offset]
  port :reg2dp_proc_precision => [:u_img, :reg2dp_proc_precision]
  port :reg2dp_rsv_height => [:u_img, :reg2dp_rsv_height]
  port :reg2dp_rsv_per_line => [:u_img, :reg2dp_rsv_per_line]
  port :reg2dp_rsv_per_uv_line => [:u_img, :reg2dp_rsv_per_uv_line]
  port :reg2dp_rsv_y_index => [:u_img, :reg2dp_rsv_y_index]
  port :reg2dp_skip_data_rls => [:u_img, :reg2dp_skip_data_rls]
  port :reg2dp_uv_line_stride => [:u_img, :reg2dp_uv_line_stride]
  port :sc2cdma_dat_pending_req => [:u_img, :sc2cdma_dat_pending_req]
  port :status2dma_free_entries => [:u_img, :status2dma_free_entries]
  port :status2dma_fsm_switch => [:u_img, :status2dma_fsm_switch]
  port :status2dma_valid_slices => [:u_img, :status2dma_valid_slices]
  port :status2dma_wr_idx => [:u_img, :status2dma_wr_idx]
  port [:u_img, :dp2reg_img_rd_latency] => :u_img_dp2reg_img_rd_latency
  port [:u_img, :dp2reg_img_rd_stall] => :u_img_dp2reg_img_rd_stall
  port [:u_img, :img2cvt_dat_wr_addr] => :img2cvt_dat_wr_addr
  port [:u_img, :img2cvt_dat_wr_data] => :img2cvt_dat_wr_data
  port [:u_img, :img2cvt_mn_wr_data] => :img2cvt_mn_wr_data
  port [:u_img, :img2cvt_dat_wr_pad_mask] => :img2cvt_dat_wr_pad_mask
  port [:u_img, :img2cvt_dat_wr_en] => :img2cvt_dat_wr_en
  port [:u_img, :img2cvt_dat_wr_info_pd] => :u_img_img2cvt_dat_wr_info_pd
  port [:u_img, :img2sbuf_p0_wr_en] => :img2sbuf_p0_wr_en
  port [:u_img, :img2sbuf_p0_wr_addr] => :img2sbuf_p0_wr_addr
  port [:u_img, :img2sbuf_p0_wr_data] => :img2sbuf_p0_wr_data
  port [:u_img, :img2sbuf_p0_rd_en] => :img2sbuf_p0_rd_en
  port [:u_img, :img2sbuf_p0_rd_addr] => :img2sbuf_p0_rd_addr
  port :img2sbuf_p0_rd_data => [:u_img, :img2sbuf_p0_rd_data]
  port [:u_img, :img2status_dat_entries] => :u_img_img2status_dat_entries
  port [:u_img, :img2status_dat_slices] => :img2status_dat_slices
  port [:u_img, :img2status_dat_updt] => :img2status_dat_updt
  port [:u_img, :img2status_state] => :u_img_img2status_state
  port [:u_img, :slcg_img_gate_dc] => :slcg_img_gate_dc
  port [:u_img, :slcg_img_gate_wg] => :slcg_img_gate_wg

  instance :u_slcg_img, NvNvdlaCdmaSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_img, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_img, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_img, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_img, :nvdla_core_rstn]
  port :u_slcg_img_slcg_en_src_0 => [:u_slcg_img, :slcg_en_src_0]
  port :slcg_dc_gate_img => [:u_slcg_img, :slcg_en_src_1]
  port :slcg_wg_gate_img => [:u_slcg_img, :slcg_en_src_2]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_img, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_img, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_img

  instance :u_dma_mux, NvNvdlaCdmaDmaMux
  port :nvdla_op_gated_clk_mux => [:u_dma_mux, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dma_mux, :nvdla_core_rstn]
  port :dc_dat2mcif_rd_req_valid => [:u_dma_mux, :dc_dat2mcif_rd_req_valid]
  port [:u_dma_mux, :dc_dat2mcif_rd_req_ready] => :dc_dat2mcif_rd_req_ready
  port :dc_dat2mcif_rd_req_pd => [:u_dma_mux, :dc_dat2mcif_rd_req_pd]
  port :img_dat2mcif_rd_req_valid => [:u_dma_mux, :img_dat2mcif_rd_req_valid]
  port [:u_dma_mux, :img_dat2mcif_rd_req_ready] => :img_dat2mcif_rd_req_ready
  port :img_dat2mcif_rd_req_pd => [:u_dma_mux, :img_dat2mcif_rd_req_pd]
  port [:u_dma_mux, :cdma_dat2mcif_rd_req_valid] => :cdma_dat2mcif_rd_req_valid
  port :cdma_dat2mcif_rd_req_ready => [:u_dma_mux, :cdma_dat2mcif_rd_req_ready]
  port [:u_dma_mux, :cdma_dat2mcif_rd_req_pd] => :cdma_dat2mcif_rd_req_pd
  port :mcif2cdma_dat_rd_rsp_valid => [:u_dma_mux, :mcif2cdma_dat_rd_rsp_valid]
  port [:u_dma_mux, :mcif2cdma_dat_rd_rsp_ready] => :mcif2cdma_dat_rd_rsp_ready
  port :mcif2cdma_dat_rd_rsp_pd => [:u_dma_mux, :mcif2cdma_dat_rd_rsp_pd]
  port [:u_dma_mux, :mcif2dc_dat_rd_rsp_valid] => :mcif2dc_dat_rd_rsp_valid
  port :mcif2dc_dat_rd_rsp_ready => [:u_dma_mux, :mcif2dc_dat_rd_rsp_ready]
  port [:u_dma_mux, :mcif2dc_dat_rd_rsp_pd] => :mcif2dc_dat_rd_rsp_pd
  port [:u_dma_mux, :mcif2img_dat_rd_rsp_valid] => :mcif2img_dat_rd_rsp_valid
  port :mcif2img_dat_rd_rsp_ready => [:u_dma_mux, :mcif2img_dat_rd_rsp_ready]
  port [:u_dma_mux, :mcif2img_dat_rd_rsp_pd] => :mcif2img_dat_rd_rsp_pd

  instance :u_slcg_mux, NvNvdlaCdmaSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_mux, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_mux, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_mux, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_mux, :nvdla_core_rstn]
  port :u_slcg_mux_slcg_en_src_0 => [:u_slcg_mux, :slcg_en_src_0]
  port :u_slcg_mux_slcg_en_src_1 => [:u_slcg_mux, :slcg_en_src_1]
  port :u_slcg_mux_slcg_en_src_2 => [:u_slcg_mux, :slcg_en_src_2]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_mux, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_mux, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_mux

  instance :u_cvt, NvNvdlaCdmaCvt
  port :nvdla_op_gated_clk_cvt => [:u_cvt, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cvt, :nvdla_core_rstn]
  port :dc2cvt_dat_wr_en => [:u_cvt, :dc2cvt_dat_wr_en]
  port :dc2cvt_dat_wr_addr => [:u_cvt, :dc2cvt_dat_wr_addr]
  port :dc2cvt_dat_wr_data => [:u_cvt, :dc2cvt_dat_wr_data]
  port :dc2cvt_dat_wr_info_pd => [:u_cvt, :dc2cvt_dat_wr_info_pd]
  port :img2cvt_dat_wr_en => [:u_cvt, :img2cvt_dat_wr_en]
  port :img2cvt_dat_wr_addr => [:u_cvt, :img2cvt_dat_wr_addr]
  port :img2cvt_dat_wr_data => [:u_cvt, :img2cvt_dat_wr_data]
  port :img2cvt_mn_wr_data => [:u_cvt, :img2cvt_mn_wr_data]
  port :img2cvt_dat_wr_pad_mask => [:u_cvt, :img2cvt_dat_wr_pad_mask]
  port :img2cvt_dat_wr_info_pd => [:u_cvt, :img2cvt_dat_wr_info_pd]
  port [:u_cvt, :cdma2buf_dat_wr_en] => :cdma2buf_dat_wr_en
  port [:u_cvt, :cdma2buf_dat_wr_addr] => :cdma2buf_dat_wr_addr
  port [:u_cvt, :cdma2buf_dat_wr_data] => :cdma2buf_dat_wr_data
  port :nvdla_hls_gated_clk_cvt => [:u_cvt, :nvdla_hls_clk]
  port [:u_cvt, :slcg_hls_en] => :slcg_hls_en
  port :nvdla_core_clk => [:u_cvt, :nvdla_core_ng_clk]
  port :reg2dp_op_en => [:u_cvt, :reg2dp_op_en]
  port :reg2dp_in_precision => [:u_cvt, :reg2dp_in_precision]
  port :reg2dp_proc_precision => [:u_cvt, :reg2dp_proc_precision]
  port :reg2dp_cvt_en => [:u_cvt, :reg2dp_cvt_en]
  port :reg2dp_cvt_truncate => [:u_cvt, :reg2dp_cvt_truncate]
  port :reg2dp_cvt_offset => [:u_cvt, :reg2dp_cvt_offset]
  port :reg2dp_cvt_scale => [:u_cvt, :reg2dp_cvt_scale]
  port :reg2dp_nan_to_zero => [:u_cvt, :reg2dp_nan_to_zero]
  port :reg2dp_pad_value => [:u_cvt, :reg2dp_pad_value]
  port :dp2reg_done => [:u_cvt, :dp2reg_done]
  port [:u_cvt, :dp2reg_nan_data_num] => :u_cvt_dp2reg_nan_data_num
  port [:u_cvt, :dp2reg_inf_data_num] => :u_cvt_dp2reg_inf_data_num
  port [:u_cvt, :dp2reg_dat_flush_done] => :dp2reg_dat_flush_done

  instance :u_slcg_cvt, NvNvdlaCdmaSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_cvt, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_cvt, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_cvt, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_cvt, :nvdla_core_rstn]
  port :u_slcg_cvt_slcg_en_src_0 => [:u_slcg_cvt, :slcg_en_src_0]
  port :u_slcg_cvt_slcg_en_src_1 => [:u_slcg_cvt, :slcg_en_src_1]
  port :u_slcg_cvt_slcg_en_src_2 => [:u_slcg_cvt, :slcg_en_src_2]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_cvt, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_cvt, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_cvt

  instance :u_slcg_hls, NvNvdlaCdmaSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_hls, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_hls, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_hls, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_hls, :nvdla_core_rstn]
  port :u_slcg_hls_slcg_en_src_0 => [:u_slcg_hls, :slcg_en_src_0]
  port :slcg_hls_en => [:u_slcg_hls, :slcg_en_src_1]
  port :u_slcg_hls_slcg_en_src_2 => [:u_slcg_hls, :slcg_en_src_2]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_hls, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_hls, :nvdla_core_gated_clk] => :nvdla_hls_gated_clk_cvt

  instance :u_shared_buffer, NvNvdlaCdmaSharedBuffer
  port :nvdla_op_gated_clk_buffer => [:u_shared_buffer, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_shared_buffer, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_shared_buffer, :pwrbus_ram_pd]
  port :dc2sbuf_p0_wr_en => [:u_shared_buffer, :dc2sbuf_p0_wr_en]
  port :dc2sbuf_p0_wr_addr => [:u_shared_buffer, :dc2sbuf_p0_wr_addr]
  port :dc2sbuf_p0_wr_data => [:u_shared_buffer, :dc2sbuf_p0_wr_data]
  port :u_shared_buffer_dc2sbuf_p1_wr_en => [:u_shared_buffer, :dc2sbuf_p1_wr_en]
  port :u_shared_buffer_dc2sbuf_p1_wr_addr => [:u_shared_buffer, :dc2sbuf_p1_wr_addr]
  port :u_shared_buffer_dc2sbuf_p1_wr_data => [:u_shared_buffer, :dc2sbuf_p1_wr_data]
  port :img2sbuf_p0_wr_en => [:u_shared_buffer, :img2sbuf_p0_wr_en]
  port :img2sbuf_p0_wr_addr => [:u_shared_buffer, :img2sbuf_p0_wr_addr]
  port :img2sbuf_p0_wr_data => [:u_shared_buffer, :img2sbuf_p0_wr_data]
  port :img2sbuf_p1_wr_en => [:u_shared_buffer, :img2sbuf_p1_wr_en]
  port :img2sbuf_p1_wr_addr => [:u_shared_buffer, :img2sbuf_p1_wr_addr]
  port :img2sbuf_p1_wr_data => [:u_shared_buffer, :img2sbuf_p1_wr_data]
  port :dc2sbuf_p0_rd_en => [:u_shared_buffer, :dc2sbuf_p0_rd_en]
  port :dc2sbuf_p0_rd_addr => [:u_shared_buffer, :dc2sbuf_p0_rd_addr]
  port [:u_shared_buffer, :dc2sbuf_p0_rd_data] => :dc2sbuf_p0_rd_data
  port :u_shared_buffer_dc2sbuf_p1_rd_en => [:u_shared_buffer, :dc2sbuf_p1_rd_en]
  port :u_shared_buffer_dc2sbuf_p1_rd_addr => [:u_shared_buffer, :dc2sbuf_p1_rd_addr]
  port :img2sbuf_p0_rd_en => [:u_shared_buffer, :img2sbuf_p0_rd_en]
  port :img2sbuf_p0_rd_addr => [:u_shared_buffer, :img2sbuf_p0_rd_addr]
  port [:u_shared_buffer, :img2sbuf_p0_rd_data] => :img2sbuf_p0_rd_data
  port :img2sbuf_p1_rd_en => [:u_shared_buffer, :img2sbuf_p1_rd_en]
  port :img2sbuf_p1_rd_addr => [:u_shared_buffer, :img2sbuf_p1_rd_addr]

  instance :u_slcg_buffer, NvNvdlaCdmaSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_buffer, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_buffer, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_buffer, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_buffer, :nvdla_core_rstn]
  port :u_slcg_buffer_slcg_en_src_0 => [:u_slcg_buffer, :slcg_en_src_0]
  port :u_slcg_buffer_slcg_en_src_1 => [:u_slcg_buffer, :slcg_en_src_1]
  port :u_slcg_buffer_slcg_en_src_2 => [:u_slcg_buffer, :slcg_en_src_2]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_buffer, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_buffer, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_buffer

  instance :u_status, NvNvdlaCdmaStatus
  port :nvdla_core_clk => [:u_status, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_status, :nvdla_core_rstn]
  port :dc2status_dat_entries => [:u_status, :dc2status_dat_entries]
  port :dc2status_dat_slices => [:u_status, :dc2status_dat_slices]
  port :dc2status_dat_updt => [:u_status, :dc2status_dat_updt]
  port :dc2status_state => [:u_status, :dc2status_state]
  port :dp2reg_consumer => [:u_status, :dp2reg_consumer]
  port :img2status_dat_entries => [:u_status, :img2status_dat_entries]
  port :img2status_dat_slices => [:u_status, :img2status_dat_slices]
  port :img2status_dat_updt => [:u_status, :img2status_dat_updt]
  port :img2status_state => [:u_status, :img2status_state]
  port :reg2dp_data_bank => [:u_status, :reg2dp_data_bank]
  port :reg2dp_op_en => [:u_status, :reg2dp_op_en]
  port :sc2cdma_dat_entries => [:u_status, :sc2cdma_dat_entries]
  port :sc2cdma_dat_pending_req => [:u_status, :sc2cdma_dat_pending_req]
  port :sc2cdma_dat_slices => [:u_status, :sc2cdma_dat_slices]
  port :sc2cdma_dat_updt => [:u_status, :sc2cdma_dat_updt]
  port :wt2status_state => [:u_status, :wt2status_state]
  port [:u_status, :cdma2sc_dat_entries] => :cdma2sc_dat_entries
  port [:u_status, :cdma2sc_dat_pending_ack] => :cdma2sc_dat_pending_ack
  port [:u_status, :cdma2sc_dat_slices] => :cdma2sc_dat_slices
  port [:u_status, :cdma2sc_dat_updt] => :cdma2sc_dat_updt
  port [:u_status, :cdma_dat2glb_done_intr_pd] => :u_status_cdma_dat2glb_done_intr_pd
  port [:u_status, :cdma_wt2glb_done_intr_pd] => :u_status_cdma_wt2glb_done_intr_pd
  port [:u_status, :dp2reg_done] => :dp2reg_done
  port [:u_status, :status2dma_free_entries] => :status2dma_free_entries
  port [:u_status, :status2dma_fsm_switch] => :status2dma_fsm_switch
  port [:u_status, :status2dma_valid_slices] => :status2dma_valid_slices
  port [:u_status, :status2dma_wr_idx] => :status2dma_wr_idx

  behavior do
    cdma2sc_wmb_entries <= cdma2sc_wmb_entries_f[8..0]
    slcg_wg_gate_dc <= lit(1, width: 1)
    slcg_wg_gate_img <= lit(1, width: 1)
    dp2reg_wg_rd_latency <= lit(0, width: 32)
    dp2reg_wg_rd_stall <= lit(0, width: 32)
    img2sbuf_p1_wr_en <= lit(0, width: 1)
    img2sbuf_p1_wr_addr <= lit(0, width: 8)
    img2sbuf_p1_wr_data <= lit(0, width: 64)
    img2sbuf_p1_rd_en <= lit(0, width: 1)
    img2sbuf_p1_rd_addr <= lit(0, width: 8)
    cdma2csb_resp_pd <= u_regfile_cdma2csb_resp_pd
    reg2dp_arb_weight <= u_regfile_reg2dp_arb_weight
    reg2dp_arb_wmb <= u_regfile_reg2dp_arb_wmb
    reg2dp_batch_stride <= u_regfile_reg2dp_batch_stride
    reg2dp_batches <= u_regfile_reg2dp_batches
    reg2dp_byte_per_kernel <= u_regfile_reg2dp_byte_per_kernel
    reg2dp_conv_x_stride <= u_regfile_reg2dp_conv_x_stride
    reg2dp_conv_y_stride <= u_regfile_reg2dp_conv_y_stride
    reg2dp_cvt_offset <= u_regfile_reg2dp_cvt_offset
    reg2dp_cvt_scale <= u_regfile_reg2dp_cvt_scale
    reg2dp_cvt_truncate <= u_regfile_reg2dp_cvt_truncate
    reg2dp_cya <= u_regfile_reg2dp_cya
    reg2dp_data_bank <= u_regfile_reg2dp_data_bank
    reg2dp_datain_addr_high_0 <= u_regfile_reg2dp_datain_addr_high_0
    reg2dp_datain_addr_high_1 <= u_regfile_reg2dp_datain_addr_high_1
    reg2dp_datain_addr_low_0 <= u_regfile_reg2dp_datain_addr_low_0
    reg2dp_datain_addr_low_1 <= u_regfile_reg2dp_datain_addr_low_1
    reg2dp_datain_channel <= u_regfile_reg2dp_datain_channel
    reg2dp_datain_height <= u_regfile_reg2dp_datain_height
    reg2dp_datain_height_ext <= u_regfile_reg2dp_datain_height_ext
    reg2dp_datain_width <= u_regfile_reg2dp_datain_width
    reg2dp_datain_width_ext <= u_regfile_reg2dp_datain_width_ext
    reg2dp_entries <= u_regfile_reg2dp_entries
    reg2dp_grains <= u_regfile_reg2dp_grains
    reg2dp_in_precision <= u_regfile_reg2dp_in_precision
    reg2dp_line_stride <= u_regfile_reg2dp_line_stride
    reg2dp_mean_ax <= u_regfile_reg2dp_mean_ax
    reg2dp_mean_bv <= u_regfile_reg2dp_mean_bv
    reg2dp_mean_gu <= u_regfile_reg2dp_mean_gu
    reg2dp_mean_ry <= u_regfile_reg2dp_mean_ry
    reg2dp_pad_bottom <= u_regfile_reg2dp_pad_bottom
    reg2dp_pad_left <= u_regfile_reg2dp_pad_left
    reg2dp_pad_right <= u_regfile_reg2dp_pad_right
    reg2dp_pad_top <= u_regfile_reg2dp_pad_top
    reg2dp_pad_value <= u_regfile_reg2dp_pad_value
    reg2dp_pixel_format <= u_regfile_reg2dp_pixel_format
    reg2dp_pixel_x_offset <= u_regfile_reg2dp_pixel_x_offset
    reg2dp_pixel_y_offset <= u_regfile_reg2dp_pixel_y_offset
    reg2dp_proc_precision <= u_regfile_reg2dp_proc_precision
    reg2dp_rsv_height <= u_regfile_reg2dp_rsv_height
    reg2dp_rsv_per_line <= u_regfile_reg2dp_rsv_per_line
    reg2dp_rsv_per_uv_line <= u_regfile_reg2dp_rsv_per_uv_line
    reg2dp_rsv_y_index <= u_regfile_reg2dp_rsv_y_index
    reg2dp_surf_stride <= u_regfile_reg2dp_surf_stride
    reg2dp_uv_line_stride <= u_regfile_reg2dp_uv_line_stride
    reg2dp_weight_addr_high <= u_regfile_reg2dp_weight_addr_high
    reg2dp_weight_addr_low <= u_regfile_reg2dp_weight_addr_low
    reg2dp_weight_bank <= u_regfile_reg2dp_weight_bank
    reg2dp_weight_bytes <= u_regfile_reg2dp_weight_bytes
    reg2dp_weight_kernel <= u_regfile_reg2dp_weight_kernel
    reg2dp_wgs_addr_high <= u_regfile_reg2dp_wgs_addr_high
    reg2dp_wgs_addr_low <= u_regfile_reg2dp_wgs_addr_low
    reg2dp_wmb_addr_high <= u_regfile_reg2dp_wmb_addr_high
    reg2dp_wmb_addr_low <= u_regfile_reg2dp_wmb_addr_low
    reg2dp_wmb_bytes <= u_regfile_reg2dp_wmb_bytes
    slcg_op_en <= u_regfile_slcg_op_en
    u_wt_reg2dp_weight_addr_low <= reg2dp_weight_addr_low[31..3]
    u_wt_reg2dp_wgs_addr_low <= reg2dp_wgs_addr_low[31..3]
    u_wt_reg2dp_wmb_addr_low <= reg2dp_wmb_addr_low[31..3]
    dp2reg_inf_weight_num <= u_wt_dp2reg_inf_weight_num
    dp2reg_nan_weight_num <= u_wt_dp2reg_nan_weight_num
    dp2reg_wt_rd_latency <= u_wt_dp2reg_wt_rd_latency
    dp2reg_wt_rd_stall <= u_wt_dp2reg_wt_rd_stall
    wt2status_state <= u_wt_wt2status_state
    u_slcg_wt_slcg_en_src_0 <= slcg_op_en[0]
    u_slcg_wt_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_wt_slcg_en_src_2 <= lit(1, width: 1)
    dc2cvt_dat_wr_info_pd <= u_dc_dc2cvt_dat_wr_info_pd
    dc2status_state <= u_dc_dc2status_state
    u_dc_reg2dp_datain_addr_low_0 <= reg2dp_datain_addr_low_0[31..3]
    u_dc_reg2dp_line_stride <= reg2dp_line_stride[31..3]
    u_dc_reg2dp_surf_stride <= reg2dp_surf_stride[31..3]
    u_dc_reg2dp_batch_stride <= reg2dp_batch_stride[31..3]
    u_dc_reg2dp_entries <= cat(lit(0, width: 3), reg2dp_entries)
    dp2reg_dc_rd_stall <= u_dc_dp2reg_dc_rd_stall
    dp2reg_dc_rd_latency <= u_dc_dp2reg_dc_rd_latency
    u_slcg_dc_slcg_en_src_0 <= slcg_op_en[1]
    dp2reg_img_rd_latency <= u_img_dp2reg_img_rd_latency
    dp2reg_img_rd_stall <= u_img_dp2reg_img_rd_stall
    img2cvt_dat_wr_info_pd <= u_img_img2cvt_dat_wr_info_pd
    img2status_dat_entries <= u_img_img2status_dat_entries
    img2status_state <= u_img_img2status_state
    u_slcg_img_slcg_en_src_0 <= slcg_op_en[3]
    u_slcg_mux_slcg_en_src_0 <= slcg_op_en[4]
    u_slcg_mux_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_mux_slcg_en_src_2 <= lit(1, width: 1)
    dp2reg_nan_data_num <= u_cvt_dp2reg_nan_data_num
    dp2reg_inf_data_num <= u_cvt_dp2reg_inf_data_num
    u_slcg_cvt_slcg_en_src_0 <= slcg_op_en[5]
    u_slcg_cvt_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_cvt_slcg_en_src_2 <= lit(1, width: 1)
    u_slcg_hls_slcg_en_src_0 <= slcg_op_en[6]
    u_slcg_hls_slcg_en_src_2 <= lit(1, width: 1)
    u_shared_buffer_dc2sbuf_p1_wr_en <= lit(0, width: 1)
    u_shared_buffer_dc2sbuf_p1_wr_addr <= lit(0, width: 8)
    u_shared_buffer_dc2sbuf_p1_wr_data <= lit(0, width: 64)
    u_shared_buffer_dc2sbuf_p1_rd_en <= lit(0, width: 1)
    u_shared_buffer_dc2sbuf_p1_rd_addr <= lit(0, width: 8)
    u_slcg_buffer_slcg_en_src_0 <= slcg_op_en[7]
    u_slcg_buffer_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_buffer_slcg_en_src_2 <= lit(1, width: 1)
    cdma_dat2glb_done_intr_pd <= u_status_cdma_dat2glb_done_intr_pd
    cdma_wt2glb_done_intr_pd <= u_status_cdma_wt2glb_done_intr_pd
  end
end
