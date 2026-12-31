# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter3_BoomL1DataReadReq.sv:2 (fixed configuration)
class Arbiter3BoomL1dataReadReq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter3_BoomL1DataReadReq"
  end

  input :io_in_0_valid
  input :io_in_0_bits_req_0_way_en, width: 4
  input :io_in_0_bits_req_0_addr, width: 12
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_req_0_way_en, width: 4
  input :io_in_1_bits_req_0_addr, width: 12
  output :io_in_2_ready
  input :io_in_2_valid
  input :io_in_2_bits_req_0_addr, width: 12
  input :io_in_2_bits_valid_0
  output :io_out_valid
  output :io_out_bits_req_0_way_en, width: 4
  output :io_out_bits_req_0_addr, width: 12
  output :io_out_bits_valid_0

  wire :_io_out_valid_T

  behavior do
    _io_out_valid_T <= (io_in_0_valid | io_in_1_valid)
    io_in_1_ready <= (~io_in_0_valid)
    io_in_2_ready <= (~_io_out_valid_T)
    io_out_valid <= (_io_out_valid_T | io_in_2_valid)
    io_out_bits_req_0_way_en <= mux(io_in_0_valid, io_in_0_bits_req_0_way_en, mux(io_in_1_valid, io_in_1_bits_req_0_way_en, lit(15, width: 4)))
    io_out_bits_req_0_addr <= mux(io_in_0_valid, io_in_0_bits_req_0_addr, mux(io_in_1_valid, io_in_1_bits_req_0_addr, io_in_2_bits_req_0_addr))
    io_out_bits_valid_0 <= ((io_in_0_valid | io_in_1_valid) | io_in_2_bits_valid_0)
  end
end
