# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/MulAddRecFNToRaw_preMul_e8_s24.sv:2 (fixed configuration)
class MulAddRecFnToRawPreMulE8S24 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "MulAddRecFNToRaw_preMul_e8_s24"
  end

  input :io_op, width: 2
  input :io_a, width: 33
  input :io_b, width: 33
  input :io_c, width: 33
  output :io_mulAddA, width: 24
  output :io_mulAddB, width: 24
  output :io_mulAddC, width: 48
  output :io_toPostMul_isSigNaNAny
  output :io_toPostMul_isNaNAOrB
  output :io_toPostMul_isInfA
  output :io_toPostMul_isZeroA
  output :io_toPostMul_isInfB
  output :io_toPostMul_isZeroB
  output :io_toPostMul_signProd
  output :io_toPostMul_isNaNC
  output :io_toPostMul_isInfC
  output :io_toPostMul_isZeroC
  output :io_toPostMul_sExpSum, width: 10
  output :io_toPostMul_doSubMags
  output :io_toPostMul_CIsDominant
  output :io_toPostMul_CDom_CAlignDist, width: 5
  output :io_toPostMul_highAlignedSigC, width: 26
  output :io_toPostMul_bit0AlignedSigC

  wire :rawA_isNaN
  wire :rawB_isNaN
  wire :rawC_isNaN
  wire :signProd
  wire :_sExpAlignedProd_T_1, width: 11
  wire :doSubMags
  wire :_sNatCAlignDist_T, width: 11
  wire :isMinCAlign
  wire :CIsDominant
  wire :CAlignDist, width: 7
  wire :mainAlignedSigC, width: 78
  wire :reduced4CExtra_shift, width: 33
  wire :_GEN, width: 6

  behavior do
    rawA_isNaN <= (reduce_and(io_a[31..30]) & io_a[29])
    rawB_isNaN <= (reduce_and(io_b[31..30]) & io_b[29])
    rawC_isNaN <= (reduce_and(io_c[31..30]) & io_c[29])
    signProd <= ((io_a[32] ^ io_b[32]) ^ io_op[1])
    _sExpAlignedProd_T_1 <= ((cat(lit(0, width: 2), io_a[31..23]) + cat(lit(0, width: 2), io_b[31..23])).resize(11) - lit(229, width: 11))
    doSubMags <= ((signProd ^ io_c[32]) ^ io_op[0])
    _sNatCAlignDist_T <= (_sExpAlignedProd_T_1 - cat(lit(0, width: 2), io_c[31..23]))
    isMinCAlign <= (((~reduce_or(io_a[31..29])) | (~reduce_or(io_b[31..29]))) | _sNatCAlignDist_T.slt(lit(0, width: 11)))
    self.CIsDominant <= (reduce_or(io_c[31..29]) & (isMinCAlign | (_sNatCAlignDist_T[9..0] < lit(25, width: 10))))
    self.CAlignDist <= mux(isMinCAlign, lit(0, width: 7), mux((_sNatCAlignDist_T[9..0] < lit(74, width: 10)), _sNatCAlignDist_T[6..0], lit(74, width: 7)))
    _mainalignedsigc_1 = mux(doSubMags, cat(lit(1, width: 1), (~reduce_or(io_c[31..29])), (~io_c[22..0])), cat(lit(0, width: 1), reduce_or(io_c[31..29]), io_c[22..0]))
    mainAlignedSigC <= cat(_mainalignedsigc_1, doSubMags.replicate(53)).shrs(self.CAlignDist)
    reduced4CExtra_shift <= lit(0x100000000, width: 33).shrs(self.CAlignDist[6..2])
    __gen_2 = cat(
      reduce_or(io_c[21..18]), reduce_or(io_c[17..14]), reduce_or(io_c[13..10]),
      reduce_or(io_c[9..6]), reduce_or(io_c[5..2]), reduce_or(io_c[1..0])
    )
    __gen_3 = cat(
      reduced4CExtra_shift[14], reduced4CExtra_shift[15], reduced4CExtra_shift[16],
      reduced4CExtra_shift[17], reduced4CExtra_shift[18], reduced4CExtra_shift[19]
    )
    _GEN <= (__gen_2 & __gen_3)
    io_mulAddA <= cat(reduce_or(io_a[31..29]), io_a[22..0])
    io_mulAddB <= cat(reduce_or(io_b[31..29]), io_b[22..0])
    io_mulAddC <= mainAlignedSigC[50..3]
    io_toPostMul_isSigNaNAny <= (((rawA_isNaN & (~io_a[22])) | (rawB_isNaN & (~io_b[22]))) | (rawC_isNaN & (~io_c[22])))
    io_toPostMul_isNaNAOrB <= (rawA_isNaN | rawB_isNaN)
    io_toPostMul_isInfA <= (reduce_and(io_a[31..30]) & (~io_a[29]))
    io_toPostMul_isZeroA <= (~reduce_or(io_a[31..29]))
    io_toPostMul_isInfB <= (reduce_and(io_b[31..30]) & (~io_b[29]))
    io_toPostMul_isZeroB <= (~reduce_or(io_b[31..29]))
    io_toPostMul_signProd <= signProd
    io_toPostMul_isNaNC <= rawC_isNaN
    io_toPostMul_isInfC <= (reduce_and(io_c[31..30]) & (~io_c[29]))
    io_toPostMul_isZeroC <= (~reduce_or(io_c[31..29]))
    io_toPostMul_sExpSum <= mux(self.CIsDominant, cat(lit(0, width: 1), io_c[31..23]), (_sExpAlignedProd_T_1[9..0] - lit(24, width: 10)))
    io_toPostMul_doSubMags <= doSubMags
    io_toPostMul_CIsDominant <= self.CIsDominant
    io_toPostMul_CDom_CAlignDist <= self.CAlignDist[4..0]
    io_toPostMul_highAlignedSigC <= mainAlignedSigC[76..51]
    io_toPostMul_bit0AlignedSigC <= mux(doSubMags, (reduce_and(mainAlignedSigC[2..0]) & (_GEN == lit(0, width: 6))), reduce_or(cat(mainAlignedSigC[2..0], _GEN)))
  end
end
