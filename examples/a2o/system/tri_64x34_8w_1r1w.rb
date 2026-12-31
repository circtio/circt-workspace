# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2022
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
#
# // *!****************************************************************
# // *! FILENAME    : tri_64x34_8w_1r1w.vhdl
# // *! DESCRIPTION : 32 entry x 35 bit x 8 way array
# // *!
# // *!****************************************************************

# dev/verilog/trilib/tri_64x34_8w_1r1w.v:39 (fixed configuration)
class Tri64x348w1r1w < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_64x34_8w_1r1w"
  end

  input :gnd
  input :vdd
  input :vcs
  input :clk
  input :rst
  input :rd_act
  input :wr_act
  input :sg_0
  input :abst_sl_thold_0
  input :ary_nsl_thold_0
  input :time_sl_thold_0
  input :repr_sl_thold_0
  input :func_sl_force
  input :func_sl_thold_0_b
  input :g8t_clkoff_dc_b
  input :ccflush_dc
  input :scan_dis_dc_b
  input :scan_diag_dc
  input :g8t_d_mode_dc
  input :g8t_mpw1_dc_b, width: 5
  input :g8t_mpw2_dc_b
  input :g8t_delay_lclkr_dc, width: 5
  input :d_mode_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :delay_lclkr_dc
  input :wr_abst_act
  input :rd0_abst_act
  input :abist_di, width: 4
  input :abist_bw_odd
  input :abist_bw_even
  input :abist_wr_adr, width: 6
  input :abist_rd0_adr, width: 6
  input :tc_lbist_ary_wrt_thru_dc
  input :abist_ena_1
  input :abist_g8t_rd0_comp_ena
  input :abist_raw_dc_b
  input :obs0_abist_cmp, width: 4
  input :abst_scan_in
  input :time_scan_in
  input :repr_scan_in
  input :func_scan_in
  output :abst_scan_out
  output :time_scan_out
  output :repr_scan_out
  output :func_scan_out
  input :lcb_bolt_sl_thold_0
  input :pc_bo_enable_2
  input :pc_bo_reset
  input :pc_bo_unload
  input :pc_bo_repair
  input :pc_bo_shdata
  input :pc_bo_select, width: 4
  output :bo_pc_failout, width: 4
  output :bo_pc_diagloop, width: 4
  input :tri_lcb_mpw1_dc_b
  input :tri_lcb_mpw2_dc_b
  input :tri_lcb_delay_lclkr_dc
  input :tri_lcb_clkoff_dc_b
  input :tri_lcb_act_dis_dc
  input :write_enable, width: 4
  input :way, width: 8
  input :addr_wr, width: 6
  input :data_in, width: 34
  input :addr_rd_01, width: 6
  input :addr_rd_23, width: 6
  input :addr_rd_45, width: 6
  input :addr_rd_67, width: 6
  output :data_out, width: 272

  wire :ramb_data_in, width: 36
  wire :ramb_data_p0_out, width: 288
  wire :ramb_data_p0_concat, width: 288
  wire :ramb_addr_rd1, width: 16
  wire :ramb_addr_wr_rd0, width: 16
  wire :rd_addr0, width: 16
  wire :wr_addr, width: 16
  wire :write_en
  wire :write_enable_way, width: 32
  wire :arr_data_in, width: 32
  wire :arr_par_in, width: 4
  wire :arr_data_out, width: 256
  wire :arr_par_out, width: 32
  wire :arr_data_out_pad, width: 288
  wire :arr_data_concat, width: 288
  wire :data_out_d, width: 272
  wire :data_out_q, width: 272
  wire :cascadeoutlata, width: 8
  wire :cascadeoutlatb, width: 8
  wire :cascadeoutrega, width: 8
  wire :cascadeoutregb, width: 8
  wire :rd_act_d
  wire :rd_act_q
  wire :unused
  wire :tiup
  wire :tidn, width: 36
  wire :siv, width: 273
  wire :sov, width: 273
  wire :arr0_A_CASCADEOUTLATA
  wire :arr0_A_CASCADEOUTLATB
  wire :arr0_A_CASCADEOUTREGA
  wire :arr0_A_CASCADEOUTREGB
  wire :arr0_A_DOA, width: 32
  wire :arr0_A_DOB, width: 32
  wire :arr0_A_DOPA, width: 4
  wire :arr0_A_DOPB, width: 4
  wire :arr0_A_CASCADEINLATA
  wire :arr0_A_CASCADEINLATB
  wire :arr0_A_CASCADEINREGA
  wire :arr0_A_CASCADEINREGB
  wire :arr0_A_DIB, width: 32
  wire :arr0_A_DIPB, width: 4
  wire :arr0_A_REGCEA
  wire :arr0_A_REGCEB
  wire :arr0_A_WEA, width: 4
  wire :arr0_A_WEB, width: 4
  wire :arr1_B_CASCADEOUTLATA
  wire :arr1_B_CASCADEOUTLATB
  wire :arr1_B_CASCADEOUTREGA
  wire :arr1_B_CASCADEOUTREGB
  wire :arr1_B_DOA, width: 32
  wire :arr1_B_DOB, width: 32
  wire :arr1_B_DOPA, width: 4
  wire :arr1_B_DOPB, width: 4
  wire :arr1_B_CASCADEINLATA
  wire :arr1_B_CASCADEINLATB
  wire :arr1_B_CASCADEINREGA
  wire :arr1_B_CASCADEINREGB
  wire :arr1_B_DIB, width: 32
  wire :arr1_B_DIPB, width: 4
  wire :arr1_B_REGCEA
  wire :arr1_B_REGCEB
  wire :arr1_B_WEA, width: 4
  wire :arr1_B_WEB, width: 4
  wire :arr2_C_CASCADEOUTLATA
  wire :arr2_C_CASCADEOUTLATB
  wire :arr2_C_CASCADEOUTREGA
  wire :arr2_C_CASCADEOUTREGB
  wire :arr2_C_DOA, width: 32
  wire :arr2_C_DOB, width: 32
  wire :arr2_C_DOPA, width: 4
  wire :arr2_C_DOPB, width: 4
  wire :arr2_C_CASCADEINLATA
  wire :arr2_C_CASCADEINLATB
  wire :arr2_C_CASCADEINREGA
  wire :arr2_C_CASCADEINREGB
  wire :arr2_C_DIB, width: 32
  wire :arr2_C_DIPB, width: 4
  wire :arr2_C_REGCEA
  wire :arr2_C_REGCEB
  wire :arr2_C_WEA, width: 4
  wire :arr2_C_WEB, width: 4
  wire :arr3_D_CASCADEOUTLATA
  wire :arr3_D_CASCADEOUTLATB
  wire :arr3_D_CASCADEOUTREGA
  wire :arr3_D_CASCADEOUTREGB
  wire :arr3_D_DOA, width: 32
  wire :arr3_D_DOB, width: 32
  wire :arr3_D_DOPA, width: 4
  wire :arr3_D_DOPB, width: 4
  wire :arr3_D_CASCADEINLATA
  wire :arr3_D_CASCADEINLATB
  wire :arr3_D_CASCADEINREGA
  wire :arr3_D_CASCADEINREGB
  wire :arr3_D_DIB, width: 32
  wire :arr3_D_DIPB, width: 4
  wire :arr3_D_REGCEA
  wire :arr3_D_REGCEB
  wire :arr3_D_WEA, width: 4
  wire :arr3_D_WEB, width: 4
  wire :arr4_E_CASCADEOUTLATA
  wire :arr4_E_CASCADEOUTLATB
  wire :arr4_E_CASCADEOUTREGA
  wire :arr4_E_CASCADEOUTREGB
  wire :arr4_E_DOA, width: 32
  wire :arr4_E_DOB, width: 32
  wire :arr4_E_DOPA, width: 4
  wire :arr4_E_DOPB, width: 4
  wire :arr4_E_CASCADEINLATA
  wire :arr4_E_CASCADEINLATB
  wire :arr4_E_CASCADEINREGA
  wire :arr4_E_CASCADEINREGB
  wire :arr4_E_DIB, width: 32
  wire :arr4_E_DIPB, width: 4
  wire :arr4_E_REGCEA
  wire :arr4_E_REGCEB
  wire :arr4_E_WEA, width: 4
  wire :arr4_E_WEB, width: 4
  wire :arr5_F_CASCADEOUTLATA
  wire :arr5_F_CASCADEOUTLATB
  wire :arr5_F_CASCADEOUTREGA
  wire :arr5_F_CASCADEOUTREGB
  wire :arr5_F_DOA, width: 32
  wire :arr5_F_DOB, width: 32
  wire :arr5_F_DOPA, width: 4
  wire :arr5_F_DOPB, width: 4
  wire :arr5_F_CASCADEINLATA
  wire :arr5_F_CASCADEINLATB
  wire :arr5_F_CASCADEINREGA
  wire :arr5_F_CASCADEINREGB
  wire :arr5_F_DIB, width: 32
  wire :arr5_F_DIPB, width: 4
  wire :arr5_F_REGCEA
  wire :arr5_F_REGCEB
  wire :arr5_F_WEA, width: 4
  wire :arr5_F_WEB, width: 4
  wire :arr6_G_CASCADEOUTLATA
  wire :arr6_G_CASCADEOUTLATB
  wire :arr6_G_CASCADEOUTREGA
  wire :arr6_G_CASCADEOUTREGB
  wire :arr6_G_DOA, width: 32
  wire :arr6_G_DOB, width: 32
  wire :arr6_G_DOPA, width: 4
  wire :arr6_G_DOPB, width: 4
  wire :arr6_G_CASCADEINLATA
  wire :arr6_G_CASCADEINLATB
  wire :arr6_G_CASCADEINREGA
  wire :arr6_G_CASCADEINREGB
  wire :arr6_G_DIB, width: 32
  wire :arr6_G_DIPB, width: 4
  wire :arr6_G_REGCEA
  wire :arr6_G_REGCEB
  wire :arr6_G_WEA, width: 4
  wire :arr6_G_WEB, width: 4
  wire :arr7_H_CASCADEOUTLATA
  wire :arr7_H_CASCADEOUTLATB
  wire :arr7_H_CASCADEOUTREGA
  wire :arr7_H_CASCADEOUTREGB
  wire :arr7_H_DOA, width: 32
  wire :arr7_H_DOB, width: 32
  wire :arr7_H_DOPA, width: 4
  wire :arr7_H_DOPB, width: 4
  wire :arr7_H_CASCADEINLATA
  wire :arr7_H_CASCADEINLATB
  wire :arr7_H_CASCADEINREGA
  wire :arr7_H_CASCADEINREGB
  wire :arr7_H_DIB, width: 32
  wire :arr7_H_DIPB, width: 4
  wire :arr7_H_REGCEA
  wire :arr7_H_REGCEB
  wire :arr7_H_WEA, width: 4
  wire :arr7_H_WEB, width: 4
  wire :rd_act_reg_scin
  wire :rd_act_reg_scout
  wire :data_out_reg_scin, width: 272
  wire :data_out_reg_scout, width: 272
  wire :ramb_data_in_0_0
  wire :ramb_data_in_1_1
  wire :ramb_data_in_2_2
  wire :ramb_data_in_3_3
  wire :ramb_data_in_4_4
  wire :ramb_data_in_5_5
  wire :ramb_data_in_6_6
  wire :ramb_data_in_7_7
  wire :ramb_data_in_8_8
  wire :ramb_data_in_9_9
  wire :ramb_data_in_10_10
  wire :ramb_data_in_11_11
  wire :ramb_data_in_12_12
  wire :ramb_data_in_13_13
  wire :ramb_data_in_14_14
  wire :ramb_data_in_15_15
  wire :ramb_data_in_16_16
  wire :ramb_data_in_17_17
  wire :ramb_data_in_18_18
  wire :ramb_data_in_19_19
  wire :ramb_data_in_20_20
  wire :ramb_data_in_21_21
  wire :ramb_data_in_22_22
  wire :ramb_data_in_23_23
  wire :ramb_data_in_24_24
  wire :ramb_data_in_25_25
  wire :ramb_data_in_26_26
  wire :ramb_data_in_27_27
  wire :ramb_data_in_28_28
  wire :ramb_data_in_29_29
  wire :ramb_data_in_30_30
  wire :ramb_data_in_31_31
  wire :ramb_data_in_32_32
  wire :ramb_data_in_33_33
  wire :arr_data_in_7_0, width: 8
  wire :arr_data_in_15_8, width: 8
  wire :arr_data_in_23_16, width: 8
  wire :arr_data_in_31_24, width: 8
  wire :arr_par_in_0_0
  wire :arr_par_in_1_1
  wire :arr_par_in_2_2
  wire :arr_par_in_3_3
  wire :arr_data_out_pad_0_0
  wire :arr_data_out_pad_8_1, width: 8
  wire :arr_data_out_pad_9_9
  wire :arr_data_out_pad_17_10, width: 8
  wire :arr_data_out_pad_18_18
  wire :arr_data_out_pad_26_19, width: 8
  wire :arr_data_out_pad_27_27
  wire :arr_data_out_pad_35_28, width: 8
  wire :arr_data_out_pad_36_36
  wire :arr_data_out_pad_44_37, width: 8
  wire :arr_data_out_pad_45_45
  wire :arr_data_out_pad_53_46, width: 8
  wire :arr_data_out_pad_54_54
  wire :arr_data_out_pad_62_55, width: 8
  wire :arr_data_out_pad_63_63
  wire :arr_data_out_pad_71_64, width: 8
  wire :arr_data_out_pad_72_72
  wire :arr_data_out_pad_80_73, width: 8
  wire :arr_data_out_pad_81_81
  wire :arr_data_out_pad_89_82, width: 8
  wire :arr_data_out_pad_90_90
  wire :arr_data_out_pad_98_91, width: 8
  wire :arr_data_out_pad_99_99
  wire :arr_data_out_pad_107_100, width: 8
  wire :arr_data_out_pad_108_108
  wire :arr_data_out_pad_116_109, width: 8
  wire :arr_data_out_pad_117_117
  wire :arr_data_out_pad_125_118, width: 8
  wire :arr_data_out_pad_126_126
  wire :arr_data_out_pad_134_127, width: 8
  wire :arr_data_out_pad_135_135
  wire :arr_data_out_pad_143_136, width: 8
  wire :arr_data_out_pad_144_144
  wire :arr_data_out_pad_152_145, width: 8
  wire :arr_data_out_pad_153_153
  wire :arr_data_out_pad_161_154, width: 8
  wire :arr_data_out_pad_162_162
  wire :arr_data_out_pad_170_163, width: 8
  wire :arr_data_out_pad_171_171
  wire :arr_data_out_pad_179_172, width: 8
  wire :arr_data_out_pad_180_180
  wire :arr_data_out_pad_188_181, width: 8
  wire :arr_data_out_pad_189_189
  wire :arr_data_out_pad_197_190, width: 8
  wire :arr_data_out_pad_198_198
  wire :arr_data_out_pad_206_199, width: 8
  wire :arr_data_out_pad_207_207
  wire :arr_data_out_pad_215_208, width: 8
  wire :arr_data_out_pad_216_216
  wire :arr_data_out_pad_224_217, width: 8
  wire :arr_data_out_pad_225_225
  wire :arr_data_out_pad_233_226, width: 8
  wire :arr_data_out_pad_234_234
  wire :arr_data_out_pad_242_235, width: 8
  wire :arr_data_out_pad_243_243
  wire :arr_data_out_pad_251_244, width: 8
  wire :arr_data_out_pad_252_252
  wire :arr_data_out_pad_260_253, width: 8
  wire :arr_data_out_pad_261_261
  wire :arr_data_out_pad_269_262, width: 8
  wire :arr_data_out_pad_270_270
  wire :arr_data_out_pad_278_271, width: 8
  wire :arr_data_out_pad_279_279
  wire :arr_data_out_pad_287_280, width: 8
  wire :rd_addr0_5_5
  wire :rd_addr0_6_6
  wire :rd_addr0_7_7
  wire :rd_addr0_8_8
  wire :rd_addr0_9_9
  wire :rd_addr0_10_10
  wire :wr_addr_5_5
  wire :wr_addr_6_6
  wire :wr_addr_7_7
  wire :wr_addr_8_8
  wire :wr_addr_9_9
  wire :wr_addr_10_10
  wire :data_out_d_33_0, width: 34
  wire :data_out_d_67_34, width: 34
  wire :data_out_d_101_68, width: 34
  wire :data_out_d_135_102, width: 34
  wire :data_out_d_169_136, width: 34
  wire :data_out_d_203_170, width: 34
  wire :data_out_d_237_204, width: 34
  wire :data_out_d_271_238, width: 34
  wire :arr_data_concat_35_0, width: 36
  wire :arr_data_concat_71_36, width: 36
  wire :arr_data_concat_107_72, width: 36
  wire :arr_data_concat_143_108, width: 36
  wire :arr_data_concat_179_144, width: 36
  wire :arr_data_concat_215_180, width: 36
  wire :arr_data_concat_251_216, width: 36
  wire :arr_data_concat_287_252, width: 36
  wire :ramb_data_p0_concat_35_0, width: 36
  wire :ramb_data_p0_concat_71_36, width: 36
  wire :ramb_data_p0_concat_107_72, width: 36
  wire :ramb_data_p0_concat_143_108, width: 36
  wire :ramb_data_p0_concat_179_144, width: 36
  wire :ramb_data_p0_concat_215_180, width: 36
  wire :ramb_data_p0_concat_251_216, width: 36
  wire :ramb_data_p0_concat_287_252, width: 36
  wire :write_enable_way_3_0, width: 4
  wire :write_enable_way_7_4, width: 4
  wire :write_enable_way_11_8, width: 4
  wire :write_enable_way_15_12, width: 4
  wire :write_enable_way_19_16, width: 4
  wire :write_enable_way_23_20, width: 4
  wire :write_enable_way_27_24, width: 4
  wire :write_enable_way_31_28, width: 4

  instance :arr0_A, Ramb36
  port [:arr0_A, :CASCADEOUTLATA] => :arr0_A_CASCADEOUTLATA
  port [:arr0_A, :CASCADEOUTLATB] => :arr0_A_CASCADEOUTLATB
  port [:arr0_A, :CASCADEOUTREGA] => :arr0_A_CASCADEOUTREGA
  port [:arr0_A, :CASCADEOUTREGB] => :arr0_A_CASCADEOUTREGB
  port [:arr0_A, :DOA] => :arr0_A_DOA
  port [:arr0_A, :DOB] => :arr0_A_DOB
  port [:arr0_A, :DOPA] => :arr0_A_DOPA
  port [:arr0_A, :DOPB] => :arr0_A_DOPB
  port :ramb_addr_wr_rd0 => [:arr0_A, :ADDRA]
  port :ramb_addr_rd1 => [:arr0_A, :ADDRB]
  port :arr0_A_CASCADEINLATA => [:arr0_A, :CASCADEINLATA]
  port :arr0_A_CASCADEINLATB => [:arr0_A, :CASCADEINLATB]
  port :arr0_A_CASCADEINREGA => [:arr0_A, :CASCADEINREGA]
  port :arr0_A_CASCADEINREGB => [:arr0_A, :CASCADEINREGB]
  port :clk => [:arr0_A, :CLKA]
  port :clk => [:arr0_A, :CLKB]
  port :arr_data_in => [:arr0_A, :DIA]
  port :arr0_A_DIB => [:arr0_A, :DIB]
  port :arr_par_in => [:arr0_A, :DIPA]
  port :arr0_A_DIPB => [:arr0_A, :DIPB]
  port :write_en => [:arr0_A, :ENA]
  port :rd_act => [:arr0_A, :ENB]
  port :arr0_A_REGCEA => [:arr0_A, :REGCEA]
  port :arr0_A_REGCEB => [:arr0_A, :REGCEB]
  port :rst => [:arr0_A, :SSRA]
  port :rst => [:arr0_A, :SSRB]
  port :arr0_A_WEA => [:arr0_A, :WEA]
  port :arr0_A_WEB => [:arr0_A, :WEB]

  instance :arr1_B, Ramb36
  port [:arr1_B, :CASCADEOUTLATA] => :arr1_B_CASCADEOUTLATA
  port [:arr1_B, :CASCADEOUTLATB] => :arr1_B_CASCADEOUTLATB
  port [:arr1_B, :CASCADEOUTREGA] => :arr1_B_CASCADEOUTREGA
  port [:arr1_B, :CASCADEOUTREGB] => :arr1_B_CASCADEOUTREGB
  port [:arr1_B, :DOA] => :arr1_B_DOA
  port [:arr1_B, :DOB] => :arr1_B_DOB
  port [:arr1_B, :DOPA] => :arr1_B_DOPA
  port [:arr1_B, :DOPB] => :arr1_B_DOPB
  port :ramb_addr_wr_rd0 => [:arr1_B, :ADDRA]
  port :ramb_addr_rd1 => [:arr1_B, :ADDRB]
  port :arr1_B_CASCADEINLATA => [:arr1_B, :CASCADEINLATA]
  port :arr1_B_CASCADEINLATB => [:arr1_B, :CASCADEINLATB]
  port :arr1_B_CASCADEINREGA => [:arr1_B, :CASCADEINREGA]
  port :arr1_B_CASCADEINREGB => [:arr1_B, :CASCADEINREGB]
  port :clk => [:arr1_B, :CLKA]
  port :clk => [:arr1_B, :CLKB]
  port :arr_data_in => [:arr1_B, :DIA]
  port :arr1_B_DIB => [:arr1_B, :DIB]
  port :arr_par_in => [:arr1_B, :DIPA]
  port :arr1_B_DIPB => [:arr1_B, :DIPB]
  port :write_en => [:arr1_B, :ENA]
  port :rd_act => [:arr1_B, :ENB]
  port :arr1_B_REGCEA => [:arr1_B, :REGCEA]
  port :arr1_B_REGCEB => [:arr1_B, :REGCEB]
  port :rst => [:arr1_B, :SSRA]
  port :rst => [:arr1_B, :SSRB]
  port :arr1_B_WEA => [:arr1_B, :WEA]
  port :arr1_B_WEB => [:arr1_B, :WEB]

  instance :arr2_C, Ramb36
  port [:arr2_C, :CASCADEOUTLATA] => :arr2_C_CASCADEOUTLATA
  port [:arr2_C, :CASCADEOUTLATB] => :arr2_C_CASCADEOUTLATB
  port [:arr2_C, :CASCADEOUTREGA] => :arr2_C_CASCADEOUTREGA
  port [:arr2_C, :CASCADEOUTREGB] => :arr2_C_CASCADEOUTREGB
  port [:arr2_C, :DOA] => :arr2_C_DOA
  port [:arr2_C, :DOB] => :arr2_C_DOB
  port [:arr2_C, :DOPA] => :arr2_C_DOPA
  port [:arr2_C, :DOPB] => :arr2_C_DOPB
  port :ramb_addr_wr_rd0 => [:arr2_C, :ADDRA]
  port :ramb_addr_rd1 => [:arr2_C, :ADDRB]
  port :arr2_C_CASCADEINLATA => [:arr2_C, :CASCADEINLATA]
  port :arr2_C_CASCADEINLATB => [:arr2_C, :CASCADEINLATB]
  port :arr2_C_CASCADEINREGA => [:arr2_C, :CASCADEINREGA]
  port :arr2_C_CASCADEINREGB => [:arr2_C, :CASCADEINREGB]
  port :clk => [:arr2_C, :CLKA]
  port :clk => [:arr2_C, :CLKB]
  port :arr_data_in => [:arr2_C, :DIA]
  port :arr2_C_DIB => [:arr2_C, :DIB]
  port :arr_par_in => [:arr2_C, :DIPA]
  port :arr2_C_DIPB => [:arr2_C, :DIPB]
  port :write_en => [:arr2_C, :ENA]
  port :rd_act => [:arr2_C, :ENB]
  port :arr2_C_REGCEA => [:arr2_C, :REGCEA]
  port :arr2_C_REGCEB => [:arr2_C, :REGCEB]
  port :rst => [:arr2_C, :SSRA]
  port :rst => [:arr2_C, :SSRB]
  port :arr2_C_WEA => [:arr2_C, :WEA]
  port :arr2_C_WEB => [:arr2_C, :WEB]

  instance :arr3_D, Ramb36
  port [:arr3_D, :CASCADEOUTLATA] => :arr3_D_CASCADEOUTLATA
  port [:arr3_D, :CASCADEOUTLATB] => :arr3_D_CASCADEOUTLATB
  port [:arr3_D, :CASCADEOUTREGA] => :arr3_D_CASCADEOUTREGA
  port [:arr3_D, :CASCADEOUTREGB] => :arr3_D_CASCADEOUTREGB
  port [:arr3_D, :DOA] => :arr3_D_DOA
  port [:arr3_D, :DOB] => :arr3_D_DOB
  port [:arr3_D, :DOPA] => :arr3_D_DOPA
  port [:arr3_D, :DOPB] => :arr3_D_DOPB
  port :ramb_addr_wr_rd0 => [:arr3_D, :ADDRA]
  port :ramb_addr_rd1 => [:arr3_D, :ADDRB]
  port :arr3_D_CASCADEINLATA => [:arr3_D, :CASCADEINLATA]
  port :arr3_D_CASCADEINLATB => [:arr3_D, :CASCADEINLATB]
  port :arr3_D_CASCADEINREGA => [:arr3_D, :CASCADEINREGA]
  port :arr3_D_CASCADEINREGB => [:arr3_D, :CASCADEINREGB]
  port :clk => [:arr3_D, :CLKA]
  port :clk => [:arr3_D, :CLKB]
  port :arr_data_in => [:arr3_D, :DIA]
  port :arr3_D_DIB => [:arr3_D, :DIB]
  port :arr_par_in => [:arr3_D, :DIPA]
  port :arr3_D_DIPB => [:arr3_D, :DIPB]
  port :write_en => [:arr3_D, :ENA]
  port :rd_act => [:arr3_D, :ENB]
  port :arr3_D_REGCEA => [:arr3_D, :REGCEA]
  port :arr3_D_REGCEB => [:arr3_D, :REGCEB]
  port :rst => [:arr3_D, :SSRA]
  port :rst => [:arr3_D, :SSRB]
  port :arr3_D_WEA => [:arr3_D, :WEA]
  port :arr3_D_WEB => [:arr3_D, :WEB]

  instance :arr4_E, Ramb36
  port [:arr4_E, :CASCADEOUTLATA] => :arr4_E_CASCADEOUTLATA
  port [:arr4_E, :CASCADEOUTLATB] => :arr4_E_CASCADEOUTLATB
  port [:arr4_E, :CASCADEOUTREGA] => :arr4_E_CASCADEOUTREGA
  port [:arr4_E, :CASCADEOUTREGB] => :arr4_E_CASCADEOUTREGB
  port [:arr4_E, :DOA] => :arr4_E_DOA
  port [:arr4_E, :DOB] => :arr4_E_DOB
  port [:arr4_E, :DOPA] => :arr4_E_DOPA
  port [:arr4_E, :DOPB] => :arr4_E_DOPB
  port :ramb_addr_wr_rd0 => [:arr4_E, :ADDRA]
  port :ramb_addr_rd1 => [:arr4_E, :ADDRB]
  port :arr4_E_CASCADEINLATA => [:arr4_E, :CASCADEINLATA]
  port :arr4_E_CASCADEINLATB => [:arr4_E, :CASCADEINLATB]
  port :arr4_E_CASCADEINREGA => [:arr4_E, :CASCADEINREGA]
  port :arr4_E_CASCADEINREGB => [:arr4_E, :CASCADEINREGB]
  port :clk => [:arr4_E, :CLKA]
  port :clk => [:arr4_E, :CLKB]
  port :arr_data_in => [:arr4_E, :DIA]
  port :arr4_E_DIB => [:arr4_E, :DIB]
  port :arr_par_in => [:arr4_E, :DIPA]
  port :arr4_E_DIPB => [:arr4_E, :DIPB]
  port :write_en => [:arr4_E, :ENA]
  port :rd_act => [:arr4_E, :ENB]
  port :arr4_E_REGCEA => [:arr4_E, :REGCEA]
  port :arr4_E_REGCEB => [:arr4_E, :REGCEB]
  port :rst => [:arr4_E, :SSRA]
  port :rst => [:arr4_E, :SSRB]
  port :arr4_E_WEA => [:arr4_E, :WEA]
  port :arr4_E_WEB => [:arr4_E, :WEB]

  instance :arr5_F, Ramb36
  port [:arr5_F, :CASCADEOUTLATA] => :arr5_F_CASCADEOUTLATA
  port [:arr5_F, :CASCADEOUTLATB] => :arr5_F_CASCADEOUTLATB
  port [:arr5_F, :CASCADEOUTREGA] => :arr5_F_CASCADEOUTREGA
  port [:arr5_F, :CASCADEOUTREGB] => :arr5_F_CASCADEOUTREGB
  port [:arr5_F, :DOA] => :arr5_F_DOA
  port [:arr5_F, :DOB] => :arr5_F_DOB
  port [:arr5_F, :DOPA] => :arr5_F_DOPA
  port [:arr5_F, :DOPB] => :arr5_F_DOPB
  port :ramb_addr_wr_rd0 => [:arr5_F, :ADDRA]
  port :ramb_addr_rd1 => [:arr5_F, :ADDRB]
  port :arr5_F_CASCADEINLATA => [:arr5_F, :CASCADEINLATA]
  port :arr5_F_CASCADEINLATB => [:arr5_F, :CASCADEINLATB]
  port :arr5_F_CASCADEINREGA => [:arr5_F, :CASCADEINREGA]
  port :arr5_F_CASCADEINREGB => [:arr5_F, :CASCADEINREGB]
  port :clk => [:arr5_F, :CLKA]
  port :clk => [:arr5_F, :CLKB]
  port :arr_data_in => [:arr5_F, :DIA]
  port :arr5_F_DIB => [:arr5_F, :DIB]
  port :arr_par_in => [:arr5_F, :DIPA]
  port :arr5_F_DIPB => [:arr5_F, :DIPB]
  port :write_en => [:arr5_F, :ENA]
  port :rd_act => [:arr5_F, :ENB]
  port :arr5_F_REGCEA => [:arr5_F, :REGCEA]
  port :arr5_F_REGCEB => [:arr5_F, :REGCEB]
  port :rst => [:arr5_F, :SSRA]
  port :rst => [:arr5_F, :SSRB]
  port :arr5_F_WEA => [:arr5_F, :WEA]
  port :arr5_F_WEB => [:arr5_F, :WEB]

  instance :arr6_G, Ramb36
  port [:arr6_G, :CASCADEOUTLATA] => :arr6_G_CASCADEOUTLATA
  port [:arr6_G, :CASCADEOUTLATB] => :arr6_G_CASCADEOUTLATB
  port [:arr6_G, :CASCADEOUTREGA] => :arr6_G_CASCADEOUTREGA
  port [:arr6_G, :CASCADEOUTREGB] => :arr6_G_CASCADEOUTREGB
  port [:arr6_G, :DOA] => :arr6_G_DOA
  port [:arr6_G, :DOB] => :arr6_G_DOB
  port [:arr6_G, :DOPA] => :arr6_G_DOPA
  port [:arr6_G, :DOPB] => :arr6_G_DOPB
  port :ramb_addr_wr_rd0 => [:arr6_G, :ADDRA]
  port :ramb_addr_rd1 => [:arr6_G, :ADDRB]
  port :arr6_G_CASCADEINLATA => [:arr6_G, :CASCADEINLATA]
  port :arr6_G_CASCADEINLATB => [:arr6_G, :CASCADEINLATB]
  port :arr6_G_CASCADEINREGA => [:arr6_G, :CASCADEINREGA]
  port :arr6_G_CASCADEINREGB => [:arr6_G, :CASCADEINREGB]
  port :clk => [:arr6_G, :CLKA]
  port :clk => [:arr6_G, :CLKB]
  port :arr_data_in => [:arr6_G, :DIA]
  port :arr6_G_DIB => [:arr6_G, :DIB]
  port :arr_par_in => [:arr6_G, :DIPA]
  port :arr6_G_DIPB => [:arr6_G, :DIPB]
  port :write_en => [:arr6_G, :ENA]
  port :rd_act => [:arr6_G, :ENB]
  port :arr6_G_REGCEA => [:arr6_G, :REGCEA]
  port :arr6_G_REGCEB => [:arr6_G, :REGCEB]
  port :rst => [:arr6_G, :SSRA]
  port :rst => [:arr6_G, :SSRB]
  port :arr6_G_WEA => [:arr6_G, :WEA]
  port :arr6_G_WEB => [:arr6_G, :WEB]

  instance :arr7_H, Ramb36
  port [:arr7_H, :CASCADEOUTLATA] => :arr7_H_CASCADEOUTLATA
  port [:arr7_H, :CASCADEOUTLATB] => :arr7_H_CASCADEOUTLATB
  port [:arr7_H, :CASCADEOUTREGA] => :arr7_H_CASCADEOUTREGA
  port [:arr7_H, :CASCADEOUTREGB] => :arr7_H_CASCADEOUTREGB
  port [:arr7_H, :DOA] => :arr7_H_DOA
  port [:arr7_H, :DOB] => :arr7_H_DOB
  port [:arr7_H, :DOPA] => :arr7_H_DOPA
  port [:arr7_H, :DOPB] => :arr7_H_DOPB
  port :ramb_addr_wr_rd0 => [:arr7_H, :ADDRA]
  port :ramb_addr_rd1 => [:arr7_H, :ADDRB]
  port :arr7_H_CASCADEINLATA => [:arr7_H, :CASCADEINLATA]
  port :arr7_H_CASCADEINLATB => [:arr7_H, :CASCADEINLATB]
  port :arr7_H_CASCADEINREGA => [:arr7_H, :CASCADEINREGA]
  port :arr7_H_CASCADEINREGB => [:arr7_H, :CASCADEINREGB]
  port :clk => [:arr7_H, :CLKA]
  port :clk => [:arr7_H, :CLKB]
  port :arr_data_in => [:arr7_H, :DIA]
  port :arr7_H_DIB => [:arr7_H, :DIB]
  port :arr_par_in => [:arr7_H, :DIPA]
  port :arr7_H_DIPB => [:arr7_H, :DIPB]
  port :write_en => [:arr7_H, :ENA]
  port :rd_act => [:arr7_H, :ENB]
  port :arr7_H_REGCEA => [:arr7_H, :REGCEA]
  port :arr7_H_REGCEB => [:arr7_H, :REGCEB]
  port :rst => [:arr7_H, :SSRA]
  port :rst => [:arr7_H, :SSRB]
  port :arr7_H_WEA => [:arr7_H, :WEA]
  port :arr7_H_WEB => [:arr7_H, :WEB]

  instance :rd_act_reg, TriRlmlatchP
  port :vdd => [:rd_act_reg, :vd]
  port :gnd => [:rd_act_reg, :gd]
  port :clk => [:rd_act_reg, :clk]
  port :rst => [:rd_act_reg, :rst]
  port :tiup => [:rd_act_reg, :act]
  port :func_sl_force => [:rd_act_reg, :force_t]
  port :func_sl_thold_0_b => [:rd_act_reg, :thold_b]
  port :d_mode_dc => [:rd_act_reg, :d_mode]
  port :sg_0 => [:rd_act_reg, :sg]
  port :delay_lclkr_dc => [:rd_act_reg, :delay_lclkr]
  port :mpw1_dc_b => [:rd_act_reg, :mpw1_b]
  port :mpw2_dc_b => [:rd_act_reg, :mpw2_b]
  port :rd_act_reg_scin => [:rd_act_reg, :scin]
  port :rd_act_d => [:rd_act_reg, :din]
  port [:rd_act_reg, :scout] => :rd_act_reg_scout
  port [:rd_act_reg, :dout] => :rd_act_q

  instance :data_out_reg, TriRlmregP223
  port :vdd => [:data_out_reg, :vd]
  port :gnd => [:data_out_reg, :gd]
  port :clk => [:data_out_reg, :clk]
  port :rst => [:data_out_reg, :rst]
  port :rd_act_q => [:data_out_reg, :act]
  port :func_sl_force => [:data_out_reg, :force_t]
  port :func_sl_thold_0_b => [:data_out_reg, :thold_b]
  port :d_mode_dc => [:data_out_reg, :d_mode]
  port :sg_0 => [:data_out_reg, :sg]
  port :delay_lclkr_dc => [:data_out_reg, :delay_lclkr]
  port :mpw1_dc_b => [:data_out_reg, :mpw1_b]
  port :mpw2_dc_b => [:data_out_reg, :mpw2_b]
  port :data_out_reg_scin => [:data_out_reg, :scin]
  port :data_out_d => [:data_out_reg, :din]
  port [:data_out_reg, :scout] => :data_out_reg_scout
  port [:data_out_reg, :dout] => :data_out_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 36)
    ramb_addr_rd1 <= rd_addr0
    write_en <= reduce_or(write_enable)
    ramb_addr_wr_rd0 <= wr_addr
    rd_act_d <= rd_act
    data_out <= data_out_q
    abst_scan_out <= tidn[35]
    time_scan_out <= tidn[35]
    repr_scan_out <= tidn[35]
    bo_pc_failout <= tidn[35..32]
    bo_pc_diagloop <= tidn[35..32]
    _unused_1 = cat(
      cascadeoutlata, cascadeoutlatb, cascadeoutrega, cascadeoutregb, tiup, wr_act,
      ramb_data_p0_concat, gnd, vdd, vcs, sg_0, abst_sl_thold_0, ary_nsl_thold_0, time_sl_thold_0,
      repr_sl_thold_0, g8t_clkoff_dc_b, ccflush_dc, scan_dis_dc_b, scan_diag_dc, g8t_d_mode_dc,
      g8t_mpw1_dc_b, g8t_mpw2_dc_b, g8t_delay_lclkr_dc, wr_abst_act, rd0_abst_act, abist_di,
      abist_bw_odd, abist_bw_even, abist_wr_adr, abist_rd0_adr, tc_lbist_ary_wrt_thru_dc, abist_ena_1,
      abist_g8t_rd0_comp_ena, abist_raw_dc_b, obs0_abist_cmp, abst_scan_in, time_scan_in,
      repr_scan_in, lcb_bolt_sl_thold_0, pc_bo_enable_2, pc_bo_reset, pc_bo_unload, pc_bo_repair,
      pc_bo_shdata, pc_bo_select, tri_lcb_mpw1_dc_b, tri_lcb_mpw2_dc_b, tri_lcb_delay_lclkr_dc,
      tri_lcb_clkoff_dc_b, tri_lcb_act_dis_dc, addr_rd_23, addr_rd_45, addr_rd_67, arr_data_concat
    )
    unused <= reduce_or(_unused_1)
    siv <= cat(data_out_reg_scout, func_scan_in)
    func_scan_out <= rd_act_reg_scout
    arr0_A_CASCADEINLATA <= lit(0, width: 1)
    arr0_A_CASCADEINLATB <= lit(0, width: 1)
    arr0_A_CASCADEINREGA <= lit(0, width: 1)
    arr0_A_CASCADEINREGB <= lit(0, width: 1)
    arr0_A_DIB <= tidn[35..4]
    arr0_A_DIPB <= tidn[3..0]
    arr0_A_REGCEA <= lit(0, width: 1)
    arr0_A_REGCEB <= lit(0, width: 1)
    arr0_A_WEA <= write_enable_way_31_28
    arr0_A_WEB <= tidn[35..32]
    arr1_B_CASCADEINLATA <= lit(0, width: 1)
    arr1_B_CASCADEINLATB <= lit(0, width: 1)
    arr1_B_CASCADEINREGA <= lit(0, width: 1)
    arr1_B_CASCADEINREGB <= lit(0, width: 1)
    arr1_B_DIB <= tidn[35..4]
    arr1_B_DIPB <= tidn[3..0]
    arr1_B_REGCEA <= lit(0, width: 1)
    arr1_B_REGCEB <= lit(0, width: 1)
    arr1_B_WEA <= write_enable_way_27_24
    arr1_B_WEB <= tidn[35..32]
    arr2_C_CASCADEINLATA <= lit(0, width: 1)
    arr2_C_CASCADEINLATB <= lit(0, width: 1)
    arr2_C_CASCADEINREGA <= lit(0, width: 1)
    arr2_C_CASCADEINREGB <= lit(0, width: 1)
    arr2_C_DIB <= tidn[35..4]
    arr2_C_DIPB <= tidn[3..0]
    arr2_C_REGCEA <= lit(0, width: 1)
    arr2_C_REGCEB <= lit(0, width: 1)
    arr2_C_WEA <= write_enable_way_23_20
    arr2_C_WEB <= tidn[35..32]
    arr3_D_CASCADEINLATA <= lit(0, width: 1)
    arr3_D_CASCADEINLATB <= lit(0, width: 1)
    arr3_D_CASCADEINREGA <= lit(0, width: 1)
    arr3_D_CASCADEINREGB <= lit(0, width: 1)
    arr3_D_DIB <= tidn[35..4]
    arr3_D_DIPB <= tidn[3..0]
    arr3_D_REGCEA <= lit(0, width: 1)
    arr3_D_REGCEB <= lit(0, width: 1)
    arr3_D_WEA <= write_enable_way_19_16
    arr3_D_WEB <= tidn[35..32]
    arr4_E_CASCADEINLATA <= lit(0, width: 1)
    arr4_E_CASCADEINLATB <= lit(0, width: 1)
    arr4_E_CASCADEINREGA <= lit(0, width: 1)
    arr4_E_CASCADEINREGB <= lit(0, width: 1)
    arr4_E_DIB <= tidn[35..4]
    arr4_E_DIPB <= tidn[3..0]
    arr4_E_REGCEA <= lit(0, width: 1)
    arr4_E_REGCEB <= lit(0, width: 1)
    arr4_E_WEA <= write_enable_way_15_12
    arr4_E_WEB <= tidn[35..32]
    arr5_F_CASCADEINLATA <= lit(0, width: 1)
    arr5_F_CASCADEINLATB <= lit(0, width: 1)
    arr5_F_CASCADEINREGA <= lit(0, width: 1)
    arr5_F_CASCADEINREGB <= lit(0, width: 1)
    arr5_F_DIB <= tidn[35..4]
    arr5_F_DIPB <= tidn[3..0]
    arr5_F_REGCEA <= lit(0, width: 1)
    arr5_F_REGCEB <= lit(0, width: 1)
    arr5_F_WEA <= write_enable_way_11_8
    arr5_F_WEB <= tidn[35..32]
    arr6_G_CASCADEINLATA <= lit(0, width: 1)
    arr6_G_CASCADEINLATB <= lit(0, width: 1)
    arr6_G_CASCADEINREGA <= lit(0, width: 1)
    arr6_G_CASCADEINREGB <= lit(0, width: 1)
    arr6_G_DIB <= tidn[35..4]
    arr6_G_DIPB <= tidn[3..0]
    arr6_G_REGCEA <= lit(0, width: 1)
    arr6_G_REGCEB <= lit(0, width: 1)
    arr6_G_WEA <= write_enable_way_7_4
    arr6_G_WEB <= tidn[35..32]
    arr7_H_CASCADEINLATA <= lit(0, width: 1)
    arr7_H_CASCADEINLATB <= lit(0, width: 1)
    arr7_H_CASCADEINREGA <= lit(0, width: 1)
    arr7_H_CASCADEINREGB <= lit(0, width: 1)
    arr7_H_DIB <= tidn[35..4]
    arr7_H_DIPB <= tidn[3..0]
    arr7_H_REGCEA <= lit(0, width: 1)
    arr7_H_REGCEB <= lit(0, width: 1)
    arr7_H_WEA <= write_enable_way_3_0
    arr7_H_WEB <= tidn[35..32]
    rd_act_reg_scin <= data_out_reg_scout[271]
    data_out_reg_scin <= cat(data_out_reg_scout[270..0], func_scan_in)
    ramb_data_in_0_0 <= data_in[0]
    ramb_data_in_1_1 <= data_in[1]
    ramb_data_in_2_2 <= data_in[2]
    ramb_data_in_3_3 <= data_in[3]
    ramb_data_in_4_4 <= data_in[4]
    ramb_data_in_5_5 <= data_in[5]
    ramb_data_in_6_6 <= data_in[6]
    ramb_data_in_7_7 <= data_in[7]
    ramb_data_in_8_8 <= data_in[8]
    ramb_data_in_9_9 <= data_in[9]
    ramb_data_in_10_10 <= data_in[10]
    ramb_data_in_11_11 <= data_in[11]
    ramb_data_in_12_12 <= data_in[12]
    ramb_data_in_13_13 <= data_in[13]
    ramb_data_in_14_14 <= data_in[14]
    ramb_data_in_15_15 <= data_in[15]
    ramb_data_in_16_16 <= data_in[16]
    ramb_data_in_17_17 <= data_in[17]
    ramb_data_in_18_18 <= data_in[18]
    ramb_data_in_19_19 <= data_in[19]
    ramb_data_in_20_20 <= data_in[20]
    ramb_data_in_21_21 <= data_in[21]
    ramb_data_in_22_22 <= data_in[22]
    ramb_data_in_23_23 <= data_in[23]
    ramb_data_in_24_24 <= data_in[24]
    ramb_data_in_25_25 <= data_in[25]
    ramb_data_in_26_26 <= data_in[26]
    ramb_data_in_27_27 <= data_in[27]
    ramb_data_in_28_28 <= data_in[28]
    ramb_data_in_29_29 <= data_in[29]
    ramb_data_in_30_30 <= data_in[30]
    ramb_data_in_31_31 <= data_in[31]
    ramb_data_in_32_32 <= data_in[32]
    ramb_data_in_33_33 <= data_in[33]
    ramb_data_in <= cat(
      lit(0, width: 1), lit(0, width: 1), ramb_data_in_33_33, ramb_data_in_32_32, ramb_data_in_31_31,
      ramb_data_in_30_30, ramb_data_in_29_29, ramb_data_in_28_28, ramb_data_in_27_27,
      ramb_data_in_26_26, ramb_data_in_25_25, ramb_data_in_24_24, ramb_data_in_23_23,
      ramb_data_in_22_22, ramb_data_in_21_21, ramb_data_in_20_20, ramb_data_in_19_19,
      ramb_data_in_18_18, ramb_data_in_17_17, ramb_data_in_16_16, ramb_data_in_15_15,
      ramb_data_in_14_14, ramb_data_in_13_13, ramb_data_in_12_12, ramb_data_in_11_11,
      ramb_data_in_10_10, ramb_data_in_9_9, ramb_data_in_8_8, ramb_data_in_7_7, ramb_data_in_6_6,
      ramb_data_in_5_5, ramb_data_in_4_4, ramb_data_in_3_3, ramb_data_in_2_2, ramb_data_in_1_1,
      ramb_data_in_0_0
    )
    arr_data_in_7_0 <= cat(
      ramb_data_in_8_8, ramb_data_in_7_7, ramb_data_in_6_6, ramb_data_in_5_5, ramb_data_in_4_4,
      ramb_data_in_3_3, ramb_data_in_2_2, ramb_data_in_1_1
    )
    arr_data_in_15_8 <= cat(
      ramb_data_in_17_17, ramb_data_in_16_16, ramb_data_in_15_15, ramb_data_in_14_14,
      ramb_data_in_13_13, ramb_data_in_12_12, ramb_data_in_11_11, ramb_data_in_10_10
    )
    arr_data_in_23_16 <= cat(
      ramb_data_in_26_26, ramb_data_in_25_25, ramb_data_in_24_24, ramb_data_in_23_23,
      ramb_data_in_22_22, ramb_data_in_21_21, ramb_data_in_20_20, ramb_data_in_19_19
    )
    arr_data_in_31_24 <= cat(
      lit(0, width: 1), lit(0, width: 1), ramb_data_in_33_33, ramb_data_in_32_32, ramb_data_in_31_31,
      ramb_data_in_30_30, ramb_data_in_29_29, ramb_data_in_28_28
    )
    arr_data_in <= cat(arr_data_in_31_24, arr_data_in_23_16, arr_data_in_15_8, arr_data_in_7_0)
    arr_par_in_0_0 <= ramb_data_in_0_0
    arr_par_in_1_1 <= ramb_data_in_9_9
    arr_par_in_2_2 <= ramb_data_in_18_18
    arr_par_in_3_3 <= ramb_data_in_27_27
    arr_par_in <= cat(arr_par_in_3_3, arr_par_in_2_2, arr_par_in_1_1, arr_par_in_0_0)
    arr_data_out_pad_0_0 <= arr7_H_DOPB[0]
    arr_data_out_pad_8_1 <= arr7_H_DOB[7..0]
    arr_data_out_pad_9_9 <= arr7_H_DOPB[1]
    arr_data_out_pad_17_10 <= arr7_H_DOB[15..8]
    arr_data_out_pad_18_18 <= arr7_H_DOPB[2]
    arr_data_out_pad_26_19 <= arr7_H_DOB[23..16]
    arr_data_out_pad_27_27 <= arr7_H_DOPB[3]
    arr_data_out_pad_35_28 <= arr7_H_DOB[31..24]
    arr_data_out_pad_36_36 <= arr6_G_DOPB[0]
    arr_data_out_pad_44_37 <= arr6_G_DOB[7..0]
    arr_data_out_pad_45_45 <= arr6_G_DOPB[1]
    arr_data_out_pad_53_46 <= arr6_G_DOB[15..8]
    arr_data_out_pad_54_54 <= arr6_G_DOPB[2]
    arr_data_out_pad_62_55 <= arr6_G_DOB[23..16]
    arr_data_out_pad_63_63 <= arr6_G_DOPB[3]
    arr_data_out_pad_71_64 <= arr6_G_DOB[31..24]
    arr_data_out_pad_72_72 <= arr5_F_DOPB[0]
    arr_data_out_pad_80_73 <= arr5_F_DOB[7..0]
    arr_data_out_pad_81_81 <= arr5_F_DOPB[1]
    arr_data_out_pad_89_82 <= arr5_F_DOB[15..8]
    arr_data_out_pad_90_90 <= arr5_F_DOPB[2]
    arr_data_out_pad_98_91 <= arr5_F_DOB[23..16]
    arr_data_out_pad_99_99 <= arr5_F_DOPB[3]
    arr_data_out_pad_107_100 <= arr5_F_DOB[31..24]
    arr_data_out_pad_108_108 <= arr4_E_DOPB[0]
    arr_data_out_pad_116_109 <= arr4_E_DOB[7..0]
    arr_data_out_pad_117_117 <= arr4_E_DOPB[1]
    arr_data_out_pad_125_118 <= arr4_E_DOB[15..8]
    arr_data_out_pad_126_126 <= arr4_E_DOPB[2]
    arr_data_out_pad_134_127 <= arr4_E_DOB[23..16]
    arr_data_out_pad_135_135 <= arr4_E_DOPB[3]
    arr_data_out_pad_143_136 <= arr4_E_DOB[31..24]
    arr_data_out_pad_144_144 <= arr3_D_DOPB[0]
    arr_data_out_pad_152_145 <= arr3_D_DOB[7..0]
    arr_data_out_pad_153_153 <= arr3_D_DOPB[1]
    arr_data_out_pad_161_154 <= arr3_D_DOB[15..8]
    arr_data_out_pad_162_162 <= arr3_D_DOPB[2]
    arr_data_out_pad_170_163 <= arr3_D_DOB[23..16]
    arr_data_out_pad_171_171 <= arr3_D_DOPB[3]
    arr_data_out_pad_179_172 <= arr3_D_DOB[31..24]
    arr_data_out_pad_180_180 <= arr2_C_DOPB[0]
    arr_data_out_pad_188_181 <= arr2_C_DOB[7..0]
    arr_data_out_pad_189_189 <= arr2_C_DOPB[1]
    arr_data_out_pad_197_190 <= arr2_C_DOB[15..8]
    arr_data_out_pad_198_198 <= arr2_C_DOPB[2]
    arr_data_out_pad_206_199 <= arr2_C_DOB[23..16]
    arr_data_out_pad_207_207 <= arr2_C_DOPB[3]
    arr_data_out_pad_215_208 <= arr2_C_DOB[31..24]
    arr_data_out_pad_216_216 <= arr1_B_DOPB[0]
    arr_data_out_pad_224_217 <= arr1_B_DOB[7..0]
    arr_data_out_pad_225_225 <= arr1_B_DOPB[1]
    arr_data_out_pad_233_226 <= arr1_B_DOB[15..8]
    arr_data_out_pad_234_234 <= arr1_B_DOPB[2]
    arr_data_out_pad_242_235 <= arr1_B_DOB[23..16]
    arr_data_out_pad_243_243 <= arr1_B_DOPB[3]
    arr_data_out_pad_251_244 <= arr1_B_DOB[31..24]
    arr_data_out_pad_252_252 <= arr0_A_DOPB[0]
    arr_data_out_pad_260_253 <= arr0_A_DOB[7..0]
    arr_data_out_pad_261_261 <= arr0_A_DOPB[1]
    arr_data_out_pad_269_262 <= arr0_A_DOB[15..8]
    arr_data_out_pad_270_270 <= arr0_A_DOPB[2]
    arr_data_out_pad_278_271 <= arr0_A_DOB[23..16]
    arr_data_out_pad_279_279 <= arr0_A_DOPB[3]
    arr_data_out_pad_287_280 <= arr0_A_DOB[31..24]
    arr_data_out_pad <= cat(
      arr_data_out_pad_287_280, arr_data_out_pad_279_279, arr_data_out_pad_278_271,
      arr_data_out_pad_270_270, arr_data_out_pad_269_262, arr_data_out_pad_261_261,
      arr_data_out_pad_260_253, arr_data_out_pad_252_252, arr_data_out_pad_251_244,
      arr_data_out_pad_243_243, arr_data_out_pad_242_235, arr_data_out_pad_234_234,
      arr_data_out_pad_233_226, arr_data_out_pad_225_225, arr_data_out_pad_224_217,
      arr_data_out_pad_216_216, arr_data_out_pad_215_208, arr_data_out_pad_207_207,
      arr_data_out_pad_206_199, arr_data_out_pad_198_198, arr_data_out_pad_197_190,
      arr_data_out_pad_189_189, arr_data_out_pad_188_181, arr_data_out_pad_180_180,
      arr_data_out_pad_179_172, arr_data_out_pad_171_171, arr_data_out_pad_170_163,
      arr_data_out_pad_162_162, arr_data_out_pad_161_154, arr_data_out_pad_153_153,
      arr_data_out_pad_152_145, arr_data_out_pad_144_144, arr_data_out_pad_143_136,
      arr_data_out_pad_135_135, arr_data_out_pad_134_127, arr_data_out_pad_126_126,
      arr_data_out_pad_125_118, arr_data_out_pad_117_117, arr_data_out_pad_116_109,
      arr_data_out_pad_108_108, arr_data_out_pad_107_100, arr_data_out_pad_99_99,
      arr_data_out_pad_98_91, arr_data_out_pad_90_90, arr_data_out_pad_89_82, arr_data_out_pad_81_81,
      arr_data_out_pad_80_73, arr_data_out_pad_72_72, arr_data_out_pad_71_64, arr_data_out_pad_63_63,
      arr_data_out_pad_62_55, arr_data_out_pad_54_54, arr_data_out_pad_53_46, arr_data_out_pad_45_45,
      arr_data_out_pad_44_37, arr_data_out_pad_36_36, arr_data_out_pad_35_28, arr_data_out_pad_27_27,
      arr_data_out_pad_26_19, arr_data_out_pad_18_18, arr_data_out_pad_17_10, arr_data_out_pad_9_9,
      arr_data_out_pad_8_1, arr_data_out_pad_0_0
    )
    rd_addr0_5_5 <= addr_rd_01[0]
    rd_addr0_6_6 <= addr_rd_01[1]
    rd_addr0_7_7 <= addr_rd_01[2]
    rd_addr0_8_8 <= addr_rd_01[3]
    rd_addr0_9_9 <= addr_rd_01[4]
    rd_addr0_10_10 <= addr_rd_01[5]
    rd_addr0 <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      rd_addr0_10_10, rd_addr0_9_9, rd_addr0_8_8, rd_addr0_7_7, rd_addr0_6_6, rd_addr0_5_5,
      lit(0, width: 5)
    )
    wr_addr_5_5 <= addr_wr[0]
    wr_addr_6_6 <= addr_wr[1]
    wr_addr_7_7 <= addr_wr[2]
    wr_addr_8_8 <= addr_wr[3]
    wr_addr_9_9 <= addr_wr[4]
    wr_addr_10_10 <= addr_wr[5]
    wr_addr <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      wr_addr_10_10, wr_addr_9_9, wr_addr_8_8, wr_addr_7_7, wr_addr_6_6, wr_addr_5_5,
      lit(0, width: 5)
    )
    data_out_d_33_0 <= cat(
      arr7_H_DOB[29..24], arr_data_out_pad_27_27, arr_data_out_pad_26_19, arr_data_out_pad_18_18,
      arr_data_out_pad_17_10, arr_data_out_pad_9_9, arr_data_out_pad_8_1, arr_data_out_pad_0_0
    )
    data_out_d_67_34 <= cat(
      arr6_G_DOB[29..24], arr_data_out_pad_63_63, arr_data_out_pad_62_55, arr_data_out_pad_54_54,
      arr_data_out_pad_53_46, arr_data_out_pad_45_45, arr_data_out_pad_44_37, arr_data_out_pad_36_36
    )
    data_out_d_101_68 <= cat(
      arr5_F_DOB[29..24], arr_data_out_pad_99_99, arr_data_out_pad_98_91, arr_data_out_pad_90_90,
      arr_data_out_pad_89_82, arr_data_out_pad_81_81, arr_data_out_pad_80_73, arr_data_out_pad_72_72
    )
    data_out_d_135_102 <= cat(
      arr4_E_DOB[29..24], arr_data_out_pad_135_135, arr_data_out_pad_134_127,
      arr_data_out_pad_126_126, arr_data_out_pad_125_118, arr_data_out_pad_117_117,
      arr_data_out_pad_116_109, arr_data_out_pad_108_108
    )
    data_out_d_169_136 <= cat(
      arr3_D_DOB[29..24], arr_data_out_pad_171_171, arr_data_out_pad_170_163,
      arr_data_out_pad_162_162, arr_data_out_pad_161_154, arr_data_out_pad_153_153,
      arr_data_out_pad_152_145, arr_data_out_pad_144_144
    )
    data_out_d_203_170 <= cat(
      arr2_C_DOB[29..24], arr_data_out_pad_207_207, arr_data_out_pad_206_199,
      arr_data_out_pad_198_198, arr_data_out_pad_197_190, arr_data_out_pad_189_189,
      arr_data_out_pad_188_181, arr_data_out_pad_180_180
    )
    data_out_d_237_204 <= cat(
      arr1_B_DOB[29..24], arr_data_out_pad_243_243, arr_data_out_pad_242_235,
      arr_data_out_pad_234_234, arr_data_out_pad_233_226, arr_data_out_pad_225_225,
      arr_data_out_pad_224_217, arr_data_out_pad_216_216
    )
    data_out_d_271_238 <= cat(
      arr0_A_DOB[29..24], arr_data_out_pad_279_279, arr_data_out_pad_278_271,
      arr_data_out_pad_270_270, arr_data_out_pad_269_262, arr_data_out_pad_261_261,
      arr_data_out_pad_260_253, arr_data_out_pad_252_252
    )
    data_out_d <= cat(
      data_out_d_271_238, data_out_d_237_204, data_out_d_203_170, data_out_d_169_136,
      data_out_d_135_102, data_out_d_101_68, data_out_d_67_34, data_out_d_33_0
    )
    arr_data_concat_35_0 <= cat(
      arr_data_out_pad_35_28, arr_data_out_pad_27_27, arr_data_out_pad_26_19, arr_data_out_pad_18_18,
      arr_data_out_pad_17_10, arr_data_out_pad_9_9, arr_data_out_pad_8_1, arr_data_out_pad_0_0
    )
    arr_data_concat_71_36 <= cat(
      arr_data_out_pad_71_64, arr_data_out_pad_63_63, arr_data_out_pad_62_55, arr_data_out_pad_54_54,
      arr_data_out_pad_53_46, arr_data_out_pad_45_45, arr_data_out_pad_44_37, arr_data_out_pad_36_36
    )
    arr_data_concat_107_72 <= cat(
      arr_data_out_pad_107_100, arr_data_out_pad_99_99, arr_data_out_pad_98_91,
      arr_data_out_pad_90_90, arr_data_out_pad_89_82, arr_data_out_pad_81_81, arr_data_out_pad_80_73,
      arr_data_out_pad_72_72
    )
    arr_data_concat_143_108 <= cat(
      arr_data_out_pad_143_136, arr_data_out_pad_135_135, arr_data_out_pad_134_127,
      arr_data_out_pad_126_126, arr_data_out_pad_125_118, arr_data_out_pad_117_117,
      arr_data_out_pad_116_109, arr_data_out_pad_108_108
    )
    arr_data_concat_179_144 <= cat(
      arr_data_out_pad_179_172, arr_data_out_pad_171_171, arr_data_out_pad_170_163,
      arr_data_out_pad_162_162, arr_data_out_pad_161_154, arr_data_out_pad_153_153,
      arr_data_out_pad_152_145, arr_data_out_pad_144_144
    )
    arr_data_concat_215_180 <= cat(
      arr_data_out_pad_215_208, arr_data_out_pad_207_207, arr_data_out_pad_206_199,
      arr_data_out_pad_198_198, arr_data_out_pad_197_190, arr_data_out_pad_189_189,
      arr_data_out_pad_188_181, arr_data_out_pad_180_180
    )
    arr_data_concat_251_216 <= cat(
      arr_data_out_pad_251_244, arr_data_out_pad_243_243, arr_data_out_pad_242_235,
      arr_data_out_pad_234_234, arr_data_out_pad_233_226, arr_data_out_pad_225_225,
      arr_data_out_pad_224_217, arr_data_out_pad_216_216
    )
    arr_data_concat_287_252 <= cat(
      arr_data_out_pad_287_280, arr_data_out_pad_279_279, arr_data_out_pad_278_271,
      arr_data_out_pad_270_270, arr_data_out_pad_269_262, arr_data_out_pad_261_261,
      arr_data_out_pad_260_253, arr_data_out_pad_252_252
    )
    arr_data_concat <= cat(
      arr_data_concat_287_252, arr_data_concat_251_216, arr_data_concat_215_180,
      arr_data_concat_179_144, arr_data_concat_143_108, arr_data_concat_107_72, arr_data_concat_71_36,
      arr_data_concat_35_0
    )
    ramb_data_p0_concat_35_0 <= cat(arr7_H_DOA, arr7_H_DOPA)
    ramb_data_p0_concat_71_36 <= cat(arr6_G_DOA, arr6_G_DOPA)
    ramb_data_p0_concat_107_72 <= cat(arr5_F_DOA, arr5_F_DOPA)
    ramb_data_p0_concat_143_108 <= cat(arr4_E_DOA, arr4_E_DOPA)
    ramb_data_p0_concat_179_144 <= cat(arr3_D_DOA, arr3_D_DOPA)
    ramb_data_p0_concat_215_180 <= cat(arr2_C_DOA, arr2_C_DOPA)
    ramb_data_p0_concat_251_216 <= cat(arr1_B_DOA, arr1_B_DOPA)
    ramb_data_p0_concat_287_252 <= cat(arr0_A_DOA, arr0_A_DOPA)
    ramb_data_p0_concat <= cat(
      ramb_data_p0_concat_287_252, ramb_data_p0_concat_251_216, ramb_data_p0_concat_215_180,
      ramb_data_p0_concat_179_144, ramb_data_p0_concat_143_108, ramb_data_p0_concat_107_72,
      ramb_data_p0_concat_71_36, ramb_data_p0_concat_35_0
    )
    write_enable_way_3_0 <= (write_enable[0] & way[0]).replicate(4)
    write_enable_way_7_4 <= (write_enable[0] & way[1]).replicate(4)
    write_enable_way_11_8 <= (write_enable[1] & way[2]).replicate(4)
    write_enable_way_15_12 <= (write_enable[1] & way[3]).replicate(4)
    write_enable_way_19_16 <= (write_enable[2] & way[4]).replicate(4)
    write_enable_way_23_20 <= (write_enable[2] & way[5]).replicate(4)
    write_enable_way_27_24 <= (write_enable[3] & way[6]).replicate(4)
    write_enable_way_31_28 <= (write_enable[3] & way[7]).replicate(4)
    write_enable_way <= cat(
      write_enable_way_31_28, write_enable_way_27_24, write_enable_way_23_20, write_enable_way_19_16,
      write_enable_way_15_12, write_enable_way_11_8, write_enable_way_7_4, write_enable_way_3_0
    )
    cascadeoutlata <= cat(
      arr0_A_CASCADEOUTLATA, arr1_B_CASCADEOUTLATA, arr2_C_CASCADEOUTLATA, arr3_D_CASCADEOUTLATA,
      arr4_E_CASCADEOUTLATA, arr5_F_CASCADEOUTLATA, arr6_G_CASCADEOUTLATA, arr7_H_CASCADEOUTLATA
    )
    cascadeoutlatb <= cat(
      arr0_A_CASCADEOUTLATB, arr1_B_CASCADEOUTLATB, arr2_C_CASCADEOUTLATB, arr3_D_CASCADEOUTLATB,
      arr4_E_CASCADEOUTLATB, arr5_F_CASCADEOUTLATB, arr6_G_CASCADEOUTLATB, arr7_H_CASCADEOUTLATB
    )
    cascadeoutrega <= cat(
      arr0_A_CASCADEOUTREGA, arr1_B_CASCADEOUTREGA, arr2_C_CASCADEOUTREGA, arr3_D_CASCADEOUTREGA,
      arr4_E_CASCADEOUTREGA, arr5_F_CASCADEOUTREGA, arr6_G_CASCADEOUTREGA, arr7_H_CASCADEOUTREGA
    )
    cascadeoutregb <= cat(
      arr0_A_CASCADEOUTREGB, arr1_B_CASCADEOUTREGB, arr2_C_CASCADEOUTREGB, arr3_D_CASCADEOUTREGB,
      arr4_E_CASCADEOUTREGB, arr5_F_CASCADEOUTREGB, arr6_G_CASCADEOUTREGB, arr7_H_CASCADEOUTREGB
    )
    ramb_data_p0_out <= cat(
      arr0_A_DOA, arr0_A_DOPA, arr1_B_DOA, arr1_B_DOPA, arr2_C_DOA, arr2_C_DOPA, arr3_D_DOA,
      arr3_D_DOPA, arr4_E_DOA, arr4_E_DOPA, arr5_F_DOA, arr5_F_DOPA, arr6_G_DOA, arr6_G_DOPA,
      arr7_H_DOA, arr7_H_DOPA
    )
    arr_data_out <= cat(
      arr0_A_DOB, arr1_B_DOB, arr2_C_DOB, arr3_D_DOB, arr4_E_DOB, arr5_F_DOB, arr6_G_DOB, arr7_H_DOB
    )
    arr_par_out <= cat(
      arr0_A_DOPB, arr1_B_DOPB, arr2_C_DOPB, arr3_D_DOPB, arr4_E_DOPB, arr5_F_DOPB, arr6_G_DOPB,
      arr7_H_DOPB
    )
    sov <= cat(rd_act_reg_scout, data_out_reg_scout)
  end
end
