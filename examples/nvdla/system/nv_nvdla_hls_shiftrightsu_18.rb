# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/NV_NVDLA_HLS_shiftrightsu.v:2 (fixed configuration)
class NvNvdlaHlsShiftrightsu18 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_HLS_shiftrightsu_18"
  end

  input :data_in, width: 42
  input :shift_num, width: 6
  output :data_out, width: 8

  wire :data_high, width: 42
  wire :data_shift, width: 42
  wire :stick, width: 41
  wire :data_max, width: 8
  wire :data_round, width: 8
  wire :data_sign
  wire :guide
  wire :point5
  wire :mon_round_c
  wire :tru_need_sat

  behavior do
    data_sign <= data_in[41]
    stick <= (cat(data_sign.replicate(42), data_in, lit(0, width: 1).replicate(42)) >> shift_num)[40..0]
    guide <= (cat(data_sign.replicate(42), data_in, lit(0, width: 1).replicate(42)) >> shift_num)[41]
    data_shift <= (cat(data_sign.replicate(42), data_in, lit(0, width: 1).replicate(42)) >> shift_num)[83..42]
    data_high <= (cat(data_sign.replicate(42), data_in, lit(0, width: 1).replicate(42)) >> shift_num)[125..84]
    point5 <= (guide & ((~data_sign) | reduce_or(stick)))
    data_round <= (data_shift[7..0].resize(9) + point5.resize(9)).resize(9)[7..0]
    mon_round_c <= (data_shift[7..0].resize(9) + point5.resize(9)).resize(9)[8]
    _tru_need_sat_1 = ((data_sign & (~reduce_and(data_shift[40..7]))) | ((~data_sign) & reduce_or(data_shift[40..7])))
    tru_need_sat <= (_tru_need_sat_1 | ((~data_sign) & reduce_and(cat(data_shift[6..0], point5))))
    data_max <= mux(data_sign, lit(128, width: 8), lit(127, width: 8))
    data_out <= mux(shift_num.resize(32).uge(lit(42, width: 32)), lit(0, width: 8), mux(tru_need_sat, data_max, data_round))
  end
end
