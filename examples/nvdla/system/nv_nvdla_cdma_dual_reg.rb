# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_dual_reg.v:2 (fixed configuration)
class NvNvdlaCdmaDualReg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_dual_reg"
  end

  output :reg_rd_data, width: 32
  input :reg_offset, width: 12
  input :reg_wr_data, width: 32
  input :reg_wr_en
  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :data_bank, width: 5
  output :weight_bank, width: 5
  output :batches, width: 5
  output :batch_stride, width: 32
  output :conv_x_stride, width: 3
  output :conv_y_stride, width: 3
  output :cvt_en
  output :cvt_truncate, width: 6
  output :cvt_offset, width: 16
  output :cvt_scale, width: 16
  output :cya, width: 32
  output :datain_addr_high_0, width: 32
  output :datain_addr_high_1, width: 32
  output :datain_addr_low_0, width: 32
  output :datain_addr_low_1, width: 32
  output :line_packed
  output :surf_packed
  output :datain_ram_type
  output :datain_format
  output :pixel_format, width: 6
  output :pixel_mapping
  output :pixel_sign_override
  output :datain_height, width: 13
  output :datain_width, width: 13
  output :datain_channel, width: 13
  output :datain_height_ext, width: 13
  output :datain_width_ext, width: 13
  output :entries, width: 14
  output :grains, width: 12
  output :line_stride, width: 32
  output :uv_line_stride, width: 32
  output :mean_format
  output :mean_gu, width: 16
  output :mean_ry, width: 16
  output :mean_ax, width: 16
  output :mean_bv, width: 16
  output :conv_mode
  output :data_reuse
  output :in_precision, width: 2
  output :proc_precision, width: 2
  output :skip_data_rls
  output :skip_weight_rls
  output :weight_reuse
  output :nan_to_zero
  output :op_en_trigger
  output :dma_en
  output :pixel_x_offset, width: 5
  output :pixel_y_offset, width: 3
  output :rsv_per_line, width: 10
  output :rsv_per_uv_line, width: 10
  output :rsv_height, width: 3
  output :rsv_y_index, width: 5
  output :surf_stride, width: 32
  output :weight_addr_high, width: 32
  output :weight_addr_low, width: 32
  output :weight_bytes, width: 32
  output :weight_format
  output :weight_ram_type
  output :byte_per_kernel, width: 18
  output :weight_kernel, width: 13
  output :wgs_addr_high, width: 32
  output :wgs_addr_low, width: 32
  output :wmb_addr_high, width: 32
  output :wmb_addr_low, width: 32
  output :wmb_bytes, width: 28
  output :pad_bottom, width: 6
  output :pad_left, width: 5
  output :pad_right, width: 6
  output :pad_top, width: 5
  output :pad_value, width: 16
  input :inf_data_num, width: 32
  input :inf_weight_num, width: 32
  input :nan_data_num, width: 32
  input :nan_weight_num, width: 32
  input :op_en
  input :dat_rd_latency, width: 32
  input :dat_rd_stall, width: 32
  input :wt_rd_latency, width: 32
  input :wt_rd_stall, width: 32

  wire :nvdla_cdma_d_bank_0_out, width: 32
  wire :nvdla_cdma_d_batch_number_0_out, width: 32
  wire :nvdla_cdma_d_batch_stride_0_out, width: 32
  wire :nvdla_cdma_d_conv_stride_0_out, width: 32
  wire :nvdla_cdma_d_cvt_cfg_0_out, width: 32
  wire :nvdla_cdma_d_cvt_offset_0_out, width: 32
  wire :nvdla_cdma_d_cvt_scale_0_out, width: 32
  wire :nvdla_cdma_d_cya_0_out, width: 32
  wire :nvdla_cdma_d_dain_addr_high_0_0_out, width: 32
  wire :nvdla_cdma_d_dain_addr_high_1_0_out, width: 32
  wire :nvdla_cdma_d_dain_addr_low_0_0_out, width: 32
  wire :nvdla_cdma_d_dain_addr_low_1_0_out, width: 32
  wire :nvdla_cdma_d_dain_map_0_out, width: 32
  wire :nvdla_cdma_d_dain_ram_type_0_out, width: 32
  wire :nvdla_cdma_d_datain_format_0_out, width: 32
  wire :nvdla_cdma_d_datain_size_0_0_out, width: 32
  wire :nvdla_cdma_d_datain_size_1_0_out, width: 32
  wire :nvdla_cdma_d_datain_size_ext_0_0_out, width: 32
  wire :nvdla_cdma_d_entry_per_slice_0_out, width: 32
  wire :nvdla_cdma_d_fetch_grain_0_out, width: 32
  wire :nvdla_cdma_d_inf_input_data_num_0_out, width: 32
  wire :nvdla_cdma_d_inf_input_weight_num_0_out, width: 32
  wire :nvdla_cdma_d_line_stride_0_out, width: 32
  wire :nvdla_cdma_d_line_uv_stride_0_out, width: 32
  wire :nvdla_cdma_d_mean_format_0_out, width: 32
  wire :nvdla_cdma_d_mean_global_0_0_out, width: 32
  wire :nvdla_cdma_d_mean_global_1_0_out, width: 32
  wire :nvdla_cdma_d_misc_cfg_0_out, width: 32
  wire :nvdla_cdma_d_nan_flush_to_zero_0_out, width: 32
  wire :nvdla_cdma_d_nan_input_data_num_0_out, width: 32
  wire :nvdla_cdma_d_nan_input_weight_num_0_out, width: 32
  wire :nvdla_cdma_d_op_enable_0_out, width: 32
  wire :nvdla_cdma_d_perf_dat_read_latency_0_out, width: 32
  wire :nvdla_cdma_d_perf_dat_read_stall_0_out, width: 32
  wire :nvdla_cdma_d_perf_enable_0_out, width: 32
  wire :nvdla_cdma_d_perf_wt_read_latency_0_out, width: 32
  wire :nvdla_cdma_d_perf_wt_read_stall_0_out, width: 32
  wire :nvdla_cdma_d_pixel_offset_0_out, width: 32
  wire :nvdla_cdma_d_reserved_x_cfg_0_out, width: 32
  wire :nvdla_cdma_d_reserved_y_cfg_0_out, width: 32
  wire :nvdla_cdma_d_surf_stride_0_out, width: 32
  wire :nvdla_cdma_d_weight_addr_high_0_out, width: 32
  wire :nvdla_cdma_d_weight_addr_low_0_out, width: 32
  wire :nvdla_cdma_d_weight_bytes_0_out, width: 32
  wire :nvdla_cdma_d_weight_format_0_out, width: 32
  wire :nvdla_cdma_d_weight_ram_type_0_out, width: 32
  wire :nvdla_cdma_d_weight_size_0_0_out, width: 32
  wire :nvdla_cdma_d_weight_size_1_0_out, width: 32
  wire :nvdla_cdma_d_wgs_addr_high_0_out, width: 32
  wire :nvdla_cdma_d_wgs_addr_low_0_out, width: 32
  wire :nvdla_cdma_d_wmb_addr_high_0_out, width: 32
  wire :nvdla_cdma_d_wmb_addr_low_0_out, width: 32
  wire :nvdla_cdma_d_wmb_bytes_0_out, width: 32
  wire :nvdla_cdma_d_zero_padding_0_out, width: 32
  wire :nvdla_cdma_d_zero_padding_value_0_out, width: 32
  wire :reg_offset_rd_int, width: 12
  wire :reg_offset_wr, width: 32
  wire :arreggen_abort_on_invalid_wr
  wire :arreggen_abort_on_rowr
  wire :arreggen_dump
  wire :nvdla_cdma_d_bank_0_wren
  wire :nvdla_cdma_d_batch_number_0_wren
  wire :nvdla_cdma_d_batch_stride_0_wren
  wire :nvdla_cdma_d_conv_stride_0_wren
  wire :nvdla_cdma_d_cvt_cfg_0_wren
  wire :nvdla_cdma_d_cvt_offset_0_wren
  wire :nvdla_cdma_d_cvt_scale_0_wren
  wire :nvdla_cdma_d_cya_0_wren
  wire :nvdla_cdma_d_dain_addr_high_0_0_wren
  wire :nvdla_cdma_d_dain_addr_high_1_0_wren
  wire :nvdla_cdma_d_dain_addr_low_0_0_wren
  wire :nvdla_cdma_d_dain_addr_low_1_0_wren
  wire :nvdla_cdma_d_dain_map_0_wren
  wire :nvdla_cdma_d_dain_ram_type_0_wren
  wire :nvdla_cdma_d_datain_format_0_wren
  wire :nvdla_cdma_d_datain_size_0_0_wren
  wire :nvdla_cdma_d_datain_size_1_0_wren
  wire :nvdla_cdma_d_datain_size_ext_0_0_wren
  wire :nvdla_cdma_d_entry_per_slice_0_wren
  wire :nvdla_cdma_d_fetch_grain_0_wren
  wire :nvdla_cdma_d_inf_input_data_num_0_wren
  wire :nvdla_cdma_d_inf_input_weight_num_0_wren
  wire :nvdla_cdma_d_line_stride_0_wren
  wire :nvdla_cdma_d_line_uv_stride_0_wren
  wire :nvdla_cdma_d_mean_format_0_wren
  wire :nvdla_cdma_d_mean_global_0_0_wren
  wire :nvdla_cdma_d_mean_global_1_0_wren
  wire :nvdla_cdma_d_misc_cfg_0_wren
  wire :nvdla_cdma_d_nan_flush_to_zero_0_wren
  wire :nvdla_cdma_d_nan_input_data_num_0_wren
  wire :nvdla_cdma_d_nan_input_weight_num_0_wren
  wire :nvdla_cdma_d_op_enable_0_wren
  wire :nvdla_cdma_d_perf_dat_read_latency_0_wren
  wire :nvdla_cdma_d_perf_dat_read_stall_0_wren
  wire :nvdla_cdma_d_perf_enable_0_wren
  wire :nvdla_cdma_d_perf_wt_read_latency_0_wren
  wire :nvdla_cdma_d_perf_wt_read_stall_0_wren
  wire :nvdla_cdma_d_pixel_offset_0_wren
  wire :nvdla_cdma_d_reserved_x_cfg_0_wren
  wire :nvdla_cdma_d_reserved_y_cfg_0_wren
  wire :nvdla_cdma_d_surf_stride_0_wren
  wire :nvdla_cdma_d_weight_addr_high_0_wren
  wire :nvdla_cdma_d_weight_addr_low_0_wren
  wire :nvdla_cdma_d_weight_bytes_0_wren
  wire :nvdla_cdma_d_weight_format_0_wren
  wire :nvdla_cdma_d_weight_ram_type_0_wren
  wire :nvdla_cdma_d_weight_size_0_0_wren
  wire :nvdla_cdma_d_weight_size_1_0_wren
  wire :nvdla_cdma_d_wgs_addr_high_0_wren
  wire :nvdla_cdma_d_wgs_addr_low_0_wren
  wire :nvdla_cdma_d_wmb_addr_high_0_wren
  wire :nvdla_cdma_d_wmb_addr_low_0_wren
  wire :nvdla_cdma_d_wmb_bytes_0_wren
  wire :nvdla_cdma_d_zero_padding_0_wren
  wire :nvdla_cdma_d_zero_padding_value_0_wren

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_bank: 0, weight_bank: 0, batches: 0, batch_stride: 0, conv_x_stride: 0, conv_y_stride: 0, cvt_en: 0, cvt_truncate: 0, cvt_offset: 0, cvt_scale: 0, cya: 0, datain_addr_high_0: 0, datain_addr_high_1: 0, datain_addr_low_0: 0, datain_addr_low_1: 0, line_packed: 0, surf_packed: 0, datain_ram_type: 0, datain_format: 0, pixel_format: 12, pixel_mapping: 0, pixel_sign_override: 0, datain_height: 0, datain_width: 0, datain_channel: 0, datain_height_ext: 0, datain_width_ext: 0, entries: 0, grains: 0, line_stride: 0, uv_line_stride: 0, mean_format: 0, mean_gu: 0, mean_ry: 0, mean_ax: 0, mean_bv: 0, conv_mode: 0, data_reuse: 0, in_precision: 1, proc_precision: 1, skip_data_rls: 0, skip_weight_rls: 0, weight_reuse: 0, nan_to_zero: 0, dma_en: 0, pixel_x_offset: 0, pixel_y_offset: 0, rsv_per_line: 0, rsv_per_uv_line: 0, rsv_height: 0, rsv_y_index: 0, surf_stride: 0, weight_addr_high: 0, weight_addr_low: 0, weight_bytes: 0, weight_format: 0, weight_ram_type: 0, byte_per_kernel: 0, weight_kernel: 0, wgs_addr_high: 0, wgs_addr_low: 0, wmb_addr_high: 0, wmb_addr_low: 0, wmb_bytes: 0, pad_bottom: 0, pad_left: 0, pad_right: 0, pad_top: 0, pad_value: 0 } do
    data_bank <= mux(nvdla_cdma_d_bank_0_wren, reg_wr_data[4..0], data_bank)
    weight_bank <= mux(nvdla_cdma_d_bank_0_wren, reg_wr_data[20..16], weight_bank)
    batches <= mux(nvdla_cdma_d_batch_number_0_wren, reg_wr_data[4..0], batches)
    batch_stride <= mux(nvdla_cdma_d_batch_stride_0_wren, reg_wr_data, batch_stride)
    conv_x_stride <= mux(nvdla_cdma_d_conv_stride_0_wren, reg_wr_data[2..0], conv_x_stride)
    conv_y_stride <= mux(nvdla_cdma_d_conv_stride_0_wren, reg_wr_data[18..16], conv_y_stride)
    cvt_en <= mux(nvdla_cdma_d_cvt_cfg_0_wren, reg_wr_data[0], cvt_en)
    cvt_truncate <= mux(nvdla_cdma_d_cvt_cfg_0_wren, reg_wr_data[9..4], cvt_truncate)
    cvt_offset <= mux(nvdla_cdma_d_cvt_offset_0_wren, reg_wr_data[15..0], cvt_offset)
    cvt_scale <= mux(nvdla_cdma_d_cvt_scale_0_wren, reg_wr_data[15..0], cvt_scale)
    cya <= mux(nvdla_cdma_d_cya_0_wren, reg_wr_data, cya)
    datain_addr_high_0 <= mux(nvdla_cdma_d_dain_addr_high_0_0_wren, reg_wr_data, datain_addr_high_0)
    datain_addr_high_1 <= mux(nvdla_cdma_d_dain_addr_high_1_0_wren, reg_wr_data, datain_addr_high_1)
    datain_addr_low_0 <= mux(nvdla_cdma_d_dain_addr_low_0_0_wren, reg_wr_data, datain_addr_low_0)
    datain_addr_low_1 <= mux(nvdla_cdma_d_dain_addr_low_1_0_wren, reg_wr_data, datain_addr_low_1)
    line_packed <= mux(nvdla_cdma_d_dain_map_0_wren, reg_wr_data[0], line_packed)
    surf_packed <= mux(nvdla_cdma_d_dain_map_0_wren, reg_wr_data[16], surf_packed)
    datain_ram_type <= mux(nvdla_cdma_d_dain_ram_type_0_wren, reg_wr_data[0], datain_ram_type)
    datain_format <= mux(nvdla_cdma_d_datain_format_0_wren, reg_wr_data[0], datain_format)
    pixel_format <= mux(nvdla_cdma_d_datain_format_0_wren, reg_wr_data[13..8], pixel_format)
    pixel_mapping <= mux(nvdla_cdma_d_datain_format_0_wren, reg_wr_data[16], pixel_mapping)
    pixel_sign_override <= mux(nvdla_cdma_d_datain_format_0_wren, reg_wr_data[20], pixel_sign_override)
    datain_height <= mux(nvdla_cdma_d_datain_size_0_0_wren, reg_wr_data[28..16], datain_height)
    datain_width <= mux(nvdla_cdma_d_datain_size_0_0_wren, reg_wr_data[12..0], datain_width)
    datain_channel <= mux(nvdla_cdma_d_datain_size_1_0_wren, reg_wr_data[12..0], datain_channel)
    datain_height_ext <= mux(nvdla_cdma_d_datain_size_ext_0_0_wren, reg_wr_data[28..16], datain_height_ext)
    datain_width_ext <= mux(nvdla_cdma_d_datain_size_ext_0_0_wren, reg_wr_data[12..0], datain_width_ext)
    entries <= mux(nvdla_cdma_d_entry_per_slice_0_wren, reg_wr_data[13..0], entries)
    grains <= mux(nvdla_cdma_d_fetch_grain_0_wren, reg_wr_data[11..0], grains)
    line_stride <= mux(nvdla_cdma_d_line_stride_0_wren, reg_wr_data, line_stride)
    uv_line_stride <= mux(nvdla_cdma_d_line_uv_stride_0_wren, reg_wr_data, uv_line_stride)
    mean_format <= mux(nvdla_cdma_d_mean_format_0_wren, reg_wr_data[0], mean_format)
    mean_gu <= mux(nvdla_cdma_d_mean_global_0_0_wren, reg_wr_data[31..16], mean_gu)
    mean_ry <= mux(nvdla_cdma_d_mean_global_0_0_wren, reg_wr_data[15..0], mean_ry)
    mean_ax <= mux(nvdla_cdma_d_mean_global_1_0_wren, reg_wr_data[31..16], mean_ax)
    mean_bv <= mux(nvdla_cdma_d_mean_global_1_0_wren, reg_wr_data[15..0], mean_bv)
    conv_mode <= mux(nvdla_cdma_d_misc_cfg_0_wren, reg_wr_data[0], conv_mode)
    data_reuse <= mux(nvdla_cdma_d_misc_cfg_0_wren, reg_wr_data[16], data_reuse)
    in_precision <= mux(nvdla_cdma_d_misc_cfg_0_wren, reg_wr_data[9..8], in_precision)
    proc_precision <= mux(nvdla_cdma_d_misc_cfg_0_wren, reg_wr_data[13..12], proc_precision)
    skip_data_rls <= mux(nvdla_cdma_d_misc_cfg_0_wren, reg_wr_data[24], skip_data_rls)
    skip_weight_rls <= mux(nvdla_cdma_d_misc_cfg_0_wren, reg_wr_data[28], skip_weight_rls)
    weight_reuse <= mux(nvdla_cdma_d_misc_cfg_0_wren, reg_wr_data[20], weight_reuse)
    nan_to_zero <= mux(nvdla_cdma_d_nan_flush_to_zero_0_wren, reg_wr_data[0], nan_to_zero)
    dma_en <= mux(nvdla_cdma_d_perf_enable_0_wren, reg_wr_data[0], dma_en)
    pixel_x_offset <= mux(nvdla_cdma_d_pixel_offset_0_wren, reg_wr_data[4..0], pixel_x_offset)
    pixel_y_offset <= mux(nvdla_cdma_d_pixel_offset_0_wren, reg_wr_data[18..16], pixel_y_offset)
    rsv_per_line <= mux(nvdla_cdma_d_reserved_x_cfg_0_wren, reg_wr_data[9..0], rsv_per_line)
    rsv_per_uv_line <= mux(nvdla_cdma_d_reserved_x_cfg_0_wren, reg_wr_data[25..16], rsv_per_uv_line)
    rsv_height <= mux(nvdla_cdma_d_reserved_y_cfg_0_wren, reg_wr_data[2..0], rsv_height)
    rsv_y_index <= mux(nvdla_cdma_d_reserved_y_cfg_0_wren, reg_wr_data[20..16], rsv_y_index)
    surf_stride <= mux(nvdla_cdma_d_surf_stride_0_wren, reg_wr_data, surf_stride)
    weight_addr_high <= mux(nvdla_cdma_d_weight_addr_high_0_wren, reg_wr_data, weight_addr_high)
    weight_addr_low <= mux(nvdla_cdma_d_weight_addr_low_0_wren, reg_wr_data, weight_addr_low)
    weight_bytes <= mux(nvdla_cdma_d_weight_bytes_0_wren, reg_wr_data, weight_bytes)
    weight_format <= mux(nvdla_cdma_d_weight_format_0_wren, reg_wr_data[0], weight_format)
    weight_ram_type <= mux(nvdla_cdma_d_weight_ram_type_0_wren, reg_wr_data[0], weight_ram_type)
    byte_per_kernel <= mux(nvdla_cdma_d_weight_size_0_0_wren, reg_wr_data[17..0], byte_per_kernel)
    weight_kernel <= mux(nvdla_cdma_d_weight_size_1_0_wren, reg_wr_data[12..0], weight_kernel)
    wgs_addr_high <= mux(nvdla_cdma_d_wgs_addr_high_0_wren, reg_wr_data, wgs_addr_high)
    wgs_addr_low <= mux(nvdla_cdma_d_wgs_addr_low_0_wren, reg_wr_data, wgs_addr_low)
    wmb_addr_high <= mux(nvdla_cdma_d_wmb_addr_high_0_wren, reg_wr_data, wmb_addr_high)
    wmb_addr_low <= mux(nvdla_cdma_d_wmb_addr_low_0_wren, reg_wr_data, wmb_addr_low)
    wmb_bytes <= mux(nvdla_cdma_d_wmb_bytes_0_wren, reg_wr_data[27..0], wmb_bytes)
    pad_bottom <= mux(nvdla_cdma_d_zero_padding_0_wren, reg_wr_data[29..24], pad_bottom)
    pad_left <= mux(nvdla_cdma_d_zero_padding_0_wren, reg_wr_data[4..0], pad_left)
    pad_right <= mux(nvdla_cdma_d_zero_padding_0_wren, reg_wr_data[13..8], pad_right)
    pad_top <= mux(nvdla_cdma_d_zero_padding_0_wren, reg_wr_data[20..16], pad_top)
    pad_value <= mux(nvdla_cdma_d_zero_padding_value_0_wren, reg_wr_data[15..0], pad_value)
  end

  behavior do
    reg_offset_wr <= cat(lit(0, width: 20), reg_offset)
    nvdla_cdma_d_bank_0_wren <= ((reg_offset_wr == lit(188, width: 32)) & reg_wr_en)
    nvdla_cdma_d_batch_number_0_wren <= ((reg_offset_wr == lit(88, width: 32)) & reg_wr_en)
    nvdla_cdma_d_batch_stride_0_wren <= ((reg_offset_wr == lit(92, width: 32)) & reg_wr_en)
    nvdla_cdma_d_conv_stride_0_wren <= ((reg_offset_wr == lit(176, width: 32)) & reg_wr_en)
    nvdla_cdma_d_cvt_cfg_0_wren <= ((reg_offset_wr == lit(164, width: 32)) & reg_wr_en)
    nvdla_cdma_d_cvt_offset_0_wren <= ((reg_offset_wr == lit(168, width: 32)) & reg_wr_en)
    nvdla_cdma_d_cvt_scale_0_wren <= ((reg_offset_wr == lit(172, width: 32)) & reg_wr_en)
    nvdla_cdma_d_cya_0_wren <= ((reg_offset_wr == lit(232, width: 32)) & reg_wr_en)
    nvdla_cdma_d_dain_addr_high_0_0_wren <= ((reg_offset_wr == lit(48, width: 32)) & reg_wr_en)
    nvdla_cdma_d_dain_addr_high_1_0_wren <= ((reg_offset_wr == lit(56, width: 32)) & reg_wr_en)
    nvdla_cdma_d_dain_addr_low_0_0_wren <= ((reg_offset_wr == lit(52, width: 32)) & reg_wr_en)
    nvdla_cdma_d_dain_addr_low_1_0_wren <= ((reg_offset_wr == lit(60, width: 32)) & reg_wr_en)
    nvdla_cdma_d_dain_map_0_wren <= ((reg_offset_wr == lit(76, width: 32)) & reg_wr_en)
    nvdla_cdma_d_dain_ram_type_0_wren <= ((reg_offset_wr == lit(44, width: 32)) & reg_wr_en)
    nvdla_cdma_d_datain_format_0_wren <= ((reg_offset_wr == lit(24, width: 32)) & reg_wr_en)
    nvdla_cdma_d_datain_size_0_0_wren <= ((reg_offset_wr == lit(28, width: 32)) & reg_wr_en)
    nvdla_cdma_d_datain_size_1_0_wren <= ((reg_offset_wr == lit(32, width: 32)) & reg_wr_en)
    nvdla_cdma_d_datain_size_ext_0_0_wren <= ((reg_offset_wr == lit(36, width: 32)) & reg_wr_en)
    nvdla_cdma_d_entry_per_slice_0_wren <= ((reg_offset_wr == lit(96, width: 32)) & reg_wr_en)
    nvdla_cdma_d_fetch_grain_0_wren <= ((reg_offset_wr == lit(100, width: 32)) & reg_wr_en)
    nvdla_cdma_d_inf_input_data_num_0_wren <= ((reg_offset_wr == lit(204, width: 32)) & reg_wr_en)
    nvdla_cdma_d_inf_input_weight_num_0_wren <= ((reg_offset_wr == lit(208, width: 32)) & reg_wr_en)
    nvdla_cdma_d_line_stride_0_wren <= ((reg_offset_wr == lit(64, width: 32)) & reg_wr_en)
    nvdla_cdma_d_line_uv_stride_0_wren <= ((reg_offset_wr == lit(68, width: 32)) & reg_wr_en)
    nvdla_cdma_d_mean_format_0_wren <= ((reg_offset_wr == lit(152, width: 32)) & reg_wr_en)
    nvdla_cdma_d_mean_global_0_0_wren <= ((reg_offset_wr == lit(156, width: 32)) & reg_wr_en)
    nvdla_cdma_d_mean_global_1_0_wren <= ((reg_offset_wr == lit(160, width: 32)) & reg_wr_en)
    nvdla_cdma_d_misc_cfg_0_wren <= ((reg_offset_wr == lit(20, width: 32)) & reg_wr_en)
    nvdla_cdma_d_nan_flush_to_zero_0_wren <= ((reg_offset_wr == lit(192, width: 32)) & reg_wr_en)
    nvdla_cdma_d_nan_input_data_num_0_wren <= ((reg_offset_wr == lit(196, width: 32)) & reg_wr_en)
    nvdla_cdma_d_nan_input_weight_num_0_wren <= ((reg_offset_wr == lit(200, width: 32)) & reg_wr_en)
    nvdla_cdma_d_op_enable_0_wren <= ((reg_offset_wr == lit(16, width: 32)) & reg_wr_en)
    nvdla_cdma_d_perf_dat_read_latency_0_wren <= ((reg_offset_wr == lit(224, width: 32)) & reg_wr_en)
    nvdla_cdma_d_perf_dat_read_stall_0_wren <= ((reg_offset_wr == lit(216, width: 32)) & reg_wr_en)
    nvdla_cdma_d_perf_enable_0_wren <= ((reg_offset_wr == lit(212, width: 32)) & reg_wr_en)
    nvdla_cdma_d_perf_wt_read_latency_0_wren <= ((reg_offset_wr == lit(228, width: 32)) & reg_wr_en)
    nvdla_cdma_d_perf_wt_read_stall_0_wren <= ((reg_offset_wr == lit(220, width: 32)) & reg_wr_en)
    nvdla_cdma_d_pixel_offset_0_wren <= ((reg_offset_wr == lit(40, width: 32)) & reg_wr_en)
    nvdla_cdma_d_reserved_x_cfg_0_wren <= ((reg_offset_wr == lit(80, width: 32)) & reg_wr_en)
    nvdla_cdma_d_reserved_y_cfg_0_wren <= ((reg_offset_wr == lit(84, width: 32)) & reg_wr_en)
    nvdla_cdma_d_surf_stride_0_wren <= ((reg_offset_wr == lit(72, width: 32)) & reg_wr_en)
    nvdla_cdma_d_weight_addr_high_0_wren <= ((reg_offset_wr == lit(120, width: 32)) & reg_wr_en)
    nvdla_cdma_d_weight_addr_low_0_wren <= ((reg_offset_wr == lit(124, width: 32)) & reg_wr_en)
    nvdla_cdma_d_weight_bytes_0_wren <= ((reg_offset_wr == lit(128, width: 32)) & reg_wr_en)
    nvdla_cdma_d_weight_format_0_wren <= ((reg_offset_wr == lit(104, width: 32)) & reg_wr_en)
    nvdla_cdma_d_weight_ram_type_0_wren <= ((reg_offset_wr == lit(116, width: 32)) & reg_wr_en)
    nvdla_cdma_d_weight_size_0_0_wren <= ((reg_offset_wr == lit(108, width: 32)) & reg_wr_en)
    nvdla_cdma_d_weight_size_1_0_wren <= ((reg_offset_wr == lit(112, width: 32)) & reg_wr_en)
    nvdla_cdma_d_wgs_addr_high_0_wren <= ((reg_offset_wr == lit(132, width: 32)) & reg_wr_en)
    nvdla_cdma_d_wgs_addr_low_0_wren <= ((reg_offset_wr == lit(136, width: 32)) & reg_wr_en)
    nvdla_cdma_d_wmb_addr_high_0_wren <= ((reg_offset_wr == lit(140, width: 32)) & reg_wr_en)
    nvdla_cdma_d_wmb_addr_low_0_wren <= ((reg_offset_wr == lit(144, width: 32)) & reg_wr_en)
    nvdla_cdma_d_wmb_bytes_0_wren <= ((reg_offset_wr == lit(148, width: 32)) & reg_wr_en)
    nvdla_cdma_d_zero_padding_0_wren <= ((reg_offset_wr == lit(180, width: 32)) & reg_wr_en)
    nvdla_cdma_d_zero_padding_value_0_wren <= ((reg_offset_wr == lit(184, width: 32)) & reg_wr_en)
    nvdla_cdma_d_bank_0_out <= cat(lit(0, width: 11), weight_bank, lit(0, width: 11), data_bank)
    nvdla_cdma_d_batch_number_0_out <= cat(lit(0, width: 27), batches)
    nvdla_cdma_d_batch_stride_0_out <= batch_stride
    nvdla_cdma_d_conv_stride_0_out <= cat(lit(0, width: 13), conv_y_stride, lit(0, width: 13), conv_x_stride)
    nvdla_cdma_d_cvt_cfg_0_out <= cat(lit(0, width: 22), cvt_truncate, lit(0, width: 3), cvt_en)
    nvdla_cdma_d_cvt_offset_0_out <= cat(lit(0, width: 16), cvt_offset)
    nvdla_cdma_d_cvt_scale_0_out <= cat(lit(0, width: 16), cvt_scale)
    nvdla_cdma_d_cya_0_out <= cya
    nvdla_cdma_d_dain_addr_high_0_0_out <= datain_addr_high_0
    nvdla_cdma_d_dain_addr_high_1_0_out <= datain_addr_high_1
    nvdla_cdma_d_dain_addr_low_0_0_out <= datain_addr_low_0
    nvdla_cdma_d_dain_addr_low_1_0_out <= datain_addr_low_1
    nvdla_cdma_d_dain_map_0_out <= cat(lit(0, width: 15), surf_packed, lit(0, width: 15), line_packed)
    nvdla_cdma_d_dain_ram_type_0_out <= cat(lit(0, width: 31), datain_ram_type)
    nvdla_cdma_d_datain_format_0_out <= cat(
      lit(0, width: 11), pixel_sign_override, lit(0, width: 3), pixel_mapping, lit(0, width: 2),
      pixel_format, lit(0, width: 7), datain_format
    )
    nvdla_cdma_d_datain_size_0_0_out <= cat(lit(0, width: 3), datain_height, lit(0, width: 3), datain_width)
    nvdla_cdma_d_datain_size_1_0_out <= cat(lit(0, width: 19), datain_channel)
    nvdla_cdma_d_datain_size_ext_0_0_out <= cat(lit(0, width: 3), datain_height_ext, lit(0, width: 3), datain_width_ext)
    nvdla_cdma_d_entry_per_slice_0_out <= cat(lit(0, width: 18), entries)
    nvdla_cdma_d_fetch_grain_0_out <= cat(lit(0, width: 20), grains)
    nvdla_cdma_d_inf_input_data_num_0_out <= inf_data_num
    nvdla_cdma_d_inf_input_weight_num_0_out <= inf_weight_num
    nvdla_cdma_d_line_stride_0_out <= line_stride
    nvdla_cdma_d_line_uv_stride_0_out <= uv_line_stride
    nvdla_cdma_d_mean_format_0_out <= cat(lit(0, width: 31), mean_format)
    nvdla_cdma_d_mean_global_0_0_out <= cat(mean_gu, mean_ry)
    nvdla_cdma_d_mean_global_1_0_out <= cat(mean_ax, mean_bv)
    nvdla_cdma_d_misc_cfg_0_out <= cat(
      lit(0, width: 3), skip_weight_rls, lit(0, width: 3), skip_data_rls, lit(0, width: 3),
      weight_reuse, lit(0, width: 3), data_reuse, lit(0, width: 2), proc_precision, lit(0, width: 2),
      in_precision, lit(0, width: 7), conv_mode
    )
    nvdla_cdma_d_nan_flush_to_zero_0_out <= cat(lit(0, width: 31), nan_to_zero)
    nvdla_cdma_d_nan_input_data_num_0_out <= nan_data_num
    nvdla_cdma_d_nan_input_weight_num_0_out <= nan_weight_num
    nvdla_cdma_d_op_enable_0_out <= cat(lit(0, width: 31), op_en)
    nvdla_cdma_d_perf_dat_read_latency_0_out <= dat_rd_latency
    nvdla_cdma_d_perf_dat_read_stall_0_out <= dat_rd_stall
    nvdla_cdma_d_perf_enable_0_out <= cat(lit(0, width: 31), dma_en)
    nvdla_cdma_d_perf_wt_read_latency_0_out <= wt_rd_latency
    nvdla_cdma_d_perf_wt_read_stall_0_out <= wt_rd_stall
    nvdla_cdma_d_pixel_offset_0_out <= cat(lit(0, width: 13), pixel_y_offset, lit(0, width: 11), pixel_x_offset)
    nvdla_cdma_d_reserved_x_cfg_0_out <= cat(lit(0, width: 6), rsv_per_uv_line, lit(0, width: 6), rsv_per_line)
    nvdla_cdma_d_reserved_y_cfg_0_out <= cat(lit(0, width: 11), rsv_y_index, lit(0, width: 13), rsv_height)
    nvdla_cdma_d_surf_stride_0_out <= surf_stride
    nvdla_cdma_d_weight_addr_high_0_out <= weight_addr_high
    nvdla_cdma_d_weight_addr_low_0_out <= weight_addr_low
    nvdla_cdma_d_weight_bytes_0_out <= weight_bytes
    nvdla_cdma_d_weight_format_0_out <= cat(lit(0, width: 31), weight_format)
    nvdla_cdma_d_weight_ram_type_0_out <= cat(lit(0, width: 31), weight_ram_type)
    nvdla_cdma_d_weight_size_0_0_out <= cat(lit(0, width: 14), byte_per_kernel)
    nvdla_cdma_d_weight_size_1_0_out <= cat(lit(0, width: 19), weight_kernel)
    nvdla_cdma_d_wgs_addr_high_0_out <= wgs_addr_high
    nvdla_cdma_d_wgs_addr_low_0_out <= wgs_addr_low
    nvdla_cdma_d_wmb_addr_high_0_out <= wmb_addr_high
    nvdla_cdma_d_wmb_addr_low_0_out <= wmb_addr_low
    nvdla_cdma_d_wmb_bytes_0_out <= cat(lit(0, width: 4), wmb_bytes)
    nvdla_cdma_d_zero_padding_0_out <= cat(
      lit(0, width: 2), pad_bottom, lit(0, width: 3), pad_top, lit(0, width: 2), pad_right,
      lit(0, width: 3), pad_left
    )
    nvdla_cdma_d_zero_padding_value_0_out <= cat(lit(0, width: 16), pad_value)
    op_en_trigger <= nvdla_cdma_d_op_enable_0_wren
    reg_offset_rd_int <= reg_offset
    reg_rd_data <= case_expr(reg_offset_rd_int.resize(32), {
      188 => nvdla_cdma_d_bank_0_out,
      88 => nvdla_cdma_d_batch_number_0_out,
      92 => nvdla_cdma_d_batch_stride_0_out,
      176 => nvdla_cdma_d_conv_stride_0_out,
      164 => nvdla_cdma_d_cvt_cfg_0_out,
      168 => nvdla_cdma_d_cvt_offset_0_out,
      172 => nvdla_cdma_d_cvt_scale_0_out,
      232 => nvdla_cdma_d_cya_0_out,
      48 => nvdla_cdma_d_dain_addr_high_0_0_out,
      56 => nvdla_cdma_d_dain_addr_high_1_0_out,
      52 => nvdla_cdma_d_dain_addr_low_0_0_out,
      60 => nvdla_cdma_d_dain_addr_low_1_0_out,
      76 => nvdla_cdma_d_dain_map_0_out,
      44 => nvdla_cdma_d_dain_ram_type_0_out,
      24 => nvdla_cdma_d_datain_format_0_out,
      28 => nvdla_cdma_d_datain_size_0_0_out,
      32 => nvdla_cdma_d_datain_size_1_0_out,
      36 => nvdla_cdma_d_datain_size_ext_0_0_out,
      96 => nvdla_cdma_d_entry_per_slice_0_out,
      100 => nvdla_cdma_d_fetch_grain_0_out,
      204 => nvdla_cdma_d_inf_input_data_num_0_out,
      208 => nvdla_cdma_d_inf_input_weight_num_0_out,
      64 => nvdla_cdma_d_line_stride_0_out,
      68 => nvdla_cdma_d_line_uv_stride_0_out,
      152 => nvdla_cdma_d_mean_format_0_out,
      156 => nvdla_cdma_d_mean_global_0_0_out,
      160 => nvdla_cdma_d_mean_global_1_0_out,
      20 => nvdla_cdma_d_misc_cfg_0_out,
      192 => nvdla_cdma_d_nan_flush_to_zero_0_out,
      196 => nvdla_cdma_d_nan_input_data_num_0_out,
      200 => nvdla_cdma_d_nan_input_weight_num_0_out,
      16 => nvdla_cdma_d_op_enable_0_out,
      224 => nvdla_cdma_d_perf_dat_read_latency_0_out,
      216 => nvdla_cdma_d_perf_dat_read_stall_0_out,
      212 => nvdla_cdma_d_perf_enable_0_out,
      228 => nvdla_cdma_d_perf_wt_read_latency_0_out,
      220 => nvdla_cdma_d_perf_wt_read_stall_0_out,
      40 => nvdla_cdma_d_pixel_offset_0_out,
      80 => nvdla_cdma_d_reserved_x_cfg_0_out,
      84 => nvdla_cdma_d_reserved_y_cfg_0_out,
      72 => nvdla_cdma_d_surf_stride_0_out,
      120 => nvdla_cdma_d_weight_addr_high_0_out,
      124 => nvdla_cdma_d_weight_addr_low_0_out,
      128 => nvdla_cdma_d_weight_bytes_0_out,
      104 => nvdla_cdma_d_weight_format_0_out,
      116 => nvdla_cdma_d_weight_ram_type_0_out,
      108 => nvdla_cdma_d_weight_size_0_0_out,
      112 => nvdla_cdma_d_weight_size_1_0_out,
      132 => nvdla_cdma_d_wgs_addr_high_0_out,
      136 => nvdla_cdma_d_wgs_addr_low_0_out,
      140 => nvdla_cdma_d_wmb_addr_high_0_out,
      144 => nvdla_cdma_d_wmb_addr_low_0_out,
      148 => nvdla_cdma_d_wmb_bytes_0_out,
      180 => nvdla_cdma_d_zero_padding_0_out,
      184 => nvdla_cdma_d_zero_padding_value_0_out
    }, default: lit(0, width: 32), width: 32)
  end
end
