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
# //  Description:  FXU Decode
# //
# //*****************************************************************************

# dev/verilog/work/xu1_dec.v:37 (fixed configuration)
class Xu1Dec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu1_dec"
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
  input :spr_msr_cm
  input :cp_flush
  input :rv_xu1_vld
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
  output :xu1_lq_ex2_stq_val
  output :xu1_lq_ex2_stq_itag, width: 7
  output :xu1_lq_ex2_stq_size, width: 4
  output :xu1_lq_ex3_illeg_lswx
  output :xu1_lq_ex3_strg_noop
  output :xu1_iu_execute_vld
  output :xu1_iu_itag, width: 7
  output :xu1_pc_ram_done
  output :xu_iu_ucode_xer_val
  output :dec_alu_ex1_act
  output :dec_alu_ex1_instr, width: 32
  output :dec_alu_ex1_sel_isel
  output :dec_alu_ex1_add_rs1_inv, width: 8
  output :dec_alu_ex2_add_ci_sel, width: 2
  output :dec_alu_ex1_sel_trap
  output :dec_alu_ex1_sel_cmpl
  output :dec_alu_ex1_sel_cmp
  output :dec_alu_ex1_msb_64b_sel
  output :dec_alu_ex1_xer_ov_en
  output :dec_alu_ex1_xer_ca_en
  output :xu1_xu0_ex3_act
  input :byp_dec_ex2_abort
  output :dec_byp_ex2_val
  output :dec_byp_ex0_act
  output :dec_byp_ex1_imm, width: 64
  output :dec_byp_ex1_instr, width: 2
  output :dec_byp_ex0_rs2_sel_imm
  output :dec_byp_ex0_rs1_sel_zero
  output :dec_byp_ex2_tid
  output :dec_byp_ex2_dvc_mask, width: 8
  input :byp_dec_ex2_xer, width: 7
  output :xu1_gpr_ex3_we
  output :xu1_gpr_ex3_wa, width: 6
  output :xu1_xer_ex3_we
  output :xu1_xer_ex3_wa, width: 4
  output :xu1_cr_ex3_we
  output :xu1_cr_ex3_wa, width: 5
  input :pc_xu_ram_active

  wire :exx_act_q, width: 3
  wire :exx_act_d, width: 3
  wire :ex1_s3_type_q, width: 3
  wire :ex1_t1_v_q
  wire :ex1_t2_v_q
  wire :ex1_t3_v_q
  wire :ex1_t1_p_q, width: 6
  wire :ex1_t2_p_q, width: 4
  wire :ex1_t3_p_q, width: 5
  wire :ex1_instr_q, width: 32
  wire :ex1_ucode_q
  wire :ex1_itag_q, width: 7
  wire :ex2_add_ci_sel_q, width: 2
  wire :ex1_add_ci_sel, width: 2
  wire :ex2_itag_q, width: 7
  wire :ex2_t1_p_q, width: 6
  wire :ex2_t2_p_q, width: 4
  wire :ex2_t3_p_q, width: 5
  wire :ex2_instr_q, width: 15
  wire :ex2_gpr_we_q
  wire :ex1_gpr_we
  wire :ex2_xer_we_q
  wire :ex1_xer_we
  wire :ex2_cr_we_q
  wire :ex1_cr_we
  wire :ex2_opsize_q, width: 4
  wire :ex1_opsize, width: 4
  wire :ex2_is_lswx_q
  wire :ex2_is_stswx_q
  wire :ex3_t1_p_q, width: 6
  wire :ex3_t2_p_q, width: 4
  wire :ex3_t3_p_q, width: 5
  wire :ex3_itag_q, width: 7
  wire :ex3_gpr_we_q
  wire :ex2_gpr_we
  wire :ex3_xer_we_q
  wire :ex2_xer_we
  wire :ex3_cr_we_q
  wire :ex2_cr_we
  wire :ex3_illeg_lswx_q
  wire :ex2_illeg_lswx
  wire :ex3_strg_noop_q
  wire :ex2_strg_noop
  wire :cp_flush_q
  wire :ex0_val_q
  wire :rv2_val
  wire :ex1_val_q
  wire :ex0_val
  wire :ex2_val_q
  wire :ex1_val
  wire :ex3_val_q
  wire :ex2_val
  wire :ex2_stq_val_q
  wire :ex1_stq_val
  wire :ex2_xer_val_q
  wire :ex1_xer_val
  wire :msr_cm_q
  wire :ex3_ram_active_q
  wire :ex3_ram_active_d
  wire :ex2_dvc_mask_q, width: 8
  wire :siv, width: 156
  wire :sov, width: 156
  wire :exx_act, width: 4
  wire :ex1_add_rs1_inv
  wire :ex1_any_trap
  wire :ex1_any_cmpl
  wire :ex1_any_cmp
  wire :ex1_alu_cmp
  wire :ex1_any_tw
  wire :ex1_any_td
  wire :ex1_force_64b_cmp
  wire :ex1_force_32b_cmp
  wire :ex0_use_imm
  wire :ex1_imm_size
  wire :ex1_imm_signext
  wire :ex1_shift_imm
  wire :ex1_zero_imm
  wire :ex1_ones_imm
  wire :ex1_16b_imm, width: 16
  wire :ex1_extd_imm, width: 26
  wire :ex1_shifted_imm, width: 64
  wire :ex1_any_store
  wire :ex1_drop_preissue
  wire :ex2_stq_val
  wire :ex3_val
  wire :ex3_valid
  wire :ex2_valid
  wire :ex2_num_bytes, width: 8
  wire :ex2_num_bytes_plus3, width: 8
  wire :ex2_num_regs, width: 6
  wire :ex2_lower_bnd, width: 6
  wire :ex2_upper_bnd, width: 6
  wire :ex2_upper_bnd_wrap, width: 6
  wire :ex2_range_wrap
  wire :ex2_ra_in_rng_nowrap
  wire :ex2_ra_in_rng_wrap
  wire :ex2_ra_in_rng
  wire :ex2_rb_in_rng_nowrap
  wire :ex2_rb_in_rng_wrap
  wire :ex2_rb_in_rng
  wire :ex2_ra_eq_rt
  wire :ex2_rb_eq_rt
  wire :ex1_dvc_mask, width: 8
  wire :ex0_opcode_is_31
  wire :ex0_is_addi
  wire :ex0_is_addic
  wire :ex0_is_addicr
  wire :ex0_is_addme
  wire :ex0_is_addis
  wire :ex0_is_addze
  wire :ex0_is_andir
  wire :ex0_is_andisr
  wire :ex0_is_cmpi
  wire :ex0_is_cmpli
  wire :ex0_is_neg
  wire :ex0_is_ori
  wire :ex0_is_oris
  wire :ex0_is_subfic
  wire :ex0_is_subfze
  wire :ex0_is_twi
  wire :ex0_is_tdi
  wire :ex0_is_xori
  wire :ex0_is_xoris
  wire :ex0_is_subfme
  wire :ex1_opcode_is_62
  wire :ex1_opcode_is_31
  wire :ex1_is_adde
  wire :ex1_is_addi
  wire :ex1_is_addic
  wire :ex1_is_addicr
  wire :ex1_is_addis
  wire :ex1_is_addme
  wire :ex1_is_addze
  wire :ex1_is_andir
  wire :ex1_is_andisr
  wire :ex1_is_cmp
  wire :ex1_is_cmpi
  wire :ex1_is_cmpl
  wire :ex1_is_cmpli
  wire :ex1_is_icswepx
  wire :ex1_is_icswx
  wire :ex1_is_lswx
  wire :ex1_is_neg
  wire :ex1_is_ori
  wire :ex1_is_oris
  wire :ex1_is_stb
  wire :ex1_is_stbepx
  wire :ex1_is_stbcrx
  wire :ex1_is_stbu
  wire :ex1_is_stbux
  wire :ex1_is_stbx
  wire :ex1_is_std
  wire :ex1_is_stdbrx
  wire :ex1_is_stdcrx
  wire :ex1_is_stdepx
  wire :ex1_is_stdu
  wire :ex1_is_stdux
  wire :ex1_is_stdx
  wire :ex1_is_sth
  wire :ex1_is_sthbrx
  wire :ex1_is_sthcrx
  wire :ex1_is_sthepx
  wire :ex1_is_sthu
  wire :ex1_is_sthux
  wire :ex1_is_sthx
  wire :ex1_is_stmw
  wire :ex1_is_stswi
  wire :ex1_is_stswx
  wire :ex1_is_stw
  wire :ex1_is_stwbrx
  wire :ex1_is_stwcrx
  wire :ex1_is_stwepx
  wire :ex1_is_stwu
  wire :ex1_is_stwux
  wire :ex1_is_stwx
  wire :ex1_is_subf
  wire :ex1_is_subfc
  wire :ex1_is_subfe
  wire :ex1_is_subfic
  wire :ex1_is_subfme
  wire :ex1_is_subfze
  wire :ex1_is_td
  wire :ex1_is_tdi
  wire :ex1_is_tw
  wire :ex1_is_twi
  wire :ex1_is_xori
  wire :ex1_is_xoris
  wire :ex1_is_isel
  wire :ex1_is_add
  wire :ex1_is_addc
  wire :ex1_is_srad
  wire :ex1_is_sradi
  wire :ex1_is_sraw
  wire :ex1_is_srawi
  wire :ex1_is_mfdp
  wire :ex1_is_mfdpx
  wire :unused
  wire :exx_act_latch_act
  wire :exx_act_latch_scin, width: 3
  wire :exx_act_latch_scout, width: 3
  wire :ex1_s3_type_latch_act
  wire :ex1_s3_type_latch_scin, width: 3
  wire :ex1_s3_type_latch_scout, width: 3
  wire :ex1_t1_v_latch_act
  wire :ex1_t1_v_latch_scin
  wire :ex1_t1_v_latch_scout
  wire :ex1_t2_v_latch_act
  wire :ex1_t2_v_latch_scin
  wire :ex1_t2_v_latch_scout
  wire :ex1_t3_v_latch_act
  wire :ex1_t3_v_latch_scin
  wire :ex1_t3_v_latch_scout
  wire :ex1_t1_p_latch_act
  wire :ex1_t1_p_latch_scin, width: 6
  wire :ex1_t1_p_latch_scout, width: 6
  wire :ex1_t2_p_latch_act
  wire :ex1_t2_p_latch_scin, width: 4
  wire :ex1_t2_p_latch_din, width: 4
  wire :ex1_t2_p_latch_scout, width: 4
  wire :ex1_t3_p_latch_act
  wire :ex1_t3_p_latch_scin, width: 5
  wire :ex1_t3_p_latch_din, width: 5
  wire :ex1_t3_p_latch_scout, width: 5
  wire :ex1_instr_latch_act
  wire :ex1_instr_latch_scin, width: 32
  wire :ex1_instr_latch_scout, width: 32
  wire :ex1_ucode_latch_act
  wire :ex1_ucode_latch_scin
  wire :ex1_ucode_latch_scout
  wire :ex1_itag_latch_act
  wire :ex1_itag_latch_scin, width: 7
  wire :ex1_itag_latch_scout, width: 7
  wire :ex2_add_ci_sel_latch_act
  wire :ex2_add_ci_sel_latch_scin, width: 2
  wire :ex2_add_ci_sel_latch_scout, width: 2
  wire :ex2_itag_latch_act
  wire :ex2_itag_latch_scin, width: 7
  wire :ex2_itag_latch_scout, width: 7
  wire :ex2_t1_p_latch_act
  wire :ex2_t1_p_latch_scin, width: 6
  wire :ex2_t1_p_latch_scout, width: 6
  wire :ex2_t2_p_latch_act
  wire :ex2_t2_p_latch_scin, width: 4
  wire :ex2_t2_p_latch_scout, width: 4
  wire :ex2_t3_p_latch_act
  wire :ex2_t3_p_latch_scin, width: 5
  wire :ex2_t3_p_latch_scout, width: 5
  wire :ex2_instr_latch_act
  wire :ex2_instr_latch_scin, width: 15
  wire :ex2_instr_latch_din, width: 15
  wire :ex2_instr_latch_scout, width: 15
  wire :ex2_gpr_we_latch_act
  wire :ex2_gpr_we_latch_scin
  wire :ex2_gpr_we_latch_scout
  wire :ex2_xer_we_latch_act
  wire :ex2_xer_we_latch_scin
  wire :ex2_xer_we_latch_scout
  wire :ex2_cr_we_latch_act
  wire :ex2_cr_we_latch_scin
  wire :ex2_cr_we_latch_scout
  wire :ex2_opsize_latch_act
  wire :ex2_opsize_latch_scin, width: 4
  wire :ex2_opsize_latch_scout, width: 4
  wire :ex2_is_lswx_latch_act
  wire :ex2_is_lswx_latch_scin
  wire :ex2_is_lswx_latch_scout
  wire :ex2_is_stswx_latch_act
  wire :ex2_is_stswx_latch_scin
  wire :ex2_is_stswx_latch_scout
  wire :ex3_t1_p_latch_act
  wire :ex3_t1_p_latch_scin, width: 6
  wire :ex3_t1_p_latch_scout, width: 6
  wire :ex3_t2_p_latch_act
  wire :ex3_t2_p_latch_scin, width: 4
  wire :ex3_t2_p_latch_scout, width: 4
  wire :ex3_t3_p_latch_act
  wire :ex3_t3_p_latch_scin, width: 5
  wire :ex3_t3_p_latch_scout, width: 5
  wire :ex3_itag_latch_act
  wire :ex3_itag_latch_scin, width: 7
  wire :ex3_itag_latch_scout, width: 7
  wire :ex3_gpr_we_latch_act
  wire :ex3_gpr_we_latch_scin
  wire :ex3_gpr_we_latch_scout
  wire :ex3_xer_we_latch_act
  wire :ex3_xer_we_latch_scin
  wire :ex3_xer_we_latch_scout
  wire :ex3_cr_we_latch_act
  wire :ex3_cr_we_latch_scin
  wire :ex3_cr_we_latch_scout
  wire :ex3_illeg_lswx_latch_act
  wire :ex3_illeg_lswx_latch_scin
  wire :ex3_illeg_lswx_latch_scout
  wire :ex3_strg_noop_latch_act
  wire :ex3_strg_noop_latch_scin
  wire :ex3_strg_noop_latch_scout
  wire :cp_flush_latch_act
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :ex0_val_latch_act
  wire :ex0_val_latch_scin
  wire :ex0_val_latch_scout
  wire :ex1_val_latch_act
  wire :ex1_val_latch_scin
  wire :ex1_val_latch_scout
  wire :ex2_val_latch_act
  wire :ex2_val_latch_scin
  wire :ex2_val_latch_scout
  wire :ex3_val_latch_act
  wire :ex3_val_latch_scin
  wire :ex3_val_latch_scout
  wire :ex2_stq_val_latch_act
  wire :ex2_stq_val_latch_scin
  wire :ex2_stq_val_latch_scout
  wire :ex2_xer_val_latch_act
  wire :ex2_xer_val_latch_scin
  wire :ex2_xer_val_latch_scout
  wire :msr_cm_latch_act
  wire :msr_cm_latch_scin
  wire :msr_cm_latch_scout
  wire :ex3_ram_active_latch_act
  wire :ex3_ram_active_latch_scin
  wire :ex3_ram_active_latch_scout
  wire :ex2_dvc_mask_latch_act
  wire :ex2_dvc_mask_latch_scin, width: 8
  wire :ex2_dvc_mask_latch_scout, width: 8
  wire :exx_act_0_0
  wire :exx_act_1_1
  wire :exx_act_2_2
  wire :exx_act_3_3
  wire :ex1_add_ci_sel_0_0
  wire :ex1_add_ci_sel_1_1
  wire :ex1_opsize_0_0
  wire :ex1_opsize_1_1
  wire :ex1_opsize_2_2
  wire :ex1_opsize_3_3

  instance :exx_act_latch, TriRlmregP22
  port :vdd => [:exx_act_latch, :vd]
  port :gnd => [:exx_act_latch, :gd]
  port :clk => [:exx_act_latch, :clk]
  port :rst => [:exx_act_latch, :rst]
  port :exx_act_latch_act => [:exx_act_latch, :act]
  port :func_sl_force => [:exx_act_latch, :force_t]
  port :func_sl_thold_0_b => [:exx_act_latch, :thold_b]
  port :d_mode_dc => [:exx_act_latch, :d_mode]
  port :sg_0 => [:exx_act_latch, :sg]
  port :delay_lclkr_dc => [:exx_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:exx_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:exx_act_latch, :mpw2_b]
  port :exx_act_latch_scin => [:exx_act_latch, :scin]
  port :exx_act_d => [:exx_act_latch, :din]
  port [:exx_act_latch, :scout] => :exx_act_latch_scout
  port [:exx_act_latch, :dout] => :exx_act_q

  instance :ex1_s3_type_latch, TriRlmregP22
  port :vdd => [:ex1_s3_type_latch, :vd]
  port :gnd => [:ex1_s3_type_latch, :gd]
  port :clk => [:ex1_s3_type_latch, :clk]
  port :rst => [:ex1_s3_type_latch, :rst]
  port :ex1_s3_type_latch_act => [:ex1_s3_type_latch, :act]
  port :func_sl_force => [:ex1_s3_type_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s3_type_latch, :thold_b]
  port :d_mode_dc => [:ex1_s3_type_latch, :d_mode]
  port :sg_0 => [:ex1_s3_type_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s3_type_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s3_type_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s3_type_latch, :mpw2_b]
  port :ex1_s3_type_latch_scin => [:ex1_s3_type_latch, :scin]
  port :rv_xu1_ex0_s3_t => [:ex1_s3_type_latch, :din]
  port [:ex1_s3_type_latch, :scout] => :ex1_s3_type_latch_scout
  port [:ex1_s3_type_latch, :dout] => :ex1_s3_type_q

  instance :ex1_t1_v_latch, TriRlmlatchP
  port :vdd => [:ex1_t1_v_latch, :vd]
  port :gnd => [:ex1_t1_v_latch, :gd]
  port :clk => [:ex1_t1_v_latch, :clk]
  port :rst => [:ex1_t1_v_latch, :rst]
  port :ex1_t1_v_latch_act => [:ex1_t1_v_latch, :act]
  port :func_sl_force => [:ex1_t1_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t1_v_latch, :thold_b]
  port :d_mode_dc => [:ex1_t1_v_latch, :d_mode]
  port :sg_0 => [:ex1_t1_v_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t1_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t1_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t1_v_latch, :mpw2_b]
  port :ex1_t1_v_latch_scin => [:ex1_t1_v_latch, :scin]
  port :rv_xu1_ex0_t1_v => [:ex1_t1_v_latch, :din]
  port [:ex1_t1_v_latch, :scout] => :ex1_t1_v_latch_scout
  port [:ex1_t1_v_latch, :dout] => :ex1_t1_v_q

  instance :ex1_t2_v_latch, TriRlmlatchP
  port :vdd => [:ex1_t2_v_latch, :vd]
  port :gnd => [:ex1_t2_v_latch, :gd]
  port :clk => [:ex1_t2_v_latch, :clk]
  port :rst => [:ex1_t2_v_latch, :rst]
  port :ex1_t2_v_latch_act => [:ex1_t2_v_latch, :act]
  port :func_sl_force => [:ex1_t2_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t2_v_latch, :thold_b]
  port :d_mode_dc => [:ex1_t2_v_latch, :d_mode]
  port :sg_0 => [:ex1_t2_v_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t2_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t2_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t2_v_latch, :mpw2_b]
  port :ex1_t2_v_latch_scin => [:ex1_t2_v_latch, :scin]
  port :rv_xu1_ex0_t2_v => [:ex1_t2_v_latch, :din]
  port [:ex1_t2_v_latch, :scout] => :ex1_t2_v_latch_scout
  port [:ex1_t2_v_latch, :dout] => :ex1_t2_v_q

  instance :ex1_t3_v_latch, TriRlmlatchP
  port :vdd => [:ex1_t3_v_latch, :vd]
  port :gnd => [:ex1_t3_v_latch, :gd]
  port :clk => [:ex1_t3_v_latch, :clk]
  port :rst => [:ex1_t3_v_latch, :rst]
  port :ex1_t3_v_latch_act => [:ex1_t3_v_latch, :act]
  port :func_sl_force => [:ex1_t3_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t3_v_latch, :thold_b]
  port :d_mode_dc => [:ex1_t3_v_latch, :d_mode]
  port :sg_0 => [:ex1_t3_v_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t3_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t3_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t3_v_latch, :mpw2_b]
  port :ex1_t3_v_latch_scin => [:ex1_t3_v_latch, :scin]
  port :rv_xu1_ex0_t3_v => [:ex1_t3_v_latch, :din]
  port [:ex1_t3_v_latch, :scout] => :ex1_t3_v_latch_scout
  port [:ex1_t3_v_latch, :dout] => :ex1_t3_v_q

  instance :ex1_t1_p_latch, TriRlmregP3
  port :vdd => [:ex1_t1_p_latch, :vd]
  port :gnd => [:ex1_t1_p_latch, :gd]
  port :clk => [:ex1_t1_p_latch, :clk]
  port :rst => [:ex1_t1_p_latch, :rst]
  port :ex1_t1_p_latch_act => [:ex1_t1_p_latch, :act]
  port :func_sl_force => [:ex1_t1_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t1_p_latch, :thold_b]
  port :d_mode_dc => [:ex1_t1_p_latch, :d_mode]
  port :sg_0 => [:ex1_t1_p_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t1_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t1_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t1_p_latch, :mpw2_b]
  port :ex1_t1_p_latch_scin => [:ex1_t1_p_latch, :scin]
  port :rv_xu1_ex0_t1_p => [:ex1_t1_p_latch, :din]
  port [:ex1_t1_p_latch, :scout] => :ex1_t1_p_latch_scout
  port [:ex1_t1_p_latch, :dout] => :ex1_t1_p_q

  instance :ex1_t2_p_latch, TriRlmregP14
  port :vdd => [:ex1_t2_p_latch, :vd]
  port :gnd => [:ex1_t2_p_latch, :gd]
  port :clk => [:ex1_t2_p_latch, :clk]
  port :rst => [:ex1_t2_p_latch, :rst]
  port :ex1_t2_p_latch_act => [:ex1_t2_p_latch, :act]
  port :func_sl_force => [:ex1_t2_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t2_p_latch, :thold_b]
  port :d_mode_dc => [:ex1_t2_p_latch, :d_mode]
  port :sg_0 => [:ex1_t2_p_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t2_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t2_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t2_p_latch, :mpw2_b]
  port :ex1_t2_p_latch_scin => [:ex1_t2_p_latch, :scin]
  port :ex1_t2_p_latch_din => [:ex1_t2_p_latch, :din]
  port [:ex1_t2_p_latch, :scout] => :ex1_t2_p_latch_scout
  port [:ex1_t2_p_latch, :dout] => :ex1_t2_p_q

  instance :ex1_t3_p_latch, TriRlmregP19
  port :vdd => [:ex1_t3_p_latch, :vd]
  port :gnd => [:ex1_t3_p_latch, :gd]
  port :clk => [:ex1_t3_p_latch, :clk]
  port :rst => [:ex1_t3_p_latch, :rst]
  port :ex1_t3_p_latch_act => [:ex1_t3_p_latch, :act]
  port :func_sl_force => [:ex1_t3_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t3_p_latch, :thold_b]
  port :d_mode_dc => [:ex1_t3_p_latch, :d_mode]
  port :sg_0 => [:ex1_t3_p_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t3_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t3_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t3_p_latch, :mpw2_b]
  port :ex1_t3_p_latch_scin => [:ex1_t3_p_latch, :scin]
  port :ex1_t3_p_latch_din => [:ex1_t3_p_latch, :din]
  port [:ex1_t3_p_latch, :scout] => :ex1_t3_p_latch_scout
  port [:ex1_t3_p_latch, :dout] => :ex1_t3_p_q

  instance :ex1_instr_latch, TriRlmregP26
  port :vdd => [:ex1_instr_latch, :vd]
  port :gnd => [:ex1_instr_latch, :gd]
  port :clk => [:ex1_instr_latch, :clk]
  port :rst => [:ex1_instr_latch, :rst]
  port :ex1_instr_latch_act => [:ex1_instr_latch, :act]
  port :func_sl_force => [:ex1_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_instr_latch, :thold_b]
  port :d_mode_dc => [:ex1_instr_latch, :d_mode]
  port :sg_0 => [:ex1_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex1_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_instr_latch, :mpw2_b]
  port :ex1_instr_latch_scin => [:ex1_instr_latch, :scin]
  port :rv_xu1_ex0_instr => [:ex1_instr_latch, :din]
  port [:ex1_instr_latch, :scout] => :ex1_instr_latch_scout
  port [:ex1_instr_latch, :dout] => :ex1_instr_q

  instance :ex1_ucode_latch, TriRlmregP29
  port :vdd => [:ex1_ucode_latch, :vd]
  port :gnd => [:ex1_ucode_latch, :gd]
  port :clk => [:ex1_ucode_latch, :clk]
  port :rst => [:ex1_ucode_latch, :rst]
  port :ex1_ucode_latch_act => [:ex1_ucode_latch, :act]
  port :func_sl_force => [:ex1_ucode_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ucode_latch, :thold_b]
  port :d_mode_dc => [:ex1_ucode_latch, :d_mode]
  port :sg_0 => [:ex1_ucode_latch, :sg]
  port :delay_lclkr_dc => [:ex1_ucode_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_ucode_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_ucode_latch, :mpw2_b]
  port :ex1_ucode_latch_scin => [:ex1_ucode_latch, :scin]
  port :rv_xu1_ex0_ucode => [:ex1_ucode_latch, :din]
  port [:ex1_ucode_latch, :scout] => :ex1_ucode_latch_scout
  port [:ex1_ucode_latch, :dout] => :ex1_ucode_q

  instance :ex1_itag_latch, TriRlmregP31
  port :vdd => [:ex1_itag_latch, :vd]
  port :gnd => [:ex1_itag_latch, :gd]
  port :clk => [:ex1_itag_latch, :clk]
  port :rst => [:ex1_itag_latch, :rst]
  port :ex1_itag_latch_act => [:ex1_itag_latch, :act]
  port :func_sl_force => [:ex1_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_itag_latch, :thold_b]
  port :d_mode_dc => [:ex1_itag_latch, :d_mode]
  port :sg_0 => [:ex1_itag_latch, :sg]
  port :delay_lclkr_dc => [:ex1_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_itag_latch, :mpw2_b]
  port :ex1_itag_latch_scin => [:ex1_itag_latch, :scin]
  port :rv_xu1_ex0_itag => [:ex1_itag_latch, :din]
  port [:ex1_itag_latch, :scout] => :ex1_itag_latch_scout
  port [:ex1_itag_latch, :dout] => :ex1_itag_q

  instance :ex2_add_ci_sel_latch, TriRlmregP13
  port :vdd => [:ex2_add_ci_sel_latch, :vd]
  port :gnd => [:ex2_add_ci_sel_latch, :gd]
  port :clk => [:ex2_add_ci_sel_latch, :clk]
  port :rst => [:ex2_add_ci_sel_latch, :rst]
  port :ex2_add_ci_sel_latch_act => [:ex2_add_ci_sel_latch, :act]
  port :func_sl_force => [:ex2_add_ci_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_add_ci_sel_latch, :thold_b]
  port :d_mode_dc => [:ex2_add_ci_sel_latch, :d_mode]
  port :sg_0 => [:ex2_add_ci_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex2_add_ci_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_add_ci_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_add_ci_sel_latch, :mpw2_b]
  port :ex2_add_ci_sel_latch_scin => [:ex2_add_ci_sel_latch, :scin]
  port :ex1_add_ci_sel => [:ex2_add_ci_sel_latch, :din]
  port [:ex2_add_ci_sel_latch, :scout] => :ex2_add_ci_sel_latch_scout
  port [:ex2_add_ci_sel_latch, :dout] => :ex2_add_ci_sel_q

  instance :ex2_itag_latch, TriRlmregP31
  port :vdd => [:ex2_itag_latch, :vd]
  port :gnd => [:ex2_itag_latch, :gd]
  port :clk => [:ex2_itag_latch, :clk]
  port :rst => [:ex2_itag_latch, :rst]
  port :ex2_itag_latch_act => [:ex2_itag_latch, :act]
  port :func_sl_force => [:ex2_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_itag_latch, :thold_b]
  port :d_mode_dc => [:ex2_itag_latch, :d_mode]
  port :sg_0 => [:ex2_itag_latch, :sg]
  port :delay_lclkr_dc => [:ex2_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_itag_latch, :mpw2_b]
  port :ex2_itag_latch_scin => [:ex2_itag_latch, :scin]
  port :ex1_itag_q => [:ex2_itag_latch, :din]
  port [:ex2_itag_latch, :scout] => :ex2_itag_latch_scout
  port [:ex2_itag_latch, :dout] => :ex2_itag_q

  instance :ex2_t1_p_latch, TriRlmregP3
  port :vdd => [:ex2_t1_p_latch, :vd]
  port :gnd => [:ex2_t1_p_latch, :gd]
  port :clk => [:ex2_t1_p_latch, :clk]
  port :rst => [:ex2_t1_p_latch, :rst]
  port :ex2_t1_p_latch_act => [:ex2_t1_p_latch, :act]
  port :func_sl_force => [:ex2_t1_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t1_p_latch, :thold_b]
  port :d_mode_dc => [:ex2_t1_p_latch, :d_mode]
  port :sg_0 => [:ex2_t1_p_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t1_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t1_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t1_p_latch, :mpw2_b]
  port :ex2_t1_p_latch_scin => [:ex2_t1_p_latch, :scin]
  port :ex1_t1_p_q => [:ex2_t1_p_latch, :din]
  port [:ex2_t1_p_latch, :scout] => :ex2_t1_p_latch_scout
  port [:ex2_t1_p_latch, :dout] => :ex2_t1_p_q

  instance :ex2_t2_p_latch, TriRlmregP14
  port :vdd => [:ex2_t2_p_latch, :vd]
  port :gnd => [:ex2_t2_p_latch, :gd]
  port :clk => [:ex2_t2_p_latch, :clk]
  port :rst => [:ex2_t2_p_latch, :rst]
  port :ex2_t2_p_latch_act => [:ex2_t2_p_latch, :act]
  port :func_sl_force => [:ex2_t2_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t2_p_latch, :thold_b]
  port :d_mode_dc => [:ex2_t2_p_latch, :d_mode]
  port :sg_0 => [:ex2_t2_p_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t2_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t2_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t2_p_latch, :mpw2_b]
  port :ex2_t2_p_latch_scin => [:ex2_t2_p_latch, :scin]
  port :ex1_t2_p_q => [:ex2_t2_p_latch, :din]
  port [:ex2_t2_p_latch, :scout] => :ex2_t2_p_latch_scout
  port [:ex2_t2_p_latch, :dout] => :ex2_t2_p_q

  instance :ex2_t3_p_latch, TriRlmregP19
  port :vdd => [:ex2_t3_p_latch, :vd]
  port :gnd => [:ex2_t3_p_latch, :gd]
  port :clk => [:ex2_t3_p_latch, :clk]
  port :rst => [:ex2_t3_p_latch, :rst]
  port :ex2_t3_p_latch_act => [:ex2_t3_p_latch, :act]
  port :func_sl_force => [:ex2_t3_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t3_p_latch, :thold_b]
  port :d_mode_dc => [:ex2_t3_p_latch, :d_mode]
  port :sg_0 => [:ex2_t3_p_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t3_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t3_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t3_p_latch, :mpw2_b]
  port :ex2_t3_p_latch_scin => [:ex2_t3_p_latch, :scin]
  port :ex1_t3_p_q => [:ex2_t3_p_latch, :din]
  port [:ex2_t3_p_latch, :scout] => :ex2_t3_p_latch_scout
  port [:ex2_t3_p_latch, :dout] => :ex2_t3_p_q

  instance :ex2_instr_latch, TriRlmregP159
  port :vdd => [:ex2_instr_latch, :vd]
  port :gnd => [:ex2_instr_latch, :gd]
  port :clk => [:ex2_instr_latch, :clk]
  port :rst => [:ex2_instr_latch, :rst]
  port :ex2_instr_latch_act => [:ex2_instr_latch, :act]
  port :func_sl_force => [:ex2_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_instr_latch, :thold_b]
  port :d_mode_dc => [:ex2_instr_latch, :d_mode]
  port :sg_0 => [:ex2_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_instr_latch, :mpw2_b]
  port :ex2_instr_latch_scin => [:ex2_instr_latch, :scin]
  port :ex2_instr_latch_din => [:ex2_instr_latch, :din]
  port [:ex2_instr_latch, :scout] => :ex2_instr_latch_scout
  port [:ex2_instr_latch, :dout] => :ex2_instr_q

  instance :ex2_gpr_we_latch, TriRlmlatchP
  port :vdd => [:ex2_gpr_we_latch, :vd]
  port :gnd => [:ex2_gpr_we_latch, :gd]
  port :clk => [:ex2_gpr_we_latch, :clk]
  port :rst => [:ex2_gpr_we_latch, :rst]
  port :ex2_gpr_we_latch_act => [:ex2_gpr_we_latch, :act]
  port :func_sl_force => [:ex2_gpr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_gpr_we_latch, :thold_b]
  port :d_mode_dc => [:ex2_gpr_we_latch, :d_mode]
  port :sg_0 => [:ex2_gpr_we_latch, :sg]
  port :delay_lclkr_dc => [:ex2_gpr_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_gpr_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_gpr_we_latch, :mpw2_b]
  port :ex2_gpr_we_latch_scin => [:ex2_gpr_we_latch, :scin]
  port :ex1_gpr_we => [:ex2_gpr_we_latch, :din]
  port [:ex2_gpr_we_latch, :scout] => :ex2_gpr_we_latch_scout
  port [:ex2_gpr_we_latch, :dout] => :ex2_gpr_we_q

  instance :ex2_xer_we_latch, TriRlmlatchP
  port :vdd => [:ex2_xer_we_latch, :vd]
  port :gnd => [:ex2_xer_we_latch, :gd]
  port :clk => [:ex2_xer_we_latch, :clk]
  port :rst => [:ex2_xer_we_latch, :rst]
  port :ex2_xer_we_latch_act => [:ex2_xer_we_latch, :act]
  port :func_sl_force => [:ex2_xer_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_xer_we_latch, :thold_b]
  port :d_mode_dc => [:ex2_xer_we_latch, :d_mode]
  port :sg_0 => [:ex2_xer_we_latch, :sg]
  port :delay_lclkr_dc => [:ex2_xer_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_xer_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_xer_we_latch, :mpw2_b]
  port :ex2_xer_we_latch_scin => [:ex2_xer_we_latch, :scin]
  port :ex1_xer_we => [:ex2_xer_we_latch, :din]
  port [:ex2_xer_we_latch, :scout] => :ex2_xer_we_latch_scout
  port [:ex2_xer_we_latch, :dout] => :ex2_xer_we_q

  instance :ex2_cr_we_latch, TriRlmlatchP
  port :vdd => [:ex2_cr_we_latch, :vd]
  port :gnd => [:ex2_cr_we_latch, :gd]
  port :clk => [:ex2_cr_we_latch, :clk]
  port :rst => [:ex2_cr_we_latch, :rst]
  port :ex2_cr_we_latch_act => [:ex2_cr_we_latch, :act]
  port :func_sl_force => [:ex2_cr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_cr_we_latch, :thold_b]
  port :d_mode_dc => [:ex2_cr_we_latch, :d_mode]
  port :sg_0 => [:ex2_cr_we_latch, :sg]
  port :delay_lclkr_dc => [:ex2_cr_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_cr_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_cr_we_latch, :mpw2_b]
  port :ex2_cr_we_latch_scin => [:ex2_cr_we_latch, :scin]
  port :ex1_cr_we => [:ex2_cr_we_latch, :din]
  port [:ex2_cr_we_latch, :scout] => :ex2_cr_we_latch_scout
  port [:ex2_cr_we_latch, :dout] => :ex2_cr_we_q

  instance :ex2_opsize_latch, TriRlmregP14
  port :vdd => [:ex2_opsize_latch, :vd]
  port :gnd => [:ex2_opsize_latch, :gd]
  port :clk => [:ex2_opsize_latch, :clk]
  port :rst => [:ex2_opsize_latch, :rst]
  port :ex2_opsize_latch_act => [:ex2_opsize_latch, :act]
  port :func_sl_force => [:ex2_opsize_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_opsize_latch, :thold_b]
  port :d_mode_dc => [:ex2_opsize_latch, :d_mode]
  port :sg_0 => [:ex2_opsize_latch, :sg]
  port :delay_lclkr_dc => [:ex2_opsize_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_opsize_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_opsize_latch, :mpw2_b]
  port :ex2_opsize_latch_scin => [:ex2_opsize_latch, :scin]
  port :ex1_opsize => [:ex2_opsize_latch, :din]
  port [:ex2_opsize_latch, :scout] => :ex2_opsize_latch_scout
  port [:ex2_opsize_latch, :dout] => :ex2_opsize_q

  instance :ex2_is_lswx_latch, TriRlmlatchP
  port :vdd => [:ex2_is_lswx_latch, :vd]
  port :gnd => [:ex2_is_lswx_latch, :gd]
  port :clk => [:ex2_is_lswx_latch, :clk]
  port :rst => [:ex2_is_lswx_latch, :rst]
  port :ex2_is_lswx_latch_act => [:ex2_is_lswx_latch, :act]
  port :func_sl_force => [:ex2_is_lswx_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_lswx_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_lswx_latch, :d_mode]
  port :sg_0 => [:ex2_is_lswx_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_lswx_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_lswx_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_lswx_latch, :mpw2_b]
  port :ex2_is_lswx_latch_scin => [:ex2_is_lswx_latch, :scin]
  port :ex1_is_lswx => [:ex2_is_lswx_latch, :din]
  port [:ex2_is_lswx_latch, :scout] => :ex2_is_lswx_latch_scout
  port [:ex2_is_lswx_latch, :dout] => :ex2_is_lswx_q

  instance :ex2_is_stswx_latch, TriRlmlatchP
  port :vdd => [:ex2_is_stswx_latch, :vd]
  port :gnd => [:ex2_is_stswx_latch, :gd]
  port :clk => [:ex2_is_stswx_latch, :clk]
  port :rst => [:ex2_is_stswx_latch, :rst]
  port :ex2_is_stswx_latch_act => [:ex2_is_stswx_latch, :act]
  port :func_sl_force => [:ex2_is_stswx_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_stswx_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_stswx_latch, :d_mode]
  port :sg_0 => [:ex2_is_stswx_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_stswx_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_stswx_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_stswx_latch, :mpw2_b]
  port :ex2_is_stswx_latch_scin => [:ex2_is_stswx_latch, :scin]
  port :ex1_is_stswx => [:ex2_is_stswx_latch, :din]
  port [:ex2_is_stswx_latch, :scout] => :ex2_is_stswx_latch_scout
  port [:ex2_is_stswx_latch, :dout] => :ex2_is_stswx_q

  instance :ex3_t1_p_latch, TriRlmregP3
  port :vdd => [:ex3_t1_p_latch, :vd]
  port :gnd => [:ex3_t1_p_latch, :gd]
  port :clk => [:ex3_t1_p_latch, :clk]
  port :rst => [:ex3_t1_p_latch, :rst]
  port :ex3_t1_p_latch_act => [:ex3_t1_p_latch, :act]
  port :func_sl_force => [:ex3_t1_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t1_p_latch, :thold_b]
  port :d_mode_dc => [:ex3_t1_p_latch, :d_mode]
  port :sg_0 => [:ex3_t1_p_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t1_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t1_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t1_p_latch, :mpw2_b]
  port :ex3_t1_p_latch_scin => [:ex3_t1_p_latch, :scin]
  port :ex2_t1_p_q => [:ex3_t1_p_latch, :din]
  port [:ex3_t1_p_latch, :scout] => :ex3_t1_p_latch_scout
  port [:ex3_t1_p_latch, :dout] => :ex3_t1_p_q

  instance :ex3_t2_p_latch, TriRlmregP14
  port :vdd => [:ex3_t2_p_latch, :vd]
  port :gnd => [:ex3_t2_p_latch, :gd]
  port :clk => [:ex3_t2_p_latch, :clk]
  port :rst => [:ex3_t2_p_latch, :rst]
  port :ex3_t2_p_latch_act => [:ex3_t2_p_latch, :act]
  port :func_sl_force => [:ex3_t2_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t2_p_latch, :thold_b]
  port :d_mode_dc => [:ex3_t2_p_latch, :d_mode]
  port :sg_0 => [:ex3_t2_p_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t2_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t2_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t2_p_latch, :mpw2_b]
  port :ex3_t2_p_latch_scin => [:ex3_t2_p_latch, :scin]
  port :ex2_t2_p_q => [:ex3_t2_p_latch, :din]
  port [:ex3_t2_p_latch, :scout] => :ex3_t2_p_latch_scout
  port [:ex3_t2_p_latch, :dout] => :ex3_t2_p_q

  instance :ex3_t3_p_latch, TriRlmregP19
  port :vdd => [:ex3_t3_p_latch, :vd]
  port :gnd => [:ex3_t3_p_latch, :gd]
  port :clk => [:ex3_t3_p_latch, :clk]
  port :rst => [:ex3_t3_p_latch, :rst]
  port :ex3_t3_p_latch_act => [:ex3_t3_p_latch, :act]
  port :func_sl_force => [:ex3_t3_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t3_p_latch, :thold_b]
  port :d_mode_dc => [:ex3_t3_p_latch, :d_mode]
  port :sg_0 => [:ex3_t3_p_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t3_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t3_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t3_p_latch, :mpw2_b]
  port :ex3_t3_p_latch_scin => [:ex3_t3_p_latch, :scin]
  port :ex2_t3_p_q => [:ex3_t3_p_latch, :din]
  port [:ex3_t3_p_latch, :scout] => :ex3_t3_p_latch_scout
  port [:ex3_t3_p_latch, :dout] => :ex3_t3_p_q

  instance :ex3_itag_latch, TriRlmregP31
  port :vdd => [:ex3_itag_latch, :vd]
  port :gnd => [:ex3_itag_latch, :gd]
  port :clk => [:ex3_itag_latch, :clk]
  port :rst => [:ex3_itag_latch, :rst]
  port :ex3_itag_latch_act => [:ex3_itag_latch, :act]
  port :func_sl_force => [:ex3_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_itag_latch, :thold_b]
  port :d_mode_dc => [:ex3_itag_latch, :d_mode]
  port :sg_0 => [:ex3_itag_latch, :sg]
  port :delay_lclkr_dc => [:ex3_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_itag_latch, :mpw2_b]
  port :ex3_itag_latch_scin => [:ex3_itag_latch, :scin]
  port :ex2_itag_q => [:ex3_itag_latch, :din]
  port [:ex3_itag_latch, :scout] => :ex3_itag_latch_scout
  port [:ex3_itag_latch, :dout] => :ex3_itag_q

  instance :ex3_gpr_we_latch, TriRlmlatchP
  port :vdd => [:ex3_gpr_we_latch, :vd]
  port :gnd => [:ex3_gpr_we_latch, :gd]
  port :clk => [:ex3_gpr_we_latch, :clk]
  port :rst => [:ex3_gpr_we_latch, :rst]
  port :ex3_gpr_we_latch_act => [:ex3_gpr_we_latch, :act]
  port :func_sl_force => [:ex3_gpr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_gpr_we_latch, :thold_b]
  port :d_mode_dc => [:ex3_gpr_we_latch, :d_mode]
  port :sg_0 => [:ex3_gpr_we_latch, :sg]
  port :delay_lclkr_dc => [:ex3_gpr_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_gpr_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_gpr_we_latch, :mpw2_b]
  port :ex3_gpr_we_latch_scin => [:ex3_gpr_we_latch, :scin]
  port :ex2_gpr_we => [:ex3_gpr_we_latch, :din]
  port [:ex3_gpr_we_latch, :scout] => :ex3_gpr_we_latch_scout
  port [:ex3_gpr_we_latch, :dout] => :ex3_gpr_we_q

  instance :ex3_xer_we_latch, TriRlmlatchP
  port :vdd => [:ex3_xer_we_latch, :vd]
  port :gnd => [:ex3_xer_we_latch, :gd]
  port :clk => [:ex3_xer_we_latch, :clk]
  port :rst => [:ex3_xer_we_latch, :rst]
  port :ex3_xer_we_latch_act => [:ex3_xer_we_latch, :act]
  port :func_sl_force => [:ex3_xer_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_xer_we_latch, :thold_b]
  port :d_mode_dc => [:ex3_xer_we_latch, :d_mode]
  port :sg_0 => [:ex3_xer_we_latch, :sg]
  port :delay_lclkr_dc => [:ex3_xer_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_xer_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_xer_we_latch, :mpw2_b]
  port :ex3_xer_we_latch_scin => [:ex3_xer_we_latch, :scin]
  port :ex2_xer_we => [:ex3_xer_we_latch, :din]
  port [:ex3_xer_we_latch, :scout] => :ex3_xer_we_latch_scout
  port [:ex3_xer_we_latch, :dout] => :ex3_xer_we_q

  instance :ex3_cr_we_latch, TriRlmlatchP
  port :vdd => [:ex3_cr_we_latch, :vd]
  port :gnd => [:ex3_cr_we_latch, :gd]
  port :clk => [:ex3_cr_we_latch, :clk]
  port :rst => [:ex3_cr_we_latch, :rst]
  port :ex3_cr_we_latch_act => [:ex3_cr_we_latch, :act]
  port :func_sl_force => [:ex3_cr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_cr_we_latch, :thold_b]
  port :d_mode_dc => [:ex3_cr_we_latch, :d_mode]
  port :sg_0 => [:ex3_cr_we_latch, :sg]
  port :delay_lclkr_dc => [:ex3_cr_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_cr_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_cr_we_latch, :mpw2_b]
  port :ex3_cr_we_latch_scin => [:ex3_cr_we_latch, :scin]
  port :ex2_cr_we => [:ex3_cr_we_latch, :din]
  port [:ex3_cr_we_latch, :scout] => :ex3_cr_we_latch_scout
  port [:ex3_cr_we_latch, :dout] => :ex3_cr_we_q

  instance :ex3_illeg_lswx_latch, TriRlmlatchP
  port :vdd => [:ex3_illeg_lswx_latch, :vd]
  port :gnd => [:ex3_illeg_lswx_latch, :gd]
  port :clk => [:ex3_illeg_lswx_latch, :clk]
  port :rst => [:ex3_illeg_lswx_latch, :rst]
  port :ex3_illeg_lswx_latch_act => [:ex3_illeg_lswx_latch, :act]
  port :func_sl_force => [:ex3_illeg_lswx_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_illeg_lswx_latch, :thold_b]
  port :d_mode_dc => [:ex3_illeg_lswx_latch, :d_mode]
  port :sg_0 => [:ex3_illeg_lswx_latch, :sg]
  port :delay_lclkr_dc => [:ex3_illeg_lswx_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_illeg_lswx_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_illeg_lswx_latch, :mpw2_b]
  port :ex3_illeg_lswx_latch_scin => [:ex3_illeg_lswx_latch, :scin]
  port :ex2_illeg_lswx => [:ex3_illeg_lswx_latch, :din]
  port [:ex3_illeg_lswx_latch, :scout] => :ex3_illeg_lswx_latch_scout
  port [:ex3_illeg_lswx_latch, :dout] => :ex3_illeg_lswx_q

  instance :ex3_strg_noop_latch, TriRlmlatchP
  port :vdd => [:ex3_strg_noop_latch, :vd]
  port :gnd => [:ex3_strg_noop_latch, :gd]
  port :clk => [:ex3_strg_noop_latch, :clk]
  port :rst => [:ex3_strg_noop_latch, :rst]
  port :ex3_strg_noop_latch_act => [:ex3_strg_noop_latch, :act]
  port :func_sl_force => [:ex3_strg_noop_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_strg_noop_latch, :thold_b]
  port :d_mode_dc => [:ex3_strg_noop_latch, :d_mode]
  port :sg_0 => [:ex3_strg_noop_latch, :sg]
  port :delay_lclkr_dc => [:ex3_strg_noop_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_strg_noop_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_strg_noop_latch, :mpw2_b]
  port :ex3_strg_noop_latch_scin => [:ex3_strg_noop_latch, :scin]
  port :ex2_strg_noop => [:ex3_strg_noop_latch, :din]
  port [:ex3_strg_noop_latch, :scout] => :ex3_strg_noop_latch_scout
  port [:ex3_strg_noop_latch, :dout] => :ex3_strg_noop_q

  instance :cp_flush_latch, TriRlmregP29
  port :vdd => [:cp_flush_latch, :vd]
  port :gnd => [:cp_flush_latch, :gd]
  port :clk => [:cp_flush_latch, :clk]
  port :rst => [:cp_flush_latch, :rst]
  port :cp_flush_latch_act => [:cp_flush_latch, :act]
  port :func_sl_force => [:cp_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:cp_flush_latch, :thold_b]
  port :d_mode_dc => [:cp_flush_latch, :d_mode]
  port :sg_0 => [:cp_flush_latch, :sg]
  port :delay_lclkr_dc => [:cp_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cp_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:cp_flush_latch, :mpw2_b]
  port :cp_flush_latch_scin => [:cp_flush_latch, :scin]
  port :cp_flush => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_q

  instance :ex0_val_latch, TriRlmregP29
  port :vdd => [:ex0_val_latch, :vd]
  port :gnd => [:ex0_val_latch, :gd]
  port :clk => [:ex0_val_latch, :clk]
  port :rst => [:ex0_val_latch, :rst]
  port :ex0_val_latch_act => [:ex0_val_latch, :act]
  port :func_sl_force => [:ex0_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex0_val_latch, :thold_b]
  port :d_mode_dc => [:ex0_val_latch, :d_mode]
  port :sg_0 => [:ex0_val_latch, :sg]
  port :delay_lclkr_dc => [:ex0_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_val_latch, :mpw2_b]
  port :ex0_val_latch_scin => [:ex0_val_latch, :scin]
  port :rv2_val => [:ex0_val_latch, :din]
  port [:ex0_val_latch, :scout] => :ex0_val_latch_scout
  port [:ex0_val_latch, :dout] => :ex0_val_q

  instance :ex1_val_latch, TriRlmregP29
  port :vdd => [:ex1_val_latch, :vd]
  port :gnd => [:ex1_val_latch, :gd]
  port :clk => [:ex1_val_latch, :clk]
  port :rst => [:ex1_val_latch, :rst]
  port :ex1_val_latch_act => [:ex1_val_latch, :act]
  port :func_sl_force => [:ex1_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_val_latch, :thold_b]
  port :d_mode_dc => [:ex1_val_latch, :d_mode]
  port :sg_0 => [:ex1_val_latch, :sg]
  port :delay_lclkr_dc => [:ex1_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_val_latch, :mpw2_b]
  port :ex1_val_latch_scin => [:ex1_val_latch, :scin]
  port :ex0_val => [:ex1_val_latch, :din]
  port [:ex1_val_latch, :scout] => :ex1_val_latch_scout
  port [:ex1_val_latch, :dout] => :ex1_val_q

  instance :ex2_val_latch, TriRlmregP29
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
  port :ex1_val => [:ex2_val_latch, :din]
  port [:ex2_val_latch, :scout] => :ex2_val_latch_scout
  port [:ex2_val_latch, :dout] => :ex2_val_q

  instance :ex3_val_latch, TriRlmregP29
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
  port :ex2_val => [:ex3_val_latch, :din]
  port [:ex3_val_latch, :scout] => :ex3_val_latch_scout
  port [:ex3_val_latch, :dout] => :ex3_val_q

  instance :ex2_stq_val_latch, TriRlmregP29
  port :vdd => [:ex2_stq_val_latch, :vd]
  port :gnd => [:ex2_stq_val_latch, :gd]
  port :clk => [:ex2_stq_val_latch, :clk]
  port :rst => [:ex2_stq_val_latch, :rst]
  port :ex2_stq_val_latch_act => [:ex2_stq_val_latch, :act]
  port :func_sl_force => [:ex2_stq_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_stq_val_latch, :thold_b]
  port :d_mode_dc => [:ex2_stq_val_latch, :d_mode]
  port :sg_0 => [:ex2_stq_val_latch, :sg]
  port :delay_lclkr_dc => [:ex2_stq_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_stq_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_stq_val_latch, :mpw2_b]
  port :ex2_stq_val_latch_scin => [:ex2_stq_val_latch, :scin]
  port :ex1_stq_val => [:ex2_stq_val_latch, :din]
  port [:ex2_stq_val_latch, :scout] => :ex2_stq_val_latch_scout
  port [:ex2_stq_val_latch, :dout] => :ex2_stq_val_q

  instance :ex2_xer_val_latch, TriRlmlatchP
  port :vdd => [:ex2_xer_val_latch, :vd]
  port :gnd => [:ex2_xer_val_latch, :gd]
  port :clk => [:ex2_xer_val_latch, :clk]
  port :rst => [:ex2_xer_val_latch, :rst]
  port :ex2_xer_val_latch_act => [:ex2_xer_val_latch, :act]
  port :func_sl_force => [:ex2_xer_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_xer_val_latch, :thold_b]
  port :d_mode_dc => [:ex2_xer_val_latch, :d_mode]
  port :sg_0 => [:ex2_xer_val_latch, :sg]
  port :delay_lclkr_dc => [:ex2_xer_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_xer_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_xer_val_latch, :mpw2_b]
  port :ex2_xer_val_latch_scin => [:ex2_xer_val_latch, :scin]
  port :ex1_xer_val => [:ex2_xer_val_latch, :din]
  port [:ex2_xer_val_latch, :scout] => :ex2_xer_val_latch_scout
  port [:ex2_xer_val_latch, :dout] => :ex2_xer_val_q

  instance :msr_cm_latch, TriRlmregP29
  port :vdd => [:msr_cm_latch, :vd]
  port :gnd => [:msr_cm_latch, :gd]
  port :clk => [:msr_cm_latch, :clk]
  port :rst => [:msr_cm_latch, :rst]
  port :msr_cm_latch_act => [:msr_cm_latch, :act]
  port :func_sl_force => [:msr_cm_latch, :force_t]
  port :func_sl_thold_0_b => [:msr_cm_latch, :thold_b]
  port :d_mode_dc => [:msr_cm_latch, :d_mode]
  port :sg_0 => [:msr_cm_latch, :sg]
  port :delay_lclkr_dc => [:msr_cm_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msr_cm_latch, :mpw1_b]
  port :mpw2_dc_b => [:msr_cm_latch, :mpw2_b]
  port :msr_cm_latch_scin => [:msr_cm_latch, :scin]
  port :spr_msr_cm => [:msr_cm_latch, :din]
  port [:msr_cm_latch, :scout] => :msr_cm_latch_scout
  port [:msr_cm_latch, :dout] => :msr_cm_q

  instance :ex3_ram_active_latch, TriRlmlatchP
  port :vdd => [:ex3_ram_active_latch, :vd]
  port :gnd => [:ex3_ram_active_latch, :gd]
  port :clk => [:ex3_ram_active_latch, :clk]
  port :rst => [:ex3_ram_active_latch, :rst]
  port :ex3_ram_active_latch_act => [:ex3_ram_active_latch, :act]
  port :func_sl_force => [:ex3_ram_active_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_ram_active_latch, :thold_b]
  port :d_mode_dc => [:ex3_ram_active_latch, :d_mode]
  port :sg_0 => [:ex3_ram_active_latch, :sg]
  port :delay_lclkr_dc => [:ex3_ram_active_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ram_active_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ram_active_latch, :mpw2_b]
  port :ex3_ram_active_latch_scin => [:ex3_ram_active_latch, :scin]
  port :ex3_ram_active_d => [:ex3_ram_active_latch, :din]
  port [:ex3_ram_active_latch, :scout] => :ex3_ram_active_latch_scout
  port [:ex3_ram_active_latch, :dout] => :ex3_ram_active_q

  instance :ex2_dvc_mask_latch, TriRlmregP16
  port :vdd => [:ex2_dvc_mask_latch, :vd]
  port :gnd => [:ex2_dvc_mask_latch, :gd]
  port :clk => [:ex2_dvc_mask_latch, :clk]
  port :rst => [:ex2_dvc_mask_latch, :rst]
  port :ex2_dvc_mask_latch_act => [:ex2_dvc_mask_latch, :act]
  port :func_sl_force => [:ex2_dvc_mask_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_dvc_mask_latch, :thold_b]
  port :d_mode_dc => [:ex2_dvc_mask_latch, :d_mode]
  port :sg_0 => [:ex2_dvc_mask_latch, :sg]
  port :delay_lclkr_dc => [:ex2_dvc_mask_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dvc_mask_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dvc_mask_latch, :mpw2_b]
  port :ex2_dvc_mask_latch_scin => [:ex2_dvc_mask_latch, :scin]
  port :ex1_dvc_mask => [:ex2_dvc_mask_latch, :din]
  port [:ex2_dvc_mask_latch, :scout] => :ex2_dvc_mask_latch_scout
  port [:ex2_dvc_mask_latch, :dout] => :ex2_dvc_mask_q

  behavior do
    rv2_val <= (rv_xu1_vld & (~cp_flush_q))
    ex0_val <= (ex0_val_q & (~(cp_flush_q | rv_xu1_ex0_spec_flush)))
    ex1_val <= ((ex1_val_q & (~(cp_flush_q | rv_xu1_ex1_spec_flush))) & (~ex1_any_store).replicate(1))
    ex2_val <= (ex2_val_q & (~((cp_flush_q | rv_xu1_ex2_spec_flush) | byp_dec_ex2_abort.replicate(1))))
    ex3_val <= (ex3_val_q & (~cp_flush_q))
    ex2_valid <= reduce_or(ex2_val)
    ex3_valid <= reduce_or(ex3_val)
    ex1_stq_val <= ((ex1_val_q & (~(cp_flush_q | rv_xu1_ex1_spec_flush))) & (ex1_any_store & (~ex1_drop_preissue)).replicate(1))
    ex2_stq_val <= (ex2_stq_val_q & (~((cp_flush_q | rv_xu1_ex2_spec_flush) | byp_dec_ex2_abort.replicate(1))))
    exx_act_d <= cat(exx_act_3_3, exx_act_2_2, exx_act_1_1)
    xu1_xu0_ex3_act <= exx_act_0_0
    dec_alu_ex1_act <= exx_act_2_2
    dec_alu_ex1_instr <= ex1_instr_q
    dec_alu_ex1_sel_isel <= ex1_is_isel
    dec_alu_ex2_add_ci_sel <= ex2_add_ci_sel_q
    dec_alu_ex1_add_rs1_inv <= ex1_add_rs1_inv.replicate(8)
    dec_alu_ex1_sel_trap <= ex1_any_trap
    dec_alu_ex1_sel_cmpl <= ex1_any_cmpl
    dec_alu_ex1_sel_cmp <= ex1_any_cmp
    dec_byp_ex0_act <= exx_act_3_3
    dec_byp_ex2_val <= reduce_or(ex2_val)
    dec_byp_ex1_instr <= ex1_instr_q[7..6]
    dec_byp_ex0_rs1_sel_zero <= (~rv_xu1_ex0_s1_v)
    dec_byp_ex2_tid <= ex2_stq_val_q
    ex1_add_rs1_inv <= (((ex1_add_ci_sel_0_0 | ex1_is_subfme) | ex1_is_subfze) | ex1_is_subfe)
    ex1_any_tw <= (ex1_is_tw | ex1_is_twi)
    ex1_any_td <= (ex1_is_td | ex1_is_tdi)
    ex1_any_trap <= (ex1_any_tw | ex1_any_td)
    ex1_any_cmp <= (ex1_is_cmp | ex1_is_cmpi)
    ex1_any_cmpl <= (ex1_is_cmpl | ex1_is_cmpli)
    ex1_alu_cmp <= (ex1_any_cmp | ex1_any_cmpl)
    ex1_force_64b_cmp <= (ex1_any_td | (ex1_alu_cmp & ex1_instr_q[21]))
    ex1_force_32b_cmp <= (ex1_any_tw | (ex1_alu_cmp & (~ex1_instr_q[21])))
    dec_alu_ex1_msb_64b_sel <= ((reduce_or((ex1_val_q & msr_cm_q)) & (~ex1_force_32b_cmp)) | ex1_force_64b_cmp)
    _dec_alu_ex1_xer_ca_en_1 = (((((ex1_is_addc | ex1_is_addic) | ex1_is_addicr) | ex1_is_adde) | ex1_is_addme) | ex1_is_addze)
    _dec_alu_ex1_xer_ca_en_2 = (((((_dec_alu_ex1_xer_ca_en_1 | ex1_is_subfc) | ex1_is_subfic) | ex1_is_subfme) | ex1_is_subfe) | ex1_is_subfze)
    dec_alu_ex1_xer_ca_en <= ((((_dec_alu_ex1_xer_ca_en_2 | ex1_is_srad) | ex1_is_sradi) | ex1_is_sraw) | ex1_is_srawi)
    _dec_alu_ex1_xer_ov_en_3 = ((((((ex1_is_add | ex1_is_addc) | ex1_is_adde) | ex1_is_addme) | ex1_is_addze) | ex1_is_subf) | ex1_is_subfc)
    dec_alu_ex1_xer_ov_en <= (ex1_instr_q[10] & ((((_dec_alu_ex1_xer_ov_en_3 | ex1_is_subfe) | ex1_is_subfme) | ex1_is_subfze) | ex1_is_neg))
    _ex0_use_imm_4 = (((((ex0_is_addi | ex0_is_addic) | ex0_is_addicr) | ex0_is_addme) | ex0_is_addis) | ex0_is_addze)
    _ex0_use_imm_5 = (((((_ex0_use_imm_4 | ex0_is_andir) | ex0_is_andisr) | ex0_is_cmpi) | ex0_is_cmpli) | ex0_is_neg)
    _ex0_use_imm_6 = (((((_ex0_use_imm_5 | ex0_is_ori) | ex0_is_oris) | ex0_is_subfic) | ex0_is_subfze) | ex0_is_twi)
    ex0_use_imm <= (((((_ex0_use_imm_6 | ex0_is_tdi) | ex0_is_xori) | ex0_is_xoris) | ex0_is_subfme) | rv_xu1_ex0_isstore)
    _ex1_imm_size_7 = (((((ex1_is_addi | ex1_is_addis) | ex1_is_subfic) | ex1_is_addic) | ex1_is_addicr) | ex1_is_stb)
    _ex1_imm_size_8 = (((((_ex1_imm_size_7 | ex1_is_ori) | ex1_is_oris) | ex1_is_andir) | ex1_is_andisr) | ex1_is_xori)
    _ex1_imm_size_9 = ((((((_ex1_imm_size_8 | ex1_is_xoris) | ex1_is_sth) | ex1_is_stw) | ex1_is_stbu) | ex1_is_sthu) | ex1_is_stwu)
    _ex1_imm_size_10 = ((((((_ex1_imm_size_9 | ex1_is_stdu) | ex1_is_std) | ex1_is_stmw) | ex1_is_cmpli) | ex1_is_cmpi) | ex1_is_twi)
    ex1_imm_size <= (_ex1_imm_size_10 | ex1_is_tdi)
    _ex1_imm_signext_11 = (((((ex1_is_addi | ex1_is_addis) | ex1_is_subfic) | ex1_is_addic) | ex1_is_addicr) | ex1_is_sth)
    _ex1_imm_signext_12 = (((((_ex1_imm_signext_11 | ex1_is_stw) | ex1_is_stbu) | ex1_is_sthu) | ex1_is_stwu) | ex1_is_stdu)
    _ex1_imm_signext_13 = (((((_ex1_imm_signext_12 | ex1_is_std) | ex1_is_stmw) | ex1_is_stb) | ex1_is_cmpi) | ex1_is_twi)
    ex1_imm_signext <= (_ex1_imm_signext_13 | ex1_is_tdi)
    ex1_shift_imm <= (((ex1_is_addis | ex1_is_oris) | ex1_is_andisr) | ex1_is_xoris)
    ex1_zero_imm <= (((ex1_is_neg | ex1_is_addze) | ex1_is_subfze) | ex1_any_store)
    ex1_ones_imm <= (ex1_is_addme | ex1_is_subfme)
    ex1_16b_imm <= mux(((ex1_is_std | ex1_is_stdu) == lit(0, width: 1)), ex1_instr_q[15..0], cat(ex1_instr_q[15..2], lit(0, width: 2)))
    ex1_extd_imm <= case_expr(cat(ex1_imm_size, ex1_imm_signext), {
      3 => cat(ex1_16b_imm[15].replicate(10), ex1_16b_imm),
      2 => cat(lit(0, width: 10), ex1_16b_imm)
    }, default: ex1_instr_q[25..0], width: 26)
    ex1_shifted_imm <= mux((ex1_shift_imm == lit(0, width: 1)), cat(ex1_extd_imm[25].replicate(38), ex1_extd_imm), cat(ex1_extd_imm[16].replicate(32), ex1_extd_imm[15..0], lit(0, width: 16)))
    dec_byp_ex1_imm <= ((ex1_shifted_imm & (~ex1_zero_imm).replicate(64)) | ex1_ones_imm.replicate(64))
    dec_byp_ex0_rs2_sel_imm <= ex0_use_imm
    _ex1_any_store_14 = ((((((ex1_is_std | ex1_is_stdbrx) | ex1_is_stdcrx) | ex1_is_stdu) | ex1_is_stdux) | ex1_is_stdx) | ex1_is_stdepx)
    _ex1_any_store_15 = (((((_ex1_any_store_14 | ex1_is_stw) | ex1_is_stwbrx) | ex1_is_stwcrx) | ex1_is_stwu) | ex1_is_stwux)
    _ex1_any_store_16 = (((((_ex1_any_store_15 | ex1_is_stwx) | ex1_is_stwepx) | ex1_is_sth) | ex1_is_sthbrx) | ex1_is_sthcrx)
    _ex1_any_store_17 = (((((_ex1_any_store_16 | ex1_is_sthu) | ex1_is_sthux) | ex1_is_sthx) | ex1_is_sthepx) | ex1_is_stswx)
    _ex1_any_store_18 = (((((_ex1_any_store_17 | ex1_is_stswi) | ex1_is_stb) | ex1_is_stbu) | ex1_is_stbux) | ex1_is_stbx)
    _ex1_any_store_19 = (((((_ex1_any_store_18 | ex1_is_stbepx) | ex1_is_stbcrx) | ex1_is_lswx) | ex1_is_icswx) | ex1_is_icswepx)
    ex1_any_store <= ((_ex1_any_store_19 | ex1_is_mfdp) | ex1_is_mfdpx)
    ex1_drop_preissue <= (((ex1_ucode_q & (~(ex1_s3_type_q == lit(4, width: 3)))) | ex1_is_mfdp) | ex1_is_mfdpx)
    ex1_xer_val <= (ex1_ucode_q & (ex1_s3_type_q == lit(4, width: 3)))
    xu1_lq_ex2_stq_val <= ex2_stq_val
    xu1_lq_ex2_stq_itag <= ex2_itag_q
    xu1_lq_ex2_stq_size <= ex2_opsize_q
    xu1_lq_ex3_illeg_lswx <= ex3_illeg_lswx_q
    xu1_lq_ex3_strg_noop <= ex3_strg_noop_q
    _ex1_dvc_mask_20 = ((lit(1, width: 8) & ex1_opsize_0_0.replicate(8)) | (lit(3, width: 8) & ex1_opsize_1_1.replicate(8)))
    ex1_dvc_mask <= ((_ex1_dvc_mask_20 | (lit(15, width: 8) & ex1_opsize_2_2.replicate(8))) | (lit(255, width: 8) & ex1_opsize_3_3.replicate(8)))
    dec_byp_ex2_dvc_mask <= ex2_dvc_mask_q
    xu_iu_ucode_xer_val <= mux((ex2_xer_val_q == lit(1, width: 1)), (ex2_stq_val_q & (~byp_dec_ex2_abort.replicate(1))), lit(0, width: 1))
    ex2_num_bytes <= cat(lit(0, width: 1), byp_dec_ex2_xer)
    ex2_num_bytes_plus3 <= (ex2_num_bytes + lit(3, width: 8)).resize(8)
    ex2_num_regs <= ex2_num_bytes_plus3[7..2]
    ex2_lower_bnd <= cat(lit(0, width: 1), ex2_instr_q[14..10])
    ex2_upper_bnd <= (ex2_lower_bnd + ex2_num_regs).resize(6)
    ex2_upper_bnd_wrap <= cat(lit(0, width: 1), ex2_upper_bnd[4..0])
    ex2_range_wrap <= ex2_upper_bnd[5]
    ex2_ra_in_rng_nowrap <= (cat(lit(0, width: 1), ex2_instr_q[9..5]).uge(ex2_lower_bnd) & (cat(lit(0, width: 1), ex2_instr_q[9..5]) < ex2_upper_bnd))
    ex2_ra_in_rng_wrap <= (cat(lit(0, width: 1), ex2_instr_q[9..5]) < ex2_upper_bnd_wrap)
    ex2_ra_in_rng <= (ex2_ra_in_rng_nowrap | (ex2_ra_in_rng_wrap & ex2_range_wrap))
    ex2_rb_in_rng_nowrap <= (cat(lit(0, width: 1), ex2_instr_q[4..0]).uge(ex2_lower_bnd) & (cat(lit(0, width: 1), ex2_instr_q[4..0]) < ex2_upper_bnd))
    ex2_rb_in_rng_wrap <= (cat(lit(0, width: 1), ex2_instr_q[4..0]) < ex2_upper_bnd_wrap)
    ex2_rb_in_rng <= (ex2_rb_in_rng_nowrap | (ex2_rb_in_rng_wrap & ex2_range_wrap))
    ex2_ra_eq_rt <= (ex2_instr_q[9..5] == ex2_instr_q[14..10])
    ex2_rb_eq_rt <= (ex2_instr_q[4..0] == ex2_instr_q[14..10])
    ex2_illeg_lswx <= (ex2_is_lswx_q & (((ex2_ra_in_rng | ex2_rb_in_rng) | ex2_ra_eq_rt) | ex2_rb_eq_rt))
    ex2_strg_noop <= ((ex2_is_lswx_q | ex2_is_stswx_q) & (~reduce_or(byp_dec_ex2_xer)))
    ex1_gpr_we <= ex1_t1_v_q
    ex1_xer_we <= ex1_t2_v_q
    ex1_cr_we <= ex1_t3_v_q
    ex2_gpr_we <= (ex2_valid & ex2_gpr_we_q)
    ex2_xer_we <= (ex2_valid & ex2_xer_we_q)
    ex2_cr_we <= (ex2_valid & ex2_cr_we_q)
    xu1_gpr_ex3_we <= ex3_gpr_we_q
    xu1_xer_ex3_we <= ex3_xer_we_q
    xu1_cr_ex3_we <= ex3_cr_we_q
    xu1_gpr_ex3_wa <= ex3_t1_p_q
    xu1_xer_ex3_wa <= ex3_t2_p_q
    xu1_cr_ex3_wa <= ex3_t3_p_q
    xu1_iu_execute_vld <= ex3_val
    xu1_iu_itag <= ex3_itag_q
    ex3_ram_active_d <= reduce_or((ex2_val_q & pc_xu_ram_active))
    xu1_pc_ram_done <= (ex3_valid & ex3_ram_active_q)
    ex0_opcode_is_31 <= (rv_xu1_ex0_instr[31..26] == lit(31, width: 6))
    ex0_is_addi <= (rv_xu1_ex0_instr[31..26] == lit(14, width: 6))
    ex0_is_addic <= (rv_xu1_ex0_instr[31..26] == lit(12, width: 6))
    ex0_is_addicr <= (rv_xu1_ex0_instr[31..26] == lit(13, width: 6))
    ex0_is_addme <= (ex0_opcode_is_31 & (rv_xu1_ex0_instr[9..1] == lit(234, width: 9)))
    ex0_is_addis <= (rv_xu1_ex0_instr[31..26] == lit(15, width: 6))
    ex0_is_addze <= (ex0_opcode_is_31 & (rv_xu1_ex0_instr[9..1] == lit(202, width: 9)))
    ex0_is_andir <= (rv_xu1_ex0_instr[31..26] == lit(28, width: 6))
    ex0_is_andisr <= (rv_xu1_ex0_instr[31..26] == lit(29, width: 6))
    ex0_is_cmpi <= (rv_xu1_ex0_instr[31..26] == lit(11, width: 6))
    ex0_is_cmpli <= (rv_xu1_ex0_instr[31..26] == lit(10, width: 6))
    ex0_is_neg <= (ex0_opcode_is_31 & (rv_xu1_ex0_instr[9..1] == lit(104, width: 9)))
    ex0_is_ori <= (rv_xu1_ex0_instr[31..26] == lit(24, width: 6))
    ex0_is_oris <= (rv_xu1_ex0_instr[31..26] == lit(25, width: 6))
    ex0_is_subfic <= (rv_xu1_ex0_instr[31..26] == lit(8, width: 6))
    ex0_is_subfze <= (ex0_opcode_is_31 & (rv_xu1_ex0_instr[9..1] == lit(200, width: 9)))
    ex0_is_twi <= (rv_xu1_ex0_instr[31..26] == lit(3, width: 6))
    ex0_is_tdi <= (rv_xu1_ex0_instr[31..26] == lit(2, width: 6))
    ex0_is_xori <= (rv_xu1_ex0_instr[31..26] == lit(26, width: 6))
    ex0_is_xoris <= (rv_xu1_ex0_instr[31..26] == lit(27, width: 6))
    ex0_is_subfme <= (ex0_opcode_is_31 & (rv_xu1_ex0_instr[9..1] == lit(232, width: 9)))
    ex1_opcode_is_62 <= (ex1_instr_q[31..26] == lit(62, width: 6))
    ex1_opcode_is_31 <= (ex1_instr_q[31..26] == lit(31, width: 6))
    ex1_is_add <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(0x10a, width: 9)))
    ex1_is_addc <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(10, width: 9)))
    ex1_is_adde <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(138, width: 9)))
    ex1_is_addi <= (ex1_instr_q[31..26] == lit(14, width: 6))
    ex1_is_addic <= (ex1_instr_q[31..26] == lit(12, width: 6))
    ex1_is_addicr <= (ex1_instr_q[31..26] == lit(13, width: 6))
    ex1_is_addis <= (ex1_instr_q[31..26] == lit(15, width: 6))
    ex1_is_addme <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(234, width: 9)))
    ex1_is_addze <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(202, width: 9)))
    ex1_is_andir <= (ex1_instr_q[31..26] == lit(28, width: 6))
    ex1_is_andisr <= (ex1_instr_q[31..26] == lit(29, width: 6))
    ex1_is_cmp <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0, width: 10)))
    ex1_is_cmpi <= (ex1_instr_q[31..26] == lit(11, width: 6))
    ex1_is_cmpl <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(32, width: 10)))
    ex1_is_cmpli <= (ex1_instr_q[31..26] == lit(10, width: 6))
    ex1_is_icswx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x196, width: 10)))
    ex1_is_icswepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x3b6, width: 10)))
    ex1_is_isel <= (ex1_opcode_is_31 & (ex1_instr_q[5..1] == lit(15, width: 5)))
    ex1_is_lswx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x215, width: 10)))
    ex1_is_mfdp <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(35, width: 10)))
    ex1_is_mfdpx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(3, width: 10)))
    ex1_is_neg <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(104, width: 9)))
    ex1_is_ori <= (ex1_instr_q[31..26] == lit(24, width: 6))
    ex1_is_oris <= (ex1_instr_q[31..26] == lit(25, width: 6))
    ex1_is_srad <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x31a, width: 10)))
    ex1_is_sradi <= (ex1_opcode_is_31 & (ex1_instr_q[10..2] == lit(0x19d, width: 9)))
    ex1_is_sraw <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x318, width: 10)))
    ex1_is_srawi <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x338, width: 10)))
    ex1_is_stb <= (ex1_instr_q[31..26] == lit(38, width: 6))
    ex1_is_stbcrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x2b6, width: 10)))
    ex1_is_stbepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(223, width: 10)))
    ex1_is_stbu <= (ex1_instr_q[31..26] == lit(39, width: 6))
    ex1_is_stbux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(247, width: 10)))
    ex1_is_stbx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(215, width: 10)))
    ex1_is_std <= (ex1_opcode_is_62 & (ex1_instr_q[1..0] == lit(0, width: 2)))
    ex1_is_stdbrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x294, width: 10)))
    ex1_is_stdcrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(214, width: 10)))
    ex1_is_stdepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(157, width: 10)))
    ex1_is_stdu <= (ex1_opcode_is_62 & (ex1_instr_q[1..0] == lit(1, width: 2)))
    ex1_is_stdux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(181, width: 10)))
    ex1_is_stdx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(149, width: 10)))
    ex1_is_sth <= (ex1_instr_q[31..26] == lit(44, width: 6))
    ex1_is_sthu <= (ex1_instr_q[31..26] == lit(45, width: 6))
    ex1_is_sthux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x1b7, width: 10)))
    ex1_is_sthx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x197, width: 10)))
    ex1_is_sthbrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x396, width: 10)))
    ex1_is_sthcrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x2d6, width: 10)))
    ex1_is_sthepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x19f, width: 10)))
    ex1_is_stmw <= (ex1_instr_q[31..26] == lit(47, width: 6))
    ex1_is_stswi <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x2d5, width: 10)))
    ex1_is_stswx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x295, width: 10)))
    ex1_is_stw <= (ex1_instr_q[31..26] == lit(36, width: 6))
    ex1_is_stwbrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x296, width: 10)))
    ex1_is_stwcrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(150, width: 10)))
    ex1_is_stwepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(159, width: 10)))
    ex1_is_stwu <= (ex1_instr_q[31..26] == lit(37, width: 6))
    ex1_is_stwux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(183, width: 10)))
    ex1_is_stwx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(151, width: 10)))
    ex1_is_subf <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(40, width: 9)))
    ex1_is_subfc <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(8, width: 9)))
    ex1_is_subfe <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(136, width: 9)))
    ex1_is_subfic <= (ex1_instr_q[31..26] == lit(8, width: 6))
    ex1_is_subfme <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(232, width: 9)))
    ex1_is_subfze <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(200, width: 9)))
    ex1_is_td <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(68, width: 10)))
    ex1_is_tdi <= (ex1_instr_q[31..26] == lit(2, width: 6))
    ex1_is_tw <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(4, width: 10)))
    ex1_is_twi <= (ex1_instr_q[31..26] == lit(3, width: 6))
    ex1_is_xori <= (ex1_instr_q[31..26] == lit(26, width: 6))
    ex1_is_xoris <= (ex1_instr_q[31..26] == lit(27, width: 6))
    _siv_21 = cat(
      exx_act_latch_scout[1..0], ex1_s3_type_latch_scout, ex1_t1_v_latch_scout, ex1_t2_v_latch_scout,
      ex1_t3_v_latch_scout, ex1_t1_p_latch_scout, ex1_t2_p_latch_scout, ex1_t3_p_latch_scout,
      ex1_instr_latch_scout, ex1_ucode_latch_scout, ex1_itag_latch_scout, ex2_add_ci_sel_latch_scout,
      ex2_itag_latch_scout, ex2_t1_p_latch_scout, ex2_t2_p_latch_scout, ex2_t3_p_latch_scout,
      ex2_instr_latch_scout, ex2_gpr_we_latch_scout, ex2_xer_we_latch_scout, ex2_cr_we_latch_scout,
      ex2_opsize_latch_scout, ex2_is_lswx_latch_scout, ex2_is_stswx_latch_scout, ex3_t1_p_latch_scout,
      ex3_t2_p_latch_scout, ex3_t3_p_latch_scout, ex3_itag_latch_scout, ex3_gpr_we_latch_scout,
      ex3_xer_we_latch_scout, ex3_cr_we_latch_scout, ex3_illeg_lswx_latch_scout,
      ex3_strg_noop_latch_scout, cp_flush_latch_scout, ex0_val_latch_scout, ex1_val_latch_scout,
      ex2_val_latch_scout, ex3_val_latch_scout, ex2_stq_val_latch_scout, ex2_xer_val_latch_scout,
      msr_cm_latch_scout, ex3_ram_active_latch_scout, ex2_dvc_mask_latch_scout
    )
    siv <= cat(_siv_21, scan_in)
    scan_out <= exx_act_latch_scout[2]
    unused <= reduce_or(cat(ex2_num_bytes_plus3[1..0], rv_xu1_ex0_t2_p[5..4], rv_xu1_ex0_t3_p[5]))
    exx_act_latch_act <= lit(1, width: 1)
    exx_act_latch_scin <= cat(exx_act_latch_scout[1..0], ex1_s3_type_latch_scout[2])
    ex1_s3_type_latch_act <= exx_act_3_3
    ex1_s3_type_latch_scin <= cat(ex1_s3_type_latch_scout[1..0], ex1_t1_v_latch_scout)
    ex1_t1_v_latch_act <= exx_act_3_3
    ex1_t1_v_latch_scin <= ex1_t2_v_latch_scout
    ex1_t2_v_latch_act <= exx_act_3_3
    ex1_t2_v_latch_scin <= ex1_t3_v_latch_scout
    ex1_t3_v_latch_act <= exx_act_3_3
    ex1_t3_v_latch_scin <= ex1_t1_p_latch_scout[5]
    ex1_t1_p_latch_act <= exx_act_3_3
    ex1_t1_p_latch_scin <= cat(ex1_t1_p_latch_scout[4..0], ex1_t2_p_latch_scout[3])
    ex1_t2_p_latch_act <= exx_act_3_3
    ex1_t2_p_latch_scin <= cat(ex1_t2_p_latch_scout[2..0], ex1_t3_p_latch_scout[4])
    ex1_t2_p_latch_din <= rv_xu1_ex0_t2_p[3..0]
    ex1_t3_p_latch_act <= exx_act_3_3
    ex1_t3_p_latch_scin <= cat(ex1_t3_p_latch_scout[3..0], ex1_instr_latch_scout[31])
    ex1_t3_p_latch_din <= rv_xu1_ex0_t3_p[4..0]
    ex1_instr_latch_act <= exx_act_3_3
    ex1_instr_latch_scin <= cat(ex1_instr_latch_scout[30..0], ex1_ucode_latch_scout)
    ex1_ucode_latch_act <= exx_act_3_3
    ex1_ucode_latch_scin <= ex1_itag_latch_scout[6]
    ex1_itag_latch_act <= exx_act_3_3
    ex1_itag_latch_scin <= cat(ex1_itag_latch_scout[5..0], ex2_add_ci_sel_latch_scout[1])
    ex2_add_ci_sel_latch_act <= exx_act_2_2
    ex2_add_ci_sel_latch_scin <= cat(ex2_add_ci_sel_latch_scout[0], ex2_itag_latch_scout[6])
    ex2_itag_latch_act <= exx_act_2_2
    ex2_itag_latch_scin <= cat(ex2_itag_latch_scout[5..0], ex2_t1_p_latch_scout[5])
    ex2_t1_p_latch_act <= exx_act_2_2
    ex2_t1_p_latch_scin <= cat(ex2_t1_p_latch_scout[4..0], ex2_t2_p_latch_scout[3])
    ex2_t2_p_latch_act <= exx_act_2_2
    ex2_t2_p_latch_scin <= cat(ex2_t2_p_latch_scout[2..0], ex2_t3_p_latch_scout[4])
    ex2_t3_p_latch_act <= exx_act_2_2
    ex2_t3_p_latch_scin <= cat(ex2_t3_p_latch_scout[3..0], ex2_instr_latch_scout[14])
    ex2_instr_latch_act <= exx_act_2_2
    ex2_instr_latch_scin <= cat(ex2_instr_latch_scout[13..0], ex2_gpr_we_latch_scout)
    ex2_instr_latch_din <= ex1_instr_q[25..11]
    ex2_gpr_we_latch_act <= exx_act_2_2
    ex2_gpr_we_latch_scin <= ex2_xer_we_latch_scout
    ex2_xer_we_latch_act <= exx_act_2_2
    ex2_xer_we_latch_scin <= ex2_cr_we_latch_scout
    ex2_cr_we_latch_act <= exx_act_2_2
    ex2_cr_we_latch_scin <= ex2_opsize_latch_scout[3]
    ex2_opsize_latch_act <= exx_act_2_2
    ex2_opsize_latch_scin <= cat(ex2_opsize_latch_scout[2..0], ex2_is_lswx_latch_scout)
    ex2_is_lswx_latch_act <= exx_act_2_2
    ex2_is_lswx_latch_scin <= ex2_is_stswx_latch_scout
    ex2_is_stswx_latch_act <= exx_act_2_2
    ex2_is_stswx_latch_scin <= ex3_t1_p_latch_scout[5]
    ex3_t1_p_latch_act <= exx_act_1_1
    ex3_t1_p_latch_scin <= cat(ex3_t1_p_latch_scout[4..0], ex3_t2_p_latch_scout[3])
    ex3_t2_p_latch_act <= exx_act_1_1
    ex3_t2_p_latch_scin <= cat(ex3_t2_p_latch_scout[2..0], ex3_t3_p_latch_scout[4])
    ex3_t3_p_latch_act <= exx_act_1_1
    ex3_t3_p_latch_scin <= cat(ex3_t3_p_latch_scout[3..0], ex3_itag_latch_scout[6])
    ex3_itag_latch_act <= exx_act_1_1
    ex3_itag_latch_scin <= cat(ex3_itag_latch_scout[5..0], ex3_gpr_we_latch_scout)
    ex3_gpr_we_latch_act <= lit(1, width: 1)
    ex3_gpr_we_latch_scin <= ex3_xer_we_latch_scout
    ex3_xer_we_latch_act <= lit(1, width: 1)
    ex3_xer_we_latch_scin <= ex3_cr_we_latch_scout
    ex3_cr_we_latch_act <= lit(1, width: 1)
    ex3_cr_we_latch_scin <= ex3_illeg_lswx_latch_scout
    ex3_illeg_lswx_latch_act <= exx_act_1_1
    ex3_illeg_lswx_latch_scin <= ex3_strg_noop_latch_scout
    ex3_strg_noop_latch_act <= exx_act_1_1
    ex3_strg_noop_latch_scin <= cp_flush_latch_scout
    cp_flush_latch_act <= lit(1, width: 1)
    cp_flush_latch_scin <= ex0_val_latch_scout
    ex0_val_latch_act <= lit(1, width: 1)
    ex0_val_latch_scin <= ex1_val_latch_scout
    ex1_val_latch_act <= lit(1, width: 1)
    ex1_val_latch_scin <= ex2_val_latch_scout
    ex2_val_latch_act <= lit(1, width: 1)
    ex2_val_latch_scin <= ex3_val_latch_scout
    ex3_val_latch_act <= lit(1, width: 1)
    ex3_val_latch_scin <= ex2_stq_val_latch_scout
    ex2_stq_val_latch_act <= lit(1, width: 1)
    ex2_stq_val_latch_scin <= ex2_xer_val_latch_scout
    ex2_xer_val_latch_act <= exx_act_2_2
    ex2_xer_val_latch_scin <= msr_cm_latch_scout
    msr_cm_latch_act <= lit(1, width: 1)
    msr_cm_latch_scin <= ex3_ram_active_latch_scout
    ex3_ram_active_latch_act <= lit(1, width: 1)
    ex3_ram_active_latch_scin <= ex2_dvc_mask_latch_scout[7]
    ex2_dvc_mask_latch_act <= exx_act_2_2
    ex2_dvc_mask_latch_scin <= cat(ex2_dvc_mask_latch_scout[6..0], scan_in)
    exx_act_0_0 <= exx_act_q[0]
    exx_act_1_1 <= exx_act_q[1]
    exx_act_2_2 <= exx_act_q[2]
    exx_act_3_3 <= reduce_or(ex0_val_q)
    exx_act <= cat(exx_act_3_3, exx_act_2_2, exx_act_1_1, exx_act_0_0)
    ex1_add_ci_sel_0_0 <= (((((ex1_is_subf | ex1_is_subfc) | ex1_is_subfic) | ex1_is_neg) | ex1_alu_cmp) | ex1_any_trap)
    ex1_add_ci_sel_1_1 <= (((((ex1_is_adde | ex1_is_addme) | ex1_is_addze) | ex1_is_subfme) | ex1_is_subfze) | ex1_is_subfe)
    ex1_add_ci_sel <= cat(ex1_add_ci_sel_1_1, ex1_add_ci_sel_0_0)
    ex1_opsize_0_0 <= (((((ex1_is_stb | ex1_is_stbu) | ex1_is_stbux) | ex1_is_stbx) | ex1_is_stbepx) | ex1_is_stbcrx)
    ex1_opsize_1_1 <= ((((((ex1_is_sth | ex1_is_sthbrx) | ex1_is_sthcrx) | ex1_is_sthu) | ex1_is_sthux) | ex1_is_sthx) | ex1_is_sthepx)
    ex1_opsize_2_2 <= ((((((ex1_is_stw | ex1_is_stwbrx) | ex1_is_stwcrx) | ex1_is_stwu) | ex1_is_stwux) | ex1_is_stwx) | ex1_is_stwepx)
    ex1_opsize_3_3 <= _ex1_any_store_14
    ex1_opsize <= cat(ex1_opsize_3_3, ex1_opsize_2_2, ex1_opsize_1_1, ex1_opsize_0_0)
    sov <= cat(
      exx_act_latch_scout, ex1_s3_type_latch_scout, ex1_t1_v_latch_scout, ex1_t2_v_latch_scout,
      ex1_t3_v_latch_scout, ex1_t1_p_latch_scout, ex1_t2_p_latch_scout, ex1_t3_p_latch_scout,
      ex1_instr_latch_scout, ex1_ucode_latch_scout, ex1_itag_latch_scout, ex2_add_ci_sel_latch_scout,
      ex2_itag_latch_scout, ex2_t1_p_latch_scout, ex2_t2_p_latch_scout, ex2_t3_p_latch_scout,
      ex2_instr_latch_scout, ex2_gpr_we_latch_scout, ex2_xer_we_latch_scout, ex2_cr_we_latch_scout,
      ex2_opsize_latch_scout, ex2_is_lswx_latch_scout, ex2_is_stswx_latch_scout, ex3_t1_p_latch_scout,
      ex3_t2_p_latch_scout, ex3_t3_p_latch_scout, ex3_itag_latch_scout, ex3_gpr_we_latch_scout,
      ex3_xer_we_latch_scout, ex3_cr_we_latch_scout, ex3_illeg_lswx_latch_scout,
      ex3_strg_noop_latch_scout, cp_flush_latch_scout, ex0_val_latch_scout, ex1_val_latch_scout,
      ex2_val_latch_scout, ex3_val_latch_scout, ex2_stq_val_latch_scout, ex2_xer_val_latch_scout,
      msr_cm_latch_scout, ex3_ram_active_latch_scout, ex2_dvc_mask_latch_scout
    )
  end
end
