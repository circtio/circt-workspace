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

# ao486/pipeline/execute_commands.v:31 (fixed configuration)
class ExecuteCommands < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "execute_commands"
  end

  input :clk
  input :rst_n
  input :exe_reset
  input :eax, width: 32
  input :ecx, width: 32
  input :edx, width: 32
  input :ebp, width: 32
  input :esp, width: 32
  input :tr_base, width: 32
  input :es, width: 16
  input :cs, width: 16
  input :ss, width: 16
  input :ds, width: 16
  input :fs, width: 16
  input :gs, width: 16
  input :ldtr, width: 16
  input :tr, width: 16
  input :cr2, width: 32
  input :cr3, width: 32
  input :dr0, width: 32
  input :dr1, width: 32
  input :dr2, width: 32
  input :dr3, width: 32
  input :dr6_bt
  input :dr6_bs
  input :dr6_bd
  input :dr6_b12
  input :dr6_breakpoints, width: 4
  input :dr7, width: 32
  input :cpl, width: 2
  input :real_mode
  input :v8086_mode
  input :protected_mode
  input :idflag
  input :acflag
  input :vmflag
  input :rflag
  input :ntflag
  input :iopl, width: 2
  input :oflag
  input :dflag
  input :iflag
  input :tflag
  input :sflag
  input :zflag
  input :aflag
  input :pflag
  input :cflag
  input :cr0_pg
  input :cr0_cd
  input :cr0_nw
  input :cr0_am
  input :cr0_wp
  input :cr0_ne
  input :cr0_ts
  input :cr0_em
  input :cr0_mp
  input :cr0_pe
  input :cs_limit, width: 32
  input :tr_limit, width: 32
  input :tr_cache, width: 64
  input :ss_cache, width: 64
  input :idtr_limit, width: 16
  input :idtr_base, width: 32
  input :gdtr_limit, width: 16
  input :gdtr_base, width: 32
  input :exc_push_error
  input :exc_error_code, width: 16
  input :exc_soft_int_ib
  input :exc_soft_int
  input :exc_vector, width: 8
  input :exe_mutex_current, width: 11
  input :exe_eip, width: 32
  input :e_eip_next_sum, width: 32
  input :exe_extra, width: 32
  input :exe_linear, width: 32
  input :exe_cmd, width: 7
  input :exe_cmdex, width: 4
  input :exe_decoder, width: 40
  input :exe_modregrm_reg, width: 3
  input :exe_address_effective, width: 32
  input :exe_is_8bit
  input :exe_operand_16bit
  input :exe_operand_32bit
  input :exe_address_16bit
  input :exe_consumed, width: 4
  input :src, width: 32
  input :dst, width: 32
  input :exe_enter_offset, width: 32
  input :exe_ready
  input :mult_busy
  input :mult_result, width: 66
  input :div_busy
  input :exe_div_exception
  input :div_result_quotient, width: 32
  input :div_result_remainder, width: 32
  input :e_shift_no_write
  input :e_shift_oszapc_update
  input :e_shift_cf_of_update
  input :e_shift_oflag
  input :e_shift_cflag
  input :e_shift_result, width: 32
  output :tlbcheck_do
  input :tlbcheck_done
  input :tlbcheck_page_fault
  output :tlbcheck_address, width: 32
  output :tlbcheck_rw
  output :tlbflushsingle_do
  input :tlbflushsingle_done
  output :tlbflushsingle_address, width: 32
  output :invdcode_do
  input :invdcode_done
  output :invddata_do
  input :invddata_done
  output :wbinvddata_do
  input :wbinvddata_done
  input :wr_task_rpl, width: 2
  input :wr_esp_prev, width: 32
  input :glob_descriptor, width: 64
  input :glob_descriptor_2, width: 64
  input :glob_param_1, width: 32
  input :glob_param_2, width: 32
  input :glob_param_3, width: 32
  input :glob_param_5, width: 32
  input :glob_desc_base, width: 32
  input :glob_desc_limit, width: 32
  input :glob_desc_2_limit, width: 32
  output :exe_glob_descriptor_set
  output :exe_glob_descriptor_value, width: 64
  output :exe_glob_descriptor_2_set
  output :exe_glob_descriptor_2_value, width: 64
  output :exe_glob_param_1_set
  output :exe_glob_param_1_value, width: 32
  output :exe_glob_param_2_set
  output :exe_glob_param_2_value, width: 32
  output :exe_glob_param_3_set
  output :exe_glob_param_3_value, width: 32
  output :dr6_bd_set
  output :offset_ret_far_se
  output :offset_new_stack
  output :offset_new_stack_minus
  output :offset_new_stack_continue
  output :offset_leave
  output :offset_pop
  output :offset_enter_last
  output :offset_ret
  output :offset_iret_glob_param_4
  output :offset_iret
  output :offset_ret_imm
  output :offset_esp
  output :offset_call
  output :offset_call_keep
  output :offset_call_int_same_first
  output :offset_call_int_same_next
  output :offset_int_real
  output :offset_int_real_next
  output :offset_task
  output :task_eip, width: 32
  output :exe_waiting
  output :exe_bound_fault
  output :exe_trigger_gp_fault
  output :exe_trigger_ts_fault
  output :exe_trigger_ss_fault
  output :exe_trigger_np_fault
  output :exe_trigger_pf_fault
  output :exe_trigger_db_fault
  output :exe_trigger_nm_fault
  output :exe_load_seg_gp_fault
  output :exe_load_seg_ss_fault
  output :exe_load_seg_np_fault
  output :exe_error_code, width: 16
  output :exe_result, width: 32
  output :exe_result2, width: 32
  output :exe_result_push, width: 32
  output :exe_result_signals, width: 5
  output :exe_arith_index, width: 4
  output :exe_arith_sub_carry
  output :exe_arith_add_carry
  output :exe_arith_adc_carry
  output :exe_arith_sbb_carry
  output :exe_buffer, width: 32
  output :exe_buffer_shifted, width: 464
  output :exe_is_8bit_clear
  output :exe_cmpxchg_switch
  output :exe_task_switch_finished
  output :exe_eip_from_glob_param_2
  output :exe_eip_from_glob_param_2_16bit
  output :exe_branch
  output :exe_branch_eip, width: 32

  wire :exe_push_eflags, width: 32
  wire :exe_pushf_eflags, width: 32
  wire :exe_segment, width: 3
  wire :exe_selector, width: 16
  wire :exe_descriptor, width: 64
  wire :exe_privilege_not_accepted
  wire :exe_buffer_shift
  wire :exe_buffer_shift_word
  wire :exe_arith_adc, width: 33
  wire :exe_arith_add, width: 33
  wire :exe_arith_and, width: 32
  wire :exe_arith_not, width: 32
  wire :exe_arith_or, width: 32
  wire :exe_arith_sub, width: 33
  wire :exe_arith_sbb, width: 33
  wire :exe_arith_xor, width: 32
  wire :exe_cmpxchg_switch_carry
  wire :e_seg_by_cmdex, width: 16
  wire :exe_condition
  wire :e_aaa_sum_ax, width: 16
  wire :e_aas_sub_ax, width: 16
  wire :_unused_ok
  wire :exe_jecxz_condition
  wire :e_invd_code_done
  wire :e_invd_data_done
  wire :e_io_allow_bits, width: 4
  wire :exe_int_2_int_trap_same_exception
  wire :e_aad_result, width: 8
  wire :e_cpl_current, width: 2
  wire :e_bit_selector, width: 5
  wire :e_bit_selected
  wire :e_bit_value
  wire :e_bit_result, width: 32
  wire :e_cr0_reg, width: 32
  wire :e_cmpxchg_eq
  wire :e_cmpxchg_sub, width: 33
  wire :e_cmpxchg_result, width: 32
  wire :e_wbinvd_code_done
  wire :e_wbinvd_data_done
  wire :exe_cmd_loop_ecx
  wire :exe_cmd_loop_condition
  wire :exe_cmd_lar_desc_invalid
  wire :exe_cmd_lsl_desc_invalid
  wire :exe_cmd_verr_desc_invalid
  wire :exe_cmd_verw_desc_invalid
  wire :e_bound_min, width: 32
  wire :e_bound_max, width: 32
  wire :e_bound_dst, width: 32
  wire :exe_new_tss_max, width: 32
  wire :e_bcd_condition_cf
  wire :exe_bcd_condition_af
  wire :exe_bcd_condition_cf
  wire :e_aaa_result, width: 16
  wire :e_aas_result, width: 16
  wire :e_daa_sum_low, width: 8
  wire :e_daa_step1, width: 8
  wire :e_daa_sum_high, width: 8
  wire :e_daa_result, width: 8
  wire :e_das_sub_low, width: 8
  wire :e_das_step1, width: 8
  wire :e_das_sub_high, width: 8
  wire :e_das_result, width: 8
  wire :e_bit_scan_forward, width: 5
  wire :e_bit_scan_zero
  wire :e_src_ze, width: 32
  wire :e_bit_scan_reverse, width: 5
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
  wire :cond_276
  wire :cond_277
  wire :cond_278
  wire :cond_279
  wire :cond_280
  wire :cond_281
  wire :cond_282
  wire :cond_283
  wire :cond_284
  wire :cond_285
  wire :cond_286
  wire :cond_287
  wire :cond_288
  wire :cond_289
  wire :cond_290
  wire :cond_291
  wire :cond_292
  wire :cond_293
  wire :cond_294
  wire :cond_295
  wire :cond_296
  wire :cond_297
  wire :cond_298
  wire :cond_299
  wire :exe_buffer_to_reg, width: 32
  wire :exe_condition_inst_index, width: 4

  instance :exe_condition_inst, Condition
  port :oflag => [:exe_condition_inst, :oflag]
  port :cflag => [:exe_condition_inst, :cflag]
  port :sflag => [:exe_condition_inst, :sflag]
  port :zflag => [:exe_condition_inst, :zflag]
  port :pflag => [:exe_condition_inst, :pflag]
  port :exe_condition_inst_index => [:exe_condition_inst, :index]
  port [:exe_condition_inst, :condition] => :exe_condition

  sequential clock: :clk do
    _exe_buffer_shifted_1 = mux(exe_buffer_shift_word, cat(exe_buffer_shifted[447..0], exe_buffer[15..0]), exe_buffer_shifted)
    exe_buffer_shifted <= mux((rst_n == lit(0, width: 1)), lit(0, width: 464), mux(exe_buffer_shift, cat(exe_buffer_shifted[431..0], exe_buffer), _exe_buffer_shifted_1))
  end

  sequential clock: :clk do
    _e_invd_code_done_2 = mux(exe_reset, lit(0, width: 1), mux(exe_ready, lit(0, width: 1), mux(invdcode_done, lit(1, width: 1), e_invd_code_done)))
    e_invd_code_done <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _e_invd_code_done_2)
  end

  sequential clock: :clk do
    _e_invd_data_done_3 = mux(exe_reset, lit(0, width: 1), mux(exe_ready, lit(0, width: 1), mux(invddata_done, lit(1, width: 1), e_invd_data_done)))
    e_invd_data_done <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _e_invd_data_done_3)
  end

  sequential clock: :clk do
    _e_wbinvd_code_done_4 = mux(exe_reset, lit(0, width: 1), mux(exe_ready, lit(0, width: 1), mux(invdcode_done, lit(1, width: 1), e_wbinvd_code_done)))
    e_wbinvd_code_done <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _e_wbinvd_code_done_4)
  end

  sequential clock: :clk do
    _e_wbinvd_data_done_5 = mux(exe_reset, lit(0, width: 1), mux(exe_ready, lit(0, width: 1), mux(wbinvddata_done, lit(1, width: 1), e_wbinvd_data_done)))
    e_wbinvd_data_done <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _e_wbinvd_data_done_5)
  end

  sequential clock: :clk do
    exe_buffer <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), exe_buffer_to_reg)
  end

  behavior do
    exe_push_eflags <= cat(
      lit(0, width: 10), idflag, lit(0, width: 2), acflag, vmflag, rflag, lit(0, width: 1), ntflag,
      iopl, oflag, dflag, iflag, tflag, sflag, zflag, lit(0, width: 1), aflag, lit(0, width: 1),
      pflag, lit(1, width: 1), cflag
    )
    exe_pushf_eflags <= cat(
      lit(0, width: 10), idflag, lit(0, width: 2), acflag, lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), ntflag, iopl, oflag, dflag, iflag, tflag, sflag, zflag, lit(0, width: 1),
      aflag, lit(0, width: 1), pflag, lit(1, width: 1), cflag
    )
    exe_segment <= glob_param_1[18..16]
    exe_selector <= glob_param_1[15..0]
    exe_descriptor <= glob_descriptor
    exe_privilege_not_accepted <= ((exe_selector[1..0] > exe_descriptor[46..45]) | (cpl > exe_descriptor[46..45]))
    exe_arith_adc <= ((src.resize(33) + dst.resize(33)).resize(33) + cat(lit(0, width: 31), cflag).resize(33)).resize(33)
    exe_arith_add <= (src.resize(33) + dst.resize(33)).resize(33)
    exe_arith_and <= (src & dst)
    exe_arith_not <= (~dst)
    exe_arith_or <= (src | dst)
    exe_arith_sub <= (dst.resize(33) - src.resize(33))
    exe_arith_sbb <= ((dst.resize(33) - src.resize(33)) - cat(lit(0, width: 31), cflag).resize(33))
    exe_arith_xor <= (src ^ dst)
    exe_arith_sub_carry <= mux(exe_cmpxchg_switch, exe_cmpxchg_switch_carry, exe_arith_sub[32])
    exe_arith_add_carry <= exe_arith_add[32]
    exe_arith_adc_carry <= exe_arith_adc[32]
    exe_arith_sbb_carry <= exe_arith_sbb[32]
    e_seg_by_cmdex <= case_expr(exe_cmdex[2..0], {
      0 => es,
      1 => cs,
      2 => ss,
      3 => ds,
      4 => fs,
      5 => gs,
      6 => ldtr
    }, default: tr, width: 16)
    task_eip <= mux(glob_descriptor[43..40].ule(lit(3, width: 4)), cat(lit(0, width: 16), exe_buffer_shifted[415..400]), exe_buffer_shifted[431..400])
    exe_branch_eip <= mux(exe_operand_16bit, cat(lit(0, width: 16), e_eip_next_sum[15..0]), e_eip_next_sum)
    __unused_ok_6 = cat(
      lit(0, width: 1), edx[31..16], tr_cache[63..44], tr_cache[39..0], exe_mutex_current[9],
      exe_mutex_current[7..5], exe_mutex_current[3], exe_mutex_current[1], exe_decoder[7..4],
      mult_result[65..64], exe_selector[15..3], exe_descriptor[63..48], exe_descriptor[39..0],
      e_aaa_sum_ax[7..4], e_aas_sub_ax[7..4], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_6)
    exe_jecxz_condition <= mux(exe_address_16bit, (ecx[15..0] == lit(0, width: 16)), (ecx == lit(0, width: 32)))
    e_io_allow_bits <= case_expr(glob_param_1[2..0], {
      0 => src[3..0],
      1 => src[4..1],
      2 => src[5..2],
      3 => src[6..3],
      4 => src[7..4],
      5 => src[8..5],
      6 => src[9..6]
    }, default: src[10..7], width: 4)
    exe_int_2_int_trap_same_exception <= (v8086_mode & ((exe_descriptor[43] & exe_descriptor[42]) | (exe_descriptor[46..45] != lit(0, width: 2))))
    e_aad_result <= (mult_result[7..0] + dst[7..0]).resize(8)
    e_cpl_current <= mux(glob_param_1[20], glob_param_3[1..0], cpl)
    _exe_load_seg_gp_fault_7 = (((exe_selector[1..0] != e_cpl_current) | exe_descriptor[43]) | ((~exe_descriptor[43]) & (~exe_descriptor[41])))
    _exe_load_seg_gp_fault_8 = ((exe_segment == lit(2, width: 3)) & (_exe_load_seg_gp_fault_7 | (exe_descriptor[46..45] != e_cpl_current)))
    _exe_load_seg_gp_fault_9 = (((~exe_descriptor[43]) | (exe_descriptor[43] & (~exe_descriptor[42]))) & exe_privilege_not_accepted)
    _exe_load_seg_gp_fault_10 = ((exe_segment != lit(2, width: 3)) & ((exe_descriptor[43] & (~exe_descriptor[41])) | _exe_load_seg_gp_fault_9))
    _exe_load_seg_gp_fault_11 = (((exe_descriptor[44] == lit(0, width: 1)) | _exe_load_seg_gp_fault_8) | _exe_load_seg_gp_fault_10)
    _exe_load_seg_gp_fault_12 = (((exe_segment < lit(6, width: 3)) & (exe_segment != lit(1, width: 3))) & _exe_load_seg_gp_fault_11)
    _exe_load_seg_gp_fault_13 = ((exe_segment == lit(6, width: 3)) & (exe_descriptor[44] | (exe_descriptor[43..40] != lit(2, width: 4))))
    _exe_load_seg_gp_fault_14 = (exe_descriptor[44] | ((exe_descriptor[43..40] != lit(9, width: 4)) & (exe_descriptor[43..40] != lit(1, width: 4))))
    _exe_load_seg_gp_fault_15 = ((_exe_load_seg_gp_fault_12 | _exe_load_seg_gp_fault_13) | ((exe_segment == lit(7, width: 3)) & _exe_load_seg_gp_fault_14))
    _exe_load_seg_gp_fault_16 = (((exe_selector[1..0] < cpl) | (exe_descriptor[44] == lit(0, width: 1))) | (~exe_descriptor[43]))
    _exe_load_seg_gp_fault_17 = (_exe_load_seg_gp_fault_16 | ((exe_descriptor[43] & (~exe_descriptor[42])) & (exe_descriptor[46..45] != exe_selector[1..0])))
    _exe_load_seg_gp_fault_18 = (_exe_load_seg_gp_fault_17 | ((exe_descriptor[43] & exe_descriptor[42]) & (exe_descriptor[46..45] > exe_selector[1..0])))
    exe_load_seg_gp_fault <= (((exe_cmd == lit(33, width: 7)) & (exe_cmdex == lit(1, width: 4))) & (_exe_load_seg_gp_fault_15 | ((exe_segment == lit(1, width: 3)) & _exe_load_seg_gp_fault_18)))
    _exe_load_seg_ss_fault_19 = ((((exe_cmd == lit(33, width: 7)) & (exe_cmdex == lit(1, width: 4))) & (~glob_param_1[21])) & (exe_segment == lit(2, width: 3)))
    exe_load_seg_ss_fault <= (_exe_load_seg_ss_fault_19 & (exe_descriptor[47] == lit(0, width: 1)))
    _exe_load_seg_np_fault_20 = (((exe_cmd == lit(33, width: 7)) & (exe_cmdex == lit(1, width: 4))) & (glob_param_1[21] | (exe_segment != lit(2, width: 3))))
    exe_load_seg_np_fault <= (_exe_load_seg_np_fault_20 & (exe_descriptor[47] == lit(0, width: 1)))
    e_bit_selector <= mux(exe_operand_16bit, cat(lit(0, width: 1), src[3..0]), src[4..0])
    e_bit_selected <= case_expr(e_bit_selector, {
      0 => dst[0],
      1 => dst[1],
      2 => dst[2],
      3 => dst[3],
      4 => dst[4],
      5 => dst[5],
      6 => dst[6],
      7 => dst[7],
      8 => dst[8],
      9 => dst[9],
      10 => dst[10],
      11 => dst[11],
      12 => dst[12],
      13 => dst[13],
      14 => dst[14],
      15 => dst[15],
      16 => dst[16],
      17 => dst[17],
      18 => dst[18],
      19 => dst[19],
      20 => dst[20],
      21 => dst[21],
      22 => dst[22],
      23 => dst[23],
      24 => dst[24],
      25 => dst[25],
      26 => dst[26],
      27 => dst[27],
      28 => dst[28],
      29 => dst[29],
      30 => dst[30]
    }, default: dst[31], width: 1)
    e_bit_value <= mux((exe_cmd == lit(39, width: 7)), (~e_bit_selected), (~(exe_cmd == lit(38, width: 7))))
    e_bit_result <= case_expr(e_bit_selector, {
      0 => cat(dst[31..1], e_bit_value),
      1 => cat(dst[31..2], e_bit_value, dst[0]),
      2 => cat(dst[31..3], e_bit_value, dst[1..0]),
      3 => cat(dst[31..4], e_bit_value, dst[2..0]),
      4 => cat(dst[31..5], e_bit_value, dst[3..0]),
      5 => cat(dst[31..6], e_bit_value, dst[4..0]),
      6 => cat(dst[31..7], e_bit_value, dst[5..0]),
      7 => cat(dst[31..8], e_bit_value, dst[6..0]),
      8 => cat(dst[31..9], e_bit_value, dst[7..0]),
      9 => cat(dst[31..10], e_bit_value, dst[8..0]),
      10 => cat(dst[31..11], e_bit_value, dst[9..0]),
      11 => cat(dst[31..12], e_bit_value, dst[10..0]),
      12 => cat(dst[31..13], e_bit_value, dst[11..0]),
      13 => cat(dst[31..14], e_bit_value, dst[12..0]),
      14 => cat(dst[31..15], e_bit_value, dst[13..0]),
      15 => cat(dst[31..16], e_bit_value, dst[14..0]),
      16 => cat(dst[31..17], e_bit_value, dst[15..0]),
      17 => cat(dst[31..18], e_bit_value, dst[16..0]),
      18 => cat(dst[31..19], e_bit_value, dst[17..0]),
      19 => cat(dst[31..20], e_bit_value, dst[18..0]),
      20 => cat(dst[31..21], e_bit_value, dst[19..0]),
      21 => cat(dst[31..22], e_bit_value, dst[20..0]),
      22 => cat(dst[31..23], e_bit_value, dst[21..0]),
      23 => cat(dst[31..24], e_bit_value, dst[22..0]),
      24 => cat(dst[31..25], e_bit_value, dst[23..0]),
      25 => cat(dst[31..26], e_bit_value, dst[24..0]),
      26 => cat(dst[31..27], e_bit_value, dst[25..0]),
      27 => cat(dst[31..28], e_bit_value, dst[26..0]),
      28 => cat(dst[31..29], e_bit_value, dst[27..0]),
      29 => cat(dst[31..30], e_bit_value, dst[28..0]),
      30 => cat(dst[31], e_bit_value, dst[29..0])
    }, default: cat(e_bit_value, dst[30..0]), width: 32)
    e_cr0_reg <= cat(
      cr0_pg, cr0_cd, cr0_nw, lit(0, width: 10), cr0_am, lit(0, width: 1), cr0_wp, lit(0, width: 10),
      cr0_ne, lit(1, width: 1), cr0_ts, cr0_em, cr0_mp, cr0_pe
    )
    e_cmpxchg_eq <= (((exe_is_8bit & (eax[7..0] == dst[7..0])) | (exe_operand_16bit & (eax[15..0] == dst[15..0]))) | (exe_operand_32bit & (eax == dst)))
    e_cmpxchg_sub <= (eax.resize(33) - dst.resize(33))
    e_cmpxchg_result <= mux(e_cmpxchg_eq, src, e_cmpxchg_sub[31..0])
    exe_cmd_loop_ecx <= mux(exe_address_16bit, (ecx[15..0] != lit(1, width: 16)), (ecx != lit(1, width: 32)))
    exe_cmd_loop_condition <= case_expr(exe_cmdex, {
      0 => (exe_cmd_loop_ecx & (zflag == lit(0, width: 1))),
      1 => (exe_cmd_loop_ecx & (zflag == lit(1, width: 1)))
    }, default: exe_cmd_loop_ecx, width: 1)
    _exe_cmd_lar_desc_invalid_21 = (((exe_descriptor[43..40] == lit(0, width: 4)) | (exe_descriptor[43..40] == lit(8, width: 4))) | (exe_descriptor[43..40] == lit(10, width: 4)))
    _exe_cmd_lar_desc_invalid_22 = ((~exe_descriptor[44]) & (_exe_cmd_lar_desc_invalid_21 | (exe_descriptor[43..40] == lit(13, width: 4))))
    _exe_cmd_lar_desc_invalid_23 = ((exe_descriptor[44] & ((~exe_descriptor[43]) | (exe_descriptor[43] & (~exe_descriptor[42])))) & exe_privilege_not_accepted)
    _exe_cmd_lar_desc_invalid_24 = (((exe_descriptor[43..40] == lit(14, width: 4)) | (exe_descriptor[43..40] == lit(6, width: 4))) | (exe_descriptor[43..40] == lit(15, width: 4)))
    _exe_cmd_lar_desc_invalid_25 = ((~exe_descriptor[44]) & (_exe_cmd_lar_desc_invalid_24 | (exe_descriptor[43..40] == lit(7, width: 4))))
    exe_cmd_lar_desc_invalid <= (((_exe_cmd_lar_desc_invalid_22 | _exe_cmd_lar_desc_invalid_23) | _exe_cmd_lar_desc_invalid_25) | ((~exe_descriptor[44]) & exe_privilege_not_accepted))
    _exe_cmd_lsl_desc_invalid_26 = (((exe_descriptor[43..40] != lit(9, width: 4)) & (exe_descriptor[43..40] != lit(11, width: 4))) & (exe_descriptor[43..40] != lit(1, width: 4)))
    _exe_cmd_lsl_desc_invalid_27 = ((_exe_cmd_lsl_desc_invalid_26 & (exe_descriptor[43..40] != lit(3, width: 4))) & (exe_descriptor[43..40] != lit(2, width: 4)))
    _exe_cmd_lsl_desc_invalid_28 = (((~exe_descriptor[44]) & _exe_cmd_lsl_desc_invalid_27) | ((~exe_descriptor[44]) & exe_privilege_not_accepted))
    exe_cmd_lsl_desc_invalid <= (_exe_cmd_lsl_desc_invalid_28 | _exe_cmd_lar_desc_invalid_23)
    _exe_cmd_verr_desc_invalid_29 = ((exe_descriptor[43] & (~exe_descriptor[41])) | ((exe_descriptor[43] & (~exe_descriptor[42])) & exe_privilege_not_accepted))
    exe_cmd_verr_desc_invalid <= (((~exe_descriptor[44]) | _exe_cmd_verr_desc_invalid_29) | ((~exe_descriptor[43]) & exe_privilege_not_accepted))
    exe_cmd_verw_desc_invalid <= (((~exe_descriptor[44]) | exe_descriptor[43]) | (((~exe_descriptor[43]) & (~exe_descriptor[41])) | exe_privilege_not_accepted))
    e_bound_min <= mux(exe_operand_16bit, cat(exe_buffer[15].replicate(16), exe_buffer[15..0]), exe_buffer)
    e_bound_max <= mux(exe_operand_16bit, cat(src[15].replicate(16), src[15..0]), src)
    e_bound_dst <= mux(exe_operand_16bit, cat(dst[15].replicate(16), dst[15..0]), dst)
    exe_bound_fault <= (((exe_cmd == lit(97, width: 7)) & (exe_cmdex == lit(1, width: 4))) & (e_bound_dst.slt(e_bound_min) | e_bound_dst.sgt(e_bound_max)))
    exe_new_tss_max <= mux(glob_descriptor[43..40].ule(lit(3, width: 4)), lit(43, width: 32), lit(103, width: 32))
    e_bcd_condition_cf <= ((dst[7..0] > lit(153, width: 8)) | cflag)
    exe_bcd_condition_af <= ((dst[3..0] > lit(9, width: 4)) | aflag)
    _exe_bcd_condition_cf_30 = mux((cflag | (exe_cmd == lit(114, width: 7))), (dst[7..0] > lit(249, width: 8)), (dst[7..0] < lit(6, width: 8)))
    exe_bcd_condition_cf <= (e_bcd_condition_cf | (exe_bcd_condition_af & _exe_bcd_condition_cf_30))
    e_aaa_sum_ax <= (dst[15..0] + lit(0x106, width: 16)).resize(16)
    e_aaa_result <= mux(exe_bcd_condition_af, cat(e_aaa_sum_ax[15..8], lit(0, width: 4), e_aaa_sum_ax[3..0]), cat(dst[15..8], lit(0, width: 4), dst[3..0]))
    e_aas_sub_ax <= (dst[15..0] - lit(0x106, width: 16))
    e_aas_result <= mux(exe_bcd_condition_af, cat(e_aas_sub_ax[15..8], lit(0, width: 4), e_aas_sub_ax[3..0]), cat(dst[15..8], lit(0, width: 4), dst[3..0]))
    e_daa_sum_low <= (dst[7..0] + lit(6, width: 8)).resize(8)
    e_daa_step1 <= mux(exe_bcd_condition_af, e_daa_sum_low, dst[7..0])
    e_daa_sum_high <= (e_daa_step1 + lit(96, width: 8)).resize(8)
    e_daa_result <= mux(e_bcd_condition_cf, e_daa_sum_high, e_daa_step1)
    e_das_sub_low <= (dst[7..0] - lit(6, width: 8))
    e_das_step1 <= mux(exe_bcd_condition_af, e_das_sub_low, dst[7..0])
    e_das_sub_high <= (e_das_step1 - lit(96, width: 8))
    e_das_result <= mux(e_bcd_condition_cf, e_das_sub_high, e_das_step1)
    _e_bit_scan_forward_31 = mux(src[29], lit(29, width: 5), mux(src[30], lit(30, width: 5), mux(src[31], lit(31, width: 5), lit(0, width: 5))))
    _e_bit_scan_forward_32 = mux(src[26], lit(26, width: 5), mux(src[27], lit(27, width: 5), mux(src[28], lit(28, width: 5), _e_bit_scan_forward_31)))
    _e_bit_scan_forward_33 = mux(src[23], lit(23, width: 5), mux(src[24], lit(24, width: 5), mux(src[25], lit(25, width: 5), _e_bit_scan_forward_32)))
    _e_bit_scan_forward_34 = mux(src[20], lit(20, width: 5), mux(src[21], lit(21, width: 5), mux(src[22], lit(22, width: 5), _e_bit_scan_forward_33)))
    _e_bit_scan_forward_35 = mux(src[17], lit(17, width: 5), mux(src[18], lit(18, width: 5), mux(src[19], lit(19, width: 5), _e_bit_scan_forward_34)))
    _e_bit_scan_forward_36 = mux(src[14], lit(14, width: 5), mux(src[15], lit(15, width: 5), mux(src[16], lit(16, width: 5), _e_bit_scan_forward_35)))
    _e_bit_scan_forward_37 = mux(src[11], lit(11, width: 5), mux(src[12], lit(12, width: 5), mux(src[13], lit(13, width: 5), _e_bit_scan_forward_36)))
    _e_bit_scan_forward_38 = mux(src[8], lit(8, width: 5), mux(src[9], lit(9, width: 5), mux(src[10], lit(10, width: 5), _e_bit_scan_forward_37)))
    _e_bit_scan_forward_39 = mux(src[5], lit(5, width: 5), mux(src[6], lit(6, width: 5), mux(src[7], lit(7, width: 5), _e_bit_scan_forward_38)))
    _e_bit_scan_forward_40 = mux(src[2], lit(2, width: 5), mux(src[3], lit(3, width: 5), mux(src[4], lit(4, width: 5), _e_bit_scan_forward_39)))
    e_bit_scan_forward <= mux(src[0], lit(0, width: 5), mux(src[1], lit(1, width: 5), _e_bit_scan_forward_40))
    e_src_ze <= mux(exe_operand_16bit, cat(lit(0, width: 16), src[15..0]), src)
    _e_bit_scan_reverse_41 = mux(e_src_ze[3], lit(3, width: 5), mux(e_src_ze[2], lit(2, width: 5), mux(e_src_ze[1], lit(1, width: 5), lit(0, width: 5))))
    _e_bit_scan_reverse_42 = mux(e_src_ze[6], lit(6, width: 5), mux(e_src_ze[5], lit(5, width: 5), mux(e_src_ze[4], lit(4, width: 5), _e_bit_scan_reverse_41)))
    _e_bit_scan_reverse_43 = mux(e_src_ze[9], lit(9, width: 5), mux(e_src_ze[8], lit(8, width: 5), mux(e_src_ze[7], lit(7, width: 5), _e_bit_scan_reverse_42)))
    _e_bit_scan_reverse_44 = mux(e_src_ze[11], lit(11, width: 5), mux(e_src_ze[10], lit(10, width: 5), _e_bit_scan_reverse_43))
    _e_bit_scan_reverse_45 = mux(e_src_ze[13], lit(13, width: 5), mux(e_src_ze[12], lit(12, width: 5), _e_bit_scan_reverse_44))
    _e_bit_scan_reverse_46 = mux(e_src_ze[15], lit(15, width: 5), mux(e_src_ze[14], lit(14, width: 5), _e_bit_scan_reverse_45))
    _e_bit_scan_reverse_47 = mux(e_src_ze[17], lit(17, width: 5), mux(e_src_ze[16], lit(16, width: 5), _e_bit_scan_reverse_46))
    _e_bit_scan_reverse_48 = mux(e_src_ze[19], lit(19, width: 5), mux(e_src_ze[18], lit(18, width: 5), _e_bit_scan_reverse_47))
    _e_bit_scan_reverse_49 = mux(e_src_ze[21], lit(21, width: 5), mux(e_src_ze[20], lit(20, width: 5), _e_bit_scan_reverse_48))
    _e_bit_scan_reverse_50 = mux(e_src_ze[23], lit(23, width: 5), mux(e_src_ze[22], lit(22, width: 5), _e_bit_scan_reverse_49))
    _e_bit_scan_reverse_51 = mux(e_src_ze[25], lit(25, width: 5), mux(e_src_ze[24], lit(24, width: 5), _e_bit_scan_reverse_50))
    _e_bit_scan_reverse_52 = mux(e_src_ze[27], lit(27, width: 5), mux(e_src_ze[26], lit(26, width: 5), _e_bit_scan_reverse_51))
    _e_bit_scan_reverse_53 = mux(e_src_ze[29], lit(29, width: 5), mux(e_src_ze[28], lit(28, width: 5), _e_bit_scan_reverse_52))
    e_bit_scan_reverse <= mux(e_src_ze[31], lit(31, width: 5), mux(e_src_ze[30], lit(30, width: 5), _e_bit_scan_reverse_53))
    e_bit_scan_zero <= mux(exe_operand_16bit, (src[15..0] == lit(0, width: 16)), (src == lit(0, width: 32)))
    cond_0 <= ((exe_cmd == lit(1, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_1 <= ((exe_cmd == lit(1, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_2 <= (exe_cmd == lit(2, width: 7))
    cond_3 <= exe_mutex_current[1]
    cond_4 <= (exe_jecxz_condition & (exe_branch_eip > cs_limit))
    cond_5 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(12, width: 4)))
    cond_6 <= ((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_7 <= (glob_param_2 > glob_desc_limit)
    _cond_8_54 = (((exe_cmdex == lit(0, width: 4)) | (exe_cmdex == lit(2, width: 4))) | (exe_cmdex == lit(3, width: 4)))
    cond_8 <= ((exe_cmd == lit(3, width: 7)) & _cond_8_54)
    cond_9 <= (exe_cmdex == lit(0, width: 4))
    cond_10 <= exe_mutex_current[4]
    cond_11 <= exe_operand_32bit
    cond_12 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_13 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(4, width: 4)))
    cond_14 <= (glob_param_2 > cs_limit)
    cond_15 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(5, width: 4)))
    cond_16 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(6, width: 4)))
    cond_17 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(7, width: 4)))
    cond_18 <= (exe_operand_32bit & (glob_param_2 > cs_limit))
    cond_19 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(8, width: 4)))
    cond_20 <= exe_mutex_current[10]
    cond_21 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(9, width: 4)))
    cond_22 <= (exe_operand_16bit & (glob_param_2 > cs_limit))
    cond_23 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(10, width: 4)))
    cond_24 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(13, width: 4)))
    cond_25 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(14, width: 4)))
    cond_26 <= ((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(15, width: 4)))
    cond_27 <= ((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_28 <= ((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(5, width: 4)))
    cond_29 <= ((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(8, width: 4)))
    cond_30 <= ((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(9, width: 4)))
    cond_31 <= ((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(10, width: 4)))
    cond_32 <= ((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_33 <= ((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(11, width: 4)))
    cond_34 <= ((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(13, width: 4)))
    cond_35 <= (glob_param_3[15..2] == lit(0, width: 14))
    cond_36 <= exe_ready
    cond_37 <= ((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(15, width: 4)))
    cond_38 <= ss_cache[54]
    cond_39 <= ((exe_cmd == lit(5, width: 7)) & ((exe_cmdex == lit(0, width: 4)) | (exe_cmdex == lit(1, width: 4))))
    cond_40 <= ((exe_cmd == lit(5, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_41 <= ((exe_cmd == lit(5, width: 7)) & (exe_cmdex == lit(3, width: 4)))
    cond_42 <= glob_descriptor_2[54]
    cond_43 <= ((exe_cmd == lit(5, width: 7)) & (exe_cmdex == lit(4, width: 4)))
    cond_44 <= (glob_param_2 > glob_desc_2_limit)
    cond_45 <= ((exe_cmd == lit(5, width: 7)) & (exe_cmdex == lit(5, width: 4)))
    cond_46 <= ((exe_cmd == lit(5, width: 7)) & (exe_cmdex == lit(6, width: 4)))
    cond_47 <= ((exe_cmd == lit(6, width: 7)) & (cat(exe_cmdex[3], lit(0, width: 3)) == lit(0, width: 4)))
    cond_48 <= ((exe_cmd == lit(6, width: 7)) & (cat(exe_cmdex[3], lit(0, width: 3)) == lit(8, width: 4)))
    cond_49 <= (exe_cmd == lit(7, width: 7))
    cond_50 <= (exe_cmd == lit(8, width: 7))
    cond_51 <= exe_mutex_current[8]
    cond_52 <= (exe_condition & (exe_branch_eip > cs_limit))
    cond_53 <= ((exe_cmd == lit(9, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_54 <= (cpl > lit(0, width: 2))
    cond_55 <= ((exe_cmd == lit(9, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_56 <= (~(e_invd_code_done & e_invd_data_done))
    cond_57 <= ((exe_cmd == lit(10, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_58 <= ((exe_cmd == lit(10, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_59 <= (~tlbflushsingle_done)
    cond_60 <= ((exe_cmd == lit(11, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    _cond_61_55 = ((exe_is_8bit & (e_io_allow_bits[0] != lit(0, width: 1))) | (((~exe_is_8bit) & exe_operand_16bit) & (e_io_allow_bits[1..0] != lit(0, width: 2))))
    cond_61 <= (_cond_61_55 | (((~exe_is_8bit) & exe_operand_32bit) & (e_io_allow_bits != lit(0, width: 4))))
    cond_62 <= ((exe_cmd == lit(12, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_63 <= (exe_cmd == lit(13, width: 7))
    cond_64 <= (exe_cmd == lit(14, width: 7))
    cond_65 <= ((exe_cmd == lit(15, width: 7)) & (exe_cmdex != lit(2, width: 4)))
    cond_66 <= (exe_cmdex == lit(0, width: 4))
    cond_67 <= (exe_cmdex == lit(1, width: 4))
    cond_68 <= (exe_cmd == lit(16, width: 7))
    cond_69 <= (exe_cmd == lit(17, width: 7))
    cond_70 <= (exe_cmd == lit(18, width: 7))
    cond_71 <= (((exe_cmd == lit(20, width: 7)) | (exe_cmd == lit(21, width: 7))) & (exe_cmdex == lit(0, width: 4)))
    cond_72 <= (cpl != lit(0, width: 2))
    cond_73 <= ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(13, width: 4)))
    cond_74 <= ((exe_cmd == lit(29, width: 7)) & (exe_cmdex == lit(7, width: 4)))
    cond_75 <= (v8086_mode & (exe_descriptor[46..45] != lit(0, width: 2)))
    cond_76 <= ((~exe_trigger_gp_fault) & (glob_param_3[15..2] == lit(0, width: 14)))
    cond_77 <= ((exe_cmd == lit(29, width: 7)) & (exe_cmdex == lit(9, width: 4)))
    cond_78 <= ((exe_cmd == lit(29, width: 7)) & (exe_cmdex == lit(5, width: 4)))
    cond_79 <= ((exe_cmd == lit(30, width: 7)) & ((exe_cmdex == lit(4, width: 4)) | (exe_cmdex == lit(5, width: 4))))
    cond_80 <= ((~exe_mutex_current[10]) & exe_ready)
    cond_81 <= ((exe_cmd == lit(30, width: 7)) & (exe_cmdex == lit(6, width: 4)))
    cond_82 <= ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_83 <= ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_84 <= ((exc_soft_int_ib & v8086_mode) & (iopl < lit(3, width: 2)))
    cond_85 <= ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_86 <= (cat(lit(0, width: 6), exc_vector, lit(3, width: 2)) > idtr_limit)
    cond_87 <= ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(3, width: 4)))
    cond_88 <= ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(4, width: 4)))
    cond_89 <= ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(5, width: 4)))
    cond_90 <= ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(7, width: 4)))
    cond_91 <= ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(8, width: 4)))
    cond_92 <= (cat(lit(0, width: 5), exc_vector, lit(7, width: 3)) > idtr_limit)
    cond_93 <= ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(9, width: 4)))
    _cond_94_56 = (((exe_descriptor[43..40] != lit(5, width: 4)) & (exe_descriptor[43..40] != lit(14, width: 4))) & (exe_descriptor[43..40] != lit(6, width: 4)))
    _cond_94_57 = ((_cond_94_56 & (exe_descriptor[43..40] != lit(15, width: 4))) & (exe_descriptor[43..40] != lit(7, width: 4)))
    cond_94 <= (exe_descriptor[44] | (_cond_94_57 | (exc_soft_int & (exe_descriptor[46..45] < cpl))))
    cond_95 <= ((~exe_trigger_gp_fault) & (exe_descriptor[47] == lit(0, width: 1)))
    cond_96 <= ((exe_cmd == lit(29, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_97 <= (exe_int_2_int_trap_same_exception | (glob_param_2 > glob_desc_limit))
    cond_98 <= ((exe_cmd == lit(29, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_99 <= ((exe_cmd == lit(29, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_100 <= ((exe_cmd == lit(29, width: 7)) & (exe_cmdex == lit(3, width: 4)))
    cond_101 <= ((exe_cmd == lit(29, width: 7)) & exe_cmdex.uge(lit(10, width: 4)))
    cond_102 <= ((exe_cmd == lit(30, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_103 <= ((exe_cmd == lit(30, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_104 <= ((exe_cmd == lit(30, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_105 <= ((exe_cmd == lit(30, width: 7)) & (exe_cmdex == lit(3, width: 4)))
    cond_106 <= (exe_cmd == lit(31, width: 7))
    cond_107 <= mult_busy
    cond_108 <= (exe_cmd == lit(32, width: 7))
    cond_109 <= (exe_div_exception | div_busy)
    cond_110 <= ((exe_cmd == lit(33, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_111 <= protected_mode
    _cond_112_58 = (((glob_param_1[18..16] == lit(2, width: 3)) | (glob_param_1[18..16] == lit(7, width: 3))) | (glob_param_1[18..16] == lit(1, width: 3)))
    _cond_112_59 = (((glob_param_1[18..16] == lit(6, width: 3)) | (glob_param_1[18..16] == lit(7, width: 3))) & (glob_param_1[2] == lit(1, width: 1)))
    cond_112 <= ((_cond_112_58 & (glob_param_1[15..2] == lit(0, width: 14))) | _cond_112_59)
    cond_113 <= ((exe_cmd == lit(33, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_114 <= (~(protected_mode & (glob_param_1[15..2] == lit(0, width: 14))))
    cond_115 <= ((exe_load_seg_gp_fault | exe_load_seg_ss_fault) | exe_load_seg_np_fault)
    cond_116 <= (exe_cmd == lit(34, width: 7))
    cond_117 <= (cat(exe_cmd[6..2], lit(0, width: 2)) == lit(36, width: 7))
    cond_118 <= ((exe_cmd == lit(40, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_119 <= ((exe_cmd == lit(40, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_120 <= ((exe_cmd == lit(40, width: 7)) & (exe_cmdex == lit(6, width: 4)))
    cond_121 <= ((exe_cmd == lit(40, width: 7)) & (exe_cmdex == lit(8, width: 4)))
    cond_122 <= ((exe_cmd == lit(40, width: 7)) & (exe_cmdex == lit(9, width: 4)))
    cond_123 <= ((exe_cmd == lit(35, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_124 <= (v8086_mode & (iopl < lit(3, width: 2)))
    cond_125 <= ((exe_cmd == lit(35, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_126 <= ((exe_cmd == lit(35, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_127 <= ((~v8086_mode) & (glob_param_2 > cs_limit))
    cond_128 <= ((exe_cmd == lit(35, width: 7)) & (exe_cmdex == lit(3, width: 4)))
    cond_129 <= ((exe_cmd == lit(35, width: 7)) & (exe_cmdex == lit(5, width: 4)))
    cond_130 <= glob_param_1[2]
    cond_131 <= ((exe_cmd == lit(35, width: 7)) & (exe_cmdex == lit(6, width: 4)))
    cond_132 <= ((glob_param_2[1] | exe_descriptor[44]) | ((exe_descriptor[43..40] != lit(11, width: 4)) & (exe_descriptor[43..40] != lit(3, width: 4))))
    cond_133 <= (((glob_param_2[1] == lit(0, width: 1)) & (~exe_trigger_ts_fault)) & (~exe_descriptor[47]))
    cond_134 <= ((exe_cmd == lit(35, width: 7)) & exe_cmdex.uge(lit(10, width: 4)))
    cond_135 <= ((exe_cmd == lit(40, width: 7)) & (exe_cmdex == lit(10, width: 4)))
    cond_136 <= ((exe_cmd == lit(40, width: 7)) & (exe_cmdex == lit(3, width: 4)))
    cond_137 <= (glob_param_1[1..0] != glob_param_3[1..0])
    cond_138 <= ((exe_cmd == lit(41, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_139 <= ((exe_cmd == lit(41, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_140 <= ((exe_cmd == lit(41, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_141 <= ((exe_cmd == lit(43, width: 7)) | (exe_cmd == lit(42, width: 7)))
    cond_142 <= ((exe_cmd == lit(44, width: 7)) & (exe_decoder[13..12] == lit(1, width: 2)))
    cond_143 <= ((exe_cmd == lit(44, width: 7)) & (exe_decoder[13..12] != lit(1, width: 2)))
    cond_144 <= (exe_cmd == lit(45, width: 7))
    cond_145 <= ((exe_cmd == lit(46, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_146 <= ((exe_cmd == lit(46, width: 7)) & (exe_cmdex == lit(3, width: 4)))
    cond_147 <= (exe_modregrm_reg == lit(0, width: 3))
    cond_148 <= (exe_modregrm_reg == lit(2, width: 3))
    cond_149 <= (exe_modregrm_reg == lit(3, width: 3))
    cond_150 <= ((exe_cmd == lit(46, width: 7)) & (exe_cmdex == lit(4, width: 4)))
    cond_151 <= ((cpl > lit(0, width: 2)) | ((exe_modregrm_reg == lit(0, width: 3)) & ((src[31] & (~src[0])) | (src[29] & (~src[30])))))
    cond_152 <= ((exe_cmd == lit(46, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_153 <= ((exe_cmd == lit(47, width: 7)) | (exe_cmd == lit(48, width: 7)))
    cond_154 <= (exe_cmd == lit(49, width: 7))
    cond_155 <= (exe_cmdex[2..0] == lit(4, width: 3))
    cond_156 <= ((exe_cmd == lit(50, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_157 <= (cr0_em | cr0_ts)
    cond_158 <= (exe_cmd == lit(51, width: 7))
    cond_159 <= exe_condition
    cond_160 <= (exe_cmd == lit(52, width: 7))
    cond_161 <= exe_mutex_current[0]
    cond_162 <= ((exe_cmd == lit(53, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_163 <= ((exe_cmd == lit(53, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_164 <= ((exe_cmd == lit(53, width: 7)) & ((exe_cmdex == lit(2, width: 4)) | (exe_cmdex == lit(3, width: 4))))
    cond_165 <= (exe_cmdex == lit(2, width: 4))
    cond_166 <= (exe_cmd == lit(54, width: 7))
    cond_167 <= (exe_cmd == lit(55, width: 7))
    cond_168 <= (cat(exe_cmd[6..1], lit(0, width: 1)) == lit(56, width: 7))
    cond_169 <= ((exe_cmd == lit(58, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_170 <= ((exe_cmd == lit(58, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_171 <= (~(e_wbinvd_code_done & e_wbinvd_data_done))
    cond_172 <= (cat(exe_cmd[6..3], lit(0, width: 3)) == lit(64, width: 7))
    cond_173 <= ((exe_cmd[2..1] == lit(1, width: 2)) & exe_mutex_current[8])
    cond_174 <= (exe_cmd == lit(59, width: 7))
    cond_175 <= (exe_cmd == lit(60, width: 7))
    cond_176 <= (exe_mutex_current[1] | (exe_mutex_current[8] & ((exe_cmdex == lit(0, width: 4)) | (exe_cmdex == lit(1, width: 4)))))
    cond_177 <= (exe_cmd_loop_condition & (exe_branch_eip > cs_limit))
    cond_178 <= (exe_cmd == lit(61, width: 7))
    cond_179 <= (exe_cmd == lit(62, width: 7))
    cond_180 <= ((exe_cmd == lit(63, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_181 <= ((exe_cmd == lit(63, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_182 <= ((v8086_mode | real_mode) & (glob_param_2 > cs_limit))
    cond_183 <= ((exe_cmd == lit(63, width: 7)) & (exe_cmdex == lit(4, width: 4)))
    cond_184 <= ((exe_cmd == lit(63, width: 7)) & (exe_cmdex == lit(8, width: 4)))
    cond_185 <= ((exe_cmd == lit(63, width: 7)) & (exe_cmdex == lit(9, width: 4)))
    cond_186 <= ((exe_cmd == lit(63, width: 7)) & (exe_cmdex == lit(10, width: 4)))
    cond_187 <= ((exe_cmd == lit(63, width: 7)) & ((exe_cmdex == lit(3, width: 4)) | (exe_cmdex == lit(5, width: 4))))
    cond_188 <= (exe_cmdex == lit(3, width: 4))
    cond_189 <= (exe_cmd == lit(72, width: 7))
    cond_190 <= ((exe_cmd == lit(73, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_191 <= ((exe_cmd == lit(73, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_192 <= ((exe_cmd == lit(73, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_193 <= (exe_cmd == lit(74, width: 7))
    cond_194 <= (exe_cmdex == lit(1, width: 4))
    cond_195 <= ((exe_cmd == lit(77, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_196 <= ((exe_cmd == lit(77, width: 7)) & ((exe_cmdex == lit(1, width: 4)) | (exe_cmdex == lit(0, width: 4))))
    cond_197 <= ((exe_cmdex == lit(1, width: 4)) & exe_mutex_current[2])
    cond_198 <= (exe_cmd == lit(78, width: 7))
    cond_199 <= (((exe_cmd == lit(79, width: 7)) | (exe_cmd == lit(80, width: 7))) & (exe_cmdex == lit(2, width: 4)))
    _cond_200_60 = (((exe_cmd == lit(79, width: 7)) | (exe_cmd == lit(80, width: 7))) | (exe_cmd == lit(81, width: 7)))
    cond_200 <= ((_cond_200_60 | (exe_cmd == lit(82, width: 7))) & (exe_cmdex == lit(1, width: 4)))
    cond_201 <= (((exe_cmd == lit(3, width: 7)) & (exe_cmdex == lit(11, width: 4))) | ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(9, width: 4))))
    _cond_202_61 = (((exe_descriptor[43..40] == lit(1, width: 4)) | (exe_descriptor[43..40] == lit(9, width: 4))) & exe_selector[2])
    _cond_202_62 = (((exe_descriptor[46..45] < cpl) | (exe_descriptor[46..45] < exe_selector[1..0])) | _cond_202_61)
    _cond_202_63 = ((_cond_202_62 | (exe_descriptor[43..40] == lit(0, width: 4))) | (exe_descriptor[43..40] == lit(8, width: 4)))
    _cond_202_64 = ((_cond_202_63 | (exe_descriptor[43..40] == lit(10, width: 4))) | (exe_descriptor[43..40] == lit(13, width: 4)))
    _cond_202_65 = ((_cond_202_64 | (exe_descriptor[43..40] == lit(2, width: 4))) | (exe_descriptor[43..40] == lit(3, width: 4)))
    _cond_202_66 = ((_cond_202_65 | (exe_descriptor[43..40] == lit(6, width: 4))) | (exe_descriptor[43..40] == lit(7, width: 4)))
    _cond_202_67 = ((_cond_202_66 | (exe_descriptor[43..40] == lit(11, width: 4))) | (exe_descriptor[43..40] == lit(14, width: 4)))
    _cond_202_68 = ((exe_descriptor[44] == lit(0, width: 1)) & (_cond_202_67 | (exe_descriptor[43..40] == lit(15, width: 4))))
    _cond_202_69 = ((exe_descriptor[43] & (~exe_descriptor[42])) & ((exe_descriptor[46..45] != cpl) | (exe_selector[1..0] > cpl)))
    _cond_202_70 = (((~exe_descriptor[43]) | _cond_202_69) | ((exe_descriptor[43] & exe_descriptor[42]) & (exe_descriptor[46..45] > cpl)))
    cond_202 <= (((glob_param_1[15..2] == lit(0, width: 14)) | _cond_202_68) | (exe_descriptor[44] & _cond_202_70))
    _cond_203_71 = ((exe_descriptor[44] | (exe_descriptor[43..40] == lit(1, width: 4))) | (exe_descriptor[43..40] == lit(9, width: 4)))
    _cond_203_72 = ((_cond_203_71 | (exe_descriptor[43..40] == lit(4, width: 4))) | (exe_descriptor[43..40] == lit(12, width: 4)))
    cond_203 <= (((~exe_trigger_gp_fault) & (exe_descriptor[47] == lit(0, width: 1))) & (_cond_203_72 | (exe_descriptor[43..40] == lit(5, width: 4))))
    cond_204 <= (((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(2, width: 4))) | ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(13, width: 4))))
    cond_205 <= (exe_cmd == lit(4, width: 7))
    cond_206 <= (exe_cmd == lit(87, width: 7))
    _cond_207_73 = (((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(4, width: 4))) | ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(15, width: 4))))
    cond_207 <= (_cond_207_73 | ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(12, width: 4))))
    cond_208 <= ((glob_param_1[2] | glob_descriptor[44]) | ((glob_descriptor[43..40] != lit(9, width: 4)) & (glob_descriptor[43..40] != lit(1, width: 4))))
    cond_209 <= (exe_cmd == lit(28, width: 7))
    cond_210 <= (exe_cmd != lit(28, width: 7))
    cond_211 <= (((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(6, width: 4))) | ((exe_cmd == lit(28, width: 7)) & (exe_cmdex == lit(14, width: 4))))
    _cond_212_74 = (((glob_param_1[15..2] == lit(0, width: 14)) | (glob_descriptor[44] == lit(0, width: 1))) | (~glob_descriptor[43]))
    cond_212 <= (_cond_212_74 | (glob_descriptor[46..45] > cpl))
    cond_213 <= (((exe_cmd == lit(4, width: 7)) & (exe_cmdex == lit(14, width: 4))) | ((exe_cmd == lit(29, width: 7)) & (exe_cmdex == lit(8, width: 4))))
    _cond_214_75 = ((glob_param_5[0] | (glob_param_1[1..0] != glob_descriptor_2[46..45])) | (glob_descriptor[46..45] != glob_descriptor_2[46..45]))
    cond_214 <= (((_cond_214_75 | (glob_descriptor[44] == lit(0, width: 1))) | glob_descriptor[43]) | ((~glob_descriptor[43]) & (~glob_descriptor[41])))
    cond_215 <= (((glob_param_5[0] == lit(0, width: 1)) & (~exe_trigger_ts_fault)) & (~glob_descriptor[47]))
    cond_216 <= (exe_cmd == lit(83, width: 7))
    cond_217 <= (exe_cmd == lit(84, width: 7))
    cond_218 <= exe_mutex_current[2]
    cond_219 <= (exe_cmd == lit(85, width: 7))
    cond_220 <= (exe_cmd == lit(86, width: 7))
    cond_221 <= (exe_mutex_current[4] | exe_mutex_current[8])
    cond_222 <= ((exe_cmd == lit(87, width: 7)) & _cond_8_54)
    cond_223 <= ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_224 <= ((exe_cmd == lit(3, width: 7)) & exe_mutex_current[4])
    cond_225 <= ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(4, width: 4)))
    cond_226 <= ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(5, width: 4)))
    cond_227 <= ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(6, width: 4)))
    cond_228 <= ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(7, width: 4)))
    cond_229 <= ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(8, width: 4)))
    cond_230 <= ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(11, width: 4)))
    cond_231 <= ((exe_cmd == lit(87, width: 7)) & (exe_cmdex == lit(12, width: 4)))
    cond_232 <= ((exe_cmd == lit(88, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    _cond_233_76 = (_cond_212_74 | ((exe_descriptor[43] & (~exe_descriptor[42])) & (exe_descriptor[46..45] != cpl)))
    cond_233 <= (_cond_233_76 | ((exe_descriptor[43] & exe_descriptor[42]) & (exe_descriptor[46..45] > cpl)))
    cond_234 <= ((exe_cmd == lit(88, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_235 <= ((exe_cmd == lit(88, width: 7)) & (exe_cmdex == lit(3, width: 4)))
    cond_236 <= ((exe_cmd == lit(89, width: 7)) & ((exe_cmdex == lit(1, width: 4)) | (exe_cmdex == lit(0, width: 4))))
    cond_237 <= ((exe_cmdex == lit(1, width: 4)) & exe_mutex_current[2])
    cond_238 <= ((exe_cmd == lit(89, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_239 <= (exe_cmd == lit(90, width: 7))
    cond_240 <= ((exe_cmd == lit(94, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_241 <= ((exe_cmd == lit(95, width: 7)) | (exe_cmd == lit(96, width: 7)))
    cond_242 <= ((protected_mode & (iopl < cpl)) | (v8086_mode & (iopl != lit(3, width: 2))))
    cond_243 <= ((exe_cmd == lit(97, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_244 <= ((exe_cmd == lit(97, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_245 <= exe_bound_fault
    cond_246 <= ((exe_cmd == lit(99, width: 7)) & (exe_cmdex == lit(1, width: 4)))
    cond_247 <= (glob_desc_limit < exe_new_tss_max)
    cond_248 <= (tr_limit < mux(tr_cache[43..40].ule(lit(3, width: 4)), lit(41, width: 32), lit(95, width: 32)))
    cond_249 <= ((exe_cmd == lit(99, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    cond_250 <= ((~tlbcheck_done) & (~tlbcheck_page_fault))
    cond_251 <= tlbcheck_page_fault
    cond_252 <= ((exe_cmd == lit(99, width: 7)) & (exe_cmdex == lit(3, width: 4)))
    cond_253 <= ((exe_cmd == lit(99, width: 7)) & (exe_cmdex == lit(4, width: 4)))
    cond_254 <= ((exe_cmd == lit(99, width: 7)) & (exe_cmdex == lit(5, width: 4)))
    cond_255 <= ((exe_cmd == lit(99, width: 7)) & (exe_cmdex == lit(7, width: 4)))
    cond_256 <= ((exe_cmd == lit(99, width: 7)) & (exe_cmdex == lit(8, width: 4)))
    cond_257 <= ((exe_cmd == lit(99, width: 7)) & (exe_cmdex == lit(10, width: 4)))
    cond_258 <= (((exe_cmd == lit(99, width: 7)) & exe_cmdex.uge(lit(12, width: 4))) & exe_cmdex.ule(lit(14, width: 4)))
    cond_259 <= (exe_cmd == lit(100, width: 7))
    cond_260 <= exe_cmdex.ule(lit(7, width: 4))
    cond_261 <= (exe_cmdex > lit(7, width: 4))
    cond_262 <= (exe_cmd == lit(101, width: 7))
    cond_263 <= ((exe_cmd == lit(102, width: 7)) & (exe_cmdex == lit(0, width: 4)))
    cond_264 <= ((exe_cmd == lit(102, width: 7)) & (exe_cmdex == lit(2, width: 4)))
    _cond_265_77 = ((exe_descriptor[44] | (exe_descriptor[43..40] != lit(2, width: 4))) | (exe_descriptor[47] == lit(0, width: 1)))
    cond_265 <= ((glob_param_2[2] | (glob_param_2[2..0] == lit(2, width: 3))) | ((glob_param_2[2..0] == lit(0, width: 3)) & _cond_265_77))
    cond_266 <= ((exe_cmd == lit(102, width: 7)) & (exe_cmdex == lit(3, width: 4)))
    cond_267 <= (~v8086_mode)
    _cond_268_78 = (((exe_descriptor[44] == lit(0, width: 1)) | exe_descriptor[43]) | ((~exe_descriptor[43]) & (~exe_descriptor[41])))
    _cond_268_79 = (exe_descriptor[47] & ((exe_descriptor[46..45] != wr_task_rpl) | (exe_descriptor[46..45] != exe_selector[1..0])))
    cond_268 <= ((glob_param_2[1..0] != lit(0, width: 2)) | (_cond_268_78 | _cond_268_79))
    _cond_269_80 = (((glob_param_2[1..0] == lit(0, width: 2)) & exe_descriptor[44]) & ((~exe_descriptor[43]) & exe_descriptor[41]))
    cond_269 <= (_cond_269_80 & (~exe_descriptor[47]))
    cond_270 <= (((exe_cmd == lit(102, width: 7)) & exe_cmdex.uge(lit(4, width: 4))) & exe_cmdex.ule(lit(7, width: 4)))
    _cond_271_81 = (((exe_descriptor[44] == lit(0, width: 1)) | (exe_descriptor[43] & (~exe_descriptor[41]))) | _exe_load_seg_gp_fault_9)
    cond_271 <= ((glob_param_2[1..0] == lit(2, width: 2)) | ((glob_param_2[1..0] == lit(0, width: 2)) & _cond_271_81))
    cond_272 <= (((glob_param_2[1..0] == lit(0, width: 2)) & (~exe_trigger_ts_fault)) & (~exe_descriptor[47]))
    cond_273 <= ((exe_cmd == lit(102, width: 7)) & (exe_cmdex == lit(8, width: 4)))
    _cond_274_82 = (((exe_descriptor[44] == lit(0, width: 1)) | (~exe_descriptor[43])) | ((exe_descriptor[43] & (~exe_descriptor[42])) & (exe_descriptor[46..45] != exe_selector[1..0])))
    _cond_274_83 = (_cond_274_82 | ((exe_descriptor[43] & exe_descriptor[42]) & (exe_descriptor[46..45] > exe_selector[1..0])))
    cond_274 <= ((glob_param_2[1..0] != lit(0, width: 2)) | _cond_274_83)
    cond_275 <= ((exe_cmd == lit(102, width: 7)) & (exe_cmdex == lit(9, width: 4)))
    cond_276 <= ((exe_cmd == lit(102, width: 7)) & (exe_cmdex == lit(10, width: 4)))
    cond_277 <= (exe_eip > cs_limit)
    cond_278 <= (exe_cmd == lit(103, width: 7))
    cond_279 <= (exe_cmd == lit(104, width: 7))
    cond_280 <= (exe_cmdex == lit(0, width: 4))
    cond_281 <= (exe_cmdex == lit(1, width: 4))
    cond_282 <= (exe_cmd == lit(105, width: 7))
    cond_283 <= (exe_cmd == lit(106, width: 7))
    cond_284 <= ((exe_cmd == lit(108, width: 7)) | (exe_cmd == lit(107, width: 7)))
    cond_285 <= (exe_cmd == lit(109, width: 7))
    cond_286 <= ((exe_cmd == lit(110, width: 7)) & ((exe_cmdex == lit(0, width: 4)) | (exe_cmdex == lit(1, width: 4))))
    cond_287 <= (exe_cmdex == lit(1, width: 4))
    cond_288 <= ((exe_cmdex == lit(0, width: 4)) & (exe_modregrm_reg == lit(0, width: 3)))
    cond_289 <= ((exe_cmdex == lit(0, width: 4)) & (exe_modregrm_reg == lit(1, width: 3)))
    cond_290 <= ((exe_cmdex == lit(0, width: 4)) & (exe_modregrm_reg == lit(2, width: 3)))
    cond_291 <= ((exe_cmdex == lit(0, width: 4)) & (exe_modregrm_reg == lit(3, width: 3)))
    cond_292 <= ((exe_cmdex == lit(0, width: 4)) & ((exe_modregrm_reg == lit(4, width: 3)) | (exe_modregrm_reg == lit(6, width: 3))))
    cond_293 <= ((exe_cmdex == lit(0, width: 4)) & ((exe_modregrm_reg == lit(5, width: 3)) | (exe_modregrm_reg == lit(7, width: 3))))
    cond_294 <= dr7[13]
    cond_295 <= (exe_cmd == lit(111, width: 7))
    _cond_296_84 = (((exe_cmd == lit(112, width: 7)) | (exe_cmd == lit(113, width: 7))) | (exe_cmd == lit(114, width: 7)))
    cond_296 <= (_cond_296_84 | (exe_cmd == lit(115, width: 7)))
    cond_297 <= (cat(exe_cmd[6..1], lit(0, width: 1)) == lit(116, width: 7))
    cond_298 <= (exe_cmd == lit(116, width: 7))
    cond_299 <= (exe_cmd == lit(117, width: 7))
    _exe_buffer_to_reg_85 = mux(((exe_cmdex == lit(15, width: 4)) & glob_descriptor[43..40].ule(lit(3, width: 4))), lit(0, width: 32), src)
    _exe_buffer_to_reg_86 = mux((cond_258 & cond_36), src, mux((cond_262 & cond_36), _exe_buffer_to_reg_85, mux((cond_285 & cond_36), src, exe_buffer)))
    _exe_buffer_to_reg_87 = mux((cond_162 & (~cond_10)), exe_enter_offset, mux(cond_191, dst, mux(cond_243, src, _exe_buffer_to_reg_86)))
    exe_buffer_to_reg <= mux(cond_0, dst, mux((cond_134 & cond_36), src, mux(cond_139, src, _exe_buffer_to_reg_87)))
    _tlbcheck_rw_88 = mux(cond_253, lit(1, width: 1), mux(cond_254, lit(1, width: 1), mux(cond_255, lit(1, width: 1), cond_256)))
    tlbcheck_rw <= mux(cond_249, lit(0, width: 1), mux(cond_252, lit(0, width: 1), _tlbcheck_rw_88))
    exe_cmpxchg_switch <= cond_160
    wbinvddata_do <= mux(cond_170, (~e_wbinvd_data_done), lit(0, width: 1))
    exe_trigger_ss_fault <= mux((cond_213 & cond_215), lit(1, width: 1), ((cond_266 & cond_267) & cond_269))
    _offset_ret_89 = mux(cond_183, (exe_decoder[0] == lit(0, width: 1)), mux((cond_187 & cond_188), (exe_decoder[0] == lit(0, width: 1)), lit(0, width: 1)))
    offset_ret <= mux((cond_65 & cond_67), lit(1, width: 1), _offset_ret_89)
    exe_buffer_shift_word <= mux((cond_262 & cond_36), (exe_cmdex > lit(8, width: 4)), lit(0, width: 1))
    _exe_buffer_shift_90 = mux((cond_258 & cond_36), lit(1, width: 1), mux((cond_262 & cond_36), exe_cmdex.ule(lit(8, width: 4)), (cond_285 & cond_36)))
    exe_buffer_shift <= mux((cond_134 & cond_36), lit(1, width: 1), _exe_buffer_shift_90)
    offset_ret_far_se <= (cond_187 & cond_188)
    _exe_eip_from_glob_param_2_91 = mux(cond_229, lit(1, width: 1), mux(cond_231, lit(1, width: 1), mux(cond_235, lit(1, width: 1), cond_276)))
    _exe_eip_from_glob_param_2_92 = mux(cond_186, lit(1, width: 1), mux(cond_187, lit(1, width: 1), mux(cond_225, lit(1, width: 1), _exe_eip_from_glob_param_2_91)))
    _exe_eip_from_glob_param_2_93 = mux(cond_119, lit(1, width: 1), mux(cond_122, lit(1, width: 1), mux(cond_128, lit(1, width: 1), _exe_eip_from_glob_param_2_92)))
    _exe_eip_from_glob_param_2_94 = mux(cond_78, lit(1, width: 1), mux(cond_81, lit(1, width: 1), mux(cond_90, lit(1, width: 1), _exe_eip_from_glob_param_2_93)))
    _exe_eip_from_glob_param_2_95 = mux(cond_33, lit(1, width: 1), mux(cond_46, lit(1, width: 1), mux(cond_65, lit(1, width: 1), _exe_eip_from_glob_param_2_94)))
    exe_eip_from_glob_param_2 <= mux(cond_13, lit(1, width: 1), mux(cond_23, lit(1, width: 1), mux(cond_27, lit(1, width: 1), _exe_eip_from_glob_param_2_95)))
    exe_task_switch_finished <= cond_276
    offset_esp <= cond_5
    _exe_trigger_np_fault_96 = mux((cond_232 & cond_95), lit(1, width: 1), mux(((cond_270 & cond_267) & cond_272), lit(1, width: 1), ((cond_273 & cond_267) & cond_272)))
    _exe_trigger_np_fault_97 = mux((cond_207 & cond_95), lit(1, width: 1), mux((cond_211 & cond_95), lit(1, width: 1), _exe_trigger_np_fault_96))
    _exe_trigger_np_fault_98 = mux((cond_131 & cond_133), lit(1, width: 1), mux((cond_201 & cond_203), lit(1, width: 1), _exe_trigger_np_fault_97))
    exe_trigger_np_fault <= mux((cond_93 & cond_95), lit(1, width: 1), _exe_trigger_np_fault_98)
    offset_iret <= cond_118
    exe_eip_from_glob_param_2_16bit <= cond_135
    _exe_trigger_gp_fault_99 = mux(((cond_241 & (~cond_51)) & cond_242), lit(1, width: 1), mux((cond_276 & cond_277), lit(1, width: 1), ((cond_286 & (~cond_294)) & cond_54)))
    _exe_trigger_gp_fault_100 = mux((cond_234 & cond_7), lit(1, width: 1), mux(((cond_240 & (~cond_51)) & cond_124), lit(1, width: 1), _exe_trigger_gp_fault_99))
    _exe_trigger_gp_fault_101 = mux((cond_230 & cond_7), lit(1, width: 1), mux((cond_232 & cond_233), lit(1, width: 1), _exe_trigger_gp_fault_100))
    _exe_trigger_gp_fault_102 = mux((cond_225 & cond_14), lit(1, width: 1), mux((cond_228 & cond_14), lit(1, width: 1), _exe_trigger_gp_fault_101))
    _exe_trigger_gp_fault_103 = mux((cond_211 & cond_212), lit(1, width: 1), mux(((cond_220 & (~cond_221)) & cond_124), lit(1, width: 1), _exe_trigger_gp_fault_102))
    _exe_trigger_gp_fault_104 = mux((cond_201 & cond_202), lit(1, width: 1), mux((cond_207 & cond_208), lit(1, width: 1), _exe_trigger_gp_fault_103))
    _exe_trigger_gp_fault_105 = mux((cond_183 & cond_7), lit(1, width: 1), mux((cond_184 & cond_44), lit(1, width: 1), _exe_trigger_gp_fault_104))
    _exe_trigger_gp_fault_106 = mux((cond_179 & cond_54), lit(1, width: 1), mux((cond_181 & cond_182), lit(1, width: 1), _exe_trigger_gp_fault_105))
    _exe_trigger_gp_fault_107 = mux((cond_169 & cond_54), lit(1, width: 1), mux(((cond_175 & (~cond_176)) & cond_177), lit(1, width: 1), _exe_trigger_gp_fault_106))
    _exe_trigger_gp_fault_108 = mux((cond_150 & cond_151), lit(1, width: 1), mux((cond_153 & cond_72), lit(1, width: 1), _exe_trigger_gp_fault_107))
    _exe_trigger_gp_fault_109 = mux((cond_145 & cond_54), lit(1, width: 1), mux((cond_146 & cond_54), lit(1, width: 1), _exe_trigger_gp_fault_108))
    _exe_trigger_gp_fault_110 = mux((cond_126 & cond_127), lit(1, width: 1), mux((cond_136 & cond_137), lit(1, width: 1), _exe_trigger_gp_fault_109))
    _exe_trigger_gp_fault_111 = mux((cond_120 & cond_44), lit(1, width: 1), mux((cond_123 & cond_124), lit(1, width: 1), _exe_trigger_gp_fault_110))
    _exe_trigger_gp_fault_112 = mux(((cond_110 & cond_111) & cond_112), lit(1, width: 1), mux((cond_118 & cond_7), lit(1, width: 1), _exe_trigger_gp_fault_111))
    _exe_trigger_gp_fault_113 = mux((cond_93 & cond_94), lit(1, width: 1), mux((cond_96 & cond_97), lit(1, width: 1), _exe_trigger_gp_fault_112))
    _exe_trigger_gp_fault_114 = mux((cond_89 & cond_14), lit(1, width: 1), mux((cond_91 & cond_92), lit(1, width: 1), _exe_trigger_gp_fault_113))
    _exe_trigger_gp_fault_115 = mux((cond_83 & cond_84), lit(1, width: 1), mux((cond_85 & cond_86), lit(1, width: 1), _exe_trigger_gp_fault_114))
    _exe_trigger_gp_fault_116 = mux((cond_74 & cond_75), lit(1, width: 1), mux((cond_77 & cond_44), lit(1, width: 1), _exe_trigger_gp_fault_115))
    _exe_trigger_gp_fault_117 = mux((cond_65 & cond_14), lit(1, width: 1), mux((cond_71 & cond_72), lit(1, width: 1), _exe_trigger_gp_fault_116))
    _exe_trigger_gp_fault_118 = mux((cond_60 & cond_61), lit(1, width: 1), mux((cond_62 & cond_54), lit(1, width: 1), _exe_trigger_gp_fault_117))
    _exe_trigger_gp_fault_119 = mux((cond_53 & cond_54), lit(1, width: 1), mux((cond_57 & cond_54), lit(1, width: 1), _exe_trigger_gp_fault_118))
    _exe_trigger_gp_fault_120 = mux((cond_43 & cond_44), lit(1, width: 1), mux(((cond_50 & (~cond_51)) & cond_52), lit(1, width: 1), _exe_trigger_gp_fault_119))
    _exe_trigger_gp_fault_121 = mux((cond_21 & cond_22), lit(1, width: 1), mux((cond_31 & cond_7), lit(1, width: 1), _exe_trigger_gp_fault_120))
    _exe_trigger_gp_fault_122 = mux((cond_13 & cond_14), lit(1, width: 1), mux((cond_17 & cond_18), lit(1, width: 1), _exe_trigger_gp_fault_121))
    exe_trigger_gp_fault <= mux(((cond_2 & (~cond_3)) & cond_4), lit(1, width: 1), mux((cond_6 & cond_7), lit(1, width: 1), _exe_trigger_gp_fault_122))
    _exe_glob_descriptor_value_123 = mux((cond_184 & (~cond_44)), glob_descriptor_2, mux(cond_185, glob_descriptor_2, lit(0, width: 64)))
    _exe_glob_descriptor_value_124 = mux((cond_120 & (~cond_44)), glob_descriptor_2, mux(cond_121, glob_descriptor_2, _exe_glob_descriptor_value_123))
    _exe_glob_descriptor_value_125 = mux((cond_45 & cond_36), glob_descriptor_2, mux((cond_79 & cond_80), glob_descriptor_2, _exe_glob_descriptor_value_124))
    exe_glob_descriptor_value <= mux(cond_24, ss_cache, mux((cond_26 & (~cond_20)), glob_descriptor_2, _exe_glob_descriptor_value_125))
    offset_task <= cond_275
    _exe_glob_param_2_set_126 = mux((cond_223 & cond_11), lit(1, width: 1), mux((cond_223 & (~cond_11)), lit(1, width: 1), cond_276))
    _exe_glob_param_2_set_127 = mux((cond_222 & cond_11), lit(1, width: 1), mux((cond_222 & (~cond_11)), lit(1, width: 1), _exe_glob_param_2_set_126))
    _exe_glob_param_2_set_128 = mux(cond_28, lit(1, width: 1), mux(cond_73, lit(1, width: 1), mux(cond_200, lit(1, width: 1), _exe_glob_param_2_set_127)))
    _exe_glob_param_2_set_129 = mux((cond_12 & cond_11), lit(1, width: 1), mux((cond_12 & (~cond_11)), lit(1, width: 1), _exe_glob_param_2_set_128))
    exe_glob_param_2_set <= mux((cond_8 & cond_11), lit(1, width: 1), mux((cond_8 & (~cond_11)), lit(1, width: 1), _exe_glob_param_2_set_129))
    _offset_pop_130 = mux((cond_187 & cond_188), (exe_decoder[0] == lit(1, width: 1)), mux(cond_240, lit(1, width: 1), cond_285))
    _offset_pop_131 = mux(cond_180, lit(1, width: 1), mux(cond_183, (exe_decoder[0] == lit(1, width: 1)), _offset_pop_130))
    _offset_pop_132 = mux(cond_138, lit(1, width: 1), mux(cond_139, lit(1, width: 1), mux(cond_140, lit(1, width: 1), _offset_pop_131)))
    _offset_pop_133 = mux(cond_123, lit(1, width: 1), mux(cond_125, lit(1, width: 1), mux(cond_126, lit(1, width: 1), _offset_pop_132)))
    offset_pop <= mux((cond_65 & cond_66), lit(1, width: 1), mux(cond_116, lit(1, width: 1), _offset_pop_133))
    _exe_result2_134 = mux((cond_259 & cond_261), cat(lit(0, width: 16), e_seg_by_cmdex), mux(cond_263, src, mux((cond_286 & cond_287), src, mux(cond_295, dst, lit(0, width: 32)))))
    _exe_result2_135 = mux(cond_196, src, mux(cond_239, dst, mux(cond_240, src, mux((cond_259 & cond_260), src, _exe_result2_134))))
    _exe_result2_136 = mux(cond_174, mult_result[63..32], mux(cond_189, src, mux(cond_190, dst, mux(cond_195, src, _exe_result2_135))))
    _exe_result2_137 = mux(cond_150, src, mux(cond_153, src, mux(cond_160, dst, mux(cond_166, mult_result[63..32], _exe_result2_136))))
    _exe_result2_138 = mux(cond_108, div_result_remainder, mux(cond_141, div_result_remainder, mux(cond_145, src, _exe_result2_137)))
    exe_result2 <= mux(cond_106, mult_result[63..32], _exe_result2_138)
    _offset_new_stack_continue_139 = mux(cond_102, lit(1, width: 1), mux(cond_103, lit(1, width: 1), mux(cond_104, lit(1, width: 1), cond_105)))
    _offset_new_stack_continue_140 = mux(cond_40, lit(1, width: 1), mux(cond_41, lit(1, width: 1), mux(cond_101, lit(1, width: 1), _offset_new_stack_continue_139)))
    offset_new_stack_continue <= mux(cond_37, lit(1, width: 1), mux(cond_39, lit(1, width: 1), _offset_new_stack_continue_140))
    tlbflushsingle_do <= cond_58
    tlbflushsingle_address <= mux(cond_58, exe_linear, lit(0, width: 32))
    _exe_result_signals_141 = cat(
      e_shift_no_write, e_shift_oszapc_update, e_shift_cf_of_update, e_shift_oflag, e_shift_cflag
    )
    _exe_result_signals_142 = mux(cond_296, cat(lit(0, width: 3), exe_bcd_condition_af, exe_bcd_condition_cf), mux(cond_297, cat(lit(0, width: 4), e_bit_scan_zero), lit(0, width: 5)))
    _exe_result_signals_143 = mux((cond_175 & (~cond_176)), cat(lit(0, width: 4), exe_cmd_loop_condition), _exe_result_signals_142)
    _exe_result_signals_144 = mux(cond_160, cat(lit(0, width: 4), e_cmpxchg_eq), mux(cond_168, _exe_result_signals_141, _exe_result_signals_143))
    _exe_result_signals_145 = mux(cond_142, _exe_result_signals_141, mux(cond_143, _exe_result_signals_141, _exe_result_signals_144))
    _exe_result_signals_146 = mux(cond_68, cat(lit(0, width: 4), (dst[1..0] < src[1..0])), mux(cond_117, cat(lit(0, width: 4), e_bit_selected), _exe_result_signals_145))
    exe_result_signals <= mux((cond_2 & (~cond_3)), cat(lit(0, width: 4), exe_jecxz_condition), mux((cond_50 & (~cond_51)), cat(lit(0, width: 4), exe_condition), _exe_result_signals_146))
    _exe_result_push_147 = case_expr(exe_cmdex, {
      10 => cat(lit(0, width: 16), gs),
      11 => cat(lit(0, width: 16), fs),
      12 => cat(lit(0, width: 16), ds),
      13 => cat(lit(0, width: 16), es),
      14 => cat(lit(0, width: 16), ss)
    }, default: esp, width: 32)
    _exe_result_push_148 = mux(cond_275, cat(lit(0, width: 16), glob_param_3[15..0]), mux(cond_283, src, lit(0, width: 32)))
    _exe_result_push_149 = mux(cond_220, exe_pushf_eflags, mux(cond_236, src, mux(cond_238, src, mux(cond_257, exe_push_eflags, _exe_result_push_148))))
    _exe_result_push_150 = mux((cond_213 & cond_205), cat(lit(0, width: 16), ss), mux(cond_216, src, mux(cond_217, src, mux(cond_219, src, _exe_result_push_149))))
    _exe_result_push_151 = mux((cond_193 & cond_194), cat(src[7].replicate(24), src[7..0]), mux((cond_193 & (~cond_194)), src, _exe_result_push_150))
    _exe_result_push_152 = mux((cond_164 & cond_165), exe_buffer, mux((cond_164 & (~cond_165)), src, mux(cond_167, src, _exe_result_push_151)))
    _exe_result_push_153 = mux((cond_154 & cond_155), wr_esp_prev, mux((cond_154 & (~cond_155)), src, mux(cond_162, ebp, _exe_result_push_152)))
    _exe_result_push_154 = mux(cond_104, exe_eip, mux(cond_105, cat(lit(0, width: 16), exc_error_code), _exe_result_push_153))
    _exe_result_push_155 = mux(cond_101, _exe_result_push_147, mux(cond_102, exe_push_eflags, mux(cond_103, cat(lit(0, width: 16), cs), _exe_result_push_154)))
    _exe_result_push_156 = mux(cond_99, exe_eip, mux(cond_100, cat(lit(0, width: 16), exc_error_code), _exe_result_push_155))
    _exe_result_push_157 = mux(cond_88, exe_eip, mux(cond_96, exe_push_eflags, mux(cond_98, cat(lit(0, width: 16), cs), _exe_result_push_156)))
    _exe_result_push_158 = mux(cond_47, cat(lit(0, width: 16), e_seg_by_cmdex), mux(cond_85, exe_push_eflags, mux(cond_87, cat(lit(0, width: 16), cs), _exe_result_push_157)))
    _exe_result_push_159 = mux((cond_41 & cond_42), exe_eip, mux((cond_41 & (~cond_42)), cat(lit(0, width: 16), exe_eip[15..0]), _exe_result_push_158))
    _exe_result_push_160 = mux((cond_37 & (~cond_38)), cat(lit(0, width: 16), esp[15..0]), mux(cond_39, glob_param_5, mux(cond_40, cat(lit(0, width: 16), cs), _exe_result_push_159)))
    _exe_result_push_161 = mux(cond_29, cat(lit(0, width: 16), cs), mux(cond_30, exe_eip, mux((cond_37 & cond_38), esp, _exe_result_push_160)))
    _exe_result_push_162 = mux(cond_19, exe_eip, mux(cond_24, cat(lit(0, width: 16), cs), mux(cond_25, exe_eip, _exe_result_push_161)))
    exe_result_push <= mux((cond_8 & cond_9), exe_eip, mux(cond_12, exe_eip, mux(cond_17, cat(lit(0, width: 16), cs), _exe_result_push_162)))
    _exe_error_code_163 = mux(exe_int_2_int_trap_same_exception, cat(glob_param_1[15..2], lit(0, width: 2)), lit(0, width: 16))
    _exe_error_code_164 = mux(((cond_273 & cond_267) & cond_272), cat(glob_param_1[15..2], lit(0, width: 2)), lit(0, width: 16))
    _exe_error_code_165 = mux(((cond_273 & cond_267) & cond_274), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_164)
    _exe_error_code_166 = mux(((cond_270 & cond_267) & cond_272), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_165)
    _exe_error_code_167 = mux(((cond_270 & cond_267) & cond_271), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_166)
    _exe_error_code_168 = mux(((cond_266 & cond_267) & cond_269), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_167)
    _exe_error_code_169 = mux(((cond_266 & cond_267) & cond_268), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_168)
    _exe_error_code_170 = mux((cond_246 & cond_248), cat(tr[15..2], lit(0, width: 2)), mux((cond_264 & cond_265), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_169))
    _exe_error_code_171 = mux((cond_232 & cond_95), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_246 & cond_247), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_170))
    _exe_error_code_172 = mux((cond_213 & cond_215), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_232 & cond_233), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_171))
    _exe_error_code_173 = mux((cond_211 & cond_95), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_213 & cond_214), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_172))
    _exe_error_code_174 = mux((cond_207 & cond_95), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_211 & cond_212), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_173))
    _exe_error_code_175 = mux((cond_201 & cond_203), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_207 & cond_208), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_174))
    _exe_error_code_176 = mux((cond_136 & cond_137), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_201 & cond_202), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_175))
    _exe_error_code_177 = mux((cond_131 & cond_132), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_131 & cond_133), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_176))
    _exe_error_code_178 = mux((cond_113 & cond_114), cat(glob_param_1[15..2], lit(0, width: 2)), mux((cond_129 & cond_130), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_177))
    _exe_error_code_179 = mux(((cond_110 & cond_111) & cond_112), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_178)
    _exe_error_code_180 = mux((cond_93 & cond_95), cat(lit(0, width: 5), exc_vector, lit(2, width: 3)), mux((cond_96 & cond_97), _exe_error_code_163, _exe_error_code_179))
    _exe_error_code_181 = mux((cond_93 & cond_94), cat(lit(0, width: 5), exc_vector, lit(2, width: 3)), _exe_error_code_180)
    _exe_error_code_182 = mux((cond_91 & cond_92), cat(lit(0, width: 5), exc_vector, lit(2, width: 3)), _exe_error_code_181)
    exe_error_code <= mux((cond_74 & cond_75), cat(glob_param_1[15..2], lit(0, width: 2)), _exe_error_code_182)
    _exe_waiting_183 = mux((cond_286 & cond_294), lit(1, width: 1), mux(((cond_286 & (~cond_294)) & cond_54), lit(1, width: 1), (cond_296 & cond_51)))
    _exe_waiting_184 = mux(((cond_273 & cond_267) & cond_272), lit(1, width: 1), mux((cond_276 & cond_277), lit(1, width: 1), _exe_waiting_183))
    _exe_waiting_185 = mux(((cond_270 & cond_267) & cond_272), lit(1, width: 1), mux(((cond_273 & cond_267) & cond_274), lit(1, width: 1), _exe_waiting_184))
    _exe_waiting_186 = mux(((cond_266 & cond_267) & cond_269), lit(1, width: 1), mux(((cond_270 & cond_267) & cond_271), lit(1, width: 1), _exe_waiting_185))
    _exe_waiting_187 = mux((cond_264 & cond_265), lit(1, width: 1), mux(((cond_266 & cond_267) & cond_268), lit(1, width: 1), _exe_waiting_186))
    _exe_waiting_188 = mux((cond_256 & cond_250), lit(1, width: 1), mux((cond_256 & cond_251), lit(1, width: 1), _exe_waiting_187))
    _exe_waiting_189 = mux((cond_255 & cond_250), lit(1, width: 1), mux((cond_255 & cond_251), lit(1, width: 1), _exe_waiting_188))
    _exe_waiting_190 = mux((cond_254 & cond_250), lit(1, width: 1), mux((cond_254 & cond_251), lit(1, width: 1), _exe_waiting_189))
    _exe_waiting_191 = mux((cond_253 & cond_250), lit(1, width: 1), mux((cond_253 & cond_251), lit(1, width: 1), _exe_waiting_190))
    _exe_waiting_192 = mux((cond_252 & cond_250), lit(1, width: 1), mux((cond_252 & cond_251), lit(1, width: 1), _exe_waiting_191))
    _exe_waiting_193 = mux((cond_249 & cond_250), lit(1, width: 1), mux((cond_249 & cond_251), lit(1, width: 1), _exe_waiting_192))
    _exe_waiting_194 = mux((cond_246 & cond_247), lit(1, width: 1), mux((cond_246 & cond_248), lit(1, width: 1), _exe_waiting_193))
    _exe_waiting_195 = mux(((cond_241 & (~cond_51)) & cond_242), lit(1, width: 1), mux((cond_244 & cond_245), lit(1, width: 1), _exe_waiting_194))
    _exe_waiting_196 = mux(((cond_240 & (~cond_51)) & cond_124), lit(1, width: 1), mux((cond_241 & cond_51), lit(1, width: 1), _exe_waiting_195))
    _exe_waiting_197 = mux((cond_236 & cond_237), lit(1, width: 1), mux((cond_240 & cond_51), lit(1, width: 1), _exe_waiting_196))
    _exe_waiting_198 = mux((cond_232 & cond_95), lit(1, width: 1), mux((cond_234 & cond_7), lit(1, width: 1), _exe_waiting_197))
    _exe_waiting_199 = mux((cond_230 & cond_7), lit(1, width: 1), mux((cond_232 & cond_233), lit(1, width: 1), _exe_waiting_198))
    _exe_waiting_200 = mux((cond_225 & cond_14), lit(1, width: 1), mux((cond_228 & cond_14), lit(1, width: 1), _exe_waiting_199))
    _exe_waiting_201 = mux(((cond_220 & (~cond_221)) & cond_124), lit(1, width: 1), mux((cond_223 & cond_224), lit(1, width: 1), _exe_waiting_200))
    _exe_waiting_202 = mux((cond_219 & cond_218), lit(1, width: 1), mux((cond_220 & cond_221), lit(1, width: 1), _exe_waiting_201))
    _exe_waiting_203 = mux((cond_213 & cond_215), lit(1, width: 1), mux((cond_217 & cond_218), lit(1, width: 1), _exe_waiting_202))
    _exe_waiting_204 = mux((cond_211 & cond_95), lit(1, width: 1), mux((cond_213 & cond_214), lit(1, width: 1), _exe_waiting_203))
    _exe_waiting_205 = mux((cond_207 & cond_95), lit(1, width: 1), mux((cond_211 & cond_212), lit(1, width: 1), _exe_waiting_204))
    _exe_waiting_206 = mux((cond_201 & cond_203), lit(1, width: 1), mux((cond_207 & cond_208), lit(1, width: 1), _exe_waiting_205))
    _exe_waiting_207 = mux((cond_196 & cond_197), lit(1, width: 1), mux((cond_201 & cond_202), lit(1, width: 1), _exe_waiting_206))
    _exe_waiting_208 = mux((cond_186 & cond_20), lit(1, width: 1), mux((cond_193 & cond_10), lit(1, width: 1), _exe_waiting_207))
    _exe_waiting_209 = mux((cond_183 & cond_7), lit(1, width: 1), mux((cond_184 & cond_44), lit(1, width: 1), _exe_waiting_208))
    _exe_waiting_210 = mux((cond_179 & cond_54), lit(1, width: 1), mux((cond_181 & cond_182), lit(1, width: 1), _exe_waiting_209))
    _exe_waiting_211 = mux((cond_175 & cond_176), lit(1, width: 1), mux(((cond_175 & (~cond_176)) & cond_177), lit(1, width: 1), _exe_waiting_210))
    _exe_waiting_212 = mux((cond_172 & cond_173), lit(1, width: 1), mux((cond_174 & cond_107), lit(1, width: 1), _exe_waiting_211))
    _exe_waiting_213 = mux((cond_169 & cond_54), lit(1, width: 1), mux((cond_170 & cond_171), lit(1, width: 1), _exe_waiting_212))
    _exe_waiting_214 = mux((cond_164 & cond_10), lit(1, width: 1), mux((cond_166 & cond_107), lit(1, width: 1), _exe_waiting_213))
    _exe_waiting_215 = mux((cond_160 & cond_161), lit(1, width: 1), mux((cond_162 & cond_10), lit(1, width: 1), _exe_waiting_214))
    _exe_waiting_216 = mux((cond_156 & cond_157), lit(1, width: 1), mux((cond_158 & cond_51), lit(1, width: 1), _exe_waiting_215))
    _exe_waiting_217 = mux((cond_153 & cond_72), lit(1, width: 1), mux((cond_154 & cond_10), lit(1, width: 1), _exe_waiting_216))
    _exe_waiting_218 = mux((cond_146 & cond_54), lit(1, width: 1), mux((cond_150 & cond_151), lit(1, width: 1), _exe_waiting_217))
    _exe_waiting_219 = mux((cond_142 & cond_51), lit(1, width: 1), mux((cond_145 & cond_54), lit(1, width: 1), _exe_waiting_218))
    _exe_waiting_220 = mux((cond_136 & cond_137), lit(1, width: 1), mux((cond_141 & cond_109), lit(1, width: 1), _exe_waiting_219))
    _exe_waiting_221 = mux((cond_131 & cond_132), lit(1, width: 1), mux((cond_131 & cond_133), lit(1, width: 1), _exe_waiting_220))
    _exe_waiting_222 = mux((cond_126 & cond_127), lit(1, width: 1), mux((cond_129 & cond_130), lit(1, width: 1), _exe_waiting_221))
    _exe_waiting_223 = mux((cond_120 & cond_44), lit(1, width: 1), mux((cond_123 & cond_124), lit(1, width: 1), _exe_waiting_222))
    _exe_waiting_224 = mux(((cond_113 & cond_114) & cond_115), lit(1, width: 1), mux((cond_118 & cond_7), lit(1, width: 1), _exe_waiting_223))
    _exe_waiting_225 = mux((cond_108 & cond_109), lit(1, width: 1), mux(((cond_110 & cond_111) & cond_112), lit(1, width: 1), _exe_waiting_224))
    _exe_waiting_226 = mux((cond_96 & cond_97), lit(1, width: 1), mux((cond_106 & cond_107), lit(1, width: 1), _exe_waiting_225))
    _exe_waiting_227 = mux((cond_93 & cond_94), lit(1, width: 1), mux((cond_93 & cond_95), lit(1, width: 1), _exe_waiting_226))
    _exe_waiting_228 = mux((cond_89 & cond_14), lit(1, width: 1), mux((cond_91 & cond_92), lit(1, width: 1), _exe_waiting_227))
    _exe_waiting_229 = mux((cond_83 & cond_84), lit(1, width: 1), mux((cond_85 & cond_86), lit(1, width: 1), _exe_waiting_228))
    _exe_waiting_230 = mux((cond_79 & cond_20), lit(1, width: 1), mux((cond_82 & cond_20), lit(1, width: 1), _exe_waiting_229))
    _exe_waiting_231 = mux((cond_74 & cond_76), lit(1, width: 1), mux((cond_77 & cond_44), lit(1, width: 1), _exe_waiting_230))
    _exe_waiting_232 = mux((cond_71 & cond_72), lit(1, width: 1), mux((cond_74 & cond_75), lit(1, width: 1), _exe_waiting_231))
    _exe_waiting_233 = mux((cond_62 & cond_54), lit(1, width: 1), mux((cond_65 & cond_14), lit(1, width: 1), _exe_waiting_232))
    _exe_waiting_234 = mux((cond_58 & cond_59), lit(1, width: 1), mux((cond_60 & cond_61), lit(1, width: 1), _exe_waiting_233))
    _exe_waiting_235 = mux((cond_55 & cond_56), lit(1, width: 1), mux((cond_57 & cond_54), lit(1, width: 1), _exe_waiting_234))
    _exe_waiting_236 = mux(((cond_50 & (~cond_51)) & cond_52), lit(1, width: 1), mux((cond_53 & cond_54), lit(1, width: 1), _exe_waiting_235))
    _exe_waiting_237 = mux((cond_47 & cond_10), lit(1, width: 1), mux((cond_50 & cond_51), lit(1, width: 1), _exe_waiting_236))
    _exe_waiting_238 = mux((cond_34 & cond_35), lit(1, width: 1), mux((cond_43 & cond_44), lit(1, width: 1), _exe_waiting_237))
    _exe_waiting_239 = mux((cond_26 & cond_20), lit(1, width: 1), mux((cond_31 & cond_7), lit(1, width: 1), _exe_waiting_238))
    _exe_waiting_240 = mux((cond_19 & cond_20), lit(1, width: 1), mux((cond_21 & cond_22), lit(1, width: 1), _exe_waiting_239))
    _exe_waiting_241 = mux((cond_13 & cond_14), lit(1, width: 1), mux((cond_17 & cond_18), lit(1, width: 1), _exe_waiting_240))
    _exe_waiting_242 = mux(((cond_8 & cond_9) & cond_10), lit(1, width: 1), mux((cond_12 & cond_10), lit(1, width: 1), _exe_waiting_241))
    _exe_waiting_243 = mux(((cond_2 & (~cond_3)) & cond_4), lit(1, width: 1), mux((cond_6 & cond_7), lit(1, width: 1), _exe_waiting_242))
    exe_waiting <= mux((cond_2 & cond_3), lit(1, width: 1), _exe_waiting_243)
    _exe_trigger_pf_fault_244 = mux((cond_254 & cond_251), lit(1, width: 1), mux((cond_255 & cond_251), lit(1, width: 1), (cond_256 & cond_251)))
    _exe_trigger_pf_fault_245 = mux((cond_252 & cond_251), lit(1, width: 1), mux((cond_253 & cond_251), lit(1, width: 1), _exe_trigger_pf_fault_244))
    exe_trigger_pf_fault <= mux((cond_249 & cond_251), lit(1, width: 1), _exe_trigger_pf_fault_245)
    _exe_branch_246 = mux((cond_50 & (~cond_51)), exe_condition, mux((cond_175 & (~cond_176)), exe_cmd_loop_condition, lit(0, width: 1)))
    exe_branch <= mux((cond_2 & (~cond_3)), exe_jecxz_condition, _exe_branch_246)
    offset_call <= mux(cond_24, lit(1, width: 1), cond_25)
    invddata_do <= mux(cond_55, (~e_invd_data_done), lit(0, width: 1))
    offset_int_real <= cond_85
    offset_iret_glob_param_4 <= mux(cond_122, lit(1, width: 1), mux(cond_186, (exe_decoder[0] == lit(1, width: 1)), lit(0, width: 1)))
    offset_leave <= cond_167
    offset_new_stack_minus <= (cond_213 & cond_205)
    offset_call_int_same_first <= mux(cond_29, lit(1, width: 1), cond_96)
    exe_trigger_db_fault <= (cond_286 & cond_294)
    _exe_glob_descriptor_2_set_247 = mux(cond_121, lit(1, width: 1), mux((cond_184 & (~cond_44)), lit(1, width: 1), mux(cond_185, exe_ready, lit(0, width: 1))))
    _exe_glob_descriptor_2_set_248 = mux((cond_79 & cond_80), lit(1, width: 1), mux((cond_120 & (~cond_44)), lit(1, width: 1), _exe_glob_descriptor_2_set_247))
    _exe_glob_descriptor_2_set_249 = mux((cond_34 & cond_36), lit(1, width: 1), mux((cond_74 & cond_36), lit(1, width: 1), _exe_glob_descriptor_2_set_248))
    exe_glob_descriptor_2_set <= mux(cond_24, lit(1, width: 1), _exe_glob_descriptor_2_set_249)
    _exe_glob_param_1_value_250 = cat(
      lit(0, width: 7), glob_descriptor[36..32], (glob_descriptor[43..40] == lit(12, width: 4)),
      lit(1, width: 3), glob_descriptor[31..16]
    )
    _exe_glob_param_1_value_251 = cat(
      lit(0, width: 11), glob_descriptor[40], glob_descriptor[43..40].uge(lit(14, width: 4)),
      lit(1, width: 3), glob_descriptor[31..16]
    )
    _exe_glob_param_1_value_252 = mux((exe_cmdex == lit(1, width: 4)), cat(lit(0, width: 16), edx[15..0]), cat(lit(0, width: 24), exe_decoder[15..8]))
    _exe_glob_param_1_value_253 = mux((cond_227 & (~cond_11)), cat(lit(0, width: 13), lit(1, width: 3), exe_extra[15..0]), mux((cond_236 & (~cond_237)), _exe_glob_param_1_value_252, lit(0, width: 32)))
    _exe_glob_param_1_value_254 = mux((cond_227 & cond_11), cat(lit(0, width: 13), lit(1, width: 3), exe_extra[31..16]), _exe_glob_param_1_value_253)
    _exe_glob_param_1_value_255 = mux(cond_226, cat(lit(0, width: 13), lit(1, width: 3), src[15..0]), _exe_glob_param_1_value_254)
    _exe_glob_param_1_value_256 = mux((cond_217 & (~cond_218)), cat(lit(0, width: 16), edx[15..0]), mux((cond_219 & (~cond_218)), cat(lit(0, width: 16), edx[15..0]), _exe_glob_param_1_value_255))
    _exe_glob_param_1_value_257 = mux((cond_207 & cond_209), cat(lit(0, width: 14), lit(1, width: 2), glob_param_1[15..0]), _exe_glob_param_1_value_256)
    _exe_glob_param_1_value_258 = mux((cond_207 & cond_206), cat(lit(0, width: 14), lit(3, width: 2), glob_param_1[15..0]), _exe_glob_param_1_value_257)
    _exe_glob_param_1_value_259 = mux((cond_207 & cond_205), cat(lit(0, width: 14), lit(2, width: 2), glob_param_1[15..0]), _exe_glob_param_1_value_258)
    _exe_glob_param_1_value_260 = mux((cond_204 & cond_206), cat(lit(0, width: 14), lit(3, width: 2), glob_param_1[15..0]), _exe_glob_param_1_value_259)
    _exe_glob_param_1_value_261 = mux((cond_204 & cond_205), cat(lit(0, width: 14), lit(2, width: 2), glob_param_1[15..0]), _exe_glob_param_1_value_260)
    _exe_glob_param_1_value_262 = mux(cond_185, glob_param_3, mux((cond_196 & (~cond_197)), _exe_glob_param_1_value_252, _exe_glob_param_1_value_261))
    _exe_glob_param_1_value_263 = mux(cond_121, glob_param_3, mux((cond_184 & (~cond_44)), glob_param_3, _exe_glob_param_1_value_262))
    _exe_glob_param_1_value_264 = mux((cond_79 & cond_80), glob_param_3, mux((cond_120 & (~cond_44)), glob_param_3, _exe_glob_param_1_value_263))
    _exe_glob_param_1_value_265 = mux((cond_74 & cond_36), cat(lit(0, width: 13), lit(2, width: 3), glob_param_3[15..0]), _exe_glob_param_1_value_264)
    _exe_glob_param_1_value_266 = mux((cond_45 & cond_36), glob_param_3, mux(cond_73, _exe_glob_param_1_value_251, _exe_glob_param_1_value_265))
    _exe_glob_param_1_value_267 = mux((cond_34 & cond_36), cat(lit(0, width: 13), lit(2, width: 3), glob_param_3[15..0]), _exe_glob_param_1_value_266)
    _exe_glob_param_1_value_268 = mux((cond_16 & (~cond_11)), cat(lit(0, width: 13), lit(1, width: 3), exe_extra[15..0]), mux(cond_28, _exe_glob_param_1_value_250, _exe_glob_param_1_value_267))
    _exe_glob_param_1_value_269 = mux((cond_16 & cond_11), cat(lit(0, width: 13), lit(1, width: 3), exe_extra[31..16]), _exe_glob_param_1_value_268)
    exe_glob_param_1_value <= mux(cond_15, cat(lit(0, width: 13), lit(1, width: 3), src[15..0]), _exe_glob_param_1_value_269)
    _exe_glob_param_1_set_270 = mux((cond_227 & cond_11), lit(1, width: 1), mux((cond_227 & (~cond_11)), lit(1, width: 1), (cond_236 & (~cond_237))))
    _exe_glob_param_1_set_271 = mux((cond_219 & (~cond_218)), lit(1, width: 1), mux(cond_226, lit(1, width: 1), _exe_glob_param_1_set_270))
    _exe_glob_param_1_set_272 = mux((cond_207 & cond_209), lit(1, width: 1), mux((cond_217 & (~cond_218)), lit(1, width: 1), _exe_glob_param_1_set_271))
    _exe_glob_param_1_set_273 = mux((cond_207 & cond_205), lit(1, width: 1), mux((cond_207 & cond_206), lit(1, width: 1), _exe_glob_param_1_set_272))
    _exe_glob_param_1_set_274 = mux((cond_204 & cond_205), lit(1, width: 1), mux((cond_204 & cond_206), lit(1, width: 1), _exe_glob_param_1_set_273))
    _exe_glob_param_1_set_275 = mux(cond_185, exe_ready, mux((cond_196 & (~cond_197)), lit(1, width: 1), _exe_glob_param_1_set_274))
    _exe_glob_param_1_set_276 = mux(cond_121, lit(1, width: 1), mux((cond_184 & (~cond_44)), lit(1, width: 1), _exe_glob_param_1_set_275))
    _exe_glob_param_1_set_277 = mux((cond_79 & cond_80), lit(1, width: 1), mux((cond_120 & (~cond_44)), lit(1, width: 1), _exe_glob_param_1_set_276))
    _exe_glob_param_1_set_278 = mux(cond_73, lit(1, width: 1), mux((cond_74 & cond_36), lit(1, width: 1), _exe_glob_param_1_set_277))
    _exe_glob_param_1_set_279 = mux((cond_34 & cond_36), lit(1, width: 1), mux((cond_45 & cond_36), lit(1, width: 1), _exe_glob_param_1_set_278))
    _exe_glob_param_1_set_280 = mux((cond_16 & (~cond_11)), lit(1, width: 1), mux(cond_28, lit(1, width: 1), _exe_glob_param_1_set_279))
    exe_glob_param_1_set <= mux(cond_15, lit(1, width: 1), mux((cond_16 & cond_11), lit(1, width: 1), _exe_glob_param_1_set_280))
    offset_call_int_same_next <= mux(cond_30, lit(1, width: 1), mux(cond_98, lit(1, width: 1), mux(cond_99, lit(1, width: 1), cond_100)))
    offset_call_keep <= mux(cond_26, lit(1, width: 1), mux(cond_31, lit(1, width: 1), cond_32))
    invdcode_do <= mux(cond_55, (~e_invd_code_done), mux(cond_170, (~e_wbinvd_code_done), lit(0, width: 1)))
    exe_is_8bit_clear <= mux(cond_284, exe_is_8bit, lit(0, width: 1))
    _exe_glob_param_3_value_281 = mux((cond_207 & cond_209), cat(lit(0, width: 10), exe_consumed, lit(0, width: 1), exc_push_error, exc_error_code), lit(0, width: 32))
    _exe_glob_param_3_value_282 = mux((cond_207 & cond_210), cat(lit(0, width: 10), exe_consumed, lit(0, width: 1), lit(0, width: 1), lit(0, width: 16)), _exe_glob_param_3_value_281)
    _exe_glob_param_3_value_283 = mux(cond_204, cat(lit(0, width: 10), exe_consumed, lit(0, width: 1), lit(0, width: 1), lit(0, width: 16)), _exe_glob_param_3_value_282)
    _exe_glob_param_3_value_284 = mux((cond_184 & (~cond_44)), glob_param_1, mux(cond_185, glob_param_1, _exe_glob_param_3_value_283))
    _exe_glob_param_3_value_285 = mux((cond_120 & (~cond_44)), glob_param_1, mux(cond_121, glob_param_1, _exe_glob_param_3_value_284))
    _exe_glob_param_3_value_286 = mux((cond_74 & cond_36), glob_param_1, mux((cond_79 & cond_80), glob_param_1, _exe_glob_param_3_value_285))
    exe_glob_param_3_value <= mux((cond_34 & cond_36), glob_param_1, _exe_glob_param_3_value_286)
    tlbcheck_do <= mux(cond_249, lit(1, width: 1), mux(cond_252, lit(1, width: 1), _tlbcheck_rw_88))
    offset_int_real_next <= mux(cond_87, lit(1, width: 1), cond_88)
    _tlbcheck_address_287 = mux(tr_cache[43..40].ule(lit(3, width: 4)), (tr_base + lit(14, width: 32)).resize(32), (tr_base + lit(32, width: 32)).resize(32))
    _tlbcheck_address_288 = mux(tr_cache[43..40].ule(lit(3, width: 4)), (tr_base + lit(41, width: 32)).resize(32), (tr_base + lit(93, width: 32)).resize(32))
    _tlbcheck_address_289 = mux(cond_254, (glob_desc_base + lit(1, width: 32)).resize(32), mux(cond_255, _tlbcheck_address_287, mux(cond_256, _tlbcheck_address_288, lit(0, width: 32))))
    _tlbcheck_address_290 = mux(cond_252, (glob_desc_base + exe_new_tss_max).resize(32), mux(cond_253, glob_desc_base, _tlbcheck_address_289))
    tlbcheck_address <= mux(cond_249, glob_desc_base, _tlbcheck_address_290)
    _exe_glob_param_2_value_291 = mux((glob_descriptor[43..40] == lit(12, width: 4)), cat(glob_descriptor[63..48], glob_descriptor[15..0]), cat(lit(0, width: 16), glob_descriptor[15..0]))
    _exe_glob_param_2_value_292 = mux(glob_descriptor[43..40].uge(lit(14, width: 4)), cat(glob_descriptor[63..48], glob_descriptor[15..0]), cat(lit(0, width: 16), glob_descriptor[15..0]))
    _exe_glob_param_2_value_293 = cat(
      lit(0, width: 26), exe_cmd_verw_desc_invalid, exe_cmd_verr_desc_invalid,
      exe_cmd_lsl_desc_invalid, exe_cmd_lar_desc_invalid, glob_param_2[1..0]
    )
    _exe_glob_param_2_value_294 = mux((cond_223 & (~cond_11)), cat(lit(0, width: 16), exe_arith_add[15..0]), mux(cond_276, exe_eip, lit(0, width: 32)))
    _exe_glob_param_2_value_295 = mux((cond_222 & (~cond_11)), cat(lit(0, width: 16), src[15..0]), mux((cond_223 & cond_11), exe_arith_add[31..0], _exe_glob_param_2_value_294))
    _exe_glob_param_2_value_296 = mux(cond_200, _exe_glob_param_2_value_293, mux((cond_222 & cond_11), src, _exe_glob_param_2_value_295))
    _exe_glob_param_2_value_297 = mux(cond_28, _exe_glob_param_2_value_291, mux(cond_73, _exe_glob_param_2_value_292, _exe_glob_param_2_value_296))
    _exe_glob_param_2_value_298 = mux((cond_12 & (~cond_11)), cat(lit(0, width: 16), exe_arith_add[15..0]), _exe_glob_param_2_value_297)
    _exe_glob_param_2_value_299 = mux((cond_8 & (~cond_11)), cat(lit(0, width: 16), src[15..0]), mux((cond_12 & cond_11), exe_arith_add[31..0], _exe_glob_param_2_value_298))
    exe_glob_param_2_value <= mux((cond_8 & cond_11), src, _exe_glob_param_2_value_299)
    exe_cmpxchg_switch_carry <= mux(cond_160, e_cmpxchg_sub[32], lit(0, width: 1))
    exe_trigger_nm_fault <= (cond_156 & cond_157)
    _exe_arith_index_300 = mux(cond_172, cat(lit(1, width: 1), exe_cmd[2..0]), mux(cond_178, lit(12, width: 4), lit(0, width: 4)))
    _exe_arith_index_301 = mux(cond_64, mux((exe_cmdex[0] == lit(0, width: 1)), lit(8, width: 4), lit(13, width: 4)), mux(cond_144, lit(13, width: 4), mux(cond_160, lit(13, width: 4), _exe_arith_index_300)))
    exe_arith_index <= mux(cond_0, lit(8, width: 4), mux(cond_49, lit(13, width: 4), mux(cond_63, lit(13, width: 4), _exe_arith_index_301)))
    _exe_glob_descriptor_set_302 = mux((cond_26 & (~cond_20)), lit(1, width: 1), mux((cond_45 & cond_36), lit(1, width: 1), _exe_glob_descriptor_2_set_248))
    exe_glob_descriptor_set <= mux(cond_24, lit(1, width: 1), _exe_glob_descriptor_set_302)
    _exe_result_303 = mux(exe_operand_16bit, cat(div_result_remainder[15..0], div_result_quotient[15..0]), div_result_quotient)
    _exe_result_304 = mux(exe_is_8bit, cat(lit(0, width: 16), div_result_remainder[7..0], div_result_quotient[7..0]), _exe_result_303)
    _exe_result_305 = case_expr(cat(lit(0, width: 1), exe_cmd[2..0]), {
      0 => exe_arith_add[31..0],
      1 => exe_arith_or,
      2 => exe_arith_adc[31..0],
      3 => exe_arith_sbb[31..0],
      4 => exe_arith_and,
      6 => exe_arith_xor
    }, default: exe_arith_sub[31..0], width: 32)
    _exe_result_306 = mux(((exe_cmd == lit(107, width: 7)) & exe_is_8bit), cat(lit(0, width: 24), src[7..0]), cat(lit(0, width: 16), src[15..0]))
    _exe_result_307 = mux(((exe_cmd == lit(108, width: 7)) & exe_is_8bit), cat(src[7].replicate(24), src[7..0]), mux((exe_cmd == lit(108, width: 7)), cat(src[15].replicate(16), src[15..0]), _exe_result_306))
    _exe_result_308 = cat(
      lit(0xffff, width: 16), dr6_bt, dr6_bs, dr6_bd, dr6_b12, lit(255, width: 8), dr6_breakpoints
    )
    _exe_result_309 = case_expr(exe_cmd, {
      112 => cat(lit(0, width: 16), e_aaa_result),
      113 => cat(lit(0, width: 16), e_aas_result),
      114 => cat(lit(0, width: 16), dst[15..8], e_daa_result)
    }, default: cat(lit(0, width: 16), dst[15..8], e_das_result), width: 32)
    _exe_result_310 = mux((cond_297 & cond_298), cat(lit(0, width: 27), e_bit_scan_forward), mux((cond_297 & cond_299), cat(lit(0, width: 27), e_bit_scan_reverse), lit(0, width: 32)))
    _exe_result_311 = mux((cond_286 & cond_293), dr7, mux(cond_295, src, mux(cond_296, _exe_result_309, _exe_result_310)))
    _exe_result_312 = mux((cond_286 & cond_290), dr2, mux((cond_286 & cond_291), dr3, mux((cond_286 & cond_292), _exe_result_308, _exe_result_311)))
    _exe_result_313 = mux(cond_284, _exe_result_307, mux((cond_286 & cond_288), dr0, mux((cond_286 & cond_289), dr1, _exe_result_312)))
    _exe_result_314 = mux((cond_282 & cond_280), cat(lit(0, width: 16), idtr_limit), mux((cond_282 & cond_281), idtr_base, _exe_result_313))
    _exe_result_315 = mux((cond_279 & cond_280), cat(lit(0, width: 16), gdtr_limit), mux((cond_279 & cond_281), gdtr_base, _exe_result_314))
    _exe_result_316 = mux(cond_199, exe_extra, mux(cond_239, src, mux(cond_278, exe_address_effective, _exe_result_315)))
    _exe_result_317 = mux(cond_190, src, mux(cond_191, src, mux(cond_192, exe_buffer, mux(cond_198, exe_arith_not, _exe_result_316))))
    _exe_result_318 = mux(cond_172, _exe_result_305, mux(cond_174, mult_result[31..0], mux(cond_178, exe_arith_and, _exe_result_317)))
    _exe_result_319 = mux(cond_160, e_cmpxchg_result, mux(cond_166, mult_result[31..0], mux(cond_168, e_shift_result, _exe_result_318)))
    _exe_result_320 = mux((cond_146 & cond_149), cr3, mux(cond_152, e_cr0_reg, mux((cond_158 & cond_159), lit(1, width: 32), _exe_result_319)))
    _exe_result_321 = mux(cond_144, exe_arith_sub[31..0], mux((cond_146 & cond_147), e_cr0_reg, mux((cond_146 & cond_148), cr2, _exe_result_320)))
    _exe_result_322 = mux(cond_141, _exe_result_304, mux(cond_142, e_shift_result, mux(cond_143, e_shift_result, _exe_result_321)))
    _exe_result_323 = mux(cond_108, cat(lit(0, width: 16), div_result_quotient[7..0], div_result_remainder[7..0]), mux(cond_117, e_bit_result, mux(cond_138, src, mux(cond_140, exe_buffer, _exe_result_322))))
    _exe_result_324 = mux(cond_70, glob_param_2, mux(cond_106, cat(lit(0, width: 24), e_aad_result), _exe_result_323))
    _exe_result_325 = mux(cond_68, cat(lit(0, width: 16), dst[15..2], src[1..0]), mux((cond_69 & cond_11), cat(dst[7..0], dst[15..8], dst[23..16], dst[31..24]), _exe_result_324))
    _exe_result_326 = mux(cond_64, mux((exe_cmdex[0] == lit(0, width: 1)), exe_arith_add[31..0], exe_arith_sub[31..0]), _exe_result_325)
    _exe_result_327 = mux(cond_48, cat(lit(0, width: 16), e_seg_by_cmdex), mux(cond_49, exe_arith_sub[31..0], mux(cond_63, exe_arith_sub[31..0], _exe_result_326)))
    exe_result <= mux(cond_0, exe_arith_add[31..0], mux(cond_1, exe_buffer, _exe_result_327))
    _exe_trigger_ts_fault_328 = mux(((cond_266 & cond_267) & cond_268), lit(1, width: 1), mux(((cond_270 & cond_267) & cond_271), lit(1, width: 1), ((cond_273 & cond_267) & cond_274)))
    _exe_trigger_ts_fault_329 = mux((cond_246 & cond_248), lit(1, width: 1), mux((cond_264 & cond_265), lit(1, width: 1), _exe_trigger_ts_fault_328))
    _exe_trigger_ts_fault_330 = mux((cond_213 & cond_214), lit(1, width: 1), mux((cond_246 & cond_247), lit(1, width: 1), _exe_trigger_ts_fault_329))
    _exe_trigger_ts_fault_331 = mux((cond_129 & cond_130), lit(1, width: 1), mux((cond_131 & cond_132), lit(1, width: 1), _exe_trigger_ts_fault_330))
    exe_trigger_ts_fault <= mux((cond_34 & cond_35), lit(1, width: 1), mux((cond_74 & cond_76), lit(1, width: 1), _exe_trigger_ts_fault_331))
    _exe_glob_param_3_set_332 = mux(cond_204, lit(1, width: 1), mux((cond_207 & cond_210), lit(1, width: 1), (cond_207 & cond_209)))
    _exe_glob_param_3_set_333 = mux((cond_184 & (~cond_44)), lit(1, width: 1), mux(cond_185, exe_ready, _exe_glob_param_3_set_332))
    _exe_glob_param_3_set_334 = mux((cond_120 & (~cond_44)), lit(1, width: 1), mux(cond_121, lit(1, width: 1), _exe_glob_param_3_set_333))
    _exe_glob_param_3_set_335 = mux((cond_74 & cond_36), lit(1, width: 1), mux((cond_79 & cond_80), lit(1, width: 1), _exe_glob_param_3_set_334))
    exe_glob_param_3_set <= mux((cond_34 & cond_36), lit(1, width: 1), _exe_glob_param_3_set_335)
    _exe_glob_descriptor_2_value_336 = mux((cond_184 & (~cond_44)), glob_descriptor, mux(cond_185, glob_descriptor, lit(0, width: 64)))
    _exe_glob_descriptor_2_value_337 = mux((cond_120 & (~cond_44)), glob_descriptor, mux(cond_121, glob_descriptor, _exe_glob_descriptor_2_value_336))
    _exe_glob_descriptor_2_value_338 = mux((cond_74 & cond_36), glob_descriptor, mux((cond_79 & cond_80), glob_descriptor, _exe_glob_descriptor_2_value_337))
    exe_glob_descriptor_2_value <= mux(cond_24, glob_descriptor, mux((cond_34 & cond_36), glob_descriptor, _exe_glob_descriptor_2_value_338))
    dr6_bd_set <= (cond_286 & cond_294)
    offset_enter_last <= cond_163
    offset_new_stack <= cond_77
    offset_ret_imm <= mux(cond_186, (exe_decoder[0] == lit(0, width: 1)), lit(0, width: 1))
    exe_condition_inst_index <= exe_decoder[3..0]
  end
end
