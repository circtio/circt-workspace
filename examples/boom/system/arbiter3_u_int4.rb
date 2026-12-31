# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter3_UInt4.sv:2 (fixed configuration)
class Arbiter3UInt4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter3_UInt4"
  end

  input :io_in_0_valid
  input :io_in_0_bits, width: 4
  input :io_in_1_valid
  input :io_in_1_bits, width: 4
  output :io_in_2_ready
  input :io_in_2_bits, width: 4
  output :io_out_bits, width: 4

  behavior do
    io_in_2_ready <= (~(io_in_0_valid | io_in_1_valid))
    io_out_bits <= mux(io_in_0_valid, io_in_0_bits, mux(io_in_1_valid, io_in_1_bits, io_in_2_bits))
  end
end
