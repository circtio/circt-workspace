# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter2_WritebackReq.sv:2 (fixed configuration)
class Arbiter2WritebackReq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter2_WritebackReq"
  end

  output :io_in_0_ready
  input :io_in_0_valid
  input :io_in_0_bits_tag, width: 20
  input :io_in_0_bits_idx, width: 6
  input :io_in_0_bits_param, width: 3
  input :io_in_0_bits_way_en, width: 4
  input :io_in_0_bits_voluntary
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_tag, width: 20
  input :io_in_1_bits_idx, width: 6
  input :io_in_1_bits_param, width: 3
  input :io_in_1_bits_way_en, width: 4
  input :io_in_1_bits_voluntary
  input :io_out_ready
  output :io_out_valid
  output :io_out_bits_tag, width: 20
  output :io_out_bits_idx, width: 6
  output :io_out_bits_param, width: 3
  output :io_out_bits_way_en, width: 4
  output :io_out_bits_voluntary

  behavior do
    io_in_0_ready <= io_out_ready
    io_in_1_ready <= ((~io_in_0_valid) & io_out_ready)
    io_out_valid <= (io_in_0_valid | io_in_1_valid)
    io_out_bits_tag <= mux(io_in_0_valid, io_in_0_bits_tag, io_in_1_bits_tag)
    io_out_bits_idx <= mux(io_in_0_valid, io_in_0_bits_idx, io_in_1_bits_idx)
    io_out_bits_param <= mux(io_in_0_valid, io_in_0_bits_param, io_in_1_bits_param)
    io_out_bits_way_en <= mux(io_in_0_valid, io_in_0_bits_way_en, io_in_1_bits_way_en)
    io_out_bits_voluntary <= mux(io_in_0_valid, io_in_0_bits_voluntary, io_in_1_bits_voluntary)
  end
end
