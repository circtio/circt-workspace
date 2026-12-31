# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_wdma.v:2 (fixed configuration)
class NvNvdlaSdpWdma < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_wdma"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :tmc2slcg_disable_clock_gating
  input :reg2dp_batch_number, width: 5
  input :reg2dp_channel, width: 13
  input :reg2dp_dst_base_addr_high, width: 32
  input :reg2dp_dst_base_addr_low, width: 29
  input :reg2dp_dst_batch_stride, width: 29
  input :reg2dp_dst_line_stride, width: 29
  input :reg2dp_dst_ram_type
  input :reg2dp_dst_surface_stride, width: 29
  input :reg2dp_ew_alu_algo, width: 2
  input :reg2dp_ew_alu_bypass
  input :reg2dp_ew_bypass
  input :reg2dp_height, width: 13
  input :reg2dp_interrupt_ptr
  input :reg2dp_op_en
  input :reg2dp_out_precision, width: 2
  input :reg2dp_output_dst
  input :reg2dp_perf_dma_en
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_wdma_slcg_op_en
  input :reg2dp_width, width: 13
  input :reg2dp_winograd
  output :dp2reg_done
  output :dp2reg_status_nan_output_num, width: 32
  output :dp2reg_status_unequal
  output :dp2reg_wdma_stall, width: 32
  input :sdp_dp2wdma_pd, width: 64
  input :sdp_dp2wdma_valid
  output :sdp_dp2wdma_ready
  output :sdp2mcif_wr_req_pd, width: 66
  output :sdp2mcif_wr_req_valid
  input :sdp2mcif_wr_req_ready
  input :mcif2sdp_wr_rsp_complete
  output :sdp2glb_done_intr_pd, width: 2

  wire :processing
  wire :cmd2dat_dma_pd, width: 44
  wire :cmd2dat_dma_prdy
  wire :cmd2dat_dma_pvld
  wire :cmd2dat_spt_pd, width: 15
  wire :cmd2dat_spt_prdy
  wire :cmd2dat_spt_pvld
  wire :dma_wr_req_pd, width: 66
  wire :dma_wr_req_rdy
  wire :dma_wr_req_type
  wire :dma_wr_req_vld
  wire :dma_wr_rsp_complete
  wire :intr_req_ptr
  wire :intr_req_pvld
  wire :nvdla_gated_clk
  wire :op_load
  wire :u_cmd_cmd2dat_dma_pd, width: 44
  wire :u_cmd_cmd2dat_spt_pd, width: 15
  wire :u_dat_dma_wr_req_pd, width: 66
  wire :u_dat_dp2reg_status_nan_output_num, width: 32
  wire :u_intr_dp2reg_wdma_stall, width: 32
  wire :u_intr_sdp2glb_done_intr_pd, width: 2

  instance :u_gate, NvNvdlaSdpWdmaGate
  port :dla_clk_ovr_on_sync => [:u_gate, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_gate, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_gate, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_gate, :nvdla_core_rstn]
  port :reg2dp_wdma_slcg_op_en => [:u_gate, :reg2dp_wdma_slcg_op_en]
  port :tmc2slcg_disable_clock_gating => [:u_gate, :tmc2slcg_disable_clock_gating]
  port [:u_gate, :nvdla_gated_clk] => :nvdla_gated_clk

  instance :u_cmd, NvNvdlaSdpWdmaCmd
  port :nvdla_gated_clk => [:u_cmd, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cmd, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_cmd, :pwrbus_ram_pd]
  port :op_load => [:u_cmd, :op_load]
  port [:u_cmd, :cmd2dat_dma_pd] => :u_cmd_cmd2dat_dma_pd
  port [:u_cmd, :cmd2dat_dma_pvld] => :cmd2dat_dma_pvld
  port :cmd2dat_dma_prdy => [:u_cmd, :cmd2dat_dma_prdy]
  port [:u_cmd, :cmd2dat_spt_pd] => :u_cmd_cmd2dat_spt_pd
  port [:u_cmd, :cmd2dat_spt_pvld] => :cmd2dat_spt_pvld
  port :cmd2dat_spt_prdy => [:u_cmd, :cmd2dat_spt_prdy]
  port :reg2dp_batch_number => [:u_cmd, :reg2dp_batch_number]
  port :reg2dp_winograd => [:u_cmd, :reg2dp_winograd]
  port :reg2dp_channel => [:u_cmd, :reg2dp_channel]
  port :reg2dp_height => [:u_cmd, :reg2dp_height]
  port :reg2dp_width => [:u_cmd, :reg2dp_width]
  port :reg2dp_output_dst => [:u_cmd, :reg2dp_output_dst]
  port :reg2dp_out_precision => [:u_cmd, :reg2dp_out_precision]
  port :reg2dp_proc_precision => [:u_cmd, :reg2dp_proc_precision]
  port :reg2dp_dst_base_addr_high => [:u_cmd, :reg2dp_dst_base_addr_high]
  port :reg2dp_dst_base_addr_low => [:u_cmd, :reg2dp_dst_base_addr_low]
  port :reg2dp_dst_batch_stride => [:u_cmd, :reg2dp_dst_batch_stride]
  port :reg2dp_dst_line_stride => [:u_cmd, :reg2dp_dst_line_stride]
  port :reg2dp_dst_surface_stride => [:u_cmd, :reg2dp_dst_surface_stride]
  port :reg2dp_ew_alu_algo => [:u_cmd, :reg2dp_ew_alu_algo]
  port :reg2dp_ew_alu_bypass => [:u_cmd, :reg2dp_ew_alu_bypass]
  port :reg2dp_ew_bypass => [:u_cmd, :reg2dp_ew_bypass]

  instance :u_dat, NvNvdlaSdpWdmaDat
  port :cmd2dat_dma_pd => [:u_dat, :cmd2dat_dma_pd]
  port :cmd2dat_dma_pvld => [:u_dat, :cmd2dat_dma_pvld]
  port :cmd2dat_spt_pd => [:u_dat, :cmd2dat_spt_pd]
  port :cmd2dat_spt_pvld => [:u_dat, :cmd2dat_spt_pvld]
  port :dma_wr_req_rdy => [:u_dat, :dma_wr_req_rdy]
  port :nvdla_gated_clk => [:u_dat, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat, :nvdla_core_rstn]
  port :op_load => [:u_dat, :op_load]
  port :pwrbus_ram_pd => [:u_dat, :pwrbus_ram_pd]
  port :reg2dp_batch_number => [:u_dat, :reg2dp_batch_number]
  port :reg2dp_ew_alu_algo => [:u_dat, :reg2dp_ew_alu_algo]
  port :reg2dp_ew_alu_bypass => [:u_dat, :reg2dp_ew_alu_bypass]
  port :reg2dp_ew_bypass => [:u_dat, :reg2dp_ew_bypass]
  port :reg2dp_height => [:u_dat, :reg2dp_height]
  port :reg2dp_interrupt_ptr => [:u_dat, :reg2dp_interrupt_ptr]
  port :reg2dp_out_precision => [:u_dat, :reg2dp_out_precision]
  port :reg2dp_output_dst => [:u_dat, :reg2dp_output_dst]
  port :reg2dp_proc_precision => [:u_dat, :reg2dp_proc_precision]
  port :reg2dp_width => [:u_dat, :reg2dp_width]
  port :reg2dp_winograd => [:u_dat, :reg2dp_winograd]
  port :sdp_dp2wdma_pd => [:u_dat, :sdp_dp2wdma_pd]
  port :sdp_dp2wdma_valid => [:u_dat, :sdp_dp2wdma_valid]
  port [:u_dat, :cmd2dat_dma_prdy] => :cmd2dat_dma_prdy
  port [:u_dat, :cmd2dat_spt_prdy] => :cmd2dat_spt_prdy
  port [:u_dat, :dma_wr_req_pd] => :u_dat_dma_wr_req_pd
  port [:u_dat, :dma_wr_req_vld] => :dma_wr_req_vld
  port [:u_dat, :dp2reg_done] => :dp2reg_done
  port [:u_dat, :dp2reg_status_nan_output_num] => :u_dat_dp2reg_status_nan_output_num
  port [:u_dat, :dp2reg_status_unequal] => :dp2reg_status_unequal
  port [:u_dat, :intr_req_ptr] => :intr_req_ptr
  port [:u_dat, :intr_req_pvld] => :intr_req_pvld
  port [:u_dat, :sdp_dp2wdma_ready] => :sdp_dp2wdma_ready

  instance :u_dmaif_wr, NvNvdlaDmaifWr
  port :nvdla_core_clk => [:u_dmaif_wr, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dmaif_wr, :nvdla_core_rstn]
  port :reg2dp_dst_ram_type => [:u_dmaif_wr, :reg2dp_dst_ram_type]
  port [:u_dmaif_wr, :mcif_wr_req_pd] => :sdp2mcif_wr_req_pd
  port [:u_dmaif_wr, :mcif_wr_req_valid] => :sdp2mcif_wr_req_valid
  port :sdp2mcif_wr_req_ready => [:u_dmaif_wr, :mcif_wr_req_ready]
  port :mcif2sdp_wr_rsp_complete => [:u_dmaif_wr, :mcif_wr_rsp_complete]
  port :dma_wr_req_pd => [:u_dmaif_wr, :dmaif_wr_req_pd]
  port :dma_wr_req_vld => [:u_dmaif_wr, :dmaif_wr_req_pvld]
  port [:u_dmaif_wr, :dmaif_wr_req_prdy] => :dma_wr_req_rdy
  port [:u_dmaif_wr, :dmaif_wr_rsp_complete] => :dma_wr_rsp_complete

  instance :u_intr, NvNvdlaSdpWdmaIntr
  port :nvdla_core_clk => [:u_intr, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_intr, :nvdla_core_rstn]
  port :dma_wr_req_rdy => [:u_intr, :dma_wr_req_rdy]
  port :dma_wr_req_vld => [:u_intr, :dma_wr_req_vld]
  port :dma_wr_rsp_complete => [:u_intr, :dma_wr_rsp_complete]
  port :intr_req_ptr => [:u_intr, :intr_req_ptr]
  port :intr_req_pvld => [:u_intr, :intr_req_pvld]
  port :op_load => [:u_intr, :op_load]
  port :pwrbus_ram_pd => [:u_intr, :pwrbus_ram_pd]
  port :reg2dp_ew_alu_algo => [:u_intr, :reg2dp_ew_alu_algo]
  port :reg2dp_ew_alu_bypass => [:u_intr, :reg2dp_ew_alu_bypass]
  port :reg2dp_ew_bypass => [:u_intr, :reg2dp_ew_bypass]
  port :reg2dp_op_en => [:u_intr, :reg2dp_op_en]
  port :reg2dp_output_dst => [:u_intr, :reg2dp_output_dst]
  port :reg2dp_perf_dma_en => [:u_intr, :reg2dp_perf_dma_en]
  port [:u_intr, :dp2reg_wdma_stall] => :u_intr_dp2reg_wdma_stall
  port [:u_intr, :sdp2glb_done_intr_pd] => :u_intr_sdp2glb_done_intr_pd

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { processing: 0 } do
    processing <= mux(op_load, lit(1, width: 1), mux(dp2reg_done, lit(0, width: 1), processing))
  end

  behavior do
    op_load <= (reg2dp_op_en & (~processing))
    cmd2dat_dma_pd <= u_cmd_cmd2dat_dma_pd
    cmd2dat_spt_pd <= u_cmd_cmd2dat_spt_pd
    dma_wr_req_pd <= u_dat_dma_wr_req_pd
    dp2reg_status_nan_output_num <= u_dat_dp2reg_status_nan_output_num
    dp2reg_wdma_stall <= u_intr_dp2reg_wdma_stall
    sdp2glb_done_intr_pd <= u_intr_sdp2glb_done_intr_pd
  end
end
