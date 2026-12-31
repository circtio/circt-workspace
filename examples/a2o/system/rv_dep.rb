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

# dev/verilog/work/rv_dep.v:39 (fixed configuration)
class RvDep < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_dep"
  end

  input :iu_xx_zap
  input :rv0_i0_act
  input :rv0_i1_act
  input :rv0_instr_i0_vld
  input :rv0_instr_i0_t1_v
  input :rv0_instr_i0_t2_v
  input :rv0_instr_i0_t3_v
  input :rv0_instr_i0_itag, width: 7
  input :rv0_instr_i0_s1_v
  input :rv0_instr_i0_s1_itag, width: 7
  input :rv0_instr_i0_s2_v
  input :rv0_instr_i0_s2_itag, width: 7
  input :rv0_instr_i0_s3_v
  input :rv0_instr_i0_s3_itag, width: 7
  input :rv0_instr_i1_vld
  input :rv0_instr_i1_t1_v
  input :rv0_instr_i1_t2_v
  input :rv0_instr_i1_t3_v
  input :rv0_instr_i1_itag, width: 7
  input :rv0_instr_i1_s1_v
  input :rv0_instr_i1_s1_itag, width: 7
  input :rv0_instr_i1_s2_v
  input :rv0_instr_i1_s2_itag, width: 7
  input :rv0_instr_i1_s3_v
  input :rv0_instr_i1_s3_itag, width: 7
  input :fx0_rv_itag_vld
  input :fx0_rv_itag, width: 7
  input :fx1_rv_itag_vld
  input :fx1_rv_itag, width: 7
  input :lq_rv_itag0_vld
  input :lq_rv_itag0, width: 7
  input :lq_rv_itag1_vld
  input :lq_rv_itag1, width: 7
  input :lq_rv_itag2_vld
  input :lq_rv_itag2, width: 7
  input :axu0_rv_itag_vld
  input :axu0_rv_itag, width: 7
  input :axu1_rv_itag_vld
  input :axu1_rv_itag, width: 7
  input :fx0_rv_itag_abort
  input :fx1_rv_itag_abort
  input :lq_rv_itag0_abort
  input :lq_rv_itag1_abort
  input :axu0_rv_itag_abort
  input :axu1_rv_itag_abort
  output :rv0_instr_i0_s1_dep_hit
  output :rv0_instr_i0_s2_dep_hit
  output :rv0_instr_i0_s3_dep_hit
  output :rv0_instr_i1_s1_dep_hit
  output :rv0_instr_i1_s2_dep_hit
  output :rv0_instr_i1_s3_dep_hit
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :func_sl_thold_1
  input :sg_1
  input :clkoff_b
  input :act_dis
  input :ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out

  wire :tiup
  wire :rv0_sc_act
  wire :xx_rv_itag_v_d, width: 7
  wire :xx_rv_itag_v_q, width: 7
  wire :xx_rv_itag_abort_d, width: 7
  wire :xx_rv_itag_abort_q, width: 7
  wire :xx_rv_itag_ary0_d, width: 5
  wire :xx_rv_itag_ary1_d, width: 5
  wire :xx_rv_itag_ary2_d, width: 5
  wire :xx_rv_itag_ary3_d, width: 5
  wire :xx_rv_itag_ary4_d, width: 5
  wire :xx_rv_itag_ary5_d, width: 5
  wire :xx_rv_itag_ary6_d, width: 5
  wire :xx_rv_itag_ary0_q, width: 5
  wire :xx_rv_itag_ary1_q, width: 5
  wire :xx_rv_itag_ary2_q, width: 5
  wire :xx_rv_itag_ary3_q, width: 5
  wire :xx_rv_itag_ary4_q, width: 5
  wire :xx_rv_itag_ary5_q, width: 5
  wire :xx_rv_itag_ary6_q, width: 5
  wire :i0_target_v
  wire :i1_target_v
  wire :rv0_instr_i0_s1_dep_hit_v
  wire :rv0_instr_i0_s2_dep_hit_v
  wire :rv0_instr_i0_s3_dep_hit_v
  wire :rv0_instr_i1_s1_dep_hit_v
  wire :rv0_instr_i1_s2_dep_hit_v
  wire :rv0_instr_i1_s3_dep_hit_v
  wire :siv, width: 50
  wire :sov, width: 50
  wire :func_sl_thold_0
  wire :func_sl_thold_0_b
  wire :sg_0
  wire :force_t
  wire :unused
  wire :sc_ta_itag, width: 5
  wire :sc_tb_itag, width: 5
  wire :sc_i0_s1_itag, width: 5
  wire :sc_i0_s2_itag, width: 5
  wire :sc_i0_s3_itag, width: 5
  wire :sc_i1_s1_itag, width: 5
  wire :sc_i1_s2_itag, width: 5
  wire :sc_i1_s3_itag, width: 5
  wire :sc_scan_in
  wire :sc_scan_out
  wire :xx_rv_itag_v_reg_scin, width: 7
  wire :xx_rv_itag_v_reg_scout, width: 7
  wire :xx_rv_itag_abort_reg_scin, width: 7
  wire :xx_rv_itag_abort_reg_scout, width: 7
  wire :xx_rv_itag_ary0_q_reg_scin, width: 5
  wire :xx_rv_itag_ary0_q_reg_scout, width: 5
  wire :xx_rv_itag_ary1_q_reg_scin, width: 5
  wire :xx_rv_itag_ary1_q_reg_scout, width: 5
  wire :xx_rv_itag_ary2_q_reg_scin, width: 5
  wire :xx_rv_itag_ary2_q_reg_scout, width: 5
  wire :xx_rv_itag_ary3_q_reg_scin, width: 5
  wire :xx_rv_itag_ary3_q_reg_scout, width: 5
  wire :xx_rv_itag_ary4_q_reg_scin, width: 5
  wire :xx_rv_itag_ary4_q_reg_scout, width: 5
  wire :xx_rv_itag_ary5_q_reg_scin, width: 5
  wire :xx_rv_itag_ary5_q_reg_scout, width: 5
  wire :xx_rv_itag_ary6_q_reg_scin, width: 5
  wire :xx_rv_itag_ary6_q_reg_scout, width: 5
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2
  wire :xx_rv_itag_v_d_0_0
  wire :xx_rv_itag_v_d_1_1
  wire :xx_rv_itag_v_d_2_2
  wire :xx_rv_itag_v_d_3_3
  wire :xx_rv_itag_v_d_4_4
  wire :xx_rv_itag_v_d_5_5
  wire :xx_rv_itag_v_d_6_6

  instance :sc, RvDepScard
  port :iu_xx_zap => [:sc, :iu_xx_zap]
  port :rv0_sc_act => [:sc, :rv0_sc_act]
  port :i0_target_v => [:sc, :ta_v]
  port :sc_ta_itag => [:sc, :ta_itag]
  port :i1_target_v => [:sc, :tb_v]
  port :sc_tb_itag => [:sc, :tb_itag]
  port :xx_rv_itag_v_q => [:sc, :xx_rv_itag_v]
  port :xx_rv_itag_abort_q => [:sc, :xx_rv_itag_abort]
  port :xx_rv_itag_ary0_q => [:sc, :xx_rv_itag_ary0]
  port :xx_rv_itag_ary1_q => [:sc, :xx_rv_itag_ary1]
  port :xx_rv_itag_ary2_q => [:sc, :xx_rv_itag_ary2]
  port :xx_rv_itag_ary3_q => [:sc, :xx_rv_itag_ary3]
  port :xx_rv_itag_ary4_q => [:sc, :xx_rv_itag_ary4]
  port :xx_rv_itag_ary5_q => [:sc, :xx_rv_itag_ary5]
  port :xx_rv_itag_ary6_q => [:sc, :xx_rv_itag_ary6]
  port :sc_i0_s1_itag => [:sc, :i0_s1_itag]
  port [:sc, :i0_s1_itag_v] => :rv0_instr_i0_s1_dep_hit_v
  port :sc_i0_s2_itag => [:sc, :i0_s2_itag]
  port [:sc, :i0_s2_itag_v] => :rv0_instr_i0_s2_dep_hit_v
  port :sc_i0_s3_itag => [:sc, :i0_s3_itag]
  port [:sc, :i0_s3_itag_v] => :rv0_instr_i0_s3_dep_hit_v
  port :sc_i1_s1_itag => [:sc, :i1_s1_itag]
  port [:sc, :i1_s1_itag_v] => :rv0_instr_i1_s1_dep_hit_v
  port :sc_i1_s2_itag => [:sc, :i1_s2_itag]
  port [:sc, :i1_s2_itag_v] => :rv0_instr_i1_s2_dep_hit_v
  port :sc_i1_s3_itag => [:sc, :i1_s3_itag]
  port [:sc, :i1_s3_itag_v] => :rv0_instr_i1_s3_dep_hit_v
  port :vdd => [:sc, :vdd]
  port :gnd => [:sc, :gnd]
  port :clk => [:sc, :clk]
  port :rst => [:sc, :rst]
  port :sg_0 => [:sc, :chip_b_sl_sg_0_t]
  port :func_sl_thold_0_b => [:sc, :chip_b_sl_2_thold_0_b]
  port :force_t => [:sc, :force_t]
  port :d_mode => [:sc, :d_mode]
  port :delay_lclkr => [:sc, :delay_lclkr]
  port :mpw1_b => [:sc, :mpw1_b]
  port :mpw2_b => [:sc, :mpw2_b]
  port :sc_scan_in => [:sc, :scan_in]
  port [:sc, :scan_out] => :sc_scan_out

  instance :xx_rv_itag_v_reg, TriRlmregP31
  port :vdd => [:xx_rv_itag_v_reg, :vd]
  port :gnd => [:xx_rv_itag_v_reg, :gd]
  port :clk => [:xx_rv_itag_v_reg, :clk]
  port :rst => [:xx_rv_itag_v_reg, :rst]
  port :tiup => [:xx_rv_itag_v_reg, :act]
  port :force_t => [:xx_rv_itag_v_reg, :force_t]
  port :func_sl_thold_0_b => [:xx_rv_itag_v_reg, :thold_b]
  port :d_mode => [:xx_rv_itag_v_reg, :d_mode]
  port :sg_0 => [:xx_rv_itag_v_reg, :sg]
  port :delay_lclkr => [:xx_rv_itag_v_reg, :delay_lclkr]
  port :mpw1_b => [:xx_rv_itag_v_reg, :mpw1_b]
  port :mpw2_b => [:xx_rv_itag_v_reg, :mpw2_b]
  port :xx_rv_itag_v_reg_scin => [:xx_rv_itag_v_reg, :scin]
  port :xx_rv_itag_v_d => [:xx_rv_itag_v_reg, :din]
  port [:xx_rv_itag_v_reg, :scout] => :xx_rv_itag_v_reg_scout
  port [:xx_rv_itag_v_reg, :dout] => :xx_rv_itag_v_q

  instance :xx_rv_itag_abort_reg, TriRlmregP31
  port :vdd => [:xx_rv_itag_abort_reg, :vd]
  port :gnd => [:xx_rv_itag_abort_reg, :gd]
  port :clk => [:xx_rv_itag_abort_reg, :clk]
  port :rst => [:xx_rv_itag_abort_reg, :rst]
  port :tiup => [:xx_rv_itag_abort_reg, :act]
  port :force_t => [:xx_rv_itag_abort_reg, :force_t]
  port :func_sl_thold_0_b => [:xx_rv_itag_abort_reg, :thold_b]
  port :d_mode => [:xx_rv_itag_abort_reg, :d_mode]
  port :sg_0 => [:xx_rv_itag_abort_reg, :sg]
  port :delay_lclkr => [:xx_rv_itag_abort_reg, :delay_lclkr]
  port :mpw1_b => [:xx_rv_itag_abort_reg, :mpw1_b]
  port :mpw2_b => [:xx_rv_itag_abort_reg, :mpw2_b]
  port :xx_rv_itag_abort_reg_scin => [:xx_rv_itag_abort_reg, :scin]
  port :xx_rv_itag_abort_d => [:xx_rv_itag_abort_reg, :din]
  port [:xx_rv_itag_abort_reg, :scout] => :xx_rv_itag_abort_reg_scout
  port [:xx_rv_itag_abort_reg, :dout] => :xx_rv_itag_abort_q

  instance :xx_rv_itag_ary0_q_reg, TriRlmregP19
  port :vdd => [:xx_rv_itag_ary0_q_reg, :vd]
  port :gnd => [:xx_rv_itag_ary0_q_reg, :gd]
  port :clk => [:xx_rv_itag_ary0_q_reg, :clk]
  port :rst => [:xx_rv_itag_ary0_q_reg, :rst]
  port :tiup => [:xx_rv_itag_ary0_q_reg, :act]
  port :force_t => [:xx_rv_itag_ary0_q_reg, :force_t]
  port :func_sl_thold_0_b => [:xx_rv_itag_ary0_q_reg, :thold_b]
  port :d_mode => [:xx_rv_itag_ary0_q_reg, :d_mode]
  port :sg_0 => [:xx_rv_itag_ary0_q_reg, :sg]
  port :delay_lclkr => [:xx_rv_itag_ary0_q_reg, :delay_lclkr]
  port :mpw1_b => [:xx_rv_itag_ary0_q_reg, :mpw1_b]
  port :mpw2_b => [:xx_rv_itag_ary0_q_reg, :mpw2_b]
  port :xx_rv_itag_ary0_q_reg_scin => [:xx_rv_itag_ary0_q_reg, :scin]
  port :xx_rv_itag_ary0_d => [:xx_rv_itag_ary0_q_reg, :din]
  port [:xx_rv_itag_ary0_q_reg, :scout] => :xx_rv_itag_ary0_q_reg_scout
  port [:xx_rv_itag_ary0_q_reg, :dout] => :xx_rv_itag_ary0_q

  instance :xx_rv_itag_ary1_q_reg, TriRlmregP19
  port :vdd => [:xx_rv_itag_ary1_q_reg, :vd]
  port :gnd => [:xx_rv_itag_ary1_q_reg, :gd]
  port :clk => [:xx_rv_itag_ary1_q_reg, :clk]
  port :rst => [:xx_rv_itag_ary1_q_reg, :rst]
  port :tiup => [:xx_rv_itag_ary1_q_reg, :act]
  port :force_t => [:xx_rv_itag_ary1_q_reg, :force_t]
  port :func_sl_thold_0_b => [:xx_rv_itag_ary1_q_reg, :thold_b]
  port :d_mode => [:xx_rv_itag_ary1_q_reg, :d_mode]
  port :sg_0 => [:xx_rv_itag_ary1_q_reg, :sg]
  port :delay_lclkr => [:xx_rv_itag_ary1_q_reg, :delay_lclkr]
  port :mpw1_b => [:xx_rv_itag_ary1_q_reg, :mpw1_b]
  port :mpw2_b => [:xx_rv_itag_ary1_q_reg, :mpw2_b]
  port :xx_rv_itag_ary1_q_reg_scin => [:xx_rv_itag_ary1_q_reg, :scin]
  port :xx_rv_itag_ary1_d => [:xx_rv_itag_ary1_q_reg, :din]
  port [:xx_rv_itag_ary1_q_reg, :scout] => :xx_rv_itag_ary1_q_reg_scout
  port [:xx_rv_itag_ary1_q_reg, :dout] => :xx_rv_itag_ary1_q

  instance :xx_rv_itag_ary2_q_reg, TriRlmregP19
  port :vdd => [:xx_rv_itag_ary2_q_reg, :vd]
  port :gnd => [:xx_rv_itag_ary2_q_reg, :gd]
  port :clk => [:xx_rv_itag_ary2_q_reg, :clk]
  port :rst => [:xx_rv_itag_ary2_q_reg, :rst]
  port :tiup => [:xx_rv_itag_ary2_q_reg, :act]
  port :force_t => [:xx_rv_itag_ary2_q_reg, :force_t]
  port :func_sl_thold_0_b => [:xx_rv_itag_ary2_q_reg, :thold_b]
  port :d_mode => [:xx_rv_itag_ary2_q_reg, :d_mode]
  port :sg_0 => [:xx_rv_itag_ary2_q_reg, :sg]
  port :delay_lclkr => [:xx_rv_itag_ary2_q_reg, :delay_lclkr]
  port :mpw1_b => [:xx_rv_itag_ary2_q_reg, :mpw1_b]
  port :mpw2_b => [:xx_rv_itag_ary2_q_reg, :mpw2_b]
  port :xx_rv_itag_ary2_q_reg_scin => [:xx_rv_itag_ary2_q_reg, :scin]
  port :xx_rv_itag_ary2_d => [:xx_rv_itag_ary2_q_reg, :din]
  port [:xx_rv_itag_ary2_q_reg, :scout] => :xx_rv_itag_ary2_q_reg_scout
  port [:xx_rv_itag_ary2_q_reg, :dout] => :xx_rv_itag_ary2_q

  instance :xx_rv_itag_ary3_q_reg, TriRlmregP19
  port :vdd => [:xx_rv_itag_ary3_q_reg, :vd]
  port :gnd => [:xx_rv_itag_ary3_q_reg, :gd]
  port :clk => [:xx_rv_itag_ary3_q_reg, :clk]
  port :rst => [:xx_rv_itag_ary3_q_reg, :rst]
  port :tiup => [:xx_rv_itag_ary3_q_reg, :act]
  port :force_t => [:xx_rv_itag_ary3_q_reg, :force_t]
  port :func_sl_thold_0_b => [:xx_rv_itag_ary3_q_reg, :thold_b]
  port :d_mode => [:xx_rv_itag_ary3_q_reg, :d_mode]
  port :sg_0 => [:xx_rv_itag_ary3_q_reg, :sg]
  port :delay_lclkr => [:xx_rv_itag_ary3_q_reg, :delay_lclkr]
  port :mpw1_b => [:xx_rv_itag_ary3_q_reg, :mpw1_b]
  port :mpw2_b => [:xx_rv_itag_ary3_q_reg, :mpw2_b]
  port :xx_rv_itag_ary3_q_reg_scin => [:xx_rv_itag_ary3_q_reg, :scin]
  port :xx_rv_itag_ary3_d => [:xx_rv_itag_ary3_q_reg, :din]
  port [:xx_rv_itag_ary3_q_reg, :scout] => :xx_rv_itag_ary3_q_reg_scout
  port [:xx_rv_itag_ary3_q_reg, :dout] => :xx_rv_itag_ary3_q

  instance :xx_rv_itag_ary4_q_reg, TriRlmregP19
  port :vdd => [:xx_rv_itag_ary4_q_reg, :vd]
  port :gnd => [:xx_rv_itag_ary4_q_reg, :gd]
  port :clk => [:xx_rv_itag_ary4_q_reg, :clk]
  port :rst => [:xx_rv_itag_ary4_q_reg, :rst]
  port :tiup => [:xx_rv_itag_ary4_q_reg, :act]
  port :force_t => [:xx_rv_itag_ary4_q_reg, :force_t]
  port :func_sl_thold_0_b => [:xx_rv_itag_ary4_q_reg, :thold_b]
  port :d_mode => [:xx_rv_itag_ary4_q_reg, :d_mode]
  port :sg_0 => [:xx_rv_itag_ary4_q_reg, :sg]
  port :delay_lclkr => [:xx_rv_itag_ary4_q_reg, :delay_lclkr]
  port :mpw1_b => [:xx_rv_itag_ary4_q_reg, :mpw1_b]
  port :mpw2_b => [:xx_rv_itag_ary4_q_reg, :mpw2_b]
  port :xx_rv_itag_ary4_q_reg_scin => [:xx_rv_itag_ary4_q_reg, :scin]
  port :xx_rv_itag_ary4_d => [:xx_rv_itag_ary4_q_reg, :din]
  port [:xx_rv_itag_ary4_q_reg, :scout] => :xx_rv_itag_ary4_q_reg_scout
  port [:xx_rv_itag_ary4_q_reg, :dout] => :xx_rv_itag_ary4_q

  instance :xx_rv_itag_ary5_q_reg, TriRlmregP19
  port :vdd => [:xx_rv_itag_ary5_q_reg, :vd]
  port :gnd => [:xx_rv_itag_ary5_q_reg, :gd]
  port :clk => [:xx_rv_itag_ary5_q_reg, :clk]
  port :rst => [:xx_rv_itag_ary5_q_reg, :rst]
  port :tiup => [:xx_rv_itag_ary5_q_reg, :act]
  port :force_t => [:xx_rv_itag_ary5_q_reg, :force_t]
  port :func_sl_thold_0_b => [:xx_rv_itag_ary5_q_reg, :thold_b]
  port :d_mode => [:xx_rv_itag_ary5_q_reg, :d_mode]
  port :sg_0 => [:xx_rv_itag_ary5_q_reg, :sg]
  port :delay_lclkr => [:xx_rv_itag_ary5_q_reg, :delay_lclkr]
  port :mpw1_b => [:xx_rv_itag_ary5_q_reg, :mpw1_b]
  port :mpw2_b => [:xx_rv_itag_ary5_q_reg, :mpw2_b]
  port :xx_rv_itag_ary5_q_reg_scin => [:xx_rv_itag_ary5_q_reg, :scin]
  port :xx_rv_itag_ary5_d => [:xx_rv_itag_ary5_q_reg, :din]
  port [:xx_rv_itag_ary5_q_reg, :scout] => :xx_rv_itag_ary5_q_reg_scout
  port [:xx_rv_itag_ary5_q_reg, :dout] => :xx_rv_itag_ary5_q

  instance :xx_rv_itag_ary6_q_reg, TriRlmregP19
  port :vdd => [:xx_rv_itag_ary6_q_reg, :vd]
  port :gnd => [:xx_rv_itag_ary6_q_reg, :gd]
  port :clk => [:xx_rv_itag_ary6_q_reg, :clk]
  port :rst => [:xx_rv_itag_ary6_q_reg, :rst]
  port :tiup => [:xx_rv_itag_ary6_q_reg, :act]
  port :force_t => [:xx_rv_itag_ary6_q_reg, :force_t]
  port :func_sl_thold_0_b => [:xx_rv_itag_ary6_q_reg, :thold_b]
  port :d_mode => [:xx_rv_itag_ary6_q_reg, :d_mode]
  port :sg_0 => [:xx_rv_itag_ary6_q_reg, :sg]
  port :delay_lclkr => [:xx_rv_itag_ary6_q_reg, :delay_lclkr]
  port :mpw1_b => [:xx_rv_itag_ary6_q_reg, :mpw1_b]
  port :mpw2_b => [:xx_rv_itag_ary6_q_reg, :mpw2_b]
  port :xx_rv_itag_ary6_q_reg_scin => [:xx_rv_itag_ary6_q_reg, :scin]
  port :xx_rv_itag_ary6_d => [:xx_rv_itag_ary6_q_reg, :din]
  port [:xx_rv_itag_ary6_q_reg, :scout] => :xx_rv_itag_ary6_q_reg_scout
  port [:xx_rv_itag_ary6_q_reg, :dout] => :xx_rv_itag_ary6_q

  instance :perv_1to0_reg, TriPlat33
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :clkoff_b => [:perv_lcbor, :clkoff_b]
  port :func_sl_thold_0 => [:perv_lcbor, :thold]
  port :sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :func_sl_thold_0_b

  behavior do
    rv0_sc_act <= (((rv0_i0_act | rv0_i1_act) | reduce_or(xx_rv_itag_v_q)) | reduce_or(iu_xx_zap))
    i0_target_v <= (rv0_instr_i0_vld & ((rv0_instr_i0_t1_v | rv0_instr_i0_t2_v) | rv0_instr_i0_t3_v))
    i1_target_v <= (rv0_instr_i1_vld & ((rv0_instr_i1_t1_v | rv0_instr_i1_t2_v) | rv0_instr_i1_t3_v))
    rv0_instr_i0_s1_dep_hit <= (rv0_instr_i0_s1_dep_hit_v & (rv0_instr_i0_s1_v & (~rv0_instr_i0_s1_itag[5])))
    rv0_instr_i0_s2_dep_hit <= (rv0_instr_i0_s2_dep_hit_v & (rv0_instr_i0_s2_v & (~rv0_instr_i0_s2_itag[5])))
    rv0_instr_i0_s3_dep_hit <= (rv0_instr_i0_s3_dep_hit_v & (rv0_instr_i0_s3_v & (~rv0_instr_i0_s3_itag[5])))
    rv0_instr_i1_s1_dep_hit <= (rv0_instr_i1_s1_dep_hit_v & (rv0_instr_i1_s1_v & (~rv0_instr_i1_s1_itag[5])))
    rv0_instr_i1_s2_dep_hit <= (rv0_instr_i1_s2_dep_hit_v & (rv0_instr_i1_s2_v & (~rv0_instr_i1_s2_itag[5])))
    rv0_instr_i1_s3_dep_hit <= (rv0_instr_i1_s3_dep_hit_v & (rv0_instr_i1_s3_v & (~rv0_instr_i1_s3_itag[5])))
    tiup <= lit(1, width: 1)
    xx_rv_itag_ary0_d <= fx0_rv_itag[4..0]
    xx_rv_itag_ary1_d <= fx1_rv_itag[4..0]
    xx_rv_itag_ary2_d <= lq_rv_itag0[4..0]
    xx_rv_itag_ary3_d <= lq_rv_itag1[4..0]
    xx_rv_itag_ary4_d <= lq_rv_itag2[4..0]
    xx_rv_itag_ary5_d <= axu0_rv_itag[4..0]
    xx_rv_itag_ary6_d <= axu1_rv_itag[4..0]
    _siv_1 = cat(
      xx_rv_itag_v_reg_scout, xx_rv_itag_abort_reg_scout, xx_rv_itag_ary0_q_reg_scout,
      xx_rv_itag_ary1_q_reg_scout, xx_rv_itag_ary2_q_reg_scout, xx_rv_itag_ary3_q_reg_scout,
      xx_rv_itag_ary4_q_reg_scout, xx_rv_itag_ary5_q_reg_scout, xx_rv_itag_ary6_q_reg_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= sc_scan_out
    _unused_2 = (((rv0_instr_i0_s1_itag[6] | rv0_instr_i0_s2_itag[6]) | rv0_instr_i0_s3_itag[6]) | rv0_instr_i1_s1_itag[6])
    _unused_3 = (((_unused_2 | rv0_instr_i1_s2_itag[6]) | rv0_instr_i1_s3_itag[6]) | reduce_or(rv0_instr_i0_itag[6..5]))
    _unused_4 = (((_unused_3 | reduce_or(rv0_instr_i1_itag[6..5])) | reduce_or(fx0_rv_itag[6..5])) | reduce_or(fx1_rv_itag[6..5]))
    _unused_5 = (((_unused_4 | reduce_or(lq_rv_itag0[6..5])) | reduce_or(lq_rv_itag1[6..5])) | reduce_or(lq_rv_itag2[6..5]))
    unused <= ((_unused_5 | reduce_or(axu0_rv_itag[6..5])) | reduce_or(axu1_rv_itag[6..5]))
    sc_ta_itag <= rv0_instr_i0_itag[4..0]
    sc_tb_itag <= rv0_instr_i1_itag[4..0]
    sc_i0_s1_itag <= rv0_instr_i0_s1_itag[4..0]
    sc_i0_s2_itag <= rv0_instr_i0_s2_itag[4..0]
    sc_i0_s3_itag <= rv0_instr_i0_s3_itag[4..0]
    sc_i1_s1_itag <= rv0_instr_i1_s1_itag[4..0]
    sc_i1_s2_itag <= rv0_instr_i1_s2_itag[4..0]
    sc_i1_s3_itag <= rv0_instr_i1_s3_itag[4..0]
    sc_scan_in <= xx_rv_itag_v_reg_scout[6]
    xx_rv_itag_v_reg_scin <= cat(xx_rv_itag_v_reg_scout[5..0], xx_rv_itag_abort_reg_scout[6])
    xx_rv_itag_abort_reg_scin <= cat(xx_rv_itag_abort_reg_scout[5..0], xx_rv_itag_ary0_q_reg_scout[4])
    xx_rv_itag_ary0_q_reg_scin <= cat(xx_rv_itag_ary0_q_reg_scout[3..0], xx_rv_itag_ary1_q_reg_scout[4])
    xx_rv_itag_ary1_q_reg_scin <= cat(xx_rv_itag_ary1_q_reg_scout[3..0], xx_rv_itag_ary2_q_reg_scout[4])
    xx_rv_itag_ary2_q_reg_scin <= cat(xx_rv_itag_ary2_q_reg_scout[3..0], xx_rv_itag_ary3_q_reg_scout[4])
    xx_rv_itag_ary3_q_reg_scin <= cat(xx_rv_itag_ary3_q_reg_scout[3..0], xx_rv_itag_ary4_q_reg_scout[4])
    xx_rv_itag_ary4_q_reg_scin <= cat(xx_rv_itag_ary4_q_reg_scout[3..0], xx_rv_itag_ary5_q_reg_scout[4])
    xx_rv_itag_ary5_q_reg_scin <= cat(xx_rv_itag_ary5_q_reg_scout[3..0], xx_rv_itag_ary6_q_reg_scout[4])
    xx_rv_itag_ary6_q_reg_scin <= cat(xx_rv_itag_ary6_q_reg_scout[3..0], scan_in)
    perv_1to0_reg_din <= cat(func_sl_thold_1, sg_1)
    sg_0 <= perv_1to0_reg_q[0]
    func_sl_thold_0 <= perv_1to0_reg_q[1]
    xx_rv_itag_v_d_0_0 <= (axu1_rv_itag_vld & (~iu_xx_zap))
    xx_rv_itag_v_d_1_1 <= (axu0_rv_itag_vld & (~iu_xx_zap))
    xx_rv_itag_v_d_2_2 <= (lq_rv_itag2_vld & (~iu_xx_zap))
    xx_rv_itag_v_d_3_3 <= (lq_rv_itag1_vld & (~iu_xx_zap))
    xx_rv_itag_v_d_4_4 <= (lq_rv_itag0_vld & (~iu_xx_zap))
    xx_rv_itag_v_d_5_5 <= (fx1_rv_itag_vld & (~iu_xx_zap))
    xx_rv_itag_v_d_6_6 <= (fx0_rv_itag_vld & (~iu_xx_zap))
    xx_rv_itag_v_d <= cat(
      xx_rv_itag_v_d_6_6, xx_rv_itag_v_d_5_5, xx_rv_itag_v_d_4_4, xx_rv_itag_v_d_3_3,
      xx_rv_itag_v_d_2_2, xx_rv_itag_v_d_1_1, xx_rv_itag_v_d_0_0
    )
    xx_rv_itag_abort_d <= cat(
      fx0_rv_itag_abort, fx1_rv_itag_abort, lq_rv_itag0_abort, lq_rv_itag1_abort, lit(0, width: 1),
      axu0_rv_itag_abort, axu1_rv_itag_abort
    )
    sov <= cat(
      sc_scan_out, xx_rv_itag_v_reg_scout, xx_rv_itag_abort_reg_scout, xx_rv_itag_ary0_q_reg_scout,
      xx_rv_itag_ary1_q_reg_scout, xx_rv_itag_ary2_q_reg_scout, xx_rv_itag_ary3_q_reg_scout,
      xx_rv_itag_ary4_q_reg_scout, xx_rv_itag_ary5_q_reg_scout, xx_rv_itag_ary6_q_reg_scout
    )
  end
end
