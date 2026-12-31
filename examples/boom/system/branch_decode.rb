# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BranchDecode.sv:2 (fixed configuration)
class BranchDecode < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "BranchDecode"
  end

  input :io_inst, width: 32
  input :io_pc, width: 40
  output :io_out_is_ret
  output :io_out_is_call
  output :io_out_target, width: 40
  output :io_out_cfi_type, width: 3
  output :io_out_sfb_offset_valid
  output :io_out_sfb_offset_bits, width: 6
  output :io_out_shadowable

  wire :bpd_csignals_decoded_invInputs, width: 30
  wire :_bpd_csignals_decoded_andMatrixOutputs_T_2, width: 15
  wire :_bpd_csignals_decoded_andMatrixOutputs_T_3, width: 14
  wire :_bpd_csignals_decoded_andMatrixOutputs_T_7, width: 10
  wire :_bpd_csignals_decoded_andMatrixOutputs_T_8, width: 7
  wire :_bpd_csignals_decoded_andMatrixOutputs_T_15, width: 15
  wire :_bpd_csignals_decoded_orMatrixOutputs_T_6, width: 2

  behavior do
    bpd_csignals_decoded_invInputs <= (~io_inst[31..2])
    _bpd_csignals_decoded_andMatrixOutputs_T_2 <= cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], io_inst[4], io_inst[5],
      bpd_csignals_decoded_invInputs[4], bpd_csignals_decoded_invInputs[10],
      bpd_csignals_decoded_invInputs[11], bpd_csignals_decoded_invInputs[12],
      bpd_csignals_decoded_invInputs[23], bpd_csignals_decoded_invInputs[24],
      bpd_csignals_decoded_invInputs[25], bpd_csignals_decoded_invInputs[26],
      bpd_csignals_decoded_invInputs[27], bpd_csignals_decoded_invInputs[29]
    )
    _bpd_csignals_decoded_andMatrixOutputs_T_3 <= cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], bpd_csignals_decoded_invInputs[1],
      io_inst[4], io_inst[5], bpd_csignals_decoded_invInputs[4], bpd_csignals_decoded_invInputs[23],
      bpd_csignals_decoded_invInputs[24], bpd_csignals_decoded_invInputs[25],
      bpd_csignals_decoded_invInputs[26], bpd_csignals_decoded_invInputs[27],
      bpd_csignals_decoded_invInputs[28], bpd_csignals_decoded_invInputs[29]
    )
    _bpd_csignals_decoded_andMatrixOutputs_T_7 <= cat(
      io_inst[0], io_inst[1], io_inst[2], bpd_csignals_decoded_invInputs[1],
      bpd_csignals_decoded_invInputs[2], io_inst[5], io_inst[6], bpd_csignals_decoded_invInputs[10],
      bpd_csignals_decoded_invInputs[11], bpd_csignals_decoded_invInputs[12]
    )
    _bpd_csignals_decoded_andMatrixOutputs_T_8 <= cat(
      io_inst[0], io_inst[1], io_inst[2], io_inst[3], bpd_csignals_decoded_invInputs[2], io_inst[5],
      io_inst[6]
    )
    _bpd_csignals_decoded_andMatrixOutputs_T_15 <= cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], io_inst[4], io_inst[5],
      bpd_csignals_decoded_invInputs[4], io_inst[12], bpd_csignals_decoded_invInputs[11], io_inst[14],
      bpd_csignals_decoded_invInputs[23], bpd_csignals_decoded_invInputs[24],
      bpd_csignals_decoded_invInputs[25], bpd_csignals_decoded_invInputs[26],
      bpd_csignals_decoded_invInputs[27], bpd_csignals_decoded_invInputs[29]
    )
    __bpd_csignals_decoded_ormatrixoutputs_t_6_1 = cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], bpd_csignals_decoded_invInputs[1],
      bpd_csignals_decoded_invInputs[2], io_inst[5], io_inst[6], bpd_csignals_decoded_invInputs[11]
    )
    __bpd_csignals_decoded_ormatrixoutputs_t_6_2 = cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], bpd_csignals_decoded_invInputs[1],
      bpd_csignals_decoded_invInputs[2], io_inst[5], io_inst[6], io_inst[14]
    )
    _bpd_csignals_decoded_orMatrixOutputs_T_6 <= cat(
      reduce_and(__bpd_csignals_decoded_ormatrixoutputs_t_6_1),
      reduce_and(__bpd_csignals_decoded_ormatrixoutputs_t_6_2)
    )
    _io_out_is_ret_3 = (reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_7) & (cat(io_inst[19..18], io_inst[16..15]) == lit(1, width: 4)))
    io_out_is_ret <= (_io_out_is_ret_3 & (io_inst[11..7] == lit(0, width: 5)))
    _io_out_is_call_4 = (reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_8) | reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_7))
    io_out_is_call <= (_io_out_is_call_4 & (io_inst[11..7] == lit(1, width: 5)))
    _io_out_target_5 = (io_pc + cat(io_inst[31].replicate(28), io_inst[7], io_inst[30..25], io_inst[11..8], lit(0, width: 1))).resize(40)
    _io_out_target_6 = (io_pc + cat(io_inst[31].replicate(20), io_inst[19..12], io_inst[20], io_inst[30..21], lit(0, width: 1))).resize(40)
    io_out_target <= mux(reduce_or(_bpd_csignals_decoded_orMatrixOutputs_T_6), (_io_out_target_5 & lit(0xfffffffffe, width: 40)), (_io_out_target_6 & lit(0xfffffffffe, width: 40)))
    _io_out_cfi_type_7 = mux(reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_8), lit(2, width: 3), cat(lit(0, width: 2), reduce_or(_bpd_csignals_decoded_orMatrixOutputs_T_6)))
    io_out_cfi_type <= mux(reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_7), lit(3, width: 3), _io_out_cfi_type_7)
    _io_out_sfb_offset_valid_8 = ((reduce_or(_bpd_csignals_decoded_orMatrixOutputs_T_6) & (~io_inst[31])) & reduce_or(cat(io_inst[7], io_inst[30..25], io_inst[11..8])))
    io_out_sfb_offset_valid <= (_io_out_sfb_offset_valid_8 & (cat(io_inst[7], io_inst[30..26]) == lit(0, width: 6)))
    io_out_sfb_offset_bits <= cat(io_inst[25], io_inst[11..8], lit(0, width: 1))
    _io_out_shadowable_9 = cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], bpd_csignals_decoded_invInputs[1],
      io_inst[4], bpd_csignals_decoded_invInputs[3], bpd_csignals_decoded_invInputs[4],
      bpd_csignals_decoded_invInputs[10]
    )
    _io_out_shadowable_10 = cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], io_inst[4],
      bpd_csignals_decoded_invInputs[3], bpd_csignals_decoded_invInputs[4],
      bpd_csignals_decoded_invInputs[10], bpd_csignals_decoded_invInputs[11],
      bpd_csignals_decoded_invInputs[12]
    )
    _io_out_shadowable_11 = cat(
      io_inst[0], io_inst[1], io_inst[2], bpd_csignals_decoded_invInputs[1], io_inst[4], io_inst[5],
      bpd_csignals_decoded_invInputs[4]
    )
    _io_out_shadowable_12 = cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], bpd_csignals_decoded_invInputs[1],
      io_inst[4], bpd_csignals_decoded_invInputs[3], bpd_csignals_decoded_invInputs[4], io_inst[12],
      bpd_csignals_decoded_invInputs[11], bpd_csignals_decoded_invInputs[24],
      bpd_csignals_decoded_invInputs[25], bpd_csignals_decoded_invInputs[26],
      bpd_csignals_decoded_invInputs[27], bpd_csignals_decoded_invInputs[28],
      bpd_csignals_decoded_invInputs[29]
    )
    _io_out_shadowable_13 = cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], io_inst[3], io_inst[4],
      bpd_csignals_decoded_invInputs[4], io_inst[12], bpd_csignals_decoded_invInputs[11],
      bpd_csignals_decoded_invInputs[23], bpd_csignals_decoded_invInputs[24],
      bpd_csignals_decoded_invInputs[25], bpd_csignals_decoded_invInputs[26],
      bpd_csignals_decoded_invInputs[27], bpd_csignals_decoded_invInputs[28],
      bpd_csignals_decoded_invInputs[29]
    )
    _io_out_shadowable_14 = cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], bpd_csignals_decoded_invInputs[1],
      io_inst[4], bpd_csignals_decoded_invInputs[3], bpd_csignals_decoded_invInputs[4], io_inst[13]
    )
    _io_out_shadowable_15 = cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], bpd_csignals_decoded_invInputs[1],
      io_inst[4], bpd_csignals_decoded_invInputs[3], bpd_csignals_decoded_invInputs[4], io_inst[12],
      bpd_csignals_decoded_invInputs[11], io_inst[14], bpd_csignals_decoded_invInputs[24],
      bpd_csignals_decoded_invInputs[25], bpd_csignals_decoded_invInputs[26],
      bpd_csignals_decoded_invInputs[27], bpd_csignals_decoded_invInputs[29]
    )
    _io_out_shadowable_16 = cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], io_inst[3], io_inst[4],
      bpd_csignals_decoded_invInputs[4], io_inst[12], bpd_csignals_decoded_invInputs[11], io_inst[14],
      bpd_csignals_decoded_invInputs[23], bpd_csignals_decoded_invInputs[24],
      bpd_csignals_decoded_invInputs[25], bpd_csignals_decoded_invInputs[26],
      bpd_csignals_decoded_invInputs[27], bpd_csignals_decoded_invInputs[29]
    )
    _io_out_shadowable_17 = cat(
      reduce_and(_io_out_shadowable_9), reduce_and(_io_out_shadowable_10),
      reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_2),
      reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_3), reduce_and(_io_out_shadowable_11),
      reduce_and(_io_out_shadowable_12), reduce_and(_io_out_shadowable_13),
      reduce_and(_io_out_shadowable_14), reduce_and(_io_out_shadowable_15),
      reduce_and(_io_out_shadowable_16), reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_15)
    )
    _io_out_shadowable_18 = cat(
      io_inst[0], io_inst[1], bpd_csignals_decoded_invInputs[0], io_inst[4], io_inst[5],
      bpd_csignals_decoded_invInputs[4], bpd_csignals_decoded_invInputs[11],
      bpd_csignals_decoded_invInputs[12], bpd_csignals_decoded_invInputs[23],
      bpd_csignals_decoded_invInputs[24], bpd_csignals_decoded_invInputs[25],
      bpd_csignals_decoded_invInputs[26], bpd_csignals_decoded_invInputs[27],
      bpd_csignals_decoded_invInputs[28], bpd_csignals_decoded_invInputs[29]
    )
    _io_out_shadowable_19 = cat(
      reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_2),
      reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_3), reduce_and(_io_out_shadowable_18),
      reduce_and(_bpd_csignals_decoded_andMatrixOutputs_T_15)
    )
    _io_out_shadowable_20 = ((cat(io_inst[31..25], io_inst[14..12], io_inst[6..0]) == lit(51, width: 17)) & (io_inst[19..15] == lit(0, width: 5)))
    _io_out_shadowable_21 = (((_io_out_shadowable_19 == lit(0, width: 4)) | (io_inst[19..15] == io_inst[11..7])) | _io_out_shadowable_20)
    io_out_shadowable <= (reduce_or(_io_out_shadowable_17) & _io_out_shadowable_21)
  end
end
