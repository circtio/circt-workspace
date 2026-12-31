# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csc/NV_NVDLA_csc.v:16 (fixed configuration)
class NvNvdlaCsc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_csc"
  end

  input :accu2sc_credit_size, width: 3
  input :accu2sc_credit_vld
  input :cdma2sc_dat_entries, width: 15
  input :cdma2sc_dat_pending_ack
  input :cdma2sc_dat_slices, width: 14
  input :cdma2sc_dat_updt
  input :cdma2sc_wmb_entries, width: 9
  input :cdma2sc_wt_entries, width: 15
  input :cdma2sc_wt_kernels, width: 14
  input :cdma2sc_wt_pending_ack
  input :cdma2sc_wt_updt
  input :csb2csc_req_pd, width: 63
  input :csb2csc_req_pvld
  input :dla_clk_ovr_on_sync
  input :global_clk_ovr_on_sync
  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :sc2buf_dat_rd_data, width: 64
  input :sc2buf_dat_rd_valid
  output :sc2buf_dat_rd_shift, width: 7
  output :sc2buf_dat_rd_next1_en
  output :sc2buf_dat_rd_next1_addr, width: 14
  input :sc2buf_wt_rd_data, width: 64
  input :sc2buf_wt_rd_valid
  input :tmc2slcg_disable_clock_gating
  output :csb2csc_req_prdy
  output :csc2csb_resp_pd, width: 34
  output :csc2csb_resp_valid
  output :sc2buf_dat_rd_addr, width: 14
  output :sc2buf_dat_rd_en
  output :sc2buf_wt_rd_addr, width: 14
  output :sc2buf_wt_rd_en
  output :sc2cdma_dat_entries, width: 15
  output :sc2cdma_dat_pending_req
  output :sc2cdma_dat_slices, width: 14
  output :sc2cdma_dat_updt
  output :sc2cdma_wmb_entries, width: 9
  output :sc2cdma_wt_entries, width: 15
  output :sc2cdma_wt_kernels, width: 14
  output :sc2cdma_wt_pending_req
  output :sc2cdma_wt_updt
  output :sc2mac_dat_a_data0, width: 8
  output :sc2mac_dat_a_data1, width: 8
  output :sc2mac_dat_a_data2, width: 8
  output :sc2mac_dat_a_data3, width: 8
  output :sc2mac_dat_a_data4, width: 8
  output :sc2mac_dat_a_data5, width: 8
  output :sc2mac_dat_a_data6, width: 8
  output :sc2mac_dat_a_data7, width: 8
  output :sc2mac_dat_a_mask, width: 8
  output :sc2mac_dat_a_pd, width: 9
  output :sc2mac_dat_a_pvld
  output :sc2mac_dat_b_data0, width: 8
  output :sc2mac_dat_b_data1, width: 8
  output :sc2mac_dat_b_data2, width: 8
  output :sc2mac_dat_b_data3, width: 8
  output :sc2mac_dat_b_data4, width: 8
  output :sc2mac_dat_b_data5, width: 8
  output :sc2mac_dat_b_data6, width: 8
  output :sc2mac_dat_b_data7, width: 8
  output :sc2mac_dat_b_mask, width: 8
  output :sc2mac_dat_b_pd, width: 9
  output :sc2mac_dat_b_pvld
  output :sc2mac_wt_a_data0, width: 8
  output :sc2mac_wt_a_data1, width: 8
  output :sc2mac_wt_a_data2, width: 8
  output :sc2mac_wt_a_data3, width: 8
  output :sc2mac_wt_a_data4, width: 8
  output :sc2mac_wt_a_data5, width: 8
  output :sc2mac_wt_a_data6, width: 8
  output :sc2mac_wt_a_data7, width: 8
  output :sc2mac_wt_a_mask, width: 8
  output :sc2mac_wt_a_pvld
  output :sc2mac_wt_a_sel, width: 4
  output :sc2mac_wt_b_data0, width: 8
  output :sc2mac_wt_b_data1, width: 8
  output :sc2mac_wt_b_data2, width: 8
  output :sc2mac_wt_b_data3, width: 8
  output :sc2mac_wt_b_data4, width: 8
  output :sc2mac_wt_b_data5, width: 8
  output :sc2mac_wt_b_data6, width: 8
  output :sc2mac_wt_b_data7, width: 8
  output :sc2mac_wt_b_mask, width: 8
  output :sc2mac_wt_b_pvld
  output :sc2mac_wt_b_sel, width: 4

  wire :dp2reg_done
  wire :nvdla_op_gated_clk_0
  wire :nvdla_op_gated_clk_1
  wire :nvdla_op_gated_clk_2
  wire :nvdla_wg_gated_clk
  wire :reg2dp_atomics, width: 21
  wire :reg2dp_batches, width: 5
  wire :reg2dp_conv_mode
  wire :reg2dp_conv_x_stride_ext, width: 3
  wire :reg2dp_conv_y_stride_ext, width: 3
  wire :reg2dp_cya, width: 32
  wire :reg2dp_data_bank, width: 5
  wire :reg2dp_data_reuse
  wire :reg2dp_datain_channel_ext, width: 13
  wire :reg2dp_datain_format
  wire :reg2dp_datain_height_ext, width: 13
  wire :reg2dp_datain_width_ext, width: 13
  wire :reg2dp_dataout_channel, width: 13
  wire :reg2dp_dataout_height, width: 13
  wire :reg2dp_dataout_width, width: 13
  wire :reg2dp_entries, width: 14
  wire :reg2dp_in_precision, width: 2
  wire :reg2dp_op_en
  wire :reg2dp_pad_left, width: 5
  wire :reg2dp_pad_top, width: 5
  wire :reg2dp_pad_value, width: 16
  wire :reg2dp_pra_truncate, width: 2
  wire :reg2dp_proc_precision, width: 2
  wire :reg2dp_rls_slices, width: 12
  wire :reg2dp_skip_data_rls
  wire :reg2dp_skip_weight_rls
  wire :reg2dp_weight_bank, width: 5
  wire :reg2dp_weight_bytes, width: 32
  wire :reg2dp_weight_channel_ext, width: 13
  wire :reg2dp_weight_format
  wire :reg2dp_weight_height_ext, width: 5
  wire :reg2dp_weight_kernel, width: 13
  wire :reg2dp_weight_reuse
  wire :reg2dp_weight_width_ext, width: 5
  wire :reg2dp_wmb_bytes, width: 28
  wire :reg2dp_x_dilation_ext, width: 5
  wire :reg2dp_y_dilation_ext, width: 5
  wire :reg2dp_y_extension, width: 2
  wire :sc_state, width: 2
  wire :sg2dl_pd, width: 31
  wire :sg2dl_pvld
  wire :sg2dl_reuse_rls
  wire :sg2wl_pd, width: 18
  wire :sg2wl_pvld
  wire :sg2wl_reuse_rls
  wire :slcg_op_en, width: 4
  wire :slcg_wg_en
  wire :u_regfile_csc2csb_resp_pd, width: 34
  wire :u_regfile_reg2dp_atomics, width: 21
  wire :u_regfile_reg2dp_batches, width: 5
  wire :u_regfile_reg2dp_conv_x_stride_ext, width: 3
  wire :u_regfile_reg2dp_conv_y_stride_ext, width: 3
  wire :u_regfile_reg2dp_cya, width: 32
  wire :u_regfile_reg2dp_data_bank, width: 5
  wire :u_regfile_reg2dp_datain_channel_ext, width: 13
  wire :u_regfile_reg2dp_datain_height_ext, width: 13
  wire :u_regfile_reg2dp_datain_width_ext, width: 13
  wire :u_regfile_reg2dp_dataout_channel, width: 13
  wire :u_regfile_reg2dp_dataout_height, width: 13
  wire :u_regfile_reg2dp_dataout_width, width: 13
  wire :u_regfile_reg2dp_entries, width: 14
  wire :u_regfile_reg2dp_in_precision, width: 2
  wire :u_regfile_reg2dp_pad_left, width: 5
  wire :u_regfile_reg2dp_pad_top, width: 5
  wire :u_regfile_reg2dp_pad_value, width: 16
  wire :u_regfile_reg2dp_pra_truncate, width: 2
  wire :u_regfile_reg2dp_proc_precision, width: 2
  wire :u_regfile_reg2dp_rls_slices, width: 12
  wire :u_regfile_reg2dp_weight_bank, width: 5
  wire :u_regfile_reg2dp_weight_bytes, width: 32
  wire :u_regfile_reg2dp_weight_channel_ext, width: 13
  wire :u_regfile_reg2dp_weight_height_ext, width: 5
  wire :u_regfile_reg2dp_weight_kernel, width: 13
  wire :u_regfile_reg2dp_weight_width_ext, width: 5
  wire :u_regfile_reg2dp_wmb_bytes, width: 28
  wire :u_regfile_reg2dp_x_dilation_ext, width: 5
  wire :u_regfile_reg2dp_y_dilation_ext, width: 5
  wire :u_regfile_reg2dp_y_extension, width: 2
  wire :u_regfile_slcg_op_en, width: 4
  wire :u_sg_sc_state, width: 2
  wire :u_sg_sg2dl_pd, width: 31
  wire :u_sg_sg2wl_pd, width: 18
  wire :u_wl_sc2cdma_wt_kernels, width: 14
  wire :u_wl_sc2cdma_wt_entries, width: 15
  wire :u_wl_sc2cdma_wmb_entries, width: 9
  wire :u_wl_sc2buf_wt_rd_addr, width: 14
  wire :u_wl_sc2mac_wt_a_mask, width: 8
  wire :u_wl_sc2mac_wt_a_data0, width: 8
  wire :u_wl_sc2mac_wt_a_data1, width: 8
  wire :u_wl_sc2mac_wt_a_data2, width: 8
  wire :u_wl_sc2mac_wt_a_data3, width: 8
  wire :u_wl_sc2mac_wt_a_data4, width: 8
  wire :u_wl_sc2mac_wt_a_data5, width: 8
  wire :u_wl_sc2mac_wt_a_data6, width: 8
  wire :u_wl_sc2mac_wt_a_data7, width: 8
  wire :u_wl_sc2mac_wt_a_sel, width: 4
  wire :u_wl_sc2mac_wt_b_mask, width: 8
  wire :u_wl_sc2mac_wt_b_data0, width: 8
  wire :u_wl_sc2mac_wt_b_data1, width: 8
  wire :u_wl_sc2mac_wt_b_data2, width: 8
  wire :u_wl_sc2mac_wt_b_data3, width: 8
  wire :u_wl_sc2mac_wt_b_data4, width: 8
  wire :u_wl_sc2mac_wt_b_data5, width: 8
  wire :u_wl_sc2mac_wt_b_data6, width: 8
  wire :u_wl_sc2mac_wt_b_data7, width: 8
  wire :u_wl_sc2mac_wt_b_sel, width: 4
  wire :u_dl_sc2cdma_dat_entries, width: 15
  wire :u_dl_sc2cdma_dat_slices, width: 14
  wire :u_dl_sc2buf_dat_rd_addr, width: 14
  wire :u_dl_sc2mac_dat_a_mask, width: 8
  wire :u_dl_sc2mac_dat_a_data0, width: 8
  wire :u_dl_sc2mac_dat_a_data1, width: 8
  wire :u_dl_sc2mac_dat_a_data2, width: 8
  wire :u_dl_sc2mac_dat_a_data3, width: 8
  wire :u_dl_sc2mac_dat_a_data4, width: 8
  wire :u_dl_sc2mac_dat_a_data5, width: 8
  wire :u_dl_sc2mac_dat_a_data6, width: 8
  wire :u_dl_sc2mac_dat_a_data7, width: 8
  wire :u_dl_sc2mac_dat_a_pd, width: 9
  wire :u_dl_sc2mac_dat_b_mask, width: 8
  wire :u_dl_sc2mac_dat_b_data0, width: 8
  wire :u_dl_sc2mac_dat_b_data1, width: 8
  wire :u_dl_sc2mac_dat_b_data2, width: 8
  wire :u_dl_sc2mac_dat_b_data3, width: 8
  wire :u_dl_sc2mac_dat_b_data4, width: 8
  wire :u_dl_sc2mac_dat_b_data5, width: 8
  wire :u_dl_sc2mac_dat_b_data6, width: 8
  wire :u_dl_sc2mac_dat_b_data7, width: 8
  wire :u_dl_sc2mac_dat_b_pd, width: 9
  wire :u_slcg_op_0_slcg_en_src_0
  wire :u_slcg_op_0_slcg_en_src_1
  wire :u_slcg_op_1_slcg_en_src_0
  wire :u_slcg_op_1_slcg_en_src_1
  wire :u_slcg_op_2_slcg_en_src_0
  wire :u_slcg_op_2_slcg_en_src_1
  wire :u_slcg_wg_slcg_en_src_0

  instance :u_regfile, NvNvdlaCscRegfile
  port :nvdla_core_clk => [:u_regfile, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_regfile, :nvdla_core_rstn]
  port :csb2csc_req_pd => [:u_regfile, :csb2csc_req_pd]
  port :csb2csc_req_pvld => [:u_regfile, :csb2csc_req_pvld]
  port :dp2reg_done => [:u_regfile, :dp2reg_done]
  port [:u_regfile, :csb2csc_req_prdy] => :csb2csc_req_prdy
  port [:u_regfile, :csc2csb_resp_pd] => :u_regfile_csc2csb_resp_pd
  port [:u_regfile, :csc2csb_resp_valid] => :csc2csb_resp_valid
  port [:u_regfile, :reg2dp_atomics] => :u_regfile_reg2dp_atomics
  port [:u_regfile, :reg2dp_batches] => :u_regfile_reg2dp_batches
  port [:u_regfile, :reg2dp_conv_mode] => :reg2dp_conv_mode
  port [:u_regfile, :reg2dp_conv_x_stride_ext] => :u_regfile_reg2dp_conv_x_stride_ext
  port [:u_regfile, :reg2dp_conv_y_stride_ext] => :u_regfile_reg2dp_conv_y_stride_ext
  port [:u_regfile, :reg2dp_cya] => :u_regfile_reg2dp_cya
  port [:u_regfile, :reg2dp_data_bank] => :u_regfile_reg2dp_data_bank
  port [:u_regfile, :reg2dp_data_reuse] => :reg2dp_data_reuse
  port [:u_regfile, :reg2dp_datain_channel_ext] => :u_regfile_reg2dp_datain_channel_ext
  port [:u_regfile, :reg2dp_datain_format] => :reg2dp_datain_format
  port [:u_regfile, :reg2dp_datain_height_ext] => :u_regfile_reg2dp_datain_height_ext
  port [:u_regfile, :reg2dp_datain_width_ext] => :u_regfile_reg2dp_datain_width_ext
  port [:u_regfile, :reg2dp_dataout_channel] => :u_regfile_reg2dp_dataout_channel
  port [:u_regfile, :reg2dp_dataout_height] => :u_regfile_reg2dp_dataout_height
  port [:u_regfile, :reg2dp_dataout_width] => :u_regfile_reg2dp_dataout_width
  port [:u_regfile, :reg2dp_entries] => :u_regfile_reg2dp_entries
  port [:u_regfile, :reg2dp_in_precision] => :u_regfile_reg2dp_in_precision
  port [:u_regfile, :reg2dp_op_en] => :reg2dp_op_en
  port [:u_regfile, :reg2dp_pad_left] => :u_regfile_reg2dp_pad_left
  port [:u_regfile, :reg2dp_pad_top] => :u_regfile_reg2dp_pad_top
  port [:u_regfile, :reg2dp_pad_value] => :u_regfile_reg2dp_pad_value
  port [:u_regfile, :reg2dp_pra_truncate] => :u_regfile_reg2dp_pra_truncate
  port [:u_regfile, :reg2dp_proc_precision] => :u_regfile_reg2dp_proc_precision
  port [:u_regfile, :reg2dp_rls_slices] => :u_regfile_reg2dp_rls_slices
  port [:u_regfile, :reg2dp_skip_data_rls] => :reg2dp_skip_data_rls
  port [:u_regfile, :reg2dp_skip_weight_rls] => :reg2dp_skip_weight_rls
  port [:u_regfile, :reg2dp_weight_bank] => :u_regfile_reg2dp_weight_bank
  port [:u_regfile, :reg2dp_weight_bytes] => :u_regfile_reg2dp_weight_bytes
  port [:u_regfile, :reg2dp_weight_channel_ext] => :u_regfile_reg2dp_weight_channel_ext
  port [:u_regfile, :reg2dp_weight_format] => :reg2dp_weight_format
  port [:u_regfile, :reg2dp_weight_height_ext] => :u_regfile_reg2dp_weight_height_ext
  port [:u_regfile, :reg2dp_weight_kernel] => :u_regfile_reg2dp_weight_kernel
  port [:u_regfile, :reg2dp_weight_reuse] => :reg2dp_weight_reuse
  port [:u_regfile, :reg2dp_weight_width_ext] => :u_regfile_reg2dp_weight_width_ext
  port [:u_regfile, :reg2dp_wmb_bytes] => :u_regfile_reg2dp_wmb_bytes
  port [:u_regfile, :reg2dp_x_dilation_ext] => :u_regfile_reg2dp_x_dilation_ext
  port [:u_regfile, :reg2dp_y_dilation_ext] => :u_regfile_reg2dp_y_dilation_ext
  port [:u_regfile, :reg2dp_y_extension] => :u_regfile_reg2dp_y_extension
  port [:u_regfile, :slcg_op_en] => :u_regfile_slcg_op_en

  instance :u_sg, NvNvdlaCscSg
  port :nvdla_op_gated_clk_0 => [:u_sg, :nvdla_core_clk]
  port :nvdla_core_clk => [:u_sg, :nvdla_core_ng_clk]
  port :nvdla_core_rstn => [:u_sg, :nvdla_core_rstn]
  port :accu2sc_credit_size => [:u_sg, :accu2sc_credit_size]
  port :accu2sc_credit_vld => [:u_sg, :accu2sc_credit_vld]
  port :cdma2sc_dat_entries => [:u_sg, :cdma2sc_dat_entries]
  port :cdma2sc_dat_pending_ack => [:u_sg, :cdma2sc_dat_pending_ack]
  port :cdma2sc_dat_slices => [:u_sg, :cdma2sc_dat_slices]
  port :cdma2sc_dat_updt => [:u_sg, :cdma2sc_dat_updt]
  port :cdma2sc_wmb_entries => [:u_sg, :cdma2sc_wmb_entries]
  port :cdma2sc_wt_entries => [:u_sg, :cdma2sc_wt_entries]
  port :cdma2sc_wt_kernels => [:u_sg, :cdma2sc_wt_kernels]
  port :cdma2sc_wt_pending_ack => [:u_sg, :cdma2sc_wt_pending_ack]
  port :cdma2sc_wt_updt => [:u_sg, :cdma2sc_wt_updt]
  port :pwrbus_ram_pd => [:u_sg, :pwrbus_ram_pd]
  port :reg2dp_atomics => [:u_sg, :reg2dp_atomics]
  port :reg2dp_batches => [:u_sg, :reg2dp_batches]
  port :reg2dp_conv_mode => [:u_sg, :reg2dp_conv_mode]
  port :reg2dp_data_bank => [:u_sg, :reg2dp_data_bank]
  port :reg2dp_data_reuse => [:u_sg, :reg2dp_data_reuse]
  port :reg2dp_datain_format => [:u_sg, :reg2dp_datain_format]
  port :reg2dp_datain_height_ext => [:u_sg, :reg2dp_datain_height_ext]
  port :reg2dp_dataout_height => [:u_sg, :reg2dp_dataout_height]
  port :reg2dp_dataout_width => [:u_sg, :reg2dp_dataout_width]
  port :reg2dp_op_en => [:u_sg, :reg2dp_op_en]
  port :reg2dp_proc_precision => [:u_sg, :reg2dp_proc_precision]
  port :reg2dp_rls_slices => [:u_sg, :reg2dp_rls_slices]
  port :reg2dp_skip_data_rls => [:u_sg, :reg2dp_skip_data_rls]
  port :reg2dp_skip_weight_rls => [:u_sg, :reg2dp_skip_weight_rls]
  port :reg2dp_weight_bank => [:u_sg, :reg2dp_weight_bank]
  port :reg2dp_weight_channel_ext => [:u_sg, :reg2dp_weight_channel_ext]
  port :reg2dp_weight_height_ext => [:u_sg, :reg2dp_weight_height_ext]
  port :reg2dp_weight_kernel => [:u_sg, :reg2dp_weight_kernel]
  port :reg2dp_weight_reuse => [:u_sg, :reg2dp_weight_reuse]
  port :reg2dp_weight_width_ext => [:u_sg, :reg2dp_weight_width_ext]
  port :reg2dp_y_extension => [:u_sg, :reg2dp_y_extension]
  port [:u_sg, :dp2reg_done] => :dp2reg_done
  port [:u_sg, :sc2cdma_dat_pending_req] => :sc2cdma_dat_pending_req
  port [:u_sg, :sc2cdma_wt_pending_req] => :sc2cdma_wt_pending_req
  port [:u_sg, :sc_state] => :u_sg_sc_state
  port [:u_sg, :sg2dl_pd] => :u_sg_sg2dl_pd
  port [:u_sg, :sg2dl_pvld] => :sg2dl_pvld
  port [:u_sg, :sg2dl_reuse_rls] => :sg2dl_reuse_rls
  port [:u_sg, :sg2wl_pd] => :u_sg_sg2wl_pd
  port [:u_sg, :sg2wl_pvld] => :sg2wl_pvld
  port [:u_sg, :sg2wl_reuse_rls] => :sg2wl_reuse_rls

  instance :u_wl, NvNvdlaCscWl
  port :nvdla_op_gated_clk_1 => [:u_wl, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_wl, :nvdla_core_rstn]
  port :sg2wl_pvld => [:u_wl, :sg2wl_pvld]
  port :sg2wl_pd => [:u_wl, :sg2wl_pd]
  port :sc_state => [:u_wl, :sc_state]
  port :sg2wl_reuse_rls => [:u_wl, :sg2wl_reuse_rls]
  port :sc2cdma_wt_pending_req => [:u_wl, :sc2cdma_wt_pending_req]
  port :cdma2sc_wt_updt => [:u_wl, :cdma2sc_wt_updt]
  port :cdma2sc_wt_kernels => [:u_wl, :cdma2sc_wt_kernels]
  port :cdma2sc_wt_entries => [:u_wl, :cdma2sc_wt_entries]
  port :cdma2sc_wmb_entries => [:u_wl, :cdma2sc_wmb_entries]
  port [:u_wl, :sc2cdma_wt_updt] => :sc2cdma_wt_updt
  port [:u_wl, :sc2cdma_wt_kernels] => :u_wl_sc2cdma_wt_kernels
  port [:u_wl, :sc2cdma_wt_entries] => :u_wl_sc2cdma_wt_entries
  port [:u_wl, :sc2cdma_wmb_entries] => :u_wl_sc2cdma_wmb_entries
  port [:u_wl, :sc2buf_wt_rd_en] => :sc2buf_wt_rd_en
  port [:u_wl, :sc2buf_wt_rd_addr] => :u_wl_sc2buf_wt_rd_addr
  port :sc2buf_wt_rd_valid => [:u_wl, :sc2buf_wt_rd_valid]
  port :sc2buf_wt_rd_data => [:u_wl, :sc2buf_wt_rd_data]
  port [:u_wl, :sc2mac_wt_a_pvld] => :sc2mac_wt_a_pvld
  port [:u_wl, :sc2mac_wt_a_mask] => :u_wl_sc2mac_wt_a_mask
  port [:u_wl, :sc2mac_wt_a_data0] => :u_wl_sc2mac_wt_a_data0
  port [:u_wl, :sc2mac_wt_a_data1] => :u_wl_sc2mac_wt_a_data1
  port [:u_wl, :sc2mac_wt_a_data2] => :u_wl_sc2mac_wt_a_data2
  port [:u_wl, :sc2mac_wt_a_data3] => :u_wl_sc2mac_wt_a_data3
  port [:u_wl, :sc2mac_wt_a_data4] => :u_wl_sc2mac_wt_a_data4
  port [:u_wl, :sc2mac_wt_a_data5] => :u_wl_sc2mac_wt_a_data5
  port [:u_wl, :sc2mac_wt_a_data6] => :u_wl_sc2mac_wt_a_data6
  port [:u_wl, :sc2mac_wt_a_data7] => :u_wl_sc2mac_wt_a_data7
  port [:u_wl, :sc2mac_wt_a_sel] => :u_wl_sc2mac_wt_a_sel
  port [:u_wl, :sc2mac_wt_b_pvld] => :sc2mac_wt_b_pvld
  port [:u_wl, :sc2mac_wt_b_mask] => :u_wl_sc2mac_wt_b_mask
  port [:u_wl, :sc2mac_wt_b_data0] => :u_wl_sc2mac_wt_b_data0
  port [:u_wl, :sc2mac_wt_b_data1] => :u_wl_sc2mac_wt_b_data1
  port [:u_wl, :sc2mac_wt_b_data2] => :u_wl_sc2mac_wt_b_data2
  port [:u_wl, :sc2mac_wt_b_data3] => :u_wl_sc2mac_wt_b_data3
  port [:u_wl, :sc2mac_wt_b_data4] => :u_wl_sc2mac_wt_b_data4
  port [:u_wl, :sc2mac_wt_b_data5] => :u_wl_sc2mac_wt_b_data5
  port [:u_wl, :sc2mac_wt_b_data6] => :u_wl_sc2mac_wt_b_data6
  port [:u_wl, :sc2mac_wt_b_data7] => :u_wl_sc2mac_wt_b_data7
  port [:u_wl, :sc2mac_wt_b_sel] => :u_wl_sc2mac_wt_b_sel
  port :nvdla_core_clk => [:u_wl, :nvdla_core_ng_clk]
  port :reg2dp_op_en => [:u_wl, :reg2dp_op_en]
  port :reg2dp_in_precision => [:u_wl, :reg2dp_in_precision]
  port :reg2dp_proc_precision => [:u_wl, :reg2dp_proc_precision]
  port :reg2dp_y_extension => [:u_wl, :reg2dp_y_extension]
  port :reg2dp_weight_reuse => [:u_wl, :reg2dp_weight_reuse]
  port :reg2dp_skip_weight_rls => [:u_wl, :reg2dp_skip_weight_rls]
  port :reg2dp_weight_format => [:u_wl, :reg2dp_weight_format]
  port :reg2dp_weight_bytes => [:u_wl, :reg2dp_weight_bytes]
  port :reg2dp_wmb_bytes => [:u_wl, :reg2dp_wmb_bytes]
  port :reg2dp_data_bank => [:u_wl, :reg2dp_data_bank]
  port :reg2dp_weight_bank => [:u_wl, :reg2dp_weight_bank]

  instance :u_dl, NvNvdlaCscDl
  port :nvdla_op_gated_clk_2 => [:u_dl, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dl, :nvdla_core_rstn]
  port :sg2dl_pvld => [:u_dl, :sg2dl_pvld]
  port :sg2dl_pd => [:u_dl, :sg2dl_pd]
  port :sc_state => [:u_dl, :sc_state]
  port :sg2dl_reuse_rls => [:u_dl, :sg2dl_reuse_rls]
  port :sc2cdma_dat_pending_req => [:u_dl, :sc2cdma_dat_pending_req]
  port :cdma2sc_dat_updt => [:u_dl, :cdma2sc_dat_updt]
  port :cdma2sc_dat_entries => [:u_dl, :cdma2sc_dat_entries]
  port :cdma2sc_dat_slices => [:u_dl, :cdma2sc_dat_slices]
  port [:u_dl, :sc2cdma_dat_updt] => :sc2cdma_dat_updt
  port [:u_dl, :sc2cdma_dat_entries] => :u_dl_sc2cdma_dat_entries
  port [:u_dl, :sc2cdma_dat_slices] => :u_dl_sc2cdma_dat_slices
  port [:u_dl, :sc2buf_dat_rd_en] => :sc2buf_dat_rd_en
  port [:u_dl, :sc2buf_dat_rd_addr] => :u_dl_sc2buf_dat_rd_addr
  port :sc2buf_dat_rd_valid => [:u_dl, :sc2buf_dat_rd_valid]
  port :sc2buf_dat_rd_data => [:u_dl, :sc2buf_dat_rd_data]
  port [:u_dl, :sc2buf_dat_rd_shift] => :sc2buf_dat_rd_shift
  port [:u_dl, :sc2buf_dat_rd_next1_en] => :sc2buf_dat_rd_next1_en
  port [:u_dl, :sc2buf_dat_rd_next1_addr] => :sc2buf_dat_rd_next1_addr
  port [:u_dl, :sc2mac_dat_a_pvld] => :sc2mac_dat_a_pvld
  port [:u_dl, :sc2mac_dat_a_mask] => :u_dl_sc2mac_dat_a_mask
  port [:u_dl, :sc2mac_dat_a_data0] => :u_dl_sc2mac_dat_a_data0
  port [:u_dl, :sc2mac_dat_a_data1] => :u_dl_sc2mac_dat_a_data1
  port [:u_dl, :sc2mac_dat_a_data2] => :u_dl_sc2mac_dat_a_data2
  port [:u_dl, :sc2mac_dat_a_data3] => :u_dl_sc2mac_dat_a_data3
  port [:u_dl, :sc2mac_dat_a_data4] => :u_dl_sc2mac_dat_a_data4
  port [:u_dl, :sc2mac_dat_a_data5] => :u_dl_sc2mac_dat_a_data5
  port [:u_dl, :sc2mac_dat_a_data6] => :u_dl_sc2mac_dat_a_data6
  port [:u_dl, :sc2mac_dat_a_data7] => :u_dl_sc2mac_dat_a_data7
  port [:u_dl, :sc2mac_dat_a_pd] => :u_dl_sc2mac_dat_a_pd
  port [:u_dl, :sc2mac_dat_b_pvld] => :sc2mac_dat_b_pvld
  port [:u_dl, :sc2mac_dat_b_mask] => :u_dl_sc2mac_dat_b_mask
  port [:u_dl, :sc2mac_dat_b_data0] => :u_dl_sc2mac_dat_b_data0
  port [:u_dl, :sc2mac_dat_b_data1] => :u_dl_sc2mac_dat_b_data1
  port [:u_dl, :sc2mac_dat_b_data2] => :u_dl_sc2mac_dat_b_data2
  port [:u_dl, :sc2mac_dat_b_data3] => :u_dl_sc2mac_dat_b_data3
  port [:u_dl, :sc2mac_dat_b_data4] => :u_dl_sc2mac_dat_b_data4
  port [:u_dl, :sc2mac_dat_b_data5] => :u_dl_sc2mac_dat_b_data5
  port [:u_dl, :sc2mac_dat_b_data6] => :u_dl_sc2mac_dat_b_data6
  port [:u_dl, :sc2mac_dat_b_data7] => :u_dl_sc2mac_dat_b_data7
  port [:u_dl, :sc2mac_dat_b_pd] => :u_dl_sc2mac_dat_b_pd
  port :nvdla_core_clk => [:u_dl, :nvdla_core_ng_clk]
  port :nvdla_wg_gated_clk => [:u_dl, :nvdla_wg_clk]
  port :reg2dp_op_en => [:u_dl, :reg2dp_op_en]
  port :reg2dp_conv_mode => [:u_dl, :reg2dp_conv_mode]
  port :reg2dp_batches => [:u_dl, :reg2dp_batches]
  port :reg2dp_proc_precision => [:u_dl, :reg2dp_proc_precision]
  port :reg2dp_datain_format => [:u_dl, :reg2dp_datain_format]
  port :reg2dp_skip_data_rls => [:u_dl, :reg2dp_skip_data_rls]
  port :reg2dp_datain_channel_ext => [:u_dl, :reg2dp_datain_channel_ext]
  port :reg2dp_datain_height_ext => [:u_dl, :reg2dp_datain_height_ext]
  port :reg2dp_datain_width_ext => [:u_dl, :reg2dp_datain_width_ext]
  port :reg2dp_y_extension => [:u_dl, :reg2dp_y_extension]
  port :reg2dp_weight_channel_ext => [:u_dl, :reg2dp_weight_channel_ext]
  port :reg2dp_entries => [:u_dl, :reg2dp_entries]
  port :reg2dp_dataout_width => [:u_dl, :reg2dp_dataout_width]
  port :reg2dp_rls_slices => [:u_dl, :reg2dp_rls_slices]
  port :reg2dp_conv_x_stride_ext => [:u_dl, :reg2dp_conv_x_stride_ext]
  port :reg2dp_conv_y_stride_ext => [:u_dl, :reg2dp_conv_y_stride_ext]
  port :reg2dp_x_dilation_ext => [:u_dl, :reg2dp_x_dilation_ext]
  port :reg2dp_y_dilation_ext => [:u_dl, :reg2dp_y_dilation_ext]
  port :reg2dp_pad_left => [:u_dl, :reg2dp_pad_left]
  port :reg2dp_pad_top => [:u_dl, :reg2dp_pad_top]
  port :reg2dp_pad_value => [:u_dl, :reg2dp_pad_value]
  port :reg2dp_data_bank => [:u_dl, :reg2dp_data_bank]
  port :reg2dp_pra_truncate => [:u_dl, :reg2dp_pra_truncate]
  port [:u_dl, :slcg_wg_en] => :slcg_wg_en

  instance :u_slcg_op_0, NvNvdlaCscSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_0, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_0, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_0, :nvdla_core_rstn]
  port :u_slcg_op_0_slcg_en_src_0 => [:u_slcg_op_0, :slcg_en_src_0]
  port :u_slcg_op_0_slcg_en_src_1 => [:u_slcg_op_0, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_0, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_0, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_0

  instance :u_slcg_op_1, NvNvdlaCscSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_1, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_1, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_1, :nvdla_core_rstn]
  port :u_slcg_op_1_slcg_en_src_0 => [:u_slcg_op_1, :slcg_en_src_0]
  port :u_slcg_op_1_slcg_en_src_1 => [:u_slcg_op_1, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_1, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_1, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_1

  instance :u_slcg_op_2, NvNvdlaCscSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_op_2, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_op_2, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_op_2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_op_2, :nvdla_core_rstn]
  port :u_slcg_op_2_slcg_en_src_0 => [:u_slcg_op_2, :slcg_en_src_0]
  port :u_slcg_op_2_slcg_en_src_1 => [:u_slcg_op_2, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_op_2, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_op_2, :nvdla_core_gated_clk] => :nvdla_op_gated_clk_2

  instance :u_slcg_wg, NvNvdlaCscSlcg
  port :dla_clk_ovr_on_sync => [:u_slcg_wg, :dla_clk_ovr_on_sync]
  port :global_clk_ovr_on_sync => [:u_slcg_wg, :global_clk_ovr_on_sync]
  port :nvdla_core_clk => [:u_slcg_wg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_slcg_wg, :nvdla_core_rstn]
  port :u_slcg_wg_slcg_en_src_0 => [:u_slcg_wg, :slcg_en_src_0]
  port :slcg_wg_en => [:u_slcg_wg, :slcg_en_src_1]
  port :tmc2slcg_disable_clock_gating => [:u_slcg_wg, :tmc2slcg_disable_clock_gating]
  port [:u_slcg_wg, :nvdla_core_gated_clk] => :nvdla_wg_gated_clk

  behavior do
    csc2csb_resp_pd <= u_regfile_csc2csb_resp_pd
    reg2dp_atomics <= u_regfile_reg2dp_atomics
    reg2dp_batches <= u_regfile_reg2dp_batches
    reg2dp_conv_x_stride_ext <= u_regfile_reg2dp_conv_x_stride_ext
    reg2dp_conv_y_stride_ext <= u_regfile_reg2dp_conv_y_stride_ext
    reg2dp_cya <= u_regfile_reg2dp_cya
    reg2dp_data_bank <= u_regfile_reg2dp_data_bank
    reg2dp_datain_channel_ext <= u_regfile_reg2dp_datain_channel_ext
    reg2dp_datain_height_ext <= u_regfile_reg2dp_datain_height_ext
    reg2dp_datain_width_ext <= u_regfile_reg2dp_datain_width_ext
    reg2dp_dataout_channel <= u_regfile_reg2dp_dataout_channel
    reg2dp_dataout_height <= u_regfile_reg2dp_dataout_height
    reg2dp_dataout_width <= u_regfile_reg2dp_dataout_width
    reg2dp_entries <= u_regfile_reg2dp_entries
    reg2dp_in_precision <= u_regfile_reg2dp_in_precision
    reg2dp_pad_left <= u_regfile_reg2dp_pad_left
    reg2dp_pad_top <= u_regfile_reg2dp_pad_top
    reg2dp_pad_value <= u_regfile_reg2dp_pad_value
    reg2dp_pra_truncate <= u_regfile_reg2dp_pra_truncate
    reg2dp_proc_precision <= u_regfile_reg2dp_proc_precision
    reg2dp_rls_slices <= u_regfile_reg2dp_rls_slices
    reg2dp_weight_bank <= u_regfile_reg2dp_weight_bank
    reg2dp_weight_bytes <= u_regfile_reg2dp_weight_bytes
    reg2dp_weight_channel_ext <= u_regfile_reg2dp_weight_channel_ext
    reg2dp_weight_height_ext <= u_regfile_reg2dp_weight_height_ext
    reg2dp_weight_kernel <= u_regfile_reg2dp_weight_kernel
    reg2dp_weight_width_ext <= u_regfile_reg2dp_weight_width_ext
    reg2dp_wmb_bytes <= u_regfile_reg2dp_wmb_bytes
    reg2dp_x_dilation_ext <= u_regfile_reg2dp_x_dilation_ext
    reg2dp_y_dilation_ext <= u_regfile_reg2dp_y_dilation_ext
    reg2dp_y_extension <= u_regfile_reg2dp_y_extension
    slcg_op_en <= u_regfile_slcg_op_en
    sc_state <= u_sg_sc_state
    sg2dl_pd <= u_sg_sg2dl_pd
    sg2wl_pd <= u_sg_sg2wl_pd
    sc2cdma_wt_kernels <= u_wl_sc2cdma_wt_kernels
    sc2cdma_wt_entries <= u_wl_sc2cdma_wt_entries
    sc2cdma_wmb_entries <= u_wl_sc2cdma_wmb_entries
    sc2buf_wt_rd_addr <= u_wl_sc2buf_wt_rd_addr
    sc2mac_wt_a_mask <= u_wl_sc2mac_wt_a_mask
    sc2mac_wt_a_data0 <= u_wl_sc2mac_wt_a_data0
    sc2mac_wt_a_data1 <= u_wl_sc2mac_wt_a_data1
    sc2mac_wt_a_data2 <= u_wl_sc2mac_wt_a_data2
    sc2mac_wt_a_data3 <= u_wl_sc2mac_wt_a_data3
    sc2mac_wt_a_data4 <= u_wl_sc2mac_wt_a_data4
    sc2mac_wt_a_data5 <= u_wl_sc2mac_wt_a_data5
    sc2mac_wt_a_data6 <= u_wl_sc2mac_wt_a_data6
    sc2mac_wt_a_data7 <= u_wl_sc2mac_wt_a_data7
    sc2mac_wt_a_sel <= u_wl_sc2mac_wt_a_sel
    sc2mac_wt_b_mask <= u_wl_sc2mac_wt_b_mask
    sc2mac_wt_b_data0 <= u_wl_sc2mac_wt_b_data0
    sc2mac_wt_b_data1 <= u_wl_sc2mac_wt_b_data1
    sc2mac_wt_b_data2 <= u_wl_sc2mac_wt_b_data2
    sc2mac_wt_b_data3 <= u_wl_sc2mac_wt_b_data3
    sc2mac_wt_b_data4 <= u_wl_sc2mac_wt_b_data4
    sc2mac_wt_b_data5 <= u_wl_sc2mac_wt_b_data5
    sc2mac_wt_b_data6 <= u_wl_sc2mac_wt_b_data6
    sc2mac_wt_b_data7 <= u_wl_sc2mac_wt_b_data7
    sc2mac_wt_b_sel <= u_wl_sc2mac_wt_b_sel
    sc2cdma_dat_entries <= u_dl_sc2cdma_dat_entries
    sc2cdma_dat_slices <= u_dl_sc2cdma_dat_slices
    sc2buf_dat_rd_addr <= u_dl_sc2buf_dat_rd_addr
    sc2mac_dat_a_mask <= u_dl_sc2mac_dat_a_mask
    sc2mac_dat_a_data0 <= u_dl_sc2mac_dat_a_data0
    sc2mac_dat_a_data1 <= u_dl_sc2mac_dat_a_data1
    sc2mac_dat_a_data2 <= u_dl_sc2mac_dat_a_data2
    sc2mac_dat_a_data3 <= u_dl_sc2mac_dat_a_data3
    sc2mac_dat_a_data4 <= u_dl_sc2mac_dat_a_data4
    sc2mac_dat_a_data5 <= u_dl_sc2mac_dat_a_data5
    sc2mac_dat_a_data6 <= u_dl_sc2mac_dat_a_data6
    sc2mac_dat_a_data7 <= u_dl_sc2mac_dat_a_data7
    sc2mac_dat_a_pd <= u_dl_sc2mac_dat_a_pd
    sc2mac_dat_b_mask <= u_dl_sc2mac_dat_b_mask
    sc2mac_dat_b_data0 <= u_dl_sc2mac_dat_b_data0
    sc2mac_dat_b_data1 <= u_dl_sc2mac_dat_b_data1
    sc2mac_dat_b_data2 <= u_dl_sc2mac_dat_b_data2
    sc2mac_dat_b_data3 <= u_dl_sc2mac_dat_b_data3
    sc2mac_dat_b_data4 <= u_dl_sc2mac_dat_b_data4
    sc2mac_dat_b_data5 <= u_dl_sc2mac_dat_b_data5
    sc2mac_dat_b_data6 <= u_dl_sc2mac_dat_b_data6
    sc2mac_dat_b_data7 <= u_dl_sc2mac_dat_b_data7
    sc2mac_dat_b_pd <= u_dl_sc2mac_dat_b_pd
    u_slcg_op_0_slcg_en_src_0 <= slcg_op_en[0]
    u_slcg_op_0_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_op_1_slcg_en_src_0 <= slcg_op_en[1]
    u_slcg_op_1_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_op_2_slcg_en_src_0 <= slcg_op_en[2]
    u_slcg_op_2_slcg_en_src_1 <= lit(1, width: 1)
    u_slcg_wg_slcg_en_src_0 <= slcg_op_en[3]
  end
end
