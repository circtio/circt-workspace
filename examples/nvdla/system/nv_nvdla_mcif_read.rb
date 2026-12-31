# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_read.v:2 (fixed configuration)
class NvNvdlaMcifRead < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_MCIF_read"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_rd_os_cnt, width: 8
  input :reg2dp_rd_weight_cdma_dat, width: 8
  input :reg2dp_rd_weight_cdma_wt, width: 8
  input :reg2dp_rd_weight_sdp, width: 8
  input :reg2dp_rd_weight_sdp_b, width: 8
  input :reg2dp_rd_weight_sdp_n, width: 8
  input :reg2dp_rd_weight_pdp, width: 8
  input :reg2dp_rd_weight_cdp, width: 8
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
  output :mcif2noc_axi_ar_arvalid
  input :mcif2noc_axi_ar_arready
  output :mcif2noc_axi_ar_arid, width: 8
  output :mcif2noc_axi_ar_arlen, width: 4
  output :mcif2noc_axi_ar_araddr, width: 32
  input :noc2mcif_axi_r_rvalid
  output :noc2mcif_axi_r_rready
  input :noc2mcif_axi_r_rid, width: 8
  input :noc2mcif_axi_r_rlast
  input :noc2mcif_axi_r_rdata, width: 64

  wire :eg2ig_axi_vld
  wire :u_ig_mcif2noc_axi_ar_arid, width: 8
  wire :u_ig_mcif2noc_axi_ar_arlen, width: 4

  instance :u_ig, NvNvdlaMcifReadIg
  port :nvdla_core_clk => [:u_ig, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ig, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_ig, :pwrbus_ram_pd]
  port :reg2dp_rd_os_cnt => [:u_ig, :reg2dp_rd_os_cnt]
  port :reg2dp_rd_weight_cdma_dat => [:u_ig, :reg2dp_rd_weight_cdma_dat]
  port :reg2dp_rd_weight_cdma_wt => [:u_ig, :reg2dp_rd_weight_cdma_wt]
  port :reg2dp_rd_weight_sdp => [:u_ig, :reg2dp_rd_weight_sdp]
  port :reg2dp_rd_weight_sdp_b => [:u_ig, :reg2dp_rd_weight_sdp_b]
  port :reg2dp_rd_weight_sdp_n => [:u_ig, :reg2dp_rd_weight_sdp_n]
  port :reg2dp_rd_weight_pdp => [:u_ig, :reg2dp_rd_weight_pdp]
  port :reg2dp_rd_weight_cdp => [:u_ig, :reg2dp_rd_weight_cdp]
  port :cdma_dat2mcif_rd_cdt_lat_fifo_pop => [:u_ig, :cdma_dat2mcif_rd_cdt_lat_fifo_pop]
  port :cdma_dat2mcif_rd_req_valid => [:u_ig, :cdma_dat2mcif_rd_req_valid]
  port [:u_ig, :cdma_dat2mcif_rd_req_ready] => :cdma_dat2mcif_rd_req_ready
  port :cdma_dat2mcif_rd_req_pd => [:u_ig, :cdma_dat2mcif_rd_req_pd]
  port :cdma_wt2mcif_rd_cdt_lat_fifo_pop => [:u_ig, :cdma_wt2mcif_rd_cdt_lat_fifo_pop]
  port :cdma_wt2mcif_rd_req_valid => [:u_ig, :cdma_wt2mcif_rd_req_valid]
  port [:u_ig, :cdma_wt2mcif_rd_req_ready] => :cdma_wt2mcif_rd_req_ready
  port :cdma_wt2mcif_rd_req_pd => [:u_ig, :cdma_wt2mcif_rd_req_pd]
  port :sdp2mcif_rd_cdt_lat_fifo_pop => [:u_ig, :sdp2mcif_rd_cdt_lat_fifo_pop]
  port :sdp2mcif_rd_req_valid => [:u_ig, :sdp2mcif_rd_req_valid]
  port [:u_ig, :sdp2mcif_rd_req_ready] => :sdp2mcif_rd_req_ready
  port :sdp2mcif_rd_req_pd => [:u_ig, :sdp2mcif_rd_req_pd]
  port :sdp_b2mcif_rd_cdt_lat_fifo_pop => [:u_ig, :sdp_b2mcif_rd_cdt_lat_fifo_pop]
  port :sdp_b2mcif_rd_req_valid => [:u_ig, :sdp_b2mcif_rd_req_valid]
  port [:u_ig, :sdp_b2mcif_rd_req_ready] => :sdp_b2mcif_rd_req_ready
  port :sdp_b2mcif_rd_req_pd => [:u_ig, :sdp_b2mcif_rd_req_pd]
  port :sdp_n2mcif_rd_cdt_lat_fifo_pop => [:u_ig, :sdp_n2mcif_rd_cdt_lat_fifo_pop]
  port :sdp_n2mcif_rd_req_valid => [:u_ig, :sdp_n2mcif_rd_req_valid]
  port [:u_ig, :sdp_n2mcif_rd_req_ready] => :sdp_n2mcif_rd_req_ready
  port :sdp_n2mcif_rd_req_pd => [:u_ig, :sdp_n2mcif_rd_req_pd]
  port :pdp2mcif_rd_cdt_lat_fifo_pop => [:u_ig, :pdp2mcif_rd_cdt_lat_fifo_pop]
  port :pdp2mcif_rd_req_valid => [:u_ig, :pdp2mcif_rd_req_valid]
  port [:u_ig, :pdp2mcif_rd_req_ready] => :pdp2mcif_rd_req_ready
  port :pdp2mcif_rd_req_pd => [:u_ig, :pdp2mcif_rd_req_pd]
  port :cdp2mcif_rd_cdt_lat_fifo_pop => [:u_ig, :cdp2mcif_rd_cdt_lat_fifo_pop]
  port :cdp2mcif_rd_req_valid => [:u_ig, :cdp2mcif_rd_req_valid]
  port [:u_ig, :cdp2mcif_rd_req_ready] => :cdp2mcif_rd_req_ready
  port :cdp2mcif_rd_req_pd => [:u_ig, :cdp2mcif_rd_req_pd]
  port :eg2ig_axi_vld => [:u_ig, :eg2ig_axi_vld]
  port [:u_ig, :mcif2noc_axi_ar_araddr] => :mcif2noc_axi_ar_araddr
  port :mcif2noc_axi_ar_arready => [:u_ig, :mcif2noc_axi_ar_arready]
  port [:u_ig, :mcif2noc_axi_ar_arid] => :u_ig_mcif2noc_axi_ar_arid
  port [:u_ig, :mcif2noc_axi_ar_arlen] => :u_ig_mcif2noc_axi_ar_arlen
  port [:u_ig, :mcif2noc_axi_ar_arvalid] => :mcif2noc_axi_ar_arvalid

  instance :u_eg, NvNvdlaMcifReadEg
  port :nvdla_core_clk => [:u_eg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_eg, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_eg, :pwrbus_ram_pd]
  port [:u_eg, :eg2ig_axi_vld] => :eg2ig_axi_vld
  port [:u_eg, :mcif2cdma_dat_rd_rsp_pd] => :mcif2cdma_dat_rd_rsp_pd
  port [:u_eg, :mcif2cdma_dat_rd_rsp_valid] => :mcif2cdma_dat_rd_rsp_valid
  port :mcif2cdma_dat_rd_rsp_ready => [:u_eg, :mcif2cdma_dat_rd_rsp_ready]
  port [:u_eg, :mcif2cdma_wt_rd_rsp_pd] => :mcif2cdma_wt_rd_rsp_pd
  port [:u_eg, :mcif2cdma_wt_rd_rsp_valid] => :mcif2cdma_wt_rd_rsp_valid
  port :mcif2cdma_wt_rd_rsp_ready => [:u_eg, :mcif2cdma_wt_rd_rsp_ready]
  port [:u_eg, :mcif2sdp_rd_rsp_pd] => :mcif2sdp_rd_rsp_pd
  port [:u_eg, :mcif2sdp_rd_rsp_valid] => :mcif2sdp_rd_rsp_valid
  port :mcif2sdp_rd_rsp_ready => [:u_eg, :mcif2sdp_rd_rsp_ready]
  port [:u_eg, :mcif2sdp_b_rd_rsp_pd] => :mcif2sdp_b_rd_rsp_pd
  port [:u_eg, :mcif2sdp_b_rd_rsp_valid] => :mcif2sdp_b_rd_rsp_valid
  port :mcif2sdp_b_rd_rsp_ready => [:u_eg, :mcif2sdp_b_rd_rsp_ready]
  port [:u_eg, :mcif2sdp_n_rd_rsp_pd] => :mcif2sdp_n_rd_rsp_pd
  port [:u_eg, :mcif2sdp_n_rd_rsp_valid] => :mcif2sdp_n_rd_rsp_valid
  port :mcif2sdp_n_rd_rsp_ready => [:u_eg, :mcif2sdp_n_rd_rsp_ready]
  port [:u_eg, :mcif2pdp_rd_rsp_pd] => :mcif2pdp_rd_rsp_pd
  port [:u_eg, :mcif2pdp_rd_rsp_valid] => :mcif2pdp_rd_rsp_valid
  port :mcif2pdp_rd_rsp_ready => [:u_eg, :mcif2pdp_rd_rsp_ready]
  port [:u_eg, :mcif2cdp_rd_rsp_pd] => :mcif2cdp_rd_rsp_pd
  port [:u_eg, :mcif2cdp_rd_rsp_valid] => :mcif2cdp_rd_rsp_valid
  port :mcif2cdp_rd_rsp_ready => [:u_eg, :mcif2cdp_rd_rsp_ready]
  port :noc2mcif_axi_r_rdata => [:u_eg, :noc2mcif_axi_r_rdata]
  port :noc2mcif_axi_r_rid => [:u_eg, :noc2mcif_axi_r_rid]
  port :noc2mcif_axi_r_rlast => [:u_eg, :noc2mcif_axi_r_rlast]
  port :noc2mcif_axi_r_rvalid => [:u_eg, :noc2mcif_axi_r_rvalid]
  port [:u_eg, :noc2mcif_axi_r_rready] => :noc2mcif_axi_r_rready

  behavior do
    mcif2noc_axi_ar_arid <= u_ig_mcif2noc_axi_ar_arid
    mcif2noc_axi_ar_arlen <= u_ig_mcif2noc_axi_ar_arlen
  end
end
