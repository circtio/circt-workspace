# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/AMOALU.sv:2 (fixed configuration)
class Amoalu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "AMOALU"
  end

  input :io_mask, width: 8
  input :io_cmd, width: 5
  input :io_lhs, width: 64
  input :io_rhs, width: 64
  output :io_out, width: 64

  wire :_logic_xor_T_1
  wire :logic_and
  wire :logic_xor
  wire :adder_out_mask, width: 64
  wire :wmask, width: 64

  behavior do
    _logic_xor_T_1 <= (io_cmd == lit(10, width: 5))
    logic_and <= (_logic_xor_T_1 | (io_cmd == lit(11, width: 5)))
    logic_xor <= ((io_cmd == lit(9, width: 5)) | _logic_xor_T_1)
    adder_out_mask <= cat(lit(0xffffffff, width: 32), io_mask[3], lit(0x7fffffff, width: 31))
    wmask <= cat(
      io_mask[7].replicate(8), io_mask[6].replicate(8), io_mask[5].replicate(8),
      io_mask[4].replicate(8), io_mask[3].replicate(8), io_mask[2].replicate(8),
      io_mask[1].replicate(8), io_mask[0].replicate(8)
    )
    _io_out_1 = (mux(logic_and, (io_lhs & io_rhs), lit(0, width: 64)) | mux(logic_xor, (io_lhs ^ io_rhs), lit(0, width: 64)))
    _io_out_2 = ((io_lhs[63..32] < io_rhs[63..32]) | ((io_lhs[63..32] == io_rhs[63..32]) & (io_lhs[31..0] < io_rhs[31..0])))
    _io_out_3 = mux((io_lhs[31] == io_rhs[31]), (io_lhs[31..0] < io_rhs[31..0]), mux(io_cmd[1], io_rhs[31], io_lhs[31]))
    _io_out_4 = mux(io_mask[4], mux((io_lhs[63] == io_rhs[63]), _io_out_2, mux(io_cmd[1], io_rhs[63], io_lhs[63])), _io_out_3)
    _io_out_5 = mux(_io_out_4, ((io_cmd == lit(12, width: 5)) | (io_cmd == lit(14, width: 5))), ((io_cmd == lit(13, width: 5)) | (io_cmd == lit(15, width: 5))))
    _io_out_6 = mux((io_cmd == lit(8, width: 5)), ((io_lhs & adder_out_mask) + (io_rhs & adder_out_mask)).resize(64), mux((logic_and | logic_xor), _io_out_1, mux(_io_out_5, io_lhs, io_rhs)))
    io_out <= ((wmask & _io_out_6) | ((~wmask) & io_lhs))
  end
end
