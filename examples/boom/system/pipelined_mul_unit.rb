# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/PipelinedMulUnit.sv:46 (fixed configuration)
class PipelinedMulUnit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "PipelinedMulUnit"
  end

  input :clock
  input :reset
  input :io_req_valid
  input :io_req_bits_uop_ctrl_op_fcn, width: 5
  input :io_req_bits_uop_ctrl_fcn_dw
  input :io_req_bits_uop_br_mask, width: 8
  input :io_req_bits_uop_rob_idx, width: 5
  input :io_req_bits_uop_pdst, width: 6
  input :io_req_bits_uop_bypassable
  input :io_req_bits_uop_is_amo
  input :io_req_bits_uop_uses_stq
  input :io_req_bits_uop_dst_rtype, width: 2
  input :io_req_bits_rs1_data, width: 64
  input :io_req_bits_rs2_data, width: 64
  input :io_req_bits_kill
  output :io_resp_valid
  output :io_resp_bits_uop_rob_idx, width: 5
  output :io_resp_bits_uop_pdst, width: 6
  output :io_resp_bits_uop_bypassable
  output :io_resp_bits_uop_is_amo
  output :io_resp_bits_uop_uses_stq
  output :io_resp_bits_uop_dst_rtype, width: 2
  output :io_resp_bits_data, width: 64
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8

  wire :r_valids_0
  wire :r_valids_1
  wire :r_valids_2
  wire :r_uops_0_br_mask, width: 8
  wire :r_uops_0_rob_idx, width: 5
  wire :r_uops_0_pdst, width: 6
  wire :r_uops_0_bypassable
  wire :r_uops_0_is_amo
  wire :r_uops_0_uses_stq
  wire :r_uops_0_dst_rtype, width: 2
  wire :r_uops_1_br_mask, width: 8
  wire :r_uops_1_rob_idx, width: 5
  wire :r_uops_1_pdst, width: 6
  wire :r_uops_1_bypassable
  wire :r_uops_1_is_amo
  wire :r_uops_1_uses_stq
  wire :r_uops_1_dst_rtype, width: 2
  wire :r_uops_2_br_mask, width: 8
  wire :r_uops_2_rob_idx, width: 5
  wire :r_uops_2_pdst, width: 6
  wire :r_uops_2_bypassable
  wire :r_uops_2_is_amo
  wire :r_uops_2_uses_stq
  wire :r_uops_2_dst_rtype, width: 2

  instance :imul, PipelinedMultiplier
  port :clock => [:imul, :clock]
  port :reset => [:imul, :reset]
  port :io_req_valid => [:imul, :io_req_valid]
  port :io_req_bits_uop_ctrl_op_fcn => [:imul, :io_req_bits_fn]
  port :io_req_bits_uop_ctrl_fcn_dw => [:imul, :io_req_bits_dw]
  port :io_req_bits_rs1_data => [:imul, :io_req_bits_in1]
  port :io_req_bits_rs2_data => [:imul, :io_req_bits_in2]
  port [:imul, :io_resp_bits_data] => :io_resp_bits_data

  sequential clock: :clock do
    _r_valids_0_1 = (io_req_valid & ((io_brupdate_b1_mispredict_mask & io_req_bits_uop_br_mask) == lit(0, width: 8)))
    r_valids_0 <= mux(reset, lit(0, width: 1), (_r_valids_0_1 & (~io_req_bits_kill)))
    _r_valids_1_2 = ((r_valids_0 & ((io_brupdate_b1_mispredict_mask & r_uops_0_br_mask) == lit(0, width: 8))) & (~io_req_bits_kill))
    r_valids_1 <= mux(reset, lit(0, width: 1), _r_valids_1_2)
    _r_valids_2_3 = ((r_valids_1 & ((io_brupdate_b1_mispredict_mask & r_uops_1_br_mask) == lit(0, width: 8))) & (~io_req_bits_kill))
    r_valids_2 <= mux(reset, lit(0, width: 1), _r_valids_2_3)
    r_uops_0_br_mask <= (io_req_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    r_uops_0_rob_idx <= io_req_bits_uop_rob_idx
    r_uops_0_pdst <= io_req_bits_uop_pdst
    r_uops_0_bypassable <= io_req_bits_uop_bypassable
    r_uops_0_is_amo <= io_req_bits_uop_is_amo
    r_uops_0_uses_stq <= io_req_bits_uop_uses_stq
    r_uops_0_dst_rtype <= io_req_bits_uop_dst_rtype
    r_uops_1_br_mask <= (r_uops_0_br_mask & (~io_brupdate_b1_resolve_mask))
    r_uops_1_rob_idx <= r_uops_0_rob_idx
    r_uops_1_pdst <= r_uops_0_pdst
    r_uops_1_bypassable <= r_uops_0_bypassable
    r_uops_1_is_amo <= r_uops_0_is_amo
    r_uops_1_uses_stq <= r_uops_0_uses_stq
    r_uops_1_dst_rtype <= r_uops_0_dst_rtype
    r_uops_2_br_mask <= (r_uops_1_br_mask & (~io_brupdate_b1_resolve_mask))
    r_uops_2_rob_idx <= r_uops_1_rob_idx
    r_uops_2_pdst <= r_uops_1_pdst
    r_uops_2_bypassable <= r_uops_1_bypassable
    r_uops_2_is_amo <= r_uops_1_is_amo
    r_uops_2_uses_stq <= r_uops_1_uses_stq
    r_uops_2_dst_rtype <= r_uops_1_dst_rtype
  end

  behavior do
    io_resp_valid <= (r_valids_2 & ((io_brupdate_b1_mispredict_mask & r_uops_2_br_mask) == lit(0, width: 8)))
    io_resp_bits_uop_rob_idx <= r_uops_2_rob_idx
    io_resp_bits_uop_pdst <= r_uops_2_pdst
    io_resp_bits_uop_bypassable <= r_uops_2_bypassable
    io_resp_bits_uop_is_amo <= r_uops_2_is_amo
    io_resp_bits_uop_uses_stq <= r_uops_2_uses_stq
    io_resp_bits_uop_dst_rtype <= r_uops_2_dst_rtype
  end
end
