# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RoundRawFNToRecFN_e8_s24.sv:2 (fixed configuration)
class RoundRawFnToRecFnE8S24 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RoundRawFNToRecFN_e8_s24"
  end

  input :io_invalidExc
  input :io_in_isNaN
  input :io_in_isInf
  input :io_in_isZero
  input :io_in_sign
  input :io_in_sExp, width: 10
  input :io_in_sig, width: 27
  input :io_roundingMode, width: 3
  output :io_out, width: 33
  output :io_exceptionFlags, width: 5

  instance :roundAnyRawFNToRecFN, RoundAnyRawFnToRecFnIe8Is26Oe8Os24
  port :io_invalidExc => [:roundAnyRawFNToRecFN, :io_invalidExc]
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
