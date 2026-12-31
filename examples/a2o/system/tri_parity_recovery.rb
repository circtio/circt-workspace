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
# //*
# //*  TITLE: TRI_PARITY_RECOVERY
# //*
# //*  NAME:  tri_parity_recovery
# //*
# //*****************************************************************************

# dev/verilog/trilib/tri_parity_recovery.v:41 (fixed configuration)
class TriParityRecovery < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_parity_recovery"
  end

  input :perr_si
  output :perr_so
  input :delay_lclkr, width: 10
  input :mpw1_b, width: 10
  input :mpw2_b, width: 2
  input :clk
  input :rst
  input :force_t
  input :thold_0_b
  input :sg_0
  input :gnd
  input :vdd
  input :ex3_hangcounter_trigger
  input :ex3_a_parity_check
  input :ex3_b_parity_check
  input :ex3_c_parity_check
  input :ex3_s_parity_check
  input :rf0_instr_fra, width: 6
  input :rf0_instr_frb, width: 6
  input :rf0_instr_frc, width: 6
  input :rf0_tid, width: 2
  output :rf0_dcd_fra, width: 6
  output :rf0_dcd_frb, width: 6
  output :rf0_dcd_frc, width: 6
  output :rf0_dcd_tid, width: 2
  input :ex1_instr_fra, width: 6
  input :ex1_instr_frb, width: 6
  input :ex1_instr_frc, width: 6
  input :ex1_instr_frs, width: 6
  input :ex3_fra_v
  input :ex3_frb_v
  input :ex3_frc_v
  input :ex3_str_v
  input :ex3_frs_byp
  input :ex3_fdivsqrt_start, width: 2
  input :ex3_instr_v, width: 2
  input :msr_fp_act
  input :cp_flush_1d, width: 2
  output :ex7_is_fixperr
  output :xx_ex4_regfile_err_det, width: 2
  output :xx_ex5_regfile_err_det, width: 2
  output :xx_ex6_regfile_err_det, width: 2
  output :xx_ex7_regfile_err_det, width: 2
  output :xx_ex8_regfile_err_det, width: 2
  output :xx_ex1_perr_sm_instr_v
  output :xx_ex2_perr_sm_instr_v
  output :xx_ex3_perr_sm_instr_v
  output :xx_ex4_perr_sm_instr_v
  output :xx_ex5_perr_sm_instr_v
  output :xx_ex6_perr_sm_instr_v
  output :xx_ex7_perr_sm_instr_v
  output :xx_ex8_perr_sm_instr_v
  output :xx_perr_sm_running
  output :xx_ex2_perr_force_c
  output :xx_ex2_perr_fsel_ovrd
  output :xx_perr_tid_l2, width: 2
  output :xx_perr_sm_l2, width: 3
  output :xx_perr_addr_l2, width: 6
  output :ex3_sto_parity_err
  output :xx_rv_hold_all
  output :xx_ex0_regfile_ue
  output :xx_ex0_regfile_ce
  output :xx_pc_err_regfile_parity
  output :xx_pc_err_regfile_ue

  wire :spare_unused, width: 3
  wire :perr_sm_running
  wire :ex3_perr_si, width: 24
  wire :ex3_perr_so, width: 24
  wire :ex3_fpr_perr, width: 2
  wire :ex3_fpr_reg_perr, width: 2
  wire :ex3_regfile_err_det_any
  wire :ex3_capture_addr
  wire :ex4_regfile_err_det_din, width: 2
  wire :ex5_regfile_err_det_din, width: 2
  wire :ex6_regfile_err_det_din, width: 2
  wire :ex7_regfile_err_det_din, width: 2
  wire :regfile_seq_beg
  wire :regfile_seq_end
  wire :ex4_regfile_err_det_any
  wire :ex5_regfile_err_det_any
  wire :ex6_regfile_err_det_any
  wire :ex4_sto_err_det, width: 2
  wire :ex4_regfile_err_det, width: 2
  wire :ex5_regfile_err_det, width: 2
  wire :ex6_regfile_err_det, width: 2
  wire :ex7_regfile_err_det, width: 2
  wire :ex8_regfile_err_det, width: 2
  wire :ex3_f0a_perr
  wire :ex3_f0c_perr
  wire :ex3_f1b_perr
  wire :ex3_f1s_perr
  wire :ex3_sto_perr, width: 2
  wire :holdall_si
  wire :holdall_so
  wire :rv_hold_all_din
  wire :rv_hold_all_q
  wire :err_regfile_parity, width: 2
  wire :err_regfile_ue, width: 2
  wire :ex3_abc_perr, width: 2
  wire :ex3_abc_perr_x, width: 2
  wire :ex3_abc_perr_y, width: 2
  wire :ex1_perr_move_f0_to_f1
  wire :ex1_perr_move_f1_to_f0
  wire :ex0_regfile_ce
  wire :ex0_regfile_ue
  wire :ex2_perr_si, width: 24
  wire :ex2_perr_so, width: 24
  wire :ex3_instr_fra, width: 6
  wire :ex3_instr_frb, width: 6
  wire :ex3_instr_frc, width: 6
  wire :ex3_instr_frs, width: 6
  wire :ex2_instr_fra, width: 6
  wire :ex2_instr_frb, width: 6
  wire :ex2_instr_frc, width: 6
  wire :ex2_instr_frs, width: 6
  wire :new_perr_sm_instr_v
  wire :rf0_perr_sm_instr_v
  wire :rf0_perr_sm_instr_v_b
  wire :ex0_perr_sm_instr_v
  wire :ex1_perr_sm_instr_v
  wire :ex2_perr_sm_instr_v
  wire :ex3_perr_sm_instr_v
  wire :ex4_perr_sm_instr_v
  wire :ex5_perr_sm_instr_v
  wire :ex6_perr_sm_instr_v
  wire :ex7_perr_sm_instr_v
  wire :ex8_perr_sm_instr_v
  wire :rf0_perr_move_f0_to_f1
  wire :rf0_perr_move_f1_to_f0
  wire :rf0_perr_fixed_itself
  wire :perr_move_f0_to_f1_l2
  wire :perr_move_f1_to_f0_l2
  wire :rf0_perr_force_c
  wire :ex0_perr_force_c
  wire :ex1_perr_force_c
  wire :ex2_perr_force_c
  wire :perr_addr_din, width: 6
  wire :perr_addr_l2, width: 6
  wire :perr_ctl_si, width: 31
  wire :perr_ctl_so, width: 31
  wire :perr_move_f0_to_f1
  wire :perr_move_f1_to_f0
  wire :perr_sm_din, width: 3
  wire :perr_sm_l2, width: 3
  wire :perr_sm_ns, width: 3
  wire :perr_sm_si, width: 3
  wire :perr_sm_so, width: 3
  wire :perr_tid_din, width: 2
  wire :perr_tid_l2, width: 2
  wire :rf0_regfile_ce
  wire :rf0_regfile_ue
  wire :ex4_ctl_perr_si, width: 4
  wire :ex4_ctl_perr_so, width: 4
  wire :exx_regfile_err_det_si, width: 9
  wire :exx_regfile_err_det_so, width: 9
  wire :rf0_frb_iu_x_b, width: 6
  wire :rf0_frb_perr_x_b, width: 6
  wire :rf0_frc_iu_x_b, width: 6
  wire :rf0_frc_perr_x_b, width: 6
  wire :ex3_a_perr_check
  wire :ex3_b_perr_check
  wire :ex3_c_perr_check
  wire :ex3_s_perr_check
  wire :tilo
  wire :tihi
  wire :tidn
  wire :tiup
  wire :exx_regfile_err_det_lat_delay_lclkr
  wire :exx_regfile_err_det_lat_mpw1_b
  wire :exx_regfile_err_det_lat_mpw2_b
  wire :exx_regfile_err_det_lat_din, width: 9
  wire :exx_regfile_err_det_lat_scout, width: 9
  wire :exx_regfile_err_det_lat_dout, width: 9
  wire :ex4_ctl_perr_delay_lclkr
  wire :ex4_ctl_perr_mpw1_b
  wire :ex4_ctl_perr_mpw2_b
  wire :ex4_ctl_perr_din, width: 4
  wire :ex4_ctl_perr_scout, width: 4
  wire :ex4_ctl_perr_dout, width: 4
  wire :ex2_perr_delay_lclkr
  wire :ex2_perr_mpw1_b
  wire :ex2_perr_mpw2_b
  wire :ex2_perr_din, width: 24
  wire :ex2_perr_scout, width: 24
  wire :ex2_perr_dout, width: 24
  wire :ex3_perr_delay_lclkr
  wire :ex3_perr_mpw1_b
  wire :ex3_perr_mpw2_b
  wire :ex3_perr_din, width: 24
  wire :ex3_perr_scout, width: 24
  wire :ex3_perr_dout, width: 24
  wire :perr_sm_delay_lclkr
  wire :perr_sm_mpw1_b
  wire :perr_sm_mpw2_b
  wire :perr_sm_scout, width: 3
  wire :perr_sm_dout, width: 3
  wire :perr_ctl_delay_lclkr
  wire :perr_ctl_mpw1_b
  wire :perr_ctl_mpw2_b
  wire :perr_ctl_din, width: 31
  wire :perr_ctl_scout, width: 31
  wire :perr_ctl_dout, width: 31
  wire :dcd_err_rpt_thr1_fu_err_rpt_err_in, width: 2
  wire :dcd_err_rpt_thr1_fu_err_rpt_err_out, width: 2
  wire :holdall_lat_delay_lclkr
  wire :holdall_lat_mpw1_b
  wire :holdall_lat_mpw2_b
  wire :holdall_lat_scout
  wire :perr_sm_ns_0_0
  wire :perr_sm_ns_1_1
  wire :perr_sm_ns_2_2
  wire :spare_unused_0_0
  wire :spare_unused_2_1, width: 2

  instance :exx_regfile_err_det_lat, TriRlmregP17
  port :vdd => [:exx_regfile_err_det_lat, :vd]
  port :gnd => [:exx_regfile_err_det_lat, :gd]
  port :clk => [:exx_regfile_err_det_lat, :clk]
  port :rst => [:exx_regfile_err_det_lat, :rst]
  port :tihi => [:exx_regfile_err_det_lat, :act]
  port :force_t => [:exx_regfile_err_det_lat, :force_t]
  port :thold_0_b => [:exx_regfile_err_det_lat, :thold_b]
  port :tiup => [:exx_regfile_err_det_lat, :d_mode]
  port :sg_0 => [:exx_regfile_err_det_lat, :sg]
  port :exx_regfile_err_det_lat_delay_lclkr => [:exx_regfile_err_det_lat, :delay_lclkr]
  port :exx_regfile_err_det_lat_mpw1_b => [:exx_regfile_err_det_lat, :mpw1_b]
  port :exx_regfile_err_det_lat_mpw2_b => [:exx_regfile_err_det_lat, :mpw2_b]
  port :exx_regfile_err_det_si => [:exx_regfile_err_det_lat, :scin]
  port :exx_regfile_err_det_lat_din => [:exx_regfile_err_det_lat, :din]
  port [:exx_regfile_err_det_lat, :scout] => :exx_regfile_err_det_lat_scout
  port [:exx_regfile_err_det_lat, :dout] => :exx_regfile_err_det_lat_dout

  instance :ex4_ctl_perr, TriRlmregP14
  port :vdd => [:ex4_ctl_perr, :vd]
  port :gnd => [:ex4_ctl_perr, :gd]
  port :clk => [:ex4_ctl_perr, :clk]
  port :rst => [:ex4_ctl_perr, :rst]
  port :tihi => [:ex4_ctl_perr, :act]
  port :force_t => [:ex4_ctl_perr, :force_t]
  port :thold_0_b => [:ex4_ctl_perr, :thold_b]
  port :tiup => [:ex4_ctl_perr, :d_mode]
  port :sg_0 => [:ex4_ctl_perr, :sg]
  port :ex4_ctl_perr_delay_lclkr => [:ex4_ctl_perr, :delay_lclkr]
  port :ex4_ctl_perr_mpw1_b => [:ex4_ctl_perr, :mpw1_b]
  port :ex4_ctl_perr_mpw2_b => [:ex4_ctl_perr, :mpw2_b]
  port :ex4_ctl_perr_si => [:ex4_ctl_perr, :scin]
  port :ex4_ctl_perr_din => [:ex4_ctl_perr, :din]
  port [:ex4_ctl_perr, :scout] => :ex4_ctl_perr_scout
  port [:ex4_ctl_perr, :dout] => :ex4_ctl_perr_dout

  instance :ex2_perr, TriRlmregP66
  port :vdd => [:ex2_perr, :vd]
  port :gnd => [:ex2_perr, :gd]
  port :clk => [:ex2_perr, :clk]
  port :rst => [:ex2_perr, :rst]
  port :tiup => [:ex2_perr, :act]
  port :force_t => [:ex2_perr, :force_t]
  port :thold_0_b => [:ex2_perr, :thold_b]
  port :tiup => [:ex2_perr, :d_mode]
  port :sg_0 => [:ex2_perr, :sg]
  port :ex2_perr_delay_lclkr => [:ex2_perr, :delay_lclkr]
  port :ex2_perr_mpw1_b => [:ex2_perr, :mpw1_b]
  port :ex2_perr_mpw2_b => [:ex2_perr, :mpw2_b]
  port :ex2_perr_si => [:ex2_perr, :scin]
  port :ex2_perr_din => [:ex2_perr, :din]
  port [:ex2_perr, :scout] => :ex2_perr_scout
  port [:ex2_perr, :dout] => :ex2_perr_dout

  instance :ex3_perr, TriRlmregP66
  port :vdd => [:ex3_perr, :vd]
  port :gnd => [:ex3_perr, :gd]
  port :clk => [:ex3_perr, :clk]
  port :rst => [:ex3_perr, :rst]
  port :tiup => [:ex3_perr, :act]
  port :force_t => [:ex3_perr, :force_t]
  port :thold_0_b => [:ex3_perr, :thold_b]
  port :tiup => [:ex3_perr, :d_mode]
  port :sg_0 => [:ex3_perr, :sg]
  port :ex3_perr_delay_lclkr => [:ex3_perr, :delay_lclkr]
  port :ex3_perr_mpw1_b => [:ex3_perr, :mpw1_b]
  port :ex3_perr_mpw2_b => [:ex3_perr, :mpw2_b]
  port :ex3_perr_si => [:ex3_perr, :scin]
  port :ex3_perr_din => [:ex3_perr, :din]
  port [:ex3_perr, :scout] => :ex3_perr_scout
  port [:ex3_perr, :dout] => :ex3_perr_dout

  instance :perr_sm, TriRlmregP440
  port :vdd => [:perr_sm, :vd]
  port :gnd => [:perr_sm, :gd]
  port :clk => [:perr_sm, :clk]
  port :rst => [:perr_sm, :rst]
  port :tihi => [:perr_sm, :act]
  port :force_t => [:perr_sm, :force_t]
  port :thold_0_b => [:perr_sm, :thold_b]
  port :tiup => [:perr_sm, :d_mode]
  port :sg_0 => [:perr_sm, :sg]
  port :perr_sm_delay_lclkr => [:perr_sm, :delay_lclkr]
  port :perr_sm_mpw1_b => [:perr_sm, :mpw1_b]
  port :perr_sm_mpw2_b => [:perr_sm, :mpw2_b]
  port :perr_sm_si => [:perr_sm, :scin]
  port :perr_sm_din => [:perr_sm, :din]
  port [:perr_sm, :scout] => :perr_sm_scout
  port [:perr_sm, :dout] => :perr_sm_dout

  instance :perr_ctl, TriRlmregP224
  port :vdd => [:perr_ctl, :vd]
  port :gnd => [:perr_ctl, :gd]
  port :clk => [:perr_ctl, :clk]
  port :rst => [:perr_ctl, :rst]
  port :tiup => [:perr_ctl, :act]
  port :force_t => [:perr_ctl, :force_t]
  port :thold_0_b => [:perr_ctl, :thold_b]
  port :tiup => [:perr_ctl, :d_mode]
  port :sg_0 => [:perr_ctl, :sg]
  port :perr_ctl_delay_lclkr => [:perr_ctl, :delay_lclkr]
  port :perr_ctl_mpw1_b => [:perr_ctl, :mpw1_b]
  port :perr_ctl_mpw2_b => [:perr_ctl, :mpw2_b]
  port :perr_ctl_si => [:perr_ctl, :scin]
  port :perr_ctl_din => [:perr_ctl, :din]
  port [:perr_ctl, :scout] => :perr_ctl_scout
  port [:perr_ctl, :dout] => :perr_ctl_dout

  instance :dcd_err_rpt_thr1_fu_err_rpt, TriDirectErrRpt178
  port :vdd => [:dcd_err_rpt_thr1_fu_err_rpt, :vd]
  port :gnd => [:dcd_err_rpt_thr1_fu_err_rpt, :gd]
  port :dcd_err_rpt_thr1_fu_err_rpt_err_in => [:dcd_err_rpt_thr1_fu_err_rpt, :err_in]
  port [:dcd_err_rpt_thr1_fu_err_rpt, :err_out] => :dcd_err_rpt_thr1_fu_err_rpt_err_out

  instance :holdall_lat, TriRlmregP29
  port :vdd => [:holdall_lat, :vd]
  port :gnd => [:holdall_lat, :gd]
  port :clk => [:holdall_lat, :clk]
  port :rst => [:holdall_lat, :rst]
  port :tihi => [:holdall_lat, :act]
  port :force_t => [:holdall_lat, :force_t]
  port :thold_0_b => [:holdall_lat, :thold_b]
  port :tiup => [:holdall_lat, :d_mode]
  port :sg_0 => [:holdall_lat, :sg]
  port :holdall_lat_delay_lclkr => [:holdall_lat, :delay_lclkr]
  port :holdall_lat_mpw1_b => [:holdall_lat, :mpw1_b]
  port :holdall_lat_mpw2_b => [:holdall_lat, :mpw2_b]
  port :holdall_si => [:holdall_lat, :scin]
  port :rv_hold_all_din => [:holdall_lat, :din]
  port [:holdall_lat, :scout] => :holdall_lat_scout
  port [:holdall_lat, :dout] => :rv_hold_all_q

  behavior do
    tilo <= lit(0, width: 1)
    tihi <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    xx_ex4_regfile_err_det <= ex4_regfile_err_det
    xx_ex5_regfile_err_det <= ex5_regfile_err_det
    xx_ex6_regfile_err_det <= ex6_regfile_err_det
    xx_ex7_regfile_err_det <= ex7_regfile_err_det
    xx_ex8_regfile_err_det <= ex8_regfile_err_det
    xx_ex1_perr_sm_instr_v <= ex1_perr_sm_instr_v
    xx_ex2_perr_sm_instr_v <= ex2_perr_sm_instr_v
    xx_ex3_perr_sm_instr_v <= ex3_perr_sm_instr_v
    xx_ex4_perr_sm_instr_v <= ex4_perr_sm_instr_v
    xx_ex5_perr_sm_instr_v <= ex5_perr_sm_instr_v
    xx_ex6_perr_sm_instr_v <= ex6_perr_sm_instr_v
    xx_ex7_perr_sm_instr_v <= ex7_perr_sm_instr_v
    xx_ex8_perr_sm_instr_v <= ex8_perr_sm_instr_v
    xx_perr_tid_l2 <= perr_tid_l2
    xx_perr_sm_l2 <= perr_sm_l2
    ex4_regfile_err_det_din <= (ex4_regfile_err_det & (~cp_flush_1d))
    ex5_regfile_err_det_din <= (ex5_regfile_err_det & (~cp_flush_1d))
    ex6_regfile_err_det_din <= (ex6_regfile_err_det & (~cp_flush_1d))
    ex7_regfile_err_det_din <= (ex7_regfile_err_det & (~cp_flush_1d))
    xx_ex0_regfile_ue <= ex0_regfile_ue
    xx_ex0_regfile_ce <= ex0_regfile_ce
    xx_perr_addr_l2 <= perr_addr_l2
    ex3_a_perr_check <= ex3_a_parity_check
    ex3_b_perr_check <= ex3_b_parity_check
    ex3_c_perr_check <= ex3_c_parity_check
    ex3_s_perr_check <= ex3_s_parity_check
    ex3_sto_perr <= (((ex3_s_perr_check & ex3_str_v) & (~ex3_frs_byp)).replicate(2) & ex3_instr_v)
    ex3_sto_parity_err <= reduce_or(ex3_sto_perr)
    _ex3_abc_perr_x_1 = (((ex3_a_perr_check & ex3_fra_v) | (ex3_b_perr_check & ex3_frb_v)) | (ex3_c_perr_check & ex3_frc_v))
    ex3_abc_perr_x <= _ex3_abc_perr_x_1.replicate(2)
    ex3_abc_perr_y <= (ex3_instr_v | ex3_fdivsqrt_start)
    ex3_abc_perr <= (ex3_abc_perr_x & ex3_abc_perr_y)
    ex3_fpr_perr <= (((ex3_sto_perr | ex3_abc_perr) & (~cp_flush_1d)) & msr_fp_act.replicate(2))
    ex3_regfile_err_det_any <= reduce_or(ex3_fpr_perr)
    ex3_fpr_reg_perr <= ((ex3_abc_perr & (~cp_flush_1d)) & msr_fp_act.replicate(2))
    ex3_f0a_perr <= (ex3_a_perr_check & ex3_fra_v)
    ex3_f0c_perr <= (ex3_c_perr_check & (ex3_frc_v | (perr_sm_l2[1] & ex3_perr_sm_instr_v)))
    ex3_f1b_perr <= (ex3_b_perr_check & (ex3_frb_v | (perr_sm_l2[1] & ex3_perr_sm_instr_v)))
    ex3_f1s_perr <= (ex3_s_perr_check & ex3_str_v)
    ex4_regfile_err_det_any <= (reduce_or(ex4_regfile_err_det) | reduce_or(ex4_sto_err_det))
    rf0_perr_sm_instr_v_b <= (~rf0_perr_sm_instr_v)
    perr_sm_running <= (~perr_sm_l2[2])
    xx_perr_sm_running <= (~perr_sm_l2[2])
    regfile_seq_end <= perr_sm_ns_2_2
    perr_move_f0_to_f1 <= ((ex3_f1b_perr & (perr_sm_l2[1] & ex3_perr_sm_instr_v)) | (perr_move_f0_to_f1_l2 & (~(perr_sm_l2[1] & ex3_perr_sm_instr_v))))
    perr_move_f1_to_f0 <= ((ex3_f0c_perr & (perr_sm_l2[1] & ex3_perr_sm_instr_v)) | (perr_move_f1_to_f0_l2 & (~(perr_sm_l2[1] & ex3_perr_sm_instr_v))))
    rf0_perr_move_f0_to_f1 <= (perr_move_f0_to_f1_l2 & (perr_sm_l2[0] & rf0_perr_sm_instr_v))
    rf0_perr_move_f1_to_f0 <= (perr_move_f1_to_f0_l2 & (perr_sm_l2[0] & rf0_perr_sm_instr_v))
    rf0_perr_fixed_itself <= ((~(perr_move_f1_to_f0_l2 | perr_move_f0_to_f1_l2)) & (perr_sm_l2[0] & rf0_perr_sm_instr_v))
    rf0_perr_force_c <= (rf0_perr_move_f0_to_f1 & (~rf0_perr_move_f1_to_f0))
    xx_ex2_perr_force_c <= ex2_perr_force_c
    xx_ex2_perr_fsel_ovrd <= (ex2_perr_sm_instr_v & perr_sm_l2[0])
    _perr_sm_din_2 = ((lit(4, width: 3) & perr_sm_ns_2_2.replicate(3)) | (lit(2, width: 3) & perr_sm_ns_1_1.replicate(3)))
    perr_sm_din <= ((_perr_sm_din_2 | (lit(1, width: 3) & perr_sm_ns_0_0.replicate(3))) | (perr_sm_l2 & (~reduce_or(perr_sm_ns)).replicate(3)))
    new_perr_sm_instr_v <= (perr_sm_ns_1_1 | perr_sm_ns_0_0)
    _ex3_capture_addr_3 = (((ex3_regfile_err_det_any & perr_sm_l2[2]) & (~ex4_regfile_err_det_any)) & (~ex5_regfile_err_det_any))
    ex3_capture_addr <= ((_ex3_capture_addr_3 & (~ex6_regfile_err_det_any)) & (~regfile_seq_beg))
    _perr_addr_din_4 = mux(((ex3_f0c_perr & ex3_capture_addr) == lit(1, width: 1)), ex3_instr_frc, mux(((ex3_f1s_perr & ex3_capture_addr) == lit(1, width: 1)), ex3_instr_frs, perr_addr_l2))
    perr_addr_din <= mux(((ex3_f0a_perr & ex3_capture_addr) == lit(1, width: 1)), ex3_instr_fra, mux(((ex3_f1b_perr & ex3_capture_addr) == lit(1, width: 1)), ex3_instr_frb, _perr_addr_din_4))
    perr_tid_din <= ((ex3_fpr_perr & ex3_capture_addr.replicate(2)) | (perr_tid_l2 & (~ex3_capture_addr).replicate(2)))
    rf0_frc_perr_x_b <= (~(perr_addr_l2 & rf0_perr_sm_instr_v.replicate(6)))
    rf0_frc_iu_x_b <= (~(rf0_instr_frc & rf0_perr_sm_instr_v_b.replicate(6)))
    rf0_dcd_frc <= (~(rf0_frc_perr_x_b & rf0_frc_iu_x_b))
    rf0_frb_perr_x_b <= (~(perr_addr_l2 & rf0_perr_sm_instr_v.replicate(6)))
    rf0_frb_iu_x_b <= (~(rf0_instr_frb & rf0_perr_sm_instr_v_b.replicate(6)))
    rf0_dcd_frb <= (~(rf0_frb_perr_x_b & rf0_frb_iu_x_b))
    rf0_dcd_fra <= rf0_instr_fra
    rf0_dcd_tid <= ((rf0_tid & rf0_perr_sm_instr_v_b.replicate(2)) | (perr_tid_l2 & rf0_perr_sm_instr_v.replicate(2)))
    rf0_regfile_ce <= (((rf0_perr_move_f0_to_f1 | rf0_perr_move_f1_to_f0) | rf0_perr_fixed_itself) & (~(rf0_perr_move_f0_to_f1 & rf0_perr_move_f1_to_f0)))
    rf0_regfile_ue <= (rf0_perr_move_f0_to_f1 & rf0_perr_move_f1_to_f0)
    err_regfile_parity <= (perr_tid_l2 & ex0_regfile_ce.replicate(2))
    err_regfile_ue <= (perr_tid_l2 & ex0_regfile_ue.replicate(2))
    _rv_hold_all_din_5 = (((ex3_hangcounter_trigger | ex3_regfile_err_det_any) | ex4_regfile_err_det_any) | ex5_regfile_err_det_any)
    rv_hold_all_din <= (((_rv_hold_all_din_5 | ex6_regfile_err_det_any) | regfile_seq_beg) | perr_sm_running)
    xx_rv_hold_all <= rv_hold_all_q
    ex2_perr_si <= cat(ex2_perr_so[22..0], perr_si)
    ex3_perr_si <= cat(ex3_perr_so[22..0], ex2_perr_so[23])
    perr_sm_si <= cat(perr_sm_so[1..0], ex3_perr_so[23])
    perr_ctl_si <= cat(perr_ctl_so[29..0], perr_sm_so[2])
    ex4_ctl_perr_si <= cat(ex4_ctl_perr_so[2..0], perr_ctl_so[30])
    holdall_si <= ex4_ctl_perr_so[3]
    exx_regfile_err_det_si <= cat(exx_regfile_err_det_so[7..0], holdall_so)
    perr_so <= exx_regfile_err_det_so[8]
    exx_regfile_err_det_lat_delay_lclkr <= delay_lclkr[0]
    exx_regfile_err_det_lat_mpw1_b <= mpw1_b[0]
    exx_regfile_err_det_lat_mpw2_b <= mpw2_b[0]
    exx_regfile_err_det_lat_din <= cat(
      ex4_regfile_err_det_din, ex5_regfile_err_det_din, ex6_regfile_err_det_din,
      ex7_regfile_err_det_din, ex6_perr_sm_instr_v
    )
    exx_regfile_err_det_so <= exx_regfile_err_det_lat_scout
    ex7_is_fixperr <= exx_regfile_err_det_lat_dout[0]
    ex8_regfile_err_det <= exx_regfile_err_det_lat_dout[2..1]
    ex7_regfile_err_det <= exx_regfile_err_det_lat_dout[4..3]
    ex6_regfile_err_det <= exx_regfile_err_det_lat_dout[6..5]
    ex5_regfile_err_det <= exx_regfile_err_det_lat_dout[8..7]
    ex4_ctl_perr_delay_lclkr <= delay_lclkr[5]
    ex4_ctl_perr_mpw1_b <= mpw1_b[5]
    ex4_ctl_perr_mpw2_b <= mpw2_b[1]
    ex4_ctl_perr_din <= cat(ex3_fpr_reg_perr, ex3_sto_perr)
    ex4_ctl_perr_so <= ex4_ctl_perr_scout
    ex4_sto_err_det <= ex4_ctl_perr_dout[1..0]
    ex4_regfile_err_det <= ex4_ctl_perr_dout[3..2]
    ex2_perr_delay_lclkr <= delay_lclkr[7]
    ex2_perr_mpw1_b <= mpw1_b[7]
    ex2_perr_mpw2_b <= mpw2_b[1]
    ex2_perr_din <= cat(ex1_instr_frs, ex1_instr_fra, ex1_instr_frb, ex1_instr_frc)
    ex2_perr_so <= ex2_perr_scout
    ex2_instr_frc <= ex2_perr_dout[5..0]
    ex2_instr_frb <= ex2_perr_dout[11..6]
    ex2_instr_fra <= ex2_perr_dout[17..12]
    ex2_instr_frs <= ex2_perr_dout[23..18]
    ex3_perr_delay_lclkr <= delay_lclkr[6]
    ex3_perr_mpw1_b <= mpw1_b[6]
    ex3_perr_mpw2_b <= mpw2_b[1]
    ex3_perr_din <= cat(ex2_instr_frs, ex2_instr_fra, ex2_instr_frb, ex2_instr_frc)
    ex3_perr_so <= ex3_perr_scout
    ex3_instr_frc <= ex3_perr_dout[5..0]
    ex3_instr_frb <= ex3_perr_dout[11..6]
    ex3_instr_fra <= ex3_perr_dout[17..12]
    ex3_instr_frs <= ex3_perr_dout[23..18]
    perr_sm_delay_lclkr <= delay_lclkr[0]
    perr_sm_mpw1_b <= mpw1_b[0]
    perr_sm_mpw2_b <= mpw2_b[0]
    perr_sm_so <= perr_sm_scout
    perr_sm_l2 <= perr_sm_dout
    perr_ctl_delay_lclkr <= delay_lclkr[0]
    perr_ctl_mpw1_b <= mpw1_b[0]
    perr_ctl_mpw2_b <= mpw2_b[0]
    perr_ctl_din <= cat(
      perr_addr_din, perr_tid_din, spare_unused_2_1, perr_move_f0_to_f1, perr_move_f1_to_f0,
      rf0_perr_force_c, ex0_perr_force_c, ex1_perr_force_c, new_perr_sm_instr_v, rf0_perr_sm_instr_v,
      ex0_perr_sm_instr_v, ex1_perr_sm_instr_v, ex2_perr_sm_instr_v, ex3_perr_sm_instr_v,
      ex4_perr_sm_instr_v, ex5_perr_sm_instr_v, ex6_perr_sm_instr_v, ex7_perr_sm_instr_v,
      ex4_regfile_err_det_any, ex5_regfile_err_det_any, ex6_regfile_err_det_any, regfile_seq_end,
      rf0_regfile_ue, rf0_regfile_ce
    )
    perr_ctl_so <= perr_ctl_scout
    ex0_regfile_ce <= perr_ctl_dout[0]
    ex0_regfile_ue <= perr_ctl_dout[1]
    regfile_seq_beg <= perr_ctl_dout[3]
    ex6_regfile_err_det_any <= perr_ctl_dout[4]
    ex5_regfile_err_det_any <= perr_ctl_dout[5]
    ex8_perr_sm_instr_v <= perr_ctl_dout[6]
    ex7_perr_sm_instr_v <= perr_ctl_dout[7]
    ex6_perr_sm_instr_v <= perr_ctl_dout[8]
    ex5_perr_sm_instr_v <= perr_ctl_dout[9]
    ex4_perr_sm_instr_v <= perr_ctl_dout[10]
    ex3_perr_sm_instr_v <= perr_ctl_dout[11]
    ex2_perr_sm_instr_v <= perr_ctl_dout[12]
    ex1_perr_sm_instr_v <= perr_ctl_dout[13]
    ex0_perr_sm_instr_v <= perr_ctl_dout[14]
    rf0_perr_sm_instr_v <= perr_ctl_dout[15]
    ex2_perr_force_c <= perr_ctl_dout[16]
    ex1_perr_force_c <= perr_ctl_dout[17]
    ex0_perr_force_c <= perr_ctl_dout[18]
    perr_move_f1_to_f0_l2 <= perr_ctl_dout[19]
    perr_move_f0_to_f1_l2 <= perr_ctl_dout[20]
    perr_tid_l2 <= perr_ctl_dout[24..23]
    perr_addr_l2 <= perr_ctl_dout[30..25]
    dcd_err_rpt_thr1_fu_err_rpt_err_in <= cat(err_regfile_parity[1], err_regfile_ue[1])
    xx_pc_err_regfile_ue <= dcd_err_rpt_thr1_fu_err_rpt_err_out[0]
    xx_pc_err_regfile_parity <= dcd_err_rpt_thr1_fu_err_rpt_err_out[1]
    holdall_lat_delay_lclkr <= delay_lclkr[0]
    holdall_lat_mpw1_b <= mpw1_b[0]
    holdall_lat_mpw2_b <= mpw2_b[0]
    holdall_so <= holdall_lat_scout
    perr_sm_ns_0_0 <= (perr_sm_l2[1] & ex7_perr_sm_instr_v)
    perr_sm_ns_1_1 <= (perr_sm_l2[2] & regfile_seq_beg)
    perr_sm_ns_2_2 <= ((perr_sm_l2[0] & rf0_regfile_ue) | (perr_sm_l2[0] & ex7_perr_sm_instr_v))
    perr_sm_ns <= cat(perr_sm_ns_2_2, perr_sm_ns_1_1, perr_sm_ns_0_0)
    spare_unused_0_0 <= perr_ctl_dout[2]
    spare_unused_2_1 <= perr_ctl_dout[22..21]
    spare_unused <= cat(spare_unused_2_1, spare_unused_0_0)
  end
end
