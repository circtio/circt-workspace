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

# ao486/pipeline/microcode_commands.v:31 (fixed configuration)
class MicrocodeCommands < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "microcode_commands"
  end

  input :clk
  input :rst_n
  input :protected_mode
  input :real_mode
  input :v8086_mode
  input :io_allow_check_needed
  input :exc_push_error
  input :cr0_pg
  input :oflag
  input :ntflag
  input :cpl, width: 2
  input :glob_param_1, width: 32
  input :glob_param_3, width: 32
  input :glob_descriptor, width: 64
  input :mc_operand_32bit
  input :mc_cmd, width: 7
  input :mc_decoder, width: 88
  input :mc_step, width: 6
  input :mc_cmdex_last, width: 4
  output :mc_cmd_next, width: 7
  output :mc_cmd_current, width: 7
  output :mc_cmdex_current, width: 4

  wire :mc_saved_command, width: 7
  wire :mc_saved_cmdex, width: 4
  wire :_unused_ok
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
  wire :mc_saved_command_to_reg, width: 7
  wire :mc_saved_cmdex_to_reg, width: 4

  sequential clock: :clk do
    mc_saved_command <= mux((rst_n == lit(0, width: 1)), lit(0, width: 7), mc_saved_command_to_reg)
  end

  sequential clock: :clk do
    mc_saved_cmdex <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mc_saved_cmdex_to_reg)
  end

  behavior do
    __unused_ok_1 = cat(
      lit(0, width: 1), glob_param_1[31..18], glob_param_1[15..2], glob_param_3[31..25],
      glob_param_3[16..0], glob_descriptor[63..47], glob_descriptor[39..0], mc_decoder[87..29],
      mc_decoder[23..0], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_1)
    cond_0 <= ((mc_cmd == lit(1, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_1 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_2 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_3 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    cond_4 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))
    _cond_5_2 = ((mc_cmd == lit(3, width: 7)) & ((mc_cmdex_last == lit(5, width: 4)) | (mc_cmdex_last == lit(6, width: 4))))
    cond_5 <= (_cond_5_2 & (real_mode | v8086_mode))
    cond_6 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(7, width: 4)))
    cond_7 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(8, width: 4)))
    cond_8 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(9, width: 4)))
    cond_9 <= (_cond_5_2 & protected_mode)
    cond_10 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(11, width: 4)))
    cond_11 <= (((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(12, width: 4))) & glob_descriptor[44])
    cond_12 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(13, width: 4)))
    cond_13 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(14, width: 4)))
    cond_14 <= ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(15, width: 4)))
    cond_15 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    _cond_16_3 = (((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(12, width: 4))) & (glob_descriptor[44] == lit(0, width: 1)))
    cond_16 <= (_cond_16_3 & ((glob_descriptor[43..40] == lit(9, width: 4)) | (glob_descriptor[43..40] == lit(1, width: 4))))
    cond_17 <= (((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(2, width: 4))) & (glob_param_3[21..18] == lit(0, width: 4)))
    cond_18 <= (((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(2, width: 4))) & (glob_param_3[21..18] != lit(0, width: 4)))
    cond_19 <= (_cond_16_3 & (glob_descriptor[43..40] == lit(5, width: 4)))
    cond_20 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))
    cond_21 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(4, width: 4)))
    _cond_22_4 = ((glob_descriptor[43..40] == lit(12, width: 4)) | (glob_descriptor[43..40] == lit(4, width: 4)))
    cond_22 <= (_cond_16_3 & _cond_22_4)
    cond_23 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(5, width: 4)))
    cond_24 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(6, width: 4)))
    _cond_25_5 = (((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(7, width: 4))) & (glob_descriptor[43] & (~glob_descriptor[42])))
    cond_25 <= (_cond_25_5 & (glob_descriptor[46..45] < cpl))
    cond_26 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(12, width: 4)))
    cond_27 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(13, width: 4)))
    cond_28 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(14, width: 4)))
    cond_29 <= (((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(15, width: 4))) & (glob_param_3[24..20] != lit(0, width: 5)))
    cond_30 <= (((mc_cmd == lit(5, width: 7)) & (mc_cmdex_last == lit(0, width: 4))) & (glob_param_3[24..20] == lit(1, width: 5)))
    cond_31 <= (((mc_cmd == lit(5, width: 7)) & (mc_cmdex_last == lit(0, width: 4))) & (glob_param_3[24..20] != lit(1, width: 5)))
    cond_32 <= (((mc_cmd == lit(5, width: 7)) & (mc_cmdex_last == lit(1, width: 4))) & (glob_param_3[24..20] == lit(1, width: 5)))
    cond_33 <= (((mc_cmd == lit(5, width: 7)) & (mc_cmdex_last == lit(1, width: 4))) & (glob_param_3[24..20] != lit(1, width: 5)))
    cond_34 <= (((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(15, width: 4))) & (glob_param_3[24..20] == lit(0, width: 5)))
    cond_35 <= ((mc_cmd == lit(5, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    cond_36 <= ((mc_cmd == lit(5, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))
    cond_37 <= ((mc_cmd == lit(5, width: 7)) & (mc_cmdex_last == lit(4, width: 4)))
    cond_38 <= ((mc_cmd == lit(5, width: 7)) & (mc_cmdex_last == lit(5, width: 4)))
    cond_39 <= (((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(7, width: 4))) & (~((glob_descriptor[43] & (~glob_descriptor[42])) & (glob_descriptor[46..45] < cpl))))
    cond_40 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(8, width: 4)))
    cond_41 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(9, width: 4)))
    cond_42 <= ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(10, width: 4)))
    cond_43 <= ((mc_cmd == lit(9, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_44 <= ((mc_cmd == lit(9, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_45 <= ((mc_cmd == lit(10, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_46 <= ((mc_cmd == lit(10, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_47 <= ((mc_cmd == lit(11, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_48 <= ((mc_cmd == lit(11, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_49 <= ((mc_cmd == lit(15, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_50 <= ((mc_cmd == lit(15, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_51 <= ((mc_cmd == lit(18, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_52 <= ((mc_cmd == lit(18, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_53 <= ((mc_cmd == lit(18, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    _cond_54_6 = (((mc_cmd == lit(19, width: 7)) | (mc_cmd == lit(20, width: 7))) | (mc_cmd == lit(21, width: 7)))
    cond_54 <= (_cond_54_6 & (mc_cmdex_last != lit(1, width: 4)))
    cond_55 <= (_cond_54_6 & (mc_cmdex_last == lit(1, width: 4)))
    cond_56 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_57 <= (((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(1, width: 4))) & real_mode)
    cond_58 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    cond_59 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))
    cond_60 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(4, width: 4)))
    cond_61 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(5, width: 4)))
    cond_62 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(6, width: 4)))
    cond_63 <= (((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(1, width: 4))) & (~real_mode))
    cond_64 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(8, width: 4)))
    cond_65 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(9, width: 4)))
    cond_66 <= (((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(10, width: 4))) & (glob_descriptor[43..40] == lit(5, width: 4)))
    cond_67 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(11, width: 4)))
    cond_68 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(12, width: 4)))
    cond_69 <= (((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(10, width: 4))) & (glob_descriptor[43..40] != lit(5, width: 4)))
    cond_70 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(13, width: 4)))
    cond_71 <= ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(14, width: 4)))
    _cond_72_7 = (((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(15, width: 4))) & (glob_descriptor[43] & (~glob_descriptor[42])))
    cond_72 <= (_cond_72_7 & (glob_descriptor[46..45] < cpl))
    cond_73 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(6, width: 4)))
    cond_74 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(7, width: 4)))
    cond_75 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(8, width: 4)))
    cond_76 <= (((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(9, width: 4))) & v8086_mode)
    cond_77 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(10, width: 4)))
    cond_78 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(11, width: 4)))
    cond_79 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(12, width: 4)))
    cond_80 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(13, width: 4)))
    cond_81 <= (((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(9, width: 4))) & (~v8086_mode))
    cond_82 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(14, width: 4)))
    cond_83 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(15, width: 4)))
    cond_84 <= ((mc_cmd == lit(30, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_85 <= ((mc_cmd == lit(30, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_86 <= (((mc_cmd == lit(30, width: 7)) & (mc_cmdex_last == lit(2, width: 4))) & exc_push_error)
    cond_87 <= ((mc_cmd == lit(30, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))
    cond_88 <= (((mc_cmd == lit(30, width: 7)) & (mc_cmdex_last == lit(2, width: 4))) & (~exc_push_error))
    cond_89 <= ((mc_cmd == lit(30, width: 7)) & (mc_cmdex_last == lit(4, width: 4)))
    cond_90 <= ((mc_cmd == lit(30, width: 7)) & (mc_cmdex_last == lit(5, width: 4)))
    cond_91 <= (((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(15, width: 4))) & (~((glob_descriptor[43] & (~glob_descriptor[42])) & (glob_descriptor[46..45] < cpl))))
    cond_92 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_93 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_94 <= (((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(2, width: 4))) & exc_push_error)
    cond_95 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))
    cond_96 <= (((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(2, width: 4))) & (~exc_push_error))
    cond_97 <= ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(4, width: 4)))
    cond_98 <= ((mc_cmd == lit(33, width: 7)) & ((~protected_mode) | (protected_mode & (mc_cmdex_last == lit(1, width: 4)))))
    cond_99 <= (((mc_cmd == lit(33, width: 7)) & protected_mode) & (mc_cmdex_last == lit(0, width: 4)))
    cond_100 <= ((mc_cmd == lit(34, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_101 <= ((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_102 <= ((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_103 <= ((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    cond_104 <= (((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(4, width: 4))) & ntflag)
    cond_105 <= ((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(5, width: 4)))
    cond_106 <= ((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(6, width: 4)))
    cond_107 <= (((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(4, width: 4))) & (~ntflag))
    cond_108 <= ((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(7, width: 4)))
    cond_109 <= ((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(8, width: 4)))
    _cond_110_8 = ((((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(9, width: 4))) & mc_operand_32bit) & glob_param_3[17])
    cond_110 <= (_cond_110_8 & (cpl == lit(0, width: 2)))
    cond_111 <= (((mc_cmd == lit(35, width: 7)) & mc_cmdex_last.uge(lit(10, width: 4))) & (mc_cmdex_last < lit(15, width: 4)))
    cond_112 <= ((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(15, width: 4)))
    cond_113 <= ((mc_cmd == lit(40, width: 7)) & (mc_cmdex_last == lit(10, width: 4)))
    cond_114 <= (((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(9, width: 4))) & (~((mc_operand_32bit & glob_param_3[17]) & (cpl == lit(0, width: 2)))))
    cond_115 <= ((mc_cmd == lit(40, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_116 <= ((mc_cmd == lit(40, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    cond_117 <= ((mc_cmd == lit(40, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))
    cond_118 <= (((mc_cmd == lit(40, width: 7)) & mc_cmdex_last.uge(lit(4, width: 4))) & (mc_cmdex_last < lit(9, width: 4)))
    cond_119 <= ((mc_cmd == lit(40, width: 7)) & (mc_cmdex_last == lit(9, width: 4)))
    cond_120 <= ((mc_cmd == lit(41, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_121 <= ((mc_cmd == lit(45, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_122 <= ((mc_cmd == lit(45, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_123 <= ((mc_cmd == lit(46, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_124 <= ((mc_cmd == lit(46, width: 7)) & (mc_cmdex_last == lit(4, width: 4)))
    cond_125 <= (((mc_cmd == lit(47, width: 7)) | (mc_cmd == lit(48, width: 7))) & (mc_cmdex_last == lit(8, width: 4)))
    cond_126 <= (((mc_cmd == lit(47, width: 7)) | (mc_cmd == lit(48, width: 7))) & (mc_cmdex_last == lit(9, width: 4)))
    cond_127 <= (((mc_cmd == lit(47, width: 7)) | (mc_cmd == lit(48, width: 7))) & (mc_cmdex_last == lit(10, width: 4)))
    cond_128 <= ((mc_cmd == lit(49, width: 7)) & (mc_step < lit(7, width: 6)))
    cond_129 <= ((mc_cmd == lit(49, width: 7)) & (mc_step == lit(7, width: 6)))
    _cond_130_9 = (((mc_step == lit(1, width: 6)) & (mc_decoder[28..24] == lit(0, width: 5))) | ((mc_step == lit(2, width: 6)) & (mc_decoder[28..24] == lit(1, width: 5))))
    _cond_130_10 = ((mc_step > cat(lit(0, width: 1), mc_decoder[28..24])) & (mc_decoder[28..24] > lit(1, width: 5)))
    cond_130 <= ((mc_cmd == lit(53, width: 7)) & (_cond_130_9 | _cond_130_10))
    _cond_131_11 = ((mc_step == cat(lit(0, width: 1), mc_decoder[28..24])) & (mc_decoder[28..24] > lit(1, width: 5)))
    cond_131 <= ((mc_cmd == lit(53, width: 7)) & (((mc_step == lit(1, width: 6)) & (mc_decoder[28..24] == lit(1, width: 5))) | _cond_131_11))
    _cond_132_12 = ((mc_step < cat(lit(0, width: 1), mc_decoder[28..24])) & (mc_decoder[28..24] > lit(1, width: 5)))
    cond_132 <= ((mc_cmd == lit(53, width: 7)) & _cond_132_12)
    cond_133 <= ((mc_cmd == lit(58, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_134 <= ((mc_cmd == lit(58, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_135 <= ((mc_cmd == lit(62, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_136 <= ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_137 <= ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    cond_138 <= ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))
    cond_139 <= ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(4, width: 4)))
    cond_140 <= ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(6, width: 4)))
    cond_141 <= ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(7, width: 4)))
    cond_142 <= ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(8, width: 4)))
    cond_143 <= ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(9, width: 4)))
    cond_144 <= ((mc_cmd == lit(73, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    _cond_145_13 = (((mc_cmdex_last == lit(0, width: 4)) | (mc_cmdex_last == lit(1, width: 4))) | (mc_cmdex_last == lit(3, width: 4)))
    cond_145 <= ((mc_cmd == lit(75, width: 7)) & _cond_145_13)
    cond_146 <= (((mc_cmd == lit(75, width: 7)) & (mc_cmdex_last == lit(2, width: 4))) & oflag)
    cond_147 <= (((mc_cmd == lit(75, width: 7)) & (mc_cmdex_last == lit(2, width: 4))) & (~oflag))
    _cond_148_14 = ((mc_cmd == lit(77, width: 7)) & ((mc_cmdex_last == lit(0, width: 4)) | (mc_cmdex_last == lit(1, width: 4))))
    cond_148 <= (_cond_148_14 & (~io_allow_check_needed))
    cond_149 <= (_cond_148_14 & io_allow_check_needed)
    cond_150 <= ((mc_cmd == lit(77, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    _cond_151_15 = (((mc_cmd == lit(79, width: 7)) | (mc_cmd == lit(80, width: 7))) | (mc_cmd == lit(81, width: 7)))
    cond_151 <= ((_cond_151_15 | (mc_cmd == lit(82, width: 7))) & (mc_cmdex_last == lit(0, width: 4)))
    cond_152 <= ((_cond_151_15 | (mc_cmd == lit(82, width: 7))) & (mc_cmdex_last == lit(1, width: 4)))
    cond_153 <= (((mc_cmd == lit(84, width: 7)) & (mc_cmdex_last == lit(0, width: 4))) & (~io_allow_check_needed))
    cond_154 <= ((mc_cmd == lit(84, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_155 <= (((mc_cmd == lit(84, width: 7)) & (mc_cmdex_last == lit(0, width: 4))) & io_allow_check_needed)
    cond_156 <= ((mc_cmd == lit(84, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    cond_157 <= ((mc_cmd == lit(84, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))
    cond_158 <= (((mc_cmd == lit(85, width: 7)) & (mc_cmdex_last == lit(0, width: 4))) & (~io_allow_check_needed))
    cond_159 <= (((mc_cmd == lit(85, width: 7)) & (mc_cmdex_last == lit(0, width: 4))) & io_allow_check_needed)
    cond_160 <= ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_161 <= ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_162 <= ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    cond_163 <= ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))
    _cond_164_16 = ((mc_cmd == lit(87, width: 7)) & ((mc_cmdex_last == lit(5, width: 4)) | (mc_cmdex_last == lit(6, width: 4))))
    cond_164 <= (_cond_164_16 & (real_mode | v8086_mode))
    cond_165 <= ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(7, width: 4)))
    cond_166 <= (_cond_164_16 & protected_mode)
    cond_167 <= ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(9, width: 4)))
    cond_168 <= (((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(10, width: 4))) & glob_descriptor[44])
    cond_169 <= ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(11, width: 4)))
    _cond_170_17 = (((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(10, width: 4))) & (glob_descriptor[44] == lit(0, width: 1)))
    cond_170 <= (_cond_170_17 & ((glob_descriptor[43..40] == lit(9, width: 4)) | (glob_descriptor[43..40] == lit(1, width: 4))))
    cond_171 <= (((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(13, width: 4))) & (glob_param_3[21..18] == lit(0, width: 4)))
    cond_172 <= (((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(13, width: 4))) & (glob_param_3[21..18] != lit(0, width: 4)))
    cond_173 <= (_cond_170_17 & (glob_descriptor[43..40] == lit(5, width: 4)))
    cond_174 <= ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(14, width: 4)))
    cond_175 <= ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(15, width: 4)))
    cond_176 <= (_cond_170_17 & _cond_22_4)
    cond_177 <= ((mc_cmd == lit(88, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_178 <= ((mc_cmd == lit(88, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    cond_179 <= ((mc_cmd == lit(88, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    _cond_180_18 = ((mc_cmd == lit(89, width: 7)) & ((mc_cmdex_last == lit(0, width: 4)) | (mc_cmdex_last == lit(1, width: 4))))
    cond_180 <= (_cond_180_18 & (~io_allow_check_needed))
    cond_181 <= (_cond_180_18 & io_allow_check_needed)
    cond_182 <= ((mc_cmd == lit(89, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    cond_183 <= ((mc_cmd == lit(94, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_184 <= ((mc_cmd == lit(97, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))
    cond_185 <= (((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(1, width: 4))) & cr0_pg)
    cond_186 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))
    cond_187 <= (((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(3, width: 4))) & ((glob_param_1[17..16] == lit(2, width: 2)) | (glob_param_1[17..16] == lit(1, width: 2))))
    cond_188 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(4, width: 4)))
    cond_189 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(5, width: 4)))
    cond_190 <= (((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(3, width: 4))) & (~((glob_param_1[17..16] == lit(2, width: 2)) | (glob_param_1[17..16] == lit(1, width: 2)))))
    cond_191 <= (((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(1, width: 4))) & (~cr0_pg))
    cond_192 <= (((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(6, width: 4))) & cr0_pg)
    cond_193 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(7, width: 4)))
    cond_194 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(8, width: 4)))
    cond_195 <= (((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(6, width: 4))) & (~cr0_pg))
    cond_196 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(9, width: 4)))
    cond_197 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(10, width: 4)))
    cond_198 <= ((mc_cmd == lit(100, width: 7)) & (mc_cmdex_last < lit(13, width: 4)))
    cond_199 <= ((mc_cmd == lit(100, width: 7)) & (mc_cmdex_last == lit(13, width: 4)))
    cond_200 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(11, width: 4)))
    cond_201 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(12, width: 4)))
    cond_202 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(13, width: 4)))
    cond_203 <= ((mc_cmd == lit(99, width: 7)) & (mc_cmdex_last == lit(14, width: 4)))
    cond_204 <= ((mc_cmd == lit(101, width: 7)) & (mc_cmdex_last < lit(15, width: 4)))
    cond_205 <= ((mc_cmd == lit(101, width: 7)) & (mc_cmdex_last == lit(15, width: 4)))
    cond_206 <= ((mc_cmd == lit(102, width: 7)) & (mc_cmdex_last < lit(10, width: 4)))
    cond_207 <= ((mc_cmd == lit(104, width: 7)) | (mc_cmd == lit(105, width: 7)))
    cond_208 <= ((mc_cmd == lit(109, width: 7)) & (mc_step < lit(7, width: 6)))
    cond_209 <= ((mc_cmd == lit(109, width: 7)) & (mc_step == lit(7, width: 6)))
    cond_210 <= ((mc_cmd == lit(110, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))
    _cond_211_19 = (((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(4, width: 4))) | ((mc_cmd == lit(3, width: 7)) & (mc_cmdex_last == lit(10, width: 4))))
    _cond_211_20 = ((_cond_211_19 | ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(1, width: 4)))) | ((mc_cmd == lit(5, width: 7)) & (mc_cmdex_last == lit(6, width: 4))))
    _cond_211_21 = ((_cond_211_20 | ((mc_cmd == lit(4, width: 7)) & (mc_cmdex_last == lit(11, width: 4)))) | ((mc_cmd == lit(9, width: 7)) & (mc_cmdex_last == lit(2, width: 4))))
    _cond_211_22 = ((_cond_211_21 | ((mc_cmd == lit(10, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))) | ((mc_cmd == lit(12, width: 7)) & (mc_cmdex_last == lit(0, width: 4))))
    _cond_211_23 = ((_cond_211_22 | ((mc_cmd == lit(13, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))) | ((mc_cmd == lit(18, width: 7)) & (mc_cmdex_last == lit(3, width: 4))))
    _cond_211_24 = ((_cond_211_23 | ((mc_cmd == lit(28, width: 7)) & (mc_cmdex_last == lit(7, width: 4)))) | ((mc_cmd == lit(30, width: 7)) & (mc_cmdex_last == lit(6, width: 4))))
    _cond_211_25 = ((_cond_211_24 | ((mc_cmd == lit(29, width: 7)) & (mc_cmdex_last == lit(5, width: 4)))) | ((mc_cmd == lit(34, width: 7)) & (mc_cmdex_last == lit(1, width: 4))))
    _cond_211_26 = ((_cond_211_25 | ((mc_cmd == lit(35, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))) | ((mc_cmd == lit(40, width: 7)) & (mc_cmdex_last == lit(0, width: 4))))
    _cond_211_27 = ((_cond_211_26 | ((mc_cmd == lit(46, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))) | ((mc_cmd == lit(46, width: 7)) & (mc_cmdex_last == lit(5, width: 4))))
    _cond_211_28 = ((_cond_211_27 | ((mc_cmd == lit(58, width: 7)) & (mc_cmdex_last == lit(2, width: 4)))) | ((mc_cmd == lit(62, width: 7)) & (mc_cmdex_last == lit(1, width: 4))))
    _cond_211_29 = ((_cond_211_28 | ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))) | ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(5, width: 4))))
    _cond_211_30 = ((_cond_211_29 | ((mc_cmd == lit(63, width: 7)) & (mc_cmdex_last == lit(10, width: 4)))) | ((mc_cmd == lit(72, width: 7)) & (mc_cmdex_last == lit(0, width: 4))))
    _cond_211_31 = ((_cond_211_30 | ((mc_cmd == lit(76, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))) | ((mc_cmd == lit(77, width: 7)) & (mc_cmdex_last == lit(3, width: 4))))
    _cond_211_32 = ((_cond_211_31 | ((mc_cmd == lit(83, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))) | ((mc_cmd == lit(85, width: 7)) & (mc_cmdex_last == lit(1, width: 4))))
    _cond_211_33 = ((_cond_211_32 | ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(4, width: 4)))) | ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(8, width: 4))))
    _cond_211_34 = ((_cond_211_33 | ((mc_cmd == lit(87, width: 7)) & (mc_cmdex_last == lit(12, width: 4)))) | ((mc_cmd == lit(88, width: 7)) & (mc_cmdex_last == lit(3, width: 4))))
    _cond_211_35 = ((_cond_211_34 | ((mc_cmd == lit(89, width: 7)) & (mc_cmdex_last == lit(3, width: 4)))) | ((mc_cmd == lit(94, width: 7)) & (mc_cmdex_last == lit(1, width: 4))))
    cond_211 <= ((_cond_211_35 | ((mc_cmd == lit(106, width: 7)) & (mc_cmdex_last == lit(0, width: 4)))) | ((mc_cmd == lit(110, width: 7)) & (mc_cmdex_last == lit(2, width: 4))))
    _mc_saved_command_to_reg_36 = mux(cond_159, lit(85, width: 7), mux(cond_165, lit(87, width: 7), mux(cond_181, lit(89, width: 7), mc_saved_command)))
    _mc_saved_command_to_reg_37 = mux(cond_141, lit(63, width: 7), mux(cond_149, lit(77, width: 7), mux(cond_155, lit(84, width: 7), _mc_saved_command_to_reg_36)))
    _mc_saved_command_to_reg_38 = mux(cond_114, lit(40, width: 7), mux(cond_117, lit(40, width: 7), mux(cond_137, lit(63, width: 7), _mc_saved_command_to_reg_37)))
    _mc_saved_command_to_reg_39 = mux(cond_62, lit(28, width: 7), mux(cond_100, lit(34, width: 7), mux(cond_103, lit(35, width: 7), _mc_saved_command_to_reg_38)))
    mc_saved_command_to_reg <= mux(cond_8, lit(3, width: 7), mux(cond_53, lit(18, width: 7), mux(cond_54, lit(19, width: 7), _mc_saved_command_to_reg_39)))
    _mc_saved_cmdex_to_reg_40 = mux((real_mode | v8086_mode), lit(3, width: 4), mux((glob_param_1[1..0] == cpl), lit(4, width: 4), lit(6, width: 4)))
    _mc_saved_cmdex_to_reg_41 = mux(cond_159, lit(1, width: 4), mux(cond_165, lit(8, width: 4), mux(cond_181, lit(2, width: 4), mc_saved_cmdex)))
    _mc_saved_cmdex_to_reg_42 = mux(cond_141, lit(8, width: 4), mux(cond_149, lit(2, width: 4), mux(cond_155, lit(2, width: 4), _mc_saved_cmdex_to_reg_41)))
    _mc_saved_cmdex_to_reg_43 = mux(cond_117, lit(4, width: 4), mux(cond_137, _mc_saved_cmdex_to_reg_40, _mc_saved_cmdex_to_reg_42))
    _mc_saved_cmdex_to_reg_44 = mux(cond_114, mux((glob_param_1[1..0] == cpl), lit(1, width: 4), lit(3, width: 4)), _mc_saved_cmdex_to_reg_43)
    _mc_saved_cmdex_to_reg_45 = mux(cond_62, lit(7, width: 4), mux(cond_100, lit(1, width: 4), mux(cond_103, lit(3, width: 4), _mc_saved_cmdex_to_reg_44)))
    mc_saved_cmdex_to_reg <= mux(cond_8, lit(10, width: 4), mux(cond_53, lit(3, width: 4), mux(cond_54, lit(1, width: 4), _mc_saved_cmdex_to_reg_45)))
    _mc_cmd_next_46 = mux(cond_208, mc_cmd, mux(cond_210, lit(110, width: 7), mux(cond_211, mc_cmd, lit(0, width: 7))))
    _mc_cmd_next_47 = mux(cond_204, mc_cmd, mux(cond_205, lit(102, width: 7), mux(cond_206, mc_cmd, _mc_cmd_next_46)))
    _mc_cmd_next_48 = mux(cond_201, lit(99, width: 7), mux(cond_202, lit(99, width: 7), mux(cond_203, lit(101, width: 7), _mc_cmd_next_47)))
    _mc_cmd_next_49 = mux(cond_198, mc_cmd, mux(cond_199, lit(99, width: 7), mux(cond_200, lit(99, width: 7), _mc_cmd_next_48)))
    _mc_cmd_next_50 = mux(cond_195, lit(99, width: 7), mux(cond_196, lit(99, width: 7), mux(cond_197, lit(100, width: 7), _mc_cmd_next_49)))
    _mc_cmd_next_51 = mux(cond_192, lit(99, width: 7), mux(cond_193, lit(99, width: 7), mux(cond_194, lit(99, width: 7), _mc_cmd_next_50)))
    _mc_cmd_next_52 = mux(cond_189, lit(99, width: 7), mux(cond_190, lit(99, width: 7), mux(cond_191, lit(99, width: 7), _mc_cmd_next_51)))
    _mc_cmd_next_53 = mux(cond_186, lit(99, width: 7), mux(cond_187, lit(99, width: 7), mux(cond_188, lit(99, width: 7), _mc_cmd_next_52)))
    _mc_cmd_next_54 = mux(cond_182, lit(89, width: 7), mux(cond_183, lit(94, width: 7), mux(cond_185, lit(99, width: 7), _mc_cmd_next_53)))
    _mc_cmd_next_55 = mux(cond_179, lit(88, width: 7), mux(cond_180, lit(89, width: 7), mux(cond_181, lit(11, width: 7), _mc_cmd_next_54)))
    _mc_cmd_next_56 = mux(cond_176, lit(88, width: 7), mux(cond_177, lit(88, width: 7), mux(cond_178, lit(88, width: 7), _mc_cmd_next_55)))
    _mc_cmd_next_57 = mux(cond_173, lit(87, width: 7), mux(cond_174, lit(87, width: 7), mux(cond_175, lit(99, width: 7), _mc_cmd_next_56)))
    _mc_cmd_next_58 = mux(cond_170, lit(87, width: 7), mux(cond_171, lit(87, width: 7), mux(cond_172, lit(99, width: 7), _mc_cmd_next_57)))
    _mc_cmd_next_59 = mux(cond_167, lit(87, width: 7), mux(cond_168, lit(87, width: 7), mux(cond_169, lit(87, width: 7), _mc_cmd_next_58)))
    _mc_cmd_next_60 = mux(cond_164, lit(87, width: 7), mux(cond_165, lit(33, width: 7), mux(cond_166, lit(87, width: 7), _mc_cmd_next_59)))
    _mc_cmd_next_61 = mux(cond_161, lit(87, width: 7), mux(cond_162, lit(87, width: 7), mux(cond_163, lit(87, width: 7), _mc_cmd_next_60)))
    _mc_cmd_next_62 = mux(cond_158, lit(85, width: 7), mux(cond_159, lit(11, width: 7), mux(cond_160, lit(87, width: 7), _mc_cmd_next_61)))
    _mc_cmd_next_63 = mux(cond_155, lit(11, width: 7), mux(cond_156, lit(84, width: 7), mux(cond_157, lit(84, width: 7), _mc_cmd_next_62)))
    _mc_cmd_next_64 = mux(cond_151, mc_cmd, mux(cond_153, lit(84, width: 7), mux(cond_154, lit(84, width: 7), _mc_cmd_next_63)))
    _mc_cmd_next_65 = mux(cond_148, lit(77, width: 7), mux(cond_149, lit(11, width: 7), mux(cond_150, lit(77, width: 7), _mc_cmd_next_64)))
    _mc_cmd_next_66 = mux(cond_145, lit(28, width: 7), mux(cond_146, lit(28, width: 7), mux(cond_147, lit(75, width: 7), _mc_cmd_next_65)))
    _mc_cmd_next_67 = mux(cond_141, lit(33, width: 7), mux(cond_142, lit(63, width: 7), mux(cond_143, lit(63, width: 7), _mc_cmd_next_66)))
    _mc_cmd_next_68 = mux(cond_138, lit(63, width: 7), mux(cond_139, lit(63, width: 7), mux(cond_140, lit(63, width: 7), _mc_cmd_next_67)))
    _mc_cmd_next_69 = mux(cond_135, lit(62, width: 7), mux(cond_136, lit(63, width: 7), mux(cond_137, lit(33, width: 7), _mc_cmd_next_68)))
    _mc_cmd_next_70 = mux(cond_132, lit(53, width: 7), mux(cond_133, lit(58, width: 7), mux(cond_134, lit(58, width: 7), _mc_cmd_next_69)))
    _mc_cmd_next_71 = mux(cond_126, mc_cmd, mux(cond_127, mc_cmd, mux(cond_128, mc_cmd, mux(cond_131, lit(53, width: 7), _mc_cmd_next_70))))
    _mc_cmd_next_72 = mux(cond_123, lit(46, width: 7), mux(cond_124, lit(46, width: 7), mux(cond_125, mc_cmd, _mc_cmd_next_71)))
    _mc_cmd_next_73 = mux(cond_119, lit(40, width: 7), mux(cond_121, lit(45, width: 7), mux(cond_122, lit(45, width: 7), _mc_cmd_next_72)))
    _mc_cmd_next_74 = mux(cond_116, lit(40, width: 7), mux(cond_117, lit(33, width: 7), mux(cond_118, lit(40, width: 7), _mc_cmd_next_73)))
    _mc_cmd_next_75 = mux(cond_113, lit(40, width: 7), mux(cond_114, lit(33, width: 7), mux(cond_115, lit(40, width: 7), _mc_cmd_next_74)))
    _mc_cmd_next_76 = mux(cond_110, lit(35, width: 7), mux(cond_111, lit(35, width: 7), mux(cond_112, lit(40, width: 7), _mc_cmd_next_75)))
    _mc_cmd_next_77 = mux(cond_107, lit(35, width: 7), mux(cond_108, lit(35, width: 7), mux(cond_109, lit(35, width: 7), _mc_cmd_next_76)))
    _mc_cmd_next_78 = mux(cond_104, lit(35, width: 7), mux(cond_105, lit(35, width: 7), mux(cond_106, lit(99, width: 7), _mc_cmd_next_77)))
    _mc_cmd_next_79 = mux(cond_101, lit(35, width: 7), mux(cond_102, lit(35, width: 7), mux(cond_103, lit(33, width: 7), _mc_cmd_next_78)))
    _mc_cmd_next_80 = mux(cond_98, mc_saved_command, mux(cond_99, lit(33, width: 7), mux(cond_100, lit(33, width: 7), _mc_cmd_next_79)))
    _mc_cmd_next_81 = mux(cond_95, lit(29, width: 7), mux(cond_96, lit(29, width: 7), mux(cond_97, lit(29, width: 7), _mc_cmd_next_80)))
    _mc_cmd_next_82 = mux(cond_92, lit(29, width: 7), mux(cond_93, lit(29, width: 7), mux(cond_94, lit(29, width: 7), _mc_cmd_next_81)))
    _mc_cmd_next_83 = mux(cond_89, lit(30, width: 7), mux(cond_90, lit(30, width: 7), mux(cond_91, lit(29, width: 7), _mc_cmd_next_82)))
    _mc_cmd_next_84 = mux(cond_86, lit(30, width: 7), mux(cond_87, lit(30, width: 7), mux(cond_88, lit(30, width: 7), _mc_cmd_next_83)))
    _mc_cmd_next_85 = mux(cond_83, lit(30, width: 7), mux(cond_84, lit(30, width: 7), mux(cond_85, lit(30, width: 7), _mc_cmd_next_84)))
    _mc_cmd_next_86 = mux(cond_80, lit(29, width: 7), mux(cond_81, lit(29, width: 7), mux(cond_82, lit(29, width: 7), _mc_cmd_next_85)))
    _mc_cmd_next_87 = mux(cond_77, lit(29, width: 7), mux(cond_78, lit(29, width: 7), mux(cond_79, lit(29, width: 7), _mc_cmd_next_86)))
    _mc_cmd_next_88 = mux(cond_74, lit(29, width: 7), mux(cond_75, lit(29, width: 7), mux(cond_76, lit(29, width: 7), _mc_cmd_next_87)))
    _mc_cmd_next_89 = mux(cond_71, lit(28, width: 7), mux(cond_72, lit(29, width: 7), mux(cond_73, lit(29, width: 7), _mc_cmd_next_88)))
    _mc_cmd_next_90 = mux(cond_68, lit(99, width: 7), mux(cond_69, lit(28, width: 7), mux(cond_70, lit(28, width: 7), _mc_cmd_next_89)))
    _mc_cmd_next_91 = mux(cond_65, lit(28, width: 7), mux(cond_66, lit(28, width: 7), mux(cond_67, lit(28, width: 7), _mc_cmd_next_90)))
    _mc_cmd_next_92 = mux(cond_62, lit(33, width: 7), mux(cond_63, lit(28, width: 7), mux(cond_64, lit(28, width: 7), _mc_cmd_next_91)))
    _mc_cmd_next_93 = mux(cond_59, lit(28, width: 7), mux(cond_60, lit(28, width: 7), mux(cond_61, lit(28, width: 7), _mc_cmd_next_92)))
    _mc_cmd_next_94 = mux(cond_56, lit(28, width: 7), mux(cond_57, lit(28, width: 7), mux(cond_58, lit(28, width: 7), _mc_cmd_next_93)))
    _mc_cmd_next_95 = mux(cond_53, lit(33, width: 7), mux(cond_54, lit(33, width: 7), mux(cond_55, lit(19, width: 7), _mc_cmd_next_94)))
    _mc_cmd_next_96 = mux(cond_48, mc_saved_command, mux(cond_51, lit(18, width: 7), mux(cond_52, lit(18, width: 7), _mc_cmd_next_95)))
    _mc_cmd_next_97 = mux(cond_45, lit(10, width: 7), mux(cond_46, lit(10, width: 7), mux(cond_47, lit(11, width: 7), _mc_cmd_next_96)))
    _mc_cmd_next_98 = mux(cond_42, lit(4, width: 7), mux(cond_43, lit(9, width: 7), mux(cond_44, lit(9, width: 7), _mc_cmd_next_97)))
    _mc_cmd_next_99 = mux(cond_39, lit(4, width: 7), mux(cond_40, lit(4, width: 7), mux(cond_41, lit(4, width: 7), _mc_cmd_next_98)))
    _mc_cmd_next_100 = mux(cond_36, lit(5, width: 7), mux(cond_37, lit(5, width: 7), mux(cond_38, lit(5, width: 7), _mc_cmd_next_99)))
    _mc_cmd_next_101 = mux(cond_33, lit(5, width: 7), mux(cond_34, lit(5, width: 7), mux(cond_35, lit(5, width: 7), _mc_cmd_next_100)))
    _mc_cmd_next_102 = mux(cond_30, lit(5, width: 7), mux(cond_31, lit(5, width: 7), mux(cond_32, lit(5, width: 7), _mc_cmd_next_101)))
    _mc_cmd_next_103 = mux(cond_27, lit(4, width: 7), mux(cond_28, lit(4, width: 7), mux(cond_29, lit(5, width: 7), _mc_cmd_next_102)))
    _mc_cmd_next_104 = mux(cond_24, lit(4, width: 7), mux(cond_25, lit(4, width: 7), mux(cond_26, lit(4, width: 7), _mc_cmd_next_103)))
    _mc_cmd_next_105 = mux(cond_21, lit(99, width: 7), mux(cond_22, lit(4, width: 7), mux(cond_23, lit(4, width: 7), _mc_cmd_next_104)))
    _mc_cmd_next_106 = mux(cond_18, lit(99, width: 7), mux(cond_19, lit(4, width: 7), mux(cond_20, lit(4, width: 7), _mc_cmd_next_105)))
    _mc_cmd_next_107 = mux(cond_15, lit(4, width: 7), mux(cond_16, lit(4, width: 7), mux(cond_17, lit(4, width: 7), _mc_cmd_next_106)))
    _mc_cmd_next_108 = mux(cond_12, lit(3, width: 7), mux(cond_13, lit(3, width: 7), mux(cond_14, lit(4, width: 7), _mc_cmd_next_107)))
    _mc_cmd_next_109 = mux(cond_9, lit(3, width: 7), mux(cond_10, lit(3, width: 7), mux(cond_11, lit(3, width: 7), _mc_cmd_next_108)))
    _mc_cmd_next_110 = mux(cond_6, lit(3, width: 7), mux(cond_7, lit(3, width: 7), mux(cond_8, lit(33, width: 7), _mc_cmd_next_109)))
    _mc_cmd_next_111 = mux(cond_3, lit(3, width: 7), mux(cond_4, lit(3, width: 7), mux(cond_5, lit(3, width: 7), _mc_cmd_next_110)))
    mc_cmd_next <= mux(cond_1, lit(3, width: 7), mux(cond_2, lit(3, width: 7), _mc_cmd_next_111))
    _mc_cmdex_current_112 = mux(cond_209, lit(7, width: 4), mux(cond_210, lit(2, width: 4), mux(cond_211, mc_cmdex_last, lit(0, width: 4))))
    _mc_cmdex_current_113 = mux(cond_206, (mc_cmdex_last + lit(1, width: 4)).resize(4), mux(cond_207, lit(1, width: 4), mux(cond_208, mc_step[3..0], _mc_cmdex_current_112)))
    _mc_cmdex_current_114 = mux(cond_204, (mc_cmdex_last + lit(1, width: 4)).resize(4), mux(cond_205, lit(0, width: 4), _mc_cmdex_current_113))
    _mc_cmdex_current_115 = mux(cond_201, lit(13, width: 4), mux(cond_202, lit(14, width: 4), mux(cond_203, lit(0, width: 4), _mc_cmdex_current_114)))
    _mc_cmdex_current_116 = mux(cond_198, (mc_cmdex_last + lit(1, width: 4)).resize(4), mux(cond_199, lit(11, width: 4), mux(cond_200, lit(12, width: 4), _mc_cmdex_current_115)))
    _mc_cmdex_current_117 = mux(cond_195, lit(9, width: 4), mux(cond_196, lit(10, width: 4), mux(cond_197, lit(0, width: 4), _mc_cmdex_current_116)))
    _mc_cmdex_current_118 = mux(cond_192, lit(7, width: 4), mux(cond_193, lit(8, width: 4), mux(cond_194, lit(9, width: 4), _mc_cmdex_current_117)))
    _mc_cmdex_current_119 = mux(cond_189, lit(6, width: 4), mux(cond_190, lit(6, width: 4), mux(cond_191, lit(6, width: 4), _mc_cmdex_current_118)))
    _mc_cmdex_current_120 = mux(cond_186, lit(3, width: 4), mux(cond_187, lit(4, width: 4), mux(cond_188, lit(5, width: 4), _mc_cmdex_current_119)))
    _mc_cmdex_current_121 = mux(cond_183, lit(1, width: 4), mux(cond_184, lit(1, width: 4), mux(cond_185, lit(2, width: 4), _mc_cmdex_current_120)))
    _mc_cmdex_current_122 = mux(cond_180, lit(3, width: 4), mux(cond_181, lit(0, width: 4), mux(cond_182, lit(3, width: 4), _mc_cmdex_current_121)))
    _mc_cmdex_current_123 = mux(cond_177, lit(1, width: 4), mux(cond_178, lit(2, width: 4), mux(cond_179, lit(3, width: 4), _mc_cmdex_current_122)))
    _mc_cmdex_current_124 = mux(cond_174, lit(15, width: 4), mux(cond_175, lit(1, width: 4), mux(cond_176, lit(0, width: 4), _mc_cmdex_current_123)))
    _mc_cmdex_current_125 = mux(cond_171, lit(13, width: 4), mux(cond_172, lit(1, width: 4), mux(cond_173, lit(14, width: 4), _mc_cmdex_current_124)))
    _mc_cmdex_current_126 = mux(cond_168, lit(11, width: 4), mux(cond_169, lit(12, width: 4), mux(cond_170, lit(13, width: 4), _mc_cmdex_current_125)))
    _mc_cmdex_current_127 = mux(cond_165, lit(0, width: 4), mux(cond_166, lit(9, width: 4), mux(cond_167, lit(10, width: 4), _mc_cmdex_current_126)))
    _mc_cmdex_current_128 = mux(cond_162, lit(5, width: 4), mux(cond_163, lit(6, width: 4), mux(cond_164, lit(7, width: 4), _mc_cmdex_current_127)))
    _mc_cmdex_current_129 = mux(cond_159, lit(0, width: 4), mux(cond_160, lit(4, width: 4), mux(cond_161, lit(4, width: 4), _mc_cmdex_current_128)))
    _mc_cmdex_current_130 = mux(cond_156, lit(3, width: 4), mux(cond_157, lit(2, width: 4), mux(cond_158, lit(0, width: 4), _mc_cmdex_current_129)))
    _mc_cmdex_current_131 = mux(cond_153, lit(1, width: 4), mux(cond_154, lit(0, width: 4), mux(cond_155, lit(0, width: 4), _mc_cmdex_current_130)))
    _mc_cmdex_current_132 = mux(cond_150, lit(3, width: 4), mux(cond_151, lit(1, width: 4), mux(cond_152, lit(2, width: 4), _mc_cmdex_current_131)))
    _mc_cmdex_current_133 = mux(cond_147, lit(2, width: 4), mux(cond_148, lit(3, width: 4), mux(cond_149, lit(0, width: 4), _mc_cmdex_current_132)))
    _mc_cmdex_current_134 = mux(cond_144, lit(2, width: 4), mux(cond_145, lit(0, width: 4), mux(cond_146, lit(0, width: 4), _mc_cmdex_current_133)))
    _mc_cmdex_current_135 = mux(cond_141, lit(0, width: 4), mux(cond_142, lit(9, width: 4), mux(cond_143, lit(10, width: 4), _mc_cmdex_current_134)))
    _mc_cmdex_current_136 = mux(cond_138, lit(3, width: 4), mux(cond_139, lit(5, width: 4), mux(cond_140, lit(7, width: 4), _mc_cmdex_current_135)))
    _mc_cmdex_current_137 = mux(cond_135, lit(1, width: 4), mux(cond_136, lit(2, width: 4), mux(cond_137, lit(0, width: 4), _mc_cmdex_current_136)))
    _mc_cmdex_current_138 = mux(cond_132, lit(3, width: 4), mux(cond_133, lit(1, width: 4), mux(cond_134, lit(2, width: 4), _mc_cmdex_current_137)))
    _mc_cmdex_current_139 = mux(cond_129, lit(7, width: 4), mux(cond_130, lit(1, width: 4), mux(cond_131, lit(2, width: 4), _mc_cmdex_current_138)))
    _mc_cmdex_current_140 = mux(cond_126, lit(10, width: 4), mux(cond_127, lit(10, width: 4), mux(cond_128, mc_step[3..0], _mc_cmdex_current_139)))
    _mc_cmdex_current_141 = mux(cond_123, lit(2, width: 4), mux(cond_124, lit(5, width: 4), mux(cond_125, lit(9, width: 4), _mc_cmdex_current_140)))
    _mc_cmdex_current_142 = mux(cond_120, lit(2, width: 4), mux(cond_121, lit(1, width: 4), mux(cond_122, lit(0, width: 4), _mc_cmdex_current_141)))
    _mc_cmdex_current_143 = mux(cond_118, (mc_cmdex_last + lit(1, width: 4)).resize(4), mux(cond_119, lit(0, width: 4), _mc_cmdex_current_142))
    _mc_cmdex_current_144 = mux(cond_115, lit(2, width: 4), mux(cond_116, lit(0, width: 4), mux(cond_117, lit(0, width: 4), _mc_cmdex_current_143)))
    _mc_cmdex_current_145 = mux(cond_112, lit(10, width: 4), mux(cond_113, lit(0, width: 4), mux(cond_114, lit(0, width: 4), _mc_cmdex_current_144)))
    _mc_cmdex_current_146 = mux(cond_110, lit(10, width: 4), mux(cond_111, (mc_cmdex_last + lit(1, width: 4)).resize(4), _mc_cmdex_current_145))
    _mc_cmdex_current_147 = mux(cond_107, lit(7, width: 4), mux(cond_108, lit(8, width: 4), mux(cond_109, lit(9, width: 4), _mc_cmdex_current_146)))
    _mc_cmdex_current_148 = mux(cond_104, lit(5, width: 4), mux(cond_105, lit(6, width: 4), mux(cond_106, lit(1, width: 4), _mc_cmdex_current_147)))
    _mc_cmdex_current_149 = mux(cond_101, lit(1, width: 4), mux(cond_102, lit(2, width: 4), mux(cond_103, lit(0, width: 4), _mc_cmdex_current_148)))
    _mc_cmdex_current_150 = mux(cond_98, mc_saved_cmdex, mux(cond_99, lit(1, width: 4), mux(cond_100, lit(0, width: 4), _mc_cmdex_current_149)))
    _mc_cmdex_current_151 = mux(cond_95, lit(4, width: 4), mux(cond_96, lit(4, width: 4), mux(cond_97, lit(5, width: 4), _mc_cmdex_current_150)))
    _mc_cmdex_current_152 = mux(cond_92, lit(1, width: 4), mux(cond_93, lit(2, width: 4), mux(cond_94, lit(3, width: 4), _mc_cmdex_current_151)))
    _mc_cmdex_current_153 = mux(cond_89, lit(5, width: 4), mux(cond_90, lit(6, width: 4), mux(cond_91, lit(0, width: 4), _mc_cmdex_current_152)))
    _mc_cmdex_current_154 = mux(cond_86, lit(3, width: 4), mux(cond_87, lit(4, width: 4), mux(cond_88, lit(4, width: 4), _mc_cmdex_current_153)))
    _mc_cmdex_current_155 = mux(cond_83, lit(0, width: 4), mux(cond_84, lit(1, width: 4), mux(cond_85, lit(2, width: 4), _mc_cmdex_current_154)))
    _mc_cmdex_current_156 = mux(cond_80, lit(14, width: 4), mux(cond_81, lit(14, width: 4), mux(cond_82, lit(15, width: 4), _mc_cmdex_current_155)))
    _mc_cmdex_current_157 = mux(cond_77, lit(11, width: 4), mux(cond_78, lit(12, width: 4), mux(cond_79, lit(13, width: 4), _mc_cmdex_current_156)))
    _mc_cmdex_current_158 = mux(cond_74, lit(8, width: 4), mux(cond_75, lit(9, width: 4), mux(cond_76, lit(10, width: 4), _mc_cmdex_current_157)))
    _mc_cmdex_current_159 = mux(cond_71, lit(15, width: 4), mux(cond_72, lit(6, width: 4), mux(cond_73, lit(7, width: 4), _mc_cmdex_current_158)))
    _mc_cmdex_current_160 = mux(cond_68, lit(1, width: 4), mux(cond_69, lit(13, width: 4), mux(cond_70, lit(14, width: 4), _mc_cmdex_current_159)))
    _mc_cmdex_current_161 = mux(cond_65, lit(10, width: 4), mux(cond_66, lit(11, width: 4), mux(cond_67, lit(12, width: 4), _mc_cmdex_current_160)))
    _mc_cmdex_current_162 = mux(cond_62, lit(0, width: 4), mux(cond_63, lit(8, width: 4), mux(cond_64, lit(9, width: 4), _mc_cmdex_current_161)))
    _mc_cmdex_current_163 = mux(cond_59, lit(4, width: 4), mux(cond_60, lit(5, width: 4), mux(cond_61, lit(6, width: 4), _mc_cmdex_current_162)))
    _mc_cmdex_current_164 = mux(cond_56, lit(1, width: 4), mux(cond_57, lit(2, width: 4), mux(cond_58, lit(3, width: 4), _mc_cmdex_current_163)))
    _mc_cmdex_current_165 = mux(cond_53, lit(0, width: 4), mux(cond_54, lit(0, width: 4), mux(cond_55, lit(1, width: 4), _mc_cmdex_current_164)))
    _mc_cmdex_current_166 = mux(cond_50, lit(2, width: 4), mux(cond_51, lit(1, width: 4), mux(cond_52, lit(2, width: 4), _mc_cmdex_current_165)))
    _mc_cmdex_current_167 = mux(cond_47, lit(1, width: 4), mux(cond_48, mc_saved_cmdex, mux(cond_49, lit(2, width: 4), _mc_cmdex_current_166)))
    _mc_cmdex_current_168 = mux(cond_44, lit(2, width: 4), mux(cond_45, lit(1, width: 4), mux(cond_46, lit(2, width: 4), _mc_cmdex_current_167)))
    _mc_cmdex_current_169 = mux(cond_41, lit(10, width: 4), mux(cond_42, lit(11, width: 4), mux(cond_43, lit(1, width: 4), _mc_cmdex_current_168)))
    _mc_cmdex_current_170 = mux(cond_38, lit(6, width: 4), mux(cond_39, lit(8, width: 4), mux(cond_40, lit(9, width: 4), _mc_cmdex_current_169)))
    _mc_cmdex_current_171 = mux(cond_35, lit(3, width: 4), mux(cond_36, lit(4, width: 4), mux(cond_37, lit(5, width: 4), _mc_cmdex_current_170)))
    _mc_cmdex_current_172 = mux(cond_32, lit(2, width: 4), mux(cond_33, lit(1, width: 4), mux(cond_34, lit(2, width: 4), _mc_cmdex_current_171)))
    _mc_cmdex_current_173 = mux(cond_29, lit(0, width: 4), mux(cond_30, lit(2, width: 4), mux(cond_31, lit(1, width: 4), _mc_cmdex_current_172)))
    _mc_cmdex_current_174 = mux(cond_26, lit(13, width: 4), mux(cond_27, lit(14, width: 4), mux(cond_28, lit(15, width: 4), _mc_cmdex_current_173)))
    _mc_cmdex_current_175 = mux(cond_23, lit(6, width: 4), mux(cond_24, lit(7, width: 4), mux(cond_25, lit(12, width: 4), _mc_cmdex_current_174)))
    _mc_cmdex_current_176 = mux(cond_20, lit(4, width: 4), mux(cond_21, lit(1, width: 4), mux(cond_22, lit(5, width: 4), _mc_cmdex_current_175)))
    _mc_cmdex_current_177 = mux(cond_17, lit(2, width: 4), mux(cond_18, lit(1, width: 4), mux(cond_19, lit(3, width: 4), _mc_cmdex_current_176)))
    _mc_cmdex_current_178 = mux(cond_14, lit(0, width: 4), mux(cond_15, lit(1, width: 4), mux(cond_16, lit(2, width: 4), _mc_cmdex_current_177)))
    _mc_cmdex_current_179 = mux(cond_11, lit(13, width: 4), mux(cond_12, lit(14, width: 4), mux(cond_13, lit(15, width: 4), _mc_cmdex_current_178)))
    _mc_cmdex_current_180 = mux(cond_8, lit(0, width: 4), mux(cond_9, lit(11, width: 4), mux(cond_10, lit(12, width: 4), _mc_cmdex_current_179)))
    _mc_cmdex_current_181 = mux(cond_5, lit(7, width: 4), mux(cond_6, lit(8, width: 4), mux(cond_7, lit(9, width: 4), _mc_cmdex_current_180)))
    _mc_cmdex_current_182 = mux(cond_2, lit(4, width: 4), mux(cond_3, lit(5, width: 4), mux(cond_4, lit(6, width: 4), _mc_cmdex_current_181)))
    mc_cmdex_current <= mux(cond_0, lit(1, width: 4), mux(cond_1, lit(4, width: 4), _mc_cmdex_current_182))
    _mc_cmd_current_183 = mux(cond_209, lit(109, width: 7), mux(cond_210, lit(110, width: 7), mux(cond_211, mc_cmd, lit(0, width: 7))))
    _mc_cmd_current_184 = mux(cond_205, lit(102, width: 7), mux(cond_206, mc_cmd, mux(cond_207, mc_cmd, mux(cond_208, mc_cmd, _mc_cmd_current_183))))
    _mc_cmd_current_185 = mux(cond_202, lit(99, width: 7), mux(cond_203, lit(101, width: 7), mux(cond_204, mc_cmd, _mc_cmd_current_184)))
    _mc_cmd_current_186 = mux(cond_199, lit(99, width: 7), mux(cond_200, lit(99, width: 7), mux(cond_201, lit(99, width: 7), _mc_cmd_current_185)))
    _mc_cmd_current_187 = mux(cond_196, lit(99, width: 7), mux(cond_197, lit(100, width: 7), mux(cond_198, mc_cmd, _mc_cmd_current_186)))
    _mc_cmd_current_188 = mux(cond_193, lit(99, width: 7), mux(cond_194, lit(99, width: 7), mux(cond_195, lit(99, width: 7), _mc_cmd_current_187)))
    _mc_cmd_current_189 = mux(cond_190, lit(99, width: 7), mux(cond_191, lit(99, width: 7), mux(cond_192, lit(99, width: 7), _mc_cmd_current_188)))
    _mc_cmd_current_190 = mux(cond_187, lit(99, width: 7), mux(cond_188, lit(99, width: 7), mux(cond_189, lit(99, width: 7), _mc_cmd_current_189)))
    _mc_cmd_current_191 = mux(cond_184, lit(97, width: 7), mux(cond_185, lit(99, width: 7), mux(cond_186, lit(99, width: 7), _mc_cmd_current_190)))
    _mc_cmd_current_192 = mux(cond_181, lit(11, width: 7), mux(cond_182, lit(89, width: 7), mux(cond_183, lit(94, width: 7), _mc_cmd_current_191)))
    _mc_cmd_current_193 = mux(cond_178, lit(88, width: 7), mux(cond_179, lit(88, width: 7), mux(cond_180, lit(89, width: 7), _mc_cmd_current_192)))
    _mc_cmd_current_194 = mux(cond_175, lit(99, width: 7), mux(cond_176, lit(88, width: 7), mux(cond_177, lit(88, width: 7), _mc_cmd_current_193)))
    _mc_cmd_current_195 = mux(cond_172, lit(99, width: 7), mux(cond_173, lit(87, width: 7), mux(cond_174, lit(87, width: 7), _mc_cmd_current_194)))
    _mc_cmd_current_196 = mux(cond_169, lit(87, width: 7), mux(cond_170, lit(87, width: 7), mux(cond_171, lit(87, width: 7), _mc_cmd_current_195)))
    _mc_cmd_current_197 = mux(cond_166, lit(87, width: 7), mux(cond_167, lit(87, width: 7), mux(cond_168, lit(87, width: 7), _mc_cmd_current_196)))
    _mc_cmd_current_198 = mux(cond_163, lit(87, width: 7), mux(cond_164, lit(87, width: 7), mux(cond_165, lit(33, width: 7), _mc_cmd_current_197)))
    _mc_cmd_current_199 = mux(cond_160, lit(87, width: 7), mux(cond_161, lit(87, width: 7), mux(cond_162, lit(87, width: 7), _mc_cmd_current_198)))
    _mc_cmd_current_200 = mux(cond_157, lit(84, width: 7), mux(cond_158, lit(85, width: 7), mux(cond_159, lit(11, width: 7), _mc_cmd_current_199)))
    _mc_cmd_current_201 = mux(cond_154, lit(84, width: 7), mux(cond_155, lit(11, width: 7), mux(cond_156, lit(84, width: 7), _mc_cmd_current_200)))
    _mc_cmd_current_202 = mux(cond_151, mc_cmd, mux(cond_152, mc_cmd, mux(cond_153, lit(84, width: 7), _mc_cmd_current_201)))
    _mc_cmd_current_203 = mux(cond_148, lit(77, width: 7), mux(cond_149, lit(11, width: 7), mux(cond_150, lit(77, width: 7), _mc_cmd_current_202)))
    _mc_cmd_current_204 = mux(cond_145, lit(28, width: 7), mux(cond_146, lit(28, width: 7), mux(cond_147, lit(75, width: 7), _mc_cmd_current_203)))
    _mc_cmd_current_205 = mux(cond_142, lit(63, width: 7), mux(cond_143, lit(63, width: 7), mux(cond_144, lit(73, width: 7), _mc_cmd_current_204)))
    _mc_cmd_current_206 = mux(cond_139, lit(63, width: 7), mux(cond_140, lit(63, width: 7), mux(cond_141, lit(33, width: 7), _mc_cmd_current_205)))
    _mc_cmd_current_207 = mux(cond_136, lit(63, width: 7), mux(cond_137, lit(33, width: 7), mux(cond_138, lit(63, width: 7), _mc_cmd_current_206)))
    _mc_cmd_current_208 = mux(cond_133, lit(58, width: 7), mux(cond_134, lit(58, width: 7), mux(cond_135, lit(62, width: 7), _mc_cmd_current_207)))
    _mc_cmd_current_209 = mux(cond_130, lit(53, width: 7), mux(cond_131, lit(53, width: 7), mux(cond_132, lit(53, width: 7), _mc_cmd_current_208)))
    _mc_cmd_current_210 = mux(cond_127, mc_cmd, mux(cond_128, mc_cmd, mux(cond_129, lit(49, width: 7), _mc_cmd_current_209)))
    _mc_cmd_current_211 = mux(cond_124, lit(46, width: 7), mux(cond_125, mc_cmd, mux(cond_126, mc_cmd, _mc_cmd_current_210)))
    _mc_cmd_current_212 = mux(cond_121, lit(45, width: 7), mux(cond_122, lit(45, width: 7), mux(cond_123, lit(46, width: 7), _mc_cmd_current_211)))
    _mc_cmd_current_213 = mux(cond_118, lit(40, width: 7), mux(cond_119, lit(40, width: 7), mux(cond_120, lit(41, width: 7), _mc_cmd_current_212)))
    _mc_cmd_current_214 = mux(cond_115, lit(40, width: 7), mux(cond_116, lit(40, width: 7), mux(cond_117, lit(33, width: 7), _mc_cmd_current_213)))
    _mc_cmd_current_215 = mux(cond_112, lit(40, width: 7), mux(cond_113, lit(40, width: 7), mux(cond_114, lit(33, width: 7), _mc_cmd_current_214)))
    _mc_cmd_current_216 = mux(cond_109, lit(35, width: 7), mux(cond_110, lit(35, width: 7), mux(cond_111, lit(35, width: 7), _mc_cmd_current_215)))
    _mc_cmd_current_217 = mux(cond_106, lit(99, width: 7), mux(cond_107, lit(35, width: 7), mux(cond_108, lit(35, width: 7), _mc_cmd_current_216)))
    _mc_cmd_current_218 = mux(cond_103, lit(33, width: 7), mux(cond_104, lit(35, width: 7), mux(cond_105, lit(35, width: 7), _mc_cmd_current_217)))
    _mc_cmd_current_219 = mux(cond_100, lit(33, width: 7), mux(cond_101, lit(35, width: 7), mux(cond_102, lit(35, width: 7), _mc_cmd_current_218)))
    _mc_cmd_current_220 = mux(cond_97, lit(29, width: 7), mux(cond_98, mc_saved_command, mux(cond_99, lit(33, width: 7), _mc_cmd_current_219)))
    _mc_cmd_current_221 = mux(cond_94, lit(29, width: 7), mux(cond_95, lit(29, width: 7), mux(cond_96, lit(29, width: 7), _mc_cmd_current_220)))
    _mc_cmd_current_222 = mux(cond_91, lit(29, width: 7), mux(cond_92, lit(29, width: 7), mux(cond_93, lit(29, width: 7), _mc_cmd_current_221)))
    _mc_cmd_current_223 = mux(cond_88, lit(30, width: 7), mux(cond_89, lit(30, width: 7), mux(cond_90, lit(30, width: 7), _mc_cmd_current_222)))
    _mc_cmd_current_224 = mux(cond_85, lit(30, width: 7), mux(cond_86, lit(30, width: 7), mux(cond_87, lit(30, width: 7), _mc_cmd_current_223)))
    _mc_cmd_current_225 = mux(cond_82, lit(29, width: 7), mux(cond_83, lit(30, width: 7), mux(cond_84, lit(30, width: 7), _mc_cmd_current_224)))
    _mc_cmd_current_226 = mux(cond_79, lit(29, width: 7), mux(cond_80, lit(29, width: 7), mux(cond_81, lit(29, width: 7), _mc_cmd_current_225)))
    _mc_cmd_current_227 = mux(cond_76, lit(29, width: 7), mux(cond_77, lit(29, width: 7), mux(cond_78, lit(29, width: 7), _mc_cmd_current_226)))
    _mc_cmd_current_228 = mux(cond_73, lit(29, width: 7), mux(cond_74, lit(29, width: 7), mux(cond_75, lit(29, width: 7), _mc_cmd_current_227)))
    _mc_cmd_current_229 = mux(cond_70, lit(28, width: 7), mux(cond_71, lit(28, width: 7), mux(cond_72, lit(29, width: 7), _mc_cmd_current_228)))
    _mc_cmd_current_230 = mux(cond_67, lit(28, width: 7), mux(cond_68, lit(99, width: 7), mux(cond_69, lit(28, width: 7), _mc_cmd_current_229)))
    _mc_cmd_current_231 = mux(cond_64, lit(28, width: 7), mux(cond_65, lit(28, width: 7), mux(cond_66, lit(28, width: 7), _mc_cmd_current_230)))
    _mc_cmd_current_232 = mux(cond_61, lit(28, width: 7), mux(cond_62, lit(33, width: 7), mux(cond_63, lit(28, width: 7), _mc_cmd_current_231)))
    _mc_cmd_current_233 = mux(cond_58, lit(28, width: 7), mux(cond_59, lit(28, width: 7), mux(cond_60, lit(28, width: 7), _mc_cmd_current_232)))
    _mc_cmd_current_234 = mux(cond_55, lit(19, width: 7), mux(cond_56, lit(28, width: 7), mux(cond_57, lit(28, width: 7), _mc_cmd_current_233)))
    _mc_cmd_current_235 = mux(cond_52, lit(18, width: 7), mux(cond_53, lit(33, width: 7), mux(cond_54, lit(33, width: 7), _mc_cmd_current_234)))
    _mc_cmd_current_236 = mux(cond_49, lit(15, width: 7), mux(cond_50, lit(15, width: 7), mux(cond_51, lit(18, width: 7), _mc_cmd_current_235)))
    _mc_cmd_current_237 = mux(cond_46, lit(10, width: 7), mux(cond_47, lit(11, width: 7), mux(cond_48, mc_saved_command, _mc_cmd_current_236)))
    _mc_cmd_current_238 = mux(cond_43, lit(9, width: 7), mux(cond_44, lit(9, width: 7), mux(cond_45, lit(10, width: 7), _mc_cmd_current_237)))
    _mc_cmd_current_239 = mux(cond_40, lit(4, width: 7), mux(cond_41, lit(4, width: 7), mux(cond_42, lit(4, width: 7), _mc_cmd_current_238)))
    _mc_cmd_current_240 = mux(cond_37, lit(5, width: 7), mux(cond_38, lit(5, width: 7), mux(cond_39, lit(4, width: 7), _mc_cmd_current_239)))
    _mc_cmd_current_241 = mux(cond_34, lit(5, width: 7), mux(cond_35, lit(5, width: 7), mux(cond_36, lit(5, width: 7), _mc_cmd_current_240)))
    _mc_cmd_current_242 = mux(cond_31, lit(5, width: 7), mux(cond_32, lit(5, width: 7), mux(cond_33, lit(5, width: 7), _mc_cmd_current_241)))
    _mc_cmd_current_243 = mux(cond_28, lit(4, width: 7), mux(cond_29, lit(5, width: 7), mux(cond_30, lit(5, width: 7), _mc_cmd_current_242)))
    _mc_cmd_current_244 = mux(cond_25, lit(4, width: 7), mux(cond_26, lit(4, width: 7), mux(cond_27, lit(4, width: 7), _mc_cmd_current_243)))
    _mc_cmd_current_245 = mux(cond_22, lit(4, width: 7), mux(cond_23, lit(4, width: 7), mux(cond_24, lit(4, width: 7), _mc_cmd_current_244)))
    _mc_cmd_current_246 = mux(cond_19, lit(4, width: 7), mux(cond_20, lit(4, width: 7), mux(cond_21, lit(99, width: 7), _mc_cmd_current_245)))
    _mc_cmd_current_247 = mux(cond_16, lit(4, width: 7), mux(cond_17, lit(4, width: 7), mux(cond_18, lit(99, width: 7), _mc_cmd_current_246)))
    _mc_cmd_current_248 = mux(cond_13, lit(3, width: 7), mux(cond_14, lit(4, width: 7), mux(cond_15, lit(4, width: 7), _mc_cmd_current_247)))
    _mc_cmd_current_249 = mux(cond_10, lit(3, width: 7), mux(cond_11, lit(3, width: 7), mux(cond_12, lit(3, width: 7), _mc_cmd_current_248)))
    _mc_cmd_current_250 = mux(cond_7, lit(3, width: 7), mux(cond_8, lit(33, width: 7), mux(cond_9, lit(3, width: 7), _mc_cmd_current_249)))
    _mc_cmd_current_251 = mux(cond_4, lit(3, width: 7), mux(cond_5, lit(3, width: 7), mux(cond_6, lit(3, width: 7), _mc_cmd_current_250)))
    _mc_cmd_current_252 = mux(cond_1, lit(3, width: 7), mux(cond_2, lit(3, width: 7), mux(cond_3, lit(3, width: 7), _mc_cmd_current_251)))
    mc_cmd_current <= mux(cond_0, lit(1, width: 7), _mc_cmd_current_252)
  end
end
