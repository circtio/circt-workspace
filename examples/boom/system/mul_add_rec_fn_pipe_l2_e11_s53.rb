# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/MulAddRecFNPipe_l2_e11_s53.sv:46 (fixed configuration)
class MulAddRecFnPipeL2E11S53 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "MulAddRecFNPipe_l2_e11_s53"
  end

  input :clock
  input :reset
  input :io_validin
  input :io_op, width: 2
  input :io_a, width: 65
  input :io_b, width: 65
  input :io_c, width: 65
  input :io_roundingMode, width: 3
  output :io_out, width: 65
  output :io_exceptionFlags, width: 5
  output :io_validout

  wire :_mulAddRecFNToRaw_postMul_io_invalidExc
  wire :_mulAddRecFNToRaw_postMul_io_rawOut_isNaN
  wire :_mulAddRecFNToRaw_postMul_io_rawOut_isInf
  wire :_mulAddRecFNToRaw_postMul_io_rawOut_isZero
  wire :_mulAddRecFNToRaw_postMul_io_rawOut_sign
  wire :_mulAddRecFNToRaw_postMul_io_rawOut_sExp, width: 13
  wire :_mulAddRecFNToRaw_postMul_io_rawOut_sig, width: 56
  wire :_mulAddRecFNToRaw_preMul_io_mulAddA, width: 53
  wire :_mulAddRecFNToRaw_preMul_io_mulAddB, width: 53
  wire :_mulAddRecFNToRaw_preMul_io_mulAddC, width: 106
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_isSigNaNAny
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_isNaNAOrB
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_isInfA
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_isZeroA
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_isInfB
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_isZeroB
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_signProd
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_isNaNC
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_isInfC
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_isZeroC
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_sExpSum, width: 13
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_doSubMags
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_CIsDominant
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_CDom_CAlignDist, width: 6
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_highAlignedSigC, width: 55
  wire :_mulAddRecFNToRaw_preMul_io_toPostMul_bit0AlignedSigC
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isSigNaNAny
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isNaNAOrB
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfA
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroA
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfB
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroB
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_signProd
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isNaNC
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfC
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroC
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_sExpSum, width: 13
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_doSubMags
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_CIsDominant
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_CDom_CAlignDist, width: 6
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_highAlignedSigC, width: 55
  wire :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_bit0AlignedSigC
  wire :mulAddRecFNToRaw_postMul_io_mulAddResult_pipe_b, width: 107
  wire :mulAddRecFNToRaw_postMul_io_roundingMode_pipe_b, width: 3
  wire :roundingMode_stage0_pipe_b, width: 3
  wire :valid_stage0_pipe_v
  wire :roundRawFNToRecFN_io_invalidExc_pipe_b
  wire :roundRawFNToRecFN_io_in_pipe_b_isNaN
  wire :roundRawFNToRecFN_io_in_pipe_b_isInf
  wire :roundRawFNToRecFN_io_in_pipe_b_isZero
  wire :roundRawFNToRecFN_io_in_pipe_b_sign
  wire :roundRawFNToRecFN_io_in_pipe_b_sExp, width: 13
  wire :roundRawFNToRecFN_io_in_pipe_b_sig, width: 56
  wire :roundRawFNToRecFN_io_roundingMode_pipe_b, width: 3
  wire :io_validout_pipe_v

  instance :mulAddRecFNToRaw_preMul, MulAddRecFnToRawPreMulE11S53
  port :io_op => [:mulAddRecFNToRaw_preMul, :io_op]
  port :io_a => [:mulAddRecFNToRaw_preMul, :io_a]
  port :io_b => [:mulAddRecFNToRaw_preMul, :io_b]
  port :io_c => [:mulAddRecFNToRaw_preMul, :io_c]
  port [:mulAddRecFNToRaw_preMul, :io_mulAddA] => :_mulAddRecFNToRaw_preMul_io_mulAddA
  port [:mulAddRecFNToRaw_preMul, :io_mulAddB] => :_mulAddRecFNToRaw_preMul_io_mulAddB
  port [:mulAddRecFNToRaw_preMul, :io_mulAddC] => :_mulAddRecFNToRaw_preMul_io_mulAddC
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_isSigNaNAny] => :_mulAddRecFNToRaw_preMul_io_toPostMul_isSigNaNAny
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_isNaNAOrB] => :_mulAddRecFNToRaw_preMul_io_toPostMul_isNaNAOrB
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_isInfA] => :_mulAddRecFNToRaw_preMul_io_toPostMul_isInfA
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_isZeroA] => :_mulAddRecFNToRaw_preMul_io_toPostMul_isZeroA
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_isInfB] => :_mulAddRecFNToRaw_preMul_io_toPostMul_isInfB
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_isZeroB] => :_mulAddRecFNToRaw_preMul_io_toPostMul_isZeroB
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_signProd] => :_mulAddRecFNToRaw_preMul_io_toPostMul_signProd
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_isNaNC] => :_mulAddRecFNToRaw_preMul_io_toPostMul_isNaNC
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_isInfC] => :_mulAddRecFNToRaw_preMul_io_toPostMul_isInfC
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_isZeroC] => :_mulAddRecFNToRaw_preMul_io_toPostMul_isZeroC
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_sExpSum] => :_mulAddRecFNToRaw_preMul_io_toPostMul_sExpSum
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_doSubMags] => :_mulAddRecFNToRaw_preMul_io_toPostMul_doSubMags
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_CIsDominant] => :_mulAddRecFNToRaw_preMul_io_toPostMul_CIsDominant
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_CDom_CAlignDist] => :_mulAddRecFNToRaw_preMul_io_toPostMul_CDom_CAlignDist
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_highAlignedSigC] => :_mulAddRecFNToRaw_preMul_io_toPostMul_highAlignedSigC
  port [:mulAddRecFNToRaw_preMul, :io_toPostMul_bit0AlignedSigC] => :_mulAddRecFNToRaw_preMul_io_toPostMul_bit0AlignedSigC

  instance :mulAddRecFNToRaw_postMul, MulAddRecFnToRawPostMulE11S53
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isSigNaNAny => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_isSigNaNAny]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isNaNAOrB => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_isNaNAOrB]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfA => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_isInfA]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroA => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_isZeroA]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfB => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_isInfB]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroB => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_isZeroB]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_signProd => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_signProd]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isNaNC => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_isNaNC]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfC => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_isInfC]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroC => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_isZeroC]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_sExpSum => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_sExpSum]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_doSubMags => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_doSubMags]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_CIsDominant => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_CIsDominant]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_CDom_CAlignDist => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_CDom_CAlignDist]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_highAlignedSigC => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_highAlignedSigC]
  port :mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_bit0AlignedSigC => [:mulAddRecFNToRaw_postMul, :io_fromPreMul_bit0AlignedSigC]
  port :mulAddRecFNToRaw_postMul_io_mulAddResult_pipe_b => [:mulAddRecFNToRaw_postMul, :io_mulAddResult]
  port :mulAddRecFNToRaw_postMul_io_roundingMode_pipe_b => [:mulAddRecFNToRaw_postMul, :io_roundingMode]
  port [:mulAddRecFNToRaw_postMul, :io_invalidExc] => :_mulAddRecFNToRaw_postMul_io_invalidExc
  port [:mulAddRecFNToRaw_postMul, :io_rawOut_isNaN] => :_mulAddRecFNToRaw_postMul_io_rawOut_isNaN
  port [:mulAddRecFNToRaw_postMul, :io_rawOut_isInf] => :_mulAddRecFNToRaw_postMul_io_rawOut_isInf
  port [:mulAddRecFNToRaw_postMul, :io_rawOut_isZero] => :_mulAddRecFNToRaw_postMul_io_rawOut_isZero
  port [:mulAddRecFNToRaw_postMul, :io_rawOut_sign] => :_mulAddRecFNToRaw_postMul_io_rawOut_sign
  port [:mulAddRecFNToRaw_postMul, :io_rawOut_sExp] => :_mulAddRecFNToRaw_postMul_io_rawOut_sExp
  port [:mulAddRecFNToRaw_postMul, :io_rawOut_sig] => :_mulAddRecFNToRaw_postMul_io_rawOut_sig

  instance :roundRawFNToRecFN, RoundRawFnToRecFnE11S53
  port :roundRawFNToRecFN_io_invalidExc_pipe_b => [:roundRawFNToRecFN, :io_invalidExc]
  port :roundRawFNToRecFN_io_in_pipe_b_isNaN => [:roundRawFNToRecFN, :io_in_isNaN]
  port :roundRawFNToRecFN_io_in_pipe_b_isInf => [:roundRawFNToRecFN, :io_in_isInf]
  port :roundRawFNToRecFN_io_in_pipe_b_isZero => [:roundRawFNToRecFN, :io_in_isZero]
  port :roundRawFNToRecFN_io_in_pipe_b_sign => [:roundRawFNToRecFN, :io_in_sign]
  port :roundRawFNToRecFN_io_in_pipe_b_sExp => [:roundRawFNToRecFN, :io_in_sExp]
  port :roundRawFNToRecFN_io_in_pipe_b_sig => [:roundRawFNToRecFN, :io_in_sig]
  port :roundRawFNToRecFN_io_roundingMode_pipe_b => [:roundRawFNToRecFN, :io_roundingMode]
  port [:roundRawFNToRecFN, :io_out] => :io_out
  port [:roundRawFNToRecFN, :io_exceptionFlags] => :io_exceptionFlags

  sequential clock: :clock do
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isSigNaNAny <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_isSigNaNAny, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isSigNaNAny)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isNaNAOrB <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_isNaNAOrB, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isNaNAOrB)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfA <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_isInfA, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfA)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroA <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_isZeroA, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroA)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfB <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_isInfB, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfB)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroB <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_isZeroB, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroB)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_signProd <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_signProd, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_signProd)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isNaNC <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_isNaNC, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isNaNC)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfC <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_isInfC, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isInfC)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroC <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_isZeroC, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_isZeroC)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_sExpSum <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_sExpSum, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_sExpSum)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_doSubMags <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_doSubMags, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_doSubMags)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_CIsDominant <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_CIsDominant, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_CIsDominant)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_CDom_CAlignDist <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_CDom_CAlignDist, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_CDom_CAlignDist)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_highAlignedSigC <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_highAlignedSigC, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_highAlignedSigC)
    mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_bit0AlignedSigC <= mux(io_validin, _mulAddRecFNToRaw_preMul_io_toPostMul_bit0AlignedSigC, mulAddRecFNToRaw_postMul_io_fromPreMul_pipe_b_bit0AlignedSigC)
    _muladdrecfntoraw_postmul_io_muladdresult_pipe_b_1 = (cat(lit(0, width: 53), _mulAddRecFNToRaw_preMul_io_mulAddA) * cat(lit(0, width: 53), _mulAddRecFNToRaw_preMul_io_mulAddB)).resize(106)
    _muladdrecfntoraw_postmul_io_muladdresult_pipe_b_2 = (cat(lit(0, width: 1), _muladdrecfntoraw_postmul_io_muladdresult_pipe_b_1) + cat(lit(0, width: 1), _mulAddRecFNToRaw_preMul_io_mulAddC)).resize(107)
    mulAddRecFNToRaw_postMul_io_mulAddResult_pipe_b <= mux(io_validin, _muladdrecfntoraw_postmul_io_muladdresult_pipe_b_2, mulAddRecFNToRaw_postMul_io_mulAddResult_pipe_b)
    mulAddRecFNToRaw_postMul_io_roundingMode_pipe_b <= mux(io_validin, io_roundingMode, mulAddRecFNToRaw_postMul_io_roundingMode_pipe_b)
    roundingMode_stage0_pipe_b <= mux(io_validin, io_roundingMode, roundingMode_stage0_pipe_b)
    roundRawFNToRecFN_io_invalidExc_pipe_b <= mux(valid_stage0_pipe_v, _mulAddRecFNToRaw_postMul_io_invalidExc, roundRawFNToRecFN_io_invalidExc_pipe_b)
    roundRawFNToRecFN_io_in_pipe_b_isNaN <= mux(valid_stage0_pipe_v, _mulAddRecFNToRaw_postMul_io_rawOut_isNaN, roundRawFNToRecFN_io_in_pipe_b_isNaN)
    roundRawFNToRecFN_io_in_pipe_b_isInf <= mux(valid_stage0_pipe_v, _mulAddRecFNToRaw_postMul_io_rawOut_isInf, roundRawFNToRecFN_io_in_pipe_b_isInf)
    roundRawFNToRecFN_io_in_pipe_b_isZero <= mux(valid_stage0_pipe_v, _mulAddRecFNToRaw_postMul_io_rawOut_isZero, roundRawFNToRecFN_io_in_pipe_b_isZero)
    roundRawFNToRecFN_io_in_pipe_b_sign <= mux(valid_stage0_pipe_v, _mulAddRecFNToRaw_postMul_io_rawOut_sign, roundRawFNToRecFN_io_in_pipe_b_sign)
    roundRawFNToRecFN_io_in_pipe_b_sExp <= mux(valid_stage0_pipe_v, _mulAddRecFNToRaw_postMul_io_rawOut_sExp, roundRawFNToRecFN_io_in_pipe_b_sExp)
    roundRawFNToRecFN_io_in_pipe_b_sig <= mux(valid_stage0_pipe_v, _mulAddRecFNToRaw_postMul_io_rawOut_sig, roundRawFNToRecFN_io_in_pipe_b_sig)
    roundRawFNToRecFN_io_roundingMode_pipe_b <= mux(valid_stage0_pipe_v, roundingMode_stage0_pipe_b, roundRawFNToRecFN_io_roundingMode_pipe_b)
    valid_stage0_pipe_v <= mux(reset, lit(0, width: 1), io_validin)
    io_validout_pipe_v <= mux(reset, lit(0, width: 1), valid_stage0_pipe_v)
  end

  behavior do
    io_validout <= io_validout_pipe_v
  end
end
