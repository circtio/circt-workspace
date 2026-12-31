# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/top/NV_nvdla.v:14 (fixed configuration)
class NvNvdla < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_nvdla"
  end

  input :dla_core_clk
  input :dla_csb_clk
  input :global_clk_ovr_on
  input :tmc2slcg_disable_clock_gating
  input :dla_reset_rstn
  input :direct_reset_
  input :test_mode
  input :csb2nvdla_valid
  output :csb2nvdla_ready
  input :csb2nvdla_addr, width: 16
  input :csb2nvdla_wdat, width: 32
  input :csb2nvdla_write
  input :csb2nvdla_nposted
  output :nvdla2csb_valid
  output :nvdla2csb_data, width: 32
  output :nvdla2csb_wr_complete
  output :nvdla_core2dbb_aw_awvalid
  input :nvdla_core2dbb_aw_awready
  output :nvdla_core2dbb_aw_awid, width: 8
  output :nvdla_core2dbb_aw_awlen, width: 4
  output :nvdla_core2dbb_aw_awaddr, width: 32
  output :nvdla_core2dbb_w_wvalid
  input :nvdla_core2dbb_w_wready
  output :nvdla_core2dbb_w_wdata, width: 64
  output :nvdla_core2dbb_w_wstrb, width: 8
  output :nvdla_core2dbb_w_wlast
  input :nvdla_core2dbb_b_bvalid
  output :nvdla_core2dbb_b_bready
  input :nvdla_core2dbb_b_bid, width: 8
  output :nvdla_core2dbb_ar_arvalid
  input :nvdla_core2dbb_ar_arready
  output :nvdla_core2dbb_ar_arid, width: 8
  output :nvdla_core2dbb_ar_arlen, width: 4
  output :nvdla_core2dbb_ar_araddr, width: 32
  input :nvdla_core2dbb_r_rvalid
  output :nvdla_core2dbb_r_rready
  input :nvdla_core2dbb_r_rid, width: 8
  input :nvdla_core2dbb_r_rlast
  input :nvdla_core2dbb_r_rdata, width: 64
  output :dla_intr
  input :nvdla_pwrbus_ram_c_pd, width: 32
  input :nvdla_pwrbus_ram_ma_pd, width: 32
  input :nvdla_pwrbus_ram_mb_pd, width: 32
  input :nvdla_pwrbus_ram_p_pd, width: 32
  input :nvdla_pwrbus_ram_o_pd, width: 32
  input :nvdla_pwrbus_ram_a_pd, width: 32

  wire :accu2sc_credit_size, width: 3
  wire :accu2sc_credit_vld
  wire :cacc2csb_resp_pd, width: 34
  wire :cacc2csb_resp_valid
  wire :cacc2glb_done_intr_pd, width: 2
  wire :cacc2sdp_pd, width: 34
  wire :cacc2sdp_ready
  wire :cacc2sdp_valid
  wire :cdma2csb_resp_pd, width: 34
  wire :cdma2csb_resp_valid
  wire :cdma_dat2glb_done_intr_pd, width: 2
  wire :cdma_wt2glb_done_intr_pd, width: 2
  wire :cmac_a2csb_resp_pd, width: 34
  wire :cmac_a2csb_resp_valid
  wire :cmac_b2csb_resp_pd, width: 34
  wire :cmac_b2csb_resp_valid
  wire :csb2cdma_req_pd, width: 63
  wire :csb2cdma_req_prdy
  wire :csb2cdma_req_pvld
  wire :csb2cacc_req_pd, width: 63
  wire :csb2cacc_req_prdy
  wire :csb2cacc_req_pvld
  wire :csb2cmac_a_req_pd, width: 63
  wire :csb2cmac_a_req_prdy
  wire :csb2cmac_a_req_pvld
  wire :csb2cmac_b_req_pd, width: 63
  wire :csb2cmac_b_req_prdy
  wire :csb2cmac_b_req_pvld
  wire :csb2csc_req_pd, width: 63
  wire :csb2csc_req_prdy
  wire :csb2csc_req_pvld
  wire :csb2sdp_rdma_req_pd, width: 63
  wire :csb2sdp_rdma_req_prdy
  wire :csb2sdp_rdma_req_pvld
  wire :csb2sdp_req_pd, width: 63
  wire :csb2sdp_req_prdy
  wire :csb2sdp_req_pvld
  wire :csc2csb_resp_pd, width: 34
  wire :csc2csb_resp_valid
  wire :mac_a2accu_data0, width: 19
  wire :mac_b2accu_data0, width: 19
  wire :mac_a2accu_data1, width: 19
  wire :mac_b2accu_data1, width: 19
  wire :mac_a2accu_data2, width: 19
  wire :mac_b2accu_data2, width: 19
  wire :mac_a2accu_data3, width: 19
  wire :mac_b2accu_data3, width: 19
  wire :mac_a2accu_mask, width: 4
  wire :mac_a2accu_mode
  wire :mac_a2accu_pd, width: 9
  wire :mac_a2accu_pvld
  wire :mac_b2accu_mask, width: 4
  wire :mac_b2accu_mode
  wire :mac_b2accu_pd, width: 9
  wire :mac_b2accu_pvld
  wire :cdma_dat2mcif_rd_req_pd, width: 47
  wire :cdma_dat2mcif_rd_req_ready
  wire :cdma_dat2mcif_rd_req_valid
  wire :cdma_wt2mcif_rd_req_pd, width: 47
  wire :cdma_wt2mcif_rd_req_ready
  wire :cdma_wt2mcif_rd_req_valid
  wire :mcif2cdma_dat_rd_rsp_pd, width: 65
  wire :mcif2cdma_dat_rd_rsp_ready
  wire :mcif2cdma_dat_rd_rsp_valid
  wire :mcif2cdma_wt_rd_rsp_pd, width: 65
  wire :mcif2cdma_wt_rd_rsp_ready
  wire :mcif2cdma_wt_rd_rsp_valid
  wire :mcif2sdp_b_rd_rsp_pd, width: 65
  wire :mcif2sdp_b_rd_rsp_ready
  wire :mcif2sdp_b_rd_rsp_valid
  wire :sdp_b2mcif_rd_cdt_lat_fifo_pop
  wire :sdp_b2mcif_rd_req_pd, width: 47
  wire :sdp_b2mcif_rd_req_ready
  wire :sdp_b2mcif_rd_req_valid
  wire :mcif2sdp_n_rd_rsp_pd, width: 65
  wire :mcif2sdp_n_rd_rsp_ready
  wire :mcif2sdp_n_rd_rsp_valid
  wire :sdp_n2mcif_rd_cdt_lat_fifo_pop
  wire :sdp_n2mcif_rd_req_pd, width: 47
  wire :sdp_n2mcif_rd_req_ready
  wire :sdp_n2mcif_rd_req_valid
  wire :mcif2sdp_rd_rsp_pd, width: 65
  wire :mcif2sdp_rd_rsp_ready
  wire :mcif2sdp_rd_rsp_valid
  wire :mcif2sdp_wr_rsp_complete
  wire :sdp2mcif_rd_cdt_lat_fifo_pop
  wire :sdp2mcif_rd_req_pd, width: 47
  wire :sdp2mcif_rd_req_ready
  wire :sdp2mcif_rd_req_valid
  wire :sdp2mcif_wr_req_pd, width: 66
  wire :sdp2mcif_wr_req_ready
  wire :sdp2mcif_wr_req_valid
  wire :sdp2csb_resp_pd, width: 34
  wire :sdp2csb_resp_valid
  wire :sdp2glb_done_intr_pd, width: 2
  wire :sdp2pdp_pd, width: 8
  wire :sdp2pdp_ready
  wire :sdp2pdp_valid
  wire :sdp_rdma2csb_resp_pd, width: 34
  wire :sdp_rdma2csb_resp_valid
  wire :nvdla_clk_ovr_on
  wire :nvdla_core_rstn
  wire :sc2mac_dat_a_data0, width: 8
  wire :sc2mac_dat_b_data0, width: 8
  wire :sc2mac_wt_a_data0, width: 8
  wire :sc2mac_wt_b_data0, width: 8
  wire :sc2mac_dat_a_data1, width: 8
  wire :sc2mac_dat_b_data1, width: 8
  wire :sc2mac_wt_a_data1, width: 8
  wire :sc2mac_wt_b_data1, width: 8
  wire :sc2mac_dat_a_data2, width: 8
  wire :sc2mac_dat_b_data2, width: 8
  wire :sc2mac_wt_a_data2, width: 8
  wire :sc2mac_wt_b_data2, width: 8
  wire :sc2mac_dat_a_data3, width: 8
  wire :sc2mac_dat_b_data3, width: 8
  wire :sc2mac_wt_a_data3, width: 8
  wire :sc2mac_wt_b_data3, width: 8
  wire :sc2mac_dat_a_data4, width: 8
  wire :sc2mac_dat_b_data4, width: 8
  wire :sc2mac_wt_a_data4, width: 8
  wire :sc2mac_wt_b_data4, width: 8
  wire :sc2mac_dat_a_data5, width: 8
  wire :sc2mac_dat_b_data5, width: 8
  wire :sc2mac_wt_a_data5, width: 8
  wire :sc2mac_wt_b_data5, width: 8
  wire :sc2mac_dat_a_data6, width: 8
  wire :sc2mac_dat_b_data6, width: 8
  wire :sc2mac_wt_a_data6, width: 8
  wire :sc2mac_wt_b_data6, width: 8
  wire :sc2mac_dat_a_data7, width: 8
  wire :sc2mac_dat_b_data7, width: 8
  wire :sc2mac_wt_a_data7, width: 8
  wire :sc2mac_wt_b_data7, width: 8
  wire :sc2mac_dat_a_mask, width: 8
  wire :sc2mac_dat_a_pd, width: 9
  wire :sc2mac_dat_a_pvld
  wire :sc2mac_dat_b_mask, width: 8
  wire :sc2mac_dat_b_pd, width: 9
  wire :sc2mac_dat_b_pvld
  wire :sc2mac_wt_a_mask, width: 8
  wire :sc2mac_wt_a_pvld
  wire :sc2mac_wt_a_sel, width: 4
  wire :sc2mac_wt_b_mask, width: 8
  wire :sc2mac_wt_b_pvld
  wire :sc2mac_wt_b_sel, width: 4
  wire :nvdla_core2cvsram_aw_awvalid
  wire :nvdla_core2cvsram_w_wvalid
  wire :nvdla_core2cvsram_w_wlast
  wire :nvdla_core2cvsram_b_bready
  wire :nvdla_core2cvsram_r_rready
  wire :u_partition_o_csb2cmac_a_req_pd, width: 63
  wire :u_partition_o_csb2cmac_b_req_pd, width: 63
  wire :u_partition_o_csb2cacc_req_pd, width: 63
  wire :u_partition_o_csb2cdma_req_pd, width: 63
  wire :u_partition_o_csb2csc_req_pd, width: 63
  wire :u_partition_o_csb2sdp_rdma_req_pd, width: 63
  wire :u_partition_o_csb2sdp_req_pd, width: 63
  wire :u_partition_o_mcif2noc_axi_ar_arid, width: 8
  wire :u_partition_o_mcif2noc_axi_ar_arlen, width: 4
  wire :u_partition_o_mcif2noc_axi_aw_awid, width: 8
  wire :u_partition_o_mcif2noc_axi_aw_awlen, width: 4
  wire :u_partition_o_nvdla2csb_data, width: 32
  wire :u_partition_c_cdma2csb_resp_pd, width: 34
  wire :u_partition_c_cdma_dat2glb_done_intr_pd, width: 2
  wire :u_partition_c_cdma_wt2glb_done_intr_pd, width: 2
  wire :u_partition_c_csc2csb_resp_pd, width: 34
  wire :u_partition_c_sc2mac_dat_a_mask, width: 8
  wire :u_partition_c_sc2mac_dat_a_pd, width: 9
  wire :u_partition_c_sc2mac_dat_b_mask, width: 8
  wire :u_partition_c_sc2mac_dat_b_pd, width: 9
  wire :u_partition_c_sc2mac_wt_a_mask, width: 8
  wire :u_partition_c_sc2mac_wt_a_sel, width: 4
  wire :u_partition_c_sc2mac_wt_b_mask, width: 8
  wire :u_partition_c_sc2mac_wt_b_sel, width: 4
  wire :u_partition_a_cacc2csb_resp_pd, width: 34
  wire :u_partition_a_cacc2glb_done_intr_pd, width: 2
  wire :u_partition_a_accu2sc_credit_size, width: 3
  wire :u_partition_p_sdp2csb_resp_pd, width: 34
  wire :u_partition_p_sdp2glb_done_intr_pd, width: 2
  wire :u_partition_p_sdp_rdma2csb_resp_pd, width: 34

  instance :u_partition_o, NvNvdlaPartitionO
  port :test_mode => [:u_partition_o, :test_mode]
  port :direct_reset_ => [:u_partition_o, :direct_reset_]
  port :global_clk_ovr_on => [:u_partition_o, :global_clk_ovr_on]
  port :tmc2slcg_disable_clock_gating => [:u_partition_o, :tmc2slcg_disable_clock_gating]
  port :cdma2csb_resp_valid => [:u_partition_o, :cdma2csb_resp_valid]
  port :cdma2csb_resp_pd => [:u_partition_o, :cdma2csb_resp_pd]
  port :cdma_dat2glb_done_intr_pd => [:u_partition_o, :cdma_dat2glb_done_intr_pd]
  port :cdma_dat2mcif_rd_req_valid => [:u_partition_o, :cdma_dat2mcif_rd_req_valid]
  port [:u_partition_o, :cdma_dat2mcif_rd_req_ready] => :cdma_dat2mcif_rd_req_ready
  port :cdma_dat2mcif_rd_req_pd => [:u_partition_o, :cdma_dat2mcif_rd_req_pd]
  port :cdma_wt2glb_done_intr_pd => [:u_partition_o, :cdma_wt2glb_done_intr_pd]
  port :cdma_wt2mcif_rd_req_valid => [:u_partition_o, :cdma_wt2mcif_rd_req_valid]
  port [:u_partition_o, :cdma_wt2mcif_rd_req_ready] => :cdma_wt2mcif_rd_req_ready
  port :cdma_wt2mcif_rd_req_pd => [:u_partition_o, :cdma_wt2mcif_rd_req_pd]
  port :cmac_a2csb_resp_valid => [:u_partition_o, :cmac_a2csb_resp_valid]
  port :cmac_a2csb_resp_pd => [:u_partition_o, :cmac_a2csb_resp_pd]
  port [:u_partition_o, :csb2cmac_a_req_pvld] => :csb2cmac_a_req_pvld
  port :csb2cmac_a_req_prdy => [:u_partition_o, :csb2cmac_a_req_prdy]
  port [:u_partition_o, :csb2cmac_a_req_pd] => :u_partition_o_csb2cmac_a_req_pd
  port :cmac_b2csb_resp_valid => [:u_partition_o, :cmac_b2csb_resp_valid]
  port :cmac_b2csb_resp_pd => [:u_partition_o, :cmac_b2csb_resp_pd]
  port [:u_partition_o, :csb2cmac_b_req_pvld] => :csb2cmac_b_req_pvld
  port :csb2cmac_b_req_prdy => [:u_partition_o, :csb2cmac_b_req_prdy]
  port [:u_partition_o, :csb2cmac_b_req_pd] => :u_partition_o_csb2cmac_b_req_pd
  port :cacc2csb_resp_valid => [:u_partition_o, :cacc2csb_resp_valid]
  port :cacc2csb_resp_pd => [:u_partition_o, :cacc2csb_resp_pd]
  port :cacc2glb_done_intr_pd => [:u_partition_o, :cacc2glb_done_intr_pd]
  port [:u_partition_o, :csb2cacc_req_pvld] => :csb2cacc_req_pvld
  port :csb2cacc_req_prdy => [:u_partition_o, :csb2cacc_req_prdy]
  port [:u_partition_o, :csb2cacc_req_pd] => :u_partition_o_csb2cacc_req_pd
  port [:u_partition_o, :csb2cdma_req_pvld] => :csb2cdma_req_pvld
  port :csb2cdma_req_prdy => [:u_partition_o, :csb2cdma_req_prdy]
  port [:u_partition_o, :csb2cdma_req_pd] => :u_partition_o_csb2cdma_req_pd
  port [:u_partition_o, :csb2csc_req_pvld] => :csb2csc_req_pvld
  port :csb2csc_req_prdy => [:u_partition_o, :csb2csc_req_prdy]
  port [:u_partition_o, :csb2csc_req_pd] => :u_partition_o_csb2csc_req_pd
  port :csb2nvdla_valid => [:u_partition_o, :csb2nvdla_valid]
  port [:u_partition_o, :csb2nvdla_ready] => :csb2nvdla_ready
  port :csb2nvdla_addr => [:u_partition_o, :csb2nvdla_addr]
  port :csb2nvdla_wdat => [:u_partition_o, :csb2nvdla_wdat]
  port :csb2nvdla_write => [:u_partition_o, :csb2nvdla_write]
  port :csb2nvdla_nposted => [:u_partition_o, :csb2nvdla_nposted]
  port [:u_partition_o, :csb2sdp_rdma_req_pvld] => :csb2sdp_rdma_req_pvld
  port :csb2sdp_rdma_req_prdy => [:u_partition_o, :csb2sdp_rdma_req_prdy]
  port [:u_partition_o, :csb2sdp_rdma_req_pd] => :u_partition_o_csb2sdp_rdma_req_pd
  port [:u_partition_o, :csb2sdp_req_pvld] => :csb2sdp_req_pvld
  port :csb2sdp_req_prdy => [:u_partition_o, :csb2sdp_req_prdy]
  port [:u_partition_o, :csb2sdp_req_pd] => :u_partition_o_csb2sdp_req_pd
  port :csc2csb_resp_valid => [:u_partition_o, :csc2csb_resp_valid]
  port :csc2csb_resp_pd => [:u_partition_o, :csc2csb_resp_pd]
  port [:u_partition_o, :mcif2cdma_dat_rd_rsp_valid] => :mcif2cdma_dat_rd_rsp_valid
  port :mcif2cdma_dat_rd_rsp_ready => [:u_partition_o, :mcif2cdma_dat_rd_rsp_ready]
  port [:u_partition_o, :mcif2cdma_dat_rd_rsp_pd] => :mcif2cdma_dat_rd_rsp_pd
  port [:u_partition_o, :mcif2cdma_wt_rd_rsp_valid] => :mcif2cdma_wt_rd_rsp_valid
  port :mcif2cdma_wt_rd_rsp_ready => [:u_partition_o, :mcif2cdma_wt_rd_rsp_ready]
  port [:u_partition_o, :mcif2cdma_wt_rd_rsp_pd] => :mcif2cdma_wt_rd_rsp_pd
  port [:u_partition_o, :mcif2noc_axi_ar_arvalid] => :nvdla_core2dbb_ar_arvalid
  port :nvdla_core2dbb_ar_arready => [:u_partition_o, :mcif2noc_axi_ar_arready]
  port [:u_partition_o, :mcif2noc_axi_ar_arid] => :u_partition_o_mcif2noc_axi_ar_arid
  port [:u_partition_o, :mcif2noc_axi_ar_arlen] => :u_partition_o_mcif2noc_axi_ar_arlen
  port [:u_partition_o, :mcif2noc_axi_ar_araddr] => :nvdla_core2dbb_ar_araddr
  port [:u_partition_o, :mcif2noc_axi_aw_awvalid] => :nvdla_core2dbb_aw_awvalid
  port :nvdla_core2dbb_aw_awready => [:u_partition_o, :mcif2noc_axi_aw_awready]
  port [:u_partition_o, :mcif2noc_axi_aw_awid] => :u_partition_o_mcif2noc_axi_aw_awid
  port [:u_partition_o, :mcif2noc_axi_aw_awlen] => :u_partition_o_mcif2noc_axi_aw_awlen
  port [:u_partition_o, :mcif2noc_axi_aw_awaddr] => :nvdla_core2dbb_aw_awaddr
  port [:u_partition_o, :mcif2noc_axi_w_wvalid] => :nvdla_core2dbb_w_wvalid
  port :nvdla_core2dbb_w_wready => [:u_partition_o, :mcif2noc_axi_w_wready]
  port [:u_partition_o, :mcif2noc_axi_w_wdata] => :nvdla_core2dbb_w_wdata
  port [:u_partition_o, :mcif2noc_axi_w_wstrb] => :nvdla_core2dbb_w_wstrb
  port [:u_partition_o, :mcif2noc_axi_w_wlast] => :nvdla_core2dbb_w_wlast
  port [:u_partition_o, :mcif2sdp_b_rd_rsp_valid] => :mcif2sdp_b_rd_rsp_valid
  port :mcif2sdp_b_rd_rsp_ready => [:u_partition_o, :mcif2sdp_b_rd_rsp_ready]
  port [:u_partition_o, :mcif2sdp_b_rd_rsp_pd] => :mcif2sdp_b_rd_rsp_pd
  port :sdp_b2mcif_rd_cdt_lat_fifo_pop => [:u_partition_o, :sdp_b2mcif_rd_cdt_lat_fifo_pop]
  port :sdp_b2mcif_rd_req_valid => [:u_partition_o, :sdp_b2mcif_rd_req_valid]
  port [:u_partition_o, :sdp_b2mcif_rd_req_ready] => :sdp_b2mcif_rd_req_ready
  port :sdp_b2mcif_rd_req_pd => [:u_partition_o, :sdp_b2mcif_rd_req_pd]
  port [:u_partition_o, :mcif2sdp_n_rd_rsp_valid] => :mcif2sdp_n_rd_rsp_valid
  port :mcif2sdp_n_rd_rsp_ready => [:u_partition_o, :mcif2sdp_n_rd_rsp_ready]
  port [:u_partition_o, :mcif2sdp_n_rd_rsp_pd] => :mcif2sdp_n_rd_rsp_pd
  port :sdp_n2mcif_rd_cdt_lat_fifo_pop => [:u_partition_o, :sdp_n2mcif_rd_cdt_lat_fifo_pop]
  port :sdp_n2mcif_rd_req_valid => [:u_partition_o, :sdp_n2mcif_rd_req_valid]
  port [:u_partition_o, :sdp_n2mcif_rd_req_ready] => :sdp_n2mcif_rd_req_ready
  port :sdp_n2mcif_rd_req_pd => [:u_partition_o, :sdp_n2mcif_rd_req_pd]
  port [:u_partition_o, :mcif2sdp_rd_rsp_valid] => :mcif2sdp_rd_rsp_valid
  port :mcif2sdp_rd_rsp_ready => [:u_partition_o, :mcif2sdp_rd_rsp_ready]
  port [:u_partition_o, :mcif2sdp_rd_rsp_pd] => :mcif2sdp_rd_rsp_pd
  port [:u_partition_o, :mcif2sdp_wr_rsp_complete] => :mcif2sdp_wr_rsp_complete
  port :nvdla_core2dbb_b_bvalid => [:u_partition_o, :noc2mcif_axi_b_bvalid]
  port [:u_partition_o, :noc2mcif_axi_b_bready] => :nvdla_core2dbb_b_bready
  port :nvdla_core2dbb_b_bid => [:u_partition_o, :noc2mcif_axi_b_bid]
  port :nvdla_core2dbb_r_rvalid => [:u_partition_o, :noc2mcif_axi_r_rvalid]
  port [:u_partition_o, :noc2mcif_axi_r_rready] => :nvdla_core2dbb_r_rready
  port :nvdla_core2dbb_r_rid => [:u_partition_o, :noc2mcif_axi_r_rid]
  port :nvdla_core2dbb_r_rlast => [:u_partition_o, :noc2mcif_axi_r_rlast]
  port :nvdla_core2dbb_r_rdata => [:u_partition_o, :noc2mcif_axi_r_rdata]
  port [:u_partition_o, :nvdla2csb_valid] => :nvdla2csb_valid
  port [:u_partition_o, :nvdla2csb_data] => :u_partition_o_nvdla2csb_data
  port [:u_partition_o, :nvdla2csb_wr_complete] => :nvdla2csb_wr_complete
  port [:u_partition_o, :core_intr] => :dla_intr
  port :nvdla_pwrbus_ram_o_pd => [:u_partition_o, :pwrbus_ram_pd]
  port :sdp2csb_resp_valid => [:u_partition_o, :sdp2csb_resp_valid]
  port :sdp2csb_resp_pd => [:u_partition_o, :sdp2csb_resp_pd]
  port :sdp2glb_done_intr_pd => [:u_partition_o, :sdp2glb_done_intr_pd]
  port :sdp2mcif_rd_cdt_lat_fifo_pop => [:u_partition_o, :sdp2mcif_rd_cdt_lat_fifo_pop]
  port :sdp2mcif_rd_req_valid => [:u_partition_o, :sdp2mcif_rd_req_valid]
  port [:u_partition_o, :sdp2mcif_rd_req_ready] => :sdp2mcif_rd_req_ready
  port :sdp2mcif_rd_req_pd => [:u_partition_o, :sdp2mcif_rd_req_pd]
  port :sdp2mcif_wr_req_valid => [:u_partition_o, :sdp2mcif_wr_req_valid]
  port [:u_partition_o, :sdp2mcif_wr_req_ready] => :sdp2mcif_wr_req_ready
  port :sdp2mcif_wr_req_pd => [:u_partition_o, :sdp2mcif_wr_req_pd]
  port :sdp2pdp_valid => [:u_partition_o, :sdp2pdp_valid]
  port [:u_partition_o, :sdp2pdp_ready] => :sdp2pdp_ready
  port :sdp2pdp_pd => [:u_partition_o, :sdp2pdp_pd]
  port :sdp_rdma2csb_resp_valid => [:u_partition_o, :sdp_rdma2csb_resp_valid]
  port :sdp_rdma2csb_resp_pd => [:u_partition_o, :sdp_rdma2csb_resp_pd]
  port :dla_core_clk => [:u_partition_o, :nvdla_core_clk]
  port :dla_reset_rstn => [:u_partition_o, :dla_reset_rstn]
  port [:u_partition_o, :nvdla_core_rstn] => :nvdla_core_rstn
  port :dla_csb_clk => [:u_partition_o, :nvdla_falcon_clk]
  port [:u_partition_o, :nvdla_clk_ovr_on] => :nvdla_clk_ovr_on

  instance :u_partition_c, NvNvdlaPartitionC
  port :accu2sc_credit_size => [:u_partition_c, :accu2sc_credit_size]
  port :accu2sc_credit_vld => [:u_partition_c, :accu2sc_credit_vld]
  port :cdma_dat2mcif_rd_req_ready => [:u_partition_c, :cdma_dat2mcif_rd_req_ready]
  port :cdma_wt2mcif_rd_req_ready => [:u_partition_c, :cdma_wt2mcif_rd_req_ready]
  port :csb2cdma_req_pd => [:u_partition_c, :csb2cdma_req_pd]
  port :csb2cdma_req_pvld => [:u_partition_c, :csb2cdma_req_pvld]
  port :csb2csc_req_pd => [:u_partition_c, :csb2csc_req_pd]
  port :csb2csc_req_pvld => [:u_partition_c, :csb2csc_req_pvld]
  port :direct_reset_ => [:u_partition_c, :direct_reset_]
  port :nvdla_core_rstn => [:u_partition_c, :dla_reset_rstn]
  port :global_clk_ovr_on => [:u_partition_c, :global_clk_ovr_on]
  port :mcif2cdma_dat_rd_rsp_pd => [:u_partition_c, :mcif2cdma_dat_rd_rsp_pd]
  port :mcif2cdma_dat_rd_rsp_valid => [:u_partition_c, :mcif2cdma_dat_rd_rsp_valid]
  port :mcif2cdma_wt_rd_rsp_pd => [:u_partition_c, :mcif2cdma_wt_rd_rsp_pd]
  port :mcif2cdma_wt_rd_rsp_valid => [:u_partition_c, :mcif2cdma_wt_rd_rsp_valid]
  port :nvdla_clk_ovr_on => [:u_partition_c, :nvdla_clk_ovr_on]
  port :dla_core_clk => [:u_partition_c, :nvdla_core_clk]
  port :nvdla_pwrbus_ram_c_pd => [:u_partition_c, :pwrbus_ram_pd]
  port :test_mode => [:u_partition_c, :test_mode]
  port :tmc2slcg_disable_clock_gating => [:u_partition_c, :tmc2slcg_disable_clock_gating]
  port [:u_partition_c, :cdma2csb_resp_pd] => :u_partition_c_cdma2csb_resp_pd
  port [:u_partition_c, :cdma2csb_resp_valid] => :cdma2csb_resp_valid
  port [:u_partition_c, :cdma_dat2glb_done_intr_pd] => :u_partition_c_cdma_dat2glb_done_intr_pd
  port [:u_partition_c, :cdma_dat2mcif_rd_req_pd] => :cdma_dat2mcif_rd_req_pd
  port [:u_partition_c, :cdma_dat2mcif_rd_req_valid] => :cdma_dat2mcif_rd_req_valid
  port [:u_partition_c, :cdma_wt2glb_done_intr_pd] => :u_partition_c_cdma_wt2glb_done_intr_pd
  port [:u_partition_c, :cdma_wt2mcif_rd_req_pd] => :cdma_wt2mcif_rd_req_pd
  port [:u_partition_c, :cdma_wt2mcif_rd_req_valid] => :cdma_wt2mcif_rd_req_valid
  port [:u_partition_c, :csb2cdma_req_prdy] => :csb2cdma_req_prdy
  port [:u_partition_c, :csb2csc_req_prdy] => :csb2csc_req_prdy
  port [:u_partition_c, :csc2csb_resp_pd] => :u_partition_c_csc2csb_resp_pd
  port [:u_partition_c, :csc2csb_resp_valid] => :csc2csb_resp_valid
  port [:u_partition_c, :mcif2cdma_dat_rd_rsp_ready] => :mcif2cdma_dat_rd_rsp_ready
  port [:u_partition_c, :mcif2cdma_wt_rd_rsp_ready] => :mcif2cdma_wt_rd_rsp_ready
  port [:u_partition_c, :sc2mac_dat_a_data0] => :sc2mac_dat_a_data0
  port [:u_partition_c, :sc2mac_dat_a_data1] => :sc2mac_dat_a_data1
  port [:u_partition_c, :sc2mac_dat_a_data2] => :sc2mac_dat_a_data2
  port [:u_partition_c, :sc2mac_dat_a_data3] => :sc2mac_dat_a_data3
  port [:u_partition_c, :sc2mac_dat_a_data4] => :sc2mac_dat_a_data4
  port [:u_partition_c, :sc2mac_dat_a_data5] => :sc2mac_dat_a_data5
  port [:u_partition_c, :sc2mac_dat_a_data6] => :sc2mac_dat_a_data6
  port [:u_partition_c, :sc2mac_dat_a_data7] => :sc2mac_dat_a_data7
  port [:u_partition_c, :sc2mac_dat_a_mask] => :u_partition_c_sc2mac_dat_a_mask
  port [:u_partition_c, :sc2mac_dat_a_pd] => :u_partition_c_sc2mac_dat_a_pd
  port [:u_partition_c, :sc2mac_dat_a_pvld] => :sc2mac_dat_a_pvld
  port [:u_partition_c, :sc2mac_dat_b_data0] => :sc2mac_dat_b_data0
  port [:u_partition_c, :sc2mac_dat_b_data1] => :sc2mac_dat_b_data1
  port [:u_partition_c, :sc2mac_dat_b_data2] => :sc2mac_dat_b_data2
  port [:u_partition_c, :sc2mac_dat_b_data3] => :sc2mac_dat_b_data3
  port [:u_partition_c, :sc2mac_dat_b_data4] => :sc2mac_dat_b_data4
  port [:u_partition_c, :sc2mac_dat_b_data5] => :sc2mac_dat_b_data5
  port [:u_partition_c, :sc2mac_dat_b_data6] => :sc2mac_dat_b_data6
  port [:u_partition_c, :sc2mac_dat_b_data7] => :sc2mac_dat_b_data7
  port [:u_partition_c, :sc2mac_dat_b_mask] => :u_partition_c_sc2mac_dat_b_mask
  port [:u_partition_c, :sc2mac_dat_b_pd] => :u_partition_c_sc2mac_dat_b_pd
  port [:u_partition_c, :sc2mac_dat_b_pvld] => :sc2mac_dat_b_pvld
  port [:u_partition_c, :sc2mac_wt_a_data0] => :sc2mac_wt_a_data0
  port [:u_partition_c, :sc2mac_wt_a_data1] => :sc2mac_wt_a_data1
  port [:u_partition_c, :sc2mac_wt_a_data2] => :sc2mac_wt_a_data2
  port [:u_partition_c, :sc2mac_wt_a_data3] => :sc2mac_wt_a_data3
  port [:u_partition_c, :sc2mac_wt_a_data4] => :sc2mac_wt_a_data4
  port [:u_partition_c, :sc2mac_wt_a_data5] => :sc2mac_wt_a_data5
  port [:u_partition_c, :sc2mac_wt_a_data6] => :sc2mac_wt_a_data6
  port [:u_partition_c, :sc2mac_wt_a_data7] => :sc2mac_wt_a_data7
  port [:u_partition_c, :sc2mac_wt_a_mask] => :u_partition_c_sc2mac_wt_a_mask
  port [:u_partition_c, :sc2mac_wt_a_pvld] => :sc2mac_wt_a_pvld
  port [:u_partition_c, :sc2mac_wt_a_sel] => :u_partition_c_sc2mac_wt_a_sel
  port [:u_partition_c, :sc2mac_wt_b_data0] => :sc2mac_wt_b_data0
  port [:u_partition_c, :sc2mac_wt_b_data1] => :sc2mac_wt_b_data1
  port [:u_partition_c, :sc2mac_wt_b_data2] => :sc2mac_wt_b_data2
  port [:u_partition_c, :sc2mac_wt_b_data3] => :sc2mac_wt_b_data3
  port [:u_partition_c, :sc2mac_wt_b_data4] => :sc2mac_wt_b_data4
  port [:u_partition_c, :sc2mac_wt_b_data5] => :sc2mac_wt_b_data5
  port [:u_partition_c, :sc2mac_wt_b_data6] => :sc2mac_wt_b_data6
  port [:u_partition_c, :sc2mac_wt_b_data7] => :sc2mac_wt_b_data7
  port [:u_partition_c, :sc2mac_wt_b_mask] => :u_partition_c_sc2mac_wt_b_mask
  port [:u_partition_c, :sc2mac_wt_b_pvld] => :sc2mac_wt_b_pvld
  port [:u_partition_c, :sc2mac_wt_b_sel] => :u_partition_c_sc2mac_wt_b_sel

  instance :u_partition_ma, NvNvdlaPartitionM
  port :csb2cmac_a_req_pd => [:u_partition_ma, :csb2cmac_a_req_pd]
  port :csb2cmac_a_req_pvld => [:u_partition_ma, :csb2cmac_a_req_pvld]
  port :direct_reset_ => [:u_partition_ma, :direct_reset_]
  port :nvdla_core_rstn => [:u_partition_ma, :dla_reset_rstn]
  port :global_clk_ovr_on => [:u_partition_ma, :global_clk_ovr_on]
  port :nvdla_clk_ovr_on => [:u_partition_ma, :nvdla_clk_ovr_on]
  port :dla_core_clk => [:u_partition_ma, :nvdla_core_clk]
  port :sc2mac_dat_a_data0 => [:u_partition_ma, :sc2mac_dat_data0]
  port :sc2mac_dat_a_data1 => [:u_partition_ma, :sc2mac_dat_data1]
  port :sc2mac_dat_a_data2 => [:u_partition_ma, :sc2mac_dat_data2]
  port :sc2mac_dat_a_data3 => [:u_partition_ma, :sc2mac_dat_data3]
  port :sc2mac_dat_a_data4 => [:u_partition_ma, :sc2mac_dat_data4]
  port :sc2mac_dat_a_data5 => [:u_partition_ma, :sc2mac_dat_data5]
  port :sc2mac_dat_a_data6 => [:u_partition_ma, :sc2mac_dat_data6]
  port :sc2mac_dat_a_data7 => [:u_partition_ma, :sc2mac_dat_data7]
  port :sc2mac_dat_a_mask => [:u_partition_ma, :sc2mac_dat_mask]
  port :sc2mac_dat_a_pd => [:u_partition_ma, :sc2mac_dat_pd]
  port :sc2mac_dat_a_pvld => [:u_partition_ma, :sc2mac_dat_pvld]
  port :sc2mac_wt_a_data0 => [:u_partition_ma, :sc2mac_wt_data0]
  port :sc2mac_wt_a_data1 => [:u_partition_ma, :sc2mac_wt_data1]
  port :sc2mac_wt_a_data2 => [:u_partition_ma, :sc2mac_wt_data2]
  port :sc2mac_wt_a_data3 => [:u_partition_ma, :sc2mac_wt_data3]
  port :sc2mac_wt_a_data4 => [:u_partition_ma, :sc2mac_wt_data4]
  port :sc2mac_wt_a_data5 => [:u_partition_ma, :sc2mac_wt_data5]
  port :sc2mac_wt_a_data6 => [:u_partition_ma, :sc2mac_wt_data6]
  port :sc2mac_wt_a_data7 => [:u_partition_ma, :sc2mac_wt_data7]
  port :sc2mac_wt_a_mask => [:u_partition_ma, :sc2mac_wt_mask]
  port :sc2mac_wt_a_pvld => [:u_partition_ma, :sc2mac_wt_pvld]
  port :sc2mac_wt_a_sel => [:u_partition_ma, :sc2mac_wt_sel]
  port :test_mode => [:u_partition_ma, :test_mode]
  port :tmc2slcg_disable_clock_gating => [:u_partition_ma, :tmc2slcg_disable_clock_gating]
  port [:u_partition_ma, :cmac_a2csb_resp_pd] => :cmac_a2csb_resp_pd
  port [:u_partition_ma, :cmac_a2csb_resp_valid] => :cmac_a2csb_resp_valid
  port [:u_partition_ma, :csb2cmac_a_req_prdy] => :csb2cmac_a_req_prdy
  port [:u_partition_ma, :mac2accu_data0] => :mac_a2accu_data0
  port [:u_partition_ma, :mac2accu_data1] => :mac_a2accu_data1
  port [:u_partition_ma, :mac2accu_data2] => :mac_a2accu_data2
  port [:u_partition_ma, :mac2accu_data3] => :mac_a2accu_data3
  port [:u_partition_ma, :mac2accu_mask] => :mac_a2accu_mask
  port [:u_partition_ma, :mac2accu_mode] => :mac_a2accu_mode
  port [:u_partition_ma, :mac2accu_pd] => :mac_a2accu_pd
  port [:u_partition_ma, :mac2accu_pvld] => :mac_a2accu_pvld

  instance :u_partition_mb, NvNvdlaPartitionM
  port :csb2cmac_b_req_pd => [:u_partition_mb, :csb2cmac_a_req_pd]
  port :csb2cmac_b_req_pvld => [:u_partition_mb, :csb2cmac_a_req_pvld]
  port :direct_reset_ => [:u_partition_mb, :direct_reset_]
  port :nvdla_core_rstn => [:u_partition_mb, :dla_reset_rstn]
  port :global_clk_ovr_on => [:u_partition_mb, :global_clk_ovr_on]
  port :nvdla_clk_ovr_on => [:u_partition_mb, :nvdla_clk_ovr_on]
  port :dla_core_clk => [:u_partition_mb, :nvdla_core_clk]
  port :sc2mac_dat_b_data0 => [:u_partition_mb, :sc2mac_dat_data0]
  port :sc2mac_dat_b_data1 => [:u_partition_mb, :sc2mac_dat_data1]
  port :sc2mac_dat_b_data2 => [:u_partition_mb, :sc2mac_dat_data2]
  port :sc2mac_dat_b_data3 => [:u_partition_mb, :sc2mac_dat_data3]
  port :sc2mac_dat_b_data4 => [:u_partition_mb, :sc2mac_dat_data4]
  port :sc2mac_dat_b_data5 => [:u_partition_mb, :sc2mac_dat_data5]
  port :sc2mac_dat_b_data6 => [:u_partition_mb, :sc2mac_dat_data6]
  port :sc2mac_dat_b_data7 => [:u_partition_mb, :sc2mac_dat_data7]
  port :sc2mac_dat_b_mask => [:u_partition_mb, :sc2mac_dat_mask]
  port :sc2mac_dat_b_pd => [:u_partition_mb, :sc2mac_dat_pd]
  port :sc2mac_dat_b_pvld => [:u_partition_mb, :sc2mac_dat_pvld]
  port :sc2mac_wt_b_data0 => [:u_partition_mb, :sc2mac_wt_data0]
  port :sc2mac_wt_b_data1 => [:u_partition_mb, :sc2mac_wt_data1]
  port :sc2mac_wt_b_data2 => [:u_partition_mb, :sc2mac_wt_data2]
  port :sc2mac_wt_b_data3 => [:u_partition_mb, :sc2mac_wt_data3]
  port :sc2mac_wt_b_data4 => [:u_partition_mb, :sc2mac_wt_data4]
  port :sc2mac_wt_b_data5 => [:u_partition_mb, :sc2mac_wt_data5]
  port :sc2mac_wt_b_data6 => [:u_partition_mb, :sc2mac_wt_data6]
  port :sc2mac_wt_b_data7 => [:u_partition_mb, :sc2mac_wt_data7]
  port :sc2mac_wt_b_mask => [:u_partition_mb, :sc2mac_wt_mask]
  port :sc2mac_wt_b_pvld => [:u_partition_mb, :sc2mac_wt_pvld]
  port :sc2mac_wt_b_sel => [:u_partition_mb, :sc2mac_wt_sel]
  port :test_mode => [:u_partition_mb, :test_mode]
  port :tmc2slcg_disable_clock_gating => [:u_partition_mb, :tmc2slcg_disable_clock_gating]
  port [:u_partition_mb, :cmac_a2csb_resp_pd] => :cmac_b2csb_resp_pd
  port [:u_partition_mb, :cmac_a2csb_resp_valid] => :cmac_b2csb_resp_valid
  port [:u_partition_mb, :csb2cmac_a_req_prdy] => :csb2cmac_b_req_prdy
  port [:u_partition_mb, :mac2accu_data0] => :mac_b2accu_data0
  port [:u_partition_mb, :mac2accu_data1] => :mac_b2accu_data1
  port [:u_partition_mb, :mac2accu_data2] => :mac_b2accu_data2
  port [:u_partition_mb, :mac2accu_data3] => :mac_b2accu_data3
  port [:u_partition_mb, :mac2accu_mask] => :mac_b2accu_mask
  port [:u_partition_mb, :mac2accu_mode] => :mac_b2accu_mode
  port [:u_partition_mb, :mac2accu_pd] => :mac_b2accu_pd
  port [:u_partition_mb, :mac2accu_pvld] => :mac_b2accu_pvld

  instance :u_partition_a, NvNvdlaPartitionA
  port :cacc2sdp_ready => [:u_partition_a, :cacc2sdp_ready]
  port :csb2cacc_req_pvld => [:u_partition_a, :csb2cacc_req_pvld]
  port [:u_partition_a, :csb2cacc_req_prdy] => :csb2cacc_req_prdy
  port :csb2cacc_req_pd => [:u_partition_a, :csb2cacc_req_pd]
  port [:u_partition_a, :cacc2csb_resp_pd] => :u_partition_a_cacc2csb_resp_pd
  port [:u_partition_a, :cacc2csb_resp_valid] => :cacc2csb_resp_valid
  port [:u_partition_a, :cacc2glb_done_intr_pd] => :u_partition_a_cacc2glb_done_intr_pd
  port :direct_reset_ => [:u_partition_a, :direct_reset_]
  port :nvdla_core_rstn => [:u_partition_a, :dla_reset_rstn]
  port :global_clk_ovr_on => [:u_partition_a, :global_clk_ovr_on]
  port :mac_a2accu_data0 => [:u_partition_a, :mac_a2accu_data0]
  port :mac_a2accu_data1 => [:u_partition_a, :mac_a2accu_data1]
  port :mac_a2accu_data2 => [:u_partition_a, :mac_a2accu_data2]
  port :mac_a2accu_data3 => [:u_partition_a, :mac_a2accu_data3]
  port :mac_a2accu_mask => [:u_partition_a, :mac_a2accu_mask]
  port :mac_a2accu_mode => [:u_partition_a, :mac_a2accu_mode]
  port :mac_a2accu_pd => [:u_partition_a, :mac_a2accu_pd]
  port :mac_a2accu_pvld => [:u_partition_a, :mac_a2accu_pvld]
  port :mac_b2accu_data0 => [:u_partition_a, :mac_b2accu_data0]
  port :mac_b2accu_data1 => [:u_partition_a, :mac_b2accu_data1]
  port :mac_b2accu_data2 => [:u_partition_a, :mac_b2accu_data2]
  port :mac_b2accu_data3 => [:u_partition_a, :mac_b2accu_data3]
  port :mac_b2accu_mask => [:u_partition_a, :mac_b2accu_mask]
  port :mac_b2accu_mode => [:u_partition_a, :mac_b2accu_mode]
  port :mac_b2accu_pd => [:u_partition_a, :mac_b2accu_pd]
  port :mac_b2accu_pvld => [:u_partition_a, :mac_b2accu_pvld]
  port :nvdla_clk_ovr_on => [:u_partition_a, :nvdla_clk_ovr_on]
  port :dla_core_clk => [:u_partition_a, :nvdla_core_clk]
  port :nvdla_pwrbus_ram_a_pd => [:u_partition_a, :pwrbus_ram_pd]
  port :test_mode => [:u_partition_a, :test_mode]
  port :tmc2slcg_disable_clock_gating => [:u_partition_a, :tmc2slcg_disable_clock_gating]
  port [:u_partition_a, :accu2sc_credit_size] => :u_partition_a_accu2sc_credit_size
  port [:u_partition_a, :accu2sc_credit_vld] => :accu2sc_credit_vld
  port [:u_partition_a, :cacc2sdp_pd] => :cacc2sdp_pd
  port [:u_partition_a, :cacc2sdp_valid] => :cacc2sdp_valid

  instance :u_partition_p, NvNvdlaPartitionP
  port :cacc2sdp_pd => [:u_partition_p, :cacc2sdp_pd]
  port :cacc2sdp_valid => [:u_partition_p, :cacc2sdp_valid]
  port :csb2sdp_rdma_req_pd => [:u_partition_p, :csb2sdp_rdma_req_pd]
  port :csb2sdp_rdma_req_pvld => [:u_partition_p, :csb2sdp_rdma_req_pvld]
  port :csb2sdp_req_pd => [:u_partition_p, :csb2sdp_req_pd]
  port :csb2sdp_req_pvld => [:u_partition_p, :csb2sdp_req_pvld]
  port :direct_reset_ => [:u_partition_p, :direct_reset_]
  port :nvdla_core_rstn => [:u_partition_p, :dla_reset_rstn]
  port :global_clk_ovr_on => [:u_partition_p, :global_clk_ovr_on]
  port :nvdla_clk_ovr_on => [:u_partition_p, :nvdla_clk_ovr_on]
  port :dla_core_clk => [:u_partition_p, :nvdla_core_clk]
  port :nvdla_pwrbus_ram_p_pd => [:u_partition_p, :pwrbus_ram_pd]
  port [:u_partition_p, :sdp_b2mcif_rd_cdt_lat_fifo_pop] => :sdp_b2mcif_rd_cdt_lat_fifo_pop
  port [:u_partition_p, :sdp_b2mcif_rd_req_pd] => :sdp_b2mcif_rd_req_pd
  port [:u_partition_p, :sdp_b2mcif_rd_req_valid] => :sdp_b2mcif_rd_req_valid
  port :sdp_b2mcif_rd_req_ready => [:u_partition_p, :sdp_b2mcif_rd_req_ready]
  port :mcif2sdp_b_rd_rsp_pd => [:u_partition_p, :mcif2sdp_b_rd_rsp_pd]
  port :mcif2sdp_b_rd_rsp_valid => [:u_partition_p, :mcif2sdp_b_rd_rsp_valid]
  port [:u_partition_p, :mcif2sdp_b_rd_rsp_ready] => :mcif2sdp_b_rd_rsp_ready
  port [:u_partition_p, :sdp_n2mcif_rd_cdt_lat_fifo_pop] => :sdp_n2mcif_rd_cdt_lat_fifo_pop
  port [:u_partition_p, :sdp_n2mcif_rd_req_pd] => :sdp_n2mcif_rd_req_pd
  port [:u_partition_p, :sdp_n2mcif_rd_req_valid] => :sdp_n2mcif_rd_req_valid
  port :sdp_n2mcif_rd_req_ready => [:u_partition_p, :sdp_n2mcif_rd_req_ready]
  port :mcif2sdp_n_rd_rsp_pd => [:u_partition_p, :mcif2sdp_n_rd_rsp_pd]
  port :mcif2sdp_n_rd_rsp_valid => [:u_partition_p, :mcif2sdp_n_rd_rsp_valid]
  port [:u_partition_p, :mcif2sdp_n_rd_rsp_ready] => :mcif2sdp_n_rd_rsp_ready
  port :mcif2sdp_rd_rsp_pd => [:u_partition_p, :mcif2sdp_rd_rsp_pd]
  port :mcif2sdp_rd_rsp_valid => [:u_partition_p, :mcif2sdp_rd_rsp_valid]
  port :mcif2sdp_wr_rsp_complete => [:u_partition_p, :mcif2sdp_wr_rsp_complete]
  port :sdp2mcif_rd_req_ready => [:u_partition_p, :sdp2mcif_rd_req_ready]
  port :sdp2mcif_wr_req_ready => [:u_partition_p, :sdp2mcif_wr_req_ready]
  port [:u_partition_p, :mcif2sdp_rd_rsp_ready] => :mcif2sdp_rd_rsp_ready
  port [:u_partition_p, :sdp2mcif_rd_cdt_lat_fifo_pop] => :sdp2mcif_rd_cdt_lat_fifo_pop
  port [:u_partition_p, :sdp2mcif_rd_req_pd] => :sdp2mcif_rd_req_pd
  port [:u_partition_p, :sdp2mcif_rd_req_valid] => :sdp2mcif_rd_req_valid
  port [:u_partition_p, :sdp2mcif_wr_req_pd] => :sdp2mcif_wr_req_pd
  port [:u_partition_p, :sdp2mcif_wr_req_valid] => :sdp2mcif_wr_req_valid
  port :sdp2pdp_ready => [:u_partition_p, :sdp2pdp_ready]
  port :test_mode => [:u_partition_p, :test_mode]
  port :tmc2slcg_disable_clock_gating => [:u_partition_p, :tmc2slcg_disable_clock_gating]
  port [:u_partition_p, :cacc2sdp_ready] => :cacc2sdp_ready
  port [:u_partition_p, :csb2sdp_rdma_req_prdy] => :csb2sdp_rdma_req_prdy
  port [:u_partition_p, :csb2sdp_req_prdy] => :csb2sdp_req_prdy
  port [:u_partition_p, :sdp2csb_resp_pd] => :u_partition_p_sdp2csb_resp_pd
  port [:u_partition_p, :sdp2csb_resp_valid] => :sdp2csb_resp_valid
  port [:u_partition_p, :sdp2glb_done_intr_pd] => :u_partition_p_sdp2glb_done_intr_pd
  port [:u_partition_p, :sdp2pdp_pd] => :sdp2pdp_pd
  port [:u_partition_p, :sdp2pdp_valid] => :sdp2pdp_valid
  port [:u_partition_p, :sdp_rdma2csb_resp_pd] => :u_partition_p_sdp_rdma2csb_resp_pd
  port [:u_partition_p, :sdp_rdma2csb_resp_valid] => :sdp_rdma2csb_resp_valid

  behavior do
    nvdla_core2cvsram_aw_awvalid <= lit(0, width: 1)
    nvdla_core2cvsram_w_wvalid <= lit(0, width: 1)
    nvdla_core2cvsram_w_wlast <= lit(0, width: 1)
    nvdla_core2cvsram_b_bready <= lit(1, width: 1)
    nvdla_core2cvsram_r_rready <= lit(1, width: 1)
    csb2cmac_a_req_pd <= u_partition_o_csb2cmac_a_req_pd
    csb2cmac_b_req_pd <= u_partition_o_csb2cmac_b_req_pd
    csb2cacc_req_pd <= u_partition_o_csb2cacc_req_pd
    csb2cdma_req_pd <= u_partition_o_csb2cdma_req_pd
    csb2csc_req_pd <= u_partition_o_csb2csc_req_pd
    csb2sdp_rdma_req_pd <= u_partition_o_csb2sdp_rdma_req_pd
    csb2sdp_req_pd <= u_partition_o_csb2sdp_req_pd
    nvdla_core2dbb_ar_arid <= u_partition_o_mcif2noc_axi_ar_arid
    nvdla_core2dbb_ar_arlen <= u_partition_o_mcif2noc_axi_ar_arlen
    nvdla_core2dbb_aw_awid <= u_partition_o_mcif2noc_axi_aw_awid
    nvdla_core2dbb_aw_awlen <= u_partition_o_mcif2noc_axi_aw_awlen
    nvdla2csb_data <= u_partition_o_nvdla2csb_data
    cdma2csb_resp_pd <= u_partition_c_cdma2csb_resp_pd
    cdma_dat2glb_done_intr_pd <= u_partition_c_cdma_dat2glb_done_intr_pd
    cdma_wt2glb_done_intr_pd <= u_partition_c_cdma_wt2glb_done_intr_pd
    csc2csb_resp_pd <= u_partition_c_csc2csb_resp_pd
    sc2mac_dat_a_mask <= u_partition_c_sc2mac_dat_a_mask
    sc2mac_dat_a_pd <= u_partition_c_sc2mac_dat_a_pd
    sc2mac_dat_b_mask <= u_partition_c_sc2mac_dat_b_mask
    sc2mac_dat_b_pd <= u_partition_c_sc2mac_dat_b_pd
    sc2mac_wt_a_mask <= u_partition_c_sc2mac_wt_a_mask
    sc2mac_wt_a_sel <= u_partition_c_sc2mac_wt_a_sel
    sc2mac_wt_b_mask <= u_partition_c_sc2mac_wt_b_mask
    sc2mac_wt_b_sel <= u_partition_c_sc2mac_wt_b_sel
    cacc2csb_resp_pd <= u_partition_a_cacc2csb_resp_pd
    cacc2glb_done_intr_pd <= u_partition_a_cacc2glb_done_intr_pd
    accu2sc_credit_size <= u_partition_a_accu2sc_credit_size
    sdp2csb_resp_pd <= u_partition_p_sdp2csb_resp_pd
    sdp2glb_done_intr_pd <= u_partition_p_sdp2glb_done_intr_pd
    sdp_rdma2csb_resp_pd <= u_partition_p_sdp_rdma2csb_resp_pd
  end
end
