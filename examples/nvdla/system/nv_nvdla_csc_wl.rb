# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csc/NV_NVDLA_CSC_wl.v:13 (fixed configuration)
class NvNvdlaCscWl < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CSC_wl"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :sg2wl_pvld
  input :sg2wl_pd, width: 18
  input :sc_state, width: 2
  input :sg2wl_reuse_rls
  input :sc2cdma_wt_pending_req
  input :cdma2sc_wt_updt
  input :cdma2sc_wt_kernels, width: 14
  input :cdma2sc_wt_entries, width: 15
  input :cdma2sc_wmb_entries, width: 9
  output :sc2cdma_wt_updt
  output :sc2cdma_wt_kernels, width: 14
  output :sc2cdma_wt_entries, width: 15
  output :sc2cdma_wmb_entries, width: 9
  output :sc2buf_wt_rd_en
  output :sc2buf_wt_rd_addr, width: 14
  input :sc2buf_wt_rd_valid
  input :sc2buf_wt_rd_data, width: 64
  output :sc2mac_wt_a_pvld
  output :sc2mac_wt_a_mask, width: 8
  output :sc2mac_wt_a_data0, width: 8
  output :sc2mac_wt_a_data1, width: 8
  output :sc2mac_wt_a_data2, width: 8
  output :sc2mac_wt_a_data3, width: 8
  output :sc2mac_wt_a_data4, width: 8
  output :sc2mac_wt_a_data5, width: 8
  output :sc2mac_wt_a_data6, width: 8
  output :sc2mac_wt_a_data7, width: 8
  output :sc2mac_wt_a_sel, width: 4
  output :sc2mac_wt_b_pvld
  output :sc2mac_wt_b_mask, width: 8
  output :sc2mac_wt_b_data0, width: 8
  output :sc2mac_wt_b_data1, width: 8
  output :sc2mac_wt_b_data2, width: 8
  output :sc2mac_wt_b_data3, width: 8
  output :sc2mac_wt_b_data4, width: 8
  output :sc2mac_wt_b_data5, width: 8
  output :sc2mac_wt_b_data6, width: 8
  output :sc2mac_wt_b_data7, width: 8
  output :sc2mac_wt_b_sel, width: 4
  input :nvdla_core_ng_clk
  input :reg2dp_op_en
  input :reg2dp_in_precision, width: 2
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_y_extension, width: 2
  input :reg2dp_weight_reuse
  input :reg2dp_skip_weight_rls
  input :reg2dp_weight_format
  input :reg2dp_weight_bytes, width: 32
  input :reg2dp_wmb_bytes, width: 28
  input :reg2dp_data_bank, width: 5
  input :reg2dp_weight_bank, width: 5

  wire :sc2buf_wmb_rd_valid
  wire :sc2buf_wmb_rd_data, width: 64
  wire :data_bank, width: 5
  wire :dec_input_data, width: 64
  wire :dec_input_mask, width: 8
  wire :dec_input_mask_en, width: 10
  wire :dec_input_pipe_valid
  wire :is_compressed_d1
  wire :is_sg_running_d1
  wire :last_weight_entries, width: 15
  wire :last_wmb_entries, width: 9
  wire :sc2buf_wmb_rd_addr, width: 14
  wire :sc2buf_wmb_rd_en
  wire :stripe_cnt, width: 5
  wire :sub_h_total, width: 3
  wire :weight_bank, width: 5
  wire :wl_in_pd_d1, width: 18
  wire :wl_in_pvld_d1
  wire :wmb_element_avl, width: 11
  wire :wmb_element_avl_last, width: 11
  wire :wmb_emask_remain, width: 64
  wire :wmb_emask_remain_last, width: 64
  wire :wmb_entry_avl, width: 9
  wire :wmb_entry_end, width: 9
  wire :wmb_entry_st, width: 9
  wire :wmb_pipe_valid_d1
  wire :wmb_req_addr, width: 14
  wire :wmb_req_addr_last, width: 14
  wire :wmb_req_channel_end_d1
  wire :wmb_req_cur_sub_h_d1, width: 2
  wire :wmb_req_element_d1, width: 8
  wire :wmb_req_group_end_d1
  wire :wmb_req_ori_element_d1, width: 7
  wire :wmb_req_rls_d1
  wire :wmb_req_rls_entries_d1, width: 9
  wire :wmb_req_stripe_end_d1
  wire :wmb_rls_cnt, width: 9
  wire :wmb_rls_cnt_vld
  wire :wmb_rsp_bit_remain, width: 10
  wire :wmb_rsp_bit_remain_last, width: 10
  wire :wt_byte_avl, width: 8
  wire :wt_byte_avl_last, width: 8
  wire :wt_data_remain, width: 64
  wire :wt_data_remain_last, width: 64
  wire :wt_entry_avl, width: 15
  wire :wt_entry_end, width: 15
  wire :wt_entry_st, width: 15
  wire :wt_req_addr, width: 14
  wire :wt_req_addr_last, width: 14
  wire :wt_req_bytes_d1, width: 8
  wire :wt_req_channel_end
  wire :wt_req_channel_end_d1
  wire :wt_req_cur_sub_h, width: 2
  wire :wt_req_emask, width: 8
  wire :wt_req_group_end
  wire :wt_req_group_end_d1
  wire :wt_req_mask_d1, width: 8
  wire :wt_req_mask_en_d1
  wire :wt_req_ori_element, width: 7
  wire :wt_req_ori_sft_3, width: 7
  wire :wt_req_pipe_valid
  wire :wt_req_pipe_valid_d1
  wire :wt_req_rls
  wire :wt_req_rls_d1
  wire :wt_req_stripe_end
  wire :wt_req_stripe_end_d1
  wire :wt_req_wmb_rls_entries, width: 9
  wire :wt_req_wmb_rls_entries_d1, width: 9
  wire :wt_req_wt_rls_entries_d1, width: 15
  wire :wt_rls_cnt, width: 15
  wire :wt_rls_cnt_vld
  wire :wt_rsp_byte_remain, width: 7
  wire :wt_rsp_byte_remain_last, width: 7
  wire :wt_rsp_last_stripe_end
  wire :wt_rsp_sel_d1, width: 8
  wire :addr_init
  wire :cbuf_reset
  wire :data_bank_w, width: 5
  wire :dbg_csc_wt_a, width: 64
  wire :dbg_csc_wt_b, width: 64
  wire :dbg_csc_wt_a_0, width: 8
  wire :dbg_csc_wt_b_0, width: 8
  wire :dbg_csc_wt_a_1, width: 8
  wire :dbg_csc_wt_b_1, width: 8
  wire :dbg_csc_wt_a_2, width: 8
  wire :dbg_csc_wt_b_2, width: 8
  wire :dbg_csc_wt_a_3, width: 8
  wire :dbg_csc_wt_b_3, width: 8
  wire :dbg_csc_wt_a_4, width: 8
  wire :dbg_csc_wt_b_4, width: 8
  wire :dbg_csc_wt_a_5, width: 8
  wire :dbg_csc_wt_b_5, width: 8
  wire :dbg_csc_wt_a_6, width: 8
  wire :dbg_csc_wt_b_6, width: 8
  wire :dbg_csc_wt_a_7, width: 8
  wire :dbg_csc_wt_b_7, width: 8
  wire :dec_input_sel, width: 8
  wire :is_compressed
  wire :is_sg_done
  wire :is_sg_idle
  wire :is_sg_pending
  wire :is_sg_running
  wire :is_stripe_end
  wire :is_wr_req_addr_wrap
  wire :is_wt_entry_end_wrap
  wire :is_wt_entry_st_wrap
  wire :last_wmb_entries_w, width: 9
  wire :layer_st
  wire :mon_data_bank_w
  wire :mon_stripe_cnt_inc
  wire :mon_stripe_length
  wire :mon_sub_h_total_w, width: 3
  wire :mon_weight_bank_w
  wire :mon_wmb_element_avl_inc
  wire :mon_wmb_entry_avl_w
  wire :mon_wmb_entry_end_inc
  wire :mon_wmb_entry_st_inc
  wire :mon_wmb_req_addr_inc
  wire :mon_wmb_req_element
  wire :mon_wmb_rls_cnt_inc
  wire :mon_wmb_rsp_bit_remain_w, width: 2
  wire :mon_wmb_shift_remain
  wire :mon_wt_byte_avl_inc
  wire :mon_wt_entry_avl_w
  wire :mon_wt_entry_end_inc_wrap
  wire :mon_wt_entry_st_inc_wrap
  wire :mon_wt_req_addr_inc
  wire :mon_wt_req_addr_out
  wire :mon_wt_rls_cnt_inc
  wire :mon_wt_rsp_byte_remain_w, width: 2
  wire :mon_wt_shift_remain
  wire :reuse_rls
  wire :sc2mac_out_a_mask, width: 8
  wire :sc2mac_out_a_sel_w, width: 4
  wire :sc2mac_out_b_mask, width: 8
  wire :sc2mac_out_b_sel_w, width: 4
  wire :sc2mac_out_data0, width: 8
  wire :sc2mac_out_data1, width: 8
  wire :sc2mac_out_data2, width: 8
  wire :sc2mac_out_data3, width: 8
  wire :sc2mac_out_data4, width: 8
  wire :sc2mac_out_data5, width: 8
  wire :sc2mac_out_data6, width: 8
  wire :sc2mac_out_data7, width: 8
  wire :sc2mac_out_mask, width: 8
  wire :sc2mac_out_pvld
  wire :sc2mac_out_sel, width: 8
  wire :sc2mac_wt_a_pvld_w
  wire :sc2mac_wt_b_pvld_w
  wire :stripe_cnt_inc, width: 5
  wire :stripe_cnt_reg_en
  wire :stripe_cnt_w, width: 5
  wire :stripe_length, width: 5
  wire :sub_h_mask_1, width: 8
  wire :sub_h_mask_2, width: 8
  wire :sub_h_mask_3, width: 8
  wire :sub_h_total_w, width: 3
  wire :sub_rls
  wire :sub_rls_wmb_entries, width: 9
  wire :sub_rls_wt_entries, width: 15
  wire :weight_bank_w, width: 5
  wire :wl_channel_end
  wire :wl_cur_sub_h, width: 2
  wire :wl_group_end
  wire :wl_in_pd, width: 18
  wire :wl_in_pd_d0, width: 18
  wire :wl_in_pvld
  wire :wl_in_pvld_d0
  wire :wl_kernel_size, width: 6
  wire :wl_pd, width: 18
  wire :wl_pvld
  wire :wl_weight_size, width: 7
  wire :wl_wt_release
  wire :wmb_element_avl_add, width: 11
  wire :wmb_element_avl_inc, width: 11
  wire :wmb_element_avl_last_reg_en
  wire :wmb_element_avl_reg_en
  wire :wmb_element_avl_sub, width: 8
  wire :wmb_element_avl_w, width: 11
  wire :wmb_emask_rd_ls, width: 8
  wire :wmb_emask_rd_rs, width: 64
  wire :wmb_emask_remain_last_reg_en
  wire :wmb_emask_remain_reg_en
  wire :wmb_emask_remain_rs, width: 64
  wire :wmb_emask_remain_w, width: 64
  wire :wmb_entry_avl_add, width: 9
  wire :wmb_entry_avl_sub, width: 9
  wire :wmb_entry_avl_w, width: 9
  wire :wmb_entry_end_inc, width: 9
  wire :wmb_entry_end_w, width: 9
  wire :wmb_entry_st_inc, width: 9
  wire :wmb_entry_st_w, width: 9
  wire :wmb_pipe_valid
  wire :wmb_req_addr_inc, width: 14
  wire :wmb_req_addr_last_reg_en
  wire :wmb_req_addr_reg_en
  wire :wmb_req_addr_w, width: 14
  wire :wmb_req_cycle_element, width: 8
  wire :wmb_req_d1_channel_end
  wire :wmb_req_d1_cur_sub_h, width: 2
  wire :wmb_req_d1_element, width: 8
  wire :wmb_req_d1_group_end
  wire :wmb_req_d1_ori_element, width: 7
  wire :wmb_req_d1_rls
  wire :wmb_req_d1_rls_entries, width: 9
  wire :wmb_req_d1_stripe_end
  wire :wmb_req_element, width: 8
  wire :wmb_req_ori_element, width: 7
  wire :wmb_req_pipe_pd, width: 31
  wire :wmb_req_pipe_pvld
  wire :wmb_req_valid
  wire :wmb_rls_cnt_inc, width: 9
  wire :wmb_rls_cnt_reg_en
  wire :wmb_rls_cnt_vld_w
  wire :wmb_rls_cnt_w, width: 9
  wire :wmb_rls_entries, width: 9
  wire :wmb_rsp_bit_remain_add, width: 11
  wire :wmb_rsp_bit_remain_last_reg_en
  wire :wmb_rsp_bit_remain_sub, width: 8
  wire :wmb_rsp_bit_remain_w, width: 10
  wire :wmb_rsp_channel_end
  wire :wmb_rsp_cur_sub_h, width: 2
  wire :wmb_rsp_element, width: 8
  wire :wmb_rsp_emask, width: 8
  wire :wmb_rsp_emask_in, width: 8
  wire :wmb_rsp_group_end
  wire :wmb_rsp_ori_element, width: 7
  wire :wmb_rsp_ori_sft_3, width: 7
  wire :wmb_rsp_pipe_pd, width: 31
  wire :wmb_rsp_pipe_pd_d0, width: 31
  wire :wmb_rsp_pipe_pvld
  wire :wmb_rsp_pipe_pvld_d0
  wire :wmb_rsp_rls
  wire :wmb_rsp_rls_entries, width: 9
  wire :wmb_rsp_stripe_end
  wire :wmb_rsp_vld_s, width: 8
  wire :wmb_shift_remain, width: 8
  wire :wt_byte_avl_add, width: 8
  wire :wt_byte_avl_inc, width: 8
  wire :wt_byte_avl_sub, width: 8
  wire :wt_byte_avl_w, width: 8
  wire :wt_byte_last_reg_en
  wire :wt_data_input_ls, width: 64
  wire :wt_data_input_rs, width: 64
  wire :wt_data_input_sft, width: 64
  wire :wt_data_remain_last_reg_en
  wire :wt_data_remain_masked, width: 64
  wire :wt_data_remain_reg_en
  wire :wt_data_remain_rs, width: 64
  wire :wt_data_remain_w, width: 64
  wire :wt_entry_avl_add, width: 15
  wire :wt_entry_avl_sub, width: 15
  wire :wt_entry_avl_w, width: 15
  wire :wt_entry_end_inc, width: 15
  wire :wt_entry_end_inc_wrap, width: 15
  wire :wt_entry_end_w, width: 15
  wire :wt_entry_st_inc, width: 15
  wire :wt_entry_st_inc_wrap, width: 15
  wire :wt_entry_st_w, width: 15
  wire :mon_wt_entry_end_inc
  wire :mon_wt_entry_st_inc
  wire :wt_req_addr_inc, width: 14
  wire :wt_req_addr_inc_wrap, width: 14
  wire :wt_req_addr_last_reg_en
  wire :wt_req_addr_out, width: 14
  wire :wt_req_addr_reg_en
  wire :wt_req_addr_w, width: 14
  wire :wt_req_bmask, width: 8
  wire :wt_req_bytes, width: 8
  wire :wt_req_d1_bytes, width: 8
  wire :wt_req_d1_channel_end
  wire :wt_req_d1_group_end
  wire :wt_req_d1_rls
  wire :wt_req_d1_stripe_end
  wire :wt_req_d1_wmb_rls_entries, width: 9
  wire :wt_req_d1_wt_rls_entries, width: 15
  wire :wt_req_emask_p0, width: 8
  wire :wt_req_emask_p1, width: 8
  wire :wt_req_emask_p2, width: 8
  wire :wt_req_emask_p3, width: 8
  wire :wt_req_mask_en
  wire :wt_req_mask_w, width: 8
  wire :wt_req_ori_sft_1, width: 7
  wire :wt_req_ori_sft_2, width: 7
  wire :wt_req_pipe_pd, width: 36
  wire :wt_req_pipe_pvld
  wire :wt_req_valid
  wire :wt_req_vld_bit, width: 8
  wire :wt_rls
  wire :wt_rls_cnt_inc, width: 15
  wire :wt_rls_cnt_reg_en
  wire :wt_rls_cnt_vld_w
  wire :wt_rls_cnt_w, width: 15
  wire :wt_rls_entries, width: 15
  wire :wt_rls_updt
  wire :wt_rls_wmb_entries, width: 9
  wire :wt_rls_wt_entries, width: 15
  wire :wt_rsp_byte_remain_add, width: 8
  wire :wt_rsp_byte_remain_en
  wire :wt_rsp_byte_remain_last_en
  wire :wt_rsp_byte_remain_w, width: 7
  wire :wt_rsp_bytes, width: 8
  wire :wt_rsp_channel_end
  wire :wt_rsp_data, width: 64
  wire :wt_rsp_group_end
  wire :wt_rsp_mask, width: 8
  wire :wt_rsp_mask_d0, width: 8
  wire :wt_rsp_mask_d1_w, width: 8
  wire :wt_rsp_mask_en
  wire :wt_rsp_mask_en_d0
  wire :wt_rsp_pipe_pd, width: 36
  wire :wt_rsp_pipe_pd_d0, width: 36
  wire :wt_rsp_pipe_pvld
  wire :wt_rsp_pipe_pvld_d0
  wire :wt_rsp_rls
  wire :wt_rsp_sel_w, width: 8
  wire :wt_rsp_stripe_end
  wire :wt_rsp_wmb_rls_entries, width: 9
  wire :wt_rsp_wt_rls_entries, width: 15
  wire :wt_shift_remain, width: 8
  wire :wmb_rsp_pipe_pvld_d1
  wire :wmb_rsp_pipe_pd_d1, width: 31
  wire :wmb_rsp_pipe_pvld_d2
  wire :wmb_rsp_pipe_pd_d2, width: 31
  wire :wmb_rsp_pipe_pvld_d3
  wire :wmb_rsp_pipe_pd_d3, width: 31
  wire :wmb_rsp_pipe_pvld_d4
  wire :wmb_rsp_pipe_pd_d4, width: 31
  wire :wmb_rsp_pipe_pvld_d5
  wire :wmb_rsp_pipe_pd_d5, width: 31
  wire :wmb_rsp_pipe_pvld_d6
  wire :wmb_rsp_pipe_pd_d6, width: 31
  wire :wt_rsp_pipe_pvld_d1
  wire :wt_rsp_pipe_pd_d1, width: 36
  wire :wt_rsp_mask_en_d1
  wire :wt_rsp_mask_d1, width: 8
  wire :wt_rsp_pipe_pvld_d2
  wire :wt_rsp_pipe_pd_d2, width: 36
  wire :wt_rsp_mask_en_d2
  wire :wt_rsp_mask_d2, width: 8
  wire :wt_rsp_pipe_pvld_d3
  wire :wt_rsp_pipe_pd_d3, width: 36
  wire :wt_rsp_mask_en_d3
  wire :wt_rsp_mask_d3, width: 8
  wire :wt_rsp_pipe_pvld_d4
  wire :wt_rsp_pipe_pd_d4, width: 36
  wire :wt_rsp_mask_en_d4
  wire :wt_rsp_mask_d4, width: 8
  wire :wt_rsp_pipe_pvld_d5
  wire :wt_rsp_pipe_pd_d5, width: 36
  wire :wt_rsp_mask_en_d5
  wire :wt_rsp_mask_d5, width: 8
  wire :wt_rsp_pipe_pvld_d6
  wire :wt_rsp_pipe_pd_d6, width: 36
  wire :wt_rsp_mask_en_d6
  wire :wt_rsp_mask_d6, width: 8
  wire :u_dec_is_fp16
  wire :u_dec_is_int8
  wire :u_dec_output_mask, width: 8
  wire :u_dec_output_sel, width: 8

  instance :u_dec, NvNvdlaCscWlDec
  port :nvdla_core_clk => [:u_dec, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dec, :nvdla_core_rstn]
  port :dec_input_data => [:u_dec, :input_data]
  port :dec_input_mask => [:u_dec, :input_mask]
  port :dec_input_mask_en => [:u_dec, :input_mask_en]
  port :dec_input_pipe_valid => [:u_dec, :input_pipe_valid]
  port :dec_input_sel => [:u_dec, :input_sel]
  port :u_dec_is_fp16 => [:u_dec, :is_fp16]
  port :u_dec_is_int8 => [:u_dec, :is_int8]
  port [:u_dec, :output_data0] => :sc2mac_out_data0
  port [:u_dec, :output_data1] => :sc2mac_out_data1
  port [:u_dec, :output_data2] => :sc2mac_out_data2
  port [:u_dec, :output_data3] => :sc2mac_out_data3
  port [:u_dec, :output_data4] => :sc2mac_out_data4
  port [:u_dec, :output_data5] => :sc2mac_out_data5
  port [:u_dec, :output_data6] => :sc2mac_out_data6
  port [:u_dec, :output_data7] => :sc2mac_out_data7
  port [:u_dec, :output_mask] => :u_dec_output_mask
  port [:u_dec, :output_pvld] => :sc2mac_out_pvld
  port [:u_dec, :output_sel] => :u_dec_output_sel

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_sg_running_d1: 0 } do
    is_sg_running_d1 <= is_sg_running
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_bank: 0 } do
    data_bank <= case_expr(layer_st, {
      1 => data_bank_w,
      0 => data_bank
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { weight_bank: 0 } do
    weight_bank <= case_expr(layer_st, {
      1 => weight_bank_w,
      0 => weight_bank
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_weight_entries: 0 } do
    last_weight_entries <= case_expr((is_sg_done & reg2dp_skip_weight_rls), {
      1 => reg2dp_weight_bytes[17..3],
      0 => last_weight_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_wmb_entries: 0 } do
    last_wmb_entries <= case_expr((is_sg_done & reg2dp_skip_weight_rls), {
      1 => last_wmb_entries_w,
      0 => last_wmb_entries
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sub_h_total: 1 } do
    sub_h_total <= case_expr(layer_st, {
      1 => sub_h_total_w,
      0 => sub_h_total
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_compressed_d1: 0 } do
    is_compressed_d1 <= case_expr(layer_st, {
      1 => is_compressed,
      0 => is_compressed_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_entry_avl: 0 } do
    wt_entry_avl <= case_expr(((cdma2sc_wt_updt | wt_rls) | cbuf_reset), {
      1 => wt_entry_avl_w,
      0 => wt_entry_avl
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_entry_avl: 0 } do
    wmb_entry_avl <= case_expr(((cdma2sc_wt_updt | wt_rls) | cbuf_reset), {
      1 => wmb_entry_avl_w,
      0 => wmb_entry_avl
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_entry_st: 0 } do
    wt_entry_st <= case_expr((cbuf_reset | wt_rls), {
      1 => wt_entry_st_w,
      0 => wt_entry_st
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_entry_end: 0 } do
    wt_entry_end <= case_expr((cbuf_reset | cdma2sc_wt_updt), {
      1 => wt_entry_end_w,
      0 => wt_entry_end
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_entry_st: 0 } do
    wmb_entry_st <= case_expr((cbuf_reset | wt_rls), {
      1 => wmb_entry_st_w,
      0 => wmb_entry_st
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_ng_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_entry_end: 0 } do
    wmb_entry_end <= case_expr((cbuf_reset | cdma2sc_wt_updt), {
      1 => wmb_entry_end_w,
      0 => wmb_entry_end
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2cdma_wt_updt: 0 } do
    sc2cdma_wt_updt <= wt_rls_updt
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2cdma_wt_entries: 0 } do
    sc2cdma_wt_entries <= case_expr(wt_rls_updt, {
      1 => wt_rls_wt_entries,
      0 => sc2cdma_wt_entries
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2cdma_wmb_entries: 0 } do
    sc2cdma_wmb_entries <= case_expr(wt_rls_updt, {
      1 => wt_rls_wmb_entries,
      0 => sc2cdma_wmb_entries
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wl_in_pvld_d1: 0 } do
    wl_in_pvld_d1 <= wl_in_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wl_in_pd_d1: 0 } do
    wl_in_pd_d1 <= case_expr(wl_in_pvld_d0, {
      1 => wl_in_pd_d0,
      0 => wl_in_pd_d1
    }, default: lit(0, width: 18), width: 18)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stripe_cnt: 0 } do
    stripe_cnt <= case_expr(stripe_cnt_reg_en, {
      1 => stripe_cnt_w,
      0 => stripe_cnt
    }, default: lit(0, width: 5), width: 5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_element_avl: 0 } do
    wmb_element_avl <= case_expr(wmb_element_avl_reg_en, {
      1 => wmb_element_avl_w,
      0 => wmb_element_avl
    }, default: lit(0, width: 11), width: 11)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_element_avl_last: 0 } do
    wmb_element_avl_last <= case_expr(wmb_element_avl_last_reg_en, {
      1 => wmb_element_avl_w,
      0 => wmb_element_avl_last
    }, default: lit(0, width: 11), width: 11)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_req_addr: 0 } do
    wmb_req_addr <= case_expr(wmb_req_addr_reg_en, {
      1 => wmb_req_addr_w,
      0 => wmb_req_addr
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_req_addr_last: 0 } do
    wmb_req_addr_last <= case_expr(wmb_req_addr_last_reg_en, {
      1 => wmb_req_addr_w,
      0 => wmb_req_addr_last
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rls_cnt_vld: 0 } do
    wmb_rls_cnt_vld <= wmb_rls_cnt_vld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rls_cnt: 0 } do
    wmb_rls_cnt <= case_expr(wmb_rls_cnt_reg_en, {
      1 => wmb_rls_cnt_w,
      0 => wmb_rls_cnt
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2buf_wmb_rd_en: 0 } do
    sc2buf_wmb_rd_en <= wmb_req_valid
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2buf_wmb_rd_addr: 0 } do
    sc2buf_wmb_rd_addr <= case_expr(wmb_req_valid, {
      1 => wmb_req_addr,
      0 => sc2buf_wmb_rd_addr
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_pipe_valid_d1: 0 } do
    wmb_pipe_valid_d1 <= wmb_pipe_valid
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_req_ori_element_d1: 0 } do
    wmb_req_ori_element_d1 <= case_expr(wmb_pipe_valid, {
      1 => wmb_req_ori_element,
      0 => wmb_req_ori_element_d1
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_req_element_d1: 0 } do
    wmb_req_element_d1 <= case_expr(wmb_pipe_valid, {
      1 => wmb_req_element,
      0 => wmb_req_element_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_req_rls_entries_d1: 0 } do
    wmb_req_rls_entries_d1 <= case_expr(((wmb_pipe_valid & wl_wt_release) & is_stripe_end), {
      1 => wmb_rls_entries,
      0 => wmb_req_rls_entries_d1
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_req_stripe_end_d1: 0 } do
    wmb_req_stripe_end_d1 <= case_expr(wmb_pipe_valid, {
      1 => is_stripe_end,
      0 => wmb_req_stripe_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_req_channel_end_d1: 0 } do
    wmb_req_channel_end_d1 <= case_expr(wmb_pipe_valid, {
      1 => (wl_channel_end & is_stripe_end),
      0 => wmb_req_channel_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_req_group_end_d1: 0 } do
    wmb_req_group_end_d1 <= case_expr(wmb_pipe_valid, {
      1 => (wl_group_end & is_stripe_end),
      0 => wmb_req_group_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_req_rls_d1: 0 } do
    wmb_req_rls_d1 <= case_expr(wmb_pipe_valid, {
      1 => (wl_wt_release & is_stripe_end),
      0 => wmb_req_rls_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_req_cur_sub_h_d1: 0 } do
    wmb_req_cur_sub_h_d1 <= case_expr(wmb_pipe_valid, {
      1 => wl_cur_sub_h,
      0 => wmb_req_cur_sub_h_d1
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pvld_d1: 0 } do
    wmb_rsp_pipe_pvld_d1 <= wmb_rsp_pipe_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pd_d1: 0 } do
    wmb_rsp_pipe_pd_d1 <= case_expr(wmb_rsp_pipe_pvld_d0, {
      1 => wmb_rsp_pipe_pd_d0,
      0 => wmb_rsp_pipe_pd_d1
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pvld_d2: 0 } do
    wmb_rsp_pipe_pvld_d2 <= wmb_rsp_pipe_pvld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pd_d2: 0 } do
    wmb_rsp_pipe_pd_d2 <= case_expr(wmb_rsp_pipe_pvld_d1, {
      1 => wmb_rsp_pipe_pd_d1,
      0 => wmb_rsp_pipe_pd_d2
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pvld_d3: 0 } do
    wmb_rsp_pipe_pvld_d3 <= wmb_rsp_pipe_pvld_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pd_d3: 0 } do
    wmb_rsp_pipe_pd_d3 <= case_expr(wmb_rsp_pipe_pvld_d2, {
      1 => wmb_rsp_pipe_pd_d2,
      0 => wmb_rsp_pipe_pd_d3
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pvld_d4: 0 } do
    wmb_rsp_pipe_pvld_d4 <= wmb_rsp_pipe_pvld_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pd_d4: 0 } do
    wmb_rsp_pipe_pd_d4 <= case_expr(wmb_rsp_pipe_pvld_d3, {
      1 => wmb_rsp_pipe_pd_d3,
      0 => wmb_rsp_pipe_pd_d4
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pvld_d5: 0 } do
    wmb_rsp_pipe_pvld_d5 <= wmb_rsp_pipe_pvld_d4
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pd_d5: 0 } do
    wmb_rsp_pipe_pd_d5 <= case_expr(wmb_rsp_pipe_pvld_d4, {
      1 => wmb_rsp_pipe_pd_d4,
      0 => wmb_rsp_pipe_pd_d5
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pvld_d6: 0 } do
    wmb_rsp_pipe_pvld_d6 <= wmb_rsp_pipe_pvld_d5
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_pipe_pd_d6: 0 } do
    wmb_rsp_pipe_pd_d6 <= case_expr(wmb_rsp_pipe_pvld_d5, {
      1 => wmb_rsp_pipe_pd_d5,
      0 => wmb_rsp_pipe_pd_d6
    }, default: lit(0, width: 31), width: 31)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_bit_remain: 0 } do
    wmb_rsp_bit_remain <= case_expr((layer_st | (wmb_rsp_pipe_pvld & is_compressed_d1)), {
      1 => wmb_rsp_bit_remain_w,
      0 => wmb_rsp_bit_remain
    }, default: lit(0, width: 10), width: 10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_rsp_bit_remain_last: 0 } do
    wmb_rsp_bit_remain_last <= case_expr(wmb_rsp_bit_remain_last_reg_en, {
      1 => wmb_rsp_bit_remain_w,
      0 => wmb_rsp_bit_remain_last
    }, default: lit(0, width: 10), width: 10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_emask: 0 } do
    wt_req_emask <= case_expr(wmb_rsp_pipe_pvld, {
      1 => wmb_rsp_emask,
      0 => wt_req_emask
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_emask_remain: 0 } do
    wmb_emask_remain <= case_expr(wmb_emask_remain_reg_en, {
      1 => wmb_emask_remain_w,
      0 => wmb_emask_remain
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wmb_emask_remain_last: 0 } do
    wmb_emask_remain_last <= case_expr(wmb_emask_remain_last_reg_en, {
      1 => wmb_emask_remain_w,
      0 => wmb_emask_remain_last
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_pipe_valid: 0 } do
    wt_req_pipe_valid <= wmb_rsp_pipe_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_ori_element: 0 } do
    wt_req_ori_element <= case_expr(wmb_rsp_pipe_pvld, {
      1 => wmb_rsp_ori_element,
      0 => wt_req_ori_element
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_stripe_end: 0 } do
    wt_req_stripe_end <= case_expr(wmb_rsp_pipe_pvld, {
      1 => wmb_rsp_stripe_end,
      0 => wt_req_stripe_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_channel_end: 0 } do
    wt_req_channel_end <= case_expr(wmb_rsp_pipe_pvld, {
      1 => wmb_rsp_channel_end,
      0 => wt_req_channel_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_group_end: 0 } do
    wt_req_group_end <= case_expr(wmb_rsp_pipe_pvld, {
      1 => wmb_rsp_group_end,
      0 => wt_req_group_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_rls: 0 } do
    wt_req_rls <= case_expr(wmb_rsp_pipe_pvld, {
      1 => wmb_rsp_rls,
      0 => wt_req_rls
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_wmb_rls_entries: 0 } do
    wt_req_wmb_rls_entries <= case_expr(wmb_rsp_pipe_pvld, {
      1 => wmb_rsp_rls_entries,
      0 => wt_req_wmb_rls_entries
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_cur_sub_h: 0 } do
    wt_req_cur_sub_h <= case_expr(wmb_rsp_pipe_pvld, {
      1 => wmb_rsp_cur_sub_h,
      0 => wt_req_cur_sub_h
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_ori_sft_3: 0 } do
    wt_req_ori_sft_3 <= case_expr(wmb_rsp_pipe_pvld, {
      1 => wmb_rsp_ori_sft_3,
      0 => wt_req_ori_sft_3
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_byte_avl: 0 } do
    wt_byte_avl <= case_expr((layer_st | wt_req_pipe_valid), {
      1 => wt_byte_avl_w,
      0 => wt_byte_avl
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_byte_avl_last: 0 } do
    wt_byte_avl_last <= case_expr(wt_byte_last_reg_en, {
      1 => wt_byte_avl_w,
      0 => wt_byte_avl_last
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_addr: 0 } do
    wt_req_addr <= case_expr(wt_req_addr_reg_en, {
      1 => wt_req_addr_w,
      0 => wt_req_addr
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_addr_last: 0 } do
    wt_req_addr_last <= case_expr(wt_req_addr_last_reg_en, {
      1 => wt_req_addr_w,
      0 => wt_req_addr_last
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rls_cnt_vld: 0 } do
    wt_rls_cnt_vld <= wt_rls_cnt_vld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rls_cnt: 0 } do
    wt_rls_cnt <= case_expr(wt_rls_cnt_reg_en, {
      1 => wt_rls_cnt_w,
      0 => wt_rls_cnt
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2buf_wt_rd_en: 0 } do
    sc2buf_wt_rd_en <= wt_req_valid
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2buf_wt_rd_addr: 0 } do
    sc2buf_wt_rd_addr <= case_expr(wt_req_valid, {
      1 => wt_req_addr_out,
      0 => sc2buf_wt_rd_addr
    }, default: lit(0, width: 14), width: 14)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_pipe_valid_d1: 0 } do
    wt_req_pipe_valid_d1 <= wt_req_pipe_valid
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_stripe_end_d1: 0 } do
    wt_req_stripe_end_d1 <= case_expr(wt_req_pipe_valid, {
      1 => wt_req_stripe_end,
      0 => wt_req_stripe_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_channel_end_d1: 0 } do
    wt_req_channel_end_d1 <= case_expr(wt_req_pipe_valid, {
      1 => wt_req_channel_end,
      0 => wt_req_channel_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_group_end_d1: 0 } do
    wt_req_group_end_d1 <= case_expr(wt_req_pipe_valid, {
      1 => wt_req_group_end,
      0 => wt_req_group_end_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_rls_d1: 0 } do
    wt_req_rls_d1 <= case_expr(wt_req_pipe_valid, {
      1 => wt_req_rls,
      0 => wt_req_rls_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_bytes_d1: 0 } do
    wt_req_bytes_d1 <= case_expr(wt_req_pipe_valid, {
      1 => wt_req_bytes,
      0 => wt_req_bytes_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_mask_d1: 0 } do
    wt_req_mask_d1 <= case_expr((layer_st | wt_req_pipe_valid), {
      1 => wt_req_mask_w,
      0 => wt_req_mask_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_mask_en_d1: 0 } do
    wt_req_mask_en_d1 <= wt_req_mask_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_wmb_rls_entries_d1: 0 } do
    wt_req_wmb_rls_entries_d1 <= case_expr(wt_req_pipe_valid, {
      1 => wt_req_wmb_rls_entries,
      0 => wt_req_wmb_rls_entries_d1
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_req_wt_rls_entries_d1: 0 } do
    wt_req_wt_rls_entries_d1 <= case_expr((wt_req_pipe_valid & wt_req_rls), {
      1 => wt_rls_entries,
      0 => wt_req_wt_rls_entries_d1
    }, default: lit(0, width: 15), width: 15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pvld_d1: 0 } do
    wt_rsp_pipe_pvld_d1 <= wt_rsp_pipe_pvld_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pd_d1: 0 } do
    wt_rsp_pipe_pd_d1 <= case_expr(wt_rsp_pipe_pvld_d0, {
      1 => wt_rsp_pipe_pd_d0,
      0 => wt_rsp_pipe_pd_d1
    }, default: lit(0, width: 36), width: 36)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_en_d1: 0 } do
    wt_rsp_mask_en_d1 <= wt_rsp_mask_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_d1: 0 } do
    wt_rsp_mask_d1 <= case_expr(wt_rsp_mask_en_d0, {
      1 => wt_rsp_mask_d0,
      0 => wt_rsp_mask_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pvld_d2: 0 } do
    wt_rsp_pipe_pvld_d2 <= wt_rsp_pipe_pvld_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pd_d2: 0 } do
    wt_rsp_pipe_pd_d2 <= case_expr(wt_rsp_pipe_pvld_d1, {
      1 => wt_rsp_pipe_pd_d1,
      0 => wt_rsp_pipe_pd_d2
    }, default: lit(0, width: 36), width: 36)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_en_d2: 0 } do
    wt_rsp_mask_en_d2 <= wt_rsp_mask_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_d2: 0 } do
    wt_rsp_mask_d2 <= case_expr(wt_rsp_mask_en_d1, {
      1 => wt_rsp_mask_d1,
      0 => wt_rsp_mask_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pvld_d3: 0 } do
    wt_rsp_pipe_pvld_d3 <= wt_rsp_pipe_pvld_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pd_d3: 0 } do
    wt_rsp_pipe_pd_d3 <= case_expr(wt_rsp_pipe_pvld_d2, {
      1 => wt_rsp_pipe_pd_d2,
      0 => wt_rsp_pipe_pd_d3
    }, default: lit(0, width: 36), width: 36)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_en_d3: 0 } do
    wt_rsp_mask_en_d3 <= wt_rsp_mask_en_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_d3: 0 } do
    wt_rsp_mask_d3 <= case_expr(wt_rsp_mask_en_d2, {
      1 => wt_rsp_mask_d2,
      0 => wt_rsp_mask_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pvld_d4: 0 } do
    wt_rsp_pipe_pvld_d4 <= wt_rsp_pipe_pvld_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pd_d4: 0 } do
    wt_rsp_pipe_pd_d4 <= case_expr(wt_rsp_pipe_pvld_d3, {
      1 => wt_rsp_pipe_pd_d3,
      0 => wt_rsp_pipe_pd_d4
    }, default: lit(0, width: 36), width: 36)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_en_d4: 0 } do
    wt_rsp_mask_en_d4 <= wt_rsp_mask_en_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_d4: 0 } do
    wt_rsp_mask_d4 <= case_expr(wt_rsp_mask_en_d3, {
      1 => wt_rsp_mask_d3,
      0 => wt_rsp_mask_d4
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pvld_d5: 0 } do
    wt_rsp_pipe_pvld_d5 <= wt_rsp_pipe_pvld_d4
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pd_d5: 0 } do
    wt_rsp_pipe_pd_d5 <= case_expr(wt_rsp_pipe_pvld_d4, {
      1 => wt_rsp_pipe_pd_d4,
      0 => wt_rsp_pipe_pd_d5
    }, default: lit(0, width: 36), width: 36)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_en_d5: 0 } do
    wt_rsp_mask_en_d5 <= wt_rsp_mask_en_d4
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_d5: 0 } do
    wt_rsp_mask_d5 <= case_expr(wt_rsp_mask_en_d4, {
      1 => wt_rsp_mask_d4,
      0 => wt_rsp_mask_d5
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pvld_d6: 0 } do
    wt_rsp_pipe_pvld_d6 <= wt_rsp_pipe_pvld_d5
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_pipe_pd_d6: 0 } do
    wt_rsp_pipe_pd_d6 <= case_expr(wt_rsp_pipe_pvld_d5, {
      1 => wt_rsp_pipe_pd_d5,
      0 => wt_rsp_pipe_pd_d6
    }, default: lit(0, width: 36), width: 36)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_en_d6: 0 } do
    wt_rsp_mask_en_d6 <= wt_rsp_mask_en_d5
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_mask_d6: 0 } do
    wt_rsp_mask_d6 <= case_expr(wt_rsp_mask_en_d5, {
      1 => wt_rsp_mask_d5,
      0 => wt_rsp_mask_d6
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_byte_remain: 0 } do
    wt_rsp_byte_remain <= case_expr(wt_rsp_byte_remain_en, {
      1 => wt_rsp_byte_remain_w,
      0 => wt_rsp_byte_remain
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_byte_remain_last: 0 } do
    wt_rsp_byte_remain_last <= case_expr(wt_rsp_byte_remain_last_en, {
      1 => wt_rsp_byte_remain_w,
      0 => wt_rsp_byte_remain_last
    }, default: lit(0, width: 7), width: 7)
  end

  sequential clock: :nvdla_core_clk do
    wt_data_remain <= case_expr(wt_data_remain_reg_en, {
      1 => wt_data_remain_w,
      0 => wt_data_remain
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    wt_data_remain_last <= case_expr(wt_data_remain_last_reg_en, {
      1 => wt_data_remain_w,
      0 => wt_data_remain_last
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dec_input_data: 0 } do
    dec_input_data <= case_expr(wt_rsp_pipe_pvld, {
      1 => wt_rsp_data,
      0 => dec_input_data
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_last_stripe_end: 1 } do
    wt_rsp_last_stripe_end <= case_expr(wt_rsp_pipe_pvld, {
      1 => wt_rsp_stripe_end,
      0 => wt_rsp_last_stripe_end
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wt_rsp_sel_d1: 1 } do
    wt_rsp_sel_d1 <= case_expr(wt_rsp_pipe_pvld, {
      1 => wt_rsp_sel_w,
      0 => wt_rsp_sel_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dec_input_pipe_valid: 0 } do
    dec_input_pipe_valid <= wt_rsp_pipe_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dec_input_mask: 0 } do
    dec_input_mask <= case_expr(wt_rsp_mask_en, {
      1 => wt_rsp_mask_d1_w,
      0 => dec_input_mask
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dec_input_mask_en: 0 } do
    dec_input_mask_en <= wt_rsp_mask_en.replicate(10)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_wt_a_pvld: 0 } do
    sc2mac_wt_a_pvld <= sc2mac_wt_a_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_wt_b_pvld: 0 } do
    sc2mac_wt_b_pvld <= sc2mac_wt_b_pvld_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_wt_a_mask: 0 } do
    sc2mac_wt_a_mask <= case_expr((sc2mac_wt_a_pvld_w | sc2mac_wt_a_pvld), {
      1 => sc2mac_out_a_mask,
      0 => sc2mac_wt_a_mask
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_wt_b_mask: 0 } do
    sc2mac_wt_b_mask <= case_expr((sc2mac_wt_b_pvld_w | sc2mac_wt_b_pvld), {
      1 => sc2mac_out_b_mask,
      0 => sc2mac_wt_b_mask
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_wt_a_sel: 0 } do
    sc2mac_wt_a_sel <= case_expr((sc2mac_wt_a_pvld_w | sc2mac_wt_a_pvld), {
      1 => sc2mac_out_a_sel_w,
      0 => sc2mac_wt_a_sel
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sc2mac_wt_b_sel: 0 } do
    sc2mac_wt_b_sel <= case_expr((sc2mac_wt_b_pvld_w | sc2mac_wt_b_pvld), {
      1 => sc2mac_out_b_sel_w,
      0 => sc2mac_wt_b_sel
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_a_data0 <= case_expr(sc2mac_out_a_mask[0], {
      1 => sc2mac_out_data0,
      0 => sc2mac_wt_a_data0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_a_data1 <= case_expr(sc2mac_out_a_mask[1], {
      1 => sc2mac_out_data1,
      0 => sc2mac_wt_a_data1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_a_data2 <= case_expr(sc2mac_out_a_mask[2], {
      1 => sc2mac_out_data2,
      0 => sc2mac_wt_a_data2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_a_data3 <= case_expr(sc2mac_out_a_mask[3], {
      1 => sc2mac_out_data3,
      0 => sc2mac_wt_a_data3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_a_data4 <= case_expr(sc2mac_out_a_mask[4], {
      1 => sc2mac_out_data4,
      0 => sc2mac_wt_a_data4
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_a_data5 <= case_expr(sc2mac_out_a_mask[5], {
      1 => sc2mac_out_data5,
      0 => sc2mac_wt_a_data5
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_a_data6 <= case_expr(sc2mac_out_a_mask[6], {
      1 => sc2mac_out_data6,
      0 => sc2mac_wt_a_data6
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_a_data7 <= case_expr(sc2mac_out_a_mask[7], {
      1 => sc2mac_out_data7,
      0 => sc2mac_wt_a_data7
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_b_data0 <= case_expr(sc2mac_out_b_mask[0], {
      1 => sc2mac_out_data0,
      0 => sc2mac_wt_b_data0
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_b_data1 <= case_expr(sc2mac_out_b_mask[1], {
      1 => sc2mac_out_data1,
      0 => sc2mac_wt_b_data1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_b_data2 <= case_expr(sc2mac_out_b_mask[2], {
      1 => sc2mac_out_data2,
      0 => sc2mac_wt_b_data2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_b_data3 <= case_expr(sc2mac_out_b_mask[3], {
      1 => sc2mac_out_data3,
      0 => sc2mac_wt_b_data3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_b_data4 <= case_expr(sc2mac_out_b_mask[4], {
      1 => sc2mac_out_data4,
      0 => sc2mac_wt_b_data4
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_b_data5 <= case_expr(sc2mac_out_b_mask[5], {
      1 => sc2mac_out_data5,
      0 => sc2mac_wt_b_data5
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_b_data6 <= case_expr(sc2mac_out_b_mask[6], {
      1 => sc2mac_out_data6,
      0 => sc2mac_wt_b_data6
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    sc2mac_wt_b_data7 <= case_expr(sc2mac_out_b_mask[7], {
      1 => sc2mac_out_data7,
      0 => sc2mac_wt_b_data7
    }, default: lit(0, width: 8), width: 8)
  end

  behavior do
    sc2buf_wmb_rd_valid <= lit(0, width: 1)
    sc2buf_wmb_rd_data <= lit(0, width: 64)
    is_sg_idle <= (sc_state.resize(32) == lit(0, width: 32))
    is_sg_pending <= (sc_state.resize(32) == lit(1, width: 32))
    is_sg_running <= (sc_state.resize(32) == lit(2, width: 32))
    is_sg_done <= (sc_state.resize(32) == lit(3, width: 32))
    addr_init <= (is_sg_running & (~is_sg_running_d1))
    layer_st <= (reg2dp_op_en & is_sg_idle)
    data_bank_w <= (reg2dp_data_bank.resize(6) + lit(1, width: 6)).resize(6)[4..0]
    mon_data_bank_w <= (reg2dp_data_bank.resize(6) + lit(1, width: 6)).resize(6)[5]
    weight_bank_w <= (reg2dp_weight_bank.resize(6) + lit(1, width: 6)).resize(6)[4..0]
    mon_weight_bank_w <= (reg2dp_weight_bank.resize(6) + lit(1, width: 6)).resize(6)[5]
    is_compressed <= (reg2dp_weight_format == lit(1, width: 1))
    mon_sub_h_total_w <= (lit(9, width: 6) << reg2dp_y_extension)[2..0]
    sub_h_total_w <= (lit(9, width: 6) << reg2dp_y_extension)[5..3]
    last_wmb_entries_w <= mux(is_compressed_d1, reg2dp_wmb_bytes[11..3], lit(0, width: 9))
    cbuf_reset <= sc2cdma_wt_pending_req
    wt_entry_avl_add <= mux(cdma2sc_wt_updt, cdma2sc_wt_entries, lit(0, width: 15))
    wt_entry_avl_sub <= mux(wt_rls, wt_rls_wt_entries, lit(0, width: 15))
    _wt_entry_avl_w_1 = ((wt_entry_avl.resize(16) + wt_entry_avl_add.resize(16)).resize(16) - wt_entry_avl_sub.resize(16))
    wt_entry_avl_w <= mux(cbuf_reset, lit(0, width: 16), _wt_entry_avl_w_1)[14..0]
    mon_wt_entry_avl_w <= mux(cbuf_reset, lit(0, width: 16), _wt_entry_avl_w_1)[15]
    wmb_entry_avl_add <= mux(cdma2sc_wt_updt, cdma2sc_wmb_entries, lit(0, width: 9))
    wmb_entry_avl_sub <= mux(wt_rls, wt_rls_wmb_entries, lit(0, width: 9))
    _wmb_entry_avl_w_2 = ((wmb_entry_avl.resize(10) + wmb_entry_avl_add.resize(10)).resize(10) - wmb_entry_avl_sub.resize(10))
    wmb_entry_avl_w <= mux(cbuf_reset, lit(0, width: 10), _wmb_entry_avl_w_2)[8..0]
    mon_wmb_entry_avl_w <= mux(cbuf_reset, lit(0, width: 10), _wmb_entry_avl_w_2)[9]
    wt_entry_st_inc <= (wt_entry_st.resize(16) + wt_rls_wt_entries.resize(16)).resize(16)[14..0]
    mon_wt_entry_st_inc <= (wt_entry_st.resize(16) + wt_rls_wt_entries.resize(16)).resize(16)[15]
    wt_entry_st_inc_wrap <= (wt_entry_st_inc.resize(16) - cat(weight_bank, lit(0, width: 1).replicate(9)).resize(16))[14..0]
    mon_wt_entry_st_inc_wrap <= (wt_entry_st_inc.resize(16) - cat(weight_bank, lit(0, width: 1).replicate(9)).resize(16))[15]
    is_wt_entry_st_wrap <= wt_entry_st_inc.uge(cat(lit(0, width: 1), weight_bank, lit(0, width: 1).replicate(9)))
    wt_entry_st_w <= mux(cbuf_reset, lit(0, width: 15), mux((~wt_rls), wt_entry_st, mux(is_wt_entry_st_wrap, wt_entry_st_inc_wrap, wt_entry_st_inc)))
    wt_entry_end_inc <= (wt_entry_end.resize(16) + cdma2sc_wt_entries.resize(16)).resize(16)[14..0]
    mon_wt_entry_end_inc <= (wt_entry_end.resize(16) + cdma2sc_wt_entries.resize(16)).resize(16)[15]
    wt_entry_end_inc_wrap <= (wt_entry_end_inc.resize(16) - cat(weight_bank, lit(0, width: 1).replicate(9)).resize(16))[14..0]
    mon_wt_entry_end_inc_wrap <= (wt_entry_end_inc.resize(16) - cat(weight_bank, lit(0, width: 1).replicate(9)).resize(16))[15]
    is_wt_entry_end_wrap <= wt_entry_end_inc.uge(cat(lit(0, width: 1), weight_bank, lit(0, width: 1).replicate(9)))
    wt_entry_end_w <= mux(cbuf_reset, lit(0, width: 15), mux(is_wt_entry_end_wrap, wt_entry_end_inc_wrap, wt_entry_end_inc))
    wmb_entry_st_inc <= (wmb_entry_st.resize(10) + wt_rls_wmb_entries.resize(10)).resize(10)[8..0]
    mon_wmb_entry_st_inc <= (wmb_entry_st.resize(10) + wt_rls_wmb_entries.resize(10)).resize(10)[9]
    wmb_entry_st_w <= mux(cbuf_reset, lit(0, width: 9), mux((~wt_rls), wmb_entry_st, wmb_entry_st_inc))
    wmb_entry_end_inc <= (wmb_entry_end.resize(10) + cdma2sc_wmb_entries.resize(10)).resize(10)[8..0]
    mon_wmb_entry_end_inc <= (wmb_entry_end.resize(10) + cdma2sc_wmb_entries.resize(10)).resize(10)[9]
    wmb_entry_end_w <= mux(cbuf_reset, lit(0, width: 9), wmb_entry_end_inc)
    sub_rls <= (wt_rsp_pipe_pvld & wt_rsp_rls)
    sub_rls_wt_entries <= wt_rsp_wt_rls_entries
    sub_rls_wmb_entries <= wt_rsp_wmb_rls_entries
    reuse_rls <= sg2wl_reuse_rls
    wt_rls <= (reuse_rls | sub_rls)
    wt_rls_wt_entries <= mux(reuse_rls, last_weight_entries, sub_rls_wt_entries)
    wt_rls_wmb_entries <= mux(reuse_rls, last_wmb_entries, sub_rls_wmb_entries)
    wt_rls_updt <= wt_rls
    sc2cdma_wt_kernels <= lit(0, width: 14)
    wl_in_pvld_d0 <= sg2wl_pvld
    wl_in_pd_d0 <= sg2wl_pd
    wl_in_pvld <= wl_in_pvld_d1
    wl_in_pd <= wl_in_pd_d1
    wl_pvld <= wl_in_pvld
    wl_pd <= wl_in_pd
    wl_weight_size <= wl_pd[6..0]
    wl_kernel_size <= wl_pd[12..7]
    wl_cur_sub_h <= wl_pd[14..13]
    wl_channel_end <= wl_pd[15]
    wl_group_end <= wl_pd[16]
    wl_wt_release <= wl_pd[17]
    stripe_cnt_inc <= (stripe_cnt.resize(6) + lit(1, width: 6)).resize(6)[4..0]
    mon_stripe_cnt_inc <= (stripe_cnt.resize(6) + lit(1, width: 6)).resize(6)[5]
    stripe_cnt_w <= mux(layer_st, lit(0, width: 5), mux(is_stripe_end, lit(0, width: 5), stripe_cnt_inc))
    stripe_length <= wl_kernel_size[4..0]
    mon_stripe_length <= wl_kernel_size[5]
    is_stripe_end <= (stripe_cnt_inc == stripe_length)
    stripe_cnt_reg_en <= (layer_st | wmb_pipe_valid)
    wmb_pipe_valid <= mux(wl_pvld, lit(1, width: 1), mux((~reduce_or(stripe_cnt)), lit(0, width: 1), wmb_pipe_valid_d1))
    wmb_element_avl_add <= mux((~wmb_req_valid), lit(0, width: 11), lit(64, width: 11))
    wmb_element_avl_sub <= mux(wmb_pipe_valid, wmb_req_element, lit(0, width: 8))
    _wmb_element_avl_inc_3 = ((wmb_element_avl.resize(12) + wmb_element_avl_add.resize(12)).resize(12) - wmb_element_avl_sub.resize(12))
    wmb_element_avl_inc <= _wmb_element_avl_inc_3[10..0]
    mon_wmb_element_avl_inc <= _wmb_element_avl_inc_3[11]
    _wmb_element_avl_w_4 = mux(((is_stripe_end & (~wl_group_end)) & wl_channel_end), wmb_element_avl_last, wmb_element_avl_inc)
    wmb_element_avl_w <= mux(layer_st, lit(0, width: 11), _wmb_element_avl_w_4)
    wmb_req_ori_element <= wl_weight_size
    wmb_req_cycle_element <= cat(lit(0, width: 1), wl_weight_size)
    _wmb_req_element_5 = (cat(wmb_req_cycle_element[6..0], lit(0, width: 1)).resize(9) + wmb_req_cycle_element.resize(9)).resize(9)
    _wmb_req_element_6 = case_expr(wl_cur_sub_h, {
      0 => cat(lit(0, width: 1), wmb_req_cycle_element),
      1 => cat(lit(0, width: 1), wmb_req_cycle_element[6..0], lit(0, width: 1)),
      2 => _wmb_req_element_5
    }, default: cat(lit(0, width: 1), wmb_req_cycle_element[5..0], lit(0, width: 2)), width: 9)
    wmb_req_element <= _wmb_req_element_6[7..0]
    mon_wmb_req_element <= _wmb_req_element_6[8]
    wmb_req_valid <= ((wmb_pipe_valid & is_compressed_d1) & (wmb_element_avl < cat(lit(0, width: 1).replicate(3), wmb_req_element)))
    wmb_element_avl_reg_en <= (layer_st | (wmb_pipe_valid & is_compressed_d1))
    wmb_element_avl_last_reg_en <= (layer_st | (((wmb_pipe_valid & is_compressed_d1) & is_stripe_end) & wl_group_end))
    wmb_req_addr_inc <= (wmb_req_addr.resize(15) + lit(1, width: 15)).resize(15)[13..0]
    mon_wmb_req_addr_inc <= (wmb_req_addr.resize(15) + lit(1, width: 15)).resize(15)[14]
    _wmb_req_addr_w_7 = mux(((is_stripe_end & wl_channel_end) & (~wl_group_end)), wmb_req_addr_last, mux(wmb_req_valid, wmb_req_addr_inc, wmb_req_addr))
    wmb_req_addr_w <= mux(addr_init, cat(lit(0, width: 1).replicate(5), wmb_entry_st_w), _wmb_req_addr_w_7)
    wmb_req_addr_reg_en <= (is_compressed_d1 & ((addr_init | wmb_req_valid) | ((wmb_pipe_valid & is_stripe_end) & wl_channel_end)))
    wmb_req_addr_last_reg_en <= (is_compressed_d1 & (addr_init | ((wmb_pipe_valid & is_stripe_end) & wl_group_end)))
    wmb_rls_cnt_vld_w <= mux((layer_st | (wl_group_end & is_stripe_end)), lit(0, width: 1), mux((wl_channel_end & is_stripe_end), lit(1, width: 1), wmb_rls_cnt_vld))
    wmb_rls_cnt_inc <= (wmb_rls_cnt.resize(10) + lit(1, width: 10)).resize(10)[8..0]
    mon_wmb_rls_cnt_inc <= (wmb_rls_cnt.resize(10) + lit(1, width: 10)).resize(10)[9]
    wmb_rls_cnt_w <= mux(layer_st, lit(0, width: 9), mux((is_stripe_end & wl_group_end), lit(0, width: 9), wmb_rls_cnt_inc))
    wmb_rls_cnt_reg_en <= ((layer_st | (((is_compressed_d1 & wmb_pipe_valid) & is_stripe_end) & wl_group_end)) | ((is_compressed_d1 & wmb_req_valid) & (~wmb_rls_cnt_vld)))
    wmb_rls_entries <= mux((wmb_rls_cnt_vld | (~wmb_req_valid)), wmb_rls_cnt, wmb_rls_cnt_inc)
    wmb_req_pipe_pvld <= wmb_pipe_valid_d1
    wmb_req_d1_stripe_end <= wmb_req_stripe_end_d1
    wmb_req_d1_channel_end <= wmb_req_channel_end_d1
    wmb_req_d1_group_end <= wmb_req_group_end_d1
    wmb_req_d1_rls <= wmb_req_rls_d1
    wmb_req_d1_cur_sub_h <= wmb_req_cur_sub_h_d1
    wmb_req_d1_element <= wmb_req_element_d1
    wmb_req_d1_ori_element <= wmb_req_ori_element_d1
    wmb_req_d1_rls_entries <= wmb_req_rls_entries_d1
    wmb_rsp_pipe_pvld_d0 <= wmb_req_pipe_pvld
    wmb_rsp_pipe_pd_d0 <= wmb_req_pipe_pd
    wmb_rsp_pipe_pvld <= wmb_rsp_pipe_pvld_d6
    wmb_rsp_pipe_pd <= wmb_rsp_pipe_pd_d6
    wmb_rsp_ori_element <= wmb_rsp_pipe_pd[6..0]
    wmb_rsp_element <= wmb_rsp_pipe_pd[14..7]
    wmb_rsp_rls_entries <= wmb_rsp_pipe_pd[23..15]
    wmb_rsp_stripe_end <= wmb_rsp_pipe_pd[24]
    wmb_rsp_channel_end <= wmb_rsp_pipe_pd[25]
    wmb_rsp_group_end <= wmb_rsp_pipe_pd[26]
    wmb_rsp_rls <= wmb_rsp_pipe_pd[27]
    wmb_rsp_cur_sub_h <= wmb_rsp_pipe_pd[30..29]
    wmb_rsp_bit_remain_add <= mux(sc2buf_wmb_rd_valid, lit(64, width: 11), lit(0, width: 11))
    wmb_rsp_bit_remain_sub <= mux(wmb_rsp_pipe_pvld, wmb_rsp_element, lit(0, width: 8))
    _wmb_rsp_bit_remain_w_8 = ((wmb_rsp_bit_remain.resize(12) + wmb_rsp_bit_remain_add.resize(12)).resize(12) - wmb_rsp_bit_remain_sub.resize(12))
    _wmb_rsp_bit_remain_w_9 = mux((wmb_rsp_channel_end & (~wmb_rsp_group_end)), cat(lit(0, width: 2), wmb_rsp_bit_remain_last), _wmb_rsp_bit_remain_w_8)
    wmb_rsp_bit_remain_w <= mux(layer_st, lit(0, width: 12), _wmb_rsp_bit_remain_w_9)[9..0]
    mon_wmb_rsp_bit_remain_w <= mux(layer_st, lit(0, width: 12), _wmb_rsp_bit_remain_w_9)[11..10]
    wmb_rsp_bit_remain_last_reg_en <= (layer_st | ((wmb_rsp_pipe_pvld & wmb_rsp_group_end) & is_compressed_d1))
    wmb_emask_rd_ls <= mux((~sc2buf_wmb_rd_valid), lit(0, width: 8), (sc2buf_wmb_rd_data[7..0] << wmb_rsp_bit_remain[6..0]))
    wmb_rsp_emask_in <= ((wmb_emask_rd_ls | wmb_emask_remain[7..0]) | (~is_compressed_d1).replicate(8))
    wmb_rsp_vld_s <= (~(lit(255, width: 8) << wmb_rsp_element))
    wmb_rsp_emask <= (wmb_rsp_emask_in & wmb_rsp_vld_s)
    wmb_shift_remain <= (wmb_rsp_element.resize(9) - wmb_rsp_bit_remain[6..0].resize(9))[7..0]
    mon_wmb_shift_remain <= (wmb_rsp_element.resize(9) - wmb_rsp_bit_remain[6..0].resize(9))[8]
    wmb_emask_rd_rs <= (sc2buf_wmb_rd_data >> wmb_shift_remain)
    wmb_emask_remain_rs <= (wmb_emask_remain >> wmb_rsp_element)
    _wmb_emask_remain_w_10 = mux((wmb_rsp_channel_end & (~wmb_rsp_group_end)), wmb_emask_remain_last, mux(sc2buf_wmb_rd_valid, wmb_emask_rd_rs, wmb_emask_remain_rs))
    wmb_emask_remain_w <= mux(layer_st, lit(0, width: 64), _wmb_emask_remain_w_10)
    wmb_emask_remain_reg_en <= (layer_st | (wmb_rsp_pipe_pvld & is_compressed_d1))
    wmb_emask_remain_last_reg_en <= (layer_st | ((wmb_rsp_pipe_pvld & wmb_rsp_group_end) & is_compressed_d1))
    wmb_rsp_ori_sft_3 <= (cat(wmb_rsp_ori_element[4..0], lit(0, width: 1)).resize(7) + wmb_rsp_ori_element[4..0].resize(7)).resize(7)
    wt_req_bmask <= wt_req_emask
    _wt_req_bytes_11 = ((wt_req_bmask[0].resize(8) + wt_req_bmask[1].resize(8)).resize(8) + wt_req_bmask[2].resize(8)).resize(8)
    _wt_req_bytes_12 = ((_wt_req_bytes_11 + wt_req_bmask[3].resize(8)).resize(8) + wt_req_bmask[4].resize(8)).resize(8)
    _wt_req_bytes_13 = ((_wt_req_bytes_12 + wt_req_bmask[5].resize(8)).resize(8) + wt_req_bmask[6].resize(8)).resize(8)
    wt_req_bytes <= ((_wt_req_bytes_13 + wt_req_bmask[7].resize(8)).resize(8) + lit(0, width: 8)).resize(8)
    wt_req_vld_bit <= (~(lit(255, width: 8) << wt_req_ori_element))
    sub_h_mask_1 <= mux(wt_req_cur_sub_h.uge(lit(1, width: 2)), lit(255, width: 8), lit(0, width: 8))
    sub_h_mask_2 <= mux(wt_req_cur_sub_h.uge(lit(2, width: 2)), lit(255, width: 8), lit(0, width: 8))
    sub_h_mask_3 <= mux((wt_req_cur_sub_h == lit(3, width: 2)), lit(255, width: 8), lit(0, width: 8))
    wt_req_ori_sft_1 <= wt_req_ori_element
    wt_req_ori_sft_2 <= cat(wt_req_ori_element[5..0], lit(0, width: 1))
    wt_req_emask_p0 <= (wt_req_emask & wt_req_vld_bit)
    wt_req_emask_p1 <= (((wt_req_emask >> wt_req_ori_sft_1) & wt_req_vld_bit) & sub_h_mask_1)
    wt_req_emask_p2 <= (((wt_req_emask >> wt_req_ori_sft_2) & wt_req_vld_bit) & sub_h_mask_2)
    wt_req_emask_p3 <= (((wt_req_emask >> wt_req_ori_sft_3) & wt_req_vld_bit) & sub_h_mask_3)
    _wt_req_mask_w_14 = case_expr(sub_h_total, {
      1 => wt_req_emask_p0,
      2 => cat(wt_req_emask_p1[3..0], wt_req_emask_p0[3..0])
    }, default: cat(wt_req_emask_p3[1..0], wt_req_emask_p2[1..0], wt_req_emask_p1[1..0], wt_req_emask_p0[1..0]), width: 8)
    wt_req_mask_w <= mux(layer_st, lit(0, width: 8), _wt_req_mask_w_14)
    wt_req_mask_en <= (wt_req_pipe_valid & (wt_req_mask_w != wt_req_mask_d1))
    wt_req_valid <= (wt_req_pipe_valid & (wt_byte_avl < wt_req_bytes))
    wt_byte_avl_add <= mux((~wt_req_valid), lit(0, width: 8), lit(8, width: 8))
    wt_byte_avl_sub <= wt_req_bytes
    wt_byte_avl_inc <= ((wt_byte_avl.resize(9) + wt_byte_avl_add.resize(9)).resize(9) - wt_byte_avl_sub.resize(9))[7..0]
    mon_wt_byte_avl_inc <= ((wt_byte_avl.resize(9) + wt_byte_avl_add.resize(9)).resize(9) - wt_byte_avl_sub.resize(9))[8]
    wt_byte_avl_w <= mux(layer_st, lit(0, width: 8), mux(((~wt_req_group_end) & wt_req_channel_end), wt_byte_avl_last, wt_byte_avl_inc))
    wt_byte_last_reg_en <= (layer_st | ((wt_req_pipe_valid & wt_req_stripe_end) & wt_req_group_end))
    wt_req_addr_inc <= (wt_req_addr.resize(15) + lit(1, width: 15)).resize(15)[13..0]
    mon_wt_req_addr_inc <= (wt_req_addr.resize(15) + lit(1, width: 15)).resize(15)[14]
    is_wr_req_addr_wrap <= (wt_req_addr_inc == cat(weight_bank, lit(0, width: 1).replicate(9)))
    wt_req_addr_inc_wrap <= mux(is_wr_req_addr_wrap, lit(0, width: 14), wt_req_addr_inc)
    _wt_req_addr_w_15 = mux((wt_req_channel_end & (~wt_req_group_end)), wt_req_addr_last, mux(wt_req_valid, wt_req_addr_inc_wrap, wt_req_addr))
    wt_req_addr_w <= mux(addr_init, wt_entry_st_w[13..0], _wt_req_addr_w_15)
    wt_req_addr_reg_en <= ((addr_init | wt_req_valid) | (wt_req_pipe_valid & wt_req_channel_end))
    wt_req_addr_last_reg_en <= (addr_init | ((wt_req_pipe_valid & wt_req_pipe_valid) & wt_req_group_end))
    wt_req_addr_out <= (wt_req_addr.resize(15) + cat(data_bank, lit(0, width: 1).replicate(9)).resize(15)).resize(15)[13..0]
    mon_wt_req_addr_out <= (wt_req_addr.resize(15) + cat(data_bank, lit(0, width: 1).replicate(9)).resize(15)).resize(15)[14]
    wt_rls_cnt_vld_w <= mux((layer_st | wt_req_group_end), lit(0, width: 1), mux(wt_req_channel_end, lit(1, width: 1), wt_rls_cnt_vld))
    wt_rls_cnt_inc <= (wt_rls_cnt.resize(16) + lit(1, width: 16)).resize(16)[14..0]
    mon_wt_rls_cnt_inc <= (wt_rls_cnt.resize(16) + lit(1, width: 16)).resize(16)[15]
    wt_rls_cnt_w <= mux(layer_st, lit(0, width: 15), mux(wt_req_group_end, lit(0, width: 15), wt_rls_cnt_inc))
    wt_rls_cnt_reg_en <= ((layer_st | (wt_req_pipe_valid & wt_req_group_end)) | ((~wt_rls_cnt_vld) & wt_req_valid))
    wt_rls_entries <= mux((wt_rls_cnt_vld | (~wt_req_valid)), wt_rls_cnt, wt_rls_cnt_inc)
    wt_req_pipe_pvld <= wt_req_pipe_valid_d1
    wt_req_d1_stripe_end <= wt_req_stripe_end_d1
    wt_req_d1_channel_end <= wt_req_channel_end_d1
    wt_req_d1_group_end <= wt_req_group_end_d1
    wt_req_d1_rls <= wt_req_rls_d1
    wt_req_d1_bytes <= wt_req_bytes_d1
    wt_req_d1_wmb_rls_entries <= wt_req_wmb_rls_entries_d1
    wt_req_d1_wt_rls_entries <= wt_req_wt_rls_entries_d1
    wt_rsp_pipe_pvld_d0 <= wt_req_pipe_pvld
    wt_rsp_pipe_pd_d0 <= wt_req_pipe_pd
    wt_rsp_mask_en_d0 <= wt_req_mask_en_d1
    wt_rsp_mask_d0 <= wt_req_mask_d1
    wt_rsp_pipe_pvld <= wt_rsp_pipe_pvld_d6
    wt_rsp_pipe_pd <= wt_rsp_pipe_pd_d6
    wt_rsp_mask_en <= wt_rsp_mask_en_d6
    wt_rsp_mask <= wt_rsp_mask_d6
    wt_rsp_bytes <= wt_rsp_pipe_pd[7..0]
    wt_rsp_wmb_rls_entries <= wt_rsp_pipe_pd[16..8]
    wt_rsp_wt_rls_entries <= wt_rsp_pipe_pd[31..17]
    wt_rsp_stripe_end <= wt_rsp_pipe_pd[32]
    wt_rsp_channel_end <= wt_rsp_pipe_pd[33]
    wt_rsp_group_end <= wt_rsp_pipe_pd[34]
    wt_rsp_rls <= wt_rsp_pipe_pd[35]
    wt_rsp_mask_d1_w <= wt_rsp_mask
    wt_rsp_byte_remain_add <= mux(sc2buf_wt_rd_valid, lit(8, width: 8), lit(0, width: 8))
    _wt_rsp_byte_remain_w_16 = ((wt_rsp_byte_remain.resize(9) + wt_rsp_byte_remain_add.resize(9)).resize(9) - wt_rsp_bytes.resize(9))
    _wt_rsp_byte_remain_w_17 = mux((wt_rsp_channel_end & (~wt_rsp_group_end)), cat(lit(0, width: 2), wt_rsp_byte_remain_last), _wt_rsp_byte_remain_w_16)
    wt_rsp_byte_remain_w <= mux(layer_st, lit(0, width: 9), _wt_rsp_byte_remain_w_17)[6..0]
    mon_wt_rsp_byte_remain_w <= mux(layer_st, lit(0, width: 9), _wt_rsp_byte_remain_w_17)[8..7]
    wt_rsp_byte_remain_en <= (layer_st | wt_rsp_pipe_pvld)
    wt_rsp_byte_remain_last_en <= (layer_st | (wt_rsp_pipe_pvld & wt_rsp_group_end))
    wt_shift_remain <= (wt_rsp_bytes.resize(9) - wt_rsp_byte_remain.resize(9))[7..0]
    mon_wt_shift_remain <= (wt_rsp_bytes.resize(9) - wt_rsp_byte_remain.resize(9))[8]
    wt_data_input_rs <= (sc2buf_wt_rd_data >> cat(wt_shift_remain, lit(0, width: 3)))
    wt_data_remain_masked <= mux((~reduce_or(wt_rsp_byte_remain)), lit(0, width: 64), wt_data_remain)
    wt_data_remain_rs <= (wt_data_remain >> cat(wt_rsp_bytes, lit(0, width: 3)))
    _wt_data_remain_w_18 = mux(((wt_rsp_channel_end & (~wt_rsp_group_end)) & reduce_or(wt_rsp_byte_remain_last)), wt_data_remain_last, mux(sc2buf_wt_rd_valid, wt_data_input_rs, wt_data_remain_rs))
    wt_data_remain_w <= mux(layer_st, lit(0, width: 64), _wt_data_remain_w_18)
    wt_data_remain_reg_en <= (layer_st | (wt_rsp_pipe_pvld & reduce_or(wt_rsp_byte_remain_w)))
    wt_data_remain_last_reg_en <= (layer_st | ((wt_rsp_pipe_pvld & wt_rsp_group_end) & reduce_or(wt_rsp_byte_remain_w)))
    wt_data_input_ls <= (sc2buf_wt_rd_data << cat(wt_rsp_byte_remain, lit(0, width: 3)))
    wt_data_input_sft <= mux(sc2buf_wt_rd_valid, wt_data_input_ls, lit(0, width: 64))
    wt_rsp_data <= (wt_data_input_sft | wt_data_remain_masked)
    wt_rsp_sel_w <= mux(wt_rsp_last_stripe_end, lit(1, width: 8), cat(wt_rsp_sel_d1[6..0], wt_rsp_sel_d1[7]))
    dec_input_sel <= wt_rsp_sel_d1
    sc2mac_out_a_sel_w <= (sc2mac_out_pvld.replicate(4) & sc2mac_out_sel[3..0])
    sc2mac_out_b_sel_w <= (sc2mac_out_pvld.replicate(4) & sc2mac_out_sel[7..4])
    sc2mac_wt_a_pvld_w <= reduce_or(sc2mac_out_a_sel_w)
    sc2mac_wt_b_pvld_w <= reduce_or(sc2mac_out_b_sel_w)
    sc2mac_out_a_mask <= (sc2mac_out_mask & sc2mac_wt_a_pvld_w.replicate(8))
    sc2mac_out_b_mask <= (sc2mac_out_mask & sc2mac_wt_b_pvld_w.replicate(8))
    u_dec_is_fp16 <= lit(0, width: 1)
    u_dec_is_int8 <= lit(1, width: 1)
    sc2mac_out_mask <= u_dec_output_mask
    sc2mac_out_sel <= u_dec_output_sel
    wmb_req_pipe_pd <= cat(
      wmb_req_d1_cur_sub_h, lit(0, width: 1), wmb_req_d1_rls, wmb_req_d1_group_end,
      wmb_req_d1_channel_end, wmb_req_d1_stripe_end, wmb_req_d1_rls_entries, wmb_req_d1_element,
      wmb_req_d1_ori_element
    )
    wt_req_pipe_pd <= cat(
      wt_req_d1_rls, wt_req_d1_group_end, wt_req_d1_channel_end, wt_req_d1_stripe_end,
      wt_req_d1_wt_rls_entries, wt_req_d1_wmb_rls_entries, wt_req_d1_bytes
    )
  end
end
