# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter2_TLBundleC_a32d64s2k3z4c.sv:2 (fixed configuration)
class Arbiter2TlBundleCA32d64s2k3z4c < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter2_TLBundleC_a32d64s2k3z4c"
  end

  output :io_in_0_ready
  input :io_in_0_valid
  input :io_in_0_bits_address, width: 32
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_address, width: 32
  input :io_out_ready
  output :io_out_valid
  output :io_out_bits_address, width: 32

  behavior do
    io_in_0_ready <= io_out_ready
    io_in_1_ready <= ((~io_in_0_valid) & io_out_ready)
    io_out_valid <= (io_in_0_valid | io_in_1_valid)
    io_out_bits_address <= mux(io_in_0_valid, io_in_0_bits_address, io_in_1_bits_address)
  end
end
