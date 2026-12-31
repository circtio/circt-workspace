# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_rdma.v:2 (fixed configuration)
class NvNvdlaCdpRdma < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_CDP_rdma"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :cdp2mcif_rd_cdt_lat_fifo_pop
  output :cdp2mcif_rd_req_valid
  input :cdp2mcif_rd_req_ready
  output :cdp2mcif_rd_req_pd, width: 47
  output :cdp_rdma2csb_resp_valid
  output :cdp_rdma2csb_resp_pd, width: 34
  output :cdp_rdma2dp_valid
  input :cdp_rdma2dp_ready
  output :cdp_rdma2dp_pd, width: 33
  input :csb2cdp_rdma_req_pvld
  output :csb2cdp_rdma_req_prdy
  input :csb2cdp_rdma_req_pd, width: 63
  input :mcif2cdp_rd_rsp_valid
  output :mcif2cdp_rd_rsp_ready
  input :mcif2cdp_rd_rsp_pd, width: 65
  input :pwrbus_ram_pd, width: 32
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :tmc2slcg_disable_clock_gating

  wire :cq_rd_pd, width: 7
  wire :cq_rd_prdy
  wire :cq_rd_pvld
  wire :cq_wr_pd, width: 7
  wire :cq_wr_prdy
  wire :cq_wr_pvld
  wire :dp2reg_d0_perf_read_stall, width: 32
  wire :dp2reg_d1_perf_read_stall, width: 32
  wire :dp2reg_done
  wire :eg2ig_done
  wire :nvdla_op_gated_clk
  wire :reg2dp_channel, width: 13
  wire :reg2dp_cya, width: 32
  wire :reg2dp_dma_en
  wire :reg2dp_height, width: 13
  wire :reg2dp_input_data, width: 2
  wire :reg2dp_op_en
  wire :reg2dp_src_base_addr_high, width: 32
  wire :reg2dp_src_base_addr_low, width: 32
  wire :reg2dp_src_line_stride, width: 32
  wire :reg2dp_src_ram_type
  wire :reg2dp_src_surface_stride, width: 32
  wire :reg2dp_width, width: 13
  wire :slcg_op_en
  wire :u_ig_cq_wr_pd, width: 7
  wire :u_ig_dp2reg_d0_perf_read_stall, width: 32
  wire :u_ig_dp2reg_d1_perf_read_stall, width: 32
  wire :u_cq_cq_rd_pd, width: 7
  wire :u_eg_reg2dp_channel, width: 5
  wire :u_reg_cdp_rdma2csb_resp_pd, width: 34
  wire :u_reg_reg2dp_channel, width: 13
  wire :u_reg_reg2dp_cya, width: 32
  wire :u_reg_reg2dp_height, width: 13
  wire :u_reg_reg2dp_input_data, width: 2
  wire :u_reg_reg2dp_src_base_addr_high, width: 32
  wire :u_reg_reg2dp_src_base_addr_low, width: 32
  wire :u_reg_reg2dp_src_line_stride, width: 32
  wire :u_reg_reg2dp_src_surface_stride, width: 32
  wire :u_reg_reg2dp_width, width: 13

  instance :u_slcg, NvNvdlaCdpSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg, :nvdla_core_rstn]
  port :slcg_op_en => [:u_slcg, :slcg_en_src]
  port :tmc2slcg_disable_clock_gating => [:u_slcg, :tmc2slcg_disable_clock_gating]
  port [:u_slcg, :nvdla_core_gated_clk] => :nvdla_op_gated_clk

  instance :u_ig, NvNvdlaCdpRdmaIg
  port :nvdla_op_gated_clk => [:u_ig, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ig, :nvdla_core_rstn]
  port :cdp2mcif_rd_req_ready => [:u_ig, :cdp2mcif_rd_req_ready]
  port :cq_wr_prdy => [:u_ig, :cq_wr_prdy]
  port :eg2ig_done => [:u_ig, :eg2ig_done]
  port :reg2dp_channel => [:u_ig, :reg2dp_channel]
  port :reg2dp_dma_en => [:u_ig, :reg2dp_dma_en]
  port :reg2dp_height => [:u_ig, :reg2dp_height]
  port :reg2dp_input_data => [:u_ig, :reg2dp_input_data]
  port :reg2dp_op_en => [:u_ig, :reg2dp_op_en]
  port :reg2dp_src_base_addr_high => [:u_ig, :reg2dp_src_base_addr_high]
  port :reg2dp_src_base_addr_low => [:u_ig, :reg2dp_src_base_addr_low]
  port :reg2dp_src_line_stride => [:u_ig, :reg2dp_src_line_stride]
  port :reg2dp_src_ram_type => [:u_ig, :reg2dp_src_ram_type]
  port :reg2dp_src_surface_stride => [:u_ig, :reg2dp_src_surface_stride]
  port :reg2dp_width => [:u_ig, :reg2dp_width]
  port [:u_ig, :cdp2mcif_rd_req_pd] => :cdp2mcif_rd_req_pd
  port [:u_ig, :cdp2mcif_rd_req_valid] => :cdp2mcif_rd_req_valid
  port [:u_ig, :cq_wr_pd] => :u_ig_cq_wr_pd
  port [:u_ig, :cq_wr_pvld] => :cq_wr_pvld
  port [:u_ig, :dp2reg_d0_perf_read_stall] => :u_ig_dp2reg_d0_perf_read_stall
  port [:u_ig, :dp2reg_d1_perf_read_stall] => :u_ig_dp2reg_d1_perf_read_stall

  instance :u_cq, NvNvdlaCdpRdmaCq
  port :nvdla_op_gated_clk => [:u_cq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cq, :nvdla_core_rstn]
  port [:u_cq, :cq_wr_prdy] => :cq_wr_prdy
  port :cq_wr_pvld => [:u_cq, :cq_wr_pvld]
  port :cq_wr_pd => [:u_cq, :cq_wr_pd]
  port :cq_rd_prdy => [:u_cq, :cq_rd_prdy]
  port [:u_cq, :cq_rd_pvld] => :cq_rd_pvld
  port [:u_cq, :cq_rd_pd] => :u_cq_cq_rd_pd
  port :pwrbus_ram_pd => [:u_cq, :pwrbus_ram_pd]

  instance :u_eg, NvNvdlaCdpRdmaEg
  port :nvdla_op_gated_clk => [:u_eg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_eg, :nvdla_core_rstn]
  port :cdp_rdma2dp_ready => [:u_eg, :cdp_rdma2dp_ready]
  port :cq_rd_pd => [:u_eg, :cq_rd_pd]
  port :cq_rd_pvld => [:u_eg, :cq_rd_pvld]
  port :mcif2cdp_rd_rsp_pd => [:u_eg, :mcif2cdp_rd_rsp_pd]
  port :mcif2cdp_rd_rsp_valid => [:u_eg, :mcif2cdp_rd_rsp_valid]
  port :pwrbus_ram_pd => [:u_eg, :pwrbus_ram_pd]
  port :u_eg_reg2dp_channel => [:u_eg, :reg2dp_channel]
  port :reg2dp_input_data => [:u_eg, :reg2dp_input_data]
  port :reg2dp_src_ram_type => [:u_eg, :reg2dp_src_ram_type]
  port [:u_eg, :cdp2mcif_rd_cdt_lat_fifo_pop] => :cdp2mcif_rd_cdt_lat_fifo_pop
  port [:u_eg, :cdp_rdma2dp_pd] => :cdp_rdma2dp_pd
  port [:u_eg, :cdp_rdma2dp_valid] => :cdp_rdma2dp_valid
  port [:u_eg, :cq_rd_prdy] => :cq_rd_prdy
  port [:u_eg, :dp2reg_done] => :dp2reg_done
  port [:u_eg, :eg2ig_done] => :eg2ig_done
  port [:u_eg, :mcif2cdp_rd_rsp_ready] => :mcif2cdp_rd_rsp_ready

  instance :u_reg, NvNvdlaCdpRdmaReg
  port :nvdla_core_clk => [:u_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_reg, :nvdla_core_rstn]
  port :csb2cdp_rdma_req_pd => [:u_reg, :csb2cdp_rdma_req_pd]
  port :csb2cdp_rdma_req_pvld => [:u_reg, :csb2cdp_rdma_req_pvld]
  port :dp2reg_d0_perf_read_stall => [:u_reg, :dp2reg_d0_perf_read_stall]
  port :dp2reg_d1_perf_read_stall => [:u_reg, :dp2reg_d1_perf_read_stall]
  port :dp2reg_done => [:u_reg, :dp2reg_done]
  port [:u_reg, :cdp_rdma2csb_resp_pd] => :u_reg_cdp_rdma2csb_resp_pd
  port [:u_reg, :cdp_rdma2csb_resp_valid] => :cdp_rdma2csb_resp_valid
  port [:u_reg, :csb2cdp_rdma_req_prdy] => :csb2cdp_rdma_req_prdy
  port [:u_reg, :reg2dp_channel] => :u_reg_reg2dp_channel
  port [:u_reg, :reg2dp_cya] => :u_reg_reg2dp_cya
  port [:u_reg, :reg2dp_dma_en] => :reg2dp_dma_en
  port [:u_reg, :reg2dp_height] => :u_reg_reg2dp_height
  port [:u_reg, :reg2dp_input_data] => :u_reg_reg2dp_input_data
  port [:u_reg, :reg2dp_op_en] => :reg2dp_op_en
  port [:u_reg, :reg2dp_src_base_addr_high] => :u_reg_reg2dp_src_base_addr_high
  port [:u_reg, :reg2dp_src_base_addr_low] => :u_reg_reg2dp_src_base_addr_low
  port [:u_reg, :reg2dp_src_line_stride] => :u_reg_reg2dp_src_line_stride
  port [:u_reg, :reg2dp_src_ram_type] => :reg2dp_src_ram_type
  port [:u_reg, :reg2dp_src_surface_stride] => :u_reg_reg2dp_src_surface_stride
  port [:u_reg, :reg2dp_width] => :u_reg_reg2dp_width
  port [:u_reg, :slcg_op_en] => :slcg_op_en

  behavior do
    cq_wr_pd <= u_ig_cq_wr_pd
    dp2reg_d0_perf_read_stall <= u_ig_dp2reg_d0_perf_read_stall
    dp2reg_d1_perf_read_stall <= u_ig_dp2reg_d1_perf_read_stall
    cq_rd_pd <= u_cq_cq_rd_pd
    u_eg_reg2dp_channel <= reg2dp_channel[4..0]
    cdp_rdma2csb_resp_pd <= u_reg_cdp_rdma2csb_resp_pd
    reg2dp_channel <= u_reg_reg2dp_channel
    reg2dp_cya <= u_reg_reg2dp_cya
    reg2dp_height <= u_reg_reg2dp_height
    reg2dp_input_data <= u_reg_reg2dp_input_data
    reg2dp_src_base_addr_high <= u_reg_reg2dp_src_base_addr_high
    reg2dp_src_base_addr_low <= u_reg_reg2dp_src_base_addr_low
    reg2dp_src_line_stride <= u_reg_reg2dp_src_line_stride
    reg2dp_src_surface_stride <= u_reg_reg2dp_src_surface_stride
    reg2dp_width <= u_reg_reg2dp_width
  end
end
