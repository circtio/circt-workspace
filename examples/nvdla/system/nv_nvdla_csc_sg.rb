# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csc/NV_NVDLA_CSC_sg.v:13 (fixed configuration)
class NvNvdlaCscSg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CSC_sg"
  end

  SG_STATE_IDLE = 0
  SG_STATE_PEND = 1
  SG_STATE_BUSY = 2
  SG_STATE_DONE = 3

  input :nvdla_core_clk
  input :nvdla_core_ng_clk
  input :nvdla_core_rstn
  input :accu2sc_credit_size, width: 3
  input :accu2sc_credit_vld
  input :cdma2sc_dat_entries, width: 15
  input :cdma2sc_dat_pending_ack
  input :cdma2sc_dat_slices, width: 14
  input :cdma2sc_dat_updt
  input :cdma2sc_wmb_entries, width: 9
  input :cdma2sc_wt_entries, width: 15
  input :cdma2sc_wt_kernels, width: 14
  input :cdma2sc_wt_pending_ack
  input :cdma2sc_wt_updt
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_atomics, width: 21
  input :reg2dp_batches, width: 5
  input :reg2dp_conv_mode
  input :reg2dp_data_bank, width: 5
  input :reg2dp_data_reuse
  input :reg2dp_datain_format
  input :reg2dp_datain_height_ext, width: 13
  input :reg2dp_dataout_height, width: 13
  input :reg2dp_dataout_width, width: 13
  input :reg2dp_op_en
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_rls_slices, width: 12
  input :reg2dp_skip_data_rls
  input :reg2dp_skip_weight_rls
  input :reg2dp_weight_bank, width: 5
  input :reg2dp_weight_channel_ext, width: 13
  input :reg2dp_weight_height_ext, width: 5
  input :reg2dp_weight_kernel, width: 13
  input :reg2dp_weight_reuse
  input :reg2dp_weight_width_ext, width: 5
  input :reg2dp_y_extension, width: 2
  output :dp2reg_done
  output :sc2cdma_dat_pending_req
  output :sc2cdma_wt_pending_req
  output :sc_state, width: 2
  output :sg2dl_pd, width: 31
  output :sg2dl_pvld
  output :sg2dl_reuse_rls
  output :sg2wl_pd, width: 18
  output :sg2wl_pvld
  output :sg2wl_reuse_rls

  wire :batch_delta, width: 7
  wire :channel_up_cnt, width: 14
  wire :credit_cnt, width: 9
  wire :credit_size, width: 3
  wire :credit_vld
  wire :cur_state, width: 2
  wire :dat_pending_ack
  wire :dat_pending_clr
  wire :dat_pending_req
  wire :dat_pkg_block_end
  wire :dat_pkg_channel_end
  wire :dat_pkg_channel_size, width: 7
  wire :dat_pkg_cur_sub_h, width: 3
  wire :dat_pkg_dat_release
  wire :dat_pkg_group_end
  wire :dat_pkg_h_offset, width: 5
  wire :dat_pkg_layer_end
  wire :dat_pkg_stripe_length, width: 7
  wire :dat_pkg_w_offset, width: 5
  wire :dat_pop_pd, width: 31
  wire :dat_stripe_length, width: 7
  wire :dat_stripe_size, width: 7
  wire :data_batch, width: 6
  wire :data_in_height, width: 14
  wire :data_out_atomic, width: 22
  wire :dataout_h_up_cnt, width: 13
  wire :dbg_pre_prec, width: 2
  wire :flush_cycles, width: 8
  wire :group_up_cnt, width: 10
  wire :is_img_d1
  wire :kernels_avl, width: 15
  wire :last_data_bank, width: 5
  wire :last_kernels, width: 14
  wire :last_mode, width: 3
  wire :last_skip_weight_rls
  wire :last_slices, width: 14
  wire :last_weight_bank, width: 5
  wire :layer_done
  wire :lower_limit, width: 7
  wire :nxt_state, width: 2
  wire :pkg_idx, width: 2
  wire :pkg_vld
  wire :pop_cnt, width: 6
  wire :required_kernels, width: 14
  wire :rls_slices, width: 14
  wire :sg_dn_cnt, width: 8
  wire :slice_left, width: 14
  wire :slices_avl, width: 14
  wire :stripe_up_cnt, width: 22
  wire :upper_limit, width: 7
  wire :weight_channel, width: 14
  wire :weight_groups, width: 10
  wire :weight_height_cmp, width: 5
  wire :weight_r_add, width: 3
  wire :weight_r_last, width: 3
  wire :weight_r_up_cnt, width: 5
  wire :weight_s_up_cnt, width: 5
  wire :weight_width_cmp, width: 5
  wire :wt_pending_ack
  wire :wt_pending_clr
  wire :wt_pending_req
  wire :wt_pkg_cur_sub_h, width: 3
  wire :wt_pkg_kernel_size, width: 7
  wire :wt_pkg_weight_size, width: 7
  wire :wt_pkg_wt_release
  wire :wt_pop_pd, width: 18
  wire :wt_pop_ready_d1
  wire :c_fetch_size, width: 8
  wire :cbuf_ready
  wire :channel_up_cnt_inc, width: 14
  wire :channel_up_cnt_w, width: 14
  wire :credit_cnt_add, width: 4
  wire :credit_cnt_dec, width: 9
  wire :credit_cnt_w, width: 9
  wire :credit_ready
  wire :credit_req_size, width: 9
  wire :cur_channel, width: 7
  wire :cur_kernel, width: 7
  wire :cur_mode, width: 3
  wire :cur_r, width: 3
  wire :cur_stripe, width: 7
  wire :cur_stripe_inc, width: 7
  wire :dat_bank_change
  wire :dat_cbuf_ready
  wire :dat_impact_cnt, width: 9
  wire :dat_max_cycles, width: 7
  wire :dat_pending_clr_w
  wire :dat_pending_req_w
  wire :dat_pkg_pd, width: 31
  wire :dat_pop_data, width: 33
  wire :dat_pop_idx, width: 2
  wire :dat_pop_ready
  wire :dat_pop_req
  wire :dat_push_data, width: 33
  wire :dat_push_empty
  wire :dat_push_ready
  wire :dat_push_req
  wire :dat_release
  wire :dat_reuse_release
  wire :dat_stripe_batch_size_w, width: 7
  wire :dat_stripe_img_length_w, width: 7
  wire :dat_stripe_img_size_w, width: 7
  wire :dat_stripe_length_w, width: 7
  wire :dat_stripe_size_w, width: 7
  wire :data_batch_w, width: 6
  wire :data_in_height_w, width: 14
  wire :data_out_atomic_w, width: 22
  wire :dataout_h_up_cnt_w, width: 13
  wire :dbg_cur_prec, width: 2
  wire :fifo_is_clear
  wire :fifo_push_ready
  wire :flush_cycles_w, width: 8
  wire :group_up_cnt_inc, width: 10
  wire :group_up_cnt_w, width: 10
  wire :is_conv
  wire :is_dc
  wire :is_done
  wire :is_idle
  wire :is_img
  wire :is_last_block
  wire :is_last_channel
  wire :is_last_do_h
  wire :is_last_group
  wire :is_last_r
  wire :is_last_s
  wire :is_last_stripe
  wire :is_mode_change
  wire :is_nxt_done
  wire :is_nxt_pending
  wire :is_pending
  wire :is_pixel
  wire :is_running
  wire :is_stripe_be_2x
  wire :is_stripe_le_1x
  wire :kernels_avl_add, width: 14
  wire :kernels_avl_sub, width: 14
  wire :kernels_avl_w, width: 15
  wire :layer_done_w
  wire :layer_st
  wire :lower_limit_w, width: 7
  wire :max_cycles, width: 6
  wire :mon_channel_up_cnt_inc
  wire :mon_credit_cnt_w
  wire :mon_cur_stripe_inc, width: 16
  wire :mon_dat_stripe_batch_size_w, width: 6
  wire :mon_dat_stripe_img_length_w
  wire :mon_dataout_h_up_cnt_w
  wire :mon_group_up_cnt_inc
  wire :mon_kernels_avl_w
  wire :mon_max_cycles, width: 2
  wire :mon_pkg_idx_w
  wire :mon_pop_cnt_dec
  wire :mon_required_kernels_inc
  wire :mon_rls_slices_w
  wire :mon_sg2wt_kernel_size_inc
  wire :mon_sg_dn_cnt_w
  wire :mon_slice_left_w, width: 2
  wire :mon_slices_avl_w, width: 2
  wire :mon_stripe_up_cnt_2x_inc
  wire :mon_stripe_up_cnt_1x_inc
  wire :mon_stripe_up_cnt_w
  wire :mon_weight_r_add_w, width: 3
  wire :mon_weight_s_up_cnt_inc
  wire :need_pending
  wire :op_channel_en
  wire :op_do_h_en
  wire :op_group_en
  wire :op_layer_en
  wire :op_r_en
  wire :op_s_en
  wire :op_stripe_en
  wire :pending_done
  wire :pkg_adv
  wire :pkg_block_end_w
  wire :pkg_channel_end_w
  wire :pkg_group_end_w
  wire :pkg_idx_w, width: 2
  wire :pkg_layer_end_w
  wire :pkg_vld_w
  wire :pkg_weight_size_w, width: 7
  wire :pop_cnt_dec, width: 6
  wire :pop_cnt_w, width: 6
  wire :required_kernels_inc, width: 14
  wire :required_kernels_w, width: 14
  wire :rls_slices_w, width: 14
  wire :sg2dat_block_end
  wire :sg2dat_channel_end
  wire :sg2dat_channel_size, width: 7
  wire :sg2dat_cur_sub_h, width: 2
  wire :sg2dat_dat_release
  wire :sg2dat_group_end
  wire :sg2dat_h_offset, width: 5
  wire :sg2dat_layer_end
  wire :sg2dat_stripe_length, width: 7
  wire :sg2dat_w_offset, width: 5
  wire :sg2wt_channel_end
  wire :sg2wt_cur_sub_h, width: 2
  wire :sg2wt_group_end
  wire :sg2wt_kernel_size, width: 6
  wire :sg2wt_kernel_size_inc, width: 6
  wire :sg2wt_weight_size, width: 7
  wire :sg2wt_wt_release
  wire :sg_dn_cnt_w, width: 8
  wire :slice_left_w, width: 14
  wire :slices_avl_add, width: 14
  wire :slices_avl_sub, width: 14
  wire :slices_avl_w, width: 14
  wire :stripe_length_w, width: 7
  wire :stripe_up_cnt_2x_inc, width: 22
  wire :stripe_up_cnt_1x_inc, width: 22
  wire :stripe_up_cnt_w, width: 22
  wire :upper_limit_w, width: 7
  wire :weight_channel_w, width: 14
  wire :weight_groups_w, width: 10
  wire :weight_height_cmp_w, width: 5
  wire :weight_r_add_w, width: 3
  wire :weight_r_last_w, width: 3
  wire :weight_r_up_cnt_inc, width: 6
  wire :weight_r_up_cnt_w, width: 5
  wire :weight_s_up_cnt_inc, width: 5
  wire :weight_s_up_cnt_w, width: 5
  wire :weight_width_cmp_w, width: 5
  wire :wt_bank_change
  wire :wt_cbuf_ready
  wire :wt_cycles, width: 6
  wire :wt_max_cycles, width: 6
  wire :wt_pending_clr_w
  wire :wt_pending_req_w
  wire :wt_pkg_channel_end
  wire :wt_pkg_group_end
  wire :wt_pkg_pd, width: 18
  wire :wt_pop_data, width: 20
  wire :wt_pop_idx, width: 2
  wire :wt_pop_ready
  wire :wt_pop_req
  wire :wt_push_data, width: 20
  wire :wt_push_empty
  wire :wt_push_ready
  wire :wt_push_req
  wire :wt_release
  wire :wt_reuse_release
  wire :u_dat_fifo_rd_data, width: 33
  wire :u_wt_fifo_rd_data, width: 20
  wire :dat_pkg_pd_25_24, width: 2
  wire :wt_pkg_pd_12_7, width: 6
  wire :wt_pkg_pd_14_13, width: 2

  instance :u_dat_fifo, NvNvdlaCscSgDatFifo
  port :nvdla_core_clk => [:u_dat_fifo, :clk]
  port :nvdla_core_rstn => [:u_dat_fifo, :reset_]
  port [:u_dat_fifo, :wr_ready] => :dat_push_ready
  port [:u_dat_fifo, :wr_empty] => :dat_push_empty
  port :dat_push_req => [:u_dat_fifo, :wr_req]
  port :dat_push_data => [:u_dat_fifo, :wr_data]
  port :dat_pop_ready => [:u_dat_fifo, :rd_ready]
  port [:u_dat_fifo, :rd_req] => :dat_pop_req
  port [:u_dat_fifo, :rd_data] => :u_dat_fifo_rd_data
  port :pwrbus_ram_pd => [:u_dat_fifo, :pwrbus_ram_pd]

  instance :u_wt_fifo, NvNvdlaCscSgWtFifo
  port :nvdla_core_clk => [:u_wt_fifo, :clk]
  port :nvdla_core_rstn => [:u_wt_fifo, :reset_]
  port [:u_wt_fifo, :wr_ready] => :wt_push_ready
  port [:u_wt_fifo, :wr_empty] => :wt_push_empty
  port :wt_push_req => [:u_wt_fifo, :wr_req]
  port :wt_push_data => [:u_wt_fifo, :wr_data]
  port :wt_pop_ready => [:u_wt_fifo, :rd_ready]
  port [:u_wt_fifo, :rd_req] => :wt_pop_req
  port [:u_wt_fifo, :rd_data] => :u_wt_fifo_rd_data
  port :pwrbus_ram_pd => [:u_wt_fifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_state: SG_STATE_IDLE } do
    cur_state <= nxt_state
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sg_dn_cnt: 0 } do
    sg_dn_cnt <= case_expr(is_nxt_done, {
      1 => sg_dn_cnt_w,
      0 => sg_dn_cnt
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pending_ack: 0 } do
    dat_pending_ack <= cdma2sc_dat_pending_ack
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_pending_ack: 0 } do
    wt_pending_ack <= cdma2sc_wt_pending_ack
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { flush_cycles: 0 } do
    flush_cycles <= case_expr(((dat_pop_req & dat_pop_ready) & sg2dat_layer_end), {
      1 => flush_cycles_w,
      0 => flush_cycles
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_done: 0 } do
    dp2reg_done <= (is_done & (sg_dn_cnt == lit(1, width: 8)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pending_req: 0 } do
    dat_pending_req <= dat_pending_req_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_pending_req: 0 } do
    wt_pending_req <= wt_pending_req_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pending_clr: 0 } do
    dat_pending_clr <= dat_pending_clr_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_pending_clr: 0 } do
    wt_pending_clr <= wt_pending_clr_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_data_bank: 31 } do
    last_data_bank <= case_expr(dp2reg_done, {
      1 => reg2dp_data_bank,
      0 => last_data_bank
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_weight_bank: 31 } do
    last_weight_bank <= case_expr(dp2reg_done, {
      1 => reg2dp_weight_bank,
      0 => last_weight_bank
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_slices: 0 } do
    last_slices <= case_expr(dp2reg_done, {
      1 => slice_left,
      0 => last_slices
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_kernels: 0 } do
    last_kernels <= case_expr(dp2reg_done, {
      1 => (reg2dp_weight_kernel.resize(14) + lit(1, width: 14)).resize(14),
      0 => last_kernels
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_skip_weight_rls: 0 } do
    last_skip_weight_rls <= case_expr(dp2reg_done, {
      1 => reg2dp_skip_weight_rls,
      0 => last_skip_weight_rls
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_mode: 0 } do
    last_mode <= case_expr(dp2reg_done, {
      1 => cur_mode,
      0 => last_mode
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_in_height: 0 } do
    data_in_height <= case_expr(layer_st, {
      1 => data_in_height_w,
      0 => data_in_height
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_out_atomic: 0 } do
    data_out_atomic <= case_expr(layer_st, {
      1 => data_out_atomic_w,
      0 => data_out_atomic
    }, default: lit(0, width: 22), width: 22)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_batch: 0 } do
    data_batch <= case_expr(layer_st, {
      1 => data_batch_w,
      0 => data_batch
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_width_cmp: 0 } do
    weight_width_cmp <= case_expr(layer_st, {
      1 => weight_width_cmp_w,
      0 => weight_width_cmp
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_height_cmp: 0 } do
    weight_height_cmp <= case_expr(layer_st, {
      1 => weight_height_cmp_w,
      0 => weight_height_cmp
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_channel: 0 } do
    weight_channel <= case_expr(layer_st, {
      1 => weight_channel_w,
      0 => weight_channel
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_groups: 0 } do
    weight_groups <= case_expr(layer_st, {
      1 => weight_groups_w,
      0 => weight_groups
    }, default: lit(0, width: 10), width: 10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_r_add: 1 } do
    weight_r_add <= case_expr(layer_st, {
      1 => weight_r_add_w,
      0 => weight_r_add
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_r_last: 1 } do
    weight_r_last <= case_expr(layer_st, {
      1 => weight_r_last_w,
      0 => weight_r_last
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rls_slices: 0 } do
    rls_slices <= case_expr(layer_st, {
      1 => rls_slices_w,
      0 => rls_slices
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slice_left: 0 } do
    slice_left <= case_expr(layer_st, {
      1 => slice_left_w,
      0 => slice_left
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_img_d1: 0 } do
    is_img_d1 <= case_expr(layer_st, {
      1 => is_img,
      0 => is_img_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lower_limit: 8 } do
    lower_limit <= case_expr(layer_st, {
      1 => lower_limit_w,
      0 => lower_limit
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { upper_limit: 16 } do
    upper_limit <= case_expr(layer_st, {
      1 => upper_limit_w,
      0 => upper_limit
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { layer_done: 0 } do
    layer_done <= case_expr((layer_st | op_layer_en), {
      1 => layer_done_w,
      0 => layer_done
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { group_up_cnt: 0 } do
    group_up_cnt <= case_expr((layer_st | op_group_en), {
      1 => group_up_cnt_w,
      0 => group_up_cnt
    }, default: lit(0, width: 10), width: 10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dataout_h_up_cnt: 0 } do
    dataout_h_up_cnt <= case_expr((layer_st | op_do_h_en), {
      1 => dataout_h_up_cnt_w,
      0 => dataout_h_up_cnt
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stripe_up_cnt: 0 } do
    stripe_up_cnt <= case_expr((layer_st | op_stripe_en), {
      1 => stripe_up_cnt_w,
      0 => stripe_up_cnt
    }, default: lit(0, width: 22), width: 22)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { channel_up_cnt: 0 } do
    channel_up_cnt <= case_expr((layer_st | op_channel_en), {
      1 => channel_up_cnt_w,
      0 => channel_up_cnt
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_s_up_cnt: 0 } do
    weight_s_up_cnt <= case_expr((layer_st | op_s_en), {
      1 => weight_s_up_cnt_w,
      0 => weight_s_up_cnt
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_r_up_cnt: 0 } do
    weight_r_up_cnt <= case_expr((layer_st | op_r_en), {
      1 => weight_r_up_cnt_w,
      0 => weight_r_up_cnt
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { required_kernels: 0 } do
    required_kernels <= case_expr((layer_st | op_group_en), {
      1 => required_kernels_w,
      0 => required_kernels
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pkg_vld: 0 } do
    pkg_vld <= pkg_vld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pkg_idx: 3 } do
    pkg_idx <= case_expr((layer_st | pkg_adv), {
      1 => pkg_idx_w,
      0 => pkg_idx
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pkg_w_offset: 0 } do
    dat_pkg_w_offset <= case_expr(pkg_adv, {
      1 => weight_s_up_cnt,
      0 => dat_pkg_w_offset
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pkg_h_offset: 0 } do
    dat_pkg_h_offset <= case_expr(pkg_adv, {
      1 => weight_r_up_cnt,
      0 => dat_pkg_h_offset
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pkg_channel_size: 0 } do
    dat_pkg_channel_size <= case_expr(pkg_adv, {
      1 => cur_channel,
      0 => dat_pkg_channel_size
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pkg_stripe_length: 0 } do
    dat_pkg_stripe_length <= case_expr(pkg_adv, {
      1 => stripe_length_w,
      0 => dat_pkg_stripe_length
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pkg_cur_sub_h: 0 } do
    dat_pkg_cur_sub_h <= case_expr(pkg_adv, {
      1 => cur_r,
      0 => dat_pkg_cur_sub_h
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pkg_block_end: 0 } do
    dat_pkg_block_end <= case_expr(pkg_adv, {
      1 => pkg_block_end_w,
      0 => dat_pkg_block_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pkg_channel_end: 0 } do
    dat_pkg_channel_end <= case_expr(pkg_adv, {
      1 => pkg_channel_end_w,
      0 => dat_pkg_channel_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pkg_group_end: 0 } do
    dat_pkg_group_end <= case_expr(pkg_adv, {
      1 => pkg_group_end_w,
      0 => dat_pkg_group_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pkg_layer_end: 0 } do
    dat_pkg_layer_end <= case_expr(pkg_adv, {
      1 => pkg_layer_end_w,
      0 => dat_pkg_layer_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_pkg_dat_release: 0 } do
    dat_pkg_dat_release <= case_expr(pkg_adv, {
      1 => ((~reg2dp_skip_data_rls) & pkg_layer_end_w),
      0 => dat_pkg_dat_release
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_pkg_kernel_size: 0 } do
    wt_pkg_kernel_size <= case_expr(pkg_adv, {
      1 => cur_kernel,
      0 => wt_pkg_kernel_size
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_pkg_weight_size: 0 } do
    wt_pkg_weight_size <= case_expr(pkg_adv, {
      1 => pkg_weight_size_w,
      0 => wt_pkg_weight_size
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_pkg_cur_sub_h: 0 } do
    wt_pkg_cur_sub_h <= case_expr(pkg_adv, {
      1 => cur_r,
      0 => wt_pkg_cur_sub_h
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_pkg_wt_release: 0 } do
    wt_pkg_wt_release <= case_expr(pkg_adv, {
      1 => ((~reg2dp_skip_weight_rls) & pkg_group_end_w),
      0 => wt_pkg_wt_release
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_pop_ready_d1: 0 } do
    wt_pop_ready_d1 <= wt_pop_ready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_stripe_size: 0 } do
    dat_stripe_size <= case_expr(wt_pop_ready_d1, {
      1 => dat_stripe_size_w,
      0 => dat_stripe_size
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_stripe_length: 0 } do
    dat_stripe_length <= case_expr(wt_pop_ready_d1, {
      1 => dat_stripe_length_w,
      0 => dat_stripe_length
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pop_cnt: 0 } do
    pop_cnt <= pop_cnt_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sg2dl_pvld: 0 } do
    sg2dl_pvld <= dat_pop_ready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sg2dl_pd: 0 } do
    sg2dl_pd <= case_expr(dat_pop_ready, {
      1 => dat_pop_pd,
      0 => sg2dl_pd
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sg2wl_pvld: 0 } do
    sg2wl_pvld <= wt_pop_ready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sg2wl_pd: 0 } do
    sg2wl_pd <= case_expr(wt_pop_ready, {
      1 => wt_pop_pd,
      0 => sg2wl_pd
    }, default: lit(0, width: 18), width: 18)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { credit_vld: 0 } do
    credit_vld <= accu2sc_credit_vld
  end

  sequential clock: :nvdla_core_ng_clk do
    credit_size <= case_expr(accu2sc_credit_vld, {
      1 => accu2sc_credit_size,
      0 => credit_size
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { credit_cnt: 16 } do
    credit_cnt <= case_expr((dat_pop_ready | credit_vld), {
      1 => credit_cnt_w,
      0 => credit_cnt
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slices_avl: 0 } do
    slices_avl <= case_expr((((dat_pending_req | dat_release) | dat_reuse_release) | cdma2sc_dat_updt), {
      1 => slices_avl_w,
      0 => slices_avl
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { kernels_avl: 0 } do
    kernels_avl <= case_expr((((wt_pending_req | wt_release) | wt_reuse_release) | cdma2sc_wt_updt), {
      1 => kernels_avl_w,
      0 => kernels_avl
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sg2dl_reuse_rls: 0 } do
    sg2dl_reuse_rls <= dat_reuse_release
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sg2wl_reuse_rls: 0 } do
    sg2wl_reuse_rls <= wt_reuse_release
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbg_pre_prec: 3 } do
    dbg_pre_prec <= reg2dp_proc_precision
  end

  behavior do
    _nxt_state_1 = mux((reg2dp_op_en & need_pending), lit(SG_STATE_PEND, width: 2), mux(reg2dp_op_en, lit(SG_STATE_BUSY, width: 2), cur_state))
    nxt_state <= case_expr(cur_state, {
      SG_STATE_IDLE => _nxt_state_1,
      SG_STATE_PEND => mux(pending_done, lit(SG_STATE_BUSY, width: 2), cur_state),
      SG_STATE_BUSY => mux(((layer_done & fifo_is_clear) & (~pkg_vld)), lit(SG_STATE_DONE, width: 2), cur_state),
      SG_STATE_DONE => mux(dp2reg_done, lit(SG_STATE_IDLE, width: 2), cur_state)
    }, default: cur_state, width: 2)
    fifo_is_clear <= ((((~dat_pop_req) & (~wt_pop_req)) & dat_push_empty) & wt_push_empty)
    dat_bank_change <= (last_data_bank != reg2dp_data_bank)
    wt_bank_change <= (last_weight_bank != reg2dp_weight_bank)
    need_pending <= (dat_bank_change | wt_bank_change)
    pending_done <= ((is_pending & (~(dat_pending_clr ^ dat_pending_req))) & (~(wt_pending_clr ^ wt_pending_req)))
    flush_cycles_w <= (dat_stripe_size.resize(8) + lit(48, width: 8)).resize(8)
    _sg_dn_cnt_w_2 = mux(((~is_done) & is_nxt_done), cat(lit(0, width: 1), flush_cycles), (sg_dn_cnt.resize(9) - lit(1, width: 9)))
    sg_dn_cnt_w <= _sg_dn_cnt_w_2[7..0]
    mon_sg_dn_cnt_w <= _sg_dn_cnt_w_2[8]
    layer_st <= (reg2dp_op_en & (cur_state == lit(SG_STATE_IDLE, width: 2)))
    is_idle <= (cur_state == lit(SG_STATE_IDLE, width: 2))
    is_pending <= (cur_state == lit(SG_STATE_PEND, width: 2))
    is_running <= (cur_state == lit(SG_STATE_BUSY, width: 2))
    is_done <= (cur_state == lit(SG_STATE_DONE, width: 2))
    is_nxt_done <= (nxt_state == lit(SG_STATE_DONE, width: 2))
    is_nxt_pending <= (nxt_state == lit(SG_STATE_PEND, width: 2))
    _sc_state_3 = mux(is_idle, lit(0, width: 32), mux(is_pending, lit(1, width: 32), mux(is_running, lit(2, width: 32), lit(3, width: 32))))
    sc_state <= _sc_state_3.resize(2)
    dat_pending_req_w <= mux((is_nxt_pending & dat_bank_change), lit(1, width: 1), mux((~is_nxt_pending), lit(0, width: 1), dat_pending_req))
    wt_pending_req_w <= mux(is_nxt_pending, lit(1, width: 1), mux((~is_nxt_pending), lit(0, width: 1), wt_pending_req))
    is_mode_change <= (last_mode != cur_mode)
    dat_pending_clr_w <= mux((is_pending & dat_pending_ack), lit(1, width: 1), mux((~is_nxt_pending), lit(0, width: 1), dat_pending_clr))
    wt_pending_clr_w <= mux((is_pending & wt_pending_ack), lit(1, width: 1), mux((~is_nxt_pending), lit(0, width: 1), wt_pending_clr))
    sc2cdma_dat_pending_req <= dat_pending_req
    sc2cdma_wt_pending_req <= wt_pending_req
    is_pixel <= (reg2dp_datain_format == lit(1, width: 1))
    is_conv <= (reg2dp_conv_mode == lit(0, width: 1))
    is_dc <= (is_conv & (~is_pixel))
    cur_mode <= cat(is_img, lit(0, width: 1), is_dc)
    data_out_atomic_w <= mux(is_img, (reg2dp_dataout_width.resize(22) + lit(1, width: 22)).resize(22), (reg2dp_atomics.resize(22) + lit(1, width: 22)).resize(22))
    weight_width_cmp_w <= mux(is_img, lit(0, width: 5), reg2dp_weight_width_ext)
    weight_height_cmp_w <= reg2dp_weight_height_ext
    is_img <= (is_conv & is_pixel)
    data_in_height_w <= (reg2dp_datain_height_ext.resize(14) + lit(1, width: 14)).resize(14)
    weight_channel_w <= (reg2dp_weight_channel_ext.resize(14) + lit(1, width: 14)).resize(14)
    weight_groups_w <= (reg2dp_weight_kernel[12..3] + lit(1, width: 10)).resize(10)
    mon_weight_r_add_w <= (lit(9, width: 6) << reg2dp_y_extension)[2..0]
    weight_r_add_w <= (lit(9, width: 6) << reg2dp_y_extension)[5..3]
    _weight_r_last_w_4 = mux(weight_r_add_w[1], cat(lit(0, width: 1), reg2dp_weight_height_ext[0]).resize(3), reg2dp_weight_height_ext[1..0].resize(3))
    weight_r_last_w <= mux(weight_r_add_w[0], lit(0, width: 3), _weight_r_last_w_4)
    rls_slices_w <= (reg2dp_rls_slices.resize(15) + lit(1, width: 15)).resize(15)[13..0]
    mon_rls_slices_w <= (reg2dp_rls_slices.resize(15) + lit(1, width: 15)).resize(15)[14]
    _slice_left_w_5 = mux(reg2dp_skip_data_rls, (reg2dp_datain_height_ext.resize(16) + lit(1, width: 16)).resize(16), (reg2dp_datain_height_ext.resize(16) - reg2dp_rls_slices.resize(16)))
    slice_left_w <= _slice_left_w_5[13..0]
    mon_slice_left_w <= _slice_left_w_5[15..14]
    lower_limit_w <= mux(is_img, lit(16, width: 7), lit(8, width: 7))
    upper_limit_w <= lit(16, width: 7)
    c_fetch_size <= lit(8, width: 8)
    data_batch_w <= lit(0, width: 6)
    layer_done_w <= mux(layer_st, lit(0, width: 1), mux(is_last_group, lit(1, width: 1), layer_done))
    group_up_cnt_inc <= (group_up_cnt.resize(11) + lit(1, width: 11)).resize(11)[9..0]
    mon_group_up_cnt_inc <= (group_up_cnt.resize(11) + lit(1, width: 11)).resize(11)[10]
    is_last_group <= (group_up_cnt_inc == weight_groups)
    group_up_cnt_w <= mux(layer_st, lit(0, width: 10), group_up_cnt_inc)
    cur_kernel <= mux((~is_last_group), lit(8, width: 7), (reg2dp_weight_kernel[2..0].resize(7) + lit(1, width: 7)).resize(7))
    is_last_do_h <= ((~is_img_d1) | (dataout_h_up_cnt == reg2dp_dataout_height))
    _dataout_h_up_cnt_w_6 = mux(is_last_do_h, lit(0, width: 14), (dataout_h_up_cnt.resize(14) + lit(1, width: 14)).resize(14))
    dataout_h_up_cnt_w <= mux(layer_st, lit(0, width: 14), _dataout_h_up_cnt_w_6)[12..0]
    mon_dataout_h_up_cnt_w <= mux(layer_st, lit(0, width: 14), _dataout_h_up_cnt_w_6)[13]
    stripe_up_cnt_2x_inc <= (stripe_up_cnt.resize(23) + cat(upper_limit, lit(0, width: 1)).resize(23)).resize(23)[21..0]
    mon_stripe_up_cnt_2x_inc <= (stripe_up_cnt.resize(23) + cat(upper_limit, lit(0, width: 1)).resize(23)).resize(23)[22]
    stripe_up_cnt_1x_inc <= (stripe_up_cnt.resize(23) + upper_limit.resize(23)).resize(23)[21..0]
    mon_stripe_up_cnt_1x_inc <= (stripe_up_cnt.resize(23) + upper_limit.resize(23)).resize(23)[22]
    is_stripe_be_2x <= stripe_up_cnt_2x_inc.ule(data_out_atomic)
    is_stripe_le_1x <= stripe_up_cnt_1x_inc.uge(data_out_atomic)
    is_last_stripe <= is_stripe_le_1x
    _stripe_up_cnt_w_7 = mux(is_stripe_be_2x, (stripe_up_cnt.resize(23) + upper_limit.resize(23)).resize(23), (stripe_up_cnt.resize(23) + lower_limit.resize(23)).resize(23))
    stripe_up_cnt_w <= mux(layer_st, lit(0, width: 23), mux(is_last_stripe, lit(0, width: 23), _stripe_up_cnt_w_7))[21..0]
    mon_stripe_up_cnt_w <= mux(layer_st, lit(0, width: 23), mux(is_last_stripe, lit(0, width: 23), _stripe_up_cnt_w_7))[22]
    cur_stripe_inc <= (data_out_atomic.resize(23) - stripe_up_cnt.resize(23))[6..0]
    mon_cur_stripe_inc <= (data_out_atomic.resize(23) - stripe_up_cnt.resize(23))[22..7]
    cur_stripe <= mux(is_stripe_be_2x, upper_limit, mux(is_stripe_le_1x, cur_stripe_inc, lower_limit))
    channel_up_cnt_inc <= (channel_up_cnt.resize(15) + c_fetch_size[6..0].resize(15)).resize(15)[13..0]
    mon_channel_up_cnt_inc <= (channel_up_cnt.resize(15) + c_fetch_size[6..0].resize(15)).resize(15)[14]
    is_last_channel <= channel_up_cnt_inc.uge(weight_channel)
    channel_up_cnt_w <= mux(layer_st, lit(0, width: 14), mux(is_last_channel, lit(0, width: 14), channel_up_cnt_inc))
    cur_channel <= mux((~is_last_channel), c_fetch_size[6..0], (reg2dp_weight_channel_ext[2..0].resize(7) + lit(1, width: 7)).resize(7))
    weight_s_up_cnt_inc <= (weight_s_up_cnt.resize(6) + lit(1, width: 6)).resize(6)[4..0]
    mon_weight_s_up_cnt_inc <= (weight_s_up_cnt.resize(6) + lit(1, width: 6)).resize(6)[5]
    weight_r_up_cnt_inc <= (weight_r_up_cnt.resize(6) + weight_r_add.resize(6)).resize(6)
    is_last_s <= (weight_s_up_cnt == weight_width_cmp)
    is_last_r <= (weight_r_up_cnt_inc > cat(lit(0, width: 1), weight_height_cmp))
    _cur_r_8 = mux(weight_r_add[2], lit(3, width: 3), mux(weight_r_add[1], lit(1, width: 3), lit(0, width: 3)))
    cur_r <= mux(is_last_r, weight_r_last, _cur_r_8)
    is_last_block <= (is_last_s & is_last_r)
    weight_s_up_cnt_w <= mux(layer_st, lit(0, width: 5), mux(is_last_s, lit(0, width: 5), weight_s_up_cnt_inc))
    weight_r_up_cnt_w <= mux(layer_st, lit(0, width: 5), mux(is_last_r, lit(0, width: 5), weight_r_up_cnt_inc[4..0]))
    dat_cbuf_ready <= slices_avl.uge(data_in_height)
    required_kernels_inc <= (required_kernels.resize(15) + cur_kernel.resize(15)).resize(15)[13..0]
    mon_required_kernels_inc <= (required_kernels.resize(15) + cur_kernel.resize(15)).resize(15)[14]
    required_kernels_w <= mux(((layer_st | is_last_group) | (~reg2dp_skip_weight_rls)), lit(0, width: 14), required_kernels_inc)
    wt_cbuf_ready <= cat(lit(0, width: 1), required_kernels_inc).ule(kernels_avl)
    fifo_push_ready <= (dat_push_ready & wt_push_ready)
    cbuf_ready <= (dat_cbuf_ready & wt_cbuf_ready)
    pkg_adv <= (((is_running & cbuf_ready) & (~layer_done)) & ((~pkg_vld) | fifo_push_ready))
    op_s_en <= pkg_adv
    op_r_en <= (pkg_adv & is_last_s)
    op_channel_en <= (pkg_adv & is_last_block)
    op_stripe_en <= ((pkg_adv & is_last_block) & is_last_channel)
    op_do_h_en <= ((((is_img_d1 & pkg_adv) & is_last_block) & is_last_channel) & is_last_stripe)
    op_group_en <= ((((pkg_adv & is_last_block) & is_last_channel) & is_last_stripe) & is_last_do_h)
    op_layer_en <= (((((pkg_adv & is_last_block) & is_last_channel) & is_last_stripe) & is_last_do_h) & is_last_group)
    _pkg_vld_w_9 = mux((cbuf_ready & (~layer_done)), lit(1, width: 1), mux(fifo_push_ready, lit(0, width: 1), pkg_vld))
    pkg_vld_w <= mux((~is_running), lit(0, width: 1), _pkg_vld_w_9)
    pkg_idx_w <= mux(layer_st, lit(3, width: 3), (pkg_idx.resize(3) + lit(1, width: 3)).resize(3))[1..0]
    mon_pkg_idx_w <= mux(layer_st, lit(3, width: 3), (pkg_idx.resize(3) + lit(1, width: 3)).resize(3))[2]
    pkg_weight_size_w <= cur_channel
    stripe_length_w <= cur_stripe
    pkg_block_end_w <= is_last_block
    pkg_channel_end_w <= (is_last_block & is_last_channel)
    pkg_group_end_w <= (((is_last_block & is_last_channel) & is_last_stripe) & is_last_do_h)
    pkg_layer_end_w <= ((((is_last_block & is_last_channel) & is_last_stripe) & is_last_do_h) & is_last_group)
    dat_push_data <= cat(pkg_idx, dat_pkg_pd)
    wt_pkg_channel_end <= dat_pkg_channel_end
    wt_pkg_group_end <= dat_pkg_group_end
    wt_push_data <= cat(pkg_idx, wt_pkg_pd)
    dat_push_req <= (pkg_vld & wt_push_ready)
    wt_push_req <= (pkg_vld & dat_push_ready)
    dat_pop_pd <= dat_pop_data[30..0]
    dat_pop_idx <= dat_pop_data[32..31]
    wt_pop_pd <= wt_pop_data[17..0]
    wt_pop_idx <= wt_pop_data[19..18]
    sg2dat_w_offset <= dat_pop_pd[4..0]
    sg2dat_h_offset <= dat_pop_pd[9..5]
    sg2dat_channel_size <= dat_pop_pd[16..10]
    sg2dat_stripe_length <= dat_pop_pd[23..17]
    sg2dat_cur_sub_h <= dat_pop_pd[25..24]
    sg2dat_block_end <= dat_pop_pd[26]
    sg2dat_channel_end <= dat_pop_pd[27]
    sg2dat_group_end <= dat_pop_pd[28]
    sg2dat_layer_end <= dat_pop_pd[29]
    sg2dat_dat_release <= dat_pop_pd[30]
    sg2wt_weight_size <= wt_pop_pd[6..0]
    sg2wt_kernel_size <= wt_pop_pd[12..7]
    sg2wt_cur_sub_h <= wt_pop_pd[14..13]
    sg2wt_channel_end <= wt_pop_pd[15]
    sg2wt_group_end <= wt_pop_pd[16]
    sg2wt_wt_release <= wt_pop_pd[17]
    sg2wt_kernel_size_inc <= (sg2wt_kernel_size.resize(7) + lit(1, width: 7)).resize(7)[5..0]
    mon_sg2wt_kernel_size_inc <= (sg2wt_kernel_size.resize(7) + lit(1, width: 7)).resize(7)[6]
    dat_stripe_batch_size_w <= sg2dat_stripe_length
    dat_stripe_img_size_w <= sg2dat_stripe_length
    dat_stripe_size_w <= mux(is_img_d1, dat_stripe_img_size_w, dat_stripe_batch_size_w)
    _dat_stripe_img_length_w_10 = case_expr(reg2dp_y_extension, {
      2 => ((sg2dat_stripe_length.resize(8) + lit(3, width: 8)).resize(8) & lit(252, width: 8)),
      1 => ((sg2dat_stripe_length.resize(8) + lit(1, width: 8)).resize(8) & lit(254, width: 8))
    }, default: cat(lit(0, width: 1), sg2dat_stripe_length), width: 8)
    dat_stripe_img_length_w <= mux((~is_img_d1), lit(0, width: 8), _dat_stripe_img_length_w_10)[6..0]
    mon_dat_stripe_img_length_w <= mux((~is_img_d1), lit(0, width: 8), _dat_stripe_img_length_w_10)[7]
    dat_stripe_length_w <= mux(is_img_d1, dat_stripe_img_length_w, dat_stripe_batch_size_w)
    dat_max_cycles <= mux((~dat_pop_ready), lit(0, width: 7), mux((dat_stripe_length < lit(8, width: 7)), lit(8, width: 7), dat_stripe_length))
    wt_cycles <= sg2wt_kernel_size
    _wt_max_cycles_11 = mux((wt_cycles.ule(lit(1, width: 6)) & pop_cnt.ule(lit(1, width: 6))), lit(2, width: 6), mux((wt_cycles > pop_cnt), wt_cycles, pop_cnt))
    wt_max_cycles <= mux((~wt_pop_ready), lit(0, width: 6), _wt_max_cycles_11)
    _max_cycles_12 = mux(dat_max_cycles.uge(cat(lit(0, width: 1), wt_max_cycles)), (dat_max_cycles.resize(8) - lit(1, width: 8)), (cat(lit(0, width: 1), wt_max_cycles).resize(8) - lit(1, width: 8)))
    max_cycles <= _max_cycles_12[5..0]
    mon_max_cycles <= _max_cycles_12[7..6]
    pop_cnt_dec <= (pop_cnt.resize(7) - lit(1, width: 7))[5..0]
    mon_pop_cnt_dec <= (pop_cnt.resize(7) - lit(1, width: 7))[6]
    pop_cnt_w <= mux((dat_pop_ready | wt_pop_ready), max_cycles, mux((pop_cnt == lit(0, width: 6)), lit(0, width: 6), pop_cnt_dec))
    wt_pop_ready <= (wt_pop_req & (((pop_cnt == lit(0, width: 6)) & credit_ready) | (dat_pop_idx == wt_pop_idx)))
    dat_pop_ready <= (((dat_pop_req & (pop_cnt == lit(0, width: 6))) & credit_ready) & ((dat_pop_idx != wt_pop_idx) | (~wt_pop_req)))
    dat_impact_cnt <= cat(lit(0, width: 2), dat_stripe_size)
    credit_req_size <= dat_impact_cnt
    credit_cnt_add <= mux(credit_vld, credit_size.resize(4), lit(0, width: 4))
    credit_cnt_dec <= mux((dat_pop_ready & sg2dat_channel_end), dat_impact_cnt, lit(0, width: 9))
    credit_cnt_w <= ((credit_cnt.resize(10) + credit_cnt_add.resize(10)).resize(10) - credit_cnt_dec.resize(10))[8..0]
    mon_credit_cnt_w <= ((credit_cnt.resize(10) + credit_cnt_add.resize(10)).resize(10) - credit_cnt_dec.resize(10))[9]
    credit_ready <= ((~sg2dat_channel_end) | credit_cnt.uge(credit_req_size))
    dat_release <= ((pkg_adv & pkg_layer_end_w) & (~reg2dp_skip_data_rls))
    dat_reuse_release <= (((is_idle & reg2dp_op_en) & ((~reg2dp_data_reuse) | is_mode_change)) & reduce_or(last_slices))
    slices_avl_add <= mux(cdma2sc_dat_updt, cdma2sc_dat_slices, lit(0, width: 14))
    slices_avl_sub <= mux(dat_release, rls_slices, mux(dat_reuse_release, last_slices, lit(0, width: 14)))
    _slices_avl_w_13 = mux(dat_pending_req, lit(0, width: 16), ((slices_avl.resize(16) + slices_avl_add.resize(16)).resize(16) - slices_avl_sub.resize(16)))
    slices_avl_w <= _slices_avl_w_13[13..0]
    mon_slices_avl_w <= _slices_avl_w_13[15..14]
    wt_release <= ((pkg_adv & (~reg2dp_skip_weight_rls)) & pkg_group_end_w)
    wt_reuse_release <= (((is_idle & reg2dp_op_en) & (~reg2dp_weight_reuse)) & last_skip_weight_rls)
    kernels_avl_add <= mux(cdma2sc_wt_updt, cdma2sc_wt_kernels, lit(0, width: 14))
    kernels_avl_sub <= mux(wt_release, cat(lit(0, width: 1).replicate(7), cur_kernel), mux(wt_reuse_release, last_kernels, lit(0, width: 14)))
    _kernels_avl_w_14 = mux(wt_pending_req, lit(0, width: 16), ((kernels_avl.resize(16) + kernels_avl_add.resize(16)).resize(16) - kernels_avl_sub.resize(16)))
    kernels_avl_w <= _kernels_avl_w_14[14..0]
    mon_kernels_avl_w <= _kernels_avl_w_14[15]
    dbg_cur_prec <= reg2dp_proc_precision
    dat_pop_data <= u_dat_fifo_rd_data
    wt_pop_data <= u_wt_fifo_rd_data
    dat_pkg_pd_25_24 <= dat_pkg_cur_sub_h[1..0]
    dat_pkg_pd <= cat(
      dat_pkg_dat_release, dat_pkg_layer_end, dat_pkg_group_end, dat_pkg_channel_end,
      dat_pkg_block_end, dat_pkg_pd_25_24, dat_pkg_stripe_length, dat_pkg_channel_size,
      dat_pkg_h_offset, dat_pkg_w_offset
    )
    wt_pkg_pd_12_7 <= wt_pkg_kernel_size[5..0]
    wt_pkg_pd_14_13 <= wt_pkg_cur_sub_h[1..0]
    wt_pkg_pd <= cat(
      wt_pkg_wt_release, wt_pkg_group_end, wt_pkg_channel_end, wt_pkg_pd_14_13, wt_pkg_pd_12_7,
      wt_pkg_weight_size
    )
  end
end
