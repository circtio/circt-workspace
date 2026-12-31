# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter2_ExeUnitResp.sv:2 (fixed configuration)
class Arbiter2ExeUnitResp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter2_ExeUnitResp"
  end

  output :io_in_0_ready
  input :io_in_0_valid
  input :io_in_0_bits_uop_uopc, width: 7
  input :io_in_0_bits_uop_br_mask, width: 8
  input :io_in_0_bits_uop_rob_idx, width: 5
  input :io_in_0_bits_uop_stq_idx, width: 3
  input :io_in_0_bits_uop_pdst, width: 6
  input :io_in_0_bits_uop_is_amo
  input :io_in_0_bits_uop_uses_stq
  input :io_in_0_bits_uop_dst_rtype, width: 2
  input :io_in_0_bits_uop_fp_val
  input :io_in_0_bits_data, width: 65
  input :io_in_0_bits_predicated
  input :io_in_0_bits_fflags_valid
  input :io_in_0_bits_fflags_bits_uop_rob_idx, width: 5
  input :io_in_0_bits_fflags_bits_flags, width: 5
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_uop_uopc, width: 7
  input :io_in_1_bits_uop_br_mask, width: 8
  input :io_in_1_bits_uop_rob_idx, width: 5
  input :io_in_1_bits_uop_stq_idx, width: 3
  input :io_in_1_bits_uop_pdst, width: 6
  input :io_in_1_bits_uop_is_amo
  input :io_in_1_bits_uop_uses_stq
  input :io_in_1_bits_uop_dst_rtype, width: 2
  input :io_in_1_bits_uop_fp_val
  input :io_in_1_bits_data, width: 65
  input :io_in_1_bits_predicated
  input :io_in_1_bits_fflags_valid
  input :io_in_1_bits_fflags_bits_uop_rob_idx, width: 5
  input :io_in_1_bits_fflags_bits_flags, width: 5
  input :io_out_ready
  output :io_out_valid
  output :io_out_bits_uop_uopc, width: 7
  output :io_out_bits_uop_br_mask, width: 8
  output :io_out_bits_uop_rob_idx, width: 5
  output :io_out_bits_uop_stq_idx, width: 3
  output :io_out_bits_uop_pdst, width: 6
  output :io_out_bits_uop_is_amo
  output :io_out_bits_uop_uses_stq
  output :io_out_bits_uop_dst_rtype, width: 2
  output :io_out_bits_uop_fp_val
  output :io_out_bits_data, width: 65
  output :io_out_bits_predicated
  output :io_out_bits_fflags_valid
  output :io_out_bits_fflags_bits_uop_rob_idx, width: 5
  output :io_out_bits_fflags_bits_flags, width: 5

  behavior do
    io_in_0_ready <= io_out_ready
    io_in_1_ready <= ((~io_in_0_valid) & io_out_ready)
    io_out_valid <= (io_in_0_valid | io_in_1_valid)
    io_out_bits_uop_uopc <= mux(io_in_0_valid, io_in_0_bits_uop_uopc, io_in_1_bits_uop_uopc)
    io_out_bits_uop_br_mask <= mux(io_in_0_valid, io_in_0_bits_uop_br_mask, io_in_1_bits_uop_br_mask)
    io_out_bits_uop_rob_idx <= mux(io_in_0_valid, io_in_0_bits_uop_rob_idx, io_in_1_bits_uop_rob_idx)
    io_out_bits_uop_stq_idx <= mux(io_in_0_valid, io_in_0_bits_uop_stq_idx, io_in_1_bits_uop_stq_idx)
    io_out_bits_uop_pdst <= mux(io_in_0_valid, io_in_0_bits_uop_pdst, io_in_1_bits_uop_pdst)
    io_out_bits_uop_is_amo <= mux(io_in_0_valid, io_in_0_bits_uop_is_amo, io_in_1_bits_uop_is_amo)
    io_out_bits_uop_uses_stq <= mux(io_in_0_valid, io_in_0_bits_uop_uses_stq, io_in_1_bits_uop_uses_stq)
    io_out_bits_uop_dst_rtype <= mux(io_in_0_valid, io_in_0_bits_uop_dst_rtype, io_in_1_bits_uop_dst_rtype)
    io_out_bits_uop_fp_val <= mux(io_in_0_valid, io_in_0_bits_uop_fp_val, io_in_1_bits_uop_fp_val)
    io_out_bits_data <= mux(io_in_0_valid, io_in_0_bits_data, io_in_1_bits_data)
    io_out_bits_predicated <= mux(io_in_0_valid, io_in_0_bits_predicated, io_in_1_bits_predicated)
    io_out_bits_fflags_valid <= mux(io_in_0_valid, io_in_0_bits_fflags_valid, io_in_1_bits_fflags_valid)
    io_out_bits_fflags_bits_uop_rob_idx <= mux(io_in_0_valid, io_in_0_bits_fflags_bits_uop_rob_idx, io_in_1_bits_fflags_bits_uop_rob_idx)
    io_out_bits_fflags_bits_flags <= mux(io_in_0_valid, io_in_0_bits_fflags_bits_flags, io_in_1_bits_fflags_bits_flags)
  end
end
