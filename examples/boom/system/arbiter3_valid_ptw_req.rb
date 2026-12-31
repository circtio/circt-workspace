# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter3_Valid_PTWReq.sv:2 (fixed configuration)
class Arbiter3ValidPtwReq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter3_Valid_PTWReq"
  end

  output :io_in_0_ready
  input :io_in_0_valid
  input :io_in_0_bits_valid
  input :io_in_0_bits_bits_addr, width: 27
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_bits_addr, width: 27
  input :io_in_1_bits_bits_need_gpa
  input :io_out_ready
  output :io_out_valid
  output :io_out_bits_valid
  output :io_out_bits_bits_addr, width: 27
  output :io_out_bits_bits_need_gpa
  output :io_chosen, width: 2

  behavior do
    io_in_0_ready <= io_out_ready
    io_in_1_ready <= ((~io_in_0_valid) & io_out_ready)
    io_out_valid <= (io_in_0_valid | io_in_1_valid)
    io_out_bits_valid <= mux(io_in_0_valid, io_in_0_bits_valid, io_in_1_valid)
    io_out_bits_bits_addr <= mux(io_in_0_valid, io_in_0_bits_bits_addr, mux(io_in_1_valid, io_in_1_bits_bits_addr, lit(0, width: 27)))
    io_out_bits_bits_need_gpa <= (((~io_in_0_valid) & io_in_1_valid) & io_in_1_bits_bits_need_gpa)
    io_chosen <= mux(io_in_0_valid, lit(0, width: 2), mux(io_in_1_valid, lit(1, width: 2), lit(2, width: 2)))
  end
end
