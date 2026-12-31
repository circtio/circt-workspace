# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csc/NV_NVDLA_CSC_WL_dec.v:15 (fixed configuration)
class NvNvdlaCscWlDec < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CSC_WL_dec"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :input_data, width: 64
  input :input_mask, width: 8
  input :input_mask_en, width: 10
  input :input_pipe_valid
  input :input_sel, width: 8
  input :is_fp16
  input :is_int8
  output :output_data0, width: 8
  output :output_data1, width: 8
  output :output_data2, width: 8
  output :output_data3, width: 8
  output :output_data4, width: 8
  output :output_data5, width: 8
  output :output_data6, width: 8
  output :output_data7, width: 8
  output :output_mask, width: 8
  output :output_pvld
  output :output_sel, width: 8

  wire :input_mask_gated, width: 8
  wire :data_d1, width: 64
  wire :mask_d1, width: 8
  wire :mask_d2_int8_w, width: 8
  wire :mask_d2_w, width: 8
  wire :mask_d3, width: 8
  wire :sel_d1, width: 8
  wire :sel_d2, width: 8
  wire :sel_d3, width: 8
  wire :valid_d1
  wire :valid_d2
  wire :valid_d3
  wire :vec_data_00, width: 8
  wire :vec_data_00_d2, width: 8
  wire :vec_data_00_d3, width: 8
  wire :vec_data_01, width: 8
  wire :vec_data_01_d2, width: 8
  wire :vec_data_01_d3, width: 8
  wire :vec_data_02, width: 8
  wire :vec_data_02_d2, width: 8
  wire :vec_data_02_d3, width: 8
  wire :vec_data_03, width: 8
  wire :vec_data_03_d2, width: 8
  wire :vec_data_03_d3, width: 8
  wire :vec_data_04, width: 8
  wire :vec_data_04_d2, width: 8
  wire :vec_data_04_d3, width: 8
  wire :vec_data_05, width: 8
  wire :vec_data_05_d2, width: 8
  wire :vec_data_05_d3, width: 8
  wire :vec_data_06, width: 8
  wire :vec_data_06_d2, width: 8
  wire :vec_data_06_d3, width: 8
  wire :vec_data_07, width: 8
  wire :vec_data_07_d2, width: 8
  wire :vec_data_07_d3, width: 8
  wire :vec_sum_00
  wire :vec_sum_00_d1
  wire :vec_sum_01, width: 2
  wire :vec_sum_01_d1, width: 2
  wire :vec_sum_02, width: 2
  wire :vec_sum_02_d1, width: 2
  wire :vec_sum_03, width: 3
  wire :vec_sum_03_d1, width: 3
  wire :vec_sum_04, width: 3
  wire :vec_sum_04_d1, width: 3
  wire :vec_sum_05, width: 3
  wire :vec_sum_05_d1, width: 3
  wire :vec_sum_06, width: 3
  wire :vec_sum_06_d1, width: 3
  wire :vec_sum_07, width: 4
  wire :vec_sum_07_d1, width: 4
  wire :mask_d2_int8_w_0_0
  wire :mask_d2_int8_w_1_1
  wire :mask_d2_int8_w_2_2
  wire :mask_d2_int8_w_3_3
  wire :mask_d2_int8_w_4_4
  wire :mask_d2_int8_w_5_5
  wire :mask_d2_int8_w_6_6
  wire :mask_d2_int8_w_7_7

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { valid_d1: 0 } do
    valid_d1 <= input_pipe_valid
  end

  sequential clock: :nvdla_core_clk do
    data_d1 <= case_expr(input_pipe_valid, {
      1 => input_data,
      0 => data_d1
    }, default: lit(0, width: 64), width: 64)
  end

  sequential clock: :nvdla_core_clk do
    mask_d1 <= case_expr(input_pipe_valid, {
      1 => input_mask,
      0 => mask_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sel_d1: 0 } do
    sel_d1 <= case_expr(input_pipe_valid, {
      1 => input_sel,
      0 => sel_d1
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_sum_00_d1: 0 } do
    vec_sum_00_d1 <= case_expr((input_pipe_valid & input_mask_en[0]), {
      1 => vec_sum_00,
      0 => vec_sum_00_d1
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_sum_01_d1: 0 } do
    vec_sum_01_d1 <= case_expr((input_pipe_valid & input_mask_en[0]), {
      1 => vec_sum_01,
      0 => vec_sum_01_d1
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_sum_02_d1: 0 } do
    vec_sum_02_d1 <= case_expr((input_pipe_valid & input_mask_en[0]), {
      1 => vec_sum_02,
      0 => vec_sum_02_d1
    }, default: lit(0, width: 2), width: 2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_sum_03_d1: 0 } do
    vec_sum_03_d1 <= case_expr((input_pipe_valid & input_mask_en[0]), {
      1 => vec_sum_03,
      0 => vec_sum_03_d1
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_sum_04_d1: 0 } do
    vec_sum_04_d1 <= case_expr((input_pipe_valid & input_mask_en[0]), {
      1 => vec_sum_04,
      0 => vec_sum_04_d1
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_sum_05_d1: 0 } do
    vec_sum_05_d1 <= case_expr((input_pipe_valid & input_mask_en[0]), {
      1 => vec_sum_05,
      0 => vec_sum_05_d1
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_sum_06_d1: 0 } do
    vec_sum_06_d1 <= case_expr((input_pipe_valid & input_mask_en[0]), {
      1 => vec_sum_06,
      0 => vec_sum_06_d1
    }, default: lit(0, width: 3), width: 3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_sum_07_d1: 0 } do
    vec_sum_07_d1 <= case_expr((input_pipe_valid & input_mask_en[0]), {
      1 => vec_sum_07,
      0 => vec_sum_07_d1
    }, default: lit(0, width: 4), width: 4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { valid_d2: 0 } do
    valid_d2 <= valid_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sel_d2: 0 } do
    sel_d2 <= case_expr(valid_d1, {
      1 => sel_d1,
      0 => sel_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    vec_data_00_d2 <= case_expr(valid_d1, {
      1 => (vec_data_00 & mask_d1[0].replicate(8)),
      0 => vec_data_00_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    vec_data_01_d2 <= case_expr(valid_d1, {
      1 => (vec_data_01 & mask_d1[1].replicate(8)),
      0 => vec_data_01_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    vec_data_02_d2 <= case_expr(valid_d1, {
      1 => (vec_data_02 & mask_d1[2].replicate(8)),
      0 => vec_data_02_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    vec_data_03_d2 <= case_expr(valid_d1, {
      1 => (vec_data_03 & mask_d1[3].replicate(8)),
      0 => vec_data_03_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    vec_data_04_d2 <= case_expr(valid_d1, {
      1 => (vec_data_04 & mask_d1[4].replicate(8)),
      0 => vec_data_04_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    vec_data_05_d2 <= case_expr(valid_d1, {
      1 => (vec_data_05 & mask_d1[5].replicate(8)),
      0 => vec_data_05_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    vec_data_06_d2 <= case_expr(valid_d1, {
      1 => (vec_data_06 & mask_d1[6].replicate(8)),
      0 => vec_data_06_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk do
    vec_data_07_d2 <= case_expr(valid_d1, {
      1 => (vec_data_07 & mask_d1[7].replicate(8)),
      0 => vec_data_07_d2
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { valid_d3: 0 } do
    valid_d3 <= valid_d2
  end

  sequential clock: :nvdla_core_clk do
    mask_d3 <= case_expr(valid_d2, {
      1 => mask_d2_w,
      0 => mask_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sel_d3: 0 } do
    sel_d3 <= case_expr(valid_d2, {
      1 => sel_d2,
      0 => sel_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_data_00_d3: 0 } do
    vec_data_00_d3 <= case_expr(valid_d2, {
      1 => vec_data_00_d2,
      0 => vec_data_00_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_data_01_d3: 0 } do
    vec_data_01_d3 <= case_expr(valid_d2, {
      1 => vec_data_01_d2,
      0 => vec_data_01_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_data_02_d3: 0 } do
    vec_data_02_d3 <= case_expr(valid_d2, {
      1 => vec_data_02_d2,
      0 => vec_data_02_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_data_03_d3: 0 } do
    vec_data_03_d3 <= case_expr(valid_d2, {
      1 => vec_data_03_d2,
      0 => vec_data_03_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_data_04_d3: 0 } do
    vec_data_04_d3 <= case_expr(valid_d2, {
      1 => vec_data_04_d2,
      0 => vec_data_04_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_data_05_d3: 0 } do
    vec_data_05_d3 <= case_expr(valid_d2, {
      1 => vec_data_05_d2,
      0 => vec_data_05_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_data_06_d3: 0 } do
    vec_data_06_d3 <= case_expr(valid_d2, {
      1 => vec_data_06_d2,
      0 => vec_data_06_d3
    }, default: lit(0, width: 8), width: 8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { vec_data_07_d3: 0 } do
    vec_data_07_d3 <= case_expr(valid_d2, {
      1 => vec_data_07_d2,
      0 => vec_data_07_d3
    }, default: lit(0, width: 8), width: 8)
  end

  behavior do
    input_mask_gated <= mux((~input_mask_en[8]), lit(0, width: 8), input_mask)
    vec_sum_00 <= input_mask_gated[0]
    vec_sum_01 <= (input_mask_gated[0].resize(2) + input_mask_gated[1].resize(2)).resize(2)
    vec_sum_02 <= ((input_mask_gated[0].resize(2) + input_mask_gated[1].resize(2)).resize(2) + input_mask_gated[2].resize(2)).resize(2)
    _vec_sum_03_1 = ((input_mask_gated[0].resize(3) + input_mask_gated[1].resize(3)).resize(3) + input_mask_gated[2].resize(3)).resize(3)
    vec_sum_03 <= (_vec_sum_03_1 + input_mask_gated[3].resize(3)).resize(3)
    vec_sum_04 <= ((_vec_sum_03_1 + input_mask_gated[3].resize(3)).resize(3) + input_mask_gated[4].resize(3)).resize(3)
    _vec_sum_05_2 = ((_vec_sum_03_1 + input_mask_gated[3].resize(3)).resize(3) + input_mask_gated[4].resize(3)).resize(3)
    vec_sum_05 <= (_vec_sum_05_2 + input_mask_gated[5].resize(3)).resize(3)
    vec_sum_06 <= ((_vec_sum_05_2 + input_mask_gated[5].resize(3)).resize(3) + input_mask_gated[6].resize(3)).resize(3)
    _vec_sum_07_3 = ((input_mask_gated[0].resize(4) + input_mask_gated[1].resize(4)).resize(4) + input_mask_gated[2].resize(4)).resize(4)
    _vec_sum_07_4 = ((_vec_sum_07_3 + input_mask_gated[3].resize(4)).resize(4) + input_mask_gated[4].resize(4)).resize(4)
    _vec_sum_07_5 = ((_vec_sum_07_4 + input_mask_gated[5].resize(4)).resize(4) + input_mask_gated[6].resize(4)).resize(4)
    vec_sum_07 <= (_vec_sum_07_5 + input_mask_gated[7].resize(4)).resize(4)
    vec_data_00 <= mux((vec_sum_00_d1 == lit(1, width: 1)), data_d1[7..0], lit(0, width: 8))
    vec_data_01 <= case_expr(vec_sum_01_d1, {
      1 => data_d1[7..0],
      2 => data_d1[15..8]
    }, default: lit(0, width: 8), width: 8)
    vec_data_02 <= case_expr(vec_sum_02_d1, {
      1 => data_d1[7..0],
      2 => data_d1[15..8],
      3 => data_d1[23..16]
    }, default: lit(0, width: 8), width: 8)
    vec_data_03 <= case_expr(vec_sum_03_d1, {
      1 => data_d1[7..0],
      2 => data_d1[15..8],
      3 => data_d1[23..16],
      4 => data_d1[31..24]
    }, default: lit(0, width: 8), width: 8)
    vec_data_04 <= case_expr(vec_sum_04_d1, {
      1 => data_d1[7..0],
      2 => data_d1[15..8],
      3 => data_d1[23..16],
      4 => data_d1[31..24],
      5 => data_d1[39..32]
    }, default: lit(0, width: 8), width: 8)
    vec_data_05 <= case_expr(vec_sum_05_d1, {
      1 => data_d1[7..0],
      2 => data_d1[15..8],
      3 => data_d1[23..16],
      4 => data_d1[31..24],
      5 => data_d1[39..32],
      6 => data_d1[47..40]
    }, default: lit(0, width: 8), width: 8)
    vec_data_06 <= case_expr(vec_sum_06_d1, {
      1 => data_d1[7..0],
      2 => data_d1[15..8],
      3 => data_d1[23..16],
      4 => data_d1[31..24],
      5 => data_d1[39..32],
      6 => data_d1[47..40],
      7 => data_d1[55..48]
    }, default: lit(0, width: 8), width: 8)
    vec_data_07 <= case_expr(vec_sum_07_d1, {
      1 => data_d1[7..0],
      2 => data_d1[15..8],
      3 => data_d1[23..16],
      4 => data_d1[31..24],
      5 => data_d1[39..32],
      6 => data_d1[47..40],
      7 => data_d1[55..48],
      8 => data_d1[63..56]
    }, default: lit(0, width: 8), width: 8)
    mask_d2_w <= mask_d2_int8_w
    output_pvld <= valid_d3
    output_mask <= mask_d3
    output_sel <= sel_d3
    output_data0 <= vec_data_00_d3
    output_data1 <= vec_data_01_d3
    output_data2 <= vec_data_02_d3
    output_data3 <= vec_data_03_d3
    output_data4 <= vec_data_04_d3
    output_data5 <= vec_data_05_d3
    output_data6 <= vec_data_06_d3
    output_data7 <= vec_data_07_d3
    mask_d2_int8_w_0_0 <= reduce_or(vec_data_00_d2)
    mask_d2_int8_w_1_1 <= reduce_or(vec_data_01_d2)
    mask_d2_int8_w_2_2 <= reduce_or(vec_data_02_d2)
    mask_d2_int8_w_3_3 <= reduce_or(vec_data_03_d2)
    mask_d2_int8_w_4_4 <= reduce_or(vec_data_04_d2)
    mask_d2_int8_w_5_5 <= reduce_or(vec_data_05_d2)
    mask_d2_int8_w_6_6 <= reduce_or(vec_data_06_d2)
    mask_d2_int8_w_7_7 <= reduce_or(vec_data_07_d2)
    mask_d2_int8_w <= cat(
      mask_d2_int8_w_7_7, mask_d2_int8_w_6_6, mask_d2_int8_w_5_5, mask_d2_int8_w_4_4,
      mask_d2_int8_w_3_3, mask_d2_int8_w_2_2, mask_d2_int8_w_1_1, mask_d2_int8_w_0_0
    )
  end
end
