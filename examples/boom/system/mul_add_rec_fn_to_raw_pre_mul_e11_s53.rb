# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/MulAddRecFNToRaw_preMul_e11_s53.sv:2 (fixed configuration)
class MulAddRecFnToRawPreMulE11S53 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "MulAddRecFNToRaw_preMul_e11_s53"
  end

  input :io_op, width: 2
  input :io_a, width: 65
  input :io_b, width: 65
  input :io_c, width: 65
  output :io_mulAddA, width: 53
  output :io_mulAddB, width: 53
  output :io_mulAddC, width: 106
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
  output :io_toPostMul_sExpSum, width: 13
  output :io_toPostMul_doSubMags
  output :io_toPostMul_CIsDominant
  output :io_toPostMul_CDom_CAlignDist, width: 6
  output :io_toPostMul_highAlignedSigC, width: 55
  output :io_toPostMul_bit0AlignedSigC

  wire :rawA_isNaN
  wire :rawB_isNaN
  wire :rawC_isNaN
  wire :signProd
  wire :_sExpAlignedProd_T_1, width: 14
  wire :doSubMags
  wire :_sNatCAlignDist_T, width: 14
  wire :isMinCAlign
  wire :CIsDominant
  wire :CAlignDist, width: 8
  wire :mainAlignedSigC, width: 165
  wire :reduced4CExtra_shift, width: 65
  wire :_GEN, width: 13

  behavior do
    rawA_isNaN <= (reduce_and(io_a[63..62]) & io_a[61])
    rawB_isNaN <= (reduce_and(io_b[63..62]) & io_b[61])
    rawC_isNaN <= (reduce_and(io_c[63..62]) & io_c[61])
    signProd <= ((io_a[64] ^ io_b[64]) ^ io_op[1])
    _sExpAlignedProd_T_1 <= ((cat(lit(0, width: 2), io_a[63..52]) + cat(lit(0, width: 2), io_b[63..52])).resize(14) - lit(0x7c8, width: 14))
    doSubMags <= ((signProd ^ io_c[64]) ^ io_op[0])
    _sNatCAlignDist_T <= (_sExpAlignedProd_T_1 - cat(lit(0, width: 2), io_c[63..52]))
    isMinCAlign <= (((~reduce_or(io_a[63..61])) | (~reduce_or(io_b[63..61]))) | _sNatCAlignDist_T.slt(lit(0, width: 14)))
    self.CIsDominant <= (reduce_or(io_c[63..61]) & (isMinCAlign | (_sNatCAlignDist_T[12..0] < lit(54, width: 13))))
    _caligndist_1 = mux((_sNatCAlignDist_T[12..0] < lit(161, width: 13)), _sNatCAlignDist_T[7..0], lit(161, width: 8))
    self.CAlignDist <= mux(isMinCAlign, lit(0, width: 8), _caligndist_1)
    _mainalignedsigc_2 = mux(doSubMags, cat(lit(1, width: 1), (~reduce_or(io_c[63..61])), (~io_c[51..0])), cat(lit(0, width: 1), reduce_or(io_c[63..61]), io_c[51..0]))
    mainAlignedSigC <= cat(_mainalignedsigc_2, doSubMags.replicate(111)).shrs(self.CAlignDist)
    reduced4CExtra_shift <= lit(0x10000000000000000, width: 65).shrs(self.CAlignDist[7..2])
    __gen_3 = cat(
      reduce_or(io_c[51..48]), reduce_or(io_c[47..44]), reduce_or(io_c[43..40]),
      reduce_or(io_c[39..36]), reduce_or(io_c[35..32]), reduce_or(io_c[31..28]),
      reduce_or(io_c[27..24]), reduce_or(io_c[23..20]), reduce_or(io_c[19..16]),
      reduce_or(io_c[15..12]), reduce_or(io_c[11..8]), reduce_or(io_c[7..4]), reduce_or(io_c[3..0])
    )
    __gen_4 = cat(
      reduced4CExtra_shift[24], reduced4CExtra_shift[25], reduced4CExtra_shift[26],
      reduced4CExtra_shift[27], reduced4CExtra_shift[28], reduced4CExtra_shift[29],
      reduced4CExtra_shift[30], reduced4CExtra_shift[31], reduced4CExtra_shift[32],
      reduced4CExtra_shift[33], reduced4CExtra_shift[34], reduced4CExtra_shift[35],
      reduced4CExtra_shift[36]
    )
    _GEN <= (__gen_3 & __gen_4)
    io_mulAddA <= cat(reduce_or(io_a[63..61]), io_a[51..0])
    io_mulAddB <= cat(reduce_or(io_b[63..61]), io_b[51..0])
    io_mulAddC <= mainAlignedSigC[108..3]
    io_toPostMul_isSigNaNAny <= (((rawA_isNaN & (~io_a[51])) | (rawB_isNaN & (~io_b[51]))) | (rawC_isNaN & (~io_c[51])))
    io_toPostMul_isNaNAOrB <= (rawA_isNaN | rawB_isNaN)
    io_toPostMul_isInfA <= (reduce_and(io_a[63..62]) & (~io_a[61]))
    io_toPostMul_isZeroA <= (~reduce_or(io_a[63..61]))
    io_toPostMul_isInfB <= (reduce_and(io_b[63..62]) & (~io_b[61]))
    io_toPostMul_isZeroB <= (~reduce_or(io_b[63..61]))
    io_toPostMul_signProd <= signProd
    io_toPostMul_isNaNC <= rawC_isNaN
    io_toPostMul_isInfC <= (reduce_and(io_c[63..62]) & (~io_c[61]))
    io_toPostMul_isZeroC <= (~reduce_or(io_c[63..61]))
    io_toPostMul_sExpSum <= mux(self.CIsDominant, cat(lit(0, width: 1), io_c[63..52]), (_sExpAlignedProd_T_1[12..0] - lit(53, width: 13)))
    io_toPostMul_doSubMags <= doSubMags
    io_toPostMul_CIsDominant <= self.CIsDominant
    io_toPostMul_CDom_CAlignDist <= self.CAlignDist[5..0]
    io_toPostMul_highAlignedSigC <= mainAlignedSigC[163..109]
    io_toPostMul_bit0AlignedSigC <= mux(doSubMags, (reduce_and(mainAlignedSigC[2..0]) & (_GEN == lit(0, width: 13))), reduce_or(cat(mainAlignedSigC[2..0], _GEN)))
  end
end
