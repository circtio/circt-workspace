# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_INTP_unit.v:2 (fixed configuration)
class NvNvdlaCdpDpIntpUnit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_INTP_unit"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :interp_in0_pd, width: 39
  input :interp_in1_pd, width: 38
  input :interp_in_pd, width: 17
  input :interp_in_scale, width: 17
  input :interp_in_shift, width: 6
  input :interp_in_vld
  input :interp_out_rdy
  output :interp_in_rdy
  output :interp_out_pd, width: 17
  output :interp_out_vld

  wire :int_add, width: 89
  wire :int_mul, width: 57
  wire :int_mul_for_Rshift, width: 58
  wire :int_sub, width: 40
  wire :int_vld_d0
  wire :int_vld_d1
  wire :int_vld_d2
  wire :interp_in0_pd_d0, width: 17
  wire :interp_in0_pd_d1, width: 17
  wire :interp_in_offset_d0, width: 17
  wire :interp_in_shift_d0, width: 6
  wire :interp_in_shift_d1, width: 6
  wire :int_in_load
  wire :int_in_load_d0
  wire :int_in_load_d1
  wire :int_in_rdy
  wire :int_in_vld
  wire :int_interp_out_pd, width: 16
  wire :int_mul_rs, width: 88
  wire :int_mul_shift_frac, width: 32
  wire :int_mul_shift_int, width: 88
  wire :int_rdy_d0
  wire :int_rdy_d1
  wire :int_rdy_d2
  wire :interp_in_shift_abs, width: 6
  wire :intp_in_shift_inv, width: 5
  wire :intp_in_shift_inv_inc, width: 6

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_sub: 0, interp_in0_pd_d0: 0, interp_in_offset_d0: 0, interp_in_shift_d0: 0 } do
    _int_sub_1 = (cat(interp_in1_pd[37], interp_in1_pd).resize(40, signed: true) - interp_in0_pd.resize(40, signed: true))
    int_sub <= mux(int_in_load, _int_sub_1, int_sub)
    interp_in0_pd_d0 <= mux(int_in_load, interp_in_pd, interp_in0_pd_d0)
    interp_in_offset_d0 <= mux(int_in_load, interp_in_scale, interp_in_offset_d0)
    interp_in_shift_d0 <= mux(int_in_load, interp_in_shift, interp_in_shift_d0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_vld_d0: 0 } do
    int_vld_d0 <= mux(int_in_vld, lit(1, width: 1), mux(int_rdy_d0, lit(0, width: 1), int_vld_d0))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_mul: 0, interp_in0_pd_d1: 0, interp_in_shift_d1: 0 } do
    int_mul <= mux(int_in_load_d0, (int_sub.resize(57, signed: true) * interp_in_offset_d0.resize(57, signed: true)).resize(57), int_mul)
    interp_in0_pd_d1 <= mux(int_in_load_d0, interp_in0_pd_d0, interp_in0_pd_d1)
    interp_in_shift_d1 <= mux(int_in_load_d0, interp_in_shift_d0, interp_in_shift_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_vld_d1: 0 } do
    int_vld_d1 <= mux(int_vld_d0, lit(1, width: 1), mux(int_rdy_d1, lit(0, width: 1), int_vld_d1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_add: 0 } do
    _int_add_2 = (int_mul_rs.resize(89, signed: true) + cat(interp_in0_pd_d1[16].replicate(71), interp_in0_pd_d1).resize(89, signed: true)).resize(89)
    int_add <= mux(int_in_load_d1, _int_add_2, int_add)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int_vld_d2: 0 } do
    int_vld_d2 <= mux(int_vld_d1, lit(1, width: 1), mux(int_rdy_d2, lit(0, width: 1), int_vld_d2))
  end

  behavior do
    interp_in_rdy <= int_in_rdy
    int_in_vld <= interp_in_vld
    int_in_rdy <= ((~int_vld_d0) | int_rdy_d0)
    int_in_load <= (int_in_vld & int_in_rdy)
    int_rdy_d0 <= ((~int_vld_d1) | int_rdy_d1)
    int_in_load_d0 <= (int_vld_d0 & int_rdy_d0)
    intp_in_shift_inv <= (~interp_in_shift_d1[4..0])
    intp_in_shift_inv_inc <= (intp_in_shift_inv.resize(6) + lit(1, width: 6)).resize(6)
    interp_in_shift_abs <= mux(interp_in_shift_d1[5], intp_in_shift_inv_inc, interp_in_shift_d1)
    _int_mul_shift_frac_3 = mux(interp_in_shift_d1[5], (cat(cat(int_mul[56].replicate(31), int_mul), lit(0, width: 32)) << interp_in_shift_abs), (cat(cat(int_mul[56].replicate(31), int_mul), lit(0, width: 32)) >> interp_in_shift_abs))
    int_mul_shift_frac <= _int_mul_shift_frac_3[31..0]
    int_mul_shift_int <= _int_mul_shift_frac_3[119..32]
    _int_mul_for_rshift_4 = mux((~reduce_or(int_mul_shift_frac[30..0])), cat(int_mul_shift_int[56], int_mul_shift_int[56..0]), (int_mul_shift_int[56..0].resize(58, signed: true) + lit(1, width: 58)).resize(58))
    _int_mul_for_rshift_5 = mux(int_mul_shift_frac[31], _int_mul_for_rshift_4, cat(int_mul_shift_int[56], int_mul_shift_int[56..0]))
    _int_mul_for_rshift_6 = (int_mul_shift_int[56..0].resize(58, signed: true) + cat(lit(0, width: 56), int_mul_shift_frac[31]).resize(58, signed: true)).resize(58)
    int_mul_for_Rshift <= mux(int_mul_shift_int[56], _int_mul_for_rshift_5, _int_mul_for_rshift_6)
    int_mul_rs <= mux(interp_in_shift_d1[5], int_mul_shift_int, cat(int_mul_for_Rshift[57].replicate(30), int_mul_for_Rshift))
    int_rdy_d1 <= ((~int_vld_d2) | int_rdy_d2)
    int_in_load_d1 <= (int_vld_d1 & int_rdy_d1)
    int_interp_out_pd <= mux(int_add[88], mux(reduce_and(int_add[88..15]), cat(int_add[88], int_add[14..0]), lit(0x8000, width: 16)), mux(reduce_or(int_add[88..15]), lit(0x7fff, width: 16), int_add[15..0]))
    int_rdy_d2 <= interp_out_rdy
    interp_out_vld <= int_vld_d2
    interp_out_pd <= cat(int_interp_out_pd[15], int_interp_out_pd)
  end
end
