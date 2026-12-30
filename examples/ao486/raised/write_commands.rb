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

# ao486/pipeline/write_commands.v:31 (fixed configuration)
class WriteCommands < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "write_commands"
  end

  input :clk
  input :rst_n
  input :real_mode
  input :v8086_mode
  input :protected_mode
  input :cpl, width: 2
  input :tr_base, width: 32
  input :eip, width: 32
  input :io_allow_check_needed
  input :exc_push_error
  input :exc_eip, width: 32
  input :glob_descriptor, width: 64
  input :glob_desc_base, width: 32
  input :glob_param_1, width: 32
  input :glob_param_2, width: 32
  input :glob_param_3, width: 32
  input :glob_param_4, width: 32
  input :glob_param_5, width: 32
  input :wr_ready
  input :wr_decoder, width: 16
  input :wr_cmd, width: 7
  input :wr_cmdex, width: 4
  input :wr_is_8bit
  input :wr_address_16bit
  input :wr_operand_16bit
  input :wr_operand_32bit
  input :wr_mult_overflow
  input :wr_arith_index, width: 4
  input :wr_modregrm_mod, width: 2
  input :wr_modregrm_reg, width: 3
  input :wr_modregrm_rm, width: 3
  input :wr_dst_is_memory
  input :wr_dst_is_reg
  input :wr_dst_is_rm
  input :wr_dst_is_implicit_reg
  input :wr_dst_is_edx_eax
  input :wr_dst_is_eax
  input :wr_arith_add_carry
  input :wr_arith_adc_carry
  input :wr_arith_sbb_carry
  input :wr_arith_sub_carry
  input :result, width: 32
  input :result2, width: 32
  input :wr_src, width: 32
  input :wr_dst, width: 32
  input :result_signals, width: 5
  input :result_push, width: 32
  input :exe_buffer, width: 32
  input :exe_buffer_shifted, width: 464
  output :wr_glob_param_1_set
  output :wr_glob_param_1_value, width: 32
  output :wr_glob_param_3_set
  output :wr_glob_param_3_value, width: 32
  output :wr_glob_param_4_set
  output :wr_glob_param_4_value, width: 32
  output :wr_debug_trap_clear
  output :wr_debug_task_trigger
  output :wr_int
  output :wr_int_soft_int
  output :wr_int_soft_int_ib
  output :wr_int_vector, width: 8
  output :wr_exception_external_set
  output :wr_exception_finished
  output :wr_inhibit_interrupts
  output :wr_inhibit_interrupts_and_debug
  input :write_for_wr_ready
  output :write_rmw_virtual
  output :write_virtual
  output :write_rmw_system_dword
  output :write_system_word
  output :write_system_dword
  output :write_system_busy_tss
  output :write_system_touch
  output :write_length_word
  output :write_length_dword
  output :wr_system_dword, width: 32
  output :wr_system_linear, width: 32
  output :write_regrm
  output :write_eax
  output :wr_regrm_word
  output :wr_regrm_dword
  output :wr_not_finished
  output :wr_hlt_in_progress
  output :wr_string_in_progress
  output :wr_waiting
  output :wr_req_reset_pr
  output :wr_req_reset_dec
  output :wr_req_reset_micro
  output :wr_req_reset_rd
  output :wr_req_reset_exe
  output :wr_zflag_result
  output :wr_task_rpl, width: 2
  output :wr_one_cycle_wait
  output :write_stack_virtual
  output :write_new_stack_virtual
  output :wr_push_length_word
  output :wr_push_length_dword
  input :wr_stack_esp, width: 32
  input :wr_new_stack_esp, width: 32
  output :wr_push_ss_fault_check
  input :wr_push_ss_fault
  output :wr_new_push_ss_fault_check
  input :wr_new_push_ss_fault
  output :wr_error_code, width: 16
  output :wr_make_esp_speculative
  output :wr_make_esp_commit
  input :wr_string_ignore
  input :wr_prefix_group_1_rep, width: 2
  input :wr_string_zf_finish
  input :wr_string_es_fault
  input :wr_string_finish
  input :wr_esi_final, width: 32
  input :wr_edi_final, width: 32
  input :wr_ecx_final, width: 32
  output :wr_string_gp_fault_check
  output :write_string_es_virtual
  output :write_io
  input :write_io_for_wr_ready
  output :wr_seg_sel, width: 16
  output :wr_seg_cache_valid
  output :wr_seg_rpl, width: 2
  output :wr_seg_cache_mask, width: 64
  output :write_seg_cache
  output :write_seg_sel
  output :write_seg_cache_valid
  output :write_seg_rpl
  output :wr_validate_seg_regs
  output :tlbflushall_do
  output :eax_to_reg, width: 32
  output :ebx_to_reg, width: 32
  output :ecx_to_reg, width: 32
  output :edx_to_reg, width: 32
  output :esi_to_reg, width: 32
  output :edi_to_reg, width: 32
  output :ebp_to_reg, width: 32
  output :esp_to_reg, width: 32
  output :cr0_pe_to_reg
  output :cr0_mp_to_reg
  output :cr0_em_to_reg
  output :cr0_ts_to_reg
  output :cr0_ne_to_reg
  output :cr0_wp_to_reg
  output :cr0_am_to_reg
  output :cr0_nw_to_reg
  output :cr0_cd_to_reg
  output :cr0_pg_to_reg
  output :cr2_to_reg, width: 32
  output :cr3_to_reg, width: 32
  output :cflag_to_reg
  output :pflag_to_reg
  output :aflag_to_reg
  output :zflag_to_reg
  output :sflag_to_reg
  output :oflag_to_reg
  output :tflag_to_reg
  output :iflag_to_reg
  output :dflag_to_reg
  output :iopl_to_reg, width: 2
  output :ntflag_to_reg
  output :rflag_to_reg
  output :vmflag_to_reg
  output :acflag_to_reg
  output :idflag_to_reg
  output :gdtr_base_to_reg, width: 32
  output :gdtr_limit_to_reg, width: 16
  output :idtr_base_to_reg, width: 32
  output :idtr_limit_to_reg, width: 16
  output :dr0_to_reg, width: 32
  output :dr1_to_reg, width: 32
  output :dr2_to_reg, width: 32
  output :dr3_to_reg, width: 32
  output :dr6_breakpoints_to_reg, width: 4
  output :dr6_b12_to_reg
  output :dr6_bd_to_reg
  output :dr6_bs_to_reg
  output :dr6_bt_to_reg
  output :dr7_to_reg, width: 32
  output :es_to_reg, width: 16
  output :ds_to_reg, width: 16
  output :ss_to_reg, width: 16
  output :fs_to_reg, width: 16
  output :gs_to_reg, width: 16
  output :cs_to_reg, width: 16
  output :ldtr_to_reg, width: 16
  output :tr_to_reg, width: 16
  output :es_cache_to_reg, width: 64
  output :ds_cache_to_reg, width: 64
  output :ss_cache_to_reg, width: 64
  output :fs_cache_to_reg, width: 64
  output :gs_cache_to_reg, width: 64
  output :cs_cache_to_reg, width: 64
  output :ldtr_cache_to_reg, width: 64
  output :tr_cache_to_reg, width: 64
  output :es_cache_valid_to_reg
  output :ds_cache_valid_to_reg
  output :ss_cache_valid_to_reg
  output :fs_cache_valid_to_reg
  output :gs_cache_valid_to_reg
  output :cs_cache_valid_to_reg
  output :ldtr_cache_valid_to_reg
  output :es_rpl_to_reg, width: 2
  output :ds_rpl_to_reg, width: 2
  output :ss_rpl_to_reg, width: 2
  output :fs_rpl_to_reg, width: 2
  output :gs_rpl_to_reg, width: 2
  output :cs_rpl_to_reg, width: 2
  output :ldtr_rpl_to_reg, width: 2
  output :tr_rpl_to_reg, width: 2
  input :eax, width: 32
  input :ebx, width: 32
  input :ecx, width: 32
  input :edx, width: 32
  input :esi, width: 32
  input :edi, width: 32
  input :ebp, width: 32
  input :esp, width: 32
  input :cr0_pe
  input :cr0_mp
  input :cr0_em
  input :cr0_ts
  input :cr0_ne
  input :cr0_wp
  input :cr0_am
  input :cr0_nw
  input :cr0_cd
  input :cr0_pg
  input :cr2, width: 32
  input :cr3, width: 32
  input :cflag
  input :pflag
  input :aflag
  input :zflag
  input :sflag
  input :oflag
  input :tflag
  input :iflag
  input :dflag
  input :iopl, width: 2
  input :ntflag
  input :rflag
  input :vmflag
  input :acflag
  input :idflag
  input :gdtr_base, width: 32
  input :gdtr_limit, width: 16
  input :idtr_base, width: 32
  input :idtr_limit, width: 16
  input :dr0, width: 32
  input :dr1, width: 32
  input :dr2, width: 32
  input :dr3, width: 32
  input :dr6_breakpoints, width: 4
  input :dr6_b12
  input :dr6_bd
  input :dr6_bs
  input :dr6_bt
  input :dr7, width: 32
  input :es, width: 16
  input :ds, width: 16
  input :ss, width: 16
  input :fs, width: 16
  input :gs, width: 16
  input :cs, width: 16
  input :ldtr, width: 16
  input :tr, width: 16
  input :es_cache, width: 64
  input :ds_cache, width: 64
  input :ss_cache, width: 64
  input :fs_cache, width: 64
  input :gs_cache, width: 64
  input :cs_cache, width: 64
  input :ldtr_cache, width: 64
  input :tr_cache, width: 64
  input :es_cache_valid
  input :ds_cache_valid
  input :ss_cache_valid
  input :fs_cache_valid
  input :gs_cache_valid
  input :cs_cache_valid
  input :ldtr_cache_valid
  input :es_rpl, width: 2
  input :ds_rpl, width: 2
  input :ss_rpl, width: 2
  input :fs_rpl, width: 2
  input :gs_rpl, width: 2
  input :cs_rpl, width: 2
  input :ldtr_rpl, width: 2
  input :tr_rpl, width: 2

  wire :sflag_result
  wire :zflag_result
  wire :pflag_result
  wire :w_logic_arith
  wire :w_sub_arith
  wire :aflag_arith
  wire :cflag_arith
  wire :oflag_arith
  wire :task_eflags, width: 32
  wire :task_es, width: 16
  wire :task_cs, width: 16
  wire :task_ss, width: 16
  wire :task_ds, width: 16
  wire :task_fs, width: 16
  wire :task_gs, width: 16
  wire :task_ldtr, width: 16
  wire :task_trap, width: 16
  wire :_unused_ok
  wire :wr_IRET_to_v86_es, width: 16
  wire :wr_IRET_to_v86_cs, width: 16
  wire :wr_IRET_to_v86_ss, width: 16
  wire :wr_IRET_to_v86_ds, width: 16
  wire :wr_IRET_to_v86_fs, width: 16
  wire :wr_IRET_to_v86_gs, width: 16
  wire :wr_ecx_minus_1, width: 32
  wire :wr_task_switch_linear, width: 32
  wire :wr_task_switch_linear_next, width: 32
  wire :wr_task_switch_linear_reg, width: 32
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
  wire :cond_259
  wire :cond_260
  wire :cond_261
  wire :cond_262
  wire :cond_263
  wire :cond_264
  wire :cond_265
  wire :cond_266
  wire :cond_267
  wire :cond_268
  wire :cond_269
  wire :cond_270
  wire :cond_271
  wire :cond_272
  wire :cond_273
  wire :cond_274
  wire :cond_275
  wire :wr_task_rpl_to_reg, width: 2

  sequential clock: :clk do
    _wr_task_switch_linear_reg_1 = mux(((wr_cmd == lit(99, width: 7)) & (wr_cmdex == lit(9, width: 4))), wr_task_switch_linear, mux(wr_ready, wr_task_switch_linear_next, wr_task_switch_linear_reg))
    wr_task_switch_linear_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), _wr_task_switch_linear_reg_1)
  end

  sequential clock: :clk do
    wr_task_rpl <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), wr_task_rpl_to_reg)
  end

  behavior do
    sflag_result <= mux(wr_is_8bit, result[7], mux(wr_operand_16bit, result[15], result[31]))
    zflag_result <= mux(wr_is_8bit, (result[7..0] == lit(0, width: 8)), mux(wr_operand_16bit, (result[15..0] == lit(0, width: 16)), (result == lit(0, width: 32))))
    wr_zflag_result <= zflag_result
    _pflag_result_2 = (((((((result[7] ^ result[6]) ^ result[5]) ^ result[4]) ^ result[3]) ^ result[2]) ^ result[1]) ^ result[0])
    pflag_result <= (~_pflag_result_2)
    _w_logic_arith_3 = (((~wr_arith_index[3]) | (wr_arith_index == lit(9, width: 4))) | (wr_arith_index == lit(12, width: 4)))
    w_logic_arith <= (_w_logic_arith_3 | (wr_arith_index == lit(14, width: 4)))
    w_sub_arith <= (((wr_arith_index == lit(11, width: 4)) | (wr_arith_index == lit(13, width: 4))) | (wr_arith_index == lit(15, width: 4)))
    aflag_arith <= mux(w_logic_arith, lit(0, width: 1), ((wr_src[4] ^ wr_dst[4]) ^ result[4]))
    _cflag_arith_4 = case_expr(wr_arith_index, {
      8 => wr_arith_add_carry,
      10 => wr_arith_adc_carry,
      11 => wr_arith_sbb_carry
    }, default: wr_arith_sub_carry, width: 1)
    _cflag_arith_5 = mux(wr_is_8bit, ((wr_src[8] ^ wr_dst[8]) ^ result[8]), mux(wr_operand_16bit, ((wr_src[16] ^ wr_dst[16]) ^ result[16]), _cflag_arith_4))
    cflag_arith <= mux(w_logic_arith, lit(0, width: 1), _cflag_arith_5)
    _oflag_arith_6 = ((((wr_src[7] == lit(0, width: 1)) & wr_dst[7]) & (result[7] == lit(0, width: 1))) | ((wr_src[7] & (wr_dst[7] == lit(0, width: 1))) & result[7]))
    _oflag_arith_7 = ((((wr_src[15] == lit(0, width: 1)) & wr_dst[15]) & (result[15] == lit(0, width: 1))) | ((wr_src[15] & (wr_dst[15] == lit(0, width: 1))) & result[15]))
    _oflag_arith_8 = ((((wr_src[31] == lit(0, width: 1)) & wr_dst[31]) & (result[31] == lit(0, width: 1))) | ((wr_src[31] & (wr_dst[31] == lit(0, width: 1))) & result[31]))
    _oflag_arith_9 = ((((wr_src[7] == lit(0, width: 1)) & (wr_dst[7] == lit(0, width: 1))) & result[7]) | ((wr_src[7] & wr_dst[7]) & (result[7] == lit(0, width: 1))))
    _oflag_arith_10 = ((((wr_src[15] == lit(0, width: 1)) & (wr_dst[15] == lit(0, width: 1))) & result[15]) | ((wr_src[15] & wr_dst[15]) & (result[15] == lit(0, width: 1))))
    _oflag_arith_11 = ((((wr_src[31] == lit(0, width: 1)) & (wr_dst[31] == lit(0, width: 1))) & result[31]) | ((wr_src[31] & wr_dst[31]) & (result[31] == lit(0, width: 1))))
    _oflag_arith_12 = mux(w_sub_arith, _oflag_arith_8, mux(wr_is_8bit, _oflag_arith_9, mux(wr_operand_16bit, _oflag_arith_10, _oflag_arith_11)))
    _oflag_arith_13 = mux((w_sub_arith & wr_is_8bit), _oflag_arith_6, mux((w_sub_arith & wr_operand_16bit), _oflag_arith_7, _oflag_arith_12))
    oflag_arith <= mux(w_logic_arith, lit(0, width: 1), _oflag_arith_13)
    task_eflags <= mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0, width: 16), exe_buffer_shifted[383..368]), exe_buffer_shifted[399..368])
    task_es <= exe_buffer_shifted[111..96]
    task_cs <= exe_buffer_shifted[95..80]
    task_ss <= exe_buffer_shifted[79..64]
    task_ds <= exe_buffer_shifted[63..48]
    task_fs <= mux(glob_descriptor[43..40].ule(lit(3, width: 4)), lit(0, width: 16), exe_buffer_shifted[47..32])
    task_gs <= mux(glob_descriptor[43..40].ule(lit(3, width: 4)), lit(0, width: 16), exe_buffer_shifted[31..16])
    task_ldtr <= mux(glob_descriptor[43..40].ule(lit(3, width: 4)), exe_buffer_shifted[47..32], exe_buffer_shifted[15..0])
    task_trap <= exe_buffer[15..0]
    __unused_ok_14 = cat(
      lit(0, width: 1), glob_param_1[31..21], glob_param_5[31..22], glob_param_5[20..19],
      glob_param_5[17], glob_param_5[15], glob_param_5[5], glob_param_5[3], glob_param_5[1],
      wr_decoder[7..6], wr_decoder[2..0], wr_src[30..17], wr_src[14..9], wr_src[6..5], wr_src[3..0],
      wr_dst[30..17], wr_dst[14..9], wr_dst[6..5], wr_dst[3..0], exe_buffer_shifted[431..400],
      task_eflags[31..22], task_eflags[20..19], task_eflags[15], task_eflags[5], task_eflags[3],
      task_eflags[1], task_trap[15..1], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_14)
    wr_IRET_to_v86_es <= exe_buffer_shifted[79..64]
    wr_IRET_to_v86_cs <= glob_param_1[15..0]
    wr_IRET_to_v86_ss <= exe_buffer_shifted[111..96]
    wr_IRET_to_v86_ds <= exe_buffer_shifted[47..32]
    wr_IRET_to_v86_fs <= exe_buffer_shifted[15..0]
    wr_IRET_to_v86_gs <= exe_buffer[15..0]
    wr_ecx_minus_1 <= (ecx - lit(1, width: 32))
    _wr_task_switch_linear_15 = (((wr_cmd == lit(99, width: 7)) & (wr_cmdex == lit(9, width: 4))) & tr_cache[43..40].ule(lit(3, width: 4)))
    _wr_task_switch_linear_16 = (((wr_cmd == lit(99, width: 7)) & (wr_cmdex == lit(9, width: 4))) & (tr_cache[43..40] > lit(3, width: 4)))
    _wr_task_switch_linear_17 = mux(_wr_task_switch_linear_16, (tr_base + lit(32, width: 32)).resize(32), wr_task_switch_linear_next)
    wr_task_switch_linear <= mux(_wr_task_switch_linear_15, (tr_base + lit(14, width: 32)).resize(32), _wr_task_switch_linear_17)
    wr_task_switch_linear_next <= mux(tr_cache[43..40].ule(lit(3, width: 4)), (wr_task_switch_linear_reg + lit(2, width: 32)).resize(32), (wr_task_switch_linear_reg + lit(4, width: 32)).resize(32))
    cond_0 <= ((wr_cmd == lit(1, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_1 <= (wr_dst_is_memory & (~write_for_wr_ready))
    cond_2 <= ((wr_cmd == lit(1, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_3 <= ((wr_modregrm_mod != lit(3, width: 2)) | (wr_modregrm_reg != wr_modregrm_rm))
    cond_4 <= (wr_cmd == lit(2, width: 7))
    cond_5 <= result_signals[0]
    cond_6 <= ((wr_cmd == lit(3, width: 7)) & ((wr_cmdex == lit(2, width: 4)) | (wr_cmdex == lit(3, width: 4))))
    cond_7 <= ((wr_cmd == lit(3, width: 7)) & ((wr_cmdex == lit(5, width: 4)) | (wr_cmdex == lit(6, width: 4))))
    cond_8 <= ((wr_cmd == lit(3, width: 7)) & ((wr_cmdex == lit(7, width: 4)) | (wr_cmdex == lit(8, width: 4))))
    cond_9 <= (~write_for_wr_ready)
    cond_10 <= (~wr_push_ss_fault)
    cond_11 <= ((wr_cmd == lit(3, width: 7)) & ((wr_cmdex == lit(0, width: 4)) | (wr_cmdex == lit(1, width: 4))))
    cond_12 <= ((wr_cmd == lit(3, width: 7)) & ((wr_cmdex == lit(4, width: 4)) | (wr_cmdex == lit(10, width: 4))))
    cond_13 <= ((wr_cmd == lit(3, width: 7)) & (wr_cmdex == lit(9, width: 4)))
    cond_14 <= ((wr_cmd == lit(3, width: 7)) & ((wr_cmdex == lit(13, width: 4)) | (wr_cmdex == lit(14, width: 4))))
    cond_15 <= (~wr_new_push_ss_fault)
    cond_16 <= ((wr_cmd == lit(3, width: 7)) & (wr_cmdex == lit(15, width: 4)))
    cond_17 <= ((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(2, width: 4)))
    cond_18 <= ((wr_cmd == lit(4, width: 7)) & ((wr_cmdex == lit(14, width: 4)) | (wr_cmdex == lit(15, width: 4))))
    _cond_19_18 = (((wr_cmdex == lit(0, width: 4)) | (wr_cmdex == lit(1, width: 4))) | (wr_cmdex == lit(2, width: 4)))
    cond_19 <= ((wr_cmd == lit(5, width: 7)) & (_cond_19_18 | (wr_cmdex == lit(3, width: 4))))
    cond_20 <= (wr_cmdex == lit(3, width: 4))
    cond_21 <= ((wr_cmd == lit(6, width: 7)) & (cat(wr_cmdex[3], lit(0, width: 3)) == lit(0, width: 4)))
    cond_22 <= (write_for_wr_ready & (~wr_push_ss_fault))
    cond_23 <= ((wr_cmd == lit(6, width: 7)) & (cat(wr_cmdex[3], lit(0, width: 3)) == lit(8, width: 4)))
    cond_24 <= (wr_cmd == lit(7, width: 7))
    cond_25 <= (wr_cmd == lit(8, width: 7))
    cond_26 <= ((wr_cmd == lit(9, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_27 <= ((wr_cmd == lit(9, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_28 <= ((wr_cmd == lit(10, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_29 <= ((wr_cmd == lit(10, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_30 <= ((wr_cmd == lit(11, width: 7)) & ((wr_cmdex == lit(0, width: 4)) | (wr_cmdex == lit(1, width: 4))))
    cond_31 <= ((wr_cmd == lit(12, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_32 <= (wr_cmd == lit(13, width: 7))
    cond_33 <= (~wr_string_ignore)
    cond_34 <= (wr_prefix_group_1_rep != lit(0, width: 2))
    cond_35 <= (wr_string_ignore | wr_string_zf_finish)
    cond_36 <= (((~wr_string_ignore) & (~wr_string_zf_finish)) & (wr_prefix_group_1_rep != lit(0, width: 2)))
    cond_37 <= (wr_cmd == lit(14, width: 7))
    cond_38 <= ((wr_cmd == lit(15, width: 7)) & (wr_cmdex != lit(2, width: 4)))
    cond_39 <= (wr_cmd == lit(16, width: 7))
    cond_40 <= (wr_cmd == lit(17, width: 7))
    cond_41 <= ((wr_cmd == lit(18, width: 7)) & (wr_cmdex != lit(3, width: 4)))
    cond_42 <= ((wr_cmd == lit(18, width: 7)) & (wr_cmdex == lit(3, width: 4)))
    _cond_43_19 = (((wr_cmd == lit(19, width: 7)) | (wr_cmd == lit(20, width: 7))) | (wr_cmd == lit(21, width: 7)))
    cond_43 <= (_cond_43_19 & (wr_cmdex == lit(0, width: 4)))
    cond_44 <= (_cond_43_19 & (wr_cmdex == lit(1, width: 4)))
    cond_45 <= ((wr_cmd == lit(19, width: 7)) & (wr_decoder[13..11] == lit(2, width: 3)))
    cond_46 <= (wr_cmd == lit(22, width: 7))
    cond_47 <= (wr_cmd == lit(24, width: 7))
    cond_48 <= (wr_cmd == lit(23, width: 7))
    cond_49 <= (wr_cmd == lit(25, width: 7))
    cond_50 <= (wr_cmd == lit(26, width: 7))
    cond_51 <= (wr_cmd == lit(27, width: 7))
    cond_52 <= ((wr_cmd == lit(29, width: 7)) & (wr_cmdex == lit(8, width: 4)))
    cond_53 <= ((wr_cmd == lit(29, width: 7)) & (wr_cmdex == lit(9, width: 4)))
    _cond_54_20 = (((wr_cmdex == lit(10, width: 4)) | (wr_cmdex == lit(11, width: 4))) | (wr_cmdex == lit(12, width: 4)))
    _cond_54_21 = (((_cond_54_20 | (wr_cmdex == lit(13, width: 4))) | (wr_cmdex == lit(14, width: 4))) | (wr_cmdex == lit(15, width: 4)))
    cond_54 <= ((wr_cmd == lit(29, width: 7)) & _cond_54_21)
    cond_55 <= ((wr_cmd == lit(30, width: 7)) & (_cond_19_18 | (wr_cmdex == lit(3, width: 4))))
    cond_56 <= (((wr_cmdex == lit(2, width: 4)) & (~exc_push_error)) | (wr_cmdex == lit(3, width: 4)))
    cond_57 <= ((wr_cmd == lit(28, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_58 <= ((wr_cmd == lit(28, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_59 <= ((wr_cmd == lit(28, width: 7)) & ((wr_cmdex == lit(5, width: 4)) | (wr_cmdex == lit(6, width: 4))))
    cond_60 <= ((wr_cmd == lit(28, width: 7)) & (wr_cmdex == lit(7, width: 4)))
    _cond_61_22 = (((wr_cmdex == lit(8, width: 4)) | (wr_cmdex == lit(9, width: 4))) | (wr_cmdex == lit(10, width: 4)))
    cond_61 <= ((wr_cmd == lit(28, width: 7)) & _cond_61_22)
    cond_62 <= ((wr_cmd == lit(29, width: 7)) & (wr_cmdex == lit(5, width: 4)))
    cond_63 <= ((wr_cmd == lit(30, width: 7)) & (wr_cmdex == lit(6, width: 4)))
    cond_64 <= v8086_mode
    _cond_65_23 = (((wr_cmdex == lit(2, width: 4)) | (wr_cmdex == lit(3, width: 4))) | (wr_cmdex == lit(4, width: 4)))
    cond_65 <= ((wr_cmd == lit(28, width: 7)) & _cond_65_23)
    cond_66 <= ((wr_cmd == lit(32, width: 7)) | (wr_cmd == lit(31, width: 7)))
    cond_67 <= ((wr_cmd == lit(33, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_68 <= real_mode
    cond_69 <= (protected_mode & (glob_param_1[15..2] == lit(0, width: 14)))
    cond_70 <= ((wr_cmd == lit(33, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_71 <= (~(protected_mode & ((glob_param_1[15..2] == lit(0, width: 14)) | glob_param_1[19])))
    cond_72 <= ((glob_param_1[18..16] == lit(7, width: 3)) | ((glob_param_1[18..16] < lit(6, width: 3)) & (~glob_descriptor[40])))
    cond_73 <= (glob_param_1[18..16] == lit(7, width: 3))
    cond_74 <= ((glob_param_1[18..16] == lit(6, width: 3)) | ((glob_param_1[18..16] < lit(6, width: 3)) & glob_descriptor[40]))
    cond_75 <= ((wr_cmd == lit(34, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_76 <= ((wr_cmd == lit(34, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_77 <= (wr_decoder[5..3] == lit(2, width: 3))
    cond_78 <= (cat(wr_cmd[6..2], lit(0, width: 2)) == lit(36, width: 7))
    cond_79 <= (wr_cmd[1..0] != lit(0, width: 2))
    cond_80 <= ((wr_cmd == lit(35, width: 7)) & wr_cmdex.ule(lit(2, width: 4)))
    cond_81 <= (wr_cmdex == lit(0, width: 4))
    cond_82 <= ((wr_cmd == lit(35, width: 7)) & (wr_cmdex == lit(3, width: 4)))
    cond_83 <= wr_operand_32bit
    _cond_84_24 = (((wr_cmdex == lit(4, width: 4)) | (wr_cmdex == lit(5, width: 4))) | (wr_cmdex == lit(6, width: 4)))
    cond_84 <= ((wr_cmd == lit(35, width: 7)) & _cond_84_24)
    cond_85 <= (((wr_cmd == lit(35, width: 7)) & wr_cmdex.uge(lit(7, width: 4))) & wr_cmdex.ule(lit(9, width: 4)))
    cond_86 <= (((wr_cmd == lit(35, width: 7)) & wr_cmdex.uge(lit(10, width: 4))) & wr_cmdex.ule(lit(14, width: 4)))
    cond_87 <= ((wr_cmd == lit(35, width: 7)) & (wr_cmdex == lit(15, width: 4)))
    cond_88 <= ((wr_cmd == lit(40, width: 7)) & (wr_cmdex == lit(10, width: 4)))
    cond_89 <= ((wr_cmd == lit(40, width: 7)) & (wr_cmdex == lit(2, width: 4)))
    cond_90 <= cpl.ule(iopl)
    cond_91 <= (cpl == lit(0, width: 2))
    cond_92 <= (((wr_cmd == lit(40, width: 7)) & wr_cmdex.uge(lit(3, width: 4))) & wr_cmdex.ule(lit(5, width: 4)))
    cond_93 <= ((wr_cmd == lit(40, width: 7)) & (wr_cmdex == lit(7, width: 4)))
    cond_94 <= wr_task_rpl.ule(iopl)
    cond_95 <= (wr_task_rpl == lit(0, width: 2))
    cond_96 <= ((wr_cmd == lit(41, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_97 <= ((wr_cmd == lit(41, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_98 <= ((wr_cmd == lit(41, width: 7)) & (wr_cmdex == lit(2, width: 4)))
    cond_99 <= ((~wr_dst_is_memory) | write_for_wr_ready)
    cond_100 <= ((wr_cmd == lit(43, width: 7)) | (wr_cmd == lit(42, width: 7)))
    cond_101 <= (~wr_is_8bit)
    cond_102 <= (wr_cmd == lit(44, width: 7))
    cond_103 <= (~result_signals[4])
    cond_104 <= result_signals[3]
    cond_105 <= result_signals[2]
    cond_106 <= ((wr_cmd == lit(45, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_107 <= ((wr_cmd == lit(45, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_108 <= ((wr_string_ignore | wr_string_zf_finish) | (wr_prefix_group_1_rep == lit(0, width: 2)))
    cond_109 <= ((wr_cmd == lit(46, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_110 <= ((wr_cmd == lit(46, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_111 <= (cr0_pe ^ result2[0])
    cond_112 <= ((wr_cmd == lit(46, width: 7)) & (wr_cmdex == lit(3, width: 4)))
    cond_113 <= ((wr_cmd == lit(46, width: 7)) & (wr_cmdex == lit(4, width: 4)))
    cond_114 <= (wr_decoder[13..11] == lit(0, width: 3))
    cond_115 <= (((cr0_pe ^ result2[0]) | (cr0_wp ^ result2[16])) | (cr0_pg ^ result[31]))
    cond_116 <= (cr0_pe & (result2[0] == lit(0, width: 1)))
    cond_117 <= (wr_decoder[13..11] == lit(2, width: 3))
    cond_118 <= (wr_decoder[13..11] == lit(3, width: 3))
    cond_119 <= ((wr_cmd == lit(47, width: 7)) | (wr_cmd == lit(48, width: 7)))
    cond_120 <= (wr_cmdex == lit(8, width: 4))
    cond_121 <= (wr_cmd == lit(47, width: 7))
    cond_122 <= (wr_cmd == lit(48, width: 7))
    cond_123 <= (wr_cmdex == lit(9, width: 4))
    cond_124 <= (wr_cmd == lit(49, width: 7))
    cond_125 <= (wr_cmdex[2..0] == lit(0, width: 3))
    cond_126 <= (wr_cmdex[2..0] < lit(7, width: 3))
    cond_127 <= (((wr_cmdex[2..0] == lit(7, width: 3)) & write_for_wr_ready) & (~wr_push_ss_fault))
    cond_128 <= (wr_cmd == lit(51, width: 7))
    cond_129 <= (wr_cmd == lit(52, width: 7))
    cond_130 <= ((wr_cmd == lit(53, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_131 <= ((wr_cmd == lit(53, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_132 <= ((wr_cmd == lit(53, width: 7)) & ((wr_cmdex == lit(2, width: 4)) | (wr_cmdex == lit(3, width: 4))))
    cond_133 <= (wr_cmd == lit(54, width: 7))
    cond_134 <= wr_dst_is_edx_eax
    cond_135 <= (wr_cmd == lit(55, width: 7))
    cond_136 <= (cat(wr_cmd[6..1], lit(0, width: 1)) == lit(56, width: 7))
    cond_137 <= ((wr_cmd == lit(58, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_138 <= ((wr_cmd == lit(58, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_139 <= (cat(wr_cmd[6..3], lit(0, width: 3)) == lit(64, width: 7))
    cond_140 <= (((wr_cmd[2..0] != lit(7, width: 3)) & wr_dst_is_memory) & (~write_for_wr_ready))
    cond_141 <= (wr_cmd[2..0] != lit(7, width: 3))
    cond_142 <= (wr_cmd == lit(59, width: 7))
    cond_143 <= (wr_cmd == lit(60, width: 7))
    cond_144 <= wr_address_16bit
    cond_145 <= (wr_cmd == lit(61, width: 7))
    cond_146 <= (wr_cmd == lit(62, width: 7))
    cond_147 <= ((wr_cmd == lit(63, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_148 <= ((wr_cmd == lit(63, width: 7)) & (wr_cmdex == lit(2, width: 4)))
    cond_149 <= ((wr_cmd == lit(63, width: 7)) & (wr_cmdex == lit(3, width: 4)))
    cond_150 <= ((wr_cmd == lit(63, width: 7)) & (wr_cmdex == lit(6, width: 4)))
    cond_151 <= ((wr_cmd == lit(63, width: 7)) & (wr_cmdex == lit(7, width: 4)))
    cond_152 <= (wr_cmd == lit(72, width: 7))
    cond_153 <= (wr_string_ignore | wr_string_finish)
    cond_154 <= (((~wr_string_ignore) & (~wr_string_finish)) & (wr_prefix_group_1_rep != lit(0, width: 2)))
    cond_155 <= ((wr_cmd == lit(73, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_156 <= ((wr_cmd == lit(73, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_157 <= ((wr_cmd == lit(73, width: 7)) & (wr_cmdex == lit(2, width: 4)))
    cond_158 <= (wr_cmd == lit(74, width: 7))
    cond_159 <= ((wr_cmd == lit(75, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_160 <= ((wr_cmd == lit(75, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_161 <= ((wr_cmd == lit(75, width: 7)) & (wr_cmdex == lit(3, width: 4)))
    cond_162 <= ((wr_cmd == lit(75, width: 7)) & (wr_cmdex == lit(2, width: 4)))
    cond_163 <= oflag
    cond_164 <= (wr_cmd == lit(76, width: 7))
    cond_165 <= (eax == lit(0, width: 32))
    cond_166 <= (eax == lit(1, width: 32))
    cond_167 <= (wr_cmd == lit(77, width: 7))
    cond_168 <= ((~io_allow_check_needed) | (wr_cmdex == lit(2, width: 4)))
    cond_169 <= (wr_cmd == lit(78, width: 7))
    _cond_170_25 = (((wr_cmd == lit(79, width: 7)) | (wr_cmd == lit(80, width: 7))) | (wr_cmd == lit(81, width: 7)))
    cond_170 <= ((_cond_170_25 | (wr_cmd == lit(82, width: 7))) & ((wr_cmdex == lit(0, width: 4)) | (wr_cmdex == lit(1, width: 4))))
    cond_171 <= (((wr_cmd == lit(79, width: 7)) | (wr_cmd == lit(80, width: 7))) & (wr_cmdex == lit(2, width: 4)))
    cond_172 <= wr_dst_is_reg
    cond_173 <= (((wr_cmd == lit(81, width: 7)) | (wr_cmd == lit(82, width: 7))) & (wr_cmdex == lit(2, width: 4)))
    _cond_174_26 = (((wr_cmd == lit(63, width: 7)) & (wr_cmdex == lit(4, width: 4))) | ((wr_cmd == lit(40, width: 7)) & (wr_cmdex == lit(1, width: 4))))
    _cond_174_27 = ((_cond_174_26 | ((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(0, width: 4)))) | ((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(10, width: 4))))
    _cond_174_28 = ((_cond_174_27 | ((wr_cmd == lit(87, width: 7)) & (wr_cmdex == lit(11, width: 4)))) | ((wr_cmd == lit(88, width: 7)) & (wr_cmdex == lit(2, width: 4))))
    cond_174 <= (_cond_174_28 | ((wr_cmd == lit(29, width: 7)) & (wr_cmdex == lit(4, width: 4))))
    cond_175 <= (~glob_descriptor[40])
    cond_176 <= (((wr_cmd != lit(87, width: 7)) & (wr_cmd != lit(88, width: 7))) & (wr_cmd != lit(29, width: 7)))
    cond_177 <= (((wr_cmd == lit(5, width: 7)) & (wr_cmdex == lit(5, width: 4))) | ((wr_cmd == lit(30, width: 7)) & (wr_cmdex == lit(4, width: 4))))
    _cond_178_29 = (((wr_cmd == lit(63, width: 7)) & (wr_cmdex == lit(5, width: 4))) | ((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(1, width: 4))))
    _cond_178_30 = ((_cond_178_29 | ((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(11, width: 4)))) | ((wr_cmd == lit(5, width: 7)) & (wr_cmdex == lit(6, width: 4))))
    cond_178 <= ((_cond_178_30 | ((wr_cmd == lit(87, width: 7)) & (wr_cmdex == lit(12, width: 4)))) | ((wr_cmd == lit(88, width: 7)) & (wr_cmdex == lit(3, width: 4))))
    cond_179 <= (((wr_cmd == lit(63, width: 7)) & (wr_cmdex == lit(8, width: 4))) | ((wr_cmd == lit(40, width: 7)) & (wr_cmdex == lit(6, width: 4))))
    _cond_180_31 = (((wr_cmd == lit(63, width: 7)) & (wr_cmdex == lit(9, width: 4))) | ((wr_cmd == lit(40, width: 7)) & (wr_cmdex == lit(8, width: 4))))
    cond_180 <= ((_cond_180_31 | ((wr_cmd == lit(5, width: 7)) & (wr_cmdex == lit(4, width: 4)))) | ((wr_cmd == lit(30, width: 7)) & (wr_cmdex == lit(5, width: 4))))
    cond_181 <= ((~glob_descriptor[40]) & (glob_param_1[15..2] != lit(0, width: 14)))
    cond_182 <= (((wr_cmd == lit(63, width: 7)) & (wr_cmdex == lit(10, width: 4))) | ((wr_cmd == lit(40, width: 7)) & (wr_cmdex == lit(9, width: 4))))
    _cond_183_32 = ((wr_cmd == lit(3, width: 7)) & ((wr_cmdex == lit(11, width: 4)) | (wr_cmdex == lit(12, width: 4))))
    _cond_183_33 = ((wr_cmd == lit(87, width: 7)) & ((wr_cmdex == lit(9, width: 4)) | (wr_cmdex == lit(10, width: 4))))
    cond_183 <= (_cond_183_32 | _cond_183_33)
    _cond_184_34 = (((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(3, width: 4))) | ((wr_cmd == lit(87, width: 7)) & (wr_cmdex == lit(14, width: 4))))
    cond_184 <= (_cond_184_34 | ((wr_cmd == lit(28, width: 7)) & (wr_cmdex == lit(11, width: 4))))
    _cond_185_35 = (((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(4, width: 4))) | ((wr_cmd == lit(87, width: 7)) & (wr_cmdex == lit(15, width: 4))))
    cond_185 <= (_cond_185_35 | ((wr_cmd == lit(28, width: 7)) & (wr_cmdex == lit(12, width: 4))))
    cond_186 <= (((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(5, width: 4))) | ((wr_cmd == lit(28, width: 7)) & (wr_cmdex == lit(13, width: 4))))
    cond_187 <= (((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(6, width: 4))) | ((wr_cmd == lit(28, width: 7)) & (wr_cmdex == lit(14, width: 4))))
    cond_188 <= (((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(7, width: 4))) | ((wr_cmd == lit(28, width: 7)) & (wr_cmdex == lit(15, width: 4))))
    _cond_189_36 = ((wr_cmd == lit(4, width: 7)) & ((wr_cmdex == lit(8, width: 4)) | (wr_cmdex == lit(9, width: 4))))
    cond_189 <= (_cond_189_36 | ((wr_cmd == lit(29, width: 7)) & (_cond_19_18 | (wr_cmdex == lit(3, width: 4)))))
    cond_190 <= (((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(12, width: 4))) | ((wr_cmd == lit(29, width: 7)) & (wr_cmdex == lit(6, width: 4))))
    cond_191 <= (((wr_cmd == lit(4, width: 7)) & (wr_cmdex == lit(13, width: 4))) | ((wr_cmd == lit(29, width: 7)) & (wr_cmdex == lit(7, width: 4))))
    cond_192 <= (wr_cmd == lit(83, width: 7))
    cond_193 <= (~wr_string_es_fault)
    cond_194 <= wr_string_finish
    cond_195 <= wr_string_ignore
    cond_196 <= (wr_cmd == lit(84, width: 7))
    cond_197 <= ((wr_cmdex == lit(0, width: 4)) | (wr_cmdex == lit(2, width: 4)))
    cond_198 <= (wr_string_finish | (wr_prefix_group_1_rep == lit(0, width: 2)))
    cond_199 <= (wr_cmd == lit(85, width: 7))
    cond_200 <= (io_allow_check_needed & (wr_cmdex == lit(0, width: 4)))
    cond_201 <= (~write_io_for_wr_ready)
    cond_202 <= (wr_cmd == lit(86, width: 7))
    cond_203 <= ((wr_cmd == lit(87, width: 7)) & ((wr_cmdex == lit(1, width: 4)) | (wr_cmdex == lit(0, width: 4))))
    cond_204 <= ((wr_cmd == lit(87, width: 7)) & ((wr_cmdex == lit(4, width: 4)) | (wr_cmdex == lit(8, width: 4))))
    _cond_205_37 = (((wr_cmdex == lit(2, width: 4)) | (wr_cmdex == lit(3, width: 4))) | (wr_cmdex == lit(5, width: 4)))
    cond_205 <= ((wr_cmd == lit(87, width: 7)) & (_cond_205_37 | (wr_cmdex == lit(6, width: 4))))
    cond_206 <= ((wr_cmd == lit(87, width: 7)) & (wr_cmdex == lit(7, width: 4)))
    cond_207 <= ((wr_cmd == lit(87, width: 7)) & (wr_cmdex == lit(13, width: 4)))
    cond_208 <= ((wr_cmd == lit(88, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_209 <= ((wr_cmd == lit(88, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_210 <= (wr_cmd == lit(89, width: 7))
    cond_211 <= ((~io_allow_check_needed) | (wr_cmdex == lit(2, width: 4)))
    cond_212 <= (wr_cmd == lit(90, width: 7))
    cond_213 <= (wr_cmd == lit(91, width: 7))
    cond_214 <= (wr_cmd == lit(92, width: 7))
    cond_215 <= (wr_cmd == lit(93, width: 7))
    cond_216 <= ((wr_cmd == lit(94, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_217 <= ((protected_mode & (cpl == lit(0, width: 2))) | real_mode)
    cond_218 <= (((protected_mode & cpl.ule(iopl)) | v8086_mode) | real_mode)
    cond_219 <= (wr_cmd == lit(95, width: 7))
    cond_220 <= (wr_cmd == lit(96, width: 7))
    cond_221 <= (iflag == lit(0, width: 1))
    cond_222 <= ((wr_cmd == lit(97, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_223 <= ((wr_cmd == lit(98, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_224 <= cflag
    cond_225 <= ((wr_cmd == lit(99, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_226 <= ((wr_cmd == lit(99, width: 7)) & (_cond_65_23 | (wr_cmdex == lit(5, width: 4))))
    cond_227 <= ((wr_cmd == lit(99, width: 7)) & (wr_cmdex == lit(6, width: 4)))
    cond_228 <= ((glob_param_1[17..16] == lit(3, width: 2)) | (glob_param_1[17..16] == lit(0, width: 2)))
    cond_229 <= ((wr_cmd == lit(99, width: 7)) & ((wr_cmdex == lit(7, width: 4)) | (wr_cmdex == lit(8, width: 4))))
    cond_230 <= ((wr_cmd == lit(99, width: 7)) & (wr_cmdex == lit(9, width: 4)))
    cond_231 <= ((wr_cmd == lit(99, width: 7)) & (wr_cmdex == lit(10, width: 4)))
    cond_232 <= ((wr_cmd == lit(100, width: 7)) & wr_cmdex.ule(lit(13, width: 4)))
    cond_233 <= ((tr_cache[43..40] > lit(3, width: 4)) | wr_cmdex.ule(lit(11, width: 4)))
    cond_234 <= ((wr_cmd == lit(99, width: 7)) & (wr_cmdex == lit(11, width: 4)))
    cond_235 <= ((glob_param_1[17..16] == lit(2, width: 2)) | (glob_param_1[17..16] == lit(1, width: 2)))
    cond_236 <= (((wr_cmd == lit(99, width: 7)) & wr_cmdex.uge(lit(12, width: 4))) & wr_cmdex.ule(lit(14, width: 4)))
    cond_237 <= (wr_cmd == lit(101, width: 7))
    cond_238 <= ((wr_cmd == lit(102, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_239 <= (glob_param_1[17..16] != lit(0, width: 2))
    cond_240 <= ((wr_cmd == lit(102, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_241 <= ((glob_descriptor[43..40].uge(lit(9, width: 4)) & cr0_pg) & (cr3 != exe_buffer_shifted[463..432]))
    cond_242 <= ((wr_cmd == lit(102, width: 7)) & (wr_cmdex == lit(2, width: 4)))
    cond_243 <= (glob_param_2[2..0] == lit(0, width: 3))
    cond_244 <= (((wr_cmd == lit(102, width: 7)) & wr_cmdex.uge(lit(3, width: 4))) & wr_cmdex.ule(lit(8, width: 4)))
    cond_245 <= (wr_cmdex == lit(3, width: 4))
    cond_246 <= (((glob_param_2[1..0] == lit(0, width: 2)) & (~v8086_mode)) & (~glob_descriptor[40]))
    cond_247 <= (wr_cmdex == lit(4, width: 4))
    cond_248 <= (wr_cmdex == lit(5, width: 4))
    cond_249 <= (wr_cmdex == lit(6, width: 4))
    cond_250 <= (wr_cmdex == lit(7, width: 4))
    cond_251 <= ((glob_param_2[1..0] == lit(0, width: 2)) & glob_descriptor[40])
    cond_252 <= (glob_param_2[1..0] != lit(0, width: 2))
    cond_253 <= ((wr_cmd == lit(102, width: 7)) & (wr_cmdex == lit(9, width: 4)))
    cond_254 <= glob_param_3[16]
    cond_255 <= ((wr_cmd == lit(102, width: 7)) & (wr_cmdex == lit(10, width: 4)))
    cond_256 <= (glob_param_3[17] & task_trap[0])
    cond_257 <= (wr_cmd == lit(103, width: 7))
    cond_258 <= ((wr_cmd == lit(104, width: 7)) | (wr_cmd == lit(105, width: 7)))
    cond_259 <= (wr_cmdex == lit(0, width: 4))
    cond_260 <= (wr_cmdex == lit(1, width: 4))
    cond_261 <= (wr_cmd == lit(106, width: 7))
    cond_262 <= ((wr_cmd == lit(108, width: 7)) | (wr_cmd == lit(107, width: 7)))
    cond_263 <= (wr_cmd == lit(109, width: 7))
    cond_264 <= (wr_cmdex[2..0] == lit(7, width: 3))
    cond_265 <= ((wr_cmd == lit(110, width: 7)) & (wr_cmdex == lit(0, width: 4)))
    cond_266 <= ((wr_cmd == lit(110, width: 7)) & (wr_cmdex == lit(1, width: 4)))
    cond_267 <= (wr_decoder[13..11] == lit(1, width: 3))
    cond_268 <= ((wr_decoder[13..11] == lit(4, width: 3)) | (wr_decoder[13..11] == lit(6, width: 3)))
    cond_269 <= ((wr_decoder[13..11] == lit(5, width: 3)) | (wr_decoder[13..11] == lit(7, width: 3)))
    cond_270 <= ((wr_cmd == lit(110, width: 7)) & (wr_cmdex == lit(2, width: 4)))
    cond_271 <= (wr_cmd == lit(111, width: 7))
    cond_272 <= ((wr_cmd == lit(112, width: 7)) | (wr_cmd == lit(113, width: 7)))
    cond_273 <= ((wr_cmd == lit(114, width: 7)) | (wr_cmd == lit(115, width: 7)))
    cond_274 <= (cat(wr_cmd[6..1], lit(0, width: 1)) == lit(116, width: 7))
    cond_275 <= (eax > lit(1, width: 32))
    gdtr_limit_to_reg <= mux(((cond_119 & cond_121) & cond_120), result2[15..0], gdtr_limit)
    tr_to_reg <= mux(cond_240, glob_param_1[15..0], tr)
    cr0_nw_to_reg <= mux((cond_113 & cond_114), result2[29], cr0_nw)
    ss_rpl_to_reg <= mux(cond_87, lit(3, width: 2), mux(cond_240, task_ss[1..0], ss_rpl))
    cr0_cd_to_reg <= mux((cond_113 & cond_114), result2[30], cr0_cd)
    _cs_cache_to_reg_38 = cat(
      lit(0, width: 24), lit(0, width: 4), wr_IRET_to_v86_cs[15..12], wr_IRET_to_v86_cs[11..0],
      lit(0, width: 4), lit(0xffff, width: 16)
    )
    _cs_cache_to_reg_39 = cat(
      cs_cache[63..48], lit(1, width: 1), cs_cache[46..45], lit(1, width: 1), lit(3, width: 4),
      cs_cache[39..0]
    )
    cs_cache_to_reg <= mux(cond_87, (lit(0xf30000000000, width: 64) | _cs_cache_to_reg_38), mux(((cond_113 & cond_114) & cond_116), _cs_cache_to_reg_39, cs_cache))
    tr_cache_to_reg <= mux(cond_240, (glob_descriptor | lit(0x20000000000, width: 64)), tr_cache)
    fs_cache_valid_to_reg <= mux((cond_63 & cond_64), lit(0, width: 1), mux(cond_87, lit(1, width: 1), mux(cond_240, lit(0, width: 1), fs_cache_valid)))
    ldtr_to_reg <= mux(cond_240, task_ldtr, ldtr)
    dr6_b12_to_reg <= mux((cond_266 & cond_268), result2[12], dr6_b12)
    _zflag_to_reg_40 = mux((cond_274 & cond_5), lit(1, width: 1), mux((cond_274 & (~cond_5)), lit(0, width: 1), zflag))
    _zflag_to_reg_41 = mux(cond_240, task_eflags[6], mux(cond_272, zflag_result, mux(cond_273, zflag_result, _zflag_to_reg_40)))
    _zflag_to_reg_42 = mux((cond_171 & (~cond_172)), lit(0, width: 1), mux(cond_173, wr_dst_is_reg, mux(cond_216, result2[6], _zflag_to_reg_41)))
    _zflag_to_reg_43 = mux(cond_142, zflag_result, mux(cond_145, zflag_result, mux((cond_171 & cond_172), lit(1, width: 1), _zflag_to_reg_42)))
    _zflag_to_reg_44 = mux(cond_133, zflag_result, mux((cond_136 & cond_104), zflag_result, mux(cond_139, zflag_result, _zflag_to_reg_43)))
    _zflag_to_reg_45 = mux((cond_129 & cond_5), lit(1, width: 1), mux((cond_129 & (~cond_5)), zflag_result, _zflag_to_reg_44))
    _zflag_to_reg_46 = mux((cond_102 & cond_104), zflag_result, mux((cond_107 & cond_33), zflag_result, _zflag_to_reg_45))
    _zflag_to_reg_47 = mux(cond_87, glob_param_3[6], mux(cond_89, glob_param_3[6], mux(cond_93, glob_param_5[6], _zflag_to_reg_46)))
    _zflag_to_reg_48 = mux(cond_51, eax[14], mux(cond_66, zflag_result, mux(cond_82, glob_param_3[6], _zflag_to_reg_47)))
    _zflag_to_reg_49 = mux((cond_39 & cond_5), lit(1, width: 1), mux((cond_39 & (~cond_5)), lit(0, width: 1), _zflag_to_reg_48))
    _zflag_to_reg_50 = mux(cond_24, zflag_result, mux((cond_32 & cond_33), zflag_result, mux(cond_37, zflag_result, _zflag_to_reg_49)))
    zflag_to_reg <= mux(cond_0, zflag_result, _zflag_to_reg_50)
    fs_rpl_to_reg <= mux(cond_87, lit(3, width: 2), mux(cond_240, task_fs[1..0], fs_rpl))
    _esp_to_reg_51 = mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0xffff, width: 16), exe_buffer_shifted[223..208]), exe_buffer_shifted[239..208])
    _esp_to_reg_52 = mux(cond_240, _esp_to_reg_51, mux(((cond_253 & cond_254) & cond_10), wr_stack_esp, mux(cond_263, wr_stack_esp, esp)))
    _esp_to_reg_53 = mux((cond_189 & cond_10), wr_stack_esp, mux((cond_202 & cond_22), wr_stack_esp, mux(cond_216, wr_stack_esp, _esp_to_reg_52)))
    _esp_to_reg_54 = mux(((cond_174 & (~cond_175)) & cond_176), wr_stack_esp, mux(cond_182, wr_stack_esp, _esp_to_reg_53))
    _esp_to_reg_55 = mux((cond_158 & cond_22), wr_stack_esp, mux((((cond_174 & cond_175) & (~cond_9)) & cond_176), wr_stack_esp, _esp_to_reg_54))
    _esp_to_reg_56 = mux(cond_135, wr_stack_esp, mux(cond_147, wr_stack_esp, mux(cond_149, wr_stack_esp, _esp_to_reg_55)))
    _esp_to_reg_57 = mux(cond_130, wr_stack_esp, mux(cond_131, wr_stack_esp, mux((cond_132 & cond_10), wr_stack_esp, _esp_to_reg_56)))
    _esp_to_reg_58 = mux(cond_96, wr_stack_esp, mux(cond_97, wr_stack_esp, mux((cond_124 & cond_10), wr_stack_esp, _esp_to_reg_57)))
    _esp_to_reg_59 = mux(cond_75, wr_stack_esp, mux(cond_80, wr_stack_esp, mux(cond_87, exe_buffer_shifted[159..128], _esp_to_reg_58)))
    _esp_to_reg_60 = mux(((cond_55 & cond_15) & cond_56), wr_new_stack_esp, mux((cond_65 & cond_10), wr_stack_esp, _esp_to_reg_59))
    _esp_to_reg_61 = mux(((cond_19 & cond_15) & cond_20), wr_new_stack_esp, mux((cond_21 & cond_22), wr_stack_esp, mux(cond_38, wr_stack_esp, _esp_to_reg_60)))
    _esp_to_reg_62 = mux((cond_11 & cond_10), wr_stack_esp, mux((cond_14 & cond_15), wr_new_stack_esp, _esp_to_reg_61))
    esp_to_reg <= mux((cond_8 & cond_10), wr_stack_esp, _esp_to_reg_62)
    _ebp_to_reg_63 = mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0xffff, width: 16), exe_buffer_shifted[191..176]), exe_buffer_shifted[207..176])
    _ebp_to_reg_64 = cat(
      mux(wr_operand_16bit, ebp[31..16], exe_buffer_shifted[159..144]), exe_buffer_shifted[143..128]
    )
    _ebp_to_reg_65 = mux(cond_135, cat(mux(wr_operand_16bit, ebp[31..16], result_push[31..16]), result_push[15..0]), mux(cond_240, _ebp_to_reg_63, mux((cond_263 & cond_264), _ebp_to_reg_64, ebp)))
    ebp_to_reg <= mux(cond_131, cat(mux(wr_operand_16bit, ebp[31..16], exe_buffer[31..16]), exe_buffer[15..0]), _ebp_to_reg_65)
    tr_rpl_to_reg <= mux(cond_240, glob_param_1[1..0], tr_rpl)
    fs_to_reg <= mux((cond_63 & cond_64), lit(0, width: 16), mux(cond_87, wr_IRET_to_v86_fs, mux(cond_240, task_fs, fs)))
    _gs_cache_to_reg_66 = cat(
      lit(0, width: 24), lit(0, width: 4), wr_IRET_to_v86_gs[15..12], wr_IRET_to_v86_gs[11..0],
      lit(0, width: 4), lit(0xffff, width: 16)
    )
    gs_cache_to_reg <= mux(cond_87, (lit(0xf30000000000, width: 64) | _gs_cache_to_reg_66), gs_cache)
    _oflag_to_reg_67 = mux(cond_272, oflag_arith, mux(cond_273, oflag_arith, mux((cond_274 & (~cond_5)), oflag_arith, oflag)))
    _oflag_to_reg_68 = mux(cond_145, oflag_arith, mux(cond_216, result2[11], mux(cond_240, task_eflags[11], _oflag_to_reg_67)))
    _oflag_to_reg_69 = mux((cond_136 & cond_105), result_signals[1], mux(cond_139, oflag_arith, mux(cond_142, wr_mult_overflow, _oflag_to_reg_68)))
    _oflag_to_reg_70 = mux((cond_129 & cond_5), lit(0, width: 1), mux((cond_129 & (~cond_5)), oflag_arith, mux(cond_133, wr_mult_overflow, _oflag_to_reg_69)))
    _oflag_to_reg_71 = mux((cond_102 & cond_105), result_signals[1], mux((cond_107 & cond_33), oflag_arith, _oflag_to_reg_70))
    _oflag_to_reg_72 = mux(cond_87, glob_param_3[11], mux(cond_89, glob_param_3[11], mux(cond_93, glob_param_5[11], _oflag_to_reg_71)))
    _oflag_to_reg_73 = mux(cond_37, oflag_arith, mux(cond_66, oflag_arith, mux(cond_82, glob_param_3[11], _oflag_to_reg_72)))
    oflag_to_reg <= mux(cond_0, oflag_arith, mux(cond_24, oflag_arith, mux((cond_32 & cond_33), oflag_arith, _oflag_to_reg_73)))
    ss_to_reg <= mux(cond_87, wr_IRET_to_v86_ss, mux(cond_240, task_ss, ss))
    _ebx_to_reg_74 = mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0xffff, width: 16), exe_buffer_shifted[255..240]), exe_buffer_shifted[271..240])
    _ebx_to_reg_75 = mux((cond_263 & cond_264), cat(mux(wr_operand_16bit, ebx[31..16], exe_buffer_shifted[95..80]), exe_buffer_shifted[79..64]), ebx)
    _ebx_to_reg_76 = mux((cond_164 & cond_166), lit(0, width: 32), mux((cond_164 & cond_275), lit(0, width: 32), mux(cond_240, _ebx_to_reg_74, _ebx_to_reg_75)))
    ebx_to_reg <= mux((cond_164 & cond_165), lit(0x756e6547, width: 32), _ebx_to_reg_76)
    _dflag_to_reg_77 = mux(cond_93, glob_param_5[10], mux(cond_216, result2[10], mux(cond_240, task_eflags[10], dflag)))
    _dflag_to_reg_78 = mux(cond_82, glob_param_3[10], mux(cond_87, glob_param_3[10], mux(cond_89, glob_param_3[10], _dflag_to_reg_77)))
    dflag_to_reg <= mux(cond_48, lit(0, width: 1), mux(cond_50, lit(1, width: 1), _dflag_to_reg_78))
    dr3_to_reg <= mux((cond_266 & cond_118), result2, dr3)
    dr2_to_reg <= mux((cond_266 & cond_117), result2, dr2)
    _acflag_to_reg_79 = mux((cond_93 & cond_83), glob_param_5[18], mux((cond_216 & cond_83), result2[18], mux(cond_240, task_eflags[18], acflag)))
    _acflag_to_reg_80 = mux((cond_82 & cond_83), glob_param_3[18], mux(cond_87, glob_param_3[18], mux((cond_89 & cond_83), glob_param_3[18], _acflag_to_reg_79)))
    acflag_to_reg <= mux(cond_60, lit(0, width: 1), _acflag_to_reg_80)
    cr0_mp_to_reg <= mux(cond_110, result2[1], mux((cond_113 & cond_114), result2[1], cr0_mp))
    cr0_wp_to_reg <= mux((cond_113 & cond_114), result2[16], cr0_wp)
    cr2_to_reg <= mux((cond_113 & cond_117), result2, cr2)
    cr3_to_reg <= mux((cond_113 & cond_118), result2, mux((cond_240 & cond_241), exe_buffer_shifted[463..432], cr3))
    dr1_to_reg <= mux((cond_266 & cond_267), result2, dr1)
    dr0_to_reg <= mux((cond_266 & cond_114), result2, dr0)
    ds_rpl_to_reg <= mux(cond_87, lit(3, width: 2), mux(cond_240, task_ds[1..0], ds_rpl))
    dr7_to_reg <= mux(cond_240, (dr7 & lit(0xfffffeaa, width: 32)), mux((cond_266 & cond_269), (result2 | lit(0x400, width: 32)), dr7))
    ds_cache_valid_to_reg <= mux((cond_63 & cond_64), lit(0, width: 1), mux(cond_87, lit(1, width: 1), mux(cond_240, lit(0, width: 1), ds_cache_valid)))
    cs_to_reg <= mux(cond_87, wr_IRET_to_v86_cs, mux(cond_240, task_cs, cs))
    cr0_am_to_reg <= mux((cond_113 & cond_114), result2[18], cr0_am)
    cs_cache_valid_to_reg <= mux(cond_87, lit(1, width: 1), mux(cond_240, lit(0, width: 1), cs_cache_valid))
    idtr_limit_to_reg <= mux(((cond_119 & cond_122) & cond_120), result2[15..0], idtr_limit)
    gdtr_base_to_reg <= mux(((cond_119 & cond_121) & (~cond_120)), mux(wr_operand_32bit, result2, cat(lit(0, width: 8), result2[23..0])), gdtr_base)
    cr0_ne_to_reg <= mux((cond_113 & cond_114), result2[5], cr0_ne)
    cr0_em_to_reg <= mux(cond_110, result2[2], mux((cond_113 & cond_114), result2[2], cr0_em))
    _fs_cache_to_reg_81 = cat(
      lit(0, width: 24), lit(0, width: 4), wr_IRET_to_v86_fs[15..12], wr_IRET_to_v86_fs[11..0],
      lit(0, width: 4), lit(0xffff, width: 16)
    )
    fs_cache_to_reg <= mux(cond_87, (lit(0xf30000000000, width: 64) | _fs_cache_to_reg_81), fs_cache)
    dr6_bd_to_reg <= mux((cond_266 & cond_268), result2[13], dr6_bd)
    idtr_base_to_reg <= mux(((cond_119 & cond_122) & (~cond_120)), mux(wr_operand_32bit, result2, cat(lit(0, width: 8), result2[23..0])), idtr_base)
    gs_to_reg <= mux((cond_63 & cond_64), lit(0, width: 16), mux(cond_87, wr_IRET_to_v86_gs, mux(cond_240, task_gs, gs)))
    ldtr_cache_to_reg <= mux((cond_242 & cond_243), glob_descriptor, ldtr_cache)
    _eax_to_reg_82 = mux(wr_is_8bit, cat(eax[31..8], result2[7..0]), mux(wr_operand_16bit, cat(eax[31..16], result2[15..0]), result2))
    _eax_to_reg_83 = cat(
      eax[31..16], sflag, zflag, lit(0, width: 1), aflag, lit(0, width: 1), pflag, lit(1, width: 1),
      cflag, eax[7..0]
    )
    _eax_to_reg_84 = mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0xffff, width: 16), exe_buffer_shifted[351..336]), exe_buffer_shifted[367..336])
    _eax_to_reg_85 = mux(cond_272, cat(eax[31..16], result[15..0]), mux(cond_273, cat(eax[31..16], result[15..0]), eax))
    _eax_to_reg_86 = mux((cond_263 & cond_264), cat(mux(wr_operand_16bit, eax[31..16], exe_buffer[31..16]), exe_buffer[15..0]), _eax_to_reg_85)
    _eax_to_reg_87 = mux((cond_223 & (~cond_224)), cat(eax[31..8], lit(0, width: 8)), mux(cond_240, _eax_to_reg_84, _eax_to_reg_86))
    _eax_to_reg_88 = mux((cond_214 & (~cond_83)), cat(eax[31..16], eax[7].replicate(8), eax[7..0]), mux((cond_223 & cond_224), cat(eax[31..8], lit(255, width: 8)), _eax_to_reg_87))
    _eax_to_reg_89 = mux(cond_213, _eax_to_reg_83, mux((cond_214 & cond_83), cat(eax[15].replicate(16), eax[15..0]), _eax_to_reg_88))
    _eax_to_reg_90 = mux((cond_164 & cond_275), lit(0, width: 32), mux((cond_167 & cond_168), _eax_to_reg_82, _eax_to_reg_89))
    _eax_to_reg_91 = mux((cond_164 & cond_165), lit(1, width: 32), mux((cond_164 & cond_166), lit(0x45b, width: 32), _eax_to_reg_90))
    _eax_to_reg_92 = mux((cond_152 & cond_33), _eax_to_reg_82, mux(cond_155, mux(wr_operand_16bit, cat(eax[31..16], result2[15..0]), result2), _eax_to_reg_91))
    _eax_to_reg_93 = mux((cond_142 & cond_134), mux((wr_is_8bit | wr_operand_16bit), cat(eax[31..16], result[15..0]), result), _eax_to_reg_92)
    _eax_to_reg_94 = mux((cond_133 & cond_134), mux((wr_is_8bit | wr_operand_16bit), cat(eax[31..16], result[15..0]), result), _eax_to_reg_93)
    _eax_to_reg_95 = mux(cond_100, mux((wr_is_8bit | wr_operand_16bit), cat(eax[31..16], result[15..0]), result), mux((cond_129 & (~cond_5)), _eax_to_reg_82, _eax_to_reg_94))
    eax_to_reg <= mux(cond_66, cat(eax[31..16], result[15..0]), _eax_to_reg_95)
    dr6_bs_to_reg <= mux((cond_266 & cond_268), result2[14], dr6_bs)
    _edi_to_reg_96 = mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0xffff, width: 16), exe_buffer_shifted[127..112]), exe_buffer_shifted[143..112])
    _edi_to_reg_97 = cat(
      mux(wr_operand_16bit, edi[31..16], exe_buffer_shifted[223..208]), exe_buffer_shifted[207..192]
    )
    _edi_to_reg_98 = mux(((cond_261 & cond_33) & (~cond_9)), wr_edi_final, mux((cond_263 & cond_264), _edi_to_reg_97, edi))
    _edi_to_reg_99 = mux((((cond_196 & (~cond_197)) & cond_33) & (~cond_9)), wr_edi_final, mux(cond_240, _edi_to_reg_96, _edi_to_reg_98))
    _edi_to_reg_100 = mux((cond_107 & cond_33), wr_edi_final, mux(((cond_192 & cond_33) & (~cond_9)), wr_edi_final, _edi_to_reg_99))
    edi_to_reg <= mux((cond_32 & cond_33), wr_edi_final, _edi_to_reg_100)
    dr6_bt_to_reg <= mux((cond_266 & cond_268), result2[15], dr6_bt)
    wr_task_rpl_to_reg <= mux(cond_179, cpl, mux(cond_240, task_cs[1..0], wr_task_rpl))
    _iopl_to_reg_101 = mux((cond_93 & cond_95), glob_param_5[13..12], mux((cond_216 & cond_217), result2[13..12], mux(cond_240, task_eflags[13..12], iopl)))
    _iopl_to_reg_102 = mux(cond_87, glob_param_3[13..12], mux((cond_89 & cond_91), glob_param_3[13..12], _iopl_to_reg_101))
    iopl_to_reg <= mux((cond_82 & cond_68), glob_param_3[13..12], _iopl_to_reg_102)
    ldtr_rpl_to_reg <= mux(cond_240, task_ldtr[1..0], ldtr_rpl)
    es_rpl_to_reg <= mux(cond_87, lit(3, width: 2), mux(cond_240, task_es[1..0], es_rpl))
    ldtr_cache_valid_to_reg <= mux(cond_240, lit(0, width: 1), mux((cond_242 & cond_243), lit(1, width: 1), ldtr_cache_valid))
    _es_cache_to_reg_103 = cat(
      lit(0, width: 24), lit(0, width: 4), wr_IRET_to_v86_es[15..12], wr_IRET_to_v86_es[11..0],
      lit(0, width: 4), lit(0xffff, width: 16)
    )
    es_cache_to_reg <= mux(cond_87, (lit(0xf30000000000, width: 64) | _es_cache_to_reg_103), es_cache)
    _iflag_to_reg_104 = mux(cond_219, lit(0, width: 1), mux(cond_220, lit(1, width: 1), mux(cond_240, task_eflags[9], iflag)))
    _iflag_to_reg_105 = mux((cond_93 & cond_94), glob_param_5[9], mux((cond_216 & cond_218), result2[9], _iflag_to_reg_104))
    _iflag_to_reg_106 = mux(cond_82, glob_param_3[9], mux(cond_87, glob_param_3[9], mux((cond_89 & cond_90), glob_param_3[9], _iflag_to_reg_105)))
    _iflag_to_reg_107 = mux(cond_63, mux((glob_param_3[20] == lit(0, width: 1)), lit(0, width: 1), iflag), _iflag_to_reg_106)
    _iflag_to_reg_108 = mux(cond_62, mux((glob_param_1[20] == lit(0, width: 1)), lit(0, width: 1), iflag), _iflag_to_reg_107)
    iflag_to_reg <= mux(cond_60, lit(0, width: 1), _iflag_to_reg_108)
    _sflag_to_reg_109 = mux(cond_272, sflag_result, mux(cond_273, sflag_result, mux((cond_274 & (~cond_5)), sflag_result, sflag)))
    _sflag_to_reg_110 = mux(cond_145, sflag_result, mux(cond_216, result2[7], mux(cond_240, task_eflags[7], _sflag_to_reg_109)))
    _sflag_to_reg_111 = mux((cond_136 & cond_104), sflag_result, mux(cond_139, sflag_result, mux(cond_142, sflag_result, _sflag_to_reg_110)))
    _sflag_to_reg_112 = mux((cond_129 & cond_5), lit(0, width: 1), mux((cond_129 & (~cond_5)), sflag_result, mux(cond_133, sflag_result, _sflag_to_reg_111)))
    _sflag_to_reg_113 = mux((cond_102 & cond_104), sflag_result, mux((cond_107 & cond_33), sflag_result, _sflag_to_reg_112))
    _sflag_to_reg_114 = mux(cond_87, glob_param_3[7], mux(cond_89, glob_param_3[7], mux(cond_93, glob_param_5[7], _sflag_to_reg_113)))
    _sflag_to_reg_115 = mux(cond_51, eax[15], mux(cond_66, sflag_result, mux(cond_82, glob_param_3[7], _sflag_to_reg_114)))
    _sflag_to_reg_116 = mux(cond_24, sflag_result, mux((cond_32 & cond_33), sflag_result, mux(cond_37, sflag_result, _sflag_to_reg_115)))
    sflag_to_reg <= mux(cond_0, sflag_result, _sflag_to_reg_116)
    _edx_to_reg_117 = mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0xffff, width: 16), exe_buffer_shifted[287..272]), exe_buffer_shifted[303..272])
    _edx_to_reg_118 = mux((cond_263 & cond_264), cat(mux(wr_operand_16bit, edx[31..16], exe_buffer_shifted[63..48]), exe_buffer_shifted[47..32]), edx)
    _edx_to_reg_119 = mux((cond_215 & (~cond_83)), cat(edx[31..16], eax[15].replicate(16)), mux(cond_240, _edx_to_reg_117, _edx_to_reg_118))
    _edx_to_reg_120 = mux((cond_164 & cond_275), lit(0, width: 32), mux((cond_215 & cond_83), eax[31].replicate(32), _edx_to_reg_119))
    _edx_to_reg_121 = mux((cond_164 & cond_165), lit(0x49656e69, width: 32), mux((cond_164 & cond_166), lit(0, width: 32), _edx_to_reg_120))
    _edx_to_reg_122 = mux(((cond_142 & cond_134) & cond_101), mux(wr_operand_16bit, cat(edx[31..16], result[31..16]), result2), _edx_to_reg_121)
    _edx_to_reg_123 = mux(((cond_133 & cond_134) & cond_101), mux(wr_operand_16bit, cat(edx[31..16], result[31..16]), result2), _edx_to_reg_122)
    edx_to_reg <= mux((cond_100 & cond_101), mux(wr_operand_16bit, cat(edx[31..16], result[31..16]), result2), _edx_to_reg_123)
    _vmflag_to_reg_124 = mux(cond_63, lit(0, width: 1), mux(cond_87, glob_param_3[17], mux(cond_240, task_eflags[17], vmflag)))
    vmflag_to_reg <= mux(cond_62, lit(0, width: 1), _vmflag_to_reg_124)
    gs_rpl_to_reg <= mux(cond_87, lit(3, width: 2), mux(cond_240, task_gs[1..0], gs_rpl))
    ds_to_reg <= mux((cond_63 & cond_64), lit(0, width: 16), mux(cond_87, wr_IRET_to_v86_ds, mux(cond_240, task_ds, ds)))
    _ds_cache_to_reg_125 = cat(
      lit(0, width: 24), lit(0, width: 4), wr_IRET_to_v86_ds[15..12], wr_IRET_to_v86_ds[11..0],
      lit(0, width: 4), lit(0xffff, width: 16)
    )
    ds_cache_to_reg <= mux(cond_87, (lit(0xf30000000000, width: 64) | _ds_cache_to_reg_125), ds_cache)
    _rflag_to_reg_126 = mux((cond_93 & cond_83), glob_param_5[16], mux((cond_216 & cond_83), result2[16], mux(cond_240, task_eflags[16], rflag)))
    _rflag_to_reg_127 = mux((cond_82 & cond_83), glob_param_3[16], mux(cond_87, glob_param_3[16], mux((cond_89 & cond_83), glob_param_3[16], _rflag_to_reg_126)))
    rflag_to_reg <= mux(cond_60, lit(0, width: 1), mux(cond_62, lit(0, width: 1), mux(cond_63, lit(0, width: 1), _rflag_to_reg_127)))
    _esi_to_reg_128 = mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0xffff, width: 16), exe_buffer_shifted[159..144]), exe_buffer_shifted[175..144])
    _esi_to_reg_129 = cat(
      mux(wr_operand_16bit, esi[31..16], exe_buffer_shifted[191..176]), exe_buffer_shifted[175..160]
    )
    _esi_to_reg_130 = mux(((cond_261 & cond_33) & (~cond_9)), wr_esi_final, mux((cond_263 & cond_264), _esi_to_reg_129, esi))
    _esi_to_reg_131 = mux((((cond_199 & (~cond_200)) & cond_33) & (~cond_201)), wr_esi_final, mux(cond_240, _esi_to_reg_128, _esi_to_reg_130))
    esi_to_reg <= mux((cond_107 & cond_33), wr_esi_final, mux((cond_152 & cond_33), wr_esi_final, _esi_to_reg_131))
    _ss_cache_to_reg_132 = cat(
      lit(0, width: 24), lit(0, width: 4), wr_IRET_to_v86_ss[15..12], wr_IRET_to_v86_ss[11..0],
      lit(0, width: 4), lit(0xffff, width: 16)
    )
    ss_cache_to_reg <= mux(cond_87, (lit(0xf30000000000, width: 64) | _ss_cache_to_reg_132), ss_cache)
    gs_cache_valid_to_reg <= mux((cond_63 & cond_64), lit(0, width: 1), mux(cond_87, lit(1, width: 1), mux(cond_240, lit(0, width: 1), gs_cache_valid)))
    es_cache_valid_to_reg <= mux((cond_63 & cond_64), lit(0, width: 1), mux(cond_87, lit(1, width: 1), mux(cond_240, lit(0, width: 1), es_cache_valid)))
    _ntflag_to_reg_133 = (task_eflags[14] | ((glob_param_1[17..16] == lit(2, width: 2)) | (glob_param_1[17..16] == lit(1, width: 2))))
    _ntflag_to_reg_134 = mux(cond_93, glob_param_5[14], mux(cond_216, result2[14], mux(cond_240, _ntflag_to_reg_133, ntflag)))
    _ntflag_to_reg_135 = mux(cond_82, glob_param_3[14], mux(cond_87, glob_param_3[14], mux(cond_89, glob_param_3[14], _ntflag_to_reg_134)))
    ntflag_to_reg <= mux(cond_62, lit(0, width: 1), mux(cond_63, lit(0, width: 1), _ntflag_to_reg_135))
    cr0_pg_to_reg <= mux((cond_113 & cond_114), result2[31], cr0_pg)
    _tflag_to_reg_136 = mux(cond_89, glob_param_3[8], mux(cond_93, glob_param_5[8], mux(cond_216, result2[8], mux(cond_240, task_eflags[8], tflag))))
    _tflag_to_reg_137 = mux(cond_63, lit(0, width: 1), mux(cond_82, glob_param_3[8], mux(cond_87, glob_param_3[8], _tflag_to_reg_136)))
    tflag_to_reg <= mux(cond_60, lit(0, width: 1), mux(cond_62, lit(0, width: 1), _tflag_to_reg_137))
    _cr0_ts_to_reg_138 = mux((cond_113 & cond_114), result2[3], mux(cond_146, lit(0, width: 1), mux(cond_240, lit(1, width: 1), cr0_ts)))
    cr0_ts_to_reg <= mux(cond_110, result2[3], _cr0_ts_to_reg_138)
    _aflag_to_reg_139 = mux(cond_272, result_signals[1], mux(cond_273, result_signals[1], mux((cond_274 & (~cond_5)), aflag_arith, aflag)))
    _aflag_to_reg_140 = mux(cond_145, aflag_arith, mux(cond_216, result2[4], mux(cond_240, task_eflags[4], _aflag_to_reg_139)))
    _aflag_to_reg_141 = mux((cond_136 & cond_104), aflag_arith, mux(cond_139, aflag_arith, mux(cond_142, lit(0, width: 1), _aflag_to_reg_140)))
    _aflag_to_reg_142 = mux((cond_129 & cond_5), lit(0, width: 1), mux((cond_129 & (~cond_5)), aflag_arith, mux(cond_133, lit(0, width: 1), _aflag_to_reg_141)))
    _aflag_to_reg_143 = mux((cond_102 & cond_104), aflag_arith, mux((cond_107 & cond_33), aflag_arith, _aflag_to_reg_142))
    _aflag_to_reg_144 = mux(cond_87, glob_param_3[4], mux(cond_89, glob_param_3[4], mux(cond_93, glob_param_5[4], _aflag_to_reg_143)))
    _aflag_to_reg_145 = mux(cond_51, eax[12], mux(cond_66, aflag_arith, mux(cond_82, glob_param_3[4], _aflag_to_reg_144)))
    _aflag_to_reg_146 = mux(cond_24, aflag_arith, mux((cond_32 & cond_33), aflag_arith, mux(cond_37, aflag_arith, _aflag_to_reg_145)))
    aflag_to_reg <= mux(cond_0, aflag_arith, _aflag_to_reg_146)
    _ecx_to_reg_147 = mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0xffff, width: 16), exe_buffer_shifted[319..304]), exe_buffer_shifted[335..304])
    _ecx_to_reg_148 = mux((cond_263 & cond_264), cat(mux(wr_operand_16bit, ecx[31..16], exe_buffer_shifted[31..16]), exe_buffer_shifted[15..0]), ecx)
    _ecx_to_reg_149 = mux(cond_240, _ecx_to_reg_147, mux((((cond_261 & cond_33) & (~cond_9)) & cond_34), wr_ecx_final, _ecx_to_reg_148))
    _ecx_to_reg_150 = mux(((((cond_199 & (~cond_200)) & cond_33) & (~cond_201)) & cond_34), wr_ecx_final, _ecx_to_reg_149)
    _ecx_to_reg_151 = mux(((((cond_196 & (~cond_197)) & cond_33) & (~cond_9)) & cond_34), wr_ecx_final, _ecx_to_reg_150)
    _ecx_to_reg_152 = mux((cond_164 & cond_275), lit(0, width: 32), mux((((cond_192 & cond_33) & (~cond_9)) & cond_34), wr_ecx_final, _ecx_to_reg_151))
    _ecx_to_reg_153 = mux((cond_164 & cond_165), lit(0x6c65746e, width: 32), mux((cond_164 & cond_166), lit(0, width: 32), _ecx_to_reg_152))
    _ecx_to_reg_154 = mux((cond_143 & (~cond_144)), wr_ecx_minus_1, mux(((cond_152 & cond_33) & cond_34), wr_ecx_final, _ecx_to_reg_153))
    _ecx_to_reg_155 = mux(((cond_107 & cond_33) & cond_34), wr_ecx_final, mux((cond_143 & cond_144), cat(ecx[31..16], wr_ecx_minus_1[15..0]), _ecx_to_reg_154))
    ecx_to_reg <= mux(((cond_32 & cond_33) & cond_34), wr_ecx_final, _ecx_to_reg_155)
    cr0_pe_to_reg <= mux(cond_110, (cr0_pe | result2[0]), mux((cond_113 & cond_114), result2[0], cr0_pe))
    ss_cache_valid_to_reg <= mux(cond_87, lit(1, width: 1), mux(cond_240, lit(0, width: 1), ss_cache_valid))
    _pflag_to_reg_156 = mux(cond_272, pflag_result, mux(cond_273, pflag_result, mux((cond_274 & (~cond_5)), pflag_result, pflag)))
    _pflag_to_reg_157 = mux(cond_145, pflag_result, mux(cond_216, result2[2], mux(cond_240, task_eflags[2], _pflag_to_reg_156)))
    _pflag_to_reg_158 = mux((cond_136 & cond_104), pflag_result, mux(cond_139, pflag_result, mux(cond_142, pflag_result, _pflag_to_reg_157)))
    _pflag_to_reg_159 = mux((cond_129 & cond_5), lit(1, width: 1), mux((cond_129 & (~cond_5)), pflag_result, mux(cond_133, pflag_result, _pflag_to_reg_158)))
    _pflag_to_reg_160 = mux((cond_102 & cond_104), pflag_result, mux((cond_107 & cond_33), pflag_result, _pflag_to_reg_159))
    _pflag_to_reg_161 = mux(cond_87, glob_param_3[2], mux(cond_89, glob_param_3[2], mux(cond_93, glob_param_5[2], _pflag_to_reg_160)))
    _pflag_to_reg_162 = mux(cond_51, eax[10], mux(cond_66, pflag_result, mux(cond_82, glob_param_3[2], _pflag_to_reg_161)))
    _pflag_to_reg_163 = mux(cond_24, pflag_result, mux((cond_32 & cond_33), pflag_result, mux(cond_37, pflag_result, _pflag_to_reg_162)))
    pflag_to_reg <= mux(cond_0, pflag_result, _pflag_to_reg_163)
    dr6_breakpoints_to_reg <= mux((cond_266 & cond_268), result2[3..0], dr6_breakpoints)
    cs_rpl_to_reg <= mux(cond_87, lit(3, width: 2), mux(cond_240, lit(3, width: 2), mux((cond_244 & cond_245), wr_task_rpl, cs_rpl)))
    es_to_reg <= mux((cond_63 & cond_64), lit(0, width: 16), mux(cond_87, wr_IRET_to_v86_es, mux(cond_240, task_es, es)))
    _cflag_to_reg_164 = mux(cond_272, result_signals[1], mux(cond_273, result_signals[0], mux((cond_274 & (~cond_5)), cflag_arith, cflag)))
    _cflag_to_reg_165 = mux(cond_145, cflag_arith, mux(cond_216, result2[0], mux(cond_240, task_eflags[0], _cflag_to_reg_164)))
    _cflag_to_reg_166 = mux((cond_136 & cond_105), result_signals[0], mux(cond_139, cflag_arith, mux(cond_142, wr_mult_overflow, _cflag_to_reg_165)))
    _cflag_to_reg_167 = mux((cond_129 & cond_5), lit(0, width: 1), mux((cond_129 & (~cond_5)), cflag_arith, mux(cond_133, wr_mult_overflow, _cflag_to_reg_166)))
    _cflag_to_reg_168 = mux((cond_102 & cond_105), result_signals[0], mux((cond_107 & cond_33), cflag_arith, _cflag_to_reg_167))
    _cflag_to_reg_169 = mux(cond_87, glob_param_3[0], mux(cond_89, glob_param_3[0], mux(cond_93, glob_param_5[0], _cflag_to_reg_168)))
    _cflag_to_reg_170 = mux(cond_66, cflag_arith, mux(cond_78, result_signals[0], mux(cond_82, glob_param_3[0], _cflag_to_reg_169)))
    _cflag_to_reg_171 = mux(cond_46, lit(0, width: 1), mux(cond_47, (~cflag), mux(cond_49, lit(1, width: 1), mux(cond_51, eax[8], _cflag_to_reg_170))))
    cflag_to_reg <= mux(cond_0, cflag_arith, mux(cond_24, cflag_arith, mux((cond_32 & cond_33), cflag_arith, _cflag_to_reg_171)))
    _idflag_to_reg_172 = mux((cond_93 & cond_83), glob_param_5[21], mux((cond_216 & cond_83), result2[21], mux(cond_240, task_eflags[21], idflag)))
    idflag_to_reg <= mux((cond_82 & cond_83), glob_param_3[21], mux(cond_87, glob_param_3[21], mux((cond_89 & cond_83), glob_param_3[21], _idflag_to_reg_172)))
    _wr_make_esp_commit_173 = mux(cond_182, lit(1, width: 1), mux(cond_240, lit(1, width: 1), mux(cond_255, lit(1, width: 1), (cond_263 & cond_264))))
    _wr_make_esp_commit_174 = mux(((cond_174 & cond_175) & (~cond_9)), lit(1, width: 1), mux((cond_174 & (~cond_175)), lit(1, width: 1), _wr_make_esp_commit_173))
    _wr_make_esp_commit_175 = mux((cond_124 & cond_127), lit(1, width: 1), mux(cond_131, lit(1, width: 1), mux(cond_149, lit(1, width: 1), _wr_make_esp_commit_174)))
    _wr_make_esp_commit_176 = mux(cond_82, lit(1, width: 1), mux((cond_98 & cond_99), lit(1, width: 1), _wr_make_esp_commit_175))
    _wr_make_esp_commit_177 = mux(cond_62, lit(1, width: 1), mux(cond_63, lit(1, width: 1), mux(cond_76, lit(1, width: 1), _wr_make_esp_commit_176)))
    wr_make_esp_commit <= mux(cond_12, lit(1, width: 1), mux(cond_60, lit(1, width: 1), _wr_make_esp_commit_177))
    _wr_glob_param_3_value_178 = mux(glob_descriptor[43..40].ule(lit(3, width: 4)), glob_param_3, (glob_param_3 | lit(0x20000, width: 32)))
    wr_glob_param_3_value <= mux(cond_240, _wr_glob_param_3_value_178, lit(0, width: 32))
    _wr_seg_sel_179 = (((wr_cmd == lit(4, width: 7)) | (wr_cmd == lit(87, width: 7))) | (wr_cmd == lit(88, width: 7)))
    _wr_seg_sel_180 = mux((_wr_seg_sel_179 | (wr_cmd == lit(29, width: 7))), cat(glob_param_1[15..2], cpl), glob_param_1[15..0])
    _wr_seg_sel_181 = mux(cond_180, glob_param_1[15..0], mux((cond_244 & cond_251), glob_param_1[15..0], lit(0, width: 16)))
    _wr_seg_sel_182 = mux(cond_177, cat(glob_param_1[15..2], glob_descriptor[46..45]), mux(cond_179, glob_param_1[15..0], _wr_seg_sel_181))
    wr_seg_sel <= mux(cond_67, glob_param_1[15..0], mux((cond_70 & cond_71), glob_param_1[15..0], mux(cond_174, _wr_seg_sel_180, _wr_seg_sel_182)))
    wr_exception_finished <= mux(cond_60, lit(1, width: 1), mux(cond_62, lit(1, width: 1), mux(cond_63, lit(1, width: 1), cond_255)))
    wr_seg_cache_mask <= mux((cond_67 & cond_68), lit(0xdf6f000000ffff, width: 64), lit(0, width: 64))
    _write_seg_cache_183 = mux((cond_180 & (~cond_181)), lit(1, width: 1), mux(((cond_244 & cond_246) & (~cond_9)), lit(1, width: 1), (cond_244 & cond_251)))
    _write_seg_cache_184 = mux((cond_179 & (~cond_175)), lit(1, width: 1), mux(((cond_180 & cond_181) & (~cond_9)), lit(1, width: 1), _write_seg_cache_183))
    _write_seg_cache_185 = mux((cond_177 & (~cond_175)), lit(1, width: 1), mux(((cond_179 & cond_175) & (~cond_9)), lit(1, width: 1), _write_seg_cache_184))
    _write_seg_cache_186 = mux((cond_174 & (~cond_175)), lit(1, width: 1), mux(((cond_177 & cond_175) & (~cond_9)), lit(1, width: 1), _write_seg_cache_185))
    _write_seg_cache_187 = mux(((cond_70 & cond_71) & cond_74), lit(1, width: 1), mux(((cond_174 & cond_175) & (~cond_9)), lit(1, width: 1), _write_seg_cache_186))
    _write_seg_cache_188 = mux((cond_67 & cond_69), lit(1, width: 1), mux((((cond_70 & cond_71) & cond_72) & (~cond_9)), lit(1, width: 1), _write_seg_cache_187))
    write_seg_cache <= mux((cond_67 & cond_64), lit(1, width: 1), mux((cond_67 & cond_68), lit(1, width: 1), _write_seg_cache_188))
    _wr_seg_rpl_189 = mux(cond_180, glob_param_1[1..0], mux(((cond_244 & cond_251) & cond_64), lit(3, width: 2), lit(0, width: 2)))
    _wr_seg_rpl_190 = mux(cond_174, mux((_wr_seg_sel_179 | (wr_cmd == lit(29, width: 7))), cpl, glob_param_1[1..0]), mux(cond_177, glob_descriptor[46..45], mux(cond_179, glob_param_1[1..0], _wr_seg_rpl_189)))
    _wr_seg_rpl_191 = mux((cond_67 & cond_69), glob_param_1[1..0], mux((cond_70 & cond_71), glob_param_1[1..0], _wr_seg_rpl_190))
    wr_seg_rpl <= mux((cond_67 & cond_64), lit(3, width: 2), mux((cond_67 & cond_68), lit(0, width: 2), _wr_seg_rpl_191))
    wr_debug_trap_clear <= mux(cond_57, lit(1, width: 1), cond_225)
    write_length_word <= mux(cond_23, lit(1, width: 1), mux(cond_39, lit(1, width: 1), mux(cond_109, lit(1, width: 1), (cond_258 & cond_259))))
    wr_validate_seg_regs <= cond_182
    wr_glob_param_3_set <= cond_240
    _wr_waiting_192 = mux(((cond_253 & cond_254) & cond_9), lit(1, width: 1), mux((cond_258 & cond_9), lit(1, width: 1), ((cond_261 & cond_33) & cond_9)))
    _wr_waiting_193 = mux(((cond_238 & cond_239) & cond_9), lit(1, width: 1), mux(((cond_244 & cond_246) & cond_9), lit(1, width: 1), _wr_waiting_192))
    _wr_waiting_194 = mux(((cond_232 & cond_233) & cond_9), lit(1, width: 1), mux(((cond_234 & cond_235) & cond_9), lit(1, width: 1), _wr_waiting_193))
    _wr_waiting_195 = mux((cond_230 & cond_9), lit(1, width: 1), mux((cond_231 & cond_9), lit(1, width: 1), _wr_waiting_194))
    _wr_waiting_196 = mux((cond_212 & cond_1), lit(1, width: 1), mux(((cond_227 & cond_228) & cond_9), lit(1, width: 1), _wr_waiting_195))
    _wr_waiting_197 = mux((cond_202 & cond_9), lit(1, width: 1), mux(((cond_210 & cond_211) & cond_201), lit(1, width: 1), _wr_waiting_196))
    _wr_waiting_198 = mux((((cond_196 & (~cond_197)) & cond_33) & cond_9), lit(1, width: 1), mux((((cond_199 & (~cond_200)) & cond_33) & cond_201), lit(1, width: 1), _wr_waiting_197))
    _wr_waiting_199 = mux((cond_189 & cond_9), lit(1, width: 1), mux(((cond_192 & cond_33) & cond_9), lit(1, width: 1), _wr_waiting_198))
    _wr_waiting_200 = mux(((cond_179 & cond_175) & cond_9), lit(1, width: 1), mux(((cond_180 & cond_181) & cond_9), lit(1, width: 1), _wr_waiting_199))
    _wr_waiting_201 = mux(((cond_174 & cond_175) & cond_9), lit(1, width: 1), mux(((cond_177 & cond_175) & cond_9), lit(1, width: 1), _wr_waiting_200))
    _wr_waiting_202 = mux((cond_158 & cond_9), lit(1, width: 1), mux((cond_169 & cond_1), lit(1, width: 1), _wr_waiting_201))
    _wr_waiting_203 = mux((cond_139 & cond_140), lit(1, width: 1), mux((cond_156 & cond_1), lit(1, width: 1), _wr_waiting_202))
    _wr_waiting_204 = mux((cond_132 & cond_9), lit(1, width: 1), mux(((cond_136 & cond_103) & cond_1), lit(1, width: 1), _wr_waiting_203))
    _wr_waiting_205 = mux(((cond_129 & cond_5) & cond_1), lit(1, width: 1), mux((cond_130 & cond_9), lit(1, width: 1), _wr_waiting_204))
    _wr_waiting_206 = mux((cond_124 & cond_9), lit(1, width: 1), mux((cond_128 & cond_1), lit(1, width: 1), _wr_waiting_205))
    _wr_waiting_207 = mux(((cond_102 & cond_103) & cond_1), lit(1, width: 1), mux((cond_109 & cond_1), lit(1, width: 1), _wr_waiting_206))
    _wr_waiting_208 = mux(((cond_78 & cond_79) & cond_1), lit(1, width: 1), mux((cond_98 & cond_1), lit(1, width: 1), _wr_waiting_207))
    _wr_waiting_209 = mux((cond_65 & cond_9), lit(1, width: 1), mux((((cond_70 & cond_71) & cond_72) & cond_9), lit(1, width: 1), _wr_waiting_208))
    _wr_waiting_210 = mux((cond_54 & cond_9), lit(1, width: 1), mux((cond_55 & cond_9), lit(1, width: 1), _wr_waiting_209))
    _wr_waiting_211 = mux((cond_37 & cond_1), lit(1, width: 1), mux(((cond_39 & cond_5) & cond_1), lit(1, width: 1), _wr_waiting_210))
    _wr_waiting_212 = mux((cond_23 & cond_1), lit(1, width: 1), mux((cond_24 & cond_1), lit(1, width: 1), _wr_waiting_211))
    _wr_waiting_213 = mux((cond_19 & cond_9), lit(1, width: 1), mux((cond_21 & cond_9), lit(1, width: 1), _wr_waiting_212))
    _wr_waiting_214 = mux((cond_14 & cond_9), lit(1, width: 1), mux((cond_18 & cond_9), lit(1, width: 1), _wr_waiting_213))
    _wr_waiting_215 = mux((cond_8 & cond_9), lit(1, width: 1), mux((cond_11 & cond_9), lit(1, width: 1), _wr_waiting_214))
    wr_waiting <= mux((cond_0 & cond_1), lit(1, width: 1), _wr_waiting_215)
    wr_inhibit_interrupts_and_debug <= mux((cond_44 & cond_45), lit(1, width: 1), (cond_76 & cond_77))
    _write_system_word_216 = mux((cond_232 & cond_233), (tr_cache[43..40].ule(lit(3, width: 4)) | (wr_cmdex > lit(7, width: 4))), (cond_234 & cond_235))
    write_system_word <= mux(cond_230, tr_cache[43..40].ule(lit(3, width: 4)), mux(cond_231, tr_cache[43..40].ule(lit(3, width: 4)), _write_system_word_216))
    _wr_new_push_ss_fault_check_217 = mux(cond_18, lit(1, width: 1), mux(cond_19, lit(1, width: 1), mux(cond_54, lit(1, width: 1), cond_55)))
    wr_new_push_ss_fault_check <= mux(cond_14, lit(1, width: 1), _wr_new_push_ss_fault_check_217)
    _write_system_dword_218 = mux((cond_232 & cond_233), ((tr_cache[43..40] > lit(3, width: 4)) & wr_cmdex.ule(lit(7, width: 4))), lit(0, width: 1))
    write_system_dword <= mux(cond_230, (tr_cache[43..40] > lit(3, width: 4)), mux(cond_231, (tr_cache[43..40] > lit(3, width: 4)), _write_system_dword_218))
    _wr_req_reset_pr_219 = mux(cond_178, lit(1, width: 1), mux(cond_182, lit(1, width: 1), mux(cond_204, lit(1, width: 1), cond_255)))
    _wr_req_reset_pr_220 = mux((cond_143 & cond_5), lit(1, width: 1), mux(cond_149, lit(1, width: 1), _wr_req_reset_pr_219))
    _wr_req_reset_pr_221 = mux(cond_89, lit(1, width: 1), mux(cond_110, lit(1, width: 1), mux(cond_113, lit(1, width: 1), _wr_req_reset_pr_220)))
    _wr_req_reset_pr_222 = mux(cond_63, lit(1, width: 1), mux(cond_82, lit(1, width: 1), mux(cond_88, lit(1, width: 1), _wr_req_reset_pr_221)))
    _wr_req_reset_pr_223 = mux(cond_38, lit(1, width: 1), mux(cond_60, lit(1, width: 1), mux(cond_62, lit(1, width: 1), _wr_req_reset_pr_222)))
    wr_req_reset_pr <= mux((cond_4 & cond_5), lit(1, width: 1), mux(cond_12, lit(1, width: 1), mux((cond_25 & cond_5), lit(1, width: 1), _wr_req_reset_pr_223)))
    _write_seg_sel_224 = mux((cond_179 & (~cond_175)), lit(1, width: 1), mux(((cond_180 & cond_181) & (~cond_9)), lit(1, width: 1), (cond_180 & (~cond_181))))
    _write_seg_sel_225 = mux((cond_177 & (~cond_175)), lit(1, width: 1), mux(((cond_179 & cond_175) & (~cond_9)), lit(1, width: 1), _write_seg_sel_224))
    _write_seg_sel_226 = mux((cond_174 & (~cond_175)), lit(1, width: 1), mux(((cond_177 & cond_175) & (~cond_9)), lit(1, width: 1), _write_seg_sel_225))
    _write_seg_sel_227 = mux(((cond_70 & cond_71) & cond_74), lit(1, width: 1), mux(((cond_174 & cond_175) & (~cond_9)), lit(1, width: 1), _write_seg_sel_226))
    _write_seg_sel_228 = mux((cond_67 & cond_69), lit(1, width: 1), mux((((cond_70 & cond_71) & cond_72) & (~cond_9)), lit(1, width: 1), _write_seg_sel_227))
    write_seg_sel <= mux((cond_67 & cond_64), lit(1, width: 1), mux((cond_67 & cond_68), lit(1, width: 1), _write_seg_sel_228))
    _wr_glob_param_1_set_229 = mux(((cond_244 & cond_252) & cond_248), lit(1, width: 1), mux(((cond_244 & cond_252) & cond_249), lit(1, width: 1), ((cond_244 & cond_252) & cond_250)))
    _wr_glob_param_1_set_230 = mux(((cond_244 & cond_252) & cond_245), lit(1, width: 1), mux(((cond_244 & cond_252) & cond_247), lit(1, width: 1), _wr_glob_param_1_set_229))
    _wr_glob_param_1_set_231 = mux(((cond_244 & cond_251) & cond_249), lit(1, width: 1), mux(((cond_244 & cond_251) & cond_250), lit(1, width: 1), _wr_glob_param_1_set_230))
    _wr_glob_param_1_set_232 = mux(((cond_244 & cond_251) & cond_247), lit(1, width: 1), mux(((cond_244 & cond_251) & cond_248), lit(1, width: 1), _wr_glob_param_1_set_231))
    _wr_glob_param_1_set_233 = mux((((cond_244 & cond_246) & (~cond_9)) & cond_250), lit(1, width: 1), mux(((cond_244 & cond_251) & cond_245), lit(1, width: 1), _wr_glob_param_1_set_232))
    _wr_glob_param_1_set_234 = mux((((cond_244 & cond_246) & (~cond_9)) & cond_249), lit(1, width: 1), _wr_glob_param_1_set_233)
    _wr_glob_param_1_set_235 = mux((((cond_244 & cond_246) & (~cond_9)) & cond_248), lit(1, width: 1), _wr_glob_param_1_set_234)
    _wr_glob_param_1_set_236 = mux((((cond_244 & cond_246) & (~cond_9)) & cond_247), lit(1, width: 1), _wr_glob_param_1_set_235)
    _wr_glob_param_1_set_237 = mux((((cond_244 & cond_246) & (~cond_9)) & cond_245), lit(1, width: 1), _wr_glob_param_1_set_236)
    wr_glob_param_1_set <= mux(cond_240, lit(1, width: 1), mux(cond_242, lit(1, width: 1), _wr_glob_param_1_set_237))
    wr_glob_param_4_set <= cond_240
    _write_stack_virtual_238 = mux((cond_189 & cond_10), lit(1, width: 1), mux((cond_202 & cond_10), lit(1, width: 1), ((cond_253 & cond_254) & cond_10)))
    _write_stack_virtual_239 = mux((cond_132 & cond_10), lit(1, width: 1), mux((cond_158 & cond_10), lit(1, width: 1), _write_stack_virtual_238))
    _write_stack_virtual_240 = mux((cond_124 & cond_10), lit(1, width: 1), mux((cond_130 & cond_10), lit(1, width: 1), _write_stack_virtual_239))
    _write_stack_virtual_241 = mux((cond_21 & cond_10), lit(1, width: 1), mux((cond_65 & cond_10), lit(1, width: 1), _write_stack_virtual_240))
    write_stack_virtual <= mux((cond_8 & cond_10), lit(1, width: 1), mux((cond_11 & cond_10), lit(1, width: 1), _write_stack_virtual_241))
    wr_exception_external_set <= cond_161
    _wr_system_linear_242 = mux((cond_232 & cond_233), wr_task_switch_linear, mux((cond_234 & cond_235), glob_desc_base, lit(0, width: 32)))
    wr_system_linear <= mux(cond_230, wr_task_switch_linear, mux(cond_231, wr_task_switch_linear, _wr_system_linear_242))
    wr_int_soft_int_ib <= cond_159
    _wr_error_code_243 = mux(cond_55, mux((glob_param_1[1..0] != cpl), cat(glob_param_1[15..2], lit(0, width: 2)), lit(0, width: 16)), lit(0, width: 16))
    _wr_error_code_244 = mux(cond_54, mux((glob_param_1[1..0] != cpl), cat(glob_param_1[15..2], lit(0, width: 2)), lit(0, width: 16)), _wr_error_code_243)
    _wr_error_code_245 = mux(cond_19, mux((glob_param_1[1..0] != cpl), cat(glob_param_1[15..2], lit(0, width: 2)), lit(0, width: 16)), _wr_error_code_244)
    _wr_error_code_246 = mux(cond_18, mux((glob_param_1[1..0] != cpl), cat(glob_param_1[15..2], lit(0, width: 2)), lit(0, width: 16)), _wr_error_code_245)
    wr_error_code <= mux(cond_14, mux((ss[1..0] != cpl), cat(ss[15..2], lit(0, width: 2)), lit(0, width: 16)), _wr_error_code_246)
    write_string_es_virtual <= mux(((cond_192 & cond_33) & cond_193), lit(1, width: 1), mux(((cond_196 & (~cond_197)) & cond_33), lit(1, width: 1), ((cond_261 & cond_33) & cond_193)))
    _write_system_touch_247 = mux((cond_179 & cond_175), lit(1, width: 1), mux((cond_180 & cond_181), lit(1, width: 1), (cond_244 & cond_246)))
    _write_system_touch_248 = mux((cond_174 & cond_175), lit(1, width: 1), mux((cond_177 & cond_175), lit(1, width: 1), _write_system_touch_247))
    write_system_touch <= mux((((cond_70 & cond_71) & cond_72) & (~cond_73)), lit(1, width: 1), _write_system_touch_248)
    _write_virtual_249 = mux(cond_109, wr_dst_is_memory, mux(cond_128, wr_dst_is_memory, mux(cond_212, wr_dst_is_memory, cond_258)))
    write_virtual <= mux(cond_23, wr_dst_is_memory, mux(cond_98, wr_dst_is_memory, _write_virtual_249))
    _wr_not_finished_250 = mux(((((cond_261 & cond_33) & (~cond_9)) & (~cond_194)) & cond_34), lit(1, width: 1), mux((cond_263 & (~cond_264)), lit(1, width: 1), cond_266))
    _wr_not_finished_251 = mux(cond_253, lit(1, width: 1), mux((cond_258 & cond_259), lit(1, width: 1), _wr_not_finished_250))
    _wr_not_finished_252 = mux(cond_240, lit(1, width: 1), mux(cond_242, lit(1, width: 1), mux(cond_244, lit(1, width: 1), _wr_not_finished_251)))
    _wr_not_finished_253 = mux(cond_236, lit(1, width: 1), mux(cond_237, lit(1, width: 1), mux(cond_238, lit(1, width: 1), _wr_not_finished_252)))
    _wr_not_finished_254 = mux(cond_231, lit(1, width: 1), mux(cond_232, lit(1, width: 1), mux(cond_234, lit(1, width: 1), _wr_not_finished_253)))
    _wr_not_finished_255 = mux(cond_227, lit(1, width: 1), mux(cond_229, lit(1, width: 1), mux(cond_230, lit(1, width: 1), _wr_not_finished_254)))
    _wr_not_finished_256 = mux(cond_222, lit(1, width: 1), mux(cond_225, lit(1, width: 1), mux(cond_226, lit(1, width: 1), _wr_not_finished_255)))
    _wr_not_finished_257 = mux(cond_209, lit(1, width: 1), mux((cond_210 & (~cond_211)), lit(1, width: 1), _wr_not_finished_256))
    _wr_not_finished_258 = mux(cond_206, lit(1, width: 1), mux(cond_207, lit(1, width: 1), mux(cond_208, lit(1, width: 1), _wr_not_finished_257)))
    _wr_not_finished_259 = mux(((((cond_199 & (~cond_200)) & cond_33) & (~cond_201)) & (~cond_198)), lit(1, width: 1), mux(cond_203, lit(1, width: 1), mux(cond_205, lit(1, width: 1), _wr_not_finished_258)))
    _wr_not_finished_260 = mux(((((cond_196 & (~cond_197)) & cond_33) & (~cond_9)) & (~cond_198)), lit(1, width: 1), mux((cond_199 & cond_200), lit(1, width: 1), _wr_not_finished_259))
    _wr_not_finished_261 = mux(((((cond_192 & cond_33) & (~cond_9)) & (~cond_194)) & cond_34), lit(1, width: 1), mux((cond_196 & cond_197), lit(1, width: 1), _wr_not_finished_260))
    _wr_not_finished_262 = mux(cond_189, lit(1, width: 1), mux(cond_190, lit(1, width: 1), mux(cond_191, lit(1, width: 1), _wr_not_finished_261)))
    _wr_not_finished_263 = mux(cond_186, lit(1, width: 1), mux(cond_187, lit(1, width: 1), mux(cond_188, lit(1, width: 1), _wr_not_finished_262)))
    _wr_not_finished_264 = mux(cond_183, lit(1, width: 1), mux(cond_184, lit(1, width: 1), mux(cond_185, lit(1, width: 1), _wr_not_finished_263)))
    _wr_not_finished_265 = mux(cond_177, lit(1, width: 1), mux(cond_179, lit(1, width: 1), mux(cond_180, lit(1, width: 1), _wr_not_finished_264)))
    _wr_not_finished_266 = mux((cond_167 & (~cond_168)), lit(1, width: 1), mux(cond_170, lit(1, width: 1), mux(cond_174, lit(1, width: 1), _wr_not_finished_265)))
    _wr_not_finished_267 = mux(cond_161, lit(1, width: 1), mux((cond_162 & cond_163), lit(1, width: 1), _wr_not_finished_266))
    _wr_not_finished_268 = mux(cond_156, lit(1, width: 1), mux(cond_159, lit(1, width: 1), mux(cond_160, lit(1, width: 1), _wr_not_finished_267)))
    _wr_not_finished_269 = mux(cond_151, lit(1, width: 1), mux((cond_152 & cond_154), lit(1, width: 1), _wr_not_finished_268))
    _wr_not_finished_270 = mux(cond_147, lit(1, width: 1), mux(cond_148, lit(1, width: 1), mux(cond_150, lit(1, width: 1), _wr_not_finished_269)))
    _wr_not_finished_271 = mux(cond_130, lit(1, width: 1), mux(cond_132, lit(1, width: 1), mux(cond_137, lit(1, width: 1), _wr_not_finished_270)))
    _wr_not_finished_272 = mux((cond_119 & (~cond_123)), lit(1, width: 1), mux((cond_124 & cond_126), lit(1, width: 1), _wr_not_finished_271))
    _wr_not_finished_273 = mux((cond_107 & cond_36), lit(1, width: 1), mux((cond_119 & cond_120), lit(1, width: 1), _wr_not_finished_272))
    _wr_not_finished_274 = mux(cond_93, lit(1, width: 1), mux(cond_97, lit(1, width: 1), mux(cond_106, lit(1, width: 1), _wr_not_finished_273)))
    _wr_not_finished_275 = mux(cond_86, lit(1, width: 1), mux(cond_87, lit(1, width: 1), mux(cond_92, lit(1, width: 1), _wr_not_finished_274)))
    _wr_not_finished_276 = mux(cond_80, lit(1, width: 1), mux(cond_84, lit(1, width: 1), mux(cond_85, lit(1, width: 1), _wr_not_finished_275)))
    _wr_not_finished_277 = mux(cond_67, lit(1, width: 1), mux(cond_70, lit(1, width: 1), mux(cond_75, lit(1, width: 1), _wr_not_finished_276)))
    _wr_not_finished_278 = mux(cond_59, lit(1, width: 1), mux(cond_61, lit(1, width: 1), mux(cond_65, lit(1, width: 1), _wr_not_finished_277)))
    _wr_not_finished_279 = mux(cond_55, lit(1, width: 1), mux(cond_57, lit(1, width: 1), mux(cond_58, lit(1, width: 1), _wr_not_finished_278)))
    _wr_not_finished_280 = mux(cond_52, lit(1, width: 1), mux(cond_53, lit(1, width: 1), mux(cond_54, lit(1, width: 1), _wr_not_finished_279)))
    _wr_not_finished_281 = mux((cond_32 & cond_36), lit(1, width: 1), mux(cond_41, lit(1, width: 1), mux(cond_43, lit(1, width: 1), _wr_not_finished_280)))
    _wr_not_finished_282 = mux(cond_28, lit(1, width: 1), mux(cond_30, lit(1, width: 1), mux(cond_31, lit(1, width: 1), _wr_not_finished_281)))
    _wr_not_finished_283 = mux(cond_18, lit(1, width: 1), mux(cond_19, lit(1, width: 1), mux(cond_26, lit(1, width: 1), _wr_not_finished_282)))
    _wr_not_finished_284 = mux(cond_14, lit(1, width: 1), mux(cond_16, lit(1, width: 1), mux(cond_17, lit(1, width: 1), _wr_not_finished_283)))
    _wr_not_finished_285 = mux(cond_8, lit(1, width: 1), mux(cond_11, lit(1, width: 1), mux(cond_13, lit(1, width: 1), _wr_not_finished_284)))
    wr_not_finished <= mux(cond_0, lit(1, width: 1), mux(cond_6, lit(1, width: 1), mux(cond_7, lit(1, width: 1), _wr_not_finished_285)))
    wr_int_soft_int <= mux(cond_159, lit(1, width: 1), mux(cond_160, lit(1, width: 1), (cond_162 & cond_163)))
    wr_int <= mux(cond_159, lit(1, width: 1), mux(cond_160, lit(1, width: 1), mux(cond_161, lit(1, width: 1), (cond_162 & cond_163))))
    wr_debug_task_trigger <= (cond_255 & cond_256)
    _wr_int_vector_286 = mux(cond_160, lit(3, width: 8), mux(cond_161, lit(1, width: 8), mux((cond_162 & cond_163), lit(4, width: 8), lit(0, width: 8))))
    wr_int_vector <= mux(cond_159, wr_decoder[15..8], _wr_int_vector_286)
    _wr_string_in_progress_287 = mux(((((cond_199 & (~cond_200)) & cond_33) & (~cond_201)) & (~cond_198)), lit(1, width: 1), ((((cond_261 & cond_33) & (~cond_9)) & (~cond_194)) & cond_34))
    _wr_string_in_progress_288 = mux(((((cond_196 & (~cond_197)) & cond_33) & (~cond_9)) & (~cond_198)), lit(1, width: 1), _wr_string_in_progress_287)
    _wr_string_in_progress_289 = mux(((((cond_192 & cond_33) & (~cond_9)) & (~cond_194)) & cond_34), lit(1, width: 1), _wr_string_in_progress_288)
    _wr_string_in_progress_290 = mux((cond_107 & cond_36), lit(1, width: 1), mux((cond_152 & cond_154), lit(1, width: 1), _wr_string_in_progress_289))
    wr_string_in_progress <= mux((cond_32 & cond_36), lit(1, width: 1), _wr_string_in_progress_290)
    _write_regrm_291 = mux(cond_257, lit(1, width: 1), mux(cond_262, lit(1, width: 1), mux(cond_265, lit(1, width: 1), (cond_274 & (~cond_5)))))
    _write_regrm_292 = mux((cond_171 & cond_172), lit(1, width: 1), mux(cond_212, ((wr_dst_is_reg | wr_dst_is_rm) | wr_dst_is_implicit_reg), _write_regrm_291))
    _write_regrm_293 = mux(cond_156, wr_dst_is_rm, mux(cond_157, lit(1, width: 1), mux(cond_169, wr_dst_is_rm, _write_regrm_292)))
    _write_regrm_294 = mux((cond_139 & cond_141), (wr_dst_is_reg | wr_dst_is_rm), mux(cond_142, wr_dst_is_reg, mux(cond_155, lit(1, width: 1), _write_regrm_293)))
    _write_regrm_295 = mux((cond_129 & cond_5), wr_dst_is_rm, mux(cond_133, wr_dst_is_reg, mux((cond_136 & cond_103), wr_dst_is_rm, _write_regrm_294)))
    _write_regrm_296 = mux(cond_109, wr_dst_is_rm, mux(cond_112, lit(1, width: 1), mux(cond_128, wr_dst_is_rm, _write_regrm_295)))
    _write_regrm_297 = mux(cond_96, lit(1, width: 1), mux(cond_98, wr_dst_is_rm, mux((cond_102 & cond_103), wr_dst_is_rm, _write_regrm_296)))
    _write_regrm_298 = mux(cond_40, lit(1, width: 1), mux(cond_42, lit(1, width: 1), mux((cond_78 & cond_79), wr_dst_is_rm, _write_regrm_297)))
    _write_regrm_299 = mux(cond_37, (wr_dst_is_implicit_reg | wr_dst_is_rm), mux((cond_39 & cond_5), wr_dst_is_rm, _write_regrm_298))
    _write_regrm_300 = mux((cond_2 & cond_3), lit(1, width: 1), mux(cond_23, wr_dst_is_rm, mux(cond_24, wr_dst_is_rm, _write_regrm_299)))
    write_regrm <= mux(cond_0, wr_dst_is_rm, _write_regrm_300)
    _wr_req_reset_rd_301 = mux((((cond_261 & cond_33) & (~cond_9)) & cond_194), lit(1, width: 1), mux((cond_261 & cond_195), lit(1, width: 1), cond_270))
    _wr_req_reset_rd_302 = mux(((cond_210 & cond_211) & (~cond_201)), lit(1, width: 1), mux(cond_216, lit(1, width: 1), mux(cond_255, lit(1, width: 1), _wr_req_reset_rd_301)))
    _wr_req_reset_rd_303 = mux(((cond_199 & (~cond_200)) & cond_195), lit(1, width: 1), mux(cond_204, lit(1, width: 1), _wr_req_reset_rd_302))
    _wr_req_reset_rd_304 = mux(((((cond_199 & (~cond_200)) & cond_33) & (~cond_201)) & cond_198), lit(1, width: 1), _wr_req_reset_rd_303)
    _wr_req_reset_rd_305 = mux(((((cond_196 & (~cond_197)) & cond_33) & (~cond_9)) & cond_198), lit(1, width: 1), mux(((cond_196 & (~cond_197)) & cond_195), lit(1, width: 1), _wr_req_reset_rd_304))
    _wr_req_reset_rd_306 = mux((((cond_192 & cond_33) & (~cond_9)) & cond_194), lit(1, width: 1), mux((cond_192 & cond_195), lit(1, width: 1), _wr_req_reset_rd_305))
    _wr_req_reset_rd_307 = mux((cond_167 & cond_168), lit(1, width: 1), mux(cond_178, lit(1, width: 1), mux(cond_182, lit(1, width: 1), _wr_req_reset_rd_306)))
    _wr_req_reset_rd_308 = mux((cond_162 & (~cond_163)), lit(1, width: 1), mux(cond_164, lit(1, width: 1), _wr_req_reset_rd_307))
    _wr_req_reset_rd_309 = mux(cond_149, lit(1, width: 1), mux((cond_152 & cond_153), lit(1, width: 1), _wr_req_reset_rd_308))
    _wr_req_reset_rd_310 = mux((cond_143 & cond_5), lit(1, width: 1), mux(cond_146, lit(1, width: 1), _wr_req_reset_rd_309))
    _wr_req_reset_rd_311 = mux((cond_119 & cond_123), lit(1, width: 1), mux(cond_138, lit(1, width: 1), _wr_req_reset_rd_310))
    _wr_req_reset_rd_312 = mux((cond_107 & cond_108), lit(1, width: 1), mux(cond_110, lit(1, width: 1), mux(cond_113, lit(1, width: 1), _wr_req_reset_rd_311)))
    _wr_req_reset_rd_313 = mux(cond_82, lit(1, width: 1), mux(cond_88, lit(1, width: 1), mux(cond_89, lit(1, width: 1), _wr_req_reset_rd_312)))
    _wr_req_reset_rd_314 = mux(cond_62, lit(1, width: 1), mux(cond_63, lit(1, width: 1), mux(cond_76, lit(1, width: 1), _wr_req_reset_rd_313)))
    _wr_req_reset_rd_315 = mux(cond_42, lit(1, width: 1), mux(cond_44, lit(1, width: 1), mux(cond_60, lit(1, width: 1), _wr_req_reset_rd_314)))
    _wr_req_reset_rd_316 = mux((cond_32 & cond_35), lit(1, width: 1), mux(cond_38, lit(1, width: 1), _wr_req_reset_rd_315))
    _wr_req_reset_rd_317 = mux((cond_25 & cond_5), lit(1, width: 1), mux(cond_27, lit(1, width: 1), mux(cond_29, lit(1, width: 1), _wr_req_reset_rd_316)))
    wr_req_reset_rd <= mux((cond_4 & cond_5), lit(1, width: 1), mux(cond_12, lit(1, width: 1), _wr_req_reset_rd_317))
    wr_string_gp_fault_check <= mux(cond_192, lit(1, width: 1), cond_261)
    write_rmw_system_dword <= mux((cond_227 & cond_228), lit(1, width: 1), (cond_238 & cond_239))
    write_seg_cache_valid <= mux((cond_67 & cond_64), lit(1, width: 1), mux((cond_67 & cond_68), lit(1, width: 1), _write_seg_cache_188))
    _write_rmw_virtual_318 = mux((cond_139 & cond_141), wr_dst_is_memory, mux(cond_156, wr_dst_is_memory, mux(cond_169, wr_dst_is_memory, lit(0, width: 1))))
    _write_rmw_virtual_319 = mux((cond_129 & cond_5), wr_dst_is_memory, mux((cond_136 & cond_103), wr_dst_is_memory, _write_rmw_virtual_318))
    _write_rmw_virtual_320 = mux((cond_78 & cond_79), wr_dst_is_memory, mux((cond_102 & cond_103), wr_dst_is_memory, _write_rmw_virtual_319))
    _write_rmw_virtual_321 = mux(cond_37, wr_dst_is_memory, mux((cond_39 & cond_5), wr_dst_is_memory, _write_rmw_virtual_320))
    write_rmw_virtual <= mux(cond_0, wr_dst_is_memory, mux(cond_24, wr_dst_is_memory, _write_rmw_virtual_321))
    wr_glob_param_4_value <= mux(cond_240, cat(task_fs, task_gs), lit(0, width: 32))
    write_length_dword <= (cond_258 & cond_260)
    _tlbflushall_do_322 = mux(((cond_113 & cond_114) & cond_115), lit(1, width: 1), mux((cond_113 & cond_118), lit(1, width: 1), (cond_240 & cond_241)))
    tlbflushall_do <= mux((cond_110 & cond_111), lit(1, width: 1), _tlbflushall_do_322)
    _wr_push_length_word_323 = mux(cond_65, lit(1, width: 1), mux(cond_189, (~glob_param_1[19]), mux(cond_253, (~glob_param_3[17]), lit(0, width: 1))))
    _wr_push_length_word_324 = mux(cond_21, lit(1, width: 1), mux(cond_54, (~glob_param_3[19]), mux(cond_55, (~glob_param_3[19]), _wr_push_length_word_323)))
    wr_push_length_word <= mux(cond_18, (~glob_param_3[19]), mux(cond_19, (~glob_param_3[19]), _wr_push_length_word_324))
    _wr_system_dword_325 = ((glob_descriptor[43..40] == lit(3, width: 4)) | (glob_descriptor[43..40] == lit(11, width: 4)))
    _wr_system_dword_326 = (result_push & mux(_wr_system_dword_325, lit(0xffffbfff, width: 32), lit(0xffffffff, width: 32)))
    _wr_system_dword_327 = mux((cond_234 & cond_235), cat(lit(0, width: 16), tr), mux((cond_238 & cond_239), (result2 | lit(0x200, width: 32)), lit(0, width: 32)))
    _wr_system_dword_328 = mux(cond_230, mux((glob_param_1[17..16] == lit(1, width: 2)), exc_eip, eip), mux(cond_231, _wr_system_dword_326, mux((cond_232 & cond_233), result2, _wr_system_dword_327)))
    wr_system_dword <= mux((cond_227 & cond_228), (glob_param_2 & lit(0xfffffdff, width: 32)), _wr_system_dword_328)
    _wr_seg_cache_valid_329 = mux(cond_180, lit(1, width: 1), mux(((cond_244 & cond_246) & (~cond_9)), lit(1, width: 1), (cond_244 & cond_251)))
    _wr_seg_cache_valid_330 = mux(cond_174, lit(1, width: 1), mux(cond_177, lit(1, width: 1), mux(cond_179, lit(1, width: 1), _wr_seg_cache_valid_329)))
    _wr_seg_cache_valid_331 = mux((cond_67 & cond_68), lit(1, width: 1), mux((cond_70 & cond_71), lit(1, width: 1), _wr_seg_cache_valid_330))
    wr_seg_cache_valid <= mux((cond_67 & cond_64), lit(1, width: 1), _wr_seg_cache_valid_331)
    wr_inhibit_interrupts <= (cond_220 & cond_221)
    _write_seg_rpl_332 = mux(((cond_180 & cond_181) & (~cond_9)), lit(1, width: 1), mux((cond_180 & (~cond_181)), lit(1, width: 1), ((cond_244 & cond_251) & cond_64)))
    _write_seg_rpl_333 = mux(((cond_179 & cond_175) & (~cond_9)), lit(1, width: 1), mux((cond_179 & (~cond_175)), lit(1, width: 1), _write_seg_rpl_332))
    _write_seg_rpl_334 = mux(((cond_177 & cond_175) & (~cond_9)), lit(1, width: 1), mux((cond_177 & (~cond_175)), lit(1, width: 1), _write_seg_rpl_333))
    _write_seg_rpl_335 = mux(((cond_174 & cond_175) & (~cond_9)), lit(1, width: 1), mux((cond_174 & (~cond_175)), lit(1, width: 1), _write_seg_rpl_334))
    _write_seg_rpl_336 = mux((((cond_70 & cond_71) & cond_72) & (~cond_9)), lit(1, width: 1), mux(((cond_70 & cond_71) & cond_74), lit(1, width: 1), _write_seg_rpl_335))
    _write_seg_rpl_337 = mux((cond_67 & cond_68), lit(1, width: 1), mux((cond_67 & cond_69), lit(1, width: 1), _write_seg_rpl_336))
    write_seg_rpl <= mux((cond_67 & cond_64), lit(1, width: 1), _write_seg_rpl_337)
    wr_req_reset_dec <= mux((cond_4 & cond_5), lit(1, width: 1), mux(cond_12, lit(1, width: 1), mux((cond_25 & cond_5), lit(1, width: 1), _wr_req_reset_pr_223)))
    wr_req_reset_exe <= mux((cond_4 & cond_5), lit(1, width: 1), mux(cond_12, lit(1, width: 1), _wr_req_reset_rd_317))
    _wr_push_length_dword_338 = mux(cond_55, glob_param_3[19], mux(cond_189, glob_param_1[19], mux(cond_253, glob_param_3[17], lit(0, width: 1))))
    wr_push_length_dword <= mux(cond_18, glob_param_3[19], mux(cond_19, glob_param_3[19], mux(cond_54, glob_param_3[19], _wr_push_length_dword_338)))
    _wr_one_cycle_wait_339 = mux(cond_202, lit(1, width: 1), mux((cond_253 & cond_254), lit(1, width: 1), (cond_261 & cond_33)))
    _wr_one_cycle_wait_340 = mux(cond_189, lit(1, width: 1), mux((cond_192 & cond_33), lit(1, width: 1), _wr_one_cycle_wait_339))
    _wr_one_cycle_wait_341 = mux(cond_130, lit(1, width: 1), mux(cond_132, lit(1, width: 1), mux(cond_158, lit(1, width: 1), _wr_one_cycle_wait_340)))
    _wr_one_cycle_wait_342 = mux(cond_55, lit(1, width: 1), mux(cond_65, lit(1, width: 1), mux(cond_124, lit(1, width: 1), _wr_one_cycle_wait_341)))
    _wr_one_cycle_wait_343 = mux(cond_19, lit(1, width: 1), mux(cond_21, lit(1, width: 1), mux(cond_54, lit(1, width: 1), _wr_one_cycle_wait_342)))
    _wr_one_cycle_wait_344 = mux(cond_11, lit(1, width: 1), mux(cond_14, lit(1, width: 1), mux(cond_18, lit(1, width: 1), _wr_one_cycle_wait_343)))
    wr_one_cycle_wait <= mux(cond_8, lit(1, width: 1), _wr_one_cycle_wait_344)
    wr_regrm_dword <= mux(cond_112, lit(1, width: 1), cond_265)
    write_io <= mux(((cond_199 & (~cond_200)) & cond_33), lit(1, width: 1), (cond_210 & cond_211))
    write_eax <= mux((cond_139 & cond_141), wr_dst_is_eax, mux(cond_212, wr_dst_is_eax, cond_271))
    _write_new_stack_virtual_345 = mux((cond_19 & cond_15), lit(1, width: 1), mux((cond_54 & cond_15), lit(1, width: 1), (cond_55 & cond_15)))
    write_new_stack_virtual <= mux((cond_14 & cond_15), lit(1, width: 1), mux((cond_18 & cond_15), lit(1, width: 1), _write_new_stack_virtual_345))
    wr_req_reset_micro <= mux((cond_4 & cond_5), lit(1, width: 1), mux(cond_12, lit(1, width: 1), _wr_req_reset_rd_317))
    _wr_make_esp_speculative_346 = mux(cond_147, lit(1, width: 1), mux((cond_253 & cond_254), lit(1, width: 1), (cond_263 & cond_125)))
    _wr_make_esp_speculative_347 = mux((cond_124 & cond_125), lit(1, width: 1), mux(cond_130, lit(1, width: 1), _wr_make_esp_speculative_346))
    _wr_make_esp_speculative_348 = mux((cond_80 & cond_81), lit(1, width: 1), mux(cond_97, lit(1, width: 1), _wr_make_esp_speculative_347))
    _wr_make_esp_speculative_349 = mux((cond_11 & cond_10), lit(1, width: 1), mux(cond_57, lit(1, width: 1), mux(cond_75, lit(1, width: 1), _wr_make_esp_speculative_348)))
    wr_make_esp_speculative <= mux(cond_7, lit(1, width: 1), _wr_make_esp_speculative_349)
    write_system_busy_tss <= (((cond_70 & cond_71) & cond_72) & cond_73)
    wr_hlt_in_progress <= cond_31
    wr_regrm_word <= cond_39
    _wr_glob_param_1_value_350 = mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0, width: 13), lit(6, width: 3), exe_buffer_shifted[47..32]), cat(lit(0, width: 13), lit(6, width: 3), exe_buffer_shifted[15..0]))
    _wr_glob_param_1_value_351 = mux(((cond_244 & cond_252) & cond_250), cat(lit(0, width: 13), lit(1, width: 3), task_cs), lit(0, width: 32))
    _wr_glob_param_1_value_352 = mux(((cond_244 & cond_252) & cond_249), cat(lit(0, width: 13), lit(5, width: 3), glob_param_4[15..0]), _wr_glob_param_1_value_351)
    _wr_glob_param_1_value_353 = mux(((cond_244 & cond_252) & cond_248), cat(lit(0, width: 13), lit(4, width: 3), glob_param_4[31..16]), _wr_glob_param_1_value_352)
    _wr_glob_param_1_value_354 = mux(((cond_244 & cond_252) & cond_247), cat(lit(0, width: 13), lit(0, width: 3), task_es), _wr_glob_param_1_value_353)
    _wr_glob_param_1_value_355 = mux(((cond_244 & cond_252) & cond_245), cat(lit(0, width: 13), lit(3, width: 3), task_ds), _wr_glob_param_1_value_354)
    _wr_glob_param_1_value_356 = mux(((cond_244 & cond_251) & cond_250), cat(lit(0, width: 13), lit(1, width: 3), task_cs), _wr_glob_param_1_value_355)
    _wr_glob_param_1_value_357 = mux(((cond_244 & cond_251) & cond_249), cat(lit(0, width: 13), lit(5, width: 3), glob_param_4[15..0]), _wr_glob_param_1_value_356)
    _wr_glob_param_1_value_358 = mux(((cond_244 & cond_251) & cond_248), cat(lit(0, width: 13), lit(4, width: 3), glob_param_4[31..16]), _wr_glob_param_1_value_357)
    _wr_glob_param_1_value_359 = mux(((cond_244 & cond_251) & cond_247), cat(lit(0, width: 13), lit(0, width: 3), task_es), _wr_glob_param_1_value_358)
    _wr_glob_param_1_value_360 = mux(((cond_244 & cond_251) & cond_245), cat(lit(0, width: 13), lit(3, width: 3), task_ds), _wr_glob_param_1_value_359)
    _wr_glob_param_1_value_361 = mux((((cond_244 & cond_246) & (~cond_9)) & cond_250), cat(lit(0, width: 13), lit(1, width: 3), task_cs), _wr_glob_param_1_value_360)
    _wr_glob_param_1_value_362 = mux((((cond_244 & cond_246) & (~cond_9)) & cond_249), cat(lit(0, width: 13), lit(5, width: 3), glob_param_4[15..0]), _wr_glob_param_1_value_361)
    _wr_glob_param_1_value_363 = mux((((cond_244 & cond_246) & (~cond_9)) & cond_248), cat(lit(0, width: 13), lit(4, width: 3), glob_param_4[31..16]), _wr_glob_param_1_value_362)
    _wr_glob_param_1_value_364 = mux((((cond_244 & cond_246) & (~cond_9)) & cond_247), cat(lit(0, width: 13), lit(0, width: 3), task_es), _wr_glob_param_1_value_363)
    _wr_glob_param_1_value_365 = mux((((cond_244 & cond_246) & (~cond_9)) & cond_245), cat(lit(0, width: 13), lit(3, width: 3), task_ds), _wr_glob_param_1_value_364)
    wr_glob_param_1_value <= mux(cond_240, _wr_glob_param_1_value_350, mux(cond_242, cat(lit(0, width: 13), lit(2, width: 3), task_ss), _wr_glob_param_1_value_365))
    _wr_push_ss_fault_check_366 = mux(cond_158, lit(1, width: 1), mux(cond_189, lit(1, width: 1), mux(cond_202, lit(1, width: 1), (cond_253 & cond_254))))
    _wr_push_ss_fault_check_367 = mux(cond_124, lit(1, width: 1), mux(cond_130, lit(1, width: 1), mux(cond_132, lit(1, width: 1), _wr_push_ss_fault_check_366)))
    _wr_push_ss_fault_check_368 = mux(cond_11, lit(1, width: 1), mux(cond_21, lit(1, width: 1), mux(cond_65, lit(1, width: 1), _wr_push_ss_fault_check_367)))
    wr_push_ss_fault_check <= mux(cond_8, lit(1, width: 1), _wr_push_ss_fault_check_368)
  end
end
