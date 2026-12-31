# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_reg.v:2 (fixed configuration)
class NvNvdlaSdpReg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_reg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :csb2sdp_req_pd, width: 63
  input :csb2sdp_req_pvld
  input :dp2reg_done
  input :dp2reg_lut_hybrid, width: 32
  input :dp2reg_lut_int_data, width: 16
  input :dp2reg_lut_le_hit, width: 32
  input :dp2reg_lut_lo_hit, width: 32
  input :dp2reg_lut_oflow, width: 32
  input :dp2reg_lut_uflow, width: 32
  input :dp2reg_out_saturation, width: 32
  input :dp2reg_status_inf_input_num, width: 32
  input :dp2reg_status_nan_input_num, width: 32
  input :dp2reg_status_nan_output_num, width: 32
  input :dp2reg_status_unequal
  input :dp2reg_wdma_stall, width: 32
  output :csb2sdp_req_prdy
  output :reg2dp_batch_number, width: 5
  output :reg2dp_bcore_slcg_op_en
  output :reg2dp_bn_alu_algo, width: 2
  output :reg2dp_bn_alu_bypass
  output :reg2dp_bn_alu_operand, width: 16
  output :reg2dp_bn_alu_shift_value, width: 6
  output :reg2dp_bn_alu_src
  output :reg2dp_bn_bypass
  output :reg2dp_bn_mul_bypass
  output :reg2dp_bn_mul_operand, width: 16
  output :reg2dp_bn_mul_prelu
  output :reg2dp_bn_mul_shift_value, width: 8
  output :reg2dp_bn_mul_src
  output :reg2dp_bn_relu_bypass
  output :reg2dp_bs_alu_algo, width: 2
  output :reg2dp_bs_alu_bypass
  output :reg2dp_bs_alu_operand, width: 16
  output :reg2dp_bs_alu_shift_value, width: 6
  output :reg2dp_bs_alu_src
  output :reg2dp_bs_bypass
  output :reg2dp_bs_mul_bypass
  output :reg2dp_bs_mul_operand, width: 16
  output :reg2dp_bs_mul_prelu
  output :reg2dp_bs_mul_shift_value, width: 8
  output :reg2dp_bs_mul_src
  output :reg2dp_bs_relu_bypass
  output :reg2dp_channel, width: 13
  output :reg2dp_cvt_offset, width: 32
  output :reg2dp_cvt_scale, width: 16
  output :reg2dp_cvt_shift, width: 6
  output :reg2dp_dst_base_addr_high, width: 32
  output :reg2dp_dst_base_addr_low, width: 32
  output :reg2dp_dst_batch_stride, width: 32
  output :reg2dp_dst_line_stride, width: 32
  output :reg2dp_dst_ram_type
  output :reg2dp_dst_surface_stride, width: 32
  output :reg2dp_ecore_slcg_op_en
  output :reg2dp_ew_alu_algo, width: 2
  output :reg2dp_ew_alu_bypass
  output :reg2dp_ew_alu_cvt_bypass
  output :reg2dp_ew_alu_cvt_offset, width: 32
  output :reg2dp_ew_alu_cvt_scale, width: 16
  output :reg2dp_ew_alu_cvt_truncate, width: 6
  output :reg2dp_ew_alu_operand, width: 32
  output :reg2dp_ew_alu_src
  output :reg2dp_ew_bypass
  output :reg2dp_ew_lut_bypass
  output :reg2dp_ew_mul_bypass
  output :reg2dp_ew_mul_cvt_bypass
  output :reg2dp_ew_mul_cvt_offset, width: 32
  output :reg2dp_ew_mul_cvt_scale, width: 16
  output :reg2dp_ew_mul_cvt_truncate, width: 6
  output :reg2dp_ew_mul_operand, width: 32
  output :reg2dp_ew_mul_prelu
  output :reg2dp_ew_mul_src
  output :reg2dp_ew_truncate, width: 10
  output :reg2dp_flying_mode
  output :reg2dp_height, width: 13
  output :reg2dp_interrupt_ptr
  output :reg2dp_lut_hybrid_priority
  output :reg2dp_lut_int_access_type
  output :reg2dp_lut_int_addr, width: 10
  output :reg2dp_lut_int_data, width: 16
  output :reg2dp_lut_int_data_wr
  output :reg2dp_lut_int_table_id
  output :reg2dp_lut_le_end, width: 32
  output :reg2dp_lut_le_function
  output :reg2dp_lut_le_index_offset, width: 8
  output :reg2dp_lut_le_index_select, width: 8
  output :reg2dp_lut_le_slope_oflow_scale, width: 16
  output :reg2dp_lut_le_slope_oflow_shift, width: 5
  output :reg2dp_lut_le_slope_uflow_scale, width: 16
  output :reg2dp_lut_le_slope_uflow_shift, width: 5
  output :reg2dp_lut_le_start, width: 32
  output :reg2dp_lut_lo_end, width: 32
  output :reg2dp_lut_lo_index_select, width: 8
  output :reg2dp_lut_lo_slope_oflow_scale, width: 16
  output :reg2dp_lut_lo_slope_oflow_shift, width: 5
  output :reg2dp_lut_lo_slope_uflow_scale, width: 16
  output :reg2dp_lut_lo_slope_uflow_shift, width: 5
  output :reg2dp_lut_lo_start, width: 32
  output :reg2dp_lut_oflow_priority
  output :reg2dp_lut_slcg_en
  output :reg2dp_lut_uflow_priority
  output :reg2dp_nan_to_zero
  output :reg2dp_ncore_slcg_op_en
  output :reg2dp_op_en
  output :reg2dp_out_precision, width: 2
  output :reg2dp_output_dst
  output :reg2dp_perf_dma_en
  output :reg2dp_perf_lut_en
  output :reg2dp_perf_nan_inf_count_en
  output :reg2dp_perf_sat_en
  output :reg2dp_proc_precision, width: 2
  output :reg2dp_wdma_slcg_op_en
  output :reg2dp_width, width: 13
  output :reg2dp_winograd
  output :sdp2csb_resp_pd, width: 34
  output :sdp2csb_resp_valid

  wire :bcore_slcg_op_en
  wire :csb_rresp_error
  wire :csb_rresp_pd_w, width: 34
  wire :csb_rresp_rdat, width: 32
  wire :csb_wresp_error
  wire :csb_wresp_pd_w, width: 34
  wire :csb_wresp_rdat, width: 32
  wire :d0_reg_offset, width: 24
  wire :d0_reg_rd_data, width: 32
  wire :d0_reg_wr_data, width: 32
  wire :d0_reg_wr_en
  wire :d1_reg_offset, width: 24
  wire :d1_reg_rd_data, width: 32
  wire :d1_reg_wr_data, width: 32
  wire :d1_reg_wr_en
  wire :dp2reg_consumer_w
  wire :dp2reg_d0_lut_hybrid_w, width: 32
  wire :dp2reg_d0_lut_le_hit_w, width: 32
  wire :dp2reg_d0_lut_lo_hit_w, width: 32
  wire :dp2reg_d0_lut_oflow_w, width: 32
  wire :dp2reg_d0_lut_uflow_w, width: 32
  wire :dp2reg_d0_out_saturation_w, width: 32
  wire :dp2reg_d0_status_inf_input_num_w, width: 32
  wire :dp2reg_d0_status_nan_input_num_w, width: 32
  wire :dp2reg_d0_status_nan_output_num_w, width: 32
  wire :dp2reg_d0_status_unequal_w
  wire :dp2reg_d0_wdma_stall_w, width: 32
  wire :dp2reg_d1_lut_hybrid_w, width: 32
  wire :dp2reg_d1_lut_le_hit_w, width: 32
  wire :dp2reg_d1_lut_lo_hit_w, width: 32
  wire :dp2reg_d1_lut_oflow_w, width: 32
  wire :dp2reg_d1_lut_uflow_w, width: 32
  wire :dp2reg_d1_out_saturation_w, width: 32
  wire :dp2reg_d1_status_inf_input_num_w, width: 32
  wire :dp2reg_d1_status_nan_input_num_w, width: 32
  wire :dp2reg_d1_status_nan_output_num_w, width: 32
  wire :dp2reg_d1_status_unequal_w
  wire :dp2reg_d1_wdma_stall_w, width: 32
  wire :dp2reg_lut_data, width: 16
  wire :ecore_slcg_op_en
  wire :lut_int_data_rd_trigger
  wire :ncore_slcg_op_en
  wire :reg2dp_d0_batch_number, width: 5
  wire :reg2dp_d0_bn_alu_algo, width: 2
  wire :reg2dp_d0_bn_alu_bypass
  wire :reg2dp_d0_bn_alu_operand, width: 16
  wire :reg2dp_d0_bn_alu_shift_value, width: 6
  wire :reg2dp_d0_bn_alu_src
  wire :reg2dp_d0_bn_bypass
  wire :reg2dp_d0_bn_mul_bypass
  wire :reg2dp_d0_bn_mul_operand, width: 16
  wire :reg2dp_d0_bn_mul_prelu
  wire :reg2dp_d0_bn_mul_shift_value, width: 8
  wire :reg2dp_d0_bn_mul_src
  wire :reg2dp_d0_bn_relu_bypass
  wire :reg2dp_d0_bs_alu_algo, width: 2
  wire :reg2dp_d0_bs_alu_bypass
  wire :reg2dp_d0_bs_alu_operand, width: 16
  wire :reg2dp_d0_bs_alu_shift_value, width: 6
  wire :reg2dp_d0_bs_alu_src
  wire :reg2dp_d0_bs_bypass
  wire :reg2dp_d0_bs_mul_bypass
  wire :reg2dp_d0_bs_mul_operand, width: 16
  wire :reg2dp_d0_bs_mul_prelu
  wire :reg2dp_d0_bs_mul_shift_value, width: 8
  wire :reg2dp_d0_bs_mul_src
  wire :reg2dp_d0_bs_relu_bypass
  wire :reg2dp_d0_channel, width: 13
  wire :reg2dp_d0_cvt_offset, width: 32
  wire :reg2dp_d0_cvt_scale, width: 16
  wire :reg2dp_d0_cvt_shift, width: 6
  wire :reg2dp_d0_dst_base_addr_high, width: 32
  wire :reg2dp_d0_dst_base_addr_low, width: 32
  wire :reg2dp_d0_dst_batch_stride, width: 32
  wire :reg2dp_d0_dst_line_stride, width: 32
  wire :reg2dp_d0_dst_ram_type
  wire :reg2dp_d0_dst_surface_stride, width: 32
  wire :reg2dp_d0_ew_alu_algo, width: 2
  wire :reg2dp_d0_ew_alu_bypass
  wire :reg2dp_d0_ew_alu_cvt_bypass
  wire :reg2dp_d0_ew_alu_cvt_offset, width: 32
  wire :reg2dp_d0_ew_alu_cvt_scale, width: 16
  wire :reg2dp_d0_ew_alu_cvt_truncate, width: 6
  wire :reg2dp_d0_ew_alu_operand, width: 32
  wire :reg2dp_d0_ew_alu_src
  wire :reg2dp_d0_ew_bypass
  wire :reg2dp_d0_ew_lut_bypass
  wire :reg2dp_d0_ew_mul_bypass
  wire :reg2dp_d0_ew_mul_cvt_bypass
  wire :reg2dp_d0_ew_mul_cvt_offset, width: 32
  wire :reg2dp_d0_ew_mul_cvt_scale, width: 16
  wire :reg2dp_d0_ew_mul_cvt_truncate, width: 6
  wire :reg2dp_d0_ew_mul_operand, width: 32
  wire :reg2dp_d0_ew_mul_prelu
  wire :reg2dp_d0_ew_mul_src
  wire :reg2dp_d0_ew_truncate, width: 10
  wire :reg2dp_d0_flying_mode
  wire :reg2dp_d0_height, width: 13
  wire :reg2dp_d0_nan_to_zero
  wire :reg2dp_d0_op_en_trigger
  wire :reg2dp_d0_out_precision, width: 2
  wire :reg2dp_d0_output_dst
  wire :reg2dp_d0_perf_dma_en
  wire :reg2dp_d0_perf_lut_en
  wire :reg2dp_d0_perf_nan_inf_count_en
  wire :reg2dp_d0_perf_sat_en
  wire :reg2dp_d0_proc_precision, width: 2
  wire :reg2dp_d0_width, width: 13
  wire :reg2dp_d0_winograd
  wire :reg2dp_d1_batch_number, width: 5
  wire :reg2dp_d1_bn_alu_algo, width: 2
  wire :reg2dp_d1_bn_alu_bypass
  wire :reg2dp_d1_bn_alu_operand, width: 16
  wire :reg2dp_d1_bn_alu_shift_value, width: 6
  wire :reg2dp_d1_bn_alu_src
  wire :reg2dp_d1_bn_bypass
  wire :reg2dp_d1_bn_mul_bypass
  wire :reg2dp_d1_bn_mul_operand, width: 16
  wire :reg2dp_d1_bn_mul_prelu
  wire :reg2dp_d1_bn_mul_shift_value, width: 8
  wire :reg2dp_d1_bn_mul_src
  wire :reg2dp_d1_bn_relu_bypass
  wire :reg2dp_d1_bs_alu_algo, width: 2
  wire :reg2dp_d1_bs_alu_bypass
  wire :reg2dp_d1_bs_alu_operand, width: 16
  wire :reg2dp_d1_bs_alu_shift_value, width: 6
  wire :reg2dp_d1_bs_alu_src
  wire :reg2dp_d1_bs_bypass
  wire :reg2dp_d1_bs_mul_bypass
  wire :reg2dp_d1_bs_mul_operand, width: 16
  wire :reg2dp_d1_bs_mul_prelu
  wire :reg2dp_d1_bs_mul_shift_value, width: 8
  wire :reg2dp_d1_bs_mul_src
  wire :reg2dp_d1_bs_relu_bypass
  wire :reg2dp_d1_channel, width: 13
  wire :reg2dp_d1_cvt_offset, width: 32
  wire :reg2dp_d1_cvt_scale, width: 16
  wire :reg2dp_d1_cvt_shift, width: 6
  wire :reg2dp_d1_dst_base_addr_high, width: 32
  wire :reg2dp_d1_dst_base_addr_low, width: 32
  wire :reg2dp_d1_dst_batch_stride, width: 32
  wire :reg2dp_d1_dst_line_stride, width: 32
  wire :reg2dp_d1_dst_ram_type
  wire :reg2dp_d1_dst_surface_stride, width: 32
  wire :reg2dp_d1_ew_alu_algo, width: 2
  wire :reg2dp_d1_ew_alu_bypass
  wire :reg2dp_d1_ew_alu_cvt_bypass
  wire :reg2dp_d1_ew_alu_cvt_offset, width: 32
  wire :reg2dp_d1_ew_alu_cvt_scale, width: 16
  wire :reg2dp_d1_ew_alu_cvt_truncate, width: 6
  wire :reg2dp_d1_ew_alu_operand, width: 32
  wire :reg2dp_d1_ew_alu_src
  wire :reg2dp_d1_ew_bypass
  wire :reg2dp_d1_ew_lut_bypass
  wire :reg2dp_d1_ew_mul_bypass
  wire :reg2dp_d1_ew_mul_cvt_bypass
  wire :reg2dp_d1_ew_mul_cvt_offset, width: 32
  wire :reg2dp_d1_ew_mul_cvt_scale, width: 16
  wire :reg2dp_d1_ew_mul_cvt_truncate, width: 6
  wire :reg2dp_d1_ew_mul_operand, width: 32
  wire :reg2dp_d1_ew_mul_prelu
  wire :reg2dp_d1_ew_mul_src
  wire :reg2dp_d1_ew_truncate, width: 10
  wire :reg2dp_d1_flying_mode
  wire :reg2dp_d1_height, width: 13
  wire :reg2dp_d1_nan_to_zero
  wire :reg2dp_d1_op_en_trigger
  wire :reg2dp_d1_out_precision, width: 2
  wire :reg2dp_d1_output_dst
  wire :reg2dp_d1_perf_dma_en
  wire :reg2dp_d1_perf_lut_en
  wire :reg2dp_d1_perf_nan_inf_count_en
  wire :reg2dp_d1_perf_sat_en
  wire :reg2dp_d1_proc_precision, width: 2
  wire :reg2dp_d1_width, width: 13
  wire :reg2dp_d1_winograd
  wire :reg2dp_lut_access_type
  wire :reg2dp_lut_addr, width: 10
  wire :reg2dp_lut_addr_trigger
  wire :reg2dp_lut_data_trigger
  wire :reg2dp_lut_table_id
  wire :reg2dp_op_en_reg_w, width: 3
  wire :reg2dp_producer
  wire :reg_offset, width: 24
  wire :reg_rd_data, width: 32
  wire :reg_rd_en
  wire :reg_wr_data, width: 32
  wire :reg_wr_en
  wire :req_addr, width: 22
  wire :req_level, width: 2
  wire :req_nposted
  wire :req_srcpriv
  wire :req_wdat, width: 32
  wire :req_wrbe, width: 4
  wire :req_write
  wire :s_reg_offset, width: 24
  wire :s_reg_rd_data, width: 32
  wire :s_reg_wr_data, width: 32
  wire :s_reg_wr_en
  wire :select_d0
  wire :select_d1
  wire :select_s
  wire :slcg_op_en, width: 4
  wire :slcg_op_en_d0, width: 4
  wire :wdma_slcg_op_en
  wire :dp2reg_consumer
  wire :dp2reg_d0_clr
  wire :dp2reg_d0_lut_hybrid, width: 32
  wire :dp2reg_d0_lut_le_hit, width: 32
  wire :dp2reg_d0_lut_lo_hit, width: 32
  wire :dp2reg_d0_lut_oflow, width: 32
  wire :dp2reg_d0_lut_uflow, width: 32
  wire :dp2reg_d0_out_saturation, width: 32
  wire :dp2reg_d0_reg
  wire :dp2reg_d0_set
  wire :dp2reg_d0_status_inf_input_num, width: 32
  wire :dp2reg_d0_status_nan_input_num, width: 32
  wire :dp2reg_d0_status_nan_output_num, width: 32
  wire :dp2reg_d0_status_unequal
  wire :dp2reg_d0_wdma_stall, width: 32
  wire :dp2reg_d1_clr
  wire :dp2reg_d1_lut_hybrid, width: 32
  wire :dp2reg_d1_lut_le_hit, width: 32
  wire :dp2reg_d1_lut_lo_hit, width: 32
  wire :dp2reg_d1_lut_oflow, width: 32
  wire :dp2reg_d1_lut_uflow, width: 32
  wire :dp2reg_d1_out_saturation, width: 32
  wire :dp2reg_d1_reg
  wire :dp2reg_d1_set
  wire :dp2reg_d1_status_inf_input_num, width: 32
  wire :dp2reg_d1_status_nan_input_num, width: 32
  wire :dp2reg_d1_status_nan_output_num, width: 32
  wire :dp2reg_d1_status_unequal
  wire :dp2reg_d1_wdma_stall, width: 32
  wire :dp2reg_status_0, width: 2
  wire :dp2reg_status_1, width: 2
  wire :lut_int_access_type
  wire :lut_int_addr, width: 10
  wire :lut_int_addr_trigger
  wire :lut_int_data_wr_trigger
  wire :lut_int_table_id
  wire :reg2dp_d0_op_en
  wire :reg2dp_d0_op_en_w
  wire :reg2dp_d1_op_en
  wire :reg2dp_d1_op_en_w
  wire :reg2dp_op_en_ori
  wire :reg2dp_op_en_reg, width: 3
  wire :req_pd, width: 63
  wire :req_pvld
  wire :slcg_op_en_d1, width: 4
  wire :slcg_op_en_d2, width: 4
  wire :slcg_op_en_d3, width: 4
  wire :u_single_reg_reg_rd_data, width: 32
  wire :u_single_reg_reg_offset, width: 12
  wire :u_single_reg_lut_addr, width: 10
  wire :u_single_reg_lut_le_index_offset, width: 8
  wire :u_single_reg_lut_le_index_select, width: 8
  wire :u_single_reg_lut_lo_index_select, width: 8
  wire :u_single_reg_lut_le_end, width: 32
  wire :u_single_reg_lut_le_slope_oflow_scale, width: 16
  wire :u_single_reg_lut_le_slope_uflow_scale, width: 16
  wire :u_single_reg_lut_le_slope_oflow_shift, width: 5
  wire :u_single_reg_lut_le_slope_uflow_shift, width: 5
  wire :u_single_reg_lut_le_start, width: 32
  wire :u_single_reg_lut_lo_end, width: 32
  wire :u_single_reg_lut_lo_slope_oflow_scale, width: 16
  wire :u_single_reg_lut_lo_slope_uflow_scale, width: 16
  wire :u_single_reg_lut_lo_slope_oflow_shift, width: 5
  wire :u_single_reg_lut_lo_slope_uflow_shift, width: 5
  wire :u_single_reg_lut_lo_start, width: 32
  wire :u_dual_reg_d0_reg_rd_data, width: 32
  wire :u_dual_reg_d0_reg_offset, width: 12
  wire :u_dual_reg_d0_cvt_offset, width: 32
  wire :u_dual_reg_d0_cvt_scale, width: 16
  wire :u_dual_reg_d0_cvt_shift, width: 6
  wire :u_dual_reg_d0_channel, width: 13
  wire :u_dual_reg_d0_height, width: 13
  wire :u_dual_reg_d0_width, width: 13
  wire :u_dual_reg_d0_out_precision, width: 2
  wire :u_dual_reg_d0_proc_precision, width: 2
  wire :u_dual_reg_d0_bn_alu_shift_value, width: 6
  wire :u_dual_reg_d0_bn_alu_operand, width: 16
  wire :u_dual_reg_d0_bn_alu_algo, width: 2
  wire :u_dual_reg_d0_bn_mul_shift_value, width: 8
  wire :u_dual_reg_d0_bn_mul_operand, width: 16
  wire :u_dual_reg_d0_bs_alu_shift_value, width: 6
  wire :u_dual_reg_d0_bs_alu_operand, width: 16
  wire :u_dual_reg_d0_bs_alu_algo, width: 2
  wire :u_dual_reg_d0_bs_mul_shift_value, width: 8
  wire :u_dual_reg_d0_bs_mul_operand, width: 16
  wire :u_dual_reg_d0_ew_alu_cvt_offset, width: 32
  wire :u_dual_reg_d0_ew_alu_cvt_scale, width: 16
  wire :u_dual_reg_d0_ew_alu_cvt_truncate, width: 6
  wire :u_dual_reg_d0_ew_alu_operand, width: 32
  wire :u_dual_reg_d0_ew_alu_algo, width: 2
  wire :u_dual_reg_d0_ew_mul_cvt_offset, width: 32
  wire :u_dual_reg_d0_ew_mul_cvt_scale, width: 16
  wire :u_dual_reg_d0_ew_mul_cvt_truncate, width: 6
  wire :u_dual_reg_d0_ew_mul_operand, width: 32
  wire :u_dual_reg_d0_ew_truncate, width: 10
  wire :u_dual_reg_d0_dst_base_addr_high, width: 32
  wire :u_dual_reg_d0_dst_base_addr_low, width: 32
  wire :u_dual_reg_d0_dst_batch_stride, width: 32
  wire :u_dual_reg_d0_dst_line_stride, width: 32
  wire :u_dual_reg_d0_dst_surface_stride, width: 32
  wire :u_dual_reg_d0_batch_number, width: 5
  wire :u_dual_reg_d1_reg_rd_data, width: 32
  wire :u_dual_reg_d1_reg_offset, width: 12
  wire :u_dual_reg_d1_cvt_offset, width: 32
  wire :u_dual_reg_d1_cvt_scale, width: 16
  wire :u_dual_reg_d1_cvt_shift, width: 6
  wire :u_dual_reg_d1_channel, width: 13
  wire :u_dual_reg_d1_height, width: 13
  wire :u_dual_reg_d1_width, width: 13
  wire :u_dual_reg_d1_out_precision, width: 2
  wire :u_dual_reg_d1_proc_precision, width: 2
  wire :u_dual_reg_d1_bn_alu_shift_value, width: 6
  wire :u_dual_reg_d1_bn_alu_operand, width: 16
  wire :u_dual_reg_d1_bn_alu_algo, width: 2
  wire :u_dual_reg_d1_bn_mul_shift_value, width: 8
  wire :u_dual_reg_d1_bn_mul_operand, width: 16
  wire :u_dual_reg_d1_bs_alu_shift_value, width: 6
  wire :u_dual_reg_d1_bs_alu_operand, width: 16
  wire :u_dual_reg_d1_bs_alu_algo, width: 2
  wire :u_dual_reg_d1_bs_mul_shift_value, width: 8
  wire :u_dual_reg_d1_bs_mul_operand, width: 16
  wire :u_dual_reg_d1_ew_alu_cvt_offset, width: 32
  wire :u_dual_reg_d1_ew_alu_cvt_scale, width: 16
  wire :u_dual_reg_d1_ew_alu_cvt_truncate, width: 6
  wire :u_dual_reg_d1_ew_alu_operand, width: 32
  wire :u_dual_reg_d1_ew_alu_algo, width: 2
  wire :u_dual_reg_d1_ew_mul_cvt_offset, width: 32
  wire :u_dual_reg_d1_ew_mul_cvt_scale, width: 16
  wire :u_dual_reg_d1_ew_mul_cvt_truncate, width: 6
  wire :u_dual_reg_d1_ew_mul_operand, width: 32
  wire :u_dual_reg_d1_ew_truncate, width: 10
  wire :u_dual_reg_d1_dst_base_addr_high, width: 32
  wire :u_dual_reg_d1_dst_base_addr_low, width: 32
  wire :u_dual_reg_d1_dst_batch_stride, width: 32
  wire :u_dual_reg_d1_dst_line_stride, width: 32
  wire :u_dual_reg_d1_dst_surface_stride, width: 32
  wire :u_dual_reg_d1_batch_number, width: 5

  instance :u_single_reg, NvNvdlaSdpRegSingle
  port [:u_single_reg, :reg_rd_data] => :u_single_reg_reg_rd_data
  port :u_single_reg_reg_offset => [:u_single_reg, :reg_offset]
  port :s_reg_wr_data => [:u_single_reg, :reg_wr_data]
  port :s_reg_wr_en => [:u_single_reg, :reg_wr_en]
  port :nvdla_core_clk => [:u_single_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_single_reg, :nvdla_core_rstn]
  port [:u_single_reg, :lut_access_type] => :reg2dp_lut_access_type
  port [:u_single_reg, :lut_addr] => :u_single_reg_lut_addr
  port [:u_single_reg, :lut_addr_trigger] => :reg2dp_lut_addr_trigger
  port [:u_single_reg, :lut_table_id] => :reg2dp_lut_table_id
  port [:u_single_reg, :lut_data_trigger] => :reg2dp_lut_data_trigger
  port [:u_single_reg, :lut_hybrid_priority] => :reg2dp_lut_hybrid_priority
  port [:u_single_reg, :lut_le_function] => :reg2dp_lut_le_function
  port [:u_single_reg, :lut_oflow_priority] => :reg2dp_lut_oflow_priority
  port [:u_single_reg, :lut_uflow_priority] => :reg2dp_lut_uflow_priority
  port [:u_single_reg, :lut_le_index_offset] => :u_single_reg_lut_le_index_offset
  port [:u_single_reg, :lut_le_index_select] => :u_single_reg_lut_le_index_select
  port [:u_single_reg, :lut_lo_index_select] => :u_single_reg_lut_lo_index_select
  port [:u_single_reg, :lut_le_end] => :u_single_reg_lut_le_end
  port [:u_single_reg, :lut_le_slope_oflow_scale] => :u_single_reg_lut_le_slope_oflow_scale
  port [:u_single_reg, :lut_le_slope_uflow_scale] => :u_single_reg_lut_le_slope_uflow_scale
  port [:u_single_reg, :lut_le_slope_oflow_shift] => :u_single_reg_lut_le_slope_oflow_shift
  port [:u_single_reg, :lut_le_slope_uflow_shift] => :u_single_reg_lut_le_slope_uflow_shift
  port [:u_single_reg, :lut_le_start] => :u_single_reg_lut_le_start
  port [:u_single_reg, :lut_lo_end] => :u_single_reg_lut_lo_end
  port [:u_single_reg, :lut_lo_slope_oflow_scale] => :u_single_reg_lut_lo_slope_oflow_scale
  port [:u_single_reg, :lut_lo_slope_uflow_scale] => :u_single_reg_lut_lo_slope_uflow_scale
  port [:u_single_reg, :lut_lo_slope_oflow_shift] => :u_single_reg_lut_lo_slope_oflow_shift
  port [:u_single_reg, :lut_lo_slope_uflow_shift] => :u_single_reg_lut_lo_slope_uflow_shift
  port [:u_single_reg, :lut_lo_start] => :u_single_reg_lut_lo_start
  port [:u_single_reg, :producer] => :reg2dp_producer
  port :dp2reg_lut_data => [:u_single_reg, :lut_data]
  port :dp2reg_consumer => [:u_single_reg, :consumer]
  port :dp2reg_status_0 => [:u_single_reg, :status_0]
  port :dp2reg_status_1 => [:u_single_reg, :status_1]

  instance :u_dual_reg_d0, NvNvdlaSdpRegDual
  port [:u_dual_reg_d0, :reg_rd_data] => :u_dual_reg_d0_reg_rd_data
  port :u_dual_reg_d0_reg_offset => [:u_dual_reg_d0, :reg_offset]
  port :d0_reg_wr_data => [:u_dual_reg_d0, :reg_wr_data]
  port :d0_reg_wr_en => [:u_dual_reg_d0, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d0, :nvdla_core_rstn]
  port [:u_dual_reg_d0, :cvt_offset] => :u_dual_reg_d0_cvt_offset
  port [:u_dual_reg_d0, :cvt_scale] => :u_dual_reg_d0_cvt_scale
  port [:u_dual_reg_d0, :cvt_shift] => :u_dual_reg_d0_cvt_shift
  port [:u_dual_reg_d0, :channel] => :u_dual_reg_d0_channel
  port [:u_dual_reg_d0, :height] => :u_dual_reg_d0_height
  port [:u_dual_reg_d0, :width] => :u_dual_reg_d0_width
  port [:u_dual_reg_d0, :out_precision] => :u_dual_reg_d0_out_precision
  port [:u_dual_reg_d0, :proc_precision] => :u_dual_reg_d0_proc_precision
  port [:u_dual_reg_d0, :bn_alu_shift_value] => :u_dual_reg_d0_bn_alu_shift_value
  port [:u_dual_reg_d0, :bn_alu_src] => :reg2dp_d0_bn_alu_src
  port [:u_dual_reg_d0, :bn_alu_operand] => :u_dual_reg_d0_bn_alu_operand
  port [:u_dual_reg_d0, :bn_alu_algo] => :u_dual_reg_d0_bn_alu_algo
  port [:u_dual_reg_d0, :bn_alu_bypass] => :reg2dp_d0_bn_alu_bypass
  port [:u_dual_reg_d0, :bn_bypass] => :reg2dp_d0_bn_bypass
  port [:u_dual_reg_d0, :bn_mul_bypass] => :reg2dp_d0_bn_mul_bypass
  port [:u_dual_reg_d0, :bn_mul_prelu] => :reg2dp_d0_bn_mul_prelu
  port [:u_dual_reg_d0, :bn_relu_bypass] => :reg2dp_d0_bn_relu_bypass
  port [:u_dual_reg_d0, :bn_mul_shift_value] => :u_dual_reg_d0_bn_mul_shift_value
  port [:u_dual_reg_d0, :bn_mul_src] => :reg2dp_d0_bn_mul_src
  port [:u_dual_reg_d0, :bn_mul_operand] => :u_dual_reg_d0_bn_mul_operand
  port [:u_dual_reg_d0, :bs_alu_shift_value] => :u_dual_reg_d0_bs_alu_shift_value
  port [:u_dual_reg_d0, :bs_alu_src] => :reg2dp_d0_bs_alu_src
  port [:u_dual_reg_d0, :bs_alu_operand] => :u_dual_reg_d0_bs_alu_operand
  port [:u_dual_reg_d0, :bs_alu_algo] => :u_dual_reg_d0_bs_alu_algo
  port [:u_dual_reg_d0, :bs_alu_bypass] => :reg2dp_d0_bs_alu_bypass
  port [:u_dual_reg_d0, :bs_bypass] => :reg2dp_d0_bs_bypass
  port [:u_dual_reg_d0, :bs_mul_bypass] => :reg2dp_d0_bs_mul_bypass
  port [:u_dual_reg_d0, :bs_mul_prelu] => :reg2dp_d0_bs_mul_prelu
  port [:u_dual_reg_d0, :bs_relu_bypass] => :reg2dp_d0_bs_relu_bypass
  port [:u_dual_reg_d0, :bs_mul_shift_value] => :u_dual_reg_d0_bs_mul_shift_value
  port [:u_dual_reg_d0, :bs_mul_src] => :reg2dp_d0_bs_mul_src
  port [:u_dual_reg_d0, :bs_mul_operand] => :u_dual_reg_d0_bs_mul_operand
  port [:u_dual_reg_d0, :ew_alu_cvt_bypass] => :reg2dp_d0_ew_alu_cvt_bypass
  port [:u_dual_reg_d0, :ew_alu_src] => :reg2dp_d0_ew_alu_src
  port [:u_dual_reg_d0, :ew_alu_cvt_offset] => :u_dual_reg_d0_ew_alu_cvt_offset
  port [:u_dual_reg_d0, :ew_alu_cvt_scale] => :u_dual_reg_d0_ew_alu_cvt_scale
  port [:u_dual_reg_d0, :ew_alu_cvt_truncate] => :u_dual_reg_d0_ew_alu_cvt_truncate
  port [:u_dual_reg_d0, :ew_alu_operand] => :u_dual_reg_d0_ew_alu_operand
  port [:u_dual_reg_d0, :ew_alu_algo] => :u_dual_reg_d0_ew_alu_algo
  port [:u_dual_reg_d0, :ew_alu_bypass] => :reg2dp_d0_ew_alu_bypass
  port [:u_dual_reg_d0, :ew_bypass] => :reg2dp_d0_ew_bypass
  port [:u_dual_reg_d0, :ew_lut_bypass] => :reg2dp_d0_ew_lut_bypass
  port [:u_dual_reg_d0, :ew_mul_bypass] => :reg2dp_d0_ew_mul_bypass
  port [:u_dual_reg_d0, :ew_mul_prelu] => :reg2dp_d0_ew_mul_prelu
  port [:u_dual_reg_d0, :ew_mul_cvt_bypass] => :reg2dp_d0_ew_mul_cvt_bypass
  port [:u_dual_reg_d0, :ew_mul_src] => :reg2dp_d0_ew_mul_src
  port [:u_dual_reg_d0, :ew_mul_cvt_offset] => :u_dual_reg_d0_ew_mul_cvt_offset
  port [:u_dual_reg_d0, :ew_mul_cvt_scale] => :u_dual_reg_d0_ew_mul_cvt_scale
  port [:u_dual_reg_d0, :ew_mul_cvt_truncate] => :u_dual_reg_d0_ew_mul_cvt_truncate
  port [:u_dual_reg_d0, :ew_mul_operand] => :u_dual_reg_d0_ew_mul_operand
  port [:u_dual_reg_d0, :ew_truncate] => :u_dual_reg_d0_ew_truncate
  port [:u_dual_reg_d0, :dst_base_addr_high] => :u_dual_reg_d0_dst_base_addr_high
  port [:u_dual_reg_d0, :dst_base_addr_low] => :u_dual_reg_d0_dst_base_addr_low
  port [:u_dual_reg_d0, :dst_batch_stride] => :u_dual_reg_d0_dst_batch_stride
  port [:u_dual_reg_d0, :dst_ram_type] => :reg2dp_d0_dst_ram_type
  port [:u_dual_reg_d0, :dst_line_stride] => :u_dual_reg_d0_dst_line_stride
  port [:u_dual_reg_d0, :dst_surface_stride] => :u_dual_reg_d0_dst_surface_stride
  port [:u_dual_reg_d0, :batch_number] => :u_dual_reg_d0_batch_number
  port [:u_dual_reg_d0, :flying_mode] => :reg2dp_d0_flying_mode
  port [:u_dual_reg_d0, :nan_to_zero] => :reg2dp_d0_nan_to_zero
  port [:u_dual_reg_d0, :output_dst] => :reg2dp_d0_output_dst
  port [:u_dual_reg_d0, :winograd] => :reg2dp_d0_winograd
  port [:u_dual_reg_d0, :op_en_trigger] => :reg2dp_d0_op_en_trigger
  port [:u_dual_reg_d0, :perf_dma_en] => :reg2dp_d0_perf_dma_en
  port [:u_dual_reg_d0, :perf_lut_en] => :reg2dp_d0_perf_lut_en
  port [:u_dual_reg_d0, :perf_nan_inf_count_en] => :reg2dp_d0_perf_nan_inf_count_en
  port [:u_dual_reg_d0, :perf_sat_en] => :reg2dp_d0_perf_sat_en
  port :reg2dp_d0_op_en => [:u_dual_reg_d0, :op_en]
  port :dp2reg_d0_lut_hybrid => [:u_dual_reg_d0, :lut_hybrid]
  port :dp2reg_d0_lut_le_hit => [:u_dual_reg_d0, :lut_le_hit]
  port :dp2reg_d0_lut_lo_hit => [:u_dual_reg_d0, :lut_lo_hit]
  port :dp2reg_d0_lut_oflow => [:u_dual_reg_d0, :lut_oflow]
  port :dp2reg_d0_lut_uflow => [:u_dual_reg_d0, :lut_uflow]
  port :dp2reg_d0_out_saturation => [:u_dual_reg_d0, :out_saturation]
  port :dp2reg_d0_wdma_stall => [:u_dual_reg_d0, :wdma_stall]
  port :dp2reg_d0_status_unequal => [:u_dual_reg_d0, :status_unequal]
  port :dp2reg_d0_status_inf_input_num => [:u_dual_reg_d0, :status_inf_input_num]
  port :dp2reg_d0_status_nan_input_num => [:u_dual_reg_d0, :status_nan_input_num]
  port :dp2reg_d0_status_nan_output_num => [:u_dual_reg_d0, :status_nan_output_num]

  instance :u_dual_reg_d1, NvNvdlaSdpRegDual
  port [:u_dual_reg_d1, :reg_rd_data] => :u_dual_reg_d1_reg_rd_data
  port :u_dual_reg_d1_reg_offset => [:u_dual_reg_d1, :reg_offset]
  port :d1_reg_wr_data => [:u_dual_reg_d1, :reg_wr_data]
  port :d1_reg_wr_en => [:u_dual_reg_d1, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d1, :nvdla_core_rstn]
  port [:u_dual_reg_d1, :cvt_offset] => :u_dual_reg_d1_cvt_offset
  port [:u_dual_reg_d1, :cvt_scale] => :u_dual_reg_d1_cvt_scale
  port [:u_dual_reg_d1, :cvt_shift] => :u_dual_reg_d1_cvt_shift
  port [:u_dual_reg_d1, :channel] => :u_dual_reg_d1_channel
  port [:u_dual_reg_d1, :height] => :u_dual_reg_d1_height
  port [:u_dual_reg_d1, :width] => :u_dual_reg_d1_width
  port [:u_dual_reg_d1, :out_precision] => :u_dual_reg_d1_out_precision
  port [:u_dual_reg_d1, :proc_precision] => :u_dual_reg_d1_proc_precision
  port [:u_dual_reg_d1, :bn_alu_shift_value] => :u_dual_reg_d1_bn_alu_shift_value
  port [:u_dual_reg_d1, :bn_alu_src] => :reg2dp_d1_bn_alu_src
  port [:u_dual_reg_d1, :bn_alu_operand] => :u_dual_reg_d1_bn_alu_operand
  port [:u_dual_reg_d1, :bn_alu_algo] => :u_dual_reg_d1_bn_alu_algo
  port [:u_dual_reg_d1, :bn_alu_bypass] => :reg2dp_d1_bn_alu_bypass
  port [:u_dual_reg_d1, :bn_bypass] => :reg2dp_d1_bn_bypass
  port [:u_dual_reg_d1, :bn_mul_bypass] => :reg2dp_d1_bn_mul_bypass
  port [:u_dual_reg_d1, :bn_mul_prelu] => :reg2dp_d1_bn_mul_prelu
  port [:u_dual_reg_d1, :bn_relu_bypass] => :reg2dp_d1_bn_relu_bypass
  port [:u_dual_reg_d1, :bn_mul_shift_value] => :u_dual_reg_d1_bn_mul_shift_value
  port [:u_dual_reg_d1, :bn_mul_src] => :reg2dp_d1_bn_mul_src
  port [:u_dual_reg_d1, :bn_mul_operand] => :u_dual_reg_d1_bn_mul_operand
  port [:u_dual_reg_d1, :bs_alu_shift_value] => :u_dual_reg_d1_bs_alu_shift_value
  port [:u_dual_reg_d1, :bs_alu_src] => :reg2dp_d1_bs_alu_src
  port [:u_dual_reg_d1, :bs_alu_operand] => :u_dual_reg_d1_bs_alu_operand
  port [:u_dual_reg_d1, :bs_alu_algo] => :u_dual_reg_d1_bs_alu_algo
  port [:u_dual_reg_d1, :bs_alu_bypass] => :reg2dp_d1_bs_alu_bypass
  port [:u_dual_reg_d1, :bs_bypass] => :reg2dp_d1_bs_bypass
  port [:u_dual_reg_d1, :bs_mul_bypass] => :reg2dp_d1_bs_mul_bypass
  port [:u_dual_reg_d1, :bs_mul_prelu] => :reg2dp_d1_bs_mul_prelu
  port [:u_dual_reg_d1, :bs_relu_bypass] => :reg2dp_d1_bs_relu_bypass
  port [:u_dual_reg_d1, :bs_mul_shift_value] => :u_dual_reg_d1_bs_mul_shift_value
  port [:u_dual_reg_d1, :bs_mul_src] => :reg2dp_d1_bs_mul_src
  port [:u_dual_reg_d1, :bs_mul_operand] => :u_dual_reg_d1_bs_mul_operand
  port [:u_dual_reg_d1, :ew_alu_cvt_bypass] => :reg2dp_d1_ew_alu_cvt_bypass
  port [:u_dual_reg_d1, :ew_alu_src] => :reg2dp_d1_ew_alu_src
  port [:u_dual_reg_d1, :ew_alu_cvt_offset] => :u_dual_reg_d1_ew_alu_cvt_offset
  port [:u_dual_reg_d1, :ew_alu_cvt_scale] => :u_dual_reg_d1_ew_alu_cvt_scale
  port [:u_dual_reg_d1, :ew_alu_cvt_truncate] => :u_dual_reg_d1_ew_alu_cvt_truncate
  port [:u_dual_reg_d1, :ew_alu_operand] => :u_dual_reg_d1_ew_alu_operand
  port [:u_dual_reg_d1, :ew_alu_algo] => :u_dual_reg_d1_ew_alu_algo
  port [:u_dual_reg_d1, :ew_alu_bypass] => :reg2dp_d1_ew_alu_bypass
  port [:u_dual_reg_d1, :ew_bypass] => :reg2dp_d1_ew_bypass
  port [:u_dual_reg_d1, :ew_lut_bypass] => :reg2dp_d1_ew_lut_bypass
  port [:u_dual_reg_d1, :ew_mul_bypass] => :reg2dp_d1_ew_mul_bypass
  port [:u_dual_reg_d1, :ew_mul_prelu] => :reg2dp_d1_ew_mul_prelu
  port [:u_dual_reg_d1, :ew_mul_cvt_bypass] => :reg2dp_d1_ew_mul_cvt_bypass
  port [:u_dual_reg_d1, :ew_mul_src] => :reg2dp_d1_ew_mul_src
  port [:u_dual_reg_d1, :ew_mul_cvt_offset] => :u_dual_reg_d1_ew_mul_cvt_offset
  port [:u_dual_reg_d1, :ew_mul_cvt_scale] => :u_dual_reg_d1_ew_mul_cvt_scale
  port [:u_dual_reg_d1, :ew_mul_cvt_truncate] => :u_dual_reg_d1_ew_mul_cvt_truncate
  port [:u_dual_reg_d1, :ew_mul_operand] => :u_dual_reg_d1_ew_mul_operand
  port [:u_dual_reg_d1, :ew_truncate] => :u_dual_reg_d1_ew_truncate
  port [:u_dual_reg_d1, :dst_base_addr_high] => :u_dual_reg_d1_dst_base_addr_high
  port [:u_dual_reg_d1, :dst_base_addr_low] => :u_dual_reg_d1_dst_base_addr_low
  port [:u_dual_reg_d1, :dst_batch_stride] => :u_dual_reg_d1_dst_batch_stride
  port [:u_dual_reg_d1, :dst_ram_type] => :reg2dp_d1_dst_ram_type
  port [:u_dual_reg_d1, :dst_line_stride] => :u_dual_reg_d1_dst_line_stride
  port [:u_dual_reg_d1, :dst_surface_stride] => :u_dual_reg_d1_dst_surface_stride
  port [:u_dual_reg_d1, :batch_number] => :u_dual_reg_d1_batch_number
  port [:u_dual_reg_d1, :flying_mode] => :reg2dp_d1_flying_mode
  port [:u_dual_reg_d1, :nan_to_zero] => :reg2dp_d1_nan_to_zero
  port [:u_dual_reg_d1, :output_dst] => :reg2dp_d1_output_dst
  port [:u_dual_reg_d1, :winograd] => :reg2dp_d1_winograd
  port [:u_dual_reg_d1, :op_en_trigger] => :reg2dp_d1_op_en_trigger
  port [:u_dual_reg_d1, :perf_dma_en] => :reg2dp_d1_perf_dma_en
  port [:u_dual_reg_d1, :perf_lut_en] => :reg2dp_d1_perf_lut_en
  port [:u_dual_reg_d1, :perf_nan_inf_count_en] => :reg2dp_d1_perf_nan_inf_count_en
  port [:u_dual_reg_d1, :perf_sat_en] => :reg2dp_d1_perf_sat_en
  port :reg2dp_d1_op_en => [:u_dual_reg_d1, :op_en]
  port :dp2reg_d1_lut_hybrid => [:u_dual_reg_d1, :lut_hybrid]
  port :dp2reg_d1_lut_le_hit => [:u_dual_reg_d1, :lut_le_hit]
  port :dp2reg_d1_lut_lo_hit => [:u_dual_reg_d1, :lut_lo_hit]
  port :dp2reg_d1_lut_oflow => [:u_dual_reg_d1, :lut_oflow]
  port :dp2reg_d1_lut_uflow => [:u_dual_reg_d1, :lut_uflow]
  port :dp2reg_d1_out_saturation => [:u_dual_reg_d1, :out_saturation]
  port :dp2reg_d1_wdma_stall => [:u_dual_reg_d1, :wdma_stall]
  port :dp2reg_d1_status_unequal => [:u_dual_reg_d1, :status_unequal]
  port :dp2reg_d1_status_inf_input_num => [:u_dual_reg_d1, :status_inf_input_num]
  port :dp2reg_d1_status_nan_input_num => [:u_dual_reg_d1, :status_nan_input_num]
  port :dp2reg_d1_status_nan_output_num => [:u_dual_reg_d1, :status_nan_output_num]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_consumer: 0 } do
    dp2reg_consumer <= case_expr(dp2reg_done, {
      1 => dp2reg_consumer_w,
      0 => dp2reg_consumer
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_d0_op_en: 0 } do
    reg2dp_d0_op_en <= reg2dp_d0_op_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_d1_op_en: 0 } do
    reg2dp_d1_op_en <= reg2dp_d1_op_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_op_en_reg: 0 } do
    reg2dp_op_en_reg <= reg2dp_op_en_reg_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d1: 0 } do
    slcg_op_en_d1 <= slcg_op_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d2: 0 } do
    slcg_op_en_d2 <= slcg_op_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d3: 0 } do
    slcg_op_en_d3 <= slcg_op_en_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pvld: 0 } do
    req_pvld <= csb2sdp_req_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pd: 0 } do
    req_pd <= case_expr(csb2sdp_req_pvld, {
      1 => csb2sdp_req_pd,
      0 => req_pd
    }, default: lit(0, width: 63), width: 63)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp2csb_resp_pd: 0 } do
    sdp2csb_resp_pd <= mux(reg_rd_en, csb_rresp_pd_w, mux((reg_wr_en & req_nposted), csb_wresp_pd_w, sdp2csb_resp_pd))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp2csb_resp_valid: 0 } do
    sdp2csb_resp_valid <= ((reg_wr_en & req_nposted) | reg_rd_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_int_addr_trigger: 0 } do
    lut_int_addr_trigger <= reg2dp_lut_addr_trigger
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_int_data_wr_trigger: 0 } do
    lut_int_data_wr_trigger <= reg2dp_lut_data_trigger
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_int_addr: 0 } do
    _lut_int_addr_1 = mux((lut_int_data_wr_trigger | lut_int_data_rd_trigger), (lut_int_addr + lit(1, width: 10)).resize(10), lut_int_addr)
    lut_int_addr <= mux(lut_int_addr_trigger, reg2dp_lut_addr, _lut_int_addr_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_int_access_type: 0 } do
    lut_int_access_type <= case_expr(lut_int_addr_trigger, {
      1 => reg2dp_lut_access_type,
      0 => lut_int_access_type
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_int_table_id: 0 } do
    lut_int_table_id <= case_expr(lut_int_addr_trigger, {
      1 => reg2dp_lut_table_id,
      0 => lut_int_table_id
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk do
    reg2dp_lut_int_data <= mux(reg2dp_lut_data_trigger, s_reg_wr_data[15..0], reg2dp_lut_int_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_lut_slcg_en: 0 } do
    reg2dp_lut_slcg_en <= mux(reg2dp_lut_addr_trigger, lit(1, width: 1), mux(ecore_slcg_op_en, lit(0, width: 1), reg2dp_lut_slcg_en))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_lut_oflow: 0 } do
    dp2reg_d0_lut_oflow <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_lut_oflow_w,
      0 => dp2reg_d0_lut_oflow
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_lut_uflow: 0 } do
    dp2reg_d0_lut_uflow <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_lut_uflow_w,
      0 => dp2reg_d0_lut_uflow
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_wdma_stall: 0 } do
    dp2reg_d0_wdma_stall <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_wdma_stall_w,
      0 => dp2reg_d0_wdma_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_status_inf_input_num: 0 } do
    dp2reg_d0_status_inf_input_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_status_inf_input_num_w,
      0 => dp2reg_d0_status_inf_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_out_saturation: 0 } do
    dp2reg_d0_out_saturation <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_out_saturation_w,
      0 => dp2reg_d0_out_saturation
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_status_nan_output_num: 0 } do
    dp2reg_d0_status_nan_output_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_status_nan_output_num_w,
      0 => dp2reg_d0_status_nan_output_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_lut_le_hit: 0 } do
    dp2reg_d0_lut_le_hit <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_lut_le_hit_w,
      0 => dp2reg_d0_lut_le_hit
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_status_nan_input_num: 0 } do
    dp2reg_d0_status_nan_input_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_status_nan_input_num_w,
      0 => dp2reg_d0_status_nan_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_status_unequal: 0 } do
    dp2reg_d0_status_unequal <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_status_unequal_w,
      0 => dp2reg_d0_status_unequal
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_lut_hybrid: 0 } do
    dp2reg_d0_lut_hybrid <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_lut_hybrid_w,
      0 => dp2reg_d0_lut_hybrid
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_lut_lo_hit: 0 } do
    dp2reg_d0_lut_lo_hit <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_lut_lo_hit_w,
      0 => dp2reg_d0_lut_lo_hit
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_lut_oflow: 0 } do
    dp2reg_d1_lut_oflow <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_lut_oflow_w,
      0 => dp2reg_d1_lut_oflow
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_lut_uflow: 0 } do
    dp2reg_d1_lut_uflow <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_lut_uflow_w,
      0 => dp2reg_d1_lut_uflow
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_wdma_stall: 0 } do
    dp2reg_d1_wdma_stall <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_wdma_stall_w,
      0 => dp2reg_d1_wdma_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_status_inf_input_num: 0 } do
    dp2reg_d1_status_inf_input_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_status_inf_input_num_w,
      0 => dp2reg_d1_status_inf_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_out_saturation: 0 } do
    dp2reg_d1_out_saturation <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_out_saturation_w,
      0 => dp2reg_d1_out_saturation
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_status_nan_output_num: 0 } do
    dp2reg_d1_status_nan_output_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_status_nan_output_num_w,
      0 => dp2reg_d1_status_nan_output_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_lut_le_hit: 0 } do
    dp2reg_d1_lut_le_hit <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_lut_le_hit_w,
      0 => dp2reg_d1_lut_le_hit
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_status_nan_input_num: 0 } do
    dp2reg_d1_status_nan_input_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_status_nan_input_num_w,
      0 => dp2reg_d1_status_nan_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_status_unequal: 0 } do
    dp2reg_d1_status_unequal <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_status_unequal_w,
      0 => dp2reg_d1_status_unequal
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_lut_hybrid: 0 } do
    dp2reg_d1_lut_hybrid <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_lut_hybrid_w,
      0 => dp2reg_d1_lut_hybrid
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_lut_lo_hit: 0 } do
    dp2reg_d1_lut_lo_hit <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_lut_lo_hit_w,
      0 => dp2reg_d1_lut_lo_hit
    }, default: lit(0, width: 32), width: 32)
  end

  behavior do
    dp2reg_consumer_w <= (~dp2reg_consumer)
    dp2reg_status_0 <= mux((reg2dp_d0_op_en == lit(0, width: 1)), lit(0, width: 2), mux((dp2reg_consumer == lit(1, width: 1)), lit(2, width: 2), lit(1, width: 2)))
    dp2reg_status_1 <= mux((reg2dp_d1_op_en == lit(0, width: 1)), lit(0, width: 2), mux((dp2reg_consumer == lit(0, width: 1)), lit(2, width: 2), lit(1, width: 2)))
    reg2dp_d0_op_en_w <= mux(((~reg2dp_d0_op_en) & reg2dp_d0_op_en_trigger), reg_wr_data[0], mux((dp2reg_done & (dp2reg_consumer == lit(0, width: 1))), lit(0, width: 1), reg2dp_d0_op_en))
    reg2dp_d1_op_en_w <= mux(((~reg2dp_d1_op_en) & reg2dp_d1_op_en_trigger), reg_wr_data[0], mux((dp2reg_done & (dp2reg_consumer == lit(1, width: 1))), lit(0, width: 1), reg2dp_d1_op_en))
    reg2dp_op_en_ori <= mux(dp2reg_consumer, reg2dp_d1_op_en, reg2dp_d0_op_en)
    reg2dp_op_en_reg_w <= mux(dp2reg_done, lit(0, width: 3), cat(reg2dp_op_en_reg[1..0], reg2dp_op_en_ori))
    reg2dp_op_en <= reg2dp_op_en_reg[2]
    slcg_op_en_d0 <= reg2dp_op_en_ori.replicate(4)
    slcg_op_en <= slcg_op_en_d3
    select_s <= (reg_offset[11..0].resize(32) < lit(56, width: 32))
    select_d0 <= (reg_offset[11..0].resize(32).uge(lit(56, width: 32)) & (reg2dp_producer == lit(0, width: 1)))
    select_d1 <= (reg_offset[11..0].resize(32).uge(lit(56, width: 32)) & (reg2dp_producer == lit(1, width: 1)))
    s_reg_wr_en <= (reg_wr_en & select_s)
    d0_reg_wr_en <= ((reg_wr_en & select_d0) & (~reg2dp_d0_op_en))
    d1_reg_wr_en <= ((reg_wr_en & select_d1) & (~reg2dp_d1_op_en))
    s_reg_offset <= reg_offset
    d0_reg_offset <= reg_offset
    d1_reg_offset <= reg_offset
    s_reg_wr_data <= reg_wr_data
    d0_reg_wr_data <= reg_wr_data
    d1_reg_wr_data <= reg_wr_data
    reg_rd_data <= (((select_s.replicate(32) & s_reg_rd_data) | (select_d0.replicate(32) & d0_reg_rd_data)) | (select_d1.replicate(32) & d1_reg_rd_data))
    req_addr <= req_pd[21..0]
    req_wdat <= req_pd[53..22]
    req_write <= req_pd[54]
    req_nposted <= req_pd[55]
    req_srcpriv <= req_pd[56]
    req_wrbe <= req_pd[60..57]
    req_level <= req_pd[62..61]
    csb2sdp_req_prdy <= lit(1, width: 1)
    reg_offset <= cat(req_addr, lit(0, width: 2))
    reg_wr_data <= req_wdat
    reg_wr_en <= (req_pvld & req_write)
    reg_rd_en <= (req_pvld & (~req_write))
    csb_rresp_rdat <= reg_rd_data
    csb_rresp_error <= lit(0, width: 1)
    csb_wresp_rdat <= lit(0, width: 32)
    csb_wresp_error <= lit(0, width: 1)
    reg2dp_cvt_offset <= mux(dp2reg_consumer, reg2dp_d1_cvt_offset, reg2dp_d0_cvt_offset)
    reg2dp_cvt_scale <= mux(dp2reg_consumer, reg2dp_d1_cvt_scale, reg2dp_d0_cvt_scale)
    reg2dp_cvt_shift <= mux(dp2reg_consumer, reg2dp_d1_cvt_shift, reg2dp_d0_cvt_shift)
    reg2dp_channel <= mux(dp2reg_consumer, reg2dp_d1_channel, reg2dp_d0_channel)
    reg2dp_height <= mux(dp2reg_consumer, reg2dp_d1_height, reg2dp_d0_height)
    reg2dp_width <= mux(dp2reg_consumer, reg2dp_d1_width, reg2dp_d0_width)
    reg2dp_out_precision <= mux(dp2reg_consumer, reg2dp_d1_out_precision, reg2dp_d0_out_precision)
    reg2dp_proc_precision <= mux(dp2reg_consumer, reg2dp_d1_proc_precision, reg2dp_d0_proc_precision)
    reg2dp_bn_alu_shift_value <= mux(dp2reg_consumer, reg2dp_d1_bn_alu_shift_value, reg2dp_d0_bn_alu_shift_value)
    reg2dp_bn_alu_src <= mux(dp2reg_consumer, reg2dp_d1_bn_alu_src, reg2dp_d0_bn_alu_src)
    reg2dp_bn_alu_operand <= mux(dp2reg_consumer, reg2dp_d1_bn_alu_operand, reg2dp_d0_bn_alu_operand)
    reg2dp_bn_alu_algo <= mux(dp2reg_consumer, reg2dp_d1_bn_alu_algo, reg2dp_d0_bn_alu_algo)
    reg2dp_bn_alu_bypass <= mux(dp2reg_consumer, reg2dp_d1_bn_alu_bypass, reg2dp_d0_bn_alu_bypass)
    reg2dp_bn_bypass <= mux(dp2reg_consumer, reg2dp_d1_bn_bypass, reg2dp_d0_bn_bypass)
    reg2dp_bn_mul_bypass <= mux(dp2reg_consumer, reg2dp_d1_bn_mul_bypass, reg2dp_d0_bn_mul_bypass)
    reg2dp_bn_mul_prelu <= mux(dp2reg_consumer, reg2dp_d1_bn_mul_prelu, reg2dp_d0_bn_mul_prelu)
    reg2dp_bn_relu_bypass <= mux(dp2reg_consumer, reg2dp_d1_bn_relu_bypass, reg2dp_d0_bn_relu_bypass)
    reg2dp_bn_mul_shift_value <= mux(dp2reg_consumer, reg2dp_d1_bn_mul_shift_value, reg2dp_d0_bn_mul_shift_value)
    reg2dp_bn_mul_src <= mux(dp2reg_consumer, reg2dp_d1_bn_mul_src, reg2dp_d0_bn_mul_src)
    reg2dp_bn_mul_operand <= mux(dp2reg_consumer, reg2dp_d1_bn_mul_operand, reg2dp_d0_bn_mul_operand)
    reg2dp_bs_alu_shift_value <= mux(dp2reg_consumer, reg2dp_d1_bs_alu_shift_value, reg2dp_d0_bs_alu_shift_value)
    reg2dp_bs_alu_src <= mux(dp2reg_consumer, reg2dp_d1_bs_alu_src, reg2dp_d0_bs_alu_src)
    reg2dp_bs_alu_operand <= mux(dp2reg_consumer, reg2dp_d1_bs_alu_operand, reg2dp_d0_bs_alu_operand)
    reg2dp_bs_alu_algo <= mux(dp2reg_consumer, reg2dp_d1_bs_alu_algo, reg2dp_d0_bs_alu_algo)
    reg2dp_bs_alu_bypass <= mux(dp2reg_consumer, reg2dp_d1_bs_alu_bypass, reg2dp_d0_bs_alu_bypass)
    reg2dp_bs_bypass <= mux(dp2reg_consumer, reg2dp_d1_bs_bypass, reg2dp_d0_bs_bypass)
    reg2dp_bs_mul_bypass <= mux(dp2reg_consumer, reg2dp_d1_bs_mul_bypass, reg2dp_d0_bs_mul_bypass)
    reg2dp_bs_mul_prelu <= mux(dp2reg_consumer, reg2dp_d1_bs_mul_prelu, reg2dp_d0_bs_mul_prelu)
    reg2dp_bs_relu_bypass <= mux(dp2reg_consumer, reg2dp_d1_bs_relu_bypass, reg2dp_d0_bs_relu_bypass)
    reg2dp_bs_mul_shift_value <= mux(dp2reg_consumer, reg2dp_d1_bs_mul_shift_value, reg2dp_d0_bs_mul_shift_value)
    reg2dp_bs_mul_src <= mux(dp2reg_consumer, reg2dp_d1_bs_mul_src, reg2dp_d0_bs_mul_src)
    reg2dp_bs_mul_operand <= mux(dp2reg_consumer, reg2dp_d1_bs_mul_operand, reg2dp_d0_bs_mul_operand)
    reg2dp_ew_alu_cvt_bypass <= mux(dp2reg_consumer, reg2dp_d1_ew_alu_cvt_bypass, reg2dp_d0_ew_alu_cvt_bypass)
    reg2dp_ew_alu_src <= mux(dp2reg_consumer, reg2dp_d1_ew_alu_src, reg2dp_d0_ew_alu_src)
    reg2dp_ew_alu_cvt_offset <= mux(dp2reg_consumer, reg2dp_d1_ew_alu_cvt_offset, reg2dp_d0_ew_alu_cvt_offset)
    reg2dp_ew_alu_cvt_scale <= mux(dp2reg_consumer, reg2dp_d1_ew_alu_cvt_scale, reg2dp_d0_ew_alu_cvt_scale)
    reg2dp_ew_alu_cvt_truncate <= mux(dp2reg_consumer, reg2dp_d1_ew_alu_cvt_truncate, reg2dp_d0_ew_alu_cvt_truncate)
    reg2dp_ew_alu_operand <= mux(dp2reg_consumer, reg2dp_d1_ew_alu_operand, reg2dp_d0_ew_alu_operand)
    reg2dp_ew_alu_algo <= mux(dp2reg_consumer, reg2dp_d1_ew_alu_algo, reg2dp_d0_ew_alu_algo)
    reg2dp_ew_alu_bypass <= mux(dp2reg_consumer, reg2dp_d1_ew_alu_bypass, reg2dp_d0_ew_alu_bypass)
    reg2dp_ew_bypass <= mux(dp2reg_consumer, reg2dp_d1_ew_bypass, reg2dp_d0_ew_bypass)
    reg2dp_ew_lut_bypass <= mux(dp2reg_consumer, reg2dp_d1_ew_lut_bypass, reg2dp_d0_ew_lut_bypass)
    reg2dp_ew_mul_bypass <= mux(dp2reg_consumer, reg2dp_d1_ew_mul_bypass, reg2dp_d0_ew_mul_bypass)
    reg2dp_ew_mul_prelu <= mux(dp2reg_consumer, reg2dp_d1_ew_mul_prelu, reg2dp_d0_ew_mul_prelu)
    reg2dp_ew_mul_cvt_bypass <= mux(dp2reg_consumer, reg2dp_d1_ew_mul_cvt_bypass, reg2dp_d0_ew_mul_cvt_bypass)
    reg2dp_ew_mul_src <= mux(dp2reg_consumer, reg2dp_d1_ew_mul_src, reg2dp_d0_ew_mul_src)
    reg2dp_ew_mul_cvt_offset <= mux(dp2reg_consumer, reg2dp_d1_ew_mul_cvt_offset, reg2dp_d0_ew_mul_cvt_offset)
    reg2dp_ew_mul_cvt_scale <= mux(dp2reg_consumer, reg2dp_d1_ew_mul_cvt_scale, reg2dp_d0_ew_mul_cvt_scale)
    reg2dp_ew_mul_cvt_truncate <= mux(dp2reg_consumer, reg2dp_d1_ew_mul_cvt_truncate, reg2dp_d0_ew_mul_cvt_truncate)
    reg2dp_ew_mul_operand <= mux(dp2reg_consumer, reg2dp_d1_ew_mul_operand, reg2dp_d0_ew_mul_operand)
    reg2dp_ew_truncate <= mux(dp2reg_consumer, reg2dp_d1_ew_truncate, reg2dp_d0_ew_truncate)
    reg2dp_dst_base_addr_high <= mux(dp2reg_consumer, reg2dp_d1_dst_base_addr_high, reg2dp_d0_dst_base_addr_high)
    reg2dp_dst_base_addr_low <= mux(dp2reg_consumer, reg2dp_d1_dst_base_addr_low, reg2dp_d0_dst_base_addr_low)
    reg2dp_dst_batch_stride <= mux(dp2reg_consumer, reg2dp_d1_dst_batch_stride, reg2dp_d0_dst_batch_stride)
    reg2dp_dst_ram_type <= mux(dp2reg_consumer, reg2dp_d1_dst_ram_type, reg2dp_d0_dst_ram_type)
    reg2dp_dst_line_stride <= mux(dp2reg_consumer, reg2dp_d1_dst_line_stride, reg2dp_d0_dst_line_stride)
    reg2dp_dst_surface_stride <= mux(dp2reg_consumer, reg2dp_d1_dst_surface_stride, reg2dp_d0_dst_surface_stride)
    reg2dp_batch_number <= mux(dp2reg_consumer, reg2dp_d1_batch_number, reg2dp_d0_batch_number)
    reg2dp_flying_mode <= mux(dp2reg_consumer, reg2dp_d1_flying_mode, reg2dp_d0_flying_mode)
    reg2dp_nan_to_zero <= mux(dp2reg_consumer, reg2dp_d1_nan_to_zero, reg2dp_d0_nan_to_zero)
    reg2dp_output_dst <= mux(dp2reg_consumer, reg2dp_d1_output_dst, reg2dp_d0_output_dst)
    reg2dp_winograd <= mux(dp2reg_consumer, reg2dp_d1_winograd, reg2dp_d0_winograd)
    reg2dp_perf_dma_en <= mux(dp2reg_consumer, reg2dp_d1_perf_dma_en, reg2dp_d0_perf_dma_en)
    reg2dp_perf_lut_en <= mux(dp2reg_consumer, reg2dp_d1_perf_lut_en, reg2dp_d0_perf_lut_en)
    reg2dp_perf_nan_inf_count_en <= mux(dp2reg_consumer, reg2dp_d1_perf_nan_inf_count_en, reg2dp_d0_perf_nan_inf_count_en)
    reg2dp_perf_sat_en <= mux(dp2reg_consumer, reg2dp_d1_perf_sat_en, reg2dp_d0_perf_sat_en)
    reg2dp_interrupt_ptr <= dp2reg_consumer
    lut_int_data_rd_trigger <= (reg_rd_en & (cat(lit(0, width: 20), reg_offset[11..0]) == lit(12, width: 32)))
    reg2dp_lut_int_data_wr <= lut_int_data_wr_trigger
    reg2dp_lut_int_addr <= lut_int_addr
    reg2dp_lut_int_access_type <= lut_int_access_type
    reg2dp_lut_int_table_id <= lut_int_table_id
    dp2reg_lut_data <= dp2reg_lut_int_data
    wdma_slcg_op_en <= slcg_op_en[0]
    bcore_slcg_op_en <= slcg_op_en[1]
    ncore_slcg_op_en <= slcg_op_en[2]
    ecore_slcg_op_en <= slcg_op_en[3]
    reg2dp_wdma_slcg_op_en <= wdma_slcg_op_en
    reg2dp_bcore_slcg_op_en <= bcore_slcg_op_en
    reg2dp_ncore_slcg_op_en <= ncore_slcg_op_en
    reg2dp_ecore_slcg_op_en <= ecore_slcg_op_en
    dp2reg_d0_set <= (reg2dp_d0_op_en & (~reg2dp_d0_op_en_w))
    dp2reg_d0_clr <= ((~reg2dp_d0_op_en) & reg2dp_d0_op_en_w)
    dp2reg_d0_reg <= (reg2dp_d0_op_en ^ reg2dp_d0_op_en_w)
    dp2reg_d1_set <= (reg2dp_d1_op_en & (~reg2dp_d1_op_en_w))
    dp2reg_d1_clr <= ((~reg2dp_d1_op_en) & reg2dp_d1_op_en_w)
    dp2reg_d1_reg <= (reg2dp_d1_op_en ^ reg2dp_d1_op_en_w)
    dp2reg_d0_lut_oflow_w <= mux(dp2reg_d0_set, dp2reg_lut_oflow, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_lut_oflow))
    dp2reg_d0_lut_uflow_w <= mux(dp2reg_d0_set, dp2reg_lut_uflow, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_lut_uflow))
    dp2reg_d0_wdma_stall_w <= mux(dp2reg_d0_set, dp2reg_wdma_stall, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_wdma_stall))
    dp2reg_d0_status_inf_input_num_w <= mux(dp2reg_d0_set, dp2reg_status_inf_input_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_status_inf_input_num))
    dp2reg_d0_out_saturation_w <= mux(dp2reg_d0_set, dp2reg_out_saturation, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_out_saturation))
    dp2reg_d0_status_nan_output_num_w <= mux(dp2reg_d0_set, dp2reg_status_nan_output_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_status_nan_output_num))
    dp2reg_d0_lut_le_hit_w <= mux(dp2reg_d0_set, dp2reg_lut_le_hit, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_lut_le_hit))
    dp2reg_d0_status_nan_input_num_w <= mux(dp2reg_d0_set, dp2reg_status_nan_input_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_status_nan_input_num))
    dp2reg_d0_status_unequal_w <= mux(dp2reg_d0_set, dp2reg_status_unequal, mux(dp2reg_d0_clr, lit(0, width: 1), dp2reg_d0_status_unequal))
    dp2reg_d0_lut_hybrid_w <= mux(dp2reg_d0_set, dp2reg_lut_hybrid, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_lut_hybrid))
    dp2reg_d0_lut_lo_hit_w <= mux(dp2reg_d0_set, dp2reg_lut_lo_hit, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_lut_lo_hit))
    dp2reg_d1_lut_oflow_w <= mux(dp2reg_d1_set, dp2reg_lut_oflow, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_lut_oflow))
    dp2reg_d1_lut_uflow_w <= mux(dp2reg_d1_set, dp2reg_lut_uflow, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_lut_uflow))
    dp2reg_d1_wdma_stall_w <= mux(dp2reg_d1_set, dp2reg_wdma_stall, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_wdma_stall))
    dp2reg_d1_status_inf_input_num_w <= mux(dp2reg_d1_set, dp2reg_status_inf_input_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_status_inf_input_num))
    dp2reg_d1_out_saturation_w <= mux(dp2reg_d1_set, dp2reg_out_saturation, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_out_saturation))
    dp2reg_d1_status_nan_output_num_w <= mux(dp2reg_d1_set, dp2reg_status_nan_output_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_status_nan_output_num))
    dp2reg_d1_lut_le_hit_w <= mux(dp2reg_d1_set, dp2reg_lut_le_hit, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_lut_le_hit))
    dp2reg_d1_status_nan_input_num_w <= mux(dp2reg_d1_set, dp2reg_status_nan_input_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_status_nan_input_num))
    dp2reg_d1_status_unequal_w <= mux(dp2reg_d1_set, dp2reg_status_unequal, mux(dp2reg_d1_clr, lit(0, width: 1), dp2reg_d1_status_unequal))
    dp2reg_d1_lut_hybrid_w <= mux(dp2reg_d1_set, dp2reg_lut_hybrid, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_lut_hybrid))
    dp2reg_d1_lut_lo_hit_w <= mux(dp2reg_d1_set, dp2reg_lut_lo_hit, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_lut_lo_hit))
    s_reg_rd_data <= u_single_reg_reg_rd_data
    u_single_reg_reg_offset <= s_reg_offset[11..0]
    reg2dp_lut_addr <= u_single_reg_lut_addr
    reg2dp_lut_le_index_offset <= u_single_reg_lut_le_index_offset
    reg2dp_lut_le_index_select <= u_single_reg_lut_le_index_select
    reg2dp_lut_lo_index_select <= u_single_reg_lut_lo_index_select
    reg2dp_lut_le_end <= u_single_reg_lut_le_end
    reg2dp_lut_le_slope_oflow_scale <= u_single_reg_lut_le_slope_oflow_scale
    reg2dp_lut_le_slope_uflow_scale <= u_single_reg_lut_le_slope_uflow_scale
    reg2dp_lut_le_slope_oflow_shift <= u_single_reg_lut_le_slope_oflow_shift
    reg2dp_lut_le_slope_uflow_shift <= u_single_reg_lut_le_slope_uflow_shift
    reg2dp_lut_le_start <= u_single_reg_lut_le_start
    reg2dp_lut_lo_end <= u_single_reg_lut_lo_end
    reg2dp_lut_lo_slope_oflow_scale <= u_single_reg_lut_lo_slope_oflow_scale
    reg2dp_lut_lo_slope_uflow_scale <= u_single_reg_lut_lo_slope_uflow_scale
    reg2dp_lut_lo_slope_oflow_shift <= u_single_reg_lut_lo_slope_oflow_shift
    reg2dp_lut_lo_slope_uflow_shift <= u_single_reg_lut_lo_slope_uflow_shift
    reg2dp_lut_lo_start <= u_single_reg_lut_lo_start
    d0_reg_rd_data <= u_dual_reg_d0_reg_rd_data
    u_dual_reg_d0_reg_offset <= d0_reg_offset[11..0]
    reg2dp_d0_cvt_offset <= u_dual_reg_d0_cvt_offset
    reg2dp_d0_cvt_scale <= u_dual_reg_d0_cvt_scale
    reg2dp_d0_cvt_shift <= u_dual_reg_d0_cvt_shift
    reg2dp_d0_channel <= u_dual_reg_d0_channel
    reg2dp_d0_height <= u_dual_reg_d0_height
    reg2dp_d0_width <= u_dual_reg_d0_width
    reg2dp_d0_out_precision <= u_dual_reg_d0_out_precision
    reg2dp_d0_proc_precision <= u_dual_reg_d0_proc_precision
    reg2dp_d0_bn_alu_shift_value <= u_dual_reg_d0_bn_alu_shift_value
    reg2dp_d0_bn_alu_operand <= u_dual_reg_d0_bn_alu_operand
    reg2dp_d0_bn_alu_algo <= u_dual_reg_d0_bn_alu_algo
    reg2dp_d0_bn_mul_shift_value <= u_dual_reg_d0_bn_mul_shift_value
    reg2dp_d0_bn_mul_operand <= u_dual_reg_d0_bn_mul_operand
    reg2dp_d0_bs_alu_shift_value <= u_dual_reg_d0_bs_alu_shift_value
    reg2dp_d0_bs_alu_operand <= u_dual_reg_d0_bs_alu_operand
    reg2dp_d0_bs_alu_algo <= u_dual_reg_d0_bs_alu_algo
    reg2dp_d0_bs_mul_shift_value <= u_dual_reg_d0_bs_mul_shift_value
    reg2dp_d0_bs_mul_operand <= u_dual_reg_d0_bs_mul_operand
    reg2dp_d0_ew_alu_cvt_offset <= u_dual_reg_d0_ew_alu_cvt_offset
    reg2dp_d0_ew_alu_cvt_scale <= u_dual_reg_d0_ew_alu_cvt_scale
    reg2dp_d0_ew_alu_cvt_truncate <= u_dual_reg_d0_ew_alu_cvt_truncate
    reg2dp_d0_ew_alu_operand <= u_dual_reg_d0_ew_alu_operand
    reg2dp_d0_ew_alu_algo <= u_dual_reg_d0_ew_alu_algo
    reg2dp_d0_ew_mul_cvt_offset <= u_dual_reg_d0_ew_mul_cvt_offset
    reg2dp_d0_ew_mul_cvt_scale <= u_dual_reg_d0_ew_mul_cvt_scale
    reg2dp_d0_ew_mul_cvt_truncate <= u_dual_reg_d0_ew_mul_cvt_truncate
    reg2dp_d0_ew_mul_operand <= u_dual_reg_d0_ew_mul_operand
    reg2dp_d0_ew_truncate <= u_dual_reg_d0_ew_truncate
    reg2dp_d0_dst_base_addr_high <= u_dual_reg_d0_dst_base_addr_high
    reg2dp_d0_dst_base_addr_low <= u_dual_reg_d0_dst_base_addr_low
    reg2dp_d0_dst_batch_stride <= u_dual_reg_d0_dst_batch_stride
    reg2dp_d0_dst_line_stride <= u_dual_reg_d0_dst_line_stride
    reg2dp_d0_dst_surface_stride <= u_dual_reg_d0_dst_surface_stride
    reg2dp_d0_batch_number <= u_dual_reg_d0_batch_number
    d1_reg_rd_data <= u_dual_reg_d1_reg_rd_data
    u_dual_reg_d1_reg_offset <= d1_reg_offset[11..0]
    reg2dp_d1_cvt_offset <= u_dual_reg_d1_cvt_offset
    reg2dp_d1_cvt_scale <= u_dual_reg_d1_cvt_scale
    reg2dp_d1_cvt_shift <= u_dual_reg_d1_cvt_shift
    reg2dp_d1_channel <= u_dual_reg_d1_channel
    reg2dp_d1_height <= u_dual_reg_d1_height
    reg2dp_d1_width <= u_dual_reg_d1_width
    reg2dp_d1_out_precision <= u_dual_reg_d1_out_precision
    reg2dp_d1_proc_precision <= u_dual_reg_d1_proc_precision
    reg2dp_d1_bn_alu_shift_value <= u_dual_reg_d1_bn_alu_shift_value
    reg2dp_d1_bn_alu_operand <= u_dual_reg_d1_bn_alu_operand
    reg2dp_d1_bn_alu_algo <= u_dual_reg_d1_bn_alu_algo
    reg2dp_d1_bn_mul_shift_value <= u_dual_reg_d1_bn_mul_shift_value
    reg2dp_d1_bn_mul_operand <= u_dual_reg_d1_bn_mul_operand
    reg2dp_d1_bs_alu_shift_value <= u_dual_reg_d1_bs_alu_shift_value
    reg2dp_d1_bs_alu_operand <= u_dual_reg_d1_bs_alu_operand
    reg2dp_d1_bs_alu_algo <= u_dual_reg_d1_bs_alu_algo
    reg2dp_d1_bs_mul_shift_value <= u_dual_reg_d1_bs_mul_shift_value
    reg2dp_d1_bs_mul_operand <= u_dual_reg_d1_bs_mul_operand
    reg2dp_d1_ew_alu_cvt_offset <= u_dual_reg_d1_ew_alu_cvt_offset
    reg2dp_d1_ew_alu_cvt_scale <= u_dual_reg_d1_ew_alu_cvt_scale
    reg2dp_d1_ew_alu_cvt_truncate <= u_dual_reg_d1_ew_alu_cvt_truncate
    reg2dp_d1_ew_alu_operand <= u_dual_reg_d1_ew_alu_operand
    reg2dp_d1_ew_alu_algo <= u_dual_reg_d1_ew_alu_algo
    reg2dp_d1_ew_mul_cvt_offset <= u_dual_reg_d1_ew_mul_cvt_offset
    reg2dp_d1_ew_mul_cvt_scale <= u_dual_reg_d1_ew_mul_cvt_scale
    reg2dp_d1_ew_mul_cvt_truncate <= u_dual_reg_d1_ew_mul_cvt_truncate
    reg2dp_d1_ew_mul_operand <= u_dual_reg_d1_ew_mul_operand
    reg2dp_d1_ew_truncate <= u_dual_reg_d1_ew_truncate
    reg2dp_d1_dst_base_addr_high <= u_dual_reg_d1_dst_base_addr_high
    reg2dp_d1_dst_base_addr_low <= u_dual_reg_d1_dst_base_addr_low
    reg2dp_d1_dst_batch_stride <= u_dual_reg_d1_dst_batch_stride
    reg2dp_d1_dst_line_stride <= u_dual_reg_d1_dst_line_stride
    reg2dp_d1_dst_surface_stride <= u_dual_reg_d1_dst_surface_stride
    reg2dp_d1_batch_number <= u_dual_reg_d1_batch_number
    csb_rresp_pd_w <= cat(lit(0, width: 1), csb_rresp_error, csb_rresp_rdat)
    csb_wresp_pd_w <= cat(lit(1, width: 1), csb_wresp_error, csb_wresp_rdat)
  end
end
