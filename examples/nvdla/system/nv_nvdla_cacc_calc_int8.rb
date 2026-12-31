# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cacc/NV_NVDLA_CACC_CALC_int8.v:2 (fixed configuration)
class NvNvdlaCaccCalcInt8 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CACC_CALC_int8"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cfg_truncate, width: 5
  input :in_data, width: 22
  input :in_op, width: 34
  input :in_op_valid
  input :in_sel
  input :in_valid
  output :out_final_data, width: 32
  output :out_final_sat
  output :out_final_valid
  output :out_partial_data, width: 34
  output :out_partial_valid

  wire :i_sat_bits, width: 33
  wire :i_sat_sel
  wire :i_sat_vld
  wire :i_sum_pd, width: 35
  wire :di_pd, width: 22
  wire :i_final_result, width: 32
  wire :i_final_vld
  wire :i_guide
  wire :i_partial_result, width: 34
  wire :i_partial_vld
  wire :i_point5
  wire :i_pos_pd, width: 32
  wire :i_pre_sft_pd, width: 34
  wire :i_sat_pd, width: 34
  wire :i_sat_sign
  wire :i_sel
  wire :i_sft_max, width: 32
  wire :i_sft_need_sat
  wire :i_sft_pd, width: 34
  wire :i_stick, width: 15
  wire :i_sum_msb
  wire :i_sum_pd_nxt, width: 35
  wire :i_sum_sign
  wire :i_tru_pd, width: 32
  wire :i_vld
  wire :in_mask_op, width: 34
  wire :mon_pos_pd_c
  wire :oi_pd, width: 34

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { i_sat_vld: 0 } do
    i_sat_vld <= i_vld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { i_sat_sel: 0 } do
    i_sat_sel <= case_expr(i_vld, {
      1 => i_sel,
      0 => i_sat_sel
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk do
    i_sum_pd <= case_expr(i_vld, {
      1 => i_sum_pd_nxt,
      0 => i_sum_pd
    }, default: lit(0, width: 35), width: 35)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_partial_valid: 0 } do
    out_partial_valid <= i_partial_vld
  end

  sequential clock: :nvdla_core_clk do
    out_partial_data <= case_expr(i_partial_vld, {
      1 => i_partial_result,
      0 => out_partial_data
    }, default: lit(0, width: 34), width: 34)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_final_valid: 0 } do
    out_final_valid <= i_final_vld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { out_final_sat: 0 } do
    out_final_sat <= (i_final_vld & i_sft_need_sat)
  end

  sequential clock: :nvdla_core_clk do
    out_final_data <= case_expr(i_final_vld, {
      1 => i_final_result,
      0 => out_final_data
    }, default: lit(0, width: 32), width: 32)
  end

  behavior do
    i_sel <= in_sel
    i_vld <= in_valid
    in_mask_op <= mux(in_op_valid, in_op, lit(0, width: 34))
    di_pd <= in_data
    oi_pd <= in_mask_op
    i_sum_pd_nxt <= (di_pd.resize(35, signed: true) + oi_pd.resize(35, signed: true)).resize(35)
    i_sum_sign <= i_sum_pd[34]
    i_sum_msb <= i_sum_pd[33]
    i_sat_sign <= i_sum_sign
    i_sat_bits <= mux((i_sum_sign ^ i_sum_msb), (~i_sum_sign).replicate(33), i_sum_pd[32..0])
    i_sat_pd <= cat(i_sat_sign, i_sat_bits)
    i_partial_result <= i_sat_pd
    i_pre_sft_pd <= mux(i_sat_sel, i_sat_pd, lit(0, width: 34))
    i_stick <= cat(i_pre_sft_pd, lit(0, width: 16)).shrs(cfg_truncate)[14..0]
    i_guide <= cat(i_pre_sft_pd, lit(0, width: 16)).shrs(cfg_truncate)[15]
    i_sft_pd <= cat(i_pre_sft_pd, lit(0, width: 16)).shrs(cfg_truncate)[49..16]
    _i_sft_need_sat_1 = ((i_sat_sign & (~reduce_and(i_sft_pd[32..31]))) | ((~i_sat_sign) & reduce_or(i_sft_pd[32..31])))
    i_sft_need_sat <= (_i_sft_need_sat_1 | ((~i_sat_sign) & reduce_and(cat(i_sft_pd[30..0], i_point5))))
    i_sft_max <= mux(i_sat_sign, lit(0x80000000, width: 32), lit(0x7fffffff, width: 32))
    i_point5 <= ((i_sat_sel & i_guide) & ((~i_sat_sign) | reduce_or(i_stick)))
    i_pos_pd <= (i_sft_pd[31..0].resize(33) + i_point5.resize(33)).resize(33)[31..0]
    mon_pos_pd_c <= (i_sft_pd[31..0].resize(33) + i_point5.resize(33)).resize(33)[32]
    i_tru_pd <= i_pos_pd
    i_final_result <= mux(i_sft_need_sat, i_sft_max, i_tru_pd)
    i_partial_vld <= (i_sat_vld & (~i_sat_sel))
    i_final_vld <= (i_sat_vld & i_sat_sel)
  end
end
