# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_mcif.v:2 (fixed configuration)
class NvNvdlaMcif < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_mcif"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :cdma_dat2mcif_rd_cdt_lat_fifo_pop
  input :cdma_dat2mcif_rd_req_valid
  output :cdma_dat2mcif_rd_req_ready
  input :cdma_dat2mcif_rd_req_pd, width: 47
  output :mcif2cdma_dat_rd_rsp_valid
  input :mcif2cdma_dat_rd_rsp_ready
  output :mcif2cdma_dat_rd_rsp_pd, width: 65
  input :cdma_wt2mcif_rd_cdt_lat_fifo_pop
  input :cdma_wt2mcif_rd_req_valid
  output :cdma_wt2mcif_rd_req_ready
  input :cdma_wt2mcif_rd_req_pd, width: 47
  output :mcif2cdma_wt_rd_rsp_valid
  input :mcif2cdma_wt_rd_rsp_ready
  output :mcif2cdma_wt_rd_rsp_pd, width: 65
  input :sdp2mcif_rd_cdt_lat_fifo_pop
  input :sdp2mcif_rd_req_valid
  output :sdp2mcif_rd_req_ready
  input :sdp2mcif_rd_req_pd, width: 47
  output :mcif2sdp_rd_rsp_valid
  input :mcif2sdp_rd_rsp_ready
  output :mcif2sdp_rd_rsp_pd, width: 65
  input :sdp_b2mcif_rd_cdt_lat_fifo_pop
  input :sdp_b2mcif_rd_req_valid
  output :sdp_b2mcif_rd_req_ready
  input :sdp_b2mcif_rd_req_pd, width: 47
  output :mcif2sdp_b_rd_rsp_valid
  input :mcif2sdp_b_rd_rsp_ready
  output :mcif2sdp_b_rd_rsp_pd, width: 65
  input :sdp_n2mcif_rd_cdt_lat_fifo_pop
  input :sdp_n2mcif_rd_req_valid
  output :sdp_n2mcif_rd_req_ready
  input :sdp_n2mcif_rd_req_pd, width: 47
  output :mcif2sdp_n_rd_rsp_valid
  input :mcif2sdp_n_rd_rsp_ready
  output :mcif2sdp_n_rd_rsp_pd, width: 65
  input :pdp2mcif_rd_cdt_lat_fifo_pop
  input :pdp2mcif_rd_req_valid
  output :pdp2mcif_rd_req_ready
  input :pdp2mcif_rd_req_pd, width: 47
  output :mcif2pdp_rd_rsp_valid
  input :mcif2pdp_rd_rsp_ready
  output :mcif2pdp_rd_rsp_pd, width: 65
  input :cdp2mcif_rd_cdt_lat_fifo_pop
  input :cdp2mcif_rd_req_valid
  output :cdp2mcif_rd_req_ready
  input :cdp2mcif_rd_req_pd, width: 47
  output :mcif2cdp_rd_rsp_valid
  input :mcif2cdp_rd_rsp_ready
  output :mcif2cdp_rd_rsp_pd, width: 65
  input :sdp2mcif_wr_req_valid
  output :sdp2mcif_wr_req_ready
  input :sdp2mcif_wr_req_pd, width: 66
  output :mcif2sdp_wr_rsp_complete
  input :pdp2mcif_wr_req_valid
  output :pdp2mcif_wr_req_ready
  input :pdp2mcif_wr_req_pd, width: 66
  output :mcif2pdp_wr_rsp_complete
  input :cdp2mcif_wr_req_valid
  output :cdp2mcif_wr_req_ready
  input :cdp2mcif_wr_req_pd, width: 66
  output :mcif2cdp_wr_rsp_complete
  input :csb2mcif_req_pd, width: 63
  input :csb2mcif_req_pvld
  output :csb2mcif_req_prdy
  output :mcif2csb_resp_pd, width: 34
  output :mcif2csb_resp_valid
  input :noc2mcif_axi_b_bid, width: 8
  input :noc2mcif_axi_b_bvalid
  output :noc2mcif_axi_b_bready
  input :noc2mcif_axi_r_rdata, width: 64
  input :noc2mcif_axi_r_rid, width: 8
  input :noc2mcif_axi_r_rlast
  input :noc2mcif_axi_r_rvalid
  output :noc2mcif_axi_r_rready
  output :mcif2noc_axi_ar_araddr, width: 32
  output :mcif2noc_axi_ar_arid, width: 8
  output :mcif2noc_axi_ar_arlen, width: 4
  output :mcif2noc_axi_ar_arvalid
  input :mcif2noc_axi_ar_arready
  output :mcif2noc_axi_aw_awaddr, width: 32
  output :mcif2noc_axi_aw_awid, width: 8
  output :mcif2noc_axi_aw_awlen, width: 4
  output :mcif2noc_axi_aw_awvalid
  input :mcif2noc_axi_aw_awready
  output :mcif2noc_axi_w_wdata, width: 64
  output :mcif2noc_axi_w_wlast
  output :mcif2noc_axi_w_wstrb, width: 8
  output :mcif2noc_axi_w_wvalid
  input :mcif2noc_axi_w_wready

  wire :reg2dp_rd_os_cnt, width: 8
  wire :reg2dp_wr_os_cnt, width: 8
  wire :reg2dp_rd_weight_cdma_dat, width: 8
  wire :reg2dp_rd_weight_cdma_wt, width: 8
  wire :reg2dp_rd_weight_sdp, width: 8
  wire :reg2dp_rd_weight_sdp_b, width: 8
  wire :reg2dp_rd_weight_sdp_n, width: 8
  wire :reg2dp_rd_weight_pdp, width: 8
  wire :reg2dp_rd_weight_cdp, width: 8
  wire :reg2dp_wr_weight_sdp, width: 8
  wire :reg2dp_wr_weight_pdp, width: 8
  wire :reg2dp_wr_weight_cdp, width: 8
  wire :u_csb_dp2reg_idle
  wire :u_csb_mcif2csb_resp_pd, width: 34
  wire :u_csb_reg2dp_rd_os_cnt, width: 8
  wire :u_csb_reg2dp_rd_weight_cdma_dat, width: 8
  wire :u_csb_reg2dp_rd_weight_cdma_wt, width: 8
  wire :u_csb_reg2dp_rd_weight_cdp, width: 8
  wire :u_csb_reg2dp_rd_weight_pdp, width: 8
  wire :u_csb_reg2dp_rd_weight_sdp, width: 8
  wire :u_csb_reg2dp_rd_weight_sdp_b, width: 8
  wire :u_csb_reg2dp_rd_weight_sdp_n, width: 8
  wire :u_csb_reg2dp_wr_os_cnt, width: 8
  wire :u_csb_reg2dp_wr_weight_cdp, width: 8
  wire :u_csb_reg2dp_wr_weight_pdp, width: 8
  wire :u_csb_reg2dp_wr_weight_sdp, width: 8

  instance :u_csb, NvNvdlaMcifCsb
  port :nvdla_core_clk => [:u_csb, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_csb, :nvdla_core_rstn]
  port :csb2mcif_req_pd => [:u_csb, :csb2mcif_req_pd]
  port :csb2mcif_req_pvld => [:u_csb, :csb2mcif_req_pvld]
  port :u_csb_dp2reg_idle => [:u_csb, :dp2reg_idle]
  port [:u_csb, :csb2mcif_req_prdy] => :csb2mcif_req_prdy
  port [:u_csb, :mcif2csb_resp_pd] => :u_csb_mcif2csb_resp_pd
  port [:u_csb, :mcif2csb_resp_valid] => :mcif2csb_resp_valid
  port [:u_csb, :reg2dp_rd_os_cnt] => :u_csb_reg2dp_rd_os_cnt
  port [:u_csb, :reg2dp_rd_weight_cdma_dat] => :u_csb_reg2dp_rd_weight_cdma_dat
  port [:u_csb, :reg2dp_rd_weight_cdma_wt] => :u_csb_reg2dp_rd_weight_cdma_wt
  port [:u_csb, :reg2dp_rd_weight_cdp] => :u_csb_reg2dp_rd_weight_cdp
  port [:u_csb, :reg2dp_rd_weight_pdp] => :u_csb_reg2dp_rd_weight_pdp
  port [:u_csb, :reg2dp_rd_weight_sdp] => :u_csb_reg2dp_rd_weight_sdp
  port [:u_csb, :reg2dp_rd_weight_sdp_b] => :u_csb_reg2dp_rd_weight_sdp_b
  port [:u_csb, :reg2dp_rd_weight_sdp_n] => :u_csb_reg2dp_rd_weight_sdp_n
  port [:u_csb, :reg2dp_wr_os_cnt] => :u_csb_reg2dp_wr_os_cnt
  port [:u_csb, :reg2dp_wr_weight_cdp] => :u_csb_reg2dp_wr_weight_cdp
  port [:u_csb, :reg2dp_wr_weight_pdp] => :u_csb_reg2dp_wr_weight_pdp
  port [:u_csb, :reg2dp_wr_weight_sdp] => :u_csb_reg2dp_wr_weight_sdp

  instance :u_read, NvNvdlaMcifRead
  port :nvdla_core_clk => [:u_read, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_read, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_read, :pwrbus_ram_pd]
  port :reg2dp_rd_os_cnt => [:u_read, :reg2dp_rd_os_cnt]
  port :reg2dp_rd_weight_cdma_dat => [:u_read, :reg2dp_rd_weight_cdma_dat]
  port :reg2dp_rd_weight_cdma_wt => [:u_read, :reg2dp_rd_weight_cdma_wt]
  port :reg2dp_rd_weight_sdp => [:u_read, :reg2dp_rd_weight_sdp]
  port :reg2dp_rd_weight_sdp_b => [:u_read, :reg2dp_rd_weight_sdp_b]
  port :reg2dp_rd_weight_sdp_n => [:u_read, :reg2dp_rd_weight_sdp_n]
  port :reg2dp_rd_weight_pdp => [:u_read, :reg2dp_rd_weight_pdp]
  port :reg2dp_rd_weight_cdp => [:u_read, :reg2dp_rd_weight_cdp]
  port :cdma_dat2mcif_rd_cdt_lat_fifo_pop => [:u_read, :cdma_dat2mcif_rd_cdt_lat_fifo_pop]
  port :cdma_dat2mcif_rd_req_valid => [:u_read, :cdma_dat2mcif_rd_req_valid]
  port [:u_read, :cdma_dat2mcif_rd_req_ready] => :cdma_dat2mcif_rd_req_ready
  port :cdma_dat2mcif_rd_req_pd => [:u_read, :cdma_dat2mcif_rd_req_pd]
  port [:u_read, :mcif2cdma_dat_rd_rsp_valid] => :mcif2cdma_dat_rd_rsp_valid
  port :mcif2cdma_dat_rd_rsp_ready => [:u_read, :mcif2cdma_dat_rd_rsp_ready]
  port [:u_read, :mcif2cdma_dat_rd_rsp_pd] => :mcif2cdma_dat_rd_rsp_pd
  port :cdma_wt2mcif_rd_cdt_lat_fifo_pop => [:u_read, :cdma_wt2mcif_rd_cdt_lat_fifo_pop]
  port :cdma_wt2mcif_rd_req_valid => [:u_read, :cdma_wt2mcif_rd_req_valid]
  port [:u_read, :cdma_wt2mcif_rd_req_ready] => :cdma_wt2mcif_rd_req_ready
  port :cdma_wt2mcif_rd_req_pd => [:u_read, :cdma_wt2mcif_rd_req_pd]
  port [:u_read, :mcif2cdma_wt_rd_rsp_valid] => :mcif2cdma_wt_rd_rsp_valid
  port :mcif2cdma_wt_rd_rsp_ready => [:u_read, :mcif2cdma_wt_rd_rsp_ready]
  port [:u_read, :mcif2cdma_wt_rd_rsp_pd] => :mcif2cdma_wt_rd_rsp_pd
  port :sdp2mcif_rd_cdt_lat_fifo_pop => [:u_read, :sdp2mcif_rd_cdt_lat_fifo_pop]
  port :sdp2mcif_rd_req_valid => [:u_read, :sdp2mcif_rd_req_valid]
  port [:u_read, :sdp2mcif_rd_req_ready] => :sdp2mcif_rd_req_ready
  port :sdp2mcif_rd_req_pd => [:u_read, :sdp2mcif_rd_req_pd]
  port [:u_read, :mcif2sdp_rd_rsp_valid] => :mcif2sdp_rd_rsp_valid
  port :mcif2sdp_rd_rsp_ready => [:u_read, :mcif2sdp_rd_rsp_ready]
  port [:u_read, :mcif2sdp_rd_rsp_pd] => :mcif2sdp_rd_rsp_pd
  port :sdp_b2mcif_rd_cdt_lat_fifo_pop => [:u_read, :sdp_b2mcif_rd_cdt_lat_fifo_pop]
  port :sdp_b2mcif_rd_req_valid => [:u_read, :sdp_b2mcif_rd_req_valid]
  port [:u_read, :sdp_b2mcif_rd_req_ready] => :sdp_b2mcif_rd_req_ready
  port :sdp_b2mcif_rd_req_pd => [:u_read, :sdp_b2mcif_rd_req_pd]
  port [:u_read, :mcif2sdp_b_rd_rsp_valid] => :mcif2sdp_b_rd_rsp_valid
  port :mcif2sdp_b_rd_rsp_ready => [:u_read, :mcif2sdp_b_rd_rsp_ready]
  port [:u_read, :mcif2sdp_b_rd_rsp_pd] => :mcif2sdp_b_rd_rsp_pd
  port :sdp_n2mcif_rd_cdt_lat_fifo_pop => [:u_read, :sdp_n2mcif_rd_cdt_lat_fifo_pop]
  port :sdp_n2mcif_rd_req_valid => [:u_read, :sdp_n2mcif_rd_req_valid]
  port [:u_read, :sdp_n2mcif_rd_req_ready] => :sdp_n2mcif_rd_req_ready
  port :sdp_n2mcif_rd_req_pd => [:u_read, :sdp_n2mcif_rd_req_pd]
  port [:u_read, :mcif2sdp_n_rd_rsp_valid] => :mcif2sdp_n_rd_rsp_valid
  port :mcif2sdp_n_rd_rsp_ready => [:u_read, :mcif2sdp_n_rd_rsp_ready]
  port [:u_read, :mcif2sdp_n_rd_rsp_pd] => :mcif2sdp_n_rd_rsp_pd
  port :pdp2mcif_rd_cdt_lat_fifo_pop => [:u_read, :pdp2mcif_rd_cdt_lat_fifo_pop]
  port :pdp2mcif_rd_req_valid => [:u_read, :pdp2mcif_rd_req_valid]
  port [:u_read, :pdp2mcif_rd_req_ready] => :pdp2mcif_rd_req_ready
  port :pdp2mcif_rd_req_pd => [:u_read, :pdp2mcif_rd_req_pd]
  port [:u_read, :mcif2pdp_rd_rsp_valid] => :mcif2pdp_rd_rsp_valid
  port :mcif2pdp_rd_rsp_ready => [:u_read, :mcif2pdp_rd_rsp_ready]
  port [:u_read, :mcif2pdp_rd_rsp_pd] => :mcif2pdp_rd_rsp_pd
  port :cdp2mcif_rd_cdt_lat_fifo_pop => [:u_read, :cdp2mcif_rd_cdt_lat_fifo_pop]
  port :cdp2mcif_rd_req_valid => [:u_read, :cdp2mcif_rd_req_valid]
  port [:u_read, :cdp2mcif_rd_req_ready] => :cdp2mcif_rd_req_ready
  port :cdp2mcif_rd_req_pd => [:u_read, :cdp2mcif_rd_req_pd]
  port [:u_read, :mcif2cdp_rd_rsp_valid] => :mcif2cdp_rd_rsp_valid
  port :mcif2cdp_rd_rsp_ready => [:u_read, :mcif2cdp_rd_rsp_ready]
  port [:u_read, :mcif2cdp_rd_rsp_pd] => :mcif2cdp_rd_rsp_pd
  port [:u_read, :mcif2noc_axi_ar_arvalid] => :mcif2noc_axi_ar_arvalid
  port :mcif2noc_axi_ar_arready => [:u_read, :mcif2noc_axi_ar_arready]
  port [:u_read, :mcif2noc_axi_ar_arid] => :mcif2noc_axi_ar_arid
  port [:u_read, :mcif2noc_axi_ar_arlen] => :mcif2noc_axi_ar_arlen
  port [:u_read, :mcif2noc_axi_ar_araddr] => :mcif2noc_axi_ar_araddr
  port :noc2mcif_axi_r_rvalid => [:u_read, :noc2mcif_axi_r_rvalid]
  port [:u_read, :noc2mcif_axi_r_rready] => :noc2mcif_axi_r_rready
  port :noc2mcif_axi_r_rid => [:u_read, :noc2mcif_axi_r_rid]
  port :noc2mcif_axi_r_rlast => [:u_read, :noc2mcif_axi_r_rlast]
  port :noc2mcif_axi_r_rdata => [:u_read, :noc2mcif_axi_r_rdata]

  instance :u_write, NvNvdlaMcifWrite
  port :nvdla_core_clk => [:u_write, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_write, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_write, :pwrbus_ram_pd]
  port :reg2dp_wr_os_cnt => [:u_write, :reg2dp_wr_os_cnt]
  port :reg2dp_wr_weight_sdp => [:u_write, :reg2dp_wr_weight_sdp]
  port :reg2dp_wr_weight_pdp => [:u_write, :reg2dp_wr_weight_pdp]
  port :reg2dp_wr_weight_cdp => [:u_write, :reg2dp_wr_weight_cdp]
  port :sdp2mcif_wr_req_pd => [:u_write, :sdp2mcif_wr_req_pd]
  port :sdp2mcif_wr_req_valid => [:u_write, :sdp2mcif_wr_req_valid]
  port [:u_write, :sdp2mcif_wr_req_ready] => :sdp2mcif_wr_req_ready
  port [:u_write, :mcif2sdp_wr_rsp_complete] => :mcif2sdp_wr_rsp_complete
  port :pdp2mcif_wr_req_pd => [:u_write, :pdp2mcif_wr_req_pd]
  port :pdp2mcif_wr_req_valid => [:u_write, :pdp2mcif_wr_req_valid]
  port [:u_write, :pdp2mcif_wr_req_ready] => :pdp2mcif_wr_req_ready
  port [:u_write, :mcif2pdp_wr_rsp_complete] => :mcif2pdp_wr_rsp_complete
  port :cdp2mcif_wr_req_pd => [:u_write, :cdp2mcif_wr_req_pd]
  port :cdp2mcif_wr_req_valid => [:u_write, :cdp2mcif_wr_req_valid]
  port [:u_write, :cdp2mcif_wr_req_ready] => :cdp2mcif_wr_req_ready
  port [:u_write, :mcif2cdp_wr_rsp_complete] => :mcif2cdp_wr_rsp_complete
  port :noc2mcif_axi_b_bid => [:u_write, :noc2mcif_axi_b_bid]
  port :noc2mcif_axi_b_bvalid => [:u_write, :noc2mcif_axi_b_bvalid]
  port [:u_write, :noc2mcif_axi_b_bready] => :noc2mcif_axi_b_bready
  port [:u_write, :mcif2noc_axi_aw_awaddr] => :mcif2noc_axi_aw_awaddr
  port [:u_write, :mcif2noc_axi_aw_awid] => :mcif2noc_axi_aw_awid
  port [:u_write, :mcif2noc_axi_aw_awlen] => :mcif2noc_axi_aw_awlen
  port [:u_write, :mcif2noc_axi_aw_awvalid] => :mcif2noc_axi_aw_awvalid
  port :mcif2noc_axi_aw_awready => [:u_write, :mcif2noc_axi_aw_awready]
  port [:u_write, :mcif2noc_axi_w_wdata] => :mcif2noc_axi_w_wdata
  port [:u_write, :mcif2noc_axi_w_wlast] => :mcif2noc_axi_w_wlast
  port [:u_write, :mcif2noc_axi_w_wstrb] => :mcif2noc_axi_w_wstrb
  port [:u_write, :mcif2noc_axi_w_wvalid] => :mcif2noc_axi_w_wvalid
  port :mcif2noc_axi_w_wready => [:u_write, :mcif2noc_axi_w_wready]

  behavior do
    u_csb_dp2reg_idle <= lit(1, width: 1)
    mcif2csb_resp_pd <= u_csb_mcif2csb_resp_pd
    reg2dp_rd_os_cnt <= u_csb_reg2dp_rd_os_cnt
    reg2dp_rd_weight_cdma_dat <= u_csb_reg2dp_rd_weight_cdma_dat
    reg2dp_rd_weight_cdma_wt <= u_csb_reg2dp_rd_weight_cdma_wt
    reg2dp_rd_weight_cdp <= u_csb_reg2dp_rd_weight_cdp
    reg2dp_rd_weight_pdp <= u_csb_reg2dp_rd_weight_pdp
    reg2dp_rd_weight_sdp <= u_csb_reg2dp_rd_weight_sdp
    reg2dp_rd_weight_sdp_b <= u_csb_reg2dp_rd_weight_sdp_b
    reg2dp_rd_weight_sdp_n <= u_csb_reg2dp_rd_weight_sdp_n
    reg2dp_wr_os_cnt <= u_csb_reg2dp_wr_os_cnt
    reg2dp_wr_weight_cdp <= u_csb_reg2dp_wr_weight_cdp
    reg2dp_wr_weight_pdp <= u_csb_reg2dp_wr_weight_pdp
    reg2dp_wr_weight_sdp <= u_csb_reg2dp_wr_weight_sdp
  end
end
