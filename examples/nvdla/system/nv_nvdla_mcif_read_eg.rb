# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_READ_eg.v:2 (fixed configuration)
class NvNvdlaMcifReadEg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_MCIF_READ_eg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  output :eg2ig_axi_vld
  output :mcif2cdma_dat_rd_rsp_pd, width: 65
  output :mcif2cdma_dat_rd_rsp_valid
  input :mcif2cdma_dat_rd_rsp_ready
  output :mcif2cdma_wt_rd_rsp_pd, width: 65
  output :mcif2cdma_wt_rd_rsp_valid
  input :mcif2cdma_wt_rd_rsp_ready
  output :mcif2sdp_rd_rsp_pd, width: 65
  output :mcif2sdp_rd_rsp_valid
  input :mcif2sdp_rd_rsp_ready
  output :mcif2sdp_b_rd_rsp_pd, width: 65
  output :mcif2sdp_b_rd_rsp_valid
  input :mcif2sdp_b_rd_rsp_ready
  output :mcif2sdp_n_rd_rsp_pd, width: 65
  output :mcif2sdp_n_rd_rsp_valid
  input :mcif2sdp_n_rd_rsp_ready
  output :mcif2pdp_rd_rsp_pd, width: 65
  output :mcif2pdp_rd_rsp_valid
  input :mcif2pdp_rd_rsp_ready
  output :mcif2cdp_rd_rsp_pd, width: 65
  output :mcif2cdp_rd_rsp_valid
  input :mcif2cdp_rd_rsp_ready
  input :noc2mcif_axi_r_rdata, width: 64
  input :noc2mcif_axi_r_rid, width: 8
  input :noc2mcif_axi_r_rlast
  input :noc2mcif_axi_r_rvalid
  output :noc2mcif_axi_r_rready

  wire :noc2mcif_axi_r_pd, width: 68
  wire :ipipe_axi_axid, width: 4
  wire :ipipe_axi_data, width: 64
  wire :ipipe_axi_pd, width: 68
  wire :ipipe_axi_rdy
  wire :ipipe_axi_vld
  wire :rq0_rd_pd, width: 64
  wire :rq0_rd_prdy
  wire :rq0_rd_pvld
  wire :rq0_wr_pd, width: 64
  wire :rq0_wr_prdy
  wire :rq0_wr_pvld
  wire :rq1_rd_pd, width: 64
  wire :rq1_rd_prdy
  wire :rq1_rd_pvld
  wire :rq1_wr_pd, width: 64
  wire :rq1_wr_prdy
  wire :rq1_wr_pvld
  wire :rq2_rd_pd, width: 64
  wire :rq2_rd_prdy
  wire :rq2_rd_pvld
  wire :rq2_wr_pd, width: 64
  wire :rq2_wr_prdy
  wire :rq2_wr_pvld
  wire :rq3_rd_pd, width: 64
  wire :rq3_rd_prdy
  wire :rq3_rd_pvld
  wire :rq3_wr_pd, width: 64
  wire :rq3_wr_prdy
  wire :rq3_wr_pvld
  wire :rq4_rd_pd, width: 64
  wire :rq4_rd_prdy
  wire :rq4_rd_pvld
  wire :rq4_wr_pd, width: 64
  wire :rq4_wr_prdy
  wire :rq4_wr_pvld
  wire :rq5_rd_pd, width: 64
  wire :rq5_rd_prdy
  wire :rq5_rd_pvld
  wire :rq5_wr_pd, width: 64
  wire :rq5_wr_prdy
  wire :rq5_wr_pvld
  wire :rq6_rd_pd, width: 64
  wire :rq6_rd_prdy
  wire :rq6_rd_pvld
  wire :rq6_wr_pd, width: 64
  wire :rq6_wr_prdy
  wire :rq6_wr_pvld
  wire :dma0_pd, width: 65
  wire :dma0_data, width: 64
  wire :dma0_mask
  wire :dma0_rdy
  wire :dma0_vld
  wire :dma1_pd, width: 65
  wire :dma1_data, width: 64
  wire :dma1_mask
  wire :dma1_rdy
  wire :dma1_vld
  wire :dma2_pd, width: 65
  wire :dma2_data, width: 64
  wire :dma2_mask
  wire :dma2_rdy
  wire :dma2_vld
  wire :dma3_pd, width: 65
  wire :dma3_data, width: 64
  wire :dma3_mask
  wire :dma3_rdy
  wire :dma3_vld
  wire :dma4_pd, width: 65
  wire :dma4_data, width: 64
  wire :dma4_mask
  wire :dma4_rdy
  wire :dma4_vld
  wire :dma5_pd, width: 65
  wire :dma5_data, width: 64
  wire :dma5_mask
  wire :dma5_rdy
  wire :dma5_vld
  wire :dma6_pd, width: 65
  wire :dma6_data, width: 64
  wire :dma6_mask
  wire :dma6_rdy
  wire :dma6_vld

  instance :pipe_pr, NvNvdlaMcifReadEgPipePr
  port :nvdla_core_clk => [:pipe_pr, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_pr, :nvdla_core_rstn]
  port :noc2mcif_axi_r_pd => [:pipe_pr, :noc2mcif_axi_r_pd]
  port :noc2mcif_axi_r_rvalid => [:pipe_pr, :noc2mcif_axi_r_rvalid]
  port [:pipe_pr, :noc2mcif_axi_r_rready] => :noc2mcif_axi_r_rready
  port [:pipe_pr, :ipipe_axi_pd] => :ipipe_axi_pd
  port [:pipe_pr, :ipipe_axi_vld] => :ipipe_axi_vld
  port :ipipe_axi_rdy => [:pipe_pr, :ipipe_axi_rdy]

  instance :lat_fifo0, NvNvdlaMcifReadEgLatFifo
  port :nvdla_core_clk => [:lat_fifo0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:lat_fifo0, :nvdla_core_rstn]
  port [:lat_fifo0, :rq_wr_prdy] => :rq0_wr_prdy
  port :rq0_wr_pvld => [:lat_fifo0, :rq_wr_pvld]
  port :rq0_wr_pd => [:lat_fifo0, :rq_wr_pd]
  port :rq0_rd_prdy => [:lat_fifo0, :rq_rd_prdy]
  port [:lat_fifo0, :rq_rd_pvld] => :rq0_rd_pvld
  port [:lat_fifo0, :rq_rd_pd] => :rq0_rd_pd
  port :pwrbus_ram_pd => [:lat_fifo0, :pwrbus_ram_pd]

  instance :lat_fifo1, NvNvdlaMcifReadEgLatFifo
  port :nvdla_core_clk => [:lat_fifo1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:lat_fifo1, :nvdla_core_rstn]
  port [:lat_fifo1, :rq_wr_prdy] => :rq1_wr_prdy
  port :rq1_wr_pvld => [:lat_fifo1, :rq_wr_pvld]
  port :rq1_wr_pd => [:lat_fifo1, :rq_wr_pd]
  port :rq1_rd_prdy => [:lat_fifo1, :rq_rd_prdy]
  port [:lat_fifo1, :rq_rd_pvld] => :rq1_rd_pvld
  port [:lat_fifo1, :rq_rd_pd] => :rq1_rd_pd
  port :pwrbus_ram_pd => [:lat_fifo1, :pwrbus_ram_pd]

  instance :lat_fifo2, NvNvdlaMcifReadEgLatFifo
  port :nvdla_core_clk => [:lat_fifo2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:lat_fifo2, :nvdla_core_rstn]
  port [:lat_fifo2, :rq_wr_prdy] => :rq2_wr_prdy
  port :rq2_wr_pvld => [:lat_fifo2, :rq_wr_pvld]
  port :rq2_wr_pd => [:lat_fifo2, :rq_wr_pd]
  port :rq2_rd_prdy => [:lat_fifo2, :rq_rd_prdy]
  port [:lat_fifo2, :rq_rd_pvld] => :rq2_rd_pvld
  port [:lat_fifo2, :rq_rd_pd] => :rq2_rd_pd
  port :pwrbus_ram_pd => [:lat_fifo2, :pwrbus_ram_pd]

  instance :lat_fifo3, NvNvdlaMcifReadEgLatFifo
  port :nvdla_core_clk => [:lat_fifo3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:lat_fifo3, :nvdla_core_rstn]
  port [:lat_fifo3, :rq_wr_prdy] => :rq3_wr_prdy
  port :rq3_wr_pvld => [:lat_fifo3, :rq_wr_pvld]
  port :rq3_wr_pd => [:lat_fifo3, :rq_wr_pd]
  port :rq3_rd_prdy => [:lat_fifo3, :rq_rd_prdy]
  port [:lat_fifo3, :rq_rd_pvld] => :rq3_rd_pvld
  port [:lat_fifo3, :rq_rd_pd] => :rq3_rd_pd
  port :pwrbus_ram_pd => [:lat_fifo3, :pwrbus_ram_pd]

  instance :lat_fifo4, NvNvdlaMcifReadEgLatFifo
  port :nvdla_core_clk => [:lat_fifo4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:lat_fifo4, :nvdla_core_rstn]
  port [:lat_fifo4, :rq_wr_prdy] => :rq4_wr_prdy
  port :rq4_wr_pvld => [:lat_fifo4, :rq_wr_pvld]
  port :rq4_wr_pd => [:lat_fifo4, :rq_wr_pd]
  port :rq4_rd_prdy => [:lat_fifo4, :rq_rd_prdy]
  port [:lat_fifo4, :rq_rd_pvld] => :rq4_rd_pvld
  port [:lat_fifo4, :rq_rd_pd] => :rq4_rd_pd
  port :pwrbus_ram_pd => [:lat_fifo4, :pwrbus_ram_pd]

  instance :lat_fifo5, NvNvdlaMcifReadEgLatFifo
  port :nvdla_core_clk => [:lat_fifo5, :nvdla_core_clk]
  port :nvdla_core_rstn => [:lat_fifo5, :nvdla_core_rstn]
  port [:lat_fifo5, :rq_wr_prdy] => :rq5_wr_prdy
  port :rq5_wr_pvld => [:lat_fifo5, :rq_wr_pvld]
  port :rq5_wr_pd => [:lat_fifo5, :rq_wr_pd]
  port :rq5_rd_prdy => [:lat_fifo5, :rq_rd_prdy]
  port [:lat_fifo5, :rq_rd_pvld] => :rq5_rd_pvld
  port [:lat_fifo5, :rq_rd_pd] => :rq5_rd_pd
  port :pwrbus_ram_pd => [:lat_fifo5, :pwrbus_ram_pd]

  instance :lat_fifo6, NvNvdlaMcifReadEgLatFifo
  port :nvdla_core_clk => [:lat_fifo6, :nvdla_core_clk]
  port :nvdla_core_rstn => [:lat_fifo6, :nvdla_core_rstn]
  port [:lat_fifo6, :rq_wr_prdy] => :rq6_wr_prdy
  port :rq6_wr_pvld => [:lat_fifo6, :rq_wr_pvld]
  port :rq6_wr_pd => [:lat_fifo6, :rq_wr_pd]
  port :rq6_rd_prdy => [:lat_fifo6, :rq_rd_prdy]
  port [:lat_fifo6, :rq_rd_pvld] => :rq6_rd_pvld
  port [:lat_fifo6, :rq_rd_pd] => :rq6_rd_pd
  port :pwrbus_ram_pd => [:lat_fifo6, :pwrbus_ram_pd]

  instance :pipe_p0, NvNvdlaMcifReadEgOutPipe
  port :nvdla_core_clk => [:pipe_p0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p0, :nvdla_core_rstn]
  port :dma0_pd => [:pipe_p0, :dma_pd]
  port :dma0_vld => [:pipe_p0, :dma_vld]
  port [:pipe_p0, :dma_rdy] => :dma0_rdy
  port :mcif2cdma_dat_rd_rsp_ready => [:pipe_p0, :mcif_rd_rsp_ready]
  port [:pipe_p0, :mcif_rd_rsp_pd] => :mcif2cdma_dat_rd_rsp_pd
  port [:pipe_p0, :mcif_rd_rsp_valid] => :mcif2cdma_dat_rd_rsp_valid

  instance :pipe_p1, NvNvdlaMcifReadEgOutPipe
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :dma1_pd => [:pipe_p1, :dma_pd]
  port :dma1_vld => [:pipe_p1, :dma_vld]
  port [:pipe_p1, :dma_rdy] => :dma1_rdy
  port :mcif2cdma_wt_rd_rsp_ready => [:pipe_p1, :mcif_rd_rsp_ready]
  port [:pipe_p1, :mcif_rd_rsp_pd] => :mcif2cdma_wt_rd_rsp_pd
  port [:pipe_p1, :mcif_rd_rsp_valid] => :mcif2cdma_wt_rd_rsp_valid

  instance :pipe_p2, NvNvdlaMcifReadEgOutPipe
  port :nvdla_core_clk => [:pipe_p2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p2, :nvdla_core_rstn]
  port :dma2_pd => [:pipe_p2, :dma_pd]
  port :dma2_vld => [:pipe_p2, :dma_vld]
  port [:pipe_p2, :dma_rdy] => :dma2_rdy
  port :mcif2sdp_rd_rsp_ready => [:pipe_p2, :mcif_rd_rsp_ready]
  port [:pipe_p2, :mcif_rd_rsp_pd] => :mcif2sdp_rd_rsp_pd
  port [:pipe_p2, :mcif_rd_rsp_valid] => :mcif2sdp_rd_rsp_valid

  instance :pipe_p3, NvNvdlaMcifReadEgOutPipe
  port :nvdla_core_clk => [:pipe_p3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p3, :nvdla_core_rstn]
  port :dma3_pd => [:pipe_p3, :dma_pd]
  port :dma3_vld => [:pipe_p3, :dma_vld]
  port [:pipe_p3, :dma_rdy] => :dma3_rdy
  port :mcif2sdp_b_rd_rsp_ready => [:pipe_p3, :mcif_rd_rsp_ready]
  port [:pipe_p3, :mcif_rd_rsp_pd] => :mcif2sdp_b_rd_rsp_pd
  port [:pipe_p3, :mcif_rd_rsp_valid] => :mcif2sdp_b_rd_rsp_valid

  instance :pipe_p4, NvNvdlaMcifReadEgOutPipe
  port :nvdla_core_clk => [:pipe_p4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p4, :nvdla_core_rstn]
  port :dma4_pd => [:pipe_p4, :dma_pd]
  port :dma4_vld => [:pipe_p4, :dma_vld]
  port [:pipe_p4, :dma_rdy] => :dma4_rdy
  port :mcif2sdp_n_rd_rsp_ready => [:pipe_p4, :mcif_rd_rsp_ready]
  port [:pipe_p4, :mcif_rd_rsp_pd] => :mcif2sdp_n_rd_rsp_pd
  port [:pipe_p4, :mcif_rd_rsp_valid] => :mcif2sdp_n_rd_rsp_valid

  instance :pipe_p5, NvNvdlaMcifReadEgOutPipe
  port :nvdla_core_clk => [:pipe_p5, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p5, :nvdla_core_rstn]
  port :dma5_pd => [:pipe_p5, :dma_pd]
  port :dma5_vld => [:pipe_p5, :dma_vld]
  port [:pipe_p5, :dma_rdy] => :dma5_rdy
  port :mcif2pdp_rd_rsp_ready => [:pipe_p5, :mcif_rd_rsp_ready]
  port [:pipe_p5, :mcif_rd_rsp_pd] => :mcif2pdp_rd_rsp_pd
  port [:pipe_p5, :mcif_rd_rsp_valid] => :mcif2pdp_rd_rsp_valid

  instance :pipe_p6, NvNvdlaMcifReadEgOutPipe
  port :nvdla_core_clk => [:pipe_p6, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p6, :nvdla_core_rstn]
  port :dma6_pd => [:pipe_p6, :dma_pd]
  port :dma6_vld => [:pipe_p6, :dma_vld]
  port [:pipe_p6, :dma_rdy] => :dma6_rdy
  port :mcif2cdp_rd_rsp_ready => [:pipe_p6, :mcif_rd_rsp_ready]
  port [:pipe_p6, :mcif_rd_rsp_pd] => :mcif2cdp_rd_rsp_pd
  port [:pipe_p6, :mcif_rd_rsp_valid] => :mcif2cdp_rd_rsp_valid

  behavior do
    noc2mcif_axi_r_pd <= cat(noc2mcif_axi_r_rid[3..0], noc2mcif_axi_r_rdata)
    eg2ig_axi_vld <= (ipipe_axi_vld & ipipe_axi_rdy)
    ipipe_axi_data <= ipipe_axi_pd[63..0]
    ipipe_axi_axid <= ipipe_axi_pd[67..64]
    _ipipe_axi_rdy_1 = ((((rq0_wr_pvld & rq0_wr_prdy) | (rq1_wr_pvld & rq1_wr_prdy)) | (rq2_wr_pvld & rq2_wr_prdy)) | (rq3_wr_pvld & rq3_wr_prdy))
    ipipe_axi_rdy <= (((_ipipe_axi_rdy_1 | (rq4_wr_pvld & rq4_wr_prdy)) | (rq5_wr_pvld & rq5_wr_prdy)) | (rq6_wr_pvld & rq6_wr_prdy))
    rq0_wr_pvld <= (ipipe_axi_vld & (ipipe_axi_axid == lit(8, width: 4)))
    rq0_wr_pd <= ipipe_axi_data
    rq1_wr_pvld <= (ipipe_axi_vld & (ipipe_axi_axid == lit(9, width: 4)))
    rq1_wr_pd <= ipipe_axi_data
    rq2_wr_pvld <= (ipipe_axi_vld & (ipipe_axi_axid == lit(1, width: 4)))
    rq2_wr_pd <= ipipe_axi_data
    rq3_wr_pvld <= (ipipe_axi_vld & (ipipe_axi_axid == lit(5, width: 4)))
    rq3_wr_pd <= ipipe_axi_data
    rq4_wr_pvld <= (ipipe_axi_vld & (ipipe_axi_axid == lit(6, width: 4)))
    rq4_wr_pd <= ipipe_axi_data
    rq5_wr_pvld <= (ipipe_axi_vld & (ipipe_axi_axid == lit(2, width: 4)))
    rq5_wr_pd <= ipipe_axi_data
    rq6_wr_pvld <= (ipipe_axi_vld & (ipipe_axi_axid == lit(3, width: 4)))
    rq6_wr_pd <= ipipe_axi_data
    rq0_rd_prdy <= dma0_rdy
    dma0_vld <= rq0_rd_pvld
    dma0_mask <= rq0_rd_pvld
    dma0_data <= rq0_rd_pd
    dma0_pd <= cat(dma0_mask, dma0_data)
    rq1_rd_prdy <= dma1_rdy
    dma1_vld <= rq1_rd_pvld
    dma1_mask <= rq1_rd_pvld
    dma1_data <= rq1_rd_pd
    dma1_pd <= cat(dma1_mask, dma1_data)
    rq2_rd_prdy <= dma2_rdy
    dma2_vld <= rq2_rd_pvld
    dma2_mask <= rq2_rd_pvld
    dma2_data <= rq2_rd_pd
    dma2_pd <= cat(dma2_mask, dma2_data)
    rq3_rd_prdy <= dma3_rdy
    dma3_vld <= rq3_rd_pvld
    dma3_mask <= rq3_rd_pvld
    dma3_data <= rq3_rd_pd
    dma3_pd <= cat(dma3_mask, dma3_data)
    rq4_rd_prdy <= dma4_rdy
    dma4_vld <= rq4_rd_pvld
    dma4_mask <= rq4_rd_pvld
    dma4_data <= rq4_rd_pd
    dma4_pd <= cat(dma4_mask, dma4_data)
    rq5_rd_prdy <= dma5_rdy
    dma5_vld <= rq5_rd_pvld
    dma5_mask <= rq5_rd_pvld
    dma5_data <= rq5_rd_pd
    dma5_pd <= cat(dma5_mask, dma5_data)
    rq6_rd_prdy <= dma6_rdy
    dma6_vld <= rq6_rd_pvld
    dma6_mask <= rq6_rd_pvld
    dma6_data <= rq6_rd_pd
    dma6_pd <= cat(dma6_mask, dma6_data)
  end
end
