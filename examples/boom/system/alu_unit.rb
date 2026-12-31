# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/ALUUnit.sv:46 (fixed configuration)
class AluUnit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "ALUUnit"
  end

  input :clock
  input :reset
  input :io_req_valid
  input :io_req_bits_uop_uopc, width: 7
  input :io_req_bits_uop_is_rvc
  input :io_req_bits_uop_ctrl_br_type, width: 4
  input :io_req_bits_uop_ctrl_op1_sel, width: 2
  input :io_req_bits_uop_ctrl_op2_sel, width: 3
  input :io_req_bits_uop_ctrl_imm_sel, width: 3
  input :io_req_bits_uop_ctrl_op_fcn, width: 5
  input :io_req_bits_uop_ctrl_fcn_dw
  input :io_req_bits_uop_ctrl_csr_cmd, width: 3
  input :io_req_bits_uop_is_br
  input :io_req_bits_uop_is_jalr
  input :io_req_bits_uop_is_jal
  input :io_req_bits_uop_is_sfb
  input :io_req_bits_uop_br_mask, width: 8
  input :io_req_bits_uop_br_tag, width: 3
  input :io_req_bits_uop_ftq_idx, width: 4
  input :io_req_bits_uop_edge_inst
  input :io_req_bits_uop_pc_lob, width: 6
  input :io_req_bits_uop_taken
  input :io_req_bits_uop_imm_packed, width: 20
  input :io_req_bits_uop_rob_idx, width: 5
  input :io_req_bits_uop_ldq_idx, width: 3
  input :io_req_bits_uop_stq_idx, width: 3
  input :io_req_bits_uop_pdst, width: 6
  input :io_req_bits_uop_prs1, width: 6
  input :io_req_bits_uop_bypassable
  input :io_req_bits_uop_is_amo
  input :io_req_bits_uop_uses_stq
  input :io_req_bits_uop_dst_rtype, width: 2
  input :io_req_bits_rs1_data, width: 64
  input :io_req_bits_rs2_data, width: 64
  input :io_req_bits_kill
  output :io_resp_valid
  output :io_resp_bits_uop_ctrl_csr_cmd, width: 3
  output :io_resp_bits_uop_imm_packed, width: 20
  output :io_resp_bits_uop_rob_idx, width: 5
  output :io_resp_bits_uop_pdst, width: 6
  output :io_resp_bits_uop_bypassable
  output :io_resp_bits_uop_is_amo
  output :io_resp_bits_uop_uses_stq
  output :io_resp_bits_uop_dst_rtype, width: 2
  output :io_resp_bits_data, width: 64
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  output :io_bypass_0_valid
  output :io_bypass_0_bits_uop_pdst, width: 6
  output :io_bypass_0_bits_uop_dst_rtype, width: 2
  output :io_bypass_0_bits_data, width: 64
  output :io_bypass_1_valid
  output :io_bypass_1_bits_uop_pdst, width: 6
  output :io_bypass_1_bits_uop_dst_rtype, width: 2
  output :io_bypass_1_bits_data, width: 64
  output :io_bypass_2_valid
  output :io_bypass_2_bits_uop_pdst, width: 6
  output :io_bypass_2_bits_uop_dst_rtype, width: 2
  output :io_bypass_2_bits_data, width: 64
  output :io_brinfo_uop_is_rvc
  output :io_brinfo_uop_br_mask, width: 8
  output :io_brinfo_uop_br_tag, width: 3
  output :io_brinfo_uop_ftq_idx, width: 4
  output :io_brinfo_uop_edge_inst
  output :io_brinfo_uop_pc_lob, width: 6
  output :io_brinfo_uop_rob_idx, width: 5
  output :io_brinfo_uop_ldq_idx, width: 3
  output :io_brinfo_uop_stq_idx, width: 3
  output :io_brinfo_valid
  output :io_brinfo_mispredict
  output :io_brinfo_taken
  output :io_brinfo_cfi_type, width: 3
  output :io_brinfo_pc_sel, width: 2
  output :io_brinfo_jalr_target, width: 40
  output :io_brinfo_target_offset, width: 21
  input :io_get_ftq_pc_entry_cfi_idx_valid
  input :io_get_ftq_pc_entry_cfi_idx_bits, width: 2
  input :io_get_ftq_pc_entry_start_bank
  input :io_get_ftq_pc_pc, width: 40
  input :io_get_ftq_pc_next_val
  input :io_get_ftq_pc_next_pc, width: 40

  wire :_alu_io_out, width: 64
  wire :r_valids_0
  wire :r_valids_1
  wire :r_valids_2
  wire :r_uops_0_ctrl_csr_cmd, width: 3
  wire :r_uops_0_br_mask, width: 8
  wire :r_uops_0_imm_packed, width: 20
  wire :r_uops_0_rob_idx, width: 5
  wire :r_uops_0_pdst, width: 6
  wire :r_uops_0_bypassable
  wire :r_uops_0_is_amo
  wire :r_uops_0_uses_stq
  wire :r_uops_0_dst_rtype, width: 2
  wire :r_uops_1_ctrl_csr_cmd, width: 3
  wire :r_uops_1_br_mask, width: 8
  wire :r_uops_1_imm_packed, width: 20
  wire :r_uops_1_rob_idx, width: 5
  wire :r_uops_1_pdst, width: 6
  wire :r_uops_1_bypassable
  wire :r_uops_1_is_amo
  wire :r_uops_1_uses_stq
  wire :r_uops_1_dst_rtype, width: 2
  wire :r_uops_2_ctrl_csr_cmd, width: 3
  wire :r_uops_2_br_mask, width: 8
  wire :r_uops_2_imm_packed, width: 20
  wire :r_uops_2_rob_idx, width: 5
  wire :r_uops_2_pdst, width: 6
  wire :r_uops_2_bypassable
  wire :r_uops_2_is_amo
  wire :r_uops_2_uses_stq
  wire :r_uops_2_dst_rtype, width: 2
  wire :_r_valids_0_T, width: 8
  wire :_imm_xprlen_i4_1_T
  wire :imm_xprlen_i30_20, width: 11
  wire :_imm_xprlen_i11_T_1
  wire :imm_xprlen_i19_12, width: 8
  wire :imm_xprlen_i11
  wire :imm_xprlen_i10_5, width: 5
  wire :imm_xprlen_i4_1, width: 5
  wire :imm_xprlen_i0
  wire :_uop_pc_T_2, width: 40
  wire :br_ltu
  wire :br_lt
  wire :pc_sel, width: 2
  wire :_is_jalr_T
  wire :is_br
  wire :is_jalr
  wire :brinfo_valid
  wire :_jalr_target_xlen_T, width: 64
  wire :jalr_target, width: 40
  wire :r_val_0
  wire :r_val_1
  wire :r_data_0, width: 64
  wire :r_data_1, width: 64
  wire :r_data_2, width: 64
  wire :alu_out, width: 64
  wire :alu_io_in2, width: 64
  wire :alu_io_in1, width: 64

  instance :alu, RocketAlu
  port :io_req_bits_uop_ctrl_fcn_dw => [:alu, :io_dw]
  port :io_req_bits_uop_ctrl_op_fcn => [:alu, :io_fn]
  port :alu_io_in2 => [:alu, :io_in2]
  port :alu_io_in1 => [:alu, :io_in1]
  port [:alu, :io_out] => :_alu_io_out

  sequential clock: :clock do
    r_valids_0 <= mux(reset, lit(0, width: 1), ((io_req_valid & (_r_valids_0_T == lit(0, width: 8))) & (~io_req_bits_kill)))
    _r_valids_1_1 = ((r_valids_0 & ((io_brupdate_b1_mispredict_mask & r_uops_0_br_mask) == lit(0, width: 8))) & (~io_req_bits_kill))
    r_valids_1 <= mux(reset, lit(0, width: 1), _r_valids_1_1)
    _r_valids_2_2 = ((r_valids_1 & ((io_brupdate_b1_mispredict_mask & r_uops_1_br_mask) == lit(0, width: 8))) & (~io_req_bits_kill))
    r_valids_2 <= mux(reset, lit(0, width: 1), _r_valids_2_2)
    r_val_0 <= mux(reset, lit(0, width: 1), io_req_valid)
    r_val_1 <= mux(reset, lit(0, width: 1), r_val_0)
    r_uops_0_ctrl_csr_cmd <= io_req_bits_uop_ctrl_csr_cmd
    r_uops_0_br_mask <= (io_req_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask))
    r_uops_0_imm_packed <= io_req_bits_uop_imm_packed
    r_uops_0_rob_idx <= io_req_bits_uop_rob_idx
    r_uops_0_pdst <= io_req_bits_uop_pdst
    r_uops_0_bypassable <= io_req_bits_uop_bypassable
    r_uops_0_is_amo <= io_req_bits_uop_is_amo
    r_uops_0_uses_stq <= io_req_bits_uop_uses_stq
    r_uops_0_dst_rtype <= io_req_bits_uop_dst_rtype
    r_uops_1_ctrl_csr_cmd <= r_uops_0_ctrl_csr_cmd
    r_uops_1_br_mask <= (r_uops_0_br_mask & (~io_brupdate_b1_resolve_mask))
    r_uops_1_imm_packed <= r_uops_0_imm_packed
    r_uops_1_rob_idx <= r_uops_0_rob_idx
    r_uops_1_pdst <= r_uops_0_pdst
    r_uops_1_bypassable <= r_uops_0_bypassable
    r_uops_1_is_amo <= r_uops_0_is_amo
    r_uops_1_uses_stq <= r_uops_0_uses_stq
    r_uops_1_dst_rtype <= r_uops_0_dst_rtype
    r_uops_2_ctrl_csr_cmd <= r_uops_1_ctrl_csr_cmd
    r_uops_2_br_mask <= (r_uops_1_br_mask & (~io_brupdate_b1_resolve_mask))
    r_uops_2_imm_packed <= r_uops_1_imm_packed
    r_uops_2_rob_idx <= r_uops_1_rob_idx
    r_uops_2_pdst <= r_uops_1_pdst
    r_uops_2_bypassable <= r_uops_1_bypassable
    r_uops_2_is_amo <= r_uops_1_is_amo
    r_uops_2_uses_stq <= r_uops_1_uses_stq
    r_uops_2_dst_rtype <= r_uops_1_dst_rtype
    r_data_0 <= alu_out
    r_data_1 <= r_data_0
    r_data_2 <= r_data_1
  end

  behavior do
    _r_valids_0_T <= (io_brupdate_b1_mispredict_mask & io_req_bits_uop_br_mask)
    _imm_xprlen_i4_1_T <= (io_req_bits_uop_ctrl_imm_sel == lit(3, width: 3))
    imm_xprlen_i30_20 <= mux(_imm_xprlen_i4_1_T, io_req_bits_uop_imm_packed[18..8], io_req_bits_uop_imm_packed[19].replicate(11))
    _imm_xprlen_i11_T_1 <= (io_req_bits_uop_ctrl_imm_sel == lit(4, width: 3))
    imm_xprlen_i19_12 <= mux((_imm_xprlen_i4_1_T | _imm_xprlen_i11_T_1), io_req_bits_uop_imm_packed[7..0], io_req_bits_uop_imm_packed[19].replicate(8))
    _imm_xprlen_i11_3 = mux((_imm_xprlen_i11_T_1 | (io_req_bits_uop_ctrl_imm_sel == lit(2, width: 3))), io_req_bits_uop_imm_packed[8], io_req_bits_uop_imm_packed[19])
    imm_xprlen_i11 <= ((~_imm_xprlen_i4_1_T) & _imm_xprlen_i11_3)
    imm_xprlen_i10_5 <= mux(_imm_xprlen_i4_1_T, lit(0, width: 5), io_req_bits_uop_imm_packed[18..14])
    imm_xprlen_i4_1 <= mux(_imm_xprlen_i4_1_T, lit(0, width: 5), io_req_bits_uop_imm_packed[13..9])
    _imm_xprlen_i0_4 = ((io_req_bits_uop_ctrl_imm_sel == lit(1, width: 3)) | (io_req_bits_uop_ctrl_imm_sel == lit(0, width: 3)))
    imm_xprlen_i0 <= (_imm_xprlen_i0_4 & io_req_bits_uop_imm_packed[8])
    _uop_pc_T_2 <= (cat(io_get_ftq_pc_pc[39..6], io_req_bits_uop_pc_lob) - cat(lit(0, width: 38), io_req_bits_uop_edge_inst, lit(0, width: 1)))
    br_ltu <= (io_req_bits_rs1_data < io_req_bits_rs2_data)
    br_lt <= (((io_req_bits_rs1_data[63] ^ (~io_req_bits_rs2_data[63])) & br_ltu) | (io_req_bits_rs1_data[63] & (~io_req_bits_rs2_data[63])))
    pc_sel <= case_expr(io_req_bits_uop_ctrl_br_type, {
      8 => lit(2, width: 2),
      7 => lit(1, width: 2),
      6 => cat(lit(0, width: 1), br_ltu),
      5 => cat(lit(0, width: 1), br_lt),
      4 => cat(lit(0, width: 1), io_req_bits_rs1_data.uge(io_req_bits_rs2_data)),
      3 => cat(lit(0, width: 1), (~br_lt)),
      2 => cat(lit(0, width: 1), (io_req_bits_rs1_data == io_req_bits_rs2_data)),
      1 => cat(lit(0, width: 1), (io_req_bits_rs1_data != io_req_bits_rs2_data))
    }, default: lit(0, width: 2), width: 2)
    _is_jalr_T <= (cat(io_req_bits_kill, _r_valids_0_T) == lit(0, width: 9))
    is_br <= (((io_req_valid & _is_jalr_T) & io_req_bits_uop_is_br) & (~io_req_bits_uop_is_sfb))
    is_jalr <= ((io_req_valid & _is_jalr_T) & io_req_bits_uop_is_jalr)
    brinfo_valid <= (is_br | is_jalr)
    __jalr_target_xlen_t_5 = cat(
      imm_xprlen_i30_20[0].replicate(44), imm_xprlen_i19_12, imm_xprlen_i11, imm_xprlen_i10_5,
      imm_xprlen_i4_1, imm_xprlen_i0
    )
    _jalr_target_xlen_T <= (io_req_bits_rs1_data + __jalr_target_xlen_t_5).resize(64)
    _jalr_target_6 = mux(((_jalr_target_xlen_T[63..39] == lit(0, width: 25)) | reduce_and(_jalr_target_xlen_T[63..39])), _jalr_target_xlen_T[39], (~_jalr_target_xlen_T[38]))
    jalr_target <= (cat(_jalr_target_6, _jalr_target_xlen_T[38..0]) & lit(0xfffffffffe, width: 40))
    alu_out <= mux((io_req_bits_uop_uopc == lit(109, width: 7)), io_req_bits_rs2_data, _alu_io_out)
    io_resp_valid <= (r_valids_2 & ((io_brupdate_b1_mispredict_mask & r_uops_2_br_mask) == lit(0, width: 8)))
    io_resp_bits_uop_ctrl_csr_cmd <= r_uops_2_ctrl_csr_cmd
    io_resp_bits_uop_imm_packed <= r_uops_2_imm_packed
    io_resp_bits_uop_rob_idx <= r_uops_2_rob_idx
    io_resp_bits_uop_pdst <= r_uops_2_pdst
    io_resp_bits_uop_bypassable <= r_uops_2_bypassable
    io_resp_bits_uop_is_amo <= r_uops_2_is_amo
    io_resp_bits_uop_uses_stq <= r_uops_2_uses_stq
    io_resp_bits_uop_dst_rtype <= r_uops_2_dst_rtype
    io_resp_bits_data <= r_data_2
    io_bypass_0_valid <= io_req_valid
    io_bypass_0_bits_uop_pdst <= io_req_bits_uop_pdst
    io_bypass_0_bits_uop_dst_rtype <= io_req_bits_uop_dst_rtype
    io_bypass_0_bits_data <= alu_out
    io_bypass_1_valid <= r_val_0
    io_bypass_1_bits_uop_pdst <= r_uops_0_pdst
    io_bypass_1_bits_uop_dst_rtype <= r_uops_0_dst_rtype
    io_bypass_1_bits_data <= r_data_0
    io_bypass_2_valid <= r_val_1
    io_bypass_2_bits_uop_pdst <= r_uops_1_pdst
    io_bypass_2_bits_uop_dst_rtype <= r_uops_1_dst_rtype
    io_bypass_2_bits_data <= r_data_1
    io_brinfo_uop_is_rvc <= io_req_bits_uop_is_rvc
    io_brinfo_uop_br_mask <= io_req_bits_uop_br_mask
    io_brinfo_uop_br_tag <= io_req_bits_uop_br_tag
    io_brinfo_uop_ftq_idx <= io_req_bits_uop_ftq_idx
    io_brinfo_uop_edge_inst <= io_req_bits_uop_edge_inst
    io_brinfo_uop_pc_lob <= io_req_bits_uop_pc_lob
    io_brinfo_uop_rob_idx <= io_req_bits_uop_rob_idx
    io_brinfo_uop_ldq_idx <= io_req_bits_uop_ldq_idx
    io_brinfo_uop_stq_idx <= io_req_bits_uop_stq_idx
    io_brinfo_valid <= brinfo_valid
    _io_brinfo_mispredict_7 = (((~io_get_ftq_pc_next_val) | (io_get_ftq_pc_next_pc != jalr_target)) | (~io_get_ftq_pc_entry_cfi_idx_valid))
    _io_brinfo_mispredict_8 = mux((pc_sel == lit(1, width: 2)), (~io_req_bits_uop_taken), ((pc_sel == lit(0, width: 2)) & io_req_bits_uop_taken))
    io_brinfo_mispredict <= mux((pc_sel == lit(2, width: 2)), (_io_brinfo_mispredict_7 | (io_get_ftq_pc_entry_cfi_idx_bits != io_req_bits_uop_pc_lob[2..1])), (brinfo_valid & _io_brinfo_mispredict_8))
    _io_brinfo_taken_9 = ((io_req_valid & _is_jalr_T) & ((io_req_bits_uop_is_br | io_req_bits_uop_is_jalr) | io_req_bits_uop_is_jal))
    io_brinfo_taken <= (_io_brinfo_taken_9 & reduce_or(pc_sel))
    io_brinfo_cfi_type <= mux(is_jalr, lit(3, width: 3), cat(lit(0, width: 2), is_br))
    io_brinfo_pc_sel <= pc_sel
    io_brinfo_jalr_target <= jalr_target
    io_brinfo_target_offset <= cat(
      imm_xprlen_i30_20[0], imm_xprlen_i19_12, imm_xprlen_i11, imm_xprlen_i10_5, imm_xprlen_i4_1,
      imm_xprlen_i0
    )
    _alu_io_in2_10 = cat(
      io_req_bits_uop_imm_packed[19].replicate(33), imm_xprlen_i30_20, imm_xprlen_i19_12,
      imm_xprlen_i11, imm_xprlen_i10_5, imm_xprlen_i4_1, imm_xprlen_i0
    )
    _alu_io_in2_11 = mux((io_req_bits_uop_ctrl_op2_sel == lit(3, width: 3)), mux(io_req_bits_uop_is_rvc, lit(2, width: 3), lit(4, width: 3)), lit(0, width: 3))
    alu_io_in2 <= case_expr(io_req_bits_uop_ctrl_op2_sel, {
      1 => _alu_io_in2_10,
      4 => cat(lit(0, width: 59), io_req_bits_uop_prs1[4..0]),
      0 => io_req_bits_rs2_data
    }, default: cat(lit(0, width: 61), _alu_io_in2_11), width: 64)
    alu_io_in1 <= case_expr(io_req_bits_uop_ctrl_op1_sel, {
      0 => io_req_bits_rs1_data,
      2 => cat(_uop_pc_T_2[39].replicate(24), _uop_pc_T_2)
    }, default: lit(0, width: 64), width: 64)
  end
end
