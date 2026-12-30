# frozen_string_literal: true

# Elaborated FIRRTL (fixed configuration): src/main/scala/mini/Alu.scala:39:7
class AluSimple < RHDL::Sim::Component
  def self.verilog_module_name = "AluSimple"

  input :clock
  input :reset
  class IoFields < RHDL::Sim::Bundle
    field :A, width: 32, direction: :input
    field :B, width: 32, direction: :input
    field :alu_op, width: 4, direction: :input
    field :out, width: 32, direction: :output
    field :sum, width: 32, direction: :output
  end
  output_bundle :io, IoFields, flipped: false

  wire :shamt, width: 5
  wire :_io_out_T_19, width: 32
  wire :_io_out_T_23, width: 32
  wire :_io_out_T_25, width: 63
  wire :_io_out_T_29, width: 63
  wire :_io_out_T_33, width: 63
  wire :_io_out_T_37, width: 63
  wire :_io_sum_T_5, width: 32

  behavior do
    shamt <= io_B[4..0]
    _io_out_T_19 <= mux((lit(1, width: 4) == io_alu_op), (cat(lit(0, width: 1), io_A) - cat(lit(0, width: 1), io_B))[31..0], mux((lit(0, width: 4) == io_alu_op), (io_A + io_B)[31..0], io_B))
    _io_out_T_23 <= mux((lit(8, width: 4) == io_alu_op), (io_A >> shamt), mux((lit(9, width: 4) == io_alu_op), io_A.shrs(shamt), _io_out_T_19))
    _io_out_T_25 <= mux((lit(6, width: 4) == io_alu_op), (cat(lit(0, width: 31), io_A) << shamt), cat(lit(0, width: 31), _io_out_T_23))
    _io_out_T_29 <= mux((lit(7, width: 4) == io_alu_op), cat(lit(0, width: 62), (io_A < io_B)), mux((lit(5, width: 4) == io_alu_op), cat(lit(0, width: 62), io_A.slt(io_B)), _io_out_T_25))
    _io_out_T_33 <= mux((lit(3, width: 4) == io_alu_op), cat(lit(0, width: 31), (io_A | io_B)), mux((lit(2, width: 4) == io_alu_op), cat(lit(0, width: 31), (io_A & io_B)), _io_out_T_29))
    _io_out_T_37 <= mux((lit(10, width: 4) == io_alu_op), cat(lit(0, width: 31), io_A), mux((lit(4, width: 4) == io_alu_op), cat(lit(0, width: 31), (io_A ^ io_B)), _io_out_T_33))
    _io_sum_T_5 <= (io_A + mux(io_alu_op[0], (lit(0, width: 33) - cat(lit(0, width: 1), io_B))[31..0], io_B))[31..0]
    io_out <= _io_out_T_37[31..0]
    io_sum <= _io_sum_T_5
  end
end
