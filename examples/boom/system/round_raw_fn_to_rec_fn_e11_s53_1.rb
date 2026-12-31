# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RoundRawFNToRecFN_e11_s53_1.sv:2 (fixed configuration)
class RoundRawFnToRecFnE11S531 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RoundRawFNToRecFN_e11_s53_1"
  end

  input :io_invalidExc
  input :io_infiniteExc
  input :io_in_isNaN
  input :io_in_isInf
  input :io_in_isZero
  input :io_in_sign
  input :io_in_sExp, width: 13
  input :io_in_sig, width: 56
  input :io_roundingMode, width: 3
  output :io_out, width: 65
  output :io_exceptionFlags, width: 5

  instance :roundAnyRawFNToRecFN, RoundAnyRawFnToRecFnIe11Is55Oe11Os531
  port :io_invalidExc => [:roundAnyRawFNToRecFN, :io_invalidExc]
  port :io_infiniteExc => [:roundAnyRawFNToRecFN, :io_infiniteExc]
  port :io_in_isNaN => [:roundAnyRawFNToRecFN, :io_in_isNaN]
  port :io_in_isInf => [:roundAnyRawFNToRecFN, :io_in_isInf]
  port :io_in_isZero => [:roundAnyRawFNToRecFN, :io_in_isZero]
  port :io_in_sign => [:roundAnyRawFNToRecFN, :io_in_sign]
  port :io_in_sExp => [:roundAnyRawFNToRecFN, :io_in_sExp]
  port :io_in_sig => [:roundAnyRawFNToRecFN, :io_in_sig]
  port :io_roundingMode => [:roundAnyRawFNToRecFN, :io_roundingMode]
  port [:roundAnyRawFNToRecFN, :io_out] => :io_out
  port [:roundAnyRawFNToRecFN, :io_exceptionFlags] => :io_exceptionFlags
end
