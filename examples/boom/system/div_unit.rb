# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/DivUnit.sv:46 (fixed configuration)
class DivUnit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "DivUnit"
  end

  input :clock
  input :reset
  output :io_req_ready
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
  input :io_resp_ready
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

  wire :_div_io_req_ready
  wire :_div_io_resp_valid
  wire :r_uop_br_mask, width: 8
  wire :r_uop_rob_idx, width: 5
  wire :r_uop_pdst, width: 6
  wire :r_uop_bypassable
  wire :r_uop_is_amo
  wire :r_uop_uses_stq
  wire :r_uop_dst_rtype, width: 2
  wire :_GEN
  wire :do_kill
  wire :div_io_req_valid

  instance :div, MulDiv
  port :clock => [:div, :clock]
  port :reset => [:div, :reset]
  port [:div, :io_req_ready] => :_div_io_req_ready
  port :div_io_req_valid => [:div, :io_req_valid]
  port :io_req_bits_uop_ctrl_op_fcn => [:div, :io_req_bits_fn]
  port :io_req_bits_uop_ctrl_fcn_dw => [:div, :io_req_bits_dw]
  port :io_req_bits_rs1_data => [:div, :io_req_bits_in1]
  port :io_req_bits_rs2_data => [:div, :io_req_bits_in2]
  port :do_kill => [:div, :io_kill]
  port :io_resp_ready => [:div, :io_resp_ready]
  port [:div, :io_resp_valid] => :_div_io_resp_valid
  port [:div, :io_resp_bits_data] => :io_resp_bits_data

  sequential clock: :clock do
    r_uop_br_mask <= mux(_GEN, (io_req_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask)), (r_uop_br_mask & (~io_brupdate_b1_resolve_mask)))
    r_uop_rob_idx <= mux(_GEN, io_req_bits_uop_rob_idx, r_uop_rob_idx)
    r_uop_pdst <= mux(_GEN, io_req_bits_uop_pdst, r_uop_pdst)
    r_uop_bypassable <= mux(_GEN, io_req_bits_uop_bypassable, r_uop_bypassable)
    r_uop_is_amo <= mux(_GEN, io_req_bits_uop_is_amo, r_uop_is_amo)
    r_uop_uses_stq <= mux(_GEN, io_req_bits_uop_uses_stq, r_uop_uses_stq)
    r_uop_dst_rtype <= mux(_GEN, io_req_bits_uop_dst_rtype, r_uop_dst_rtype)
  end

  behavior do
    _GEN <= (_div_io_req_ready & io_req_valid)
    do_kill <= mux(_GEN, (reduce_or((io_brupdate_b1_mispredict_mask & io_req_bits_uop_br_mask)) | io_req_bits_kill), (reduce_or((io_brupdate_b1_mispredict_mask & r_uop_br_mask)) | io_req_bits_kill))
    io_req_ready <= _div_io_req_ready
    io_resp_valid <= (_div_io_resp_valid & (~do_kill))
    io_resp_bits_uop_rob_idx <= r_uop_rob_idx
    io_resp_bits_uop_pdst <= r_uop_pdst
    io_resp_bits_uop_bypassable <= r_uop_bypassable
    io_resp_bits_uop_is_amo <= r_uop_is_amo
    io_resp_bits_uop_uses_stq <= r_uop_uses_stq
    io_resp_bits_uop_dst_rtype <= r_uop_dst_rtype
    div_io_req_valid <= (io_req_valid & (~do_kill))
  end
end
