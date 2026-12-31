# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_dc.v:2 (fixed configuration)
class NvNvdlaCdmaDc < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_dc"
  end

  DC_STATE_IDLE = 0
  DC_STATE_PEND = 1
  DC_STATE_DONE = 3
  DC_STATE_BUSY = 2

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  output :dc_dat2mcif_rd_req_valid
  input :dc_dat2mcif_rd_req_ready
  output :dc_dat2mcif_rd_req_pd, width: 47
  input :mcif2dc_dat_rd_rsp_valid
  output :mcif2dc_dat_rd_rsp_ready
  input :mcif2dc_dat_rd_rsp_pd, width: 65
  output :dc2cvt_dat_wr_en
  output :dc2cvt_dat_wr_addr, width: 17
  output :dc2cvt_dat_wr_data, width: 64
  output :dc2cvt_dat_wr_info_pd, width: 12
  output :dc2status_state, width: 2
  output :dc2status_dat_updt
  output :dc2status_dat_entries, width: 15
  output :dc2status_dat_slices, width: 14
  input :status2dma_fsm_switch
  input :status2dma_valid_slices, width: 14
  input :status2dma_free_entries, width: 15
  input :status2dma_wr_idx, width: 15
  output :dc2sbuf_p0_wr_en
  output :dc2sbuf_p0_wr_addr, width: 8
  output :dc2sbuf_p0_wr_data, width: 64
  output :dc2sbuf_p0_rd_en
  output :dc2sbuf_p0_rd_addr, width: 8
  input :dc2sbuf_p0_rd_data, width: 64
  input :sc2cdma_dat_pending_req
  input :nvdla_core_ng_clk
  input :reg2dp_op_en
  input :reg2dp_conv_mode
  input :reg2dp_data_reuse
  input :reg2dp_skip_data_rls
  input :reg2dp_datain_format
  input :reg2dp_datain_width, width: 13
  input :reg2dp_datain_height, width: 13
  input :reg2dp_datain_channel, width: 13
  input :reg2dp_datain_ram_type
  input :reg2dp_datain_addr_high_0, width: 32
  input :reg2dp_datain_addr_low_0, width: 29
  input :reg2dp_line_stride, width: 29
  input :reg2dp_surf_stride, width: 29
  input :reg2dp_batch_stride, width: 29
  input :reg2dp_line_packed
  input :reg2dp_surf_packed
  input :reg2dp_batches, width: 5
  input :reg2dp_entries, width: 17
  input :reg2dp_grains, width: 12
  input :reg2dp_data_bank, width: 5
  input :reg2dp_dma_en
  output :slcg_dc_gate_wg
  output :slcg_dc_gate_img
  output :dp2reg_dc_rd_stall, width: 32
  output :dp2reg_dc_rd_latency, width: 32

  wire :cbuf_is_ready
  wire :cbuf_wr_addr_0, width: 17
  wire :cbuf_wr_addr_d0_0, width: 17
  wire :cbuf_wr_addr_d1_0, width: 17
  wire :cbuf_wr_addr_d2_0, width: 17
  wire :cbuf_wr_addr_d3_0, width: 17
  wire :cbuf_wr_data_d3_0, width: 64
  wire :cbuf_wr_en
  wire :cbuf_wr_en_d1
  wire :cbuf_wr_en_d2
  wire :cbuf_wr_en_d3
  wire :cbuf_wr_info_mask, width: 4
  wire :cbuf_wr_info_pd_d1, width: 12
  wire :cbuf_wr_info_pd_d2, width: 12
  wire :cbuf_wr_info_pd_d3, width: 12
  wire :ch0_cnt, width: 5
  wire :mon_ch0_cnt
  wire :ch0_p0_rd_addr_cnt, width: 6
  wire :mon_ch0_p0_rd_addr_cnt
  wire :ch0_p0_wr_addr_cnt, width: 6
  wire :mon_ch0_p0_wr_addr_cnt
  wire :ch0_p1_rd_addr_cnt, width: 6
  wire :mon_ch0_p1_rd_addr_cnt
  wire :ch0_p1_wr_addr_cnt, width: 6
  wire :mon_ch0_p1_wr_addr_cnt
  wire :ch1_cnt, width: 5
  wire :mon_ch1_cnt
  wire :ch1_p0_wr_addr_cnt, width: 6
  wire :mon_ch1_p0_wr_addr_cnt
  wire :ch1_p0_rd_addr_cnt, width: 6
  wire :ch1_p1_rd_addr_cnt, width: 6
  wire :mon_ch1_p0_rd_addr_cnt
  wire :mon_ch1_p1_rd_addr_cnt
  wire :ch1_p1_wr_addr_cnt, width: 6
  wire :mon_ch1_p1_wr_addr_cnt
  wire :ch2_cnt, width: 5
  wire :mon_ch2_cnt
  wire :ch2_p0_rd_addr_cnt, width: 6
  wire :mon_ch2_p0_rd_addr_cnt
  wire :ch2_p0_wr_addr_cnt, width: 6
  wire :mon_ch2_p0_wr_addr_cnt
  wire :ch2_p1_wr_addr_cnt, width: 6
  wire :mon_ch2_p1_wr_addr_cnt
  wire :ch3_cnt, width: 5
  wire :mon_ch3_cnt
  wire :ch3_p0_wr_addr_cnt, width: 6
  wire :mon_ch3_p0_wr_addr_cnt
  wire :ch3_p0_rd_addr_cnt, width: 6
  wire :mon_ch3_p0_rd_addr_cnt
  wire :ch3_p1_wr_addr_cnt, width: 6
  wire :mon_ch3_p1_wr_addr_cnt
  wire :cur_state, width: 2
  wire :dat_entries_d0, width: 15
  wire :dat_entries_d1, width: 15
  wire :dat_entries_d2, width: 15
  wire :dat_entries_d3, width: 15
  wire :dat_slices_d0, width: 14
  wire :dat_slices_d1, width: 14
  wire :dat_slices_d2, width: 14
  wire :dat_slices_d3, width: 14
  wire :dat_updt_d0
  wire :dat_updt_d1
  wire :dat_updt_d2
  wire :dat_updt_d3
  wire :data_bank, width: 6
  wire :data_batch, width: 6
  wire :data_entries, width: 18
  wire :data_height, width: 14
  wire :data_surface, width: 11
  wire :data_width, width: 16
  wire :data_width_sub_one, width: 15
  wire :dbg_is_last_reuse
  wire :dc_entry_onfly, width: 15
  wire :dc_rd_latency_cen
  wire :dc_rd_latency_clr
  wire :dc_rd_latency_dec
  wire :dc_rd_latency_inc
  wire :dc_rd_stall_cen
  wire :dc_rd_stall_clr
  wire :dc_rd_stall_inc
  wire :delay_cnt, width: 5
  wire :dma_rsp_size, width: 4
  wire :dma_rsp_size_cnt, width: 4
  wire :entry_per_batch_d2, width: 18
  wire :fetch_grain, width: 13
  wire :idx_base, width: 15
  wire :idx_batch_offset, width: 18
  wire :idx_ch_offset, width: 18
  wire :idx_grain_offset, width: 18
  wire :mon_idx_grain_offset
  wire :idx_h_offset, width: 18
  wire :is_blocking
  wire :is_req_grain_last_d1
  wire :is_req_grain_last_d2
  wire :last_data_bank, width: 5
  wire :last_dc
  wire :last_skip_data_rls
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
  wire :nxt_state, width: 2
  wire :outs_dp2reg_dc_rd_latency, width: 9
  wire :pending_req
  wire :pending_req_d1
  wire :pre_gen_sel
  wire :req_csm_sel
  wire :pre_reg_en_d2_g0
  wire :req_atomic_0_d3, width: 14
  wire :req_entry_0_d3, width: 18
  wire :req_pre_valid_0_d3
  wire :pre_reg_en_d2_g1
  wire :req_atomic_1_d3, width: 14
  wire :req_entry_1_d3, width: 18
  wire :req_pre_valid_1_d3
  wire :req_atomic_d2, width: 14
  wire :req_atm_cnt_0, width: 14
  wire :req_atm_cnt_1, width: 14
  wire :req_atm_cnt_2, width: 14
  wire :req_atm_cnt_3, width: 14
  wire :pre_valid_d1
  wire :pre_valid_d2
  wire :req_atm_sel, width: 2
  wire :req_batch_cnt, width: 5
  wire :req_ch_cnt, width: 11
  wire :mon_req_ch_cnt
  wire :req_ch_idx_d1, width: 2
  wire :req_cur_ch, width: 3
  wire :req_cur_grain_d1, width: 14
  wire :req_cur_grain_d2, width: 14
  wire :req_height_cnt_d1, width: 14
  wire :req_size_d1, width: 4
  wire :req_size_out_d1, width: 3
  wire :req_valid_d1
  wire :rsp_all_h_cnt, width: 14
  wire :rsp_batch_cnt, width: 5
  wire :rsp_batch_entry_init, width: 18
  wire :rsp_batch_entry_last, width: 18
  wire :rsp_ch_cnt, width: 11
  wire :mon_rsp_ch_cnt
  wire :rsp_cur_ch, width: 3
  wire :rsp_cur_grain, width: 13
  wire :rsp_entry_init, width: 18
  wire :rsp_entry_last, width: 18
  wire :rsp_h_cnt, width: 12
  wire :rsp_rd_ch2ch3
  wire :rsp_slice_init, width: 14
  wire :rsp_slice_last, width: 14
  wire :rsp_w_cnt, width: 16
  wire :mon_rsp_w_cnt
  wire :slcg_dc_gate_d1, width: 2
  wire :slcg_dc_gate_d2, width: 2
  wire :slcg_dc_gate_d3, width: 2
  wire :stl_adv
  wire :stl_cnt_cur, width: 32
  wire :stl_cnt_dec, width: 34
  wire :stl_cnt_ext, width: 34
  wire :stl_cnt_inc, width: 34
  wire :stl_cnt_mod, width: 34
  wire :stl_cnt_new, width: 34
  wire :stl_cnt_nxt, width: 34
  wire :cbuf_idx_inc, width: 16
  wire :cbuf_idx_w, width: 17
  wire :cbuf_is_ready_w
  wire :cbuf_wr_en_d0
  wire :cbuf_wr_info_pd, width: 12
  wire :cbuf_wr_info_pd_d0, width: 12
  wire :ch0_aval
  wire :ch0_cnt_add, width: 2
  wire :ch0_cnt_sub, width: 3
  wire :ch0_p0_rd_addr, width: 8
  wire :ch0_p0_wr_addr, width: 8
  wire :ch0_p1_rd_addr, width: 8
  wire :ch0_p1_wr_addr, width: 8
  wire :ch0_rd_addr_cnt_reg_en
  wire :ch0_wr_addr_cnt_reg_en
  wire :ch1_aval
  wire :ch1_cnt_add, width: 2
  wire :ch1_cnt_sub, width: 3
  wire :ch1_cnt_w, width: 5
  wire :ch1_p0_wr_addr, width: 8
  wire :ch1_p0_rd_addr, width: 8
  wire :ch1_p1_rd_addr, width: 8
  wire :ch1_p1_wr_addr, width: 8
  wire :ch1_rd_addr_cnt_reg_en
  wire :ch1_wr_addr_cnt_reg_en
  wire :ch2_aval
  wire :ch2_cnt_add, width: 2
  wire :ch2_cnt_sub, width: 3
  wire :ch2_cnt_w, width: 5
  wire :ch2_p0_rd_addr, width: 8
  wire :ch2_p0_wr_addr, width: 8
  wire :ch2_p1_wr_addr, width: 8
  wire :ch2_rd_addr_cnt_reg_en
  wire :ch2_wr_addr_cnt_reg_en
  wire :ch3_aval
  wire :ch3_cnt_add, width: 2
  wire :ch3_cnt_sub, width: 3
  wire :ch3_cnt_w, width: 5
  wire :ch3_p0_wr_addr, width: 8
  wire :ch3_p0_rd_addr, width: 8
  wire :ch3_p1_wr_addr, width: 8
  wire :ch3_rd_addr_cnt_reg_en
  wire :ch3_wr_addr_cnt_reg_en
  wire :csm_reg_en
  wire :cur_atm_done
  wire :data_entries_w, width: 18
  wire :data_height_w, width: 14
  wire :data_surface_inc, width: 11
  wire :data_surface_w, width: 11
  wire :data_width_sub_one_w, width: 15
  wire :dbg_is_last_reuse_w
  wire :dc2status_state_w, width: 2
  wire :dc_en
  wire :dc_entry_onfly_add, width: 15
  wire :dc_entry_onfly_sub, width: 15
  wire :dc_entry_onfly_w, width: 15
  wire :delay_cnt_end, width: 5
  wire :dma_rd_req_addr_f, width: 64
  wire :dma_rd_req_addr, width: 32
  wire :dma_rd_req_pd, width: 47
  wire :dma_rd_req_rdy
  wire :dma_rd_req_size, width: 16
  wire :dma_rd_req_type
  wire :dma_rd_req_vld
  wire :dma_rd_rsp_pd, width: 65
  wire :dma_rd_rsp_data, width: 64
  wire :dma_rd_rsp_mask
  wire :dma_rsp_data_p0, width: 64
  wire :dma_rd_rsp_rdy
  wire :dma_rd_rsp_vld
  wire :dma_req_fifo_data, width: 6
  wire :dma_req_fifo_ready
  wire :dma_req_fifo_req
  wire :dma_rsp_ch_idx, width: 2
  wire :dma_rsp_fifo_data, width: 6
  wire :dma_rsp_fifo_ready
  wire :dma_rsp_fifo_req
  wire :dma_rsp_size_cnt_inc, width: 4
  wire :dma_rsp_size_cnt_w, width: 4
  wire :dp2reg_dc_rd_stall_dec
  wire :entry_per_batch, width: 18
  wire :entry_required, width: 18
  wire :fetch_done
  wire :fetch_grain_w, width: 13
  wire :idx_batch_offset_w, width: 18
  wire :idx_ch_offset_w, width: 18
  wire :idx_h_offset_w, width: 18
  wire :idx_w_offset_add, width: 15
  wire :is_atm_done, width: 4
  wire :is_cbuf_idx_wrap
  wire :is_data_normal
  wire :is_dc
  wire :is_done
  wire :is_feature
  wire :is_first_running
  wire :is_free_entries_enough
  wire :is_idle
  wire :is_nxt_running
  wire :is_packed_1x1
  wire :is_pending
  wire :is_req_atm_end
  wire :is_req_atm_sel_end
  wire :is_req_batch_end
  wire :is_req_ch_end
  wire :is_req_grain_last
  wire :is_rsp_all_h_end
  wire :is_rsp_batch_end
  wire :is_rsp_ch0
  wire :is_rsp_ch1
  wire :is_rsp_ch2
  wire :is_rsp_ch3
  wire :is_rsp_ch_end
  wire :is_rsp_done
  wire :is_rsp_h_end
  wire :is_rsp_w_end
  wire :is_running
  wire :is_w_cnt_div2
  wire :is_w_cnt_div4
  wire :layer_st
  wire :ltc_1_dec
  wire :ltc_1_inc
  wire :ltc_2_dec
  wire :ltc_2_inc
  wire :mode_match
  wire :mon_cbuf_idx_inc, width: 3
  wire :mon_cbuf_idx_w, width: 2
  wire :mon_ch1_cnt_w
  wire :mon_ch2_cnt_w
  wire :mon_ch3_cnt_w
  wire :mon_data_entries_w
  wire :mon_dc_entry_onfly_w
  wire :mon_dma_rsp_size_cnt_inc
  wire :mon_entry_per_batch, width: 6
  wire :mon_entry_required, width: 14
  wire :mon_fetch_grain_w
  wire :mon_idx_batch_offset_w
  wire :mon_idx_ch_offset_w
  wire :mon_idx_h_offset_w
  wire :mon_req_addr
  wire :mon_req_addr_base_inc
  wire :mon_req_addr_batch_base_inc
  wire :mon_req_addr_ch_base_inc
  wire :mon_req_addr_grain_base_inc
  wire :mon_req_atm_cnt_inc
  wire :mon_req_atm_left
  wire :mon_req_atm_size_addr_limit
  wire :mon_req_atm_size_out, width: 2
  wire :mon_req_ch_left_w
  wire :mon_req_cur_atomic, width: 16
  wire :mon_req_height_cnt_d1
  wire :mon_req_slice_left
  wire :mon_rsp_all_h_cnt_inc
  wire :mon_rsp_all_h_left_w
  wire :mon_rsp_ch_cnt_inc
  wire :mon_rsp_ch_left_w
  wire :need_pending
  wire :rsp_rd_more_atmm, width: 3
  wire :p0_wr_en
  wire :p0_wr_addr, width: 8
  wire :p0_rd_en_w
  wire :p0_rd_addr_w, width: 8
  wire :pending_req_end
  wire :pre_ready
  wire :pre_ready_d1
  wire :pre_ready_d2
  wire :pre_reg_en
  wire :pre_reg_en_d1
  wire :pre_reg_en_d2
  wire :pre_reg_en_d2_init
  wire :pre_reg_en_d2_last
  wire :rd_req_rdyi
  wire :req_addr, width: 61
  wire :req_addr_d1, width: 61
  wire :req_addr_base_inc, width: 61
  wire :req_addr_base_w, width: 61
  wire :req_addr_base, width: 61
  wire :req_addr_batch_base_inc, width: 61
  wire :req_addr_batch_base_w, width: 61
  wire :req_addr_ori, width: 61
  wire :req_addr_ch_base_inc, width: 61
  wire :req_addr_ch_base_w, width: 61
  wire :req_addr_grain_base_inc, width: 61
  wire :req_addr_grain_base_w, width: 61
  wire :req_addr_batch_base, width: 61
  wire :req_addr_ch_base, width: 61
  wire :req_addr_grain_base, width: 61
  wire :grain_addr_w, width: 41
  wire :grain_addr, width: 41
  wire :req_addr_ch_base_add, width: 31
  wire :req_atm, width: 14
  wire :req_atm_cnt, width: 14
  wire :req_atm_cnt_0_w, width: 14
  wire :req_atm_cnt_1_w, width: 14
  wire :req_atm_cnt_2_w, width: 14
  wire :req_atm_cnt_3_w, width: 14
  wire :req_atm_cnt_inc, width: 14
  wire :req_atm_left, width: 14
  wire :req_atm_reg_en
  wire :req_atm_reg_en_0
  wire :req_atm_reg_en_1
  wire :req_atm_reg_en_2
  wire :req_atm_reg_en_3
  wire :req_atm_size, width: 4
  wire :req_atm_size_addr_limit, width: 4
  wire :req_atm_size_out, width: 3
  wire :req_batch_reg_en
  wire :req_ch_left_w, width: 11
  wire :req_ch_mode, width: 3
  wire :req_ch_reg_en
  wire :req_cur_atomic, width: 14
  wire :req_cur_grain_w, width: 14
  wire :req_entry, width: 15
  wire :req_grain_reg_en
  wire :req_pre_valid
  wire :req_pre_valid_0_w
  wire :req_pre_valid_1_w
  wire :req_ready_d0
  wire :req_ready_d1
  wire :req_reg_en
  wire :req_slice_left, width: 14
  wire :req_valid_d0
  wire :required_entries, width: 16
  wire :rsp_all_h_cnt_inc, width: 14
  wire :rsp_all_h_left_w, width: 14
  wire :rsp_all_h_reg_en
  wire :rsp_batch_reg_en
  wire :rsp_ch0_rd_one
  wire :rsp_ch0_rd_size, width: 3
  wire :rsp_ch_cnt_inc, width: 11
  wire :rsp_ch_left_w, width: 11
  wire :rsp_ch_mode, width: 3
  wire :rsp_ch_reg_en
  wire :rsp_cur_ch_w, width: 3
  wire :rsp_cur_grain_w, width: 13
  wire :rsp_entry, width: 18
  wire :rsp_h_reg_en
  wire :rsp_rd_en
  wire :rsp_slice, width: 14
  wire :rsp_w_cnt_add, width: 3
  wire :rsp_w_left1
  wire :rsp_w_left2
  wire :rsp_w_left3
  wire :rsp_w_left4
  wire :rsp_w_reg_en
  wire :slcg_dc_en_w
  wire :slcg_dc_gate_w, width: 2
  wire :data_width_inc, width: 14
  wire :data_surface_dec, width: 11
  wire :mon_data_surface_dec
  wire :active_atom_num, width: 2
  wire :data_surface_dec_1, width: 11
  wire :mon_data_surface_dec_1
  wire :mon_data_width_dec2
  wire :data_width_dec2, width: 16
  wire :mon_data_width_dec3
  wire :data_width_dec3, width: 16
  wire :mon_data_width_dec4
  wire :data_width_dec4, width: 16
  wire :mon_width_dec
  wire :width_dec, width: 16
  wire :u_fifo_rd_data, width: 6
  wire :is_atm_done_0_0
  wire :is_atm_done_1_1
  wire :is_atm_done_2_2
  wire :is_atm_done_3_3
  wire :dma_rd_req_pd_46_32, width: 15

  instance :NV_NVDLA_PDP_RDMA_rdreq, NvNvdlaDmaifRdreq
  port :nvdla_core_clk => [:NV_NVDLA_PDP_RDMA_rdreq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_PDP_RDMA_rdreq, :nvdla_core_rstn]
  port :reg2dp_datain_ram_type => [:NV_NVDLA_PDP_RDMA_rdreq, :reg2dp_src_ram_type]
  port [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_pd] => :dc_dat2mcif_rd_req_pd
  port [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_valid] => :dc_dat2mcif_rd_req_valid
  port :dc_dat2mcif_rd_req_ready => [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_ready]
  port :dma_rd_req_pd => [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_pd]
  port :dma_rd_req_vld => [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_vld]
  port [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_rdy] => :dma_rd_req_rdy

  instance :NV_NVDLA_PDP_RDMA_rdrsp, NvNvdlaDmaifRdrsp
  port :nvdla_core_clk => [:NV_NVDLA_PDP_RDMA_rdrsp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_PDP_RDMA_rdrsp, :nvdla_core_rstn]
  port :mcif2dc_dat_rd_rsp_pd => [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_pd]
  port :mcif2dc_dat_rd_rsp_valid => [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_valid]
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_ready] => :mcif2dc_dat_rd_rsp_ready
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_pd] => :dma_rd_rsp_pd
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_pvld] => :dma_rd_rsp_vld
  port :dma_rd_rsp_rdy => [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_prdy]

  instance :u_fifo, NvNvdlaCdmaDcFifo
  port :nvdla_core_clk => [:u_fifo, :clk]
  port :nvdla_core_rstn => [:u_fifo, :reset_]
  port [:u_fifo, :wr_ready] => :dma_req_fifo_ready
  port :dma_req_fifo_req => [:u_fifo, :wr_req]
  port :dma_req_fifo_data => [:u_fifo, :wr_data]
  port :dma_rsp_fifo_ready => [:u_fifo, :rd_ready]
  port [:u_fifo, :rd_req] => :dma_rsp_fifo_req
  port [:u_fifo, :rd_data] => :u_fifo_rd_data
  port :pwrbus_ram_pd => [:u_fifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_state: DC_STATE_IDLE } do
    cur_state <= nxt_state
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { delay_cnt: 0 } do
    delay_cnt <= mux((~is_running), lit(0, width: 5), mux(is_rsp_done, (delay_cnt + lit(1, width: 5)).resize(5), delay_cnt))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc2status_state: 0 } do
    dc2status_state <= dc2status_state_w
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_dc: 0 } do
    last_dc <= mux(((reg2dp_op_en & is_idle) == lit(1, width: 1)), dc_en, last_dc)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_data_bank: 31 } do
    last_data_bank <= mux(((reg2dp_op_en & is_idle) == lit(1, width: 1)), reg2dp_data_bank, last_data_bank)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_skip_data_rls: 0 } do
    last_skip_data_rls <= mux(((reg2dp_op_en & is_idle) == lit(1, width: 1)), (dc_en & reg2dp_skip_data_rls), last_skip_data_rls)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pending_req: 0 } do
    pending_req <= sc2cdma_dat_pending_req
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pending_req_d1: 0 } do
    pending_req_d1 <= pending_req
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_dc_gate_d1: 3 } do
    slcg_dc_gate_d1 <= slcg_dc_gate_w
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_dc_gate_d2: 3 } do
    slcg_dc_gate_d2 <= slcg_dc_gate_d1
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_dc_gate_d3: 3 } do
    slcg_dc_gate_d3 <= slcg_dc_gate_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_width: 0 } do
    _data_width_1 = mux(is_packed_1x1, cat(lit(0, width: 5), data_surface_inc), cat(lit(0, width: 2), data_width_inc))
    data_width <= mux(layer_st, _data_width_1, data_width)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_width_sub_one: 0 } do
    data_width_sub_one <= mux((layer_st == lit(1, width: 1)), data_width_sub_one_w, data_width_sub_one)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_height: 0 } do
    data_height <= mux((layer_st == lit(1, width: 1)), data_height_w, data_height)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_batch: 0 } do
    data_batch <= mux((layer_st == lit(1, width: 1)), (reg2dp_batches.resize(6) + lit(1, width: 6)).resize(6), data_batch)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_entries: 0 } do
    data_entries <= mux((layer_st == lit(1, width: 1)), data_entries_w, data_entries)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { fetch_grain: 0 } do
    fetch_grain <= mux((layer_st == lit(1, width: 1)), fetch_grain_w, fetch_grain)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_surface: 0 } do
    data_surface <= mux((layer_st == lit(1, width: 1)), data_surface_w, data_surface)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { grain_addr: 0 } do
    grain_addr <= mux((layer_st == lit(1, width: 1)), grain_addr_w, grain_addr)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_bank: 0 } do
    data_bank <= mux((layer_st == lit(1, width: 1)), (reg2dp_data_bank.resize(6) + lit(1, width: 6)).resize(6), data_bank)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_height_cnt_d1: 0, mon_req_height_cnt_d1: 0 } do
    _req_height_cnt_d1_2 = mux(pre_reg_en, (req_height_cnt_d1.resize(15) + req_cur_grain_w.resize(15)).resize(15)[13..0], req_height_cnt_d1)
    req_height_cnt_d1 <= mux(layer_st, lit(0, width: 14), _req_height_cnt_d1_2)
    _mon_req_height_cnt_d1_3 = mux(pre_reg_en, (req_height_cnt_d1.resize(15) + req_cur_grain_w.resize(15)).resize(15)[14], mon_req_height_cnt_d1)
    mon_req_height_cnt_d1 <= mux(layer_st, lit(0, width: 1), _mon_req_height_cnt_d1_3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_cur_grain_d1: 0 } do
    req_cur_grain_d1 <= mux((pre_reg_en == lit(1, width: 1)), req_cur_grain_w, req_cur_grain_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_req_grain_last_d1: 0 } do
    is_req_grain_last_d1 <= mux((pre_reg_en == lit(1, width: 1)), is_req_grain_last, is_req_grain_last_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_valid_d1: 0 } do
    _pre_valid_d1_4 = mux((req_height_cnt_d1 != data_height), lit(1, width: 1), mux(pre_ready_d1, lit(0, width: 1), pre_valid_d1))
    pre_valid_d1 <= mux((~is_running), lit(0, width: 1), _pre_valid_d1_4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_atomic_d2: 0 } do
    req_atomic_d2 <= mux((pre_reg_en_d1 == lit(1, width: 1)), req_cur_atomic, req_atomic_d2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { entry_per_batch_d2: 0 } do
    entry_per_batch_d2 <= mux((pre_reg_en_d1 == lit(1, width: 1)), entry_per_batch, entry_per_batch_d2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_cur_grain_d2: 0 } do
    req_cur_grain_d2 <= mux((pre_reg_en_d1 == lit(1, width: 1)), req_cur_grain_d1, req_cur_grain_d2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_req_grain_last_d2: 0 } do
    is_req_grain_last_d2 <= mux((pre_reg_en_d1 == lit(1, width: 1)), is_req_grain_last_d1, is_req_grain_last_d2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_valid_d2: 0 } do
    pre_valid_d2 <= mux((~is_running), lit(0, width: 1), mux(pre_valid_d1, lit(1, width: 1), mux(pre_ready_d2, lit(0, width: 1), pre_valid_d2)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_atomic_0_d3: 0 } do
    req_atomic_0_d3 <= mux((pre_reg_en_d2_g0 == lit(1, width: 1)), req_atomic_d2, req_atomic_0_d3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_atomic_1_d3: 0 } do
    req_atomic_1_d3 <= mux((pre_reg_en_d2_g1 == lit(1, width: 1)), req_atomic_d2, req_atomic_1_d3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_entry_0_d3: 0 } do
    req_entry_0_d3 <= mux((pre_reg_en_d2_g0 == lit(1, width: 1)), entry_required, req_entry_0_d3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_entry_1_d3: 0 } do
    req_entry_1_d3 <= mux((pre_reg_en_d2_g1 == lit(1, width: 1)), entry_required, req_entry_1_d3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_entry_init: 0 } do
    rsp_entry_init <= mux((pre_reg_en_d2_init == lit(1, width: 1)), entry_required, rsp_entry_init)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_entry_last: 0 } do
    rsp_entry_last <= mux((pre_reg_en_d2_last == lit(1, width: 1)), entry_required, rsp_entry_last)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_batch_entry_init: 0 } do
    rsp_batch_entry_init <= mux((pre_reg_en_d2_init == lit(1, width: 1)), entry_per_batch_d2, rsp_batch_entry_init)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_batch_entry_last: 0 } do
    rsp_batch_entry_last <= mux((pre_reg_en_d2_last == lit(1, width: 1)), entry_per_batch_d2, rsp_batch_entry_last)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_slice_init: 0 } do
    rsp_slice_init <= mux((pre_reg_en_d2_init == lit(1, width: 1)), req_cur_grain_d2, rsp_slice_init)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_slice_last: 0 } do
    rsp_slice_last <= mux((pre_reg_en_d2_last == lit(1, width: 1)), req_cur_grain_d2, rsp_slice_last)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_gen_sel: 0 } do
    pre_gen_sel <= mux((~is_running), lit(0, width: 1), mux(pre_reg_en_d2, (pre_gen_sel + lit(1, width: 1)).resize(1), pre_gen_sel))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_csm_sel: 0 } do
    req_csm_sel <= mux((~is_running), lit(0, width: 1), mux(csm_reg_en, (req_csm_sel + lit(1, width: 1)).resize(1), req_csm_sel))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pre_valid_0_d3: 0 } do
    req_pre_valid_0_d3 <= req_pre_valid_0_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pre_valid_1_d3: 0 } do
    req_pre_valid_1_d3 <= req_pre_valid_1_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_batch_cnt: 0 } do
    _req_batch_cnt_5 = mux(req_batch_reg_en, mux(is_req_batch_end, lit(0, width: 5), (req_batch_cnt + lit(1, width: 5)).resize(5)), req_batch_cnt)
    req_batch_cnt <= mux(layer_st, lit(0, width: 5), _req_batch_cnt_5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_ch_cnt: 0, mon_req_ch_cnt: 0 } do
    _req_ch_cnt_6 = mux(is_req_ch_end, lit(0, width: 11), (req_ch_cnt.resize(12) + cat(lit(0, width: 8), req_cur_ch).resize(12)).resize(12)[10..0])
    req_ch_cnt <= mux(layer_st, lit(0, width: 11), mux(req_ch_reg_en, _req_ch_cnt_6, req_ch_cnt))
    _mon_req_ch_cnt_7 = mux(is_req_ch_end, lit(0, width: 1), (req_ch_cnt.resize(12) + cat(lit(0, width: 8), req_cur_ch).resize(12)).resize(12)[11])
    mon_req_ch_cnt <= mux(layer_st, lit(0, width: 1), mux(req_ch_reg_en, _mon_req_ch_cnt_7, mon_req_ch_cnt))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_cur_ch: 0 } do
    _req_cur_ch_8 = mux((req_ch_left_w > cat(lit(0, width: 1).replicate(8), req_ch_mode)), req_ch_mode, req_ch_left_w[2..0])
    req_cur_ch <= mux((layer_st | req_ch_reg_en), _req_cur_ch_8, req_cur_ch)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_atm_sel: 0 } do
    _req_atm_sel_9 = mux((is_req_atm_sel_end | is_req_atm_end), lit(0, width: 2), (req_atm_sel + lit(1, width: 2)).resize(2))
    req_atm_sel <= mux((~is_running), lit(0, width: 2), mux(req_atm_reg_en, _req_atm_sel_9, req_atm_sel))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_atm_cnt_0: 0 } do
    req_atm_cnt_0 <= mux(((layer_st | req_atm_reg_en_0) == lit(1, width: 1)), req_atm_cnt_0_w, req_atm_cnt_0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_atm_cnt_1: 0 } do
    req_atm_cnt_1 <= mux(((layer_st | req_atm_reg_en_1) == lit(1, width: 1)), req_atm_cnt_1_w, req_atm_cnt_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_atm_cnt_2: 0 } do
    req_atm_cnt_2 <= mux(((layer_st | req_atm_reg_en_2) == lit(1, width: 1)), req_atm_cnt_2_w, req_atm_cnt_2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_atm_cnt_3: 0 } do
    req_atm_cnt_3 <= mux(((layer_st | req_atm_reg_en_3) == lit(1, width: 1)), req_atm_cnt_3_w, req_atm_cnt_3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_addr_grain_base: 0 } do
    req_addr_grain_base <= mux(((is_first_running | req_grain_reg_en) == lit(1, width: 1)), req_addr_grain_base_w, req_addr_grain_base)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_addr_batch_base: 0 } do
    req_addr_batch_base <= mux(((is_first_running | req_batch_reg_en) == lit(1, width: 1)), req_addr_batch_base_w, req_addr_batch_base)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_addr_ch_base: 0 } do
    req_addr_ch_base <= mux(((is_first_running | req_ch_reg_en) == lit(1, width: 1)), req_addr_ch_base_w, req_addr_ch_base)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_addr_base: 0 } do
    req_addr_base <= mux(((is_first_running | req_atm_reg_en) == lit(1, width: 1)), req_addr_base_w, req_addr_base)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_valid_d1: 0 } do
    req_valid_d1 <= mux((~is_running), lit(0, width: 1), mux(req_valid_d0, lit(1, width: 1), mux(req_ready_d1, lit(0, width: 1), req_valid_d1)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_addr_d1: 0 } do
    req_addr_d1 <= mux((req_reg_en == lit(1, width: 1)), req_addr, req_addr_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_size_d1: 0 } do
    req_size_d1 <= mux((req_reg_en == lit(1, width: 1)), req_atm_size, req_size_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_size_out_d1: 0 } do
    req_size_out_d1 <= mux((req_reg_en == lit(1, width: 1)), req_atm_size_out, req_size_out_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_ch_idx_d1: 0 } do
    req_ch_idx_d1 <= mux((req_reg_en == lit(1, width: 1)), req_atm_sel, req_ch_idx_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dma_rsp_size_cnt: 0 } do
    dma_rsp_size_cnt <= mux(((dma_rd_rsp_vld & (~is_blocking)) == lit(1, width: 1)), dma_rsp_size_cnt_w, dma_rsp_size_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch0_p0_wr_addr_cnt: 0, mon_ch0_p0_wr_addr_cnt: 0, ch0_p1_wr_addr_cnt: 1, mon_ch0_p1_wr_addr_cnt: 0 } do
    _ch0_p0_wr_addr_cnt_10 = (ch0_p0_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[5..0]
    ch0_p0_wr_addr_cnt <= mux(layer_st, lit(0, width: 6), mux(ch0_wr_addr_cnt_reg_en, _ch0_p0_wr_addr_cnt_10, ch0_p0_wr_addr_cnt))
    _mon_ch0_p0_wr_addr_cnt_11 = mux(ch0_wr_addr_cnt_reg_en, (ch0_p0_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[6], mon_ch0_p0_wr_addr_cnt)
    mon_ch0_p0_wr_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch0_p0_wr_addr_cnt_11)
    _ch0_p1_wr_addr_cnt_12 = (ch0_p1_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[5..0]
    ch0_p1_wr_addr_cnt <= mux(layer_st, lit(1, width: 6), mux(ch0_wr_addr_cnt_reg_en, _ch0_p1_wr_addr_cnt_12, ch0_p1_wr_addr_cnt))
    _mon_ch0_p1_wr_addr_cnt_13 = mux(ch0_wr_addr_cnt_reg_en, (ch0_p1_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[6], mon_ch0_p1_wr_addr_cnt)
    mon_ch0_p1_wr_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch0_p1_wr_addr_cnt_13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch1_p0_wr_addr_cnt: 0, mon_ch1_p0_wr_addr_cnt: 0, ch1_p1_wr_addr_cnt: 1, mon_ch1_p1_wr_addr_cnt: 0 } do
    _ch1_p0_wr_addr_cnt_14 = (ch1_p0_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[5..0]
    ch1_p0_wr_addr_cnt <= mux(layer_st, lit(0, width: 6), mux(ch1_wr_addr_cnt_reg_en, _ch1_p0_wr_addr_cnt_14, ch1_p0_wr_addr_cnt))
    _mon_ch1_p0_wr_addr_cnt_15 = mux(ch1_wr_addr_cnt_reg_en, (ch1_p0_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[6], mon_ch1_p0_wr_addr_cnt)
    mon_ch1_p0_wr_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch1_p0_wr_addr_cnt_15)
    _ch1_p1_wr_addr_cnt_16 = (ch1_p1_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[5..0]
    ch1_p1_wr_addr_cnt <= mux(layer_st, lit(1, width: 6), mux(ch1_wr_addr_cnt_reg_en, _ch1_p1_wr_addr_cnt_16, ch1_p1_wr_addr_cnt))
    _mon_ch1_p1_wr_addr_cnt_17 = mux(ch1_wr_addr_cnt_reg_en, (ch1_p1_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[6], mon_ch1_p1_wr_addr_cnt)
    mon_ch1_p1_wr_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch1_p1_wr_addr_cnt_17)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch2_p0_wr_addr_cnt: 0, mon_ch2_p0_wr_addr_cnt: 0, ch2_p1_wr_addr_cnt: 1, mon_ch2_p1_wr_addr_cnt: 0 } do
    _ch2_p0_wr_addr_cnt_18 = (ch2_p0_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[5..0]
    ch2_p0_wr_addr_cnt <= mux(layer_st, lit(0, width: 6), mux(ch2_wr_addr_cnt_reg_en, _ch2_p0_wr_addr_cnt_18, ch2_p0_wr_addr_cnt))
    _mon_ch2_p0_wr_addr_cnt_19 = mux(ch2_wr_addr_cnt_reg_en, (ch2_p0_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[6], mon_ch2_p0_wr_addr_cnt)
    mon_ch2_p0_wr_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch2_p0_wr_addr_cnt_19)
    _ch2_p1_wr_addr_cnt_20 = (ch2_p1_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[5..0]
    ch2_p1_wr_addr_cnt <= mux(layer_st, lit(1, width: 6), mux(ch2_wr_addr_cnt_reg_en, _ch2_p1_wr_addr_cnt_20, ch2_p1_wr_addr_cnt))
    _mon_ch2_p1_wr_addr_cnt_21 = mux(ch2_wr_addr_cnt_reg_en, (ch2_p1_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[6], mon_ch2_p1_wr_addr_cnt)
    mon_ch2_p1_wr_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch2_p1_wr_addr_cnt_21)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch3_p0_wr_addr_cnt: 0, mon_ch3_p0_wr_addr_cnt: 0, ch3_p1_wr_addr_cnt: 1, mon_ch3_p1_wr_addr_cnt: 0 } do
    _ch3_p0_wr_addr_cnt_22 = (ch3_p0_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[5..0]
    ch3_p0_wr_addr_cnt <= mux(layer_st, lit(0, width: 6), mux(ch3_wr_addr_cnt_reg_en, _ch3_p0_wr_addr_cnt_22, ch3_p0_wr_addr_cnt))
    _mon_ch3_p0_wr_addr_cnt_23 = mux(ch3_wr_addr_cnt_reg_en, (ch3_p0_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[6], mon_ch3_p0_wr_addr_cnt)
    mon_ch3_p0_wr_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch3_p0_wr_addr_cnt_23)
    _ch3_p1_wr_addr_cnt_24 = (ch3_p1_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[5..0]
    ch3_p1_wr_addr_cnt <= mux(layer_st, lit(1, width: 6), mux(ch3_wr_addr_cnt_reg_en, _ch3_p1_wr_addr_cnt_24, ch3_p1_wr_addr_cnt))
    _mon_ch3_p1_wr_addr_cnt_25 = mux(ch3_wr_addr_cnt_reg_en, (ch3_p1_wr_addr_cnt.resize(7) + cat(lit(0, width: 4), active_atom_num).resize(7)).resize(7)[6], mon_ch3_p1_wr_addr_cnt)
    mon_ch3_p1_wr_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch3_p1_wr_addr_cnt_25)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch0_cnt: 0, mon_ch0_cnt: 0 } do
    _ch0_cnt_26 = mux((ch0_wr_addr_cnt_reg_en | ch0_rd_addr_cnt_reg_en), ((ch0_cnt.resize(6) + ch0_cnt_add.resize(6)).resize(6) - ch0_cnt_sub.resize(6))[4..0], ch0_cnt)
    ch0_cnt <= mux(layer_st, lit(0, width: 5), _ch0_cnt_26)
    _mon_ch0_cnt_27 = mux((ch0_wr_addr_cnt_reg_en | ch0_rd_addr_cnt_reg_en), ((ch0_cnt.resize(6) + ch0_cnt_add.resize(6)).resize(6) - ch0_cnt_sub.resize(6))[5], mon_ch0_cnt)
    mon_ch0_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch0_cnt_27)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch1_cnt: 0, mon_ch1_cnt: 0 } do
    _ch1_cnt_28 = mux((ch1_wr_addr_cnt_reg_en | ch1_rd_addr_cnt_reg_en), ((ch1_cnt.resize(6) + ch1_cnt_add.resize(6)).resize(6) - ch1_cnt_sub.resize(6))[4..0], ch1_cnt)
    ch1_cnt <= mux(layer_st, lit(0, width: 5), _ch1_cnt_28)
    _mon_ch1_cnt_29 = mux((ch1_wr_addr_cnt_reg_en | ch1_rd_addr_cnt_reg_en), ((ch1_cnt.resize(6) + ch1_cnt_add.resize(6)).resize(6) - ch1_cnt_sub.resize(6))[5], mon_ch1_cnt)
    mon_ch1_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch1_cnt_29)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch2_cnt: 0, mon_ch2_cnt: 0 } do
    _ch2_cnt_30 = mux((ch2_wr_addr_cnt_reg_en | ch2_rd_addr_cnt_reg_en), ((ch2_cnt.resize(6) + ch2_cnt_add.resize(6)).resize(6) - ch2_cnt_sub.resize(6))[4..0], ch2_cnt)
    ch2_cnt <= mux(layer_st, lit(0, width: 5), _ch2_cnt_30)
    _mon_ch2_cnt_31 = mux((ch2_wr_addr_cnt_reg_en | ch2_rd_addr_cnt_reg_en), ((ch2_cnt.resize(6) + ch2_cnt_add.resize(6)).resize(6) - ch2_cnt_sub.resize(6))[5], mon_ch2_cnt)
    mon_ch2_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch2_cnt_31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch3_cnt: 0, mon_ch3_cnt: 0 } do
    _ch3_cnt_32 = mux((ch3_wr_addr_cnt_reg_en | ch3_rd_addr_cnt_reg_en), ((ch3_cnt.resize(6) + ch3_cnt_add.resize(6)).resize(6) - ch3_cnt_sub.resize(6))[4..0], ch3_cnt)
    ch3_cnt <= mux(layer_st, lit(0, width: 5), _ch3_cnt_32)
    _mon_ch3_cnt_33 = mux((ch3_wr_addr_cnt_reg_en | ch3_rd_addr_cnt_reg_en), ((ch3_cnt.resize(6) + ch3_cnt_add.resize(6)).resize(6) - ch3_cnt_sub.resize(6))[5], mon_ch3_cnt)
    mon_ch3_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch3_cnt_33)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_all_h_cnt: 0 } do
    rsp_all_h_cnt <= mux(layer_st, lit(0, width: 14), mux(rsp_all_h_reg_en, rsp_all_h_cnt_inc, rsp_all_h_cnt))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_cur_grain: 0 } do
    rsp_cur_grain <= mux(((layer_st | rsp_all_h_reg_en) == lit(1, width: 1)), rsp_cur_grain_w, rsp_cur_grain)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_batch_cnt: 0 } do
    _rsp_batch_cnt_34 = mux(rsp_batch_reg_en, mux(is_rsp_batch_end, lit(0, width: 5), (rsp_batch_cnt + lit(1, width: 5)).resize(5)), rsp_batch_cnt)
    rsp_batch_cnt <= mux(layer_st, lit(0, width: 5), _rsp_batch_cnt_34)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_ch_cnt: 0, mon_rsp_ch_cnt: 0 } do
    _rsp_ch_cnt_35 = mux(is_rsp_ch_end, lit(0, width: 11), (rsp_ch_cnt.resize(12) + rsp_cur_ch.resize(12)).resize(12)[10..0])
    rsp_ch_cnt <= mux(layer_st, lit(0, width: 11), mux(rsp_ch_reg_en, _rsp_ch_cnt_35, rsp_ch_cnt))
    _mon_rsp_ch_cnt_36 = mux(is_rsp_ch_end, lit(0, width: 1), (rsp_ch_cnt.resize(12) + rsp_cur_ch.resize(12)).resize(12)[11])
    mon_rsp_ch_cnt <= mux(layer_st, lit(0, width: 1), mux(rsp_ch_reg_en, _mon_rsp_ch_cnt_36, mon_rsp_ch_cnt))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_cur_ch: 0 } do
    rsp_cur_ch <= mux(((layer_st | rsp_ch_reg_en) == lit(1, width: 1)), rsp_cur_ch_w, rsp_cur_ch)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_h_cnt: 0 } do
    _rsp_h_cnt_37 = mux(rsp_h_reg_en, mux(is_rsp_h_end, lit(0, width: 12), (rsp_h_cnt + lit(1, width: 12)).resize(12)), rsp_h_cnt)
    rsp_h_cnt <= mux(layer_st, lit(0, width: 12), _rsp_h_cnt_37)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_w_cnt: 0, mon_rsp_w_cnt: 0 } do
    _rsp_w_cnt_38 = mux(is_rsp_w_end, lit(0, width: 16), (rsp_w_cnt.resize(17) + rsp_w_cnt_add.resize(17)).resize(17)[15..0])
    rsp_w_cnt <= mux(layer_st, lit(0, width: 16), mux(rsp_w_reg_en, _rsp_w_cnt_38, rsp_w_cnt))
    _mon_rsp_w_cnt_39 = mux(is_rsp_w_end, lit(0, width: 1), (rsp_w_cnt.resize(17) + rsp_w_cnt_add.resize(17)).resize(17)[16])
    mon_rsp_w_cnt <= mux(layer_st, lit(0, width: 1), mux(rsp_w_reg_en, _mon_rsp_w_cnt_39, mon_rsp_w_cnt))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch0_p0_rd_addr_cnt: 0, mon_ch0_p0_rd_addr_cnt: 0, ch0_p1_rd_addr_cnt: 1, mon_ch0_p1_rd_addr_cnt: 0 } do
    _ch0_p0_rd_addr_cnt_40 = (ch0_p0_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[5..0]
    ch0_p0_rd_addr_cnt <= mux(layer_st, lit(0, width: 6), mux(ch0_rd_addr_cnt_reg_en, _ch0_p0_rd_addr_cnt_40, ch0_p0_rd_addr_cnt))
    _mon_ch0_p0_rd_addr_cnt_41 = mux(ch0_rd_addr_cnt_reg_en, (ch0_p0_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[6], mon_ch0_p0_rd_addr_cnt)
    mon_ch0_p0_rd_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch0_p0_rd_addr_cnt_41)
    _ch0_p1_rd_addr_cnt_42 = (ch0_p1_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[5..0]
    ch0_p1_rd_addr_cnt <= mux(layer_st, lit(1, width: 6), mux(ch0_rd_addr_cnt_reg_en, _ch0_p1_rd_addr_cnt_42, ch0_p1_rd_addr_cnt))
    _mon_ch0_p1_rd_addr_cnt_43 = mux(ch0_rd_addr_cnt_reg_en, (ch0_p1_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[6], mon_ch0_p1_rd_addr_cnt)
    mon_ch0_p1_rd_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch0_p1_rd_addr_cnt_43)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch1_p0_rd_addr_cnt: 0, mon_ch1_p0_rd_addr_cnt: 0, ch1_p1_rd_addr_cnt: 1, mon_ch1_p1_rd_addr_cnt: 0 } do
    _ch1_p0_rd_addr_cnt_44 = (ch1_p0_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[5..0]
    ch1_p0_rd_addr_cnt <= mux(layer_st, lit(0, width: 6), mux(ch1_rd_addr_cnt_reg_en, _ch1_p0_rd_addr_cnt_44, ch1_p0_rd_addr_cnt))
    _mon_ch1_p0_rd_addr_cnt_45 = mux(ch1_rd_addr_cnt_reg_en, (ch1_p0_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[6], mon_ch1_p0_rd_addr_cnt)
    mon_ch1_p0_rd_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch1_p0_rd_addr_cnt_45)
    _ch1_p1_rd_addr_cnt_46 = (ch1_p1_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[5..0]
    ch1_p1_rd_addr_cnt <= mux(layer_st, lit(1, width: 6), mux(ch1_rd_addr_cnt_reg_en, _ch1_p1_rd_addr_cnt_46, ch1_p1_rd_addr_cnt))
    _mon_ch1_p1_rd_addr_cnt_47 = mux(ch1_rd_addr_cnt_reg_en, (ch1_p1_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[6], mon_ch1_p1_rd_addr_cnt)
    mon_ch1_p1_rd_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch1_p1_rd_addr_cnt_47)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch2_p0_rd_addr_cnt: 0, mon_ch2_p0_rd_addr_cnt: 0 } do
    _ch2_p0_rd_addr_cnt_48 = (ch2_p0_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[5..0]
    ch2_p0_rd_addr_cnt <= mux(layer_st, lit(0, width: 6), mux(ch2_rd_addr_cnt_reg_en, _ch2_p0_rd_addr_cnt_48, ch2_p0_rd_addr_cnt))
    _mon_ch2_p0_rd_addr_cnt_49 = mux(ch2_rd_addr_cnt_reg_en, (ch2_p0_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[6], mon_ch2_p0_rd_addr_cnt)
    mon_ch2_p0_rd_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch2_p0_rd_addr_cnt_49)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ch3_p0_rd_addr_cnt: 0, mon_ch3_p0_rd_addr_cnt: 0 } do
    _ch3_p0_rd_addr_cnt_50 = (ch3_p0_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[5..0]
    ch3_p0_rd_addr_cnt <= mux(layer_st, lit(0, width: 6), mux(ch3_rd_addr_cnt_reg_en, _ch3_p0_rd_addr_cnt_50, ch3_p0_rd_addr_cnt))
    _mon_ch3_p0_rd_addr_cnt_51 = mux(ch3_rd_addr_cnt_reg_en, (ch3_p0_rd_addr_cnt.resize(7) + cat(lit(0, width: 3), rsp_ch0_rd_size).resize(7)).resize(7)[6], mon_ch3_p0_rd_addr_cnt)
    mon_ch3_p0_rd_addr_cnt <= mux(layer_st, lit(0, width: 1), _mon_ch3_p0_rd_addr_cnt_51)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rsp_rd_ch2ch3: 0 } do
    _rsp_rd_ch2ch3_52 = mux(rsp_rd_en, mux(rsp_cur_ch.ule(lit(2, width: 3)), lit(0, width: 1), (~rsp_rd_ch2ch3)), lit(0, width: 1))
    rsp_rd_ch2ch3 <= mux(layer_st, _rsp_rd_ch2ch3_52, rsp_rd_ch2ch3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_blocking: 0 } do
    is_blocking <= mux(((~is_running) | layer_st), lit(0, width: 1), (((~is_blocking) & rsp_rd_en) & rsp_ch0_rd_one))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc2sbuf_p0_rd_en: 0 } do
    dc2sbuf_p0_rd_en <= p0_rd_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc2sbuf_p0_rd_addr: 0 } do
    dc2sbuf_p0_rd_addr <= mux(p0_rd_en_w, p0_rd_addr_w, dc2sbuf_p0_rd_addr)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { idx_base: 0 } do
    idx_base <= mux((is_first_running == lit(1, width: 1)), status2dma_wr_idx, idx_base)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { idx_batch_offset: 0 } do
    idx_batch_offset <= mux(((layer_st | rsp_batch_reg_en) == lit(1, width: 1)), idx_batch_offset_w, idx_batch_offset)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { idx_ch_offset: 0 } do
    idx_ch_offset <= mux(((layer_st | rsp_ch_reg_en) == lit(1, width: 1)), idx_ch_offset_w, idx_ch_offset)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { idx_h_offset: 0 } do
    idx_h_offset <= mux(((layer_st | rsp_h_reg_en) == lit(1, width: 1)), idx_h_offset_w, idx_h_offset)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { idx_grain_offset: 0, mon_idx_grain_offset: 0 } do
    _idx_grain_offset_53 = mux(rsp_all_h_reg_en, (idx_grain_offset.resize(19) + rsp_entry.resize(19)).resize(19)[17..0], idx_grain_offset)
    idx_grain_offset <= mux(layer_st, lit(0, width: 18), _idx_grain_offset_53)
    _mon_idx_grain_offset_54 = mux(rsp_all_h_reg_en, (idx_grain_offset.resize(19) + rsp_entry.resize(19)).resize(19)[18], mon_idx_grain_offset)
    mon_idx_grain_offset <= mux(layer_st, lit(0, width: 1), _mon_idx_grain_offset_54)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_en: 0 } do
    cbuf_wr_en <= rsp_rd_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_addr_0: 0 } do
    cbuf_wr_addr_0 <= mux(rsp_w_reg_en, (cbuf_idx_w.resize(32) + lit(0, width: 32)).resize(32).resize(17), cbuf_wr_addr_0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_info_mask: 0 } do
    cbuf_wr_info_mask <= cat(lit(0, width: 1).replicate(3), p0_rd_en_w)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_addr_d1_0: 0 } do
    cbuf_wr_addr_d1_0 <= mux((cbuf_wr_en_d0 == lit(1, width: 1)), cbuf_wr_addr_d0_0, cbuf_wr_addr_d1_0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_addr_d2_0: 0 } do
    cbuf_wr_addr_d2_0 <= mux((cbuf_wr_en_d1 == lit(1, width: 1)), cbuf_wr_addr_d1_0, cbuf_wr_addr_d2_0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_addr_d3_0: 0 } do
    cbuf_wr_addr_d3_0 <= mux((cbuf_wr_en_d2 == lit(1, width: 1)), cbuf_wr_addr_d2_0, cbuf_wr_addr_d3_0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_en_d1: 0 } do
    cbuf_wr_en_d1 <= cbuf_wr_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_info_pd_d1: 0 } do
    cbuf_wr_info_pd_d1 <= mux(cbuf_wr_en_d0, cbuf_wr_info_pd_d0, cbuf_wr_info_pd_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_en_d2: 0 } do
    cbuf_wr_en_d2 <= cbuf_wr_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_info_pd_d2: 0 } do
    cbuf_wr_info_pd_d2 <= mux(cbuf_wr_en_d1, cbuf_wr_info_pd_d1, cbuf_wr_info_pd_d2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_en_d3: 0 } do
    cbuf_wr_en_d3 <= cbuf_wr_en_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_wr_info_pd_d3: 0 } do
    cbuf_wr_info_pd_d3 <= mux(cbuf_wr_en_d2, cbuf_wr_info_pd_d2, cbuf_wr_info_pd_d3)
  end

  sequential clock: :nvdla_core_clk do
    cbuf_wr_data_d3_0 <= mux(cbuf_wr_en_d2, dc2sbuf_p0_rd_data, cbuf_wr_data_d3_0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc_entry_onfly: 0 } do
    dc_entry_onfly <= mux(((req_grain_reg_en | dc2status_dat_updt) == lit(1, width: 1)), dc_entry_onfly_w, dc_entry_onfly)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cbuf_is_ready: 0 } do
    cbuf_is_ready <= cbuf_is_ready_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d0: 0 } do
    dat_updt_d0 <= rsp_all_h_reg_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d0: 0 } do
    dat_entries_d0 <= mux((rsp_all_h_reg_en == lit(1, width: 1)), rsp_entry[14..0], dat_entries_d0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d0: 0 } do
    dat_slices_d0 <= mux((rsp_all_h_reg_en == lit(1, width: 1)), rsp_slice, dat_slices_d0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d1: 0 } do
    dat_updt_d1 <= dat_updt_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d1: 0 } do
    dat_entries_d1 <= mux((dat_updt_d0 == lit(1, width: 1)), dat_entries_d0, dat_entries_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d1: 0 } do
    dat_slices_d1 <= mux((dat_updt_d0 == lit(1, width: 1)), dat_slices_d0, dat_slices_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d2: 0 } do
    dat_updt_d2 <= dat_updt_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d2: 0 } do
    dat_entries_d2 <= mux((dat_updt_d1 == lit(1, width: 1)), dat_entries_d1, dat_entries_d2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d2: 0 } do
    dat_slices_d2 <= mux((dat_updt_d1 == lit(1, width: 1)), dat_slices_d1, dat_slices_d2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_updt_d3: 0 } do
    dat_updt_d3 <= dat_updt_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_entries_d3: 0 } do
    dat_entries_d3 <= mux((dat_updt_d2 == lit(1, width: 1)), dat_entries_d2, dat_entries_d3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_slices_d3: 0 } do
    dat_slices_d3 <= mux((dat_updt_d2 == lit(1, width: 1)), dat_slices_d2, dat_slices_d3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc_rd_stall_inc: 0 } do
    dc_rd_stall_inc <= ((dma_rd_req_vld & (~dma_rd_req_rdy)) & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc_rd_stall_clr: 0 } do
    dc_rd_stall_clr <= (status2dma_fsm_switch & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc_rd_stall_cen: 0 } do
    dc_rd_stall_cen <= (reg2dp_op_en & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stl_cnt_cur: 0 } do
    stl_cnt_cur <= mux(dc_rd_stall_cen, stl_cnt_nxt[31..0], stl_cnt_cur)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc_rd_latency_inc: 0 } do
    dc_rd_latency_inc <= ((dma_rd_req_vld & dma_rd_req_rdy) & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc_rd_latency_dec: 0 } do
    dc_rd_latency_dec <= (dma_rsp_fifo_ready & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc_rd_latency_clr: 0 } do
    dc_rd_latency_clr <= status2dma_fsm_switch
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dc_rd_latency_cen: 0 } do
    dc_rd_latency_cen <= (reg2dp_op_en & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ltc_1_cnt_cur: 0 } do
    ltc_1_cnt_cur <= mux(dc_rd_latency_cen, ltc_1_cnt_nxt[8..0], ltc_1_cnt_cur)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ltc_2_cnt_cur: 0 } do
    ltc_2_cnt_cur <= mux(dc_rd_latency_cen, ltc_2_cnt_nxt[31..0], ltc_2_cnt_cur)
  end

  behavior do
    _nxt_state_55 = mux((((dc_en & reg2dp_data_reuse) & last_skip_data_rls) & mode_match), lit(DC_STATE_DONE, width: 2), mux(dc_en, lit(DC_STATE_BUSY, width: 2), cur_state))
    nxt_state <= case_expr(cur_state, {
      DC_STATE_IDLE => mux((dc_en & need_pending), lit(DC_STATE_PEND, width: 2), _nxt_state_55),
      DC_STATE_PEND => mux(pending_req_end, lit(DC_STATE_BUSY, width: 2), cur_state),
      DC_STATE_BUSY => mux(fetch_done, lit(DC_STATE_DONE, width: 2), cur_state),
      DC_STATE_DONE => mux(status2dma_fsm_switch, lit(DC_STATE_IDLE, width: 2), cur_state)
    }, default: cur_state, width: 2)
    fetch_done <= ((is_running & is_rsp_done) & (delay_cnt == delay_cnt_end))
    delay_cnt_end <= lit(9, width: 5)
    need_pending <= (last_data_bank != reg2dp_data_bank)
    mode_match <= (dc_en & last_dc)
    is_feature <= (reg2dp_datain_format == lit(0, width: 1))
    is_dc <= (reg2dp_conv_mode == lit(0, width: 1))
    dc_en <= ((reg2dp_op_en & is_dc) & is_feature)
    layer_st <= (dc_en & is_idle)
    is_idle <= (cur_state == lit(DC_STATE_IDLE, width: 2))
    is_pending <= (cur_state == lit(DC_STATE_PEND, width: 2))
    is_running <= (cur_state == lit(DC_STATE_BUSY, width: 2))
    is_done <= (cur_state == lit(DC_STATE_DONE, width: 2))
    is_nxt_running <= (nxt_state == lit(DC_STATE_BUSY, width: 2))
    is_first_running <= ((~is_running) & is_nxt_running)
    _dc2status_state_w_56 = case_expr(nxt_state, {
      DC_STATE_PEND => lit(1, width: 32),
      DC_STATE_BUSY => lit(2, width: 32),
      DC_STATE_DONE => lit(3, width: 32)
    }, default: lit(0, width: 32), width: 32)
    dc2status_state_w <= _dc2status_state_w_56.resize(2)
    pending_req_end <= (pending_req_d1 & (~pending_req))
    slcg_dc_en_w <= (dc_en & ((is_running | is_pending) | is_done))
    slcg_dc_gate_w <= (~slcg_dc_en_w).replicate(2)
    slcg_dc_gate_wg <= slcg_dc_gate_d3[0]
    slcg_dc_gate_img <= slcg_dc_gate_d3[1]
    data_width_sub_one_w <= mux(is_packed_1x1, cat(lit(0, width: 1).replicate(5), reg2dp_datain_channel[12..3]), cat(lit(0, width: 2), reg2dp_datain_width))
    data_surface_inc <= (reg2dp_datain_channel[12..3].resize(11) + lit(1, width: 11)).resize(11)
    is_data_normal <= lit(1, width: 1)
    is_packed_1x1 <= (((reg2dp_datain_width == lit(0, width: 13)) & (reg2dp_datain_height == lit(0, width: 13))) & reg2dp_surf_packed)
    data_width_inc <= (reg2dp_datain_width.resize(14) + lit(1, width: 14)).resize(14)
    data_height_w <= (reg2dp_datain_height.resize(14) + lit(1, width: 14)).resize(14)
    data_entries_w <= (reg2dp_entries.resize(19) + lit(1, width: 19)).resize(19)[17..0]
    mon_data_entries_w <= (reg2dp_entries.resize(19) + lit(1, width: 19)).resize(19)[18]
    data_surface_w <= mux(is_packed_1x1, lit(1, width: 11), data_surface_inc)
    _fetch_grain_w_57 = mux((~reg2dp_line_packed), lit(1, width: 14), (reg2dp_grains.resize(14) + lit(1, width: 14)).resize(14))
    fetch_grain_w <= _fetch_grain_w_57[12..0]
    mon_fetch_grain_w <= _fetch_grain_w_57[13]
    grain_addr_w <= (fetch_grain_w.resize(41) * reg2dp_line_stride.resize(41)).resize(41)
    pre_ready <= ((~pre_valid_d1) | pre_ready_d1)
    pre_reg_en <= ((is_running & (req_height_cnt_d1 != data_height)) & pre_ready)
    req_slice_left <= (data_height.resize(15) - req_height_cnt_d1.resize(15))[13..0]
    mon_req_slice_left <= (data_height.resize(15) - req_height_cnt_d1.resize(15))[14]
    is_req_grain_last <= req_slice_left.ule(cat(lit(0, width: 1), fetch_grain))
    req_cur_grain_w <= mux(is_req_grain_last, req_slice_left, cat(lit(0, width: 1), fetch_grain))
    req_cur_atomic <= (req_cur_grain_d1.resize(30) * data_width.resize(30)).resize(30)[13..0]
    mon_req_cur_atomic <= (req_cur_grain_d1.resize(30) * data_width.resize(30)).resize(30)[29..14]
    entry_per_batch <= (data_entries.resize(24) * data_batch.resize(24)).resize(24)[17..0]
    mon_entry_per_batch <= (data_entries.resize(24) * data_batch.resize(24)).resize(24)[23..18]
    pre_ready_d1 <= ((~pre_valid_d2) | pre_ready_d2)
    pre_reg_en_d1 <= (pre_valid_d1 & pre_ready_d1)
    entry_required <= (req_cur_grain_d2.resize(32) * entry_per_batch_d2.resize(32)).resize(32)[17..0]
    mon_entry_required <= (req_cur_grain_d2.resize(32) * entry_per_batch_d2.resize(32)).resize(32)[31..18]
    pre_reg_en_d2_g0 <= ((pre_valid_d2 & (~pre_gen_sel)) & (~req_pre_valid_0_d3))
    pre_reg_en_d2_g1 <= ((pre_valid_d2 & pre_gen_sel) & (~req_pre_valid_1_d3))
    pre_ready_d2 <= (((~pre_gen_sel) & (~req_pre_valid_0_d3)) | (pre_gen_sel & (~req_pre_valid_1_d3)))
    pre_reg_en_d2 <= (pre_valid_d2 & pre_ready_d2)
    pre_reg_en_d2_init <= ((pre_valid_d2 & pre_ready_d2) & (~is_req_grain_last_d2))
    pre_reg_en_d2_last <= ((pre_valid_d2 & pre_ready_d2) & is_req_grain_last_d2)
    _req_pre_valid_0_w_58 = mux(pre_reg_en_d2_g0, lit(1, width: 1), mux(((~req_csm_sel) & csm_reg_en), lit(0, width: 1), req_pre_valid_0_d3))
    req_pre_valid_0_w <= mux((~is_running), lit(0, width: 1), _req_pre_valid_0_w_58)
    _req_pre_valid_1_w_59 = mux(pre_reg_en_d2_g1, lit(1, width: 1), mux((req_csm_sel & csm_reg_en), lit(0, width: 1), req_pre_valid_1_d3))
    req_pre_valid_1_w <= mux((~is_running), lit(0, width: 1), _req_pre_valid_1_w_59)
    csm_reg_en <= req_grain_reg_en
    req_pre_valid <= mux((~req_csm_sel), req_pre_valid_0_d3, req_pre_valid_1_d3)
    is_req_batch_end <= (req_batch_cnt == reg2dp_batches)
    req_ch_mode <= lit(1, width: 3)
    _req_ch_left_w_60 = ((data_surface.resize(12) - req_ch_cnt.resize(12)) - cat(lit(0, width: 8), req_cur_ch).resize(12))
    req_ch_left_w <= mux((layer_st | is_req_ch_end), cat(lit(0, width: 1), data_surface_w), _req_ch_left_w_60)[10..0]
    mon_req_ch_left_w <= mux((layer_st | is_req_ch_end), cat(lit(0, width: 1), data_surface_w), _req_ch_left_w_60)[11]
    data_surface_dec <= (data_surface.resize(12) - cat(lit(0, width: 8), req_cur_ch).resize(12))[10..0]
    mon_data_surface_dec <= (data_surface.resize(12) - cat(lit(0, width: 8), req_cur_ch).resize(12))[11]
    is_req_ch_end <= (req_ch_cnt == data_surface_dec)
    _is_req_atm_end_61 = (((req_cur_ch == lit(1, width: 3)) & reduce_and(is_atm_done_0_0)) | ((req_cur_ch == lit(2, width: 3)) & reduce_and(cat(is_atm_done_1_1, is_atm_done_0_0))))
    _is_req_atm_end_62 = ((req_cur_ch == lit(3, width: 3)) & reduce_and(cat(is_atm_done_2_2, is_atm_done_1_1, is_atm_done_0_0)))
    is_req_atm_end <= ((_is_req_atm_end_61 | _is_req_atm_end_62) | ((req_cur_ch == lit(4, width: 3)) & reduce_and(is_atm_done)))
    req_atm <= mux(req_csm_sel, req_atomic_1_d3, req_atomic_0_d3)
    _req_atm_cnt_63 = case_expr(req_atm_sel, {
      0 => req_atm_cnt_0.resize(32),
      1 => req_atm_cnt_1.resize(32),
      2 => req_atm_cnt_2.resize(32),
      3 => req_atm_cnt_3.resize(32)
    }, default: lit(0, width: 32), width: 32)
    req_atm_cnt <= _req_atm_cnt_63.resize(14)
    req_atm_cnt_inc <= (req_atm_cnt.resize(15) + req_atm_size.resize(15)).resize(15)[13..0]
    mon_req_atm_cnt_inc <= (req_atm_cnt.resize(15) + req_atm_size.resize(15)).resize(15)[14]
    cur_atm_done <= case_expr(req_atm_sel, {
      0 => is_atm_done_0_0,
      1 => is_atm_done_1_1,
      2 => is_atm_done_2_2,
      3 => is_atm_done_3_3
    }, default: lit(0, width: 1), width: 1)
    req_atm_left <= (req_atm.resize(15) - req_atm_cnt.resize(15))[13..0]
    mon_req_atm_left <= (req_atm.resize(15) - req_atm_cnt.resize(15))[14]
    _req_atm_size_addr_limit_64 = mux((req_atm_cnt.resize(32) == lit(0, width: 32)), (lit(8, width: 5) - req_addr[2..0].resize(5)), lit(8, width: 5))
    req_atm_size_addr_limit <= _req_atm_size_addr_limit_64[3..0]
    mon_req_atm_size_addr_limit <= _req_atm_size_addr_limit_64[4]
    req_atm_size <= mux((req_atm_left < cat(lit(0, width: 1).replicate(10), req_atm_size_addr_limit)), req_atm_left[3..0], req_atm_size_addr_limit)
    req_atm_size_out <= (req_atm_size.resize(5) - lit(1, width: 5))[2..0]
    mon_req_atm_size_out <= (req_atm_size.resize(5) - lit(1, width: 5))[4..3]
    req_atm_cnt_0_w <= mux(((~is_running) | is_req_atm_end), lit(0, width: 32), req_atm_cnt_inc.resize(32)).resize(14)
    req_atm_cnt_1_w <= mux(((~is_running) | is_req_atm_end), lit(0, width: 32), req_atm_cnt_inc.resize(32)).resize(14)
    req_atm_cnt_2_w <= mux(((~is_running) | is_req_atm_end), lit(0, width: 32), req_atm_cnt_inc.resize(32)).resize(14)
    req_atm_cnt_3_w <= mux(((~is_running) | is_req_atm_end), lit(0, width: 32), req_atm_cnt_inc.resize(32)).resize(14)
    is_req_atm_sel_end <= (cat(lit(0, width: 2), req_atm_sel).resize(32) == (req_cur_ch.resize(32) - lit(1, width: 32)))
    req_addr_ori <= cat(reg2dp_datain_addr_high_0, reg2dp_datain_addr_low_0)
    req_addr_grain_base_inc <= (req_addr_grain_base.resize(62) + grain_addr.resize(62)).resize(62)[60..0]
    mon_req_addr_grain_base_inc <= (req_addr_grain_base.resize(62) + grain_addr.resize(62)).resize(62)[61]
    req_addr_batch_base_inc <= (req_addr_batch_base.resize(62) + reg2dp_batch_stride.resize(62)).resize(62)[60..0]
    mon_req_addr_batch_base_inc <= (req_addr_batch_base.resize(62) + reg2dp_batch_stride.resize(62)).resize(62)[61]
    req_addr_ch_base_add <= cat(lit(0, width: 2), reg2dp_surf_stride)
    req_addr_ch_base_inc <= (req_addr_ch_base.resize(62) + req_addr_ch_base_add.resize(62)).resize(62)[60..0]
    mon_req_addr_ch_base_inc <= (req_addr_ch_base.resize(62) + req_addr_ch_base_add.resize(62)).resize(62)[61]
    req_addr_base_inc <= (req_addr_base.resize(62) + reg2dp_surf_stride.resize(62)).resize(62)[60..0]
    mon_req_addr_base_inc <= (req_addr_base.resize(62) + reg2dp_surf_stride.resize(62)).resize(62)[61]
    req_addr_grain_base_w <= mux(is_first_running, req_addr_ori, req_addr_grain_base_inc)
    req_addr_batch_base_w <= mux(is_first_running, req_addr_ori, mux(is_req_batch_end, req_addr_grain_base_inc, req_addr_batch_base_inc))
    _req_addr_ch_base_w_65 = mux((is_req_ch_end & is_req_batch_end), req_addr_grain_base_inc, mux(is_req_ch_end, req_addr_batch_base_inc, req_addr_ch_base_inc))
    req_addr_ch_base_w <= mux(is_first_running, req_addr_ori, _req_addr_ch_base_w_65)
    _req_addr_base_w_66 = mux(is_req_atm_end, req_addr_ch_base_inc, mux(is_req_atm_sel_end, req_addr_ch_base, req_addr_base_inc))
    _req_addr_base_w_67 = mux(((is_req_atm_end & is_req_ch_end) & is_req_batch_end), req_addr_grain_base_inc, mux((is_req_atm_end & is_req_ch_end), req_addr_batch_base_inc, _req_addr_base_w_66))
    req_addr_base_w <= mux(is_first_running, req_addr_ori, _req_addr_base_w_67)
    req_addr <= (req_addr_base.resize(62) + req_atm_cnt.resize(62)).resize(62)[60..0]
    mon_req_addr <= (req_addr_base.resize(62) + req_atm_cnt.resize(62)).resize(62)[61]
    req_valid_d0 <= (((is_running & req_pre_valid) & cbuf_is_ready) & (~cur_atm_done))
    req_ready_d1 <= (dma_req_fifo_ready & dma_rd_req_rdy)
    req_ready_d0 <= (req_ready_d1 | (~req_valid_d1))
    req_reg_en <= (((req_pre_valid & cbuf_is_ready) & (~cur_atm_done)) & req_ready_d0)
    req_atm_reg_en <= ((req_pre_valid & cbuf_is_ready) & (cur_atm_done | req_ready_d0))
    req_atm_reg_en_0 <= ((req_pre_valid & cbuf_is_ready) & (is_req_atm_end | (((req_atm_sel == lit(0, width: 2)) & (~is_atm_done_0_0)) & req_ready_d0)))
    req_atm_reg_en_1 <= ((req_pre_valid & cbuf_is_ready) & (is_req_atm_end | (((req_atm_sel == lit(1, width: 2)) & (~is_atm_done_1_1)) & req_ready_d0)))
    req_atm_reg_en_2 <= ((req_pre_valid & cbuf_is_ready) & (is_req_atm_end | (((req_atm_sel == lit(2, width: 2)) & (~is_atm_done_2_2)) & req_ready_d0)))
    req_atm_reg_en_3 <= ((req_pre_valid & cbuf_is_ready) & (is_req_atm_end | (((req_atm_sel == lit(3, width: 2)) & (~is_atm_done_2_2)) & req_ready_d0)))
    req_ch_reg_en <= (req_pre_valid & is_req_atm_end)
    req_batch_reg_en <= ((req_pre_valid & is_req_atm_end) & is_req_ch_end)
    req_grain_reg_en <= (((req_pre_valid & is_req_atm_end) & is_req_ch_end) & is_req_batch_end)
    dma_rd_req_vld <= (dma_req_fifo_ready & req_valid_d1)
    dma_rd_req_addr_f <= cat(req_addr_d1, lit(0, width: 3))
    dma_rd_req_addr <= dma_rd_req_addr_f[31..0]
    dma_rd_req_size <= cat(lit(0, width: 1).replicate(13), req_size_out_d1)
    dma_rd_req_type <= reg2dp_datain_ram_type
    dma_rd_rsp_rdy <= (~is_blocking)
    dma_req_fifo_req <= (req_valid_d1 & dma_rd_req_rdy)
    dma_req_fifo_data <= cat(req_ch_idx_d1, req_size_d1)
    dma_rd_rsp_data <= dma_rd_rsp_pd[63..0]
    dma_rd_rsp_mask <= dma_rd_rsp_pd[64]
    dma_rsp_size <= dma_rsp_fifo_data[3..0]
    dma_rsp_ch_idx <= dma_rsp_fifo_data[5..4]
    active_atom_num <= (lit(0, width: 2) + dma_rd_rsp_mask.resize(2)).resize(2)
    dma_rsp_size_cnt_inc <= (dma_rsp_size_cnt.resize(5) + active_atom_num.resize(5)).resize(5)[3..0]
    mon_dma_rsp_size_cnt_inc <= (dma_rsp_size_cnt.resize(5) + active_atom_num.resize(5)).resize(5)[4]
    dma_rsp_data_p0 <= dma_rd_rsp_data
    dma_rsp_size_cnt_w <= mux((dma_rsp_size_cnt_inc == dma_rsp_size), lit(0, width: 4), dma_rsp_size_cnt_inc)
    dma_rsp_fifo_ready <= ((dma_rd_rsp_vld & (~is_blocking)) & (dma_rsp_size_cnt_inc == dma_rsp_size))
    is_rsp_ch0 <= (dma_rsp_fifo_req & (dma_rsp_ch_idx == lit(0, width: 2)))
    is_rsp_ch1 <= (dma_rsp_fifo_req & (dma_rsp_ch_idx == lit(1, width: 2)))
    is_rsp_ch2 <= (dma_rsp_fifo_req & (dma_rsp_ch_idx == lit(2, width: 2)))
    is_rsp_ch3 <= (dma_rsp_fifo_req & (dma_rsp_ch_idx == lit(3, width: 2)))
    ch0_wr_addr_cnt_reg_en <= (((dma_rd_rsp_vld & (~is_blocking)) & is_running) & is_rsp_ch0)
    ch1_wr_addr_cnt_reg_en <= (((dma_rd_rsp_vld & (~is_blocking)) & is_running) & is_rsp_ch1)
    ch2_wr_addr_cnt_reg_en <= (((dma_rd_rsp_vld & (~is_blocking)) & is_running) & is_rsp_ch2)
    ch3_wr_addr_cnt_reg_en <= (((dma_rd_rsp_vld & (~is_blocking)) & is_running) & is_rsp_ch3)
    ch0_p0_wr_addr <= cat(lit(0, width: 2), ch0_p0_wr_addr_cnt[0], ch0_p0_wr_addr_cnt[5..1])
    ch0_p1_wr_addr <= cat(lit(0, width: 2), ch0_p1_wr_addr_cnt[0], ch0_p1_wr_addr_cnt[5..1])
    ch1_p0_wr_addr <= cat(lit(1, width: 2), ch1_p0_wr_addr_cnt[0], ch1_p0_wr_addr_cnt[5..1])
    ch1_p1_wr_addr <= cat(lit(1, width: 2), ch1_p1_wr_addr_cnt[0], ch1_p1_wr_addr_cnt[5..1])
    ch2_p0_wr_addr <= cat(lit(2, width: 2), ch2_p0_wr_addr_cnt[0], ch2_p0_wr_addr_cnt[5..1])
    ch2_p1_wr_addr <= cat(lit(2, width: 2), ch2_p1_wr_addr_cnt[0], ch2_p1_wr_addr_cnt[5..1])
    ch3_p0_wr_addr <= cat(lit(3, width: 2), ch3_p0_wr_addr_cnt[0], ch3_p0_wr_addr_cnt[5..1])
    ch3_p1_wr_addr <= cat(lit(3, width: 2), ch3_p1_wr_addr_cnt[0], ch3_p1_wr_addr_cnt[5..1])
    p0_wr_en <= ((is_running & dma_rd_rsp_vld) & (~is_blocking))
    _p0_wr_addr_68 = (((p0_wr_en & is_rsp_ch0).replicate(8) & ch0_p0_wr_addr) | ((p0_wr_en & is_rsp_ch1).replicate(8) & ch1_p0_wr_addr))
    p0_wr_addr <= ((_p0_wr_addr_68 | ((p0_wr_en & is_rsp_ch2).replicate(8) & ch2_p0_wr_addr)) | ((p0_wr_en & is_rsp_ch3).replicate(8) & ch3_p0_wr_addr))
    dc2sbuf_p0_wr_en <= p0_wr_en
    dc2sbuf_p0_wr_addr <= p0_wr_addr
    dc2sbuf_p0_wr_data <= dma_rsp_data_p0
    ch0_cnt_add <= mux(ch0_wr_addr_cnt_reg_en, active_atom_num, lit(0, width: 2))
    ch1_cnt_add <= mux(ch1_wr_addr_cnt_reg_en, active_atom_num, lit(0, width: 2))
    ch2_cnt_add <= mux(ch2_wr_addr_cnt_reg_en, active_atom_num, lit(0, width: 2))
    ch3_cnt_add <= mux(ch3_wr_addr_cnt_reg_en, active_atom_num, lit(0, width: 2))
    ch0_cnt_sub <= mux(ch0_rd_addr_cnt_reg_en, rsp_ch0_rd_size, lit(0, width: 3))
    ch1_cnt_sub <= mux(ch1_rd_addr_cnt_reg_en, rsp_ch0_rd_size, lit(0, width: 3))
    ch2_cnt_sub <= mux(ch2_rd_addr_cnt_reg_en, rsp_ch0_rd_size, lit(0, width: 3))
    ch3_cnt_sub <= mux(ch3_rd_addr_cnt_reg_en, rsp_ch0_rd_size, lit(0, width: 3))
    rsp_all_h_cnt_inc <= (rsp_all_h_cnt.resize(15) + rsp_cur_grain.resize(15)).resize(15)[13..0]
    mon_rsp_all_h_cnt_inc <= (rsp_all_h_cnt.resize(15) + rsp_cur_grain.resize(15)).resize(15)[14]
    _rsp_all_h_left_w_69 = mux(layer_st, cat(lit(0, width: 1), data_height_w), (data_height.resize(15) - rsp_all_h_cnt_inc.resize(15)))
    rsp_all_h_left_w <= _rsp_all_h_left_w_69[13..0]
    mon_rsp_all_h_left_w <= _rsp_all_h_left_w_69[14]
    rsp_cur_grain_w <= mux((rsp_all_h_left_w > cat(lit(0, width: 1).replicate(1), fetch_grain_w)), fetch_grain_w, rsp_all_h_left_w[12..0])
    is_rsp_all_h_end <= (rsp_all_h_cnt_inc == data_height)
    is_rsp_done <= ((~reg2dp_op_en) | (rsp_all_h_cnt == data_height))
    is_rsp_batch_end <= (rsp_batch_cnt == reg2dp_batches)
    rsp_ch_mode <= req_ch_mode
    rsp_ch_cnt_inc <= (rsp_ch_cnt.resize(12) + rsp_cur_ch.resize(12)).resize(12)[10..0]
    mon_rsp_ch_cnt_inc <= (rsp_ch_cnt.resize(12) + rsp_cur_ch.resize(12)).resize(12)[11]
    _rsp_ch_left_w_70 = mux((layer_st | is_rsp_ch_end), cat(lit(0, width: 1), data_surface_w), (data_surface.resize(12) - rsp_ch_cnt_inc.resize(12)))
    rsp_ch_left_w <= _rsp_ch_left_w_70[10..0]
    mon_rsp_ch_left_w <= _rsp_ch_left_w_70[11]
    rsp_cur_ch_w <= mux((rsp_ch_left_w > cat(lit(0, width: 1).replicate(8), rsp_ch_mode)), rsp_ch_mode, rsp_ch_left_w[2..0])
    data_surface_dec_1 <= (data_surface.resize(12) - cat(lit(0, width: 8), rsp_cur_ch).resize(12))[10..0]
    mon_data_surface_dec_1 <= (data_surface.resize(12) - cat(lit(0, width: 8), rsp_cur_ch).resize(12))[11]
    is_rsp_ch_end <= (rsp_ch_cnt == data_surface_dec_1)
    is_rsp_h_end <= (rsp_h_cnt.resize(32) == (rsp_cur_grain.resize(32) - lit(1, width: 32)))
    rsp_w_left1 <= (rsp_w_cnt == cat(lit(0, width: 1), data_width_sub_one))
    data_width_dec2 <= (data_width.resize(17) - lit(2, width: 17))[15..0]
    mon_data_width_dec2 <= (data_width.resize(17) - lit(2, width: 17))[16]
    data_width_dec3 <= (data_width.resize(17) - lit(3, width: 17))[15..0]
    mon_data_width_dec3 <= (data_width.resize(17) - lit(3, width: 17))[16]
    data_width_dec4 <= (data_width.resize(17) - lit(4, width: 17))[15..0]
    mon_data_width_dec4 <= (data_width.resize(17) - lit(4, width: 17))[16]
    rsp_w_left2 <= (rsp_w_cnt == data_width_dec2)
    rsp_w_left3 <= (rsp_w_cnt == data_width_dec3)
    rsp_w_left4 <= (rsp_w_cnt == data_width_dec4)
    width_dec <= (data_width.resize(17) - cat(lit(0, width: 13), rsp_w_cnt_add).resize(17))[15..0]
    mon_width_dec <= (data_width.resize(17) - cat(lit(0, width: 13), rsp_w_cnt_add).resize(17))[16]
    is_rsp_w_end <= (rsp_w_cnt == width_dec)
    rsp_ch0_rd_one <= (((~(rsp_cur_ch == lit(1, width: 3))) | rsp_w_left1) | (is_data_normal & rsp_ch_cnt[1]))
    rsp_rd_more_atmm <= lit(0, width: 3)
    rsp_ch0_rd_size <= rsp_w_cnt_add
    rsp_w_reg_en <= rsp_rd_en
    rsp_h_reg_en <= (rsp_w_reg_en & is_rsp_w_end)
    rsp_ch_reg_en <= (rsp_h_reg_en & is_rsp_h_end)
    rsp_batch_reg_en <= (rsp_ch_reg_en & is_rsp_ch_end)
    rsp_all_h_reg_en <= (rsp_batch_reg_en & is_rsp_batch_end)
    ch0_aval <= reduce_or(ch0_cnt)
    ch1_aval <= reduce_or(ch1_cnt)
    ch2_aval <= reduce_or(ch2_cnt)
    ch3_aval <= reduce_or(ch3_cnt)
    rsp_rd_en <= mux(((~is_rsp_done) & is_running), ch0_aval, lit(0, width: 1))
    rsp_w_cnt_add <= mux(((~is_rsp_done) & is_running), lit(1, width: 3), lit(0, width: 3))
    p0_rd_en_w <= rsp_rd_en
    ch0_rd_addr_cnt_reg_en <= (rsp_rd_en & (~rsp_rd_ch2ch3))
    ch1_rd_addr_cnt_reg_en <= ((rsp_rd_en & rsp_cur_ch.uge(lit(2, width: 3))) & (~rsp_rd_ch2ch3))
    ch2_rd_addr_cnt_reg_en <= ((rsp_rd_en & rsp_cur_ch.uge(lit(3, width: 3))) & rsp_rd_ch2ch3)
    ch3_rd_addr_cnt_reg_en <= ((rsp_rd_en & (rsp_cur_ch == lit(4, width: 3))) & rsp_rd_ch2ch3)
    ch0_p0_rd_addr <= cat(lit(0, width: 2), ch0_p0_rd_addr_cnt[0], ch0_p0_rd_addr_cnt[5..1])
    ch0_p1_rd_addr <= cat(lit(0, width: 2), ch0_p1_rd_addr_cnt[0], ch0_p1_rd_addr_cnt[5..1])
    ch1_p0_rd_addr <= cat(lit(1, width: 2), ch1_p0_rd_addr_cnt[0], ch1_p0_rd_addr_cnt[5..1])
    ch1_p1_rd_addr <= cat(lit(1, width: 2), ch1_p1_rd_addr_cnt[0], ch1_p1_rd_addr_cnt[5..1])
    ch2_p0_rd_addr <= cat(lit(2, width: 2), ch2_p0_rd_addr_cnt[0], ch2_p0_rd_addr_cnt[5..1])
    ch3_p0_rd_addr <= cat(lit(3, width: 2), ch3_p0_rd_addr_cnt[0], ch3_p0_rd_addr_cnt[5..1])
    p0_rd_addr_w <= ch0_p0_rd_addr
    _idx_ch_offset_w_71 = mux(is_rsp_ch_end, cat(lit(0, width: 1), idx_batch_offset_w), (idx_ch_offset.resize(19) + data_width.resize(19)).resize(19))
    idx_ch_offset_w <= mux(layer_st, lit(0, width: 19), _idx_ch_offset_w_71)[17..0]
    mon_idx_ch_offset_w <= mux(layer_st, lit(0, width: 19), _idx_ch_offset_w_71)[18]
    is_w_cnt_div4 <= lit(0, width: 1)
    is_w_cnt_div2 <= lit(0, width: 1)
    _idx_batch_offset_w_72 = mux((layer_st | is_rsp_batch_end), lit(0, width: 19), (idx_batch_offset.resize(19) + data_entries.resize(19)).resize(19))
    idx_batch_offset_w <= _idx_batch_offset_w_72[17..0]
    mon_idx_batch_offset_w <= _idx_batch_offset_w_72[18]
    _idx_h_offset_w_73 = mux(is_rsp_all_h_end, (idx_h_offset.resize(19) + rsp_batch_entry_last.resize(19)).resize(19), (idx_h_offset.resize(19) + rsp_batch_entry_init.resize(19)).resize(19))
    _idx_h_offset_w_74 = mux(layer_st, lit(0, width: 19), mux(is_rsp_h_end, cat(lit(0, width: 1), idx_ch_offset_w), _idx_h_offset_w_73))
    idx_h_offset_w <= _idx_h_offset_w_74[17..0]
    mon_idx_h_offset_w <= _idx_h_offset_w_74[18]
    idx_w_offset_add <= mux(is_w_cnt_div4, cat(lit(0, width: 1), rsp_w_cnt[15..2]), mux(is_w_cnt_div2, rsp_w_cnt[15..1], rsp_w_cnt[14..0]))
    _cbuf_idx_inc_75 = (idx_base.resize(19) + (idx_grain_offset.resize(19) + idx_h_offset.resize(19)).resize(19)).resize(19)
    cbuf_idx_inc <= (_cbuf_idx_inc_75 + idx_w_offset_add.resize(19)).resize(19)[15..0]
    mon_cbuf_idx_inc <= (_cbuf_idx_inc_75 + idx_w_offset_add.resize(19)).resize(19)[18..16]
    is_cbuf_idx_wrap <= cbuf_idx_inc.uge(cat(lit(0, width: 1), data_bank, lit(0, width: 9)))
    _cbuf_idx_w_76 = (cat(lit(0, width: 2), cbuf_idx_inc[14..0]) - cat(lit(0, width: 2), data_bank, lit(0, width: 9)))
    cbuf_idx_w <= mux((~is_cbuf_idx_wrap), cat(lit(0, width: 2), cbuf_idx_inc[14..0]), _cbuf_idx_w_76)
    cbuf_wr_en_d0 <= cbuf_wr_en
    cbuf_wr_info_pd_d0 <= cbuf_wr_info_pd
    cbuf_wr_addr_d0_0 <= cbuf_wr_addr_0
    dc2cvt_dat_wr_addr <= cbuf_wr_addr_d3_0
    dc2cvt_dat_wr_data <= cbuf_wr_data_d3_0
    dc2cvt_dat_wr_en <= cbuf_wr_en_d3
    dc2cvt_dat_wr_info_pd <= cbuf_wr_info_pd_d3
    req_entry <= mux(req_csm_sel, req_entry_1_d3[14..0], req_entry_0_d3[14..0])
    rsp_entry <= mux(is_rsp_all_h_end, rsp_entry_last, rsp_entry_init)
    dc_entry_onfly_add <= mux((~req_grain_reg_en), lit(0, width: 15), req_entry)
    dc_entry_onfly_sub <= mux((~dc2status_dat_updt), lit(0, width: 15), dc2status_dat_entries)
    _dc_entry_onfly_w_77 = ((dc_entry_onfly.resize(16) + dc_entry_onfly_add.resize(16)).resize(16) - dc_entry_onfly_sub.resize(16))
    dc_entry_onfly_w <= _dc_entry_onfly_w_77[14..0]
    mon_dc_entry_onfly_w <= _dc_entry_onfly_w_77[15]
    required_entries <= (dc_entry_onfly.resize(16) + req_entry.resize(16)).resize(16)
    is_free_entries_enough <= required_entries.ule(cat(lit(0, width: 1), status2dma_free_entries))
    cbuf_is_ready_w <= mux((((~is_running) | (~req_pre_valid)) | csm_reg_en), lit(0, width: 1), is_free_entries_enough)
    rsp_slice <= mux(is_rsp_all_h_end, rsp_slice_last, rsp_slice_init)
    dc2status_dat_updt <= dat_updt_d3
    dc2status_dat_entries <= dat_entries_d3
    dc2status_dat_slices <= dat_slices_d3
    dp2reg_dc_rd_stall_dec <= lit(0, width: 1)
    stl_adv <= (dc_rd_stall_inc ^ dp2reg_dc_rd_stall_dec)
    stl_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)
    stl_cnt_inc <= (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    stl_cnt_dec <= (stl_cnt_cur.resize(34) - lit(1, width: 34))
    _stl_cnt_mod_78 = mux(((~dc_rd_stall_inc) & dp2reg_dc_rd_stall_dec), (stl_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_mod <= mux((dc_rd_stall_inc & (~dp2reg_dc_rd_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_78)
    _stl_cnt_new_79 = mux((dc_rd_stall_inc & (~dp2reg_dc_rd_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_78)
    stl_cnt_new <= mux(stl_adv, _stl_cnt_new_79, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_nxt <= mux(dc_rd_stall_clr, lit(0, width: 34), mux(stl_adv, _stl_cnt_new_79, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)))
    dp2reg_dc_rd_stall <= stl_cnt_cur
    ltc_1_inc <= ((outs_dp2reg_dc_rd_latency.resize(32) != lit(0x1ff, width: 32)) & dc_rd_latency_inc)
    ltc_1_dec <= ((outs_dp2reg_dc_rd_latency.resize(32) != lit(0x1ff, width: 32)) & dc_rd_latency_dec)
    ltc_1_adv <= (ltc_1_inc ^ ltc_1_dec)
    ltc_1_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur)
    ltc_1_cnt_inc <= (ltc_1_cnt_cur.resize(11) + lit(1, width: 11)).resize(11)
    ltc_1_cnt_dec <= (ltc_1_cnt_cur.resize(11) - lit(1, width: 11))
    _ltc_1_cnt_mod_80 = mux(((~ltc_1_inc) & ltc_1_dec), (ltc_1_cnt_cur.resize(11) - lit(1, width: 11)), cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur))
    ltc_1_cnt_mod <= mux((ltc_1_inc & (~ltc_1_dec)), (ltc_1_cnt_cur.resize(11) + lit(1, width: 11)).resize(11), _ltc_1_cnt_mod_80)
    _ltc_1_cnt_new_81 = mux((ltc_1_inc & (~ltc_1_dec)), (ltc_1_cnt_cur.resize(11) + lit(1, width: 11)).resize(11), _ltc_1_cnt_mod_80)
    ltc_1_cnt_new <= mux(ltc_1_adv, _ltc_1_cnt_new_81, cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur))
    ltc_1_cnt_nxt <= mux(dc_rd_latency_clr, lit(0, width: 11), mux(ltc_1_adv, _ltc_1_cnt_new_81, cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur)))
    outs_dp2reg_dc_rd_latency <= ltc_1_cnt_cur
    ltc_2_dec <= lit(0, width: 1)
    ltc_2_inc <= ((~reduce_and(dp2reg_dc_rd_latency)) & reduce_or(outs_dp2reg_dc_rd_latency))
    ltc_2_adv <= (ltc_2_inc ^ ltc_2_dec)
    ltc_2_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), ltc_2_cnt_cur)
    ltc_2_cnt_inc <= (ltc_2_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    ltc_2_cnt_dec <= (ltc_2_cnt_cur.resize(34) - lit(1, width: 34))
    _ltc_2_cnt_mod_82 = mux(((~ltc_2_inc) & ltc_2_dec), (ltc_2_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), ltc_2_cnt_cur))
    ltc_2_cnt_mod <= mux((ltc_2_inc & (~ltc_2_dec)), (ltc_2_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _ltc_2_cnt_mod_82)
    _ltc_2_cnt_new_83 = mux((ltc_2_inc & (~ltc_2_dec)), (ltc_2_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _ltc_2_cnt_mod_82)
    ltc_2_cnt_new <= mux(ltc_2_adv, _ltc_2_cnt_new_83, cat(lit(0, width: 1), lit(0, width: 1), ltc_2_cnt_cur))
    ltc_2_cnt_nxt <= mux(dc_rd_latency_clr, lit(0, width: 34), mux(ltc_2_adv, _ltc_2_cnt_new_83, cat(lit(0, width: 1), lit(0, width: 1), ltc_2_cnt_cur)))
    dp2reg_dc_rd_latency <= ltc_2_cnt_cur
    dma_rsp_fifo_data <= u_fifo_rd_data
    is_atm_done_0_0 <= (req_atm_cnt_0 == req_atm)
    is_atm_done_1_1 <= (req_atm_cnt_1 == req_atm)
    is_atm_done_2_2 <= (req_atm_cnt_2 == req_atm)
    is_atm_done_3_3 <= (req_atm_cnt_3 == req_atm)
    is_atm_done <= cat(is_atm_done_3_3, is_atm_done_2_2, is_atm_done_1_1, is_atm_done_0_0)
    dma_rd_req_pd_46_32 <= dma_rd_req_size[14..0]
    dma_rd_req_pd <= cat(dma_rd_req_pd_46_32, dma_rd_req_addr)
    cbuf_wr_info_pd <= cat(
      lit(0, width: 3), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), cbuf_wr_info_mask
    )
  end
end
