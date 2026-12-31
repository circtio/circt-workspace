# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_WDMA_intr.v:2 (fixed configuration)
class NvNvdlaSdpWdmaIntr < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_WDMA_intr"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dma_wr_req_rdy
  input :dma_wr_req_vld
  input :dma_wr_rsp_complete
  input :intr_req_ptr
  input :intr_req_pvld
  input :op_load
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_ew_alu_algo, width: 2
  input :reg2dp_ew_alu_bypass
  input :reg2dp_ew_bypass
  input :reg2dp_op_en
  input :reg2dp_output_dst
  input :reg2dp_perf_dma_en
  output :dp2reg_wdma_stall, width: 32
  output :sdp2glb_done_intr_pd, width: 2

  wire :sdp2glb_done_intr_pd_lane_0
  wire :sdp2glb_done_intr_pd_lane_1
  wire :stl_adv
  wire :stl_cnt_cur, width: 32
  wire :stl_cnt_dec, width: 34
  wire :stl_cnt_ext, width: 34
  wire :stl_cnt_inc, width: 34
  wire :stl_cnt_mod, width: 34
  wire :stl_cnt_new, width: 34
  wire :stl_cnt_nxt, width: 34
  wire :cfg_mode_eql
  wire :cfg_mode_pdp
  wire :cfg_mode_quite
  wire :dp2reg_wdma_stall_dec
  wire :intr0_internal
  wire :intr0_wr
  wire :intr1_internal
  wire :intr1_wr
  wire :intr_fifo_rd_pd
  wire :intr_fifo_rd_prdy
  wire :intr_fifo_rd_pvld
  wire :intr_fifo_wr_pd
  wire :intr_fifo_wr_pvld
  wire :mon_intr_fifo_rd_pvld
  wire :wdma_stall_cnt_cen
  wire :wdma_stall_cnt_clr
  wire :wdma_stall_cnt_inc

  instance :u_NV_NVDLA_SDP_WDMA_DAT_DMAIF_intr_fifo, NvNvdlaSdpWdmaDatDmaifIntrFifo
  port :nvdla_core_clk => [:u_NV_NVDLA_SDP_WDMA_DAT_DMAIF_intr_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_NV_NVDLA_SDP_WDMA_DAT_DMAIF_intr_fifo, :nvdla_core_rstn]
  port :intr_fifo_wr_pvld => [:u_NV_NVDLA_SDP_WDMA_DAT_DMAIF_intr_fifo, :intr_fifo_wr_pvld]
  port :intr_fifo_wr_pd => [:u_NV_NVDLA_SDP_WDMA_DAT_DMAIF_intr_fifo, :intr_fifo_wr_pd]
  port :intr_fifo_rd_prdy => [:u_NV_NVDLA_SDP_WDMA_DAT_DMAIF_intr_fifo, :intr_fifo_rd_prdy]
  port [:u_NV_NVDLA_SDP_WDMA_DAT_DMAIF_intr_fifo, :intr_fifo_rd_pvld] => :intr_fifo_rd_pvld
  port [:u_NV_NVDLA_SDP_WDMA_DAT_DMAIF_intr_fifo, :intr_fifo_rd_pd] => :intr_fifo_rd_pd
  port :pwrbus_ram_pd => [:u_NV_NVDLA_SDP_WDMA_DAT_DMAIF_intr_fifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp2glb_done_intr_pd_lane_0: 0 } do
    sdp2glb_done_intr_pd_lane_0 <= (intr0_wr | intr0_internal)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp2glb_done_intr_pd_lane_1: 0 } do
    sdp2glb_done_intr_pd_lane_1 <= (intr1_wr | intr1_internal)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stl_cnt_cur: 0 } do
    stl_cnt_cur <= mux(wdma_stall_cnt_cen, stl_cnt_nxt[31..0], stl_cnt_cur)
  end

  behavior do
    cfg_mode_eql <= (((reg2dp_ew_bypass == lit(0, width: 1)) & (reg2dp_ew_alu_bypass == lit(0, width: 1))) & (reg2dp_ew_alu_algo == lit(3, width: 2)))
    cfg_mode_pdp <= (reg2dp_output_dst == lit(1, width: 1))
    cfg_mode_quite <= (cfg_mode_eql | cfg_mode_pdp)
    intr_fifo_wr_pvld <= (intr_req_pvld & (~cfg_mode_quite))
    intr_fifo_wr_pd <= intr_req_ptr
    intr_fifo_rd_prdy <= dma_wr_rsp_complete
    intr0_internal <= ((cfg_mode_quite & intr_req_pvld) & (intr_req_ptr.resize(32) == lit(0, width: 32)))
    intr0_wr <= (dma_wr_rsp_complete & (intr_fifo_rd_pd.resize(32) == lit(0, width: 32)))
    intr1_internal <= ((cfg_mode_quite & intr_req_pvld) & (intr_req_ptr.resize(32) == lit(1, width: 32)))
    intr1_wr <= (dma_wr_rsp_complete & (intr_fifo_rd_pd.resize(32) == lit(1, width: 32)))
    mon_intr_fifo_rd_pvld <= intr_fifo_rd_pvld
    wdma_stall_cnt_inc <= (dma_wr_req_vld & (~dma_wr_req_rdy))
    wdma_stall_cnt_clr <= op_load
    wdma_stall_cnt_cen <= (reg2dp_op_en & reg2dp_perf_dma_en)
    dp2reg_wdma_stall_dec <= lit(0, width: 1)
    stl_adv <= (wdma_stall_cnt_inc ^ dp2reg_wdma_stall_dec)
    stl_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)
    stl_cnt_inc <= (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    stl_cnt_dec <= (stl_cnt_cur.resize(34) - lit(1, width: 34))
    _stl_cnt_mod_1 = mux(((~wdma_stall_cnt_inc) & dp2reg_wdma_stall_dec), (stl_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_mod <= mux((wdma_stall_cnt_inc & (~dp2reg_wdma_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_1)
    _stl_cnt_new_2 = mux((wdma_stall_cnt_inc & (~dp2reg_wdma_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_1)
    stl_cnt_new <= mux(stl_adv, _stl_cnt_new_2, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_nxt <= mux(wdma_stall_cnt_clr, lit(0, width: 34), mux(stl_adv, _stl_cnt_new_2, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)))
    dp2reg_wdma_stall <= stl_cnt_cur
    sdp2glb_done_intr_pd <= cat(sdp2glb_done_intr_pd_lane_1, sdp2glb_done_intr_pd_lane_0)
  end
end
