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
# //  Description:  Simple Execution Unit
# //
# //*****************************************************************************

# dev/verilog/work/xu1.v:36 (fixed configuration)
class Xu1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu1"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  output :xu1_pc_ram_done
  output :xu1_pc_ram_data, width: 64
  input :xu0_xu1_ex3_act
  input :lq_xu_ex5_act
  input :spr_msr_cm
  input :cp_flush
  input :rv_xu1_vld
  input :rv_xu1_s1_v
  input :rv_xu1_s2_v
  input :rv_xu1_s3_v
  input :rv_xu1_ex0_instr, width: 32
  input :rv_xu1_ex0_itag, width: 7
  input :rv_xu1_ex0_isstore
  input :rv_xu1_ex0_ucode
  input :rv_xu1_ex0_t1_v
  input :rv_xu1_ex0_t1_p, width: 6
  input :rv_xu1_ex0_t2_v
  input :rv_xu1_ex0_t2_p, width: 6
  input :rv_xu1_ex0_t3_v
  input :rv_xu1_ex0_t3_p, width: 6
  input :rv_xu1_ex0_s1_v
  input :rv_xu1_ex0_s3_t, width: 3
  input :rv_xu1_ex0_spec_flush
  input :rv_xu1_ex1_spec_flush
  input :rv_xu1_ex2_spec_flush
  input :rv_xu1_s1_fxu0_sel, width: 11
  input :rv_xu1_s2_fxu0_sel, width: 11
  input :rv_xu1_s3_fxu0_sel, width: 10
  input :rv_xu1_s1_fxu1_sel, width: 6
  input :rv_xu1_s2_fxu1_sel, width: 6
  input :rv_xu1_s3_fxu1_sel, width: 5
  input :rv_xu1_s1_lq_sel, width: 5
  input :rv_xu1_s2_lq_sel, width: 5
  input :rv_xu1_s3_lq_sel, width: 5
  input :rv_xu1_s1_rel_sel, width: 2
  input :rv_xu1_s2_rel_sel, width: 2
  output :xu1_lq_ex2_stq_val
  output :xu1_lq_ex2_stq_itag, width: 7
  output :xu1_lq_ex2_stq_size, width: 4
  output :xu1_lq_ex3_illeg_lswx
  output :xu1_lq_ex3_strg_noop
  output :xu1_lq_ex2_stq_dvc1_cmp, width: 8
  output :xu1_lq_ex2_stq_dvc2_cmp, width: 8
  output :xu1_iu_execute_vld
  output :xu1_iu_itag, width: 7
  output :xu_iu_ucode_xer_val
  output :xu_iu_ucode_xer, width: 7
  output :xu1_rv_ex2_s1_abort
  output :xu1_rv_ex2_s2_abort
  output :xu1_rv_ex2_s3_abort
  input :gpr_xu1_ex1_r1d, width: 64
  input :gpr_xu1_ex1_r2d, width: 64
  input :xer_xu1_ex1_r3d, width: 10
  input :cr_xu1_ex1_r3d, width: 4
  input :xu0_xu1_ex2_abort
  input :xu0_xu1_ex6_abort
  input :lq_xu_ex5_abort
  input :xu0_xu1_ex2_rt, width: 64
  input :xu0_xu1_ex3_rt, width: 64
  input :xu0_xu1_ex4_rt, width: 64
  input :xu0_xu1_ex5_rt, width: 64
  input :xu0_xu1_ex6_rt, width: 64
  input :xu0_xu1_ex7_rt, width: 64
  input :xu0_xu1_ex8_rt, width: 64
  input :xu0_xu1_ex6_lq_rt, width: 64
  input :xu0_xu1_ex7_lq_rt, width: 64
  input :xu0_xu1_ex8_lq_rt, width: 64
  input :lq_xu_ex5_rt, width: 64
  input :lq_xu_rel_rt, width: 64
  input :lq_xu_rel_act
  input :lq_xu_ex5_cr, width: 4
  input :xu0_xu1_ex3_cr, width: 4
  input :xu0_xu1_ex4_cr, width: 4
  input :xu0_xu1_ex6_cr, width: 4
  input :xu0_xu1_ex3_xer, width: 10
  input :xu0_xu1_ex4_xer, width: 10
  input :xu0_xu1_ex6_xer, width: 10
  output :xu1_xu0_ex3_act
  output :xu1_xu0_ex2_abort
  output :xu1_lq_ex3_abort
  output :xu1_xu0_ex2_rt, width: 64
  output :xu1_xu0_ex3_rt, width: 64
  output :xu1_xu0_ex4_rt, width: 64
  output :xu1_xu0_ex5_rt, width: 64
  output :xu1_lq_ex3_rt, width: 64
  output :xu1_xu0_ex3_cr, width: 4
  output :xu1_xu0_ex3_xer, width: 10
  output :xu1_gpr_ex3_we
  output :xu1_gpr_ex3_wa, width: 6
  output :xu1_gpr_ex3_wd, width: 74
  output :xu1_xer_ex3_we
  output :xu1_xer_ex3_wa, width: 4
  output :xu1_xer_ex3_w0d, width: 10
  output :xu1_cr_ex3_we
  output :xu1_cr_ex3_wa, width: 5
  output :xu1_cr_ex3_w0d, width: 4
  input :pc_xu_ram_active
  input :spr_dvc1_t0, width: 64
  input :spr_dvc2_t0, width: 64
  input :pc_xu_debug_mux_ctrls, width: 11
  input :xu1_debug_bus_in, width: 32
  output :xu1_debug_bus_out, width: 32
  input :xu1_coretrace_ctrls_in, width: 4
  output :xu1_coretrace_ctrls_out, width: 4

  wire :siv, width: 3
  wire :sov, width: 3
  wire :byp_dec_ex2_abort
  wire :dec_byp_ex0_act
  wire :dec_byp_ex1_imm, width: 64
  wire :dec_byp_ex1_instr, width: 2
  wire :dec_byp_ex0_rs2_sel_imm
  wire :dec_byp_ex0_rs1_sel_zero
  wire :dec_byp_ex2_tid
  wire :dec_byp_ex2_dvc_mask, width: 8
  wire :dec_alu_ex1_act
  wire :dec_alu_ex1_instr, width: 32
  wire :dec_alu_ex1_sel_isel
  wire :dec_alu_ex1_add_rs1_inv, width: 8
  wire :dec_alu_ex2_add_ci_sel, width: 2
  wire :dec_alu_ex1_sel_trap
  wire :dec_alu_ex1_sel_cmpl
  wire :dec_alu_ex1_sel_cmp
  wire :dec_alu_ex1_msb_64b_sel
  wire :dec_alu_ex1_xer_ov_en
  wire :dec_alu_ex1_xer_ca_en
  wire :alu_byp_ex2_add_rt, width: 64
  wire :alu_byp_ex3_rt, width: 64
  wire :alu_byp_ex3_cr, width: 4
  wire :alu_byp_ex3_xer, width: 10
  wire :byp_alu_ex2_rs1, width: 64
  wire :byp_alu_ex2_rs2, width: 64
  wire :byp_alu_ex2_cr_bit
  wire :byp_alu_ex2_xer, width: 10
  wire :byp_dec_ex2_xer, width: 7
  wire :alu_scan_in
  wire :alu_scan_out
  wire :byp_scan_in
  wire :byp_scan_out
  wire :dec_scan_in
  wire :dec_scan_out

  instance :alu, XuAlu
  port :clk => [:alu, :clk]
  port :rst => [:alu, :rst]
  port :vdd => [:alu, :vdd]
  port :gnd => [:alu, :gnd]
  port :d_mode_dc => [:alu, :d_mode_dc]
  port :delay_lclkr_dc => [:alu, :delay_lclkr_dc]
  port :mpw1_dc_b => [:alu, :mpw1_dc_b]
  port :mpw2_dc_b => [:alu, :mpw2_dc_b]
  port :func_sl_force => [:alu, :func_sl_force]
  port :func_sl_thold_0_b => [:alu, :func_sl_thold_0_b]
  port :sg_0 => [:alu, :sg_0]
  port :alu_scan_in => [:alu, :scan_in]
  port [:alu, :scan_out] => :alu_scan_out
  port :dec_alu_ex1_act => [:alu, :dec_alu_ex1_act]
  port :dec_alu_ex1_instr => [:alu, :dec_alu_ex1_instr]
  port :dec_alu_ex1_sel_isel => [:alu, :dec_alu_ex1_sel_isel]
  port :dec_alu_ex1_add_rs1_inv => [:alu, :dec_alu_ex1_add_rs1_inv]
  port :dec_alu_ex2_add_ci_sel => [:alu, :dec_alu_ex2_add_ci_sel]
  port :dec_alu_ex1_sel_trap => [:alu, :dec_alu_ex1_sel_trap]
  port :dec_alu_ex1_sel_cmpl => [:alu, :dec_alu_ex1_sel_cmpl]
  port :dec_alu_ex1_sel_cmp => [:alu, :dec_alu_ex1_sel_cmp]
  port :dec_alu_ex1_msb_64b_sel => [:alu, :dec_alu_ex1_msb_64b_sel]
  port :dec_alu_ex1_xer_ov_en => [:alu, :dec_alu_ex1_xer_ov_en]
  port :dec_alu_ex1_xer_ca_en => [:alu, :dec_alu_ex1_xer_ca_en]
  port :byp_alu_ex2_rs1 => [:alu, :byp_alu_ex2_rs1]
  port :byp_alu_ex2_rs2 => [:alu, :byp_alu_ex2_rs2]
  port :byp_alu_ex2_cr_bit => [:alu, :byp_alu_ex2_cr_bit]
  port :byp_alu_ex2_xer => [:alu, :byp_alu_ex2_xer]
  port [:alu, :alu_byp_ex2_add_rt] => :alu_byp_ex2_add_rt
  port [:alu, :alu_byp_ex3_rt] => :alu_byp_ex3_rt
  port [:alu, :alu_byp_ex3_cr] => :alu_byp_ex3_cr
  port [:alu, :alu_byp_ex3_xer] => :alu_byp_ex3_xer

  instance :byp, Xu1Byp
  port :vdd => [:byp, :vdd]
  port :gnd => [:byp, :gnd]
  port :clk => [:byp, :clk]
  port :rst => [:byp, :rst]
  port :d_mode_dc => [:byp, :d_mode_dc]
  port :delay_lclkr_dc => [:byp, :delay_lclkr_dc]
  port :mpw1_dc_b => [:byp, :mpw1_dc_b]
  port :mpw2_dc_b => [:byp, :mpw2_dc_b]
  port :func_sl_force => [:byp, :func_sl_force]
  port :func_sl_thold_0_b => [:byp, :func_sl_thold_0_b]
  port :sg_0 => [:byp, :sg_0]
  port :byp_scan_in => [:byp, :scan_in]
  port [:byp, :scan_out] => :byp_scan_out
  port :dec_byp_ex0_act => [:byp, :dec_byp_ex0_act]
  port :xu0_xu1_ex3_act => [:byp, :xu0_xu1_ex3_act]
  port :lq_xu_ex5_act => [:byp, :lq_xu_ex5_act]
  port :dec_byp_ex1_imm => [:byp, :dec_byp_ex1_imm]
  port :dec_byp_ex2_tid => [:byp, :dec_byp_ex2_tid]
  port :dec_byp_ex2_dvc_mask => [:byp, :dec_byp_ex2_dvc_mask]
  port :dec_byp_ex1_instr => [:byp, :dec_byp_ex1_instr]
  port :dec_byp_ex0_rs2_sel_imm => [:byp, :dec_byp_ex0_rs2_sel_imm]
  port :dec_byp_ex0_rs1_sel_zero => [:byp, :dec_byp_ex0_rs1_sel_zero]
  port :rv_xu1_s1_v => [:byp, :rv_xu1_s1_v]
  port :rv_xu1_s2_v => [:byp, :rv_xu1_s2_v]
  port :rv_xu1_s3_v => [:byp, :rv_xu1_s3_v]
  port :rv_xu1_s1_fxu0_sel => [:byp, :rv_xu1_s1_fxu0_sel]
  port :rv_xu1_s2_fxu0_sel => [:byp, :rv_xu1_s2_fxu0_sel]
  port :rv_xu1_s3_fxu0_sel => [:byp, :rv_xu1_s3_fxu0_sel]
  port :rv_xu1_s1_fxu1_sel => [:byp, :rv_xu1_s1_fxu1_sel]
  port :rv_xu1_s2_fxu1_sel => [:byp, :rv_xu1_s2_fxu1_sel]
  port :rv_xu1_s3_fxu1_sel => [:byp, :rv_xu1_s3_fxu1_sel]
  port :rv_xu1_s1_lq_sel => [:byp, :rv_xu1_s1_lq_sel]
  port :rv_xu1_s2_lq_sel => [:byp, :rv_xu1_s2_lq_sel]
  port :rv_xu1_s3_lq_sel => [:byp, :rv_xu1_s3_lq_sel]
  port :rv_xu1_s1_rel_sel => [:byp, :rv_xu1_s1_rel_sel]
  port :rv_xu1_s2_rel_sel => [:byp, :rv_xu1_s2_rel_sel]
  port :gpr_xu1_ex1_r1d => [:byp, :gpr_xu1_ex1_r1d]
  port :gpr_xu1_ex1_r2d => [:byp, :gpr_xu1_ex1_r2d]
  port :xer_xu1_ex1_r3d => [:byp, :xer_xu1_ex1_r3d]
  port :cr_xu1_ex1_r3d => [:byp, :cr_xu1_ex1_r3d]
  port :xu0_xu1_ex2_abort => [:byp, :xu0_xu1_ex2_abort]
  port :xu0_xu1_ex6_abort => [:byp, :xu0_xu1_ex6_abort]
  port :xu0_xu1_ex2_rt => [:byp, :xu0_xu1_ex2_rt]
  port :xu0_xu1_ex3_rt => [:byp, :xu0_xu1_ex3_rt]
  port :xu0_xu1_ex4_rt => [:byp, :xu0_xu1_ex4_rt]
  port :xu0_xu1_ex5_rt => [:byp, :xu0_xu1_ex5_rt]
  port :xu0_xu1_ex6_rt => [:byp, :xu0_xu1_ex6_rt]
  port :xu0_xu1_ex7_rt => [:byp, :xu0_xu1_ex7_rt]
  port :xu0_xu1_ex8_rt => [:byp, :xu0_xu1_ex8_rt]
  port :xu0_xu1_ex6_lq_rt => [:byp, :xu0_xu1_ex6_lq_rt]
  port :xu0_xu1_ex7_lq_rt => [:byp, :xu0_xu1_ex7_lq_rt]
  port :xu0_xu1_ex8_lq_rt => [:byp, :xu0_xu1_ex8_lq_rt]
  port :lq_xu_ex5_abort => [:byp, :lq_xu_ex5_abort]
  port :lq_xu_ex5_rt => [:byp, :lq_xu_ex5_rt]
  port :lq_xu_rel_rt => [:byp, :lq_xu_rel_rt]
  port :lq_xu_rel_act => [:byp, :lq_xu_rel_act]
  port :lq_xu_ex5_cr => [:byp, :lq_xu_ex5_cr]
  port :xu0_xu1_ex3_cr => [:byp, :xu0_xu1_ex3_cr]
  port :xu0_xu1_ex4_cr => [:byp, :xu0_xu1_ex4_cr]
  port :xu0_xu1_ex6_cr => [:byp, :xu0_xu1_ex6_cr]
  port :xu0_xu1_ex3_xer => [:byp, :xu0_xu1_ex3_xer]
  port :xu0_xu1_ex4_xer => [:byp, :xu0_xu1_ex4_xer]
  port :xu0_xu1_ex6_xer => [:byp, :xu0_xu1_ex6_xer]
  port :alu_byp_ex2_add_rt => [:byp, :alu_byp_ex2_add_rt]
  port :alu_byp_ex3_rt => [:byp, :alu_byp_ex3_rt]
  port :alu_byp_ex3_cr => [:byp, :alu_byp_ex3_cr]
  port :alu_byp_ex3_xer => [:byp, :alu_byp_ex3_xer]
  port [:byp, :xu1_xu0_ex2_abort] => :xu1_xu0_ex2_abort
  port [:byp, :xu1_lq_ex3_abort] => :xu1_lq_ex3_abort
  port [:byp, :xu1_xu0_ex2_rt] => :xu1_xu0_ex2_rt
  port [:byp, :xu1_xu0_ex3_rt] => :xu1_xu0_ex3_rt
  port [:byp, :xu1_xu0_ex4_rt] => :xu1_xu0_ex4_rt
  port [:byp, :xu1_xu0_ex5_rt] => :xu1_xu0_ex5_rt
  port [:byp, :xu1_lq_ex3_rt] => :xu1_lq_ex3_rt
  port [:byp, :xu1_pc_ram_data] => :xu1_pc_ram_data
  port [:byp, :xu1_xu0_ex3_cr] => :xu1_xu0_ex3_cr
  port [:byp, :xu1_xu0_ex3_xer] => :xu1_xu0_ex3_xer
  port [:byp, :byp_alu_ex2_rs1] => :byp_alu_ex2_rs1
  port [:byp, :byp_alu_ex2_rs2] => :byp_alu_ex2_rs2
  port [:byp, :byp_alu_ex2_cr_bit] => :byp_alu_ex2_cr_bit
  port [:byp, :byp_alu_ex2_xer] => :byp_alu_ex2_xer
  port [:byp, :byp_dec_ex2_xer] => :byp_dec_ex2_xer
  port [:byp, :xu_iu_ucode_xer] => :xu_iu_ucode_xer
  port [:byp, :xu1_rv_ex2_s1_abort] => :xu1_rv_ex2_s1_abort
  port [:byp, :xu1_rv_ex2_s2_abort] => :xu1_rv_ex2_s2_abort
  port [:byp, :xu1_rv_ex2_s3_abort] => :xu1_rv_ex2_s3_abort
  port [:byp, :byp_dec_ex2_abort] => :byp_dec_ex2_abort
  port [:byp, :xu1_gpr_ex3_wd] => :xu1_gpr_ex3_wd
  port [:byp, :xu1_xer_ex3_w0d] => :xu1_xer_ex3_w0d
  port [:byp, :xu1_cr_ex3_w0d] => :xu1_cr_ex3_w0d
  port [:byp, :xu1_lq_ex2_stq_dvc1_cmp] => :xu1_lq_ex2_stq_dvc1_cmp
  port [:byp, :xu1_lq_ex2_stq_dvc2_cmp] => :xu1_lq_ex2_stq_dvc2_cmp
  port :spr_dvc1_t0 => [:byp, :spr_dvc1_t0]
  port :spr_dvc2_t0 => [:byp, :spr_dvc2_t0]

  instance :dec, Xu1Dec
  port :vdd => [:dec, :vdd]
  port :gnd => [:dec, :gnd]
  port :clk => [:dec, :clk]
  port :rst => [:dec, :rst]
  port :d_mode_dc => [:dec, :d_mode_dc]
  port :delay_lclkr_dc => [:dec, :delay_lclkr_dc]
  port :mpw1_dc_b => [:dec, :mpw1_dc_b]
  port :mpw2_dc_b => [:dec, :mpw2_dc_b]
  port :func_sl_force => [:dec, :func_sl_force]
  port :func_sl_thold_0_b => [:dec, :func_sl_thold_0_b]
  port :sg_0 => [:dec, :sg_0]
  port :dec_scan_in => [:dec, :scan_in]
  port [:dec, :scan_out] => :dec_scan_out
  port :spr_msr_cm => [:dec, :spr_msr_cm]
  port :cp_flush => [:dec, :cp_flush]
  port :rv_xu1_vld => [:dec, :rv_xu1_vld]
  port :rv_xu1_ex0_instr => [:dec, :rv_xu1_ex0_instr]
  port :rv_xu1_ex0_itag => [:dec, :rv_xu1_ex0_itag]
  port :rv_xu1_ex0_isstore => [:dec, :rv_xu1_ex0_isstore]
  port :rv_xu1_ex0_ucode => [:dec, :rv_xu1_ex0_ucode]
  port :rv_xu1_ex0_t1_v => [:dec, :rv_xu1_ex0_t1_v]
  port :rv_xu1_ex0_t1_p => [:dec, :rv_xu1_ex0_t1_p]
  port :rv_xu1_ex0_t2_v => [:dec, :rv_xu1_ex0_t2_v]
  port :rv_xu1_ex0_t2_p => [:dec, :rv_xu1_ex0_t2_p]
  port :rv_xu1_ex0_t3_v => [:dec, :rv_xu1_ex0_t3_v]
  port :rv_xu1_ex0_t3_p => [:dec, :rv_xu1_ex0_t3_p]
  port :rv_xu1_ex0_s1_v => [:dec, :rv_xu1_ex0_s1_v]
  port :rv_xu1_ex0_s3_t => [:dec, :rv_xu1_ex0_s3_t]
  port :rv_xu1_ex0_spec_flush => [:dec, :rv_xu1_ex0_spec_flush]
  port :rv_xu1_ex1_spec_flush => [:dec, :rv_xu1_ex1_spec_flush]
  port :rv_xu1_ex2_spec_flush => [:dec, :rv_xu1_ex2_spec_flush]
  port [:dec, :xu1_lq_ex2_stq_val] => :xu1_lq_ex2_stq_val
  port [:dec, :xu1_lq_ex2_stq_itag] => :xu1_lq_ex2_stq_itag
  port [:dec, :xu1_lq_ex2_stq_size] => :xu1_lq_ex2_stq_size
  port [:dec, :xu1_lq_ex3_illeg_lswx] => :xu1_lq_ex3_illeg_lswx
  port [:dec, :xu1_lq_ex3_strg_noop] => :xu1_lq_ex3_strg_noop
  port [:dec, :xu1_iu_execute_vld] => :xu1_iu_execute_vld
  port [:dec, :xu1_iu_itag] => :xu1_iu_itag
  port [:dec, :xu1_pc_ram_done] => :xu1_pc_ram_done
  port [:dec, :xu_iu_ucode_xer_val] => :xu_iu_ucode_xer_val
  port [:dec, :dec_alu_ex1_act] => :dec_alu_ex1_act
  port [:dec, :dec_alu_ex1_instr] => :dec_alu_ex1_instr
  port [:dec, :dec_alu_ex1_sel_isel] => :dec_alu_ex1_sel_isel
  port [:dec, :dec_alu_ex1_add_rs1_inv] => :dec_alu_ex1_add_rs1_inv
  port [:dec, :dec_alu_ex2_add_ci_sel] => :dec_alu_ex2_add_ci_sel
  port [:dec, :dec_alu_ex1_sel_trap] => :dec_alu_ex1_sel_trap
  port [:dec, :dec_alu_ex1_sel_cmpl] => :dec_alu_ex1_sel_cmpl
  port [:dec, :dec_alu_ex1_sel_cmp] => :dec_alu_ex1_sel_cmp
  port [:dec, :dec_alu_ex1_msb_64b_sel] => :dec_alu_ex1_msb_64b_sel
  port [:dec, :dec_alu_ex1_xer_ov_en] => :dec_alu_ex1_xer_ov_en
  port [:dec, :dec_alu_ex1_xer_ca_en] => :dec_alu_ex1_xer_ca_en
  port [:dec, :xu1_xu0_ex3_act] => :xu1_xu0_ex3_act
  port :byp_dec_ex2_abort => [:dec, :byp_dec_ex2_abort]
  port [:dec, :dec_byp_ex0_act] => :dec_byp_ex0_act
  port [:dec, :dec_byp_ex1_imm] => :dec_byp_ex1_imm
  port [:dec, :dec_byp_ex1_instr] => :dec_byp_ex1_instr
  port [:dec, :dec_byp_ex0_rs2_sel_imm] => :dec_byp_ex0_rs2_sel_imm
  port [:dec, :dec_byp_ex0_rs1_sel_zero] => :dec_byp_ex0_rs1_sel_zero
  port [:dec, :dec_byp_ex2_tid] => :dec_byp_ex2_tid
  port [:dec, :dec_byp_ex2_dvc_mask] => :dec_byp_ex2_dvc_mask
  port :byp_dec_ex2_xer => [:dec, :byp_dec_ex2_xer]
  port [:dec, :xu1_gpr_ex3_we] => :xu1_gpr_ex3_we
  port [:dec, :xu1_gpr_ex3_wa] => :xu1_gpr_ex3_wa
  port [:dec, :xu1_xer_ex3_we] => :xu1_xer_ex3_we
  port [:dec, :xu1_xer_ex3_wa] => :xu1_xer_ex3_wa
  port [:dec, :xu1_cr_ex3_we] => :xu1_cr_ex3_we
  port [:dec, :xu1_cr_ex3_wa] => :xu1_cr_ex3_wa
  port :pc_xu_ram_active => [:dec, :pc_xu_ram_active]

  behavior do
    xu1_debug_bus_out <= xu1_debug_bus_in
    xu1_coretrace_ctrls_out <= xu1_coretrace_ctrls_in
    siv <= cat(cat(byp_scan_out, dec_scan_out), scan_in)
    scan_out <= alu_scan_out
    alu_scan_in <= byp_scan_out
    byp_scan_in <= dec_scan_out
    dec_scan_in <= scan_in
    sov <= cat(alu_scan_out, byp_scan_out, dec_scan_out)
  end
end
