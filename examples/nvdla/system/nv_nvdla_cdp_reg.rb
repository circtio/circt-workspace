# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_reg.v:2 (fixed configuration)
class NvNvdlaCdpReg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_reg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :csb2cdp_req_pd, width: 63
  input :csb2cdp_req_pvld
  input :dp2reg_d0_out_saturation, width: 32
  input :dp2reg_d0_perf_lut_hybrid, width: 32
  input :dp2reg_d0_perf_lut_le_hit, width: 32
  input :dp2reg_d0_perf_lut_lo_hit, width: 32
  input :dp2reg_d0_perf_lut_oflow, width: 32
  input :dp2reg_d0_perf_lut_uflow, width: 32
  input :dp2reg_d0_perf_write_stall, width: 32
  input :dp2reg_d1_out_saturation, width: 32
  input :dp2reg_d1_perf_lut_hybrid, width: 32
  input :dp2reg_d1_perf_lut_le_hit, width: 32
  input :dp2reg_d1_perf_lut_lo_hit, width: 32
  input :dp2reg_d1_perf_lut_oflow, width: 32
  input :dp2reg_d1_perf_lut_uflow, width: 32
  input :dp2reg_d1_perf_write_stall, width: 32
  input :dp2reg_done
  input :dp2reg_inf_input_num, width: 32
  input :dp2reg_lut_data, width: 16
  input :dp2reg_nan_input_num, width: 32
  input :dp2reg_nan_output_num, width: 32
  output :cdp2csb_resp_pd, width: 34
  output :cdp2csb_resp_valid
  output :csb2cdp_req_prdy
  output :reg2dp_cya, width: 32
  output :reg2dp_datin_offset, width: 16
  output :reg2dp_datin_scale, width: 16
  output :reg2dp_datin_shifter, width: 5
  output :reg2dp_datout_offset, width: 32
  output :reg2dp_datout_scale, width: 16
  output :reg2dp_datout_shifter, width: 6
  output :reg2dp_dma_en
  output :reg2dp_dst_base_addr_high, width: 32
  output :reg2dp_dst_base_addr_low, width: 32
  output :reg2dp_dst_line_stride, width: 32
  output :reg2dp_dst_ram_type
  output :reg2dp_dst_surface_stride, width: 32
  output :reg2dp_input_data_type, width: 2
  output :reg2dp_interrupt_ptr
  output :reg2dp_lut_access_type
  output :reg2dp_lut_addr, width: 10
  output :reg2dp_lut_data, width: 16
  output :reg2dp_lut_data_trigger
  output :reg2dp_lut_en
  output :reg2dp_lut_hybrid_priority
  output :reg2dp_lut_le_end_high, width: 6
  output :reg2dp_lut_le_end_low, width: 32
  output :reg2dp_lut_le_function
  output :reg2dp_lut_le_index_offset, width: 8
  output :reg2dp_lut_le_index_select, width: 8
  output :reg2dp_lut_le_slope_oflow_scale, width: 16
  output :reg2dp_lut_le_slope_oflow_shift, width: 5
  output :reg2dp_lut_le_slope_uflow_scale, width: 16
  output :reg2dp_lut_le_slope_uflow_shift, width: 5
  output :reg2dp_lut_le_start_high, width: 6
  output :reg2dp_lut_le_start_low, width: 32
  output :reg2dp_lut_lo_end_high, width: 6
  output :reg2dp_lut_lo_end_low, width: 32
  output :reg2dp_lut_lo_index_select, width: 8
  output :reg2dp_lut_lo_slope_oflow_scale, width: 16
  output :reg2dp_lut_lo_slope_oflow_shift, width: 5
  output :reg2dp_lut_lo_slope_uflow_scale, width: 16
  output :reg2dp_lut_lo_slope_uflow_shift, width: 5
  output :reg2dp_lut_lo_start_high, width: 6
  output :reg2dp_lut_lo_start_low, width: 32
  output :reg2dp_lut_oflow_priority
  output :reg2dp_lut_table_id
  output :reg2dp_lut_uflow_priority
  output :reg2dp_mul_bypass
  output :reg2dp_nan_to_zero
  output :reg2dp_normalz_len, width: 2
  output :reg2dp_op_en
  output :reg2dp_sqsum_bypass
  output :slcg_op_en, width: 4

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
  wire :lut_end
  wire :reg2dp_d0_cya, width: 32
  wire :reg2dp_d0_datin_offset, width: 16
  wire :reg2dp_d0_datin_scale, width: 16
  wire :reg2dp_d0_datin_shifter, width: 5
  wire :reg2dp_d0_datout_offset, width: 32
  wire :reg2dp_d0_datout_scale, width: 16
  wire :reg2dp_d0_datout_shifter, width: 6
  wire :reg2dp_d0_dma_en
  wire :reg2dp_d0_dst_base_addr_high, width: 32
  wire :reg2dp_d0_dst_base_addr_low, width: 32
  wire :reg2dp_d0_dst_line_stride, width: 32
  wire :reg2dp_d0_dst_ram_type
  wire :reg2dp_d0_dst_surface_stride, width: 32
  wire :reg2dp_d0_input_data_type, width: 2
  wire :reg2dp_d0_lut_en
  wire :reg2dp_d0_mul_bypass
  wire :reg2dp_d0_nan_to_zero
  wire :reg2dp_d0_normalz_len, width: 2
  wire :reg2dp_d0_op_en_trigger
  wire :reg2dp_d0_sqsum_bypass
  wire :reg2dp_d1_cya, width: 32
  wire :reg2dp_d1_datin_offset, width: 16
  wire :reg2dp_d1_datin_scale, width: 16
  wire :reg2dp_d1_datin_shifter, width: 5
  wire :reg2dp_d1_datout_offset, width: 32
  wire :reg2dp_d1_datout_scale, width: 16
  wire :reg2dp_d1_datout_shifter, width: 6
  wire :reg2dp_d1_dma_en
  wire :reg2dp_d1_dst_base_addr_high, width: 32
  wire :reg2dp_d1_dst_base_addr_low, width: 32
  wire :reg2dp_d1_dst_line_stride, width: 32
  wire :reg2dp_d1_dst_ram_type
  wire :reg2dp_d1_dst_surface_stride, width: 32
  wire :reg2dp_d1_input_data_type, width: 2
  wire :reg2dp_d1_lut_en
  wire :reg2dp_d1_mul_bypass
  wire :reg2dp_d1_nan_to_zero
  wire :reg2dp_d1_normalz_len, width: 2
  wire :reg2dp_d1_op_en_trigger
  wire :reg2dp_d1_sqsum_bypass
  wire :reg2dp_lut_addr_trigger
  wire :reg2dp_lut_data_rd_trigger
  wire :reg2dp_lut_data_wr_trigger
  wire :reg2dp_op_en_reg_w, width: 3
  wire :reg2dp_producer
  wire :reg_offset, width: 24
  wire :reg_offset_wr, width: 32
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
  wire :slcg_op_en_d0, width: 4
  wire :dp2reg_consumer
  wire :dp2reg_d0_clr
  wire :dp2reg_d0_inf_input_num, width: 32
  wire :dp2reg_d0_inf_input_num_w, width: 32
  wire :dp2reg_d0_nan_input_num, width: 32
  wire :dp2reg_d0_nan_input_num_w, width: 32
  wire :dp2reg_d0_nan_output_num, width: 32
  wire :dp2reg_d0_nan_output_num_w, width: 32
  wire :dp2reg_d0_reg
  wire :dp2reg_d0_set
  wire :dp2reg_d1_clr
  wire :dp2reg_d1_inf_input_num, width: 32
  wire :dp2reg_d1_inf_input_num_w, width: 32
  wire :dp2reg_d1_nan_input_num, width: 32
  wire :dp2reg_d1_nan_input_num_w, width: 32
  wire :dp2reg_d1_nan_output_num, width: 32
  wire :dp2reg_d1_nan_output_num_w, width: 32
  wire :dp2reg_d1_reg
  wire :dp2reg_d1_set
  wire :dp2reg_lut_addr, width: 10
  wire :dp2reg_status_0, width: 2
  wire :dp2reg_status_1, width: 2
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
  wire :u_single_reg_lut_le_index_offset, width: 8
  wire :u_single_reg_lut_le_index_select, width: 8
  wire :u_single_reg_lut_lo_index_select, width: 8
  wire :u_single_reg_lut_le_end_high, width: 6
  wire :u_single_reg_lut_le_end_low, width: 32
  wire :u_single_reg_lut_le_slope_oflow_scale, width: 16
  wire :u_single_reg_lut_le_slope_uflow_scale, width: 16
  wire :u_single_reg_lut_le_slope_oflow_shift, width: 5
  wire :u_single_reg_lut_le_slope_uflow_shift, width: 5
  wire :u_single_reg_lut_le_start_high, width: 6
  wire :u_single_reg_lut_le_start_low, width: 32
  wire :u_single_reg_lut_lo_end_high, width: 6
  wire :u_single_reg_lut_lo_end_low, width: 32
  wire :u_single_reg_lut_lo_slope_oflow_scale, width: 16
  wire :u_single_reg_lut_lo_slope_uflow_scale, width: 16
  wire :u_single_reg_lut_lo_slope_oflow_shift, width: 5
  wire :u_single_reg_lut_lo_slope_uflow_shift, width: 5
  wire :u_single_reg_lut_lo_start_high, width: 6
  wire :u_single_reg_lut_lo_start_low, width: 32
  wire :u_dual_reg_d0_reg_rd_data, width: 32
  wire :u_dual_reg_d0_reg_offset, width: 12
  wire :u_dual_reg_d0_cya, width: 32
  wire :u_dual_reg_d0_input_data_type, width: 2
  wire :u_dual_reg_d0_datin_offset, width: 16
  wire :u_dual_reg_d0_datin_scale, width: 16
  wire :u_dual_reg_d0_datin_shifter, width: 5
  wire :u_dual_reg_d0_datout_offset, width: 32
  wire :u_dual_reg_d0_datout_scale, width: 16
  wire :u_dual_reg_d0_datout_shifter, width: 6
  wire :u_dual_reg_d0_dst_base_addr_high, width: 32
  wire :u_dual_reg_d0_dst_base_addr_low, width: 32
  wire :u_dual_reg_d0_dst_line_stride, width: 32
  wire :u_dual_reg_d0_dst_surface_stride, width: 32
  wire :u_dual_reg_d0_normalz_len, width: 2
  wire :u_dual_reg_d1_reg_rd_data, width: 32
  wire :u_dual_reg_d1_reg_offset, width: 12
  wire :u_dual_reg_d1_cya, width: 32
  wire :u_dual_reg_d1_input_data_type, width: 2
  wire :u_dual_reg_d1_datin_offset, width: 16
  wire :u_dual_reg_d1_datin_scale, width: 16
  wire :u_dual_reg_d1_datin_shifter, width: 5
  wire :u_dual_reg_d1_datout_offset, width: 32
  wire :u_dual_reg_d1_datout_scale, width: 16
  wire :u_dual_reg_d1_datout_shifter, width: 6
  wire :u_dual_reg_d1_dst_base_addr_high, width: 32
  wire :u_dual_reg_d1_dst_base_addr_low, width: 32
  wire :u_dual_reg_d1_dst_line_stride, width: 32
  wire :u_dual_reg_d1_dst_surface_stride, width: 32
  wire :u_dual_reg_d1_normalz_len, width: 2

  instance :u_single_reg, NvNvdlaCdpRegSingle
  port [:u_single_reg, :reg_rd_data] => :u_single_reg_reg_rd_data
  port :u_single_reg_reg_offset => [:u_single_reg, :reg_offset]
  port :s_reg_wr_data => [:u_single_reg, :reg_wr_data]
  port :s_reg_wr_en => [:u_single_reg, :reg_wr_en]
  port :nvdla_core_clk => [:u_single_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_single_reg, :nvdla_core_rstn]
  port [:u_single_reg, :lut_access_type] => :reg2dp_lut_access_type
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
  port [:u_single_reg, :lut_le_end_high] => :u_single_reg_lut_le_end_high
  port [:u_single_reg, :lut_le_end_low] => :u_single_reg_lut_le_end_low
  port [:u_single_reg, :lut_le_slope_oflow_scale] => :u_single_reg_lut_le_slope_oflow_scale
  port [:u_single_reg, :lut_le_slope_uflow_scale] => :u_single_reg_lut_le_slope_uflow_scale
  port [:u_single_reg, :lut_le_slope_oflow_shift] => :u_single_reg_lut_le_slope_oflow_shift
  port [:u_single_reg, :lut_le_slope_uflow_shift] => :u_single_reg_lut_le_slope_uflow_shift
  port [:u_single_reg, :lut_le_start_high] => :u_single_reg_lut_le_start_high
  port [:u_single_reg, :lut_le_start_low] => :u_single_reg_lut_le_start_low
  port [:u_single_reg, :lut_lo_end_high] => :u_single_reg_lut_lo_end_high
  port [:u_single_reg, :lut_lo_end_low] => :u_single_reg_lut_lo_end_low
  port [:u_single_reg, :lut_lo_slope_oflow_scale] => :u_single_reg_lut_lo_slope_oflow_scale
  port [:u_single_reg, :lut_lo_slope_uflow_scale] => :u_single_reg_lut_lo_slope_uflow_scale
  port [:u_single_reg, :lut_lo_slope_oflow_shift] => :u_single_reg_lut_lo_slope_oflow_shift
  port [:u_single_reg, :lut_lo_slope_uflow_shift] => :u_single_reg_lut_lo_slope_uflow_shift
  port [:u_single_reg, :lut_lo_start_high] => :u_single_reg_lut_lo_start_high
  port [:u_single_reg, :lut_lo_start_low] => :u_single_reg_lut_lo_start_low
  port [:u_single_reg, :producer] => :reg2dp_producer
  port :dp2reg_lut_addr => [:u_single_reg, :lut_addr]
  port :dp2reg_lut_data => [:u_single_reg, :lut_data]
  port :dp2reg_consumer => [:u_single_reg, :consumer]
  port :dp2reg_status_0 => [:u_single_reg, :status_0]
  port :dp2reg_status_1 => [:u_single_reg, :status_1]

  instance :u_dual_reg_d0, NvNvdlaCdpRegDual
  port [:u_dual_reg_d0, :reg_rd_data] => :u_dual_reg_d0_reg_rd_data
  port :u_dual_reg_d0_reg_offset => [:u_dual_reg_d0, :reg_offset]
  port :d0_reg_wr_data => [:u_dual_reg_d0, :reg_wr_data]
  port :d0_reg_wr_en => [:u_dual_reg_d0, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d0, :nvdla_core_rstn]
  port [:u_dual_reg_d0, :cya] => :u_dual_reg_d0_cya
  port [:u_dual_reg_d0, :input_data_type] => :u_dual_reg_d0_input_data_type
  port [:u_dual_reg_d0, :datin_offset] => :u_dual_reg_d0_datin_offset
  port [:u_dual_reg_d0, :datin_scale] => :u_dual_reg_d0_datin_scale
  port [:u_dual_reg_d0, :datin_shifter] => :u_dual_reg_d0_datin_shifter
  port [:u_dual_reg_d0, :datout_offset] => :u_dual_reg_d0_datout_offset
  port [:u_dual_reg_d0, :datout_scale] => :u_dual_reg_d0_datout_scale
  port [:u_dual_reg_d0, :datout_shifter] => :u_dual_reg_d0_datout_shifter
  port [:u_dual_reg_d0, :dst_base_addr_high] => :u_dual_reg_d0_dst_base_addr_high
  port [:u_dual_reg_d0, :dst_base_addr_low] => :u_dual_reg_d0_dst_base_addr_low
  port [:u_dual_reg_d0, :dst_ram_type] => :reg2dp_d0_dst_ram_type
  port [:u_dual_reg_d0, :dst_line_stride] => :u_dual_reg_d0_dst_line_stride
  port [:u_dual_reg_d0, :dst_surface_stride] => :u_dual_reg_d0_dst_surface_stride
  port [:u_dual_reg_d0, :mul_bypass] => :reg2dp_d0_mul_bypass
  port [:u_dual_reg_d0, :sqsum_bypass] => :reg2dp_d0_sqsum_bypass
  port [:u_dual_reg_d0, :normalz_len] => :u_dual_reg_d0_normalz_len
  port [:u_dual_reg_d0, :nan_to_zero] => :reg2dp_d0_nan_to_zero
  port [:u_dual_reg_d0, :op_en_trigger] => :reg2dp_d0_op_en_trigger
  port [:u_dual_reg_d0, :dma_en] => :reg2dp_d0_dma_en
  port [:u_dual_reg_d0, :lut_en] => :reg2dp_d0_lut_en
  port :dp2reg_d0_inf_input_num => [:u_dual_reg_d0, :inf_input_num]
  port :dp2reg_d0_nan_input_num => [:u_dual_reg_d0, :nan_input_num]
  port :dp2reg_d0_nan_output_num => [:u_dual_reg_d0, :nan_output_num]
  port :reg2dp_d0_op_en => [:u_dual_reg_d0, :op_en]
  port :dp2reg_d0_out_saturation => [:u_dual_reg_d0, :out_saturation]
  port :dp2reg_d0_perf_lut_hybrid => [:u_dual_reg_d0, :perf_lut_hybrid]
  port :dp2reg_d0_perf_lut_le_hit => [:u_dual_reg_d0, :perf_lut_le_hit]
  port :dp2reg_d0_perf_lut_lo_hit => [:u_dual_reg_d0, :perf_lut_lo_hit]
  port :dp2reg_d0_perf_lut_oflow => [:u_dual_reg_d0, :perf_lut_oflow]
  port :dp2reg_d0_perf_lut_uflow => [:u_dual_reg_d0, :perf_lut_uflow]
  port :dp2reg_d0_perf_write_stall => [:u_dual_reg_d0, :perf_write_stall]

  instance :u_dual_reg_d1, NvNvdlaCdpRegDual
  port [:u_dual_reg_d1, :reg_rd_data] => :u_dual_reg_d1_reg_rd_data
  port :u_dual_reg_d1_reg_offset => [:u_dual_reg_d1, :reg_offset]
  port :d1_reg_wr_data => [:u_dual_reg_d1, :reg_wr_data]
  port :d1_reg_wr_en => [:u_dual_reg_d1, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d1, :nvdla_core_rstn]
  port [:u_dual_reg_d1, :cya] => :u_dual_reg_d1_cya
  port [:u_dual_reg_d1, :input_data_type] => :u_dual_reg_d1_input_data_type
  port [:u_dual_reg_d1, :datin_offset] => :u_dual_reg_d1_datin_offset
  port [:u_dual_reg_d1, :datin_scale] => :u_dual_reg_d1_datin_scale
  port [:u_dual_reg_d1, :datin_shifter] => :u_dual_reg_d1_datin_shifter
  port [:u_dual_reg_d1, :datout_offset] => :u_dual_reg_d1_datout_offset
  port [:u_dual_reg_d1, :datout_scale] => :u_dual_reg_d1_datout_scale
  port [:u_dual_reg_d1, :datout_shifter] => :u_dual_reg_d1_datout_shifter
  port [:u_dual_reg_d1, :dst_base_addr_high] => :u_dual_reg_d1_dst_base_addr_high
  port [:u_dual_reg_d1, :dst_base_addr_low] => :u_dual_reg_d1_dst_base_addr_low
  port [:u_dual_reg_d1, :dst_ram_type] => :reg2dp_d1_dst_ram_type
  port [:u_dual_reg_d1, :dst_line_stride] => :u_dual_reg_d1_dst_line_stride
  port [:u_dual_reg_d1, :dst_surface_stride] => :u_dual_reg_d1_dst_surface_stride
  port [:u_dual_reg_d1, :mul_bypass] => :reg2dp_d1_mul_bypass
  port [:u_dual_reg_d1, :sqsum_bypass] => :reg2dp_d1_sqsum_bypass
  port [:u_dual_reg_d1, :normalz_len] => :u_dual_reg_d1_normalz_len
  port [:u_dual_reg_d1, :nan_to_zero] => :reg2dp_d1_nan_to_zero
  port [:u_dual_reg_d1, :op_en_trigger] => :reg2dp_d1_op_en_trigger
  port [:u_dual_reg_d1, :dma_en] => :reg2dp_d1_dma_en
  port [:u_dual_reg_d1, :lut_en] => :reg2dp_d1_lut_en
  port :dp2reg_d1_inf_input_num => [:u_dual_reg_d1, :inf_input_num]
  port :dp2reg_d1_nan_input_num => [:u_dual_reg_d1, :nan_input_num]
  port :dp2reg_d1_nan_output_num => [:u_dual_reg_d1, :nan_output_num]
  port :reg2dp_d1_op_en => [:u_dual_reg_d1, :op_en]
  port :dp2reg_d1_out_saturation => [:u_dual_reg_d1, :out_saturation]
  port :dp2reg_d1_perf_lut_hybrid => [:u_dual_reg_d1, :perf_lut_hybrid]
  port :dp2reg_d1_perf_lut_le_hit => [:u_dual_reg_d1, :perf_lut_le_hit]
  port :dp2reg_d1_perf_lut_lo_hit => [:u_dual_reg_d1, :perf_lut_lo_hit]
  port :dp2reg_d1_perf_lut_oflow => [:u_dual_reg_d1, :perf_lut_oflow]
  port :dp2reg_d1_perf_lut_uflow => [:u_dual_reg_d1, :perf_lut_uflow]
  port :dp2reg_d1_perf_write_stall => [:u_dual_reg_d1, :perf_write_stall]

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
    req_pvld <= csb2cdp_req_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pd: 0 } do
    req_pd <= case_expr(csb2cdp_req_pvld, {
      1 => csb2cdp_req_pd,
      0 => req_pd
    }, default: lit(0, width: 63), width: 63)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp2csb_resp_pd: 0 } do
    cdp2csb_resp_pd <= mux(reg_rd_en, csb_rresp_pd_w, mux((reg_wr_en & req_nposted), csb_wresp_pd_w, cdp2csb_resp_pd))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cdp2csb_resp_valid: 0 } do
    cdp2csb_resp_valid <= ((reg_wr_en & req_nposted) | reg_rd_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_lut_addr: 0 } do
    _dp2reg_lut_addr_1 = mux((reg2dp_lut_data_wr_trigger | reg2dp_lut_data_rd_trigger), mux(lut_end, dp2reg_lut_addr, (dp2reg_lut_addr + lit(1, width: 10)).resize(10)), dp2reg_lut_addr)
    dp2reg_lut_addr <= mux(reg2dp_lut_addr_trigger, s_reg_wr_data[9..0], _dp2reg_lut_addr_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_nan_input_num: 0 } do
    dp2reg_d0_nan_input_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_nan_input_num_w,
      0 => dp2reg_d0_nan_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_inf_input_num: 0 } do
    dp2reg_d0_inf_input_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_inf_input_num_w,
      0 => dp2reg_d0_inf_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_nan_output_num: 0 } do
    dp2reg_d0_nan_output_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_nan_output_num_w,
      0 => dp2reg_d0_nan_output_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_nan_input_num: 0 } do
    dp2reg_d1_nan_input_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_nan_input_num_w,
      0 => dp2reg_d1_nan_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_inf_input_num: 0 } do
    dp2reg_d1_inf_input_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_inf_input_num_w,
      0 => dp2reg_d1_inf_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_nan_output_num: 0 } do
    dp2reg_d1_nan_output_num <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_nan_output_num_w,
      0 => dp2reg_d1_nan_output_num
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
    select_s <= (reg_offset[11..0].resize(32) < lit(72, width: 32))
    select_d0 <= (reg_offset[11..0].resize(32).uge(lit(72, width: 32)) & (reg2dp_producer == lit(0, width: 1)))
    select_d1 <= (reg_offset[11..0].resize(32).uge(lit(72, width: 32)) & (reg2dp_producer == lit(1, width: 1)))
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
    csb2cdp_req_prdy <= lit(1, width: 1)
    reg_offset <= cat(req_addr, lit(0, width: 2))
    reg_wr_data <= req_wdat
    reg_wr_en <= (req_pvld & req_write)
    reg_rd_en <= (req_pvld & (~req_write))
    csb_rresp_rdat <= reg_rd_data
    csb_rresp_error <= lit(0, width: 1)
    csb_wresp_rdat <= lit(0, width: 32)
    csb_wresp_error <= lit(0, width: 1)
    reg2dp_cya <= mux(dp2reg_consumer, reg2dp_d1_cya, reg2dp_d0_cya)
    reg2dp_input_data_type <= mux(dp2reg_consumer, reg2dp_d1_input_data_type, reg2dp_d0_input_data_type)
    reg2dp_datin_offset <= mux(dp2reg_consumer, reg2dp_d1_datin_offset, reg2dp_d0_datin_offset)
    reg2dp_datin_scale <= mux(dp2reg_consumer, reg2dp_d1_datin_scale, reg2dp_d0_datin_scale)
    reg2dp_datin_shifter <= mux(dp2reg_consumer, reg2dp_d1_datin_shifter, reg2dp_d0_datin_shifter)
    reg2dp_datout_offset <= mux(dp2reg_consumer, reg2dp_d1_datout_offset, reg2dp_d0_datout_offset)
    reg2dp_datout_scale <= mux(dp2reg_consumer, reg2dp_d1_datout_scale, reg2dp_d0_datout_scale)
    reg2dp_datout_shifter <= mux(dp2reg_consumer, reg2dp_d1_datout_shifter, reg2dp_d0_datout_shifter)
    reg2dp_dst_base_addr_high <= mux(dp2reg_consumer, reg2dp_d1_dst_base_addr_high, reg2dp_d0_dst_base_addr_high)
    reg2dp_dst_base_addr_low <= mux(dp2reg_consumer, reg2dp_d1_dst_base_addr_low, reg2dp_d0_dst_base_addr_low)
    reg2dp_dst_ram_type <= mux(dp2reg_consumer, reg2dp_d1_dst_ram_type, reg2dp_d0_dst_ram_type)
    reg2dp_dst_line_stride <= mux(dp2reg_consumer, reg2dp_d1_dst_line_stride, reg2dp_d0_dst_line_stride)
    reg2dp_dst_surface_stride <= mux(dp2reg_consumer, reg2dp_d1_dst_surface_stride, reg2dp_d0_dst_surface_stride)
    reg2dp_mul_bypass <= mux(dp2reg_consumer, reg2dp_d1_mul_bypass, reg2dp_d0_mul_bypass)
    reg2dp_sqsum_bypass <= mux(dp2reg_consumer, reg2dp_d1_sqsum_bypass, reg2dp_d0_sqsum_bypass)
    reg2dp_normalz_len <= mux(dp2reg_consumer, reg2dp_d1_normalz_len, reg2dp_d0_normalz_len)
    reg2dp_nan_to_zero <= mux(dp2reg_consumer, reg2dp_d1_nan_to_zero, reg2dp_d0_nan_to_zero)
    reg2dp_dma_en <= mux(dp2reg_consumer, reg2dp_d1_dma_en, reg2dp_d0_dma_en)
    reg2dp_lut_en <= mux(dp2reg_consumer, reg2dp_d1_lut_en, reg2dp_d0_lut_en)
    reg2dp_lut_data <= reg_wr_data[15..0]
    reg2dp_interrupt_ptr <= dp2reg_consumer
    reg_offset_wr <= cat(lit(0, width: 20), s_reg_offset[11..0])
    reg2dp_lut_data_wr_trigger <= (((reg_offset_wr == lit(12, width: 32)) & s_reg_wr_en) & (reg2dp_lut_access_type == lit(1, width: 1)))
    reg2dp_lut_data_rd_trigger <= (((reg_offset_wr == lit(12, width: 32)) & (reg_rd_en & select_s)) & (reg2dp_lut_access_type == lit(0, width: 1)))
    lut_end <= (dp2reg_lut_addr == mux(reg2dp_lut_table_id, lit(0x100, width: 10), lit(64, width: 10)))
    reg2dp_lut_addr <= dp2reg_lut_addr
    dp2reg_d0_set <= (reg2dp_d0_op_en & (~reg2dp_d0_op_en_w))
    dp2reg_d0_clr <= ((~reg2dp_d0_op_en) & reg2dp_d0_op_en_w)
    dp2reg_d0_reg <= (reg2dp_d0_op_en ^ reg2dp_d0_op_en_w)
    dp2reg_d1_set <= (reg2dp_d1_op_en & (~reg2dp_d1_op_en_w))
    dp2reg_d1_clr <= ((~reg2dp_d1_op_en) & reg2dp_d1_op_en_w)
    dp2reg_d1_reg <= (reg2dp_d1_op_en ^ reg2dp_d1_op_en_w)
    dp2reg_d0_nan_input_num_w <= mux(dp2reg_d0_set, dp2reg_nan_input_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_nan_input_num))
    dp2reg_d0_inf_input_num_w <= mux(dp2reg_d0_set, dp2reg_inf_input_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_inf_input_num))
    dp2reg_d0_nan_output_num_w <= mux(dp2reg_d0_set, dp2reg_nan_output_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_nan_output_num))
    dp2reg_d1_nan_input_num_w <= mux(dp2reg_d1_set, dp2reg_nan_input_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_nan_input_num))
    dp2reg_d1_inf_input_num_w <= mux(dp2reg_d1_set, dp2reg_inf_input_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_inf_input_num))
    dp2reg_d1_nan_output_num_w <= mux(dp2reg_d1_set, dp2reg_nan_output_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_nan_output_num))
    s_reg_rd_data <= u_single_reg_reg_rd_data
    u_single_reg_reg_offset <= s_reg_offset[11..0]
    reg2dp_lut_le_index_offset <= u_single_reg_lut_le_index_offset
    reg2dp_lut_le_index_select <= u_single_reg_lut_le_index_select
    reg2dp_lut_lo_index_select <= u_single_reg_lut_lo_index_select
    reg2dp_lut_le_end_high <= u_single_reg_lut_le_end_high
    reg2dp_lut_le_end_low <= u_single_reg_lut_le_end_low
    reg2dp_lut_le_slope_oflow_scale <= u_single_reg_lut_le_slope_oflow_scale
    reg2dp_lut_le_slope_uflow_scale <= u_single_reg_lut_le_slope_uflow_scale
    reg2dp_lut_le_slope_oflow_shift <= u_single_reg_lut_le_slope_oflow_shift
    reg2dp_lut_le_slope_uflow_shift <= u_single_reg_lut_le_slope_uflow_shift
    reg2dp_lut_le_start_high <= u_single_reg_lut_le_start_high
    reg2dp_lut_le_start_low <= u_single_reg_lut_le_start_low
    reg2dp_lut_lo_end_high <= u_single_reg_lut_lo_end_high
    reg2dp_lut_lo_end_low <= u_single_reg_lut_lo_end_low
    reg2dp_lut_lo_slope_oflow_scale <= u_single_reg_lut_lo_slope_oflow_scale
    reg2dp_lut_lo_slope_uflow_scale <= u_single_reg_lut_lo_slope_uflow_scale
    reg2dp_lut_lo_slope_oflow_shift <= u_single_reg_lut_lo_slope_oflow_shift
    reg2dp_lut_lo_slope_uflow_shift <= u_single_reg_lut_lo_slope_uflow_shift
    reg2dp_lut_lo_start_high <= u_single_reg_lut_lo_start_high
    reg2dp_lut_lo_start_low <= u_single_reg_lut_lo_start_low
    d0_reg_rd_data <= u_dual_reg_d0_reg_rd_data
    u_dual_reg_d0_reg_offset <= d0_reg_offset[11..0]
    reg2dp_d0_cya <= u_dual_reg_d0_cya
    reg2dp_d0_input_data_type <= u_dual_reg_d0_input_data_type
    reg2dp_d0_datin_offset <= u_dual_reg_d0_datin_offset
    reg2dp_d0_datin_scale <= u_dual_reg_d0_datin_scale
    reg2dp_d0_datin_shifter <= u_dual_reg_d0_datin_shifter
    reg2dp_d0_datout_offset <= u_dual_reg_d0_datout_offset
    reg2dp_d0_datout_scale <= u_dual_reg_d0_datout_scale
    reg2dp_d0_datout_shifter <= u_dual_reg_d0_datout_shifter
    reg2dp_d0_dst_base_addr_high <= u_dual_reg_d0_dst_base_addr_high
    reg2dp_d0_dst_base_addr_low <= u_dual_reg_d0_dst_base_addr_low
    reg2dp_d0_dst_line_stride <= u_dual_reg_d0_dst_line_stride
    reg2dp_d0_dst_surface_stride <= u_dual_reg_d0_dst_surface_stride
    reg2dp_d0_normalz_len <= u_dual_reg_d0_normalz_len
    d1_reg_rd_data <= u_dual_reg_d1_reg_rd_data
    u_dual_reg_d1_reg_offset <= d1_reg_offset[11..0]
    reg2dp_d1_cya <= u_dual_reg_d1_cya
    reg2dp_d1_input_data_type <= u_dual_reg_d1_input_data_type
    reg2dp_d1_datin_offset <= u_dual_reg_d1_datin_offset
    reg2dp_d1_datin_scale <= u_dual_reg_d1_datin_scale
    reg2dp_d1_datin_shifter <= u_dual_reg_d1_datin_shifter
    reg2dp_d1_datout_offset <= u_dual_reg_d1_datout_offset
    reg2dp_d1_datout_scale <= u_dual_reg_d1_datout_scale
    reg2dp_d1_datout_shifter <= u_dual_reg_d1_datout_shifter
    reg2dp_d1_dst_base_addr_high <= u_dual_reg_d1_dst_base_addr_high
    reg2dp_d1_dst_base_addr_low <= u_dual_reg_d1_dst_base_addr_low
    reg2dp_d1_dst_line_stride <= u_dual_reg_d1_dst_line_stride
    reg2dp_d1_dst_surface_stride <= u_dual_reg_d1_dst_surface_stride
    reg2dp_d1_normalz_len <= u_dual_reg_d1_normalz_len
    csb_rresp_pd_w <= cat(lit(0, width: 1), csb_rresp_error, csb_rresp_rdat)
    csb_wresp_pd_w <= cat(lit(1, width: 1), csb_wresp_error, csb_wresp_rdat)
  end
end
