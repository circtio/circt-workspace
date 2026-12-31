# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FDivSqrtUnit.sv:64 (fixed configuration)
class FDivSqrtUnit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "FDivSqrtUnit"
  end

  input :clock
  input :reset
  output :io_req_ready
  input :io_req_valid
  input :io_req_bits_uop_uopc, width: 7
  input :io_req_bits_uop_br_mask, width: 8
  input :io_req_bits_uop_imm_packed, width: 20
  input :io_req_bits_uop_rob_idx, width: 5
  input :io_req_bits_uop_pdst, width: 6
  input :io_req_bits_uop_is_amo
  input :io_req_bits_uop_uses_ldq
  input :io_req_bits_uop_uses_stq
  input :io_req_bits_uop_dst_rtype, width: 2
  input :io_req_bits_uop_fp_val
  input :io_req_bits_rs1_data, width: 65
  input :io_req_bits_rs2_data, width: 65
  input :io_req_bits_kill
  input :io_resp_ready
  output :io_resp_valid
  output :io_resp_bits_uop_rob_idx, width: 5
  output :io_resp_bits_uop_pdst, width: 6
  output :io_resp_bits_uop_is_amo
  output :io_resp_bits_uop_uses_ldq
  output :io_resp_bits_uop_uses_stq
  output :io_resp_bits_uop_dst_rtype, width: 2
  output :io_resp_bits_uop_fp_val
  output :io_resp_bits_data, width: 65
  output :io_resp_bits_fflags_valid
  output :io_resp_bits_fflags_bits_uop_rob_idx, width: 5
  output :io_resp_bits_fflags_bits_flags, width: 5
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b1_mispredict_mask, width: 8
  input :io_fcsr_rm, width: 3

  wire :output_buffer_available
  wire :_downvert_d2s_io_out, width: 33
  wire :_downvert_d2s_io_exceptionFlags, width: 5
  wire :_divsqrt_io_inReady_div
  wire :_divsqrt_io_inReady_sqrt
  wire :_divsqrt_io_outValid_div
  wire :_divsqrt_io_outValid_sqrt
  wire :_divsqrt_io_out, width: 65
  wire :_divsqrt_io_exceptionFlags, width: 5
  wire :_in2_upconvert_s2d_io_out, width: 65
  wire :_in1_upconvert_s2d_io_out, width: 65
  wire :_fdiv_decoder_io_sigs_typeTagIn, width: 2
  wire :_fdiv_decoder_io_sigs_div
  wire :_fdiv_decoder_io_sigs_sqrt
  wire :r_buffer_val
  wire :r_buffer_req_uop_br_mask, width: 8
  wire :r_buffer_req_uop_rob_idx, width: 5
  wire :r_buffer_req_uop_pdst, width: 6
  wire :r_buffer_req_uop_is_amo
  wire :r_buffer_req_uop_uses_ldq
  wire :r_buffer_req_uop_uses_stq
  wire :r_buffer_req_uop_dst_rtype, width: 2
  wire :r_buffer_req_uop_fp_val
  wire :r_buffer_fin_typeTagIn, width: 2
  wire :r_buffer_fin_div
  wire :r_buffer_fin_sqrt
  wire :r_buffer_fin_rm, width: 3
  wire :r_buffer_fin_in1, width: 65
  wire :r_buffer_fin_in2, width: 65
  wire :r_divsqrt_val
  wire :r_divsqrt_killed
  wire :r_divsqrt_fin_typeTagIn, width: 2
  wire :r_divsqrt_fin_rm, width: 3
  wire :r_divsqrt_uop_br_mask, width: 8
  wire :r_divsqrt_uop_rob_idx, width: 5
  wire :r_divsqrt_uop_pdst, width: 6
  wire :r_divsqrt_uop_is_amo
  wire :r_divsqrt_uop_uses_ldq
  wire :r_divsqrt_uop_uses_stq
  wire :r_divsqrt_uop_dst_rtype, width: 2
  wire :r_divsqrt_uop_fp_val
  wire :divsqrt_io_inValid
  wire :r_out_val
  wire :r_out_uop_br_mask, width: 8
  wire :r_out_uop_rob_idx, width: 5
  wire :r_out_uop_pdst, width: 6
  wire :r_out_uop_is_amo
  wire :r_out_uop_uses_ldq
  wire :r_out_uop_uses_stq
  wire :r_out_uop_dst_rtype, width: 2
  wire :r_out_uop_fp_val
  wire :r_out_flags_double, width: 5
  wire :r_out_wdata_double, width: 65
  wire :_io_resp_valid_T, width: 8
  wire :_GEN
  wire :_io_resp_bits_data_T
  wire :io_resp_valid_0
  wire :_GEN_0
  wire :_r_divsqrt_killed_T_4, width: 8
  wire :_GEN_1
  wire :_r_out_val_T_1, width: 8
  wire :_GEN_2
  wire :in1_upconvert_s2d_io_in, width: 33
  wire :in2_upconvert_s2d_io_in, width: 33
  wire :divsqrt_io_b, width: 65
  wire :downvert_d2s_io_detectTininess

  instance :fdiv_decoder, UopCodeFDivDecoder
  port :io_req_bits_uop_uopc => [:fdiv_decoder, :io_uopc]
  port [:fdiv_decoder, :io_sigs_typeTagIn] => :_fdiv_decoder_io_sigs_typeTagIn
  port [:fdiv_decoder, :io_sigs_div] => :_fdiv_decoder_io_sigs_div
  port [:fdiv_decoder, :io_sigs_sqrt] => :_fdiv_decoder_io_sigs_sqrt

  instance :in1_upconvert_s2d, RecFnToRecFn1
  port :in1_upconvert_s2d_io_in => [:in1_upconvert_s2d, :io_in]
  port [:in1_upconvert_s2d, :io_out] => :_in1_upconvert_s2d_io_out

  instance :in2_upconvert_s2d, RecFnToRecFn1
  port :in2_upconvert_s2d_io_in => [:in2_upconvert_s2d, :io_in]
  port [:in2_upconvert_s2d, :io_out] => :_in2_upconvert_s2d_io_out

  instance :divsqrt, DivSqrtRecF64
  port :clock => [:divsqrt, :clock]
  port :reset => [:divsqrt, :reset]
  port [:divsqrt, :io_inReady_div] => :_divsqrt_io_inReady_div
  port [:divsqrt, :io_inReady_sqrt] => :_divsqrt_io_inReady_sqrt
  port :divsqrt_io_inValid => [:divsqrt, :io_inValid]
  port :r_buffer_fin_sqrt => [:divsqrt, :io_sqrtOp]
  port :r_buffer_fin_in1 => [:divsqrt, :io_a]
  port :divsqrt_io_b => [:divsqrt, :io_b]
  port :r_buffer_fin_rm => [:divsqrt, :io_roundingMode]
  port [:divsqrt, :io_outValid_div] => :_divsqrt_io_outValid_div
  port [:divsqrt, :io_outValid_sqrt] => :_divsqrt_io_outValid_sqrt
  port [:divsqrt, :io_out] => :_divsqrt_io_out
  port [:divsqrt, :io_exceptionFlags] => :_divsqrt_io_exceptionFlags

  instance :downvert_d2s, RecFnToRecFn
  port :r_out_wdata_double => [:downvert_d2s, :io_in]
  port :r_divsqrt_fin_rm => [:downvert_d2s, :io_roundingMode]
  port :downvert_d2s_io_detectTininess => [:downvert_d2s, :io_detectTininess]
  port [:downvert_d2s, :io_out] => :_downvert_d2s_io_out
  port [:downvert_d2s, :io_exceptionFlags] => :_downvert_d2s_io_exceptionFlags

  sequential clock: :clock do
    _r_buffer_val_1 = ((~_GEN_2) & (_GEN_1 | (((_r_divsqrt_killed_T_4 == lit(0, width: 8)) & (~io_req_bits_kill)) & r_buffer_val)))
    r_buffer_val <= mux(reset, lit(0, width: 1), _r_buffer_val_1)
    r_divsqrt_val <= mux(reset, lit(0, width: 1), ((~_GEN) & (_GEN_2 | r_divsqrt_val)))
    _r_out_val_2 = mux(_GEN, (((~r_divsqrt_killed) & (_r_out_val_T_1 == lit(0, width: 8))) & (~io_req_bits_kill)), ((~(reduce_or(cat(io_resp_ready, _io_resp_valid_T)) | io_req_bits_kill)) & r_out_val))
    r_out_val <= mux(reset, lit(0, width: 1), _r_out_val_2)
    r_buffer_req_uop_br_mask <= mux(_GEN_1, (io_req_bits_uop_br_mask & (~io_brupdate_b1_resolve_mask)), (r_buffer_req_uop_br_mask & (~io_brupdate_b1_resolve_mask)))
    r_buffer_req_uop_rob_idx <= mux(_GEN_1, io_req_bits_uop_rob_idx, r_buffer_req_uop_rob_idx)
    r_buffer_req_uop_pdst <= mux(_GEN_1, io_req_bits_uop_pdst, r_buffer_req_uop_pdst)
    r_buffer_req_uop_is_amo <= mux(_GEN_1, io_req_bits_uop_is_amo, r_buffer_req_uop_is_amo)
    r_buffer_req_uop_uses_ldq <= mux(_GEN_1, io_req_bits_uop_uses_ldq, r_buffer_req_uop_uses_ldq)
    r_buffer_req_uop_uses_stq <= mux(_GEN_1, io_req_bits_uop_uses_stq, r_buffer_req_uop_uses_stq)
    r_buffer_req_uop_dst_rtype <= mux(_GEN_1, io_req_bits_uop_dst_rtype, r_buffer_req_uop_dst_rtype)
    r_buffer_req_uop_fp_val <= mux(_GEN_1, io_req_bits_uop_fp_val, r_buffer_req_uop_fp_val)
    r_buffer_fin_typeTagIn <= mux(_GEN_1, _fdiv_decoder_io_sigs_typeTagIn, r_buffer_fin_typeTagIn)
    r_buffer_fin_div <= mux(_GEN_1, _fdiv_decoder_io_sigs_div, r_buffer_fin_div)
    r_buffer_fin_sqrt <= mux(_GEN_1, _fdiv_decoder_io_sigs_sqrt, r_buffer_fin_sqrt)
    r_buffer_fin_rm <= mux(_GEN_1, mux(reduce_and(io_req_bits_uop_imm_packed[2..0]), io_fcsr_rm, io_req_bits_uop_imm_packed[2..0]), r_buffer_fin_rm)
    r_buffer_fin_in1 <= mux(_GEN_1, mux(_GEN_0, _in1_upconvert_s2d_io_out, io_req_bits_rs1_data), r_buffer_fin_in1)
    r_buffer_fin_in2 <= mux(_GEN_1, mux(_GEN_0, _in2_upconvert_s2d_io_out, io_req_bits_rs2_data), r_buffer_fin_in2)
    r_divsqrt_killed <= mux(_GEN_2, (reduce_or(_r_divsqrt_killed_T_4) | io_req_bits_kill), (reduce_or(cat(r_divsqrt_killed, _r_out_val_T_1)) | io_req_bits_kill))
    r_divsqrt_fin_typeTagIn <= mux(_GEN_2, r_buffer_fin_typeTagIn, r_divsqrt_fin_typeTagIn)
    r_divsqrt_fin_rm <= mux(_GEN_2, r_buffer_fin_rm, r_divsqrt_fin_rm)
    r_divsqrt_uop_rob_idx <= mux(_GEN_2, r_buffer_req_uop_rob_idx, r_divsqrt_uop_rob_idx)
    r_divsqrt_uop_pdst <= mux(_GEN_2, r_buffer_req_uop_pdst, r_divsqrt_uop_pdst)
    r_divsqrt_uop_is_amo <= mux(_GEN_2, r_buffer_req_uop_is_amo, r_divsqrt_uop_is_amo)
    r_divsqrt_uop_uses_ldq <= mux(_GEN_2, r_buffer_req_uop_uses_ldq, r_divsqrt_uop_uses_ldq)
    r_divsqrt_uop_uses_stq <= mux(_GEN_2, r_buffer_req_uop_uses_stq, r_divsqrt_uop_uses_stq)
    r_divsqrt_uop_dst_rtype <= mux(_GEN_2, r_buffer_req_uop_dst_rtype, r_divsqrt_uop_dst_rtype)
    r_divsqrt_uop_fp_val <= mux(_GEN_2, r_buffer_req_uop_fp_val, r_divsqrt_uop_fp_val)
    r_divsqrt_uop_br_mask <= mux(_GEN_2, (r_buffer_req_uop_br_mask & (~io_brupdate_b1_resolve_mask)), (r_divsqrt_uop_br_mask & (~io_brupdate_b1_resolve_mask)))
    r_out_uop_br_mask <= mux(_GEN, (r_divsqrt_uop_br_mask & (~io_brupdate_b1_resolve_mask)), (r_out_uop_br_mask & (~io_brupdate_b1_resolve_mask)))
    r_out_uop_rob_idx <= mux(_GEN, r_divsqrt_uop_rob_idx, r_out_uop_rob_idx)
    r_out_uop_pdst <= mux(_GEN, r_divsqrt_uop_pdst, r_out_uop_pdst)
    r_out_uop_is_amo <= mux(_GEN, r_divsqrt_uop_is_amo, r_out_uop_is_amo)
    r_out_uop_uses_ldq <= mux(_GEN, r_divsqrt_uop_uses_ldq, r_out_uop_uses_ldq)
    r_out_uop_uses_stq <= mux(_GEN, r_divsqrt_uop_uses_stq, r_out_uop_uses_stq)
    r_out_uop_dst_rtype <= mux(_GEN, r_divsqrt_uop_dst_rtype, r_out_uop_dst_rtype)
    r_out_uop_fp_val <= mux(_GEN, r_divsqrt_uop_fp_val, r_out_uop_fp_val)
    r_out_flags_double <= mux(_GEN, _divsqrt_io_exceptionFlags, r_out_flags_double)
    _r_out_wdata_double_3 = ((_divsqrt_io_out[63..61] != lit(7, width: 3)).replicate(65) | lit(0x1efefffffffffffff, width: 65))
    r_out_wdata_double <= mux(_GEN, (_r_out_wdata_double_3 & _divsqrt_io_out), r_out_wdata_double)
  end

  behavior do
    divsqrt_io_inValid <= (((r_buffer_val & (r_buffer_fin_div | r_buffer_fin_sqrt)) & (~r_divsqrt_val)) & output_buffer_available)
    output_buffer_available <= (~r_out_val)
    _io_resp_valid_T <= (io_brupdate_b1_mispredict_mask & r_out_uop_br_mask)
    _GEN <= (_divsqrt_io_outValid_div | _divsqrt_io_outValid_sqrt)
    _io_resp_bits_data_T <= (r_divsqrt_fin_typeTagIn == lit(0, width: 2))
    io_resp_valid_0 <= (r_out_val & (_io_resp_valid_T == lit(0, width: 8)))
    _GEN_0 <= (_fdiv_decoder_io_sigs_typeTagIn == lit(0, width: 2))
    _r_divsqrt_killed_T_4 <= (io_brupdate_b1_mispredict_mask & r_buffer_req_uop_br_mask)
    __gen_1_4 = (io_req_valid & ((io_brupdate_b1_mispredict_mask & io_req_bits_uop_br_mask) == lit(0, width: 8)))
    _GEN_1 <= (__gen_1_4 & (~io_req_bits_kill))
    _r_out_val_T_1 <= (io_brupdate_b1_mispredict_mask & r_divsqrt_uop_br_mask)
    _GEN_2 <= (divsqrt_io_inValid & mux(r_buffer_fin_sqrt, _divsqrt_io_inReady_sqrt, _divsqrt_io_inReady_div))
    io_req_ready <= (~r_buffer_val)
    io_resp_valid <= io_resp_valid_0
    io_resp_bits_uop_rob_idx <= r_out_uop_rob_idx
    io_resp_bits_uop_pdst <= r_out_uop_pdst
    io_resp_bits_uop_is_amo <= r_out_uop_is_amo
    io_resp_bits_uop_uses_ldq <= r_out_uop_uses_ldq
    io_resp_bits_uop_uses_stq <= r_out_uop_uses_stq
    io_resp_bits_uop_dst_rtype <= r_out_uop_dst_rtype
    io_resp_bits_uop_fp_val <= r_out_uop_fp_val
    _io_resp_bits_data_5 = cat(
      lit(0xfff, width: 12), _downvert_d2s_io_out[31], lit(0xfffff, width: 20),
      _downvert_d2s_io_out[32], _downvert_d2s_io_out[30..0]
    )
    io_resp_bits_data <= mux(_io_resp_bits_data_T, _io_resp_bits_data_5, r_out_wdata_double)
    io_resp_bits_fflags_valid <= io_resp_valid_0
    io_resp_bits_fflags_bits_uop_rob_idx <= r_out_uop_rob_idx
    io_resp_bits_fflags_bits_flags <= (r_out_flags_double | mux(_io_resp_bits_data_T, _downvert_d2s_io_exceptionFlags, lit(0, width: 5)))
    in1_upconvert_s2d_io_in <= (cat(io_req_bits_rs1_data[31], io_req_bits_rs1_data[52], io_req_bits_rs1_data[30..0]) | mux(reduce_and(io_req_bits_rs1_data[64..60]), lit(0, width: 33), lit(0xe0400000, width: 33)))
    in2_upconvert_s2d_io_in <= (cat(io_req_bits_rs2_data[31], io_req_bits_rs2_data[52], io_req_bits_rs2_data[30..0]) | mux(reduce_and(io_req_bits_rs2_data[64..60]), lit(0, width: 33), lit(0xe0400000, width: 33)))
    divsqrt_io_b <= mux(r_buffer_fin_sqrt, r_buffer_fin_in1, r_buffer_fin_in2)
    downvert_d2s_io_detectTininess <= lit(0, width: 1)
  end
end
