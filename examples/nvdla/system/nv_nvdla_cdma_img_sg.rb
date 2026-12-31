# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_IMG_sg.v:2 (fixed configuration)
class NvNvdlaCdmaImgSg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_IMG_sg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :img2status_dat_entries, width: 15
  input :img2status_dat_updt
  input :img_dat2mcif_rd_req_ready
  input :is_running
  input :layer_st
  input :mcif2img_dat_rd_rsp_pd, width: 65
  input :mcif2img_dat_rd_rsp_valid
  input :pixel_order, width: 11
  input :pixel_planar
  input :pixel_planar0_bundle_limit, width: 4
  input :pixel_planar0_bundle_limit_1st, width: 4
  input :pixel_planar0_byte_sft, width: 3
  input :pixel_planar0_lp_burst, width: 4
  input :pixel_planar0_lp_vld
  input :pixel_planar0_rp_burst, width: 4
  input :pixel_planar0_rp_vld
  input :pixel_planar0_width_burst, width: 14
  input :pixel_planar1_bundle_limit, width: 5
  input :pixel_planar1_bundle_limit_1st, width: 5
  input :pixel_planar1_byte_sft, width: 3
  input :pixel_planar1_lp_burst, width: 3
  input :pixel_planar1_lp_vld
  input :pixel_planar1_rp_burst, width: 3
  input :pixel_planar1_rp_vld
  input :pixel_planar1_width_burst, width: 14
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_datain_addr_high_0, width: 32
  input :reg2dp_datain_addr_high_1, width: 32
  input :reg2dp_datain_addr_low_0, width: 32
  input :reg2dp_datain_addr_low_1, width: 32
  input :reg2dp_datain_height, width: 13
  input :reg2dp_datain_ram_type
  input :reg2dp_dma_en
  input :reg2dp_entries, width: 14
  input :reg2dp_line_stride, width: 32
  input :reg2dp_mean_format
  input :reg2dp_op_en
  input :reg2dp_pixel_y_offset, width: 3
  input :reg2dp_uv_line_stride, width: 32
  input :sg2pack_img_prdy
  input :status2dma_free_entries, width: 15
  input :status2dma_fsm_switch
  output :dp2reg_img_rd_latency, width: 32
  output :dp2reg_img_rd_stall, width: 32
  output :img2sbuf_p0_wr_addr, width: 8
  output :img2sbuf_p0_wr_data, width: 64
  output :img2sbuf_p0_wr_en
  output :img_dat2mcif_rd_req_pd, width: 47
  output :img_dat2mcif_rd_req_valid
  output :mcif2img_dat_rd_rsp_ready
  output :sg2pack_data_entries, width: 15
  output :sg2pack_entry_end, width: 15
  output :sg2pack_entry_mid, width: 15
  output :sg2pack_entry_st, width: 15
  output :sg2pack_height_total, width: 13
  output :sg2pack_img_pd, width: 11
  output :sg2pack_img_pvld
  output :sg2pack_mn_enable
  output :sg2pack_sub_h_end, width: 4
  output :sg2pack_sub_h_mid, width: 4
  output :sg2pack_sub_h_st, width: 4
  output :sg_is_done

  wire :data_entries, width: 15
  wire :data_height, width: 14
  wire :dma_rsp_size_cnt, width: 5
  wire :height_cnt_total, width: 13
  wire :img_entry_onfly, width: 15
  wire :img_rd_latency_cen
  wire :img_rd_latency_clr
  wire :img_rd_latency_dec
  wire :img_rd_latency_inc
  wire :img_rd_stall_cen
  wire :img_rd_stall_clr
  wire :img_rd_stall_inc
  wire :is_cbuf_ready
  wire :is_running_d1
  wire :ltc_1_adv
  wire :ltc_1_cnt_cur, width: 9
  wire :ltc_1_cnt_dec, width: 11
  wire :ltc_1_cnt_ext, width: 11
  wire :ltc_1_cnt_inc, width: 11
  wire :ltc_1_cnt_mod, width: 11
  wire :ltc_1_cnt_new, width: 11
  wire :ltc_1_cnt_nxt, width: 11
  wire :ltc_2_adv
  wire :ltc_2_cnt_cur, width: 32
  wire :ltc_2_cnt_dec, width: 34
  wire :ltc_2_cnt_ext, width: 34
  wire :ltc_2_cnt_inc, width: 34
  wire :ltc_2_cnt_mod, width: 34
  wire :ltc_2_cnt_new, width: 34
  wire :ltc_2_cnt_nxt, width: 34
  wire :mn_enable_d1
  wire :pre_entry_end_d1, width: 15
  wire :pre_entry_mid_d1, width: 15
  wire :pre_entry_st_d1, width: 15
  wire :req_addr_d1, width: 64
  wire :req_bundle_end_d1
  wire :req_end_d1
  wire :req_grant_end_d1
  wire :req_height_cnt, width: 13
  wire :req_img_p0_addr_base, width: 64
  wire :req_img_p0_bundle_cnt, width: 4
  wire :req_img_p0_burst_cnt, width: 14
  wire :req_img_p0_burst_offset, width: 29
  wire :req_img_p0_line_offset, width: 32
  wire :req_img_p0_sec_cnt, width: 2
  wire :req_img_p1_addr_base, width: 64
  wire :req_img_p1_bundle_cnt, width: 5
  wire :req_img_p1_burst_cnt, width: 14
  wire :req_img_p1_burst_offset, width: 29
  wire :req_img_p1_line_offset, width: 32
  wire :req_img_p1_sec_cnt, width: 2
  wire :req_img_planar_cnt
  wire :req_is_done
  wire :req_is_dummy_d1
  wire :req_line_end_d1
  wire :req_line_st_d1
  wire :req_planar_d1
  wire :req_size_d1, width: 5
  wire :req_size_out_d1, width: 5
  wire :req_valid
  wire :req_valid_d1
  wire :rsp_img_1st_burst
  wire :rsp_img_bundle_done_d1
  wire :rsp_img_bundle_end
  wire :rsp_img_c0l0, width: 64
  wire :rsp_img_c1l0, width: 64
  wire :rsp_img_end
  wire :rsp_img_is_done
  wire :rsp_img_layer_end_d1
  wire :rsp_img_line_end
  wire :rsp_img_line_end_d1
  wire :rsp_img_line_st
  wire :rsp_img_p0_addr_d1, width: 8
  wire :rsp_img_p0_burst_cnt, width: 4
  wire :rsp_img_p0_burst_size_d1, width: 4
  wire :rsp_img_p0_data, width: 64
  wire :rsp_img_p0_data_d1, width: 64
  wire :rsp_img_p0_planar0_idx, width: 7
  wire :rsp_img_p0_planar1_idx, width: 7
  wire :rsp_img_p0_vld
  wire :rsp_img_p0_vld_d1
  wire :rsp_img_p1_addr_d1, width: 8
  wire :rsp_img_p1_burst_cnt, width: 5
  wire :rsp_img_p1_burst_size_d1, width: 5
  wire :rsp_img_p1_data, width: 64
  wire :rsp_img_p1_data_d1, width: 64
  wire :rsp_img_p1_planar0_idx, width: 7
  wire :rsp_img_p1_planar1_idx, width: 7
  wire :rsp_img_p1_vld
  wire :rsp_img_p1_vld_d1
  wire :rsp_img_planar
  wire :rsp_img_req_end
  wire :rsp_img_vld
  wire :rsp_img_w_burst_size, width: 5
  wire :stl_adv
  wire :stl_cnt_cur, width: 32
  wire :stl_cnt_dec, width: 34
  wire :stl_cnt_ext, width: 34
  wire :stl_cnt_inc, width: 34
  wire :stl_cnt_mod, width: 34
  wire :stl_cnt_new, width: 34
  wire :stl_cnt_nxt, width: 34
  wire :cur_required_entry, width: 15
  wire :data_entries_w, width: 15
  wire :data_height_w, width: 14
  wire :dma_blocking
  wire :dma_rd_req_addr, width: 64
  wire :dma_rd_req_pd, width: 47
  wire :dma_rd_req_rdy
  wire :dma_rd_req_size, width: 15
  wire :dma_rd_req_type
  wire :dma_rd_req_vld
  wire :dma_rd_rsp_data, width: 64
  wire :dma_rd_rsp_mask
  wire :dma_rd_rsp_pd, width: 65
  wire :dma_rd_rsp_rdy
  wire :dma_rd_rsp_vld
  wire :dma_req_fifo_data, width: 11
  wire :dma_req_fifo_ready
  wire :dma_req_fifo_req
  wire :dma_rsp_blocking
  wire :dma_rsp_bundle_end
  wire :dma_rsp_dummy
  wire :dma_rsp_end
  wire :dma_rsp_fifo_data, width: 11
  wire :dma_rsp_fifo_ready
  wire :dma_rsp_fifo_req
  wire :dma_rsp_line_end
  wire :dma_rsp_line_st
  wire :dma_rsp_mask, width: 2
  wire :dma_rsp_planar
  wire :dma_rsp_size, width: 5
  wire :dma_rsp_size_cnt_inc, width: 5
  wire :dma_rsp_size_cnt_w, width: 5
  wire :dma_rsp_vld
  wire :dma_rsp_w_burst_size, width: 5
  wire :dp2reg_img_rd_stall_dec
  wire :img_entry_onfly_add, width: 15
  wire :img_entry_onfly_en
  wire :img_entry_onfly_sub, width: 15
  wire :img_entry_onfly_w, width: 15
  wire :is_1st_height
  wire :is_cbuf_enough
  wire :is_cbuf_ready_w
  wire :is_first_running
  wire :is_img_1st_burst
  wire :is_img_bundle_end
  wire :is_img_dummy
  wire :is_img_last_burst
  wire :is_img_last_planar
  wire :is_last_height
  wire :is_last_req
  wire :is_p0_1st_burst
  wire :is_p0_bundle_end
  wire :is_p0_cur_sec_end
  wire :is_p0_last_burst
  wire :is_p0_req_real
  wire :is_p1_1st_burst
  wire :is_p1_bundle_end
  wire :is_p1_cur_sec_end
  wire :is_p1_last_burst
  wire :is_p1_req_real
  wire :ltc_1_dec
  wire :ltc_1_inc
  wire :ltc_2_dec
  wire :ltc_2_inc
  wire :mn_enable
  wire :mon_data_entries_w
  wire :mon_dma_rsp_size_cnt_inc
  wire :mon_img_entry_onfly_w
  wire :mon_pre_entry_end_w, width: 4
  wire :mon_pre_entry_st_w, width: 4
  wire :mon_req_height_cnt_inc
  wire :mon_req_img_p0_addr
  wire :mon_req_img_p0_bundle_cnt_w
  wire :mon_req_img_p0_burst_offset_w
  wire :mon_req_img_p0_line_offset_w
  wire :mon_req_img_p0_sec_cnt_w
  wire :mon_req_img_p1_addr
  wire :mon_req_img_p1_bundle_cnt_w
  wire :mon_req_img_p1_burst_offset_w
  wire :mon_req_img_p1_line_offset_w
  wire :mon_req_img_p1_sec_cnt_w
  wire :mon_req_size_out
  wire :mon_rsp_img_p0_burst_cnt_inc
  wire :mon_rsp_img_p0_data_d1_w, width: 64
  wire :mon_rsp_img_p1_burst_cnt_inc
  wire :mon_rsp_img_p1_data_d1_w, width: 64
  wire :mon_total_required_entry
  wire :outs_dp2reg_img_rd_latency, width: 9
  wire :planar1_enable
  wire :pre_entry_end_w, width: 15
  wire :pre_entry_st_w, width: 15
  wire :pre_sub_h_end_d1, width: 4
  wire :pre_sub_h_mid_d1, width: 4
  wire :pre_sub_h_st_d1, width: 4
  wire :rd_req_rdyi
  wire :req_addr, width: 64
  wire :req_adv
  wire :req_bundle_end
  wire :req_grant_end
  wire :req_height_cnt_inc, width: 13
  wire :req_height_cnt_w, width: 13
  wire :req_height_en
  wire :req_img_burst_size, width: 5
  wire :req_img_p0_addr, width: 64
  wire :req_img_p0_addr_base_w, width: 64
  wire :req_img_p0_bundle_cnt_w, width: 4
  wire :req_img_p0_burst_cnt_dec, width: 15
  wire :req_img_p0_burst_cnt_w, width: 14
  wire :req_img_p0_burst_en
  wire :req_img_p0_burst_offset_en
  wire :req_img_p0_burst_offset_w, width: 29
  wire :req_img_p0_burst_size, width: 4
  wire :req_img_p0_cur_burst, width: 4
  wire :req_img_p0_line_offset_w, width: 32
  wire :req_img_p0_sec_cnt_w, width: 2
  wire :req_img_p0_sec_en
  wire :req_img_p1_addr, width: 64
  wire :req_img_p1_addr_base_w, width: 64
  wire :req_img_p1_bundle_cnt_w, width: 5
  wire :req_img_p1_burst_cnt_dec, width: 15
  wire :req_img_p1_burst_cnt_w, width: 14
  wire :req_img_p1_burst_en
  wire :req_img_p1_burst_offset_en
  wire :req_img_p1_burst_offset_w, width: 29
  wire :req_img_p1_burst_size, width: 5
  wire :req_img_p1_cur_burst, width: 5
  wire :req_img_p1_line_offset_w, width: 32
  wire :req_img_p1_sec_cnt_w, width: 2
  wire :req_img_p1_sec_en
  wire :req_img_planar_cnt_w
  wire :req_img_planar_en
  wire :req_img_reg_en
  wire :req_is_done_w
  wire :req_is_dummy
  wire :req_line_end
  wire :req_line_st
  wire :req_ready_d1
  wire :req_reg_en
  wire :req_size, width: 5
  wire :req_size_out, width: 5
  wire :req_valid_d1_w
  wire :req_valid_w
  wire :rsp_dat, width: 64
  wire :rsp_img_1st_burst_w
  wire :rsp_img_bundle_done
  wire :rsp_img_c0l0_wr_en
  wire :rsp_img_c1l0_wr_en
  wire :rsp_img_data_sw_o0, width: 64
  wire :rsp_img_data_sw_o1, width: 64
  wire :rsp_img_data_sw_o3, width: 64
  wire :rsp_img_data_sw_o5, width: 64
  wire :rsp_img_data_sw_o9, width: 64
  wire :rsp_img_is_done_w
  wire :rsp_img_l0_data, width: 64
  wire :rsp_img_p0_addr, width: 8
  wire :rsp_img_p0_burst_cnt_en
  wire :rsp_img_p0_burst_cnt_inc, width: 4
  wire :rsp_img_p0_burst_cnt_w, width: 4
  wire :rsp_img_p0_burst_size_en
  wire :rsp_img_p0_burst_size_w, width: 4
  wire :rsp_img_p0_cache_data, width: 64
  wire :rsp_img_p1_cache_data, width: 64
  wire :rsp_img_p0_data_d1_w, width: 64
  wire :rsp_img_p0_data_atmm1, width: 64
  wire :rsp_img_p0_data_atmm0, width: 64
  wire :rsp_img_p0_data_w, width: 64
  wire :rsp_img_p0_planar0_en
  wire :rsp_img_p0_planar0_idx_inc, width: 8
  wire :rsp_img_p0_planar0_idx_w, width: 7
  wire :rsp_img_p0_planar1_en
  wire :rsp_img_p0_planar1_idx_inc, width: 8
  wire :rsp_img_p0_planar1_idx_w, width: 7
  wire :rsp_img_p0_vld_d1_w
  wire :rsp_img_p0_vld_w
  wire :rsp_img_p1_addr, width: 8
  wire :rsp_img_p1_burst_cnt_en
  wire :rsp_img_p1_burst_cnt_inc, width: 5
  wire :rsp_img_p1_burst_cnt_w, width: 5
  wire :rsp_img_p1_burst_size_en
  wire :rsp_img_p1_burst_size_w, width: 5
  wire :rsp_img_p1_data_d1_w, width: 64
  wire :rsp_img_p1_data_w, width: 64
  wire :rsp_img_p1_planar0_en
  wire :rsp_img_p1_planar0_idx_inc, width: 8
  wire :rsp_img_p1_planar0_idx_w, width: 7
  wire :rsp_img_p1_planar1_en
  wire :rsp_img_p1_planar1_idx_inc, width: 8
  wire :rsp_img_p1_planar1_idx_w, width: 7
  wire :rsp_img_p1_vld_d1_w
  wire :rsp_img_p1_vld_w
  wire :rsp_img_planar_idx_add, width: 3
  wire :rsp_img_sel, width: 11
  wire :rsp_img_sft, width: 3
  wire :rsp_img_vld_w
  wire :sg2pack_img_layer_end
  wire :sg2pack_img_line_end
  wire :sg2pack_img_p0_burst, width: 4
  wire :sg2pack_img_p1_burst, width: 5
  wire :sg2pack_pop_data, width: 11
  wire :sg2pack_pop_ready
  wire :sg2pack_pop_req
  wire :sg2pack_push_data, width: 11
  wire :sg2pack_push_ready
  wire :sg2pack_push_req
  wire :sg_is_done_w
  wire :sub_h_end_limit, width: 4
  wire :sub_h_end_sel
  wire :sub_h_end_w, width: 4
  wire :sub_h_mid_w, width: 4
  wire :sub_h_st_limit, width: 4
  wire :sub_h_st_sel
  wire :sub_h_st_w, width: 4
  wire :total_required_entry, width: 15
  wire :u_NV_NVDLA_CDMA_IMG_fifo_rd_data, width: 11
  wire :u_NV_NVDLA_CDMA_IMG_sg2pack_fifo_rd_data, width: 11
  wire :dma_rd_req_pd_31_0, width: 32
  wire :dma_rsp_mask_0_0
  wire :rsp_img_sel_0_0
  wire :rsp_img_sel_1_1
  wire :rsp_img_sel_2_2
  wire :rsp_img_sel_3_3
  wire :rsp_img_sel_4_4
  wire :rsp_img_sel_5_5
  wire :rsp_img_sel_6_6
  wire :rsp_img_sel_7_7
  wire :rsp_img_sel_8_8
  wire :rsp_img_sel_9_9
  wire :rsp_img_sel_10_10

  instance :NV_NVDLA_PDP_RDMA_rdreq, NvNvdlaDmaifRdreq
  port :nvdla_core_clk => [:NV_NVDLA_PDP_RDMA_rdreq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_PDP_RDMA_rdreq, :nvdla_core_rstn]
  port :reg2dp_datain_ram_type => [:NV_NVDLA_PDP_RDMA_rdreq, :reg2dp_src_ram_type]
  port [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_pd] => :img_dat2mcif_rd_req_pd
  port [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_valid] => :img_dat2mcif_rd_req_valid
  port :img_dat2mcif_rd_req_ready => [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_ready]
  port :dma_rd_req_pd => [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_pd]
  port :dma_rd_req_vld => [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_vld]
  port [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_rdy] => :dma_rd_req_rdy

  instance :NV_NVDLA_PDP_RDMA_rdrsp, NvNvdlaDmaifRdrsp
  port :nvdla_core_clk => [:NV_NVDLA_PDP_RDMA_rdrsp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_PDP_RDMA_rdrsp, :nvdla_core_rstn]
  port :mcif2img_dat_rd_rsp_pd => [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_pd]
  port :mcif2img_dat_rd_rsp_valid => [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_valid]
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_ready] => :mcif2img_dat_rd_rsp_ready
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_pd] => :dma_rd_rsp_pd
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_pvld] => :dma_rd_rsp_vld
  port :dma_rd_rsp_rdy => [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_prdy]

  instance :u_NV_NVDLA_CDMA_IMG_fifo, NvNvdlaCdmaImgFifo
  port :nvdla_core_clk => [:u_NV_NVDLA_CDMA_IMG_fifo, :clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDMA_IMG_fifo, :reset_]
  port [:u_NV_NVDLA_CDMA_IMG_fifo, :wr_ready] => :dma_req_fifo_ready
  port :dma_req_fifo_req => [:u_NV_NVDLA_CDMA_IMG_fifo, :wr_req]
  port :dma_req_fifo_data => [:u_NV_NVDLA_CDMA_IMG_fifo, :wr_data]
  port :dma_rsp_fifo_ready => [:u_NV_NVDLA_CDMA_IMG_fifo, :rd_ready]
  port [:u_NV_NVDLA_CDMA_IMG_fifo, :rd_req] => :dma_rsp_fifo_req
  port [:u_NV_NVDLA_CDMA_IMG_fifo, :rd_data] => :u_NV_NVDLA_CDMA_IMG_fifo_rd_data
  port :pwrbus_ram_pd => [:u_NV_NVDLA_CDMA_IMG_fifo, :pwrbus_ram_pd]

  instance :u_NV_NVDLA_CDMA_IMG_sg2pack_fifo, NvNvdlaCdmaImgSg2packFifo
  port :nvdla_core_clk => [:u_NV_NVDLA_CDMA_IMG_sg2pack_fifo, :clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_CDMA_IMG_sg2pack_fifo, :reset_]
  port [:u_NV_NVDLA_CDMA_IMG_sg2pack_fifo, :wr_ready] => :sg2pack_push_ready
  port :sg2pack_push_req => [:u_NV_NVDLA_CDMA_IMG_sg2pack_fifo, :wr_req]
  port :sg2pack_push_data => [:u_NV_NVDLA_CDMA_IMG_sg2pack_fifo, :wr_data]
  port :sg2pack_pop_ready => [:u_NV_NVDLA_CDMA_IMG_sg2pack_fifo, :rd_ready]
  port [:u_NV_NVDLA_CDMA_IMG_sg2pack_fifo, :rd_req] => :sg2pack_pop_req
  port [:u_NV_NVDLA_CDMA_IMG_sg2pack_fifo, :rd_data] => :u_NV_NVDLA_CDMA_IMG_sg2pack_fifo_rd_data
  port :pwrbus_ram_pd => [:u_NV_NVDLA_CDMA_IMG_sg2pack_fifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_running_d1: 0 } do
    is_running_d1 <= is_running
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mn_enable_d1: 0 } do
    mn_enable_d1 <= case_expr(layer_st, {
      1 => mn_enable,
      0 => mn_enable_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_height: 0 } do
    data_height <= case_expr(layer_st, {
      1 => data_height_w,
      0 => data_height
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { height_cnt_total: 0 } do
    height_cnt_total <= case_expr(layer_st, {
      1 => reg2dp_datain_height,
      0 => height_cnt_total
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_entries: 0 } do
    data_entries <= case_expr(layer_st, {
      1 => data_entries_w,
      0 => data_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_sub_h_st_d1: 0 } do
    pre_sub_h_st_d1 <= case_expr(is_first_running, {
      1 => sub_h_st_w,
      0 => pre_sub_h_st_d1
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_sub_h_mid_d1: 0 } do
    pre_sub_h_mid_d1 <= case_expr(is_first_running, {
      1 => sub_h_mid_w,
      0 => pre_sub_h_mid_d1
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_sub_h_end_d1: 0 } do
    pre_sub_h_end_d1 <= case_expr(is_first_running, {
      1 => sub_h_end_w,
      0 => pre_sub_h_end_d1
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_entry_st_d1: 0 } do
    pre_entry_st_d1 <= case_expr(is_first_running, {
      1 => pre_entry_st_w,
      0 => pre_entry_st_d1
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_entry_mid_d1: 0 } do
    pre_entry_mid_d1 <= case_expr(is_first_running, {
      1 => data_entries,
      0 => pre_entry_mid_d1
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_entry_end_d1: 0 } do
    pre_entry_end_d1 <= case_expr(is_first_running, {
      1 => pre_entry_end_w,
      0 => pre_entry_end_d1
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_height_cnt: 0 } do
    req_height_cnt <= case_expr(req_height_en, {
      1 => req_height_cnt_w,
      0 => req_height_cnt
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_planar_cnt: 0 } do
    req_img_planar_cnt <= case_expr(req_img_planar_en, {
      1 => req_img_planar_cnt_w,
      0 => req_img_planar_cnt
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_p0_bundle_cnt: 0 } do
    req_img_p0_bundle_cnt <= case_expr(req_img_p0_burst_en, {
      1 => req_img_p0_bundle_cnt_w,
      0 => req_img_p0_bundle_cnt
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_p0_burst_cnt: 0 } do
    req_img_p0_burst_cnt <= case_expr(req_img_p0_burst_en, {
      1 => req_img_p0_burst_cnt_w,
      0 => req_img_p0_burst_cnt
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_p0_sec_cnt: 0 } do
    req_img_p0_sec_cnt <= case_expr(req_img_p0_sec_en, {
      1 => req_img_p0_sec_cnt_w,
      0 => req_img_p0_sec_cnt
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_p1_bundle_cnt: 0 } do
    req_img_p1_bundle_cnt <= case_expr(req_img_p1_burst_en, {
      1 => req_img_p1_bundle_cnt_w,
      0 => req_img_p1_bundle_cnt
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_p1_burst_cnt: 0 } do
    req_img_p1_burst_cnt <= case_expr(req_img_p1_burst_en, {
      1 => req_img_p1_burst_cnt_w,
      0 => req_img_p1_burst_cnt
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_p1_sec_cnt: 0 } do
    req_img_p1_sec_cnt <= case_expr(req_img_p1_sec_en, {
      1 => req_img_p1_sec_cnt_w,
      0 => req_img_p1_sec_cnt
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_valid: 0 } do
    req_valid <= req_valid_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_p0_line_offset: 0 } do
    req_img_p0_line_offset <= case_expr(req_height_en, {
      1 => req_img_p0_line_offset_w,
      0 => req_img_p0_line_offset
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_p1_line_offset: 0 } do
    req_img_p1_line_offset <= case_expr((req_height_en & planar1_enable), {
      1 => req_img_p1_line_offset_w,
      0 => req_img_p1_line_offset
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_p0_burst_offset: 0 } do
    req_img_p0_burst_offset <= case_expr(req_img_p0_burst_offset_en, {
      1 => req_img_p0_burst_offset_w,
      0 => req_img_p0_burst_offset
    }, default: lit(0, width: 29), width: 29)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_img_p1_burst_offset: 0 } do
    req_img_p1_burst_offset <= case_expr(req_img_p1_burst_offset_en, {
      1 => req_img_p1_burst_offset_w,
      0 => req_img_p1_burst_offset
    }, default: lit(0, width: 29), width: 29)
  end

  sequential clock: :nvdla_core_clk do
    req_img_p0_addr_base <= case_expr(layer_st, {
      1 => req_img_p0_addr_base_w,
      0 => req_img_p0_addr_base
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    req_img_p1_addr_base <= case_expr(layer_st, {
      1 => req_img_p1_addr_base_w,
      0 => req_img_p1_addr_base
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_valid_d1: 0 } do
    req_valid_d1 <= req_valid_d1_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_addr_d1: 0 } do
    req_addr_d1 <= case_expr(req_reg_en, {
      1 => req_addr,
      0 => req_addr_d1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_size_d1: 0 } do
    req_size_d1 <= case_expr(req_reg_en, {
      1 => req_size,
      0 => req_size_d1
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_size_out_d1: 0 } do
    req_size_out_d1 <= case_expr(req_reg_en, {
      1 => req_size_out,
      0 => req_size_out_d1
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_line_st_d1: 0 } do
    req_line_st_d1 <= case_expr(req_reg_en, {
      1 => req_line_st,
      0 => req_line_st_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_bundle_end_d1: 0 } do
    req_bundle_end_d1 <= case_expr(req_reg_en, {
      1 => req_bundle_end,
      0 => req_bundle_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_line_end_d1: 0 } do
    req_line_end_d1 <= case_expr(req_reg_en, {
      1 => req_line_end,
      0 => req_line_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_grant_end_d1: 0 } do
    req_grant_end_d1 <= case_expr(req_reg_en, {
      1 => req_grant_end,
      0 => req_grant_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_end_d1: 0 } do
    req_end_d1 <= case_expr(req_reg_en, {
      1 => is_last_req,
      0 => req_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_planar_d1: 0 } do
    req_planar_d1 <= case_expr(req_reg_en, {
      1 => req_img_planar_cnt,
      0 => req_planar_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_is_dummy_d1: 0 } do
    req_is_dummy_d1 <= case_expr(req_reg_en, {
      1 => req_is_dummy,
      0 => req_is_dummy_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_is_done: 1 } do
    req_is_done <= req_is_done_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_cbuf_ready: 0 } do
    is_cbuf_ready <= is_cbuf_ready_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { img_entry_onfly: 0 } do
    img_entry_onfly <= case_expr(img_entry_onfly_en, {
      1 => img_entry_onfly_w,
      0 => img_entry_onfly
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dma_rsp_size_cnt: 0 } do
    dma_rsp_size_cnt <= case_expr(dma_rsp_vld, {
      1 => dma_rsp_size_cnt_w,
      0 => dma_rsp_size_cnt
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_vld: 0 } do
    rsp_img_vld <= rsp_img_vld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p0_vld: 0 } do
    rsp_img_p0_vld <= rsp_img_p0_vld_w
  end

  sequential clock: :nvdla_core_clk do
    rsp_img_p0_data <= mux(rsp_img_p0_vld_w, rsp_img_p0_data_w, rsp_img_p0_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_planar: 0 } do
    rsp_img_planar <= case_expr(rsp_img_vld_w, {
      1 => dma_rsp_planar,
      0 => rsp_img_planar
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_1st_burst: 0 } do
    rsp_img_1st_burst <= case_expr(rsp_img_vld_w, {
      1 => rsp_img_1st_burst_w,
      0 => rsp_img_1st_burst
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_line_st: 0 } do
    rsp_img_line_st <= case_expr(rsp_img_vld_w, {
      1 => dma_rsp_line_st,
      0 => rsp_img_line_st
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_req_end: 0 } do
    rsp_img_req_end <= case_expr(rsp_img_vld_w, {
      1 => dma_rsp_fifo_ready,
      0 => rsp_img_req_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_w_burst_size: 0 } do
    rsp_img_w_burst_size <= case_expr((rsp_img_vld_w & dma_rsp_fifo_ready), {
      1 => dma_rsp_w_burst_size,
      0 => rsp_img_w_burst_size
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_line_end: 0 } do
    rsp_img_line_end <= case_expr(rsp_img_vld_w, {
      1 => (dma_rsp_line_end & dma_rsp_fifo_ready),
      0 => rsp_img_line_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_bundle_end: 0 } do
    rsp_img_bundle_end <= case_expr(rsp_img_vld_w, {
      1 => (dma_rsp_bundle_end & dma_rsp_fifo_ready),
      0 => rsp_img_bundle_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_end: 0 } do
    rsp_img_end <= case_expr(rsp_img_vld_w, {
      1 => (dma_rsp_end & dma_rsp_fifo_ready),
      0 => rsp_img_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p0_cache_data: 0 } do
    rsp_img_p0_cache_data <= case_expr(rsp_img_c0l0_wr_en, {
      1 => rsp_img_p0_data,
      0 => rsp_img_p0_cache_data
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p1_cache_data: 0 } do
    rsp_img_p1_cache_data <= case_expr(rsp_img_c1l0_wr_en, {
      1 => rsp_img_p0_data,
      0 => rsp_img_p1_cache_data
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p0_vld_d1: 0 } do
    rsp_img_p0_vld_d1 <= rsp_img_p0_vld_d1_w
  end

  sequential clock: :nvdla_core_clk do
    rsp_img_p0_data_d1 <= case_expr(rsp_img_p0_vld_d1_w, {
      1 => rsp_img_p0_data_d1_w,
      0 => rsp_img_p0_data_d1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p0_planar0_idx: 0 } do
    rsp_img_p0_planar0_idx <= case_expr(rsp_img_p0_planar0_en, {
      1 => rsp_img_p0_planar0_idx_w,
      0 => rsp_img_p0_planar0_idx
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p0_planar1_idx: 0 } do
    rsp_img_p0_planar1_idx <= case_expr(rsp_img_p0_planar1_en, {
      1 => rsp_img_p0_planar1_idx_w,
      0 => rsp_img_p0_planar1_idx
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p0_addr_d1: 0 } do
    rsp_img_p0_addr_d1 <= case_expr(rsp_img_p0_vld_d1_w, {
      1 => rsp_img_p0_addr,
      0 => rsp_img_p0_addr_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p0_burst_cnt: 0 } do
    rsp_img_p0_burst_cnt <= case_expr(rsp_img_p0_burst_cnt_en, {
      1 => rsp_img_p0_burst_cnt_w,
      0 => rsp_img_p0_burst_cnt
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p1_burst_cnt: 0 } do
    rsp_img_p1_burst_cnt <= case_expr(rsp_img_p1_burst_cnt_en, {
      1 => rsp_img_p1_burst_cnt_w,
      0 => rsp_img_p1_burst_cnt
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p0_burst_size_d1: 0 } do
    rsp_img_p0_burst_size_d1 <= case_expr(rsp_img_p0_burst_size_en, {
      1 => rsp_img_p0_burst_size_w,
      0 => rsp_img_p0_burst_size_d1
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_p1_burst_size_d1: 0 } do
    rsp_img_p1_burst_size_d1 <= case_expr(rsp_img_p1_burst_size_en, {
      1 => rsp_img_p1_burst_size_w,
      0 => rsp_img_p1_burst_size_d1
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_bundle_done_d1: 0 } do
    rsp_img_bundle_done_d1 <= rsp_img_bundle_done
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_line_end_d1: 0 } do
    rsp_img_line_end_d1 <= case_expr(rsp_img_bundle_done, {
      1 => rsp_img_line_end,
      0 => rsp_img_line_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_layer_end_d1: 0 } do
    rsp_img_layer_end_d1 <= case_expr(rsp_img_bundle_done, {
      1 => rsp_img_end,
      0 => rsp_img_layer_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_img_is_done: 1 } do
    rsp_img_is_done <= case_expr(is_running, {
      1 => rsp_img_is_done_w,
      0 => rsp_img_is_done
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sg_is_done: 1 } do
    sg_is_done <= case_expr(is_running, {
      1 => sg_is_done_w,
      0 => sg_is_done
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { img_rd_stall_inc: 0 } do
    img_rd_stall_inc <= ((dma_rd_req_vld & (~dma_rd_req_rdy)) & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { img_rd_stall_clr: 0 } do
    img_rd_stall_clr <= (status2dma_fsm_switch & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { img_rd_stall_cen: 0 } do
    img_rd_stall_cen <= (reg2dp_op_en & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stl_cnt_cur: 0 } do
    stl_cnt_cur <= mux(img_rd_stall_cen, stl_cnt_nxt[31..0], stl_cnt_cur)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { img_rd_latency_inc: 0 } do
    img_rd_latency_inc <= ((dma_rd_req_vld & dma_rd_req_rdy) & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { img_rd_latency_dec: 0 } do
    img_rd_latency_dec <= ((dma_rsp_fifo_ready & (~dma_rsp_dummy)) & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { img_rd_latency_clr: 0 } do
    img_rd_latency_clr <= status2dma_fsm_switch
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { img_rd_latency_cen: 0 } do
    img_rd_latency_cen <= (reg2dp_op_en & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ltc_1_cnt_cur: 0 } do
    ltc_1_cnt_cur <= mux(img_rd_latency_cen, ltc_1_cnt_nxt[8..0], ltc_1_cnt_cur)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ltc_2_cnt_cur: 0 } do
    ltc_2_cnt_cur <= mux(img_rd_latency_cen, ltc_2_cnt_nxt[31..0], ltc_2_cnt_cur)
  end

  behavior do
    planar1_enable <= pixel_planar
    data_height_w <= (reg2dp_datain_height.resize(14) + lit(1, width: 14)).resize(14)
    mn_enable <= (reg2dp_mean_format == lit(1, width: 1))
    data_entries_w <= (reg2dp_entries.resize(16) + lit(1, width: 16)).resize(16)[14..0]
    mon_data_entries_w <= (reg2dp_entries.resize(16) + lit(1, width: 16)).resize(16)[15]
    is_first_running <= (is_running & (~is_running_d1))
    sub_h_st_limit <= lit(1, width: 4)
    sub_h_mid_w <= lit(1, width: 4)
    sub_h_end_limit <= lit(1, width: 4)
    sub_h_st_sel <= ((~reduce_or(data_height[13..4])) & data_height[3..0].ule(sub_h_st_limit))
    sub_h_end_sel <= ((~reduce_or(data_height[13..4])) & data_height[3..0].ule(sub_h_end_limit))
    sub_h_st_w <= mux(sub_h_st_sel, data_height[3..0], sub_h_st_limit)
    sub_h_end_w <= mux(sub_h_end_sel, data_height[3..0], sub_h_end_limit)
    pre_entry_st_w <= (sub_h_st_w.resize(19) * data_entries.resize(19)).resize(19)[14..0]
    mon_pre_entry_st_w <= (sub_h_st_w.resize(19) * data_entries.resize(19)).resize(19)[18..15]
    pre_entry_end_w <= (sub_h_end_w.resize(19) * data_entries.resize(19)).resize(19)[14..0]
    mon_pre_entry_end_w <= (sub_h_end_w.resize(19) * data_entries.resize(19)).resize(19)[18..15]
    is_1st_height <= (~reduce_or(req_height_cnt))
    is_last_height <= (req_height_cnt == height_cnt_total)
    req_height_cnt_inc <= (req_height_cnt.resize(14) + lit(1, width: 14)).resize(14)[12..0]
    mon_req_height_cnt_inc <= (req_height_cnt.resize(14) + lit(1, width: 14)).resize(14)[13]
    req_height_cnt_w <= mux(is_first_running, lit(0, width: 13), req_height_cnt_inc)
    is_img_last_planar <= (req_img_planar_cnt == pixel_planar)
    req_img_planar_cnt_w <= mux((is_first_running | is_img_last_planar), lit(0, width: 1), (~req_img_planar_cnt))
    _req_img_p0_bundle_cnt_w_1 = mux(is_p0_bundle_end, cat(lit(0, width: 1), pixel_planar0_bundle_limit), (req_img_p0_bundle_cnt.resize(5) - req_img_p0_cur_burst.resize(5)))
    _req_img_p0_bundle_cnt_w_2 = mux((is_first_running | is_p0_last_burst), cat(lit(0, width: 1), pixel_planar0_bundle_limit_1st), _req_img_p0_bundle_cnt_w_1)
    req_img_p0_bundle_cnt_w <= _req_img_p0_bundle_cnt_w_2[3..0]
    mon_req_img_p0_bundle_cnt_w <= _req_img_p0_bundle_cnt_w_2[4]
    req_img_p0_burst_cnt_dec <= (req_img_p0_burst_cnt.resize(15) - req_img_p0_bundle_cnt.resize(15))
    req_img_p0_cur_burst <= mux(req_img_p0_burst_cnt_dec[14], req_img_p0_burst_cnt[3..0], req_img_p0_bundle_cnt)
    _req_img_p0_burst_cnt_w_3 = mux(((req_img_p0_sec_cnt == lit(1, width: 2)) & is_p0_cur_sec_end), cat(lit(0, width: 1).replicate(10), pixel_planar0_rp_burst), req_img_p0_burst_cnt_dec[13..0])
    _req_img_p0_burst_cnt_w_4 = mux(((req_img_p0_sec_cnt == lit(0, width: 2)) & is_p0_cur_sec_end), pixel_planar0_width_burst, _req_img_p0_burst_cnt_w_3)
    _req_img_p0_burst_cnt_w_5 = mux(((is_first_running | is_p0_last_burst) & (~pixel_planar0_lp_vld)), pixel_planar0_width_burst, _req_img_p0_burst_cnt_w_4)
    req_img_p0_burst_cnt_w <= mux(((is_first_running | is_p0_last_burst) & pixel_planar0_lp_vld), cat(lit(0, width: 1).replicate(10), pixel_planar0_lp_burst), _req_img_p0_burst_cnt_w_5)
    _req_img_p0_sec_cnt_w_6 = mux(((is_first_running | is_p0_last_burst) & (~pixel_planar0_lp_vld)), lit(1, width: 3), (req_img_p0_sec_cnt.resize(3) + lit(1, width: 3)).resize(3))
    _req_img_p0_sec_cnt_w_7 = mux(((is_first_running | is_p0_last_burst) & pixel_planar0_lp_vld), lit(0, width: 3), _req_img_p0_sec_cnt_w_6)
    req_img_p0_sec_cnt_w <= _req_img_p0_sec_cnt_w_7[1..0]
    mon_req_img_p0_sec_cnt_w <= _req_img_p0_sec_cnt_w_7[2]
    is_p0_cur_sec_end <= req_img_p0_burst_cnt.ule(cat(lit(0, width: 1).replicate(10), req_img_p0_bundle_cnt))
    _is_p0_1st_burst_8 = ((req_img_p0_burst_cnt == cat(lit(0, width: 1).replicate(10), pixel_planar0_lp_burst)) & (req_img_p0_sec_cnt == lit(0, width: 2)))
    _is_p0_1st_burst_9 = ((req_img_p0_burst_cnt == pixel_planar0_width_burst) & (req_img_p0_sec_cnt == lit(1, width: 2)))
    is_p0_1st_burst <= (_is_p0_1st_burst_8 | (_is_p0_1st_burst_9 & (~pixel_planar0_lp_vld)))
    is_p0_last_burst <= (((is_p0_cur_sec_end & (req_img_p0_sec_cnt == lit(1, width: 2))) & (~pixel_planar0_rp_vld)) | (is_p0_cur_sec_end & (req_img_p0_sec_cnt == lit(2, width: 2))))
    is_p0_bundle_end <= ((req_img_p0_cur_burst == req_img_p0_bundle_cnt) | is_p0_last_burst)
    req_img_p0_burst_size <= req_img_p0_cur_burst
    is_p0_req_real <= (req_img_p0_sec_cnt == lit(1, width: 2))
    _req_img_p1_bundle_cnt_w_10 = mux(is_p1_bundle_end, cat(lit(0, width: 1), pixel_planar1_bundle_limit), (req_img_p1_bundle_cnt.resize(6) - req_img_p1_cur_burst.resize(6)))
    _req_img_p1_bundle_cnt_w_11 = mux((is_first_running | is_p1_last_burst), cat(lit(0, width: 1), pixel_planar1_bundle_limit_1st), _req_img_p1_bundle_cnt_w_10)
    req_img_p1_bundle_cnt_w <= _req_img_p1_bundle_cnt_w_11[4..0]
    mon_req_img_p1_bundle_cnt_w <= _req_img_p1_bundle_cnt_w_11[5]
    req_img_p1_burst_cnt_dec <= (req_img_p1_burst_cnt.resize(15) - req_img_p1_bundle_cnt.resize(15))
    req_img_p1_cur_burst <= mux(req_img_p1_burst_cnt_dec[14], req_img_p1_burst_cnt[4..0], req_img_p1_bundle_cnt)
    _req_img_p1_burst_cnt_w_12 = mux(((req_img_p1_sec_cnt == lit(1, width: 2)) & is_p1_cur_sec_end), cat(lit(0, width: 1).replicate(11), pixel_planar1_rp_burst), req_img_p1_burst_cnt_dec[13..0])
    _req_img_p1_burst_cnt_w_13 = mux(((req_img_p1_sec_cnt == lit(0, width: 2)) & is_p1_cur_sec_end), pixel_planar1_width_burst, _req_img_p1_burst_cnt_w_12)
    _req_img_p1_burst_cnt_w_14 = mux(((is_first_running | is_p1_last_burst) & (~pixel_planar1_lp_vld)), pixel_planar1_width_burst, _req_img_p1_burst_cnt_w_13)
    req_img_p1_burst_cnt_w <= mux(((is_first_running | is_p1_last_burst) & pixel_planar1_lp_vld), cat(lit(0, width: 1).replicate(11), pixel_planar1_lp_burst), _req_img_p1_burst_cnt_w_14)
    _req_img_p1_sec_cnt_w_15 = mux(((is_first_running | is_p1_last_burst) & (~pixel_planar1_lp_vld)), lit(1, width: 3), (req_img_p1_sec_cnt.resize(3) + lit(1, width: 3)).resize(3))
    _req_img_p1_sec_cnt_w_16 = mux(((is_first_running | is_p1_last_burst) & pixel_planar1_lp_vld), lit(0, width: 3), _req_img_p1_sec_cnt_w_15)
    req_img_p1_sec_cnt_w <= _req_img_p1_sec_cnt_w_16[1..0]
    mon_req_img_p1_sec_cnt_w <= _req_img_p1_sec_cnt_w_16[2]
    req_img_p1_burst_size <= req_img_p1_cur_burst
    is_p1_cur_sec_end <= (req_img_p1_burst_cnt_dec[14] | (req_img_p1_burst_cnt == cat(lit(0, width: 1).replicate(9), req_img_p1_bundle_cnt)))
    _is_p1_1st_burst_17 = ((req_img_p1_burst_cnt == cat(lit(0, width: 1).replicate(11), pixel_planar1_lp_burst)) & (req_img_p1_sec_cnt == lit(0, width: 2)))
    _is_p1_1st_burst_18 = ((req_img_p1_burst_cnt == pixel_planar1_width_burst) & (req_img_p1_sec_cnt == lit(1, width: 2)))
    is_p1_1st_burst <= (_is_p1_1st_burst_17 | (_is_p1_1st_burst_18 & (~pixel_planar1_lp_vld)))
    is_p1_last_burst <= (((is_p1_cur_sec_end & (req_img_p1_sec_cnt == lit(1, width: 2))) & (~pixel_planar1_rp_vld)) | (is_p1_cur_sec_end & (req_img_p1_sec_cnt == lit(2, width: 2))))
    is_p1_bundle_end <= ((req_img_p1_cur_burst == req_img_p1_bundle_cnt) | is_p1_last_burst)
    is_p1_req_real <= (req_img_p1_sec_cnt == lit(1, width: 2))
    is_img_1st_burst <= mux((~req_img_planar_cnt), is_p0_1st_burst, is_p1_1st_burst)
    is_img_last_burst <= mux((~req_img_planar_cnt), is_p0_last_burst, is_p1_last_burst)
    is_img_bundle_end <= mux((~req_img_planar_cnt), is_p0_bundle_end, is_p1_bundle_end)
    req_img_burst_size <= mux((~req_img_planar_cnt), cat(lit(0, width: 1), req_img_p0_burst_size), req_img_p1_burst_size)
    is_img_dummy <= mux((~req_img_planar_cnt), (~is_p0_req_real), (~is_p1_req_real))
    _req_valid_w_19 = mux(is_first_running, lit(1, width: 1), mux((req_reg_en & is_last_req), lit(0, width: 1), req_valid))
    req_valid_w <= mux((~is_running), lit(0, width: 1), _req_valid_w_19)
    req_adv <= (req_valid & ((~req_valid_d1) | req_ready_d1))
    is_last_req <= ((is_img_last_burst & is_img_last_planar) & is_last_height)
    req_img_reg_en <= req_adv
    req_reg_en <= req_adv
    req_img_p0_burst_en <= (is_first_running | (req_img_reg_en & (~req_img_planar_cnt)))
    req_img_p0_sec_en <= (is_first_running | ((req_img_reg_en & (~req_img_planar_cnt)) & is_p0_cur_sec_end))
    req_img_p1_burst_en <= (is_first_running | (req_img_reg_en & req_img_planar_cnt))
    req_img_p1_sec_en <= (is_first_running | ((req_img_reg_en & req_img_planar_cnt) & is_p1_cur_sec_end))
    req_img_p0_burst_offset_en <= (is_first_running | ((req_img_reg_en & (~req_img_planar_cnt)) & (is_p0_req_real | is_p0_last_burst)))
    req_img_p1_burst_offset_en <= (is_first_running | ((req_img_reg_en & req_img_planar_cnt) & (is_p1_req_real | is_p1_last_burst)))
    req_img_planar_en <= (is_first_running | (req_img_reg_en & is_img_bundle_end))
    req_height_en <= (is_first_running | ((req_img_reg_en & is_img_last_burst) & is_img_last_planar))
    _req_img_p0_line_offset_w_20 = mux(is_first_running, lit(0, width: 33), (req_img_p0_line_offset.resize(33) + reg2dp_line_stride.resize(33)).resize(33))
    req_img_p0_line_offset_w <= _req_img_p0_line_offset_w_20[31..0]
    mon_req_img_p0_line_offset_w <= _req_img_p0_line_offset_w_20[32]
    _req_img_p1_line_offset_w_21 = mux(is_first_running, lit(0, width: 33), (req_img_p1_line_offset.resize(33) + reg2dp_uv_line_stride.resize(33)).resize(33))
    req_img_p1_line_offset_w <= _req_img_p1_line_offset_w_21[31..0]
    mon_req_img_p1_line_offset_w <= _req_img_p1_line_offset_w_21[32]
    _req_img_p0_burst_offset_w_22 = mux((is_first_running | is_p0_last_burst), lit(0, width: 30), (req_img_p0_burst_offset.resize(30) + req_img_p0_cur_burst.resize(30)).resize(30))
    req_img_p0_burst_offset_w <= _req_img_p0_burst_offset_w_22[28..0]
    mon_req_img_p0_burst_offset_w <= _req_img_p0_burst_offset_w_22[29]
    _req_img_p1_burst_offset_w_23 = mux((is_first_running | is_p1_last_burst), lit(0, width: 30), (req_img_p1_burst_offset.resize(30) + req_img_p1_cur_burst.resize(30)).resize(30))
    req_img_p1_burst_offset_w <= _req_img_p1_burst_offset_w_23[28..0]
    mon_req_img_p1_burst_offset_w <= _req_img_p1_burst_offset_w_23[29]
    req_img_p0_addr_base_w <= cat(reg2dp_datain_addr_high_0, reg2dp_datain_addr_low_0)
    req_img_p1_addr_base_w <= cat(reg2dp_datain_addr_high_1, reg2dp_datain_addr_low_1)
    _req_img_p0_addr_24 = ((req_img_p0_addr_base.resize(65) + req_img_p0_line_offset.resize(65)).resize(65) + cat(req_img_p0_burst_offset, lit(0, width: 3)).resize(65)).resize(65)
    req_img_p0_addr <= _req_img_p0_addr_24[63..0]
    mon_req_img_p0_addr <= _req_img_p0_addr_24[64]
    _req_img_p1_addr_25 = ((req_img_p1_addr_base.resize(65) + req_img_p1_line_offset.resize(65)).resize(65) + cat(req_img_p1_burst_offset, lit(0, width: 3)).resize(65)).resize(65)
    req_img_p1_addr <= _req_img_p1_addr_25[63..0]
    mon_req_img_p1_addr <= _req_img_p1_addr_25[64]
    req_valid_d1_w <= mux((~is_running), lit(0, width: 1), mux(req_valid, lit(1, width: 1), mux(req_ready_d1, lit(0, width: 1), req_valid_d1)))
    req_addr <= mux(req_img_planar_cnt, req_img_p1_addr, req_img_p0_addr)
    req_size <= req_img_burst_size
    req_size_out <= (req_size.resize(6) - lit(1, width: 6))[4..0]
    mon_req_size_out <= (req_size.resize(6) - lit(1, width: 6))[5]
    req_line_st <= is_img_1st_burst
    req_bundle_end <= (is_img_bundle_end & is_img_last_planar)
    req_line_end <= (is_img_last_burst & is_img_last_planar)
    req_grant_end <= (is_img_last_burst & is_img_last_planar)
    req_is_dummy <= is_img_dummy
    req_ready_d1 <= (((dma_rd_req_rdy | req_is_dummy_d1) & dma_req_fifo_ready) & is_cbuf_ready)
    req_is_done_w <= mux(is_first_running, lit(0, width: 1), mux(((req_valid_d1 & req_ready_d1) & req_end_d1), lit(1, width: 1), req_is_done))
    cur_required_entry <= mux((is_cbuf_ready | req_is_done), lit(0, width: 15), mux(is_last_height, pre_entry_end_d1, mux(is_1st_height, pre_entry_st_d1, pre_entry_mid_d1)))
    total_required_entry <= (cur_required_entry.resize(16) + img_entry_onfly.resize(16)).resize(16)[14..0]
    mon_total_required_entry <= (cur_required_entry.resize(16) + img_entry_onfly.resize(16)).resize(16)[15]
    is_cbuf_enough <= status2dma_free_entries.uge(total_required_entry)
    _is_cbuf_ready_w_26 = mux(((req_valid_d1 & req_ready_d1) & req_grant_end_d1), lit(0, width: 1), mux((~is_cbuf_ready), is_cbuf_enough, is_cbuf_ready))
    is_cbuf_ready_w <= mux(((~is_running) | is_first_running), lit(0, width: 1), _is_cbuf_ready_w_26)
    img_entry_onfly_sub <= mux(img2status_dat_updt, img2status_dat_entries, lit(0, width: 15))
    img_entry_onfly_add <= mux((((~req_is_done) & is_cbuf_enough) & (~is_cbuf_ready)), cur_required_entry, lit(0, width: 15))
    _img_entry_onfly_w_27 = ((img_entry_onfly.resize(16) + img_entry_onfly_add.resize(16)).resize(16) - img_entry_onfly_sub.resize(16))
    img_entry_onfly_w <= _img_entry_onfly_w_27[14..0]
    mon_img_entry_onfly_w <= _img_entry_onfly_w_27[15]
    img_entry_onfly_en <= ((((~req_is_done) & is_cbuf_enough) & (~is_cbuf_ready)) | img2status_dat_updt)
    dma_rd_req_vld <= (((req_valid_d1 & dma_req_fifo_ready) & is_cbuf_ready) & (~req_is_dummy_d1))
    dma_rd_req_addr <= req_addr_d1
    dma_rd_req_size <= cat(lit(0, width: 1).replicate(10), req_size_out_d1)
    dma_rd_req_type <= reg2dp_datain_ram_type
    dma_rd_rsp_rdy <= (~dma_blocking)
    dma_blocking <= dma_rsp_blocking
    dma_req_fifo_req <= ((req_valid_d1 & is_cbuf_ready) & (dma_rd_req_rdy | req_is_dummy_d1))
    dma_req_fifo_data <= cat(
      req_planar_d1, req_end_d1, req_line_end_d1, req_bundle_end_d1, req_line_st_d1, req_is_dummy_d1,
      req_size_d1
    )
    dma_rd_rsp_data <= dma_rd_rsp_pd[63..0]
    dma_rd_rsp_mask <= dma_rd_rsp_pd[64]
    dma_rsp_size <= dma_rsp_fifo_data[4..0]
    dma_rsp_dummy <= dma_rsp_fifo_data[5]
    dma_rsp_line_st <= dma_rsp_fifo_data[6]
    dma_rsp_bundle_end <= dma_rsp_fifo_data[7]
    dma_rsp_line_end <= dma_rsp_fifo_data[8]
    dma_rsp_end <= dma_rsp_fifo_data[9]
    dma_rsp_planar <= dma_rsp_fifo_data[10]
    dma_rsp_blocking <= (dma_rsp_fifo_req & dma_rsp_dummy)
    dma_rsp_size_cnt_inc <= (dma_rsp_size_cnt.resize(6) + dma_rsp_mask_0_0.resize(6)).resize(6)[4..0]
    mon_dma_rsp_size_cnt_inc <= (dma_rsp_size_cnt.resize(6) + dma_rsp_mask_0_0.resize(6)).resize(6)[5]
    dma_rsp_size_cnt_w <= mux((dma_rsp_size_cnt_inc == dma_rsp_size), lit(0, width: 5), dma_rsp_size_cnt_inc)
    dma_rsp_vld <= (dma_rsp_fifo_req & (dma_rsp_dummy | dma_rd_rsp_vld))
    dma_rsp_fifo_ready <= (dma_rsp_vld & (dma_rsp_size_cnt_inc == dma_rsp_size))
    rsp_img_vld_w <= dma_rsp_vld
    rsp_img_p0_vld_w <= dma_rsp_mask_0_0
    rsp_dat <= dma_rd_rsp_data
    rsp_img_data_sw_o0 <= rsp_dat
    rsp_img_data_sw_o1 <= cat(
      rsp_dat[63..56], rsp_dat[39..32], rsp_dat[47..40], rsp_dat[55..48], rsp_dat[31..24],
      rsp_dat[7..0], rsp_dat[15..8], rsp_dat[23..16]
    )
    rsp_img_data_sw_o3 <= cat(
      rsp_dat[39..32], rsp_dat[63..56], rsp_dat[55..48], rsp_dat[47..40], rsp_dat[7..0],
      rsp_dat[31..24], rsp_dat[23..16], rsp_dat[15..8]
    )
    rsp_img_data_sw_o5 <= cat(
      rsp_dat[39..32], rsp_dat[47..40], rsp_dat[55..48], rsp_dat[63..56], rsp_dat[7..0],
      rsp_dat[15..8], rsp_dat[23..16], rsp_dat[31..24]
    )
    rsp_img_data_sw_o9 <= cat(
      rsp_dat[55..48], rsp_dat[63..56], rsp_dat[39..32], rsp_dat[47..40], rsp_dat[23..16],
      rsp_dat[31..24], rsp_dat[7..0], rsp_dat[15..8]
    )
    _rsp_img_p0_data_w_28 = ((rsp_img_sel_0_0.replicate(64) & rsp_img_data_sw_o0) | (rsp_img_sel_1_1.replicate(64) & rsp_img_data_sw_o1))
    _rsp_img_p0_data_w_29 = ((_rsp_img_p0_data_w_28 | (rsp_img_sel_3_3.replicate(64) & rsp_img_data_sw_o3)) | (rsp_img_sel_5_5.replicate(64) & rsp_img_data_sw_o5))
    rsp_img_p0_data_w <= (_rsp_img_p0_data_w_29 | (rsp_img_sel_9_9.replicate(64) & rsp_img_data_sw_o9))
    dma_rsp_w_burst_size <= dma_rsp_size
    rsp_img_1st_burst_w <= (dma_rsp_line_st & (dma_rsp_size_cnt == lit(0, width: 5)))
    rsp_img_c0l0_wr_en <= (rsp_img_p0_vld & (~rsp_img_planar))
    rsp_img_c1l0_wr_en <= (rsp_img_p0_vld & rsp_img_planar)
    rsp_img_p0_vld_d1_w <= (rsp_img_p0_vld & (~rsp_img_1st_burst))
    rsp_img_p0_data_atmm0 <= rsp_img_p0_data
    _rsp_img_p0_data_d1_w_30 = cat(
      rsp_img_p0_data_atmm0, mux(rsp_img_c0l0_wr_en, rsp_img_p0_cache_data, rsp_img_p1_cache_data)
    )
    rsp_img_p0_data_d1_w <= (_rsp_img_p0_data_d1_w_30 >> cat(rsp_img_sft, lit(0, width: 3)))[63..0]
    mon_rsp_img_p0_data_d1_w <= (_rsp_img_p0_data_d1_w_30 >> cat(rsp_img_sft, lit(0, width: 3)))[127..64]
    rsp_img_planar_idx_add <= lit(1, width: 3)
    rsp_img_sft <= mux(rsp_img_planar, pixel_planar1_byte_sft, pixel_planar0_byte_sft)
    rsp_img_p0_planar0_idx_inc <= (rsp_img_p0_planar0_idx.resize(8) + rsp_img_planar_idx_add.resize(8)).resize(8)
    rsp_img_p0_planar1_idx_inc <= (rsp_img_p0_planar1_idx.resize(8) + rsp_img_planar_idx_add.resize(8)).resize(8)
    rsp_img_p0_planar0_idx_w <= mux(is_first_running, lit(0, width: 7), rsp_img_p0_planar0_idx_inc[6..0])
    rsp_img_p0_planar1_idx_w <= mux(is_first_running, lit(0, width: 7), rsp_img_p0_planar1_idx_inc[6..0])
    rsp_img_p0_planar0_en <= (is_first_running | (rsp_img_p0_vld_d1_w & (~rsp_img_planar)))
    rsp_img_p0_planar1_en <= (is_first_running | (rsp_img_p0_vld_d1_w & rsp_img_planar))
    rsp_img_p0_addr <= mux((~rsp_img_planar), cat(lit(0, width: 1), rsp_img_p0_planar0_idx[0], rsp_img_p0_planar0_idx[6..1]), cat(lit(1, width: 1), rsp_img_p0_planar1_idx[0], rsp_img_p0_planar1_idx[6..1]))
    _rsp_img_p0_burst_cnt_inc_31 = ((rsp_img_p0_burst_cnt.resize(5) + rsp_img_w_burst_size[3..0].resize(5)).resize(5) - rsp_img_line_st.resize(5))
    rsp_img_p0_burst_cnt_inc <= _rsp_img_p0_burst_cnt_inc_31[3..0]
    mon_rsp_img_p0_burst_cnt_inc <= _rsp_img_p0_burst_cnt_inc_31[4]
    _rsp_img_p1_burst_cnt_inc_32 = ((rsp_img_p1_burst_cnt.resize(6) + rsp_img_w_burst_size.resize(6)).resize(6) - rsp_img_line_st.resize(6))
    rsp_img_p1_burst_cnt_inc <= _rsp_img_p1_burst_cnt_inc_32[4..0]
    mon_rsp_img_p1_burst_cnt_inc <= _rsp_img_p1_burst_cnt_inc_32[5]
    _rsp_img_p0_burst_cnt_w_33 = mux((rsp_img_vld & rsp_img_bundle_end), lit(0, width: 4), mux((~rsp_img_planar), rsp_img_p0_burst_cnt_inc, rsp_img_p0_burst_cnt))
    rsp_img_p0_burst_cnt_w <= mux(is_first_running, lit(0, width: 4), _rsp_img_p0_burst_cnt_w_33)
    _rsp_img_p1_burst_cnt_w_34 = mux((rsp_img_vld & rsp_img_bundle_end), lit(0, width: 5), mux(rsp_img_planar, rsp_img_p1_burst_cnt_inc, rsp_img_p1_burst_cnt))
    rsp_img_p1_burst_cnt_w <= mux(is_first_running, lit(0, width: 5), _rsp_img_p1_burst_cnt_w_34)
    rsp_img_bundle_done <= (rsp_img_vld & rsp_img_bundle_end)
    rsp_img_p0_burst_size_w <= mux((~rsp_img_planar), rsp_img_p0_burst_cnt_inc, rsp_img_p0_burst_cnt)
    rsp_img_p1_burst_size_w <= rsp_img_p1_burst_cnt_inc
    rsp_img_p0_burst_cnt_en <= (is_first_running | (rsp_img_vld & rsp_img_req_end))
    rsp_img_p1_burst_cnt_en <= (is_first_running | ((rsp_img_vld & rsp_img_req_end) & pixel_planar))
    rsp_img_p0_burst_size_en <= (is_first_running | (rsp_img_vld & rsp_img_bundle_end))
    rsp_img_p1_burst_size_en <= (is_first_running | ((rsp_img_vld & rsp_img_bundle_end) & pixel_planar))
    rsp_img_is_done_w <= mux(is_first_running, lit(0, width: 1), mux((rsp_img_end & rsp_img_line_end), lit(1, width: 1), rsp_img_is_done))
    img2sbuf_p0_wr_addr <= rsp_img_p0_addr_d1
    img2sbuf_p0_wr_data <= rsp_img_p0_data_d1
    img2sbuf_p0_wr_en <= rsp_img_p0_vld_d1
    sg2pack_img_line_end <= rsp_img_line_end_d1
    sg2pack_img_layer_end <= rsp_img_layer_end_d1
    sg2pack_img_p0_burst <= rsp_img_p0_burst_size_d1
    sg2pack_img_p1_burst <= rsp_img_p1_burst_size_d1
    sg2pack_push_req <= rsp_img_bundle_done_d1
    sg2pack_img_pvld <= sg2pack_pop_req
    sg2pack_img_pd <= sg2pack_pop_data
    sg2pack_pop_ready <= sg2pack_img_prdy
    sg2pack_height_total <= height_cnt_total
    sg2pack_mn_enable <= mn_enable_d1
    sg2pack_data_entries <= data_entries
    sg2pack_entry_st <= pre_entry_st_d1
    sg2pack_entry_mid <= pre_entry_mid_d1
    sg2pack_entry_end <= pre_entry_end_d1
    sg2pack_sub_h_st <= pre_sub_h_st_d1
    sg2pack_sub_h_mid <= pre_sub_h_mid_d1
    sg2pack_sub_h_end <= pre_sub_h_end_d1
    sg_is_done_w <= (((~is_first_running) & req_is_done) & rsp_img_is_done)
    dp2reg_img_rd_stall_dec <= lit(0, width: 1)
    stl_adv <= (img_rd_stall_inc ^ dp2reg_img_rd_stall_dec)
    stl_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)
    stl_cnt_inc <= (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    stl_cnt_dec <= (stl_cnt_cur.resize(34) - lit(1, width: 34))
    _stl_cnt_mod_35 = mux(((~img_rd_stall_inc) & dp2reg_img_rd_stall_dec), (stl_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_mod <= mux((img_rd_stall_inc & (~dp2reg_img_rd_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_35)
    _stl_cnt_new_36 = mux((img_rd_stall_inc & (~dp2reg_img_rd_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_35)
    stl_cnt_new <= mux(stl_adv, _stl_cnt_new_36, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_nxt <= mux(img_rd_stall_clr, lit(0, width: 34), mux(stl_adv, _stl_cnt_new_36, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)))
    dp2reg_img_rd_stall <= stl_cnt_cur
    ltc_1_inc <= ((outs_dp2reg_img_rd_latency.resize(32) != lit(0x1ff, width: 32)) & img_rd_latency_inc)
    ltc_1_dec <= ((outs_dp2reg_img_rd_latency.resize(32) != lit(0x1ff, width: 32)) & img_rd_latency_dec)
    ltc_1_adv <= (ltc_1_inc ^ ltc_1_dec)
    ltc_1_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur)
    ltc_1_cnt_inc <= (ltc_1_cnt_cur.resize(11) + lit(1, width: 11)).resize(11)
    ltc_1_cnt_dec <= (ltc_1_cnt_cur.resize(11) - lit(1, width: 11))
    _ltc_1_cnt_mod_37 = mux(((~ltc_1_inc) & ltc_1_dec), (ltc_1_cnt_cur.resize(11) - lit(1, width: 11)), cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur))
    ltc_1_cnt_mod <= mux((ltc_1_inc & (~ltc_1_dec)), (ltc_1_cnt_cur.resize(11) + lit(1, width: 11)).resize(11), _ltc_1_cnt_mod_37)
    _ltc_1_cnt_new_38 = mux((ltc_1_inc & (~ltc_1_dec)), (ltc_1_cnt_cur.resize(11) + lit(1, width: 11)).resize(11), _ltc_1_cnt_mod_37)
    ltc_1_cnt_new <= mux(ltc_1_adv, _ltc_1_cnt_new_38, cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur))
    ltc_1_cnt_nxt <= mux(img_rd_latency_clr, lit(0, width: 11), mux(ltc_1_adv, _ltc_1_cnt_new_38, cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur)))
    outs_dp2reg_img_rd_latency <= ltc_1_cnt_cur
    ltc_2_dec <= lit(0, width: 1)
    ltc_2_inc <= ((~reduce_and(dp2reg_img_rd_latency)) & reduce_or(outs_dp2reg_img_rd_latency))
    ltc_2_adv <= (ltc_2_inc ^ ltc_2_dec)
    ltc_2_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), ltc_2_cnt_cur)
    ltc_2_cnt_inc <= (ltc_2_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    ltc_2_cnt_dec <= (ltc_2_cnt_cur.resize(34) - lit(1, width: 34))
    _ltc_2_cnt_mod_39 = mux(((~ltc_2_inc) & ltc_2_dec), (ltc_2_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), ltc_2_cnt_cur))
    ltc_2_cnt_mod <= mux((ltc_2_inc & (~ltc_2_dec)), (ltc_2_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _ltc_2_cnt_mod_39)
    _ltc_2_cnt_new_40 = mux((ltc_2_inc & (~ltc_2_dec)), (ltc_2_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _ltc_2_cnt_mod_39)
    ltc_2_cnt_new <= mux(ltc_2_adv, _ltc_2_cnt_new_40, cat(lit(0, width: 1), lit(0, width: 1), ltc_2_cnt_cur))
    ltc_2_cnt_nxt <= mux(img_rd_latency_clr, lit(0, width: 34), mux(ltc_2_adv, _ltc_2_cnt_new_40, cat(lit(0, width: 1), lit(0, width: 1), ltc_2_cnt_cur)))
    dp2reg_img_rd_latency <= ltc_2_cnt_cur
    dma_rsp_fifo_data <= u_NV_NVDLA_CDMA_IMG_fifo_rd_data
    sg2pack_pop_data <= u_NV_NVDLA_CDMA_IMG_sg2pack_fifo_rd_data
    dma_rd_req_pd_31_0 <= dma_rd_req_addr[31..0]
    dma_rd_req_pd <= cat(dma_rd_req_size, dma_rd_req_pd_31_0)
    dma_rsp_mask_0_0 <= mux((~dma_rsp_fifo_req), lit(0, width: 1), mux((~dma_rsp_dummy), (dma_rd_rsp_vld & dma_rd_rsp_mask), lit(1, width: 1)))
    dma_rsp_mask <= cat(lit(0, width: 1), dma_rsp_mask_0_0)
    rsp_img_sel_0_0 <= (pixel_order[0] | ((~dma_rsp_planar) & pixel_planar))
    rsp_img_sel_1_1 <= pixel_order[1]
    rsp_img_sel_2_2 <= pixel_order[2]
    rsp_img_sel_3_3 <= pixel_order[3]
    rsp_img_sel_4_4 <= pixel_order[4]
    rsp_img_sel_5_5 <= pixel_order[5]
    rsp_img_sel_6_6 <= pixel_order[6]
    rsp_img_sel_7_7 <= pixel_order[7]
    rsp_img_sel_8_8 <= pixel_order[8]
    rsp_img_sel_9_9 <= (pixel_order[9] & dma_rsp_planar)
    rsp_img_sel_10_10 <= (pixel_order[10] & dma_rsp_planar)
    rsp_img_sel <= cat(
      rsp_img_sel_10_10, rsp_img_sel_9_9, rsp_img_sel_8_8, rsp_img_sel_7_7, rsp_img_sel_6_6,
      rsp_img_sel_5_5, rsp_img_sel_4_4, rsp_img_sel_3_3, rsp_img_sel_2_2, rsp_img_sel_1_1,
      rsp_img_sel_0_0
    )
    sg2pack_push_data <= cat(sg2pack_img_layer_end, sg2pack_img_line_end, sg2pack_img_p1_burst, sg2pack_img_p0_burst)
  end
end
