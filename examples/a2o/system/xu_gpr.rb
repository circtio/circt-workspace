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
# //  Description:  XU_FX ALU Top
# //
# //*****************************************************************************

# dev/verilog/work/xu_gpr.v:35 (fixed configuration)
class XuGpr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu_gpr"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_xu_ccflush_dc
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :r0e
  input :r0a, width: 6
  output :r0d, width: 64
  input :r1e
  input :r1a, width: 6
  output :r1d, width: 64
  input :r2e
  input :r2a, width: 6
  output :r2d, width: 64
  input :r3e
  input :r3a, width: 6
  output :r3d, width: 64
  input :r4e
  input :r4t_q, width: 3
  input :r4a, width: 6
  output :r0_pe
  output :r1_pe
  output :r2_pe
  output :r3_pe
  input :w0e
  input :w0a, width: 6
  input :w0d, width: 74
  input :w1e
  input :w1a, width: 6
  input :w1d, width: 74
  input :w2e
  input :w2a, width: 6
  input :w2d, width: 74
  input :w3e
  input :w3a, width: 6
  input :w3d, width: 74

  wire :r4e_q
  wire :r4a_q, width: 6
  wire :siv, width: 9
  wire :sov, width: 9
  wire :w0d_int, width: 78
  wire :w1d_int, width: 78
  wire :w2d_int, width: 78
  wire :w3d_int, width: 78
  wire :r0d_int, width: 78
  wire :r1d_int, width: 78
  wire :r2d_int, width: 78
  wire :r3d_int, width: 78
  wire :r0d_par, width: 8
  wire :r1d_par, width: 8
  wire :r2d_par, width: 8
  wire :r3d_par, width: 8
  wire :r0e_int
  wire :r4e_sel
  wire :r0a_int, width: 6
  wire :gpr0_scan_in
  wire :gpr0_scan_out
  wire :gpr1_scan_in
  wire :gpr1_scan_out
  wire :r4e_latch_act
  wire :r4e_latch_scin
  wire :r4e_latch_scout
  wire :r4a_latch_act
  wire :r4a_latch_scin, width: 6
  wire :r4a_latch_scout, width: 6
  wire :r0d_par_0_0
  wire :r0d_par_1_1
  wire :r0d_par_2_2
  wire :r0d_par_3_3
  wire :r0d_par_4_4
  wire :r0d_par_5_5
  wire :r0d_par_6_6
  wire :r0d_par_7_7
  wire :r1d_par_0_0
  wire :r1d_par_1_1
  wire :r1d_par_2_2
  wire :r1d_par_3_3
  wire :r1d_par_4_4
  wire :r1d_par_5_5
  wire :r1d_par_6_6
  wire :r1d_par_7_7
  wire :r2d_par_0_0
  wire :r2d_par_1_1
  wire :r2d_par_2_2
  wire :r2d_par_3_3
  wire :r2d_par_4_4
  wire :r2d_par_5_5
  wire :r2d_par_6_6
  wire :r2d_par_7_7
  wire :r3d_par_0_0
  wire :r3d_par_1_1
  wire :r3d_par_2_2
  wire :r3d_par_3_3
  wire :r3d_par_4_4
  wire :r3d_par_5_5
  wire :r3d_par_6_6
  wire :r3d_par_7_7

  instance :gpr0, Tri144x782r4w
  port :vdd => [:gpr0, :vdd]
  port :gnd => [:gpr0, :gnd]
  port :clk => [:gpr0, :clk]
  port :rst => [:gpr0, :rst]
  port :delay_lclkr_dc => [:gpr0, :delay_lclkr_dc]
  port :mpw1_dc_b => [:gpr0, :mpw1_dc_b]
  port :mpw2_dc_b => [:gpr0, :mpw2_dc_b]
  port :func_sl_force => [:gpr0, :func_sl_force]
  port :func_sl_thold_0_b => [:gpr0, :func_sl_thold_0_b]
  port :func_sl_force => [:gpr0, :func_slp_sl_force]
  port :func_sl_thold_0_b => [:gpr0, :func_slp_sl_thold_0_b]
  port :sg_0 => [:gpr0, :sg_0]
  port :gpr0_scan_in => [:gpr0, :scan_in]
  port [:gpr0, :scan_out] => :gpr0_scan_out
  port :r0e_int => [:gpr0, :r_late_en_1]
  port :r0a_int => [:gpr0, :r_addr_in_1]
  port [:gpr0, :r_data_out_1] => :r0d_int
  port :r1e => [:gpr0, :r_late_en_2]
  port :r1a => [:gpr0, :r_addr_in_2]
  port [:gpr0, :r_data_out_2] => :r1d_int
  port :w0e => [:gpr0, :w_late_en_1]
  port :w0a => [:gpr0, :w_addr_in_1]
  port :w0d_int => [:gpr0, :w_data_in_1]
  port :w1e => [:gpr0, :w_late_en_2]
  port :w1a => [:gpr0, :w_addr_in_2]
  port :w1d_int => [:gpr0, :w_data_in_2]
  port :w2e => [:gpr0, :w_late_en_3]
  port :w2a => [:gpr0, :w_addr_in_3]
  port :w2d_int => [:gpr0, :w_data_in_3]
  port :w3e => [:gpr0, :w_late_en_4]
  port :w3a => [:gpr0, :w_addr_in_4]
  port :w3d_int => [:gpr0, :w_data_in_4]

  instance :gpr1, Tri144x782r4w
  port :vdd => [:gpr1, :vdd]
  port :gnd => [:gpr1, :gnd]
  port :clk => [:gpr1, :clk]
  port :rst => [:gpr1, :rst]
  port :delay_lclkr_dc => [:gpr1, :delay_lclkr_dc]
  port :mpw1_dc_b => [:gpr1, :mpw1_dc_b]
  port :mpw2_dc_b => [:gpr1, :mpw2_dc_b]
  port :func_sl_force => [:gpr1, :func_sl_force]
  port :func_sl_thold_0_b => [:gpr1, :func_sl_thold_0_b]
  port :func_sl_force => [:gpr1, :func_slp_sl_force]
  port :func_sl_thold_0_b => [:gpr1, :func_slp_sl_thold_0_b]
  port :sg_0 => [:gpr1, :sg_0]
  port :gpr1_scan_in => [:gpr1, :scan_in]
  port [:gpr1, :scan_out] => :gpr1_scan_out
  port :r2e => [:gpr1, :r_late_en_1]
  port :r2a => [:gpr1, :r_addr_in_1]
  port [:gpr1, :r_data_out_1] => :r2d_int
  port :r3e => [:gpr1, :r_late_en_2]
  port :r3a => [:gpr1, :r_addr_in_2]
  port [:gpr1, :r_data_out_2] => :r3d_int
  port :w0e => [:gpr1, :w_late_en_1]
  port :w0a => [:gpr1, :w_addr_in_1]
  port :w0d_int => [:gpr1, :w_data_in_1]
  port :w1e => [:gpr1, :w_late_en_2]
  port :w1a => [:gpr1, :w_addr_in_2]
  port :w1d_int => [:gpr1, :w_data_in_2]
  port :w2e => [:gpr1, :w_late_en_3]
  port :w2a => [:gpr1, :w_addr_in_3]
  port :w2d_int => [:gpr1, :w_data_in_3]
  port :w3e => [:gpr1, :w_late_en_4]
  port :w3a => [:gpr1, :w_addr_in_4]
  port :w3d_int => [:gpr1, :w_data_in_4]

  instance :r4e_latch, TriRlmlatchP
  port :vdd => [:r4e_latch, :vd]
  port :gnd => [:r4e_latch, :gd]
  port :clk => [:r4e_latch, :clk]
  port :rst => [:r4e_latch, :rst]
  port :r4e_latch_act => [:r4e_latch, :act]
  port :func_sl_force => [:r4e_latch, :force_t]
  port :func_sl_thold_0_b => [:r4e_latch, :thold_b]
  port :d_mode_dc => [:r4e_latch, :d_mode]
  port :sg_0 => [:r4e_latch, :sg]
  port :delay_lclkr_dc => [:r4e_latch, :delay_lclkr]
  port :mpw1_dc_b => [:r4e_latch, :mpw1_b]
  port :mpw2_dc_b => [:r4e_latch, :mpw2_b]
  port :r4e_latch_scin => [:r4e_latch, :scin]
  port :r4e => [:r4e_latch, :din]
  port [:r4e_latch, :scout] => :r4e_latch_scout
  port [:r4e_latch, :dout] => :r4e_q

  instance :r4a_latch, TriRlmregP3
  port :vdd => [:r4a_latch, :vd]
  port :gnd => [:r4a_latch, :gd]
  port :clk => [:r4a_latch, :clk]
  port :rst => [:r4a_latch, :rst]
  port :r4a_latch_act => [:r4a_latch, :act]
  port :func_sl_force => [:r4a_latch, :force_t]
  port :func_sl_thold_0_b => [:r4a_latch, :thold_b]
  port :d_mode_dc => [:r4a_latch, :d_mode]
  port :sg_0 => [:r4a_latch, :sg]
  port :delay_lclkr_dc => [:r4a_latch, :delay_lclkr]
  port :mpw1_dc_b => [:r4a_latch, :mpw1_b]
  port :mpw2_dc_b => [:r4a_latch, :mpw2_b]
  port :r4a_latch_scin => [:r4a_latch, :scin]
  port :r4a => [:r4a_latch, :din]
  port [:r4a_latch, :scout] => :r4a_latch_scout
  port [:r4a_latch, :dout] => :r4a_q

  behavior do
    r4e_sel <= (r4e_q & (~reduce_or(r4t_q)))
    r0e_int <= (r4e_sel | r0e)
    r0a_int <= mux((r4e_sel == lit(1, width: 1)), r4a_q, r0a)
    r0d <= r0d_int[77..14]
    r1d <= r1d_int[77..14]
    r2d <= r2d_int[77..14]
    r3d <= r3d_int[77..14]
    r0_pe <= (r0e & (r0d_par != r0d_int[13..6]))
    r1_pe <= (r1e & (r1d_par != r1d_int[13..6]))
    r2_pe <= (r2e & (r2d_par != r2d_int[13..6]))
    r3_pe <= (r3e & (r3d_par != r3d_int[13..6]))
    siv <= cat(cat(gpr1_scan_out, r4e_latch_scout, r4a_latch_scout), scan_in)
    scan_out <= gpr0_scan_out
    gpr0_scan_in <= gpr1_scan_out
    gpr1_scan_in <= r4e_latch_scout
    r4e_latch_act <= lit(1, width: 1)
    r4e_latch_scin <= r4a_latch_scout[5]
    r4a_latch_act <= lit(1, width: 1)
    r4a_latch_scin <= cat(r4a_latch_scout[4..0], scan_in)
    w0d_int <= cat(w0d, lit(0, width: 4))
    w1d_int <= cat(w1d, lit(0, width: 4))
    w2d_int <= cat(w2d, lit(0, width: 4))
    w3d_int <= cat(w3d, lit(0, width: 4))
    r0d_par_0_0 <= reduce_xor(r0d_int[21..14])
    r0d_par_1_1 <= reduce_xor(r0d_int[29..22])
    r0d_par_2_2 <= reduce_xor(r0d_int[37..30])
    r0d_par_3_3 <= reduce_xor(r0d_int[45..38])
    r0d_par_4_4 <= reduce_xor(r0d_int[53..46])
    r0d_par_5_5 <= reduce_xor(r0d_int[61..54])
    r0d_par_6_6 <= reduce_xor(r0d_int[69..62])
    r0d_par_7_7 <= reduce_xor(r0d_int[77..70])
    r0d_par <= cat(
      r0d_par_7_7, r0d_par_6_6, r0d_par_5_5, r0d_par_4_4, r0d_par_3_3, r0d_par_2_2, r0d_par_1_1,
      r0d_par_0_0
    )
    r1d_par_0_0 <= reduce_xor(r1d_int[21..14])
    r1d_par_1_1 <= reduce_xor(r1d_int[29..22])
    r1d_par_2_2 <= reduce_xor(r1d_int[37..30])
    r1d_par_3_3 <= reduce_xor(r1d_int[45..38])
    r1d_par_4_4 <= reduce_xor(r1d_int[53..46])
    r1d_par_5_5 <= reduce_xor(r1d_int[61..54])
    r1d_par_6_6 <= reduce_xor(r1d_int[69..62])
    r1d_par_7_7 <= reduce_xor(r1d_int[77..70])
    r1d_par <= cat(
      r1d_par_7_7, r1d_par_6_6, r1d_par_5_5, r1d_par_4_4, r1d_par_3_3, r1d_par_2_2, r1d_par_1_1,
      r1d_par_0_0
    )
    r2d_par_0_0 <= reduce_xor(r2d_int[21..14])
    r2d_par_1_1 <= reduce_xor(r2d_int[29..22])
    r2d_par_2_2 <= reduce_xor(r2d_int[37..30])
    r2d_par_3_3 <= reduce_xor(r2d_int[45..38])
    r2d_par_4_4 <= reduce_xor(r2d_int[53..46])
    r2d_par_5_5 <= reduce_xor(r2d_int[61..54])
    r2d_par_6_6 <= reduce_xor(r2d_int[69..62])
    r2d_par_7_7 <= reduce_xor(r2d_int[77..70])
    r2d_par <= cat(
      r2d_par_7_7, r2d_par_6_6, r2d_par_5_5, r2d_par_4_4, r2d_par_3_3, r2d_par_2_2, r2d_par_1_1,
      r2d_par_0_0
    )
    r3d_par_0_0 <= reduce_xor(r3d_int[21..14])
    r3d_par_1_1 <= reduce_xor(r3d_int[29..22])
    r3d_par_2_2 <= reduce_xor(r3d_int[37..30])
    r3d_par_3_3 <= reduce_xor(r3d_int[45..38])
    r3d_par_4_4 <= reduce_xor(r3d_int[53..46])
    r3d_par_5_5 <= reduce_xor(r3d_int[61..54])
    r3d_par_6_6 <= reduce_xor(r3d_int[69..62])
    r3d_par_7_7 <= reduce_xor(r3d_int[77..70])
    r3d_par <= cat(
      r3d_par_7_7, r3d_par_6_6, r3d_par_5_5, r3d_par_4_4, r3d_par_3_3, r3d_par_2_2, r3d_par_1_1,
      r3d_par_0_0
    )
    sov <= cat(gpr0_scan_out, gpr1_scan_out, r4e_latch_scout, r4a_latch_scout)
  end
end
