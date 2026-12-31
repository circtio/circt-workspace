# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cacc/NV_NVDLA_cacc.v:2 (fixed configuration)
class NvNvdlaCacc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_cacc"
  end

  input :cacc2sdp_ready
  input :csb2cacc_req_pd, width: 63
  input :csb2cacc_req_pvld
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :mac_a2accu_data0, width: 19
  input :mac_b2accu_data0, width: 19
  input :mac_a2accu_data1, width: 19
  input :mac_b2accu_data1, width: 19
  input :mac_a2accu_data2, width: 19
  input :mac_b2accu_data2, width: 19
  input :mac_a2accu_data3, width: 19
  input :mac_b2accu_data3, width: 19
  input :mac_a2accu_mask, width: 4
  input :mac_a2accu_mode
  input :mac_a2accu_pd, width: 9
  input :mac_a2accu_pvld
  input :mac_b2accu_mask, width: 4
  input :mac_b2accu_mode
  input :mac_b2accu_pd, width: 9
  input :mac_b2accu_pvld
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :tmc2slcg_disable_clock_gating
  output :accu2sc_credit_size, width: 3
  output :accu2sc_credit_vld
  output :cacc2csb_resp_pd, width: 34
  output :cacc2csb_resp_valid
  output :cacc2glb_done_intr_pd, width: 2
  output :cacc2sdp_pd, width: 34
  output :cacc2sdp_valid
  output :csb2cacc_req_prdy

  wire :abuf_rd_addr, width: 4
  wire :abuf_rd_data, width: 272
  wire :abuf_rd_en
  wire :abuf_wr_addr, width: 4
  wire :abuf_wr_data, width: 272
  wire :abuf_wr_en
  wire :accu_ctrl_pd, width: 13
  wire :accu_ctrl_ram_valid
  wire :accu_ctrl_valid
  wire :cfg_in_en_mask
  wire :cfg_is_wg
  wire :cfg_truncate, width: 5
  wire :dbuf_rd_addr, width: 4
  wire :dbuf_rd_en
  wire :dbuf_rd_layer_end
  wire :dbuf_rd_ready
  wire :dbuf_wr_addr, width: 4
  wire :dbuf_wr_data, width: 256
  wire :dbuf_wr_en
  wire :dlv_data, width: 256
  wire :dlv_mask
  wire :dlv_pd, width: 2
  wire :dlv_valid
  wire :dp2reg_done
  wire :dp2reg_sat_count, width: 32
  wire :nvdla_cell_gated_clk
  wire :nvdla_op_gated_clk_0
  wire :nvdla_op_gated_clk_1
  wire :nvdla_op_gated_clk_2
  wire :reg2dp_batches, width: 5
  wire :reg2dp_clip_truncate, width: 5
  wire :reg2dp_conv_mode
  wire :reg2dp_cya, width: 32
  wire :reg2dp_dataout_addr, width: 32
  wire :reg2dp_dataout_channel, width: 13
  wire :reg2dp_dataout_height, width: 13
  wire :reg2dp_dataout_width, width: 13
  wire :reg2dp_line_packed
  wire :reg2dp_line_stride, width: 24
  wire :reg2dp_op_en
  wire :reg2dp_proc_precision, width: 2
  wire :reg2dp_surf_packed
  wire :reg2dp_surf_stride, width: 24
  wire :slcg_cell_en
  wire :slcg_op_en, width: 7
  wire :wait_for_op_en
  wire :u_delivery_ctrl_reg2dp_dataout_addr, width: 29
  wire :u_slcg_op_0_slcg_en_src_0
  wire :u_slcg_op_0_slcg_en_src_1
  wire :u_slcg_op_1_slcg_en_src_0
  wire :u_slcg_op_1_slcg_en_src_1
  wire :u_slcg_op_2_slcg_en_src_0
  wire :u_slcg_op_2_slcg_en_src_1
  wire :u_slcg_cell_0_slcg_en_src_0

  instance :u_regfile, NvNvdlaCaccRegfile
  port :nvdla_core_clk => [:u_regfile, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_regfile, :nvdla_core_rstn]
  port :csb2cacc_req_pd => [:u_regfile, :csb2cacc_req_pd]
  port :csb2cacc_req_pvld => [:u_regfile, :csb2cacc_req_pvld]
  port :dp2reg_done => [:u_regfile, :dp2reg_done]
  port :dp2reg_sat_count => [:u_regfile, :dp2reg_sat_count]
  port [:u_regfile, :cacc2csb_resp_pd] => :cacc2csb_resp_pd
  port [:u_regfile, :cacc2csb_resp_valid] => :cacc2csb_resp_valid
  port [:u_regfile, :csb2cacc_req_prdy] => :csb2cacc_req_prdy
  port [:u_regfile, :reg2dp_batches] => :reg2dp_batches
  port [:u_regfile, :reg2dp_clip_truncate] => :reg2dp_clip_truncate
  port [:u_regfile, :reg2dp_conv_mode] => :reg2dp_conv_mode
  port [:u_regfile, :reg2dp_cya] => :reg2dp_cya
  port [:u_regfile, :reg2dp_dataout_addr] => :reg2dp_dataout_addr
  port [:u_regfile, :reg2dp_dataout_channel] => :reg2dp_dataout_channel
  port [:u_regfile, :reg2dp_dataout_height] => :reg2dp_dataout_height
  port [:u_regfile, :reg2dp_dataout_width] => :reg2dp_dataout_width
  port [:u_regfile, :reg2dp_line_packed] => :reg2dp_line_packed
  port [:u_regfile, :reg2dp_line_stride] => :reg2dp_line_stride
  port [:u_regfile, :reg2dp_op_en] => :reg2dp_op_en
  port [:u_regfile, :reg2dp_proc_precision] => :reg2dp_proc_precision
  port [:u_regfile, :reg2dp_surf_packed] => :reg2dp_surf_packed
  port [:u_regfile, :reg2dp_surf_stride] => :reg2dp_surf_stride
  port [:u_regfile, :slcg_op_en] => :slcg_op_en

  instance :u_assembly_ctrl, NvNvdlaCaccAssemblyCtrl
  port :nvdla_op_gated_clk_0 => [:u_assembly_ctrl, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_assembly_ctrl, :nvdla_core_rstn]
  port :dp2reg_done => [:u_assembly_ctrl, :dp2reg_done]
  port :mac_a2accu_pd => [:u_assembly_ctrl, :mac_a2accu_pd]
  port :mac_a2accu_pvld => [:u_assembly_ctrl, :mac_a2accu_pvld]
  port :mac_b2accu_pd => [:u_assembly_ctrl, :mac_b2accu_pd]
  port :mac_b2accu_pvld => [:u_assembly_ctrl, :mac_b2accu_pvld]
  port :reg2dp_clip_truncate => [:u_assembly_ctrl, :reg2dp_clip_truncate]
  port :reg2dp_conv_mode => [:u_assembly_ctrl, :reg2dp_conv_mode]
  port :reg2dp_op_en => [:u_assembly_ctrl, :reg2dp_op_en]
  port :reg2dp_proc_precision => [:u_assembly_ctrl, :reg2dp_proc_precision]
  port [:u_assembly_ctrl, :abuf_rd_addr] => :abuf_rd_addr
  port [:u_assembly_ctrl, :abuf_rd_en] => :abuf_rd_en
  port [:u_assembly_ctrl, :accu_ctrl_pd] => :accu_ctrl_pd
  port [:u_assembly_ctrl, :accu_ctrl_ram_valid] => :accu_ctrl_ram_valid
  port [:u_assembly_ctrl, :accu_ctrl_valid] => :accu_ctrl_valid
  port [:u_assembly_ctrl, :cfg_in_en_mask] => :cfg_in_en_mask
  port [:u_assembly_ctrl, :cfg_is_wg] => :cfg_is_wg
  port [:u_assembly_ctrl, :cfg_truncate] => :cfg_truncate
  port [:u_assembly_ctrl, :slcg_cell_en] => :slcg_cell_en
  port [:u_assembly_ctrl, :wait_for_op_en] => :wait_for_op_en

  instance :u_assembly_buffer, NvNvdlaCaccAssemblyBuffer
  port :nvdla_op_gated_clk_1 => [:u_assembly_buffer, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_assembly_buffer, :nvdla_core_rstn]
  port :abuf_rd_addr => [:u_assembly_buffer, :abuf_rd_addr]
  port :abuf_rd_en => [:u_assembly_buffer, :abuf_rd_en]
  port :abuf_wr_addr => [:u_assembly_buffer, :abuf_wr_addr]
  port :abuf_wr_data => [:u_assembly_buffer, :abuf_wr_data]
  port :abuf_wr_en => [:u_assembly_buffer, :abuf_wr_en]
  port :pwrbus_ram_pd => [:u_assembly_buffer, :pwrbus_ram_pd]
  port [:u_assembly_buffer, :abuf_rd_data] => :abuf_rd_data

  instance :u_calculator, NvNvdlaCaccCalculator
  port :nvdla_op_gated_clk_2 => [:u_calculator, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_calculator, :nvdla_core_rstn]
  port :abuf_rd_data => [:u_calculator, :abuf_rd_data]
  port :accu_ctrl_pd => [:u_calculator, :accu_ctrl_pd]
  port :accu_ctrl_ram_valid => [:u_calculator, :accu_ctrl_ram_valid]
  port :accu_ctrl_valid => [:u_calculator, :accu_ctrl_valid]
  port :cfg_in_en_mask => [:u_calculator, :cfg_in_en_mask]
  port :cfg_is_wg => [:u_calculator, :cfg_is_wg]
  port :cfg_truncate => [:u_calculator, :cfg_truncate]
  port :mac_a2accu_data0 => [:u_calculator, :mac_a2accu_data0]
  port :mac_a2accu_data1 => [:u_calculator, :mac_a2accu_data1]
  port :mac_a2accu_data2 => [:u_calculator, :mac_a2accu_data2]
  port :mac_a2accu_data3 => [:u_calculator, :mac_a2accu_data3]
  port :mac_a2accu_mask => [:u_calculator, :mac_a2accu_mask]
  port :mac_a2accu_mode => [:u_calculator, :mac_a2accu_mode]
  port :mac_a2accu_pvld => [:u_calculator, :mac_a2accu_pvld]
  port :mac_b2accu_data0 => [:u_calculator, :mac_b2accu_data0]
  port :mac_b2accu_data1 => [:u_calculator, :mac_b2accu_data1]
  port :mac_b2accu_data2 => [:u_calculator, :mac_b2accu_data2]
  port :mac_b2accu_data3 => [:u_calculator, :mac_b2accu_data3]
  port :mac_b2accu_mask => [:u_calculator, :mac_b2accu_mask]
  port :mac_b2accu_mode => [:u_calculator, :mac_b2accu_mode]
  port :mac_b2accu_pvld => [:u_calculator, :mac_b2accu_pvld]
  port :nvdla_cell_gated_clk => [:u_calculator, :nvdla_cell_clk]
  port [:u_calculator, :abuf_wr_addr] => :abuf_wr_addr
  port [:u_calculator, :abuf_wr_data] => :abuf_wr_data
  port [:u_calculator, :abuf_wr_en] => :abuf_wr_en
  port [:u_calculator, :dlv_data] => :dlv_data
  port [:u_calculator, :dlv_mask] => :dlv_mask
  port [:u_calculator, :dlv_pd] => :dlv_pd
  port [:u_calculator, :dlv_valid] => :dlv_valid
  port [:u_calculator, :dp2reg_sat_count] => :dp2reg_sat_count

  instance :u_delivery_ctrl, NvNvdlaCaccDeliveryCtrl
  port :nvdla_core_clk => [:u_delivery_ctrl, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_delivery_ctrl, :nvdla_core_rstn]
  port :cacc2sdp_ready => [:u_delivery_ctrl, :cacc2sdp_ready]
  port :cacc2sdp_valid => [:u_delivery_ctrl, :cacc2sdp_valid]
  port :dbuf_rd_ready => [:u_delivery_ctrl, :dbuf_rd_ready]
  port :dlv_data => [:u_delivery_ctrl, :dlv_data]
  port :dlv_mask => [:u_delivery_ctrl, :dlv_mask]
  port :dlv_pd => [:u_delivery_ctrl, :dlv_pd]
  port :dlv_valid => [:u_delivery_ctrl, :dlv_valid]
  port :reg2dp_batches => [:u_delivery_ctrl, :reg2dp_batches]
  port :reg2dp_conv_mode => [:u_delivery_ctrl, :reg2dp_conv_mode]
  port :u_delivery_ctrl_reg2dp_dataout_addr => [:u_delivery_ctrl, :reg2dp_dataout_addr]
  port :reg2dp_dataout_channel => [:u_delivery_ctrl, :reg2dp_dataout_channel]
  port :reg2dp_dataout_height => [:u_delivery_ctrl, :reg2dp_dataout_height]
  port :reg2dp_dataout_width => [:u_delivery_ctrl, :reg2dp_dataout_width]
  port :reg2dp_line_packed => [:u_delivery_ctrl, :reg2dp_line_packed]
  port :reg2dp_line_stride => [:u_delivery_ctrl, :reg2dp_line_stride]
  port :reg2dp_op_en => [:u_delivery_ctrl, :reg2dp_op_en]
  port :reg2dp_proc_precision => [:u_delivery_ctrl, :reg2dp_proc_precision]
  port :reg2dp_surf_packed => [:u_delivery_ctrl, :reg2dp_surf_packed]
  port :reg2dp_surf_stride => [:u_delivery_ctrl, :reg2dp_surf_stride]
  port :wait_for_op_en => [:u_delivery_ctrl, :wait_for_op_en]
  port [:u_delivery_ctrl, :dbuf_rd_addr] => :dbuf_rd_addr
  port [:u_delivery_ctrl, :dbuf_rd_en] => :dbuf_rd_en
  port [:u_delivery_ctrl, :dbuf_rd_layer_end] => :dbuf_rd_layer_end
  port [:u_delivery_ctrl, :dbuf_wr_addr] => :dbuf_wr_addr
  port [:u_delivery_ctrl, :dbuf_wr_data] => :dbuf_wr_data
  port [:u_delivery_ctrl, :dbuf_wr_en] => :dbuf_wr_en
  port [:u_delivery_ctrl, :dp2reg_done] => :dp2reg_done

  instance :u_delivery_buffer, NvNvdlaCaccDeliveryBuffer
  port :nvdla_core_clk => [:u_delivery_buffer, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_delivery_buffer, :nvdla_core_rstn]
  port :cacc2sdp_ready => [:u_delivery_buffer, :cacc2sdp_ready]
  port :dbuf_rd_addr => [:u_delivery_buffer, :dbuf_rd_addr]
  port :dbuf_rd_en => [:u_delivery_buffer, :dbuf_rd_en]
  port :dbuf_rd_layer_end => [:u_delivery_buffer, :dbuf_rd_layer_end]
  port :dbuf_wr_addr => [:u_delivery_buffer, :dbuf_wr_addr]
  port :dbuf_wr_data => [:u_delivery_buffer, :dbuf_wr_data]
  port :dbuf_wr_en => [:u_delivery_buffer, :dbuf_wr_en]
  port :pwrbus_ram_pd => [:u_delivery_buffer, :pwrbus_ram_pd]
  port [:u_delivery_buffer, :cacc2glb_done_intr_pd] => :cacc2glb_done_intr_pd
  port [:u_delivery_buffer, :cacc2sdp_pd] => :cacc2sdp_pd
  port [:u_delivery_buffer, :cacc2sdp_valid] => :cacc2sdp_valid
  port [:u_delivery_buffer, :dbuf_rd_ready] => :dbuf_rd_ready
  port [:u_delivery_buffer, :accu2sc_credit_size] => :accu2sc_credit_size
  port [:u_delivery_buffer, :accu2sc_credit_vld] => :accu2sc_credit_vld

  instance :u_slcg_op_0, NvNvdlaCaccSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_0, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_0, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_0, :nvdla_core_rstn]
  port :u_slcg_op_0_slcg_en_src_0 => [:u_slcg_op_0, :slcg_en_src_0]
  port :u_slcg_op_0_slcg_en_src_1 => [:u_slcg_op_0, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_0, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_0, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_0

  instance :u_slcg_op_1, NvNvdlaCaccSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_1, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_1, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_1, :nvdla_core_rstn]
  port :u_slcg_op_1_slcg_en_src_0 => [:u_slcg_op_1, :slcg_en_src_0]
  port :u_slcg_op_1_slcg_en_src_1 => [:u_slcg_op_1, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_1, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_1, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_1

  instance :u_slcg_op_2, NvNvdlaCaccSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_2, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_2, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_2, :nvdla_core_rstn]
  port :u_slcg_op_2_slcg_en_src_0 => [:u_slcg_op_2, :slcg_en_src_0]
  port :u_slcg_op_2_slcg_en_src_1 => [:u_slcg_op_2, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_2, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_2, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_2

  instance :u_slcg_cell_0, NvNvdlaCaccSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_cell_0, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_cell_0, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_cell_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_cell_0, :nvdla_core_rstn]
  port :u_slcg_cell_0_slcg_en_src_0 => [:u_slcg_cell_0, :slcg_en_src_0]
  port :slcg_cell_en => [:u_slcg_cell_0, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_cell_0, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_cell_0, :nvdla_core_gated_clk] => :nvdla_cell_gated_clk

  behavior do
    u_delivery_ctrl_reg2dp_dataout_addr <= reg2dp_dataout_addr[31..3]
    u_slcg_op_0_slcg_en_src_0 <= slcg_op_en[0]
    u_slcg_op_0_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_op_1_slcg_en_src_0 <= slcg_op_en[1]
    u_slcg_op_1_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_op_2_slcg_en_src_0 <= slcg_op_en[2]
    u_slcg_op_2_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_cell_0_slcg_en_src_0 <= slcg_op_en[3]
  end
end
