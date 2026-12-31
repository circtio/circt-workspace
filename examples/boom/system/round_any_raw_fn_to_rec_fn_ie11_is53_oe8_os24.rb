# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RoundAnyRawFNToRecFN_ie11_is53_oe8_os24.sv:2 (fixed configuration)
class RoundAnyRawFnToRecFnIe11Is53Oe8Os24 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RoundAnyRawFNToRecFN_ie11_is53_oe8_os24"
  end

  input :io_invalidExc
  input :io_in_isNaN
  input :io_in_isInf
  input :io_in_isZero
  input :io_in_sign
  input :io_in_sExp, width: 13
  input :io_in_sig, width: 54
  input :io_roundingMode, width: 3
  input :io_detectTininess
  output :io_out, width: 33
  output :io_exceptionFlags, width: 5

  wire :roundingMode_near_even
  wire :roundingMode_odd
  wire :roundMagUp
  wire :sAdjustedExp, width: 14
  wire :_roundMask_T_1, width: 9
  wire :_GEN, width: 65
  wire :roundMask_shift, width: 65
  wire :roundMask_shift_1, width: 65
  wire :_roundMask_T_74, width: 25
  wire :_GEN_0, width: 26
  wire :_GEN_1, width: 26
  wire :_roundPosBit_T, width: 26
  wire :_anyRoundExtra_T, width: 26
  wire :_GEN_2, width: 52
  wire :_overflow_roundMagUp_T
  wire :roundedSig, width: 26
  wire :sRoundedExp, width: 15
  wire :common_totalUnderflow
  wire :isNaNOut
  wire :commonCase
  wire :overflow
  wire :overflow_roundMagUp
  wire :pegMinNonzeroMagOut
  wire :pegMaxFiniteMagOut
  wire :notNaN_isInfOut

  behavior do
    roundingMode_near_even <= (io_roundingMode == lit(0, width: 3))
    roundingMode_odd <= (io_roundingMode == lit(6, width: 3))
    roundMagUp <= (((io_roundingMode == lit(2, width: 3)) & io_in_sign) | ((io_roundingMode == lit(3, width: 3)) & (~io_in_sign)))
    sAdjustedExp <= (cat(io_in_sExp[12], io_in_sExp) - lit(0x700, width: 14))
    _roundMask_T_1 <= (~sAdjustedExp[8..0])
    _GEN <= cat(lit(0, width: 59), _roundMask_T_1[5..0])
    roundMask_shift <= lit(0x10000000000000000, width: 65).shrs(_GEN)
    roundMask_shift_1 <= lit(0x10000000000000000, width: 65).shrs(_GEN)
    __roundmask_t_74_1 = cat(
      roundMask_shift[42], roundMask_shift[43], roundMask_shift[44], roundMask_shift[45],
      roundMask_shift[46], roundMask_shift[47], roundMask_shift[48], roundMask_shift[49],
      roundMask_shift[50], roundMask_shift[51], roundMask_shift[52], roundMask_shift[53],
      roundMask_shift[54], roundMask_shift[55], roundMask_shift[56], roundMask_shift[57],
      roundMask_shift[58], roundMask_shift[59], roundMask_shift[60], roundMask_shift[61],
      roundMask_shift[62], roundMask_shift[63]
    )
    __roundmask_t_74_2 = mux(_roundMask_T_1[6], cat(roundMask_shift_1[0], roundMask_shift_1[1], roundMask_shift_1[2]), lit(0, width: 3))
    __roundmask_t_74_3 = mux(_roundMask_T_1[7], cat((~mux(_roundMask_T_1[6], lit(0, width: 22), (~__roundmask_t_74_1))), lit(7, width: 3)), cat(lit(0, width: 22), __roundmask_t_74_2))
    _roundMask_T_74 <= mux(_roundMask_T_1[8], __roundmask_t_74_3, lit(0, width: 25))
    _GEN_0 <= cat(lit(1, width: 1), (~_roundMask_T_74))
    _GEN_1 <= cat(_roundMask_T_74, lit(1, width: 1))
    _roundPosBit_T <= ((io_in_sig[53..28] & _GEN_0) & _GEN_1)
    _anyRoundExtra_T <= (cat(io_in_sig[52..28], reduce_or(io_in_sig[27..0])) & _GEN_1)
    _GEN_2 <= cat(_roundPosBit_T, _anyRoundExtra_T)
    _overflow_roundMagUp_T <= (roundingMode_near_even | (io_roundingMode == lit(4, width: 3)))
    _roundedsig_4 = ((roundingMode_near_even & reduce_or(_roundPosBit_T)) & (_anyRoundExtra_T == lit(0, width: 26)))
    _roundedsig_5 = ((cat(lit(0, width: 1), (io_in_sig[53..29] | _roundMask_T_74)) + lit(1, width: 26)).resize(26) & (~mux(_roundedsig_4, cat(_roundMask_T_74, lit(1, width: 1)), lit(0, width: 26))))
    _roundedsig_6 = (cat(lit(0, width: 1), (io_in_sig[53..29] & (~_roundMask_T_74))) | mux((roundingMode_odd & reduce_or(_GEN_2)), (_GEN_0 & _GEN_1), lit(0, width: 26)))
    roundedSig <= mux(((_overflow_roundMagUp_T & reduce_or(_roundPosBit_T)) | (roundMagUp & reduce_or(_GEN_2))), _roundedsig_5, _roundedsig_6)
    sRoundedExp <= (cat(sAdjustedExp[13], sAdjustedExp) + cat(lit(0, width: 13), roundedSig[25..24])).resize(15)
    common_totalUnderflow <= sRoundedExp.slt(lit(107, width: 15))
    isNaNOut <= (io_invalidExc | io_in_isNaN)
    commonCase <= (((~isNaNOut) & (~io_in_isInf)) & (~io_in_isZero))
    overflow <= (commonCase & sRoundedExp[14..7].sgt(lit(2, width: 8)))
    overflow_roundMagUp <= (_overflow_roundMagUp_T | roundMagUp)
    pegMinNonzeroMagOut <= ((commonCase & common_totalUnderflow) & (roundMagUp | roundingMode_odd))
    pegMaxFiniteMagOut <= (overflow & (~overflow_roundMagUp))
    notNaN_isInfOut <= (io_in_isInf | (overflow & overflow_roundMagUp))
    _io_out_7 = (sRoundedExp[8..0] & (~mux((io_in_isZero | common_totalUnderflow), lit(0x1c0, width: 9), lit(0, width: 9))))
    _io_out_8 = ((_io_out_7 & (~mux(pegMinNonzeroMagOut, lit(0x194, width: 9), lit(0, width: 9)))) & cat(lit(1, width: 1), (~pegMaxFiniteMagOut), lit(127, width: 7)))
    _io_out_9 = ((_io_out_8 & cat(lit(3, width: 2), (~notNaN_isInfOut), lit(63, width: 6))) | mux(pegMinNonzeroMagOut, lit(107, width: 9), lit(0, width: 9)))
    _io_out_10 = ((_io_out_9 | mux(pegMaxFiniteMagOut, lit(0x17f, width: 9), lit(0, width: 9))) | mux(notNaN_isInfOut, lit(0x180, width: 9), lit(0, width: 9)))
    _io_out_11 = mux(((isNaNOut | io_in_isZero) | common_totalUnderflow), cat(isNaNOut, lit(0, width: 22)), roundedSig[22..0])
    io_out <= cat(
      ((~isNaNOut) & io_in_sign),
      (_io_out_10 | mux(isNaNOut, lit(0x1c0, width: 9), lit(0, width: 9))),
      (_io_out_11 | pegMaxFiniteMagOut.replicate(23))
    )
    _io_exceptionflags_12 = ((_overflow_roundMagUp_T & io_in_sig[28]) | (roundMagUp & reduce_or(cat(io_in_sig[28], reduce_or(io_in_sig[27..0])))))
    _io_exceptionflags_13 = ((((io_detectTininess & (~_roundMask_T_74[1])) & roundedSig[24]) & reduce_or(_roundPosBit_T)) & _io_exceptionflags_12)
    _io_exceptionflags_14 = (((reduce_or(_GEN_2) & sAdjustedExp[13..8].slt(lit(1, width: 6))) & _roundMask_T_74[0]) & (~_io_exceptionflags_13))
    _io_exceptionflags_15 = (overflow | (commonCase & reduce_or(cat(common_totalUnderflow, _roundPosBit_T, _anyRoundExtra_T))))
    io_exceptionFlags <= cat(
      io_invalidExc, lit(0, width: 1), overflow,
      (commonCase & (common_totalUnderflow | _io_exceptionflags_14)), _io_exceptionflags_15
    )
  end
end
