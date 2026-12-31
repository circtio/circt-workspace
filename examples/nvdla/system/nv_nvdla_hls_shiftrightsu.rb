# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/NV_NVDLA_HLS_shiftrightsu.v:2 (fixed configuration)
class NvNvdlaHlsShiftrightsu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_HLS_shiftrightsu"
  end

  input :data_in, width: 34
  input :shift_num, width: 6
  output :data_out, width: 17

  wire :data_high, width: 34
  wire :data_shift, width: 34
  wire :stick, width: 33
  wire :data_max, width: 17
  wire :data_round, width: 17
  wire :data_sign
  wire :guide
  wire :point5
  wire :mon_round_c
  wire :tru_need_sat

  behavior do
    data_sign <= data_in[33]
    stick <= (cat(data_sign.replicate(34), data_in, lit(0, width: 1).replicate(34)) >> shift_num)[32..0]
    guide <= (cat(data_sign.replicate(34), data_in, lit(0, width: 1).replicate(34)) >> shift_num)[33]
    data_shift <= (cat(data_sign.replicate(34), data_in, lit(0, width: 1).replicate(34)) >> shift_num)[67..34]
    data_high <= (cat(data_sign.replicate(34), data_in, lit(0, width: 1).replicate(34)) >> shift_num)[101..68]
    point5 <= (guide & ((~data_sign) | reduce_or(stick)))
    data_round <= (data_shift[16..0].resize(18) + point5.resize(18)).resize(18)[16..0]
    mon_round_c <= (data_shift[16..0].resize(18) + point5.resize(18)).resize(18)[17]
    _tru_need_sat_1 = ((data_sign & (~reduce_and(data_shift[32..16]))) | ((~data_sign) & reduce_or(data_shift[32..16])))
    tru_need_sat <= (_tru_need_sat_1 | ((~data_sign) & reduce_and(cat(data_shift[15..0], point5))))
    data_max <= mux(data_sign, lit(0x10000, width: 17), lit(0xffff, width: 17))
    data_out <= mux(shift_num.resize(32).uge(lit(34, width: 32)), lit(0, width: 17), mux(tru_need_sat, data_max, data_round))
  end
end
