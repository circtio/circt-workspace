# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/CompareRecFN.sv:2 (fixed configuration)
class CompareRecFn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "CompareRecFN"
  end

  input :io_a, width: 65
  input :io_b, width: 65
  input :io_signaling
  output :io_lt
  output :io_eq
  output :io_exceptionFlags, width: 5

  wire :rawA_isNaN
  wire :rawB_isNaN
  wire :ordered
  wire :bothInfs
  wire :bothZeros
  wire :eqExps
  wire :_GEN, width: 53
  wire :_GEN_0, width: 53
  wire :common_ltMags
  wire :common_eqMags

  behavior do
    rawA_isNaN <= (reduce_and(io_a[63..62]) & io_a[61])
    rawB_isNaN <= (reduce_and(io_b[63..62]) & io_b[61])
    ordered <= ((~rawA_isNaN) & (~rawB_isNaN))
    bothInfs <= (((reduce_and(io_a[63..62]) & (~io_a[61])) & reduce_and(io_b[63..62])) & (~io_b[61]))
    bothZeros <= ((~reduce_or(io_a[63..61])) & (~reduce_or(io_b[63..61])))
    eqExps <= (io_a[63..52] == io_b[63..52])
    _GEN <= cat(reduce_or(io_a[63..61]), io_a[51..0])
    _GEN_0 <= cat(reduce_or(io_b[63..61]), io_b[51..0])
    common_ltMags <= (cat(lit(0, width: 1), io_a[63..52]).slt(cat(lit(0, width: 1), io_b[63..52])) | (eqExps & (_GEN < _GEN_0)))
    common_eqMags <= (eqExps & (_GEN == _GEN_0))
    _io_lt_1 = ((~bothInfs) & (((io_a[64] & (~common_ltMags)) & (~common_eqMags)) | ((~io_b[64]) & common_ltMags)))
    io_lt <= ((ordered & (~bothZeros)) & ((io_a[64] & (~io_b[64])) | _io_lt_1))
    io_eq <= (ordered & (bothZeros | ((io_a[64] == io_b[64]) & (bothInfs | common_eqMags))))
    io_exceptionFlags <= cat(
      (((rawA_isNaN & (~io_a[51])) | (rawB_isNaN & (~io_b[51]))) | (io_signaling & (~ordered))),
      lit(0, width: 4)
    )
  end
end
