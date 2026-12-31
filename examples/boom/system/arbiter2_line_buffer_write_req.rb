# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter2_LineBufferWriteReq.sv:2 (fixed configuration)
class Arbiter2LineBufferWriteReq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter2_LineBufferWriteReq"
  end

  input :io_in_0_valid
  input :io_in_0_bits_id
  input :io_in_0_bits_offset, width: 3
  input :io_in_0_bits_data, width: 64
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_id
  input :io_in_1_bits_offset, width: 3
  input :io_in_1_bits_data, width: 64
  output :io_out_valid
  output :io_out_bits_id
  output :io_out_bits_offset, width: 3
  output :io_out_bits_data, width: 64

  behavior do
    io_in_1_ready <= (~io_in_0_valid)
    io_out_valid <= (io_in_0_valid | io_in_1_valid)
    io_out_bits_id <= mux(io_in_0_valid, io_in_0_bits_id, io_in_1_bits_id)
    io_out_bits_offset <= mux(io_in_0_valid, io_in_0_bits_offset, io_in_1_bits_offset)
    io_out_bits_data <= mux(io_in_0_valid, io_in_0_bits_data, io_in_1_bits_data)
  end
end
