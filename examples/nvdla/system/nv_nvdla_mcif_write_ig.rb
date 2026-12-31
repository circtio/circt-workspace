# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_ig.v:2 (fixed configuration)
class NvNvdlaMcifWriteIg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_ig"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_wr_os_cnt, width: 8
  input :reg2dp_wr_weight_sdp, width: 8
  input :reg2dp_wr_weight_pdp, width: 8
  input :reg2dp_wr_weight_cdp, width: 8
  input :sdp2mcif_wr_req_pd, width: 66
  input :sdp2mcif_wr_req_valid
  output :sdp2mcif_wr_req_ready
  input :pdp2mcif_wr_req_pd, width: 66
  input :pdp2mcif_wr_req_valid
  output :pdp2mcif_wr_req_ready
  input :cdp2mcif_wr_req_pd, width: 66
  input :cdp2mcif_wr_req_valid
  output :cdp2mcif_wr_req_ready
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
  output :cq_wr_pvld
  input :cq_wr_prdy
  output :cq_wr_pd, width: 3
  output :cq_wr_thread_id, width: 3
  input :eg2ig_axi_len, width: 2
  input :eg2ig_axi_vld

  wire :arb2spt_cmd_ready
  wire :arb2spt_cmd_valid
  wire :arb2spt_cmd_pd, width: 45
  wire :arb2spt_dat_ready
  wire :arb2spt_dat_valid
  wire :arb2spt_dat_pd, width: 65
  wire :bpt2arb_cmd0_valid
  wire :bpt2arb_cmd0_ready
  wire :bpt2arb_cmd0_pd, width: 45
  wire :bpt2arb_dat0_valid
  wire :bpt2arb_dat0_ready
  wire :bpt2arb_dat0_pd, width: 65
  wire :bpt2arb_cmd1_valid
  wire :bpt2arb_cmd1_ready
  wire :bpt2arb_cmd1_pd, width: 45
  wire :bpt2arb_dat1_valid
  wire :bpt2arb_dat1_ready
  wire :bpt2arb_dat1_pd, width: 65
  wire :bpt2arb_cmd2_valid
  wire :bpt2arb_cmd2_ready
  wire :bpt2arb_cmd2_pd, width: 45
  wire :bpt2arb_dat2_valid
  wire :bpt2arb_dat2_ready
  wire :bpt2arb_dat2_pd, width: 65
  wire :u_bpt0_axid, width: 4
  wire :u_bpt1_axid, width: 4
  wire :u_bpt2_axid, width: 4
  wire :u_cvt_cq_wr_pd, width: 3
  wire :u_cvt_cq_wr_thread_id, width: 3
  wire :u_cvt_mcif2noc_axi_aw_awid, width: 8
  wire :u_cvt_mcif2noc_axi_aw_awlen, width: 4

  instance :u_bpt0, NvNvdlaMcifWriteIgBpt
  port :nvdla_core_clk => [:u_bpt0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bpt0, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_bpt0, :pwrbus_ram_pd]
  port :sdp2mcif_wr_req_valid => [:u_bpt0, :dma2bpt_req_valid]
  port [:u_bpt0, :dma2bpt_req_ready] => :sdp2mcif_wr_req_ready
  port :sdp2mcif_wr_req_pd => [:u_bpt0, :dma2bpt_req_pd]
  port [:u_bpt0, :bpt2arb_cmd_valid] => :bpt2arb_cmd0_valid
  port :bpt2arb_cmd0_ready => [:u_bpt0, :bpt2arb_cmd_ready]
  port [:u_bpt0, :bpt2arb_cmd_pd] => :bpt2arb_cmd0_pd
  port [:u_bpt0, :bpt2arb_dat_valid] => :bpt2arb_dat0_valid
  port :bpt2arb_dat0_ready => [:u_bpt0, :bpt2arb_dat_ready]
  port [:u_bpt0, :bpt2arb_dat_pd] => :bpt2arb_dat0_pd
  port :u_bpt0_axid => [:u_bpt0, :axid]

  instance :u_bpt1, NvNvdlaMcifWriteIgBpt
  port :nvdla_core_clk => [:u_bpt1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bpt1, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_bpt1, :pwrbus_ram_pd]
  port :pdp2mcif_wr_req_valid => [:u_bpt1, :dma2bpt_req_valid]
  port [:u_bpt1, :dma2bpt_req_ready] => :pdp2mcif_wr_req_ready
  port :pdp2mcif_wr_req_pd => [:u_bpt1, :dma2bpt_req_pd]
  port [:u_bpt1, :bpt2arb_cmd_valid] => :bpt2arb_cmd1_valid
  port :bpt2arb_cmd1_ready => [:u_bpt1, :bpt2arb_cmd_ready]
  port [:u_bpt1, :bpt2arb_cmd_pd] => :bpt2arb_cmd1_pd
  port [:u_bpt1, :bpt2arb_dat_valid] => :bpt2arb_dat1_valid
  port :bpt2arb_dat1_ready => [:u_bpt1, :bpt2arb_dat_ready]
  port [:u_bpt1, :bpt2arb_dat_pd] => :bpt2arb_dat1_pd
  port :u_bpt1_axid => [:u_bpt1, :axid]

  instance :u_bpt2, NvNvdlaMcifWriteIgBpt
  port :nvdla_core_clk => [:u_bpt2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_bpt2, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_bpt2, :pwrbus_ram_pd]
  port :cdp2mcif_wr_req_valid => [:u_bpt2, :dma2bpt_req_valid]
  port [:u_bpt2, :dma2bpt_req_ready] => :cdp2mcif_wr_req_ready
  port :cdp2mcif_wr_req_pd => [:u_bpt2, :dma2bpt_req_pd]
  port [:u_bpt2, :bpt2arb_cmd_valid] => :bpt2arb_cmd2_valid
  port :bpt2arb_cmd2_ready => [:u_bpt2, :bpt2arb_cmd_ready]
  port [:u_bpt2, :bpt2arb_cmd_pd] => :bpt2arb_cmd2_pd
  port [:u_bpt2, :bpt2arb_dat_valid] => :bpt2arb_dat2_valid
  port :bpt2arb_dat2_ready => [:u_bpt2, :bpt2arb_dat_ready]
  port [:u_bpt2, :bpt2arb_dat_pd] => :bpt2arb_dat2_pd
  port :u_bpt2_axid => [:u_bpt2, :axid]

  instance :u_arb, NvNvdlaMcifWriteIgArb
  port :nvdla_core_clk => [:u_arb, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_arb, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_arb, :pwrbus_ram_pd]
  port [:u_arb, :arb2spt_cmd_pd] => :arb2spt_cmd_pd
  port [:u_arb, :arb2spt_cmd_valid] => :arb2spt_cmd_valid
  port :arb2spt_cmd_ready => [:u_arb, :arb2spt_cmd_ready]
  port [:u_arb, :arb2spt_dat_pd] => :arb2spt_dat_pd
  port [:u_arb, :arb2spt_dat_valid] => :arb2spt_dat_valid
  port :arb2spt_dat_ready => [:u_arb, :arb2spt_dat_ready]
  port :bpt2arb_cmd0_pd => [:u_arb, :bpt2arb_cmd0_pd]
  port :bpt2arb_cmd0_valid => [:u_arb, :bpt2arb_cmd0_valid]
  port [:u_arb, :bpt2arb_cmd0_ready] => :bpt2arb_cmd0_ready
  port :bpt2arb_dat0_pd => [:u_arb, :bpt2arb_dat0_pd]
  port :bpt2arb_dat0_valid => [:u_arb, :bpt2arb_dat0_valid]
  port [:u_arb, :bpt2arb_dat0_ready] => :bpt2arb_dat0_ready
  port :reg2dp_wr_weight_sdp => [:u_arb, :reg2dp_wr_weight0]
  port :bpt2arb_cmd1_pd => [:u_arb, :bpt2arb_cmd1_pd]
  port :bpt2arb_cmd1_valid => [:u_arb, :bpt2arb_cmd1_valid]
  port [:u_arb, :bpt2arb_cmd1_ready] => :bpt2arb_cmd1_ready
  port :bpt2arb_dat1_pd => [:u_arb, :bpt2arb_dat1_pd]
  port :bpt2arb_dat1_valid => [:u_arb, :bpt2arb_dat1_valid]
  port [:u_arb, :bpt2arb_dat1_ready] => :bpt2arb_dat1_ready
  port :reg2dp_wr_weight_pdp => [:u_arb, :reg2dp_wr_weight1]
  port :bpt2arb_cmd2_pd => [:u_arb, :bpt2arb_cmd2_pd]
  port :bpt2arb_cmd2_valid => [:u_arb, :bpt2arb_cmd2_valid]
  port [:u_arb, :bpt2arb_cmd2_ready] => :bpt2arb_cmd2_ready
  port :bpt2arb_dat2_pd => [:u_arb, :bpt2arb_dat2_pd]
  port :bpt2arb_dat2_valid => [:u_arb, :bpt2arb_dat2_valid]
  port [:u_arb, :bpt2arb_dat2_ready] => :bpt2arb_dat2_ready
  port :reg2dp_wr_weight_cdp => [:u_arb, :reg2dp_wr_weight2]

  instance :u_cvt, NvNvdlaMcifWriteIgCvt
  port :nvdla_core_clk => [:u_cvt, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cvt, :nvdla_core_rstn]
  port :reg2dp_wr_os_cnt => [:u_cvt, :reg2dp_wr_os_cnt]
  port [:u_cvt, :cq_wr_pd] => :u_cvt_cq_wr_pd
  port [:u_cvt, :cq_wr_pvld] => :cq_wr_pvld
  port :cq_wr_prdy => [:u_cvt, :cq_wr_prdy]
  port [:u_cvt, :cq_wr_thread_id] => :u_cvt_cq_wr_thread_id
  port :eg2ig_axi_len => [:u_cvt, :eg2ig_axi_len]
  port :eg2ig_axi_vld => [:u_cvt, :eg2ig_axi_vld]
  port :arb2spt_cmd_pd => [:u_cvt, :spt2cvt_cmd_pd]
  port :arb2spt_cmd_valid => [:u_cvt, :spt2cvt_cmd_valid]
  port [:u_cvt, :spt2cvt_cmd_ready] => :arb2spt_cmd_ready
  port :arb2spt_dat_pd => [:u_cvt, :spt2cvt_dat_pd]
  port :arb2spt_dat_valid => [:u_cvt, :spt2cvt_dat_valid]
  port [:u_cvt, :spt2cvt_dat_ready] => :arb2spt_dat_ready
  port [:u_cvt, :mcif2noc_axi_aw_awaddr] => :mcif2noc_axi_aw_awaddr
  port [:u_cvt, :mcif2noc_axi_aw_awid] => :u_cvt_mcif2noc_axi_aw_awid
  port [:u_cvt, :mcif2noc_axi_aw_awlen] => :u_cvt_mcif2noc_axi_aw_awlen
  port [:u_cvt, :mcif2noc_axi_aw_awvalid] => :mcif2noc_axi_aw_awvalid
  port :mcif2noc_axi_aw_awready => [:u_cvt, :mcif2noc_axi_aw_awready]
  port [:u_cvt, :mcif2noc_axi_w_wdata] => :mcif2noc_axi_w_wdata
  port [:u_cvt, :mcif2noc_axi_w_wlast] => :mcif2noc_axi_w_wlast
  port [:u_cvt, :mcif2noc_axi_w_wstrb] => :mcif2noc_axi_w_wstrb
  port [:u_cvt, :mcif2noc_axi_w_wvalid] => :mcif2noc_axi_w_wvalid
  port :mcif2noc_axi_w_wready => [:u_cvt, :mcif2noc_axi_w_wready]

  behavior do
    u_bpt0_axid <= lit(1, width: 4)
    u_bpt1_axid <= lit(2, width: 4)
    u_bpt2_axid <= lit(3, width: 4)
    cq_wr_pd <= u_cvt_cq_wr_pd
    cq_wr_thread_id <= u_cvt_cq_wr_thread_id
    mcif2noc_axi_aw_awid <= u_cvt_mcif2noc_axi_aw_awid
    mcif2noc_axi_aw_awlen <= u_cvt_mcif2noc_axi_aw_awlen
  end
end
