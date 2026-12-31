# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_RDMA_reg.v:2 (fixed configuration)
class NvNvdlaSdpRdmaReg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_RDMA_reg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :csb2sdp_rdma_req_pd, width: 63
  input :csb2sdp_rdma_req_pvld
  input :dp2reg_brdma_stall, width: 32
  input :dp2reg_done
  input :dp2reg_erdma_stall, width: 32
  input :dp2reg_mrdma_stall, width: 32
  input :dp2reg_nrdma_stall, width: 32
  input :dp2reg_status_inf_input_num, width: 32
  input :dp2reg_status_nan_input_num, width: 32
  output :csb2sdp_rdma_req_prdy
  output :reg2dp_batch_number, width: 5
  output :reg2dp_bn_base_addr_high, width: 32
  output :reg2dp_bn_base_addr_low, width: 32
  output :reg2dp_bn_batch_stride, width: 32
  output :reg2dp_bn_line_stride, width: 32
  output :reg2dp_bn_surface_stride, width: 32
  output :reg2dp_brdma_data_mode
  output :reg2dp_brdma_data_size
  output :reg2dp_brdma_data_use, width: 2
  output :reg2dp_brdma_disable
  output :reg2dp_brdma_ram_type
  output :reg2dp_bs_base_addr_high, width: 32
  output :reg2dp_bs_base_addr_low, width: 32
  output :reg2dp_bs_batch_stride, width: 32
  output :reg2dp_bs_line_stride, width: 32
  output :reg2dp_bs_surface_stride, width: 32
  output :reg2dp_channel, width: 13
  output :reg2dp_erdma_data_mode
  output :reg2dp_erdma_data_size
  output :reg2dp_erdma_data_use, width: 2
  output :reg2dp_erdma_disable
  output :reg2dp_erdma_ram_type
  output :reg2dp_ew_base_addr_high, width: 32
  output :reg2dp_ew_base_addr_low, width: 32
  output :reg2dp_ew_batch_stride, width: 32
  output :reg2dp_ew_line_stride, width: 32
  output :reg2dp_ew_surface_stride, width: 32
  output :reg2dp_flying_mode
  output :reg2dp_height, width: 13
  output :reg2dp_in_precision, width: 2
  output :reg2dp_nrdma_data_mode
  output :reg2dp_nrdma_data_size
  output :reg2dp_nrdma_data_use, width: 2
  output :reg2dp_nrdma_disable
  output :reg2dp_nrdma_ram_type
  output :reg2dp_op_en
  output :reg2dp_out_precision, width: 2
  output :reg2dp_perf_dma_en
  output :reg2dp_perf_nan_inf_count_en
  output :reg2dp_proc_precision, width: 2
  output :reg2dp_src_base_addr_high, width: 32
  output :reg2dp_src_base_addr_low, width: 32
  output :reg2dp_src_line_stride, width: 32
  output :reg2dp_src_ram_type
  output :reg2dp_src_surface_stride, width: 32
  output :reg2dp_width, width: 13
  output :reg2dp_winograd
  output :sdp_rdma2csb_resp_pd, width: 34
  output :sdp_rdma2csb_resp_valid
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
  wire :dp2reg_d0_brdma_stall_w, width: 32
  wire :dp2reg_d0_erdma_stall_w, width: 32
  wire :dp2reg_d0_mrdma_stall_w, width: 32
  wire :dp2reg_d0_nrdma_stall_w, width: 32
  wire :dp2reg_d0_status_inf_input_num_w, width: 32
  wire :dp2reg_d0_status_nan_input_num_w, width: 32
  wire :dp2reg_d1_brdma_stall_w, width: 32
  wire :dp2reg_d1_erdma_stall_w, width: 32
  wire :dp2reg_d1_mrdma_stall_w, width: 32
  wire :dp2reg_d1_nrdma_stall_w, width: 32
  wire :dp2reg_d1_status_inf_input_num_w, width: 32
  wire :dp2reg_d1_status_nan_input_num_w, width: 32
  wire :reg2dp_d0_batch_number, width: 5
  wire :reg2dp_d0_bn_base_addr_high, width: 32
  wire :reg2dp_d0_bn_base_addr_low, width: 32
  wire :reg2dp_d0_bn_batch_stride, width: 32
  wire :reg2dp_d0_bn_line_stride, width: 32
  wire :reg2dp_d0_bn_surface_stride, width: 32
  wire :reg2dp_d0_brdma_data_mode
  wire :reg2dp_d0_brdma_data_size
  wire :reg2dp_d0_brdma_data_use, width: 2
  wire :reg2dp_d0_brdma_disable
  wire :reg2dp_d0_brdma_ram_type
  wire :reg2dp_d0_bs_base_addr_high, width: 32
  wire :reg2dp_d0_bs_base_addr_low, width: 32
  wire :reg2dp_d0_bs_batch_stride, width: 32
  wire :reg2dp_d0_bs_line_stride, width: 32
  wire :reg2dp_d0_bs_surface_stride, width: 32
  wire :reg2dp_d0_channel, width: 13
  wire :reg2dp_d0_erdma_data_mode
  wire :reg2dp_d0_erdma_data_size
  wire :reg2dp_d0_erdma_data_use, width: 2
  wire :reg2dp_d0_erdma_disable
  wire :reg2dp_d0_erdma_ram_type
  wire :reg2dp_d0_ew_base_addr_high, width: 32
  wire :reg2dp_d0_ew_base_addr_low, width: 32
  wire :reg2dp_d0_ew_batch_stride, width: 32
  wire :reg2dp_d0_ew_line_stride, width: 32
  wire :reg2dp_d0_ew_surface_stride, width: 32
  wire :reg2dp_d0_flying_mode
  wire :reg2dp_d0_height, width: 13
  wire :reg2dp_d0_in_precision, width: 2
  wire :reg2dp_d0_nrdma_data_mode
  wire :reg2dp_d0_nrdma_data_size
  wire :reg2dp_d0_nrdma_data_use, width: 2
  wire :reg2dp_d0_nrdma_disable
  wire :reg2dp_d0_nrdma_ram_type
  wire :reg2dp_d0_op_en_trigger
  wire :reg2dp_d0_out_precision, width: 2
  wire :reg2dp_d0_perf_dma_en
  wire :reg2dp_d0_perf_nan_inf_count_en
  wire :reg2dp_d0_proc_precision, width: 2
  wire :reg2dp_d0_src_base_addr_high, width: 32
  wire :reg2dp_d0_src_base_addr_low, width: 32
  wire :reg2dp_d0_src_line_stride, width: 32
  wire :reg2dp_d0_src_ram_type
  wire :reg2dp_d0_src_surface_stride, width: 32
  wire :reg2dp_d0_width, width: 13
  wire :reg2dp_d0_winograd
  wire :reg2dp_d1_batch_number, width: 5
  wire :reg2dp_d1_bn_base_addr_high, width: 32
  wire :reg2dp_d1_bn_base_addr_low, width: 32
  wire :reg2dp_d1_bn_batch_stride, width: 32
  wire :reg2dp_d1_bn_line_stride, width: 32
  wire :reg2dp_d1_bn_surface_stride, width: 32
  wire :reg2dp_d1_brdma_data_mode
  wire :reg2dp_d1_brdma_data_size
  wire :reg2dp_d1_brdma_data_use, width: 2
  wire :reg2dp_d1_brdma_disable
  wire :reg2dp_d1_brdma_ram_type
  wire :reg2dp_d1_bs_base_addr_high, width: 32
  wire :reg2dp_d1_bs_base_addr_low, width: 32
  wire :reg2dp_d1_bs_batch_stride, width: 32
  wire :reg2dp_d1_bs_line_stride, width: 32
  wire :reg2dp_d1_bs_surface_stride, width: 32
  wire :reg2dp_d1_channel, width: 13
  wire :reg2dp_d1_erdma_data_mode
  wire :reg2dp_d1_erdma_data_size
  wire :reg2dp_d1_erdma_data_use, width: 2
  wire :reg2dp_d1_erdma_disable
  wire :reg2dp_d1_erdma_ram_type
  wire :reg2dp_d1_ew_base_addr_high, width: 32
  wire :reg2dp_d1_ew_base_addr_low, width: 32
  wire :reg2dp_d1_ew_batch_stride, width: 32
  wire :reg2dp_d1_ew_line_stride, width: 32
  wire :reg2dp_d1_ew_surface_stride, width: 32
  wire :reg2dp_d1_flying_mode
  wire :reg2dp_d1_height, width: 13
  wire :reg2dp_d1_in_precision, width: 2
  wire :reg2dp_d1_nrdma_data_mode
  wire :reg2dp_d1_nrdma_data_size
  wire :reg2dp_d1_nrdma_data_use, width: 2
  wire :reg2dp_d1_nrdma_disable
  wire :reg2dp_d1_nrdma_ram_type
  wire :reg2dp_d1_op_en_trigger
  wire :reg2dp_d1_out_precision, width: 2
  wire :reg2dp_d1_perf_dma_en
  wire :reg2dp_d1_perf_nan_inf_count_en
  wire :reg2dp_d1_proc_precision, width: 2
  wire :reg2dp_d1_src_base_addr_high, width: 32
  wire :reg2dp_d1_src_base_addr_low, width: 32
  wire :reg2dp_d1_src_line_stride, width: 32
  wire :reg2dp_d1_src_ram_type
  wire :reg2dp_d1_src_surface_stride, width: 32
  wire :reg2dp_d1_width, width: 13
  wire :reg2dp_d1_winograd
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
  wire :slcg_op_en_d0, width: 4
  wire :dp2reg_consumer
  wire :dp2reg_d0_brdma_stall, width: 32
  wire :dp2reg_d0_clr
  wire :dp2reg_d0_erdma_stall, width: 32
  wire :dp2reg_d0_mrdma_stall, width: 32
  wire :dp2reg_d0_nrdma_stall, width: 32
  wire :dp2reg_d0_reg
  wire :dp2reg_d0_set
  wire :dp2reg_d0_status_inf_input_num, width: 32
  wire :dp2reg_d0_status_nan_input_num, width: 32
  wire :dp2reg_d1_brdma_stall, width: 32
  wire :dp2reg_d1_clr
  wire :dp2reg_d1_erdma_stall, width: 32
  wire :dp2reg_d1_mrdma_stall, width: 32
  wire :dp2reg_d1_nrdma_stall, width: 32
  wire :dp2reg_d1_reg
  wire :dp2reg_d1_set
  wire :dp2reg_d1_status_inf_input_num, width: 32
  wire :dp2reg_d1_status_nan_input_num, width: 32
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
  wire :u_dual_reg_d0_reg_rd_data, width: 32
  wire :u_dual_reg_d0_reg_offset, width: 12
  wire :u_dual_reg_d0_bn_base_addr_high, width: 32
  wire :u_dual_reg_d0_bn_base_addr_low, width: 32
  wire :u_dual_reg_d0_bn_batch_stride, width: 32
  wire :u_dual_reg_d0_bn_line_stride, width: 32
  wire :u_dual_reg_d0_bn_surface_stride, width: 32
  wire :u_dual_reg_d0_brdma_data_use, width: 2
  wire :u_dual_reg_d0_bs_base_addr_high, width: 32
  wire :u_dual_reg_d0_bs_base_addr_low, width: 32
  wire :u_dual_reg_d0_bs_batch_stride, width: 32
  wire :u_dual_reg_d0_bs_line_stride, width: 32
  wire :u_dual_reg_d0_bs_surface_stride, width: 32
  wire :u_dual_reg_d0_channel, width: 13
  wire :u_dual_reg_d0_height, width: 13
  wire :u_dual_reg_d0_width, width: 13
  wire :u_dual_reg_d0_erdma_data_use, width: 2
  wire :u_dual_reg_d0_ew_base_addr_high, width: 32
  wire :u_dual_reg_d0_ew_base_addr_low, width: 32
  wire :u_dual_reg_d0_ew_batch_stride, width: 32
  wire :u_dual_reg_d0_ew_line_stride, width: 32
  wire :u_dual_reg_d0_ew_surface_stride, width: 32
  wire :u_dual_reg_d0_batch_number, width: 5
  wire :u_dual_reg_d0_in_precision, width: 2
  wire :u_dual_reg_d0_out_precision, width: 2
  wire :u_dual_reg_d0_proc_precision, width: 2
  wire :u_dual_reg_d0_nrdma_data_use, width: 2
  wire :u_dual_reg_d0_src_base_addr_high, width: 32
  wire :u_dual_reg_d0_src_base_addr_low, width: 32
  wire :u_dual_reg_d0_src_line_stride, width: 32
  wire :u_dual_reg_d0_src_surface_stride, width: 32
  wire :u_dual_reg_d1_reg_rd_data, width: 32
  wire :u_dual_reg_d1_reg_offset, width: 12
  wire :u_dual_reg_d1_bn_base_addr_high, width: 32
  wire :u_dual_reg_d1_bn_base_addr_low, width: 32
  wire :u_dual_reg_d1_bn_batch_stride, width: 32
  wire :u_dual_reg_d1_bn_line_stride, width: 32
  wire :u_dual_reg_d1_bn_surface_stride, width: 32
  wire :u_dual_reg_d1_brdma_data_use, width: 2
  wire :u_dual_reg_d1_bs_base_addr_high, width: 32
  wire :u_dual_reg_d1_bs_base_addr_low, width: 32
  wire :u_dual_reg_d1_bs_batch_stride, width: 32
  wire :u_dual_reg_d1_bs_line_stride, width: 32
  wire :u_dual_reg_d1_bs_surface_stride, width: 32
  wire :u_dual_reg_d1_channel, width: 13
  wire :u_dual_reg_d1_height, width: 13
  wire :u_dual_reg_d1_width, width: 13
  wire :u_dual_reg_d1_erdma_data_use, width: 2
  wire :u_dual_reg_d1_ew_base_addr_high, width: 32
  wire :u_dual_reg_d1_ew_base_addr_low, width: 32
  wire :u_dual_reg_d1_ew_batch_stride, width: 32
  wire :u_dual_reg_d1_ew_line_stride, width: 32
  wire :u_dual_reg_d1_ew_surface_stride, width: 32
  wire :u_dual_reg_d1_batch_number, width: 5
  wire :u_dual_reg_d1_in_precision, width: 2
  wire :u_dual_reg_d1_out_precision, width: 2
  wire :u_dual_reg_d1_proc_precision, width: 2
  wire :u_dual_reg_d1_nrdma_data_use, width: 2
  wire :u_dual_reg_d1_src_base_addr_high, width: 32
  wire :u_dual_reg_d1_src_base_addr_low, width: 32
  wire :u_dual_reg_d1_src_line_stride, width: 32
  wire :u_dual_reg_d1_src_surface_stride, width: 32

  instance :u_single_reg, NvNvdlaSdpRdmaRegSingle
  port [:u_single_reg, :reg_rd_data] => :u_single_reg_reg_rd_data
  port :u_single_reg_reg_offset => [:u_single_reg, :reg_offset]
  port :s_reg_wr_data => [:u_single_reg, :reg_wr_data]
  port :s_reg_wr_en => [:u_single_reg, :reg_wr_en]
  port :nvdla_core_clk => [:u_single_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_single_reg, :nvdla_core_rstn]
  port [:u_single_reg, :producer] => :reg2dp_producer
  port :dp2reg_consumer => [:u_single_reg, :consumer]
  port :dp2reg_status_0 => [:u_single_reg, :status_0]
  port :dp2reg_status_1 => [:u_single_reg, :status_1]

  instance :u_dual_reg_d0, NvNvdlaSdpRdmaRegDual
  port [:u_dual_reg_d0, :reg_rd_data] => :u_dual_reg_d0_reg_rd_data
  port :u_dual_reg_d0_reg_offset => [:u_dual_reg_d0, :reg_offset]
  port :d0_reg_wr_data => [:u_dual_reg_d0, :reg_wr_data]
  port :d0_reg_wr_en => [:u_dual_reg_d0, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d0, :nvdla_core_rstn]
  port [:u_dual_reg_d0, :bn_base_addr_high] => :u_dual_reg_d0_bn_base_addr_high
  port [:u_dual_reg_d0, :bn_base_addr_low] => :u_dual_reg_d0_bn_base_addr_low
  port [:u_dual_reg_d0, :bn_batch_stride] => :u_dual_reg_d0_bn_batch_stride
  port [:u_dual_reg_d0, :bn_line_stride] => :u_dual_reg_d0_bn_line_stride
  port [:u_dual_reg_d0, :bn_surface_stride] => :u_dual_reg_d0_bn_surface_stride
  port [:u_dual_reg_d0, :brdma_data_mode] => :reg2dp_d0_brdma_data_mode
  port [:u_dual_reg_d0, :brdma_data_size] => :reg2dp_d0_brdma_data_size
  port [:u_dual_reg_d0, :brdma_data_use] => :u_dual_reg_d0_brdma_data_use
  port [:u_dual_reg_d0, :brdma_disable] => :reg2dp_d0_brdma_disable
  port [:u_dual_reg_d0, :brdma_ram_type] => :reg2dp_d0_brdma_ram_type
  port [:u_dual_reg_d0, :bs_base_addr_high] => :u_dual_reg_d0_bs_base_addr_high
  port [:u_dual_reg_d0, :bs_base_addr_low] => :u_dual_reg_d0_bs_base_addr_low
  port [:u_dual_reg_d0, :bs_batch_stride] => :u_dual_reg_d0_bs_batch_stride
  port [:u_dual_reg_d0, :bs_line_stride] => :u_dual_reg_d0_bs_line_stride
  port [:u_dual_reg_d0, :bs_surface_stride] => :u_dual_reg_d0_bs_surface_stride
  port [:u_dual_reg_d0, :channel] => :u_dual_reg_d0_channel
  port [:u_dual_reg_d0, :height] => :u_dual_reg_d0_height
  port [:u_dual_reg_d0, :width] => :u_dual_reg_d0_width
  port [:u_dual_reg_d0, :erdma_data_mode] => :reg2dp_d0_erdma_data_mode
  port [:u_dual_reg_d0, :erdma_data_size] => :reg2dp_d0_erdma_data_size
  port [:u_dual_reg_d0, :erdma_data_use] => :u_dual_reg_d0_erdma_data_use
  port [:u_dual_reg_d0, :erdma_disable] => :reg2dp_d0_erdma_disable
  port [:u_dual_reg_d0, :erdma_ram_type] => :reg2dp_d0_erdma_ram_type
  port [:u_dual_reg_d0, :ew_base_addr_high] => :u_dual_reg_d0_ew_base_addr_high
  port [:u_dual_reg_d0, :ew_base_addr_low] => :u_dual_reg_d0_ew_base_addr_low
  port [:u_dual_reg_d0, :ew_batch_stride] => :u_dual_reg_d0_ew_batch_stride
  port [:u_dual_reg_d0, :ew_line_stride] => :u_dual_reg_d0_ew_line_stride
  port [:u_dual_reg_d0, :ew_surface_stride] => :u_dual_reg_d0_ew_surface_stride
  port [:u_dual_reg_d0, :batch_number] => :u_dual_reg_d0_batch_number
  port [:u_dual_reg_d0, :flying_mode] => :reg2dp_d0_flying_mode
  port [:u_dual_reg_d0, :in_precision] => :u_dual_reg_d0_in_precision
  port [:u_dual_reg_d0, :out_precision] => :u_dual_reg_d0_out_precision
  port [:u_dual_reg_d0, :proc_precision] => :u_dual_reg_d0_proc_precision
  port [:u_dual_reg_d0, :winograd] => :reg2dp_d0_winograd
  port [:u_dual_reg_d0, :nrdma_data_mode] => :reg2dp_d0_nrdma_data_mode
  port [:u_dual_reg_d0, :nrdma_data_size] => :reg2dp_d0_nrdma_data_size
  port [:u_dual_reg_d0, :nrdma_data_use] => :u_dual_reg_d0_nrdma_data_use
  port [:u_dual_reg_d0, :nrdma_disable] => :reg2dp_d0_nrdma_disable
  port [:u_dual_reg_d0, :nrdma_ram_type] => :reg2dp_d0_nrdma_ram_type
  port [:u_dual_reg_d0, :op_en_trigger] => :reg2dp_d0_op_en_trigger
  port [:u_dual_reg_d0, :perf_dma_en] => :reg2dp_d0_perf_dma_en
  port [:u_dual_reg_d0, :perf_nan_inf_count_en] => :reg2dp_d0_perf_nan_inf_count_en
  port [:u_dual_reg_d0, :src_base_addr_high] => :u_dual_reg_d0_src_base_addr_high
  port [:u_dual_reg_d0, :src_base_addr_low] => :u_dual_reg_d0_src_base_addr_low
  port [:u_dual_reg_d0, :src_ram_type] => :reg2dp_d0_src_ram_type
  port [:u_dual_reg_d0, :src_line_stride] => :u_dual_reg_d0_src_line_stride
  port [:u_dual_reg_d0, :src_surface_stride] => :u_dual_reg_d0_src_surface_stride
  port :reg2dp_d0_op_en => [:u_dual_reg_d0, :op_en]
  port :dp2reg_d0_brdma_stall => [:u_dual_reg_d0, :brdma_stall]
  port :dp2reg_d0_erdma_stall => [:u_dual_reg_d0, :erdma_stall]
  port :dp2reg_d0_mrdma_stall => [:u_dual_reg_d0, :mrdma_stall]
  port :dp2reg_d0_nrdma_stall => [:u_dual_reg_d0, :nrdma_stall]
  port :dp2reg_d0_status_inf_input_num => [:u_dual_reg_d0, :status_inf_input_num]
  port :dp2reg_d0_status_nan_input_num => [:u_dual_reg_d0, :status_nan_input_num]

  instance :u_dual_reg_d1, NvNvdlaSdpRdmaRegDual
  port [:u_dual_reg_d1, :reg_rd_data] => :u_dual_reg_d1_reg_rd_data
  port :u_dual_reg_d1_reg_offset => [:u_dual_reg_d1, :reg_offset]
  port :d1_reg_wr_data => [:u_dual_reg_d1, :reg_wr_data]
  port :d1_reg_wr_en => [:u_dual_reg_d1, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d1, :nvdla_core_rstn]
  port [:u_dual_reg_d1, :bn_base_addr_high] => :u_dual_reg_d1_bn_base_addr_high
  port [:u_dual_reg_d1, :bn_base_addr_low] => :u_dual_reg_d1_bn_base_addr_low
  port [:u_dual_reg_d1, :bn_batch_stride] => :u_dual_reg_d1_bn_batch_stride
  port [:u_dual_reg_d1, :bn_line_stride] => :u_dual_reg_d1_bn_line_stride
  port [:u_dual_reg_d1, :bn_surface_stride] => :u_dual_reg_d1_bn_surface_stride
  port [:u_dual_reg_d1, :brdma_data_mode] => :reg2dp_d1_brdma_data_mode
  port [:u_dual_reg_d1, :brdma_data_size] => :reg2dp_d1_brdma_data_size
  port [:u_dual_reg_d1, :brdma_data_use] => :u_dual_reg_d1_brdma_data_use
  port [:u_dual_reg_d1, :brdma_disable] => :reg2dp_d1_brdma_disable
  port [:u_dual_reg_d1, :brdma_ram_type] => :reg2dp_d1_brdma_ram_type
  port [:u_dual_reg_d1, :bs_base_addr_high] => :u_dual_reg_d1_bs_base_addr_high
  port [:u_dual_reg_d1, :bs_base_addr_low] => :u_dual_reg_d1_bs_base_addr_low
  port [:u_dual_reg_d1, :bs_batch_stride] => :u_dual_reg_d1_bs_batch_stride
  port [:u_dual_reg_d1, :bs_line_stride] => :u_dual_reg_d1_bs_line_stride
  port [:u_dual_reg_d1, :bs_surface_stride] => :u_dual_reg_d1_bs_surface_stride
  port [:u_dual_reg_d1, :channel] => :u_dual_reg_d1_channel
  port [:u_dual_reg_d1, :height] => :u_dual_reg_d1_height
  port [:u_dual_reg_d1, :width] => :u_dual_reg_d1_width
  port [:u_dual_reg_d1, :erdma_data_mode] => :reg2dp_d1_erdma_data_mode
  port [:u_dual_reg_d1, :erdma_data_size] => :reg2dp_d1_erdma_data_size
  port [:u_dual_reg_d1, :erdma_data_use] => :u_dual_reg_d1_erdma_data_use
  port [:u_dual_reg_d1, :erdma_disable] => :reg2dp_d1_erdma_disable
  port [:u_dual_reg_d1, :erdma_ram_type] => :reg2dp_d1_erdma_ram_type
  port [:u_dual_reg_d1, :ew_base_addr_high] => :u_dual_reg_d1_ew_base_addr_high
  port [:u_dual_reg_d1, :ew_base_addr_low] => :u_dual_reg_d1_ew_base_addr_low
  port [:u_dual_reg_d1, :ew_batch_stride] => :u_dual_reg_d1_ew_batch_stride
  port [:u_dual_reg_d1, :ew_line_stride] => :u_dual_reg_d1_ew_line_stride
  port [:u_dual_reg_d1, :ew_surface_stride] => :u_dual_reg_d1_ew_surface_stride
  port [:u_dual_reg_d1, :batch_number] => :u_dual_reg_d1_batch_number
  port [:u_dual_reg_d1, :flying_mode] => :reg2dp_d1_flying_mode
  port [:u_dual_reg_d1, :in_precision] => :u_dual_reg_d1_in_precision
  port [:u_dual_reg_d1, :out_precision] => :u_dual_reg_d1_out_precision
  port [:u_dual_reg_d1, :proc_precision] => :u_dual_reg_d1_proc_precision
  port [:u_dual_reg_d1, :winograd] => :reg2dp_d1_winograd
  port [:u_dual_reg_d1, :nrdma_data_mode] => :reg2dp_d1_nrdma_data_mode
  port [:u_dual_reg_d1, :nrdma_data_size] => :reg2dp_d1_nrdma_data_size
  port [:u_dual_reg_d1, :nrdma_data_use] => :u_dual_reg_d1_nrdma_data_use
  port [:u_dual_reg_d1, :nrdma_disable] => :reg2dp_d1_nrdma_disable
  port [:u_dual_reg_d1, :nrdma_ram_type] => :reg2dp_d1_nrdma_ram_type
  port [:u_dual_reg_d1, :op_en_trigger] => :reg2dp_d1_op_en_trigger
  port [:u_dual_reg_d1, :perf_dma_en] => :reg2dp_d1_perf_dma_en
  port [:u_dual_reg_d1, :perf_nan_inf_count_en] => :reg2dp_d1_perf_nan_inf_count_en
  port [:u_dual_reg_d1, :src_base_addr_high] => :u_dual_reg_d1_src_base_addr_high
  port [:u_dual_reg_d1, :src_base_addr_low] => :u_dual_reg_d1_src_base_addr_low
  port [:u_dual_reg_d1, :src_ram_type] => :reg2dp_d1_src_ram_type
  port [:u_dual_reg_d1, :src_line_stride] => :u_dual_reg_d1_src_line_stride
  port [:u_dual_reg_d1, :src_surface_stride] => :u_dual_reg_d1_src_surface_stride
  port :reg2dp_d1_op_en => [:u_dual_reg_d1, :op_en]
  port :dp2reg_d1_brdma_stall => [:u_dual_reg_d1, :brdma_stall]
  port :dp2reg_d1_erdma_stall => [:u_dual_reg_d1, :erdma_stall]
  port :dp2reg_d1_mrdma_stall => [:u_dual_reg_d1, :mrdma_stall]
  port :dp2reg_d1_nrdma_stall => [:u_dual_reg_d1, :nrdma_stall]
  port :dp2reg_d1_status_inf_input_num => [:u_dual_reg_d1, :status_inf_input_num]
  port :dp2reg_d1_status_nan_input_num => [:u_dual_reg_d1, :status_nan_input_num]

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
    req_pvld <= csb2sdp_rdma_req_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pd: 0 } do
    req_pd <= case_expr(csb2sdp_rdma_req_pvld, {
      1 => csb2sdp_rdma_req_pd,
      0 => req_pd
    }, default: lit(0, width: 63), width: 63)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp_rdma2csb_resp_pd: 0 } do
    sdp_rdma2csb_resp_pd <= mux(reg_rd_en, csb_rresp_pd_w, mux((reg_wr_en & req_nposted), csb_wresp_pd_w, sdp_rdma2csb_resp_pd))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp_rdma2csb_resp_valid: 0 } do
    sdp_rdma2csb_resp_valid <= ((reg_wr_en & req_nposted) | reg_rd_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_status_nan_input_num: 0 } do
    dp2reg_d0_status_nan_input_num <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_status_nan_input_num_w,
      0 => dp2reg_d0_status_nan_input_num
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_brdma_stall: 0 } do
    dp2reg_d0_brdma_stall <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_brdma_stall_w,
      0 => dp2reg_d0_brdma_stall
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
             reset_values: { dp2reg_d0_erdma_stall: 0 } do
    dp2reg_d0_erdma_stall <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_erdma_stall_w,
      0 => dp2reg_d0_erdma_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_nrdma_stall: 0 } do
    dp2reg_d0_nrdma_stall <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_nrdma_stall_w,
      0 => dp2reg_d0_nrdma_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_mrdma_stall: 0 } do
    dp2reg_d0_mrdma_stall <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_mrdma_stall_w,
      0 => dp2reg_d0_mrdma_stall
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
             reset_values: { dp2reg_d1_brdma_stall: 0 } do
    dp2reg_d1_brdma_stall <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_brdma_stall_w,
      0 => dp2reg_d1_brdma_stall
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
             reset_values: { dp2reg_d1_erdma_stall: 0 } do
    dp2reg_d1_erdma_stall <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_erdma_stall_w,
      0 => dp2reg_d1_erdma_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_nrdma_stall: 0 } do
    dp2reg_d1_nrdma_stall <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_nrdma_stall_w,
      0 => dp2reg_d1_nrdma_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_mrdma_stall: 0 } do
    dp2reg_d1_mrdma_stall <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_mrdma_stall_w,
      0 => dp2reg_d1_mrdma_stall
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
    select_s <= (reg_offset[11..0].resize(32) < lit(8, width: 32))
    select_d0 <= (reg_offset[11..0].resize(32).uge(lit(8, width: 32)) & (reg2dp_producer == lit(0, width: 1)))
    select_d1 <= (reg_offset[11..0].resize(32).uge(lit(8, width: 32)) & (reg2dp_producer == lit(1, width: 1)))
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
    csb2sdp_rdma_req_prdy <= lit(1, width: 1)
    reg_offset <= cat(req_addr, lit(0, width: 2))
    reg_wr_data <= req_wdat
    reg_wr_en <= (req_pvld & req_write)
    reg_rd_en <= (req_pvld & (~req_write))
    csb_rresp_rdat <= reg_rd_data
    csb_rresp_error <= lit(0, width: 1)
    csb_wresp_rdat <= lit(0, width: 32)
    csb_wresp_error <= lit(0, width: 1)
    reg2dp_bn_base_addr_high <= mux(dp2reg_consumer, reg2dp_d1_bn_base_addr_high, reg2dp_d0_bn_base_addr_high)
    reg2dp_bn_base_addr_low <= mux(dp2reg_consumer, reg2dp_d1_bn_base_addr_low, reg2dp_d0_bn_base_addr_low)
    reg2dp_bn_batch_stride <= mux(dp2reg_consumer, reg2dp_d1_bn_batch_stride, reg2dp_d0_bn_batch_stride)
    reg2dp_bn_line_stride <= mux(dp2reg_consumer, reg2dp_d1_bn_line_stride, reg2dp_d0_bn_line_stride)
    reg2dp_bn_surface_stride <= mux(dp2reg_consumer, reg2dp_d1_bn_surface_stride, reg2dp_d0_bn_surface_stride)
    reg2dp_brdma_data_mode <= mux(dp2reg_consumer, reg2dp_d1_brdma_data_mode, reg2dp_d0_brdma_data_mode)
    reg2dp_brdma_data_size <= mux(dp2reg_consumer, reg2dp_d1_brdma_data_size, reg2dp_d0_brdma_data_size)
    reg2dp_brdma_data_use <= mux(dp2reg_consumer, reg2dp_d1_brdma_data_use, reg2dp_d0_brdma_data_use)
    reg2dp_brdma_disable <= mux(dp2reg_consumer, reg2dp_d1_brdma_disable, reg2dp_d0_brdma_disable)
    reg2dp_brdma_ram_type <= mux(dp2reg_consumer, reg2dp_d1_brdma_ram_type, reg2dp_d0_brdma_ram_type)
    reg2dp_bs_base_addr_high <= mux(dp2reg_consumer, reg2dp_d1_bs_base_addr_high, reg2dp_d0_bs_base_addr_high)
    reg2dp_bs_base_addr_low <= mux(dp2reg_consumer, reg2dp_d1_bs_base_addr_low, reg2dp_d0_bs_base_addr_low)
    reg2dp_bs_batch_stride <= mux(dp2reg_consumer, reg2dp_d1_bs_batch_stride, reg2dp_d0_bs_batch_stride)
    reg2dp_bs_line_stride <= mux(dp2reg_consumer, reg2dp_d1_bs_line_stride, reg2dp_d0_bs_line_stride)
    reg2dp_bs_surface_stride <= mux(dp2reg_consumer, reg2dp_d1_bs_surface_stride, reg2dp_d0_bs_surface_stride)
    reg2dp_channel <= mux(dp2reg_consumer, reg2dp_d1_channel, reg2dp_d0_channel)
    reg2dp_height <= mux(dp2reg_consumer, reg2dp_d1_height, reg2dp_d0_height)
    reg2dp_width <= mux(dp2reg_consumer, reg2dp_d1_width, reg2dp_d0_width)
    reg2dp_erdma_data_mode <= mux(dp2reg_consumer, reg2dp_d1_erdma_data_mode, reg2dp_d0_erdma_data_mode)
    reg2dp_erdma_data_size <= mux(dp2reg_consumer, reg2dp_d1_erdma_data_size, reg2dp_d0_erdma_data_size)
    reg2dp_erdma_data_use <= mux(dp2reg_consumer, reg2dp_d1_erdma_data_use, reg2dp_d0_erdma_data_use)
    reg2dp_erdma_disable <= mux(dp2reg_consumer, reg2dp_d1_erdma_disable, reg2dp_d0_erdma_disable)
    reg2dp_erdma_ram_type <= mux(dp2reg_consumer, reg2dp_d1_erdma_ram_type, reg2dp_d0_erdma_ram_type)
    reg2dp_ew_base_addr_high <= mux(dp2reg_consumer, reg2dp_d1_ew_base_addr_high, reg2dp_d0_ew_base_addr_high)
    reg2dp_ew_base_addr_low <= mux(dp2reg_consumer, reg2dp_d1_ew_base_addr_low, reg2dp_d0_ew_base_addr_low)
    reg2dp_ew_batch_stride <= mux(dp2reg_consumer, reg2dp_d1_ew_batch_stride, reg2dp_d0_ew_batch_stride)
    reg2dp_ew_line_stride <= mux(dp2reg_consumer, reg2dp_d1_ew_line_stride, reg2dp_d0_ew_line_stride)
    reg2dp_ew_surface_stride <= mux(dp2reg_consumer, reg2dp_d1_ew_surface_stride, reg2dp_d0_ew_surface_stride)
    reg2dp_batch_number <= mux(dp2reg_consumer, reg2dp_d1_batch_number, reg2dp_d0_batch_number)
    reg2dp_flying_mode <= mux(dp2reg_consumer, reg2dp_d1_flying_mode, reg2dp_d0_flying_mode)
    reg2dp_in_precision <= mux(dp2reg_consumer, reg2dp_d1_in_precision, reg2dp_d0_in_precision)
    reg2dp_out_precision <= mux(dp2reg_consumer, reg2dp_d1_out_precision, reg2dp_d0_out_precision)
    reg2dp_proc_precision <= mux(dp2reg_consumer, reg2dp_d1_proc_precision, reg2dp_d0_proc_precision)
    reg2dp_winograd <= mux(dp2reg_consumer, reg2dp_d1_winograd, reg2dp_d0_winograd)
    reg2dp_nrdma_data_mode <= mux(dp2reg_consumer, reg2dp_d1_nrdma_data_mode, reg2dp_d0_nrdma_data_mode)
    reg2dp_nrdma_data_size <= mux(dp2reg_consumer, reg2dp_d1_nrdma_data_size, reg2dp_d0_nrdma_data_size)
    reg2dp_nrdma_data_use <= mux(dp2reg_consumer, reg2dp_d1_nrdma_data_use, reg2dp_d0_nrdma_data_use)
    reg2dp_nrdma_disable <= mux(dp2reg_consumer, reg2dp_d1_nrdma_disable, reg2dp_d0_nrdma_disable)
    reg2dp_nrdma_ram_type <= mux(dp2reg_consumer, reg2dp_d1_nrdma_ram_type, reg2dp_d0_nrdma_ram_type)
    reg2dp_perf_dma_en <= mux(dp2reg_consumer, reg2dp_d1_perf_dma_en, reg2dp_d0_perf_dma_en)
    reg2dp_perf_nan_inf_count_en <= mux(dp2reg_consumer, reg2dp_d1_perf_nan_inf_count_en, reg2dp_d0_perf_nan_inf_count_en)
    reg2dp_src_base_addr_high <= mux(dp2reg_consumer, reg2dp_d1_src_base_addr_high, reg2dp_d0_src_base_addr_high)
    reg2dp_src_base_addr_low <= mux(dp2reg_consumer, reg2dp_d1_src_base_addr_low, reg2dp_d0_src_base_addr_low)
    reg2dp_src_ram_type <= mux(dp2reg_consumer, reg2dp_d1_src_ram_type, reg2dp_d0_src_ram_type)
    reg2dp_src_line_stride <= mux(dp2reg_consumer, reg2dp_d1_src_line_stride, reg2dp_d0_src_line_stride)
    reg2dp_src_surface_stride <= mux(dp2reg_consumer, reg2dp_d1_src_surface_stride, reg2dp_d0_src_surface_stride)
    dp2reg_d0_set <= (reg2dp_d0_op_en & (~reg2dp_d0_op_en_w))
    dp2reg_d0_clr <= ((~reg2dp_d0_op_en) & reg2dp_d0_op_en_w)
    dp2reg_d0_reg <= (reg2dp_d0_op_en ^ reg2dp_d0_op_en_w)
    dp2reg_d1_set <= (reg2dp_d1_op_en & (~reg2dp_d1_op_en_w))
    dp2reg_d1_clr <= ((~reg2dp_d1_op_en) & reg2dp_d1_op_en_w)
    dp2reg_d1_reg <= (reg2dp_d1_op_en ^ reg2dp_d1_op_en_w)
    dp2reg_d0_status_nan_input_num_w <= mux(dp2reg_d0_set, dp2reg_status_nan_input_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_status_nan_input_num))
    dp2reg_d0_brdma_stall_w <= mux(dp2reg_d0_set, dp2reg_brdma_stall, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_brdma_stall))
    dp2reg_d0_status_inf_input_num_w <= mux(dp2reg_d0_set, dp2reg_status_inf_input_num, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_status_inf_input_num))
    dp2reg_d0_erdma_stall_w <= mux(dp2reg_d0_set, dp2reg_erdma_stall, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_erdma_stall))
    dp2reg_d0_nrdma_stall_w <= mux(dp2reg_d0_set, dp2reg_nrdma_stall, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_nrdma_stall))
    dp2reg_d0_mrdma_stall_w <= mux(dp2reg_d0_set, dp2reg_mrdma_stall, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_mrdma_stall))
    dp2reg_d1_status_nan_input_num_w <= mux(dp2reg_d1_set, dp2reg_status_nan_input_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_status_nan_input_num))
    dp2reg_d1_brdma_stall_w <= mux(dp2reg_d1_set, dp2reg_brdma_stall, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_brdma_stall))
    dp2reg_d1_status_inf_input_num_w <= mux(dp2reg_d1_set, dp2reg_status_inf_input_num, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_status_inf_input_num))
    dp2reg_d1_erdma_stall_w <= mux(dp2reg_d1_set, dp2reg_erdma_stall, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_erdma_stall))
    dp2reg_d1_nrdma_stall_w <= mux(dp2reg_d1_set, dp2reg_nrdma_stall, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_nrdma_stall))
    dp2reg_d1_mrdma_stall_w <= mux(dp2reg_d1_set, dp2reg_mrdma_stall, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_mrdma_stall))
    s_reg_rd_data <= u_single_reg_reg_rd_data
    u_single_reg_reg_offset <= s_reg_offset[11..0]
    d0_reg_rd_data <= u_dual_reg_d0_reg_rd_data
    u_dual_reg_d0_reg_offset <= d0_reg_offset[11..0]
    reg2dp_d0_bn_base_addr_high <= u_dual_reg_d0_bn_base_addr_high
    reg2dp_d0_bn_base_addr_low <= u_dual_reg_d0_bn_base_addr_low
    reg2dp_d0_bn_batch_stride <= u_dual_reg_d0_bn_batch_stride
    reg2dp_d0_bn_line_stride <= u_dual_reg_d0_bn_line_stride
    reg2dp_d0_bn_surface_stride <= u_dual_reg_d0_bn_surface_stride
    reg2dp_d0_brdma_data_use <= u_dual_reg_d0_brdma_data_use
    reg2dp_d0_bs_base_addr_high <= u_dual_reg_d0_bs_base_addr_high
    reg2dp_d0_bs_base_addr_low <= u_dual_reg_d0_bs_base_addr_low
    reg2dp_d0_bs_batch_stride <= u_dual_reg_d0_bs_batch_stride
    reg2dp_d0_bs_line_stride <= u_dual_reg_d0_bs_line_stride
    reg2dp_d0_bs_surface_stride <= u_dual_reg_d0_bs_surface_stride
    reg2dp_d0_channel <= u_dual_reg_d0_channel
    reg2dp_d0_height <= u_dual_reg_d0_height
    reg2dp_d0_width <= u_dual_reg_d0_width
    reg2dp_d0_erdma_data_use <= u_dual_reg_d0_erdma_data_use
    reg2dp_d0_ew_base_addr_high <= u_dual_reg_d0_ew_base_addr_high
    reg2dp_d0_ew_base_addr_low <= u_dual_reg_d0_ew_base_addr_low
    reg2dp_d0_ew_batch_stride <= u_dual_reg_d0_ew_batch_stride
    reg2dp_d0_ew_line_stride <= u_dual_reg_d0_ew_line_stride
    reg2dp_d0_ew_surface_stride <= u_dual_reg_d0_ew_surface_stride
    reg2dp_d0_batch_number <= u_dual_reg_d0_batch_number
    reg2dp_d0_in_precision <= u_dual_reg_d0_in_precision
    reg2dp_d0_out_precision <= u_dual_reg_d0_out_precision
    reg2dp_d0_proc_precision <= u_dual_reg_d0_proc_precision
    reg2dp_d0_nrdma_data_use <= u_dual_reg_d0_nrdma_data_use
    reg2dp_d0_src_base_addr_high <= u_dual_reg_d0_src_base_addr_high
    reg2dp_d0_src_base_addr_low <= u_dual_reg_d0_src_base_addr_low
    reg2dp_d0_src_line_stride <= u_dual_reg_d0_src_line_stride
    reg2dp_d0_src_surface_stride <= u_dual_reg_d0_src_surface_stride
    d1_reg_rd_data <= u_dual_reg_d1_reg_rd_data
    u_dual_reg_d1_reg_offset <= d1_reg_offset[11..0]
    reg2dp_d1_bn_base_addr_high <= u_dual_reg_d1_bn_base_addr_high
    reg2dp_d1_bn_base_addr_low <= u_dual_reg_d1_bn_base_addr_low
    reg2dp_d1_bn_batch_stride <= u_dual_reg_d1_bn_batch_stride
    reg2dp_d1_bn_line_stride <= u_dual_reg_d1_bn_line_stride
    reg2dp_d1_bn_surface_stride <= u_dual_reg_d1_bn_surface_stride
    reg2dp_d1_brdma_data_use <= u_dual_reg_d1_brdma_data_use
    reg2dp_d1_bs_base_addr_high <= u_dual_reg_d1_bs_base_addr_high
    reg2dp_d1_bs_base_addr_low <= u_dual_reg_d1_bs_base_addr_low
    reg2dp_d1_bs_batch_stride <= u_dual_reg_d1_bs_batch_stride
    reg2dp_d1_bs_line_stride <= u_dual_reg_d1_bs_line_stride
    reg2dp_d1_bs_surface_stride <= u_dual_reg_d1_bs_surface_stride
    reg2dp_d1_channel <= u_dual_reg_d1_channel
    reg2dp_d1_height <= u_dual_reg_d1_height
    reg2dp_d1_width <= u_dual_reg_d1_width
    reg2dp_d1_erdma_data_use <= u_dual_reg_d1_erdma_data_use
    reg2dp_d1_ew_base_addr_high <= u_dual_reg_d1_ew_base_addr_high
    reg2dp_d1_ew_base_addr_low <= u_dual_reg_d1_ew_base_addr_low
    reg2dp_d1_ew_batch_stride <= u_dual_reg_d1_ew_batch_stride
    reg2dp_d1_ew_line_stride <= u_dual_reg_d1_ew_line_stride
    reg2dp_d1_ew_surface_stride <= u_dual_reg_d1_ew_surface_stride
    reg2dp_d1_batch_number <= u_dual_reg_d1_batch_number
    reg2dp_d1_in_precision <= u_dual_reg_d1_in_precision
    reg2dp_d1_out_precision <= u_dual_reg_d1_out_precision
    reg2dp_d1_proc_precision <= u_dual_reg_d1_proc_precision
    reg2dp_d1_nrdma_data_use <= u_dual_reg_d1_nrdma_data_use
    reg2dp_d1_src_base_addr_high <= u_dual_reg_d1_src_base_addr_high
    reg2dp_d1_src_base_addr_low <= u_dual_reg_d1_src_base_addr_low
    reg2dp_d1_src_line_stride <= u_dual_reg_d1_src_line_stride
    reg2dp_d1_src_surface_stride <= u_dual_reg_d1_src_surface_stride
    csb_rresp_pd_w <= cat(lit(0, width: 1), csb_rresp_error, csb_rresp_rdat)
    csb_wresp_pd_w <= cat(lit(1, width: 1), csb_wresp_error, csb_wresp_rdat)
  end
end
