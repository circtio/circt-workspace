# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/NV_NVDLA_HLS_shiftleftsu.v:2 (fixed configuration)
class NvNvdlaHlsShiftleftsu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_HLS_shiftleftsu"
  end

  input :data_in, width: 16
  input :shift_num, width: 6
  output :data_out, width: 32

  wire :data_high, width: 47
  wire :data_shift, width: 32
  wire :data_max, width: 32
  wire :data_sign
  wire :left_shift_sat

  behavior do
    data_sign <= data_in[15]
    data_shift <= (cat(data_sign.replicate(63), data_in) << shift_num)[31..0]
    data_high <= (cat(data_sign.replicate(63), data_in) << shift_num)[78..32]
    left_shift_sat <= (cat(data_high, data_shift[31]) != data_sign.replicate(48))
    data_max <= mux(data_sign, lit(0x80000000, width: 32), lit(0x7fffffff, width: 32))
    data_out <= mux(left_shift_sat, data_max, data_shift)
  end
end
