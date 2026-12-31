# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/top/NV_NVDLA_partition_p.v:3 (fixed configuration)
class NvNvdlaPartitionP < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_partition_p"
  end

  input :cacc2sdp_pd, width: 34
  input :cacc2sdp_valid
  input :csb2sdp_rdma_req_pd, width: 63
  input :csb2sdp_rdma_req_pvld
  input :csb2sdp_req_pd, width: 63
  input :csb2sdp_req_pvld
  input :direct_reset_
  input :dla_reset_rstn
  input :global_clk_ovr_on
  input :nvdla_clk_ovr_on
  input :nvdla_core_clk
  input :pwrbus_ram_pd, width: 32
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
  input :mcif2sdp_rd_rsp_pd, width: 65
  input :mcif2sdp_rd_rsp_valid
  input :mcif2sdp_wr_rsp_complete
  input :sdp2mcif_rd_req_ready
  input :sdp2mcif_wr_req_ready
  output :mcif2sdp_rd_rsp_ready
  output :sdp2mcif_rd_cdt_lat_fifo_pop
  output :sdp2mcif_rd_req_pd, width: 47
  output :sdp2mcif_rd_req_valid
  output :sdp2mcif_wr_req_pd, width: 66
  output :sdp2mcif_wr_req_valid
  input :sdp2pdp_ready
  input :test_mode
  input :tmc2slcg_disable_clock_gating
  output :cacc2sdp_ready
  output :csb2sdp_rdma_req_prdy
  output :csb2sdp_req_prdy
  output :sdp2csb_resp_pd, width: 34
  output :sdp2csb_resp_valid
  output :sdp2glb_done_intr_pd, width: 2
  output :sdp2pdp_pd, width: 8
  output :sdp2pdp_valid
  output :sdp_rdma2csb_resp_pd, width: 34
  output :sdp_rdma2csb_resp_valid

  wire :dla_clk_ovr_on_sync
  wire :global_clk_ovr_on_sync
  wire :nvdla_core_rstn

  instance :u_partition_p_reset, NvNvdlaReset
  port :dla_reset_rstn => [:u_partition_p_reset, :dla_reset_rstn]
  port :direct_reset_ => [:u_partition_p_reset, :direct_reset_]
  port :test_mode => [:u_partition_p_reset, :test_mode]
  port [:u_partition_p_reset, :synced_rstn] => :nvdla_core_rstn
  port :nvdla_core_clk => [:u_partition_p_reset, :nvdla_clk]

  instance :u_dla_clk_ovr_on_sync, NvNvdlaSync3d
  port :nvdla_core_clk => [:u_dla_clk_ovr_on_sync, :clk]
  port :nvdla_clk_ovr_on => [:u_dla_clk_ovr_on_sync, :sync_i]
  port [:u_dla_clk_ovr_on_sync, :sync_o] => :dla_clk_ovr_on_sync

  instance :u_global_clk_ovr_on_sync, NvNvdlaSync3dS
  port :nvdla_core_clk => [:u_global_clk_ovr_on_sync, :clk]
  port :nvdla_core_rstn => [:u_global_clk_ovr_on_sync, :prst]
  port :global_clk_ovr_on => [:u_global_clk_ovr_on_sync, :sync_i]
  port [:u_global_clk_ovr_on_sync, :sync_o] => :global_clk_ovr_on_sync

  instance :u_NV_NVDLA_sdp, NvNvdlaSdp
  port :cacc2sdp_pd => [:u_NV_NVDLA_sdp, :cacc2sdp_pd]
  port :cacc2sdp_valid => [:u_NV_NVDLA_sdp, :cacc2sdp_valid]
  port [:u_NV_NVDLA_sdp, :cacc2sdp_ready] => :cacc2sdp_ready
  port :csb2sdp_rdma_req_pd => [:u_NV_NVDLA_sdp, :csb2sdp_rdma_req_pd]
  port :csb2sdp_rdma_req_pvld => [:u_NV_NVDLA_sdp, :csb2sdp_rdma_req_pvld]
  port :csb2sdp_req_pd => [:u_NV_NVDLA_sdp, :csb2sdp_req_pd]
  port :csb2sdp_req_pvld => [:u_NV_NVDLA_sdp, :csb2sdp_req_pvld]
  port :dla_clk_ovr_on_sync => [:u_NV_NVDLA_sdp, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_NV_NVDLA_sdp, :global_clk_ovr_on_sync]
  port [:u_NV_NVDLA_sdp, :sdp_b2mcif_rd_cdt_lat_fifo_pop] => :sdp_b2mcif_rd_cdt_lat_fifo_pop
  port [:u_NV_NVDLA_sdp, :sdp_b2mcif_rd_req_pd] => :sdp_b2mcif_rd_req_pd
  port [:u_NV_NVDLA_sdp, :sdp_b2mcif_rd_req_valid] => :sdp_b2mcif_rd_req_valid
  port :sdp_b2mcif_rd_req_ready => [:u_NV_NVDLA_sdp, :sdp_b2mcif_rd_req_ready]
  port :mcif2sdp_b_rd_rsp_pd => [:u_NV_NVDLA_sdp, :mcif2sdp_b_rd_rsp_pd]
  port :mcif2sdp_b_rd_rsp_valid => [:u_NV_NVDLA_sdp, :mcif2sdp_b_rd_rsp_valid]
  port [:u_NV_NVDLA_sdp, :mcif2sdp_b_rd_rsp_ready] => :mcif2sdp_b_rd_rsp_ready
  port [:u_NV_NVDLA_sdp, :sdp_n2mcif_rd_cdt_lat_fifo_pop] => :sdp_n2mcif_rd_cdt_lat_fifo_pop
  port [:u_NV_NVDLA_sdp, :sdp_n2mcif_rd_req_pd] => :sdp_n2mcif_rd_req_pd
  port [:u_NV_NVDLA_sdp, :sdp_n2mcif_rd_req_valid] => :sdp_n2mcif_rd_req_valid
  port :sdp_n2mcif_rd_req_ready => [:u_NV_NVDLA_sdp, :sdp_n2mcif_rd_req_ready]
  port :mcif2sdp_n_rd_rsp_pd => [:u_NV_NVDLA_sdp, :mcif2sdp_n_rd_rsp_pd]
  port :mcif2sdp_n_rd_rsp_valid => [:u_NV_NVDLA_sdp, :mcif2sdp_n_rd_rsp_valid]
  port [:u_NV_NVDLA_sdp, :mcif2sdp_n_rd_rsp_ready] => :mcif2sdp_n_rd_rsp_ready
  port [:u_NV_NVDLA_sdp, :sdp2mcif_rd_cdt_lat_fifo_pop] => :sdp2mcif_rd_cdt_lat_fifo_pop
  port [:u_NV_NVDLA_sdp, :sdp2mcif_rd_req_pd] => :sdp2mcif_rd_req_pd
  port [:u_NV_NVDLA_sdp, :sdp2mcif_rd_req_valid] => :sdp2mcif_rd_req_valid
  port :sdp2mcif_rd_req_ready => [:u_NV_NVDLA_sdp, :sdp2mcif_rd_req_ready]
  port :mcif2sdp_rd_rsp_pd => [:u_NV_NVDLA_sdp, :mcif2sdp_rd_rsp_pd]
  port :mcif2sdp_rd_rsp_valid => [:u_NV_NVDLA_sdp, :mcif2sdp_rd_rsp_valid]
  port [:u_NV_NVDLA_sdp, :mcif2sdp_rd_rsp_ready] => :mcif2sdp_rd_rsp_ready
  port [:u_NV_NVDLA_sdp, :sdp2mcif_wr_req_pd] => :sdp2mcif_wr_req_pd
  port [:u_NV_NVDLA_sdp, :sdp2mcif_wr_req_valid] => :sdp2mcif_wr_req_valid
  port :sdp2mcif_wr_req_ready => [:u_NV_NVDLA_sdp, :sdp2mcif_wr_req_ready]
  port :mcif2sdp_wr_rsp_complete => [:u_NV_NVDLA_sdp, :mcif2sdp_wr_rsp_complete]
  port :nvdla_core_clk => [:u_NV_NVDLA_sdp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_sdp, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_NV_NVDLA_sdp, :pwrbus_ram_pd]
  port :tmc2slcg_disable_clock_gating => [:u_NV_NVDLA_sdp, :tmc2slcg_disable_clock_gating]
  port [:u_NV_NVDLA_sdp, :sdp2glb_done_intr_pd] => :sdp2glb_done_intr_pd
  port [:u_NV_NVDLA_sdp, :csb2sdp_rdma_req_prdy] => :csb2sdp_rdma_req_prdy
  port [:u_NV_NVDLA_sdp, :csb2sdp_req_prdy] => :csb2sdp_req_prdy
  port [:u_NV_NVDLA_sdp, :sdp2csb_resp_pd] => :sdp2csb_resp_pd
  port [:u_NV_NVDLA_sdp, :sdp2csb_resp_valid] => :sdp2csb_resp_valid
  port [:u_NV_NVDLA_sdp, :sdp_rdma2csb_resp_pd] => :sdp_rdma2csb_resp_pd
  port [:u_NV_NVDLA_sdp, :sdp_rdma2csb_resp_valid] => :sdp_rdma2csb_resp_valid
  port [:u_NV_NVDLA_sdp, :sdp2pdp_pd] => :sdp2pdp_pd
  port [:u_NV_NVDLA_sdp, :sdp2pdp_valid] => :sdp2pdp_valid
  port :sdp2pdp_ready => [:u_NV_NVDLA_sdp, :sdp2pdp_ready]
end
