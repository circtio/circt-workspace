# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_rdma.v:2 (fixed configuration)
class NvNvdlaSdpRdma < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_rdma"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :tmc2slcg_disable_clock_gating
  output :sdp_b2mcif_rd_cdt_lat_fifo_pop
  output :sdp_b2mcif_rd_req_pd, width: 47
  output :sdp_b2mcif_rd_req_valid
  input :sdp_b2mcif_rd_req_ready
  input :mcif2sdp_b_rd_rsp_pd, width: 65
  input :mcif2sdp_b_rd_rsp_valid
  output :mcif2sdp_b_rd_rsp_ready
  output :sdp_n2mcif_rd_cdt_lat_fifo_pop
  output :sdp_n2mcif_rd_req_pd, width: 47
  output :sdp_n2mcif_rd_req_valid
  input :sdp_n2mcif_rd_req_ready
  input :mcif2sdp_n_rd_rsp_pd, width: 65
  input :mcif2sdp_n_rd_rsp_valid
  output :mcif2sdp_n_rd_rsp_ready
  output :sdp2mcif_rd_cdt_lat_fifo_pop
  output :sdp2mcif_rd_req_pd, width: 47
  output :sdp2mcif_rd_req_valid
  input :sdp2mcif_rd_req_ready
  input :mcif2sdp_rd_rsp_pd, width: 65
  input :mcif2sdp_rd_rsp_valid
  output :mcif2sdp_rd_rsp_ready
  input :sdp_brdma2dp_alu_ready
  input :sdp_brdma2dp_mul_ready
  output :sdp_brdma2dp_alu_pd, width: 129
  output :sdp_brdma2dp_alu_valid
  output :sdp_brdma2dp_mul_pd, width: 129
  output :sdp_brdma2dp_mul_valid
  input :sdp_nrdma2dp_alu_ready
  input :sdp_nrdma2dp_mul_ready
  output :sdp_nrdma2dp_alu_pd, width: 129
  output :sdp_nrdma2dp_alu_valid
  output :sdp_nrdma2dp_mul_pd, width: 129
  output :sdp_nrdma2dp_mul_valid
  input :sdp_mrdma2cmux_ready
  output :sdp_mrdma2cmux_pd, width: 258
  output :sdp_mrdma2cmux_valid
  input :csb2sdp_rdma_req_pd, width: 63
  input :csb2sdp_rdma_req_pvld
  output :csb2sdp_rdma_req_prdy
  output :sdp_rdma2csb_resp_pd, width: 34
  output :sdp_rdma2csb_resp_valid

  wire :mrdma_done_pending
  wire :dp2reg_done
  wire :dp2reg_mrdma_stall, width: 32
  wire :dp2reg_status_inf_input_num, width: 32
  wire :dp2reg_status_nan_input_num, width: 32
  wire :mrdma_disable
  wire :nrdma_disable
  wire :brdma_disable
  wire :erdma_disable
  wire :mrdma_done
  wire :nrdma_done
  wire :brdma_done
  wire :erdma_done
  wire :mrdma_op_en
  wire :mrdma_slcg_op_en
  wire :nrdma_slcg_op_en
  wire :brdma_slcg_op_en
  wire :erdma_slcg_op_en
  wire :reg2dp_batch_number, width: 5
  wire :nrdma_op_en
  wire :reg2dp_nrdma_data_mode
  wire :reg2dp_nrdma_data_size
  wire :reg2dp_nrdma_data_use, width: 2
  wire :reg2dp_nrdma_disable
  wire :reg2dp_nrdma_ram_type
  wire :reg2dp_bn_base_addr_high, width: 32
  wire :reg2dp_bn_base_addr_low, width: 32
  wire :reg2dp_bn_batch_stride, width: 32
  wire :reg2dp_bn_line_stride, width: 32
  wire :reg2dp_bn_surface_stride, width: 32
  wire :dp2reg_nrdma_stall, width: 32
  wire :brdma_op_en
  wire :reg2dp_brdma_data_mode
  wire :reg2dp_brdma_data_size
  wire :reg2dp_brdma_data_use, width: 2
  wire :reg2dp_brdma_disable
  wire :reg2dp_brdma_ram_type
  wire :reg2dp_bs_base_addr_high, width: 32
  wire :reg2dp_bs_base_addr_low, width: 32
  wire :reg2dp_bs_batch_stride, width: 32
  wire :reg2dp_bs_line_stride, width: 32
  wire :reg2dp_bs_surface_stride, width: 32
  wire :dp2reg_brdma_stall, width: 32
  wire :reg2dp_op_en
  wire :reg2dp_flying_mode
  wire :reg2dp_src_ram_type
  wire :reg2dp_in_precision, width: 2
  wire :reg2dp_out_precision, width: 2
  wire :reg2dp_perf_dma_en
  wire :reg2dp_perf_nan_inf_count_en
  wire :reg2dp_proc_precision, width: 2
  wire :reg2dp_src_base_addr_high, width: 32
  wire :reg2dp_src_base_addr_low, width: 32
  wire :reg2dp_src_line_stride, width: 32
  wire :reg2dp_src_surface_stride, width: 32
  wire :reg2dp_width, width: 13
  wire :reg2dp_height, width: 13
  wire :reg2dp_channel, width: 13
  wire :reg2dp_winograd
  wire :slcg_op_en, width: 4
  wire :brdma_done_pending
  wire :nrdma_done_pending
  wire :erdma_done_pending
  wire :u_mrdma_sdp2mcif_rd_req_pd, width: 47
  wire :u_mrdma_sdp_mrdma2cmux_pd, width: 258
  wire :u_mrdma_reg2dp_src_base_addr_low, width: 29
  wire :u_mrdma_reg2dp_src_line_stride, width: 29
  wire :u_mrdma_reg2dp_src_surface_stride, width: 29
  wire :u_mrdma_dp2reg_mrdma_stall, width: 32
  wire :u_mrdma_dp2reg_status_inf_input_num, width: 32
  wire :u_mrdma_dp2reg_status_nan_input_num, width: 32
  wire :u_brdma_sdp_b2mcif_rd_req_pd, width: 47
  wire :u_brdma_reg2dp_bs_base_addr_low, width: 29
  wire :u_brdma_reg2dp_bs_line_stride, width: 29
  wire :u_brdma_reg2dp_bs_surface_stride, width: 29
  wire :u_brdma_dp2reg_brdma_stall, width: 32
  wire :u_brdma_sdp_brdma2dp_alu_pd, width: 129
  wire :u_brdma_sdp_brdma2dp_mul_pd, width: 129
  wire :u_nrdma_sdp_n2mcif_rd_req_pd, width: 47
  wire :u_nrdma_reg2dp_bn_base_addr_low, width: 29
  wire :u_nrdma_reg2dp_bn_line_stride, width: 29
  wire :u_nrdma_reg2dp_bn_surface_stride, width: 29
  wire :u_nrdma_dp2reg_nrdma_stall, width: 32
  wire :u_nrdma_sdp_nrdma2dp_alu_pd, width: 129
  wire :u_nrdma_sdp_nrdma2dp_mul_pd, width: 129
  wire :u_reg_dp2reg_erdma_stall, width: 32
  wire :u_reg_reg2dp_batch_number, width: 5
  wire :u_reg_reg2dp_bn_base_addr_high, width: 32
  wire :u_reg_reg2dp_bn_base_addr_low, width: 32
  wire :u_reg_reg2dp_bn_batch_stride, width: 32
  wire :u_reg_reg2dp_bn_line_stride, width: 32
  wire :u_reg_reg2dp_bn_surface_stride, width: 32
  wire :u_reg_reg2dp_brdma_data_use, width: 2
  wire :u_reg_reg2dp_bs_base_addr_high, width: 32
  wire :u_reg_reg2dp_bs_base_addr_low, width: 32
  wire :u_reg_reg2dp_bs_batch_stride, width: 32
  wire :u_reg_reg2dp_bs_line_stride, width: 32
  wire :u_reg_reg2dp_bs_surface_stride, width: 32
  wire :u_reg_reg2dp_channel, width: 13
  wire :u_reg_reg2dp_height, width: 13
  wire :u_reg_reg2dp_in_precision, width: 2
  wire :u_reg_reg2dp_nrdma_data_use, width: 2
  wire :u_reg_reg2dp_out_precision, width: 2
  wire :u_reg_reg2dp_proc_precision, width: 2
  wire :u_reg_reg2dp_src_base_addr_high, width: 32
  wire :u_reg_reg2dp_src_base_addr_low, width: 32
  wire :u_reg_reg2dp_src_line_stride, width: 32
  wire :u_reg_reg2dp_src_surface_stride, width: 32
  wire :u_reg_reg2dp_width, width: 13
  wire :u_reg_sdp_rdma2csb_resp_pd, width: 34
  wire :u_reg_slcg_op_en, width: 4

  instance :u_mrdma, NvNvdlaSdpMrdma
  port :nvdla_core_clk => [:u_mrdma, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_mrdma, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_mrdma, :pwrbus_ram_pd]
  port :dla_clk_ovr_on_sync => [:u_mrdma, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_mrdma, :global_clk_ovr_on_sync]
  port :tmc2slcg_disable_clock_gating => [:u_mrdma, :tmc2slcg_disable_clock_gating]
  port :mrdma_slcg_op_en => [:u_mrdma, :mrdma_slcg_op_en]
  port :mrdma_disable => [:u_mrdma, :mrdma_disable]
  port [:u_mrdma, :sdp2mcif_rd_cdt_lat_fifo_pop] => :sdp2mcif_rd_cdt_lat_fifo_pop
  port [:u_mrdma, :sdp2mcif_rd_req_pd] => :u_mrdma_sdp2mcif_rd_req_pd
  port [:u_mrdma, :sdp2mcif_rd_req_valid] => :sdp2mcif_rd_req_valid
  port :sdp2mcif_rd_req_ready => [:u_mrdma, :sdp2mcif_rd_req_ready]
  port :mcif2sdp_rd_rsp_pd => [:u_mrdma, :mcif2sdp_rd_rsp_pd]
  port :mcif2sdp_rd_rsp_valid => [:u_mrdma, :mcif2sdp_rd_rsp_valid]
  port [:u_mrdma, :mcif2sdp_rd_rsp_ready] => :mcif2sdp_rd_rsp_ready
  port [:u_mrdma, :sdp_mrdma2cmux_pd] => :u_mrdma_sdp_mrdma2cmux_pd
  port [:u_mrdma, :sdp_mrdma2cmux_valid] => :sdp_mrdma2cmux_valid
  port :sdp_mrdma2cmux_ready => [:u_mrdma, :sdp_mrdma2cmux_ready]
  port :mrdma_op_en => [:u_mrdma, :reg2dp_op_en]
  port :reg2dp_batch_number => [:u_mrdma, :reg2dp_batch_number]
  port :reg2dp_channel => [:u_mrdma, :reg2dp_channel]
  port :reg2dp_height => [:u_mrdma, :reg2dp_height]
  port :reg2dp_width => [:u_mrdma, :reg2dp_width]
  port :reg2dp_in_precision => [:u_mrdma, :reg2dp_in_precision]
  port :reg2dp_proc_precision => [:u_mrdma, :reg2dp_proc_precision]
  port :reg2dp_src_ram_type => [:u_mrdma, :reg2dp_src_ram_type]
  port :reg2dp_src_base_addr_high => [:u_mrdma, :reg2dp_src_base_addr_high]
  port :u_mrdma_reg2dp_src_base_addr_low => [:u_mrdma, :reg2dp_src_base_addr_low]
  port :u_mrdma_reg2dp_src_line_stride => [:u_mrdma, :reg2dp_src_line_stride]
  port :u_mrdma_reg2dp_src_surface_stride => [:u_mrdma, :reg2dp_src_surface_stride]
  port :reg2dp_perf_dma_en => [:u_mrdma, :reg2dp_perf_dma_en]
  port :reg2dp_perf_nan_inf_count_en => [:u_mrdma, :reg2dp_perf_nan_inf_count_en]
  port [:u_mrdma, :dp2reg_done] => :mrdma_done
  port [:u_mrdma, :dp2reg_mrdma_stall] => :u_mrdma_dp2reg_mrdma_stall
  port [:u_mrdma, :dp2reg_status_inf_input_num] => :u_mrdma_dp2reg_status_inf_input_num
  port [:u_mrdma, :dp2reg_status_nan_input_num] => :u_mrdma_dp2reg_status_nan_input_num

  instance :u_brdma, NvNvdlaSdpBrdma
  port :nvdla_core_clk => [:u_brdma, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_brdma, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_brdma, :pwrbus_ram_pd]
  port :dla_clk_ovr_on_sync => [:u_brdma, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_brdma, :global_clk_ovr_on_sync]
  port :tmc2slcg_disable_clock_gating => [:u_brdma, :tmc2slcg_disable_clock_gating]
  port :brdma_disable => [:u_brdma, :brdma_disable]
  port :brdma_slcg_op_en => [:u_brdma, :brdma_slcg_op_en]
  port [:u_brdma, :sdp_b2mcif_rd_cdt_lat_fifo_pop] => :sdp_b2mcif_rd_cdt_lat_fifo_pop
  port [:u_brdma, :sdp_b2mcif_rd_req_pd] => :u_brdma_sdp_b2mcif_rd_req_pd
  port [:u_brdma, :sdp_b2mcif_rd_req_valid] => :sdp_b2mcif_rd_req_valid
  port :sdp_b2mcif_rd_req_ready => [:u_brdma, :sdp_b2mcif_rd_req_ready]
  port :mcif2sdp_b_rd_rsp_pd => [:u_brdma, :mcif2sdp_b_rd_rsp_pd]
  port :mcif2sdp_b_rd_rsp_valid => [:u_brdma, :mcif2sdp_b_rd_rsp_valid]
  port [:u_brdma, :mcif2sdp_b_rd_rsp_ready] => :mcif2sdp_b_rd_rsp_ready
  port :reg2dp_brdma_data_mode => [:u_brdma, :reg2dp_brdma_data_mode]
  port :reg2dp_brdma_data_size => [:u_brdma, :reg2dp_brdma_data_size]
  port :reg2dp_brdma_data_use => [:u_brdma, :reg2dp_brdma_data_use]
  port :reg2dp_brdma_ram_type => [:u_brdma, :reg2dp_brdma_ram_type]
  port :reg2dp_bs_base_addr_high => [:u_brdma, :reg2dp_bs_base_addr_high]
  port :u_brdma_reg2dp_bs_base_addr_low => [:u_brdma, :reg2dp_bs_base_addr_low]
  port :u_brdma_reg2dp_bs_line_stride => [:u_brdma, :reg2dp_bs_line_stride]
  port :u_brdma_reg2dp_bs_surface_stride => [:u_brdma, :reg2dp_bs_surface_stride]
  port :reg2dp_batch_number => [:u_brdma, :reg2dp_batch_number]
  port :reg2dp_channel => [:u_brdma, :reg2dp_channel]
  port :reg2dp_height => [:u_brdma, :reg2dp_height]
  port :reg2dp_width => [:u_brdma, :reg2dp_width]
  port :brdma_op_en => [:u_brdma, :reg2dp_op_en]
  port :reg2dp_out_precision => [:u_brdma, :reg2dp_out_precision]
  port :reg2dp_perf_dma_en => [:u_brdma, :reg2dp_perf_dma_en]
  port :reg2dp_proc_precision => [:u_brdma, :reg2dp_proc_precision]
  port :reg2dp_winograd => [:u_brdma, :reg2dp_winograd]
  port [:u_brdma, :dp2reg_brdma_stall] => :u_brdma_dp2reg_brdma_stall
  port [:u_brdma, :dp2reg_done] => :brdma_done
  port :sdp_brdma2dp_alu_ready => [:u_brdma, :sdp_brdma2dp_alu_ready]
  port :sdp_brdma2dp_mul_ready => [:u_brdma, :sdp_brdma2dp_mul_ready]
  port [:u_brdma, :sdp_brdma2dp_alu_pd] => :u_brdma_sdp_brdma2dp_alu_pd
  port [:u_brdma, :sdp_brdma2dp_alu_valid] => :sdp_brdma2dp_alu_valid
  port [:u_brdma, :sdp_brdma2dp_mul_pd] => :u_brdma_sdp_brdma2dp_mul_pd
  port [:u_brdma, :sdp_brdma2dp_mul_valid] => :sdp_brdma2dp_mul_valid

  instance :u_nrdma, NvNvdlaSdpNrdma
  port :nvdla_core_clk => [:u_nrdma, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_nrdma, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_nrdma, :pwrbus_ram_pd]
  port :dla_clk_ovr_on_sync => [:u_nrdma, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_nrdma, :global_clk_ovr_on_sync]
  port :tmc2slcg_disable_clock_gating => [:u_nrdma, :tmc2slcg_disable_clock_gating]
  port :nrdma_disable => [:u_nrdma, :nrdma_disable]
  port :nrdma_slcg_op_en => [:u_nrdma, :nrdma_slcg_op_en]
  port [:u_nrdma, :sdp_n2mcif_rd_cdt_lat_fifo_pop] => :sdp_n2mcif_rd_cdt_lat_fifo_pop
  port [:u_nrdma, :sdp_n2mcif_rd_req_pd] => :u_nrdma_sdp_n2mcif_rd_req_pd
  port [:u_nrdma, :sdp_n2mcif_rd_req_valid] => :sdp_n2mcif_rd_req_valid
  port :sdp_n2mcif_rd_req_ready => [:u_nrdma, :sdp_n2mcif_rd_req_ready]
  port :mcif2sdp_n_rd_rsp_pd => [:u_nrdma, :mcif2sdp_n_rd_rsp_pd]
  port :mcif2sdp_n_rd_rsp_valid => [:u_nrdma, :mcif2sdp_n_rd_rsp_valid]
  port [:u_nrdma, :mcif2sdp_n_rd_rsp_ready] => :mcif2sdp_n_rd_rsp_ready
  port :reg2dp_bn_base_addr_high => [:u_nrdma, :reg2dp_bn_base_addr_high]
  port :u_nrdma_reg2dp_bn_base_addr_low => [:u_nrdma, :reg2dp_bn_base_addr_low]
  port :u_nrdma_reg2dp_bn_line_stride => [:u_nrdma, :reg2dp_bn_line_stride]
  port :u_nrdma_reg2dp_bn_surface_stride => [:u_nrdma, :reg2dp_bn_surface_stride]
  port :reg2dp_nrdma_data_mode => [:u_nrdma, :reg2dp_nrdma_data_mode]
  port :reg2dp_nrdma_data_size => [:u_nrdma, :reg2dp_nrdma_data_size]
  port :reg2dp_nrdma_data_use => [:u_nrdma, :reg2dp_nrdma_data_use]
  port :reg2dp_nrdma_ram_type => [:u_nrdma, :reg2dp_nrdma_ram_type]
  port :reg2dp_batch_number => [:u_nrdma, :reg2dp_batch_number]
  port :reg2dp_channel => [:u_nrdma, :reg2dp_channel]
  port :reg2dp_height => [:u_nrdma, :reg2dp_height]
  port :reg2dp_width => [:u_nrdma, :reg2dp_width]
  port :nrdma_op_en => [:u_nrdma, :reg2dp_op_en]
  port :reg2dp_out_precision => [:u_nrdma, :reg2dp_out_precision]
  port :reg2dp_perf_dma_en => [:u_nrdma, :reg2dp_perf_dma_en]
  port :reg2dp_proc_precision => [:u_nrdma, :reg2dp_proc_precision]
  port :reg2dp_winograd => [:u_nrdma, :reg2dp_winograd]
  port [:u_nrdma, :dp2reg_nrdma_stall] => :u_nrdma_dp2reg_nrdma_stall
  port [:u_nrdma, :dp2reg_done] => :nrdma_done
  port :sdp_nrdma2dp_alu_ready => [:u_nrdma, :sdp_nrdma2dp_alu_ready]
  port :sdp_nrdma2dp_mul_ready => [:u_nrdma, :sdp_nrdma2dp_mul_ready]
  port [:u_nrdma, :sdp_nrdma2dp_alu_pd] => :u_nrdma_sdp_nrdma2dp_alu_pd
  port [:u_nrdma, :sdp_nrdma2dp_alu_valid] => :sdp_nrdma2dp_alu_valid
  port [:u_nrdma, :sdp_nrdma2dp_mul_pd] => :u_nrdma_sdp_nrdma2dp_mul_pd
  port [:u_nrdma, :sdp_nrdma2dp_mul_valid] => :sdp_nrdma2dp_mul_valid

  instance :u_reg, NvNvdlaSdpRdmaReg
  port :nvdla_core_clk => [:u_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_reg, :nvdla_core_rstn]
  port :csb2sdp_rdma_req_pd => [:u_reg, :csb2sdp_rdma_req_pd]
  port :csb2sdp_rdma_req_pvld => [:u_reg, :csb2sdp_rdma_req_pvld]
  port :dp2reg_brdma_stall => [:u_reg, :dp2reg_brdma_stall]
  port :dp2reg_done => [:u_reg, :dp2reg_done]
  port :u_reg_dp2reg_erdma_stall => [:u_reg, :dp2reg_erdma_stall]
  port :dp2reg_mrdma_stall => [:u_reg, :dp2reg_mrdma_stall]
  port :dp2reg_nrdma_stall => [:u_reg, :dp2reg_nrdma_stall]
  port :dp2reg_status_inf_input_num => [:u_reg, :dp2reg_status_inf_input_num]
  port :dp2reg_status_nan_input_num => [:u_reg, :dp2reg_status_nan_input_num]
  port [:u_reg, :csb2sdp_rdma_req_prdy] => :csb2sdp_rdma_req_prdy
  port [:u_reg, :reg2dp_batch_number] => :u_reg_reg2dp_batch_number
  port [:u_reg, :reg2dp_bn_base_addr_high] => :u_reg_reg2dp_bn_base_addr_high
  port [:u_reg, :reg2dp_bn_base_addr_low] => :u_reg_reg2dp_bn_base_addr_low
  port [:u_reg, :reg2dp_bn_batch_stride] => :u_reg_reg2dp_bn_batch_stride
  port [:u_reg, :reg2dp_bn_line_stride] => :u_reg_reg2dp_bn_line_stride
  port [:u_reg, :reg2dp_bn_surface_stride] => :u_reg_reg2dp_bn_surface_stride
  port [:u_reg, :reg2dp_brdma_data_mode] => :reg2dp_brdma_data_mode
  port [:u_reg, :reg2dp_brdma_data_size] => :reg2dp_brdma_data_size
  port [:u_reg, :reg2dp_brdma_data_use] => :u_reg_reg2dp_brdma_data_use
  port [:u_reg, :reg2dp_brdma_disable] => :reg2dp_brdma_disable
  port [:u_reg, :reg2dp_brdma_ram_type] => :reg2dp_brdma_ram_type
  port [:u_reg, :reg2dp_bs_base_addr_high] => :u_reg_reg2dp_bs_base_addr_high
  port [:u_reg, :reg2dp_bs_base_addr_low] => :u_reg_reg2dp_bs_base_addr_low
  port [:u_reg, :reg2dp_bs_batch_stride] => :u_reg_reg2dp_bs_batch_stride
  port [:u_reg, :reg2dp_bs_line_stride] => :u_reg_reg2dp_bs_line_stride
  port [:u_reg, :reg2dp_bs_surface_stride] => :u_reg_reg2dp_bs_surface_stride
  port [:u_reg, :reg2dp_channel] => :u_reg_reg2dp_channel
  port [:u_reg, :reg2dp_flying_mode] => :reg2dp_flying_mode
  port [:u_reg, :reg2dp_height] => :u_reg_reg2dp_height
  port [:u_reg, :reg2dp_in_precision] => :u_reg_reg2dp_in_precision
  port [:u_reg, :reg2dp_nrdma_data_mode] => :reg2dp_nrdma_data_mode
  port [:u_reg, :reg2dp_nrdma_data_size] => :reg2dp_nrdma_data_size
  port [:u_reg, :reg2dp_nrdma_data_use] => :u_reg_reg2dp_nrdma_data_use
  port [:u_reg, :reg2dp_nrdma_disable] => :reg2dp_nrdma_disable
  port [:u_reg, :reg2dp_nrdma_ram_type] => :reg2dp_nrdma_ram_type
  port [:u_reg, :reg2dp_op_en] => :reg2dp_op_en
  port [:u_reg, :reg2dp_out_precision] => :u_reg_reg2dp_out_precision
  port [:u_reg, :reg2dp_perf_dma_en] => :reg2dp_perf_dma_en
  port [:u_reg, :reg2dp_perf_nan_inf_count_en] => :reg2dp_perf_nan_inf_count_en
  port [:u_reg, :reg2dp_proc_precision] => :u_reg_reg2dp_proc_precision
  port [:u_reg, :reg2dp_src_base_addr_high] => :u_reg_reg2dp_src_base_addr_high
  port [:u_reg, :reg2dp_src_base_addr_low] => :u_reg_reg2dp_src_base_addr_low
  port [:u_reg, :reg2dp_src_line_stride] => :u_reg_reg2dp_src_line_stride
  port [:u_reg, :reg2dp_src_ram_type] => :reg2dp_src_ram_type
  port [:u_reg, :reg2dp_src_surface_stride] => :u_reg_reg2dp_src_surface_stride
  port [:u_reg, :reg2dp_width] => :u_reg_reg2dp_width
  port [:u_reg, :reg2dp_winograd] => :reg2dp_winograd
  port [:u_reg, :sdp_rdma2csb_resp_pd] => :u_reg_sdp_rdma2csb_resp_pd
  port [:u_reg, :sdp_rdma2csb_resp_valid] => :sdp_rdma2csb_resp_valid
  port [:u_reg, :slcg_op_en] => :u_reg_slcg_op_en

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mrdma_done_pending: 0 } do
    mrdma_done_pending <= mux(dp2reg_done, lit(0, width: 1), mux(mrdma_done, lit(1, width: 1), mrdma_done_pending))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { brdma_done_pending: 0 } do
    brdma_done_pending <= mux(dp2reg_done, lit(0, width: 1), mux(brdma_done, lit(1, width: 1), brdma_done_pending))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { nrdma_done_pending: 0 } do
    nrdma_done_pending <= mux(dp2reg_done, lit(0, width: 1), mux(nrdma_done, lit(1, width: 1), nrdma_done_pending))
  end

  behavior do
    mrdma_slcg_op_en <= slcg_op_en[0]
    brdma_slcg_op_en <= slcg_op_en[1]
    nrdma_slcg_op_en <= slcg_op_en[2]
    erdma_slcg_op_en <= slcg_op_en[3]
    mrdma_op_en <= ((reg2dp_op_en & (~mrdma_done_pending)) & (~mrdma_disable))
    brdma_op_en <= ((reg2dp_op_en & (~brdma_done_pending)) & (~brdma_disable))
    nrdma_op_en <= ((reg2dp_op_en & (~nrdma_done_pending)) & (~nrdma_disable))
    erdma_done_pending <= lit(0, width: 1)
    erdma_done <= lit(0, width: 1)
    _dp2reg_done_1 = (((mrdma_done_pending | mrdma_done) | mrdma_disable) & ((brdma_done_pending | brdma_done) | brdma_disable))
    _dp2reg_done_2 = ((_dp2reg_done_1 & ((nrdma_done_pending | nrdma_done) | nrdma_disable)) & ((erdma_done_pending | erdma_done) | erdma_disable))
    dp2reg_done <= (reg2dp_op_en & _dp2reg_done_2)
    mrdma_disable <= (reg2dp_flying_mode == lit(1, width: 1))
    brdma_disable <= (reg2dp_brdma_disable == lit(1, width: 1))
    nrdma_disable <= (reg2dp_nrdma_disable == lit(1, width: 1))
    erdma_disable <= lit(1, width: 1)
    sdp2mcif_rd_req_pd <= u_mrdma_sdp2mcif_rd_req_pd
    sdp_mrdma2cmux_pd <= u_mrdma_sdp_mrdma2cmux_pd
    u_mrdma_reg2dp_src_base_addr_low <= reg2dp_src_base_addr_low[31..3]
    u_mrdma_reg2dp_src_line_stride <= reg2dp_src_line_stride[31..3]
    u_mrdma_reg2dp_src_surface_stride <= reg2dp_src_surface_stride[31..3]
    dp2reg_mrdma_stall <= u_mrdma_dp2reg_mrdma_stall
    dp2reg_status_inf_input_num <= u_mrdma_dp2reg_status_inf_input_num
    dp2reg_status_nan_input_num <= u_mrdma_dp2reg_status_nan_input_num
    sdp_b2mcif_rd_req_pd <= u_brdma_sdp_b2mcif_rd_req_pd
    u_brdma_reg2dp_bs_base_addr_low <= reg2dp_bs_base_addr_low[31..3]
    u_brdma_reg2dp_bs_line_stride <= reg2dp_bs_line_stride[31..3]
    u_brdma_reg2dp_bs_surface_stride <= reg2dp_bs_surface_stride[31..3]
    dp2reg_brdma_stall <= u_brdma_dp2reg_brdma_stall
    sdp_brdma2dp_alu_pd <= u_brdma_sdp_brdma2dp_alu_pd
    sdp_brdma2dp_mul_pd <= u_brdma_sdp_brdma2dp_mul_pd
    sdp_n2mcif_rd_req_pd <= u_nrdma_sdp_n2mcif_rd_req_pd
    u_nrdma_reg2dp_bn_base_addr_low <= reg2dp_bn_base_addr_low[31..3]
    u_nrdma_reg2dp_bn_line_stride <= reg2dp_bn_line_stride[31..3]
    u_nrdma_reg2dp_bn_surface_stride <= reg2dp_bn_surface_stride[31..3]
    dp2reg_nrdma_stall <= u_nrdma_dp2reg_nrdma_stall
    sdp_nrdma2dp_alu_pd <= u_nrdma_sdp_nrdma2dp_alu_pd
    sdp_nrdma2dp_mul_pd <= u_nrdma_sdp_nrdma2dp_mul_pd
    u_reg_dp2reg_erdma_stall <= lit(0, width: 32)
    reg2dp_batch_number <= u_reg_reg2dp_batch_number
    reg2dp_bn_base_addr_high <= u_reg_reg2dp_bn_base_addr_high
    reg2dp_bn_base_addr_low <= u_reg_reg2dp_bn_base_addr_low
    reg2dp_bn_batch_stride <= u_reg_reg2dp_bn_batch_stride
    reg2dp_bn_line_stride <= u_reg_reg2dp_bn_line_stride
    reg2dp_bn_surface_stride <= u_reg_reg2dp_bn_surface_stride
    reg2dp_brdma_data_use <= u_reg_reg2dp_brdma_data_use
    reg2dp_bs_base_addr_high <= u_reg_reg2dp_bs_base_addr_high
    reg2dp_bs_base_addr_low <= u_reg_reg2dp_bs_base_addr_low
    reg2dp_bs_batch_stride <= u_reg_reg2dp_bs_batch_stride
    reg2dp_bs_line_stride <= u_reg_reg2dp_bs_line_stride
    reg2dp_bs_surface_stride <= u_reg_reg2dp_bs_surface_stride
    reg2dp_channel <= u_reg_reg2dp_channel
    reg2dp_height <= u_reg_reg2dp_height
    reg2dp_in_precision <= u_reg_reg2dp_in_precision
    reg2dp_nrdma_data_use <= u_reg_reg2dp_nrdma_data_use
    reg2dp_out_precision <= u_reg_reg2dp_out_precision
    reg2dp_proc_precision <= u_reg_reg2dp_proc_precision
    reg2dp_src_base_addr_high <= u_reg_reg2dp_src_base_addr_high
    reg2dp_src_base_addr_low <= u_reg_reg2dp_src_base_addr_low
    reg2dp_src_line_stride <= u_reg_reg2dp_src_line_stride
    reg2dp_src_surface_stride <= u_reg_reg2dp_src_surface_stride
    reg2dp_width <= u_reg_reg2dp_width
    sdp_rdma2csb_resp_pd <= u_reg_sdp_rdma2csb_resp_pd
    slcg_op_en <= u_reg_slcg_op_en
  end
end
