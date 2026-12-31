# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/FPU.sv:46 (fixed configuration)
class Fpu < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "FPU"
  end

  input :clock
  input :reset
  input :io_req_valid
  input :io_req_bits_uop_uopc, width: 7
  input :io_req_bits_uop_imm_packed, width: 20
  input :io_req_bits_rs1_data, width: 65
  input :io_req_bits_rs2_data, width: 65
  input :io_req_bits_rs3_data, width: 65
  input :io_req_bits_fcsr_rm, width: 3
  output :io_resp_bits_data, width: 65
  output :io_resp_bits_fflags_valid
  output :io_resp_bits_fflags_bits_flags, width: 5

  wire :_fpmu_io_out_valid
  wire :_fpmu_io_out_bits_data, width: 65
  wire :_fpmu_io_out_bits_exc, width: 5
  wire :_fpiu_io_out_bits_lt
  wire :_fpiu_io_out_bits_toint, width: 64
  wire :_fpiu_io_out_bits_exc, width: 5
  wire :_sfma_io_in_bits_fma_decoder_io_cmd, width: 2
  wire :_sfma_io_out_valid
  wire :_sfma_io_out_bits_data, width: 65
  wire :_sfma_io_out_bits_exc, width: 5
  wire :_dfma_io_in_bits_fma_decoder_io_cmd, width: 2
  wire :_dfma_io_out_valid
  wire :_dfma_io_out_bits_data, width: 65
  wire :_dfma_io_out_bits_exc, width: 5
  wire :_fp_decoder_io_sigs_ren2
  wire :_fp_decoder_io_sigs_ren3
  wire :_fp_decoder_io_sigs_swap23
  wire :_fp_decoder_io_sigs_typeTagIn, width: 2
  wire :_fp_decoder_io_sigs_typeTagOut, width: 2
  wire :_fp_decoder_io_sigs_toint
  wire :_fp_decoder_io_sigs_fastpipe
  wire :_fp_decoder_io_sigs_fma
  wire :_fp_decoder_io_sigs_wflags
  wire :fp_rm, width: 3
  wire :_sfma_io_in_valid_T
  wire :_fpmu_double_T_1
  wire :_sfma_io_in_bits_req_in2_T_1, width: 33
  wire :fpiu_io_in_valid
  wire :fpiu_io_in_bits_req_in1_prev_prev_expOut_expCode, width: 3
  wire :_fpiu_io_in_bits_req_in1_prev_prev_expOut_commonCase_T_2, width: 12
  wire :fpmu_io_in_bits_in1, width: 65
  wire :fpiu_io_in_bits_req_in2_prev_prev_expOut_expCode, width: 3
  wire :_fpiu_io_in_bits_req_in2_prev_prev_expOut_commonCase_T_2, width: 12
  wire :fpmu_io_in_bits_in2, width: 65
  wire :fpiu_out_REG
  wire :fpiu_out_pipe_v
  wire :fpiu_out_pipe_b_toint, width: 64
  wire :fpiu_out_pipe_b_exc, width: 5
  wire :fpiu_out_pipe_pipe_v
  wire :fpiu_out_pipe_pipe_b_toint, width: 64
  wire :fpiu_out_pipe_pipe_b_exc, width: 5
  wire :fpiu_out_pipe_pipe_pipe_v
  wire :fpiu_out_pipe_pipe_pipe_b_toint, width: 64
  wire :fpiu_out_pipe_pipe_pipe_b_exc, width: 5
  wire :fpmu_io_in_valid
  wire :fpmu_double_pipe_v
  wire :fpmu_double_pipe_b
  wire :fpmu_double_pipe_pipe_v
  wire :fpmu_double_pipe_pipe_b
  wire :fpmu_double_pipe_pipe_pipe_v
  wire :fpmu_double_pipe_pipe_pipe_b
  wire :fpmu_double_pipe_pipe_pipe_pipe_b
  wire :dfma_io_in_valid
  wire :dfma_io_in_bits_in3, width: 65
  wire :sfma_io_in_valid
  wire :sfma_io_in_bits_in1, width: 65
  wire :sfma_io_in_bits_in2, width: 65
  wire :sfma_io_in_bits_in3, width: 65
  wire :fpiu_io_in_bits_typ, width: 2
  wire :fpiu_io_in_bits_fmt, width: 2

  instance :fp_decoder, UopCodeFpuDecoder
  port :io_req_bits_uop_uopc => [:fp_decoder, :io_uopc]
  port [:fp_decoder, :io_sigs_ren2] => :_fp_decoder_io_sigs_ren2
  port [:fp_decoder, :io_sigs_ren3] => :_fp_decoder_io_sigs_ren3
  port [:fp_decoder, :io_sigs_swap23] => :_fp_decoder_io_sigs_swap23
  port [:fp_decoder, :io_sigs_typeTagIn] => :_fp_decoder_io_sigs_typeTagIn
  port [:fp_decoder, :io_sigs_typeTagOut] => :_fp_decoder_io_sigs_typeTagOut
  port [:fp_decoder, :io_sigs_toint] => :_fp_decoder_io_sigs_toint
  port [:fp_decoder, :io_sigs_fastpipe] => :_fp_decoder_io_sigs_fastpipe
  port [:fp_decoder, :io_sigs_fma] => :_fp_decoder_io_sigs_fma
  port [:fp_decoder, :io_sigs_wflags] => :_fp_decoder_io_sigs_wflags

  instance :dfma, FpufmaPipeL4F64
  port :clock => [:dfma, :clock]
  port :reset => [:dfma, :reset]
  port :dfma_io_in_valid => [:dfma, :io_in_valid]
  port :_fp_decoder_io_sigs_ren3 => [:dfma, :io_in_bits_ren3]
  port :_fp_decoder_io_sigs_swap23 => [:dfma, :io_in_bits_swap23]
  port :fp_rm => [:dfma, :io_in_bits_rm]
  port :_dfma_io_in_bits_fma_decoder_io_cmd => [:dfma, :io_in_bits_fmaCmd]
  port :io_req_bits_rs1_data => [:dfma, :io_in_bits_in1]
  port :io_req_bits_rs2_data => [:dfma, :io_in_bits_in2]
  port :dfma_io_in_bits_in3 => [:dfma, :io_in_bits_in3]
  port [:dfma, :io_out_valid] => :_dfma_io_out_valid
  port [:dfma, :io_out_bits_data] => :_dfma_io_out_bits_data
  port [:dfma, :io_out_bits_exc] => :_dfma_io_out_bits_exc

  instance :dfma_io_in_bits_fma_decoder, FmaDecoder
  port :io_req_bits_uop_uopc => [:dfma_io_in_bits_fma_decoder, :io_uopc]
  port [:dfma_io_in_bits_fma_decoder, :io_cmd] => :_dfma_io_in_bits_fma_decoder_io_cmd

  instance :sfma, FpufmaPipeL4F32
  port :clock => [:sfma, :clock]
  port :reset => [:sfma, :reset]
  port :sfma_io_in_valid => [:sfma, :io_in_valid]
  port :_fp_decoder_io_sigs_ren3 => [:sfma, :io_in_bits_ren3]
  port :_fp_decoder_io_sigs_swap23 => [:sfma, :io_in_bits_swap23]
  port :fp_rm => [:sfma, :io_in_bits_rm]
  port :_sfma_io_in_bits_fma_decoder_io_cmd => [:sfma, :io_in_bits_fmaCmd]
  port :sfma_io_in_bits_in1 => [:sfma, :io_in_bits_in1]
  port :sfma_io_in_bits_in2 => [:sfma, :io_in_bits_in2]
  port :sfma_io_in_bits_in3 => [:sfma, :io_in_bits_in3]
  port [:sfma, :io_out_valid] => :_sfma_io_out_valid
  port [:sfma, :io_out_bits_data] => :_sfma_io_out_bits_data
  port [:sfma, :io_out_bits_exc] => :_sfma_io_out_bits_exc

  instance :sfma_io_in_bits_fma_decoder, FmaDecoder
  port :io_req_bits_uop_uopc => [:sfma_io_in_bits_fma_decoder, :io_uopc]
  port [:sfma_io_in_bits_fma_decoder, :io_cmd] => :_sfma_io_in_bits_fma_decoder_io_cmd

  instance :fpiu, FpToInt
  port :clock => [:fpiu, :clock]
  port :fpiu_io_in_valid => [:fpiu, :io_in_valid]
  port :_fp_decoder_io_sigs_ren2 => [:fpiu, :io_in_bits_ren2]
  port :_fp_decoder_io_sigs_typeTagOut => [:fpiu, :io_in_bits_typeTagOut]
  port :_fp_decoder_io_sigs_wflags => [:fpiu, :io_in_bits_wflags]
  port :fp_rm => [:fpiu, :io_in_bits_rm]
  port :fpiu_io_in_bits_typ => [:fpiu, :io_in_bits_typ]
  port :fpiu_io_in_bits_fmt => [:fpiu, :io_in_bits_fmt]
  port :fpmu_io_in_bits_in1 => [:fpiu, :io_in_bits_in1]
  port :fpmu_io_in_bits_in2 => [:fpiu, :io_in_bits_in2]
  port [:fpiu, :io_out_bits_lt] => :_fpiu_io_out_bits_lt
  port [:fpiu, :io_out_bits_toint] => :_fpiu_io_out_bits_toint
  port [:fpiu, :io_out_bits_exc] => :_fpiu_io_out_bits_exc

  instance :fpmu, FpToFp
  port :clock => [:fpmu, :clock]
  port :reset => [:fpmu, :reset]
  port :fpmu_io_in_valid => [:fpmu, :io_in_valid]
  port :_fp_decoder_io_sigs_ren2 => [:fpmu, :io_in_bits_ren2]
  port :_fp_decoder_io_sigs_typeTagOut => [:fpmu, :io_in_bits_typeTagOut]
  port :_fp_decoder_io_sigs_wflags => [:fpmu, :io_in_bits_wflags]
  port :fp_rm => [:fpmu, :io_in_bits_rm]
  port :fpmu_io_in_bits_in1 => [:fpmu, :io_in_bits_in1]
  port :fpmu_io_in_bits_in2 => [:fpmu, :io_in_bits_in2]
  port [:fpmu, :io_out_valid] => :_fpmu_io_out_valid
  port [:fpmu, :io_out_bits_data] => :_fpmu_io_out_bits_data
  port [:fpmu, :io_out_bits_exc] => :_fpmu_io_out_bits_exc
  port :_fpiu_io_out_bits_lt => [:fpmu, :io_lt]

  sequential clock: :clock do
    fpiu_out_REG <= (fpiu_io_in_valid & (~_fp_decoder_io_sigs_fastpipe))
    fpiu_out_pipe_b_toint <= mux(fpiu_out_REG, _fpiu_io_out_bits_toint, fpiu_out_pipe_b_toint)
    fpiu_out_pipe_b_exc <= mux(fpiu_out_REG, _fpiu_io_out_bits_exc, fpiu_out_pipe_b_exc)
    fpiu_out_pipe_pipe_b_toint <= mux(fpiu_out_pipe_v, fpiu_out_pipe_b_toint, fpiu_out_pipe_pipe_b_toint)
    fpiu_out_pipe_pipe_b_exc <= mux(fpiu_out_pipe_v, fpiu_out_pipe_b_exc, fpiu_out_pipe_pipe_b_exc)
    fpiu_out_pipe_pipe_pipe_b_toint <= mux(fpiu_out_pipe_pipe_v, fpiu_out_pipe_pipe_b_toint, fpiu_out_pipe_pipe_pipe_b_toint)
    fpiu_out_pipe_pipe_pipe_b_exc <= mux(fpiu_out_pipe_pipe_v, fpiu_out_pipe_pipe_b_exc, fpiu_out_pipe_pipe_pipe_b_exc)
    fpmu_double_pipe_b <= mux(fpmu_io_in_valid, _fpmu_double_T_1, fpmu_double_pipe_b)
    fpmu_double_pipe_pipe_b <= mux(fpmu_double_pipe_v, fpmu_double_pipe_b, fpmu_double_pipe_pipe_b)
    fpmu_double_pipe_pipe_pipe_b <= mux(fpmu_double_pipe_pipe_v, fpmu_double_pipe_pipe_b, fpmu_double_pipe_pipe_pipe_b)
    fpmu_double_pipe_pipe_pipe_pipe_b <= mux(fpmu_double_pipe_pipe_pipe_v, fpmu_double_pipe_pipe_pipe_b, fpmu_double_pipe_pipe_pipe_pipe_b)
    fpiu_out_pipe_v <= mux(reset, lit(0, width: 1), fpiu_out_REG)
    fpiu_out_pipe_pipe_v <= mux(reset, lit(0, width: 1), fpiu_out_pipe_v)
    fpiu_out_pipe_pipe_pipe_v <= mux(reset, lit(0, width: 1), fpiu_out_pipe_pipe_v)
    fpmu_double_pipe_v <= mux(reset, lit(0, width: 1), fpmu_io_in_valid)
    fpmu_double_pipe_pipe_v <= mux(reset, lit(0, width: 1), fpmu_double_pipe_v)
    fpmu_double_pipe_pipe_pipe_v <= mux(reset, lit(0, width: 1), fpmu_double_pipe_pipe_v)
  end

  behavior do
    fp_rm <= mux(reduce_and(io_req_bits_uop_imm_packed[2..0]), io_req_bits_fcsr_rm, io_req_bits_uop_imm_packed[2..0])
    _sfma_io_in_valid_T <= (io_req_valid & _fp_decoder_io_sigs_fma)
    _fpmu_double_T_1 <= (_fp_decoder_io_sigs_typeTagOut == lit(1, width: 2))
    _sfma_io_in_bits_req_in2_T_1 <= (cat(io_req_bits_rs2_data[31], io_req_bits_rs2_data[52], io_req_bits_rs2_data[30..0]) | mux(reduce_and(io_req_bits_rs2_data[64..60]), lit(0, width: 33), lit(0xe0400000, width: 33)))
    fpiu_io_in_valid <= (io_req_valid & (_fp_decoder_io_sigs_toint | (_fp_decoder_io_sigs_fastpipe & _fp_decoder_io_sigs_wflags)))
    fpiu_io_in_bits_req_in1_prev_prev_expOut_expCode <= cat(io_req_bits_rs1_data[52], io_req_bits_rs1_data[30..29])
    _fpiu_io_in_bits_req_in1_prev_prev_expOut_commonCase_T_2 <= (cat(lit(0, width: 3), io_req_bits_rs1_data[52], io_req_bits_rs1_data[30..23]) + lit(0x700, width: 12)).resize(12)
    _fpmu_io_in_bits_in1_1 = ((fpiu_io_in_bits_req_in1_prev_prev_expOut_expCode == lit(0, width: 3)) | (fpiu_io_in_bits_req_in1_prev_prev_expOut_expCode > lit(5, width: 3)))
    _fpmu_io_in_bits_in1_2 = cat(
      io_req_bits_rs1_data[52], io_req_bits_rs1_data[30..29],
      _fpiu_io_in_bits_req_in1_prev_prev_expOut_commonCase_T_2[8..0]
    )
    _fpmu_io_in_bits_in1_3 = mux(_fpmu_io_in_bits_in1_1, _fpmu_io_in_bits_in1_2, _fpiu_io_in_bits_req_in1_prev_prev_expOut_commonCase_T_2)
    _fpmu_io_in_bits_in1_4 = cat(
      io_req_bits_rs1_data[31], _fpmu_io_in_bits_in1_3, io_req_bits_rs1_data[22..0],
      lit(0, width: 29)
    )
    fpmu_io_in_bits_in1 <= mux((_fp_decoder_io_sigs_typeTagIn[0] | reduce_and(io_req_bits_rs1_data[64..60])), mux(_fp_decoder_io_sigs_typeTagIn[0], io_req_bits_rs1_data, _fpmu_io_in_bits_in1_4), lit(0xe008000000000000, width: 65))
    fpiu_io_in_bits_req_in2_prev_prev_expOut_expCode <= cat(io_req_bits_rs2_data[52], io_req_bits_rs2_data[30..29])
    _fpiu_io_in_bits_req_in2_prev_prev_expOut_commonCase_T_2 <= (cat(lit(0, width: 3), io_req_bits_rs2_data[52], io_req_bits_rs2_data[30..23]) + lit(0x700, width: 12)).resize(12)
    _fpmu_io_in_bits_in2_5 = ((fpiu_io_in_bits_req_in2_prev_prev_expOut_expCode == lit(0, width: 3)) | (fpiu_io_in_bits_req_in2_prev_prev_expOut_expCode > lit(5, width: 3)))
    _fpmu_io_in_bits_in2_6 = cat(
      io_req_bits_rs2_data[52], io_req_bits_rs2_data[30..29],
      _fpiu_io_in_bits_req_in2_prev_prev_expOut_commonCase_T_2[8..0]
    )
    _fpmu_io_in_bits_in2_7 = mux(_fpmu_io_in_bits_in2_5, _fpmu_io_in_bits_in2_6, _fpiu_io_in_bits_req_in2_prev_prev_expOut_commonCase_T_2)
    _fpmu_io_in_bits_in2_8 = cat(
      io_req_bits_rs2_data[31], _fpmu_io_in_bits_in2_7, io_req_bits_rs2_data[22..0],
      lit(0, width: 29)
    )
    fpmu_io_in_bits_in2 <= mux((_fp_decoder_io_sigs_typeTagIn[0] | reduce_and(io_req_bits_rs2_data[64..60])), mux(_fp_decoder_io_sigs_typeTagIn[0], io_req_bits_rs2_data, _fpmu_io_in_bits_in2_8), lit(0xe008000000000000, width: 65))
    fpmu_io_in_valid <= (io_req_valid & _fp_decoder_io_sigs_fastpipe)
    _io_resp_bits_data_9 = cat(
      lit(0xfff, width: 12), _sfma_io_out_bits_data[31], lit(0xfffff, width: 20),
      _sfma_io_out_bits_data[32], _sfma_io_out_bits_data[30..0]
    )
    _io_resp_bits_data_10 = cat(
      lit(0xfff, width: 12), _fpmu_io_out_bits_data[31], lit(0xfffff, width: 20),
      _fpmu_io_out_bits_data[32], _fpmu_io_out_bits_data[30..0]
    )
    _io_resp_bits_data_11 = mux(fpiu_out_pipe_pipe_pipe_v, cat(lit(0, width: 1), fpiu_out_pipe_pipe_pipe_b_toint), mux(fpmu_double_pipe_pipe_pipe_pipe_b, _fpmu_io_out_bits_data, _io_resp_bits_data_10))
    io_resp_bits_data <= mux(_dfma_io_out_valid, _dfma_io_out_bits_data, mux(_sfma_io_out_valid, _io_resp_bits_data_9, _io_resp_bits_data_11))
    io_resp_bits_fflags_valid <= (((fpiu_out_pipe_pipe_pipe_v | _fpmu_io_out_valid) | _sfma_io_out_valid) | _dfma_io_out_valid)
    _io_resp_bits_fflags_bits_flags_12 = mux(_sfma_io_out_valid, _sfma_io_out_bits_exc, mux(fpiu_out_pipe_pipe_pipe_v, fpiu_out_pipe_pipe_pipe_b_exc, _fpmu_io_out_bits_exc))
    io_resp_bits_fflags_bits_flags <= mux(_dfma_io_out_valid, _dfma_io_out_bits_exc, _io_resp_bits_fflags_bits_flags_12)
    dfma_io_in_valid <= (_sfma_io_in_valid_T & _fpmu_double_T_1)
    dfma_io_in_bits_in3 <= mux(_fp_decoder_io_sigs_swap23, io_req_bits_rs2_data, io_req_bits_rs3_data)
    sfma_io_in_valid <= (_sfma_io_in_valid_T & (_fp_decoder_io_sigs_typeTagOut == lit(0, width: 2)))
    _sfma_io_in_bits_in1_13 = (cat(io_req_bits_rs1_data[31], io_req_bits_rs1_data[52], io_req_bits_rs1_data[30..0]) | mux(reduce_and(io_req_bits_rs1_data[64..60]), lit(0, width: 33), lit(0xe0400000, width: 33)))
    sfma_io_in_bits_in1 <= cat(lit(0, width: 32), _sfma_io_in_bits_in1_13)
    sfma_io_in_bits_in2 <= cat(lit(0, width: 32), _sfma_io_in_bits_req_in2_T_1)
    _sfma_io_in_bits_in3_14 = (cat(io_req_bits_rs3_data[31], io_req_bits_rs3_data[52], io_req_bits_rs3_data[30..0]) | mux(reduce_and(io_req_bits_rs3_data[64..60]), lit(0, width: 33), lit(0xe0400000, width: 33)))
    sfma_io_in_bits_in3 <= cat(
      lit(0, width: 32),
      mux(_fp_decoder_io_sigs_swap23, _sfma_io_in_bits_req_in2_T_1, _sfma_io_in_bits_in3_14)
    )
    fpiu_io_in_bits_typ <= io_req_bits_uop_imm_packed[9..8]
    fpiu_io_in_bits_fmt <= mux((io_req_bits_uop_uopc == lit(70, width: 7)), lit(0, width: 2), cat(lit(0, width: 1), reduce_or(_fp_decoder_io_sigs_typeTagIn)))
  end
end
