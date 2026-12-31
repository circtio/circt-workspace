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
# //  Description:  XU Rotate/Logical Unit
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_rot.v:37 (fixed configuration)
class TriStRot < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_rot"
  end

  input :clk
  input :rst
  input :vdd
  input :gnd
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :ex1_act
  input :ex1_instr, width: 32
  input :ex2_isel_fcn, width: 4
  output :ex2_sel_rot_log
  input :ex2_rs0_b, width: 64
  input :ex2_rs1_b, width: 64
  input :ex2_alu_rt, width: 64
  output :ex3_rt, width: 64
  output :ex2_log_rt, width: 64
  output :ex3_xer_ca
  output :ex3_cr_eq, width: 2

  wire :ex2_act_q
  wire :ex2_mb_ins_q, width: 6
  wire :ex2_me_ins_b_q, width: 6
  wire :ex2_sh_amt_q, width: 6
  wire :ex2_sh_right_q, width: 3
  wire :ex1_sh_right_vec, width: 3
  wire :ex2_sh_word_q, width: 2
  wire :ex1_sh_word_vec, width: 2
  wire :ex2_zm_ins_q
  wire :ex2_chk_shov_wd_q
  wire :ex2_chk_shov_dw_q
  wire :ex2_use_sh_amt_hi_q
  wire :ex1_use_sh_amt_hi
  wire :ex2_use_sh_amt_lo_q
  wire :ex1_use_sh_amt_lo
  wire :ex2_use_rb_amt_hi_q
  wire :ex2_use_rb_amt_lo_q
  wire :ex2_use_me_rb_hi_q
  wire :ex2_use_me_rb_lo_q
  wire :ex2_use_mb_rb_hi_q
  wire :ex2_use_mb_rb_lo_q
  wire :ex2_use_me_ins_hi_q
  wire :ex2_use_me_ins_lo_q
  wire :ex2_use_mb_ins_hi_q
  wire :ex2_use_mb_ins_lo_q
  wire :ex2_ins_prtyw_q
  wire :ex2_ins_prtyd_q
  wire :ex2_mb_gt_me_q
  wire :ex2_cmp_byte_q
  wire :ex2_sgnxtd_byte_q
  wire :ex2_sgnxtd_half_q
  wire :ex2_sgnxtd_wd_q
  wire :ex2_sra_wd_q
  wire :ex2_sra_dw_q
  wire :ex2_log_fcn_q, width: 4
  wire :ex2_log_fcn_d, width: 4
  wire :ex2_sel_rot_log_q
  wire :ex3_sh_word_q
  wire :ex3_rotate_b_q, width: 64
  wire :ex2_result, width: 64
  wire :ex3_result_b_q, width: 64
  wire :ex2_rotate, width: 64
  wire :ex3_mask_b_q, width: 64
  wire :ex2_mask, width: 64
  wire :ex3_sra_se_q
  wire :ex2_sra_se
  wire :dummy_q
  wire :siv, width: 248
  wire :sov, width: 248
  wire :rot_lclk_int
  wire :rot_d1clk_int
  wire :rot_d2clk_int
  wire :ex2_zm
  wire :ex2_use_sh_amt, width: 6
  wire :ex2_use_rb_amt, width: 6
  wire :ex2_use_me_rb, width: 6
  wire :ex2_use_mb_rb, width: 6
  wire :ex2_use_me_ins, width: 6
  wire :ex2_use_mb_ins, width: 6
  wire :ex2_sh_amt0_b, width: 6
  wire :ex2_sh_amt1_b, width: 6
  wire :ex2_sh_amt, width: 6
  wire :ex2_mb0_b, width: 6
  wire :ex2_mb1_b, width: 6
  wire :ex2_mb, width: 6
  wire :ex2_me0, width: 6
  wire :ex2_me1, width: 6
  wire :ex2_me_b, width: 6
  wire :ex2_mask_b, width: 64
  wire :ex2_insert, width: 64
  wire :ex2_sel_add
  wire :ex2_msk_rot_b, width: 64
  wire :ex2_msk_ins_b, width: 64
  wire :ex2_msk_rot, width: 64
  wire :ex2_msk_ins, width: 64
  wire :ex2_result_0_b, width: 64
  wire :ex2_result_1_b, width: 64
  wire :ex2_result_2_b, width: 64
  wire :ca_root_b, width: 64
  wire :ca_or_hi
  wire :ca_or_lo
  wire :ex2_act_unqiue
  wire :ex2_ins_rs0, width: 64
  wire :ex2_ins_rs1, width: 64
  wire :ex2_rot_rs0, width: 64
  wire :ex2_rot_rs1, width: 7
  wire :ex3_result_q, width: 64
  wire :ex3_rotate_q, width: 64
  wire :ex1_zm_ins
  wire :ex1_mb_ins, width: 6
  wire :ex1_me_ins_b, width: 6
  wire :ex1_sh_amt, width: 6
  wire :ex1_sh_right
  wire :ex1_sh_word
  wire :ex1_use_rb_amt_hi
  wire :ex1_use_rb_amt_lo
  wire :ex1_use_me_rb_hi
  wire :ex1_use_me_rb_lo
  wire :ex1_use_mb_rb_hi
  wire :ex1_use_mb_rb_lo
  wire :ex1_use_me_ins_hi
  wire :ex1_use_me_ins_lo
  wire :ex1_use_mb_ins_hi
  wire :ex1_use_mb_ins_lo
  wire :ex1_ins_prtyw
  wire :ex1_ins_prtyd
  wire :ex1_chk_shov_wd
  wire :ex1_chk_shov_dw
  wire :ex1_mb_gt_me
  wire :ex1_cmp_byt
  wire :ex1_sgnxtd_byte
  wire :ex1_sgnxtd_half
  wire :ex1_sgnxtd_wd
  wire :ex1_sra_wd
  wire :ex1_sra_dw
  wire :ex1_log_fcn, width: 4
  wire :ex2_log_fcn, width: 4
  wire :ex1_sel_rot_log
  wire :ex2_act_latch_act
  wire :ex2_act_latch_scin
  wire :ex2_act_latch_scout
  wire :ex2_mb_ins_latch_scin, width: 6
  wire :ex2_mb_ins_latch_scout, width: 6
  wire :ex2_me_ins_b_latch_scin, width: 6
  wire :ex2_me_ins_b_latch_scout, width: 6
  wire :ex2_sh_amt_latch_scin, width: 6
  wire :ex2_sh_amt_latch_scout, width: 6
  wire :ex2_sh_right_latch_scin, width: 3
  wire :ex2_sh_right_latch_scout, width: 3
  wire :ex2_sh_word_latch_scin, width: 2
  wire :ex2_sh_word_latch_scout, width: 2
  wire :ex2_zm_ins_latch_scin
  wire :ex2_zm_ins_latch_scout
  wire :ex2_chk_shov_wd_latch_scin
  wire :ex2_chk_shov_wd_latch_scout
  wire :ex2_chk_shov_dw_latch_scin
  wire :ex2_chk_shov_dw_latch_scout
  wire :ex2_use_sh_amt_hi_latch_scin
  wire :ex2_use_sh_amt_hi_latch_scout
  wire :ex2_use_sh_amt_lo_latch_scin
  wire :ex2_use_sh_amt_lo_latch_scout
  wire :ex2_use_rb_amt_hi_latch_scin
  wire :ex2_use_rb_amt_hi_latch_scout
  wire :ex2_use_rb_amt_lo_latch_scin
  wire :ex2_use_rb_amt_lo_latch_scout
  wire :ex2_use_me_rb_hi_latch_scin
  wire :ex2_use_me_rb_hi_latch_scout
  wire :ex2_use_me_rb_lo_latch_scin
  wire :ex2_use_me_rb_lo_latch_scout
  wire :ex2_use_mb_rb_hi_latch_scin
  wire :ex2_use_mb_rb_hi_latch_scout
  wire :ex2_use_mb_rb_lo_latch_scin
  wire :ex2_use_mb_rb_lo_latch_scout
  wire :ex2_use_me_ins_hi_latch_scin
  wire :ex2_use_me_ins_hi_latch_scout
  wire :ex2_use_me_ins_lo_latch_scin
  wire :ex2_use_me_ins_lo_latch_scout
  wire :ex2_use_mb_ins_hi_latch_scin
  wire :ex2_use_mb_ins_hi_latch_scout
  wire :ex2_use_mb_ins_lo_latch_scin
  wire :ex2_use_mb_ins_lo_latch_scout
  wire :ex2_ins_prtyw_latch_scin
  wire :ex2_ins_prtyw_latch_scout
  wire :ex2_ins_prtyd_latch_scin
  wire :ex2_ins_prtyd_latch_scout
  wire :ex2_mb_gt_me_latch_scin
  wire :ex2_mb_gt_me_latch_scout
  wire :ex2_cmp_byte_latch_scin
  wire :ex2_cmp_byte_latch_scout
  wire :ex2_sgnxtd_byte_latch_scin
  wire :ex2_sgnxtd_byte_latch_scout
  wire :ex2_sgnxtd_half_latch_scin
  wire :ex2_sgnxtd_half_latch_scout
  wire :ex2_sgnxtd_wd_latch_scin
  wire :ex2_sgnxtd_wd_latch_scout
  wire :ex2_sra_wd_latch_scin
  wire :ex2_sra_wd_latch_scout
  wire :ex2_sra_dw_latch_scin
  wire :ex2_sra_dw_latch_scout
  wire :ex2_log_fcn_latch_scin, width: 4
  wire :ex2_log_fcn_latch_scout, width: 4
  wire :ex2_sel_rot_log_latch_scin
  wire :ex2_sel_rot_log_latch_scout
  wire :ex3_sh_word_latch_scin
  wire :ex3_sh_word_latch_din
  wire :ex3_sh_word_latch_scout
  wire :rot_lat_scanin, width: 64
  wire :rot_lat_scanout, width: 64
  wire :res_lat_scanin, width: 64
  wire :res_lat_scanout, width: 64
  wire :msk_lat_scanin, width: 64
  wire :msk_lat_scanout, width: 64
  wire :ex3_sra_se_latch_scin
  wire :ex3_sra_se_latch_scout
  wire :dummy_latch_act
  wire :dummy_latch_scin
  wire :dummy_latch_scout

  instance :dec, TriStRotDec
  port :ex1_instr => [:dec, :i]
  port [:dec, :ex1_zm_ins] => :ex1_zm_ins
  port [:dec, :ex1_mb_ins] => :ex1_mb_ins
  port [:dec, :ex1_me_ins_b] => :ex1_me_ins_b
  port [:dec, :ex1_sh_amt] => :ex1_sh_amt
  port [:dec, :ex1_sh_right] => :ex1_sh_right
  port [:dec, :ex1_sh_word] => :ex1_sh_word
  port [:dec, :ex1_use_rb_amt_hi] => :ex1_use_rb_amt_hi
  port [:dec, :ex1_use_rb_amt_lo] => :ex1_use_rb_amt_lo
  port [:dec, :ex1_use_me_rb_hi] => :ex1_use_me_rb_hi
  port [:dec, :ex1_use_me_rb_lo] => :ex1_use_me_rb_lo
  port [:dec, :ex1_use_mb_rb_hi] => :ex1_use_mb_rb_hi
  port [:dec, :ex1_use_mb_rb_lo] => :ex1_use_mb_rb_lo
  port [:dec, :ex1_use_me_ins_hi] => :ex1_use_me_ins_hi
  port [:dec, :ex1_use_me_ins_lo] => :ex1_use_me_ins_lo
  port [:dec, :ex1_use_mb_ins_hi] => :ex1_use_mb_ins_hi
  port [:dec, :ex1_use_mb_ins_lo] => :ex1_use_mb_ins_lo
  port [:dec, :ex1_ins_prtyw] => :ex1_ins_prtyw
  port [:dec, :ex1_ins_prtyd] => :ex1_ins_prtyd
  port [:dec, :ex1_chk_shov_wd] => :ex1_chk_shov_wd
  port [:dec, :ex1_chk_shov_dw] => :ex1_chk_shov_dw
  port [:dec, :ex1_mb_gt_me] => :ex1_mb_gt_me
  port [:dec, :ex1_cmp_byt] => :ex1_cmp_byt
  port [:dec, :ex1_sgnxtd_byte] => :ex1_sgnxtd_byte
  port [:dec, :ex1_sgnxtd_half] => :ex1_sgnxtd_half
  port [:dec, :ex1_sgnxtd_wd] => :ex1_sgnxtd_wd
  port [:dec, :ex1_sra_dw] => :ex1_sra_dw
  port [:dec, :ex1_sra_wd] => :ex1_sra_wd
  port [:dec, :ex1_log_fcn] => :ex1_log_fcn
  port [:dec, :ex1_sel_rot_log] => :ex1_sel_rot_log

  instance :msk, TriStRotMask
  port :ex2_mb => [:msk, :mb]
  port :ex2_me_b => [:msk, :me_b]
  port :ex2_zm => [:msk, :zm]
  port :ex2_mb_gt_me_q => [:msk, :mb_gt_me]
  port [:msk, :mask] => :ex2_mask

  instance :ins, TriStRotIns
  port :ex2_log_fcn => [:ins, :ins_log_fcn]
  port :ex2_cmp_byte_q => [:ins, :ins_cmp_byt]
  port :ex2_sra_wd_q => [:ins, :ins_sra_wd]
  port :ex2_sra_dw_q => [:ins, :ins_sra_dw]
  port :ex2_sgnxtd_byte_q => [:ins, :ins_xtd_byte]
  port :ex2_sgnxtd_half_q => [:ins, :ins_xtd_half]
  port :ex2_sgnxtd_wd_q => [:ins, :ins_xtd_wd]
  port :ex2_ins_prtyw_q => [:ins, :ins_prtyw]
  port :ex2_ins_prtyd_q => [:ins, :ins_prtyd]
  port :ex2_ins_rs0 => [:ins, :data0_i]
  port :ex2_ins_rs1 => [:ins, :data1_i]
  port [:ins, :mrg_byp_log] => :ex2_log_rt
  port [:ins, :res_ins] => :ex2_insert

  instance :rol64, TriStRotRol64
  port :ex2_sh_word_q => [:rol64, :word]
  port :ex2_sh_right_q => [:rol64, :right]
  port :ex2_sh_amt => [:rol64, :amt]
  port :ex2_rot_rs0 => [:rol64, :data_i]
  port [:rol64, :res_rot] => :ex2_rotate

  instance :or3232, TriStOr3232B
  port :ca_root_b => [:or3232, :d_b]
  port [:or3232, :or_hi] => :ca_or_hi
  port [:or3232, :or_lo] => :ca_or_lo

  instance :ex2_act_latch, TriRlmlatchP
  port :vdd => [:ex2_act_latch, :vd]
  port :gnd => [:ex2_act_latch, :gd]
  port :clk => [:ex2_act_latch, :clk]
  port :rst => [:ex2_act_latch, :rst]
  port :ex2_act_latch_act => [:ex2_act_latch, :act]
  port :func_sl_force => [:ex2_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_act_latch, :thold_b]
  port :d_mode_dc => [:ex2_act_latch, :d_mode]
  port :sg_0 => [:ex2_act_latch, :sg]
  port :delay_lclkr_dc => [:ex2_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_act_latch, :mpw2_b]
  port :ex2_act_latch_scin => [:ex2_act_latch, :scin]
  port :ex1_act => [:ex2_act_latch, :din]
  port [:ex2_act_latch, :scout] => :ex2_act_latch_scout
  port [:ex2_act_latch, :dout] => :ex2_act_q

  instance :ex2_mb_ins_latch, TriRlmregP3
  port :vdd => [:ex2_mb_ins_latch, :vd]
  port :gnd => [:ex2_mb_ins_latch, :gd]
  port :clk => [:ex2_mb_ins_latch, :clk]
  port :rst => [:ex2_mb_ins_latch, :rst]
  port :ex1_act => [:ex2_mb_ins_latch, :act]
  port :func_sl_force => [:ex2_mb_ins_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mb_ins_latch, :thold_b]
  port :d_mode_dc => [:ex2_mb_ins_latch, :d_mode]
  port :sg_0 => [:ex2_mb_ins_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mb_ins_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mb_ins_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mb_ins_latch, :mpw2_b]
  port :ex2_mb_ins_latch_scin => [:ex2_mb_ins_latch, :scin]
  port :ex1_mb_ins => [:ex2_mb_ins_latch, :din]
  port [:ex2_mb_ins_latch, :scout] => :ex2_mb_ins_latch_scout
  port [:ex2_mb_ins_latch, :dout] => :ex2_mb_ins_q

  instance :ex2_me_ins_b_latch, TriRlmregP3
  port :vdd => [:ex2_me_ins_b_latch, :vd]
  port :gnd => [:ex2_me_ins_b_latch, :gd]
  port :clk => [:ex2_me_ins_b_latch, :clk]
  port :rst => [:ex2_me_ins_b_latch, :rst]
  port :ex1_act => [:ex2_me_ins_b_latch, :act]
  port :func_sl_force => [:ex2_me_ins_b_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_me_ins_b_latch, :thold_b]
  port :d_mode_dc => [:ex2_me_ins_b_latch, :d_mode]
  port :sg_0 => [:ex2_me_ins_b_latch, :sg]
  port :delay_lclkr_dc => [:ex2_me_ins_b_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_me_ins_b_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_me_ins_b_latch, :mpw2_b]
  port :ex2_me_ins_b_latch_scin => [:ex2_me_ins_b_latch, :scin]
  port :ex1_me_ins_b => [:ex2_me_ins_b_latch, :din]
  port [:ex2_me_ins_b_latch, :scout] => :ex2_me_ins_b_latch_scout
  port [:ex2_me_ins_b_latch, :dout] => :ex2_me_ins_b_q

  instance :ex2_sh_amt_latch, TriRlmregP3
  port :vdd => [:ex2_sh_amt_latch, :vd]
  port :gnd => [:ex2_sh_amt_latch, :gd]
  port :clk => [:ex2_sh_amt_latch, :clk]
  port :rst => [:ex2_sh_amt_latch, :rst]
  port :ex1_act => [:ex2_sh_amt_latch, :act]
  port :func_sl_force => [:ex2_sh_amt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sh_amt_latch, :thold_b]
  port :d_mode_dc => [:ex2_sh_amt_latch, :d_mode]
  port :sg_0 => [:ex2_sh_amt_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sh_amt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sh_amt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sh_amt_latch, :mpw2_b]
  port :ex2_sh_amt_latch_scin => [:ex2_sh_amt_latch, :scin]
  port :ex1_sh_amt => [:ex2_sh_amt_latch, :din]
  port [:ex2_sh_amt_latch, :scout] => :ex2_sh_amt_latch_scout
  port [:ex2_sh_amt_latch, :dout] => :ex2_sh_amt_q

  instance :ex2_sh_right_latch, TriRlmregP22
  port :vdd => [:ex2_sh_right_latch, :vd]
  port :gnd => [:ex2_sh_right_latch, :gd]
  port :clk => [:ex2_sh_right_latch, :clk]
  port :rst => [:ex2_sh_right_latch, :rst]
  port :ex1_act => [:ex2_sh_right_latch, :act]
  port :func_sl_force => [:ex2_sh_right_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sh_right_latch, :thold_b]
  port :d_mode_dc => [:ex2_sh_right_latch, :d_mode]
  port :sg_0 => [:ex2_sh_right_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sh_right_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sh_right_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sh_right_latch, :mpw2_b]
  port :ex2_sh_right_latch_scin => [:ex2_sh_right_latch, :scin]
  port :ex1_sh_right_vec => [:ex2_sh_right_latch, :din]
  port [:ex2_sh_right_latch, :scout] => :ex2_sh_right_latch_scout
  port [:ex2_sh_right_latch, :dout] => :ex2_sh_right_q

  instance :ex2_sh_word_latch, TriRlmregP13
  port :vdd => [:ex2_sh_word_latch, :vd]
  port :gnd => [:ex2_sh_word_latch, :gd]
  port :clk => [:ex2_sh_word_latch, :clk]
  port :rst => [:ex2_sh_word_latch, :rst]
  port :ex1_act => [:ex2_sh_word_latch, :act]
  port :func_sl_force => [:ex2_sh_word_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sh_word_latch, :thold_b]
  port :d_mode_dc => [:ex2_sh_word_latch, :d_mode]
  port :sg_0 => [:ex2_sh_word_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sh_word_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sh_word_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sh_word_latch, :mpw2_b]
  port :ex2_sh_word_latch_scin => [:ex2_sh_word_latch, :scin]
  port :ex1_sh_word_vec => [:ex2_sh_word_latch, :din]
  port [:ex2_sh_word_latch, :scout] => :ex2_sh_word_latch_scout
  port [:ex2_sh_word_latch, :dout] => :ex2_sh_word_q

  instance :ex2_zm_ins_latch, TriRlmlatchP
  port :vdd => [:ex2_zm_ins_latch, :vd]
  port :gnd => [:ex2_zm_ins_latch, :gd]
  port :clk => [:ex2_zm_ins_latch, :clk]
  port :rst => [:ex2_zm_ins_latch, :rst]
  port :ex1_act => [:ex2_zm_ins_latch, :act]
  port :func_sl_force => [:ex2_zm_ins_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_zm_ins_latch, :thold_b]
  port :d_mode_dc => [:ex2_zm_ins_latch, :d_mode]
  port :sg_0 => [:ex2_zm_ins_latch, :sg]
  port :delay_lclkr_dc => [:ex2_zm_ins_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_zm_ins_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_zm_ins_latch, :mpw2_b]
  port :ex2_zm_ins_latch_scin => [:ex2_zm_ins_latch, :scin]
  port :ex1_zm_ins => [:ex2_zm_ins_latch, :din]
  port [:ex2_zm_ins_latch, :scout] => :ex2_zm_ins_latch_scout
  port [:ex2_zm_ins_latch, :dout] => :ex2_zm_ins_q

  instance :ex2_chk_shov_wd_latch, TriRlmlatchP
  port :vdd => [:ex2_chk_shov_wd_latch, :vd]
  port :gnd => [:ex2_chk_shov_wd_latch, :gd]
  port :clk => [:ex2_chk_shov_wd_latch, :clk]
  port :rst => [:ex2_chk_shov_wd_latch, :rst]
  port :ex1_act => [:ex2_chk_shov_wd_latch, :act]
  port :func_sl_force => [:ex2_chk_shov_wd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_chk_shov_wd_latch, :thold_b]
  port :d_mode_dc => [:ex2_chk_shov_wd_latch, :d_mode]
  port :sg_0 => [:ex2_chk_shov_wd_latch, :sg]
  port :delay_lclkr_dc => [:ex2_chk_shov_wd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_chk_shov_wd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_chk_shov_wd_latch, :mpw2_b]
  port :ex2_chk_shov_wd_latch_scin => [:ex2_chk_shov_wd_latch, :scin]
  port :ex1_chk_shov_wd => [:ex2_chk_shov_wd_latch, :din]
  port [:ex2_chk_shov_wd_latch, :scout] => :ex2_chk_shov_wd_latch_scout
  port [:ex2_chk_shov_wd_latch, :dout] => :ex2_chk_shov_wd_q

  instance :ex2_chk_shov_dw_latch, TriRlmlatchP
  port :vdd => [:ex2_chk_shov_dw_latch, :vd]
  port :gnd => [:ex2_chk_shov_dw_latch, :gd]
  port :clk => [:ex2_chk_shov_dw_latch, :clk]
  port :rst => [:ex2_chk_shov_dw_latch, :rst]
  port :ex1_act => [:ex2_chk_shov_dw_latch, :act]
  port :func_sl_force => [:ex2_chk_shov_dw_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_chk_shov_dw_latch, :thold_b]
  port :d_mode_dc => [:ex2_chk_shov_dw_latch, :d_mode]
  port :sg_0 => [:ex2_chk_shov_dw_latch, :sg]
  port :delay_lclkr_dc => [:ex2_chk_shov_dw_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_chk_shov_dw_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_chk_shov_dw_latch, :mpw2_b]
  port :ex2_chk_shov_dw_latch_scin => [:ex2_chk_shov_dw_latch, :scin]
  port :ex1_chk_shov_dw => [:ex2_chk_shov_dw_latch, :din]
  port [:ex2_chk_shov_dw_latch, :scout] => :ex2_chk_shov_dw_latch_scout
  port [:ex2_chk_shov_dw_latch, :dout] => :ex2_chk_shov_dw_q

  instance :ex2_use_sh_amt_hi_latch, TriRlmlatchP
  port :vdd => [:ex2_use_sh_amt_hi_latch, :vd]
  port :gnd => [:ex2_use_sh_amt_hi_latch, :gd]
  port :clk => [:ex2_use_sh_amt_hi_latch, :clk]
  port :rst => [:ex2_use_sh_amt_hi_latch, :rst]
  port :ex1_act => [:ex2_use_sh_amt_hi_latch, :act]
  port :func_sl_force => [:ex2_use_sh_amt_hi_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_sh_amt_hi_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_sh_amt_hi_latch, :d_mode]
  port :sg_0 => [:ex2_use_sh_amt_hi_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_sh_amt_hi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_sh_amt_hi_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_sh_amt_hi_latch, :mpw2_b]
  port :ex2_use_sh_amt_hi_latch_scin => [:ex2_use_sh_amt_hi_latch, :scin]
  port :ex1_use_sh_amt_hi => [:ex2_use_sh_amt_hi_latch, :din]
  port [:ex2_use_sh_amt_hi_latch, :scout] => :ex2_use_sh_amt_hi_latch_scout
  port [:ex2_use_sh_amt_hi_latch, :dout] => :ex2_use_sh_amt_hi_q

  instance :ex2_use_sh_amt_lo_latch, TriRlmlatchP
  port :vdd => [:ex2_use_sh_amt_lo_latch, :vd]
  port :gnd => [:ex2_use_sh_amt_lo_latch, :gd]
  port :clk => [:ex2_use_sh_amt_lo_latch, :clk]
  port :rst => [:ex2_use_sh_amt_lo_latch, :rst]
  port :ex1_act => [:ex2_use_sh_amt_lo_latch, :act]
  port :func_sl_force => [:ex2_use_sh_amt_lo_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_sh_amt_lo_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_sh_amt_lo_latch, :d_mode]
  port :sg_0 => [:ex2_use_sh_amt_lo_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_sh_amt_lo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_sh_amt_lo_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_sh_amt_lo_latch, :mpw2_b]
  port :ex2_use_sh_amt_lo_latch_scin => [:ex2_use_sh_amt_lo_latch, :scin]
  port :ex1_use_sh_amt_lo => [:ex2_use_sh_amt_lo_latch, :din]
  port [:ex2_use_sh_amt_lo_latch, :scout] => :ex2_use_sh_amt_lo_latch_scout
  port [:ex2_use_sh_amt_lo_latch, :dout] => :ex2_use_sh_amt_lo_q

  instance :ex2_use_rb_amt_hi_latch, TriRlmlatchP
  port :vdd => [:ex2_use_rb_amt_hi_latch, :vd]
  port :gnd => [:ex2_use_rb_amt_hi_latch, :gd]
  port :clk => [:ex2_use_rb_amt_hi_latch, :clk]
  port :rst => [:ex2_use_rb_amt_hi_latch, :rst]
  port :ex1_act => [:ex2_use_rb_amt_hi_latch, :act]
  port :func_sl_force => [:ex2_use_rb_amt_hi_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_rb_amt_hi_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_rb_amt_hi_latch, :d_mode]
  port :sg_0 => [:ex2_use_rb_amt_hi_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_rb_amt_hi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_rb_amt_hi_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_rb_amt_hi_latch, :mpw2_b]
  port :ex2_use_rb_amt_hi_latch_scin => [:ex2_use_rb_amt_hi_latch, :scin]
  port :ex1_use_rb_amt_hi => [:ex2_use_rb_amt_hi_latch, :din]
  port [:ex2_use_rb_amt_hi_latch, :scout] => :ex2_use_rb_amt_hi_latch_scout
  port [:ex2_use_rb_amt_hi_latch, :dout] => :ex2_use_rb_amt_hi_q

  instance :ex2_use_rb_amt_lo_latch, TriRlmlatchP
  port :vdd => [:ex2_use_rb_amt_lo_latch, :vd]
  port :gnd => [:ex2_use_rb_amt_lo_latch, :gd]
  port :clk => [:ex2_use_rb_amt_lo_latch, :clk]
  port :rst => [:ex2_use_rb_amt_lo_latch, :rst]
  port :ex1_act => [:ex2_use_rb_amt_lo_latch, :act]
  port :func_sl_force => [:ex2_use_rb_amt_lo_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_rb_amt_lo_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_rb_amt_lo_latch, :d_mode]
  port :sg_0 => [:ex2_use_rb_amt_lo_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_rb_amt_lo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_rb_amt_lo_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_rb_amt_lo_latch, :mpw2_b]
  port :ex2_use_rb_amt_lo_latch_scin => [:ex2_use_rb_amt_lo_latch, :scin]
  port :ex1_use_rb_amt_lo => [:ex2_use_rb_amt_lo_latch, :din]
  port [:ex2_use_rb_amt_lo_latch, :scout] => :ex2_use_rb_amt_lo_latch_scout
  port [:ex2_use_rb_amt_lo_latch, :dout] => :ex2_use_rb_amt_lo_q

  instance :ex2_use_me_rb_hi_latch, TriRlmlatchP
  port :vdd => [:ex2_use_me_rb_hi_latch, :vd]
  port :gnd => [:ex2_use_me_rb_hi_latch, :gd]
  port :clk => [:ex2_use_me_rb_hi_latch, :clk]
  port :rst => [:ex2_use_me_rb_hi_latch, :rst]
  port :ex1_act => [:ex2_use_me_rb_hi_latch, :act]
  port :func_sl_force => [:ex2_use_me_rb_hi_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_me_rb_hi_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_me_rb_hi_latch, :d_mode]
  port :sg_0 => [:ex2_use_me_rb_hi_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_me_rb_hi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_me_rb_hi_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_me_rb_hi_latch, :mpw2_b]
  port :ex2_use_me_rb_hi_latch_scin => [:ex2_use_me_rb_hi_latch, :scin]
  port :ex1_use_me_rb_hi => [:ex2_use_me_rb_hi_latch, :din]
  port [:ex2_use_me_rb_hi_latch, :scout] => :ex2_use_me_rb_hi_latch_scout
  port [:ex2_use_me_rb_hi_latch, :dout] => :ex2_use_me_rb_hi_q

  instance :ex2_use_me_rb_lo_latch, TriRlmlatchP
  port :vdd => [:ex2_use_me_rb_lo_latch, :vd]
  port :gnd => [:ex2_use_me_rb_lo_latch, :gd]
  port :clk => [:ex2_use_me_rb_lo_latch, :clk]
  port :rst => [:ex2_use_me_rb_lo_latch, :rst]
  port :ex1_act => [:ex2_use_me_rb_lo_latch, :act]
  port :func_sl_force => [:ex2_use_me_rb_lo_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_me_rb_lo_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_me_rb_lo_latch, :d_mode]
  port :sg_0 => [:ex2_use_me_rb_lo_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_me_rb_lo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_me_rb_lo_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_me_rb_lo_latch, :mpw2_b]
  port :ex2_use_me_rb_lo_latch_scin => [:ex2_use_me_rb_lo_latch, :scin]
  port :ex1_use_me_rb_lo => [:ex2_use_me_rb_lo_latch, :din]
  port [:ex2_use_me_rb_lo_latch, :scout] => :ex2_use_me_rb_lo_latch_scout
  port [:ex2_use_me_rb_lo_latch, :dout] => :ex2_use_me_rb_lo_q

  instance :ex2_use_mb_rb_hi_latch, TriRlmlatchP
  port :vdd => [:ex2_use_mb_rb_hi_latch, :vd]
  port :gnd => [:ex2_use_mb_rb_hi_latch, :gd]
  port :clk => [:ex2_use_mb_rb_hi_latch, :clk]
  port :rst => [:ex2_use_mb_rb_hi_latch, :rst]
  port :ex1_act => [:ex2_use_mb_rb_hi_latch, :act]
  port :func_sl_force => [:ex2_use_mb_rb_hi_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_mb_rb_hi_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_mb_rb_hi_latch, :d_mode]
  port :sg_0 => [:ex2_use_mb_rb_hi_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_mb_rb_hi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_mb_rb_hi_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_mb_rb_hi_latch, :mpw2_b]
  port :ex2_use_mb_rb_hi_latch_scin => [:ex2_use_mb_rb_hi_latch, :scin]
  port :ex1_use_mb_rb_hi => [:ex2_use_mb_rb_hi_latch, :din]
  port [:ex2_use_mb_rb_hi_latch, :scout] => :ex2_use_mb_rb_hi_latch_scout
  port [:ex2_use_mb_rb_hi_latch, :dout] => :ex2_use_mb_rb_hi_q

  instance :ex2_use_mb_rb_lo_latch, TriRlmlatchP
  port :vdd => [:ex2_use_mb_rb_lo_latch, :vd]
  port :gnd => [:ex2_use_mb_rb_lo_latch, :gd]
  port :clk => [:ex2_use_mb_rb_lo_latch, :clk]
  port :rst => [:ex2_use_mb_rb_lo_latch, :rst]
  port :ex1_act => [:ex2_use_mb_rb_lo_latch, :act]
  port :func_sl_force => [:ex2_use_mb_rb_lo_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_mb_rb_lo_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_mb_rb_lo_latch, :d_mode]
  port :sg_0 => [:ex2_use_mb_rb_lo_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_mb_rb_lo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_mb_rb_lo_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_mb_rb_lo_latch, :mpw2_b]
  port :ex2_use_mb_rb_lo_latch_scin => [:ex2_use_mb_rb_lo_latch, :scin]
  port :ex1_use_mb_rb_lo => [:ex2_use_mb_rb_lo_latch, :din]
  port [:ex2_use_mb_rb_lo_latch, :scout] => :ex2_use_mb_rb_lo_latch_scout
  port [:ex2_use_mb_rb_lo_latch, :dout] => :ex2_use_mb_rb_lo_q

  instance :ex2_use_me_ins_hi_latch, TriRlmlatchP
  port :vdd => [:ex2_use_me_ins_hi_latch, :vd]
  port :gnd => [:ex2_use_me_ins_hi_latch, :gd]
  port :clk => [:ex2_use_me_ins_hi_latch, :clk]
  port :rst => [:ex2_use_me_ins_hi_latch, :rst]
  port :ex1_act => [:ex2_use_me_ins_hi_latch, :act]
  port :func_sl_force => [:ex2_use_me_ins_hi_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_me_ins_hi_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_me_ins_hi_latch, :d_mode]
  port :sg_0 => [:ex2_use_me_ins_hi_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_me_ins_hi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_me_ins_hi_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_me_ins_hi_latch, :mpw2_b]
  port :ex2_use_me_ins_hi_latch_scin => [:ex2_use_me_ins_hi_latch, :scin]
  port :ex1_use_me_ins_hi => [:ex2_use_me_ins_hi_latch, :din]
  port [:ex2_use_me_ins_hi_latch, :scout] => :ex2_use_me_ins_hi_latch_scout
  port [:ex2_use_me_ins_hi_latch, :dout] => :ex2_use_me_ins_hi_q

  instance :ex2_use_me_ins_lo_latch, TriRlmlatchP
  port :vdd => [:ex2_use_me_ins_lo_latch, :vd]
  port :gnd => [:ex2_use_me_ins_lo_latch, :gd]
  port :clk => [:ex2_use_me_ins_lo_latch, :clk]
  port :rst => [:ex2_use_me_ins_lo_latch, :rst]
  port :ex1_act => [:ex2_use_me_ins_lo_latch, :act]
  port :func_sl_force => [:ex2_use_me_ins_lo_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_me_ins_lo_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_me_ins_lo_latch, :d_mode]
  port :sg_0 => [:ex2_use_me_ins_lo_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_me_ins_lo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_me_ins_lo_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_me_ins_lo_latch, :mpw2_b]
  port :ex2_use_me_ins_lo_latch_scin => [:ex2_use_me_ins_lo_latch, :scin]
  port :ex1_use_me_ins_lo => [:ex2_use_me_ins_lo_latch, :din]
  port [:ex2_use_me_ins_lo_latch, :scout] => :ex2_use_me_ins_lo_latch_scout
  port [:ex2_use_me_ins_lo_latch, :dout] => :ex2_use_me_ins_lo_q

  instance :ex2_use_mb_ins_hi_latch, TriRlmlatchP
  port :vdd => [:ex2_use_mb_ins_hi_latch, :vd]
  port :gnd => [:ex2_use_mb_ins_hi_latch, :gd]
  port :clk => [:ex2_use_mb_ins_hi_latch, :clk]
  port :rst => [:ex2_use_mb_ins_hi_latch, :rst]
  port :ex1_act => [:ex2_use_mb_ins_hi_latch, :act]
  port :func_sl_force => [:ex2_use_mb_ins_hi_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_mb_ins_hi_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_mb_ins_hi_latch, :d_mode]
  port :sg_0 => [:ex2_use_mb_ins_hi_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_mb_ins_hi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_mb_ins_hi_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_mb_ins_hi_latch, :mpw2_b]
  port :ex2_use_mb_ins_hi_latch_scin => [:ex2_use_mb_ins_hi_latch, :scin]
  port :ex1_use_mb_ins_hi => [:ex2_use_mb_ins_hi_latch, :din]
  port [:ex2_use_mb_ins_hi_latch, :scout] => :ex2_use_mb_ins_hi_latch_scout
  port [:ex2_use_mb_ins_hi_latch, :dout] => :ex2_use_mb_ins_hi_q

  instance :ex2_use_mb_ins_lo_latch, TriRlmlatchP
  port :vdd => [:ex2_use_mb_ins_lo_latch, :vd]
  port :gnd => [:ex2_use_mb_ins_lo_latch, :gd]
  port :clk => [:ex2_use_mb_ins_lo_latch, :clk]
  port :rst => [:ex2_use_mb_ins_lo_latch, :rst]
  port :ex1_act => [:ex2_use_mb_ins_lo_latch, :act]
  port :func_sl_force => [:ex2_use_mb_ins_lo_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_use_mb_ins_lo_latch, :thold_b]
  port :d_mode_dc => [:ex2_use_mb_ins_lo_latch, :d_mode]
  port :sg_0 => [:ex2_use_mb_ins_lo_latch, :sg]
  port :delay_lclkr_dc => [:ex2_use_mb_ins_lo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_use_mb_ins_lo_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_use_mb_ins_lo_latch, :mpw2_b]
  port :ex2_use_mb_ins_lo_latch_scin => [:ex2_use_mb_ins_lo_latch, :scin]
  port :ex1_use_mb_ins_lo => [:ex2_use_mb_ins_lo_latch, :din]
  port [:ex2_use_mb_ins_lo_latch, :scout] => :ex2_use_mb_ins_lo_latch_scout
  port [:ex2_use_mb_ins_lo_latch, :dout] => :ex2_use_mb_ins_lo_q

  instance :ex2_ins_prtyw_latch, TriRlmlatchP
  port :vdd => [:ex2_ins_prtyw_latch, :vd]
  port :gnd => [:ex2_ins_prtyw_latch, :gd]
  port :clk => [:ex2_ins_prtyw_latch, :clk]
  port :rst => [:ex2_ins_prtyw_latch, :rst]
  port :ex1_act => [:ex2_ins_prtyw_latch, :act]
  port :func_sl_force => [:ex2_ins_prtyw_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ins_prtyw_latch, :thold_b]
  port :d_mode_dc => [:ex2_ins_prtyw_latch, :d_mode]
  port :sg_0 => [:ex2_ins_prtyw_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ins_prtyw_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ins_prtyw_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ins_prtyw_latch, :mpw2_b]
  port :ex2_ins_prtyw_latch_scin => [:ex2_ins_prtyw_latch, :scin]
  port :ex1_ins_prtyw => [:ex2_ins_prtyw_latch, :din]
  port [:ex2_ins_prtyw_latch, :scout] => :ex2_ins_prtyw_latch_scout
  port [:ex2_ins_prtyw_latch, :dout] => :ex2_ins_prtyw_q

  instance :ex2_ins_prtyd_latch, TriRlmlatchP
  port :vdd => [:ex2_ins_prtyd_latch, :vd]
  port :gnd => [:ex2_ins_prtyd_latch, :gd]
  port :clk => [:ex2_ins_prtyd_latch, :clk]
  port :rst => [:ex2_ins_prtyd_latch, :rst]
  port :ex1_act => [:ex2_ins_prtyd_latch, :act]
  port :func_sl_force => [:ex2_ins_prtyd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ins_prtyd_latch, :thold_b]
  port :d_mode_dc => [:ex2_ins_prtyd_latch, :d_mode]
  port :sg_0 => [:ex2_ins_prtyd_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ins_prtyd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ins_prtyd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ins_prtyd_latch, :mpw2_b]
  port :ex2_ins_prtyd_latch_scin => [:ex2_ins_prtyd_latch, :scin]
  port :ex1_ins_prtyd => [:ex2_ins_prtyd_latch, :din]
  port [:ex2_ins_prtyd_latch, :scout] => :ex2_ins_prtyd_latch_scout
  port [:ex2_ins_prtyd_latch, :dout] => :ex2_ins_prtyd_q

  instance :ex2_mb_gt_me_latch, TriRlmlatchP
  port :vdd => [:ex2_mb_gt_me_latch, :vd]
  port :gnd => [:ex2_mb_gt_me_latch, :gd]
  port :clk => [:ex2_mb_gt_me_latch, :clk]
  port :rst => [:ex2_mb_gt_me_latch, :rst]
  port :ex1_act => [:ex2_mb_gt_me_latch, :act]
  port :func_sl_force => [:ex2_mb_gt_me_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mb_gt_me_latch, :thold_b]
  port :d_mode_dc => [:ex2_mb_gt_me_latch, :d_mode]
  port :sg_0 => [:ex2_mb_gt_me_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mb_gt_me_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mb_gt_me_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mb_gt_me_latch, :mpw2_b]
  port :ex2_mb_gt_me_latch_scin => [:ex2_mb_gt_me_latch, :scin]
  port :ex1_mb_gt_me => [:ex2_mb_gt_me_latch, :din]
  port [:ex2_mb_gt_me_latch, :scout] => :ex2_mb_gt_me_latch_scout
  port [:ex2_mb_gt_me_latch, :dout] => :ex2_mb_gt_me_q

  instance :ex2_cmp_byte_latch, TriRlmlatchP
  port :vdd => [:ex2_cmp_byte_latch, :vd]
  port :gnd => [:ex2_cmp_byte_latch, :gd]
  port :clk => [:ex2_cmp_byte_latch, :clk]
  port :rst => [:ex2_cmp_byte_latch, :rst]
  port :ex1_act => [:ex2_cmp_byte_latch, :act]
  port :func_sl_force => [:ex2_cmp_byte_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_cmp_byte_latch, :thold_b]
  port :d_mode_dc => [:ex2_cmp_byte_latch, :d_mode]
  port :sg_0 => [:ex2_cmp_byte_latch, :sg]
  port :delay_lclkr_dc => [:ex2_cmp_byte_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_cmp_byte_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_cmp_byte_latch, :mpw2_b]
  port :ex2_cmp_byte_latch_scin => [:ex2_cmp_byte_latch, :scin]
  port :ex1_cmp_byt => [:ex2_cmp_byte_latch, :din]
  port [:ex2_cmp_byte_latch, :scout] => :ex2_cmp_byte_latch_scout
  port [:ex2_cmp_byte_latch, :dout] => :ex2_cmp_byte_q

  instance :ex2_sgnxtd_byte_latch, TriRlmlatchP
  port :vdd => [:ex2_sgnxtd_byte_latch, :vd]
  port :gnd => [:ex2_sgnxtd_byte_latch, :gd]
  port :clk => [:ex2_sgnxtd_byte_latch, :clk]
  port :rst => [:ex2_sgnxtd_byte_latch, :rst]
  port :ex1_act => [:ex2_sgnxtd_byte_latch, :act]
  port :func_sl_force => [:ex2_sgnxtd_byte_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sgnxtd_byte_latch, :thold_b]
  port :d_mode_dc => [:ex2_sgnxtd_byte_latch, :d_mode]
  port :sg_0 => [:ex2_sgnxtd_byte_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sgnxtd_byte_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sgnxtd_byte_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sgnxtd_byte_latch, :mpw2_b]
  port :ex2_sgnxtd_byte_latch_scin => [:ex2_sgnxtd_byte_latch, :scin]
  port :ex1_sgnxtd_byte => [:ex2_sgnxtd_byte_latch, :din]
  port [:ex2_sgnxtd_byte_latch, :scout] => :ex2_sgnxtd_byte_latch_scout
  port [:ex2_sgnxtd_byte_latch, :dout] => :ex2_sgnxtd_byte_q

  instance :ex2_sgnxtd_half_latch, TriRlmlatchP
  port :vdd => [:ex2_sgnxtd_half_latch, :vd]
  port :gnd => [:ex2_sgnxtd_half_latch, :gd]
  port :clk => [:ex2_sgnxtd_half_latch, :clk]
  port :rst => [:ex2_sgnxtd_half_latch, :rst]
  port :ex1_act => [:ex2_sgnxtd_half_latch, :act]
  port :func_sl_force => [:ex2_sgnxtd_half_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sgnxtd_half_latch, :thold_b]
  port :d_mode_dc => [:ex2_sgnxtd_half_latch, :d_mode]
  port :sg_0 => [:ex2_sgnxtd_half_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sgnxtd_half_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sgnxtd_half_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sgnxtd_half_latch, :mpw2_b]
  port :ex2_sgnxtd_half_latch_scin => [:ex2_sgnxtd_half_latch, :scin]
  port :ex1_sgnxtd_half => [:ex2_sgnxtd_half_latch, :din]
  port [:ex2_sgnxtd_half_latch, :scout] => :ex2_sgnxtd_half_latch_scout
  port [:ex2_sgnxtd_half_latch, :dout] => :ex2_sgnxtd_half_q

  instance :ex2_sgnxtd_wd_latch, TriRlmlatchP
  port :vdd => [:ex2_sgnxtd_wd_latch, :vd]
  port :gnd => [:ex2_sgnxtd_wd_latch, :gd]
  port :clk => [:ex2_sgnxtd_wd_latch, :clk]
  port :rst => [:ex2_sgnxtd_wd_latch, :rst]
  port :ex1_act => [:ex2_sgnxtd_wd_latch, :act]
  port :func_sl_force => [:ex2_sgnxtd_wd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sgnxtd_wd_latch, :thold_b]
  port :d_mode_dc => [:ex2_sgnxtd_wd_latch, :d_mode]
  port :sg_0 => [:ex2_sgnxtd_wd_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sgnxtd_wd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sgnxtd_wd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sgnxtd_wd_latch, :mpw2_b]
  port :ex2_sgnxtd_wd_latch_scin => [:ex2_sgnxtd_wd_latch, :scin]
  port :ex1_sgnxtd_wd => [:ex2_sgnxtd_wd_latch, :din]
  port [:ex2_sgnxtd_wd_latch, :scout] => :ex2_sgnxtd_wd_latch_scout
  port [:ex2_sgnxtd_wd_latch, :dout] => :ex2_sgnxtd_wd_q

  instance :ex2_sra_wd_latch, TriRlmlatchP
  port :vdd => [:ex2_sra_wd_latch, :vd]
  port :gnd => [:ex2_sra_wd_latch, :gd]
  port :clk => [:ex2_sra_wd_latch, :clk]
  port :rst => [:ex2_sra_wd_latch, :rst]
  port :ex1_act => [:ex2_sra_wd_latch, :act]
  port :func_sl_force => [:ex2_sra_wd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sra_wd_latch, :thold_b]
  port :d_mode_dc => [:ex2_sra_wd_latch, :d_mode]
  port :sg_0 => [:ex2_sra_wd_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sra_wd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sra_wd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sra_wd_latch, :mpw2_b]
  port :ex2_sra_wd_latch_scin => [:ex2_sra_wd_latch, :scin]
  port :ex1_sra_wd => [:ex2_sra_wd_latch, :din]
  port [:ex2_sra_wd_latch, :scout] => :ex2_sra_wd_latch_scout
  port [:ex2_sra_wd_latch, :dout] => :ex2_sra_wd_q

  instance :ex2_sra_dw_latch, TriRlmlatchP
  port :vdd => [:ex2_sra_dw_latch, :vd]
  port :gnd => [:ex2_sra_dw_latch, :gd]
  port :clk => [:ex2_sra_dw_latch, :clk]
  port :rst => [:ex2_sra_dw_latch, :rst]
  port :ex1_act => [:ex2_sra_dw_latch, :act]
  port :func_sl_force => [:ex2_sra_dw_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sra_dw_latch, :thold_b]
  port :d_mode_dc => [:ex2_sra_dw_latch, :d_mode]
  port :sg_0 => [:ex2_sra_dw_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sra_dw_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sra_dw_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sra_dw_latch, :mpw2_b]
  port :ex2_sra_dw_latch_scin => [:ex2_sra_dw_latch, :scin]
  port :ex1_sra_dw => [:ex2_sra_dw_latch, :din]
  port [:ex2_sra_dw_latch, :scout] => :ex2_sra_dw_latch_scout
  port [:ex2_sra_dw_latch, :dout] => :ex2_sra_dw_q

  instance :ex2_log_fcn_latch, TriRlmregP14
  port :vdd => [:ex2_log_fcn_latch, :vd]
  port :gnd => [:ex2_log_fcn_latch, :gd]
  port :clk => [:ex2_log_fcn_latch, :clk]
  port :rst => [:ex2_log_fcn_latch, :rst]
  port :ex1_act => [:ex2_log_fcn_latch, :act]
  port :func_sl_force => [:ex2_log_fcn_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_log_fcn_latch, :thold_b]
  port :d_mode_dc => [:ex2_log_fcn_latch, :d_mode]
  port :sg_0 => [:ex2_log_fcn_latch, :sg]
  port :delay_lclkr_dc => [:ex2_log_fcn_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_log_fcn_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_log_fcn_latch, :mpw2_b]
  port :ex2_log_fcn_latch_scin => [:ex2_log_fcn_latch, :scin]
  port :ex2_log_fcn_d => [:ex2_log_fcn_latch, :din]
  port [:ex2_log_fcn_latch, :scout] => :ex2_log_fcn_latch_scout
  port [:ex2_log_fcn_latch, :dout] => :ex2_log_fcn_q

  instance :ex2_sel_rot_log_latch, TriRlmlatchP
  port :vdd => [:ex2_sel_rot_log_latch, :vd]
  port :gnd => [:ex2_sel_rot_log_latch, :gd]
  port :clk => [:ex2_sel_rot_log_latch, :clk]
  port :rst => [:ex2_sel_rot_log_latch, :rst]
  port :ex1_act => [:ex2_sel_rot_log_latch, :act]
  port :func_sl_force => [:ex2_sel_rot_log_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_sel_rot_log_latch, :thold_b]
  port :d_mode_dc => [:ex2_sel_rot_log_latch, :d_mode]
  port :sg_0 => [:ex2_sel_rot_log_latch, :sg]
  port :delay_lclkr_dc => [:ex2_sel_rot_log_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sel_rot_log_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sel_rot_log_latch, :mpw2_b]
  port :ex2_sel_rot_log_latch_scin => [:ex2_sel_rot_log_latch, :scin]
  port :ex1_sel_rot_log => [:ex2_sel_rot_log_latch, :din]
  port [:ex2_sel_rot_log_latch, :scout] => :ex2_sel_rot_log_latch_scout
  port [:ex2_sel_rot_log_latch, :dout] => :ex2_sel_rot_log_q

  instance :ex3_sh_word_latch, TriRlmlatchP
  port :vdd => [:ex3_sh_word_latch, :vd]
  port :gnd => [:ex3_sh_word_latch, :gd]
  port :clk => [:ex3_sh_word_latch, :clk]
  port :rst => [:ex3_sh_word_latch, :rst]
  port :ex2_act_q => [:ex3_sh_word_latch, :act]
  port :func_sl_force => [:ex3_sh_word_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_sh_word_latch, :thold_b]
  port :d_mode_dc => [:ex3_sh_word_latch, :d_mode]
  port :sg_0 => [:ex3_sh_word_latch, :sg]
  port :delay_lclkr_dc => [:ex3_sh_word_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sh_word_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sh_word_latch, :mpw2_b]
  port :ex3_sh_word_latch_scin => [:ex3_sh_word_latch, :scin]
  port :ex3_sh_word_latch_din => [:ex3_sh_word_latch, :din]
  port [:ex3_sh_word_latch, :scout] => :ex3_sh_word_latch_scout
  port [:ex3_sh_word_latch, :dout] => :ex3_sh_word_q

  instance :ex3_mrg_lcb, TriLcbnd
  port :vdd => [:ex3_mrg_lcb, :vd]
  port :gnd => [:ex3_mrg_lcb, :gd]
  port :ex2_act_unqiue => [:ex3_mrg_lcb, :act]
  port :delay_lclkr_dc => [:ex3_mrg_lcb, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mrg_lcb, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mrg_lcb, :mpw2_b]
  port :clk => [:ex3_mrg_lcb, :clk]
  port :rst => [:ex3_mrg_lcb, :rst]
  port :func_sl_force => [:ex3_mrg_lcb, :force_t]
  port :sg_0 => [:ex3_mrg_lcb, :sg]
  port :func_sl_thold_0_b => [:ex3_mrg_lcb, :thold_b]
  port [:ex3_mrg_lcb, :d1clk] => :rot_d1clk_int
  port [:ex3_mrg_lcb, :d2clk] => :rot_d2clk_int
  port [:ex3_mrg_lcb, :lclk] => :rot_lclk_int

  instance :rot_lat, TriInvNlats291
  port :vdd => [:rot_lat, :vd]
  port :gnd => [:rot_lat, :gd]
  port :clk => [:rot_lat, :clk]
  port :rst => [:rot_lat, :rst]
  port :rot_d1clk_int => [:rot_lat, :d1clk]
  port :rot_d2clk_int => [:rot_lat, :d2clk]
  port :rot_lat_scanin => [:rot_lat, :scanin]
  port [:rot_lat, :scanout] => :rot_lat_scanout
  port :ex2_rotate => [:rot_lat, :d]
  port [:rot_lat, :qb] => :ex3_rotate_b_q

  instance :res_lat, TriInvNlats292
  port :vdd => [:res_lat, :vd]
  port :gnd => [:res_lat, :gd]
  port :clk => [:res_lat, :clk]
  port :rst => [:res_lat, :rst]
  port :rot_d1clk_int => [:res_lat, :d1clk]
  port :rot_d2clk_int => [:res_lat, :d2clk]
  port :res_lat_scanin => [:res_lat, :scanin]
  port [:res_lat, :scanout] => :res_lat_scanout
  port :ex2_result => [:res_lat, :d]
  port [:res_lat, :qb] => :ex3_result_b_q

  instance :msk_lat, TriInvNlats291
  port :vdd => [:msk_lat, :vd]
  port :gnd => [:msk_lat, :gd]
  port :clk => [:msk_lat, :clk]
  port :rst => [:msk_lat, :rst]
  port :rot_d1clk_int => [:msk_lat, :d1clk]
  port :rot_d2clk_int => [:msk_lat, :d2clk]
  port :msk_lat_scanin => [:msk_lat, :scanin]
  port [:msk_lat, :scanout] => :msk_lat_scanout
  port :ex2_mask => [:msk_lat, :d]
  port [:msk_lat, :qb] => :ex3_mask_b_q

  instance :ex3_sra_se_latch, TriRlmregP29
  port :vdd => [:ex3_sra_se_latch, :vd]
  port :gnd => [:ex3_sra_se_latch, :gd]
  port :clk => [:ex3_sra_se_latch, :clk]
  port :rst => [:ex3_sra_se_latch, :rst]
  port :ex2_act_q => [:ex3_sra_se_latch, :act]
  port :func_sl_force => [:ex3_sra_se_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_sra_se_latch, :thold_b]
  port :d_mode_dc => [:ex3_sra_se_latch, :d_mode]
  port :sg_0 => [:ex3_sra_se_latch, :sg]
  port :delay_lclkr_dc => [:ex3_sra_se_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sra_se_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sra_se_latch, :mpw2_b]
  port :ex3_sra_se_latch_scin => [:ex3_sra_se_latch, :scin]
  port :ex2_sra_se => [:ex3_sra_se_latch, :din]
  port [:ex3_sra_se_latch, :scout] => :ex3_sra_se_latch_scout
  port [:ex3_sra_se_latch, :dout] => :ex3_sra_se_q

  instance :dummy_latch, TriRlmregP29
  port :vdd => [:dummy_latch, :vd]
  port :gnd => [:dummy_latch, :gd]
  port :clk => [:dummy_latch, :clk]
  port :rst => [:dummy_latch, :rst]
  port :dummy_latch_act => [:dummy_latch, :act]
  port :func_sl_force => [:dummy_latch, :force_t]
  port :func_sl_thold_0_b => [:dummy_latch, :thold_b]
  port :d_mode_dc => [:dummy_latch, :d_mode]
  port :sg_0 => [:dummy_latch, :sg]
  port :delay_lclkr_dc => [:dummy_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dummy_latch, :mpw1_b]
  port :mpw2_dc_b => [:dummy_latch, :mpw2_b]
  port :dummy_latch_scin => [:dummy_latch, :scin]
  port :dummy_q => [:dummy_latch, :din]
  port [:dummy_latch, :scout] => :dummy_latch_scout
  port [:dummy_latch, :dout] => :dummy_q

  behavior do
    ex2_ins_rs0 <= (~ex2_rs0_b)
    ex2_ins_rs1 <= (~ex2_rs1_b)
    ex2_rot_rs0 <= (~ex2_rs0_b)
    ex2_rot_rs1 <= (~ex2_rs1_b[6..0])
    ex1_sh_right_vec <= ex1_sh_right.replicate(3)
    ex1_sh_word_vec <= ex1_sh_word.replicate(2)
    ex1_use_sh_amt_hi <= (~ex1_use_rb_amt_hi)
    ex1_use_sh_amt_lo <= (~ex1_use_rb_amt_lo)
    ex2_use_sh_amt <= cat(ex2_use_sh_amt_hi_q, ex2_use_sh_amt_lo_q.replicate(5))
    ex2_use_rb_amt <= cat(ex2_use_rb_amt_hi_q, ex2_use_rb_amt_lo_q.replicate(5))
    ex2_use_me_rb <= cat(ex2_use_me_rb_hi_q, ex2_use_me_rb_lo_q.replicate(5))
    ex2_use_mb_rb <= cat(ex2_use_mb_rb_hi_q, ex2_use_mb_rb_lo_q.replicate(5))
    ex2_use_me_ins <= cat(ex2_use_me_ins_hi_q, ex2_use_me_ins_lo_q.replicate(5))
    ex2_use_mb_ins <= cat(ex2_use_mb_ins_hi_q, ex2_use_mb_ins_lo_q.replicate(5))
    ex2_zm <= ((ex2_zm_ins_q | (ex2_chk_shov_wd_q & ex2_rot_rs1[5])) | (ex2_chk_shov_dw_q & ex2_rot_rs1[6]))
    ex2_sh_amt0_b <= (~(ex2_rot_rs1[5..0] & ex2_use_rb_amt))
    ex2_sh_amt1_b <= (~(ex2_sh_amt_q & ex2_use_sh_amt))
    ex2_sh_amt <= (~(ex2_sh_amt0_b & ex2_sh_amt1_b))
    ex2_mb0_b <= (~(ex2_rot_rs1[5..0] & ex2_use_mb_rb))
    ex2_mb1_b <= (~(ex2_mb_ins_q & ex2_use_mb_ins))
    ex2_mb <= (~(ex2_mb0_b & ex2_mb1_b))
    ex2_me0 <= (~(ex2_rot_rs1[5..0] & ex2_use_me_rb))
    ex2_me1 <= (~(ex2_me_ins_b_q & ex2_use_me_ins))
    ex2_me_b <= (~(ex2_me0 & ex2_me1))
    ex2_log_fcn_d <= ex1_log_fcn
    ex2_log_fcn <= (ex2_log_fcn_q | ex2_isel_fcn)
    ex2_mask_b <= (~ex2_mask)
    ex2_sel_add <= (~ex2_sel_rot_log_q)
    ex2_msk_rot_b <= (~(ex2_mask & ex2_sel_rot_log_q.replicate(64)))
    ex2_msk_ins_b <= (~(ex2_mask_b & ex2_sel_rot_log_q.replicate(64)))
    ex2_msk_rot <= (~ex2_msk_rot_b)
    ex2_msk_ins <= (~ex2_msk_ins_b)
    ex2_result_0_b <= (~(ex2_rotate & ex2_msk_rot))
    ex2_result_1_b <= (~(ex2_insert & ex2_msk_ins))
    ex2_result_2_b <= (~(ex2_alu_rt & ex2_sel_add.replicate(64)))
    ex2_result <= (~((ex2_result_0_b & ex2_result_1_b) & ex2_result_2_b))
    ex3_result_q <= (~ex3_result_b_q)
    ex3_rt <= ex3_result_q
    ex3_rotate_q <= (~ex3_rotate_b_q)
    ca_root_b <= (~(ex3_rotate_q & ex3_mask_b_q))
    ex2_sra_se <= ((ex2_ins_rs0[63] & (~ex2_sh_word_q[1])) | (ex2_ins_rs0[31] & ex2_sh_word_q[1]))
    ex3_xer_ca <= (((ca_or_lo & ex3_sra_se_q) & ex3_sh_word_q) | (((ca_or_lo | ca_or_hi) & ex3_sra_se_q) & (~ex3_sh_word_q)))
    ex3_cr_eq <= cat(ca_or_hi, ca_or_lo)
    ex2_sel_rot_log <= ex2_sel_rot_log_q
    ex2_act_unqiue <= (ex2_act_q | dummy_q)
    _siv_1 = cat(
      ex2_mb_ins_latch_scout, ex2_me_ins_b_latch_scout, ex2_sh_amt_latch_scout,
      ex2_sh_right_latch_scout, ex2_sh_word_latch_scout, ex2_zm_ins_latch_scout,
      ex2_chk_shov_wd_latch_scout, ex2_chk_shov_dw_latch_scout, ex2_use_sh_amt_hi_latch_scout,
      ex2_use_sh_amt_lo_latch_scout, ex2_use_rb_amt_hi_latch_scout, ex2_use_rb_amt_lo_latch_scout,
      ex2_use_me_rb_hi_latch_scout, ex2_use_me_rb_lo_latch_scout, ex2_use_mb_rb_hi_latch_scout,
      ex2_use_mb_rb_lo_latch_scout, ex2_use_me_ins_hi_latch_scout, ex2_use_me_ins_lo_latch_scout,
      ex2_use_mb_ins_hi_latch_scout, ex2_use_mb_ins_lo_latch_scout, ex2_ins_prtyw_latch_scout,
      ex2_ins_prtyd_latch_scout, ex2_mb_gt_me_latch_scout, ex2_cmp_byte_latch_scout,
      ex2_sgnxtd_byte_latch_scout, ex2_sgnxtd_half_latch_scout, ex2_sgnxtd_wd_latch_scout,
      ex2_sra_wd_latch_scout, ex2_sra_dw_latch_scout, ex2_log_fcn_latch_scout,
      ex2_sel_rot_log_latch_scout, ex3_sh_word_latch_scout, rot_lat_scanout, res_lat_scanout,
      msk_lat_scanout, ex3_sra_se_latch_scout, dummy_latch_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= ex2_act_latch_scout
    ex2_act_latch_act <= lit(1, width: 1)
    ex2_act_latch_scin <= ex2_mb_ins_latch_scout[5]
    ex2_mb_ins_latch_scin <= cat(ex2_mb_ins_latch_scout[4..0], ex2_me_ins_b_latch_scout[5])
    ex2_me_ins_b_latch_scin <= cat(ex2_me_ins_b_latch_scout[4..0], ex2_sh_amt_latch_scout[5])
    ex2_sh_amt_latch_scin <= cat(ex2_sh_amt_latch_scout[4..0], ex2_sh_right_latch_scout[2])
    ex2_sh_right_latch_scin <= cat(ex2_sh_right_latch_scout[1..0], ex2_sh_word_latch_scout[1])
    ex2_sh_word_latch_scin <= cat(ex2_sh_word_latch_scout[0], ex2_zm_ins_latch_scout)
    ex2_zm_ins_latch_scin <= ex2_chk_shov_wd_latch_scout
    ex2_chk_shov_wd_latch_scin <= ex2_chk_shov_dw_latch_scout
    ex2_chk_shov_dw_latch_scin <= ex2_use_sh_amt_hi_latch_scout
    ex2_use_sh_amt_hi_latch_scin <= ex2_use_sh_amt_lo_latch_scout
    ex2_use_sh_amt_lo_latch_scin <= ex2_use_rb_amt_hi_latch_scout
    ex2_use_rb_amt_hi_latch_scin <= ex2_use_rb_amt_lo_latch_scout
    ex2_use_rb_amt_lo_latch_scin <= ex2_use_me_rb_hi_latch_scout
    ex2_use_me_rb_hi_latch_scin <= ex2_use_me_rb_lo_latch_scout
    ex2_use_me_rb_lo_latch_scin <= ex2_use_mb_rb_hi_latch_scout
    ex2_use_mb_rb_hi_latch_scin <= ex2_use_mb_rb_lo_latch_scout
    ex2_use_mb_rb_lo_latch_scin <= ex2_use_me_ins_hi_latch_scout
    ex2_use_me_ins_hi_latch_scin <= ex2_use_me_ins_lo_latch_scout
    ex2_use_me_ins_lo_latch_scin <= ex2_use_mb_ins_hi_latch_scout
    ex2_use_mb_ins_hi_latch_scin <= ex2_use_mb_ins_lo_latch_scout
    ex2_use_mb_ins_lo_latch_scin <= ex2_ins_prtyw_latch_scout
    ex2_ins_prtyw_latch_scin <= ex2_ins_prtyd_latch_scout
    ex2_ins_prtyd_latch_scin <= ex2_mb_gt_me_latch_scout
    ex2_mb_gt_me_latch_scin <= ex2_cmp_byte_latch_scout
    ex2_cmp_byte_latch_scin <= ex2_sgnxtd_byte_latch_scout
    ex2_sgnxtd_byte_latch_scin <= ex2_sgnxtd_half_latch_scout
    ex2_sgnxtd_half_latch_scin <= ex2_sgnxtd_wd_latch_scout
    ex2_sgnxtd_wd_latch_scin <= ex2_sra_wd_latch_scout
    ex2_sra_wd_latch_scin <= ex2_sra_dw_latch_scout
    ex2_sra_dw_latch_scin <= ex2_log_fcn_latch_scout[3]
    ex2_log_fcn_latch_scin <= cat(ex2_log_fcn_latch_scout[2..0], ex2_sel_rot_log_latch_scout)
    ex2_sel_rot_log_latch_scin <= ex3_sh_word_latch_scout
    ex3_sh_word_latch_scin <= rot_lat_scanout[63]
    ex3_sh_word_latch_din <= ex2_sh_word_q[0]
    rot_lat_scanin <= cat(rot_lat_scanout[62..0], res_lat_scanout[63])
    res_lat_scanin <= cat(res_lat_scanout[62..0], msk_lat_scanout[63])
    msk_lat_scanin <= cat(msk_lat_scanout[62..0], ex3_sra_se_latch_scout)
    ex3_sra_se_latch_scin <= dummy_latch_scout
    dummy_latch_act <= lit(0, width: 1)
    dummy_latch_scin <= scan_in
    sov <= cat(
      ex2_act_latch_scout, ex2_mb_ins_latch_scout, ex2_me_ins_b_latch_scout, ex2_sh_amt_latch_scout,
      ex2_sh_right_latch_scout, ex2_sh_word_latch_scout, ex2_zm_ins_latch_scout,
      ex2_chk_shov_wd_latch_scout, ex2_chk_shov_dw_latch_scout, ex2_use_sh_amt_hi_latch_scout,
      ex2_use_sh_amt_lo_latch_scout, ex2_use_rb_amt_hi_latch_scout, ex2_use_rb_amt_lo_latch_scout,
      ex2_use_me_rb_hi_latch_scout, ex2_use_me_rb_lo_latch_scout, ex2_use_mb_rb_hi_latch_scout,
      ex2_use_mb_rb_lo_latch_scout, ex2_use_me_ins_hi_latch_scout, ex2_use_me_ins_lo_latch_scout,
      ex2_use_mb_ins_hi_latch_scout, ex2_use_mb_ins_lo_latch_scout, ex2_ins_prtyw_latch_scout,
      ex2_ins_prtyd_latch_scout, ex2_mb_gt_me_latch_scout, ex2_cmp_byte_latch_scout,
      ex2_sgnxtd_byte_latch_scout, ex2_sgnxtd_half_latch_scout, ex2_sgnxtd_wd_latch_scout,
      ex2_sra_wd_latch_scout, ex2_sra_dw_latch_scout, ex2_log_fcn_latch_scout,
      ex2_sel_rot_log_latch_scout, ex3_sh_word_latch_scout, rot_lat_scanout, res_lat_scanout,
      msk_lat_scanout, ex3_sra_se_latch_scout, dummy_latch_scout
    )
  end
end
