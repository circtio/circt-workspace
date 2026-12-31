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

# dev/verilog/work/fu_nrm.v:34 (fixed configuration)
class FuNrm < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_nrm"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr, width: 2
  input :mpw1_b, width: 2
  input :mpw2_b, width: 2
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_nrm_si
  output :f_nrm_so
  input :ex4_act_b
  input :f_lza_ex5_lza_amt_cp1, width: 8
  input :f_lza_ex5_lza_dcd64_cp1, width: 3
  input :f_lza_ex5_lza_dcd64_cp2, width: 2
  input :f_lza_ex5_lza_dcd64_cp3
  input :f_lza_ex5_sh_rgt_en
  input :f_add_ex5_res, width: 163
  input :f_add_ex5_sticky
  input :f_pic_ex5_byp_prod_nz
  output :f_nrm_ex6_res, width: 53
  output :f_nrm_ex6_int_sign
  output :f_nrm_ex6_int_lsbs, width: 12
  output :f_nrm_ex6_nrm_sticky_dp
  output :f_nrm_ex6_nrm_guard_dp
  output :f_nrm_ex6_nrm_lsb_dp
  output :f_nrm_ex6_nrm_sticky_sp
  output :f_nrm_ex6_nrm_guard_sp
  output :f_nrm_ex6_nrm_lsb_sp
  output :f_nrm_ex6_exact_zero
  output :f_nrm_ex5_extra_shift
  output :f_nrm_ex6_fpscr_wr_dat_dfp, width: 4
  output :f_nrm_ex6_fpscr_wr_dat, width: 32

  wire :sg_0
  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :ex4_act
  wire :ex5_act
  wire :act_spare_unused, width: 3
  wire :act_so, width: 4
  wire :act_si, width: 4
  wire :ex6_res_so, width: 53
  wire :ex6_res_si, width: 53
  wire :ex6_nrm_lg_so, width: 4
  wire :ex6_nrm_lg_si, width: 4
  wire :ex6_nrm_x_so, width: 3
  wire :ex6_nrm_x_si, width: 3
  wire :ex6_nrm_pass_so, width: 13
  wire :ex6_nrm_pass_si, width: 13
  wire :ex6_fmv_so, width: 36
  wire :ex6_fmv_si, width: 36
  wire :ex5_sh2, width: 47
  wire :ex5_sh4_25
  wire :ex5_sh4_54
  wire :ex5_nrm_res, width: 54
  wire :ex5_sh5_x_b, width: 54
  wire :ex5_sh5_y_b, width: 54
  wire :ex5_lt064_x
  wire :ex5_lt128_x
  wire :ex5_lt016_x
  wire :ex5_lt032_x
  wire :ex5_lt048_x
  wire :ex5_lt016
  wire :ex5_lt032
  wire :ex5_lt048
  wire :ex5_lt064
  wire :ex5_lt080
  wire :ex5_lt096
  wire :ex5_lt112
  wire :ex5_lt128
  wire :ex5_lt04_x
  wire :ex5_lt08_x
  wire :ex5_lt12_x
  wire :ex5_lt01_x
  wire :ex5_lt02_x
  wire :ex5_lt03_x
  wire :ex5_sticky_sp
  wire :ex5_sticky_dp
  wire :ex5_sticky16_dp
  wire :ex5_sticky16_sp
  wire :ex5_or_grp16, width: 11
  wire :ex5_lt, width: 15
  wire :ex5_exact_zero
  wire :ex5_exact_zero_b
  wire :ex6_res, width: 53
  wire :ex6_nrm_sticky_dp
  wire :ex6_nrm_guard_dp
  wire :ex6_nrm_lsb_dp
  wire :ex6_nrm_sticky_sp
  wire :ex6_nrm_guard_sp
  wire :ex6_nrm_lsb_sp
  wire :ex6_exact_zero
  wire :ex6_int_sign
  wire :ex6_int_lsbs, width: 12
  wire :ex6_fpscr_wr_dat, width: 32
  wire :ex6_fpscr_wr_dat_dfp, width: 4
  wire :ex5_rgt_4more
  wire :ex5_rgt_3more
  wire :ex5_rgt_2more
  wire :ex5_shift_extra_cp2
  wire :unused
  wire :ex5_sticky_dp_x2_b
  wire :ex5_sticky_dp_x1_b
  wire :ex5_sticky_dp_x1
  wire :ex5_sticky_sp_x2_b
  wire :ex5_sticky_sp_x1_b
  wire :ex5_sticky_sp_x1
  wire :ex6_d1clk
  wire :ex6_d2clk
  wire :ex6_lclk
  wire :ex5_sticky_stuff
  wire :ex6_lcb_delay_lclkr
  wire :ex6_lcb_mpw1_b
  wire :ex6_lcb_mpw2_b
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_mpw2_b
  wire :act_lat_din, width: 4
  wire :act_lat_scout, width: 4
  wire :act_lat_dout, width: 4
  wire :sh_f_lza_ex5_lza_amt_cp1, width: 6
  wire :sh_ex5_sh2_o, width: 47
  wire :sh_ex5_sh5_x_b, width: 54
  wire :sh_ex5_sh5_y_b, width: 54
  wire :or16_ex5_or_grp16, width: 11
  wire :ex6_res_lat_a1, width: 53
  wire :ex6_res_lat_a2, width: 53
  wire :ex6_res_lat_qb, width: 53
  wire :ex6_nrm_lg_lat_a1, width: 4
  wire :ex6_nrm_lg_lat_a2, width: 4
  wire :ex6_nrm_lg_lat_qb, width: 4
  wire :ex6_nrm_x_lat_a1, width: 3
  wire :ex6_nrm_x_lat_a2, width: 3
  wire :ex6_nrm_x_lat_qb, width: 3
  wire :ex6_nrm_pass_lat_d_mode
  wire :ex6_nrm_pass_lat_delay_lclkr
  wire :ex6_nrm_pass_lat_mpw1_b
  wire :ex6_nrm_pass_lat_mpw2_b
  wire :ex6_nrm_pass_lat_din, width: 13
  wire :ex6_nrm_pass_lat_dout, width: 13
  wire :ex6_fmv_lat_d_mode
  wire :ex6_fmv_lat_delay_lclkr
  wire :ex6_fmv_lat_mpw1_b
  wire :ex6_fmv_lat_mpw2_b
  wire :ex6_fmv_lat_din, width: 36
  wire :ex6_fmv_lat_dout, width: 36
  wire :ex5_lt_0_0
  wire :ex5_lt_1_1
  wire :ex5_lt_2_2
  wire :ex5_lt_4_4
  wire :ex5_lt_5_5
  wire :ex5_lt_6_6
  wire :ex5_lt_8_8
  wire :ex5_lt_9_9
  wire :ex5_lt_10_10
  wire :ex5_lt_12_12
  wire :ex5_lt_13_13
  wire :ex5_lt_14_14
  wire :act_spare_unused_0_0
  wire :act_spare_unused_1_1
  wire :act_spare_unused_2_2

  instance :thold_reg_0, TriPlat28
  port :vdd => [:thold_reg_0, :vd]
  port :gnd => [:thold_reg_0, :gd]
  port :clk => [:thold_reg_0, :clk]
  port :rst => [:thold_reg_0, :rst]
  port :flush => [:thold_reg_0, :flush]
  port :thold_1 => [:thold_reg_0, :din]
  port [:thold_reg_0, :q] => :thold_0

  instance :sg_reg_0, TriPlat28
  port :vdd => [:sg_reg_0, :vd]
  port :gnd => [:sg_reg_0, :gd]
  port :clk => [:sg_reg_0, :clk]
  port :rst => [:sg_reg_0, :rst]
  port :flush => [:sg_reg_0, :flush]
  port :sg_1 => [:sg_reg_0, :din]
  port [:sg_reg_0, :q] => :sg_0

  instance :lcbor_0, TriLcbor
  port :clkoff_b => [:lcbor_0, :clkoff_b]
  port :thold_0 => [:lcbor_0, :thold]
  port :sg_0 => [:lcbor_0, :sg]
  port :act_dis => [:lcbor_0, :act_dis]
  port [:lcbor_0, :force_t] => :force_t
  port [:lcbor_0, :thold_b] => :thold_0_b

  instance :ex6_lcb, TriLcbnd
  port :vdd => [:ex6_lcb, :vd]
  port :gnd => [:ex6_lcb, :gd]
  port :ex5_act => [:ex6_lcb, :act]
  port :ex6_lcb_delay_lclkr => [:ex6_lcb, :delay_lclkr]
  port :ex6_lcb_mpw1_b => [:ex6_lcb, :mpw1_b]
  port :ex6_lcb_mpw2_b => [:ex6_lcb, :mpw2_b]
  port :clk => [:ex6_lcb, :clk]
  port :rst => [:ex6_lcb, :rst]
  port :force_t => [:ex6_lcb, :force_t]
  port :sg_0 => [:ex6_lcb, :sg]
  port :thold_0_b => [:ex6_lcb, :thold_b]
  port [:ex6_lcb, :d1clk] => :ex6_d1clk
  port [:ex6_lcb, :d2clk] => :ex6_d2clk
  port [:ex6_lcb, :lclk] => :ex6_lclk

  instance :act_lat, TriRlmregP125
  port :vdd => [:act_lat, :vd]
  port :gnd => [:act_lat, :gd]
  port :clk => [:act_lat, :clk]
  port :rst => [:act_lat, :rst]
  port :fpu_enable => [:act_lat, :act]
  port :force_t => [:act_lat, :force_t]
  port :thold_0_b => [:act_lat, :thold_b]
  port :act_lat_d_mode => [:act_lat, :d_mode]
  port :sg_0 => [:act_lat, :sg]
  port :act_lat_delay_lclkr => [:act_lat, :delay_lclkr]
  port :act_lat_mpw1_b => [:act_lat, :mpw1_b]
  port :act_lat_mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_lat_scout
  port [:act_lat, :dout] => :act_lat_dout

  instance :sh, FuNrmSh
  port :f_lza_ex5_sh_rgt_en => [:sh, :f_lza_ex5_sh_rgt_en]
  port :sh_f_lza_ex5_lza_amt_cp1 => [:sh, :f_lza_ex5_lza_amt_cp1]
  port :f_lza_ex5_lza_dcd64_cp1 => [:sh, :f_lza_ex5_lza_dcd64_cp1]
  port :f_lza_ex5_lza_dcd64_cp2 => [:sh, :f_lza_ex5_lza_dcd64_cp2]
  port :f_lza_ex5_lza_dcd64_cp3 => [:sh, :f_lza_ex5_lza_dcd64_cp3]
  port :f_add_ex5_res => [:sh, :f_add_ex5_res]
  port [:sh, :ex5_sh2_o] => :sh_ex5_sh2_o
  port [:sh, :ex5_sh4_25] => :ex5_sh4_25
  port [:sh, :ex5_sh4_54] => :ex5_sh4_54
  port [:sh, :ex5_shift_extra_cp1] => :f_nrm_ex5_extra_shift
  port [:sh, :ex5_shift_extra_cp2] => :ex5_shift_extra_cp2
  port [:sh, :ex5_sh5_x_b] => :sh_ex5_sh5_x_b
  port [:sh, :ex5_sh5_y_b] => :sh_ex5_sh5_y_b

  instance :or16, FuNrmOr16
  port :f_add_ex5_res => [:or16, :f_add_ex5_res]
  port [:or16, :ex5_or_grp16] => :or16_ex5_or_grp16

  instance :ex6_res_lat, TriNand2Nlats415
  port :vdd => [:ex6_res_lat, :vd]
  port :gnd => [:ex6_res_lat, :gd]
  port :clk => [:ex6_res_lat, :clk]
  port :rst => [:ex6_res_lat, :rst]
  port :ex6_d1clk => [:ex6_res_lat, :d1clk]
  port :ex6_d2clk => [:ex6_res_lat, :d2clk]
  port :ex6_res_si => [:ex6_res_lat, :scanin]
  port [:ex6_res_lat, :scanout] => :ex6_res_so
  port :ex6_res_lat_a1 => [:ex6_res_lat, :a1]
  port :ex6_res_lat_a2 => [:ex6_res_lat, :a2]
  port [:ex6_res_lat, :qb] => :ex6_res_lat_qb

  instance :ex6_nrm_lg_lat, TriNand2Nlats416
  port :vdd => [:ex6_nrm_lg_lat, :vd]
  port :gnd => [:ex6_nrm_lg_lat, :gd]
  port :clk => [:ex6_nrm_lg_lat, :clk]
  port :rst => [:ex6_nrm_lg_lat, :rst]
  port :ex6_d1clk => [:ex6_nrm_lg_lat, :d1clk]
  port :ex6_d2clk => [:ex6_nrm_lg_lat, :d2clk]
  port :ex6_nrm_lg_si => [:ex6_nrm_lg_lat, :scanin]
  port [:ex6_nrm_lg_lat, :scanout] => :ex6_nrm_lg_so
  port :ex6_nrm_lg_lat_a1 => [:ex6_nrm_lg_lat, :a1]
  port :ex6_nrm_lg_lat_a2 => [:ex6_nrm_lg_lat, :a2]
  port [:ex6_nrm_lg_lat, :qb] => :ex6_nrm_lg_lat_qb

  instance :ex6_nrm_x_lat, TriNand2Nlats401
  port :vdd => [:ex6_nrm_x_lat, :vd]
  port :gnd => [:ex6_nrm_x_lat, :gd]
  port :clk => [:ex6_nrm_x_lat, :clk]
  port :rst => [:ex6_nrm_x_lat, :rst]
  port :ex6_d1clk => [:ex6_nrm_x_lat, :d1clk]
  port :ex6_d2clk => [:ex6_nrm_x_lat, :d2clk]
  port :ex6_nrm_x_si => [:ex6_nrm_x_lat, :scanin]
  port [:ex6_nrm_x_lat, :scanout] => :ex6_nrm_x_so
  port :ex6_nrm_x_lat_a1 => [:ex6_nrm_x_lat, :a1]
  port :ex6_nrm_x_lat_a2 => [:ex6_nrm_x_lat, :a2]
  port [:ex6_nrm_x_lat, :qb] => :ex6_nrm_x_lat_qb

  instance :ex6_nrm_pass_lat, TriRlmregP417
  port :vdd => [:ex6_nrm_pass_lat, :vd]
  port :gnd => [:ex6_nrm_pass_lat, :gd]
  port :clk => [:ex6_nrm_pass_lat, :clk]
  port :rst => [:ex6_nrm_pass_lat, :rst]
  port :ex5_act => [:ex6_nrm_pass_lat, :act]
  port :force_t => [:ex6_nrm_pass_lat, :force_t]
  port :thold_0_b => [:ex6_nrm_pass_lat, :thold_b]
  port :ex6_nrm_pass_lat_d_mode => [:ex6_nrm_pass_lat, :d_mode]
  port :sg_0 => [:ex6_nrm_pass_lat, :sg]
  port :ex6_nrm_pass_lat_delay_lclkr => [:ex6_nrm_pass_lat, :delay_lclkr]
  port :ex6_nrm_pass_lat_mpw1_b => [:ex6_nrm_pass_lat, :mpw1_b]
  port :ex6_nrm_pass_lat_mpw2_b => [:ex6_nrm_pass_lat, :mpw2_b]
  port :ex6_nrm_pass_si => [:ex6_nrm_pass_lat, :scin]
  port :ex6_nrm_pass_lat_din => [:ex6_nrm_pass_lat, :din]
  port [:ex6_nrm_pass_lat, :scout] => :ex6_nrm_pass_so
  port [:ex6_nrm_pass_lat, :dout] => :ex6_nrm_pass_lat_dout

  instance :ex6_fmv_lat, TriRlmregP418
  port :vdd => [:ex6_fmv_lat, :vd]
  port :gnd => [:ex6_fmv_lat, :gd]
  port :clk => [:ex6_fmv_lat, :clk]
  port :rst => [:ex6_fmv_lat, :rst]
  port :ex5_act => [:ex6_fmv_lat, :act]
  port :force_t => [:ex6_fmv_lat, :force_t]
  port :thold_0_b => [:ex6_fmv_lat, :thold_b]
  port :ex6_fmv_lat_d_mode => [:ex6_fmv_lat, :d_mode]
  port :sg_0 => [:ex6_fmv_lat, :sg]
  port :ex6_fmv_lat_delay_lclkr => [:ex6_fmv_lat, :delay_lclkr]
  port :ex6_fmv_lat_mpw1_b => [:ex6_fmv_lat, :mpw1_b]
  port :ex6_fmv_lat_mpw2_b => [:ex6_fmv_lat, :mpw2_b]
  port :ex6_fmv_si => [:ex6_fmv_lat, :scin]
  port :ex6_fmv_lat_din => [:ex6_fmv_lat, :din]
  port [:ex6_fmv_lat, :scout] => :ex6_fmv_so
  port [:ex6_fmv_lat, :dout] => :ex6_fmv_lat_dout

  behavior do
    unused <= ((((reduce_or(ex5_sh2[31..18]) | reduce_or(ex5_nrm_res)) | ex5_sticky_sp) | ex5_sticky_dp) | ex5_exact_zero)
    ex4_act <= (~ex4_act_b)
    ex5_nrm_res <= (~(ex5_sh5_x_b & ex5_sh5_y_b))
    ex5_lt064_x <= (~(f_lza_ex5_lza_amt_cp1[7] | f_lza_ex5_lza_amt_cp1[6]))
    ex5_lt128_x <= (~f_lza_ex5_lza_amt_cp1[7])
    ex5_lt016_x <= (~(f_lza_ex5_lza_amt_cp1[5] | f_lza_ex5_lza_amt_cp1[4]))
    ex5_lt032_x <= (~f_lza_ex5_lza_amt_cp1[5])
    ex5_lt048_x <= (~(f_lza_ex5_lza_amt_cp1[5] & f_lza_ex5_lza_amt_cp1[4]))
    ex5_lt016 <= (ex5_lt064_x & ex5_lt016_x)
    ex5_lt032 <= (ex5_lt064_x & ex5_lt032_x)
    ex5_lt048 <= (ex5_lt064_x & ex5_lt048_x)
    ex5_lt064 <= ex5_lt064_x
    ex5_lt080 <= (ex5_lt064_x | (ex5_lt128_x & ex5_lt016_x))
    ex5_lt096 <= (ex5_lt064_x | (ex5_lt128_x & ex5_lt032_x))
    ex5_lt112 <= (ex5_lt064_x | (ex5_lt128_x & ex5_lt048_x))
    ex5_lt128 <= ex5_lt128_x
    ex5_rgt_2more <= (f_lza_ex5_sh_rgt_en & ((~f_lza_ex5_lza_amt_cp1[5]) | (~f_lza_ex5_lza_amt_cp1[4])))
    ex5_rgt_3more <= (f_lza_ex5_sh_rgt_en & (~f_lza_ex5_lza_amt_cp1[5]))
    ex5_rgt_4more <= (f_lza_ex5_sh_rgt_en & ((~f_lza_ex5_lza_amt_cp1[5]) & (~f_lza_ex5_lza_amt_cp1[4])))
    ex5_sticky_stuff <= (f_pic_ex5_byp_prod_nz | f_add_ex5_sticky)
    _ex5_sticky16_dp_1 = (((ex5_or_grp16[9] & ex5_rgt_4more) | (ex5_or_grp16[8] & ex5_rgt_3more)) | (ex5_or_grp16[7] & ex5_rgt_2more))
    _ex5_sticky16_dp_2 = ((_ex5_sticky16_dp_1 | (ex5_or_grp16[6] & f_lza_ex5_sh_rgt_en)) | (ex5_or_grp16[5] & (ex5_lt016 | f_lza_ex5_sh_rgt_en)))
    _ex5_sticky16_dp_3 = ((_ex5_sticky16_dp_2 | (ex5_or_grp16[4] & (ex5_lt032 | f_lza_ex5_sh_rgt_en))) | (ex5_or_grp16[3] & (ex5_lt048 | f_lza_ex5_sh_rgt_en)))
    _ex5_sticky16_dp_4 = ((_ex5_sticky16_dp_3 | (ex5_or_grp16[2] & (ex5_lt064 | f_lza_ex5_sh_rgt_en))) | (ex5_or_grp16[1] & (ex5_lt080 | f_lza_ex5_sh_rgt_en)))
    _ex5_sticky16_dp_5 = (((_ex5_sticky16_dp_4 | (ex5_or_grp16[0] & (ex5_lt096 | f_lza_ex5_sh_rgt_en))) | ex5_sh2[2]) | ex5_sh2[1])
    ex5_sticky16_dp <= ((_ex5_sticky16_dp_5 | ex5_sh2[0]) | ex5_sticky_stuff)
    _ex5_sticky16_sp_6 = (((ex5_or_grp16[10] & ex5_rgt_3more) | (ex5_or_grp16[9] & ex5_rgt_2more)) | (ex5_or_grp16[8] & f_lza_ex5_sh_rgt_en))
    _ex5_sticky16_sp_7 = ((_ex5_sticky16_sp_6 | (ex5_or_grp16[7] & (ex5_lt016 | f_lza_ex5_sh_rgt_en))) | (ex5_or_grp16[6] & (ex5_lt032 | f_lza_ex5_sh_rgt_en)))
    _ex5_sticky16_sp_8 = ((_ex5_sticky16_sp_7 | (ex5_or_grp16[5] & (ex5_lt048 | f_lza_ex5_sh_rgt_en))) | (ex5_or_grp16[4] & (ex5_lt064 | f_lza_ex5_sh_rgt_en)))
    _ex5_sticky16_sp_9 = ((_ex5_sticky16_sp_8 | (ex5_or_grp16[3] & (ex5_lt080 | f_lza_ex5_sh_rgt_en))) | (ex5_or_grp16[2] & (ex5_lt096 | f_lza_ex5_sh_rgt_en)))
    _ex5_sticky16_sp_10 = ((_ex5_sticky16_sp_9 | (ex5_or_grp16[1] & (ex5_lt112 | f_lza_ex5_sh_rgt_en))) | (ex5_or_grp16[0] & (ex5_lt128 | f_lza_ex5_sh_rgt_en)))
    ex5_sticky16_sp <= (_ex5_sticky16_sp_10 | ex5_sticky_stuff)
    _ex5_exact_zero_b_11 = ((((ex5_or_grp16[10] | ex5_or_grp16[9]) | ex5_or_grp16[8]) | ex5_or_grp16[7]) | ex5_or_grp16[6])
    _ex5_exact_zero_b_12 = ((((_ex5_exact_zero_b_11 | ex5_or_grp16[5]) | ex5_or_grp16[4]) | ex5_or_grp16[3]) | ex5_or_grp16[2])
    ex5_exact_zero_b <= (((_ex5_exact_zero_b_12 | ex5_or_grp16[1]) | ex5_or_grp16[0]) | ex5_sticky_stuff)
    ex5_exact_zero <= (~ex5_exact_zero_b)
    ex5_lt04_x <= (~(f_lza_ex5_lza_amt_cp1[3] | f_lza_ex5_lza_amt_cp1[2]))
    ex5_lt08_x <= (~f_lza_ex5_lza_amt_cp1[3])
    ex5_lt12_x <= (~(f_lza_ex5_lza_amt_cp1[3] & f_lza_ex5_lza_amt_cp1[2]))
    ex5_lt01_x <= (~(f_lza_ex5_lza_amt_cp1[1] | f_lza_ex5_lza_amt_cp1[0]))
    ex5_lt02_x <= (~f_lza_ex5_lza_amt_cp1[1])
    ex5_lt03_x <= (~(f_lza_ex5_lza_amt_cp1[1] & f_lza_ex5_lza_amt_cp1[0]))
    _ex5_sticky_sp_x1_13 = ((((ex5_lt_0_0 & ex5_sh2[32]) | (ex5_lt_1_1 & ex5_sh2[33])) | (ex5_lt_2_2 & ex5_sh2[34])) | (ex5_lt12_x & ex5_sh2[35]))
    _ex5_sticky_sp_x1_14 = (((_ex5_sticky_sp_x1_13 | (ex5_lt_4_4 & ex5_sh2[36])) | (ex5_lt_5_5 & ex5_sh2[37])) | (ex5_lt_6_6 & ex5_sh2[38]))
    _ex5_sticky_sp_x1_15 = (((_ex5_sticky_sp_x1_14 | (ex5_lt08_x & ex5_sh2[39])) | (ex5_lt_8_8 & ex5_sh2[40])) | (ex5_lt_9_9 & ex5_sh2[41]))
    _ex5_sticky_sp_x1_16 = (((_ex5_sticky_sp_x1_15 | (ex5_lt_10_10 & ex5_sh2[42])) | (ex5_lt04_x & ex5_sh2[43])) | (ex5_lt_12_12 & ex5_sh2[44]))
    ex5_sticky_sp_x1 <= (((_ex5_sticky_sp_x1_16 | (ex5_lt_13_13 & ex5_sh2[45])) | (ex5_lt_14_14 & ex5_sh2[46])) | ex5_sticky16_sp)
    ex5_sticky_sp_x2_b <= (~((~ex5_shift_extra_cp2) & ex5_sh4_25))
    ex5_sticky_sp_x1_b <= (~ex5_sticky_sp_x1)
    ex5_sticky_sp <= (~(ex5_sticky_sp_x1_b & ex5_sticky_sp_x2_b))
    _ex5_sticky_dp_x1_17 = ((((ex5_lt_0_0 & ex5_sh2[3]) | (ex5_lt_1_1 & ex5_sh2[4])) | (ex5_lt_2_2 & ex5_sh2[5])) | (ex5_lt12_x & ex5_sh2[6]))
    _ex5_sticky_dp_x1_18 = (((_ex5_sticky_dp_x1_17 | (ex5_lt_4_4 & ex5_sh2[7])) | (ex5_lt_5_5 & ex5_sh2[8])) | (ex5_lt_6_6 & ex5_sh2[9]))
    _ex5_sticky_dp_x1_19 = (((_ex5_sticky_dp_x1_18 | (ex5_lt08_x & ex5_sh2[10])) | (ex5_lt_8_8 & ex5_sh2[11])) | (ex5_lt_9_9 & ex5_sh2[12]))
    _ex5_sticky_dp_x1_20 = (((_ex5_sticky_dp_x1_19 | (ex5_lt_10_10 & ex5_sh2[13])) | (ex5_lt04_x & ex5_sh2[14])) | (ex5_lt_12_12 & ex5_sh2[15]))
    ex5_sticky_dp_x1 <= (((_ex5_sticky_dp_x1_20 | (ex5_lt_13_13 & ex5_sh2[16])) | (ex5_lt_14_14 & ex5_sh2[17])) | ex5_sticky16_dp)
    ex5_sticky_dp_x2_b <= (~((~ex5_shift_extra_cp2) & ex5_sh4_54))
    ex5_sticky_dp_x1_b <= (~ex5_sticky_dp_x1)
    ex5_sticky_dp <= (~(ex5_sticky_dp_x1_b & ex5_sticky_dp_x2_b))
    f_nrm_ex6_res <= ex6_res
    f_nrm_ex6_nrm_lsb_sp <= ex6_nrm_lsb_sp
    f_nrm_ex6_nrm_guard_sp <= ex6_nrm_guard_sp
    f_nrm_ex6_nrm_sticky_sp <= ex6_nrm_sticky_sp
    f_nrm_ex6_nrm_lsb_dp <= ex6_nrm_lsb_dp
    f_nrm_ex6_nrm_guard_dp <= ex6_nrm_guard_dp
    f_nrm_ex6_nrm_sticky_dp <= ex6_nrm_sticky_dp
    f_nrm_ex6_exact_zero <= ex6_exact_zero
    f_nrm_ex6_int_lsbs <= ex6_int_lsbs
    f_nrm_ex6_fpscr_wr_dat <= ex6_fpscr_wr_dat
    f_nrm_ex6_fpscr_wr_dat_dfp <= ex6_fpscr_wr_dat_dfp
    f_nrm_ex6_int_sign <= ex6_int_sign
    act_si <= cat(act_so[2..0], f_nrm_si)
    ex6_res_si <= cat(ex6_res_so[51..0], act_so[3])
    ex6_nrm_lg_si <= cat(ex6_nrm_lg_so[2..0], ex6_res_so[52])
    ex6_nrm_x_si <= cat(ex6_nrm_x_so[1..0], ex6_nrm_lg_so[3])
    ex6_nrm_pass_si <= cat(ex6_nrm_pass_so[11..0], ex6_nrm_x_so[2])
    ex6_fmv_si <= cat(ex6_fmv_so[34..0], ex6_nrm_pass_so[12])
    f_nrm_so <= ex6_fmv_so[35]
    ex6_lcb_delay_lclkr <= delay_lclkr[0]
    ex6_lcb_mpw1_b <= mpw1_b[0]
    ex6_lcb_mpw2_b <= mpw2_b[0]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_mpw2_b <= mpw2_b[1]
    act_lat_din <= cat(act_spare_unused_2_2, act_spare_unused_1_1, ex4_act, act_spare_unused_0_0)
    act_so <= act_lat_scout
    ex5_act <= act_lat_dout[1]
    sh_f_lza_ex5_lza_amt_cp1 <= f_lza_ex5_lza_amt_cp1[5..0]
    ex5_sh2 <= sh_ex5_sh2_o
    ex5_sh5_x_b <= sh_ex5_sh5_x_b
    ex5_sh5_y_b <= sh_ex5_sh5_y_b
    ex5_or_grp16 <= or16_ex5_or_grp16
    ex6_res_lat_a1 <= ex5_sh5_x_b[53..1]
    ex6_res_lat_a2 <= ex5_sh5_y_b[53..1]
    ex6_res <= ex6_res_lat_qb
    ex6_nrm_lg_lat_a1 <= cat(ex5_sh5_x_b[30], ex5_sh5_x_b[29], ex5_sh5_x_b[1], ex5_sh5_x_b[0])
    ex6_nrm_lg_lat_a2 <= cat(ex5_sh5_y_b[30], ex5_sh5_y_b[29], ex5_sh5_y_b[1], ex5_sh5_y_b[0])
    ex6_nrm_guard_dp <= ex6_nrm_lg_lat_qb[0]
    ex6_nrm_lsb_dp <= ex6_nrm_lg_lat_qb[1]
    ex6_nrm_guard_sp <= ex6_nrm_lg_lat_qb[2]
    ex6_nrm_lsb_sp <= ex6_nrm_lg_lat_qb[3]
    ex6_nrm_x_lat_a1 <= cat(ex5_sticky_sp_x2_b, ex5_sticky_dp_x2_b, ex5_exact_zero_b)
    ex6_nrm_x_lat_a2 <= cat(ex5_sticky_sp_x1_b, ex5_sticky_dp_x1_b, lit(1, width: 1))
    ex6_exact_zero <= ex6_nrm_x_lat_qb[0]
    ex6_nrm_sticky_dp <= ex6_nrm_x_lat_qb[1]
    ex6_nrm_sticky_sp <= ex6_nrm_x_lat_qb[2]
    ex6_nrm_pass_lat_d_mode <= lit(1, width: 1)
    ex6_nrm_pass_lat_delay_lclkr <= delay_lclkr[0]
    ex6_nrm_pass_lat_mpw1_b <= mpw1_b[0]
    ex6_nrm_pass_lat_mpw2_b <= mpw2_b[0]
    ex6_nrm_pass_lat_din <= cat(f_add_ex5_res[63], f_add_ex5_res[11..0])
    ex6_int_lsbs <= ex6_nrm_pass_lat_dout[11..0]
    ex6_int_sign <= ex6_nrm_pass_lat_dout[12]
    ex6_fmv_lat_d_mode <= lit(1, width: 1)
    ex6_fmv_lat_delay_lclkr <= delay_lclkr[0]
    ex6_fmv_lat_mpw1_b <= mpw1_b[0]
    ex6_fmv_lat_mpw2_b <= mpw2_b[0]
    ex6_fmv_lat_din <= f_add_ex5_res[145..110]
    ex6_fpscr_wr_dat <= ex6_fmv_lat_dout[31..0]
    ex6_fpscr_wr_dat_dfp <= ex6_fmv_lat_dout[35..32]
    ex5_lt_0_0 <= (ex5_lt12_x | ex5_lt03_x)
    ex5_lt_1_1 <= (ex5_lt12_x | ex5_lt02_x)
    ex5_lt_2_2 <= (ex5_lt12_x | ex5_lt01_x)
    ex5_lt_4_4 <= (ex5_lt08_x | (ex5_lt12_x & ex5_lt03_x))
    ex5_lt_5_5 <= (ex5_lt08_x | (ex5_lt12_x & ex5_lt02_x))
    ex5_lt_6_6 <= (ex5_lt08_x | (ex5_lt12_x & ex5_lt01_x))
    ex5_lt_8_8 <= (ex5_lt04_x | (ex5_lt08_x & ex5_lt03_x))
    ex5_lt_9_9 <= (ex5_lt04_x | (ex5_lt08_x & ex5_lt02_x))
    ex5_lt_10_10 <= (ex5_lt04_x | (ex5_lt08_x & ex5_lt01_x))
    ex5_lt_12_12 <= (ex5_lt04_x & ex5_lt03_x)
    ex5_lt_13_13 <= (ex5_lt04_x & ex5_lt02_x)
    ex5_lt_14_14 <= (ex5_lt04_x & ex5_lt01_x)
    ex5_lt <= cat(
      ex5_lt_14_14, ex5_lt_13_13, ex5_lt_12_12, ex5_lt04_x, ex5_lt_10_10, ex5_lt_9_9, ex5_lt_8_8,
      ex5_lt08_x, ex5_lt_6_6, ex5_lt_5_5, ex5_lt_4_4, ex5_lt12_x, ex5_lt_2_2, ex5_lt_1_1, ex5_lt_0_0
    )
    act_spare_unused_0_0 <= act_lat_dout[0]
    act_spare_unused_1_1 <= act_lat_dout[2]
    act_spare_unused_2_2 <= act_lat_dout[3]
    act_spare_unused <= cat(act_spare_unused_2_2, act_spare_unused_1_1, act_spare_unused_0_0)
  end
end
