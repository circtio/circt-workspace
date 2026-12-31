# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/NV_NVDLA_HLS_shiftrightsu.v:2 (fixed configuration)
class NvNvdlaHlsShiftrightsu9 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_HLS_shiftrightsu_9"
  end

  input :data_in, width: 25
  input :shift_num, width: 5
  output :data_out, width: 9

  wire :data_high, width: 25
  wire :data_shift, width: 25
  wire :stick, width: 24
  wire :data_max, width: 9
  wire :data_round, width: 9
  wire :data_sign
  wire :guide
  wire :point5
  wire :mon_round_c
  wire :tru_need_sat

  behavior do
    data_sign <= data_in[24]
    stick <= (cat(data_sign.replicate(25), data_in, lit(0, width: 1).replicate(25)) >> shift_num)[23..0]
    guide <= (cat(data_sign.replicate(25), data_in, lit(0, width: 1).replicate(25)) >> shift_num)[24]
    data_shift <= (cat(data_sign.replicate(25), data_in, lit(0, width: 1).replicate(25)) >> shift_num)[49..25]
    data_high <= (cat(data_sign.replicate(25), data_in, lit(0, width: 1).replicate(25)) >> shift_num)[74..50]
    point5 <= (guide & ((~data_sign) | reduce_or(stick)))
    data_round <= (data_shift[8..0].resize(10) + point5.resize(10)).resize(10)[8..0]
    mon_round_c <= (data_shift[8..0].resize(10) + point5.resize(10)).resize(10)[9]
    _tru_need_sat_1 = ((data_sign & (~reduce_and(data_shift[23..8]))) | ((~data_sign) & reduce_or(data_shift[23..8])))
    tru_need_sat <= (_tru_need_sat_1 | ((~data_sign) & reduce_and(cat(data_shift[7..0], point5))))
    data_max <= mux(data_sign, lit(0x100, width: 9), lit(255, width: 9))
    data_out <= mux(shift_num.resize(32).uge(lit(25, width: 32)), lit(0, width: 9), mux(tru_need_sat, data_max, data_round))
  end
end
