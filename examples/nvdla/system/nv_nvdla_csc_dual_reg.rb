# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csc/NV_NVDLA_CSC_dual_reg.v:2 (fixed configuration)
class NvNvdlaCscDualReg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CSC_dual_reg"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :atomics, width: 21
  output :data_bank, width: 5
  output :weight_bank, width: 5
  output :batches, width: 5
  output :conv_x_stride_ext, width: 3
  output :conv_y_stride_ext, width: 3
  output :cya, width: 32
  output :datain_format
  output :datain_height_ext, width: 13
  output :datain_width_ext, width: 13
  output :datain_channel_ext, width: 13
  output :dataout_height, width: 13
  output :dataout_width, width: 13
  output :dataout_channel, width: 13
  output :x_dilation_ext, width: 5
  output :y_dilation_ext, width: 5
  output :entries, width: 14
  output :conv_mode
  output :data_reuse
  output :in_precision, width: 2
  output :proc_precision, width: 2
  output :skip_data_rls
  output :skip_weight_rls
  output :weight_reuse
  output :op_en_trigger
  output :y_extension, width: 2
  output :pra_truncate, width: 2
  output :rls_slices, width: 12
  output :weight_bytes, width: 32
  output :weight_format
  output :weight_height_ext, width: 5
  output :weight_width_ext, width: 5
  output :weight_channel_ext, width: 13
  output :weight_kernel, width: 13
  output :wmb_bytes, width: 28
  output :pad_left, width: 5
  output :pad_top, width: 5
  output :pad_value, width: 16
  input :op_en

  wire :nvdla_csc_d_atomics_0_out, width: 32
  wire :nvdla_csc_d_bank_0_out, width: 32
  wire :nvdla_csc_d_batch_number_0_out, width: 32
  wire :nvdla_csc_d_conv_stride_ext_0_out, width: 32
  wire :nvdla_csc_d_cya_0_out, width: 32
  wire :nvdla_csc_d_datain_format_0_out, width: 32
  wire :nvdla_csc_d_datain_size_ext_0_0_out, width: 32
  wire :nvdla_csc_d_datain_size_ext_1_0_out, width: 32
  wire :nvdla_csc_d_dataout_size_0_0_out, width: 32
  wire :nvdla_csc_d_dataout_size_1_0_out, width: 32
  wire :nvdla_csc_d_dilation_ext_0_out, width: 32
  wire :nvdla_csc_d_entry_per_slice_0_out, width: 32
  wire :nvdla_csc_d_misc_cfg_0_out, width: 32
  wire :nvdla_csc_d_op_enable_0_out, width: 32
  wire :nvdla_csc_d_post_y_extension_0_out, width: 32
  wire :nvdla_csc_d_pra_cfg_0_out, width: 32
  wire :nvdla_csc_d_release_0_out, width: 32
  wire :nvdla_csc_d_weight_bytes_0_out, width: 32
  wire :nvdla_csc_d_weight_format_0_out, width: 32
  wire :nvdla_csc_d_weight_size_ext_0_0_out, width: 32
  wire :nvdla_csc_d_weight_size_ext_1_0_out, width: 32
  wire :nvdla_csc_d_wmb_bytes_0_out, width: 32
  wire :nvdla_csc_d_zero_padding_0_out, width: 32
  wire :nvdla_csc_d_zero_padding_value_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_csc_d_atomics_0_wren
  wire :nvdla_csc_d_bank_0_wren
  wire :nvdla_csc_d_batch_number_0_wren
  wire :nvdla_csc_d_conv_stride_ext_0_wren
  wire :nvdla_csc_d_cya_0_wren
  wire :nvdla_csc_d_datain_format_0_wren
  wire :nvdla_csc_d_datain_size_ext_0_0_wren
  wire :nvdla_csc_d_datain_size_ext_1_0_wren
  wire :nvdla_csc_d_dataout_size_0_0_wren
  wire :nvdla_csc_d_dataout_size_1_0_wren
  wire :nvdla_csc_d_dilation_ext_0_wren
  wire :nvdla_csc_d_entry_per_slice_0_wren
  wire :nvdla_csc_d_misc_cfg_0_wren
  wire :nvdla_csc_d_op_enable_0_wren
  wire :nvdla_csc_d_post_y_extension_0_wren
  wire :nvdla_csc_d_pra_cfg_0_wren
  wire :nvdla_csc_d_release_0_wren
  wire :nvdla_csc_d_weight_bytes_0_wren
  wire :nvdla_csc_d_weight_format_0_wren
  wire :nvdla_csc_d_weight_size_ext_0_0_wren
  wire :nvdla_csc_d_weight_size_ext_1_0_wren
  wire :nvdla_csc_d_wmb_bytes_0_wren
  wire :nvdla_csc_d_zero_padding_0_wren
  wire :nvdla_csc_d_zero_padding_value_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { atomics: 1, data_bank: 0, weight_bank: 0, batches: 0, conv_x_stride_ext: 0, conv_y_stride_ext: 0, cya: 0, datain_format: 0, datain_height_ext: 0, datain_width_ext: 0, datain_channel_ext: 0, dataout_height: 0, dataout_width: 0, dataout_channel: 0, x_dilation_ext: 0, y_dilation_ext: 0, entries: 0, conv_mode: 0, data_reuse: 0, in_precision: 1, proc_precision: 1, skip_data_rls: 0, skip_weight_rls: 0, weight_reuse: 0, y_extension: 0, pra_truncate: 0, rls_slices: 1, weight_bytes: 0, weight_format: 0, weight_height_ext: 0, weight_width_ext: 0, weight_channel_ext: 0, weight_kernel: 0, wmb_bytes: 0, pad_left: 0, pad_top: 0, pad_value: 0 } do
    atomics <= mux(nvdla_csc_d_atomics_0_wren, reg_wr_data[20..0], atomics)
    data_bank <= mux(nvdla_csc_d_bank_0_wren, reg_wr_data[4..0], data_bank)
    weight_bank <= mux(nvdla_csc_d_bank_0_wren, reg_wr_data[20..16], weight_bank)
    batches <= mux(nvdla_csc_d_batch_number_0_wren, reg_wr_data[4..0], batches)
    conv_x_stride_ext <= mux(nvdla_csc_d_conv_stride_ext_0_wren, reg_wr_data[2..0], conv_x_stride_ext)
    conv_y_stride_ext <= mux(nvdla_csc_d_conv_stride_ext_0_wren, reg_wr_data[18..16], conv_y_stride_ext)
    cya <= mux(nvdla_csc_d_cya_0_wren, reg_wr_data, cya)
    datain_format <= mux(nvdla_csc_d_datain_format_0_wren, reg_wr_data[0], datain_format)
    datain_height_ext <= mux(nvdla_csc_d_datain_size_ext_0_0_wren, reg_wr_data[28..16], datain_height_ext)
    datain_width_ext <= mux(nvdla_csc_d_datain_size_ext_0_0_wren, reg_wr_data[12..0], datain_width_ext)
    datain_channel_ext <= mux(nvdla_csc_d_datain_size_ext_1_0_wren, reg_wr_data[12..0], datain_channel_ext)
    dataout_height <= mux(nvdla_csc_d_dataout_size_0_0_wren, reg_wr_data[28..16], dataout_height)
    dataout_width <= mux(nvdla_csc_d_dataout_size_0_0_wren, reg_wr_data[12..0], dataout_width)
    dataout_channel <= mux(nvdla_csc_d_dataout_size_1_0_wren, reg_wr_data[12..0], dataout_channel)
    x_dilation_ext <= mux(nvdla_csc_d_dilation_ext_0_wren, reg_wr_data[4..0], x_dilation_ext)
    y_dilation_ext <= mux(nvdla_csc_d_dilation_ext_0_wren, reg_wr_data[20..16], y_dilation_ext)
    entries <= mux(nvdla_csc_d_entry_per_slice_0_wren, reg_wr_data[13..0], entries)
    conv_mode <= mux(nvdla_csc_d_misc_cfg_0_wren, reg_wr_data[0], conv_mode)
    data_reuse <= mux(nvdla_csc_d_misc_cfg_0_wren, reg_wr_data[16], data_reuse)
    in_precision <= mux(nvdla_csc_d_misc_cfg_0_wren, reg_wr_data[9..8], in_precision)
    proc_precision <= mux(nvdla_csc_d_misc_cfg_0_wren, reg_wr_data[13..12], proc_precision)
    skip_data_rls <= mux(nvdla_csc_d_misc_cfg_0_wren, reg_wr_data[24], skip_data_rls)
    skip_weight_rls <= mux(nvdla_csc_d_misc_cfg_0_wren, reg_wr_data[28], skip_weight_rls)
    weight_reuse <= mux(nvdla_csc_d_misc_cfg_0_wren, reg_wr_data[20], weight_reuse)
    y_extension <= mux(nvdla_csc_d_post_y_extension_0_wren, reg_wr_data[1..0], y_extension)
    pra_truncate <= mux(nvdla_csc_d_pra_cfg_0_wren, reg_wr_data[1..0], pra_truncate)
    rls_slices <= mux(nvdla_csc_d_release_0_wren, reg_wr_data[11..0], rls_slices)
    weight_bytes <= mux(nvdla_csc_d_weight_bytes_0_wren, reg_wr_data, weight_bytes)
    weight_format <= mux(nvdla_csc_d_weight_format_0_wren, reg_wr_data[0], weight_format)
    weight_height_ext <= mux(nvdla_csc_d_weight_size_ext_0_0_wren, reg_wr_data[20..16], weight_height_ext)
    weight_width_ext <= mux(nvdla_csc_d_weight_size_ext_0_0_wren, reg_wr_data[4..0], weight_width_ext)
    weight_channel_ext <= mux(nvdla_csc_d_weight_size_ext_1_0_wren, reg_wr_data[12..0], weight_channel_ext)
    weight_kernel <= mux(nvdla_csc_d_weight_size_ext_1_0_wren, reg_wr_data[28..16], weight_kernel)
    wmb_bytes <= mux(nvdla_csc_d_wmb_bytes_0_wren, reg_wr_data[27..0], wmb_bytes)
    pad_left <= mux(nvdla_csc_d_zero_padding_0_wren, reg_wr_data[4..0], pad_left)
    pad_top <= mux(nvdla_csc_d_zero_padding_0_wren, reg_wr_data[20..16], pad_top)
    pad_value <= mux(nvdla_csc_d_zero_padding_value_0_wren, reg_wr_data[15..0], pad_value)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_csc_d_atomics_0_wren <= ((reg_offset_wr == lit(68, width: 32)) & reg_wr_en)
    nvdla_csc_d_bank_0_wren <= ((reg_offset_wr == lit(92, width: 32)) & reg_wr_en)
    nvdla_csc_d_batch_number_0_wren <= ((reg_offset_wr == lit(28, width: 32)) & reg_wr_en)
    nvdla_csc_d_conv_stride_ext_0_wren <= ((reg_offset_wr == lit(76, width: 32)) & reg_wr_en)
    nvdla_csc_d_cya_0_wren <= ((reg_offset_wr == lit(100, width: 32)) & reg_wr_en)
    nvdla_csc_d_datain_format_0_wren <= ((reg_offset_wr == lit(16, width: 32)) & reg_wr_en)
    nvdla_csc_d_datain_size_ext_0_0_wren <= ((reg_offset_wr == lit(20, width: 32)) & reg_wr_en)
    nvdla_csc_d_datain_size_ext_1_0_wren <= ((reg_offset_wr == lit(24, width: 32)) & reg_wr_en)
    nvdla_csc_d_dataout_size_0_0_wren <= ((reg_offset_wr == lit(60, width: 32)) & reg_wr_en)
    nvdla_csc_d_dataout_size_1_0_wren <= ((reg_offset_wr == lit(64, width: 32)) & reg_wr_en)
    nvdla_csc_d_dilation_ext_0_wren <= ((reg_offset_wr == lit(80, width: 32)) & reg_wr_en)
    nvdla_csc_d_entry_per_slice_0_wren <= ((reg_offset_wr == lit(36, width: 32)) & reg_wr_en)
    nvdla_csc_d_misc_cfg_0_wren <= ((reg_offset_wr == lit(12, width: 32)) & reg_wr_en)
    nvdla_csc_d_op_enable_0_wren <= ((reg_offset_wr == lit(8, width: 32)) & reg_wr_en)
    nvdla_csc_d_post_y_extension_0_wren <= ((reg_offset_wr == lit(32, width: 32)) & reg_wr_en)
    nvdla_csc_d_pra_cfg_0_wren <= ((reg_offset_wr == lit(96, width: 32)) & reg_wr_en)
    nvdla_csc_d_release_0_wren <= ((reg_offset_wr == lit(72, width: 32)) & reg_wr_en)
    nvdla_csc_d_weight_bytes_0_wren <= ((reg_offset_wr == lit(52, width: 32)) & reg_wr_en)
    nvdla_csc_d_weight_format_0_wren <= ((reg_offset_wr == lit(40, width: 32)) & reg_wr_en)
    nvdla_csc_d_weight_size_ext_0_0_wren <= ((reg_offset_wr == lit(44, width: 32)) & reg_wr_en)
    nvdla_csc_d_weight_size_ext_1_0_wren <= ((reg_offset_wr == lit(48, width: 32)) & reg_wr_en)
    nvdla_csc_d_wmb_bytes_0_wren <= ((reg_offset_wr == lit(56, width: 32)) & reg_wr_en)
    nvdla_csc_d_zero_padding_0_wren <= ((reg_offset_wr == lit(84, width: 32)) & reg_wr_en)
    nvdla_csc_d_zero_padding_value_0_wren <= ((reg_offset_wr == lit(88, width: 32)) & reg_wr_en)
    nvdla_csc_d_atomics_0_out <= cat(lit(0, width: 11), atomics)
    nvdla_csc_d_bank_0_out <= cat(lit(0, width: 11), weight_bank, lit(0, width: 11), data_bank)
    nvdla_csc_d_batch_number_0_out <= cat(lit(0, width: 27), batches)
    nvdla_csc_d_conv_stride_ext_0_out <= cat(lit(0, width: 13), conv_y_stride_ext, lit(0, width: 13), conv_x_stride_ext)
    nvdla_csc_d_cya_0_out <= cya
    nvdla_csc_d_datain_format_0_out <= cat(lit(0, width: 31), datain_format)
    nvdla_csc_d_datain_size_ext_0_0_out <= cat(lit(0, width: 3), datain_height_ext, lit(0, width: 3), datain_width_ext)
    nvdla_csc_d_datain_size_ext_1_0_out <= cat(lit(0, width: 19), datain_channel_ext)
    nvdla_csc_d_dataout_size_0_0_out <= cat(lit(0, width: 3), dataout_height, lit(0, width: 3), dataout_width)
    nvdla_csc_d_dataout_size_1_0_out <= cat(lit(0, width: 19), dataout_channel)
    nvdla_csc_d_dilation_ext_0_out <= cat(lit(0, width: 11), y_dilation_ext, lit(0, width: 11), x_dilation_ext)
    nvdla_csc_d_entry_per_slice_0_out <= cat(lit(0, width: 18), entries)
    nvdla_csc_d_misc_cfg_0_out <= cat(
      lit(0, width: 3), skip_weight_rls, lit(0, width: 3), skip_data_rls, lit(0, width: 3),
      weight_reuse, lit(0, width: 3), data_reuse, lit(0, width: 2), proc_precision, lit(0, width: 2),
      in_precision, lit(0, width: 7), conv_mode
    )
    nvdla_csc_d_op_enable_0_out <= cat(lit(0, width: 31), op_en)
    nvdla_csc_d_post_y_extension_0_out <= cat(lit(0, width: 30), y_extension)
    nvdla_csc_d_pra_cfg_0_out <= cat(lit(0, width: 30), pra_truncate)
    nvdla_csc_d_release_0_out <= cat(lit(0, width: 20), rls_slices)
    nvdla_csc_d_weight_bytes_0_out <= weight_bytes
    nvdla_csc_d_weight_format_0_out <= cat(lit(0, width: 31), weight_format)
    nvdla_csc_d_weight_size_ext_0_0_out <= cat(lit(0, width: 11), weight_height_ext, lit(0, width: 11), weight_width_ext)
    nvdla_csc_d_weight_size_ext_1_0_out <= cat(lit(0, width: 3), weight_kernel, lit(0, width: 3), weight_channel_ext)
    nvdla_csc_d_wmb_bytes_0_out <= cat(lit(0, width: 4), wmb_bytes)
    nvdla_csc_d_zero_padding_0_out <= cat(lit(0, width: 11), pad_top, lit(0, width: 11), pad_left)
    nvdla_csc_d_zero_padding_value_0_out <= cat(lit(0, width: 16), pad_value)
    op_en_trigger <= nvdla_csc_d_op_enable_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      68 => nvdla_csc_d_atomics_0_out,
      92 => nvdla_csc_d_bank_0_out,
      28 => nvdla_csc_d_batch_number_0_out,
      76 => nvdla_csc_d_conv_stride_ext_0_out,
      100 => nvdla_csc_d_cya_0_out,
      16 => nvdla_csc_d_datain_format_0_out,
      20 => nvdla_csc_d_datain_size_ext_0_0_out,
      24 => nvdla_csc_d_datain_size_ext_1_0_out,
      60 => nvdla_csc_d_dataout_size_0_0_out,
      64 => nvdla_csc_d_dataout_size_1_0_out,
      80 => nvdla_csc_d_dilation_ext_0_out,
      36 => nvdla_csc_d_entry_per_slice_0_out,
      12 => nvdla_csc_d_misc_cfg_0_out,
      8 => nvdla_csc_d_op_enable_0_out,
      32 => nvdla_csc_d_post_y_extension_0_out,
      96 => nvdla_csc_d_pra_cfg_0_out,
      72 => nvdla_csc_d_release_0_out,
      52 => nvdla_csc_d_weight_bytes_0_out,
      40 => nvdla_csc_d_weight_format_0_out,
      44 => nvdla_csc_d_weight_size_ext_0_0_out,
      48 => nvdla_csc_d_weight_size_ext_1_0_out,
      56 => nvdla_csc_d_wmb_bytes_0_out,
      84 => nvdla_csc_d_zero_padding_0_out,
      88 => nvdla_csc_d_zero_padding_value_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
