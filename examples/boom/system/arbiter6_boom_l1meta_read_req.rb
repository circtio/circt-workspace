# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter6_BoomL1MetaReadReq.sv:2 (fixed configuration)
class Arbiter6BoomL1metaReadReq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter6_BoomL1MetaReadReq"
  end

  output :io_in_0_ready
  input :io_in_0_valid
  input :io_in_0_bits_req_0_idx, width: 6
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_req_0_idx, width: 6
  output :io_in_2_ready
  input :io_in_2_valid
  input :io_in_2_bits_req_0_idx, width: 6
  output :io_in_3_ready
  input :io_in_3_valid
  input :io_in_3_bits_req_0_idx, width: 6
  output :io_in_4_ready
  input :io_in_4_valid
  input :io_in_4_bits_req_0_idx, width: 6
  input :io_out_ready
  output :io_out_valid
  output :io_out_bits_req_0_idx, width: 6

  wire :_grant_T
  wire :_grant_T_1
  wire :_grant_T_2

  behavior do
    _grant_T <= (io_in_0_valid | io_in_1_valid)
    _grant_T_1 <= (_grant_T | io_in_2_valid)
    _grant_T_2 <= (_grant_T_1 | io_in_3_valid)
    io_in_0_ready <= io_out_ready
    io_in_1_ready <= ((~io_in_0_valid) & io_out_ready)
    io_in_2_ready <= ((~_grant_T) & io_out_ready)
    io_in_3_ready <= ((~_grant_T_1) & io_out_ready)
    io_in_4_ready <= ((~_grant_T_2) & io_out_ready)
    io_out_valid <= (_grant_T_2 | io_in_4_valid)
    _io_out_bits_req_0_idx_1 = mux(io_in_3_valid, io_in_3_bits_req_0_idx, mux(io_in_4_valid, io_in_4_bits_req_0_idx, lit(0, width: 6)))
    _io_out_bits_req_0_idx_2 = mux(io_in_1_valid, io_in_1_bits_req_0_idx, mux(io_in_2_valid, io_in_2_bits_req_0_idx, _io_out_bits_req_0_idx_1))
    io_out_bits_req_0_idx <= mux(io_in_0_valid, io_in_0_bits_req_0_idx, _io_out_bits_req_0_idx_2)
  end
end
