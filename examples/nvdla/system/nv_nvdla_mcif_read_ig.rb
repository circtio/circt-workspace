# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_READ_ig.v:4 (fixed configuration)
class NvNvdlaMcifReadIg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_MCIF_READ_ig"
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
  input :cdma_wt2mcif_rd_cdt_lat_fifo_pop
  input :cdma_wt2mcif_rd_req_valid
  output :cdma_wt2mcif_rd_req_ready
  input :cdma_wt2mcif_rd_req_pd, width: 47
  input :sdp2mcif_rd_cdt_lat_fifo_pop
  input :sdp2mcif_rd_req_valid
  output :sdp2mcif_rd_req_ready
  input :sdp2mcif_rd_req_pd, width: 47
  input :sdp_b2mcif_rd_cdt_lat_fifo_pop
  input :sdp_b2mcif_rd_req_valid
  output :sdp_b2mcif_rd_req_ready
  input :sdp_b2mcif_rd_req_pd, width: 47
  input :sdp_n2mcif_rd_cdt_lat_fifo_pop
  input :sdp_n2mcif_rd_req_valid
  output :sdp_n2mcif_rd_req_ready
  input :sdp_n2mcif_rd_req_pd, width: 47
  input :pdp2mcif_rd_cdt_lat_fifo_pop
  input :pdp2mcif_rd_req_valid
  output :pdp2mcif_rd_req_ready
  input :pdp2mcif_rd_req_pd, width: 47
  input :cdp2mcif_rd_cdt_lat_fifo_pop
  input :cdp2mcif_rd_req_valid
  output :cdp2mcif_rd_req_ready
  input :cdp2mcif_rd_req_pd, width: 47
  input :eg2ig_axi_vld
  output :mcif2noc_axi_ar_araddr, width: 32
  input :mcif2noc_axi_ar_arready
  output :mcif2noc_axi_ar_arid, width: 8
  output :mcif2noc_axi_ar_arlen, width: 4
  output :mcif2noc_axi_ar_arvalid

  wire :bpt2arb_req0_pd, width: 43
  wire :bpt2arb_req0_ready
  wire :bpt2arb_req0_valid
  wire :bpt2arb_req1_pd, width: 43
  wire :bpt2arb_req1_ready
  wire :bpt2arb_req1_valid
  wire :bpt2arb_req2_pd, width: 43
  wire :bpt2arb_req2_ready
  wire :bpt2arb_req2_valid
  wire :bpt2arb_req3_pd, width: 43
  wire :bpt2arb_req3_ready
  wire :bpt2arb_req3_valid
  wire :bpt2arb_req4_pd, width: 43
  wire :bpt2arb_req4_ready
  wire :bpt2arb_req4_valid
  wire :bpt2arb_req5_pd, width: 43
  wire :bpt2arb_req5_ready
  wire :bpt2arb_req5_valid
  wire :bpt2arb_req6_pd, width: 43
  wire :bpt2arb_req6_ready
  wire :bpt2arb_req6_valid
  wire :arb2spt_req_pd, width: 43
  wire :arb2spt_req_ready
  wire :arb2spt_req_valid
  wire :spt2cvt_req_pd, width: 43
  wire :spt2cvt_req_valid
  wire :spt2cvt_req_ready
  wire :u_bpt0_tieoff_axid, width: 4
  wire :u_bpt0_tieoff_lat_fifo_depth, width: 9
  wire :u_bpt1_tieoff_axid, width: 4
  wire :u_bpt1_tieoff_lat_fifo_depth, width: 9
  wire :u_bpt2_tieoff_axid, width: 4
  wire :u_bpt2_tieoff_lat_fifo_depth, width: 9
  wire :u_bpt3_tieoff_axid, width: 4
  wire :u_bpt3_tieoff_lat_fifo_depth, width: 9
  wire :u_bpt4_tieoff_axid, width: 4
  wire :u_bpt4_tieoff_lat_fifo_depth, width: 9
  wire :u_bpt5_tieoff_axid, width: 4
  wire :u_bpt5_tieoff_lat_fifo_depth, width: 9
  wire :u_bpt6_tieoff_axid, width: 4
  wire :u_bpt6_tieoff_lat_fifo_depth, width: 9
  wire :u_cvt_mcif2noc_axi_ar_arid, width: 8
  wire :u_cvt_mcif2noc_axi_ar_arlen, width: 4

  instance :u_bpt0, NvNvdlaMcifReadIgBpt
  port :nvdla_core_clk => [:u_bpt0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bpt0, :nvdla_core_rstn]
  port :cdma_dat2mcif_rd_cdt_lat_fifo_pop => [:u_bpt0, :dma2bpt_cdt_lat_fifo_pop]
  port :cdma_dat2mcif_rd_req_pd => [:u_bpt0, :dma2bpt_req_pd]
  port :cdma_dat2mcif_rd_req_valid => [:u_bpt0, :dma2bpt_req_valid]
  port [:u_bpt0, :dma2bpt_req_ready] => :cdma_dat2mcif_rd_req_ready
  port [:u_bpt0, :bpt2arb_req_pd] => :bpt2arb_req0_pd
  port [:u_bpt0, :bpt2arb_req_valid] => :bpt2arb_req0_valid
  port :bpt2arb_req0_ready => [:u_bpt0, :bpt2arb_req_ready]
  port :u_bpt0_tieoff_axid => [:u_bpt0, :tieoff_axid]
  port :u_bpt0_tieoff_lat_fifo_depth => [:u_bpt0, :tieoff_lat_fifo_depth]

  instance :u_bpt1, NvNvdlaMcifReadIgBpt
  port :nvdla_core_clk => [:u_bpt1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bpt1, :nvdla_core_rstn]
  port :cdma_wt2mcif_rd_cdt_lat_fifo_pop => [:u_bpt1, :dma2bpt_cdt_lat_fifo_pop]
  port :cdma_wt2mcif_rd_req_pd => [:u_bpt1, :dma2bpt_req_pd]
  port :cdma_wt2mcif_rd_req_valid => [:u_bpt1, :dma2bpt_req_valid]
  port [:u_bpt1, :dma2bpt_req_ready] => :cdma_wt2mcif_rd_req_ready
  port [:u_bpt1, :bpt2arb_req_pd] => :bpt2arb_req1_pd
  port [:u_bpt1, :bpt2arb_req_valid] => :bpt2arb_req1_valid
  port :bpt2arb_req1_ready => [:u_bpt1, :bpt2arb_req_ready]
  port :u_bpt1_tieoff_axid => [:u_bpt1, :tieoff_axid]
  port :u_bpt1_tieoff_lat_fifo_depth => [:u_bpt1, :tieoff_lat_fifo_depth]

  instance :u_bpt2, NvNvdlaMcifReadIgBpt
  port :nvdla_core_clk => [:u_bpt2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bpt2, :nvdla_core_rstn]
  port :sdp2mcif_rd_cdt_lat_fifo_pop => [:u_bpt2, :dma2bpt_cdt_lat_fifo_pop]
  port :sdp2mcif_rd_req_pd => [:u_bpt2, :dma2bpt_req_pd]
  port :sdp2mcif_rd_req_valid => [:u_bpt2, :dma2bpt_req_valid]
  port [:u_bpt2, :dma2bpt_req_ready] => :sdp2mcif_rd_req_ready
  port [:u_bpt2, :bpt2arb_req_pd] => :bpt2arb_req2_pd
  port [:u_bpt2, :bpt2arb_req_valid] => :bpt2arb_req2_valid
  port :bpt2arb_req2_ready => [:u_bpt2, :bpt2arb_req_ready]
  port :u_bpt2_tieoff_axid => [:u_bpt2, :tieoff_axid]
  port :u_bpt2_tieoff_lat_fifo_depth => [:u_bpt2, :tieoff_lat_fifo_depth]

  instance :u_bpt3, NvNvdlaMcifReadIgBpt
  port :nvdla_core_clk => [:u_bpt3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bpt3, :nvdla_core_rstn]
  port :sdp_b2mcif_rd_cdt_lat_fifo_pop => [:u_bpt3, :dma2bpt_cdt_lat_fifo_pop]
  port :sdp_b2mcif_rd_req_pd => [:u_bpt3, :dma2bpt_req_pd]
  port :sdp_b2mcif_rd_req_valid => [:u_bpt3, :dma2bpt_req_valid]
  port [:u_bpt3, :dma2bpt_req_ready] => :sdp_b2mcif_rd_req_ready
  port [:u_bpt3, :bpt2arb_req_pd] => :bpt2arb_req3_pd
  port [:u_bpt3, :bpt2arb_req_valid] => :bpt2arb_req3_valid
  port :bpt2arb_req3_ready => [:u_bpt3, :bpt2arb_req_ready]
  port :u_bpt3_tieoff_axid => [:u_bpt3, :tieoff_axid]
  port :u_bpt3_tieoff_lat_fifo_depth => [:u_bpt3, :tieoff_lat_fifo_depth]

  instance :u_bpt4, NvNvdlaMcifReadIgBpt
  port :nvdla_core_clk => [:u_bpt4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bpt4, :nvdla_core_rstn]
  port :sdp_n2mcif_rd_cdt_lat_fifo_pop => [:u_bpt4, :dma2bpt_cdt_lat_fifo_pop]
  port :sdp_n2mcif_rd_req_pd => [:u_bpt4, :dma2bpt_req_pd]
  port :sdp_n2mcif_rd_req_valid => [:u_bpt4, :dma2bpt_req_valid]
  port [:u_bpt4, :dma2bpt_req_ready] => :sdp_n2mcif_rd_req_ready
  port [:u_bpt4, :bpt2arb_req_pd] => :bpt2arb_req4_pd
  port [:u_bpt4, :bpt2arb_req_valid] => :bpt2arb_req4_valid
  port :bpt2arb_req4_ready => [:u_bpt4, :bpt2arb_req_ready]
  port :u_bpt4_tieoff_axid => [:u_bpt4, :tieoff_axid]
  port :u_bpt4_tieoff_lat_fifo_depth => [:u_bpt4, :tieoff_lat_fifo_depth]

  instance :u_bpt5, NvNvdlaMcifReadIgBpt
  port :nvdla_core_clk => [:u_bpt5, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bpt5, :nvdla_core_rstn]
  port :pdp2mcif_rd_cdt_lat_fifo_pop => [:u_bpt5, :dma2bpt_cdt_lat_fifo_pop]
  port :pdp2mcif_rd_req_pd => [:u_bpt5, :dma2bpt_req_pd]
  port :pdp2mcif_rd_req_valid => [:u_bpt5, :dma2bpt_req_valid]
  port [:u_bpt5, :dma2bpt_req_ready] => :pdp2mcif_rd_req_ready
  port [:u_bpt5, :bpt2arb_req_pd] => :bpt2arb_req5_pd
  port [:u_bpt5, :bpt2arb_req_valid] => :bpt2arb_req5_valid
  port :bpt2arb_req5_ready => [:u_bpt5, :bpt2arb_req_ready]
  port :u_bpt5_tieoff_axid => [:u_bpt5, :tieoff_axid]
  port :u_bpt5_tieoff_lat_fifo_depth => [:u_bpt5, :tieoff_lat_fifo_depth]

  instance :u_bpt6, NvNvdlaMcifReadIgBpt
  port :nvdla_core_clk => [:u_bpt6, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bpt6, :nvdla_core_rstn]
  port :cdp2mcif_rd_cdt_lat_fifo_pop => [:u_bpt6, :dma2bpt_cdt_lat_fifo_pop]
  port :cdp2mcif_rd_req_pd => [:u_bpt6, :dma2bpt_req_pd]
  port :cdp2mcif_rd_req_valid => [:u_bpt6, :dma2bpt_req_valid]
  port [:u_bpt6, :dma2bpt_req_ready] => :cdp2mcif_rd_req_ready
  port [:u_bpt6, :bpt2arb_req_pd] => :bpt2arb_req6_pd
  port [:u_bpt6, :bpt2arb_req_valid] => :bpt2arb_req6_valid
  port :bpt2arb_req6_ready => [:u_bpt6, :bpt2arb_req_ready]
  port :u_bpt6_tieoff_axid => [:u_bpt6, :tieoff_axid]
  port :u_bpt6_tieoff_lat_fifo_depth => [:u_bpt6, :tieoff_lat_fifo_depth]

  instance :u_arb, NvNvdlaMcifReadIgArb
  port :nvdla_core_clk => [:u_arb, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_arb, :nvdla_core_rstn]
  port :reg2dp_rd_weight_cdma_dat => [:u_arb, :reg2dp_rd_weight0]
  port :reg2dp_rd_weight_cdma_wt => [:u_arb, :reg2dp_rd_weight1]
  port :reg2dp_rd_weight_sdp => [:u_arb, :reg2dp_rd_weight2]
  port :reg2dp_rd_weight_sdp_b => [:u_arb, :reg2dp_rd_weight3]
  port :reg2dp_rd_weight_sdp_n => [:u_arb, :reg2dp_rd_weight4]
  port :reg2dp_rd_weight_pdp => [:u_arb, :reg2dp_rd_weight5]
  port :reg2dp_rd_weight_cdp => [:u_arb, :reg2dp_rd_weight6]
  port :bpt2arb_req0_valid => [:u_arb, :bpt2arb_req0_valid]
  port [:u_arb, :bpt2arb_req0_ready] => :bpt2arb_req0_ready
  port :bpt2arb_req0_pd => [:u_arb, :bpt2arb_req0_pd]
  port :bpt2arb_req1_valid => [:u_arb, :bpt2arb_req1_valid]
  port [:u_arb, :bpt2arb_req1_ready] => :bpt2arb_req1_ready
  port :bpt2arb_req1_pd => [:u_arb, :bpt2arb_req1_pd]
  port :bpt2arb_req2_valid => [:u_arb, :bpt2arb_req2_valid]
  port [:u_arb, :bpt2arb_req2_ready] => :bpt2arb_req2_ready
  port :bpt2arb_req2_pd => [:u_arb, :bpt2arb_req2_pd]
  port :bpt2arb_req3_valid => [:u_arb, :bpt2arb_req3_valid]
  port [:u_arb, :bpt2arb_req3_ready] => :bpt2arb_req3_ready
  port :bpt2arb_req3_pd => [:u_arb, :bpt2arb_req3_pd]
  port :bpt2arb_req4_valid => [:u_arb, :bpt2arb_req4_valid]
  port [:u_arb, :bpt2arb_req4_ready] => :bpt2arb_req4_ready
  port :bpt2arb_req4_pd => [:u_arb, :bpt2arb_req4_pd]
  port :bpt2arb_req5_valid => [:u_arb, :bpt2arb_req5_valid]
  port [:u_arb, :bpt2arb_req5_ready] => :bpt2arb_req5_ready
  port :bpt2arb_req5_pd => [:u_arb, :bpt2arb_req5_pd]
  port :bpt2arb_req6_valid => [:u_arb, :bpt2arb_req6_valid]
  port [:u_arb, :bpt2arb_req6_ready] => :bpt2arb_req6_ready
  port :bpt2arb_req6_pd => [:u_arb, :bpt2arb_req6_pd]
  port [:u_arb, :arb2spt_req_pd] => :arb2spt_req_pd
  port [:u_arb, :arb2spt_req_valid] => :arb2spt_req_valid
  port :arb2spt_req_ready => [:u_arb, :arb2spt_req_ready]

  instance :u_cvt, NvNvdlaMcifReadIgCvt
  port :nvdla_core_clk => [:u_cvt, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cvt, :nvdla_core_rstn]
  port :reg2dp_rd_os_cnt => [:u_cvt, :reg2dp_rd_os_cnt]
  port :eg2ig_axi_vld => [:u_cvt, :eg2ig_axi_vld]
  port :arb2spt_req_pd => [:u_cvt, :spt2cvt_req_pd]
  port :arb2spt_req_valid => [:u_cvt, :spt2cvt_req_valid]
  port [:u_cvt, :spt2cvt_req_ready] => :arb2spt_req_ready
  port [:u_cvt, :mcif2noc_axi_ar_araddr] => :mcif2noc_axi_ar_araddr
  port [:u_cvt, :mcif2noc_axi_ar_arid] => :u_cvt_mcif2noc_axi_ar_arid
  port [:u_cvt, :mcif2noc_axi_ar_arlen] => :u_cvt_mcif2noc_axi_ar_arlen
  port [:u_cvt, :mcif2noc_axi_ar_arvalid] => :mcif2noc_axi_ar_arvalid
  port :mcif2noc_axi_ar_arready => [:u_cvt, :mcif2noc_axi_ar_arready]

  behavior do
    u_bpt0_tieoff_axid <= lit(8, width: 4)
    u_bpt0_tieoff_lat_fifo_depth <= lit(0, width: 9)
    u_bpt1_tieoff_axid <= lit(9, width: 4)
    u_bpt1_tieoff_lat_fifo_depth <= lit(0, width: 9)
    u_bpt2_tieoff_axid <= lit(1, width: 4)
    u_bpt2_tieoff_lat_fifo_depth <= lit(8, width: 9)
    u_bpt3_tieoff_axid <= lit(5, width: 4)
    u_bpt3_tieoff_lat_fifo_depth <= lit(16, width: 9)
    u_bpt4_tieoff_axid <= lit(6, width: 4)
    u_bpt4_tieoff_lat_fifo_depth <= lit(16, width: 9)
    u_bpt5_tieoff_axid <= lit(2, width: 4)
    u_bpt5_tieoff_lat_fifo_depth <= lit(8, width: 9)
    u_bpt6_tieoff_axid <= lit(3, width: 4)
    u_bpt6_tieoff_lat_fifo_depth <= lit(8, width: 9)
    mcif2noc_axi_ar_arid <= u_cvt_mcif2noc_axi_ar_arid
    mcif2noc_axi_ar_arlen <= u_cvt_mcif2noc_axi_ar_arlen
  end
end
