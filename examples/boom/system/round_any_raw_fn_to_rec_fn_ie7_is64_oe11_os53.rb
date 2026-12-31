# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RoundAnyRawFNToRecFN_ie7_is64_oe11_os53.sv:2 (fixed configuration)
class RoundAnyRawFnToRecFnIe7Is64Oe11Os53 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RoundAnyRawFNToRecFN_ie7_is64_oe11_os53"
  end

  input :io_in_isZero
  input :io_in_sign
  input :io_in_sExp, width: 9
  input :io_in_sig, width: 65
  input :io_roundingMode, width: 3
  output :io_out, width: 65
  output :io_exceptionFlags, width: 5

  wire :roundingMode_near_even
  wire :_GEN, width: 2
  wire :roundedSig, width: 55

  behavior do
    roundingMode_near_even <= (io_roundingMode == lit(0, width: 3))
    _GEN <= cat(io_in_sig[10], reduce_or(io_in_sig[9..0]))
    _roundedsig_1 = (((io_roundingMode == lit(2, width: 3)) & io_in_sign) | ((io_roundingMode == lit(3, width: 3)) & (~io_in_sign)))
    _roundedsig_2 = (((roundingMode_near_even | (io_roundingMode == lit(4, width: 3))) & io_in_sig[10]) | (_roundedsig_1 & reduce_or(_GEN)))
    _roundedsig_3 = cat(
      lit(0x3fffffffffffff, width: 54),
      (~((roundingMode_near_even & io_in_sig[10]) & (~reduce_or(io_in_sig[9..0]))))
    )
    _roundedsig_4 = cat(
      lit(0, width: 1), io_in_sig[64..12],
      (io_in_sig[11] | ((io_roundingMode == lit(6, width: 3)) & reduce_or(_GEN)))
    )
    roundedSig <= mux(_roundedsig_2, ((cat(lit(0, width: 1), io_in_sig[64..11]) + lit(1, width: 55)).resize(55) & _roundedsig_3), _roundedsig_4)
    _io_out_5 = (cat(io_in_sExp[8].replicate(3), io_in_sExp) + cat(lit(0, width: 10), roundedSig[54..53])).resize(12)
    _io_out_6 = ((_io_out_5 + lit(0x780, width: 12)).resize(12) & (~mux(io_in_isZero, lit(0xe00, width: 12), lit(0, width: 12))))
    io_out <= cat(io_in_sign, _io_out_6, mux(io_in_isZero, lit(0, width: 52), roundedSig[51..0]))
    io_exceptionFlags <= cat(lit(0, width: 4), ((~io_in_isZero) & reduce_or(_GEN)))
  end
end
