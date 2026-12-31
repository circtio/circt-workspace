# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_sdp.v:2 (fixed configuration)
class NvNvdlaSdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_sdp"
  end

  input :cacc2sdp_pd, width: 34
  input :cacc2sdp_valid
  output :cacc2sdp_ready
  input :csb2sdp_rdma_req_pd, width: 63
  input :csb2sdp_rdma_req_pvld
  input :csb2sdp_req_pd, width: 63
  input :csb2sdp_req_pvld
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  output :sdp_b2mcif_rd_cdt_lat_fifo_pop
  output :sdp_b2mcif_rd_req_pd, width: 47
  output :sdp_b2mcif_rd_req_valid
  input :sdp_b2mcif_rd_req_ready
  input :mcif2sdp_b_rd_rsp_pd, width: 65
  input :mcif2sdp_b_rd_rsp_valid
  output :mcif2sdp_b_rd_rsp_ready
  output :sdp_n2mcif_rd_cdt_lat_fifo_pop
  output :sdp_n2mcif_rd_req_pd, width: 47
  output :sdp_n2mcif_rd_req_valid
  input :sdp_n2mcif_rd_req_ready
  input :mcif2sdp_n_rd_rsp_pd, width: 65
  input :mcif2sdp_n_rd_rsp_valid
  output :mcif2sdp_n_rd_rsp_ready
  output :sdp2mcif_rd_cdt_lat_fifo_pop
  output :sdp2mcif_rd_req_pd, width: 47
  output :sdp2mcif_rd_req_valid
  input :sdp2mcif_rd_req_ready
  input :mcif2sdp_rd_rsp_pd, width: 65
  input :mcif2sdp_rd_rsp_valid
  output :mcif2sdp_rd_rsp_ready
  output :sdp2mcif_wr_req_pd, width: 66
  output :sdp2mcif_wr_req_valid
  input :sdp2mcif_wr_req_ready
  input :mcif2sdp_wr_rsp_complete
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :tmc2slcg_disable_clock_gating
  output :sdp2glb_done_intr_pd, width: 2
  output :csb2sdp_rdma_req_prdy
  output :csb2sdp_req_prdy
  output :sdp2csb_resp_pd, width: 34
  output :sdp2csb_resp_valid
  output :sdp_rdma2csb_resp_pd, width: 34
  output :sdp_rdma2csb_resp_valid
  output :sdp2pdp_pd, width: 8
  output :sdp2pdp_valid
  input :sdp2pdp_ready

  wire :dp2reg_done
  wire :dp2reg_out_saturation, width: 32
  wire :dp2reg_status_nan_output_num, width: 32
  wire :dp2reg_status_unequal
  wire :dp2reg_wdma_stall, width: 32
  wire :reg2dp_batch_number, width: 5
  wire :reg2dp_bcore_slcg_op_en
  wire :reg2dp_flying_mode
  wire :reg2dp_height, width: 13
  wire :reg2dp_interrupt_ptr
  wire :reg2dp_bn_alu_algo, width: 2
  wire :reg2dp_bn_alu_bypass
  wire :reg2dp_bn_alu_operand, width: 16
  wire :reg2dp_bn_alu_shift_value, width: 6
  wire :reg2dp_bn_alu_src
  wire :reg2dp_bn_bypass
  wire :reg2dp_bn_mul_bypass
  wire :reg2dp_bn_mul_operand, width: 16
  wire :reg2dp_bn_mul_prelu
  wire :reg2dp_bn_mul_shift_value, width: 8
  wire :reg2dp_bn_mul_src
  wire :reg2dp_bn_relu_bypass
  wire :reg2dp_bs_alu_algo, width: 2
  wire :reg2dp_bs_alu_bypass
  wire :reg2dp_bs_alu_operand, width: 16
  wire :reg2dp_bs_alu_shift_value, width: 6
  wire :reg2dp_bs_alu_src
  wire :reg2dp_bs_bypass
  wire :reg2dp_bs_mul_bypass
  wire :reg2dp_bs_mul_operand, width: 16
  wire :reg2dp_bs_mul_prelu
  wire :reg2dp_bs_mul_shift_value, width: 8
  wire :reg2dp_bs_mul_src
  wire :reg2dp_bs_relu_bypass
  wire :reg2dp_channel, width: 13
  wire :reg2dp_cvt_offset, width: 32
  wire :reg2dp_cvt_scale, width: 16
  wire :reg2dp_cvt_shift, width: 6
  wire :reg2dp_dst_base_addr_high, width: 32
  wire :reg2dp_dst_base_addr_low, width: 32
  wire :reg2dp_dst_batch_stride, width: 32
  wire :reg2dp_dst_line_stride, width: 32
  wire :reg2dp_dst_ram_type
  wire :reg2dp_dst_surface_stride, width: 32
  wire :reg2dp_ecore_slcg_op_en
  wire :reg2dp_nan_to_zero
  wire :reg2dp_ncore_slcg_op_en
  wire :reg2dp_op_en
  wire :reg2dp_out_precision, width: 2
  wire :reg2dp_output_dst
  wire :reg2dp_perf_dma_en
  wire :reg2dp_perf_lut_en
  wire :reg2dp_perf_sat_en
  wire :reg2dp_proc_precision, width: 2
  wire :reg2dp_wdma_slcg_op_en
  wire :reg2dp_width, width: 13
  wire :reg2dp_winograd
  wire :sdp_mrdma2cmux_pd, width: 258
  wire :sdp_mrdma2cmux_ready
  wire :sdp_mrdma2cmux_valid
  wire :sdp_dp2wdma_ready
  wire :sdp_dp2wdma_valid
  wire :sdp_dp2wdma_pd, width: 64
  wire :sdp_brdma2dp_alu_pd, width: 129
  wire :sdp_brdma2dp_alu_ready
  wire :sdp_brdma2dp_alu_valid
  wire :sdp_brdma2dp_mul_pd, width: 129
  wire :sdp_brdma2dp_mul_ready
  wire :sdp_brdma2dp_mul_valid
  wire :sdp_nrdma2dp_alu_pd, width: 129
  wire :sdp_nrdma2dp_alu_ready
  wire :sdp_nrdma2dp_alu_valid
  wire :sdp_nrdma2dp_mul_pd, width: 129
  wire :sdp_nrdma2dp_mul_ready
  wire :sdp_nrdma2dp_mul_valid
  wire :u_rdma_sdp_b2mcif_rd_req_pd, width: 47
  wire :u_rdma_sdp_n2mcif_rd_req_pd, width: 47
  wire :u_rdma_sdp2mcif_rd_req_pd, width: 47
  wire :u_rdma_sdp_brdma2dp_alu_pd, width: 129
  wire :u_rdma_sdp_brdma2dp_mul_pd, width: 129
  wire :u_rdma_sdp_nrdma2dp_alu_pd, width: 129
  wire :u_rdma_sdp_nrdma2dp_mul_pd, width: 129
  wire :u_rdma_sdp_mrdma2cmux_pd, width: 258
  wire :u_rdma_sdp_rdma2csb_resp_pd, width: 34
  wire :u_wdma_reg2dp_dst_base_addr_low, width: 29
  wire :u_wdma_reg2dp_dst_batch_stride, width: 29
  wire :u_wdma_reg2dp_dst_line_stride, width: 29
  wire :u_wdma_reg2dp_dst_surface_stride, width: 29
  wire :u_wdma_reg2dp_ew_alu_algo, width: 2
  wire :u_wdma_reg2dp_ew_alu_bypass
  wire :u_wdma_reg2dp_ew_bypass
  wire :u_wdma_dp2reg_status_nan_output_num, width: 32
  wire :u_wdma_dp2reg_wdma_stall, width: 32
  wire :u_wdma_sdp2mcif_wr_req_pd, width: 66
  wire :u_wdma_sdp2glb_done_intr_pd, width: 2
  wire :u_core_dp2reg_out_saturation, width: 32
  wire :u_core_sdp2pdp_pd, width: 8
  wire :u_core_sdp_dp2wdma_pd, width: 64
  wire :u_reg_dp2reg_lut_hybrid, width: 32
  wire :u_reg_dp2reg_lut_int_data, width: 16
  wire :u_reg_dp2reg_lut_le_hit, width: 32
  wire :u_reg_dp2reg_lut_lo_hit, width: 32
  wire :u_reg_dp2reg_lut_oflow, width: 32
  wire :u_reg_dp2reg_lut_uflow, width: 32
  wire :u_reg_dp2reg_status_inf_input_num, width: 32
  wire :u_reg_dp2reg_status_nan_input_num, width: 32
  wire :u_reg_reg2dp_batch_number, width: 5
  wire :u_reg_reg2dp_bn_alu_algo, width: 2
  wire :u_reg_reg2dp_bn_alu_operand, width: 16
  wire :u_reg_reg2dp_bn_alu_shift_value, width: 6
  wire :u_reg_reg2dp_bn_mul_operand, width: 16
  wire :u_reg_reg2dp_bn_mul_shift_value, width: 8
  wire :u_reg_reg2dp_bs_alu_algo, width: 2
  wire :u_reg_reg2dp_bs_alu_operand, width: 16
  wire :u_reg_reg2dp_bs_alu_shift_value, width: 6
  wire :u_reg_reg2dp_bs_mul_operand, width: 16
  wire :u_reg_reg2dp_bs_mul_shift_value, width: 8
  wire :u_reg_reg2dp_channel, width: 13
  wire :u_reg_reg2dp_cvt_offset, width: 32
  wire :u_reg_reg2dp_cvt_scale, width: 16
  wire :u_reg_reg2dp_cvt_shift, width: 6
  wire :u_reg_reg2dp_dst_base_addr_high, width: 32
  wire :u_reg_reg2dp_dst_base_addr_low, width: 32
  wire :u_reg_reg2dp_dst_batch_stride, width: 32
  wire :u_reg_reg2dp_dst_line_stride, width: 32
  wire :u_reg_reg2dp_dst_surface_stride, width: 32
  wire :u_reg_reg2dp_height, width: 13
  wire :u_reg_reg2dp_out_precision, width: 2
  wire :u_reg_reg2dp_proc_precision, width: 2
  wire :u_reg_reg2dp_width, width: 13
  wire :u_reg_sdp2csb_resp_pd, width: 34

  instance :u_rdma, NvNvdlaSdpRdma
  port :nvdla_core_clk => [:u_rdma, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_rdma, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_rdma, :pwrbus_ram_pd]
  port :dla_clk_ovr_on_sync => [:u_rdma, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_rdma, :global_clk_ovr_on_sync]
  port :tmc2slcg_disable_clock_gating => [:u_rdma, :tmc2slcg_disable_clock_gating]
  port [:u_rdma, :sdp_b2mcif_rd_cdt_lat_fifo_pop] => :sdp_b2mcif_rd_cdt_lat_fifo_pop
  port [:u_rdma, :sdp_b2mcif_rd_req_pd] => :u_rdma_sdp_b2mcif_rd_req_pd
  port [:u_rdma, :sdp_b2mcif_rd_req_valid] => :sdp_b2mcif_rd_req_valid
  port :sdp_b2mcif_rd_req_ready => [:u_rdma, :sdp_b2mcif_rd_req_ready]
  port :mcif2sdp_b_rd_rsp_pd => [:u_rdma, :mcif2sdp_b_rd_rsp_pd]
  port :mcif2sdp_b_rd_rsp_valid => [:u_rdma, :mcif2sdp_b_rd_rsp_valid]
  port [:u_rdma, :mcif2sdp_b_rd_rsp_ready] => :mcif2sdp_b_rd_rsp_ready
  port [:u_rdma, :sdp_n2mcif_rd_cdt_lat_fifo_pop] => :sdp_n2mcif_rd_cdt_lat_fifo_pop
  port [:u_rdma, :sdp_n2mcif_rd_req_pd] => :u_rdma_sdp_n2mcif_rd_req_pd
  port [:u_rdma, :sdp_n2mcif_rd_req_valid] => :sdp_n2mcif_rd_req_valid
  port :sdp_n2mcif_rd_req_ready => [:u_rdma, :sdp_n2mcif_rd_req_ready]
  port :mcif2sdp_n_rd_rsp_pd => [:u_rdma, :mcif2sdp_n_rd_rsp_pd]
  port :mcif2sdp_n_rd_rsp_valid => [:u_rdma, :mcif2sdp_n_rd_rsp_valid]
  port [:u_rdma, :mcif2sdp_n_rd_rsp_ready] => :mcif2sdp_n_rd_rsp_ready
  port [:u_rdma, :sdp2mcif_rd_cdt_lat_fifo_pop] => :sdp2mcif_rd_cdt_lat_fifo_pop
  port [:u_rdma, :sdp2mcif_rd_req_pd] => :u_rdma_sdp2mcif_rd_req_pd
  port [:u_rdma, :sdp2mcif_rd_req_valid] => :sdp2mcif_rd_req_valid
  port :sdp2mcif_rd_req_ready => [:u_rdma, :sdp2mcif_rd_req_ready]
  port :mcif2sdp_rd_rsp_pd => [:u_rdma, :mcif2sdp_rd_rsp_pd]
  port :mcif2sdp_rd_rsp_valid => [:u_rdma, :mcif2sdp_rd_rsp_valid]
  port [:u_rdma, :mcif2sdp_rd_rsp_ready] => :mcif2sdp_rd_rsp_ready
  port :sdp_brdma2dp_alu_ready => [:u_rdma, :sdp_brdma2dp_alu_ready]
  port :sdp_brdma2dp_mul_ready => [:u_rdma, :sdp_brdma2dp_mul_ready]
  port [:u_rdma, :sdp_brdma2dp_alu_pd] => :u_rdma_sdp_brdma2dp_alu_pd
  port [:u_rdma, :sdp_brdma2dp_alu_valid] => :sdp_brdma2dp_alu_valid
  port [:u_rdma, :sdp_brdma2dp_mul_pd] => :u_rdma_sdp_brdma2dp_mul_pd
  port [:u_rdma, :sdp_brdma2dp_mul_valid] => :sdp_brdma2dp_mul_valid
  port :sdp_nrdma2dp_alu_ready => [:u_rdma, :sdp_nrdma2dp_alu_ready]
  port :sdp_nrdma2dp_mul_ready => [:u_rdma, :sdp_nrdma2dp_mul_ready]
  port [:u_rdma, :sdp_nrdma2dp_alu_pd] => :u_rdma_sdp_nrdma2dp_alu_pd
  port [:u_rdma, :sdp_nrdma2dp_alu_valid] => :sdp_nrdma2dp_alu_valid
  port [:u_rdma, :sdp_nrdma2dp_mul_pd] => :u_rdma_sdp_nrdma2dp_mul_pd
  port [:u_rdma, :sdp_nrdma2dp_mul_valid] => :sdp_nrdma2dp_mul_valid
  port :sdp_mrdma2cmux_ready => [:u_rdma, :sdp_mrdma2cmux_ready]
  port [:u_rdma, :sdp_mrdma2cmux_pd] => :u_rdma_sdp_mrdma2cmux_pd
  port [:u_rdma, :sdp_mrdma2cmux_valid] => :sdp_mrdma2cmux_valid
  port :csb2sdp_rdma_req_pd => [:u_rdma, :csb2sdp_rdma_req_pd]
  port :csb2sdp_rdma_req_pvld => [:u_rdma, :csb2sdp_rdma_req_pvld]
  port [:u_rdma, :csb2sdp_rdma_req_prdy] => :csb2sdp_rdma_req_prdy
  port [:u_rdma, :sdp_rdma2csb_resp_pd] => :u_rdma_sdp_rdma2csb_resp_pd
  port [:u_rdma, :sdp_rdma2csb_resp_valid] => :sdp_rdma2csb_resp_valid

  instance :u_wdma, NvNvdlaSdpWdma
  port :nvdla_core_clk => [:u_wdma, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_wdma, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_wdma, :pwrbus_ram_pd]
  port :dla_clk_ovr_on_sync => [:u_wdma, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_wdma, :global_clk_ovr_on_sync]
  port :tmc2slcg_disable_clock_gating => [:u_wdma, :tmc2slcg_disable_clock_gating]
  port :reg2dp_batch_number => [:u_wdma, :reg2dp_batch_number]
  port :reg2dp_channel => [:u_wdma, :reg2dp_channel]
  port :reg2dp_dst_base_addr_high => [:u_wdma, :reg2dp_dst_base_addr_high]
  port :u_wdma_reg2dp_dst_base_addr_low => [:u_wdma, :reg2dp_dst_base_addr_low]
  port :u_wdma_reg2dp_dst_batch_stride => [:u_wdma, :reg2dp_dst_batch_stride]
  port :u_wdma_reg2dp_dst_line_stride => [:u_wdma, :reg2dp_dst_line_stride]
  port :reg2dp_dst_ram_type => [:u_wdma, :reg2dp_dst_ram_type]
  port :u_wdma_reg2dp_dst_surface_stride => [:u_wdma, :reg2dp_dst_surface_stride]
  port :u_wdma_reg2dp_ew_alu_algo => [:u_wdma, :reg2dp_ew_alu_algo]
  port :u_wdma_reg2dp_ew_alu_bypass => [:u_wdma, :reg2dp_ew_alu_bypass]
  port :u_wdma_reg2dp_ew_bypass => [:u_wdma, :reg2dp_ew_bypass]
  port :reg2dp_height => [:u_wdma, :reg2dp_height]
  port :reg2dp_interrupt_ptr => [:u_wdma, :reg2dp_interrupt_ptr]
  port :reg2dp_op_en => [:u_wdma, :reg2dp_op_en]
  port :reg2dp_out_precision => [:u_wdma, :reg2dp_out_precision]
  port :reg2dp_output_dst => [:u_wdma, :reg2dp_output_dst]
  port :reg2dp_perf_dma_en => [:u_wdma, :reg2dp_perf_dma_en]
  port :reg2dp_proc_precision => [:u_wdma, :reg2dp_proc_precision]
  port :reg2dp_wdma_slcg_op_en => [:u_wdma, :reg2dp_wdma_slcg_op_en]
  port :reg2dp_width => [:u_wdma, :reg2dp_width]
  port :reg2dp_winograd => [:u_wdma, :reg2dp_winograd]
  port [:u_wdma, :dp2reg_done] => :dp2reg_done
  port [:u_wdma, :dp2reg_status_nan_output_num] => :u_wdma_dp2reg_status_nan_output_num
  port [:u_wdma, :dp2reg_status_unequal] => :dp2reg_status_unequal
  port [:u_wdma, :dp2reg_wdma_stall] => :u_wdma_dp2reg_wdma_stall
  port :sdp_dp2wdma_pd => [:u_wdma, :sdp_dp2wdma_pd]
  port :sdp_dp2wdma_valid => [:u_wdma, :sdp_dp2wdma_valid]
  port [:u_wdma, :sdp_dp2wdma_ready] => :sdp_dp2wdma_ready
  port [:u_wdma, :sdp2mcif_wr_req_pd] => :u_wdma_sdp2mcif_wr_req_pd
  port [:u_wdma, :sdp2mcif_wr_req_valid] => :sdp2mcif_wr_req_valid
  port :sdp2mcif_wr_req_ready => [:u_wdma, :sdp2mcif_wr_req_ready]
  port :mcif2sdp_wr_rsp_complete => [:u_wdma, :mcif2sdp_wr_rsp_complete]
  port [:u_wdma, :sdp2glb_done_intr_pd] => :u_wdma_sdp2glb_done_intr_pd

  instance :u_core, NvNvdlaSdpCore
  port :nvdla_core_clk => [:u_core, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_core, :nvdla_core_rstn]
  port :cacc2sdp_pd => [:u_core, :cacc2sdp_pd]
  port :cacc2sdp_valid => [:u_core, :cacc2sdp_valid]
  port [:u_core, :cacc2sdp_ready] => :cacc2sdp_ready
  port :dla_clk_ovr_on_sync => [:u_core, :dla_clk_ovr_on_sync]
  port :dp2reg_done => [:u_core, :dp2reg_done]
  port :global_clk_ovr_on_sync => [:u_core, :global_clk_ovr_on_sync]
  port :pwrbus_ram_pd => [:u_core, :pwrbus_ram_pd]
  port :tmc2slcg_disable_clock_gating => [:u_core, :tmc2slcg_disable_clock_gating]
  port :reg2dp_bcore_slcg_op_en => [:u_core, :reg2dp_bcore_slcg_op_en]
  port :reg2dp_flying_mode => [:u_core, :reg2dp_flying_mode]
  port :reg2dp_bn_alu_algo => [:u_core, :reg2dp_bn_alu_algo]
  port :reg2dp_bn_alu_bypass => [:u_core, :reg2dp_bn_alu_bypass]
  port :reg2dp_bn_alu_operand => [:u_core, :reg2dp_bn_alu_operand]
  port :reg2dp_bn_alu_shift_value => [:u_core, :reg2dp_bn_alu_shift_value]
  port :reg2dp_bn_alu_src => [:u_core, :reg2dp_bn_alu_src]
  port :reg2dp_bn_bypass => [:u_core, :reg2dp_bn_bypass]
  port :reg2dp_bn_mul_bypass => [:u_core, :reg2dp_bn_mul_bypass]
  port :reg2dp_bn_mul_operand => [:u_core, :reg2dp_bn_mul_operand]
  port :reg2dp_bn_mul_prelu => [:u_core, :reg2dp_bn_mul_prelu]
  port :reg2dp_bn_mul_shift_value => [:u_core, :reg2dp_bn_mul_shift_value]
  port :reg2dp_bn_mul_src => [:u_core, :reg2dp_bn_mul_src]
  port :reg2dp_bn_relu_bypass => [:u_core, :reg2dp_bn_relu_bypass]
  port :reg2dp_bs_alu_algo => [:u_core, :reg2dp_bs_alu_algo]
  port :reg2dp_bs_alu_bypass => [:u_core, :reg2dp_bs_alu_bypass]
  port :reg2dp_bs_alu_operand => [:u_core, :reg2dp_bs_alu_operand]
  port :reg2dp_bs_alu_shift_value => [:u_core, :reg2dp_bs_alu_shift_value]
  port :reg2dp_bs_alu_src => [:u_core, :reg2dp_bs_alu_src]
  port :reg2dp_bs_bypass => [:u_core, :reg2dp_bs_bypass]
  port :reg2dp_bs_mul_bypass => [:u_core, :reg2dp_bs_mul_bypass]
  port :reg2dp_bs_mul_operand => [:u_core, :reg2dp_bs_mul_operand]
  port :reg2dp_bs_mul_prelu => [:u_core, :reg2dp_bs_mul_prelu]
  port :reg2dp_bs_mul_shift_value => [:u_core, :reg2dp_bs_mul_shift_value]
  port :reg2dp_bs_mul_src => [:u_core, :reg2dp_bs_mul_src]
  port :reg2dp_bs_relu_bypass => [:u_core, :reg2dp_bs_relu_bypass]
  port :reg2dp_cvt_offset => [:u_core, :reg2dp_cvt_offset]
  port :reg2dp_cvt_scale => [:u_core, :reg2dp_cvt_scale]
  port :reg2dp_cvt_shift => [:u_core, :reg2dp_cvt_shift]
  port :reg2dp_ecore_slcg_op_en => [:u_core, :reg2dp_ecore_slcg_op_en]
  port :reg2dp_nan_to_zero => [:u_core, :reg2dp_nan_to_zero]
  port :reg2dp_ncore_slcg_op_en => [:u_core, :reg2dp_ncore_slcg_op_en]
  port :reg2dp_op_en => [:u_core, :reg2dp_op_en]
  port :reg2dp_out_precision => [:u_core, :reg2dp_out_precision]
  port :reg2dp_output_dst => [:u_core, :reg2dp_output_dst]
  port :reg2dp_perf_lut_en => [:u_core, :reg2dp_perf_lut_en]
  port :reg2dp_perf_sat_en => [:u_core, :reg2dp_perf_sat_en]
  port :reg2dp_proc_precision => [:u_core, :reg2dp_proc_precision]
  port [:u_core, :dp2reg_out_saturation] => :u_core_dp2reg_out_saturation
  port :sdp_brdma2dp_alu_pd => [:u_core, :sdp_brdma2dp_alu_pd]
  port :sdp_brdma2dp_alu_valid => [:u_core, :sdp_brdma2dp_alu_valid]
  port [:u_core, :sdp_brdma2dp_alu_ready] => :sdp_brdma2dp_alu_ready
  port :sdp_brdma2dp_mul_pd => [:u_core, :sdp_brdma2dp_mul_pd]
  port :sdp_brdma2dp_mul_valid => [:u_core, :sdp_brdma2dp_mul_valid]
  port [:u_core, :sdp_brdma2dp_mul_ready] => :sdp_brdma2dp_mul_ready
  port :sdp_nrdma2dp_alu_pd => [:u_core, :sdp_nrdma2dp_alu_pd]
  port :sdp_nrdma2dp_alu_valid => [:u_core, :sdp_nrdma2dp_alu_valid]
  port [:u_core, :sdp_nrdma2dp_alu_ready] => :sdp_nrdma2dp_alu_ready
  port :sdp_nrdma2dp_mul_pd => [:u_core, :sdp_nrdma2dp_mul_pd]
  port :sdp_nrdma2dp_mul_valid => [:u_core, :sdp_nrdma2dp_mul_valid]
  port [:u_core, :sdp_nrdma2dp_mul_ready] => :sdp_nrdma2dp_mul_ready
  port :sdp_mrdma2cmux_pd => [:u_core, :sdp_mrdma2cmux_pd]
  port :sdp_mrdma2cmux_valid => [:u_core, :sdp_mrdma2cmux_valid]
  port [:u_core, :sdp_mrdma2cmux_ready] => :sdp_mrdma2cmux_ready
  port [:u_core, :sdp2pdp_pd] => :u_core_sdp2pdp_pd
  port [:u_core, :sdp2pdp_valid] => :sdp2pdp_valid
  port :sdp2pdp_ready => [:u_core, :sdp2pdp_ready]
  port [:u_core, :sdp_dp2wdma_pd] => :u_core_sdp_dp2wdma_pd
  port [:u_core, :sdp_dp2wdma_valid] => :sdp_dp2wdma_valid
  port :sdp_dp2wdma_ready => [:u_core, :sdp_dp2wdma_ready]

  instance :u_reg, NvNvdlaSdpReg
  port :nvdla_core_clk => [:u_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_reg, :nvdla_core_rstn]
  port :csb2sdp_req_pd => [:u_reg, :csb2sdp_req_pd]
  port :csb2sdp_req_pvld => [:u_reg, :csb2sdp_req_pvld]
  port :dp2reg_done => [:u_reg, :dp2reg_done]
  port :u_reg_dp2reg_lut_hybrid => [:u_reg, :dp2reg_lut_hybrid]
  port :u_reg_dp2reg_lut_int_data => [:u_reg, :dp2reg_lut_int_data]
  port :u_reg_dp2reg_lut_le_hit => [:u_reg, :dp2reg_lut_le_hit]
  port :u_reg_dp2reg_lut_lo_hit => [:u_reg, :dp2reg_lut_lo_hit]
  port :u_reg_dp2reg_lut_oflow => [:u_reg, :dp2reg_lut_oflow]
  port :u_reg_dp2reg_lut_uflow => [:u_reg, :dp2reg_lut_uflow]
  port :dp2reg_out_saturation => [:u_reg, :dp2reg_out_saturation]
  port :u_reg_dp2reg_status_inf_input_num => [:u_reg, :dp2reg_status_inf_input_num]
  port :u_reg_dp2reg_status_nan_input_num => [:u_reg, :dp2reg_status_nan_input_num]
  port :dp2reg_status_nan_output_num => [:u_reg, :dp2reg_status_nan_output_num]
  port :dp2reg_status_unequal => [:u_reg, :dp2reg_status_unequal]
  port :dp2reg_wdma_stall => [:u_reg, :dp2reg_wdma_stall]
  port [:u_reg, :csb2sdp_req_prdy] => :csb2sdp_req_prdy
  port [:u_reg, :reg2dp_batch_number] => :u_reg_reg2dp_batch_number
  port [:u_reg, :reg2dp_bcore_slcg_op_en] => :reg2dp_bcore_slcg_op_en
  port [:u_reg, :reg2dp_bn_alu_algo] => :u_reg_reg2dp_bn_alu_algo
  port [:u_reg, :reg2dp_bn_alu_bypass] => :reg2dp_bn_alu_bypass
  port [:u_reg, :reg2dp_bn_alu_operand] => :u_reg_reg2dp_bn_alu_operand
  port [:u_reg, :reg2dp_bn_alu_shift_value] => :u_reg_reg2dp_bn_alu_shift_value
  port [:u_reg, :reg2dp_bn_alu_src] => :reg2dp_bn_alu_src
  port [:u_reg, :reg2dp_bn_bypass] => :reg2dp_bn_bypass
  port [:u_reg, :reg2dp_bn_mul_bypass] => :reg2dp_bn_mul_bypass
  port [:u_reg, :reg2dp_bn_mul_operand] => :u_reg_reg2dp_bn_mul_operand
  port [:u_reg, :reg2dp_bn_mul_prelu] => :reg2dp_bn_mul_prelu
  port [:u_reg, :reg2dp_bn_mul_shift_value] => :u_reg_reg2dp_bn_mul_shift_value
  port [:u_reg, :reg2dp_bn_mul_src] => :reg2dp_bn_mul_src
  port [:u_reg, :reg2dp_bn_relu_bypass] => :reg2dp_bn_relu_bypass
  port [:u_reg, :reg2dp_bs_alu_algo] => :u_reg_reg2dp_bs_alu_algo
  port [:u_reg, :reg2dp_bs_alu_bypass] => :reg2dp_bs_alu_bypass
  port [:u_reg, :reg2dp_bs_alu_operand] => :u_reg_reg2dp_bs_alu_operand
  port [:u_reg, :reg2dp_bs_alu_shift_value] => :u_reg_reg2dp_bs_alu_shift_value
  port [:u_reg, :reg2dp_bs_alu_src] => :reg2dp_bs_alu_src
  port [:u_reg, :reg2dp_bs_bypass] => :reg2dp_bs_bypass
  port [:u_reg, :reg2dp_bs_mul_bypass] => :reg2dp_bs_mul_bypass
  port [:u_reg, :reg2dp_bs_mul_operand] => :u_reg_reg2dp_bs_mul_operand
  port [:u_reg, :reg2dp_bs_mul_prelu] => :reg2dp_bs_mul_prelu
  port [:u_reg, :reg2dp_bs_mul_shift_value] => :u_reg_reg2dp_bs_mul_shift_value
  port [:u_reg, :reg2dp_bs_mul_src] => :reg2dp_bs_mul_src
  port [:u_reg, :reg2dp_bs_relu_bypass] => :reg2dp_bs_relu_bypass
  port [:u_reg, :reg2dp_channel] => :u_reg_reg2dp_channel
  port [:u_reg, :reg2dp_cvt_offset] => :u_reg_reg2dp_cvt_offset
  port [:u_reg, :reg2dp_cvt_scale] => :u_reg_reg2dp_cvt_scale
  port [:u_reg, :reg2dp_cvt_shift] => :u_reg_reg2dp_cvt_shift
  port [:u_reg, :reg2dp_dst_base_addr_high] => :u_reg_reg2dp_dst_base_addr_high
  port [:u_reg, :reg2dp_dst_base_addr_low] => :u_reg_reg2dp_dst_base_addr_low
  port [:u_reg, :reg2dp_dst_batch_stride] => :u_reg_reg2dp_dst_batch_stride
  port [:u_reg, :reg2dp_dst_line_stride] => :u_reg_reg2dp_dst_line_stride
  port [:u_reg, :reg2dp_dst_ram_type] => :reg2dp_dst_ram_type
  port [:u_reg, :reg2dp_dst_surface_stride] => :u_reg_reg2dp_dst_surface_stride
  port [:u_reg, :reg2dp_ecore_slcg_op_en] => :reg2dp_ecore_slcg_op_en
  port [:u_reg, :reg2dp_flying_mode] => :reg2dp_flying_mode
  port [:u_reg, :reg2dp_height] => :u_reg_reg2dp_height
  port [:u_reg, :reg2dp_interrupt_ptr] => :reg2dp_interrupt_ptr
  port [:u_reg, :reg2dp_nan_to_zero] => :reg2dp_nan_to_zero
  port [:u_reg, :reg2dp_ncore_slcg_op_en] => :reg2dp_ncore_slcg_op_en
  port [:u_reg, :reg2dp_op_en] => :reg2dp_op_en
  port [:u_reg, :reg2dp_out_precision] => :u_reg_reg2dp_out_precision
  port [:u_reg, :reg2dp_output_dst] => :reg2dp_output_dst
  port [:u_reg, :reg2dp_perf_dma_en] => :reg2dp_perf_dma_en
  port [:u_reg, :reg2dp_perf_lut_en] => :reg2dp_perf_lut_en
  port [:u_reg, :reg2dp_perf_sat_en] => :reg2dp_perf_sat_en
  port [:u_reg, :reg2dp_proc_precision] => :u_reg_reg2dp_proc_precision
  port [:u_reg, :reg2dp_wdma_slcg_op_en] => :reg2dp_wdma_slcg_op_en
  port [:u_reg, :reg2dp_width] => :u_reg_reg2dp_width
  port [:u_reg, :reg2dp_winograd] => :reg2dp_winograd
  port [:u_reg, :sdp2csb_resp_pd] => :u_reg_sdp2csb_resp_pd
  port [:u_reg, :sdp2csb_resp_valid] => :sdp2csb_resp_valid

  behavior do
    sdp_b2mcif_rd_req_pd <= u_rdma_sdp_b2mcif_rd_req_pd
    sdp_n2mcif_rd_req_pd <= u_rdma_sdp_n2mcif_rd_req_pd
    sdp2mcif_rd_req_pd <= u_rdma_sdp2mcif_rd_req_pd
    sdp_brdma2dp_alu_pd <= u_rdma_sdp_brdma2dp_alu_pd
    sdp_brdma2dp_mul_pd <= u_rdma_sdp_brdma2dp_mul_pd
    sdp_nrdma2dp_alu_pd <= u_rdma_sdp_nrdma2dp_alu_pd
    sdp_nrdma2dp_mul_pd <= u_rdma_sdp_nrdma2dp_mul_pd
    sdp_mrdma2cmux_pd <= u_rdma_sdp_mrdma2cmux_pd
    sdp_rdma2csb_resp_pd <= u_rdma_sdp_rdma2csb_resp_pd
    u_wdma_reg2dp_dst_base_addr_low <= reg2dp_dst_base_addr_low[31..3]
    u_wdma_reg2dp_dst_batch_stride <= reg2dp_dst_batch_stride[31..3]
    u_wdma_reg2dp_dst_line_stride <= reg2dp_dst_line_stride[31..3]
    u_wdma_reg2dp_dst_surface_stride <= reg2dp_dst_surface_stride[31..3]
    u_wdma_reg2dp_ew_alu_algo <= lit(0, width: 2)
    u_wdma_reg2dp_ew_alu_bypass <= lit(1, width: 1)
    u_wdma_reg2dp_ew_bypass <= lit(1, width: 1)
    dp2reg_status_nan_output_num <= u_wdma_dp2reg_status_nan_output_num
    dp2reg_wdma_stall <= u_wdma_dp2reg_wdma_stall
    sdp2mcif_wr_req_pd <= u_wdma_sdp2mcif_wr_req_pd
    sdp2glb_done_intr_pd <= u_wdma_sdp2glb_done_intr_pd
    dp2reg_out_saturation <= u_core_dp2reg_out_saturation
    sdp2pdp_pd <= u_core_sdp2pdp_pd
    sdp_dp2wdma_pd <= u_core_sdp_dp2wdma_pd
    u_reg_dp2reg_lut_hybrid <= lit(0, width: 32)
    u_reg_dp2reg_lut_int_data <= lit(0, width: 16)
    u_reg_dp2reg_lut_le_hit <= lit(0, width: 32)
    u_reg_dp2reg_lut_lo_hit <= lit(0, width: 32)
    u_reg_dp2reg_lut_oflow <= lit(0, width: 32)
    u_reg_dp2reg_lut_uflow <= lit(0, width: 32)
    u_reg_dp2reg_status_inf_input_num <= lit(0, width: 32)
    u_reg_dp2reg_status_nan_input_num <= lit(0, width: 32)
    reg2dp_batch_number <= u_reg_reg2dp_batch_number
    reg2dp_bn_alu_algo <= u_reg_reg2dp_bn_alu_algo
    reg2dp_bn_alu_operand <= u_reg_reg2dp_bn_alu_operand
    reg2dp_bn_alu_shift_value <= u_reg_reg2dp_bn_alu_shift_value
    reg2dp_bn_mul_operand <= u_reg_reg2dp_bn_mul_operand
    reg2dp_bn_mul_shift_value <= u_reg_reg2dp_bn_mul_shift_value
    reg2dp_bs_alu_algo <= u_reg_reg2dp_bs_alu_algo
    reg2dp_bs_alu_operand <= u_reg_reg2dp_bs_alu_operand
    reg2dp_bs_alu_shift_value <= u_reg_reg2dp_bs_alu_shift_value
    reg2dp_bs_mul_operand <= u_reg_reg2dp_bs_mul_operand
    reg2dp_bs_mul_shift_value <= u_reg_reg2dp_bs_mul_shift_value
    reg2dp_channel <= u_reg_reg2dp_channel
    reg2dp_cvt_offset <= u_reg_reg2dp_cvt_offset
    reg2dp_cvt_scale <= u_reg_reg2dp_cvt_scale
    reg2dp_cvt_shift <= u_reg_reg2dp_cvt_shift
    reg2dp_dst_base_addr_high <= u_reg_reg2dp_dst_base_addr_high
    reg2dp_dst_base_addr_low <= u_reg_reg2dp_dst_base_addr_low
    reg2dp_dst_batch_stride <= u_reg_reg2dp_dst_batch_stride
    reg2dp_dst_line_stride <= u_reg_reg2dp_dst_line_stride
    reg2dp_dst_surface_stride <= u_reg_reg2dp_dst_surface_stride
    reg2dp_height <= u_reg_reg2dp_height
    reg2dp_out_precision <= u_reg_reg2dp_out_precision
    reg2dp_proc_precision <= u_reg_reg2dp_proc_precision
    reg2dp_width <= u_reg_reg2dp_width
    sdp2csb_resp_pd <= u_reg_sdp2csb_resp_pd
  end
end
