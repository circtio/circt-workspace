# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/MulAddRecFNToRaw_postMul_e11_s53.sv:2 (fixed configuration)
class MulAddRecFnToRawPostMulE11S53 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "MulAddRecFNToRaw_postMul_e11_s53"
  end

  input :io_fromPreMul_isSigNaNAny
  input :io_fromPreMul_isNaNAOrB
  input :io_fromPreMul_isInfA
  input :io_fromPreMul_isZeroA
  input :io_fromPreMul_isInfB
  input :io_fromPreMul_isZeroB
  input :io_fromPreMul_signProd
  input :io_fromPreMul_isNaNC
  input :io_fromPreMul_isInfC
  input :io_fromPreMul_isZeroC
  input :io_fromPreMul_sExpSum, width: 13
  input :io_fromPreMul_doSubMags
  input :io_fromPreMul_CIsDominant
  input :io_fromPreMul_CDom_CAlignDist, width: 6
  input :io_fromPreMul_highAlignedSigC, width: 55
  input :io_fromPreMul_bit0AlignedSigC
  input :io_mulAddResult, width: 107
  input :io_roundingMode, width: 3
  output :io_invalidExc
  output :io_rawOut_isNaN
  output :io_rawOut_isInf
  output :io_rawOut_isZero
  output :io_rawOut_sign
  output :io_rawOut_sExp, width: 13
  output :io_rawOut_sig, width: 56

  wire :roundingMode_min
  wire :opSignC
  wire :_sigSum_T_3, width: 55
  wire :CDom_absSigSum, width: 108
  wire :_CDom_mainSig_T, width: 171
  wire :CDom_reduced4SigExtra_shift, width: 17
  wire :notCDom_absSigSum, width: 109
  wire :notCDom_normDistReduced2, width: 6
  wire :_notCDom_mainSig_T, width: 236
  wire :notCDom_reduced4SigExtra_shift, width: 33
  wire :notCDom_completeCancellation
  wire :notNaN_isInfProd
  wire :notNaN_isInfOut
  wire :notNaN_addZeros

  behavior do
    roundingMode_min <= (io_roundingMode == lit(2, width: 3))
    opSignC <= (io_fromPreMul_signProd ^ io_fromPreMul_doSubMags)
    _sigSum_T_3 <= mux(io_mulAddResult[106], (io_fromPreMul_highAlignedSigC + lit(1, width: 55)).resize(55), io_fromPreMul_highAlignedSigC)
    _cdom_abssigsum_1 = cat(
      lit(0, width: 1), io_fromPreMul_highAlignedSigC[54..53], _sigSum_T_3[52..0],
      io_mulAddResult[105..54]
    )
    self.CDom_absSigSum <= mux(io_fromPreMul_doSubMags, (~cat(_sigSum_T_3, io_mulAddResult[105..53])), _cdom_abssigsum_1)
    _CDom_mainSig_T <= (cat(lit(0, width: 63), self.CDom_absSigSum) << io_fromPreMul_CDom_CAlignDist)
    self.CDom_reduced4SigExtra_shift <= lit(0x10000, width: 17).shrs((~io_fromPreMul_CDom_CAlignDist[5..2]))
    _notcdom_abssigsum_2 = (cat(_sigSum_T_3[1..0], io_mulAddResult[105..0], io_fromPreMul_bit0AlignedSigC) + cat(lit(0, width: 108), io_fromPreMul_doSubMags)).resize(109)
    notCDom_absSigSum <= mux(_sigSum_T_3[2], (~cat(_sigSum_T_3[1..0], io_mulAddResult[105..0], io_fromPreMul_bit0AlignedSigC)), _notcdom_abssigsum_2)
    _notcdom_normdistreduced2_3 = mux(reduce_or(notCDom_absSigSum[5..4]), lit(52, width: 6), mux(reduce_or(notCDom_absSigSum[3..2]), lit(53, width: 6), lit(54, width: 6)))
    _notcdom_normdistreduced2_4 = mux(reduce_or(notCDom_absSigSum[9..8]), lit(50, width: 6), mux(reduce_or(notCDom_absSigSum[7..6]), lit(51, width: 6), _notcdom_normdistreduced2_3))
    _notcdom_normdistreduced2_5 = mux(reduce_or(notCDom_absSigSum[13..12]), lit(48, width: 6), mux(reduce_or(notCDom_absSigSum[11..10]), lit(49, width: 6), _notcdom_normdistreduced2_4))
    _notcdom_normdistreduced2_6 = mux(reduce_or(notCDom_absSigSum[17..16]), lit(46, width: 6), mux(reduce_or(notCDom_absSigSum[15..14]), lit(47, width: 6), _notcdom_normdistreduced2_5))
    _notcdom_normdistreduced2_7 = mux(reduce_or(notCDom_absSigSum[21..20]), lit(44, width: 6), mux(reduce_or(notCDom_absSigSum[19..18]), lit(45, width: 6), _notcdom_normdistreduced2_6))
    _notcdom_normdistreduced2_8 = mux(reduce_or(notCDom_absSigSum[25..24]), lit(42, width: 6), mux(reduce_or(notCDom_absSigSum[23..22]), lit(43, width: 6), _notcdom_normdistreduced2_7))
    _notcdom_normdistreduced2_9 = mux(reduce_or(notCDom_absSigSum[29..28]), lit(40, width: 6), mux(reduce_or(notCDom_absSigSum[27..26]), lit(41, width: 6), _notcdom_normdistreduced2_8))
    _notcdom_normdistreduced2_10 = mux(reduce_or(notCDom_absSigSum[33..32]), lit(38, width: 6), mux(reduce_or(notCDom_absSigSum[31..30]), lit(39, width: 6), _notcdom_normdistreduced2_9))
    _notcdom_normdistreduced2_11 = mux(reduce_or(notCDom_absSigSum[37..36]), lit(36, width: 6), mux(reduce_or(notCDom_absSigSum[35..34]), lit(37, width: 6), _notcdom_normdistreduced2_10))
    _notcdom_normdistreduced2_12 = mux(reduce_or(notCDom_absSigSum[41..40]), lit(34, width: 6), mux(reduce_or(notCDom_absSigSum[39..38]), lit(35, width: 6), _notcdom_normdistreduced2_11))
    _notcdom_normdistreduced2_13 = mux(reduce_or(notCDom_absSigSum[45..44]), lit(32, width: 6), mux(reduce_or(notCDom_absSigSum[43..42]), lit(33, width: 6), _notcdom_normdistreduced2_12))
    _notcdom_normdistreduced2_14 = mux(reduce_or(notCDom_absSigSum[49..48]), lit(30, width: 6), mux(reduce_or(notCDom_absSigSum[47..46]), lit(31, width: 6), _notcdom_normdistreduced2_13))
    _notcdom_normdistreduced2_15 = mux(reduce_or(notCDom_absSigSum[53..52]), lit(28, width: 6), mux(reduce_or(notCDom_absSigSum[51..50]), lit(29, width: 6), _notcdom_normdistreduced2_14))
    _notcdom_normdistreduced2_16 = mux(reduce_or(notCDom_absSigSum[57..56]), lit(26, width: 6), mux(reduce_or(notCDom_absSigSum[55..54]), lit(27, width: 6), _notcdom_normdistreduced2_15))
    _notcdom_normdistreduced2_17 = mux(reduce_or(notCDom_absSigSum[61..60]), lit(24, width: 6), mux(reduce_or(notCDom_absSigSum[59..58]), lit(25, width: 6), _notcdom_normdistreduced2_16))
    _notcdom_normdistreduced2_18 = mux(reduce_or(notCDom_absSigSum[65..64]), lit(22, width: 6), mux(reduce_or(notCDom_absSigSum[63..62]), lit(23, width: 6), _notcdom_normdistreduced2_17))
    _notcdom_normdistreduced2_19 = mux(reduce_or(notCDom_absSigSum[69..68]), lit(20, width: 6), mux(reduce_or(notCDom_absSigSum[67..66]), lit(21, width: 6), _notcdom_normdistreduced2_18))
    _notcdom_normdistreduced2_20 = mux(reduce_or(notCDom_absSigSum[73..72]), lit(18, width: 6), mux(reduce_or(notCDom_absSigSum[71..70]), lit(19, width: 6), _notcdom_normdistreduced2_19))
    _notcdom_normdistreduced2_21 = mux(reduce_or(notCDom_absSigSum[77..76]), lit(16, width: 6), mux(reduce_or(notCDom_absSigSum[75..74]), lit(17, width: 6), _notcdom_normdistreduced2_20))
    _notcdom_normdistreduced2_22 = mux(reduce_or(notCDom_absSigSum[81..80]), lit(14, width: 6), mux(reduce_or(notCDom_absSigSum[79..78]), lit(15, width: 6), _notcdom_normdistreduced2_21))
    _notcdom_normdistreduced2_23 = mux(reduce_or(notCDom_absSigSum[85..84]), lit(12, width: 6), mux(reduce_or(notCDom_absSigSum[83..82]), lit(13, width: 6), _notcdom_normdistreduced2_22))
    _notcdom_normdistreduced2_24 = mux(reduce_or(notCDom_absSigSum[89..88]), lit(10, width: 6), mux(reduce_or(notCDom_absSigSum[87..86]), lit(11, width: 6), _notcdom_normdistreduced2_23))
    _notcdom_normdistreduced2_25 = mux(reduce_or(notCDom_absSigSum[93..92]), lit(8, width: 6), mux(reduce_or(notCDom_absSigSum[91..90]), lit(9, width: 6), _notcdom_normdistreduced2_24))
    _notcdom_normdistreduced2_26 = mux(reduce_or(notCDom_absSigSum[97..96]), lit(6, width: 6), mux(reduce_or(notCDom_absSigSum[95..94]), lit(7, width: 6), _notcdom_normdistreduced2_25))
    _notcdom_normdistreduced2_27 = mux(reduce_or(notCDom_absSigSum[101..100]), lit(4, width: 6), mux(reduce_or(notCDom_absSigSum[99..98]), lit(5, width: 6), _notcdom_normdistreduced2_26))
    _notcdom_normdistreduced2_28 = mux(reduce_or(notCDom_absSigSum[105..104]), lit(2, width: 6), mux(reduce_or(notCDom_absSigSum[103..102]), lit(3, width: 6), _notcdom_normdistreduced2_27))
    notCDom_normDistReduced2 <= mux(notCDom_absSigSum[108], lit(0, width: 6), mux(reduce_or(notCDom_absSigSum[107..106]), lit(1, width: 6), _notcdom_normdistreduced2_28))
    _notCDom_mainSig_T <= (cat(lit(0, width: 127), notCDom_absSigSum) << cat(lit(0, width: 229), notCDom_normDistReduced2, lit(0, width: 1)))
    notCDom_reduced4SigExtra_shift <= lit(0x100000000, width: 33).shrs((~notCDom_normDistReduced2[5..1]))
    notCDom_completeCancellation <= (_notCDom_mainSig_T[109..108] == lit(0, width: 2))
    notNaN_isInfProd <= (io_fromPreMul_isInfA | io_fromPreMul_isInfB)
    notNaN_isInfOut <= (notNaN_isInfProd | io_fromPreMul_isInfC)
    notNaN_addZeros <= ((io_fromPreMul_isZeroA | io_fromPreMul_isZeroB) & io_fromPreMul_isZeroC)
    _io_invalidexc_29 = ((io_fromPreMul_isSigNaNAny | (io_fromPreMul_isInfA & io_fromPreMul_isZeroB)) | (io_fromPreMul_isZeroA & io_fromPreMul_isInfB))
    _io_invalidexc_30 = ((((~io_fromPreMul_isNaNAOrB) & notNaN_isInfProd) & io_fromPreMul_isInfC) & io_fromPreMul_doSubMags)
    io_invalidExc <= (_io_invalidexc_29 | _io_invalidexc_30)
    io_rawOut_isNaN <= (io_fromPreMul_isNaNAOrB | io_fromPreMul_isNaNC)
    io_rawOut_isInf <= notNaN_isInfOut
    io_rawOut_isZero <= (notNaN_addZeros | ((~io_fromPreMul_CIsDominant) & notCDom_completeCancellation))
    _io_rawout_sign_31 = (((notNaN_addZeros & (io_roundingMode != lit(2, width: 3))) & io_fromPreMul_signProd) & opSignC)
    _io_rawout_sign_32 = (((notNaN_isInfProd & io_fromPreMul_signProd) | (io_fromPreMul_isInfC & opSignC)) | _io_rawout_sign_31)
    _io_rawout_sign_33 = (_io_rawout_sign_32 | ((notNaN_addZeros & roundingMode_min) & (io_fromPreMul_signProd | opSignC)))
    _io_rawout_sign_34 = mux(io_fromPreMul_CIsDominant, opSignC, mux(notCDom_completeCancellation, roundingMode_min, (io_fromPreMul_signProd ^ _sigSum_T_3[2])))
    io_rawOut_sign <= (_io_rawout_sign_33 | (((~notNaN_isInfOut) & (~notNaN_addZeros)) & _io_rawout_sign_34))
    io_rawOut_sExp <= mux(io_fromPreMul_CIsDominant, (io_fromPreMul_sExpSum - cat(lit(0, width: 12), io_fromPreMul_doSubMags)), (io_fromPreMul_sExpSum - cat(lit(0, width: 6), notCDom_normDistReduced2, lit(0, width: 1))))
    _io_rawout_sig_35 = cat(
      reduce_or(self.CDom_absSigSum[49..46]), reduce_or(self.CDom_absSigSum[45..42]),
      reduce_or(self.CDom_absSigSum[41..38]), reduce_or(self.CDom_absSigSum[37..34]),
      reduce_or(self.CDom_absSigSum[33..30]), reduce_or(self.CDom_absSigSum[29..26]),
      reduce_or(self.CDom_absSigSum[25..22]), reduce_or(self.CDom_absSigSum[21..18]),
      reduce_or(self.CDom_absSigSum[17..14]), reduce_or(self.CDom_absSigSum[13..10]),
      reduce_or(self.CDom_absSigSum[9..6]), reduce_or(self.CDom_absSigSum[5..2]),
      reduce_or(self.CDom_absSigSum[1..0])
    )
    _io_rawout_sig_36 = cat(
      self.CDom_reduced4SigExtra_shift[1], self.CDom_reduced4SigExtra_shift[2],
      self.CDom_reduced4SigExtra_shift[3], self.CDom_reduced4SigExtra_shift[4],
      self.CDom_reduced4SigExtra_shift[5], self.CDom_reduced4SigExtra_shift[6],
      self.CDom_reduced4SigExtra_shift[7], self.CDom_reduced4SigExtra_shift[8],
      self.CDom_reduced4SigExtra_shift[9], self.CDom_reduced4SigExtra_shift[10],
      self.CDom_reduced4SigExtra_shift[11], self.CDom_reduced4SigExtra_shift[12],
      self.CDom_reduced4SigExtra_shift[13]
    )
    _io_rawout_sig_37 = mux(io_fromPreMul_doSubMags, (io_mulAddResult[52..0] != lit(0x1fffffffffffff, width: 53)), reduce_or(io_mulAddResult[53..0]))
    _io_rawout_sig_38 = (reduce_or(cat(_CDom_mainSig_T[52..50], (_io_rawout_sig_35 & _io_rawout_sig_36))) | _io_rawout_sig_37)
    _io_rawout_sig_39 = cat(
      reduce_or(cat(reduce_or(notCDom_absSigSum[51..50]), reduce_or(notCDom_absSigSum[49..48]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[47..46]), reduce_or(notCDom_absSigSum[45..44]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[43..42]), reduce_or(notCDom_absSigSum[41..40]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[39..38]), reduce_or(notCDom_absSigSum[37..36]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[35..34]), reduce_or(notCDom_absSigSum[33..32]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[31..30]), reduce_or(notCDom_absSigSum[29..28]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[27..26]), reduce_or(notCDom_absSigSum[25..24]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[23..22]), reduce_or(notCDom_absSigSum[21..20]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[19..18]), reduce_or(notCDom_absSigSum[17..16]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[15..14]), reduce_or(notCDom_absSigSum[13..12]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[11..10]), reduce_or(notCDom_absSigSum[9..8]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[7..6]), reduce_or(notCDom_absSigSum[5..4]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[3..2]), reduce_or(notCDom_absSigSum[1..0])))
    )
    _io_rawout_sig_40 = cat(
      notCDom_reduced4SigExtra_shift[1], notCDom_reduced4SigExtra_shift[2],
      notCDom_reduced4SigExtra_shift[3], notCDom_reduced4SigExtra_shift[4],
      notCDom_reduced4SigExtra_shift[5], notCDom_reduced4SigExtra_shift[6],
      notCDom_reduced4SigExtra_shift[7], notCDom_reduced4SigExtra_shift[8],
      notCDom_reduced4SigExtra_shift[9], notCDom_reduced4SigExtra_shift[10],
      notCDom_reduced4SigExtra_shift[11], notCDom_reduced4SigExtra_shift[12],
      notCDom_reduced4SigExtra_shift[13]
    )
    _io_rawout_sig_41 = cat(
      _notCDom_mainSig_T[109..55],
      reduce_or(cat(_notCDom_mainSig_T[54..52], (_io_rawout_sig_39 & _io_rawout_sig_40)))
    )
    io_rawOut_sig <= mux(io_fromPreMul_CIsDominant, cat(_CDom_mainSig_T[107..53], _io_rawout_sig_38), _io_rawout_sig_41)
  end
end
