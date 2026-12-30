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
#
# //PARSED_COMMENTS: this file contains parsed script comments

# ao486/pipeline/decode_commands.v:29 (fixed configuration)
class DecodeCommands < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "decode_commands"
  end

  input :protected_mode
  input :dec_ready_one
  input :dec_ready_one_one
  input :dec_ready_one_two
  input :dec_ready_one_three
  input :dec_ready_2byte_one
  input :dec_ready_modregrm_one
  input :dec_ready_2byte_modregrm
  input :dec_ready_call_jmp_imm
  input :dec_ready_one_imm
  input :dec_ready_2byte_imm
  input :dec_ready_mem_offset
  input :dec_ready_modregrm_imm
  input :dec_ready_2byte_modregrm_imm
  input :decoder, width: 96
  input :prefix_group_1_lock
  input :dec_prefix_group_1_rep, width: 2
  input :dec_prefix_2byte
  output :consume_one
  output :consume_one_one
  output :consume_one_two
  output :consume_one_three
  output :consume_call_jmp_imm
  output :consume_modregrm_one
  output :consume_one_imm
  output :consume_modregrm_imm
  output :consume_mem_offset
  output :dec_exception_ud
  output :dec_is_8bit
  output :dec_cmd, width: 7
  output :dec_cmdex, width: 4
  output :dec_is_complex

  wire :exception_ud_invalid
  wire :exception_ud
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

  behavior do
    _exception_ud_invalid_1 = (((decoder[7..0] == lit(143, width: 8)) & (decoder[13..11] != lit(0, width: 3))) | ((decoder[7..0] == lit(254, width: 8)) & (decoder[13..12] != lit(0, width: 2))))
    _exception_ud_invalid_2 = (_exception_ud_invalid_1 | ((decoder[7..0] == lit(255, width: 8)) & (decoder[13..11] == lit(7, width: 3))))
    _exception_ud_invalid_3 = ((cat(decoder[7..1], lit(0, width: 1)) == lit(198, width: 8)) & (decoder[13..11] != lit(0, width: 3)))
    _exception_ud_invalid_4 = ((decoder[7..0] == lit(0, width: 8)) & (cat(decoder[13..12], lit(0, width: 1)) == lit(6, width: 3)))
    _exception_ud_invalid_5 = (_exception_ud_invalid_4 | ((decoder[7..0] == lit(1, width: 8)) & (decoder[13..11] == lit(5, width: 3))))
    _exception_ud_invalid_6 = (_exception_ud_invalid_5 | ((decoder[7..0] == lit(186, width: 8)) & (decoder[13] == lit(0, width: 1))))
    _exception_ud_invalid_7 = ((dec_ready_modregrm_one & (_exception_ud_invalid_2 | _exception_ud_invalid_3)) | (dec_ready_2byte_modregrm & _exception_ud_invalid_6))
    _exception_ud_invalid_8 = ((cat(decoder[7..1], lit(0, width: 1)) == lit(166, width: 8)) | (decoder[7..0] == lit(170, width: 8)))
    _exception_ud_invalid_9 = ((_exception_ud_invalid_8 | (decoder[7..0] == lit(174, width: 8))) | (cat(decoder[7..1], lit(0, width: 1)) == lit(184, width: 8)))
    _exception_ud_invalid_10 = (((decoder[7..4] == lit(12, width: 4)) & (decoder[3] == lit(0, width: 1))) & (decoder[2..1] != lit(0, width: 2)))
    _exception_ud_invalid_11 = (((_exception_ud_invalid_9 | _exception_ud_invalid_10) | decoder[7..4].uge(lit(13, width: 4))) | (decoder[7..4].uge(lit(3, width: 4)) & decoder[7..4].ule(lit(7, width: 4))))
    _exception_ud_invalid_12 = ((_exception_ud_invalid_11 | (decoder[7..4] == lit(1, width: 4))) | ((decoder[7..4] == lit(2, width: 4)) & decoder[3..0].uge(lit(4, width: 4))))
    _exception_ud_invalid_13 = ((_exception_ud_invalid_12 | (cat(decoder[7..1], lit(0, width: 1)) == lit(4, width: 8))) | (decoder[7..0] == lit(7, width: 8)))
    _exception_ud_invalid_14 = (_exception_ud_invalid_13 | ((decoder[7..4] == lit(0, width: 4)) & decoder[3..0].uge(lit(10, width: 4))))
    exception_ud_invalid <= ((_exception_ud_invalid_7 | (dec_ready_modregrm_imm & _exception_ud_invalid_3)) | (dec_ready_2byte_one & _exception_ud_invalid_14))
    dec_exception_ud <= (exception_ud_invalid | exception_ud)
    _unused_ok <= reduce_and(cat(lit(0, width: 1), decoder[95..16], decoder[10..8], lit(0, width: 1)))
    cond_0 <= (dec_ready_2byte_modregrm & (cat(decoder[7..1], lit(0, width: 1)) == lit(192, width: 8)))
    cond_1 <= (prefix_group_1_lock & (decoder[15..14] == lit(3, width: 2)))
    cond_2 <= (decoder[0] == lit(0, width: 1))
    cond_3 <= (dec_ready_one_one & (decoder[7..0] == lit(227, width: 8)))
    cond_4 <= prefix_group_1_lock
    cond_5 <= (dec_ready_call_jmp_imm & ((decoder[7..0] == lit(154, width: 8)) | (decoder[7..0] == lit(232, width: 8))))
    cond_6 <= (decoder[1] == lit(0, width: 1))
    cond_7 <= ((dec_ready_modregrm_one & (decoder[7..0] == lit(255, width: 8))) & ((decoder[13..11] == lit(2, width: 3)) | (decoder[13..11] == lit(3, width: 3))))
    cond_8 <= (prefix_group_1_lock | ((decoder[13..11] == lit(3, width: 3)) & (decoder[15..14] == lit(3, width: 2))))
    cond_9 <= (decoder[11] == lit(0, width: 1))
    _cond_10_15 = (((decoder[7..0] == lit(6, width: 8)) | (decoder[7..0] == lit(22, width: 8))) | (decoder[7..0] == lit(14, width: 8)))
    _cond_10_16 = (dec_ready_2byte_one & ((decoder[7..0] == lit(160, width: 8)) | (decoder[7..0] == lit(168, width: 8))))
    cond_10 <= ((dec_ready_one & (_cond_10_15 | (decoder[7..0] == lit(30, width: 8)))) | _cond_10_16)
    cond_11 <= (dec_ready_modregrm_one & (decoder[7..0] == lit(140, width: 8)))
    cond_12 <= (prefix_group_1_lock | decoder[13..11].uge(lit(6, width: 3)))
    cond_13 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(0, width: 8))) & (decoder[13..11] == lit(0, width: 3)))
    cond_14 <= (prefix_group_1_lock | (~protected_mode))
    cond_15 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(0, width: 8))) & (decoder[13..11] == lit(1, width: 3)))
    cond_16 <= ((dec_ready_modregrm_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(246, width: 8))) & (decoder[13..11] == lit(3, width: 3)))
    cond_17 <= ((dec_ready_one_one & (decoder[7..4] == lit(7, width: 4))) | (dec_ready_2byte_imm & (decoder[7..4] == lit(8, width: 4))))
    cond_18 <= (~dec_prefix_2byte)
    cond_19 <= dec_prefix_2byte
    cond_20 <= (dec_ready_2byte_one & (decoder[7..0] == lit(8, width: 8)))
    cond_21 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(1, width: 8))) & (decoder[13..11] == lit(7, width: 3)))
    cond_22 <= (prefix_group_1_lock | (decoder[15..14] == lit(3, width: 2)))
    cond_23 <= (dec_ready_one & (decoder[7..0] == lit(244, width: 8)))
    cond_24 <= (dec_ready_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(174, width: 8)))
    cond_25 <= (dec_prefix_group_1_rep != lit(0, width: 2))
    cond_26 <= (dec_ready_one & (decoder[7..4] == lit(4, width: 4)))
    cond_27 <= ((dec_ready_modregrm_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(254, width: 8))) & (cat(decoder[13..12], lit(0, width: 1)) == lit(0, width: 3)))
    cond_28 <= ((dec_ready_one & (decoder[7..0] == lit(195, width: 8))) | (dec_ready_one_two & (decoder[7..0] == lit(194, width: 8))))
    cond_29 <= (dec_ready_modregrm_one & (decoder[7..0] == lit(99, width: 8)))
    cond_30 <= (dec_ready_2byte_one & (cat(decoder[7..3], lit(0, width: 3)) == lit(200, width: 8)))
    _cond_31_17 = (dec_ready_modregrm_one & ((decoder[7..0] == lit(196, width: 8)) | (decoder[7..0] == lit(197, width: 8))))
    _cond_31_18 = (((decoder[7..0] == lit(178, width: 8)) | (decoder[7..0] == lit(180, width: 8))) | (decoder[7..0] == lit(181, width: 8)))
    cond_31 <= (_cond_31_17 | (dec_ready_2byte_modregrm & _cond_31_18))
    cond_32 <= (dec_ready_modregrm_one & (decoder[7..0] == lit(142, width: 8)))
    cond_33 <= ((prefix_group_1_lock | decoder[13..11].uge(lit(6, width: 3))) | (decoder[13..11] == lit(1, width: 3)))
    cond_34 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(0, width: 8))) & (decoder[13..11] == lit(2, width: 3)))
    cond_35 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(0, width: 8))) & (decoder[13..11] == lit(3, width: 3)))
    cond_36 <= (dec_ready_one & (decoder[7..0] == lit(248, width: 8)))
    cond_37 <= (dec_ready_one & (decoder[7..0] == lit(252, width: 8)))
    cond_38 <= (dec_ready_one & (decoder[7..0] == lit(245, width: 8)))
    cond_39 <= (dec_ready_one & (decoder[7..0] == lit(249, width: 8)))
    cond_40 <= (dec_ready_one & (decoder[7..0] == lit(253, width: 8)))
    cond_41 <= (dec_ready_one & (decoder[7..0] == lit(158, width: 8)))
    cond_42 <= (dec_ready_one_one & (decoder[7..0] == lit(213, width: 8)))
    cond_43 <= (dec_ready_one_one & (decoder[7..0] == lit(212, width: 8)))
    _cond_44_19 = (((decoder[7..0] == lit(7, width: 8)) | (decoder[7..0] == lit(23, width: 8))) | (decoder[7..0] == lit(31, width: 8)))
    _cond_44_20 = (dec_ready_2byte_one & ((decoder[7..0] == lit(161, width: 8)) | (decoder[7..0] == lit(169, width: 8))))
    cond_44 <= ((dec_ready_one & _cond_44_19) | _cond_44_20)
    _cond_45_21 = ((dec_ready_2byte_modregrm_imm & (decoder[7..0] == lit(186, width: 8))) & (decoder[13..11] == lit(4, width: 3)))
    cond_45 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(163, width: 8))) | _cond_45_21)
    _cond_46_22 = ((dec_ready_2byte_modregrm_imm & (decoder[7..0] == lit(186, width: 8))) & (decoder[13..11] == lit(6, width: 3)))
    cond_46 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(179, width: 8))) | _cond_46_22)
    _cond_47_23 = ((dec_ready_2byte_modregrm_imm & (decoder[7..0] == lit(186, width: 8))) & (decoder[13..11] == lit(5, width: 3)))
    cond_47 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(171, width: 8))) | _cond_47_23)
    _cond_48_24 = ((dec_ready_2byte_modregrm_imm & (decoder[7..0] == lit(186, width: 8))) & (decoder[13..11] == lit(7, width: 3)))
    cond_48 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(187, width: 8))) | _cond_48_24)
    cond_49 <= (dec_ready_one & (decoder[7..0] == lit(207, width: 8)))
    cond_50 <= (~protected_mode)
    cond_51 <= (dec_ready_one & (cat(decoder[7..3], lit(0, width: 3)) == lit(88, width: 8)))
    cond_52 <= ((dec_ready_modregrm_one & (decoder[7..0] == lit(143, width: 8))) & (decoder[13..11] == lit(0, width: 3)))
    cond_53 <= ((dec_ready_modregrm_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(246, width: 8))) & (decoder[13..11] == lit(6, width: 3)))
    cond_54 <= ((dec_ready_modregrm_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(246, width: 8))) & (decoder[13..11] == lit(7, width: 3)))
    cond_55 <= (dec_ready_modregrm_one & (cat(decoder[7..2], lit(0, width: 2)) == lit(208, width: 8)))
    cond_56 <= decoder[1]
    cond_57 <= (dec_ready_modregrm_imm & (cat(decoder[7..1], lit(0, width: 1)) == lit(192, width: 8)))
    cond_58 <= (dec_ready_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(166, width: 8)))
    cond_59 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(1, width: 8))) & (decoder[13..11] == lit(4, width: 3)))
    cond_60 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(1, width: 8))) & (decoder[13..11] == lit(6, width: 3)))
    cond_61 <= (dec_ready_2byte_modregrm & (cat(decoder[7..2], lit(0, width: 1), decoder[0]) == lit(32, width: 8)))
    _cond_62_25 = (((decoder[13..11] != lit(0, width: 3)) & (decoder[13..11] != lit(2, width: 3))) & (decoder[13..11] != lit(3, width: 3)))
    cond_62 <= (prefix_group_1_lock | _cond_62_25)
    cond_63 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(1, width: 8))) & (decoder[13..11] == lit(2, width: 3)))
    cond_64 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(1, width: 8))) & (decoder[13..11] == lit(3, width: 3)))
    cond_65 <= (dec_ready_one & (decoder[7..0] == lit(96, width: 8)))
    cond_66 <= (dec_ready_one & (decoder[7..0] == lit(155, width: 8)))
    cond_67 <= (dec_ready_modregrm_one & (cat(decoder[7..3], lit(0, width: 3)) == lit(216, width: 8)))
    cond_68 <= (dec_ready_2byte_modregrm & (decoder[7..4] == lit(9, width: 4)))
    cond_69 <= (dec_ready_2byte_modregrm & (cat(decoder[7..1], lit(0, width: 1)) == lit(176, width: 8)))
    cond_70 <= (dec_ready_one_three & (decoder[7..0] == lit(200, width: 8)))
    _cond_71_26 = ((cat(decoder[7..1], lit(0, width: 1)) == lit(246, width: 8)) & (decoder[13..11] == lit(5, width: 3)))
    cond_71 <= ((dec_ready_modregrm_one & _cond_71_26) | (dec_ready_2byte_modregrm & (decoder[7..0] == lit(175, width: 8))))
    cond_72 <= (dec_ready_modregrm_imm & ((decoder[7..0] == lit(105, width: 8)) | (decoder[7..0] == lit(107, width: 8))))
    cond_73 <= (dec_ready_one & (decoder[7..0] == lit(201, width: 8)))
    cond_74 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(165, width: 8))) | (dec_ready_2byte_modregrm_imm & (decoder[7..0] == lit(164, width: 8))))
    cond_75 <= decoder[0]
    cond_76 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(173, width: 8))) | (dec_ready_2byte_modregrm_imm & (decoder[7..0] == lit(172, width: 8))))
    cond_77 <= (dec_ready_2byte_one & (decoder[7..0] == lit(9, width: 8)))
    cond_78 <= ((dec_ready_one_imm & (decoder[7..6] == lit(0, width: 2))) & (decoder[2..1] == lit(2, width: 2)))
    cond_79 <= ((dec_ready_modregrm_one & (decoder[7..6] == lit(0, width: 2))) & (decoder[2] == lit(0, width: 1)))
    _cond_80_27 = (((decoder[1] == lit(1, width: 1)) | (decoder[15..14] == lit(3, width: 2))) | (decoder[5..3] == lit(7, width: 3)))
    cond_80 <= (prefix_group_1_lock & _cond_80_27)
    cond_81 <= (dec_ready_modregrm_imm & (cat(decoder[7..2], lit(0, width: 2)) == lit(128, width: 8)))
    cond_82 <= (prefix_group_1_lock & ((decoder[13..11] == lit(7, width: 3)) | (decoder[15..14] == lit(3, width: 2))))
    cond_83 <= ((dec_ready_modregrm_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(246, width: 8))) & (decoder[13..11] == lit(4, width: 3)))
    _cond_84_28 = (((decoder[7..0] == lit(224, width: 8)) | (decoder[7..0] == lit(225, width: 8))) | (decoder[7..0] == lit(226, width: 8)))
    cond_84 <= (dec_ready_one_one & _cond_84_28)
    cond_85 <= (dec_ready_one_imm & (cat(decoder[7..1], lit(0, width: 1)) == lit(168, width: 8)))
    cond_86 <= (dec_ready_modregrm_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(132, width: 8)))
    cond_87 <= ((dec_ready_modregrm_imm & (cat(decoder[7..1], lit(0, width: 1)) == lit(246, width: 8))) & (cat(decoder[13..12], lit(0, width: 1)) == lit(0, width: 3)))
    cond_88 <= (dec_ready_2byte_one & (decoder[7..0] == lit(6, width: 8)))
    cond_89 <= ((dec_ready_one & (decoder[7..0] == lit(203, width: 8))) | (dec_ready_one_two & (decoder[7..0] == lit(202, width: 8))))
    cond_90 <= (dec_ready_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(172, width: 8)))
    cond_91 <= (dec_ready_one & (cat(decoder[7..3], lit(0, width: 3)) == lit(144, width: 8)))
    cond_92 <= (dec_ready_modregrm_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(134, width: 8)))
    cond_93 <= (dec_ready_one & (cat(decoder[7..3], lit(0, width: 3)) == lit(80, width: 8)))
    cond_94 <= (dec_ready_one_imm & ((decoder[7..0] == lit(106, width: 8)) | (decoder[7..0] == lit(104, width: 8))))
    cond_95 <= ((dec_ready_modregrm_one & (decoder[7..0] == lit(255, width: 8))) & (decoder[13..11] == lit(6, width: 3)))
    _cond_96_29 = (((decoder[7..0] == lit(204, width: 8)) | (decoder[7..0] == lit(206, width: 8))) | (decoder[7..0] == lit(241, width: 8)))
    cond_96 <= ((dec_ready_one & _cond_96_29) | (dec_ready_one_one & (decoder[7..0] == lit(205, width: 8))))
    cond_97 <= ((decoder[0] ^ decoder[2]) == lit(1, width: 1))
    cond_98 <= (dec_ready_2byte_one & (decoder[7..0] == lit(162, width: 8)))
    cond_99 <= ((dec_ready_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(236, width: 8))) | (dec_ready_one_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(228, width: 8))))
    cond_100 <= decoder[3]
    cond_101 <= (decoder[3] == lit(1, width: 1))
    cond_102 <= ((dec_ready_modregrm_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(246, width: 8))) & (decoder[13..11] == lit(2, width: 3)))
    cond_103 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(0, width: 8))) & (decoder[13..11] == lit(4, width: 3)))
    cond_104 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(0, width: 8))) & (decoder[13..11] == lit(5, width: 3)))
    cond_105 <= (dec_ready_2byte_modregrm & (decoder[7..0] == lit(2, width: 8)))
    cond_106 <= (dec_ready_2byte_modregrm & (decoder[7..0] == lit(3, width: 8)))
    cond_107 <= (dec_ready_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(170, width: 8)))
    cond_108 <= (dec_ready_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(108, width: 8)))
    cond_109 <= (dec_ready_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(110, width: 8)))
    cond_110 <= (dec_ready_one & (decoder[7..0] == lit(156, width: 8)))
    _cond_111_30 = (((decoder[7..0] == lit(234, width: 8)) | (decoder[7..0] == lit(233, width: 8))) | (decoder[7..0] == lit(235, width: 8)))
    cond_111 <= (dec_ready_call_jmp_imm & _cond_111_30)
    cond_112 <= (decoder[3..0] == lit(11, width: 4))
    cond_113 <= ((dec_ready_modregrm_one & (decoder[7..0] == lit(255, width: 8))) & ((decoder[13..11] == lit(4, width: 3)) | (decoder[13..11] == lit(5, width: 3))))
    cond_114 <= (prefix_group_1_lock | ((decoder[13..11] == lit(5, width: 3)) & (decoder[15..14] == lit(3, width: 2))))
    cond_115 <= ((dec_ready_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(238, width: 8))) | (dec_ready_one_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(230, width: 8))))
    cond_116 <= (dec_ready_mem_offset & (cat(decoder[7..2], lit(0, width: 2)) == lit(160, width: 8)))
    cond_117 <= (dec_ready_one_imm & (decoder[7..4] == lit(11, width: 4)))
    cond_118 <= (decoder[3] == lit(0, width: 1))
    cond_119 <= (dec_ready_modregrm_one & (cat(decoder[7..2], lit(0, width: 2)) == lit(136, width: 8)))
    cond_120 <= ((dec_ready_modregrm_imm & (cat(decoder[7..1], lit(0, width: 1)) == lit(198, width: 8))) & (decoder[13..11] == lit(0, width: 3)))
    cond_121 <= (dec_ready_one & (decoder[7..0] == lit(159, width: 8)))
    cond_122 <= (dec_ready_one & (decoder[7..0] == lit(152, width: 8)))
    cond_123 <= (dec_ready_one & (decoder[7..0] == lit(153, width: 8)))
    cond_124 <= (dec_ready_one & (decoder[7..0] == lit(157, width: 8)))
    cond_125 <= (dec_ready_one & (decoder[7..0] == lit(250, width: 8)))
    cond_126 <= (dec_ready_one & (decoder[7..0] == lit(251, width: 8)))
    cond_127 <= (dec_ready_modregrm_one & (decoder[7..0] == lit(98, width: 8)))
    cond_128 <= (dec_ready_one & (decoder[7..0] == lit(214, width: 8)))
    cond_129 <= (dec_ready_modregrm_one & (decoder[7..0] == lit(141, width: 8)))
    cond_130 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(1, width: 8))) & (decoder[13..11] == lit(0, width: 3)))
    cond_131 <= ((dec_ready_2byte_modregrm & (decoder[7..0] == lit(1, width: 8))) & (decoder[13..11] == lit(1, width: 3)))
    cond_132 <= (dec_ready_one & (cat(decoder[7..1], lit(0, width: 1)) == lit(164, width: 8)))
    cond_133 <= (dec_ready_2byte_modregrm & (cat(decoder[7..1], lit(0, width: 1)) == lit(182, width: 8)))
    cond_134 <= (dec_ready_2byte_modregrm & (cat(decoder[7..1], lit(0, width: 1)) == lit(190, width: 8)))
    cond_135 <= (dec_ready_one & (decoder[7..0] == lit(97, width: 8)))
    cond_136 <= (dec_ready_2byte_modregrm & (cat(decoder[7..2], lit(0, width: 1), decoder[0]) == lit(33, width: 8)))
    cond_137 <= (dec_ready_one & (decoder[7..0] == lit(215, width: 8)))
    cond_138 <= (dec_ready_one & (decoder[7..0] == lit(55, width: 8)))
    cond_139 <= (dec_ready_one & (decoder[7..0] == lit(63, width: 8)))
    cond_140 <= (dec_ready_one & (decoder[7..0] == lit(39, width: 8)))
    cond_141 <= (dec_ready_one & (decoder[7..0] == lit(47, width: 8)))
    cond_142 <= (dec_ready_2byte_modregrm & (decoder[7..0] == lit(188, width: 8)))
    cond_143 <= (dec_ready_2byte_modregrm & (decoder[7..0] == lit(189, width: 8)))
    consume_mem_offset <= (cond_116 & (~cond_4))
    _dec_cmd_31 = mux((cond_142 & (~cond_4)), lit(116, width: 7), mux((cond_143 & (~cond_4)), lit(117, width: 7), lit(0, width: 7)))
    _dec_cmd_32 = mux((cond_140 & (~cond_4)), lit(114, width: 7), mux((cond_141 & (~cond_4)), lit(115, width: 7), _dec_cmd_31))
    _dec_cmd_33 = mux((cond_138 & (~cond_4)), lit(112, width: 7), mux((cond_139 & (~cond_4)), lit(113, width: 7), _dec_cmd_32))
    _dec_cmd_34 = mux((cond_136 & (~cond_4)), lit(110, width: 7), mux((cond_137 & (~cond_4)), lit(111, width: 7), _dec_cmd_33))
    _dec_cmd_35 = mux((cond_134 & (~cond_4)), lit(108, width: 7), mux((cond_135 & (~cond_4)), lit(109, width: 7), _dec_cmd_34))
    _dec_cmd_36 = mux((cond_132 & (~cond_4)), lit(106, width: 7), mux((cond_133 & (~cond_4)), lit(107, width: 7), _dec_cmd_35))
    _dec_cmd_37 = mux((cond_130 & (~cond_22)), lit(104, width: 7), mux((cond_131 & (~cond_22)), lit(105, width: 7), _dec_cmd_36))
    _dec_cmd_38 = mux((cond_128 & (~cond_4)), lit(98, width: 7), mux((cond_129 & (~cond_22)), lit(103, width: 7), _dec_cmd_37))
    _dec_cmd_39 = mux((cond_126 & (~cond_4)), lit(96, width: 7), mux((cond_127 & (~cond_22)), lit(97, width: 7), _dec_cmd_38))
    _dec_cmd_40 = mux((cond_124 & (~cond_4)), lit(94, width: 7), mux((cond_125 & (~cond_4)), lit(95, width: 7), _dec_cmd_39))
    _dec_cmd_41 = mux((cond_122 & (~cond_4)), lit(92, width: 7), mux((cond_123 & (~cond_4)), lit(93, width: 7), _dec_cmd_40))
    _dec_cmd_42 = mux((cond_120 & (~cond_4)), lit(90, width: 7), mux((cond_121 & (~cond_4)), lit(91, width: 7), _dec_cmd_41))
    _dec_cmd_43 = mux((cond_117 & (~cond_4)), lit(90, width: 7), mux((cond_119 & (~cond_4)), lit(90, width: 7), _dec_cmd_42))
    _dec_cmd_44 = mux((cond_115 & (~cond_4)), lit(89, width: 7), mux((cond_116 & (~cond_4)), lit(90, width: 7), _dec_cmd_43))
    _dec_cmd_45 = mux((cond_111 & (~cond_4)), lit(87, width: 7), mux((cond_113 & (~cond_114)), lit(87, width: 7), _dec_cmd_44))
    _dec_cmd_46 = mux((cond_109 & (~cond_4)), lit(85, width: 7), mux((cond_110 & (~cond_4)), lit(86, width: 7), _dec_cmd_45))
    _dec_cmd_47 = mux((cond_107 & (~cond_4)), lit(83, width: 7), mux((cond_108 & (~cond_4)), lit(84, width: 7), _dec_cmd_46))
    _dec_cmd_48 = mux((cond_105 & (~cond_14)), lit(79, width: 7), mux((cond_106 & (~cond_14)), lit(80, width: 7), _dec_cmd_47))
    _dec_cmd_49 = mux((cond_103 & (~cond_14)), lit(81, width: 7), mux((cond_104 & (~cond_14)), lit(82, width: 7), _dec_cmd_48))
    _dec_cmd_50 = mux((cond_99 & (~cond_4)), lit(77, width: 7), mux((cond_102 & (~cond_1)), lit(78, width: 7), _dec_cmd_49))
    _dec_cmd_51 = mux((cond_96 & (~cond_4)), lit(75, width: 7), mux((cond_98 & (~cond_4)), lit(76, width: 7), _dec_cmd_50))
    _dec_cmd_52 = mux((cond_94 & (~cond_4)), lit(74, width: 7), mux((cond_95 & (~cond_4)), lit(74, width: 7), _dec_cmd_51))
    _dec_cmd_53 = mux((cond_92 & (~cond_1)), lit(73, width: 7), mux((cond_93 & (~cond_4)), lit(74, width: 7), _dec_cmd_52))
    _dec_cmd_54 = mux((cond_90 & (~cond_4)), lit(72, width: 7), mux((cond_91 & (~cond_4)), lit(73, width: 7), _dec_cmd_53))
    _dec_cmd_55 = mux((cond_88 & (~cond_4)), lit(62, width: 7), mux((cond_89 & (~cond_4)), lit(63, width: 7), _dec_cmd_54))
    _dec_cmd_56 = mux((cond_86 & (~cond_4)), lit(61, width: 7), mux((cond_87 & (~cond_4)), lit(61, width: 7), _dec_cmd_55))
    _dec_cmd_57 = mux((cond_84 & (~cond_4)), lit(60, width: 7), mux((cond_85 & (~cond_4)), lit(61, width: 7), _dec_cmd_56))
    _dec_cmd_58 = mux((cond_81 & (~cond_82)), (lit(64, width: 7) | cat(lit(0, width: 4), decoder[13..11])), mux((cond_83 & (~cond_4)), lit(59, width: 7), _dec_cmd_57))
    _dec_cmd_59 = mux((cond_79 & (~cond_80)), (lit(64, width: 7) | cat(lit(0, width: 4), decoder[5..3])), _dec_cmd_58)
    _dec_cmd_60 = mux((cond_78 & (~cond_4)), (lit(64, width: 7) | cat(lit(0, width: 4), decoder[5..3])), _dec_cmd_59)
    _dec_cmd_61 = mux((cond_76 & (~cond_4)), lit(57, width: 7), mux((cond_77 & (~cond_4)), lit(58, width: 7), _dec_cmd_60))
    _dec_cmd_62 = mux((cond_73 & (~cond_4)), lit(55, width: 7), mux((cond_74 & (~cond_4)), lit(56, width: 7), _dec_cmd_61))
    _dec_cmd_63 = mux((cond_71 & (~cond_4)), lit(54, width: 7), mux((cond_72 & (~cond_4)), lit(54, width: 7), _dec_cmd_62))
    _dec_cmd_64 = mux((cond_69 & (~cond_1)), lit(52, width: 7), mux((cond_70 & (~cond_4)), lit(53, width: 7), _dec_cmd_63))
    _dec_cmd_65 = mux((cond_67 & (~cond_4)), lit(50, width: 7), mux((cond_68 & (~cond_4)), lit(51, width: 7), _dec_cmd_64))
    _dec_cmd_66 = mux((cond_65 & (~cond_4)), lit(49, width: 7), mux((cond_66 & (~cond_4)), lit(50, width: 7), _dec_cmd_65))
    _dec_cmd_67 = mux((cond_63 & (~cond_22)), lit(47, width: 7), mux((cond_64 & (~cond_22)), lit(48, width: 7), _dec_cmd_66))
    _dec_cmd_68 = mux((cond_60 & (~cond_4)), lit(46, width: 7), mux((cond_61 & (~cond_62)), lit(46, width: 7), _dec_cmd_67))
    _dec_cmd_69 = mux((cond_58 & (~cond_4)), lit(45, width: 7), mux((cond_59 & (~cond_4)), lit(46, width: 7), _dec_cmd_68))
    _dec_cmd_70 = mux((cond_55 & (~cond_4)), lit(44, width: 7), mux((cond_57 & (~cond_4)), lit(44, width: 7), _dec_cmd_69))
    _dec_cmd_71 = mux((cond_53 & (~cond_4)), lit(42, width: 7), mux((cond_54 & (~cond_4)), lit(43, width: 7), _dec_cmd_70))
    _dec_cmd_72 = mux((cond_51 & (~cond_4)), lit(41, width: 7), mux((cond_52 & (~cond_4)), lit(41, width: 7), _dec_cmd_71))
    _dec_cmd_73 = mux((cond_48 & (~cond_1)), lit(39, width: 7), mux((cond_49 & (~cond_4)), lit(35, width: 7), _dec_cmd_72))
    _dec_cmd_74 = mux((cond_46 & (~cond_1)), lit(38, width: 7), mux((cond_47 & (~cond_1)), lit(37, width: 7), _dec_cmd_73))
    _dec_cmd_75 = mux((cond_44 & (~cond_4)), lit(34, width: 7), mux((cond_45 & (~cond_4)), lit(36, width: 7), _dec_cmd_74))
    _dec_cmd_76 = mux((cond_42 & (~cond_4)), lit(31, width: 7), mux((cond_43 & (~cond_4)), lit(32, width: 7), _dec_cmd_75))
    _dec_cmd_77 = mux((cond_40 & (~cond_4)), lit(26, width: 7), mux((cond_41 & (~cond_4)), lit(27, width: 7), _dec_cmd_76))
    _dec_cmd_78 = mux((cond_38 & (~cond_4)), lit(24, width: 7), mux((cond_39 & (~cond_4)), lit(25, width: 7), _dec_cmd_77))
    _dec_cmd_79 = mux((cond_36 & (~cond_4)), lit(22, width: 7), mux((cond_37 & (~cond_4)), lit(23, width: 7), _dec_cmd_78))
    _dec_cmd_80 = mux((cond_34 & (~cond_14)), lit(20, width: 7), mux((cond_35 & (~cond_14)), lit(21, width: 7), _dec_cmd_79))
    _dec_cmd_81 = mux((cond_31 & (~cond_22)), lit(18, width: 7), mux((cond_32 & (~cond_33)), lit(19, width: 7), _dec_cmd_80))
    _dec_cmd_82 = mux((cond_29 & (~cond_14)), lit(16, width: 7), mux((cond_30 & (~cond_4)), lit(17, width: 7), _dec_cmd_81))
    _dec_cmd_83 = mux((cond_27 & (~cond_1)), lit(14, width: 7), mux((cond_28 & (~cond_4)), lit(15, width: 7), _dec_cmd_82))
    _dec_cmd_84 = mux((cond_24 & (~cond_4)), lit(13, width: 7), mux((cond_26 & (~cond_4)), lit(14, width: 7), _dec_cmd_83))
    _dec_cmd_85 = mux((cond_21 & (~cond_22)), lit(10, width: 7), mux((cond_23 & (~cond_4)), lit(12, width: 7), _dec_cmd_84))
    _dec_cmd_86 = mux((cond_17 & (~cond_4)), lit(8, width: 7), mux((cond_20 & (~cond_4)), lit(9, width: 7), _dec_cmd_85))
    _dec_cmd_87 = mux((cond_15 & (~cond_14)), lit(6, width: 7), mux((cond_16 & (~cond_1)), lit(7, width: 7), _dec_cmd_86))
    _dec_cmd_88 = mux((cond_11 & (~cond_12)), lit(6, width: 7), mux((cond_13 & (~cond_14)), lit(6, width: 7), _dec_cmd_87))
    _dec_cmd_89 = mux((cond_7 & (~cond_8)), lit(3, width: 7), mux((cond_10 & (~cond_4)), lit(6, width: 7), _dec_cmd_88))
    _dec_cmd_90 = mux((cond_3 & (~cond_4)), lit(2, width: 7), mux((cond_5 & (~cond_4)), lit(3, width: 7), _dec_cmd_89))
    dec_cmd <= mux((cond_0 & (~cond_1)), lit(1, width: 7), _dec_cmd_90)
    _dec_is_complex_91 = mux(((cond_132 & (~cond_4)) & cond_25), lit(1, width: 1), mux((cond_135 & (~cond_4)), lit(1, width: 1), ((cond_136 & (~cond_4)) & cond_56)))
    _dec_is_complex_92 = mux((cond_130 & (~cond_22)), lit(1, width: 1), mux((cond_131 & (~cond_22)), lit(1, width: 1), _dec_is_complex_91))
    _dec_is_complex_93 = mux((cond_124 & (~cond_4)), lit(1, width: 1), mux((cond_127 & (~cond_22)), lit(1, width: 1), _dec_is_complex_92))
    _dec_is_complex_94 = mux((cond_113 & (~cond_114)), lit(1, width: 1), mux((cond_115 & (~cond_4)), lit(1, width: 1), _dec_is_complex_93))
    _dec_is_complex_95 = mux((cond_109 & (~cond_4)), lit(1, width: 1), mux((cond_111 & (~cond_4)), lit(1, width: 1), _dec_is_complex_94))
    _dec_is_complex_96 = mux(((cond_107 & (~cond_4)) & cond_25), lit(1, width: 1), mux((cond_108 & (~cond_4)), lit(1, width: 1), _dec_is_complex_95))
    _dec_is_complex_97 = mux((cond_105 & (~cond_14)), lit(1, width: 1), mux((cond_106 & (~cond_14)), lit(1, width: 1), _dec_is_complex_96))
    _dec_is_complex_98 = mux((cond_103 & (~cond_14)), lit(1, width: 1), mux((cond_104 & (~cond_14)), lit(1, width: 1), _dec_is_complex_97))
    _dec_is_complex_99 = mux((cond_98 & (~cond_4)), lit(1, width: 1), mux((cond_99 & (~cond_4)), lit(1, width: 1), _dec_is_complex_98))
    _dec_is_complex_100 = mux((cond_92 & (~cond_1)), lit(1, width: 1), mux((cond_96 & (~cond_4)), lit(1, width: 1), _dec_is_complex_99))
    _dec_is_complex_101 = mux((cond_89 & (~cond_4)), lit(1, width: 1), mux(((cond_90 & (~cond_4)) & cond_25), lit(1, width: 1), _dec_is_complex_100))
    _dec_is_complex_102 = mux((cond_77 & (~cond_4)), lit(1, width: 1), mux((cond_88 & (~cond_4)), lit(1, width: 1), _dec_is_complex_101))
    _dec_is_complex_103 = mux((cond_65 & (~cond_4)), lit(1, width: 1), mux((cond_70 & (~cond_4)), lit(1, width: 1), _dec_is_complex_102))
    _dec_is_complex_104 = mux((cond_63 & (~cond_22)), lit(1, width: 1), mux((cond_64 & (~cond_22)), lit(1, width: 1), _dec_is_complex_103))
    _dec_is_complex_105 = mux((cond_60 & (~cond_4)), lit(1, width: 1), mux(((cond_61 & (~cond_62)) & cond_56), lit(1, width: 1), _dec_is_complex_104))
    _dec_is_complex_106 = mux((cond_52 & (~cond_4)), lit(1, width: 1), mux((cond_58 & (~cond_4)), lit(1, width: 1), _dec_is_complex_105))
    _dec_is_complex_107 = mux((cond_44 & (~cond_4)), lit(1, width: 1), mux((cond_49 & (~cond_4)), lit(1, width: 1), _dec_is_complex_106))
    _dec_is_complex_108 = mux((cond_34 & (~cond_14)), lit(1, width: 1), mux((cond_35 & (~cond_14)), lit(1, width: 1), _dec_is_complex_107))
    _dec_is_complex_109 = mux((cond_31 & (~cond_22)), lit(1, width: 1), mux((cond_32 & (~cond_33)), lit(1, width: 1), _dec_is_complex_108))
    _dec_is_complex_110 = mux(((cond_24 & (~cond_4)) & cond_25), lit(1, width: 1), mux((cond_28 & (~cond_4)), lit(1, width: 1), _dec_is_complex_109))
    _dec_is_complex_111 = mux((cond_21 & (~cond_22)), lit(1, width: 1), mux((cond_23 & (~cond_4)), lit(1, width: 1), _dec_is_complex_110))
    _dec_is_complex_112 = mux((cond_7 & (~cond_8)), lit(1, width: 1), mux((cond_20 & (~cond_4)), lit(1, width: 1), _dec_is_complex_111))
    dec_is_complex <= mux((cond_0 & (~cond_1)), lit(1, width: 1), mux((cond_5 & (~cond_4)), lit(1, width: 1), _dec_is_complex_112))
    consume_one_two <= mux(((cond_28 & (~cond_4)) & cond_2), lit(1, width: 1), ((cond_89 & (~cond_4)) & cond_2))
    _consume_modregrm_imm_113 = mux((cond_81 & (~cond_82)), lit(1, width: 1), mux((cond_87 & (~cond_4)), lit(1, width: 1), (cond_120 & (~cond_4))))
    _consume_modregrm_imm_114 = mux(((cond_74 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_76 & (~cond_4)) & cond_2), lit(1, width: 1), _consume_modregrm_imm_113))
    _consume_modregrm_imm_115 = mux((cond_57 & (~cond_4)), lit(1, width: 1), mux((cond_72 & (~cond_4)), lit(1, width: 1), _consume_modregrm_imm_114))
    _consume_modregrm_imm_116 = mux(((cond_47 & (~cond_1)) & cond_2), lit(1, width: 1), mux(((cond_48 & (~cond_1)) & cond_2), lit(1, width: 1), _consume_modregrm_imm_115))
    consume_modregrm_imm <= mux(((cond_45 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_46 & (~cond_1)) & cond_2), lit(1, width: 1), _consume_modregrm_imm_116))
    _consume_one_117 = mux((cond_139 & (~cond_4)), lit(1, width: 1), mux((cond_140 & (~cond_4)), lit(1, width: 1), (cond_141 & (~cond_4))))
    _consume_one_118 = mux((cond_137 & (~cond_4)), lit(1, width: 1), mux((cond_138 & (~cond_4)), lit(1, width: 1), _consume_one_117))
    _consume_one_119 = mux((cond_132 & (~cond_4)), lit(1, width: 1), mux((cond_135 & (~cond_4)), lit(1, width: 1), _consume_one_118))
    _consume_one_120 = mux((cond_126 & (~cond_4)), lit(1, width: 1), mux((cond_128 & (~cond_4)), lit(1, width: 1), _consume_one_119))
    _consume_one_121 = mux((cond_124 & (~cond_4)), lit(1, width: 1), mux((cond_125 & (~cond_4)), lit(1, width: 1), _consume_one_120))
    _consume_one_122 = mux((cond_122 & (~cond_4)), lit(1, width: 1), mux((cond_123 & (~cond_4)), lit(1, width: 1), _consume_one_121))
    _consume_one_123 = mux(((cond_115 & (~cond_4)) & cond_101), lit(1, width: 1), mux((cond_121 & (~cond_4)), lit(1, width: 1), _consume_one_122))
    _consume_one_124 = mux((cond_109 & (~cond_4)), lit(1, width: 1), mux((cond_110 & (~cond_4)), lit(1, width: 1), _consume_one_123))
    _consume_one_125 = mux((cond_107 & (~cond_4)), lit(1, width: 1), mux((cond_108 & (~cond_4)), lit(1, width: 1), _consume_one_124))
    _consume_one_126 = mux((cond_98 & (~cond_4)), lit(1, width: 1), mux(((cond_99 & (~cond_4)) & cond_101), lit(1, width: 1), _consume_one_125))
    _consume_one_127 = mux((cond_93 & (~cond_4)), lit(1, width: 1), mux(((cond_96 & (~cond_4)) & cond_97), lit(1, width: 1), _consume_one_126))
    _consume_one_128 = mux((cond_90 & (~cond_4)), lit(1, width: 1), mux((cond_91 & (~cond_4)), lit(1, width: 1), _consume_one_127))
    _consume_one_129 = mux((cond_88 & (~cond_4)), lit(1, width: 1), mux(((cond_89 & (~cond_4)) & (~cond_2)), lit(1, width: 1), _consume_one_128))
    _consume_one_130 = mux((cond_73 & (~cond_4)), lit(1, width: 1), mux((cond_77 & (~cond_4)), lit(1, width: 1), _consume_one_129))
    _consume_one_131 = mux((cond_65 & (~cond_4)), lit(1, width: 1), mux((cond_66 & (~cond_4)), lit(1, width: 1), _consume_one_130))
    _consume_one_132 = mux((cond_51 & (~cond_4)), lit(1, width: 1), mux((cond_58 & (~cond_4)), lit(1, width: 1), _consume_one_131))
    _consume_one_133 = mux((cond_44 & (~cond_4)), lit(1, width: 1), mux((cond_49 & (~cond_4)), lit(1, width: 1), _consume_one_132))
    _consume_one_134 = mux((cond_40 & (~cond_4)), lit(1, width: 1), mux((cond_41 & (~cond_4)), lit(1, width: 1), _consume_one_133))
    _consume_one_135 = mux((cond_38 & (~cond_4)), lit(1, width: 1), mux((cond_39 & (~cond_4)), lit(1, width: 1), _consume_one_134))
    _consume_one_136 = mux((cond_36 & (~cond_4)), lit(1, width: 1), mux((cond_37 & (~cond_4)), lit(1, width: 1), _consume_one_135))
    _consume_one_137 = mux(((cond_28 & (~cond_4)) & (~cond_2)), lit(1, width: 1), mux((cond_30 & (~cond_4)), lit(1, width: 1), _consume_one_136))
    _consume_one_138 = mux((cond_24 & (~cond_4)), lit(1, width: 1), mux((cond_26 & (~cond_4)), lit(1, width: 1), _consume_one_137))
    _consume_one_139 = mux((cond_20 & (~cond_4)), lit(1, width: 1), mux((cond_23 & (~cond_4)), lit(1, width: 1), _consume_one_138))
    consume_one <= mux((cond_10 & (~cond_4)), lit(1, width: 1), _consume_one_139)
    _consume_one_one_140 = mux(((cond_99 & (~cond_4)) & (~cond_101)), lit(1, width: 1), ((cond_115 & (~cond_4)) & (~cond_101)))
    _consume_one_one_141 = mux((cond_84 & (~cond_4)), lit(1, width: 1), mux(((cond_96 & (~cond_4)) & (~cond_97)), lit(1, width: 1), _consume_one_one_140))
    _consume_one_one_142 = mux((cond_42 & (~cond_4)), lit(1, width: 1), mux((cond_43 & (~cond_4)), lit(1, width: 1), _consume_one_one_141))
    consume_one_one <= mux((cond_3 & (~cond_4)), lit(1, width: 1), mux(((cond_17 & (~cond_4)) & (~cond_19)), lit(1, width: 1), _consume_one_one_142))
    _exception_ud_143 = mux((cond_141 & cond_4), lit(1, width: 1), mux((cond_142 & cond_4), lit(1, width: 1), (cond_143 & cond_4)))
    _exception_ud_144 = mux((cond_139 & cond_4), lit(1, width: 1), mux((cond_140 & cond_4), lit(1, width: 1), _exception_ud_143))
    _exception_ud_145 = mux((cond_137 & cond_4), lit(1, width: 1), mux((cond_138 & cond_4), lit(1, width: 1), _exception_ud_144))
    _exception_ud_146 = mux((cond_135 & cond_4), lit(1, width: 1), mux((cond_136 & cond_4), lit(1, width: 1), _exception_ud_145))
    _exception_ud_147 = mux((cond_133 & cond_4), lit(1, width: 1), mux((cond_134 & cond_4), lit(1, width: 1), _exception_ud_146))
    _exception_ud_148 = mux((cond_131 & cond_22), lit(1, width: 1), mux((cond_132 & cond_4), lit(1, width: 1), _exception_ud_147))
    _exception_ud_149 = mux((cond_129 & cond_22), lit(1, width: 1), mux((cond_130 & cond_22), lit(1, width: 1), _exception_ud_148))
    _exception_ud_150 = mux((cond_127 & cond_22), lit(1, width: 1), mux((cond_128 & cond_4), lit(1, width: 1), _exception_ud_149))
    _exception_ud_151 = mux((cond_125 & cond_4), lit(1, width: 1), mux((cond_126 & cond_4), lit(1, width: 1), _exception_ud_150))
    _exception_ud_152 = mux((cond_123 & cond_4), lit(1, width: 1), mux((cond_124 & cond_4), lit(1, width: 1), _exception_ud_151))
    _exception_ud_153 = mux((cond_121 & cond_4), lit(1, width: 1), mux((cond_122 & cond_4), lit(1, width: 1), _exception_ud_152))
    _exception_ud_154 = mux((cond_119 & cond_4), lit(1, width: 1), mux((cond_120 & cond_4), lit(1, width: 1), _exception_ud_153))
    _exception_ud_155 = mux((cond_116 & cond_4), lit(1, width: 1), mux((cond_117 & cond_4), lit(1, width: 1), _exception_ud_154))
    _exception_ud_156 = mux((cond_113 & cond_114), lit(1, width: 1), mux((cond_115 & cond_4), lit(1, width: 1), _exception_ud_155))
    _exception_ud_157 = mux((cond_110 & cond_4), lit(1, width: 1), mux((cond_111 & cond_4), lit(1, width: 1), _exception_ud_156))
    _exception_ud_158 = mux((cond_108 & cond_4), lit(1, width: 1), mux((cond_109 & cond_4), lit(1, width: 1), _exception_ud_157))
    _exception_ud_159 = mux((cond_106 & cond_14), lit(1, width: 1), mux((cond_107 & cond_4), lit(1, width: 1), _exception_ud_158))
    _exception_ud_160 = mux((cond_104 & cond_14), lit(1, width: 1), mux((cond_105 & cond_14), lit(1, width: 1), _exception_ud_159))
    _exception_ud_161 = mux((cond_102 & cond_1), lit(1, width: 1), mux((cond_103 & cond_14), lit(1, width: 1), _exception_ud_160))
    _exception_ud_162 = mux((cond_98 & cond_4), lit(1, width: 1), mux((cond_99 & cond_4), lit(1, width: 1), _exception_ud_161))
    _exception_ud_163 = mux((cond_95 & cond_4), lit(1, width: 1), mux((cond_96 & cond_4), lit(1, width: 1), _exception_ud_162))
    _exception_ud_164 = mux((cond_93 & cond_4), lit(1, width: 1), mux((cond_94 & cond_4), lit(1, width: 1), _exception_ud_163))
    _exception_ud_165 = mux((cond_91 & cond_4), lit(1, width: 1), mux((cond_92 & cond_1), lit(1, width: 1), _exception_ud_164))
    _exception_ud_166 = mux((cond_89 & cond_4), lit(1, width: 1), mux((cond_90 & cond_4), lit(1, width: 1), _exception_ud_165))
    _exception_ud_167 = mux((cond_87 & cond_4), lit(1, width: 1), mux((cond_88 & cond_4), lit(1, width: 1), _exception_ud_166))
    _exception_ud_168 = mux((cond_85 & cond_4), lit(1, width: 1), mux((cond_86 & cond_4), lit(1, width: 1), _exception_ud_167))
    _exception_ud_169 = mux((cond_83 & cond_4), lit(1, width: 1), mux((cond_84 & cond_4), lit(1, width: 1), _exception_ud_168))
    _exception_ud_170 = mux((cond_79 & cond_80), lit(1, width: 1), mux((cond_81 & cond_82), lit(1, width: 1), _exception_ud_169))
    _exception_ud_171 = mux((cond_77 & cond_4), lit(1, width: 1), mux((cond_78 & cond_4), lit(1, width: 1), _exception_ud_170))
    _exception_ud_172 = mux((cond_74 & cond_4), lit(1, width: 1), mux((cond_76 & cond_4), lit(1, width: 1), _exception_ud_171))
    _exception_ud_173 = mux((cond_72 & cond_4), lit(1, width: 1), mux((cond_73 & cond_4), lit(1, width: 1), _exception_ud_172))
    _exception_ud_174 = mux((cond_70 & cond_4), lit(1, width: 1), mux((cond_71 & cond_4), lit(1, width: 1), _exception_ud_173))
    _exception_ud_175 = mux((cond_68 & cond_4), lit(1, width: 1), mux((cond_69 & cond_1), lit(1, width: 1), _exception_ud_174))
    _exception_ud_176 = mux((cond_66 & cond_4), lit(1, width: 1), mux((cond_67 & cond_4), lit(1, width: 1), _exception_ud_175))
    _exception_ud_177 = mux((cond_64 & cond_22), lit(1, width: 1), mux((cond_65 & cond_4), lit(1, width: 1), _exception_ud_176))
    _exception_ud_178 = mux((cond_61 & cond_62), lit(1, width: 1), mux((cond_63 & cond_22), lit(1, width: 1), _exception_ud_177))
    _exception_ud_179 = mux((cond_59 & cond_4), lit(1, width: 1), mux((cond_60 & cond_4), lit(1, width: 1), _exception_ud_178))
    _exception_ud_180 = mux((cond_57 & cond_4), lit(1, width: 1), mux((cond_58 & cond_4), lit(1, width: 1), _exception_ud_179))
    _exception_ud_181 = mux((cond_54 & cond_4), lit(1, width: 1), mux((cond_55 & cond_4), lit(1, width: 1), _exception_ud_180))
    _exception_ud_182 = mux((cond_52 & cond_4), lit(1, width: 1), mux((cond_53 & cond_4), lit(1, width: 1), _exception_ud_181))
    _exception_ud_183 = mux((cond_49 & cond_4), lit(1, width: 1), mux((cond_51 & cond_4), lit(1, width: 1), _exception_ud_182))
    _exception_ud_184 = mux((cond_47 & cond_1), lit(1, width: 1), mux((cond_48 & cond_1), lit(1, width: 1), _exception_ud_183))
    _exception_ud_185 = mux((cond_45 & cond_4), lit(1, width: 1), mux((cond_46 & cond_1), lit(1, width: 1), _exception_ud_184))
    _exception_ud_186 = mux((cond_43 & cond_4), lit(1, width: 1), mux((cond_44 & cond_4), lit(1, width: 1), _exception_ud_185))
    _exception_ud_187 = mux((cond_41 & cond_4), lit(1, width: 1), mux((cond_42 & cond_4), lit(1, width: 1), _exception_ud_186))
    _exception_ud_188 = mux((cond_39 & cond_4), lit(1, width: 1), mux((cond_40 & cond_4), lit(1, width: 1), _exception_ud_187))
    _exception_ud_189 = mux((cond_37 & cond_4), lit(1, width: 1), mux((cond_38 & cond_4), lit(1, width: 1), _exception_ud_188))
    _exception_ud_190 = mux((cond_35 & cond_14), lit(1, width: 1), mux((cond_36 & cond_4), lit(1, width: 1), _exception_ud_189))
    _exception_ud_191 = mux((cond_32 & cond_33), lit(1, width: 1), mux((cond_34 & cond_14), lit(1, width: 1), _exception_ud_190))
    _exception_ud_192 = mux((cond_30 & cond_4), lit(1, width: 1), mux((cond_31 & cond_22), lit(1, width: 1), _exception_ud_191))
    _exception_ud_193 = mux((cond_28 & cond_4), lit(1, width: 1), mux((cond_29 & cond_14), lit(1, width: 1), _exception_ud_192))
    _exception_ud_194 = mux((cond_26 & cond_4), lit(1, width: 1), mux((cond_27 & cond_1), lit(1, width: 1), _exception_ud_193))
    _exception_ud_195 = mux((cond_23 & cond_4), lit(1, width: 1), mux((cond_24 & cond_4), lit(1, width: 1), _exception_ud_194))
    _exception_ud_196 = mux((cond_20 & cond_4), lit(1, width: 1), mux((cond_21 & cond_22), lit(1, width: 1), _exception_ud_195))
    _exception_ud_197 = mux((cond_16 & cond_1), lit(1, width: 1), mux((cond_17 & cond_4), lit(1, width: 1), _exception_ud_196))
    _exception_ud_198 = mux((cond_13 & cond_14), lit(1, width: 1), mux((cond_15 & cond_14), lit(1, width: 1), _exception_ud_197))
    _exception_ud_199 = mux((cond_10 & cond_4), lit(1, width: 1), mux((cond_11 & cond_12), lit(1, width: 1), _exception_ud_198))
    _exception_ud_200 = mux((cond_5 & cond_4), lit(1, width: 1), mux((cond_7 & cond_8), lit(1, width: 1), _exception_ud_199))
    exception_ud <= mux((cond_0 & cond_1), lit(1, width: 1), mux((cond_3 & cond_4), lit(1, width: 1), _exception_ud_200))
    _consume_one_imm_201 = mux((cond_85 & (~cond_4)), lit(1, width: 1), mux((cond_94 & (~cond_4)), lit(1, width: 1), (cond_117 & (~cond_4))))
    consume_one_imm <= mux(((cond_17 & (~cond_4)) & cond_19), lit(1, width: 1), mux((cond_78 & (~cond_4)), lit(1, width: 1), _consume_one_imm_201))
    consume_call_jmp_imm <= mux((cond_5 & (~cond_4)), lit(1, width: 1), (cond_111 & (~cond_4)))
    _consume_modregrm_one_202 = mux((cond_136 & (~cond_4)), lit(1, width: 1), mux((cond_142 & (~cond_4)), lit(1, width: 1), (cond_143 & (~cond_4))))
    _consume_modregrm_one_203 = mux((cond_133 & (~cond_4)), lit(1, width: 1), mux((cond_134 & (~cond_4)), lit(1, width: 1), _consume_modregrm_one_202))
    _consume_modregrm_one_204 = mux((cond_130 & (~cond_22)), lit(1, width: 1), mux((cond_131 & (~cond_22)), lit(1, width: 1), _consume_modregrm_one_203))
    _consume_modregrm_one_205 = mux((cond_127 & (~cond_22)), lit(1, width: 1), mux((cond_129 & (~cond_22)), lit(1, width: 1), _consume_modregrm_one_204))
    _consume_modregrm_one_206 = mux((cond_113 & (~cond_114)), lit(1, width: 1), mux((cond_119 & (~cond_4)), lit(1, width: 1), _consume_modregrm_one_205))
    _consume_modregrm_one_207 = mux((cond_105 & (~cond_14)), lit(1, width: 1), mux((cond_106 & (~cond_14)), lit(1, width: 1), _consume_modregrm_one_206))
    _consume_modregrm_one_208 = mux((cond_103 & (~cond_14)), lit(1, width: 1), mux((cond_104 & (~cond_14)), lit(1, width: 1), _consume_modregrm_one_207))
    _consume_modregrm_one_209 = mux((cond_95 & (~cond_4)), lit(1, width: 1), mux((cond_102 & (~cond_1)), lit(1, width: 1), _consume_modregrm_one_208))
    _consume_modregrm_one_210 = mux((cond_86 & (~cond_4)), lit(1, width: 1), mux((cond_92 & (~cond_1)), lit(1, width: 1), _consume_modregrm_one_209))
    _consume_modregrm_one_211 = mux((cond_79 & (~cond_80)), lit(1, width: 1), mux((cond_83 & (~cond_4)), lit(1, width: 1), _consume_modregrm_one_210))
    _consume_modregrm_one_212 = mux(((cond_74 & (~cond_4)) & (~cond_2)), lit(1, width: 1), mux(((cond_76 & (~cond_4)) & (~cond_2)), lit(1, width: 1), _consume_modregrm_one_211))
    _consume_modregrm_one_213 = mux((cond_69 & (~cond_1)), lit(1, width: 1), mux((cond_71 & (~cond_4)), lit(1, width: 1), _consume_modregrm_one_212))
    _consume_modregrm_one_214 = mux((cond_67 & (~cond_4)), lit(1, width: 1), mux((cond_68 & (~cond_4)), lit(1, width: 1), _consume_modregrm_one_213))
    _consume_modregrm_one_215 = mux((cond_63 & (~cond_22)), lit(1, width: 1), mux((cond_64 & (~cond_22)), lit(1, width: 1), _consume_modregrm_one_214))
    _consume_modregrm_one_216 = mux((cond_60 & (~cond_4)), lit(1, width: 1), mux((cond_61 & (~cond_62)), lit(1, width: 1), _consume_modregrm_one_215))
    _consume_modregrm_one_217 = mux((cond_55 & (~cond_4)), lit(1, width: 1), mux((cond_59 & (~cond_4)), lit(1, width: 1), _consume_modregrm_one_216))
    _consume_modregrm_one_218 = mux((cond_53 & (~cond_4)), lit(1, width: 1), mux((cond_54 & (~cond_4)), lit(1, width: 1), _consume_modregrm_one_217))
    _consume_modregrm_one_219 = mux(((cond_48 & (~cond_1)) & (~cond_2)), lit(1, width: 1), mux((cond_52 & (~cond_4)), lit(1, width: 1), _consume_modregrm_one_218))
    _consume_modregrm_one_220 = mux(((cond_46 & (~cond_1)) & (~cond_2)), lit(1, width: 1), mux(((cond_47 & (~cond_1)) & (~cond_2)), lit(1, width: 1), _consume_modregrm_one_219))
    _consume_modregrm_one_221 = mux((cond_35 & (~cond_14)), lit(1, width: 1), mux(((cond_45 & (~cond_4)) & (~cond_2)), lit(1, width: 1), _consume_modregrm_one_220))
    _consume_modregrm_one_222 = mux((cond_32 & (~cond_33)), lit(1, width: 1), mux((cond_34 & (~cond_14)), lit(1, width: 1), _consume_modregrm_one_221))
    _consume_modregrm_one_223 = mux((cond_29 & (~cond_14)), lit(1, width: 1), mux((cond_31 & (~cond_22)), lit(1, width: 1), _consume_modregrm_one_222))
    _consume_modregrm_one_224 = mux((cond_21 & (~cond_22)), lit(1, width: 1), mux((cond_27 & (~cond_1)), lit(1, width: 1), _consume_modregrm_one_223))
    _consume_modregrm_one_225 = mux((cond_15 & (~cond_14)), lit(1, width: 1), mux((cond_16 & (~cond_1)), lit(1, width: 1), _consume_modregrm_one_224))
    _consume_modregrm_one_226 = mux((cond_11 & (~cond_12)), lit(1, width: 1), mux((cond_13 & (~cond_14)), lit(1, width: 1), _consume_modregrm_one_225))
    consume_modregrm_one <= mux((cond_0 & (~cond_1)), lit(1, width: 1), mux((cond_7 & (~cond_8)), lit(1, width: 1), _consume_modregrm_one_226))
    consume_one_three <= (cond_70 & (~cond_4))
    _dec_is_8bit_227 = mux(((cond_133 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_134 & (~cond_4)) & cond_2), lit(1, width: 1), _consume_one_118))
    _dec_is_8bit_228 = mux(((cond_120 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_132 & (~cond_4)) & cond_2), lit(1, width: 1), _dec_is_8bit_227))
    _dec_is_8bit_229 = mux(((cond_117 & (~cond_4)) & cond_118), lit(1, width: 1), mux(((cond_119 & (~cond_4)) & cond_2), lit(1, width: 1), _dec_is_8bit_228))
    _dec_is_8bit_230 = mux(((cond_115 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_116 & (~cond_4)) & cond_2), lit(1, width: 1), _dec_is_8bit_229))
    _dec_is_8bit_231 = mux(((cond_109 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_111 & (~cond_4)) & cond_112), lit(1, width: 1), _dec_is_8bit_230))
    _dec_is_8bit_232 = mux(((cond_107 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_108 & (~cond_4)) & cond_2), lit(1, width: 1), _dec_is_8bit_231))
    _dec_is_8bit_233 = mux(((cond_99 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_102 & (~cond_1)) & cond_2), lit(1, width: 1), _dec_is_8bit_232))
    _dec_is_8bit_234 = mux(((cond_90 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_92 & (~cond_1)) & cond_2), lit(1, width: 1), _dec_is_8bit_233))
    _dec_is_8bit_235 = mux(((cond_86 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_87 & (~cond_4)) & cond_2), lit(1, width: 1), _dec_is_8bit_234))
    _dec_is_8bit_236 = mux((cond_84 & (~cond_4)), lit(1, width: 1), mux(((cond_85 & (~cond_4)) & cond_2), lit(1, width: 1), _dec_is_8bit_235))
    _dec_is_8bit_237 = mux(((cond_81 & (~cond_82)) & cond_2), lit(1, width: 1), mux(((cond_83 & (~cond_4)) & cond_2), lit(1, width: 1), _dec_is_8bit_236))
    _dec_is_8bit_238 = mux(((cond_78 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_79 & (~cond_80)) & cond_2), lit(1, width: 1), _dec_is_8bit_237))
    _dec_is_8bit_239 = mux(((cond_69 & (~cond_1)) & cond_2), lit(1, width: 1), mux(((cond_71 & (~cond_4)) & cond_2), lit(1, width: 1), _dec_is_8bit_238))
    _dec_is_8bit_240 = mux(((cond_58 & (~cond_4)) & cond_2), lit(1, width: 1), mux((cond_68 & (~cond_4)), lit(1, width: 1), _dec_is_8bit_239))
    _dec_is_8bit_241 = mux(((cond_55 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_57 & (~cond_4)) & cond_2), lit(1, width: 1), _dec_is_8bit_240))
    _dec_is_8bit_242 = mux(((cond_53 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_54 & (~cond_4)) & cond_2), lit(1, width: 1), _dec_is_8bit_241))
    _dec_is_8bit_243 = mux((cond_42 & (~cond_4)), lit(1, width: 1), mux((cond_43 & (~cond_4)), lit(1, width: 1), _dec_is_8bit_242))
    _dec_is_8bit_244 = mux(((cond_24 & (~cond_4)) & cond_2), lit(1, width: 1), mux(((cond_27 & (~cond_1)) & cond_2), lit(1, width: 1), _dec_is_8bit_243))
    _dec_is_8bit_245 = mux(((cond_16 & (~cond_1)) & cond_2), lit(1, width: 1), mux(((cond_17 & (~cond_4)) & cond_18), lit(1, width: 1), _dec_is_8bit_244))
    dec_is_8bit <= mux(((cond_0 & (~cond_1)) & cond_2), lit(1, width: 1), mux((cond_3 & (~cond_4)), lit(1, width: 1), _dec_is_8bit_245))
    _dec_cmdex_246 = case_expr(decoder[1..0], {
      0 => lit(0, width: 4),
      1 => lit(1, width: 4)
    }, default: lit(2, width: 4), width: 4)
    _dec_cmdex_247 = case_expr(decoder[2..0], {
      4 => lit(1, width: 4),
      5 => lit(0, width: 4),
      6 => lit(2, width: 4)
    }, default: lit(3, width: 4), width: 4)
    _dec_cmdex_248 = mux((cond_135 & (~cond_4)), lit(0, width: 4), mux(((cond_136 & (~cond_4)) & cond_56), lit(1, width: 4), lit(0, width: 4)))
    _dec_cmdex_249 = mux((cond_131 & (~cond_22)), lit(0, width: 4), mux((cond_132 & (~cond_4)), lit(0, width: 4), _dec_cmdex_248))
    _dec_cmdex_250 = mux((cond_128 & (~cond_4)), lit(0, width: 4), mux((cond_130 & (~cond_22)), lit(0, width: 4), _dec_cmdex_249))
    _dec_cmdex_251 = mux((cond_124 & (~cond_4)), lit(0, width: 4), mux((cond_127 & (~cond_22)), lit(0, width: 4), _dec_cmdex_250))
    _dec_cmdex_252 = mux((cond_119 & (~cond_4)), lit(1, width: 4), mux((cond_120 & (~cond_4)), lit(2, width: 4), _dec_cmdex_251))
    _dec_cmdex_253 = mux((cond_116 & (~cond_4)), lit(3, width: 4), mux((cond_117 & (~cond_4)), lit(0, width: 4), _dec_cmdex_252))
    _dec_cmdex_254 = mux(((cond_115 & (~cond_4)) & cond_100), lit(1, width: 4), mux(((cond_115 & (~cond_4)) & (~cond_100)), lit(0, width: 4), _dec_cmdex_253))
    _dec_cmdex_255 = mux(((cond_113 & (~cond_114)) & cond_9), lit(0, width: 4), mux(((cond_113 & (~cond_114)) & (~cond_9)), lit(2, width: 4), _dec_cmdex_254))
    _dec_cmdex_256 = mux(((cond_111 & (~cond_4)) & cond_2), lit(3, width: 4), mux(((cond_111 & (~cond_4)) & (~cond_2)), lit(1, width: 4), _dec_cmdex_255))
    _dec_cmdex_257 = mux((cond_108 & (~cond_4)), lit(0, width: 4), mux((cond_109 & (~cond_4)), lit(0, width: 4), _dec_cmdex_256))
    _dec_cmdex_258 = mux((cond_106 & (~cond_14)), lit(0, width: 4), mux((cond_107 & (~cond_4)), lit(0, width: 4), _dec_cmdex_257))
    _dec_cmdex_259 = mux((cond_104 & (~cond_14)), lit(0, width: 4), mux((cond_105 & (~cond_14)), lit(0, width: 4), _dec_cmdex_258))
    _dec_cmdex_260 = mux(((cond_99 & (~cond_4)) & (~cond_100)), lit(0, width: 4), mux((cond_103 & (~cond_14)), lit(0, width: 4), _dec_cmdex_259))
    _dec_cmdex_261 = mux((cond_98 & (~cond_4)), lit(0, width: 4), mux(((cond_99 & (~cond_4)) & cond_100), lit(1, width: 4), _dec_cmdex_260))
    _dec_cmdex_262 = mux((cond_95 & (~cond_4)), lit(3, width: 4), mux((cond_96 & (~cond_4)), _dec_cmdex_247, _dec_cmdex_261))
    _dec_cmdex_263 = mux(((cond_94 & (~cond_4)) & cond_56), lit(1, width: 4), mux(((cond_94 & (~cond_4)) & (~cond_56)), lit(2, width: 4), _dec_cmdex_262))
    _dec_cmdex_264 = mux((cond_92 & (~cond_1)), lit(1, width: 4), mux((cond_93 & (~cond_4)), lit(0, width: 4), _dec_cmdex_263))
    _dec_cmdex_265 = mux((cond_90 & (~cond_4)), lit(0, width: 4), mux((cond_91 & (~cond_4)), lit(0, width: 4), _dec_cmdex_264))
    _dec_cmdex_266 = mux((cond_88 & (~cond_4)), lit(0, width: 4), mux((cond_89 & (~cond_4)), lit(1, width: 4), _dec_cmdex_265))
    _dec_cmdex_267 = mux((cond_86 & (~cond_4)), lit(1, width: 4), mux((cond_87 & (~cond_4)), lit(2, width: 4), _dec_cmdex_266))
    _dec_cmdex_268 = mux((cond_84 & (~cond_4)), _dec_cmdex_246, mux((cond_85 & (~cond_4)), lit(0, width: 4), _dec_cmdex_267))
    _dec_cmdex_269 = mux((cond_79 & (~cond_80)), lit(1, width: 4), mux((cond_81 & (~cond_82)), lit(2, width: 4), _dec_cmdex_268))
    _dec_cmdex_270 = mux((cond_77 & (~cond_4)), lit(0, width: 4), mux((cond_78 & (~cond_4)), lit(0, width: 4), _dec_cmdex_269))
    _dec_cmdex_271 = mux(((cond_76 & (~cond_4)) & cond_75), lit(0, width: 4), mux(((cond_76 & (~cond_4)) & (~cond_75)), lit(1, width: 4), _dec_cmdex_270))
    _dec_cmdex_272 = mux(((cond_74 & (~cond_4)) & cond_75), lit(0, width: 4), mux(((cond_74 & (~cond_4)) & (~cond_75)), lit(1, width: 4), _dec_cmdex_271))
    _dec_cmdex_273 = mux((cond_71 & (~cond_4)), lit(0, width: 4), mux((cond_72 & (~cond_4)), lit(1, width: 4), _dec_cmdex_272))
    _dec_cmdex_274 = mux((cond_67 & (~cond_4)), lit(1, width: 4), mux((cond_70 & (~cond_4)), lit(0, width: 4), _dec_cmdex_273))
    _dec_cmdex_275 = mux((cond_65 & (~cond_4)), lit(0, width: 4), mux((cond_66 & (~cond_4)), lit(0, width: 4), _dec_cmdex_274))
    _dec_cmdex_276 = mux((cond_63 & (~cond_22)), lit(8, width: 4), mux((cond_64 & (~cond_22)), lit(8, width: 4), _dec_cmdex_275))
    _dec_cmdex_277 = mux(((cond_61 & (~cond_62)) & cond_56), lit(4, width: 4), mux(((cond_61 & (~cond_62)) & (~cond_56)), lit(3, width: 4), _dec_cmdex_276))
    _dec_cmdex_278 = mux((cond_59 & (~cond_4)), lit(0, width: 4), mux((cond_60 & (~cond_4)), lit(1, width: 4), _dec_cmdex_277))
    _dec_cmdex_279 = mux((cond_57 & (~cond_4)), lit(2, width: 4), mux((cond_58 & (~cond_4)), lit(0, width: 4), _dec_cmdex_278))
    _dec_cmdex_280 = mux(((cond_55 & (~cond_4)) & cond_56), lit(0, width: 4), mux(((cond_55 & (~cond_4)) & (~cond_56)), lit(1, width: 4), _dec_cmdex_279))
    _dec_cmdex_281 = mux((cond_51 & (~cond_4)), lit(0, width: 4), mux((cond_52 & (~cond_4)), lit(1, width: 4), _dec_cmdex_280))
    _dec_cmdex_282 = mux(((cond_49 & (~cond_4)) & cond_50), lit(0, width: 4), mux(((cond_49 & (~cond_4)) & (~cond_50)), lit(4, width: 4), _dec_cmdex_281))
    _dec_cmdex_283 = mux(((cond_48 & (~cond_1)) & cond_2), lit(0, width: 4), mux(((cond_48 & (~cond_1)) & (~cond_2)), lit(1, width: 4), _dec_cmdex_282))
    _dec_cmdex_284 = mux(((cond_47 & (~cond_1)) & cond_2), lit(0, width: 4), mux(((cond_47 & (~cond_1)) & (~cond_2)), lit(1, width: 4), _dec_cmdex_283))
    _dec_cmdex_285 = mux(((cond_46 & (~cond_1)) & cond_2), lit(0, width: 4), mux(((cond_46 & (~cond_1)) & (~cond_2)), lit(1, width: 4), _dec_cmdex_284))
    _dec_cmdex_286 = mux(((cond_45 & (~cond_4)) & cond_2), lit(0, width: 4), mux(((cond_45 & (~cond_4)) & (~cond_2)), lit(1, width: 4), _dec_cmdex_285))
    _dec_cmdex_287 = mux((cond_35 & (~cond_14)), lit(0, width: 4), mux((cond_44 & (~cond_4)), lit(0, width: 4), _dec_cmdex_286))
    _dec_cmdex_288 = mux((cond_32 & (~cond_33)), lit(0, width: 4), mux((cond_34 & (~cond_14)), lit(0, width: 4), _dec_cmdex_287))
    _dec_cmdex_289 = mux(((cond_28 & (~cond_4)) & (~cond_2)), lit(0, width: 4), mux((cond_31 & (~cond_22)), lit(0, width: 4), _dec_cmdex_288))
    _dec_cmdex_290 = mux((cond_27 & (~cond_1)), (lit(2, width: 4) | cat(lit(0, width: 3), decoder[11])), mux(((cond_28 & (~cond_4)) & cond_2), lit(1, width: 4), _dec_cmdex_289))
    _dec_cmdex_291 = mux((cond_26 & (~cond_4)), (lit(0, width: 4) | cat(lit(0, width: 3), decoder[3])), _dec_cmdex_290)
    _dec_cmdex_292 = mux((cond_23 & (~cond_4)), lit(0, width: 4), mux((cond_24 & (~cond_4)), lit(0, width: 4), _dec_cmdex_291))
    _dec_cmdex_293 = mux((cond_20 & (~cond_4)), lit(0, width: 4), mux((cond_21 & (~cond_22)), lit(0, width: 4), _dec_cmdex_292))
    _dec_cmdex_294 = mux((cond_13 & (~cond_14)), lit(14, width: 4), mux((cond_15 & (~cond_14)), lit(15, width: 4), _dec_cmdex_293))
    _dec_cmdex_295 = mux((cond_11 & (~cond_12)), (lit(8, width: 4) | cat(lit(0, width: 1), decoder[13..11])), _dec_cmdex_294)
    _dec_cmdex_296 = mux((cond_10 & (~cond_4)), (lit(0, width: 4) | cat(lit(0, width: 1), decoder[5..3])), _dec_cmdex_295)
    _dec_cmdex_297 = mux(((cond_7 & (~cond_8)) & cond_9), lit(0, width: 4), mux(((cond_7 & (~cond_8)) & (~cond_9)), lit(2, width: 4), _dec_cmdex_296))
    dec_cmdex <= mux(((cond_5 & (~cond_4)) & cond_6), lit(1, width: 4), mux(((cond_5 & (~cond_4)) & (~cond_6)), lit(3, width: 4), _dec_cmdex_297))
  end
end
