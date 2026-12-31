# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RecFNToRecFN.sv:2 (fixed configuration)
class RecFnToRecFn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RecFNToRecFN"
  end

  input :io_in, width: 65
  input :io_roundingMode, width: 3
  input :io_detectTininess
  output :io_out, width: 33
  output :io_exceptionFlags, width: 5

  wire :rawIn_isNaN
  wire :roundAnyRawFNToRecFN_io_invalidExc
  wire :roundAnyRawFNToRecFN_io_in_isInf
  wire :roundAnyRawFNToRecFN_io_in_isZero
  wire :roundAnyRawFNToRecFN_io_in_sign
  wire :roundAnyRawFNToRecFN_io_in_sExp, width: 13
  wire :roundAnyRawFNToRecFN_io_in_sig, width: 54

  instance :roundAnyRawFNToRecFN, RoundAnyRawFnToRecFnIe11Is53Oe8Os24
  port :roundAnyRawFNToRecFN_io_invalidExc => [:roundAnyRawFNToRecFN, :io_invalidExc]
  port :rawIn_isNaN => [:roundAnyRawFNToRecFN, :io_in_isNaN]
  port :roundAnyRawFNToRecFN_io_in_isInf => [:roundAnyRawFNToRecFN, :io_in_isInf]
  port :roundAnyRawFNToRecFN_io_in_isZero => [:roundAnyRawFNToRecFN, :io_in_isZero]
  port :roundAnyRawFNToRecFN_io_in_sign => [:roundAnyRawFNToRecFN, :io_in_sign]
  port :roundAnyRawFNToRecFN_io_in_sExp => [:roundAnyRawFNToRecFN, :io_in_sExp]
  port :roundAnyRawFNToRecFN_io_in_sig => [:roundAnyRawFNToRecFN, :io_in_sig]
  port :io_roundingMode => [:roundAnyRawFNToRecFN, :io_roundingMode]
  port :io_detectTininess => [:roundAnyRawFNToRecFN, :io_detectTininess]
  port [:roundAnyRawFNToRecFN, :io_out] => :io_out
  port [:roundAnyRawFNToRecFN, :io_exceptionFlags] => :io_exceptionFlags

  behavior do
    rawIn_isNaN <= (reduce_and(io_in[63..62]) & io_in[61])
    roundAnyRawFNToRecFN_io_invalidExc <= (rawIn_isNaN & (~io_in[51]))
    roundAnyRawFNToRecFN_io_in_isInf <= (reduce_and(io_in[63..62]) & (~io_in[61]))
    roundAnyRawFNToRecFN_io_in_isZero <= (~reduce_or(io_in[63..61]))
    roundAnyRawFNToRecFN_io_in_sign <= io_in[64]
    roundAnyRawFNToRecFN_io_in_sExp <= cat(lit(0, width: 1), io_in[63..52])
    roundAnyRawFNToRecFN_io_in_sig <= cat(lit(0, width: 1), reduce_or(io_in[63..61]), io_in[51..0])
  end
end
