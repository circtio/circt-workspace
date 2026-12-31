# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RoundAnyRawFNToRecFN_ie8_is24_oe11_os53.sv:2 (fixed configuration)
class RoundAnyRawFnToRecFnIe8Is24Oe11Os53 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RoundAnyRawFNToRecFN_ie8_is24_oe11_os53"
  end

  input :io_invalidExc
  input :io_in_isNaN
  input :io_in_isInf
  input :io_in_isZero
  input :io_in_sign
  input :io_in_sExp, width: 10
  input :io_in_sig, width: 25
  output :io_out, width: 65

  wire :isNaNOut

  behavior do
    isNaNOut <= (io_invalidExc | io_in_isNaN)
    _io_out_1 = ((cat(io_in_sExp[9].replicate(2), io_in_sExp) + lit(0x700, width: 12)).resize(12) & (~mux(io_in_isZero, lit(0xe00, width: 12), lit(0, width: 12))))
    _io_out_2 = ((_io_out_1 & cat(lit(3, width: 2), (~io_in_isInf), lit(0x1ff, width: 9))) | mux(io_in_isInf, lit(0xc00, width: 12), lit(0, width: 12)))
    _io_out_3 = mux((isNaNOut | io_in_isZero), cat(isNaNOut, lit(0, width: 51)), cat(io_in_sig[22..0], lit(0, width: 29)))
    io_out <= cat(
      ((~isNaNOut) & io_in_sign),
      (_io_out_2 | mux(isNaNOut, lit(0xe00, width: 12), lit(0, width: 12))), _io_out_3
    )
  end
end
