# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_write.v:2 (fixed configuration)
class NvNvdlaMcifWrite < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_MCIF_write"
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
  output :mcif2sdp_wr_rsp_complete
  input :pdp2mcif_wr_req_pd, width: 66
  input :pdp2mcif_wr_req_valid
  output :pdp2mcif_wr_req_ready
  output :mcif2pdp_wr_rsp_complete
  input :cdp2mcif_wr_req_pd, width: 66
  input :cdp2mcif_wr_req_valid
  output :cdp2mcif_wr_req_ready
  output :mcif2cdp_wr_rsp_complete
  input :noc2mcif_axi_b_bid, width: 8
  input :noc2mcif_axi_b_bvalid
  output :noc2mcif_axi_b_bready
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

  wire :eg2ig_axi_vld
  wire :eg2ig_axi_len, width: 2
  wire :cq_wr_thread_id, width: 3
  wire :cq_wr_pd, width: 3
  wire :cq_wr_prdy
  wire :cq_wr_pvld
  wire :cq_rd0_pd, width: 3
  wire :cq_rd0_pvld
  wire :cq_rd0_prdy
  wire :cq_rd1_pd, width: 3
  wire :cq_rd1_pvld
  wire :cq_rd1_prdy
  wire :cq_rd2_pd, width: 3
  wire :cq_rd2_pvld
  wire :cq_rd2_prdy
  wire :cq_rd3_pd, width: 3
  wire :cq_rd3_pvld
  wire :cq_rd3_prdy
  wire :cq_rd4_pd, width: 3
  wire :cq_rd4_pvld
  wire :cq_rd4_prdy
  wire :u_ig_mcif2noc_axi_aw_awid, width: 8
  wire :u_ig_mcif2noc_axi_aw_awlen, width: 4
  wire :u_ig_cq_wr_pd, width: 3
  wire :u_ig_cq_wr_thread_id, width: 3
  wire :u_eg_eg2ig_axi_len, width: 2

  instance :u_ig, NvNvdlaMcifWriteIg
  port :nvdla_core_clk => [:u_ig, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ig, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_ig, :pwrbus_ram_pd]
  port :reg2dp_wr_os_cnt => [:u_ig, :reg2dp_wr_os_cnt]
  port :reg2dp_wr_weight_sdp => [:u_ig, :reg2dp_wr_weight_sdp]
  port :reg2dp_wr_weight_pdp => [:u_ig, :reg2dp_wr_weight_pdp]
  port :reg2dp_wr_weight_cdp => [:u_ig, :reg2dp_wr_weight_cdp]
  port :sdp2mcif_wr_req_pd => [:u_ig, :sdp2mcif_wr_req_pd]
  port :sdp2mcif_wr_req_valid => [:u_ig, :sdp2mcif_wr_req_valid]
  port [:u_ig, :sdp2mcif_wr_req_ready] => :sdp2mcif_wr_req_ready
  port :pdp2mcif_wr_req_pd => [:u_ig, :pdp2mcif_wr_req_pd]
  port :pdp2mcif_wr_req_valid => [:u_ig, :pdp2mcif_wr_req_valid]
  port [:u_ig, :pdp2mcif_wr_req_ready] => :pdp2mcif_wr_req_ready
  port :cdp2mcif_wr_req_pd => [:u_ig, :cdp2mcif_wr_req_pd]
  port :cdp2mcif_wr_req_valid => [:u_ig, :cdp2mcif_wr_req_valid]
  port [:u_ig, :cdp2mcif_wr_req_ready] => :cdp2mcif_wr_req_ready
  port [:u_ig, :mcif2noc_axi_aw_awvalid] => :mcif2noc_axi_aw_awvalid
  port :mcif2noc_axi_aw_awready => [:u_ig, :mcif2noc_axi_aw_awready]
  port [:u_ig, :mcif2noc_axi_aw_awid] => :u_ig_mcif2noc_axi_aw_awid
  port [:u_ig, :mcif2noc_axi_aw_awlen] => :u_ig_mcif2noc_axi_aw_awlen
  port [:u_ig, :mcif2noc_axi_aw_awaddr] => :mcif2noc_axi_aw_awaddr
  port [:u_ig, :mcif2noc_axi_w_wvalid] => :mcif2noc_axi_w_wvalid
  port :mcif2noc_axi_w_wready => [:u_ig, :mcif2noc_axi_w_wready]
  port [:u_ig, :mcif2noc_axi_w_wdata] => :mcif2noc_axi_w_wdata
  port [:u_ig, :mcif2noc_axi_w_wstrb] => :mcif2noc_axi_w_wstrb
  port [:u_ig, :mcif2noc_axi_w_wlast] => :mcif2noc_axi_w_wlast
  port [:u_ig, :cq_wr_pvld] => :cq_wr_pvld
  port :cq_wr_prdy => [:u_ig, :cq_wr_prdy]
  port [:u_ig, :cq_wr_pd] => :u_ig_cq_wr_pd
  port [:u_ig, :cq_wr_thread_id] => :u_ig_cq_wr_thread_id
  port :eg2ig_axi_len => [:u_ig, :eg2ig_axi_len]
  port :eg2ig_axi_vld => [:u_ig, :eg2ig_axi_vld]

  instance :u_cq, NvNvdlaMcifWriteCq
  port :nvdla_core_clk => [:u_cq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cq, :nvdla_core_rstn]
  port [:u_cq, :cq_wr_prdy] => :cq_wr_prdy
  port :cq_wr_pvld => [:u_cq, :cq_wr_pvld]
  port :cq_wr_thread_id => [:u_cq, :cq_wr_thread_id]
  port :cq_wr_pd => [:u_cq, :cq_wr_pd]
  port :cq_rd0_prdy => [:u_cq, :cq_rd0_prdy]
  port [:u_cq, :cq_rd0_pvld] => :cq_rd0_pvld
  port [:u_cq, :cq_rd0_pd] => :cq_rd0_pd
  port :cq_rd1_prdy => [:u_cq, :cq_rd1_prdy]
  port [:u_cq, :cq_rd1_pvld] => :cq_rd1_pvld
  port [:u_cq, :cq_rd1_pd] => :cq_rd1_pd
  port :cq_rd2_prdy => [:u_cq, :cq_rd2_prdy]
  port [:u_cq, :cq_rd2_pvld] => :cq_rd2_pvld
  port [:u_cq, :cq_rd2_pd] => :cq_rd2_pd
  port :cq_rd3_prdy => [:u_cq, :cq_rd3_prdy]
  port [:u_cq, :cq_rd3_pvld] => :cq_rd3_pvld
  port [:u_cq, :cq_rd3_pd] => :cq_rd3_pd
  port :cq_rd4_prdy => [:u_cq, :cq_rd4_prdy]
  port [:u_cq, :cq_rd4_pvld] => :cq_rd4_pvld
  port [:u_cq, :cq_rd4_pd] => :cq_rd4_pd
  port :pwrbus_ram_pd => [:u_cq, :pwrbus_ram_pd]

  instance :u_eg, NvNvdlaMcifWriteEg
  port :nvdla_core_clk => [:u_eg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_eg, :nvdla_core_rstn]
  port :cq_rd0_pvld => [:u_eg, :cq_rd0_pvld]
  port :cq_rd0_pd => [:u_eg, :cq_rd0_pd]
  port [:u_eg, :cq_rd0_prdy] => :cq_rd0_prdy
  port :cq_rd1_pvld => [:u_eg, :cq_rd1_pvld]
  port :cq_rd1_pd => [:u_eg, :cq_rd1_pd]
  port [:u_eg, :cq_rd1_prdy] => :cq_rd1_prdy
  port :cq_rd2_pvld => [:u_eg, :cq_rd2_pvld]
  port :cq_rd2_pd => [:u_eg, :cq_rd2_pd]
  port [:u_eg, :cq_rd2_prdy] => :cq_rd2_prdy
  port :cq_rd3_pvld => [:u_eg, :cq_rd3_pvld]
  port :cq_rd3_pd => [:u_eg, :cq_rd3_pd]
  port [:u_eg, :cq_rd3_prdy] => :cq_rd3_prdy
  port :cq_rd4_pvld => [:u_eg, :cq_rd4_pvld]
  port :cq_rd4_pd => [:u_eg, :cq_rd4_pd]
  port [:u_eg, :cq_rd4_prdy] => :cq_rd4_prdy
  port [:u_eg, :mcif2sdp_wr_rsp_complete] => :mcif2sdp_wr_rsp_complete
  port [:u_eg, :mcif2pdp_wr_rsp_complete] => :mcif2pdp_wr_rsp_complete
  port [:u_eg, :mcif2cdp_wr_rsp_complete] => :mcif2cdp_wr_rsp_complete
  port [:u_eg, :eg2ig_axi_len] => :u_eg_eg2ig_axi_len
  port [:u_eg, :eg2ig_axi_vld] => :eg2ig_axi_vld
  port :noc2mcif_axi_b_bid => [:u_eg, :noc2mcif_axi_b_bid]
  port :noc2mcif_axi_b_bvalid => [:u_eg, :noc2mcif_axi_b_bvalid]
  port [:u_eg, :noc2mcif_axi_b_bready] => :noc2mcif_axi_b_bready

  behavior do
    mcif2noc_axi_aw_awid <= u_ig_mcif2noc_axi_aw_awid
    mcif2noc_axi_aw_awlen <= u_ig_mcif2noc_axi_aw_awlen
    cq_wr_pd <= u_ig_cq_wr_pd
    cq_wr_thread_id <= u_ig_cq_wr_thread_id
    eg2ig_axi_len <= u_eg_eg2ig_axi_len
  end
end
