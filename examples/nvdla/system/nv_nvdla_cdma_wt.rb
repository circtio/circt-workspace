# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_wt.v:2 (fixed configuration)
class NvNvdlaCdmaWt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_wt"
  end

  WT_STATE_IDLE = 0
  WT_STATE_PEND = 1
  WT_STATE_DONE = 3
  WT_STATE_BUSY = 2
  SRC_ID_WT = 0

  input :nvdla_core_clk
  input :nvdla_core_ng_clk
  input :nvdla_core_rstn
  input :cdma_wt2mcif_rd_req_ready
  input :mcif2cdma_wt_rd_rsp_pd, width: 65
  input :mcif2cdma_wt_rd_rsp_valid
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_arb_weight, width: 4
  input :reg2dp_arb_wmb, width: 4
  input :reg2dp_byte_per_kernel, width: 18
  input :reg2dp_data_bank, width: 5
  input :reg2dp_dma_en
  input :reg2dp_nan_to_zero
  input :reg2dp_op_en
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_skip_weight_rls
  input :reg2dp_weight_addr_high, width: 32
  input :reg2dp_weight_addr_low, width: 29
  input :reg2dp_weight_bank, width: 5
  input :reg2dp_weight_bytes, width: 32
  input :reg2dp_weight_format
  input :reg2dp_weight_kernel, width: 13
  input :reg2dp_weight_ram_type
  input :reg2dp_weight_reuse
  input :reg2dp_wgs_addr_high, width: 32
  input :reg2dp_wgs_addr_low, width: 29
  input :reg2dp_wmb_addr_high, width: 32
  input :reg2dp_wmb_addr_low, width: 29
  input :reg2dp_wmb_bytes, width: 28
  input :sc2cdma_wmb_entries, width: 9
  input :sc2cdma_wt_entries, width: 15
  input :sc2cdma_wt_kernels, width: 14
  input :sc2cdma_wt_pending_req
  input :sc2cdma_wt_updt
  input :status2dma_fsm_switch
  output :cdma2buf_wt_wr_en
  output :cdma2buf_wt_wr_addr, width: 17
  output :cdma2buf_wt_wr_data, width: 64
  output :cdma2sc_wmb_entries, width: 12
  output :cdma2sc_wt_entries, width: 15
  output :cdma2sc_wt_kernels, width: 14
  output :cdma2sc_wt_pending_ack
  output :cdma2sc_wt_updt
  output :cdma_wt2mcif_rd_req_pd, width: 47
  output :cdma_wt2mcif_rd_req_valid
  output :dp2reg_inf_weight_num, width: 32
  output :dp2reg_nan_weight_num, width: 32
  output :dp2reg_wt_flush_done
  output :dp2reg_wt_rd_latency, width: 32
  output :dp2reg_wt_rd_stall, width: 32
  output :mcif2cdma_wt_rd_rsp_ready
  output :wt2status_state, width: 2

  wire :byte_per_kernel, width: 19
  wire :cur_state, width: 2
  wire :dbg_dma_req_src_b0, width: 2
  wire :dbg_dma_req_src_b1, width: 2
  wire :dbg_src_rd_ptr
  wire :dbg_src_wr_ptr
  wire :dbg_wmb_kernel_bits, width: 32
  wire :dbg_wt_kernel_bytes, width: 32
  wire :dma_req_size, width: 4
  wire :dma_req_size_out, width: 3
  wire :wt_local_data_w, width: 64
  wire :wt_local_data, width: 64
  wire :wmb_local_data_w, width: 64
  wire :wmb_local_data, width: 64
  wire :wgs_local_data, width: 64
  wire :dma_rsp_data_p0, width: 64
  wire :wt_cbuf_wr_data_ori_w, width: 64
  wire :wt_cbuf_wr_data_w, width: 64
  wire :wmb_cbuf_wr_data_w, width: 64
  wire :cdma2buf_wt_wr_data_w, width: 64
  wire :dma_rsp_size, width: 4
  wire :dma_rsp_size_cnt, width: 4
  wire :group, width: 12
  wire :incr_wt_entries, width: 15
  wire :incr_wt_kernels, width: 6
  wire :incr_wt_updt
  wire :last_data_bank, width: 5
  wire :last_skip_weight_rls
  wire :last_weight_bank, width: 5
  wire :layer_st_d1
  wire :ltc_1_adv
  wire :ltc_1_cnt_dec, width: 11
  wire :ltc_1_cnt_ext, width: 11
  wire :ltc_1_cnt_inc, width: 11
  wire :ltc_1_cnt_mod, width: 11
  wire :ltc_1_cnt_new, width: 11
  wire :ltc_1_cnt_nxt, width: 11
  wire :ltc_1_cnt_cur, width: 9
  wire :ltc_1_dec
  wire :ltc_1_inc
  wire :ltc_2_adv
  wire :ltc_2_cnt_dec, width: 34
  wire :ltc_2_cnt_ext, width: 34
  wire :ltc_2_cnt_inc, width: 34
  wire :ltc_2_cnt_mod, width: 34
  wire :ltc_2_cnt_new, width: 34
  wire :ltc_2_cnt_nxt, width: 34
  wire :ltc_2_dec
  wire :ltc_2_inc
  wire :ltc_2_cnt_cur, width: 32
  wire :nan_pass
  wire :nxt_state, width: 2
  wire :outs_dp2reg_wt_rd_latency, width: 9
  wire :pending_ack
  wire :pending_req
  wire :pending_req_d1
  wire :pre_wt_fetched_cnt, width: 26
  wire :pre_wt_required_bytes, width: 32
  wire :required_valid
  wire :sc_wt_entries, width: 15
  wire :sc_wt_updt
  wire :status_done
  wire :status_done_cnt, width: 4
  wire :status_group_cnt, width: 12
  wire :stl_adv
  wire :stl_cnt_cur, width: 32
  wire :stl_cnt_dec, width: 34
  wire :stl_cnt_ext, width: 34
  wire :stl_cnt_inc, width: 34
  wire :stl_cnt_mod, width: 34
  wire :stl_cnt_new, width: 34
  wire :stl_cnt_nxt, width: 34
  wire :weight_bank, width: 6
  wire :weight_bank_end, width: 7
  wire :wt_cbuf_flush_idx, width: 18
  wire :wt_cbuf_wr_idx, width: 17
  wire :wt_data_avl, width: 17
  wire :wt_data_onfly, width: 14
  wire :wt_data_stored, width: 17
  wire :wt_fetched_cnt, width: 26
  wire :wt_fp16_inf_flag, width: 32
  wire :wt_fp16_inf_vld
  wire :wt_fp16_nan_flag, width: 32
  wire :wt_fp16_nan_vld
  wire :wt_local_data_vld
  wire :wt_rd_latency_cen
  wire :wt_rd_latency_clr
  wire :wt_rd_latency_dec
  wire :wt_rd_latency_inc
  wire :wt_rd_stall_cen
  wire :wt_rd_stall_clr
  wire :wt_rd_stall_inc
  wire :wt_req_done_d2
  wire :wt_req_done_d3
  wire :wt_req_last_d2
  wire :wt_req_size_d1, width: 4
  wire :wt_req_size_d2, width: 4
  wire :wt_req_size_d3, width: 4
  wire :wt_req_size_out_d2, width: 3
  wire :wt_req_size_out_d3, width: 3
  wire :wt_req_stage_vld_d1
  wire :wt_req_stage_vld_d2
  wire :wt_req_vld_d3
  wire :wt_required_bytes, width: 32
  wire :arb_sp_out_vld
  wire :arb_sp_out_rdy
  wire :cdma2buf_wt_wr_addr_w, width: 17
  wire :cdma2buf_wt_wr_en_w
  wire :clear_all
  wire :data_bank_w, width: 6
  wire :dbg_dma_req_src, width: 2
  wire :dbg_full_weight
  wire :dbg_src_rd_ptr_en
  wire :dbg_src_rd_ptr_w
  wire :dbg_src_wr_ptr_en
  wire :dbg_src_wr_ptr_w
  wire :dbg_wt_kernel_bytes_w, width: 32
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
  wire :dma_req_fifo_data, width: 6
  wire :dma_req_fifo_ready
  wire :dma_req_fifo_req
  wire :dma_req_src, width: 2
  wire :dma_rsp_fifo_data, width: 6
  wire :dma_rsp_fifo_ready
  wire :dma_rsp_fifo_req
  wire :dma_rsp_size_cnt_inc, width: 4
  wire :dma_rsp_size_cnt_w, width: 4
  wire :dma_rsp_src, width: 2
  wire :dp2reg_inf_weight_num_inc, width: 32
  wire :dp2reg_inf_weight_num_w, width: 32
  wire :dp2reg_nan_weight_num_inc, width: 32
  wire :dp2reg_nan_weight_num_w, width: 32
  wire :dp2reg_wt_rd_stall_dec
  wire :fetch_done
  wire :group_op, width: 11
  wire :group_w, width: 12
  wire :incr_wt_cnt, width: 26
  wire :incr_wt_entries_d0, width: 15
  wire :incr_wt_entries_w, width: 15
  wire :incr_wt_kernels_d0, width: 6
  wire :incr_wt_kernels_w, width: 6
  wire :incr_wt_updt_d0
  wire :inf_carry
  wire :inf_reg_en
  wire :is_compressed
  wire :is_fp16
  wire :is_int8
  wire :is_nxt_running
  wire :is_pending
  wire :is_running
  wire :layer_end
  wire :layer_st
  wire :mon_dma_rsp_size_cnt_inc
  wire :mon_incr_wt_cnt
  wire :mon_wt_cbuf_flush_idx_w
  wire :mon_wt_data_avl_w
  wire :mon_wt_data_onfly_w
  wire :mon_wt_data_stored_w
  wire :mon_wt_fetched_cnt_inc
  wire :mon_wt_req_burst_cnt_dec
  wire :mon_wt_req_sum
  wire :mon_wt_required_bytes_w
  wire :nan_carry
  wire :nan_pass_w
  wire :nan_reg_en
  wire :need_pending
  wire :normal_bpg, width: 24
  wire :pending_req_end
  wire :pre_wt_fetched_cnt_w, width: 26
  wire :pre_wt_required_bytes_w, width: 32
  wire :rd_req_rdyi
  wire :required_valid_w
  wire :status_done_cnt_w, width: 5
  wire :status_done_w
  wire :status_group_cnt_inc, width: 12
  wire :status_group_cnt_w, width: 12
  wire :status_last_group
  wire :status_update
  wire :weight_bank_end_w, width: 7
  wire :weight_bank_w, width: 6
  wire :wt2status_state_w, width: 2
  wire :wt_cbuf_flush_idx_w, width: 18
  wire :wt_cbuf_flush_vld_w
  wire :wt_cbuf_wr_idx_inc, width: 18
  wire :wt_cbuf_wr_idx_set
  wire :wt_cbuf_wr_idx_w, width: 17
  wire :wt_cbuf_wr_idx_wrap
  wire :wt_cbuf_wr_vld_w
  wire :wt_data_avl_sub, width: 17
  wire :wt_data_avl_w, width: 17
  wire :wt_data_onfly_add, width: 4
  wire :wt_data_onfly_reg_en
  wire :wt_data_onfly_sub, width: 4
  wire :wt_data_onfly_w, width: 14
  wire :wt_data_stored_sub, width: 17
  wire :wt_data_stored_w, width: 17
  wire :wt_fetched_cnt_inc, width: 26
  wire :wt_fetched_cnt_w, width: 26
  wire :wt_fp16_exp_flag_w, width: 32
  wire :wt_fp16_inf_flag_w, width: 32
  wire :wt_fp16_inf_sum, width: 6
  wire :wt_fp16_inf_vld_w
  wire :wt_fp16_manti_flag_w, width: 32
  wire :wt_fp16_nan_flag_w, width: 32
  wire :wt_fp16_nan_sum, width: 6
  wire :wt_fp16_nan_vld_w
  wire :wt_local_data_cnt, width: 2
  wire :wt_local_data_reg_en
  wire :wt_local_data_vld_w
  wire :wt_req_addr_w, width: 61
  wire :wt_req_addr_d2, width: 61
  wire :wt_req_addr_d3, width: 61
  wire :dma_req_addr, width: 61
  wire :wt_req_addr_inc, width: 58
  wire :wmb_req_addr_w, width: 61
  wire :wmb_req_addr_d2, width: 61
  wire :wmb_req_addr_d3, width: 61
  wire :wmb_req_addr_inc, width: 58
  wire :wgs_req_addr_w, width: 61
  wire :wgs_req_addr_inc, width: 61
  wire :wgs_req_addr_d1, width: 61
  wire :arb_wrr_req_package_in_00, width: 70
  wire :arb_wrr_req_package_in_01, width: 70
  wire :arb_wrr_out_package_w, width: 70
  wire :arb_wrr_out_package, width: 70
  wire :arb_wrr_out_back_package, width: 70
  wire :arb_sp_req_package_in_00, width: 70
  wire :arb_sp_req_package_in_01, width: 70
  wire :wt_req_burst_cnt_w, width: 29
  wire :wt_req_burst_cnt_d1, width: 29
  wire :wt_req_burst_cnt_dec, width: 29
  wire :wmb_req_burst_cnt_w, width: 25
  wire :wmb_req_burst_cnt_dec, width: 25
  wire :wt_req_done_w
  wire :wt_req_last_w
  wire :wt_req_overflow
  wire :wt_req_overflow_d3
  wire :wt_req_rdy
  wire :wt_req_reg_en
  wire :wt_req_reg_en_d0
  wire :wt_req_reg_en_d1
  wire :wt_req_reg_en_d2
  wire :wt_req_size_addr_limit, width: 4
  wire :wt_req_size_out_w, width: 3
  wire :wt_req_size_w, width: 4
  wire :wt_req_src_d3, width: 2
  wire :wt_req_sum, width: 17
  wire :wt_req_vld_w
  wire :wt_required_bytes_w, width: 32
  wire :wt_required_en
  wire :wt_rsp_valid
  wire :wt_satisfied
  wire :dmaif_rd_rsp_prdy
  wire :dmaif_rd_rsp_pvld
  wire :dmaif_rd_rsp_pd, width: 65
  wire :wt_wr_dmatx_cnt, width: 17
  wire :incr_wt_kernels_d1, width: 6
  wire :incr_wt_entries_d1, width: 15
  wire :incr_wt_updt_d1
  wire :incr_wt_kernels_d2, width: 6
  wire :incr_wt_entries_d2, width: 15
  wire :incr_wt_updt_d2
  wire :incr_wt_kernels_d3, width: 6
  wire :incr_wt_entries_d3, width: 15
  wire :incr_wt_updt_d3
  wire :u_8atmm_fifo_pwrbus_ram_pd, width: 32
  wire :u_fifo_rd_data, width: 6
  wire :dma_rd_req_pd_31_0, width: 32

  instance :NV_NVDLA_PDP_RDMA_rdreq, NvNvdlaDmaifRdreq
  port :nvdla_core_clk => [:NV_NVDLA_PDP_RDMA_rdreq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_PDP_RDMA_rdreq, :nvdla_core_rstn]
  port :reg2dp_weight_ram_type => [:NV_NVDLA_PDP_RDMA_rdreq, :reg2dp_src_ram_type]
  port [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_pd] => :cdma_wt2mcif_rd_req_pd
  port [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_valid] => :cdma_wt2mcif_rd_req_valid
  port :cdma_wt2mcif_rd_req_ready => [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_ready]
  port :dma_rd_req_pd => [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_pd]
  port :dma_rd_req_vld => [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_vld]
  port [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_rdy] => :dma_rd_req_rdy

  instance :NV_NVDLA_PDP_RDMA_rdrsp, NvNvdlaDmaifRdrsp
  port :nvdla_core_clk => [:NV_NVDLA_PDP_RDMA_rdrsp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_PDP_RDMA_rdrsp, :nvdla_core_rstn]
  port :mcif2cdma_wt_rd_rsp_pd => [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_pd]
  port :mcif2cdma_wt_rd_rsp_valid => [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_valid]
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :mcif_rd_rsp_ready] => :mcif2cdma_wt_rd_rsp_ready
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_pd] => :dmaif_rd_rsp_pd
  port [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_pvld] => :dmaif_rd_rsp_pvld
  port :dmaif_rd_rsp_prdy => [:NV_NVDLA_PDP_RDMA_rdrsp, :dmaif_rd_rsp_prdy]

  instance :u_8atmm_fifo, NvNvdlaCdmaWt8atmmFifo65x8
  port :nvdla_core_clk => [:u_8atmm_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_8atmm_fifo, :nvdla_core_rstn]
  port [:u_8atmm_fifo, :lat_wr_prdy] => :dmaif_rd_rsp_prdy
  port :dmaif_rd_rsp_pvld => [:u_8atmm_fifo, :lat_wr_pvld]
  port :dmaif_rd_rsp_pd => [:u_8atmm_fifo, :lat_wr_pd]
  port :dma_rd_rsp_rdy => [:u_8atmm_fifo, :lat_rd_prdy]
  port [:u_8atmm_fifo, :lat_rd_pvld] => :dma_rd_rsp_vld
  port [:u_8atmm_fifo, :lat_rd_pd] => :dma_rd_rsp_pd
  port :u_8atmm_fifo_pwrbus_ram_pd => [:u_8atmm_fifo, :pwrbus_ram_pd]

  instance :u_fifo, NvNvdlaCdmaWtFifo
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
             reset_values: { cur_state: WT_STATE_IDLE } do
    cur_state <= nxt_state
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { status_done_cnt: 0 } do
    status_done_cnt <= mux(((layer_st | is_running) == lit(1, width: 1)), status_done_cnt_w[3..0], status_done_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt2status_state: 0 } do
    wt2status_state <= wt2status_state_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pending_req: 0 } do
    pending_req <= sc2cdma_wt_pending_req
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pending_req_d1: 0 } do
    pending_req_d1 <= pending_req
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pending_ack: 0 } do
    pending_ack <= is_pending
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_data_bank: 31 } do
    last_data_bank <= case_expr(layer_end, {
      1 => reg2dp_data_bank,
      0 => last_data_bank
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_weight_bank: 31 } do
    last_weight_bank <= case_expr(layer_end, {
      1 => reg2dp_weight_bank,
      0 => last_weight_bank
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_skip_weight_rls: 0 } do
    last_skip_weight_rls <= case_expr(layer_end, {
      1 => reg2dp_skip_weight_rls,
      0 => last_skip_weight_rls
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { layer_st_d1: 0 } do
    layer_st_d1 <= layer_st
  end

  sequential clock: :nvdla_core_clk do
    byte_per_kernel <= case_expr(layer_st, {
      1 => (reg2dp_byte_per_kernel.resize(19) + lit(1, width: 19)).resize(19),
      0 => byte_per_kernel
    }, default: lit(0, width: 19), width: 19)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { group: 0xfff } do
    group <= case_expr(layer_st, {
      1 => group_w,
      0 => group
    }, default: lit(0, width: 12), width: 12)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_bank: 63 } do
    weight_bank <= case_expr(layer_st, {
      1 => weight_bank_w,
      0 => weight_bank
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_bank_end: 127 } do
    weight_bank_end <= case_expr(layer_st, {
      1 => weight_bank_end_w,
      0 => weight_bank_end
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { nan_pass: 1 } do
    nan_pass <= case_expr(layer_st, {
      1 => nan_pass_w,
      0 => nan_pass
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_size_d1: 0 } do
    wt_req_size_d1 <= case_expr(wt_req_reg_en_d0, {
      1 => wt_req_size_w,
      0 => wt_req_size_d1
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_burst_cnt_d1: 0 } do
    wt_req_burst_cnt_d1 <= case_expr(wt_req_reg_en_d0, {
      1 => wt_req_burst_cnt_w,
      0 => wt_req_burst_cnt_d1
    }, default: lit(0, width: 29), width: 29)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_stage_vld_d1: 0 } do
    wt_req_stage_vld_d1 <= is_nxt_running
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_addr_d2: 0 } do
    wt_req_addr_d2 <= case_expr(wt_req_reg_en_d1, {
      1 => wt_req_addr_w,
      0 => wt_req_addr_d2
    }, default: lit(0, width: 61), width: 61)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_size_d2: 0 } do
    wt_req_size_d2 <= case_expr(wt_req_reg_en_d1, {
      1 => wt_req_size_d1,
      0 => wt_req_size_d2
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_size_out_d2: 0 } do
    wt_req_size_out_d2 <= case_expr(wt_req_reg_en_d1, {
      1 => wt_req_size_out_w,
      0 => wt_req_size_out_d2
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_last_d2: 0 } do
    wt_req_last_d2 <= case_expr(wt_req_reg_en_d1, {
      1 => wt_req_last_w,
      0 => wt_req_last_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_done_d2: 1 } do
    wt_req_done_d2 <= case_expr(wt_req_reg_en_d1, {
      1 => wt_req_done_w,
      0 => wt_req_done_d2
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_stage_vld_d2: 0 } do
    wt_req_stage_vld_d2 <= (wt_req_stage_vld_d1 & is_nxt_running)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_vld_d3: 0 } do
    wt_req_vld_d3 <= wt_req_vld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_addr_d3: 0 } do
    wt_req_addr_d3 <= case_expr(wt_req_reg_en_d2, {
      1 => wt_req_addr_d2,
      0 => wt_req_addr_d3
    }, default: lit(0, width: 61), width: 61)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_size_d3: 0 } do
    wt_req_size_d3 <= case_expr(wt_req_reg_en_d2, {
      1 => wt_req_size_d2,
      0 => wt_req_size_d3
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_size_out_d3: 0 } do
    wt_req_size_out_d3 <= case_expr(wt_req_reg_en_d2, {
      1 => wt_req_size_out_d2,
      0 => wt_req_size_out_d3
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_done_d3: 1 } do
    wt_req_done_d3 <= case_expr(wt_req_reg_en_d2, {
      1 => (is_running & wt_req_done_d2),
      0 => wt_req_done_d3
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_wr_dmatx_cnt: 0 } do
    _wt_wr_dmatx_cnt_1 = mux(((~wt_cbuf_wr_vld_w) & sc_wt_updt), (wt_wr_dmatx_cnt - sc_wt_entries.resize(17)), wt_wr_dmatx_cnt)
    _wt_wr_dmatx_cnt_2 = mux((wt_cbuf_wr_vld_w & sc_wt_updt), ((wt_wr_dmatx_cnt + lit(1, width: 17)).resize(17) - sc_wt_entries.resize(17)), _wt_wr_dmatx_cnt_1)
    wt_wr_dmatx_cnt <= mux((wt_cbuf_wr_vld_w & (~sc_wt_updt)), (wt_wr_dmatx_cnt + lit(1, width: 17)).resize(17), _wt_wr_dmatx_cnt_2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbg_src_rd_ptr: 0 } do
    dbg_src_rd_ptr <= dbg_src_rd_ptr_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbg_src_wr_ptr: 0 } do
    dbg_src_wr_ptr <= dbg_src_wr_ptr_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbg_dma_req_src_b0: 0 } do
    dbg_dma_req_src_b0 <= case_expr((dbg_src_wr_ptr_en & (~dbg_src_wr_ptr)), {
      1 => dma_req_src,
      0 => dbg_dma_req_src_b0
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbg_dma_req_src_b1: 0 } do
    dbg_dma_req_src_b1 <= case_expr((dbg_src_wr_ptr_en & dbg_src_wr_ptr), {
      1 => dma_req_src,
      0 => dbg_dma_req_src_b1
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dma_rsp_size_cnt: 0 } do
    dma_rsp_size_cnt <= case_expr((dma_rd_rsp_vld & dma_rd_rsp_rdy), {
      1 => dma_rsp_size_cnt_w,
      0 => dma_rsp_size_cnt
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk do
    wt_local_data <= case_expr(wt_local_data_reg_en, {
      1 => wt_local_data_w,
      0 => wt_local_data
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_local_data_vld: 0 } do
    wt_local_data_vld <= case_expr(wt_rsp_valid, {
      1 => wt_local_data_vld_w,
      0 => wt_local_data_vld
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_cbuf_wr_idx: 0 } do
    wt_cbuf_wr_idx <= case_expr(((wt_cbuf_wr_idx_set | clear_all) | wt_cbuf_wr_vld_w), {
      1 => wt_cbuf_wr_idx_w,
      0 => wt_cbuf_wr_idx
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_cbuf_flush_idx: 0 } do
    wt_cbuf_flush_idx <= case_expr(wt_cbuf_flush_vld_w, {
      1 => wt_cbuf_flush_idx_w,
      0 => wt_cbuf_flush_idx
    }, default: lit(0, width: 18), width: 18)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma2buf_wt_wr_en: 0 } do
    cdma2buf_wt_wr_en <= cdma2buf_wt_wr_en_w
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma2buf_wt_wr_addr: 0 } do
    cdma2buf_wt_wr_addr <= case_expr(cdma2buf_wt_wr_en_w, {
      1 => cdma2buf_wt_wr_addr_w,
      0 => cdma2buf_wt_wr_addr
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdma2buf_wt_wr_data: 0 } do
    cdma2buf_wt_wr_data <= case_expr(cdma2buf_wt_wr_en_w, {
      1 => cdma2buf_wt_wr_data_w,
      0 => cdma2buf_wt_wr_data
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc_wt_updt: 0 } do
    sc_wt_updt <= sc2cdma_wt_updt
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc_wt_entries: 0 } do
    sc_wt_entries <= case_expr(sc2cdma_wt_updt, {
      1 => sc2cdma_wt_entries,
      0 => sc_wt_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_data_onfly: 0 } do
    wt_data_onfly <= case_expr(wt_data_onfly_reg_en, {
      1 => wt_data_onfly_w,
      0 => wt_data_onfly
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_data_stored: 0 } do
    wt_data_stored <= case_expr((wt_cbuf_wr_vld_w | status_update), {
      1 => wt_data_stored_w,
      0 => wt_data_stored
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_data_avl: 0 } do
    wt_data_avl <= case_expr(((status_update | sc_wt_updt) | clear_all), {
      1 => wt_data_avl_w,
      0 => wt_data_avl
    }, default: lit(0, width: 17), width: 17)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { required_valid: 0 } do
    required_valid <= required_valid_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_required_bytes: 0 } do
    wt_required_bytes <= case_expr((layer_st | wt_required_en), {
      1 => wt_required_bytes_w,
      0 => wt_required_bytes
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { status_group_cnt: 0 } do
    status_group_cnt <= case_expr((layer_st | status_update), {
      1 => status_group_cnt_w,
      0 => status_group_cnt
    }, default: lit(0, width: 12), width: 12)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { status_done: 0 } do
    status_done <= case_expr((layer_st | status_update), {
      1 => status_done_w,
      0 => status_done
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_wt_required_bytes: 0 } do
    pre_wt_required_bytes <= case_expr((layer_st | status_update), {
      1 => pre_wt_required_bytes_w,
      0 => pre_wt_required_bytes
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_fetched_cnt: 0 } do
    wt_fetched_cnt <= case_expr((layer_st | wt_cbuf_wr_vld_w), {
      1 => wt_fetched_cnt_w,
      0 => wt_fetched_cnt
    }, default: lit(0, width: 26), width: 26)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_updt: 0 } do
    incr_wt_updt <= status_update
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pre_wt_fetched_cnt: 0 } do
    pre_wt_fetched_cnt <= case_expr(status_update, {
      1 => pre_wt_fetched_cnt_w,
      0 => pre_wt_fetched_cnt
    }, default: lit(0, width: 26), width: 26)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_entries: 0 } do
    incr_wt_entries <= case_expr(status_update, {
      1 => incr_wt_entries_w,
      0 => incr_wt_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_kernels: 0 } do
    incr_wt_kernels <= case_expr(status_update, {
      1 => incr_wt_kernels_w,
      0 => incr_wt_kernels
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_kernels_d1: 0 } do
    incr_wt_kernels_d1 <= case_expr(incr_wt_updt_d0, {
      1 => incr_wt_kernels_d0,
      0 => incr_wt_kernels_d1
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_entries_d1: 0 } do
    incr_wt_entries_d1 <= case_expr(incr_wt_updt_d0, {
      1 => incr_wt_entries_d0,
      0 => incr_wt_entries_d1
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_updt_d1: 0 } do
    incr_wt_updt_d1 <= incr_wt_updt_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_kernels_d2: 0 } do
    incr_wt_kernels_d2 <= case_expr(incr_wt_updt_d1, {
      1 => incr_wt_kernels_d1,
      0 => incr_wt_kernels_d2
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_entries_d2: 0 } do
    incr_wt_entries_d2 <= case_expr(incr_wt_updt_d1, {
      1 => incr_wt_entries_d1,
      0 => incr_wt_entries_d2
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_updt_d2: 0 } do
    incr_wt_updt_d2 <= incr_wt_updt_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_kernels_d3: 0 } do
    incr_wt_kernels_d3 <= case_expr(incr_wt_updt_d2, {
      1 => incr_wt_kernels_d2,
      0 => incr_wt_kernels_d3
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_entries_d3: 0 } do
    incr_wt_entries_d3 <= case_expr(incr_wt_updt_d2, {
      1 => incr_wt_entries_d2,
      0 => incr_wt_entries_d3
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { incr_wt_updt_d3: 0 } do
    incr_wt_updt_d3 <= incr_wt_updt_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rd_stall_inc: 0 } do
    wt_rd_stall_inc <= ((dma_rd_req_vld & (~dma_rd_req_rdy)) & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rd_stall_clr: 0 } do
    wt_rd_stall_clr <= (status2dma_fsm_switch & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rd_stall_cen: 0 } do
    wt_rd_stall_cen <= (reg2dp_op_en & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stl_cnt_cur: 0 } do
    stl_cnt_cur <= mux(wt_rd_stall_cen, stl_cnt_nxt[31..0], stl_cnt_cur)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rd_latency_inc: 0 } do
    wt_rd_latency_inc <= ((dma_rd_req_vld & dma_rd_req_rdy) & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rd_latency_dec: 0 } do
    wt_rd_latency_dec <= (dma_rsp_fifo_ready & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rd_latency_clr: 0 } do
    wt_rd_latency_clr <= status2dma_fsm_switch
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rd_latency_cen: 0 } do
    wt_rd_latency_cen <= (reg2dp_op_en & reg2dp_dma_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ltc_1_cnt_cur: 0 } do
    ltc_1_cnt_cur <= mux(wt_rd_latency_cen, ltc_1_cnt_nxt[8..0], ltc_1_cnt_cur)
  end

  behavior do
    dp2reg_wt_rd_latency <= lit(0, width: 32)
    _nxt_state_3 = mux(((reg2dp_op_en & reg2dp_weight_reuse) & last_skip_weight_rls), lit(WT_STATE_DONE, width: 2), mux(reg2dp_op_en, lit(WT_STATE_BUSY, width: 2), cur_state))
    nxt_state <= case_expr(cur_state, {
      WT_STATE_IDLE => mux((reg2dp_op_en & need_pending), lit(WT_STATE_PEND, width: 2), _nxt_state_3),
      WT_STATE_PEND => mux(pending_req_end, lit(WT_STATE_BUSY, width: 2), cur_state),
      WT_STATE_BUSY => mux(fetch_done, lit(WT_STATE_DONE, width: 2), cur_state),
      WT_STATE_DONE => mux(status2dma_fsm_switch, lit(WT_STATE_IDLE, width: 2), cur_state)
    }, default: cur_state, width: 2)
    _status_done_cnt_w_4 = mux((status_done & (status_done_cnt != lit(8, width: 4))), (status_done_cnt.resize(5) + lit(1, width: 5)).resize(5), status_done_cnt.resize(5))
    status_done_cnt_w <= mux(layer_st, lit(0, width: 5), _status_done_cnt_w_4)
    fetch_done <= (status_done & (status_done_cnt == lit(8, width: 4)))
    need_pending <= ((last_data_bank != reg2dp_data_bank) | (last_weight_bank != reg2dp_weight_bank))
    layer_st <= (reg2dp_op_en & (cur_state == lit(WT_STATE_IDLE, width: 2)))
    layer_end <= status2dma_fsm_switch
    is_running <= (cur_state == lit(WT_STATE_BUSY, width: 2))
    is_pending <= (cur_state == lit(WT_STATE_PEND, width: 2))
    clear_all <= (pending_ack & pending_req)
    is_nxt_running <= (nxt_state == lit(WT_STATE_BUSY, width: 2))
    _wt2status_state_w_5 = case_expr(nxt_state, {
      WT_STATE_PEND => lit(1, width: 32),
      WT_STATE_BUSY => lit(2, width: 32),
      WT_STATE_DONE => lit(3, width: 32)
    }, default: lit(0, width: 32), width: 32)
    wt2status_state_w <= _wt2status_state_w_5.resize(2)
    pending_req_end <= (pending_req_d1 & (~pending_req))
    cdma2sc_wt_pending_ack <= pending_ack
    is_int8 <= lit(1, width: 1)
    is_fp16 <= lit(0, width: 1)
    group_op <= cat(lit(0, width: 1).replicate(1), reg2dp_weight_kernel[12..3])
    group_w <= (group_op.resize(12) + lit(1, width: 12)).resize(12)
    data_bank_w <= (reg2dp_data_bank.resize(6) + lit(1, width: 6)).resize(6)
    weight_bank_w <= (reg2dp_weight_bank.resize(6) + lit(1, width: 6)).resize(6)
    weight_bank_end_w <= (weight_bank_w.resize(7) + data_bank_w.resize(7)).resize(7)
    nan_pass_w <= ((~reg2dp_nan_to_zero) | (~is_fp16))
    is_compressed <= lit(0, width: 1)
    wt_req_reg_en_d0 <= wt_req_reg_en
    wt_req_burst_cnt_dec <= (wt_req_burst_cnt_d1.resize(30) - cat(lit(0, width: 25), wt_req_size_d1).resize(30))[28..0]
    mon_wt_req_burst_cnt_dec <= (wt_req_burst_cnt_d1.resize(30) - cat(lit(0, width: 25), wt_req_size_d1).resize(30))[29]
    wt_req_burst_cnt_w <= mux(layer_st, reg2dp_weight_bytes[31..3], wt_req_burst_cnt_dec)
    wt_req_size_addr_limit <= mux(layer_st, (lit(8, width: 4) - reg2dp_weight_addr_low[2..0].resize(4)), lit(8, width: 4))
    wt_req_size_w <= mux((cat(lit(0, width: 25), wt_req_size_addr_limit) > wt_req_burst_cnt_w), wt_req_burst_cnt_w[3..0], wt_req_size_addr_limit)
    wt_req_reg_en_d1 <= wt_req_reg_en
    wt_req_last_w <= (wt_req_stage_vld_d1 & (wt_req_burst_cnt_d1 == cat(lit(0, width: 1).replicate(25), wt_req_size_d1)))
    wt_req_addr_inc <= (wt_req_addr_d2[60..3] + lit(1, width: 58)).resize(58)
    wt_req_addr_w <= mux((~wt_req_stage_vld_d2), cat(reg2dp_weight_addr_high, reg2dp_weight_addr_low), cat(wt_req_addr_inc, lit(0, width: 3)))
    wt_req_size_out_w <= (wt_req_size_d1[2..0] - lit(1, width: 3))
    wt_req_done_w <= mux(layer_st, lit(0, width: 1), mux(wt_req_last_d2, lit(1, width: 1), wt_req_done_d2))
    wt_req_reg_en_d2 <= wt_req_reg_en
    wt_req_vld_w <= (is_nxt_running & wt_req_stage_vld_d2)
    wt_req_src_d3 <= lit(SRC_ID_WT, width: 2)
    _wt_req_sum_6 = ((wt_data_onfly.resize(18) + wt_data_stored.resize(18)).resize(18) + wt_data_avl.resize(18)).resize(18)
    wt_req_sum <= _wt_req_sum_6[16..0]
    mon_wt_req_sum <= _wt_req_sum_6[17]
    _wt_req_overflow_7 = (wt_req_sum.resize(32) > (cat(weight_bank, lit(0, width: 9)).resize(32) + lit(8, width: 32)).resize(32))
    wt_req_overflow <= (is_running & _wt_req_overflow_7)
    wt_req_overflow_d3 <= wt_req_overflow
    wt_req_reg_en <= (layer_st | (is_running & ((~wt_req_vld_d3) | wt_req_rdy)))
    arb_sp_out_rdy <= (dma_rd_req_rdy & dma_req_fifo_ready)
    arb_sp_out_vld <= ((wt_req_vld_d3 & (~wt_req_overflow_d3)) & (~wt_req_done_d3))
    wt_req_rdy <= (arb_sp_out_rdy & arb_sp_out_vld)
    dma_req_src <= wt_req_src_d3
    dma_req_size <= wt_req_size_d3
    dma_req_size_out <= wt_req_size_out_d3
    dma_req_addr <= wt_req_addr_d3
    dma_rd_req_vld <= (arb_sp_out_vld & dma_req_fifo_ready)
    dma_rd_req_addr <= cat(dma_req_addr, lit(0, width: 3))
    dma_rd_req_size <= cat(lit(0, width: 1).replicate(12), dma_req_size_out)
    dma_rd_req_type <= reg2dp_weight_ram_type
    dma_rd_rsp_rdy <= (wt_wr_dmatx_cnt < cat(weight_bank, lit(0, width: 9)).resize(17))
    dma_req_fifo_req <= (arb_sp_out_vld & dma_rd_req_rdy)
    dma_req_fifo_data <= cat(dma_req_src, dma_req_size)
    dbg_src_rd_ptr_en <= (cdma_wt2mcif_rd_req_valid & cdma_wt2mcif_rd_req_ready)
    dbg_src_rd_ptr_w <= ((~layer_st) & (dbg_src_rd_ptr ^ dbg_src_rd_ptr_en))
    dbg_src_wr_ptr_en <= ((dma_rd_req_vld & dma_req_fifo_ready) & dma_rd_req_rdy)
    dbg_src_wr_ptr_w <= ((~layer_st) & (dbg_src_wr_ptr ^ dbg_src_wr_ptr_en))
    dbg_dma_req_src <= mux(dbg_src_rd_ptr, dbg_dma_req_src_b1, dbg_dma_req_src_b0)
    dma_rd_rsp_data <= dma_rd_rsp_pd[63..0]
    dma_rd_rsp_mask <= dma_rd_rsp_pd[64]
    dma_rsp_size <= dma_rsp_fifo_data[3..0]
    dma_rsp_src <= dma_rsp_fifo_data[5..4]
    dma_rsp_size_cnt_inc <= (dma_rsp_size_cnt.resize(5) + dma_rd_rsp_mask.resize(5)).resize(5)[3..0]
    mon_dma_rsp_size_cnt_inc <= (dma_rsp_size_cnt.resize(5) + dma_rd_rsp_mask.resize(5)).resize(5)[4]
    dma_rsp_size_cnt_w <= mux((dma_rsp_size_cnt_inc == dma_rsp_size), lit(0, width: 4), dma_rsp_size_cnt_inc)
    dma_rsp_fifo_ready <= ((dma_rd_rsp_vld & dma_rd_rsp_rdy) & (dma_rsp_size_cnt_inc == dma_rsp_size))
    wt_rsp_valid <= ((dma_rd_rsp_vld & dma_rd_rsp_rdy) & (dma_rsp_src == lit(SRC_ID_WT, width: 2)))
    dma_rsp_data_p0 <= dma_rd_rsp_data
    wt_local_data_cnt <= (wt_local_data_vld.resize(2) + dma_rd_rsp_mask.resize(2)).resize(2)
    wt_local_data_vld_w <= lit(0, width: 1)
    wt_local_data_reg_en <= lit(0, width: 1)
    wt_cbuf_wr_vld_w <= wt_rsp_valid
    wt_local_data_w <= lit(0, width: 64)
    wt_cbuf_wr_data_ori_w <= dma_rsp_data_p0
    wt_cbuf_wr_idx_inc <= (wt_cbuf_wr_idx.resize(18) + lit(1, width: 18)).resize(18)
    wt_cbuf_wr_idx_set <= (layer_st & (~reduce_or(wt_cbuf_wr_idx)))
    wt_cbuf_wr_idx_wrap <= (wt_cbuf_wr_idx_inc == cat(lit(0, width: 2), weight_bank_end, lit(0, width: 9)))
    wt_cbuf_wr_idx_w <= mux(((clear_all | wt_cbuf_wr_idx_set) | wt_cbuf_wr_idx_wrap), cat(lit(0, width: 2), data_bank_w, lit(0, width: 9)), wt_cbuf_wr_idx_inc[16..0])
    wt_cbuf_wr_data_w <= wt_cbuf_wr_data_ori_w
    wt_cbuf_flush_idx_w <= (wt_cbuf_flush_idx.resize(19) + lit(1, width: 19)).resize(19)[17..0]
    mon_wt_cbuf_flush_idx_w <= (wt_cbuf_flush_idx.resize(19) + lit(1, width: 19)).resize(19)[18]
    wt_cbuf_flush_vld_w <= (~wt_cbuf_flush_idx[13])
    dp2reg_wt_flush_done <= wt_cbuf_flush_idx[13]
    cdma2buf_wt_wr_en_w <= (wt_cbuf_wr_vld_w | wt_cbuf_flush_vld_w)
    _cdma2buf_wt_wr_addr_w_8 = mux(wt_cbuf_wr_vld_w, wt_cbuf_wr_idx.resize(32), (lit(0x2000, width: 32) + wt_cbuf_flush_idx[16..0].resize(32)).resize(32))
    cdma2buf_wt_wr_addr_w <= _cdma2buf_wt_wr_addr_w_8.resize(17)
    cdma2buf_wt_wr_data_w <= mux(wt_cbuf_wr_vld_w, wt_cbuf_wr_data_w, lit(0, width: 64))
    dp2reg_nan_weight_num <= lit(0, width: 32)
    dp2reg_inf_weight_num <= lit(0, width: 32)
    wt_data_onfly_add <= mux(((wt_req_reg_en_d2 & wt_req_stage_vld_d2) & (~wt_req_done_d2)), wt_req_size_d2, lit(0, width: 4))
    wt_data_onfly_sub <= mux(wt_cbuf_wr_vld_w, lit(1, width: 4), lit(0, width: 4))
    wt_data_stored_sub <= mux(status_update, cat(lit(0, width: 2), incr_wt_entries_w), lit(0, width: 17))
    wt_data_avl_sub <= mux(sc_wt_updt, cat(lit(0, width: 2), sc_wt_entries), lit(0, width: 17))
    _wt_data_onfly_w_9 = ((wt_data_onfly.resize(15) + wt_data_onfly_add.resize(15)).resize(15) - wt_data_onfly_sub.resize(15))
    wt_data_onfly_w <= _wt_data_onfly_w_9[13..0]
    mon_wt_data_onfly_w <= _wt_data_onfly_w_9[14]
    _wt_data_stored_w_10 = ((wt_data_stored.resize(18) + wt_data_onfly_sub.resize(18)).resize(18) - wt_data_stored_sub.resize(18))
    wt_data_stored_w <= _wt_data_stored_w_10[16..0]
    mon_wt_data_stored_w <= _wt_data_stored_w_10[17]
    _wt_data_avl_w_11 = ((wt_data_avl.resize(18) + wt_data_stored_sub.resize(18)).resize(18) - wt_data_avl_sub.resize(18))
    wt_data_avl_w <= mux(clear_all, lit(0, width: 18), _wt_data_avl_w_11)[16..0]
    mon_wt_data_avl_w <= mux(clear_all, lit(0, width: 18), _wt_data_avl_w_11)[17]
    wt_data_onfly_reg_en <= ((wt_req_reg_en_d2 & wt_req_stage_vld_d2) | wt_cbuf_wr_vld_w)
    status_group_cnt_inc <= (status_group_cnt + lit(1, width: 12)).resize(12)
    status_last_group <= (status_group_cnt_inc == group)
    status_group_cnt_w <= mux(layer_st, lit(0, width: 12), status_group_cnt_inc)
    status_done_w <= mux(layer_st, lit(0, width: 1), mux(status_last_group, lit(1, width: 1), status_done))
    normal_bpg <= cat(lit(0, width: 2), byte_per_kernel, lit(0, width: 3))
    _wt_required_bytes_w_12 = mux(status_last_group, cat(lit(0, width: 1), reg2dp_weight_bytes), (pre_wt_required_bytes.resize(33) + normal_bpg.resize(33)).resize(33))
    wt_required_bytes_w <= mux(layer_st, lit(0, width: 33), _wt_required_bytes_w_12)[31..0]
    mon_wt_required_bytes_w <= mux(layer_st, lit(0, width: 33), _wt_required_bytes_w_12)[32]
    wt_required_en <= ((~required_valid) & required_valid_w)
    pre_wt_required_bytes_w <= mux(layer_st, lit(0, width: 32), wt_required_bytes)
    required_valid_w <= (is_running & (~status_update))
    wt_fetched_cnt_inc <= (wt_fetched_cnt.resize(27) + lit(1, width: 27)).resize(27)[25..0]
    mon_wt_fetched_cnt_inc <= (wt_fetched_cnt.resize(27) + lit(1, width: 27)).resize(27)[26]
    wt_fetched_cnt_w <= mux(layer_st, lit(0, width: 26), wt_fetched_cnt_inc)
    wt_satisfied <= (is_running & cat(lit(0, width: 3), wt_fetched_cnt, lit(0, width: 3)).uge(wt_required_bytes))
    status_update <= mux((~required_valid), lit(0, width: 1), wt_satisfied)
    pre_wt_fetched_cnt_w <= mux(status_last_group, lit(0, width: 26), wt_fetched_cnt)
    incr_wt_cnt <= (wt_fetched_cnt.resize(27) - pre_wt_fetched_cnt.resize(27))[25..0]
    mon_incr_wt_cnt <= (wt_fetched_cnt.resize(27) - pre_wt_fetched_cnt.resize(27))[26]
    incr_wt_entries_w <= incr_wt_cnt[14..0]
    incr_wt_kernels_w <= mux((~status_last_group), lit(8, width: 6), (reg2dp_weight_kernel[2..0].resize(6) + lit(1, width: 6)).resize(6))
    incr_wt_kernels_d0 <= incr_wt_kernels
    incr_wt_entries_d0 <= incr_wt_entries
    incr_wt_updt_d0 <= incr_wt_updt
    cdma2sc_wt_entries <= incr_wt_entries_d3
    cdma2sc_wmb_entries <= lit(0, width: 12)
    cdma2sc_wt_updt <= incr_wt_updt_d3
    dp2reg_wt_rd_stall_dec <= lit(0, width: 1)
    stl_adv <= (wt_rd_stall_inc ^ dp2reg_wt_rd_stall_dec)
    stl_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)
    stl_cnt_inc <= (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    stl_cnt_dec <= (stl_cnt_cur.resize(34) - lit(1, width: 34))
    _stl_cnt_mod_13 = mux(((~wt_rd_stall_inc) & dp2reg_wt_rd_stall_dec), (stl_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_mod <= mux((wt_rd_stall_inc & (~dp2reg_wt_rd_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_13)
    _stl_cnt_new_14 = mux((wt_rd_stall_inc & (~dp2reg_wt_rd_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_13)
    stl_cnt_new <= mux(stl_adv, _stl_cnt_new_14, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_nxt <= mux(wt_rd_stall_clr, lit(0, width: 34), mux(stl_adv, _stl_cnt_new_14, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)))
    dp2reg_wt_rd_stall <= stl_cnt_cur
    ltc_1_inc <= ((outs_dp2reg_wt_rd_latency.resize(32) != lit(0x1ff, width: 32)) & wt_rd_latency_inc)
    ltc_1_dec <= ((outs_dp2reg_wt_rd_latency.resize(32) != lit(0x1ff, width: 32)) & wt_rd_latency_dec)
    ltc_1_adv <= (ltc_1_inc ^ ltc_1_dec)
    ltc_1_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur)
    ltc_1_cnt_inc <= (ltc_1_cnt_cur.resize(11) + lit(1, width: 11)).resize(11)
    ltc_1_cnt_dec <= (ltc_1_cnt_cur.resize(11) - lit(1, width: 11))
    _ltc_1_cnt_mod_15 = mux(((~ltc_1_inc) & ltc_1_dec), (ltc_1_cnt_cur.resize(11) - lit(1, width: 11)), cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur))
    ltc_1_cnt_mod <= mux((ltc_1_inc & (~ltc_1_dec)), (ltc_1_cnt_cur.resize(11) + lit(1, width: 11)).resize(11), _ltc_1_cnt_mod_15)
    _ltc_1_cnt_new_16 = mux((ltc_1_inc & (~ltc_1_dec)), (ltc_1_cnt_cur.resize(11) + lit(1, width: 11)).resize(11), _ltc_1_cnt_mod_15)
    ltc_1_cnt_new <= mux(ltc_1_adv, _ltc_1_cnt_new_16, cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur))
    ltc_1_cnt_nxt <= mux(wt_rd_latency_clr, lit(0, width: 11), mux(ltc_1_adv, _ltc_1_cnt_new_16, cat(lit(0, width: 1), lit(0, width: 1), ltc_1_cnt_cur)))
    outs_dp2reg_wt_rd_latency <= ltc_1_cnt_cur
    u_8atmm_fifo_pwrbus_ram_pd <= lit(0, width: 32)
    dma_rsp_fifo_data <= u_fifo_rd_data
    dma_rd_req_pd_31_0 <= dma_rd_req_addr[31..0]
    dma_rd_req_pd <= cat(dma_rd_req_size, dma_rd_req_pd_31_0)
    cdma2sc_wt_kernels <= cat(lit(0, width: 8), incr_wt_kernels_d3)
  end
end
