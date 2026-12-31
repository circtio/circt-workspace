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
# //  Description:  XU Adder
# //
# //*****************************************************************************

# dev/verilog/work/xu_alu_add.v:35 (fixed configuration)
class XuAluAdd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu_alu_add"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :ex1_act
  input :ex2_msb_64b_sel
  input :dec_alu_ex1_add_rs1_inv, width: 8
  input :dec_alu_ex2_add_ci
  input :ex2_rs1, width: 64
  input :ex2_rs2, width: 64
  output :ex2_add_rt, width: 64
  output :ex2_add_ovf
  output :ex2_add_ca

  wire :ex2_rs1_inv_b_q, width: 64
  wire :ex1_rs1_inv, width: 64
  wire :siv, width: 64
  wire :sov, width: 64
  wire :ex1_rs0_inv_lclk
  wire :ex1_rs0_inv_d1clk
  wire :ex1_rs0_inv_d2clk
  wire :ex2_rs1_b, width: 64
  wire :ex2_rs2_b, width: 64
  wire :ex2_x_b, width: 64
  wire :ex2_y, width: 64
  wire :ex2_y_b, width: 64
  wire :ex2_aop_00
  wire :ex2_aop_32
  wire :ex2_bop_00
  wire :ex2_bop_32
  wire :ex2_sgn00_32
  wire :ex2_sgn11_32
  wire :ex2_sgn00_64
  wire :ex2_sgn11_64
  wire :ex2_cout_32
  wire :ex2_cout_00
  wire :ex2_ovf32_00_b
  wire :ex2_ovf32_11_b
  wire :ex2_ovf64_00_b
  wire :ex2_ovf64_11_b
  wire :ex2_add_rslt, width: 64
  wire :ex2_rs1_inv_q, width: 64
  wire :ex1_rs0_inv_b_latch_scanout, width: 64
  wire :ex1_rs1_inv_0_0
  wire :ex1_rs1_inv_1_1
  wire :ex1_rs1_inv_2_2
  wire :ex1_rs1_inv_3_3
  wire :ex1_rs1_inv_4_4
  wire :ex1_rs1_inv_5_5
  wire :ex1_rs1_inv_6_6
  wire :ex1_rs1_inv_7_7
  wire :ex1_rs1_inv_8_8
  wire :ex1_rs1_inv_9_9
  wire :ex1_rs1_inv_10_10
  wire :ex1_rs1_inv_11_11
  wire :ex1_rs1_inv_12_12
  wire :ex1_rs1_inv_13_13
  wire :ex1_rs1_inv_14_14
  wire :ex1_rs1_inv_15_15
  wire :ex1_rs1_inv_16_16
  wire :ex1_rs1_inv_17_17
  wire :ex1_rs1_inv_18_18
  wire :ex1_rs1_inv_19_19
  wire :ex1_rs1_inv_20_20
  wire :ex1_rs1_inv_21_21
  wire :ex1_rs1_inv_22_22
  wire :ex1_rs1_inv_23_23
  wire :ex1_rs1_inv_24_24
  wire :ex1_rs1_inv_25_25
  wire :ex1_rs1_inv_26_26
  wire :ex1_rs1_inv_27_27
  wire :ex1_rs1_inv_28_28
  wire :ex1_rs1_inv_29_29
  wire :ex1_rs1_inv_30_30
  wire :ex1_rs1_inv_31_31
  wire :ex1_rs1_inv_32_32
  wire :ex1_rs1_inv_33_33
  wire :ex1_rs1_inv_34_34
  wire :ex1_rs1_inv_35_35
  wire :ex1_rs1_inv_36_36
  wire :ex1_rs1_inv_37_37
  wire :ex1_rs1_inv_38_38
  wire :ex1_rs1_inv_39_39
  wire :ex1_rs1_inv_40_40
  wire :ex1_rs1_inv_41_41
  wire :ex1_rs1_inv_42_42
  wire :ex1_rs1_inv_43_43
  wire :ex1_rs1_inv_44_44
  wire :ex1_rs1_inv_45_45
  wire :ex1_rs1_inv_46_46
  wire :ex1_rs1_inv_47_47
  wire :ex1_rs1_inv_48_48
  wire :ex1_rs1_inv_49_49
  wire :ex1_rs1_inv_50_50
  wire :ex1_rs1_inv_51_51
  wire :ex1_rs1_inv_52_52
  wire :ex1_rs1_inv_53_53
  wire :ex1_rs1_inv_54_54
  wire :ex1_rs1_inv_55_55
  wire :ex1_rs1_inv_56_56
  wire :ex1_rs1_inv_57_57
  wire :ex1_rs1_inv_58_58
  wire :ex1_rs1_inv_59_59
  wire :ex1_rs1_inv_60_60
  wire :ex1_rs1_inv_61_61
  wire :ex1_rs1_inv_62_62
  wire :ex1_rs1_inv_63_63

  instance :csa, TriStAdd
  port :ex2_x_b => [:csa, :x_b]
  port :ex2_y_b => [:csa, :y_b]
  port :dec_alu_ex2_add_ci => [:csa, :ci]
  port [:csa, :sum] => :ex2_add_rslt
  port [:csa, :cout_32] => :ex2_cout_32
  port [:csa, :cout_0] => :ex2_cout_00

  instance :ex1_rs0_inv_lcb, TriLcbnd
  port :vdd => [:ex1_rs0_inv_lcb, :vd]
  port :gnd => [:ex1_rs0_inv_lcb, :gd]
  port :ex1_act => [:ex1_rs0_inv_lcb, :act]
  port :delay_lclkr_dc => [:ex1_rs0_inv_lcb, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_rs0_inv_lcb, :mpw1_b]
  port :mpw2_dc_b => [:ex1_rs0_inv_lcb, :mpw2_b]
  port :clk => [:ex1_rs0_inv_lcb, :clk]
  port :rst => [:ex1_rs0_inv_lcb, :rst]
  port :func_sl_force => [:ex1_rs0_inv_lcb, :force_t]
  port :sg_0 => [:ex1_rs0_inv_lcb, :sg]
  port :func_sl_thold_0_b => [:ex1_rs0_inv_lcb, :thold_b]
  port [:ex1_rs0_inv_lcb, :d1clk] => :ex1_rs0_inv_d1clk
  port [:ex1_rs0_inv_lcb, :d2clk] => :ex1_rs0_inv_d2clk
  port [:ex1_rs0_inv_lcb, :lclk] => :ex1_rs0_inv_lclk

  instance :ex1_rs0_inv_b_latch, TriInvNlats291
  port :vdd => [:ex1_rs0_inv_b_latch, :vd]
  port :gnd => [:ex1_rs0_inv_b_latch, :gd]
  port :clk => [:ex1_rs0_inv_b_latch, :clk]
  port :rst => [:ex1_rs0_inv_b_latch, :rst]
  port :ex1_rs0_inv_d1clk => [:ex1_rs0_inv_b_latch, :d1clk]
  port :ex1_rs0_inv_d2clk => [:ex1_rs0_inv_b_latch, :d2clk]
  port :siv => [:ex1_rs0_inv_b_latch, :scanin]
  port [:ex1_rs0_inv_b_latch, :scanout] => :ex1_rs0_inv_b_latch_scanout
  port :ex1_rs1_inv => [:ex1_rs0_inv_b_latch, :d]
  port [:ex1_rs0_inv_b_latch, :qb] => :ex2_rs1_inv_b_q

  behavior do
    ex2_rs1_inv_q <= (~ex2_rs1_inv_b_q)
    ex2_rs1_b <= (~ex2_rs1)
    ex2_rs2_b <= (~ex2_rs2)
    ex2_x_b <= (ex2_rs1_b ^ ex2_rs1_inv_q)
    ex2_y <= (~ex2_rs2_b)
    ex2_y_b <= (~ex2_y)
    ex2_aop_00 <= (~ex2_x_b[63])
    ex2_aop_32 <= (~ex2_x_b[31])
    ex2_bop_00 <= (~ex2_y_b[63])
    ex2_bop_32 <= (~ex2_y_b[31])
    ex2_add_rt <= ex2_add_rslt
    ex2_sgn00_32 <= (((~ex2_msb_64b_sel) & (~ex2_aop_32)) & (~ex2_bop_32))
    ex2_sgn11_32 <= (((~ex2_msb_64b_sel) & ex2_aop_32) & ex2_bop_32)
    ex2_sgn00_64 <= ((ex2_msb_64b_sel & (~ex2_aop_00)) & (~ex2_bop_00))
    ex2_sgn11_64 <= ((ex2_msb_64b_sel & ex2_aop_00) & ex2_bop_00)
    ex2_ovf32_00_b <= (~(ex2_add_rslt[31] & ex2_sgn00_32))
    ex2_ovf32_11_b <= (~((~ex2_add_rslt[31]) & ex2_sgn11_32))
    ex2_ovf64_00_b <= (~(ex2_add_rslt[63] & ex2_sgn00_64))
    ex2_ovf64_11_b <= (~((~ex2_add_rslt[63]) & ex2_sgn11_64))
    ex2_add_ovf <= (~(((ex2_ovf64_00_b & ex2_ovf64_11_b) & ex2_ovf32_00_b) & ex2_ovf32_11_b))
    ex2_add_ca <= mux((ex2_msb_64b_sel == lit(1, width: 1)), ex2_cout_00, ex2_cout_32)
    siv <= cat(sov[62..0], scan_in)
    scan_out <= sov[63]
    sov <= ex1_rs0_inv_b_latch_scanout
    ex1_rs1_inv_0_0 <= dec_alu_ex1_add_rs1_inv[0]
    ex1_rs1_inv_1_1 <= dec_alu_ex1_add_rs1_inv[1]
    ex1_rs1_inv_2_2 <= dec_alu_ex1_add_rs1_inv[2]
    ex1_rs1_inv_3_3 <= dec_alu_ex1_add_rs1_inv[3]
    ex1_rs1_inv_4_4 <= dec_alu_ex1_add_rs1_inv[4]
    ex1_rs1_inv_5_5 <= dec_alu_ex1_add_rs1_inv[5]
    ex1_rs1_inv_6_6 <= dec_alu_ex1_add_rs1_inv[6]
    ex1_rs1_inv_7_7 <= dec_alu_ex1_add_rs1_inv[7]
    ex1_rs1_inv_8_8 <= dec_alu_ex1_add_rs1_inv[0]
    ex1_rs1_inv_9_9 <= dec_alu_ex1_add_rs1_inv[1]
    ex1_rs1_inv_10_10 <= dec_alu_ex1_add_rs1_inv[2]
    ex1_rs1_inv_11_11 <= dec_alu_ex1_add_rs1_inv[3]
    ex1_rs1_inv_12_12 <= dec_alu_ex1_add_rs1_inv[4]
    ex1_rs1_inv_13_13 <= dec_alu_ex1_add_rs1_inv[5]
    ex1_rs1_inv_14_14 <= dec_alu_ex1_add_rs1_inv[6]
    ex1_rs1_inv_15_15 <= dec_alu_ex1_add_rs1_inv[7]
    ex1_rs1_inv_16_16 <= dec_alu_ex1_add_rs1_inv[0]
    ex1_rs1_inv_17_17 <= dec_alu_ex1_add_rs1_inv[1]
    ex1_rs1_inv_18_18 <= dec_alu_ex1_add_rs1_inv[2]
    ex1_rs1_inv_19_19 <= dec_alu_ex1_add_rs1_inv[3]
    ex1_rs1_inv_20_20 <= dec_alu_ex1_add_rs1_inv[4]
    ex1_rs1_inv_21_21 <= dec_alu_ex1_add_rs1_inv[5]
    ex1_rs1_inv_22_22 <= dec_alu_ex1_add_rs1_inv[6]
    ex1_rs1_inv_23_23 <= dec_alu_ex1_add_rs1_inv[7]
    ex1_rs1_inv_24_24 <= dec_alu_ex1_add_rs1_inv[0]
    ex1_rs1_inv_25_25 <= dec_alu_ex1_add_rs1_inv[1]
    ex1_rs1_inv_26_26 <= dec_alu_ex1_add_rs1_inv[2]
    ex1_rs1_inv_27_27 <= dec_alu_ex1_add_rs1_inv[3]
    ex1_rs1_inv_28_28 <= dec_alu_ex1_add_rs1_inv[4]
    ex1_rs1_inv_29_29 <= dec_alu_ex1_add_rs1_inv[5]
    ex1_rs1_inv_30_30 <= dec_alu_ex1_add_rs1_inv[6]
    ex1_rs1_inv_31_31 <= dec_alu_ex1_add_rs1_inv[7]
    ex1_rs1_inv_32_32 <= dec_alu_ex1_add_rs1_inv[0]
    ex1_rs1_inv_33_33 <= dec_alu_ex1_add_rs1_inv[1]
    ex1_rs1_inv_34_34 <= dec_alu_ex1_add_rs1_inv[2]
    ex1_rs1_inv_35_35 <= dec_alu_ex1_add_rs1_inv[3]
    ex1_rs1_inv_36_36 <= dec_alu_ex1_add_rs1_inv[4]
    ex1_rs1_inv_37_37 <= dec_alu_ex1_add_rs1_inv[5]
    ex1_rs1_inv_38_38 <= dec_alu_ex1_add_rs1_inv[6]
    ex1_rs1_inv_39_39 <= dec_alu_ex1_add_rs1_inv[7]
    ex1_rs1_inv_40_40 <= dec_alu_ex1_add_rs1_inv[0]
    ex1_rs1_inv_41_41 <= dec_alu_ex1_add_rs1_inv[1]
    ex1_rs1_inv_42_42 <= dec_alu_ex1_add_rs1_inv[2]
    ex1_rs1_inv_43_43 <= dec_alu_ex1_add_rs1_inv[3]
    ex1_rs1_inv_44_44 <= dec_alu_ex1_add_rs1_inv[4]
    ex1_rs1_inv_45_45 <= dec_alu_ex1_add_rs1_inv[5]
    ex1_rs1_inv_46_46 <= dec_alu_ex1_add_rs1_inv[6]
    ex1_rs1_inv_47_47 <= dec_alu_ex1_add_rs1_inv[7]
    ex1_rs1_inv_48_48 <= dec_alu_ex1_add_rs1_inv[0]
    ex1_rs1_inv_49_49 <= dec_alu_ex1_add_rs1_inv[1]
    ex1_rs1_inv_50_50 <= dec_alu_ex1_add_rs1_inv[2]
    ex1_rs1_inv_51_51 <= dec_alu_ex1_add_rs1_inv[3]
    ex1_rs1_inv_52_52 <= dec_alu_ex1_add_rs1_inv[4]
    ex1_rs1_inv_53_53 <= dec_alu_ex1_add_rs1_inv[5]
    ex1_rs1_inv_54_54 <= dec_alu_ex1_add_rs1_inv[6]
    ex1_rs1_inv_55_55 <= dec_alu_ex1_add_rs1_inv[7]
    ex1_rs1_inv_56_56 <= dec_alu_ex1_add_rs1_inv[0]
    ex1_rs1_inv_57_57 <= dec_alu_ex1_add_rs1_inv[1]
    ex1_rs1_inv_58_58 <= dec_alu_ex1_add_rs1_inv[2]
    ex1_rs1_inv_59_59 <= dec_alu_ex1_add_rs1_inv[3]
    ex1_rs1_inv_60_60 <= dec_alu_ex1_add_rs1_inv[4]
    ex1_rs1_inv_61_61 <= dec_alu_ex1_add_rs1_inv[5]
    ex1_rs1_inv_62_62 <= dec_alu_ex1_add_rs1_inv[6]
    ex1_rs1_inv_63_63 <= dec_alu_ex1_add_rs1_inv[7]
    ex1_rs1_inv <= cat(
      ex1_rs1_inv_63_63, ex1_rs1_inv_62_62, ex1_rs1_inv_61_61, ex1_rs1_inv_60_60, ex1_rs1_inv_59_59,
      ex1_rs1_inv_58_58, ex1_rs1_inv_57_57, ex1_rs1_inv_56_56, ex1_rs1_inv_55_55, ex1_rs1_inv_54_54,
      ex1_rs1_inv_53_53, ex1_rs1_inv_52_52, ex1_rs1_inv_51_51, ex1_rs1_inv_50_50, ex1_rs1_inv_49_49,
      ex1_rs1_inv_48_48, ex1_rs1_inv_47_47, ex1_rs1_inv_46_46, ex1_rs1_inv_45_45, ex1_rs1_inv_44_44,
      ex1_rs1_inv_43_43, ex1_rs1_inv_42_42, ex1_rs1_inv_41_41, ex1_rs1_inv_40_40, ex1_rs1_inv_39_39,
      ex1_rs1_inv_38_38, ex1_rs1_inv_37_37, ex1_rs1_inv_36_36, ex1_rs1_inv_35_35, ex1_rs1_inv_34_34,
      ex1_rs1_inv_33_33, ex1_rs1_inv_32_32, ex1_rs1_inv_31_31, ex1_rs1_inv_30_30, ex1_rs1_inv_29_29,
      ex1_rs1_inv_28_28, ex1_rs1_inv_27_27, ex1_rs1_inv_26_26, ex1_rs1_inv_25_25, ex1_rs1_inv_24_24,
      ex1_rs1_inv_23_23, ex1_rs1_inv_22_22, ex1_rs1_inv_21_21, ex1_rs1_inv_20_20, ex1_rs1_inv_19_19,
      ex1_rs1_inv_18_18, ex1_rs1_inv_17_17, ex1_rs1_inv_16_16, ex1_rs1_inv_15_15, ex1_rs1_inv_14_14,
      ex1_rs1_inv_13_13, ex1_rs1_inv_12_12, ex1_rs1_inv_11_11, ex1_rs1_inv_10_10, ex1_rs1_inv_9_9,
      ex1_rs1_inv_8_8, ex1_rs1_inv_7_7, ex1_rs1_inv_6_6, ex1_rs1_inv_5_5, ex1_rs1_inv_4_4,
      ex1_rs1_inv_3_3, ex1_rs1_inv_2_2, ex1_rs1_inv_1_1, ex1_rs1_inv_0_0
    )
  end
end
