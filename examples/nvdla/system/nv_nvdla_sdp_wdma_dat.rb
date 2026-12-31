# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_WDMA_dat.v:4 (fixed configuration)
class NvNvdlaSdpWdmaDat < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_WDMA_dat"
  end

  input :cmd2dat_dma_pd, width: 44
  input :cmd2dat_dma_pvld
  input :cmd2dat_spt_pd, width: 15
  input :cmd2dat_spt_pvld
  input :dma_wr_req_rdy
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :op_load
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_batch_number, width: 5
  input :reg2dp_ew_alu_algo, width: 2
  input :reg2dp_ew_alu_bypass
  input :reg2dp_ew_bypass
  input :reg2dp_height, width: 13
  input :reg2dp_interrupt_ptr
  input :reg2dp_out_precision, width: 2
  input :reg2dp_output_dst
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_width, width: 13
  input :reg2dp_winograd
  input :sdp_dp2wdma_pd, width: 64
  input :sdp_dp2wdma_valid
  output :cmd2dat_dma_prdy
  output :cmd2dat_spt_prdy
  output :dma_wr_req_pd, width: 66
  output :dma_wr_req_vld
  output :dp2reg_done
  output :dp2reg_status_nan_output_num, width: 32
  output :dp2reg_status_unequal
  output :intr_req_ptr
  output :intr_req_pvld
  output :sdp_dp2wdma_ready

  wire :dfifo0_rd_pd, width: 64
  wire :dfifo0_rd_prdy
  wire :dfifo0_rd_pvld
  wire :dfifo1_rd_pd, width: 64
  wire :dfifo1_rd_prdy
  wire :dfifo1_rd_pvld
  wire :dfifo2_rd_pd, width: 64
  wire :dfifo2_rd_prdy
  wire :dfifo2_rd_pvld
  wire :dfifo3_rd_pd, width: 64
  wire :dfifo3_rd_prdy
  wire :dfifo3_rd_pvld
  wire :u_in_dfifo0_rd_pd, width: 64
  wire :u_in_dfifo1_rd_pd, width: 64
  wire :u_in_dfifo2_rd_pd, width: 64
  wire :u_in_dfifo3_rd_pd, width: 64
  wire :u_in_dp2reg_status_nan_output_num, width: 32
  wire :u_out_dma_wr_req_pd, width: 66

  instance :u_in, NvNvdlaSdpWdmaDatIn
  port :nvdla_core_clk => [:u_in, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_in, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_in, :pwrbus_ram_pd]
  port :op_load => [:u_in, :op_load]
  port :cmd2dat_spt_pd => [:u_in, :cmd2dat_spt_pd]
  port :cmd2dat_spt_pvld => [:u_in, :cmd2dat_spt_pvld]
  port [:u_in, :cmd2dat_spt_prdy] => :cmd2dat_spt_prdy
  port :sdp_dp2wdma_pd => [:u_in, :sdp_dp2wdma_pd]
  port :sdp_dp2wdma_valid => [:u_in, :sdp_dp2wdma_valid]
  port [:u_in, :sdp_dp2wdma_ready] => :sdp_dp2wdma_ready
  port :dfifo0_rd_prdy => [:u_in, :dfifo0_rd_prdy]
  port :dfifo1_rd_prdy => [:u_in, :dfifo1_rd_prdy]
  port :dfifo2_rd_prdy => [:u_in, :dfifo2_rd_prdy]
  port :dfifo3_rd_prdy => [:u_in, :dfifo3_rd_prdy]
  port [:u_in, :dfifo0_rd_pd] => :u_in_dfifo0_rd_pd
  port [:u_in, :dfifo0_rd_pvld] => :dfifo0_rd_pvld
  port [:u_in, :dfifo1_rd_pd] => :u_in_dfifo1_rd_pd
  port [:u_in, :dfifo1_rd_pvld] => :dfifo1_rd_pvld
  port [:u_in, :dfifo2_rd_pd] => :u_in_dfifo2_rd_pd
  port [:u_in, :dfifo2_rd_pvld] => :dfifo2_rd_pvld
  port [:u_in, :dfifo3_rd_pd] => :u_in_dfifo3_rd_pd
  port [:u_in, :dfifo3_rd_pvld] => :dfifo3_rd_pvld
  port :reg2dp_batch_number => [:u_in, :reg2dp_batch_number]
  port :reg2dp_winograd => [:u_in, :reg2dp_winograd]
  port :reg2dp_height => [:u_in, :reg2dp_height]
  port :reg2dp_width => [:u_in, :reg2dp_width]
  port :reg2dp_proc_precision => [:u_in, :reg2dp_proc_precision]
  port :reg2dp_out_precision => [:u_in, :reg2dp_out_precision]
  port [:u_in, :dp2reg_status_nan_output_num] => :u_in_dp2reg_status_nan_output_num

  instance :u_out, NvNvdlaSdpWdmaDatOut
  port :nvdla_core_clk => [:u_out, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_out, :nvdla_core_rstn]
  port :op_load => [:u_out, :op_load]
  port :cmd2dat_dma_pd => [:u_out, :cmd2dat_dma_pd]
  port :cmd2dat_dma_pvld => [:u_out, :cmd2dat_dma_pvld]
  port [:u_out, :cmd2dat_dma_prdy] => :cmd2dat_dma_prdy
  port [:u_out, :dma_wr_req_pd] => :u_out_dma_wr_req_pd
  port [:u_out, :dma_wr_req_vld] => :dma_wr_req_vld
  port :dma_wr_req_rdy => [:u_out, :dma_wr_req_rdy]
  port :dfifo0_rd_pd => [:u_out, :dfifo0_rd_pd]
  port :dfifo0_rd_pvld => [:u_out, :dfifo0_rd_pvld]
  port :dfifo1_rd_pd => [:u_out, :dfifo1_rd_pd]
  port :dfifo1_rd_pvld => [:u_out, :dfifo1_rd_pvld]
  port :dfifo2_rd_pd => [:u_out, :dfifo2_rd_pd]
  port :dfifo2_rd_pvld => [:u_out, :dfifo2_rd_pvld]
  port :dfifo3_rd_pd => [:u_out, :dfifo3_rd_pd]
  port :dfifo3_rd_pvld => [:u_out, :dfifo3_rd_pvld]
  port [:u_out, :dfifo0_rd_prdy] => :dfifo0_rd_prdy
  port [:u_out, :dfifo1_rd_prdy] => :dfifo1_rd_prdy
  port [:u_out, :dfifo2_rd_prdy] => :dfifo2_rd_prdy
  port [:u_out, :dfifo3_rd_prdy] => :dfifo3_rd_prdy
  port :reg2dp_batch_number => [:u_out, :reg2dp_batch_number]
  port :reg2dp_winograd => [:u_out, :reg2dp_winograd]
  port :reg2dp_height => [:u_out, :reg2dp_height]
  port :reg2dp_width => [:u_out, :reg2dp_width]
  port :reg2dp_output_dst => [:u_out, :reg2dp_output_dst]
  port :reg2dp_ew_alu_algo => [:u_out, :reg2dp_ew_alu_algo]
  port :reg2dp_ew_alu_bypass => [:u_out, :reg2dp_ew_alu_bypass]
  port :reg2dp_ew_bypass => [:u_out, :reg2dp_ew_bypass]
  port :reg2dp_out_precision => [:u_out, :reg2dp_out_precision]
  port :reg2dp_proc_precision => [:u_out, :reg2dp_proc_precision]
  port :reg2dp_interrupt_ptr => [:u_out, :reg2dp_interrupt_ptr]
  port [:u_out, :dp2reg_done] => :dp2reg_done
  port [:u_out, :dp2reg_status_unequal] => :dp2reg_status_unequal
  port [:u_out, :intr_req_ptr] => :intr_req_ptr
  port [:u_out, :intr_req_pvld] => :intr_req_pvld

  behavior do
    dfifo0_rd_pd <= u_in_dfifo0_rd_pd
    dfifo1_rd_pd <= u_in_dfifo1_rd_pd
    dfifo2_rd_pd <= u_in_dfifo2_rd_pd
    dfifo3_rd_pd <= u_in_dfifo3_rd_pd
    dp2reg_status_nan_output_num <= u_in_dp2reg_status_nan_output_num
    dma_wr_req_pd <= u_out_dma_wr_req_pd
  end
end
