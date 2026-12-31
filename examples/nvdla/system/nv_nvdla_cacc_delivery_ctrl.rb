# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cacc/NV_NVDLA_CACC_delivery_ctrl.v:2 (fixed configuration)
class NvNvdlaCaccDeliveryCtrl < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CACC_delivery_ctrl"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cacc2sdp_ready
  input :cacc2sdp_valid
  input :dbuf_rd_ready
  input :dlv_data, width: 256
  input :dlv_mask
  input :dlv_pd, width: 2
  input :dlv_valid
  input :reg2dp_batches, width: 5
  input :reg2dp_conv_mode
  input :reg2dp_dataout_addr, width: 29
  input :reg2dp_dataout_channel, width: 13
  input :reg2dp_dataout_height, width: 13
  input :reg2dp_dataout_width, width: 13
  input :reg2dp_line_packed
  input :reg2dp_line_stride, width: 24
  input :reg2dp_op_en
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_surf_packed
  input :reg2dp_surf_stride, width: 24
  input :wait_for_op_en
  output :dbuf_rd_addr, width: 4
  output :dbuf_rd_en
  output :dbuf_rd_layer_end
  output :dbuf_wr_addr, width: 4
  output :dbuf_wr_data, width: 256
  output :dbuf_wr_en
  output :dp2reg_done

  wire :dlv_stripe_end
  wire :dlv_layer_end
  wire :cur_channel_w, width: 7
  wire :cur_op_en
  wire :cur_conv_mode
  wire :cur_proc_precision, width: 2
  wire :cur_width, width: 13
  wire :cur_height, width: 13
  wire :cur_channel, width: 7
  wire :cur_dataout_addr, width: 29
  wire :cur_batches, width: 5
  wire :cur_line_stride, width: 24
  wire :cur_surf_stride, width: 24
  wire :cur_line_packed
  wire :cur_surf_packed
  wire :is_int8_w
  wire :is_int8
  wire :is_winograd
  wire :dbuf_wr_en_w
  wire :dbuf_wr_data_w, width: 256
  wire :dbuf_wr_addr_pre, width: 4
  wire :dbuf_wr_addr_w, width: 4
  wire :mon_dbuf_wr_addr_w
  wire :dlv_push_valid
  wire :dlv_push_size
  wire :dlv_push_valid_d0
  wire :dlv_push_size_d0
  wire :dlv_push_valid_d1
  wire :dlv_push_size_d1
  wire :dlv_data_add_valid
  wire :dlv_data_add_size
  wire :dlv_pop
  wire :dlv_data_avl_w, width: 16
  wire :mon_dlv_data_avl_w
  wire :dlv_data_avl, width: 16
  wire :dlv_data_avl_add
  wire :dlv_data_avl_sub
  wire :dlv_data_sub_valid
  wire :dbuf_rd_addr_cnt, width: 4
  wire :dbuf_rd_addr_cnt_inc, width: 4
  wire :mon_dbuf_rd_addr_cnt_inc
  wire :dbuf_empty
  wire :dp2reg_done_w
  wire :dlv_end_tag0_addr, width: 4
  wire :dlv_end_tag1_addr, width: 4
  wire :dlv_end_tag0_vld
  wire :dlv_end_tag1_vld
  wire :dlv_end_set
  wire :dlv_end_addr_w, width: 4
  wire :dlv_end_clr
  wire :dlv_end_tag0_vld_w
  wire :dlv_end_tag1_vld_w
  wire :dlv_end_tag0_en
  wire :dlv_end_tag1_en
  wire :dlv_end_tag0_addr_w, width: 4
  wire :dlv_end_tag1_addr_w, width: 4

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_op_en: 0 } do
    cur_op_en <= case_expr(wait_for_op_en, {
      1 => reg2dp_op_en,
      0 => cur_op_en
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_conv_mode: 0 } do
    cur_conv_mode <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => reg2dp_conv_mode,
      0 => cur_conv_mode
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_proc_precision: 0 } do
    cur_proc_precision <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => reg2dp_proc_precision,
      0 => cur_proc_precision
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_width: 0 } do
    cur_width <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => reg2dp_dataout_width,
      0 => cur_width
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_height: 0 } do
    cur_height <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => reg2dp_dataout_height,
      0 => cur_height
    }, default: lit(0, width: 13), width: 13)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_channel: 0 } do
    cur_channel <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => cur_channel_w,
      0 => cur_channel
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_dataout_addr: 0 } do
    cur_dataout_addr <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => reg2dp_dataout_addr,
      0 => cur_dataout_addr
    }, default: lit(0, width: 29), width: 29)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_batches: 0 } do
    cur_batches <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => reg2dp_batches,
      0 => cur_batches
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_line_stride: 0 } do
    cur_line_stride <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => reg2dp_line_stride,
      0 => cur_line_stride
    }, default: lit(0, width: 24), width: 24)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_surf_stride: 0 } do
    cur_surf_stride <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => reg2dp_surf_stride,
      0 => cur_surf_stride
    }, default: lit(0, width: 24), width: 24)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_line_packed: 0 } do
    cur_line_packed <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => reg2dp_line_packed,
      0 => cur_line_packed
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_surf_packed: 0 } do
    cur_surf_packed <= case_expr((wait_for_op_en & reg2dp_op_en), {
      1 => reg2dp_surf_packed,
      0 => cur_surf_packed
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbuf_wr_addr_pre: 0 } do
    dbuf_wr_addr_pre <= case_expr(dlv_valid, {
      1 => dbuf_wr_addr_w,
      0 => dbuf_wr_addr_pre
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbuf_wr_addr: 0 } do
    dbuf_wr_addr <= case_expr(dlv_valid, {
      1 => dbuf_wr_addr_pre,
      0 => dbuf_wr_addr
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbuf_wr_en: 0 } do
    dbuf_wr_en <= dbuf_wr_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbuf_wr_data: 0 } do
    dbuf_wr_data <= case_expr(dbuf_wr_en_w, {
      1 => dbuf_wr_data_w,
      0 => dbuf_wr_data
    }, default: lit(0, width: 256), width: 256)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_push_valid_d1: 0 } do
    dlv_push_valid_d1 <= dlv_push_valid_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_push_size_d1: 0 } do
    dlv_push_size_d1 <= case_expr(dlv_push_valid_d0, {
      1 => dlv_push_size_d0,
      0 => dlv_push_size_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_data_avl: 0 } do
    dlv_data_avl <= case_expr((dlv_data_add_valid | dlv_data_sub_valid), {
      1 => dlv_data_avl_w,
      0 => dlv_data_avl
    }, default: lit(0, width: 16), width: 16)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dbuf_rd_addr_cnt: 0 } do
    dbuf_rd_addr_cnt <= case_expr(dlv_pop, {
      1 => dbuf_rd_addr_cnt_inc,
      0 => dbuf_rd_addr_cnt
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_done: 0 } do
    dp2reg_done <= dp2reg_done_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_end_tag0_vld: 0 } do
    dlv_end_tag0_vld <= dlv_end_tag0_vld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_end_tag1_vld: 0 } do
    dlv_end_tag1_vld <= dlv_end_tag1_vld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_end_tag0_addr: 0 } do
    dlv_end_tag0_addr <= case_expr(dlv_end_tag0_en, {
      1 => dlv_end_tag0_addr_w,
      0 => dlv_end_tag0_addr
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dlv_end_tag1_addr: 0 } do
    dlv_end_tag1_addr <= case_expr(dlv_end_tag1_en, {
      1 => dlv_end_tag1_addr_w,
      0 => dlv_end_tag1_addr
    }, default: lit(0, width: 4), width: 4)
  end

  behavior do
    dlv_stripe_end <= dlv_pd[0]
    dlv_layer_end <= dlv_pd[1]
    cur_channel_w <= reg2dp_dataout_channel[11..5]
    is_int8_w <= (reg2dp_proc_precision == lit(0, width: 2))
    is_int8 <= (cur_proc_precision == lit(0, width: 2))
    is_winograd <= lit(0, width: 1)
    dbuf_wr_en_w <= dlv_valid
    dbuf_wr_data_w <= dlv_data
    dbuf_wr_addr_w <= (dbuf_wr_addr_pre.resize(5) + lit(1, width: 5)).resize(5)[3..0]
    mon_dbuf_wr_addr_w <= (dbuf_wr_addr_pre.resize(5) + lit(1, width: 5)).resize(5)[4]
    dlv_push_valid <= dlv_valid
    dlv_push_size <= lit(1, width: 1)
    dlv_push_valid_d0 <= dlv_push_valid
    dlv_push_size_d0 <= dlv_push_size
    dlv_data_add_valid <= dlv_push_valid_d1
    dlv_data_add_size <= dlv_push_size_d1
    dlv_data_avl_add <= mux(dlv_data_add_valid, dlv_data_add_size, lit(0, width: 1))
    dlv_data_avl_sub <= dlv_pop
    dlv_data_sub_valid <= dlv_pop
    _dlv_data_avl_w_1 = ((dlv_data_avl.resize(17) + dlv_data_avl_add.resize(17)).resize(17) - dlv_data_avl_sub.resize(17))
    dlv_data_avl_w <= _dlv_data_avl_w_1[15..0]
    mon_dlv_data_avl_w <= _dlv_data_avl_w_1[16]
    dlv_pop <= (dbuf_rd_en & dbuf_rd_ready)
    dbuf_rd_addr_cnt_inc <= (dbuf_rd_addr_cnt.resize(5) + lit(1, width: 5)).resize(5)[3..0]
    mon_dbuf_rd_addr_cnt_inc <= (dbuf_rd_addr_cnt.resize(5) + lit(1, width: 5)).resize(5)[4]
    dbuf_empty <= (~reduce_or(dlv_data_avl))
    dbuf_rd_en <= (~dbuf_empty)
    dbuf_rd_addr <= dbuf_rd_addr_cnt
    dp2reg_done_w <= ((dlv_valid & dlv_stripe_end) & dlv_layer_end)
    dlv_end_set <= ((dlv_valid & dlv_stripe_end) & dlv_layer_end)
    dlv_end_addr_w <= dbuf_wr_addr_pre
    dlv_end_clr <= ((dlv_pop & (dbuf_rd_addr == dlv_end_tag0_addr)) & dlv_end_tag0_vld)
    dlv_end_tag0_vld_w <= mux((dlv_end_tag1_vld | dlv_end_set), lit(1, width: 1), mux(dlv_end_clr, lit(0, width: 1), dlv_end_tag0_vld))
    dlv_end_tag1_vld_w <= mux((dlv_end_tag0_vld & dlv_end_set), lit(1, width: 1), mux(dlv_end_clr, lit(0, width: 1), dlv_end_tag1_vld))
    dlv_end_tag0_en <= (((dlv_end_set & (~dlv_end_tag0_vld)) | (dlv_end_set & dlv_end_clr)) | (dlv_end_clr & dlv_end_tag1_vld))
    dlv_end_tag1_en <= ((dlv_end_set & dlv_end_tag0_vld) & (~dlv_end_clr))
    dlv_end_tag0_addr_w <= mux(dlv_end_tag1_vld, dlv_end_tag1_addr, dlv_end_addr_w)
    dlv_end_tag1_addr_w <= dlv_end_addr_w
    dbuf_rd_layer_end <= dlv_end_clr
  end
end
