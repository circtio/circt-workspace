# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_brdma.v:2 (fixed configuration)
class NvNvdlaSdpBrdma < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_brdma"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :tmc2slcg_disable_clock_gating
  input :brdma_disable
  input :brdma_slcg_op_en
  output :sdp_b2mcif_rd_cdt_lat_fifo_pop
  output :sdp_b2mcif_rd_req_pd, width: 47
  output :sdp_b2mcif_rd_req_valid
  input :sdp_b2mcif_rd_req_ready
  input :mcif2sdp_b_rd_rsp_pd, width: 65
  input :mcif2sdp_b_rd_rsp_valid
  output :mcif2sdp_b_rd_rsp_ready
  input :reg2dp_brdma_data_mode
  input :reg2dp_brdma_data_size
  input :reg2dp_brdma_data_use, width: 2
  input :reg2dp_brdma_ram_type
  input :reg2dp_bs_base_addr_high, width: 32
  input :reg2dp_bs_base_addr_low, width: 29
  input :reg2dp_bs_line_stride, width: 29
  input :reg2dp_bs_surface_stride, width: 29
  input :reg2dp_batch_number, width: 5
  input :reg2dp_channel, width: 13
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :reg2dp_op_en
  input :reg2dp_out_precision, width: 2
  input :reg2dp_perf_dma_en
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_winograd
  output :dp2reg_brdma_stall, width: 32
  output :dp2reg_done
  input :sdp_brdma2dp_alu_ready
  input :sdp_brdma2dp_mul_ready
  output :sdp_brdma2dp_alu_pd, width: 129
  output :sdp_brdma2dp_alu_valid
  output :sdp_brdma2dp_mul_pd, width: 129
  output :sdp_brdma2dp_mul_valid

  wire :nvdla_gated_clk
  wire :op_load
  wire :eg_done
  wire :layer_process
  wire :ig2cq_pd, width: 16
  wire :ig2cq_prdy
  wire :ig2cq_pvld
  wire :cq2eg_pd, width: 16
  wire :cq2eg_prdy
  wire :cq2eg_pvld
  wire :dma_rd_cdt_lat_fifo_pop
  wire :dma_rd_req_pd, width: 47
  wire :dma_rd_req_rdy
  wire :dma_rd_req_vld
  wire :dma_rd_rsp_pd, width: 65
  wire :dma_rd_rsp_rdy
  wire :dma_rd_rsp_vld
  wire :lat_fifo_rd_pd, width: 65
  wire :lat_fifo_rd_pvld
  wire :lat_fifo_rd_prdy
  wire :u_ig_ig2cq_pd, width: 16
  wire :u_ig_dma_rd_req_pd, width: 47
  wire :u_ig_dp2reg_rdma_stall, width: 32
  wire :u_cq_cq2eg_pd, width: 16
  wire :u_eg_sdp_rdma2dp_alu_pd, width: 129
  wire :u_eg_sdp_rdma2dp_mul_pd, width: 129
  wire :u_lat_fifo_lat_rd_pd, width: 65
  wire :u_NV_NVDLA_SDP_RDMA_dmaif_sdp2mcif_rd_req_pd, width: 47
  wire :u_NV_NVDLA_SDP_RDMA_dmaif_dma_rd_rsp_pd, width: 65

  instance :u_gate, NvNvdlaSdpBrdmaGate
  port :nvdla_core_clk => [:u_gate, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_gate, :nvdla_core_rstn]
  port :brdma_disable => [:u_gate, :brdma_disable]
  port :brdma_slcg_op_en => [:u_gate, :brdma_slcg_op_en]
  port :dla_clk_ovr_on_sync => [:u_gate, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_gate, :global_clk_ovr_on_sync]
  port :tmc2slcg_disable_clock_gating => [:u_gate, :tmc2slcg_disable_clock_gating]
  port [:u_gate, :nvdla_gated_clk] => :nvdla_gated_clk

  instance :u_ig, NvNvdlaSdpRdmaIg
  port :nvdla_gated_clk => [:u_ig, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ig, :nvdla_core_rstn]
  port :op_load => [:u_ig, :op_load]
  port [:u_ig, :ig2cq_pd] => :u_ig_ig2cq_pd
  port [:u_ig, :ig2cq_pvld] => :ig2cq_pvld
  port :ig2cq_prdy => [:u_ig, :ig2cq_prdy]
  port [:u_ig, :dma_rd_req_pd] => :u_ig_dma_rd_req_pd
  port [:u_ig, :dma_rd_req_vld] => :dma_rd_req_vld
  port :dma_rd_req_rdy => [:u_ig, :dma_rd_req_rdy]
  port :reg2dp_op_en => [:u_ig, :reg2dp_op_en]
  port :reg2dp_winograd => [:u_ig, :reg2dp_winograd]
  port :reg2dp_channel => [:u_ig, :reg2dp_channel]
  port :reg2dp_height => [:u_ig, :reg2dp_height]
  port :reg2dp_width => [:u_ig, :reg2dp_width]
  port :reg2dp_brdma_data_mode => [:u_ig, :reg2dp_rdma_data_mode]
  port :reg2dp_brdma_data_size => [:u_ig, :reg2dp_rdma_data_size]
  port :reg2dp_brdma_data_use => [:u_ig, :reg2dp_rdma_data_use]
  port :reg2dp_bs_base_addr_high => [:u_ig, :reg2dp_base_addr_high]
  port :reg2dp_bs_base_addr_low => [:u_ig, :reg2dp_base_addr_low]
  port :reg2dp_bs_line_stride => [:u_ig, :reg2dp_line_stride]
  port :reg2dp_bs_surface_stride => [:u_ig, :reg2dp_surface_stride]
  port :reg2dp_proc_precision => [:u_ig, :reg2dp_proc_precision]
  port :reg2dp_perf_dma_en => [:u_ig, :reg2dp_perf_dma_en]
  port [:u_ig, :dp2reg_rdma_stall] => :u_ig_dp2reg_rdma_stall

  instance :u_cq, NvNvdlaSdpBrdmaCq16x16
  port :nvdla_gated_clk => [:u_cq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cq, :nvdla_core_rstn]
  port [:u_cq, :ig2cq_prdy] => :ig2cq_prdy
  port :ig2cq_pvld => [:u_cq, :ig2cq_pvld]
  port :ig2cq_pd => [:u_cq, :ig2cq_pd]
  port :cq2eg_prdy => [:u_cq, :cq2eg_prdy]
  port [:u_cq, :cq2eg_pvld] => :cq2eg_pvld
  port [:u_cq, :cq2eg_pd] => :u_cq_cq2eg_pd
  port :pwrbus_ram_pd => [:u_cq, :pwrbus_ram_pd]

  instance :u_eg, NvNvdlaSdpRdmaEg
  port :nvdla_gated_clk => [:u_eg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_eg, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_eg, :pwrbus_ram_pd]
  port :op_load => [:u_eg, :op_load]
  port [:u_eg, :eg_done] => :eg_done
  port :cq2eg_pd => [:u_eg, :cq2eg_pd]
  port :cq2eg_pvld => [:u_eg, :cq2eg_pvld]
  port [:u_eg, :cq2eg_prdy] => :cq2eg_prdy
  port :lat_fifo_rd_pd => [:u_eg, :lat_fifo_rd_pd]
  port :lat_fifo_rd_pvld => [:u_eg, :lat_fifo_rd_pvld]
  port [:u_eg, :lat_fifo_rd_prdy] => :lat_fifo_rd_prdy
  port [:u_eg, :dma_rd_cdt_lat_fifo_pop] => :dma_rd_cdt_lat_fifo_pop
  port [:u_eg, :sdp_rdma2dp_alu_pd] => :u_eg_sdp_rdma2dp_alu_pd
  port [:u_eg, :sdp_rdma2dp_alu_valid] => :sdp_brdma2dp_alu_valid
  port :sdp_brdma2dp_alu_ready => [:u_eg, :sdp_rdma2dp_alu_ready]
  port [:u_eg, :sdp_rdma2dp_mul_pd] => :u_eg_sdp_rdma2dp_mul_pd
  port [:u_eg, :sdp_rdma2dp_mul_valid] => :sdp_brdma2dp_mul_valid
  port :sdp_brdma2dp_mul_ready => [:u_eg, :sdp_rdma2dp_mul_ready]
  port :reg2dp_batch_number => [:u_eg, :reg2dp_batch_number]
  port :reg2dp_channel => [:u_eg, :reg2dp_channel]
  port :reg2dp_height => [:u_eg, :reg2dp_height]
  port :reg2dp_width => [:u_eg, :reg2dp_width]
  port :reg2dp_proc_precision => [:u_eg, :reg2dp_proc_precision]
  port :reg2dp_out_precision => [:u_eg, :reg2dp_out_precision]
  port :reg2dp_brdma_data_mode => [:u_eg, :reg2dp_rdma_data_mode]
  port :reg2dp_brdma_data_size => [:u_eg, :reg2dp_rdma_data_size]
  port :reg2dp_brdma_data_use => [:u_eg, :reg2dp_rdma_data_use]

  instance :u_lat_fifo, NvNvdlaSdpBrdmaLatFifo16x65
  port :nvdla_gated_clk => [:u_lat_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_lat_fifo, :nvdla_core_rstn]
  port [:u_lat_fifo, :lat_wr_prdy] => :dma_rd_rsp_rdy
  port :dma_rd_rsp_vld => [:u_lat_fifo, :lat_wr_pvld]
  port :dma_rd_rsp_pd => [:u_lat_fifo, :lat_wr_pd]
  port :lat_fifo_rd_prdy => [:u_lat_fifo, :lat_rd_prdy]
  port [:u_lat_fifo, :lat_rd_pvld] => :lat_fifo_rd_pvld
  port [:u_lat_fifo, :lat_rd_pd] => :u_lat_fifo_lat_rd_pd
  port :pwrbus_ram_pd => [:u_lat_fifo, :pwrbus_ram_pd]

  instance :u_NV_NVDLA_SDP_RDMA_dmaif, NvNvdlaSdpRdmaDmaif
  port :nvdla_gated_clk => [:u_NV_NVDLA_SDP_RDMA_dmaif, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_SDP_RDMA_dmaif, :nvdla_core_rstn]
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :sdp2mcif_rd_req_pd] => :u_NV_NVDLA_SDP_RDMA_dmaif_sdp2mcif_rd_req_pd
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :sdp2mcif_rd_req_valid] => :sdp_b2mcif_rd_req_valid
  port :sdp_b2mcif_rd_req_ready => [:u_NV_NVDLA_SDP_RDMA_dmaif, :sdp2mcif_rd_req_ready]
  port :mcif2sdp_b_rd_rsp_pd => [:u_NV_NVDLA_SDP_RDMA_dmaif, :mcif2sdp_rd_rsp_pd]
  port :mcif2sdp_b_rd_rsp_valid => [:u_NV_NVDLA_SDP_RDMA_dmaif, :mcif2sdp_rd_rsp_valid]
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :mcif2sdp_rd_rsp_ready] => :mcif2sdp_b_rd_rsp_ready
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :sdp2mcif_rd_cdt_lat_fifo_pop] => :sdp_b2mcif_rd_cdt_lat_fifo_pop
  port :reg2dp_brdma_ram_type => [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_req_ram_type]
  port :dma_rd_req_pd => [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_req_pd]
  port :dma_rd_req_vld => [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_req_vld]
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_req_rdy] => :dma_rd_req_rdy
  port :reg2dp_brdma_ram_type => [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_rsp_ram_type]
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_rsp_pd] => :u_NV_NVDLA_SDP_RDMA_dmaif_dma_rd_rsp_pd
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_rsp_vld] => :dma_rd_rsp_vld
  port :dma_rd_rsp_rdy => [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_rsp_rdy]
  port :dma_rd_cdt_lat_fifo_pop => [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_cdt_lat_fifo_pop]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { layer_process: 0 } do
    layer_process <= mux(op_load, lit(1, width: 1), mux(eg_done, lit(0, width: 1), layer_process))
  end

  behavior do
    op_load <= (reg2dp_op_en & (~layer_process))
    dp2reg_done <= eg_done
    ig2cq_pd <= u_ig_ig2cq_pd
    dma_rd_req_pd <= u_ig_dma_rd_req_pd
    dp2reg_brdma_stall <= u_ig_dp2reg_rdma_stall
    cq2eg_pd <= u_cq_cq2eg_pd
    sdp_brdma2dp_alu_pd <= u_eg_sdp_rdma2dp_alu_pd
    sdp_brdma2dp_mul_pd <= u_eg_sdp_rdma2dp_mul_pd
    lat_fifo_rd_pd <= u_lat_fifo_lat_rd_pd
    sdp_b2mcif_rd_req_pd <= u_NV_NVDLA_SDP_RDMA_dmaif_sdp2mcif_rd_req_pd
    dma_rd_rsp_pd <= u_NV_NVDLA_SDP_RDMA_dmaif_dma_rd_rsp_pd
  end
end
