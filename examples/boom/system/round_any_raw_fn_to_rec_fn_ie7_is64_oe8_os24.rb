# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RoundAnyRawFNToRecFN_ie7_is64_oe8_os24.sv:2 (fixed configuration)
class RoundAnyRawFnToRecFnIe7Is64Oe8Os24 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RoundAnyRawFNToRecFN_ie7_is64_oe8_os24"
  end

  input :io_in_isZero
  input :io_in_sign
  input :io_in_sExp, width: 9
  input :io_in_sig, width: 65
  input :io_roundingMode, width: 3
  output :io_out, width: 33
  output :io_exceptionFlags, width: 5

  wire :roundingMode_near_even
  wire :_GEN, width: 2
  wire :roundedSig, width: 26

  behavior do
    roundingMode_near_even <= (io_roundingMode == lit(0, width: 3))
    _GEN <= cat(io_in_sig[39], reduce_or(io_in_sig[38..0]))
    _roundedsig_1 = (((io_roundingMode == lit(2, width: 3)) & io_in_sign) | ((io_roundingMode == lit(3, width: 3)) & (~io_in_sign)))
    _roundedsig_2 = (((roundingMode_near_even | (io_roundingMode == lit(4, width: 3))) & io_in_sig[39]) | (_roundedsig_1 & reduce_or(_GEN)))
    _roundedsig_3 = cat(
      lit(0x1ffffff, width: 25),
      (~((roundingMode_near_even & io_in_sig[39]) & (~reduce_or(io_in_sig[38..0]))))
    )
    _roundedsig_4 = cat(
      lit(0, width: 1), io_in_sig[64..41],
      (io_in_sig[40] | ((io_roundingMode == lit(6, width: 3)) & reduce_or(_GEN)))
    )
    roundedSig <= mux(_roundedsig_2, ((cat(lit(0, width: 1), io_in_sig[64..40]) + lit(1, width: 26)).resize(26) & _roundedsig_3), _roundedsig_4)
    _io_out_5 = ((io_in_sExp + cat(lit(0, width: 7), roundedSig[25..24])).resize(9) + lit(128, width: 9)).resize(9)
    io_out <= cat(
      io_in_sign, (_io_out_5 & (~mux(io_in_isZero, lit(0x1c0, width: 9), lit(0, width: 9)))),
      mux(io_in_isZero, lit(0, width: 23), roundedSig[22..0])
    )
    io_exceptionFlags <= cat(lit(0, width: 4), ((~io_in_isZero) & reduce_or(_GEN)))
  end
end
