# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_RDMA_dmaif.v:2 (fixed configuration)
class NvNvdlaSdpRdmaDmaif < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_RDMA_dmaif"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :sdp2mcif_rd_req_pd, width: 47
  output :sdp2mcif_rd_req_valid
  input :sdp2mcif_rd_req_ready
  input :mcif2sdp_rd_rsp_pd, width: 65
  input :mcif2sdp_rd_rsp_valid
  output :mcif2sdp_rd_rsp_ready
  output :sdp2mcif_rd_cdt_lat_fifo_pop
  input :dma_rd_req_ram_type
  input :dma_rd_req_pd, width: 47
  input :dma_rd_req_vld
  output :dma_rd_req_rdy
  input :dma_rd_rsp_ram_type
  output :dma_rd_rsp_pd, width: 65
  output :dma_rd_rsp_vld
  input :dma_rd_rsp_rdy
  input :dma_rd_cdt_lat_fifo_pop

  instance :NV_NVDLA_SDP_RDMA_rdreq, NvNvdlaDmaifRdreq
  port :nvdla_core_clk => [:NV_NVDLA_SDP_RDMA_rdreq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_SDP_RDMA_rdreq, :nvdla_core_rstn]
  port :dma_rd_req_ram_type => [:NV_NVDLA_SDP_RDMA_rdreq, :reg2dp_src_ram_type]
  port [:NV_NVDLA_SDP_RDMA_rdreq, :mcif_rd_req_pd] => :sdp2mcif_rd_req_pd
  port [:NV_NVDLA_SDP_RDMA_rdreq, :mcif_rd_req_valid] => :sdp2mcif_rd_req_valid
  port :sdp2mcif_rd_req_ready => [:NV_NVDLA_SDP_RDMA_rdreq, :mcif_rd_req_ready]
  port :dma_rd_req_pd => [:NV_NVDLA_SDP_RDMA_rdreq, :dmaif_rd_req_pd]
  port :dma_rd_req_vld => [:NV_NVDLA_SDP_RDMA_rdreq, :dmaif_rd_req_vld]
  port [:NV_NVDLA_SDP_RDMA_rdreq, :dmaif_rd_req_rdy] => :dma_rd_req_rdy

  instance :NV_NVDLA_SDP_RDMA_rdrsp, NvNvdlaDmaifRdrsp
  port :nvdla_core_clk => [:NV_NVDLA_SDP_RDMA_rdrsp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_SDP_RDMA_rdrsp, :nvdla_core_rstn]
  port :mcif2sdp_rd_rsp_pd => [:NV_NVDLA_SDP_RDMA_rdrsp, :mcif_rd_rsp_pd]
  port :mcif2sdp_rd_rsp_valid => [:NV_NVDLA_SDP_RDMA_rdrsp, :mcif_rd_rsp_valid]
  port [:NV_NVDLA_SDP_RDMA_rdrsp, :mcif_rd_rsp_ready] => :mcif2sdp_rd_rsp_ready
  port [:NV_NVDLA_SDP_RDMA_rdrsp, :dmaif_rd_rsp_pd] => :dma_rd_rsp_pd
  port [:NV_NVDLA_SDP_RDMA_rdrsp, :dmaif_rd_rsp_pvld] => :dma_rd_rsp_vld
  port :dma_rd_rsp_rdy => [:NV_NVDLA_SDP_RDMA_rdrsp, :dmaif_rd_rsp_prdy]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp2mcif_rd_cdt_lat_fifo_pop: 0 } do
    sdp2mcif_rd_cdt_lat_fifo_pop <= (dma_rd_cdt_lat_fifo_pop & (dma_rd_rsp_ram_type == lit(1, width: 1)))
  end
end
