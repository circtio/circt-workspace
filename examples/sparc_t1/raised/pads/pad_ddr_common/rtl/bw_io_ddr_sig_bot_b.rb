# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_ddr_sig_bot_b.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_ddr_sig_bot_b.v:22 (fixed configuration)
class BwIoDdrSigBotB < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_ddr_sig_bot_b"
  end

  input :vrefcode_i_l, width: 8
  input :vrefcode_i_r, width: 8
  input :serial_in, width: 72
  input :afo, width: 72
  output :serial_out, width: 72
  input :ps_select_i_r
  output :afi, width: 72
  input :spare_ddr_data, width: 8
  input :spare_ddr_pin_in, width: 8
  output :spare_ddr_pin_out, width: 8
  output :spare_ddr_pin_oe, width: 8
  output :spare_ddr_pin_invalid, width: 8
  input :test_mode_i_l
  input :testmode_l_i_r
  input :test_mode_i_r
  input :bypass_enable_i_l
  input :bypass_enable_i_r
  input :ps_select_i_l
  output :update_dr_o_l
  output :shift_dr_o_l
  output :clock_dr_o_l
  output :hiz_n_o_l
  output :bypass_enable_o_l
  output :ps_select_o_r
  output :mode_ctrl_o_r
  output :update_dr_o_r
  input :se_i_r
  input :mode_ctrl_i_r
  input :clock_dr_i_r
  output :mode_ctrl_o_l
  input :hiz_n_i_r
  input :update_dr_i_r
  input :cbu_i_r, width: 8
  input :cbd_i_r, width: 8
  output :shift_dr_o_r
  input :dram_io_drive_enable_i_r
  output :clock_dr_o_r
  output :hiz_n_o_r
  output :ps_select_o_l
  input :rclk
  input :testmode_l_i_l
  input :dram_io_ptr_clk_inv_i_l, width: 2
  input :burst_length_four_i_l
  input :dram_io_pad_enable_i_l
  output :arst_l_out
  input :dram_io_drive_enable_i_l
  input :rst_l_i_l
  input :arst_l_i_l
  input :lpf_code_i_l, width: 5
  input :strobe_i_l
  input :pad_pos_cnt_i_l, width: 2
  input :dram_io_channel_disabled_i_l
  input :pad_neg_cnt_i_l, width: 2
  input :dram_io_drive_data_i_l
  input :dram_io_channel_disabled_i_r
  input :dram_io_write_en_l
  input :dram_io_data_out_pin_63
  input :dram_io_data_out_pin_62
  input :dram_io_data_out_pin_61
  input :dram_io_data_out_pin_60
  input :dram_io_data_out_pin_59
  input :dram_io_data_out_pin_58
  input :dram_io_data_out_pin_57
  input :dram_io_data_out_pin_56
  input :dram_io_data_out_pin_55
  input :dram_io_data_out_pin_54
  input :dram_io_data_out_pin_53
  input :dram_io_data_out_pin_52
  input :dram_io_data_out_pin_51
  input :dram_io_data_out_pin_50
  input :dram_io_data_out_pin_49
  input :dram_io_data_out_pin_48
  input :dram_io_data_out_pin_47
  input :dram_io_data_out_pin_46
  input :dram_io_data_out_pin_45
  input :dram_io_data_out_pin_44
  input :dram_io_data_out_pin_43
  input :dram_io_data_out_pin_42
  input :dram_io_data_out_pin_41
  input :dram_io_data_out_pin_40
  input :dram_io_data_out_pin_39
  input :dram_io_data_out_pin_38
  input :dram_io_data_out_pin_37
  input :dram_io_data_out_pin_36
  input :dram_io_data_out_pin_35
  input :dram_io_data_out_pin_34
  input :dram_io_data_out_pin_33
  input :dram_io_data_out_pin_32
  output :io_dram_data_in_pin_255
  output :io_dram_data_in_pin_254
  output :io_dram_data_in_pin_253
  output :io_dram_data_in_pin_252
  output :io_dram_data_in_pin_251
  output :io_dram_data_in_pin_250
  output :io_dram_data_in_pin_249
  output :io_dram_data_in_pin_248
  output :io_dram_data_in_pin_247
  output :io_dram_data_in_pin_246
  output :io_dram_data_in_pin_245
  output :io_dram_data_in_pin_244
  output :io_dram_data_in_pin_243
  output :io_dram_data_in_pin_242
  output :io_dram_data_in_pin_241
  output :io_dram_data_in_pin_240
  output :io_dram_data_in_pin_239
  output :io_dram_data_in_pin_238
  output :io_dram_data_in_pin_237
  output :io_dram_data_in_pin_236
  output :io_dram_data_in_pin_235
  output :io_dram_data_in_pin_234
  output :io_dram_data_in_pin_233
  output :io_dram_data_in_pin_232
  output :io_dram_data_in_pin_231
  output :io_dram_data_in_pin_230
  output :io_dram_data_in_pin_229
  output :io_dram_data_in_pin_228
  output :io_dram_data_in_pin_227
  output :io_dram_data_in_pin_226
  output :io_dram_data_in_pin_225
  output :io_dram_data_in_pin_224
  input :dram_io_cas_l
  input :dram_cs_l_in, width: 4
  output :dram_cs_l_out, width: 4
  output :dram_cs_l_oe, width: 4
  output :dram_cs_l_invalid, width: 4
  input :dram_we_l_in
  output :dram_we_l_out
  output :dram_we_l_oe
  output :dram_we_l_invalid
  input :dram_cas_l_in
  output :dram_cas_l_out
  output :dram_cas_l_oe
  output :dram_cas_l_invalid
  input :dram_dq_pin_127_in
  output :dram_dq_pin_127_out
  output :dram_dq_pin_127_oe
  output :dram_dq_pin_127_invalid
  input :dram_dq_pin_126_in
  output :dram_dq_pin_126_out
  output :dram_dq_pin_126_oe
  output :dram_dq_pin_126_invalid
  input :dram_dq_pin_125_in
  output :dram_dq_pin_125_out
  output :dram_dq_pin_125_oe
  output :dram_dq_pin_125_invalid
  input :dram_dq_pin_124_in
  output :dram_dq_pin_124_out
  output :dram_dq_pin_124_oe
  output :dram_dq_pin_124_invalid
  input :dram_dq_pin_123_in
  output :dram_dq_pin_123_out
  output :dram_dq_pin_123_oe
  output :dram_dq_pin_123_invalid
  input :dram_dq_pin_122_in
  output :dram_dq_pin_122_out
  output :dram_dq_pin_122_oe
  output :dram_dq_pin_122_invalid
  input :dram_dq_pin_121_in
  output :dram_dq_pin_121_out
  output :dram_dq_pin_121_oe
  output :dram_dq_pin_121_invalid
  input :dram_dq_pin_120_in
  output :dram_dq_pin_120_out
  output :dram_dq_pin_120_oe
  output :dram_dq_pin_120_invalid
  input :dram_dq_pin_119_in
  output :dram_dq_pin_119_out
  output :dram_dq_pin_119_oe
  output :dram_dq_pin_119_invalid
  input :dram_dq_pin_118_in
  output :dram_dq_pin_118_out
  output :dram_dq_pin_118_oe
  output :dram_dq_pin_118_invalid
  input :dram_dq_pin_117_in
  output :dram_dq_pin_117_out
  output :dram_dq_pin_117_oe
  output :dram_dq_pin_117_invalid
  input :dram_dq_pin_116_in
  output :dram_dq_pin_116_out
  output :dram_dq_pin_116_oe
  output :dram_dq_pin_116_invalid
  input :dram_dq_pin_115_in
  output :dram_dq_pin_115_out
  output :dram_dq_pin_115_oe
  output :dram_dq_pin_115_invalid
  input :dram_dq_pin_114_in
  output :dram_dq_pin_114_out
  output :dram_dq_pin_114_oe
  output :dram_dq_pin_114_invalid
  input :dram_dq_pin_113_in
  output :dram_dq_pin_113_out
  output :dram_dq_pin_113_oe
  output :dram_dq_pin_113_invalid
  input :dram_dq_pin_112_in
  output :dram_dq_pin_112_out
  output :dram_dq_pin_112_oe
  output :dram_dq_pin_112_invalid
  input :dram_dq_pin_111_in
  output :dram_dq_pin_111_out
  output :dram_dq_pin_111_oe
  output :dram_dq_pin_111_invalid
  input :dram_dq_pin_110_in
  output :dram_dq_pin_110_out
  output :dram_dq_pin_110_oe
  output :dram_dq_pin_110_invalid
  input :dram_dq_pin_109_in
  output :dram_dq_pin_109_out
  output :dram_dq_pin_109_oe
  output :dram_dq_pin_109_invalid
  input :dram_dq_pin_108_in
  output :dram_dq_pin_108_out
  output :dram_dq_pin_108_oe
  output :dram_dq_pin_108_invalid
  input :dram_dq_pin_107_in
  output :dram_dq_pin_107_out
  output :dram_dq_pin_107_oe
  output :dram_dq_pin_107_invalid
  input :dram_dq_pin_106_in
  output :dram_dq_pin_106_out
  output :dram_dq_pin_106_oe
  output :dram_dq_pin_106_invalid
  input :dram_dq_pin_105_in
  output :dram_dq_pin_105_out
  output :dram_dq_pin_105_oe
  output :dram_dq_pin_105_invalid
  input :dram_dq_pin_104_in
  output :dram_dq_pin_104_out
  output :dram_dq_pin_104_oe
  output :dram_dq_pin_104_invalid
  input :dram_dq_pin_103_in
  output :dram_dq_pin_103_out
  output :dram_dq_pin_103_oe
  output :dram_dq_pin_103_invalid
  input :dram_dq_pin_102_in
  output :dram_dq_pin_102_out
  output :dram_dq_pin_102_oe
  output :dram_dq_pin_102_invalid
  input :dram_dq_pin_101_in
  output :dram_dq_pin_101_out
  output :dram_dq_pin_101_oe
  output :dram_dq_pin_101_invalid
  input :dram_dq_pin_100_in
  output :dram_dq_pin_100_out
  output :dram_dq_pin_100_oe
  output :dram_dq_pin_100_invalid
  input :dram_dq_pin_99_in
  output :dram_dq_pin_99_out
  output :dram_dq_pin_99_oe
  output :dram_dq_pin_99_invalid
  input :dram_dq_pin_98_in
  output :dram_dq_pin_98_out
  output :dram_dq_pin_98_oe
  output :dram_dq_pin_98_invalid
  input :dram_dq_pin_97_in
  output :dram_dq_pin_97_out
  output :dram_dq_pin_97_oe
  output :dram_dq_pin_97_invalid
  input :dram_dq_pin_96_in
  output :dram_dq_pin_96_out
  output :dram_dq_pin_96_oe
  output :dram_dq_pin_96_invalid
  input :cbu_i_l, width: 8
  input :dram_io_data_out_pin_287
  input :dram_io_data_out_pin_286
  input :dram_io_data_out_pin_285
  input :dram_io_data_out_pin_284
  input :dram_io_data_out_pin_283
  input :dram_io_data_out_pin_282
  input :dram_io_data_out_pin_281
  input :dram_io_data_out_pin_280
  input :dram_io_data_out_pin_143
  input :dram_io_data_out_pin_142
  input :dram_io_data_out_pin_141
  input :dram_io_data_out_pin_140
  input :dram_io_data_out_pin_139
  input :dram_io_data_out_pin_138
  input :dram_io_data_out_pin_137
  input :dram_io_data_out_pin_136
  output :io_dram_ecc_in_pin_31
  output :io_dram_ecc_in_pin_30
  output :io_dram_ecc_in_pin_29
  output :io_dram_ecc_in_pin_28
  output :io_dram_ecc_in_pin_27
  output :io_dram_ecc_in_pin_26
  output :io_dram_ecc_in_pin_25
  output :io_dram_ecc_in_pin_24
  output :io_dram_ecc_in_pin_15
  output :io_dram_ecc_in_pin_14
  output :io_dram_ecc_in_pin_13
  output :io_dram_ecc_in_pin_12
  output :io_dram_ecc_in_pin_11
  output :io_dram_ecc_in_pin_10
  output :io_dram_ecc_in_pin_9
  output :io_dram_ecc_in_pin_8
  input :dram_cb_in, width: 8
  output :dram_cb_out, width: 8
  output :dram_cb_oe, width: 8
  output :dram_cb_invalid, width: 8
  input :dram_io_data_out_pin_127
  input :dram_io_data_out_pin_126
  input :dram_io_data_out_pin_125
  input :dram_io_data_out_pin_124
  input :dram_io_data_out_pin_123
  input :dram_io_data_out_pin_122
  input :dram_io_data_out_pin_121
  input :dram_io_data_out_pin_120
  input :dram_io_data_out_pin_119
  input :dram_io_data_out_pin_118
  input :dram_io_data_out_pin_117
  input :dram_io_data_out_pin_116
  input :dram_io_data_out_pin_115
  input :dram_io_data_out_pin_114
  input :dram_io_data_out_pin_113
  input :dram_io_data_out_pin_112
  input :dram_io_data_out_pin_111
  input :dram_io_data_out_pin_110
  input :dram_io_data_out_pin_109
  input :dram_io_data_out_pin_108
  input :dram_io_data_out_pin_107
  input :dram_io_data_out_pin_106
  input :dram_io_data_out_pin_105
  input :dram_io_data_out_pin_104
  input :dram_io_data_out_pin_103
  input :dram_io_data_out_pin_102
  input :dram_io_data_out_pin_101
  input :dram_io_data_out_pin_100
  input :dram_io_data_out_pin_99
  input :dram_io_data_out_pin_98
  input :dram_io_data_out_pin_97
  input :dram_io_data_out_pin_96
  input :pad_neg_cnt_i_r, width: 2
  output :io_dram_data_in_pin_191
  output :io_dram_data_in_pin_190
  output :io_dram_data_in_pin_189
  output :io_dram_data_in_pin_188
  output :io_dram_data_in_pin_187
  output :io_dram_data_in_pin_186
  output :io_dram_data_in_pin_185
  output :io_dram_data_in_pin_184
  output :io_dram_data_in_pin_183
  output :io_dram_data_in_pin_182
  output :io_dram_data_in_pin_181
  output :io_dram_data_in_pin_180
  output :io_dram_data_in_pin_179
  output :io_dram_data_in_pin_178
  output :io_dram_data_in_pin_177
  output :io_dram_data_in_pin_176
  output :io_dram_data_in_pin_175
  output :io_dram_data_in_pin_174
  output :io_dram_data_in_pin_173
  output :io_dram_data_in_pin_172
  output :io_dram_data_in_pin_171
  output :io_dram_data_in_pin_170
  output :io_dram_data_in_pin_169
  output :io_dram_data_in_pin_168
  output :io_dram_data_in_pin_167
  output :io_dram_data_in_pin_166
  output :io_dram_data_in_pin_165
  output :io_dram_data_in_pin_164
  output :io_dram_data_in_pin_163
  output :io_dram_data_in_pin_162
  output :io_dram_data_in_pin_161
  output :io_dram_data_in_pin_160
  input :rst_l_i_r
  input :arst_l_i_r
  output :io_dram_data_in_pin_127
  output :io_dram_data_in_pin_126
  output :io_dram_data_in_pin_125
  output :io_dram_data_in_pin_124
  output :io_dram_data_in_pin_123
  output :io_dram_data_in_pin_122
  output :io_dram_data_in_pin_121
  output :io_dram_data_in_pin_120
  output :io_dram_data_in_pin_119
  output :io_dram_data_in_pin_118
  output :io_dram_data_in_pin_117
  output :io_dram_data_in_pin_116
  output :io_dram_data_in_pin_115
  output :io_dram_data_in_pin_114
  output :io_dram_data_in_pin_113
  output :io_dram_data_in_pin_112
  output :io_dram_data_in_pin_111
  output :io_dram_data_in_pin_110
  output :io_dram_data_in_pin_109
  output :io_dram_data_in_pin_108
  output :io_dram_data_in_pin_107
  output :io_dram_data_in_pin_106
  output :io_dram_data_in_pin_105
  output :io_dram_data_in_pin_104
  output :io_dram_data_in_pin_103
  output :io_dram_data_in_pin_102
  output :io_dram_data_in_pin_101
  output :io_dram_data_in_pin_100
  output :io_dram_data_in_pin_99
  output :io_dram_data_in_pin_98
  output :io_dram_data_in_pin_97
  output :io_dram_data_in_pin_96
  input :pad_clk_si
  input :dram_ras_l_in
  output :dram_ras_l_out
  output :dram_ras_l_oe
  output :dram_ras_l_invalid
  input :dram_io_pad_enable_i_r
  input :dram_io_data_out_pin_271
  input :dram_io_data_out_pin_270
  input :dram_io_data_out_pin_269
  input :dram_io_data_out_pin_268
  input :dram_io_data_out_pin_267
  input :dram_io_data_out_pin_266
  input :dram_io_data_out_pin_265
  input :dram_io_data_out_pin_264
  input :dram_io_data_out_pin_263
  input :dram_io_data_out_pin_262
  input :dram_io_data_out_pin_261
  input :dram_io_data_out_pin_260
  input :dram_io_data_out_pin_259
  input :dram_io_data_out_pin_258
  input :dram_io_data_out_pin_257
  input :dram_io_data_out_pin_256
  input :dram_io_data_out_pin_255
  input :dram_io_data_out_pin_254
  input :dram_io_data_out_pin_253
  input :dram_io_data_out_pin_252
  input :dram_io_data_out_pin_251
  input :dram_io_data_out_pin_250
  input :dram_io_data_out_pin_249
  input :dram_io_data_out_pin_248
  input :dram_io_data_out_pin_247
  input :dram_io_data_out_pin_246
  input :dram_io_data_out_pin_245
  input :dram_io_data_out_pin_244
  input :dram_io_data_out_pin_243
  input :dram_io_data_out_pin_242
  input :dram_io_data_out_pin_241
  input :dram_io_data_out_pin_240
  input :mode_ctrl_i_l
  input :dram_dqs_pin_7_in
  output :dram_dqs_pin_7_out
  output :dram_dqs_pin_7_oe
  output :dram_dqs_pin_7_invalid
  output :dram_dqs_pin_7_delay_src
  input :dram_dqs_pin_7_delayed
  input :dram_dqs_pin_6_in
  output :dram_dqs_pin_6_out
  output :dram_dqs_pin_6_oe
  output :dram_dqs_pin_6_invalid
  output :dram_dqs_pin_6_delay_src
  input :dram_dqs_pin_6_delayed
  input :dram_dqs_pin_5_in
  output :dram_dqs_pin_5_out
  output :dram_dqs_pin_5_oe
  output :dram_dqs_pin_5_invalid
  output :dram_dqs_pin_5_delay_src
  input :dram_dqs_pin_5_delayed
  input :dram_dqs_pin_4_in
  output :dram_dqs_pin_4_out
  output :dram_dqs_pin_4_oe
  output :dram_dqs_pin_4_invalid
  output :dram_dqs_pin_4_delay_src
  input :dram_dqs_pin_4_delayed
  input :bsi
  output :bso
  input :dram_io_bank, width: 2
  input :dram_addr_in
  output :dram_addr_out
  output :dram_addr_oe
  output :dram_addr_invalid
  input :burst_length_four_i_r
  input :lpf_code_i_r, width: 5
  input :strobe_i_r
  input :update_dr_i_l
  input :hiz_n_i_l
  input :clock_dr_i_l
  input :shift_dr_i_l
  input :se_i_l
  output :pad_clk_so
  input :cbd_i_l, width: 8
  input :dram_io_ptr_clk_inv_i_r, width: 2
  input :dram_io_ras_l
  input :dram_io_cs_l, width: 4
  input :dram_ba_in, width: 2
  output :dram_ba_out, width: 2
  output :dram_ba_oe, width: 2
  output :dram_ba_invalid, width: 2
  input :dram_dq_pin_63_in
  output :dram_dq_pin_63_out
  output :dram_dq_pin_63_oe
  output :dram_dq_pin_63_invalid
  input :dram_dq_pin_62_in
  output :dram_dq_pin_62_out
  output :dram_dq_pin_62_oe
  output :dram_dq_pin_62_invalid
  input :dram_dq_pin_61_in
  output :dram_dq_pin_61_out
  output :dram_dq_pin_61_oe
  output :dram_dq_pin_61_invalid
  input :dram_dq_pin_60_in
  output :dram_dq_pin_60_out
  output :dram_dq_pin_60_oe
  output :dram_dq_pin_60_invalid
  input :dram_dq_pin_59_in
  output :dram_dq_pin_59_out
  output :dram_dq_pin_59_oe
  output :dram_dq_pin_59_invalid
  input :dram_dq_pin_58_in
  output :dram_dq_pin_58_out
  output :dram_dq_pin_58_oe
  output :dram_dq_pin_58_invalid
  input :dram_dq_pin_57_in
  output :dram_dq_pin_57_out
  output :dram_dq_pin_57_oe
  output :dram_dq_pin_57_invalid
  input :dram_dq_pin_56_in
  output :dram_dq_pin_56_out
  output :dram_dq_pin_56_oe
  output :dram_dq_pin_56_invalid
  input :dram_dq_pin_55_in
  output :dram_dq_pin_55_out
  output :dram_dq_pin_55_oe
  output :dram_dq_pin_55_invalid
  input :dram_dq_pin_54_in
  output :dram_dq_pin_54_out
  output :dram_dq_pin_54_oe
  output :dram_dq_pin_54_invalid
  input :dram_dq_pin_53_in
  output :dram_dq_pin_53_out
  output :dram_dq_pin_53_oe
  output :dram_dq_pin_53_invalid
  input :dram_dq_pin_52_in
  output :dram_dq_pin_52_out
  output :dram_dq_pin_52_oe
  output :dram_dq_pin_52_invalid
  input :dram_dq_pin_51_in
  output :dram_dq_pin_51_out
  output :dram_dq_pin_51_oe
  output :dram_dq_pin_51_invalid
  input :dram_dq_pin_50_in
  output :dram_dq_pin_50_out
  output :dram_dq_pin_50_oe
  output :dram_dq_pin_50_invalid
  input :dram_dq_pin_49_in
  output :dram_dq_pin_49_out
  output :dram_dq_pin_49_oe
  output :dram_dq_pin_49_invalid
  input :dram_dq_pin_48_in
  output :dram_dq_pin_48_out
  output :dram_dq_pin_48_oe
  output :dram_dq_pin_48_invalid
  input :dram_dq_pin_47_in
  output :dram_dq_pin_47_out
  output :dram_dq_pin_47_oe
  output :dram_dq_pin_47_invalid
  input :dram_dq_pin_46_in
  output :dram_dq_pin_46_out
  output :dram_dq_pin_46_oe
  output :dram_dq_pin_46_invalid
  input :dram_dq_pin_45_in
  output :dram_dq_pin_45_out
  output :dram_dq_pin_45_oe
  output :dram_dq_pin_45_invalid
  input :dram_dq_pin_44_in
  output :dram_dq_pin_44_out
  output :dram_dq_pin_44_oe
  output :dram_dq_pin_44_invalid
  input :dram_dq_pin_43_in
  output :dram_dq_pin_43_out
  output :dram_dq_pin_43_oe
  output :dram_dq_pin_43_invalid
  input :dram_dq_pin_42_in
  output :dram_dq_pin_42_out
  output :dram_dq_pin_42_oe
  output :dram_dq_pin_42_invalid
  input :dram_dq_pin_41_in
  output :dram_dq_pin_41_out
  output :dram_dq_pin_41_oe
  output :dram_dq_pin_41_invalid
  input :dram_dq_pin_40_in
  output :dram_dq_pin_40_out
  output :dram_dq_pin_40_oe
  output :dram_dq_pin_40_invalid
  input :dram_dq_pin_39_in
  output :dram_dq_pin_39_out
  output :dram_dq_pin_39_oe
  output :dram_dq_pin_39_invalid
  input :dram_dq_pin_38_in
  output :dram_dq_pin_38_out
  output :dram_dq_pin_38_oe
  output :dram_dq_pin_38_invalid
  input :dram_dq_pin_37_in
  output :dram_dq_pin_37_out
  output :dram_dq_pin_37_oe
  output :dram_dq_pin_37_invalid
  input :dram_dq_pin_36_in
  output :dram_dq_pin_36_out
  output :dram_dq_pin_36_oe
  output :dram_dq_pin_36_invalid
  input :dram_dq_pin_35_in
  output :dram_dq_pin_35_out
  output :dram_dq_pin_35_oe
  output :dram_dq_pin_35_invalid
  input :dram_dq_pin_34_in
  output :dram_dq_pin_34_out
  output :dram_dq_pin_34_oe
  output :dram_dq_pin_34_invalid
  input :dram_dq_pin_33_in
  output :dram_dq_pin_33_out
  output :dram_dq_pin_33_oe
  output :dram_dq_pin_33_invalid
  input :dram_dq_pin_32_in
  output :dram_dq_pin_32_out
  output :dram_dq_pin_32_oe
  output :dram_dq_pin_32_invalid
  input :dram_dqs_pin_35_in
  output :dram_dqs_pin_35_out
  output :dram_dqs_pin_35_oe
  output :dram_dqs_pin_35_invalid
  output :dram_dqs_pin_35_delay_src
  input :dram_dqs_pin_35_delayed
  input :dram_dqs_pin_34_in
  output :dram_dqs_pin_34_out
  output :dram_dqs_pin_34_oe
  output :dram_dqs_pin_34_invalid
  output :dram_dqs_pin_34_delay_src
  input :dram_dqs_pin_34_delayed
  input :dram_dqs_pin_33_in
  output :dram_dqs_pin_33_out
  output :dram_dqs_pin_33_oe
  output :dram_dqs_pin_33_invalid
  output :dram_dqs_pin_33_delay_src
  input :dram_dqs_pin_33_delayed
  input :dram_dqs_pin_32_in
  output :dram_dqs_pin_32_out
  output :dram_dqs_pin_32_oe
  output :dram_dqs_pin_32_invalid
  output :dram_dqs_pin_32_delay_src
  input :dram_dqs_pin_32_delayed
  input :dram_dqs_pin_31_in
  output :dram_dqs_pin_31_out
  output :dram_dqs_pin_31_oe
  output :dram_dqs_pin_31_invalid
  output :dram_dqs_pin_31_delay_src
  input :dram_dqs_pin_31_delayed
  input :dram_io_addr
  input :dram_dqs_pin_16_in
  output :dram_dqs_pin_16_out
  output :dram_dqs_pin_16_oe
  output :dram_dqs_pin_16_invalid
  output :dram_dqs_pin_16_delay_src
  input :dram_dqs_pin_16_delayed
  input :dram_dqs_pin_15_in
  output :dram_dqs_pin_15_out
  output :dram_dqs_pin_15_oe
  output :dram_dqs_pin_15_invalid
  output :dram_dqs_pin_15_delay_src
  input :dram_dqs_pin_15_delayed
  input :dram_dqs_pin_14_in
  output :dram_dqs_pin_14_out
  output :dram_dqs_pin_14_oe
  output :dram_dqs_pin_14_invalid
  output :dram_dqs_pin_14_delay_src
  input :dram_dqs_pin_14_delayed
  input :dram_dqs_pin_13_in
  output :dram_dqs_pin_13_out
  output :dram_dqs_pin_13_oe
  output :dram_dqs_pin_13_invalid
  output :dram_dqs_pin_13_delay_src
  input :dram_dqs_pin_13_delayed
  input :dram_dqs_pin_26_in
  output :dram_dqs_pin_26_out
  output :dram_dqs_pin_26_oe
  output :dram_dqs_pin_26_invalid
  output :dram_dqs_pin_26_delay_src
  input :dram_dqs_pin_26_delayed
  input :dram_dqs_pin_25_in
  output :dram_dqs_pin_25_out
  output :dram_dqs_pin_25_oe
  output :dram_dqs_pin_25_invalid
  output :dram_dqs_pin_25_delay_src
  input :dram_dqs_pin_25_delayed
  input :dram_dqs_pin_24_in
  output :dram_dqs_pin_24_out
  output :dram_dqs_pin_24_oe
  output :dram_dqs_pin_24_invalid
  output :dram_dqs_pin_24_delay_src
  input :dram_dqs_pin_24_delayed
  input :dram_dqs_pin_23_in
  output :dram_dqs_pin_23_out
  output :dram_dqs_pin_23_oe
  output :dram_dqs_pin_23_invalid
  output :dram_dqs_pin_23_delay_src
  input :dram_dqs_pin_23_delayed
  input :dram_dqs_pin_22_in
  output :dram_dqs_pin_22_out
  output :dram_dqs_pin_22_oe
  output :dram_dqs_pin_22_invalid
  output :dram_dqs_pin_22_delay_src
  input :dram_dqs_pin_22_delayed
  input :pad_pos_cnt_i_r, width: 2
  input :dram_io_drive_data_i_r
  input :shift_dr_i_r
  output :bypass_enable_o_r
  input :vdd_h
  output :io_dram_data_in_pin_63
  output :io_dram_data_in_pin_62
  output :io_dram_data_in_pin_61
  output :io_dram_data_in_pin_60
  output :io_dram_data_in_pin_59
  output :io_dram_data_in_pin_58
  output :io_dram_data_in_pin_57
  output :io_dram_data_in_pin_56
  output :io_dram_data_in_pin_55
  output :io_dram_data_in_pin_54
  output :io_dram_data_in_pin_53
  output :io_dram_data_in_pin_52
  output :io_dram_data_in_pin_51
  output :io_dram_data_in_pin_50
  output :io_dram_data_in_pin_49
  output :io_dram_data_in_pin_48
  output :io_dram_data_in_pin_47
  output :io_dram_data_in_pin_46
  output :io_dram_data_in_pin_45
  output :io_dram_data_in_pin_44
  output :io_dram_data_in_pin_43
  output :io_dram_data_in_pin_42
  output :io_dram_data_in_pin_41
  output :io_dram_data_in_pin_40
  output :io_dram_data_in_pin_39
  output :io_dram_data_in_pin_38
  output :io_dram_data_in_pin_37
  output :io_dram_data_in_pin_36
  output :io_dram_data_in_pin_35
  output :io_dram_data_in_pin_34
  output :io_dram_data_in_pin_33
  output :io_dram_data_in_pin_32
  input :dram_io_data_out_pin_207
  input :dram_io_data_out_pin_206
  input :dram_io_data_out_pin_205
  input :dram_io_data_out_pin_204
  input :dram_io_data_out_pin_203
  input :dram_io_data_out_pin_202
  input :dram_io_data_out_pin_201
  input :dram_io_data_out_pin_200
  input :dram_io_data_out_pin_199
  input :dram_io_data_out_pin_198
  input :dram_io_data_out_pin_197
  input :dram_io_data_out_pin_196
  input :dram_io_data_out_pin_195
  input :dram_io_data_out_pin_194
  input :dram_io_data_out_pin_193
  input :dram_io_data_out_pin_192
  input :dram_io_data_out_pin_191
  input :dram_io_data_out_pin_190
  input :dram_io_data_out_pin_189
  input :dram_io_data_out_pin_188
  input :dram_io_data_out_pin_187
  input :dram_io_data_out_pin_186
  input :dram_io_data_out_pin_185
  input :dram_io_data_out_pin_184
  input :dram_io_data_out_pin_183
  input :dram_io_data_out_pin_182
  input :dram_io_data_out_pin_181
  input :dram_io_data_out_pin_180
  input :dram_io_data_out_pin_179
  input :dram_io_data_out_pin_178
  input :dram_io_data_out_pin_177
  input :dram_io_data_out_pin_176

  wire :spare_ddr_pin, width: 8
  wire :dram_cs_l, width: 4
  wire :dram_cb, width: 8
  wire :dram_addr
  wire :dram_ba, width: 2
  wire :dram_we_l
  wire :dram_cas_l
  wire :dram_dq_pin_127
  wire :dram_dq_pin_126
  wire :dram_dq_pin_125
  wire :dram_dq_pin_124
  wire :dram_dq_pin_123
  wire :dram_dq_pin_122
  wire :dram_dq_pin_121
  wire :dram_dq_pin_120
  wire :dram_dq_pin_119
  wire :dram_dq_pin_118
  wire :dram_dq_pin_117
  wire :dram_dq_pin_116
  wire :dram_dq_pin_115
  wire :dram_dq_pin_114
  wire :dram_dq_pin_113
  wire :dram_dq_pin_112
  wire :dram_dq_pin_111
  wire :dram_dq_pin_110
  wire :dram_dq_pin_109
  wire :dram_dq_pin_108
  wire :dram_dq_pin_107
  wire :dram_dq_pin_106
  wire :dram_dq_pin_105
  wire :dram_dq_pin_104
  wire :dram_dq_pin_103
  wire :dram_dq_pin_102
  wire :dram_dq_pin_101
  wire :dram_dq_pin_100
  wire :dram_dq_pin_99
  wire :dram_dq_pin_98
  wire :dram_dq_pin_97
  wire :dram_dq_pin_96
  wire :dram_ras_l
  wire :dram_dqs_pin_7
  wire :dram_dqs_pin_6
  wire :dram_dqs_pin_5
  wire :dram_dqs_pin_4
  wire :dram_dq_pin_63
  wire :dram_dq_pin_62
  wire :dram_dq_pin_61
  wire :dram_dq_pin_60
  wire :dram_dq_pin_59
  wire :dram_dq_pin_58
  wire :dram_dq_pin_57
  wire :dram_dq_pin_56
  wire :dram_dq_pin_55
  wire :dram_dq_pin_54
  wire :dram_dq_pin_53
  wire :dram_dq_pin_52
  wire :dram_dq_pin_51
  wire :dram_dq_pin_50
  wire :dram_dq_pin_49
  wire :dram_dq_pin_48
  wire :dram_dq_pin_47
  wire :dram_dq_pin_46
  wire :dram_dq_pin_45
  wire :dram_dq_pin_44
  wire :dram_dq_pin_43
  wire :dram_dq_pin_42
  wire :dram_dq_pin_41
  wire :dram_dq_pin_40
  wire :dram_dq_pin_39
  wire :dram_dq_pin_38
  wire :dram_dq_pin_37
  wire :dram_dq_pin_36
  wire :dram_dq_pin_35
  wire :dram_dq_pin_34
  wire :dram_dq_pin_33
  wire :dram_dq_pin_32
  wire :dram_dqs_pin_35
  wire :dram_dqs_pin_34
  wire :dram_dqs_pin_33
  wire :dram_dqs_pin_32
  wire :dram_dqs_pin_31
  wire :dram_dqs_pin_16
  wire :dram_dqs_pin_15
  wire :dram_dqs_pin_14
  wire :dram_dqs_pin_13
  wire :dram_dqs_pin_26
  wire :dram_dqs_pin_25
  wire :dram_dqs_pin_24
  wire :dram_dqs_pin_23
  wire :dram_dqs_pin_22
  wire :net0933, width: 8
  wire :net0934, width: 8
  wire :net0601, width: 8
  wire :net0680, width: 8
  wire :net0324, width: 8
  wire :net1106, width: 8
  wire :net0643, width: 8
  wire :net0331, width: 8
  wire :net1118, width: 2
  wire :net1290, width: 8
  wire :net0326, width: 8
  wire :net997, width: 8
  wire :net857, width: 8
  wire :net856, width: 8
  wire :net0644, width: 8
  wire :net1016, width: 2
  wire :net0338, width: 8
  wire :net0373, width: 2
  wire :net0557, width: 2
  wire :net0402, width: 2
  wire :net1167, width: 8
  wire :net1122, width: 8
  wire :net1163, width: 2
  wire :net0309, width: 8
  wire :net872, width: 8
  wire :net863, width: 2
  wire :net0527, width: 8
  wire :net0390, width: 5
  wire :net0629, width: 8
  wire :net0565, width: 5
  wire :net0731, width: 8
  wire :net1277, width: 5
  wire :net0578, width: 8
  wire :net0317, width: 8
  wire :net981, width: 8
  wire :net1007, width: 5
  wire :net1042, width: 8
  wire :net0399, width: 5
  wire :net0833, width: 8
  wire :net1107, width: 8
  wire :net1145, width: 8
  wire :net0602, width: 8
  wire :net0509, width: 2
  wire :net0558, width: 2
  wire :net1155, width: 5
  wire :net0517, width: 5
  wire :net868, width: 2
  wire :net0407, width: 2
  wire :net966, width: 2
  wire :net1286, width: 2
  wire :net1158, width: 2
  wire :net1164, width: 2
  wire :net1029, width: 5
  wire :net1038, width: 2
  wire :net1136, width: 2
  wire :net1103, width: 5
  wire :net1097, width: 2
  wire :net0371, width: 2
  wire :net0381, width: 2
  wire :net0408, width: 2
  wire :net977, width: 5
  wire :net1090, width: 2
  wire :net848, width: 2
  wire :net1015, width: 2
  wire :net0562, width: 2
  wire :net964, width: 2
  wire :net1280, width: 2
  wire :net0510, width: 2
  wire :net0514, width: 2
  wire :net1264, width: 2
  wire :net875
  wire :net973
  wire :net1291
  wire :net1096
  wire :net0370
  wire :net1115
  wire :net974
  wire :net1017
  wire :net1293
  wire :net0372
  wire :net1294
  wire :net879
  wire :net0374
  wire :net1296
  wire :net0375
  wire :net0552
  wire :net0377
  wire :net0555
  wire :net0556
  wire :net1121
  wire :net1023
  wire :net0559
  wire :net982
  wire :net1025
  wire :net983
  wire :net0380
  wire :net1125
  wire :net1027
  wire :net1028
  wire :net0400
  wire :net0401
  wire :net1128
  wire :net0560
  wire :net0403
  wire :net0404
  wire :net0561
  wire :net0386
  wire :net0387
  wire :net0406
  wire :net0563
  wire :net0388
  wire :net0564
  wire :net0389
  wire :net0409
  wire :net0566
  wire :net1171
  wire :net991
  wire :net1270
  wire :net1271
  wire :net994
  wire :net1272
  wire :net1273
  wire :net1274
  wire :net1275
  wire :net999
  wire :net1278
  wire :net1279
  wire :net0831
  wire :net1001
  wire :net0832
  wire :net1100
  wire :net1002
  wire :net0735
  wire :bso0_bsi1
  wire :net1101
  wire :net1003
  wire :net0736
  wire :net0639
  wire :net1004
  wire :bso2_bsi3
  wire :net1104
  wire :net1281
  wire :net1006
  wire :net1008
  wire :net1284
  wire :net1089
  wire :net0640
  wire :net1287
  wire :net0543
  wire :net0544
  wire :net0368
  wire :net0369
  wire :net1150
  wire :net1151
  wire :net1154
  wire :net1254
  wire :net837
  wire :net1156
  wire :net0511
  wire :net1157
  wire :net0512
  wire :net0591
  wire :net839
  wire :net1159
  wire :net0513
  wire :net1257
  wire :net0592
  wire :net0515
  wire :pad_clk_so1_si2
  wire :net1259
  wire :net0516
  wire :net0518
  wire :pad_clk_so2_si3
  wire :net1160
  wire :net843
  wire :net1260
  wire :net844
  wire :net846
  wire :net847
  wire :net1166
  wire :pad_clk_so0_si1
  wire :net1266
  wire :net1169
  wire :net1030
  wire :net850
  wire :net1130
  wire :net1033
  wire :net852
  wire :net1036
  wire :net1134
  wire :net0410
  wire :pad_clk_so3_si4
  wire :net1137
  wire :net858
  wire :net0393
  wire :net0413
  wire :net0394
  wire :net0414
  wire :net0415
  wire :net0416
  wire :net0397
  wire :net0495
  wire :net0417
  wire :net0496
  wire :net0398
  wire :net0418
  wire :net0419
  wire :net862
  wire :net1043
  wire :bso1_bsi2
  wire :net1143
  wire :net1045
  wire :net1144
  wire :net963
  wire :net1046
  wire :net865
  wire :net1047
  wire :bso3_bsi4
  wire :net1049
  wire :net967
  wire :net0879
  wire :net968
  wire :net1149
  wire :net0504
  wire :net870
  wire :net0507
  wire :net0783
  wire :net871
  wire :net0508
  wire :net0784
  wire :net0687
  wire :net971
  wire :net0884
  wire :net0688
  wire :I0_serial_in, width: 16
  wire :I0_afo, width: 16
  wire :I0_serial_out, width: 16
  wire :I0_afi, width: 16
  wire :I0_vrefcode_i_l, width: 8
  wire :I0_vrefcode_i_r, width: 8
  wire :I0_data_neg, width: 16
  wire :I0_data_pos, width: 16
  wire :I0_io_dram_data_in, width: 16
  wire :I0_io_dram_data_in_hi, width: 16
  wire :I0_dq_pad_in, width: 16
  wire :I0_dq_pad_out, width: 16
  wire :I0_dq_pad_oe, width: 16
  wire :I0_dq_pad_invalid, width: 16
  wire :I0_lpf_code_i_r, width: 5
  wire :I0_dram_io_ptr_clk_inv_i_r, width: 2
  wire :I0_pad_pos_cnt_i_r, width: 2
  wire :I0_pad_neg_cnt_i_r, width: 2
  wire :I0_cbu_i_r, width: 8
  wire :I0_cbd_i_r, width: 8
  wire :I0_dqs_pad_in, width: 4
  wire :I0_dqs_pad_out, width: 4
  wire :I0_dqs_pad_oe, width: 4
  wire :I0_dqs_pad_invalid, width: 4
  wire :I0_dqs_pad_delay_src, width: 4
  wire :I0_dqs_pad_delayed, width: 4
  wire :I0_ctl_pad_0_out
  wire :I0_ctl_pad_0_oe
  wire :I0_ctl_pad_0_invalid
  wire :I0_ctl_pad_1_in
  wire :I0_ctl_pad_1_out
  wire :I0_ctl_pad_1_oe
  wire :I0_ctl_pad_1_invalid
  wire :I0_ctl_pad_2_in
  wire :I0_ctl_pad_2_out
  wire :I0_ctl_pad_2_oe
  wire :I0_ctl_pad_2_invalid
  wire :I0_ctl_data_1
  wire :I0_ctl_data_2
  wire :I0_lpf_code_i_l, width: 5
  wire :I0_dram_io_ptr_clk_inv_i_l, width: 2
  wire :I0_pad_pos_cnt_i_l, width: 2
  wire :I0_pad_neg_cnt_i_l, width: 2
  wire :I0_cbu_i_l, width: 8
  wire :I0_cbd_i_l, width: 8
  wire :I1_serial_in, width: 16
  wire :I1_afo, width: 16
  wire :I1_serial_out, width: 16
  wire :I1_afi, width: 16
  wire :I1_vrefcode_i_l, width: 8
  wire :I1_vrefcode_i_r, width: 8
  wire :I1_data_neg, width: 16
  wire :I1_data_pos, width: 16
  wire :I1_io_dram_data_in, width: 16
  wire :I1_io_dram_data_in_hi, width: 16
  wire :I1_dq_pad_in, width: 16
  wire :I1_dq_pad_out, width: 16
  wire :I1_dq_pad_oe, width: 16
  wire :I1_dq_pad_invalid, width: 16
  wire :I1_lpf_code_i_r, width: 5
  wire :I1_dram_io_ptr_clk_inv_i_r, width: 2
  wire :I1_pad_pos_cnt_i_r, width: 2
  wire :I1_pad_neg_cnt_i_r, width: 2
  wire :I1_cbu_i_r, width: 8
  wire :I1_cbd_i_r, width: 8
  wire :I1_dqs_pad_in, width: 4
  wire :I1_dqs_pad_out, width: 4
  wire :I1_dqs_pad_oe, width: 4
  wire :I1_dqs_pad_invalid, width: 4
  wire :I1_dqs_pad_delay_src, width: 4
  wire :I1_dqs_pad_delayed, width: 4
  wire :I1_ctl_pad_0_in
  wire :I1_ctl_pad_0_out
  wire :I1_ctl_pad_0_oe
  wire :I1_ctl_pad_0_invalid
  wire :I1_ctl_pad_3_in
  wire :I1_ctl_pad_3_out
  wire :I1_ctl_pad_3_oe
  wire :I1_ctl_pad_3_invalid
  wire :I1_ctl_data_0
  wire :I1_ctl_data_3
  wire :I1_lpf_code_i_l, width: 5
  wire :I1_dram_io_ptr_clk_inv_i_l, width: 2
  wire :I1_pad_pos_cnt_i_l, width: 2
  wire :I1_pad_neg_cnt_i_l, width: 2
  wire :I1_cbu_i_l, width: 8
  wire :I1_cbd_i_l, width: 8
  wire :I2_serial_in, width: 16
  wire :I2_afo, width: 16
  wire :I2_serial_out, width: 16
  wire :I2_afi, width: 16
  wire :I2_vrefcode_i_l, width: 8
  wire :I2_vrefcode_i_r, width: 8
  wire :I2_data_neg, width: 16
  wire :I2_data_pos, width: 16
  wire :I2_io_dram_data_in, width: 16
  wire :I2_io_dram_data_in_hi, width: 16
  wire :I2_dq_pad_in, width: 16
  wire :I2_dq_pad_out, width: 16
  wire :I2_dq_pad_oe, width: 16
  wire :I2_dq_pad_invalid, width: 16
  wire :I2_lpf_code_i_r, width: 5
  wire :I2_dram_io_ptr_clk_inv_i_r, width: 2
  wire :I2_pad_pos_cnt_i_r, width: 2
  wire :I2_pad_neg_cnt_i_r, width: 2
  wire :I2_cbu_i_r, width: 8
  wire :I2_cbd_i_r, width: 8
  wire :I2_dqs_pad_in, width: 4
  wire :I2_dqs_pad_out, width: 4
  wire :I2_dqs_pad_oe, width: 4
  wire :I2_dqs_pad_invalid, width: 4
  wire :I2_dqs_pad_delay_src, width: 4
  wire :I2_dqs_pad_delayed, width: 4
  wire :I2_ctl_pad_0_in
  wire :I2_ctl_pad_0_out
  wire :I2_ctl_pad_0_oe
  wire :I2_ctl_pad_0_invalid
  wire :I2_ctl_pad_1_in
  wire :I2_ctl_pad_1_out
  wire :I2_ctl_pad_1_oe
  wire :I2_ctl_pad_1_invalid
  wire :I2_ctl_pad_3_in
  wire :I2_ctl_pad_3_out
  wire :I2_ctl_pad_3_oe
  wire :I2_ctl_pad_3_invalid
  wire :I2_ctl_pad_2_in
  wire :I2_ctl_pad_2_out
  wire :I2_ctl_pad_2_oe
  wire :I2_ctl_pad_2_invalid
  wire :I2_ctl_data_0
  wire :I2_ctl_data_1
  wire :I2_ctl_data_2
  wire :I2_ctl_data_3
  wire :I2_lpf_code_i_l, width: 5
  wire :I2_dram_io_ptr_clk_inv_i_l, width: 2
  wire :I2_pad_pos_cnt_i_l, width: 2
  wire :I2_pad_neg_cnt_i_l, width: 2
  wire :I2_cbu_i_l, width: 8
  wire :I2_cbd_i_l, width: 8
  wire :I3_serial_in, width: 16
  wire :I3_afo, width: 16
  wire :I3_serial_out, width: 16
  wire :I3_afi, width: 16
  wire :I3_vrefcode_i_l, width: 8
  wire :I3_vrefcode_i_r, width: 8
  wire :I3_data_neg, width: 16
  wire :I3_data_pos, width: 16
  wire :I3_io_dram_data_in, width: 16
  wire :I3_io_dram_data_in_hi, width: 16
  wire :I3_dq_pad_in, width: 16
  wire :I3_dq_pad_out, width: 16
  wire :I3_dq_pad_oe, width: 16
  wire :I3_dq_pad_invalid, width: 16
  wire :I3_lpf_code_i_r, width: 5
  wire :I3_dram_io_ptr_clk_inv_i_r, width: 2
  wire :I3_pad_pos_cnt_i_r, width: 2
  wire :I3_pad_neg_cnt_i_r, width: 2
  wire :I3_cbu_i_r, width: 8
  wire :I3_cbd_i_r, width: 8
  wire :I3_dqs_pad_in, width: 4
  wire :I3_dqs_pad_out, width: 4
  wire :I3_dqs_pad_oe, width: 4
  wire :I3_dqs_pad_invalid, width: 4
  wire :I3_dqs_pad_delay_src, width: 4
  wire :I3_dqs_pad_delayed, width: 4
  wire :I3_ctl_pad_0_in
  wire :I3_ctl_pad_0_out
  wire :I3_ctl_pad_0_oe
  wire :I3_ctl_pad_0_invalid
  wire :I3_ctl_pad_1_in
  wire :I3_ctl_pad_1_out
  wire :I3_ctl_pad_1_oe
  wire :I3_ctl_pad_1_invalid
  wire :I3_ctl_pad_3_in
  wire :I3_ctl_pad_3_out
  wire :I3_ctl_pad_3_oe
  wire :I3_ctl_pad_3_invalid
  wire :I3_ctl_pad_2_in
  wire :I3_ctl_pad_2_out
  wire :I3_ctl_pad_2_oe
  wire :I3_ctl_pad_2_invalid
  wire :I3_ctl_data_0
  wire :I3_ctl_data_1
  wire :I3_ctl_data_2
  wire :I3_ctl_data_3
  wire :I3_lpf_code_i_l, width: 5
  wire :I3_dram_io_ptr_clk_inv_i_l, width: 2
  wire :I3_pad_pos_cnt_i_l, width: 2
  wire :I3_pad_neg_cnt_i_l, width: 2
  wire :I3_cbu_i_l, width: 8
  wire :I3_cbd_i_l, width: 8
  wire :I358_out14, width: 8
  wire :I358_out13, width: 8
  wire :I358_out10, width: 2
  wire :I358_out9, width: 2
  wire :I358_out4, width: 2
  wire :I358_out1, width: 5
  wire :I358_out25, width: 8
  wire :I359_out14, width: 8
  wire :I359_out13, width: 8
  wire :I359_out10, width: 2
  wire :I359_out9, width: 2
  wire :I359_out4, width: 2
  wire :I359_out1, width: 5
  wire :I359_out25, width: 8
  wire :I277_out14, width: 8
  wire :I277_out13, width: 8
  wire :I277_out10, width: 2
  wire :I277_out9, width: 2
  wire :I277_out4, width: 2
  wire :I277_in14, width: 8
  wire :I277_in13, width: 8
  wire :I277_out1, width: 5
  wire :I277_in10, width: 2
  wire :I277_out25, width: 8
  wire :I277_in25, width: 8
  wire :I277_in1, width: 5
  wire :I277_in4, width: 2
  wire :I277_in9, width: 2
  wire :I278_out14, width: 8
  wire :I278_out13, width: 8
  wire :I278_out10, width: 2
  wire :I278_out9, width: 2
  wire :I278_out4, width: 2
  wire :I278_in14, width: 8
  wire :I278_in13, width: 8
  wire :I278_out1, width: 5
  wire :I278_in10, width: 2
  wire :I278_out25, width: 8
  wire :I278_in25, width: 8
  wire :I278_in1, width: 5
  wire :I278_in4, width: 2
  wire :I278_in9, width: 2
  wire :I279_out14, width: 8
  wire :I279_out13, width: 8
  wire :I279_out10, width: 2
  wire :I279_out9, width: 2
  wire :I279_out4, width: 2
  wire :I279_in14, width: 8
  wire :I279_in13, width: 8
  wire :I279_out1, width: 5
  wire :I279_in10, width: 2
  wire :I279_out25, width: 8
  wire :I279_in25, width: 8
  wire :I279_in1, width: 5
  wire :I279_in4, width: 2
  wire :I279_in9, width: 2
  wire :I181_serial_out, width: 8
  wire :I181_serial_in, width: 8
  wire :I181_afo, width: 8
  wire :I181_async_pad_0_in
  wire :I181_async_pad_0_out
  wire :I181_async_pad_0_oe
  wire :I181_async_pad_0_invalid
  wire :I181_async_pad_1_in
  wire :I181_async_pad_1_out
  wire :I181_async_pad_1_oe
  wire :I181_async_pad_1_invalid
  wire :I181_afi, width: 8
  wire :I181_vrefcode_i_l, width: 8
  wire :I181_vrefcode_i_r, width: 8
  wire :I181_dq_pad_out, width: 8
  wire :I181_dq_pad_oe, width: 8
  wire :I181_dq_pad_invalid, width: 8
  wire :I181_io_dram_data_in, width: 8
  wire :I181_io_dram_data_in_hi, width: 8
  wire :I181_data_neg, width: 8
  wire :I181_data_pos, width: 8
  wire :I181_dqs_pad_in, width: 2
  wire :I181_dqs_pad_out, width: 2
  wire :I181_dqs_pad_oe, width: 2
  wire :I181_dqs_pad_invalid, width: 2
  wire :I181_dqs_pad_delay_src, width: 2
  wire :I181_dqs_pad_delayed, width: 2
  wire :I181_ctl_data_0
  wire :I181_lpf_code_i_r, width: 5
  wire :I181_dram_io_ptr_clk_inv_i_r, width: 2
  wire :I181_pad_pos_cnt_i_r, width: 2
  wire :I181_pad_neg_cnt_i_r, width: 2
  wire :I181_cbu_i_r, width: 8
  wire :I181_cbd_i_r, width: 8
  wire :I181_lpf_code_i_l, width: 5
  wire :I181_dram_io_ptr_clk_inv_i_l, width: 2
  wire :I181_ctl_data_1
  wire :I181_pad_pos_cnt_i_l, width: 2
  wire :I181_pad_neg_cnt_i_l, width: 2
  wire :I181_cbu_i_l, width: 8
  wire :I181_cbd_i_l, width: 8
  wire :I280_out14, width: 8
  wire :I280_out13, width: 8
  wire :I280_out10, width: 2
  wire :I280_out9, width: 2
  wire :I280_out4, width: 2
  wire :I280_in14, width: 8
  wire :I280_in13, width: 8
  wire :I280_out1, width: 5
  wire :I280_in10, width: 2
  wire :I280_out25, width: 8
  wire :I280_in25, width: 8
  wire :I280_in1, width: 5
  wire :I280_in4, width: 2
  wire :I280_in9, width: 2
  wire :I281_out14, width: 8
  wire :I281_out13, width: 8
  wire :I281_out10, width: 2
  wire :I281_out9, width: 2
  wire :I281_out4, width: 2
  wire :I281_in14, width: 8
  wire :I281_in13, width: 8
  wire :I281_out1, width: 5
  wire :I281_in10, width: 2
  wire :I281_out25, width: 8
  wire :I281_in25, width: 8
  wire :I281_in1, width: 5
  wire :I281_in4, width: 2
  wire :I281_in9, width: 2
  wire :I282_out14, width: 8
  wire :I282_out13, width: 8
  wire :I282_out10, width: 2
  wire :I282_out9, width: 2
  wire :I282_out4, width: 2
  wire :I282_in14, width: 8
  wire :I282_in13, width: 8
  wire :I282_out1, width: 5
  wire :I282_in10, width: 2
  wire :I282_out25, width: 8
  wire :I282_in25, width: 8
  wire :I282_in1, width: 5
  wire :I282_in4, width: 2
  wire :I282_in9, width: 2
  wire :I283_out14, width: 8
  wire :I283_out13, width: 8
  wire :I283_out10, width: 2
  wire :I283_out9, width: 2
  wire :I283_out4, width: 2
  wire :I283_in14, width: 8
  wire :I283_in13, width: 8
  wire :I283_out1, width: 5
  wire :I283_in10, width: 2
  wire :I283_out25, width: 8
  wire :I283_in25, width: 8
  wire :I283_in1, width: 5
  wire :I283_in4, width: 2
  wire :I283_in9, width: 2
  wire :I284_out14, width: 8
  wire :I284_out13, width: 8
  wire :I284_out10, width: 2
  wire :I284_out9, width: 2
  wire :I284_out4, width: 2
  wire :I284_in14, width: 8
  wire :I284_in13, width: 8
  wire :I284_out1, width: 5
  wire :I284_in10, width: 2
  wire :I284_out25, width: 8
  wire :I284_in25, width: 8
  wire :I284_in1, width: 5
  wire :I284_in4, width: 2
  wire :I284_in9, width: 2
  wire :net0317_0_0
  wire :net0317_1_1
  wire :net0317_2_2
  wire :net0317_3_3
  wire :net0317_4_4
  wire :net0317_5_5
  wire :net0317_6_6
  wire :net0317_7_7
  wire :net0324_0_0
  wire :net0324_1_1
  wire :net0324_2_2
  wire :net0324_3_3
  wire :net0324_4_4
  wire :net0324_5_5
  wire :net0324_6_6
  wire :net0324_7_7
  wire :net0509_0_0
  wire :net0509_1_1
  wire :net0510_0_0
  wire :net0510_1_1
  wire :net0514_0_0
  wire :net0514_1_1
  wire :net0517_0_0
  wire :net0517_1_1
  wire :net0517_2_2
  wire :net0517_3_3
  wire :net0517_4_4
  wire :net0527_0_0
  wire :net0527_1_1
  wire :net0527_2_2
  wire :net0527_3_3
  wire :net0527_4_4
  wire :net0527_5_5
  wire :net0527_6_6
  wire :net0527_7_7
  wire :net0326_0_0
  wire :net0326_1_1
  wire :net0326_2_2
  wire :net0326_3_3
  wire :net0326_4_4
  wire :net0326_5_5
  wire :net0326_6_6
  wire :net0326_7_7
  wire :net0309_0_0
  wire :net0309_1_1
  wire :net0309_2_2
  wire :net0309_3_3
  wire :net0309_4_4
  wire :net0309_5_5
  wire :net0309_6_6
  wire :net0309_7_7
  wire :net0557_0_0
  wire :net0557_1_1
  wire :net0558_0_0
  wire :net0558_1_1
  wire :net0562_0_0
  wire :net0562_1_1
  wire :net0565_0_0
  wire :net0565_1_1
  wire :net0565_2_2
  wire :net0565_3_3
  wire :net0565_4_4
  wire :net0578_0_0
  wire :net0578_1_1
  wire :net0578_2_2
  wire :net0578_3_3
  wire :net0578_4_4
  wire :net0578_5_5
  wire :net0578_6_6
  wire :net0578_7_7
  wire :net0643_0_0
  wire :net0643_1_1
  wire :net0643_2_2
  wire :net0643_3_3
  wire :net0643_4_4
  wire :net0643_5_5
  wire :net0643_6_6
  wire :net0643_7_7
  wire :net0644_0_0
  wire :net0644_1_1
  wire :net0644_2_2
  wire :net0644_3_3
  wire :net0644_4_4
  wire :net0644_5_5
  wire :net0644_6_6
  wire :net0644_7_7
  wire :net1264_0_0
  wire :net1264_1_1
  wire :net1090_0_0
  wire :net1090_1_1
  wire :net1097_0_0
  wire :net1097_1_1
  wire :net1103_0_0
  wire :net1103_1_1
  wire :net1103_2_2
  wire :net1103_3_3
  wire :net1103_4_4
  wire :net0629_0_0
  wire :net0629_1_1
  wire :net0629_2_2
  wire :net0629_3_3
  wire :net0629_4_4
  wire :net0629_5_5
  wire :net0629_6_6
  wire :net0629_7_7
  wire :net0601_0_0
  wire :net0601_1_1
  wire :net0601_2_2
  wire :net0601_3_3
  wire :net0601_4_4
  wire :net0601_5_5
  wire :net0601_6_6
  wire :net0601_7_7
  wire :net0602_0_0
  wire :net0602_1_1
  wire :net0602_2_2
  wire :net0602_3_3
  wire :net0602_4_4
  wire :net0602_5_5
  wire :net0602_6_6
  wire :net0602_7_7
  wire :net1286_0_0
  wire :net1286_1_1
  wire :net1118_0_0
  wire :net1118_1_1
  wire :net1280_0_0
  wire :net1280_1_1
  wire :net1277_0_0
  wire :net1277_1_1
  wire :net1277_2_2
  wire :net1277_3_3
  wire :net1277_4_4
  wire :net0680_0_0
  wire :net0680_1_1
  wire :net0680_2_2
  wire :net0680_3_3
  wire :net0680_4_4
  wire :net0680_5_5
  wire :net0680_6_6
  wire :net0680_7_7
  wire :net1106_0_0
  wire :net1106_1_1
  wire :net1106_2_2
  wire :net1106_3_3
  wire :net1106_4_4
  wire :net1106_5_5
  wire :net1106_6_6
  wire :net1106_7_7
  wire :net1107_0_0
  wire :net1107_1_1
  wire :net1107_2_2
  wire :net1107_3_3
  wire :net1107_4_4
  wire :net1107_5_5
  wire :net1107_6_6
  wire :net1107_7_7
  wire :net964_0_0
  wire :net964_1_1
  wire :net966_0_0
  wire :net966_1_1
  wire :net1136_0_0
  wire :net1136_1_1
  wire :net977_0_0
  wire :net977_1_1
  wire :net977_2_2
  wire :net977_3_3
  wire :net977_4_4
  wire :net0338_0_0
  wire :net0338_1_1
  wire :net0338_2_2
  wire :net0338_3_3
  wire :net0338_4_4
  wire :net0338_5_5
  wire :net0338_6_6
  wire :net0338_7_7
  wire :net1122_0_0
  wire :net1122_1_1
  wire :net1122_2_2
  wire :net1122_3_3
  wire :net1122_4_4
  wire :net1122_5_5
  wire :net1122_6_6
  wire :net1122_7_7
  wire :net1290_0_0
  wire :net1290_1_1
  wire :net1290_2_2
  wire :net1290_3_3
  wire :net1290_4_4
  wire :net1290_5_5
  wire :net1290_6_6
  wire :net1290_7_7
  wire :net1164_0_0
  wire :net1164_1_1
  wire :net1163_0_0
  wire :net1163_1_1
  wire :net1158_0_0
  wire :net1158_1_1
  wire :net1155_0_0
  wire :net1155_1_1
  wire :net1155_2_2
  wire :net1155_3_3
  wire :net1155_4_4
  wire :net0331_0_0
  wire :net0331_1_1
  wire :net0331_2_2
  wire :net0331_3_3
  wire :net0331_4_4
  wire :net0331_5_5
  wire :net0331_6_6
  wire :net0331_7_7
  wire :net1145_0_0
  wire :net1145_1_1
  wire :net1145_2_2
  wire :net1145_3_3
  wire :net1145_4_4
  wire :net1145_5_5
  wire :net1145_6_6
  wire :net1145_7_7
  wire :net981_0_0
  wire :net981_1_1
  wire :net981_2_2
  wire :net981_3_3
  wire :net981_4_4
  wire :net981_5_5
  wire :net981_6_6
  wire :net981_7_7
  wire :net1016_0_0
  wire :net1016_1_1
  wire :net1015_0_0
  wire :net1015_1_1
  wire :net848_0_0
  wire :net848_1_1
  wire :net1007_0_0
  wire :net1007_1_1
  wire :net1007_2_2
  wire :net1007_3_3
  wire :net1007_4_4
  wire :net0731_0_0
  wire :net0731_1_1
  wire :net0731_2_2
  wire :net0731_3_3
  wire :net0731_4_4
  wire :net0731_5_5
  wire :net0731_6_6
  wire :net0731_7_7
  wire :net1167_0_0
  wire :net1167_1_1
  wire :net1167_2_2
  wire :net1167_3_3
  wire :net1167_4_4
  wire :net1167_5_5
  wire :net1167_6_6
  wire :net1167_7_7
  wire :net997_0_0
  wire :net997_1_1
  wire :net997_2_2
  wire :net997_3_3
  wire :net997_4_4
  wire :net997_5_5
  wire :net997_6_6
  wire :net997_7_7
  wire :net1038_0_0
  wire :net1038_1_1
  wire :net868_0_0
  wire :net868_1_1
  wire :net863_0_0
  wire :net863_1_1
  wire :net1029_0_0
  wire :net1029_1_1
  wire :net1029_2_2
  wire :net1029_3_3
  wire :net1029_4_4
  wire :net0833_0_0
  wire :net0833_1_1
  wire :net0833_2_2
  wire :net0833_3_3
  wire :net0833_4_4
  wire :net0833_5_5
  wire :net0833_6_6
  wire :net0833_7_7
  wire :net856_0_0
  wire :net856_1_1
  wire :net856_2_2
  wire :net856_3_3
  wire :net856_4_4
  wire :net856_5_5
  wire :net856_6_6
  wire :net856_7_7
  wire :net857_0_0
  wire :net857_1_1
  wire :net857_2_2
  wire :net857_3_3
  wire :net857_4_4
  wire :net857_5_5
  wire :net857_6_6
  wire :net857_7_7
  wire :net0371_0_0
  wire :net0371_1_1
  wire :net0373_0_0
  wire :net0373_1_1
  wire :net0381_0_0
  wire :net0381_1_1
  wire :net0390_0_0
  wire :net0390_1_1
  wire :net0390_2_2
  wire :net0390_3_3
  wire :net0390_4_4
  wire :net0934_0_0
  wire :net0934_1_1
  wire :net0934_2_2
  wire :net0934_3_3
  wire :net0934_4_4
  wire :net0934_5_5
  wire :net0934_6_6
  wire :net0934_7_7
  wire :net872_0_0
  wire :net872_1_1
  wire :net872_2_2
  wire :net872_3_3
  wire :net872_4_4
  wire :net872_5_5
  wire :net872_6_6
  wire :net872_7_7
  wire :net1042_0_0
  wire :net1042_1_1
  wire :net1042_2_2
  wire :net1042_3_3
  wire :net1042_4_4
  wire :net1042_5_5
  wire :net1042_6_6
  wire :net1042_7_7
  wire :net0408_0_0
  wire :net0408_1_1
  wire :net0407_0_0
  wire :net0407_1_1
  wire :net0402_0_0
  wire :net0402_1_1
  wire :net0399_0_0
  wire :net0399_1_1
  wire :net0399_2_2
  wire :net0399_3_3
  wire :net0399_4_4
  wire :net0933_0_0
  wire :net0933_1_1
  wire :net0933_2_2
  wire :net0933_3_3
  wire :net0933_4_4
  wire :net0933_5_5
  wire :net0933_6_6
  wire :net0933_7_7

  instance :I0, BwIoDdr6sigX4
  port :I0_serial_in => [:I0, :serial_in]
  port :I0_afo => [:I0, :afo]
  port [:I0, :serial_out] => :I0_serial_out
  port [:I0, :afi] => :I0_afi
  port :net1130 => [:I0, :bypass_enable_i_r]
  port :net0544 => [:I0, :ps_select_i_r]
  port :net0495 => [:I0, :test_mode_i_l]
  port :net0511 => [:I0, :testmode_l_i_l]
  port :I0_vrefcode_i_l => [:I0, :vrefcode_i_l]
  port :I0_vrefcode_i_r => [:I0, :vrefcode_i_r]
  port :I0_data_neg => [:I0, :data_neg]
  port :I0_data_pos => [:I0, :data_pos]
  port [:I0, :io_dram_data_in] => :I0_io_dram_data_in
  port [:I0, :io_dram_data_in_hi] => :I0_io_dram_data_in_hi
  port :rclk => [:I0, :rclk]
  port :vdd_h => [:I0, :vdd_h]
  port :I0_dq_pad_in => [:I0, :dq_pad_in]
  port [:I0, :dq_pad_out] => :I0_dq_pad_out
  port [:I0, :dq_pad_oe] => :I0_dq_pad_oe
  port [:I0, :dq_pad_invalid] => :I0_dq_pad_invalid
  port :net0543 => [:I0, :test_mode_i_r]
  port :net0566 => [:I0, :strobe_i_r]
  port :I0_lpf_code_i_r => [:I0, :lpf_code_i_r]
  port :net0563 => [:I0, :burst_length_four_i_r]
  port :I0_dram_io_ptr_clk_inv_i_r => [:I0, :dram_io_ptr_clk_inv_i_r]
  port :net0561 => [:I0, :dram_io_pad_enable_i_r]
  port :net0560 => [:I0, :dram_io_drive_enable_i_r]
  port :net0564 => [:I0, :rst_l_i_r]
  port :arst_l_i_r => [:I0, :arst_l_i_r]
  port :I0_pad_pos_cnt_i_r => [:I0, :pad_pos_cnt_i_r]
  port :I0_pad_neg_cnt_i_r => [:I0, :pad_neg_cnt_i_r]
  port :net0556 => [:I0, :dram_io_channel_disabled_i_r]
  port :net0555 => [:I0, :dram_io_drive_data_i_r]
  port :I0_cbu_i_r => [:I0, :cbu_i_r]
  port :I0_cbd_i_r => [:I0, :cbd_i_r]
  port :net0552 => [:I0, :se_i_r]
  port :net1125 => [:I0, :mode_ctrl_i_r]
  port :net1293 => [:I0, :update_dr_i_r]
  port :net1294 => [:I0, :shift_dr_i_r]
  port :net1128 => [:I0, :clock_dr_i_r]
  port :net1296 => [:I0, :hiz_n_i_r]
  port :pad_clk_si => [:I0, :pad_clk_si]
  port [:I0, :pad_clk_so] => :pad_clk_so0_si1
  port :I0_dqs_pad_in => [:I0, :dqs_pad_in]
  port [:I0, :dqs_pad_out] => :I0_dqs_pad_out
  port [:I0, :dqs_pad_oe] => :I0_dqs_pad_oe
  port [:I0, :dqs_pad_invalid] => :I0_dqs_pad_invalid
  port [:I0, :dqs_pad_delay_src] => :I0_dqs_pad_delay_src
  port :I0_dqs_pad_delayed => [:I0, :dqs_pad_delayed]
  port :dram_addr => [:I0, :ctl_pad_0_in]
  port [:I0, :ctl_pad_0_out] => :I0_ctl_pad_0_out
  port [:I0, :ctl_pad_0_oe] => :I0_ctl_pad_0_oe
  port [:I0, :ctl_pad_0_invalid] => :I0_ctl_pad_0_invalid
  port :I0_ctl_pad_1_in => [:I0, :ctl_pad_1_in]
  port [:I0, :ctl_pad_1_out] => :I0_ctl_pad_1_out
  port [:I0, :ctl_pad_1_oe] => :I0_ctl_pad_1_oe
  port [:I0, :ctl_pad_1_invalid] => :I0_ctl_pad_1_invalid
  port :dram_ras_l => [:I0, :ctl_pad_3_in]
  port [:I0, :ctl_pad_3_out] => :dram_ras_l_out
  port [:I0, :ctl_pad_3_oe] => :dram_ras_l_oe
  port [:I0, :ctl_pad_3_invalid] => :dram_ras_l_invalid
  port :I0_ctl_pad_2_in => [:I0, :ctl_pad_2_in]
  port [:I0, :ctl_pad_2_out] => :I0_ctl_pad_2_out
  port [:I0, :ctl_pad_2_oe] => :I0_ctl_pad_2_oe
  port [:I0, :ctl_pad_2_invalid] => :I0_ctl_pad_2_invalid
  port :dram_io_addr => [:I0, :ctl_data_0]
  port :I0_ctl_data_1 => [:I0, :ctl_data_1]
  port :I0_ctl_data_2 => [:I0, :ctl_data_2]
  port :dram_io_ras_l => [:I0, :ctl_data_3]
  port :bsi => [:I0, :bsi]
  port [:I0, :bso] => :bso0_bsi1
  port :net0518 => [:I0, :strobe_i_l]
  port :I0_lpf_code_i_l => [:I0, :lpf_code_i_l]
  port :net0515 => [:I0, :burst_length_four_i_l]
  port :I0_dram_io_ptr_clk_inv_i_l => [:I0, :dram_io_ptr_clk_inv_i_l]
  port :net0513 => [:I0, :dram_io_pad_enable_i_l]
  port :net0512 => [:I0, :dram_io_drive_enable_i_l]
  port :net0516 => [:I0, :rst_l_i_l]
  port :arst_l_i_l => [:I0, :arst_l_i_l]
  port :I0_pad_pos_cnt_i_l => [:I0, :pad_pos_cnt_i_l]
  port :I0_pad_neg_cnt_i_l => [:I0, :pad_neg_cnt_i_l]
  port :net0508 => [:I0, :dram_io_channel_disabled_i_l]
  port :net0507 => [:I0, :dram_io_drive_data_i_l]
  port :I0_cbu_i_l => [:I0, :cbu_i_l]
  port :I0_cbd_i_l => [:I0, :cbd_i_l]
  port :net0504 => [:I0, :se_i_l]
  port :net1270 => [:I0, :mode_ctrl_i_l]
  port :net0496 => [:I0, :ps_select_i_l]
  port :net1272 => [:I0, :shift_dr_i_l]
  port :net1273 => [:I0, :clock_dr_i_l]
  port :net0559 => [:I0, :testmode_l_i_r]
  port :net1274 => [:I0, :hiz_n_i_l]
  port :net1275 => [:I0, :bypass_enable_i_l]
  port :net1271 => [:I0, :update_dr_i_l]

  instance :I1, BwIoDdr6sigX4
  port :I1_serial_in => [:I1, :serial_in]
  port :I1_afo => [:I1, :afo]
  port [:I1, :serial_out] => :I1_serial_out
  port [:I1, :afi] => :I1_afi
  port :net1004 => [:I1, :bypass_enable_i_r]
  port :net0640 => [:I1, :ps_select_i_r]
  port :net0591 => [:I1, :test_mode_i_l]
  port :net1100 => [:I1, :testmode_l_i_l]
  port :I1_vrefcode_i_l => [:I1, :vrefcode_i_l]
  port :I1_vrefcode_i_r => [:I1, :vrefcode_i_r]
  port :I1_data_neg => [:I1, :data_neg]
  port :I1_data_pos => [:I1, :data_pos]
  port [:I1, :io_dram_data_in] => :I1_io_dram_data_in
  port [:I1, :io_dram_data_in_hi] => :I1_io_dram_data_in_hi
  port :rclk => [:I1, :rclk]
  port :vdd_h => [:I1, :vdd_h]
  port :I1_dq_pad_in => [:I1, :dq_pad_in]
  port [:I1, :dq_pad_out] => :I1_dq_pad_out
  port [:I1, :dq_pad_oe] => :I1_dq_pad_oe
  port [:I1, :dq_pad_invalid] => :I1_dq_pad_invalid
  port :net0639 => [:I1, :test_mode_i_r]
  port :net1104 => [:I1, :strobe_i_r]
  port :I1_lpf_code_i_r => [:I1, :lpf_code_i_r]
  port :net1279 => [:I1, :burst_length_four_i_r]
  port :I1_dram_io_ptr_clk_inv_i_r => [:I1, :dram_io_ptr_clk_inv_i_r]
  port :net1281 => [:I1, :dram_io_pad_enable_i_r]
  port :net1115 => [:I1, :dram_io_drive_enable_i_r]
  port :net1278 => [:I1, :rst_l_i_r]
  port :arst_l_i_r => [:I1, :arst_l_i_r]
  port :I1_pad_pos_cnt_i_r => [:I1, :pad_pos_cnt_i_r]
  port :I1_pad_neg_cnt_i_r => [:I1, :pad_neg_cnt_i_r]
  port :net1287 => [:I1, :dram_io_channel_disabled_i_r]
  port :net1121 => [:I1, :dram_io_drive_data_i_r]
  port :I1_cbu_i_r => [:I1, :cbu_i_r]
  port :I1_cbd_i_r => [:I1, :cbd_i_r]
  port :net1291 => [:I1, :se_i_r]
  port :net999 => [:I1, :mode_ctrl_i_r]
  port :net1171 => [:I1, :update_dr_i_r]
  port :net1001 => [:I1, :shift_dr_i_r]
  port :net1002 => [:I1, :clock_dr_i_r]
  port :net1003 => [:I1, :hiz_n_i_r]
  port :pad_clk_so0_si1 => [:I1, :pad_clk_si]
  port [:I1, :pad_clk_so] => :pad_clk_so1_si2
  port :I1_dqs_pad_in => [:I1, :dqs_pad_in]
  port [:I1, :dqs_pad_out] => :I1_dqs_pad_out
  port [:I1, :dqs_pad_oe] => :I1_dqs_pad_oe
  port [:I1, :dqs_pad_invalid] => :I1_dqs_pad_invalid
  port [:I1, :dqs_pad_delay_src] => :I1_dqs_pad_delay_src
  port :I1_dqs_pad_delayed => [:I1, :dqs_pad_delayed]
  port :I1_ctl_pad_0_in => [:I1, :ctl_pad_0_in]
  port [:I1, :ctl_pad_0_out] => :I1_ctl_pad_0_out
  port [:I1, :ctl_pad_0_oe] => :I1_ctl_pad_0_oe
  port [:I1, :ctl_pad_0_invalid] => :I1_ctl_pad_0_invalid
  port :dram_we_l => [:I1, :ctl_pad_1_in]
  port [:I1, :ctl_pad_1_out] => :dram_we_l_out
  port [:I1, :ctl_pad_1_oe] => :dram_we_l_oe
  port [:I1, :ctl_pad_1_invalid] => :dram_we_l_invalid
  port :I1_ctl_pad_3_in => [:I1, :ctl_pad_3_in]
  port [:I1, :ctl_pad_3_out] => :I1_ctl_pad_3_out
  port [:I1, :ctl_pad_3_oe] => :I1_ctl_pad_3_oe
  port [:I1, :ctl_pad_3_invalid] => :I1_ctl_pad_3_invalid
  port :dram_cas_l => [:I1, :ctl_pad_2_in]
  port [:I1, :ctl_pad_2_out] => :dram_cas_l_out
  port [:I1, :ctl_pad_2_oe] => :dram_cas_l_oe
  port [:I1, :ctl_pad_2_invalid] => :dram_cas_l_invalid
  port :I1_ctl_data_0 => [:I1, :ctl_data_0]
  port :dram_io_write_en_l => [:I1, :ctl_data_1]
  port :dram_io_cas_l => [:I1, :ctl_data_2]
  port :I1_ctl_data_3 => [:I1, :ctl_data_3]
  port :bso0_bsi1 => [:I1, :bsi]
  port [:I1, :bso] => :bso1_bsi2
  port :net1254 => [:I1, :strobe_i_l]
  port :I1_lpf_code_i_l => [:I1, :lpf_code_i_l]
  port :net1257 => [:I1, :burst_length_four_i_l]
  port :I1_dram_io_ptr_clk_inv_i_l => [:I1, :dram_io_ptr_clk_inv_i_l]
  port :net1259 => [:I1, :dram_io_pad_enable_i_l]
  port :net1260 => [:I1, :dram_io_drive_enable_i_l]
  port :net1101 => [:I1, :rst_l_i_l]
  port :arst_l_i_l => [:I1, :arst_l_i_l]
  port :I1_pad_pos_cnt_i_l => [:I1, :pad_pos_cnt_i_l]
  port :I1_pad_neg_cnt_i_l => [:I1, :pad_neg_cnt_i_l]
  port :net1089 => [:I1, :dram_io_channel_disabled_i_l]
  port :net1266 => [:I1, :dram_io_drive_data_i_l]
  port :I1_cbu_i_l => [:I1, :cbu_i_l]
  port :I1_cbd_i_l => [:I1, :cbd_i_l]
  port :net1096 => [:I1, :se_i_l]
  port :net963 => [:I1, :mode_ctrl_i_l]
  port :net0592 => [:I1, :ps_select_i_l]
  port :net1150 => [:I1, :shift_dr_i_l]
  port :net1151 => [:I1, :clock_dr_i_l]
  port :net1284 => [:I1, :testmode_l_i_r]
  port :net982 => [:I1, :hiz_n_i_l]
  port :net983 => [:I1, :bypass_enable_i_l]
  port :net1149 => [:I1, :update_dr_i_l]

  instance :I2, BwIoDdr6sigX4
  port :I2_serial_in => [:I2, :serial_in]
  port :I2_afo => [:I2, :afo]
  port [:I2, :serial_out] => :I2_serial_out
  port [:I2, :afi] => :I2_afi
  port :net1049 => [:I2, :bypass_enable_i_r]
  port :net0736 => [:I2, :ps_select_i_r]
  port :net0831 => [:I2, :test_mode_i_l]
  port :net974 => [:I2, :testmode_l_i_l]
  port :I2_vrefcode_i_l => [:I2, :vrefcode_i_l]
  port :I2_vrefcode_i_r => [:I2, :vrefcode_i_r]
  port :I2_data_neg => [:I2, :data_neg]
  port :I2_data_pos => [:I2, :data_pos]
  port [:I2, :io_dram_data_in] => :I2_io_dram_data_in
  port [:I2, :io_dram_data_in_hi] => :I2_io_dram_data_in_hi
  port :rclk => [:I2, :rclk]
  port :vdd_h => [:I2, :vdd_h]
  port :I2_dq_pad_in => [:I2, :dq_pad_in]
  port [:I2, :dq_pad_out] => :I2_dq_pad_out
  port [:I2, :dq_pad_oe] => :I2_dq_pad_oe
  port [:I2, :dq_pad_invalid] => :I2_dq_pad_invalid
  port :net0735 => [:I2, :test_mode_i_r]
  port :net1154 => [:I2, :strobe_i_r]
  port :I2_lpf_code_i_r => [:I2, :lpf_code_i_r]
  port :net1157 => [:I2, :burst_length_four_i_r]
  port :I2_dram_io_ptr_clk_inv_i_r => [:I2, :dram_io_ptr_clk_inv_i_r]
  port :net1159 => [:I2, :dram_io_pad_enable_i_r]
  port :net1160 => [:I2, :dram_io_drive_enable_i_r]
  port :net1156 => [:I2, :rst_l_i_r]
  port :arst_l_i_r => [:I2, :arst_l_i_r]
  port :I2_pad_pos_cnt_i_r => [:I2, :pad_pos_cnt_i_r]
  port :I2_pad_neg_cnt_i_r => [:I2, :pad_neg_cnt_i_r]
  port :net994 => [:I2, :dram_io_channel_disabled_i_r]
  port :net1166 => [:I2, :dram_io_drive_data_i_r]
  port :I2_cbu_i_r => [:I2, :cbu_i_r]
  port :I2_cbd_i_r => [:I2, :cbd_i_r]
  port :net1169 => [:I2, :se_i_r]
  port :net875 => [:I2, :mode_ctrl_i_r]
  port :net1045 => [:I2, :update_dr_i_r]
  port :net1046 => [:I2, :shift_dr_i_r]
  port :net1047 => [:I2, :clock_dr_i_r]
  port :net879 => [:I2, :hiz_n_i_r]
  port :pad_clk_so1_si2 => [:I2, :pad_clk_si]
  port [:I2, :pad_clk_so] => :pad_clk_so2_si3
  port :I2_dqs_pad_in => [:I2, :dqs_pad_in]
  port [:I2, :dqs_pad_out] => :I2_dqs_pad_out
  port [:I2, :dqs_pad_oe] => :I2_dqs_pad_oe
  port [:I2, :dqs_pad_invalid] => :I2_dqs_pad_invalid
  port [:I2, :dqs_pad_delay_src] => :I2_dqs_pad_delay_src
  port :I2_dqs_pad_delayed => [:I2, :dqs_pad_delayed]
  port :I2_ctl_pad_0_in => [:I2, :ctl_pad_0_in]
  port [:I2, :ctl_pad_0_out] => :I2_ctl_pad_0_out
  port [:I2, :ctl_pad_0_oe] => :I2_ctl_pad_0_oe
  port [:I2, :ctl_pad_0_invalid] => :I2_ctl_pad_0_invalid
  port :I2_ctl_pad_1_in => [:I2, :ctl_pad_1_in]
  port [:I2, :ctl_pad_1_out] => :I2_ctl_pad_1_out
  port [:I2, :ctl_pad_1_oe] => :I2_ctl_pad_1_oe
  port [:I2, :ctl_pad_1_invalid] => :I2_ctl_pad_1_invalid
  port :I2_ctl_pad_3_in => [:I2, :ctl_pad_3_in]
  port [:I2, :ctl_pad_3_out] => :I2_ctl_pad_3_out
  port [:I2, :ctl_pad_3_oe] => :I2_ctl_pad_3_oe
  port [:I2, :ctl_pad_3_invalid] => :I2_ctl_pad_3_invalid
  port :I2_ctl_pad_2_in => [:I2, :ctl_pad_2_in]
  port [:I2, :ctl_pad_2_out] => :I2_ctl_pad_2_out
  port [:I2, :ctl_pad_2_oe] => :I2_ctl_pad_2_oe
  port [:I2, :ctl_pad_2_invalid] => :I2_ctl_pad_2_invalid
  port :I2_ctl_data_0 => [:I2, :ctl_data_0]
  port :I2_ctl_data_1 => [:I2, :ctl_data_1]
  port :I2_ctl_data_2 => [:I2, :ctl_data_2]
  port :I2_ctl_data_3 => [:I2, :ctl_data_3]
  port :bso1_bsi2 => [:I2, :bsi]
  port [:I2, :bso] => :bso2_bsi3
  port :net973 => [:I2, :strobe_i_l]
  port :I2_lpf_code_i_l => [:I2, :lpf_code_i_l]
  port :net967 => [:I2, :burst_length_four_i_l]
  port :I2_dram_io_ptr_clk_inv_i_l => [:I2, :dram_io_ptr_clk_inv_i_l]
  port :net1137 => [:I2, :dram_io_pad_enable_i_l]
  port :net968 => [:I2, :dram_io_drive_enable_i_l]
  port :net1134 => [:I2, :rst_l_i_l]
  port :arst_l_i_l => [:I2, :arst_l_i_l]
  port :I2_pad_pos_cnt_i_l => [:I2, :pad_pos_cnt_i_l]
  port :I2_pad_neg_cnt_i_l => [:I2, :pad_neg_cnt_i_l]
  port :net1143 => [:I2, :dram_io_channel_disabled_i_l]
  port :net1144 => [:I2, :dram_io_drive_data_i_l]
  port :I2_cbu_i_l => [:I2, :cbu_i_l]
  port :I2_cbd_i_l => [:I2, :cbd_i_l]
  port :net971 => [:I2, :se_i_l]
  port :net839 => [:I2, :mode_ctrl_i_l]
  port :net0832 => [:I2, :ps_select_i_l]
  port :net837 => [:I2, :shift_dr_i_l]
  port :net1025 => [:I2, :clock_dr_i_l]
  port :net991 => [:I2, :testmode_l_i_r]
  port :net858 => [:I2, :hiz_n_i_l]
  port :net1027 => [:I2, :bypass_enable_i_l]
  port :net1023 => [:I2, :update_dr_i_l]

  instance :I3, BwIoDdr6sigX4
  port :I3_serial_in => [:I3, :serial_in]
  port :I3_afo => [:I3, :afo]
  port [:I3, :serial_out] => :I3_serial_out
  port [:I3, :afi] => :I3_afi
  port :net0419 => [:I3, :bypass_enable_i_r]
  port :net0784 => [:I3, :ps_select_i_r]
  port :net0687 => [:I3, :test_mode_i_l]
  port :net850 => [:I3, :testmode_l_i_l]
  port :I3_vrefcode_i_l => [:I3, :vrefcode_i_l]
  port :I3_vrefcode_i_r => [:I3, :vrefcode_i_r]
  port :I3_data_neg => [:I3, :data_neg]
  port :I3_data_pos => [:I3, :data_pos]
  port [:I3, :io_dram_data_in] => :I3_io_dram_data_in
  port [:I3, :io_dram_data_in_hi] => :I3_io_dram_data_in_hi
  port :rclk => [:I3, :rclk]
  port :vdd_h => [:I3, :vdd_h]
  port :I3_dq_pad_in => [:I3, :dq_pad_in]
  port [:I3, :dq_pad_out] => :I3_dq_pad_out
  port [:I3, :dq_pad_oe] => :I3_dq_pad_oe
  port [:I3, :dq_pad_invalid] => :I3_dq_pad_invalid
  port :net0783 => [:I3, :test_mode_i_r]
  port :net1028 => [:I3, :strobe_i_r]
  port :I3_lpf_code_i_r => [:I3, :lpf_code_i_r]
  port :net862 => [:I3, :burst_length_four_i_r]
  port :I3_dram_io_ptr_clk_inv_i_r => [:I3, :dram_io_ptr_clk_inv_i_r]
  port :net1033 => [:I3, :dram_io_pad_enable_i_r]
  port :net865 => [:I3, :dram_io_drive_enable_i_r]
  port :net1030 => [:I3, :rst_l_i_r]
  port :arst_l_i_r => [:I3, :arst_l_i_r]
  port :I3_pad_pos_cnt_i_r => [:I3, :pad_pos_cnt_i_r]
  port :I3_pad_neg_cnt_i_r => [:I3, :pad_neg_cnt_i_r]
  port :net870 => [:I3, :dram_io_channel_disabled_i_r]
  port :net871 => [:I3, :dram_io_drive_data_i_r]
  port :I3_cbu_i_r => [:I3, :cbu_i_r]
  port :I3_cbd_i_r => [:I3, :cbd_i_r]
  port :net1043 => [:I3, :se_i_r]
  port :net0414 => [:I3, :mode_ctrl_i_r]
  port :net0415 => [:I3, :update_dr_i_r]
  port :net0416 => [:I3, :shift_dr_i_r]
  port :net0417 => [:I3, :clock_dr_i_r]
  port :net0418 => [:I3, :hiz_n_i_r]
  port :pad_clk_so2_si3 => [:I3, :pad_clk_si]
  port [:I3, :pad_clk_so] => :pad_clk_so3_si4
  port :I3_dqs_pad_in => [:I3, :dqs_pad_in]
  port [:I3, :dqs_pad_out] => :I3_dqs_pad_out
  port [:I3, :dqs_pad_oe] => :I3_dqs_pad_oe
  port [:I3, :dqs_pad_invalid] => :I3_dqs_pad_invalid
  port [:I3, :dqs_pad_delay_src] => :I3_dqs_pad_delay_src
  port :I3_dqs_pad_delayed => [:I3, :dqs_pad_delayed]
  port :I3_ctl_pad_0_in => [:I3, :ctl_pad_0_in]
  port [:I3, :ctl_pad_0_out] => :I3_ctl_pad_0_out
  port [:I3, :ctl_pad_0_oe] => :I3_ctl_pad_0_oe
  port [:I3, :ctl_pad_0_invalid] => :I3_ctl_pad_0_invalid
  port :I3_ctl_pad_1_in => [:I3, :ctl_pad_1_in]
  port [:I3, :ctl_pad_1_out] => :I3_ctl_pad_1_out
  port [:I3, :ctl_pad_1_oe] => :I3_ctl_pad_1_oe
  port [:I3, :ctl_pad_1_invalid] => :I3_ctl_pad_1_invalid
  port :I3_ctl_pad_3_in => [:I3, :ctl_pad_3_in]
  port [:I3, :ctl_pad_3_out] => :I3_ctl_pad_3_out
  port [:I3, :ctl_pad_3_oe] => :I3_ctl_pad_3_oe
  port [:I3, :ctl_pad_3_invalid] => :I3_ctl_pad_3_invalid
  port :I3_ctl_pad_2_in => [:I3, :ctl_pad_2_in]
  port [:I3, :ctl_pad_2_out] => :I3_ctl_pad_2_out
  port [:I3, :ctl_pad_2_oe] => :I3_ctl_pad_2_oe
  port [:I3, :ctl_pad_2_invalid] => :I3_ctl_pad_2_invalid
  port :I3_ctl_data_0 => [:I3, :ctl_data_0]
  port :I3_ctl_data_1 => [:I3, :ctl_data_1]
  port :I3_ctl_data_2 => [:I3, :ctl_data_2]
  port :I3_ctl_data_3 => [:I3, :ctl_data_3]
  port :bso2_bsi3 => [:I3, :bsi]
  port [:I3, :bso] => :bso3_bsi4
  port :net1006 => [:I3, :strobe_i_l]
  port :I3_lpf_code_i_l => [:I3, :lpf_code_i_l]
  port :net843 => [:I3, :burst_length_four_i_l]
  port :I3_dram_io_ptr_clk_inv_i_l => [:I3, :dram_io_ptr_clk_inv_i_l]
  port :net852 => [:I3, :dram_io_pad_enable_i_l]
  port :net844 => [:I3, :dram_io_drive_enable_i_l]
  port :net1008 => [:I3, :rst_l_i_l]
  port :arst_l_i_l => [:I3, :arst_l_i_l]
  port :I3_pad_pos_cnt_i_l => [:I3, :pad_pos_cnt_i_l]
  port :I3_pad_neg_cnt_i_l => [:I3, :pad_neg_cnt_i_l]
  port :net1017 => [:I3, :dram_io_channel_disabled_i_l]
  port :net846 => [:I3, :dram_io_drive_data_i_l]
  port :I3_cbu_i_l => [:I3, :cbu_i_l]
  port :I3_cbd_i_l => [:I3, :cbd_i_l]
  port :net847 => [:I3, :se_i_l]
  port :net0370 => [:I3, :mode_ctrl_i_l]
  port :net0688 => [:I3, :ps_select_i_l]
  port :net0368 => [:I3, :shift_dr_i_l]
  port :net0369 => [:I3, :clock_dr_i_l]
  port :net1036 => [:I3, :testmode_l_i_r]
  port :net0397 => [:I3, :hiz_n_i_l]
  port :net0398 => [:I3, :bypass_enable_i_l]
  port :net0394 => [:I3, :update_dr_i_l]

  instance :I358, BwIoDdrRptrD
  port [:I358, :out21] => :bypass_enable_o_l
  port [:I358, :out20] => :hiz_n_o_l
  port [:I358, :out19] => :clock_dr_o_l
  port [:I358, :out18] => :shift_dr_o_l
  port [:I358, :out17] => :update_dr_o_l
  port [:I358, :out16] => :mode_ctrl_o_l
  port [:I358, :out15] => :net0504
  port [:I358, :out14] => :I358_out14
  port [:I358, :out13] => :I358_out13
  port [:I358, :out12] => :net0507
  port [:I358, :out10] => :I358_out10
  port [:I358, :out9] => :I358_out9
  port [:I358, :out8] => :net0511
  port [:I358, :out6] => :net0512
  port [:I358, :out5] => :net0513
  port [:I358, :out4] => :I358_out4
  port [:I358, :out3] => :net0515
  port [:I358, :out2] => :net0516
  port :net1275 => [:I358, :in21]
  port :net1274 => [:I358, :in20]
  port :net1273 => [:I358, :in19]
  port :net1272 => [:I358, :in18]
  port :net1271 => [:I358, :in17]
  port :net1270 => [:I358, :in16]
  port :se_i_l => [:I358, :in15]
  port :cbd_i_l => [:I358, :in14]
  port :cbu_i_l => [:I358, :in13]
  port :dram_io_drive_data_i_l => [:I358, :in12]
  port [:I358, :out1] => :I358_out1
  port [:I358, :out0] => :net0518
  port :pad_neg_cnt_i_l => [:I358, :in10]
  port :net0496 => [:I358, :in22]
  port [:I358, :out22] => :ps_select_o_l
  port :test_mode_i_l => [:I358, :in24]
  port [:I358, :out24] => :net0495
  port [:I358, :out25] => :I358_out25
  port :vdd_h => [:I358, :vdd18]
  port :vrefcode_i_l => [:I358, :in25]
  port :rst_l_i_l => [:I358, :in2]
  port :dram_io_pad_enable_i_l => [:I358, :in5]
  port :lpf_code_i_l => [:I358, :in1]
  port :dram_io_ptr_clk_inv_i_l => [:I358, :in4]
  port :pad_pos_cnt_i_l => [:I358, :in9]
  port [:I358, :out11] => :net0508
  port :burst_length_four_i_l => [:I358, :in3]
  port :dram_io_channel_disabled_i_l => [:I358, :in11]
  port :strobe_i_l => [:I358, :in0]
  port :dram_io_drive_enable_i_l => [:I358, :in6]
  port :testmode_l_i_l => [:I358, :in8]

  instance :I359, BwIoDdrRptrD
  port [:I359, :out21] => :bypass_enable_o_r
  port [:I359, :out20] => :hiz_n_o_r
  port [:I359, :out19] => :clock_dr_o_r
  port [:I359, :out18] => :shift_dr_o_r
  port [:I359, :out17] => :update_dr_o_r
  port [:I359, :out16] => :mode_ctrl_o_r
  port [:I359, :out15] => :net0552
  port [:I359, :out14] => :I359_out14
  port [:I359, :out13] => :I359_out13
  port [:I359, :out12] => :net0555
  port [:I359, :out10] => :I359_out10
  port [:I359, :out9] => :I359_out9
  port [:I359, :out8] => :net0559
  port [:I359, :out6] => :net0560
  port [:I359, :out5] => :net0561
  port [:I359, :out4] => :I359_out4
  port [:I359, :out3] => :net0563
  port [:I359, :out2] => :net0564
  port :net1130 => [:I359, :in21]
  port :net1296 => [:I359, :in20]
  port :net1128 => [:I359, :in19]
  port :net1294 => [:I359, :in18]
  port :net1293 => [:I359, :in17]
  port :net1125 => [:I359, :in16]
  port :se_i_r => [:I359, :in15]
  port :cbd_i_r => [:I359, :in14]
  port :cbu_i_r => [:I359, :in13]
  port :dram_io_drive_data_i_r => [:I359, :in12]
  port [:I359, :out1] => :I359_out1
  port [:I359, :out0] => :net0566
  port :pad_neg_cnt_i_r => [:I359, :in10]
  port :net0544 => [:I359, :in22]
  port [:I359, :out22] => :ps_select_o_r
  port :test_mode_i_r => [:I359, :in24]
  port [:I359, :out24] => :net0543
  port [:I359, :out25] => :I359_out25
  port :vdd_h => [:I359, :vdd18]
  port :vrefcode_i_r => [:I359, :in25]
  port :rst_l_i_r => [:I359, :in2]
  port :dram_io_pad_enable_i_r => [:I359, :in5]
  port :lpf_code_i_r => [:I359, :in1]
  port :dram_io_ptr_clk_inv_i_r => [:I359, :in4]
  port :pad_pos_cnt_i_r => [:I359, :in9]
  port [:I359, :out11] => :net0556
  port :burst_length_four_i_r => [:I359, :in3]
  port :dram_io_channel_disabled_i_r => [:I359, :in11]
  port :strobe_i_r => [:I359, :in0]
  port :dram_io_drive_enable_i_r => [:I359, :in6]
  port :testmode_l_i_r => [:I359, :in8]

  instance :I277, BwIoDdrRptrD
  port [:I277, :out21] => :net1275
  port [:I277, :out20] => :net1274
  port [:I277, :out19] => :net1273
  port [:I277, :out18] => :net1272
  port [:I277, :out17] => :net1271
  port [:I277, :out16] => :net1270
  port [:I277, :out15] => :net1096
  port [:I277, :out14] => :I277_out14
  port [:I277, :out13] => :I277_out13
  port [:I277, :out12] => :net1266
  port [:I277, :out10] => :I277_out10
  port [:I277, :out9] => :I277_out9
  port [:I277, :out8] => :net1100
  port [:I277, :out6] => :net1260
  port [:I277, :out5] => :net1259
  port [:I277, :out4] => :I277_out4
  port [:I277, :out3] => :net1257
  port [:I277, :out2] => :net1101
  port :net983 => [:I277, :in21]
  port :net982 => [:I277, :in20]
  port :net1151 => [:I277, :in19]
  port :net1150 => [:I277, :in18]
  port :net1149 => [:I277, :in17]
  port :net963 => [:I277, :in16]
  port :net0504 => [:I277, :in15]
  port :I277_in14 => [:I277, :in14]
  port :I277_in13 => [:I277, :in13]
  port :net0507 => [:I277, :in12]
  port [:I277, :out1] => :I277_out1
  port [:I277, :out0] => :net1254
  port :I277_in10 => [:I277, :in10]
  port :net0592 => [:I277, :in22]
  port [:I277, :out22] => :net0496
  port :net0495 => [:I277, :in24]
  port [:I277, :out24] => :net0591
  port [:I277, :out25] => :I277_out25
  port :vdd_h => [:I277, :vdd18]
  port :I277_in25 => [:I277, :in25]
  port :net0516 => [:I277, :in2]
  port :net0513 => [:I277, :in5]
  port :I277_in1 => [:I277, :in1]
  port :I277_in4 => [:I277, :in4]
  port :I277_in9 => [:I277, :in9]
  port [:I277, :out11] => :net1089
  port :net0515 => [:I277, :in3]
  port :net0508 => [:I277, :in11]
  port :net0518 => [:I277, :in0]
  port :net0512 => [:I277, :in6]
  port :net0511 => [:I277, :in8]

  instance :I278, BwIoDdrRptrD
  port [:I278, :out21] => :net1130
  port [:I278, :out20] => :net1296
  port [:I278, :out19] => :net1128
  port [:I278, :out18] => :net1294
  port [:I278, :out17] => :net1293
  port [:I278, :out16] => :net1125
  port [:I278, :out15] => :net1291
  port [:I278, :out14] => :I278_out14
  port [:I278, :out13] => :I278_out13
  port [:I278, :out12] => :net1121
  port [:I278, :out10] => :I278_out10
  port [:I278, :out9] => :I278_out9
  port [:I278, :out8] => :net1284
  port [:I278, :out6] => :net1115
  port [:I278, :out5] => :net1281
  port [:I278, :out4] => :I278_out4
  port [:I278, :out3] => :net1279
  port [:I278, :out2] => :net1278
  port :net1004 => [:I278, :in21]
  port :net1003 => [:I278, :in20]
  port :net1002 => [:I278, :in19]
  port :net1001 => [:I278, :in18]
  port :net1171 => [:I278, :in17]
  port :net999 => [:I278, :in16]
  port :net0552 => [:I278, :in15]
  port :I278_in14 => [:I278, :in14]
  port :I278_in13 => [:I278, :in13]
  port :net0555 => [:I278, :in12]
  port [:I278, :out1] => :I278_out1
  port [:I278, :out0] => :net1104
  port :I278_in10 => [:I278, :in10]
  port :net0640 => [:I278, :in22]
  port [:I278, :out22] => :net0544
  port :net0543 => [:I278, :in24]
  port [:I278, :out24] => :net0639
  port [:I278, :out25] => :I278_out25
  port :vdd_h => [:I278, :vdd18]
  port :I278_in25 => [:I278, :in25]
  port :net0564 => [:I278, :in2]
  port :net0561 => [:I278, :in5]
  port :I278_in1 => [:I278, :in1]
  port :I278_in4 => [:I278, :in4]
  port :I278_in9 => [:I278, :in9]
  port [:I278, :out11] => :net1287
  port :net0563 => [:I278, :in3]
  port :net0556 => [:I278, :in11]
  port :net0566 => [:I278, :in0]
  port :net0560 => [:I278, :in6]
  port :net0559 => [:I278, :in8]

  instance :I279, BwIoDdrRptrD
  port [:I279, :out21] => :net983
  port [:I279, :out20] => :net982
  port [:I279, :out19] => :net1151
  port [:I279, :out18] => :net1150
  port [:I279, :out17] => :net1149
  port [:I279, :out16] => :net963
  port [:I279, :out15] => :net971
  port [:I279, :out14] => :I279_out14
  port [:I279, :out13] => :I279_out13
  port [:I279, :out12] => :net1144
  port [:I279, :out10] => :I279_out10
  port [:I279, :out9] => :I279_out9
  port [:I279, :out8] => :net974
  port [:I279, :out6] => :net968
  port [:I279, :out5] => :net1137
  port [:I279, :out4] => :I279_out4
  port [:I279, :out3] => :net967
  port [:I279, :out2] => :net1134
  port :net1027 => [:I279, :in21]
  port :net858 => [:I279, :in20]
  port :net1025 => [:I279, :in19]
  port :net837 => [:I279, :in18]
  port :net1023 => [:I279, :in17]
  port :net839 => [:I279, :in16]
  port :net1096 => [:I279, :in15]
  port :I279_in14 => [:I279, :in14]
  port :I279_in13 => [:I279, :in13]
  port :net1266 => [:I279, :in12]
  port [:I279, :out1] => :I279_out1
  port [:I279, :out0] => :net973
  port :I279_in10 => [:I279, :in10]
  port :net0832 => [:I279, :in22]
  port [:I279, :out22] => :net0592
  port :net0591 => [:I279, :in24]
  port [:I279, :out24] => :net0831
  port [:I279, :out25] => :I279_out25
  port :vdd_h => [:I279, :vdd18]
  port :I279_in25 => [:I279, :in25]
  port :net1101 => [:I279, :in2]
  port :net1259 => [:I279, :in5]
  port :I279_in1 => [:I279, :in1]
  port :I279_in4 => [:I279, :in4]
  port :I279_in9 => [:I279, :in9]
  port [:I279, :out11] => :net1143
  port :net1257 => [:I279, :in3]
  port :net1089 => [:I279, :in11]
  port :net1254 => [:I279, :in0]
  port :net1260 => [:I279, :in6]
  port :net1100 => [:I279, :in8]

  instance :I181, BwIoDdr6sigX2Async
  port :ps_select_i_l => [:I181, :ps_select_i_l]
  port :net0387 => [:I181, :testmode_l_i_l]
  port :net0879 => [:I181, :test_mode_i_l]
  port :net0406 => [:I181, :testmode_l_i_r]
  port :net0884 => [:I181, :test_mode_i_r]
  port [:I181, :serial_out] => :I181_serial_out
  port :I181_serial_in => [:I181, :serial_in]
  port :I181_afo => [:I181, :afo]
  port [:I181, :pad_clk_so] => :pad_clk_so
  port :I181_async_pad_0_in => [:I181, :async_pad_0_in]
  port [:I181, :async_pad_0_out] => :I181_async_pad_0_out
  port [:I181, :async_pad_0_oe] => :I181_async_pad_0_oe
  port [:I181, :async_pad_0_invalid] => :I181_async_pad_0_invalid
  port :I181_async_pad_1_in => [:I181, :async_pad_1_in]
  port [:I181, :async_pad_1_out] => :I181_async_pad_1_out
  port [:I181, :async_pad_1_oe] => :I181_async_pad_1_oe
  port [:I181, :async_pad_1_invalid] => :I181_async_pad_1_invalid
  port [:I181, :afi] => :I181_afi
  port :I181_vrefcode_i_l => [:I181, :vrefcode_i_l]
  port :I181_vrefcode_i_r => [:I181, :vrefcode_i_r]
  port :dram_cb => [:I181, :dq_pad_in]
  port [:I181, :dq_pad_out] => :I181_dq_pad_out
  port [:I181, :dq_pad_oe] => :I181_dq_pad_oe
  port [:I181, :dq_pad_invalid] => :I181_dq_pad_invalid
  port [:I181, :io_dram_data_in] => :I181_io_dram_data_in
  port [:I181, :io_dram_data_in_hi] => :I181_io_dram_data_in_hi
  port :I181_data_neg => [:I181, :data_neg]
  port :I181_data_pos => [:I181, :data_pos]
  port :I181_dqs_pad_in => [:I181, :dqs_pad_in]
  port [:I181, :dqs_pad_out] => :I181_dqs_pad_out
  port [:I181, :dqs_pad_oe] => :I181_dqs_pad_oe
  port [:I181, :dqs_pad_invalid] => :I181_dqs_pad_invalid
  port [:I181, :dqs_pad_delay_src] => :I181_dqs_pad_delay_src
  port :I181_dqs_pad_delayed => [:I181, :dqs_pad_delayed]
  port :ps_select_i_r => [:I181, :ps_select_i_r]
  port [:I181, :bso] => :bso
  port :I181_ctl_data_0 => [:I181, :ctl_data_0]
  port :pad_clk_so3_si4 => [:I181, :pad_clk_si]
  port :bypass_enable_i_l => [:I181, :bypass_enable_i_l]
  port :vdd_h => [:I181, :vdd_h]
  port :net0393 => [:I181, :strobe_i_r]
  port :I181_lpf_code_i_r => [:I181, :lpf_code_i_r]
  port :net0401 => [:I181, :burst_length_four_i_r]
  port :I181_dram_io_ptr_clk_inv_i_r => [:I181, :dram_io_ptr_clk_inv_i_r]
  port :net0403 => [:I181, :dram_io_pad_enable_i_r]
  port :net0404 => [:I181, :dram_io_drive_enable_i_r]
  port :net0400 => [:I181, :rst_l_i_r]
  port :arst_l_i_r => [:I181, :arst_l_i_r]
  port :I181_pad_pos_cnt_i_r => [:I181, :pad_pos_cnt_i_r]
  port :I181_pad_neg_cnt_i_r => [:I181, :pad_neg_cnt_i_r]
  port :net0409 => [:I181, :dram_io_channel_disabled_i_r]
  port :net0410 => [:I181, :dram_io_drive_data_i_r]
  port :I181_cbu_i_r => [:I181, :cbu_i_r]
  port :I181_cbd_i_r => [:I181, :cbd_i_r]
  port :net0413 => [:I181, :se_i_r]
  port :mode_ctrl_i_r => [:I181, :mode_ctrl_i_r]
  port :shift_dr_i_r => [:I181, :shift_dr_i_r]
  port :clock_dr_i_r => [:I181, :clock_dr_i_r]
  port :hiz_n_i_r => [:I181, :hiz_n_i_r]
  port :update_dr_i_r => [:I181, :update_dr_i_r]
  port :net0386 => [:I181, :strobe_i_l]
  port :I181_lpf_code_i_l => [:I181, :lpf_code_i_l]
  port :net0374 => [:I181, :burst_length_four_i_l]
  port :I181_dram_io_ptr_clk_inv_i_l => [:I181, :dram_io_ptr_clk_inv_i_l]
  port :net0389 => [:I181, :dram_io_pad_enable_i_l]
  port :net0375 => [:I181, :dram_io_drive_enable_i_l]
  port :I181_ctl_data_1 => [:I181, :ctl_data_1]
  port :net0388 => [:I181, :rst_l_i_l]
  port :arst_l_i_l => [:I181, :arst_l_i_l]
  port :I181_pad_pos_cnt_i_l => [:I181, :pad_pos_cnt_i_l]
  port :I181_pad_neg_cnt_i_l => [:I181, :pad_neg_cnt_i_l]
  port :net0372 => [:I181, :dram_io_channel_disabled_i_l]
  port :net0377 => [:I181, :dram_io_drive_data_i_l]
  port :I181_cbu_i_l => [:I181, :cbu_i_l]
  port :I181_cbd_i_l => [:I181, :cbd_i_l]
  port :net0380 => [:I181, :se_i_l]
  port :mode_ctrl_i_l => [:I181, :mode_ctrl_i_l]
  port :shift_dr_i_l => [:I181, :shift_dr_i_l]
  port :clock_dr_i_l => [:I181, :clock_dr_i_l]
  port :hiz_n_i_l => [:I181, :hiz_n_i_l]
  port :update_dr_i_l => [:I181, :update_dr_i_l]
  port :rclk => [:I181, :rclk]
  port :bypass_enable_i_r => [:I181, :bypass_enable_i_r]
  port :bso3_bsi4 => [:I181, :bsi]

  instance :I280, BwIoDdrRptrD
  port [:I280, :out21] => :net1004
  port [:I280, :out20] => :net1003
  port [:I280, :out19] => :net1002
  port [:I280, :out18] => :net1001
  port [:I280, :out17] => :net1171
  port [:I280, :out16] => :net999
  port [:I280, :out15] => :net1169
  port [:I280, :out14] => :I280_out14
  port [:I280, :out13] => :I280_out13
  port [:I280, :out12] => :net1166
  port [:I280, :out10] => :I280_out10
  port [:I280, :out9] => :I280_out9
  port [:I280, :out8] => :net991
  port [:I280, :out6] => :net1160
  port [:I280, :out5] => :net1159
  port [:I280, :out4] => :I280_out4
  port [:I280, :out3] => :net1157
  port [:I280, :out2] => :net1156
  port :net1049 => [:I280, :in21]
  port :net879 => [:I280, :in20]
  port :net1047 => [:I280, :in19]
  port :net1046 => [:I280, :in18]
  port :net1045 => [:I280, :in17]
  port :net875 => [:I280, :in16]
  port :net1291 => [:I280, :in15]
  port :I280_in14 => [:I280, :in14]
  port :I280_in13 => [:I280, :in13]
  port :net1121 => [:I280, :in12]
  port [:I280, :out1] => :I280_out1
  port [:I280, :out0] => :net1154
  port :I280_in10 => [:I280, :in10]
  port :net0736 => [:I280, :in22]
  port [:I280, :out22] => :net0640
  port :net0639 => [:I280, :in24]
  port [:I280, :out24] => :net0735
  port [:I280, :out25] => :I280_out25
  port :vdd_h => [:I280, :vdd18]
  port :I280_in25 => [:I280, :in25]
  port :net1278 => [:I280, :in2]
  port :net1281 => [:I280, :in5]
  port :I280_in1 => [:I280, :in1]
  port :I280_in4 => [:I280, :in4]
  port :I280_in9 => [:I280, :in9]
  port [:I280, :out11] => :net994
  port :net1279 => [:I280, :in3]
  port :net1287 => [:I280, :in11]
  port :net1104 => [:I280, :in0]
  port :net1115 => [:I280, :in6]
  port :net1284 => [:I280, :in8]

  instance :I281, BwIoDdrRptrD
  port [:I281, :out21] => :net1027
  port [:I281, :out20] => :net858
  port [:I281, :out19] => :net1025
  port [:I281, :out18] => :net837
  port [:I281, :out17] => :net1023
  port [:I281, :out16] => :net839
  port [:I281, :out15] => :net847
  port [:I281, :out14] => :I281_out14
  port [:I281, :out13] => :I281_out13
  port [:I281, :out12] => :net846
  port [:I281, :out10] => :I281_out10
  port [:I281, :out9] => :I281_out9
  port [:I281, :out8] => :net850
  port [:I281, :out6] => :net844
  port [:I281, :out5] => :net852
  port [:I281, :out4] => :I281_out4
  port [:I281, :out3] => :net843
  port [:I281, :out2] => :net1008
  port :net0398 => [:I281, :in21]
  port :net0397 => [:I281, :in20]
  port :net0369 => [:I281, :in19]
  port :net0368 => [:I281, :in18]
  port :net0394 => [:I281, :in17]
  port :net0370 => [:I281, :in16]
  port :net971 => [:I281, :in15]
  port :I281_in14 => [:I281, :in14]
  port :I281_in13 => [:I281, :in13]
  port :net1144 => [:I281, :in12]
  port [:I281, :out1] => :I281_out1
  port [:I281, :out0] => :net1006
  port :I281_in10 => [:I281, :in10]
  port :net0688 => [:I281, :in22]
  port [:I281, :out22] => :net0832
  port :net0831 => [:I281, :in24]
  port [:I281, :out24] => :net0687
  port [:I281, :out25] => :I281_out25
  port :vdd_h => [:I281, :vdd18]
  port :I281_in25 => [:I281, :in25]
  port :net1134 => [:I281, :in2]
  port :net1137 => [:I281, :in5]
  port :I281_in1 => [:I281, :in1]
  port :I281_in4 => [:I281, :in4]
  port :I281_in9 => [:I281, :in9]
  port [:I281, :out11] => :net1017
  port :net967 => [:I281, :in3]
  port :net1143 => [:I281, :in11]
  port :net973 => [:I281, :in0]
  port :net968 => [:I281, :in6]
  port :net974 => [:I281, :in8]

  instance :I282, BwIoDdrRptrD
  port [:I282, :out21] => :net1049
  port [:I282, :out20] => :net879
  port [:I282, :out19] => :net1047
  port [:I282, :out18] => :net1046
  port [:I282, :out17] => :net1045
  port [:I282, :out16] => :net875
  port [:I282, :out15] => :net1043
  port [:I282, :out14] => :I282_out14
  port [:I282, :out13] => :I282_out13
  port [:I282, :out12] => :net871
  port [:I282, :out10] => :I282_out10
  port [:I282, :out9] => :I282_out9
  port [:I282, :out8] => :net1036
  port [:I282, :out6] => :net865
  port [:I282, :out5] => :net1033
  port [:I282, :out4] => :I282_out4
  port [:I282, :out3] => :net862
  port [:I282, :out2] => :net1030
  port :net0419 => [:I282, :in21]
  port :net0418 => [:I282, :in20]
  port :net0417 => [:I282, :in19]
  port :net0416 => [:I282, :in18]
  port :net0415 => [:I282, :in17]
  port :net0414 => [:I282, :in16]
  port :net1169 => [:I282, :in15]
  port :I282_in14 => [:I282, :in14]
  port :I282_in13 => [:I282, :in13]
  port :net1166 => [:I282, :in12]
  port [:I282, :out1] => :I282_out1
  port [:I282, :out0] => :net1028
  port :I282_in10 => [:I282, :in10]
  port :net0784 => [:I282, :in22]
  port [:I282, :out22] => :net0736
  port :net0735 => [:I282, :in24]
  port [:I282, :out24] => :net0783
  port [:I282, :out25] => :I282_out25
  port :vdd_h => [:I282, :vdd18]
  port :I282_in25 => [:I282, :in25]
  port :net1156 => [:I282, :in2]
  port :net1159 => [:I282, :in5]
  port :I282_in1 => [:I282, :in1]
  port :I282_in4 => [:I282, :in4]
  port :I282_in9 => [:I282, :in9]
  port [:I282, :out11] => :net870
  port :net1157 => [:I282, :in3]
  port :net994 => [:I282, :in11]
  port :net1154 => [:I282, :in0]
  port :net1160 => [:I282, :in6]
  port :net991 => [:I282, :in8]

  instance :I283, BwIoDdrRptrD
  port [:I283, :out21] => :net0398
  port [:I283, :out20] => :net0397
  port [:I283, :out19] => :net0369
  port [:I283, :out18] => :net0368
  port [:I283, :out17] => :net0394
  port [:I283, :out16] => :net0370
  port [:I283, :out15] => :net0380
  port [:I283, :out14] => :I283_out14
  port [:I283, :out13] => :I283_out13
  port [:I283, :out12] => :net0377
  port [:I283, :out10] => :I283_out10
  port [:I283, :out9] => :I283_out9
  port [:I283, :out8] => :net0387
  port [:I283, :out6] => :net0375
  port [:I283, :out5] => :net0389
  port [:I283, :out4] => :I283_out4
  port [:I283, :out3] => :net0374
  port [:I283, :out2] => :net0388
  port :bypass_enable_i_l => [:I283, :in21]
  port :hiz_n_i_l => [:I283, :in20]
  port :clock_dr_i_l => [:I283, :in19]
  port :shift_dr_i_l => [:I283, :in18]
  port :update_dr_i_l => [:I283, :in17]
  port :mode_ctrl_i_l => [:I283, :in16]
  port :net847 => [:I283, :in15]
  port :I283_in14 => [:I283, :in14]
  port :I283_in13 => [:I283, :in13]
  port :net846 => [:I283, :in12]
  port [:I283, :out1] => :I283_out1
  port [:I283, :out0] => :net0386
  port :I283_in10 => [:I283, :in10]
  port :ps_select_i_l => [:I283, :in22]
  port [:I283, :out22] => :net0688
  port :net0687 => [:I283, :in24]
  port [:I283, :out24] => :net0879
  port [:I283, :out25] => :I283_out25
  port :vdd_h => [:I283, :vdd18]
  port :I283_in25 => [:I283, :in25]
  port :net1008 => [:I283, :in2]
  port :net852 => [:I283, :in5]
  port :I283_in1 => [:I283, :in1]
  port :I283_in4 => [:I283, :in4]
  port :I283_in9 => [:I283, :in9]
  port [:I283, :out11] => :net0372
  port :net843 => [:I283, :in3]
  port :net1017 => [:I283, :in11]
  port :net1006 => [:I283, :in0]
  port :net844 => [:I283, :in6]
  port :net850 => [:I283, :in8]

  instance :I284, BwIoDdrRptrD
  port [:I284, :out21] => :net0419
  port [:I284, :out20] => :net0418
  port [:I284, :out19] => :net0417
  port [:I284, :out18] => :net0416
  port [:I284, :out17] => :net0415
  port [:I284, :out16] => :net0414
  port [:I284, :out15] => :net0413
  port [:I284, :out14] => :I284_out14
  port [:I284, :out13] => :I284_out13
  port [:I284, :out12] => :net0410
  port [:I284, :out10] => :I284_out10
  port [:I284, :out9] => :I284_out9
  port [:I284, :out8] => :net0406
  port [:I284, :out6] => :net0404
  port [:I284, :out5] => :net0403
  port [:I284, :out4] => :I284_out4
  port [:I284, :out3] => :net0401
  port [:I284, :out2] => :net0400
  port :bypass_enable_i_r => [:I284, :in21]
  port :hiz_n_i_r => [:I284, :in20]
  port :clock_dr_i_r => [:I284, :in19]
  port :shift_dr_i_r => [:I284, :in18]
  port :update_dr_i_r => [:I284, :in17]
  port :mode_ctrl_i_r => [:I284, :in16]
  port :net1043 => [:I284, :in15]
  port :I284_in14 => [:I284, :in14]
  port :I284_in13 => [:I284, :in13]
  port :net871 => [:I284, :in12]
  port [:I284, :out1] => :I284_out1
  port [:I284, :out0] => :net0393
  port :I284_in10 => [:I284, :in10]
  port :ps_select_i_r => [:I284, :in22]
  port [:I284, :out22] => :net0784
  port :net0783 => [:I284, :in24]
  port [:I284, :out24] => :net0884
  port [:I284, :out25] => :I284_out25
  port :vdd_h => [:I284, :vdd18]
  port :I284_in25 => [:I284, :in25]
  port :net1030 => [:I284, :in2]
  port :net1033 => [:I284, :in5]
  port :I284_in1 => [:I284, :in1]
  port :I284_in4 => [:I284, :in4]
  port :I284_in9 => [:I284, :in9]
  port [:I284, :out11] => :net0409
  port :net862 => [:I284, :in3]
  port :net870 => [:I284, :in11]
  port :net1028 => [:I284, :in0]
  port :net865 => [:I284, :in6]
  port :net1036 => [:I284, :in8]

  behavior do
    spare_ddr_pin <= spare_ddr_pin_in
    dram_cs_l <= dram_cs_l_in
    dram_cb <= dram_cb_in
    dram_addr <= dram_addr_in
    dram_ba <= dram_ba_in
    dram_we_l <= dram_we_l_in
    dram_cas_l <= dram_cas_l_in
    dram_dq_pin_127 <= dram_dq_pin_127_in
    dram_dq_pin_126 <= dram_dq_pin_126_in
    dram_dq_pin_125 <= dram_dq_pin_125_in
    dram_dq_pin_124 <= dram_dq_pin_124_in
    dram_dq_pin_123 <= dram_dq_pin_123_in
    dram_dq_pin_122 <= dram_dq_pin_122_in
    dram_dq_pin_121 <= dram_dq_pin_121_in
    dram_dq_pin_120 <= dram_dq_pin_120_in
    dram_dq_pin_119 <= dram_dq_pin_119_in
    dram_dq_pin_118 <= dram_dq_pin_118_in
    dram_dq_pin_117 <= dram_dq_pin_117_in
    dram_dq_pin_116 <= dram_dq_pin_116_in
    dram_dq_pin_115 <= dram_dq_pin_115_in
    dram_dq_pin_114 <= dram_dq_pin_114_in
    dram_dq_pin_113 <= dram_dq_pin_113_in
    dram_dq_pin_112 <= dram_dq_pin_112_in
    dram_dq_pin_111 <= dram_dq_pin_111_in
    dram_dq_pin_110 <= dram_dq_pin_110_in
    dram_dq_pin_109 <= dram_dq_pin_109_in
    dram_dq_pin_108 <= dram_dq_pin_108_in
    dram_dq_pin_107 <= dram_dq_pin_107_in
    dram_dq_pin_106 <= dram_dq_pin_106_in
    dram_dq_pin_105 <= dram_dq_pin_105_in
    dram_dq_pin_104 <= dram_dq_pin_104_in
    dram_dq_pin_103 <= dram_dq_pin_103_in
    dram_dq_pin_102 <= dram_dq_pin_102_in
    dram_dq_pin_101 <= dram_dq_pin_101_in
    dram_dq_pin_100 <= dram_dq_pin_100_in
    dram_dq_pin_99 <= dram_dq_pin_99_in
    dram_dq_pin_98 <= dram_dq_pin_98_in
    dram_dq_pin_97 <= dram_dq_pin_97_in
    dram_dq_pin_96 <= dram_dq_pin_96_in
    dram_ras_l <= dram_ras_l_in
    dram_dqs_pin_7 <= dram_dqs_pin_7_in
    dram_dqs_pin_6 <= dram_dqs_pin_6_in
    dram_dqs_pin_5 <= dram_dqs_pin_5_in
    dram_dqs_pin_4 <= dram_dqs_pin_4_in
    dram_dq_pin_63 <= dram_dq_pin_63_in
    dram_dq_pin_62 <= dram_dq_pin_62_in
    dram_dq_pin_61 <= dram_dq_pin_61_in
    dram_dq_pin_60 <= dram_dq_pin_60_in
    dram_dq_pin_59 <= dram_dq_pin_59_in
    dram_dq_pin_58 <= dram_dq_pin_58_in
    dram_dq_pin_57 <= dram_dq_pin_57_in
    dram_dq_pin_56 <= dram_dq_pin_56_in
    dram_dq_pin_55 <= dram_dq_pin_55_in
    dram_dq_pin_54 <= dram_dq_pin_54_in
    dram_dq_pin_53 <= dram_dq_pin_53_in
    dram_dq_pin_52 <= dram_dq_pin_52_in
    dram_dq_pin_51 <= dram_dq_pin_51_in
    dram_dq_pin_50 <= dram_dq_pin_50_in
    dram_dq_pin_49 <= dram_dq_pin_49_in
    dram_dq_pin_48 <= dram_dq_pin_48_in
    dram_dq_pin_47 <= dram_dq_pin_47_in
    dram_dq_pin_46 <= dram_dq_pin_46_in
    dram_dq_pin_45 <= dram_dq_pin_45_in
    dram_dq_pin_44 <= dram_dq_pin_44_in
    dram_dq_pin_43 <= dram_dq_pin_43_in
    dram_dq_pin_42 <= dram_dq_pin_42_in
    dram_dq_pin_41 <= dram_dq_pin_41_in
    dram_dq_pin_40 <= dram_dq_pin_40_in
    dram_dq_pin_39 <= dram_dq_pin_39_in
    dram_dq_pin_38 <= dram_dq_pin_38_in
    dram_dq_pin_37 <= dram_dq_pin_37_in
    dram_dq_pin_36 <= dram_dq_pin_36_in
    dram_dq_pin_35 <= dram_dq_pin_35_in
    dram_dq_pin_34 <= dram_dq_pin_34_in
    dram_dq_pin_33 <= dram_dq_pin_33_in
    dram_dq_pin_32 <= dram_dq_pin_32_in
    dram_dqs_pin_35 <= dram_dqs_pin_35_in
    dram_dqs_pin_34 <= dram_dqs_pin_34_in
    dram_dqs_pin_33 <= dram_dqs_pin_33_in
    dram_dqs_pin_32 <= dram_dqs_pin_32_in
    dram_dqs_pin_31 <= dram_dqs_pin_31_in
    dram_dqs_pin_16 <= dram_dqs_pin_16_in
    dram_dqs_pin_15 <= dram_dqs_pin_15_in
    dram_dqs_pin_14 <= dram_dqs_pin_14_in
    dram_dqs_pin_13 <= dram_dqs_pin_13_in
    dram_dqs_pin_26 <= dram_dqs_pin_26_in
    dram_dqs_pin_25 <= dram_dqs_pin_25_in
    dram_dqs_pin_24 <= dram_dqs_pin_24_in
    dram_dqs_pin_23 <= dram_dqs_pin_23_in
    dram_dqs_pin_22 <= dram_dqs_pin_22_in
    arst_l_out <= arst_l_i_l
    self.I0_serial_in <= serial_in[15..0]
    self.I0_afo <= afo[15..0]
    self.I0_vrefcode_i_l <= cat(
      net0527_0_0, net0527_1_1, net0527_2_2, net0527_3_3, net0527_4_4, net0527_5_5, net0527_6_6,
      net0527_7_7
    )
    self.I0_vrefcode_i_r <= cat(
      net0578_0_0, net0578_1_1, net0578_2_2, net0578_3_3, net0578_4_4, net0578_5_5, net0578_6_6,
      net0578_7_7
    )
    self.I0_data_neg <= cat(
      dram_io_data_out_pin_247, dram_io_data_out_pin_246, dram_io_data_out_pin_245,
      dram_io_data_out_pin_244, dram_io_data_out_pin_243, dram_io_data_out_pin_242,
      dram_io_data_out_pin_241, dram_io_data_out_pin_240, dram_io_data_out_pin_183,
      dram_io_data_out_pin_182, dram_io_data_out_pin_181, dram_io_data_out_pin_180,
      dram_io_data_out_pin_179, dram_io_data_out_pin_178, dram_io_data_out_pin_177,
      dram_io_data_out_pin_176
    )
    self.I0_data_pos <= cat(
      dram_io_data_out_pin_103, dram_io_data_out_pin_102, dram_io_data_out_pin_101,
      dram_io_data_out_pin_100, dram_io_data_out_pin_99, dram_io_data_out_pin_98,
      dram_io_data_out_pin_97, dram_io_data_out_pin_96, dram_io_data_out_pin_39,
      dram_io_data_out_pin_38, dram_io_data_out_pin_37, dram_io_data_out_pin_36,
      dram_io_data_out_pin_35, dram_io_data_out_pin_34, dram_io_data_out_pin_33,
      dram_io_data_out_pin_32
    )
    io_dram_data_in_pin_32 <= self.I0_io_dram_data_in[0]
    io_dram_data_in_pin_33 <= self.I0_io_dram_data_in[1]
    io_dram_data_in_pin_34 <= self.I0_io_dram_data_in[2]
    io_dram_data_in_pin_35 <= self.I0_io_dram_data_in[3]
    io_dram_data_in_pin_36 <= self.I0_io_dram_data_in[4]
    io_dram_data_in_pin_37 <= self.I0_io_dram_data_in[5]
    io_dram_data_in_pin_38 <= self.I0_io_dram_data_in[6]
    io_dram_data_in_pin_39 <= self.I0_io_dram_data_in[7]
    io_dram_data_in_pin_96 <= self.I0_io_dram_data_in[8]
    io_dram_data_in_pin_97 <= self.I0_io_dram_data_in[9]
    io_dram_data_in_pin_98 <= self.I0_io_dram_data_in[10]
    io_dram_data_in_pin_99 <= self.I0_io_dram_data_in[11]
    io_dram_data_in_pin_100 <= self.I0_io_dram_data_in[12]
    io_dram_data_in_pin_101 <= self.I0_io_dram_data_in[13]
    io_dram_data_in_pin_102 <= self.I0_io_dram_data_in[14]
    io_dram_data_in_pin_103 <= self.I0_io_dram_data_in[15]
    io_dram_data_in_pin_160 <= self.I0_io_dram_data_in_hi[0]
    io_dram_data_in_pin_161 <= self.I0_io_dram_data_in_hi[1]
    io_dram_data_in_pin_162 <= self.I0_io_dram_data_in_hi[2]
    io_dram_data_in_pin_163 <= self.I0_io_dram_data_in_hi[3]
    io_dram_data_in_pin_164 <= self.I0_io_dram_data_in_hi[4]
    io_dram_data_in_pin_165 <= self.I0_io_dram_data_in_hi[5]
    io_dram_data_in_pin_166 <= self.I0_io_dram_data_in_hi[6]
    io_dram_data_in_pin_167 <= self.I0_io_dram_data_in_hi[7]
    io_dram_data_in_pin_224 <= self.I0_io_dram_data_in_hi[8]
    io_dram_data_in_pin_225 <= self.I0_io_dram_data_in_hi[9]
    io_dram_data_in_pin_226 <= self.I0_io_dram_data_in_hi[10]
    io_dram_data_in_pin_227 <= self.I0_io_dram_data_in_hi[11]
    io_dram_data_in_pin_228 <= self.I0_io_dram_data_in_hi[12]
    io_dram_data_in_pin_229 <= self.I0_io_dram_data_in_hi[13]
    io_dram_data_in_pin_230 <= self.I0_io_dram_data_in_hi[14]
    io_dram_data_in_pin_231 <= self.I0_io_dram_data_in_hi[15]
    self.I0_dq_pad_in <= cat(
      dram_dq_pin_103, dram_dq_pin_102, dram_dq_pin_101, dram_dq_pin_100, dram_dq_pin_99,
      dram_dq_pin_98, dram_dq_pin_97, dram_dq_pin_96, dram_dq_pin_39, dram_dq_pin_38, dram_dq_pin_37,
      dram_dq_pin_36, dram_dq_pin_35, dram_dq_pin_34, dram_dq_pin_33, dram_dq_pin_32
    )
    dram_dq_pin_32_out <= self.I0_dq_pad_out[0]
    dram_dq_pin_33_out <= self.I0_dq_pad_out[1]
    dram_dq_pin_34_out <= self.I0_dq_pad_out[2]
    dram_dq_pin_35_out <= self.I0_dq_pad_out[3]
    dram_dq_pin_36_out <= self.I0_dq_pad_out[4]
    dram_dq_pin_37_out <= self.I0_dq_pad_out[5]
    dram_dq_pin_38_out <= self.I0_dq_pad_out[6]
    dram_dq_pin_39_out <= self.I0_dq_pad_out[7]
    dram_dq_pin_96_out <= self.I0_dq_pad_out[8]
    dram_dq_pin_97_out <= self.I0_dq_pad_out[9]
    dram_dq_pin_98_out <= self.I0_dq_pad_out[10]
    dram_dq_pin_99_out <= self.I0_dq_pad_out[11]
    dram_dq_pin_100_out <= self.I0_dq_pad_out[12]
    dram_dq_pin_101_out <= self.I0_dq_pad_out[13]
    dram_dq_pin_102_out <= self.I0_dq_pad_out[14]
    dram_dq_pin_103_out <= self.I0_dq_pad_out[15]
    dram_dq_pin_32_oe <= self.I0_dq_pad_oe[0]
    dram_dq_pin_33_oe <= self.I0_dq_pad_oe[1]
    dram_dq_pin_34_oe <= self.I0_dq_pad_oe[2]
    dram_dq_pin_35_oe <= self.I0_dq_pad_oe[3]
    dram_dq_pin_36_oe <= self.I0_dq_pad_oe[4]
    dram_dq_pin_37_oe <= self.I0_dq_pad_oe[5]
    dram_dq_pin_38_oe <= self.I0_dq_pad_oe[6]
    dram_dq_pin_39_oe <= self.I0_dq_pad_oe[7]
    dram_dq_pin_96_oe <= self.I0_dq_pad_oe[8]
    dram_dq_pin_97_oe <= self.I0_dq_pad_oe[9]
    dram_dq_pin_98_oe <= self.I0_dq_pad_oe[10]
    dram_dq_pin_99_oe <= self.I0_dq_pad_oe[11]
    dram_dq_pin_100_oe <= self.I0_dq_pad_oe[12]
    dram_dq_pin_101_oe <= self.I0_dq_pad_oe[13]
    dram_dq_pin_102_oe <= self.I0_dq_pad_oe[14]
    dram_dq_pin_103_oe <= self.I0_dq_pad_oe[15]
    dram_dq_pin_32_invalid <= self.I0_dq_pad_invalid[0]
    dram_dq_pin_33_invalid <= self.I0_dq_pad_invalid[1]
    dram_dq_pin_34_invalid <= self.I0_dq_pad_invalid[2]
    dram_dq_pin_35_invalid <= self.I0_dq_pad_invalid[3]
    dram_dq_pin_36_invalid <= self.I0_dq_pad_invalid[4]
    dram_dq_pin_37_invalid <= self.I0_dq_pad_invalid[5]
    dram_dq_pin_38_invalid <= self.I0_dq_pad_invalid[6]
    dram_dq_pin_39_invalid <= self.I0_dq_pad_invalid[7]
    dram_dq_pin_96_invalid <= self.I0_dq_pad_invalid[8]
    dram_dq_pin_97_invalid <= self.I0_dq_pad_invalid[9]
    dram_dq_pin_98_invalid <= self.I0_dq_pad_invalid[10]
    dram_dq_pin_99_invalid <= self.I0_dq_pad_invalid[11]
    dram_dq_pin_100_invalid <= self.I0_dq_pad_invalid[12]
    dram_dq_pin_101_invalid <= self.I0_dq_pad_invalid[13]
    dram_dq_pin_102_invalid <= self.I0_dq_pad_invalid[14]
    dram_dq_pin_103_invalid <= self.I0_dq_pad_invalid[15]
    self.I0_lpf_code_i_r <= cat(net0565_0_0, net0565_1_1, net0565_2_2, net0565_3_3, net0565_4_4)
    self.I0_dram_io_ptr_clk_inv_i_r <= cat(net0562_0_0, net0562_1_1)
    self.I0_pad_pos_cnt_i_r <= cat(net0558_0_0, net0558_1_1)
    self.I0_pad_neg_cnt_i_r <= cat(net0557_0_0, net0557_1_1)
    self.I0_cbu_i_r <= cat(
      net0309_0_0, net0309_1_1, net0309_2_2, net0309_3_3, net0309_4_4, net0309_5_5, net0309_6_6,
      net0309_7_7
    )
    self.I0_cbd_i_r <= cat(
      net0326_0_0, net0326_1_1, net0326_2_2, net0326_3_3, net0326_4_4, net0326_5_5, net0326_6_6,
      net0326_7_7
    )
    self.I0_dqs_pad_in <= cat(dram_dqs_pin_31, dram_dqs_pin_22, dram_dqs_pin_13, dram_dqs_pin_4)
    dram_dqs_pin_4_out <= self.I0_dqs_pad_out[0]
    dram_dqs_pin_13_out <= self.I0_dqs_pad_out[1]
    dram_dqs_pin_22_out <= self.I0_dqs_pad_out[2]
    dram_dqs_pin_31_out <= self.I0_dqs_pad_out[3]
    dram_dqs_pin_4_oe <= self.I0_dqs_pad_oe[0]
    dram_dqs_pin_13_oe <= self.I0_dqs_pad_oe[1]
    dram_dqs_pin_22_oe <= self.I0_dqs_pad_oe[2]
    dram_dqs_pin_31_oe <= self.I0_dqs_pad_oe[3]
    dram_dqs_pin_4_invalid <= self.I0_dqs_pad_invalid[0]
    dram_dqs_pin_13_invalid <= self.I0_dqs_pad_invalid[1]
    dram_dqs_pin_22_invalid <= self.I0_dqs_pad_invalid[2]
    dram_dqs_pin_31_invalid <= self.I0_dqs_pad_invalid[3]
    dram_dqs_pin_4_delay_src <= self.I0_dqs_pad_delay_src[0]
    dram_dqs_pin_13_delay_src <= self.I0_dqs_pad_delay_src[1]
    dram_dqs_pin_22_delay_src <= self.I0_dqs_pad_delay_src[2]
    dram_dqs_pin_31_delay_src <= self.I0_dqs_pad_delay_src[3]
    self.I0_dqs_pad_delayed <= cat(
      dram_dqs_pin_31_delayed, dram_dqs_pin_22_delayed, dram_dqs_pin_13_delayed,
      dram_dqs_pin_4_delayed
    )
    dram_addr_out <= self.I0_ctl_pad_0_out
    dram_addr_oe <= self.I0_ctl_pad_0_oe
    dram_addr_invalid <= self.I0_ctl_pad_0_invalid
    self.I0_ctl_pad_1_in <= dram_ba[1]
    self.I0_ctl_pad_2_in <= dram_ba[0]
    self.I0_ctl_data_1 <= dram_io_bank[1]
    self.I0_ctl_data_2 <= dram_io_bank[0]
    self.I0_lpf_code_i_l <= cat(net0517_0_0, net0517_1_1, net0517_2_2, net0517_3_3, net0517_4_4)
    self.I0_dram_io_ptr_clk_inv_i_l <= cat(net0514_0_0, net0514_1_1)
    self.I0_pad_pos_cnt_i_l <= cat(net0510_0_0, net0510_1_1)
    self.I0_pad_neg_cnt_i_l <= cat(net0509_0_0, net0509_1_1)
    self.I0_cbu_i_l <= cat(
      net0324_0_0, net0324_1_1, net0324_2_2, net0324_3_3, net0324_4_4, net0324_5_5, net0324_6_6,
      net0324_7_7
    )
    self.I0_cbd_i_l <= cat(
      net0317_0_0, net0317_1_1, net0317_2_2, net0317_3_3, net0317_4_4, net0317_5_5, net0317_6_6,
      net0317_7_7
    )
    self.I1_serial_in <= serial_in[31..16]
    self.I1_afo <= afo[31..16]
    self.I1_vrefcode_i_l <= cat(
      net0629_0_0, net0629_1_1, net0629_2_2, net0629_3_3, net0629_4_4, net0629_5_5, net0629_6_6,
      net0629_7_7
    )
    self.I1_vrefcode_i_r <= cat(
      net0680_0_0, net0680_1_1, net0680_2_2, net0680_3_3, net0680_4_4, net0680_5_5, net0680_6_6,
      net0680_7_7
    )
    self.I1_data_neg <= cat(
      dram_io_data_out_pin_255, dram_io_data_out_pin_254, dram_io_data_out_pin_253,
      dram_io_data_out_pin_252, dram_io_data_out_pin_251, dram_io_data_out_pin_250,
      dram_io_data_out_pin_249, dram_io_data_out_pin_248, dram_io_data_out_pin_191,
      dram_io_data_out_pin_190, dram_io_data_out_pin_189, dram_io_data_out_pin_188,
      dram_io_data_out_pin_187, dram_io_data_out_pin_186, dram_io_data_out_pin_185,
      dram_io_data_out_pin_184
    )
    self.I1_data_pos <= cat(
      dram_io_data_out_pin_111, dram_io_data_out_pin_110, dram_io_data_out_pin_109,
      dram_io_data_out_pin_108, dram_io_data_out_pin_107, dram_io_data_out_pin_106,
      dram_io_data_out_pin_105, dram_io_data_out_pin_104, dram_io_data_out_pin_47,
      dram_io_data_out_pin_46, dram_io_data_out_pin_45, dram_io_data_out_pin_44,
      dram_io_data_out_pin_43, dram_io_data_out_pin_42, dram_io_data_out_pin_41,
      dram_io_data_out_pin_40
    )
    io_dram_data_in_pin_40 <= self.I1_io_dram_data_in[0]
    io_dram_data_in_pin_41 <= self.I1_io_dram_data_in[1]
    io_dram_data_in_pin_42 <= self.I1_io_dram_data_in[2]
    io_dram_data_in_pin_43 <= self.I1_io_dram_data_in[3]
    io_dram_data_in_pin_44 <= self.I1_io_dram_data_in[4]
    io_dram_data_in_pin_45 <= self.I1_io_dram_data_in[5]
    io_dram_data_in_pin_46 <= self.I1_io_dram_data_in[6]
    io_dram_data_in_pin_47 <= self.I1_io_dram_data_in[7]
    io_dram_data_in_pin_104 <= self.I1_io_dram_data_in[8]
    io_dram_data_in_pin_105 <= self.I1_io_dram_data_in[9]
    io_dram_data_in_pin_106 <= self.I1_io_dram_data_in[10]
    io_dram_data_in_pin_107 <= self.I1_io_dram_data_in[11]
    io_dram_data_in_pin_108 <= self.I1_io_dram_data_in[12]
    io_dram_data_in_pin_109 <= self.I1_io_dram_data_in[13]
    io_dram_data_in_pin_110 <= self.I1_io_dram_data_in[14]
    io_dram_data_in_pin_111 <= self.I1_io_dram_data_in[15]
    io_dram_data_in_pin_168 <= self.I1_io_dram_data_in_hi[0]
    io_dram_data_in_pin_169 <= self.I1_io_dram_data_in_hi[1]
    io_dram_data_in_pin_170 <= self.I1_io_dram_data_in_hi[2]
    io_dram_data_in_pin_171 <= self.I1_io_dram_data_in_hi[3]
    io_dram_data_in_pin_172 <= self.I1_io_dram_data_in_hi[4]
    io_dram_data_in_pin_173 <= self.I1_io_dram_data_in_hi[5]
    io_dram_data_in_pin_174 <= self.I1_io_dram_data_in_hi[6]
    io_dram_data_in_pin_175 <= self.I1_io_dram_data_in_hi[7]
    io_dram_data_in_pin_232 <= self.I1_io_dram_data_in_hi[8]
    io_dram_data_in_pin_233 <= self.I1_io_dram_data_in_hi[9]
    io_dram_data_in_pin_234 <= self.I1_io_dram_data_in_hi[10]
    io_dram_data_in_pin_235 <= self.I1_io_dram_data_in_hi[11]
    io_dram_data_in_pin_236 <= self.I1_io_dram_data_in_hi[12]
    io_dram_data_in_pin_237 <= self.I1_io_dram_data_in_hi[13]
    io_dram_data_in_pin_238 <= self.I1_io_dram_data_in_hi[14]
    io_dram_data_in_pin_239 <= self.I1_io_dram_data_in_hi[15]
    self.I1_dq_pad_in <= cat(
      dram_dq_pin_111, dram_dq_pin_110, dram_dq_pin_109, dram_dq_pin_108, dram_dq_pin_107,
      dram_dq_pin_106, dram_dq_pin_105, dram_dq_pin_104, dram_dq_pin_47, dram_dq_pin_46,
      dram_dq_pin_45, dram_dq_pin_44, dram_dq_pin_43, dram_dq_pin_42, dram_dq_pin_41, dram_dq_pin_40
    )
    dram_dq_pin_40_out <= self.I1_dq_pad_out[0]
    dram_dq_pin_41_out <= self.I1_dq_pad_out[1]
    dram_dq_pin_42_out <= self.I1_dq_pad_out[2]
    dram_dq_pin_43_out <= self.I1_dq_pad_out[3]
    dram_dq_pin_44_out <= self.I1_dq_pad_out[4]
    dram_dq_pin_45_out <= self.I1_dq_pad_out[5]
    dram_dq_pin_46_out <= self.I1_dq_pad_out[6]
    dram_dq_pin_47_out <= self.I1_dq_pad_out[7]
    dram_dq_pin_104_out <= self.I1_dq_pad_out[8]
    dram_dq_pin_105_out <= self.I1_dq_pad_out[9]
    dram_dq_pin_106_out <= self.I1_dq_pad_out[10]
    dram_dq_pin_107_out <= self.I1_dq_pad_out[11]
    dram_dq_pin_108_out <= self.I1_dq_pad_out[12]
    dram_dq_pin_109_out <= self.I1_dq_pad_out[13]
    dram_dq_pin_110_out <= self.I1_dq_pad_out[14]
    dram_dq_pin_111_out <= self.I1_dq_pad_out[15]
    dram_dq_pin_40_oe <= self.I1_dq_pad_oe[0]
    dram_dq_pin_41_oe <= self.I1_dq_pad_oe[1]
    dram_dq_pin_42_oe <= self.I1_dq_pad_oe[2]
    dram_dq_pin_43_oe <= self.I1_dq_pad_oe[3]
    dram_dq_pin_44_oe <= self.I1_dq_pad_oe[4]
    dram_dq_pin_45_oe <= self.I1_dq_pad_oe[5]
    dram_dq_pin_46_oe <= self.I1_dq_pad_oe[6]
    dram_dq_pin_47_oe <= self.I1_dq_pad_oe[7]
    dram_dq_pin_104_oe <= self.I1_dq_pad_oe[8]
    dram_dq_pin_105_oe <= self.I1_dq_pad_oe[9]
    dram_dq_pin_106_oe <= self.I1_dq_pad_oe[10]
    dram_dq_pin_107_oe <= self.I1_dq_pad_oe[11]
    dram_dq_pin_108_oe <= self.I1_dq_pad_oe[12]
    dram_dq_pin_109_oe <= self.I1_dq_pad_oe[13]
    dram_dq_pin_110_oe <= self.I1_dq_pad_oe[14]
    dram_dq_pin_111_oe <= self.I1_dq_pad_oe[15]
    dram_dq_pin_40_invalid <= self.I1_dq_pad_invalid[0]
    dram_dq_pin_41_invalid <= self.I1_dq_pad_invalid[1]
    dram_dq_pin_42_invalid <= self.I1_dq_pad_invalid[2]
    dram_dq_pin_43_invalid <= self.I1_dq_pad_invalid[3]
    dram_dq_pin_44_invalid <= self.I1_dq_pad_invalid[4]
    dram_dq_pin_45_invalid <= self.I1_dq_pad_invalid[5]
    dram_dq_pin_46_invalid <= self.I1_dq_pad_invalid[6]
    dram_dq_pin_47_invalid <= self.I1_dq_pad_invalid[7]
    dram_dq_pin_104_invalid <= self.I1_dq_pad_invalid[8]
    dram_dq_pin_105_invalid <= self.I1_dq_pad_invalid[9]
    dram_dq_pin_106_invalid <= self.I1_dq_pad_invalid[10]
    dram_dq_pin_107_invalid <= self.I1_dq_pad_invalid[11]
    dram_dq_pin_108_invalid <= self.I1_dq_pad_invalid[12]
    dram_dq_pin_109_invalid <= self.I1_dq_pad_invalid[13]
    dram_dq_pin_110_invalid <= self.I1_dq_pad_invalid[14]
    dram_dq_pin_111_invalid <= self.I1_dq_pad_invalid[15]
    self.I1_lpf_code_i_r <= cat(net1277_0_0, net1277_1_1, net1277_2_2, net1277_3_3, net1277_4_4)
    self.I1_dram_io_ptr_clk_inv_i_r <= cat(net1280_0_0, net1280_1_1)
    self.I1_pad_pos_cnt_i_r <= cat(net1118_0_0, net1118_1_1)
    self.I1_pad_neg_cnt_i_r <= cat(net1286_0_0, net1286_1_1)
    self.I1_cbu_i_r <= cat(
      net0602_0_0, net0602_1_1, net0602_2_2, net0602_3_3, net0602_4_4, net0602_5_5, net0602_6_6,
      net0602_7_7
    )
    self.I1_cbd_i_r <= cat(
      net0601_0_0, net0601_1_1, net0601_2_2, net0601_3_3, net0601_4_4, net0601_5_5, net0601_6_6,
      net0601_7_7
    )
    self.I1_dqs_pad_in <= cat(dram_dqs_pin_32, dram_dqs_pin_23, dram_dqs_pin_14, dram_dqs_pin_5)
    dram_dqs_pin_5_out <= self.I1_dqs_pad_out[0]
    dram_dqs_pin_14_out <= self.I1_dqs_pad_out[1]
    dram_dqs_pin_23_out <= self.I1_dqs_pad_out[2]
    dram_dqs_pin_32_out <= self.I1_dqs_pad_out[3]
    dram_dqs_pin_5_oe <= self.I1_dqs_pad_oe[0]
    dram_dqs_pin_14_oe <= self.I1_dqs_pad_oe[1]
    dram_dqs_pin_23_oe <= self.I1_dqs_pad_oe[2]
    dram_dqs_pin_32_oe <= self.I1_dqs_pad_oe[3]
    dram_dqs_pin_5_invalid <= self.I1_dqs_pad_invalid[0]
    dram_dqs_pin_14_invalid <= self.I1_dqs_pad_invalid[1]
    dram_dqs_pin_23_invalid <= self.I1_dqs_pad_invalid[2]
    dram_dqs_pin_32_invalid <= self.I1_dqs_pad_invalid[3]
    dram_dqs_pin_5_delay_src <= self.I1_dqs_pad_delay_src[0]
    dram_dqs_pin_14_delay_src <= self.I1_dqs_pad_delay_src[1]
    dram_dqs_pin_23_delay_src <= self.I1_dqs_pad_delay_src[2]
    dram_dqs_pin_32_delay_src <= self.I1_dqs_pad_delay_src[3]
    self.I1_dqs_pad_delayed <= cat(
      dram_dqs_pin_32_delayed, dram_dqs_pin_23_delayed, dram_dqs_pin_14_delayed,
      dram_dqs_pin_5_delayed
    )
    self.I1_ctl_pad_0_in <= spare_ddr_pin[7]
    self.I1_ctl_pad_3_in <= dram_cs_l[0]
    self.I1_ctl_data_0 <= spare_ddr_data[7]
    self.I1_ctl_data_3 <= dram_io_cs_l[0]
    self.I1_lpf_code_i_l <= cat(net1103_0_0, net1103_1_1, net1103_2_2, net1103_3_3, net1103_4_4)
    self.I1_dram_io_ptr_clk_inv_i_l <= cat(net1097_0_0, net1097_1_1)
    self.I1_pad_pos_cnt_i_l <= cat(net1090_0_0, net1090_1_1)
    self.I1_pad_neg_cnt_i_l <= cat(net1264_0_0, net1264_1_1)
    self.I1_cbu_i_l <= cat(
      net0644_0_0, net0644_1_1, net0644_2_2, net0644_3_3, net0644_4_4, net0644_5_5, net0644_6_6,
      net0644_7_7
    )
    self.I1_cbd_i_l <= cat(
      net0643_0_0, net0643_1_1, net0643_2_2, net0643_3_3, net0643_4_4, net0643_5_5, net0643_6_6,
      net0643_7_7
    )
    self.I2_serial_in <= serial_in[47..32]
    self.I2_afo <= afo[47..32]
    self.I2_vrefcode_i_l <= cat(
      net0338_0_0, net0338_1_1, net0338_2_2, net0338_3_3, net0338_4_4, net0338_5_5, net0338_6_6,
      net0338_7_7
    )
    self.I2_vrefcode_i_r <= cat(
      net0331_0_0, net0331_1_1, net0331_2_2, net0331_3_3, net0331_4_4, net0331_5_5, net0331_6_6,
      net0331_7_7
    )
    self.I2_data_neg <= cat(
      dram_io_data_out_pin_263, dram_io_data_out_pin_262, dram_io_data_out_pin_261,
      dram_io_data_out_pin_260, dram_io_data_out_pin_259, dram_io_data_out_pin_258,
      dram_io_data_out_pin_257, dram_io_data_out_pin_256, dram_io_data_out_pin_199,
      dram_io_data_out_pin_198, dram_io_data_out_pin_197, dram_io_data_out_pin_196,
      dram_io_data_out_pin_195, dram_io_data_out_pin_194, dram_io_data_out_pin_193,
      dram_io_data_out_pin_192
    )
    self.I2_data_pos <= cat(
      dram_io_data_out_pin_119, dram_io_data_out_pin_118, dram_io_data_out_pin_117,
      dram_io_data_out_pin_116, dram_io_data_out_pin_115, dram_io_data_out_pin_114,
      dram_io_data_out_pin_113, dram_io_data_out_pin_112, dram_io_data_out_pin_55,
      dram_io_data_out_pin_54, dram_io_data_out_pin_53, dram_io_data_out_pin_52,
      dram_io_data_out_pin_51, dram_io_data_out_pin_50, dram_io_data_out_pin_49,
      dram_io_data_out_pin_48
    )
    io_dram_data_in_pin_48 <= self.I2_io_dram_data_in[0]
    io_dram_data_in_pin_49 <= self.I2_io_dram_data_in[1]
    io_dram_data_in_pin_50 <= self.I2_io_dram_data_in[2]
    io_dram_data_in_pin_51 <= self.I2_io_dram_data_in[3]
    io_dram_data_in_pin_52 <= self.I2_io_dram_data_in[4]
    io_dram_data_in_pin_53 <= self.I2_io_dram_data_in[5]
    io_dram_data_in_pin_54 <= self.I2_io_dram_data_in[6]
    io_dram_data_in_pin_55 <= self.I2_io_dram_data_in[7]
    io_dram_data_in_pin_112 <= self.I2_io_dram_data_in[8]
    io_dram_data_in_pin_113 <= self.I2_io_dram_data_in[9]
    io_dram_data_in_pin_114 <= self.I2_io_dram_data_in[10]
    io_dram_data_in_pin_115 <= self.I2_io_dram_data_in[11]
    io_dram_data_in_pin_116 <= self.I2_io_dram_data_in[12]
    io_dram_data_in_pin_117 <= self.I2_io_dram_data_in[13]
    io_dram_data_in_pin_118 <= self.I2_io_dram_data_in[14]
    io_dram_data_in_pin_119 <= self.I2_io_dram_data_in[15]
    io_dram_data_in_pin_176 <= self.I2_io_dram_data_in_hi[0]
    io_dram_data_in_pin_177 <= self.I2_io_dram_data_in_hi[1]
    io_dram_data_in_pin_178 <= self.I2_io_dram_data_in_hi[2]
    io_dram_data_in_pin_179 <= self.I2_io_dram_data_in_hi[3]
    io_dram_data_in_pin_180 <= self.I2_io_dram_data_in_hi[4]
    io_dram_data_in_pin_181 <= self.I2_io_dram_data_in_hi[5]
    io_dram_data_in_pin_182 <= self.I2_io_dram_data_in_hi[6]
    io_dram_data_in_pin_183 <= self.I2_io_dram_data_in_hi[7]
    io_dram_data_in_pin_240 <= self.I2_io_dram_data_in_hi[8]
    io_dram_data_in_pin_241 <= self.I2_io_dram_data_in_hi[9]
    io_dram_data_in_pin_242 <= self.I2_io_dram_data_in_hi[10]
    io_dram_data_in_pin_243 <= self.I2_io_dram_data_in_hi[11]
    io_dram_data_in_pin_244 <= self.I2_io_dram_data_in_hi[12]
    io_dram_data_in_pin_245 <= self.I2_io_dram_data_in_hi[13]
    io_dram_data_in_pin_246 <= self.I2_io_dram_data_in_hi[14]
    io_dram_data_in_pin_247 <= self.I2_io_dram_data_in_hi[15]
    self.I2_dq_pad_in <= cat(
      dram_dq_pin_119, dram_dq_pin_118, dram_dq_pin_117, dram_dq_pin_116, dram_dq_pin_115,
      dram_dq_pin_114, dram_dq_pin_113, dram_dq_pin_112, dram_dq_pin_55, dram_dq_pin_54,
      dram_dq_pin_53, dram_dq_pin_52, dram_dq_pin_51, dram_dq_pin_50, dram_dq_pin_49, dram_dq_pin_48
    )
    dram_dq_pin_48_out <= self.I2_dq_pad_out[0]
    dram_dq_pin_49_out <= self.I2_dq_pad_out[1]
    dram_dq_pin_50_out <= self.I2_dq_pad_out[2]
    dram_dq_pin_51_out <= self.I2_dq_pad_out[3]
    dram_dq_pin_52_out <= self.I2_dq_pad_out[4]
    dram_dq_pin_53_out <= self.I2_dq_pad_out[5]
    dram_dq_pin_54_out <= self.I2_dq_pad_out[6]
    dram_dq_pin_55_out <= self.I2_dq_pad_out[7]
    dram_dq_pin_112_out <= self.I2_dq_pad_out[8]
    dram_dq_pin_113_out <= self.I2_dq_pad_out[9]
    dram_dq_pin_114_out <= self.I2_dq_pad_out[10]
    dram_dq_pin_115_out <= self.I2_dq_pad_out[11]
    dram_dq_pin_116_out <= self.I2_dq_pad_out[12]
    dram_dq_pin_117_out <= self.I2_dq_pad_out[13]
    dram_dq_pin_118_out <= self.I2_dq_pad_out[14]
    dram_dq_pin_119_out <= self.I2_dq_pad_out[15]
    dram_dq_pin_48_oe <= self.I2_dq_pad_oe[0]
    dram_dq_pin_49_oe <= self.I2_dq_pad_oe[1]
    dram_dq_pin_50_oe <= self.I2_dq_pad_oe[2]
    dram_dq_pin_51_oe <= self.I2_dq_pad_oe[3]
    dram_dq_pin_52_oe <= self.I2_dq_pad_oe[4]
    dram_dq_pin_53_oe <= self.I2_dq_pad_oe[5]
    dram_dq_pin_54_oe <= self.I2_dq_pad_oe[6]
    dram_dq_pin_55_oe <= self.I2_dq_pad_oe[7]
    dram_dq_pin_112_oe <= self.I2_dq_pad_oe[8]
    dram_dq_pin_113_oe <= self.I2_dq_pad_oe[9]
    dram_dq_pin_114_oe <= self.I2_dq_pad_oe[10]
    dram_dq_pin_115_oe <= self.I2_dq_pad_oe[11]
    dram_dq_pin_116_oe <= self.I2_dq_pad_oe[12]
    dram_dq_pin_117_oe <= self.I2_dq_pad_oe[13]
    dram_dq_pin_118_oe <= self.I2_dq_pad_oe[14]
    dram_dq_pin_119_oe <= self.I2_dq_pad_oe[15]
    dram_dq_pin_48_invalid <= self.I2_dq_pad_invalid[0]
    dram_dq_pin_49_invalid <= self.I2_dq_pad_invalid[1]
    dram_dq_pin_50_invalid <= self.I2_dq_pad_invalid[2]
    dram_dq_pin_51_invalid <= self.I2_dq_pad_invalid[3]
    dram_dq_pin_52_invalid <= self.I2_dq_pad_invalid[4]
    dram_dq_pin_53_invalid <= self.I2_dq_pad_invalid[5]
    dram_dq_pin_54_invalid <= self.I2_dq_pad_invalid[6]
    dram_dq_pin_55_invalid <= self.I2_dq_pad_invalid[7]
    dram_dq_pin_112_invalid <= self.I2_dq_pad_invalid[8]
    dram_dq_pin_113_invalid <= self.I2_dq_pad_invalid[9]
    dram_dq_pin_114_invalid <= self.I2_dq_pad_invalid[10]
    dram_dq_pin_115_invalid <= self.I2_dq_pad_invalid[11]
    dram_dq_pin_116_invalid <= self.I2_dq_pad_invalid[12]
    dram_dq_pin_117_invalid <= self.I2_dq_pad_invalid[13]
    dram_dq_pin_118_invalid <= self.I2_dq_pad_invalid[14]
    dram_dq_pin_119_invalid <= self.I2_dq_pad_invalid[15]
    self.I2_lpf_code_i_r <= cat(net1155_0_0, net1155_1_1, net1155_2_2, net1155_3_3, net1155_4_4)
    self.I2_dram_io_ptr_clk_inv_i_r <= cat(net1158_0_0, net1158_1_1)
    self.I2_pad_pos_cnt_i_r <= cat(net1163_0_0, net1163_1_1)
    self.I2_pad_neg_cnt_i_r <= cat(net1164_0_0, net1164_1_1)
    self.I2_cbu_i_r <= cat(
      net1290_0_0, net1290_1_1, net1290_2_2, net1290_3_3, net1290_4_4, net1290_5_5, net1290_6_6,
      net1290_7_7
    )
    self.I2_cbd_i_r <= cat(
      net1122_0_0, net1122_1_1, net1122_2_2, net1122_3_3, net1122_4_4, net1122_5_5, net1122_6_6,
      net1122_7_7
    )
    self.I2_dqs_pad_in <= cat(dram_dqs_pin_33, dram_dqs_pin_24, dram_dqs_pin_15, dram_dqs_pin_6)
    dram_dqs_pin_6_out <= self.I2_dqs_pad_out[0]
    dram_dqs_pin_15_out <= self.I2_dqs_pad_out[1]
    dram_dqs_pin_24_out <= self.I2_dqs_pad_out[2]
    dram_dqs_pin_33_out <= self.I2_dqs_pad_out[3]
    dram_dqs_pin_6_oe <= self.I2_dqs_pad_oe[0]
    dram_dqs_pin_15_oe <= self.I2_dqs_pad_oe[1]
    dram_dqs_pin_24_oe <= self.I2_dqs_pad_oe[2]
    dram_dqs_pin_33_oe <= self.I2_dqs_pad_oe[3]
    dram_dqs_pin_6_invalid <= self.I2_dqs_pad_invalid[0]
    dram_dqs_pin_15_invalid <= self.I2_dqs_pad_invalid[1]
    dram_dqs_pin_24_invalid <= self.I2_dqs_pad_invalid[2]
    dram_dqs_pin_33_invalid <= self.I2_dqs_pad_invalid[3]
    dram_dqs_pin_6_delay_src <= self.I2_dqs_pad_delay_src[0]
    dram_dqs_pin_15_delay_src <= self.I2_dqs_pad_delay_src[1]
    dram_dqs_pin_24_delay_src <= self.I2_dqs_pad_delay_src[2]
    dram_dqs_pin_33_delay_src <= self.I2_dqs_pad_delay_src[3]
    self.I2_dqs_pad_delayed <= cat(
      dram_dqs_pin_33_delayed, dram_dqs_pin_24_delayed, dram_dqs_pin_15_delayed,
      dram_dqs_pin_6_delayed
    )
    self.I2_ctl_pad_0_in <= dram_cs_l[1]
    self.I2_ctl_pad_1_in <= dram_cs_l[2]
    self.I2_ctl_pad_3_in <= spare_ddr_pin[2]
    self.I2_ctl_pad_2_in <= dram_cs_l[3]
    self.I2_ctl_data_0 <= dram_io_cs_l[1]
    self.I2_ctl_data_1 <= dram_io_cs_l[2]
    self.I2_ctl_data_2 <= dram_io_cs_l[3]
    self.I2_ctl_data_3 <= spare_ddr_data[2]
    self.I2_lpf_code_i_l <= cat(net977_0_0, net977_1_1, net977_2_2, net977_3_3, net977_4_4)
    self.I2_dram_io_ptr_clk_inv_i_l <= cat(net1136_0_0, net1136_1_1)
    self.I2_pad_pos_cnt_i_l <= cat(net966_0_0, net966_1_1)
    self.I2_pad_neg_cnt_i_l <= cat(net964_0_0, net964_1_1)
    self.I2_cbu_i_l <= cat(
      net1107_0_0, net1107_1_1, net1107_2_2, net1107_3_3, net1107_4_4, net1107_5_5, net1107_6_6,
      net1107_7_7
    )
    self.I2_cbd_i_l <= cat(
      net1106_0_0, net1106_1_1, net1106_2_2, net1106_3_3, net1106_4_4, net1106_5_5, net1106_6_6,
      net1106_7_7
    )
    self.I3_serial_in <= serial_in[63..48]
    self.I3_afo <= afo[63..48]
    self.I3_vrefcode_i_l <= cat(
      net0731_0_0, net0731_1_1, net0731_2_2, net0731_3_3, net0731_4_4, net0731_5_5, net0731_6_6,
      net0731_7_7
    )
    self.I3_vrefcode_i_r <= cat(
      net0833_0_0, net0833_1_1, net0833_2_2, net0833_3_3, net0833_4_4, net0833_5_5, net0833_6_6,
      net0833_7_7
    )
    self.I3_data_neg <= cat(
      dram_io_data_out_pin_271, dram_io_data_out_pin_270, dram_io_data_out_pin_269,
      dram_io_data_out_pin_268, dram_io_data_out_pin_267, dram_io_data_out_pin_266,
      dram_io_data_out_pin_265, dram_io_data_out_pin_264, dram_io_data_out_pin_207,
      dram_io_data_out_pin_206, dram_io_data_out_pin_205, dram_io_data_out_pin_204,
      dram_io_data_out_pin_203, dram_io_data_out_pin_202, dram_io_data_out_pin_201,
      dram_io_data_out_pin_200
    )
    self.I3_data_pos <= cat(
      dram_io_data_out_pin_127, dram_io_data_out_pin_126, dram_io_data_out_pin_125,
      dram_io_data_out_pin_124, dram_io_data_out_pin_123, dram_io_data_out_pin_122,
      dram_io_data_out_pin_121, dram_io_data_out_pin_120, dram_io_data_out_pin_63,
      dram_io_data_out_pin_62, dram_io_data_out_pin_61, dram_io_data_out_pin_60,
      dram_io_data_out_pin_59, dram_io_data_out_pin_58, dram_io_data_out_pin_57,
      dram_io_data_out_pin_56
    )
    io_dram_data_in_pin_56 <= self.I3_io_dram_data_in[0]
    io_dram_data_in_pin_57 <= self.I3_io_dram_data_in[1]
    io_dram_data_in_pin_58 <= self.I3_io_dram_data_in[2]
    io_dram_data_in_pin_59 <= self.I3_io_dram_data_in[3]
    io_dram_data_in_pin_60 <= self.I3_io_dram_data_in[4]
    io_dram_data_in_pin_61 <= self.I3_io_dram_data_in[5]
    io_dram_data_in_pin_62 <= self.I3_io_dram_data_in[6]
    io_dram_data_in_pin_63 <= self.I3_io_dram_data_in[7]
    io_dram_data_in_pin_120 <= self.I3_io_dram_data_in[8]
    io_dram_data_in_pin_121 <= self.I3_io_dram_data_in[9]
    io_dram_data_in_pin_122 <= self.I3_io_dram_data_in[10]
    io_dram_data_in_pin_123 <= self.I3_io_dram_data_in[11]
    io_dram_data_in_pin_124 <= self.I3_io_dram_data_in[12]
    io_dram_data_in_pin_125 <= self.I3_io_dram_data_in[13]
    io_dram_data_in_pin_126 <= self.I3_io_dram_data_in[14]
    io_dram_data_in_pin_127 <= self.I3_io_dram_data_in[15]
    io_dram_data_in_pin_184 <= self.I3_io_dram_data_in_hi[0]
    io_dram_data_in_pin_185 <= self.I3_io_dram_data_in_hi[1]
    io_dram_data_in_pin_186 <= self.I3_io_dram_data_in_hi[2]
    io_dram_data_in_pin_187 <= self.I3_io_dram_data_in_hi[3]
    io_dram_data_in_pin_188 <= self.I3_io_dram_data_in_hi[4]
    io_dram_data_in_pin_189 <= self.I3_io_dram_data_in_hi[5]
    io_dram_data_in_pin_190 <= self.I3_io_dram_data_in_hi[6]
    io_dram_data_in_pin_191 <= self.I3_io_dram_data_in_hi[7]
    io_dram_data_in_pin_248 <= self.I3_io_dram_data_in_hi[8]
    io_dram_data_in_pin_249 <= self.I3_io_dram_data_in_hi[9]
    io_dram_data_in_pin_250 <= self.I3_io_dram_data_in_hi[10]
    io_dram_data_in_pin_251 <= self.I3_io_dram_data_in_hi[11]
    io_dram_data_in_pin_252 <= self.I3_io_dram_data_in_hi[12]
    io_dram_data_in_pin_253 <= self.I3_io_dram_data_in_hi[13]
    io_dram_data_in_pin_254 <= self.I3_io_dram_data_in_hi[14]
    io_dram_data_in_pin_255 <= self.I3_io_dram_data_in_hi[15]
    self.I3_dq_pad_in <= cat(
      dram_dq_pin_127, dram_dq_pin_126, dram_dq_pin_125, dram_dq_pin_124, dram_dq_pin_123,
      dram_dq_pin_122, dram_dq_pin_121, dram_dq_pin_120, dram_dq_pin_63, dram_dq_pin_62,
      dram_dq_pin_61, dram_dq_pin_60, dram_dq_pin_59, dram_dq_pin_58, dram_dq_pin_57, dram_dq_pin_56
    )
    dram_dq_pin_56_out <= self.I3_dq_pad_out[0]
    dram_dq_pin_57_out <= self.I3_dq_pad_out[1]
    dram_dq_pin_58_out <= self.I3_dq_pad_out[2]
    dram_dq_pin_59_out <= self.I3_dq_pad_out[3]
    dram_dq_pin_60_out <= self.I3_dq_pad_out[4]
    dram_dq_pin_61_out <= self.I3_dq_pad_out[5]
    dram_dq_pin_62_out <= self.I3_dq_pad_out[6]
    dram_dq_pin_63_out <= self.I3_dq_pad_out[7]
    dram_dq_pin_120_out <= self.I3_dq_pad_out[8]
    dram_dq_pin_121_out <= self.I3_dq_pad_out[9]
    dram_dq_pin_122_out <= self.I3_dq_pad_out[10]
    dram_dq_pin_123_out <= self.I3_dq_pad_out[11]
    dram_dq_pin_124_out <= self.I3_dq_pad_out[12]
    dram_dq_pin_125_out <= self.I3_dq_pad_out[13]
    dram_dq_pin_126_out <= self.I3_dq_pad_out[14]
    dram_dq_pin_127_out <= self.I3_dq_pad_out[15]
    dram_dq_pin_56_oe <= self.I3_dq_pad_oe[0]
    dram_dq_pin_57_oe <= self.I3_dq_pad_oe[1]
    dram_dq_pin_58_oe <= self.I3_dq_pad_oe[2]
    dram_dq_pin_59_oe <= self.I3_dq_pad_oe[3]
    dram_dq_pin_60_oe <= self.I3_dq_pad_oe[4]
    dram_dq_pin_61_oe <= self.I3_dq_pad_oe[5]
    dram_dq_pin_62_oe <= self.I3_dq_pad_oe[6]
    dram_dq_pin_63_oe <= self.I3_dq_pad_oe[7]
    dram_dq_pin_120_oe <= self.I3_dq_pad_oe[8]
    dram_dq_pin_121_oe <= self.I3_dq_pad_oe[9]
    dram_dq_pin_122_oe <= self.I3_dq_pad_oe[10]
    dram_dq_pin_123_oe <= self.I3_dq_pad_oe[11]
    dram_dq_pin_124_oe <= self.I3_dq_pad_oe[12]
    dram_dq_pin_125_oe <= self.I3_dq_pad_oe[13]
    dram_dq_pin_126_oe <= self.I3_dq_pad_oe[14]
    dram_dq_pin_127_oe <= self.I3_dq_pad_oe[15]
    dram_dq_pin_56_invalid <= self.I3_dq_pad_invalid[0]
    dram_dq_pin_57_invalid <= self.I3_dq_pad_invalid[1]
    dram_dq_pin_58_invalid <= self.I3_dq_pad_invalid[2]
    dram_dq_pin_59_invalid <= self.I3_dq_pad_invalid[3]
    dram_dq_pin_60_invalid <= self.I3_dq_pad_invalid[4]
    dram_dq_pin_61_invalid <= self.I3_dq_pad_invalid[5]
    dram_dq_pin_62_invalid <= self.I3_dq_pad_invalid[6]
    dram_dq_pin_63_invalid <= self.I3_dq_pad_invalid[7]
    dram_dq_pin_120_invalid <= self.I3_dq_pad_invalid[8]
    dram_dq_pin_121_invalid <= self.I3_dq_pad_invalid[9]
    dram_dq_pin_122_invalid <= self.I3_dq_pad_invalid[10]
    dram_dq_pin_123_invalid <= self.I3_dq_pad_invalid[11]
    dram_dq_pin_124_invalid <= self.I3_dq_pad_invalid[12]
    dram_dq_pin_125_invalid <= self.I3_dq_pad_invalid[13]
    dram_dq_pin_126_invalid <= self.I3_dq_pad_invalid[14]
    dram_dq_pin_127_invalid <= self.I3_dq_pad_invalid[15]
    self.I3_lpf_code_i_r <= cat(net1029_0_0, net1029_1_1, net1029_2_2, net1029_3_3, net1029_4_4)
    self.I3_dram_io_ptr_clk_inv_i_r <= cat(net863_0_0, net863_1_1)
    self.I3_pad_pos_cnt_i_r <= cat(net868_0_0, net868_1_1)
    self.I3_pad_neg_cnt_i_r <= cat(net1038_0_0, net1038_1_1)
    self.I3_cbu_i_r <= cat(
      net997_0_0, net997_1_1, net997_2_2, net997_3_3, net997_4_4, net997_5_5, net997_6_6, net997_7_7
    )
    self.I3_cbd_i_r <= cat(
      net1167_0_0, net1167_1_1, net1167_2_2, net1167_3_3, net1167_4_4, net1167_5_5, net1167_6_6,
      net1167_7_7
    )
    self.I3_dqs_pad_in <= cat(dram_dqs_pin_34, dram_dqs_pin_25, dram_dqs_pin_16, dram_dqs_pin_7)
    dram_dqs_pin_7_out <= self.I3_dqs_pad_out[0]
    dram_dqs_pin_16_out <= self.I3_dqs_pad_out[1]
    dram_dqs_pin_25_out <= self.I3_dqs_pad_out[2]
    dram_dqs_pin_34_out <= self.I3_dqs_pad_out[3]
    dram_dqs_pin_7_oe <= self.I3_dqs_pad_oe[0]
    dram_dqs_pin_16_oe <= self.I3_dqs_pad_oe[1]
    dram_dqs_pin_25_oe <= self.I3_dqs_pad_oe[2]
    dram_dqs_pin_34_oe <= self.I3_dqs_pad_oe[3]
    dram_dqs_pin_7_invalid <= self.I3_dqs_pad_invalid[0]
    dram_dqs_pin_16_invalid <= self.I3_dqs_pad_invalid[1]
    dram_dqs_pin_25_invalid <= self.I3_dqs_pad_invalid[2]
    dram_dqs_pin_34_invalid <= self.I3_dqs_pad_invalid[3]
    dram_dqs_pin_7_delay_src <= self.I3_dqs_pad_delay_src[0]
    dram_dqs_pin_16_delay_src <= self.I3_dqs_pad_delay_src[1]
    dram_dqs_pin_25_delay_src <= self.I3_dqs_pad_delay_src[2]
    dram_dqs_pin_34_delay_src <= self.I3_dqs_pad_delay_src[3]
    self.I3_dqs_pad_delayed <= cat(
      dram_dqs_pin_34_delayed, dram_dqs_pin_25_delayed, dram_dqs_pin_16_delayed,
      dram_dqs_pin_7_delayed
    )
    self.I3_ctl_pad_0_in <= spare_ddr_pin[3]
    self.I3_ctl_pad_1_in <= spare_ddr_pin[4]
    self.I3_ctl_pad_3_in <= spare_ddr_pin[6]
    self.I3_ctl_pad_2_in <= spare_ddr_pin[5]
    self.I3_ctl_data_0 <= spare_ddr_data[3]
    self.I3_ctl_data_1 <= spare_ddr_data[4]
    self.I3_ctl_data_2 <= spare_ddr_data[5]
    self.I3_ctl_data_3 <= spare_ddr_data[6]
    self.I3_lpf_code_i_l <= cat(net1007_0_0, net1007_1_1, net1007_2_2, net1007_3_3, net1007_4_4)
    self.I3_dram_io_ptr_clk_inv_i_l <= cat(net848_0_0, net848_1_1)
    self.I3_pad_pos_cnt_i_l <= cat(net1015_0_0, net1015_1_1)
    self.I3_pad_neg_cnt_i_l <= cat(net1016_0_0, net1016_1_1)
    self.I3_cbu_i_l <= cat(
      net981_0_0, net981_1_1, net981_2_2, net981_3_3, net981_4_4, net981_5_5, net981_6_6, net981_7_7
    )
    self.I3_cbd_i_l <= cat(
      net1145_0_0, net1145_1_1, net1145_2_2, net1145_3_3, net1145_4_4, net1145_5_5, net1145_6_6,
      net1145_7_7
    )
    self.I277_in14 <= cat(
      net0317_0_0, net0317_1_1, net0317_2_2, net0317_3_3, net0317_4_4, net0317_5_5, net0317_6_6,
      net0317_7_7
    )
    self.I277_in13 <= cat(
      net0324_0_0, net0324_1_1, net0324_2_2, net0324_3_3, net0324_4_4, net0324_5_5, net0324_6_6,
      net0324_7_7
    )
    self.I277_in10 <= cat(net0509_0_0, net0509_1_1)
    self.I277_in25 <= cat(
      net0527_0_0, net0527_1_1, net0527_2_2, net0527_3_3, net0527_4_4, net0527_5_5, net0527_6_6,
      net0527_7_7
    )
    self.I277_in1 <= cat(net0517_0_0, net0517_1_1, net0517_2_2, net0517_3_3, net0517_4_4)
    self.I277_in4 <= cat(net0514_0_0, net0514_1_1)
    self.I277_in9 <= cat(net0510_0_0, net0510_1_1)
    self.I278_in14 <= cat(
      net0326_0_0, net0326_1_1, net0326_2_2, net0326_3_3, net0326_4_4, net0326_5_5, net0326_6_6,
      net0326_7_7
    )
    self.I278_in13 <= cat(
      net0309_0_0, net0309_1_1, net0309_2_2, net0309_3_3, net0309_4_4, net0309_5_5, net0309_6_6,
      net0309_7_7
    )
    self.I278_in10 <= cat(net0557_0_0, net0557_1_1)
    self.I278_in25 <= cat(
      net0578_0_0, net0578_1_1, net0578_2_2, net0578_3_3, net0578_4_4, net0578_5_5, net0578_6_6,
      net0578_7_7
    )
    self.I278_in1 <= cat(net0565_0_0, net0565_1_1, net0565_2_2, net0565_3_3, net0565_4_4)
    self.I278_in4 <= cat(net0562_0_0, net0562_1_1)
    self.I278_in9 <= cat(net0558_0_0, net0558_1_1)
    self.I279_in14 <= cat(
      net0643_0_0, net0643_1_1, net0643_2_2, net0643_3_3, net0643_4_4, net0643_5_5, net0643_6_6,
      net0643_7_7
    )
    self.I279_in13 <= cat(
      net0644_0_0, net0644_1_1, net0644_2_2, net0644_3_3, net0644_4_4, net0644_5_5, net0644_6_6,
      net0644_7_7
    )
    self.I279_in10 <= cat(net1264_0_0, net1264_1_1)
    self.I279_in25 <= cat(
      net0629_0_0, net0629_1_1, net0629_2_2, net0629_3_3, net0629_4_4, net0629_5_5, net0629_6_6,
      net0629_7_7
    )
    self.I279_in1 <= cat(net1103_0_0, net1103_1_1, net1103_2_2, net1103_3_3, net1103_4_4)
    self.I279_in4 <= cat(net1097_0_0, net1097_1_1)
    self.I279_in9 <= cat(net1090_0_0, net1090_1_1)
    self.I181_serial_in <= serial_in[71..64]
    self.I181_afo <= afo[71..64]
    self.I181_async_pad_0_in <= spare_ddr_pin[1]
    self.I181_async_pad_1_in <= spare_ddr_pin[0]
    self.I181_vrefcode_i_l <= cat(
      net0934_0_0, net0934_1_1, net0934_2_2, net0934_3_3, net0934_4_4, net0934_5_5, net0934_6_6,
      net0934_7_7
    )
    self.I181_vrefcode_i_r <= cat(
      net0933_0_0, net0933_1_1, net0933_2_2, net0933_3_3, net0933_4_4, net0933_5_5, net0933_6_6,
      net0933_7_7
    )
    dram_cb_out <= self.I181_dq_pad_out
    dram_cb_oe <= self.I181_dq_pad_oe
    dram_cb_invalid <= self.I181_dq_pad_invalid
    io_dram_ecc_in_pin_8 <= self.I181_io_dram_data_in[0]
    io_dram_ecc_in_pin_9 <= self.I181_io_dram_data_in[1]
    io_dram_ecc_in_pin_10 <= self.I181_io_dram_data_in[2]
    io_dram_ecc_in_pin_11 <= self.I181_io_dram_data_in[3]
    io_dram_ecc_in_pin_12 <= self.I181_io_dram_data_in[4]
    io_dram_ecc_in_pin_13 <= self.I181_io_dram_data_in[5]
    io_dram_ecc_in_pin_14 <= self.I181_io_dram_data_in[6]
    io_dram_ecc_in_pin_15 <= self.I181_io_dram_data_in[7]
    io_dram_ecc_in_pin_24 <= self.I181_io_dram_data_in_hi[0]
    io_dram_ecc_in_pin_25 <= self.I181_io_dram_data_in_hi[1]
    io_dram_ecc_in_pin_26 <= self.I181_io_dram_data_in_hi[2]
    io_dram_ecc_in_pin_27 <= self.I181_io_dram_data_in_hi[3]
    io_dram_ecc_in_pin_28 <= self.I181_io_dram_data_in_hi[4]
    io_dram_ecc_in_pin_29 <= self.I181_io_dram_data_in_hi[5]
    io_dram_ecc_in_pin_30 <= self.I181_io_dram_data_in_hi[6]
    io_dram_ecc_in_pin_31 <= self.I181_io_dram_data_in_hi[7]
    self.I181_data_neg <= cat(
      dram_io_data_out_pin_287, dram_io_data_out_pin_286, dram_io_data_out_pin_285,
      dram_io_data_out_pin_284, dram_io_data_out_pin_283, dram_io_data_out_pin_282,
      dram_io_data_out_pin_281, dram_io_data_out_pin_280
    )
    self.I181_data_pos <= cat(
      dram_io_data_out_pin_143, dram_io_data_out_pin_142, dram_io_data_out_pin_141,
      dram_io_data_out_pin_140, dram_io_data_out_pin_139, dram_io_data_out_pin_138,
      dram_io_data_out_pin_137, dram_io_data_out_pin_136
    )
    self.I181_dqs_pad_in <= cat(dram_dqs_pin_35, dram_dqs_pin_26)
    dram_dqs_pin_26_out <= self.I181_dqs_pad_out[0]
    dram_dqs_pin_35_out <= self.I181_dqs_pad_out[1]
    dram_dqs_pin_26_oe <= self.I181_dqs_pad_oe[0]
    dram_dqs_pin_35_oe <= self.I181_dqs_pad_oe[1]
    dram_dqs_pin_26_invalid <= self.I181_dqs_pad_invalid[0]
    dram_dqs_pin_35_invalid <= self.I181_dqs_pad_invalid[1]
    dram_dqs_pin_26_delay_src <= self.I181_dqs_pad_delay_src[0]
    dram_dqs_pin_35_delay_src <= self.I181_dqs_pad_delay_src[1]
    self.I181_dqs_pad_delayed <= cat(dram_dqs_pin_35_delayed, dram_dqs_pin_26_delayed)
    self.I181_ctl_data_0 <= spare_ddr_data[1]
    self.I181_lpf_code_i_r <= cat(net0399_0_0, net0399_1_1, net0399_2_2, net0399_3_3, net0399_4_4)
    self.I181_dram_io_ptr_clk_inv_i_r <= cat(net0402_0_0, net0402_1_1)
    self.I181_pad_pos_cnt_i_r <= cat(net0407_0_0, net0407_1_1)
    self.I181_pad_neg_cnt_i_r <= cat(net0408_0_0, net0408_1_1)
    self.I181_cbu_i_r <= cat(
      net1042_0_0, net1042_1_1, net1042_2_2, net1042_3_3, net1042_4_4, net1042_5_5, net1042_6_6,
      net1042_7_7
    )
    self.I181_cbd_i_r <= cat(
      net872_0_0, net872_1_1, net872_2_2, net872_3_3, net872_4_4, net872_5_5, net872_6_6, net872_7_7
    )
    self.I181_lpf_code_i_l <= cat(net0390_0_0, net0390_1_1, net0390_2_2, net0390_3_3, net0390_4_4)
    self.I181_dram_io_ptr_clk_inv_i_l <= cat(net0381_0_0, net0381_1_1)
    self.I181_ctl_data_1 <= spare_ddr_data[0]
    self.I181_pad_pos_cnt_i_l <= cat(net0373_0_0, net0373_1_1)
    self.I181_pad_neg_cnt_i_l <= cat(net0371_0_0, net0371_1_1)
    self.I181_cbu_i_l <= cat(
      net857_0_0, net857_1_1, net857_2_2, net857_3_3, net857_4_4, net857_5_5, net857_6_6, net857_7_7
    )
    self.I181_cbd_i_l <= cat(
      net856_0_0, net856_1_1, net856_2_2, net856_3_3, net856_4_4, net856_5_5, net856_6_6, net856_7_7
    )
    self.I280_in14 <= cat(
      net0601_0_0, net0601_1_1, net0601_2_2, net0601_3_3, net0601_4_4, net0601_5_5, net0601_6_6,
      net0601_7_7
    )
    self.I280_in13 <= cat(
      net0602_0_0, net0602_1_1, net0602_2_2, net0602_3_3, net0602_4_4, net0602_5_5, net0602_6_6,
      net0602_7_7
    )
    self.I280_in10 <= cat(net1286_0_0, net1286_1_1)
    self.I280_in25 <= cat(
      net0680_0_0, net0680_1_1, net0680_2_2, net0680_3_3, net0680_4_4, net0680_5_5, net0680_6_6,
      net0680_7_7
    )
    self.I280_in1 <= cat(net1277_0_0, net1277_1_1, net1277_2_2, net1277_3_3, net1277_4_4)
    self.I280_in4 <= cat(net1280_0_0, net1280_1_1)
    self.I280_in9 <= cat(net1118_0_0, net1118_1_1)
    self.I281_in14 <= cat(
      net1106_0_0, net1106_1_1, net1106_2_2, net1106_3_3, net1106_4_4, net1106_5_5, net1106_6_6,
      net1106_7_7
    )
    self.I281_in13 <= cat(
      net1107_0_0, net1107_1_1, net1107_2_2, net1107_3_3, net1107_4_4, net1107_5_5, net1107_6_6,
      net1107_7_7
    )
    self.I281_in10 <= cat(net964_0_0, net964_1_1)
    self.I281_in25 <= cat(
      net0338_0_0, net0338_1_1, net0338_2_2, net0338_3_3, net0338_4_4, net0338_5_5, net0338_6_6,
      net0338_7_7
    )
    self.I281_in1 <= cat(net977_0_0, net977_1_1, net977_2_2, net977_3_3, net977_4_4)
    self.I281_in4 <= cat(net1136_0_0, net1136_1_1)
    self.I281_in9 <= cat(net966_0_0, net966_1_1)
    self.I282_in14 <= cat(
      net1122_0_0, net1122_1_1, net1122_2_2, net1122_3_3, net1122_4_4, net1122_5_5, net1122_6_6,
      net1122_7_7
    )
    self.I282_in13 <= cat(
      net1290_0_0, net1290_1_1, net1290_2_2, net1290_3_3, net1290_4_4, net1290_5_5, net1290_6_6,
      net1290_7_7
    )
    self.I282_in10 <= cat(net1164_0_0, net1164_1_1)
    self.I282_in25 <= cat(
      net0331_0_0, net0331_1_1, net0331_2_2, net0331_3_3, net0331_4_4, net0331_5_5, net0331_6_6,
      net0331_7_7
    )
    self.I282_in1 <= cat(net1155_0_0, net1155_1_1, net1155_2_2, net1155_3_3, net1155_4_4)
    self.I282_in4 <= cat(net1158_0_0, net1158_1_1)
    self.I282_in9 <= cat(net1163_0_0, net1163_1_1)
    self.I283_in14 <= cat(
      net1145_0_0, net1145_1_1, net1145_2_2, net1145_3_3, net1145_4_4, net1145_5_5, net1145_6_6,
      net1145_7_7
    )
    self.I283_in13 <= cat(
      net981_0_0, net981_1_1, net981_2_2, net981_3_3, net981_4_4, net981_5_5, net981_6_6, net981_7_7
    )
    self.I283_in10 <= cat(net1016_0_0, net1016_1_1)
    self.I283_in25 <= cat(
      net0731_0_0, net0731_1_1, net0731_2_2, net0731_3_3, net0731_4_4, net0731_5_5, net0731_6_6,
      net0731_7_7
    )
    self.I283_in1 <= cat(net1007_0_0, net1007_1_1, net1007_2_2, net1007_3_3, net1007_4_4)
    self.I283_in4 <= cat(net848_0_0, net848_1_1)
    self.I283_in9 <= cat(net1015_0_0, net1015_1_1)
    self.I284_in14 <= cat(
      net1167_0_0, net1167_1_1, net1167_2_2, net1167_3_3, net1167_4_4, net1167_5_5, net1167_6_6,
      net1167_7_7
    )
    self.I284_in13 <= cat(
      net997_0_0, net997_1_1, net997_2_2, net997_3_3, net997_4_4, net997_5_5, net997_6_6, net997_7_7
    )
    self.I284_in10 <= cat(net1038_0_0, net1038_1_1)
    self.I284_in25 <= cat(
      net0833_0_0, net0833_1_1, net0833_2_2, net0833_3_3, net0833_4_4, net0833_5_5, net0833_6_6,
      net0833_7_7
    )
    self.I284_in1 <= cat(net1029_0_0, net1029_1_1, net1029_2_2, net1029_3_3, net1029_4_4)
    self.I284_in4 <= cat(net863_0_0, net863_1_1)
    self.I284_in9 <= cat(net868_0_0, net868_1_1)
    serial_out <= cat(
      self.I181_serial_out, self.I3_serial_out, self.I2_serial_out, self.I1_serial_out,
      self.I0_serial_out
    )
    afi <= cat(self.I181_afi, self.I3_afi, self.I2_afi, self.I1_afi, self.I0_afi)
    dram_ba_out <= cat(self.I0_ctl_pad_1_out, self.I0_ctl_pad_2_out)
    dram_ba_oe <= cat(self.I0_ctl_pad_1_oe, self.I0_ctl_pad_2_oe)
    dram_ba_invalid <= cat(self.I0_ctl_pad_1_invalid, self.I0_ctl_pad_2_invalid)
    spare_ddr_pin_out <= cat(
      self.I1_ctl_pad_0_out, self.I3_ctl_pad_3_out, self.I3_ctl_pad_2_out, self.I3_ctl_pad_1_out,
      self.I3_ctl_pad_0_out, self.I2_ctl_pad_3_out, self.I181_async_pad_0_out,
      self.I181_async_pad_1_out
    )
    spare_ddr_pin_oe <= cat(
      self.I1_ctl_pad_0_oe, self.I3_ctl_pad_3_oe, self.I3_ctl_pad_2_oe, self.I3_ctl_pad_1_oe,
      self.I3_ctl_pad_0_oe, self.I2_ctl_pad_3_oe, self.I181_async_pad_0_oe, self.I181_async_pad_1_oe
    )
    spare_ddr_pin_invalid <= cat(
      self.I1_ctl_pad_0_invalid, self.I3_ctl_pad_3_invalid, self.I3_ctl_pad_2_invalid,
      self.I3_ctl_pad_1_invalid, self.I3_ctl_pad_0_invalid, self.I2_ctl_pad_3_invalid,
      self.I181_async_pad_0_invalid, self.I181_async_pad_1_invalid
    )
    dram_cs_l_out <= cat(self.I2_ctl_pad_2_out, self.I2_ctl_pad_1_out, self.I2_ctl_pad_0_out, self.I1_ctl_pad_3_out)
    dram_cs_l_oe <= cat(self.I2_ctl_pad_2_oe, self.I2_ctl_pad_1_oe, self.I2_ctl_pad_0_oe, self.I1_ctl_pad_3_oe)
    dram_cs_l_invalid <= cat(
      self.I2_ctl_pad_2_invalid, self.I2_ctl_pad_1_invalid, self.I2_ctl_pad_0_invalid,
      self.I1_ctl_pad_3_invalid
    )
    net0317_0_0 <= self.I358_out14[7]
    net0317_1_1 <= self.I358_out14[6]
    net0317_2_2 <= self.I358_out14[5]
    net0317_3_3 <= self.I358_out14[4]
    net0317_4_4 <= self.I358_out14[3]
    net0317_5_5 <= self.I358_out14[2]
    net0317_6_6 <= self.I358_out14[1]
    net0317_7_7 <= self.I358_out14[0]
    net0317 <= cat(
      net0317_7_7, net0317_6_6, net0317_5_5, net0317_4_4, net0317_3_3, net0317_2_2, net0317_1_1,
      net0317_0_0
    )
    net0324_0_0 <= self.I358_out13[7]
    net0324_1_1 <= self.I358_out13[6]
    net0324_2_2 <= self.I358_out13[5]
    net0324_3_3 <= self.I358_out13[4]
    net0324_4_4 <= self.I358_out13[3]
    net0324_5_5 <= self.I358_out13[2]
    net0324_6_6 <= self.I358_out13[1]
    net0324_7_7 <= self.I358_out13[0]
    net0324 <= cat(
      net0324_7_7, net0324_6_6, net0324_5_5, net0324_4_4, net0324_3_3, net0324_2_2, net0324_1_1,
      net0324_0_0
    )
    net0509_0_0 <= self.I358_out10[1]
    net0509_1_1 <= self.I358_out10[0]
    net0509 <= cat(net0509_1_1, net0509_0_0)
    net0510_0_0 <= self.I358_out9[1]
    net0510_1_1 <= self.I358_out9[0]
    net0510 <= cat(net0510_1_1, net0510_0_0)
    net0514_0_0 <= self.I358_out4[1]
    net0514_1_1 <= self.I358_out4[0]
    net0514 <= cat(net0514_1_1, net0514_0_0)
    net0517_0_0 <= self.I358_out1[4]
    net0517_1_1 <= self.I358_out1[3]
    net0517_2_2 <= self.I358_out1[2]
    net0517_3_3 <= self.I358_out1[1]
    net0517_4_4 <= self.I358_out1[0]
    net0517 <= cat(net0517_4_4, net0517_3_3, net0517_2_2, net0517_1_1, net0517_0_0)
    net0527_0_0 <= self.I358_out25[7]
    net0527_1_1 <= self.I358_out25[6]
    net0527_2_2 <= self.I358_out25[5]
    net0527_3_3 <= self.I358_out25[4]
    net0527_4_4 <= self.I358_out25[3]
    net0527_5_5 <= self.I358_out25[2]
    net0527_6_6 <= self.I358_out25[1]
    net0527_7_7 <= self.I358_out25[0]
    net0527 <= cat(
      net0527_7_7, net0527_6_6, net0527_5_5, net0527_4_4, net0527_3_3, net0527_2_2, net0527_1_1,
      net0527_0_0
    )
    net0326_0_0 <= self.I359_out14[7]
    net0326_1_1 <= self.I359_out14[6]
    net0326_2_2 <= self.I359_out14[5]
    net0326_3_3 <= self.I359_out14[4]
    net0326_4_4 <= self.I359_out14[3]
    net0326_5_5 <= self.I359_out14[2]
    net0326_6_6 <= self.I359_out14[1]
    net0326_7_7 <= self.I359_out14[0]
    net0326 <= cat(
      net0326_7_7, net0326_6_6, net0326_5_5, net0326_4_4, net0326_3_3, net0326_2_2, net0326_1_1,
      net0326_0_0
    )
    net0309_0_0 <= self.I359_out13[7]
    net0309_1_1 <= self.I359_out13[6]
    net0309_2_2 <= self.I359_out13[5]
    net0309_3_3 <= self.I359_out13[4]
    net0309_4_4 <= self.I359_out13[3]
    net0309_5_5 <= self.I359_out13[2]
    net0309_6_6 <= self.I359_out13[1]
    net0309_7_7 <= self.I359_out13[0]
    net0309 <= cat(
      net0309_7_7, net0309_6_6, net0309_5_5, net0309_4_4, net0309_3_3, net0309_2_2, net0309_1_1,
      net0309_0_0
    )
    net0557_0_0 <= self.I359_out10[1]
    net0557_1_1 <= self.I359_out10[0]
    net0557 <= cat(net0557_1_1, net0557_0_0)
    net0558_0_0 <= self.I359_out9[1]
    net0558_1_1 <= self.I359_out9[0]
    net0558 <= cat(net0558_1_1, net0558_0_0)
    net0562_0_0 <= self.I359_out4[1]
    net0562_1_1 <= self.I359_out4[0]
    net0562 <= cat(net0562_1_1, net0562_0_0)
    net0565_0_0 <= self.I359_out1[4]
    net0565_1_1 <= self.I359_out1[3]
    net0565_2_2 <= self.I359_out1[2]
    net0565_3_3 <= self.I359_out1[1]
    net0565_4_4 <= self.I359_out1[0]
    net0565 <= cat(net0565_4_4, net0565_3_3, net0565_2_2, net0565_1_1, net0565_0_0)
    net0578_0_0 <= self.I359_out25[7]
    net0578_1_1 <= self.I359_out25[6]
    net0578_2_2 <= self.I359_out25[5]
    net0578_3_3 <= self.I359_out25[4]
    net0578_4_4 <= self.I359_out25[3]
    net0578_5_5 <= self.I359_out25[2]
    net0578_6_6 <= self.I359_out25[1]
    net0578_7_7 <= self.I359_out25[0]
    net0578 <= cat(
      net0578_7_7, net0578_6_6, net0578_5_5, net0578_4_4, net0578_3_3, net0578_2_2, net0578_1_1,
      net0578_0_0
    )
    net0643_0_0 <= self.I277_out14[7]
    net0643_1_1 <= self.I277_out14[6]
    net0643_2_2 <= self.I277_out14[5]
    net0643_3_3 <= self.I277_out14[4]
    net0643_4_4 <= self.I277_out14[3]
    net0643_5_5 <= self.I277_out14[2]
    net0643_6_6 <= self.I277_out14[1]
    net0643_7_7 <= self.I277_out14[0]
    net0643 <= cat(
      net0643_7_7, net0643_6_6, net0643_5_5, net0643_4_4, net0643_3_3, net0643_2_2, net0643_1_1,
      net0643_0_0
    )
    net0644_0_0 <= self.I277_out13[7]
    net0644_1_1 <= self.I277_out13[6]
    net0644_2_2 <= self.I277_out13[5]
    net0644_3_3 <= self.I277_out13[4]
    net0644_4_4 <= self.I277_out13[3]
    net0644_5_5 <= self.I277_out13[2]
    net0644_6_6 <= self.I277_out13[1]
    net0644_7_7 <= self.I277_out13[0]
    net0644 <= cat(
      net0644_7_7, net0644_6_6, net0644_5_5, net0644_4_4, net0644_3_3, net0644_2_2, net0644_1_1,
      net0644_0_0
    )
    net1264_0_0 <= self.I277_out10[1]
    net1264_1_1 <= self.I277_out10[0]
    net1264 <= cat(net1264_1_1, net1264_0_0)
    net1090_0_0 <= self.I277_out9[1]
    net1090_1_1 <= self.I277_out9[0]
    net1090 <= cat(net1090_1_1, net1090_0_0)
    net1097_0_0 <= self.I277_out4[1]
    net1097_1_1 <= self.I277_out4[0]
    net1097 <= cat(net1097_1_1, net1097_0_0)
    net1103_0_0 <= self.I277_out1[4]
    net1103_1_1 <= self.I277_out1[3]
    net1103_2_2 <= self.I277_out1[2]
    net1103_3_3 <= self.I277_out1[1]
    net1103_4_4 <= self.I277_out1[0]
    net1103 <= cat(net1103_4_4, net1103_3_3, net1103_2_2, net1103_1_1, net1103_0_0)
    net0629_0_0 <= self.I277_out25[7]
    net0629_1_1 <= self.I277_out25[6]
    net0629_2_2 <= self.I277_out25[5]
    net0629_3_3 <= self.I277_out25[4]
    net0629_4_4 <= self.I277_out25[3]
    net0629_5_5 <= self.I277_out25[2]
    net0629_6_6 <= self.I277_out25[1]
    net0629_7_7 <= self.I277_out25[0]
    net0629 <= cat(
      net0629_7_7, net0629_6_6, net0629_5_5, net0629_4_4, net0629_3_3, net0629_2_2, net0629_1_1,
      net0629_0_0
    )
    net0601_0_0 <= self.I278_out14[7]
    net0601_1_1 <= self.I278_out14[6]
    net0601_2_2 <= self.I278_out14[5]
    net0601_3_3 <= self.I278_out14[4]
    net0601_4_4 <= self.I278_out14[3]
    net0601_5_5 <= self.I278_out14[2]
    net0601_6_6 <= self.I278_out14[1]
    net0601_7_7 <= self.I278_out14[0]
    net0601 <= cat(
      net0601_7_7, net0601_6_6, net0601_5_5, net0601_4_4, net0601_3_3, net0601_2_2, net0601_1_1,
      net0601_0_0
    )
    net0602_0_0 <= self.I278_out13[7]
    net0602_1_1 <= self.I278_out13[6]
    net0602_2_2 <= self.I278_out13[5]
    net0602_3_3 <= self.I278_out13[4]
    net0602_4_4 <= self.I278_out13[3]
    net0602_5_5 <= self.I278_out13[2]
    net0602_6_6 <= self.I278_out13[1]
    net0602_7_7 <= self.I278_out13[0]
    net0602 <= cat(
      net0602_7_7, net0602_6_6, net0602_5_5, net0602_4_4, net0602_3_3, net0602_2_2, net0602_1_1,
      net0602_0_0
    )
    net1286_0_0 <= self.I278_out10[1]
    net1286_1_1 <= self.I278_out10[0]
    net1286 <= cat(net1286_1_1, net1286_0_0)
    net1118_0_0 <= self.I278_out9[1]
    net1118_1_1 <= self.I278_out9[0]
    net1118 <= cat(net1118_1_1, net1118_0_0)
    net1280_0_0 <= self.I278_out4[1]
    net1280_1_1 <= self.I278_out4[0]
    net1280 <= cat(net1280_1_1, net1280_0_0)
    net1277_0_0 <= self.I278_out1[4]
    net1277_1_1 <= self.I278_out1[3]
    net1277_2_2 <= self.I278_out1[2]
    net1277_3_3 <= self.I278_out1[1]
    net1277_4_4 <= self.I278_out1[0]
    net1277 <= cat(net1277_4_4, net1277_3_3, net1277_2_2, net1277_1_1, net1277_0_0)
    net0680_0_0 <= self.I278_out25[7]
    net0680_1_1 <= self.I278_out25[6]
    net0680_2_2 <= self.I278_out25[5]
    net0680_3_3 <= self.I278_out25[4]
    net0680_4_4 <= self.I278_out25[3]
    net0680_5_5 <= self.I278_out25[2]
    net0680_6_6 <= self.I278_out25[1]
    net0680_7_7 <= self.I278_out25[0]
    net0680 <= cat(
      net0680_7_7, net0680_6_6, net0680_5_5, net0680_4_4, net0680_3_3, net0680_2_2, net0680_1_1,
      net0680_0_0
    )
    net1106_0_0 <= self.I279_out14[7]
    net1106_1_1 <= self.I279_out14[6]
    net1106_2_2 <= self.I279_out14[5]
    net1106_3_3 <= self.I279_out14[4]
    net1106_4_4 <= self.I279_out14[3]
    net1106_5_5 <= self.I279_out14[2]
    net1106_6_6 <= self.I279_out14[1]
    net1106_7_7 <= self.I279_out14[0]
    net1106 <= cat(
      net1106_7_7, net1106_6_6, net1106_5_5, net1106_4_4, net1106_3_3, net1106_2_2, net1106_1_1,
      net1106_0_0
    )
    net1107_0_0 <= self.I279_out13[7]
    net1107_1_1 <= self.I279_out13[6]
    net1107_2_2 <= self.I279_out13[5]
    net1107_3_3 <= self.I279_out13[4]
    net1107_4_4 <= self.I279_out13[3]
    net1107_5_5 <= self.I279_out13[2]
    net1107_6_6 <= self.I279_out13[1]
    net1107_7_7 <= self.I279_out13[0]
    net1107 <= cat(
      net1107_7_7, net1107_6_6, net1107_5_5, net1107_4_4, net1107_3_3, net1107_2_2, net1107_1_1,
      net1107_0_0
    )
    net964_0_0 <= self.I279_out10[1]
    net964_1_1 <= self.I279_out10[0]
    net964 <= cat(net964_1_1, net964_0_0)
    net966_0_0 <= self.I279_out9[1]
    net966_1_1 <= self.I279_out9[0]
    net966 <= cat(net966_1_1, net966_0_0)
    net1136_0_0 <= self.I279_out4[1]
    net1136_1_1 <= self.I279_out4[0]
    net1136 <= cat(net1136_1_1, net1136_0_0)
    net977_0_0 <= self.I279_out1[4]
    net977_1_1 <= self.I279_out1[3]
    net977_2_2 <= self.I279_out1[2]
    net977_3_3 <= self.I279_out1[1]
    net977_4_4 <= self.I279_out1[0]
    net977 <= cat(net977_4_4, net977_3_3, net977_2_2, net977_1_1, net977_0_0)
    net0338_0_0 <= self.I279_out25[7]
    net0338_1_1 <= self.I279_out25[6]
    net0338_2_2 <= self.I279_out25[5]
    net0338_3_3 <= self.I279_out25[4]
    net0338_4_4 <= self.I279_out25[3]
    net0338_5_5 <= self.I279_out25[2]
    net0338_6_6 <= self.I279_out25[1]
    net0338_7_7 <= self.I279_out25[0]
    net0338 <= cat(
      net0338_7_7, net0338_6_6, net0338_5_5, net0338_4_4, net0338_3_3, net0338_2_2, net0338_1_1,
      net0338_0_0
    )
    net1122_0_0 <= self.I280_out14[7]
    net1122_1_1 <= self.I280_out14[6]
    net1122_2_2 <= self.I280_out14[5]
    net1122_3_3 <= self.I280_out14[4]
    net1122_4_4 <= self.I280_out14[3]
    net1122_5_5 <= self.I280_out14[2]
    net1122_6_6 <= self.I280_out14[1]
    net1122_7_7 <= self.I280_out14[0]
    net1122 <= cat(
      net1122_7_7, net1122_6_6, net1122_5_5, net1122_4_4, net1122_3_3, net1122_2_2, net1122_1_1,
      net1122_0_0
    )
    net1290_0_0 <= self.I280_out13[7]
    net1290_1_1 <= self.I280_out13[6]
    net1290_2_2 <= self.I280_out13[5]
    net1290_3_3 <= self.I280_out13[4]
    net1290_4_4 <= self.I280_out13[3]
    net1290_5_5 <= self.I280_out13[2]
    net1290_6_6 <= self.I280_out13[1]
    net1290_7_7 <= self.I280_out13[0]
    net1290 <= cat(
      net1290_7_7, net1290_6_6, net1290_5_5, net1290_4_4, net1290_3_3, net1290_2_2, net1290_1_1,
      net1290_0_0
    )
    net1164_0_0 <= self.I280_out10[1]
    net1164_1_1 <= self.I280_out10[0]
    net1164 <= cat(net1164_1_1, net1164_0_0)
    net1163_0_0 <= self.I280_out9[1]
    net1163_1_1 <= self.I280_out9[0]
    net1163 <= cat(net1163_1_1, net1163_0_0)
    net1158_0_0 <= self.I280_out4[1]
    net1158_1_1 <= self.I280_out4[0]
    net1158 <= cat(net1158_1_1, net1158_0_0)
    net1155_0_0 <= self.I280_out1[4]
    net1155_1_1 <= self.I280_out1[3]
    net1155_2_2 <= self.I280_out1[2]
    net1155_3_3 <= self.I280_out1[1]
    net1155_4_4 <= self.I280_out1[0]
    net1155 <= cat(net1155_4_4, net1155_3_3, net1155_2_2, net1155_1_1, net1155_0_0)
    net0331_0_0 <= self.I280_out25[7]
    net0331_1_1 <= self.I280_out25[6]
    net0331_2_2 <= self.I280_out25[5]
    net0331_3_3 <= self.I280_out25[4]
    net0331_4_4 <= self.I280_out25[3]
    net0331_5_5 <= self.I280_out25[2]
    net0331_6_6 <= self.I280_out25[1]
    net0331_7_7 <= self.I280_out25[0]
    net0331 <= cat(
      net0331_7_7, net0331_6_6, net0331_5_5, net0331_4_4, net0331_3_3, net0331_2_2, net0331_1_1,
      net0331_0_0
    )
    net1145_0_0 <= self.I281_out14[7]
    net1145_1_1 <= self.I281_out14[6]
    net1145_2_2 <= self.I281_out14[5]
    net1145_3_3 <= self.I281_out14[4]
    net1145_4_4 <= self.I281_out14[3]
    net1145_5_5 <= self.I281_out14[2]
    net1145_6_6 <= self.I281_out14[1]
    net1145_7_7 <= self.I281_out14[0]
    net1145 <= cat(
      net1145_7_7, net1145_6_6, net1145_5_5, net1145_4_4, net1145_3_3, net1145_2_2, net1145_1_1,
      net1145_0_0
    )
    net981_0_0 <= self.I281_out13[7]
    net981_1_1 <= self.I281_out13[6]
    net981_2_2 <= self.I281_out13[5]
    net981_3_3 <= self.I281_out13[4]
    net981_4_4 <= self.I281_out13[3]
    net981_5_5 <= self.I281_out13[2]
    net981_6_6 <= self.I281_out13[1]
    net981_7_7 <= self.I281_out13[0]
    net981 <= cat(
      net981_7_7, net981_6_6, net981_5_5, net981_4_4, net981_3_3, net981_2_2, net981_1_1, net981_0_0
    )
    net1016_0_0 <= self.I281_out10[1]
    net1016_1_1 <= self.I281_out10[0]
    net1016 <= cat(net1016_1_1, net1016_0_0)
    net1015_0_0 <= self.I281_out9[1]
    net1015_1_1 <= self.I281_out9[0]
    net1015 <= cat(net1015_1_1, net1015_0_0)
    net848_0_0 <= self.I281_out4[1]
    net848_1_1 <= self.I281_out4[0]
    net848 <= cat(net848_1_1, net848_0_0)
    net1007_0_0 <= self.I281_out1[4]
    net1007_1_1 <= self.I281_out1[3]
    net1007_2_2 <= self.I281_out1[2]
    net1007_3_3 <= self.I281_out1[1]
    net1007_4_4 <= self.I281_out1[0]
    net1007 <= cat(net1007_4_4, net1007_3_3, net1007_2_2, net1007_1_1, net1007_0_0)
    net0731_0_0 <= self.I281_out25[7]
    net0731_1_1 <= self.I281_out25[6]
    net0731_2_2 <= self.I281_out25[5]
    net0731_3_3 <= self.I281_out25[4]
    net0731_4_4 <= self.I281_out25[3]
    net0731_5_5 <= self.I281_out25[2]
    net0731_6_6 <= self.I281_out25[1]
    net0731_7_7 <= self.I281_out25[0]
    net0731 <= cat(
      net0731_7_7, net0731_6_6, net0731_5_5, net0731_4_4, net0731_3_3, net0731_2_2, net0731_1_1,
      net0731_0_0
    )
    net1167_0_0 <= self.I282_out14[7]
    net1167_1_1 <= self.I282_out14[6]
    net1167_2_2 <= self.I282_out14[5]
    net1167_3_3 <= self.I282_out14[4]
    net1167_4_4 <= self.I282_out14[3]
    net1167_5_5 <= self.I282_out14[2]
    net1167_6_6 <= self.I282_out14[1]
    net1167_7_7 <= self.I282_out14[0]
    net1167 <= cat(
      net1167_7_7, net1167_6_6, net1167_5_5, net1167_4_4, net1167_3_3, net1167_2_2, net1167_1_1,
      net1167_0_0
    )
    net997_0_0 <= self.I282_out13[7]
    net997_1_1 <= self.I282_out13[6]
    net997_2_2 <= self.I282_out13[5]
    net997_3_3 <= self.I282_out13[4]
    net997_4_4 <= self.I282_out13[3]
    net997_5_5 <= self.I282_out13[2]
    net997_6_6 <= self.I282_out13[1]
    net997_7_7 <= self.I282_out13[0]
    net997 <= cat(
      net997_7_7, net997_6_6, net997_5_5, net997_4_4, net997_3_3, net997_2_2, net997_1_1, net997_0_0
    )
    net1038_0_0 <= self.I282_out10[1]
    net1038_1_1 <= self.I282_out10[0]
    net1038 <= cat(net1038_1_1, net1038_0_0)
    net868_0_0 <= self.I282_out9[1]
    net868_1_1 <= self.I282_out9[0]
    net868 <= cat(net868_1_1, net868_0_0)
    net863_0_0 <= self.I282_out4[1]
    net863_1_1 <= self.I282_out4[0]
    net863 <= cat(net863_1_1, net863_0_0)
    net1029_0_0 <= self.I282_out1[4]
    net1029_1_1 <= self.I282_out1[3]
    net1029_2_2 <= self.I282_out1[2]
    net1029_3_3 <= self.I282_out1[1]
    net1029_4_4 <= self.I282_out1[0]
    net1029 <= cat(net1029_4_4, net1029_3_3, net1029_2_2, net1029_1_1, net1029_0_0)
    net0833_0_0 <= self.I282_out25[7]
    net0833_1_1 <= self.I282_out25[6]
    net0833_2_2 <= self.I282_out25[5]
    net0833_3_3 <= self.I282_out25[4]
    net0833_4_4 <= self.I282_out25[3]
    net0833_5_5 <= self.I282_out25[2]
    net0833_6_6 <= self.I282_out25[1]
    net0833_7_7 <= self.I282_out25[0]
    net0833 <= cat(
      net0833_7_7, net0833_6_6, net0833_5_5, net0833_4_4, net0833_3_3, net0833_2_2, net0833_1_1,
      net0833_0_0
    )
    net856_0_0 <= self.I283_out14[7]
    net856_1_1 <= self.I283_out14[6]
    net856_2_2 <= self.I283_out14[5]
    net856_3_3 <= self.I283_out14[4]
    net856_4_4 <= self.I283_out14[3]
    net856_5_5 <= self.I283_out14[2]
    net856_6_6 <= self.I283_out14[1]
    net856_7_7 <= self.I283_out14[0]
    net856 <= cat(
      net856_7_7, net856_6_6, net856_5_5, net856_4_4, net856_3_3, net856_2_2, net856_1_1, net856_0_0
    )
    net857_0_0 <= self.I283_out13[7]
    net857_1_1 <= self.I283_out13[6]
    net857_2_2 <= self.I283_out13[5]
    net857_3_3 <= self.I283_out13[4]
    net857_4_4 <= self.I283_out13[3]
    net857_5_5 <= self.I283_out13[2]
    net857_6_6 <= self.I283_out13[1]
    net857_7_7 <= self.I283_out13[0]
    net857 <= cat(
      net857_7_7, net857_6_6, net857_5_5, net857_4_4, net857_3_3, net857_2_2, net857_1_1, net857_0_0
    )
    net0371_0_0 <= self.I283_out10[1]
    net0371_1_1 <= self.I283_out10[0]
    net0371 <= cat(net0371_1_1, net0371_0_0)
    net0373_0_0 <= self.I283_out9[1]
    net0373_1_1 <= self.I283_out9[0]
    net0373 <= cat(net0373_1_1, net0373_0_0)
    net0381_0_0 <= self.I283_out4[1]
    net0381_1_1 <= self.I283_out4[0]
    net0381 <= cat(net0381_1_1, net0381_0_0)
    net0390_0_0 <= self.I283_out1[4]
    net0390_1_1 <= self.I283_out1[3]
    net0390_2_2 <= self.I283_out1[2]
    net0390_3_3 <= self.I283_out1[1]
    net0390_4_4 <= self.I283_out1[0]
    net0390 <= cat(net0390_4_4, net0390_3_3, net0390_2_2, net0390_1_1, net0390_0_0)
    net0934_0_0 <= self.I283_out25[7]
    net0934_1_1 <= self.I283_out25[6]
    net0934_2_2 <= self.I283_out25[5]
    net0934_3_3 <= self.I283_out25[4]
    net0934_4_4 <= self.I283_out25[3]
    net0934_5_5 <= self.I283_out25[2]
    net0934_6_6 <= self.I283_out25[1]
    net0934_7_7 <= self.I283_out25[0]
    net0934 <= cat(
      net0934_7_7, net0934_6_6, net0934_5_5, net0934_4_4, net0934_3_3, net0934_2_2, net0934_1_1,
      net0934_0_0
    )
    net872_0_0 <= self.I284_out14[7]
    net872_1_1 <= self.I284_out14[6]
    net872_2_2 <= self.I284_out14[5]
    net872_3_3 <= self.I284_out14[4]
    net872_4_4 <= self.I284_out14[3]
    net872_5_5 <= self.I284_out14[2]
    net872_6_6 <= self.I284_out14[1]
    net872_7_7 <= self.I284_out14[0]
    net872 <= cat(
      net872_7_7, net872_6_6, net872_5_5, net872_4_4, net872_3_3, net872_2_2, net872_1_1, net872_0_0
    )
    net1042_0_0 <= self.I284_out13[7]
    net1042_1_1 <= self.I284_out13[6]
    net1042_2_2 <= self.I284_out13[5]
    net1042_3_3 <= self.I284_out13[4]
    net1042_4_4 <= self.I284_out13[3]
    net1042_5_5 <= self.I284_out13[2]
    net1042_6_6 <= self.I284_out13[1]
    net1042_7_7 <= self.I284_out13[0]
    net1042 <= cat(
      net1042_7_7, net1042_6_6, net1042_5_5, net1042_4_4, net1042_3_3, net1042_2_2, net1042_1_1,
      net1042_0_0
    )
    net0408_0_0 <= self.I284_out10[1]
    net0408_1_1 <= self.I284_out10[0]
    net0408 <= cat(net0408_1_1, net0408_0_0)
    net0407_0_0 <= self.I284_out9[1]
    net0407_1_1 <= self.I284_out9[0]
    net0407 <= cat(net0407_1_1, net0407_0_0)
    net0402_0_0 <= self.I284_out4[1]
    net0402_1_1 <= self.I284_out4[0]
    net0402 <= cat(net0402_1_1, net0402_0_0)
    net0399_0_0 <= self.I284_out1[4]
    net0399_1_1 <= self.I284_out1[3]
    net0399_2_2 <= self.I284_out1[2]
    net0399_3_3 <= self.I284_out1[1]
    net0399_4_4 <= self.I284_out1[0]
    net0399 <= cat(net0399_4_4, net0399_3_3, net0399_2_2, net0399_1_1, net0399_0_0)
    net0933_0_0 <= self.I284_out25[7]
    net0933_1_1 <= self.I284_out25[6]
    net0933_2_2 <= self.I284_out25[5]
    net0933_3_3 <= self.I284_out25[4]
    net0933_4_4 <= self.I284_out25[3]
    net0933_5_5 <= self.I284_out25[2]
    net0933_6_6 <= self.I284_out25[1]
    net0933_7_7 <= self.I284_out25[0]
    net0933 <= cat(
      net0933_7_7, net0933_6_6, net0933_5_5, net0933_4_4, net0933_3_3, net0933_2_2, net0933_1_1,
      net0933_0_0
    )
  end
end
