# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/DivSqrtRecF64_mulAddZ31.sv:2 (fixed configuration)
class DivSqrtRecF64MulAddZ31 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "DivSqrtRecF64_mulAddZ31"
  end

  input :clock
  input :reset
  output :io_inReady_div
  output :io_inReady_sqrt
  input :io_inValid
  input :io_sqrtOp
  input :io_a, width: 65
  input :io_b, width: 65
  input :io_roundingMode, width: 3
  output :io_usingMulAdd, width: 4
  output :io_latchMulAddA_0
  output :io_mulAddA_0, width: 54
  output :io_latchMulAddB_0
  output :io_mulAddB_0, width: 54
  output :io_mulAddC_2, width: 105
  input :io_mulAddResult_3, width: 105
  output :io_outValid_div
  output :io_outValid_sqrt
  output :io_out, width: 65
  output :io_exceptionFlags, width: 5

  wire :_divSqrtRecF64ToRaw_io_roundingModeOut, width: 3
  wire :_divSqrtRecF64ToRaw_io_invalidExc
  wire :_divSqrtRecF64ToRaw_io_infiniteExc
  wire :_divSqrtRecF64ToRaw_io_rawOut_isNaN
  wire :_divSqrtRecF64ToRaw_io_rawOut_isInf
  wire :_divSqrtRecF64ToRaw_io_rawOut_isZero
  wire :_divSqrtRecF64ToRaw_io_rawOut_sign
  wire :_divSqrtRecF64ToRaw_io_rawOut_sExp, width: 13
  wire :_divSqrtRecF64ToRaw_io_rawOut_sig, width: 56

  instance :divSqrtRecF64ToRaw, DivSqrtRecF64toRawMulAddZ31
  port :clock => [:divSqrtRecF64ToRaw, :clock]
  port :reset => [:divSqrtRecF64ToRaw, :reset]
  port [:divSqrtRecF64ToRaw, :io_inReady_div] => :io_inReady_div
  port [:divSqrtRecF64ToRaw, :io_inReady_sqrt] => :io_inReady_sqrt
  port :io_inValid => [:divSqrtRecF64ToRaw, :io_inValid]
  port :io_sqrtOp => [:divSqrtRecF64ToRaw, :io_sqrtOp]
  port :io_a => [:divSqrtRecF64ToRaw, :io_a]
  port :io_b => [:divSqrtRecF64ToRaw, :io_b]
  port :io_roundingMode => [:divSqrtRecF64ToRaw, :io_roundingMode]
  port [:divSqrtRecF64ToRaw, :io_usingMulAdd] => :io_usingMulAdd
  port [:divSqrtRecF64ToRaw, :io_latchMulAddA_0] => :io_latchMulAddA_0
  port [:divSqrtRecF64ToRaw, :io_mulAddA_0] => :io_mulAddA_0
  port [:divSqrtRecF64ToRaw, :io_latchMulAddB_0] => :io_latchMulAddB_0
  port [:divSqrtRecF64ToRaw, :io_mulAddB_0] => :io_mulAddB_0
  port [:divSqrtRecF64ToRaw, :io_mulAddC_2] => :io_mulAddC_2
  port :io_mulAddResult_3 => [:divSqrtRecF64ToRaw, :io_mulAddResult_3]
  port [:divSqrtRecF64ToRaw, :io_rawOutValid_div] => :io_outValid_div
  port [:divSqrtRecF64ToRaw, :io_rawOutValid_sqrt] => :io_outValid_sqrt
  port [:divSqrtRecF64ToRaw, :io_roundingModeOut] => :_divSqrtRecF64ToRaw_io_roundingModeOut
  port [:divSqrtRecF64ToRaw, :io_invalidExc] => :_divSqrtRecF64ToRaw_io_invalidExc
  port [:divSqrtRecF64ToRaw, :io_infiniteExc] => :_divSqrtRecF64ToRaw_io_infiniteExc
  port [:divSqrtRecF64ToRaw, :io_rawOut_isNaN] => :_divSqrtRecF64ToRaw_io_rawOut_isNaN
  port [:divSqrtRecF64ToRaw, :io_rawOut_isInf] => :_divSqrtRecF64ToRaw_io_rawOut_isInf
  port [:divSqrtRecF64ToRaw, :io_rawOut_isZero] => :_divSqrtRecF64ToRaw_io_rawOut_isZero
  port [:divSqrtRecF64ToRaw, :io_rawOut_sign] => :_divSqrtRecF64ToRaw_io_rawOut_sign
  port [:divSqrtRecF64ToRaw, :io_rawOut_sExp] => :_divSqrtRecF64ToRaw_io_rawOut_sExp
  port [:divSqrtRecF64ToRaw, :io_rawOut_sig] => :_divSqrtRecF64ToRaw_io_rawOut_sig

  instance :roundRawFNToRecFN, RoundRawFnToRecFnE11S531
  port :_divSqrtRecF64ToRaw_io_invalidExc => [:roundRawFNToRecFN, :io_invalidExc]
  port :_divSqrtRecF64ToRaw_io_infiniteExc => [:roundRawFNToRecFN, :io_infiniteExc]
  port :_divSqrtRecF64ToRaw_io_rawOut_isNaN => [:roundRawFNToRecFN, :io_in_isNaN]
  port :_divSqrtRecF64ToRaw_io_rawOut_isInf => [:roundRawFNToRecFN, :io_in_isInf]
  port :_divSqrtRecF64ToRaw_io_rawOut_isZero => [:roundRawFNToRecFN, :io_in_isZero]
  port :_divSqrtRecF64ToRaw_io_rawOut_sign => [:roundRawFNToRecFN, :io_in_sign]
  port :_divSqrtRecF64ToRaw_io_rawOut_sExp => [:roundRawFNToRecFN, :io_in_sExp]
  port :_divSqrtRecF64ToRaw_io_rawOut_sig => [:roundRawFNToRecFN, :io_in_sig]
  port :_divSqrtRecF64ToRaw_io_roundingModeOut => [:roundRawFNToRecFN, :io_roundingMode]
  port [:roundRawFNToRecFN, :io_out] => :io_out
  port [:roundRawFNToRecFN, :io_exceptionFlags] => :io_exceptionFlags
end
