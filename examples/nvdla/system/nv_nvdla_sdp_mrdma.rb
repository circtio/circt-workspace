# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_mrdma.v:2 (fixed configuration)
class NvNvdlaSdpMrdma < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_mrdma"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :tmc2slcg_disable_clock_gating
  input :mrdma_slcg_op_en
  input :mrdma_disable
  output :sdp2mcif_rd_cdt_lat_fifo_pop
  output :sdp2mcif_rd_req_pd, width: 47
  output :sdp2mcif_rd_req_valid
  input :sdp2mcif_rd_req_ready
  input :mcif2sdp_rd_rsp_pd, width: 65
  input :mcif2sdp_rd_rsp_valid
  output :mcif2sdp_rd_rsp_ready
  output :sdp_mrdma2cmux_pd, width: 258
  output :sdp_mrdma2cmux_valid
  input :sdp_mrdma2cmux_ready
  input :reg2dp_op_en
  input :reg2dp_batch_number, width: 5
  input :reg2dp_channel, width: 13
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :reg2dp_in_precision, width: 2
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_src_ram_type
  input :reg2dp_src_base_addr_high, width: 32
  input :reg2dp_src_base_addr_low, width: 29
  input :reg2dp_src_line_stride, width: 29
  input :reg2dp_src_surface_stride, width: 29
  input :reg2dp_perf_dma_en
  input :reg2dp_perf_nan_inf_count_en
  output :dp2reg_done
  output :dp2reg_mrdma_stall, width: 32
  output :dp2reg_status_inf_input_num, width: 32
  output :dp2reg_status_nan_input_num, width: 32

  wire :layer_process
  wire :nvdla_gated_clk
  wire :op_load
  wire :eg_done
  wire :cq2eg_pd, width: 14
  wire :cq2eg_prdy
  wire :cq2eg_pvld
  wire :ig2cq_pd, width: 14
  wire :ig2cq_prdy
  wire :ig2cq_pvld
  wire :dma_rd_cdt_lat_fifo_pop
  wire :dma_rd_req_pd, width: 47
  wire :dma_rd_req_ram_type
  wire :dma_rd_req_rdy
  wire :dma_rd_req_vld
  wire :dma_rd_rsp_ram_type
  wire :dma_rd_rsp_pd, width: 65
  wire :dma_rd_rsp_rdy
  wire :dma_rd_rsp_vld
  wire :u_ig_ig2cq_pd, width: 14
  wire :u_ig_dma_rd_req_pd, width: 47
  wire :u_ig_dp2reg_mrdma_stall, width: 32
  wire :u_cq_cq2eg_pd, width: 14
  wire :u_eg_sdp_mrdma2cmux_pd, width: 258
  wire :u_eg_dp2reg_status_inf_input_num, width: 32
  wire :u_eg_dp2reg_status_nan_input_num, width: 32
  wire :u_NV_NVDLA_SDP_RDMA_dmaif_sdp2mcif_rd_req_pd, width: 47
  wire :u_NV_NVDLA_SDP_RDMA_dmaif_dma_rd_rsp_pd, width: 65

  instance :u_gate, NvNvdlaSdpMrdmaGate
  port :nvdla_core_clk => [:u_gate, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_gate, :nvdla_core_rstn]
  port :dla_clk_ovr_on_sync => [:u_gate, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_gate, :global_clk_ovr_on_sync]
  port :mrdma_disable => [:u_gate, :mrdma_disable]
  port :mrdma_slcg_op_en => [:u_gate, :mrdma_slcg_op_en]
  port :tmc2slcg_disable_clock_gating => [:u_gate, :tmc2slcg_disable_clock_gating]
  port [:u_gate, :nvdla_gated_clk] => :nvdla_gated_clk

  instance :u_ig, NvNvdlaSdpMrdmaIg
  port :nvdla_gated_clk => [:u_ig, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ig, :nvdla_core_rstn]
  port :op_load => [:u_ig, :op_load]
  port [:u_ig, :ig2cq_pd] => :u_ig_ig2cq_pd
  port [:u_ig, :ig2cq_pvld] => :ig2cq_pvld
  port :ig2cq_prdy => [:u_ig, :ig2cq_prdy]
  port [:u_ig, :dma_rd_req_ram_type] => :dma_rd_req_ram_type
  port [:u_ig, :dma_rd_req_pd] => :u_ig_dma_rd_req_pd
  port [:u_ig, :dma_rd_req_vld] => :dma_rd_req_vld
  port :dma_rd_req_rdy => [:u_ig, :dma_rd_req_rdy]
  port :reg2dp_batch_number => [:u_ig, :reg2dp_batch_number]
  port :reg2dp_channel => [:u_ig, :reg2dp_channel]
  port :reg2dp_height => [:u_ig, :reg2dp_height]
  port :reg2dp_width => [:u_ig, :reg2dp_width]
  port :reg2dp_in_precision => [:u_ig, :reg2dp_in_precision]
  port :reg2dp_proc_precision => [:u_ig, :reg2dp_proc_precision]
  port :reg2dp_src_base_addr_high => [:u_ig, :reg2dp_src_base_addr_high]
  port :reg2dp_src_base_addr_low => [:u_ig, :reg2dp_src_base_addr_low]
  port :reg2dp_src_line_stride => [:u_ig, :reg2dp_src_line_stride]
  port :reg2dp_src_ram_type => [:u_ig, :reg2dp_src_ram_type]
  port :reg2dp_src_surface_stride => [:u_ig, :reg2dp_src_surface_stride]
  port :reg2dp_perf_dma_en => [:u_ig, :reg2dp_perf_dma_en]
  port [:u_ig, :dp2reg_mrdma_stall] => :u_ig_dp2reg_mrdma_stall

  instance :u_cq, NvNvdlaSdpMrdmaCq16x14
  port :nvdla_gated_clk => [:u_cq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cq, :nvdla_core_rstn]
  port [:u_cq, :ig2cq_prdy] => :ig2cq_prdy
  port :ig2cq_pvld => [:u_cq, :ig2cq_pvld]
  port :ig2cq_pd => [:u_cq, :ig2cq_pd]
  port :cq2eg_prdy => [:u_cq, :cq2eg_prdy]
  port [:u_cq, :cq2eg_pvld] => :cq2eg_pvld
  port [:u_cq, :cq2eg_pd] => :u_cq_cq2eg_pd
  port :pwrbus_ram_pd => [:u_cq, :pwrbus_ram_pd]

  instance :u_eg, NvNvdlaSdpMrdmaEg
  port :nvdla_gated_clk => [:u_eg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_eg, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_eg, :pwrbus_ram_pd]
  port :op_load => [:u_eg, :op_load]
  port [:u_eg, :eg_done] => :eg_done
  port :cq2eg_pd => [:u_eg, :cq2eg_pd]
  port :cq2eg_pvld => [:u_eg, :cq2eg_pvld]
  port [:u_eg, :cq2eg_prdy] => :cq2eg_prdy
  port [:u_eg, :dma_rd_rsp_ram_type] => :dma_rd_rsp_ram_type
  port :dma_rd_rsp_pd => [:u_eg, :dma_rd_rsp_pd]
  port :dma_rd_rsp_vld => [:u_eg, :dma_rd_rsp_vld]
  port [:u_eg, :dma_rd_rsp_rdy] => :dma_rd_rsp_rdy
  port [:u_eg, :dma_rd_cdt_lat_fifo_pop] => :dma_rd_cdt_lat_fifo_pop
  port [:u_eg, :sdp_mrdma2cmux_pd] => :u_eg_sdp_mrdma2cmux_pd
  port [:u_eg, :sdp_mrdma2cmux_valid] => :sdp_mrdma2cmux_valid
  port :sdp_mrdma2cmux_ready => [:u_eg, :sdp_mrdma2cmux_ready]
  port :reg2dp_src_ram_type => [:u_eg, :reg2dp_src_ram_type]
  port :reg2dp_width => [:u_eg, :reg2dp_width]
  port :reg2dp_height => [:u_eg, :reg2dp_height]
  port :reg2dp_in_precision => [:u_eg, :reg2dp_in_precision]
  port :reg2dp_proc_precision => [:u_eg, :reg2dp_proc_precision]
  port :reg2dp_perf_nan_inf_count_en => [:u_eg, :reg2dp_perf_nan_inf_count_en]
  port [:u_eg, :dp2reg_status_inf_input_num] => :u_eg_dp2reg_status_inf_input_num
  port [:u_eg, :dp2reg_status_nan_input_num] => :u_eg_dp2reg_status_nan_input_num

  instance :u_NV_NVDLA_SDP_RDMA_dmaif, NvNvdlaSdpRdmaDmaif
  port :nvdla_gated_clk => [:u_NV_NVDLA_SDP_RDMA_dmaif, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_SDP_RDMA_dmaif, :nvdla_core_rstn]
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :sdp2mcif_rd_req_pd] => :u_NV_NVDLA_SDP_RDMA_dmaif_sdp2mcif_rd_req_pd
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :sdp2mcif_rd_req_valid] => :sdp2mcif_rd_req_valid
  port :sdp2mcif_rd_req_ready => [:u_NV_NVDLA_SDP_RDMA_dmaif, :sdp2mcif_rd_req_ready]
  port :mcif2sdp_rd_rsp_pd => [:u_NV_NVDLA_SDP_RDMA_dmaif, :mcif2sdp_rd_rsp_pd]
  port :mcif2sdp_rd_rsp_valid => [:u_NV_NVDLA_SDP_RDMA_dmaif, :mcif2sdp_rd_rsp_valid]
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :mcif2sdp_rd_rsp_ready] => :mcif2sdp_rd_rsp_ready
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :sdp2mcif_rd_cdt_lat_fifo_pop] => :sdp2mcif_rd_cdt_lat_fifo_pop
  port :dma_rd_req_ram_type => [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_req_ram_type]
  port :dma_rd_req_pd => [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_req_pd]
  port :dma_rd_req_vld => [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_req_vld]
  port [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_req_rdy] => :dma_rd_req_rdy
  port :dma_rd_rsp_ram_type => [:u_NV_NVDLA_SDP_RDMA_dmaif, :dma_rd_rsp_ram_type]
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
    dp2reg_mrdma_stall <= u_ig_dp2reg_mrdma_stall
    cq2eg_pd <= u_cq_cq2eg_pd
    sdp_mrdma2cmux_pd <= u_eg_sdp_mrdma2cmux_pd
    dp2reg_status_inf_input_num <= u_eg_dp2reg_status_inf_input_num
    dp2reg_status_nan_input_num <= u_eg_dp2reg_status_nan_input_num
    sdp2mcif_rd_req_pd <= u_NV_NVDLA_SDP_RDMA_dmaif_sdp2mcif_rd_req_pd
    dma_rd_rsp_pd <= u_NV_NVDLA_SDP_RDMA_dmaif_dma_rd_rsp_pd
  end
end
