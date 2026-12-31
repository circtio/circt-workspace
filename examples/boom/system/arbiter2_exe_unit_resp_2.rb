# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter2_ExeUnitResp_2.sv:2 (fixed configuration)
class Arbiter2ExeUnitResp2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter2_ExeUnitResp_2"
  end

  input :io_in_0_valid
  input :io_in_0_bits_uop_rob_idx, width: 5
  input :io_in_0_bits_uop_pdst, width: 6
  input :io_in_0_bits_uop_is_amo
  input :io_in_0_bits_uop_uses_stq
  input :io_in_0_bits_uop_dst_rtype, width: 2
  input :io_in_0_bits_data, width: 64
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_uop_rob_idx, width: 5
  input :io_in_1_bits_uop_pdst, width: 6
  input :io_in_1_bits_uop_is_amo
  input :io_in_1_bits_uop_uses_stq
  input :io_in_1_bits_uop_dst_rtype, width: 2
  input :io_in_1_bits_data, width: 64
  input :io_in_1_bits_predicated
  output :io_out_valid
  output :io_out_bits_uop_rob_idx, width: 5
  output :io_out_bits_uop_pdst, width: 6
  output :io_out_bits_uop_is_amo
  output :io_out_bits_uop_uses_stq
  output :io_out_bits_uop_dst_rtype, width: 2
  output :io_out_bits_data, width: 64
  output :io_out_bits_predicated

  behavior do
    io_in_1_ready <= (~io_in_0_valid)
    io_out_valid <= (io_in_0_valid | io_in_1_valid)
    io_out_bits_uop_rob_idx <= mux(io_in_0_valid, io_in_0_bits_uop_rob_idx, io_in_1_bits_uop_rob_idx)
    io_out_bits_uop_pdst <= mux(io_in_0_valid, io_in_0_bits_uop_pdst, io_in_1_bits_uop_pdst)
    io_out_bits_uop_is_amo <= mux(io_in_0_valid, io_in_0_bits_uop_is_amo, io_in_1_bits_uop_is_amo)
    io_out_bits_uop_uses_stq <= mux(io_in_0_valid, io_in_0_bits_uop_uses_stq, io_in_1_bits_uop_uses_stq)
    io_out_bits_uop_dst_rtype <= mux(io_in_0_valid, io_in_0_bits_uop_dst_rtype, io_in_1_bits_uop_dst_rtype)
    io_out_bits_data <= mux(io_in_0_valid, io_in_0_bits_data, io_in_1_bits_data)
    io_out_bits_predicated <= ((~io_in_0_valid) & io_in_1_bits_predicated)
  end
end
