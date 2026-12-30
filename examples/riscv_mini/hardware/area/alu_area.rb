# frozen_string_literal: true

# Elaborated FIRRTL (fixed configuration): src/main/scala/mini/Alu.scala:63:7
class AluArea < RHDL::Sim::Component
  def self.verilog_module_name = "AluArea"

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

  wire :sum, width: 32
  wire :cmp
  wire :shamt, width: 5
  wire :_shin_T_2, width: 32
  wire :_shin_T_9, width: 32
  wire :_shin_T_12, width: 32
  wire :_shin_T_19, width: 32
  wire :_shin_T_22, width: 32
  wire :_shin_T_29, width: 32
  wire :_shin_T_32, width: 32
  wire :_shin_T_39, width: 32
  wire :_shin_T_42, width: 32
  wire :_shin_T_49, width: 32
  wire :shin, width: 32
  wire :shiftr, width: 32
  wire :_shiftl_T_1, width: 32
  wire :_shiftl_T_8, width: 32
  wire :_shiftl_T_11, width: 32
  wire :_shiftl_T_18, width: 32
  wire :_shiftl_T_21, width: 32
  wire :_shiftl_T_28, width: 32
  wire :_shiftl_T_31, width: 32
  wire :_shiftl_T_38, width: 32
  wire :_shiftl_T_41, width: 32
  wire :shiftl, width: 32
  wire :_out_T_18, width: 32
  wire :_out_T_20, width: 32
  wire :_out_T_22, width: 32
  wire :_out_T_23, width: 32
  wire :out, width: 32

  behavior do
    sum <= (io_A + mux(io_alu_op[0], (lit(0, width: 33) - cat(lit(0, width: 1), io_B))[31..0], io_B))[31..0]
    cmp <= mux((io_A[31] == io_B[31]), sum[31], mux(io_alu_op[1], io_B[31], io_A[31]))
    shamt <= io_B[4..0]
    _shin_T_2 <= (lit(4294967295, width: 32) ^ cat(lit(65535, width: 16), lit(0, width: 16)))
    _shin_T_9 <= ((cat(lit(0, width: 16), io_A[31..16]) & _shin_T_2) | (cat(io_A[15..0], lit(0, width: 16)) & (~_shin_T_2)))
    _shin_T_12 <= (_shin_T_2 ^ cat(_shin_T_2[23..0], lit(0, width: 8)))
    _shin_T_19 <= ((cat(lit(0, width: 8), _shin_T_9[31..8]) & _shin_T_12) | (cat(_shin_T_9[23..0], lit(0, width: 8)) & (~_shin_T_12)))
    _shin_T_22 <= (_shin_T_12 ^ cat(_shin_T_12[27..0], lit(0, width: 4)))
    _shin_T_29 <= ((cat(lit(0, width: 4), _shin_T_19[31..4]) & _shin_T_22) | (cat(_shin_T_19[27..0], lit(0, width: 4)) & (~_shin_T_22)))
    _shin_T_32 <= (_shin_T_22 ^ cat(_shin_T_22[29..0], lit(0, width: 2)))
    _shin_T_39 <= ((cat(lit(0, width: 2), _shin_T_29[31..2]) & _shin_T_32) | (cat(_shin_T_29[29..0], lit(0, width: 2)) & (~_shin_T_32)))
    _shin_T_42 <= (_shin_T_32 ^ cat(_shin_T_32[30..0], lit(0, width: 1)))
    _shin_T_49 <= ((cat(lit(0, width: 1), _shin_T_39[31..1]) & _shin_T_42) | (cat(_shin_T_39[30..0], lit(0, width: 1)) & (~_shin_T_42)))
    shin <= mux(io_alu_op[3], io_A, _shin_T_49)
    shiftr <= cat((io_alu_op[0] & shin[31]), shin).shrs(shamt)[31..0]
    _shiftl_T_1 <= (lit(4294967295, width: 32) ^ cat(lit(65535, width: 16), lit(0, width: 16)))
    _shiftl_T_8 <= ((cat(lit(0, width: 16), shiftr[31..16]) & _shiftl_T_1) | (cat(shiftr[15..0], lit(0, width: 16)) & (~_shiftl_T_1)))
    _shiftl_T_11 <= (_shiftl_T_1 ^ cat(_shiftl_T_1[23..0], lit(0, width: 8)))
    _shiftl_T_18 <= ((cat(lit(0, width: 8), _shiftl_T_8[31..8]) & _shiftl_T_11) | (cat(_shiftl_T_8[23..0], lit(0, width: 8)) & (~_shiftl_T_11)))
    _shiftl_T_21 <= (_shiftl_T_11 ^ cat(_shiftl_T_11[27..0], lit(0, width: 4)))
    _shiftl_T_28 <= ((cat(lit(0, width: 4), _shiftl_T_18[31..4]) & _shiftl_T_21) | (cat(_shiftl_T_18[27..0], lit(0, width: 4)) & (~_shiftl_T_21)))
    _shiftl_T_31 <= (_shiftl_T_21 ^ cat(_shiftl_T_21[29..0], lit(0, width: 2)))
    _shiftl_T_38 <= ((cat(lit(0, width: 2), _shiftl_T_28[31..2]) & _shiftl_T_31) | (cat(_shiftl_T_28[29..0], lit(0, width: 2)) & (~_shiftl_T_31)))
    _shiftl_T_41 <= (_shiftl_T_31 ^ cat(_shiftl_T_31[30..0], lit(0, width: 1)))
    shiftl <= ((cat(lit(0, width: 1), _shiftl_T_38[31..1]) & _shiftl_T_41) | (cat(_shiftl_T_38[30..0], lit(0, width: 1)) & (~_shiftl_T_41)))
    _out_T_18 <= mux((io_alu_op == lit(4, width: 4)), (io_A ^ io_B), mux((io_alu_op == lit(10, width: 4)), io_A, io_B))
    _out_T_20 <= mux((io_alu_op == lit(2, width: 4)), (io_A & io_B), mux((io_alu_op == lit(3, width: 4)), (io_A | io_B), _out_T_18))
    _out_T_22 <= mux(((io_alu_op == lit(9, width: 4)) | (io_alu_op == lit(8, width: 4))), shiftr, mux((io_alu_op == lit(6, width: 4)), shiftl, _out_T_20))
    _out_T_23 <= mux(((io_alu_op == lit(5, width: 4)) | (io_alu_op == lit(7, width: 4))), cat(lit(0, width: 31), cmp), _out_T_22)
    out <= mux(((io_alu_op == lit(0, width: 4)) | (io_alu_op == lit(1, width: 4))), sum, _out_T_23)
    io_out <= out
    io_sum <= sum
  end
end
