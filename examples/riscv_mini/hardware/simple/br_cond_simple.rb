# frozen_string_literal: true

# Elaborated FIRRTL (fixed configuration): src/main/scala/mini/BrCond.scala:20:7
class BrCondSimple < RHDL::Sim::Component
  def self.verilog_module_name = "BrCondSimple"

  input :clock
  input :reset
  class IoFields < RHDL::Sim::Bundle
    field :rs1, width: 32, direction: :input
    field :rs2, width: 32, direction: :input
    field :br_type, width: 3, direction: :input
    field :taken, direction: :output
  end
  output_bundle :io, IoFields, flipped: false

  wire :eq
  wire :neq
  wire :lt
  wire :ge
  wire :ltu
  wire :geu
  wire :_io_taken_T_7
  wire :_io_taken_T_13

  behavior do
    eq <= (io_rs1 == io_rs2)
    neq <= (eq == lit(0, width: 1))
    lt <= io_rs1.slt(io_rs2)
    ge <= (lt == lit(0, width: 1))
    ltu <= (io_rs1 < io_rs2)
    geu <= (ltu == lit(0, width: 1))
    _io_taken_T_7 <= ((((io_br_type == lit(3, width: 3)) & eq) | ((io_br_type == lit(6, width: 3)) & neq)) | ((io_br_type == lit(2, width: 3)) & lt))
    _io_taken_T_13 <= ((_io_taken_T_7 | ((io_br_type == lit(5, width: 3)) & ge)) | ((io_br_type == lit(1, width: 3)) & ltu))
    io_taken <= (_io_taken_T_13 | ((io_br_type == lit(4, width: 3)) & geu))
  end
end
