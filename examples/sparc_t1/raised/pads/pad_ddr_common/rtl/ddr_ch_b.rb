# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ddr_ch_b.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/ddr_ch_b.v:22 (fixed configuration)
class DdrChB < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ddr_ch_b"
  end

  input :afo, width: 144
  input :serial_in, width: 144
  output :afi, width: 144
  output :serial_out, width: 144
  input :pad_clk_si
  input :testmode_l
  input :test_mode
  output :bypass_enable_out
  output :ps_select_out
  input :rclk
  input :se
  output :pad_clk_so
  input :update_dr_in
  input :dram_io_data_out, width: 288
  input :spare_ddr_pin_in, width: 10
  output :spare_ddr_pin_out, width: 10
  output :spare_ddr_pin_oe, width: 10
  output :spare_ddr_pin_invalid, width: 10
  input :spare_ddr_data, width: 10
  input :dram_io_ptr_clk_inv, width: 5
  output :bso
  input :bsi
  input :bypass_enable_in
  output :mode_ctrl_out
  output :update_dr_out
  output :shift_dr_out
  output :clock_dr_out
  output :hiz_n_out
  input :ps_select_in
  input :mode_ctrl_in
  input :shift_dr_in
  input :clock_dr_in
  input :hiz_n_in
  input :strobe
  output :arst_l_out
  output :io_dram_data_in, width: 256
  output :io_dram_ecc_in, width: 32
  input :dram_io_addr, width: 15
  input :dram_io_clk_enable
  input :dram_io_cke
  input :dram_io_bank, width: 3
  input :dram_io_ras_l
  input :dram_io_write_en_l
  input :dram_io_cas_l
  input :dram_io_cs_l, width: 4
  input :dram_dq_in, width: 128
  output :dram_dq_out, width: 128
  output :dram_dq_oe, width: 128
  output :dram_dq_invalid, width: 128
  input :dram_addr_in, width: 15
  output :dram_addr_out, width: 15
  output :dram_addr_oe, width: 15
  output :dram_addr_invalid, width: 15
  input :dram_cb_in, width: 16
  output :dram_cb_out, width: 16
  output :dram_cb_oe, width: 16
  output :dram_cb_invalid, width: 16
  input :dram_dqs_in, width: 36
  output :dram_dqs_out, width: 36
  output :dram_dqs_oe, width: 36
  output :dram_dqs_invalid, width: 36
  output :dram_dqs_delay_src, width: 36
  input :dram_dqs_delayed, width: 36
  input :dram_cke_in
  output :dram_cke_out
  output :dram_cke_oe
  output :dram_cke_invalid
  input :dram_ba_in, width: 3
  output :dram_ba_out, width: 3
  output :dram_ba_oe, width: 3
  output :dram_ba_invalid, width: 3
  input :dram_ck_n_in, width: 4
  output :dram_ck_n_out, width: 4
  output :dram_ck_n_oe, width: 4
  output :dram_ck_n_invalid, width: 4
  input :dram_ck_p_in, width: 4
  output :dram_ck_p_out, width: 4
  output :dram_ck_p_oe, width: 4
  output :dram_ck_p_invalid, width: 4
  output :io_dram_data_valid
  input :dram_ras_l_in
  output :dram_ras_l_out
  output :dram_ras_l_oe
  output :dram_ras_l_invalid
  input :dram_we_l_in
  output :dram_we_l_out
  output :dram_we_l_oe
  output :dram_we_l_invalid
  input :dram_cas_l_in
  output :dram_cas_l_out
  output :dram_cas_l_oe
  output :dram_cas_l_invalid
  input :dram_cs_l_in, width: 4
  output :dram_cs_l_out, width: 4
  output :dram_cs_l_oe, width: 4
  output :dram_cs_l_invalid, width: 4
  input :burst_length_four
  input :dram_io_pad_clk_inv
  input :dram_io_pad_enable
  input :dram_io_drive_enable
  input :rst_l
  input :lpf_code, width: 5
  input :dram_io_channel_disabled
  input :dram_io_drive_data
  input :cbu, width: 8
  input :vdd_h
  input :cbd, width: 8
  input :dram_arst_l

  wire :spare_ddr_pin, width: 10
  wire :dram_dq, width: 128
  wire :dram_addr, width: 15
  wire :dram_cb, width: 16
  wire :dram_dqs, width: 36
  wire :dram_ba, width: 3
  wire :dram_ck_n, width: 4
  wire :dram_ck_p, width: 4
  wire :dram_cs_l, width: 4
  wire :dram_cke
  wire :dram_ras_l
  wire :dram_we_l
  wire :dram_cas_l
  wire :cbd_l, width: 8
  wire :net0187, width: 8
  wire :net0182, width: 8
  wire :net0186, width: 8
  wire :net0412, width: 8
  wire :net0413, width: 8
  wire :cbu_l, width: 8
  wire :pad_pos_cnt, width: 2
  wire :pad_neg_cnt, width: 2
  wire :net0173
  wire :net0200
  wire :net0201
  wire :net0202
  wire :net0300
  wire :net0203
  wire :net0301
  wire :net0302
  wire :net0204
  wire :net0303
  wire :net0205
  wire :net0304
  wire :net0305
  wire :net0306
  wire :net0253
  wire :net0254
  wire :bso0_bsi1
  wire :pad_clk_so0_plogic_si1
  wire :se_out
  wire :net0241
  wire :net0247
  wire :net0249
  wire :net0191
  wire :net0192
  wire :net0193
  wire :net0212
  wire :net0194
  wire :net0213
  wire :net0195
  wire :net0196
  wire :net0197
  wire :net0198
  wire :net0316
  wire :net0199
  wire :pvt_so_top_si
  wire :plogic_clk_so1_pad_si2
  wire :bso_pre_latch
  wire :I0_vrefcode_i_l, width: 8
  wire :I0_vrefcode_i_r, width: 8
  wire :I0_afo, width: 72
  wire :I0_serial_in, width: 72
  wire :I0_serial_out, width: 72
  wire :I0_afi, width: 72
  wire :I0_cbu_o_l, width: 8
  wire :I0_cbd_o_l, width: 8
  wire :I0_dram_io_ptr_clk_inv_i_r, width: 2
  wire :I0_cbu_i_r, width: 8
  wire :I0_cbd_i_r, width: 8
  wire :I0_cbu_o_r, width: 8
  wire :I0_cbd_o_r, width: 8
  wire :I0_spare_ddr_data, width: 2
  wire :I0_dram_io_ptr_clk_inv_i_l, width: 2
  wire :I0_dram_io_data_out_pin_95
  wire :I0_dram_io_data_out_pin_94
  wire :I0_dram_io_data_out_pin_93
  wire :I0_dram_io_data_out_pin_92
  wire :I0_dram_io_data_out_pin_91
  wire :I0_dram_io_data_out_pin_90
  wire :I0_dram_io_data_out_pin_89
  wire :I0_dram_io_data_out_pin_88
  wire :I0_dram_io_data_out_pin_87
  wire :I0_dram_io_data_out_pin_86
  wire :I0_dram_io_data_out_pin_85
  wire :I0_dram_io_data_out_pin_84
  wire :I0_dram_io_data_out_pin_83
  wire :I0_dram_io_data_out_pin_82
  wire :I0_dram_io_data_out_pin_81
  wire :I0_dram_io_data_out_pin_80
  wire :I0_dram_io_data_out_pin_79
  wire :I0_dram_io_data_out_pin_78
  wire :I0_dram_io_data_out_pin_77
  wire :I0_dram_io_data_out_pin_76
  wire :I0_dram_io_data_out_pin_75
  wire :I0_dram_io_data_out_pin_74
  wire :I0_dram_io_data_out_pin_73
  wire :I0_dram_io_data_out_pin_72
  wire :I0_dram_io_data_out_pin_71
  wire :I0_dram_io_data_out_pin_70
  wire :I0_dram_io_data_out_pin_69
  wire :I0_dram_io_data_out_pin_68
  wire :I0_dram_io_data_out_pin_67
  wire :I0_dram_io_data_out_pin_66
  wire :I0_dram_io_data_out_pin_65
  wire :I0_dram_io_data_out_pin_64
  wire :I0_dram_io_data_out_pin_31
  wire :I0_dram_io_data_out_pin_30
  wire :I0_dram_io_data_out_pin_29
  wire :I0_dram_io_data_out_pin_28
  wire :I0_dram_io_data_out_pin_27
  wire :I0_dram_io_data_out_pin_26
  wire :I0_dram_io_data_out_pin_25
  wire :I0_dram_io_data_out_pin_24
  wire :I0_dram_io_data_out_pin_23
  wire :I0_dram_io_data_out_pin_22
  wire :I0_dram_io_data_out_pin_21
  wire :I0_dram_io_data_out_pin_20
  wire :I0_dram_io_data_out_pin_19
  wire :I0_dram_io_data_out_pin_18
  wire :I0_dram_io_data_out_pin_17
  wire :I0_dram_io_data_out_pin_16
  wire :I0_dram_io_data_out_pin_15
  wire :I0_dram_io_data_out_pin_14
  wire :I0_dram_io_data_out_pin_13
  wire :I0_dram_io_data_out_pin_12
  wire :I0_dram_io_data_out_pin_11
  wire :I0_dram_io_data_out_pin_10
  wire :I0_dram_io_data_out_pin_9
  wire :I0_dram_io_data_out_pin_8
  wire :I0_dram_io_data_out_pin_7
  wire :I0_dram_io_data_out_pin_6
  wire :I0_dram_io_data_out_pin_5
  wire :I0_dram_io_data_out_pin_4
  wire :I0_dram_io_data_out_pin_3
  wire :I0_dram_io_data_out_pin_2
  wire :I0_dram_io_data_out_pin_1
  wire :I0_dram_io_data_out_pin_0
  wire :I0_cbd_i_l, width: 8
  wire :I0_dram_io_data_out_pin_175
  wire :I0_dram_io_data_out_pin_174
  wire :I0_dram_io_data_out_pin_173
  wire :I0_dram_io_data_out_pin_172
  wire :I0_dram_io_data_out_pin_171
  wire :I0_dram_io_data_out_pin_170
  wire :I0_dram_io_data_out_pin_169
  wire :I0_dram_io_data_out_pin_168
  wire :I0_dram_io_data_out_pin_167
  wire :I0_dram_io_data_out_pin_166
  wire :I0_dram_io_data_out_pin_165
  wire :I0_dram_io_data_out_pin_164
  wire :I0_dram_io_data_out_pin_163
  wire :I0_dram_io_data_out_pin_162
  wire :I0_dram_io_data_out_pin_161
  wire :I0_dram_io_data_out_pin_160
  wire :I0_dram_io_data_out_pin_159
  wire :I0_dram_io_data_out_pin_158
  wire :I0_dram_io_data_out_pin_157
  wire :I0_dram_io_data_out_pin_156
  wire :I0_dram_io_data_out_pin_155
  wire :I0_dram_io_data_out_pin_154
  wire :I0_dram_io_data_out_pin_153
  wire :I0_dram_io_data_out_pin_152
  wire :I0_dram_io_data_out_pin_151
  wire :I0_dram_io_data_out_pin_150
  wire :I0_dram_io_data_out_pin_149
  wire :I0_dram_io_data_out_pin_148
  wire :I0_dram_io_data_out_pin_147
  wire :I0_dram_io_data_out_pin_146
  wire :I0_dram_io_data_out_pin_145
  wire :I0_dram_io_data_out_pin_144
  wire :I0_dram_io_data_out_pin_279
  wire :I0_dram_io_data_out_pin_278
  wire :I0_dram_io_data_out_pin_277
  wire :I0_dram_io_data_out_pin_276
  wire :I0_dram_io_data_out_pin_275
  wire :I0_dram_io_data_out_pin_274
  wire :I0_dram_io_data_out_pin_273
  wire :I0_dram_io_data_out_pin_272
  wire :I0_io_dram_data_in_pin_223
  wire :I0_io_dram_data_in_pin_222
  wire :I0_io_dram_data_in_pin_221
  wire :I0_io_dram_data_in_pin_220
  wire :I0_io_dram_data_in_pin_219
  wire :I0_io_dram_data_in_pin_218
  wire :I0_io_dram_data_in_pin_217
  wire :I0_io_dram_data_in_pin_216
  wire :I0_io_dram_data_in_pin_215
  wire :I0_io_dram_data_in_pin_214
  wire :I0_io_dram_data_in_pin_213
  wire :I0_io_dram_data_in_pin_212
  wire :I0_io_dram_data_in_pin_211
  wire :I0_io_dram_data_in_pin_210
  wire :I0_io_dram_data_in_pin_209
  wire :I0_io_dram_data_in_pin_208
  wire :I0_io_dram_data_in_pin_207
  wire :I0_io_dram_data_in_pin_206
  wire :I0_io_dram_data_in_pin_205
  wire :I0_io_dram_data_in_pin_204
  wire :I0_io_dram_data_in_pin_203
  wire :I0_io_dram_data_in_pin_202
  wire :I0_io_dram_data_in_pin_201
  wire :I0_io_dram_data_in_pin_200
  wire :I0_io_dram_data_in_pin_199
  wire :I0_io_dram_data_in_pin_198
  wire :I0_io_dram_data_in_pin_197
  wire :I0_io_dram_data_in_pin_196
  wire :I0_io_dram_data_in_pin_195
  wire :I0_io_dram_data_in_pin_194
  wire :I0_io_dram_data_in_pin_193
  wire :I0_io_dram_data_in_pin_192
  wire :I0_dram_io_data_out_pin_135
  wire :I0_dram_io_data_out_pin_134
  wire :I0_dram_io_data_out_pin_133
  wire :I0_dram_io_data_out_pin_132
  wire :I0_dram_io_data_out_pin_131
  wire :I0_dram_io_data_out_pin_130
  wire :I0_dram_io_data_out_pin_129
  wire :I0_dram_io_data_out_pin_128
  wire :I0_io_dram_ecc_in_pin_23
  wire :I0_io_dram_ecc_in_pin_22
  wire :I0_io_dram_ecc_in_pin_21
  wire :I0_io_dram_ecc_in_pin_20
  wire :I0_io_dram_ecc_in_pin_19
  wire :I0_io_dram_ecc_in_pin_18
  wire :I0_io_dram_ecc_in_pin_17
  wire :I0_io_dram_ecc_in_pin_16
  wire :I0_io_dram_ecc_in_pin_7
  wire :I0_io_dram_ecc_in_pin_6
  wire :I0_io_dram_ecc_in_pin_5
  wire :I0_io_dram_ecc_in_pin_4
  wire :I0_io_dram_ecc_in_pin_3
  wire :I0_io_dram_ecc_in_pin_2
  wire :I0_io_dram_ecc_in_pin_1
  wire :I0_io_dram_ecc_in_pin_0
  wire :I0_io_dram_data_in_pin_159
  wire :I0_io_dram_data_in_pin_158
  wire :I0_io_dram_data_in_pin_157
  wire :I0_io_dram_data_in_pin_156
  wire :I0_io_dram_data_in_pin_155
  wire :I0_io_dram_data_in_pin_154
  wire :I0_io_dram_data_in_pin_153
  wire :I0_io_dram_data_in_pin_152
  wire :I0_io_dram_data_in_pin_151
  wire :I0_io_dram_data_in_pin_150
  wire :I0_io_dram_data_in_pin_149
  wire :I0_io_dram_data_in_pin_148
  wire :I0_io_dram_data_in_pin_147
  wire :I0_io_dram_data_in_pin_146
  wire :I0_io_dram_data_in_pin_145
  wire :I0_io_dram_data_in_pin_144
  wire :I0_io_dram_data_in_pin_143
  wire :I0_io_dram_data_in_pin_142
  wire :I0_io_dram_data_in_pin_141
  wire :I0_io_dram_data_in_pin_140
  wire :I0_io_dram_data_in_pin_139
  wire :I0_io_dram_data_in_pin_138
  wire :I0_io_dram_data_in_pin_137
  wire :I0_io_dram_data_in_pin_136
  wire :I0_io_dram_data_in_pin_135
  wire :I0_io_dram_data_in_pin_134
  wire :I0_io_dram_data_in_pin_133
  wire :I0_io_dram_data_in_pin_132
  wire :I0_io_dram_data_in_pin_131
  wire :I0_io_dram_data_in_pin_130
  wire :I0_io_dram_data_in_pin_129
  wire :I0_io_dram_data_in_pin_128
  wire :I0_io_dram_data_in_pin_31
  wire :I0_io_dram_data_in_pin_30
  wire :I0_io_dram_data_in_pin_29
  wire :I0_io_dram_data_in_pin_28
  wire :I0_io_dram_data_in_pin_27
  wire :I0_io_dram_data_in_pin_26
  wire :I0_io_dram_data_in_pin_25
  wire :I0_io_dram_data_in_pin_24
  wire :I0_io_dram_data_in_pin_23
  wire :I0_io_dram_data_in_pin_22
  wire :I0_io_dram_data_in_pin_21
  wire :I0_io_dram_data_in_pin_20
  wire :I0_io_dram_data_in_pin_19
  wire :I0_io_dram_data_in_pin_18
  wire :I0_io_dram_data_in_pin_17
  wire :I0_io_dram_data_in_pin_16
  wire :I0_io_dram_data_in_pin_15
  wire :I0_io_dram_data_in_pin_14
  wire :I0_io_dram_data_in_pin_13
  wire :I0_io_dram_data_in_pin_12
  wire :I0_io_dram_data_in_pin_11
  wire :I0_io_dram_data_in_pin_10
  wire :I0_io_dram_data_in_pin_9
  wire :I0_io_dram_data_in_pin_8
  wire :I0_io_dram_data_in_pin_7
  wire :I0_io_dram_data_in_pin_6
  wire :I0_io_dram_data_in_pin_5
  wire :I0_io_dram_data_in_pin_4
  wire :I0_io_dram_data_in_pin_3
  wire :I0_io_dram_data_in_pin_2
  wire :I0_io_dram_data_in_pin_1
  wire :I0_io_dram_data_in_pin_0
  wire :I0_dram_addr_pin_9_in
  wire :I0_dram_addr_pin_9_out
  wire :I0_dram_addr_pin_9_oe
  wire :I0_dram_addr_pin_9_invalid
  wire :I0_dram_addr_pin_8_in
  wire :I0_dram_addr_pin_8_out
  wire :I0_dram_addr_pin_8_oe
  wire :I0_dram_addr_pin_8_invalid
  wire :I0_dram_addr_pin_7_in
  wire :I0_dram_addr_pin_7_out
  wire :I0_dram_addr_pin_7_oe
  wire :I0_dram_addr_pin_7_invalid
  wire :I0_dram_addr_pin_6_in
  wire :I0_dram_addr_pin_6_out
  wire :I0_dram_addr_pin_6_oe
  wire :I0_dram_addr_pin_6_invalid
  wire :I0_dram_addr_pin_5_in
  wire :I0_dram_addr_pin_5_out
  wire :I0_dram_addr_pin_5_oe
  wire :I0_dram_addr_pin_5_invalid
  wire :I0_dram_addr_pin_4_in
  wire :I0_dram_addr_pin_4_out
  wire :I0_dram_addr_pin_4_oe
  wire :I0_dram_addr_pin_4_invalid
  wire :I0_dram_addr_pin_3_in
  wire :I0_dram_addr_pin_3_out
  wire :I0_dram_addr_pin_3_oe
  wire :I0_dram_addr_pin_3_invalid
  wire :I0_dram_addr_pin_2_in
  wire :I0_dram_addr_pin_2_out
  wire :I0_dram_addr_pin_2_oe
  wire :I0_dram_addr_pin_2_invalid
  wire :I0_dram_addr_pin_1_in
  wire :I0_dram_addr_pin_1_out
  wire :I0_dram_addr_pin_1_oe
  wire :I0_dram_addr_pin_1_invalid
  wire :I0_dram_addr_pin_0_in
  wire :I0_dram_addr_pin_0_out
  wire :I0_dram_addr_pin_0_oe
  wire :I0_dram_addr_pin_0_invalid
  wire :I0_dram_io_addr_pin_9
  wire :I0_dram_io_addr_pin_8
  wire :I0_dram_io_addr_pin_7
  wire :I0_dram_io_addr_pin_6
  wire :I0_dram_io_addr_pin_5
  wire :I0_dram_io_addr_pin_4
  wire :I0_dram_io_addr_pin_3
  wire :I0_dram_io_addr_pin_2
  wire :I0_dram_io_addr_pin_1
  wire :I0_dram_io_addr_pin_0
  wire :I0_dram_dqs_pin_12_in
  wire :I0_dram_dqs_pin_12_out
  wire :I0_dram_dqs_pin_12_oe
  wire :I0_dram_dqs_pin_12_invalid
  wire :I0_dram_dqs_pin_12_delay_src
  wire :I0_dram_dqs_pin_12_delayed
  wire :I0_dram_dqs_pin_11_in
  wire :I0_dram_dqs_pin_11_out
  wire :I0_dram_dqs_pin_11_oe
  wire :I0_dram_dqs_pin_11_invalid
  wire :I0_dram_dqs_pin_11_delay_src
  wire :I0_dram_dqs_pin_11_delayed
  wire :I0_dram_dqs_pin_10_in
  wire :I0_dram_dqs_pin_10_out
  wire :I0_dram_dqs_pin_10_oe
  wire :I0_dram_dqs_pin_10_invalid
  wire :I0_dram_dqs_pin_10_delay_src
  wire :I0_dram_dqs_pin_10_delayed
  wire :I0_dram_dqs_pin_9_in
  wire :I0_dram_dqs_pin_9_out
  wire :I0_dram_dqs_pin_9_oe
  wire :I0_dram_dqs_pin_9_invalid
  wire :I0_dram_dqs_pin_9_delay_src
  wire :I0_dram_dqs_pin_9_delayed
  wire :I0_dram_dqs_pin_8_in
  wire :I0_dram_dqs_pin_8_out
  wire :I0_dram_dqs_pin_8_oe
  wire :I0_dram_dqs_pin_8_invalid
  wire :I0_dram_dqs_pin_8_delay_src
  wire :I0_dram_dqs_pin_8_delayed
  wire :I0_spare_ddr_pin_in, width: 2
  wire :I0_spare_ddr_pin_out, width: 2
  wire :I0_spare_ddr_pin_oe, width: 2
  wire :I0_spare_ddr_pin_invalid, width: 2
  wire :I0_dram_ck_n_out, width: 4
  wire :I0_dram_ck_n_oe, width: 4
  wire :I0_dram_ck_n_invalid, width: 4
  wire :I0_dram_ck_p_out, width: 4
  wire :I0_dram_ck_p_oe, width: 4
  wire :I0_dram_ck_p_invalid, width: 4
  wire :I0_dram_io_bank
  wire :I0_dram_addr_pin_14_in
  wire :I0_dram_addr_pin_14_out
  wire :I0_dram_addr_pin_14_oe
  wire :I0_dram_addr_pin_14_invalid
  wire :I0_dram_addr_pin_13_in
  wire :I0_dram_addr_pin_13_out
  wire :I0_dram_addr_pin_13_oe
  wire :I0_dram_addr_pin_13_invalid
  wire :I0_dram_addr_pin_12_in
  wire :I0_dram_addr_pin_12_out
  wire :I0_dram_addr_pin_12_oe
  wire :I0_dram_addr_pin_12_invalid
  wire :I0_dram_addr_pin_11_in
  wire :I0_dram_addr_pin_11_out
  wire :I0_dram_addr_pin_11_oe
  wire :I0_dram_addr_pin_11_invalid
  wire :I0_dram_ba_in
  wire :I0_dram_ba_out
  wire :I0_dram_ba_oe
  wire :I0_dram_ba_invalid
  wire :I0_dram_io_addr_pin_14
  wire :I0_dram_io_addr_pin_13
  wire :I0_dram_io_addr_pin_12
  wire :I0_dram_io_addr_pin_11
  wire :I0_dram_dq_pin_95_in
  wire :I0_dram_dq_pin_95_out
  wire :I0_dram_dq_pin_95_oe
  wire :I0_dram_dq_pin_95_invalid
  wire :I0_dram_dq_pin_94_in
  wire :I0_dram_dq_pin_94_out
  wire :I0_dram_dq_pin_94_oe
  wire :I0_dram_dq_pin_94_invalid
  wire :I0_dram_dq_pin_93_in
  wire :I0_dram_dq_pin_93_out
  wire :I0_dram_dq_pin_93_oe
  wire :I0_dram_dq_pin_93_invalid
  wire :I0_dram_dq_pin_92_in
  wire :I0_dram_dq_pin_92_out
  wire :I0_dram_dq_pin_92_oe
  wire :I0_dram_dq_pin_92_invalid
  wire :I0_dram_dq_pin_91_in
  wire :I0_dram_dq_pin_91_out
  wire :I0_dram_dq_pin_91_oe
  wire :I0_dram_dq_pin_91_invalid
  wire :I0_dram_dq_pin_90_in
  wire :I0_dram_dq_pin_90_out
  wire :I0_dram_dq_pin_90_oe
  wire :I0_dram_dq_pin_90_invalid
  wire :I0_dram_dq_pin_89_in
  wire :I0_dram_dq_pin_89_out
  wire :I0_dram_dq_pin_89_oe
  wire :I0_dram_dq_pin_89_invalid
  wire :I0_dram_dq_pin_88_in
  wire :I0_dram_dq_pin_88_out
  wire :I0_dram_dq_pin_88_oe
  wire :I0_dram_dq_pin_88_invalid
  wire :I0_dram_dq_pin_87_in
  wire :I0_dram_dq_pin_87_out
  wire :I0_dram_dq_pin_87_oe
  wire :I0_dram_dq_pin_87_invalid
  wire :I0_dram_dq_pin_86_in
  wire :I0_dram_dq_pin_86_out
  wire :I0_dram_dq_pin_86_oe
  wire :I0_dram_dq_pin_86_invalid
  wire :I0_dram_dq_pin_85_in
  wire :I0_dram_dq_pin_85_out
  wire :I0_dram_dq_pin_85_oe
  wire :I0_dram_dq_pin_85_invalid
  wire :I0_dram_dq_pin_84_in
  wire :I0_dram_dq_pin_84_out
  wire :I0_dram_dq_pin_84_oe
  wire :I0_dram_dq_pin_84_invalid
  wire :I0_dram_dq_pin_83_in
  wire :I0_dram_dq_pin_83_out
  wire :I0_dram_dq_pin_83_oe
  wire :I0_dram_dq_pin_83_invalid
  wire :I0_dram_dq_pin_82_in
  wire :I0_dram_dq_pin_82_out
  wire :I0_dram_dq_pin_82_oe
  wire :I0_dram_dq_pin_82_invalid
  wire :I0_dram_dq_pin_81_in
  wire :I0_dram_dq_pin_81_out
  wire :I0_dram_dq_pin_81_oe
  wire :I0_dram_dq_pin_81_invalid
  wire :I0_dram_dq_pin_80_in
  wire :I0_dram_dq_pin_80_out
  wire :I0_dram_dq_pin_80_oe
  wire :I0_dram_dq_pin_80_invalid
  wire :I0_dram_dq_pin_79_in
  wire :I0_dram_dq_pin_79_out
  wire :I0_dram_dq_pin_79_oe
  wire :I0_dram_dq_pin_79_invalid
  wire :I0_dram_dq_pin_78_in
  wire :I0_dram_dq_pin_78_out
  wire :I0_dram_dq_pin_78_oe
  wire :I0_dram_dq_pin_78_invalid
  wire :I0_dram_dq_pin_77_in
  wire :I0_dram_dq_pin_77_out
  wire :I0_dram_dq_pin_77_oe
  wire :I0_dram_dq_pin_77_invalid
  wire :I0_dram_dq_pin_76_in
  wire :I0_dram_dq_pin_76_out
  wire :I0_dram_dq_pin_76_oe
  wire :I0_dram_dq_pin_76_invalid
  wire :I0_dram_dq_pin_75_in
  wire :I0_dram_dq_pin_75_out
  wire :I0_dram_dq_pin_75_oe
  wire :I0_dram_dq_pin_75_invalid
  wire :I0_dram_dq_pin_74_in
  wire :I0_dram_dq_pin_74_out
  wire :I0_dram_dq_pin_74_oe
  wire :I0_dram_dq_pin_74_invalid
  wire :I0_dram_dq_pin_73_in
  wire :I0_dram_dq_pin_73_out
  wire :I0_dram_dq_pin_73_oe
  wire :I0_dram_dq_pin_73_invalid
  wire :I0_dram_dq_pin_72_in
  wire :I0_dram_dq_pin_72_out
  wire :I0_dram_dq_pin_72_oe
  wire :I0_dram_dq_pin_72_invalid
  wire :I0_dram_dq_pin_71_in
  wire :I0_dram_dq_pin_71_out
  wire :I0_dram_dq_pin_71_oe
  wire :I0_dram_dq_pin_71_invalid
  wire :I0_dram_dq_pin_70_in
  wire :I0_dram_dq_pin_70_out
  wire :I0_dram_dq_pin_70_oe
  wire :I0_dram_dq_pin_70_invalid
  wire :I0_dram_dq_pin_69_in
  wire :I0_dram_dq_pin_69_out
  wire :I0_dram_dq_pin_69_oe
  wire :I0_dram_dq_pin_69_invalid
  wire :I0_dram_dq_pin_68_in
  wire :I0_dram_dq_pin_68_out
  wire :I0_dram_dq_pin_68_oe
  wire :I0_dram_dq_pin_68_invalid
  wire :I0_dram_dq_pin_67_in
  wire :I0_dram_dq_pin_67_out
  wire :I0_dram_dq_pin_67_oe
  wire :I0_dram_dq_pin_67_invalid
  wire :I0_dram_dq_pin_66_in
  wire :I0_dram_dq_pin_66_out
  wire :I0_dram_dq_pin_66_oe
  wire :I0_dram_dq_pin_66_invalid
  wire :I0_dram_dq_pin_65_in
  wire :I0_dram_dq_pin_65_out
  wire :I0_dram_dq_pin_65_oe
  wire :I0_dram_dq_pin_65_invalid
  wire :I0_dram_dq_pin_64_in
  wire :I0_dram_dq_pin_64_out
  wire :I0_dram_dq_pin_64_oe
  wire :I0_dram_dq_pin_64_invalid
  wire :I0_dram_dq_pin_31_in
  wire :I0_dram_dq_pin_31_out
  wire :I0_dram_dq_pin_31_oe
  wire :I0_dram_dq_pin_31_invalid
  wire :I0_dram_dq_pin_30_in
  wire :I0_dram_dq_pin_30_out
  wire :I0_dram_dq_pin_30_oe
  wire :I0_dram_dq_pin_30_invalid
  wire :I0_dram_dq_pin_29_in
  wire :I0_dram_dq_pin_29_out
  wire :I0_dram_dq_pin_29_oe
  wire :I0_dram_dq_pin_29_invalid
  wire :I0_dram_dq_pin_28_in
  wire :I0_dram_dq_pin_28_out
  wire :I0_dram_dq_pin_28_oe
  wire :I0_dram_dq_pin_28_invalid
  wire :I0_dram_dq_pin_27_in
  wire :I0_dram_dq_pin_27_out
  wire :I0_dram_dq_pin_27_oe
  wire :I0_dram_dq_pin_27_invalid
  wire :I0_dram_dq_pin_26_in
  wire :I0_dram_dq_pin_26_out
  wire :I0_dram_dq_pin_26_oe
  wire :I0_dram_dq_pin_26_invalid
  wire :I0_dram_dq_pin_25_in
  wire :I0_dram_dq_pin_25_out
  wire :I0_dram_dq_pin_25_oe
  wire :I0_dram_dq_pin_25_invalid
  wire :I0_dram_dq_pin_24_in
  wire :I0_dram_dq_pin_24_out
  wire :I0_dram_dq_pin_24_oe
  wire :I0_dram_dq_pin_24_invalid
  wire :I0_dram_dq_pin_23_in
  wire :I0_dram_dq_pin_23_out
  wire :I0_dram_dq_pin_23_oe
  wire :I0_dram_dq_pin_23_invalid
  wire :I0_dram_dq_pin_22_in
  wire :I0_dram_dq_pin_22_out
  wire :I0_dram_dq_pin_22_oe
  wire :I0_dram_dq_pin_22_invalid
  wire :I0_dram_dq_pin_21_in
  wire :I0_dram_dq_pin_21_out
  wire :I0_dram_dq_pin_21_oe
  wire :I0_dram_dq_pin_21_invalid
  wire :I0_dram_dq_pin_20_in
  wire :I0_dram_dq_pin_20_out
  wire :I0_dram_dq_pin_20_oe
  wire :I0_dram_dq_pin_20_invalid
  wire :I0_dram_dq_pin_19_in
  wire :I0_dram_dq_pin_19_out
  wire :I0_dram_dq_pin_19_oe
  wire :I0_dram_dq_pin_19_invalid
  wire :I0_dram_dq_pin_18_in
  wire :I0_dram_dq_pin_18_out
  wire :I0_dram_dq_pin_18_oe
  wire :I0_dram_dq_pin_18_invalid
  wire :I0_dram_dq_pin_17_in
  wire :I0_dram_dq_pin_17_out
  wire :I0_dram_dq_pin_17_oe
  wire :I0_dram_dq_pin_17_invalid
  wire :I0_dram_dq_pin_16_in
  wire :I0_dram_dq_pin_16_out
  wire :I0_dram_dq_pin_16_oe
  wire :I0_dram_dq_pin_16_invalid
  wire :I0_dram_dq_pin_15_in
  wire :I0_dram_dq_pin_15_out
  wire :I0_dram_dq_pin_15_oe
  wire :I0_dram_dq_pin_15_invalid
  wire :I0_dram_dq_pin_14_in
  wire :I0_dram_dq_pin_14_out
  wire :I0_dram_dq_pin_14_oe
  wire :I0_dram_dq_pin_14_invalid
  wire :I0_dram_dq_pin_13_in
  wire :I0_dram_dq_pin_13_out
  wire :I0_dram_dq_pin_13_oe
  wire :I0_dram_dq_pin_13_invalid
  wire :I0_dram_dq_pin_12_in
  wire :I0_dram_dq_pin_12_out
  wire :I0_dram_dq_pin_12_oe
  wire :I0_dram_dq_pin_12_invalid
  wire :I0_dram_dq_pin_11_in
  wire :I0_dram_dq_pin_11_out
  wire :I0_dram_dq_pin_11_oe
  wire :I0_dram_dq_pin_11_invalid
  wire :I0_dram_dq_pin_10_in
  wire :I0_dram_dq_pin_10_out
  wire :I0_dram_dq_pin_10_oe
  wire :I0_dram_dq_pin_10_invalid
  wire :I0_dram_dq_pin_9_in
  wire :I0_dram_dq_pin_9_out
  wire :I0_dram_dq_pin_9_oe
  wire :I0_dram_dq_pin_9_invalid
  wire :I0_dram_dq_pin_8_in
  wire :I0_dram_dq_pin_8_out
  wire :I0_dram_dq_pin_8_oe
  wire :I0_dram_dq_pin_8_invalid
  wire :I0_dram_dq_pin_7_in
  wire :I0_dram_dq_pin_7_out
  wire :I0_dram_dq_pin_7_oe
  wire :I0_dram_dq_pin_7_invalid
  wire :I0_dram_dq_pin_6_in
  wire :I0_dram_dq_pin_6_out
  wire :I0_dram_dq_pin_6_oe
  wire :I0_dram_dq_pin_6_invalid
  wire :I0_dram_dq_pin_5_in
  wire :I0_dram_dq_pin_5_out
  wire :I0_dram_dq_pin_5_oe
  wire :I0_dram_dq_pin_5_invalid
  wire :I0_dram_dq_pin_4_in
  wire :I0_dram_dq_pin_4_out
  wire :I0_dram_dq_pin_4_oe
  wire :I0_dram_dq_pin_4_invalid
  wire :I0_dram_dq_pin_3_in
  wire :I0_dram_dq_pin_3_out
  wire :I0_dram_dq_pin_3_oe
  wire :I0_dram_dq_pin_3_invalid
  wire :I0_dram_dq_pin_2_in
  wire :I0_dram_dq_pin_2_out
  wire :I0_dram_dq_pin_2_oe
  wire :I0_dram_dq_pin_2_invalid
  wire :I0_dram_dq_pin_1_in
  wire :I0_dram_dq_pin_1_out
  wire :I0_dram_dq_pin_1_oe
  wire :I0_dram_dq_pin_1_invalid
  wire :I0_dram_dq_pin_0_in
  wire :I0_dram_dq_pin_0_out
  wire :I0_dram_dq_pin_0_oe
  wire :I0_dram_dq_pin_0_invalid
  wire :I0_dram_dqs_pin_3_in
  wire :I0_dram_dqs_pin_3_out
  wire :I0_dram_dqs_pin_3_oe
  wire :I0_dram_dqs_pin_3_invalid
  wire :I0_dram_dqs_pin_3_delay_src
  wire :I0_dram_dqs_pin_3_delayed
  wire :I0_dram_dqs_pin_2_in
  wire :I0_dram_dqs_pin_2_out
  wire :I0_dram_dqs_pin_2_oe
  wire :I0_dram_dqs_pin_2_invalid
  wire :I0_dram_dqs_pin_2_delay_src
  wire :I0_dram_dqs_pin_2_delayed
  wire :I0_dram_dqs_pin_1_in
  wire :I0_dram_dqs_pin_1_out
  wire :I0_dram_dqs_pin_1_oe
  wire :I0_dram_dqs_pin_1_invalid
  wire :I0_dram_dqs_pin_1_delay_src
  wire :I0_dram_dqs_pin_1_delayed
  wire :I0_dram_dqs_pin_0_in
  wire :I0_dram_dqs_pin_0_out
  wire :I0_dram_dqs_pin_0_oe
  wire :I0_dram_dqs_pin_0_invalid
  wire :I0_dram_dqs_pin_0_delay_src
  wire :I0_dram_dqs_pin_0_delayed
  wire :I0_dram_dqs_pin_21_in
  wire :I0_dram_dqs_pin_21_out
  wire :I0_dram_dqs_pin_21_oe
  wire :I0_dram_dqs_pin_21_invalid
  wire :I0_dram_dqs_pin_21_delay_src
  wire :I0_dram_dqs_pin_21_delayed
  wire :I0_dram_dqs_pin_20_in
  wire :I0_dram_dqs_pin_20_out
  wire :I0_dram_dqs_pin_20_oe
  wire :I0_dram_dqs_pin_20_invalid
  wire :I0_dram_dqs_pin_20_delay_src
  wire :I0_dram_dqs_pin_20_delayed
  wire :I0_dram_dqs_pin_19_in
  wire :I0_dram_dqs_pin_19_out
  wire :I0_dram_dqs_pin_19_oe
  wire :I0_dram_dqs_pin_19_invalid
  wire :I0_dram_dqs_pin_19_delay_src
  wire :I0_dram_dqs_pin_19_delayed
  wire :I0_dram_dqs_pin_18_in
  wire :I0_dram_dqs_pin_18_out
  wire :I0_dram_dqs_pin_18_oe
  wire :I0_dram_dqs_pin_18_invalid
  wire :I0_dram_dqs_pin_18_delay_src
  wire :I0_dram_dqs_pin_18_delayed
  wire :I0_dram_dqs_pin_17_in
  wire :I0_dram_dqs_pin_17_out
  wire :I0_dram_dqs_pin_17_oe
  wire :I0_dram_dqs_pin_17_invalid
  wire :I0_dram_dqs_pin_17_delay_src
  wire :I0_dram_dqs_pin_17_delayed
  wire :I0_dram_dqs_pin_30_in
  wire :I0_dram_dqs_pin_30_out
  wire :I0_dram_dqs_pin_30_oe
  wire :I0_dram_dqs_pin_30_invalid
  wire :I0_dram_dqs_pin_30_delay_src
  wire :I0_dram_dqs_pin_30_delayed
  wire :I0_dram_dqs_pin_29_in
  wire :I0_dram_dqs_pin_29_out
  wire :I0_dram_dqs_pin_29_oe
  wire :I0_dram_dqs_pin_29_invalid
  wire :I0_dram_dqs_pin_29_delay_src
  wire :I0_dram_dqs_pin_29_delayed
  wire :I0_dram_dqs_pin_28_in
  wire :I0_dram_dqs_pin_28_out
  wire :I0_dram_dqs_pin_28_oe
  wire :I0_dram_dqs_pin_28_invalid
  wire :I0_dram_dqs_pin_28_delay_src
  wire :I0_dram_dqs_pin_28_delayed
  wire :I0_dram_dqs_pin_27_in
  wire :I0_dram_dqs_pin_27_out
  wire :I0_dram_dqs_pin_27_oe
  wire :I0_dram_dqs_pin_27_invalid
  wire :I0_dram_dqs_pin_27_delay_src
  wire :I0_dram_dqs_pin_27_delayed
  wire :I0_cbu_i_l, width: 8
  wire :I0_dram_cb_in, width: 8
  wire :I0_dram_cb_out, width: 8
  wire :I0_dram_cb_oe, width: 8
  wire :I0_dram_cb_invalid, width: 8
  wire :I0_io_dram_data_in_pin_95
  wire :I0_io_dram_data_in_pin_94
  wire :I0_io_dram_data_in_pin_93
  wire :I0_io_dram_data_in_pin_92
  wire :I0_io_dram_data_in_pin_91
  wire :I0_io_dram_data_in_pin_90
  wire :I0_io_dram_data_in_pin_89
  wire :I0_io_dram_data_in_pin_88
  wire :I0_io_dram_data_in_pin_87
  wire :I0_io_dram_data_in_pin_86
  wire :I0_io_dram_data_in_pin_85
  wire :I0_io_dram_data_in_pin_84
  wire :I0_io_dram_data_in_pin_83
  wire :I0_io_dram_data_in_pin_82
  wire :I0_io_dram_data_in_pin_81
  wire :I0_io_dram_data_in_pin_80
  wire :I0_io_dram_data_in_pin_79
  wire :I0_io_dram_data_in_pin_78
  wire :I0_io_dram_data_in_pin_77
  wire :I0_io_dram_data_in_pin_76
  wire :I0_io_dram_data_in_pin_75
  wire :I0_io_dram_data_in_pin_74
  wire :I0_io_dram_data_in_pin_73
  wire :I0_io_dram_data_in_pin_72
  wire :I0_io_dram_data_in_pin_71
  wire :I0_io_dram_data_in_pin_70
  wire :I0_io_dram_data_in_pin_69
  wire :I0_io_dram_data_in_pin_68
  wire :I0_io_dram_data_in_pin_67
  wire :I0_io_dram_data_in_pin_66
  wire :I0_io_dram_data_in_pin_65
  wire :I0_io_dram_data_in_pin_64
  wire :I0_dram_io_data_out_pin_239
  wire :I0_dram_io_data_out_pin_238
  wire :I0_dram_io_data_out_pin_237
  wire :I0_dram_io_data_out_pin_236
  wire :I0_dram_io_data_out_pin_235
  wire :I0_dram_io_data_out_pin_234
  wire :I0_dram_io_data_out_pin_233
  wire :I0_dram_io_data_out_pin_232
  wire :I0_dram_io_data_out_pin_231
  wire :I0_dram_io_data_out_pin_230
  wire :I0_dram_io_data_out_pin_229
  wire :I0_dram_io_data_out_pin_228
  wire :I0_dram_io_data_out_pin_227
  wire :I0_dram_io_data_out_pin_226
  wire :I0_dram_io_data_out_pin_225
  wire :I0_dram_io_data_out_pin_224
  wire :I0_dram_io_data_out_pin_223
  wire :I0_dram_io_data_out_pin_222
  wire :I0_dram_io_data_out_pin_221
  wire :I0_dram_io_data_out_pin_220
  wire :I0_dram_io_data_out_pin_219
  wire :I0_dram_io_data_out_pin_218
  wire :I0_dram_io_data_out_pin_217
  wire :I0_dram_io_data_out_pin_216
  wire :I0_dram_io_data_out_pin_215
  wire :I0_dram_io_data_out_pin_214
  wire :I0_dram_io_data_out_pin_213
  wire :I0_dram_io_data_out_pin_212
  wire :I0_dram_io_data_out_pin_211
  wire :I0_dram_io_data_out_pin_210
  wire :I0_dram_io_data_out_pin_209
  wire :I0_dram_io_data_out_pin_208
  wire :I1_vrefcode_i_l, width: 8
  wire :I1_vrefcode_i_r, width: 8
  wire :I1_serial_in, width: 72
  wire :I1_afo, width: 72
  wire :I1_serial_out, width: 72
  wire :I1_afi, width: 72
  wire :I1_spare_ddr_data, width: 8
  wire :I1_spare_ddr_pin_in, width: 8
  wire :I1_spare_ddr_pin_out, width: 8
  wire :I1_spare_ddr_pin_oe, width: 8
  wire :I1_spare_ddr_pin_invalid, width: 8
  wire :I1_cbu_i_r, width: 8
  wire :I1_cbd_i_r, width: 8
  wire :I1_dram_io_ptr_clk_inv_i_l, width: 2
  wire :I1_dram_io_data_out_pin_63
  wire :I1_dram_io_data_out_pin_62
  wire :I1_dram_io_data_out_pin_61
  wire :I1_dram_io_data_out_pin_60
  wire :I1_dram_io_data_out_pin_59
  wire :I1_dram_io_data_out_pin_58
  wire :I1_dram_io_data_out_pin_57
  wire :I1_dram_io_data_out_pin_56
  wire :I1_dram_io_data_out_pin_55
  wire :I1_dram_io_data_out_pin_54
  wire :I1_dram_io_data_out_pin_53
  wire :I1_dram_io_data_out_pin_52
  wire :I1_dram_io_data_out_pin_51
  wire :I1_dram_io_data_out_pin_50
  wire :I1_dram_io_data_out_pin_49
  wire :I1_dram_io_data_out_pin_48
  wire :I1_dram_io_data_out_pin_47
  wire :I1_dram_io_data_out_pin_46
  wire :I1_dram_io_data_out_pin_45
  wire :I1_dram_io_data_out_pin_44
  wire :I1_dram_io_data_out_pin_43
  wire :I1_dram_io_data_out_pin_42
  wire :I1_dram_io_data_out_pin_41
  wire :I1_dram_io_data_out_pin_40
  wire :I1_dram_io_data_out_pin_39
  wire :I1_dram_io_data_out_pin_38
  wire :I1_dram_io_data_out_pin_37
  wire :I1_dram_io_data_out_pin_36
  wire :I1_dram_io_data_out_pin_35
  wire :I1_dram_io_data_out_pin_34
  wire :I1_dram_io_data_out_pin_33
  wire :I1_dram_io_data_out_pin_32
  wire :I1_io_dram_data_in_pin_255
  wire :I1_io_dram_data_in_pin_254
  wire :I1_io_dram_data_in_pin_253
  wire :I1_io_dram_data_in_pin_252
  wire :I1_io_dram_data_in_pin_251
  wire :I1_io_dram_data_in_pin_250
  wire :I1_io_dram_data_in_pin_249
  wire :I1_io_dram_data_in_pin_248
  wire :I1_io_dram_data_in_pin_247
  wire :I1_io_dram_data_in_pin_246
  wire :I1_io_dram_data_in_pin_245
  wire :I1_io_dram_data_in_pin_244
  wire :I1_io_dram_data_in_pin_243
  wire :I1_io_dram_data_in_pin_242
  wire :I1_io_dram_data_in_pin_241
  wire :I1_io_dram_data_in_pin_240
  wire :I1_io_dram_data_in_pin_239
  wire :I1_io_dram_data_in_pin_238
  wire :I1_io_dram_data_in_pin_237
  wire :I1_io_dram_data_in_pin_236
  wire :I1_io_dram_data_in_pin_235
  wire :I1_io_dram_data_in_pin_234
  wire :I1_io_dram_data_in_pin_233
  wire :I1_io_dram_data_in_pin_232
  wire :I1_io_dram_data_in_pin_231
  wire :I1_io_dram_data_in_pin_230
  wire :I1_io_dram_data_in_pin_229
  wire :I1_io_dram_data_in_pin_228
  wire :I1_io_dram_data_in_pin_227
  wire :I1_io_dram_data_in_pin_226
  wire :I1_io_dram_data_in_pin_225
  wire :I1_io_dram_data_in_pin_224
  wire :I1_dram_cs_l_out, width: 4
  wire :I1_dram_cs_l_oe, width: 4
  wire :I1_dram_cs_l_invalid, width: 4
  wire :I1_dram_dq_pin_127_in
  wire :I1_dram_dq_pin_127_out
  wire :I1_dram_dq_pin_127_oe
  wire :I1_dram_dq_pin_127_invalid
  wire :I1_dram_dq_pin_126_in
  wire :I1_dram_dq_pin_126_out
  wire :I1_dram_dq_pin_126_oe
  wire :I1_dram_dq_pin_126_invalid
  wire :I1_dram_dq_pin_125_in
  wire :I1_dram_dq_pin_125_out
  wire :I1_dram_dq_pin_125_oe
  wire :I1_dram_dq_pin_125_invalid
  wire :I1_dram_dq_pin_124_in
  wire :I1_dram_dq_pin_124_out
  wire :I1_dram_dq_pin_124_oe
  wire :I1_dram_dq_pin_124_invalid
  wire :I1_dram_dq_pin_123_in
  wire :I1_dram_dq_pin_123_out
  wire :I1_dram_dq_pin_123_oe
  wire :I1_dram_dq_pin_123_invalid
  wire :I1_dram_dq_pin_122_in
  wire :I1_dram_dq_pin_122_out
  wire :I1_dram_dq_pin_122_oe
  wire :I1_dram_dq_pin_122_invalid
  wire :I1_dram_dq_pin_121_in
  wire :I1_dram_dq_pin_121_out
  wire :I1_dram_dq_pin_121_oe
  wire :I1_dram_dq_pin_121_invalid
  wire :I1_dram_dq_pin_120_in
  wire :I1_dram_dq_pin_120_out
  wire :I1_dram_dq_pin_120_oe
  wire :I1_dram_dq_pin_120_invalid
  wire :I1_dram_dq_pin_119_in
  wire :I1_dram_dq_pin_119_out
  wire :I1_dram_dq_pin_119_oe
  wire :I1_dram_dq_pin_119_invalid
  wire :I1_dram_dq_pin_118_in
  wire :I1_dram_dq_pin_118_out
  wire :I1_dram_dq_pin_118_oe
  wire :I1_dram_dq_pin_118_invalid
  wire :I1_dram_dq_pin_117_in
  wire :I1_dram_dq_pin_117_out
  wire :I1_dram_dq_pin_117_oe
  wire :I1_dram_dq_pin_117_invalid
  wire :I1_dram_dq_pin_116_in
  wire :I1_dram_dq_pin_116_out
  wire :I1_dram_dq_pin_116_oe
  wire :I1_dram_dq_pin_116_invalid
  wire :I1_dram_dq_pin_115_in
  wire :I1_dram_dq_pin_115_out
  wire :I1_dram_dq_pin_115_oe
  wire :I1_dram_dq_pin_115_invalid
  wire :I1_dram_dq_pin_114_in
  wire :I1_dram_dq_pin_114_out
  wire :I1_dram_dq_pin_114_oe
  wire :I1_dram_dq_pin_114_invalid
  wire :I1_dram_dq_pin_113_in
  wire :I1_dram_dq_pin_113_out
  wire :I1_dram_dq_pin_113_oe
  wire :I1_dram_dq_pin_113_invalid
  wire :I1_dram_dq_pin_112_in
  wire :I1_dram_dq_pin_112_out
  wire :I1_dram_dq_pin_112_oe
  wire :I1_dram_dq_pin_112_invalid
  wire :I1_dram_dq_pin_111_in
  wire :I1_dram_dq_pin_111_out
  wire :I1_dram_dq_pin_111_oe
  wire :I1_dram_dq_pin_111_invalid
  wire :I1_dram_dq_pin_110_in
  wire :I1_dram_dq_pin_110_out
  wire :I1_dram_dq_pin_110_oe
  wire :I1_dram_dq_pin_110_invalid
  wire :I1_dram_dq_pin_109_in
  wire :I1_dram_dq_pin_109_out
  wire :I1_dram_dq_pin_109_oe
  wire :I1_dram_dq_pin_109_invalid
  wire :I1_dram_dq_pin_108_in
  wire :I1_dram_dq_pin_108_out
  wire :I1_dram_dq_pin_108_oe
  wire :I1_dram_dq_pin_108_invalid
  wire :I1_dram_dq_pin_107_in
  wire :I1_dram_dq_pin_107_out
  wire :I1_dram_dq_pin_107_oe
  wire :I1_dram_dq_pin_107_invalid
  wire :I1_dram_dq_pin_106_in
  wire :I1_dram_dq_pin_106_out
  wire :I1_dram_dq_pin_106_oe
  wire :I1_dram_dq_pin_106_invalid
  wire :I1_dram_dq_pin_105_in
  wire :I1_dram_dq_pin_105_out
  wire :I1_dram_dq_pin_105_oe
  wire :I1_dram_dq_pin_105_invalid
  wire :I1_dram_dq_pin_104_in
  wire :I1_dram_dq_pin_104_out
  wire :I1_dram_dq_pin_104_oe
  wire :I1_dram_dq_pin_104_invalid
  wire :I1_dram_dq_pin_103_in
  wire :I1_dram_dq_pin_103_out
  wire :I1_dram_dq_pin_103_oe
  wire :I1_dram_dq_pin_103_invalid
  wire :I1_dram_dq_pin_102_in
  wire :I1_dram_dq_pin_102_out
  wire :I1_dram_dq_pin_102_oe
  wire :I1_dram_dq_pin_102_invalid
  wire :I1_dram_dq_pin_101_in
  wire :I1_dram_dq_pin_101_out
  wire :I1_dram_dq_pin_101_oe
  wire :I1_dram_dq_pin_101_invalid
  wire :I1_dram_dq_pin_100_in
  wire :I1_dram_dq_pin_100_out
  wire :I1_dram_dq_pin_100_oe
  wire :I1_dram_dq_pin_100_invalid
  wire :I1_dram_dq_pin_99_in
  wire :I1_dram_dq_pin_99_out
  wire :I1_dram_dq_pin_99_oe
  wire :I1_dram_dq_pin_99_invalid
  wire :I1_dram_dq_pin_98_in
  wire :I1_dram_dq_pin_98_out
  wire :I1_dram_dq_pin_98_oe
  wire :I1_dram_dq_pin_98_invalid
  wire :I1_dram_dq_pin_97_in
  wire :I1_dram_dq_pin_97_out
  wire :I1_dram_dq_pin_97_oe
  wire :I1_dram_dq_pin_97_invalid
  wire :I1_dram_dq_pin_96_in
  wire :I1_dram_dq_pin_96_out
  wire :I1_dram_dq_pin_96_oe
  wire :I1_dram_dq_pin_96_invalid
  wire :I1_dram_io_data_out_pin_287
  wire :I1_dram_io_data_out_pin_286
  wire :I1_dram_io_data_out_pin_285
  wire :I1_dram_io_data_out_pin_284
  wire :I1_dram_io_data_out_pin_283
  wire :I1_dram_io_data_out_pin_282
  wire :I1_dram_io_data_out_pin_281
  wire :I1_dram_io_data_out_pin_280
  wire :I1_dram_io_data_out_pin_143
  wire :I1_dram_io_data_out_pin_142
  wire :I1_dram_io_data_out_pin_141
  wire :I1_dram_io_data_out_pin_140
  wire :I1_dram_io_data_out_pin_139
  wire :I1_dram_io_data_out_pin_138
  wire :I1_dram_io_data_out_pin_137
  wire :I1_dram_io_data_out_pin_136
  wire :I1_io_dram_ecc_in_pin_31
  wire :I1_io_dram_ecc_in_pin_30
  wire :I1_io_dram_ecc_in_pin_29
  wire :I1_io_dram_ecc_in_pin_28
  wire :I1_io_dram_ecc_in_pin_27
  wire :I1_io_dram_ecc_in_pin_26
  wire :I1_io_dram_ecc_in_pin_25
  wire :I1_io_dram_ecc_in_pin_24
  wire :I1_io_dram_ecc_in_pin_15
  wire :I1_io_dram_ecc_in_pin_14
  wire :I1_io_dram_ecc_in_pin_13
  wire :I1_io_dram_ecc_in_pin_12
  wire :I1_io_dram_ecc_in_pin_11
  wire :I1_io_dram_ecc_in_pin_10
  wire :I1_io_dram_ecc_in_pin_9
  wire :I1_io_dram_ecc_in_pin_8
  wire :I1_dram_cb_in, width: 8
  wire :I1_dram_cb_out, width: 8
  wire :I1_dram_cb_oe, width: 8
  wire :I1_dram_cb_invalid, width: 8
  wire :I1_dram_io_data_out_pin_127
  wire :I1_dram_io_data_out_pin_126
  wire :I1_dram_io_data_out_pin_125
  wire :I1_dram_io_data_out_pin_124
  wire :I1_dram_io_data_out_pin_123
  wire :I1_dram_io_data_out_pin_122
  wire :I1_dram_io_data_out_pin_121
  wire :I1_dram_io_data_out_pin_120
  wire :I1_dram_io_data_out_pin_119
  wire :I1_dram_io_data_out_pin_118
  wire :I1_dram_io_data_out_pin_117
  wire :I1_dram_io_data_out_pin_116
  wire :I1_dram_io_data_out_pin_115
  wire :I1_dram_io_data_out_pin_114
  wire :I1_dram_io_data_out_pin_113
  wire :I1_dram_io_data_out_pin_112
  wire :I1_dram_io_data_out_pin_111
  wire :I1_dram_io_data_out_pin_110
  wire :I1_dram_io_data_out_pin_109
  wire :I1_dram_io_data_out_pin_108
  wire :I1_dram_io_data_out_pin_107
  wire :I1_dram_io_data_out_pin_106
  wire :I1_dram_io_data_out_pin_105
  wire :I1_dram_io_data_out_pin_104
  wire :I1_dram_io_data_out_pin_103
  wire :I1_dram_io_data_out_pin_102
  wire :I1_dram_io_data_out_pin_101
  wire :I1_dram_io_data_out_pin_100
  wire :I1_dram_io_data_out_pin_99
  wire :I1_dram_io_data_out_pin_98
  wire :I1_dram_io_data_out_pin_97
  wire :I1_dram_io_data_out_pin_96
  wire :I1_io_dram_data_in_pin_191
  wire :I1_io_dram_data_in_pin_190
  wire :I1_io_dram_data_in_pin_189
  wire :I1_io_dram_data_in_pin_188
  wire :I1_io_dram_data_in_pin_187
  wire :I1_io_dram_data_in_pin_186
  wire :I1_io_dram_data_in_pin_185
  wire :I1_io_dram_data_in_pin_184
  wire :I1_io_dram_data_in_pin_183
  wire :I1_io_dram_data_in_pin_182
  wire :I1_io_dram_data_in_pin_181
  wire :I1_io_dram_data_in_pin_180
  wire :I1_io_dram_data_in_pin_179
  wire :I1_io_dram_data_in_pin_178
  wire :I1_io_dram_data_in_pin_177
  wire :I1_io_dram_data_in_pin_176
  wire :I1_io_dram_data_in_pin_175
  wire :I1_io_dram_data_in_pin_174
  wire :I1_io_dram_data_in_pin_173
  wire :I1_io_dram_data_in_pin_172
  wire :I1_io_dram_data_in_pin_171
  wire :I1_io_dram_data_in_pin_170
  wire :I1_io_dram_data_in_pin_169
  wire :I1_io_dram_data_in_pin_168
  wire :I1_io_dram_data_in_pin_167
  wire :I1_io_dram_data_in_pin_166
  wire :I1_io_dram_data_in_pin_165
  wire :I1_io_dram_data_in_pin_164
  wire :I1_io_dram_data_in_pin_163
  wire :I1_io_dram_data_in_pin_162
  wire :I1_io_dram_data_in_pin_161
  wire :I1_io_dram_data_in_pin_160
  wire :I1_io_dram_data_in_pin_127
  wire :I1_io_dram_data_in_pin_126
  wire :I1_io_dram_data_in_pin_125
  wire :I1_io_dram_data_in_pin_124
  wire :I1_io_dram_data_in_pin_123
  wire :I1_io_dram_data_in_pin_122
  wire :I1_io_dram_data_in_pin_121
  wire :I1_io_dram_data_in_pin_120
  wire :I1_io_dram_data_in_pin_119
  wire :I1_io_dram_data_in_pin_118
  wire :I1_io_dram_data_in_pin_117
  wire :I1_io_dram_data_in_pin_116
  wire :I1_io_dram_data_in_pin_115
  wire :I1_io_dram_data_in_pin_114
  wire :I1_io_dram_data_in_pin_113
  wire :I1_io_dram_data_in_pin_112
  wire :I1_io_dram_data_in_pin_111
  wire :I1_io_dram_data_in_pin_110
  wire :I1_io_dram_data_in_pin_109
  wire :I1_io_dram_data_in_pin_108
  wire :I1_io_dram_data_in_pin_107
  wire :I1_io_dram_data_in_pin_106
  wire :I1_io_dram_data_in_pin_105
  wire :I1_io_dram_data_in_pin_104
  wire :I1_io_dram_data_in_pin_103
  wire :I1_io_dram_data_in_pin_102
  wire :I1_io_dram_data_in_pin_101
  wire :I1_io_dram_data_in_pin_100
  wire :I1_io_dram_data_in_pin_99
  wire :I1_io_dram_data_in_pin_98
  wire :I1_io_dram_data_in_pin_97
  wire :I1_io_dram_data_in_pin_96
  wire :I1_dram_io_data_out_pin_271
  wire :I1_dram_io_data_out_pin_270
  wire :I1_dram_io_data_out_pin_269
  wire :I1_dram_io_data_out_pin_268
  wire :I1_dram_io_data_out_pin_267
  wire :I1_dram_io_data_out_pin_266
  wire :I1_dram_io_data_out_pin_265
  wire :I1_dram_io_data_out_pin_264
  wire :I1_dram_io_data_out_pin_263
  wire :I1_dram_io_data_out_pin_262
  wire :I1_dram_io_data_out_pin_261
  wire :I1_dram_io_data_out_pin_260
  wire :I1_dram_io_data_out_pin_259
  wire :I1_dram_io_data_out_pin_258
  wire :I1_dram_io_data_out_pin_257
  wire :I1_dram_io_data_out_pin_256
  wire :I1_dram_io_data_out_pin_255
  wire :I1_dram_io_data_out_pin_254
  wire :I1_dram_io_data_out_pin_253
  wire :I1_dram_io_data_out_pin_252
  wire :I1_dram_io_data_out_pin_251
  wire :I1_dram_io_data_out_pin_250
  wire :I1_dram_io_data_out_pin_249
  wire :I1_dram_io_data_out_pin_248
  wire :I1_dram_io_data_out_pin_247
  wire :I1_dram_io_data_out_pin_246
  wire :I1_dram_io_data_out_pin_245
  wire :I1_dram_io_data_out_pin_244
  wire :I1_dram_io_data_out_pin_243
  wire :I1_dram_io_data_out_pin_242
  wire :I1_dram_io_data_out_pin_241
  wire :I1_dram_io_data_out_pin_240
  wire :I1_dram_dqs_pin_7_in
  wire :I1_dram_dqs_pin_7_out
  wire :I1_dram_dqs_pin_7_oe
  wire :I1_dram_dqs_pin_7_invalid
  wire :I1_dram_dqs_pin_7_delay_src
  wire :I1_dram_dqs_pin_7_delayed
  wire :I1_dram_dqs_pin_6_in
  wire :I1_dram_dqs_pin_6_out
  wire :I1_dram_dqs_pin_6_oe
  wire :I1_dram_dqs_pin_6_invalid
  wire :I1_dram_dqs_pin_6_delay_src
  wire :I1_dram_dqs_pin_6_delayed
  wire :I1_dram_dqs_pin_5_in
  wire :I1_dram_dqs_pin_5_out
  wire :I1_dram_dqs_pin_5_oe
  wire :I1_dram_dqs_pin_5_invalid
  wire :I1_dram_dqs_pin_5_delay_src
  wire :I1_dram_dqs_pin_5_delayed
  wire :I1_dram_dqs_pin_4_in
  wire :I1_dram_dqs_pin_4_out
  wire :I1_dram_dqs_pin_4_oe
  wire :I1_dram_dqs_pin_4_invalid
  wire :I1_dram_dqs_pin_4_delay_src
  wire :I1_dram_dqs_pin_4_delayed
  wire :I1_dram_io_bank, width: 2
  wire :I1_dram_addr_in
  wire :I1_dram_addr_out
  wire :I1_dram_addr_oe
  wire :I1_dram_addr_invalid
  wire :I1_dram_io_ptr_clk_inv_i_r, width: 2
  wire :I1_dram_ba_in, width: 2
  wire :I1_dram_ba_out, width: 2
  wire :I1_dram_ba_oe, width: 2
  wire :I1_dram_ba_invalid, width: 2
  wire :I1_dram_dq_pin_63_in
  wire :I1_dram_dq_pin_63_out
  wire :I1_dram_dq_pin_63_oe
  wire :I1_dram_dq_pin_63_invalid
  wire :I1_dram_dq_pin_62_in
  wire :I1_dram_dq_pin_62_out
  wire :I1_dram_dq_pin_62_oe
  wire :I1_dram_dq_pin_62_invalid
  wire :I1_dram_dq_pin_61_in
  wire :I1_dram_dq_pin_61_out
  wire :I1_dram_dq_pin_61_oe
  wire :I1_dram_dq_pin_61_invalid
  wire :I1_dram_dq_pin_60_in
  wire :I1_dram_dq_pin_60_out
  wire :I1_dram_dq_pin_60_oe
  wire :I1_dram_dq_pin_60_invalid
  wire :I1_dram_dq_pin_59_in
  wire :I1_dram_dq_pin_59_out
  wire :I1_dram_dq_pin_59_oe
  wire :I1_dram_dq_pin_59_invalid
  wire :I1_dram_dq_pin_58_in
  wire :I1_dram_dq_pin_58_out
  wire :I1_dram_dq_pin_58_oe
  wire :I1_dram_dq_pin_58_invalid
  wire :I1_dram_dq_pin_57_in
  wire :I1_dram_dq_pin_57_out
  wire :I1_dram_dq_pin_57_oe
  wire :I1_dram_dq_pin_57_invalid
  wire :I1_dram_dq_pin_56_in
  wire :I1_dram_dq_pin_56_out
  wire :I1_dram_dq_pin_56_oe
  wire :I1_dram_dq_pin_56_invalid
  wire :I1_dram_dq_pin_55_in
  wire :I1_dram_dq_pin_55_out
  wire :I1_dram_dq_pin_55_oe
  wire :I1_dram_dq_pin_55_invalid
  wire :I1_dram_dq_pin_54_in
  wire :I1_dram_dq_pin_54_out
  wire :I1_dram_dq_pin_54_oe
  wire :I1_dram_dq_pin_54_invalid
  wire :I1_dram_dq_pin_53_in
  wire :I1_dram_dq_pin_53_out
  wire :I1_dram_dq_pin_53_oe
  wire :I1_dram_dq_pin_53_invalid
  wire :I1_dram_dq_pin_52_in
  wire :I1_dram_dq_pin_52_out
  wire :I1_dram_dq_pin_52_oe
  wire :I1_dram_dq_pin_52_invalid
  wire :I1_dram_dq_pin_51_in
  wire :I1_dram_dq_pin_51_out
  wire :I1_dram_dq_pin_51_oe
  wire :I1_dram_dq_pin_51_invalid
  wire :I1_dram_dq_pin_50_in
  wire :I1_dram_dq_pin_50_out
  wire :I1_dram_dq_pin_50_oe
  wire :I1_dram_dq_pin_50_invalid
  wire :I1_dram_dq_pin_49_in
  wire :I1_dram_dq_pin_49_out
  wire :I1_dram_dq_pin_49_oe
  wire :I1_dram_dq_pin_49_invalid
  wire :I1_dram_dq_pin_48_in
  wire :I1_dram_dq_pin_48_out
  wire :I1_dram_dq_pin_48_oe
  wire :I1_dram_dq_pin_48_invalid
  wire :I1_dram_dq_pin_47_in
  wire :I1_dram_dq_pin_47_out
  wire :I1_dram_dq_pin_47_oe
  wire :I1_dram_dq_pin_47_invalid
  wire :I1_dram_dq_pin_46_in
  wire :I1_dram_dq_pin_46_out
  wire :I1_dram_dq_pin_46_oe
  wire :I1_dram_dq_pin_46_invalid
  wire :I1_dram_dq_pin_45_in
  wire :I1_dram_dq_pin_45_out
  wire :I1_dram_dq_pin_45_oe
  wire :I1_dram_dq_pin_45_invalid
  wire :I1_dram_dq_pin_44_in
  wire :I1_dram_dq_pin_44_out
  wire :I1_dram_dq_pin_44_oe
  wire :I1_dram_dq_pin_44_invalid
  wire :I1_dram_dq_pin_43_in
  wire :I1_dram_dq_pin_43_out
  wire :I1_dram_dq_pin_43_oe
  wire :I1_dram_dq_pin_43_invalid
  wire :I1_dram_dq_pin_42_in
  wire :I1_dram_dq_pin_42_out
  wire :I1_dram_dq_pin_42_oe
  wire :I1_dram_dq_pin_42_invalid
  wire :I1_dram_dq_pin_41_in
  wire :I1_dram_dq_pin_41_out
  wire :I1_dram_dq_pin_41_oe
  wire :I1_dram_dq_pin_41_invalid
  wire :I1_dram_dq_pin_40_in
  wire :I1_dram_dq_pin_40_out
  wire :I1_dram_dq_pin_40_oe
  wire :I1_dram_dq_pin_40_invalid
  wire :I1_dram_dq_pin_39_in
  wire :I1_dram_dq_pin_39_out
  wire :I1_dram_dq_pin_39_oe
  wire :I1_dram_dq_pin_39_invalid
  wire :I1_dram_dq_pin_38_in
  wire :I1_dram_dq_pin_38_out
  wire :I1_dram_dq_pin_38_oe
  wire :I1_dram_dq_pin_38_invalid
  wire :I1_dram_dq_pin_37_in
  wire :I1_dram_dq_pin_37_out
  wire :I1_dram_dq_pin_37_oe
  wire :I1_dram_dq_pin_37_invalid
  wire :I1_dram_dq_pin_36_in
  wire :I1_dram_dq_pin_36_out
  wire :I1_dram_dq_pin_36_oe
  wire :I1_dram_dq_pin_36_invalid
  wire :I1_dram_dq_pin_35_in
  wire :I1_dram_dq_pin_35_out
  wire :I1_dram_dq_pin_35_oe
  wire :I1_dram_dq_pin_35_invalid
  wire :I1_dram_dq_pin_34_in
  wire :I1_dram_dq_pin_34_out
  wire :I1_dram_dq_pin_34_oe
  wire :I1_dram_dq_pin_34_invalid
  wire :I1_dram_dq_pin_33_in
  wire :I1_dram_dq_pin_33_out
  wire :I1_dram_dq_pin_33_oe
  wire :I1_dram_dq_pin_33_invalid
  wire :I1_dram_dq_pin_32_in
  wire :I1_dram_dq_pin_32_out
  wire :I1_dram_dq_pin_32_oe
  wire :I1_dram_dq_pin_32_invalid
  wire :I1_dram_dqs_pin_35_in
  wire :I1_dram_dqs_pin_35_out
  wire :I1_dram_dqs_pin_35_oe
  wire :I1_dram_dqs_pin_35_invalid
  wire :I1_dram_dqs_pin_35_delay_src
  wire :I1_dram_dqs_pin_35_delayed
  wire :I1_dram_dqs_pin_34_in
  wire :I1_dram_dqs_pin_34_out
  wire :I1_dram_dqs_pin_34_oe
  wire :I1_dram_dqs_pin_34_invalid
  wire :I1_dram_dqs_pin_34_delay_src
  wire :I1_dram_dqs_pin_34_delayed
  wire :I1_dram_dqs_pin_33_in
  wire :I1_dram_dqs_pin_33_out
  wire :I1_dram_dqs_pin_33_oe
  wire :I1_dram_dqs_pin_33_invalid
  wire :I1_dram_dqs_pin_33_delay_src
  wire :I1_dram_dqs_pin_33_delayed
  wire :I1_dram_dqs_pin_32_in
  wire :I1_dram_dqs_pin_32_out
  wire :I1_dram_dqs_pin_32_oe
  wire :I1_dram_dqs_pin_32_invalid
  wire :I1_dram_dqs_pin_32_delay_src
  wire :I1_dram_dqs_pin_32_delayed
  wire :I1_dram_dqs_pin_31_in
  wire :I1_dram_dqs_pin_31_out
  wire :I1_dram_dqs_pin_31_oe
  wire :I1_dram_dqs_pin_31_invalid
  wire :I1_dram_dqs_pin_31_delay_src
  wire :I1_dram_dqs_pin_31_delayed
  wire :I1_dram_io_addr
  wire :I1_dram_dqs_pin_16_in
  wire :I1_dram_dqs_pin_16_out
  wire :I1_dram_dqs_pin_16_oe
  wire :I1_dram_dqs_pin_16_invalid
  wire :I1_dram_dqs_pin_16_delay_src
  wire :I1_dram_dqs_pin_16_delayed
  wire :I1_dram_dqs_pin_15_in
  wire :I1_dram_dqs_pin_15_out
  wire :I1_dram_dqs_pin_15_oe
  wire :I1_dram_dqs_pin_15_invalid
  wire :I1_dram_dqs_pin_15_delay_src
  wire :I1_dram_dqs_pin_15_delayed
  wire :I1_dram_dqs_pin_14_in
  wire :I1_dram_dqs_pin_14_out
  wire :I1_dram_dqs_pin_14_oe
  wire :I1_dram_dqs_pin_14_invalid
  wire :I1_dram_dqs_pin_14_delay_src
  wire :I1_dram_dqs_pin_14_delayed
  wire :I1_dram_dqs_pin_13_in
  wire :I1_dram_dqs_pin_13_out
  wire :I1_dram_dqs_pin_13_oe
  wire :I1_dram_dqs_pin_13_invalid
  wire :I1_dram_dqs_pin_13_delay_src
  wire :I1_dram_dqs_pin_13_delayed
  wire :I1_dram_dqs_pin_26_in
  wire :I1_dram_dqs_pin_26_out
  wire :I1_dram_dqs_pin_26_oe
  wire :I1_dram_dqs_pin_26_invalid
  wire :I1_dram_dqs_pin_26_delay_src
  wire :I1_dram_dqs_pin_26_delayed
  wire :I1_dram_dqs_pin_25_in
  wire :I1_dram_dqs_pin_25_out
  wire :I1_dram_dqs_pin_25_oe
  wire :I1_dram_dqs_pin_25_invalid
  wire :I1_dram_dqs_pin_25_delay_src
  wire :I1_dram_dqs_pin_25_delayed
  wire :I1_dram_dqs_pin_24_in
  wire :I1_dram_dqs_pin_24_out
  wire :I1_dram_dqs_pin_24_oe
  wire :I1_dram_dqs_pin_24_invalid
  wire :I1_dram_dqs_pin_24_delay_src
  wire :I1_dram_dqs_pin_24_delayed
  wire :I1_dram_dqs_pin_23_in
  wire :I1_dram_dqs_pin_23_out
  wire :I1_dram_dqs_pin_23_oe
  wire :I1_dram_dqs_pin_23_invalid
  wire :I1_dram_dqs_pin_23_delay_src
  wire :I1_dram_dqs_pin_23_delayed
  wire :I1_dram_dqs_pin_22_in
  wire :I1_dram_dqs_pin_22_out
  wire :I1_dram_dqs_pin_22_oe
  wire :I1_dram_dqs_pin_22_invalid
  wire :I1_dram_dqs_pin_22_delay_src
  wire :I1_dram_dqs_pin_22_delayed
  wire :I1_io_dram_data_in_pin_63
  wire :I1_io_dram_data_in_pin_62
  wire :I1_io_dram_data_in_pin_61
  wire :I1_io_dram_data_in_pin_60
  wire :I1_io_dram_data_in_pin_59
  wire :I1_io_dram_data_in_pin_58
  wire :I1_io_dram_data_in_pin_57
  wire :I1_io_dram_data_in_pin_56
  wire :I1_io_dram_data_in_pin_55
  wire :I1_io_dram_data_in_pin_54
  wire :I1_io_dram_data_in_pin_53
  wire :I1_io_dram_data_in_pin_52
  wire :I1_io_dram_data_in_pin_51
  wire :I1_io_dram_data_in_pin_50
  wire :I1_io_dram_data_in_pin_49
  wire :I1_io_dram_data_in_pin_48
  wire :I1_io_dram_data_in_pin_47
  wire :I1_io_dram_data_in_pin_46
  wire :I1_io_dram_data_in_pin_45
  wire :I1_io_dram_data_in_pin_44
  wire :I1_io_dram_data_in_pin_43
  wire :I1_io_dram_data_in_pin_42
  wire :I1_io_dram_data_in_pin_41
  wire :I1_io_dram_data_in_pin_40
  wire :I1_io_dram_data_in_pin_39
  wire :I1_io_dram_data_in_pin_38
  wire :I1_io_dram_data_in_pin_37
  wire :I1_io_dram_data_in_pin_36
  wire :I1_io_dram_data_in_pin_35
  wire :I1_io_dram_data_in_pin_34
  wire :I1_io_dram_data_in_pin_33
  wire :I1_io_dram_data_in_pin_32
  wire :I1_dram_io_data_out_pin_207
  wire :I1_dram_io_data_out_pin_206
  wire :I1_dram_io_data_out_pin_205
  wire :I1_dram_io_data_out_pin_204
  wire :I1_dram_io_data_out_pin_203
  wire :I1_dram_io_data_out_pin_202
  wire :I1_dram_io_data_out_pin_201
  wire :I1_dram_io_data_out_pin_200
  wire :I1_dram_io_data_out_pin_199
  wire :I1_dram_io_data_out_pin_198
  wire :I1_dram_io_data_out_pin_197
  wire :I1_dram_io_data_out_pin_196
  wire :I1_dram_io_data_out_pin_195
  wire :I1_dram_io_data_out_pin_194
  wire :I1_dram_io_data_out_pin_193
  wire :I1_dram_io_data_out_pin_192
  wire :I1_dram_io_data_out_pin_191
  wire :I1_dram_io_data_out_pin_190
  wire :I1_dram_io_data_out_pin_189
  wire :I1_dram_io_data_out_pin_188
  wire :I1_dram_io_data_out_pin_187
  wire :I1_dram_io_data_out_pin_186
  wire :I1_dram_io_data_out_pin_185
  wire :I1_dram_io_data_out_pin_184
  wire :I1_dram_io_data_out_pin_183
  wire :I1_dram_io_data_out_pin_182
  wire :I1_dram_io_data_out_pin_181
  wire :I1_dram_io_data_out_pin_180
  wire :I1_dram_io_data_out_pin_179
  wire :I1_dram_io_data_out_pin_178
  wire :I1_dram_io_data_out_pin_177
  wire :I1_dram_io_data_out_pin_176
  wire :I9_pad_pos_cnt, width: 2
  wire :I9_pad_neg_cnt, width: 2
  wire :I176_cbu_out, width: 8
  wire :I176_cbd_out, width: 8
  wire :I177_a
  wire :I177_vrefcode, width: 8
  wire :I177_c
  wire :I177_b
  wire :net0186_0_0
  wire :net0186_1_1
  wire :net0186_2_2
  wire :net0186_3_3
  wire :net0186_4_4
  wire :net0186_5_5
  wire :net0186_6_6
  wire :net0186_7_7
  wire :net0187_0_0
  wire :net0187_1_1
  wire :net0187_2_2
  wire :net0187_3_3
  wire :net0187_4_4
  wire :net0187_5_5
  wire :net0187_6_6
  wire :net0187_7_7
  wire :net0412_0_0
  wire :net0412_1_1
  wire :net0412_2_2
  wire :net0412_3_3
  wire :net0412_4_4
  wire :net0412_5_5
  wire :net0412_6_6
  wire :net0412_7_7
  wire :net0413_0_0
  wire :net0413_1_1
  wire :net0413_2_2
  wire :net0413_3_3
  wire :net0413_4_4
  wire :net0413_5_5
  wire :net0413_6_6
  wire :net0413_7_7
  wire :net0182_0_0
  wire :net0182_1_1
  wire :net0182_2_2
  wire :net0182_3_3
  wire :net0182_4_4
  wire :net0182_5_5
  wire :net0182_6_6
  wire :net0182_7_7

  instance :I0, BwIoDdrSigTopB
  port [:I0, :se_o_l] => :se_out
  port [:I0, :dram_io_drive_enable_o_l] => :net0316
  port :I0_vrefcode_i_l => [:I0, :vrefcode_i_l]
  port :I0_vrefcode_i_r => [:I0, :vrefcode_i_r]
  port :I0_afo => [:I0, :afo]
  port [:I0, :mode_ctrl_out] => :net0306
  port [:I0, :update_dr_out] => :net0305
  port [:I0, :shift_dr_out] => :net0304
  port [:I0, :clock_dr_out] => :net0303
  port [:I0, :hiz_n_out] => :net0302
  port [:I0, :bypass_enable_out] => :net0301
  port [:I0, :ps_select_out] => :net0300
  port :I0_serial_in => [:I0, :serial_in]
  port [:I0, :serial_out] => :I0_serial_out
  port [:I0, :afi] => :I0_afi
  port :test_mode => [:I0, :test_mode_i_r]
  port [:I0, :cbu_o_l] => :I0_cbu_o_l
  port [:I0, :cbd_o_l] => :I0_cbd_o_l
  port :strobe => [:I0, :strobe_i_r]
  port :lpf_code => [:I0, :lpf_code_i_r]
  port :testmode_l => [:I0, :testmode_l_i_l]
  port :burst_length_four => [:I0, :burst_length_four_i_r]
  port :I0_dram_io_ptr_clk_inv_i_r => [:I0, :dram_io_ptr_clk_inv_i_r]
  port :dram_io_pad_enable => [:I0, :dram_io_pad_enable_i_r]
  port :dram_io_drive_enable => [:I0, :dram_io_drive_enable_i_r]
  port :rst_l => [:I0, :rst_l_i_r]
  port :dram_arst_l => [:I0, :arst_l_i_r]
  port :pad_pos_cnt => [:I0, :pad_pos_cnt_i_r]
  port :pad_neg_cnt => [:I0, :pad_neg_cnt_i_r]
  port :dram_io_channel_disabled => [:I0, :dram_io_channel_disabled_i_r]
  port :dram_io_drive_data => [:I0, :dram_io_drive_data_i_r]
  port :I0_cbu_i_r => [:I0, :cbu_i_r]
  port :I0_cbd_i_r => [:I0, :cbd_i_r]
  port [:I0, :cbu_o_r] => :I0_cbu_o_r
  port :se => [:I0, :se_i_r]
  port :net0191 => [:I0, :mode_ctrl_i_r]
  port :net0193 => [:I0, :shift_dr_i_r]
  port :net0194 => [:I0, :clock_dr_i_r]
  port :net0195 => [:I0, :hiz_n_i_r]
  port :net0192 => [:I0, :update_dr_i_r]
  port [:I0, :cbd_o_r] => :I0_cbd_o_r
  port :I0_spare_ddr_data => [:I0, :spare_ddr_data]
  port :vdd_h => [:I0, :vdd_h]
  port :strobe => [:I0, :strobe_i_l]
  port :net0203 => [:I0, :bypass_enable_i_l]
  port :net0197 => [:I0, :ps_select_i_r]
  port :net0204 => [:I0, :ps_select_i_l]
  port :test_mode => [:I0, :test_mode_i_l]
  port :testmode_l => [:I0, :testmode_l_i_r]
  port :lpf_code => [:I0, :lpf_code_i_l]
  port :dram_io_pad_enable => [:I0, :dram_io_pad_enable_i_l]
  port :I0_dram_io_ptr_clk_inv_i_l => [:I0, :dram_io_ptr_clk_inv_i_l]
  port :burst_length_four => [:I0, :burst_length_four_i_l]
  port :I0_dram_io_data_out_pin_95 => [:I0, :dram_io_data_out_pin_95]
  port :I0_dram_io_data_out_pin_94 => [:I0, :dram_io_data_out_pin_94]
  port :I0_dram_io_data_out_pin_93 => [:I0, :dram_io_data_out_pin_93]
  port :I0_dram_io_data_out_pin_92 => [:I0, :dram_io_data_out_pin_92]
  port :I0_dram_io_data_out_pin_91 => [:I0, :dram_io_data_out_pin_91]
  port :I0_dram_io_data_out_pin_90 => [:I0, :dram_io_data_out_pin_90]
  port :I0_dram_io_data_out_pin_89 => [:I0, :dram_io_data_out_pin_89]
  port :I0_dram_io_data_out_pin_88 => [:I0, :dram_io_data_out_pin_88]
  port :I0_dram_io_data_out_pin_87 => [:I0, :dram_io_data_out_pin_87]
  port :I0_dram_io_data_out_pin_86 => [:I0, :dram_io_data_out_pin_86]
  port :I0_dram_io_data_out_pin_85 => [:I0, :dram_io_data_out_pin_85]
  port :I0_dram_io_data_out_pin_84 => [:I0, :dram_io_data_out_pin_84]
  port :I0_dram_io_data_out_pin_83 => [:I0, :dram_io_data_out_pin_83]
  port :I0_dram_io_data_out_pin_82 => [:I0, :dram_io_data_out_pin_82]
  port :I0_dram_io_data_out_pin_81 => [:I0, :dram_io_data_out_pin_81]
  port :I0_dram_io_data_out_pin_80 => [:I0, :dram_io_data_out_pin_80]
  port :I0_dram_io_data_out_pin_79 => [:I0, :dram_io_data_out_pin_79]
  port :I0_dram_io_data_out_pin_78 => [:I0, :dram_io_data_out_pin_78]
  port :I0_dram_io_data_out_pin_77 => [:I0, :dram_io_data_out_pin_77]
  port :I0_dram_io_data_out_pin_76 => [:I0, :dram_io_data_out_pin_76]
  port :I0_dram_io_data_out_pin_75 => [:I0, :dram_io_data_out_pin_75]
  port :I0_dram_io_data_out_pin_74 => [:I0, :dram_io_data_out_pin_74]
  port :I0_dram_io_data_out_pin_73 => [:I0, :dram_io_data_out_pin_73]
  port :I0_dram_io_data_out_pin_72 => [:I0, :dram_io_data_out_pin_72]
  port :I0_dram_io_data_out_pin_71 => [:I0, :dram_io_data_out_pin_71]
  port :I0_dram_io_data_out_pin_70 => [:I0, :dram_io_data_out_pin_70]
  port :I0_dram_io_data_out_pin_69 => [:I0, :dram_io_data_out_pin_69]
  port :I0_dram_io_data_out_pin_68 => [:I0, :dram_io_data_out_pin_68]
  port :I0_dram_io_data_out_pin_67 => [:I0, :dram_io_data_out_pin_67]
  port :I0_dram_io_data_out_pin_66 => [:I0, :dram_io_data_out_pin_66]
  port :I0_dram_io_data_out_pin_65 => [:I0, :dram_io_data_out_pin_65]
  port :I0_dram_io_data_out_pin_64 => [:I0, :dram_io_data_out_pin_64]
  port :I0_dram_io_data_out_pin_31 => [:I0, :dram_io_data_out_pin_31]
  port :I0_dram_io_data_out_pin_30 => [:I0, :dram_io_data_out_pin_30]
  port :I0_dram_io_data_out_pin_29 => [:I0, :dram_io_data_out_pin_29]
  port :I0_dram_io_data_out_pin_28 => [:I0, :dram_io_data_out_pin_28]
  port :I0_dram_io_data_out_pin_27 => [:I0, :dram_io_data_out_pin_27]
  port :I0_dram_io_data_out_pin_26 => [:I0, :dram_io_data_out_pin_26]
  port :I0_dram_io_data_out_pin_25 => [:I0, :dram_io_data_out_pin_25]
  port :I0_dram_io_data_out_pin_24 => [:I0, :dram_io_data_out_pin_24]
  port :I0_dram_io_data_out_pin_23 => [:I0, :dram_io_data_out_pin_23]
  port :I0_dram_io_data_out_pin_22 => [:I0, :dram_io_data_out_pin_22]
  port :I0_dram_io_data_out_pin_21 => [:I0, :dram_io_data_out_pin_21]
  port :I0_dram_io_data_out_pin_20 => [:I0, :dram_io_data_out_pin_20]
  port :I0_dram_io_data_out_pin_19 => [:I0, :dram_io_data_out_pin_19]
  port :I0_dram_io_data_out_pin_18 => [:I0, :dram_io_data_out_pin_18]
  port :I0_dram_io_data_out_pin_17 => [:I0, :dram_io_data_out_pin_17]
  port :I0_dram_io_data_out_pin_16 => [:I0, :dram_io_data_out_pin_16]
  port :I0_dram_io_data_out_pin_15 => [:I0, :dram_io_data_out_pin_15]
  port :I0_dram_io_data_out_pin_14 => [:I0, :dram_io_data_out_pin_14]
  port :I0_dram_io_data_out_pin_13 => [:I0, :dram_io_data_out_pin_13]
  port :I0_dram_io_data_out_pin_12 => [:I0, :dram_io_data_out_pin_12]
  port :I0_dram_io_data_out_pin_11 => [:I0, :dram_io_data_out_pin_11]
  port :I0_dram_io_data_out_pin_10 => [:I0, :dram_io_data_out_pin_10]
  port :I0_dram_io_data_out_pin_9 => [:I0, :dram_io_data_out_pin_9]
  port :I0_dram_io_data_out_pin_8 => [:I0, :dram_io_data_out_pin_8]
  port :I0_dram_io_data_out_pin_7 => [:I0, :dram_io_data_out_pin_7]
  port :I0_dram_io_data_out_pin_6 => [:I0, :dram_io_data_out_pin_6]
  port :I0_dram_io_data_out_pin_5 => [:I0, :dram_io_data_out_pin_5]
  port :I0_dram_io_data_out_pin_4 => [:I0, :dram_io_data_out_pin_4]
  port :I0_dram_io_data_out_pin_3 => [:I0, :dram_io_data_out_pin_3]
  port :I0_dram_io_data_out_pin_2 => [:I0, :dram_io_data_out_pin_2]
  port :I0_dram_io_data_out_pin_1 => [:I0, :dram_io_data_out_pin_1]
  port :I0_dram_io_data_out_pin_0 => [:I0, :dram_io_data_out_pin_0]
  port :dram_io_channel_disabled => [:I0, :dram_io_channel_disabled_i_l]
  port :I0_cbd_i_l => [:I0, :cbd_i_l]
  port :dram_io_drive_enable => [:I0, :dram_io_drive_enable_i_l]
  port :rclk => [:I0, :rclk]
  port :I0_dram_io_data_out_pin_175 => [:I0, :dram_io_data_out_pin_175]
  port :I0_dram_io_data_out_pin_174 => [:I0, :dram_io_data_out_pin_174]
  port :I0_dram_io_data_out_pin_173 => [:I0, :dram_io_data_out_pin_173]
  port :I0_dram_io_data_out_pin_172 => [:I0, :dram_io_data_out_pin_172]
  port :I0_dram_io_data_out_pin_171 => [:I0, :dram_io_data_out_pin_171]
  port :I0_dram_io_data_out_pin_170 => [:I0, :dram_io_data_out_pin_170]
  port :I0_dram_io_data_out_pin_169 => [:I0, :dram_io_data_out_pin_169]
  port :I0_dram_io_data_out_pin_168 => [:I0, :dram_io_data_out_pin_168]
  port :I0_dram_io_data_out_pin_167 => [:I0, :dram_io_data_out_pin_167]
  port :I0_dram_io_data_out_pin_166 => [:I0, :dram_io_data_out_pin_166]
  port :I0_dram_io_data_out_pin_165 => [:I0, :dram_io_data_out_pin_165]
  port :I0_dram_io_data_out_pin_164 => [:I0, :dram_io_data_out_pin_164]
  port :I0_dram_io_data_out_pin_163 => [:I0, :dram_io_data_out_pin_163]
  port :I0_dram_io_data_out_pin_162 => [:I0, :dram_io_data_out_pin_162]
  port :I0_dram_io_data_out_pin_161 => [:I0, :dram_io_data_out_pin_161]
  port :I0_dram_io_data_out_pin_160 => [:I0, :dram_io_data_out_pin_160]
  port :I0_dram_io_data_out_pin_159 => [:I0, :dram_io_data_out_pin_159]
  port :I0_dram_io_data_out_pin_158 => [:I0, :dram_io_data_out_pin_158]
  port :I0_dram_io_data_out_pin_157 => [:I0, :dram_io_data_out_pin_157]
  port :I0_dram_io_data_out_pin_156 => [:I0, :dram_io_data_out_pin_156]
  port :I0_dram_io_data_out_pin_155 => [:I0, :dram_io_data_out_pin_155]
  port :I0_dram_io_data_out_pin_154 => [:I0, :dram_io_data_out_pin_154]
  port :I0_dram_io_data_out_pin_153 => [:I0, :dram_io_data_out_pin_153]
  port :I0_dram_io_data_out_pin_152 => [:I0, :dram_io_data_out_pin_152]
  port :I0_dram_io_data_out_pin_151 => [:I0, :dram_io_data_out_pin_151]
  port :I0_dram_io_data_out_pin_150 => [:I0, :dram_io_data_out_pin_150]
  port :I0_dram_io_data_out_pin_149 => [:I0, :dram_io_data_out_pin_149]
  port :I0_dram_io_data_out_pin_148 => [:I0, :dram_io_data_out_pin_148]
  port :I0_dram_io_data_out_pin_147 => [:I0, :dram_io_data_out_pin_147]
  port :I0_dram_io_data_out_pin_146 => [:I0, :dram_io_data_out_pin_146]
  port :I0_dram_io_data_out_pin_145 => [:I0, :dram_io_data_out_pin_145]
  port :I0_dram_io_data_out_pin_144 => [:I0, :dram_io_data_out_pin_144]
  port :I0_dram_io_data_out_pin_279 => [:I0, :dram_io_data_out_pin_279]
  port :I0_dram_io_data_out_pin_278 => [:I0, :dram_io_data_out_pin_278]
  port :I0_dram_io_data_out_pin_277 => [:I0, :dram_io_data_out_pin_277]
  port :I0_dram_io_data_out_pin_276 => [:I0, :dram_io_data_out_pin_276]
  port :I0_dram_io_data_out_pin_275 => [:I0, :dram_io_data_out_pin_275]
  port :I0_dram_io_data_out_pin_274 => [:I0, :dram_io_data_out_pin_274]
  port :I0_dram_io_data_out_pin_273 => [:I0, :dram_io_data_out_pin_273]
  port :I0_dram_io_data_out_pin_272 => [:I0, :dram_io_data_out_pin_272]
  port [:I0, :io_dram_data_in_pin_223] => :I0_io_dram_data_in_pin_223
  port [:I0, :io_dram_data_in_pin_222] => :I0_io_dram_data_in_pin_222
  port [:I0, :io_dram_data_in_pin_221] => :I0_io_dram_data_in_pin_221
  port [:I0, :io_dram_data_in_pin_220] => :I0_io_dram_data_in_pin_220
  port [:I0, :io_dram_data_in_pin_219] => :I0_io_dram_data_in_pin_219
  port [:I0, :io_dram_data_in_pin_218] => :I0_io_dram_data_in_pin_218
  port [:I0, :io_dram_data_in_pin_217] => :I0_io_dram_data_in_pin_217
  port [:I0, :io_dram_data_in_pin_216] => :I0_io_dram_data_in_pin_216
  port [:I0, :io_dram_data_in_pin_215] => :I0_io_dram_data_in_pin_215
  port [:I0, :io_dram_data_in_pin_214] => :I0_io_dram_data_in_pin_214
  port [:I0, :io_dram_data_in_pin_213] => :I0_io_dram_data_in_pin_213
  port [:I0, :io_dram_data_in_pin_212] => :I0_io_dram_data_in_pin_212
  port [:I0, :io_dram_data_in_pin_211] => :I0_io_dram_data_in_pin_211
  port [:I0, :io_dram_data_in_pin_210] => :I0_io_dram_data_in_pin_210
  port [:I0, :io_dram_data_in_pin_209] => :I0_io_dram_data_in_pin_209
  port [:I0, :io_dram_data_in_pin_208] => :I0_io_dram_data_in_pin_208
  port [:I0, :io_dram_data_in_pin_207] => :I0_io_dram_data_in_pin_207
  port [:I0, :io_dram_data_in_pin_206] => :I0_io_dram_data_in_pin_206
  port [:I0, :io_dram_data_in_pin_205] => :I0_io_dram_data_in_pin_205
  port [:I0, :io_dram_data_in_pin_204] => :I0_io_dram_data_in_pin_204
  port [:I0, :io_dram_data_in_pin_203] => :I0_io_dram_data_in_pin_203
  port [:I0, :io_dram_data_in_pin_202] => :I0_io_dram_data_in_pin_202
  port [:I0, :io_dram_data_in_pin_201] => :I0_io_dram_data_in_pin_201
  port [:I0, :io_dram_data_in_pin_200] => :I0_io_dram_data_in_pin_200
  port [:I0, :io_dram_data_in_pin_199] => :I0_io_dram_data_in_pin_199
  port [:I0, :io_dram_data_in_pin_198] => :I0_io_dram_data_in_pin_198
  port [:I0, :io_dram_data_in_pin_197] => :I0_io_dram_data_in_pin_197
  port [:I0, :io_dram_data_in_pin_196] => :I0_io_dram_data_in_pin_196
  port [:I0, :io_dram_data_in_pin_195] => :I0_io_dram_data_in_pin_195
  port [:I0, :io_dram_data_in_pin_194] => :I0_io_dram_data_in_pin_194
  port [:I0, :io_dram_data_in_pin_193] => :I0_io_dram_data_in_pin_193
  port [:I0, :io_dram_data_in_pin_192] => :I0_io_dram_data_in_pin_192
  port :I0_dram_io_data_out_pin_135 => [:I0, :dram_io_data_out_pin_135]
  port :I0_dram_io_data_out_pin_134 => [:I0, :dram_io_data_out_pin_134]
  port :I0_dram_io_data_out_pin_133 => [:I0, :dram_io_data_out_pin_133]
  port :I0_dram_io_data_out_pin_132 => [:I0, :dram_io_data_out_pin_132]
  port :I0_dram_io_data_out_pin_131 => [:I0, :dram_io_data_out_pin_131]
  port :I0_dram_io_data_out_pin_130 => [:I0, :dram_io_data_out_pin_130]
  port :I0_dram_io_data_out_pin_129 => [:I0, :dram_io_data_out_pin_129]
  port :I0_dram_io_data_out_pin_128 => [:I0, :dram_io_data_out_pin_128]
  port [:I0, :io_dram_ecc_in_pin_23] => :I0_io_dram_ecc_in_pin_23
  port [:I0, :io_dram_ecc_in_pin_22] => :I0_io_dram_ecc_in_pin_22
  port [:I0, :io_dram_ecc_in_pin_21] => :I0_io_dram_ecc_in_pin_21
  port [:I0, :io_dram_ecc_in_pin_20] => :I0_io_dram_ecc_in_pin_20
  port [:I0, :io_dram_ecc_in_pin_19] => :I0_io_dram_ecc_in_pin_19
  port [:I0, :io_dram_ecc_in_pin_18] => :I0_io_dram_ecc_in_pin_18
  port [:I0, :io_dram_ecc_in_pin_17] => :I0_io_dram_ecc_in_pin_17
  port [:I0, :io_dram_ecc_in_pin_16] => :I0_io_dram_ecc_in_pin_16
  port [:I0, :io_dram_ecc_in_pin_7] => :I0_io_dram_ecc_in_pin_7
  port [:I0, :io_dram_ecc_in_pin_6] => :I0_io_dram_ecc_in_pin_6
  port [:I0, :io_dram_ecc_in_pin_5] => :I0_io_dram_ecc_in_pin_5
  port [:I0, :io_dram_ecc_in_pin_4] => :I0_io_dram_ecc_in_pin_4
  port [:I0, :io_dram_ecc_in_pin_3] => :I0_io_dram_ecc_in_pin_3
  port [:I0, :io_dram_ecc_in_pin_2] => :I0_io_dram_ecc_in_pin_2
  port [:I0, :io_dram_ecc_in_pin_1] => :I0_io_dram_ecc_in_pin_1
  port [:I0, :io_dram_ecc_in_pin_0] => :I0_io_dram_ecc_in_pin_0
  port [:I0, :io_dram_data_in_pin_159] => :I0_io_dram_data_in_pin_159
  port [:I0, :io_dram_data_in_pin_158] => :I0_io_dram_data_in_pin_158
  port [:I0, :io_dram_data_in_pin_157] => :I0_io_dram_data_in_pin_157
  port [:I0, :io_dram_data_in_pin_156] => :I0_io_dram_data_in_pin_156
  port [:I0, :io_dram_data_in_pin_155] => :I0_io_dram_data_in_pin_155
  port [:I0, :io_dram_data_in_pin_154] => :I0_io_dram_data_in_pin_154
  port [:I0, :io_dram_data_in_pin_153] => :I0_io_dram_data_in_pin_153
  port [:I0, :io_dram_data_in_pin_152] => :I0_io_dram_data_in_pin_152
  port [:I0, :io_dram_data_in_pin_151] => :I0_io_dram_data_in_pin_151
  port [:I0, :io_dram_data_in_pin_150] => :I0_io_dram_data_in_pin_150
  port [:I0, :io_dram_data_in_pin_149] => :I0_io_dram_data_in_pin_149
  port [:I0, :io_dram_data_in_pin_148] => :I0_io_dram_data_in_pin_148
  port [:I0, :io_dram_data_in_pin_147] => :I0_io_dram_data_in_pin_147
  port [:I0, :io_dram_data_in_pin_146] => :I0_io_dram_data_in_pin_146
  port [:I0, :io_dram_data_in_pin_145] => :I0_io_dram_data_in_pin_145
  port [:I0, :io_dram_data_in_pin_144] => :I0_io_dram_data_in_pin_144
  port [:I0, :io_dram_data_in_pin_143] => :I0_io_dram_data_in_pin_143
  port [:I0, :io_dram_data_in_pin_142] => :I0_io_dram_data_in_pin_142
  port [:I0, :io_dram_data_in_pin_141] => :I0_io_dram_data_in_pin_141
  port [:I0, :io_dram_data_in_pin_140] => :I0_io_dram_data_in_pin_140
  port [:I0, :io_dram_data_in_pin_139] => :I0_io_dram_data_in_pin_139
  port [:I0, :io_dram_data_in_pin_138] => :I0_io_dram_data_in_pin_138
  port [:I0, :io_dram_data_in_pin_137] => :I0_io_dram_data_in_pin_137
  port [:I0, :io_dram_data_in_pin_136] => :I0_io_dram_data_in_pin_136
  port [:I0, :io_dram_data_in_pin_135] => :I0_io_dram_data_in_pin_135
  port [:I0, :io_dram_data_in_pin_134] => :I0_io_dram_data_in_pin_134
  port [:I0, :io_dram_data_in_pin_133] => :I0_io_dram_data_in_pin_133
  port [:I0, :io_dram_data_in_pin_132] => :I0_io_dram_data_in_pin_132
  port [:I0, :io_dram_data_in_pin_131] => :I0_io_dram_data_in_pin_131
  port [:I0, :io_dram_data_in_pin_130] => :I0_io_dram_data_in_pin_130
  port [:I0, :io_dram_data_in_pin_129] => :I0_io_dram_data_in_pin_129
  port [:I0, :io_dram_data_in_pin_128] => :I0_io_dram_data_in_pin_128
  port [:I0, :io_dram_data_in_pin_31] => :I0_io_dram_data_in_pin_31
  port [:I0, :io_dram_data_in_pin_30] => :I0_io_dram_data_in_pin_30
  port [:I0, :io_dram_data_in_pin_29] => :I0_io_dram_data_in_pin_29
  port [:I0, :io_dram_data_in_pin_28] => :I0_io_dram_data_in_pin_28
  port [:I0, :io_dram_data_in_pin_27] => :I0_io_dram_data_in_pin_27
  port [:I0, :io_dram_data_in_pin_26] => :I0_io_dram_data_in_pin_26
  port [:I0, :io_dram_data_in_pin_25] => :I0_io_dram_data_in_pin_25
  port [:I0, :io_dram_data_in_pin_24] => :I0_io_dram_data_in_pin_24
  port [:I0, :io_dram_data_in_pin_23] => :I0_io_dram_data_in_pin_23
  port [:I0, :io_dram_data_in_pin_22] => :I0_io_dram_data_in_pin_22
  port [:I0, :io_dram_data_in_pin_21] => :I0_io_dram_data_in_pin_21
  port [:I0, :io_dram_data_in_pin_20] => :I0_io_dram_data_in_pin_20
  port [:I0, :io_dram_data_in_pin_19] => :I0_io_dram_data_in_pin_19
  port [:I0, :io_dram_data_in_pin_18] => :I0_io_dram_data_in_pin_18
  port [:I0, :io_dram_data_in_pin_17] => :I0_io_dram_data_in_pin_17
  port [:I0, :io_dram_data_in_pin_16] => :I0_io_dram_data_in_pin_16
  port [:I0, :io_dram_data_in_pin_15] => :I0_io_dram_data_in_pin_15
  port [:I0, :io_dram_data_in_pin_14] => :I0_io_dram_data_in_pin_14
  port [:I0, :io_dram_data_in_pin_13] => :I0_io_dram_data_in_pin_13
  port [:I0, :io_dram_data_in_pin_12] => :I0_io_dram_data_in_pin_12
  port [:I0, :io_dram_data_in_pin_11] => :I0_io_dram_data_in_pin_11
  port [:I0, :io_dram_data_in_pin_10] => :I0_io_dram_data_in_pin_10
  port [:I0, :io_dram_data_in_pin_9] => :I0_io_dram_data_in_pin_9
  port [:I0, :io_dram_data_in_pin_8] => :I0_io_dram_data_in_pin_8
  port [:I0, :io_dram_data_in_pin_7] => :I0_io_dram_data_in_pin_7
  port [:I0, :io_dram_data_in_pin_6] => :I0_io_dram_data_in_pin_6
  port [:I0, :io_dram_data_in_pin_5] => :I0_io_dram_data_in_pin_5
  port [:I0, :io_dram_data_in_pin_4] => :I0_io_dram_data_in_pin_4
  port [:I0, :io_dram_data_in_pin_3] => :I0_io_dram_data_in_pin_3
  port [:I0, :io_dram_data_in_pin_2] => :I0_io_dram_data_in_pin_2
  port [:I0, :io_dram_data_in_pin_1] => :I0_io_dram_data_in_pin_1
  port [:I0, :io_dram_data_in_pin_0] => :I0_io_dram_data_in_pin_0
  port [:I0, :pad_clk_so] => :pad_clk_so0_plogic_si1
  port :pvt_so_top_si => [:I0, :pad_clk_si]
  port :I0_dram_addr_pin_9_in => [:I0, :dram_addr_pin_9_in]
  port [:I0, :dram_addr_pin_9_out] => :I0_dram_addr_pin_9_out
  port [:I0, :dram_addr_pin_9_oe] => :I0_dram_addr_pin_9_oe
  port [:I0, :dram_addr_pin_9_invalid] => :I0_dram_addr_pin_9_invalid
  port :I0_dram_addr_pin_8_in => [:I0, :dram_addr_pin_8_in]
  port [:I0, :dram_addr_pin_8_out] => :I0_dram_addr_pin_8_out
  port [:I0, :dram_addr_pin_8_oe] => :I0_dram_addr_pin_8_oe
  port [:I0, :dram_addr_pin_8_invalid] => :I0_dram_addr_pin_8_invalid
  port :I0_dram_addr_pin_7_in => [:I0, :dram_addr_pin_7_in]
  port [:I0, :dram_addr_pin_7_out] => :I0_dram_addr_pin_7_out
  port [:I0, :dram_addr_pin_7_oe] => :I0_dram_addr_pin_7_oe
  port [:I0, :dram_addr_pin_7_invalid] => :I0_dram_addr_pin_7_invalid
  port :I0_dram_addr_pin_6_in => [:I0, :dram_addr_pin_6_in]
  port [:I0, :dram_addr_pin_6_out] => :I0_dram_addr_pin_6_out
  port [:I0, :dram_addr_pin_6_oe] => :I0_dram_addr_pin_6_oe
  port [:I0, :dram_addr_pin_6_invalid] => :I0_dram_addr_pin_6_invalid
  port :I0_dram_addr_pin_5_in => [:I0, :dram_addr_pin_5_in]
  port [:I0, :dram_addr_pin_5_out] => :I0_dram_addr_pin_5_out
  port [:I0, :dram_addr_pin_5_oe] => :I0_dram_addr_pin_5_oe
  port [:I0, :dram_addr_pin_5_invalid] => :I0_dram_addr_pin_5_invalid
  port :I0_dram_addr_pin_4_in => [:I0, :dram_addr_pin_4_in]
  port [:I0, :dram_addr_pin_4_out] => :I0_dram_addr_pin_4_out
  port [:I0, :dram_addr_pin_4_oe] => :I0_dram_addr_pin_4_oe
  port [:I0, :dram_addr_pin_4_invalid] => :I0_dram_addr_pin_4_invalid
  port :I0_dram_addr_pin_3_in => [:I0, :dram_addr_pin_3_in]
  port [:I0, :dram_addr_pin_3_out] => :I0_dram_addr_pin_3_out
  port [:I0, :dram_addr_pin_3_oe] => :I0_dram_addr_pin_3_oe
  port [:I0, :dram_addr_pin_3_invalid] => :I0_dram_addr_pin_3_invalid
  port :I0_dram_addr_pin_2_in => [:I0, :dram_addr_pin_2_in]
  port [:I0, :dram_addr_pin_2_out] => :I0_dram_addr_pin_2_out
  port [:I0, :dram_addr_pin_2_oe] => :I0_dram_addr_pin_2_oe
  port [:I0, :dram_addr_pin_2_invalid] => :I0_dram_addr_pin_2_invalid
  port :I0_dram_addr_pin_1_in => [:I0, :dram_addr_pin_1_in]
  port [:I0, :dram_addr_pin_1_out] => :I0_dram_addr_pin_1_out
  port [:I0, :dram_addr_pin_1_oe] => :I0_dram_addr_pin_1_oe
  port [:I0, :dram_addr_pin_1_invalid] => :I0_dram_addr_pin_1_invalid
  port :I0_dram_addr_pin_0_in => [:I0, :dram_addr_pin_0_in]
  port [:I0, :dram_addr_pin_0_out] => :I0_dram_addr_pin_0_out
  port [:I0, :dram_addr_pin_0_oe] => :I0_dram_addr_pin_0_oe
  port [:I0, :dram_addr_pin_0_invalid] => :I0_dram_addr_pin_0_invalid
  port :I0_dram_io_addr_pin_9 => [:I0, :dram_io_addr_pin_9]
  port :I0_dram_io_addr_pin_8 => [:I0, :dram_io_addr_pin_8]
  port :I0_dram_io_addr_pin_7 => [:I0, :dram_io_addr_pin_7]
  port :I0_dram_io_addr_pin_6 => [:I0, :dram_io_addr_pin_6]
  port :I0_dram_io_addr_pin_5 => [:I0, :dram_io_addr_pin_5]
  port :I0_dram_io_addr_pin_4 => [:I0, :dram_io_addr_pin_4]
  port :I0_dram_io_addr_pin_3 => [:I0, :dram_io_addr_pin_3]
  port :I0_dram_io_addr_pin_2 => [:I0, :dram_io_addr_pin_2]
  port :I0_dram_io_addr_pin_1 => [:I0, :dram_io_addr_pin_1]
  port :I0_dram_io_addr_pin_0 => [:I0, :dram_io_addr_pin_0]
  port :I0_dram_dqs_pin_12_in => [:I0, :dram_dqs_pin_12_in]
  port [:I0, :dram_dqs_pin_12_out] => :I0_dram_dqs_pin_12_out
  port [:I0, :dram_dqs_pin_12_oe] => :I0_dram_dqs_pin_12_oe
  port [:I0, :dram_dqs_pin_12_invalid] => :I0_dram_dqs_pin_12_invalid
  port [:I0, :dram_dqs_pin_12_delay_src] => :I0_dram_dqs_pin_12_delay_src
  port :I0_dram_dqs_pin_12_delayed => [:I0, :dram_dqs_pin_12_delayed]
  port :I0_dram_dqs_pin_11_in => [:I0, :dram_dqs_pin_11_in]
  port [:I0, :dram_dqs_pin_11_out] => :I0_dram_dqs_pin_11_out
  port [:I0, :dram_dqs_pin_11_oe] => :I0_dram_dqs_pin_11_oe
  port [:I0, :dram_dqs_pin_11_invalid] => :I0_dram_dqs_pin_11_invalid
  port [:I0, :dram_dqs_pin_11_delay_src] => :I0_dram_dqs_pin_11_delay_src
  port :I0_dram_dqs_pin_11_delayed => [:I0, :dram_dqs_pin_11_delayed]
  port :I0_dram_dqs_pin_10_in => [:I0, :dram_dqs_pin_10_in]
  port [:I0, :dram_dqs_pin_10_out] => :I0_dram_dqs_pin_10_out
  port [:I0, :dram_dqs_pin_10_oe] => :I0_dram_dqs_pin_10_oe
  port [:I0, :dram_dqs_pin_10_invalid] => :I0_dram_dqs_pin_10_invalid
  port [:I0, :dram_dqs_pin_10_delay_src] => :I0_dram_dqs_pin_10_delay_src
  port :I0_dram_dqs_pin_10_delayed => [:I0, :dram_dqs_pin_10_delayed]
  port :I0_dram_dqs_pin_9_in => [:I0, :dram_dqs_pin_9_in]
  port [:I0, :dram_dqs_pin_9_out] => :I0_dram_dqs_pin_9_out
  port [:I0, :dram_dqs_pin_9_oe] => :I0_dram_dqs_pin_9_oe
  port [:I0, :dram_dqs_pin_9_invalid] => :I0_dram_dqs_pin_9_invalid
  port [:I0, :dram_dqs_pin_9_delay_src] => :I0_dram_dqs_pin_9_delay_src
  port :I0_dram_dqs_pin_9_delayed => [:I0, :dram_dqs_pin_9_delayed]
  port :I0_dram_dqs_pin_8_in => [:I0, :dram_dqs_pin_8_in]
  port [:I0, :dram_dqs_pin_8_out] => :I0_dram_dqs_pin_8_out
  port [:I0, :dram_dqs_pin_8_oe] => :I0_dram_dqs_pin_8_oe
  port [:I0, :dram_dqs_pin_8_invalid] => :I0_dram_dqs_pin_8_invalid
  port [:I0, :dram_dqs_pin_8_delay_src] => :I0_dram_dqs_pin_8_delay_src
  port :I0_dram_dqs_pin_8_delayed => [:I0, :dram_dqs_pin_8_delayed]
  port [:I0, :bso] => :bso0_bsi1
  port :I0_spare_ddr_pin_in => [:I0, :spare_ddr_pin_in]
  port [:I0, :spare_ddr_pin_out] => :I0_spare_ddr_pin_out
  port [:I0, :spare_ddr_pin_oe] => :I0_spare_ddr_pin_oe
  port [:I0, :spare_ddr_pin_invalid] => :I0_spare_ddr_pin_invalid
  port :bsi => [:I0, :bsi]
  port :dram_io_clk_enable => [:I0, :dram_io_clk_enable]
  port :dram_ck_n => [:I0, :dram_ck_n_in]
  port [:I0, :dram_ck_n_out] => :I0_dram_ck_n_out
  port [:I0, :dram_ck_n_oe] => :I0_dram_ck_n_oe
  port [:I0, :dram_ck_n_invalid] => :I0_dram_ck_n_invalid
  port :dram_ck_p => [:I0, :dram_ck_p_in]
  port [:I0, :dram_ck_p_out] => :I0_dram_ck_p_out
  port [:I0, :dram_ck_p_oe] => :I0_dram_ck_p_oe
  port [:I0, :dram_ck_p_invalid] => :I0_dram_ck_p_invalid
  port :I0_dram_io_bank => [:I0, :dram_io_bank]
  port :I0_dram_addr_pin_14_in => [:I0, :dram_addr_pin_14_in]
  port [:I0, :dram_addr_pin_14_out] => :I0_dram_addr_pin_14_out
  port [:I0, :dram_addr_pin_14_oe] => :I0_dram_addr_pin_14_oe
  port [:I0, :dram_addr_pin_14_invalid] => :I0_dram_addr_pin_14_invalid
  port :I0_dram_addr_pin_13_in => [:I0, :dram_addr_pin_13_in]
  port [:I0, :dram_addr_pin_13_out] => :I0_dram_addr_pin_13_out
  port [:I0, :dram_addr_pin_13_oe] => :I0_dram_addr_pin_13_oe
  port [:I0, :dram_addr_pin_13_invalid] => :I0_dram_addr_pin_13_invalid
  port :I0_dram_addr_pin_12_in => [:I0, :dram_addr_pin_12_in]
  port [:I0, :dram_addr_pin_12_out] => :I0_dram_addr_pin_12_out
  port [:I0, :dram_addr_pin_12_oe] => :I0_dram_addr_pin_12_oe
  port [:I0, :dram_addr_pin_12_invalid] => :I0_dram_addr_pin_12_invalid
  port :I0_dram_addr_pin_11_in => [:I0, :dram_addr_pin_11_in]
  port [:I0, :dram_addr_pin_11_out] => :I0_dram_addr_pin_11_out
  port [:I0, :dram_addr_pin_11_oe] => :I0_dram_addr_pin_11_oe
  port [:I0, :dram_addr_pin_11_invalid] => :I0_dram_addr_pin_11_invalid
  port :dram_cke => [:I0, :dram_cke_in]
  port [:I0, :dram_cke_out] => :dram_cke_out
  port [:I0, :dram_cke_oe] => :dram_cke_oe
  port [:I0, :dram_cke_invalid] => :dram_cke_invalid
  port :I0_dram_ba_in => [:I0, :dram_ba_in]
  port [:I0, :dram_ba_out] => :I0_dram_ba_out
  port [:I0, :dram_ba_oe] => :I0_dram_ba_oe
  port [:I0, :dram_ba_invalid] => :I0_dram_ba_invalid
  port :dram_io_cke => [:I0, :dram_io_cke]
  port :I0_dram_io_addr_pin_14 => [:I0, :dram_io_addr_pin_14]
  port :I0_dram_io_addr_pin_13 => [:I0, :dram_io_addr_pin_13]
  port :I0_dram_io_addr_pin_12 => [:I0, :dram_io_addr_pin_12]
  port :I0_dram_io_addr_pin_11 => [:I0, :dram_io_addr_pin_11]
  port :I0_dram_dq_pin_95_in => [:I0, :dram_dq_pin_95_in]
  port [:I0, :dram_dq_pin_95_out] => :I0_dram_dq_pin_95_out
  port [:I0, :dram_dq_pin_95_oe] => :I0_dram_dq_pin_95_oe
  port [:I0, :dram_dq_pin_95_invalid] => :I0_dram_dq_pin_95_invalid
  port :I0_dram_dq_pin_94_in => [:I0, :dram_dq_pin_94_in]
  port [:I0, :dram_dq_pin_94_out] => :I0_dram_dq_pin_94_out
  port [:I0, :dram_dq_pin_94_oe] => :I0_dram_dq_pin_94_oe
  port [:I0, :dram_dq_pin_94_invalid] => :I0_dram_dq_pin_94_invalid
  port :I0_dram_dq_pin_93_in => [:I0, :dram_dq_pin_93_in]
  port [:I0, :dram_dq_pin_93_out] => :I0_dram_dq_pin_93_out
  port [:I0, :dram_dq_pin_93_oe] => :I0_dram_dq_pin_93_oe
  port [:I0, :dram_dq_pin_93_invalid] => :I0_dram_dq_pin_93_invalid
  port :I0_dram_dq_pin_92_in => [:I0, :dram_dq_pin_92_in]
  port [:I0, :dram_dq_pin_92_out] => :I0_dram_dq_pin_92_out
  port [:I0, :dram_dq_pin_92_oe] => :I0_dram_dq_pin_92_oe
  port [:I0, :dram_dq_pin_92_invalid] => :I0_dram_dq_pin_92_invalid
  port :I0_dram_dq_pin_91_in => [:I0, :dram_dq_pin_91_in]
  port [:I0, :dram_dq_pin_91_out] => :I0_dram_dq_pin_91_out
  port [:I0, :dram_dq_pin_91_oe] => :I0_dram_dq_pin_91_oe
  port [:I0, :dram_dq_pin_91_invalid] => :I0_dram_dq_pin_91_invalid
  port :I0_dram_dq_pin_90_in => [:I0, :dram_dq_pin_90_in]
  port [:I0, :dram_dq_pin_90_out] => :I0_dram_dq_pin_90_out
  port [:I0, :dram_dq_pin_90_oe] => :I0_dram_dq_pin_90_oe
  port [:I0, :dram_dq_pin_90_invalid] => :I0_dram_dq_pin_90_invalid
  port :I0_dram_dq_pin_89_in => [:I0, :dram_dq_pin_89_in]
  port [:I0, :dram_dq_pin_89_out] => :I0_dram_dq_pin_89_out
  port [:I0, :dram_dq_pin_89_oe] => :I0_dram_dq_pin_89_oe
  port [:I0, :dram_dq_pin_89_invalid] => :I0_dram_dq_pin_89_invalid
  port :I0_dram_dq_pin_88_in => [:I0, :dram_dq_pin_88_in]
  port [:I0, :dram_dq_pin_88_out] => :I0_dram_dq_pin_88_out
  port [:I0, :dram_dq_pin_88_oe] => :I0_dram_dq_pin_88_oe
  port [:I0, :dram_dq_pin_88_invalid] => :I0_dram_dq_pin_88_invalid
  port :I0_dram_dq_pin_87_in => [:I0, :dram_dq_pin_87_in]
  port [:I0, :dram_dq_pin_87_out] => :I0_dram_dq_pin_87_out
  port [:I0, :dram_dq_pin_87_oe] => :I0_dram_dq_pin_87_oe
  port [:I0, :dram_dq_pin_87_invalid] => :I0_dram_dq_pin_87_invalid
  port :I0_dram_dq_pin_86_in => [:I0, :dram_dq_pin_86_in]
  port [:I0, :dram_dq_pin_86_out] => :I0_dram_dq_pin_86_out
  port [:I0, :dram_dq_pin_86_oe] => :I0_dram_dq_pin_86_oe
  port [:I0, :dram_dq_pin_86_invalid] => :I0_dram_dq_pin_86_invalid
  port :I0_dram_dq_pin_85_in => [:I0, :dram_dq_pin_85_in]
  port [:I0, :dram_dq_pin_85_out] => :I0_dram_dq_pin_85_out
  port [:I0, :dram_dq_pin_85_oe] => :I0_dram_dq_pin_85_oe
  port [:I0, :dram_dq_pin_85_invalid] => :I0_dram_dq_pin_85_invalid
  port :I0_dram_dq_pin_84_in => [:I0, :dram_dq_pin_84_in]
  port [:I0, :dram_dq_pin_84_out] => :I0_dram_dq_pin_84_out
  port [:I0, :dram_dq_pin_84_oe] => :I0_dram_dq_pin_84_oe
  port [:I0, :dram_dq_pin_84_invalid] => :I0_dram_dq_pin_84_invalid
  port :I0_dram_dq_pin_83_in => [:I0, :dram_dq_pin_83_in]
  port [:I0, :dram_dq_pin_83_out] => :I0_dram_dq_pin_83_out
  port [:I0, :dram_dq_pin_83_oe] => :I0_dram_dq_pin_83_oe
  port [:I0, :dram_dq_pin_83_invalid] => :I0_dram_dq_pin_83_invalid
  port :I0_dram_dq_pin_82_in => [:I0, :dram_dq_pin_82_in]
  port [:I0, :dram_dq_pin_82_out] => :I0_dram_dq_pin_82_out
  port [:I0, :dram_dq_pin_82_oe] => :I0_dram_dq_pin_82_oe
  port [:I0, :dram_dq_pin_82_invalid] => :I0_dram_dq_pin_82_invalid
  port :I0_dram_dq_pin_81_in => [:I0, :dram_dq_pin_81_in]
  port [:I0, :dram_dq_pin_81_out] => :I0_dram_dq_pin_81_out
  port [:I0, :dram_dq_pin_81_oe] => :I0_dram_dq_pin_81_oe
  port [:I0, :dram_dq_pin_81_invalid] => :I0_dram_dq_pin_81_invalid
  port :I0_dram_dq_pin_80_in => [:I0, :dram_dq_pin_80_in]
  port [:I0, :dram_dq_pin_80_out] => :I0_dram_dq_pin_80_out
  port [:I0, :dram_dq_pin_80_oe] => :I0_dram_dq_pin_80_oe
  port [:I0, :dram_dq_pin_80_invalid] => :I0_dram_dq_pin_80_invalid
  port :I0_dram_dq_pin_79_in => [:I0, :dram_dq_pin_79_in]
  port [:I0, :dram_dq_pin_79_out] => :I0_dram_dq_pin_79_out
  port [:I0, :dram_dq_pin_79_oe] => :I0_dram_dq_pin_79_oe
  port [:I0, :dram_dq_pin_79_invalid] => :I0_dram_dq_pin_79_invalid
  port :I0_dram_dq_pin_78_in => [:I0, :dram_dq_pin_78_in]
  port [:I0, :dram_dq_pin_78_out] => :I0_dram_dq_pin_78_out
  port [:I0, :dram_dq_pin_78_oe] => :I0_dram_dq_pin_78_oe
  port [:I0, :dram_dq_pin_78_invalid] => :I0_dram_dq_pin_78_invalid
  port :I0_dram_dq_pin_77_in => [:I0, :dram_dq_pin_77_in]
  port [:I0, :dram_dq_pin_77_out] => :I0_dram_dq_pin_77_out
  port [:I0, :dram_dq_pin_77_oe] => :I0_dram_dq_pin_77_oe
  port [:I0, :dram_dq_pin_77_invalid] => :I0_dram_dq_pin_77_invalid
  port :I0_dram_dq_pin_76_in => [:I0, :dram_dq_pin_76_in]
  port [:I0, :dram_dq_pin_76_out] => :I0_dram_dq_pin_76_out
  port [:I0, :dram_dq_pin_76_oe] => :I0_dram_dq_pin_76_oe
  port [:I0, :dram_dq_pin_76_invalid] => :I0_dram_dq_pin_76_invalid
  port :I0_dram_dq_pin_75_in => [:I0, :dram_dq_pin_75_in]
  port [:I0, :dram_dq_pin_75_out] => :I0_dram_dq_pin_75_out
  port [:I0, :dram_dq_pin_75_oe] => :I0_dram_dq_pin_75_oe
  port [:I0, :dram_dq_pin_75_invalid] => :I0_dram_dq_pin_75_invalid
  port :I0_dram_dq_pin_74_in => [:I0, :dram_dq_pin_74_in]
  port [:I0, :dram_dq_pin_74_out] => :I0_dram_dq_pin_74_out
  port [:I0, :dram_dq_pin_74_oe] => :I0_dram_dq_pin_74_oe
  port [:I0, :dram_dq_pin_74_invalid] => :I0_dram_dq_pin_74_invalid
  port :I0_dram_dq_pin_73_in => [:I0, :dram_dq_pin_73_in]
  port [:I0, :dram_dq_pin_73_out] => :I0_dram_dq_pin_73_out
  port [:I0, :dram_dq_pin_73_oe] => :I0_dram_dq_pin_73_oe
  port [:I0, :dram_dq_pin_73_invalid] => :I0_dram_dq_pin_73_invalid
  port :I0_dram_dq_pin_72_in => [:I0, :dram_dq_pin_72_in]
  port [:I0, :dram_dq_pin_72_out] => :I0_dram_dq_pin_72_out
  port [:I0, :dram_dq_pin_72_oe] => :I0_dram_dq_pin_72_oe
  port [:I0, :dram_dq_pin_72_invalid] => :I0_dram_dq_pin_72_invalid
  port :I0_dram_dq_pin_71_in => [:I0, :dram_dq_pin_71_in]
  port [:I0, :dram_dq_pin_71_out] => :I0_dram_dq_pin_71_out
  port [:I0, :dram_dq_pin_71_oe] => :I0_dram_dq_pin_71_oe
  port [:I0, :dram_dq_pin_71_invalid] => :I0_dram_dq_pin_71_invalid
  port :I0_dram_dq_pin_70_in => [:I0, :dram_dq_pin_70_in]
  port [:I0, :dram_dq_pin_70_out] => :I0_dram_dq_pin_70_out
  port [:I0, :dram_dq_pin_70_oe] => :I0_dram_dq_pin_70_oe
  port [:I0, :dram_dq_pin_70_invalid] => :I0_dram_dq_pin_70_invalid
  port :I0_dram_dq_pin_69_in => [:I0, :dram_dq_pin_69_in]
  port [:I0, :dram_dq_pin_69_out] => :I0_dram_dq_pin_69_out
  port [:I0, :dram_dq_pin_69_oe] => :I0_dram_dq_pin_69_oe
  port [:I0, :dram_dq_pin_69_invalid] => :I0_dram_dq_pin_69_invalid
  port :I0_dram_dq_pin_68_in => [:I0, :dram_dq_pin_68_in]
  port [:I0, :dram_dq_pin_68_out] => :I0_dram_dq_pin_68_out
  port [:I0, :dram_dq_pin_68_oe] => :I0_dram_dq_pin_68_oe
  port [:I0, :dram_dq_pin_68_invalid] => :I0_dram_dq_pin_68_invalid
  port :I0_dram_dq_pin_67_in => [:I0, :dram_dq_pin_67_in]
  port [:I0, :dram_dq_pin_67_out] => :I0_dram_dq_pin_67_out
  port [:I0, :dram_dq_pin_67_oe] => :I0_dram_dq_pin_67_oe
  port [:I0, :dram_dq_pin_67_invalid] => :I0_dram_dq_pin_67_invalid
  port :I0_dram_dq_pin_66_in => [:I0, :dram_dq_pin_66_in]
  port [:I0, :dram_dq_pin_66_out] => :I0_dram_dq_pin_66_out
  port [:I0, :dram_dq_pin_66_oe] => :I0_dram_dq_pin_66_oe
  port [:I0, :dram_dq_pin_66_invalid] => :I0_dram_dq_pin_66_invalid
  port :I0_dram_dq_pin_65_in => [:I0, :dram_dq_pin_65_in]
  port [:I0, :dram_dq_pin_65_out] => :I0_dram_dq_pin_65_out
  port [:I0, :dram_dq_pin_65_oe] => :I0_dram_dq_pin_65_oe
  port [:I0, :dram_dq_pin_65_invalid] => :I0_dram_dq_pin_65_invalid
  port :I0_dram_dq_pin_64_in => [:I0, :dram_dq_pin_64_in]
  port [:I0, :dram_dq_pin_64_out] => :I0_dram_dq_pin_64_out
  port [:I0, :dram_dq_pin_64_oe] => :I0_dram_dq_pin_64_oe
  port [:I0, :dram_dq_pin_64_invalid] => :I0_dram_dq_pin_64_invalid
  port :I0_dram_dq_pin_31_in => [:I0, :dram_dq_pin_31_in]
  port [:I0, :dram_dq_pin_31_out] => :I0_dram_dq_pin_31_out
  port [:I0, :dram_dq_pin_31_oe] => :I0_dram_dq_pin_31_oe
  port [:I0, :dram_dq_pin_31_invalid] => :I0_dram_dq_pin_31_invalid
  port :I0_dram_dq_pin_30_in => [:I0, :dram_dq_pin_30_in]
  port [:I0, :dram_dq_pin_30_out] => :I0_dram_dq_pin_30_out
  port [:I0, :dram_dq_pin_30_oe] => :I0_dram_dq_pin_30_oe
  port [:I0, :dram_dq_pin_30_invalid] => :I0_dram_dq_pin_30_invalid
  port :I0_dram_dq_pin_29_in => [:I0, :dram_dq_pin_29_in]
  port [:I0, :dram_dq_pin_29_out] => :I0_dram_dq_pin_29_out
  port [:I0, :dram_dq_pin_29_oe] => :I0_dram_dq_pin_29_oe
  port [:I0, :dram_dq_pin_29_invalid] => :I0_dram_dq_pin_29_invalid
  port :I0_dram_dq_pin_28_in => [:I0, :dram_dq_pin_28_in]
  port [:I0, :dram_dq_pin_28_out] => :I0_dram_dq_pin_28_out
  port [:I0, :dram_dq_pin_28_oe] => :I0_dram_dq_pin_28_oe
  port [:I0, :dram_dq_pin_28_invalid] => :I0_dram_dq_pin_28_invalid
  port :I0_dram_dq_pin_27_in => [:I0, :dram_dq_pin_27_in]
  port [:I0, :dram_dq_pin_27_out] => :I0_dram_dq_pin_27_out
  port [:I0, :dram_dq_pin_27_oe] => :I0_dram_dq_pin_27_oe
  port [:I0, :dram_dq_pin_27_invalid] => :I0_dram_dq_pin_27_invalid
  port :I0_dram_dq_pin_26_in => [:I0, :dram_dq_pin_26_in]
  port [:I0, :dram_dq_pin_26_out] => :I0_dram_dq_pin_26_out
  port [:I0, :dram_dq_pin_26_oe] => :I0_dram_dq_pin_26_oe
  port [:I0, :dram_dq_pin_26_invalid] => :I0_dram_dq_pin_26_invalid
  port :I0_dram_dq_pin_25_in => [:I0, :dram_dq_pin_25_in]
  port [:I0, :dram_dq_pin_25_out] => :I0_dram_dq_pin_25_out
  port [:I0, :dram_dq_pin_25_oe] => :I0_dram_dq_pin_25_oe
  port [:I0, :dram_dq_pin_25_invalid] => :I0_dram_dq_pin_25_invalid
  port :I0_dram_dq_pin_24_in => [:I0, :dram_dq_pin_24_in]
  port [:I0, :dram_dq_pin_24_out] => :I0_dram_dq_pin_24_out
  port [:I0, :dram_dq_pin_24_oe] => :I0_dram_dq_pin_24_oe
  port [:I0, :dram_dq_pin_24_invalid] => :I0_dram_dq_pin_24_invalid
  port :I0_dram_dq_pin_23_in => [:I0, :dram_dq_pin_23_in]
  port [:I0, :dram_dq_pin_23_out] => :I0_dram_dq_pin_23_out
  port [:I0, :dram_dq_pin_23_oe] => :I0_dram_dq_pin_23_oe
  port [:I0, :dram_dq_pin_23_invalid] => :I0_dram_dq_pin_23_invalid
  port :I0_dram_dq_pin_22_in => [:I0, :dram_dq_pin_22_in]
  port [:I0, :dram_dq_pin_22_out] => :I0_dram_dq_pin_22_out
  port [:I0, :dram_dq_pin_22_oe] => :I0_dram_dq_pin_22_oe
  port [:I0, :dram_dq_pin_22_invalid] => :I0_dram_dq_pin_22_invalid
  port :I0_dram_dq_pin_21_in => [:I0, :dram_dq_pin_21_in]
  port [:I0, :dram_dq_pin_21_out] => :I0_dram_dq_pin_21_out
  port [:I0, :dram_dq_pin_21_oe] => :I0_dram_dq_pin_21_oe
  port [:I0, :dram_dq_pin_21_invalid] => :I0_dram_dq_pin_21_invalid
  port :I0_dram_dq_pin_20_in => [:I0, :dram_dq_pin_20_in]
  port [:I0, :dram_dq_pin_20_out] => :I0_dram_dq_pin_20_out
  port [:I0, :dram_dq_pin_20_oe] => :I0_dram_dq_pin_20_oe
  port [:I0, :dram_dq_pin_20_invalid] => :I0_dram_dq_pin_20_invalid
  port :I0_dram_dq_pin_19_in => [:I0, :dram_dq_pin_19_in]
  port [:I0, :dram_dq_pin_19_out] => :I0_dram_dq_pin_19_out
  port [:I0, :dram_dq_pin_19_oe] => :I0_dram_dq_pin_19_oe
  port [:I0, :dram_dq_pin_19_invalid] => :I0_dram_dq_pin_19_invalid
  port :I0_dram_dq_pin_18_in => [:I0, :dram_dq_pin_18_in]
  port [:I0, :dram_dq_pin_18_out] => :I0_dram_dq_pin_18_out
  port [:I0, :dram_dq_pin_18_oe] => :I0_dram_dq_pin_18_oe
  port [:I0, :dram_dq_pin_18_invalid] => :I0_dram_dq_pin_18_invalid
  port :I0_dram_dq_pin_17_in => [:I0, :dram_dq_pin_17_in]
  port [:I0, :dram_dq_pin_17_out] => :I0_dram_dq_pin_17_out
  port [:I0, :dram_dq_pin_17_oe] => :I0_dram_dq_pin_17_oe
  port [:I0, :dram_dq_pin_17_invalid] => :I0_dram_dq_pin_17_invalid
  port :I0_dram_dq_pin_16_in => [:I0, :dram_dq_pin_16_in]
  port [:I0, :dram_dq_pin_16_out] => :I0_dram_dq_pin_16_out
  port [:I0, :dram_dq_pin_16_oe] => :I0_dram_dq_pin_16_oe
  port [:I0, :dram_dq_pin_16_invalid] => :I0_dram_dq_pin_16_invalid
  port :I0_dram_dq_pin_15_in => [:I0, :dram_dq_pin_15_in]
  port [:I0, :dram_dq_pin_15_out] => :I0_dram_dq_pin_15_out
  port [:I0, :dram_dq_pin_15_oe] => :I0_dram_dq_pin_15_oe
  port [:I0, :dram_dq_pin_15_invalid] => :I0_dram_dq_pin_15_invalid
  port :I0_dram_dq_pin_14_in => [:I0, :dram_dq_pin_14_in]
  port [:I0, :dram_dq_pin_14_out] => :I0_dram_dq_pin_14_out
  port [:I0, :dram_dq_pin_14_oe] => :I0_dram_dq_pin_14_oe
  port [:I0, :dram_dq_pin_14_invalid] => :I0_dram_dq_pin_14_invalid
  port :I0_dram_dq_pin_13_in => [:I0, :dram_dq_pin_13_in]
  port [:I0, :dram_dq_pin_13_out] => :I0_dram_dq_pin_13_out
  port [:I0, :dram_dq_pin_13_oe] => :I0_dram_dq_pin_13_oe
  port [:I0, :dram_dq_pin_13_invalid] => :I0_dram_dq_pin_13_invalid
  port :I0_dram_dq_pin_12_in => [:I0, :dram_dq_pin_12_in]
  port [:I0, :dram_dq_pin_12_out] => :I0_dram_dq_pin_12_out
  port [:I0, :dram_dq_pin_12_oe] => :I0_dram_dq_pin_12_oe
  port [:I0, :dram_dq_pin_12_invalid] => :I0_dram_dq_pin_12_invalid
  port :I0_dram_dq_pin_11_in => [:I0, :dram_dq_pin_11_in]
  port [:I0, :dram_dq_pin_11_out] => :I0_dram_dq_pin_11_out
  port [:I0, :dram_dq_pin_11_oe] => :I0_dram_dq_pin_11_oe
  port [:I0, :dram_dq_pin_11_invalid] => :I0_dram_dq_pin_11_invalid
  port :I0_dram_dq_pin_10_in => [:I0, :dram_dq_pin_10_in]
  port [:I0, :dram_dq_pin_10_out] => :I0_dram_dq_pin_10_out
  port [:I0, :dram_dq_pin_10_oe] => :I0_dram_dq_pin_10_oe
  port [:I0, :dram_dq_pin_10_invalid] => :I0_dram_dq_pin_10_invalid
  port :I0_dram_dq_pin_9_in => [:I0, :dram_dq_pin_9_in]
  port [:I0, :dram_dq_pin_9_out] => :I0_dram_dq_pin_9_out
  port [:I0, :dram_dq_pin_9_oe] => :I0_dram_dq_pin_9_oe
  port [:I0, :dram_dq_pin_9_invalid] => :I0_dram_dq_pin_9_invalid
  port :I0_dram_dq_pin_8_in => [:I0, :dram_dq_pin_8_in]
  port [:I0, :dram_dq_pin_8_out] => :I0_dram_dq_pin_8_out
  port [:I0, :dram_dq_pin_8_oe] => :I0_dram_dq_pin_8_oe
  port [:I0, :dram_dq_pin_8_invalid] => :I0_dram_dq_pin_8_invalid
  port :I0_dram_dq_pin_7_in => [:I0, :dram_dq_pin_7_in]
  port [:I0, :dram_dq_pin_7_out] => :I0_dram_dq_pin_7_out
  port [:I0, :dram_dq_pin_7_oe] => :I0_dram_dq_pin_7_oe
  port [:I0, :dram_dq_pin_7_invalid] => :I0_dram_dq_pin_7_invalid
  port :I0_dram_dq_pin_6_in => [:I0, :dram_dq_pin_6_in]
  port [:I0, :dram_dq_pin_6_out] => :I0_dram_dq_pin_6_out
  port [:I0, :dram_dq_pin_6_oe] => :I0_dram_dq_pin_6_oe
  port [:I0, :dram_dq_pin_6_invalid] => :I0_dram_dq_pin_6_invalid
  port :I0_dram_dq_pin_5_in => [:I0, :dram_dq_pin_5_in]
  port [:I0, :dram_dq_pin_5_out] => :I0_dram_dq_pin_5_out
  port [:I0, :dram_dq_pin_5_oe] => :I0_dram_dq_pin_5_oe
  port [:I0, :dram_dq_pin_5_invalid] => :I0_dram_dq_pin_5_invalid
  port :I0_dram_dq_pin_4_in => [:I0, :dram_dq_pin_4_in]
  port [:I0, :dram_dq_pin_4_out] => :I0_dram_dq_pin_4_out
  port [:I0, :dram_dq_pin_4_oe] => :I0_dram_dq_pin_4_oe
  port [:I0, :dram_dq_pin_4_invalid] => :I0_dram_dq_pin_4_invalid
  port :I0_dram_dq_pin_3_in => [:I0, :dram_dq_pin_3_in]
  port [:I0, :dram_dq_pin_3_out] => :I0_dram_dq_pin_3_out
  port [:I0, :dram_dq_pin_3_oe] => :I0_dram_dq_pin_3_oe
  port [:I0, :dram_dq_pin_3_invalid] => :I0_dram_dq_pin_3_invalid
  port :I0_dram_dq_pin_2_in => [:I0, :dram_dq_pin_2_in]
  port [:I0, :dram_dq_pin_2_out] => :I0_dram_dq_pin_2_out
  port [:I0, :dram_dq_pin_2_oe] => :I0_dram_dq_pin_2_oe
  port [:I0, :dram_dq_pin_2_invalid] => :I0_dram_dq_pin_2_invalid
  port :I0_dram_dq_pin_1_in => [:I0, :dram_dq_pin_1_in]
  port [:I0, :dram_dq_pin_1_out] => :I0_dram_dq_pin_1_out
  port [:I0, :dram_dq_pin_1_oe] => :I0_dram_dq_pin_1_oe
  port [:I0, :dram_dq_pin_1_invalid] => :I0_dram_dq_pin_1_invalid
  port :I0_dram_dq_pin_0_in => [:I0, :dram_dq_pin_0_in]
  port [:I0, :dram_dq_pin_0_out] => :I0_dram_dq_pin_0_out
  port [:I0, :dram_dq_pin_0_oe] => :I0_dram_dq_pin_0_oe
  port [:I0, :dram_dq_pin_0_invalid] => :I0_dram_dq_pin_0_invalid
  port :I0_dram_dqs_pin_3_in => [:I0, :dram_dqs_pin_3_in]
  port [:I0, :dram_dqs_pin_3_out] => :I0_dram_dqs_pin_3_out
  port [:I0, :dram_dqs_pin_3_oe] => :I0_dram_dqs_pin_3_oe
  port [:I0, :dram_dqs_pin_3_invalid] => :I0_dram_dqs_pin_3_invalid
  port [:I0, :dram_dqs_pin_3_delay_src] => :I0_dram_dqs_pin_3_delay_src
  port :I0_dram_dqs_pin_3_delayed => [:I0, :dram_dqs_pin_3_delayed]
  port :I0_dram_dqs_pin_2_in => [:I0, :dram_dqs_pin_2_in]
  port [:I0, :dram_dqs_pin_2_out] => :I0_dram_dqs_pin_2_out
  port [:I0, :dram_dqs_pin_2_oe] => :I0_dram_dqs_pin_2_oe
  port [:I0, :dram_dqs_pin_2_invalid] => :I0_dram_dqs_pin_2_invalid
  port [:I0, :dram_dqs_pin_2_delay_src] => :I0_dram_dqs_pin_2_delay_src
  port :I0_dram_dqs_pin_2_delayed => [:I0, :dram_dqs_pin_2_delayed]
  port :I0_dram_dqs_pin_1_in => [:I0, :dram_dqs_pin_1_in]
  port [:I0, :dram_dqs_pin_1_out] => :I0_dram_dqs_pin_1_out
  port [:I0, :dram_dqs_pin_1_oe] => :I0_dram_dqs_pin_1_oe
  port [:I0, :dram_dqs_pin_1_invalid] => :I0_dram_dqs_pin_1_invalid
  port [:I0, :dram_dqs_pin_1_delay_src] => :I0_dram_dqs_pin_1_delay_src
  port :I0_dram_dqs_pin_1_delayed => [:I0, :dram_dqs_pin_1_delayed]
  port :I0_dram_dqs_pin_0_in => [:I0, :dram_dqs_pin_0_in]
  port [:I0, :dram_dqs_pin_0_out] => :I0_dram_dqs_pin_0_out
  port [:I0, :dram_dqs_pin_0_oe] => :I0_dram_dqs_pin_0_oe
  port [:I0, :dram_dqs_pin_0_invalid] => :I0_dram_dqs_pin_0_invalid
  port [:I0, :dram_dqs_pin_0_delay_src] => :I0_dram_dqs_pin_0_delay_src
  port :I0_dram_dqs_pin_0_delayed => [:I0, :dram_dqs_pin_0_delayed]
  port :I0_dram_dqs_pin_21_in => [:I0, :dram_dqs_pin_21_in]
  port [:I0, :dram_dqs_pin_21_out] => :I0_dram_dqs_pin_21_out
  port [:I0, :dram_dqs_pin_21_oe] => :I0_dram_dqs_pin_21_oe
  port [:I0, :dram_dqs_pin_21_invalid] => :I0_dram_dqs_pin_21_invalid
  port [:I0, :dram_dqs_pin_21_delay_src] => :I0_dram_dqs_pin_21_delay_src
  port :I0_dram_dqs_pin_21_delayed => [:I0, :dram_dqs_pin_21_delayed]
  port :I0_dram_dqs_pin_20_in => [:I0, :dram_dqs_pin_20_in]
  port [:I0, :dram_dqs_pin_20_out] => :I0_dram_dqs_pin_20_out
  port [:I0, :dram_dqs_pin_20_oe] => :I0_dram_dqs_pin_20_oe
  port [:I0, :dram_dqs_pin_20_invalid] => :I0_dram_dqs_pin_20_invalid
  port [:I0, :dram_dqs_pin_20_delay_src] => :I0_dram_dqs_pin_20_delay_src
  port :I0_dram_dqs_pin_20_delayed => [:I0, :dram_dqs_pin_20_delayed]
  port :I0_dram_dqs_pin_19_in => [:I0, :dram_dqs_pin_19_in]
  port [:I0, :dram_dqs_pin_19_out] => :I0_dram_dqs_pin_19_out
  port [:I0, :dram_dqs_pin_19_oe] => :I0_dram_dqs_pin_19_oe
  port [:I0, :dram_dqs_pin_19_invalid] => :I0_dram_dqs_pin_19_invalid
  port [:I0, :dram_dqs_pin_19_delay_src] => :I0_dram_dqs_pin_19_delay_src
  port :I0_dram_dqs_pin_19_delayed => [:I0, :dram_dqs_pin_19_delayed]
  port :I0_dram_dqs_pin_18_in => [:I0, :dram_dqs_pin_18_in]
  port [:I0, :dram_dqs_pin_18_out] => :I0_dram_dqs_pin_18_out
  port [:I0, :dram_dqs_pin_18_oe] => :I0_dram_dqs_pin_18_oe
  port [:I0, :dram_dqs_pin_18_invalid] => :I0_dram_dqs_pin_18_invalid
  port [:I0, :dram_dqs_pin_18_delay_src] => :I0_dram_dqs_pin_18_delay_src
  port :I0_dram_dqs_pin_18_delayed => [:I0, :dram_dqs_pin_18_delayed]
  port :I0_dram_dqs_pin_17_in => [:I0, :dram_dqs_pin_17_in]
  port [:I0, :dram_dqs_pin_17_out] => :I0_dram_dqs_pin_17_out
  port [:I0, :dram_dqs_pin_17_oe] => :I0_dram_dqs_pin_17_oe
  port [:I0, :dram_dqs_pin_17_invalid] => :I0_dram_dqs_pin_17_invalid
  port [:I0, :dram_dqs_pin_17_delay_src] => :I0_dram_dqs_pin_17_delay_src
  port :I0_dram_dqs_pin_17_delayed => [:I0, :dram_dqs_pin_17_delayed]
  port :I0_dram_dqs_pin_30_in => [:I0, :dram_dqs_pin_30_in]
  port [:I0, :dram_dqs_pin_30_out] => :I0_dram_dqs_pin_30_out
  port [:I0, :dram_dqs_pin_30_oe] => :I0_dram_dqs_pin_30_oe
  port [:I0, :dram_dqs_pin_30_invalid] => :I0_dram_dqs_pin_30_invalid
  port [:I0, :dram_dqs_pin_30_delay_src] => :I0_dram_dqs_pin_30_delay_src
  port :I0_dram_dqs_pin_30_delayed => [:I0, :dram_dqs_pin_30_delayed]
  port :I0_dram_dqs_pin_29_in => [:I0, :dram_dqs_pin_29_in]
  port [:I0, :dram_dqs_pin_29_out] => :I0_dram_dqs_pin_29_out
  port [:I0, :dram_dqs_pin_29_oe] => :I0_dram_dqs_pin_29_oe
  port [:I0, :dram_dqs_pin_29_invalid] => :I0_dram_dqs_pin_29_invalid
  port [:I0, :dram_dqs_pin_29_delay_src] => :I0_dram_dqs_pin_29_delay_src
  port :I0_dram_dqs_pin_29_delayed => [:I0, :dram_dqs_pin_29_delayed]
  port :I0_dram_dqs_pin_28_in => [:I0, :dram_dqs_pin_28_in]
  port [:I0, :dram_dqs_pin_28_out] => :I0_dram_dqs_pin_28_out
  port [:I0, :dram_dqs_pin_28_oe] => :I0_dram_dqs_pin_28_oe
  port [:I0, :dram_dqs_pin_28_invalid] => :I0_dram_dqs_pin_28_invalid
  port [:I0, :dram_dqs_pin_28_delay_src] => :I0_dram_dqs_pin_28_delay_src
  port :I0_dram_dqs_pin_28_delayed => [:I0, :dram_dqs_pin_28_delayed]
  port :I0_dram_dqs_pin_27_in => [:I0, :dram_dqs_pin_27_in]
  port [:I0, :dram_dqs_pin_27_out] => :I0_dram_dqs_pin_27_out
  port [:I0, :dram_dqs_pin_27_oe] => :I0_dram_dqs_pin_27_oe
  port [:I0, :dram_dqs_pin_27_invalid] => :I0_dram_dqs_pin_27_invalid
  port [:I0, :dram_dqs_pin_27_delay_src] => :I0_dram_dqs_pin_27_delay_src
  port :I0_dram_dqs_pin_27_delayed => [:I0, :dram_dqs_pin_27_delayed]
  port :pad_neg_cnt => [:I0, :pad_neg_cnt_i_l]
  port :rst_l => [:I0, :rst_l_i_l]
  port :dram_arst_l => [:I0, :arst_l_i_l]
  port :net0196 => [:I0, :bypass_enable_i_r]
  port :net0202 => [:I0, :hiz_n_i_l]
  port :I0_cbu_i_l => [:I0, :cbu_i_l]
  port :net0200 => [:I0, :shift_dr_i_l]
  port :net0198 => [:I0, :mode_ctrl_i_l]
  port :I0_dram_cb_in => [:I0, :dram_cb_in]
  port [:I0, :dram_cb_out] => :I0_dram_cb_out
  port [:I0, :dram_cb_oe] => :I0_dram_cb_oe
  port [:I0, :dram_cb_invalid] => :I0_dram_cb_invalid
  port :dram_io_drive_data => [:I0, :dram_io_drive_data_i_l]
  port :se => [:I0, :se_i_l]
  port :pad_pos_cnt => [:I0, :pad_pos_cnt_i_l]
  port :net0199 => [:I0, :update_dr_i_l]
  port :net0201 => [:I0, :clock_dr_i_l]
  port [:I0, :io_dram_data_in_pin_95] => :I0_io_dram_data_in_pin_95
  port [:I0, :io_dram_data_in_pin_94] => :I0_io_dram_data_in_pin_94
  port [:I0, :io_dram_data_in_pin_93] => :I0_io_dram_data_in_pin_93
  port [:I0, :io_dram_data_in_pin_92] => :I0_io_dram_data_in_pin_92
  port [:I0, :io_dram_data_in_pin_91] => :I0_io_dram_data_in_pin_91
  port [:I0, :io_dram_data_in_pin_90] => :I0_io_dram_data_in_pin_90
  port [:I0, :io_dram_data_in_pin_89] => :I0_io_dram_data_in_pin_89
  port [:I0, :io_dram_data_in_pin_88] => :I0_io_dram_data_in_pin_88
  port [:I0, :io_dram_data_in_pin_87] => :I0_io_dram_data_in_pin_87
  port [:I0, :io_dram_data_in_pin_86] => :I0_io_dram_data_in_pin_86
  port [:I0, :io_dram_data_in_pin_85] => :I0_io_dram_data_in_pin_85
  port [:I0, :io_dram_data_in_pin_84] => :I0_io_dram_data_in_pin_84
  port [:I0, :io_dram_data_in_pin_83] => :I0_io_dram_data_in_pin_83
  port [:I0, :io_dram_data_in_pin_82] => :I0_io_dram_data_in_pin_82
  port [:I0, :io_dram_data_in_pin_81] => :I0_io_dram_data_in_pin_81
  port [:I0, :io_dram_data_in_pin_80] => :I0_io_dram_data_in_pin_80
  port [:I0, :io_dram_data_in_pin_79] => :I0_io_dram_data_in_pin_79
  port [:I0, :io_dram_data_in_pin_78] => :I0_io_dram_data_in_pin_78
  port [:I0, :io_dram_data_in_pin_77] => :I0_io_dram_data_in_pin_77
  port [:I0, :io_dram_data_in_pin_76] => :I0_io_dram_data_in_pin_76
  port [:I0, :io_dram_data_in_pin_75] => :I0_io_dram_data_in_pin_75
  port [:I0, :io_dram_data_in_pin_74] => :I0_io_dram_data_in_pin_74
  port [:I0, :io_dram_data_in_pin_73] => :I0_io_dram_data_in_pin_73
  port [:I0, :io_dram_data_in_pin_72] => :I0_io_dram_data_in_pin_72
  port [:I0, :io_dram_data_in_pin_71] => :I0_io_dram_data_in_pin_71
  port [:I0, :io_dram_data_in_pin_70] => :I0_io_dram_data_in_pin_70
  port [:I0, :io_dram_data_in_pin_69] => :I0_io_dram_data_in_pin_69
  port [:I0, :io_dram_data_in_pin_68] => :I0_io_dram_data_in_pin_68
  port [:I0, :io_dram_data_in_pin_67] => :I0_io_dram_data_in_pin_67
  port [:I0, :io_dram_data_in_pin_66] => :I0_io_dram_data_in_pin_66
  port [:I0, :io_dram_data_in_pin_65] => :I0_io_dram_data_in_pin_65
  port [:I0, :io_dram_data_in_pin_64] => :I0_io_dram_data_in_pin_64
  port :I0_dram_io_data_out_pin_239 => [:I0, :dram_io_data_out_pin_239]
  port :I0_dram_io_data_out_pin_238 => [:I0, :dram_io_data_out_pin_238]
  port :I0_dram_io_data_out_pin_237 => [:I0, :dram_io_data_out_pin_237]
  port :I0_dram_io_data_out_pin_236 => [:I0, :dram_io_data_out_pin_236]
  port :I0_dram_io_data_out_pin_235 => [:I0, :dram_io_data_out_pin_235]
  port :I0_dram_io_data_out_pin_234 => [:I0, :dram_io_data_out_pin_234]
  port :I0_dram_io_data_out_pin_233 => [:I0, :dram_io_data_out_pin_233]
  port :I0_dram_io_data_out_pin_232 => [:I0, :dram_io_data_out_pin_232]
  port :I0_dram_io_data_out_pin_231 => [:I0, :dram_io_data_out_pin_231]
  port :I0_dram_io_data_out_pin_230 => [:I0, :dram_io_data_out_pin_230]
  port :I0_dram_io_data_out_pin_229 => [:I0, :dram_io_data_out_pin_229]
  port :I0_dram_io_data_out_pin_228 => [:I0, :dram_io_data_out_pin_228]
  port :I0_dram_io_data_out_pin_227 => [:I0, :dram_io_data_out_pin_227]
  port :I0_dram_io_data_out_pin_226 => [:I0, :dram_io_data_out_pin_226]
  port :I0_dram_io_data_out_pin_225 => [:I0, :dram_io_data_out_pin_225]
  port :I0_dram_io_data_out_pin_224 => [:I0, :dram_io_data_out_pin_224]
  port :I0_dram_io_data_out_pin_223 => [:I0, :dram_io_data_out_pin_223]
  port :I0_dram_io_data_out_pin_222 => [:I0, :dram_io_data_out_pin_222]
  port :I0_dram_io_data_out_pin_221 => [:I0, :dram_io_data_out_pin_221]
  port :I0_dram_io_data_out_pin_220 => [:I0, :dram_io_data_out_pin_220]
  port :I0_dram_io_data_out_pin_219 => [:I0, :dram_io_data_out_pin_219]
  port :I0_dram_io_data_out_pin_218 => [:I0, :dram_io_data_out_pin_218]
  port :I0_dram_io_data_out_pin_217 => [:I0, :dram_io_data_out_pin_217]
  port :I0_dram_io_data_out_pin_216 => [:I0, :dram_io_data_out_pin_216]
  port :I0_dram_io_data_out_pin_215 => [:I0, :dram_io_data_out_pin_215]
  port :I0_dram_io_data_out_pin_214 => [:I0, :dram_io_data_out_pin_214]
  port :I0_dram_io_data_out_pin_213 => [:I0, :dram_io_data_out_pin_213]
  port :I0_dram_io_data_out_pin_212 => [:I0, :dram_io_data_out_pin_212]
  port :I0_dram_io_data_out_pin_211 => [:I0, :dram_io_data_out_pin_211]
  port :I0_dram_io_data_out_pin_210 => [:I0, :dram_io_data_out_pin_210]
  port :I0_dram_io_data_out_pin_209 => [:I0, :dram_io_data_out_pin_209]
  port :I0_dram_io_data_out_pin_208 => [:I0, :dram_io_data_out_pin_208]

  instance :I1, BwIoDdrSigBotB
  port :I1_vrefcode_i_l => [:I1, :vrefcode_i_l]
  port :I1_vrefcode_i_r => [:I1, :vrefcode_i_r]
  port :I1_serial_in => [:I1, :serial_in]
  port :I1_afo => [:I1, :afo]
  port [:I1, :serial_out] => :I1_serial_out
  port :net0212 => [:I1, :ps_select_i_r]
  port [:I1, :afi] => :I1_afi
  port :I1_spare_ddr_data => [:I1, :spare_ddr_data]
  port :I1_spare_ddr_pin_in => [:I1, :spare_ddr_pin_in]
  port [:I1, :spare_ddr_pin_out] => :I1_spare_ddr_pin_out
  port [:I1, :spare_ddr_pin_oe] => :I1_spare_ddr_pin_oe
  port [:I1, :spare_ddr_pin_invalid] => :I1_spare_ddr_pin_invalid
  port :test_mode => [:I1, :test_mode_i_l]
  port :testmode_l => [:I1, :testmode_l_i_r]
  port :test_mode => [:I1, :test_mode_i_r]
  port :net0213 => [:I1, :bypass_enable_i_l]
  port :net0213 => [:I1, :bypass_enable_i_r]
  port :net0212 => [:I1, :ps_select_i_l]
  port [:I1, :update_dr_o_l] => :net0199
  port [:I1, :shift_dr_o_l] => :net0200
  port [:I1, :clock_dr_o_l] => :net0201
  port [:I1, :hiz_n_o_l] => :net0202
  port [:I1, :bypass_enable_o_l] => :net0203
  port [:I1, :ps_select_o_r] => :net0197
  port [:I1, :mode_ctrl_o_r] => :net0191
  port [:I1, :update_dr_o_r] => :net0192
  port :se => [:I1, :se_i_r]
  port :net0249 => [:I1, :mode_ctrl_i_r]
  port :net0241 => [:I1, :clock_dr_i_r]
  port [:I1, :mode_ctrl_o_l] => :net0198
  port :net0247 => [:I1, :hiz_n_i_r]
  port :net0254 => [:I1, :update_dr_i_r]
  port :I1_cbu_i_r => [:I1, :cbu_i_r]
  port :I1_cbd_i_r => [:I1, :cbd_i_r]
  port [:I1, :shift_dr_o_r] => :net0193
  port :dram_io_drive_enable => [:I1, :dram_io_drive_enable_i_r]
  port [:I1, :clock_dr_o_r] => :net0194
  port [:I1, :hiz_n_o_r] => :net0195
  port [:I1, :ps_select_o_l] => :net0204
  port :rclk => [:I1, :rclk]
  port :testmode_l => [:I1, :testmode_l_i_l]
  port :I1_dram_io_ptr_clk_inv_i_l => [:I1, :dram_io_ptr_clk_inv_i_l]
  port :burst_length_four => [:I1, :burst_length_four_i_l]
  port :dram_io_pad_enable => [:I1, :dram_io_pad_enable_i_l]
  port [:I1, :arst_l_out] => :arst_l_out
  port :dram_io_drive_enable => [:I1, :dram_io_drive_enable_i_l]
  port :rst_l => [:I1, :rst_l_i_l]
  port :dram_arst_l => [:I1, :arst_l_i_l]
  port :lpf_code => [:I1, :lpf_code_i_l]
  port :strobe => [:I1, :strobe_i_l]
  port :pad_pos_cnt => [:I1, :pad_pos_cnt_i_l]
  port :dram_io_channel_disabled => [:I1, :dram_io_channel_disabled_i_l]
  port :pad_neg_cnt => [:I1, :pad_neg_cnt_i_l]
  port :dram_io_drive_data => [:I1, :dram_io_drive_data_i_l]
  port :dram_io_channel_disabled => [:I1, :dram_io_channel_disabled_i_r]
  port :dram_io_write_en_l => [:I1, :dram_io_write_en_l]
  port :I1_dram_io_data_out_pin_63 => [:I1, :dram_io_data_out_pin_63]
  port :I1_dram_io_data_out_pin_62 => [:I1, :dram_io_data_out_pin_62]
  port :I1_dram_io_data_out_pin_61 => [:I1, :dram_io_data_out_pin_61]
  port :I1_dram_io_data_out_pin_60 => [:I1, :dram_io_data_out_pin_60]
  port :I1_dram_io_data_out_pin_59 => [:I1, :dram_io_data_out_pin_59]
  port :I1_dram_io_data_out_pin_58 => [:I1, :dram_io_data_out_pin_58]
  port :I1_dram_io_data_out_pin_57 => [:I1, :dram_io_data_out_pin_57]
  port :I1_dram_io_data_out_pin_56 => [:I1, :dram_io_data_out_pin_56]
  port :I1_dram_io_data_out_pin_55 => [:I1, :dram_io_data_out_pin_55]
  port :I1_dram_io_data_out_pin_54 => [:I1, :dram_io_data_out_pin_54]
  port :I1_dram_io_data_out_pin_53 => [:I1, :dram_io_data_out_pin_53]
  port :I1_dram_io_data_out_pin_52 => [:I1, :dram_io_data_out_pin_52]
  port :I1_dram_io_data_out_pin_51 => [:I1, :dram_io_data_out_pin_51]
  port :I1_dram_io_data_out_pin_50 => [:I1, :dram_io_data_out_pin_50]
  port :I1_dram_io_data_out_pin_49 => [:I1, :dram_io_data_out_pin_49]
  port :I1_dram_io_data_out_pin_48 => [:I1, :dram_io_data_out_pin_48]
  port :I1_dram_io_data_out_pin_47 => [:I1, :dram_io_data_out_pin_47]
  port :I1_dram_io_data_out_pin_46 => [:I1, :dram_io_data_out_pin_46]
  port :I1_dram_io_data_out_pin_45 => [:I1, :dram_io_data_out_pin_45]
  port :I1_dram_io_data_out_pin_44 => [:I1, :dram_io_data_out_pin_44]
  port :I1_dram_io_data_out_pin_43 => [:I1, :dram_io_data_out_pin_43]
  port :I1_dram_io_data_out_pin_42 => [:I1, :dram_io_data_out_pin_42]
  port :I1_dram_io_data_out_pin_41 => [:I1, :dram_io_data_out_pin_41]
  port :I1_dram_io_data_out_pin_40 => [:I1, :dram_io_data_out_pin_40]
  port :I1_dram_io_data_out_pin_39 => [:I1, :dram_io_data_out_pin_39]
  port :I1_dram_io_data_out_pin_38 => [:I1, :dram_io_data_out_pin_38]
  port :I1_dram_io_data_out_pin_37 => [:I1, :dram_io_data_out_pin_37]
  port :I1_dram_io_data_out_pin_36 => [:I1, :dram_io_data_out_pin_36]
  port :I1_dram_io_data_out_pin_35 => [:I1, :dram_io_data_out_pin_35]
  port :I1_dram_io_data_out_pin_34 => [:I1, :dram_io_data_out_pin_34]
  port :I1_dram_io_data_out_pin_33 => [:I1, :dram_io_data_out_pin_33]
  port :I1_dram_io_data_out_pin_32 => [:I1, :dram_io_data_out_pin_32]
  port [:I1, :io_dram_data_in_pin_255] => :I1_io_dram_data_in_pin_255
  port [:I1, :io_dram_data_in_pin_254] => :I1_io_dram_data_in_pin_254
  port [:I1, :io_dram_data_in_pin_253] => :I1_io_dram_data_in_pin_253
  port [:I1, :io_dram_data_in_pin_252] => :I1_io_dram_data_in_pin_252
  port [:I1, :io_dram_data_in_pin_251] => :I1_io_dram_data_in_pin_251
  port [:I1, :io_dram_data_in_pin_250] => :I1_io_dram_data_in_pin_250
  port [:I1, :io_dram_data_in_pin_249] => :I1_io_dram_data_in_pin_249
  port [:I1, :io_dram_data_in_pin_248] => :I1_io_dram_data_in_pin_248
  port [:I1, :io_dram_data_in_pin_247] => :I1_io_dram_data_in_pin_247
  port [:I1, :io_dram_data_in_pin_246] => :I1_io_dram_data_in_pin_246
  port [:I1, :io_dram_data_in_pin_245] => :I1_io_dram_data_in_pin_245
  port [:I1, :io_dram_data_in_pin_244] => :I1_io_dram_data_in_pin_244
  port [:I1, :io_dram_data_in_pin_243] => :I1_io_dram_data_in_pin_243
  port [:I1, :io_dram_data_in_pin_242] => :I1_io_dram_data_in_pin_242
  port [:I1, :io_dram_data_in_pin_241] => :I1_io_dram_data_in_pin_241
  port [:I1, :io_dram_data_in_pin_240] => :I1_io_dram_data_in_pin_240
  port [:I1, :io_dram_data_in_pin_239] => :I1_io_dram_data_in_pin_239
  port [:I1, :io_dram_data_in_pin_238] => :I1_io_dram_data_in_pin_238
  port [:I1, :io_dram_data_in_pin_237] => :I1_io_dram_data_in_pin_237
  port [:I1, :io_dram_data_in_pin_236] => :I1_io_dram_data_in_pin_236
  port [:I1, :io_dram_data_in_pin_235] => :I1_io_dram_data_in_pin_235
  port [:I1, :io_dram_data_in_pin_234] => :I1_io_dram_data_in_pin_234
  port [:I1, :io_dram_data_in_pin_233] => :I1_io_dram_data_in_pin_233
  port [:I1, :io_dram_data_in_pin_232] => :I1_io_dram_data_in_pin_232
  port [:I1, :io_dram_data_in_pin_231] => :I1_io_dram_data_in_pin_231
  port [:I1, :io_dram_data_in_pin_230] => :I1_io_dram_data_in_pin_230
  port [:I1, :io_dram_data_in_pin_229] => :I1_io_dram_data_in_pin_229
  port [:I1, :io_dram_data_in_pin_228] => :I1_io_dram_data_in_pin_228
  port [:I1, :io_dram_data_in_pin_227] => :I1_io_dram_data_in_pin_227
  port [:I1, :io_dram_data_in_pin_226] => :I1_io_dram_data_in_pin_226
  port [:I1, :io_dram_data_in_pin_225] => :I1_io_dram_data_in_pin_225
  port [:I1, :io_dram_data_in_pin_224] => :I1_io_dram_data_in_pin_224
  port :dram_io_cas_l => [:I1, :dram_io_cas_l]
  port :dram_cs_l => [:I1, :dram_cs_l_in]
  port [:I1, :dram_cs_l_out] => :I1_dram_cs_l_out
  port [:I1, :dram_cs_l_oe] => :I1_dram_cs_l_oe
  port [:I1, :dram_cs_l_invalid] => :I1_dram_cs_l_invalid
  port :dram_we_l => [:I1, :dram_we_l_in]
  port [:I1, :dram_we_l_out] => :dram_we_l_out
  port [:I1, :dram_we_l_oe] => :dram_we_l_oe
  port [:I1, :dram_we_l_invalid] => :dram_we_l_invalid
  port :dram_cas_l => [:I1, :dram_cas_l_in]
  port [:I1, :dram_cas_l_out] => :dram_cas_l_out
  port [:I1, :dram_cas_l_oe] => :dram_cas_l_oe
  port [:I1, :dram_cas_l_invalid] => :dram_cas_l_invalid
  port :I1_dram_dq_pin_127_in => [:I1, :dram_dq_pin_127_in]
  port [:I1, :dram_dq_pin_127_out] => :I1_dram_dq_pin_127_out
  port [:I1, :dram_dq_pin_127_oe] => :I1_dram_dq_pin_127_oe
  port [:I1, :dram_dq_pin_127_invalid] => :I1_dram_dq_pin_127_invalid
  port :I1_dram_dq_pin_126_in => [:I1, :dram_dq_pin_126_in]
  port [:I1, :dram_dq_pin_126_out] => :I1_dram_dq_pin_126_out
  port [:I1, :dram_dq_pin_126_oe] => :I1_dram_dq_pin_126_oe
  port [:I1, :dram_dq_pin_126_invalid] => :I1_dram_dq_pin_126_invalid
  port :I1_dram_dq_pin_125_in => [:I1, :dram_dq_pin_125_in]
  port [:I1, :dram_dq_pin_125_out] => :I1_dram_dq_pin_125_out
  port [:I1, :dram_dq_pin_125_oe] => :I1_dram_dq_pin_125_oe
  port [:I1, :dram_dq_pin_125_invalid] => :I1_dram_dq_pin_125_invalid
  port :I1_dram_dq_pin_124_in => [:I1, :dram_dq_pin_124_in]
  port [:I1, :dram_dq_pin_124_out] => :I1_dram_dq_pin_124_out
  port [:I1, :dram_dq_pin_124_oe] => :I1_dram_dq_pin_124_oe
  port [:I1, :dram_dq_pin_124_invalid] => :I1_dram_dq_pin_124_invalid
  port :I1_dram_dq_pin_123_in => [:I1, :dram_dq_pin_123_in]
  port [:I1, :dram_dq_pin_123_out] => :I1_dram_dq_pin_123_out
  port [:I1, :dram_dq_pin_123_oe] => :I1_dram_dq_pin_123_oe
  port [:I1, :dram_dq_pin_123_invalid] => :I1_dram_dq_pin_123_invalid
  port :I1_dram_dq_pin_122_in => [:I1, :dram_dq_pin_122_in]
  port [:I1, :dram_dq_pin_122_out] => :I1_dram_dq_pin_122_out
  port [:I1, :dram_dq_pin_122_oe] => :I1_dram_dq_pin_122_oe
  port [:I1, :dram_dq_pin_122_invalid] => :I1_dram_dq_pin_122_invalid
  port :I1_dram_dq_pin_121_in => [:I1, :dram_dq_pin_121_in]
  port [:I1, :dram_dq_pin_121_out] => :I1_dram_dq_pin_121_out
  port [:I1, :dram_dq_pin_121_oe] => :I1_dram_dq_pin_121_oe
  port [:I1, :dram_dq_pin_121_invalid] => :I1_dram_dq_pin_121_invalid
  port :I1_dram_dq_pin_120_in => [:I1, :dram_dq_pin_120_in]
  port [:I1, :dram_dq_pin_120_out] => :I1_dram_dq_pin_120_out
  port [:I1, :dram_dq_pin_120_oe] => :I1_dram_dq_pin_120_oe
  port [:I1, :dram_dq_pin_120_invalid] => :I1_dram_dq_pin_120_invalid
  port :I1_dram_dq_pin_119_in => [:I1, :dram_dq_pin_119_in]
  port [:I1, :dram_dq_pin_119_out] => :I1_dram_dq_pin_119_out
  port [:I1, :dram_dq_pin_119_oe] => :I1_dram_dq_pin_119_oe
  port [:I1, :dram_dq_pin_119_invalid] => :I1_dram_dq_pin_119_invalid
  port :I1_dram_dq_pin_118_in => [:I1, :dram_dq_pin_118_in]
  port [:I1, :dram_dq_pin_118_out] => :I1_dram_dq_pin_118_out
  port [:I1, :dram_dq_pin_118_oe] => :I1_dram_dq_pin_118_oe
  port [:I1, :dram_dq_pin_118_invalid] => :I1_dram_dq_pin_118_invalid
  port :I1_dram_dq_pin_117_in => [:I1, :dram_dq_pin_117_in]
  port [:I1, :dram_dq_pin_117_out] => :I1_dram_dq_pin_117_out
  port [:I1, :dram_dq_pin_117_oe] => :I1_dram_dq_pin_117_oe
  port [:I1, :dram_dq_pin_117_invalid] => :I1_dram_dq_pin_117_invalid
  port :I1_dram_dq_pin_116_in => [:I1, :dram_dq_pin_116_in]
  port [:I1, :dram_dq_pin_116_out] => :I1_dram_dq_pin_116_out
  port [:I1, :dram_dq_pin_116_oe] => :I1_dram_dq_pin_116_oe
  port [:I1, :dram_dq_pin_116_invalid] => :I1_dram_dq_pin_116_invalid
  port :I1_dram_dq_pin_115_in => [:I1, :dram_dq_pin_115_in]
  port [:I1, :dram_dq_pin_115_out] => :I1_dram_dq_pin_115_out
  port [:I1, :dram_dq_pin_115_oe] => :I1_dram_dq_pin_115_oe
  port [:I1, :dram_dq_pin_115_invalid] => :I1_dram_dq_pin_115_invalid
  port :I1_dram_dq_pin_114_in => [:I1, :dram_dq_pin_114_in]
  port [:I1, :dram_dq_pin_114_out] => :I1_dram_dq_pin_114_out
  port [:I1, :dram_dq_pin_114_oe] => :I1_dram_dq_pin_114_oe
  port [:I1, :dram_dq_pin_114_invalid] => :I1_dram_dq_pin_114_invalid
  port :I1_dram_dq_pin_113_in => [:I1, :dram_dq_pin_113_in]
  port [:I1, :dram_dq_pin_113_out] => :I1_dram_dq_pin_113_out
  port [:I1, :dram_dq_pin_113_oe] => :I1_dram_dq_pin_113_oe
  port [:I1, :dram_dq_pin_113_invalid] => :I1_dram_dq_pin_113_invalid
  port :I1_dram_dq_pin_112_in => [:I1, :dram_dq_pin_112_in]
  port [:I1, :dram_dq_pin_112_out] => :I1_dram_dq_pin_112_out
  port [:I1, :dram_dq_pin_112_oe] => :I1_dram_dq_pin_112_oe
  port [:I1, :dram_dq_pin_112_invalid] => :I1_dram_dq_pin_112_invalid
  port :I1_dram_dq_pin_111_in => [:I1, :dram_dq_pin_111_in]
  port [:I1, :dram_dq_pin_111_out] => :I1_dram_dq_pin_111_out
  port [:I1, :dram_dq_pin_111_oe] => :I1_dram_dq_pin_111_oe
  port [:I1, :dram_dq_pin_111_invalid] => :I1_dram_dq_pin_111_invalid
  port :I1_dram_dq_pin_110_in => [:I1, :dram_dq_pin_110_in]
  port [:I1, :dram_dq_pin_110_out] => :I1_dram_dq_pin_110_out
  port [:I1, :dram_dq_pin_110_oe] => :I1_dram_dq_pin_110_oe
  port [:I1, :dram_dq_pin_110_invalid] => :I1_dram_dq_pin_110_invalid
  port :I1_dram_dq_pin_109_in => [:I1, :dram_dq_pin_109_in]
  port [:I1, :dram_dq_pin_109_out] => :I1_dram_dq_pin_109_out
  port [:I1, :dram_dq_pin_109_oe] => :I1_dram_dq_pin_109_oe
  port [:I1, :dram_dq_pin_109_invalid] => :I1_dram_dq_pin_109_invalid
  port :I1_dram_dq_pin_108_in => [:I1, :dram_dq_pin_108_in]
  port [:I1, :dram_dq_pin_108_out] => :I1_dram_dq_pin_108_out
  port [:I1, :dram_dq_pin_108_oe] => :I1_dram_dq_pin_108_oe
  port [:I1, :dram_dq_pin_108_invalid] => :I1_dram_dq_pin_108_invalid
  port :I1_dram_dq_pin_107_in => [:I1, :dram_dq_pin_107_in]
  port [:I1, :dram_dq_pin_107_out] => :I1_dram_dq_pin_107_out
  port [:I1, :dram_dq_pin_107_oe] => :I1_dram_dq_pin_107_oe
  port [:I1, :dram_dq_pin_107_invalid] => :I1_dram_dq_pin_107_invalid
  port :I1_dram_dq_pin_106_in => [:I1, :dram_dq_pin_106_in]
  port [:I1, :dram_dq_pin_106_out] => :I1_dram_dq_pin_106_out
  port [:I1, :dram_dq_pin_106_oe] => :I1_dram_dq_pin_106_oe
  port [:I1, :dram_dq_pin_106_invalid] => :I1_dram_dq_pin_106_invalid
  port :I1_dram_dq_pin_105_in => [:I1, :dram_dq_pin_105_in]
  port [:I1, :dram_dq_pin_105_out] => :I1_dram_dq_pin_105_out
  port [:I1, :dram_dq_pin_105_oe] => :I1_dram_dq_pin_105_oe
  port [:I1, :dram_dq_pin_105_invalid] => :I1_dram_dq_pin_105_invalid
  port :I1_dram_dq_pin_104_in => [:I1, :dram_dq_pin_104_in]
  port [:I1, :dram_dq_pin_104_out] => :I1_dram_dq_pin_104_out
  port [:I1, :dram_dq_pin_104_oe] => :I1_dram_dq_pin_104_oe
  port [:I1, :dram_dq_pin_104_invalid] => :I1_dram_dq_pin_104_invalid
  port :I1_dram_dq_pin_103_in => [:I1, :dram_dq_pin_103_in]
  port [:I1, :dram_dq_pin_103_out] => :I1_dram_dq_pin_103_out
  port [:I1, :dram_dq_pin_103_oe] => :I1_dram_dq_pin_103_oe
  port [:I1, :dram_dq_pin_103_invalid] => :I1_dram_dq_pin_103_invalid
  port :I1_dram_dq_pin_102_in => [:I1, :dram_dq_pin_102_in]
  port [:I1, :dram_dq_pin_102_out] => :I1_dram_dq_pin_102_out
  port [:I1, :dram_dq_pin_102_oe] => :I1_dram_dq_pin_102_oe
  port [:I1, :dram_dq_pin_102_invalid] => :I1_dram_dq_pin_102_invalid
  port :I1_dram_dq_pin_101_in => [:I1, :dram_dq_pin_101_in]
  port [:I1, :dram_dq_pin_101_out] => :I1_dram_dq_pin_101_out
  port [:I1, :dram_dq_pin_101_oe] => :I1_dram_dq_pin_101_oe
  port [:I1, :dram_dq_pin_101_invalid] => :I1_dram_dq_pin_101_invalid
  port :I1_dram_dq_pin_100_in => [:I1, :dram_dq_pin_100_in]
  port [:I1, :dram_dq_pin_100_out] => :I1_dram_dq_pin_100_out
  port [:I1, :dram_dq_pin_100_oe] => :I1_dram_dq_pin_100_oe
  port [:I1, :dram_dq_pin_100_invalid] => :I1_dram_dq_pin_100_invalid
  port :I1_dram_dq_pin_99_in => [:I1, :dram_dq_pin_99_in]
  port [:I1, :dram_dq_pin_99_out] => :I1_dram_dq_pin_99_out
  port [:I1, :dram_dq_pin_99_oe] => :I1_dram_dq_pin_99_oe
  port [:I1, :dram_dq_pin_99_invalid] => :I1_dram_dq_pin_99_invalid
  port :I1_dram_dq_pin_98_in => [:I1, :dram_dq_pin_98_in]
  port [:I1, :dram_dq_pin_98_out] => :I1_dram_dq_pin_98_out
  port [:I1, :dram_dq_pin_98_oe] => :I1_dram_dq_pin_98_oe
  port [:I1, :dram_dq_pin_98_invalid] => :I1_dram_dq_pin_98_invalid
  port :I1_dram_dq_pin_97_in => [:I1, :dram_dq_pin_97_in]
  port [:I1, :dram_dq_pin_97_out] => :I1_dram_dq_pin_97_out
  port [:I1, :dram_dq_pin_97_oe] => :I1_dram_dq_pin_97_oe
  port [:I1, :dram_dq_pin_97_invalid] => :I1_dram_dq_pin_97_invalid
  port :I1_dram_dq_pin_96_in => [:I1, :dram_dq_pin_96_in]
  port [:I1, :dram_dq_pin_96_out] => :I1_dram_dq_pin_96_out
  port [:I1, :dram_dq_pin_96_oe] => :I1_dram_dq_pin_96_oe
  port [:I1, :dram_dq_pin_96_invalid] => :I1_dram_dq_pin_96_invalid
  port :cbu_l => [:I1, :cbu_i_l]
  port :I1_dram_io_data_out_pin_287 => [:I1, :dram_io_data_out_pin_287]
  port :I1_dram_io_data_out_pin_286 => [:I1, :dram_io_data_out_pin_286]
  port :I1_dram_io_data_out_pin_285 => [:I1, :dram_io_data_out_pin_285]
  port :I1_dram_io_data_out_pin_284 => [:I1, :dram_io_data_out_pin_284]
  port :I1_dram_io_data_out_pin_283 => [:I1, :dram_io_data_out_pin_283]
  port :I1_dram_io_data_out_pin_282 => [:I1, :dram_io_data_out_pin_282]
  port :I1_dram_io_data_out_pin_281 => [:I1, :dram_io_data_out_pin_281]
  port :I1_dram_io_data_out_pin_280 => [:I1, :dram_io_data_out_pin_280]
  port :I1_dram_io_data_out_pin_143 => [:I1, :dram_io_data_out_pin_143]
  port :I1_dram_io_data_out_pin_142 => [:I1, :dram_io_data_out_pin_142]
  port :I1_dram_io_data_out_pin_141 => [:I1, :dram_io_data_out_pin_141]
  port :I1_dram_io_data_out_pin_140 => [:I1, :dram_io_data_out_pin_140]
  port :I1_dram_io_data_out_pin_139 => [:I1, :dram_io_data_out_pin_139]
  port :I1_dram_io_data_out_pin_138 => [:I1, :dram_io_data_out_pin_138]
  port :I1_dram_io_data_out_pin_137 => [:I1, :dram_io_data_out_pin_137]
  port :I1_dram_io_data_out_pin_136 => [:I1, :dram_io_data_out_pin_136]
  port [:I1, :io_dram_ecc_in_pin_31] => :I1_io_dram_ecc_in_pin_31
  port [:I1, :io_dram_ecc_in_pin_30] => :I1_io_dram_ecc_in_pin_30
  port [:I1, :io_dram_ecc_in_pin_29] => :I1_io_dram_ecc_in_pin_29
  port [:I1, :io_dram_ecc_in_pin_28] => :I1_io_dram_ecc_in_pin_28
  port [:I1, :io_dram_ecc_in_pin_27] => :I1_io_dram_ecc_in_pin_27
  port [:I1, :io_dram_ecc_in_pin_26] => :I1_io_dram_ecc_in_pin_26
  port [:I1, :io_dram_ecc_in_pin_25] => :I1_io_dram_ecc_in_pin_25
  port [:I1, :io_dram_ecc_in_pin_24] => :I1_io_dram_ecc_in_pin_24
  port [:I1, :io_dram_ecc_in_pin_15] => :I1_io_dram_ecc_in_pin_15
  port [:I1, :io_dram_ecc_in_pin_14] => :I1_io_dram_ecc_in_pin_14
  port [:I1, :io_dram_ecc_in_pin_13] => :I1_io_dram_ecc_in_pin_13
  port [:I1, :io_dram_ecc_in_pin_12] => :I1_io_dram_ecc_in_pin_12
  port [:I1, :io_dram_ecc_in_pin_11] => :I1_io_dram_ecc_in_pin_11
  port [:I1, :io_dram_ecc_in_pin_10] => :I1_io_dram_ecc_in_pin_10
  port [:I1, :io_dram_ecc_in_pin_9] => :I1_io_dram_ecc_in_pin_9
  port [:I1, :io_dram_ecc_in_pin_8] => :I1_io_dram_ecc_in_pin_8
  port :I1_dram_cb_in => [:I1, :dram_cb_in]
  port [:I1, :dram_cb_out] => :I1_dram_cb_out
  port [:I1, :dram_cb_oe] => :I1_dram_cb_oe
  port [:I1, :dram_cb_invalid] => :I1_dram_cb_invalid
  port :I1_dram_io_data_out_pin_127 => [:I1, :dram_io_data_out_pin_127]
  port :I1_dram_io_data_out_pin_126 => [:I1, :dram_io_data_out_pin_126]
  port :I1_dram_io_data_out_pin_125 => [:I1, :dram_io_data_out_pin_125]
  port :I1_dram_io_data_out_pin_124 => [:I1, :dram_io_data_out_pin_124]
  port :I1_dram_io_data_out_pin_123 => [:I1, :dram_io_data_out_pin_123]
  port :I1_dram_io_data_out_pin_122 => [:I1, :dram_io_data_out_pin_122]
  port :I1_dram_io_data_out_pin_121 => [:I1, :dram_io_data_out_pin_121]
  port :I1_dram_io_data_out_pin_120 => [:I1, :dram_io_data_out_pin_120]
  port :I1_dram_io_data_out_pin_119 => [:I1, :dram_io_data_out_pin_119]
  port :I1_dram_io_data_out_pin_118 => [:I1, :dram_io_data_out_pin_118]
  port :I1_dram_io_data_out_pin_117 => [:I1, :dram_io_data_out_pin_117]
  port :I1_dram_io_data_out_pin_116 => [:I1, :dram_io_data_out_pin_116]
  port :I1_dram_io_data_out_pin_115 => [:I1, :dram_io_data_out_pin_115]
  port :I1_dram_io_data_out_pin_114 => [:I1, :dram_io_data_out_pin_114]
  port :I1_dram_io_data_out_pin_113 => [:I1, :dram_io_data_out_pin_113]
  port :I1_dram_io_data_out_pin_112 => [:I1, :dram_io_data_out_pin_112]
  port :I1_dram_io_data_out_pin_111 => [:I1, :dram_io_data_out_pin_111]
  port :I1_dram_io_data_out_pin_110 => [:I1, :dram_io_data_out_pin_110]
  port :I1_dram_io_data_out_pin_109 => [:I1, :dram_io_data_out_pin_109]
  port :I1_dram_io_data_out_pin_108 => [:I1, :dram_io_data_out_pin_108]
  port :I1_dram_io_data_out_pin_107 => [:I1, :dram_io_data_out_pin_107]
  port :I1_dram_io_data_out_pin_106 => [:I1, :dram_io_data_out_pin_106]
  port :I1_dram_io_data_out_pin_105 => [:I1, :dram_io_data_out_pin_105]
  port :I1_dram_io_data_out_pin_104 => [:I1, :dram_io_data_out_pin_104]
  port :I1_dram_io_data_out_pin_103 => [:I1, :dram_io_data_out_pin_103]
  port :I1_dram_io_data_out_pin_102 => [:I1, :dram_io_data_out_pin_102]
  port :I1_dram_io_data_out_pin_101 => [:I1, :dram_io_data_out_pin_101]
  port :I1_dram_io_data_out_pin_100 => [:I1, :dram_io_data_out_pin_100]
  port :I1_dram_io_data_out_pin_99 => [:I1, :dram_io_data_out_pin_99]
  port :I1_dram_io_data_out_pin_98 => [:I1, :dram_io_data_out_pin_98]
  port :I1_dram_io_data_out_pin_97 => [:I1, :dram_io_data_out_pin_97]
  port :I1_dram_io_data_out_pin_96 => [:I1, :dram_io_data_out_pin_96]
  port :pad_neg_cnt => [:I1, :pad_neg_cnt_i_r]
  port [:I1, :io_dram_data_in_pin_191] => :I1_io_dram_data_in_pin_191
  port [:I1, :io_dram_data_in_pin_190] => :I1_io_dram_data_in_pin_190
  port [:I1, :io_dram_data_in_pin_189] => :I1_io_dram_data_in_pin_189
  port [:I1, :io_dram_data_in_pin_188] => :I1_io_dram_data_in_pin_188
  port [:I1, :io_dram_data_in_pin_187] => :I1_io_dram_data_in_pin_187
  port [:I1, :io_dram_data_in_pin_186] => :I1_io_dram_data_in_pin_186
  port [:I1, :io_dram_data_in_pin_185] => :I1_io_dram_data_in_pin_185
  port [:I1, :io_dram_data_in_pin_184] => :I1_io_dram_data_in_pin_184
  port [:I1, :io_dram_data_in_pin_183] => :I1_io_dram_data_in_pin_183
  port [:I1, :io_dram_data_in_pin_182] => :I1_io_dram_data_in_pin_182
  port [:I1, :io_dram_data_in_pin_181] => :I1_io_dram_data_in_pin_181
  port [:I1, :io_dram_data_in_pin_180] => :I1_io_dram_data_in_pin_180
  port [:I1, :io_dram_data_in_pin_179] => :I1_io_dram_data_in_pin_179
  port [:I1, :io_dram_data_in_pin_178] => :I1_io_dram_data_in_pin_178
  port [:I1, :io_dram_data_in_pin_177] => :I1_io_dram_data_in_pin_177
  port [:I1, :io_dram_data_in_pin_176] => :I1_io_dram_data_in_pin_176
  port [:I1, :io_dram_data_in_pin_175] => :I1_io_dram_data_in_pin_175
  port [:I1, :io_dram_data_in_pin_174] => :I1_io_dram_data_in_pin_174
  port [:I1, :io_dram_data_in_pin_173] => :I1_io_dram_data_in_pin_173
  port [:I1, :io_dram_data_in_pin_172] => :I1_io_dram_data_in_pin_172
  port [:I1, :io_dram_data_in_pin_171] => :I1_io_dram_data_in_pin_171
  port [:I1, :io_dram_data_in_pin_170] => :I1_io_dram_data_in_pin_170
  port [:I1, :io_dram_data_in_pin_169] => :I1_io_dram_data_in_pin_169
  port [:I1, :io_dram_data_in_pin_168] => :I1_io_dram_data_in_pin_168
  port [:I1, :io_dram_data_in_pin_167] => :I1_io_dram_data_in_pin_167
  port [:I1, :io_dram_data_in_pin_166] => :I1_io_dram_data_in_pin_166
  port [:I1, :io_dram_data_in_pin_165] => :I1_io_dram_data_in_pin_165
  port [:I1, :io_dram_data_in_pin_164] => :I1_io_dram_data_in_pin_164
  port [:I1, :io_dram_data_in_pin_163] => :I1_io_dram_data_in_pin_163
  port [:I1, :io_dram_data_in_pin_162] => :I1_io_dram_data_in_pin_162
  port [:I1, :io_dram_data_in_pin_161] => :I1_io_dram_data_in_pin_161
  port [:I1, :io_dram_data_in_pin_160] => :I1_io_dram_data_in_pin_160
  port :rst_l => [:I1, :rst_l_i_r]
  port :dram_arst_l => [:I1, :arst_l_i_r]
  port [:I1, :io_dram_data_in_pin_127] => :I1_io_dram_data_in_pin_127
  port [:I1, :io_dram_data_in_pin_126] => :I1_io_dram_data_in_pin_126
  port [:I1, :io_dram_data_in_pin_125] => :I1_io_dram_data_in_pin_125
  port [:I1, :io_dram_data_in_pin_124] => :I1_io_dram_data_in_pin_124
  port [:I1, :io_dram_data_in_pin_123] => :I1_io_dram_data_in_pin_123
  port [:I1, :io_dram_data_in_pin_122] => :I1_io_dram_data_in_pin_122
  port [:I1, :io_dram_data_in_pin_121] => :I1_io_dram_data_in_pin_121
  port [:I1, :io_dram_data_in_pin_120] => :I1_io_dram_data_in_pin_120
  port [:I1, :io_dram_data_in_pin_119] => :I1_io_dram_data_in_pin_119
  port [:I1, :io_dram_data_in_pin_118] => :I1_io_dram_data_in_pin_118
  port [:I1, :io_dram_data_in_pin_117] => :I1_io_dram_data_in_pin_117
  port [:I1, :io_dram_data_in_pin_116] => :I1_io_dram_data_in_pin_116
  port [:I1, :io_dram_data_in_pin_115] => :I1_io_dram_data_in_pin_115
  port [:I1, :io_dram_data_in_pin_114] => :I1_io_dram_data_in_pin_114
  port [:I1, :io_dram_data_in_pin_113] => :I1_io_dram_data_in_pin_113
  port [:I1, :io_dram_data_in_pin_112] => :I1_io_dram_data_in_pin_112
  port [:I1, :io_dram_data_in_pin_111] => :I1_io_dram_data_in_pin_111
  port [:I1, :io_dram_data_in_pin_110] => :I1_io_dram_data_in_pin_110
  port [:I1, :io_dram_data_in_pin_109] => :I1_io_dram_data_in_pin_109
  port [:I1, :io_dram_data_in_pin_108] => :I1_io_dram_data_in_pin_108
  port [:I1, :io_dram_data_in_pin_107] => :I1_io_dram_data_in_pin_107
  port [:I1, :io_dram_data_in_pin_106] => :I1_io_dram_data_in_pin_106
  port [:I1, :io_dram_data_in_pin_105] => :I1_io_dram_data_in_pin_105
  port [:I1, :io_dram_data_in_pin_104] => :I1_io_dram_data_in_pin_104
  port [:I1, :io_dram_data_in_pin_103] => :I1_io_dram_data_in_pin_103
  port [:I1, :io_dram_data_in_pin_102] => :I1_io_dram_data_in_pin_102
  port [:I1, :io_dram_data_in_pin_101] => :I1_io_dram_data_in_pin_101
  port [:I1, :io_dram_data_in_pin_100] => :I1_io_dram_data_in_pin_100
  port [:I1, :io_dram_data_in_pin_99] => :I1_io_dram_data_in_pin_99
  port [:I1, :io_dram_data_in_pin_98] => :I1_io_dram_data_in_pin_98
  port [:I1, :io_dram_data_in_pin_97] => :I1_io_dram_data_in_pin_97
  port [:I1, :io_dram_data_in_pin_96] => :I1_io_dram_data_in_pin_96
  port :plogic_clk_so1_pad_si2 => [:I1, :pad_clk_si]
  port :dram_ras_l => [:I1, :dram_ras_l_in]
  port [:I1, :dram_ras_l_out] => :dram_ras_l_out
  port [:I1, :dram_ras_l_oe] => :dram_ras_l_oe
  port [:I1, :dram_ras_l_invalid] => :dram_ras_l_invalid
  port :dram_io_pad_enable => [:I1, :dram_io_pad_enable_i_r]
  port :I1_dram_io_data_out_pin_271 => [:I1, :dram_io_data_out_pin_271]
  port :I1_dram_io_data_out_pin_270 => [:I1, :dram_io_data_out_pin_270]
  port :I1_dram_io_data_out_pin_269 => [:I1, :dram_io_data_out_pin_269]
  port :I1_dram_io_data_out_pin_268 => [:I1, :dram_io_data_out_pin_268]
  port :I1_dram_io_data_out_pin_267 => [:I1, :dram_io_data_out_pin_267]
  port :I1_dram_io_data_out_pin_266 => [:I1, :dram_io_data_out_pin_266]
  port :I1_dram_io_data_out_pin_265 => [:I1, :dram_io_data_out_pin_265]
  port :I1_dram_io_data_out_pin_264 => [:I1, :dram_io_data_out_pin_264]
  port :I1_dram_io_data_out_pin_263 => [:I1, :dram_io_data_out_pin_263]
  port :I1_dram_io_data_out_pin_262 => [:I1, :dram_io_data_out_pin_262]
  port :I1_dram_io_data_out_pin_261 => [:I1, :dram_io_data_out_pin_261]
  port :I1_dram_io_data_out_pin_260 => [:I1, :dram_io_data_out_pin_260]
  port :I1_dram_io_data_out_pin_259 => [:I1, :dram_io_data_out_pin_259]
  port :I1_dram_io_data_out_pin_258 => [:I1, :dram_io_data_out_pin_258]
  port :I1_dram_io_data_out_pin_257 => [:I1, :dram_io_data_out_pin_257]
  port :I1_dram_io_data_out_pin_256 => [:I1, :dram_io_data_out_pin_256]
  port :I1_dram_io_data_out_pin_255 => [:I1, :dram_io_data_out_pin_255]
  port :I1_dram_io_data_out_pin_254 => [:I1, :dram_io_data_out_pin_254]
  port :I1_dram_io_data_out_pin_253 => [:I1, :dram_io_data_out_pin_253]
  port :I1_dram_io_data_out_pin_252 => [:I1, :dram_io_data_out_pin_252]
  port :I1_dram_io_data_out_pin_251 => [:I1, :dram_io_data_out_pin_251]
  port :I1_dram_io_data_out_pin_250 => [:I1, :dram_io_data_out_pin_250]
  port :I1_dram_io_data_out_pin_249 => [:I1, :dram_io_data_out_pin_249]
  port :I1_dram_io_data_out_pin_248 => [:I1, :dram_io_data_out_pin_248]
  port :I1_dram_io_data_out_pin_247 => [:I1, :dram_io_data_out_pin_247]
  port :I1_dram_io_data_out_pin_246 => [:I1, :dram_io_data_out_pin_246]
  port :I1_dram_io_data_out_pin_245 => [:I1, :dram_io_data_out_pin_245]
  port :I1_dram_io_data_out_pin_244 => [:I1, :dram_io_data_out_pin_244]
  port :I1_dram_io_data_out_pin_243 => [:I1, :dram_io_data_out_pin_243]
  port :I1_dram_io_data_out_pin_242 => [:I1, :dram_io_data_out_pin_242]
  port :I1_dram_io_data_out_pin_241 => [:I1, :dram_io_data_out_pin_241]
  port :I1_dram_io_data_out_pin_240 => [:I1, :dram_io_data_out_pin_240]
  port :net0249 => [:I1, :mode_ctrl_i_l]
  port :I1_dram_dqs_pin_7_in => [:I1, :dram_dqs_pin_7_in]
  port [:I1, :dram_dqs_pin_7_out] => :I1_dram_dqs_pin_7_out
  port [:I1, :dram_dqs_pin_7_oe] => :I1_dram_dqs_pin_7_oe
  port [:I1, :dram_dqs_pin_7_invalid] => :I1_dram_dqs_pin_7_invalid
  port [:I1, :dram_dqs_pin_7_delay_src] => :I1_dram_dqs_pin_7_delay_src
  port :I1_dram_dqs_pin_7_delayed => [:I1, :dram_dqs_pin_7_delayed]
  port :I1_dram_dqs_pin_6_in => [:I1, :dram_dqs_pin_6_in]
  port [:I1, :dram_dqs_pin_6_out] => :I1_dram_dqs_pin_6_out
  port [:I1, :dram_dqs_pin_6_oe] => :I1_dram_dqs_pin_6_oe
  port [:I1, :dram_dqs_pin_6_invalid] => :I1_dram_dqs_pin_6_invalid
  port [:I1, :dram_dqs_pin_6_delay_src] => :I1_dram_dqs_pin_6_delay_src
  port :I1_dram_dqs_pin_6_delayed => [:I1, :dram_dqs_pin_6_delayed]
  port :I1_dram_dqs_pin_5_in => [:I1, :dram_dqs_pin_5_in]
  port [:I1, :dram_dqs_pin_5_out] => :I1_dram_dqs_pin_5_out
  port [:I1, :dram_dqs_pin_5_oe] => :I1_dram_dqs_pin_5_oe
  port [:I1, :dram_dqs_pin_5_invalid] => :I1_dram_dqs_pin_5_invalid
  port [:I1, :dram_dqs_pin_5_delay_src] => :I1_dram_dqs_pin_5_delay_src
  port :I1_dram_dqs_pin_5_delayed => [:I1, :dram_dqs_pin_5_delayed]
  port :I1_dram_dqs_pin_4_in => [:I1, :dram_dqs_pin_4_in]
  port [:I1, :dram_dqs_pin_4_out] => :I1_dram_dqs_pin_4_out
  port [:I1, :dram_dqs_pin_4_oe] => :I1_dram_dqs_pin_4_oe
  port [:I1, :dram_dqs_pin_4_invalid] => :I1_dram_dqs_pin_4_invalid
  port [:I1, :dram_dqs_pin_4_delay_src] => :I1_dram_dqs_pin_4_delay_src
  port :I1_dram_dqs_pin_4_delayed => [:I1, :dram_dqs_pin_4_delayed]
  port :bso0_bsi1 => [:I1, :bsi]
  port [:I1, :bso] => :bso_pre_latch
  port :I1_dram_io_bank => [:I1, :dram_io_bank]
  port :I1_dram_addr_in => [:I1, :dram_addr_in]
  port [:I1, :dram_addr_out] => :I1_dram_addr_out
  port [:I1, :dram_addr_oe] => :I1_dram_addr_oe
  port [:I1, :dram_addr_invalid] => :I1_dram_addr_invalid
  port :burst_length_four => [:I1, :burst_length_four_i_r]
  port :lpf_code => [:I1, :lpf_code_i_r]
  port :strobe => [:I1, :strobe_i_r]
  port :net0254 => [:I1, :update_dr_i_l]
  port :net0247 => [:I1, :hiz_n_i_l]
  port :net0241 => [:I1, :clock_dr_i_l]
  port :net0253 => [:I1, :shift_dr_i_l]
  port :se => [:I1, :se_i_l]
  port [:I1, :pad_clk_so] => :pad_clk_so
  port :cbd_l => [:I1, :cbd_i_l]
  port :I1_dram_io_ptr_clk_inv_i_r => [:I1, :dram_io_ptr_clk_inv_i_r]
  port :dram_io_ras_l => [:I1, :dram_io_ras_l]
  port :dram_io_cs_l => [:I1, :dram_io_cs_l]
  port :I1_dram_ba_in => [:I1, :dram_ba_in]
  port [:I1, :dram_ba_out] => :I1_dram_ba_out
  port [:I1, :dram_ba_oe] => :I1_dram_ba_oe
  port [:I1, :dram_ba_invalid] => :I1_dram_ba_invalid
  port :I1_dram_dq_pin_63_in => [:I1, :dram_dq_pin_63_in]
  port [:I1, :dram_dq_pin_63_out] => :I1_dram_dq_pin_63_out
  port [:I1, :dram_dq_pin_63_oe] => :I1_dram_dq_pin_63_oe
  port [:I1, :dram_dq_pin_63_invalid] => :I1_dram_dq_pin_63_invalid
  port :I1_dram_dq_pin_62_in => [:I1, :dram_dq_pin_62_in]
  port [:I1, :dram_dq_pin_62_out] => :I1_dram_dq_pin_62_out
  port [:I1, :dram_dq_pin_62_oe] => :I1_dram_dq_pin_62_oe
  port [:I1, :dram_dq_pin_62_invalid] => :I1_dram_dq_pin_62_invalid
  port :I1_dram_dq_pin_61_in => [:I1, :dram_dq_pin_61_in]
  port [:I1, :dram_dq_pin_61_out] => :I1_dram_dq_pin_61_out
  port [:I1, :dram_dq_pin_61_oe] => :I1_dram_dq_pin_61_oe
  port [:I1, :dram_dq_pin_61_invalid] => :I1_dram_dq_pin_61_invalid
  port :I1_dram_dq_pin_60_in => [:I1, :dram_dq_pin_60_in]
  port [:I1, :dram_dq_pin_60_out] => :I1_dram_dq_pin_60_out
  port [:I1, :dram_dq_pin_60_oe] => :I1_dram_dq_pin_60_oe
  port [:I1, :dram_dq_pin_60_invalid] => :I1_dram_dq_pin_60_invalid
  port :I1_dram_dq_pin_59_in => [:I1, :dram_dq_pin_59_in]
  port [:I1, :dram_dq_pin_59_out] => :I1_dram_dq_pin_59_out
  port [:I1, :dram_dq_pin_59_oe] => :I1_dram_dq_pin_59_oe
  port [:I1, :dram_dq_pin_59_invalid] => :I1_dram_dq_pin_59_invalid
  port :I1_dram_dq_pin_58_in => [:I1, :dram_dq_pin_58_in]
  port [:I1, :dram_dq_pin_58_out] => :I1_dram_dq_pin_58_out
  port [:I1, :dram_dq_pin_58_oe] => :I1_dram_dq_pin_58_oe
  port [:I1, :dram_dq_pin_58_invalid] => :I1_dram_dq_pin_58_invalid
  port :I1_dram_dq_pin_57_in => [:I1, :dram_dq_pin_57_in]
  port [:I1, :dram_dq_pin_57_out] => :I1_dram_dq_pin_57_out
  port [:I1, :dram_dq_pin_57_oe] => :I1_dram_dq_pin_57_oe
  port [:I1, :dram_dq_pin_57_invalid] => :I1_dram_dq_pin_57_invalid
  port :I1_dram_dq_pin_56_in => [:I1, :dram_dq_pin_56_in]
  port [:I1, :dram_dq_pin_56_out] => :I1_dram_dq_pin_56_out
  port [:I1, :dram_dq_pin_56_oe] => :I1_dram_dq_pin_56_oe
  port [:I1, :dram_dq_pin_56_invalid] => :I1_dram_dq_pin_56_invalid
  port :I1_dram_dq_pin_55_in => [:I1, :dram_dq_pin_55_in]
  port [:I1, :dram_dq_pin_55_out] => :I1_dram_dq_pin_55_out
  port [:I1, :dram_dq_pin_55_oe] => :I1_dram_dq_pin_55_oe
  port [:I1, :dram_dq_pin_55_invalid] => :I1_dram_dq_pin_55_invalid
  port :I1_dram_dq_pin_54_in => [:I1, :dram_dq_pin_54_in]
  port [:I1, :dram_dq_pin_54_out] => :I1_dram_dq_pin_54_out
  port [:I1, :dram_dq_pin_54_oe] => :I1_dram_dq_pin_54_oe
  port [:I1, :dram_dq_pin_54_invalid] => :I1_dram_dq_pin_54_invalid
  port :I1_dram_dq_pin_53_in => [:I1, :dram_dq_pin_53_in]
  port [:I1, :dram_dq_pin_53_out] => :I1_dram_dq_pin_53_out
  port [:I1, :dram_dq_pin_53_oe] => :I1_dram_dq_pin_53_oe
  port [:I1, :dram_dq_pin_53_invalid] => :I1_dram_dq_pin_53_invalid
  port :I1_dram_dq_pin_52_in => [:I1, :dram_dq_pin_52_in]
  port [:I1, :dram_dq_pin_52_out] => :I1_dram_dq_pin_52_out
  port [:I1, :dram_dq_pin_52_oe] => :I1_dram_dq_pin_52_oe
  port [:I1, :dram_dq_pin_52_invalid] => :I1_dram_dq_pin_52_invalid
  port :I1_dram_dq_pin_51_in => [:I1, :dram_dq_pin_51_in]
  port [:I1, :dram_dq_pin_51_out] => :I1_dram_dq_pin_51_out
  port [:I1, :dram_dq_pin_51_oe] => :I1_dram_dq_pin_51_oe
  port [:I1, :dram_dq_pin_51_invalid] => :I1_dram_dq_pin_51_invalid
  port :I1_dram_dq_pin_50_in => [:I1, :dram_dq_pin_50_in]
  port [:I1, :dram_dq_pin_50_out] => :I1_dram_dq_pin_50_out
  port [:I1, :dram_dq_pin_50_oe] => :I1_dram_dq_pin_50_oe
  port [:I1, :dram_dq_pin_50_invalid] => :I1_dram_dq_pin_50_invalid
  port :I1_dram_dq_pin_49_in => [:I1, :dram_dq_pin_49_in]
  port [:I1, :dram_dq_pin_49_out] => :I1_dram_dq_pin_49_out
  port [:I1, :dram_dq_pin_49_oe] => :I1_dram_dq_pin_49_oe
  port [:I1, :dram_dq_pin_49_invalid] => :I1_dram_dq_pin_49_invalid
  port :I1_dram_dq_pin_48_in => [:I1, :dram_dq_pin_48_in]
  port [:I1, :dram_dq_pin_48_out] => :I1_dram_dq_pin_48_out
  port [:I1, :dram_dq_pin_48_oe] => :I1_dram_dq_pin_48_oe
  port [:I1, :dram_dq_pin_48_invalid] => :I1_dram_dq_pin_48_invalid
  port :I1_dram_dq_pin_47_in => [:I1, :dram_dq_pin_47_in]
  port [:I1, :dram_dq_pin_47_out] => :I1_dram_dq_pin_47_out
  port [:I1, :dram_dq_pin_47_oe] => :I1_dram_dq_pin_47_oe
  port [:I1, :dram_dq_pin_47_invalid] => :I1_dram_dq_pin_47_invalid
  port :I1_dram_dq_pin_46_in => [:I1, :dram_dq_pin_46_in]
  port [:I1, :dram_dq_pin_46_out] => :I1_dram_dq_pin_46_out
  port [:I1, :dram_dq_pin_46_oe] => :I1_dram_dq_pin_46_oe
  port [:I1, :dram_dq_pin_46_invalid] => :I1_dram_dq_pin_46_invalid
  port :I1_dram_dq_pin_45_in => [:I1, :dram_dq_pin_45_in]
  port [:I1, :dram_dq_pin_45_out] => :I1_dram_dq_pin_45_out
  port [:I1, :dram_dq_pin_45_oe] => :I1_dram_dq_pin_45_oe
  port [:I1, :dram_dq_pin_45_invalid] => :I1_dram_dq_pin_45_invalid
  port :I1_dram_dq_pin_44_in => [:I1, :dram_dq_pin_44_in]
  port [:I1, :dram_dq_pin_44_out] => :I1_dram_dq_pin_44_out
  port [:I1, :dram_dq_pin_44_oe] => :I1_dram_dq_pin_44_oe
  port [:I1, :dram_dq_pin_44_invalid] => :I1_dram_dq_pin_44_invalid
  port :I1_dram_dq_pin_43_in => [:I1, :dram_dq_pin_43_in]
  port [:I1, :dram_dq_pin_43_out] => :I1_dram_dq_pin_43_out
  port [:I1, :dram_dq_pin_43_oe] => :I1_dram_dq_pin_43_oe
  port [:I1, :dram_dq_pin_43_invalid] => :I1_dram_dq_pin_43_invalid
  port :I1_dram_dq_pin_42_in => [:I1, :dram_dq_pin_42_in]
  port [:I1, :dram_dq_pin_42_out] => :I1_dram_dq_pin_42_out
  port [:I1, :dram_dq_pin_42_oe] => :I1_dram_dq_pin_42_oe
  port [:I1, :dram_dq_pin_42_invalid] => :I1_dram_dq_pin_42_invalid
  port :I1_dram_dq_pin_41_in => [:I1, :dram_dq_pin_41_in]
  port [:I1, :dram_dq_pin_41_out] => :I1_dram_dq_pin_41_out
  port [:I1, :dram_dq_pin_41_oe] => :I1_dram_dq_pin_41_oe
  port [:I1, :dram_dq_pin_41_invalid] => :I1_dram_dq_pin_41_invalid
  port :I1_dram_dq_pin_40_in => [:I1, :dram_dq_pin_40_in]
  port [:I1, :dram_dq_pin_40_out] => :I1_dram_dq_pin_40_out
  port [:I1, :dram_dq_pin_40_oe] => :I1_dram_dq_pin_40_oe
  port [:I1, :dram_dq_pin_40_invalid] => :I1_dram_dq_pin_40_invalid
  port :I1_dram_dq_pin_39_in => [:I1, :dram_dq_pin_39_in]
  port [:I1, :dram_dq_pin_39_out] => :I1_dram_dq_pin_39_out
  port [:I1, :dram_dq_pin_39_oe] => :I1_dram_dq_pin_39_oe
  port [:I1, :dram_dq_pin_39_invalid] => :I1_dram_dq_pin_39_invalid
  port :I1_dram_dq_pin_38_in => [:I1, :dram_dq_pin_38_in]
  port [:I1, :dram_dq_pin_38_out] => :I1_dram_dq_pin_38_out
  port [:I1, :dram_dq_pin_38_oe] => :I1_dram_dq_pin_38_oe
  port [:I1, :dram_dq_pin_38_invalid] => :I1_dram_dq_pin_38_invalid
  port :I1_dram_dq_pin_37_in => [:I1, :dram_dq_pin_37_in]
  port [:I1, :dram_dq_pin_37_out] => :I1_dram_dq_pin_37_out
  port [:I1, :dram_dq_pin_37_oe] => :I1_dram_dq_pin_37_oe
  port [:I1, :dram_dq_pin_37_invalid] => :I1_dram_dq_pin_37_invalid
  port :I1_dram_dq_pin_36_in => [:I1, :dram_dq_pin_36_in]
  port [:I1, :dram_dq_pin_36_out] => :I1_dram_dq_pin_36_out
  port [:I1, :dram_dq_pin_36_oe] => :I1_dram_dq_pin_36_oe
  port [:I1, :dram_dq_pin_36_invalid] => :I1_dram_dq_pin_36_invalid
  port :I1_dram_dq_pin_35_in => [:I1, :dram_dq_pin_35_in]
  port [:I1, :dram_dq_pin_35_out] => :I1_dram_dq_pin_35_out
  port [:I1, :dram_dq_pin_35_oe] => :I1_dram_dq_pin_35_oe
  port [:I1, :dram_dq_pin_35_invalid] => :I1_dram_dq_pin_35_invalid
  port :I1_dram_dq_pin_34_in => [:I1, :dram_dq_pin_34_in]
  port [:I1, :dram_dq_pin_34_out] => :I1_dram_dq_pin_34_out
  port [:I1, :dram_dq_pin_34_oe] => :I1_dram_dq_pin_34_oe
  port [:I1, :dram_dq_pin_34_invalid] => :I1_dram_dq_pin_34_invalid
  port :I1_dram_dq_pin_33_in => [:I1, :dram_dq_pin_33_in]
  port [:I1, :dram_dq_pin_33_out] => :I1_dram_dq_pin_33_out
  port [:I1, :dram_dq_pin_33_oe] => :I1_dram_dq_pin_33_oe
  port [:I1, :dram_dq_pin_33_invalid] => :I1_dram_dq_pin_33_invalid
  port :I1_dram_dq_pin_32_in => [:I1, :dram_dq_pin_32_in]
  port [:I1, :dram_dq_pin_32_out] => :I1_dram_dq_pin_32_out
  port [:I1, :dram_dq_pin_32_oe] => :I1_dram_dq_pin_32_oe
  port [:I1, :dram_dq_pin_32_invalid] => :I1_dram_dq_pin_32_invalid
  port :I1_dram_dqs_pin_35_in => [:I1, :dram_dqs_pin_35_in]
  port [:I1, :dram_dqs_pin_35_out] => :I1_dram_dqs_pin_35_out
  port [:I1, :dram_dqs_pin_35_oe] => :I1_dram_dqs_pin_35_oe
  port [:I1, :dram_dqs_pin_35_invalid] => :I1_dram_dqs_pin_35_invalid
  port [:I1, :dram_dqs_pin_35_delay_src] => :I1_dram_dqs_pin_35_delay_src
  port :I1_dram_dqs_pin_35_delayed => [:I1, :dram_dqs_pin_35_delayed]
  port :I1_dram_dqs_pin_34_in => [:I1, :dram_dqs_pin_34_in]
  port [:I1, :dram_dqs_pin_34_out] => :I1_dram_dqs_pin_34_out
  port [:I1, :dram_dqs_pin_34_oe] => :I1_dram_dqs_pin_34_oe
  port [:I1, :dram_dqs_pin_34_invalid] => :I1_dram_dqs_pin_34_invalid
  port [:I1, :dram_dqs_pin_34_delay_src] => :I1_dram_dqs_pin_34_delay_src
  port :I1_dram_dqs_pin_34_delayed => [:I1, :dram_dqs_pin_34_delayed]
  port :I1_dram_dqs_pin_33_in => [:I1, :dram_dqs_pin_33_in]
  port [:I1, :dram_dqs_pin_33_out] => :I1_dram_dqs_pin_33_out
  port [:I1, :dram_dqs_pin_33_oe] => :I1_dram_dqs_pin_33_oe
  port [:I1, :dram_dqs_pin_33_invalid] => :I1_dram_dqs_pin_33_invalid
  port [:I1, :dram_dqs_pin_33_delay_src] => :I1_dram_dqs_pin_33_delay_src
  port :I1_dram_dqs_pin_33_delayed => [:I1, :dram_dqs_pin_33_delayed]
  port :I1_dram_dqs_pin_32_in => [:I1, :dram_dqs_pin_32_in]
  port [:I1, :dram_dqs_pin_32_out] => :I1_dram_dqs_pin_32_out
  port [:I1, :dram_dqs_pin_32_oe] => :I1_dram_dqs_pin_32_oe
  port [:I1, :dram_dqs_pin_32_invalid] => :I1_dram_dqs_pin_32_invalid
  port [:I1, :dram_dqs_pin_32_delay_src] => :I1_dram_dqs_pin_32_delay_src
  port :I1_dram_dqs_pin_32_delayed => [:I1, :dram_dqs_pin_32_delayed]
  port :I1_dram_dqs_pin_31_in => [:I1, :dram_dqs_pin_31_in]
  port [:I1, :dram_dqs_pin_31_out] => :I1_dram_dqs_pin_31_out
  port [:I1, :dram_dqs_pin_31_oe] => :I1_dram_dqs_pin_31_oe
  port [:I1, :dram_dqs_pin_31_invalid] => :I1_dram_dqs_pin_31_invalid
  port [:I1, :dram_dqs_pin_31_delay_src] => :I1_dram_dqs_pin_31_delay_src
  port :I1_dram_dqs_pin_31_delayed => [:I1, :dram_dqs_pin_31_delayed]
  port :I1_dram_io_addr => [:I1, :dram_io_addr]
  port :I1_dram_dqs_pin_16_in => [:I1, :dram_dqs_pin_16_in]
  port [:I1, :dram_dqs_pin_16_out] => :I1_dram_dqs_pin_16_out
  port [:I1, :dram_dqs_pin_16_oe] => :I1_dram_dqs_pin_16_oe
  port [:I1, :dram_dqs_pin_16_invalid] => :I1_dram_dqs_pin_16_invalid
  port [:I1, :dram_dqs_pin_16_delay_src] => :I1_dram_dqs_pin_16_delay_src
  port :I1_dram_dqs_pin_16_delayed => [:I1, :dram_dqs_pin_16_delayed]
  port :I1_dram_dqs_pin_15_in => [:I1, :dram_dqs_pin_15_in]
  port [:I1, :dram_dqs_pin_15_out] => :I1_dram_dqs_pin_15_out
  port [:I1, :dram_dqs_pin_15_oe] => :I1_dram_dqs_pin_15_oe
  port [:I1, :dram_dqs_pin_15_invalid] => :I1_dram_dqs_pin_15_invalid
  port [:I1, :dram_dqs_pin_15_delay_src] => :I1_dram_dqs_pin_15_delay_src
  port :I1_dram_dqs_pin_15_delayed => [:I1, :dram_dqs_pin_15_delayed]
  port :I1_dram_dqs_pin_14_in => [:I1, :dram_dqs_pin_14_in]
  port [:I1, :dram_dqs_pin_14_out] => :I1_dram_dqs_pin_14_out
  port [:I1, :dram_dqs_pin_14_oe] => :I1_dram_dqs_pin_14_oe
  port [:I1, :dram_dqs_pin_14_invalid] => :I1_dram_dqs_pin_14_invalid
  port [:I1, :dram_dqs_pin_14_delay_src] => :I1_dram_dqs_pin_14_delay_src
  port :I1_dram_dqs_pin_14_delayed => [:I1, :dram_dqs_pin_14_delayed]
  port :I1_dram_dqs_pin_13_in => [:I1, :dram_dqs_pin_13_in]
  port [:I1, :dram_dqs_pin_13_out] => :I1_dram_dqs_pin_13_out
  port [:I1, :dram_dqs_pin_13_oe] => :I1_dram_dqs_pin_13_oe
  port [:I1, :dram_dqs_pin_13_invalid] => :I1_dram_dqs_pin_13_invalid
  port [:I1, :dram_dqs_pin_13_delay_src] => :I1_dram_dqs_pin_13_delay_src
  port :I1_dram_dqs_pin_13_delayed => [:I1, :dram_dqs_pin_13_delayed]
  port :I1_dram_dqs_pin_26_in => [:I1, :dram_dqs_pin_26_in]
  port [:I1, :dram_dqs_pin_26_out] => :I1_dram_dqs_pin_26_out
  port [:I1, :dram_dqs_pin_26_oe] => :I1_dram_dqs_pin_26_oe
  port [:I1, :dram_dqs_pin_26_invalid] => :I1_dram_dqs_pin_26_invalid
  port [:I1, :dram_dqs_pin_26_delay_src] => :I1_dram_dqs_pin_26_delay_src
  port :I1_dram_dqs_pin_26_delayed => [:I1, :dram_dqs_pin_26_delayed]
  port :I1_dram_dqs_pin_25_in => [:I1, :dram_dqs_pin_25_in]
  port [:I1, :dram_dqs_pin_25_out] => :I1_dram_dqs_pin_25_out
  port [:I1, :dram_dqs_pin_25_oe] => :I1_dram_dqs_pin_25_oe
  port [:I1, :dram_dqs_pin_25_invalid] => :I1_dram_dqs_pin_25_invalid
  port [:I1, :dram_dqs_pin_25_delay_src] => :I1_dram_dqs_pin_25_delay_src
  port :I1_dram_dqs_pin_25_delayed => [:I1, :dram_dqs_pin_25_delayed]
  port :I1_dram_dqs_pin_24_in => [:I1, :dram_dqs_pin_24_in]
  port [:I1, :dram_dqs_pin_24_out] => :I1_dram_dqs_pin_24_out
  port [:I1, :dram_dqs_pin_24_oe] => :I1_dram_dqs_pin_24_oe
  port [:I1, :dram_dqs_pin_24_invalid] => :I1_dram_dqs_pin_24_invalid
  port [:I1, :dram_dqs_pin_24_delay_src] => :I1_dram_dqs_pin_24_delay_src
  port :I1_dram_dqs_pin_24_delayed => [:I1, :dram_dqs_pin_24_delayed]
  port :I1_dram_dqs_pin_23_in => [:I1, :dram_dqs_pin_23_in]
  port [:I1, :dram_dqs_pin_23_out] => :I1_dram_dqs_pin_23_out
  port [:I1, :dram_dqs_pin_23_oe] => :I1_dram_dqs_pin_23_oe
  port [:I1, :dram_dqs_pin_23_invalid] => :I1_dram_dqs_pin_23_invalid
  port [:I1, :dram_dqs_pin_23_delay_src] => :I1_dram_dqs_pin_23_delay_src
  port :I1_dram_dqs_pin_23_delayed => [:I1, :dram_dqs_pin_23_delayed]
  port :I1_dram_dqs_pin_22_in => [:I1, :dram_dqs_pin_22_in]
  port [:I1, :dram_dqs_pin_22_out] => :I1_dram_dqs_pin_22_out
  port [:I1, :dram_dqs_pin_22_oe] => :I1_dram_dqs_pin_22_oe
  port [:I1, :dram_dqs_pin_22_invalid] => :I1_dram_dqs_pin_22_invalid
  port [:I1, :dram_dqs_pin_22_delay_src] => :I1_dram_dqs_pin_22_delay_src
  port :I1_dram_dqs_pin_22_delayed => [:I1, :dram_dqs_pin_22_delayed]
  port :pad_pos_cnt => [:I1, :pad_pos_cnt_i_r]
  port :dram_io_drive_data => [:I1, :dram_io_drive_data_i_r]
  port :net0253 => [:I1, :shift_dr_i_r]
  port [:I1, :bypass_enable_o_r] => :net0196
  port :vdd_h => [:I1, :vdd_h]
  port [:I1, :io_dram_data_in_pin_63] => :I1_io_dram_data_in_pin_63
  port [:I1, :io_dram_data_in_pin_62] => :I1_io_dram_data_in_pin_62
  port [:I1, :io_dram_data_in_pin_61] => :I1_io_dram_data_in_pin_61
  port [:I1, :io_dram_data_in_pin_60] => :I1_io_dram_data_in_pin_60
  port [:I1, :io_dram_data_in_pin_59] => :I1_io_dram_data_in_pin_59
  port [:I1, :io_dram_data_in_pin_58] => :I1_io_dram_data_in_pin_58
  port [:I1, :io_dram_data_in_pin_57] => :I1_io_dram_data_in_pin_57
  port [:I1, :io_dram_data_in_pin_56] => :I1_io_dram_data_in_pin_56
  port [:I1, :io_dram_data_in_pin_55] => :I1_io_dram_data_in_pin_55
  port [:I1, :io_dram_data_in_pin_54] => :I1_io_dram_data_in_pin_54
  port [:I1, :io_dram_data_in_pin_53] => :I1_io_dram_data_in_pin_53
  port [:I1, :io_dram_data_in_pin_52] => :I1_io_dram_data_in_pin_52
  port [:I1, :io_dram_data_in_pin_51] => :I1_io_dram_data_in_pin_51
  port [:I1, :io_dram_data_in_pin_50] => :I1_io_dram_data_in_pin_50
  port [:I1, :io_dram_data_in_pin_49] => :I1_io_dram_data_in_pin_49
  port [:I1, :io_dram_data_in_pin_48] => :I1_io_dram_data_in_pin_48
  port [:I1, :io_dram_data_in_pin_47] => :I1_io_dram_data_in_pin_47
  port [:I1, :io_dram_data_in_pin_46] => :I1_io_dram_data_in_pin_46
  port [:I1, :io_dram_data_in_pin_45] => :I1_io_dram_data_in_pin_45
  port [:I1, :io_dram_data_in_pin_44] => :I1_io_dram_data_in_pin_44
  port [:I1, :io_dram_data_in_pin_43] => :I1_io_dram_data_in_pin_43
  port [:I1, :io_dram_data_in_pin_42] => :I1_io_dram_data_in_pin_42
  port [:I1, :io_dram_data_in_pin_41] => :I1_io_dram_data_in_pin_41
  port [:I1, :io_dram_data_in_pin_40] => :I1_io_dram_data_in_pin_40
  port [:I1, :io_dram_data_in_pin_39] => :I1_io_dram_data_in_pin_39
  port [:I1, :io_dram_data_in_pin_38] => :I1_io_dram_data_in_pin_38
  port [:I1, :io_dram_data_in_pin_37] => :I1_io_dram_data_in_pin_37
  port [:I1, :io_dram_data_in_pin_36] => :I1_io_dram_data_in_pin_36
  port [:I1, :io_dram_data_in_pin_35] => :I1_io_dram_data_in_pin_35
  port [:I1, :io_dram_data_in_pin_34] => :I1_io_dram_data_in_pin_34
  port [:I1, :io_dram_data_in_pin_33] => :I1_io_dram_data_in_pin_33
  port [:I1, :io_dram_data_in_pin_32] => :I1_io_dram_data_in_pin_32
  port :I1_dram_io_data_out_pin_207 => [:I1, :dram_io_data_out_pin_207]
  port :I1_dram_io_data_out_pin_206 => [:I1, :dram_io_data_out_pin_206]
  port :I1_dram_io_data_out_pin_205 => [:I1, :dram_io_data_out_pin_205]
  port :I1_dram_io_data_out_pin_204 => [:I1, :dram_io_data_out_pin_204]
  port :I1_dram_io_data_out_pin_203 => [:I1, :dram_io_data_out_pin_203]
  port :I1_dram_io_data_out_pin_202 => [:I1, :dram_io_data_out_pin_202]
  port :I1_dram_io_data_out_pin_201 => [:I1, :dram_io_data_out_pin_201]
  port :I1_dram_io_data_out_pin_200 => [:I1, :dram_io_data_out_pin_200]
  port :I1_dram_io_data_out_pin_199 => [:I1, :dram_io_data_out_pin_199]
  port :I1_dram_io_data_out_pin_198 => [:I1, :dram_io_data_out_pin_198]
  port :I1_dram_io_data_out_pin_197 => [:I1, :dram_io_data_out_pin_197]
  port :I1_dram_io_data_out_pin_196 => [:I1, :dram_io_data_out_pin_196]
  port :I1_dram_io_data_out_pin_195 => [:I1, :dram_io_data_out_pin_195]
  port :I1_dram_io_data_out_pin_194 => [:I1, :dram_io_data_out_pin_194]
  port :I1_dram_io_data_out_pin_193 => [:I1, :dram_io_data_out_pin_193]
  port :I1_dram_io_data_out_pin_192 => [:I1, :dram_io_data_out_pin_192]
  port :I1_dram_io_data_out_pin_191 => [:I1, :dram_io_data_out_pin_191]
  port :I1_dram_io_data_out_pin_190 => [:I1, :dram_io_data_out_pin_190]
  port :I1_dram_io_data_out_pin_189 => [:I1, :dram_io_data_out_pin_189]
  port :I1_dram_io_data_out_pin_188 => [:I1, :dram_io_data_out_pin_188]
  port :I1_dram_io_data_out_pin_187 => [:I1, :dram_io_data_out_pin_187]
  port :I1_dram_io_data_out_pin_186 => [:I1, :dram_io_data_out_pin_186]
  port :I1_dram_io_data_out_pin_185 => [:I1, :dram_io_data_out_pin_185]
  port :I1_dram_io_data_out_pin_184 => [:I1, :dram_io_data_out_pin_184]
  port :I1_dram_io_data_out_pin_183 => [:I1, :dram_io_data_out_pin_183]
  port :I1_dram_io_data_out_pin_182 => [:I1, :dram_io_data_out_pin_182]
  port :I1_dram_io_data_out_pin_181 => [:I1, :dram_io_data_out_pin_181]
  port :I1_dram_io_data_out_pin_180 => [:I1, :dram_io_data_out_pin_180]
  port :I1_dram_io_data_out_pin_179 => [:I1, :dram_io_data_out_pin_179]
  port :I1_dram_io_data_out_pin_178 => [:I1, :dram_io_data_out_pin_178]
  port :I1_dram_io_data_out_pin_177 => [:I1, :dram_io_data_out_pin_177]
  port :I1_dram_io_data_out_pin_176 => [:I1, :dram_io_data_out_pin_176]

  instance :I9, DramPadLogic
  port [:I9, :pad_logic_clk_so] => :plogic_clk_so1_pad_si2
  port [:I9, :io_dram_data_valid] => :io_dram_data_valid
  port [:I9, :pad_pos_cnt] => :I9_pad_pos_cnt
  port [:I9, :pad_neg_cnt] => :I9_pad_neg_cnt
  port :rst_l => [:I9, :rst_l]
  port :dram_arst_l => [:I9, :arst_l]
  port :net0173 => [:I9, :clk]
  port :pad_clk_so0_plogic_si1 => [:I9, :pad_logic_clk_si]
  port :se => [:I9, :pad_logic_clk_se]
  port :testmode_l => [:I9, :testmode_l]
  port :dram_io_pad_clk_inv => [:I9, :dram_io_pad_clk_inv]
  port :dram_io_pad_enable => [:I9, :dram_io_pad_enable]
  port :burst_length_four => [:I9, :burst_length_four]

  instance :I140, BwU1Buf15x
  port [:I140, :z] => :net0249
  port :mode_ctrl_in => [:I140, :a]

  instance :I141, BwU1Buf15x
  port [:I141, :z] => :net0254
  port :update_dr_in => [:I141, :a]

  instance :I142, BwU1Buf15x
  port [:I142, :z] => :net0253
  port :shift_dr_in => [:I142, :a]

  instance :I143, BwU1Buf15x
  port [:I143, :z] => :net0241
  port :clock_dr_in => [:I143, :a]

  instance :I144, BwU1Buf15x
  port [:I144, :z] => :net0247
  port :hiz_n_in => [:I144, :a]

  instance :I145, BwU1Buf15x
  port [:I145, :z] => :net0213
  port :bypass_enable_in => [:I145, :a]

  instance :I146, BwU1Buf15x
  port [:I146, :z] => :net0212
  port :ps_select_in => [:I146, :a]

  instance :I155, BwU1Buf15x
  port [:I155, :z] => :shift_dr_out
  port :net0304 => [:I155, :a]

  instance :I156, BwU1Buf15x
  port [:I156, :z] => :mode_ctrl_out
  port :net0306 => [:I156, :a]

  instance :I157, BwU1Buf15x
  port [:I157, :z] => :bypass_enable_out
  port :net0301 => [:I157, :a]

  instance :I158, BwU1Buf15x
  port [:I158, :z] => :clock_dr_out
  port :net0303 => [:I158, :a]

  instance :I159, BwU1Buf15x
  port [:I159, :z] => :update_dr_out
  port :net0305 => [:I159, :a]

  instance :I160, BwU1Buf15x
  port [:I160, :z] => :hiz_n_out
  port :net0302 => [:I160, :a]

  instance :I161, BwU1Buf15x
  port [:I161, :z] => :ps_select_out
  port :net0300 => [:I161, :a]

  instance :I172, BwU1Buf5x
  port [:I172, :z] => :net0205
  port :net0316 => [:I172, :a]

  instance :I176, BwIoDdrPvtEnable
  port :cbd => [:I176, :cbd_in]
  port :pad_clk_si => [:I176, :si]
  port :net0205 => [:I176, :en]
  port :rclk => [:I176, :rclk]
  port :se_out => [:I176, :se]
  port :cbu => [:I176, :cbu_in]
  port [:I176, :cbu_out] => :I176_cbu_out
  port [:I176, :cbd_out] => :I176_cbd_out
  port [:I176, :so] => :pvt_so_top_si

  instance :I177, BwIoDdrVrefLogic
  port :I177_a => [:I177, :a]
  port [:I177, :vrefcode] => :I177_vrefcode
  port :I177_c => [:I177, :c]
  port :I177_b => [:I177, :b]
  port :vdd_h => [:I177, :vdd18]

  instance :I124, BwU1Ckbuf6x
  port [:I124, :clk] => :net0173
  port :rclk => [:I124, :rclk]

  instance :lockup_latch, BwU1Scanl2x
  port [:lockup_latch, :so] => :bso
  port :bso_pre_latch => [:lockup_latch, :sd]
  port :clock_dr_in => [:lockup_latch, :ck]

  behavior do
    spare_ddr_pin <= spare_ddr_pin_in
    dram_dq <= dram_dq_in
    dram_addr <= dram_addr_in
    dram_cb <= dram_cb_in
    dram_dqs <= dram_dqs_in
    dram_ba <= dram_ba_in
    dram_ck_n <= dram_ck_n_in
    dram_ck_p <= dram_ck_p_in
    dram_cs_l <= dram_cs_l_in
    dram_cke <= dram_cke_in
    dram_ras_l <= dram_ras_l_in
    dram_we_l <= dram_we_l_in
    dram_cas_l <= dram_cas_l_in
    self.I0_vrefcode_i_l <= cat(
      net0182_0_0, net0182_1_1, net0182_2_2, net0182_3_3, net0182_4_4, net0182_5_5, net0182_6_6,
      net0182_7_7
    )
    self.I0_vrefcode_i_r <= cat(
      net0182_0_0, net0182_1_1, net0182_2_2, net0182_3_3, net0182_4_4, net0182_5_5, net0182_6_6,
      net0182_7_7
    )
    self.I0_afo <= afo[71..0]
    self.I0_serial_in <= serial_in[71..0]
    cbu_l <= self.I0_cbu_o_l
    cbd_l <= self.I0_cbd_o_l
    self.I0_dram_io_ptr_clk_inv_i_r <= dram_io_ptr_clk_inv[1..0]
    self.I0_cbu_i_r <= cat(
      net0412_0_0, net0412_1_1, net0412_2_2, net0412_3_3, net0412_4_4, net0412_5_5, net0412_6_6,
      net0412_7_7
    )
    self.I0_cbd_i_r <= cat(
      net0413_0_0, net0413_1_1, net0413_2_2, net0413_3_3, net0413_4_4, net0413_5_5, net0413_6_6,
      net0413_7_7
    )
    self.I0_spare_ddr_data <= spare_ddr_data[9..8]
    self.I0_dram_io_ptr_clk_inv_i_l <= dram_io_ptr_clk_inv[1..0]
    self.I0_dram_io_data_out_pin_95 <= dram_io_data_out[95]
    self.I0_dram_io_data_out_pin_94 <= dram_io_data_out[94]
    self.I0_dram_io_data_out_pin_93 <= dram_io_data_out[93]
    self.I0_dram_io_data_out_pin_92 <= dram_io_data_out[92]
    self.I0_dram_io_data_out_pin_91 <= dram_io_data_out[91]
    self.I0_dram_io_data_out_pin_90 <= dram_io_data_out[90]
    self.I0_dram_io_data_out_pin_89 <= dram_io_data_out[89]
    self.I0_dram_io_data_out_pin_88 <= dram_io_data_out[88]
    self.I0_dram_io_data_out_pin_87 <= dram_io_data_out[87]
    self.I0_dram_io_data_out_pin_86 <= dram_io_data_out[86]
    self.I0_dram_io_data_out_pin_85 <= dram_io_data_out[85]
    self.I0_dram_io_data_out_pin_84 <= dram_io_data_out[84]
    self.I0_dram_io_data_out_pin_83 <= dram_io_data_out[83]
    self.I0_dram_io_data_out_pin_82 <= dram_io_data_out[82]
    self.I0_dram_io_data_out_pin_81 <= dram_io_data_out[81]
    self.I0_dram_io_data_out_pin_80 <= dram_io_data_out[80]
    self.I0_dram_io_data_out_pin_79 <= dram_io_data_out[79]
    self.I0_dram_io_data_out_pin_78 <= dram_io_data_out[78]
    self.I0_dram_io_data_out_pin_77 <= dram_io_data_out[77]
    self.I0_dram_io_data_out_pin_76 <= dram_io_data_out[76]
    self.I0_dram_io_data_out_pin_75 <= dram_io_data_out[75]
    self.I0_dram_io_data_out_pin_74 <= dram_io_data_out[74]
    self.I0_dram_io_data_out_pin_73 <= dram_io_data_out[73]
    self.I0_dram_io_data_out_pin_72 <= dram_io_data_out[72]
    self.I0_dram_io_data_out_pin_71 <= dram_io_data_out[71]
    self.I0_dram_io_data_out_pin_70 <= dram_io_data_out[70]
    self.I0_dram_io_data_out_pin_69 <= dram_io_data_out[69]
    self.I0_dram_io_data_out_pin_68 <= dram_io_data_out[68]
    self.I0_dram_io_data_out_pin_67 <= dram_io_data_out[67]
    self.I0_dram_io_data_out_pin_66 <= dram_io_data_out[66]
    self.I0_dram_io_data_out_pin_65 <= dram_io_data_out[65]
    self.I0_dram_io_data_out_pin_64 <= dram_io_data_out[64]
    self.I0_dram_io_data_out_pin_31 <= dram_io_data_out[31]
    self.I0_dram_io_data_out_pin_30 <= dram_io_data_out[30]
    self.I0_dram_io_data_out_pin_29 <= dram_io_data_out[29]
    self.I0_dram_io_data_out_pin_28 <= dram_io_data_out[28]
    self.I0_dram_io_data_out_pin_27 <= dram_io_data_out[27]
    self.I0_dram_io_data_out_pin_26 <= dram_io_data_out[26]
    self.I0_dram_io_data_out_pin_25 <= dram_io_data_out[25]
    self.I0_dram_io_data_out_pin_24 <= dram_io_data_out[24]
    self.I0_dram_io_data_out_pin_23 <= dram_io_data_out[23]
    self.I0_dram_io_data_out_pin_22 <= dram_io_data_out[22]
    self.I0_dram_io_data_out_pin_21 <= dram_io_data_out[21]
    self.I0_dram_io_data_out_pin_20 <= dram_io_data_out[20]
    self.I0_dram_io_data_out_pin_19 <= dram_io_data_out[19]
    self.I0_dram_io_data_out_pin_18 <= dram_io_data_out[18]
    self.I0_dram_io_data_out_pin_17 <= dram_io_data_out[17]
    self.I0_dram_io_data_out_pin_16 <= dram_io_data_out[16]
    self.I0_dram_io_data_out_pin_15 <= dram_io_data_out[15]
    self.I0_dram_io_data_out_pin_14 <= dram_io_data_out[14]
    self.I0_dram_io_data_out_pin_13 <= dram_io_data_out[13]
    self.I0_dram_io_data_out_pin_12 <= dram_io_data_out[12]
    self.I0_dram_io_data_out_pin_11 <= dram_io_data_out[11]
    self.I0_dram_io_data_out_pin_10 <= dram_io_data_out[10]
    self.I0_dram_io_data_out_pin_9 <= dram_io_data_out[9]
    self.I0_dram_io_data_out_pin_8 <= dram_io_data_out[8]
    self.I0_dram_io_data_out_pin_7 <= dram_io_data_out[7]
    self.I0_dram_io_data_out_pin_6 <= dram_io_data_out[6]
    self.I0_dram_io_data_out_pin_5 <= dram_io_data_out[5]
    self.I0_dram_io_data_out_pin_4 <= dram_io_data_out[4]
    self.I0_dram_io_data_out_pin_3 <= dram_io_data_out[3]
    self.I0_dram_io_data_out_pin_2 <= dram_io_data_out[2]
    self.I0_dram_io_data_out_pin_1 <= dram_io_data_out[1]
    self.I0_dram_io_data_out_pin_0 <= dram_io_data_out[0]
    self.I0_cbd_i_l <= cat(
      net0413_0_0, net0413_1_1, net0413_2_2, net0413_3_3, net0413_4_4, net0413_5_5, net0413_6_6,
      net0413_7_7
    )
    self.I0_dram_io_data_out_pin_175 <= dram_io_data_out[175]
    self.I0_dram_io_data_out_pin_174 <= dram_io_data_out[174]
    self.I0_dram_io_data_out_pin_173 <= dram_io_data_out[173]
    self.I0_dram_io_data_out_pin_172 <= dram_io_data_out[172]
    self.I0_dram_io_data_out_pin_171 <= dram_io_data_out[171]
    self.I0_dram_io_data_out_pin_170 <= dram_io_data_out[170]
    self.I0_dram_io_data_out_pin_169 <= dram_io_data_out[169]
    self.I0_dram_io_data_out_pin_168 <= dram_io_data_out[168]
    self.I0_dram_io_data_out_pin_167 <= dram_io_data_out[167]
    self.I0_dram_io_data_out_pin_166 <= dram_io_data_out[166]
    self.I0_dram_io_data_out_pin_165 <= dram_io_data_out[165]
    self.I0_dram_io_data_out_pin_164 <= dram_io_data_out[164]
    self.I0_dram_io_data_out_pin_163 <= dram_io_data_out[163]
    self.I0_dram_io_data_out_pin_162 <= dram_io_data_out[162]
    self.I0_dram_io_data_out_pin_161 <= dram_io_data_out[161]
    self.I0_dram_io_data_out_pin_160 <= dram_io_data_out[160]
    self.I0_dram_io_data_out_pin_159 <= dram_io_data_out[159]
    self.I0_dram_io_data_out_pin_158 <= dram_io_data_out[158]
    self.I0_dram_io_data_out_pin_157 <= dram_io_data_out[157]
    self.I0_dram_io_data_out_pin_156 <= dram_io_data_out[156]
    self.I0_dram_io_data_out_pin_155 <= dram_io_data_out[155]
    self.I0_dram_io_data_out_pin_154 <= dram_io_data_out[154]
    self.I0_dram_io_data_out_pin_153 <= dram_io_data_out[153]
    self.I0_dram_io_data_out_pin_152 <= dram_io_data_out[152]
    self.I0_dram_io_data_out_pin_151 <= dram_io_data_out[151]
    self.I0_dram_io_data_out_pin_150 <= dram_io_data_out[150]
    self.I0_dram_io_data_out_pin_149 <= dram_io_data_out[149]
    self.I0_dram_io_data_out_pin_148 <= dram_io_data_out[148]
    self.I0_dram_io_data_out_pin_147 <= dram_io_data_out[147]
    self.I0_dram_io_data_out_pin_146 <= dram_io_data_out[146]
    self.I0_dram_io_data_out_pin_145 <= dram_io_data_out[145]
    self.I0_dram_io_data_out_pin_144 <= dram_io_data_out[144]
    self.I0_dram_io_data_out_pin_279 <= dram_io_data_out[279]
    self.I0_dram_io_data_out_pin_278 <= dram_io_data_out[278]
    self.I0_dram_io_data_out_pin_277 <= dram_io_data_out[277]
    self.I0_dram_io_data_out_pin_276 <= dram_io_data_out[276]
    self.I0_dram_io_data_out_pin_275 <= dram_io_data_out[275]
    self.I0_dram_io_data_out_pin_274 <= dram_io_data_out[274]
    self.I0_dram_io_data_out_pin_273 <= dram_io_data_out[273]
    self.I0_dram_io_data_out_pin_272 <= dram_io_data_out[272]
    self.I0_dram_io_data_out_pin_135 <= dram_io_data_out[135]
    self.I0_dram_io_data_out_pin_134 <= dram_io_data_out[134]
    self.I0_dram_io_data_out_pin_133 <= dram_io_data_out[133]
    self.I0_dram_io_data_out_pin_132 <= dram_io_data_out[132]
    self.I0_dram_io_data_out_pin_131 <= dram_io_data_out[131]
    self.I0_dram_io_data_out_pin_130 <= dram_io_data_out[130]
    self.I0_dram_io_data_out_pin_129 <= dram_io_data_out[129]
    self.I0_dram_io_data_out_pin_128 <= dram_io_data_out[128]
    self.I0_dram_addr_pin_9_in <= dram_addr[9]
    self.I0_dram_addr_pin_8_in <= dram_addr[8]
    self.I0_dram_addr_pin_7_in <= dram_addr[7]
    self.I0_dram_addr_pin_6_in <= dram_addr[6]
    self.I0_dram_addr_pin_5_in <= dram_addr[5]
    self.I0_dram_addr_pin_4_in <= dram_addr[4]
    self.I0_dram_addr_pin_3_in <= dram_addr[3]
    self.I0_dram_addr_pin_2_in <= dram_addr[2]
    self.I0_dram_addr_pin_1_in <= dram_addr[1]
    self.I0_dram_addr_pin_0_in <= dram_addr[0]
    self.I0_dram_io_addr_pin_9 <= dram_io_addr[9]
    self.I0_dram_io_addr_pin_8 <= dram_io_addr[8]
    self.I0_dram_io_addr_pin_7 <= dram_io_addr[7]
    self.I0_dram_io_addr_pin_6 <= dram_io_addr[6]
    self.I0_dram_io_addr_pin_5 <= dram_io_addr[5]
    self.I0_dram_io_addr_pin_4 <= dram_io_addr[4]
    self.I0_dram_io_addr_pin_3 <= dram_io_addr[3]
    self.I0_dram_io_addr_pin_2 <= dram_io_addr[2]
    self.I0_dram_io_addr_pin_1 <= dram_io_addr[1]
    self.I0_dram_io_addr_pin_0 <= dram_io_addr[0]
    self.I0_dram_dqs_pin_12_in <= dram_dqs[12]
    self.I0_dram_dqs_pin_12_delayed <= dram_dqs_delayed[12]
    self.I0_dram_dqs_pin_11_in <= dram_dqs[11]
    self.I0_dram_dqs_pin_11_delayed <= dram_dqs_delayed[11]
    self.I0_dram_dqs_pin_10_in <= dram_dqs[10]
    self.I0_dram_dqs_pin_10_delayed <= dram_dqs_delayed[10]
    self.I0_dram_dqs_pin_9_in <= dram_dqs[9]
    self.I0_dram_dqs_pin_9_delayed <= dram_dqs_delayed[9]
    self.I0_dram_dqs_pin_8_in <= dram_dqs[8]
    self.I0_dram_dqs_pin_8_delayed <= dram_dqs_delayed[8]
    self.I0_spare_ddr_pin_in <= spare_ddr_pin[9..8]
    dram_ck_n_out <= self.I0_dram_ck_n_out
    dram_ck_n_oe <= self.I0_dram_ck_n_oe
    dram_ck_n_invalid <= self.I0_dram_ck_n_invalid
    dram_ck_p_out <= self.I0_dram_ck_p_out
    dram_ck_p_oe <= self.I0_dram_ck_p_oe
    dram_ck_p_invalid <= self.I0_dram_ck_p_invalid
    self.I0_dram_io_bank <= dram_io_bank[2]
    self.I0_dram_addr_pin_14_in <= dram_addr[14]
    self.I0_dram_addr_pin_13_in <= dram_addr[13]
    self.I0_dram_addr_pin_12_in <= dram_addr[12]
    self.I0_dram_addr_pin_11_in <= dram_addr[11]
    self.I0_dram_ba_in <= dram_ba[2]
    self.I0_dram_io_addr_pin_14 <= dram_io_addr[14]
    self.I0_dram_io_addr_pin_13 <= dram_io_addr[13]
    self.I0_dram_io_addr_pin_12 <= dram_io_addr[12]
    self.I0_dram_io_addr_pin_11 <= dram_io_addr[11]
    self.I0_dram_dq_pin_95_in <= dram_dq[95]
    self.I0_dram_dq_pin_94_in <= dram_dq[94]
    self.I0_dram_dq_pin_93_in <= dram_dq[93]
    self.I0_dram_dq_pin_92_in <= dram_dq[92]
    self.I0_dram_dq_pin_91_in <= dram_dq[91]
    self.I0_dram_dq_pin_90_in <= dram_dq[90]
    self.I0_dram_dq_pin_89_in <= dram_dq[89]
    self.I0_dram_dq_pin_88_in <= dram_dq[88]
    self.I0_dram_dq_pin_87_in <= dram_dq[87]
    self.I0_dram_dq_pin_86_in <= dram_dq[86]
    self.I0_dram_dq_pin_85_in <= dram_dq[85]
    self.I0_dram_dq_pin_84_in <= dram_dq[84]
    self.I0_dram_dq_pin_83_in <= dram_dq[83]
    self.I0_dram_dq_pin_82_in <= dram_dq[82]
    self.I0_dram_dq_pin_81_in <= dram_dq[81]
    self.I0_dram_dq_pin_80_in <= dram_dq[80]
    self.I0_dram_dq_pin_79_in <= dram_dq[79]
    self.I0_dram_dq_pin_78_in <= dram_dq[78]
    self.I0_dram_dq_pin_77_in <= dram_dq[77]
    self.I0_dram_dq_pin_76_in <= dram_dq[76]
    self.I0_dram_dq_pin_75_in <= dram_dq[75]
    self.I0_dram_dq_pin_74_in <= dram_dq[74]
    self.I0_dram_dq_pin_73_in <= dram_dq[73]
    self.I0_dram_dq_pin_72_in <= dram_dq[72]
    self.I0_dram_dq_pin_71_in <= dram_dq[71]
    self.I0_dram_dq_pin_70_in <= dram_dq[70]
    self.I0_dram_dq_pin_69_in <= dram_dq[69]
    self.I0_dram_dq_pin_68_in <= dram_dq[68]
    self.I0_dram_dq_pin_67_in <= dram_dq[67]
    self.I0_dram_dq_pin_66_in <= dram_dq[66]
    self.I0_dram_dq_pin_65_in <= dram_dq[65]
    self.I0_dram_dq_pin_64_in <= dram_dq[64]
    self.I0_dram_dq_pin_31_in <= dram_dq[31]
    self.I0_dram_dq_pin_30_in <= dram_dq[30]
    self.I0_dram_dq_pin_29_in <= dram_dq[29]
    self.I0_dram_dq_pin_28_in <= dram_dq[28]
    self.I0_dram_dq_pin_27_in <= dram_dq[27]
    self.I0_dram_dq_pin_26_in <= dram_dq[26]
    self.I0_dram_dq_pin_25_in <= dram_dq[25]
    self.I0_dram_dq_pin_24_in <= dram_dq[24]
    self.I0_dram_dq_pin_23_in <= dram_dq[23]
    self.I0_dram_dq_pin_22_in <= dram_dq[22]
    self.I0_dram_dq_pin_21_in <= dram_dq[21]
    self.I0_dram_dq_pin_20_in <= dram_dq[20]
    self.I0_dram_dq_pin_19_in <= dram_dq[19]
    self.I0_dram_dq_pin_18_in <= dram_dq[18]
    self.I0_dram_dq_pin_17_in <= dram_dq[17]
    self.I0_dram_dq_pin_16_in <= dram_dq[16]
    self.I0_dram_dq_pin_15_in <= dram_dq[15]
    self.I0_dram_dq_pin_14_in <= dram_dq[14]
    self.I0_dram_dq_pin_13_in <= dram_dq[13]
    self.I0_dram_dq_pin_12_in <= dram_dq[12]
    self.I0_dram_dq_pin_11_in <= dram_dq[11]
    self.I0_dram_dq_pin_10_in <= dram_dq[10]
    self.I0_dram_dq_pin_9_in <= dram_dq[9]
    self.I0_dram_dq_pin_8_in <= dram_dq[8]
    self.I0_dram_dq_pin_7_in <= dram_dq[7]
    self.I0_dram_dq_pin_6_in <= dram_dq[6]
    self.I0_dram_dq_pin_5_in <= dram_dq[5]
    self.I0_dram_dq_pin_4_in <= dram_dq[4]
    self.I0_dram_dq_pin_3_in <= dram_dq[3]
    self.I0_dram_dq_pin_2_in <= dram_dq[2]
    self.I0_dram_dq_pin_1_in <= dram_dq[1]
    self.I0_dram_dq_pin_0_in <= dram_dq[0]
    self.I0_dram_dqs_pin_3_in <= dram_dqs[3]
    self.I0_dram_dqs_pin_3_delayed <= dram_dqs_delayed[3]
    self.I0_dram_dqs_pin_2_in <= dram_dqs[2]
    self.I0_dram_dqs_pin_2_delayed <= dram_dqs_delayed[2]
    self.I0_dram_dqs_pin_1_in <= dram_dqs[1]
    self.I0_dram_dqs_pin_1_delayed <= dram_dqs_delayed[1]
    self.I0_dram_dqs_pin_0_in <= dram_dqs[0]
    self.I0_dram_dqs_pin_0_delayed <= dram_dqs_delayed[0]
    self.I0_dram_dqs_pin_21_in <= dram_dqs[21]
    self.I0_dram_dqs_pin_21_delayed <= dram_dqs_delayed[21]
    self.I0_dram_dqs_pin_20_in <= dram_dqs[20]
    self.I0_dram_dqs_pin_20_delayed <= dram_dqs_delayed[20]
    self.I0_dram_dqs_pin_19_in <= dram_dqs[19]
    self.I0_dram_dqs_pin_19_delayed <= dram_dqs_delayed[19]
    self.I0_dram_dqs_pin_18_in <= dram_dqs[18]
    self.I0_dram_dqs_pin_18_delayed <= dram_dqs_delayed[18]
    self.I0_dram_dqs_pin_17_in <= dram_dqs[17]
    self.I0_dram_dqs_pin_17_delayed <= dram_dqs_delayed[17]
    self.I0_dram_dqs_pin_30_in <= dram_dqs[30]
    self.I0_dram_dqs_pin_30_delayed <= dram_dqs_delayed[30]
    self.I0_dram_dqs_pin_29_in <= dram_dqs[29]
    self.I0_dram_dqs_pin_29_delayed <= dram_dqs_delayed[29]
    self.I0_dram_dqs_pin_28_in <= dram_dqs[28]
    self.I0_dram_dqs_pin_28_delayed <= dram_dqs_delayed[28]
    self.I0_dram_dqs_pin_27_in <= dram_dqs[27]
    self.I0_dram_dqs_pin_27_delayed <= dram_dqs_delayed[27]
    self.I0_cbu_i_l <= cat(
      net0412_0_0, net0412_1_1, net0412_2_2, net0412_3_3, net0412_4_4, net0412_5_5, net0412_6_6,
      net0412_7_7
    )
    self.I0_dram_cb_in <= dram_cb[7..0]
    self.I0_dram_io_data_out_pin_239 <= dram_io_data_out[239]
    self.I0_dram_io_data_out_pin_238 <= dram_io_data_out[238]
    self.I0_dram_io_data_out_pin_237 <= dram_io_data_out[237]
    self.I0_dram_io_data_out_pin_236 <= dram_io_data_out[236]
    self.I0_dram_io_data_out_pin_235 <= dram_io_data_out[235]
    self.I0_dram_io_data_out_pin_234 <= dram_io_data_out[234]
    self.I0_dram_io_data_out_pin_233 <= dram_io_data_out[233]
    self.I0_dram_io_data_out_pin_232 <= dram_io_data_out[232]
    self.I0_dram_io_data_out_pin_231 <= dram_io_data_out[231]
    self.I0_dram_io_data_out_pin_230 <= dram_io_data_out[230]
    self.I0_dram_io_data_out_pin_229 <= dram_io_data_out[229]
    self.I0_dram_io_data_out_pin_228 <= dram_io_data_out[228]
    self.I0_dram_io_data_out_pin_227 <= dram_io_data_out[227]
    self.I0_dram_io_data_out_pin_226 <= dram_io_data_out[226]
    self.I0_dram_io_data_out_pin_225 <= dram_io_data_out[225]
    self.I0_dram_io_data_out_pin_224 <= dram_io_data_out[224]
    self.I0_dram_io_data_out_pin_223 <= dram_io_data_out[223]
    self.I0_dram_io_data_out_pin_222 <= dram_io_data_out[222]
    self.I0_dram_io_data_out_pin_221 <= dram_io_data_out[221]
    self.I0_dram_io_data_out_pin_220 <= dram_io_data_out[220]
    self.I0_dram_io_data_out_pin_219 <= dram_io_data_out[219]
    self.I0_dram_io_data_out_pin_218 <= dram_io_data_out[218]
    self.I0_dram_io_data_out_pin_217 <= dram_io_data_out[217]
    self.I0_dram_io_data_out_pin_216 <= dram_io_data_out[216]
    self.I0_dram_io_data_out_pin_215 <= dram_io_data_out[215]
    self.I0_dram_io_data_out_pin_214 <= dram_io_data_out[214]
    self.I0_dram_io_data_out_pin_213 <= dram_io_data_out[213]
    self.I0_dram_io_data_out_pin_212 <= dram_io_data_out[212]
    self.I0_dram_io_data_out_pin_211 <= dram_io_data_out[211]
    self.I0_dram_io_data_out_pin_210 <= dram_io_data_out[210]
    self.I0_dram_io_data_out_pin_209 <= dram_io_data_out[209]
    self.I0_dram_io_data_out_pin_208 <= dram_io_data_out[208]
    self.I1_vrefcode_i_l <= cat(
      net0182_0_0, net0182_1_1, net0182_2_2, net0182_3_3, net0182_4_4, net0182_5_5, net0182_6_6,
      net0182_7_7
    )
    self.I1_vrefcode_i_r <= cat(
      net0182_0_0, net0182_1_1, net0182_2_2, net0182_3_3, net0182_4_4, net0182_5_5, net0182_6_6,
      net0182_7_7
    )
    self.I1_serial_in <= serial_in[143..72]
    self.I1_afo <= afo[143..72]
    self.I1_spare_ddr_data <= spare_ddr_data[7..0]
    self.I1_spare_ddr_pin_in <= spare_ddr_pin[7..0]
    self.I1_cbu_i_r <= cat(
      net0186_0_0, net0186_1_1, net0186_2_2, net0186_3_3, net0186_4_4, net0186_5_5, net0186_6_6,
      net0186_7_7
    )
    self.I1_cbd_i_r <= cat(
      net0187_0_0, net0187_1_1, net0187_2_2, net0187_3_3, net0187_4_4, net0187_5_5, net0187_6_6,
      net0187_7_7
    )
    self.I1_dram_io_ptr_clk_inv_i_l <= dram_io_ptr_clk_inv[1..0]
    self.I1_dram_io_data_out_pin_63 <= dram_io_data_out[63]
    self.I1_dram_io_data_out_pin_62 <= dram_io_data_out[62]
    self.I1_dram_io_data_out_pin_61 <= dram_io_data_out[61]
    self.I1_dram_io_data_out_pin_60 <= dram_io_data_out[60]
    self.I1_dram_io_data_out_pin_59 <= dram_io_data_out[59]
    self.I1_dram_io_data_out_pin_58 <= dram_io_data_out[58]
    self.I1_dram_io_data_out_pin_57 <= dram_io_data_out[57]
    self.I1_dram_io_data_out_pin_56 <= dram_io_data_out[56]
    self.I1_dram_io_data_out_pin_55 <= dram_io_data_out[55]
    self.I1_dram_io_data_out_pin_54 <= dram_io_data_out[54]
    self.I1_dram_io_data_out_pin_53 <= dram_io_data_out[53]
    self.I1_dram_io_data_out_pin_52 <= dram_io_data_out[52]
    self.I1_dram_io_data_out_pin_51 <= dram_io_data_out[51]
    self.I1_dram_io_data_out_pin_50 <= dram_io_data_out[50]
    self.I1_dram_io_data_out_pin_49 <= dram_io_data_out[49]
    self.I1_dram_io_data_out_pin_48 <= dram_io_data_out[48]
    self.I1_dram_io_data_out_pin_47 <= dram_io_data_out[47]
    self.I1_dram_io_data_out_pin_46 <= dram_io_data_out[46]
    self.I1_dram_io_data_out_pin_45 <= dram_io_data_out[45]
    self.I1_dram_io_data_out_pin_44 <= dram_io_data_out[44]
    self.I1_dram_io_data_out_pin_43 <= dram_io_data_out[43]
    self.I1_dram_io_data_out_pin_42 <= dram_io_data_out[42]
    self.I1_dram_io_data_out_pin_41 <= dram_io_data_out[41]
    self.I1_dram_io_data_out_pin_40 <= dram_io_data_out[40]
    self.I1_dram_io_data_out_pin_39 <= dram_io_data_out[39]
    self.I1_dram_io_data_out_pin_38 <= dram_io_data_out[38]
    self.I1_dram_io_data_out_pin_37 <= dram_io_data_out[37]
    self.I1_dram_io_data_out_pin_36 <= dram_io_data_out[36]
    self.I1_dram_io_data_out_pin_35 <= dram_io_data_out[35]
    self.I1_dram_io_data_out_pin_34 <= dram_io_data_out[34]
    self.I1_dram_io_data_out_pin_33 <= dram_io_data_out[33]
    self.I1_dram_io_data_out_pin_32 <= dram_io_data_out[32]
    dram_cs_l_out <= self.I1_dram_cs_l_out
    dram_cs_l_oe <= self.I1_dram_cs_l_oe
    dram_cs_l_invalid <= self.I1_dram_cs_l_invalid
    self.I1_dram_dq_pin_127_in <= dram_dq[127]
    self.I1_dram_dq_pin_126_in <= dram_dq[126]
    self.I1_dram_dq_pin_125_in <= dram_dq[125]
    self.I1_dram_dq_pin_124_in <= dram_dq[124]
    self.I1_dram_dq_pin_123_in <= dram_dq[123]
    self.I1_dram_dq_pin_122_in <= dram_dq[122]
    self.I1_dram_dq_pin_121_in <= dram_dq[121]
    self.I1_dram_dq_pin_120_in <= dram_dq[120]
    self.I1_dram_dq_pin_119_in <= dram_dq[119]
    self.I1_dram_dq_pin_118_in <= dram_dq[118]
    self.I1_dram_dq_pin_117_in <= dram_dq[117]
    self.I1_dram_dq_pin_116_in <= dram_dq[116]
    self.I1_dram_dq_pin_115_in <= dram_dq[115]
    self.I1_dram_dq_pin_114_in <= dram_dq[114]
    self.I1_dram_dq_pin_113_in <= dram_dq[113]
    self.I1_dram_dq_pin_112_in <= dram_dq[112]
    self.I1_dram_dq_pin_111_in <= dram_dq[111]
    self.I1_dram_dq_pin_110_in <= dram_dq[110]
    self.I1_dram_dq_pin_109_in <= dram_dq[109]
    self.I1_dram_dq_pin_108_in <= dram_dq[108]
    self.I1_dram_dq_pin_107_in <= dram_dq[107]
    self.I1_dram_dq_pin_106_in <= dram_dq[106]
    self.I1_dram_dq_pin_105_in <= dram_dq[105]
    self.I1_dram_dq_pin_104_in <= dram_dq[104]
    self.I1_dram_dq_pin_103_in <= dram_dq[103]
    self.I1_dram_dq_pin_102_in <= dram_dq[102]
    self.I1_dram_dq_pin_101_in <= dram_dq[101]
    self.I1_dram_dq_pin_100_in <= dram_dq[100]
    self.I1_dram_dq_pin_99_in <= dram_dq[99]
    self.I1_dram_dq_pin_98_in <= dram_dq[98]
    self.I1_dram_dq_pin_97_in <= dram_dq[97]
    self.I1_dram_dq_pin_96_in <= dram_dq[96]
    self.I1_dram_io_data_out_pin_287 <= dram_io_data_out[287]
    self.I1_dram_io_data_out_pin_286 <= dram_io_data_out[286]
    self.I1_dram_io_data_out_pin_285 <= dram_io_data_out[285]
    self.I1_dram_io_data_out_pin_284 <= dram_io_data_out[284]
    self.I1_dram_io_data_out_pin_283 <= dram_io_data_out[283]
    self.I1_dram_io_data_out_pin_282 <= dram_io_data_out[282]
    self.I1_dram_io_data_out_pin_281 <= dram_io_data_out[281]
    self.I1_dram_io_data_out_pin_280 <= dram_io_data_out[280]
    self.I1_dram_io_data_out_pin_143 <= dram_io_data_out[143]
    self.I1_dram_io_data_out_pin_142 <= dram_io_data_out[142]
    self.I1_dram_io_data_out_pin_141 <= dram_io_data_out[141]
    self.I1_dram_io_data_out_pin_140 <= dram_io_data_out[140]
    self.I1_dram_io_data_out_pin_139 <= dram_io_data_out[139]
    self.I1_dram_io_data_out_pin_138 <= dram_io_data_out[138]
    self.I1_dram_io_data_out_pin_137 <= dram_io_data_out[137]
    self.I1_dram_io_data_out_pin_136 <= dram_io_data_out[136]
    self.I1_dram_cb_in <= dram_cb[15..8]
    self.I1_dram_io_data_out_pin_127 <= dram_io_data_out[127]
    self.I1_dram_io_data_out_pin_126 <= dram_io_data_out[126]
    self.I1_dram_io_data_out_pin_125 <= dram_io_data_out[125]
    self.I1_dram_io_data_out_pin_124 <= dram_io_data_out[124]
    self.I1_dram_io_data_out_pin_123 <= dram_io_data_out[123]
    self.I1_dram_io_data_out_pin_122 <= dram_io_data_out[122]
    self.I1_dram_io_data_out_pin_121 <= dram_io_data_out[121]
    self.I1_dram_io_data_out_pin_120 <= dram_io_data_out[120]
    self.I1_dram_io_data_out_pin_119 <= dram_io_data_out[119]
    self.I1_dram_io_data_out_pin_118 <= dram_io_data_out[118]
    self.I1_dram_io_data_out_pin_117 <= dram_io_data_out[117]
    self.I1_dram_io_data_out_pin_116 <= dram_io_data_out[116]
    self.I1_dram_io_data_out_pin_115 <= dram_io_data_out[115]
    self.I1_dram_io_data_out_pin_114 <= dram_io_data_out[114]
    self.I1_dram_io_data_out_pin_113 <= dram_io_data_out[113]
    self.I1_dram_io_data_out_pin_112 <= dram_io_data_out[112]
    self.I1_dram_io_data_out_pin_111 <= dram_io_data_out[111]
    self.I1_dram_io_data_out_pin_110 <= dram_io_data_out[110]
    self.I1_dram_io_data_out_pin_109 <= dram_io_data_out[109]
    self.I1_dram_io_data_out_pin_108 <= dram_io_data_out[108]
    self.I1_dram_io_data_out_pin_107 <= dram_io_data_out[107]
    self.I1_dram_io_data_out_pin_106 <= dram_io_data_out[106]
    self.I1_dram_io_data_out_pin_105 <= dram_io_data_out[105]
    self.I1_dram_io_data_out_pin_104 <= dram_io_data_out[104]
    self.I1_dram_io_data_out_pin_103 <= dram_io_data_out[103]
    self.I1_dram_io_data_out_pin_102 <= dram_io_data_out[102]
    self.I1_dram_io_data_out_pin_101 <= dram_io_data_out[101]
    self.I1_dram_io_data_out_pin_100 <= dram_io_data_out[100]
    self.I1_dram_io_data_out_pin_99 <= dram_io_data_out[99]
    self.I1_dram_io_data_out_pin_98 <= dram_io_data_out[98]
    self.I1_dram_io_data_out_pin_97 <= dram_io_data_out[97]
    self.I1_dram_io_data_out_pin_96 <= dram_io_data_out[96]
    self.I1_dram_io_data_out_pin_271 <= dram_io_data_out[271]
    self.I1_dram_io_data_out_pin_270 <= dram_io_data_out[270]
    self.I1_dram_io_data_out_pin_269 <= dram_io_data_out[269]
    self.I1_dram_io_data_out_pin_268 <= dram_io_data_out[268]
    self.I1_dram_io_data_out_pin_267 <= dram_io_data_out[267]
    self.I1_dram_io_data_out_pin_266 <= dram_io_data_out[266]
    self.I1_dram_io_data_out_pin_265 <= dram_io_data_out[265]
    self.I1_dram_io_data_out_pin_264 <= dram_io_data_out[264]
    self.I1_dram_io_data_out_pin_263 <= dram_io_data_out[263]
    self.I1_dram_io_data_out_pin_262 <= dram_io_data_out[262]
    self.I1_dram_io_data_out_pin_261 <= dram_io_data_out[261]
    self.I1_dram_io_data_out_pin_260 <= dram_io_data_out[260]
    self.I1_dram_io_data_out_pin_259 <= dram_io_data_out[259]
    self.I1_dram_io_data_out_pin_258 <= dram_io_data_out[258]
    self.I1_dram_io_data_out_pin_257 <= dram_io_data_out[257]
    self.I1_dram_io_data_out_pin_256 <= dram_io_data_out[256]
    self.I1_dram_io_data_out_pin_255 <= dram_io_data_out[255]
    self.I1_dram_io_data_out_pin_254 <= dram_io_data_out[254]
    self.I1_dram_io_data_out_pin_253 <= dram_io_data_out[253]
    self.I1_dram_io_data_out_pin_252 <= dram_io_data_out[252]
    self.I1_dram_io_data_out_pin_251 <= dram_io_data_out[251]
    self.I1_dram_io_data_out_pin_250 <= dram_io_data_out[250]
    self.I1_dram_io_data_out_pin_249 <= dram_io_data_out[249]
    self.I1_dram_io_data_out_pin_248 <= dram_io_data_out[248]
    self.I1_dram_io_data_out_pin_247 <= dram_io_data_out[247]
    self.I1_dram_io_data_out_pin_246 <= dram_io_data_out[246]
    self.I1_dram_io_data_out_pin_245 <= dram_io_data_out[245]
    self.I1_dram_io_data_out_pin_244 <= dram_io_data_out[244]
    self.I1_dram_io_data_out_pin_243 <= dram_io_data_out[243]
    self.I1_dram_io_data_out_pin_242 <= dram_io_data_out[242]
    self.I1_dram_io_data_out_pin_241 <= dram_io_data_out[241]
    self.I1_dram_io_data_out_pin_240 <= dram_io_data_out[240]
    self.I1_dram_dqs_pin_7_in <= dram_dqs[7]
    self.I1_dram_dqs_pin_7_delayed <= dram_dqs_delayed[7]
    self.I1_dram_dqs_pin_6_in <= dram_dqs[6]
    self.I1_dram_dqs_pin_6_delayed <= dram_dqs_delayed[6]
    self.I1_dram_dqs_pin_5_in <= dram_dqs[5]
    self.I1_dram_dqs_pin_5_delayed <= dram_dqs_delayed[5]
    self.I1_dram_dqs_pin_4_in <= dram_dqs[4]
    self.I1_dram_dqs_pin_4_delayed <= dram_dqs_delayed[4]
    self.I1_dram_io_bank <= dram_io_bank[1..0]
    self.I1_dram_addr_in <= dram_addr[10]
    self.I1_dram_io_ptr_clk_inv_i_r <= dram_io_ptr_clk_inv[1..0]
    self.I1_dram_ba_in <= dram_ba[1..0]
    self.I1_dram_dq_pin_63_in <= dram_dq[63]
    self.I1_dram_dq_pin_62_in <= dram_dq[62]
    self.I1_dram_dq_pin_61_in <= dram_dq[61]
    self.I1_dram_dq_pin_60_in <= dram_dq[60]
    self.I1_dram_dq_pin_59_in <= dram_dq[59]
    self.I1_dram_dq_pin_58_in <= dram_dq[58]
    self.I1_dram_dq_pin_57_in <= dram_dq[57]
    self.I1_dram_dq_pin_56_in <= dram_dq[56]
    self.I1_dram_dq_pin_55_in <= dram_dq[55]
    self.I1_dram_dq_pin_54_in <= dram_dq[54]
    self.I1_dram_dq_pin_53_in <= dram_dq[53]
    self.I1_dram_dq_pin_52_in <= dram_dq[52]
    self.I1_dram_dq_pin_51_in <= dram_dq[51]
    self.I1_dram_dq_pin_50_in <= dram_dq[50]
    self.I1_dram_dq_pin_49_in <= dram_dq[49]
    self.I1_dram_dq_pin_48_in <= dram_dq[48]
    self.I1_dram_dq_pin_47_in <= dram_dq[47]
    self.I1_dram_dq_pin_46_in <= dram_dq[46]
    self.I1_dram_dq_pin_45_in <= dram_dq[45]
    self.I1_dram_dq_pin_44_in <= dram_dq[44]
    self.I1_dram_dq_pin_43_in <= dram_dq[43]
    self.I1_dram_dq_pin_42_in <= dram_dq[42]
    self.I1_dram_dq_pin_41_in <= dram_dq[41]
    self.I1_dram_dq_pin_40_in <= dram_dq[40]
    self.I1_dram_dq_pin_39_in <= dram_dq[39]
    self.I1_dram_dq_pin_38_in <= dram_dq[38]
    self.I1_dram_dq_pin_37_in <= dram_dq[37]
    self.I1_dram_dq_pin_36_in <= dram_dq[36]
    self.I1_dram_dq_pin_35_in <= dram_dq[35]
    self.I1_dram_dq_pin_34_in <= dram_dq[34]
    self.I1_dram_dq_pin_33_in <= dram_dq[33]
    self.I1_dram_dq_pin_32_in <= dram_dq[32]
    self.I1_dram_dqs_pin_35_in <= dram_dqs[35]
    self.I1_dram_dqs_pin_35_delayed <= dram_dqs_delayed[35]
    self.I1_dram_dqs_pin_34_in <= dram_dqs[34]
    self.I1_dram_dqs_pin_34_delayed <= dram_dqs_delayed[34]
    self.I1_dram_dqs_pin_33_in <= dram_dqs[33]
    self.I1_dram_dqs_pin_33_delayed <= dram_dqs_delayed[33]
    self.I1_dram_dqs_pin_32_in <= dram_dqs[32]
    self.I1_dram_dqs_pin_32_delayed <= dram_dqs_delayed[32]
    self.I1_dram_dqs_pin_31_in <= dram_dqs[31]
    self.I1_dram_dqs_pin_31_delayed <= dram_dqs_delayed[31]
    self.I1_dram_io_addr <= dram_io_addr[10]
    self.I1_dram_dqs_pin_16_in <= dram_dqs[16]
    self.I1_dram_dqs_pin_16_delayed <= dram_dqs_delayed[16]
    self.I1_dram_dqs_pin_15_in <= dram_dqs[15]
    self.I1_dram_dqs_pin_15_delayed <= dram_dqs_delayed[15]
    self.I1_dram_dqs_pin_14_in <= dram_dqs[14]
    self.I1_dram_dqs_pin_14_delayed <= dram_dqs_delayed[14]
    self.I1_dram_dqs_pin_13_in <= dram_dqs[13]
    self.I1_dram_dqs_pin_13_delayed <= dram_dqs_delayed[13]
    self.I1_dram_dqs_pin_26_in <= dram_dqs[26]
    self.I1_dram_dqs_pin_26_delayed <= dram_dqs_delayed[26]
    self.I1_dram_dqs_pin_25_in <= dram_dqs[25]
    self.I1_dram_dqs_pin_25_delayed <= dram_dqs_delayed[25]
    self.I1_dram_dqs_pin_24_in <= dram_dqs[24]
    self.I1_dram_dqs_pin_24_delayed <= dram_dqs_delayed[24]
    self.I1_dram_dqs_pin_23_in <= dram_dqs[23]
    self.I1_dram_dqs_pin_23_delayed <= dram_dqs_delayed[23]
    self.I1_dram_dqs_pin_22_in <= dram_dqs[22]
    self.I1_dram_dqs_pin_22_delayed <= dram_dqs_delayed[22]
    self.I1_dram_io_data_out_pin_207 <= dram_io_data_out[207]
    self.I1_dram_io_data_out_pin_206 <= dram_io_data_out[206]
    self.I1_dram_io_data_out_pin_205 <= dram_io_data_out[205]
    self.I1_dram_io_data_out_pin_204 <= dram_io_data_out[204]
    self.I1_dram_io_data_out_pin_203 <= dram_io_data_out[203]
    self.I1_dram_io_data_out_pin_202 <= dram_io_data_out[202]
    self.I1_dram_io_data_out_pin_201 <= dram_io_data_out[201]
    self.I1_dram_io_data_out_pin_200 <= dram_io_data_out[200]
    self.I1_dram_io_data_out_pin_199 <= dram_io_data_out[199]
    self.I1_dram_io_data_out_pin_198 <= dram_io_data_out[198]
    self.I1_dram_io_data_out_pin_197 <= dram_io_data_out[197]
    self.I1_dram_io_data_out_pin_196 <= dram_io_data_out[196]
    self.I1_dram_io_data_out_pin_195 <= dram_io_data_out[195]
    self.I1_dram_io_data_out_pin_194 <= dram_io_data_out[194]
    self.I1_dram_io_data_out_pin_193 <= dram_io_data_out[193]
    self.I1_dram_io_data_out_pin_192 <= dram_io_data_out[192]
    self.I1_dram_io_data_out_pin_191 <= dram_io_data_out[191]
    self.I1_dram_io_data_out_pin_190 <= dram_io_data_out[190]
    self.I1_dram_io_data_out_pin_189 <= dram_io_data_out[189]
    self.I1_dram_io_data_out_pin_188 <= dram_io_data_out[188]
    self.I1_dram_io_data_out_pin_187 <= dram_io_data_out[187]
    self.I1_dram_io_data_out_pin_186 <= dram_io_data_out[186]
    self.I1_dram_io_data_out_pin_185 <= dram_io_data_out[185]
    self.I1_dram_io_data_out_pin_184 <= dram_io_data_out[184]
    self.I1_dram_io_data_out_pin_183 <= dram_io_data_out[183]
    self.I1_dram_io_data_out_pin_182 <= dram_io_data_out[182]
    self.I1_dram_io_data_out_pin_181 <= dram_io_data_out[181]
    self.I1_dram_io_data_out_pin_180 <= dram_io_data_out[180]
    self.I1_dram_io_data_out_pin_179 <= dram_io_data_out[179]
    self.I1_dram_io_data_out_pin_178 <= dram_io_data_out[178]
    self.I1_dram_io_data_out_pin_177 <= dram_io_data_out[177]
    self.I1_dram_io_data_out_pin_176 <= dram_io_data_out[176]
    pad_pos_cnt <= self.I9_pad_pos_cnt
    pad_neg_cnt <= self.I9_pad_neg_cnt
    self.I177_a <= dram_io_ptr_clk_inv[2]
    self.I177_c <= dram_io_ptr_clk_inv[4]
    self.I177_b <= dram_io_ptr_clk_inv[3]
    serial_out <= cat(self.I1_serial_out, self.I0_serial_out)
    afi <= cat(self.I1_afi, self.I0_afi)
    net0186_0_0 <= self.I0_cbu_o_r[7]
    net0186_1_1 <= self.I0_cbu_o_r[6]
    net0186_2_2 <= self.I0_cbu_o_r[5]
    net0186_3_3 <= self.I0_cbu_o_r[4]
    net0186_4_4 <= self.I0_cbu_o_r[3]
    net0186_5_5 <= self.I0_cbu_o_r[2]
    net0186_6_6 <= self.I0_cbu_o_r[1]
    net0186_7_7 <= self.I0_cbu_o_r[0]
    net0186 <= cat(
      net0186_7_7, net0186_6_6, net0186_5_5, net0186_4_4, net0186_3_3, net0186_2_2, net0186_1_1,
      net0186_0_0
    )
    net0187_0_0 <= self.I0_cbd_o_r[7]
    net0187_1_1 <= self.I0_cbd_o_r[6]
    net0187_2_2 <= self.I0_cbd_o_r[5]
    net0187_3_3 <= self.I0_cbd_o_r[4]
    net0187_4_4 <= self.I0_cbd_o_r[3]
    net0187_5_5 <= self.I0_cbd_o_r[2]
    net0187_6_6 <= self.I0_cbd_o_r[1]
    net0187_7_7 <= self.I0_cbd_o_r[0]
    net0187 <= cat(
      net0187_7_7, net0187_6_6, net0187_5_5, net0187_4_4, net0187_3_3, net0187_2_2, net0187_1_1,
      net0187_0_0
    )
    io_dram_data_in <= cat(
      self.I1_io_dram_data_in_pin_255, self.I1_io_dram_data_in_pin_254,
      self.I1_io_dram_data_in_pin_253, self.I1_io_dram_data_in_pin_252,
      self.I1_io_dram_data_in_pin_251, self.I1_io_dram_data_in_pin_250,
      self.I1_io_dram_data_in_pin_249, self.I1_io_dram_data_in_pin_248,
      self.I1_io_dram_data_in_pin_247, self.I1_io_dram_data_in_pin_246,
      self.I1_io_dram_data_in_pin_245, self.I1_io_dram_data_in_pin_244,
      self.I1_io_dram_data_in_pin_243, self.I1_io_dram_data_in_pin_242,
      self.I1_io_dram_data_in_pin_241, self.I1_io_dram_data_in_pin_240,
      self.I1_io_dram_data_in_pin_239, self.I1_io_dram_data_in_pin_238,
      self.I1_io_dram_data_in_pin_237, self.I1_io_dram_data_in_pin_236,
      self.I1_io_dram_data_in_pin_235, self.I1_io_dram_data_in_pin_234,
      self.I1_io_dram_data_in_pin_233, self.I1_io_dram_data_in_pin_232,
      self.I1_io_dram_data_in_pin_231, self.I1_io_dram_data_in_pin_230,
      self.I1_io_dram_data_in_pin_229, self.I1_io_dram_data_in_pin_228,
      self.I1_io_dram_data_in_pin_227, self.I1_io_dram_data_in_pin_226,
      self.I1_io_dram_data_in_pin_225, self.I1_io_dram_data_in_pin_224,
      self.I0_io_dram_data_in_pin_223, self.I0_io_dram_data_in_pin_222,
      self.I0_io_dram_data_in_pin_221, self.I0_io_dram_data_in_pin_220,
      self.I0_io_dram_data_in_pin_219, self.I0_io_dram_data_in_pin_218,
      self.I0_io_dram_data_in_pin_217, self.I0_io_dram_data_in_pin_216,
      self.I0_io_dram_data_in_pin_215, self.I0_io_dram_data_in_pin_214,
      self.I0_io_dram_data_in_pin_213, self.I0_io_dram_data_in_pin_212,
      self.I0_io_dram_data_in_pin_211, self.I0_io_dram_data_in_pin_210,
      self.I0_io_dram_data_in_pin_209, self.I0_io_dram_data_in_pin_208,
      self.I0_io_dram_data_in_pin_207, self.I0_io_dram_data_in_pin_206,
      self.I0_io_dram_data_in_pin_205, self.I0_io_dram_data_in_pin_204,
      self.I0_io_dram_data_in_pin_203, self.I0_io_dram_data_in_pin_202,
      self.I0_io_dram_data_in_pin_201, self.I0_io_dram_data_in_pin_200,
      self.I0_io_dram_data_in_pin_199, self.I0_io_dram_data_in_pin_198,
      self.I0_io_dram_data_in_pin_197, self.I0_io_dram_data_in_pin_196,
      self.I0_io_dram_data_in_pin_195, self.I0_io_dram_data_in_pin_194,
      self.I0_io_dram_data_in_pin_193, self.I0_io_dram_data_in_pin_192,
      self.I1_io_dram_data_in_pin_191, self.I1_io_dram_data_in_pin_190,
      self.I1_io_dram_data_in_pin_189, self.I1_io_dram_data_in_pin_188,
      self.I1_io_dram_data_in_pin_187, self.I1_io_dram_data_in_pin_186,
      self.I1_io_dram_data_in_pin_185, self.I1_io_dram_data_in_pin_184,
      self.I1_io_dram_data_in_pin_183, self.I1_io_dram_data_in_pin_182,
      self.I1_io_dram_data_in_pin_181, self.I1_io_dram_data_in_pin_180,
      self.I1_io_dram_data_in_pin_179, self.I1_io_dram_data_in_pin_178,
      self.I1_io_dram_data_in_pin_177, self.I1_io_dram_data_in_pin_176,
      self.I1_io_dram_data_in_pin_175, self.I1_io_dram_data_in_pin_174,
      self.I1_io_dram_data_in_pin_173, self.I1_io_dram_data_in_pin_172,
      self.I1_io_dram_data_in_pin_171, self.I1_io_dram_data_in_pin_170,
      self.I1_io_dram_data_in_pin_169, self.I1_io_dram_data_in_pin_168,
      self.I1_io_dram_data_in_pin_167, self.I1_io_dram_data_in_pin_166,
      self.I1_io_dram_data_in_pin_165, self.I1_io_dram_data_in_pin_164,
      self.I1_io_dram_data_in_pin_163, self.I1_io_dram_data_in_pin_162,
      self.I1_io_dram_data_in_pin_161, self.I1_io_dram_data_in_pin_160,
      self.I0_io_dram_data_in_pin_159, self.I0_io_dram_data_in_pin_158,
      self.I0_io_dram_data_in_pin_157, self.I0_io_dram_data_in_pin_156,
      self.I0_io_dram_data_in_pin_155, self.I0_io_dram_data_in_pin_154,
      self.I0_io_dram_data_in_pin_153, self.I0_io_dram_data_in_pin_152,
      self.I0_io_dram_data_in_pin_151, self.I0_io_dram_data_in_pin_150,
      self.I0_io_dram_data_in_pin_149, self.I0_io_dram_data_in_pin_148,
      self.I0_io_dram_data_in_pin_147, self.I0_io_dram_data_in_pin_146,
      self.I0_io_dram_data_in_pin_145, self.I0_io_dram_data_in_pin_144,
      self.I0_io_dram_data_in_pin_143, self.I0_io_dram_data_in_pin_142,
      self.I0_io_dram_data_in_pin_141, self.I0_io_dram_data_in_pin_140,
      self.I0_io_dram_data_in_pin_139, self.I0_io_dram_data_in_pin_138,
      self.I0_io_dram_data_in_pin_137, self.I0_io_dram_data_in_pin_136,
      self.I0_io_dram_data_in_pin_135, self.I0_io_dram_data_in_pin_134,
      self.I0_io_dram_data_in_pin_133, self.I0_io_dram_data_in_pin_132,
      self.I0_io_dram_data_in_pin_131, self.I0_io_dram_data_in_pin_130,
      self.I0_io_dram_data_in_pin_129, self.I0_io_dram_data_in_pin_128,
      self.I1_io_dram_data_in_pin_127, self.I1_io_dram_data_in_pin_126,
      self.I1_io_dram_data_in_pin_125, self.I1_io_dram_data_in_pin_124,
      self.I1_io_dram_data_in_pin_123, self.I1_io_dram_data_in_pin_122,
      self.I1_io_dram_data_in_pin_121, self.I1_io_dram_data_in_pin_120,
      self.I1_io_dram_data_in_pin_119, self.I1_io_dram_data_in_pin_118,
      self.I1_io_dram_data_in_pin_117, self.I1_io_dram_data_in_pin_116,
      self.I1_io_dram_data_in_pin_115, self.I1_io_dram_data_in_pin_114,
      self.I1_io_dram_data_in_pin_113, self.I1_io_dram_data_in_pin_112,
      self.I1_io_dram_data_in_pin_111, self.I1_io_dram_data_in_pin_110,
      self.I1_io_dram_data_in_pin_109, self.I1_io_dram_data_in_pin_108,
      self.I1_io_dram_data_in_pin_107, self.I1_io_dram_data_in_pin_106,
      self.I1_io_dram_data_in_pin_105, self.I1_io_dram_data_in_pin_104,
      self.I1_io_dram_data_in_pin_103, self.I1_io_dram_data_in_pin_102,
      self.I1_io_dram_data_in_pin_101, self.I1_io_dram_data_in_pin_100,
      self.I1_io_dram_data_in_pin_99, self.I1_io_dram_data_in_pin_98, self.I1_io_dram_data_in_pin_97,
      self.I1_io_dram_data_in_pin_96, self.I0_io_dram_data_in_pin_95, self.I0_io_dram_data_in_pin_94,
      self.I0_io_dram_data_in_pin_93, self.I0_io_dram_data_in_pin_92, self.I0_io_dram_data_in_pin_91,
      self.I0_io_dram_data_in_pin_90, self.I0_io_dram_data_in_pin_89, self.I0_io_dram_data_in_pin_88,
      self.I0_io_dram_data_in_pin_87, self.I0_io_dram_data_in_pin_86, self.I0_io_dram_data_in_pin_85,
      self.I0_io_dram_data_in_pin_84, self.I0_io_dram_data_in_pin_83, self.I0_io_dram_data_in_pin_82,
      self.I0_io_dram_data_in_pin_81, self.I0_io_dram_data_in_pin_80, self.I0_io_dram_data_in_pin_79,
      self.I0_io_dram_data_in_pin_78, self.I0_io_dram_data_in_pin_77, self.I0_io_dram_data_in_pin_76,
      self.I0_io_dram_data_in_pin_75, self.I0_io_dram_data_in_pin_74, self.I0_io_dram_data_in_pin_73,
      self.I0_io_dram_data_in_pin_72, self.I0_io_dram_data_in_pin_71, self.I0_io_dram_data_in_pin_70,
      self.I0_io_dram_data_in_pin_69, self.I0_io_dram_data_in_pin_68, self.I0_io_dram_data_in_pin_67,
      self.I0_io_dram_data_in_pin_66, self.I0_io_dram_data_in_pin_65, self.I0_io_dram_data_in_pin_64,
      self.I1_io_dram_data_in_pin_63, self.I1_io_dram_data_in_pin_62, self.I1_io_dram_data_in_pin_61,
      self.I1_io_dram_data_in_pin_60, self.I1_io_dram_data_in_pin_59, self.I1_io_dram_data_in_pin_58,
      self.I1_io_dram_data_in_pin_57, self.I1_io_dram_data_in_pin_56, self.I1_io_dram_data_in_pin_55,
      self.I1_io_dram_data_in_pin_54, self.I1_io_dram_data_in_pin_53, self.I1_io_dram_data_in_pin_52,
      self.I1_io_dram_data_in_pin_51, self.I1_io_dram_data_in_pin_50, self.I1_io_dram_data_in_pin_49,
      self.I1_io_dram_data_in_pin_48, self.I1_io_dram_data_in_pin_47, self.I1_io_dram_data_in_pin_46,
      self.I1_io_dram_data_in_pin_45, self.I1_io_dram_data_in_pin_44, self.I1_io_dram_data_in_pin_43,
      self.I1_io_dram_data_in_pin_42, self.I1_io_dram_data_in_pin_41, self.I1_io_dram_data_in_pin_40,
      self.I1_io_dram_data_in_pin_39, self.I1_io_dram_data_in_pin_38, self.I1_io_dram_data_in_pin_37,
      self.I1_io_dram_data_in_pin_36, self.I1_io_dram_data_in_pin_35, self.I1_io_dram_data_in_pin_34,
      self.I1_io_dram_data_in_pin_33, self.I1_io_dram_data_in_pin_32, self.I0_io_dram_data_in_pin_31,
      self.I0_io_dram_data_in_pin_30, self.I0_io_dram_data_in_pin_29, self.I0_io_dram_data_in_pin_28,
      self.I0_io_dram_data_in_pin_27, self.I0_io_dram_data_in_pin_26, self.I0_io_dram_data_in_pin_25,
      self.I0_io_dram_data_in_pin_24, self.I0_io_dram_data_in_pin_23, self.I0_io_dram_data_in_pin_22,
      self.I0_io_dram_data_in_pin_21, self.I0_io_dram_data_in_pin_20, self.I0_io_dram_data_in_pin_19,
      self.I0_io_dram_data_in_pin_18, self.I0_io_dram_data_in_pin_17, self.I0_io_dram_data_in_pin_16,
      self.I0_io_dram_data_in_pin_15, self.I0_io_dram_data_in_pin_14, self.I0_io_dram_data_in_pin_13,
      self.I0_io_dram_data_in_pin_12, self.I0_io_dram_data_in_pin_11, self.I0_io_dram_data_in_pin_10,
      self.I0_io_dram_data_in_pin_9, self.I0_io_dram_data_in_pin_8, self.I0_io_dram_data_in_pin_7,
      self.I0_io_dram_data_in_pin_6, self.I0_io_dram_data_in_pin_5, self.I0_io_dram_data_in_pin_4,
      self.I0_io_dram_data_in_pin_3, self.I0_io_dram_data_in_pin_2, self.I0_io_dram_data_in_pin_1,
      self.I0_io_dram_data_in_pin_0
    )
    io_dram_ecc_in <= cat(
      self.I1_io_dram_ecc_in_pin_31, self.I1_io_dram_ecc_in_pin_30, self.I1_io_dram_ecc_in_pin_29,
      self.I1_io_dram_ecc_in_pin_28, self.I1_io_dram_ecc_in_pin_27, self.I1_io_dram_ecc_in_pin_26,
      self.I1_io_dram_ecc_in_pin_25, self.I1_io_dram_ecc_in_pin_24, self.I0_io_dram_ecc_in_pin_23,
      self.I0_io_dram_ecc_in_pin_22, self.I0_io_dram_ecc_in_pin_21, self.I0_io_dram_ecc_in_pin_20,
      self.I0_io_dram_ecc_in_pin_19, self.I0_io_dram_ecc_in_pin_18, self.I0_io_dram_ecc_in_pin_17,
      self.I0_io_dram_ecc_in_pin_16, self.I1_io_dram_ecc_in_pin_15, self.I1_io_dram_ecc_in_pin_14,
      self.I1_io_dram_ecc_in_pin_13, self.I1_io_dram_ecc_in_pin_12, self.I1_io_dram_ecc_in_pin_11,
      self.I1_io_dram_ecc_in_pin_10, self.I1_io_dram_ecc_in_pin_9, self.I1_io_dram_ecc_in_pin_8,
      self.I0_io_dram_ecc_in_pin_7, self.I0_io_dram_ecc_in_pin_6, self.I0_io_dram_ecc_in_pin_5,
      self.I0_io_dram_ecc_in_pin_4, self.I0_io_dram_ecc_in_pin_3, self.I0_io_dram_ecc_in_pin_2,
      self.I0_io_dram_ecc_in_pin_1, self.I0_io_dram_ecc_in_pin_0
    )
    dram_addr_out <= cat(
      self.I0_dram_addr_pin_14_out, self.I0_dram_addr_pin_13_out, self.I0_dram_addr_pin_12_out,
      self.I0_dram_addr_pin_11_out, self.I1_dram_addr_out, self.I0_dram_addr_pin_9_out,
      self.I0_dram_addr_pin_8_out, self.I0_dram_addr_pin_7_out, self.I0_dram_addr_pin_6_out,
      self.I0_dram_addr_pin_5_out, self.I0_dram_addr_pin_4_out, self.I0_dram_addr_pin_3_out,
      self.I0_dram_addr_pin_2_out, self.I0_dram_addr_pin_1_out, self.I0_dram_addr_pin_0_out
    )
    dram_addr_oe <= cat(
      self.I0_dram_addr_pin_14_oe, self.I0_dram_addr_pin_13_oe, self.I0_dram_addr_pin_12_oe,
      self.I0_dram_addr_pin_11_oe, self.I1_dram_addr_oe, self.I0_dram_addr_pin_9_oe,
      self.I0_dram_addr_pin_8_oe, self.I0_dram_addr_pin_7_oe, self.I0_dram_addr_pin_6_oe,
      self.I0_dram_addr_pin_5_oe, self.I0_dram_addr_pin_4_oe, self.I0_dram_addr_pin_3_oe,
      self.I0_dram_addr_pin_2_oe, self.I0_dram_addr_pin_1_oe, self.I0_dram_addr_pin_0_oe
    )
    dram_addr_invalid <= cat(
      self.I0_dram_addr_pin_14_invalid, self.I0_dram_addr_pin_13_invalid,
      self.I0_dram_addr_pin_12_invalid, self.I0_dram_addr_pin_11_invalid, self.I1_dram_addr_invalid,
      self.I0_dram_addr_pin_9_invalid, self.I0_dram_addr_pin_8_invalid,
      self.I0_dram_addr_pin_7_invalid, self.I0_dram_addr_pin_6_invalid,
      self.I0_dram_addr_pin_5_invalid, self.I0_dram_addr_pin_4_invalid,
      self.I0_dram_addr_pin_3_invalid, self.I0_dram_addr_pin_2_invalid,
      self.I0_dram_addr_pin_1_invalid, self.I0_dram_addr_pin_0_invalid
    )
    dram_dqs_out <= cat(
      self.I1_dram_dqs_pin_35_out, self.I1_dram_dqs_pin_34_out, self.I1_dram_dqs_pin_33_out,
      self.I1_dram_dqs_pin_32_out, self.I1_dram_dqs_pin_31_out, self.I0_dram_dqs_pin_30_out,
      self.I0_dram_dqs_pin_29_out, self.I0_dram_dqs_pin_28_out, self.I0_dram_dqs_pin_27_out,
      self.I1_dram_dqs_pin_26_out, self.I1_dram_dqs_pin_25_out, self.I1_dram_dqs_pin_24_out,
      self.I1_dram_dqs_pin_23_out, self.I1_dram_dqs_pin_22_out, self.I0_dram_dqs_pin_21_out,
      self.I0_dram_dqs_pin_20_out, self.I0_dram_dqs_pin_19_out, self.I0_dram_dqs_pin_18_out,
      self.I0_dram_dqs_pin_17_out, self.I1_dram_dqs_pin_16_out, self.I1_dram_dqs_pin_15_out,
      self.I1_dram_dqs_pin_14_out, self.I1_dram_dqs_pin_13_out, self.I0_dram_dqs_pin_12_out,
      self.I0_dram_dqs_pin_11_out, self.I0_dram_dqs_pin_10_out, self.I0_dram_dqs_pin_9_out,
      self.I0_dram_dqs_pin_8_out, self.I1_dram_dqs_pin_7_out, self.I1_dram_dqs_pin_6_out,
      self.I1_dram_dqs_pin_5_out, self.I1_dram_dqs_pin_4_out, self.I0_dram_dqs_pin_3_out,
      self.I0_dram_dqs_pin_2_out, self.I0_dram_dqs_pin_1_out, self.I0_dram_dqs_pin_0_out
    )
    dram_dqs_oe <= cat(
      self.I1_dram_dqs_pin_35_oe, self.I1_dram_dqs_pin_34_oe, self.I1_dram_dqs_pin_33_oe,
      self.I1_dram_dqs_pin_32_oe, self.I1_dram_dqs_pin_31_oe, self.I0_dram_dqs_pin_30_oe,
      self.I0_dram_dqs_pin_29_oe, self.I0_dram_dqs_pin_28_oe, self.I0_dram_dqs_pin_27_oe,
      self.I1_dram_dqs_pin_26_oe, self.I1_dram_dqs_pin_25_oe, self.I1_dram_dqs_pin_24_oe,
      self.I1_dram_dqs_pin_23_oe, self.I1_dram_dqs_pin_22_oe, self.I0_dram_dqs_pin_21_oe,
      self.I0_dram_dqs_pin_20_oe, self.I0_dram_dqs_pin_19_oe, self.I0_dram_dqs_pin_18_oe,
      self.I0_dram_dqs_pin_17_oe, self.I1_dram_dqs_pin_16_oe, self.I1_dram_dqs_pin_15_oe,
      self.I1_dram_dqs_pin_14_oe, self.I1_dram_dqs_pin_13_oe, self.I0_dram_dqs_pin_12_oe,
      self.I0_dram_dqs_pin_11_oe, self.I0_dram_dqs_pin_10_oe, self.I0_dram_dqs_pin_9_oe,
      self.I0_dram_dqs_pin_8_oe, self.I1_dram_dqs_pin_7_oe, self.I1_dram_dqs_pin_6_oe,
      self.I1_dram_dqs_pin_5_oe, self.I1_dram_dqs_pin_4_oe, self.I0_dram_dqs_pin_3_oe,
      self.I0_dram_dqs_pin_2_oe, self.I0_dram_dqs_pin_1_oe, self.I0_dram_dqs_pin_0_oe
    )
    dram_dqs_invalid <= cat(
      self.I1_dram_dqs_pin_35_invalid, self.I1_dram_dqs_pin_34_invalid,
      self.I1_dram_dqs_pin_33_invalid, self.I1_dram_dqs_pin_32_invalid,
      self.I1_dram_dqs_pin_31_invalid, self.I0_dram_dqs_pin_30_invalid,
      self.I0_dram_dqs_pin_29_invalid, self.I0_dram_dqs_pin_28_invalid,
      self.I0_dram_dqs_pin_27_invalid, self.I1_dram_dqs_pin_26_invalid,
      self.I1_dram_dqs_pin_25_invalid, self.I1_dram_dqs_pin_24_invalid,
      self.I1_dram_dqs_pin_23_invalid, self.I1_dram_dqs_pin_22_invalid,
      self.I0_dram_dqs_pin_21_invalid, self.I0_dram_dqs_pin_20_invalid,
      self.I0_dram_dqs_pin_19_invalid, self.I0_dram_dqs_pin_18_invalid,
      self.I0_dram_dqs_pin_17_invalid, self.I1_dram_dqs_pin_16_invalid,
      self.I1_dram_dqs_pin_15_invalid, self.I1_dram_dqs_pin_14_invalid,
      self.I1_dram_dqs_pin_13_invalid, self.I0_dram_dqs_pin_12_invalid,
      self.I0_dram_dqs_pin_11_invalid, self.I0_dram_dqs_pin_10_invalid,
      self.I0_dram_dqs_pin_9_invalid, self.I0_dram_dqs_pin_8_invalid, self.I1_dram_dqs_pin_7_invalid,
      self.I1_dram_dqs_pin_6_invalid, self.I1_dram_dqs_pin_5_invalid, self.I1_dram_dqs_pin_4_invalid,
      self.I0_dram_dqs_pin_3_invalid, self.I0_dram_dqs_pin_2_invalid, self.I0_dram_dqs_pin_1_invalid,
      self.I0_dram_dqs_pin_0_invalid
    )
    dram_dqs_delay_src <= cat(
      self.I1_dram_dqs_pin_35_delay_src, self.I1_dram_dqs_pin_34_delay_src,
      self.I1_dram_dqs_pin_33_delay_src, self.I1_dram_dqs_pin_32_delay_src,
      self.I1_dram_dqs_pin_31_delay_src, self.I0_dram_dqs_pin_30_delay_src,
      self.I0_dram_dqs_pin_29_delay_src, self.I0_dram_dqs_pin_28_delay_src,
      self.I0_dram_dqs_pin_27_delay_src, self.I1_dram_dqs_pin_26_delay_src,
      self.I1_dram_dqs_pin_25_delay_src, self.I1_dram_dqs_pin_24_delay_src,
      self.I1_dram_dqs_pin_23_delay_src, self.I1_dram_dqs_pin_22_delay_src,
      self.I0_dram_dqs_pin_21_delay_src, self.I0_dram_dqs_pin_20_delay_src,
      self.I0_dram_dqs_pin_19_delay_src, self.I0_dram_dqs_pin_18_delay_src,
      self.I0_dram_dqs_pin_17_delay_src, self.I1_dram_dqs_pin_16_delay_src,
      self.I1_dram_dqs_pin_15_delay_src, self.I1_dram_dqs_pin_14_delay_src,
      self.I1_dram_dqs_pin_13_delay_src, self.I0_dram_dqs_pin_12_delay_src,
      self.I0_dram_dqs_pin_11_delay_src, self.I0_dram_dqs_pin_10_delay_src,
      self.I0_dram_dqs_pin_9_delay_src, self.I0_dram_dqs_pin_8_delay_src,
      self.I1_dram_dqs_pin_7_delay_src, self.I1_dram_dqs_pin_6_delay_src,
      self.I1_dram_dqs_pin_5_delay_src, self.I1_dram_dqs_pin_4_delay_src,
      self.I0_dram_dqs_pin_3_delay_src, self.I0_dram_dqs_pin_2_delay_src,
      self.I0_dram_dqs_pin_1_delay_src, self.I0_dram_dqs_pin_0_delay_src
    )
    spare_ddr_pin_out <= cat(self.I0_spare_ddr_pin_out, self.I1_spare_ddr_pin_out)
    spare_ddr_pin_oe <= cat(self.I0_spare_ddr_pin_oe, self.I1_spare_ddr_pin_oe)
    spare_ddr_pin_invalid <= cat(self.I0_spare_ddr_pin_invalid, self.I1_spare_ddr_pin_invalid)
    dram_ba_out <= cat(self.I0_dram_ba_out, self.I1_dram_ba_out)
    dram_ba_oe <= cat(self.I0_dram_ba_oe, self.I1_dram_ba_oe)
    dram_ba_invalid <= cat(self.I0_dram_ba_invalid, self.I1_dram_ba_invalid)
    dram_dq_out <= cat(
      self.I1_dram_dq_pin_127_out, self.I1_dram_dq_pin_126_out, self.I1_dram_dq_pin_125_out,
      self.I1_dram_dq_pin_124_out, self.I1_dram_dq_pin_123_out, self.I1_dram_dq_pin_122_out,
      self.I1_dram_dq_pin_121_out, self.I1_dram_dq_pin_120_out, self.I1_dram_dq_pin_119_out,
      self.I1_dram_dq_pin_118_out, self.I1_dram_dq_pin_117_out, self.I1_dram_dq_pin_116_out,
      self.I1_dram_dq_pin_115_out, self.I1_dram_dq_pin_114_out, self.I1_dram_dq_pin_113_out,
      self.I1_dram_dq_pin_112_out, self.I1_dram_dq_pin_111_out, self.I1_dram_dq_pin_110_out,
      self.I1_dram_dq_pin_109_out, self.I1_dram_dq_pin_108_out, self.I1_dram_dq_pin_107_out,
      self.I1_dram_dq_pin_106_out, self.I1_dram_dq_pin_105_out, self.I1_dram_dq_pin_104_out,
      self.I1_dram_dq_pin_103_out, self.I1_dram_dq_pin_102_out, self.I1_dram_dq_pin_101_out,
      self.I1_dram_dq_pin_100_out, self.I1_dram_dq_pin_99_out, self.I1_dram_dq_pin_98_out,
      self.I1_dram_dq_pin_97_out, self.I1_dram_dq_pin_96_out, self.I0_dram_dq_pin_95_out,
      self.I0_dram_dq_pin_94_out, self.I0_dram_dq_pin_93_out, self.I0_dram_dq_pin_92_out,
      self.I0_dram_dq_pin_91_out, self.I0_dram_dq_pin_90_out, self.I0_dram_dq_pin_89_out,
      self.I0_dram_dq_pin_88_out, self.I0_dram_dq_pin_87_out, self.I0_dram_dq_pin_86_out,
      self.I0_dram_dq_pin_85_out, self.I0_dram_dq_pin_84_out, self.I0_dram_dq_pin_83_out,
      self.I0_dram_dq_pin_82_out, self.I0_dram_dq_pin_81_out, self.I0_dram_dq_pin_80_out,
      self.I0_dram_dq_pin_79_out, self.I0_dram_dq_pin_78_out, self.I0_dram_dq_pin_77_out,
      self.I0_dram_dq_pin_76_out, self.I0_dram_dq_pin_75_out, self.I0_dram_dq_pin_74_out,
      self.I0_dram_dq_pin_73_out, self.I0_dram_dq_pin_72_out, self.I0_dram_dq_pin_71_out,
      self.I0_dram_dq_pin_70_out, self.I0_dram_dq_pin_69_out, self.I0_dram_dq_pin_68_out,
      self.I0_dram_dq_pin_67_out, self.I0_dram_dq_pin_66_out, self.I0_dram_dq_pin_65_out,
      self.I0_dram_dq_pin_64_out, self.I1_dram_dq_pin_63_out, self.I1_dram_dq_pin_62_out,
      self.I1_dram_dq_pin_61_out, self.I1_dram_dq_pin_60_out, self.I1_dram_dq_pin_59_out,
      self.I1_dram_dq_pin_58_out, self.I1_dram_dq_pin_57_out, self.I1_dram_dq_pin_56_out,
      self.I1_dram_dq_pin_55_out, self.I1_dram_dq_pin_54_out, self.I1_dram_dq_pin_53_out,
      self.I1_dram_dq_pin_52_out, self.I1_dram_dq_pin_51_out, self.I1_dram_dq_pin_50_out,
      self.I1_dram_dq_pin_49_out, self.I1_dram_dq_pin_48_out, self.I1_dram_dq_pin_47_out,
      self.I1_dram_dq_pin_46_out, self.I1_dram_dq_pin_45_out, self.I1_dram_dq_pin_44_out,
      self.I1_dram_dq_pin_43_out, self.I1_dram_dq_pin_42_out, self.I1_dram_dq_pin_41_out,
      self.I1_dram_dq_pin_40_out, self.I1_dram_dq_pin_39_out, self.I1_dram_dq_pin_38_out,
      self.I1_dram_dq_pin_37_out, self.I1_dram_dq_pin_36_out, self.I1_dram_dq_pin_35_out,
      self.I1_dram_dq_pin_34_out, self.I1_dram_dq_pin_33_out, self.I1_dram_dq_pin_32_out,
      self.I0_dram_dq_pin_31_out, self.I0_dram_dq_pin_30_out, self.I0_dram_dq_pin_29_out,
      self.I0_dram_dq_pin_28_out, self.I0_dram_dq_pin_27_out, self.I0_dram_dq_pin_26_out,
      self.I0_dram_dq_pin_25_out, self.I0_dram_dq_pin_24_out, self.I0_dram_dq_pin_23_out,
      self.I0_dram_dq_pin_22_out, self.I0_dram_dq_pin_21_out, self.I0_dram_dq_pin_20_out,
      self.I0_dram_dq_pin_19_out, self.I0_dram_dq_pin_18_out, self.I0_dram_dq_pin_17_out,
      self.I0_dram_dq_pin_16_out, self.I0_dram_dq_pin_15_out, self.I0_dram_dq_pin_14_out,
      self.I0_dram_dq_pin_13_out, self.I0_dram_dq_pin_12_out, self.I0_dram_dq_pin_11_out,
      self.I0_dram_dq_pin_10_out, self.I0_dram_dq_pin_9_out, self.I0_dram_dq_pin_8_out,
      self.I0_dram_dq_pin_7_out, self.I0_dram_dq_pin_6_out, self.I0_dram_dq_pin_5_out,
      self.I0_dram_dq_pin_4_out, self.I0_dram_dq_pin_3_out, self.I0_dram_dq_pin_2_out,
      self.I0_dram_dq_pin_1_out, self.I0_dram_dq_pin_0_out
    )
    dram_dq_oe <= cat(
      self.I1_dram_dq_pin_127_oe, self.I1_dram_dq_pin_126_oe, self.I1_dram_dq_pin_125_oe,
      self.I1_dram_dq_pin_124_oe, self.I1_dram_dq_pin_123_oe, self.I1_dram_dq_pin_122_oe,
      self.I1_dram_dq_pin_121_oe, self.I1_dram_dq_pin_120_oe, self.I1_dram_dq_pin_119_oe,
      self.I1_dram_dq_pin_118_oe, self.I1_dram_dq_pin_117_oe, self.I1_dram_dq_pin_116_oe,
      self.I1_dram_dq_pin_115_oe, self.I1_dram_dq_pin_114_oe, self.I1_dram_dq_pin_113_oe,
      self.I1_dram_dq_pin_112_oe, self.I1_dram_dq_pin_111_oe, self.I1_dram_dq_pin_110_oe,
      self.I1_dram_dq_pin_109_oe, self.I1_dram_dq_pin_108_oe, self.I1_dram_dq_pin_107_oe,
      self.I1_dram_dq_pin_106_oe, self.I1_dram_dq_pin_105_oe, self.I1_dram_dq_pin_104_oe,
      self.I1_dram_dq_pin_103_oe, self.I1_dram_dq_pin_102_oe, self.I1_dram_dq_pin_101_oe,
      self.I1_dram_dq_pin_100_oe, self.I1_dram_dq_pin_99_oe, self.I1_dram_dq_pin_98_oe,
      self.I1_dram_dq_pin_97_oe, self.I1_dram_dq_pin_96_oe, self.I0_dram_dq_pin_95_oe,
      self.I0_dram_dq_pin_94_oe, self.I0_dram_dq_pin_93_oe, self.I0_dram_dq_pin_92_oe,
      self.I0_dram_dq_pin_91_oe, self.I0_dram_dq_pin_90_oe, self.I0_dram_dq_pin_89_oe,
      self.I0_dram_dq_pin_88_oe, self.I0_dram_dq_pin_87_oe, self.I0_dram_dq_pin_86_oe,
      self.I0_dram_dq_pin_85_oe, self.I0_dram_dq_pin_84_oe, self.I0_dram_dq_pin_83_oe,
      self.I0_dram_dq_pin_82_oe, self.I0_dram_dq_pin_81_oe, self.I0_dram_dq_pin_80_oe,
      self.I0_dram_dq_pin_79_oe, self.I0_dram_dq_pin_78_oe, self.I0_dram_dq_pin_77_oe,
      self.I0_dram_dq_pin_76_oe, self.I0_dram_dq_pin_75_oe, self.I0_dram_dq_pin_74_oe,
      self.I0_dram_dq_pin_73_oe, self.I0_dram_dq_pin_72_oe, self.I0_dram_dq_pin_71_oe,
      self.I0_dram_dq_pin_70_oe, self.I0_dram_dq_pin_69_oe, self.I0_dram_dq_pin_68_oe,
      self.I0_dram_dq_pin_67_oe, self.I0_dram_dq_pin_66_oe, self.I0_dram_dq_pin_65_oe,
      self.I0_dram_dq_pin_64_oe, self.I1_dram_dq_pin_63_oe, self.I1_dram_dq_pin_62_oe,
      self.I1_dram_dq_pin_61_oe, self.I1_dram_dq_pin_60_oe, self.I1_dram_dq_pin_59_oe,
      self.I1_dram_dq_pin_58_oe, self.I1_dram_dq_pin_57_oe, self.I1_dram_dq_pin_56_oe,
      self.I1_dram_dq_pin_55_oe, self.I1_dram_dq_pin_54_oe, self.I1_dram_dq_pin_53_oe,
      self.I1_dram_dq_pin_52_oe, self.I1_dram_dq_pin_51_oe, self.I1_dram_dq_pin_50_oe,
      self.I1_dram_dq_pin_49_oe, self.I1_dram_dq_pin_48_oe, self.I1_dram_dq_pin_47_oe,
      self.I1_dram_dq_pin_46_oe, self.I1_dram_dq_pin_45_oe, self.I1_dram_dq_pin_44_oe,
      self.I1_dram_dq_pin_43_oe, self.I1_dram_dq_pin_42_oe, self.I1_dram_dq_pin_41_oe,
      self.I1_dram_dq_pin_40_oe, self.I1_dram_dq_pin_39_oe, self.I1_dram_dq_pin_38_oe,
      self.I1_dram_dq_pin_37_oe, self.I1_dram_dq_pin_36_oe, self.I1_dram_dq_pin_35_oe,
      self.I1_dram_dq_pin_34_oe, self.I1_dram_dq_pin_33_oe, self.I1_dram_dq_pin_32_oe,
      self.I0_dram_dq_pin_31_oe, self.I0_dram_dq_pin_30_oe, self.I0_dram_dq_pin_29_oe,
      self.I0_dram_dq_pin_28_oe, self.I0_dram_dq_pin_27_oe, self.I0_dram_dq_pin_26_oe,
      self.I0_dram_dq_pin_25_oe, self.I0_dram_dq_pin_24_oe, self.I0_dram_dq_pin_23_oe,
      self.I0_dram_dq_pin_22_oe, self.I0_dram_dq_pin_21_oe, self.I0_dram_dq_pin_20_oe,
      self.I0_dram_dq_pin_19_oe, self.I0_dram_dq_pin_18_oe, self.I0_dram_dq_pin_17_oe,
      self.I0_dram_dq_pin_16_oe, self.I0_dram_dq_pin_15_oe, self.I0_dram_dq_pin_14_oe,
      self.I0_dram_dq_pin_13_oe, self.I0_dram_dq_pin_12_oe, self.I0_dram_dq_pin_11_oe,
      self.I0_dram_dq_pin_10_oe, self.I0_dram_dq_pin_9_oe, self.I0_dram_dq_pin_8_oe,
      self.I0_dram_dq_pin_7_oe, self.I0_dram_dq_pin_6_oe, self.I0_dram_dq_pin_5_oe,
      self.I0_dram_dq_pin_4_oe, self.I0_dram_dq_pin_3_oe, self.I0_dram_dq_pin_2_oe,
      self.I0_dram_dq_pin_1_oe, self.I0_dram_dq_pin_0_oe
    )
    dram_dq_invalid <= cat(
      self.I1_dram_dq_pin_127_invalid, self.I1_dram_dq_pin_126_invalid,
      self.I1_dram_dq_pin_125_invalid, self.I1_dram_dq_pin_124_invalid,
      self.I1_dram_dq_pin_123_invalid, self.I1_dram_dq_pin_122_invalid,
      self.I1_dram_dq_pin_121_invalid, self.I1_dram_dq_pin_120_invalid,
      self.I1_dram_dq_pin_119_invalid, self.I1_dram_dq_pin_118_invalid,
      self.I1_dram_dq_pin_117_invalid, self.I1_dram_dq_pin_116_invalid,
      self.I1_dram_dq_pin_115_invalid, self.I1_dram_dq_pin_114_invalid,
      self.I1_dram_dq_pin_113_invalid, self.I1_dram_dq_pin_112_invalid,
      self.I1_dram_dq_pin_111_invalid, self.I1_dram_dq_pin_110_invalid,
      self.I1_dram_dq_pin_109_invalid, self.I1_dram_dq_pin_108_invalid,
      self.I1_dram_dq_pin_107_invalid, self.I1_dram_dq_pin_106_invalid,
      self.I1_dram_dq_pin_105_invalid, self.I1_dram_dq_pin_104_invalid,
      self.I1_dram_dq_pin_103_invalid, self.I1_dram_dq_pin_102_invalid,
      self.I1_dram_dq_pin_101_invalid, self.I1_dram_dq_pin_100_invalid,
      self.I1_dram_dq_pin_99_invalid, self.I1_dram_dq_pin_98_invalid, self.I1_dram_dq_pin_97_invalid,
      self.I1_dram_dq_pin_96_invalid, self.I0_dram_dq_pin_95_invalid, self.I0_dram_dq_pin_94_invalid,
      self.I0_dram_dq_pin_93_invalid, self.I0_dram_dq_pin_92_invalid, self.I0_dram_dq_pin_91_invalid,
      self.I0_dram_dq_pin_90_invalid, self.I0_dram_dq_pin_89_invalid, self.I0_dram_dq_pin_88_invalid,
      self.I0_dram_dq_pin_87_invalid, self.I0_dram_dq_pin_86_invalid, self.I0_dram_dq_pin_85_invalid,
      self.I0_dram_dq_pin_84_invalid, self.I0_dram_dq_pin_83_invalid, self.I0_dram_dq_pin_82_invalid,
      self.I0_dram_dq_pin_81_invalid, self.I0_dram_dq_pin_80_invalid, self.I0_dram_dq_pin_79_invalid,
      self.I0_dram_dq_pin_78_invalid, self.I0_dram_dq_pin_77_invalid, self.I0_dram_dq_pin_76_invalid,
      self.I0_dram_dq_pin_75_invalid, self.I0_dram_dq_pin_74_invalid, self.I0_dram_dq_pin_73_invalid,
      self.I0_dram_dq_pin_72_invalid, self.I0_dram_dq_pin_71_invalid, self.I0_dram_dq_pin_70_invalid,
      self.I0_dram_dq_pin_69_invalid, self.I0_dram_dq_pin_68_invalid, self.I0_dram_dq_pin_67_invalid,
      self.I0_dram_dq_pin_66_invalid, self.I0_dram_dq_pin_65_invalid, self.I0_dram_dq_pin_64_invalid,
      self.I1_dram_dq_pin_63_invalid, self.I1_dram_dq_pin_62_invalid, self.I1_dram_dq_pin_61_invalid,
      self.I1_dram_dq_pin_60_invalid, self.I1_dram_dq_pin_59_invalid, self.I1_dram_dq_pin_58_invalid,
      self.I1_dram_dq_pin_57_invalid, self.I1_dram_dq_pin_56_invalid, self.I1_dram_dq_pin_55_invalid,
      self.I1_dram_dq_pin_54_invalid, self.I1_dram_dq_pin_53_invalid, self.I1_dram_dq_pin_52_invalid,
      self.I1_dram_dq_pin_51_invalid, self.I1_dram_dq_pin_50_invalid, self.I1_dram_dq_pin_49_invalid,
      self.I1_dram_dq_pin_48_invalid, self.I1_dram_dq_pin_47_invalid, self.I1_dram_dq_pin_46_invalid,
      self.I1_dram_dq_pin_45_invalid, self.I1_dram_dq_pin_44_invalid, self.I1_dram_dq_pin_43_invalid,
      self.I1_dram_dq_pin_42_invalid, self.I1_dram_dq_pin_41_invalid, self.I1_dram_dq_pin_40_invalid,
      self.I1_dram_dq_pin_39_invalid, self.I1_dram_dq_pin_38_invalid, self.I1_dram_dq_pin_37_invalid,
      self.I1_dram_dq_pin_36_invalid, self.I1_dram_dq_pin_35_invalid, self.I1_dram_dq_pin_34_invalid,
      self.I1_dram_dq_pin_33_invalid, self.I1_dram_dq_pin_32_invalid, self.I0_dram_dq_pin_31_invalid,
      self.I0_dram_dq_pin_30_invalid, self.I0_dram_dq_pin_29_invalid, self.I0_dram_dq_pin_28_invalid,
      self.I0_dram_dq_pin_27_invalid, self.I0_dram_dq_pin_26_invalid, self.I0_dram_dq_pin_25_invalid,
      self.I0_dram_dq_pin_24_invalid, self.I0_dram_dq_pin_23_invalid, self.I0_dram_dq_pin_22_invalid,
      self.I0_dram_dq_pin_21_invalid, self.I0_dram_dq_pin_20_invalid, self.I0_dram_dq_pin_19_invalid,
      self.I0_dram_dq_pin_18_invalid, self.I0_dram_dq_pin_17_invalid, self.I0_dram_dq_pin_16_invalid,
      self.I0_dram_dq_pin_15_invalid, self.I0_dram_dq_pin_14_invalid, self.I0_dram_dq_pin_13_invalid,
      self.I0_dram_dq_pin_12_invalid, self.I0_dram_dq_pin_11_invalid, self.I0_dram_dq_pin_10_invalid,
      self.I0_dram_dq_pin_9_invalid, self.I0_dram_dq_pin_8_invalid, self.I0_dram_dq_pin_7_invalid,
      self.I0_dram_dq_pin_6_invalid, self.I0_dram_dq_pin_5_invalid, self.I0_dram_dq_pin_4_invalid,
      self.I0_dram_dq_pin_3_invalid, self.I0_dram_dq_pin_2_invalid, self.I0_dram_dq_pin_1_invalid,
      self.I0_dram_dq_pin_0_invalid
    )
    dram_cb_out <= cat(self.I1_dram_cb_out, self.I0_dram_cb_out)
    dram_cb_oe <= cat(self.I1_dram_cb_oe, self.I0_dram_cb_oe)
    dram_cb_invalid <= cat(self.I1_dram_cb_invalid, self.I0_dram_cb_invalid)
    net0412_0_0 <= self.I176_cbu_out[7]
    net0412_1_1 <= self.I176_cbu_out[6]
    net0412_2_2 <= self.I176_cbu_out[5]
    net0412_3_3 <= self.I176_cbu_out[4]
    net0412_4_4 <= self.I176_cbu_out[3]
    net0412_5_5 <= self.I176_cbu_out[2]
    net0412_6_6 <= self.I176_cbu_out[1]
    net0412_7_7 <= self.I176_cbu_out[0]
    net0412 <= cat(
      net0412_7_7, net0412_6_6, net0412_5_5, net0412_4_4, net0412_3_3, net0412_2_2, net0412_1_1,
      net0412_0_0
    )
    net0413_0_0 <= self.I176_cbd_out[7]
    net0413_1_1 <= self.I176_cbd_out[6]
    net0413_2_2 <= self.I176_cbd_out[5]
    net0413_3_3 <= self.I176_cbd_out[4]
    net0413_4_4 <= self.I176_cbd_out[3]
    net0413_5_5 <= self.I176_cbd_out[2]
    net0413_6_6 <= self.I176_cbd_out[1]
    net0413_7_7 <= self.I176_cbd_out[0]
    net0413 <= cat(
      net0413_7_7, net0413_6_6, net0413_5_5, net0413_4_4, net0413_3_3, net0413_2_2, net0413_1_1,
      net0413_0_0
    )
    net0182_0_0 <= self.I177_vrefcode[7]
    net0182_1_1 <= self.I177_vrefcode[6]
    net0182_2_2 <= self.I177_vrefcode[5]
    net0182_3_3 <= self.I177_vrefcode[4]
    net0182_4_4 <= self.I177_vrefcode[3]
    net0182_5_5 <= self.I177_vrefcode[2]
    net0182_6_6 <= self.I177_vrefcode[1]
    net0182_7_7 <= self.I177_vrefcode[0]
    net0182 <= cat(
      net0182_7_7, net0182_6_6, net0182_5_5, net0182_4_4, net0182_3_3, net0182_2_2, net0182_1_1,
      net0182_0_0
    )
  end
end
