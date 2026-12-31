# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_IMG_ctrl.v:2 (fixed configuration)
class NvNvdlaCdmaImgCtrl < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_IMG_ctrl"
  end

  IMG_STATE_IDLE = 0
  IMG_STATE_PEND = 1
  IMG_STATE_DONE = 3
  IMG_STATE_BUSY = 2

  input :nvdla_core_clk
  input :nvdla_core_ng_clk
  input :nvdla_core_rstn
  input :pack_is_done
  input :reg2dp_conv_mode
  input :reg2dp_data_bank, width: 5
  input :reg2dp_data_reuse
  input :reg2dp_datain_format
  input :reg2dp_datain_width, width: 13
  input :reg2dp_in_precision, width: 2
  input :reg2dp_op_en
  input :reg2dp_pad_left, width: 5
  input :reg2dp_pad_right, width: 6
  input :reg2dp_pixel_format, width: 6
  input :reg2dp_pixel_mapping
  input :reg2dp_pixel_sign_override
  input :reg2dp_pixel_x_offset, width: 5
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_skip_data_rls
  input :sc2cdma_dat_pending_req
  input :sg_is_done
  input :status2dma_fsm_switch
  output :img2status_state, width: 2
  output :is_running
  output :layer_st
  output :pixel_bank, width: 6
  output :pixel_data_expand
  output :pixel_data_shrink
  output :pixel_early_end
  output :pixel_order, width: 11
  output :pixel_packed_10b
  output :pixel_planar
  output :pixel_planar0_bundle_limit, width: 4
  output :pixel_planar0_bundle_limit_1st, width: 4
  output :pixel_planar0_byte_sft, width: 3
  output :pixel_planar0_lp_burst, width: 4
  output :pixel_planar0_lp_vld
  output :pixel_planar0_rp_burst, width: 4
  output :pixel_planar0_rp_vld
  output :pixel_planar0_sft, width: 3
  output :pixel_planar0_width_burst, width: 14
  output :pixel_planar1_bundle_limit, width: 5
  output :pixel_planar1_bundle_limit_1st, width: 5
  output :pixel_planar1_byte_sft, width: 3
  output :pixel_planar1_lp_burst, width: 3
  output :pixel_planar1_lp_vld
  output :pixel_planar1_rp_burst, width: 3
  output :pixel_planar1_rp_vld
  output :pixel_planar1_sft, width: 3
  output :pixel_planar1_width_burst, width: 14
  output :pixel_precision, width: 2
  output :pixel_uint
  output :slcg_img_gate_dc
  output :slcg_img_gate_wg

  wire :cur_state, width: 2
  wire :delay_cnt, width: 5
  wire :is_running_d1
  wire :last_data_bank, width: 5
  wire :last_img
  wire :last_skip_data_rls
  wire :nxt_state, width: 2
  wire :pending_req
  wire :pending_req_d1
  wire :pixel_order_nxt, width: 11
  wire :pixel_packed_10b_nxt
  wire :pixel_planar0_mask_nxt, width: 5
  wire :pixel_planar0_sft_nxt, width: 3
  wire :pixel_planar1_mask_nxt, width: 5
  wire :pixel_planar1_sft_nxt, width: 3
  wire :pixel_planar_nxt
  wire :pixel_precision_nxt, width: 2
  wire :slcg_img_gate_d1, width: 2
  wire :slcg_img_gate_d2, width: 2
  wire :slcg_img_gate_d3, width: 2
  wire :byte_per_pixel, width: 3
  wire :delay_cnt_end, width: 5
  wire :delay_cnt_w, width: 5
  wire :img2status_state_w, width: 2
  wire :img_done
  wire :img_en
  wire :img_end
  wire :is_dc
  wire :is_done
  wire :is_first_running
  wire :is_idle
  wire :is_input_int8
  wire :is_int8
  wire :is_pending
  wire :is_pixel
  wire :mode_match
  wire :mon_delay_cnt_w
  wire :mon_pixel_element_sft_w, width: 3
  wire :mon_pixel_planar0_burst_need_w
  wire :mon_pixel_planar0_byte_sft_w, width: 3
  wire :mon_pixel_planar0_lp_burst_w, width: 2
  wire :mon_pixel_planar0_rp_burst_w, width: 11
  wire :mon_pixel_planar0_width_burst_w
  wire :mon_pixel_planar1_burst_need_w, width: 4
  wire :mon_pixel_planar1_byte_sft_w, width: 3
  wire :mon_pixel_planar1_lp_burst_w, width: 3
  wire :mon_pixel_planar1_rp_burst_w, width: 12
  wire :mon_pixel_planar1_total_burst_w, width: 2
  wire :mon_pixel_planar1_total_width_w, width: 3
  wire :mon_pixel_planar1_width_burst_w, width: 4
  wire :need_pending
  wire :pending_req_end
  wire :pixel_data_expand_nxt
  wire :pixel_data_shrink_nxt
  wire :pixel_early_end_w
  wire :pixel_element_sft_w, width: 3
  wire :pixel_planar0_byte_sft_w, width: 3
  wire :pixel_planar1_byte_sft_w, width: 3
  wire :pixel_planar0_bundle_limit_1st_w, width: 4
  wire :pixel_planar0_bundle_limit_w, width: 4
  wire :pixel_planar0_burst_need_w, width: 14
  wire :pixel_planar0_fetch_width, width: 14
  wire :pixel_planar0_lp_burst_w, width: 4
  wire :pixel_planar0_lp_filled, width: 5
  wire :pixel_planar0_lp_vld_w
  wire :pixel_planar0_rp_burst_w, width: 4
  wire :pixel_planar0_rp_vld_w
  wire :pixel_planar0_width_burst_w, width: 14
  wire :pixel_planar1_bundle_limit_1st_w, width: 5
  wire :pixel_planar1_bundle_limit_w, width: 5
  wire :pixel_planar1_burst_need_w, width: 14
  wire :pixel_planar1_fetch_width, width: 14
  wire :pixel_planar1_lp_burst_w, width: 3
  wire :pixel_planar1_lp_filled, width: 5
  wire :pixel_planar1_lp_vld_w
  wire :pixel_planar1_rp_burst_w, width: 3
  wire :pixel_planar1_rp_vld_w
  wire :pixel_planar1_tail_width_w, width: 3
  wire :pixel_planar1_total_burst_w, width: 2
  wire :pixel_planar1_total_width_w, width: 3
  wire :mon_pixel_planar1_tail_width_w, width: 3
  wire :pixel_planar1_width_burst_w, width: 14
  wire :pixel_planar1_x_offset, width: 5
  wire :pixel_store_width, width: 14
  wire :pixel_tail_1_w
  wire :pixel_tail_2_w
  wire :pixel_uint_nxt
  wire :planar1_vld_w
  wire :slcg_img_en_w
  wire :slcg_img_gate_w, width: 2

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cur_state: IMG_STATE_IDLE } do
    cur_state <= nxt_state
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { img2status_state: 0 } do
    img2status_state <= img2status_state_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_running_d1: 0 } do
    is_running_d1 <= is_running
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_img: 0 } do
    last_img <= case_expr((reg2dp_op_en & is_idle), {
      1 => img_en,
      0 => last_img
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_data_bank: 31 } do
    last_data_bank <= case_expr((reg2dp_op_en & is_idle), {
      1 => reg2dp_data_bank,
      0 => last_data_bank
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_skip_data_rls: 0 } do
    last_skip_data_rls <= case_expr((reg2dp_op_en & is_idle), {
      1 => (img_en & reg2dp_skip_data_rls),
      0 => last_skip_data_rls
    }, default: lit(0, width: 1), width: 1)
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
             reset_values: { slcg_img_gate_d1: 3 } do
    slcg_img_gate_d1 <= slcg_img_gate_w
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_img_gate_d2: 3 } do
    slcg_img_gate_d2 <= slcg_img_gate_d1
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_img_gate_d3: 3 } do
    slcg_img_gate_d3 <= slcg_img_gate_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { delay_cnt: 0 } do
    delay_cnt <= case_expr((img_end | is_done), {
      1 => delay_cnt_w,
      0 => delay_cnt
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar: 0 } do
    pixel_planar <= case_expr(layer_st, {
      1 => pixel_planar_nxt,
      0 => pixel_planar
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_precision: 0 } do
    pixel_precision <= case_expr(layer_st, {
      1 => pixel_precision_nxt,
      0 => pixel_precision
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_order: 0 } do
    pixel_order <= case_expr(layer_st, {
      1 => pixel_order_nxt,
      0 => pixel_order
    }, default: lit(0, width: 11), width: 11)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_packed_10b: 0 } do
    pixel_packed_10b <= case_expr(layer_st, {
      1 => pixel_packed_10b_nxt,
      0 => pixel_packed_10b
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_data_expand: 0 } do
    pixel_data_expand <= case_expr(layer_st, {
      1 => pixel_data_expand_nxt,
      0 => pixel_data_expand
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_data_shrink: 0 } do
    pixel_data_shrink <= case_expr(layer_st, {
      1 => pixel_data_shrink_nxt,
      0 => pixel_data_shrink
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_uint: 0 } do
    pixel_uint <= case_expr(layer_st, {
      1 => pixel_uint_nxt,
      0 => pixel_uint
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar0_sft: 0 } do
    pixel_planar0_sft <= case_expr(layer_st, {
      1 => pixel_planar0_sft_nxt,
      0 => pixel_planar0_sft
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar1_sft: 0 } do
    pixel_planar1_sft <= case_expr((layer_st & planar1_vld_w), {
      1 => pixel_planar1_sft_nxt,
      0 => pixel_planar1_sft
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar0_lp_burst: 0 } do
    pixel_planar0_lp_burst <= case_expr(layer_st, {
      1 => pixel_planar0_lp_burst_w,
      0 => pixel_planar0_lp_burst
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar1_lp_burst: 0 } do
    pixel_planar1_lp_burst <= case_expr((layer_st & planar1_vld_w), {
      1 => pixel_planar1_lp_burst_w,
      0 => pixel_planar1_lp_burst
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar0_lp_vld: 0 } do
    pixel_planar0_lp_vld <= case_expr(layer_st, {
      1 => pixel_planar0_lp_vld_w,
      0 => pixel_planar0_lp_vld
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar1_lp_vld: 0 } do
    pixel_planar1_lp_vld <= case_expr((layer_st & planar1_vld_w), {
      1 => pixel_planar1_lp_vld_w,
      0 => pixel_planar1_lp_vld
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar0_width_burst: 0 } do
    pixel_planar0_width_burst <= case_expr(layer_st, {
      1 => pixel_planar0_width_burst_w,
      0 => pixel_planar0_width_burst
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar1_width_burst: 0 } do
    pixel_planar1_width_burst <= case_expr((layer_st & planar1_vld_w), {
      1 => pixel_planar1_width_burst_w,
      0 => pixel_planar1_width_burst
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar0_rp_burst: 0 } do
    pixel_planar0_rp_burst <= case_expr(layer_st, {
      1 => pixel_planar0_rp_burst_w,
      0 => pixel_planar0_rp_burst
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar1_rp_burst: 0 } do
    pixel_planar1_rp_burst <= case_expr((layer_st & planar1_vld_w), {
      1 => pixel_planar1_rp_burst_w,
      0 => pixel_planar1_rp_burst
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar0_rp_vld: 0 } do
    pixel_planar0_rp_vld <= case_expr(layer_st, {
      1 => pixel_planar0_rp_vld_w,
      0 => pixel_planar0_rp_vld
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar1_rp_vld: 0 } do
    pixel_planar1_rp_vld <= case_expr((layer_st & planar1_vld_w), {
      1 => pixel_planar1_rp_vld_w,
      0 => pixel_planar1_rp_vld
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_early_end: 0 } do
    pixel_early_end <= case_expr((layer_st & planar1_vld_w), {
      1 => pixel_early_end_w,
      0 => pixel_early_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar0_byte_sft: 0 } do
    pixel_planar0_byte_sft <= case_expr(layer_st, {
      1 => pixel_planar0_byte_sft_w,
      0 => pixel_planar0_byte_sft
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar1_byte_sft: 0 } do
    pixel_planar1_byte_sft <= case_expr((layer_st & planar1_vld_w), {
      1 => pixel_planar1_byte_sft_w,
      0 => pixel_planar1_byte_sft
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_bank: 0 } do
    pixel_bank <= case_expr(layer_st, {
      1 => (reg2dp_data_bank.resize(6) + lit(1, width: 6)).resize(6),
      0 => pixel_bank
    }, default: lit(0, width: 6), width: 6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar0_bundle_limit: 0 } do
    pixel_planar0_bundle_limit <= case_expr(layer_st, {
      1 => pixel_planar0_bundle_limit_w,
      0 => pixel_planar0_bundle_limit
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar1_bundle_limit: 0 } do
    pixel_planar1_bundle_limit <= case_expr((layer_st & planar1_vld_w), {
      1 => pixel_planar1_bundle_limit_w,
      0 => pixel_planar1_bundle_limit
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar0_bundle_limit_1st: 0 } do
    pixel_planar0_bundle_limit_1st <= case_expr(layer_st, {
      1 => pixel_planar0_bundle_limit_1st_w,
      0 => pixel_planar0_bundle_limit_1st
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pixel_planar1_bundle_limit_1st: 0 } do
    pixel_planar1_bundle_limit_1st <= case_expr((layer_st & planar1_vld_w), {
      1 => pixel_planar1_bundle_limit_1st_w,
      0 => pixel_planar1_bundle_limit_1st
    }, default: lit(0, width: 5), width: 5)
  end

  behavior do
    _nxt_state_1 = mux((((img_en & reg2dp_data_reuse) & last_skip_data_rls) & mode_match), lit(IMG_STATE_DONE, width: 2), mux(img_en, lit(IMG_STATE_BUSY, width: 2), cur_state))
    nxt_state <= case_expr(cur_state, {
      IMG_STATE_IDLE => mux((img_en & need_pending), lit(IMG_STATE_PEND, width: 2), _nxt_state_1),
      IMG_STATE_PEND => mux(pending_req_end, lit(IMG_STATE_BUSY, width: 2), cur_state),
      IMG_STATE_BUSY => mux(img_done, lit(IMG_STATE_DONE, width: 2), cur_state),
      IMG_STATE_DONE => mux(status2dma_fsm_switch, lit(IMG_STATE_IDLE, width: 2), cur_state)
    }, default: cur_state, width: 2)
    layer_st <= (img_en & is_idle)
    is_idle <= (cur_state == lit(IMG_STATE_IDLE, width: 2))
    is_pending <= (cur_state == lit(IMG_STATE_PEND, width: 2))
    is_running <= (cur_state == lit(IMG_STATE_BUSY, width: 2))
    is_done <= (cur_state == lit(IMG_STATE_DONE, width: 2))
    _img2status_state_w_2 = case_expr(nxt_state, {
      IMG_STATE_PEND => lit(1, width: 32),
      IMG_STATE_BUSY => lit(2, width: 32),
      IMG_STATE_DONE => lit(3, width: 32)
    }, default: lit(0, width: 32), width: 32)
    img2status_state_w <= _img2status_state_w_2.resize(2)
    is_first_running <= (is_running & (~is_running_d1))
    pending_req_end <= (pending_req_d1 & (~pending_req))
    slcg_img_en_w <= (img_en & ((is_running | is_pending) | is_done))
    slcg_img_gate_w <= (~slcg_img_en_w).replicate(2)
    slcg_img_gate_dc <= slcg_img_gate_d3[0]
    slcg_img_gate_wg <= slcg_img_gate_d3[1]
    img_end <= (((is_running & (~is_first_running)) & sg_is_done) & pack_is_done)
    img_done <= (img_end & (delay_cnt == delay_cnt_end))
    delay_cnt_end <= lit(9, width: 5)
    _delay_cnt_w_3 = mux(img_end, (delay_cnt.resize(6) + lit(1, width: 6)).resize(6), cat(lit(0, width: 1), delay_cnt))
    delay_cnt_w <= mux((~is_running), lit(0, width: 6), _delay_cnt_w_3)[4..0]
    mon_delay_cnt_w <= mux((~is_running), lit(0, width: 6), _delay_cnt_w_3)[5]
    need_pending <= (last_data_bank != reg2dp_data_bank)
    mode_match <= (img_en & last_img)
    is_dc <= (reg2dp_conv_mode == lit(0, width: 1))
    is_pixel <= (reg2dp_datain_format == lit(1, width: 1))
    img_en <= ((reg2dp_op_en & is_dc) & is_pixel)
    _pixel_planar_nxt_4 = (((reg2dp_pixel_format == lit(13, width: 6)) | (reg2dp_pixel_format == lit(17, width: 6))) | (reg2dp_pixel_format == lit(26, width: 6)))
    _pixel_planar_nxt_5 = (((reg2dp_pixel_format == lit(14, width: 6)) | (reg2dp_pixel_format == lit(18, width: 6))) | (reg2dp_pixel_format == lit(27, width: 6)))
    _pixel_planar_nxt_6 = mux((reg2dp_pixel_format == lit(28, width: 6)), lit(1, width: 1), (reg2dp_pixel_format == lit(29, width: 6)))
    _pixel_planar_nxt_7 = mux(((reg2dp_pixel_format == lit(15, width: 6)) | (reg2dp_pixel_format == lit(19, width: 6))), lit(0, width: 1), _pixel_planar_nxt_6)
    _pixel_planar_nxt_8 = mux(_pixel_planar_nxt_4, lit(0, width: 1), mux(_pixel_planar_nxt_5, lit(0, width: 1), _pixel_planar_nxt_7))
    _pixel_planar_nxt_9 = mux(((reg2dp_pixel_format == lit(12, width: 6)) | (reg2dp_pixel_format == lit(16, width: 6))), lit(0, width: 1), _pixel_planar_nxt_8)
    pixel_planar_nxt <= mux((reg2dp_pixel_format == lit(0, width: 6)), lit(0, width: 1), _pixel_planar_nxt_9)
    pixel_precision_nxt <= lit(0, width: 2)
    _pixel_order_nxt_10 = mux(((reg2dp_pixel_format == lit(15, width: 6)) | (reg2dp_pixel_format == lit(19, width: 6))), lit(32, width: 11), mux((reg2dp_pixel_format == lit(28, width: 6)), lit(0x200, width: 11), lit(1, width: 11)))
    _pixel_order_nxt_11 = mux(_pixel_planar_nxt_4, lit(2, width: 11), mux(_pixel_planar_nxt_5, lit(8, width: 11), _pixel_order_nxt_10))
    _pixel_order_nxt_12 = mux(((reg2dp_pixel_format == lit(12, width: 6)) | (reg2dp_pixel_format == lit(16, width: 6))), lit(1, width: 11), _pixel_order_nxt_11)
    pixel_order_nxt <= mux((reg2dp_pixel_format == lit(0, width: 6)), lit(1, width: 11), _pixel_order_nxt_12)
    pixel_packed_10b_nxt <= lit(0, width: 1)
    _pixel_planar0_sft_nxt_13 = case_expr(reg2dp_pixel_format, {
      28 => lit(3, width: 3),
      29 => lit(3, width: 3)
    }, default: lit(1, width: 3), width: 3)
    _pixel_planar0_sft_nxt_14 = mux(((reg2dp_pixel_format == lit(15, width: 6)) | (reg2dp_pixel_format == lit(19, width: 6))), lit(1, width: 3), _pixel_planar0_sft_nxt_13)
    _pixel_planar0_sft_nxt_15 = mux(_pixel_planar_nxt_4, lit(1, width: 3), mux(_pixel_planar_nxt_5, lit(1, width: 3), _pixel_planar0_sft_nxt_14))
    _pixel_planar0_sft_nxt_16 = mux(((reg2dp_pixel_format == lit(12, width: 6)) | (reg2dp_pixel_format == lit(16, width: 6))), lit(1, width: 3), _pixel_planar0_sft_nxt_15)
    pixel_planar0_sft_nxt <= mux((reg2dp_pixel_format == lit(0, width: 6)), lit(3, width: 3), _pixel_planar0_sft_nxt_16)
    _pixel_planar1_sft_nxt_17 = case_expr(reg2dp_pixel_format, {
      28 => lit(2, width: 3),
      29 => lit(2, width: 3)
    }, default: lit(3, width: 3), width: 3)
    _pixel_planar1_sft_nxt_18 = mux(((reg2dp_pixel_format == lit(15, width: 6)) | (reg2dp_pixel_format == lit(19, width: 6))), lit(3, width: 3), _pixel_planar1_sft_nxt_17)
    _pixel_planar1_sft_nxt_19 = mux(_pixel_planar_nxt_4, lit(3, width: 3), mux(_pixel_planar_nxt_5, lit(3, width: 3), _pixel_planar1_sft_nxt_18))
    _pixel_planar1_sft_nxt_20 = mux(((reg2dp_pixel_format == lit(12, width: 6)) | (reg2dp_pixel_format == lit(16, width: 6))), lit(3, width: 3), _pixel_planar1_sft_nxt_19)
    pixel_planar1_sft_nxt <= mux((reg2dp_pixel_format == lit(0, width: 6)), lit(3, width: 3), _pixel_planar1_sft_nxt_20)
    _pixel_planar0_mask_nxt_21 = case_expr(reg2dp_pixel_format, {
      28 => lit(7, width: 5),
      29 => lit(7, width: 5)
    }, default: lit(1, width: 5), width: 5)
    _pixel_planar0_mask_nxt_22 = mux(((reg2dp_pixel_format == lit(15, width: 6)) | (reg2dp_pixel_format == lit(19, width: 6))), lit(1, width: 5), _pixel_planar0_mask_nxt_21)
    _pixel_planar0_mask_nxt_23 = mux(_pixel_planar_nxt_4, lit(1, width: 5), mux(_pixel_planar_nxt_5, lit(1, width: 5), _pixel_planar0_mask_nxt_22))
    _pixel_planar0_mask_nxt_24 = mux(((reg2dp_pixel_format == lit(12, width: 6)) | (reg2dp_pixel_format == lit(16, width: 6))), lit(1, width: 5), _pixel_planar0_mask_nxt_23)
    pixel_planar0_mask_nxt <= mux((reg2dp_pixel_format == lit(0, width: 6)), lit(7, width: 5), _pixel_planar0_mask_nxt_24)
    _pixel_planar1_mask_nxt_25 = case_expr(reg2dp_pixel_format, {
      28 => lit(3, width: 5),
      29 => lit(3, width: 5)
    }, default: lit(7, width: 5), width: 5)
    _pixel_planar1_mask_nxt_26 = mux(((reg2dp_pixel_format == lit(15, width: 6)) | (reg2dp_pixel_format == lit(19, width: 6))), lit(7, width: 5), _pixel_planar1_mask_nxt_25)
    _pixel_planar1_mask_nxt_27 = mux(_pixel_planar_nxt_4, lit(7, width: 5), mux(_pixel_planar_nxt_5, lit(7, width: 5), _pixel_planar1_mask_nxt_26))
    _pixel_planar1_mask_nxt_28 = mux(((reg2dp_pixel_format == lit(12, width: 6)) | (reg2dp_pixel_format == lit(16, width: 6))), lit(7, width: 5), _pixel_planar1_mask_nxt_27)
    pixel_planar1_mask_nxt <= mux((reg2dp_pixel_format == lit(0, width: 6)), lit(7, width: 5), _pixel_planar1_mask_nxt_28)
    is_int8 <= lit(1, width: 1)
    is_input_int8 <= lit(1, width: 1)
    pixel_data_expand_nxt <= lit(0, width: 1)
    pixel_data_shrink_nxt <= lit(0, width: 1)
    pixel_uint_nxt <= (reg2dp_pixel_sign_override == lit(0, width: 1))
    pixel_planar1_x_offset <= (reg2dp_pixel_x_offset & pixel_planar1_mask_nxt)
    pixel_planar0_lp_filled <= (reg2dp_pad_left & pixel_planar0_mask_nxt)
    pixel_planar1_lp_filled <= (reg2dp_pad_left & pixel_planar1_mask_nxt)
    _pixel_planar0_lp_burst_w_29 = mux(reg2dp_pixel_x_offset.uge(pixel_planar0_lp_filled), (reg2dp_pad_left.resize(6) >> pixel_planar0_sft_nxt), ((reg2dp_pad_left.resize(6) >> pixel_planar0_sft_nxt) + lit(1, width: 6)).resize(6))
    pixel_planar0_lp_burst_w <= _pixel_planar0_lp_burst_w_29[3..0]
    mon_pixel_planar0_lp_burst_w <= _pixel_planar0_lp_burst_w_29[5..4]
    _pixel_planar1_lp_burst_w_30 = mux(pixel_planar1_x_offset.uge(pixel_planar1_lp_filled), (reg2dp_pad_left.resize(6) >> pixel_planar1_sft_nxt), ((reg2dp_pad_left.resize(6) >> pixel_planar1_sft_nxt) + lit(1, width: 6)).resize(6))
    pixel_planar1_lp_burst_w <= _pixel_planar1_lp_burst_w_30[2..0]
    mon_pixel_planar1_lp_burst_w <= _pixel_planar1_lp_burst_w_30[5..3]
    pixel_planar0_fetch_width <= (reg2dp_datain_width.resize(14) + reg2dp_pixel_x_offset.resize(14)).resize(14)
    pixel_planar1_fetch_width <= (reg2dp_datain_width.resize(14) + pixel_planar1_x_offset.resize(14)).resize(14)
    pixel_planar0_width_burst_w <= ((pixel_planar0_fetch_width >> pixel_planar0_sft_nxt) + lit(1, width: 14)).resize(14)
    pixel_planar1_width_burst_w <= ((pixel_planar1_fetch_width >> pixel_planar1_sft_nxt) + lit(1, width: 14)).resize(14)
    pixel_store_width <= ((reg2dp_pad_left.resize(14) + reg2dp_datain_width.resize(14)).resize(14) + reg2dp_pad_right.resize(14)).resize(14)
    pixel_planar0_burst_need_w <= ((pixel_store_width >> pixel_planar0_sft_nxt) + lit(2, width: 14)).resize(14)
    pixel_planar1_burst_need_w <= ((pixel_store_width >> pixel_planar1_sft_nxt) + lit(2, width: 14)).resize(14)
    _pixel_planar0_rp_burst_w_31 = (pixel_planar0_burst_need_w.resize(15) - cat(lit(0, width: 10), pixel_planar0_lp_burst_w).resize(15))
    pixel_planar0_rp_burst_w <= (_pixel_planar0_rp_burst_w_31 - pixel_planar0_width_burst_w.resize(15))[3..0]
    mon_pixel_planar0_rp_burst_w <= (_pixel_planar0_rp_burst_w_31 - pixel_planar0_width_burst_w.resize(15))[14..4]
    _pixel_planar1_rp_burst_w_32 = (pixel_planar1_burst_need_w.resize(15) - cat(lit(0, width: 11), pixel_planar1_lp_burst_w).resize(15))
    pixel_planar1_rp_burst_w <= (_pixel_planar1_rp_burst_w_32 - pixel_planar1_width_burst_w.resize(15))[2..0]
    mon_pixel_planar1_rp_burst_w <= (_pixel_planar1_rp_burst_w_32 - pixel_planar1_width_burst_w.resize(15))[14..3]
    byte_per_pixel <= mux((~reduce_or(pixel_precision_nxt)), lit(3, width: 3), lit(6, width: 3))
    _pixel_planar1_total_width_w_33 = ((reg2dp_pad_left.resize(32) + reg2dp_datain_width[2..0].resize(32)).resize(32) + reg2dp_pad_right.resize(32)).resize(32)
    pixel_planar1_total_width_w <= (_pixel_planar1_total_width_w_33 + lit(1, width: 32)).resize(32).resize(6)[2..0]
    mon_pixel_planar1_total_width_w <= (_pixel_planar1_total_width_w_33 + lit(1, width: 32)).resize(32).resize(6)[5..3]
    _mon_pixel_planar1_tail_width_w_34 = ((pixel_planar1_total_width_w.resize(6) * byte_per_pixel.resize(6)).resize(6) + lit(7, width: 6)).resize(6)
    mon_pixel_planar1_tail_width_w <= _mon_pixel_planar1_tail_width_w_34[2..0]
    pixel_planar1_tail_width_w <= _mon_pixel_planar1_tail_width_w_34[5..3]
    _pixel_early_end_w_35 = ((pixel_planar1_tail_width_w == lit(1, width: 3)) | (pixel_planar1_tail_width_w == lit(4, width: 3)))
    _pixel_early_end_w_36 = ((pixel_planar1_tail_width_w == lit(2, width: 3)) & (cat(pixel_planar1_total_width_w, lit(0, width: 1)).resize(32) > lit(8, width: 32)))
    pixel_early_end_w <= (pixel_planar_nxt & (_pixel_early_end_w_35 | _pixel_early_end_w_36))
    pixel_element_sft_w <= (reg2dp_pixel_x_offset.resize(6) - cat(lit(0, width: 2), reg2dp_pad_left[2..0]).resize(6))[2..0]
    mon_pixel_element_sft_w <= (reg2dp_pixel_x_offset.resize(6) - cat(lit(0, width: 2), reg2dp_pad_left[2..0]).resize(6))[5..3]
    pixel_planar0_byte_sft_w <= (cat(pixel_element_sft_w, lit(0, width: 3)) >> pixel_planar0_sft_nxt)[2..0]
    mon_pixel_planar0_byte_sft_w <= (cat(pixel_element_sft_w, lit(0, width: 3)) >> pixel_planar0_sft_nxt)[5..3]
    pixel_planar1_byte_sft_w <= (cat(pixel_element_sft_w, lit(0, width: 3)) >> pixel_planar1_sft_nxt)[2..0]
    mon_pixel_planar1_byte_sft_w <= (cat(pixel_element_sft_w, lit(0, width: 3)) >> pixel_planar1_sft_nxt)[5..3]
    pixel_planar0_bundle_limit_w <= lit(8, width: 4)
    pixel_planar0_bundle_limit_1st_w <= lit(9, width: 4)
    pixel_planar1_bundle_limit_w <= lit(16, width: 5)
    pixel_planar1_bundle_limit_1st_w <= lit(17, width: 5)
    planar1_vld_w <= pixel_planar_nxt
    pixel_planar0_lp_vld_w <= reduce_or(pixel_planar0_lp_burst_w)
    pixel_planar1_lp_vld_w <= reduce_or(pixel_planar1_lp_burst_w)
    pixel_planar0_rp_vld_w <= reduce_or(pixel_planar0_rp_burst_w)
    pixel_planar1_rp_vld_w <= reduce_or(pixel_planar1_rp_burst_w)
  end
end
