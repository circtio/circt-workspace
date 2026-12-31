# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RecFNToIN_e11_s53_i64.sv:2 (fixed configuration)
class RecFnToInE11S53I64 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RecFNToIN_e11_s53_i64"
  end

  input :io_in, width: 65
  input :io_roundingMode, width: 3
  input :io_signedOut
  output :io_out, width: 64
  output :io_intExceptionFlags, width: 3

  wire :rawIn_isNaN
  wire :magJustBelowOne
  wire :roundingMode_odd
  wire :shiftedSig, width: 116
  wire :_roundIncr_near_even_T_6, width: 2
  wire :common_inexact
  wire :roundIncr
  wire :complUnroundedInt, width: 64
  wire :_roundedInt_T_3, width: 64
  wire :magGeOne_atOverflowEdge
  wire :roundCarryBut2
  wire :common_overflow
  wire :invalidExc
  wire :excSign

  behavior do
    rawIn_isNaN <= (reduce_and(io_in[63..62]) & io_in[61])
    magJustBelowOne <= ((~io_in[63]) & reduce_and(io_in[62..52]))
    roundingMode_odd <= (io_roundingMode == lit(6, width: 3))
    shiftedSig <= (cat(lit(0, width: 63), io_in[63], io_in[51..0]) << mux(io_in[63], io_in[57..52], lit(0, width: 6)))
    _roundIncr_near_even_T_6 <= cat(shiftedSig[51], reduce_or(shiftedSig[50..0]))
    common_inexact <= mux(io_in[63], reduce_or(_roundIncr_near_even_T_6), reduce_or(io_in[63..61]))
    _roundincr_1 = ((io_in[63] & (reduce_and(shiftedSig[52..51]) | reduce_and(_roundIncr_near_even_T_6))) | (magJustBelowOne & reduce_or(_roundIncr_near_even_T_6)))
    _roundincr_2 = (((io_roundingMode == lit(0, width: 3)) & _roundincr_1) | ((io_roundingMode == lit(4, width: 3)) & ((io_in[63] & shiftedSig[51]) | magJustBelowOne)))
    _roundincr_3 = (_roundincr_2 | ((((io_roundingMode == lit(2, width: 3)) | roundingMode_odd) & io_in[64]) & common_inexact))
    roundIncr <= (_roundincr_3 | (((io_roundingMode == lit(3, width: 3)) & (~io_in[64])) & common_inexact))
    complUnroundedInt <= (io_in[64].replicate(64) ^ shiftedSig[115..52])
    _roundedInt_T_3 <= mux((roundIncr ^ io_in[64]), (complUnroundedInt + lit(1, width: 64)).resize(64), complUnroundedInt)
    magGeOne_atOverflowEdge <= (io_in[62..52] == lit(63, width: 11))
    roundCarryBut2 <= (reduce_and(shiftedSig[113..52]) & roundIncr)
    _common_overflow_4 = mux(io_in[64], (magGeOne_atOverflowEdge & (reduce_or(shiftedSig[114..52]) | roundIncr)), (magGeOne_atOverflowEdge | ((io_in[62..52] == lit(62, width: 11)) & roundCarryBut2)))
    _common_overflow_5 = mux(io_signedOut, _common_overflow_4, (io_in[64] | ((magGeOne_atOverflowEdge & shiftedSig[114]) & roundCarryBut2)))
    common_overflow <= mux(io_in[63], (reduce_or(io_in[62..58]) | _common_overflow_5), (((~io_signedOut) & io_in[64]) & roundIncr))
    invalidExc <= (rawIn_isNaN | (reduce_and(io_in[63..62]) & (~io_in[61])))
    excSign <= ((~rawIn_isNaN) & io_in[64])
    io_out <= mux((invalidExc | common_overflow), cat((io_signedOut == excSign), (~excSign).replicate(63)), cat(_roundedInt_T_3[63..1], (_roundedInt_T_3[0] | (roundingMode_odd & common_inexact))))
    io_intExceptionFlags <= cat(
      invalidExc, ((~invalidExc) & common_overflow),
      (((~invalidExc) & (~common_overflow)) & common_inexact)
    )
  end
end
