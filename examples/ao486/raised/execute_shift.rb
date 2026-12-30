# frozen_string_literal: true

# /*
#  * Copyright (c) 2014, Aleksander Osman
#  * All rights reserved.
#  *
#  * Redistribution and use in source and binary forms, with or without
#  * modification, are permitted provided that the following conditions are met:
#  *
#  * * Redistributions of source code must retain the above copyright notice, this
#  *   list of conditions and the following disclaimer.
#  *
#  * * Redistributions in binary form must reproduce the above copyright notice,
#  *   this list of conditions and the following disclaimer in the documentation
#  *   and/or other materials provided with the distribution.
#  *
#  * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
#  * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
#  * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
#  * DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
#  * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
#  * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
#  * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
#  * CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
#  * OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
#  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#  */

# ao486/pipeline/execute_shift.v:29 (fixed configuration)
class ExecuteShift < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "execute_shift"
  end

  input :exe_is_8bit
  input :exe_operand_16bit
  input :exe_operand_32bit
  input :exe_prefix_2byte
  input :exe_cmd, width: 7
  input :exe_cmdex, width: 4
  input :exe_decoder, width: 40
  input :exe_modregrm_imm, width: 8
  input :cflag
  input :ecx, width: 32
  input :dst, width: 32
  input :src, width: 32
  output :e_shift_no_write
  output :e_shift_oszapc_update
  output :e_shift_cf_of_update
  output :e_shift_oflag
  output :e_shift_cflag
  output :e_shift_result, width: 32

  wire :e_shift_dst_wire, width: 32
  wire :e_shift_count, width: 5
  wire :e_shift_cmd, width: 3
  wire :e_shift_ROL
  wire :e_shift_ROR
  wire :e_shift_RCL
  wire :e_shift_RCR
  wire :e_shift_SHL
  wire :e_shift_SHR
  wire :e_shift_SAR
  wire :e_shift_SHLD
  wire :e_shift_SHRD
  wire :e_shift_SHxD
  wire :e_shift_left_input, width: 64
  wire :e_shift_right_input, width: 64
  wire :e_shift_left_cflag
  wire :e_shift_left_result, width: 33
  wire :e_shift_right_result, width: 33
  wire :e_shift_cf_of_rotate_carry_8bit
  wire :e_shift_cf_of_rotate_carry_16bit
  wire :e_shift_cmd_not_carry
  wire :e_shift_cmd_carry
  wire :e_shift_cmd_shift
  wire :e_shift_cmd_rot
  wire :_unused_ok

  behavior do
    e_shift_dst_wire <= mux(exe_is_8bit, cat(dst[7..0], dst[7..0], dst[7..0], dst[7..0]), mux(exe_operand_16bit, cat(dst[15..0], dst[15..0]), dst))
    e_shift_count <= mux((e_shift_SHxD & (exe_cmdex == lit(0, width: 4))), ecx[4..0], mux((e_shift_SHxD & (exe_cmdex == lit(1, width: 4))), exe_modregrm_imm[4..0], src[4..0]))
    e_shift_cmd <= exe_decoder[13..11]
    e_shift_ROL <= ((~exe_prefix_2byte) & (e_shift_cmd == lit(0, width: 3)))
    e_shift_ROR <= ((~exe_prefix_2byte) & (e_shift_cmd == lit(1, width: 3)))
    e_shift_RCL <= ((~exe_prefix_2byte) & (e_shift_cmd == lit(2, width: 3)))
    e_shift_RCR <= ((~exe_prefix_2byte) & (e_shift_cmd == lit(3, width: 3)))
    e_shift_SHL <= ((~exe_prefix_2byte) & ((e_shift_cmd == lit(4, width: 3)) | (e_shift_cmd == lit(6, width: 3))))
    e_shift_SHR <= ((~exe_prefix_2byte) & (e_shift_cmd == lit(5, width: 3)))
    e_shift_SAR <= ((~exe_prefix_2byte) & (e_shift_cmd == lit(7, width: 3)))
    e_shift_SHLD <= (exe_prefix_2byte & (~exe_cmd[0]))
    e_shift_SHRD <= (exe_prefix_2byte & exe_cmd[0])
    e_shift_SHxD <= exe_prefix_2byte
    _e_shift_left_input_1 = cat(
      dst[7..0], cflag, dst[7..0], cflag, dst[7..2], dst[7..0], cflag, dst[7..0], cflag, dst[7..0],
      cflag, dst[7..0], cflag, dst[7..4]
    )
    _e_shift_left_input_2 = mux((e_shift_SHLD & exe_operand_16bit), cat(e_shift_dst_wire, src[15..0], dst[15..0]), cat(e_shift_dst_wire, src))
    _e_shift_left_input_3 = mux((e_shift_RCL & exe_operand_32bit), cat(e_shift_dst_wire, cflag, dst[31..1]), _e_shift_left_input_2)
    _e_shift_left_input_4 = mux((e_shift_RCL & exe_operand_16bit), cat(e_shift_dst_wire, cflag, dst[15..0], cflag, dst[15..2]), _e_shift_left_input_3)
    _e_shift_left_input_5 = mux(e_shift_ROL, cat(e_shift_dst_wire, e_shift_dst_wire), mux((e_shift_RCL & exe_is_8bit), _e_shift_left_input_1, _e_shift_left_input_4))
    e_shift_left_input <= mux(e_shift_SHL, cat(e_shift_dst_wire, lit(0, width: 32)), _e_shift_left_input_5)
    _e_shift_right_input_6 = cat(
      dst[0], cflag, dst[7..0], cflag, dst[7..0], cflag, dst[7..0], cflag, dst[7..0], cflag,
      dst[7..0], cflag, dst[7..0], cflag, dst[7..0]
    )
    _e_shift_right_input_7 = mux((e_shift_SHRD & exe_operand_16bit), cat(e_shift_dst_wire, src[15..0], dst[15..0]), cat(src, dst))
    _e_shift_right_input_8 = mux((e_shift_RCR & exe_operand_16bit), cat(dst[12..0], cflag, dst[15..0], cflag, dst[15..0], cflag, dst[15..0]), mux((e_shift_RCR & exe_operand_32bit), cat(dst[30..0], cflag, dst), _e_shift_right_input_7))
    _e_shift_right_input_9 = mux(e_shift_ROR, cat(e_shift_dst_wire, e_shift_dst_wire), mux((e_shift_RCR & exe_is_8bit), _e_shift_right_input_6, _e_shift_right_input_8))
    _e_shift_right_input_10 = mux((e_shift_SHR & exe_operand_16bit), cat(lit(0, width: 48), dst[15..0]), mux((e_shift_SHR & exe_operand_32bit), cat(lit(0, width: 32), dst), _e_shift_right_input_9))
    _e_shift_right_input_11 = mux((e_shift_SAR & exe_operand_32bit), cat(dst[31].replicate(32), dst), mux((e_shift_SHR & exe_is_8bit), cat(lit(0, width: 56), dst[7..0]), _e_shift_right_input_10))
    _e_shift_right_input_12 = mux((e_shift_SAR & exe_operand_16bit), cat(dst[15].replicate(48), dst[15..0]), _e_shift_right_input_11)
    e_shift_right_input <= mux((e_shift_SAR & exe_is_8bit), cat(dst[7].replicate(56), dst[7..0]), _e_shift_right_input_12)
    e_shift_left_result <= case_expr(e_shift_count, {
      0 => cat(cflag, e_shift_left_input[63..32]),
      1 => e_shift_left_input[63..31],
      2 => e_shift_left_input[62..30],
      3 => e_shift_left_input[61..29],
      4 => e_shift_left_input[60..28],
      5 => e_shift_left_input[59..27],
      6 => e_shift_left_input[58..26],
      7 => e_shift_left_input[57..25],
      8 => e_shift_left_input[56..24],
      9 => e_shift_left_input[55..23],
      10 => e_shift_left_input[54..22],
      11 => e_shift_left_input[53..21],
      12 => e_shift_left_input[52..20],
      13 => e_shift_left_input[51..19],
      14 => e_shift_left_input[50..18],
      15 => e_shift_left_input[49..17],
      16 => e_shift_left_input[48..16],
      17 => e_shift_left_input[47..15],
      18 => e_shift_left_input[46..14],
      19 => e_shift_left_input[45..13],
      20 => e_shift_left_input[44..12],
      21 => e_shift_left_input[43..11],
      22 => e_shift_left_input[42..10],
      23 => e_shift_left_input[41..9],
      24 => e_shift_left_input[40..8],
      25 => e_shift_left_input[39..7],
      26 => e_shift_left_input[38..6],
      27 => e_shift_left_input[37..5],
      28 => e_shift_left_input[36..4],
      29 => e_shift_left_input[35..3],
      30 => e_shift_left_input[34..2]
    }, default: e_shift_left_input[33..1], width: 33)
    _e_shift_left_cflag_13 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(31, width: 5))), src[1], e_shift_left_result[32])
    _e_shift_left_cflag_14 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(30, width: 5))), src[2], _e_shift_left_cflag_13)
    _e_shift_left_cflag_15 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(29, width: 5))), src[3], _e_shift_left_cflag_14)
    _e_shift_left_cflag_16 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(28, width: 5))), src[4], _e_shift_left_cflag_15)
    _e_shift_left_cflag_17 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(27, width: 5))), src[5], _e_shift_left_cflag_16)
    _e_shift_left_cflag_18 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(26, width: 5))), src[6], _e_shift_left_cflag_17)
    _e_shift_left_cflag_19 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(25, width: 5))), src[7], _e_shift_left_cflag_18)
    _e_shift_left_cflag_20 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(24, width: 5))), src[8], _e_shift_left_cflag_19)
    _e_shift_left_cflag_21 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(23, width: 5))), src[9], _e_shift_left_cflag_20)
    _e_shift_left_cflag_22 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(22, width: 5))), src[10], _e_shift_left_cflag_21)
    _e_shift_left_cflag_23 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(21, width: 5))), src[11], _e_shift_left_cflag_22)
    _e_shift_left_cflag_24 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(20, width: 5))), src[12], _e_shift_left_cflag_23)
    _e_shift_left_cflag_25 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(19, width: 5))), src[13], _e_shift_left_cflag_24)
    _e_shift_left_cflag_26 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(18, width: 5))), src[14], _e_shift_left_cflag_25)
    _e_shift_left_cflag_27 = mux(((e_shift_SHLD & exe_operand_16bit) & (e_shift_count == lit(17, width: 5))), src[15], _e_shift_left_cflag_26)
    _e_shift_left_cflag_28 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(31, width: 5))), dst[2], _e_shift_left_cflag_27)
    _e_shift_left_cflag_29 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(30, width: 5))), dst[3], _e_shift_left_cflag_28)
    _e_shift_left_cflag_30 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(29, width: 5))), dst[4], _e_shift_left_cflag_29)
    _e_shift_left_cflag_31 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(28, width: 5))), dst[5], _e_shift_left_cflag_30)
    _e_shift_left_cflag_32 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(27, width: 5))), dst[6], _e_shift_left_cflag_31)
    _e_shift_left_cflag_33 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(26, width: 5))), dst[7], _e_shift_left_cflag_32)
    _e_shift_left_cflag_34 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(25, width: 5))), dst[8], _e_shift_left_cflag_33)
    _e_shift_left_cflag_35 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(24, width: 5))), dst[9], _e_shift_left_cflag_34)
    _e_shift_left_cflag_36 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(23, width: 5))), dst[10], _e_shift_left_cflag_35)
    _e_shift_left_cflag_37 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(22, width: 5))), dst[11], _e_shift_left_cflag_36)
    _e_shift_left_cflag_38 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(21, width: 5))), dst[12], _e_shift_left_cflag_37)
    _e_shift_left_cflag_39 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(20, width: 5))), dst[13], _e_shift_left_cflag_38)
    _e_shift_left_cflag_40 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(19, width: 5))), dst[14], _e_shift_left_cflag_39)
    _e_shift_left_cflag_41 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(18, width: 5))), dst[15], _e_shift_left_cflag_40)
    _e_shift_left_cflag_42 = mux((((e_shift_RCL & (~exe_is_8bit)) & exe_operand_16bit) & (e_shift_count == lit(17, width: 5))), cflag, _e_shift_left_cflag_41)
    _e_shift_left_cflag_43 = mux(((e_shift_RCL & exe_is_8bit) & (e_shift_count == lit(31, width: 5))), dst[4], _e_shift_left_cflag_42)
    _e_shift_left_cflag_44 = mux(((e_shift_RCL & exe_is_8bit) & (e_shift_count == lit(30, width: 5))), dst[5], _e_shift_left_cflag_43)
    _e_shift_left_cflag_45 = mux(((e_shift_RCL & exe_is_8bit) & (e_shift_count == lit(29, width: 5))), dst[6], _e_shift_left_cflag_44)
    _e_shift_left_cflag_46 = mux(((e_shift_RCL & exe_is_8bit) & (e_shift_count == lit(28, width: 5))), dst[7], _e_shift_left_cflag_45)
    _e_shift_left_cflag_47 = mux(((e_shift_RCL & exe_is_8bit) & (e_shift_count == lit(27, width: 5))), cflag, _e_shift_left_cflag_46)
    _e_shift_left_cflag_48 = mux(((e_shift_RCL & exe_is_8bit) & (e_shift_count == lit(26, width: 5))), dst[0], _e_shift_left_cflag_47)
    _e_shift_left_cflag_49 = mux(((e_shift_RCL & exe_is_8bit) & (e_shift_count == lit(25, width: 5))), dst[1], _e_shift_left_cflag_48)
    _e_shift_left_cflag_50 = mux((((e_shift_SHL & (~exe_is_8bit)) & exe_operand_16bit) & e_shift_count.uge(lit(17, width: 5))), lit(0, width: 1), _e_shift_left_cflag_49)
    e_shift_left_cflag <= mux(((e_shift_SHL & exe_is_8bit) & e_shift_count.uge(lit(9, width: 5))), lit(0, width: 1), _e_shift_left_cflag_50)
    e_shift_right_result <= case_expr(e_shift_count, {
      0 => cat(e_shift_right_input[31..0], cflag),
      1 => e_shift_right_input[32..0],
      2 => e_shift_right_input[33..1],
      3 => e_shift_right_input[34..2],
      4 => e_shift_right_input[35..3],
      5 => e_shift_right_input[36..4],
      6 => e_shift_right_input[37..5],
      7 => e_shift_right_input[38..6],
      8 => e_shift_right_input[39..7],
      9 => e_shift_right_input[40..8],
      10 => e_shift_right_input[41..9],
      11 => e_shift_right_input[42..10],
      12 => e_shift_right_input[43..11],
      13 => e_shift_right_input[44..12],
      14 => e_shift_right_input[45..13],
      15 => e_shift_right_input[46..14],
      16 => e_shift_right_input[47..15],
      17 => e_shift_right_input[48..16],
      18 => e_shift_right_input[49..17],
      19 => e_shift_right_input[50..18],
      20 => e_shift_right_input[51..19],
      21 => e_shift_right_input[52..20],
      22 => e_shift_right_input[53..21],
      23 => e_shift_right_input[54..22],
      24 => e_shift_right_input[55..23],
      25 => e_shift_right_input[56..24],
      26 => e_shift_right_input[57..25],
      27 => e_shift_right_input[58..26],
      28 => e_shift_right_input[59..27],
      29 => e_shift_right_input[60..28],
      30 => e_shift_right_input[61..29]
    }, default: e_shift_right_input[62..30], width: 33)
    _e_shift_cflag_51 = mux(((e_shift_SHRD & exe_operand_16bit) & e_shift_count.uge(lit(17, width: 5))), lit(0, width: 1), e_shift_right_result[0])
    e_shift_cflag <= mux((((e_shift_SHL | e_shift_ROL) | e_shift_RCL) | e_shift_SHLD), e_shift_left_cflag, _e_shift_cflag_51)
    _e_shift_oflag_52 = mux(((e_shift_RCL | e_shift_SHL) | e_shift_SHLD), (e_shift_result[31] ^ e_shift_cflag), lit(0, width: 1))
    _e_shift_oflag_53 = mux((((e_shift_ROR | e_shift_RCR) | e_shift_SHR) | e_shift_SHRD), (e_shift_result[31] ^ e_shift_result[30]), _e_shift_oflag_52)
    e_shift_oflag <= mux(e_shift_ROL, (e_shift_result[31] ^ e_shift_result[0]), _e_shift_oflag_53)
    _e_shift_result_54 = cat(
      e_shift_right_result[16], e_shift_right_result[15].replicate(15), e_shift_right_result[16..1]
    )
    _e_shift_result_55 = mux(exe_is_8bit, cat(e_shift_right_result[8], e_shift_right_result[7].replicate(23), e_shift_right_result[8..1]), mux(exe_operand_16bit, _e_shift_result_54, e_shift_right_result[32..1]))
    _e_shift_result_56 = mux(((((e_shift_SHL | e_shift_ROL) | e_shift_RCL) | e_shift_SHLD) & exe_operand_32bit), e_shift_left_result[31..0], _e_shift_result_55)
    _e_shift_result_57 = mux(((((e_shift_SHL | e_shift_ROL) | e_shift_RCL) | e_shift_SHLD) & exe_operand_16bit), cat(e_shift_left_result[15].replicate(16), e_shift_left_result[15..0]), _e_shift_result_56)
    e_shift_result <= mux(((((e_shift_SHL | e_shift_ROL) | e_shift_RCL) | e_shift_SHLD) & exe_is_8bit), cat(e_shift_left_result[7].replicate(24), e_shift_left_result[7..0]), _e_shift_result_57)
    _e_shift_cf_of_rotate_carry_8bit_58 = (((e_shift_count != lit(0, width: 5)) & (e_shift_count != lit(9, width: 5))) & (e_shift_count != lit(18, width: 5)))
    e_shift_cf_of_rotate_carry_8bit <= (_e_shift_cf_of_rotate_carry_8bit_58 & (e_shift_count != lit(27, width: 5)))
    e_shift_cf_of_rotate_carry_16bit <= ((e_shift_count != lit(0, width: 5)) & (e_shift_count != lit(17, width: 5)))
    e_shift_cmd_not_carry <= ((((((e_shift_ROL | e_shift_ROR) | e_shift_SHL) | e_shift_SHR) | e_shift_SAR) | e_shift_SHLD) | e_shift_SHRD)
    e_shift_cmd_carry <= (e_shift_RCL | e_shift_RCR)
    e_shift_cmd_shift <= ((((e_shift_SHL | e_shift_SHR) | e_shift_SAR) | e_shift_SHLD) | e_shift_SHRD)
    e_shift_cmd_rot <= (e_shift_ROL | e_shift_ROR)
    _e_shift_cf_of_update_59 = (((e_shift_count != lit(0, width: 5)) & e_shift_cmd_not_carry) | ((exe_is_8bit & e_shift_cf_of_rotate_carry_8bit) & e_shift_cmd_carry))
    _e_shift_cf_of_update_60 = (_e_shift_cf_of_update_59 | ((((~exe_is_8bit) & exe_operand_16bit) & e_shift_cf_of_rotate_carry_16bit) & e_shift_cmd_carry))
    _e_shift_cf_of_update_61 = ((((~exe_is_8bit) & exe_operand_32bit) & (e_shift_count != lit(0, width: 5))) & e_shift_cmd_carry)
    e_shift_cf_of_update <= (_e_shift_cf_of_update_60 | _e_shift_cf_of_update_61)
    e_shift_oszapc_update <= (e_shift_cf_of_update & e_shift_cmd_shift)
    _e_shift_no_write_62 = ((e_shift_cmd_shift & (e_shift_count == lit(0, width: 5))) | ((exe_is_8bit & e_shift_cmd_rot) & (e_shift_count[2..0] == lit(0, width: 3))))
    _e_shift_no_write_63 = ((((~exe_is_8bit) & exe_operand_16bit) & e_shift_cmd_rot) & (e_shift_count[3..0] == lit(0, width: 4)))
    _e_shift_no_write_64 = ((_e_shift_no_write_62 | _e_shift_no_write_63) | ((exe_is_8bit & e_shift_cmd_carry) & (~e_shift_cf_of_rotate_carry_8bit)))
    _e_shift_no_write_65 = ((((~exe_is_8bit) & exe_operand_16bit) & e_shift_cmd_carry) & (~e_shift_cf_of_rotate_carry_16bit))
    e_shift_no_write <= ((_e_shift_no_write_64 | _e_shift_no_write_65) | (((~exe_is_8bit) & exe_operand_32bit) & (e_shift_count == lit(0, width: 5))))
    __unused_ok_66 = cat(
      lit(0, width: 1), exe_cmd[6..1], exe_decoder[39..14], exe_decoder[10..0],
      exe_modregrm_imm[7..5], ecx[31..5], e_shift_left_input[0], e_shift_right_input[63],
      lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_66)
  end
end
