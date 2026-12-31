# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RecFNToIN_e11_s53_i32.sv:2 (fixed configuration)
class RecFnToInE11S53I32 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RecFNToIN_e11_s53_i32"
  end

  input :io_in, width: 65
  input :io_roundingMode, width: 3
  input :io_signedOut
  output :io_intExceptionFlags, width: 3

  wire :magJustBelowOne
  wire :shiftedSig, width: 84
  wire :_roundIncr_near_even_T_6, width: 2
  wire :common_inexact
  wire :roundIncr
  wire :magGeOne_atOverflowEdge
  wire :roundCarryBut2
  wire :common_overflow
  wire :invalidExc

  behavior do
    magJustBelowOne <= ((~io_in[63]) & reduce_and(io_in[62..52]))
    shiftedSig <= (cat(lit(0, width: 31), io_in[63], io_in[51..0]) << mux(io_in[63], io_in[56..52], lit(0, width: 5)))
    _roundIncr_near_even_T_6 <= cat(shiftedSig[51], reduce_or(shiftedSig[50..0]))
    common_inexact <= mux(io_in[63], reduce_or(_roundIncr_near_even_T_6), reduce_or(io_in[63..61]))
    _roundincr_1 = ((io_in[63] & (reduce_and(shiftedSig[52..51]) | reduce_and(_roundIncr_near_even_T_6))) | (magJustBelowOne & reduce_or(_roundIncr_near_even_T_6)))
    _roundincr_2 = (((io_roundingMode == lit(0, width: 3)) & _roundincr_1) | ((io_roundingMode == lit(4, width: 3)) & ((io_in[63] & shiftedSig[51]) | magJustBelowOne)))
    _roundincr_3 = ((((io_roundingMode == lit(2, width: 3)) | (io_roundingMode == lit(6, width: 3))) & io_in[64]) & common_inexact)
    roundIncr <= ((_roundincr_2 | _roundincr_3) | (((io_roundingMode == lit(3, width: 3)) & (~io_in[64])) & common_inexact))
    magGeOne_atOverflowEdge <= (io_in[62..52] == lit(31, width: 11))
    roundCarryBut2 <= (reduce_and(shiftedSig[81..52]) & roundIncr)
    _common_overflow_4 = mux(io_in[64], (magGeOne_atOverflowEdge & (reduce_or(shiftedSig[82..52]) | roundIncr)), (magGeOne_atOverflowEdge | ((io_in[62..52] == lit(30, width: 11)) & roundCarryBut2)))
    _common_overflow_5 = mux(io_signedOut, _common_overflow_4, (io_in[64] | ((magGeOne_atOverflowEdge & shiftedSig[82]) & roundCarryBut2)))
    common_overflow <= mux(io_in[63], (reduce_or(io_in[62..57]) | _common_overflow_5), (((~io_signedOut) & io_in[64]) & roundIncr))
    invalidExc <= ((reduce_and(io_in[63..62]) & io_in[61]) | (reduce_and(io_in[63..62]) & (~io_in[61])))
    io_intExceptionFlags <= cat(
      invalidExc, ((~invalidExc) & common_overflow),
      (((~invalidExc) & (~common_overflow)) & common_inexact)
    )
  end
end
