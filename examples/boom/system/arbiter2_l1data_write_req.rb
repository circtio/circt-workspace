# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter2_L1DataWriteReq.sv:2 (fixed configuration)
class Arbiter2L1dataWriteReq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter2_L1DataWriteReq"
  end

  output :io_in_0_ready
  input :io_in_0_valid
  input :io_in_0_bits_way_en, width: 4
  input :io_in_0_bits_addr, width: 12
  input :io_in_0_bits_data, width: 64
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_way_en, width: 4
  input :io_in_1_bits_addr, width: 12
  input :io_in_1_bits_data, width: 64
  input :io_out_ready
  output :io_out_valid
  output :io_out_bits_way_en, width: 4
  output :io_out_bits_addr, width: 12
  output :io_out_bits_data, width: 64

  behavior do
    io_in_0_ready <= io_out_ready
    io_in_1_ready <= ((~io_in_0_valid) & io_out_ready)
    io_out_valid <= (io_in_0_valid | io_in_1_valid)
    io_out_bits_way_en <= mux(io_in_0_valid, io_in_0_bits_way_en, io_in_1_bits_way_en)
    io_out_bits_addr <= mux(io_in_0_valid, io_in_0_bits_addr, io_in_1_bits_addr)
    io_out_bits_data <= mux(io_in_0_valid, io_in_0_bits_data, io_in_1_bits_data)
  end
end
