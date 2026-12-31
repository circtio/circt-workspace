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

# dev/verilog/trilib/tri_fu_mul.v:33 (fixed configuration)
class TriFuMul < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_fu_mul"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_mul_si
  output :f_mul_so
  input :ex2_act
  input :f_fmt_ex2_a_frac, width: 53
  input :f_fmt_ex2_a_frac_17
  input :f_fmt_ex2_a_frac_35
  input :f_fmt_ex2_c_frac, width: 54
  output :f_mul_ex3_sum, width: 108
  output :f_mul_ex3_car, width: 108

  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :sg_0
  wire :spare_unused, width: 4
  wire :act_so, width: 4
  wire :act_si, width: 4
  wire :m92_0_so
  wire :m92_1_so
  wire :m92_2_so
  wire :pp3_05, width: 73
  wire :pp3_04, width: 74
  wire :pp3_03, width: 73
  wire :pp3_02, width: 74
  wire :pp3_01, width: 73
  wire :pp3_00, width: 73
  wire :hot_one_msb_unused
  wire :hot_one_74
  wire :hot_one_92
  wire :xtd_unused
  wire :pp5_00, width: 108
  wire :pp5_01, width: 108
  wire :act_lat_d_mode
  wire :act_lat_din, width: 4
  wire :act_lat_dout, width: 4
  wire :m92_2_a_frac, width: 19
  wire :m92_2_sum92, width: 73
  wire :m92_2_car92, width: 74
  wire :m92_1_a_frac, width: 19
  wire :m92_1_sum92, width: 73
  wire :m92_1_car92, width: 74
  wire :m92_0_a_frac, width: 19
  wire :m92_0_sum92, width: 73
  wire :m92_0_car92, width: 74
  wire :m62_sum62, width: 108
  wire :m62_car62, width: 108
  wire :spare_unused_0_0
  wire :spare_unused_1_1
  wire :spare_unused_2_2
  wire :spare_unused_3_3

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
  port :delay_lclkr => [:act_lat, :delay_lclkr]
  port :mpw1_b => [:act_lat, :mpw1_b]
  port :mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_so
  port [:act_lat, :dout] => :act_lat_dout

  instance :m92_2, TriFuMul92
  port :vdd => [:m92_2, :vdd]
  port :gnd => [:m92_2, :gnd]
  port :clk => [:m92_2, :clk]
  port :rst => [:m92_2, :rst]
  port :f_mul_si => [:m92_2, :si]
  port [:m92_2, :so] => :m92_0_so
  port :ex2_act => [:m92_2, :ex2_act]
  port :delay_lclkr => [:m92_2, :lcb_delay_lclkr]
  port :mpw1_b => [:m92_2, :lcb_mpw1_b]
  port :mpw2_b => [:m92_2, :lcb_mpw2_b]
  port :thold_0_b => [:m92_2, :thold_b]
  port :force_t => [:m92_2, :force_t]
  port :sg_0 => [:m92_2, :lcb_sg]
  port :f_fmt_ex2_c_frac => [:m92_2, :c_frac]
  port :m92_2_a_frac => [:m92_2, :a_frac]
  port [:m92_2, :hot_one_out] => :hot_one_92
  port [:m92_2, :sum92] => :m92_2_sum92
  port [:m92_2, :car92] => :m92_2_car92

  instance :m92_1, TriFuMul92402
  port :vdd => [:m92_1, :vdd]
  port :gnd => [:m92_1, :gnd]
  port :clk => [:m92_1, :clk]
  port :rst => [:m92_1, :rst]
  port :m92_0_so => [:m92_1, :si]
  port [:m92_1, :so] => :m92_1_so
  port :ex2_act => [:m92_1, :ex2_act]
  port :delay_lclkr => [:m92_1, :lcb_delay_lclkr]
  port :mpw1_b => [:m92_1, :lcb_mpw1_b]
  port :mpw2_b => [:m92_1, :lcb_mpw2_b]
  port :thold_0_b => [:m92_1, :thold_b]
  port :force_t => [:m92_1, :force_t]
  port :sg_0 => [:m92_1, :lcb_sg]
  port :f_fmt_ex2_c_frac => [:m92_1, :c_frac]
  port :m92_1_a_frac => [:m92_1, :a_frac]
  port [:m92_1, :hot_one_out] => :hot_one_74
  port [:m92_1, :sum92] => :m92_1_sum92
  port [:m92_1, :car92] => :m92_1_car92

  instance :m92_0, TriFuMul92403
  port :vdd => [:m92_0, :vdd]
  port :gnd => [:m92_0, :gnd]
  port :clk => [:m92_0, :clk]
  port :rst => [:m92_0, :rst]
  port :m92_1_so => [:m92_0, :si]
  port [:m92_0, :so] => :m92_2_so
  port :ex2_act => [:m92_0, :ex2_act]
  port :delay_lclkr => [:m92_0, :lcb_delay_lclkr]
  port :mpw1_b => [:m92_0, :lcb_mpw1_b]
  port :mpw2_b => [:m92_0, :lcb_mpw2_b]
  port :thold_0_b => [:m92_0, :thold_b]
  port :force_t => [:m92_0, :force_t]
  port :sg_0 => [:m92_0, :lcb_sg]
  port :f_fmt_ex2_c_frac => [:m92_0, :c_frac]
  port :m92_0_a_frac => [:m92_0, :a_frac]
  port [:m92_0, :hot_one_out] => :hot_one_msb_unused
  port [:m92_0, :sum92] => :m92_0_sum92
  port [:m92_0, :car92] => :m92_0_car92

  instance :m62, TriFuMul62
  port :vdd => [:m62, :vdd]
  port :gnd => [:m62, :gnd]
  port :hot_one_92 => [:m62, :hot_one_92]
  port :hot_one_74 => [:m62, :hot_one_74]
  port :pp3_05 => [:m62, :pp3_05]
  port :pp3_04 => [:m62, :pp3_04]
  port :pp3_03 => [:m62, :pp3_03]
  port :pp3_02 => [:m62, :pp3_02]
  port :pp3_01 => [:m62, :pp3_01]
  port :pp3_00 => [:m62, :pp3_00]
  port [:m62, :sum62] => :m62_sum62
  port [:m62, :car62] => :m62_car62

  behavior do
    act_si <= cat(act_so[2..0], m92_2_so)
    f_mul_so <= act_so[3]
    f_mul_ex3_sum <= pp5_01
    f_mul_ex3_car <= pp5_00
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_din <= cat(spare_unused_3_3, spare_unused_2_2, spare_unused_1_1, spare_unused_0_0)
    m92_2_a_frac <= cat(f_fmt_ex2_a_frac[17..0], lit(0, width: 1))
    pp3_05 <= m92_2_sum92
    pp3_04 <= m92_2_car92
    m92_1_a_frac <= cat(f_fmt_ex2_a_frac[35..18], f_fmt_ex2_a_frac_35)
    pp3_03 <= m92_1_sum92
    pp3_02 <= m92_1_car92
    m92_0_a_frac <= cat(lit(0, width: 1), f_fmt_ex2_a_frac[52..36], f_fmt_ex2_a_frac_17)
    pp3_01 <= m92_0_sum92
    pp3_00 <= m92_0_car92[72..0]
    xtd_unused <= m92_0_car92[73]
    pp5_01 <= m62_sum62
    pp5_00 <= m62_car62
    spare_unused_0_0 <= act_lat_dout[0]
    spare_unused_1_1 <= act_lat_dout[1]
    spare_unused_2_2 <= act_lat_dout[2]
    spare_unused_3_3 <= act_lat_dout[3]
    spare_unused <= cat(spare_unused_3_3, spare_unused_2_2, spare_unused_1_1, spare_unused_0_0)
  end
end
