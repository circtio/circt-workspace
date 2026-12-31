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
# //  Description:  LQ SFX Bypass Unit
# //
# //*****************************************************************************

# dev/verilog/work/lq_byp.v:39 (fixed configuration)
class LqByp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_byp"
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
  input :func_slp_sl_force
  input :func_slp_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :xu0_lq_ex3_act
  input :xu0_lq_ex3_abort
  input :xu0_lq_ex3_rt, width: 64
  input :xu0_lq_ex4_rt, width: 64
  input :xu0_lq_ex6_act
  input :xu0_lq_ex6_rt, width: 64
  input :xu1_lq_ex3_act
  input :xu1_lq_ex3_abort
  input :xu1_lq_ex3_rt, width: 64
  output :lq_xu_ex5_rt, width: 64
  input :dec_byp_ex0_stg_act
  input :dec_byp_ex1_stg_act
  input :dec_byp_ex5_stg_act
  input :dec_byp_ex6_stg_act
  input :dec_byp_ex7_stg_act
  input :dec_byp_ex1_s1_vld
  input :dec_byp_ex1_s2_vld
  input :dec_byp_ex1_use_imm
  input :dec_byp_ex1_imm, width: 64
  input :dec_byp_ex1_rs1_zero
  output :byp_ex2_req_aborted
  output :byp_dec_ex1_s1_abort
  output :byp_dec_ex1_s2_abort
  output :ctl_lsq_ex4_xu1_data, width: 64
  output :ctl_lsq_ex6_ldh_dacrw, width: 4
  input :lsq_ctl_ex5_fwd_val
  input :lsq_ctl_ex5_fwd_data, width: 64
  input :lsq_ctl_rel2_data, width: 128
  input :dcc_byp_rel2_stg_act
  input :dcc_byp_rel3_stg_act
  input :dcc_byp_ram_act
  input :dcc_byp_ex4_moveOp_val
  input :dcc_byp_stq6_moveOp_val
  input :dcc_byp_ex4_move_data, width: 64
  input :dcc_byp_ex5_lq_req_abort
  input :dcc_byp_ex5_byte_mask, width: 8
  input :dcc_byp_ex6_thrd_id
  input :dcc_byp_ex6_dvc1_en
  input :dcc_byp_ex6_dvc2_en
  input :dcc_byp_ex6_dacr_cmpr, width: 4
  input :dat_ctl_ex5_load_data, width: 64
  input :dat_ctl_stq6_axu_data, width: 64
  input :dcc_byp_ram_sel
  output :byp_dir_ex2_rs1, width: 64
  output :byp_dir_ex2_rs2, width: 64
  input :spr_byp_spr_dvc1_dbg, width: 64
  input :spr_byp_spr_dvc2_dbg, width: 64
  input :spr_byp_spr_dbcr2_dvc1m, width: 2
  input :spr_byp_spr_dbcr2_dvc1be, width: 8
  input :spr_byp_spr_dbcr2_dvc2m, width: 2
  input :spr_byp_spr_dbcr2_dvc2be, width: 8
  input :rv_lq_ex0_s1_xu0_sel, width: 11
  input :rv_lq_ex0_s2_xu0_sel, width: 11
  input :rv_lq_ex0_s1_xu1_sel, width: 6
  input :rv_lq_ex0_s2_xu1_sel, width: 6
  input :rv_lq_ex0_s1_lq_sel, width: 5
  input :rv_lq_ex0_s2_lq_sel, width: 5
  input :rv_lq_ex0_s1_rel_sel, width: 2
  input :rv_lq_ex0_s2_rel_sel, width: 2
  output :lq_pc_ram_data, width: 64
  input :rv_lq_gpr_ex1_r0d, width: 64
  input :rv_lq_gpr_ex1_r1d, width: 64
  output :lq_rv_gpr_ex6_wd, width: 72
  output :lq_rv_gpr_rel_wd, width: 72
  output :lq_xu_gpr_rel_wd, width: 72
  output :lq_rv_ex2_s1_abort
  output :lq_rv_ex2_s2_abort

  wire :tiup
  wire :tidn
  wire :ex1_rs1_byp_sel, width: 5
  wire :ex1_rs1_abort_byp_sel, width: 3
  wire :ex1_rs2_byp_sel, width: 5
  wire :ex1_rs2_abort_byp_sel, width: 3
  wire :ex3_xu0_rt, width: 64
  wire :ex4_xu0_rt, width: 64
  wire :ex5_xu0_rt, width: 64
  wire :ex6_xu0_rt, width: 64
  wire :ex7_xu0_rt, width: 64
  wire :ex8_xu0_rt, width: 64
  wire :ex3_xu1_rt, width: 64
  wire :ex4_xu1_rt, width: 64
  wire :ex5_xu1_rt, width: 64
  wire :rel2_rel_rt, width: 64
  wire :ex1_s1_load_byp_val
  wire :ex1_s1_load_abort_byp_val
  wire :ex1_s1_load_data, width: 64
  wire :ex1_s2_load_byp_val
  wire :ex1_s2_load_abort_byp_val
  wire :ex1_s2_load_data, width: 64
  wire :ex1_s1_reload_byp_val
  wire :ex1_s1_reload_data, width: 64
  wire :ex1_s2_reload_byp_val
  wire :ex1_s2_reload_data, width: 64
  wire :ex1_s1_xu0_byp_val
  wire :ex1_s1_xu0_abort_byp_val
  wire :ex1_s1_xu0_data, width: 64
  wire :ex1_s2_xu0_byp_val
  wire :ex1_s2_xu0_abort_byp_val
  wire :ex1_s2_xu0_data, width: 64
  wire :ex1_s1_xu1_byp_val
  wire :ex1_s1_xu1_abort_byp_val
  wire :ex1_s1_xu1_data, width: 64
  wire :ex1_s2_xu1_byp_val
  wire :ex1_s2_xu1_abort_byp_val
  wire :ex1_s2_xu1_data, width: 64
  wire :ex3_xu0_stg_act
  wire :ex3_xu1_stg_act
  wire :ex4_move_data_sel
  wire :ex5_load_move_data, width: 64
  wire :ex5_load_data, width: 64
  wire :ex5_fx_ld_data, width: 64
  wire :ex5_fx_ld_data_par, width: 8
  wire :spr_dbcr2_dvc1m, width: 2
  wire :spr_dbcr2_dvc2m, width: 2
  wire :spr_dbcr2_dvc1be, width: 8
  wire :spr_dbcr2_dvc2be, width: 8
  wire :ex6_dvc1_cmp_d, width: 8
  wire :ex6_dvc1_cmp_q, width: 8
  wire :ex6_dvc2_cmp_d, width: 8
  wire :ex6_dvc2_cmp_q, width: 8
  wire :ex6_dvc1r_cmpr
  wire :ex6_dvc2r_cmpr
  wire :ex6_dacrw, width: 4
  wire :rel2_data_par, width: 8
  wire :rel2_rv_rel_data, width: 72
  wire :rel2_xu_rel_data, width: 72
  wire :spr_dbcr2_dvc1m_tid, width: 2
  wire :spr_dbcr2_dvc1be_tid, width: 8
  wire :spr_dbcr2_dvc2m_tid, width: 2
  wire :spr_dbcr2_dvc2be_tid, width: 8
  wire :ex5_lq_req_abort
  wire :ex3_xu0_req_abort
  wire :ex3_xu1_req_abort
  wire :ex1_s1_load_abort
  wire :ex1_s2_load_abort
  wire :ex1_s1_xu0_abort
  wire :ex1_s2_xu0_abort
  wire :ex1_s1_xu1_abort
  wire :ex1_s2_xu1_abort
  wire :ex2_req_aborted
  wire :ex2_rs1_d, width: 64
  wire :ex2_rs1_q, width: 64
  wire :ex2_rs2_d, width: 64
  wire :ex2_rs2_q, width: 64
  wire :ex1_s1_abort
  wire :ex2_s1_abort_d
  wire :ex2_s1_abort_q
  wire :ex1_s2_abort
  wire :ex2_s2_abort_d
  wire :ex2_s2_abort_q
  wire :ex1_s1_xu0_sel_q, width: 11
  wire :ex1_s2_xu0_sel_q, width: 11
  wire :ex1_s1_xu1_sel_q, width: 6
  wire :ex1_s2_xu1_sel_q, width: 6
  wire :ex1_s1_lq_sel_q, width: 5
  wire :ex1_s2_lq_sel_q, width: 5
  wire :ex1_s1_rel_sel_q, width: 2
  wire :ex1_s2_rel_sel_q, width: 2
  wire :ex5_xu0_rt_q, width: 64
  wire :ex6_xu0_rt_q, width: 64
  wire :ex7_xu0_rt_d, width: 64
  wire :ex7_xu0_rt_q, width: 64
  wire :ex8_xu0_rt_q, width: 64
  wire :ex4_xu0_req_abort_d
  wire :ex4_xu0_req_abort_q
  wire :ex5_xu0_req_abort_d
  wire :ex5_xu0_req_abort_q
  wire :ex6_xu0_req_abort_d
  wire :ex6_xu0_req_abort_q
  wire :ex7_xu0_req_abort_d
  wire :ex7_xu0_req_abort_q
  wire :ex8_xu0_req_abort_d
  wire :ex8_xu0_req_abort_q
  wire :ex9_xu0_req_abort_d
  wire :ex9_xu0_req_abort_q
  wire :ex10_xu0_req_abort_d
  wire :ex10_xu0_req_abort_q
  wire :ex11_xu0_req_abort_d
  wire :ex11_xu0_req_abort_q
  wire :ex12_xu0_req_abort_d
  wire :ex12_xu0_req_abort_q
  wire :ex13_xu0_req_abort_d
  wire :ex13_xu0_req_abort_q
  wire :ex4_xu1_rt_q, width: 64
  wire :ex5_xu1_rt_q, width: 64
  wire :ex4_xu1_req_abort_d
  wire :ex4_xu1_req_abort_q
  wire :ex5_xu1_req_abort_d
  wire :ex5_xu1_req_abort_q
  wire :ex6_xu1_req_abort_d
  wire :ex6_xu1_req_abort_q
  wire :ex7_xu1_req_abort_d
  wire :ex7_xu1_req_abort_q
  wire :ex8_xu1_req_abort_d
  wire :ex8_xu1_req_abort_q
  wire :rel3_rel_rt_d, width: 64
  wire :rel3_rel_rt_q, width: 64
  wire :rel4_rel_rt_d, width: 64
  wire :rel4_rel_rt_q, width: 64
  wire :ex6_fx_ld_data_d, width: 64
  wire :ex6_fx_ld_data_q, width: 64
  wire :ex7_fx_ld_data_d, width: 64
  wire :ex7_fx_ld_data_q, width: 64
  wire :ex8_fx_ld_data_d, width: 64
  wire :ex8_fx_ld_data_q, width: 64
  wire :ex3_req_aborted_d
  wire :ex3_req_aborted_q
  wire :ex4_req_aborted_d
  wire :ex4_req_aborted_q
  wire :ex5_req_aborted_d
  wire :ex5_req_aborted_q
  wire :ex6_lq_req_abort_d
  wire :ex6_lq_req_abort_q
  wire :ex7_lq_req_abort_d
  wire :ex7_lq_req_abort_q
  wire :ex8_lq_req_abort_d
  wire :ex8_lq_req_abort_q
  wire :ex9_lq_req_abort_d
  wire :ex9_lq_req_abort_q
  wire :ex4_xu0_stg_act_d
  wire :ex4_xu0_stg_act_q
  wire :ex5_xu0_stg_act_d
  wire :ex5_xu0_stg_act_q
  wire :ex6_xu0_stg_act
  wire :ex6_xu0_stg_act_d
  wire :ex6_xu0_stg_act_q
  wire :ex7_xu0_stg_act_d
  wire :ex7_xu0_stg_act_q
  wire :ex4_xu1_stg_act_d
  wire :ex4_xu1_stg_act_q
  wire :ex6_gpr_wd0_d, width: 72
  wire :ex6_gpr_wd0_q, width: 72
  wire :ex5_move_data_sel_d
  wire :ex5_move_data_sel_q
  wire :ex5_mv_rel_data_d, width: 64
  wire :ex5_mv_rel_data_q, width: 64
  wire :lq_pc_ram_data_d, width: 64
  wire :lq_pc_ram_data_q, width: 64
  wire :siv, width: 1126
  wire :sov, width: 1126
  wire :unused
  wire :dvc1Ldh_en00
  wire :dvc2Ldh_en00
  wire :ex2_rs1_latch_scin, width: 64
  wire :ex2_rs1_latch_scout, width: 64
  wire :ex2_rs2_latch_scin, width: 64
  wire :ex2_rs2_latch_scout, width: 64
  wire :ex2_s1_abort_latch_scin
  wire :ex2_s1_abort_latch_scout
  wire :ex2_s2_abort_latch_scin
  wire :ex2_s2_abort_latch_scout
  wire :ex1_s1_xu0_sel_latch_scin, width: 11
  wire :ex1_s1_xu0_sel_latch_scout, width: 11
  wire :ex1_s2_xu0_sel_latch_scin, width: 11
  wire :ex1_s2_xu0_sel_latch_scout, width: 11
  wire :ex1_s1_xu1_sel_latch_scin, width: 6
  wire :ex1_s1_xu1_sel_latch_scout, width: 6
  wire :ex1_s2_xu1_sel_latch_scin, width: 6
  wire :ex1_s2_xu1_sel_latch_scout, width: 6
  wire :ex1_s1_lq_sel_latch_scin, width: 5
  wire :ex1_s1_lq_sel_latch_scout, width: 5
  wire :ex1_s2_lq_sel_latch_scin, width: 5
  wire :ex1_s2_lq_sel_latch_scout, width: 5
  wire :ex1_s1_rel_sel_latch_scin, width: 2
  wire :ex1_s1_rel_sel_latch_scout, width: 2
  wire :ex1_s2_rel_sel_latch_scin, width: 2
  wire :ex1_s2_rel_sel_latch_scout, width: 2
  wire :ex5_xu0_rt_latch_scin, width: 64
  wire :ex5_xu0_rt_latch_scout, width: 64
  wire :ex6_xu0_rt_latch_scin, width: 64
  wire :ex6_xu0_rt_latch_scout, width: 64
  wire :ex7_xu0_rt_latch_scin, width: 64
  wire :ex7_xu0_rt_latch_scout, width: 64
  wire :ex8_xu0_rt_latch_scin, width: 64
  wire :ex8_xu0_rt_latch_scout, width: 64
  wire :ex4_xu0_req_abort_latch_scin
  wire :ex4_xu0_req_abort_latch_scout
  wire :ex5_xu0_req_abort_latch_scin
  wire :ex5_xu0_req_abort_latch_scout
  wire :ex6_xu0_req_abort_latch_scin
  wire :ex6_xu0_req_abort_latch_scout
  wire :ex7_xu0_req_abort_latch_scin
  wire :ex7_xu0_req_abort_latch_scout
  wire :ex8_xu0_req_abort_latch_scin
  wire :ex8_xu0_req_abort_latch_scout
  wire :ex9_xu0_req_abort_latch_scin
  wire :ex9_xu0_req_abort_latch_scout
  wire :ex10_xu0_req_abort_latch_scin
  wire :ex10_xu0_req_abort_latch_scout
  wire :ex11_xu0_req_abort_latch_scin
  wire :ex11_xu0_req_abort_latch_scout
  wire :ex12_xu0_req_abort_latch_scin
  wire :ex12_xu0_req_abort_latch_scout
  wire :ex13_xu0_req_abort_latch_scin
  wire :ex13_xu0_req_abort_latch_scout
  wire :ex4_xu1_rt_latch_scin, width: 64
  wire :ex4_xu1_rt_latch_scout, width: 64
  wire :ex5_xu1_rt_latch_scin, width: 64
  wire :ex5_xu1_rt_latch_scout, width: 64
  wire :ex4_xu1_req_abort_latch_scin
  wire :ex4_xu1_req_abort_latch_scout
  wire :ex5_xu1_req_abort_latch_scin
  wire :ex5_xu1_req_abort_latch_scout
  wire :ex6_xu1_req_abort_latch_scin
  wire :ex6_xu1_req_abort_latch_scout
  wire :ex7_xu1_req_abort_latch_scin
  wire :ex7_xu1_req_abort_latch_scout
  wire :ex8_xu1_req_abort_latch_scin
  wire :ex8_xu1_req_abort_latch_scout
  wire :rel3_rel_rt_latch_scin, width: 64
  wire :rel3_rel_rt_latch_scout, width: 64
  wire :rel4_rel_rt_latch_scin, width: 64
  wire :rel4_rel_rt_latch_scout, width: 64
  wire :ex6_fx_ld_data_latch_scin, width: 64
  wire :ex6_fx_ld_data_latch_scout, width: 64
  wire :ex7_fx_ld_data_latch_scin, width: 64
  wire :ex7_fx_ld_data_latch_scout, width: 64
  wire :ex8_fx_ld_data_latch_scin, width: 64
  wire :ex8_fx_ld_data_latch_scout, width: 64
  wire :ex3_req_aborted_latch_scin
  wire :ex3_req_aborted_latch_scout
  wire :ex4_req_aborted_latch_scin
  wire :ex4_req_aborted_latch_scout
  wire :ex5_req_aborted_latch_scin
  wire :ex5_req_aborted_latch_scout
  wire :ex6_lq_req_abort_latch_scin
  wire :ex6_lq_req_abort_latch_scout
  wire :ex7_lq_req_abort_latch_scin
  wire :ex7_lq_req_abort_latch_scout
  wire :ex8_lq_req_abort_latch_scin
  wire :ex8_lq_req_abort_latch_scout
  wire :ex9_lq_req_abort_latch_scin
  wire :ex9_lq_req_abort_latch_scout
  wire :ex6_gpr_wd0_latch_scin, width: 72
  wire :ex6_gpr_wd0_latch_scout, width: 72
  wire :ex5_move_data_sel_latch_scin
  wire :ex5_move_data_sel_latch_scout
  wire :ex5_mv_rel_data_latch_scin, width: 64
  wire :ex5_mv_rel_data_latch_scout, width: 64
  wire :ex6_dvc1_cmp_latch_scin, width: 8
  wire :ex6_dvc1_cmp_latch_scout, width: 8
  wire :ex6_dvc2_cmp_latch_scin, width: 8
  wire :ex6_dvc2_cmp_latch_scout, width: 8
  wire :lq_pc_ram_data_latch_scin, width: 64
  wire :lq_pc_ram_data_latch_scout, width: 64
  wire :ex4_xu0_stg_act_latch_scin
  wire :ex4_xu0_stg_act_latch_scout
  wire :ex5_xu0_stg_act_latch_scin
  wire :ex5_xu0_stg_act_latch_scout
  wire :ex6_xu0_stg_act_latch_scin
  wire :ex6_xu0_stg_act_latch_scout
  wire :ex7_xu0_stg_act_latch_scin
  wire :ex7_xu0_stg_act_latch_scout
  wire :ex4_xu1_stg_act_latch_scin
  wire :ex4_xu1_stg_act_latch_scout
  wire :ex5_fx_ld_data_par_0_0
  wire :ex5_fx_ld_data_par_1_1
  wire :ex5_fx_ld_data_par_2_2
  wire :ex5_fx_ld_data_par_3_3
  wire :ex5_fx_ld_data_par_4_4
  wire :ex5_fx_ld_data_par_5_5
  wire :ex5_fx_ld_data_par_6_6
  wire :ex5_fx_ld_data_par_7_7
  wire :ex1_rs1_byp_sel_0_0
  wire :ex1_rs1_byp_sel_1_1
  wire :ex1_rs1_byp_sel_2_2
  wire :ex1_rs1_byp_sel_3_3
  wire :ex1_rs1_byp_sel_4_4
  wire :ex1_rs1_abort_byp_sel_0_0
  wire :ex1_rs1_abort_byp_sel_1_1
  wire :ex1_rs1_abort_byp_sel_2_2
  wire :ex1_rs2_byp_sel_0_0
  wire :ex1_rs2_byp_sel_1_1
  wire :ex1_rs2_byp_sel_2_2
  wire :ex1_rs2_byp_sel_3_3
  wire :ex1_rs2_byp_sel_4_4
  wire :ex1_rs2_abort_byp_sel_0_0
  wire :ex1_rs2_abort_byp_sel_1_1
  wire :ex1_rs2_abort_byp_sel_2_2
  wire :ex6_dvc1_cmp_d_0_0
  wire :ex6_dvc1_cmp_d_1_1
  wire :ex6_dvc1_cmp_d_2_2
  wire :ex6_dvc1_cmp_d_3_3
  wire :ex6_dvc1_cmp_d_4_4
  wire :ex6_dvc1_cmp_d_5_5
  wire :ex6_dvc1_cmp_d_6_6
  wire :ex6_dvc1_cmp_d_7_7
  wire :ex6_dvc2_cmp_d_0_0
  wire :ex6_dvc2_cmp_d_1_1
  wire :ex6_dvc2_cmp_d_2_2
  wire :ex6_dvc2_cmp_d_3_3
  wire :ex6_dvc2_cmp_d_4_4
  wire :ex6_dvc2_cmp_d_5_5
  wire :ex6_dvc2_cmp_d_6_6
  wire :ex6_dvc2_cmp_d_7_7
  wire :rel2_data_par_0_0
  wire :rel2_data_par_1_1
  wire :rel2_data_par_2_2
  wire :rel2_data_par_3_3
  wire :rel2_data_par_4_4
  wire :rel2_data_par_5_5
  wire :rel2_data_par_6_6
  wire :rel2_data_par_7_7

  instance :dvc1Ldh, LqSprDvccmp
  port :dcc_byp_ex6_dvc1_en => [:dvc1Ldh, :en]
  port :dvc1Ldh_en00 => [:dvc1Ldh, :en00]
  port :ex6_dvc1_cmp_q => [:dvc1Ldh, :cmp]
  port :spr_dbcr2_dvc1m => [:dvc1Ldh, :dvcm]
  port :spr_dbcr2_dvc1be => [:dvc1Ldh, :dvcbe]
  port [:dvc1Ldh, :dvc_cmpr] => :ex6_dvc1r_cmpr

  instance :dvc2Ldh, LqSprDvccmp
  port :dcc_byp_ex6_dvc2_en => [:dvc2Ldh, :en]
  port :dvc2Ldh_en00 => [:dvc2Ldh, :en00]
  port :ex6_dvc2_cmp_q => [:dvc2Ldh, :cmp]
  port :spr_dbcr2_dvc2m => [:dvc2Ldh, :dvcm]
  port :spr_dbcr2_dvc2be => [:dvc2Ldh, :dvcbe]
  port [:dvc2Ldh, :dvc_cmpr] => :ex6_dvc2r_cmpr

  instance :ex2_rs1_latch, TriRlmregP
  port :vdd => [:ex2_rs1_latch, :vd]
  port :gnd => [:ex2_rs1_latch, :gd]
  port :clk => [:ex2_rs1_latch, :clk]
  port :rst => [:ex2_rs1_latch, :rst]
  port :dec_byp_ex1_stg_act => [:ex2_rs1_latch, :act]
  port :func_slp_sl_force => [:ex2_rs1_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex2_rs1_latch, :thold_b]
  port :d_mode_dc => [:ex2_rs1_latch, :d_mode]
  port :sg_0 => [:ex2_rs1_latch, :sg]
  port :delay_lclkr_dc => [:ex2_rs1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_rs1_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_rs1_latch, :mpw2_b]
  port :ex2_rs1_latch_scin => [:ex2_rs1_latch, :scin]
  port :ex2_rs1_d => [:ex2_rs1_latch, :din]
  port [:ex2_rs1_latch, :scout] => :ex2_rs1_latch_scout
  port [:ex2_rs1_latch, :dout] => :ex2_rs1_q

  instance :ex2_rs2_latch, TriRlmregP
  port :vdd => [:ex2_rs2_latch, :vd]
  port :gnd => [:ex2_rs2_latch, :gd]
  port :clk => [:ex2_rs2_latch, :clk]
  port :rst => [:ex2_rs2_latch, :rst]
  port :dec_byp_ex1_stg_act => [:ex2_rs2_latch, :act]
  port :func_slp_sl_force => [:ex2_rs2_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex2_rs2_latch, :thold_b]
  port :d_mode_dc => [:ex2_rs2_latch, :d_mode]
  port :sg_0 => [:ex2_rs2_latch, :sg]
  port :delay_lclkr_dc => [:ex2_rs2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_rs2_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_rs2_latch, :mpw2_b]
  port :ex2_rs2_latch_scin => [:ex2_rs2_latch, :scin]
  port :ex2_rs2_d => [:ex2_rs2_latch, :din]
  port [:ex2_rs2_latch, :scout] => :ex2_rs2_latch_scout
  port [:ex2_rs2_latch, :dout] => :ex2_rs2_q

  instance :ex2_s1_abort_latch, TriRlmlatchP
  port :vdd => [:ex2_s1_abort_latch, :vd]
  port :gnd => [:ex2_s1_abort_latch, :gd]
  port :clk => [:ex2_s1_abort_latch, :clk]
  port :rst => [:ex2_s1_abort_latch, :rst]
  port :tiup => [:ex2_s1_abort_latch, :act]
  port :func_sl_force => [:ex2_s1_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_s1_abort_latch, :thold_b]
  port :d_mode_dc => [:ex2_s1_abort_latch, :d_mode]
  port :sg_0 => [:ex2_s1_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex2_s1_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_s1_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_s1_abort_latch, :mpw2_b]
  port :ex2_s1_abort_latch_scin => [:ex2_s1_abort_latch, :scin]
  port :ex2_s1_abort_d => [:ex2_s1_abort_latch, :din]
  port [:ex2_s1_abort_latch, :scout] => :ex2_s1_abort_latch_scout
  port [:ex2_s1_abort_latch, :dout] => :ex2_s1_abort_q

  instance :ex2_s2_abort_latch, TriRlmlatchP
  port :vdd => [:ex2_s2_abort_latch, :vd]
  port :gnd => [:ex2_s2_abort_latch, :gd]
  port :clk => [:ex2_s2_abort_latch, :clk]
  port :rst => [:ex2_s2_abort_latch, :rst]
  port :tiup => [:ex2_s2_abort_latch, :act]
  port :func_sl_force => [:ex2_s2_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_s2_abort_latch, :thold_b]
  port :d_mode_dc => [:ex2_s2_abort_latch, :d_mode]
  port :sg_0 => [:ex2_s2_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex2_s2_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_s2_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_s2_abort_latch, :mpw2_b]
  port :ex2_s2_abort_latch_scin => [:ex2_s2_abort_latch, :scin]
  port :ex2_s2_abort_d => [:ex2_s2_abort_latch, :din]
  port [:ex2_s2_abort_latch, :scout] => :ex2_s2_abort_latch_scout
  port [:ex2_s2_abort_latch, :dout] => :ex2_s2_abort_q

  instance :ex1_s1_xu0_sel_latch, TriRlmregP25
  port :vdd => [:ex1_s1_xu0_sel_latch, :vd]
  port :gnd => [:ex1_s1_xu0_sel_latch, :gd]
  port :clk => [:ex1_s1_xu0_sel_latch, :clk]
  port :rst => [:ex1_s1_xu0_sel_latch, :rst]
  port :dec_byp_ex0_stg_act => [:ex1_s1_xu0_sel_latch, :act]
  port :func_sl_force => [:ex1_s1_xu0_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s1_xu0_sel_latch, :thold_b]
  port :d_mode_dc => [:ex1_s1_xu0_sel_latch, :d_mode]
  port :sg_0 => [:ex1_s1_xu0_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s1_xu0_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s1_xu0_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s1_xu0_sel_latch, :mpw2_b]
  port :ex1_s1_xu0_sel_latch_scin => [:ex1_s1_xu0_sel_latch, :scin]
  port :rv_lq_ex0_s1_xu0_sel => [:ex1_s1_xu0_sel_latch, :din]
  port [:ex1_s1_xu0_sel_latch, :scout] => :ex1_s1_xu0_sel_latch_scout
  port [:ex1_s1_xu0_sel_latch, :dout] => :ex1_s1_xu0_sel_q

  instance :ex1_s2_xu0_sel_latch, TriRlmregP25
  port :vdd => [:ex1_s2_xu0_sel_latch, :vd]
  port :gnd => [:ex1_s2_xu0_sel_latch, :gd]
  port :clk => [:ex1_s2_xu0_sel_latch, :clk]
  port :rst => [:ex1_s2_xu0_sel_latch, :rst]
  port :dec_byp_ex0_stg_act => [:ex1_s2_xu0_sel_latch, :act]
  port :func_sl_force => [:ex1_s2_xu0_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s2_xu0_sel_latch, :thold_b]
  port :d_mode_dc => [:ex1_s2_xu0_sel_latch, :d_mode]
  port :sg_0 => [:ex1_s2_xu0_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s2_xu0_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s2_xu0_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s2_xu0_sel_latch, :mpw2_b]
  port :ex1_s2_xu0_sel_latch_scin => [:ex1_s2_xu0_sel_latch, :scin]
  port :rv_lq_ex0_s2_xu0_sel => [:ex1_s2_xu0_sel_latch, :din]
  port [:ex1_s2_xu0_sel_latch, :scout] => :ex1_s2_xu0_sel_latch_scout
  port [:ex1_s2_xu0_sel_latch, :dout] => :ex1_s2_xu0_sel_q

  instance :ex1_s1_xu1_sel_latch, TriRlmregP3
  port :vdd => [:ex1_s1_xu1_sel_latch, :vd]
  port :gnd => [:ex1_s1_xu1_sel_latch, :gd]
  port :clk => [:ex1_s1_xu1_sel_latch, :clk]
  port :rst => [:ex1_s1_xu1_sel_latch, :rst]
  port :dec_byp_ex0_stg_act => [:ex1_s1_xu1_sel_latch, :act]
  port :func_sl_force => [:ex1_s1_xu1_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s1_xu1_sel_latch, :thold_b]
  port :d_mode_dc => [:ex1_s1_xu1_sel_latch, :d_mode]
  port :sg_0 => [:ex1_s1_xu1_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s1_xu1_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s1_xu1_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s1_xu1_sel_latch, :mpw2_b]
  port :ex1_s1_xu1_sel_latch_scin => [:ex1_s1_xu1_sel_latch, :scin]
  port :rv_lq_ex0_s1_xu1_sel => [:ex1_s1_xu1_sel_latch, :din]
  port [:ex1_s1_xu1_sel_latch, :scout] => :ex1_s1_xu1_sel_latch_scout
  port [:ex1_s1_xu1_sel_latch, :dout] => :ex1_s1_xu1_sel_q

  instance :ex1_s2_xu1_sel_latch, TriRlmregP3
  port :vdd => [:ex1_s2_xu1_sel_latch, :vd]
  port :gnd => [:ex1_s2_xu1_sel_latch, :gd]
  port :clk => [:ex1_s2_xu1_sel_latch, :clk]
  port :rst => [:ex1_s2_xu1_sel_latch, :rst]
  port :dec_byp_ex0_stg_act => [:ex1_s2_xu1_sel_latch, :act]
  port :func_sl_force => [:ex1_s2_xu1_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s2_xu1_sel_latch, :thold_b]
  port :d_mode_dc => [:ex1_s2_xu1_sel_latch, :d_mode]
  port :sg_0 => [:ex1_s2_xu1_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s2_xu1_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s2_xu1_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s2_xu1_sel_latch, :mpw2_b]
  port :ex1_s2_xu1_sel_latch_scin => [:ex1_s2_xu1_sel_latch, :scin]
  port :rv_lq_ex0_s2_xu1_sel => [:ex1_s2_xu1_sel_latch, :din]
  port [:ex1_s2_xu1_sel_latch, :scout] => :ex1_s2_xu1_sel_latch_scout
  port [:ex1_s2_xu1_sel_latch, :dout] => :ex1_s2_xu1_sel_q

  instance :ex1_s1_lq_sel_latch, TriRlmregP19
  port :vdd => [:ex1_s1_lq_sel_latch, :vd]
  port :gnd => [:ex1_s1_lq_sel_latch, :gd]
  port :clk => [:ex1_s1_lq_sel_latch, :clk]
  port :rst => [:ex1_s1_lq_sel_latch, :rst]
  port :dec_byp_ex0_stg_act => [:ex1_s1_lq_sel_latch, :act]
  port :func_sl_force => [:ex1_s1_lq_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s1_lq_sel_latch, :thold_b]
  port :d_mode_dc => [:ex1_s1_lq_sel_latch, :d_mode]
  port :sg_0 => [:ex1_s1_lq_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s1_lq_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s1_lq_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s1_lq_sel_latch, :mpw2_b]
  port :ex1_s1_lq_sel_latch_scin => [:ex1_s1_lq_sel_latch, :scin]
  port :rv_lq_ex0_s1_lq_sel => [:ex1_s1_lq_sel_latch, :din]
  port [:ex1_s1_lq_sel_latch, :scout] => :ex1_s1_lq_sel_latch_scout
  port [:ex1_s1_lq_sel_latch, :dout] => :ex1_s1_lq_sel_q

  instance :ex1_s2_lq_sel_latch, TriRlmregP19
  port :vdd => [:ex1_s2_lq_sel_latch, :vd]
  port :gnd => [:ex1_s2_lq_sel_latch, :gd]
  port :clk => [:ex1_s2_lq_sel_latch, :clk]
  port :rst => [:ex1_s2_lq_sel_latch, :rst]
  port :dec_byp_ex0_stg_act => [:ex1_s2_lq_sel_latch, :act]
  port :func_sl_force => [:ex1_s2_lq_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s2_lq_sel_latch, :thold_b]
  port :d_mode_dc => [:ex1_s2_lq_sel_latch, :d_mode]
  port :sg_0 => [:ex1_s2_lq_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s2_lq_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s2_lq_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s2_lq_sel_latch, :mpw2_b]
  port :ex1_s2_lq_sel_latch_scin => [:ex1_s2_lq_sel_latch, :scin]
  port :rv_lq_ex0_s2_lq_sel => [:ex1_s2_lq_sel_latch, :din]
  port [:ex1_s2_lq_sel_latch, :scout] => :ex1_s2_lq_sel_latch_scout
  port [:ex1_s2_lq_sel_latch, :dout] => :ex1_s2_lq_sel_q

  instance :ex1_s1_rel_sel_latch, TriRlmregP13
  port :vdd => [:ex1_s1_rel_sel_latch, :vd]
  port :gnd => [:ex1_s1_rel_sel_latch, :gd]
  port :clk => [:ex1_s1_rel_sel_latch, :clk]
  port :rst => [:ex1_s1_rel_sel_latch, :rst]
  port :dec_byp_ex0_stg_act => [:ex1_s1_rel_sel_latch, :act]
  port :func_sl_force => [:ex1_s1_rel_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s1_rel_sel_latch, :thold_b]
  port :d_mode_dc => [:ex1_s1_rel_sel_latch, :d_mode]
  port :sg_0 => [:ex1_s1_rel_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s1_rel_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s1_rel_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s1_rel_sel_latch, :mpw2_b]
  port :ex1_s1_rel_sel_latch_scin => [:ex1_s1_rel_sel_latch, :scin]
  port :rv_lq_ex0_s1_rel_sel => [:ex1_s1_rel_sel_latch, :din]
  port [:ex1_s1_rel_sel_latch, :scout] => :ex1_s1_rel_sel_latch_scout
  port [:ex1_s1_rel_sel_latch, :dout] => :ex1_s1_rel_sel_q

  instance :ex1_s2_rel_sel_latch, TriRlmregP13
  port :vdd => [:ex1_s2_rel_sel_latch, :vd]
  port :gnd => [:ex1_s2_rel_sel_latch, :gd]
  port :clk => [:ex1_s2_rel_sel_latch, :clk]
  port :rst => [:ex1_s2_rel_sel_latch, :rst]
  port :dec_byp_ex0_stg_act => [:ex1_s2_rel_sel_latch, :act]
  port :func_sl_force => [:ex1_s2_rel_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s2_rel_sel_latch, :thold_b]
  port :d_mode_dc => [:ex1_s2_rel_sel_latch, :d_mode]
  port :sg_0 => [:ex1_s2_rel_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s2_rel_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s2_rel_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s2_rel_sel_latch, :mpw2_b]
  port :ex1_s2_rel_sel_latch_scin => [:ex1_s2_rel_sel_latch, :scin]
  port :rv_lq_ex0_s2_rel_sel => [:ex1_s2_rel_sel_latch, :din]
  port [:ex1_s2_rel_sel_latch, :scout] => :ex1_s2_rel_sel_latch_scout
  port [:ex1_s2_rel_sel_latch, :dout] => :ex1_s2_rel_sel_q

  instance :ex5_xu0_rt_latch, TriRlmregP
  port :vdd => [:ex5_xu0_rt_latch, :vd]
  port :gnd => [:ex5_xu0_rt_latch, :gd]
  port :clk => [:ex5_xu0_rt_latch, :clk]
  port :rst => [:ex5_xu0_rt_latch, :rst]
  port :ex4_xu0_stg_act_q => [:ex5_xu0_rt_latch, :act]
  port :func_sl_force => [:ex5_xu0_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_xu0_rt_latch, :thold_b]
  port :d_mode_dc => [:ex5_xu0_rt_latch, :d_mode]
  port :sg_0 => [:ex5_xu0_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex5_xu0_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_xu0_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_xu0_rt_latch, :mpw2_b]
  port :ex5_xu0_rt_latch_scin => [:ex5_xu0_rt_latch, :scin]
  port :ex4_xu0_rt => [:ex5_xu0_rt_latch, :din]
  port [:ex5_xu0_rt_latch, :scout] => :ex5_xu0_rt_latch_scout
  port [:ex5_xu0_rt_latch, :dout] => :ex5_xu0_rt_q

  instance :ex6_xu0_rt_latch, TriRlmregP
  port :vdd => [:ex6_xu0_rt_latch, :vd]
  port :gnd => [:ex6_xu0_rt_latch, :gd]
  port :clk => [:ex6_xu0_rt_latch, :clk]
  port :rst => [:ex6_xu0_rt_latch, :rst]
  port :ex5_xu0_stg_act_q => [:ex6_xu0_rt_latch, :act]
  port :func_sl_force => [:ex6_xu0_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_xu0_rt_latch, :thold_b]
  port :d_mode_dc => [:ex6_xu0_rt_latch, :d_mode]
  port :sg_0 => [:ex6_xu0_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex6_xu0_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_xu0_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_xu0_rt_latch, :mpw2_b]
  port :ex6_xu0_rt_latch_scin => [:ex6_xu0_rt_latch, :scin]
  port :ex5_xu0_rt_q => [:ex6_xu0_rt_latch, :din]
  port [:ex6_xu0_rt_latch, :scout] => :ex6_xu0_rt_latch_scout
  port [:ex6_xu0_rt_latch, :dout] => :ex6_xu0_rt_q

  instance :ex7_xu0_rt_latch, TriRlmregP
  port :vdd => [:ex7_xu0_rt_latch, :vd]
  port :gnd => [:ex7_xu0_rt_latch, :gd]
  port :clk => [:ex7_xu0_rt_latch, :clk]
  port :rst => [:ex7_xu0_rt_latch, :rst]
  port :ex6_xu0_stg_act => [:ex7_xu0_rt_latch, :act]
  port :func_sl_force => [:ex7_xu0_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_xu0_rt_latch, :thold_b]
  port :d_mode_dc => [:ex7_xu0_rt_latch, :d_mode]
  port :sg_0 => [:ex7_xu0_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex7_xu0_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_xu0_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_xu0_rt_latch, :mpw2_b]
  port :ex7_xu0_rt_latch_scin => [:ex7_xu0_rt_latch, :scin]
  port :ex7_xu0_rt_d => [:ex7_xu0_rt_latch, :din]
  port [:ex7_xu0_rt_latch, :scout] => :ex7_xu0_rt_latch_scout
  port [:ex7_xu0_rt_latch, :dout] => :ex7_xu0_rt_q

  instance :ex8_xu0_rt_latch, TriRlmregP
  port :vdd => [:ex8_xu0_rt_latch, :vd]
  port :gnd => [:ex8_xu0_rt_latch, :gd]
  port :clk => [:ex8_xu0_rt_latch, :clk]
  port :rst => [:ex8_xu0_rt_latch, :rst]
  port :ex7_xu0_stg_act_q => [:ex8_xu0_rt_latch, :act]
  port :func_sl_force => [:ex8_xu0_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_xu0_rt_latch, :thold_b]
  port :d_mode_dc => [:ex8_xu0_rt_latch, :d_mode]
  port :sg_0 => [:ex8_xu0_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex8_xu0_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_xu0_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_xu0_rt_latch, :mpw2_b]
  port :ex8_xu0_rt_latch_scin => [:ex8_xu0_rt_latch, :scin]
  port :ex7_xu0_rt_q => [:ex8_xu0_rt_latch, :din]
  port [:ex8_xu0_rt_latch, :scout] => :ex8_xu0_rt_latch_scout
  port [:ex8_xu0_rt_latch, :dout] => :ex8_xu0_rt_q

  instance :ex4_xu0_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex4_xu0_req_abort_latch, :vd]
  port :gnd => [:ex4_xu0_req_abort_latch, :gd]
  port :clk => [:ex4_xu0_req_abort_latch, :clk]
  port :rst => [:ex4_xu0_req_abort_latch, :rst]
  port :tiup => [:ex4_xu0_req_abort_latch, :act]
  port :func_sl_force => [:ex4_xu0_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_xu0_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex4_xu0_req_abort_latch, :d_mode]
  port :sg_0 => [:ex4_xu0_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex4_xu0_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_xu0_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_xu0_req_abort_latch, :mpw2_b]
  port :ex4_xu0_req_abort_latch_scin => [:ex4_xu0_req_abort_latch, :scin]
  port :ex4_xu0_req_abort_d => [:ex4_xu0_req_abort_latch, :din]
  port [:ex4_xu0_req_abort_latch, :scout] => :ex4_xu0_req_abort_latch_scout
  port [:ex4_xu0_req_abort_latch, :dout] => :ex4_xu0_req_abort_q

  instance :ex5_xu0_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex5_xu0_req_abort_latch, :vd]
  port :gnd => [:ex5_xu0_req_abort_latch, :gd]
  port :clk => [:ex5_xu0_req_abort_latch, :clk]
  port :rst => [:ex5_xu0_req_abort_latch, :rst]
  port :tiup => [:ex5_xu0_req_abort_latch, :act]
  port :func_sl_force => [:ex5_xu0_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_xu0_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex5_xu0_req_abort_latch, :d_mode]
  port :sg_0 => [:ex5_xu0_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex5_xu0_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_xu0_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_xu0_req_abort_latch, :mpw2_b]
  port :ex5_xu0_req_abort_latch_scin => [:ex5_xu0_req_abort_latch, :scin]
  port :ex5_xu0_req_abort_d => [:ex5_xu0_req_abort_latch, :din]
  port [:ex5_xu0_req_abort_latch, :scout] => :ex5_xu0_req_abort_latch_scout
  port [:ex5_xu0_req_abort_latch, :dout] => :ex5_xu0_req_abort_q

  instance :ex6_xu0_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex6_xu0_req_abort_latch, :vd]
  port :gnd => [:ex6_xu0_req_abort_latch, :gd]
  port :clk => [:ex6_xu0_req_abort_latch, :clk]
  port :rst => [:ex6_xu0_req_abort_latch, :rst]
  port :tiup => [:ex6_xu0_req_abort_latch, :act]
  port :func_sl_force => [:ex6_xu0_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_xu0_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex6_xu0_req_abort_latch, :d_mode]
  port :sg_0 => [:ex6_xu0_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex6_xu0_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_xu0_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_xu0_req_abort_latch, :mpw2_b]
  port :ex6_xu0_req_abort_latch_scin => [:ex6_xu0_req_abort_latch, :scin]
  port :ex6_xu0_req_abort_d => [:ex6_xu0_req_abort_latch, :din]
  port [:ex6_xu0_req_abort_latch, :scout] => :ex6_xu0_req_abort_latch_scout
  port [:ex6_xu0_req_abort_latch, :dout] => :ex6_xu0_req_abort_q

  instance :ex7_xu0_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex7_xu0_req_abort_latch, :vd]
  port :gnd => [:ex7_xu0_req_abort_latch, :gd]
  port :clk => [:ex7_xu0_req_abort_latch, :clk]
  port :rst => [:ex7_xu0_req_abort_latch, :rst]
  port :tiup => [:ex7_xu0_req_abort_latch, :act]
  port :func_sl_force => [:ex7_xu0_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_xu0_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex7_xu0_req_abort_latch, :d_mode]
  port :sg_0 => [:ex7_xu0_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex7_xu0_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_xu0_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_xu0_req_abort_latch, :mpw2_b]
  port :ex7_xu0_req_abort_latch_scin => [:ex7_xu0_req_abort_latch, :scin]
  port :ex7_xu0_req_abort_d => [:ex7_xu0_req_abort_latch, :din]
  port [:ex7_xu0_req_abort_latch, :scout] => :ex7_xu0_req_abort_latch_scout
  port [:ex7_xu0_req_abort_latch, :dout] => :ex7_xu0_req_abort_q

  instance :ex8_xu0_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex8_xu0_req_abort_latch, :vd]
  port :gnd => [:ex8_xu0_req_abort_latch, :gd]
  port :clk => [:ex8_xu0_req_abort_latch, :clk]
  port :rst => [:ex8_xu0_req_abort_latch, :rst]
  port :tiup => [:ex8_xu0_req_abort_latch, :act]
  port :func_sl_force => [:ex8_xu0_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_xu0_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex8_xu0_req_abort_latch, :d_mode]
  port :sg_0 => [:ex8_xu0_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex8_xu0_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_xu0_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_xu0_req_abort_latch, :mpw2_b]
  port :ex8_xu0_req_abort_latch_scin => [:ex8_xu0_req_abort_latch, :scin]
  port :ex8_xu0_req_abort_d => [:ex8_xu0_req_abort_latch, :din]
  port [:ex8_xu0_req_abort_latch, :scout] => :ex8_xu0_req_abort_latch_scout
  port [:ex8_xu0_req_abort_latch, :dout] => :ex8_xu0_req_abort_q

  instance :ex9_xu0_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex9_xu0_req_abort_latch, :vd]
  port :gnd => [:ex9_xu0_req_abort_latch, :gd]
  port :clk => [:ex9_xu0_req_abort_latch, :clk]
  port :rst => [:ex9_xu0_req_abort_latch, :rst]
  port :tiup => [:ex9_xu0_req_abort_latch, :act]
  port :func_sl_force => [:ex9_xu0_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex9_xu0_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex9_xu0_req_abort_latch, :d_mode]
  port :sg_0 => [:ex9_xu0_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex9_xu0_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex9_xu0_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex9_xu0_req_abort_latch, :mpw2_b]
  port :ex9_xu0_req_abort_latch_scin => [:ex9_xu0_req_abort_latch, :scin]
  port :ex9_xu0_req_abort_d => [:ex9_xu0_req_abort_latch, :din]
  port [:ex9_xu0_req_abort_latch, :scout] => :ex9_xu0_req_abort_latch_scout
  port [:ex9_xu0_req_abort_latch, :dout] => :ex9_xu0_req_abort_q

  instance :ex10_xu0_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex10_xu0_req_abort_latch, :vd]
  port :gnd => [:ex10_xu0_req_abort_latch, :gd]
  port :clk => [:ex10_xu0_req_abort_latch, :clk]
  port :rst => [:ex10_xu0_req_abort_latch, :rst]
  port :tiup => [:ex10_xu0_req_abort_latch, :act]
  port :func_sl_force => [:ex10_xu0_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex10_xu0_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex10_xu0_req_abort_latch, :d_mode]
  port :sg_0 => [:ex10_xu0_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex10_xu0_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex10_xu0_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex10_xu0_req_abort_latch, :mpw2_b]
  port :ex10_xu0_req_abort_latch_scin => [:ex10_xu0_req_abort_latch, :scin]
  port :ex10_xu0_req_abort_d => [:ex10_xu0_req_abort_latch, :din]
  port [:ex10_xu0_req_abort_latch, :scout] => :ex10_xu0_req_abort_latch_scout
  port [:ex10_xu0_req_abort_latch, :dout] => :ex10_xu0_req_abort_q

  instance :ex11_xu0_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex11_xu0_req_abort_latch, :vd]
  port :gnd => [:ex11_xu0_req_abort_latch, :gd]
  port :clk => [:ex11_xu0_req_abort_latch, :clk]
  port :rst => [:ex11_xu0_req_abort_latch, :rst]
  port :tiup => [:ex11_xu0_req_abort_latch, :act]
  port :func_sl_force => [:ex11_xu0_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex11_xu0_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex11_xu0_req_abort_latch, :d_mode]
  port :sg_0 => [:ex11_xu0_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex11_xu0_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex11_xu0_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex11_xu0_req_abort_latch, :mpw2_b]
  port :ex11_xu0_req_abort_latch_scin => [:ex11_xu0_req_abort_latch, :scin]
  port :ex11_xu0_req_abort_d => [:ex11_xu0_req_abort_latch, :din]
  port [:ex11_xu0_req_abort_latch, :scout] => :ex11_xu0_req_abort_latch_scout
  port [:ex11_xu0_req_abort_latch, :dout] => :ex11_xu0_req_abort_q

  instance :ex12_xu0_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex12_xu0_req_abort_latch, :vd]
  port :gnd => [:ex12_xu0_req_abort_latch, :gd]
  port :clk => [:ex12_xu0_req_abort_latch, :clk]
  port :rst => [:ex12_xu0_req_abort_latch, :rst]
  port :tiup => [:ex12_xu0_req_abort_latch, :act]
  port :func_sl_force => [:ex12_xu0_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex12_xu0_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex12_xu0_req_abort_latch, :d_mode]
  port :sg_0 => [:ex12_xu0_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex12_xu0_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex12_xu0_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex12_xu0_req_abort_latch, :mpw2_b]
  port :ex12_xu0_req_abort_latch_scin => [:ex12_xu0_req_abort_latch, :scin]
  port :ex12_xu0_req_abort_d => [:ex12_xu0_req_abort_latch, :din]
  port [:ex12_xu0_req_abort_latch, :scout] => :ex12_xu0_req_abort_latch_scout
  port [:ex12_xu0_req_abort_latch, :dout] => :ex12_xu0_req_abort_q

  instance :ex13_xu0_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex13_xu0_req_abort_latch, :vd]
  port :gnd => [:ex13_xu0_req_abort_latch, :gd]
  port :clk => [:ex13_xu0_req_abort_latch, :clk]
  port :rst => [:ex13_xu0_req_abort_latch, :rst]
  port :tiup => [:ex13_xu0_req_abort_latch, :act]
  port :func_sl_force => [:ex13_xu0_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex13_xu0_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex13_xu0_req_abort_latch, :d_mode]
  port :sg_0 => [:ex13_xu0_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex13_xu0_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex13_xu0_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex13_xu0_req_abort_latch, :mpw2_b]
  port :ex13_xu0_req_abort_latch_scin => [:ex13_xu0_req_abort_latch, :scin]
  port :ex13_xu0_req_abort_d => [:ex13_xu0_req_abort_latch, :din]
  port [:ex13_xu0_req_abort_latch, :scout] => :ex13_xu0_req_abort_latch_scout
  port [:ex13_xu0_req_abort_latch, :dout] => :ex13_xu0_req_abort_q

  instance :ex4_xu1_rt_latch, TriRlmregP
  port :vdd => [:ex4_xu1_rt_latch, :vd]
  port :gnd => [:ex4_xu1_rt_latch, :gd]
  port :clk => [:ex4_xu1_rt_latch, :clk]
  port :rst => [:ex4_xu1_rt_latch, :rst]
  port :ex3_xu1_stg_act => [:ex4_xu1_rt_latch, :act]
  port :func_sl_force => [:ex4_xu1_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_xu1_rt_latch, :thold_b]
  port :d_mode_dc => [:ex4_xu1_rt_latch, :d_mode]
  port :sg_0 => [:ex4_xu1_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex4_xu1_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_xu1_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_xu1_rt_latch, :mpw2_b]
  port :ex4_xu1_rt_latch_scin => [:ex4_xu1_rt_latch, :scin]
  port :xu1_lq_ex3_rt => [:ex4_xu1_rt_latch, :din]
  port [:ex4_xu1_rt_latch, :scout] => :ex4_xu1_rt_latch_scout
  port [:ex4_xu1_rt_latch, :dout] => :ex4_xu1_rt_q

  instance :ex5_xu1_rt_latch, TriRlmregP
  port :vdd => [:ex5_xu1_rt_latch, :vd]
  port :gnd => [:ex5_xu1_rt_latch, :gd]
  port :clk => [:ex5_xu1_rt_latch, :clk]
  port :rst => [:ex5_xu1_rt_latch, :rst]
  port :ex4_xu1_stg_act_q => [:ex5_xu1_rt_latch, :act]
  port :func_sl_force => [:ex5_xu1_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_xu1_rt_latch, :thold_b]
  port :d_mode_dc => [:ex5_xu1_rt_latch, :d_mode]
  port :sg_0 => [:ex5_xu1_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex5_xu1_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_xu1_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_xu1_rt_latch, :mpw2_b]
  port :ex5_xu1_rt_latch_scin => [:ex5_xu1_rt_latch, :scin]
  port :ex4_xu1_rt_q => [:ex5_xu1_rt_latch, :din]
  port [:ex5_xu1_rt_latch, :scout] => :ex5_xu1_rt_latch_scout
  port [:ex5_xu1_rt_latch, :dout] => :ex5_xu1_rt_q

  instance :ex4_xu1_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex4_xu1_req_abort_latch, :vd]
  port :gnd => [:ex4_xu1_req_abort_latch, :gd]
  port :clk => [:ex4_xu1_req_abort_latch, :clk]
  port :rst => [:ex4_xu1_req_abort_latch, :rst]
  port :tiup => [:ex4_xu1_req_abort_latch, :act]
  port :func_sl_force => [:ex4_xu1_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_xu1_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex4_xu1_req_abort_latch, :d_mode]
  port :sg_0 => [:ex4_xu1_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex4_xu1_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_xu1_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_xu1_req_abort_latch, :mpw2_b]
  port :ex4_xu1_req_abort_latch_scin => [:ex4_xu1_req_abort_latch, :scin]
  port :ex4_xu1_req_abort_d => [:ex4_xu1_req_abort_latch, :din]
  port [:ex4_xu1_req_abort_latch, :scout] => :ex4_xu1_req_abort_latch_scout
  port [:ex4_xu1_req_abort_latch, :dout] => :ex4_xu1_req_abort_q

  instance :ex5_xu1_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex5_xu1_req_abort_latch, :vd]
  port :gnd => [:ex5_xu1_req_abort_latch, :gd]
  port :clk => [:ex5_xu1_req_abort_latch, :clk]
  port :rst => [:ex5_xu1_req_abort_latch, :rst]
  port :tiup => [:ex5_xu1_req_abort_latch, :act]
  port :func_sl_force => [:ex5_xu1_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_xu1_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex5_xu1_req_abort_latch, :d_mode]
  port :sg_0 => [:ex5_xu1_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex5_xu1_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_xu1_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_xu1_req_abort_latch, :mpw2_b]
  port :ex5_xu1_req_abort_latch_scin => [:ex5_xu1_req_abort_latch, :scin]
  port :ex5_xu1_req_abort_d => [:ex5_xu1_req_abort_latch, :din]
  port [:ex5_xu1_req_abort_latch, :scout] => :ex5_xu1_req_abort_latch_scout
  port [:ex5_xu1_req_abort_latch, :dout] => :ex5_xu1_req_abort_q

  instance :ex6_xu1_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex6_xu1_req_abort_latch, :vd]
  port :gnd => [:ex6_xu1_req_abort_latch, :gd]
  port :clk => [:ex6_xu1_req_abort_latch, :clk]
  port :rst => [:ex6_xu1_req_abort_latch, :rst]
  port :tiup => [:ex6_xu1_req_abort_latch, :act]
  port :func_sl_force => [:ex6_xu1_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_xu1_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex6_xu1_req_abort_latch, :d_mode]
  port :sg_0 => [:ex6_xu1_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex6_xu1_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_xu1_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_xu1_req_abort_latch, :mpw2_b]
  port :ex6_xu1_req_abort_latch_scin => [:ex6_xu1_req_abort_latch, :scin]
  port :ex6_xu1_req_abort_d => [:ex6_xu1_req_abort_latch, :din]
  port [:ex6_xu1_req_abort_latch, :scout] => :ex6_xu1_req_abort_latch_scout
  port [:ex6_xu1_req_abort_latch, :dout] => :ex6_xu1_req_abort_q

  instance :ex7_xu1_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex7_xu1_req_abort_latch, :vd]
  port :gnd => [:ex7_xu1_req_abort_latch, :gd]
  port :clk => [:ex7_xu1_req_abort_latch, :clk]
  port :rst => [:ex7_xu1_req_abort_latch, :rst]
  port :tiup => [:ex7_xu1_req_abort_latch, :act]
  port :func_sl_force => [:ex7_xu1_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_xu1_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex7_xu1_req_abort_latch, :d_mode]
  port :sg_0 => [:ex7_xu1_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex7_xu1_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_xu1_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_xu1_req_abort_latch, :mpw2_b]
  port :ex7_xu1_req_abort_latch_scin => [:ex7_xu1_req_abort_latch, :scin]
  port :ex7_xu1_req_abort_d => [:ex7_xu1_req_abort_latch, :din]
  port [:ex7_xu1_req_abort_latch, :scout] => :ex7_xu1_req_abort_latch_scout
  port [:ex7_xu1_req_abort_latch, :dout] => :ex7_xu1_req_abort_q

  instance :ex8_xu1_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex8_xu1_req_abort_latch, :vd]
  port :gnd => [:ex8_xu1_req_abort_latch, :gd]
  port :clk => [:ex8_xu1_req_abort_latch, :clk]
  port :rst => [:ex8_xu1_req_abort_latch, :rst]
  port :tiup => [:ex8_xu1_req_abort_latch, :act]
  port :func_sl_force => [:ex8_xu1_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_xu1_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex8_xu1_req_abort_latch, :d_mode]
  port :sg_0 => [:ex8_xu1_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex8_xu1_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_xu1_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_xu1_req_abort_latch, :mpw2_b]
  port :ex8_xu1_req_abort_latch_scin => [:ex8_xu1_req_abort_latch, :scin]
  port :ex8_xu1_req_abort_d => [:ex8_xu1_req_abort_latch, :din]
  port [:ex8_xu1_req_abort_latch, :scout] => :ex8_xu1_req_abort_latch_scout
  port [:ex8_xu1_req_abort_latch, :dout] => :ex8_xu1_req_abort_q

  instance :rel3_rel_rt_latch, TriRlmregP
  port :vdd => [:rel3_rel_rt_latch, :vd]
  port :gnd => [:rel3_rel_rt_latch, :gd]
  port :clk => [:rel3_rel_rt_latch, :clk]
  port :rst => [:rel3_rel_rt_latch, :rst]
  port :dcc_byp_rel2_stg_act => [:rel3_rel_rt_latch, :act]
  port :func_sl_force => [:rel3_rel_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:rel3_rel_rt_latch, :thold_b]
  port :d_mode_dc => [:rel3_rel_rt_latch, :d_mode]
  port :sg_0 => [:rel3_rel_rt_latch, :sg]
  port :delay_lclkr_dc => [:rel3_rel_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rel3_rel_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:rel3_rel_rt_latch, :mpw2_b]
  port :rel3_rel_rt_latch_scin => [:rel3_rel_rt_latch, :scin]
  port :rel3_rel_rt_d => [:rel3_rel_rt_latch, :din]
  port [:rel3_rel_rt_latch, :scout] => :rel3_rel_rt_latch_scout
  port [:rel3_rel_rt_latch, :dout] => :rel3_rel_rt_q

  instance :rel4_rel_rt_latch, TriRlmregP
  port :vdd => [:rel4_rel_rt_latch, :vd]
  port :gnd => [:rel4_rel_rt_latch, :gd]
  port :clk => [:rel4_rel_rt_latch, :clk]
  port :rst => [:rel4_rel_rt_latch, :rst]
  port :dcc_byp_rel3_stg_act => [:rel4_rel_rt_latch, :act]
  port :func_sl_force => [:rel4_rel_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:rel4_rel_rt_latch, :thold_b]
  port :d_mode_dc => [:rel4_rel_rt_latch, :d_mode]
  port :sg_0 => [:rel4_rel_rt_latch, :sg]
  port :delay_lclkr_dc => [:rel4_rel_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rel4_rel_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:rel4_rel_rt_latch, :mpw2_b]
  port :rel4_rel_rt_latch_scin => [:rel4_rel_rt_latch, :scin]
  port :rel4_rel_rt_d => [:rel4_rel_rt_latch, :din]
  port [:rel4_rel_rt_latch, :scout] => :rel4_rel_rt_latch_scout
  port [:rel4_rel_rt_latch, :dout] => :rel4_rel_rt_q

  instance :ex6_fx_ld_data_latch, TriRlmregP
  port :vdd => [:ex6_fx_ld_data_latch, :vd]
  port :gnd => [:ex6_fx_ld_data_latch, :gd]
  port :clk => [:ex6_fx_ld_data_latch, :clk]
  port :rst => [:ex6_fx_ld_data_latch, :rst]
  port :dec_byp_ex5_stg_act => [:ex6_fx_ld_data_latch, :act]
  port :func_sl_force => [:ex6_fx_ld_data_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_fx_ld_data_latch, :thold_b]
  port :d_mode_dc => [:ex6_fx_ld_data_latch, :d_mode]
  port :sg_0 => [:ex6_fx_ld_data_latch, :sg]
  port :delay_lclkr_dc => [:ex6_fx_ld_data_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_fx_ld_data_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_fx_ld_data_latch, :mpw2_b]
  port :ex6_fx_ld_data_latch_scin => [:ex6_fx_ld_data_latch, :scin]
  port :ex6_fx_ld_data_d => [:ex6_fx_ld_data_latch, :din]
  port [:ex6_fx_ld_data_latch, :scout] => :ex6_fx_ld_data_latch_scout
  port [:ex6_fx_ld_data_latch, :dout] => :ex6_fx_ld_data_q

  instance :ex7_fx_ld_data_latch, TriRlmregP
  port :vdd => [:ex7_fx_ld_data_latch, :vd]
  port :gnd => [:ex7_fx_ld_data_latch, :gd]
  port :clk => [:ex7_fx_ld_data_latch, :clk]
  port :rst => [:ex7_fx_ld_data_latch, :rst]
  port :dec_byp_ex6_stg_act => [:ex7_fx_ld_data_latch, :act]
  port :func_sl_force => [:ex7_fx_ld_data_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_fx_ld_data_latch, :thold_b]
  port :d_mode_dc => [:ex7_fx_ld_data_latch, :d_mode]
  port :sg_0 => [:ex7_fx_ld_data_latch, :sg]
  port :delay_lclkr_dc => [:ex7_fx_ld_data_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_fx_ld_data_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_fx_ld_data_latch, :mpw2_b]
  port :ex7_fx_ld_data_latch_scin => [:ex7_fx_ld_data_latch, :scin]
  port :ex7_fx_ld_data_d => [:ex7_fx_ld_data_latch, :din]
  port [:ex7_fx_ld_data_latch, :scout] => :ex7_fx_ld_data_latch_scout
  port [:ex7_fx_ld_data_latch, :dout] => :ex7_fx_ld_data_q

  instance :ex8_fx_ld_data_latch, TriRlmregP
  port :vdd => [:ex8_fx_ld_data_latch, :vd]
  port :gnd => [:ex8_fx_ld_data_latch, :gd]
  port :clk => [:ex8_fx_ld_data_latch, :clk]
  port :rst => [:ex8_fx_ld_data_latch, :rst]
  port :dec_byp_ex7_stg_act => [:ex8_fx_ld_data_latch, :act]
  port :func_sl_force => [:ex8_fx_ld_data_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_fx_ld_data_latch, :thold_b]
  port :d_mode_dc => [:ex8_fx_ld_data_latch, :d_mode]
  port :sg_0 => [:ex8_fx_ld_data_latch, :sg]
  port :delay_lclkr_dc => [:ex8_fx_ld_data_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_fx_ld_data_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_fx_ld_data_latch, :mpw2_b]
  port :ex8_fx_ld_data_latch_scin => [:ex8_fx_ld_data_latch, :scin]
  port :ex8_fx_ld_data_d => [:ex8_fx_ld_data_latch, :din]
  port [:ex8_fx_ld_data_latch, :scout] => :ex8_fx_ld_data_latch_scout
  port [:ex8_fx_ld_data_latch, :dout] => :ex8_fx_ld_data_q

  instance :ex3_req_aborted_latch, TriRlmlatchP
  port :vdd => [:ex3_req_aborted_latch, :vd]
  port :gnd => [:ex3_req_aborted_latch, :gd]
  port :clk => [:ex3_req_aborted_latch, :clk]
  port :rst => [:ex3_req_aborted_latch, :rst]
  port :tiup => [:ex3_req_aborted_latch, :act]
  port :func_sl_force => [:ex3_req_aborted_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_req_aborted_latch, :thold_b]
  port :d_mode_dc => [:ex3_req_aborted_latch, :d_mode]
  port :sg_0 => [:ex3_req_aborted_latch, :sg]
  port :delay_lclkr_dc => [:ex3_req_aborted_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_req_aborted_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_req_aborted_latch, :mpw2_b]
  port :ex3_req_aborted_latch_scin => [:ex3_req_aborted_latch, :scin]
  port :ex3_req_aborted_d => [:ex3_req_aborted_latch, :din]
  port [:ex3_req_aborted_latch, :scout] => :ex3_req_aborted_latch_scout
  port [:ex3_req_aborted_latch, :dout] => :ex3_req_aborted_q

  instance :ex4_req_aborted_latch, TriRlmlatchP
  port :vdd => [:ex4_req_aborted_latch, :vd]
  port :gnd => [:ex4_req_aborted_latch, :gd]
  port :clk => [:ex4_req_aborted_latch, :clk]
  port :rst => [:ex4_req_aborted_latch, :rst]
  port :tiup => [:ex4_req_aborted_latch, :act]
  port :func_sl_force => [:ex4_req_aborted_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_req_aborted_latch, :thold_b]
  port :d_mode_dc => [:ex4_req_aborted_latch, :d_mode]
  port :sg_0 => [:ex4_req_aborted_latch, :sg]
  port :delay_lclkr_dc => [:ex4_req_aborted_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_req_aborted_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_req_aborted_latch, :mpw2_b]
  port :ex4_req_aborted_latch_scin => [:ex4_req_aborted_latch, :scin]
  port :ex4_req_aborted_d => [:ex4_req_aborted_latch, :din]
  port [:ex4_req_aborted_latch, :scout] => :ex4_req_aborted_latch_scout
  port [:ex4_req_aborted_latch, :dout] => :ex4_req_aborted_q

  instance :ex5_req_aborted_latch, TriRlmlatchP
  port :vdd => [:ex5_req_aborted_latch, :vd]
  port :gnd => [:ex5_req_aborted_latch, :gd]
  port :clk => [:ex5_req_aborted_latch, :clk]
  port :rst => [:ex5_req_aborted_latch, :rst]
  port :tiup => [:ex5_req_aborted_latch, :act]
  port :func_sl_force => [:ex5_req_aborted_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_req_aborted_latch, :thold_b]
  port :d_mode_dc => [:ex5_req_aborted_latch, :d_mode]
  port :sg_0 => [:ex5_req_aborted_latch, :sg]
  port :delay_lclkr_dc => [:ex5_req_aborted_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_req_aborted_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_req_aborted_latch, :mpw2_b]
  port :ex5_req_aborted_latch_scin => [:ex5_req_aborted_latch, :scin]
  port :ex5_req_aborted_d => [:ex5_req_aborted_latch, :din]
  port [:ex5_req_aborted_latch, :scout] => :ex5_req_aborted_latch_scout
  port [:ex5_req_aborted_latch, :dout] => :ex5_req_aborted_q

  instance :ex6_lq_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex6_lq_req_abort_latch, :vd]
  port :gnd => [:ex6_lq_req_abort_latch, :gd]
  port :clk => [:ex6_lq_req_abort_latch, :clk]
  port :rst => [:ex6_lq_req_abort_latch, :rst]
  port :tiup => [:ex6_lq_req_abort_latch, :act]
  port :func_sl_force => [:ex6_lq_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_lq_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex6_lq_req_abort_latch, :d_mode]
  port :sg_0 => [:ex6_lq_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex6_lq_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_lq_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_lq_req_abort_latch, :mpw2_b]
  port :ex6_lq_req_abort_latch_scin => [:ex6_lq_req_abort_latch, :scin]
  port :ex6_lq_req_abort_d => [:ex6_lq_req_abort_latch, :din]
  port [:ex6_lq_req_abort_latch, :scout] => :ex6_lq_req_abort_latch_scout
  port [:ex6_lq_req_abort_latch, :dout] => :ex6_lq_req_abort_q

  instance :ex7_lq_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex7_lq_req_abort_latch, :vd]
  port :gnd => [:ex7_lq_req_abort_latch, :gd]
  port :clk => [:ex7_lq_req_abort_latch, :clk]
  port :rst => [:ex7_lq_req_abort_latch, :rst]
  port :tiup => [:ex7_lq_req_abort_latch, :act]
  port :func_sl_force => [:ex7_lq_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_lq_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex7_lq_req_abort_latch, :d_mode]
  port :sg_0 => [:ex7_lq_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex7_lq_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_lq_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_lq_req_abort_latch, :mpw2_b]
  port :ex7_lq_req_abort_latch_scin => [:ex7_lq_req_abort_latch, :scin]
  port :ex7_lq_req_abort_d => [:ex7_lq_req_abort_latch, :din]
  port [:ex7_lq_req_abort_latch, :scout] => :ex7_lq_req_abort_latch_scout
  port [:ex7_lq_req_abort_latch, :dout] => :ex7_lq_req_abort_q

  instance :ex8_lq_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex8_lq_req_abort_latch, :vd]
  port :gnd => [:ex8_lq_req_abort_latch, :gd]
  port :clk => [:ex8_lq_req_abort_latch, :clk]
  port :rst => [:ex8_lq_req_abort_latch, :rst]
  port :tiup => [:ex8_lq_req_abort_latch, :act]
  port :func_sl_force => [:ex8_lq_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_lq_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex8_lq_req_abort_latch, :d_mode]
  port :sg_0 => [:ex8_lq_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex8_lq_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_lq_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_lq_req_abort_latch, :mpw2_b]
  port :ex8_lq_req_abort_latch_scin => [:ex8_lq_req_abort_latch, :scin]
  port :ex8_lq_req_abort_d => [:ex8_lq_req_abort_latch, :din]
  port [:ex8_lq_req_abort_latch, :scout] => :ex8_lq_req_abort_latch_scout
  port [:ex8_lq_req_abort_latch, :dout] => :ex8_lq_req_abort_q

  instance :ex9_lq_req_abort_latch, TriRlmlatchP
  port :vdd => [:ex9_lq_req_abort_latch, :vd]
  port :gnd => [:ex9_lq_req_abort_latch, :gd]
  port :clk => [:ex9_lq_req_abort_latch, :clk]
  port :rst => [:ex9_lq_req_abort_latch, :rst]
  port :tiup => [:ex9_lq_req_abort_latch, :act]
  port :func_sl_force => [:ex9_lq_req_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:ex9_lq_req_abort_latch, :thold_b]
  port :d_mode_dc => [:ex9_lq_req_abort_latch, :d_mode]
  port :sg_0 => [:ex9_lq_req_abort_latch, :sg]
  port :delay_lclkr_dc => [:ex9_lq_req_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex9_lq_req_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex9_lq_req_abort_latch, :mpw2_b]
  port :ex9_lq_req_abort_latch_scin => [:ex9_lq_req_abort_latch, :scin]
  port :ex9_lq_req_abort_d => [:ex9_lq_req_abort_latch, :din]
  port [:ex9_lq_req_abort_latch, :scout] => :ex9_lq_req_abort_latch_scout
  port [:ex9_lq_req_abort_latch, :dout] => :ex9_lq_req_abort_q

  instance :ex6_gpr_wd0_latch, TriRlmregP171
  port :vdd => [:ex6_gpr_wd0_latch, :vd]
  port :gnd => [:ex6_gpr_wd0_latch, :gd]
  port :clk => [:ex6_gpr_wd0_latch, :clk]
  port :rst => [:ex6_gpr_wd0_latch, :rst]
  port :dec_byp_ex5_stg_act => [:ex6_gpr_wd0_latch, :act]
  port :func_sl_force => [:ex6_gpr_wd0_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_gpr_wd0_latch, :thold_b]
  port :d_mode_dc => [:ex6_gpr_wd0_latch, :d_mode]
  port :sg_0 => [:ex6_gpr_wd0_latch, :sg]
  port :delay_lclkr_dc => [:ex6_gpr_wd0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_gpr_wd0_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_gpr_wd0_latch, :mpw2_b]
  port :ex6_gpr_wd0_latch_scin => [:ex6_gpr_wd0_latch, :scin]
  port :ex6_gpr_wd0_d => [:ex6_gpr_wd0_latch, :din]
  port [:ex6_gpr_wd0_latch, :scout] => :ex6_gpr_wd0_latch_scout
  port [:ex6_gpr_wd0_latch, :dout] => :ex6_gpr_wd0_q

  instance :ex5_move_data_sel_latch, TriRlmlatchP
  port :vdd => [:ex5_move_data_sel_latch, :vd]
  port :gnd => [:ex5_move_data_sel_latch, :gd]
  port :clk => [:ex5_move_data_sel_latch, :clk]
  port :rst => [:ex5_move_data_sel_latch, :rst]
  port :tiup => [:ex5_move_data_sel_latch, :act]
  port :func_sl_force => [:ex5_move_data_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_move_data_sel_latch, :thold_b]
  port :d_mode_dc => [:ex5_move_data_sel_latch, :d_mode]
  port :sg_0 => [:ex5_move_data_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex5_move_data_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_move_data_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_move_data_sel_latch, :mpw2_b]
  port :ex5_move_data_sel_latch_scin => [:ex5_move_data_sel_latch, :scin]
  port :ex5_move_data_sel_d => [:ex5_move_data_sel_latch, :din]
  port [:ex5_move_data_sel_latch, :scout] => :ex5_move_data_sel_latch_scout
  port [:ex5_move_data_sel_latch, :dout] => :ex5_move_data_sel_q

  instance :ex5_mv_rel_data_latch, TriRlmregP
  port :vdd => [:ex5_mv_rel_data_latch, :vd]
  port :gnd => [:ex5_mv_rel_data_latch, :gd]
  port :clk => [:ex5_mv_rel_data_latch, :clk]
  port :rst => [:ex5_mv_rel_data_latch, :rst]
  port :ex4_move_data_sel => [:ex5_mv_rel_data_latch, :act]
  port :func_sl_force => [:ex5_mv_rel_data_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_mv_rel_data_latch, :thold_b]
  port :d_mode_dc => [:ex5_mv_rel_data_latch, :d_mode]
  port :sg_0 => [:ex5_mv_rel_data_latch, :sg]
  port :delay_lclkr_dc => [:ex5_mv_rel_data_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_mv_rel_data_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_mv_rel_data_latch, :mpw2_b]
  port :ex5_mv_rel_data_latch_scin => [:ex5_mv_rel_data_latch, :scin]
  port :ex5_mv_rel_data_d => [:ex5_mv_rel_data_latch, :din]
  port [:ex5_mv_rel_data_latch, :scout] => :ex5_mv_rel_data_latch_scout
  port [:ex5_mv_rel_data_latch, :dout] => :ex5_mv_rel_data_q

  instance :ex6_dvc1_cmp_latch, TriRlmregP16
  port :vdd => [:ex6_dvc1_cmp_latch, :vd]
  port :gnd => [:ex6_dvc1_cmp_latch, :gd]
  port :clk => [:ex6_dvc1_cmp_latch, :clk]
  port :rst => [:ex6_dvc1_cmp_latch, :rst]
  port :dec_byp_ex5_stg_act => [:ex6_dvc1_cmp_latch, :act]
  port :func_sl_force => [:ex6_dvc1_cmp_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_dvc1_cmp_latch, :thold_b]
  port :d_mode_dc => [:ex6_dvc1_cmp_latch, :d_mode]
  port :sg_0 => [:ex6_dvc1_cmp_latch, :sg]
  port :delay_lclkr_dc => [:ex6_dvc1_cmp_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_dvc1_cmp_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_dvc1_cmp_latch, :mpw2_b]
  port :ex6_dvc1_cmp_latch_scin => [:ex6_dvc1_cmp_latch, :scin]
  port :ex6_dvc1_cmp_d => [:ex6_dvc1_cmp_latch, :din]
  port [:ex6_dvc1_cmp_latch, :scout] => :ex6_dvc1_cmp_latch_scout
  port [:ex6_dvc1_cmp_latch, :dout] => :ex6_dvc1_cmp_q

  instance :ex6_dvc2_cmp_latch, TriRlmregP16
  port :vdd => [:ex6_dvc2_cmp_latch, :vd]
  port :gnd => [:ex6_dvc2_cmp_latch, :gd]
  port :clk => [:ex6_dvc2_cmp_latch, :clk]
  port :rst => [:ex6_dvc2_cmp_latch, :rst]
  port :dec_byp_ex5_stg_act => [:ex6_dvc2_cmp_latch, :act]
  port :func_sl_force => [:ex6_dvc2_cmp_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_dvc2_cmp_latch, :thold_b]
  port :d_mode_dc => [:ex6_dvc2_cmp_latch, :d_mode]
  port :sg_0 => [:ex6_dvc2_cmp_latch, :sg]
  port :delay_lclkr_dc => [:ex6_dvc2_cmp_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_dvc2_cmp_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_dvc2_cmp_latch, :mpw2_b]
  port :ex6_dvc2_cmp_latch_scin => [:ex6_dvc2_cmp_latch, :scin]
  port :ex6_dvc2_cmp_d => [:ex6_dvc2_cmp_latch, :din]
  port [:ex6_dvc2_cmp_latch, :scout] => :ex6_dvc2_cmp_latch_scout
  port [:ex6_dvc2_cmp_latch, :dout] => :ex6_dvc2_cmp_q

  instance :lq_pc_ram_data_latch, TriRlmregP
  port :vdd => [:lq_pc_ram_data_latch, :vd]
  port :gnd => [:lq_pc_ram_data_latch, :gd]
  port :clk => [:lq_pc_ram_data_latch, :clk]
  port :rst => [:lq_pc_ram_data_latch, :rst]
  port :dcc_byp_ram_act => [:lq_pc_ram_data_latch, :act]
  port :func_sl_force => [:lq_pc_ram_data_latch, :force_t]
  port :func_sl_thold_0_b => [:lq_pc_ram_data_latch, :thold_b]
  port :d_mode_dc => [:lq_pc_ram_data_latch, :d_mode]
  port :sg_0 => [:lq_pc_ram_data_latch, :sg]
  port :delay_lclkr_dc => [:lq_pc_ram_data_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_pc_ram_data_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_pc_ram_data_latch, :mpw2_b]
  port :lq_pc_ram_data_latch_scin => [:lq_pc_ram_data_latch, :scin]
  port :lq_pc_ram_data_d => [:lq_pc_ram_data_latch, :din]
  port [:lq_pc_ram_data_latch, :scout] => :lq_pc_ram_data_latch_scout
  port [:lq_pc_ram_data_latch, :dout] => :lq_pc_ram_data_q

  instance :ex4_xu0_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex4_xu0_stg_act_latch, :vd]
  port :gnd => [:ex4_xu0_stg_act_latch, :gd]
  port :clk => [:ex4_xu0_stg_act_latch, :clk]
  port :rst => [:ex4_xu0_stg_act_latch, :rst]
  port :tiup => [:ex4_xu0_stg_act_latch, :act]
  port :func_sl_force => [:ex4_xu0_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_xu0_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex4_xu0_stg_act_latch, :d_mode]
  port :sg_0 => [:ex4_xu0_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex4_xu0_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_xu0_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_xu0_stg_act_latch, :mpw2_b]
  port :ex4_xu0_stg_act_latch_scin => [:ex4_xu0_stg_act_latch, :scin]
  port :ex4_xu0_stg_act_d => [:ex4_xu0_stg_act_latch, :din]
  port [:ex4_xu0_stg_act_latch, :scout] => :ex4_xu0_stg_act_latch_scout
  port [:ex4_xu0_stg_act_latch, :dout] => :ex4_xu0_stg_act_q

  instance :ex5_xu0_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex5_xu0_stg_act_latch, :vd]
  port :gnd => [:ex5_xu0_stg_act_latch, :gd]
  port :clk => [:ex5_xu0_stg_act_latch, :clk]
  port :rst => [:ex5_xu0_stg_act_latch, :rst]
  port :tiup => [:ex5_xu0_stg_act_latch, :act]
  port :func_sl_force => [:ex5_xu0_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_xu0_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex5_xu0_stg_act_latch, :d_mode]
  port :sg_0 => [:ex5_xu0_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex5_xu0_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_xu0_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_xu0_stg_act_latch, :mpw2_b]
  port :ex5_xu0_stg_act_latch_scin => [:ex5_xu0_stg_act_latch, :scin]
  port :ex5_xu0_stg_act_d => [:ex5_xu0_stg_act_latch, :din]
  port [:ex5_xu0_stg_act_latch, :scout] => :ex5_xu0_stg_act_latch_scout
  port [:ex5_xu0_stg_act_latch, :dout] => :ex5_xu0_stg_act_q

  instance :ex6_xu0_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex6_xu0_stg_act_latch, :vd]
  port :gnd => [:ex6_xu0_stg_act_latch, :gd]
  port :clk => [:ex6_xu0_stg_act_latch, :clk]
  port :rst => [:ex6_xu0_stg_act_latch, :rst]
  port :tiup => [:ex6_xu0_stg_act_latch, :act]
  port :func_sl_force => [:ex6_xu0_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_xu0_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex6_xu0_stg_act_latch, :d_mode]
  port :sg_0 => [:ex6_xu0_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex6_xu0_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_xu0_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_xu0_stg_act_latch, :mpw2_b]
  port :ex6_xu0_stg_act_latch_scin => [:ex6_xu0_stg_act_latch, :scin]
  port :ex6_xu0_stg_act_d => [:ex6_xu0_stg_act_latch, :din]
  port [:ex6_xu0_stg_act_latch, :scout] => :ex6_xu0_stg_act_latch_scout
  port [:ex6_xu0_stg_act_latch, :dout] => :ex6_xu0_stg_act_q

  instance :ex7_xu0_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex7_xu0_stg_act_latch, :vd]
  port :gnd => [:ex7_xu0_stg_act_latch, :gd]
  port :clk => [:ex7_xu0_stg_act_latch, :clk]
  port :rst => [:ex7_xu0_stg_act_latch, :rst]
  port :tiup => [:ex7_xu0_stg_act_latch, :act]
  port :func_sl_force => [:ex7_xu0_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_xu0_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex7_xu0_stg_act_latch, :d_mode]
  port :sg_0 => [:ex7_xu0_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex7_xu0_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_xu0_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_xu0_stg_act_latch, :mpw2_b]
  port :ex7_xu0_stg_act_latch_scin => [:ex7_xu0_stg_act_latch, :scin]
  port :ex7_xu0_stg_act_d => [:ex7_xu0_stg_act_latch, :din]
  port [:ex7_xu0_stg_act_latch, :scout] => :ex7_xu0_stg_act_latch_scout
  port [:ex7_xu0_stg_act_latch, :dout] => :ex7_xu0_stg_act_q

  instance :ex4_xu1_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex4_xu1_stg_act_latch, :vd]
  port :gnd => [:ex4_xu1_stg_act_latch, :gd]
  port :clk => [:ex4_xu1_stg_act_latch, :clk]
  port :rst => [:ex4_xu1_stg_act_latch, :rst]
  port :tiup => [:ex4_xu1_stg_act_latch, :act]
  port :func_sl_force => [:ex4_xu1_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_xu1_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex4_xu1_stg_act_latch, :d_mode]
  port :sg_0 => [:ex4_xu1_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex4_xu1_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_xu1_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_xu1_stg_act_latch, :mpw2_b]
  port :ex4_xu1_stg_act_latch_scin => [:ex4_xu1_stg_act_latch, :scin]
  port :ex4_xu1_stg_act_d => [:ex4_xu1_stg_act_latch, :din]
  port [:ex4_xu1_stg_act_latch, :scout] => :ex4_xu1_stg_act_latch_scout
  port [:ex4_xu1_stg_act_latch, :dout] => :ex4_xu1_stg_act_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    ex3_xu0_rt <= xu0_lq_ex3_rt
    ex4_xu0_rt <= xu0_lq_ex4_rt
    ex5_xu0_rt <= ex5_xu0_rt_q
    ex6_xu0_rt <= ex6_xu0_rt_q
    ex7_xu0_rt_d <= xu0_lq_ex6_rt
    ex7_xu0_rt <= ex7_xu0_rt_q
    ex8_xu0_rt <= ex8_xu0_rt_q
    ex3_xu0_req_abort <= xu0_lq_ex3_abort
    ex4_xu0_req_abort_d <= ex3_xu0_req_abort
    ex5_xu0_req_abort_d <= ex4_xu0_req_abort_q
    ex6_xu0_req_abort_d <= ex5_xu0_req_abort_q
    ex7_xu0_req_abort_d <= ex6_xu0_req_abort_q
    ex8_xu0_req_abort_d <= ex7_xu0_req_abort_q
    ex9_xu0_req_abort_d <= ex8_xu0_req_abort_q
    ex10_xu0_req_abort_d <= ex9_xu0_req_abort_q
    ex11_xu0_req_abort_d <= ex10_xu0_req_abort_q
    ex12_xu0_req_abort_d <= ex11_xu0_req_abort_q
    ex13_xu0_req_abort_d <= ex12_xu0_req_abort_q
    ex3_xu1_rt <= xu1_lq_ex3_rt
    ex4_xu1_rt <= ex4_xu1_rt_q
    ex5_xu1_rt <= ex5_xu1_rt_q
    ex3_xu1_req_abort <= xu1_lq_ex3_abort
    ex4_xu1_req_abort_d <= ex3_xu1_req_abort
    ex5_xu1_req_abort_d <= ex4_xu1_req_abort_q
    ex6_xu1_req_abort_d <= ex5_xu1_req_abort_q
    ex7_xu1_req_abort_d <= ex6_xu1_req_abort_q
    ex8_xu1_req_abort_d <= ex7_xu1_req_abort_q
    rel2_rel_rt <= lsq_ctl_rel2_data[63..0]
    rel3_rel_rt_d <= rel2_rel_rt
    rel4_rel_rt_d <= rel3_rel_rt_q
    ex3_xu0_stg_act <= xu0_lq_ex3_act
    ex4_xu0_stg_act_d <= ex3_xu0_stg_act
    ex5_xu0_stg_act_d <= ex4_xu0_stg_act_q
    ex6_xu0_stg_act_d <= ex5_xu0_stg_act_q
    ex6_xu0_stg_act <= (xu0_lq_ex6_act | ex6_xu0_stg_act_q)
    ex7_xu0_stg_act_d <= ex6_xu0_stg_act
    ex3_xu1_stg_act <= xu1_lq_ex3_act
    ex4_xu1_stg_act_d <= ex3_xu1_stg_act
    ex5_mv_rel_data_d <= ((dat_ctl_stq6_axu_data & dcc_byp_stq6_moveOp_val.replicate(64)) | (dcc_byp_ex4_move_data & dcc_byp_ex4_moveOp_val.replicate(64)))
    unused <= (tidn | reduce_or(lsq_ctl_rel2_data[127..64]))
    ex4_move_data_sel <= (dcc_byp_ex4_moveOp_val | dcc_byp_stq6_moveOp_val)
    ex5_move_data_sel_d <= ex4_move_data_sel
    ex5_load_move_data <= ((ex5_mv_rel_data_q & ex5_move_data_sel_q.replicate(64)) | (dat_ctl_ex5_load_data & (~ex5_move_data_sel_q).replicate(64)))
    ex5_load_data <= ((lsq_ctl_ex5_fwd_data & lsq_ctl_ex5_fwd_val.replicate(64)) | (ex5_load_move_data & (~lsq_ctl_ex5_fwd_val).replicate(64)))
    lq_xu_ex5_rt <= ex5_load_data
    ex5_fx_ld_data <= ex5_load_data
    ex6_fx_ld_data_d <= ex5_fx_ld_data
    ex7_fx_ld_data_d <= ex6_fx_ld_data_q
    ex8_fx_ld_data_d <= ex7_fx_ld_data_q
    ex5_lq_req_abort <= (dcc_byp_ex5_lq_req_abort | ex5_req_aborted_q)
    ex6_lq_req_abort_d <= ex5_lq_req_abort
    ex7_lq_req_abort_d <= ex6_lq_req_abort_q
    ex8_lq_req_abort_d <= ex7_lq_req_abort_q
    ex9_lq_req_abort_d <= ex8_lq_req_abort_q
    ex2_req_aborted <= (ex2_s1_abort_q | ex2_s2_abort_q)
    ex3_req_aborted_d <= ex2_req_aborted
    ex4_req_aborted_d <= ex3_req_aborted_q
    ex5_req_aborted_d <= ex4_req_aborted_q
    ex6_gpr_wd0_d <= cat(ex5_fx_ld_data, ex5_fx_ld_data_par)
    ex1_s1_load_byp_val <= reduce_or(ex1_s1_lq_sel_q[4..1])
    _ex1_s1_load_data_1 = ((ex5_fx_ld_data & ex1_s1_lq_sel_q[4].replicate(64)) | (ex6_fx_ld_data_q & ex1_s1_lq_sel_q[3].replicate(64)))
    ex1_s1_load_data <= ((_ex1_s1_load_data_1 | (ex7_fx_ld_data_q & ex1_s1_lq_sel_q[2].replicate(64))) | (ex8_fx_ld_data_q & ex1_s1_lq_sel_q[1].replicate(64)))
    ex1_s1_load_abort_byp_val <= reduce_or(ex1_s1_lq_sel_q)
    _ex1_s1_load_abort_2 = (((ex5_lq_req_abort & ex1_s1_lq_sel_q[4]) | (ex6_lq_req_abort_q & ex1_s1_lq_sel_q[3])) | (ex7_lq_req_abort_q & ex1_s1_lq_sel_q[2]))
    ex1_s1_load_abort <= ((_ex1_s1_load_abort_2 | (ex8_lq_req_abort_q & ex1_s1_lq_sel_q[1])) | (ex9_lq_req_abort_q & ex1_s1_lq_sel_q[0]))
    ex1_s2_load_byp_val <= reduce_or(ex1_s2_lq_sel_q[4..1])
    _ex1_s2_load_data_3 = ((ex5_fx_ld_data & ex1_s2_lq_sel_q[4].replicate(64)) | (ex6_fx_ld_data_q & ex1_s2_lq_sel_q[3].replicate(64)))
    ex1_s2_load_data <= ((_ex1_s2_load_data_3 | (ex7_fx_ld_data_q & ex1_s2_lq_sel_q[2].replicate(64))) | (ex8_fx_ld_data_q & ex1_s2_lq_sel_q[1].replicate(64)))
    ex1_s2_load_abort_byp_val <= reduce_or(ex1_s2_lq_sel_q)
    _ex1_s2_load_abort_4 = (((ex5_lq_req_abort & ex1_s2_lq_sel_q[4]) | (ex6_lq_req_abort_q & ex1_s2_lq_sel_q[3])) | (ex7_lq_req_abort_q & ex1_s2_lq_sel_q[2]))
    ex1_s2_load_abort <= ((_ex1_s2_load_abort_4 | (ex8_lq_req_abort_q & ex1_s2_lq_sel_q[1])) | (ex9_lq_req_abort_q & ex1_s2_lq_sel_q[0]))
    ex1_s1_reload_byp_val <= reduce_or(ex1_s1_rel_sel_q)
    ex1_s1_reload_data <= ((rel3_rel_rt_q & ex1_s1_rel_sel_q[1].replicate(64)) | (rel4_rel_rt_q & ex1_s1_rel_sel_q[0].replicate(64)))
    ex1_s2_reload_byp_val <= reduce_or(ex1_s2_rel_sel_q)
    ex1_s2_reload_data <= ((rel3_rel_rt_q & ex1_s2_rel_sel_q[1].replicate(64)) | (rel4_rel_rt_q & ex1_s2_rel_sel_q[0].replicate(64)))
    ex1_s1_xu0_byp_val <= reduce_or(ex1_s1_xu0_sel_q[10..5])
    _ex1_s1_xu0_data_5 = ((ex3_xu0_rt & ex1_s1_xu0_sel_q[10].replicate(64)) | (ex4_xu0_rt & ex1_s1_xu0_sel_q[9].replicate(64)))
    _ex1_s1_xu0_data_6 = ((_ex1_s1_xu0_data_5 | (ex5_xu0_rt & ex1_s1_xu0_sel_q[8].replicate(64))) | (ex6_xu0_rt & ex1_s1_xu0_sel_q[7].replicate(64)))
    ex1_s1_xu0_data <= ((_ex1_s1_xu0_data_6 | (ex7_xu0_rt & ex1_s1_xu0_sel_q[6].replicate(64))) | (ex8_xu0_rt & ex1_s1_xu0_sel_q[5].replicate(64)))
    ex1_s1_xu0_abort_byp_val <= reduce_or(ex1_s1_xu0_sel_q)
    _ex1_s1_xu0_abort_7 = (((ex3_xu0_req_abort & ex1_s1_xu0_sel_q[10]) | (ex4_xu0_req_abort_q & ex1_s1_xu0_sel_q[9])) | (ex5_xu0_req_abort_q & ex1_s1_xu0_sel_q[8]))
    _ex1_s1_xu0_abort_8 = ((_ex1_s1_xu0_abort_7 | (ex6_xu0_req_abort_q & ex1_s1_xu0_sel_q[7])) | (ex7_xu0_req_abort_q & ex1_s1_xu0_sel_q[6]))
    _ex1_s1_xu0_abort_9 = ((_ex1_s1_xu0_abort_8 | (ex8_xu0_req_abort_q & ex1_s1_xu0_sel_q[5])) | (ex9_xu0_req_abort_q & ex1_s1_xu0_sel_q[4]))
    _ex1_s1_xu0_abort_10 = ((_ex1_s1_xu0_abort_9 | (ex10_xu0_req_abort_q & ex1_s1_xu0_sel_q[3])) | (ex11_xu0_req_abort_q & ex1_s1_xu0_sel_q[2]))
    ex1_s1_xu0_abort <= ((_ex1_s1_xu0_abort_10 | (ex12_xu0_req_abort_q & ex1_s1_xu0_sel_q[1])) | (ex13_xu0_req_abort_q & ex1_s1_xu0_sel_q[0]))
    ex1_s2_xu0_byp_val <= reduce_or(ex1_s2_xu0_sel_q[10..5])
    _ex1_s2_xu0_data_11 = ((ex3_xu0_rt & ex1_s2_xu0_sel_q[10].replicate(64)) | (ex4_xu0_rt & ex1_s2_xu0_sel_q[9].replicate(64)))
    _ex1_s2_xu0_data_12 = ((_ex1_s2_xu0_data_11 | (ex5_xu0_rt & ex1_s2_xu0_sel_q[8].replicate(64))) | (ex6_xu0_rt & ex1_s2_xu0_sel_q[7].replicate(64)))
    ex1_s2_xu0_data <= ((_ex1_s2_xu0_data_12 | (ex7_xu0_rt & ex1_s2_xu0_sel_q[6].replicate(64))) | (ex8_xu0_rt & ex1_s2_xu0_sel_q[5].replicate(64)))
    ex1_s2_xu0_abort_byp_val <= reduce_or(ex1_s2_xu0_sel_q)
    _ex1_s2_xu0_abort_13 = (((ex3_xu0_req_abort & ex1_s2_xu0_sel_q[10]) | (ex4_xu0_req_abort_q & ex1_s2_xu0_sel_q[9])) | (ex5_xu0_req_abort_q & ex1_s2_xu0_sel_q[8]))
    _ex1_s2_xu0_abort_14 = ((_ex1_s2_xu0_abort_13 | (ex6_xu0_req_abort_q & ex1_s2_xu0_sel_q[7])) | (ex7_xu0_req_abort_q & ex1_s2_xu0_sel_q[6]))
    _ex1_s2_xu0_abort_15 = ((_ex1_s2_xu0_abort_14 | (ex8_xu0_req_abort_q & ex1_s2_xu0_sel_q[5])) | (ex9_xu0_req_abort_q & ex1_s2_xu0_sel_q[4]))
    _ex1_s2_xu0_abort_16 = ((_ex1_s2_xu0_abort_15 | (ex10_xu0_req_abort_q & ex1_s2_xu0_sel_q[3])) | (ex11_xu0_req_abort_q & ex1_s2_xu0_sel_q[2]))
    ex1_s2_xu0_abort <= ((_ex1_s2_xu0_abort_16 | (ex12_xu0_req_abort_q & ex1_s2_xu0_sel_q[1])) | (ex13_xu0_req_abort_q & ex1_s2_xu0_sel_q[0]))
    ex1_s1_xu1_byp_val <= reduce_or(ex1_s1_xu1_sel_q[5..3])
    _ex1_s1_xu1_data_17 = ((ex3_xu1_rt & ex1_s1_xu1_sel_q[5].replicate(64)) | (ex4_xu1_rt & ex1_s1_xu1_sel_q[4].replicate(64)))
    ex1_s1_xu1_data <= (_ex1_s1_xu1_data_17 | (ex5_xu1_rt & ex1_s1_xu1_sel_q[3].replicate(64)))
    ex1_s1_xu1_abort_byp_val <= reduce_or(ex1_s1_xu1_sel_q)
    _ex1_s1_xu1_abort_18 = (((ex3_xu1_req_abort & ex1_s1_xu1_sel_q[5]) | (ex4_xu1_req_abort_q & ex1_s1_xu1_sel_q[4])) | (ex5_xu1_req_abort_q & ex1_s1_xu1_sel_q[3]))
    _ex1_s1_xu1_abort_19 = ((_ex1_s1_xu1_abort_18 | (ex6_xu1_req_abort_q & ex1_s1_xu1_sel_q[2])) | (ex7_xu1_req_abort_q & ex1_s1_xu1_sel_q[1]))
    ex1_s1_xu1_abort <= (_ex1_s1_xu1_abort_19 | (ex8_xu1_req_abort_q & ex1_s1_xu1_sel_q[0]))
    ex1_s2_xu1_byp_val <= reduce_or(ex1_s2_xu1_sel_q[5..3])
    _ex1_s2_xu1_data_20 = ((ex3_xu1_rt & ex1_s2_xu1_sel_q[5].replicate(64)) | (ex4_xu1_rt & ex1_s2_xu1_sel_q[4].replicate(64)))
    ex1_s2_xu1_data <= (_ex1_s2_xu1_data_20 | (ex5_xu1_rt & ex1_s2_xu1_sel_q[3].replicate(64)))
    ex1_s2_xu1_abort_byp_val <= reduce_or(ex1_s2_xu1_sel_q)
    _ex1_s2_xu1_abort_21 = (((ex3_xu1_req_abort & ex1_s2_xu1_sel_q[5]) | (ex4_xu1_req_abort_q & ex1_s2_xu1_sel_q[4])) | (ex5_xu1_req_abort_q & ex1_s2_xu1_sel_q[3]))
    _ex1_s2_xu1_abort_22 = ((_ex1_s2_xu1_abort_21 | (ex6_xu1_req_abort_q & ex1_s2_xu1_sel_q[2])) | (ex7_xu1_req_abort_q & ex1_s2_xu1_sel_q[1]))
    ex1_s2_xu1_abort <= (_ex1_s2_xu1_abort_22 | (ex8_xu1_req_abort_q & ex1_s2_xu1_sel_q[0]))
    _ex2_rs1_d_23 = ((rv_lq_gpr_ex1_r0d & ex1_rs1_byp_sel_4_4.replicate(64)) | (ex1_s1_xu0_data & ex1_rs1_byp_sel_3_3.replicate(64)))
    _ex2_rs1_d_24 = ((_ex2_rs1_d_23 | (ex1_s1_xu1_data & ex1_rs1_byp_sel_2_2.replicate(64))) | (ex1_s1_load_data & ex1_rs1_byp_sel_1_1.replicate(64)))
    ex2_rs1_d <= (_ex2_rs1_d_24 | (ex1_s1_reload_data & ex1_rs1_byp_sel_0_0.replicate(64)))
    _ex1_s1_abort_25 = ((ex1_s1_xu0_abort & ex1_rs1_abort_byp_sel_2_2) | (ex1_s1_xu1_abort & ex1_rs1_abort_byp_sel_1_1))
    ex1_s1_abort <= ((_ex1_s1_abort_25 | (ex1_s1_load_abort & ex1_rs1_abort_byp_sel_0_0)) & dec_byp_ex1_s1_vld)
    ex2_s1_abort_d <= ex1_s1_abort
    _ex2_rs2_d_26 = ((rv_lq_gpr_ex1_r1d & ex1_rs2_byp_sel_4_4.replicate(64)) | (ex1_s2_xu0_data & ex1_rs2_byp_sel_3_3.replicate(64)))
    _ex2_rs2_d_27 = ((_ex2_rs2_d_26 | (ex1_s2_xu1_data & ex1_rs2_byp_sel_2_2.replicate(64))) | (ex1_s2_load_data & ex1_rs2_byp_sel_1_1.replicate(64)))
    ex2_rs2_d <= ((_ex2_rs2_d_27 | (ex1_s2_reload_data & ex1_rs2_byp_sel_0_0.replicate(64))) | (dec_byp_ex1_imm & dec_byp_ex1_use_imm.replicate(64)))
    _ex1_s2_abort_28 = ((ex1_s2_xu0_abort & ex1_rs2_abort_byp_sel_2_2) | (ex1_s2_xu1_abort & ex1_rs2_abort_byp_sel_1_1))
    ex1_s2_abort <= ((_ex1_s2_abort_28 | (ex1_s2_load_abort & ex1_rs2_abort_byp_sel_0_0)) & dec_byp_ex1_s2_vld)
    ex2_s2_abort_d <= ex1_s2_abort
    spr_dbcr2_dvc1m_tid <= spr_byp_spr_dbcr2_dvc1m
    spr_dbcr2_dvc1be_tid <= spr_byp_spr_dbcr2_dvc1be
    spr_dbcr2_dvc2m_tid <= spr_byp_spr_dbcr2_dvc2m
    spr_dbcr2_dvc2be_tid <= spr_byp_spr_dbcr2_dvc2be
    spr_dbcr2_dvc1m <= ((spr_dbcr2_dvc1m_tid & dcc_byp_ex6_thrd_id.replicate(2)) | lit(0, width: 2))
    spr_dbcr2_dvc2m <= ((spr_dbcr2_dvc2m_tid & dcc_byp_ex6_thrd_id.replicate(2)) | lit(0, width: 2))
    spr_dbcr2_dvc1be <= ((spr_dbcr2_dvc1be_tid & dcc_byp_ex6_thrd_id.replicate(8)) | lit(0, width: 8))
    spr_dbcr2_dvc2be <= ((spr_dbcr2_dvc2be_tid & dcc_byp_ex6_thrd_id.replicate(8)) | lit(0, width: 8))
    ex6_dacrw <= cat(ex6_dvc1r_cmpr, ex6_dvc2r_cmpr, dcc_byp_ex6_dacr_cmpr[1..0])
    lq_pc_ram_data_d <= mux(dcc_byp_ram_sel, lsq_ctl_rel2_data[63..0], ex6_gpr_wd0_q[71..8])
    lq_pc_ram_data <= lq_pc_ram_data_q
    rel2_rv_rel_data <= cat(lsq_ctl_rel2_data[63..0], rel2_data_par)
    rel2_xu_rel_data <= cat(lsq_ctl_rel2_data[63..0], rel2_data_par)
    byp_dir_ex2_rs1 <= ex2_rs1_q
    byp_dir_ex2_rs2 <= ex2_rs2_q
    byp_ex2_req_aborted <= ex2_req_aborted
    lq_rv_gpr_ex6_wd <= ex6_gpr_wd0_q
    lq_rv_gpr_rel_wd <= rel2_rv_rel_data
    lq_xu_gpr_rel_wd <= rel2_xu_rel_data
    ctl_lsq_ex4_xu1_data <= ex4_xu1_rt_q
    ctl_lsq_ex6_ldh_dacrw <= ex6_dacrw
    lq_rv_ex2_s1_abort <= ex2_s1_abort_q
    lq_rv_ex2_s2_abort <= ex2_s2_abort_q
    byp_dec_ex1_s1_abort <= ex1_s1_abort
    byp_dec_ex1_s2_abort <= ex1_s2_abort
    _siv_29 = cat(
      ex2_rs1_latch_scout[62..0], ex2_rs2_latch_scout, ex2_s1_abort_latch_scout,
      ex2_s2_abort_latch_scout, ex1_s1_xu0_sel_latch_scout, ex1_s2_xu0_sel_latch_scout,
      ex1_s1_xu1_sel_latch_scout, ex1_s2_xu1_sel_latch_scout, ex1_s1_lq_sel_latch_scout,
      ex1_s2_lq_sel_latch_scout, ex1_s1_rel_sel_latch_scout, ex1_s2_rel_sel_latch_scout,
      ex5_xu0_rt_latch_scout, ex6_xu0_rt_latch_scout, ex7_xu0_rt_latch_scout, ex8_xu0_rt_latch_scout,
      ex4_xu0_req_abort_latch_scout, ex5_xu0_req_abort_latch_scout, ex6_xu0_req_abort_latch_scout,
      ex7_xu0_req_abort_latch_scout, ex8_xu0_req_abort_latch_scout, ex9_xu0_req_abort_latch_scout,
      ex10_xu0_req_abort_latch_scout, ex11_xu0_req_abort_latch_scout, ex12_xu0_req_abort_latch_scout,
      ex13_xu0_req_abort_latch_scout, ex4_xu1_rt_latch_scout, ex5_xu1_rt_latch_scout,
      ex4_xu1_req_abort_latch_scout, ex5_xu1_req_abort_latch_scout, ex6_xu1_req_abort_latch_scout,
      ex7_xu1_req_abort_latch_scout, ex8_xu1_req_abort_latch_scout, rel3_rel_rt_latch_scout,
      rel4_rel_rt_latch_scout, ex6_fx_ld_data_latch_scout, ex7_fx_ld_data_latch_scout,
      ex8_fx_ld_data_latch_scout, ex3_req_aborted_latch_scout, ex4_req_aborted_latch_scout,
      ex5_req_aborted_latch_scout, ex6_lq_req_abort_latch_scout, ex7_lq_req_abort_latch_scout,
      ex8_lq_req_abort_latch_scout, ex9_lq_req_abort_latch_scout, ex6_gpr_wd0_latch_scout,
      ex5_move_data_sel_latch_scout, ex5_mv_rel_data_latch_scout, ex6_dvc1_cmp_latch_scout,
      ex6_dvc2_cmp_latch_scout, lq_pc_ram_data_latch_scout, ex4_xu0_stg_act_latch_scout,
      ex5_xu0_stg_act_latch_scout, ex6_xu0_stg_act_latch_scout, ex7_xu0_stg_act_latch_scout,
      ex4_xu1_stg_act_latch_scout
    )
    siv <= cat(_siv_29, scan_in)
    scan_out <= ex2_rs1_latch_scout[63]
    dvc1Ldh_en00 <= dcc_byp_ex6_dacr_cmpr[3]
    dvc2Ldh_en00 <= dcc_byp_ex6_dacr_cmpr[2]
    ex2_rs1_latch_scin <= cat(ex2_rs1_latch_scout[62..0], ex2_rs2_latch_scout[63])
    ex2_rs2_latch_scin <= cat(ex2_rs2_latch_scout[62..0], ex2_s1_abort_latch_scout)
    ex2_s1_abort_latch_scin <= ex2_s2_abort_latch_scout
    ex2_s2_abort_latch_scin <= ex1_s1_xu0_sel_latch_scout[10]
    ex1_s1_xu0_sel_latch_scin <= cat(ex1_s1_xu0_sel_latch_scout[9..0], ex1_s2_xu0_sel_latch_scout[10])
    ex1_s2_xu0_sel_latch_scin <= cat(ex1_s2_xu0_sel_latch_scout[9..0], ex1_s1_xu1_sel_latch_scout[5])
    ex1_s1_xu1_sel_latch_scin <= cat(ex1_s1_xu1_sel_latch_scout[4..0], ex1_s2_xu1_sel_latch_scout[5])
    ex1_s2_xu1_sel_latch_scin <= cat(ex1_s2_xu1_sel_latch_scout[4..0], ex1_s1_lq_sel_latch_scout[4])
    ex1_s1_lq_sel_latch_scin <= cat(ex1_s1_lq_sel_latch_scout[3..0], ex1_s2_lq_sel_latch_scout[4])
    ex1_s2_lq_sel_latch_scin <= cat(ex1_s2_lq_sel_latch_scout[3..0], ex1_s1_rel_sel_latch_scout[1])
    ex1_s1_rel_sel_latch_scin <= cat(ex1_s1_rel_sel_latch_scout[0], ex1_s2_rel_sel_latch_scout[1])
    ex1_s2_rel_sel_latch_scin <= cat(ex1_s2_rel_sel_latch_scout[0], ex5_xu0_rt_latch_scout[63])
    ex5_xu0_rt_latch_scin <= cat(ex5_xu0_rt_latch_scout[62..0], ex6_xu0_rt_latch_scout[63])
    ex6_xu0_rt_latch_scin <= cat(ex6_xu0_rt_latch_scout[62..0], ex7_xu0_rt_latch_scout[63])
    ex7_xu0_rt_latch_scin <= cat(ex7_xu0_rt_latch_scout[62..0], ex8_xu0_rt_latch_scout[63])
    ex8_xu0_rt_latch_scin <= cat(ex8_xu0_rt_latch_scout[62..0], ex4_xu0_req_abort_latch_scout)
    ex4_xu0_req_abort_latch_scin <= ex5_xu0_req_abort_latch_scout
    ex5_xu0_req_abort_latch_scin <= ex6_xu0_req_abort_latch_scout
    ex6_xu0_req_abort_latch_scin <= ex7_xu0_req_abort_latch_scout
    ex7_xu0_req_abort_latch_scin <= ex8_xu0_req_abort_latch_scout
    ex8_xu0_req_abort_latch_scin <= ex9_xu0_req_abort_latch_scout
    ex9_xu0_req_abort_latch_scin <= ex10_xu0_req_abort_latch_scout
    ex10_xu0_req_abort_latch_scin <= ex11_xu0_req_abort_latch_scout
    ex11_xu0_req_abort_latch_scin <= ex12_xu0_req_abort_latch_scout
    ex12_xu0_req_abort_latch_scin <= ex13_xu0_req_abort_latch_scout
    ex13_xu0_req_abort_latch_scin <= ex4_xu1_rt_latch_scout[63]
    ex4_xu1_rt_latch_scin <= cat(ex4_xu1_rt_latch_scout[62..0], ex5_xu1_rt_latch_scout[63])
    ex5_xu1_rt_latch_scin <= cat(ex5_xu1_rt_latch_scout[62..0], ex4_xu1_req_abort_latch_scout)
    ex4_xu1_req_abort_latch_scin <= ex5_xu1_req_abort_latch_scout
    ex5_xu1_req_abort_latch_scin <= ex6_xu1_req_abort_latch_scout
    ex6_xu1_req_abort_latch_scin <= ex7_xu1_req_abort_latch_scout
    ex7_xu1_req_abort_latch_scin <= ex8_xu1_req_abort_latch_scout
    ex8_xu1_req_abort_latch_scin <= rel3_rel_rt_latch_scout[63]
    rel3_rel_rt_latch_scin <= cat(rel3_rel_rt_latch_scout[62..0], rel4_rel_rt_latch_scout[63])
    rel4_rel_rt_latch_scin <= cat(rel4_rel_rt_latch_scout[62..0], ex6_fx_ld_data_latch_scout[63])
    ex6_fx_ld_data_latch_scin <= cat(ex6_fx_ld_data_latch_scout[62..0], ex7_fx_ld_data_latch_scout[63])
    ex7_fx_ld_data_latch_scin <= cat(ex7_fx_ld_data_latch_scout[62..0], ex8_fx_ld_data_latch_scout[63])
    ex8_fx_ld_data_latch_scin <= cat(ex8_fx_ld_data_latch_scout[62..0], ex3_req_aborted_latch_scout)
    ex3_req_aborted_latch_scin <= ex4_req_aborted_latch_scout
    ex4_req_aborted_latch_scin <= ex5_req_aborted_latch_scout
    ex5_req_aborted_latch_scin <= ex6_lq_req_abort_latch_scout
    ex6_lq_req_abort_latch_scin <= ex7_lq_req_abort_latch_scout
    ex7_lq_req_abort_latch_scin <= ex8_lq_req_abort_latch_scout
    ex8_lq_req_abort_latch_scin <= ex9_lq_req_abort_latch_scout
    ex9_lq_req_abort_latch_scin <= ex6_gpr_wd0_latch_scout[71]
    ex6_gpr_wd0_latch_scin <= cat(ex6_gpr_wd0_latch_scout[70..0], ex5_move_data_sel_latch_scout)
    ex5_move_data_sel_latch_scin <= ex5_mv_rel_data_latch_scout[63]
    ex5_mv_rel_data_latch_scin <= cat(ex5_mv_rel_data_latch_scout[62..0], ex6_dvc1_cmp_latch_scout[7])
    ex6_dvc1_cmp_latch_scin <= cat(ex6_dvc1_cmp_latch_scout[6..0], ex6_dvc2_cmp_latch_scout[7])
    ex6_dvc2_cmp_latch_scin <= cat(ex6_dvc2_cmp_latch_scout[6..0], lq_pc_ram_data_latch_scout[63])
    lq_pc_ram_data_latch_scin <= cat(lq_pc_ram_data_latch_scout[62..0], ex4_xu0_stg_act_latch_scout)
    ex4_xu0_stg_act_latch_scin <= ex5_xu0_stg_act_latch_scout
    ex5_xu0_stg_act_latch_scin <= ex6_xu0_stg_act_latch_scout
    ex6_xu0_stg_act_latch_scin <= ex7_xu0_stg_act_latch_scout
    ex7_xu0_stg_act_latch_scin <= ex4_xu1_stg_act_latch_scout
    ex4_xu1_stg_act_latch_scin <= scan_in
    ex5_fx_ld_data_par_0_0 <= reduce_xor(ex5_fx_ld_data[7..0])
    ex5_fx_ld_data_par_1_1 <= reduce_xor(ex5_fx_ld_data[15..8])
    ex5_fx_ld_data_par_2_2 <= reduce_xor(ex5_fx_ld_data[23..16])
    ex5_fx_ld_data_par_3_3 <= reduce_xor(ex5_fx_ld_data[31..24])
    ex5_fx_ld_data_par_4_4 <= reduce_xor(ex5_fx_ld_data[39..32])
    ex5_fx_ld_data_par_5_5 <= reduce_xor(ex5_fx_ld_data[47..40])
    ex5_fx_ld_data_par_6_6 <= reduce_xor(ex5_fx_ld_data[55..48])
    ex5_fx_ld_data_par_7_7 <= reduce_xor(ex5_fx_ld_data[63..56])
    ex5_fx_ld_data_par <= cat(
      ex5_fx_ld_data_par_7_7, ex5_fx_ld_data_par_6_6, ex5_fx_ld_data_par_5_5, ex5_fx_ld_data_par_4_4,
      ex5_fx_ld_data_par_3_3, ex5_fx_ld_data_par_2_2, ex5_fx_ld_data_par_1_1, ex5_fx_ld_data_par_0_0
    )
    ex1_rs1_byp_sel_0_0 <= (ex1_s1_reload_byp_val & (~dec_byp_ex1_rs1_zero))
    ex1_rs1_byp_sel_1_1 <= (ex1_s1_load_byp_val & (~dec_byp_ex1_rs1_zero))
    ex1_rs1_byp_sel_2_2 <= (ex1_s1_xu1_byp_val & (~dec_byp_ex1_rs1_zero))
    ex1_rs1_byp_sel_3_3 <= (ex1_s1_xu0_byp_val & (~dec_byp_ex1_rs1_zero))
    _ex1_rs1_byp_sel_4_4_30 = reduce_or(cat(ex1_s1_xu0_byp_val, ex1_s1_xu1_byp_val, ex1_s1_load_byp_val, ex1_s1_reload_byp_val))
    ex1_rs1_byp_sel_4_4 <= ((~_ex1_rs1_byp_sel_4_4_30) & (~dec_byp_ex1_rs1_zero))
    ex1_rs1_byp_sel <= cat(
      ex1_rs1_byp_sel_4_4, ex1_rs1_byp_sel_3_3, ex1_rs1_byp_sel_2_2, ex1_rs1_byp_sel_1_1,
      ex1_rs1_byp_sel_0_0
    )
    ex1_rs1_abort_byp_sel_0_0 <= (ex1_s1_load_abort_byp_val & (~dec_byp_ex1_rs1_zero))
    ex1_rs1_abort_byp_sel_1_1 <= (ex1_s1_xu1_abort_byp_val & (~dec_byp_ex1_rs1_zero))
    ex1_rs1_abort_byp_sel_2_2 <= (ex1_s1_xu0_abort_byp_val & (~dec_byp_ex1_rs1_zero))
    ex1_rs1_abort_byp_sel <= cat(ex1_rs1_abort_byp_sel_2_2, ex1_rs1_abort_byp_sel_1_1, ex1_rs1_abort_byp_sel_0_0)
    ex1_rs2_byp_sel_0_0 <= (ex1_s2_reload_byp_val & (~dec_byp_ex1_use_imm))
    ex1_rs2_byp_sel_1_1 <= (ex1_s2_load_byp_val & (~dec_byp_ex1_use_imm))
    ex1_rs2_byp_sel_2_2 <= (ex1_s2_xu1_byp_val & (~dec_byp_ex1_use_imm))
    ex1_rs2_byp_sel_3_3 <= (ex1_s2_xu0_byp_val & (~dec_byp_ex1_use_imm))
    _ex1_rs2_byp_sel_4_4_31 = reduce_or(cat(ex1_s2_xu0_byp_val, ex1_s2_xu1_byp_val, ex1_s2_load_byp_val, ex1_s2_reload_byp_val))
    ex1_rs2_byp_sel_4_4 <= ((~_ex1_rs2_byp_sel_4_4_31) & (~dec_byp_ex1_use_imm))
    ex1_rs2_byp_sel <= cat(
      ex1_rs2_byp_sel_4_4, ex1_rs2_byp_sel_3_3, ex1_rs2_byp_sel_2_2, ex1_rs2_byp_sel_1_1,
      ex1_rs2_byp_sel_0_0
    )
    ex1_rs2_abort_byp_sel_0_0 <= (ex1_s2_load_abort_byp_val & (~dec_byp_ex1_use_imm))
    ex1_rs2_abort_byp_sel_1_1 <= (ex1_s2_xu1_abort_byp_val & (~dec_byp_ex1_use_imm))
    ex1_rs2_abort_byp_sel_2_2 <= (ex1_s2_xu0_abort_byp_val & (~dec_byp_ex1_use_imm))
    ex1_rs2_abort_byp_sel <= cat(ex1_rs2_abort_byp_sel_2_2, ex1_rs2_abort_byp_sel_1_1, ex1_rs2_abort_byp_sel_0_0)
    ex6_dvc1_cmp_d_0_0 <= ((ex5_fx_ld_data[7..0] == spr_byp_spr_dvc1_dbg[7..0]) & dcc_byp_ex5_byte_mask[0])
    ex6_dvc1_cmp_d_1_1 <= ((ex5_fx_ld_data[15..8] == spr_byp_spr_dvc1_dbg[15..8]) & dcc_byp_ex5_byte_mask[1])
    ex6_dvc1_cmp_d_2_2 <= ((ex5_fx_ld_data[23..16] == spr_byp_spr_dvc1_dbg[23..16]) & dcc_byp_ex5_byte_mask[2])
    ex6_dvc1_cmp_d_3_3 <= ((ex5_fx_ld_data[31..24] == spr_byp_spr_dvc1_dbg[31..24]) & dcc_byp_ex5_byte_mask[3])
    ex6_dvc1_cmp_d_4_4 <= ((ex5_fx_ld_data[39..32] == spr_byp_spr_dvc1_dbg[39..32]) & dcc_byp_ex5_byte_mask[4])
    ex6_dvc1_cmp_d_5_5 <= ((ex5_fx_ld_data[47..40] == spr_byp_spr_dvc1_dbg[47..40]) & dcc_byp_ex5_byte_mask[5])
    ex6_dvc1_cmp_d_6_6 <= ((ex5_fx_ld_data[55..48] == spr_byp_spr_dvc1_dbg[55..48]) & dcc_byp_ex5_byte_mask[6])
    ex6_dvc1_cmp_d_7_7 <= ((ex5_fx_ld_data[63..56] == spr_byp_spr_dvc1_dbg[63..56]) & dcc_byp_ex5_byte_mask[7])
    ex6_dvc1_cmp_d <= cat(
      ex6_dvc1_cmp_d_7_7, ex6_dvc1_cmp_d_6_6, ex6_dvc1_cmp_d_5_5, ex6_dvc1_cmp_d_4_4,
      ex6_dvc1_cmp_d_3_3, ex6_dvc1_cmp_d_2_2, ex6_dvc1_cmp_d_1_1, ex6_dvc1_cmp_d_0_0
    )
    ex6_dvc2_cmp_d_0_0 <= ((ex5_fx_ld_data[7..0] == spr_byp_spr_dvc2_dbg[7..0]) & dcc_byp_ex5_byte_mask[0])
    ex6_dvc2_cmp_d_1_1 <= ((ex5_fx_ld_data[15..8] == spr_byp_spr_dvc2_dbg[15..8]) & dcc_byp_ex5_byte_mask[1])
    ex6_dvc2_cmp_d_2_2 <= ((ex5_fx_ld_data[23..16] == spr_byp_spr_dvc2_dbg[23..16]) & dcc_byp_ex5_byte_mask[2])
    ex6_dvc2_cmp_d_3_3 <= ((ex5_fx_ld_data[31..24] == spr_byp_spr_dvc2_dbg[31..24]) & dcc_byp_ex5_byte_mask[3])
    ex6_dvc2_cmp_d_4_4 <= ((ex5_fx_ld_data[39..32] == spr_byp_spr_dvc2_dbg[39..32]) & dcc_byp_ex5_byte_mask[4])
    ex6_dvc2_cmp_d_5_5 <= ((ex5_fx_ld_data[47..40] == spr_byp_spr_dvc2_dbg[47..40]) & dcc_byp_ex5_byte_mask[5])
    ex6_dvc2_cmp_d_6_6 <= ((ex5_fx_ld_data[55..48] == spr_byp_spr_dvc2_dbg[55..48]) & dcc_byp_ex5_byte_mask[6])
    ex6_dvc2_cmp_d_7_7 <= ((ex5_fx_ld_data[63..56] == spr_byp_spr_dvc2_dbg[63..56]) & dcc_byp_ex5_byte_mask[7])
    ex6_dvc2_cmp_d <= cat(
      ex6_dvc2_cmp_d_7_7, ex6_dvc2_cmp_d_6_6, ex6_dvc2_cmp_d_5_5, ex6_dvc2_cmp_d_4_4,
      ex6_dvc2_cmp_d_3_3, ex6_dvc2_cmp_d_2_2, ex6_dvc2_cmp_d_1_1, ex6_dvc2_cmp_d_0_0
    )
    rel2_data_par_0_0 <= reduce_xor(lsq_ctl_rel2_data[7..0])
    rel2_data_par_1_1 <= reduce_xor(lsq_ctl_rel2_data[15..8])
    rel2_data_par_2_2 <= reduce_xor(lsq_ctl_rel2_data[23..16])
    rel2_data_par_3_3 <= reduce_xor(lsq_ctl_rel2_data[31..24])
    rel2_data_par_4_4 <= reduce_xor(lsq_ctl_rel2_data[39..32])
    rel2_data_par_5_5 <= reduce_xor(lsq_ctl_rel2_data[47..40])
    rel2_data_par_6_6 <= reduce_xor(lsq_ctl_rel2_data[55..48])
    rel2_data_par_7_7 <= reduce_xor(lsq_ctl_rel2_data[63..56])
    rel2_data_par <= cat(
      rel2_data_par_7_7, rel2_data_par_6_6, rel2_data_par_5_5, rel2_data_par_4_4, rel2_data_par_3_3,
      rel2_data_par_2_2, rel2_data_par_1_1, rel2_data_par_0_0
    )
    sov <= cat(
      ex2_rs1_latch_scout, ex2_rs2_latch_scout, ex2_s1_abort_latch_scout, ex2_s2_abort_latch_scout,
      ex1_s1_xu0_sel_latch_scout, ex1_s2_xu0_sel_latch_scout, ex1_s1_xu1_sel_latch_scout,
      ex1_s2_xu1_sel_latch_scout, ex1_s1_lq_sel_latch_scout, ex1_s2_lq_sel_latch_scout,
      ex1_s1_rel_sel_latch_scout, ex1_s2_rel_sel_latch_scout, ex5_xu0_rt_latch_scout,
      ex6_xu0_rt_latch_scout, ex7_xu0_rt_latch_scout, ex8_xu0_rt_latch_scout,
      ex4_xu0_req_abort_latch_scout, ex5_xu0_req_abort_latch_scout, ex6_xu0_req_abort_latch_scout,
      ex7_xu0_req_abort_latch_scout, ex8_xu0_req_abort_latch_scout, ex9_xu0_req_abort_latch_scout,
      ex10_xu0_req_abort_latch_scout, ex11_xu0_req_abort_latch_scout, ex12_xu0_req_abort_latch_scout,
      ex13_xu0_req_abort_latch_scout, ex4_xu1_rt_latch_scout, ex5_xu1_rt_latch_scout,
      ex4_xu1_req_abort_latch_scout, ex5_xu1_req_abort_latch_scout, ex6_xu1_req_abort_latch_scout,
      ex7_xu1_req_abort_latch_scout, ex8_xu1_req_abort_latch_scout, rel3_rel_rt_latch_scout,
      rel4_rel_rt_latch_scout, ex6_fx_ld_data_latch_scout, ex7_fx_ld_data_latch_scout,
      ex8_fx_ld_data_latch_scout, ex3_req_aborted_latch_scout, ex4_req_aborted_latch_scout,
      ex5_req_aborted_latch_scout, ex6_lq_req_abort_latch_scout, ex7_lq_req_abort_latch_scout,
      ex8_lq_req_abort_latch_scout, ex9_lq_req_abort_latch_scout, ex6_gpr_wd0_latch_scout,
      ex5_move_data_sel_latch_scout, ex5_mv_rel_data_latch_scout, ex6_dvc1_cmp_latch_scout,
      ex6_dvc2_cmp_latch_scout, lq_pc_ram_data_latch_scout, ex4_xu0_stg_act_latch_scout,
      ex5_xu0_stg_act_latch_scout, ex6_xu0_stg_act_latch_scout, ex7_xu0_stg_act_latch_scout,
      ex4_xu1_stg_act_latch_scout
    )
  end
end
