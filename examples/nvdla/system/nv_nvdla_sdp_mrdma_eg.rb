# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_MRDMA_eg.v:2 (fixed configuration)
class NvNvdlaSdpMrdmaEg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_SDP_MRDMA_eg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :op_load
  output :eg_done
  input :cq2eg_pd, width: 14
  input :cq2eg_pvld
  output :cq2eg_prdy
  output :dma_rd_rsp_ram_type
  input :dma_rd_rsp_pd, width: 65
  input :dma_rd_rsp_vld
  output :dma_rd_rsp_rdy
  output :dma_rd_cdt_lat_fifo_pop
  output :sdp_mrdma2cmux_pd, width: 258
  output :sdp_mrdma2cmux_valid
  input :sdp_mrdma2cmux_ready
  input :reg2dp_src_ram_type
  input :reg2dp_width, width: 13
  input :reg2dp_height, width: 13
  input :reg2dp_in_precision, width: 2
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_perf_nan_inf_count_en
  output :dp2reg_status_inf_input_num, width: 32
  output :dp2reg_status_nan_input_num, width: 32

  wire :cmd2dat_dma_pd, width: 15
  wire :cmd2dat_dma_prdy
  wire :cmd2dat_dma_pvld
  wire :cmd2dat_spt_pd, width: 13
  wire :cmd2dat_spt_prdy
  wire :cmd2dat_spt_pvld
  wire :pfifo0_rd_pd, width: 64
  wire :pfifo0_rd_prdy
  wire :pfifo0_rd_pvld
  wire :pfifo1_rd_pd, width: 64
  wire :pfifo1_rd_prdy
  wire :pfifo1_rd_pvld
  wire :pfifo2_rd_pd, width: 64
  wire :pfifo2_rd_prdy
  wire :pfifo2_rd_pvld
  wire :pfifo3_rd_pd, width: 64
  wire :pfifo3_rd_prdy
  wire :pfifo3_rd_pvld
  wire :u_cmd_cmd2dat_dma_pd, width: 15
  wire :u_cmd_cmd2dat_spt_pd, width: 13
  wire :u_din_pfifo0_rd_pd, width: 64
  wire :u_din_pfifo1_rd_pd, width: 64
  wire :u_din_pfifo2_rd_pd, width: 64
  wire :u_din_pfifo3_rd_pd, width: 64
  wire :u_dout_sdp_mrdma2cmux_pd, width: 258
  wire :u_dout_dp2reg_status_inf_input_num, width: 32
  wire :u_dout_dp2reg_status_nan_input_num, width: 32

  instance :u_cmd, NvNvdlaSdpMrdmaEgCmd
  port :nvdla_core_clk => [:u_cmd, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cmd, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_cmd, :pwrbus_ram_pd]
  port :eg_done => [:u_cmd, :eg_done]
  port :cq2eg_pd => [:u_cmd, :cq2eg_pd]
  port :cq2eg_pvld => [:u_cmd, :cq2eg_pvld]
  port [:u_cmd, :cq2eg_prdy] => :cq2eg_prdy
  port [:u_cmd, :cmd2dat_dma_pd] => :u_cmd_cmd2dat_dma_pd
  port [:u_cmd, :cmd2dat_dma_pvld] => :cmd2dat_dma_pvld
  port :cmd2dat_dma_prdy => [:u_cmd, :cmd2dat_dma_prdy]
  port [:u_cmd, :cmd2dat_spt_pd] => :u_cmd_cmd2dat_spt_pd
  port [:u_cmd, :cmd2dat_spt_pvld] => :cmd2dat_spt_pvld
  port :cmd2dat_spt_prdy => [:u_cmd, :cmd2dat_spt_prdy]
  port :reg2dp_height => [:u_cmd, :reg2dp_height]
  port :reg2dp_width => [:u_cmd, :reg2dp_width]
  port :reg2dp_in_precision => [:u_cmd, :reg2dp_in_precision]
  port :reg2dp_proc_precision => [:u_cmd, :reg2dp_proc_precision]

  instance :u_din, NvNvdlaSdpMrdmaEgDin
  port :nvdla_core_clk => [:u_din, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_din, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_din, :pwrbus_ram_pd]
  port :reg2dp_src_ram_type => [:u_din, :reg2dp_src_ram_type]
  port [:u_din, :cmd2dat_spt_prdy] => :cmd2dat_spt_prdy
  port :cmd2dat_spt_pd => [:u_din, :cmd2dat_spt_pd]
  port :cmd2dat_spt_pvld => [:u_din, :cmd2dat_spt_pvld]
  port [:u_din, :dma_rd_cdt_lat_fifo_pop] => :dma_rd_cdt_lat_fifo_pop
  port [:u_din, :dma_rd_rsp_ram_type] => :dma_rd_rsp_ram_type
  port :dma_rd_rsp_pd => [:u_din, :dma_rd_rsp_pd]
  port :dma_rd_rsp_vld => [:u_din, :dma_rd_rsp_vld]
  port [:u_din, :dma_rd_rsp_rdy] => :dma_rd_rsp_rdy
  port :pfifo0_rd_prdy => [:u_din, :pfifo0_rd_prdy]
  port :pfifo1_rd_prdy => [:u_din, :pfifo1_rd_prdy]
  port :pfifo2_rd_prdy => [:u_din, :pfifo2_rd_prdy]
  port :pfifo3_rd_prdy => [:u_din, :pfifo3_rd_prdy]
  port [:u_din, :pfifo0_rd_pd] => :u_din_pfifo0_rd_pd
  port [:u_din, :pfifo0_rd_pvld] => :pfifo0_rd_pvld
  port [:u_din, :pfifo1_rd_pd] => :u_din_pfifo1_rd_pd
  port [:u_din, :pfifo1_rd_pvld] => :pfifo1_rd_pvld
  port [:u_din, :pfifo2_rd_pd] => :u_din_pfifo2_rd_pd
  port [:u_din, :pfifo2_rd_pvld] => :pfifo2_rd_pvld
  port [:u_din, :pfifo3_rd_pd] => :u_din_pfifo3_rd_pd
  port [:u_din, :pfifo3_rd_pvld] => :pfifo3_rd_pvld

  instance :u_dout, NvNvdlaSdpMrdmaEgDout
  port :nvdla_core_clk => [:u_dout, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dout, :nvdla_core_rstn]
  port :op_load => [:u_dout, :op_load]
  port [:u_dout, :eg_done] => :eg_done
  port :cmd2dat_dma_pd => [:u_dout, :cmd2dat_dma_pd]
  port :cmd2dat_dma_pvld => [:u_dout, :cmd2dat_dma_pvld]
  port [:u_dout, :cmd2dat_dma_prdy] => :cmd2dat_dma_prdy
  port :pfifo0_rd_pd => [:u_dout, :pfifo0_rd_pd]
  port :pfifo0_rd_pvld => [:u_dout, :pfifo0_rd_pvld]
  port :pfifo1_rd_pd => [:u_dout, :pfifo1_rd_pd]
  port :pfifo1_rd_pvld => [:u_dout, :pfifo1_rd_pvld]
  port :pfifo2_rd_pd => [:u_dout, :pfifo2_rd_pd]
  port :pfifo2_rd_pvld => [:u_dout, :pfifo2_rd_pvld]
  port :pfifo3_rd_pd => [:u_dout, :pfifo3_rd_pd]
  port :pfifo3_rd_pvld => [:u_dout, :pfifo3_rd_pvld]
  port [:u_dout, :pfifo0_rd_prdy] => :pfifo0_rd_prdy
  port [:u_dout, :pfifo1_rd_prdy] => :pfifo1_rd_prdy
  port [:u_dout, :pfifo2_rd_prdy] => :pfifo2_rd_prdy
  port [:u_dout, :pfifo3_rd_prdy] => :pfifo3_rd_prdy
  port [:u_dout, :sdp_mrdma2cmux_pd] => :u_dout_sdp_mrdma2cmux_pd
  port [:u_dout, :sdp_mrdma2cmux_valid] => :sdp_mrdma2cmux_valid
  port :sdp_mrdma2cmux_ready => [:u_dout, :sdp_mrdma2cmux_ready]
  port :reg2dp_height => [:u_dout, :reg2dp_height]
  port :reg2dp_width => [:u_dout, :reg2dp_width]
  port :reg2dp_in_precision => [:u_dout, :reg2dp_in_precision]
  port :reg2dp_proc_precision => [:u_dout, :reg2dp_proc_precision]
  port :reg2dp_perf_nan_inf_count_en => [:u_dout, :reg2dp_perf_nan_inf_count_en]
  port [:u_dout, :dp2reg_status_inf_input_num] => :u_dout_dp2reg_status_inf_input_num
  port [:u_dout, :dp2reg_status_nan_input_num] => :u_dout_dp2reg_status_nan_input_num

  behavior do
    cmd2dat_dma_pd <= u_cmd_cmd2dat_dma_pd
    cmd2dat_spt_pd <= u_cmd_cmd2dat_spt_pd
    pfifo0_rd_pd <= u_din_pfifo0_rd_pd
    pfifo1_rd_pd <= u_din_pfifo1_rd_pd
    pfifo2_rd_pd <= u_din_pfifo2_rd_pd
    pfifo3_rd_pd <= u_din_pfifo3_rd_pd
    sdp_mrdma2cmux_pd <= u_dout_sdp_mrdma2cmux_pd
    dp2reg_status_inf_input_num <= u_dout_dp2reg_status_inf_input_num
    dp2reg_status_nan_input_num <= u_dout_dp2reg_status_nan_input_num
  end
end
