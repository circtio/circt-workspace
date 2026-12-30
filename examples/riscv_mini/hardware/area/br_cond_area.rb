# frozen_string_literal: true

# Elaborated FIRRTL (fixed configuration): src/main/scala/mini/BrCond.scala:37:7
class BrCondArea < RHDL::Sim::Component
  def self.verilog_module_name = "BrCondArea"

  input :clock
  input :reset
  class IoFields < RHDL::Sim::Bundle
    field :rs1, width: 32, direction: :input
    field :rs2, width: 32, direction: :input
    field :br_type, width: 3, direction: :input
    field :taken, direction: :output
  end
  output_bundle :io, IoFields, flipped: false

  wire :diff, width: 32
  wire :neq
  wire :eq
  wire :isSameSign
  wire :lt
  wire :ltu
  wire :ge
  wire :geu
  wire :_io_taken_T_7
  wire :_io_taken_T_13

  behavior do
    diff <= (cat(lit(0, width: 1), io_rs1) - cat(lit(0, width: 1), io_rs2))[31..0]
    neq <= reduce_or(diff)
    eq <= (neq == lit(0, width: 1))
    isSameSign <= (io_rs1[31] == io_rs2[31])
    lt <= mux(isSameSign, diff[31], io_rs1[31])
    ltu <= mux(isSameSign, diff[31], io_rs2[31])
    ge <= (lt == lit(0, width: 1))
    geu <= (ltu == lit(0, width: 1))
    _io_taken_T_7 <= ((((io_br_type == lit(3, width: 3)) & eq) | ((io_br_type == lit(6, width: 3)) & neq)) | ((io_br_type == lit(2, width: 3)) & lt))
    _io_taken_T_13 <= ((_io_taken_T_7 | ((io_br_type == lit(5, width: 3)) & ge)) | ((io_br_type == lit(1, width: 3)) & ltu))
    io_taken <= (_io_taken_T_13 | ((io_br_type == lit(4, width: 3)) & geu))
  end
end
