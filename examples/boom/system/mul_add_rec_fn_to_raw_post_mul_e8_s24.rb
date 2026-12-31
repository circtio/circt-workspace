# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/MulAddRecFNToRaw_postMul_e8_s24.sv:2 (fixed configuration)
class MulAddRecFnToRawPostMulE8S24 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "MulAddRecFNToRaw_postMul_e8_s24"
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
  input :io_fromPreMul_sExpSum, width: 10
  input :io_fromPreMul_doSubMags
  input :io_fromPreMul_CIsDominant
  input :io_fromPreMul_CDom_CAlignDist, width: 5
  input :io_fromPreMul_highAlignedSigC, width: 26
  input :io_fromPreMul_bit0AlignedSigC
  input :io_mulAddResult, width: 49
  input :io_roundingMode, width: 3
  output :io_invalidExc
  output :io_rawOut_isNaN
  output :io_rawOut_isInf
  output :io_rawOut_isZero
  output :io_rawOut_sign
  output :io_rawOut_sExp, width: 10
  output :io_rawOut_sig, width: 27

  wire :roundingMode_min
  wire :opSignC
  wire :_sigSum_T_3, width: 26
  wire :CDom_absSigSum, width: 50
  wire :_CDom_mainSig_T, width: 81
  wire :CDom_reduced4SigExtra_shift, width: 9
  wire :notCDom_absSigSum, width: 51
  wire :notCDom_normDistReduced2, width: 5
  wire :_notCDom_mainSig_T, width: 114
  wire :notCDom_reduced4SigExtra_shift, width: 17
  wire :notCDom_completeCancellation
  wire :notNaN_isInfProd
  wire :notNaN_isInfOut
  wire :notNaN_addZeros

  behavior do
    roundingMode_min <= (io_roundingMode == lit(2, width: 3))
    opSignC <= (io_fromPreMul_signProd ^ io_fromPreMul_doSubMags)
    _sigSum_T_3 <= mux(io_mulAddResult[48], (io_fromPreMul_highAlignedSigC + lit(1, width: 26)).resize(26), io_fromPreMul_highAlignedSigC)
    _cdom_abssigsum_1 = cat(
      lit(0, width: 1), io_fromPreMul_highAlignedSigC[25..24], _sigSum_T_3[23..0],
      io_mulAddResult[47..25]
    )
    self.CDom_absSigSum <= mux(io_fromPreMul_doSubMags, (~cat(_sigSum_T_3, io_mulAddResult[47..24])), _cdom_abssigsum_1)
    _CDom_mainSig_T <= (cat(lit(0, width: 31), self.CDom_absSigSum) << io_fromPreMul_CDom_CAlignDist)
    self.CDom_reduced4SigExtra_shift <= lit(0x100, width: 9).shrs((~io_fromPreMul_CDom_CAlignDist[4..2]))
    _notcdom_abssigsum_2 = (cat(_sigSum_T_3[1..0], io_mulAddResult[47..0], io_fromPreMul_bit0AlignedSigC) + cat(lit(0, width: 50), io_fromPreMul_doSubMags)).resize(51)
    notCDom_absSigSum <= mux(_sigSum_T_3[2], (~cat(_sigSum_T_3[1..0], io_mulAddResult[47..0], io_fromPreMul_bit0AlignedSigC)), _notcdom_abssigsum_2)
    _notcdom_normdistreduced2_3 = mux(reduce_or(notCDom_absSigSum[5..4]), lit(23, width: 5), cat(lit(12, width: 4), (~reduce_or(notCDom_absSigSum[3..2]))))
    _notcdom_normdistreduced2_4 = mux(reduce_or(notCDom_absSigSum[9..8]), lit(21, width: 5), mux(reduce_or(notCDom_absSigSum[7..6]), lit(22, width: 5), _notcdom_normdistreduced2_3))
    _notcdom_normdistreduced2_5 = mux(reduce_or(notCDom_absSigSum[13..12]), lit(19, width: 5), mux(reduce_or(notCDom_absSigSum[11..10]), lit(20, width: 5), _notcdom_normdistreduced2_4))
    _notcdom_normdistreduced2_6 = mux(reduce_or(notCDom_absSigSum[17..16]), lit(17, width: 5), mux(reduce_or(notCDom_absSigSum[15..14]), lit(18, width: 5), _notcdom_normdistreduced2_5))
    _notcdom_normdistreduced2_7 = mux(reduce_or(notCDom_absSigSum[21..20]), lit(15, width: 5), mux(reduce_or(notCDom_absSigSum[19..18]), lit(16, width: 5), _notcdom_normdistreduced2_6))
    _notcdom_normdistreduced2_8 = mux(reduce_or(notCDom_absSigSum[25..24]), lit(13, width: 5), mux(reduce_or(notCDom_absSigSum[23..22]), lit(14, width: 5), _notcdom_normdistreduced2_7))
    _notcdom_normdistreduced2_9 = mux(reduce_or(notCDom_absSigSum[29..28]), lit(11, width: 5), mux(reduce_or(notCDom_absSigSum[27..26]), lit(12, width: 5), _notcdom_normdistreduced2_8))
    _notcdom_normdistreduced2_10 = mux(reduce_or(notCDom_absSigSum[33..32]), lit(9, width: 5), mux(reduce_or(notCDom_absSigSum[31..30]), lit(10, width: 5), _notcdom_normdistreduced2_9))
    _notcdom_normdistreduced2_11 = mux(reduce_or(notCDom_absSigSum[37..36]), lit(7, width: 5), mux(reduce_or(notCDom_absSigSum[35..34]), lit(8, width: 5), _notcdom_normdistreduced2_10))
    _notcdom_normdistreduced2_12 = mux(reduce_or(notCDom_absSigSum[41..40]), lit(5, width: 5), mux(reduce_or(notCDom_absSigSum[39..38]), lit(6, width: 5), _notcdom_normdistreduced2_11))
    _notcdom_normdistreduced2_13 = mux(reduce_or(notCDom_absSigSum[45..44]), lit(3, width: 5), mux(reduce_or(notCDom_absSigSum[43..42]), lit(4, width: 5), _notcdom_normdistreduced2_12))
    _notcdom_normdistreduced2_14 = mux(reduce_or(notCDom_absSigSum[49..48]), lit(1, width: 5), mux(reduce_or(notCDom_absSigSum[47..46]), lit(2, width: 5), _notcdom_normdistreduced2_13))
    notCDom_normDistReduced2 <= mux(notCDom_absSigSum[50], lit(0, width: 5), _notcdom_normdistreduced2_14)
    _notCDom_mainSig_T <= (cat(lit(0, width: 63), notCDom_absSigSum) << cat(lit(0, width: 108), notCDom_normDistReduced2, lit(0, width: 1)))
    notCDom_reduced4SigExtra_shift <= lit(0x10000, width: 17).shrs((~notCDom_normDistReduced2[4..1]))
    notCDom_completeCancellation <= (_notCDom_mainSig_T[51..50] == lit(0, width: 2))
    notNaN_isInfProd <= (io_fromPreMul_isInfA | io_fromPreMul_isInfB)
    notNaN_isInfOut <= (notNaN_isInfProd | io_fromPreMul_isInfC)
    notNaN_addZeros <= ((io_fromPreMul_isZeroA | io_fromPreMul_isZeroB) & io_fromPreMul_isZeroC)
    _io_invalidexc_15 = ((io_fromPreMul_isSigNaNAny | (io_fromPreMul_isInfA & io_fromPreMul_isZeroB)) | (io_fromPreMul_isZeroA & io_fromPreMul_isInfB))
    _io_invalidexc_16 = ((((~io_fromPreMul_isNaNAOrB) & notNaN_isInfProd) & io_fromPreMul_isInfC) & io_fromPreMul_doSubMags)
    io_invalidExc <= (_io_invalidexc_15 | _io_invalidexc_16)
    io_rawOut_isNaN <= (io_fromPreMul_isNaNAOrB | io_fromPreMul_isNaNC)
    io_rawOut_isInf <= notNaN_isInfOut
    io_rawOut_isZero <= (notNaN_addZeros | ((~io_fromPreMul_CIsDominant) & notCDom_completeCancellation))
    _io_rawout_sign_17 = (((notNaN_addZeros & (io_roundingMode != lit(2, width: 3))) & io_fromPreMul_signProd) & opSignC)
    _io_rawout_sign_18 = (((notNaN_isInfProd & io_fromPreMul_signProd) | (io_fromPreMul_isInfC & opSignC)) | _io_rawout_sign_17)
    _io_rawout_sign_19 = (_io_rawout_sign_18 | ((notNaN_addZeros & roundingMode_min) & (io_fromPreMul_signProd | opSignC)))
    _io_rawout_sign_20 = mux(io_fromPreMul_CIsDominant, opSignC, mux(notCDom_completeCancellation, roundingMode_min, (io_fromPreMul_signProd ^ _sigSum_T_3[2])))
    io_rawOut_sign <= (_io_rawout_sign_19 | (((~notNaN_isInfOut) & (~notNaN_addZeros)) & _io_rawout_sign_20))
    io_rawOut_sExp <= mux(io_fromPreMul_CIsDominant, (io_fromPreMul_sExpSum - cat(lit(0, width: 9), io_fromPreMul_doSubMags)), (io_fromPreMul_sExpSum - cat(lit(0, width: 4), notCDom_normDistReduced2, lit(0, width: 1))))
    _io_rawout_sig_21 = cat(
      reduce_or(self.CDom_absSigSum[20..17]), reduce_or(self.CDom_absSigSum[16..13]),
      reduce_or(self.CDom_absSigSum[12..9]), reduce_or(self.CDom_absSigSum[8..5]),
      reduce_or(self.CDom_absSigSum[4..1]), self.CDom_absSigSum[0]
    )
    _io_rawout_sig_22 = cat(
      self.CDom_reduced4SigExtra_shift[1], self.CDom_reduced4SigExtra_shift[2],
      self.CDom_reduced4SigExtra_shift[3], self.CDom_reduced4SigExtra_shift[4],
      self.CDom_reduced4SigExtra_shift[5], self.CDom_reduced4SigExtra_shift[6]
    )
    _io_rawout_sig_23 = mux(io_fromPreMul_doSubMags, (io_mulAddResult[23..0] != lit(0xffffff, width: 24)), reduce_or(io_mulAddResult[24..0]))
    _io_rawout_sig_24 = (reduce_or(cat(_CDom_mainSig_T[23..21], (_io_rawout_sig_21 & _io_rawout_sig_22))) | _io_rawout_sig_23)
    _io_rawout_sig_25 = cat(
      reduce_or(cat(reduce_or(notCDom_absSigSum[23..22]), reduce_or(notCDom_absSigSum[21..20]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[19..18]), reduce_or(notCDom_absSigSum[17..16]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[15..14]), reduce_or(notCDom_absSigSum[13..12]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[11..10]), reduce_or(notCDom_absSigSum[9..8]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[7..6]), reduce_or(notCDom_absSigSum[5..4]))),
      reduce_or(cat(reduce_or(notCDom_absSigSum[3..2]), reduce_or(notCDom_absSigSum[1..0])))
    )
    _io_rawout_sig_26 = cat(
      notCDom_reduced4SigExtra_shift[1], notCDom_reduced4SigExtra_shift[2],
      notCDom_reduced4SigExtra_shift[3], notCDom_reduced4SigExtra_shift[4],
      notCDom_reduced4SigExtra_shift[5], notCDom_reduced4SigExtra_shift[6]
    )
    _io_rawout_sig_27 = cat(
      _notCDom_mainSig_T[51..26],
      reduce_or(cat(_notCDom_mainSig_T[25..23], (_io_rawout_sig_25 & _io_rawout_sig_26)))
    )
    io_rawOut_sig <= mux(io_fromPreMul_CIsDominant, cat(_CDom_mainSig_T[49..24], _io_rawout_sig_24), _io_rawout_sig_27)
  end
end
