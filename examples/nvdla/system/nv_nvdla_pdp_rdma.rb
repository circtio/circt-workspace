# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_rdma.v:2 (fixed configuration)
class NvNvdlaPdpRdma < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_PDP_rdma"
  end

  input :csb2pdp_rdma_req_pd, width: 63
  input :csb2pdp_rdma_req_pvld
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :mcif2pdp_rd_rsp_pd, width: 65
  input :mcif2pdp_rd_rsp_valid
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pdp2mcif_rd_req_ready
  input :pdp_rdma2dp_ready
  input :pwrbus_ram_pd, width: 32
  input :tmc2slcg_disable_clock_gating
  output :csb2pdp_rdma_req_prdy
  output :mcif2pdp_rd_rsp_ready
  output :pdp2mcif_rd_cdt_lat_fifo_pop
  output :pdp2mcif_rd_req_pd, width: 47
  output :pdp2mcif_rd_req_valid
  output :pdp_rdma2csb_resp_pd, width: 34
  output :pdp_rdma2csb_resp_valid
  output :pdp_rdma2dp_pd, width: 22
  output :pdp_rdma2dp_valid
  output :rdma2wdma_done

  wire :cq2eg_pd, width: 18
  wire :cq2eg_prdy
  wire :cq2eg_pvld
  wire :dp2reg_d0_perf_read_stall, width: 32
  wire :dp2reg_d1_perf_read_stall, width: 32
  wire :dp2reg_done
  wire :eg2ig_done
  wire :ig2cq_pd, width: 18
  wire :ig2cq_prdy
  wire :ig2cq_pvld
  wire :nvdla_op_gated_clk
  wire :reg2dp_cube_in_channel, width: 13
  wire :reg2dp_cube_in_height, width: 13
  wire :reg2dp_cube_in_width, width: 13
  wire :reg2dp_cya, width: 32
  wire :reg2dp_dma_en
  wire :reg2dp_flying_mode
  wire :reg2dp_input_data, width: 2
  wire :reg2dp_kernel_stride_width, width: 4
  wire :reg2dp_kernel_width, width: 4
  wire :reg2dp_op_en
  wire :reg2dp_pad_width, width: 4
  wire :reg2dp_partial_width_in_first, width: 10
  wire :reg2dp_partial_width_in_last, width: 10
  wire :reg2dp_partial_width_in_mid, width: 10
  wire :reg2dp_split_num, width: 8
  wire :reg2dp_src_base_addr_high, width: 32
  wire :reg2dp_src_base_addr_low, width: 32
  wire :reg2dp_src_line_stride, width: 32
  wire :reg2dp_src_ram_type
  wire :reg2dp_src_surface_stride, width: 32
  wire :reg2dp_surf_stride, width: 32
  wire :slcg_op_en
  wire :u_ig_dp2reg_d0_perf_read_stall, width: 32
  wire :u_ig_dp2reg_d1_perf_read_stall, width: 32
  wire :u_ig_ig2cq_pd, width: 18
  wire :u_ig_reg2dp_surf_stride, width: 32
  wire :u_cq_cq2eg_pd, width: 18
  wire :u_reg_pdp_rdma2csb_resp_pd, width: 34
  wire :u_reg_reg2dp_cube_in_channel, width: 13
  wire :u_reg_reg2dp_cube_in_height, width: 13
  wire :u_reg_reg2dp_cube_in_width, width: 13
  wire :u_reg_reg2dp_cya, width: 32
  wire :u_reg_reg2dp_input_data, width: 2
  wire :u_reg_reg2dp_kernel_stride_width, width: 4
  wire :u_reg_reg2dp_kernel_width, width: 4
  wire :u_reg_reg2dp_pad_width, width: 4
  wire :u_reg_reg2dp_partial_width_in_first, width: 10
  wire :u_reg_reg2dp_partial_width_in_last, width: 10
  wire :u_reg_reg2dp_partial_width_in_mid, width: 10
  wire :u_reg_reg2dp_split_num, width: 8
  wire :u_reg_reg2dp_src_base_addr_high, width: 32
  wire :u_reg_reg2dp_src_base_addr_low, width: 32
  wire :u_reg_reg2dp_src_line_stride, width: 32
  wire :u_reg_reg2dp_src_surface_stride, width: 32

  instance :u_slcg, NvNvdlaPdpSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg, :nvdla_core_rstn]
  port :slcg_op_en => [:u_slcg, :slcg_en_src]
  port :tmc2slcg_disable_clock_gating => [:u_slcg, :tmc2slcg_disable_clock_gating]
  port [:u_slcg, :nvdla_core_gated_clk] => :nvdla_op_gated_clk

  instance :u_ig, NvNvdlaPdpRdmaIg
  port :nvdla_op_gated_clk => [:u_ig, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_ig, :nvdla_core_rstn]
  port :eg2ig_done => [:u_ig, :eg2ig_done]
  port :ig2cq_prdy => [:u_ig, :ig2cq_prdy]
  port :pdp2mcif_rd_req_ready => [:u_ig, :pdp2mcif_rd_req_ready]
  port :reg2dp_cube_in_channel => [:u_ig, :reg2dp_cube_in_channel]
  port :reg2dp_cube_in_height => [:u_ig, :reg2dp_cube_in_height]
  port :reg2dp_cube_in_width => [:u_ig, :reg2dp_cube_in_width]
  port :reg2dp_dma_en => [:u_ig, :reg2dp_dma_en]
  port :reg2dp_kernel_stride_width => [:u_ig, :reg2dp_kernel_stride_width]
  port :reg2dp_kernel_width => [:u_ig, :reg2dp_kernel_width]
  port :reg2dp_op_en => [:u_ig, :reg2dp_op_en]
  port :reg2dp_partial_width_in_first => [:u_ig, :reg2dp_partial_width_in_first]
  port :reg2dp_partial_width_in_last => [:u_ig, :reg2dp_partial_width_in_last]
  port :reg2dp_partial_width_in_mid => [:u_ig, :reg2dp_partial_width_in_mid]
  port :reg2dp_split_num => [:u_ig, :reg2dp_split_num]
  port :reg2dp_src_base_addr_high => [:u_ig, :reg2dp_src_base_addr_high]
  port :reg2dp_src_base_addr_low => [:u_ig, :reg2dp_src_base_addr_low]
  port :reg2dp_src_line_stride => [:u_ig, :reg2dp_src_line_stride]
  port :reg2dp_src_ram_type => [:u_ig, :reg2dp_src_ram_type]
  port :reg2dp_src_surface_stride => [:u_ig, :reg2dp_src_surface_stride]
  port [:u_ig, :dp2reg_d0_perf_read_stall] => :u_ig_dp2reg_d0_perf_read_stall
  port [:u_ig, :dp2reg_d1_perf_read_stall] => :u_ig_dp2reg_d1_perf_read_stall
  port [:u_ig, :ig2cq_pd] => :u_ig_ig2cq_pd
  port [:u_ig, :ig2cq_pvld] => :ig2cq_pvld
  port [:u_ig, :pdp2mcif_rd_req_pd] => :pdp2mcif_rd_req_pd
  port [:u_ig, :pdp2mcif_rd_req_valid] => :pdp2mcif_rd_req_valid
  port [:u_ig, :reg2dp_surf_stride] => :u_ig_reg2dp_surf_stride

  instance :u_cq, NvNvdlaPdpRdmaCq
  port :nvdla_op_gated_clk => [:u_cq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_cq, :nvdla_core_rstn]
  port [:u_cq, :ig2cq_prdy] => :ig2cq_prdy
  port :ig2cq_pvld => [:u_cq, :ig2cq_pvld]
  port :ig2cq_pd => [:u_cq, :ig2cq_pd]
  port :cq2eg_prdy => [:u_cq, :cq2eg_prdy]
  port [:u_cq, :cq2eg_pvld] => :cq2eg_pvld
  port [:u_cq, :cq2eg_pd] => :u_cq_cq2eg_pd
  port :pwrbus_ram_pd => [:u_cq, :pwrbus_ram_pd]

  instance :u_eg, NvNvdlaPdpRdmaEg
  port :nvdla_op_gated_clk => [:u_eg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_eg, :nvdla_core_rstn]
  port :cq2eg_pd => [:u_eg, :cq2eg_pd]
  port :cq2eg_pvld => [:u_eg, :cq2eg_pvld]
  port :mcif2pdp_rd_rsp_pd => [:u_eg, :mcif2pdp_rd_rsp_pd]
  port :mcif2pdp_rd_rsp_valid => [:u_eg, :mcif2pdp_rd_rsp_valid]
  port :pdp_rdma2dp_ready => [:u_eg, :pdp_rdma2dp_ready]
  port :pwrbus_ram_pd => [:u_eg, :pwrbus_ram_pd]
  port :reg2dp_src_ram_type => [:u_eg, :reg2dp_src_ram_type]
  port [:u_eg, :cq2eg_prdy] => :cq2eg_prdy
  port [:u_eg, :dp2reg_done] => :dp2reg_done
  port [:u_eg, :eg2ig_done] => :eg2ig_done
  port [:u_eg, :mcif2pdp_rd_rsp_ready] => :mcif2pdp_rd_rsp_ready
  port [:u_eg, :pdp2mcif_rd_cdt_lat_fifo_pop] => :pdp2mcif_rd_cdt_lat_fifo_pop
  port [:u_eg, :pdp_rdma2dp_pd] => :pdp_rdma2dp_pd
  port [:u_eg, :pdp_rdma2dp_valid] => :pdp_rdma2dp_valid
  port [:u_eg, :rdma2wdma_done] => :rdma2wdma_done

  instance :u_reg, NvNvdlaPdpRdmaReg
  port :nvdla_core_clk => [:u_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_reg, :nvdla_core_rstn]
  port :csb2pdp_rdma_req_pd => [:u_reg, :csb2pdp_rdma_req_pd]
  port :csb2pdp_rdma_req_pvld => [:u_reg, :csb2pdp_rdma_req_pvld]
  port :dp2reg_d0_perf_read_stall => [:u_reg, :dp2reg_d0_perf_read_stall]
  port :dp2reg_d1_perf_read_stall => [:u_reg, :dp2reg_d1_perf_read_stall]
  port :dp2reg_done => [:u_reg, :dp2reg_done]
  port [:u_reg, :csb2pdp_rdma_req_prdy] => :csb2pdp_rdma_req_prdy
  port [:u_reg, :pdp_rdma2csb_resp_pd] => :u_reg_pdp_rdma2csb_resp_pd
  port [:u_reg, :pdp_rdma2csb_resp_valid] => :pdp_rdma2csb_resp_valid
  port [:u_reg, :reg2dp_cube_in_channel] => :u_reg_reg2dp_cube_in_channel
  port [:u_reg, :reg2dp_cube_in_height] => :u_reg_reg2dp_cube_in_height
  port [:u_reg, :reg2dp_cube_in_width] => :u_reg_reg2dp_cube_in_width
  port [:u_reg, :reg2dp_cya] => :u_reg_reg2dp_cya
  port [:u_reg, :reg2dp_dma_en] => :reg2dp_dma_en
  port [:u_reg, :reg2dp_flying_mode] => :reg2dp_flying_mode
  port [:u_reg, :reg2dp_input_data] => :u_reg_reg2dp_input_data
  port [:u_reg, :reg2dp_kernel_stride_width] => :u_reg_reg2dp_kernel_stride_width
  port [:u_reg, :reg2dp_kernel_width] => :u_reg_reg2dp_kernel_width
  port [:u_reg, :reg2dp_op_en] => :reg2dp_op_en
  port [:u_reg, :reg2dp_pad_width] => :u_reg_reg2dp_pad_width
  port [:u_reg, :reg2dp_partial_width_in_first] => :u_reg_reg2dp_partial_width_in_first
  port [:u_reg, :reg2dp_partial_width_in_last] => :u_reg_reg2dp_partial_width_in_last
  port [:u_reg, :reg2dp_partial_width_in_mid] => :u_reg_reg2dp_partial_width_in_mid
  port [:u_reg, :reg2dp_split_num] => :u_reg_reg2dp_split_num
  port [:u_reg, :reg2dp_src_base_addr_high] => :u_reg_reg2dp_src_base_addr_high
  port [:u_reg, :reg2dp_src_base_addr_low] => :u_reg_reg2dp_src_base_addr_low
  port [:u_reg, :reg2dp_src_line_stride] => :u_reg_reg2dp_src_line_stride
  port [:u_reg, :reg2dp_src_ram_type] => :reg2dp_src_ram_type
  port [:u_reg, :reg2dp_src_surface_stride] => :u_reg_reg2dp_src_surface_stride
  port [:u_reg, :slcg_op_en] => :slcg_op_en

  behavior do
    dp2reg_d0_perf_read_stall <= u_ig_dp2reg_d0_perf_read_stall
    dp2reg_d1_perf_read_stall <= u_ig_dp2reg_d1_perf_read_stall
    ig2cq_pd <= u_ig_ig2cq_pd
    reg2dp_surf_stride <= u_ig_reg2dp_surf_stride
    cq2eg_pd <= u_cq_cq2eg_pd
    pdp_rdma2csb_resp_pd <= u_reg_pdp_rdma2csb_resp_pd
    reg2dp_cube_in_channel <= u_reg_reg2dp_cube_in_channel
    reg2dp_cube_in_height <= u_reg_reg2dp_cube_in_height
    reg2dp_cube_in_width <= u_reg_reg2dp_cube_in_width
    reg2dp_cya <= u_reg_reg2dp_cya
    reg2dp_input_data <= u_reg_reg2dp_input_data
    reg2dp_kernel_stride_width <= u_reg_reg2dp_kernel_stride_width
    reg2dp_kernel_width <= u_reg_reg2dp_kernel_width
    reg2dp_pad_width <= u_reg_reg2dp_pad_width
    reg2dp_partial_width_in_first <= u_reg_reg2dp_partial_width_in_first
    reg2dp_partial_width_in_last <= u_reg_reg2dp_partial_width_in_last
    reg2dp_partial_width_in_mid <= u_reg_reg2dp_partial_width_in_mid
    reg2dp_split_num <= u_reg_reg2dp_split_num
    reg2dp_src_base_addr_high <= u_reg_reg2dp_src_base_addr_high
    reg2dp_src_base_addr_low <= u_reg_reg2dp_src_base_addr_low
    reg2dp_src_line_stride <= u_reg_reg2dp_src_line_stride
    reg2dp_src_surface_stride <= u_reg_reg2dp_src_surface_stride
  end
end
