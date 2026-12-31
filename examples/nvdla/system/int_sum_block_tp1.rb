# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/int_sum_block_tp1.v:2 (fixed configuration)
class IntSumBlockTp1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "int_sum_block_tp1"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :len5
  input :len7
  input :len9
  input :load_din_2d
  input :load_din_d
  input :reg2dp_normalz_len, width: 2
  input :sq_pd_int8_0, width: 17
  input :sq_pd_int8_1, width: 17
  input :sq_pd_int8_2, width: 17
  input :sq_pd_int8_3, width: 17
  input :sq_pd_int8_4, width: 17
  input :sq_pd_int8_5, width: 17
  input :sq_pd_int8_6, width: 17
  input :sq_pd_int8_7, width: 17
  input :sq_pd_int8_8, width: 17
  output :int8_sum, width: 21

  wire :int8_sum3, width: 19
  wire :int8_sum5, width: 20
  wire :int8_sum7, width: 20
  wire :int8_sum9, width: 21
  wire :int8_sum_0_8, width: 18
  wire :int8_sum_1_7, width: 18
  wire :int8_sum_2_6, width: 18
  wire :int8_sum_3_5, width: 18
  wire :sq_pd_int8_4_d, width: 17
  wire :sq0, width: 17
  wire :sq1, width: 17
  wire :sq2, width: 17
  wire :sq3, width: 17
  wire :sq5, width: 17
  wire :sq6, width: 17
  wire :sq7, width: 17
  wire :sq8, width: 17

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int8_sum_3_5: 0 } do
    int8_sum_3_5 <= mux(load_din_d, (sq3.resize(18) + sq5.resize(18)).resize(18), int8_sum_3_5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int8_sum_2_6: 0 } do
    int8_sum_2_6 <= mux((load_din_d & ((len5 | len7) | len9)), (sq2.resize(18) + sq6.resize(18)).resize(18), int8_sum_2_6)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int8_sum_1_7: 0 } do
    int8_sum_1_7 <= mux((load_din_d & (len7 | len9)), (sq1.resize(18) + sq7.resize(18)).resize(18), int8_sum_1_7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int8_sum_0_8: 0 } do
    int8_sum_0_8 <= mux((load_din_d & len9), (sq0.resize(18) + sq8.resize(18)).resize(18), int8_sum_0_8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sq_pd_int8_4_d: 0 } do
    sq_pd_int8_4_d <= mux(load_din_d, sq_pd_int8_4, sq_pd_int8_4_d)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int8_sum3: 0 } do
    int8_sum3 <= mux(load_din_2d, (int8_sum_3_5.resize(19) + cat(lit(0, width: 1), sq_pd_int8_4_d).resize(19)).resize(19), int8_sum3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int8_sum5: 0 } do
    _int8_sum5_1 = ((int8_sum_3_5.resize(20) + cat(lit(0, width: 1), sq_pd_int8_4_d).resize(20)).resize(20) + cat(lit(0, width: 1), int8_sum_2_6).resize(20)).resize(20)
    int8_sum5 <= mux((load_din_2d & ((len5 | len7) | len9)), _int8_sum5_1, int8_sum5)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int8_sum7: 0 } do
    _int8_sum7_2 = ((int8_sum_3_5.resize(20) + cat(lit(0, width: 1), sq_pd_int8_4_d).resize(20)).resize(20) + (int8_sum_2_6.resize(20) + int8_sum_1_7.resize(20)).resize(20)).resize(20)
    int8_sum7 <= mux((load_din_2d & (len7 | len9)), _int8_sum7_2, int8_sum7)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int8_sum9: 0 } do
    _int8_sum9_3 = ((int8_sum_3_5.resize(21) + cat(lit(0, width: 1), sq_pd_int8_4_d).resize(21)).resize(21) + (int8_sum_2_6.resize(21) + int8_sum_1_7.resize(21)).resize(21)).resize(21)
    int8_sum9 <= mux((load_din_2d & len9), (_int8_sum9_3 + cat(lit(0, width: 2), int8_sum_0_8).resize(21)).resize(21), int8_sum9)
  end

  behavior do
    sq3 <= sq_pd_int8_3
    sq5 <= sq_pd_int8_5
    sq2 <= sq_pd_int8_2
    sq6 <= sq_pd_int8_6
    sq1 <= sq_pd_int8_1
    sq7 <= sq_pd_int8_7
    sq0 <= sq_pd_int8_0
    sq8 <= sq_pd_int8_8
    int8_sum <= case_expr(reg2dp_normalz_len, {
      0 => cat(lit(0, width: 2), int8_sum3),
      1 => cat(lit(0, width: 1), int8_sum5),
      2 => cat(lit(0, width: 1), int8_sum7)
    }, default: int8_sum9, width: 21)
  end
end
