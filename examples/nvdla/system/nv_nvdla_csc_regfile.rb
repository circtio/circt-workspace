# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csc/NV_NVDLA_CSC_regfile.v:2 (fixed configuration)
class NvNvdlaCscRegfile < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CSC_regfile"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :csb2csc_req_pd, width: 63
  input :csb2csc_req_pvld
  input :dp2reg_done
  output :csb2csc_req_prdy
  output :csc2csb_resp_pd, width: 34
  output :csc2csb_resp_valid
  output :reg2dp_atomics, width: 21
  output :reg2dp_batches, width: 5
  output :reg2dp_conv_mode
  output :reg2dp_conv_x_stride_ext, width: 3
  output :reg2dp_conv_y_stride_ext, width: 3
  output :reg2dp_cya, width: 32
  output :reg2dp_data_bank, width: 5
  output :reg2dp_data_reuse
  output :reg2dp_datain_channel_ext, width: 13
  output :reg2dp_datain_format
  output :reg2dp_datain_height_ext, width: 13
  output :reg2dp_datain_width_ext, width: 13
  output :reg2dp_dataout_channel, width: 13
  output :reg2dp_dataout_height, width: 13
  output :reg2dp_dataout_width, width: 13
  output :reg2dp_entries, width: 14
  output :reg2dp_in_precision, width: 2
  output :reg2dp_op_en
  output :reg2dp_pad_left, width: 5
  output :reg2dp_pad_top, width: 5
  output :reg2dp_pad_value, width: 16
  output :reg2dp_pra_truncate, width: 2
  output :reg2dp_proc_precision, width: 2
  output :reg2dp_rls_slices, width: 12
  output :reg2dp_skip_data_rls
  output :reg2dp_skip_weight_rls
  output :reg2dp_weight_bank, width: 5
  output :reg2dp_weight_bytes, width: 32
  output :reg2dp_weight_channel_ext, width: 13
  output :reg2dp_weight_format
  output :reg2dp_weight_height_ext, width: 5
  output :reg2dp_weight_kernel, width: 13
  output :reg2dp_weight_reuse
  output :reg2dp_weight_width_ext, width: 5
  output :reg2dp_wmb_bytes, width: 28
  output :reg2dp_x_dilation_ext, width: 5
  output :reg2dp_y_dilation_ext, width: 5
  output :reg2dp_y_extension, width: 2
  output :slcg_op_en, width: 4

  wire :csb_rresp_error
  wire :csb_rresp_pd_w, width: 34
  wire :csb_rresp_rdat, width: 32
  wire :csb_wresp_error
  wire :csb_wresp_pd_w, width: 34
  wire :csb_wresp_rdat, width: 32
  wire :d0_reg_offset, width: 24
  wire :d0_reg_rd_data, width: 32
  wire :d0_reg_wr_data, width: 32
  wire :d0_reg_wr_en
  wire :d1_reg_offset, width: 24
  wire :d1_reg_rd_data, width: 32
  wire :d1_reg_wr_data, width: 32
  wire :d1_reg_wr_en
  wire :dp2reg_consumer_w
  wire :reg2dp_d0_atomics, width: 21
  wire :reg2dp_d0_batches, width: 5
  wire :reg2dp_d0_conv_mode
  wire :reg2dp_d0_conv_x_stride_ext, width: 3
  wire :reg2dp_d0_conv_y_stride_ext, width: 3
  wire :reg2dp_d0_cya, width: 32
  wire :reg2dp_d0_data_bank, width: 5
  wire :reg2dp_d0_data_reuse
  wire :reg2dp_d0_datain_channel_ext, width: 13
  wire :reg2dp_d0_datain_format
  wire :reg2dp_d0_datain_height_ext, width: 13
  wire :reg2dp_d0_datain_width_ext, width: 13
  wire :reg2dp_d0_dataout_channel, width: 13
  wire :reg2dp_d0_dataout_height, width: 13
  wire :reg2dp_d0_dataout_width, width: 13
  wire :reg2dp_d0_entries, width: 14
  wire :reg2dp_d0_in_precision, width: 2
  wire :reg2dp_d0_op_en_trigger
  wire :reg2dp_d0_pad_left, width: 5
  wire :reg2dp_d0_pad_top, width: 5
  wire :reg2dp_d0_pad_value, width: 16
  wire :reg2dp_d0_pra_truncate, width: 2
  wire :reg2dp_d0_proc_precision, width: 2
  wire :reg2dp_d0_rls_slices, width: 12
  wire :reg2dp_d0_skip_data_rls
  wire :reg2dp_d0_skip_weight_rls
  wire :reg2dp_d0_weight_bank, width: 5
  wire :reg2dp_d0_weight_bytes, width: 32
  wire :reg2dp_d0_weight_channel_ext, width: 13
  wire :reg2dp_d0_weight_format
  wire :reg2dp_d0_weight_height_ext, width: 5
  wire :reg2dp_d0_weight_kernel, width: 13
  wire :reg2dp_d0_weight_reuse
  wire :reg2dp_d0_weight_width_ext, width: 5
  wire :reg2dp_d0_wmb_bytes, width: 28
  wire :reg2dp_d0_x_dilation_ext, width: 5
  wire :reg2dp_d0_y_dilation_ext, width: 5
  wire :reg2dp_d0_y_extension, width: 2
  wire :reg2dp_d1_atomics, width: 21
  wire :reg2dp_d1_batches, width: 5
  wire :reg2dp_d1_conv_mode
  wire :reg2dp_d1_conv_x_stride_ext, width: 3
  wire :reg2dp_d1_conv_y_stride_ext, width: 3
  wire :reg2dp_d1_cya, width: 32
  wire :reg2dp_d1_data_bank, width: 5
  wire :reg2dp_d1_data_reuse
  wire :reg2dp_d1_datain_channel_ext, width: 13
  wire :reg2dp_d1_datain_format
  wire :reg2dp_d1_datain_height_ext, width: 13
  wire :reg2dp_d1_datain_width_ext, width: 13
  wire :reg2dp_d1_dataout_channel, width: 13
  wire :reg2dp_d1_dataout_height, width: 13
  wire :reg2dp_d1_dataout_width, width: 13
  wire :reg2dp_d1_entries, width: 14
  wire :reg2dp_d1_in_precision, width: 2
  wire :reg2dp_d1_op_en_trigger
  wire :reg2dp_d1_pad_left, width: 5
  wire :reg2dp_d1_pad_top, width: 5
  wire :reg2dp_d1_pad_value, width: 16
  wire :reg2dp_d1_pra_truncate, width: 2
  wire :reg2dp_d1_proc_precision, width: 2
  wire :reg2dp_d1_rls_slices, width: 12
  wire :reg2dp_d1_skip_data_rls
  wire :reg2dp_d1_skip_weight_rls
  wire :reg2dp_d1_weight_bank, width: 5
  wire :reg2dp_d1_weight_bytes, width: 32
  wire :reg2dp_d1_weight_channel_ext, width: 13
  wire :reg2dp_d1_weight_format
  wire :reg2dp_d1_weight_height_ext, width: 5
  wire :reg2dp_d1_weight_kernel, width: 13
  wire :reg2dp_d1_weight_reuse
  wire :reg2dp_d1_weight_width_ext, width: 5
  wire :reg2dp_d1_wmb_bytes, width: 28
  wire :reg2dp_d1_x_dilation_ext, width: 5
  wire :reg2dp_d1_y_dilation_ext, width: 5
  wire :reg2dp_d1_y_extension, width: 2
  wire :reg2dp_op_en_reg_w, width: 3
  wire :reg2dp_producer
  wire :reg_offset, width: 24
  wire :reg_rd_data, width: 32
  wire :reg_rd_en
  wire :reg_wr_data, width: 32
  wire :reg_wr_en
  wire :req_addr, width: 22
  wire :req_level, width: 2
  wire :req_nposted
  wire :req_srcpriv
  wire :req_wdat, width: 32
  wire :req_wrbe, width: 4
  wire :req_write
  wire :s_reg_offset, width: 24
  wire :s_reg_rd_data, width: 32
  wire :s_reg_wr_data, width: 32
  wire :s_reg_wr_en
  wire :select_d0
  wire :select_d1
  wire :select_s
  wire :slcg_op_en_d0, width: 4
  wire :dp2reg_consumer
  wire :dp2reg_status_0, width: 2
  wire :dp2reg_status_1, width: 2
  wire :reg2dp_d0_op_en
  wire :reg2dp_d0_op_en_w
  wire :reg2dp_d1_op_en
  wire :reg2dp_d1_op_en_w
  wire :reg2dp_op_en_ori
  wire :reg2dp_op_en_reg, width: 3
  wire :req_pd, width: 63
  wire :req_pvld
  wire :slcg_op_en_d1, width: 4
  wire :slcg_op_en_d2, width: 4
  wire :slcg_op_en_d3, width: 4
  wire :u_single_reg_reg_rd_data, width: 32
  wire :u_single_reg_reg_offset, width: 12
  wire :u_dual_reg_d0_reg_rd_data, width: 32
  wire :u_dual_reg_d0_reg_offset, width: 12
  wire :u_dual_reg_d0_atomics, width: 21
  wire :u_dual_reg_d0_data_bank, width: 5
  wire :u_dual_reg_d0_weight_bank, width: 5
  wire :u_dual_reg_d0_batches, width: 5
  wire :u_dual_reg_d0_conv_x_stride_ext, width: 3
  wire :u_dual_reg_d0_conv_y_stride_ext, width: 3
  wire :u_dual_reg_d0_cya, width: 32
  wire :u_dual_reg_d0_datain_height_ext, width: 13
  wire :u_dual_reg_d0_datain_width_ext, width: 13
  wire :u_dual_reg_d0_datain_channel_ext, width: 13
  wire :u_dual_reg_d0_dataout_height, width: 13
  wire :u_dual_reg_d0_dataout_width, width: 13
  wire :u_dual_reg_d0_dataout_channel, width: 13
  wire :u_dual_reg_d0_x_dilation_ext, width: 5
  wire :u_dual_reg_d0_y_dilation_ext, width: 5
  wire :u_dual_reg_d0_entries, width: 14
  wire :u_dual_reg_d0_in_precision, width: 2
  wire :u_dual_reg_d0_proc_precision, width: 2
  wire :u_dual_reg_d0_y_extension, width: 2
  wire :u_dual_reg_d0_pra_truncate, width: 2
  wire :u_dual_reg_d0_rls_slices, width: 12
  wire :u_dual_reg_d0_weight_bytes, width: 32
  wire :u_dual_reg_d0_weight_height_ext, width: 5
  wire :u_dual_reg_d0_weight_width_ext, width: 5
  wire :u_dual_reg_d0_weight_channel_ext, width: 13
  wire :u_dual_reg_d0_weight_kernel, width: 13
  wire :u_dual_reg_d0_wmb_bytes, width: 28
  wire :u_dual_reg_d0_pad_left, width: 5
  wire :u_dual_reg_d0_pad_top, width: 5
  wire :u_dual_reg_d0_pad_value, width: 16
  wire :u_dual_reg_d1_reg_rd_data, width: 32
  wire :u_dual_reg_d1_reg_offset, width: 12
  wire :u_dual_reg_d1_atomics, width: 21
  wire :u_dual_reg_d1_data_bank, width: 5
  wire :u_dual_reg_d1_weight_bank, width: 5
  wire :u_dual_reg_d1_batches, width: 5
  wire :u_dual_reg_d1_conv_x_stride_ext, width: 3
  wire :u_dual_reg_d1_conv_y_stride_ext, width: 3
  wire :u_dual_reg_d1_cya, width: 32
  wire :u_dual_reg_d1_datain_height_ext, width: 13
  wire :u_dual_reg_d1_datain_width_ext, width: 13
  wire :u_dual_reg_d1_datain_channel_ext, width: 13
  wire :u_dual_reg_d1_dataout_height, width: 13
  wire :u_dual_reg_d1_dataout_width, width: 13
  wire :u_dual_reg_d1_dataout_channel, width: 13
  wire :u_dual_reg_d1_x_dilation_ext, width: 5
  wire :u_dual_reg_d1_y_dilation_ext, width: 5
  wire :u_dual_reg_d1_entries, width: 14
  wire :u_dual_reg_d1_in_precision, width: 2
  wire :u_dual_reg_d1_proc_precision, width: 2
  wire :u_dual_reg_d1_y_extension, width: 2
  wire :u_dual_reg_d1_pra_truncate, width: 2
  wire :u_dual_reg_d1_rls_slices, width: 12
  wire :u_dual_reg_d1_weight_bytes, width: 32
  wire :u_dual_reg_d1_weight_height_ext, width: 5
  wire :u_dual_reg_d1_weight_width_ext, width: 5
  wire :u_dual_reg_d1_weight_channel_ext, width: 13
  wire :u_dual_reg_d1_weight_kernel, width: 13
  wire :u_dual_reg_d1_wmb_bytes, width: 28
  wire :u_dual_reg_d1_pad_left, width: 5
  wire :u_dual_reg_d1_pad_top, width: 5
  wire :u_dual_reg_d1_pad_value, width: 16

  instance :u_single_reg, NvNvdlaCscSingleReg
  port [:u_single_reg, :reg_rd_data] => :u_single_reg_reg_rd_data
  port :u_single_reg_reg_offset => [:u_single_reg, :reg_offset]
  port :s_reg_wr_data => [:u_single_reg, :reg_wr_data]
  port :s_reg_wr_en => [:u_single_reg, :reg_wr_en]
  port :nvdla_core_clk => [:u_single_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_single_reg, :nvdla_core_rstn]
  port [:u_single_reg, :producer] => :reg2dp_producer
  port :dp2reg_consumer => [:u_single_reg, :consumer]
  port :dp2reg_status_0 => [:u_single_reg, :status_0]
  port :dp2reg_status_1 => [:u_single_reg, :status_1]

  instance :u_dual_reg_d0, NvNvdlaCscDualReg
  port [:u_dual_reg_d0, :reg_rd_data] => :u_dual_reg_d0_reg_rd_data
  port :u_dual_reg_d0_reg_offset => [:u_dual_reg_d0, :reg_offset]
  port :d0_reg_wr_data => [:u_dual_reg_d0, :reg_wr_data]
  port :d0_reg_wr_en => [:u_dual_reg_d0, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d0, :nvdla_core_rstn]
  port [:u_dual_reg_d0, :atomics] => :u_dual_reg_d0_atomics
  port [:u_dual_reg_d0, :data_bank] => :u_dual_reg_d0_data_bank
  port [:u_dual_reg_d0, :weight_bank] => :u_dual_reg_d0_weight_bank
  port [:u_dual_reg_d0, :batches] => :u_dual_reg_d0_batches
  port [:u_dual_reg_d0, :conv_x_stride_ext] => :u_dual_reg_d0_conv_x_stride_ext
  port [:u_dual_reg_d0, :conv_y_stride_ext] => :u_dual_reg_d0_conv_y_stride_ext
  port [:u_dual_reg_d0, :cya] => :u_dual_reg_d0_cya
  port [:u_dual_reg_d0, :datain_format] => :reg2dp_d0_datain_format
  port [:u_dual_reg_d0, :datain_height_ext] => :u_dual_reg_d0_datain_height_ext
  port [:u_dual_reg_d0, :datain_width_ext] => :u_dual_reg_d0_datain_width_ext
  port [:u_dual_reg_d0, :datain_channel_ext] => :u_dual_reg_d0_datain_channel_ext
  port [:u_dual_reg_d0, :dataout_height] => :u_dual_reg_d0_dataout_height
  port [:u_dual_reg_d0, :dataout_width] => :u_dual_reg_d0_dataout_width
  port [:u_dual_reg_d0, :dataout_channel] => :u_dual_reg_d0_dataout_channel
  port [:u_dual_reg_d0, :x_dilation_ext] => :u_dual_reg_d0_x_dilation_ext
  port [:u_dual_reg_d0, :y_dilation_ext] => :u_dual_reg_d0_y_dilation_ext
  port [:u_dual_reg_d0, :entries] => :u_dual_reg_d0_entries
  port [:u_dual_reg_d0, :conv_mode] => :reg2dp_d0_conv_mode
  port [:u_dual_reg_d0, :data_reuse] => :reg2dp_d0_data_reuse
  port [:u_dual_reg_d0, :in_precision] => :u_dual_reg_d0_in_precision
  port [:u_dual_reg_d0, :proc_precision] => :u_dual_reg_d0_proc_precision
  port [:u_dual_reg_d0, :skip_data_rls] => :reg2dp_d0_skip_data_rls
  port [:u_dual_reg_d0, :skip_weight_rls] => :reg2dp_d0_skip_weight_rls
  port [:u_dual_reg_d0, :weight_reuse] => :reg2dp_d0_weight_reuse
  port [:u_dual_reg_d0, :op_en_trigger] => :reg2dp_d0_op_en_trigger
  port [:u_dual_reg_d0, :y_extension] => :u_dual_reg_d0_y_extension
  port [:u_dual_reg_d0, :pra_truncate] => :u_dual_reg_d0_pra_truncate
  port [:u_dual_reg_d0, :rls_slices] => :u_dual_reg_d0_rls_slices
  port [:u_dual_reg_d0, :weight_bytes] => :u_dual_reg_d0_weight_bytes
  port [:u_dual_reg_d0, :weight_format] => :reg2dp_d0_weight_format
  port [:u_dual_reg_d0, :weight_height_ext] => :u_dual_reg_d0_weight_height_ext
  port [:u_dual_reg_d0, :weight_width_ext] => :u_dual_reg_d0_weight_width_ext
  port [:u_dual_reg_d0, :weight_channel_ext] => :u_dual_reg_d0_weight_channel_ext
  port [:u_dual_reg_d0, :weight_kernel] => :u_dual_reg_d0_weight_kernel
  port [:u_dual_reg_d0, :wmb_bytes] => :u_dual_reg_d0_wmb_bytes
  port [:u_dual_reg_d0, :pad_left] => :u_dual_reg_d0_pad_left
  port [:u_dual_reg_d0, :pad_top] => :u_dual_reg_d0_pad_top
  port [:u_dual_reg_d0, :pad_value] => :u_dual_reg_d0_pad_value
  port :reg2dp_d0_op_en => [:u_dual_reg_d0, :op_en]

  instance :u_dual_reg_d1, NvNvdlaCscDualReg
  port [:u_dual_reg_d1, :reg_rd_data] => :u_dual_reg_d1_reg_rd_data
  port :u_dual_reg_d1_reg_offset => [:u_dual_reg_d1, :reg_offset]
  port :d1_reg_wr_data => [:u_dual_reg_d1, :reg_wr_data]
  port :d1_reg_wr_en => [:u_dual_reg_d1, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d1, :nvdla_core_rstn]
  port [:u_dual_reg_d1, :atomics] => :u_dual_reg_d1_atomics
  port [:u_dual_reg_d1, :data_bank] => :u_dual_reg_d1_data_bank
  port [:u_dual_reg_d1, :weight_bank] => :u_dual_reg_d1_weight_bank
  port [:u_dual_reg_d1, :batches] => :u_dual_reg_d1_batches
  port [:u_dual_reg_d1, :conv_x_stride_ext] => :u_dual_reg_d1_conv_x_stride_ext
  port [:u_dual_reg_d1, :conv_y_stride_ext] => :u_dual_reg_d1_conv_y_stride_ext
  port [:u_dual_reg_d1, :cya] => :u_dual_reg_d1_cya
  port [:u_dual_reg_d1, :datain_format] => :reg2dp_d1_datain_format
  port [:u_dual_reg_d1, :datain_height_ext] => :u_dual_reg_d1_datain_height_ext
  port [:u_dual_reg_d1, :datain_width_ext] => :u_dual_reg_d1_datain_width_ext
  port [:u_dual_reg_d1, :datain_channel_ext] => :u_dual_reg_d1_datain_channel_ext
  port [:u_dual_reg_d1, :dataout_height] => :u_dual_reg_d1_dataout_height
  port [:u_dual_reg_d1, :dataout_width] => :u_dual_reg_d1_dataout_width
  port [:u_dual_reg_d1, :dataout_channel] => :u_dual_reg_d1_dataout_channel
  port [:u_dual_reg_d1, :x_dilation_ext] => :u_dual_reg_d1_x_dilation_ext
  port [:u_dual_reg_d1, :y_dilation_ext] => :u_dual_reg_d1_y_dilation_ext
  port [:u_dual_reg_d1, :entries] => :u_dual_reg_d1_entries
  port [:u_dual_reg_d1, :conv_mode] => :reg2dp_d1_conv_mode
  port [:u_dual_reg_d1, :data_reuse] => :reg2dp_d1_data_reuse
  port [:u_dual_reg_d1, :in_precision] => :u_dual_reg_d1_in_precision
  port [:u_dual_reg_d1, :proc_precision] => :u_dual_reg_d1_proc_precision
  port [:u_dual_reg_d1, :skip_data_rls] => :reg2dp_d1_skip_data_rls
  port [:u_dual_reg_d1, :skip_weight_rls] => :reg2dp_d1_skip_weight_rls
  port [:u_dual_reg_d1, :weight_reuse] => :reg2dp_d1_weight_reuse
  port [:u_dual_reg_d1, :op_en_trigger] => :reg2dp_d1_op_en_trigger
  port [:u_dual_reg_d1, :y_extension] => :u_dual_reg_d1_y_extension
  port [:u_dual_reg_d1, :pra_truncate] => :u_dual_reg_d1_pra_truncate
  port [:u_dual_reg_d1, :rls_slices] => :u_dual_reg_d1_rls_slices
  port [:u_dual_reg_d1, :weight_bytes] => :u_dual_reg_d1_weight_bytes
  port [:u_dual_reg_d1, :weight_format] => :reg2dp_d1_weight_format
  port [:u_dual_reg_d1, :weight_height_ext] => :u_dual_reg_d1_weight_height_ext
  port [:u_dual_reg_d1, :weight_width_ext] => :u_dual_reg_d1_weight_width_ext
  port [:u_dual_reg_d1, :weight_channel_ext] => :u_dual_reg_d1_weight_channel_ext
  port [:u_dual_reg_d1, :weight_kernel] => :u_dual_reg_d1_weight_kernel
  port [:u_dual_reg_d1, :wmb_bytes] => :u_dual_reg_d1_wmb_bytes
  port [:u_dual_reg_d1, :pad_left] => :u_dual_reg_d1_pad_left
  port [:u_dual_reg_d1, :pad_top] => :u_dual_reg_d1_pad_top
  port [:u_dual_reg_d1, :pad_value] => :u_dual_reg_d1_pad_value
  port :reg2dp_d1_op_en => [:u_dual_reg_d1, :op_en]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_consumer: 0 } do
    dp2reg_consumer <= case_expr(dp2reg_done, {
      1 => dp2reg_consumer_w,
      0 => dp2reg_consumer
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_d0_op_en: 0 } do
    reg2dp_d0_op_en <= reg2dp_d0_op_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_d1_op_en: 0 } do
    reg2dp_d1_op_en <= reg2dp_d1_op_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_op_en_reg: 0 } do
    reg2dp_op_en_reg <= reg2dp_op_en_reg_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d1: 0 } do
    slcg_op_en_d1 <= slcg_op_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d2: 0 } do
    slcg_op_en_d2 <= slcg_op_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d3: 0 } do
    slcg_op_en_d3 <= slcg_op_en_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pvld: 0 } do
    req_pvld <= csb2csc_req_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pd: 0 } do
    req_pd <= case_expr(csb2csc_req_pvld, {
      1 => csb2csc_req_pd,
      0 => req_pd
    }, default: lit(0, width: 63), width: 63)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csc2csb_resp_pd: 0 } do
    csc2csb_resp_pd <= mux(reg_rd_en, csb_rresp_pd_w, mux((reg_wr_en & req_nposted), csb_wresp_pd_w, csc2csb_resp_pd))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { csc2csb_resp_valid: 0 } do
    csc2csb_resp_valid <= ((reg_wr_en & req_nposted) | reg_rd_en)
  end

  behavior do
    dp2reg_consumer_w <= (~dp2reg_consumer)
    dp2reg_status_0 <= mux((reg2dp_d0_op_en == lit(0, width: 1)), lit(0, width: 2), mux((dp2reg_consumer == lit(1, width: 1)), lit(2, width: 2), lit(1, width: 2)))
    dp2reg_status_1 <= mux((reg2dp_d1_op_en == lit(0, width: 1)), lit(0, width: 2), mux((dp2reg_consumer == lit(0, width: 1)), lit(2, width: 2), lit(1, width: 2)))
    reg2dp_d0_op_en_w <= mux(((~reg2dp_d0_op_en) & reg2dp_d0_op_en_trigger), reg_wr_data[0], mux((dp2reg_done & (dp2reg_consumer == lit(0, width: 1))), lit(0, width: 1), reg2dp_d0_op_en))
    reg2dp_d1_op_en_w <= mux(((~reg2dp_d1_op_en) & reg2dp_d1_op_en_trigger), reg_wr_data[0], mux((dp2reg_done & (dp2reg_consumer == lit(1, width: 1))), lit(0, width: 1), reg2dp_d1_op_en))
    reg2dp_op_en_ori <= mux(dp2reg_consumer, reg2dp_d1_op_en, reg2dp_d0_op_en)
    reg2dp_op_en_reg_w <= mux(dp2reg_done, lit(0, width: 3), cat(reg2dp_op_en_reg[1..0], reg2dp_op_en_ori))
    reg2dp_op_en <= reg2dp_op_en_reg[2]
    slcg_op_en_d0 <= reg2dp_op_en_ori.replicate(4)
    slcg_op_en <= slcg_op_en_d3
    select_s <= (reg_offset[11..0].resize(32) < lit(8, width: 32))
    select_d0 <= (reg_offset[11..0].resize(32).uge(lit(8, width: 32)) & (reg2dp_producer == lit(0, width: 1)))
    select_d1 <= (reg_offset[11..0].resize(32).uge(lit(8, width: 32)) & (reg2dp_producer == lit(1, width: 1)))
    s_reg_wr_en <= (reg_wr_en & select_s)
    d0_reg_wr_en <= ((reg_wr_en & select_d0) & (~reg2dp_d0_op_en))
    d1_reg_wr_en <= ((reg_wr_en & select_d1) & (~reg2dp_d1_op_en))
    s_reg_offset <= reg_offset
    d0_reg_offset <= reg_offset
    d1_reg_offset <= reg_offset
    s_reg_wr_data <= reg_wr_data
    d0_reg_wr_data <= reg_wr_data
    d1_reg_wr_data <= reg_wr_data
    reg_rd_data <= (((select_s.replicate(32) & s_reg_rd_data) | (select_d0.replicate(32) & d0_reg_rd_data)) | (select_d1.replicate(32) & d1_reg_rd_data))
    req_addr <= req_pd[21..0]
    req_wdat <= req_pd[53..22]
    req_write <= req_pd[54]
    req_nposted <= req_pd[55]
    req_srcpriv <= req_pd[56]
    req_wrbe <= req_pd[60..57]
    req_level <= req_pd[62..61]
    csb2csc_req_prdy <= lit(1, width: 1)
    reg_offset <= cat(req_addr, lit(0, width: 2))
    reg_wr_data <= req_wdat
    reg_wr_en <= (req_pvld & req_write)
    reg_rd_en <= (req_pvld & (~req_write))
    csb_rresp_rdat <= reg_rd_data
    csb_rresp_error <= lit(0, width: 1)
    csb_wresp_rdat <= lit(0, width: 32)
    csb_wresp_error <= lit(0, width: 1)
    reg2dp_atomics <= mux(dp2reg_consumer, reg2dp_d1_atomics, reg2dp_d0_atomics)
    reg2dp_data_bank <= mux(dp2reg_consumer, reg2dp_d1_data_bank, reg2dp_d0_data_bank)
    reg2dp_weight_bank <= mux(dp2reg_consumer, reg2dp_d1_weight_bank, reg2dp_d0_weight_bank)
    reg2dp_batches <= mux(dp2reg_consumer, reg2dp_d1_batches, reg2dp_d0_batches)
    reg2dp_conv_x_stride_ext <= mux(dp2reg_consumer, reg2dp_d1_conv_x_stride_ext, reg2dp_d0_conv_x_stride_ext)
    reg2dp_conv_y_stride_ext <= mux(dp2reg_consumer, reg2dp_d1_conv_y_stride_ext, reg2dp_d0_conv_y_stride_ext)
    reg2dp_cya <= mux(dp2reg_consumer, reg2dp_d1_cya, reg2dp_d0_cya)
    reg2dp_datain_format <= mux(dp2reg_consumer, reg2dp_d1_datain_format, reg2dp_d0_datain_format)
    reg2dp_datain_height_ext <= mux(dp2reg_consumer, reg2dp_d1_datain_height_ext, reg2dp_d0_datain_height_ext)
    reg2dp_datain_width_ext <= mux(dp2reg_consumer, reg2dp_d1_datain_width_ext, reg2dp_d0_datain_width_ext)
    reg2dp_datain_channel_ext <= mux(dp2reg_consumer, reg2dp_d1_datain_channel_ext, reg2dp_d0_datain_channel_ext)
    reg2dp_dataout_height <= mux(dp2reg_consumer, reg2dp_d1_dataout_height, reg2dp_d0_dataout_height)
    reg2dp_dataout_width <= mux(dp2reg_consumer, reg2dp_d1_dataout_width, reg2dp_d0_dataout_width)
    reg2dp_dataout_channel <= mux(dp2reg_consumer, reg2dp_d1_dataout_channel, reg2dp_d0_dataout_channel)
    reg2dp_x_dilation_ext <= mux(dp2reg_consumer, reg2dp_d1_x_dilation_ext, reg2dp_d0_x_dilation_ext)
    reg2dp_y_dilation_ext <= mux(dp2reg_consumer, reg2dp_d1_y_dilation_ext, reg2dp_d0_y_dilation_ext)
    reg2dp_entries <= mux(dp2reg_consumer, reg2dp_d1_entries, reg2dp_d0_entries)
    reg2dp_conv_mode <= mux(dp2reg_consumer, reg2dp_d1_conv_mode, reg2dp_d0_conv_mode)
    reg2dp_data_reuse <= mux(dp2reg_consumer, reg2dp_d1_data_reuse, reg2dp_d0_data_reuse)
    reg2dp_in_precision <= mux(dp2reg_consumer, reg2dp_d1_in_precision, reg2dp_d0_in_precision)
    reg2dp_proc_precision <= mux(dp2reg_consumer, reg2dp_d1_proc_precision, reg2dp_d0_proc_precision)
    reg2dp_skip_data_rls <= mux(dp2reg_consumer, reg2dp_d1_skip_data_rls, reg2dp_d0_skip_data_rls)
    reg2dp_skip_weight_rls <= mux(dp2reg_consumer, reg2dp_d1_skip_weight_rls, reg2dp_d0_skip_weight_rls)
    reg2dp_weight_reuse <= mux(dp2reg_consumer, reg2dp_d1_weight_reuse, reg2dp_d0_weight_reuse)
    reg2dp_y_extension <= mux(dp2reg_consumer, reg2dp_d1_y_extension, reg2dp_d0_y_extension)
    reg2dp_pra_truncate <= mux(dp2reg_consumer, reg2dp_d1_pra_truncate, reg2dp_d0_pra_truncate)
    reg2dp_rls_slices <= mux(dp2reg_consumer, reg2dp_d1_rls_slices, reg2dp_d0_rls_slices)
    reg2dp_weight_bytes <= mux(dp2reg_consumer, reg2dp_d1_weight_bytes, reg2dp_d0_weight_bytes)
    reg2dp_weight_format <= mux(dp2reg_consumer, reg2dp_d1_weight_format, reg2dp_d0_weight_format)
    reg2dp_weight_height_ext <= mux(dp2reg_consumer, reg2dp_d1_weight_height_ext, reg2dp_d0_weight_height_ext)
    reg2dp_weight_width_ext <= mux(dp2reg_consumer, reg2dp_d1_weight_width_ext, reg2dp_d0_weight_width_ext)
    reg2dp_weight_channel_ext <= mux(dp2reg_consumer, reg2dp_d1_weight_channel_ext, reg2dp_d0_weight_channel_ext)
    reg2dp_weight_kernel <= mux(dp2reg_consumer, reg2dp_d1_weight_kernel, reg2dp_d0_weight_kernel)
    reg2dp_wmb_bytes <= mux(dp2reg_consumer, reg2dp_d1_wmb_bytes, reg2dp_d0_wmb_bytes)
    reg2dp_pad_left <= mux(dp2reg_consumer, reg2dp_d1_pad_left, reg2dp_d0_pad_left)
    reg2dp_pad_top <= mux(dp2reg_consumer, reg2dp_d1_pad_top, reg2dp_d0_pad_top)
    reg2dp_pad_value <= mux(dp2reg_consumer, reg2dp_d1_pad_value, reg2dp_d0_pad_value)
    s_reg_rd_data <= u_single_reg_reg_rd_data
    u_single_reg_reg_offset <= s_reg_offset[11..0]
    d0_reg_rd_data <= u_dual_reg_d0_reg_rd_data
    u_dual_reg_d0_reg_offset <= d0_reg_offset[11..0]
    reg2dp_d0_atomics <= u_dual_reg_d0_atomics
    reg2dp_d0_data_bank <= u_dual_reg_d0_data_bank
    reg2dp_d0_weight_bank <= u_dual_reg_d0_weight_bank
    reg2dp_d0_batches <= u_dual_reg_d0_batches
    reg2dp_d0_conv_x_stride_ext <= u_dual_reg_d0_conv_x_stride_ext
    reg2dp_d0_conv_y_stride_ext <= u_dual_reg_d0_conv_y_stride_ext
    reg2dp_d0_cya <= u_dual_reg_d0_cya
    reg2dp_d0_datain_height_ext <= u_dual_reg_d0_datain_height_ext
    reg2dp_d0_datain_width_ext <= u_dual_reg_d0_datain_width_ext
    reg2dp_d0_datain_channel_ext <= u_dual_reg_d0_datain_channel_ext
    reg2dp_d0_dataout_height <= u_dual_reg_d0_dataout_height
    reg2dp_d0_dataout_width <= u_dual_reg_d0_dataout_width
    reg2dp_d0_dataout_channel <= u_dual_reg_d0_dataout_channel
    reg2dp_d0_x_dilation_ext <= u_dual_reg_d0_x_dilation_ext
    reg2dp_d0_y_dilation_ext <= u_dual_reg_d0_y_dilation_ext
    reg2dp_d0_entries <= u_dual_reg_d0_entries
    reg2dp_d0_in_precision <= u_dual_reg_d0_in_precision
    reg2dp_d0_proc_precision <= u_dual_reg_d0_proc_precision
    reg2dp_d0_y_extension <= u_dual_reg_d0_y_extension
    reg2dp_d0_pra_truncate <= u_dual_reg_d0_pra_truncate
    reg2dp_d0_rls_slices <= u_dual_reg_d0_rls_slices
    reg2dp_d0_weight_bytes <= u_dual_reg_d0_weight_bytes
    reg2dp_d0_weight_height_ext <= u_dual_reg_d0_weight_height_ext
    reg2dp_d0_weight_width_ext <= u_dual_reg_d0_weight_width_ext
    reg2dp_d0_weight_channel_ext <= u_dual_reg_d0_weight_channel_ext
    reg2dp_d0_weight_kernel <= u_dual_reg_d0_weight_kernel
    reg2dp_d0_wmb_bytes <= u_dual_reg_d0_wmb_bytes
    reg2dp_d0_pad_left <= u_dual_reg_d0_pad_left
    reg2dp_d0_pad_top <= u_dual_reg_d0_pad_top
    reg2dp_d0_pad_value <= u_dual_reg_d0_pad_value
    d1_reg_rd_data <= u_dual_reg_d1_reg_rd_data
    u_dual_reg_d1_reg_offset <= d1_reg_offset[11..0]
    reg2dp_d1_atomics <= u_dual_reg_d1_atomics
    reg2dp_d1_data_bank <= u_dual_reg_d1_data_bank
    reg2dp_d1_weight_bank <= u_dual_reg_d1_weight_bank
    reg2dp_d1_batches <= u_dual_reg_d1_batches
    reg2dp_d1_conv_x_stride_ext <= u_dual_reg_d1_conv_x_stride_ext
    reg2dp_d1_conv_y_stride_ext <= u_dual_reg_d1_conv_y_stride_ext
    reg2dp_d1_cya <= u_dual_reg_d1_cya
    reg2dp_d1_datain_height_ext <= u_dual_reg_d1_datain_height_ext
    reg2dp_d1_datain_width_ext <= u_dual_reg_d1_datain_width_ext
    reg2dp_d1_datain_channel_ext <= u_dual_reg_d1_datain_channel_ext
    reg2dp_d1_dataout_height <= u_dual_reg_d1_dataout_height
    reg2dp_d1_dataout_width <= u_dual_reg_d1_dataout_width
    reg2dp_d1_dataout_channel <= u_dual_reg_d1_dataout_channel
    reg2dp_d1_x_dilation_ext <= u_dual_reg_d1_x_dilation_ext
    reg2dp_d1_y_dilation_ext <= u_dual_reg_d1_y_dilation_ext
    reg2dp_d1_entries <= u_dual_reg_d1_entries
    reg2dp_d1_in_precision <= u_dual_reg_d1_in_precision
    reg2dp_d1_proc_precision <= u_dual_reg_d1_proc_precision
    reg2dp_d1_y_extension <= u_dual_reg_d1_y_extension
    reg2dp_d1_pra_truncate <= u_dual_reg_d1_pra_truncate
    reg2dp_d1_rls_slices <= u_dual_reg_d1_rls_slices
    reg2dp_d1_weight_bytes <= u_dual_reg_d1_weight_bytes
    reg2dp_d1_weight_height_ext <= u_dual_reg_d1_weight_height_ext
    reg2dp_d1_weight_width_ext <= u_dual_reg_d1_weight_width_ext
    reg2dp_d1_weight_channel_ext <= u_dual_reg_d1_weight_channel_ext
    reg2dp_d1_weight_kernel <= u_dual_reg_d1_weight_kernel
    reg2dp_d1_wmb_bytes <= u_dual_reg_d1_wmb_bytes
    reg2dp_d1_pad_left <= u_dual_reg_d1_pad_left
    reg2dp_d1_pad_top <= u_dual_reg_d1_pad_top
    reg2dp_d1_pad_value <= u_dual_reg_d1_pad_value
    csb_rresp_pd_w <= cat(lit(0, width: 1), csb_rresp_error, csb_rresp_rdat)
    csb_wresp_pd_w <= cat(lit(1, width: 1), csb_wresp_error, csb_wresp_rdat)
  end
end
