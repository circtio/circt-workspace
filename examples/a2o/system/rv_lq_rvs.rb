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
# // Title:   rv_lq_rvs.vhdl
# // Desc:    LQ Reservation Station
# //
# //-----------------------------------------------------------------------------------------------------

# dev/verilog/work/rv_lq_rvs.v:37 (fixed configuration)
class RvLqRvs < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_lq_rvs"
  end

  input :rv0_instr_i0_vld
  input :rv0_instr_i0_rte
  input :rv0_instr_i0_instr, width: 32
  input :rv0_instr_i0_ucode, width: 3
  input :rv0_instr_i0_ucode_cnt, width: 3
  input :rv0_instr_i0_itag, width: 7
  input :rv0_instr_i0_ord
  input :rv0_instr_i0_cord
  input :rv0_instr_i0_spec
  input :rv0_instr_i0_t1_v
  input :rv0_instr_i0_t1_p, width: 6
  input :rv0_instr_i0_t2_v
  input :rv0_instr_i0_t2_p, width: 6
  input :rv0_instr_i0_t2_t, width: 3
  input :rv0_instr_i0_t3_v
  input :rv0_instr_i0_t3_p, width: 6
  input :rv0_instr_i0_t3_t, width: 3
  input :rv0_instr_i0_s1_v
  input :rv0_instr_i0_s1_p, width: 6
  input :rv0_instr_i0_s1_t, width: 3
  input :rv0_instr_i0_s2_v
  input :rv0_instr_i0_s2_p, width: 6
  input :rv0_instr_i0_s2_t, width: 3
  input :rv0_instr_i0_isLoad
  input :rv0_instr_i0_spare, width: 4
  input :rv0_instr_i0_is_brick
  input :rv0_instr_i0_brick, width: 3
  input :rv0_instr_i1_vld
  input :rv0_instr_i1_rte
  input :rv0_instr_i1_instr, width: 32
  input :rv0_instr_i1_ucode, width: 3
  input :rv0_instr_i1_ucode_cnt, width: 3
  input :rv0_instr_i1_itag, width: 7
  input :rv0_instr_i1_ord
  input :rv0_instr_i1_cord
  input :rv0_instr_i1_spec
  input :rv0_instr_i1_t1_v
  input :rv0_instr_i1_t1_p, width: 6
  input :rv0_instr_i1_t2_v
  input :rv0_instr_i1_t2_p, width: 6
  input :rv0_instr_i1_t2_t, width: 3
  input :rv0_instr_i1_t3_v
  input :rv0_instr_i1_t3_p, width: 6
  input :rv0_instr_i1_t3_t, width: 3
  input :rv0_instr_i1_s1_v
  input :rv0_instr_i1_s1_p, width: 6
  input :rv0_instr_i1_s1_t, width: 3
  input :rv0_instr_i1_s2_v
  input :rv0_instr_i1_s2_p, width: 6
  input :rv0_instr_i1_s2_t, width: 3
  input :rv0_instr_i1_isLoad
  input :rv0_instr_i1_spare, width: 4
  input :rv0_instr_i1_is_brick
  input :rv0_instr_i1_brick, width: 3
  input :rv0_instr_i0_s1_dep_hit
  input :rv0_instr_i0_s1_itag, width: 7
  input :rv0_instr_i0_s2_dep_hit
  input :rv0_instr_i0_s2_itag, width: 7
  input :rv0_instr_i1_s1_dep_hit
  input :rv0_instr_i1_s1_itag, width: 7
  input :rv0_instr_i1_s2_dep_hit
  input :rv0_instr_i1_s2_itag, width: 7
  output :rv_iu_lq_credit_free
  input :cp_flush
  input :cp_next_itag, width: 7
  output :rv_lq_vld
  output :rv_lq_itag, width: 7
  output :rv_lq_isLoad
  output :rv_lq_t1_v
  output :rv_lq_t3_v
  output :rv_lq_t3_t, width: 3
  output :rv_lq_s1_v
  output :rv_lq_s1_p, width: 6
  output :rv_lq_s1_t, width: 3
  output :rv_lq_s2_v
  output :rv_lq_s2_p, width: 6
  output :rv_lq_s2_t, width: 3
  output :rv_lq_ex0_s1_itag, width: 7
  output :rv_lq_ex0_s2_itag, width: 7
  output :rv_lq_ex0_itag, width: 7
  output :rv_lq_ex0_instr, width: 32
  output :rv_lq_ex0_ucode, width: 3
  output :rv_lq_ex0_ucode_cnt, width: 3
  output :rv_lq_ex0_spec
  output :rv_lq_ex0_t1_v
  output :rv_lq_ex0_t1_p, width: 6
  output :rv_lq_ex0_t3_p, width: 6
  output :rv_lq_ex0_s1_v
  output :rv_lq_ex0_s2_v
  output :rv_lq_ex0_s2_t, width: 3
  output :rv_lq_rvs_empty
  input :lq_rv_ex2_s1_abort
  input :lq_rv_ex2_s2_abort
  input :fx0_rv_ext_itag_abort
  input :fx1_rv_ext_itag_abort
  input :lq_rv_itag0_abort
  input :lq_rv_itag1_abort
  input :axu0_rv_ext_itag_abort
  input :axu1_rv_ext_itag_abort
  input :fx0_rv_ext_itag_vld
  input :fx0_rv_ext_itag, width: 7
  input :fx1_rv_ext_itag_vld
  input :fx1_rv_ext_itag, width: 7
  input :axu0_rv_ext_itag_vld
  input :axu0_rv_ext_itag, width: 7
  input :axu1_rv_ext_itag_vld
  input :axu1_rv_ext_itag, width: 7
  input :lq_rv_itag0_vld
  input :lq_rv_itag0, width: 7
  input :lq_rv_itag1_vld
  input :lq_rv_itag1, width: 7
  input :lq_rv_itag1_restart
  input :lq_rv_itag1_hold
  input :lq_rv_itag1_cord
  input :lq_rv_itag2_vld
  input :lq_rv_itag2, width: 7
  input :lq_rv_clr_hold
  input :lq_rv_ord_complete
  input :lq_rv_hold_all
  output :lq_rv_ext_itag0_vld
  output :lq_rv_ext_itag1_vld
  output :lq_rv_ext_itag2_vld
  output :lq_rv_ext_itag0_abort
  output :lq_rv_ext_itag1_abort
  output :lq_rv_ext_itag0, width: 7
  output :lq_rv_ext_itag1, width: 7
  output :lq_rv_ext_itag2, width: 7
  output :lq_rvs_perf_bus, width: 8
  output :lq_rvs_dbg_bus, width: 32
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
  wire :rv0_instr_i0_dat, width: 26
  wire :rv0_instr_i1_dat, width: 26
  wire :rv0_instr_i0_dat_ex0, width: 54
  wire :rv0_instr_i1_dat_ex0, width: 54
  wire :rv0_instr_i0_ilat, width: 4
  wire :rv0_instr_i1_ilat, width: 4
  wire :rv0_instr_i0_s3_dep_hit
  wire :rv0_instr_i0_s3_itag, width: 7
  wire :rv0_instr_i1_s3_dep_hit
  wire :rv0_instr_i1_s3_itag, width: 7
  wire :lq_rv_ex2_s3_abort
  wire :rv0_instr_i0_s3_v
  wire :rv0_instr_i1_s3_v
  wire :rv0_i0_t3_v
  wire :rv0_i0_t3_p, width: 6
  wire :rv0_i0_t3_t, width: 3
  wire :rv0_i1_t3_v
  wire :rv0_i1_t3_p, width: 6
  wire :rv0_i1_t3_t, width: 3
  wire :rv1_instr_dat, width: 26
  wire :rv1_instr_v
  wire :rv1_instr_spec
  wire :rv1_instr_ilat, width: 4
  wire :rv1_instr_itag, width: 7
  wire :rv1_instr_s1_itag, width: 7
  wire :rv1_instr_s2_itag, width: 7
  wire :rv1_instr_s3_itag, width: 7
  wire :ex1_credit_free
  wire :rv1_instr_is_brick
  wire :rv1_other_ilat0_vld
  wire :rv1_other_ilat0_itag, width: 7
  wire :rv1_instr_ilat0_vld
  wire :rv1_instr_ilat1_vld
  wire :rv_ex0_act
  wire :ex0_instr_dat, width: 54
  wire :ex0_s1_itag_d, width: 7
  wire :ex0_s2_itag_d, width: 7
  wire :ex0_itag_d, width: 7
  wire :ex0_spec_d
  wire :ex0_t1_v_d
  wire :ex0_s1_v_d
  wire :ex0_s2_v_d
  wire :ex0_s2_t_d, width: 3
  wire :ex0_s1_itag_q, width: 7
  wire :ex0_s2_itag_q, width: 7
  wire :ex0_itag_q, width: 7
  wire :ex0_spec_q
  wire :ex0_t1_v_q
  wire :ex0_s1_v_q
  wire :ex0_s2_v_q
  wire :ex0_s2_t_q, width: 3
  wire :lq_rv_itag1_rst_vld
  wire :lq_rv_itag1_rst, width: 7
  wire :q_ord_complete
  wire :lq_rv_ext_itag0_vld_d
  wire :lq_rv_ext_itag1_vld_d
  wire :lq_rv_ext_itag2_vld_d
  wire :cp_next_itag_q, width: 7
  wire :cp_flush_q
  wire :rvs_empty
  wire :siv, width: 63
  wire :sov, width: 63
  wire :func_sl_thold_0
  wire :func_sl_thold_0_b
  wire :sg_0
  wire :force_t
  wire :q_ord_tid
  wire :rv1_other_ilat0_vld_out
  wire :rv1_other_ilat0_itag_out, width: 7
  wire :rv1_instr_ord
  wire :rvs_scan_in
  wire :rvs_scan_out
  wire :cp_flush_reg_scin
  wire :cp_flush_reg_scout
  wire :ex0_s1_itag_reg_scin, width: 7
  wire :ex0_s1_itag_reg_scout, width: 7
  wire :ex0_s2_itag_reg_scin, width: 7
  wire :ex0_s2_itag_reg_scout, width: 7
  wire :ex0_itag_reg_scin, width: 7
  wire :ex0_itag_reg_scout, width: 7
  wire :ex0_spec_reg_scin
  wire :ex0_spec_reg_scout
  wire :ex0_t1_v_reg_scin
  wire :ex0_t1_v_reg_scout
  wire :ex0_s1_v_reg_scin
  wire :ex0_s1_v_reg_scout
  wire :ex0_s2_v_reg_scin
  wire :ex0_s2_v_reg_scout
  wire :ex0_s2_t_reg_scin, width: 3
  wire :ex0_s2_t_reg_scout, width: 3
  wire :lq_rv_ext_itag0_vld_reg_scin
  wire :lq_rv_ext_itag0_vld_reg_scout
  wire :lq_rv_ext_itag0_abort_reg_scin
  wire :lq_rv_ext_itag0_abort_reg_scout
  wire :lq_rv_ext_itag0_reg_scin, width: 7
  wire :lq_rv_ext_itag0_reg_scout, width: 7
  wire :lq_rv_ext_itag1_vld_reg_scin
  wire :lq_rv_ext_itag1_vld_reg_scout
  wire :lq_rv_ext_itag1_abort_reg_scin
  wire :lq_rv_ext_itag1_abort_reg_scout
  wire :lq_rv_ext_itag1_reg_scin, width: 7
  wire :lq_rv_ext_itag1_reg_scout, width: 7
  wire :lq_rv_ext_itag2_vld_reg_scin
  wire :lq_rv_ext_itag2_vld_reg_scout
  wire :lq_rv_ext_itag2_reg_scin, width: 7
  wire :lq_rv_ext_itag2_reg_scout, width: 7
  wire :cp_next_itag_reg_scin, width: 7
  wire :cp_next_itag_reg_scout, width: 7
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2

  instance :rvs, RvStation35
  port :cp_flush => [:rvs, :cp_flush]
  port :cp_next_itag_q => [:rvs, :cp_next_itag]
  port :rv0_instr_i0_vld => [:rvs, :rv0_instr_i0_vld]
  port :rv0_instr_i0_rte => [:rvs, :rv0_instr_i0_rte]
  port :rv0_instr_i1_vld => [:rvs, :rv0_instr_i1_vld]
  port :rv0_instr_i1_rte => [:rvs, :rv0_instr_i1_rte]
  port :rv0_instr_i0_dat => [:rvs, :rv0_instr_i0_dat]
  port :rv0_instr_i0_dat_ex0 => [:rvs, :rv0_instr_i0_dat_ex0]
  port :rv0_instr_i0_itag => [:rvs, :rv0_instr_i0_itag]
  port :rv0_instr_i0_ord => [:rvs, :rv0_instr_i0_ord]
  port :rv0_instr_i0_cord => [:rvs, :rv0_instr_i0_cord]
  port :rv0_instr_i0_spec => [:rvs, :rv0_instr_i0_spec]
  port :rv0_instr_i0_s1_v => [:rvs, :rv0_instr_i0_s1_v]
  port :rv0_instr_i0_s1_dep_hit => [:rvs, :rv0_instr_i0_s1_dep_hit]
  port :rv0_instr_i0_s1_itag => [:rvs, :rv0_instr_i0_s1_itag]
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
  port :rv0_instr_i1_s1_v => [:rvs, :rv0_instr_i1_s1_v]
  port :rv0_instr_i1_s1_dep_hit => [:rvs, :rv0_instr_i1_s1_dep_hit]
  port :rv0_instr_i1_s1_itag => [:rvs, :rv0_instr_i1_s1_itag]
  port :rv0_instr_i1_s2_v => [:rvs, :rv0_instr_i1_s2_v]
  port :rv0_instr_i1_s2_dep_hit => [:rvs, :rv0_instr_i1_s2_dep_hit]
  port :rv0_instr_i1_s2_itag => [:rvs, :rv0_instr_i1_s2_itag]
  port :rv0_instr_i1_s3_v => [:rvs, :rv0_instr_i1_s3_v]
  port :rv0_instr_i1_s3_dep_hit => [:rvs, :rv0_instr_i1_s3_dep_hit]
  port :rv0_instr_i1_s3_itag => [:rvs, :rv0_instr_i1_s3_itag]
  port :rv0_instr_i1_is_brick => [:rvs, :rv0_instr_i1_is_brick]
  port :rv0_instr_i1_brick => [:rvs, :rv0_instr_i1_brick]
  port :rv0_instr_i1_ilat => [:rvs, :rv0_instr_i1_ilat]
  port :fx0_rv_ext_itag_vld => [:rvs, :fx0_rv_itag_vld]
  port :fx0_rv_ext_itag => [:rvs, :fx0_rv_itag]
  port :fx1_rv_ext_itag_vld => [:rvs, :fx1_rv_itag_vld]
  port :fx1_rv_ext_itag => [:rvs, :fx1_rv_itag]
  port :axu0_rv_ext_itag_vld => [:rvs, :axu0_rv_itag_vld]
  port :axu0_rv_ext_itag => [:rvs, :axu0_rv_itag]
  port :axu1_rv_ext_itag_vld => [:rvs, :axu1_rv_itag_vld]
  port :axu1_rv_ext_itag => [:rvs, :axu1_rv_itag]
  port :lq_rv_itag0_vld => [:rvs, :lq_rv_itag0_vld]
  port :lq_rv_itag0 => [:rvs, :lq_rv_itag0]
  port :lq_rv_itag1_vld => [:rvs, :lq_rv_itag1_vld]
  port :lq_rv_itag1 => [:rvs, :lq_rv_itag1]
  port :lq_rv_itag2_vld => [:rvs, :lq_rv_itag2_vld]
  port :lq_rv_itag2 => [:rvs, :lq_rv_itag2]
  port :fx0_rv_ext_itag_abort => [:rvs, :fx0_rv_itag_abort]
  port :fx1_rv_ext_itag_abort => [:rvs, :fx1_rv_itag_abort]
  port :axu0_rv_ext_itag_abort => [:rvs, :axu0_rv_itag_abort]
  port :axu1_rv_ext_itag_abort => [:rvs, :axu1_rv_itag_abort]
  port :lq_rv_itag0_abort => [:rvs, :lq_rv_itag0_abort]
  port :lq_rv_itag1_abort => [:rvs, :lq_rv_itag1_abort]
  port :lq_rv_itag1_restart => [:rvs, :lq_rv_itag1_restart]
  port :lq_rv_itag1_hold => [:rvs, :lq_rv_itag1_hold]
  port :lq_rv_itag1_cord => [:rvs, :lq_rv_itag1_cord]
  port :lq_rv_itag1_rst_vld => [:rvs, :lq_rv_itag1_rst_vld]
  port :lq_rv_itag1_rst => [:rvs, :lq_rv_itag1_rst]
  port :lq_rv_clr_hold => [:rvs, :lq_rv_clr_hold]
  port :lq_rv_ex2_s1_abort => [:rvs, :xx_rv_ex2_s1_abort]
  port :lq_rv_ex2_s2_abort => [:rvs, :xx_rv_ex2_s2_abort]
  port :lq_rv_ex2_s3_abort => [:rvs, :xx_rv_ex2_s3_abort]
  port :lq_rv_hold_all => [:rvs, :q_hold_all]
  port :q_ord_complete => [:rvs, :q_ord_complete]
  port [:rvs, :q_ord_tid] => :q_ord_tid
  port :rv1_other_ilat0_vld => [:rvs, :rv1_other_ilat0_vld]
  port :rv1_other_ilat0_itag => [:rvs, :rv1_other_ilat0_itag]
  port [:rvs, :rv1_other_ilat0_vld_out] => :rv1_other_ilat0_vld_out
  port [:rvs, :rv1_other_ilat0_itag_out] => :rv1_other_ilat0_itag_out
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
  port [:rvs, :rvs_perf_bus] => :lq_rvs_perf_bus
  port [:rvs, :rvs_dbg_bus] => :lq_rvs_dbg_bus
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

  instance :cp_flush_reg, TriRlmregP29
  port :vdd => [:cp_flush_reg, :vd]
  port :gnd => [:cp_flush_reg, :gd]
  port :clk => [:cp_flush_reg, :clk]
  port :rst => [:cp_flush_reg, :rst]
  port :tiup => [:cp_flush_reg, :act]
  port :force_t => [:cp_flush_reg, :force_t]
  port :func_sl_thold_0_b => [:cp_flush_reg, :thold_b]
  port :d_mode => [:cp_flush_reg, :d_mode]
  port :sg_0 => [:cp_flush_reg, :sg]
  port :delay_lclkr => [:cp_flush_reg, :delay_lclkr]
  port :mpw1_b => [:cp_flush_reg, :mpw1_b]
  port :mpw2_b => [:cp_flush_reg, :mpw2_b]
  port :cp_flush_reg_scin => [:cp_flush_reg, :scin]
  port :cp_flush => [:cp_flush_reg, :din]
  port [:cp_flush_reg, :scout] => :cp_flush_reg_scout
  port [:cp_flush_reg, :dout] => :cp_flush_q

  instance :ex0_s1_itag_reg, TriRlmregP31
  port :vdd => [:ex0_s1_itag_reg, :vd]
  port :gnd => [:ex0_s1_itag_reg, :gd]
  port :clk => [:ex0_s1_itag_reg, :clk]
  port :rst => [:ex0_s1_itag_reg, :rst]
  port :rv_ex0_act => [:ex0_s1_itag_reg, :act]
  port :force_t => [:ex0_s1_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_s1_itag_reg, :thold_b]
  port :d_mode => [:ex0_s1_itag_reg, :d_mode]
  port :sg_0 => [:ex0_s1_itag_reg, :sg]
  port :delay_lclkr => [:ex0_s1_itag_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_s1_itag_reg, :mpw1_b]
  port :mpw2_b => [:ex0_s1_itag_reg, :mpw2_b]
  port :ex0_s1_itag_reg_scin => [:ex0_s1_itag_reg, :scin]
  port :ex0_s1_itag_d => [:ex0_s1_itag_reg, :din]
  port [:ex0_s1_itag_reg, :scout] => :ex0_s1_itag_reg_scout
  port [:ex0_s1_itag_reg, :dout] => :ex0_s1_itag_q

  instance :ex0_s2_itag_reg, TriRlmregP31
  port :vdd => [:ex0_s2_itag_reg, :vd]
  port :gnd => [:ex0_s2_itag_reg, :gd]
  port :clk => [:ex0_s2_itag_reg, :clk]
  port :rst => [:ex0_s2_itag_reg, :rst]
  port :rv_ex0_act => [:ex0_s2_itag_reg, :act]
  port :force_t => [:ex0_s2_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_s2_itag_reg, :thold_b]
  port :d_mode => [:ex0_s2_itag_reg, :d_mode]
  port :sg_0 => [:ex0_s2_itag_reg, :sg]
  port :delay_lclkr => [:ex0_s2_itag_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_s2_itag_reg, :mpw1_b]
  port :mpw2_b => [:ex0_s2_itag_reg, :mpw2_b]
  port :ex0_s2_itag_reg_scin => [:ex0_s2_itag_reg, :scin]
  port :ex0_s2_itag_d => [:ex0_s2_itag_reg, :din]
  port [:ex0_s2_itag_reg, :scout] => :ex0_s2_itag_reg_scout
  port [:ex0_s2_itag_reg, :dout] => :ex0_s2_itag_q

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

  instance :ex0_spec_reg, TriRlmlatchP
  port :vdd => [:ex0_spec_reg, :vd]
  port :gnd => [:ex0_spec_reg, :gd]
  port :clk => [:ex0_spec_reg, :clk]
  port :rst => [:ex0_spec_reg, :rst]
  port :rv_ex0_act => [:ex0_spec_reg, :act]
  port :force_t => [:ex0_spec_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_spec_reg, :thold_b]
  port :d_mode => [:ex0_spec_reg, :d_mode]
  port :sg_0 => [:ex0_spec_reg, :sg]
  port :delay_lclkr => [:ex0_spec_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_spec_reg, :mpw1_b]
  port :mpw2_b => [:ex0_spec_reg, :mpw2_b]
  port :ex0_spec_reg_scin => [:ex0_spec_reg, :scin]
  port :ex0_spec_d => [:ex0_spec_reg, :din]
  port [:ex0_spec_reg, :scout] => :ex0_spec_reg_scout
  port [:ex0_spec_reg, :dout] => :ex0_spec_q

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

  instance :ex0_s2_v_reg, TriRlmlatchP
  port :vdd => [:ex0_s2_v_reg, :vd]
  port :gnd => [:ex0_s2_v_reg, :gd]
  port :clk => [:ex0_s2_v_reg, :clk]
  port :rst => [:ex0_s2_v_reg, :rst]
  port :rv_ex0_act => [:ex0_s2_v_reg, :act]
  port :force_t => [:ex0_s2_v_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_s2_v_reg, :thold_b]
  port :d_mode => [:ex0_s2_v_reg, :d_mode]
  port :sg_0 => [:ex0_s2_v_reg, :sg]
  port :delay_lclkr => [:ex0_s2_v_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_s2_v_reg, :mpw1_b]
  port :mpw2_b => [:ex0_s2_v_reg, :mpw2_b]
  port :ex0_s2_v_reg_scin => [:ex0_s2_v_reg, :scin]
  port :ex0_s2_v_d => [:ex0_s2_v_reg, :din]
  port [:ex0_s2_v_reg, :scout] => :ex0_s2_v_reg_scout
  port [:ex0_s2_v_reg, :dout] => :ex0_s2_v_q

  instance :ex0_s2_t_reg, TriRlmregP22
  port :vdd => [:ex0_s2_t_reg, :vd]
  port :gnd => [:ex0_s2_t_reg, :gd]
  port :clk => [:ex0_s2_t_reg, :clk]
  port :rst => [:ex0_s2_t_reg, :rst]
  port :rv_ex0_act => [:ex0_s2_t_reg, :act]
  port :force_t => [:ex0_s2_t_reg, :force_t]
  port :func_sl_thold_0_b => [:ex0_s2_t_reg, :thold_b]
  port :d_mode => [:ex0_s2_t_reg, :d_mode]
  port :sg_0 => [:ex0_s2_t_reg, :sg]
  port :delay_lclkr => [:ex0_s2_t_reg, :delay_lclkr]
  port :mpw1_b => [:ex0_s2_t_reg, :mpw1_b]
  port :mpw2_b => [:ex0_s2_t_reg, :mpw2_b]
  port :ex0_s2_t_reg_scin => [:ex0_s2_t_reg, :scin]
  port :ex0_s2_t_d => [:ex0_s2_t_reg, :din]
  port [:ex0_s2_t_reg, :scout] => :ex0_s2_t_reg_scout
  port [:ex0_s2_t_reg, :dout] => :ex0_s2_t_q

  instance :lq_rv_ext_itag0_vld_reg, TriRlmregP29
  port :vdd => [:lq_rv_ext_itag0_vld_reg, :vd]
  port :gnd => [:lq_rv_ext_itag0_vld_reg, :gd]
  port :clk => [:lq_rv_ext_itag0_vld_reg, :clk]
  port :rst => [:lq_rv_ext_itag0_vld_reg, :rst]
  port :tiup => [:lq_rv_ext_itag0_vld_reg, :act]
  port :force_t => [:lq_rv_ext_itag0_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:lq_rv_ext_itag0_vld_reg, :thold_b]
  port :d_mode => [:lq_rv_ext_itag0_vld_reg, :d_mode]
  port :sg_0 => [:lq_rv_ext_itag0_vld_reg, :sg]
  port :delay_lclkr => [:lq_rv_ext_itag0_vld_reg, :delay_lclkr]
  port :mpw1_b => [:lq_rv_ext_itag0_vld_reg, :mpw1_b]
  port :mpw2_b => [:lq_rv_ext_itag0_vld_reg, :mpw2_b]
  port :lq_rv_ext_itag0_vld_reg_scin => [:lq_rv_ext_itag0_vld_reg, :scin]
  port :lq_rv_ext_itag0_vld_d => [:lq_rv_ext_itag0_vld_reg, :din]
  port [:lq_rv_ext_itag0_vld_reg, :scout] => :lq_rv_ext_itag0_vld_reg_scout
  port [:lq_rv_ext_itag0_vld_reg, :dout] => :lq_rv_ext_itag0_vld

  instance :lq_rv_ext_itag0_abort_reg, TriRlmlatchP
  port :vdd => [:lq_rv_ext_itag0_abort_reg, :vd]
  port :gnd => [:lq_rv_ext_itag0_abort_reg, :gd]
  port :clk => [:lq_rv_ext_itag0_abort_reg, :clk]
  port :rst => [:lq_rv_ext_itag0_abort_reg, :rst]
  port :tiup => [:lq_rv_ext_itag0_abort_reg, :act]
  port :force_t => [:lq_rv_ext_itag0_abort_reg, :force_t]
  port :func_sl_thold_0_b => [:lq_rv_ext_itag0_abort_reg, :thold_b]
  port :d_mode => [:lq_rv_ext_itag0_abort_reg, :d_mode]
  port :sg_0 => [:lq_rv_ext_itag0_abort_reg, :sg]
  port :delay_lclkr => [:lq_rv_ext_itag0_abort_reg, :delay_lclkr]
  port :mpw1_b => [:lq_rv_ext_itag0_abort_reg, :mpw1_b]
  port :mpw2_b => [:lq_rv_ext_itag0_abort_reg, :mpw2_b]
  port :lq_rv_ext_itag0_abort_reg_scin => [:lq_rv_ext_itag0_abort_reg, :scin]
  port :lq_rv_itag0_abort => [:lq_rv_ext_itag0_abort_reg, :din]
  port [:lq_rv_ext_itag0_abort_reg, :scout] => :lq_rv_ext_itag0_abort_reg_scout
  port [:lq_rv_ext_itag0_abort_reg, :dout] => :lq_rv_ext_itag0_abort

  instance :lq_rv_ext_itag0_reg, TriRlmregP31
  port :vdd => [:lq_rv_ext_itag0_reg, :vd]
  port :gnd => [:lq_rv_ext_itag0_reg, :gd]
  port :clk => [:lq_rv_ext_itag0_reg, :clk]
  port :rst => [:lq_rv_ext_itag0_reg, :rst]
  port :tiup => [:lq_rv_ext_itag0_reg, :act]
  port :force_t => [:lq_rv_ext_itag0_reg, :force_t]
  port :func_sl_thold_0_b => [:lq_rv_ext_itag0_reg, :thold_b]
  port :d_mode => [:lq_rv_ext_itag0_reg, :d_mode]
  port :sg_0 => [:lq_rv_ext_itag0_reg, :sg]
  port :delay_lclkr => [:lq_rv_ext_itag0_reg, :delay_lclkr]
  port :mpw1_b => [:lq_rv_ext_itag0_reg, :mpw1_b]
  port :mpw2_b => [:lq_rv_ext_itag0_reg, :mpw2_b]
  port :lq_rv_ext_itag0_reg_scin => [:lq_rv_ext_itag0_reg, :scin]
  port :lq_rv_itag0 => [:lq_rv_ext_itag0_reg, :din]
  port [:lq_rv_ext_itag0_reg, :scout] => :lq_rv_ext_itag0_reg_scout
  port [:lq_rv_ext_itag0_reg, :dout] => :lq_rv_ext_itag0

  instance :lq_rv_ext_itag1_vld_reg, TriRlmregP29
  port :vdd => [:lq_rv_ext_itag1_vld_reg, :vd]
  port :gnd => [:lq_rv_ext_itag1_vld_reg, :gd]
  port :clk => [:lq_rv_ext_itag1_vld_reg, :clk]
  port :rst => [:lq_rv_ext_itag1_vld_reg, :rst]
  port :tiup => [:lq_rv_ext_itag1_vld_reg, :act]
  port :force_t => [:lq_rv_ext_itag1_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:lq_rv_ext_itag1_vld_reg, :thold_b]
  port :d_mode => [:lq_rv_ext_itag1_vld_reg, :d_mode]
  port :sg_0 => [:lq_rv_ext_itag1_vld_reg, :sg]
  port :delay_lclkr => [:lq_rv_ext_itag1_vld_reg, :delay_lclkr]
  port :mpw1_b => [:lq_rv_ext_itag1_vld_reg, :mpw1_b]
  port :mpw2_b => [:lq_rv_ext_itag1_vld_reg, :mpw2_b]
  port :lq_rv_ext_itag1_vld_reg_scin => [:lq_rv_ext_itag1_vld_reg, :scin]
  port :lq_rv_ext_itag1_vld_d => [:lq_rv_ext_itag1_vld_reg, :din]
  port [:lq_rv_ext_itag1_vld_reg, :scout] => :lq_rv_ext_itag1_vld_reg_scout
  port [:lq_rv_ext_itag1_vld_reg, :dout] => :lq_rv_ext_itag1_vld

  instance :lq_rv_ext_itag1_abort_reg, TriRlmlatchP
  port :vdd => [:lq_rv_ext_itag1_abort_reg, :vd]
  port :gnd => [:lq_rv_ext_itag1_abort_reg, :gd]
  port :clk => [:lq_rv_ext_itag1_abort_reg, :clk]
  port :rst => [:lq_rv_ext_itag1_abort_reg, :rst]
  port :tiup => [:lq_rv_ext_itag1_abort_reg, :act]
  port :force_t => [:lq_rv_ext_itag1_abort_reg, :force_t]
  port :func_sl_thold_0_b => [:lq_rv_ext_itag1_abort_reg, :thold_b]
  port :d_mode => [:lq_rv_ext_itag1_abort_reg, :d_mode]
  port :sg_0 => [:lq_rv_ext_itag1_abort_reg, :sg]
  port :delay_lclkr => [:lq_rv_ext_itag1_abort_reg, :delay_lclkr]
  port :mpw1_b => [:lq_rv_ext_itag1_abort_reg, :mpw1_b]
  port :mpw2_b => [:lq_rv_ext_itag1_abort_reg, :mpw2_b]
  port :lq_rv_ext_itag1_abort_reg_scin => [:lq_rv_ext_itag1_abort_reg, :scin]
  port :lq_rv_itag1_abort => [:lq_rv_ext_itag1_abort_reg, :din]
  port [:lq_rv_ext_itag1_abort_reg, :scout] => :lq_rv_ext_itag1_abort_reg_scout
  port [:lq_rv_ext_itag1_abort_reg, :dout] => :lq_rv_ext_itag1_abort

  instance :lq_rv_ext_itag1_reg, TriRlmregP31
  port :vdd => [:lq_rv_ext_itag1_reg, :vd]
  port :gnd => [:lq_rv_ext_itag1_reg, :gd]
  port :clk => [:lq_rv_ext_itag1_reg, :clk]
  port :rst => [:lq_rv_ext_itag1_reg, :rst]
  port :tiup => [:lq_rv_ext_itag1_reg, :act]
  port :force_t => [:lq_rv_ext_itag1_reg, :force_t]
  port :func_sl_thold_0_b => [:lq_rv_ext_itag1_reg, :thold_b]
  port :d_mode => [:lq_rv_ext_itag1_reg, :d_mode]
  port :sg_0 => [:lq_rv_ext_itag1_reg, :sg]
  port :delay_lclkr => [:lq_rv_ext_itag1_reg, :delay_lclkr]
  port :mpw1_b => [:lq_rv_ext_itag1_reg, :mpw1_b]
  port :mpw2_b => [:lq_rv_ext_itag1_reg, :mpw2_b]
  port :lq_rv_ext_itag1_reg_scin => [:lq_rv_ext_itag1_reg, :scin]
  port :lq_rv_itag1 => [:lq_rv_ext_itag1_reg, :din]
  port [:lq_rv_ext_itag1_reg, :scout] => :lq_rv_ext_itag1_reg_scout
  port [:lq_rv_ext_itag1_reg, :dout] => :lq_rv_ext_itag1

  instance :lq_rv_ext_itag2_vld_reg, TriRlmregP29
  port :vdd => [:lq_rv_ext_itag2_vld_reg, :vd]
  port :gnd => [:lq_rv_ext_itag2_vld_reg, :gd]
  port :clk => [:lq_rv_ext_itag2_vld_reg, :clk]
  port :rst => [:lq_rv_ext_itag2_vld_reg, :rst]
  port :tiup => [:lq_rv_ext_itag2_vld_reg, :act]
  port :force_t => [:lq_rv_ext_itag2_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:lq_rv_ext_itag2_vld_reg, :thold_b]
  port :d_mode => [:lq_rv_ext_itag2_vld_reg, :d_mode]
  port :sg_0 => [:lq_rv_ext_itag2_vld_reg, :sg]
  port :delay_lclkr => [:lq_rv_ext_itag2_vld_reg, :delay_lclkr]
  port :mpw1_b => [:lq_rv_ext_itag2_vld_reg, :mpw1_b]
  port :mpw2_b => [:lq_rv_ext_itag2_vld_reg, :mpw2_b]
  port :lq_rv_ext_itag2_vld_reg_scin => [:lq_rv_ext_itag2_vld_reg, :scin]
  port :lq_rv_ext_itag2_vld_d => [:lq_rv_ext_itag2_vld_reg, :din]
  port [:lq_rv_ext_itag2_vld_reg, :scout] => :lq_rv_ext_itag2_vld_reg_scout
  port [:lq_rv_ext_itag2_vld_reg, :dout] => :lq_rv_ext_itag2_vld

  instance :lq_rv_ext_itag2_reg, TriRlmregP31
  port :vdd => [:lq_rv_ext_itag2_reg, :vd]
  port :gnd => [:lq_rv_ext_itag2_reg, :gd]
  port :clk => [:lq_rv_ext_itag2_reg, :clk]
  port :rst => [:lq_rv_ext_itag2_reg, :rst]
  port :tiup => [:lq_rv_ext_itag2_reg, :act]
  port :force_t => [:lq_rv_ext_itag2_reg, :force_t]
  port :func_sl_thold_0_b => [:lq_rv_ext_itag2_reg, :thold_b]
  port :d_mode => [:lq_rv_ext_itag2_reg, :d_mode]
  port :sg_0 => [:lq_rv_ext_itag2_reg, :sg]
  port :delay_lclkr => [:lq_rv_ext_itag2_reg, :delay_lclkr]
  port :mpw1_b => [:lq_rv_ext_itag2_reg, :mpw1_b]
  port :mpw2_b => [:lq_rv_ext_itag2_reg, :mpw2_b]
  port :lq_rv_ext_itag2_reg_scin => [:lq_rv_ext_itag2_reg, :scin]
  port :lq_rv_itag2 => [:lq_rv_ext_itag2_reg, :din]
  port [:lq_rv_ext_itag2_reg, :scout] => :lq_rv_ext_itag2_reg_scout
  port [:lq_rv_ext_itag2_reg, :dout] => :lq_rv_ext_itag2

  instance :cp_next_itag_reg, TriRlmregP31
  port :vdd => [:cp_next_itag_reg, :vd]
  port :gnd => [:cp_next_itag_reg, :gd]
  port :clk => [:cp_next_itag_reg, :clk]
  port :rst => [:cp_next_itag_reg, :rst]
  port :tiup => [:cp_next_itag_reg, :act]
  port :force_t => [:cp_next_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:cp_next_itag_reg, :thold_b]
  port :d_mode => [:cp_next_itag_reg, :d_mode]
  port :sg_0 => [:cp_next_itag_reg, :sg]
  port :delay_lclkr => [:cp_next_itag_reg, :delay_lclkr]
  port :mpw1_b => [:cp_next_itag_reg, :mpw1_b]
  port :mpw2_b => [:cp_next_itag_reg, :mpw2_b]
  port :cp_next_itag_reg_scin => [:cp_next_itag_reg, :scin]
  port :cp_next_itag => [:cp_next_itag_reg, :din]
  port [:cp_next_itag_reg, :scout] => :cp_next_itag_reg_scout
  port [:cp_next_itag_reg, :dout] => :cp_next_itag_q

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
    tiup <= lit(1, width: 1)
    rv0_i0_t3_v <= (rv0_instr_i0_t2_v | rv0_instr_i0_t3_v)
    rv0_i0_t3_p <= mux((rv0_instr_i0_t2_v == lit(1, width: 1)), rv0_instr_i0_t2_p, rv0_instr_i0_t3_p)
    rv0_i0_t3_t <= mux((rv0_instr_i0_t2_v == lit(1, width: 1)), rv0_instr_i0_t2_t, rv0_instr_i0_t3_t)
    rv0_i1_t3_v <= (rv0_instr_i1_t2_v | rv0_instr_i1_t3_v)
    rv0_i1_t3_p <= mux((rv0_instr_i1_t2_v == lit(1, width: 1)), rv0_instr_i1_t2_p, rv0_instr_i1_t3_p)
    rv0_i1_t3_t <= mux((rv0_instr_i1_t2_v == lit(1, width: 1)), rv0_instr_i1_t2_t, rv0_instr_i1_t3_t)
    rv0_instr_i0_dat <= cat(
      rv0_instr_i0_t1_v, rv0_i0_t3_v, rv0_i0_t3_t, rv0_instr_i0_s1_v, rv0_instr_i0_s1_p,
      rv0_instr_i0_s1_t, rv0_instr_i0_s2_v, rv0_instr_i0_s2_p, rv0_instr_i0_s2_t, rv0_instr_i0_isLoad
    )
    rv0_instr_i0_dat_ex0 <= cat(
      rv0_instr_i0_instr, rv0_instr_i0_ucode, rv0_instr_i0_ucode_cnt, rv0_instr_i0_t1_p, rv0_i0_t3_p,
      rv0_instr_i0_spare
    )
    rv0_instr_i1_dat <= cat(
      rv0_instr_i1_t1_v, rv0_i1_t3_v, rv0_i1_t3_t, rv0_instr_i1_s1_v, rv0_instr_i1_s1_p,
      rv0_instr_i1_s1_t, rv0_instr_i1_s2_v, rv0_instr_i1_s2_p, rv0_instr_i1_s2_t, rv0_instr_i1_isLoad
    )
    rv0_instr_i1_dat_ex0 <= cat(
      rv0_instr_i1_instr, rv0_instr_i1_ucode, rv0_instr_i1_ucode_cnt, rv0_instr_i1_t1_p, rv0_i1_t3_p,
      rv0_instr_i1_spare
    )
    rv0_instr_i0_ilat <= lit(15, width: 4)
    rv0_instr_i1_ilat <= lit(15, width: 4)
    rv0_instr_i0_s3_dep_hit <= lit(0, width: 1)
    rv0_instr_i0_s3_itag <= lit(0, width: 7)
    rv0_instr_i1_s3_dep_hit <= lit(0, width: 1)
    rv0_instr_i1_s3_itag <= lit(0, width: 7)
    lq_rv_ex2_s3_abort <= lit(0, width: 1)
    rv0_instr_i0_s3_v <= lit(0, width: 1)
    rv0_instr_i1_s3_v <= lit(0, width: 1)
    rv1_other_ilat0_vld <= lit(0, width: 1)
    rv1_other_ilat0_itag <= lit(0, width: 7)
    q_ord_complete <= lq_rv_ord_complete.replicate(1)
    rv_iu_lq_credit_free <= ex1_credit_free
    rv_lq_rvs_empty <= rvs_empty
    rv_lq_vld <= rv1_instr_v
    rv_lq_itag <= rv1_instr_itag
    rv_lq_isLoad <= rv1_instr_dat[0]
    rv_lq_t1_v <= rv1_instr_dat[25]
    rv_lq_t3_v <= rv1_instr_dat[24]
    rv_lq_t3_t <= rv1_instr_dat[23..21]
    rv_lq_s1_v <= rv1_instr_dat[20]
    rv_lq_s1_p <= rv1_instr_dat[19..14]
    rv_lq_s1_t <= rv1_instr_dat[13..11]
    rv_lq_s2_v <= rv1_instr_dat[10]
    rv_lq_s2_p <= rv1_instr_dat[9..4]
    rv_lq_s2_t <= rv1_instr_dat[3..1]
    ex0_itag_d <= rv1_instr_itag
    ex0_spec_d <= rv1_instr_spec
    ex0_t1_v_d <= rv1_instr_dat[25]
    ex0_s1_v_d <= rv1_instr_dat[20]
    ex0_s2_v_d <= rv1_instr_dat[10]
    ex0_s2_t_d <= rv1_instr_dat[3..1]
    ex0_s1_itag_d <= rv1_instr_s1_itag
    ex0_s2_itag_d <= rv1_instr_s2_itag
    rv_ex0_act <= reduce_or(rv1_instr_v)
    rv_lq_ex0_instr <= ex0_instr_dat[53..22]
    rv_lq_ex0_ucode <= ex0_instr_dat[21..19]
    rv_lq_ex0_ucode_cnt <= ex0_instr_dat[18..16]
    rv_lq_ex0_t1_p <= ex0_instr_dat[15..10]
    rv_lq_ex0_t3_p <= ex0_instr_dat[9..4]
    rv_lq_ex0_itag <= ex0_itag_q
    rv_lq_ex0_spec <= ex0_spec_q
    rv_lq_ex0_t1_v <= ex0_t1_v_q
    rv_lq_ex0_s1_v <= ex0_s1_v_q
    rv_lq_ex0_s2_v <= ex0_s2_v_q
    rv_lq_ex0_s2_t <= ex0_s2_t_q
    rv_lq_ex0_s1_itag <= ex0_s1_itag_q
    rv_lq_ex0_s2_itag <= ex0_s2_itag_q
    lq_rv_ext_itag0_vld_d <= (lq_rv_itag0_vld & (~cp_flush_q))
    lq_rv_ext_itag1_vld_d <= (lq_rv_itag1_vld & (~cp_flush_q))
    lq_rv_ext_itag2_vld_d <= (lq_rv_itag2_vld & (~cp_flush_q))
    lq_rv_itag1_rst_vld <= lq_rv_itag1_vld
    lq_rv_itag1_rst <= lq_rv_itag1
    _siv_1 = cat(
      cp_flush_reg_scout, ex0_s1_itag_reg_scout, ex0_s2_itag_reg_scout, ex0_itag_reg_scout,
      ex0_spec_reg_scout, ex0_t1_v_reg_scout, ex0_s1_v_reg_scout, ex0_s2_v_reg_scout,
      ex0_s2_t_reg_scout, lq_rv_ext_itag0_vld_reg_scout, lq_rv_ext_itag0_abort_reg_scout,
      lq_rv_ext_itag0_reg_scout, lq_rv_ext_itag1_vld_reg_scout, lq_rv_ext_itag1_abort_reg_scout,
      lq_rv_ext_itag1_reg_scout, lq_rv_ext_itag2_vld_reg_scout, lq_rv_ext_itag2_reg_scout,
      cp_next_itag_reg_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= rvs_scan_out
    rvs_scan_in <= cp_flush_reg_scout
    cp_flush_reg_scin <= ex0_s1_itag_reg_scout[6]
    ex0_s1_itag_reg_scin <= cat(ex0_s1_itag_reg_scout[5..0], ex0_s2_itag_reg_scout[6])
    ex0_s2_itag_reg_scin <= cat(ex0_s2_itag_reg_scout[5..0], ex0_itag_reg_scout[6])
    ex0_itag_reg_scin <= cat(ex0_itag_reg_scout[5..0], ex0_spec_reg_scout)
    ex0_spec_reg_scin <= ex0_t1_v_reg_scout
    ex0_t1_v_reg_scin <= ex0_s1_v_reg_scout
    ex0_s1_v_reg_scin <= ex0_s2_v_reg_scout
    ex0_s2_v_reg_scin <= ex0_s2_t_reg_scout[2]
    ex0_s2_t_reg_scin <= cat(ex0_s2_t_reg_scout[1..0], lq_rv_ext_itag0_vld_reg_scout)
    lq_rv_ext_itag0_vld_reg_scin <= lq_rv_ext_itag0_abort_reg_scout
    lq_rv_ext_itag0_abort_reg_scin <= lq_rv_ext_itag0_reg_scout[6]
    lq_rv_ext_itag0_reg_scin <= cat(lq_rv_ext_itag0_reg_scout[5..0], lq_rv_ext_itag1_vld_reg_scout)
    lq_rv_ext_itag1_vld_reg_scin <= lq_rv_ext_itag1_abort_reg_scout
    lq_rv_ext_itag1_abort_reg_scin <= lq_rv_ext_itag1_reg_scout[6]
    lq_rv_ext_itag1_reg_scin <= cat(lq_rv_ext_itag1_reg_scout[5..0], lq_rv_ext_itag2_vld_reg_scout)
    lq_rv_ext_itag2_vld_reg_scin <= lq_rv_ext_itag2_reg_scout[6]
    lq_rv_ext_itag2_reg_scin <= cat(lq_rv_ext_itag2_reg_scout[5..0], cp_next_itag_reg_scout[6])
    cp_next_itag_reg_scin <= cat(cp_next_itag_reg_scout[5..0], scan_in)
    perv_1to0_reg_din <= cat(func_sl_thold_1, sg_1)
    sg_0 <= perv_1to0_reg_q[0]
    func_sl_thold_0 <= perv_1to0_reg_q[1]
    sov <= cat(
      rvs_scan_out, cp_flush_reg_scout, ex0_s1_itag_reg_scout, ex0_s2_itag_reg_scout,
      ex0_itag_reg_scout, ex0_spec_reg_scout, ex0_t1_v_reg_scout, ex0_s1_v_reg_scout,
      ex0_s2_v_reg_scout, ex0_s2_t_reg_scout, lq_rv_ext_itag0_vld_reg_scout,
      lq_rv_ext_itag0_abort_reg_scout, lq_rv_ext_itag0_reg_scout, lq_rv_ext_itag1_vld_reg_scout,
      lq_rv_ext_itag1_abort_reg_scout, lq_rv_ext_itag1_reg_scout, lq_rv_ext_itag2_vld_reg_scout,
      lq_rv_ext_itag2_reg_scout, cp_next_itag_reg_scout
    )
  end
end
