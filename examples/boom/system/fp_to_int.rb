# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FPToInt.sv:46 (fixed configuration)
class FpToInt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "FPToInt"
  end

  input :clock
  input :io_in_valid
  input :io_in_bits_ren2
  input :io_in_bits_typeTagOut, width: 2
  input :io_in_bits_wflags
  input :io_in_bits_rm, width: 3
  input :io_in_bits_typ, width: 2
  input :io_in_bits_fmt, width: 2
  input :io_in_bits_in1, width: 65
  input :io_in_bits_in2, width: 65
  output :io_out_bits_lt
  output :io_out_bits_toint, width: 64
  output :io_out_bits_exc, width: 5

  wire :toint, width: 64
  wire :_narrow_io_signedOut_T
  wire :intType
  wire :_narrow_io_intExceptionFlags, width: 3
  wire :_conv_io_out, width: 64
  wire :_conv_io_intExceptionFlags, width: 3
  wire :_dcmp_io_lt
  wire :_dcmp_io_eq
  wire :_dcmp_io_exceptionFlags, width: 5
  wire :in_ren2
  wire :in_typeTagOut, width: 2
  wire :in_wflags
  wire :in_rm, width: 3
  wire :in_typ, width: 2
  wire :in_fmt, width: 2
  wire :in_in1, width: 65
  wire :in_in2, width: 65
  wire :toint_ieee_unrecoded_rawIn_sExp, width: 13
  wire :_toint_ieee_unrecoded_denormFract_T_1, width: 53
  wire :_toint_ieee_prevUnrecoded_rawIn_isSpecial_T, width: 2
  wire :toint_ieee_prevUnrecoded_rawIn_isInf
  wire :toint_ieee_prevUnrecoded_isSubnormal
  wire :_toint_ieee_prevUnrecoded_denormFract_T_1, width: 24
  wire :toint_ieee_unrecoded_rawIn_1_isInf
  wire :toint_ieee_unrecoded_isSubnormal_1
  wire :_toint_ieee_unrecoded_denormFract_T_3, width: 53
  wire :toint_ieee_unrecoded_fractOut_1, width: 52
  wire :_toint_ieee_prevUnrecoded_rawIn_isSpecial_T_1, width: 2
  wire :toint_ieee_prevUnrecoded_rawIn_1_isInf
  wire :toint_ieee_prevUnrecoded_isSubnormal_1
  wire :_toint_ieee_prevUnrecoded_denormFract_T_3, width: 24
  wire :toint_ieee, width: 64
  wire :_classify_out_expOut_commonCase_T, width: 9
  wire :classify_out_expOut, width: 9
  wire :_classify_out_isNormal_T
  wire :classify_out_isSubnormal
  wire :classify_out_isNormal
  wire :classify_out_isZero
  wire :classify_out_isInf
  wire :_classify_out_isNormal_T_4
  wire :classify_out_isSubnormal_1
  wire :classify_out_isNormal_1
  wire :classify_out_isZero_1
  wire :classify_out_isInf_1
  wire :excSign
  wire :invalid
  wire :dcmp_io_signaling
  wire :conv_io_signedOut
  wire :narrow_io_signedOut

  instance :dcmp, CompareRecFn
  port :in_in1 => [:dcmp, :io_a]
  port :in_in2 => [:dcmp, :io_b]
  port :dcmp_io_signaling => [:dcmp, :io_signaling]
  port [:dcmp, :io_lt] => :_dcmp_io_lt
  port [:dcmp, :io_eq] => :_dcmp_io_eq
  port [:dcmp, :io_exceptionFlags] => :_dcmp_io_exceptionFlags

  instance :conv, RecFnToInE11S53I64
  port :in_in1 => [:conv, :io_in]
  port :in_rm => [:conv, :io_roundingMode]
  port :conv_io_signedOut => [:conv, :io_signedOut]
  port [:conv, :io_out] => :_conv_io_out
  port [:conv, :io_intExceptionFlags] => :_conv_io_intExceptionFlags

  instance :narrow, RecFnToInE11S53I32
  port :in_in1 => [:narrow, :io_in]
  port :in_rm => [:narrow, :io_roundingMode]
  port :narrow_io_signedOut => [:narrow, :io_signedOut]
  port [:narrow, :io_intExceptionFlags] => :_narrow_io_intExceptionFlags

  sequential clock: :clock do
    in_ren2 <= mux(io_in_valid, io_in_bits_ren2, in_ren2)
    in_typeTagOut <= mux(io_in_valid, io_in_bits_typeTagOut, in_typeTagOut)
    in_wflags <= mux(io_in_valid, io_in_bits_wflags, in_wflags)
    in_rm <= mux(io_in_valid, io_in_bits_rm, in_rm)
    in_typ <= mux(io_in_valid, io_in_bits_typ, in_typ)
    in_fmt <= mux(io_in_valid, io_in_bits_fmt, in_fmt)
    in_in1 <= mux(io_in_valid, io_in_bits_in1, in_in1)
    in_in2 <= mux(io_in_valid, io_in_bits_in2, in_in2)
  end

  behavior do
    toint_ieee_unrecoded_rawIn_sExp <= cat(lit(0, width: 1), in_in1[63..52])
    _toint_ieee_unrecoded_denormFract_T_1 <= (cat(lit(0, width: 1), reduce_or(in_in1[63..61]), in_in1[51..1]) >> (lit(1, width: 6) - in_in1[57..52]))
    _toint_ieee_prevUnrecoded_rawIn_isSpecial_T <= cat(in_in1[52], in_in1[30])
    toint_ieee_prevUnrecoded_rawIn_isInf <= (reduce_and(_toint_ieee_prevUnrecoded_rawIn_isSpecial_T) & (~in_in1[29]))
    toint_ieee_prevUnrecoded_isSubnormal <= cat(lit(0, width: 1), in_in1[52], in_in1[30..23]).slt(lit(130, width: 10))
    _toint_ieee_prevUnrecoded_denormFract_T_1 <= (cat(lit(0, width: 1), reduce_or(cat(in_in1[52], in_in1[30..29])), in_in1[22..1]) >> (lit(1, width: 5) - in_in1[27..23]))
    toint_ieee_unrecoded_rawIn_1_isInf <= (reduce_and(in_in1[63..62]) & (~in_in1[61]))
    toint_ieee_unrecoded_isSubnormal_1 <= toint_ieee_unrecoded_rawIn_sExp.slt(lit(0x402, width: 13))
    _toint_ieee_unrecoded_denormFract_T_3 <= (cat(lit(0, width: 1), reduce_or(in_in1[63..61]), in_in1[51..1]) >> (lit(1, width: 6) - in_in1[57..52]))
    toint_ieee_unrecoded_fractOut_1 <= mux(toint_ieee_unrecoded_isSubnormal_1, _toint_ieee_unrecoded_denormFract_T_3[51..0], mux(toint_ieee_unrecoded_rawIn_1_isInf, lit(0, width: 52), in_in1[51..0]))
    _toint_ieee_prevUnrecoded_rawIn_isSpecial_T_1 <= cat(in_in1[52], in_in1[30])
    toint_ieee_prevUnrecoded_rawIn_1_isInf <= (reduce_and(_toint_ieee_prevUnrecoded_rawIn_isSpecial_T_1) & (~in_in1[29]))
    toint_ieee_prevUnrecoded_isSubnormal_1 <= cat(lit(0, width: 1), in_in1[52], in_in1[30..23]).slt(lit(130, width: 10))
    _toint_ieee_prevUnrecoded_denormFract_T_3 <= (cat(lit(0, width: 1), reduce_or(cat(in_in1[52], in_in1[30..29])), in_in1[22..1]) >> (lit(1, width: 5) - in_in1[27..23]))
    _toint_ieee_1 = mux(toint_ieee_unrecoded_isSubnormal_1, lit(0, width: 11), (in_in1[62..52] + lit(0x3ff, width: 11)).resize(11))
    _toint_ieee_2 = (_toint_ieee_1 | ((reduce_and(in_in1[63..62]) & in_in1[61]) | toint_ieee_unrecoded_rawIn_1_isInf).replicate(11))
    _toint_ieee_3 = mux(toint_ieee_prevUnrecoded_isSubnormal_1, lit(0, width: 8), (in_in1[30..23] + lit(127, width: 8)).resize(8))
    _toint_ieee_4 = ((reduce_and(_toint_ieee_prevUnrecoded_rawIn_isSpecial_T_1) & in_in1[29]) | toint_ieee_prevUnrecoded_rawIn_1_isInf)
    _toint_ieee_5 = mux(toint_ieee_prevUnrecoded_isSubnormal_1, _toint_ieee_prevUnrecoded_denormFract_T_3[22..0], mux(toint_ieee_prevUnrecoded_rawIn_1_isInf, lit(0, width: 23), in_in1[22..0]))
    _toint_ieee_6 = mux(reduce_and(in_in1[63..61]), cat(in_in1[31], (_toint_ieee_3 | _toint_ieee_4.replicate(8)), _toint_ieee_5), toint_ieee_unrecoded_fractOut_1[31..0])
    _toint_ieee_7 = mux(toint_ieee_prevUnrecoded_isSubnormal, lit(0, width: 8), (in_in1[30..23] + lit(127, width: 8)).resize(8))
    _toint_ieee_8 = ((reduce_and(_toint_ieee_prevUnrecoded_rawIn_isSpecial_T) & in_in1[29]) | toint_ieee_prevUnrecoded_rawIn_isInf)
    _toint_ieee_9 = mux(toint_ieee_prevUnrecoded_isSubnormal, _toint_ieee_prevUnrecoded_denormFract_T_1[22..0], mux(toint_ieee_prevUnrecoded_rawIn_isInf, lit(0, width: 23), in_in1[22..0]))
    _toint_ieee_10 = mux(toint_ieee_unrecoded_rawIn_sExp.slt(lit(0x402, width: 13)), _toint_ieee_unrecoded_denormFract_T_1[31..0], mux((reduce_and(in_in1[63..62]) & (~in_in1[61])), lit(0, width: 32), in_in1[31..0]))
    _toint_ieee_11 = mux(reduce_and(in_in1[63..61]), cat(in_in1[31], (_toint_ieee_7 | _toint_ieee_8.replicate(8)), _toint_ieee_9), _toint_ieee_10)
    toint_ieee <= mux(in_typeTagOut[0], cat(in_in1[64], _toint_ieee_2, toint_ieee_unrecoded_fractOut_1[51..32], _toint_ieee_6), _toint_ieee_11.replicate(2))
    _classify_out_expOut_commonCase_T <= (in_in1[60..52] - lit(0x100, width: 9))
    classify_out_expOut <= mux(((in_in1[63..61] == lit(0, width: 3)) | (in_in1[63..61] > lit(5, width: 3))), cat(in_in1[63..61], _classify_out_expOut_commonCase_T[5..0]), _classify_out_expOut_commonCase_T)
    _classify_out_isNormal_T <= (classify_out_expOut[8..7] == lit(1, width: 2))
    classify_out_isSubnormal <= ((classify_out_expOut[8..6] == lit(1, width: 3)) | (_classify_out_isNormal_T & (classify_out_expOut[6..0] < lit(2, width: 7))))
    classify_out_isNormal <= ((_classify_out_isNormal_T & reduce_or(classify_out_expOut[6..1])) | (classify_out_expOut[8..7] == lit(2, width: 2)))
    classify_out_isZero <= (classify_out_expOut[8..6] == lit(0, width: 3))
    classify_out_isInf <= (reduce_and(classify_out_expOut[8..7]) & (~classify_out_expOut[6]))
    _classify_out_isNormal_T_4 <= (in_in1[63..62] == lit(1, width: 2))
    classify_out_isSubnormal_1 <= ((in_in1[63..61] == lit(1, width: 3)) | (_classify_out_isNormal_T_4 & (in_in1[61..52] < lit(2, width: 10))))
    classify_out_isNormal_1 <= ((_classify_out_isNormal_T_4 & reduce_or(in_in1[61..53])) | (in_in1[63..62] == lit(2, width: 2)))
    classify_out_isZero_1 <= (in_in1[63..61] == lit(0, width: 3))
    classify_out_isInf_1 <= (reduce_and(in_in1[63..62]) & (~in_in1[61]))
    intType <= mux(in_wflags, ((~in_ren2) & in_typ[1]), ((~in_rm[0]) & in_fmt[0]))
    _narrow_io_signedOut_T <= in_typ[0]
    excSign <= (in_in1[64] & (in_in1[63..61] != lit(7, width: 3)))
    invalid <= (_conv_io_intExceptionFlags[2] | _narrow_io_intExceptionFlags[1])
    _toint_12 = cat(
      toint_ieee[63..32], lit(0, width: 31),
      reduce_or(((~in_rm[1..0]) & cat(_dcmp_io_lt, _dcmp_io_eq)))
    )
    _toint_13 = mux(((~in_typ[1]) & invalid), cat(_conv_io_out[63..32], ((~_narrow_io_signedOut_T) == excSign), (~excSign).replicate(31)), _conv_io_out)
    _toint_14 = cat(
      (reduce_and(in_in1[63..61]) & in_in1[51]), (reduce_and(in_in1[63..61]) & (~in_in1[51])),
      (classify_out_isInf_1 & (~in_in1[64])), (classify_out_isNormal_1 & (~in_in1[64])),
      (classify_out_isSubnormal_1 & (~in_in1[64])), (classify_out_isZero_1 & (~in_in1[64])),
      (classify_out_isZero_1 & in_in1[64]), (classify_out_isSubnormal_1 & in_in1[64]),
      (classify_out_isNormal_1 & in_in1[64]), (classify_out_isInf_1 & in_in1[64])
    )
    _toint_15 = cat(
      (reduce_and(classify_out_expOut[8..6]) & in_in1[51]),
      (reduce_and(classify_out_expOut[8..6]) & (~in_in1[51])), (classify_out_isInf & (~in_in1[64])),
      (classify_out_isNormal & (~in_in1[64])), (classify_out_isSubnormal & (~in_in1[64])),
      (classify_out_isZero & (~in_in1[64])), (classify_out_isZero & in_in1[64]),
      (classify_out_isSubnormal & in_in1[64]), (classify_out_isNormal & in_in1[64]),
      (classify_out_isInf & in_in1[64])
    )
    _toint_16 = mux(in_rm[0], cat(toint_ieee[63..32], lit(0, width: 22), mux(in_typeTagOut[0], _toint_14, _toint_15)), toint_ieee)
    toint <= mux(in_wflags, mux(in_ren2, _toint_12, _toint_13), _toint_16)
    io_out_bits_lt <= (_dcmp_io_lt | (in_in1.slt(lit(0, width: 65)) & in_in2.sgt(lit(0x1ffffffffffffffff, width: 65))))
    io_out_bits_toint <= mux(intType, toint, cat(toint[31].replicate(32), toint[31..0]))
    _io_out_bits_exc_17 = cat(
      reduce_or(_conv_io_intExceptionFlags[2..1]), lit(0, width: 3), _conv_io_intExceptionFlags[0]
    )
    _io_out_bits_exc_18 = mux(in_typ[1], _io_out_bits_exc_17, cat(invalid, lit(0, width: 3), ((~invalid) & _conv_io_intExceptionFlags[0])))
    io_out_bits_exc <= mux(in_wflags, mux(in_ren2, _dcmp_io_exceptionFlags, _io_out_bits_exc_18), lit(0, width: 5))
    dcmp_io_signaling <= (~in_rm[1])
    conv_io_signedOut <= (~_narrow_io_signedOut_T)
    narrow_io_signedOut <= (~_narrow_io_signedOut_T)
  end
end
