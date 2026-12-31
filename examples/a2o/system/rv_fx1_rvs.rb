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
# //-----------------------------------------------------------------------------------------------------
# // Title:   rv_fx1_rvs.vhdl
# // Desc:    LQ Reservation Station
# //
# //-----------------------------------------------------------------------------------------------------

# dev/verilog/work/rv_fx1_rvs.v:37 (fixed configuration)
class RvFx1Rvs < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_fx1_rvs"
  end

  input :rv0_instr_i0_vld
  input :rv0_instr_i0_rte_fx1
  input :rv0_instr_i1_vld
  input :rv0_instr_i1_rte_fx1
  input :rv0_instr_i0_instr, width: 32
  input :rv0_instr_i0_ucode, width: 3
  input :rv0_instr_i0_itag, width: 7
  input :rv0_instr_i0_t1_v
  input :rv0_instr_i0_t1_p, width: 6
  input :rv0_instr_i0_t2_v
  input :rv0_instr_i0_t2_p, width: 6
  input :rv0_instr_i0_t3_v
  input :rv0_instr_i0_t3_p, width: 6
  input :rv0_instr_i0_s1_v
  input :rv0_instr_i0_s1_p, width: 6
  input :rv0_instr_i0_s1_t, width: 3
  input :rv0_instr_i0_s2_v
  input :rv0_instr_i0_s2_p, width: 6
  input :rv0_instr_i0_s2_t, width: 3
  input :rv0_instr_i0_s3_v
  input :rv0_instr_i0_s3_p, width: 6
  input :rv0_instr_i0_s3_t, width: 3
  input :rv0_instr_i0_ilat, width: 4
  input :rv0_instr_i0_isStore
  input :rv0_instr_i0_spare, width: 4
  input :rv0_instr_i0_is_brick
  input :rv0_instr_i0_brick, width: 3
  input :rv0_instr_i1_instr, width: 32
  input :rv0_instr_i1_ucode, width: 3
  input :rv0_instr_i1_itag, width: 7
  input :rv0_instr_i1_t1_v
  input :rv0_instr_i1_t1_p, width: 6
  input :rv0_instr_i1_t2_v
  input :rv0_instr_i1_t2_p, width: 6
  input :rv0_instr_i1_t3_v
  input :rv0_instr_i1_t3_p, width: 6
  input :rv0_instr_i1_s1_v
  input :rv0_instr_i1_s1_p, width: 6
  input :rv0_instr_i1_s1_t, width: 3
  input :rv0_instr_i1_s2_v
  input :rv0_instr_i1_s2_p, width: 6
  input :rv0_instr_i1_s2_t, width: 3
  input :rv0_instr_i1_s3_v
  input :rv0_instr_i1_s3_p, width: 6
  input :rv0_instr_i1_s3_t, width: 3
  input :rv0_instr_i1_ilat, width: 4
  input :rv0_instr_i1_isStore
  input :rv0_instr_i1_spare, width: 4
  input :rv0_instr_i1_is_brick
  input :rv0_instr_i1_brick, width: 3
  input :rv0_instr_i0_s1_dep_hit
  input :rv0_instr_i0_s1_itag, width: 7
  input :rv0_instr_i0_s2_dep_hit
  input :rv0_instr_i0_s2_itag, width: 7
  input :rv0_instr_i0_s3_dep_hit
  input :rv0_instr_i0_s3_itag, width: 7
  input :rv0_instr_i1_s1_dep_hit
  input :rv0_instr_i1_s1_itag, width: 7
  input :rv0_instr_i1_s2_dep_hit
  input :rv0_instr_i1_s2_itag, width: 7
  input :rv0_instr_i1_s3_dep_hit
  input :rv0_instr_i1_s3_itag, width: 7
  output :rv_iu_fx1_credit_free
  input :cp_flush
  output :rv_fx1_vld
  output :rv_fx1_s1_v
  output :rv_fx1_s1_p, width: 6
  output :rv_fx1_s2_v
  output :rv_fx1_s2_p, width: 6
  output :rv_fx1_s3_v
  output :rv_fx1_s3_p, width: 6
  output :rv_byp_fx1_vld
  output :rv_byp_fx1_itag, width: 7
  output :rv_byp_fx1_t1_v
  output :rv_byp_fx1_t2_v
  output :rv_byp_fx1_t3_v
  output :rv_byp_fx1_s1_t, width: 3
  output :rv_byp_fx1_s2_t, width: 3
  output :rv_byp_fx1_s3_t, width: 3
  output :rv_byp_fx1_ilat, width: 4
  output :rv_byp_fx1_ex0_isStore
  output :rv_fx1_ex0_itag, width: 7
  output :rv_fx1_ex0_instr, width: 32
  output :rv_fx1_ex0_ucode, width: 3
  output :rv_fx1_ex0_t1_v
  output :rv_fx1_ex0_t1_p, width: 6
  output :rv_fx1_ex0_t2_v
  output :rv_fx1_ex0_t2_p, width: 6
  output :rv_fx1_ex0_t3_v
  output :rv_fx1_ex0_t3_p, width: 6
  output :rv_fx1_ex0_s1_v
  output :rv_fx1_ex0_s3_t, width: 3
  output :rv_fx1_ex0_isStore
  output :rv_byp_fx1_s1_itag, width: 7
  output :rv_byp_fx1_s2_itag, width: 7
  output :rv_byp_fx1_s3_itag, width: 7
  input :fx1_rv_ex2_s1_abort
  input :fx1_rv_ex2_s2_abort
  input :fx1_rv_ex2_s3_abort
  input :fx0_rv_itag_abort
  input :fx1_rv_itag_abort
  input :lq_rv_ext_itag0_abort
  input :lq_rv_ext_itag1_abort
  input :axu1_rv_ext_itag_abort
  input :axu0_rv_ext_itag_abort
  input :fx0_rv_itag_vld
  input :fx0_rv_itag, width: 7
  input :fx1_rv_itag_vld
  input :fx1_rv_itag, width: 7
  input :axu0_rv_ext_itag_vld
  input :axu0_rv_ext_itag, width: 7
  input :axu1_rv_ext_itag_vld
  input :axu1_rv_ext_itag, width: 7
  input :lq_rv_ext_itag0_vld
  input :lq_rv_ext_itag0, width: 7
  input :lq_rv_itag1_vld
  input :lq_rv_itag1, width: 7
  input :lq_rv_itag1_restart
  input :lq_rv_itag1_hold
  input :lq_rv_ext_itag1_vld
  input :lq_rv_ext_itag1, width: 7
  input :lq_rv_ext_itag2_vld
  input :lq_rv_ext_itag2, width: 7
  input :lq_rv_clr_hold
  input :fx1_rv_hold_all
  output :rv_byp_fx1_ilat0_vld
  output :rv_byp_fx1_ilat1_vld
  input :rv1_fx0_ilat0_vld
  input :rv1_fx0_ilat0_itag, width: 7
  output :rv1_fx1_ilat0_vld
  output :rv1_fx1_ilat0_itag, width: 7
  output :fx1_rvs_perf_bus, width: 8
  output :fx1_rvs_dbg_bus, width: 32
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

  wire :rv0_instr_i0_dat, width: 33
  wire :rv0_instr_i1_dat, width: 33
  wire :rv0_instr_i0_dat_ex0, width: 58
  wire :rv0_instr_i1_dat_ex0, width: 58
  wire :rv0_instr_i0_ord
  wire :rv0_instr_i0_cord
  wire :rv0_instr_i0_spec
  wire :rv0_instr_i1_ord
  wire :rv0_instr_i1_cord
  wire :rv0_instr_i1_spec
  wire :rv0_i0_s1_v
  wire :rv0_i0_s1_p, width: 6
  wire :rv0_i0_s1_t, width: 3
  wire :rv0_i1_s1_v
  wire :rv0_i1_s1_p, width: 6
  wire :rv0_i1_s1_t, width: 3
  wire :rv0_i0_s1_dep_hit
  wire :rv0_i0_s1_itag, width: 7
  wire :rv0_i1_s1_dep_hit
  wire :rv0_i1_s1_itag, width: 7
  wire :fx1_rv_ord_complete
  wire :rv1_instr_dat, width: 33
  wire :rv1_instr_v
  wire :rv1_instr_ilat0_vld
  wire :rv1_instr_ilat1_vld
  wire :rv1_instr_ilat, width: 4
  wire :rv1_instr_itag, width: 7
  wire :rv1_instr_s1_itag, width: 7
  wire :rv1_instr_s2_itag, width: 7
  wire :rv1_instr_s3_itag, width: 7
  wire :ex1_credit_free
  wire :rv_ex0_act
  wire :ex0_instr_dat, width: 58
  wire :ex0_itag_d, width: 7
  wire :ex0_t1_v_d
  wire :ex0_t2_v_d
  wire :ex0_t3_v_d
  wire :ex0_s1_v_d
  wire :ex0_s3_t_d, width: 3
  wire :ex0_itag_q, width: 7
  wire :ex0_t1_v_q
  wire :ex0_t2_v_q
  wire :ex0_t3_v_q
  wire :ex0_s1_v_q
  wire :ex0_s3_t_q, width: 3
  wire :lq_rv_itag1_rst_vld
  wire :lq_rv_itag1_rst, width: 7
  wire :cp_next_itag, width: 7
  wire :siv, width: 15
  wire :sov, width: 15
  wire :func_sl_thold_0
  wire :func_sl_thold_0_b
  wire :sg_0
  wire :force_t
  wire :lq_rv_itag1_cord
  wire :q_ord_tid
  wire :rvs_empty
  wire :rv1_instr_is_brick
  wire :rv1_instr_ord
  wire :rv1_instr_spec
  wire :rvs_scan_in
  wire :rvs_scan_out
  wire :ex0_itag_reg_scin, width: 7
  wire :ex0_itag_reg_scout, width: 7
  wire :ex0_t1_v_reg_scin
  wire :ex0_t1_v_reg_scout
  wire :ex0_t2_v_reg_scin
  wire :ex0_t2_v_reg_scout
  wire :ex0_t3_v_reg_scin
  wire :ex0_t3_v_reg_scout
  wire :ex0_s1_v_reg_scin
  wire :ex0_s1_v_reg_scout
  wire :ex0_s3_t_reg_scin, width: 3
  wire :ex0_s3_t_reg_scout, width: 3
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2

  instance :rvs, RvStation34
  port :cp_flush => [:rvs, :cp_flush]
  port :cp_next_itag => [:rvs, :cp_next_itag]
  port :rv0_instr_i0_vld => [:rvs, :rv0_instr_i0_vld]
  port :rv0_instr_i0_rte_fx1 => [:rvs, :rv0_instr_i0_rte]
  port :rv0_instr_i1_vld => [:rvs, :rv0_instr_i1_vld]
  port :rv0_instr_i1_rte_fx1 => [:rvs, :rv0_instr_i1_rte]
  port :rv0_instr_i0_dat => [:rvs, :rv0_instr_i0_dat]
  port :rv0_instr_i0_dat_ex0 => [:rvs, :rv0_instr_i0_dat_ex0]
  port :rv0_instr_i0_itag => [:rvs, :rv0_instr_i0_itag]
  port :rv0_instr_i0_ord => [:rvs, :rv0_instr_i0_ord]
  port :rv0_instr_i0_cord => [:rvs, :rv0_instr_i0_cord]
  port :rv0_instr_i0_spec => [:rvs, :rv0_instr_i0_spec]
  port :rv0_i0_s1_v => [:rvs, :rv0_instr_i0_s1_v]
  port :rv0_i0_s1_dep_hit => [:rvs, :rv0_instr_i0_s1_dep_hit]
  port :rv0_i0_s1_itag => [:rvs, :rv0_instr_i0_s1_itag]
  port :rv0_instr_i0_s2_v => [:rvs, :rv0_instr_i0_s2_v]
  port :rv0_instr_i0_s2_dep_hit => [:rvs, :rv0_instr_i0_s2_dep_hit]
  port :rv0_instr_i0_s2_itag => [:rvs, :rv0_instr_i0_s2_itag]
  port :rv0_instr_i0_s3_v => [:rvs, :rv0_instr_i0_s3_v]
  port :rv0_instr_i0_s3_dep_hit => [:rvs, :rv0_instr_i0_s3_dep_hit]
  port :rv0_instr_i0_s3_itag => [:rvs, :rv0_instr_i0_s3_itag]
  port :rv0_instr_i0_is_brick => [:rvs, :rv0_instr_i0_is_brick]
  port :rv0_instr_i0_brick => [:rvs, :rv0_instr_i0_brick]
  port :rv0_instr_i0_ilat => [:rvs, :rv0_instr_i0_ilat]
  port :rv0_instr_i1_dat => [:rvs, :rv0_instr_i1_dat]
  port :rv0_instr_i1_dat_ex0 => [:rvs, :rv0_instr_i1_dat_ex0]
  port :rv0_instr_i1_itag => [:rvs, :rv0_instr_i1_itag]
  port :rv0_instr_i1_ord => [:rvs, :rv0_instr_i1_ord]
  port :rv0_instr_i1_cord => [:rvs, :rv0_instr_i1_cord]
  port :rv0_instr_i1_spec => [:rvs, :rv0_instr_i1_spec]
  port :rv0_i1_s1_v => [:rvs, :rv0_instr_i1_s1_v]
  port :rv0_i1_s1_dep_hit => [:rvs, :rv0_instr_i1_s1_dep_hit]
  port :rv0_i1_s1_itag => [:rvs, :rv0_instr_i1_s1_itag]
  port :rv0_instr_i1_s2_v => [:rvs, :rv0_instr_i1_s2_v]
  port :rv0_instr_i1_s2_dep_hit => [:rvs, :rv0_instr_i1_s2_dep_hit]
  port :rv0_instr_i1_s2_itag => [:rvs, :rv0_instr_i1_s2_itag]
  port :rv0_instr_i1_s3_v => [:rvs, :rv0_instr_i1_s3_v]
  port :rv0_instr_i1_s3_dep_hit => [:rvs, :rv0_instr_i1_s3_dep_hit]
  port :rv0_instr_i1_s3_itag => [:rvs, :rv0_instr_i1_s3_itag]
  port :rv0_instr_i1_is_brick => [:rvs, :rv0_instr_i1_is_brick]
  port :rv0_instr_i1_brick => [:rvs, :rv0_instr_i1_brick]
  port :rv0_instr_i1_ilat => [:rvs, :rv0_instr_i1_ilat]
  port :fx0_rv_itag_vld => [:rvs, :fx0_rv_itag_vld]
  port :fx0_rv_itag => [:rvs, :fx0_rv_itag]
  port :fx1_rv_itag_vld => [:rvs, :fx1_rv_itag_vld]
  port :fx1_rv_itag => [:rvs, :fx1_rv_itag]
  port :axu0_rv_ext_itag_vld => [:rvs, :axu0_rv_itag_vld]
  port :axu0_rv_ext_itag => [:rvs, :axu0_rv_itag]
  port :axu1_rv_ext_itag_vld => [:rvs, :axu1_rv_itag_vld]
  port :axu1_rv_ext_itag => [:rvs, :axu1_rv_itag]
  port :lq_rv_ext_itag0_vld => [:rvs, :lq_rv_itag0_vld]
  port :lq_rv_ext_itag0 => [:rvs, :lq_rv_itag0]
  port :lq_rv_ext_itag1_vld => [:rvs, :lq_rv_itag1_vld]
  port :lq_rv_ext_itag1 => [:rvs, :lq_rv_itag1]
  port :lq_rv_ext_itag2_vld => [:rvs, :lq_rv_itag2_vld]
  port :lq_rv_ext_itag2 => [:rvs, :lq_rv_itag2]
  port :fx0_rv_itag_abort => [:rvs, :fx0_rv_itag_abort]
  port :fx1_rv_itag_abort => [:rvs, :fx1_rv_itag_abort]
  port :axu0_rv_ext_itag_abort => [:rvs, :axu0_rv_itag_abort]
  port :axu1_rv_ext_itag_abort => [:rvs, :axu1_rv_itag_abort]
  port :lq_rv_ext_itag0_abort => [:rvs, :lq_rv_itag0_abort]
  port :lq_rv_ext_itag1_abort => [:rvs, :lq_rv_itag1_abort]
  port :lq_rv_itag1_restart => [:rvs, :lq_rv_itag1_restart]
  port :lq_rv_itag1_hold => [:rvs, :lq_rv_itag1_hold]
  port :lq_rv_itag1_cord => [:rvs, :lq_rv_itag1_cord]
  port :lq_rv_itag1_rst_vld => [:rvs, :lq_rv_itag1_rst_vld]
  port :lq_rv_itag1_rst => [:rvs, :lq_rv_itag1_rst]
  port :lq_rv_clr_hold => [:rvs, :lq_rv_clr_hold]
  port :fx1_rv_ex2_s1_abort => [:rvs, :xx_rv_ex2_s1_abort]
  port :fx1_rv_ex2_s2_abort => [:rvs, :xx_rv_ex2_s2_abort]
  port :fx1_rv_ex2_s3_abort => [:rvs, :xx_rv_ex2_s3_abort]
  port :fx1_rv_hold_all => [:rvs, :q_hold_all]
  port :fx1_rv_ord_complete => [:rvs, :q_ord_complete]
  port [:rvs, :q_ord_tid] => :q_ord_tid
  port :rv1_fx0_ilat0_vld => [:rvs, :rv1_other_ilat0_vld]
  port :rv1_fx0_ilat0_itag => [:rvs, :rv1_other_ilat0_itag]
  port [:rvs, :rv1_other_ilat0_vld_out] => :rv1_fx1_ilat0_vld
  port [:rvs, :rv1_other_ilat0_itag_out] => :rv1_fx1_ilat0_itag
  port [:rvs, :rv1_instr_vld] => :rv1_instr_v
  port [:rvs, :rv1_instr_dat] => :rv1_instr_dat
  port [:rvs, :rv1_instr_spec] => :rv1_instr_spec
  port [:rvs, :rv1_instr_ord] => :rv1_instr_ord
  port [:rvs, :rv1_instr_is_brick] => :rv1_instr_is_brick
  port [:rvs, :rv1_instr_itag] => :rv1_instr_itag
  port [:rvs, :rv1_instr_ilat] => :rv1_instr_ilat
  port [:rvs, :rv1_instr_ilat0_vld] => :rv1_instr_ilat0_vld
  port [:rvs, :rv1_instr_ilat1_vld] => :rv1_instr_ilat1_vld
  port [:rvs, :rv1_instr_s1_itag] => :rv1_instr_s1_itag
  port [:rvs, :rv1_instr_s2_itag] => :rv1_instr_s2_itag
  port [:rvs, :rv1_instr_s3_itag] => :rv1_instr_s3_itag
  port [:rvs, :ex0_instr_dat] => :ex0_instr_dat
  port [:rvs, :ex1_credit_free] => :ex1_credit_free
  port [:rvs, :rvs_empty] => :rvs_empty
  port [:rvs, :rvs_perf_bus] => :fx1_rvs_perf_bus
  port [:rvs, :rvs_dbg_bus] => :fx1_rvs_dbg_bus
  port :vdd => [:rvs, :vdd]
  port :gnd => [:rvs, :gnd]
  port :clk => [:rvs, :clk]
  port :rst => [:rvs, :rst]
  port :sg_1 => [:rvs, :sg_1]
  port :func_sl_thold_1 => [:rvs, :func_sl_thold_1]
  port :ccflush_dc => [:rvs, :ccflush_dc]
  port :act_dis => [:rvs, :act_dis]
  port :clkoff_b => [:rvs, :clkoff_b]
  port :d_mode => [:rvs, :d_mode]
  port :delay_lclkr => [:rvs, :delay_lclkr]
  port :mpw1_b => [:rvs, :mpw1_b]
  port :mpw2_b => [:rvs, :mpw2_b]
  port :rvs_scan_in => [:rvs, :scan_in]
  port [:rvs, :scan_out] => :rvs_scan_out

  instance :ex0_itag_reg, TriRlmregP31
  port :vdd => [:ex0_itag_reg, :vd]
  port :gnd => [:ex0_itag_reg, :gd]
  port :clk => [:ex0_itag_reg, :clk]
  port :rst => [:ex0_itag_reg, :rst]
  port :rv_ex0_act => [:ex0_itag_reg, :act]
  port :force_t => [:ex0_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_itag_reg, :thold_b]
  port :d_mode => [:ex0_itag_reg, :d_mode]
  port :sg_0 => [:ex0_itag_reg, :sg]
  port :delay_lclkr => [:ex0_itag_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_itag_reg, :mpw1_b]
  port :mpw2_b => [:ex0_itag_reg, :mpw2_b]
  port :ex0_itag_reg_scin => [:ex0_itag_reg, :scin]
  port :ex0_itag_d => [:ex0_itag_reg, :din]
  port [:ex0_itag_reg, :scout] => :ex0_itag_reg_scout
  port [:ex0_itag_reg, :dout] => :ex0_itag_q

  instance :ex0_t1_v_reg, TriRlmlatchP
  port :vdd => [:ex0_t1_v_reg, :vd]
  port :gnd => [:ex0_t1_v_reg, :gd]
  port :clk => [:ex0_t1_v_reg, :clk]
  port :rst => [:ex0_t1_v_reg, :rst]
  port :rv_ex0_act => [:ex0_t1_v_reg, :act]
  port :force_t => [:ex0_t1_v_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_t1_v_reg, :thold_b]
  port :d_mode => [:ex0_t1_v_reg, :d_mode]
  port :sg_0 => [:ex0_t1_v_reg, :sg]
  port :delay_lclkr => [:ex0_t1_v_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_t1_v_reg, :mpw1_b]
  port :mpw2_b => [:ex0_t1_v_reg, :mpw2_b]
  port :ex0_t1_v_reg_scin => [:ex0_t1_v_reg, :scin]
  port :ex0_t1_v_d => [:ex0_t1_v_reg, :din]
  port [:ex0_t1_v_reg, :scout] => :ex0_t1_v_reg_scout
  port [:ex0_t1_v_reg, :dout] => :ex0_t1_v_q

  instance :ex0_t2_v_reg, TriRlmlatchP
  port :vdd => [:ex0_t2_v_reg, :vd]
  port :gnd => [:ex0_t2_v_reg, :gd]
  port :clk => [:ex0_t2_v_reg, :clk]
  port :rst => [:ex0_t2_v_reg, :rst]
  port :rv_ex0_act => [:ex0_t2_v_reg, :act]
  port :force_t => [:ex0_t2_v_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_t2_v_reg, :thold_b]
  port :d_mode => [:ex0_t2_v_reg, :d_mode]
  port :sg_0 => [:ex0_t2_v_reg, :sg]
  port :delay_lclkr => [:ex0_t2_v_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_t2_v_reg, :mpw1_b]
  port :mpw2_b => [:ex0_t2_v_reg, :mpw2_b]
  port :ex0_t2_v_reg_scin => [:ex0_t2_v_reg, :scin]
  port :ex0_t2_v_d => [:ex0_t2_v_reg, :din]
  port [:ex0_t2_v_reg, :scout] => :ex0_t2_v_reg_scout
  port [:ex0_t2_v_reg, :dout] => :ex0_t2_v_q

  instance :ex0_t3_v_reg, TriRlmlatchP
  port :vdd => [:ex0_t3_v_reg, :vd]
  port :gnd => [:ex0_t3_v_reg, :gd]
  port :clk => [:ex0_t3_v_reg, :clk]
  port :rst => [:ex0_t3_v_reg, :rst]
  port :rv_ex0_act => [:ex0_t3_v_reg, :act]
  port :force_t => [:ex0_t3_v_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_t3_v_reg, :thold_b]
  port :d_mode => [:ex0_t3_v_reg, :d_mode]
  port :sg_0 => [:ex0_t3_v_reg, :sg]
  port :delay_lclkr => [:ex0_t3_v_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_t3_v_reg, :mpw1_b]
  port :mpw2_b => [:ex0_t3_v_reg, :mpw2_b]
  port :ex0_t3_v_reg_scin => [:ex0_t3_v_reg, :scin]
  port :ex0_t3_v_d => [:ex0_t3_v_reg, :din]
  port [:ex0_t3_v_reg, :scout] => :ex0_t3_v_reg_scout
  port [:ex0_t3_v_reg, :dout] => :ex0_t3_v_q

  instance :ex0_s1_v_reg, TriRlmlatchP
  port :vdd => [:ex0_s1_v_reg, :vd]
  port :gnd => [:ex0_s1_v_reg, :gd]
  port :clk => [:ex0_s1_v_reg, :clk]
  port :rst => [:ex0_s1_v_reg, :rst]
  port :rv_ex0_act => [:ex0_s1_v_reg, :act]
  port :force_t => [:ex0_s1_v_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_s1_v_reg, :thold_b]
  port :d_mode => [:ex0_s1_v_reg, :d_mode]
  port :sg_0 => [:ex0_s1_v_reg, :sg]
  port :delay_lclkr => [:ex0_s1_v_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_s1_v_reg, :mpw1_b]
  port :mpw2_b => [:ex0_s1_v_reg, :mpw2_b]
  port :ex0_s1_v_reg_scin => [:ex0_s1_v_reg, :scin]
  port :ex0_s1_v_d => [:ex0_s1_v_reg, :din]
  port [:ex0_s1_v_reg, :scout] => :ex0_s1_v_reg_scout
  port [:ex0_s1_v_reg, :dout] => :ex0_s1_v_q

  instance :ex0_s3_t_reg, TriRlmregP22
  port :vdd => [:ex0_s3_t_reg, :vd]
  port :gnd => [:ex0_s3_t_reg, :gd]
  port :clk => [:ex0_s3_t_reg, :clk]
  port :rst => [:ex0_s3_t_reg, :rst]
  port :rv_ex0_act => [:ex0_s3_t_reg, :act]
  port :force_t => [:ex0_s3_t_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_s3_t_reg, :thold_b]
  port :d_mode => [:ex0_s3_t_reg, :d_mode]
  port :sg_0 => [:ex0_s3_t_reg, :sg]
  port :delay_lclkr => [:ex0_s3_t_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_s3_t_reg, :mpw1_b]
  port :mpw2_b => [:ex0_s3_t_reg, :mpw2_b]
  port :ex0_s3_t_reg_scin => [:ex0_s3_t_reg, :scin]
  port :ex0_s3_t_d => [:ex0_s3_t_reg, :din]
  port [:ex0_s3_t_reg, :scout] => :ex0_s3_t_reg_scout
  port [:ex0_s3_t_reg, :dout] => :ex0_s3_t_q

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
    rv0_i0_s1_v <= mux((rv0_instr_i0_isStore == lit(1, width: 1)), rv0_instr_i0_s3_v, rv0_instr_i0_s1_v)
    rv0_i0_s1_p <= mux((rv0_instr_i0_isStore == lit(1, width: 1)), rv0_instr_i0_s3_p, rv0_instr_i0_s1_p)
    rv0_i0_s1_t <= mux((rv0_instr_i0_isStore == lit(1, width: 1)), rv0_instr_i0_s3_t, rv0_instr_i0_s1_t)
    rv0_i0_s1_dep_hit <= mux((rv0_instr_i0_isStore == lit(1, width: 1)), rv0_instr_i0_s3_dep_hit, rv0_instr_i0_s1_dep_hit)
    rv0_i0_s1_itag <= mux((rv0_instr_i0_isStore == lit(1, width: 1)), rv0_instr_i0_s3_itag, rv0_instr_i0_s1_itag)
    rv0_i1_s1_v <= mux((rv0_instr_i1_isStore == lit(1, width: 1)), rv0_instr_i1_s3_v, rv0_instr_i1_s1_v)
    rv0_i1_s1_p <= mux((rv0_instr_i1_isStore == lit(1, width: 1)), rv0_instr_i1_s3_p, rv0_instr_i1_s1_p)
    rv0_i1_s1_t <= mux((rv0_instr_i1_isStore == lit(1, width: 1)), rv0_instr_i1_s3_t, rv0_instr_i1_s1_t)
    rv0_i1_s1_dep_hit <= mux((rv0_instr_i1_isStore == lit(1, width: 1)), rv0_instr_i1_s3_dep_hit, rv0_instr_i1_s1_dep_hit)
    rv0_i1_s1_itag <= mux((rv0_instr_i1_isStore == lit(1, width: 1)), rv0_instr_i1_s3_itag, rv0_instr_i1_s1_itag)
    rv0_instr_i0_dat <= cat(
      (rv0_instr_i0_t1_v & (~rv0_instr_i0_isStore)), (rv0_instr_i0_t2_v & (~rv0_instr_i0_isStore)),
      (rv0_instr_i0_t3_v & (~rv0_instr_i0_isStore)), rv0_i0_s1_v, rv0_i0_s1_p, rv0_i0_s1_t,
      rv0_instr_i0_s2_v, rv0_instr_i0_s2_p, rv0_instr_i0_s2_t, rv0_instr_i0_s3_v, rv0_instr_i0_s3_p,
      rv0_instr_i0_s3_t
    )
    rv0_instr_i0_dat_ex0 <= cat(
      rv0_instr_i0_instr, rv0_instr_i0_ucode, rv0_instr_i0_t1_p, rv0_instr_i0_t2_p, rv0_instr_i0_t3_p,
      rv0_instr_i0_isStore, rv0_instr_i0_spare
    )
    rv0_instr_i1_dat <= cat(
      (rv0_instr_i1_t1_v & (~rv0_instr_i1_isStore)), (rv0_instr_i1_t2_v & (~rv0_instr_i1_isStore)),
      (rv0_instr_i1_t3_v & (~rv0_instr_i1_isStore)), rv0_i1_s1_v, rv0_i1_s1_p, rv0_i1_s1_t,
      rv0_instr_i1_s2_v, rv0_instr_i1_s2_p, rv0_instr_i1_s2_t, rv0_instr_i1_s3_v, rv0_instr_i1_s3_p,
      rv0_instr_i1_s3_t
    )
    rv0_instr_i1_dat_ex0 <= cat(
      rv0_instr_i1_instr, rv0_instr_i1_ucode, rv0_instr_i1_t1_p, rv0_instr_i1_t2_p, rv0_instr_i1_t3_p,
      rv0_instr_i1_isStore, rv0_instr_i1_spare
    )
    rv0_instr_i0_ord <= lit(0, width: 1)
    rv0_instr_i0_cord <= lit(0, width: 1)
    rv0_instr_i0_spec <= lit(0, width: 1)
    rv0_instr_i1_ord <= lit(0, width: 1)
    rv0_instr_i1_cord <= lit(0, width: 1)
    rv0_instr_i1_spec <= lit(0, width: 1)
    lq_rv_itag1_cord <= lit(0, width: 1)
    fx1_rv_ord_complete <= lit(0, width: 1)
    cp_next_itag <= lit(0, width: 7)
    rv_iu_fx1_credit_free <= ex1_credit_free
    rv_fx1_vld <= rv1_instr_v
    rv_fx1_s1_v <= rv1_instr_dat[29]
    rv_fx1_s1_p <= rv1_instr_dat[28..23]
    rv_fx1_s2_v <= rv1_instr_dat[19]
    rv_fx1_s2_p <= rv1_instr_dat[18..13]
    rv_fx1_s3_v <= rv1_instr_dat[9]
    rv_fx1_s3_p <= rv1_instr_dat[8..3]
    rv_byp_fx1_vld <= rv1_instr_v
    rv_byp_fx1_itag <= rv1_instr_itag
    rv_byp_fx1_s1_itag <= rv1_instr_s1_itag
    rv_byp_fx1_s2_itag <= rv1_instr_s2_itag
    rv_byp_fx1_s3_itag <= rv1_instr_s3_itag
    rv_byp_fx1_t1_v <= rv1_instr_dat[32]
    rv_byp_fx1_t2_v <= rv1_instr_dat[31]
    rv_byp_fx1_t3_v <= rv1_instr_dat[30]
    rv_byp_fx1_s1_t <= rv1_instr_dat[22..20]
    rv_byp_fx1_s2_t <= rv1_instr_dat[12..10]
    rv_byp_fx1_s3_t <= rv1_instr_dat[2..0]
    rv_byp_fx1_ilat <= rv1_instr_ilat
    rv_byp_fx1_ilat0_vld <= rv1_instr_ilat0_vld
    rv_byp_fx1_ilat1_vld <= rv1_instr_ilat1_vld
    rv_ex0_act <= reduce_or(rv1_instr_v)
    rv_fx1_ex0_instr <= ex0_instr_dat[57..26]
    rv_fx1_ex0_ucode <= ex0_instr_dat[25..23]
    rv_fx1_ex0_t1_p <= ex0_instr_dat[22..17]
    rv_fx1_ex0_t2_p <= ex0_instr_dat[16..11]
    rv_fx1_ex0_t3_p <= ex0_instr_dat[10..5]
    rv_byp_fx1_ex0_isStore <= ex0_instr_dat[4]
    rv_fx1_ex0_isStore <= ex0_instr_dat[4]
    ex0_itag_d <= rv1_instr_itag
    ex0_t1_v_d <= rv1_instr_dat[32]
    ex0_t2_v_d <= rv1_instr_dat[31]
    ex0_t3_v_d <= rv1_instr_dat[30]
    ex0_s1_v_d <= rv1_instr_dat[29]
    ex0_s3_t_d <= rv1_instr_dat[2..0]
    rv_fx1_ex0_itag <= ex0_itag_q
    rv_fx1_ex0_t1_v <= ex0_t1_v_q
    rv_fx1_ex0_t2_v <= ex0_t2_v_q
    rv_fx1_ex0_t3_v <= ex0_t3_v_q
    rv_fx1_ex0_s1_v <= ex0_s1_v_q
    rv_fx1_ex0_s3_t <= ex0_s3_t_q
    lq_rv_itag1_rst_vld <= lq_rv_itag1_vld
    lq_rv_itag1_rst <= lq_rv_itag1
    _siv_1 = cat(
      ex0_itag_reg_scout, ex0_t1_v_reg_scout, ex0_t2_v_reg_scout, ex0_t3_v_reg_scout,
      ex0_s1_v_reg_scout, ex0_s3_t_reg_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= rvs_scan_out
    rvs_scan_in <= ex0_itag_reg_scout[6]
    ex0_itag_reg_scin <= cat(ex0_itag_reg_scout[5..0], ex0_t1_v_reg_scout)
    ex0_t1_v_reg_scin <= ex0_t2_v_reg_scout
    ex0_t2_v_reg_scin <= ex0_t3_v_reg_scout
    ex0_t3_v_reg_scin <= ex0_s1_v_reg_scout
    ex0_s1_v_reg_scin <= ex0_s3_t_reg_scout[2]
    ex0_s3_t_reg_scin <= cat(ex0_s3_t_reg_scout[1..0], scan_in)
    perv_1to0_reg_din <= cat(func_sl_thold_1, sg_1)
    sg_0 <= perv_1to0_reg_q[0]
    func_sl_thold_0 <= perv_1to0_reg_q[1]
    sov <= cat(
      rvs_scan_out, ex0_itag_reg_scout, ex0_t1_v_reg_scout, ex0_t2_v_reg_scout, ex0_t3_v_reg_scout,
      ex0_s1_v_reg_scout, ex0_s3_t_reg_scout
    )
  end
end
