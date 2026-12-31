# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/NV_NVDLA_HLS_shiftrightsatsu.v:2 (fixed configuration)
class NvNvdlaHlsShiftrightsatsu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_HLS_shiftrightsatsu"
  end

  input :data_in, width: 49
  input :shift_num, width: 6
  output :data_out, width: 17
  output :sat_out

  wire :data_high, width: 49
  wire :data_shift, width: 49
  wire :stick, width: 48
  wire :data_max, width: 17
  wire :data_round, width: 17
  wire :data_sign
  wire :guide
  wire :point5
  wire :mon_round_c
  wire :tru_need_sat

  behavior do
    data_sign <= data_in[48]
    stick <= (cat(data_sign.replicate(49), data_in, lit(0, width: 1).replicate(49)) >> shift_num)[47..0]
    guide <= (cat(data_sign.replicate(49), data_in, lit(0, width: 1).replicate(49)) >> shift_num)[48]
    data_shift <= (cat(data_sign.replicate(49), data_in, lit(0, width: 1).replicate(49)) >> shift_num)[97..49]
    data_high <= (cat(data_sign.replicate(49), data_in, lit(0, width: 1).replicate(49)) >> shift_num)[146..98]
    point5 <= (guide & ((~data_sign) | reduce_or(stick)))
    data_round <= (data_shift[16..0].resize(18) + point5.resize(18)).resize(18)[16..0]
    mon_round_c <= (data_shift[16..0].resize(18) + point5.resize(18)).resize(18)[17]
    _tru_need_sat_1 = ((data_sign & (~reduce_and(data_shift[47..16]))) | ((~data_sign) & reduce_or(data_shift[47..16])))
    tru_need_sat <= (_tru_need_sat_1 | ((~data_sign) & reduce_and(cat(data_shift[15..0], point5))))
    data_max <= mux(data_sign, lit(0x10000, width: 17), lit(0xffff, width: 17))
    data_out <= mux(shift_num.resize(32).uge(lit(49, width: 32)), lit(0, width: 17), mux(tru_need_sat, data_max, data_round))
    sat_out <= mux(shift_num.resize(32).uge(lit(49, width: 32)), lit(0, width: 1), tru_need_sat)
  end
end
