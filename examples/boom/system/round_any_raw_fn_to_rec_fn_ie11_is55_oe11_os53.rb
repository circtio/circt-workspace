# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RoundAnyRawFNToRecFN_ie11_is55_oe11_os53.sv:2 (fixed configuration)
class RoundAnyRawFnToRecFnIe11Is55Oe11Os53 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RoundAnyRawFNToRecFN_ie11_is55_oe11_os53"
  end

  input :io_invalidExc
  input :io_in_isNaN
  input :io_in_isInf
  input :io_in_isZero
  input :io_in_sign
  input :io_in_sExp, width: 13
  input :io_in_sig, width: 56
  input :io_roundingMode, width: 3
  output :io_out, width: 65
  output :io_exceptionFlags, width: 5

  wire :roundingMode_near_even
  wire :roundingMode_odd
  wire :roundMagUp
  wire :_roundMask_T_1, width: 12
  wire :roundMask_shift, width: 65
  wire :_GEN, width: 19
  wire :roundMask_shift_1, width: 65
  wire :_roundMask_T_128, width: 54
  wire :_common_underflow_T_4
  wire :_GEN_0, width: 55
  wire :_GEN_1, width: 55
  wire :_roundPosBit_T, width: 55
  wire :_anyRoundExtra_T, width: 55
  wire :_GEN_2, width: 110
  wire :_overflow_roundMagUp_T
  wire :roundedSig, width: 55
  wire :sRoundedExp, width: 14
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
    _roundMask_T_1 <= (~io_in_sExp[11..0])
    roundMask_shift <= lit(0x10000000000000000, width: 65).shrs(_roundMask_T_1[5..0])
    __gen_1 = cat(
      roundMask_shift[18..17], roundMask_shift[20..19], roundMask_shift[22..21],
      roundMask_shift[24..23], roundMask_shift[26..25], roundMask_shift[28..27],
      roundMask_shift[30..29], roundMask_shift[32..31], roundMask_shift[34..33], roundMask_shift[36]
    )
    _GEN <= (__gen_1 & lit(0x55555, width: 19))
    roundMask_shift_1 <= lit(0x10000000000000000, width: 65).shrs(_roundMask_T_1[5..0])
    __roundmask_t_128_2 = (cat(_GEN[2..0], lit(0, width: 1)) | (cat(roundMask_shift[36..35], roundMask_shift[38..37]) & lit(5, width: 4)))
    __roundmask_t_128_3 = cat(
      roundMask_shift[13], roundMask_shift[14], roundMask_shift[15], roundMask_shift[16],
      roundMask_shift[17],
      (_GEN[18..15] | (cat(roundMask_shift[20..19], roundMask_shift[22..21]) & lit(5, width: 4))),
      roundMask_shift[22], (_GEN[13] | roundMask_shift[23]), roundMask_shift[24], roundMask_shift[25],
      (_GEN[10..7] | (cat(roundMask_shift[28..27], roundMask_shift[30..29]) & lit(5, width: 4))),
      roundMask_shift[30], (_GEN[5] | roundMask_shift[31]), roundMask_shift[32], roundMask_shift[33],
      __roundmask_t_128_2, roundMask_shift[38], roundMask_shift[39], roundMask_shift[40],
      roundMask_shift[41], roundMask_shift[42], roundMask_shift[43], roundMask_shift[44],
      roundMask_shift[45], roundMask_shift[46], roundMask_shift[47], roundMask_shift[48],
      roundMask_shift[49], roundMask_shift[50], roundMask_shift[51], roundMask_shift[52],
      roundMask_shift[53], roundMask_shift[54], roundMask_shift[55], roundMask_shift[56],
      roundMask_shift[57], roundMask_shift[58], roundMask_shift[59], roundMask_shift[60],
      roundMask_shift[61], roundMask_shift[62], roundMask_shift[63]
    )
    __roundmask_t_128_4 = mux((((_roundMask_T_1[9] | _roundMask_T_1[8]) | _roundMask_T_1[7]) | _roundMask_T_1[6]), lit(0, width: 51), (~__roundmask_t_128_3))
    __roundmask_t_128_5 = mux((((_roundMask_T_1[9] & _roundMask_T_1[8]) & _roundMask_T_1[7]) & _roundMask_T_1[6]), cat(roundMask_shift_1[0], roundMask_shift_1[1], roundMask_shift_1[2]), lit(0, width: 3))
    __roundmask_t_128_6 = mux(_roundMask_T_1[10], cat((~__roundmask_t_128_4), lit(7, width: 3)), cat(lit(0, width: 51), __roundmask_t_128_5))
    _roundMask_T_128 <= mux(_roundMask_T_1[11], __roundmask_t_128_6, lit(0, width: 54))
    _common_underflow_T_4 <= (_roundMask_T_128[0] | io_in_sig[55])
    _GEN_0 <= cat(lit(1, width: 1), (~_roundMask_T_128[53..1]), (~_common_underflow_T_4))
    _GEN_1 <= cat(_roundMask_T_128[53..1], _common_underflow_T_4, lit(1, width: 1))
    _roundPosBit_T <= ((io_in_sig[55..1] & _GEN_0) & _GEN_1)
    _anyRoundExtra_T <= (io_in_sig[54..0] & _GEN_1)
    _GEN_2 <= cat(_roundPosBit_T, _anyRoundExtra_T)
    _overflow_roundMagUp_T <= (roundingMode_near_even | (io_roundingMode == lit(4, width: 3)))
    _roundedsig_7 = (cat(lit(0, width: 1), (io_in_sig[55..2] | cat(_roundMask_T_128[53..1], _common_underflow_T_4))) + lit(1, width: 55)).resize(55)
    _roundedsig_8 = ((roundingMode_near_even & reduce_or(_roundPosBit_T)) & (_anyRoundExtra_T == lit(0, width: 55)))
    _roundedsig_9 = mux(_roundedsig_8, cat(_roundMask_T_128[53..1], _common_underflow_T_4, lit(1, width: 1)), lit(0, width: 55))
    _roundedsig_10 = cat(
      lit(0, width: 1),
      (io_in_sig[55..2] & cat((~_roundMask_T_128[53..1]), (~_common_underflow_T_4)))
    )
    _roundedsig_11 = (_roundedsig_10 | mux((roundingMode_odd & reduce_or(_GEN_2)), (_GEN_0 & _GEN_1), lit(0, width: 55)))
    roundedSig <= mux(((_overflow_roundMagUp_T & reduce_or(_roundPosBit_T)) | (roundMagUp & reduce_or(_GEN_2))), (_roundedsig_7 & (~_roundedsig_9)), _roundedsig_11)
    sRoundedExp <= (cat(io_in_sExp[12], io_in_sExp) + cat(lit(0, width: 12), roundedSig[54..53])).resize(14)
    common_totalUnderflow <= sRoundedExp.slt(lit(0x3ce, width: 14))
    isNaNOut <= (io_invalidExc | io_in_isNaN)
    commonCase <= (((~isNaNOut) & (~io_in_isInf)) & (~io_in_isZero))
    overflow <= (commonCase & sRoundedExp[13..10].sgt(lit(2, width: 4)))
    overflow_roundMagUp <= (_overflow_roundMagUp_T | roundMagUp)
    pegMinNonzeroMagOut <= ((commonCase & common_totalUnderflow) & (roundMagUp | roundingMode_odd))
    pegMaxFiniteMagOut <= (overflow & (~overflow_roundMagUp))
    notNaN_isInfOut <= (io_in_isInf | (overflow & overflow_roundMagUp))
    _io_out_12 = (sRoundedExp[11..0] & (~mux((io_in_isZero | common_totalUnderflow), lit(0xe00, width: 12), lit(0, width: 12))))
    _io_out_13 = ((_io_out_12 & (~mux(pegMinNonzeroMagOut, lit(0xc31, width: 12), lit(0, width: 12)))) & cat(lit(1, width: 1), (~pegMaxFiniteMagOut), lit(0x3ff, width: 10)))
    _io_out_14 = ((_io_out_13 & cat(lit(3, width: 2), (~notNaN_isInfOut), lit(0x1ff, width: 9))) | mux(pegMinNonzeroMagOut, lit(0x3ce, width: 12), lit(0, width: 12)))
    _io_out_15 = ((_io_out_14 | mux(pegMaxFiniteMagOut, lit(0xbff, width: 12), lit(0, width: 12))) | mux(notNaN_isInfOut, lit(0xc00, width: 12), lit(0, width: 12)))
    _io_out_16 = mux(((isNaNOut | io_in_isZero) | common_totalUnderflow), cat(isNaNOut, lit(0, width: 51)), mux(io_in_sig[55], roundedSig[52..1], roundedSig[51..0]))
    io_out <= cat(
      ((~isNaNOut) & io_in_sign),
      (_io_out_15 | mux(isNaNOut, lit(0xe00, width: 12), lit(0, width: 12))),
      (_io_out_16 | pegMaxFiniteMagOut.replicate(52))
    )
    _io_exceptionflags_17 = ((reduce_or(_GEN_2) & (io_in_sExp[12..11] != lit(1, width: 2))) & mux(io_in_sig[55], _roundMask_T_128[1], _common_underflow_T_4))
    _io_exceptionflags_18 = ((~mux(io_in_sig[55], _roundMask_T_128[2], _roundMask_T_128[1])) & mux(io_in_sig[55], roundedSig[54], roundedSig[53]))
    _io_exceptionflags_19 = ((_overflow_roundMagUp_T & mux(io_in_sig[55], io_in_sig[2], io_in_sig[1])) | (roundMagUp & reduce_or(cat((io_in_sig[55] & io_in_sig[2]), io_in_sig[1..0]))))
    _io_exceptionflags_20 = (_io_exceptionflags_17 & (~((_io_exceptionflags_18 & reduce_or(_roundPosBit_T)) & _io_exceptionflags_19)))
    _io_exceptionflags_21 = (overflow | (commonCase & reduce_or(cat(common_totalUnderflow, _roundPosBit_T, _anyRoundExtra_T))))
    io_exceptionFlags <= cat(
      io_invalidExc, lit(0, width: 1), overflow,
      (commonCase & (common_totalUnderflow | _io_exceptionflags_20)), _io_exceptionflags_21
    )
  end
end
