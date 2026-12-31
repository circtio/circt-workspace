# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/top/NV_NVDLA_partition_o.v:13 (fixed configuration)
class NvNvdlaPartitionO < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_partition_o"
  end

  input :test_mode
  input :direct_reset_
  input :global_clk_ovr_on
  input :tmc2slcg_disable_clock_gating
  input :cdma2csb_resp_valid
  input :cdma2csb_resp_pd, width: 34
  input :cdma_dat2glb_done_intr_pd, width: 2
  input :cdma_dat2mcif_rd_req_valid
  output :cdma_dat2mcif_rd_req_ready
  input :cdma_dat2mcif_rd_req_pd, width: 47
  input :cdma_wt2glb_done_intr_pd, width: 2
  input :cdma_wt2mcif_rd_req_valid
  output :cdma_wt2mcif_rd_req_ready
  input :cdma_wt2mcif_rd_req_pd, width: 47
  input :cmac_a2csb_resp_valid
  input :cmac_a2csb_resp_pd, width: 34
  output :csb2cmac_a_req_pvld
  input :csb2cmac_a_req_prdy
  output :csb2cmac_a_req_pd, width: 63
  input :cmac_b2csb_resp_valid
  input :cmac_b2csb_resp_pd, width: 34
  output :csb2cmac_b_req_pvld
  input :csb2cmac_b_req_prdy
  output :csb2cmac_b_req_pd, width: 63
  input :cacc2csb_resp_valid
  input :cacc2csb_resp_pd, width: 34
  input :cacc2glb_done_intr_pd, width: 2
  output :csb2cacc_req_pvld
  input :csb2cacc_req_prdy
  output :csb2cacc_req_pd, width: 63
  output :csb2cdma_req_pvld
  input :csb2cdma_req_prdy
  output :csb2cdma_req_pd, width: 63
  output :csb2csc_req_pvld
  input :csb2csc_req_prdy
  output :csb2csc_req_pd, width: 63
  input :csb2nvdla_valid
  output :csb2nvdla_ready
  input :csb2nvdla_addr, width: 16
  input :csb2nvdla_wdat, width: 32
  input :csb2nvdla_write
  input :csb2nvdla_nposted
  output :csb2sdp_rdma_req_pvld
  input :csb2sdp_rdma_req_prdy
  output :csb2sdp_rdma_req_pd, width: 63
  output :csb2sdp_req_pvld
  input :csb2sdp_req_prdy
  output :csb2sdp_req_pd, width: 63
  input :csc2csb_resp_valid
  input :csc2csb_resp_pd, width: 34
  output :mcif2cdma_dat_rd_rsp_valid
  input :mcif2cdma_dat_rd_rsp_ready
  output :mcif2cdma_dat_rd_rsp_pd, width: 65
  output :mcif2cdma_wt_rd_rsp_valid
  input :mcif2cdma_wt_rd_rsp_ready
  output :mcif2cdma_wt_rd_rsp_pd, width: 65
  output :mcif2noc_axi_ar_arvalid
  input :mcif2noc_axi_ar_arready
  output :mcif2noc_axi_ar_arid, width: 8
  output :mcif2noc_axi_ar_arlen, width: 4
  output :mcif2noc_axi_ar_araddr, width: 32
  output :mcif2noc_axi_aw_awvalid
  input :mcif2noc_axi_aw_awready
  output :mcif2noc_axi_aw_awid, width: 8
  output :mcif2noc_axi_aw_awlen, width: 4
  output :mcif2noc_axi_aw_awaddr, width: 32
  output :mcif2noc_axi_w_wvalid
  input :mcif2noc_axi_w_wready
  output :mcif2noc_axi_w_wdata, width: 64
  output :mcif2noc_axi_w_wstrb, width: 8
  output :mcif2noc_axi_w_wlast
  output :mcif2sdp_b_rd_rsp_valid
  input :mcif2sdp_b_rd_rsp_ready
  output :mcif2sdp_b_rd_rsp_pd, width: 65
  input :sdp_b2mcif_rd_cdt_lat_fifo_pop
  input :sdp_b2mcif_rd_req_valid
  output :sdp_b2mcif_rd_req_ready
  input :sdp_b2mcif_rd_req_pd, width: 47
  output :mcif2sdp_n_rd_rsp_valid
  input :mcif2sdp_n_rd_rsp_ready
  output :mcif2sdp_n_rd_rsp_pd, width: 65
  input :sdp_n2mcif_rd_cdt_lat_fifo_pop
  input :sdp_n2mcif_rd_req_valid
  output :sdp_n2mcif_rd_req_ready
  input :sdp_n2mcif_rd_req_pd, width: 47
  output :mcif2sdp_rd_rsp_valid
  input :mcif2sdp_rd_rsp_ready
  output :mcif2sdp_rd_rsp_pd, width: 65
  output :mcif2sdp_wr_rsp_complete
  input :noc2mcif_axi_b_bvalid
  output :noc2mcif_axi_b_bready
  input :noc2mcif_axi_b_bid, width: 8
  input :noc2mcif_axi_r_rvalid
  output :noc2mcif_axi_r_rready
  input :noc2mcif_axi_r_rid, width: 8
  input :noc2mcif_axi_r_rlast
  input :noc2mcif_axi_r_rdata, width: 64
  output :nvdla2csb_valid
  output :nvdla2csb_data, width: 32
  output :nvdla2csb_wr_complete
  output :core_intr
  input :pwrbus_ram_pd, width: 32
  input :sdp2csb_resp_valid
  input :sdp2csb_resp_pd, width: 34
  input :sdp2glb_done_intr_pd, width: 2
  input :sdp2mcif_rd_cdt_lat_fifo_pop
  input :sdp2mcif_rd_req_valid
  output :sdp2mcif_rd_req_ready
  input :sdp2mcif_rd_req_pd, width: 47
  input :sdp2mcif_wr_req_valid
  output :sdp2mcif_wr_req_ready
  input :sdp2mcif_wr_req_pd, width: 66
  input :sdp2pdp_valid
  output :sdp2pdp_ready
  input :sdp2pdp_pd, width: 8
  input :sdp_rdma2csb_resp_valid
  input :sdp_rdma2csb_resp_pd, width: 34
  input :nvdla_core_clk
  input :dla_reset_rstn
  output :nvdla_core_rstn
  input :nvdla_falcon_clk
  output :nvdla_clk_ovr_on

  wire :csb2cfgrom_req_pd, width: 63
  wire :csb2cfgrom_req_pvld
  wire :csb2cfgrom_req_prdy
  wire :cfgrom2csb_resp_pd, width: 34
  wire :cfgrom2csb_resp_valid
  wire :bdma2csb_resp_pd, width: 34
  wire :bdma2csb_resp_valid
  wire :bdma2cvif_rd_cdt_lat_fifo_pop
  wire :cdp2cvif_rd_cdt_lat_fifo_pop
  wire :pdp2cvif_rd_cdt_lat_fifo_pop
  wire :rbk2cvif_rd_cdt_lat_fifo_pop
  wire :sdp2cvif_rd_cdt_lat_fifo_pop
  wire :sdp_n2cvif_rd_cdt_lat_fifo_pop
  wire :sdp_e2cvif_rd_cdt_lat_fifo_pop
  wire :sdp_b2cvif_rd_cdt_lat_fifo_pop
  wire :bdma2mcif_rd_cdt_lat_fifo_pop
  wire :cdp2mcif_rd_cdt_lat_fifo_pop
  wire :pdp2mcif_rd_cdt_lat_fifo_pop
  wire :rbk2mcif_rd_cdt_lat_fifo_pop
  wire :sdp_e2mcif_rd_cdt_lat_fifo_pop
  wire :cdma_wt2cvif_rd_cdt_lat_fifo_pop
  wire :cdma_wt2mcif_rd_cdt_lat_fifo_pop
  wire :cdma_dat2cvif_rd_cdt_lat_fifo_pop
  wire :cdma_dat2mcif_rd_cdt_lat_fifo_pop
  wire :bdma2glb_done_intr_pd, width: 2
  wire :bdma2mcif_rd_req_pd, width: 47
  wire :bdma2mcif_rd_req_ready
  wire :bdma2mcif_rd_req_valid
  wire :bdma2mcif_wr_req_pd, width: 66
  wire :bdma2mcif_wr_req_ready
  wire :bdma2mcif_wr_req_valid
  wire :cdp2csb_resp_pd, width: 34
  wire :cdp2csb_resp_valid
  wire :cdp2glb_done_intr_pd, width: 2
  wire :cdp2mcif_rd_req_pd, width: 47
  wire :cdp2mcif_rd_req_ready
  wire :cdp2mcif_rd_req_valid
  wire :cdp2mcif_wr_req_pd, width: 66
  wire :cdp2mcif_wr_req_ready
  wire :cdp2mcif_wr_req_valid
  wire :cdp_rdma2csb_resp_pd, width: 34
  wire :cdp_rdma2csb_resp_valid
  wire :csb2bdma_req_pd, width: 63
  wire :csb2bdma_req_prdy
  wire :csb2bdma_req_pvld
  wire :csb2cdp_rdma_req_pd, width: 63
  wire :csb2cdp_rdma_req_prdy
  wire :csb2cdp_rdma_req_pvld
  wire :csb2cdp_req_pd, width: 63
  wire :csb2cdp_req_prdy
  wire :csb2cdp_req_pvld
  wire :csb2glb_req_pd, width: 63
  wire :csb2glb_req_prdy
  wire :csb2glb_req_pvld
  wire :csb2mcif_req_pd, width: 63
  wire :csb2mcif_req_prdy
  wire :csb2mcif_req_pvld
  wire :csb2pdp_rdma_req_pd, width: 63
  wire :csb2pdp_rdma_req_prdy
  wire :csb2pdp_rdma_req_pvld
  wire :csb2pdp_req_pd, width: 63
  wire :csb2pdp_req_prdy
  wire :csb2pdp_req_pvld
  wire :csb2rbk_req_pd, width: 63
  wire :csb2rbk_req_prdy
  wire :csb2rbk_req_pvld
  wire :dla_clk_ovr_on_sync
  wire :glb2csb_resp_pd, width: 34
  wire :glb2csb_resp_valid
  wire :global_clk_ovr_on_sync
  wire :mcif2bdma_rd_rsp_pd, width: 65
  wire :mcif2bdma_rd_rsp_ready
  wire :mcif2bdma_rd_rsp_valid
  wire :mcif2bdma_wr_rsp_complete
  wire :mcif2cdp_rd_rsp_pd, width: 65
  wire :mcif2cdp_rd_rsp_ready
  wire :mcif2cdp_rd_rsp_valid
  wire :mcif2cdp_wr_rsp_complete
  wire :mcif2csb_resp_pd, width: 34
  wire :mcif2csb_resp_valid
  wire :mcif2pdp_rd_rsp_pd, width: 65
  wire :mcif2pdp_rd_rsp_ready
  wire :mcif2pdp_rd_rsp_valid
  wire :mcif2pdp_wr_rsp_complete
  wire :mcif2rbk_rd_rsp_pd, width: 65
  wire :mcif2rbk_rd_rsp_ready
  wire :mcif2rbk_rd_rsp_valid
  wire :mcif2rbk_wr_rsp_complete
  wire :nvdla_falcon_rstn
  wire :pdp2csb_resp_pd, width: 34
  wire :pdp2csb_resp_valid
  wire :pdp2glb_done_intr_pd, width: 2
  wire :pdp2mcif_rd_req_pd, width: 47
  wire :pdp2mcif_rd_req_ready
  wire :pdp2mcif_rd_req_valid
  wire :pdp2mcif_wr_req_pd, width: 66
  wire :pdp2mcif_wr_req_ready
  wire :pdp2mcif_wr_req_valid
  wire :pdp_rdma2csb_resp_pd, width: 34
  wire :pdp_rdma2csb_resp_valid
  wire :rbk2csb_resp_pd, width: 34
  wire :rbk2csb_resp_valid
  wire :rbk2mcif_rd_req_pd, width: 47
  wire :rbk2mcif_rd_req_ready
  wire :rbk2mcif_rd_req_valid
  wire :rbk2mcif_wr_req_pd, width: 66
  wire :rbk2mcif_wr_req_ready
  wire :rbk2mcif_wr_req_valid
  wire :rubik2glb_done_intr_pd, width: 2
  wire :u_sync_core_reset_core_reset_rstn
  wire :u_NV_NVDLA_mcif_cdma_dat2mcif_rd_cdt_lat_fifo_pop
  wire :u_NV_NVDLA_mcif_cdma_wt2mcif_rd_cdt_lat_fifo_pop
  wire :u_NV_NVDLA_mcif_mcif2csb_resp_pd, width: 34
  wire :u_NV_NVDLA_mcif_mcif2noc_axi_ar_arid, width: 8
  wire :u_NV_NVDLA_mcif_mcif2noc_axi_ar_arlen, width: 4
  wire :u_NV_NVDLA_mcif_mcif2noc_axi_aw_awid, width: 8
  wire :u_NV_NVDLA_mcif_mcif2noc_axi_aw_awlen, width: 4
  wire :u_NV_NVDLA_cdp_cdp2csb_resp_pd, width: 34
  wire :u_NV_NVDLA_cdp_cdp2glb_done_intr_pd, width: 2
  wire :u_NV_NVDLA_cdp_cdp_rdma2csb_resp_pd, width: 34
  wire :u_NV_NVDLA_pdp_pdp2csb_resp_pd, width: 34
  wire :u_NV_NVDLA_pdp_pdp2glb_done_intr_pd, width: 2
  wire :u_NV_NVDLA_pdp_pdp_rdma2csb_resp_pd, width: 34
  wire :u_NV_NVDLA_glb_glb2csb_resp_pd, width: 34

  instance :u_sync_core_reset, NvNvdlaCoreReset
  port :dla_reset_rstn => [:u_sync_core_reset, :dla_reset_rstn]
  port :direct_reset_ => [:u_sync_core_reset, :direct_reset_]
  port :test_mode => [:u_sync_core_reset, :test_mode]
  port [:u_sync_core_reset, :synced_rstn] => :nvdla_core_rstn
  port :u_sync_core_reset_core_reset_rstn => [:u_sync_core_reset, :core_reset_rstn]
  port :nvdla_core_clk => [:u_sync_core_reset, :nvdla_clk]

  instance :u_sync_falcon_reset, NvNvdlaReset
  port :nvdla_core_rstn => [:u_sync_falcon_reset, :dla_reset_rstn]
  port :direct_reset_ => [:u_sync_falcon_reset, :direct_reset_]
  port :test_mode => [:u_sync_falcon_reset, :test_mode]
  port [:u_sync_falcon_reset, :synced_rstn] => :nvdla_falcon_rstn
  port :nvdla_falcon_clk => [:u_sync_falcon_reset, :nvdla_clk]

  instance :u_dla_clk_ovr_on_core_sync, NvNvdlaSync3d
  port :nvdla_core_clk => [:u_dla_clk_ovr_on_core_sync, :clk]
  port :nvdla_clk_ovr_on => [:u_dla_clk_ovr_on_core_sync, :sync_i]
  port [:u_dla_clk_ovr_on_core_sync, :sync_o] => :dla_clk_ovr_on_sync

  instance :u_global_clk_ovr_on_core_sync, NvNvdlaSync3dS
  port :nvdla_core_clk => [:u_global_clk_ovr_on_core_sync, :clk]
  port :nvdla_core_rstn => [:u_global_clk_ovr_on_core_sync, :prst]
  port :global_clk_ovr_on => [:u_global_clk_ovr_on_core_sync, :sync_i]
  port [:u_global_clk_ovr_on_core_sync, :sync_o] => :global_clk_ovr_on_sync

  instance :u_NV_NVDLA_cfgrom, NvNvdlaCfgrom
  port :nvdla_core_clk => [:u_NV_NVDLA_cfgrom, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_cfgrom, :nvdla_core_rstn]
  port :csb2cfgrom_req_pd => [:u_NV_NVDLA_cfgrom, :csb2cfgrom_req_pd]
  port :csb2cfgrom_req_pvld => [:u_NV_NVDLA_cfgrom, :csb2cfgrom_req_pvld]
  port [:u_NV_NVDLA_cfgrom, :csb2cfgrom_req_prdy] => :csb2cfgrom_req_prdy
  port [:u_NV_NVDLA_cfgrom, :cfgrom2csb_resp_pd] => :cfgrom2csb_resp_pd
  port [:u_NV_NVDLA_cfgrom, :cfgrom2csb_resp_valid] => :cfgrom2csb_resp_valid

  instance :u_NV_NVDLA_csb_master, NvNvdlaCsbMaster
  port :nvdla_core_clk => [:u_NV_NVDLA_csb_master, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_csb_master, :nvdla_core_rstn]
  port :nvdla_falcon_clk => [:u_NV_NVDLA_csb_master, :nvdla_falcon_clk]
  port :nvdla_falcon_rstn => [:u_NV_NVDLA_csb_master, :nvdla_falcon_rstn]
  port :pwrbus_ram_pd => [:u_NV_NVDLA_csb_master, :pwrbus_ram_pd]
  port :csb2nvdla_valid => [:u_NV_NVDLA_csb_master, :csb2nvdla_valid]
  port [:u_NV_NVDLA_csb_master, :csb2nvdla_ready] => :csb2nvdla_ready
  port :csb2nvdla_addr => [:u_NV_NVDLA_csb_master, :csb2nvdla_addr]
  port :csb2nvdla_wdat => [:u_NV_NVDLA_csb_master, :csb2nvdla_wdat]
  port :csb2nvdla_write => [:u_NV_NVDLA_csb_master, :csb2nvdla_write]
  port :csb2nvdla_nposted => [:u_NV_NVDLA_csb_master, :csb2nvdla_nposted]
  port [:u_NV_NVDLA_csb_master, :nvdla2csb_valid] => :nvdla2csb_valid
  port [:u_NV_NVDLA_csb_master, :nvdla2csb_data] => :nvdla2csb_data
  port [:u_NV_NVDLA_csb_master, :nvdla2csb_wr_complete] => :nvdla2csb_wr_complete
  port [:u_NV_NVDLA_csb_master, :csb2cfgrom_req_pvld] => :csb2cfgrom_req_pvld
  port :csb2cfgrom_req_prdy => [:u_NV_NVDLA_csb_master, :csb2cfgrom_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2cfgrom_req_pd] => :csb2cfgrom_req_pd
  port :cfgrom2csb_resp_valid => [:u_NV_NVDLA_csb_master, :cfgrom2csb_resp_valid]
  port :cfgrom2csb_resp_pd => [:u_NV_NVDLA_csb_master, :cfgrom2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2glb_req_pvld] => :csb2glb_req_pvld
  port :csb2glb_req_prdy => [:u_NV_NVDLA_csb_master, :csb2glb_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2glb_req_pd] => :csb2glb_req_pd
  port :glb2csb_resp_valid => [:u_NV_NVDLA_csb_master, :glb2csb_resp_valid]
  port :glb2csb_resp_pd => [:u_NV_NVDLA_csb_master, :glb2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2mcif_req_pvld] => :csb2mcif_req_pvld
  port :csb2mcif_req_prdy => [:u_NV_NVDLA_csb_master, :csb2mcif_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2mcif_req_pd] => :csb2mcif_req_pd
  port :mcif2csb_resp_valid => [:u_NV_NVDLA_csb_master, :mcif2csb_resp_valid]
  port :mcif2csb_resp_pd => [:u_NV_NVDLA_csb_master, :mcif2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2cdma_req_pvld] => :csb2cdma_req_pvld
  port :csb2cdma_req_prdy => [:u_NV_NVDLA_csb_master, :csb2cdma_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2cdma_req_pd] => :csb2cdma_req_pd
  port :cdma2csb_resp_valid => [:u_NV_NVDLA_csb_master, :cdma2csb_resp_valid]
  port :cdma2csb_resp_pd => [:u_NV_NVDLA_csb_master, :cdma2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2csc_req_pvld] => :csb2csc_req_pvld
  port :csb2csc_req_prdy => [:u_NV_NVDLA_csb_master, :csb2csc_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2csc_req_pd] => :csb2csc_req_pd
  port :csc2csb_resp_valid => [:u_NV_NVDLA_csb_master, :csc2csb_resp_valid]
  port :csc2csb_resp_pd => [:u_NV_NVDLA_csb_master, :csc2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2cmac_a_req_pvld] => :csb2cmac_a_req_pvld
  port :csb2cmac_a_req_prdy => [:u_NV_NVDLA_csb_master, :csb2cmac_a_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2cmac_a_req_pd] => :csb2cmac_a_req_pd
  port :cmac_a2csb_resp_valid => [:u_NV_NVDLA_csb_master, :cmac_a2csb_resp_valid]
  port :cmac_a2csb_resp_pd => [:u_NV_NVDLA_csb_master, :cmac_a2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2cmac_b_req_pvld] => :csb2cmac_b_req_pvld
  port :csb2cmac_b_req_prdy => [:u_NV_NVDLA_csb_master, :csb2cmac_b_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2cmac_b_req_pd] => :csb2cmac_b_req_pd
  port :cmac_b2csb_resp_valid => [:u_NV_NVDLA_csb_master, :cmac_b2csb_resp_valid]
  port :cmac_b2csb_resp_pd => [:u_NV_NVDLA_csb_master, :cmac_b2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2cacc_req_pvld] => :csb2cacc_req_pvld
  port :csb2cacc_req_prdy => [:u_NV_NVDLA_csb_master, :csb2cacc_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2cacc_req_pd] => :csb2cacc_req_pd
  port :cacc2csb_resp_valid => [:u_NV_NVDLA_csb_master, :cacc2csb_resp_valid]
  port :cacc2csb_resp_pd => [:u_NV_NVDLA_csb_master, :cacc2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2sdp_rdma_req_pvld] => :csb2sdp_rdma_req_pvld
  port :csb2sdp_rdma_req_prdy => [:u_NV_NVDLA_csb_master, :csb2sdp_rdma_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2sdp_rdma_req_pd] => :csb2sdp_rdma_req_pd
  port :sdp_rdma2csb_resp_valid => [:u_NV_NVDLA_csb_master, :sdp_rdma2csb_resp_valid]
  port :sdp_rdma2csb_resp_pd => [:u_NV_NVDLA_csb_master, :sdp_rdma2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2sdp_req_pvld] => :csb2sdp_req_pvld
  port :csb2sdp_req_prdy => [:u_NV_NVDLA_csb_master, :csb2sdp_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2sdp_req_pd] => :csb2sdp_req_pd
  port :sdp2csb_resp_valid => [:u_NV_NVDLA_csb_master, :sdp2csb_resp_valid]
  port :sdp2csb_resp_pd => [:u_NV_NVDLA_csb_master, :sdp2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2pdp_rdma_req_pvld] => :csb2pdp_rdma_req_pvld
  port :csb2pdp_rdma_req_prdy => [:u_NV_NVDLA_csb_master, :csb2pdp_rdma_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2pdp_rdma_req_pd] => :csb2pdp_rdma_req_pd
  port :pdp_rdma2csb_resp_valid => [:u_NV_NVDLA_csb_master, :pdp_rdma2csb_resp_valid]
  port :pdp_rdma2csb_resp_pd => [:u_NV_NVDLA_csb_master, :pdp_rdma2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2pdp_req_pvld] => :csb2pdp_req_pvld
  port :csb2pdp_req_prdy => [:u_NV_NVDLA_csb_master, :csb2pdp_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2pdp_req_pd] => :csb2pdp_req_pd
  port :pdp2csb_resp_valid => [:u_NV_NVDLA_csb_master, :pdp2csb_resp_valid]
  port :pdp2csb_resp_pd => [:u_NV_NVDLA_csb_master, :pdp2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2cdp_rdma_req_pvld] => :csb2cdp_rdma_req_pvld
  port :csb2cdp_rdma_req_prdy => [:u_NV_NVDLA_csb_master, :csb2cdp_rdma_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2cdp_rdma_req_pd] => :csb2cdp_rdma_req_pd
  port :cdp_rdma2csb_resp_valid => [:u_NV_NVDLA_csb_master, :cdp_rdma2csb_resp_valid]
  port :cdp_rdma2csb_resp_pd => [:u_NV_NVDLA_csb_master, :cdp_rdma2csb_resp_pd]
  port [:u_NV_NVDLA_csb_master, :csb2cdp_req_pvld] => :csb2cdp_req_pvld
  port :csb2cdp_req_prdy => [:u_NV_NVDLA_csb_master, :csb2cdp_req_prdy]
  port [:u_NV_NVDLA_csb_master, :csb2cdp_req_pd] => :csb2cdp_req_pd
  port :cdp2csb_resp_valid => [:u_NV_NVDLA_csb_master, :cdp2csb_resp_valid]
  port :cdp2csb_resp_pd => [:u_NV_NVDLA_csb_master, :cdp2csb_resp_pd]

  instance :u_NV_NVDLA_mcif, NvNvdlaMcif
  port :nvdla_core_clk => [:u_NV_NVDLA_mcif, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_mcif, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_NV_NVDLA_mcif, :pwrbus_ram_pd]
  port :u_NV_NVDLA_mcif_cdma_dat2mcif_rd_cdt_lat_fifo_pop => [:u_NV_NVDLA_mcif, :cdma_dat2mcif_rd_cdt_lat_fifo_pop]
  port :cdma_dat2mcif_rd_req_valid => [:u_NV_NVDLA_mcif, :cdma_dat2mcif_rd_req_valid]
  port [:u_NV_NVDLA_mcif, :cdma_dat2mcif_rd_req_ready] => :cdma_dat2mcif_rd_req_ready
  port :cdma_dat2mcif_rd_req_pd => [:u_NV_NVDLA_mcif, :cdma_dat2mcif_rd_req_pd]
  port [:u_NV_NVDLA_mcif, :mcif2cdma_dat_rd_rsp_valid] => :mcif2cdma_dat_rd_rsp_valid
  port :mcif2cdma_dat_rd_rsp_ready => [:u_NV_NVDLA_mcif, :mcif2cdma_dat_rd_rsp_ready]
  port [:u_NV_NVDLA_mcif, :mcif2cdma_dat_rd_rsp_pd] => :mcif2cdma_dat_rd_rsp_pd
  port :u_NV_NVDLA_mcif_cdma_wt2mcif_rd_cdt_lat_fifo_pop => [:u_NV_NVDLA_mcif, :cdma_wt2mcif_rd_cdt_lat_fifo_pop]
  port :cdma_wt2mcif_rd_req_valid => [:u_NV_NVDLA_mcif, :cdma_wt2mcif_rd_req_valid]
  port [:u_NV_NVDLA_mcif, :cdma_wt2mcif_rd_req_ready] => :cdma_wt2mcif_rd_req_ready
  port :cdma_wt2mcif_rd_req_pd => [:u_NV_NVDLA_mcif, :cdma_wt2mcif_rd_req_pd]
  port [:u_NV_NVDLA_mcif, :mcif2cdma_wt_rd_rsp_valid] => :mcif2cdma_wt_rd_rsp_valid
  port :mcif2cdma_wt_rd_rsp_ready => [:u_NV_NVDLA_mcif, :mcif2cdma_wt_rd_rsp_ready]
  port [:u_NV_NVDLA_mcif, :mcif2cdma_wt_rd_rsp_pd] => :mcif2cdma_wt_rd_rsp_pd
  port :sdp2mcif_rd_cdt_lat_fifo_pop => [:u_NV_NVDLA_mcif, :sdp2mcif_rd_cdt_lat_fifo_pop]
  port :sdp2mcif_rd_req_valid => [:u_NV_NVDLA_mcif, :sdp2mcif_rd_req_valid]
  port [:u_NV_NVDLA_mcif, :sdp2mcif_rd_req_ready] => :sdp2mcif_rd_req_ready
  port :sdp2mcif_rd_req_pd => [:u_NV_NVDLA_mcif, :sdp2mcif_rd_req_pd]
  port [:u_NV_NVDLA_mcif, :mcif2sdp_rd_rsp_valid] => :mcif2sdp_rd_rsp_valid
  port :mcif2sdp_rd_rsp_ready => [:u_NV_NVDLA_mcif, :mcif2sdp_rd_rsp_ready]
  port [:u_NV_NVDLA_mcif, :mcif2sdp_rd_rsp_pd] => :mcif2sdp_rd_rsp_pd
  port :sdp_b2mcif_rd_cdt_lat_fifo_pop => [:u_NV_NVDLA_mcif, :sdp_b2mcif_rd_cdt_lat_fifo_pop]
  port :sdp_b2mcif_rd_req_valid => [:u_NV_NVDLA_mcif, :sdp_b2mcif_rd_req_valid]
  port [:u_NV_NVDLA_mcif, :sdp_b2mcif_rd_req_ready] => :sdp_b2mcif_rd_req_ready
  port :sdp_b2mcif_rd_req_pd => [:u_NV_NVDLA_mcif, :sdp_b2mcif_rd_req_pd]
  port [:u_NV_NVDLA_mcif, :mcif2sdp_b_rd_rsp_valid] => :mcif2sdp_b_rd_rsp_valid
  port :mcif2sdp_b_rd_rsp_ready => [:u_NV_NVDLA_mcif, :mcif2sdp_b_rd_rsp_ready]
  port [:u_NV_NVDLA_mcif, :mcif2sdp_b_rd_rsp_pd] => :mcif2sdp_b_rd_rsp_pd
  port :sdp_n2mcif_rd_cdt_lat_fifo_pop => [:u_NV_NVDLA_mcif, :sdp_n2mcif_rd_cdt_lat_fifo_pop]
  port :sdp_n2mcif_rd_req_valid => [:u_NV_NVDLA_mcif, :sdp_n2mcif_rd_req_valid]
  port [:u_NV_NVDLA_mcif, :sdp_n2mcif_rd_req_ready] => :sdp_n2mcif_rd_req_ready
  port :sdp_n2mcif_rd_req_pd => [:u_NV_NVDLA_mcif, :sdp_n2mcif_rd_req_pd]
  port [:u_NV_NVDLA_mcif, :mcif2sdp_n_rd_rsp_valid] => :mcif2sdp_n_rd_rsp_valid
  port :mcif2sdp_n_rd_rsp_ready => [:u_NV_NVDLA_mcif, :mcif2sdp_n_rd_rsp_ready]
  port [:u_NV_NVDLA_mcif, :mcif2sdp_n_rd_rsp_pd] => :mcif2sdp_n_rd_rsp_pd
  port :pdp2mcif_rd_cdt_lat_fifo_pop => [:u_NV_NVDLA_mcif, :pdp2mcif_rd_cdt_lat_fifo_pop]
  port :pdp2mcif_rd_req_valid => [:u_NV_NVDLA_mcif, :pdp2mcif_rd_req_valid]
  port [:u_NV_NVDLA_mcif, :pdp2mcif_rd_req_ready] => :pdp2mcif_rd_req_ready
  port :pdp2mcif_rd_req_pd => [:u_NV_NVDLA_mcif, :pdp2mcif_rd_req_pd]
  port [:u_NV_NVDLA_mcif, :mcif2pdp_rd_rsp_valid] => :mcif2pdp_rd_rsp_valid
  port :mcif2pdp_rd_rsp_ready => [:u_NV_NVDLA_mcif, :mcif2pdp_rd_rsp_ready]
  port [:u_NV_NVDLA_mcif, :mcif2pdp_rd_rsp_pd] => :mcif2pdp_rd_rsp_pd
  port :cdp2mcif_rd_cdt_lat_fifo_pop => [:u_NV_NVDLA_mcif, :cdp2mcif_rd_cdt_lat_fifo_pop]
  port :cdp2mcif_rd_req_valid => [:u_NV_NVDLA_mcif, :cdp2mcif_rd_req_valid]
  port [:u_NV_NVDLA_mcif, :cdp2mcif_rd_req_ready] => :cdp2mcif_rd_req_ready
  port :cdp2mcif_rd_req_pd => [:u_NV_NVDLA_mcif, :cdp2mcif_rd_req_pd]
  port [:u_NV_NVDLA_mcif, :mcif2cdp_rd_rsp_valid] => :mcif2cdp_rd_rsp_valid
  port :mcif2cdp_rd_rsp_ready => [:u_NV_NVDLA_mcif, :mcif2cdp_rd_rsp_ready]
  port [:u_NV_NVDLA_mcif, :mcif2cdp_rd_rsp_pd] => :mcif2cdp_rd_rsp_pd
  port :sdp2mcif_wr_req_valid => [:u_NV_NVDLA_mcif, :sdp2mcif_wr_req_valid]
  port [:u_NV_NVDLA_mcif, :sdp2mcif_wr_req_ready] => :sdp2mcif_wr_req_ready
  port :sdp2mcif_wr_req_pd => [:u_NV_NVDLA_mcif, :sdp2mcif_wr_req_pd]
  port [:u_NV_NVDLA_mcif, :mcif2sdp_wr_rsp_complete] => :mcif2sdp_wr_rsp_complete
  port :pdp2mcif_wr_req_valid => [:u_NV_NVDLA_mcif, :pdp2mcif_wr_req_valid]
  port [:u_NV_NVDLA_mcif, :pdp2mcif_wr_req_ready] => :pdp2mcif_wr_req_ready
  port :pdp2mcif_wr_req_pd => [:u_NV_NVDLA_mcif, :pdp2mcif_wr_req_pd]
  port [:u_NV_NVDLA_mcif, :mcif2pdp_wr_rsp_complete] => :mcif2pdp_wr_rsp_complete
  port :cdp2mcif_wr_req_valid => [:u_NV_NVDLA_mcif, :cdp2mcif_wr_req_valid]
  port [:u_NV_NVDLA_mcif, :cdp2mcif_wr_req_ready] => :cdp2mcif_wr_req_ready
  port :cdp2mcif_wr_req_pd => [:u_NV_NVDLA_mcif, :cdp2mcif_wr_req_pd]
  port [:u_NV_NVDLA_mcif, :mcif2cdp_wr_rsp_complete] => :mcif2cdp_wr_rsp_complete
  port :csb2mcif_req_pd => [:u_NV_NVDLA_mcif, :csb2mcif_req_pd]
  port :csb2mcif_req_pvld => [:u_NV_NVDLA_mcif, :csb2mcif_req_pvld]
  port [:u_NV_NVDLA_mcif, :csb2mcif_req_prdy] => :csb2mcif_req_prdy
  port [:u_NV_NVDLA_mcif, :mcif2csb_resp_pd] => :u_NV_NVDLA_mcif_mcif2csb_resp_pd
  port [:u_NV_NVDLA_mcif, :mcif2csb_resp_valid] => :mcif2csb_resp_valid
  port :noc2mcif_axi_b_bid => [:u_NV_NVDLA_mcif, :noc2mcif_axi_b_bid]
  port :noc2mcif_axi_b_bvalid => [:u_NV_NVDLA_mcif, :noc2mcif_axi_b_bvalid]
  port [:u_NV_NVDLA_mcif, :noc2mcif_axi_b_bready] => :noc2mcif_axi_b_bready
  port :noc2mcif_axi_r_rdata => [:u_NV_NVDLA_mcif, :noc2mcif_axi_r_rdata]
  port :noc2mcif_axi_r_rid => [:u_NV_NVDLA_mcif, :noc2mcif_axi_r_rid]
  port :noc2mcif_axi_r_rlast => [:u_NV_NVDLA_mcif, :noc2mcif_axi_r_rlast]
  port :noc2mcif_axi_r_rvalid => [:u_NV_NVDLA_mcif, :noc2mcif_axi_r_rvalid]
  port [:u_NV_NVDLA_mcif, :noc2mcif_axi_r_rready] => :noc2mcif_axi_r_rready
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_ar_araddr] => :mcif2noc_axi_ar_araddr
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_ar_arid] => :u_NV_NVDLA_mcif_mcif2noc_axi_ar_arid
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_ar_arlen] => :u_NV_NVDLA_mcif_mcif2noc_axi_ar_arlen
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_ar_arvalid] => :mcif2noc_axi_ar_arvalid
  port :mcif2noc_axi_ar_arready => [:u_NV_NVDLA_mcif, :mcif2noc_axi_ar_arready]
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_aw_awaddr] => :mcif2noc_axi_aw_awaddr
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_aw_awid] => :u_NV_NVDLA_mcif_mcif2noc_axi_aw_awid
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_aw_awlen] => :u_NV_NVDLA_mcif_mcif2noc_axi_aw_awlen
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_aw_awvalid] => :mcif2noc_axi_aw_awvalid
  port :mcif2noc_axi_aw_awready => [:u_NV_NVDLA_mcif, :mcif2noc_axi_aw_awready]
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_w_wdata] => :mcif2noc_axi_w_wdata
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_w_wlast] => :mcif2noc_axi_w_wlast
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_w_wstrb] => :mcif2noc_axi_w_wstrb
  port [:u_NV_NVDLA_mcif, :mcif2noc_axi_w_wvalid] => :mcif2noc_axi_w_wvalid
  port :mcif2noc_axi_w_wready => [:u_NV_NVDLA_mcif, :mcif2noc_axi_w_wready]

  instance :u_NV_NVDLA_cdp, NvNvdlaCdp
  port :dla_clk_ovr_on_sync => [:u_NV_NVDLA_cdp, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_NV_NVDLA_cdp, :global_clk_ovr_on_sync]
  port :tmc2slcg_disable_clock_gating => [:u_NV_NVDLA_cdp, :tmc2slcg_disable_clock_gating]
  port :nvdla_core_clk => [:u_NV_NVDLA_cdp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_cdp, :nvdla_core_rstn]
  port [:u_NV_NVDLA_cdp, :cdp2csb_resp_valid] => :cdp2csb_resp_valid
  port [:u_NV_NVDLA_cdp, :cdp2csb_resp_pd] => :u_NV_NVDLA_cdp_cdp2csb_resp_pd
  port [:u_NV_NVDLA_cdp, :cdp2glb_done_intr_pd] => :u_NV_NVDLA_cdp_cdp2glb_done_intr_pd
  port [:u_NV_NVDLA_cdp, :cdp2mcif_rd_cdt_lat_fifo_pop] => :cdp2mcif_rd_cdt_lat_fifo_pop
  port [:u_NV_NVDLA_cdp, :cdp2mcif_rd_req_valid] => :cdp2mcif_rd_req_valid
  port :cdp2mcif_rd_req_ready => [:u_NV_NVDLA_cdp, :cdp2mcif_rd_req_ready]
  port [:u_NV_NVDLA_cdp, :cdp2mcif_rd_req_pd] => :cdp2mcif_rd_req_pd
  port [:u_NV_NVDLA_cdp, :cdp2mcif_wr_req_valid] => :cdp2mcif_wr_req_valid
  port :cdp2mcif_wr_req_ready => [:u_NV_NVDLA_cdp, :cdp2mcif_wr_req_ready]
  port [:u_NV_NVDLA_cdp, :cdp2mcif_wr_req_pd] => :cdp2mcif_wr_req_pd
  port [:u_NV_NVDLA_cdp, :cdp_rdma2csb_resp_valid] => :cdp_rdma2csb_resp_valid
  port [:u_NV_NVDLA_cdp, :cdp_rdma2csb_resp_pd] => :u_NV_NVDLA_cdp_cdp_rdma2csb_resp_pd
  port :csb2cdp_rdma_req_pvld => [:u_NV_NVDLA_cdp, :csb2cdp_rdma_req_pvld]
  port [:u_NV_NVDLA_cdp, :csb2cdp_rdma_req_prdy] => :csb2cdp_rdma_req_prdy
  port :csb2cdp_rdma_req_pd => [:u_NV_NVDLA_cdp, :csb2cdp_rdma_req_pd]
  port :csb2cdp_req_pvld => [:u_NV_NVDLA_cdp, :csb2cdp_req_pvld]
  port [:u_NV_NVDLA_cdp, :csb2cdp_req_prdy] => :csb2cdp_req_prdy
  port :csb2cdp_req_pd => [:u_NV_NVDLA_cdp, :csb2cdp_req_pd]
  port :mcif2cdp_rd_rsp_valid => [:u_NV_NVDLA_cdp, :mcif2cdp_rd_rsp_valid]
  port [:u_NV_NVDLA_cdp, :mcif2cdp_rd_rsp_ready] => :mcif2cdp_rd_rsp_ready
  port :mcif2cdp_rd_rsp_pd => [:u_NV_NVDLA_cdp, :mcif2cdp_rd_rsp_pd]
  port :mcif2cdp_wr_rsp_complete => [:u_NV_NVDLA_cdp, :mcif2cdp_wr_rsp_complete]
  port :pwrbus_ram_pd => [:u_NV_NVDLA_cdp, :pwrbus_ram_pd]

  instance :u_NV_NVDLA_pdp, NvNvdlaPdp
  port :dla_clk_ovr_on_sync => [:u_NV_NVDLA_pdp, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_NV_NVDLA_pdp, :global_clk_ovr_on_sync]
  port :tmc2slcg_disable_clock_gating => [:u_NV_NVDLA_pdp, :tmc2slcg_disable_clock_gating]
  port :nvdla_core_clk => [:u_NV_NVDLA_pdp, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_pdp, :nvdla_core_rstn]
  port :csb2pdp_rdma_req_pvld => [:u_NV_NVDLA_pdp, :csb2pdp_rdma_req_pvld]
  port [:u_NV_NVDLA_pdp, :csb2pdp_rdma_req_prdy] => :csb2pdp_rdma_req_prdy
  port :csb2pdp_rdma_req_pd => [:u_NV_NVDLA_pdp, :csb2pdp_rdma_req_pd]
  port :csb2pdp_req_pvld => [:u_NV_NVDLA_pdp, :csb2pdp_req_pvld]
  port [:u_NV_NVDLA_pdp, :csb2pdp_req_prdy] => :csb2pdp_req_prdy
  port :csb2pdp_req_pd => [:u_NV_NVDLA_pdp, :csb2pdp_req_pd]
  port :mcif2pdp_rd_rsp_valid => [:u_NV_NVDLA_pdp, :mcif2pdp_rd_rsp_valid]
  port [:u_NV_NVDLA_pdp, :mcif2pdp_rd_rsp_ready] => :mcif2pdp_rd_rsp_ready
  port :mcif2pdp_rd_rsp_pd => [:u_NV_NVDLA_pdp, :mcif2pdp_rd_rsp_pd]
  port :mcif2pdp_wr_rsp_complete => [:u_NV_NVDLA_pdp, :mcif2pdp_wr_rsp_complete]
  port [:u_NV_NVDLA_pdp, :pdp2csb_resp_valid] => :pdp2csb_resp_valid
  port [:u_NV_NVDLA_pdp, :pdp2csb_resp_pd] => :u_NV_NVDLA_pdp_pdp2csb_resp_pd
  port [:u_NV_NVDLA_pdp, :pdp2glb_done_intr_pd] => :u_NV_NVDLA_pdp_pdp2glb_done_intr_pd
  port [:u_NV_NVDLA_pdp, :pdp2mcif_rd_cdt_lat_fifo_pop] => :pdp2mcif_rd_cdt_lat_fifo_pop
  port [:u_NV_NVDLA_pdp, :pdp2mcif_rd_req_valid] => :pdp2mcif_rd_req_valid
  port :pdp2mcif_rd_req_ready => [:u_NV_NVDLA_pdp, :pdp2mcif_rd_req_ready]
  port [:u_NV_NVDLA_pdp, :pdp2mcif_rd_req_pd] => :pdp2mcif_rd_req_pd
  port [:u_NV_NVDLA_pdp, :pdp2mcif_wr_req_valid] => :pdp2mcif_wr_req_valid
  port :pdp2mcif_wr_req_ready => [:u_NV_NVDLA_pdp, :pdp2mcif_wr_req_ready]
  port [:u_NV_NVDLA_pdp, :pdp2mcif_wr_req_pd] => :pdp2mcif_wr_req_pd
  port [:u_NV_NVDLA_pdp, :pdp_rdma2csb_resp_valid] => :pdp_rdma2csb_resp_valid
  port [:u_NV_NVDLA_pdp, :pdp_rdma2csb_resp_pd] => :u_NV_NVDLA_pdp_pdp_rdma2csb_resp_pd
  port :pwrbus_ram_pd => [:u_NV_NVDLA_pdp, :pwrbus_ram_pd]
  port :sdp2pdp_valid => [:u_NV_NVDLA_pdp, :sdp2pdp_valid]
  port [:u_NV_NVDLA_pdp, :sdp2pdp_ready] => :sdp2pdp_ready
  port :sdp2pdp_pd => [:u_NV_NVDLA_pdp, :sdp2pdp_pd]

  instance :u_NV_NVDLA_glb, NvNvdlaGlb
  port :cacc2glb_done_intr_pd => [:u_NV_NVDLA_glb, :cacc2glb_done_intr_pd]
  port :cdma_dat2glb_done_intr_pd => [:u_NV_NVDLA_glb, :cdma_dat2glb_done_intr_pd]
  port :cdma_wt2glb_done_intr_pd => [:u_NV_NVDLA_glb, :cdma_wt2glb_done_intr_pd]
  port :cdp2glb_done_intr_pd => [:u_NV_NVDLA_glb, :cdp2glb_done_intr_pd]
  port :csb2glb_req_pd => [:u_NV_NVDLA_glb, :csb2glb_req_pd]
  port :csb2glb_req_pvld => [:u_NV_NVDLA_glb, :csb2glb_req_pvld]
  port :direct_reset_ => [:u_NV_NVDLA_glb, :direct_reset_]
  port :nvdla_core_clk => [:u_NV_NVDLA_glb, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_glb, :nvdla_core_rstn]
  port :nvdla_falcon_clk => [:u_NV_NVDLA_glb, :nvdla_falcon_clk]
  port :nvdla_falcon_rstn => [:u_NV_NVDLA_glb, :nvdla_falcon_rstn]
  port :pdp2glb_done_intr_pd => [:u_NV_NVDLA_glb, :pdp2glb_done_intr_pd]
  port :sdp2glb_done_intr_pd => [:u_NV_NVDLA_glb, :sdp2glb_done_intr_pd]
  port :test_mode => [:u_NV_NVDLA_glb, :test_mode]
  port [:u_NV_NVDLA_glb, :core_intr] => :core_intr
  port [:u_NV_NVDLA_glb, :csb2glb_req_prdy] => :csb2glb_req_prdy
  port [:u_NV_NVDLA_glb, :glb2csb_resp_pd] => :u_NV_NVDLA_glb_glb2csb_resp_pd
  port [:u_NV_NVDLA_glb, :glb2csb_resp_valid] => :glb2csb_resp_valid

  behavior do
    nvdla_clk_ovr_on <= lit(0, width: 1)
    u_sync_core_reset_core_reset_rstn <= lit(1, width: 1)
    u_NV_NVDLA_mcif_cdma_dat2mcif_rd_cdt_lat_fifo_pop <= lit(0, width: 1)
    u_NV_NVDLA_mcif_cdma_wt2mcif_rd_cdt_lat_fifo_pop <= lit(0, width: 1)
    mcif2csb_resp_pd <= u_NV_NVDLA_mcif_mcif2csb_resp_pd
    mcif2noc_axi_ar_arid <= u_NV_NVDLA_mcif_mcif2noc_axi_ar_arid
    mcif2noc_axi_ar_arlen <= u_NV_NVDLA_mcif_mcif2noc_axi_ar_arlen
    mcif2noc_axi_aw_awid <= u_NV_NVDLA_mcif_mcif2noc_axi_aw_awid
    mcif2noc_axi_aw_awlen <= u_NV_NVDLA_mcif_mcif2noc_axi_aw_awlen
    cdp2csb_resp_pd <= u_NV_NVDLA_cdp_cdp2csb_resp_pd
    cdp2glb_done_intr_pd <= u_NV_NVDLA_cdp_cdp2glb_done_intr_pd
    cdp_rdma2csb_resp_pd <= u_NV_NVDLA_cdp_cdp_rdma2csb_resp_pd
    pdp2csb_resp_pd <= u_NV_NVDLA_pdp_pdp2csb_resp_pd
    pdp2glb_done_intr_pd <= u_NV_NVDLA_pdp_pdp2glb_done_intr_pd
    pdp_rdma2csb_resp_pd <= u_NV_NVDLA_pdp_pdp_rdma2csb_resp_pd
    glb2csb_resp_pd <= u_NV_NVDLA_glb_glb2csb_resp_pd
  end
end
