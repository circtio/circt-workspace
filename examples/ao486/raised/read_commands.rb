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

# ao486/pipeline/read_commands.v:31 (fixed configuration)
class ReadCommands < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "read_commands"
  end

  input :clk
  input :rst_n
  input :glob_descriptor, width: 64
  input :glob_param_1, width: 32
  input :glob_param_2, width: 32
  input :glob_param_3, width: 32
  input :glob_desc_base, width: 32
  input :glob_desc_limit, width: 32
  input :tr, width: 16
  input :tr_base, width: 32
  input :tr_cache, width: 64
  input :tr_cache_valid
  input :tr_limit, width: 32
  input :gdtr_base, width: 32
  input :idtr_base, width: 32
  input :ecx, width: 32
  input :edx, width: 32
  input :iopl, width: 2
  input :exc_vector, width: 8
  input :io_allow_check_needed
  input :cpl, width: 2
  input :cr0_pg
  input :real_mode
  input :v8086_mode
  input :protected_mode
  input :exe_mutex, width: 11
  input :rd_decoder, width: 88
  input :rd_cmd, width: 7
  input :rd_cmdex, width: 4
  input :rd_modregrm_mod, width: 2
  input :rd_operand_16bit
  input :rd_operand_32bit
  input :rd_memory_last, width: 32
  input :rd_prefix_group_1_rep, width: 2
  input :rd_address_16bit
  input :rd_address_32bit
  input :rd_ready
  input :dst_wire, width: 32
  input :rd_descriptor_not_in_limits
  input :rd_consumed, width: 4
  input :rd_mutex_busy_active
  input :rd_mutex_busy_memory
  input :rd_mutex_busy_eflags
  input :rd_mutex_busy_ebp
  input :rd_mutex_busy_esp
  input :rd_mutex_busy_edx
  input :rd_mutex_busy_ecx
  input :rd_mutex_busy_eax
  input :rd_mutex_busy_modregrm_reg
  input :rd_mutex_busy_modregrm_rm
  input :rd_mutex_busy_implicit_reg
  output :rd_extra_wire, width: 32
  output :rd_system_linear, width: 32
  output :rd_error_code, width: 16
  output :rd_ss_esp_from_tss_fault
  output :rd_waiting
  output :rd_req_memory
  output :rd_req_eflags
  output :rd_req_all
  output :rd_req_reg
  output :rd_req_rm
  output :rd_req_implicit_reg
  output :rd_req_reg_not_8bit
  output :rd_req_edi
  output :rd_req_esi
  output :rd_req_ebp
  output :rd_req_esp
  output :rd_req_ebx
  output :rd_req_edx_eax
  output :rd_req_edx
  output :rd_req_ecx
  output :rd_req_eax
  output :address_enter_init
  output :address_enter
  output :address_enter_last
  output :address_leave
  output :address_esi
  output :address_edi
  output :address_xlat_transform
  output :address_bits_transform
  output :address_stack_pop
  output :address_stack_pop_speedup
  output :address_stack_pop_next
  output :address_stack_pop_esp_prev
  output :address_stack_pop_for_call
  output :address_stack_save
  output :address_stack_add_4_to_saved
  output :address_stack_for_ret_first
  output :address_stack_for_ret_second
  output :address_stack_for_iret_first
  output :address_stack_for_iret_second
  output :address_stack_for_iret_third
  output :address_stack_for_iret_last
  output :address_stack_for_iret_to_v86
  output :address_stack_for_call_param_first
  output :address_ea_buffer
  output :address_ea_buffer_plus_2
  output :address_memoffset
  output :read_virtual
  output :read_rmw_virtual
  output :write_virtual_check
  output :read_system_descriptor
  output :read_system_word
  output :read_system_dword
  output :read_system_qword
  output :read_rmw_system_dword
  output :read_length_word
  output :read_length_dword
  input :read_for_rd_ready
  input :write_virtual_check_ready
  input :rd_address_effective_ready
  input :read_4, width: 32
  input :read_8, width: 64
  output :rd_src_is_memory
  output :rd_src_is_io
  output :rd_src_is_modregrm_imm
  output :rd_src_is_modregrm_imm_se
  output :rd_src_is_imm
  output :rd_src_is_imm_se
  output :rd_src_is_1
  output :rd_src_is_eax
  output :rd_src_is_ecx
  output :rd_src_is_cmdex
  output :rd_src_is_implicit_reg
  output :rd_src_is_rm
  output :rd_src_is_reg
  output :rd_dst_is_0
  output :rd_dst_is_modregrm_imm_se
  output :rd_dst_is_modregrm_imm
  output :rd_dst_is_memory
  output :rd_dst_is_memory_last
  output :rd_dst_is_eip
  output :rd_dst_is_eax
  output :rd_dst_is_edx_eax
  output :rd_dst_is_implicit_reg
  output :rd_dst_is_rm
  output :rd_dst_is_reg
  output :rd_glob_descriptor_set
  output :rd_glob_descriptor_value, width: 64
  output :rd_glob_descriptor_2_set
  output :rd_glob_descriptor_2_value, width: 64
  output :rd_glob_param_1_set
  output :rd_glob_param_1_value, width: 32
  output :rd_glob_param_2_set
  output :rd_glob_param_2_value, width: 32
  output :rd_glob_param_3_set
  output :rd_glob_param_3_value, width: 32
  output :rd_glob_param_4_set
  output :rd_glob_param_4_value, width: 32
  output :rd_glob_param_5_set
  output :rd_glob_param_5_value, width: 32
  output :io_read
  output :io_read_address, width: 16
  input :rd_io_ready
  output :rd_io_allow_fault

  wire :rd_string_ignore
  wire :_unused_ok
  wire :rd_call_gate_param, width: 5
  wire :rd_io_allow_1_fault
  wire :rd_io_allow_2_fault
  wire :rd_imul_modregrm_mutex_busy
  wire :rd_arith_modregrm_to_rm
  wire :rd_arith_modregrm_to_reg
  wire :rd_in_condition
  wire :rd_offset_for_esp_from_tss, width: 32
  wire :rd_offset_for_ss_from_tss, width: 32
  wire :r_limit_for_ss_esp_from_tss, width: 32
  wire :rd_ss_esp_from_tss_386
  wire :rd_task_switch_linear_next, width: 32
  wire :rd_task_switch_linear_reg, width: 32
  wire :cond_0
  wire :cond_1
  wire :cond_2
  wire :cond_3
  wire :cond_4
  wire :cond_5
  wire :cond_6
  wire :cond_7
  wire :cond_8
  wire :cond_9
  wire :cond_10
  wire :cond_11
  wire :cond_12
  wire :cond_13
  wire :cond_14
  wire :cond_15
  wire :cond_16
  wire :cond_17
  wire :cond_18
  wire :cond_19
  wire :cond_20
  wire :cond_21
  wire :cond_22
  wire :cond_23
  wire :cond_24
  wire :cond_25
  wire :cond_26
  wire :cond_27
  wire :cond_28
  wire :cond_29
  wire :cond_30
  wire :cond_31
  wire :cond_32
  wire :cond_33
  wire :cond_34
  wire :cond_35
  wire :cond_36
  wire :cond_37
  wire :cond_38
  wire :cond_39
  wire :cond_40
  wire :cond_41
  wire :cond_42
  wire :cond_43
  wire :cond_44
  wire :cond_45
  wire :cond_46
  wire :cond_47
  wire :cond_48
  wire :cond_49
  wire :cond_50
  wire :cond_51
  wire :cond_52
  wire :cond_53
  wire :cond_54
  wire :cond_55
  wire :cond_56
  wire :cond_57
  wire :cond_58
  wire :cond_59
  wire :cond_60
  wire :cond_61
  wire :cond_62
  wire :cond_63
  wire :cond_64
  wire :cond_65
  wire :cond_66
  wire :cond_67
  wire :cond_68
  wire :cond_69
  wire :cond_70
  wire :cond_71
  wire :cond_72
  wire :cond_73
  wire :cond_74
  wire :cond_75
  wire :cond_76
  wire :cond_77
  wire :cond_78
  wire :cond_79
  wire :cond_80
  wire :cond_81
  wire :cond_82
  wire :cond_83
  wire :cond_84
  wire :cond_85
  wire :cond_86
  wire :cond_87
  wire :cond_88
  wire :cond_89
  wire :cond_90
  wire :cond_91
  wire :cond_92
  wire :cond_93
  wire :cond_94
  wire :cond_95
  wire :cond_96
  wire :cond_97
  wire :cond_98
  wire :cond_99
  wire :cond_100
  wire :cond_101
  wire :cond_102
  wire :cond_103
  wire :cond_104
  wire :cond_105
  wire :cond_106
  wire :cond_107
  wire :cond_108
  wire :cond_109
  wire :cond_110
  wire :cond_111
  wire :cond_112
  wire :cond_113
  wire :cond_114
  wire :cond_115
  wire :cond_116
  wire :cond_117
  wire :cond_118
  wire :cond_119
  wire :cond_120
  wire :cond_121
  wire :cond_122
  wire :cond_123
  wire :cond_124
  wire :cond_125
  wire :cond_126
  wire :cond_127
  wire :cond_128
  wire :cond_129
  wire :cond_130
  wire :cond_131
  wire :cond_132
  wire :cond_133
  wire :cond_134
  wire :cond_135
  wire :cond_136
  wire :cond_137
  wire :cond_138
  wire :cond_139
  wire :cond_140
  wire :cond_141
  wire :cond_142
  wire :cond_143
  wire :cond_144
  wire :cond_145
  wire :cond_146
  wire :cond_147
  wire :cond_148
  wire :cond_149
  wire :cond_150
  wire :cond_151
  wire :cond_152
  wire :cond_153
  wire :cond_154
  wire :cond_155
  wire :cond_156
  wire :cond_157
  wire :cond_158
  wire :cond_159
  wire :cond_160
  wire :cond_161
  wire :cond_162
  wire :cond_163
  wire :cond_164
  wire :cond_165
  wire :cond_166
  wire :cond_167
  wire :cond_168
  wire :cond_169
  wire :cond_170
  wire :cond_171
  wire :cond_172
  wire :cond_173
  wire :cond_174
  wire :cond_175
  wire :cond_176
  wire :cond_177
  wire :cond_178
  wire :cond_179
  wire :cond_180
  wire :cond_181
  wire :cond_182
  wire :cond_183
  wire :cond_184
  wire :cond_185
  wire :cond_186
  wire :cond_187
  wire :cond_188
  wire :cond_189
  wire :cond_190
  wire :cond_191
  wire :cond_192
  wire :cond_193
  wire :cond_194
  wire :cond_195
  wire :cond_196
  wire :cond_197
  wire :cond_198
  wire :cond_199
  wire :cond_200
  wire :cond_201
  wire :cond_202
  wire :cond_203
  wire :cond_204
  wire :cond_205
  wire :cond_206
  wire :cond_207
  wire :cond_208
  wire :cond_209
  wire :cond_210
  wire :cond_211
  wire :cond_212
  wire :cond_213
  wire :cond_214
  wire :cond_215
  wire :cond_216
  wire :cond_217
  wire :cond_218
  wire :cond_219
  wire :cond_220
  wire :cond_221
  wire :cond_222
  wire :cond_223
  wire :cond_224
  wire :cond_225
  wire :cond_226
  wire :cond_227
  wire :cond_228
  wire :cond_229
  wire :cond_230
  wire :cond_231
  wire :cond_232
  wire :cond_233
  wire :cond_234
  wire :cond_235
  wire :cond_236
  wire :cond_237
  wire :cond_238
  wire :cond_239
  wire :cond_240
  wire :cond_241
  wire :cond_242
  wire :cond_243
  wire :cond_244
  wire :cond_245
  wire :cond_246
  wire :cond_247
  wire :cond_248
  wire :cond_249
  wire :cond_250
  wire :cond_251
  wire :cond_252
  wire :cond_253
  wire :cond_254
  wire :cond_255
  wire :cond_256
  wire :cond_257
  wire :cond_258

  sequential clock: :clk do
    _rd_task_switch_linear_reg_1 = mux(((rd_cmd == lit(99, width: 7)) & (rd_cmdex == lit(12, width: 4))), rd_system_linear, mux(rd_ready, rd_task_switch_linear_next, rd_task_switch_linear_reg))
    rd_task_switch_linear_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), _rd_task_switch_linear_reg_1)
  end

  behavior do
    _rd_string_ignore_2 = ((rd_address_16bit & (ecx[15..0] == lit(0, width: 16))) | (rd_address_32bit & (ecx == lit(0, width: 32))))
    rd_string_ignore <= ((rd_prefix_group_1_rep != lit(0, width: 2)) & _rd_string_ignore_2)
    __unused_ok_3 = cat(
      lit(0, width: 1), glob_param_2[31..6], glob_param_3[31..25], tr[1..0], tr_cache[63..44],
      tr_cache[39..0], edx[31..16], exe_mutex[9..0], rd_decoder[87..56], rd_decoder[23..16],
      rd_decoder[7], rd_memory_last[31..16], dst_wire[31..16], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_3)
    rd_call_gate_param <= (glob_param_3[24..20] - lit(1, width: 5))
    _rd_io_allow_1_fault_4 = ((~tr_cache_valid) | ((tr_cache[43..40] != lit(9, width: 4)) & (tr_cache[43..40] != lit(11, width: 4))))
    rd_io_allow_1_fault <= (((rd_cmd == lit(11, width: 7)) & (rd_cmdex == lit(0, width: 4))) & (_rd_io_allow_1_fault_4 | (tr_limit < lit(103, width: 32))))
    _rd_io_allow_2_fault_5 = (cat(lit(0, width: 16), rd_memory_last[15..0]) + cat(lit(0, width: 16), lit(0, width: 3), glob_param_1[15..3])).resize(32)
    rd_io_allow_2_fault <= (((rd_cmd == lit(11, width: 7)) & (rd_cmdex == lit(1, width: 4))) & _rd_io_allow_2_fault_5.uge(tr_limit))
    rd_io_allow_fault <= (rd_io_allow_1_fault | rd_io_allow_2_fault)
    rd_imul_modregrm_mutex_busy <= ((rd_decoder[3] & rd_mutex_busy_modregrm_reg) | ((~rd_decoder[3]) & rd_mutex_busy_eax))
    rd_arith_modregrm_to_rm <= (~rd_decoder[1])
    rd_arith_modregrm_to_reg <= rd_decoder[1]
    _rd_in_condition_6 = ((rd_mutex_busy_active & ((rd_cmdex == lit(0, width: 4)) | (rd_cmdex == lit(1, width: 4)))) & (~io_allow_check_needed))
    rd_in_condition <= (_rd_in_condition_6 | ((rd_cmdex == lit(1, width: 4)) & rd_mutex_busy_edx))
    rd_ss_esp_from_tss_386 <= ((tr_cache[43..40] == lit(9, width: 4)) | (tr_cache[43..40] == lit(11, width: 4)))
    _r_limit_for_ss_esp_from_tss_7 = (cat(lit(0, width: 27), glob_descriptor[46..45], lit(0, width: 3)) + lit(11, width: 32)).resize(32)
    _r_limit_for_ss_esp_from_tss_8 = (cat(lit(0, width: 28), glob_descriptor[46..45], lit(0, width: 2)) + lit(5, width: 32)).resize(32)
    r_limit_for_ss_esp_from_tss <= mux(rd_ss_esp_from_tss_386, _r_limit_for_ss_esp_from_tss_7, _r_limit_for_ss_esp_from_tss_8)
    _rd_offset_for_ss_from_tss_9 = (cat(lit(0, width: 27), glob_descriptor[46..45], lit(0, width: 3)) + lit(8, width: 32)).resize(32)
    _rd_offset_for_ss_from_tss_10 = (cat(lit(0, width: 28), glob_descriptor[46..45], lit(0, width: 2)) + lit(4, width: 32)).resize(32)
    rd_offset_for_ss_from_tss <= mux(rd_ss_esp_from_tss_386, _rd_offset_for_ss_from_tss_9, _rd_offset_for_ss_from_tss_10)
    _rd_offset_for_esp_from_tss_11 = (cat(lit(0, width: 27), glob_descriptor[46..45], lit(0, width: 3)) + lit(4, width: 32)).resize(32)
    _rd_offset_for_esp_from_tss_12 = (cat(lit(0, width: 28), glob_descriptor[46..45], lit(0, width: 2)) + lit(2, width: 32)).resize(32)
    rd_offset_for_esp_from_tss <= mux(rd_ss_esp_from_tss_386, _rd_offset_for_esp_from_tss_11, _rd_offset_for_esp_from_tss_12)
    _rd_ss_esp_from_tss_fault_13 = (((rd_cmd == lit(4, width: 7)) & (rd_cmdex == lit(12, width: 4))) | ((rd_cmd == lit(29, width: 7)) & (rd_cmdex == lit(6, width: 4))))
    rd_ss_esp_from_tss_fault <= (_rd_ss_esp_from_tss_fault_13 & (r_limit_for_ss_esp_from_tss > tr_limit))
    rd_task_switch_linear_next <= mux(glob_descriptor[43..40].ule(lit(3, width: 4)), (rd_task_switch_linear_reg + lit(2, width: 32)).resize(32), (rd_task_switch_linear_reg + lit(4, width: 32)).resize(32))
    cond_0 <= ((rd_cmd == lit(1, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_1 <= (rd_modregrm_mod == lit(3, width: 2))
    cond_2 <= (rd_mutex_busy_modregrm_reg | rd_mutex_busy_modregrm_rm)
    cond_3 <= (rd_modregrm_mod != lit(3, width: 2))
    cond_4 <= (rd_mutex_busy_modregrm_reg | rd_mutex_busy_memory)
    cond_5 <= (~read_for_rd_ready)
    cond_6 <= ((rd_cmd == lit(1, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_7 <= ((rd_cmd == lit(3, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_8 <= rd_mutex_busy_modregrm_rm
    cond_9 <= rd_mutex_busy_memory
    cond_10 <= ((rd_cmd == lit(3, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_11 <= ((rd_cmd == lit(3, width: 7)) & ((rd_cmdex == lit(2, width: 4)) | (rd_cmdex == lit(5, width: 4))))
    cond_12 <= (rd_cmdex == lit(5, width: 4))
    cond_13 <= ((rd_cmd == lit(3, width: 7)) & (rd_cmdex == lit(3, width: 4)))
    cond_14 <= ((rd_cmd == lit(3, width: 7)) & (rd_cmdex == lit(6, width: 4)))
    cond_15 <= ((rd_cmd == lit(3, width: 7)) & (rd_cmdex == lit(11, width: 4)))
    cond_16 <= rd_mutex_busy_active
    cond_17 <= (glob_param_1[15..2] != lit(0, width: 14))
    cond_18 <= ((rd_cmd == lit(4, width: 7)) & (rd_cmdex == lit(3, width: 4)))
    cond_19 <= ((rd_cmd == lit(4, width: 7)) & (rd_cmdex == lit(4, width: 4)))
    cond_20 <= (glob_param_1[2] == lit(0, width: 1))
    cond_21 <= ((rd_cmd == lit(4, width: 7)) & (rd_cmdex == lit(6, width: 4)))
    cond_22 <= ((rd_cmd == lit(5, width: 7)) & ((rd_cmdex == lit(0, width: 4)) | (rd_cmdex == lit(1, width: 4))))
    cond_23 <= (~glob_param_3[19])
    cond_24 <= glob_param_3[19]
    cond_25 <= rd_ready
    cond_26 <= (rd_cmdex == lit(0, width: 4))
    cond_27 <= ((rd_cmd == lit(6, width: 7)) & (cat(rd_cmdex[3], lit(0, width: 3)) == lit(0, width: 4)))
    cond_28 <= ((rd_cmd == lit(6, width: 7)) & (cat(rd_cmdex[3], lit(0, width: 3)) == lit(8, width: 4)))
    cond_29 <= (~write_virtual_check_ready)
    cond_30 <= (rd_cmd == lit(7, width: 7))
    cond_31 <= ((rd_cmd == lit(10, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_32 <= (~rd_address_effective_ready)
    cond_33 <= ((rd_cmd == lit(11, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_34 <= (rd_io_allow_1_fault | rd_mutex_busy_active)
    cond_35 <= ((rd_cmd == lit(11, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_36 <= rd_io_allow_2_fault
    cond_37 <= (rd_cmd == lit(13, width: 7))
    cond_38 <= (rd_mutex_busy_memory | (rd_mutex_busy_ecx & (rd_prefix_group_1_rep != lit(0, width: 2))))
    cond_39 <= (~rd_string_ignore)
    cond_40 <= ((rd_cmd == lit(14, width: 7)) & (cat(rd_cmdex[3..1], lit(0, width: 1)) == lit(2, width: 4)))
    cond_41 <= ((rd_cmd == lit(14, width: 7)) & (cat(rd_cmdex[3..1], lit(0, width: 1)) == lit(0, width: 4)))
    cond_42 <= rd_mutex_busy_implicit_reg
    cond_43 <= ((rd_cmd == lit(15, width: 7)) & (rd_cmdex != lit(2, width: 4)))
    cond_44 <= (rd_cmd == lit(16, width: 7))
    cond_45 <= (rd_mutex_busy_modregrm_rm | rd_mutex_busy_modregrm_reg)
    cond_46 <= (rd_mutex_busy_memory | rd_mutex_busy_modregrm_reg)
    cond_47 <= (rd_cmd == lit(17, width: 7))
    cond_48 <= ((rd_cmd == lit(18, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_49 <= ((~rd_address_effective_ready) | rd_mutex_busy_memory)
    cond_50 <= rd_operand_16bit
    cond_51 <= ((rd_cmd == lit(18, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_52 <= rd_operand_32bit
    cond_53 <= ((rd_cmd == lit(18, width: 7)) & (rd_cmdex == lit(2, width: 4)))
    cond_54 <= ((rd_cmd == lit(18, width: 7)) & (rd_cmdex == lit(3, width: 4)))
    _cond_55_14 = (((rd_cmd == lit(19, width: 7)) | (rd_cmd == lit(20, width: 7))) | (rd_cmd == lit(21, width: 7)))
    cond_55 <= (_cond_55_14 & (rd_cmdex == lit(0, width: 4)))
    cond_56 <= ((rd_cmd == lit(19, width: 7)) | (cpl == lit(0, width: 2)))
    cond_57 <= (rd_cmd == lit(19, width: 7))
    cond_58 <= (rd_cmd == lit(20, width: 7))
    cond_59 <= (rd_cmd == lit(21, width: 7))
    _cond_60_15 = (((rd_cmd == lit(22, width: 7)) | (rd_cmd == lit(24, width: 7))) | (rd_cmd == lit(23, width: 7)))
    cond_60 <= (((_cond_60_15 | (rd_cmd == lit(25, width: 7))) | (rd_cmd == lit(26, width: 7))) | (rd_cmd == lit(27, width: 7)))
    cond_61 <= ((rd_cmd == lit(28, width: 7)) & (rd_cmdex == lit(11, width: 4)))
    cond_62 <= ((rd_cmd == lit(28, width: 7)) & (rd_cmdex == lit(12, width: 4)))
    cond_63 <= ((rd_cmd == lit(28, width: 7)) & (rd_cmdex == lit(14, width: 4)))
    cond_64 <= ((rd_cmd == lit(28, width: 7)) & (rd_cmdex == lit(5, width: 4)))
    cond_65 <= ((rd_cmd == lit(28, width: 7)) & (rd_cmdex == lit(6, width: 4)))
    cond_66 <= ((rd_cmd == lit(28, width: 7)) & (rd_cmdex == lit(9, width: 4)))
    cond_67 <= ((rd_cmd == lit(32, width: 7)) | (rd_cmd == lit(31, width: 7)))
    cond_68 <= rd_mutex_busy_eax
    cond_69 <= ((rd_cmd == lit(33, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_70 <= v8086_mode
    cond_71 <= real_mode
    cond_72 <= protected_mode
    cond_73 <= ((rd_cmd == lit(33, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_74 <= (~(protected_mode & (glob_param_1[15..2] == lit(0, width: 14))))
    cond_75 <= ((rd_cmd == lit(34, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_76 <= (cat(rd_cmd[6..2], lit(0, width: 2)) == lit(36, width: 7))
    cond_77 <= (rd_mutex_busy_modregrm_rm | ((rd_cmdex == lit(1, width: 4)) & rd_mutex_busy_modregrm_reg))
    cond_78 <= (rd_mutex_busy_memory | ((rd_cmdex == lit(1, width: 4)) & rd_mutex_busy_modregrm_reg))
    cond_79 <= ((rd_cmd == lit(35, width: 7)) & rd_cmdex.ule(lit(2, width: 4)))
    cond_80 <= (rd_cmdex > lit(0, width: 4))
    cond_81 <= (rd_cmdex == lit(0, width: 4))
    cond_82 <= (rd_cmdex == lit(1, width: 4))
    cond_83 <= (rd_cmdex == lit(2, width: 4))
    cond_84 <= (rd_mutex_busy_memory | (rd_mutex_busy_eflags & v8086_mode))
    cond_85 <= ((~v8086_mode) | (iopl == lit(3, width: 2)))
    cond_86 <= ((rd_cmd == lit(35, width: 7)) & (rd_cmdex == lit(4, width: 4)))
    cond_87 <= (rd_mutex_busy_memory | rd_mutex_busy_eflags)
    cond_88 <= ((rd_cmd == lit(35, width: 7)) & (rd_cmdex == lit(5, width: 4)))
    cond_89 <= ((rd_cmd == lit(35, width: 7)) & (rd_cmdex == lit(6, width: 4)))
    cond_90 <= (~rd_descriptor_not_in_limits)
    cond_91 <= (((rd_cmd == lit(35, width: 7)) & rd_cmdex.uge(lit(7, width: 4))) & rd_cmdex.ule(lit(9, width: 4)))
    cond_92 <= (rd_cmdex == lit(7, width: 4))
    cond_93 <= (rd_cmdex == lit(8, width: 4))
    cond_94 <= (rd_cmdex == lit(9, width: 4))
    cond_95 <= ((rd_cmd == lit(35, width: 7)) & rd_cmdex.uge(lit(10, width: 4)))
    cond_96 <= (rd_cmdex == lit(10, width: 4))
    cond_97 <= ((rd_cmd == lit(40, width: 7)) & (rd_cmdex == lit(3, width: 4)))
    cond_98 <= (((rd_cmd == lit(40, width: 7)) & rd_cmdex.uge(lit(4, width: 4))) & rd_cmdex.ule(lit(6, width: 4)))
    cond_99 <= (rd_cmdex == lit(4, width: 4))
    cond_100 <= (rd_cmdex == lit(5, width: 4))
    cond_101 <= (rd_cmdex == lit(6, width: 4))
    cond_102 <= ((rd_cmd == lit(40, width: 7)) & rd_cmdex.uge(lit(9, width: 4)))
    cond_103 <= ((rd_cmd == lit(41, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_104 <= (rd_mutex_busy_memory | rd_mutex_busy_esp)
    cond_105 <= ((rd_cmd == lit(41, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_106 <= ((rd_cmd == lit(41, width: 7)) & (rd_cmdex == lit(2, width: 4)))
    cond_107 <= ((rd_cmd == lit(43, width: 7)) | (rd_cmd == lit(42, width: 7)))
    cond_108 <= ((rd_mutex_busy_eax | (rd_decoder[0] & rd_mutex_busy_edx)) | rd_mutex_busy_modregrm_rm)
    cond_109 <= ((rd_mutex_busy_eax | (rd_decoder[0] & rd_mutex_busy_edx)) | rd_mutex_busy_memory)
    cond_110 <= ((rd_cmd == lit(44, width: 7)) & (rd_cmdex != lit(0, width: 4)))
    cond_111 <= ((rd_cmd == lit(44, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_112 <= (rd_mutex_busy_modregrm_rm | rd_mutex_busy_ecx)
    cond_113 <= (rd_mutex_busy_memory | rd_mutex_busy_ecx)
    cond_114 <= ((rd_cmd == lit(45, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_115 <= ((rd_cmd == lit(45, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_116 <= ((rd_cmd == lit(46, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_117 <= ((rd_cmd == lit(46, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_118 <= (cpl == lit(0, width: 2))
    cond_119 <= ((rd_cmd == lit(46, width: 7)) & (rd_cmdex == lit(4, width: 4)))
    cond_120 <= ((rd_cmd == lit(46, width: 7)) & (rd_cmdex == lit(3, width: 4)))
    cond_121 <= (((rd_cmd == lit(47, width: 7)) | (rd_cmd == lit(48, width: 7))) & ((rd_cmdex == lit(8, width: 4)) | (rd_cmdex == lit(9, width: 4))))
    cond_122 <= (rd_cmdex == lit(8, width: 4))
    cond_123 <= (rd_cmdex == lit(9, width: 4))
    cond_124 <= (rd_cmd == lit(49, width: 7))
    _cond_125_16 = (((rd_cmdex == lit(0, width: 4)) & rd_mutex_busy_eax) | ((rd_cmdex == lit(1, width: 4)) & rd_mutex_busy_ecx))
    cond_125 <= (_cond_125_16 | ((rd_cmdex == lit(2, width: 4)) & rd_mutex_busy_edx))
    cond_126 <= (rd_cmd == lit(51, width: 7))
    cond_127 <= (rd_cmd == lit(52, width: 7))
    cond_128 <= ((rd_cmd == lit(53, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_129 <= rd_mutex_busy_ebp
    cond_130 <= ((rd_cmd == lit(53, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_131 <= ((rd_cmd == lit(53, width: 7)) & (rd_cmdex == lit(2, width: 4)))
    cond_132 <= ((rd_cmd == lit(53, width: 7)) & (rd_cmdex == lit(3, width: 4)))
    cond_133 <= ((rd_cmd == lit(54, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_134 <= (rd_decoder[1..0] == lit(3, width: 2))
    cond_135 <= ((rd_cmd == lit(54, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_136 <= (rd_imul_modregrm_mutex_busy | rd_mutex_busy_modregrm_rm)
    cond_137 <= (rd_imul_modregrm_mutex_busy | rd_mutex_busy_memory)
    cond_138 <= (rd_cmd == lit(55, width: 7))
    cond_139 <= ((cat(rd_cmd[6..1], lit(0, width: 1)) == lit(56, width: 7)) & (rd_cmdex != lit(0, width: 4)))
    cond_140 <= ((cat(rd_cmd[6..1], lit(0, width: 1)) == lit(56, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_141 <= ((rd_mutex_busy_modregrm_rm | rd_mutex_busy_ecx) | rd_mutex_busy_modregrm_reg)
    cond_142 <= ((rd_mutex_busy_memory | rd_mutex_busy_ecx) | rd_mutex_busy_modregrm_reg)
    cond_143 <= ((cat(rd_cmd[6..3], lit(0, width: 3)) == lit(64, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_144 <= (rd_decoder[5..3] != lit(7, width: 3))
    cond_145 <= ((rd_decoder[5..3] != lit(7, width: 3)) & rd_arith_modregrm_to_rm)
    cond_146 <= ((rd_decoder[5..3] != lit(7, width: 3)) & rd_arith_modregrm_to_reg)
    cond_147 <= ((cat(rd_cmd[6..3], lit(0, width: 3)) == lit(64, width: 7)) & (rd_cmdex == lit(2, width: 4)))
    cond_148 <= (rd_decoder[13..11] != lit(7, width: 3))
    cond_149 <= ((cat(rd_cmd[6..3], lit(0, width: 3)) == lit(64, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_150 <= (rd_cmd == lit(59, width: 7))
    cond_151 <= (rd_mutex_busy_eax | rd_mutex_busy_modregrm_rm)
    cond_152 <= (rd_mutex_busy_eax | rd_mutex_busy_memory)
    cond_153 <= (rd_cmd == lit(60, width: 7))
    cond_154 <= ((rd_cmd == lit(61, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_155 <= ((rd_cmd == lit(61, width: 7)) & (rd_cmdex == lit(2, width: 4)))
    cond_156 <= ((rd_cmd == lit(61, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_157 <= ((rd_cmd == lit(63, width: 7)) & (rd_cmdex == lit(6, width: 4)))
    cond_158 <= ((rd_cmd == lit(63, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_159 <= (real_mode | v8086_mode)
    cond_160 <= ((rd_cmd == lit(63, width: 7)) & (rd_cmdex == lit(2, width: 4)))
    cond_161 <= ((rd_cmd == lit(63, width: 7)) & (rd_cmdex == lit(7, width: 4)))
    cond_162 <= (rd_cmd == lit(72, width: 7))
    cond_163 <= ((rd_cmd == lit(73, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_164 <= (rd_mutex_busy_implicit_reg | rd_mutex_busy_eax)
    cond_165 <= ((rd_cmd == lit(73, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_166 <= ((rd_cmd == lit(73, width: 7)) & (rd_cmdex == lit(2, width: 4)))
    cond_167 <= ((rd_cmd == lit(74, width: 7)) & ((rd_cmdex == lit(2, width: 4)) | (rd_cmdex == lit(1, width: 4))))
    cond_168 <= ((rd_cmd == lit(74, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_169 <= ((rd_cmd == lit(74, width: 7)) & (rd_cmdex == lit(3, width: 4)))
    cond_170 <= ((rd_cmd == lit(75, width: 7)) & (rd_cmdex == lit(2, width: 4)))
    cond_171 <= rd_mutex_busy_eflags
    cond_172 <= (rd_cmd == lit(76, width: 7))
    cond_173 <= ((rd_cmd == lit(77, width: 7)) & (rd_cmdex != lit(3, width: 4)))
    cond_174 <= rd_in_condition
    cond_175 <= ((~io_allow_check_needed) | (rd_cmdex == lit(2, width: 4)))
    cond_176 <= (~rd_io_ready)
    cond_177 <= (rd_cmd == lit(78, width: 7))
    _cond_178_17 = (((rd_cmd == lit(79, width: 7)) | (rd_cmd == lit(80, width: 7))) | (rd_cmd == lit(81, width: 7)))
    cond_178 <= ((_cond_178_17 | (rd_cmd == lit(82, width: 7))) & (rd_cmdex == lit(0, width: 4)))
    cond_179 <= ((_cond_178_17 | (rd_cmd == lit(82, width: 7))) & (rd_cmdex == lit(1, width: 4)))
    cond_180 <= ((~(glob_param_1[15..2] == lit(0, width: 14))) & (~rd_descriptor_not_in_limits))
    cond_181 <= (((rd_cmd == lit(79, width: 7)) | (rd_cmd == lit(80, width: 7))) & (rd_cmdex == lit(2, width: 4)))
    cond_182 <= (rd_cmd == lit(79, width: 7))
    cond_183 <= exe_mutex[10]
    _cond_184_18 = (((glob_param_2[2] == lit(0, width: 1)) & (rd_cmd == lit(79, width: 7))) | ((glob_param_2[3] == lit(0, width: 1)) & (rd_cmd == lit(80, width: 7))))
    cond_184 <= ((glob_param_2[1..0] == lit(0, width: 2)) & _cond_184_18)
    cond_185 <= (((rd_cmd == lit(81, width: 7)) | (rd_cmd == lit(82, width: 7))) & (rd_cmdex == lit(2, width: 4)))
    _cond_186_19 = (((glob_param_2[4] == lit(0, width: 1)) & (rd_cmd == lit(81, width: 7))) | ((glob_param_2[5] == lit(0, width: 1)) & (rd_cmd == lit(82, width: 7))))
    cond_186 <= ((glob_param_2[1..0] == lit(0, width: 2)) & _cond_186_19)
    cond_187 <= (((rd_cmd == lit(29, width: 7)) & (rd_cmdex == lit(6, width: 4))) | ((rd_cmd == lit(4, width: 7)) & (rd_cmdex == lit(12, width: 4))))
    cond_188 <= rd_ss_esp_from_tss_fault
    cond_189 <= (((rd_cmd == lit(29, width: 7)) & (rd_cmdex == lit(7, width: 4))) | ((rd_cmd == lit(4, width: 7)) & (rd_cmdex == lit(13, width: 4))))
    cond_190 <= (((rd_cmd == lit(29, width: 7)) & (rd_cmdex == lit(8, width: 4))) | ((rd_cmd == lit(4, width: 7)) & (rd_cmdex == lit(14, width: 4))))
    cond_191 <= (rd_cmd == lit(83, width: 7))
    cond_192 <= (rd_mutex_busy_eax | (rd_mutex_busy_ecx & (rd_prefix_group_1_rep != lit(0, width: 2))))
    cond_193 <= ((rd_cmd == lit(84, width: 7)) & ((rd_cmdex == lit(0, width: 4)) | (rd_cmdex == lit(2, width: 4))))
    cond_194 <= (rd_mutex_busy_ecx & (rd_prefix_group_1_rep != lit(0, width: 2)))
    cond_195 <= ((~rd_string_ignore) & (~(io_allow_check_needed & (rd_cmdex == lit(0, width: 4)))))
    cond_196 <= ((rd_cmd == lit(84, width: 7)) & ((rd_cmdex == lit(1, width: 4)) | (rd_cmdex == lit(3, width: 4))))
    cond_197 <= (rd_mutex_busy_edx | (rd_mutex_busy_ecx & (rd_prefix_group_1_rep != lit(0, width: 2))))
    cond_198 <= (rd_cmd == lit(85, width: 7))
    cond_199 <= ((~rd_string_ignore) & (~(io_allow_check_needed & (rd_cmdex == lit(0, width: 4)))))
    cond_200 <= (rd_cmd == lit(86, width: 7))
    cond_201 <= ((rd_cmd == lit(87, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_202 <= ((rd_cmd == lit(87, width: 7)) & (rd_cmdex == lit(6, width: 4)))
    cond_203 <= ((rd_cmd == lit(88, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_204 <= ((rd_cmd == lit(88, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_205 <= ((rd_cmd == lit(87, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_206 <= ((rd_cmd == lit(87, width: 7)) & ((rd_cmdex == lit(2, width: 4)) | (rd_cmdex == lit(5, width: 4))))
    cond_207 <= (rd_cmdex == lit(5, width: 4))
    cond_208 <= ((rd_cmd == lit(87, width: 7)) & (rd_cmdex == lit(3, width: 4)))
    cond_209 <= ((rd_cmd == lit(87, width: 7)) & (rd_cmdex == lit(9, width: 4)))
    cond_210 <= ((rd_cmd == lit(87, width: 7)) & (rd_cmdex == lit(14, width: 4)))
    cond_211 <= ((rd_cmd == lit(87, width: 7)) & (rd_cmdex == lit(15, width: 4)))
    cond_212 <= (rd_cmd == lit(89, width: 7))
    cond_213 <= ((rd_cmd == lit(90, width: 7)) & (rd_cmdex == lit(3, width: 4)))
    cond_214 <= (~rd_decoder[1])
    cond_215 <= (rd_mutex_busy_eax | (~write_virtual_check_ready))
    cond_216 <= (((rd_cmd == lit(90, width: 7)) & (rd_cmdex == lit(1, width: 4))) & rd_decoder[1])
    cond_217 <= (((rd_cmd == lit(90, width: 7)) & (rd_cmdex == lit(1, width: 4))) & (~rd_decoder[1]))
    cond_218 <= rd_mutex_busy_modregrm_reg
    cond_219 <= ((rd_cmd == lit(90, width: 7)) & (rd_cmdex == lit(2, width: 4)))
    cond_220 <= ((rd_cmd == lit(90, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_221 <= (((rd_cmd == lit(91, width: 7)) | (rd_cmd == lit(92, width: 7))) | (rd_cmd == lit(93, width: 7)))
    cond_222 <= ((rd_cmd == lit(94, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_223 <= ((rd_cmd == lit(95, width: 7)) | (rd_cmd == lit(96, width: 7)))
    cond_224 <= ((rd_cmd == lit(97, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_225 <= ((rd_cmd == lit(97, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_226 <= ((rd_cmd == lit(98, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_227 <= ((rd_cmd == lit(99, width: 7)) & (rd_cmdex == lit(6, width: 4)))
    cond_228 <= ((glob_param_1[17..16] == lit(3, width: 2)) | (glob_param_1[17..16] == lit(0, width: 2)))
    cond_229 <= ((rd_cmd == lit(99, width: 7)) & (rd_cmdex == lit(9, width: 4)))
    cond_230 <= ((rd_cmd == lit(100, width: 7)) & rd_cmdex.ule(lit(7, width: 4)))
    cond_231 <= ((rd_cmd == lit(100, width: 7)) & (rd_cmdex == lit(13, width: 4)))
    cond_232 <= (((rd_cmd == lit(99, width: 7)) & rd_cmdex.uge(lit(12, width: 4))) & rd_cmdex.ule(lit(14, width: 4)))
    cond_233 <= ((rd_cmdex == lit(12, width: 4)) & glob_descriptor[43..40].ule(lit(3, width: 4)))
    cond_234 <= ((rd_cmdex == lit(12, width: 4)) & (glob_descriptor[43..40] > lit(3, width: 4)))
    cond_235 <= ((rd_cmdex == lit(13, width: 4)) | (rd_cmdex == lit(14, width: 4)))
    cond_236 <= ((rd_cmdex != lit(12, width: 4)) | ((glob_descriptor[43..40] > lit(3, width: 4)) & cr0_pg))
    cond_237 <= (rd_cmd == lit(101, width: 7))
    cond_238 <= (rd_cmdex.ule(lit(12, width: 4)) | (glob_descriptor[43..40] > lit(3, width: 4)))
    cond_239 <= ((rd_cmd == lit(102, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_240 <= (glob_param_1[17..16] != lit(0, width: 2))
    cond_241 <= ((rd_cmd == lit(102, width: 7)) & (rd_cmdex == lit(2, width: 4)))
    cond_242 <= (((glob_param_1[2] == lit(0, width: 1)) & (glob_param_1[15..2] != lit(0, width: 14))) & (~rd_descriptor_not_in_limits))
    cond_243 <= (((rd_cmd == lit(102, width: 7)) & rd_cmdex.uge(lit(3, width: 4))) & rd_cmdex.ule(lit(8, width: 4)))
    cond_244 <= ((glob_param_1[15..2] != lit(0, width: 14)) & (~rd_descriptor_not_in_limits))
    cond_245 <= (rd_cmd == lit(103, width: 7))
    cond_246 <= ((rd_cmd == lit(104, width: 7)) | (rd_cmd == lit(105, width: 7)))
    cond_247 <= (rd_cmdex == lit(0, width: 4))
    cond_248 <= (rd_cmdex == lit(1, width: 4))
    cond_249 <= (rd_cmd == lit(106, width: 7))
    cond_250 <= ((rd_cmd == lit(108, width: 7)) | (rd_cmd == lit(107, width: 7)))
    cond_251 <= (rd_cmd == lit(109, width: 7))
    cond_252 <= (rd_cmdex[2..0] > lit(0, width: 3))
    cond_253 <= (rd_cmdex[2..0] == lit(7, width: 3))
    cond_254 <= ((rd_cmd == lit(110, width: 7)) & (rd_cmdex == lit(0, width: 4)))
    cond_255 <= ((rd_cmd == lit(110, width: 7)) & (rd_cmdex == lit(1, width: 4)))
    cond_256 <= (rd_cmd == lit(111, width: 7))
    _cond_257_20 = (((rd_cmd == lit(112, width: 7)) | (rd_cmd == lit(113, width: 7))) | (rd_cmd == lit(114, width: 7)))
    cond_257 <= (_cond_257_20 | (rd_cmd == lit(115, width: 7)))
    cond_258 <= (cat(rd_cmd[6..1], lit(0, width: 1)) == lit(116, width: 7))
    _rd_glob_param_5_set_21 = mux(((cond_190 & (~cond_16)) & cond_90), lit(1, width: 1), ((cond_190 & (~cond_16)) & (~cond_90)))
    rd_glob_param_5_set <= mux((cond_22 & (~cond_16)), lit(1, width: 1), mux((cond_98 & cond_100), lit(1, width: 1), _rd_glob_param_5_set_21))
    _rd_glob_param_2_set_22 = mux((((cond_243 & (~cond_16)) & (~cond_70)) & cond_244), lit(1, width: 1), (((cond_243 & (~cond_16)) & (~cond_70)) & (~cond_244)))
    _rd_glob_param_2_set_23 = mux(((cond_241 & (~cond_16)) & (~cond_242)), lit(1, width: 1), mux(((cond_243 & (~cond_16)) & cond_70), lit(1, width: 1), _rd_glob_param_2_set_22))
    _rd_glob_param_2_set_24 = mux(((cond_227 & (~cond_16)) & cond_228), lit(1, width: 1), mux(((cond_241 & (~cond_16)) & cond_242), lit(1, width: 1), _rd_glob_param_2_set_23))
    _rd_glob_param_2_set_25 = mux((cond_179 & (~cond_180)), lit(1, width: 1), mux((cond_203 & (~cond_16)), lit(1, width: 1), _rd_glob_param_2_set_24))
    _rd_glob_param_2_set_26 = mux(((cond_160 & (~cond_9)) & cond_72), lit(1, width: 1), mux(((cond_179 & cond_180) & (~cond_9)), lit(1, width: 1), _rd_glob_param_2_set_25))
    _rd_glob_param_2_set_27 = mux((cond_98 & cond_101), lit(1, width: 1), mux(((cond_158 & (~cond_9)) & cond_159), lit(1, width: 1), _rd_glob_param_2_set_26))
    _rd_glob_param_2_set_28 = mux(((cond_89 & (~cond_16)) & (~cond_90)), lit(1, width: 1), mux((cond_91 & cond_94), lit(1, width: 1), _rd_glob_param_2_set_27))
    _rd_glob_param_2_set_29 = mux((cond_79 & cond_81), lit(1, width: 1), mux(((cond_89 & (~cond_16)) & cond_90), lit(1, width: 1), _rd_glob_param_2_set_28))
    _rd_glob_param_2_set_30 = mux((cond_53 & (~cond_50)), lit(1, width: 1), mux(cond_64, lit(1, width: 1), _rd_glob_param_2_set_29))
    rd_glob_param_2_set <= mux(cond_43, lit(1, width: 1), mux(((cond_48 & (~cond_49)) & cond_50), lit(1, width: 1), _rd_glob_param_2_set_30))
    rd_req_all <= (cond_251 & cond_253)
    _rd_req_esp_31 = mux(cond_168, lit(1, width: 1), mux(cond_169, lit(1, width: 1), mux(cond_200, lit(1, width: 1), cond_222)))
    _rd_req_esp_32 = mux(cond_132, lit(1, width: 1), mux((cond_138 & (~cond_9)), lit(1, width: 1), mux(cond_167, lit(1, width: 1), _rd_req_esp_31)))
    _rd_req_esp_33 = mux(cond_128, lit(1, width: 1), mux(cond_130, lit(1, width: 1), mux(cond_131, lit(1, width: 1), _rd_req_esp_32)))
    _rd_req_esp_34 = mux(cond_103, lit(1, width: 1), mux(cond_105, lit(1, width: 1), mux(cond_124, lit(1, width: 1), _rd_req_esp_33)))
    rd_req_esp <= mux(cond_27, lit(1, width: 1), mux(cond_43, lit(1, width: 1), mux(cond_75, lit(1, width: 1), _rd_req_esp_34)))
    rd_src_is_cmdex <= mux(cond_124, lit(1, width: 1), mux(cond_128, lit(1, width: 1), cond_230))
    _rd_req_implicit_reg_35 = mux(cond_47, lit(1, width: 1), mux(cond_103, lit(1, width: 1), mux(cond_163, lit(1, width: 1), cond_220)))
    rd_req_implicit_reg <= mux(cond_41, lit(1, width: 1), _rd_req_implicit_reg_35)
    _rd_req_reg_36 = mux(((cond_181 & (~cond_183)) & cond_184), lit(1, width: 1), mux(cond_216, lit(1, width: 1), mux(cond_245, lit(1, width: 1), cond_258)))
    _rd_req_reg_37 = mux(((cond_143 & cond_3) & cond_146), lit(1, width: 1), mux(cond_166, lit(1, width: 1), _rd_req_reg_36))
    _rd_req_reg_38 = mux(cond_135, rd_decoder[3], mux(((cond_143 & cond_1) & cond_144), rd_arith_modregrm_to_reg, _rd_req_reg_37))
    rd_req_reg <= mux(cond_6, lit(1, width: 1), mux(cond_54, lit(1, width: 1), mux(cond_133, lit(1, width: 1), _rd_req_reg_38)))
    rd_dst_is_0 <= cond_30
    address_esi <= mux(cond_114, lit(1, width: 1), mux(cond_162, lit(1, width: 1), mux(cond_198, lit(1, width: 1), cond_249)))
    _address_stack_save_39 = mux((cond_95 & cond_96), lit(1, width: 1), mux((cond_98 & cond_99), lit(1, width: 1), mux(cond_158, lit(1, width: 1), cond_157)))
    address_stack_save <= mux((cond_22 & cond_26), lit(1, width: 1), mux((cond_91 & cond_92), lit(1, width: 1), _address_stack_save_39))
    _read_rmw_virtual_40 = mux(((cond_165 & cond_3) & (~cond_4)), lit(1, width: 1), mux(((cond_177 & cond_3) & (~cond_9)), lit(1, width: 1), ((cond_193 & (~cond_194)) & cond_195)))
    _read_rmw_virtual_41 = mux((((cond_143 & cond_3) & (~cond_46)) & cond_145), lit(1, width: 1), mux((((cond_147 & cond_3) & (~cond_9)) & cond_148), lit(1, width: 1), _read_rmw_virtual_40))
    _read_rmw_virtual_42 = mux(((cond_139 & cond_3) & (~cond_46)), lit(1, width: 1), mux(((cond_140 & cond_3) & (~cond_142)), lit(1, width: 1), _read_rmw_virtual_41))
    _read_rmw_virtual_43 = mux(((cond_127 & cond_3) & (~cond_4)), lit(1, width: 1), mux(cond_130, lit(1, width: 1), _read_rmw_virtual_42))
    _read_rmw_virtual_44 = mux(((cond_110 & cond_3) & (~cond_9)), lit(1, width: 1), mux(((cond_111 & cond_3) & (~cond_113)), lit(1, width: 1), _read_rmw_virtual_43))
    _read_rmw_virtual_45 = mux(((cond_76 & cond_3) & (~cond_78)), (rd_cmd[1..0] != lit(0, width: 2)), _read_rmw_virtual_44)
    _read_rmw_virtual_46 = mux(((cond_40 & cond_3) & (~cond_9)), lit(1, width: 1), mux(((cond_44 & cond_3) & (~cond_46)), lit(1, width: 1), _read_rmw_virtual_45))
    read_rmw_virtual <= mux(((cond_0 & cond_3) & (~cond_4)), lit(1, width: 1), mux(((cond_30 & cond_3) & (~cond_9)), lit(1, width: 1), _read_rmw_virtual_46))
    address_stack_pop_speedup <= mux((cond_79 & cond_80), lit(1, width: 1), mux(cond_160, (real_mode | v8086_mode), (cond_251 & cond_252)))
    io_read <= mux(((cond_173 & (~cond_174)) & cond_175), lit(1, width: 1), ((cond_196 & (~cond_197)) & cond_195))
    address_leave <= cond_138
    _rd_dst_is_eax_47 = mux(cond_156, lit(1, width: 1), mux((cond_213 & cond_214), lit(1, width: 1), mux(cond_256, lit(1, width: 1), cond_257)))
    rd_dst_is_eax <= mux(((cond_37 & (~cond_38)) & cond_39), lit(1, width: 1), mux(cond_67, lit(1, width: 1), mux(cond_149, lit(1, width: 1), _rd_dst_is_eax_47)))
    _rd_src_is_imm_48 = mux(cond_156, lit(1, width: 1), mux(cond_167, lit(1, width: 1), mux(cond_208, lit(1, width: 1), cond_220)))
    _rd_src_is_imm_49 = mux(cond_13, lit(1, width: 1), mux(cond_67, lit(1, width: 1), mux(cond_149, lit(1, width: 1), _rd_src_is_imm_48)))
    rd_src_is_imm <= mux(cond_10, lit(1, width: 1), _rd_src_is_imm_49)
    address_bits_transform <= mux(cond_76, (rd_cmdex == lit(1, width: 4)), lit(0, width: 1))
    rd_src_is_1 <= mux(cond_40, lit(1, width: 1), mux(cond_41, lit(1, width: 1), mux(cond_110, (rd_cmdex == lit(1, width: 4)), lit(0, width: 1))))
    _read_system_dword_50 = mux((cond_237 & cond_238), ((glob_descriptor[43..40] > lit(3, width: 4)) & rd_cmdex.ule(lit(7, width: 4))), lit(0, width: 1))
    _read_system_dword_51 = mux(((cond_232 & cond_236) & (~cond_9)), (glob_descriptor[43..40] > lit(3, width: 4)), _read_system_dword_50)
    read_system_dword <= mux(cond_189, rd_ss_esp_from_tss_386, _read_system_dword_51)
    address_stack_for_ret_first <= cond_158
    _rd_req_eax_52 = mux(cond_221, (rd_cmd != lit(93, width: 7)), mux(cond_226, lit(1, width: 1), mux(cond_256, lit(1, width: 1), cond_257)))
    _rd_req_eax_53 = mux(cond_163, lit(1, width: 1), mux(cond_172, lit(1, width: 1), mux((cond_213 & cond_214), lit(1, width: 1), _rd_req_eax_52)))
    _rd_req_eax_54 = mux(cond_150, lit(1, width: 1), mux(((cond_162 & (~cond_38)) & cond_39), lit(1, width: 1), _rd_req_eax_53))
    _rd_req_eax_55 = mux(cond_127, lit(1, width: 1), mux(cond_135, (~rd_decoder[3]), mux((cond_149 & cond_144), lit(1, width: 1), _rd_req_eax_54)))
    rd_req_eax <= mux(cond_67, lit(1, width: 1), mux(cond_107, lit(1, width: 1), _rd_req_eax_55))
    address_stack_for_iret_last <= (cond_98 & cond_101)
    _rd_glob_param_3_value_56 = mux(cond_157, glob_param_1, mux((cond_187 & (~cond_188)), cat(lit(0, width: 16), read_4[15..0]), lit(0, width: 32)))
    _rd_glob_param_3_value_57 = mux((cond_91 & cond_92), mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), mux(cond_97, glob_param_1, _rd_glob_param_3_value_56))
    _rd_glob_param_3_value_58 = mux((cond_79 & cond_83), mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), mux(cond_89, cat(lit(0, width: 10), rd_consumed, lit(0, width: 18)), _rd_glob_param_3_value_57))
    _rd_glob_param_3_value_59 = mux((cond_22 & cond_25), cat(lit(0, width: 7), rd_call_gate_param, glob_param_3[19..0]), _rd_glob_param_3_value_58)
    rd_glob_param_3_value <= mux(((cond_15 & (~cond_16)) & cond_17), lit(0, width: 32), _rd_glob_param_3_value_59)
    _read_virtual_60 = mux((cond_251 & (~cond_104)), lit(1, width: 1), mux((cond_256 & (~cond_9)), lit(1, width: 1), ((cond_258 & cond_3) & (~cond_9))))
    _read_virtual_61 = mux(((cond_249 & (~cond_38)) & cond_39), lit(1, width: 1), mux(((cond_250 & cond_3) & (~cond_9)), lit(1, width: 1), _read_virtual_60))
    _read_virtual_62 = mux((cond_224 & (~cond_9)), lit(1, width: 1), mux((cond_225 & (~cond_9)), lit(1, width: 1), _read_virtual_61))
    _read_virtual_63 = mux(((cond_216 & cond_3) & (~cond_9)), lit(1, width: 1), mux((cond_222 & (~cond_9)), lit(1, width: 1), _read_virtual_62))
    _read_virtual_64 = mux((cond_206 & (~cond_9)), lit(1, width: 1), mux(((cond_213 & cond_214) & (~cond_9)), lit(1, width: 1), _read_virtual_63))
    _read_virtual_65 = mux(((cond_198 & (~cond_38)) & cond_199), lit(1, width: 1), mux(((cond_205 & cond_3) & (~cond_9)), lit(1, width: 1), _read_virtual_64))
    _read_virtual_66 = mux(((cond_169 & cond_3) & (~cond_9)), lit(1, width: 1), mux(((cond_178 & cond_3) & (~cond_9)), lit(1, width: 1), _read_virtual_65))
    _read_virtual_67 = mux(cond_161, lit(1, width: 1), mux(((cond_162 & (~cond_38)) & cond_39), lit(1, width: 1), _read_virtual_66))
    _read_virtual_68 = mux((cond_158 & (~cond_9)), lit(1, width: 1), mux((cond_160 & (~cond_9)), lit(1, width: 1), _read_virtual_67))
    _read_virtual_69 = mux(((cond_155 & cond_3) & (~cond_9)), lit(1, width: 1), mux(cond_157, lit(1, width: 1), _read_virtual_68))
    _read_virtual_70 = mux(((cond_150 & cond_3) & (~cond_152)), lit(1, width: 1), mux(((cond_154 & cond_3) & (~cond_46)), lit(1, width: 1), _read_virtual_69))
    _read_virtual_71 = mux((((cond_143 & cond_3) & (~cond_46)) & (~cond_145)), lit(1, width: 1), mux((((cond_147 & cond_3) & (~cond_9)) & (~cond_148)), lit(1, width: 1), _read_virtual_70))
    _read_virtual_72 = mux(((cond_135 & cond_3) & (~cond_137)), lit(1, width: 1), mux((cond_138 & (~cond_9)), lit(1, width: 1), _read_virtual_71))
    _read_virtual_73 = mux(cond_132, lit(1, width: 1), mux(((cond_133 & cond_3) & (~cond_9)), lit(1, width: 1), _read_virtual_72))
    _read_virtual_74 = mux((((cond_117 & cond_118) & cond_3) & (~cond_9)), lit(1, width: 1), mux(((cond_121 & cond_118) & (~cond_9)), lit(1, width: 1), _read_virtual_73))
    _read_virtual_75 = mux(((cond_114 & (~cond_38)) & cond_39), lit(1, width: 1), mux((cond_115 & cond_39), lit(1, width: 1), _read_virtual_74))
    _read_virtual_76 = mux((cond_105 & (~cond_104)), lit(1, width: 1), mux(((cond_107 & cond_3) & (~cond_109)), lit(1, width: 1), _read_virtual_75))
    _read_virtual_77 = mux(cond_98, lit(1, width: 1), mux((cond_103 & (~cond_104)), lit(1, width: 1), _read_virtual_76))
    _read_virtual_78 = mux(cond_91, lit(1, width: 1), mux(cond_95, lit(1, width: 1), mux(cond_97, lit(1, width: 1), _read_virtual_77)))
    _read_virtual_79 = mux(((cond_76 & cond_3) & (~cond_78)), (rd_cmd[1..0] == lit(0, width: 2)), mux(((cond_79 & (~cond_84)) & cond_85), lit(1, width: 1), _read_virtual_78))
    _read_virtual_80 = mux((((cond_55 & cond_56) & cond_3) & (~cond_9)), lit(1, width: 1), mux((cond_75 & (~cond_9)), lit(1, width: 1), _read_virtual_79))
    _read_virtual_81 = mux(((cond_48 & (~cond_49)) & cond_50), lit(1, width: 1), mux((cond_51 & cond_52), lit(1, width: 1), mux(cond_53, lit(1, width: 1), _read_virtual_80)))
    _read_virtual_82 = mux(((cond_37 & (~cond_38)) & cond_39), lit(1, width: 1), mux((cond_43 & (~cond_9)), lit(1, width: 1), _read_virtual_81))
    _read_virtual_83 = mux((cond_11 & (~cond_9)), lit(1, width: 1), mux((cond_22 & (~cond_16)), lit(1, width: 1), _read_virtual_82))
    read_virtual <= mux(((cond_7 & cond_3) & (~cond_9)), lit(1, width: 1), _read_virtual_83)
    _rd_glob_param_4_value_84 = mux(cond_189, mux(rd_ss_esp_from_tss_386, read_4, cat(lit(0, width: 16), read_4[15..0])), lit(0, width: 32))
    _rd_glob_param_4_value_85 = mux(cond_161, mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), _rd_glob_param_4_value_84)
    rd_glob_param_4_value <= mux((cond_98 & cond_99), mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), _rd_glob_param_4_value_85)
    address_stack_pop_for_call <= cond_22
    _rd_glob_param_5_value_86 = mux(((cond_190 & (~cond_16)) & (~cond_90)), cat(lit(0, width: 31), rd_descriptor_not_in_limits), lit(0, width: 32))
    _rd_glob_param_5_value_87 = mux((cond_98 & cond_100), mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), mux(((cond_190 & (~cond_16)) & cond_90), lit(0, width: 32), _rd_glob_param_5_value_86))
    rd_glob_param_5_value <= mux((cond_22 & (~cond_16)), read_4, _rd_glob_param_5_value_87)
    _write_virtual_check_88 = mux(((cond_217 & cond_3) & (~cond_218)), lit(1, width: 1), mux(((cond_219 & cond_3) & (~cond_218)), lit(1, width: 1), cond_246))
    _write_virtual_check_89 = mux((cond_126 & cond_3), lit(1, width: 1), mux((cond_213 & (~cond_214)), lit(1, width: 1), _write_virtual_check_88))
    _write_virtual_check_90 = mux((cond_106 & cond_3), lit(1, width: 1), mux((cond_116 & cond_3), lit(1, width: 1), _write_virtual_check_89))
    write_virtual_check <= mux(((cond_28 & cond_3) & (~cond_9)), lit(1, width: 1), _write_virtual_check_90)
    _rd_req_esi_91 = mux((((cond_198 & (~cond_38)) & cond_199) & (~cond_5)), lit(1, width: 1), ((cond_249 & (~cond_38)) & cond_39))
    _rd_req_esi_92 = mux((cond_115 & cond_39), lit(1, width: 1), mux(((cond_162 & (~cond_38)) & cond_39), lit(1, width: 1), _rd_req_esi_91))
    rd_req_esi <= mux(((cond_114 & (~cond_38)) & cond_39), lit(1, width: 1), _rd_req_esi_92)
    rd_dst_is_implicit_reg <= mux(cond_41, lit(1, width: 1), _rd_req_implicit_reg_35)
    _rd_req_eflags_93 = mux(cond_222, lit(1, width: 1), mux(cond_223, lit(1, width: 1), mux(cond_257, lit(1, width: 1), cond_258)))
    _rd_req_eflags_94 = mux(cond_156, lit(1, width: 1), mux(cond_181, lit(1, width: 1), mux(cond_185, lit(1, width: 1), _rd_req_eflags_93)))
    _rd_req_eflags_95 = mux(cond_150, lit(1, width: 1), mux(cond_154, lit(1, width: 1), mux(cond_155, lit(1, width: 1), _rd_req_eflags_94)))
    _rd_req_eflags_96 = mux(cond_143, lit(1, width: 1), mux(cond_147, lit(1, width: 1), mux(cond_149, lit(1, width: 1), _rd_req_eflags_95)))
    _rd_req_eflags_97 = mux(cond_135, lit(1, width: 1), mux(cond_139, lit(1, width: 1), mux(cond_140, lit(1, width: 1), _rd_req_eflags_96)))
    _rd_req_eflags_98 = mux((cond_115 & cond_39), lit(1, width: 1), mux(cond_127, lit(1, width: 1), mux(cond_133, lit(1, width: 1), _rd_req_eflags_97)))
    _rd_req_eflags_99 = mux(cond_111, lit(1, width: 1), mux(((cond_114 & (~cond_38)) & cond_39), lit(1, width: 1), _rd_req_eflags_98))
    _rd_req_eflags_100 = mux(cond_67, lit(1, width: 1), mux(cond_76, lit(1, width: 1), mux(cond_110, lit(1, width: 1), _rd_req_eflags_99)))
    _rd_req_eflags_101 = mux(cond_41, lit(1, width: 1), mux((cond_44 & cond_1), lit(1, width: 1), mux(cond_60, lit(1, width: 1), _rd_req_eflags_100)))
    _rd_req_eflags_102 = mux((((cond_37 & (~cond_38)) & cond_39) & (~cond_5)), lit(1, width: 1), mux(cond_40, lit(1, width: 1), _rd_req_eflags_101))
    rd_req_eflags <= mux(cond_6, lit(1, width: 1), mux(cond_30, lit(1, width: 1), _rd_req_eflags_102))
    _rd_extra_wire_103 = mux((cond_181 & (~cond_182)), glob_desc_limit, mux(cond_202, rd_decoder[55..24], lit(0, width: 32)))
    _rd_extra_wire_104 = mux((cond_181 & cond_182), cat(lit(0, width: 8), glob_descriptor[55..40], lit(0, width: 8)), _rd_extra_wire_103)
    rd_extra_wire <= mux(cond_14, rd_decoder[55..24], _rd_extra_wire_104)
    address_memoffset <= cond_213
    _rd_src_is_reg_105 = mux(cond_143, rd_arith_modregrm_to_rm, mux(cond_154, lit(1, width: 1), mux(cond_165, lit(1, width: 1), cond_217)))
    _rd_src_is_reg_106 = mux(cond_127, lit(1, width: 1), mux(cond_139, lit(1, width: 1), mux(cond_140, lit(1, width: 1), _rd_src_is_reg_105)))
    _rd_src_is_reg_107 = mux((cond_44 & cond_1), lit(1, width: 1), mux(cond_76, (rd_cmdex == lit(1, width: 4)), _rd_src_is_reg_106))
    rd_src_is_reg <= mux(cond_0, lit(1, width: 1), _rd_src_is_reg_107)
    _io_read_address_108 = case_expr(rd_cmdex, {
      0 => cat(lit(0, width: 8), rd_decoder[15..8]),
      2 => glob_param_1[15..0]
    }, default: edx[15..0], width: 16)
    io_read_address <= mux(cond_173, _io_read_address_108, mux(cond_196, edx[15..0], lit(0, width: 16)))
    _rd_req_memory_109 = mux(cond_231, lit(1, width: 1), mux(cond_246, lit(1, width: 1), ((cond_249 & (~cond_38)) & cond_39)))
    _rd_req_memory_110 = mux((cond_219 & cond_3), lit(1, width: 1), mux(((cond_227 & (~cond_16)) & cond_228), lit(1, width: 1), _rd_req_memory_109))
    _rd_req_memory_111 = mux((cond_213 & (~cond_214)), lit(1, width: 1), mux((cond_217 & cond_3), lit(1, width: 1), _rd_req_memory_110))
    _rd_req_memory_112 = mux(((cond_196 & (~cond_197)) & cond_195), lit(1, width: 1), mux(cond_200, lit(1, width: 1), _rd_req_memory_111))
    _rd_req_memory_113 = mux((cond_177 & cond_3), lit(1, width: 1), mux(((cond_191 & (~cond_192)) & cond_39), lit(1, width: 1), _rd_req_memory_112))
    _rd_req_memory_114 = mux(cond_167, lit(1, width: 1), mux(cond_168, lit(1, width: 1), mux(cond_169, lit(1, width: 1), _rd_req_memory_113)))
    _rd_req_memory_115 = mux(((cond_147 & cond_3) & cond_148), lit(1, width: 1), mux((cond_166 & cond_3), lit(1, width: 1), _rd_req_memory_114))
    _rd_req_memory_116 = mux((cond_140 & cond_3), lit(1, width: 1), mux(((cond_143 & cond_3) & cond_145), lit(1, width: 1), _rd_req_memory_115))
    _rd_req_memory_117 = mux(cond_131, lit(1, width: 1), mux(cond_132, lit(1, width: 1), mux((cond_139 & cond_3), lit(1, width: 1), _rd_req_memory_116)))
    _rd_req_memory_118 = mux(((cond_127 & cond_3) & (~cond_4)), lit(1, width: 1), mux(cond_128, lit(1, width: 1), _rd_req_memory_117))
    _rd_req_memory_119 = mux((cond_116 & cond_3), lit(1, width: 1), mux(cond_124, lit(1, width: 1), mux((cond_126 & cond_3), lit(1, width: 1), _rd_req_memory_118)))
    _rd_req_memory_120 = mux((cond_110 & cond_3), lit(1, width: 1), mux((cond_111 & cond_3), lit(1, width: 1), _rd_req_memory_119))
    _rd_req_memory_121 = mux((cond_76 & cond_3), (rd_cmd[1..0] != lit(0, width: 2)), mux((cond_106 & cond_3), lit(1, width: 1), _rd_req_memory_120))
    _rd_req_memory_122 = mux((cond_40 & cond_3), lit(1, width: 1), mux((cond_44 & cond_3), lit(1, width: 1), _rd_req_memory_121))
    _rd_req_memory_123 = mux((cond_28 & cond_3), lit(1, width: 1), mux(((cond_30 & cond_3) & (~cond_9)), lit(1, width: 1), _rd_req_memory_122))
    rd_req_memory <= mux(cond_6, (rd_modregrm_mod != lit(3, width: 2)), mux(cond_27, lit(1, width: 1), _rd_req_memory_123))
    _rd_glob_param_3_set_124 = mux(cond_157, lit(1, width: 1), mux((cond_187 & (~cond_188)), lit(1, width: 1), ((cond_209 & (~cond_16)) & cond_17)))
    _rd_glob_param_3_set_125 = mux((cond_91 & cond_92), lit(1, width: 1), mux(cond_97, lit(1, width: 1), _rd_glob_param_3_set_124))
    _rd_glob_param_3_set_126 = mux((cond_79 & cond_83), lit(1, width: 1), mux(cond_89, lit(1, width: 1), _rd_glob_param_3_set_125))
    rd_glob_param_3_set <= mux(((cond_15 & (~cond_16)) & cond_17), lit(1, width: 1), mux((cond_22 & cond_25), lit(1, width: 1), _rd_glob_param_3_set_126))
    _rd_glob_descriptor_value_127 = cat(
      lit(0, width: 24), lit(0, width: 4), glob_param_1[15..12], glob_param_1[11..0],
      lit(0, width: 4), lit(0xffff, width: 16)
    )
    _rd_glob_descriptor_value_128 = cat(
      lit(0, width: 24), lit(0, width: 4), glob_param_1[15..12], glob_param_1[11..0],
      lit(0, width: 4), lit(0, width: 16)
    )
    _rd_glob_descriptor_value_129 = mux(((cond_243 & (~cond_16)) & cond_70), (lit(0xf30000000000, width: 64) | _rd_glob_descriptor_value_127), mux((((cond_243 & (~cond_16)) & (~cond_70)) & cond_244), read_8, lit(0, width: 64)))
    _rd_glob_descriptor_value_130 = mux((cond_211 & cond_20), read_8, mux(((cond_241 & (~cond_16)) & cond_242), read_8, _rd_glob_descriptor_value_129))
    _rd_glob_descriptor_value_131 = mux((cond_204 & cond_17), read_8, mux(((cond_209 & (~cond_16)) & cond_17), read_8, _rd_glob_descriptor_value_130))
    _rd_glob_descriptor_value_132 = mux(((cond_179 & cond_180) & (~cond_9)), read_8, mux(((cond_190 & (~cond_16)) & cond_90), read_8, _rd_glob_descriptor_value_131))
    _rd_glob_descriptor_value_133 = mux((cond_73 & cond_74), read_8, mux(((cond_89 & (~cond_16)) & cond_90), read_8, _rd_glob_descriptor_value_132))
    _rd_glob_descriptor_value_134 = mux((cond_69 & cond_71), (lit(0x900000000000, width: 64) | _rd_glob_descriptor_value_128), mux((cond_69 & cond_72), lit(0x100000000000, width: 64), _rd_glob_descriptor_value_133))
    _rd_glob_descriptor_value_135 = mux((cond_69 & cond_70), (lit(0xf30000000000, width: 64) | _rd_glob_descriptor_value_127), _rd_glob_descriptor_value_134)
    _rd_glob_descriptor_value_136 = mux(((cond_63 & (~cond_16)) & cond_17), read_8, mux(cond_66, read_8, _rd_glob_descriptor_value_135))
    _rd_glob_descriptor_value_137 = mux(((cond_21 & (~cond_16)) & cond_17), read_8, mux((cond_62 & cond_20), read_8, _rd_glob_descriptor_value_136))
    rd_glob_descriptor_value <= mux(((cond_15 & (~cond_16)) & cond_17), read_8, mux((cond_19 & cond_20), read_8, _rd_glob_descriptor_value_137))
    address_stack_add_4_to_saved <= cond_95
    rd_dst_is_eip <= mux(cond_10, lit(1, width: 1), cond_201)
    _rd_src_is_memory_138 = mux((cond_251 & (~cond_104)), lit(1, width: 1), mux(cond_256, lit(1, width: 1), (cond_258 & cond_3)))
    _rd_src_is_memory_139 = mux(((cond_249 & (~cond_38)) & cond_39), lit(1, width: 1), mux((cond_250 & cond_3), lit(1, width: 1), _rd_src_is_memory_138))
    _rd_src_is_memory_140 = mux((cond_237 & cond_238), lit(1, width: 1), mux(((cond_239 & (~cond_16)) & cond_240), lit(1, width: 1), _rd_src_is_memory_139))
    _rd_src_is_memory_141 = mux(cond_225, lit(1, width: 1), mux(((cond_232 & cond_236) & (~cond_9)), lit(1, width: 1), _rd_src_is_memory_140))
    _rd_src_is_memory_142 = mux((cond_216 & cond_3), lit(1, width: 1), mux(cond_222, lit(1, width: 1), mux(cond_224, lit(1, width: 1), _rd_src_is_memory_141)))
    _rd_src_is_memory_143 = mux(cond_206, lit(1, width: 1), mux((cond_213 & cond_214), lit(1, width: 1), _rd_src_is_memory_142))
    _rd_src_is_memory_144 = mux(((cond_198 & (~cond_38)) & cond_199), lit(1, width: 1), mux((cond_205 & cond_3), lit(1, width: 1), _rd_src_is_memory_143))
    _rd_src_is_memory_145 = mux(((cond_162 & (~cond_38)) & cond_39), lit(1, width: 1), mux((cond_169 & cond_3), lit(1, width: 1), _rd_src_is_memory_144))
    _rd_src_is_memory_146 = mux((cond_143 & cond_3), rd_arith_modregrm_to_reg, mux((cond_150 & cond_3), lit(1, width: 1), _rd_src_is_memory_145))
    _rd_src_is_memory_147 = mux(((cond_135 & cond_3) & (~cond_137)), lit(1, width: 1), mux((cond_138 & (~cond_9)), lit(1, width: 1), _rd_src_is_memory_146))
    _rd_src_is_memory_148 = mux(cond_132, lit(1, width: 1), mux((cond_133 & cond_3), lit(1, width: 1), _rd_src_is_memory_147))
    _rd_src_is_memory_149 = mux(((cond_117 & cond_118) & cond_3), lit(1, width: 1), mux((cond_121 & cond_118), lit(1, width: 1), _rd_src_is_memory_148))
    _rd_src_is_memory_150 = mux(((cond_114 & (~cond_38)) & cond_39), lit(1, width: 1), mux((cond_115 & cond_39), lit(1, width: 1), _rd_src_is_memory_149))
    _rd_src_is_memory_151 = mux(cond_105, lit(1, width: 1), mux(((cond_107 & cond_3) & (~cond_109)), lit(1, width: 1), _rd_src_is_memory_150))
    _rd_src_is_memory_152 = mux(((cond_37 & (~cond_38)) & cond_39), lit(1, width: 1), mux(cond_95, lit(1, width: 1), mux(cond_103, lit(1, width: 1), _rd_src_is_memory_151)))
    _rd_src_is_memory_153 = mux(((cond_30 & cond_3) & (~cond_9)), lit(1, width: 1), mux((cond_35 & (~cond_36)), lit(1, width: 1), _rd_src_is_memory_152))
    rd_src_is_memory <= mux((cond_7 & cond_3), lit(1, width: 1), mux(cond_11, lit(1, width: 1), _rd_src_is_memory_153))
    read_system_qword <= (cond_66 & (~cond_16))
    rd_dst_is_modregrm_imm <= (cond_133 & (~cond_134))
    _address_stack_pop_154 = mux(cond_158, (real_mode | v8086_mode), mux(cond_160, (real_mode | v8086_mode), mux(cond_222, lit(1, width: 1), cond_251)))
    _address_stack_pop_155 = mux(cond_79, lit(1, width: 1), mux(cond_103, lit(1, width: 1), mux(cond_105, lit(1, width: 1), _address_stack_pop_154)))
    address_stack_pop <= mux(cond_43, lit(1, width: 1), mux(cond_75, lit(1, width: 1), _address_stack_pop_155))
    rd_req_reg_not_8bit <= cond_250
    _rd_dst_is_rm_156 = mux((cond_217 & cond_1), lit(1, width: 1), mux((cond_219 & cond_1), lit(1, width: 1), cond_254))
    _rd_dst_is_rm_157 = mux((cond_177 & cond_1), lit(1, width: 1), mux(((cond_178 & cond_1) & (~cond_8)), lit(1, width: 1), _rd_dst_is_rm_156))
    _rd_dst_is_rm_158 = mux((cond_155 & cond_1), lit(1, width: 1), mux((cond_165 & cond_1), lit(1, width: 1), _rd_dst_is_rm_157))
    _rd_dst_is_rm_159 = mux((cond_147 & cond_1), lit(1, width: 1), mux((cond_154 & cond_1), lit(1, width: 1), _rd_dst_is_rm_158))
    _rd_dst_is_rm_160 = mux((cond_140 & cond_1), lit(1, width: 1), mux((cond_143 & cond_1), rd_arith_modregrm_to_rm, _rd_dst_is_rm_159))
    _rd_dst_is_rm_161 = mux(((cond_127 & cond_1) & (~cond_2)), lit(1, width: 1), mux((cond_139 & cond_1), lit(1, width: 1), _rd_dst_is_rm_160))
    _rd_dst_is_rm_162 = mux((cond_116 & cond_1), lit(1, width: 1), mux(cond_120, lit(1, width: 1), mux((cond_126 & cond_1), lit(1, width: 1), _rd_dst_is_rm_161)))
    _rd_dst_is_rm_163 = mux((cond_110 & cond_1), lit(1, width: 1), mux((cond_111 & cond_1), lit(1, width: 1), _rd_dst_is_rm_162))
    _rd_dst_is_rm_164 = mux((cond_76 & cond_1), lit(1, width: 1), mux((cond_106 & cond_1), lit(1, width: 1), _rd_dst_is_rm_163))
    _rd_dst_is_rm_165 = mux((cond_44 & cond_1), lit(1, width: 1), mux(((cond_55 & cond_56) & cond_1), lit(1, width: 1), _rd_dst_is_rm_164))
    _rd_dst_is_rm_166 = mux((cond_30 & cond_1), lit(1, width: 1), mux(((cond_40 & cond_1) & (~cond_8)), lit(1, width: 1), _rd_dst_is_rm_165))
    rd_dst_is_rm <= mux((cond_0 & cond_1), lit(1, width: 1), mux((cond_28 & cond_1), lit(1, width: 1), _rd_dst_is_rm_166))
    rd_req_edx <= mux(cond_172, lit(1, width: 1), mux(cond_221, (rd_cmd == lit(93, width: 7)), lit(0, width: 1)))
    rd_src_is_io <= mux(((cond_173 & (~cond_174)) & cond_175), lit(1, width: 1), ((cond_196 & (~cond_197)) & cond_195))
    _rd_src_is_eax_167 = mux(((cond_191 & (~cond_192)) & cond_39), lit(1, width: 1), mux(cond_212, lit(1, width: 1), (cond_213 & (~cond_214))))
    rd_src_is_eax <= mux(cond_163, lit(1, width: 1), _rd_src_is_eax_167)
    address_stack_for_ret_second <= cond_157
    _rd_glob_param_1_set_168 = mux(((cond_178 & cond_3) & (~cond_9)), lit(1, width: 1), mux((cond_203 & (~cond_16)), lit(1, width: 1), (cond_210 & (~cond_16))))
    _rd_glob_param_1_set_169 = mux(((cond_160 & (~cond_9)) & cond_159), lit(1, width: 1), mux(((cond_178 & cond_1) & (~cond_8)), lit(1, width: 1), _rd_glob_param_1_set_168))
    _rd_glob_param_1_set_170 = mux(cond_157, rd_ready, mux(((cond_158 & (~cond_9)) & cond_72), lit(1, width: 1), _rd_glob_param_1_set_169))
    _rd_glob_param_1_set_171 = mux(cond_88, lit(1, width: 1), mux((cond_91 & cond_93), lit(1, width: 1), mux(cond_97, rd_ready, _rd_glob_param_1_set_170)))
    _rd_glob_param_1_set_172 = mux(cond_75, lit(1, width: 1), mux((cond_79 & cond_82), lit(1, width: 1), _rd_glob_param_1_set_171))
    _rd_glob_param_1_set_173 = mux((cond_61 & (~cond_16)), lit(1, width: 1), mux(cond_65, lit(1, width: 1), _rd_glob_param_1_set_172))
    _rd_glob_param_1_set_174 = mux(((((cond_55 & cond_56) & cond_3) & (~cond_9)) & cond_59), lit(1, width: 1), _rd_glob_param_1_set_173)
    _rd_glob_param_1_set_175 = mux(((((cond_55 & cond_56) & cond_3) & (~cond_9)) & cond_58), lit(1, width: 1), _rd_glob_param_1_set_174)
    _rd_glob_param_1_set_176 = mux(((((cond_55 & cond_56) & cond_3) & (~cond_9)) & cond_57), lit(1, width: 1), _rd_glob_param_1_set_175)
    _rd_glob_param_1_set_177 = mux((((cond_55 & cond_56) & cond_1) & cond_58), lit(1, width: 1), mux((((cond_55 & cond_56) & cond_1) & cond_59), lit(1, width: 1), _rd_glob_param_1_set_176))
    _rd_glob_param_1_set_178 = mux((cond_53 & cond_50), lit(1, width: 1), mux((((cond_55 & cond_56) & cond_1) & cond_57), lit(1, width: 1), _rd_glob_param_1_set_177))
    rd_glob_param_1_set <= mux((cond_18 & (~cond_16)), lit(1, width: 1), mux((cond_51 & cond_52), lit(1, width: 1), _rd_glob_param_1_set_178))
    rd_glob_param_4_set <= mux((cond_98 & cond_99), lit(1, width: 1), mux(cond_161, lit(1, width: 1), cond_189))
    _address_stack_pop_next_179 = mux(cond_157, lit(1, width: 1), mux(cond_158, protected_mode, mux(cond_160, protected_mode, cond_161)))
    _address_stack_pop_next_180 = mux(cond_95, lit(1, width: 1), mux(cond_97, lit(1, width: 1), mux(cond_98, lit(1, width: 1), _address_stack_pop_next_179)))
    address_stack_pop_next <= mux(cond_22, lit(1, width: 1), mux(cond_91, lit(1, width: 1), _address_stack_pop_next_180))
    _rd_req_edi_181 = mux(((cond_196 & (~cond_197)) & cond_195), lit(1, width: 1), ((cond_249 & (~cond_38)) & cond_39))
    _rd_req_edi_182 = mux((cond_115 & cond_39), lit(1, width: 1), mux(((cond_191 & (~cond_192)) & cond_39), lit(1, width: 1), _rd_req_edi_181))
    rd_req_edi <= mux((((cond_37 & (~cond_38)) & cond_39) & (~cond_5)), lit(1, width: 1), mux(((cond_114 & (~cond_38)) & cond_39), lit(1, width: 1), _rd_req_edi_182))
    _rd_glob_descriptor_set_183 = mux(((cond_243 & (~cond_16)) & cond_70), lit(1, width: 1), (((cond_243 & (~cond_16)) & (~cond_70)) & cond_244))
    _rd_glob_descriptor_set_184 = mux((cond_211 & cond_20), lit(1, width: 1), mux(((cond_241 & (~cond_16)) & cond_242), lit(1, width: 1), _rd_glob_descriptor_set_183))
    _rd_glob_descriptor_set_185 = mux((cond_204 & cond_17), lit(1, width: 1), mux(((cond_209 & (~cond_16)) & cond_17), lit(1, width: 1), _rd_glob_descriptor_set_184))
    _rd_glob_descriptor_set_186 = mux(((cond_179 & cond_180) & (~cond_9)), lit(1, width: 1), mux(((cond_190 & (~cond_16)) & cond_90), lit(1, width: 1), _rd_glob_descriptor_set_185))
    _rd_glob_descriptor_set_187 = mux((cond_73 & cond_74), lit(1, width: 1), mux(((cond_89 & (~cond_16)) & cond_90), lit(1, width: 1), _rd_glob_descriptor_set_186))
    _rd_glob_descriptor_set_188 = mux((cond_69 & cond_71), lit(1, width: 1), mux((cond_69 & cond_72), lit(1, width: 1), _rd_glob_descriptor_set_187))
    _rd_glob_descriptor_set_189 = mux(cond_66, lit(1, width: 1), mux((cond_69 & cond_70), lit(1, width: 1), _rd_glob_descriptor_set_188))
    _rd_glob_descriptor_set_190 = mux((cond_62 & cond_20), lit(1, width: 1), mux(((cond_63 & (~cond_16)) & cond_17), lit(1, width: 1), _rd_glob_descriptor_set_189))
    _rd_glob_descriptor_set_191 = mux((cond_19 & cond_20), lit(1, width: 1), mux(((cond_21 & (~cond_16)) & cond_17), lit(1, width: 1), _rd_glob_descriptor_set_190))
    rd_glob_descriptor_set <= mux(((cond_15 & (~cond_16)) & cond_17), lit(1, width: 1), _rd_glob_descriptor_set_191)
    _read_system_word_192 = mux((cond_237 & cond_238), (glob_descriptor[43..40].ule(lit(3, width: 4)) | (rd_cmdex > lit(7, width: 4))), lit(0, width: 1))
    _read_system_word_193 = mux(((cond_232 & cond_236) & (~cond_9)), glob_descriptor[43..40].ule(lit(3, width: 4)), _read_system_word_192)
    _read_system_word_194 = mux((cond_187 & (~cond_188)), lit(1, width: 1), mux(cond_189, (~rd_ss_esp_from_tss_386), _read_system_word_193))
    _read_system_word_195 = mux((cond_65 & (~cond_16)), lit(1, width: 1), mux(cond_88, lit(1, width: 1), _read_system_word_194))
    _read_system_word_196 = mux((cond_35 & (~cond_36)), lit(1, width: 1), mux((cond_64 & (~cond_16)), lit(1, width: 1), _read_system_word_195))
    read_system_word <= mux((cond_33 & (~cond_34)), lit(1, width: 1), _read_system_word_196)
    address_enter_last <= cond_130
    rd_dst_is_memory_last <= (cond_115 & cond_39)
    _read_system_descriptor_197 = mux(((cond_241 & (~cond_16)) & cond_242), lit(1, width: 1), (((cond_243 & (~cond_16)) & (~cond_70)) & cond_244))
    _read_system_descriptor_198 = mux(((cond_209 & (~cond_16)) & cond_17), lit(1, width: 1), mux((cond_211 & cond_20), lit(1, width: 1), _read_system_descriptor_197))
    _read_system_descriptor_199 = mux(((cond_190 & (~cond_16)) & cond_90), lit(1, width: 1), mux((cond_204 & cond_17), lit(1, width: 1), _read_system_descriptor_198))
    _read_system_descriptor_200 = mux(((cond_89 & (~cond_16)) & cond_90), lit(1, width: 1), mux(((cond_179 & cond_180) & (~cond_9)), lit(1, width: 1), _read_system_descriptor_199))
    _read_system_descriptor_201 = mux(((cond_63 & (~cond_16)) & cond_17), lit(1, width: 1), mux(((cond_73 & cond_74) & (~cond_16)), lit(1, width: 1), _read_system_descriptor_200))
    _read_system_descriptor_202 = mux(((cond_21 & (~cond_16)) & cond_17), lit(1, width: 1), mux((cond_62 & cond_20), lit(1, width: 1), _read_system_descriptor_201))
    read_system_descriptor <= mux(((cond_15 & (~cond_16)) & cond_17), lit(1, width: 1), mux((cond_19 & cond_20), lit(1, width: 1), _read_system_descriptor_202))
    address_edi <= mux(cond_37, lit(1, width: 1), mux(cond_115, lit(1, width: 1), cond_193))
    _rd_waiting_203 = mux(((cond_258 & cond_3) & cond_9), lit(1, width: 1), (((cond_258 & cond_3) & (~cond_9)) & cond_5))
    _rd_waiting_204 = mux((cond_257 & cond_68), lit(1, width: 1), mux(((cond_258 & cond_1) & cond_8), lit(1, width: 1), _rd_waiting_203))
    _rd_waiting_205 = mux((cond_256 & cond_9), lit(1, width: 1), mux(((cond_256 & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_204))
    _rd_waiting_206 = mux((cond_254 & cond_16), lit(1, width: 1), mux((cond_255 & cond_16), lit(1, width: 1), _rd_waiting_205))
    _rd_waiting_207 = mux((cond_251 & cond_104), lit(1, width: 1), mux(((cond_251 & (~cond_104)) & cond_5), lit(1, width: 1), _rd_waiting_206))
    _rd_waiting_208 = mux(((cond_250 & cond_3) & cond_9), lit(1, width: 1), mux((((cond_250 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_207))
    _rd_waiting_209 = mux((((cond_249 & (~cond_38)) & cond_39) & cond_5), lit(1, width: 1), mux(((cond_250 & cond_1) & cond_8), lit(1, width: 1), _rd_waiting_208))
    _rd_waiting_210 = mux((cond_246 & cond_29), lit(1, width: 1), mux((cond_249 & cond_38), lit(1, width: 1), _rd_waiting_209))
    _rd_waiting_211 = mux(((((cond_243 & (~cond_16)) & (~cond_70)) & cond_244) & cond_5), lit(1, width: 1), mux((cond_245 & cond_32), lit(1, width: 1), _rd_waiting_210))
    _rd_waiting_212 = mux((((cond_241 & (~cond_16)) & cond_242) & cond_5), lit(1, width: 1), mux((cond_243 & cond_16), lit(1, width: 1), _rd_waiting_211))
    _rd_waiting_213 = mux((((cond_239 & (~cond_16)) & cond_240) & cond_5), lit(1, width: 1), mux((cond_241 & cond_16), lit(1, width: 1), _rd_waiting_212))
    _rd_waiting_214 = mux(((cond_237 & cond_238) & cond_5), lit(1, width: 1), mux((cond_239 & cond_16), lit(1, width: 1), _rd_waiting_213))
    _rd_waiting_215 = mux(((cond_232 & cond_236) & cond_9), lit(1, width: 1), mux((((cond_232 & cond_236) & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_214))
    _rd_waiting_216 = mux(((((cond_227 & (~cond_16)) & cond_228) & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_229 & cond_9), lit(1, width: 1), _rd_waiting_215))
    _rd_waiting_217 = mux((cond_227 & cond_16), lit(1, width: 1), mux((((cond_227 & (~cond_16)) & cond_228) & cond_9), lit(1, width: 1), _rd_waiting_216))
    _rd_waiting_218 = mux((cond_225 & cond_9), lit(1, width: 1), mux(((cond_225 & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_217))
    _rd_waiting_219 = mux((cond_224 & cond_9), lit(1, width: 1), mux(((cond_224 & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_218))
    _rd_waiting_220 = mux((cond_222 & cond_9), lit(1, width: 1), mux(((cond_222 & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_219))
    _rd_waiting_221 = mux(((cond_219 & cond_3) & cond_218), lit(1, width: 1), mux((((cond_219 & cond_3) & (~cond_218)) & cond_29), lit(1, width: 1), _rd_waiting_220))
    _rd_waiting_222 = mux((((cond_217 & cond_3) & (~cond_218)) & cond_29), lit(1, width: 1), mux(((cond_219 & cond_1) & cond_218), lit(1, width: 1), _rd_waiting_221))
    _rd_waiting_223 = mux(((cond_217 & cond_1) & cond_218), lit(1, width: 1), mux(((cond_217 & cond_3) & cond_218), lit(1, width: 1), _rd_waiting_222))
    _rd_waiting_224 = mux(((cond_216 & cond_3) & cond_9), lit(1, width: 1), mux((((cond_216 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_223))
    _rd_waiting_225 = mux(((cond_213 & (~cond_214)) & cond_215), lit(1, width: 1), mux(((cond_216 & cond_1) & cond_8), lit(1, width: 1), _rd_waiting_224))
    _rd_waiting_226 = mux(((cond_213 & cond_214) & cond_9), lit(1, width: 1), mux((((cond_213 & cond_214) & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_225))
    _rd_waiting_227 = mux(((cond_211 & cond_20) & cond_5), lit(1, width: 1), mux((cond_212 & cond_68), lit(1, width: 1), _rd_waiting_226))
    _rd_waiting_228 = mux((((cond_209 & (~cond_16)) & cond_17) & cond_5), lit(1, width: 1), mux((cond_210 & cond_16), lit(1, width: 1), _rd_waiting_227))
    _rd_waiting_229 = mux(((cond_206 & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_209 & cond_16), lit(1, width: 1), _rd_waiting_228))
    _rd_waiting_230 = mux((((cond_205 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_206 & cond_9), lit(1, width: 1), _rd_waiting_229))
    _rd_waiting_231 = mux(((cond_205 & cond_1) & cond_8), lit(1, width: 1), mux(((cond_205 & cond_3) & cond_9), lit(1, width: 1), _rd_waiting_230))
    _rd_waiting_232 = mux((cond_203 & cond_16), lit(1, width: 1), mux(((cond_204 & cond_17) & cond_5), lit(1, width: 1), _rd_waiting_231))
    _rd_waiting_233 = mux((cond_198 & cond_38), lit(1, width: 1), mux((((cond_198 & (~cond_38)) & cond_199) & cond_5), lit(1, width: 1), _rd_waiting_232))
    _rd_waiting_234 = mux((cond_196 & cond_197), lit(1, width: 1), mux((((cond_196 & (~cond_197)) & cond_195) & cond_176), lit(1, width: 1), _rd_waiting_233))
    _rd_waiting_235 = mux((cond_193 & cond_194), lit(1, width: 1), mux((((cond_193 & (~cond_194)) & cond_195) & cond_5), lit(1, width: 1), _rd_waiting_234))
    _rd_waiting_236 = mux((((cond_190 & (~cond_16)) & cond_90) & cond_5), lit(1, width: 1), mux((cond_191 & cond_192), lit(1, width: 1), _rd_waiting_235))
    _rd_waiting_237 = mux((cond_189 & cond_5), lit(1, width: 1), mux((cond_190 & cond_16), lit(1, width: 1), _rd_waiting_236))
    _rd_waiting_238 = mux((cond_187 & cond_188), lit(1, width: 1), mux(((cond_187 & (~cond_188)) & cond_5), lit(1, width: 1), _rd_waiting_237))
    _rd_waiting_239 = mux((cond_181 & cond_183), lit(1, width: 1), mux((cond_185 & cond_183), lit(1, width: 1), _rd_waiting_238))
    _rd_waiting_240 = mux(((cond_179 & cond_180) & cond_9), lit(1, width: 1), mux((((cond_179 & cond_180) & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_239))
    _rd_waiting_241 = mux(((cond_178 & cond_3) & cond_9), lit(1, width: 1), mux((((cond_178 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_240))
    _rd_waiting_242 = mux((((cond_177 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), mux(((cond_178 & cond_1) & cond_8), lit(1, width: 1), _rd_waiting_241))
    _rd_waiting_243 = mux(((cond_177 & cond_1) & cond_8), lit(1, width: 1), mux(((cond_177 & cond_3) & cond_9), lit(1, width: 1), _rd_waiting_242))
    _rd_waiting_244 = mux((cond_173 & cond_174), lit(1, width: 1), mux((((cond_173 & (~cond_174)) & cond_175) & cond_176), lit(1, width: 1), _rd_waiting_243))
    _rd_waiting_245 = mux((cond_170 & cond_171), lit(1, width: 1), mux((cond_172 & cond_68), lit(1, width: 1), _rd_waiting_244))
    _rd_waiting_246 = mux(((cond_169 & cond_3) & cond_9), lit(1, width: 1), mux((((cond_169 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_245))
    _rd_waiting_247 = mux((cond_168 & cond_42), lit(1, width: 1), mux(((cond_169 & cond_1) & cond_8), lit(1, width: 1), _rd_waiting_246))
    _rd_waiting_248 = mux(((cond_165 & cond_3) & cond_4), lit(1, width: 1), mux((((cond_165 & cond_3) & (~cond_4)) & cond_5), lit(1, width: 1), _rd_waiting_247))
    _rd_waiting_249 = mux((cond_163 & cond_164), lit(1, width: 1), mux(((cond_165 & cond_1) & cond_2), lit(1, width: 1), _rd_waiting_248))
    _rd_waiting_250 = mux((cond_162 & cond_38), lit(1, width: 1), mux((((cond_162 & (~cond_38)) & cond_39) & cond_5), lit(1, width: 1), _rd_waiting_249))
    _rd_waiting_251 = mux(((cond_160 & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_161 & cond_5), lit(1, width: 1), _rd_waiting_250))
    _rd_waiting_252 = mux(((cond_158 & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_160 & cond_9), lit(1, width: 1), _rd_waiting_251))
    _rd_waiting_253 = mux((cond_157 & cond_5), lit(1, width: 1), mux((cond_158 & cond_9), lit(1, width: 1), _rd_waiting_252))
    _rd_waiting_254 = mux((((cond_155 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_156 & cond_68), lit(1, width: 1), _rd_waiting_253))
    _rd_waiting_255 = mux(((cond_155 & cond_1) & cond_8), lit(1, width: 1), mux(((cond_155 & cond_3) & cond_9), lit(1, width: 1), _rd_waiting_254))
    _rd_waiting_256 = mux(((cond_154 & cond_3) & cond_46), lit(1, width: 1), mux((((cond_154 & cond_3) & (~cond_46)) & cond_5), lit(1, width: 1), _rd_waiting_255))
    _rd_waiting_257 = mux((((cond_150 & cond_3) & (~cond_152)) & cond_5), lit(1, width: 1), mux(((cond_154 & cond_1) & cond_2), lit(1, width: 1), _rd_waiting_256))
    _rd_waiting_258 = mux(((cond_150 & cond_1) & cond_151), lit(1, width: 1), mux(((cond_150 & cond_3) & cond_152), lit(1, width: 1), _rd_waiting_257))
    _rd_waiting_259 = mux((((cond_147 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_149 & cond_68), lit(1, width: 1), _rd_waiting_258))
    _rd_waiting_260 = mux(((cond_147 & cond_1) & cond_8), lit(1, width: 1), mux(((cond_147 & cond_3) & cond_9), lit(1, width: 1), _rd_waiting_259))
    _rd_waiting_261 = mux(((cond_143 & cond_3) & cond_46), lit(1, width: 1), mux((((cond_143 & cond_3) & (~cond_46)) & cond_5), lit(1, width: 1), _rd_waiting_260))
    _rd_waiting_262 = mux((((cond_140 & cond_3) & (~cond_142)) & cond_5), lit(1, width: 1), mux(((cond_143 & cond_1) & cond_2), lit(1, width: 1), _rd_waiting_261))
    _rd_waiting_263 = mux(((cond_140 & cond_1) & cond_141), lit(1, width: 1), mux(((cond_140 & cond_3) & cond_142), lit(1, width: 1), _rd_waiting_262))
    _rd_waiting_264 = mux(((cond_139 & cond_3) & cond_46), lit(1, width: 1), mux((((cond_139 & cond_3) & (~cond_46)) & cond_5), lit(1, width: 1), _rd_waiting_263))
    _rd_waiting_265 = mux(((cond_138 & (~cond_9)) & cond_5), lit(1, width: 1), mux(((cond_139 & cond_1) & cond_45), lit(1, width: 1), _rd_waiting_264))
    _rd_waiting_266 = mux((((cond_135 & cond_3) & (~cond_137)) & cond_5), lit(1, width: 1), mux((cond_138 & cond_9), lit(1, width: 1), _rd_waiting_265))
    _rd_waiting_267 = mux(((cond_135 & cond_1) & cond_136), lit(1, width: 1), mux(((cond_135 & cond_3) & cond_137), lit(1, width: 1), _rd_waiting_266))
    _rd_waiting_268 = mux(((cond_133 & cond_3) & cond_9), lit(1, width: 1), mux((((cond_133 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_267))
    _rd_waiting_269 = mux((cond_132 & cond_5), lit(1, width: 1), mux(((cond_133 & cond_1) & cond_8), lit(1, width: 1), _rd_waiting_268))
    _rd_waiting_270 = mux((cond_128 & cond_129), lit(1, width: 1), mux((cond_130 & cond_5), lit(1, width: 1), _rd_waiting_269))
    _rd_waiting_271 = mux(((cond_127 & cond_3) & cond_4), lit(1, width: 1), mux((((cond_127 & cond_3) & (~cond_4)) & cond_5), lit(1, width: 1), _rd_waiting_270))
    _rd_waiting_272 = mux(((cond_126 & cond_3) & cond_29), lit(1, width: 1), mux(((cond_127 & cond_1) & cond_2), lit(1, width: 1), _rd_waiting_271))
    _rd_waiting_273 = mux((((cond_121 & cond_118) & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_124 & cond_125), lit(1, width: 1), _rd_waiting_272))
    _rd_waiting_274 = mux((cond_119 & cond_8), lit(1, width: 1), mux(((cond_121 & cond_118) & cond_9), lit(1, width: 1), _rd_waiting_273))
    _rd_waiting_275 = mux(((((cond_117 & cond_118) & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_274)
    _rd_waiting_276 = mux((((cond_117 & cond_118) & cond_1) & cond_8), lit(1, width: 1), mux((((cond_117 & cond_118) & cond_3) & cond_9), lit(1, width: 1), _rd_waiting_275))
    _rd_waiting_277 = mux(((cond_115 & cond_39) & cond_5), lit(1, width: 1), mux(((cond_116 & cond_3) & cond_29), lit(1, width: 1), _rd_waiting_276))
    _rd_waiting_278 = mux((cond_114 & cond_38), lit(1, width: 1), mux((((cond_114 & (~cond_38)) & cond_39) & cond_5), lit(1, width: 1), _rd_waiting_277))
    _rd_waiting_279 = mux(((cond_111 & cond_3) & cond_113), lit(1, width: 1), mux((((cond_111 & cond_3) & (~cond_113)) & cond_5), lit(1, width: 1), _rd_waiting_278))
    _rd_waiting_280 = mux((((cond_110 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), mux(((cond_111 & cond_1) & cond_112), lit(1, width: 1), _rd_waiting_279))
    _rd_waiting_281 = mux(((cond_110 & cond_1) & cond_8), lit(1, width: 1), mux(((cond_110 & cond_3) & cond_9), lit(1, width: 1), _rd_waiting_280))
    _rd_waiting_282 = mux(((cond_107 & cond_3) & cond_109), lit(1, width: 1), mux((((cond_107 & cond_3) & (~cond_109)) & cond_5), lit(1, width: 1), _rd_waiting_281))
    _rd_waiting_283 = mux(((cond_106 & cond_3) & cond_29), lit(1, width: 1), mux(((cond_107 & cond_1) & cond_108), lit(1, width: 1), _rd_waiting_282))
    _rd_waiting_284 = mux((cond_105 & cond_104), lit(1, width: 1), mux(((cond_105 & (~cond_104)) & cond_5), lit(1, width: 1), _rd_waiting_283))
    _rd_waiting_285 = mux((cond_103 & cond_104), lit(1, width: 1), mux(((cond_103 & (~cond_104)) & cond_5), lit(1, width: 1), _rd_waiting_284))
    _rd_waiting_286 = mux((cond_98 & cond_5), lit(1, width: 1), mux((cond_102 & cond_16), lit(1, width: 1), _rd_waiting_285))
    _rd_waiting_287 = mux((cond_95 & cond_5), lit(1, width: 1), mux((cond_97 & cond_5), lit(1, width: 1), _rd_waiting_286))
    _rd_waiting_288 = mux((((cond_89 & (~cond_16)) & cond_90) & cond_5), lit(1, width: 1), mux((cond_91 & cond_5), lit(1, width: 1), _rd_waiting_287))
    _rd_waiting_289 = mux((cond_88 & cond_5), lit(1, width: 1), mux((cond_89 & cond_16), lit(1, width: 1), _rd_waiting_288))
    _rd_waiting_290 = mux((((cond_79 & (~cond_84)) & cond_85) & cond_5), lit(1, width: 1), mux((cond_86 & cond_87), lit(1, width: 1), _rd_waiting_289))
    _rd_waiting_291 = mux((((cond_76 & cond_3) & (~cond_78)) & cond_5), lit(1, width: 1), mux((cond_79 & cond_84), lit(1, width: 1), _rd_waiting_290))
    _rd_waiting_292 = mux(((cond_76 & cond_1) & cond_77), lit(1, width: 1), mux(((cond_76 & cond_3) & cond_78), lit(1, width: 1), _rd_waiting_291))
    _rd_waiting_293 = mux((cond_75 & cond_9), lit(1, width: 1), mux(((cond_75 & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_292))
    _rd_waiting_294 = mux(((cond_73 & cond_74) & cond_16), lit(1, width: 1), mux((((cond_73 & cond_74) & (~cond_16)) & cond_5), lit(1, width: 1), _rd_waiting_293))
    _rd_waiting_295 = mux(((cond_66 & (~cond_16)) & cond_5), lit(1, width: 1), mux((cond_67 & cond_68), lit(1, width: 1), _rd_waiting_294))
    _rd_waiting_296 = mux(((cond_65 & (~cond_16)) & cond_5), lit(1, width: 1), mux((cond_66 & cond_16), lit(1, width: 1), _rd_waiting_295))
    _rd_waiting_297 = mux(((cond_64 & (~cond_16)) & cond_5), lit(1, width: 1), mux((cond_65 & cond_16), lit(1, width: 1), _rd_waiting_296))
    _rd_waiting_298 = mux((((cond_63 & (~cond_16)) & cond_17) & cond_5), lit(1, width: 1), mux((cond_64 & cond_16), lit(1, width: 1), _rd_waiting_297))
    _rd_waiting_299 = mux(((cond_62 & cond_20) & cond_5), lit(1, width: 1), mux((cond_63 & cond_16), lit(1, width: 1), _rd_waiting_298))
    _rd_waiting_300 = mux(((((cond_55 & cond_56) & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_61 & cond_16), lit(1, width: 1), _rd_waiting_299))
    _rd_waiting_301 = mux((((cond_55 & cond_56) & cond_1) & cond_8), lit(1, width: 1), mux((((cond_55 & cond_56) & cond_3) & cond_9), lit(1, width: 1), _rd_waiting_300))
    _rd_waiting_302 = mux(((cond_51 & cond_52) & cond_5), lit(1, width: 1), mux((cond_53 & cond_5), lit(1, width: 1), _rd_waiting_301))
    _rd_waiting_303 = mux((cond_48 & cond_49), lit(1, width: 1), mux((((cond_48 & (~cond_49)) & cond_50) & cond_5), lit(1, width: 1), _rd_waiting_302))
    _rd_waiting_304 = mux((((cond_44 & cond_3) & (~cond_46)) & cond_5), lit(1, width: 1), mux((cond_47 & cond_42), lit(1, width: 1), _rd_waiting_303))
    _rd_waiting_305 = mux(((cond_44 & cond_1) & cond_45), lit(1, width: 1), mux(((cond_44 & cond_3) & cond_46), lit(1, width: 1), _rd_waiting_304))
    _rd_waiting_306 = mux((cond_43 & cond_9), lit(1, width: 1), mux(((cond_43 & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_305))
    _rd_waiting_307 = mux((((cond_40 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_41 & cond_42), lit(1, width: 1), _rd_waiting_306))
    _rd_waiting_308 = mux(((cond_40 & cond_1) & cond_8), lit(1, width: 1), mux(((cond_40 & cond_3) & cond_9), lit(1, width: 1), _rd_waiting_307))
    _rd_waiting_309 = mux((cond_37 & cond_38), lit(1, width: 1), mux((((cond_37 & (~cond_38)) & cond_39) & cond_5), lit(1, width: 1), _rd_waiting_308))
    _rd_waiting_310 = mux((cond_35 & cond_36), lit(1, width: 1), mux(((cond_35 & (~cond_36)) & cond_5), lit(1, width: 1), _rd_waiting_309))
    _rd_waiting_311 = mux((cond_33 & cond_34), lit(1, width: 1), mux(((cond_33 & (~cond_34)) & cond_5), lit(1, width: 1), _rd_waiting_310))
    _rd_waiting_312 = mux((((cond_30 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), mux((cond_31 & cond_32), lit(1, width: 1), _rd_waiting_311))
    _rd_waiting_313 = mux(((cond_30 & cond_1) & cond_8), lit(1, width: 1), mux(((cond_30 & cond_3) & cond_9), lit(1, width: 1), _rd_waiting_312))
    _rd_waiting_314 = mux(((cond_28 & cond_3) & cond_9), lit(1, width: 1), mux((((cond_28 & cond_3) & (~cond_9)) & cond_29), lit(1, width: 1), _rd_waiting_313))
    _rd_waiting_315 = mux((cond_22 & cond_16), lit(1, width: 1), mux(((cond_22 & (~cond_16)) & cond_5), lit(1, width: 1), _rd_waiting_314))
    _rd_waiting_316 = mux((cond_21 & cond_16), lit(1, width: 1), mux((((cond_21 & (~cond_16)) & cond_17) & cond_5), lit(1, width: 1), _rd_waiting_315))
    _rd_waiting_317 = mux((cond_18 & cond_16), lit(1, width: 1), mux(((cond_19 & cond_20) & cond_5), lit(1, width: 1), _rd_waiting_316))
    _rd_waiting_318 = mux((cond_15 & cond_16), lit(1, width: 1), mux((((cond_15 & (~cond_16)) & cond_17) & cond_5), lit(1, width: 1), _rd_waiting_317))
    _rd_waiting_319 = mux((cond_11 & cond_9), lit(1, width: 1), mux(((cond_11 & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_318))
    _rd_waiting_320 = mux(((cond_7 & cond_3) & cond_9), lit(1, width: 1), mux((((cond_7 & cond_3) & (~cond_9)) & cond_5), lit(1, width: 1), _rd_waiting_319))
    _rd_waiting_321 = mux((((cond_0 & cond_3) & (~cond_4)) & cond_5), lit(1, width: 1), mux(((cond_7 & cond_1) & cond_8), lit(1, width: 1), _rd_waiting_320))
    rd_waiting <= mux(((cond_0 & cond_1) & cond_2), lit(1, width: 1), mux(((cond_0 & cond_3) & cond_4), lit(1, width: 1), _rd_waiting_321))
    _address_ea_buffer_322 = mux((cond_206 & cond_207), lit(1, width: 1), mux(cond_225, lit(1, width: 1), (cond_246 & cond_248)))
    _address_ea_buffer_323 = mux((cond_53 & cond_50), lit(1, width: 1), mux((cond_121 & cond_123), lit(1, width: 1), _address_ea_buffer_322))
    address_ea_buffer <= mux((cond_11 & cond_12), lit(1, width: 1), mux(cond_51, lit(1, width: 1), _address_ea_buffer_323))
    address_stack_for_iret_to_v86 <= (cond_95 & cond_96)
    address_stack_for_iret_second <= cond_97
    address_stack_for_iret_first <= (cond_91 & cond_92)
    rd_req_ecx <= mux(cond_153, lit(1, width: 1), cond_172)
    read_rmw_system_dword <= mux((((cond_227 & (~cond_16)) & cond_228) & (~cond_9)), lit(1, width: 1), ((cond_239 & (~cond_16)) & cond_240))
    rd_src_is_imm_se <= cond_201
    _rd_glob_param_2_value_324 = mux((glob_descriptor[43..40] == lit(12, width: 4)), cat(glob_descriptor[63..48], glob_descriptor[15..0]), cat(lit(0, width: 16), glob_descriptor[15..0]))
    _rd_glob_param_2_value_325 = cat(
      lit(0, width: 29), glob_param_1[2], rd_descriptor_not_in_limits,
      (glob_param_1[15..2] == lit(0, width: 14))
    )
    _rd_glob_param_2_value_326 = mux((((cond_243 & (~cond_16)) & (~cond_70)) & (~cond_244)), cat(lit(0, width: 30), rd_descriptor_not_in_limits, (glob_param_1[15..2] == lit(0, width: 14))), lit(0, width: 32))
    _rd_glob_param_2_value_327 = mux((((cond_243 & (~cond_16)) & (~cond_70)) & cond_244), lit(0, width: 32), _rd_glob_param_2_value_326)
    _rd_glob_param_2_value_328 = mux(((cond_241 & (~cond_16)) & (~cond_242)), _rd_glob_param_2_value_325, mux(((cond_243 & (~cond_16)) & cond_70), lit(0, width: 32), _rd_glob_param_2_value_327))
    _rd_glob_param_2_value_329 = mux(((cond_227 & (~cond_16)) & cond_228), read_4, mux(((cond_241 & (~cond_16)) & cond_242), lit(0, width: 32), _rd_glob_param_2_value_328))
    _rd_glob_param_2_value_330 = mux((cond_179 & (~cond_180)), cat(lit(0, width: 30), rd_descriptor_not_in_limits, (glob_param_1[15..2] == lit(0, width: 14))), mux((cond_203 & (~cond_16)), _rd_glob_param_2_value_324, _rd_glob_param_2_value_329))
    _rd_glob_param_2_value_331 = mux(((cond_160 & (~cond_9)) & cond_72), mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), mux(((cond_179 & cond_180) & (~cond_9)), lit(0, width: 32), _rd_glob_param_2_value_330))
    _rd_glob_param_2_value_332 = mux(((cond_158 & (~cond_9)) & cond_159), mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), _rd_glob_param_2_value_331)
    _rd_glob_param_2_value_333 = mux((cond_98 & cond_101), mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), _rd_glob_param_2_value_332)
    _rd_glob_param_2_value_334 = mux((cond_91 & cond_94), mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), _rd_glob_param_2_value_333)
    _rd_glob_param_2_value_335 = mux(((cond_89 & (~cond_16)) & (~cond_90)), cat(lit(0, width: 30), rd_descriptor_not_in_limits, (glob_param_1[15..2] == lit(0, width: 14))), _rd_glob_param_2_value_334)
    _rd_glob_param_2_value_336 = mux((cond_79 & cond_81), mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), mux(((cond_89 & (~cond_16)) & cond_90), lit(0, width: 32), _rd_glob_param_2_value_335))
    _rd_glob_param_2_value_337 = mux((cond_53 & (~cond_50)), read_4, mux(cond_64, cat(lit(0, width: 16), read_4[15..0]), _rd_glob_param_2_value_336))
    rd_glob_param_2_value <= mux(cond_43, mux(rd_operand_16bit, cat(lit(0, width: 16), read_4[15..0]), read_4), mux(((cond_48 & (~cond_49)) & cond_50), read_4, _rd_glob_param_2_value_337))
    address_stack_pop_esp_prev <= cond_157
    _read_length_word_338 = mux((cond_206 & cond_207), lit(1, width: 1), mux((cond_246 & cond_247), lit(1, width: 1), (cond_250 & cond_3)))
    _read_length_word_339 = mux((cond_178 & cond_3), lit(1, width: 1), mux((cond_179 & cond_180), lit(1, width: 1), _read_length_word_338))
    _read_length_word_340 = mux((cond_121 & cond_122), lit(1, width: 1), mux(cond_157, lit(1, width: 1), _read_length_word_339))
    _read_length_word_341 = mux(cond_97, lit(1, width: 1), mux((((cond_117 & cond_118) & cond_3) & (~cond_9)), lit(1, width: 1), _read_length_word_340))
    _read_length_word_342 = mux(((cond_55 & cond_56) & cond_3), lit(1, width: 1), mux(cond_75, lit(1, width: 1), _read_length_word_341))
    _read_length_word_343 = mux((cond_44 & cond_3), lit(1, width: 1), mux((cond_51 & cond_52), lit(1, width: 1), _read_length_word_342))
    read_length_word <= mux((cond_11 & cond_12), lit(1, width: 1), mux((cond_22 & cond_23), lit(1, width: 1), _read_length_word_343))
    address_xlat_transform <= cond_256
    address_enter <= cond_132
    _rd_src_is_rm_344 = mux((cond_250 & cond_1), lit(1, width: 1), mux(cond_255, lit(1, width: 1), (cond_258 & cond_1)))
    _rd_src_is_rm_345 = mux((cond_205 & cond_1), lit(1, width: 1), mux((cond_216 & cond_1), lit(1, width: 1), _rd_src_is_rm_344))
    _rd_src_is_rm_346 = mux((cond_150 & cond_1), lit(1, width: 1), mux((cond_169 & cond_1), lit(1, width: 1), _rd_src_is_rm_345))
    _rd_src_is_rm_347 = mux((cond_135 & cond_1), lit(1, width: 1), mux((cond_143 & cond_1), rd_arith_modregrm_to_reg, _rd_src_is_rm_346))
    _rd_src_is_rm_348 = mux(((cond_117 & cond_118) & cond_1), lit(1, width: 1), mux(cond_119, lit(1, width: 1), mux((cond_133 & cond_1), lit(1, width: 1), _rd_src_is_rm_347)))
    _rd_src_is_rm_349 = mux((cond_30 & cond_1), lit(1, width: 1), mux((cond_107 & cond_1), lit(1, width: 1), _rd_src_is_rm_348))
    rd_src_is_rm <= mux((cond_7 & cond_1), lit(1, width: 1), _rd_src_is_rm_349)
    _rd_system_linear_350 = ((tr_base + cat(lit(0, width: 16), rd_memory_last[15..0])).resize(32) + cat(lit(0, width: 16), lit(0, width: 3), glob_param_1[15..3])).resize(32)
    _rd_system_linear_351 = ((gdtr_base + cat(lit(0, width: 16), tr[15..3], lit(0, width: 3))).resize(32) + lit(4, width: 32)).resize(32)
    _rd_system_linear_352 = ((gdtr_base + cat(lit(0, width: 16), glob_param_1[15..3], lit(0, width: 3))).resize(32) + lit(4, width: 32)).resize(32)
    _rd_system_linear_353 = mux(cond_237, rd_task_switch_linear_next, mux(cond_239, _rd_system_linear_352, lit(0, width: 32)))
    _rd_system_linear_354 = mux((cond_232 & cond_234), (glob_desc_base + lit(28, width: 32)).resize(32), mux((cond_232 & cond_235), rd_task_switch_linear_next, _rd_system_linear_353))
    _rd_system_linear_355 = mux((cond_232 & cond_233), (glob_desc_base + lit(12, width: 32)).resize(32), _rd_system_linear_354)
    _rd_system_linear_356 = mux(cond_189, (tr_base + rd_offset_for_esp_from_tss).resize(32), mux(cond_227, _rd_system_linear_351, _rd_system_linear_355))
    _rd_system_linear_357 = mux(cond_88, tr_base, mux(cond_187, (tr_base + rd_offset_for_ss_from_tss).resize(32), _rd_system_linear_356))
    _rd_system_linear_358 = mux(cond_66, (idtr_base + cat(lit(0, width: 21), exc_vector, lit(0, width: 3))).resize(32), _rd_system_linear_357)
    _rd_system_linear_359 = mux(cond_65, (idtr_base + cat(lit(0, width: 22), exc_vector, lit(2, width: 2))).resize(32), _rd_system_linear_358)
    _rd_system_linear_360 = mux(cond_64, (idtr_base + cat(lit(0, width: 22), exc_vector, lit(0, width: 2))).resize(32), _rd_system_linear_359)
    rd_system_linear <= mux(cond_33, (tr_base + lit(102, width: 32)).resize(32), mux(cond_35, _rd_system_linear_350, _rd_system_linear_360))
    _rd_glob_param_1_value_361 = cat(
      lit(0, width: 13), (rd_decoder[4] & rd_decoder[2]),
      ((rd_decoder[6] & rd_decoder[0]) | rd_decoder[1]), rd_decoder[0], read_4[15..0]
    )
    _rd_glob_param_1_value_362 = mux((cond_210 & (~cond_16)), cat(lit(0, width: 16), glob_descriptor[31..16]), lit(0, width: 32))
    _rd_glob_param_1_value_363 = mux((cond_203 & (~cond_16)), cat(lit(0, width: 13), lit(1, width: 3), glob_descriptor[31..16]), _rd_glob_param_1_value_362)
    _rd_glob_param_1_value_364 = mux(((cond_178 & cond_3) & (~cond_9)), cat(lit(0, width: 16), read_4[15..0]), _rd_glob_param_1_value_363)
    _rd_glob_param_1_value_365 = mux(((cond_178 & cond_1) & (~cond_8)), cat(lit(0, width: 16), dst_wire[15..0]), _rd_glob_param_1_value_364)
    _rd_glob_param_1_value_366 = mux(((cond_160 & (~cond_9)) & cond_159), cat(lit(1, width: 13), lit(1, width: 3), read_4[15..0]), _rd_glob_param_1_value_365)
    _rd_glob_param_1_value_367 = mux(((cond_158 & (~cond_9)) & cond_72), cat(lit(1, width: 13), lit(1, width: 3), read_4[15..0]), _rd_glob_param_1_value_366)
    _rd_glob_param_1_value_368 = mux(cond_157, cat(lit(3, width: 13), lit(2, width: 3), read_4[15..0]), _rd_glob_param_1_value_367)
    _rd_glob_param_1_value_369 = mux(cond_97, cat(lit(7, width: 13), lit(2, width: 3), read_4[15..0]), _rd_glob_param_1_value_368)
    _rd_glob_param_1_value_370 = mux((cond_91 & cond_93), cat(lit(1, width: 13), lit(1, width: 3), read_4[15..0]), _rd_glob_param_1_value_369)
    _rd_glob_param_1_value_371 = mux(cond_88, cat(lit(0, width: 14), lit(0, width: 2), read_4[15..0]), _rd_glob_param_1_value_370)
    _rd_glob_param_1_value_372 = mux((cond_79 & cond_82), cat(lit(0, width: 13), lit(1, width: 3), read_4[15..0]), _rd_glob_param_1_value_371)
    _rd_glob_param_1_value_373 = mux(cond_75, cat(lit(0, width: 13), rd_decoder[5..3], read_4[15..0]), _rd_glob_param_1_value_372)
    _rd_glob_param_1_value_374 = mux(cond_65, cat(lit(0, width: 13), lit(1, width: 3), read_4[15..0]), _rd_glob_param_1_value_373)
    _rd_glob_param_1_value_375 = mux((cond_61 & (~cond_16)), cat(lit(0, width: 16), glob_descriptor[31..16]), _rd_glob_param_1_value_374)
    _rd_glob_param_1_value_376 = mux(((((cond_55 & cond_56) & cond_3) & (~cond_9)) & cond_59), cat(lit(0, width: 13), lit(7, width: 3), read_4[15..0]), _rd_glob_param_1_value_375)
    _rd_glob_param_1_value_377 = mux(((((cond_55 & cond_56) & cond_3) & (~cond_9)) & cond_58), cat(lit(0, width: 13), lit(6, width: 3), read_4[15..0]), _rd_glob_param_1_value_376)
    _rd_glob_param_1_value_378 = mux(((((cond_55 & cond_56) & cond_3) & (~cond_9)) & cond_57), cat(lit(0, width: 13), rd_decoder[13..11], read_4[15..0]), _rd_glob_param_1_value_377)
    _rd_glob_param_1_value_379 = mux((((cond_55 & cond_56) & cond_1) & cond_59), cat(lit(0, width: 13), lit(7, width: 3), dst_wire[15..0]), _rd_glob_param_1_value_378)
    _rd_glob_param_1_value_380 = mux((((cond_55 & cond_56) & cond_1) & cond_58), cat(lit(0, width: 13), lit(6, width: 3), dst_wire[15..0]), _rd_glob_param_1_value_379)
    _rd_glob_param_1_value_381 = mux((((cond_55 & cond_56) & cond_1) & cond_57), cat(lit(0, width: 13), rd_decoder[13..11], dst_wire[15..0]), _rd_glob_param_1_value_380)
    _rd_glob_param_1_value_382 = mux((cond_51 & cond_52), _rd_glob_param_1_value_361, mux((cond_53 & cond_50), _rd_glob_param_1_value_361, _rd_glob_param_1_value_381))
    rd_glob_param_1_value <= mux((cond_18 & (~cond_16)), cat(lit(0, width: 16), glob_descriptor[31..16]), _rd_glob_param_1_value_382)
    rd_glob_descriptor_2_value <= mux(cond_97, glob_descriptor, mux(cond_157, glob_descriptor, lit(0, width: 64)))
    rd_dst_is_modregrm_imm_se <= (cond_133 & cond_134)
    _rd_dst_is_reg_383 = mux(cond_225, lit(1, width: 1), mux(cond_245, lit(1, width: 1), mux(cond_250, lit(1, width: 1), cond_258)))
    _rd_dst_is_reg_384 = mux(((cond_185 & (~cond_183)) & cond_186), lit(1, width: 1), mux(cond_216, lit(1, width: 1), _rd_dst_is_reg_383))
    _rd_dst_is_reg_385 = mux(cond_166, lit(1, width: 1), mux(((cond_181 & (~cond_183)) & cond_184), lit(1, width: 1), _rd_dst_is_reg_384))
    _rd_dst_is_reg_386 = mux(cond_133, lit(1, width: 1), mux(cond_135, rd_decoder[3], mux(cond_143, rd_arith_modregrm_to_reg, _rd_dst_is_reg_385)))
    rd_dst_is_reg <= mux(cond_6, lit(1, width: 1), mux(cond_54, lit(1, width: 1), _rd_dst_is_reg_386))
    rd_src_is_implicit_reg <= cond_168
    address_enter_init <= cond_128
    _rd_dst_is_memory_387 = mux((cond_213 & (~cond_214)), lit(1, width: 1), mux((cond_217 & cond_3), lit(1, width: 1), (cond_219 & cond_3)))
    _rd_dst_is_memory_388 = mux((cond_165 & cond_3), lit(1, width: 1), mux((cond_177 & cond_3), lit(1, width: 1), _rd_dst_is_memory_387))
    _rd_dst_is_memory_389 = mux((cond_154 & cond_3), lit(1, width: 1), mux((cond_155 & cond_3), lit(1, width: 1), _rd_dst_is_memory_388))
    _rd_dst_is_memory_390 = mux((cond_143 & cond_3), rd_arith_modregrm_to_rm, mux((cond_147 & cond_3), lit(1, width: 1), _rd_dst_is_memory_389))
    _rd_dst_is_memory_391 = mux((cond_139 & cond_3), lit(1, width: 1), mux((cond_140 & cond_3), lit(1, width: 1), _rd_dst_is_memory_390))
    _rd_dst_is_memory_392 = mux((cond_126 & cond_3), lit(1, width: 1), mux(((cond_127 & cond_3) & (~cond_4)), lit(1, width: 1), _rd_dst_is_memory_391))
    _rd_dst_is_memory_393 = mux((cond_111 & cond_3), lit(1, width: 1), mux((cond_116 & cond_3), lit(1, width: 1), _rd_dst_is_memory_392))
    _rd_dst_is_memory_394 = mux((cond_106 & cond_3), lit(1, width: 1), mux((cond_110 & cond_3), lit(1, width: 1), _rd_dst_is_memory_393))
    _rd_dst_is_memory_395 = mux((cond_44 & cond_3), lit(1, width: 1), mux((cond_76 & cond_3), lit(1, width: 1), _rd_dst_is_memory_394))
    _rd_dst_is_memory_396 = mux(((cond_30 & cond_3) & (~cond_9)), lit(1, width: 1), mux((cond_40 & cond_3), lit(1, width: 1), _rd_dst_is_memory_395))
    rd_dst_is_memory <= mux((cond_0 & cond_3), lit(1, width: 1), mux((cond_28 & cond_3), lit(1, width: 1), _rd_dst_is_memory_396))
    rd_glob_descriptor_2_set <= mux(cond_97, lit(1, width: 1), cond_157)
    _rd_error_code_397 = mux(((cond_209 & (~cond_16)) & cond_17), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_211 & cond_20), cat(glob_param_1[15..2], lit(0, width: 2)), lit(0, width: 16)))
    _rd_error_code_398 = mux(cond_187, cat(tr[15..2], lit(0, width: 2)), mux((cond_204 & cond_17), cat(glob_param_1[15..2], lit(0, width: 2)), _rd_error_code_397))
    _rd_error_code_399 = mux(((cond_63 & (~cond_16)) & cond_17), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_73 & cond_74), cat(glob_param_1[15..2], lit(0, width: 2)), _rd_error_code_398))
    _rd_error_code_400 = mux(((cond_21 & (~cond_16)) & cond_17), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_62 & cond_20), cat(glob_param_1[15..2], lit(0, width: 2)), _rd_error_code_399))
    rd_error_code <= mux(((cond_15 & (~cond_16)) & cond_17), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_19 & cond_20), cat(glob_param_1[15..2], lit(0, width: 2)), _rd_error_code_400))
    rd_dst_is_edx_eax <= mux(cond_107, lit(1, width: 1), mux(cond_135, (~rd_decoder[3]), cond_150))
    _rd_src_is_modregrm_imm_401 = mux(((cond_147 & cond_3) & (~cond_134)), lit(1, width: 1), mux(cond_155, lit(1, width: 1), cond_219))
    _rd_src_is_modregrm_imm_402 = mux(cond_110, (rd_cmdex == lit(2, width: 4)), mux(((cond_147 & cond_1) & (~cond_134)), lit(1, width: 1), _rd_src_is_modregrm_imm_401))
    rd_src_is_modregrm_imm <= mux(cond_76, (rd_cmdex == lit(0, width: 4)), _rd_src_is_modregrm_imm_402)
    address_stack_for_call_param_first <= (cond_22 & cond_26)
    rd_req_ebx <= cond_172
    address_ea_buffer_plus_2 <= mux(cond_121, lit(1, width: 1), cond_246)
    _rd_req_edx_eax_403 = mux(cond_135, ((~rd_decoder[3]) & rd_decoder[0]), mux(cond_150, rd_decoder[0], lit(0, width: 1)))
    rd_req_edx_eax <= mux(cond_107, rd_decoder[0], _rd_req_edx_eax_403)
    address_stack_for_iret_third <= (cond_98 & cond_99)
    rd_src_is_ecx <= cond_111
    rd_req_ebp <= mux(cond_130, lit(1, width: 1), (cond_138 & (~cond_9)))
    _rd_req_rm_404 = mux((cond_166 & cond_1), lit(1, width: 1), mux((cond_177 & cond_1), lit(1, width: 1), _rd_dst_is_rm_156))
    _rd_req_rm_405 = mux(((cond_143 & cond_1) & cond_144), rd_arith_modregrm_to_rm, mux(((cond_147 & cond_1) & cond_148), lit(1, width: 1), _rd_req_rm_404))
    _rd_req_rm_406 = mux((cond_139 & cond_1), lit(1, width: 1), mux((cond_140 & cond_1), lit(1, width: 1), _rd_req_rm_405))
    _rd_req_rm_407 = mux((cond_126 & cond_1), lit(1, width: 1), mux(((cond_127 & cond_1) & (~cond_2)), lit(1, width: 1), _rd_req_rm_406))
    _rd_req_rm_408 = mux((cond_111 & cond_1), lit(1, width: 1), mux((cond_116 & cond_1), lit(1, width: 1), mux(cond_120, lit(1, width: 1), _rd_req_rm_407)))
    _rd_req_rm_409 = mux((cond_106 & cond_1), lit(1, width: 1), mux((cond_110 & cond_1), lit(1, width: 1), _rd_req_rm_408))
    _rd_req_rm_410 = mux((cond_44 & cond_1), lit(1, width: 1), mux((cond_76 & cond_1), (rd_cmd[1..0] != lit(0, width: 2)), _rd_req_rm_409))
    _rd_req_rm_411 = mux((cond_30 & cond_1), lit(1, width: 1), mux(((cond_40 & cond_1) & (~cond_8)), lit(1, width: 1), _rd_req_rm_410))
    rd_req_rm <= mux(cond_6, (rd_modregrm_mod == lit(3, width: 2)), mux((cond_28 & cond_1), lit(1, width: 1), _rd_req_rm_411))
    rd_src_is_modregrm_imm_se <= mux(((cond_147 & cond_1) & cond_134), lit(1, width: 1), ((cond_147 & cond_3) & cond_134))
    read_length_dword <= mux((cond_22 & cond_24), lit(1, width: 1), mux((cond_121 & cond_123), lit(1, width: 1), (cond_246 & cond_248)))
  end
end
