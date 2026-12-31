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

# dev/verilog/work/fu_lza.v:33 (fixed configuration)
class FuLza < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_lza"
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
  input :f_lza_si
  output :f_lza_so
  input :ex2_act_b
  input :f_sa3_ex4_s, width: 163
  input :f_sa3_ex4_c, width: 109
  input :f_alg_ex3_effsub_eac_b
  input :f_lze_ex3_lzo_din, width: 163
  input :f_lze_ex4_sh_rgt_amt, width: 8
  input :f_lze_ex4_sh_rgt_en
  output :f_lza_ex5_no_lza_edge
  output :f_lza_ex5_lza_amt, width: 8
  output :f_lza_ex5_lza_dcd64_cp1, width: 3
  output :f_lza_ex5_lza_dcd64_cp2, width: 2
  output :f_lza_ex5_lza_dcd64_cp3
  output :f_lza_ex5_sh_rgt_en
  output :f_lza_ex5_sh_rgt_en_eov
  output :f_lza_ex5_lza_amt_eov, width: 8

  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :sg_0
  wire :ex3_act
  wire :ex4_act
  wire :ex2_act
  wire :act_spare_unused, width: 4
  wire :act_so, width: 6
  wire :act_si, width: 6
  wire :ex4_lzo_so, width: 163
  wire :ex4_lzo_si, width: 163
  wire :ex4_sub_so
  wire :ex4_sub_si
  wire :ex5_amt_so, width: 16
  wire :ex5_amt_si, width: 16
  wire :ex5_dcd_so, width: 9
  wire :ex5_dcd_si, width: 9
  wire :ex4_lza_any_b
  wire :ex4_effsub
  wire :ex5_no_edge
  wire :ex4_no_edge_b
  wire :ex4_lzo, width: 163
  wire :ex4_lza_amt_b, width: 8
  wire :ex5_amt_eov, width: 8
  wire :ex5_amt, width: 8
  wire :ex4_sum, width: 163
  wire :ex4_car, width: 110
  wire :ex4_lv0_or, width: 163
  wire :ex4_sh_rgt_en_b
  wire :ex4_lv6_or_0_b
  wire :ex4_lv6_or_1_b
  wire :ex4_lv6_or_0_t
  wire :ex4_lv6_or_1_t
  wire :ex4_lza_dcd64_0_b
  wire :ex4_lza_dcd64_1_b
  wire :ex4_lza_dcd64_2_b
  wire :ex5_lza_dcd64_cp1, width: 3
  wire :ex5_lza_dcd64_cp2, width: 2
  wire :ex5_lza_dcd64_cp3
  wire :ex5_sh_rgt_en
  wire :ex5_sh_rgt_en_eov
  wire :ex3_effsub_eac
  wire :ex3_effsub_eac_b
  wire :ex4_lzo_b, width: 163
  wire :ex4_lzo_l2_b, width: 163
  wire :ex4_lv6_or_0
  wire :ex4_lv6_or_1
  wire :ex4_rgt_amt_b, width: 8
  wire :lza_ex5_d1clk
  wire :lza_ex5_d2clk
  wire :lza_ex4_d1clk
  wire :lza_ex4_d2clk
  wire :lza_ex4_lclk
  wire :lza_ex5_lclk
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_din, width: 6
  wire :act_lat_dout, width: 6
  wire :lza_ex4_lcb_delay_lclkr
  wire :lza_ex4_lcb_mpw1_b
  wire :lza_ex5_lcb_delay_lclkr
  wire :lza_ex5_lcb_mpw1_b
  wire :ex4_lzo_lat_qb, width: 163
  wire :ex4_sub_lat_scanout
  wire :lzaej_edge_t, width: 163
  wire :lzaclz_lza_amt_b, width: 8
  wire :ex5_dcd_lat_scanout, width: 9
  wire :ex5_dcd_lat_d, width: 9
  wire :ex5_dcd_lat_qb, width: 9
  wire :ex5_amt_lat_scanout, width: 16
  wire :ex5_amt_lat_a1, width: 16
  wire :ex5_amt_lat_a2, width: 16
  wire :ex5_amt_lat_qb, width: 16
  wire :ex4_sum_109_0, width: 110
  wire :ex4_sum_162_110, width: 53
  wire :act_spare_unused_0_0
  wire :act_spare_unused_1_1
  wire :act_spare_unused_2_2
  wire :act_spare_unused_3_3
  wire :ex5_lza_dcd64_cp1_0_0
  wire :ex5_lza_dcd64_cp1_1_1
  wire :ex5_lza_dcd64_cp1_2_2
  wire :ex5_lza_dcd64_cp2_0_0
  wire :ex5_lza_dcd64_cp2_1_1
  wire :ex5_amt_eov_0_0
  wire :ex5_amt_eov_1_1
  wire :ex5_amt_eov_2_2
  wire :ex5_amt_eov_3_3
  wire :ex5_amt_eov_4_4
  wire :ex5_amt_eov_5_5
  wire :ex5_amt_eov_6_6
  wire :ex5_amt_eov_7_7
  wire :ex5_amt_0_0
  wire :ex5_amt_1_1
  wire :ex5_amt_2_2
  wire :ex5_amt_3_3
  wire :ex5_amt_4_4
  wire :ex5_amt_5_5
  wire :ex5_amt_6_6
  wire :ex5_amt_7_7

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

  instance :act_lat, TriRlmregP410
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

  instance :lza_ex4_lcb, TriLcbnd
  port :vdd => [:lza_ex4_lcb, :vd]
  port :gnd => [:lza_ex4_lcb, :gd]
  port :ex3_act => [:lza_ex4_lcb, :act]
  port :lza_ex4_lcb_delay_lclkr => [:lza_ex4_lcb, :delay_lclkr]
  port :lza_ex4_lcb_mpw1_b => [:lza_ex4_lcb, :mpw1_b]
  port :mpw2_b => [:lza_ex4_lcb, :mpw2_b]
  port :clk => [:lza_ex4_lcb, :clk]
  port :rst => [:lza_ex4_lcb, :rst]
  port :force_t => [:lza_ex4_lcb, :force_t]
  port :sg_0 => [:lza_ex4_lcb, :sg]
  port :thold_0_b => [:lza_ex4_lcb, :thold_b]
  port [:lza_ex4_lcb, :d1clk] => :lza_ex4_d1clk
  port [:lza_ex4_lcb, :d2clk] => :lza_ex4_d2clk
  port [:lza_ex4_lcb, :lclk] => :lza_ex4_lclk

  instance :lza_ex5_lcb, TriLcbnd
  port :vdd => [:lza_ex5_lcb, :vd]
  port :gnd => [:lza_ex5_lcb, :gd]
  port :ex4_act => [:lza_ex5_lcb, :act]
  port :lza_ex5_lcb_delay_lclkr => [:lza_ex5_lcb, :delay_lclkr]
  port :lza_ex5_lcb_mpw1_b => [:lza_ex5_lcb, :mpw1_b]
  port :mpw2_b => [:lza_ex5_lcb, :mpw2_b]
  port :clk => [:lza_ex5_lcb, :clk]
  port :rst => [:lza_ex5_lcb, :rst]
  port :force_t => [:lza_ex5_lcb, :force_t]
  port :sg_0 => [:lza_ex5_lcb, :sg]
  port :thold_0_b => [:lza_ex5_lcb, :thold_b]
  port [:lza_ex5_lcb, :d1clk] => :lza_ex5_d1clk
  port [:lza_ex5_lcb, :d2clk] => :lza_ex5_d2clk
  port [:lza_ex5_lcb, :lclk] => :lza_ex5_lclk

  instance :ex4_lzo_lat, TriInvNlats411
  port :vdd => [:ex4_lzo_lat, :vd]
  port :gnd => [:ex4_lzo_lat, :gd]
  port :clk => [:ex4_lzo_lat, :clk]
  port :rst => [:ex4_lzo_lat, :rst]
  port :lza_ex4_d1clk => [:ex4_lzo_lat, :d1clk]
  port :lza_ex4_d2clk => [:ex4_lzo_lat, :d2clk]
  port :ex4_lzo_si => [:ex4_lzo_lat, :scanin]
  port [:ex4_lzo_lat, :scanout] => :ex4_lzo_so
  port :f_lze_ex3_lzo_din => [:ex4_lzo_lat, :d]
  port [:ex4_lzo_lat, :qb] => :ex4_lzo_lat_qb

  instance :ex4_sub_lat, TriInvNlats412
  port :vdd => [:ex4_sub_lat, :vd]
  port :gnd => [:ex4_sub_lat, :gd]
  port :clk => [:ex4_sub_lat, :clk]
  port :rst => [:ex4_sub_lat, :rst]
  port :lza_ex4_d1clk => [:ex4_sub_lat, :d1clk]
  port :lza_ex4_d2clk => [:ex4_sub_lat, :d2clk]
  port :ex4_sub_si => [:ex4_sub_lat, :scanin]
  port [:ex4_sub_lat, :scanout] => :ex4_sub_lat_scanout
  port :ex3_effsub_eac_b => [:ex4_sub_lat, :d]
  port [:ex4_sub_lat, :qb] => :ex4_effsub

  instance :lzaej, FuLzaEj
  port :ex4_effsub => [:lzaej, :effsub]
  port :ex4_sum => [:lzaej, :sum]
  port :ex4_car => [:lzaej, :car]
  port :ex4_lzo_b => [:lzaej, :lzo_b]
  port [:lzaej, :edge_t] => :lzaej_edge_t

  instance :lzaclz, FuLzaClz
  port :ex4_lv0_or => [:lzaclz, :lv0_or]
  port [:lzaclz, :lv6_or_0] => :ex4_lv6_or_0
  port [:lzaclz, :lv6_or_1] => :ex4_lv6_or_1
  port [:lzaclz, :lza_any_b] => :ex4_lza_any_b
  port [:lzaclz, :lza_amt_b] => :lzaclz_lza_amt_b

  instance :ex5_dcd_lat, TriInvNlats413
  port :vdd => [:ex5_dcd_lat, :vd]
  port :gnd => [:ex5_dcd_lat, :gd]
  port :clk => [:ex5_dcd_lat, :clk]
  port :rst => [:ex5_dcd_lat, :rst]
  port :lza_ex5_d1clk => [:ex5_dcd_lat, :d1clk]
  port :lza_ex5_d2clk => [:ex5_dcd_lat, :d2clk]
  port :ex5_dcd_si => [:ex5_dcd_lat, :scanin]
  port [:ex5_dcd_lat, :scanout] => :ex5_dcd_lat_scanout
  port :ex5_dcd_lat_d => [:ex5_dcd_lat, :d]
  port [:ex5_dcd_lat, :qb] => :ex5_dcd_lat_qb

  instance :ex5_amt_lat, TriNand2Nlats414
  port :vdd => [:ex5_amt_lat, :vd]
  port :gnd => [:ex5_amt_lat, :gd]
  port :clk => [:ex5_amt_lat, :clk]
  port :rst => [:ex5_amt_lat, :rst]
  port :lza_ex5_d1clk => [:ex5_amt_lat, :d1clk]
  port :lza_ex5_d2clk => [:ex5_amt_lat, :d2clk]
  port :ex5_amt_si => [:ex5_amt_lat, :scanin]
  port [:ex5_amt_lat, :scanout] => :ex5_amt_lat_scanout
  port :ex5_amt_lat_a1 => [:ex5_amt_lat, :a1]
  port :ex5_amt_lat_a2 => [:ex5_amt_lat, :a2]
  port [:ex5_amt_lat, :qb] => :ex5_amt_lat_qb

  behavior do
    ex2_act <= (~ex2_act_b)
    ex4_lzo <= (~ex4_lzo_l2_b)
    ex4_lzo_b <= (~ex4_lzo)
    ex3_effsub_eac <= (~f_alg_ex3_effsub_eac_b)
    ex3_effsub_eac_b <= (~ex3_effsub_eac)
    ex4_car <= cat(f_sa3_ex4_c, lit(0, width: 1))
    ex4_no_edge_b <= (~ex4_lza_any_b)
    ex4_rgt_amt_b <= (~f_lze_ex4_sh_rgt_amt)
    ex4_sh_rgt_en_b <= (~f_lze_ex4_sh_rgt_en)
    ex4_lv6_or_0_b <= (~ex4_lv6_or_0)
    ex4_lv6_or_1_b <= (~ex4_lv6_or_1)
    ex4_lv6_or_0_t <= (~ex4_lv6_or_0_b)
    ex4_lv6_or_1_t <= (~ex4_lv6_or_1_b)
    ex4_lza_dcd64_0_b <= (~(ex4_lv6_or_0_t & ex4_sh_rgt_en_b))
    ex4_lza_dcd64_1_b <= (~((ex4_lv6_or_0_b & ex4_lv6_or_1_t) & ex4_sh_rgt_en_b))
    ex4_lza_dcd64_2_b <= (~((ex4_lv6_or_0_b & ex4_lv6_or_1_b) & ex4_sh_rgt_en_b))
    f_lza_ex5_sh_rgt_en <= ex5_sh_rgt_en
    f_lza_ex5_sh_rgt_en_eov <= ex5_sh_rgt_en_eov
    f_lza_ex5_lza_amt <= ex5_amt
    f_lza_ex5_lza_dcd64_cp1 <= ex5_lza_dcd64_cp1
    f_lza_ex5_lza_dcd64_cp2 <= ex5_lza_dcd64_cp2
    f_lza_ex5_lza_dcd64_cp3 <= ex5_lza_dcd64_cp3
    f_lza_ex5_lza_amt_eov <= ex5_amt_eov
    f_lza_ex5_no_lza_edge <= ex5_no_edge
    ex4_lzo_si <= cat(ex4_lzo_so[161..0], f_lza_si)
    ex4_sub_si <= ex4_lzo_so[162]
    ex5_amt_si <= cat(ex5_amt_so[14..0], ex4_sub_so)
    ex5_dcd_si <= cat(ex5_dcd_so[7..0], ex5_amt_so[15])
    act_si <= cat(act_so[4..0], ex5_dcd_so[8])
    f_lza_so <= act_so[5]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_din <= cat(
      act_spare_unused_3_3, act_spare_unused_2_2, ex2_act, ex3_act, act_spare_unused_1_1,
      act_spare_unused_0_0
    )
    ex4_act <= act_lat_dout[2]
    ex3_act <= act_lat_dout[3]
    lza_ex4_lcb_delay_lclkr <= delay_lclkr[1]
    lza_ex4_lcb_mpw1_b <= mpw1_b[1]
    lza_ex5_lcb_delay_lclkr <= delay_lclkr[0]
    lza_ex5_lcb_mpw1_b <= mpw1_b[0]
    ex4_lzo_l2_b <= ex4_lzo_lat_qb
    ex4_sub_so <= ex4_sub_lat_scanout
    ex4_lv0_or <= lzaej_edge_t
    ex4_lza_amt_b <= lzaclz_lza_amt_b
    ex5_dcd_so <= ex5_dcd_lat_scanout
    ex5_dcd_lat_d <= cat(
      ex4_lza_dcd64_0_b, ex4_lza_dcd64_0_b, ex4_lza_dcd64_0_b, ex4_lza_dcd64_1_b, ex4_lza_dcd64_1_b,
      ex4_lza_dcd64_2_b, ex4_sh_rgt_en_b, ex4_sh_rgt_en_b, ex4_no_edge_b
    )
    ex5_no_edge <= ex5_dcd_lat_qb[0]
    ex5_sh_rgt_en_eov <= ex5_dcd_lat_qb[1]
    ex5_sh_rgt_en <= ex5_dcd_lat_qb[2]
    ex5_lza_dcd64_cp3 <= ex5_dcd_lat_qb[6]
    ex5_amt_so <= ex5_amt_lat_scanout
    ex5_amt_lat_a1 <= cat(
      ex4_lza_amt_b[7], ex4_lza_amt_b[7], ex4_lza_amt_b[6], ex4_lza_amt_b[6], ex4_lza_amt_b[5],
      ex4_lza_amt_b[5], ex4_lza_amt_b[4], ex4_lza_amt_b[4], ex4_lza_amt_b[3], ex4_lza_amt_b[3],
      ex4_lza_amt_b[2], ex4_lza_amt_b[2], ex4_lza_amt_b[1], ex4_lza_amt_b[1], ex4_lza_amt_b[0],
      ex4_lza_amt_b[0]
    )
    ex5_amt_lat_a2 <= cat(
      ex4_rgt_amt_b[7], ex4_rgt_amt_b[7], ex4_rgt_amt_b[6], ex4_rgt_amt_b[6], ex4_rgt_amt_b[5],
      ex4_rgt_amt_b[5], ex4_rgt_amt_b[4], ex4_rgt_amt_b[4], ex4_rgt_amt_b[3], ex4_rgt_amt_b[3],
      ex4_rgt_amt_b[2], ex4_rgt_amt_b[2], ex4_rgt_amt_b[1], ex4_rgt_amt_b[1], ex4_rgt_amt_b[0],
      ex4_rgt_amt_b[0]
    )
    ex4_sum_109_0 <= f_sa3_ex4_s[109..0]
    ex4_sum_162_110 <= f_sa3_ex4_s[162..110]
    ex4_sum <= cat(ex4_sum_162_110, ex4_sum_109_0)
    act_spare_unused_0_0 <= act_lat_dout[0]
    act_spare_unused_1_1 <= act_lat_dout[1]
    act_spare_unused_2_2 <= act_lat_dout[4]
    act_spare_unused_3_3 <= act_lat_dout[5]
    act_spare_unused <= cat(act_spare_unused_3_3, act_spare_unused_2_2, act_spare_unused_1_1, act_spare_unused_0_0)
    ex5_lza_dcd64_cp1_0_0 <= ex5_dcd_lat_qb[3]
    ex5_lza_dcd64_cp1_1_1 <= ex5_dcd_lat_qb[5]
    ex5_lza_dcd64_cp1_2_2 <= ex5_dcd_lat_qb[8]
    ex5_lza_dcd64_cp1 <= cat(ex5_lza_dcd64_cp1_2_2, ex5_lza_dcd64_cp1_1_1, ex5_lza_dcd64_cp1_0_0)
    ex5_lza_dcd64_cp2_0_0 <= ex5_dcd_lat_qb[4]
    ex5_lza_dcd64_cp2_1_1 <= ex5_dcd_lat_qb[7]
    ex5_lza_dcd64_cp2 <= cat(ex5_lza_dcd64_cp2_1_1, ex5_lza_dcd64_cp2_0_0)
    ex5_amt_eov_0_0 <= ex5_amt_lat_qb[0]
    ex5_amt_eov_1_1 <= ex5_amt_lat_qb[2]
    ex5_amt_eov_2_2 <= ex5_amt_lat_qb[4]
    ex5_amt_eov_3_3 <= ex5_amt_lat_qb[6]
    ex5_amt_eov_4_4 <= ex5_amt_lat_qb[8]
    ex5_amt_eov_5_5 <= ex5_amt_lat_qb[10]
    ex5_amt_eov_6_6 <= ex5_amt_lat_qb[12]
    ex5_amt_eov_7_7 <= ex5_amt_lat_qb[14]
    ex5_amt_eov <= cat(
      ex5_amt_eov_7_7, ex5_amt_eov_6_6, ex5_amt_eov_5_5, ex5_amt_eov_4_4, ex5_amt_eov_3_3,
      ex5_amt_eov_2_2, ex5_amt_eov_1_1, ex5_amt_eov_0_0
    )
    ex5_amt_0_0 <= ex5_amt_lat_qb[1]
    ex5_amt_1_1 <= ex5_amt_lat_qb[3]
    ex5_amt_2_2 <= ex5_amt_lat_qb[5]
    ex5_amt_3_3 <= ex5_amt_lat_qb[7]
    ex5_amt_4_4 <= ex5_amt_lat_qb[9]
    ex5_amt_5_5 <= ex5_amt_lat_qb[11]
    ex5_amt_6_6 <= ex5_amt_lat_qb[13]
    ex5_amt_7_7 <= ex5_amt_lat_qb[15]
    ex5_amt <= cat(
      ex5_amt_7_7, ex5_amt_6_6, ex5_amt_5_5, ex5_amt_4_4, ex5_amt_3_3, ex5_amt_2_2, ex5_amt_1_1,
      ex5_amt_0_0
    )
  end
end
