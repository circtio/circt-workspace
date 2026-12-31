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

# dev/verilog/work/fu_tblexp.v:31 (fixed configuration)
class FuTblexp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_tblexp"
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
  input :mpw2_b
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :si
  output :so
  input :ex2_act_b
  input :f_pic_ex3_ue1
  input :f_pic_ex3_sp_b
  input :f_pic_ex3_est_recip
  input :f_pic_ex3_est_rsqrt
  input :f_eie_ex3_tbl_expo, width: 13
  input :f_fmt_ex3_lu_den_recip
  input :f_fmt_ex3_lu_den_rsqrto
  output :f_tbe_ex4_recip_ue1
  output :f_tbe_ex4_lu_sh
  output :f_tbe_ex4_match_en_sp
  output :f_tbe_ex4_match_en_dp
  output :f_tbe_ex4_recip_2046
  output :f_tbe_ex4_recip_2045
  output :f_tbe_ex4_recip_2044
  output :f_tbe_ex4_may_ov
  output :f_tbe_ex4_res_expo, width: 13

  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :sg_0
  wire :act_spare_unused, width: 4
  wire :ex3_act
  wire :act_so, width: 5
  wire :act_si, width: 5
  wire :ex4_expo_so, width: 20
  wire :ex4_expo_si, width: 20
  wire :ex3_res_expo, width: 13
  wire :ex4_res_expo, width: 13
  wire :ex4_recip_2044
  wire :ex3_recip_2044
  wire :ex3_recip_ue1
  wire :ex4_recip_2045
  wire :ex3_recip_2045
  wire :ex4_recip_ue1
  wire :ex4_recip_2046
  wire :ex3_recip_2046
  wire :ex4_force_expo_den
  wire :ex3_b_expo_adj_b, width: 13
  wire :ex3_b_expo_adj, width: 13
  wire :ex3_recip_k, width: 13
  wire :ex3_recip_p, width: 13
  wire :ex3_recip_g, width: 12
  wire :ex3_recip_t, width: 11
  wire :ex3_recip_c, width: 12
  wire :ex3_recip_expo, width: 13
  wire :ex3_rsqrt_k, width: 13
  wire :ex3_rsqrt_p, width: 13
  wire :ex3_rsqrt_g, width: 12
  wire :ex3_rsqrt_t, width: 11
  wire :ex3_rsqrt_c, width: 12
  wire :ex3_rsqrt_expo, width: 13
  wire :ex3_rsqrt_bsh_b, width: 13
  wire :ex3_recip_g2, width: 12
  wire :ex3_recip_t2, width: 10
  wire :ex3_recip_g4, width: 12
  wire :ex3_recip_t4, width: 8
  wire :ex3_recip_g8, width: 12
  wire :ex3_recip_t8, width: 4
  wire :ex3_rsqrt_g2, width: 12
  wire :ex3_rsqrt_t2, width: 10
  wire :ex3_rsqrt_g4, width: 12
  wire :ex3_rsqrt_t4, width: 8
  wire :ex3_rsqrt_g8, width: 12
  wire :ex3_rsqrt_t8, width: 4
  wire :ex2_act
  wire :ex3_lu_sh
  wire :ex4_lu_sh
  wire :ex4_res_expo_c, width: 12
  wire :ex4_res_expo_g8_b, width: 12
  wire :ex4_res_expo_g4, width: 12
  wire :ex4_res_expo_g2_b, width: 12
  wire :ex4_res_decr, width: 13
  wire :ex4_res_expo_b, width: 13
  wire :ex4_decr_expo
  wire :ex3_mid_match_ifsp
  wire :ex3_mid_match_ifdp
  wire :ex3_match_en_dp
  wire :ex3_match_en_sp
  wire :ex4_match_en_dp
  wire :ex4_match_en_sp
  wire :ex3_com_match
  wire :ex4_recip_2044_dp
  wire :ex4_recip_2045_dp
  wire :ex4_recip_2046_dp
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_din, width: 5
  wire :act_lat_dout, width: 5
  wire :ex4_expo_lat_d_mode
  wire :ex4_expo_lat_delay_lclkr
  wire :ex4_expo_lat_mpw1_b
  wire :ex4_expo_lat_din, width: 20
  wire :ex4_expo_lat_dout, width: 20
  wire :ex3_recip_g2_0_0
  wire :ex3_recip_g2_1_1
  wire :ex3_recip_g2_2_2
  wire :ex3_recip_g2_3_3
  wire :ex3_recip_g2_4_4
  wire :ex3_recip_g2_5_5
  wire :ex3_recip_g2_6_6
  wire :ex3_recip_g2_7_7
  wire :ex3_recip_g2_8_8
  wire :ex3_recip_g2_9_9
  wire :ex3_recip_g2_10_10
  wire :ex3_recip_g2_11_11
  wire :ex3_recip_t2_0_0
  wire :ex3_recip_t2_1_1
  wire :ex3_recip_t2_2_2
  wire :ex3_recip_t2_3_3
  wire :ex3_recip_t2_4_4
  wire :ex3_recip_t2_5_5
  wire :ex3_recip_t2_6_6
  wire :ex3_recip_t2_7_7
  wire :ex3_recip_t2_8_8
  wire :ex3_recip_t2_9_9
  wire :ex3_recip_g4_0_0
  wire :ex3_recip_g4_1_1
  wire :ex3_recip_g4_2_2
  wire :ex3_recip_g4_3_3
  wire :ex3_recip_g4_4_4
  wire :ex3_recip_g4_5_5
  wire :ex3_recip_g4_6_6
  wire :ex3_recip_g4_7_7
  wire :ex3_recip_g4_8_8
  wire :ex3_recip_g4_9_9
  wire :ex3_recip_g4_10_10
  wire :ex3_recip_g4_11_11
  wire :ex3_recip_t4_0_0
  wire :ex3_recip_t4_1_1
  wire :ex3_recip_t4_2_2
  wire :ex3_recip_t4_3_3
  wire :ex3_recip_t4_4_4
  wire :ex3_recip_t4_5_5
  wire :ex3_recip_t4_6_6
  wire :ex3_recip_t4_7_7
  wire :ex3_recip_g8_0_0
  wire :ex3_recip_g8_1_1
  wire :ex3_recip_g8_2_2
  wire :ex3_recip_g8_3_3
  wire :ex3_recip_g8_4_4
  wire :ex3_recip_g8_5_5
  wire :ex3_recip_g8_6_6
  wire :ex3_recip_g8_7_7
  wire :ex3_recip_g8_8_8
  wire :ex3_recip_g8_9_9
  wire :ex3_recip_g8_10_10
  wire :ex3_recip_g8_11_11
  wire :ex3_recip_t8_0_0
  wire :ex3_recip_t8_1_1
  wire :ex3_recip_t8_2_2
  wire :ex3_recip_t8_3_3
  wire :ex3_recip_c_0_0
  wire :ex3_recip_c_1_1
  wire :ex3_recip_c_2_2
  wire :ex3_recip_c_3_3
  wire :ex3_recip_c_4_4
  wire :ex3_recip_c_5_5
  wire :ex3_recip_c_6_6
  wire :ex3_recip_c_7_7
  wire :ex3_recip_c_8_8
  wire :ex3_recip_c_9_9
  wire :ex3_recip_c_10_10
  wire :ex3_recip_c_11_11
  wire :ex3_recip_expo_0_0
  wire :ex3_recip_expo_12_1, width: 12
  wire :ex3_rsqrt_g2_0_0
  wire :ex3_rsqrt_g2_1_1
  wire :ex3_rsqrt_g2_2_2
  wire :ex3_rsqrt_g2_3_3
  wire :ex3_rsqrt_g2_4_4
  wire :ex3_rsqrt_g2_5_5
  wire :ex3_rsqrt_g2_6_6
  wire :ex3_rsqrt_g2_7_7
  wire :ex3_rsqrt_g2_8_8
  wire :ex3_rsqrt_g2_9_9
  wire :ex3_rsqrt_g2_10_10
  wire :ex3_rsqrt_g2_11_11
  wire :ex3_rsqrt_t2_0_0
  wire :ex3_rsqrt_t2_1_1
  wire :ex3_rsqrt_t2_2_2
  wire :ex3_rsqrt_t2_3_3
  wire :ex3_rsqrt_t2_4_4
  wire :ex3_rsqrt_t2_5_5
  wire :ex3_rsqrt_t2_6_6
  wire :ex3_rsqrt_t2_7_7
  wire :ex3_rsqrt_t2_8_8
  wire :ex3_rsqrt_t2_9_9
  wire :ex3_rsqrt_g4_0_0
  wire :ex3_rsqrt_g4_1_1
  wire :ex3_rsqrt_g4_2_2
  wire :ex3_rsqrt_g4_3_3
  wire :ex3_rsqrt_g4_4_4
  wire :ex3_rsqrt_g4_5_5
  wire :ex3_rsqrt_g4_6_6
  wire :ex3_rsqrt_g4_7_7
  wire :ex3_rsqrt_g4_8_8
  wire :ex3_rsqrt_g4_9_9
  wire :ex3_rsqrt_g4_10_10
  wire :ex3_rsqrt_g4_11_11
  wire :ex3_rsqrt_t4_0_0
  wire :ex3_rsqrt_t4_1_1
  wire :ex3_rsqrt_t4_2_2
  wire :ex3_rsqrt_t4_3_3
  wire :ex3_rsqrt_t4_4_4
  wire :ex3_rsqrt_t4_5_5
  wire :ex3_rsqrt_t4_6_6
  wire :ex3_rsqrt_t4_7_7
  wire :ex3_rsqrt_g8_0_0
  wire :ex3_rsqrt_g8_1_1
  wire :ex3_rsqrt_g8_2_2
  wire :ex3_rsqrt_g8_3_3
  wire :ex3_rsqrt_g8_4_4
  wire :ex3_rsqrt_g8_5_5
  wire :ex3_rsqrt_g8_6_6
  wire :ex3_rsqrt_g8_7_7
  wire :ex3_rsqrt_g8_8_8
  wire :ex3_rsqrt_g8_9_9
  wire :ex3_rsqrt_g8_10_10
  wire :ex3_rsqrt_g8_11_11
  wire :ex3_rsqrt_t8_0_0
  wire :ex3_rsqrt_t8_1_1
  wire :ex3_rsqrt_t8_2_2
  wire :ex3_rsqrt_t8_3_3
  wire :ex3_rsqrt_c_0_0
  wire :ex3_rsqrt_c_1_1
  wire :ex3_rsqrt_c_2_2
  wire :ex3_rsqrt_c_3_3
  wire :ex3_rsqrt_c_4_4
  wire :ex3_rsqrt_c_5_5
  wire :ex3_rsqrt_c_6_6
  wire :ex3_rsqrt_c_7_7
  wire :ex3_rsqrt_c_8_8
  wire :ex3_rsqrt_c_9_9
  wire :ex3_rsqrt_c_10_10
  wire :ex3_rsqrt_c_11_11
  wire :ex3_rsqrt_expo_0_0
  wire :ex3_rsqrt_expo_12_1, width: 12
  wire :ex4_res_expo_g2_b_0_0
  wire :ex4_res_expo_g2_b_1_1
  wire :ex4_res_expo_g2_b_2_2
  wire :ex4_res_expo_g2_b_3_3
  wire :ex4_res_expo_g2_b_4_4
  wire :ex4_res_expo_g2_b_5_5
  wire :ex4_res_expo_g2_b_6_6
  wire :ex4_res_expo_g2_b_7_7
  wire :ex4_res_expo_g2_b_8_8
  wire :ex4_res_expo_g2_b_9_9
  wire :ex4_res_expo_g2_b_10_10
  wire :ex4_res_expo_g2_b_11_11
  wire :ex4_res_expo_g4_0_0
  wire :ex4_res_expo_g4_1_1
  wire :ex4_res_expo_g4_2_2
  wire :ex4_res_expo_g4_3_3
  wire :ex4_res_expo_g4_4_4
  wire :ex4_res_expo_g4_5_5
  wire :ex4_res_expo_g4_6_6
  wire :ex4_res_expo_g4_7_7
  wire :ex4_res_expo_g4_8_8
  wire :ex4_res_expo_g4_9_9
  wire :ex4_res_expo_g4_10_10
  wire :ex4_res_expo_g4_11_11
  wire :ex4_res_expo_g8_b_0_0
  wire :ex4_res_expo_g8_b_1_1
  wire :ex4_res_expo_g8_b_2_2
  wire :ex4_res_expo_g8_b_3_3
  wire :ex4_res_expo_g8_b_4_4
  wire :ex4_res_expo_g8_b_5_5
  wire :ex4_res_expo_g8_b_6_6
  wire :ex4_res_expo_g8_b_7_7
  wire :ex4_res_expo_g8_b_8_8
  wire :ex4_res_expo_g8_b_9_9
  wire :ex4_res_expo_g8_b_10_10
  wire :ex4_res_expo_g8_b_11_11
  wire :ex4_res_expo_c_0_0
  wire :ex4_res_expo_c_1_1
  wire :ex4_res_expo_c_2_2
  wire :ex4_res_expo_c_3_3
  wire :ex4_res_expo_c_4_4
  wire :ex4_res_expo_c_5_5
  wire :ex4_res_expo_c_6_6
  wire :ex4_res_expo_c_7_7
  wire :ex4_res_expo_c_8_8
  wire :ex4_res_expo_c_9_9
  wire :ex4_res_expo_c_10_10
  wire :ex4_res_expo_c_11_11
  wire :ex4_res_decr_0_0
  wire :ex4_res_decr_12_1, width: 12
  wire :f_tbe_ex4_res_expo_0_0
  wire :f_tbe_ex4_res_expo_1_1
  wire :f_tbe_ex4_res_expo_2_2
  wire :f_tbe_ex4_res_expo_3_3
  wire :f_tbe_ex4_res_expo_4_4
  wire :f_tbe_ex4_res_expo_5_5
  wire :f_tbe_ex4_res_expo_6_6
  wire :f_tbe_ex4_res_expo_7_7
  wire :f_tbe_ex4_res_expo_8_8
  wire :f_tbe_ex4_res_expo_9_9
  wire :f_tbe_ex4_res_expo_10_10
  wire :f_tbe_ex4_res_expo_11_11
  wire :f_tbe_ex4_res_expo_12_12
  wire :act_spare_unused_0_0
  wire :act_spare_unused_1_1
  wire :act_spare_unused_2_2
  wire :act_spare_unused_3_3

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

  instance :act_lat, TriRlmregP19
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
  port :mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_so
  port [:act_lat, :dout] => :act_lat_dout

  instance :ex4_expo_lat, TriRlmregP30
  port :vdd => [:ex4_expo_lat, :vd]
  port :gnd => [:ex4_expo_lat, :gd]
  port :clk => [:ex4_expo_lat, :clk]
  port :rst => [:ex4_expo_lat, :rst]
  port :ex3_act => [:ex4_expo_lat, :act]
  port :force_t => [:ex4_expo_lat, :force_t]
  port :thold_0_b => [:ex4_expo_lat, :thold_b]
  port :ex4_expo_lat_d_mode => [:ex4_expo_lat, :d_mode]
  port :sg_0 => [:ex4_expo_lat, :sg]
  port :ex4_expo_lat_delay_lclkr => [:ex4_expo_lat, :delay_lclkr]
  port :ex4_expo_lat_mpw1_b => [:ex4_expo_lat, :mpw1_b]
  port :mpw2_b => [:ex4_expo_lat, :mpw2_b]
  port :ex4_expo_si => [:ex4_expo_lat, :scin]
  port :ex4_expo_lat_din => [:ex4_expo_lat, :din]
  port [:ex4_expo_lat, :scout] => :ex4_expo_so
  port [:ex4_expo_lat, :dout] => :ex4_expo_lat_dout

  behavior do
    ex2_act <= (~ex2_act_b)
    ex3_b_expo_adj <= f_eie_ex3_tbl_expo
    ex3_b_expo_adj_b <= (~ex3_b_expo_adj)
    ex3_recip_k <= lit(0x7fe, width: 13)
    ex3_recip_p <= (ex3_recip_k ^ ex3_b_expo_adj_b)
    ex3_recip_g <= (ex3_recip_k[11..0] & ex3_b_expo_adj_b[11..0])
    ex3_recip_t <= (ex3_recip_k[11..1] | ex3_b_expo_adj_b[11..1])
    ex3_rsqrt_k <= cat(
      lit(0, width: 1), lit(0, width: 1), lit(1, width: 1), lit(0, width: 1), lit(255, width: 8),
      ex3_b_expo_adj_b[0]
    )
    ex3_rsqrt_bsh_b <= cat(ex3_b_expo_adj_b[12], ex3_b_expo_adj_b[12..1])
    ex3_rsqrt_p <= (ex3_rsqrt_k ^ ex3_rsqrt_bsh_b)
    ex3_rsqrt_g <= (ex3_rsqrt_k[11..0] & ex3_rsqrt_bsh_b[11..0])
    ex3_rsqrt_t <= (ex3_rsqrt_k[11..1] | ex3_rsqrt_bsh_b[11..1])
    ex3_res_expo <= ((f_pic_ex3_est_rsqrt.replicate(13) & ex3_rsqrt_expo) | (f_pic_ex3_est_recip.replicate(13) & ex3_recip_expo))
    ex3_mid_match_ifsp <= (((~f_eie_ex3_tbl_expo[9]) & (~f_eie_ex3_tbl_expo[8])) & (~f_eie_ex3_tbl_expo[7]))
    ex3_mid_match_ifdp <= ((f_eie_ex3_tbl_expo[9] & f_eie_ex3_tbl_expo[8]) & f_eie_ex3_tbl_expo[7])
    _ex3_com_match_1 = ((((~f_eie_ex3_tbl_expo[12]) & (~f_eie_ex3_tbl_expo[11])) & f_eie_ex3_tbl_expo[10]) & f_eie_ex3_tbl_expo[6])
    ex3_com_match <= ((((_ex3_com_match_1 & f_eie_ex3_tbl_expo[5]) & f_eie_ex3_tbl_expo[4]) & f_eie_ex3_tbl_expo[3]) & f_eie_ex3_tbl_expo[2])
    ex3_match_en_dp <= ((ex3_com_match & f_pic_ex3_sp_b) & ex3_mid_match_ifdp)
    ex3_match_en_sp <= ((ex3_com_match & (~f_pic_ex3_sp_b)) & ex3_mid_match_ifsp)
    ex3_recip_2046 <= ((f_pic_ex3_est_recip & f_eie_ex3_tbl_expo[1]) & (~f_eie_ex3_tbl_expo[0]))
    ex3_recip_2045 <= ((f_pic_ex3_est_recip & (~f_eie_ex3_tbl_expo[1])) & f_eie_ex3_tbl_expo[0])
    ex3_recip_2044 <= ((f_pic_ex3_est_recip & (~f_eie_ex3_tbl_expo[1])) & (~f_eie_ex3_tbl_expo[0]))
    ex3_recip_ue1 <= (f_pic_ex3_est_recip & f_pic_ex3_ue1)
    ex3_lu_sh <= ((f_fmt_ex3_lu_den_recip & f_pic_ex3_est_recip) | ((f_fmt_ex3_lu_den_rsqrto & f_pic_ex3_est_rsqrt) & (~f_eie_ex3_tbl_expo[0])))
    f_tbe_ex4_match_en_sp <= ex4_match_en_sp
    f_tbe_ex4_match_en_dp <= ex4_match_en_dp
    f_tbe_ex4_recip_2046 <= ex4_recip_2046
    f_tbe_ex4_recip_2045 <= ex4_recip_2045
    f_tbe_ex4_recip_2044 <= ex4_recip_2044
    f_tbe_ex4_lu_sh <= ex4_lu_sh
    f_tbe_ex4_recip_ue1 <= ex4_recip_ue1
    ex4_recip_2046_dp <= ((ex4_recip_2046 & ex4_match_en_dp) & (~ex4_recip_ue1))
    ex4_recip_2045_dp <= ((ex4_recip_2045 & ex4_match_en_dp) & (~ex4_recip_ue1))
    ex4_recip_2044_dp <= ((ex4_recip_2044 & ex4_match_en_dp) & (~ex4_recip_ue1))
    ex4_force_expo_den <= (ex4_recip_2046_dp | ex4_recip_2045_dp)
    _ex4_decr_expo_2 = ((((ex4_lu_sh & (~ex4_recip_ue1)) & (~ex4_recip_2046_dp)) & (~ex4_recip_2045_dp)) & (~ex4_recip_2044_dp))
    ex4_decr_expo <= ((ex4_lu_sh & ex4_recip_ue1) | _ex4_decr_expo_2)
    ex4_res_expo_b <= (~ex4_res_expo)
    _f_tbe_ex4_may_ov_3 = (((~ex4_res_expo[12]) & ex4_res_expo[11]) | (((~ex4_res_expo[12]) & ex4_res_expo[10]) & ex4_res_expo[9]))
    _f_tbe_ex4_may_ov_4 = ((_f_tbe_ex4_may_ov_3 | (((~ex4_res_expo[12]) & ex4_res_expo[10]) & ex4_res_expo[8])) | (((~ex4_res_expo[12]) & ex4_res_expo[10]) & ex4_res_expo[7]))
    f_tbe_ex4_may_ov <= ((_f_tbe_ex4_may_ov_4 | (((~ex4_res_expo[12]) & ex4_res_expo[10]) & ex4_res_expo[6])) | ((((~ex4_res_expo[12]) & ex4_res_expo[10]) & ex4_res_expo[5]) & ex4_res_expo[4]))
    ex4_expo_si <= cat(ex4_expo_so[18..0], si)
    act_si <= cat(act_so[3..0], ex4_expo_so[19])
    so <= act_so[4]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_din <= cat(
      act_spare_unused_3_3, act_spare_unused_2_2, ex2_act, act_spare_unused_1_1, act_spare_unused_0_0
    )
    ex3_act <= act_lat_dout[2]
    ex4_expo_lat_d_mode <= lit(1, width: 1)
    ex4_expo_lat_delay_lclkr <= delay_lclkr[0]
    ex4_expo_lat_mpw1_b <= mpw1_b[0]
    ex4_expo_lat_din <= cat(
      ex3_res_expo, ex3_match_en_dp, ex3_match_en_sp, ex3_recip_2046, ex3_recip_2045, ex3_recip_2044,
      ex3_lu_sh, ex3_recip_ue1
    )
    ex4_recip_ue1 <= ex4_expo_lat_dout[0]
    ex4_lu_sh <= ex4_expo_lat_dout[1]
    ex4_recip_2044 <= ex4_expo_lat_dout[2]
    ex4_recip_2045 <= ex4_expo_lat_dout[3]
    ex4_recip_2046 <= ex4_expo_lat_dout[4]
    ex4_match_en_sp <= ex4_expo_lat_dout[5]
    ex4_match_en_dp <= ex4_expo_lat_dout[6]
    ex4_res_expo <= ex4_expo_lat_dout[19..7]
    ex3_recip_g2_0_0 <= ex3_recip_g[0]
    ex3_recip_g2_1_1 <= (ex3_recip_g[1] | (ex3_recip_t[0] & ex3_recip_g[0]))
    ex3_recip_g2_2_2 <= (ex3_recip_g[2] | (ex3_recip_t[1] & ex3_recip_g[1]))
    ex3_recip_g2_3_3 <= (ex3_recip_g[3] | (ex3_recip_t[2] & ex3_recip_g[2]))
    ex3_recip_g2_4_4 <= (ex3_recip_g[4] | (ex3_recip_t[3] & ex3_recip_g[3]))
    ex3_recip_g2_5_5 <= (ex3_recip_g[5] | (ex3_recip_t[4] & ex3_recip_g[4]))
    ex3_recip_g2_6_6 <= (ex3_recip_g[6] | (ex3_recip_t[5] & ex3_recip_g[5]))
    ex3_recip_g2_7_7 <= (ex3_recip_g[7] | (ex3_recip_t[6] & ex3_recip_g[6]))
    ex3_recip_g2_8_8 <= (ex3_recip_g[8] | (ex3_recip_t[7] & ex3_recip_g[7]))
    ex3_recip_g2_9_9 <= (ex3_recip_g[9] | (ex3_recip_t[8] & ex3_recip_g[8]))
    ex3_recip_g2_10_10 <= (ex3_recip_g[10] | (ex3_recip_t[9] & ex3_recip_g[9]))
    ex3_recip_g2_11_11 <= (ex3_recip_g[11] | (ex3_recip_t[10] & ex3_recip_g[10]))
    ex3_recip_g2 <= cat(
      ex3_recip_g2_11_11, ex3_recip_g2_10_10, ex3_recip_g2_9_9, ex3_recip_g2_8_8, ex3_recip_g2_7_7,
      ex3_recip_g2_6_6, ex3_recip_g2_5_5, ex3_recip_g2_4_4, ex3_recip_g2_3_3, ex3_recip_g2_2_2,
      ex3_recip_g2_1_1, ex3_recip_g2_0_0
    )
    ex3_recip_t2_0_0 <= (ex3_recip_t[1] & ex3_recip_t[0])
    ex3_recip_t2_1_1 <= (ex3_recip_t[2] & ex3_recip_t[1])
    ex3_recip_t2_2_2 <= (ex3_recip_t[3] & ex3_recip_t[2])
    ex3_recip_t2_3_3 <= (ex3_recip_t[4] & ex3_recip_t[3])
    ex3_recip_t2_4_4 <= (ex3_recip_t[5] & ex3_recip_t[4])
    ex3_recip_t2_5_5 <= (ex3_recip_t[6] & ex3_recip_t[5])
    ex3_recip_t2_6_6 <= (ex3_recip_t[7] & ex3_recip_t[6])
    ex3_recip_t2_7_7 <= (ex3_recip_t[8] & ex3_recip_t[7])
    ex3_recip_t2_8_8 <= (ex3_recip_t[9] & ex3_recip_t[8])
    ex3_recip_t2_9_9 <= (ex3_recip_t[10] & ex3_recip_t[9])
    ex3_recip_t2 <= cat(
      ex3_recip_t2_9_9, ex3_recip_t2_8_8, ex3_recip_t2_7_7, ex3_recip_t2_6_6, ex3_recip_t2_5_5,
      ex3_recip_t2_4_4, ex3_recip_t2_3_3, ex3_recip_t2_2_2, ex3_recip_t2_1_1, ex3_recip_t2_0_0
    )
    ex3_recip_g4_0_0 <= ex3_recip_g2_0_0
    ex3_recip_g4_1_1 <= ex3_recip_g2_1_1
    ex3_recip_g4_2_2 <= (ex3_recip_g2_2_2 | (ex3_recip_t2_0_0 & ex3_recip_g2_0_0))
    ex3_recip_g4_3_3 <= (ex3_recip_g2_3_3 | (ex3_recip_t2_1_1 & ex3_recip_g2_1_1))
    ex3_recip_g4_4_4 <= (ex3_recip_g2_4_4 | (ex3_recip_t2_2_2 & ex3_recip_g2_2_2))
    ex3_recip_g4_5_5 <= (ex3_recip_g2_5_5 | (ex3_recip_t2_3_3 & ex3_recip_g2_3_3))
    ex3_recip_g4_6_6 <= (ex3_recip_g2_6_6 | (ex3_recip_t2_4_4 & ex3_recip_g2_4_4))
    ex3_recip_g4_7_7 <= (ex3_recip_g2_7_7 | (ex3_recip_t2_5_5 & ex3_recip_g2_5_5))
    ex3_recip_g4_8_8 <= (ex3_recip_g2_8_8 | (ex3_recip_t2_6_6 & ex3_recip_g2_6_6))
    ex3_recip_g4_9_9 <= (ex3_recip_g2_9_9 | (ex3_recip_t2_7_7 & ex3_recip_g2_7_7))
    ex3_recip_g4_10_10 <= (ex3_recip_g2_10_10 | (ex3_recip_t2_8_8 & ex3_recip_g2_8_8))
    ex3_recip_g4_11_11 <= (ex3_recip_g2_11_11 | (ex3_recip_t2_9_9 & ex3_recip_g2_9_9))
    ex3_recip_g4 <= cat(
      ex3_recip_g4_11_11, ex3_recip_g4_10_10, ex3_recip_g4_9_9, ex3_recip_g4_8_8, ex3_recip_g4_7_7,
      ex3_recip_g4_6_6, ex3_recip_g4_5_5, ex3_recip_g4_4_4, ex3_recip_g4_3_3, ex3_recip_g4_2_2,
      ex3_recip_g4_1_1, ex3_recip_g4_0_0
    )
    ex3_recip_t4_0_0 <= (ex3_recip_t2_2_2 & ex3_recip_t2_0_0)
    ex3_recip_t4_1_1 <= (ex3_recip_t2_3_3 & ex3_recip_t2_1_1)
    ex3_recip_t4_2_2 <= (ex3_recip_t2_4_4 & ex3_recip_t2_2_2)
    ex3_recip_t4_3_3 <= (ex3_recip_t2_5_5 & ex3_recip_t2_3_3)
    ex3_recip_t4_4_4 <= (ex3_recip_t2_6_6 & ex3_recip_t2_4_4)
    ex3_recip_t4_5_5 <= (ex3_recip_t2_7_7 & ex3_recip_t2_5_5)
    ex3_recip_t4_6_6 <= (ex3_recip_t2_8_8 & ex3_recip_t2_6_6)
    ex3_recip_t4_7_7 <= (ex3_recip_t2_9_9 & ex3_recip_t2_7_7)
    ex3_recip_t4 <= cat(
      ex3_recip_t4_7_7, ex3_recip_t4_6_6, ex3_recip_t4_5_5, ex3_recip_t4_4_4, ex3_recip_t4_3_3,
      ex3_recip_t4_2_2, ex3_recip_t4_1_1, ex3_recip_t4_0_0
    )
    ex3_recip_g8_0_0 <= ex3_recip_g4_0_0
    ex3_recip_g8_1_1 <= ex3_recip_g4_1_1
    ex3_recip_g8_2_2 <= ex3_recip_g4_2_2
    ex3_recip_g8_3_3 <= ex3_recip_g4_3_3
    ex3_recip_g8_4_4 <= (ex3_recip_g4_4_4 | (ex3_recip_t4_0_0 & ex3_recip_g4_0_0))
    ex3_recip_g8_5_5 <= (ex3_recip_g4_5_5 | (ex3_recip_t4_1_1 & ex3_recip_g4_1_1))
    ex3_recip_g8_6_6 <= (ex3_recip_g4_6_6 | (ex3_recip_t4_2_2 & ex3_recip_g4_2_2))
    ex3_recip_g8_7_7 <= (ex3_recip_g4_7_7 | (ex3_recip_t4_3_3 & ex3_recip_g4_3_3))
    ex3_recip_g8_8_8 <= (ex3_recip_g4_8_8 | (ex3_recip_t4_4_4 & ex3_recip_g4_4_4))
    ex3_recip_g8_9_9 <= (ex3_recip_g4_9_9 | (ex3_recip_t4_5_5 & ex3_recip_g4_5_5))
    ex3_recip_g8_10_10 <= (ex3_recip_g4_10_10 | (ex3_recip_t4_6_6 & ex3_recip_g4_6_6))
    ex3_recip_g8_11_11 <= (ex3_recip_g4_11_11 | (ex3_recip_t4_7_7 & ex3_recip_g4_7_7))
    ex3_recip_g8 <= cat(
      ex3_recip_g8_11_11, ex3_recip_g8_10_10, ex3_recip_g8_9_9, ex3_recip_g8_8_8, ex3_recip_g8_7_7,
      ex3_recip_g8_6_6, ex3_recip_g8_5_5, ex3_recip_g8_4_4, ex3_recip_g8_3_3, ex3_recip_g8_2_2,
      ex3_recip_g8_1_1, ex3_recip_g8_0_0
    )
    ex3_recip_t8_0_0 <= (ex3_recip_t4_4_4 & ex3_recip_t4_0_0)
    ex3_recip_t8_1_1 <= (ex3_recip_t4_5_5 & ex3_recip_t4_1_1)
    ex3_recip_t8_2_2 <= (ex3_recip_t4_6_6 & ex3_recip_t4_2_2)
    ex3_recip_t8_3_3 <= (ex3_recip_t4_7_7 & ex3_recip_t4_3_3)
    ex3_recip_t8 <= cat(ex3_recip_t8_3_3, ex3_recip_t8_2_2, ex3_recip_t8_1_1, ex3_recip_t8_0_0)
    ex3_recip_c_0_0 <= ex3_recip_g8_0_0
    ex3_recip_c_1_1 <= ex3_recip_g8_1_1
    ex3_recip_c_2_2 <= ex3_recip_g8_2_2
    ex3_recip_c_3_3 <= ex3_recip_g8_3_3
    ex3_recip_c_4_4 <= ex3_recip_g8_4_4
    ex3_recip_c_5_5 <= ex3_recip_g8_5_5
    ex3_recip_c_6_6 <= ex3_recip_g8_6_6
    ex3_recip_c_7_7 <= ex3_recip_g8_7_7
    ex3_recip_c_8_8 <= (ex3_recip_g8_8_8 | (ex3_recip_t8_0_0 & ex3_recip_g8_0_0))
    ex3_recip_c_9_9 <= (ex3_recip_g8_9_9 | (ex3_recip_t8_1_1 & ex3_recip_g8_1_1))
    ex3_recip_c_10_10 <= (ex3_recip_g8_10_10 | (ex3_recip_t8_2_2 & ex3_recip_g8_2_2))
    ex3_recip_c_11_11 <= (ex3_recip_g8_11_11 | (ex3_recip_t8_3_3 & ex3_recip_g8_3_3))
    ex3_recip_c <= cat(
      ex3_recip_c_11_11, ex3_recip_c_10_10, ex3_recip_c_9_9, ex3_recip_c_8_8, ex3_recip_c_7_7,
      ex3_recip_c_6_6, ex3_recip_c_5_5, ex3_recip_c_4_4, ex3_recip_c_3_3, ex3_recip_c_2_2,
      ex3_recip_c_1_1, ex3_recip_c_0_0
    )
    ex3_recip_expo_0_0 <= ex3_recip_p[0]
    ex3_recip_expo_12_1 <= (ex3_recip_p[12..1] ^ ex3_recip_c)
    ex3_recip_expo <= cat(ex3_recip_expo_12_1, ex3_recip_expo_0_0)
    ex3_rsqrt_g2_0_0 <= ex3_rsqrt_g[0]
    ex3_rsqrt_g2_1_1 <= (ex3_rsqrt_g[1] | (ex3_rsqrt_t[0] & ex3_rsqrt_g[0]))
    ex3_rsqrt_g2_2_2 <= (ex3_rsqrt_g[2] | (ex3_rsqrt_t[1] & ex3_rsqrt_g[1]))
    ex3_rsqrt_g2_3_3 <= (ex3_rsqrt_g[3] | (ex3_rsqrt_t[2] & ex3_rsqrt_g[2]))
    ex3_rsqrt_g2_4_4 <= (ex3_rsqrt_g[4] | (ex3_rsqrt_t[3] & ex3_rsqrt_g[3]))
    ex3_rsqrt_g2_5_5 <= (ex3_rsqrt_g[5] | (ex3_rsqrt_t[4] & ex3_rsqrt_g[4]))
    ex3_rsqrt_g2_6_6 <= (ex3_rsqrt_g[6] | (ex3_rsqrt_t[5] & ex3_rsqrt_g[5]))
    ex3_rsqrt_g2_7_7 <= (ex3_rsqrt_g[7] | (ex3_rsqrt_t[6] & ex3_rsqrt_g[6]))
    ex3_rsqrt_g2_8_8 <= (ex3_rsqrt_g[8] | (ex3_rsqrt_t[7] & ex3_rsqrt_g[7]))
    ex3_rsqrt_g2_9_9 <= (ex3_rsqrt_g[9] | (ex3_rsqrt_t[8] & ex3_rsqrt_g[8]))
    ex3_rsqrt_g2_10_10 <= (ex3_rsqrt_g[10] | (ex3_rsqrt_t[9] & ex3_rsqrt_g[9]))
    ex3_rsqrt_g2_11_11 <= (ex3_rsqrt_g[11] | (ex3_rsqrt_t[10] & ex3_rsqrt_g[10]))
    ex3_rsqrt_g2 <= cat(
      ex3_rsqrt_g2_11_11, ex3_rsqrt_g2_10_10, ex3_rsqrt_g2_9_9, ex3_rsqrt_g2_8_8, ex3_rsqrt_g2_7_7,
      ex3_rsqrt_g2_6_6, ex3_rsqrt_g2_5_5, ex3_rsqrt_g2_4_4, ex3_rsqrt_g2_3_3, ex3_rsqrt_g2_2_2,
      ex3_rsqrt_g2_1_1, ex3_rsqrt_g2_0_0
    )
    ex3_rsqrt_t2_0_0 <= (ex3_rsqrt_t[1] & ex3_rsqrt_t[0])
    ex3_rsqrt_t2_1_1 <= (ex3_rsqrt_t[2] & ex3_rsqrt_t[1])
    ex3_rsqrt_t2_2_2 <= (ex3_rsqrt_t[3] & ex3_rsqrt_t[2])
    ex3_rsqrt_t2_3_3 <= (ex3_rsqrt_t[4] & ex3_rsqrt_t[3])
    ex3_rsqrt_t2_4_4 <= (ex3_rsqrt_t[5] & ex3_rsqrt_t[4])
    ex3_rsqrt_t2_5_5 <= (ex3_rsqrt_t[6] & ex3_rsqrt_t[5])
    ex3_rsqrt_t2_6_6 <= (ex3_rsqrt_t[7] & ex3_rsqrt_t[6])
    ex3_rsqrt_t2_7_7 <= (ex3_rsqrt_t[8] & ex3_rsqrt_t[7])
    ex3_rsqrt_t2_8_8 <= (ex3_rsqrt_t[9] & ex3_rsqrt_t[8])
    ex3_rsqrt_t2_9_9 <= (ex3_rsqrt_t[10] & ex3_rsqrt_t[9])
    ex3_rsqrt_t2 <= cat(
      ex3_rsqrt_t2_9_9, ex3_rsqrt_t2_8_8, ex3_rsqrt_t2_7_7, ex3_rsqrt_t2_6_6, ex3_rsqrt_t2_5_5,
      ex3_rsqrt_t2_4_4, ex3_rsqrt_t2_3_3, ex3_rsqrt_t2_2_2, ex3_rsqrt_t2_1_1, ex3_rsqrt_t2_0_0
    )
    ex3_rsqrt_g4_0_0 <= ex3_rsqrt_g2_0_0
    ex3_rsqrt_g4_1_1 <= ex3_rsqrt_g2_1_1
    ex3_rsqrt_g4_2_2 <= (ex3_rsqrt_g2_2_2 | (ex3_rsqrt_t2_0_0 & ex3_rsqrt_g2_0_0))
    ex3_rsqrt_g4_3_3 <= (ex3_rsqrt_g2_3_3 | (ex3_rsqrt_t2_1_1 & ex3_rsqrt_g2_1_1))
    ex3_rsqrt_g4_4_4 <= (ex3_rsqrt_g2_4_4 | (ex3_rsqrt_t2_2_2 & ex3_rsqrt_g2_2_2))
    ex3_rsqrt_g4_5_5 <= (ex3_rsqrt_g2_5_5 | (ex3_rsqrt_t2_3_3 & ex3_rsqrt_g2_3_3))
    ex3_rsqrt_g4_6_6 <= (ex3_rsqrt_g2_6_6 | (ex3_rsqrt_t2_4_4 & ex3_rsqrt_g2_4_4))
    ex3_rsqrt_g4_7_7 <= (ex3_rsqrt_g2_7_7 | (ex3_rsqrt_t2_5_5 & ex3_rsqrt_g2_5_5))
    ex3_rsqrt_g4_8_8 <= (ex3_rsqrt_g2_8_8 | (ex3_rsqrt_t2_6_6 & ex3_rsqrt_g2_6_6))
    ex3_rsqrt_g4_9_9 <= (ex3_rsqrt_g2_9_9 | (ex3_rsqrt_t2_7_7 & ex3_rsqrt_g2_7_7))
    ex3_rsqrt_g4_10_10 <= (ex3_rsqrt_g2_10_10 | (ex3_rsqrt_t2_8_8 & ex3_rsqrt_g2_8_8))
    ex3_rsqrt_g4_11_11 <= (ex3_rsqrt_g2_11_11 | (ex3_rsqrt_t2_9_9 & ex3_rsqrt_g2_9_9))
    ex3_rsqrt_g4 <= cat(
      ex3_rsqrt_g4_11_11, ex3_rsqrt_g4_10_10, ex3_rsqrt_g4_9_9, ex3_rsqrt_g4_8_8, ex3_rsqrt_g4_7_7,
      ex3_rsqrt_g4_6_6, ex3_rsqrt_g4_5_5, ex3_rsqrt_g4_4_4, ex3_rsqrt_g4_3_3, ex3_rsqrt_g4_2_2,
      ex3_rsqrt_g4_1_1, ex3_rsqrt_g4_0_0
    )
    ex3_rsqrt_t4_0_0 <= (ex3_rsqrt_t2_2_2 & ex3_rsqrt_t2_0_0)
    ex3_rsqrt_t4_1_1 <= (ex3_rsqrt_t2_3_3 & ex3_rsqrt_t2_1_1)
    ex3_rsqrt_t4_2_2 <= (ex3_rsqrt_t2_4_4 & ex3_rsqrt_t2_2_2)
    ex3_rsqrt_t4_3_3 <= (ex3_rsqrt_t2_5_5 & ex3_rsqrt_t2_3_3)
    ex3_rsqrt_t4_4_4 <= (ex3_rsqrt_t2_6_6 & ex3_rsqrt_t2_4_4)
    ex3_rsqrt_t4_5_5 <= (ex3_rsqrt_t2_7_7 & ex3_rsqrt_t2_5_5)
    ex3_rsqrt_t4_6_6 <= (ex3_rsqrt_t2_8_8 & ex3_rsqrt_t2_6_6)
    ex3_rsqrt_t4_7_7 <= (ex3_rsqrt_t2_9_9 & ex3_rsqrt_t2_7_7)
    ex3_rsqrt_t4 <= cat(
      ex3_rsqrt_t4_7_7, ex3_rsqrt_t4_6_6, ex3_rsqrt_t4_5_5, ex3_rsqrt_t4_4_4, ex3_rsqrt_t4_3_3,
      ex3_rsqrt_t4_2_2, ex3_rsqrt_t4_1_1, ex3_rsqrt_t4_0_0
    )
    ex3_rsqrt_g8_0_0 <= ex3_rsqrt_g4_0_0
    ex3_rsqrt_g8_1_1 <= ex3_rsqrt_g4_1_1
    ex3_rsqrt_g8_2_2 <= ex3_rsqrt_g4_2_2
    ex3_rsqrt_g8_3_3 <= ex3_rsqrt_g4_3_3
    ex3_rsqrt_g8_4_4 <= (ex3_rsqrt_g4_4_4 | (ex3_rsqrt_t4_0_0 & ex3_rsqrt_g4_0_0))
    ex3_rsqrt_g8_5_5 <= (ex3_rsqrt_g4_5_5 | (ex3_rsqrt_t4_1_1 & ex3_rsqrt_g4_1_1))
    ex3_rsqrt_g8_6_6 <= (ex3_rsqrt_g4_6_6 | (ex3_rsqrt_t4_2_2 & ex3_rsqrt_g4_2_2))
    ex3_rsqrt_g8_7_7 <= (ex3_rsqrt_g4_7_7 | (ex3_rsqrt_t4_3_3 & ex3_rsqrt_g4_3_3))
    ex3_rsqrt_g8_8_8 <= (ex3_rsqrt_g4_8_8 | (ex3_rsqrt_t4_4_4 & ex3_rsqrt_g4_4_4))
    ex3_rsqrt_g8_9_9 <= (ex3_rsqrt_g4_9_9 | (ex3_rsqrt_t4_5_5 & ex3_rsqrt_g4_5_5))
    ex3_rsqrt_g8_10_10 <= (ex3_rsqrt_g4_10_10 | (ex3_rsqrt_t4_6_6 & ex3_rsqrt_g4_6_6))
    ex3_rsqrt_g8_11_11 <= (ex3_rsqrt_g4_11_11 | (ex3_rsqrt_t4_7_7 & ex3_rsqrt_g4_7_7))
    ex3_rsqrt_g8 <= cat(
      ex3_rsqrt_g8_11_11, ex3_rsqrt_g8_10_10, ex3_rsqrt_g8_9_9, ex3_rsqrt_g8_8_8, ex3_rsqrt_g8_7_7,
      ex3_rsqrt_g8_6_6, ex3_rsqrt_g8_5_5, ex3_rsqrt_g8_4_4, ex3_rsqrt_g8_3_3, ex3_rsqrt_g8_2_2,
      ex3_rsqrt_g8_1_1, ex3_rsqrt_g8_0_0
    )
    ex3_rsqrt_t8_0_0 <= (ex3_rsqrt_t4_4_4 & ex3_rsqrt_t4_0_0)
    ex3_rsqrt_t8_1_1 <= (ex3_rsqrt_t4_5_5 & ex3_rsqrt_t4_1_1)
    ex3_rsqrt_t8_2_2 <= (ex3_rsqrt_t4_6_6 & ex3_rsqrt_t4_2_2)
    ex3_rsqrt_t8_3_3 <= (ex3_rsqrt_t4_7_7 & ex3_rsqrt_t4_3_3)
    ex3_rsqrt_t8 <= cat(ex3_rsqrt_t8_3_3, ex3_rsqrt_t8_2_2, ex3_rsqrt_t8_1_1, ex3_rsqrt_t8_0_0)
    ex3_rsqrt_c_0_0 <= ex3_rsqrt_g8_0_0
    ex3_rsqrt_c_1_1 <= ex3_rsqrt_g8_1_1
    ex3_rsqrt_c_2_2 <= ex3_rsqrt_g8_2_2
    ex3_rsqrt_c_3_3 <= ex3_rsqrt_g8_3_3
    ex3_rsqrt_c_4_4 <= ex3_rsqrt_g8_4_4
    ex3_rsqrt_c_5_5 <= ex3_rsqrt_g8_5_5
    ex3_rsqrt_c_6_6 <= ex3_rsqrt_g8_6_6
    ex3_rsqrt_c_7_7 <= ex3_rsqrt_g8_7_7
    ex3_rsqrt_c_8_8 <= (ex3_rsqrt_g8_8_8 | (ex3_rsqrt_t8_0_0 & ex3_rsqrt_g8_0_0))
    ex3_rsqrt_c_9_9 <= (ex3_rsqrt_g8_9_9 | (ex3_rsqrt_t8_1_1 & ex3_rsqrt_g8_1_1))
    ex3_rsqrt_c_10_10 <= (ex3_rsqrt_g8_10_10 | (ex3_rsqrt_t8_2_2 & ex3_rsqrt_g8_2_2))
    ex3_rsqrt_c_11_11 <= (ex3_rsqrt_g8_11_11 | (ex3_rsqrt_t8_3_3 & ex3_rsqrt_g8_3_3))
    ex3_rsqrt_c <= cat(
      ex3_rsqrt_c_11_11, ex3_rsqrt_c_10_10, ex3_rsqrt_c_9_9, ex3_rsqrt_c_8_8, ex3_rsqrt_c_7_7,
      ex3_rsqrt_c_6_6, ex3_rsqrt_c_5_5, ex3_rsqrt_c_4_4, ex3_rsqrt_c_3_3, ex3_rsqrt_c_2_2,
      ex3_rsqrt_c_1_1, ex3_rsqrt_c_0_0
    )
    ex3_rsqrt_expo_0_0 <= ex3_rsqrt_p[0]
    ex3_rsqrt_expo_12_1 <= (ex3_rsqrt_p[12..1] ^ ex3_rsqrt_c)
    ex3_rsqrt_expo <= cat(ex3_rsqrt_expo_12_1, ex3_rsqrt_expo_0_0)
    ex4_res_expo_g2_b_0_0 <= (~ex4_res_expo[0])
    ex4_res_expo_g2_b_1_1 <= (~(ex4_res_expo[1] | ex4_res_expo[0]))
    ex4_res_expo_g2_b_2_2 <= (~(ex4_res_expo[2] | ex4_res_expo[1]))
    ex4_res_expo_g2_b_3_3 <= (~(ex4_res_expo[3] | ex4_res_expo[2]))
    ex4_res_expo_g2_b_4_4 <= (~(ex4_res_expo[4] | ex4_res_expo[3]))
    ex4_res_expo_g2_b_5_5 <= (~(ex4_res_expo[5] | ex4_res_expo[4]))
    ex4_res_expo_g2_b_6_6 <= (~(ex4_res_expo[6] | ex4_res_expo[5]))
    ex4_res_expo_g2_b_7_7 <= (~(ex4_res_expo[7] | ex4_res_expo[6]))
    ex4_res_expo_g2_b_8_8 <= (~(ex4_res_expo[8] | ex4_res_expo[7]))
    ex4_res_expo_g2_b_9_9 <= (~(ex4_res_expo[9] | ex4_res_expo[8]))
    ex4_res_expo_g2_b_10_10 <= (~(ex4_res_expo[10] | ex4_res_expo[9]))
    ex4_res_expo_g2_b_11_11 <= (~(ex4_res_expo[11] | ex4_res_expo[10]))
    ex4_res_expo_g2_b <= cat(
      ex4_res_expo_g2_b_11_11, ex4_res_expo_g2_b_10_10, ex4_res_expo_g2_b_9_9, ex4_res_expo_g2_b_8_8,
      ex4_res_expo_g2_b_7_7, ex4_res_expo_g2_b_6_6, ex4_res_expo_g2_b_5_5, ex4_res_expo_g2_b_4_4,
      ex4_res_expo_g2_b_3_3, ex4_res_expo_g2_b_2_2, ex4_res_expo_g2_b_1_1, ex4_res_expo_g2_b_0_0
    )
    ex4_res_expo_g4_0_0 <= (~ex4_res_expo_g2_b_0_0)
    ex4_res_expo_g4_1_1 <= (~ex4_res_expo_g2_b_1_1)
    ex4_res_expo_g4_2_2 <= (~(ex4_res_expo_g2_b_2_2 & ex4_res_expo_g2_b_0_0))
    ex4_res_expo_g4_3_3 <= (~(ex4_res_expo_g2_b_3_3 & ex4_res_expo_g2_b_1_1))
    ex4_res_expo_g4_4_4 <= (~(ex4_res_expo_g2_b_4_4 & ex4_res_expo_g2_b_2_2))
    ex4_res_expo_g4_5_5 <= (~(ex4_res_expo_g2_b_5_5 & ex4_res_expo_g2_b_3_3))
    ex4_res_expo_g4_6_6 <= (~(ex4_res_expo_g2_b_6_6 & ex4_res_expo_g2_b_4_4))
    ex4_res_expo_g4_7_7 <= (~(ex4_res_expo_g2_b_7_7 & ex4_res_expo_g2_b_5_5))
    ex4_res_expo_g4_8_8 <= (~(ex4_res_expo_g2_b_8_8 & ex4_res_expo_g2_b_6_6))
    ex4_res_expo_g4_9_9 <= (~(ex4_res_expo_g2_b_9_9 & ex4_res_expo_g2_b_7_7))
    ex4_res_expo_g4_10_10 <= (~(ex4_res_expo_g2_b_10_10 & ex4_res_expo_g2_b_8_8))
    ex4_res_expo_g4_11_11 <= (~(ex4_res_expo_g2_b_11_11 & ex4_res_expo_g2_b_9_9))
    ex4_res_expo_g4 <= cat(
      ex4_res_expo_g4_11_11, ex4_res_expo_g4_10_10, ex4_res_expo_g4_9_9, ex4_res_expo_g4_8_8,
      ex4_res_expo_g4_7_7, ex4_res_expo_g4_6_6, ex4_res_expo_g4_5_5, ex4_res_expo_g4_4_4,
      ex4_res_expo_g4_3_3, ex4_res_expo_g4_2_2, ex4_res_expo_g4_1_1, ex4_res_expo_g4_0_0
    )
    ex4_res_expo_g8_b_0_0 <= (~ex4_res_expo_g4_0_0)
    ex4_res_expo_g8_b_1_1 <= (~ex4_res_expo_g4_1_1)
    ex4_res_expo_g8_b_2_2 <= (~ex4_res_expo_g4_2_2)
    ex4_res_expo_g8_b_3_3 <= (~ex4_res_expo_g4_3_3)
    ex4_res_expo_g8_b_4_4 <= (~(ex4_res_expo_g4_4_4 | ex4_res_expo_g4_0_0))
    ex4_res_expo_g8_b_5_5 <= (~(ex4_res_expo_g4_5_5 | ex4_res_expo_g4_1_1))
    ex4_res_expo_g8_b_6_6 <= (~(ex4_res_expo_g4_6_6 | ex4_res_expo_g4_2_2))
    ex4_res_expo_g8_b_7_7 <= (~(ex4_res_expo_g4_7_7 | ex4_res_expo_g4_3_3))
    ex4_res_expo_g8_b_8_8 <= (~(ex4_res_expo_g4_8_8 | ex4_res_expo_g4_4_4))
    ex4_res_expo_g8_b_9_9 <= (~(ex4_res_expo_g4_9_9 | ex4_res_expo_g4_5_5))
    ex4_res_expo_g8_b_10_10 <= (~(ex4_res_expo_g4_10_10 | ex4_res_expo_g4_6_6))
    ex4_res_expo_g8_b_11_11 <= (~(ex4_res_expo_g4_11_11 | ex4_res_expo_g4_7_7))
    ex4_res_expo_g8_b <= cat(
      ex4_res_expo_g8_b_11_11, ex4_res_expo_g8_b_10_10, ex4_res_expo_g8_b_9_9, ex4_res_expo_g8_b_8_8,
      ex4_res_expo_g8_b_7_7, ex4_res_expo_g8_b_6_6, ex4_res_expo_g8_b_5_5, ex4_res_expo_g8_b_4_4,
      ex4_res_expo_g8_b_3_3, ex4_res_expo_g8_b_2_2, ex4_res_expo_g8_b_1_1, ex4_res_expo_g8_b_0_0
    )
    ex4_res_expo_c_0_0 <= (~ex4_res_expo_g8_b_0_0)
    ex4_res_expo_c_1_1 <= (~ex4_res_expo_g8_b_1_1)
    ex4_res_expo_c_2_2 <= (~ex4_res_expo_g8_b_2_2)
    ex4_res_expo_c_3_3 <= (~ex4_res_expo_g8_b_3_3)
    ex4_res_expo_c_4_4 <= (~ex4_res_expo_g8_b_4_4)
    ex4_res_expo_c_5_5 <= (~ex4_res_expo_g8_b_5_5)
    ex4_res_expo_c_6_6 <= (~ex4_res_expo_g8_b_6_6)
    ex4_res_expo_c_7_7 <= (~ex4_res_expo_g8_b_7_7)
    ex4_res_expo_c_8_8 <= (~(ex4_res_expo_g8_b_8_8 & ex4_res_expo_g8_b_0_0))
    ex4_res_expo_c_9_9 <= (~(ex4_res_expo_g8_b_9_9 & ex4_res_expo_g8_b_1_1))
    ex4_res_expo_c_10_10 <= (~(ex4_res_expo_g8_b_10_10 & ex4_res_expo_g8_b_2_2))
    ex4_res_expo_c_11_11 <= (~(ex4_res_expo_g8_b_11_11 & ex4_res_expo_g8_b_3_3))
    ex4_res_expo_c <= cat(
      ex4_res_expo_c_11_11, ex4_res_expo_c_10_10, ex4_res_expo_c_9_9, ex4_res_expo_c_8_8,
      ex4_res_expo_c_7_7, ex4_res_expo_c_6_6, ex4_res_expo_c_5_5, ex4_res_expo_c_4_4,
      ex4_res_expo_c_3_3, ex4_res_expo_c_2_2, ex4_res_expo_c_1_1, ex4_res_expo_c_0_0
    )
    ex4_res_decr_0_0 <= ex4_res_expo_b[0]
    ex4_res_decr_12_1 <= (ex4_res_expo_b[12..1] ^ ex4_res_expo_c)
    ex4_res_decr <= cat(ex4_res_decr_12_1, ex4_res_decr_0_0)
    f_tbe_ex4_res_expo_0_0 <= (((ex4_res_expo[0] & (~ex4_decr_expo)) | (ex4_res_decr_0_0 & ex4_decr_expo)) | ex4_force_expo_den)
    f_tbe_ex4_res_expo_1_1 <= (((ex4_res_expo[1] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[1] ^ ex4_res_expo_c[0]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_2_2 <= (((ex4_res_expo[2] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[2] ^ ex4_res_expo_c[1]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_3_3 <= (((ex4_res_expo[3] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[3] ^ ex4_res_expo_c[2]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_4_4 <= (((ex4_res_expo[4] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[4] ^ ex4_res_expo_c[3]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_5_5 <= (((ex4_res_expo[5] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[5] ^ ex4_res_expo_c[4]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_6_6 <= (((ex4_res_expo[6] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[6] ^ ex4_res_expo_c[5]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_7_7 <= (((ex4_res_expo[7] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[7] ^ ex4_res_expo_c[6]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_8_8 <= (((ex4_res_expo[8] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[8] ^ ex4_res_expo_c[7]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_9_9 <= (((ex4_res_expo[9] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[9] ^ ex4_res_expo_c[8]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_10_10 <= (((ex4_res_expo[10] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[10] ^ ex4_res_expo_c[9]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_11_11 <= (((ex4_res_expo[11] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[11] ^ ex4_res_expo_c[10]) & ex4_decr_expo))
    f_tbe_ex4_res_expo_12_12 <= (((ex4_res_expo[12] & (~ex4_decr_expo)) & (~ex4_force_expo_den)) | ((ex4_res_expo_b[12] ^ ex4_res_expo_c[11]) & ex4_decr_expo))
    f_tbe_ex4_res_expo <= cat(
      f_tbe_ex4_res_expo_12_12, f_tbe_ex4_res_expo_11_11, f_tbe_ex4_res_expo_10_10,
      f_tbe_ex4_res_expo_9_9, f_tbe_ex4_res_expo_8_8, f_tbe_ex4_res_expo_7_7, f_tbe_ex4_res_expo_6_6,
      f_tbe_ex4_res_expo_5_5, f_tbe_ex4_res_expo_4_4, f_tbe_ex4_res_expo_3_3, f_tbe_ex4_res_expo_2_2,
      f_tbe_ex4_res_expo_1_1, f_tbe_ex4_res_expo_0_0
    )
    act_spare_unused_0_0 <= act_lat_dout[0]
    act_spare_unused_1_1 <= act_lat_dout[1]
    act_spare_unused_2_2 <= act_lat_dout[3]
    act_spare_unused_3_3 <= act_lat_dout[4]
    act_spare_unused <= cat(act_spare_unused_3_3, act_spare_unused_2_2, act_spare_unused_1_1, act_spare_unused_0_0)
  end
end
