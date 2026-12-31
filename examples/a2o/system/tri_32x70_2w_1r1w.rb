# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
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
# // *! FILENAME    : tri_32x70_2w_1r1w.v
# // *! DESCRIPTION : 32 entry x 70 bit x 2 way array,
# // *!               1 read & 1 write port
# // *!
# // *!****************************************************************

# dev/verilog/trilib/tri_32x70_2w_1r1w.v:40 (fixed configuration)
class Tri32x702w1r1w < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_32x70_2w_1r1w"
  end

  input :gnd
  input :vdd
  input :vcs
  input :clk
  input :rst
  input :rd_act, width: 2
  input :wr_act, width: 2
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
  input :abist_wr_adr, width: 5
  input :abist_rd0_adr, width: 5
  input :tc_lbist_ary_wrt_thru_dc
  input :abist_ena_1
  input :abist_g8t_rd0_comp_ena
  input :abist_raw_dc_b
  input :obs0_abist_cmp, width: 4
  input :abst_scan_in, width: 2
  input :time_scan_in
  input :repr_scan_in
  input :func_scan_in
  output :abst_scan_out, width: 2
  output :time_scan_out
  output :repr_scan_out
  output :func_scan_out
  input :lcb_bolt_sl_thold_0
  input :pc_bo_enable_2
  input :pc_bo_reset
  input :pc_bo_unload
  input :pc_bo_repair
  input :pc_bo_shdata
  input :pc_bo_select, width: 2
  output :bo_pc_failout, width: 2
  output :bo_pc_diagloop, width: 2
  input :tri_lcb_mpw1_dc_b
  input :tri_lcb_mpw2_dc_b
  input :tri_lcb_delay_lclkr_dc
  input :tri_lcb_clkoff_dc_b
  input :tri_lcb_act_dis_dc
  input :wr_way, width: 2
  input :wr_addr, width: 5
  input :data_in, width: 70
  input :rd_addr, width: 5
  output :data_out, width: 140

  wire :array_wr_data, width: 70
  wire :ramb_data_in_l, width: 36
  wire :ramb_data_in_r, width: 36
  wire :ramb_data_p0_outA, width: 36
  wire :ramb_data_p0_outB, width: 36
  wire :ramb_data_p0_outC, width: 36
  wire :ramb_data_p0_outD, width: 36
  wire :ramb_data_p1_outA, width: 36
  wire :ramb_data_p1_outB, width: 36
  wire :ramb_data_p1_outC, width: 36
  wire :ramb_data_p1_outD, width: 36
  wire :ramb_addr_rd1, width: 9
  wire :ramb_addr_wr_rd0, width: 9
  wire :rd_addr0, width: 9
  wire :wr_addr1, width: 9
  wire :write_enable_AB
  wire :write_enable_CD
  wire :tiup
  wire :tidn, width: 36
  wire :act, width: 2
  wire :ary_nsl_thold_0_b
  wire :arrA_bit0_scanout, width: 32
  wire :arrC_bit0_scanout, width: 32
  wire :arrA_bit0_d, width: 32
  wire :arrA_bit0_q, width: 32
  wire :arrC_bit0_d, width: 32
  wire :arrC_bit0_q, width: 32
  wire :arrA_bit0_wen, width: 32
  wire :arrC_bit0_wen, width: 32
  wire :arrA_bit0_out_d
  wire :arrC_bit0_out_d
  wire :arrA_bit0_out_q
  wire :arrC_bit0_out_q
  wire :arrA_bit0_out_scanout
  wire :arrC_bit0_out_scanout
  wire :data_out_d, width: 140
  wire :data_out_q, width: 140
  wire :rd_act_d, width: 2
  wire :rd_act_q, width: 2
  wire :siv, width: 141
  wire :sov, width: 141
  wire :unused
  wire :arr_bit0_arr_bit0_0_iDummy, width: 5
  wire :arr_bit0_arr_bit0_1_iDummy, width: 5
  wire :arr_bit0_arr_bit0_2_iDummy, width: 5
  wire :arr_bit0_arr_bit0_3_iDummy, width: 5
  wire :arr_bit0_arr_bit0_4_iDummy, width: 5
  wire :arr_bit0_arr_bit0_5_iDummy, width: 5
  wire :arr_bit0_arr_bit0_6_iDummy, width: 5
  wire :arr_bit0_arr_bit0_7_iDummy, width: 5
  wire :arr_bit0_arr_bit0_8_iDummy, width: 5
  wire :arr_bit0_arr_bit0_9_iDummy, width: 5
  wire :arr_bit0_arr_bit0_10_iDummy, width: 5
  wire :arr_bit0_arr_bit0_11_iDummy, width: 5
  wire :arr_bit0_arr_bit0_12_iDummy, width: 5
  wire :arr_bit0_arr_bit0_13_iDummy, width: 5
  wire :arr_bit0_arr_bit0_14_iDummy, width: 5
  wire :arr_bit0_arr_bit0_15_iDummy, width: 5
  wire :arr_bit0_arr_bit0_16_iDummy, width: 5
  wire :arr_bit0_arr_bit0_17_iDummy, width: 5
  wire :arr_bit0_arr_bit0_18_iDummy, width: 5
  wire :arr_bit0_arr_bit0_19_iDummy, width: 5
  wire :arr_bit0_arr_bit0_20_iDummy, width: 5
  wire :arr_bit0_arr_bit0_21_iDummy, width: 5
  wire :arr_bit0_arr_bit0_22_iDummy, width: 5
  wire :arr_bit0_arr_bit0_23_iDummy, width: 5
  wire :arr_bit0_arr_bit0_24_iDummy, width: 5
  wire :arr_bit0_arr_bit0_25_iDummy, width: 5
  wire :arr_bit0_arr_bit0_26_iDummy, width: 5
  wire :arr_bit0_arr_bit0_27_iDummy, width: 5
  wire :arr_bit0_arr_bit0_28_iDummy, width: 5
  wire :arr_bit0_arr_bit0_29_iDummy, width: 5
  wire :arr_bit0_arr_bit0_30_iDummy, width: 5
  wire :arr_bit0_arr_bit0_31_iDummy, width: 5
  wire :arrA_bit0_latch_force_t
  wire :arrA_bit0_latch_d_mode
  wire :arrA_bit0_latch_sg
  wire :arrA_bit0_latch_delay_lclkr
  wire :arrA_bit0_latch_mpw1_b
  wire :arrA_bit0_latch_mpw2_b
  wire :arrA_bit0_latch_scin, width: 32
  wire :arrC_bit0_latch_force_t
  wire :arrC_bit0_latch_d_mode
  wire :arrC_bit0_latch_sg
  wire :arrC_bit0_latch_delay_lclkr
  wire :arrC_bit0_latch_mpw1_b
  wire :arrC_bit0_latch_mpw2_b
  wire :arrC_bit0_latch_scin, width: 32
  wire :arrA_bit0_out_latch_force_t
  wire :arrA_bit0_out_latch_d_mode
  wire :arrA_bit0_out_latch_sg
  wire :arrA_bit0_out_latch_delay_lclkr
  wire :arrA_bit0_out_latch_mpw1_b
  wire :arrA_bit0_out_latch_mpw2_b
  wire :arrA_bit0_out_latch_scin
  wire :arrC_bit0_out_latch_force_t
  wire :arrC_bit0_out_latch_d_mode
  wire :arrC_bit0_out_latch_sg
  wire :arrC_bit0_out_latch_delay_lclkr
  wire :arrC_bit0_out_latch_mpw1_b
  wire :arrC_bit0_out_latch_mpw2_b
  wire :arrC_bit0_out_latch_scin
  wire :arr0_A_DOA, width: 32
  wire :arr0_A_DOB, width: 32
  wire :arr0_A_DOPA, width: 4
  wire :arr0_A_DOPB, width: 4
  wire :arr0_A_DIA, width: 32
  wire :arr0_A_DIB, width: 32
  wire :arr0_A_DIPA, width: 4
  wire :arr0_A_DIPB, width: 4
  wire :arr0_A_ENA
  wire :arr0_A_ENB
  wire :arr0_A_WEB
  wire :arr1_B_DOA, width: 32
  wire :arr1_B_DOB, width: 32
  wire :arr1_B_DOPA, width: 4
  wire :arr1_B_DOPB, width: 4
  wire :arr1_B_DIA, width: 32
  wire :arr1_B_DIB, width: 32
  wire :arr1_B_DIPA, width: 4
  wire :arr1_B_DIPB, width: 4
  wire :arr1_B_ENA
  wire :arr1_B_ENB
  wire :arr1_B_WEB
  wire :arr2_C_DOA, width: 32
  wire :arr2_C_DOB, width: 32
  wire :arr2_C_DOPA, width: 4
  wire :arr2_C_DOPB, width: 4
  wire :arr2_C_DIA, width: 32
  wire :arr2_C_DIB, width: 32
  wire :arr2_C_DIPA, width: 4
  wire :arr2_C_DIPB, width: 4
  wire :arr2_C_ENA
  wire :arr2_C_ENB
  wire :arr2_C_WEB
  wire :arr3_D_DOA, width: 32
  wire :arr3_D_DOB, width: 32
  wire :arr3_D_DOPA, width: 4
  wire :arr3_D_DOPB, width: 4
  wire :arr3_D_DIA, width: 32
  wire :arr3_D_DIB, width: 32
  wire :arr3_D_DIPA, width: 4
  wire :arr3_D_DIPB, width: 4
  wire :arr3_D_ENA
  wire :arr3_D_ENB
  wire :arr3_D_WEB
  wire :rd_act_reg_scin, width: 2
  wire :data_out0_reg_act
  wire :data_out0_reg_scin, width: 70
  wire :data_out0_reg_din, width: 70
  wire :data_out0_reg_dout, width: 70
  wire :data_out1_reg_act
  wire :data_out1_reg_scin, width: 70
  wire :data_out1_reg_din, width: 70
  wire :data_out1_reg_dout, width: 70
  wire :rd_addr0_0_0
  wire :rd_addr0_1_1
  wire :rd_addr0_2_2
  wire :rd_addr0_3_3
  wire :rd_addr0_4_4
  wire :wr_addr1_0_0
  wire :wr_addr1_1_1
  wire :wr_addr1_2_2
  wire :wr_addr1_3_3
  wire :wr_addr1_4_4
  wire :arrA_bit0_wen_0_0
  wire :arrA_bit0_wen_1_1
  wire :arrA_bit0_wen_2_2
  wire :arrA_bit0_wen_3_3
  wire :arrA_bit0_wen_4_4
  wire :arrA_bit0_wen_5_5
  wire :arrA_bit0_wen_6_6
  wire :arrA_bit0_wen_7_7
  wire :arrA_bit0_wen_8_8
  wire :arrA_bit0_wen_9_9
  wire :arrA_bit0_wen_10_10
  wire :arrA_bit0_wen_11_11
  wire :arrA_bit0_wen_12_12
  wire :arrA_bit0_wen_13_13
  wire :arrA_bit0_wen_14_14
  wire :arrA_bit0_wen_15_15
  wire :arrA_bit0_wen_16_16
  wire :arrA_bit0_wen_17_17
  wire :arrA_bit0_wen_18_18
  wire :arrA_bit0_wen_19_19
  wire :arrA_bit0_wen_20_20
  wire :arrA_bit0_wen_21_21
  wire :arrA_bit0_wen_22_22
  wire :arrA_bit0_wen_23_23
  wire :arrA_bit0_wen_24_24
  wire :arrA_bit0_wen_25_25
  wire :arrA_bit0_wen_26_26
  wire :arrA_bit0_wen_27_27
  wire :arrA_bit0_wen_28_28
  wire :arrA_bit0_wen_29_29
  wire :arrA_bit0_wen_30_30
  wire :arrA_bit0_wen_31_31
  wire :arrC_bit0_wen_0_0
  wire :arrC_bit0_wen_1_1
  wire :arrC_bit0_wen_2_2
  wire :arrC_bit0_wen_3_3
  wire :arrC_bit0_wen_4_4
  wire :arrC_bit0_wen_5_5
  wire :arrC_bit0_wen_6_6
  wire :arrC_bit0_wen_7_7
  wire :arrC_bit0_wen_8_8
  wire :arrC_bit0_wen_9_9
  wire :arrC_bit0_wen_10_10
  wire :arrC_bit0_wen_11_11
  wire :arrC_bit0_wen_12_12
  wire :arrC_bit0_wen_13_13
  wire :arrC_bit0_wen_14_14
  wire :arrC_bit0_wen_15_15
  wire :arrC_bit0_wen_16_16
  wire :arrC_bit0_wen_17_17
  wire :arrC_bit0_wen_18_18
  wire :arrC_bit0_wen_19_19
  wire :arrC_bit0_wen_20_20
  wire :arrC_bit0_wen_21_21
  wire :arrC_bit0_wen_22_22
  wire :arrC_bit0_wen_23_23
  wire :arrC_bit0_wen_24_24
  wire :arrC_bit0_wen_25_25
  wire :arrC_bit0_wen_26_26
  wire :arrC_bit0_wen_27_27
  wire :arrC_bit0_wen_28_28
  wire :arrC_bit0_wen_29_29
  wire :arrC_bit0_wen_30_30
  wire :arrC_bit0_wen_31_31
  wire :arrA_bit0_d_0_0
  wire :arrA_bit0_d_1_1
  wire :arrA_bit0_d_2_2
  wire :arrA_bit0_d_3_3
  wire :arrA_bit0_d_4_4
  wire :arrA_bit0_d_5_5
  wire :arrA_bit0_d_6_6
  wire :arrA_bit0_d_7_7
  wire :arrA_bit0_d_8_8
  wire :arrA_bit0_d_9_9
  wire :arrA_bit0_d_10_10
  wire :arrA_bit0_d_11_11
  wire :arrA_bit0_d_12_12
  wire :arrA_bit0_d_13_13
  wire :arrA_bit0_d_14_14
  wire :arrA_bit0_d_15_15
  wire :arrA_bit0_d_16_16
  wire :arrA_bit0_d_17_17
  wire :arrA_bit0_d_18_18
  wire :arrA_bit0_d_19_19
  wire :arrA_bit0_d_20_20
  wire :arrA_bit0_d_21_21
  wire :arrA_bit0_d_22_22
  wire :arrA_bit0_d_23_23
  wire :arrA_bit0_d_24_24
  wire :arrA_bit0_d_25_25
  wire :arrA_bit0_d_26_26
  wire :arrA_bit0_d_27_27
  wire :arrA_bit0_d_28_28
  wire :arrA_bit0_d_29_29
  wire :arrA_bit0_d_30_30
  wire :arrA_bit0_d_31_31
  wire :arrC_bit0_d_0_0
  wire :arrC_bit0_d_1_1
  wire :arrC_bit0_d_2_2
  wire :arrC_bit0_d_3_3
  wire :arrC_bit0_d_4_4
  wire :arrC_bit0_d_5_5
  wire :arrC_bit0_d_6_6
  wire :arrC_bit0_d_7_7
  wire :arrC_bit0_d_8_8
  wire :arrC_bit0_d_9_9
  wire :arrC_bit0_d_10_10
  wire :arrC_bit0_d_11_11
  wire :arrC_bit0_d_12_12
  wire :arrC_bit0_d_13_13
  wire :arrC_bit0_d_14_14
  wire :arrC_bit0_d_15_15
  wire :arrC_bit0_d_16_16
  wire :arrC_bit0_d_17_17
  wire :arrC_bit0_d_18_18
  wire :arrC_bit0_d_19_19
  wire :arrC_bit0_d_20_20
  wire :arrC_bit0_d_21_21
  wire :arrC_bit0_d_22_22
  wire :arrC_bit0_d_23_23
  wire :arrC_bit0_d_24_24
  wire :arrC_bit0_d_25_25
  wire :arrC_bit0_d_26_26
  wire :arrC_bit0_d_27_27
  wire :arrC_bit0_d_28_28
  wire :arrC_bit0_d_29_29
  wire :arrC_bit0_d_30_30
  wire :arrC_bit0_d_31_31

  instance :arrA_bit0_latch, TriRegk216
  port :vdd => [:arrA_bit0_latch, :vd]
  port :gnd => [:arrA_bit0_latch, :gd]
  port :clk => [:arrA_bit0_latch, :clk]
  port :rst => [:arrA_bit0_latch, :rst]
  port :write_enable_AB => [:arrA_bit0_latch, :act]
  port :arrA_bit0_latch_force_t => [:arrA_bit0_latch, :force_t]
  port :ary_nsl_thold_0_b => [:arrA_bit0_latch, :thold_b]
  port :arrA_bit0_latch_d_mode => [:arrA_bit0_latch, :d_mode]
  port :arrA_bit0_latch_sg => [:arrA_bit0_latch, :sg]
  port :arrA_bit0_latch_delay_lclkr => [:arrA_bit0_latch, :delay_lclkr]
  port :arrA_bit0_latch_mpw1_b => [:arrA_bit0_latch, :mpw1_b]
  port :arrA_bit0_latch_mpw2_b => [:arrA_bit0_latch, :mpw2_b]
  port :arrA_bit0_latch_scin => [:arrA_bit0_latch, :scin]
  port :arrA_bit0_d => [:arrA_bit0_latch, :din]
  port [:arrA_bit0_latch, :scout] => :arrA_bit0_scanout
  port [:arrA_bit0_latch, :dout] => :arrA_bit0_q

  instance :arrC_bit0_latch, TriRegk216
  port :vdd => [:arrC_bit0_latch, :vd]
  port :gnd => [:arrC_bit0_latch, :gd]
  port :clk => [:arrC_bit0_latch, :clk]
  port :rst => [:arrC_bit0_latch, :rst]
  port :write_enable_CD => [:arrC_bit0_latch, :act]
  port :arrC_bit0_latch_force_t => [:arrC_bit0_latch, :force_t]
  port :ary_nsl_thold_0_b => [:arrC_bit0_latch, :thold_b]
  port :arrC_bit0_latch_d_mode => [:arrC_bit0_latch, :d_mode]
  port :arrC_bit0_latch_sg => [:arrC_bit0_latch, :sg]
  port :arrC_bit0_latch_delay_lclkr => [:arrC_bit0_latch, :delay_lclkr]
  port :arrC_bit0_latch_mpw1_b => [:arrC_bit0_latch, :mpw1_b]
  port :arrC_bit0_latch_mpw2_b => [:arrC_bit0_latch, :mpw2_b]
  port :arrC_bit0_latch_scin => [:arrC_bit0_latch, :scin]
  port :arrC_bit0_d => [:arrC_bit0_latch, :din]
  port [:arrC_bit0_latch, :scout] => :arrC_bit0_scanout
  port [:arrC_bit0_latch, :dout] => :arrC_bit0_q

  instance :arrA_bit0_out_latch, TriRegk23
  port :vdd => [:arrA_bit0_out_latch, :vd]
  port :gnd => [:arrA_bit0_out_latch, :gd]
  port :clk => [:arrA_bit0_out_latch, :clk]
  port :rst => [:arrA_bit0_out_latch, :rst]
  port :tiup => [:arrA_bit0_out_latch, :act]
  port :arrA_bit0_out_latch_force_t => [:arrA_bit0_out_latch, :force_t]
  port :ary_nsl_thold_0_b => [:arrA_bit0_out_latch, :thold_b]
  port :arrA_bit0_out_latch_d_mode => [:arrA_bit0_out_latch, :d_mode]
  port :arrA_bit0_out_latch_sg => [:arrA_bit0_out_latch, :sg]
  port :arrA_bit0_out_latch_delay_lclkr => [:arrA_bit0_out_latch, :delay_lclkr]
  port :arrA_bit0_out_latch_mpw1_b => [:arrA_bit0_out_latch, :mpw1_b]
  port :arrA_bit0_out_latch_mpw2_b => [:arrA_bit0_out_latch, :mpw2_b]
  port :arrA_bit0_out_latch_scin => [:arrA_bit0_out_latch, :scin]
  port :arrA_bit0_out_d => [:arrA_bit0_out_latch, :din]
  port [:arrA_bit0_out_latch, :scout] => :arrA_bit0_out_scanout
  port [:arrA_bit0_out_latch, :dout] => :arrA_bit0_out_q

  instance :arrC_bit0_out_latch, TriRegk23
  port :vdd => [:arrC_bit0_out_latch, :vd]
  port :gnd => [:arrC_bit0_out_latch, :gd]
  port :clk => [:arrC_bit0_out_latch, :clk]
  port :rst => [:arrC_bit0_out_latch, :rst]
  port :tiup => [:arrC_bit0_out_latch, :act]
  port :arrC_bit0_out_latch_force_t => [:arrC_bit0_out_latch, :force_t]
  port :ary_nsl_thold_0_b => [:arrC_bit0_out_latch, :thold_b]
  port :arrC_bit0_out_latch_d_mode => [:arrC_bit0_out_latch, :d_mode]
  port :arrC_bit0_out_latch_sg => [:arrC_bit0_out_latch, :sg]
  port :arrC_bit0_out_latch_delay_lclkr => [:arrC_bit0_out_latch, :delay_lclkr]
  port :arrC_bit0_out_latch_mpw1_b => [:arrC_bit0_out_latch, :mpw1_b]
  port :arrC_bit0_out_latch_mpw2_b => [:arrC_bit0_out_latch, :mpw2_b]
  port :arrC_bit0_out_latch_scin => [:arrC_bit0_out_latch, :scin]
  port :arrC_bit0_out_d => [:arrC_bit0_out_latch, :din]
  port [:arrC_bit0_out_latch, :scout] => :arrC_bit0_out_scanout
  port [:arrC_bit0_out_latch, :dout] => :arrC_bit0_out_q

  instance :arr0_A, Ramb16S36S36
  port [:arr0_A, :DOA] => :arr0_A_DOA
  port [:arr0_A, :DOB] => :arr0_A_DOB
  port [:arr0_A, :DOPA] => :arr0_A_DOPA
  port [:arr0_A, :DOPB] => :arr0_A_DOPB
  port :ramb_addr_wr_rd0 => [:arr0_A, :ADDRA]
  port :ramb_addr_rd1 => [:arr0_A, :ADDRB]
  port :clk => [:arr0_A, :CLKA]
  port :clk => [:arr0_A, :CLKB]
  port :arr0_A_DIA => [:arr0_A, :DIA]
  port :arr0_A_DIB => [:arr0_A, :DIB]
  port :arr0_A_DIPA => [:arr0_A, :DIPA]
  port :arr0_A_DIPB => [:arr0_A, :DIPB]
  port :arr0_A_ENA => [:arr0_A, :ENA]
  port :arr0_A_ENB => [:arr0_A, :ENB]
  port :rst => [:arr0_A, :SSRA]
  port :rst => [:arr0_A, :SSRB]
  port :write_enable_AB => [:arr0_A, :WEA]
  port :arr0_A_WEB => [:arr0_A, :WEB]

  instance :arr1_B, Ramb16S36S36
  port [:arr1_B, :DOA] => :arr1_B_DOA
  port [:arr1_B, :DOB] => :arr1_B_DOB
  port [:arr1_B, :DOPA] => :arr1_B_DOPA
  port [:arr1_B, :DOPB] => :arr1_B_DOPB
  port :ramb_addr_wr_rd0 => [:arr1_B, :ADDRA]
  port :ramb_addr_rd1 => [:arr1_B, :ADDRB]
  port :clk => [:arr1_B, :CLKA]
  port :clk => [:arr1_B, :CLKB]
  port :arr1_B_DIA => [:arr1_B, :DIA]
  port :arr1_B_DIB => [:arr1_B, :DIB]
  port :arr1_B_DIPA => [:arr1_B, :DIPA]
  port :arr1_B_DIPB => [:arr1_B, :DIPB]
  port :arr1_B_ENA => [:arr1_B, :ENA]
  port :arr1_B_ENB => [:arr1_B, :ENB]
  port :rst => [:arr1_B, :SSRA]
  port :rst => [:arr1_B, :SSRB]
  port :write_enable_AB => [:arr1_B, :WEA]
  port :arr1_B_WEB => [:arr1_B, :WEB]

  instance :arr2_C, Ramb16S36S36
  port [:arr2_C, :DOA] => :arr2_C_DOA
  port [:arr2_C, :DOB] => :arr2_C_DOB
  port [:arr2_C, :DOPA] => :arr2_C_DOPA
  port [:arr2_C, :DOPB] => :arr2_C_DOPB
  port :ramb_addr_wr_rd0 => [:arr2_C, :ADDRA]
  port :ramb_addr_rd1 => [:arr2_C, :ADDRB]
  port :clk => [:arr2_C, :CLKA]
  port :clk => [:arr2_C, :CLKB]
  port :arr2_C_DIA => [:arr2_C, :DIA]
  port :arr2_C_DIB => [:arr2_C, :DIB]
  port :arr2_C_DIPA => [:arr2_C, :DIPA]
  port :arr2_C_DIPB => [:arr2_C, :DIPB]
  port :arr2_C_ENA => [:arr2_C, :ENA]
  port :arr2_C_ENB => [:arr2_C, :ENB]
  port :rst => [:arr2_C, :SSRA]
  port :rst => [:arr2_C, :SSRB]
  port :write_enable_CD => [:arr2_C, :WEA]
  port :arr2_C_WEB => [:arr2_C, :WEB]

  instance :arr3_D, Ramb16S36S36
  port [:arr3_D, :DOA] => :arr3_D_DOA
  port [:arr3_D, :DOB] => :arr3_D_DOB
  port [:arr3_D, :DOPA] => :arr3_D_DOPA
  port [:arr3_D, :DOPB] => :arr3_D_DOPB
  port :ramb_addr_wr_rd0 => [:arr3_D, :ADDRA]
  port :ramb_addr_rd1 => [:arr3_D, :ADDRB]
  port :clk => [:arr3_D, :CLKA]
  port :clk => [:arr3_D, :CLKB]
  port :arr3_D_DIA => [:arr3_D, :DIA]
  port :arr3_D_DIB => [:arr3_D, :DIB]
  port :arr3_D_DIPA => [:arr3_D, :DIPA]
  port :arr3_D_DIPB => [:arr3_D, :DIPB]
  port :arr3_D_ENA => [:arr3_D, :ENA]
  port :arr3_D_ENB => [:arr3_D, :ENB]
  port :rst => [:arr3_D, :SSRA]
  port :rst => [:arr3_D, :SSRB]
  port :write_enable_CD => [:arr3_D, :WEA]
  port :arr3_D_WEB => [:arr3_D, :WEB]

  instance :rd_act_reg, TriRlmregP13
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
  port [:rd_act_reg, :dout] => :rd_act_q

  instance :data_out0_reg, TriRlmregP233
  port :vdd => [:data_out0_reg, :vd]
  port :gnd => [:data_out0_reg, :gd]
  port :clk => [:data_out0_reg, :clk]
  port :rst => [:data_out0_reg, :rst]
  port :data_out0_reg_act => [:data_out0_reg, :act]
  port :func_sl_force => [:data_out0_reg, :force_t]
  port :func_sl_thold_0_b => [:data_out0_reg, :thold_b]
  port :d_mode_dc => [:data_out0_reg, :d_mode]
  port :sg_0 => [:data_out0_reg, :sg]
  port :delay_lclkr_dc => [:data_out0_reg, :delay_lclkr]
  port :mpw1_dc_b => [:data_out0_reg, :mpw1_b]
  port :mpw2_dc_b => [:data_out0_reg, :mpw2_b]
  port :data_out0_reg_scin => [:data_out0_reg, :scin]
  port :data_out0_reg_din => [:data_out0_reg, :din]
  port [:data_out0_reg, :dout] => :data_out0_reg_dout

  instance :data_out1_reg, TriRlmregP233
  port :vdd => [:data_out1_reg, :vd]
  port :gnd => [:data_out1_reg, :gd]
  port :clk => [:data_out1_reg, :clk]
  port :rst => [:data_out1_reg, :rst]
  port :data_out1_reg_act => [:data_out1_reg, :act]
  port :func_sl_force => [:data_out1_reg, :force_t]
  port :func_sl_thold_0_b => [:data_out1_reg, :thold_b]
  port :d_mode_dc => [:data_out1_reg, :d_mode]
  port :sg_0 => [:data_out1_reg, :sg]
  port :delay_lclkr_dc => [:data_out1_reg, :delay_lclkr]
  port :mpw1_dc_b => [:data_out1_reg, :mpw1_b]
  port :mpw2_dc_b => [:data_out1_reg, :mpw2_b]
  port :data_out1_reg_scin => [:data_out1_reg, :scin]
  port :data_out1_reg_din => [:data_out1_reg, :din]
  port [:data_out1_reg, :dout] => :data_out1_reg_dout

  behavior do
    sov <= lit(0, width: 141)
    _unused_1 = cat(
      arr0_A_DOB[31], arr0_A_DOPB[0], arr1_B_DOPB[0], arr2_C_DOB[31], arr2_C_DOPB[0], arr3_D_DOPB[0],
      ramb_data_p0_outA, ramb_data_p0_outB, ramb_data_p0_outC, ramb_data_p0_outD, gnd, vdd, vcs, sg_0,
      abst_sl_thold_0, ary_nsl_thold_0, time_sl_thold_0, repr_sl_thold_0, g8t_clkoff_dc_b, ccflush_dc,
      scan_dis_dc_b, scan_diag_dc, g8t_d_mode_dc, g8t_mpw1_dc_b, g8t_mpw2_dc_b, g8t_delay_lclkr_dc,
      wr_abst_act, rd0_abst_act, abist_di, abist_bw_odd, abist_bw_even, abist_wr_adr, abist_rd0_adr,
      tc_lbist_ary_wrt_thru_dc, abist_ena_1, abist_g8t_rd0_comp_ena, abist_raw_dc_b, obs0_abist_cmp,
      abst_scan_in, time_scan_in, repr_scan_in, lcb_bolt_sl_thold_0, pc_bo_enable_2, pc_bo_reset,
      pc_bo_unload, pc_bo_repair, pc_bo_shdata, pc_bo_select, tri_lcb_mpw1_dc_b, tri_lcb_mpw2_dc_b,
      tri_lcb_delay_lclkr_dc, tri_lcb_clkoff_dc_b, tri_lcb_act_dis_dc, arrA_bit0_scanout,
      arrC_bit0_scanout, arrA_bit0_out_scanout, arrC_bit0_out_scanout
    )
    unused <= reduce_or(_unused_1)
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 36)
    act <= (rd_act | wr_act)
    rd_act_d <= rd_act
    array_wr_data <= data_in
    ramb_data_in_l <= cat(array_wr_data[69..35], lit(0, width: 1))
    ramb_data_in_r <= cat(array_wr_data[34..0], lit(0, width: 1))
    write_enable_AB <= (wr_act[1] & wr_way[1])
    write_enable_CD <= (wr_act[0] & wr_way[0])
    ramb_addr_rd1 <= rd_addr0
    ramb_addr_wr_rd0 <= wr_addr1
    data_out_d <= cat(
      arrA_bit0_out_q, cat(arr0_A_DOB[30..0], arr0_A_DOPB[3..1]), cat(arr1_B_DOB, arr1_B_DOPB[3..1]),
      arrC_bit0_out_q, cat(arr2_C_DOB[30..0], arr2_C_DOPB[3..1]), cat(arr3_D_DOB, arr3_D_DOPB[3..1])
    )
    data_out <= data_out_q
    arr_bit0_arr_bit0_0_iDummy <= lit(0, width: 5)
    arr_bit0_arr_bit0_1_iDummy <= lit(1, width: 5)
    arr_bit0_arr_bit0_2_iDummy <= lit(2, width: 5)
    arr_bit0_arr_bit0_3_iDummy <= lit(3, width: 5)
    arr_bit0_arr_bit0_4_iDummy <= lit(4, width: 5)
    arr_bit0_arr_bit0_5_iDummy <= lit(5, width: 5)
    arr_bit0_arr_bit0_6_iDummy <= lit(6, width: 5)
    arr_bit0_arr_bit0_7_iDummy <= lit(7, width: 5)
    arr_bit0_arr_bit0_8_iDummy <= lit(8, width: 5)
    arr_bit0_arr_bit0_9_iDummy <= lit(9, width: 5)
    arr_bit0_arr_bit0_10_iDummy <= lit(10, width: 5)
    arr_bit0_arr_bit0_11_iDummy <= lit(11, width: 5)
    arr_bit0_arr_bit0_12_iDummy <= lit(12, width: 5)
    arr_bit0_arr_bit0_13_iDummy <= lit(13, width: 5)
    arr_bit0_arr_bit0_14_iDummy <= lit(14, width: 5)
    arr_bit0_arr_bit0_15_iDummy <= lit(15, width: 5)
    arr_bit0_arr_bit0_16_iDummy <= lit(16, width: 5)
    arr_bit0_arr_bit0_17_iDummy <= lit(17, width: 5)
    arr_bit0_arr_bit0_18_iDummy <= lit(18, width: 5)
    arr_bit0_arr_bit0_19_iDummy <= lit(19, width: 5)
    arr_bit0_arr_bit0_20_iDummy <= lit(20, width: 5)
    arr_bit0_arr_bit0_21_iDummy <= lit(21, width: 5)
    arr_bit0_arr_bit0_22_iDummy <= lit(22, width: 5)
    arr_bit0_arr_bit0_23_iDummy <= lit(23, width: 5)
    arr_bit0_arr_bit0_24_iDummy <= lit(24, width: 5)
    arr_bit0_arr_bit0_25_iDummy <= lit(25, width: 5)
    arr_bit0_arr_bit0_26_iDummy <= lit(26, width: 5)
    arr_bit0_arr_bit0_27_iDummy <= lit(27, width: 5)
    arr_bit0_arr_bit0_28_iDummy <= lit(28, width: 5)
    arr_bit0_arr_bit0_29_iDummy <= lit(29, width: 5)
    arr_bit0_arr_bit0_30_iDummy <= lit(30, width: 5)
    arr_bit0_arr_bit0_31_iDummy <= lit(31, width: 5)
    _arra_bit0_out_d_2 = (((rd_addr == lit(1, width: 5)) & arrA_bit0_q[30]) | ((rd_addr == lit(0, width: 5)) & arrA_bit0_q[31]))
    _arra_bit0_out_d_3 = (((rd_addr == lit(3, width: 5)) & arrA_bit0_q[28]) | (((rd_addr == lit(2, width: 5)) & arrA_bit0_q[29]) | _arra_bit0_out_d_2))
    _arra_bit0_out_d_4 = (((rd_addr == lit(5, width: 5)) & arrA_bit0_q[26]) | (((rd_addr == lit(4, width: 5)) & arrA_bit0_q[27]) | _arra_bit0_out_d_3))
    _arra_bit0_out_d_5 = (((rd_addr == lit(7, width: 5)) & arrA_bit0_q[24]) | (((rd_addr == lit(6, width: 5)) & arrA_bit0_q[25]) | _arra_bit0_out_d_4))
    _arra_bit0_out_d_6 = (((rd_addr == lit(9, width: 5)) & arrA_bit0_q[22]) | (((rd_addr == lit(8, width: 5)) & arrA_bit0_q[23]) | _arra_bit0_out_d_5))
    _arra_bit0_out_d_7 = (((rd_addr == lit(11, width: 5)) & arrA_bit0_q[20]) | (((rd_addr == lit(10, width: 5)) & arrA_bit0_q[21]) | _arra_bit0_out_d_6))
    _arra_bit0_out_d_8 = (((rd_addr == lit(13, width: 5)) & arrA_bit0_q[18]) | (((rd_addr == lit(12, width: 5)) & arrA_bit0_q[19]) | _arra_bit0_out_d_7))
    _arra_bit0_out_d_9 = (((rd_addr == lit(15, width: 5)) & arrA_bit0_q[16]) | (((rd_addr == lit(14, width: 5)) & arrA_bit0_q[17]) | _arra_bit0_out_d_8))
    _arra_bit0_out_d_10 = (((rd_addr == lit(17, width: 5)) & arrA_bit0_q[14]) | (((rd_addr == lit(16, width: 5)) & arrA_bit0_q[15]) | _arra_bit0_out_d_9))
    _arra_bit0_out_d_11 = (((rd_addr == lit(19, width: 5)) & arrA_bit0_q[12]) | (((rd_addr == lit(18, width: 5)) & arrA_bit0_q[13]) | _arra_bit0_out_d_10))
    _arra_bit0_out_d_12 = (((rd_addr == lit(21, width: 5)) & arrA_bit0_q[10]) | (((rd_addr == lit(20, width: 5)) & arrA_bit0_q[11]) | _arra_bit0_out_d_11))
    _arra_bit0_out_d_13 = (((rd_addr == lit(23, width: 5)) & arrA_bit0_q[8]) | (((rd_addr == lit(22, width: 5)) & arrA_bit0_q[9]) | _arra_bit0_out_d_12))
    _arra_bit0_out_d_14 = (((rd_addr == lit(25, width: 5)) & arrA_bit0_q[6]) | (((rd_addr == lit(24, width: 5)) & arrA_bit0_q[7]) | _arra_bit0_out_d_13))
    _arra_bit0_out_d_15 = (((rd_addr == lit(27, width: 5)) & arrA_bit0_q[4]) | (((rd_addr == lit(26, width: 5)) & arrA_bit0_q[5]) | _arra_bit0_out_d_14))
    _arra_bit0_out_d_16 = (((rd_addr == lit(29, width: 5)) & arrA_bit0_q[2]) | (((rd_addr == lit(28, width: 5)) & arrA_bit0_q[3]) | _arra_bit0_out_d_15))
    arrA_bit0_out_d <= (((rd_addr == lit(31, width: 5)) & arrA_bit0_q[0]) | (((rd_addr == lit(30, width: 5)) & arrA_bit0_q[1]) | _arra_bit0_out_d_16))
    _arrc_bit0_out_d_17 = (((rd_addr == lit(1, width: 5)) & arrC_bit0_q[30]) | ((rd_addr == lit(0, width: 5)) & arrC_bit0_q[31]))
    _arrc_bit0_out_d_18 = (((rd_addr == lit(3, width: 5)) & arrC_bit0_q[28]) | (((rd_addr == lit(2, width: 5)) & arrC_bit0_q[29]) | _arrc_bit0_out_d_17))
    _arrc_bit0_out_d_19 = (((rd_addr == lit(5, width: 5)) & arrC_bit0_q[26]) | (((rd_addr == lit(4, width: 5)) & arrC_bit0_q[27]) | _arrc_bit0_out_d_18))
    _arrc_bit0_out_d_20 = (((rd_addr == lit(7, width: 5)) & arrC_bit0_q[24]) | (((rd_addr == lit(6, width: 5)) & arrC_bit0_q[25]) | _arrc_bit0_out_d_19))
    _arrc_bit0_out_d_21 = (((rd_addr == lit(9, width: 5)) & arrC_bit0_q[22]) | (((rd_addr == lit(8, width: 5)) & arrC_bit0_q[23]) | _arrc_bit0_out_d_20))
    _arrc_bit0_out_d_22 = (((rd_addr == lit(11, width: 5)) & arrC_bit0_q[20]) | (((rd_addr == lit(10, width: 5)) & arrC_bit0_q[21]) | _arrc_bit0_out_d_21))
    _arrc_bit0_out_d_23 = (((rd_addr == lit(13, width: 5)) & arrC_bit0_q[18]) | (((rd_addr == lit(12, width: 5)) & arrC_bit0_q[19]) | _arrc_bit0_out_d_22))
    _arrc_bit0_out_d_24 = (((rd_addr == lit(15, width: 5)) & arrC_bit0_q[16]) | (((rd_addr == lit(14, width: 5)) & arrC_bit0_q[17]) | _arrc_bit0_out_d_23))
    _arrc_bit0_out_d_25 = (((rd_addr == lit(17, width: 5)) & arrC_bit0_q[14]) | (((rd_addr == lit(16, width: 5)) & arrC_bit0_q[15]) | _arrc_bit0_out_d_24))
    _arrc_bit0_out_d_26 = (((rd_addr == lit(19, width: 5)) & arrC_bit0_q[12]) | (((rd_addr == lit(18, width: 5)) & arrC_bit0_q[13]) | _arrc_bit0_out_d_25))
    _arrc_bit0_out_d_27 = (((rd_addr == lit(21, width: 5)) & arrC_bit0_q[10]) | (((rd_addr == lit(20, width: 5)) & arrC_bit0_q[11]) | _arrc_bit0_out_d_26))
    _arrc_bit0_out_d_28 = (((rd_addr == lit(23, width: 5)) & arrC_bit0_q[8]) | (((rd_addr == lit(22, width: 5)) & arrC_bit0_q[9]) | _arrc_bit0_out_d_27))
    _arrc_bit0_out_d_29 = (((rd_addr == lit(25, width: 5)) & arrC_bit0_q[6]) | (((rd_addr == lit(24, width: 5)) & arrC_bit0_q[7]) | _arrc_bit0_out_d_28))
    _arrc_bit0_out_d_30 = (((rd_addr == lit(27, width: 5)) & arrC_bit0_q[4]) | (((rd_addr == lit(26, width: 5)) & arrC_bit0_q[5]) | _arrc_bit0_out_d_29))
    _arrc_bit0_out_d_31 = (((rd_addr == lit(29, width: 5)) & arrC_bit0_q[2]) | (((rd_addr == lit(28, width: 5)) & arrC_bit0_q[3]) | _arrc_bit0_out_d_30))
    arrC_bit0_out_d <= (((rd_addr == lit(31, width: 5)) & arrC_bit0_q[0]) | (((rd_addr == lit(30, width: 5)) & arrC_bit0_q[1]) | _arrc_bit0_out_d_31))
    ary_nsl_thold_0_b <= (~ary_nsl_thold_0)
    siv <= cat(sov[139..0], func_scan_in)
    func_scan_out <= sov[140]
    abst_scan_out <= tidn[35..34]
    time_scan_out <= tidn[35]
    repr_scan_out <= tidn[35]
    bo_pc_failout <= tidn[35..34]
    bo_pc_diagloop <= tidn[35..34]
    arrA_bit0_latch_force_t <= tidn[35]
    arrA_bit0_latch_d_mode <= tidn[35]
    arrA_bit0_latch_sg <= tidn[35]
    arrA_bit0_latch_delay_lclkr <= tidn[35]
    arrA_bit0_latch_mpw1_b <= tidn[35]
    arrA_bit0_latch_mpw2_b <= tidn[35]
    arrA_bit0_latch_scin <= tidn[35].replicate(32)
    arrC_bit0_latch_force_t <= tidn[35]
    arrC_bit0_latch_d_mode <= tidn[35]
    arrC_bit0_latch_sg <= tidn[35]
    arrC_bit0_latch_delay_lclkr <= tidn[35]
    arrC_bit0_latch_mpw1_b <= tidn[35]
    arrC_bit0_latch_mpw2_b <= tidn[35]
    arrC_bit0_latch_scin <= tidn[35].replicate(32)
    arrA_bit0_out_latch_force_t <= tidn[35]
    arrA_bit0_out_latch_d_mode <= tidn[35]
    arrA_bit0_out_latch_sg <= tidn[35]
    arrA_bit0_out_latch_delay_lclkr <= tidn[35]
    arrA_bit0_out_latch_mpw1_b <= tidn[35]
    arrA_bit0_out_latch_mpw2_b <= tidn[35]
    arrA_bit0_out_latch_scin <= tidn[35]
    arrC_bit0_out_latch_force_t <= tidn[35]
    arrC_bit0_out_latch_d_mode <= tidn[35]
    arrC_bit0_out_latch_sg <= tidn[35]
    arrC_bit0_out_latch_delay_lclkr <= tidn[35]
    arrC_bit0_out_latch_mpw1_b <= tidn[35]
    arrC_bit0_out_latch_mpw2_b <= tidn[35]
    arrC_bit0_out_latch_scin <= tidn[35]
    arr0_A_DIA <= ramb_data_in_l[35..4]
    arr0_A_DIB <= tidn[35..4]
    arr0_A_DIPA <= ramb_data_in_l[3..0]
    arr0_A_DIPB <= tidn[3..0]
    arr0_A_ENA <= act[1]
    arr0_A_ENB <= act[1]
    arr0_A_WEB <= tidn[35]
    arr1_B_DIA <= ramb_data_in_r[35..4]
    arr1_B_DIB <= tidn[35..4]
    arr1_B_DIPA <= ramb_data_in_r[3..0]
    arr1_B_DIPB <= tidn[3..0]
    arr1_B_ENA <= act[1]
    arr1_B_ENB <= act[1]
    arr1_B_WEB <= tidn[35]
    arr2_C_DIA <= ramb_data_in_l[35..4]
    arr2_C_DIB <= tidn[35..4]
    arr2_C_DIPA <= ramb_data_in_l[3..0]
    arr2_C_DIPB <= tidn[3..0]
    arr2_C_ENA <= act[0]
    arr2_C_ENB <= act[0]
    arr2_C_WEB <= tidn[35]
    arr3_D_DIA <= ramb_data_in_r[35..4]
    arr3_D_DIB <= tidn[35..4]
    arr3_D_DIPA <= ramb_data_in_r[3..0]
    arr3_D_DIPB <= tidn[3..0]
    arr3_D_ENA <= act[0]
    arr3_D_ENB <= act[0]
    arr3_D_WEB <= tidn[35]
    rd_act_reg_scin <= siv[140..139]
    data_out0_reg_act <= rd_act_q[1]
    data_out0_reg_scin <= siv[138..69]
    data_out0_reg_din <= data_out_d[139..70]
    data_out1_reg_act <= rd_act_q[0]
    data_out1_reg_scin <= siv[69..0]
    data_out1_reg_din <= data_out_d[69..0]
    rd_addr0_0_0 <= rd_addr[0]
    rd_addr0_1_1 <= rd_addr[1]
    rd_addr0_2_2 <= rd_addr[2]
    rd_addr0_3_3 <= rd_addr[3]
    rd_addr0_4_4 <= rd_addr[4]
    rd_addr0 <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), rd_addr0_4_4,
      rd_addr0_3_3, rd_addr0_2_2, rd_addr0_1_1, rd_addr0_0_0
    )
    wr_addr1_0_0 <= wr_addr[0]
    wr_addr1_1_1 <= wr_addr[1]
    wr_addr1_2_2 <= wr_addr[2]
    wr_addr1_3_3 <= wr_addr[3]
    wr_addr1_4_4 <= wr_addr[4]
    wr_addr1 <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), wr_addr1_4_4,
      wr_addr1_3_3, wr_addr1_2_2, wr_addr1_1_1, wr_addr1_0_0
    )
    arrA_bit0_wen_0_0 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_31_iDummy))
    arrA_bit0_wen_1_1 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_30_iDummy))
    arrA_bit0_wen_2_2 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_29_iDummy))
    arrA_bit0_wen_3_3 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_28_iDummy))
    arrA_bit0_wen_4_4 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_27_iDummy))
    arrA_bit0_wen_5_5 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_26_iDummy))
    arrA_bit0_wen_6_6 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_25_iDummy))
    arrA_bit0_wen_7_7 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_24_iDummy))
    arrA_bit0_wen_8_8 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_23_iDummy))
    arrA_bit0_wen_9_9 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_22_iDummy))
    arrA_bit0_wen_10_10 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_21_iDummy))
    arrA_bit0_wen_11_11 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_20_iDummy))
    arrA_bit0_wen_12_12 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_19_iDummy))
    arrA_bit0_wen_13_13 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_18_iDummy))
    arrA_bit0_wen_14_14 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_17_iDummy))
    arrA_bit0_wen_15_15 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_16_iDummy))
    arrA_bit0_wen_16_16 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_15_iDummy))
    arrA_bit0_wen_17_17 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_14_iDummy))
    arrA_bit0_wen_18_18 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_13_iDummy))
    arrA_bit0_wen_19_19 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_12_iDummy))
    arrA_bit0_wen_20_20 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_11_iDummy))
    arrA_bit0_wen_21_21 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_10_iDummy))
    arrA_bit0_wen_22_22 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_9_iDummy))
    arrA_bit0_wen_23_23 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_8_iDummy))
    arrA_bit0_wen_24_24 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_7_iDummy))
    arrA_bit0_wen_25_25 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_6_iDummy))
    arrA_bit0_wen_26_26 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_5_iDummy))
    arrA_bit0_wen_27_27 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_4_iDummy))
    arrA_bit0_wen_28_28 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_3_iDummy))
    arrA_bit0_wen_29_29 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_2_iDummy))
    arrA_bit0_wen_30_30 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_1_iDummy))
    arrA_bit0_wen_31_31 <= (write_enable_AB & (wr_addr == arr_bit0_arr_bit0_0_iDummy))
    arrA_bit0_wen <= cat(
      arrA_bit0_wen_31_31, arrA_bit0_wen_30_30, arrA_bit0_wen_29_29, arrA_bit0_wen_28_28,
      arrA_bit0_wen_27_27, arrA_bit0_wen_26_26, arrA_bit0_wen_25_25, arrA_bit0_wen_24_24,
      arrA_bit0_wen_23_23, arrA_bit0_wen_22_22, arrA_bit0_wen_21_21, arrA_bit0_wen_20_20,
      arrA_bit0_wen_19_19, arrA_bit0_wen_18_18, arrA_bit0_wen_17_17, arrA_bit0_wen_16_16,
      arrA_bit0_wen_15_15, arrA_bit0_wen_14_14, arrA_bit0_wen_13_13, arrA_bit0_wen_12_12,
      arrA_bit0_wen_11_11, arrA_bit0_wen_10_10, arrA_bit0_wen_9_9, arrA_bit0_wen_8_8,
      arrA_bit0_wen_7_7, arrA_bit0_wen_6_6, arrA_bit0_wen_5_5, arrA_bit0_wen_4_4, arrA_bit0_wen_3_3,
      arrA_bit0_wen_2_2, arrA_bit0_wen_1_1, arrA_bit0_wen_0_0
    )
    arrC_bit0_wen_0_0 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_31_iDummy))
    arrC_bit0_wen_1_1 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_30_iDummy))
    arrC_bit0_wen_2_2 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_29_iDummy))
    arrC_bit0_wen_3_3 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_28_iDummy))
    arrC_bit0_wen_4_4 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_27_iDummy))
    arrC_bit0_wen_5_5 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_26_iDummy))
    arrC_bit0_wen_6_6 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_25_iDummy))
    arrC_bit0_wen_7_7 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_24_iDummy))
    arrC_bit0_wen_8_8 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_23_iDummy))
    arrC_bit0_wen_9_9 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_22_iDummy))
    arrC_bit0_wen_10_10 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_21_iDummy))
    arrC_bit0_wen_11_11 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_20_iDummy))
    arrC_bit0_wen_12_12 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_19_iDummy))
    arrC_bit0_wen_13_13 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_18_iDummy))
    arrC_bit0_wen_14_14 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_17_iDummy))
    arrC_bit0_wen_15_15 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_16_iDummy))
    arrC_bit0_wen_16_16 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_15_iDummy))
    arrC_bit0_wen_17_17 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_14_iDummy))
    arrC_bit0_wen_18_18 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_13_iDummy))
    arrC_bit0_wen_19_19 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_12_iDummy))
    arrC_bit0_wen_20_20 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_11_iDummy))
    arrC_bit0_wen_21_21 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_10_iDummy))
    arrC_bit0_wen_22_22 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_9_iDummy))
    arrC_bit0_wen_23_23 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_8_iDummy))
    arrC_bit0_wen_24_24 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_7_iDummy))
    arrC_bit0_wen_25_25 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_6_iDummy))
    arrC_bit0_wen_26_26 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_5_iDummy))
    arrC_bit0_wen_27_27 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_4_iDummy))
    arrC_bit0_wen_28_28 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_3_iDummy))
    arrC_bit0_wen_29_29 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_2_iDummy))
    arrC_bit0_wen_30_30 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_1_iDummy))
    arrC_bit0_wen_31_31 <= (write_enable_CD & (wr_addr == arr_bit0_arr_bit0_0_iDummy))
    arrC_bit0_wen <= cat(
      arrC_bit0_wen_31_31, arrC_bit0_wen_30_30, arrC_bit0_wen_29_29, arrC_bit0_wen_28_28,
      arrC_bit0_wen_27_27, arrC_bit0_wen_26_26, arrC_bit0_wen_25_25, arrC_bit0_wen_24_24,
      arrC_bit0_wen_23_23, arrC_bit0_wen_22_22, arrC_bit0_wen_21_21, arrC_bit0_wen_20_20,
      arrC_bit0_wen_19_19, arrC_bit0_wen_18_18, arrC_bit0_wen_17_17, arrC_bit0_wen_16_16,
      arrC_bit0_wen_15_15, arrC_bit0_wen_14_14, arrC_bit0_wen_13_13, arrC_bit0_wen_12_12,
      arrC_bit0_wen_11_11, arrC_bit0_wen_10_10, arrC_bit0_wen_9_9, arrC_bit0_wen_8_8,
      arrC_bit0_wen_7_7, arrC_bit0_wen_6_6, arrC_bit0_wen_5_5, arrC_bit0_wen_4_4, arrC_bit0_wen_3_3,
      arrC_bit0_wen_2_2, arrC_bit0_wen_1_1, arrC_bit0_wen_0_0
    )
    arrA_bit0_d_0_0 <= mux((arrA_bit0_wen_0_0 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[0])
    arrA_bit0_d_1_1 <= mux((arrA_bit0_wen_1_1 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[1])
    arrA_bit0_d_2_2 <= mux((arrA_bit0_wen_2_2 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[2])
    arrA_bit0_d_3_3 <= mux((arrA_bit0_wen_3_3 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[3])
    arrA_bit0_d_4_4 <= mux((arrA_bit0_wen_4_4 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[4])
    arrA_bit0_d_5_5 <= mux((arrA_bit0_wen_5_5 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[5])
    arrA_bit0_d_6_6 <= mux((arrA_bit0_wen_6_6 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[6])
    arrA_bit0_d_7_7 <= mux((arrA_bit0_wen_7_7 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[7])
    arrA_bit0_d_8_8 <= mux((arrA_bit0_wen_8_8 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[8])
    arrA_bit0_d_9_9 <= mux((arrA_bit0_wen_9_9 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[9])
    arrA_bit0_d_10_10 <= mux((arrA_bit0_wen_10_10 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[10])
    arrA_bit0_d_11_11 <= mux((arrA_bit0_wen_11_11 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[11])
    arrA_bit0_d_12_12 <= mux((arrA_bit0_wen_12_12 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[12])
    arrA_bit0_d_13_13 <= mux((arrA_bit0_wen_13_13 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[13])
    arrA_bit0_d_14_14 <= mux((arrA_bit0_wen_14_14 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[14])
    arrA_bit0_d_15_15 <= mux((arrA_bit0_wen_15_15 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[15])
    arrA_bit0_d_16_16 <= mux((arrA_bit0_wen_16_16 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[16])
    arrA_bit0_d_17_17 <= mux((arrA_bit0_wen_17_17 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[17])
    arrA_bit0_d_18_18 <= mux((arrA_bit0_wen_18_18 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[18])
    arrA_bit0_d_19_19 <= mux((arrA_bit0_wen_19_19 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[19])
    arrA_bit0_d_20_20 <= mux((arrA_bit0_wen_20_20 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[20])
    arrA_bit0_d_21_21 <= mux((arrA_bit0_wen_21_21 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[21])
    arrA_bit0_d_22_22 <= mux((arrA_bit0_wen_22_22 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[22])
    arrA_bit0_d_23_23 <= mux((arrA_bit0_wen_23_23 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[23])
    arrA_bit0_d_24_24 <= mux((arrA_bit0_wen_24_24 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[24])
    arrA_bit0_d_25_25 <= mux((arrA_bit0_wen_25_25 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[25])
    arrA_bit0_d_26_26 <= mux((arrA_bit0_wen_26_26 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[26])
    arrA_bit0_d_27_27 <= mux((arrA_bit0_wen_27_27 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[27])
    arrA_bit0_d_28_28 <= mux((arrA_bit0_wen_28_28 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[28])
    arrA_bit0_d_29_29 <= mux((arrA_bit0_wen_29_29 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[29])
    arrA_bit0_d_30_30 <= mux((arrA_bit0_wen_30_30 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[30])
    arrA_bit0_d_31_31 <= mux((arrA_bit0_wen_31_31 == lit(1, width: 1)), array_wr_data[69], arrA_bit0_q[31])
    arrA_bit0_d <= cat(
      arrA_bit0_d_31_31, arrA_bit0_d_30_30, arrA_bit0_d_29_29, arrA_bit0_d_28_28, arrA_bit0_d_27_27,
      arrA_bit0_d_26_26, arrA_bit0_d_25_25, arrA_bit0_d_24_24, arrA_bit0_d_23_23, arrA_bit0_d_22_22,
      arrA_bit0_d_21_21, arrA_bit0_d_20_20, arrA_bit0_d_19_19, arrA_bit0_d_18_18, arrA_bit0_d_17_17,
      arrA_bit0_d_16_16, arrA_bit0_d_15_15, arrA_bit0_d_14_14, arrA_bit0_d_13_13, arrA_bit0_d_12_12,
      arrA_bit0_d_11_11, arrA_bit0_d_10_10, arrA_bit0_d_9_9, arrA_bit0_d_8_8, arrA_bit0_d_7_7,
      arrA_bit0_d_6_6, arrA_bit0_d_5_5, arrA_bit0_d_4_4, arrA_bit0_d_3_3, arrA_bit0_d_2_2,
      arrA_bit0_d_1_1, arrA_bit0_d_0_0
    )
    arrC_bit0_d_0_0 <= mux((arrC_bit0_wen_0_0 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[0])
    arrC_bit0_d_1_1 <= mux((arrC_bit0_wen_1_1 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[1])
    arrC_bit0_d_2_2 <= mux((arrC_bit0_wen_2_2 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[2])
    arrC_bit0_d_3_3 <= mux((arrC_bit0_wen_3_3 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[3])
    arrC_bit0_d_4_4 <= mux((arrC_bit0_wen_4_4 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[4])
    arrC_bit0_d_5_5 <= mux((arrC_bit0_wen_5_5 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[5])
    arrC_bit0_d_6_6 <= mux((arrC_bit0_wen_6_6 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[6])
    arrC_bit0_d_7_7 <= mux((arrC_bit0_wen_7_7 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[7])
    arrC_bit0_d_8_8 <= mux((arrC_bit0_wen_8_8 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[8])
    arrC_bit0_d_9_9 <= mux((arrC_bit0_wen_9_9 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[9])
    arrC_bit0_d_10_10 <= mux((arrC_bit0_wen_10_10 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[10])
    arrC_bit0_d_11_11 <= mux((arrC_bit0_wen_11_11 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[11])
    arrC_bit0_d_12_12 <= mux((arrC_bit0_wen_12_12 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[12])
    arrC_bit0_d_13_13 <= mux((arrC_bit0_wen_13_13 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[13])
    arrC_bit0_d_14_14 <= mux((arrC_bit0_wen_14_14 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[14])
    arrC_bit0_d_15_15 <= mux((arrC_bit0_wen_15_15 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[15])
    arrC_bit0_d_16_16 <= mux((arrC_bit0_wen_16_16 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[16])
    arrC_bit0_d_17_17 <= mux((arrC_bit0_wen_17_17 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[17])
    arrC_bit0_d_18_18 <= mux((arrC_bit0_wen_18_18 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[18])
    arrC_bit0_d_19_19 <= mux((arrC_bit0_wen_19_19 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[19])
    arrC_bit0_d_20_20 <= mux((arrC_bit0_wen_20_20 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[20])
    arrC_bit0_d_21_21 <= mux((arrC_bit0_wen_21_21 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[21])
    arrC_bit0_d_22_22 <= mux((arrC_bit0_wen_22_22 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[22])
    arrC_bit0_d_23_23 <= mux((arrC_bit0_wen_23_23 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[23])
    arrC_bit0_d_24_24 <= mux((arrC_bit0_wen_24_24 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[24])
    arrC_bit0_d_25_25 <= mux((arrC_bit0_wen_25_25 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[25])
    arrC_bit0_d_26_26 <= mux((arrC_bit0_wen_26_26 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[26])
    arrC_bit0_d_27_27 <= mux((arrC_bit0_wen_27_27 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[27])
    arrC_bit0_d_28_28 <= mux((arrC_bit0_wen_28_28 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[28])
    arrC_bit0_d_29_29 <= mux((arrC_bit0_wen_29_29 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[29])
    arrC_bit0_d_30_30 <= mux((arrC_bit0_wen_30_30 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[30])
    arrC_bit0_d_31_31 <= mux((arrC_bit0_wen_31_31 == lit(1, width: 1)), array_wr_data[69], arrC_bit0_q[31])
    arrC_bit0_d <= cat(
      arrC_bit0_d_31_31, arrC_bit0_d_30_30, arrC_bit0_d_29_29, arrC_bit0_d_28_28, arrC_bit0_d_27_27,
      arrC_bit0_d_26_26, arrC_bit0_d_25_25, arrC_bit0_d_24_24, arrC_bit0_d_23_23, arrC_bit0_d_22_22,
      arrC_bit0_d_21_21, arrC_bit0_d_20_20, arrC_bit0_d_19_19, arrC_bit0_d_18_18, arrC_bit0_d_17_17,
      arrC_bit0_d_16_16, arrC_bit0_d_15_15, arrC_bit0_d_14_14, arrC_bit0_d_13_13, arrC_bit0_d_12_12,
      arrC_bit0_d_11_11, arrC_bit0_d_10_10, arrC_bit0_d_9_9, arrC_bit0_d_8_8, arrC_bit0_d_7_7,
      arrC_bit0_d_6_6, arrC_bit0_d_5_5, arrC_bit0_d_4_4, arrC_bit0_d_3_3, arrC_bit0_d_2_2,
      arrC_bit0_d_1_1, arrC_bit0_d_0_0
    )
    ramb_data_p0_outA <= cat(arr0_A_DOA, arr0_A_DOPA)
    ramb_data_p1_outA <= cat(arr0_A_DOB, arr0_A_DOPB)
    ramb_data_p0_outB <= cat(arr1_B_DOA, arr1_B_DOPA)
    ramb_data_p1_outB <= cat(arr1_B_DOB, arr1_B_DOPB)
    ramb_data_p0_outC <= cat(arr2_C_DOA, arr2_C_DOPA)
    ramb_data_p1_outC <= cat(arr2_C_DOB, arr2_C_DOPB)
    ramb_data_p0_outD <= cat(arr3_D_DOA, arr3_D_DOPA)
    ramb_data_p1_outD <= cat(arr3_D_DOB, arr3_D_DOPB)
    data_out_q <= cat(data_out0_reg_dout, data_out1_reg_dout)
  end
end
