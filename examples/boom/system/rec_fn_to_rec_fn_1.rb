# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RecFNToRecFN_1.sv:2 (fixed configuration)
class RecFnToRecFn1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RecFNToRecFN_1"
  end

  input :io_in, width: 33
  output :io_out, width: 65

  wire :rawIn_isNaN
  wire :roundAnyRawFNToRecFN_io_invalidExc
  wire :roundAnyRawFNToRecFN_io_in_isInf
  wire :roundAnyRawFNToRecFN_io_in_isZero
  wire :roundAnyRawFNToRecFN_io_in_sign
  wire :roundAnyRawFNToRecFN_io_in_sExp, width: 10
  wire :roundAnyRawFNToRecFN_io_in_sig, width: 25

  instance :roundAnyRawFNToRecFN, RoundAnyRawFnToRecFnIe8Is24Oe11Os53
  port :roundAnyRawFNToRecFN_io_invalidExc => [:roundAnyRawFNToRecFN, :io_invalidExc]
  port :rawIn_isNaN => [:roundAnyRawFNToRecFN, :io_in_isNaN]
  port :roundAnyRawFNToRecFN_io_in_isInf => [:roundAnyRawFNToRecFN, :io_in_isInf]
  port :roundAnyRawFNToRecFN_io_in_isZero => [:roundAnyRawFNToRecFN, :io_in_isZero]
  port :roundAnyRawFNToRecFN_io_in_sign => [:roundAnyRawFNToRecFN, :io_in_sign]
  port :roundAnyRawFNToRecFN_io_in_sExp => [:roundAnyRawFNToRecFN, :io_in_sExp]
  port :roundAnyRawFNToRecFN_io_in_sig => [:roundAnyRawFNToRecFN, :io_in_sig]
  port [:roundAnyRawFNToRecFN, :io_out] => :io_out

  behavior do
    rawIn_isNaN <= (reduce_and(io_in[31..30]) & io_in[29])
    roundAnyRawFNToRecFN_io_invalidExc <= (rawIn_isNaN & (~io_in[22]))
    roundAnyRawFNToRecFN_io_in_isInf <= (reduce_and(io_in[31..30]) & (~io_in[29]))
    roundAnyRawFNToRecFN_io_in_isZero <= (~reduce_or(io_in[31..29]))
    roundAnyRawFNToRecFN_io_in_sign <= io_in[32]
    roundAnyRawFNToRecFN_io_in_sExp <= cat(lit(0, width: 1), io_in[31..23])
    roundAnyRawFNToRecFN_io_in_sig <= cat(lit(0, width: 1), reduce_or(io_in[31..29]), io_in[22..0])
  end
end
