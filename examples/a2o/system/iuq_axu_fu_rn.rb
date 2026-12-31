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
# //* *******************************************************************
# //*
# //* TITLE:
# //*
# //* NAME: iuq_axu_fu_rn.vhdl
# //*
# //*********************************************************************

# dev/verilog/work/iuq_axu_fu_rn.v:44 (fixed configuration)
class IuqAxuFuRn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_axu_fu_rn"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_func_sl_thold_2
  input :pc_iu_sg_2
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :func_scan_in
  output :func_scan_out
  input :iu_au_iu5_i0_vld
  input :iu_au_iu5_i0_ucode, width: 3
  input :iu_au_iu5_i0_rte_lq
  input :iu_au_iu5_i0_rte_sq
  input :iu_au_iu5_i0_rte_fx0
  input :iu_au_iu5_i0_rte_fx1
  input :iu_au_iu5_i0_rte_axu0
  input :iu_au_iu5_i0_rte_axu1
  input :iu_au_iu5_i0_ord
  input :iu_au_iu5_i0_cord
  input :iu_au_iu5_i0_instr, width: 32
  input :iu_au_iu5_i0_ifar, width: 20
  input :iu_au_iu5_i0_gshare, width: 10
  input :iu_au_iu5_i0_ilat, width: 4
  input :iu_au_iu5_i0_isload
  input :iu_au_iu5_i0_t1_v
  input :iu_au_iu5_i0_t1_t, width: 3
  input :iu_au_iu5_i0_t1_a, width: 6
  input :iu_au_iu5_i0_t2_v
  input :iu_au_iu5_i0_t2_t, width: 3
  input :iu_au_iu5_i0_t2_a, width: 6
  input :iu_au_iu5_i0_t3_v
  input :iu_au_iu5_i0_t3_t, width: 3
  input :iu_au_iu5_i0_t3_a, width: 6
  input :iu_au_iu5_i0_s1_v
  input :iu_au_iu5_i0_s1_t, width: 3
  input :iu_au_iu5_i0_s1_a, width: 6
  input :iu_au_iu5_i0_s2_v
  input :iu_au_iu5_i0_s2_t, width: 3
  input :iu_au_iu5_i0_s2_a, width: 6
  input :iu_au_iu5_i0_s3_v
  input :iu_au_iu5_i0_s3_t, width: 3
  input :iu_au_iu5_i0_s3_a, width: 6
  input :iu_au_iu5_i1_vld
  input :iu_au_iu5_i1_ucode, width: 3
  input :iu_au_iu5_i1_rte_lq
  input :iu_au_iu5_i1_rte_sq
  input :iu_au_iu5_i1_rte_fx0
  input :iu_au_iu5_i1_rte_fx1
  input :iu_au_iu5_i1_rte_axu0
  input :iu_au_iu5_i1_rte_axu1
  input :iu_au_iu5_i1_ord
  input :iu_au_iu5_i1_cord
  input :iu_au_iu5_i1_instr, width: 32
  input :iu_au_iu5_i1_ifar, width: 20
  input :iu_au_iu5_i1_gshare, width: 10
  input :iu_au_iu5_i1_ilat, width: 4
  input :iu_au_iu5_i1_isload
  input :iu_au_iu5_i1_t1_v
  input :iu_au_iu5_i1_t1_t, width: 3
  input :iu_au_iu5_i1_t1_a, width: 6
  input :iu_au_iu5_i1_t2_v
  input :iu_au_iu5_i1_t2_t, width: 3
  input :iu_au_iu5_i1_t2_a, width: 6
  input :iu_au_iu5_i1_t3_v
  input :iu_au_iu5_i1_t3_t, width: 3
  input :iu_au_iu5_i1_t3_a, width: 6
  input :iu_au_iu5_i1_s1_v
  input :iu_au_iu5_i1_s1_t, width: 3
  input :iu_au_iu5_i1_s1_a, width: 6
  input :iu_au_iu5_i1_s2_v
  input :iu_au_iu5_i1_s2_t, width: 3
  input :iu_au_iu5_i1_s2_a, width: 6
  input :iu_au_iu5_i1_s3_v
  input :iu_au_iu5_i1_s3_t, width: 3
  input :iu_au_iu5_i1_s3_a, width: 6
  input :spr_single_issue
  output :au_iu_iu5_stall
  input :cp_rn_i0_axu_exception_val
  input :cp_rn_i0_axu_exception, width: 4
  input :cp_rn_i0_itag, width: 7
  input :cp_rn_i0_t1_v
  input :cp_rn_i0_t1_t, width: 3
  input :cp_rn_i0_t1_p, width: 6
  input :cp_rn_i0_t1_a, width: 6
  input :cp_rn_i0_t2_v
  input :cp_rn_i0_t2_t, width: 3
  input :cp_rn_i0_t2_p, width: 6
  input :cp_rn_i0_t2_a, width: 6
  input :cp_rn_i0_t3_v
  input :cp_rn_i0_t3_t, width: 3
  input :cp_rn_i0_t3_p, width: 6
  input :cp_rn_i0_t3_a, width: 6
  input :cp_rn_i1_axu_exception_val
  input :cp_rn_i1_axu_exception, width: 4
  input :cp_rn_i1_itag, width: 7
  input :cp_rn_i1_t1_v
  input :cp_rn_i1_t1_t, width: 3
  input :cp_rn_i1_t1_p, width: 6
  input :cp_rn_i1_t1_a, width: 6
  input :cp_rn_i1_t2_v
  input :cp_rn_i1_t2_t, width: 3
  input :cp_rn_i1_t2_p, width: 6
  input :cp_rn_i1_t2_a, width: 6
  input :cp_rn_i1_t3_v
  input :cp_rn_i1_t3_t, width: 3
  input :cp_rn_i1_t3_p, width: 6
  input :cp_rn_i1_t3_a, width: 6
  input :cp_flush
  input :br_iu_redirect
  input :iu_au_iu5_send_ok
  input :iu_au_iu5_next_itag_i0, width: 7
  input :iu_au_iu5_next_itag_i1, width: 7
  output :au_iu_iu5_axu0_send_ok
  output :au_iu_iu5_axu1_send_ok
  output :au_iu_iu5_i0_t1_p, width: 6
  output :au_iu_iu5_i0_t2_p, width: 6
  output :au_iu_iu5_i0_t3_p, width: 6
  output :au_iu_iu5_i0_s1_p, width: 6
  output :au_iu_iu5_i0_s2_p, width: 6
  output :au_iu_iu5_i0_s3_p, width: 6
  output :au_iu_iu5_i0_s1_itag, width: 7
  output :au_iu_iu5_i0_s2_itag, width: 7
  output :au_iu_iu5_i0_s3_itag, width: 7
  output :au_iu_iu5_i1_t1_p, width: 6
  output :au_iu_iu5_i1_t2_p, width: 6
  output :au_iu_iu5_i1_t3_p, width: 6
  output :au_iu_iu5_i1_s1_p, width: 6
  output :au_iu_iu5_i1_s2_p, width: 6
  output :au_iu_iu5_i1_s3_p, width: 6
  output :au_iu_iu5_i1_s1_dep_hit
  output :au_iu_iu5_i1_s2_dep_hit
  output :au_iu_iu5_i1_s3_dep_hit
  output :au_iu_iu5_i1_s1_itag, width: 7
  output :au_iu_iu5_i1_s2_itag, width: 7
  output :au_iu_iu5_i1_s3_itag, width: 7

  wire :siv, width: 2
  wire :sov, width: 2
  wire :map_siv, width: 2
  wire :map_sov, width: 2
  wire :tidn
  wire :tiup
  wire :cp_flush_d
  wire :cp_flush_l2
  wire :br_iu_hold_d
  wire :br_iu_hold_l2
  wire :fpr_iu5_i0_src1_p, width: 6
  wire :fpr_iu5_i0_src2_p, width: 6
  wire :fpr_iu5_i0_src3_p, width: 6
  wire :fpr_iu5_i1_src1_p, width: 6
  wire :fpr_iu5_i1_src2_p, width: 6
  wire :fpr_iu5_i1_src3_p, width: 6
  wire :fpr_iu5_i0_src1_itag, width: 7
  wire :fpr_iu5_i0_src2_itag, width: 7
  wire :fpr_iu5_i0_src3_itag, width: 7
  wire :fpr_iu5_i1_src1_itag, width: 7
  wire :fpr_iu5_i1_src2_itag, width: 7
  wire :fpr_iu5_i1_src3_itag, width: 7
  wire :fpr_s1_dep_hit
  wire :fpr_s2_dep_hit
  wire :fpr_s3_dep_hit
  wire :fpr_cp_i0_wr_v
  wire :fpr_cp_i0_wr_a, width: 6
  wire :fpr_cp_i0_wr_p, width: 6
  wire :fpr_cp_i0_wr_itag, width: 7
  wire :fpr_cp_i1_wr_v
  wire :fpr_cp_i1_wr_a, width: 6
  wire :fpr_cp_i1_wr_p, width: 6
  wire :fpr_cp_i1_wr_itag, width: 7
  wire :fpr_spec_i0_wr_v
  wire :fpr_spec_i0_wr_v_fast
  wire :fpr_spec_i0_wr_a, width: 6
  wire :fpr_spec_i0_wr_p, width: 6
  wire :fpr_spec_i0_wr_itag, width: 7
  wire :fpr_spec_i1_wr_v
  wire :fpr_spec_i1_wr_v_fast
  wire :fpr_spec_i1_wr_a, width: 6
  wire :fpr_spec_i1_wr_p, width: 6
  wire :fpr_spec_i1_wr_itag, width: 7
  wire :next_fpr_0_v
  wire :next_fpr_0, width: 6
  wire :next_fpr_1_v
  wire :next_fpr_1, width: 6
  wire :fpscr_cp_i0_wr_v
  wire :fpscr_cp_i0_wr_a, width: 5
  wire :fpscr_cp_i0_wr_p, width: 5
  wire :fpscr_cp_i0_wr_itag, width: 7
  wire :fpscr_cp_i1_wr_v
  wire :fpscr_cp_i1_wr_a, width: 5
  wire :fpscr_cp_i1_wr_p, width: 5
  wire :fpscr_cp_i1_wr_itag, width: 7
  wire :fpscr_spec_i0_wr_v
  wire :fpscr_spec_i0_wr_v_fast
  wire :fpscr_spec_i0_wr_a, width: 5
  wire :fpscr_spec_i0_wr_p, width: 5
  wire :fpscr_spec_i0_wr_itag, width: 7
  wire :fpscr_spec_i1_wr_v
  wire :fpscr_spec_i1_wr_v_fast
  wire :fpscr_spec_i1_wr_a, width: 5
  wire :fpscr_spec_i1_wr_p, width: 5
  wire :fpscr_spec_i1_wr_itag, width: 7
  wire :next_fpscr_0_v
  wire :next_fpscr_0, width: 5
  wire :next_fpscr_1_v
  wire :next_fpscr_1, width: 5
  wire :fpr_send_cnt, width: 2
  wire :fpscr_send_cnt, width: 2
  wire :fpr_send_ok
  wire :fpscr_send_ok
  wire :send_instructions
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :dual_issue_use_fx
  wire :fpr_rn_map_func_scan_in
  wire :fpr_rn_map_func_scan_out
  wire :fpscr_rn_map_func_scan_in
  wire :fpscr_rn_map_func_scan_out
  wire :fpscr_rn_map_src1_a, width: 5
  wire :fpscr_rn_map_src2_a, width: 5
  wire :fpscr_rn_map_src3_a, width: 5
  wire :fpscr_rn_map_src4_a, width: 5
  wire :fpscr_rn_map_src5_a, width: 5
  wire :fpscr_rn_map_src6_a, width: 5
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :br_iu_hold_latch_scin
  wire :br_iu_hold_latch_scout
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2

  instance :fpr_rn_map, IuqRnMap
  port :vdd => [:fpr_rn_map, :vdd]
  port :gnd => [:fpr_rn_map, :gnd]
  port :clk => [:fpr_rn_map, :clk]
  port :rst => [:fpr_rn_map, :rst]
  port :pc_iu_func_sl_thold_0_b => [:fpr_rn_map, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:fpr_rn_map, :pc_iu_sg_0]
  port :force_t => [:fpr_rn_map, :force_t]
  port :d_mode => [:fpr_rn_map, :d_mode]
  port :delay_lclkr => [:fpr_rn_map, :delay_lclkr]
  port :mpw1_b => [:fpr_rn_map, :mpw1_b]
  port :mpw2_b => [:fpr_rn_map, :mpw2_b]
  port :fpr_rn_map_func_scan_in => [:fpr_rn_map, :func_scan_in]
  port [:fpr_rn_map, :func_scan_out] => :fpr_rn_map_func_scan_out
  port :fpr_spec_i0_wr_v => [:fpr_rn_map, :take_a]
  port :fpr_spec_i1_wr_v => [:fpr_rn_map, :take_b]
  port [:fpr_rn_map, :next_reg_a_val] => :next_fpr_0_v
  port [:fpr_rn_map, :next_reg_a] => :next_fpr_0
  port [:fpr_rn_map, :next_reg_b_val] => :next_fpr_1_v
  port [:fpr_rn_map, :next_reg_b] => :next_fpr_1
  port :iu_au_iu5_i0_s1_a => [:fpr_rn_map, :src1_a]
  port [:fpr_rn_map, :src1_p] => :fpr_iu5_i0_src1_p
  port [:fpr_rn_map, :src1_itag] => :fpr_iu5_i0_src1_itag
  port :iu_au_iu5_i0_s2_a => [:fpr_rn_map, :src2_a]
  port [:fpr_rn_map, :src2_p] => :fpr_iu5_i0_src2_p
  port [:fpr_rn_map, :src2_itag] => :fpr_iu5_i0_src2_itag
  port :iu_au_iu5_i0_s3_a => [:fpr_rn_map, :src3_a]
  port [:fpr_rn_map, :src3_p] => :fpr_iu5_i0_src3_p
  port [:fpr_rn_map, :src3_itag] => :fpr_iu5_i0_src3_itag
  port :iu_au_iu5_i1_s1_a => [:fpr_rn_map, :src4_a]
  port [:fpr_rn_map, :src4_p] => :fpr_iu5_i1_src1_p
  port [:fpr_rn_map, :src4_itag] => :fpr_iu5_i1_src1_itag
  port :iu_au_iu5_i1_s2_a => [:fpr_rn_map, :src5_a]
  port [:fpr_rn_map, :src5_p] => :fpr_iu5_i1_src2_p
  port [:fpr_rn_map, :src5_itag] => :fpr_iu5_i1_src2_itag
  port :iu_au_iu5_i1_s3_a => [:fpr_rn_map, :src6_a]
  port [:fpr_rn_map, :src6_p] => :fpr_iu5_i1_src3_p
  port [:fpr_rn_map, :src6_itag] => :fpr_iu5_i1_src3_itag
  port :fpr_cp_i0_wr_v => [:fpr_rn_map, :comp_0_wr_val]
  port :fpr_cp_i0_wr_a => [:fpr_rn_map, :comp_0_wr_arc]
  port :fpr_cp_i0_wr_p => [:fpr_rn_map, :comp_0_wr_rename]
  port :fpr_cp_i0_wr_itag => [:fpr_rn_map, :comp_0_wr_itag]
  port :fpr_cp_i1_wr_v => [:fpr_rn_map, :comp_1_wr_val]
  port :fpr_cp_i1_wr_a => [:fpr_rn_map, :comp_1_wr_arc]
  port :fpr_cp_i1_wr_p => [:fpr_rn_map, :comp_1_wr_rename]
  port :fpr_cp_i1_wr_itag => [:fpr_rn_map, :comp_1_wr_itag]
  port :fpr_spec_i0_wr_v => [:fpr_rn_map, :spec_0_wr_val]
  port :fpr_spec_i0_wr_v_fast => [:fpr_rn_map, :spec_0_wr_val_fast]
  port :fpr_spec_i0_wr_a => [:fpr_rn_map, :spec_0_wr_arc]
  port :fpr_spec_i0_wr_p => [:fpr_rn_map, :spec_0_wr_rename]
  port :fpr_spec_i0_wr_itag => [:fpr_rn_map, :spec_0_wr_itag]
  port :fpr_s1_dep_hit => [:fpr_rn_map, :spec_1_dep_hit_s1]
  port :fpr_s2_dep_hit => [:fpr_rn_map, :spec_1_dep_hit_s2]
  port :fpr_s3_dep_hit => [:fpr_rn_map, :spec_1_dep_hit_s3]
  port :fpr_spec_i1_wr_v => [:fpr_rn_map, :spec_1_wr_val]
  port :fpr_spec_i1_wr_v_fast => [:fpr_rn_map, :spec_1_wr_val_fast]
  port :fpr_spec_i1_wr_a => [:fpr_rn_map, :spec_1_wr_arc]
  port :fpr_spec_i1_wr_p => [:fpr_rn_map, :spec_1_wr_rename]
  port :fpr_spec_i1_wr_itag => [:fpr_rn_map, :spec_1_wr_itag]
  port :cp_flush_l2 => [:fpr_rn_map, :flush_map]

  instance :fpscr_rn_map, IuqRnMap448
  port :vdd => [:fpscr_rn_map, :vdd]
  port :gnd => [:fpscr_rn_map, :gnd]
  port :clk => [:fpscr_rn_map, :clk]
  port :rst => [:fpscr_rn_map, :rst]
  port :pc_iu_func_sl_thold_0_b => [:fpscr_rn_map, :pc_iu_func_sl_thold_0_b]
  port :pc_iu_sg_0 => [:fpscr_rn_map, :pc_iu_sg_0]
  port :force_t => [:fpscr_rn_map, :force_t]
  port :d_mode => [:fpscr_rn_map, :d_mode]
  port :delay_lclkr => [:fpscr_rn_map, :delay_lclkr]
  port :mpw1_b => [:fpscr_rn_map, :mpw1_b]
  port :mpw2_b => [:fpscr_rn_map, :mpw2_b]
  port :fpscr_rn_map_func_scan_in => [:fpscr_rn_map, :func_scan_in]
  port [:fpscr_rn_map, :func_scan_out] => :fpscr_rn_map_func_scan_out
  port :fpscr_spec_i0_wr_v => [:fpscr_rn_map, :take_a]
  port :fpscr_spec_i1_wr_v => [:fpscr_rn_map, :take_b]
  port [:fpscr_rn_map, :next_reg_a_val] => :next_fpscr_0_v
  port [:fpscr_rn_map, :next_reg_a] => :next_fpscr_0
  port [:fpscr_rn_map, :next_reg_b_val] => :next_fpscr_1_v
  port [:fpscr_rn_map, :next_reg_b] => :next_fpscr_1
  port :fpscr_rn_map_src1_a => [:fpscr_rn_map, :src1_a]
  port :fpscr_rn_map_src2_a => [:fpscr_rn_map, :src2_a]
  port :fpscr_rn_map_src3_a => [:fpscr_rn_map, :src3_a]
  port :fpscr_rn_map_src4_a => [:fpscr_rn_map, :src4_a]
  port :fpscr_rn_map_src5_a => [:fpscr_rn_map, :src5_a]
  port :fpscr_rn_map_src6_a => [:fpscr_rn_map, :src6_a]
  port :fpscr_cp_i0_wr_v => [:fpscr_rn_map, :comp_0_wr_val]
  port :fpscr_cp_i0_wr_a => [:fpscr_rn_map, :comp_0_wr_arc]
  port :fpscr_cp_i0_wr_p => [:fpscr_rn_map, :comp_0_wr_rename]
  port :fpscr_cp_i0_wr_itag => [:fpscr_rn_map, :comp_0_wr_itag]
  port :fpscr_cp_i1_wr_v => [:fpscr_rn_map, :comp_1_wr_val]
  port :fpscr_cp_i1_wr_a => [:fpscr_rn_map, :comp_1_wr_arc]
  port :fpscr_cp_i1_wr_p => [:fpscr_rn_map, :comp_1_wr_rename]
  port :fpscr_cp_i1_wr_itag => [:fpscr_rn_map, :comp_1_wr_itag]
  port :fpscr_spec_i0_wr_v => [:fpscr_rn_map, :spec_0_wr_val]
  port :fpscr_spec_i0_wr_v_fast => [:fpscr_rn_map, :spec_0_wr_val_fast]
  port :fpscr_spec_i0_wr_a => [:fpscr_rn_map, :spec_0_wr_arc]
  port :fpscr_spec_i0_wr_p => [:fpscr_rn_map, :spec_0_wr_rename]
  port :fpscr_spec_i0_wr_itag => [:fpscr_rn_map, :spec_0_wr_itag]
  port :gnd => [:fpscr_rn_map, :spec_1_dep_hit_s1]
  port :gnd => [:fpscr_rn_map, :spec_1_dep_hit_s2]
  port :gnd => [:fpscr_rn_map, :spec_1_dep_hit_s3]
  port :fpscr_spec_i1_wr_v => [:fpscr_rn_map, :spec_1_wr_val]
  port :fpscr_spec_i1_wr_v_fast => [:fpscr_rn_map, :spec_1_wr_val_fast]
  port :fpscr_spec_i1_wr_a => [:fpscr_rn_map, :spec_1_wr_arc]
  port :fpscr_spec_i1_wr_p => [:fpscr_rn_map, :spec_1_wr_rename]
  port :fpscr_spec_i1_wr_itag => [:fpscr_rn_map, :spec_1_wr_itag]
  port :cp_flush_l2 => [:fpscr_rn_map, :flush_map]

  instance :cp_flush_latch, TriRlmlatchP
  port :vdd => [:cp_flush_latch, :vd]
  port :gnd => [:cp_flush_latch, :gd]
  port :clk => [:cp_flush_latch, :clk]
  port :rst => [:cp_flush_latch, :rst]
  port :tiup => [:cp_flush_latch, :act]
  port :force_t => [:cp_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_flush_latch, :thold_b]
  port :d_mode => [:cp_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:cp_flush_latch, :sg]
  port :delay_lclkr => [:cp_flush_latch, :delay_lclkr]
  port :mpw1_b => [:cp_flush_latch, :mpw1_b]
  port :mpw2_b => [:cp_flush_latch, :mpw2_b]
  port :cp_flush_latch_scin => [:cp_flush_latch, :scin]
  port :cp_flush_d => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_l2

  instance :br_iu_hold_latch, TriRlmlatchP
  port :vdd => [:br_iu_hold_latch, :vd]
  port :gnd => [:br_iu_hold_latch, :gd]
  port :clk => [:br_iu_hold_latch, :clk]
  port :rst => [:br_iu_hold_latch, :rst]
  port :tiup => [:br_iu_hold_latch, :act]
  port :force_t => [:br_iu_hold_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:br_iu_hold_latch, :thold_b]
  port :d_mode => [:br_iu_hold_latch, :d_mode]
  port :pc_iu_sg_0 => [:br_iu_hold_latch, :sg]
  port :delay_lclkr => [:br_iu_hold_latch, :delay_lclkr]
  port :mpw1_b => [:br_iu_hold_latch, :mpw1_b]
  port :mpw2_b => [:br_iu_hold_latch, :mpw2_b]
  port :br_iu_hold_latch_scin => [:br_iu_hold_latch, :scin]
  port :br_iu_hold_d => [:br_iu_hold_latch, :din]
  port [:br_iu_hold_latch, :scout] => :br_iu_hold_latch_scout
  port [:br_iu_hold_latch, :dout] => :br_iu_hold_l2

  instance :perv_2to1_reg, TriPlat33
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat33
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :clkoff_b => [:perv_lcbor, :clkoff_b]
  port :pc_iu_func_sl_thold_0 => [:perv_lcbor, :thold]
  port :pc_iu_sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :pc_iu_func_sl_thold_0_b

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    cp_flush_d <= cp_flush
    br_iu_hold_d <= ((br_iu_redirect | br_iu_hold_l2) & (~cp_flush_l2))
    fpr_send_cnt <= cat(
      (iu_au_iu5_i0_t2_v & (iu_au_iu5_i0_t2_t == lit(6, width: 3))),
      (iu_au_iu5_i1_t2_v & (iu_au_iu5_i1_t2_t == lit(6, width: 3)))
    )
    fpscr_send_cnt <= cat(
      (iu_au_iu5_i0_t1_v & (iu_au_iu5_i0_t1_t == lit(7, width: 3))),
      (iu_au_iu5_i1_t1_v & (iu_au_iu5_i1_t1_t == lit(7, width: 3)))
    )
    fpr_send_ok <= (((fpr_send_cnt == lit(0, width: 2)) | ((fpr_send_cnt[1] ^ fpr_send_cnt[0]) & next_fpr_0_v)) | (next_fpr_0_v & next_fpr_1_v))
    _fpscr_send_ok_1 = ((fpscr_send_cnt == lit(0, width: 2)) | ((fpscr_send_cnt[1] ^ fpscr_send_cnt[0]) & next_fpscr_0_v))
    fpscr_send_ok <= (_fpscr_send_ok_1 | (next_fpscr_0_v & next_fpscr_1_v))
    au_iu_iu5_axu0_send_ok <= (fpr_send_ok & fpscr_send_ok)
    au_iu_iu5_axu1_send_ok <= lit(1, width: 1)
    send_instructions <= ((((fpr_send_ok & fpscr_send_ok) & iu_au_iu5_send_ok) & iu_au_iu5_i0_vld) & (~br_iu_hold_l2))
    dual_issue_use_fx <= lit(0, width: 1)
    au_iu_iu5_stall <= (~(fpr_send_ok & fpscr_send_ok))
    au_iu_iu5_i0_t1_p <= cat(lit(0, width: 1), next_fpscr_0)
    au_iu_iu5_i0_t2_p <= next_fpr_0
    au_iu_iu5_i0_t3_p <= lit(0, width: 6)
    au_iu_iu5_i0_s1_p <= fpr_iu5_i0_src1_p
    au_iu_iu5_i0_s2_p <= fpr_iu5_i0_src2_p
    au_iu_iu5_i0_s3_p <= fpr_iu5_i0_src3_p
    au_iu_iu5_i0_s1_itag <= fpr_iu5_i0_src1_itag
    au_iu_iu5_i0_s2_itag <= fpr_iu5_i0_src2_itag
    au_iu_iu5_i0_s3_itag <= fpr_iu5_i0_src3_itag
    au_iu_iu5_i1_t1_p <= cat(lit(0, width: 1), next_fpscr_1)
    au_iu_iu5_i1_t2_p <= next_fpr_1
    au_iu_iu5_i1_t3_p <= lit(0, width: 6)
    au_iu_iu5_i1_s1_p <= fpr_iu5_i1_src1_p
    au_iu_iu5_i1_s2_p <= fpr_iu5_i1_src2_p
    au_iu_iu5_i1_s3_p <= fpr_iu5_i1_src3_p
    au_iu_iu5_i1_s1_itag <= fpr_iu5_i1_src1_itag
    au_iu_iu5_i1_s2_itag <= fpr_iu5_i1_src2_itag
    au_iu_iu5_i1_s3_itag <= fpr_iu5_i1_src3_itag
    au_iu_iu5_i1_s1_dep_hit <= (fpr_s1_dep_hit & (iu_au_iu5_i1_s1_t == lit(6, width: 3)))
    au_iu_iu5_i1_s2_dep_hit <= (fpr_s2_dep_hit & (iu_au_iu5_i1_s2_t == lit(6, width: 3)))
    au_iu_iu5_i1_s3_dep_hit <= (fpr_s3_dep_hit & (iu_au_iu5_i1_s3_t == lit(6, width: 3)))
    fpr_cp_i0_wr_v <= ((cp_rn_i0_t2_v & (cp_rn_i0_t2_t == lit(6, width: 3))) & (~(cp_rn_i0_axu_exception == lit(5, width: 4))))
    fpr_cp_i0_wr_a <= cp_rn_i0_t2_a
    fpr_cp_i0_wr_p <= cp_rn_i0_t2_p
    fpr_cp_i0_wr_itag <= cp_rn_i0_itag
    fpr_cp_i1_wr_v <= ((cp_rn_i1_t2_v & (cp_rn_i1_t2_t == lit(6, width: 3))) & (~(cp_rn_i1_axu_exception == lit(5, width: 4))))
    fpr_cp_i1_wr_a <= cp_rn_i1_t2_a
    fpr_cp_i1_wr_p <= cp_rn_i1_t2_p
    fpr_cp_i1_wr_itag <= cp_rn_i1_itag
    fpr_spec_i0_wr_v <= (send_instructions & (~(fpr_send_cnt == lit(0, width: 2))))
    fpr_spec_i0_wr_v_fast <= (~(fpr_send_cnt == lit(0, width: 2)))
    _fpr_spec_i0_wr_a_2 = (mux(fpr_send_cnt[1], iu_au_iu5_i0_t2_a.resize(32), lit(0, width: 32)) | mux(((~fpr_send_cnt[1]) & fpr_send_cnt[0]), iu_au_iu5_i1_t2_a.resize(32), lit(0, width: 32)))
    fpr_spec_i0_wr_a <= _fpr_spec_i0_wr_a_2.resize(6)
    fpr_spec_i0_wr_p <= next_fpr_0
    _fpr_spec_i0_wr_itag_3 = mux(((~fpr_send_cnt[1]) & fpr_send_cnt[0]), iu_au_iu5_next_itag_i1.resize(32), lit(0, width: 32))
    _fpr_spec_i0_wr_itag_4 = (mux(fpr_send_cnt[1], iu_au_iu5_next_itag_i0.resize(32), lit(0, width: 32)) | _fpr_spec_i0_wr_itag_3)
    fpr_spec_i0_wr_itag <= _fpr_spec_i0_wr_itag_4.resize(7)
    fpr_spec_i1_wr_v <= (send_instructions & (fpr_send_cnt == lit(3, width: 2)))
    fpr_spec_i1_wr_v_fast <= (fpr_send_cnt == lit(3, width: 2))
    fpr_spec_i1_wr_a <= iu_au_iu5_i1_t2_a
    fpr_spec_i1_wr_p <= next_fpr_1
    fpr_spec_i1_wr_itag <= iu_au_iu5_next_itag_i1
    fpr_s1_dep_hit <= ((fpr_spec_i0_wr_v_fast & fpr_send_cnt[1]) & (fpr_spec_i0_wr_a == iu_au_iu5_i1_s1_a))
    fpr_s2_dep_hit <= ((fpr_spec_i0_wr_v_fast & fpr_send_cnt[1]) & (fpr_spec_i0_wr_a == iu_au_iu5_i1_s2_a))
    fpr_s3_dep_hit <= ((fpr_spec_i0_wr_v_fast & fpr_send_cnt[1]) & (fpr_spec_i0_wr_a == iu_au_iu5_i1_s3_a))
    fpscr_cp_i0_wr_v <= (cp_rn_i0_t1_v & (cp_rn_i0_t1_t == lit(7, width: 3)))
    fpscr_cp_i0_wr_a <= cp_rn_i0_t1_a[4..0]
    fpscr_cp_i0_wr_p <= cp_rn_i0_t1_p[4..0]
    fpscr_cp_i0_wr_itag <= cp_rn_i0_itag
    fpscr_cp_i1_wr_v <= (cp_rn_i1_t1_v & (cp_rn_i1_t1_t == lit(7, width: 3)))
    fpscr_cp_i1_wr_a <= cp_rn_i1_t1_a[4..0]
    fpscr_cp_i1_wr_p <= cp_rn_i1_t1_p[4..0]
    fpscr_cp_i1_wr_itag <= cp_rn_i1_itag
    fpscr_spec_i0_wr_v <= (send_instructions & (~(fpscr_send_cnt == lit(0, width: 2))))
    fpscr_spec_i0_wr_v_fast <= (~(fpscr_send_cnt == lit(0, width: 2)))
    _fpscr_spec_i0_wr_a_5 = mux(((~fpscr_send_cnt[1]) & fpscr_send_cnt[0]), iu_au_iu5_i1_t1_a[4..0].resize(32), lit(0, width: 32))
    _fpscr_spec_i0_wr_a_6 = (mux(fpscr_send_cnt[1], iu_au_iu5_i0_t1_a[4..0].resize(32), lit(0, width: 32)) | _fpscr_spec_i0_wr_a_5)
    fpscr_spec_i0_wr_a <= _fpscr_spec_i0_wr_a_6.resize(5)
    fpscr_spec_i0_wr_p <= next_fpscr_0
    _fpscr_spec_i0_wr_itag_7 = mux(((~fpscr_send_cnt[1]) & fpscr_send_cnt[0]), iu_au_iu5_next_itag_i1.resize(32), lit(0, width: 32))
    _fpscr_spec_i0_wr_itag_8 = (mux(fpscr_send_cnt[1], iu_au_iu5_next_itag_i0.resize(32), lit(0, width: 32)) | _fpscr_spec_i0_wr_itag_7)
    fpscr_spec_i0_wr_itag <= _fpscr_spec_i0_wr_itag_8.resize(7)
    fpscr_spec_i1_wr_v <= (send_instructions & (fpscr_send_cnt == lit(3, width: 2)))
    fpscr_spec_i1_wr_v_fast <= (fpscr_send_cnt == lit(3, width: 2))
    fpscr_spec_i1_wr_a <= iu_au_iu5_i1_t1_a[4..0]
    fpscr_spec_i1_wr_p <= next_fpscr_1
    fpscr_spec_i1_wr_itag <= iu_au_iu5_next_itag_i1
    map_siv <= cat(func_scan_in, fpr_rn_map_func_scan_out)
    siv <= cat(br_iu_hold_latch_scout, fpscr_rn_map_func_scan_out)
    func_scan_out <= cp_flush_latch_scout
    fpr_rn_map_func_scan_in <= func_scan_in
    fpscr_rn_map_func_scan_in <= fpr_rn_map_func_scan_out
    fpscr_rn_map_src1_a <= iu_au_iu5_i0_s1_a[4..0]
    fpscr_rn_map_src2_a <= iu_au_iu5_i0_s2_a[4..0]
    fpscr_rn_map_src3_a <= iu_au_iu5_i0_s3_a[4..0]
    fpscr_rn_map_src4_a <= iu_au_iu5_i1_s1_a[4..0]
    fpscr_rn_map_src5_a <= iu_au_iu5_i1_s2_a[4..0]
    fpscr_rn_map_src6_a <= iu_au_iu5_i1_s3_a[4..0]
    cp_flush_latch_scin <= br_iu_hold_latch_scout
    br_iu_hold_latch_scin <= fpscr_rn_map_func_scan_out
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[1]
    map_sov <= cat(fpr_rn_map_func_scan_out, fpscr_rn_map_func_scan_out)
    sov <= cat(cp_flush_latch_scout, br_iu_hold_latch_scout)
  end
end
