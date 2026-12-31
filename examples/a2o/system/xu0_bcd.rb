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
# //*****************************************************************************
# //  Description:  XU BCD Assist Instructions
# //
# //*****************************************************************************

# dev/verilog/work/xu0_bcd.v:37 (fixed configuration)
class Xu0Bcd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu0_bcd"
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
  input :dec_bcd_ex1_val
  input :dec_bcd_ex1_is_addg6s
  input :dec_bcd_ex1_is_cdtbcd
  input :byp_bcd_ex2_rs1, width: 64
  input :byp_bcd_ex2_rs2, width: 64
  output :bcd_byp_ex3_rt, width: 64
  output :bcd_byp_ex3_done

  wire :ex2_val_q
  wire :ex2_is_addg6s_q
  wire :ex2_is_cdtbcd_q
  wire :ex3_bcd_rt_q, width: 64
  wire :ex2_bcd_rt, width: 64
  wire :ex3_val_q
  wire :siv, width: 68
  wire :sov, width: 68
  wire :g0, width: 64
  wire :g1, width: 64
  wire :g2, width: 64
  wire :g3, width: 64
  wire :g4, width: 64
  wire :g5, width: 64
  wire :g6, width: 64
  wire :p0, width: 63
  wire :p1, width: 62
  wire :p2, width: 60
  wire :p3, width: 56
  wire :p4, width: 48
  wire :p5, width: 32
  wire :ex2_bcdtd_rt, width: 64
  wire :ex2_dtbcd_rt, width: 64
  wire :ex2_sixes_rt, width: 64
  wire :unused
  wire :bcdtd00_a, width: 12
  wire :bcdtd00_y, width: 10
  wire :bcdtd01_a, width: 12
  wire :bcdtd01_y, width: 10
  wire :bcdtd10_a, width: 12
  wire :bcdtd10_y, width: 10
  wire :bcdtd11_a, width: 12
  wire :bcdtd11_y, width: 10
  wire :dtbcd00_a, width: 10
  wire :dtbcd00_y, width: 12
  wire :dtbcd01_a, width: 10
  wire :dtbcd01_y, width: 12
  wire :dtbcd10_a, width: 10
  wire :dtbcd10_y, width: 12
  wire :dtbcd11_a, width: 10
  wire :dtbcd11_y, width: 12
  wire :ex2_val_latch_act
  wire :ex2_val_latch_scin
  wire :ex2_val_latch_scout
  wire :ex2_is_addg6s_latch_scin
  wire :ex2_is_addg6s_latch_scout
  wire :ex2_is_cdtbcd_latch_scin
  wire :ex2_is_cdtbcd_latch_scout
  wire :ex3_bcd_rt_latch_scin, width: 64
  wire :ex3_bcd_rt_latch_scout, width: 64
  wire :ex3_val_latch_act
  wire :ex3_val_latch_scin
  wire :ex3_val_latch_scout
  wire :g1_0_0
  wire :g1_63_1, width: 63
  wire :g2_1_0, width: 2
  wire :g2_63_2, width: 62
  wire :g3_3_0, width: 4
  wire :g3_63_4, width: 60
  wire :g4_7_0, width: 8
  wire :g4_63_8, width: 56
  wire :g5_15_0, width: 16
  wire :g5_63_16, width: 48
  wire :g6_31_0, width: 32
  wire :g6_63_32, width: 32
  wire :ex2_sixes_rt_3_0, width: 4
  wire :ex2_sixes_rt_7_4, width: 4
  wire :ex2_sixes_rt_11_8, width: 4
  wire :ex2_sixes_rt_15_12, width: 4
  wire :ex2_sixes_rt_19_16, width: 4
  wire :ex2_sixes_rt_23_20, width: 4
  wire :ex2_sixes_rt_27_24, width: 4
  wire :ex2_sixes_rt_31_28, width: 4
  wire :ex2_sixes_rt_35_32, width: 4
  wire :ex2_sixes_rt_39_36, width: 4
  wire :ex2_sixes_rt_43_40, width: 4
  wire :ex2_sixes_rt_47_44, width: 4
  wire :ex2_sixes_rt_51_48, width: 4
  wire :ex2_sixes_rt_55_52, width: 4
  wire :ex2_sixes_rt_59_56, width: 4
  wire :ex2_sixes_rt_63_60, width: 4

  instance :bcdtd00, Xu0BcdBcdtd
  port :bcdtd00_a => [:bcdtd00, :a]
  port [:bcdtd00, :y] => :bcdtd00_y

  instance :bcdtd01, Xu0BcdBcdtd
  port :bcdtd01_a => [:bcdtd01, :a]
  port [:bcdtd01, :y] => :bcdtd01_y

  instance :bcdtd10, Xu0BcdBcdtd
  port :bcdtd10_a => [:bcdtd10, :a]
  port [:bcdtd10, :y] => :bcdtd10_y

  instance :bcdtd11, Xu0BcdBcdtd
  port :bcdtd11_a => [:bcdtd11, :a]
  port [:bcdtd11, :y] => :bcdtd11_y

  instance :dtbcd00, Xu0BcdDtbcd
  port :dtbcd00_a => [:dtbcd00, :a]
  port [:dtbcd00, :y] => :dtbcd00_y

  instance :dtbcd01, Xu0BcdDtbcd
  port :dtbcd01_a => [:dtbcd01, :a]
  port [:dtbcd01, :y] => :dtbcd01_y

  instance :dtbcd10, Xu0BcdDtbcd
  port :dtbcd10_a => [:dtbcd10, :a]
  port [:dtbcd10, :y] => :dtbcd10_y

  instance :dtbcd11, Xu0BcdDtbcd
  port :dtbcd11_a => [:dtbcd11, :a]
  port [:dtbcd11, :y] => :dtbcd11_y

  instance :ex2_val_latch, TriRlmlatchP
  port :vdd => [:ex2_val_latch, :vd]
  port :gnd => [:ex2_val_latch, :gd]
  port :clk => [:ex2_val_latch, :clk]
  port :rst => [:ex2_val_latch, :rst]
  port :ex2_val_latch_act => [:ex2_val_latch, :act]
  port :func_sl_force => [:ex2_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_val_latch, :thold_b]
  port :d_mode_dc => [:ex2_val_latch, :d_mode]
  port :sg_0 => [:ex2_val_latch, :sg]
  port :delay_lclkr_dc => [:ex2_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_val_latch, :mpw2_b]
  port :ex2_val_latch_scin => [:ex2_val_latch, :scin]
  port :dec_bcd_ex1_val => [:ex2_val_latch, :din]
  port [:ex2_val_latch, :scout] => :ex2_val_latch_scout
  port [:ex2_val_latch, :dout] => :ex2_val_q

  instance :ex2_is_addg6s_latch, TriRlmlatchP
  port :vdd => [:ex2_is_addg6s_latch, :vd]
  port :gnd => [:ex2_is_addg6s_latch, :gd]
  port :clk => [:ex2_is_addg6s_latch, :clk]
  port :rst => [:ex2_is_addg6s_latch, :rst]
  port :dec_bcd_ex1_val => [:ex2_is_addg6s_latch, :act]
  port :func_sl_force => [:ex2_is_addg6s_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_addg6s_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_addg6s_latch, :d_mode]
  port :sg_0 => [:ex2_is_addg6s_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_addg6s_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_addg6s_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_addg6s_latch, :mpw2_b]
  port :ex2_is_addg6s_latch_scin => [:ex2_is_addg6s_latch, :scin]
  port :dec_bcd_ex1_is_addg6s => [:ex2_is_addg6s_latch, :din]
  port [:ex2_is_addg6s_latch, :scout] => :ex2_is_addg6s_latch_scout
  port [:ex2_is_addg6s_latch, :dout] => :ex2_is_addg6s_q

  instance :ex2_is_cdtbcd_latch, TriRlmlatchP
  port :vdd => [:ex2_is_cdtbcd_latch, :vd]
  port :gnd => [:ex2_is_cdtbcd_latch, :gd]
  port :clk => [:ex2_is_cdtbcd_latch, :clk]
  port :rst => [:ex2_is_cdtbcd_latch, :rst]
  port :dec_bcd_ex1_val => [:ex2_is_cdtbcd_latch, :act]
  port :func_sl_force => [:ex2_is_cdtbcd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_cdtbcd_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_cdtbcd_latch, :d_mode]
  port :sg_0 => [:ex2_is_cdtbcd_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_cdtbcd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_cdtbcd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_cdtbcd_latch, :mpw2_b]
  port :ex2_is_cdtbcd_latch_scin => [:ex2_is_cdtbcd_latch, :scin]
  port :dec_bcd_ex1_is_cdtbcd => [:ex2_is_cdtbcd_latch, :din]
  port [:ex2_is_cdtbcd_latch, :scout] => :ex2_is_cdtbcd_latch_scout
  port [:ex2_is_cdtbcd_latch, :dout] => :ex2_is_cdtbcd_q

  instance :ex3_bcd_rt_latch, TriRlmregP
  port :vdd => [:ex3_bcd_rt_latch, :vd]
  port :gnd => [:ex3_bcd_rt_latch, :gd]
  port :clk => [:ex3_bcd_rt_latch, :clk]
  port :rst => [:ex3_bcd_rt_latch, :rst]
  port :ex2_val_q => [:ex3_bcd_rt_latch, :act]
  port :func_sl_force => [:ex3_bcd_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_bcd_rt_latch, :thold_b]
  port :d_mode_dc => [:ex3_bcd_rt_latch, :d_mode]
  port :sg_0 => [:ex3_bcd_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex3_bcd_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_bcd_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_bcd_rt_latch, :mpw2_b]
  port :ex3_bcd_rt_latch_scin => [:ex3_bcd_rt_latch, :scin]
  port :ex2_bcd_rt => [:ex3_bcd_rt_latch, :din]
  port [:ex3_bcd_rt_latch, :scout] => :ex3_bcd_rt_latch_scout
  port [:ex3_bcd_rt_latch, :dout] => :ex3_bcd_rt_q

  instance :ex3_val_latch, TriRlmlatchP
  port :vdd => [:ex3_val_latch, :vd]
  port :gnd => [:ex3_val_latch, :gd]
  port :clk => [:ex3_val_latch, :clk]
  port :rst => [:ex3_val_latch, :rst]
  port :ex3_val_latch_act => [:ex3_val_latch, :act]
  port :func_sl_force => [:ex3_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_val_latch, :thold_b]
  port :d_mode_dc => [:ex3_val_latch, :d_mode]
  port :sg_0 => [:ex3_val_latch, :sg]
  port :delay_lclkr_dc => [:ex3_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_val_latch, :mpw2_b]
  port :ex3_val_latch_scin => [:ex3_val_latch, :scin]
  port :ex2_val_q => [:ex3_val_latch, :din]
  port [:ex3_val_latch, :scout] => :ex3_val_latch_scout
  port [:ex3_val_latch, :dout] => :ex3_val_q

  behavior do
    p0 <= (byp_bcd_ex2_rs1[63..1] ^ byp_bcd_ex2_rs2[63..1])
    g0 <= (byp_bcd_ex2_rs1 & byp_bcd_ex2_rs2)
    p1 <= (p0[62..1] & p0[61..0])
    p2 <= (p1[61..2] & p1[59..0])
    p3 <= (p2[59..4] & p2[55..0])
    p4 <= (p3[55..8] & p3[47..0])
    p5 <= (p4[47..16] & p4[31..0])
    ex2_bcd_rt <= case_expr(cat(ex2_is_addg6s_q, ex2_is_cdtbcd_q), {
      2 => ex2_sixes_rt,
      1 => ex2_dtbcd_rt
    }, default: ex2_bcdtd_rt, width: 64)
    bcd_byp_ex3_rt <= ex3_bcd_rt_q
    bcd_byp_ex3_done <= ex3_val_q
    _siv_1 = cat(
      ex2_is_addg6s_latch_scout, ex2_is_cdtbcd_latch_scout, ex3_bcd_rt_latch_scout,
      ex3_val_latch_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= ex2_val_latch_scout
    _unused_2 = ((p2[58..56] & g2_63_2[56..54]) | ((p1[60..58] & g1_63_1[59..57]) | ((p0[61..59] & g0[61..59]) | g0[62..60])))
    _unused_3 = ((p5[30..28] & g5_63_16[14..12]) | ((p4[46..44] & g4_63_8[38..36]) | ((p3[54..52] & g3_63_4[50..48]) | _unused_2)))
    _unused_4 = ((p2[54..52] & g2_63_2[52..50]) | ((p1[56..54] & g1_63_1[55..53]) | ((p0[57..55] & g0[57..55]) | g0[58..56])))
    _unused_5 = ((p5[26..24] & g5_63_16[10..8]) | ((p4[42..40] & g4_63_8[34..32]) | ((p3[50..48] & g3_63_4[46..44]) | _unused_4)))
    _unused_6 = ((p2[50..48] & g2_63_2[48..46]) | ((p1[52..50] & g1_63_1[51..49]) | ((p0[53..51] & g0[53..51]) | g0[54..52])))
    _unused_7 = ((p5[22..20] & g5_63_16[6..4]) | ((p4[38..36] & g4_63_8[30..28]) | ((p3[46..44] & g3_63_4[42..40]) | _unused_6)))
    _unused_8 = ((p2[46..44] & g2_63_2[44..42]) | ((p1[48..46] & g1_63_1[47..45]) | ((p0[49..47] & g0[49..47]) | g0[50..48])))
    _unused_9 = ((p5[18..16] & g5_63_16[2..0]) | ((p4[34..32] & g4_63_8[26..24]) | ((p3[42..40] & g3_63_4[38..36]) | _unused_8)))
    _unused_10 = ((p2[42..40] & g2_63_2[40..38]) | ((p1[44..42] & g1_63_1[43..41]) | ((p0[45..43] & g0[45..43]) | g0[46..44])))
    _unused_11 = ((p5[14..12] & g5_15_0[14..12]) | ((p4[30..28] & g4_63_8[22..20]) | ((p3[38..36] & g3_63_4[34..32]) | _unused_10)))
    _unused_12 = ((((reduce_or(_unused_3) | reduce_or(_unused_5)) | reduce_or(_unused_7)) | reduce_or(_unused_9)) | reduce_or(_unused_11))
    _unused_13 = ((p2[38..36] & g2_63_2[36..34]) | ((p1[40..38] & g1_63_1[39..37]) | ((p0[41..39] & g0[41..39]) | g0[42..40])))
    _unused_14 = ((p5[10..8] & g5_15_0[10..8]) | ((p4[26..24] & g4_63_8[18..16]) | ((p3[34..32] & g3_63_4[30..28]) | _unused_13)))
    _unused_15 = ((p2[34..32] & g2_63_2[32..30]) | ((p1[36..34] & g1_63_1[35..33]) | ((p0[37..35] & g0[37..35]) | g0[38..36])))
    _unused_16 = ((p5[6..4] & g5_15_0[6..4]) | ((p4[22..20] & g4_63_8[14..12]) | ((p3[30..28] & g3_63_4[26..24]) | _unused_15)))
    _unused_17 = ((p2[30..28] & g2_63_2[28..26]) | ((p1[32..30] & g1_63_1[31..29]) | ((p0[33..31] & g0[33..31]) | g0[34..32])))
    _unused_18 = ((p5[2..0] & g5_15_0[2..0]) | ((p4[18..16] & g4_63_8[10..8]) | ((p3[26..24] & g3_63_4[22..20]) | _unused_17)))
    _unused_19 = ((((_unused_12 | reduce_or(_unused_14)) | reduce_or(_unused_16)) | reduce_or(_unused_18)) | reduce_or(g5_63_16[14..12]))
    _unused_20 = (((_unused_19 | reduce_or(g5_63_16[10..8])) | reduce_or(g5_63_16[6..4])) | reduce_or(g5_63_16[2..0]))
    _unused_21 = (((_unused_20 | reduce_or(g5_15_0[14..12])) | reduce_or(g5_15_0[10..8])) | reduce_or(g5_15_0[6..4]))
    unused <= (_unused_21 | reduce_or(g5_15_0[2..0]))
    bcdtd00_a <= byp_bcd_ex2_rs1[55..44]
    bcdtd01_a <= byp_bcd_ex2_rs1[43..32]
    bcdtd10_a <= byp_bcd_ex2_rs1[23..12]
    bcdtd11_a <= byp_bcd_ex2_rs1[11..0]
    dtbcd00_a <= byp_bcd_ex2_rs1[51..42]
    dtbcd01_a <= byp_bcd_ex2_rs1[41..32]
    dtbcd10_a <= byp_bcd_ex2_rs1[19..10]
    dtbcd11_a <= byp_bcd_ex2_rs1[9..0]
    ex2_val_latch_act <= lit(1, width: 1)
    ex2_val_latch_scin <= ex2_is_addg6s_latch_scout
    ex2_is_addg6s_latch_scin <= ex2_is_cdtbcd_latch_scout
    ex2_is_cdtbcd_latch_scin <= ex3_bcd_rt_latch_scout[63]
    ex3_bcd_rt_latch_scin <= cat(ex3_bcd_rt_latch_scout[62..0], ex3_val_latch_scout)
    ex3_val_latch_act <= lit(1, width: 1)
    ex3_val_latch_scin <= scan_in
    ex2_bcdtd_rt <= cat(lit(0, width: 12), bcdtd00_y, bcdtd01_y, lit(0, width: 12), bcdtd10_y, bcdtd11_y)
    ex2_dtbcd_rt <= cat(lit(0, width: 8), dtbcd00_y, dtbcd01_y, lit(0, width: 8), dtbcd10_y, dtbcd11_y)
    g1_0_0 <= g0[0]
    g1_63_1 <= ((p0 & g0[62..0]) | g0[63..1])
    g1 <= cat(g1_63_1, g1_0_0)
    g2_1_0 <= cat(((p0[0] & g0[0]) | g0[1]), g1_0_0)
    g2_63_2 <= ((p1 & cat(((p0[60..0] & g0[60..0]) | g0[61..1]), g1_0_0)) | ((p0[62..1] & g0[62..1]) | g0[63..2]))
    g2 <= cat(g2_63_2, g2_1_0)
    g3_3_0 <= cat(
      ((p1[1..0] & cat(((p0[0] & g0[0]) | g0[1]), g1_0_0)) | ((p0[2..1] & g0[2..1]) | g0[3..2])),
      g2_1_0
    )
    _g3_63_4_22 = ((p1[57..0] & cat(((p0[56..0] & g0[56..0]) | g0[57..1]), g1_0_0)) | ((p0[58..1] & g0[58..1]) | g0[59..2]))
    g3_63_4 <= ((p2 & cat(_g3_63_4_22, g2_1_0)) | ((p1[61..2] & g1_63_1[60..1]) | ((p0[62..3] & g0[62..3]) | g0[63..4])))
    g3 <= cat(g3_63_4, g3_3_0)
    _g4_7_0_23 = cat(
      ((p1[1..0] & cat(((p0[0] & g0[0]) | g0[1]), g1_0_0)) | ((p0[2..1] & g0[2..1]) | g0[3..2])),
      g2_1_0
    )
    g4_7_0 <= cat(
      ((p2[3..0] & _g4_7_0_23) | ((p1[5..2] & g1_63_1[4..1]) | ((p0[6..3] & g0[6..3]) | g0[7..4]))),
      g3_3_0
    )
    _g4_63_8_24 = ((p1[49..0] & cat(((p0[48..0] & g0[48..0]) | g0[49..1]), g1_0_0)) | ((p0[50..1] & g0[50..1]) | g0[51..2]))
    _g4_63_8_25 = ((p2[51..0] & cat(_g4_63_8_24, g2_1_0)) | ((p1[53..2] & g1_63_1[52..1]) | ((p0[54..3] & g0[54..3]) | g0[55..4])))
    _g4_63_8_26 = ((p2[59..4] & g2_63_2[57..2]) | ((p1[61..6] & g1_63_1[60..5]) | ((p0[62..7] & g0[62..7]) | g0[63..8])))
    g4_63_8 <= ((p3 & cat(_g4_63_8_25, g3_3_0)) | _g4_63_8_26)
    g4 <= cat(g4_63_8, g4_7_0)
    _g5_15_0_27 = cat(
      ((p2[3..0] & _g4_7_0_23) | ((p1[5..2] & g1_63_1[4..1]) | ((p0[6..3] & g0[6..3]) | g0[7..4]))),
      g3_3_0
    )
    _g5_15_0_28 = ((p2[11..4] & g2_63_2[9..2]) | ((p1[13..6] & g1_63_1[12..5]) | ((p0[14..7] & g0[14..7]) | g0[15..8])))
    g5_15_0 <= cat(((p3[7..0] & _g5_15_0_27) | _g5_15_0_28), g4_7_0)
    _g5_63_16_29 = ((p1[33..0] & cat(((p0[32..0] & g0[32..0]) | g0[33..1]), g1_0_0)) | ((p0[34..1] & g0[34..1]) | g0[35..2]))
    _g5_63_16_30 = ((p2[35..0] & cat(_g5_63_16_29, g2_1_0)) | ((p1[37..2] & g1_63_1[36..1]) | ((p0[38..3] & g0[38..3]) | g0[39..4])))
    _g5_63_16_31 = ((p2[43..4] & g2_63_2[41..2]) | ((p1[45..6] & g1_63_1[44..5]) | ((p0[46..7] & g0[46..7]) | g0[47..8])))
    _g5_63_16_32 = ((p2[59..12] & g2_63_2[57..10]) | ((p1[61..14] & g1_63_1[60..13]) | ((p0[62..15] & g0[62..15]) | g0[63..16])))
    g5_63_16 <= ((p4 & cat(((p3[39..0] & cat(_g5_63_16_30, g3_3_0)) | _g5_63_16_31), g4_7_0)) | ((p3[55..8] & g3_63_4[51..4]) | _g5_63_16_32))
    g5 <= cat(g5_63_16, g5_15_0)
    _g6_31_0_33 = ((p2[27..12] & g2_63_2[25..10]) | ((p1[29..14] & g1_63_1[28..13]) | ((p0[30..15] & g0[30..15]) | g0[31..16])))
    _g6_31_0_34 = ((p4[15..0] & cat(((p3[7..0] & _g5_15_0_27) | _g5_15_0_28), g4_7_0)) | ((p3[23..8] & g3_63_4[19..4]) | _g6_31_0_33))
    g6_31_0 <= cat(_g6_31_0_34, g5_15_0)
    _g6_63_32_35 = ((p2[59..28] & g2_63_2[57..26]) | ((p1[61..30] & g1_63_1[60..29]) | ((p0[62..31] & g0[62..31]) | g0[63..32])))
    g6_63_32 <= ((p5 & cat(_g6_31_0_34, g5_15_0)) | ((p4[47..16] & g4_63_8[39..8]) | ((p3[55..24] & g3_63_4[51..20]) | _g6_63_32_35)))
    g6 <= cat(g6_63_32, g6_31_0)
    ex2_sixes_rt_3_0 <= mux((g5_15_0[3] == lit(0, width: 1)), lit(6, width: 4), lit(0, width: 4))
    ex2_sixes_rt_7_4 <= mux((g5_15_0[7] == lit(0, width: 1)), lit(6, width: 4), lit(0, width: 4))
    ex2_sixes_rt_11_8 <= mux((g5_15_0[11] == lit(0, width: 1)), lit(6, width: 4), lit(0, width: 4))
    ex2_sixes_rt_15_12 <= mux((g5_15_0[15] == lit(0, width: 1)), lit(6, width: 4), lit(0, width: 4))
    ex2_sixes_rt_19_16 <= mux((g5_63_16[3] == lit(0, width: 1)), lit(6, width: 4), lit(0, width: 4))
    ex2_sixes_rt_23_20 <= mux((g5_63_16[7] == lit(0, width: 1)), lit(6, width: 4), lit(0, width: 4))
    ex2_sixes_rt_27_24 <= mux((g5_63_16[11] == lit(0, width: 1)), lit(6, width: 4), lit(0, width: 4))
    ex2_sixes_rt_31_28 <= mux((g5_63_16[15] == lit(0, width: 1)), lit(6, width: 4), lit(0, width: 4))
    _ex2_sixes_rt_35_32_36 = ((p3[27] & g3_63_4[23]) | ((p2[31] & g2_63_2[29]) | ((p1[33] & g1_63_1[32]) | ((p0[34] & g0[34]) | g0[35]))))
    _ex2_sixes_rt_35_32_37 = (((p5[3] & g5_15_0[3]) | ((p4[19] & g4_63_8[11]) | _ex2_sixes_rt_35_32_36)) == lit(0, width: 1))
    ex2_sixes_rt_35_32 <= mux(_ex2_sixes_rt_35_32_37, lit(6, width: 4), lit(0, width: 4))
    _ex2_sixes_rt_39_36_38 = ((p3[31] & g3_63_4[27]) | ((p2[35] & g2_63_2[33]) | ((p1[37] & g1_63_1[36]) | ((p0[38] & g0[38]) | g0[39]))))
    _ex2_sixes_rt_39_36_39 = (((p5[7] & g5_15_0[7]) | ((p4[23] & g4_63_8[15]) | _ex2_sixes_rt_39_36_38)) == lit(0, width: 1))
    ex2_sixes_rt_39_36 <= mux(_ex2_sixes_rt_39_36_39, lit(6, width: 4), lit(0, width: 4))
    _ex2_sixes_rt_43_40_40 = ((p3[35] & g3_63_4[31]) | ((p2[39] & g2_63_2[37]) | ((p1[41] & g1_63_1[40]) | ((p0[42] & g0[42]) | g0[43]))))
    _ex2_sixes_rt_43_40_41 = (((p5[11] & g5_15_0[11]) | ((p4[27] & g4_63_8[19]) | _ex2_sixes_rt_43_40_40)) == lit(0, width: 1))
    ex2_sixes_rt_43_40 <= mux(_ex2_sixes_rt_43_40_41, lit(6, width: 4), lit(0, width: 4))
    _ex2_sixes_rt_47_44_42 = ((p3[39] & g3_63_4[35]) | ((p2[43] & g2_63_2[41]) | ((p1[45] & g1_63_1[44]) | ((p0[46] & g0[46]) | g0[47]))))
    _ex2_sixes_rt_47_44_43 = (((p5[15] & g5_15_0[15]) | ((p4[31] & g4_63_8[23]) | _ex2_sixes_rt_47_44_42)) == lit(0, width: 1))
    ex2_sixes_rt_47_44 <= mux(_ex2_sixes_rt_47_44_43, lit(6, width: 4), lit(0, width: 4))
    _ex2_sixes_rt_51_48_44 = ((p3[43] & g3_63_4[39]) | ((p2[47] & g2_63_2[45]) | ((p1[49] & g1_63_1[48]) | ((p0[50] & g0[50]) | g0[51]))))
    _ex2_sixes_rt_51_48_45 = (((p5[19] & g5_63_16[3]) | ((p4[35] & g4_63_8[27]) | _ex2_sixes_rt_51_48_44)) == lit(0, width: 1))
    ex2_sixes_rt_51_48 <= mux(_ex2_sixes_rt_51_48_45, lit(6, width: 4), lit(0, width: 4))
    _ex2_sixes_rt_55_52_46 = ((p3[47] & g3_63_4[43]) | ((p2[51] & g2_63_2[49]) | ((p1[53] & g1_63_1[52]) | ((p0[54] & g0[54]) | g0[55]))))
    _ex2_sixes_rt_55_52_47 = (((p5[23] & g5_63_16[7]) | ((p4[39] & g4_63_8[31]) | _ex2_sixes_rt_55_52_46)) == lit(0, width: 1))
    ex2_sixes_rt_55_52 <= mux(_ex2_sixes_rt_55_52_47, lit(6, width: 4), lit(0, width: 4))
    _ex2_sixes_rt_59_56_48 = ((p3[51] & g3_63_4[47]) | ((p2[55] & g2_63_2[53]) | ((p1[57] & g1_63_1[56]) | ((p0[58] & g0[58]) | g0[59]))))
    _ex2_sixes_rt_59_56_49 = (((p5[27] & g5_63_16[11]) | ((p4[43] & g4_63_8[35]) | _ex2_sixes_rt_59_56_48)) == lit(0, width: 1))
    ex2_sixes_rt_59_56 <= mux(_ex2_sixes_rt_59_56_49, lit(6, width: 4), lit(0, width: 4))
    _ex2_sixes_rt_63_60_50 = ((p3[55] & g3_63_4[51]) | ((p2[59] & g2_63_2[57]) | ((p1[61] & g1_63_1[60]) | ((p0[62] & g0[62]) | g0[63]))))
    _ex2_sixes_rt_63_60_51 = (((p5[31] & g5_63_16[15]) | ((p4[47] & g4_63_8[39]) | _ex2_sixes_rt_63_60_50)) == lit(0, width: 1))
    ex2_sixes_rt_63_60 <= mux(_ex2_sixes_rt_63_60_51, lit(6, width: 4), lit(0, width: 4))
    ex2_sixes_rt <= cat(
      ex2_sixes_rt_63_60, ex2_sixes_rt_59_56, ex2_sixes_rt_55_52, ex2_sixes_rt_51_48,
      ex2_sixes_rt_47_44, ex2_sixes_rt_43_40, ex2_sixes_rt_39_36, ex2_sixes_rt_35_32,
      ex2_sixes_rt_31_28, ex2_sixes_rt_27_24, ex2_sixes_rt_23_20, ex2_sixes_rt_19_16,
      ex2_sixes_rt_15_12, ex2_sixes_rt_11_8, ex2_sixes_rt_7_4, ex2_sixes_rt_3_0
    )
    sov <= cat(
      ex2_val_latch_scout, ex2_is_addg6s_latch_scout, ex2_is_cdtbcd_latch_scout,
      ex3_bcd_rt_latch_scout, ex3_val_latch_scout
    )
  end
end
