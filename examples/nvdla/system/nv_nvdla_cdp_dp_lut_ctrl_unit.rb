# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_LUT_CTRL_unit.v:2 (fixed configuration)
class NvNvdlaCdpDpLutCtrlUnit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_LUT_CTRL_unit"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dp2lut_prdy
  input :reg2dp_lut_le_function
  input :reg2dp_lut_le_index_offset, width: 8
  input :reg2dp_lut_le_index_select, width: 8
  input :reg2dp_lut_le_start_high, width: 6
  input :reg2dp_lut_le_start_low, width: 32
  input :reg2dp_lut_lo_index_select, width: 8
  input :reg2dp_lut_lo_start_high, width: 6
  input :reg2dp_lut_lo_start_low, width: 32
  input :reg2dp_sqsum_bypass
  input :sum2itp_pd, width: 21
  input :sum2itp_pvld
  output :dp2lut_X_info, width: 18
  output :dp2lut_X_pd, width: 10
  output :dp2lut_Y_info, width: 18
  output :dp2lut_Y_pd, width: 10
  output :dp2lut_pvld
  output :sum2itp_prdy

  wire :X_exp
  wire :X_int8_oflow_msb
  wire :X_lin_frac_int8_msb, width: 16
  wire :Y_dat_info_shift
  wire :Y_dec_offset_msb, width: 22
  wire :Y_int8_oflow_msb
  wire :Y_less_than_win_s
  wire :Y_lin_frac_int8_msb, width: 16
  wire :Y_shift_bits, width: 8
  wire :Y_shift_msb_int8, width: 10
  wire :dat_info_d, width: 17
  wire :dat_info_shift, width: 17
  wire :dec_Xindex_msb, width: 23
  wire :dec_offset_msb, width: 22
  wire :int_X_index_uflow_msb
  wire :int_X_input_uflow_d
  wire :int_X_input_uflow_msb
  wire :int_Y_input_uflow_msb
  wire :int_Y_stage0_pvld
  wire :int_Y_stage1_pvld
  wire :int_stage0_pvld
  wire :int_stage1_pvld
  wire :int_stage2_pvld
  wire :int_stage3_pvld
  wire :less_than_win_s
  wire :log2_datout_msb, width: 22
  wire :log2_frac_msb, width: 21
  wire :mon_Y_dec_offset_msb
  wire :mon_dec_Xindex_msb
  wire :mon_dec_offset_msb
  wire :shift_msb_int8, width: 10
  wire :sqsum_bypass_enable
  wire :X_dat_info, width: 18
  wire :X_exp_frac_msb, width: 16
  wire :X_frac_msb, width: 16
  wire :X_index_msb, width: 10
  wire :X_lin_frac_msb, width: 16
  wire :X_oflow_int_msb
  wire :Y_dat_info, width: 18
  wire :Y_dat_info_f, width: 18
  wire :Y_index_msb, width: 10
  wire :Y_index_msb_f, width: 10
  wire :Y_int_stage3_prdy
  wire :Y_int_stage3_pvld
  wire :Y_lin_frac_msb, width: 16
  wire :Y_oflow_int_msb
  wire :Y_shift_bits_int8_abs, width: 5
  wire :Y_shift_bits_inv, width: 5
  wire :Y_shift_msb_int8_f, width: 22
  wire :Y_shift_msb_int8_s, width: 32
  wire :dat_info, width: 17
  wire :dat_info_index_sub, width: 17
  wire :datin_int8, width: 21
  wire :dec_Xindex_datin_msb, width: 22
  wire :dec_Yindex_msb, width: 22
  wire :dec_offset_datin_msb, width: 22
  wire :dec_offset_datin_msb_f0, width: 22
  wire :dec_offset_datin_msb_f1, width: 22
  wire :int_X_datin_prdy
  wire :int_X_proc_in_vld
  wire :int_Y_datin_prdy
  wire :int_Y_proc_in_vld
  wire :int_Y_stage0_prdy
  wire :int_Y_stage1_prdy
  wire :int_out_rdy
  wire :int_out_vld
  wire :int_stage0_prdy
  wire :int_stage1_prdy
  wire :int_stage2_in_vld
  wire :int_stage2_prdy
  wire :int_stage3_prdy
  wire :load_din_intY
  wire :load_in_intX
  wire :load_int_Y_stage0
  wire :load_int_stage0
  wire :load_int_stage1
  wire :load_int_stage2
  wire :log2_datin_msb, width: 22
  wire :log2_datin_vld
  wire :reg2dp_X_index_offset, width: 8
  wire :reg2dp_X_offset, width: 38
  wire :reg2dp_Y_offset, width: 38
  wire :shift_bits, width: 8
  wire :shift_bits_int8_abs, width: 6
  wire :shift_bits_inv, width: 5
  wire :shift_msb_int8_f, width: 23
  wire :shift_msb_int8_s, width: 32
  wire :Y_stage3_out_rdy
  wire :Y_stage1_in_pd, width: 28
  wire :Y_stage1_in_vld
  wire :Y_stage1_in_rdy
  wire :Y_stage2_in_vld
  wire :Y_stage3_out_vld
  wire :Y_stage2_in_rdy
  wire :Y_stage2_in_dp, width: 28
  wire :Y_stage3_out_pd, width: 28

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { X_exp: 0 } do
    self.X_exp <= (reg2dp_lut_le_function == lit(0, width: 1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { Y_shift_bits: 0 } do
    self.Y_shift_bits <= reg2dp_lut_lo_index_select
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sqsum_bypass_enable: 0 } do
    sqsum_bypass_enable <= (reg2dp_sqsum_bypass == lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dec_offset_msb: 0, mon_dec_offset_msb: 0, int_X_input_uflow_msb: 0 } do
    _dec_offset_msb_1 = (dec_offset_datin_msb.resize(23, signed: true) - reg2dp_X_offset[21..0].resize(23, signed: true))
    dec_offset_msb <= mux(load_in_intX, mux(less_than_win_s, lit(0, width: 22), _dec_offset_msb_1[21..0]), dec_offset_msb)
    mon_dec_offset_msb <= mux(load_in_intX, mux(less_than_win_s, lit(0, width: 1), _dec_offset_msb_1[22]), mon_dec_offset_msb)
    int_X_input_uflow_msb <= mux(load_in_intX, less_than_win_s, int_X_input_uflow_msb)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_stage0_pvld: 0 } do
    int_stage0_pvld <= mux(int_X_proc_in_vld, lit(1, width: 1), mux(int_stage0_prdy, lit(0, width: 1), int_stage0_pvld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { log2_datout_msb: 0, log2_frac_msb: 0 } do
    _log2_datout_msb_2 = mux(log2_datin_msb[1], lit(1, width: 22), mux(log2_datin_msb[0], lit(0, width: 22), log2_datout_msb))
    _log2_datout_msb_3 = mux(log2_datin_msb[3], lit(3, width: 22), mux(log2_datin_msb[2], lit(2, width: 22), _log2_datout_msb_2))
    _log2_datout_msb_4 = mux(log2_datin_msb[5], lit(5, width: 22), mux(log2_datin_msb[4], lit(4, width: 22), _log2_datout_msb_3))
    _log2_datout_msb_5 = mux(log2_datin_msb[7], lit(7, width: 22), mux(log2_datin_msb[6], lit(6, width: 22), _log2_datout_msb_4))
    _log2_datout_msb_6 = mux(log2_datin_msb[9], lit(9, width: 22), mux(log2_datin_msb[8], lit(8, width: 22), _log2_datout_msb_5))
    _log2_datout_msb_7 = mux(log2_datin_msb[11], lit(11, width: 22), mux(log2_datin_msb[10], lit(10, width: 22), _log2_datout_msb_6))
    _log2_datout_msb_8 = mux(log2_datin_msb[13], lit(13, width: 22), mux(log2_datin_msb[12], lit(12, width: 22), _log2_datout_msb_7))
    _log2_datout_msb_9 = mux(log2_datin_msb[15], lit(15, width: 22), mux(log2_datin_msb[14], lit(14, width: 22), _log2_datout_msb_8))
    _log2_datout_msb_10 = mux(log2_datin_msb[17], lit(17, width: 22), mux(log2_datin_msb[16], lit(16, width: 22), _log2_datout_msb_9))
    _log2_datout_msb_11 = mux(log2_datin_msb[19], lit(19, width: 22), mux(log2_datin_msb[18], lit(18, width: 22), _log2_datout_msb_10))
    _log2_datout_msb_12 = mux(log2_datin_msb[21], lit(21, width: 22), mux(log2_datin_msb[20], lit(20, width: 22), _log2_datout_msb_11))
    _log2_datout_msb_13 = mux(int_X_input_uflow_msb, lit(0, width: 22), mux(self.X_exp, _log2_datout_msb_12, log2_datin_msb))
    log2_datout_msb <= mux(log2_datin_vld, _log2_datout_msb_13, log2_datout_msb)
    _log2_frac_msb_14 = mux(log2_datin_msb[1], cat(log2_datin_msb[0], lit(0, width: 1).replicate(20)), mux(log2_datin_msb[0], lit(0, width: 21), log2_frac_msb))
    _log2_frac_msb_15 = mux(log2_datin_msb[2], cat(log2_datin_msb[1..0], lit(0, width: 1).replicate(19)), _log2_frac_msb_14)
    _log2_frac_msb_16 = mux(log2_datin_msb[3], cat(log2_datin_msb[2..0], lit(0, width: 1).replicate(18)), _log2_frac_msb_15)
    _log2_frac_msb_17 = mux(log2_datin_msb[4], cat(log2_datin_msb[3..0], lit(0, width: 1).replicate(17)), _log2_frac_msb_16)
    _log2_frac_msb_18 = mux(log2_datin_msb[5], cat(log2_datin_msb[4..0], lit(0, width: 1).replicate(16)), _log2_frac_msb_17)
    _log2_frac_msb_19 = mux(log2_datin_msb[6], cat(log2_datin_msb[5..0], lit(0, width: 1).replicate(15)), _log2_frac_msb_18)
    _log2_frac_msb_20 = mux(log2_datin_msb[7], cat(log2_datin_msb[6..0], lit(0, width: 1).replicate(14)), _log2_frac_msb_19)
    _log2_frac_msb_21 = mux(log2_datin_msb[8], cat(log2_datin_msb[7..0], lit(0, width: 1).replicate(13)), _log2_frac_msb_20)
    _log2_frac_msb_22 = mux(log2_datin_msb[9], cat(log2_datin_msb[8..0], lit(0, width: 1).replicate(12)), _log2_frac_msb_21)
    _log2_frac_msb_23 = mux(log2_datin_msb[10], cat(log2_datin_msb[9..0], lit(0, width: 1).replicate(11)), _log2_frac_msb_22)
    _log2_frac_msb_24 = mux(log2_datin_msb[11], cat(log2_datin_msb[10..0], lit(0, width: 1).replicate(10)), _log2_frac_msb_23)
    _log2_frac_msb_25 = mux(log2_datin_msb[12], cat(log2_datin_msb[11..0], lit(0, width: 1).replicate(9)), _log2_frac_msb_24)
    _log2_frac_msb_26 = mux(log2_datin_msb[13], cat(log2_datin_msb[12..0], lit(0, width: 1).replicate(8)), _log2_frac_msb_25)
    _log2_frac_msb_27 = mux(log2_datin_msb[14], cat(log2_datin_msb[13..0], lit(0, width: 1).replicate(7)), _log2_frac_msb_26)
    _log2_frac_msb_28 = mux(log2_datin_msb[15], cat(log2_datin_msb[14..0], lit(0, width: 1).replicate(6)), _log2_frac_msb_27)
    _log2_frac_msb_29 = mux(log2_datin_msb[16], cat(log2_datin_msb[15..0], lit(0, width: 1).replicate(5)), _log2_frac_msb_28)
    _log2_frac_msb_30 = mux(log2_datin_msb[17], cat(log2_datin_msb[16..0], lit(0, width: 1).replicate(4)), _log2_frac_msb_29)
    _log2_frac_msb_31 = mux(log2_datin_msb[18], cat(log2_datin_msb[17..0], lit(0, width: 1).replicate(3)), _log2_frac_msb_30)
    _log2_frac_msb_32 = mux(log2_datin_msb[19], cat(log2_datin_msb[18..0], lit(0, width: 1).replicate(2)), _log2_frac_msb_31)
    _log2_frac_msb_33 = mux(log2_datin_msb[20], cat(log2_datin_msb[19..0], lit(0, width: 1).replicate(1)), _log2_frac_msb_32)
    _log2_frac_msb_34 = mux(self.X_exp, mux(log2_datin_msb[21], log2_datin_msb[20..0], _log2_frac_msb_33), log2_frac_msb)
    log2_frac_msb <= mux(log2_datin_vld, mux(int_X_input_uflow_msb, lit(0, width: 21), _log2_frac_msb_34), log2_frac_msb)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_X_input_uflow_d: 0 } do
    int_X_input_uflow_d <= mux(log2_datin_vld, int_X_input_uflow_msb, int_X_input_uflow_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_stage1_pvld: 0 } do
    int_stage1_pvld <= mux(int_stage0_pvld, lit(1, width: 1), mux(int_stage1_prdy, lit(0, width: 1), int_stage1_pvld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dec_Xindex_msb: 0, mon_dec_Xindex_msb: 0, int_X_index_uflow_msb: 0 } do
    _dec_xindex_msb_35 = ((dec_Xindex_datin_msb < cat(lit(0, width: 1).replicate(15), reg2dp_X_index_offset[6..0])) & (~reg2dp_X_index_offset[7]))
    _dec_xindex_msb_36 = (cat(lit(0, width: 1), dec_Xindex_datin_msb).resize(24, signed: true) - cat(reg2dp_X_index_offset[7].replicate(15), reg2dp_X_index_offset).resize(24, signed: true))
    _dec_xindex_msb_37 = mux(self.X_exp, mux(_dec_xindex_msb_35, lit(0, width: 23), _dec_xindex_msb_36[22..0]), cat(lit(0, width: 2), dec_Xindex_datin_msb)[22..0])
    dec_Xindex_msb <= mux(load_int_stage1, mux(dat_info[16], lit(0, width: 23), _dec_xindex_msb_37), dec_Xindex_msb)
    _mon_dec_xindex_msb_38 = mux(self.X_exp, mux(_dec_xindex_msb_35, lit(0, width: 1), _dec_xindex_msb_36[23]), cat(lit(0, width: 2), dec_Xindex_datin_msb)[23])
    mon_dec_Xindex_msb <= mux(load_int_stage1, mux(dat_info[16], lit(0, width: 1), _mon_dec_xindex_msb_38), mon_dec_Xindex_msb)
    int_X_index_uflow_msb <= mux(load_int_stage1, mux(dat_info[16], lit(0, width: 1), mux(self.X_exp, _dec_xindex_msb_35, lit(0, width: 1))), int_X_index_uflow_msb)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_info_d: 0 } do
    dat_info_d <= mux((load_int_stage1 == lit(1, width: 1)), dat_info, dat_info_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_stage2_pvld: 0 } do
    int_stage2_pvld <= mux(int_stage2_in_vld, lit(1, width: 1), mux(int_stage2_prdy, lit(0, width: 1), int_stage2_pvld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { shift_msb_int8: 0, X_int8_oflow_msb: 0 } do
    _shift_msb_int8_39 = mux(cat(shift_msb_int8_s, shift_msb_int8_f).uge(lit(64, width: 55)), lit(64, width: 10), shift_msb_int8_f[9..0])
    _shift_msb_int8_40 = mux(shift_bits[5], _shift_msb_int8_39, mux(shift_msb_int8_s.uge(lit(64, width: 32)), lit(64, width: 10), shift_msb_int8_s[9..0]))
    shift_msb_int8 <= mux(load_int_stage2, mux(dat_info_index_sub[16], lit(0, width: 10), _shift_msb_int8_40), shift_msb_int8)
    _x_int8_oflow_msb_41 = mux(shift_bits[5], cat(shift_msb_int8_s, shift_msb_int8_f).uge(lit(64, width: 55)), shift_msb_int8_s.uge(lit(64, width: 32)))
    self.X_int8_oflow_msb <= mux(load_int_stage2, mux(dat_info_index_sub[16], lit(0, width: 1), _x_int8_oflow_msb_41), self.X_int8_oflow_msb)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { X_lin_frac_int8_msb: 0 } do
    self.X_lin_frac_int8_msb <= mux(load_int_stage2, mux(shift_bits[5], lit(0, width: 16), shift_msb_int8_f[22..7]), self.X_lin_frac_int8_msb)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_info_shift: 0 } do
    dat_info_shift <= mux((load_int_stage2 == lit(1, width: 1)), dat_info_index_sub, dat_info_shift)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_stage3_pvld: 0 } do
    int_stage3_pvld <= mux(int_stage2_pvld, lit(1, width: 1), mux(int_stage3_prdy, lit(0, width: 1), int_stage3_pvld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { Y_dec_offset_msb: 0, mon_Y_dec_offset_msb: 0, int_Y_input_uflow_msb: 0 } do
    _y_dec_offset_msb_42 = (dec_offset_datin_msb.resize(23, signed: true) - reg2dp_Y_offset[21..0].resize(23, signed: true))
    self.Y_dec_offset_msb <= mux(load_din_intY, mux(self.Y_less_than_win_s, lit(0, width: 22), _y_dec_offset_msb_42[21..0]), self.Y_dec_offset_msb)
    mon_Y_dec_offset_msb <= mux(load_din_intY, mux(self.Y_less_than_win_s, lit(0, width: 1), _y_dec_offset_msb_42[22]), mon_Y_dec_offset_msb)
    int_Y_input_uflow_msb <= mux(load_din_intY, self.Y_less_than_win_s, int_Y_input_uflow_msb)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_Y_stage0_pvld: 0 } do
    int_Y_stage0_pvld <= mux(int_Y_proc_in_vld, lit(1, width: 1), mux(int_Y_stage0_prdy, lit(0, width: 1), int_Y_stage0_pvld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { Y_shift_msb_int8: 0, Y_int8_oflow_msb: 0 } do
    _y_shift_msb_int8_43 = mux(cat(self.Y_shift_msb_int8_s, self.Y_shift_msb_int8_f).uge(lit(0x100, width: 54)), lit(0x100, width: 10), self.Y_shift_msb_int8_f[9..0])
    _y_shift_msb_int8_44 = mux(self.Y_shift_msb_int8_s.uge(lit(0x100, width: 32)), lit(0x100, width: 10), self.Y_shift_msb_int8_s[9..0])
    _y_shift_msb_int8_45 = mux(int_Y_input_uflow_msb, lit(0, width: 10), mux(self.Y_shift_bits[5], _y_shift_msb_int8_43, _y_shift_msb_int8_44))
    self.Y_shift_msb_int8 <= mux(load_int_Y_stage0, _y_shift_msb_int8_45, self.Y_shift_msb_int8)
    _y_int8_oflow_msb_46 = mux(self.Y_shift_bits[5], cat(self.Y_shift_msb_int8_s, self.Y_shift_msb_int8_f).uge(lit(0x100, width: 54)), self.Y_shift_msb_int8_s.uge(lit(0x100, width: 32)))
    self.Y_int8_oflow_msb <= mux(load_int_Y_stage0, mux(int_Y_input_uflow_msb, lit(0, width: 1), _y_int8_oflow_msb_46), self.Y_int8_oflow_msb)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { Y_lin_frac_int8_msb: 0 } do
    self.Y_lin_frac_int8_msb <= mux(load_int_Y_stage0, mux(self.Y_shift_bits[5], lit(0, width: 16), self.Y_shift_msb_int8_f[21..6]), self.Y_lin_frac_int8_msb)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { Y_dat_info_shift: 0 } do
    self.Y_dat_info_shift <= mux(load_int_Y_stage0, int_Y_input_uflow_msb, self.Y_dat_info_shift)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_Y_stage1_pvld: 0 } do
    int_Y_stage1_pvld <= mux(int_Y_stage0_pvld, lit(1, width: 1), mux(int_Y_stage1_prdy, lit(0, width: 1), int_Y_stage1_pvld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { Y_stage2_in_vld: 0 } do
    self.Y_stage2_in_vld <= mux(self.Y_stage1_in_vld, lit(1, width: 1), mux(self.Y_stage2_in_rdy, lit(0, width: 1), self.Y_stage2_in_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { Y_stage3_out_vld: 0 } do
    self.Y_stage3_out_vld <= mux(self.Y_stage2_in_vld, lit(1, width: 1), mux(self.Y_stage3_out_rdy, lit(0, width: 1), self.Y_stage3_out_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { Y_stage2_in_dp: 0 } do
    self.Y_stage2_in_dp <= mux((self.Y_stage1_in_vld & self.Y_stage1_in_rdy), self.Y_stage1_in_pd, self.Y_stage2_in_dp)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { Y_stage3_out_pd: 0 } do
    self.Y_stage3_out_pd <= mux((self.Y_stage2_in_vld & self.Y_stage2_in_rdy), self.Y_stage2_in_dp, self.Y_stage3_out_pd)
  end

  behavior do
    sum2itp_prdy <= (int_Y_datin_prdy & int_X_datin_prdy)
    datin_int8 <= sum2itp_pd
    int_X_proc_in_vld <= (sum2itp_pvld & int_Y_datin_prdy)
    int_Y_proc_in_vld <= (sum2itp_pvld & int_X_datin_prdy)
    reg2dp_X_offset <= cat(reg2dp_lut_le_start_high, reg2dp_lut_le_start_low)
    load_in_intX <= (int_X_proc_in_vld & int_X_datin_prdy)
    dec_offset_datin_msb_f0 <= cat(lit(0, width: 1), datin_int8)
    dec_offset_datin_msb_f1 <= cat(datin_int8[20], datin_int8)
    dec_offset_datin_msb <= mux(sqsum_bypass_enable, dec_offset_datin_msb_f1, dec_offset_datin_msb_f0)
    _less_than_win_s_47 = ((dec_offset_datin_msb < reg2dp_X_offset[21..0]) | (dec_offset_datin_msb == reg2dp_X_offset[21..0]))
    less_than_win_s <= case_expr(cat(dec_offset_datin_msb[21], reg2dp_X_offset[21]), {
      1 => lit(0, width: 1),
      2 => lit(1, width: 1)
    }, default: _less_than_win_s_47, width: 1)
    int_X_datin_prdy <= ((~int_stage0_pvld) | int_stage0_prdy)
    int_stage0_prdy <= ((~int_stage1_pvld) | int_stage1_prdy)
    load_int_stage0 <= (int_stage0_pvld & int_stage0_prdy)
    log2_datin_msb <= dec_offset_msb
    log2_datin_vld <= load_int_stage0
    self.X_exp_frac_msb <= log2_frac_msb[20..5]
    dat_info <= cat(int_X_input_uflow_d, self.X_exp_frac_msb)
    int_stage1_prdy <= ((~int_stage2_pvld) | int_stage2_prdy)
    reg2dp_X_index_offset <= reg2dp_lut_le_index_offset
    load_int_stage1 <= (int_stage1_pvld & int_stage1_prdy)
    int_stage2_in_vld <= int_stage1_pvld
    dec_Xindex_datin_msb <= log2_datout_msb
    dat_info_index_sub <= cat((dat_info_d[16] | int_X_index_uflow_msb), dat_info_d[15..0])
    int_stage2_prdy <= ((~int_stage3_pvld) | int_stage3_prdy)
    load_int_stage2 <= (int_stage2_pvld & int_stage2_prdy)
    shift_bits <= mux(self.X_exp, lit(0, width: 8), reg2dp_lut_le_index_select)
    shift_bits_inv <= (~shift_bits[4..0])
    _shift_bits_int8_abs_48 = mux(shift_bits[5], (shift_bits_inv.resize(32) + lit(1, width: 32)).resize(32), shift_bits[4..0].resize(32))
    shift_bits_int8_abs <= _shift_bits_int8_abs_48.resize(6)
    _shift_msb_int8_f_49 = mux(shift_bits[5], (cat(lit(0, width: 32), dec_Xindex_msb) << shift_bits_int8_abs), (cat(lit(0, width: 9), dec_Xindex_msb, lit(0, width: 23)) >> shift_bits_int8_abs))
    shift_msb_int8_f <= _shift_msb_int8_f_49[22..0]
    shift_msb_int8_s <= _shift_msb_int8_f_49[54..23]
    self.X_oflow_int_msb <= self.X_int8_oflow_msb
    self.X_index_msb <= shift_msb_int8
    self.X_lin_frac_msb <= self.X_lin_frac_int8_msb
    self.X_frac_msb <= mux(self.X_exp, dat_info_shift[15..0], self.X_lin_frac_msb)
    self.X_dat_info <= cat(self.X_oflow_int_msb, dat_info_shift[16], self.X_frac_msb)
    reg2dp_Y_offset <= cat(reg2dp_lut_lo_start_high, reg2dp_lut_lo_start_low)
    load_din_intY <= (int_Y_proc_in_vld & int_Y_datin_prdy)
    _y_less_than_win_s_50 = ((dec_offset_datin_msb < reg2dp_Y_offset[21..0]) | (dec_offset_datin_msb == reg2dp_Y_offset[21..0]))
    self.Y_less_than_win_s <= case_expr(cat(dec_offset_datin_msb[21], reg2dp_Y_offset[21]), {
      1 => lit(0, width: 1),
      2 => lit(1, width: 1)
    }, default: _y_less_than_win_s_50, width: 1)
    int_Y_datin_prdy <= ((~int_Y_stage0_pvld) | int_Y_stage0_prdy)
    int_Y_stage0_prdy <= ((~int_Y_stage1_pvld) | int_Y_stage1_prdy)
    load_int_Y_stage0 <= (int_Y_stage0_pvld & int_Y_stage0_prdy)
    dec_Yindex_msb <= self.Y_dec_offset_msb
    self.Y_shift_bits_inv <= (~self.Y_shift_bits[4..0])
    _y_shift_bits_int8_abs_51 = mux(self.Y_shift_bits[5], (self.Y_shift_bits_inv.resize(32) + lit(1, width: 32)).resize(32), self.Y_shift_bits[4..0].resize(32))
    self.Y_shift_bits_int8_abs <= _y_shift_bits_int8_abs_51.resize(5)
    _y_shift_msb_int8_f_52 = mux(self.Y_shift_bits[5], (cat(lit(0, width: 32), dec_Yindex_msb) << self.Y_shift_bits_int8_abs), (cat(lit(0, width: 10), dec_Yindex_msb, lit(0, width: 22)) >> self.Y_shift_bits_int8_abs))
    self.Y_shift_msb_int8_f <= _y_shift_msb_int8_f_52[21..0]
    self.Y_shift_msb_int8_s <= _y_shift_msb_int8_f_52[53..22]
    self.Y_oflow_int_msb <= self.Y_int8_oflow_msb
    self.Y_index_msb_f <= self.Y_shift_msb_int8
    self.Y_lin_frac_msb <= self.Y_lin_frac_int8_msb
    self.Y_dat_info_f <= cat(self.Y_oflow_int_msb, self.Y_dat_info_shift, self.Y_lin_frac_msb)
    int_Y_stage1_prdy <= self.Y_stage1_in_rdy
    self.Y_stage1_in_pd <= cat(self.Y_dat_info_f, self.Y_index_msb_f)
    self.Y_stage1_in_vld <= int_Y_stage1_pvld
    self.Y_stage1_in_rdy <= (self.Y_stage2_in_rdy | (~self.Y_stage2_in_vld))
    self.Y_stage2_in_rdy <= (self.Y_stage3_out_rdy | (~self.Y_stage3_out_vld))
    self.Y_index_msb <= self.Y_stage3_out_pd[9..0]
    self.Y_dat_info <= self.Y_stage3_out_pd[27..10]
    self.Y_int_stage3_pvld <= self.Y_stage3_out_vld
    self.Y_stage3_out_rdy <= self.Y_int_stage3_prdy
    int_stage3_prdy <= (int_out_rdy & self.Y_int_stage3_pvld)
    self.Y_int_stage3_prdy <= (int_out_rdy & int_stage3_pvld)
    int_out_vld <= (int_stage3_pvld & self.Y_int_stage3_pvld)
    dp2lut_pvld <= int_out_vld
    int_out_rdy <= dp2lut_prdy
    dp2lut_X_pd <= self.X_index_msb
    dp2lut_X_info <= self.X_dat_info
    dp2lut_Y_pd <= self.Y_index_msb
    dp2lut_Y_info <= self.Y_dat_info
  end
end
