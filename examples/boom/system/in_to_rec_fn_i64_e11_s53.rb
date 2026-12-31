# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/INToRecFN_i64_e11_s53.sv:2 (fixed configuration)
class InToRecFnI64E11S53 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "INToRecFN_i64_e11_s53"
  end

  input :io_signedIn
  input :io_in, width: 64
  input :io_roundingMode, width: 3
  output :io_out, width: 65
  output :io_exceptionFlags, width: 5

  wire :intAsRawFloat_sign
  wire :intAsRawFloat_absIn, width: 64
  wire :intAsRawFloat_adjustedNormDist, width: 6
  wire :_intAsRawFloat_sig_T, width: 127
  wire :roundAnyRawFNToRecFN_io_in_isZero
  wire :roundAnyRawFNToRecFN_io_in_sExp, width: 9
  wire :roundAnyRawFNToRecFN_io_in_sig, width: 65

  instance :roundAnyRawFNToRecFN, RoundAnyRawFnToRecFnIe7Is64Oe11Os53
  port :roundAnyRawFNToRecFN_io_in_isZero => [:roundAnyRawFNToRecFN, :io_in_isZero]
  port :intAsRawFloat_sign => [:roundAnyRawFNToRecFN, :io_in_sign]
  port :roundAnyRawFNToRecFN_io_in_sExp => [:roundAnyRawFNToRecFN, :io_in_sExp]
  port :roundAnyRawFNToRecFN_io_in_sig => [:roundAnyRawFNToRecFN, :io_in_sig]
  port :io_roundingMode => [:roundAnyRawFNToRecFN, :io_roundingMode]
  port [:roundAnyRawFNToRecFN, :io_out] => :io_out
  port [:roundAnyRawFNToRecFN, :io_exceptionFlags] => :io_exceptionFlags

  behavior do
    intAsRawFloat_sign <= (io_signedIn & io_in[63])
    intAsRawFloat_absIn <= mux(intAsRawFloat_sign, (lit(0, width: 64) - io_in), io_in)
    _intasrawfloat_adjustednormdist_1 = mux(intAsRawFloat_absIn[2], lit(61, width: 6), cat(lit(31, width: 5), (~intAsRawFloat_absIn[1])))
    _intasrawfloat_adjustednormdist_2 = mux(intAsRawFloat_absIn[4], lit(59, width: 6), mux(intAsRawFloat_absIn[3], lit(60, width: 6), _intasrawfloat_adjustednormdist_1))
    _intasrawfloat_adjustednormdist_3 = mux(intAsRawFloat_absIn[6], lit(57, width: 6), mux(intAsRawFloat_absIn[5], lit(58, width: 6), _intasrawfloat_adjustednormdist_2))
    _intasrawfloat_adjustednormdist_4 = mux(intAsRawFloat_absIn[8], lit(55, width: 6), mux(intAsRawFloat_absIn[7], lit(56, width: 6), _intasrawfloat_adjustednormdist_3))
    _intasrawfloat_adjustednormdist_5 = mux(intAsRawFloat_absIn[10], lit(53, width: 6), mux(intAsRawFloat_absIn[9], lit(54, width: 6), _intasrawfloat_adjustednormdist_4))
    _intasrawfloat_adjustednormdist_6 = mux(intAsRawFloat_absIn[12], lit(51, width: 6), mux(intAsRawFloat_absIn[11], lit(52, width: 6), _intasrawfloat_adjustednormdist_5))
    _intasrawfloat_adjustednormdist_7 = mux(intAsRawFloat_absIn[14], lit(49, width: 6), mux(intAsRawFloat_absIn[13], lit(50, width: 6), _intasrawfloat_adjustednormdist_6))
    _intasrawfloat_adjustednormdist_8 = mux(intAsRawFloat_absIn[16], lit(47, width: 6), mux(intAsRawFloat_absIn[15], lit(48, width: 6), _intasrawfloat_adjustednormdist_7))
    _intasrawfloat_adjustednormdist_9 = mux(intAsRawFloat_absIn[18], lit(45, width: 6), mux(intAsRawFloat_absIn[17], lit(46, width: 6), _intasrawfloat_adjustednormdist_8))
    _intasrawfloat_adjustednormdist_10 = mux(intAsRawFloat_absIn[20], lit(43, width: 6), mux(intAsRawFloat_absIn[19], lit(44, width: 6), _intasrawfloat_adjustednormdist_9))
    _intasrawfloat_adjustednormdist_11 = mux(intAsRawFloat_absIn[22], lit(41, width: 6), mux(intAsRawFloat_absIn[21], lit(42, width: 6), _intasrawfloat_adjustednormdist_10))
    _intasrawfloat_adjustednormdist_12 = mux(intAsRawFloat_absIn[24], lit(39, width: 6), mux(intAsRawFloat_absIn[23], lit(40, width: 6), _intasrawfloat_adjustednormdist_11))
    _intasrawfloat_adjustednormdist_13 = mux(intAsRawFloat_absIn[26], lit(37, width: 6), mux(intAsRawFloat_absIn[25], lit(38, width: 6), _intasrawfloat_adjustednormdist_12))
    _intasrawfloat_adjustednormdist_14 = mux(intAsRawFloat_absIn[28], lit(35, width: 6), mux(intAsRawFloat_absIn[27], lit(36, width: 6), _intasrawfloat_adjustednormdist_13))
    _intasrawfloat_adjustednormdist_15 = mux(intAsRawFloat_absIn[30], lit(33, width: 6), mux(intAsRawFloat_absIn[29], lit(34, width: 6), _intasrawfloat_adjustednormdist_14))
    _intasrawfloat_adjustednormdist_16 = mux(intAsRawFloat_absIn[32], lit(31, width: 6), mux(intAsRawFloat_absIn[31], lit(32, width: 6), _intasrawfloat_adjustednormdist_15))
    _intasrawfloat_adjustednormdist_17 = mux(intAsRawFloat_absIn[34], lit(29, width: 6), mux(intAsRawFloat_absIn[33], lit(30, width: 6), _intasrawfloat_adjustednormdist_16))
    _intasrawfloat_adjustednormdist_18 = mux(intAsRawFloat_absIn[36], lit(27, width: 6), mux(intAsRawFloat_absIn[35], lit(28, width: 6), _intasrawfloat_adjustednormdist_17))
    _intasrawfloat_adjustednormdist_19 = mux(intAsRawFloat_absIn[38], lit(25, width: 6), mux(intAsRawFloat_absIn[37], lit(26, width: 6), _intasrawfloat_adjustednormdist_18))
    _intasrawfloat_adjustednormdist_20 = mux(intAsRawFloat_absIn[40], lit(23, width: 6), mux(intAsRawFloat_absIn[39], lit(24, width: 6), _intasrawfloat_adjustednormdist_19))
    _intasrawfloat_adjustednormdist_21 = mux(intAsRawFloat_absIn[42], lit(21, width: 6), mux(intAsRawFloat_absIn[41], lit(22, width: 6), _intasrawfloat_adjustednormdist_20))
    _intasrawfloat_adjustednormdist_22 = mux(intAsRawFloat_absIn[44], lit(19, width: 6), mux(intAsRawFloat_absIn[43], lit(20, width: 6), _intasrawfloat_adjustednormdist_21))
    _intasrawfloat_adjustednormdist_23 = mux(intAsRawFloat_absIn[46], lit(17, width: 6), mux(intAsRawFloat_absIn[45], lit(18, width: 6), _intasrawfloat_adjustednormdist_22))
    _intasrawfloat_adjustednormdist_24 = mux(intAsRawFloat_absIn[48], lit(15, width: 6), mux(intAsRawFloat_absIn[47], lit(16, width: 6), _intasrawfloat_adjustednormdist_23))
    _intasrawfloat_adjustednormdist_25 = mux(intAsRawFloat_absIn[50], lit(13, width: 6), mux(intAsRawFloat_absIn[49], lit(14, width: 6), _intasrawfloat_adjustednormdist_24))
    _intasrawfloat_adjustednormdist_26 = mux(intAsRawFloat_absIn[52], lit(11, width: 6), mux(intAsRawFloat_absIn[51], lit(12, width: 6), _intasrawfloat_adjustednormdist_25))
    _intasrawfloat_adjustednormdist_27 = mux(intAsRawFloat_absIn[54], lit(9, width: 6), mux(intAsRawFloat_absIn[53], lit(10, width: 6), _intasrawfloat_adjustednormdist_26))
    _intasrawfloat_adjustednormdist_28 = mux(intAsRawFloat_absIn[56], lit(7, width: 6), mux(intAsRawFloat_absIn[55], lit(8, width: 6), _intasrawfloat_adjustednormdist_27))
    _intasrawfloat_adjustednormdist_29 = mux(intAsRawFloat_absIn[58], lit(5, width: 6), mux(intAsRawFloat_absIn[57], lit(6, width: 6), _intasrawfloat_adjustednormdist_28))
    _intasrawfloat_adjustednormdist_30 = mux(intAsRawFloat_absIn[60], lit(3, width: 6), mux(intAsRawFloat_absIn[59], lit(4, width: 6), _intasrawfloat_adjustednormdist_29))
    _intasrawfloat_adjustednormdist_31 = mux(intAsRawFloat_absIn[62], lit(1, width: 6), mux(intAsRawFloat_absIn[61], lit(2, width: 6), _intasrawfloat_adjustednormdist_30))
    intAsRawFloat_adjustedNormDist <= mux(intAsRawFloat_absIn[63], lit(0, width: 6), _intasrawfloat_adjustednormdist_31)
    _intAsRawFloat_sig_T <= (cat(lit(0, width: 63), intAsRawFloat_absIn) << intAsRawFloat_adjustedNormDist)
    roundAnyRawFNToRecFN_io_in_isZero <= (~_intAsRawFloat_sig_T[63])
    roundAnyRawFNToRecFN_io_in_sExp <= cat(lit(2, width: 3), (~intAsRawFloat_adjustedNormDist))
    roundAnyRawFNToRecFN_io_in_sig <= cat(lit(0, width: 1), _intAsRawFloat_sig_T[63..0])
  end
end
