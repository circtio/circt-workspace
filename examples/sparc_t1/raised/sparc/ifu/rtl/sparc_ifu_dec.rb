# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_dec.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_dec.v:30 (fixed configuration)
class SparcIfuDec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_dec"
  end

  output :so
  output :ifu_exu_aluop_d, width: 3
  output :ifu_exu_invert_d
  output :ifu_exu_useimm_d
  output :ifu_exu_usecin_d
  output :ifu_exu_enshift_d
  output :ifu_exu_tagop_d
  output :ifu_exu_tv_d
  output :ifu_exu_muls_d
  output :ifu_exu_ialign_d
  output :ifu_exu_range_check_jlret_d
  output :ifu_exu_range_check_other_d
  output :ifu_exu_shiftop_d, width: 3
  output :ifu_exu_muldivop_d, width: 5
  output :ifu_exu_wen_d
  output :ifu_exu_setcc_d
  output :ifu_exu_rd_ifusr_e
  output :ifu_exu_rd_exusr_e
  output :ifu_exu_rd_ffusr_e
  output :ifu_exu_rs1_vld_d
  output :ifu_exu_rs2_vld_d
  output :ifu_exu_rs3e_vld_d
  output :ifu_exu_rs3o_vld_d
  output :ifu_exu_use_rsr_e_l
  output :ifu_exu_save_d
  output :ifu_exu_restore_d
  output :ifu_exu_return_d
  output :ifu_exu_flushw_e
  output :ifu_exu_saved_e
  output :ifu_exu_restored_e
  output :ifu_tlu_rsr_inst_d
  output :ifu_lsu_wsr_inst_d
  output :ifu_exu_wsr_inst_d
  output :ifu_tlu_done_inst_d
  output :ifu_tlu_retry_inst_d
  output :ifu_lsu_ld_inst_e
  output :ifu_lsu_st_inst_e
  output :ifu_lsu_pref_inst_e
  output :ifu_lsu_alt_space_e
  output :ifu_lsu_alt_space_d
  output :ifu_tlu_alt_space_d
  output :ifu_lsu_memref_d
  output :ifu_lsu_sign_ext_e
  output :ifu_lsu_ldstub_e
  output :ifu_lsu_casa_e
  output :ifu_exu_casa_d
  output :ifu_lsu_swap_e
  output :ifu_tlu_mb_inst_e
  output :ifu_tlu_sir_inst_m
  output :ifu_tlu_flsh_inst_e
  output :ifu_lsu_ldst_dbl_e
  output :ifu_lsu_ldst_fp_e
  output :ifu_lsu_ldst_size_e, width: 2
  output :ifu_ffu_fpop1_d
  output :ifu_ffu_visop_d
  output :ifu_ffu_fpop2_d
  output :ifu_ffu_fld_d
  output :ifu_ffu_fst_d
  output :ifu_ffu_ldst_size_d
  output :ifu_ffu_ldfsr_d
  output :ifu_ffu_ldxfsr_d
  output :ifu_ffu_stfsr_d
  output :ifu_ffu_quad_op_e
  output :dec_fcl_rdsr_sel_pc_d
  output :dec_fcl_rdsr_sel_thr_d
  output :dec_imd_call_inst_d
  output :dtu_fcl_flush_sonly_e
  output :dtu_fcl_illinst_e
  output :dtu_fcl_fpdis_e
  output :dtu_fcl_privop_e
  output :dtu_fcl_imask_hit_e
  output :dtu_fcl_br_inst_d
  output :dtu_fcl_sir_inst_e
  output :dtu_ifq_kill_latest_d
  output :dec_swl_wrt_tcr_w
  output :dec_swl_wrtfprs_w
  output :dec_swl_ll_done_d
  output :dec_swl_br_done_d
  output :dec_swl_rdsr_sel_thr_d
  output :dec_swl_ld_inst_d
  output :dec_swl_sta_inst_e
  output :dec_swl_std_inst_d
  output :dec_swl_st_inst_d
  output :dec_swl_fpop_d
  output :dec_swl_allfp_d
  output :dec_swl_frf_upper_d
  output :dec_swl_frf_lower_d
  output :dec_swl_div_inst_d
  output :dec_swl_mul_inst_d
  output :wsr_fixed_inst_w
  output :ifu_exu_sethi_inst_d
  output :dec_dcl_cctype_d, width: 3
  input :rclk
  input :se
  input :si
  input :dtu_inst_d, width: 32
  input :erb_dtu_imask, width: 39
  input :swl_dec_ibe_e
  input :dtu_inst_anull_e
  input :lsu_ifu_ldsta_internal_e
  input :fcl_dtu_tlzero_d
  input :fcl_dtu_privmode_d
  input :fcl_dtu_hprivmode_d
  input :fcl_dtu_inst_vld_d
  input :fcl_dtu_ely_inst_vld_d
  input :fcl_dec_intr_vld_d
  input :fcl_dtu_inst_vld_e
  input :fcl_dec_dslot_s
  input :swl_dec_mulbusy_e
  input :swl_dec_fpbusy_e
  input :swl_dec_divbusy_e
  input :swl_dec_fp_enable_d

  wire :op, width: 2
  wire :op2, width: 3
  wire :op3, width: 6
  wire :opf, width: 9
  wire :brsethi_inst
  wire :call_inst
  wire :arith_inst
  wire :mem_inst
  wire :sethi_or_nop
  wire :op3_lo, width: 16
  wire :op3_hi, width: 4
  wire :dbr_inst_d
  wire :ibr_inst_d
  wire :jmpl_inst_d
  wire :retn_inst_d
  wire :sethi_inst_d
  wire :rdsr_done_d
  wire :rdpr_done_d
  wire :dslot_d
  wire :use_rsr_d_l
  wire :flushw_d
  wire :saved_d
  wire :restored_d
  wire :save_retn_done_d
  wire :privop_d
  wire :privop_e
  wire :hprivop_d
  wire :hprivop_e
  wire :valid_hp_rs_d
  wire :valid_hp_rd_d
  wire :inv_reg_access_d
  wire :rsvchk_fail_d
  wire :ill_inst_d
  wire :ill_inst_e
  wire :inst12_5_nonzero_d
  wire :inst11_8_nonzero_d
  wire :inst9_5_nonzero_d
  wire :rs2_nonzero_d
  wire :state_chg_inst_d
  wire :state_chg_inst_e
  wire :flush_inst_d
  wire :cctype_sel_imov
  wire :cctype_sel_fmov
  wire :cctype_sel_bcc
  wire :cctype_sel_bpcc
  wire :rs1_vld_d
  wire :rs2_vld_d
  wire :rs3_vld_d
  wire :rs4_vld_d
  wire :rs1, width: 5
  wire :rd, width: 5
  wire :rs1_00
  wire :rs1_01
  wire :rs1_02
  wire :rs1_05
  wire :rs1_06
  wire :rs1_07
  wire :rs1_09_0e
  wire :rs1_0f
  wire :rs1_10
  wire :rs1_12
  wire :rs1_13
  wire :rs1_14_15
  wire :rs1_16_17
  wire :rs1_19
  wire :rs1_1a
  wire :rs1_1b
  wire :rs1_1c_1f
  wire :rd_00
  wire :rd_01
  wire :rd_04
  wire :rd_05
  wire :rd_06
  wire :rd_07
  wire :rd_09
  wire :rd_0f
  wire :rd_10
  wire :rd_11
  wire :rd_12
  wire :rd_13
  wire :rd_18
  wire :rd_1a
  wire :rd_1b
  wire :rd_1c_1f
  wire :rd_1f
  wire :rs1_1f
  wire :fcn0
  wire :rd_ifusr_d
  wire :rd_ifusr_e
  wire :rd_ffusr_d
  wire :rd_ffusr_e
  wire :rd_exusr_d
  wire :rd_exusr_e
  wire :wsr_fixed_inst_e
  wire :wsr_fixed_inst_m
  wire :wsr_inst_next_e
  wire :wsr_fixed_inst_d
  wire :wrt_tcr_d
  wire :wrt_tcr_e
  wire :wrt_tcr_qual_e
  wire :wrt_tcr_m
  wire :wrt_fprs_d
  wire :wrt_fprs_e
  wire :wrt_fprs_qual_e
  wire :wrt_fprs_m
  wire :prefetch
  wire :impl_prefetch
  wire :illegal_prefetch
  wire :noop_prefetch
  wire :pref_done_d
  wire :prefetch_d
  wire :prefetch_e
  wire :lstype_d, width: 3
  wire :lstype_e, width: 3
  wire :lssize_d, width: 2
  wire :ldst_dbl_d
  wire :ldst_fp_d
  wire :sta_inst_d
  wire :sta_nostf_d
  wire :sta_inst_e
  wire :sta_nostf_e
  wire :sext_d
  wire :ldstub_d
  wire :casa_d
  wire :casa_e
  wire :swap_d
  wire :mb_mask_d
  wire :mb_inst_d
  wire :mb_inst_e
  wire :sir_inst_d
  wire :sir_inst_e
  wire :flag_sir_d
  wire :flag_sir_e
  wire :fpld_d
  wire :fpop1_d
  wire :visop_d
  wire :int_align_d
  wire :fpop2_d
  wire :quad_ffuop_d
  wire :allfp_d
  wire :any_fpinst_d
  wire :fpdis_trap_d
  wire :fpdis_trap_e
  wire :fcc_mov_d
  wire :fcc_branch_d
  wire :rs2_hit
  wire :opf_hit
  wire :ibit_hit
  wire :rs1_hit
  wire :op3_hit
  wire :rd_hit
  wire :op_hit
  wire :imask_hit
  wire :imask_hit_e
  wire :clk
  wire :cctype_mux_in0, width: 3
  wire :cctype_mux_in1, width: 3
  wire :cctype_mux_in2, width: 3
  wire :cctype_mux_in3, width: 3
  wire :qope_ff_si
  wire :fpdise_ff_si
  wire :wre_ff_si
  wire :wrm_ff_si
  wire :wrw_ff_si
  wire :rdsre_ff_si
  wire :flsh_ff_si
  wire :schg_ff_si
  wire :sta_ff_si
  wire :stanf_ff_si
  wire :ds_ff_si
  wire :ifusr_ff_si
  wire :ffusr_ff_si
  wire :exusr_ff_si
  wire :tcre_ff_si
  wire :tcrm_ff_si
  wire :tcrw_ff_si
  wire :fprse_ff_si
  wire :fprsm_ff_si
  wire :fprsw_ff_si
  wire :savd_ff_si
  wire :restd_ff_si
  wire :flushw_ff_si
  wire :sire_ff_si
  wire :sirm_ff_si
  wire :prope_ff_si
  wire :hprope_ff_si
  wire :illinste_ff_si
  wire :lstype_reg_si, width: 3
  wire :lssize_reg_si, width: 2
  wire :lsfp_reg_si
  wire :lsdbl_reg_si
  wire :sext_reg_si
  wire :casa_reg_si
  wire :ldstub_reg_si
  wire :swap_reg_si
  wire :pfe_ff_si
  wire :mb_ff_si
  wire :imsk_ff_si
  wire :op3_hi_0_0
  wire :op3_hi_1_1
  wire :op3_hi_2_2
  wire :op3_hi_3_3
  wire :op3_lo_0_0
  wire :op3_lo_1_1
  wire :op3_lo_2_2
  wire :op3_lo_3_3
  wire :op3_lo_4_4
  wire :op3_lo_5_5
  wire :op3_lo_6_6
  wire :op3_lo_7_7
  wire :op3_lo_8_8
  wire :op3_lo_9_9
  wire :op3_lo_10_10
  wire :op3_lo_11_11
  wire :op3_lo_12_12
  wire :op3_lo_13_13
  wire :op3_lo_14_14
  wire :op3_lo_15_15
  wire :ifu_exu_aluop_d_0_0
  wire :ifu_exu_aluop_d_1_1
  wire :ifu_exu_aluop_d_2_2
  wire :ifu_exu_shiftop_d_0_0
  wire :ifu_exu_shiftop_d_1_1
  wire :ifu_exu_shiftop_d_2_2
  wire :ifu_exu_muldivop_d_0_0
  wire :ifu_exu_muldivop_d_1_1
  wire :ifu_exu_muldivop_d_2_2
  wire :ifu_exu_muldivop_d_3_3
  wire :ifu_exu_muldivop_d_4_4
  wire :lstype_d_0_0
  wire :lstype_d_1_1
  wire :lstype_d_2_2
  wire :lssize_d_0_0
  wire :lssize_d_1_1

  instance :cctype_mux, Mux4ds115, SIZE: 3
  port [:cctype_mux, :dout] => :dec_dcl_cctype_d
  port :cctype_mux_in0 => [:cctype_mux, :in0]
  port :cctype_mux_in1 => [:cctype_mux, :in1]
  port :cctype_mux_in2 => [:cctype_mux, :in2]
  port :cctype_mux_in3 => [:cctype_mux, :in3]
  port :cctype_sel_imov => [:cctype_mux, :sel0]
  port :cctype_sel_fmov => [:cctype_mux, :sel1]
  port :cctype_sel_bcc => [:cctype_mux, :sel2]
  port :cctype_sel_bpcc => [:cctype_mux, :sel3]

  instance :qope_ff, DffS0, SIZE: 1
  port :quad_ffuop_d => [:qope_ff, :din]
  port :clk => [:qope_ff, :clk]
  port [:qope_ff, :q] => :ifu_ffu_quad_op_e
  port :se => [:qope_ff, :se]
  port :qope_ff_si => [:qope_ff, :si]

  instance :fpdise_ff, DffS0, SIZE: 1
  port :fpdis_trap_d => [:fpdise_ff, :din]
  port :clk => [:fpdise_ff, :clk]
  port [:fpdise_ff, :q] => :fpdis_trap_e
  port :se => [:fpdise_ff, :se]
  port :fpdise_ff_si => [:fpdise_ff, :si]

  instance :wre_ff, DffS0, SIZE: 1
  port :wsr_fixed_inst_d => [:wre_ff, :din]
  port :clk => [:wre_ff, :clk]
  port [:wre_ff, :q] => :wsr_fixed_inst_e
  port :se => [:wre_ff, :se]
  port :wre_ff_si => [:wre_ff, :si]

  instance :wrm_ff, DffS0, SIZE: 1
  port :wsr_inst_next_e => [:wrm_ff, :din]
  port :clk => [:wrm_ff, :clk]
  port [:wrm_ff, :q] => :wsr_fixed_inst_m
  port :se => [:wrm_ff, :se]
  port :wrm_ff_si => [:wrm_ff, :si]

  instance :wrw_ff, DffS0, SIZE: 1
  port :wsr_fixed_inst_m => [:wrw_ff, :din]
  port :clk => [:wrw_ff, :clk]
  port [:wrw_ff, :q] => :wsr_fixed_inst_w
  port :se => [:wrw_ff, :se]
  port :wrw_ff_si => [:wrw_ff, :si]

  instance :rdsre_ff, DffS0, SIZE: 1
  port :use_rsr_d_l => [:rdsre_ff, :din]
  port :clk => [:rdsre_ff, :clk]
  port [:rdsre_ff, :q] => :ifu_exu_use_rsr_e_l
  port :se => [:rdsre_ff, :se]
  port :rdsre_ff_si => [:rdsre_ff, :si]

  instance :flsh_ff, DffS0, SIZE: 1
  port :flush_inst_d => [:flsh_ff, :din]
  port :clk => [:flsh_ff, :clk]
  port [:flsh_ff, :q] => :ifu_tlu_flsh_inst_e
  port :se => [:flsh_ff, :se]
  port :flsh_ff_si => [:flsh_ff, :si]

  instance :schg_ff, DffS0, SIZE: 1
  port :state_chg_inst_d => [:schg_ff, :din]
  port :clk => [:schg_ff, :clk]
  port [:schg_ff, :q] => :state_chg_inst_e
  port :se => [:schg_ff, :se]
  port :schg_ff_si => [:schg_ff, :si]

  instance :sta_ff, DffS0, SIZE: 1
  port :sta_inst_d => [:sta_ff, :din]
  port :clk => [:sta_ff, :clk]
  port [:sta_ff, :q] => :sta_inst_e
  port :se => [:sta_ff, :se]
  port :sta_ff_si => [:sta_ff, :si]

  instance :stanf_ff, DffS0, SIZE: 1
  port :sta_nostf_d => [:stanf_ff, :din]
  port :clk => [:stanf_ff, :clk]
  port [:stanf_ff, :q] => :sta_nostf_e
  port :se => [:stanf_ff, :se]
  port :stanf_ff_si => [:stanf_ff, :si]

  instance :ds_ff, DffS0, SIZE: 1
  port :fcl_dec_dslot_s => [:ds_ff, :din]
  port :clk => [:ds_ff, :clk]
  port [:ds_ff, :q] => :dslot_d
  port :se => [:ds_ff, :se]
  port :ds_ff_si => [:ds_ff, :si]

  instance :ifusr_ff, DffS0, SIZE: 1
  port :rd_ifusr_d => [:ifusr_ff, :din]
  port :clk => [:ifusr_ff, :clk]
  port [:ifusr_ff, :q] => :rd_ifusr_e
  port :se => [:ifusr_ff, :se]
  port :ifusr_ff_si => [:ifusr_ff, :si]

  instance :ffusr_ff, DffS0, SIZE: 1
  port :rd_ffusr_d => [:ffusr_ff, :din]
  port :clk => [:ffusr_ff, :clk]
  port [:ffusr_ff, :q] => :rd_ffusr_e
  port :se => [:ffusr_ff, :se]
  port :ffusr_ff_si => [:ffusr_ff, :si]

  instance :exusr_ff, DffS0, SIZE: 1
  port :rd_exusr_d => [:exusr_ff, :din]
  port :clk => [:exusr_ff, :clk]
  port [:exusr_ff, :q] => :rd_exusr_e
  port :se => [:exusr_ff, :se]
  port :exusr_ff_si => [:exusr_ff, :si]

  instance :tcre_ff, DffS0, SIZE: 1
  port :wrt_tcr_d => [:tcre_ff, :din]
  port :clk => [:tcre_ff, :clk]
  port [:tcre_ff, :q] => :wrt_tcr_e
  port :se => [:tcre_ff, :se]
  port :tcre_ff_si => [:tcre_ff, :si]

  instance :tcrm_ff, DffS0, SIZE: 1
  port :wrt_tcr_qual_e => [:tcrm_ff, :din]
  port :clk => [:tcrm_ff, :clk]
  port [:tcrm_ff, :q] => :wrt_tcr_m
  port :se => [:tcrm_ff, :se]
  port :tcrm_ff_si => [:tcrm_ff, :si]

  instance :tcrw_ff, DffS0, SIZE: 1
  port :wrt_tcr_m => [:tcrw_ff, :din]
  port :clk => [:tcrw_ff, :clk]
  port [:tcrw_ff, :q] => :dec_swl_wrt_tcr_w
  port :se => [:tcrw_ff, :se]
  port :tcrw_ff_si => [:tcrw_ff, :si]

  instance :fprse_ff, DffS0, SIZE: 1
  port :wrt_fprs_d => [:fprse_ff, :din]
  port :clk => [:fprse_ff, :clk]
  port [:fprse_ff, :q] => :wrt_fprs_e
  port :se => [:fprse_ff, :se]
  port :fprse_ff_si => [:fprse_ff, :si]

  instance :fprsm_ff, DffS0, SIZE: 1
  port :wrt_fprs_qual_e => [:fprsm_ff, :din]
  port :clk => [:fprsm_ff, :clk]
  port [:fprsm_ff, :q] => :wrt_fprs_m
  port :se => [:fprsm_ff, :se]
  port :fprsm_ff_si => [:fprsm_ff, :si]

  instance :fprsw_ff, DffS0, SIZE: 1
  port :wrt_fprs_m => [:fprsw_ff, :din]
  port :clk => [:fprsw_ff, :clk]
  port [:fprsw_ff, :q] => :dec_swl_wrtfprs_w
  port :se => [:fprsw_ff, :se]
  port :fprsw_ff_si => [:fprsw_ff, :si]

  instance :savd_ff, DffS0, SIZE: 1
  port :saved_d => [:savd_ff, :din]
  port :clk => [:savd_ff, :clk]
  port [:savd_ff, :q] => :ifu_exu_saved_e
  port :se => [:savd_ff, :se]
  port :savd_ff_si => [:savd_ff, :si]

  instance :restd_ff, DffS0, SIZE: 1
  port :restored_d => [:restd_ff, :din]
  port :clk => [:restd_ff, :clk]
  port [:restd_ff, :q] => :ifu_exu_restored_e
  port :se => [:restd_ff, :se]
  port :restd_ff_si => [:restd_ff, :si]

  instance :flushw_ff, DffS0, SIZE: 1
  port :flushw_d => [:flushw_ff, :din]
  port :clk => [:flushw_ff, :clk]
  port [:flushw_ff, :q] => :ifu_exu_flushw_e
  port :se => [:flushw_ff, :se]
  port :flushw_ff_si => [:flushw_ff, :si]

  instance :sire_ff, DffS0, SIZE: 1
  port :flag_sir_d => [:sire_ff, :din]
  port :clk => [:sire_ff, :clk]
  port [:sire_ff, :q] => :sir_inst_e
  port :se => [:sire_ff, :se]
  port :sire_ff_si => [:sire_ff, :si]

  instance :sirm_ff, DffS0, SIZE: 1
  port :flag_sir_e => [:sirm_ff, :din]
  port :clk => [:sirm_ff, :clk]
  port [:sirm_ff, :q] => :ifu_tlu_sir_inst_m
  port :se => [:sirm_ff, :se]
  port :sirm_ff_si => [:sirm_ff, :si]

  instance :prope_ff, DffS0, SIZE: 1
  port :privop_d => [:prope_ff, :din]
  port :clk => [:prope_ff, :clk]
  port [:prope_ff, :q] => :privop_e
  port :se => [:prope_ff, :se]
  port :prope_ff_si => [:prope_ff, :si]

  instance :hprope_ff, DffS0, SIZE: 1
  port :hprivop_d => [:hprope_ff, :din]
  port :clk => [:hprope_ff, :clk]
  port [:hprope_ff, :q] => :hprivop_e
  port :se => [:hprope_ff, :se]
  port :hprope_ff_si => [:hprope_ff, :si]

  instance :illinste_ff, DffS0, SIZE: 1
  port :ill_inst_d => [:illinste_ff, :din]
  port :clk => [:illinste_ff, :clk]
  port [:illinste_ff, :q] => :ill_inst_e
  port :se => [:illinste_ff, :se]
  port :illinste_ff_si => [:illinste_ff, :si]

  instance :lstype_reg, DffS67, SIZE: 3
  port :lstype_d => [:lstype_reg, :din]
  port :clk => [:lstype_reg, :clk]
  port [:lstype_reg, :q] => :lstype_e
  port :se => [:lstype_reg, :se]
  port :lstype_reg_si => [:lstype_reg, :si]

  instance :lssize_reg, DffS76, SIZE: 2
  port :lssize_d => [:lssize_reg, :din]
  port :clk => [:lssize_reg, :clk]
  port [:lssize_reg, :q] => :ifu_lsu_ldst_size_e
  port :se => [:lssize_reg, :se]
  port :lssize_reg_si => [:lssize_reg, :si]

  instance :lsfp_reg, DffS0, SIZE: 1
  port :ldst_fp_d => [:lsfp_reg, :din]
  port :clk => [:lsfp_reg, :clk]
  port [:lsfp_reg, :q] => :ifu_lsu_ldst_fp_e
  port :se => [:lsfp_reg, :se]
  port :lsfp_reg_si => [:lsfp_reg, :si]

  instance :lsdbl_reg, DffS0, SIZE: 1
  port :ldst_dbl_d => [:lsdbl_reg, :din]
  port :clk => [:lsdbl_reg, :clk]
  port [:lsdbl_reg, :q] => :ifu_lsu_ldst_dbl_e
  port :se => [:lsdbl_reg, :se]
  port :lsdbl_reg_si => [:lsdbl_reg, :si]

  instance :sext_reg, DffS0, SIZE: 1
  port :sext_d => [:sext_reg, :din]
  port :clk => [:sext_reg, :clk]
  port [:sext_reg, :q] => :ifu_lsu_sign_ext_e
  port :se => [:sext_reg, :se]
  port :sext_reg_si => [:sext_reg, :si]

  instance :casa_reg, DffS0, SIZE: 1
  port :casa_d => [:casa_reg, :din]
  port :clk => [:casa_reg, :clk]
  port [:casa_reg, :q] => :casa_e
  port :se => [:casa_reg, :se]
  port :casa_reg_si => [:casa_reg, :si]

  instance :ldstub_reg, DffS0, SIZE: 1
  port :ldstub_d => [:ldstub_reg, :din]
  port :clk => [:ldstub_reg, :clk]
  port [:ldstub_reg, :q] => :ifu_lsu_ldstub_e
  port :se => [:ldstub_reg, :se]
  port :ldstub_reg_si => [:ldstub_reg, :si]

  instance :swap_reg, DffS0, SIZE: 1
  port :swap_d => [:swap_reg, :din]
  port :clk => [:swap_reg, :clk]
  port [:swap_reg, :q] => :ifu_lsu_swap_e
  port :se => [:swap_reg, :se]
  port :swap_reg_si => [:swap_reg, :si]

  instance :pfe_ff, DffS0, SIZE: 1
  port :prefetch_d => [:pfe_ff, :din]
  port :clk => [:pfe_ff, :clk]
  port [:pfe_ff, :q] => :prefetch_e
  port :se => [:pfe_ff, :se]
  port :pfe_ff_si => [:pfe_ff, :si]

  instance :mb_ff, DffS0, SIZE: 1
  port :mb_inst_d => [:mb_ff, :din]
  port :clk => [:mb_ff, :clk]
  port [:mb_ff, :q] => :mb_inst_e
  port :se => [:mb_ff, :se]
  port :mb_ff_si => [:mb_ff, :si]

  instance :imsk_ff, DffS0, SIZE: 1
  port :imask_hit => [:imsk_ff, :din]
  port :clk => [:imsk_ff, :clk]
  port [:imsk_ff, :q] => :imask_hit_e
  port :se => [:imsk_ff, :se]
  port :imsk_ff_si => [:imsk_ff, :si]

  behavior do
    clk <= rclk
    op <= dtu_inst_d[31..30]
    op2 <= dtu_inst_d[24..22]
    op3 <= dtu_inst_d[24..19]
    opf <= dtu_inst_d[13..5]
    brsethi_inst <= ((~op[1]) & (~op[0]))
    call_inst <= ((~op[1]) & op[0])
    arith_inst <= (op[1] & (~op[0]))
    mem_inst <= (op[1] & op[0])
    sethi_or_nop <= ((op2[2] & (~op2[1])) & (~op2[0]))
    dbr_inst_d <= ((brsethi_inst & (op2[1] | op2[0])) | call_inst)
    jmpl_inst_d <= ((arith_inst & op3_hi_3_3) & op3_lo_8_8)
    retn_inst_d <= ((arith_inst & op3_hi_3_3) & op3_lo_9_9)
    ibr_inst_d <= (jmpl_inst_d | retn_inst_d)
    sethi_inst_d <= (brsethi_inst & sethi_or_nop)
    ifu_exu_sethi_inst_d <= sethi_inst_d
    dec_swl_br_done_d <= (dbr_inst_d | jmpl_inst_d)
    dtu_fcl_br_inst_d <= (dbr_inst_d | ibr_inst_d)
    dec_imd_call_inst_d <= call_inst
    cctype_sel_imov <= (op[1] & (~op3[4]))
    cctype_sel_fmov <= (op[1] & op3[4])
    cctype_sel_bcc <= ((~op[1]) & op2[1])
    cctype_sel_bpcc <= ((~op[1]) & (~op2[1]))
    ifu_exu_invert_d <= (arith_inst & (((~op3[5]) & op3[2]) | (op3_hi_2_2 & (op3_lo_3_3 | op3_lo_1_1))))
    ifu_exu_usecin_d <= ((arith_inst & (~op3[5])) & op3[3])
    ifu_exu_tagop_d <= ((((arith_inst & op3_hi_2_2) & (~op3[3])) & (~op3[2])) & fcl_dtu_inst_vld_d)
    ifu_exu_tv_d <= (ifu_exu_tagop_d & op3[1])
    ifu_exu_muls_d <= ((((arith_inst & op3_hi_2_2) & op3_lo_4_4) & (~swl_dec_divbusy_e)) & fcl_dtu_ely_inst_vld_d)
    ifu_exu_range_check_other_d <= (mem_inst & (~prefetch))
    ifu_exu_range_check_jlret_d <= ((arith_inst & op3_hi_3_3) & (op3_lo_8_8 | op3_lo_9_9))
    ifu_exu_enshift_d <= ((arith_inst & op3_hi_2_2) & ((op3_lo_5_5 | op3_lo_6_6) | op3_lo_7_7))
    ifu_exu_setcc_d <= (arith_inst & ((op3_hi_1_1 & ((~op3[3]) | ((~op3[1]) & (~op3[0])))) | (op3_hi_2_2 & ((~op3[3]) & (~op3[2])))))
    _ifu_exu_wen_d_1 = ((((((~op3[3]) & (~op3_lo_4_4)) | (op3_lo_8_8 & (~rs1_0f))) | op3_lo_10_10) | op3_lo_9_9) | op3_lo_12_12)
    _ifu_exu_wen_d_2 = (((((~op3[5]) & (~op3[3])) | ((~op3[5]) & op3_lo_8_8)) | ((~op3[5]) & op3_lo_12_12)) | (op3_hi_2_2 & (_ifu_exu_wen_d_1 | op3_lo_15_15)))
    _ifu_exu_wen_d_3 = (_ifu_exu_wen_d_2 | (op3_hi_3_3 & (((op3_lo_8_8 | op3_lo_12_12) | op3_lo_13_13) | (op3_lo_6_6 & int_align_d))))
    ifu_exu_wen_d <= (((((~rd_00) & brsethi_inst) & sethi_or_nop) | (((~rd_00) & arith_inst) & _ifu_exu_wen_d_3)) | call_inst)
    _dec_swl_mul_inst_d_4 = ((op3_hi_0_0 & ((op3_lo_9_9 | op3_lo_10_10) | op3_lo_11_11)) | (op3_hi_1_1 & (op3_lo_10_10 | op3_lo_11_11)))
    dec_swl_mul_inst_d <= (arith_inst & _dec_swl_mul_inst_d_4)
    _dec_swl_div_inst_d_5 = ((op3_hi_0_0 & ((op3_lo_13_13 | op3_lo_14_14) | op3_lo_15_15)) | (op3_hi_2_2 & (op3_lo_13_13 | op3_lo_4_4)))
    dec_swl_div_inst_d <= (arith_inst & (_dec_swl_div_inst_d_5 | (op3_hi_1_1 & (op3_lo_14_14 | op3_lo_15_15))))
    int_align_d <= ((((((((~opf[8]) & (~opf[7])) & (~opf[6])) & (~opf[5])) & opf[4]) & opf[3]) & (~opf[2])) & (~opf[0]))
    ifu_exu_ialign_d <= ((((arith_inst & op3_hi_3_3) & op3_lo_6_6) & int_align_d) & fcl_dtu_inst_vld_d)
    fpop1_d <= ((arith_inst & op3_hi_3_3) & op3_lo_4_4)
    fpop2_d <= ((arith_inst & op3_hi_3_3) & op3_lo_5_5)
    visop_d <= ((arith_inst & op3_hi_3_3) & op3_lo_6_6)
    fpld_d <= (((mem_inst & op3[5]) & (~op3[3])) & (~op3[2]))
    dec_swl_fpop_d <= (((fpop1_d | fpop2_d) | fpld_d) | visop_d)
    allfp_d <= ((((fpop1_d | fpop2_d) | fpld_d) | visop_d) | (((mem_inst & op3[5]) & (~op3[3])) & op3[2]))
    dec_swl_allfp_d <= allfp_d
    ifu_ffu_ldfsr_d <= ((op3_lo_1_1 & op3_hi_2_2) & (~rd[0]))
    ifu_ffu_ldxfsr_d <= ((op3_lo_1_1 & op3_hi_2_2) & rd[0])
    ifu_ffu_stfsr_d <= (op3_lo_5_5 & op3_hi_2_2)
    ifu_ffu_fpop1_d <= ((fpop1_d & (~swl_dec_fpbusy_e)) & fcl_dtu_ely_inst_vld_d)
    ifu_ffu_fpop2_d <= ((fpop2_d & (~swl_dec_fpbusy_e)) & fcl_dtu_ely_inst_vld_d)
    ifu_ffu_visop_d <= ((visop_d & (~swl_dec_fpbusy_e)) & fcl_dtu_ely_inst_vld_d)
    ifu_ffu_fld_d <= (((((mem_inst & op3[5]) & (~op3[3])) & (~op3[2])) & fcl_dtu_ely_inst_vld_d) & (~swl_dec_fpbusy_e))
    ifu_ffu_fst_d <= (((((mem_inst & op3[5]) & (~op3[3])) & op3[2]) & fcl_dtu_ely_inst_vld_d) & (~swl_dec_fpbusy_e))
    _quad_ffuop_d_6 = (((opf[1] & opf[0]) & (fpop1_d | fpop2_d)) | (((fpop1_d & opf[3]) & opf[2]) & (~(((~opf[7]) & opf[6]) & (~opf[5])))))
    quad_ffuop_d <= ((_quad_ffuop_d_6 & swl_dec_fp_enable_d) & fcl_dtu_inst_vld_d)
    fcc_branch_d <= ((((~op[1]) & (~op[0])) & op3[5]) & (op3[4] | op3[3]))
    fcc_mov_d <= ((((op[1] & (~op[0])) & op3_hi_2_2) & op3_lo_12_12) & (~dtu_inst_d[18]))
    any_fpinst_d <= ((((allfp_d | fcc_branch_d) | fcc_mov_d) | (((arith_inst & op3_hi_2_2) & op3_lo_8_8) & rs1_13)) | (((arith_inst & op3_hi_3_3) & op3_lo_0_0) & rd_13))
    fpdis_trap_d <= ((any_fpinst_d & (~swl_dec_fp_enable_d)) & fcl_dtu_inst_vld_d)
    dtu_fcl_fpdis_e <= fpdis_trap_e
    _dec_swl_frf_upper_d_7 = (((mem_inst & op3_lo_3_3) | ((fpop1_d & (opf[7] | (opf[6] & opf[5]))) & (opf[3] | (~opf[2])))) | (((fpop1_d & (~opf[7])) & opf[1]) & (~opf[0])))
    dec_swl_frf_upper_d <= (rd[0] & ((_dec_swl_frf_upper_d_7 | (fpop2_d & opf[1])) | (visop_d & (~opf[0]))))
    _dec_swl_frf_lower_d_8 = (((fpop2_d & (~opf[1])) | (((fpop1_d & opf[7]) & (~opf[3])) & opf[2])) | ((fpop1_d & (opf[7..6] == lit(3, width: 2))) & (opf[3..2] == lit(0, width: 2))))
    _dec_swl_frf_lower_d_9 = ((_dec_swl_frf_lower_d_8 | (((fpop1_d & (~opf[7])) & (~opf[1])) & opf[0])) | (visop_d & opf[0]))
    dec_swl_frf_lower_d <= (((~rd[0]) & ((_dec_swl_frf_upper_d_7 | (fpop2_d & opf[1])) | (visop_d & (~opf[0])))) | (_dec_swl_frf_lower_d_9 | ((mem_inst & op3_lo_0_0) & op3[5])))
    rs1 <= dtu_inst_d[18..14]
    rs1_00 <= (((((~rs1[4]) & (~rs1[3])) & (~rs1[2])) & (~rs1[1])) & (~rs1[0]))
    rs1_01 <= (((((~rs1[4]) & (~rs1[3])) & (~rs1[2])) & (~rs1[1])) & rs1[0])
    rs1_02 <= (((((~rs1[4]) & (~rs1[3])) & (~rs1[2])) & rs1[1]) & (~rs1[0]))
    rs1_05 <= (((((~rs1[4]) & (~rs1[3])) & rs1[2]) & (~rs1[1])) & rs1[0])
    rs1_06 <= (((((~rs1[4]) & (~rs1[3])) & rs1[2]) & rs1[1]) & (~rs1[0]))
    rs1_07 <= (((((~rs1[4]) & (~rs1[3])) & rs1[2]) & rs1[1]) & rs1[0])
    rs1_0f <= (((((~rs1[4]) & rs1[3]) & rs1[2]) & rs1[1]) & rs1[0])
    rs1_10 <= ((((rs1[4] & (~rs1[3])) & (~rs1[2])) & (~rs1[1])) & (~rs1[0]))
    rs1_12 <= ((((rs1[4] & (~rs1[3])) & (~rs1[2])) & rs1[1]) & (~rs1[0]))
    rs1_13 <= ((((rs1[4] & (~rs1[3])) & (~rs1[2])) & rs1[1]) & rs1[0])
    rs1_14_15 <= (((rs1[4] & (~rs1[3])) & rs1[2]) & (~rs1[1]))
    rs1_16_17 <= (((rs1[4] & (~rs1[3])) & rs1[2]) & rs1[1])
    rs1_19 <= ((((rs1[4] & rs1[3]) & (~rs1[2])) & (~rs1[1])) & rs1[0])
    rs1_1f <= ((((rs1[4] & rs1[3]) & rs1[2]) & rs1[1]) & rs1[0])
    rs1_1a <= ((((rs1[4] & rs1[3]) & (~rs1[2])) & rs1[1]) & (~rs1[0]))
    rs1_1b <= ((((rs1[4] & rs1[3]) & (~rs1[2])) & rs1[1]) & rs1[0])
    rs1_1c_1f <= ((rs1[4] & rs1[3]) & rs1[2])
    rs1_09_0e <= (((~rs1[4]) & rs1[3]) & (((rs1[2] & (~rs1[1])) | (rs1[1] & (~rs1[0]))) | (rs1[0] & (~rs1[2]))))
    rd <= dtu_inst_d[29..25]
    rd_00 <= (((((~rd[4]) & (~rd[3])) & (~rd[2])) & (~rd[1])) & (~rd[0]))
    rd_01 <= (((((~rd[4]) & (~rd[3])) & (~rd[2])) & (~rd[1])) & rd[0])
    rd_04 <= (((((~rd[4]) & (~rd[3])) & rd[2]) & (~rd[1])) & (~rd[0]))
    rd_05 <= (((((~rd[4]) & (~rd[3])) & rd[2]) & (~rd[1])) & rd[0])
    rd_06 <= (((((~rd[4]) & (~rd[3])) & rd[2]) & rd[1]) & (~rd[0]))
    rd_07 <= (((((~rd[4]) & (~rd[3])) & rd[2]) & rd[1]) & rd[0])
    rd_09 <= (((((~rd[4]) & rd[3]) & (~rd[2])) & (~rd[1])) & rd[0])
    rd_0f <= (((((~rd[4]) & rd[3]) & rd[2]) & rd[1]) & rd[0])
    rd_10 <= ((((rd[4] & (~rd[3])) & (~rd[2])) & (~rd[1])) & (~rd[0]))
    rd_11 <= ((((rd[4] & (~rd[3])) & (~rd[2])) & (~rd[1])) & rd[0])
    rd_12 <= ((((rd[4] & (~rd[3])) & (~rd[2])) & rd[1]) & (~rd[0]))
    rd_13 <= ((((rd[4] & (~rd[3])) & (~rd[2])) & rd[1]) & rd[0])
    rd_18 <= ((((rd[4] & rd[3]) & (~rd[2])) & (~rd[1])) & (~rd[0]))
    rd_1a <= ((((rd[4] & rd[3]) & (~rd[2])) & rd[1]) & (~rd[0]))
    rd_1b <= ((((rd[4] & rd[3]) & (~rd[2])) & rd[1]) & rd[0])
    rd_1c_1f <= ((rd[4] & rd[3]) & rd[2])
    rd_1f <= ((((rd[4] & rd[3]) & rd[2]) & rd[1]) & rd[0])
    ifu_lsu_wsr_inst_d <= (((arith_inst & fcl_dtu_ely_inst_vld_d) & op3_hi_3_3) & ((op3_lo_0_0 | op3_lo_2_2) | op3_lo_3_3))
    ifu_exu_wsr_inst_d <= ifu_lsu_wsr_inst_d
    ifu_tlu_rsr_inst_d <= (((arith_inst & fcl_dtu_ely_inst_vld_d) & op3_hi_2_2) & (((op3_lo_8_8 & (~rs1_0f)) | op3_lo_9_9) | op3_lo_10_10))
    rdsr_done_d <= (((arith_inst & op3_hi_2_2) & op3_lo_8_8) & (~mb_inst_d))
    rdpr_done_d <= ((arith_inst & op3_hi_2_2) & (op3_lo_10_10 | op3_lo_9_9))
    wsr_fixed_inst_d <= ((arith_inst & op3_hi_3_3) & (((op3_lo_2_2 & (~rd_09)) | (op3_lo_0_0 & (~rd_1a))) | op3_lo_3_3))
    wsr_inst_next_e <= (((~dtu_inst_anull_e) & wsr_fixed_inst_e) & fcl_dtu_inst_vld_e)
    use_rsr_d_l <= (~((ifu_tlu_rsr_inst_d | ibr_inst_d) | call_inst))
    flush_inst_d <= (((fcl_dtu_inst_vld_d & arith_inst) & op3_hi_3_3) & op3_lo_11_11)
    state_chg_inst_d <= (((ifu_lsu_wsr_inst_d | flush_inst_d) | ifu_tlu_done_inst_d) | ifu_tlu_retry_inst_d)
    sta_inst_d <= ((((mem_inst & op3[4]) & op3[2]) & fcl_dtu_inst_vld_d) & (~prefetch))
    sta_nostf_d <= (((mem_inst & op3[4]) & fcl_dtu_inst_vld_d) & ((((~op3[5]) & (~op3[3])) & op3[2]) | ((~op3[5]) & op3_lo_14_14)))
    dec_swl_sta_inst_e <= sta_nostf_e
    dtu_fcl_flush_sonly_e <= ((sta_inst_e & lsu_ifu_ldsta_internal_e) | state_chg_inst_e)
    _dtu_ifq_kill_latest_d_10 = (((arith_inst & op3_hi_3_3) & ((op3_lo_2_2 | op3_lo_3_3) | op3_lo_0_0)) | ((mem_inst & op3[4]) & op3[2]))
    dtu_ifq_kill_latest_d <= (((_dtu_ifq_kill_latest_d_10 & fcl_dtu_ely_inst_vld_d) | fcl_dec_intr_vld_d) & dslot_d)
    _rd_ifusr_d_11 = ((arith_inst & op3_hi_2_2) & ((op3_lo_9_9 & rs1_06) | (op3_lo_8_8 & ((rs1_05 | rs1_1a) | rs1_06))))
    rd_ifusr_d <= ((_rd_ifusr_d_11 | jmpl_inst_d) | call_inst)
    rd_exusr_d <= ((arith_inst & op3_hi_2_2) & ((op3_lo_10_10 & rs1_09_0e) | (op3_lo_8_8 & (rs1_00 | rs1_02))))
    rd_ffusr_d <= (((arith_inst & op3_hi_2_2) & op3_lo_8_8) & rs1_13)
    ifu_exu_rd_ifusr_e <= rd_ifusr_e
    ifu_exu_rd_exusr_e <= rd_exusr_e
    ifu_exu_rd_ffusr_e <= rd_ffusr_e
    dec_fcl_rdsr_sel_pc_d <= (((~dtu_inst_d[31]) | op3_hi_3_3) | ((~rs1[1]) & rs1[0]))
    dec_fcl_rdsr_sel_thr_d <= (((dtu_inst_d[31] & op3_hi_2_2) & op3_lo_8_8) & (~rs1[0]))
    dec_swl_rdsr_sel_thr_d <= rs1[4]
    wrt_tcr_d <= ((((arith_inst & fcl_dtu_inst_vld_d) & op3_hi_3_3) & op3_lo_0_0) & rd_1a)
    wrt_tcr_qual_e <= ((wrt_tcr_e & (~dtu_inst_anull_e)) & fcl_dtu_inst_vld_e)
    wrt_fprs_d <= ((((arith_inst & fcl_dtu_inst_vld_d) & op3_hi_3_3) & op3_lo_0_0) & rd_06)
    wrt_fprs_qual_e <= ((wrt_fprs_e & (~dtu_inst_anull_e)) & fcl_dtu_inst_vld_e)
    ifu_exu_useimm_d <= ((~dtu_inst_d[31]) | (dtu_inst_d[13] & (~(((op3_hi_3_3 & dtu_inst_d[22]) & (~op3[0])) & mem_inst))))
    _rs1_vld_d_12 = ((((~op3[5]) | (op3_hi_2_2 & (~op3[3]))) | (op3_hi_2_2 & op3_lo_13_13)) | (op3_hi_2_2 & op3_lo_15_15))
    _rs1_vld_d_13 = (((_rs1_vld_d_12 | (op3_hi_3_3 & op3_lo_0_0)) | (op3_hi_3_3 & op3_lo_2_2)) | (op3_hi_3_3 & op3_lo_3_3))
    _rs1_vld_d_14 = ((_rs1_vld_d_13 | ((((op3_hi_3_3 & op3_lo_5_5) & (~opf[4])) & (~opf[3])) & opf[2])) | ((op3_hi_3_3 & op3_lo_6_6) & int_align_d))
    _rs1_vld_d_15 = (arith_inst & ((_rs1_vld_d_14 | ((op3_hi_3_3 & op3[3]) & (~op3[2]))) | ((op3_hi_3_3 & op3[3]) & (~op3[1]))))
    rs1_vld_d <= ((((brsethi_inst & op2[1]) & op2[0]) | _rs1_vld_d_15) | (mem_inst & (((~op3[5]) | (~op3[3])) | ((op3[4] & op3[3]) & op3[2]))))
    ifu_exu_rs1_vld_d <= rs1_vld_d
    _rs2_vld_d_16 = ((((~op3[5]) | (op3_hi_2_2 & ((~op3[3]) | op3[2]))) | (op3_hi_3_3 & op3_lo_0_0)) | (op3_hi_3_3 & op3_lo_2_2))
    _rs2_vld_d_17 = (((_rs2_vld_d_16 | (op3_hi_3_3 & op3_lo_3_3)) | ((op3_hi_3_3 & op3_lo_6_6) & int_align_d)) | ((op3_hi_3_3 & op3[3]) & (~op3[2])))
    _rs2_vld_d_18 = (((arith_inst & (_rs2_vld_d_17 | ((op3_hi_3_3 & op3[3]) & (~op3[1])))) & (~dtu_inst_d[13])) | ((mem_inst & ((~op3[5]) | (~op3[3]))) & (~dtu_inst_d[13])))
    rs2_vld_d <= (_rs2_vld_d_18 | ((mem_inst & op3_hi_3_3) & (op3_lo_12_12 | op3_lo_14_14)))
    ifu_exu_rs2_vld_d <= rs2_vld_d
    _rs3_vld_d_19 = (((((~op3[5]) & (~op3[3])) & op3[2]) | (((~op3[5]) & op3[3]) & op3[2])) | (op3_hi_3_3 & (op3_lo_12_12 | op3_lo_14_14)))
    rs3_vld_d <= ((mem_inst & _rs3_vld_d_19) | (arith_inst & (op3_hi_2_2 & (op3_lo_12_12 | op3_lo_15_15))))
    rs4_vld_d <= ((mem_inst & (~op3[5])) & op3_lo_7_7)
    ifu_exu_rs3e_vld_d <= (rs4_vld_d | (rs3_vld_d & (~rd[0])))
    ifu_exu_rs3o_vld_d <= (rs4_vld_d | (rs3_vld_d & rd[0]))
    ifu_exu_save_d <= (((arith_inst & op3_hi_3_3) & op3_lo_12_12) & fcl_dtu_inst_vld_d)
    ifu_exu_restore_d <= (((arith_inst & op3_hi_3_3) & fcl_dtu_inst_vld_d) & (op3_lo_13_13 | op3_lo_9_9))
    ifu_exu_return_d <= (((arith_inst & op3_hi_3_3) & op3_lo_9_9) & fcl_dtu_inst_vld_d)
    save_retn_done_d <= ((arith_inst & op3_hi_3_3) & (op3_lo_12_12 | op3_lo_9_9))
    saved_d <= ((((arith_inst & op3_hi_3_3) & op3_lo_1_1) & (~dtu_inst_d[25])) & fcl_dtu_inst_vld_d)
    restored_d <= ((((arith_inst & op3_hi_3_3) & op3_lo_1_1) & dtu_inst_d[25]) & fcl_dtu_inst_vld_d)
    flushw_d <= (((arith_inst & op3_hi_2_2) & op3_lo_11_11) & fcl_dtu_inst_vld_d)
    ifu_tlu_done_inst_d <= ((((arith_inst & op3_hi_3_3) & op3_lo_14_14) & fcl_dtu_ely_inst_vld_d) & (~dtu_inst_d[25]))
    ifu_tlu_retry_inst_d <= ((((arith_inst & op3_hi_3_3) & op3_lo_14_14) & fcl_dtu_ely_inst_vld_d) & dtu_inst_d[25])
    sir_inst_d <= (((((arith_inst & op3_hi_3_3) & op3_lo_0_0) & rs1_00) & rd_0f) & dtu_inst_d[13])
    flag_sir_d <= (sir_inst_d & fcl_dtu_hprivmode_d)
    dtu_fcl_sir_inst_e <= sir_inst_e
    flag_sir_e <= (((sir_inst_e & fcl_dtu_inst_vld_e) & (~dtu_inst_anull_e)) & (~ill_inst_e))
    fcn0 <= ((((~rd[4]) & (~rd[3])) & (~rd[2])) & (~rd[1]))
    _privop_d_20 = (((op3_lo_14_14 | op3_lo_2_2) | op3_lo_1_1) | (op3_lo_0_0 & ((rd[4] & (~((((rd_11 | rd_12) | rd_13) | rd_1b) | (rd[3] & rd[2])))) | rd_04)))
    _privop_d_21 = ((op3_hi_3_3 & _privop_d_20) | (op3_hi_2_2 & (op3_lo_10_10 | (op3_lo_8_8 & (((rs1_10 | rs1_16_17) | rs1_19) | rs1_1a)))))
    privop_d <= ((_privop_d_21 & arith_inst) & (~(fcl_dtu_privmode_d | fcl_dtu_hprivmode_d)))
    valid_hp_rd_d <= ((((((~rd[4]) & (~rd[3])) & rd[0]) & ((~rd[2]) | (~rd[1]))) | rd_00) | rd_1f)
    valid_hp_rs_d <= (((((((~rs1[4]) & (~rs1[3])) & rs1[0]) & ((~rs1[2]) | (~rs1[1]))) | rs1_00) | rs1_06) | rs1_1f)
    _hprivop_d_22 = ((((op3_hi_3_3 & op3_lo_3_3) | (op3_hi_2_2 & op3_lo_9_9)) | sir_inst_d) | (((op3_hi_3_3 & op3_lo_0_0) & (rd_04 | rd_18)) & fcl_dtu_privmode_d))
    hprivop_d <= ((arith_inst & (~fcl_dtu_hprivmode_d)) & (_hprivop_d_22 | (((op3_hi_3_3 & op3_lo_2_2) & rd_04) & fcl_dtu_privmode_d)))
    dtu_fcl_privop_e <= (privop_e & (~hprivop_e))
    _inv_reg_access_d_23 = ((((((rs1_01 | rs1_07) | (((~rs1[4]) & rs1[3]) & (~rs1_0f))) | rs1_12) | rs1_14_15) | rs1_1b) | rs1_1c_1f)
    _inv_reg_access_d_24 = ((op3_hi_3_3 & op3_lo_0_0) & ((((((rd_01 | rd_05) | rd_07) | (((~rd[4]) & rd[3]) & (~rd_0f))) | rd_12) | rd_1b) | rd_1c_1f))
    inv_reg_access_d <= (arith_inst & (((op3_hi_2_2 & op3_lo_8_8) & _inv_reg_access_d_23) | _inv_reg_access_d_24))
    inst12_5_nonzero_d <= reduce_or(dtu_inst_d[12..5])
    inst11_8_nonzero_d <= reduce_or(dtu_inst_d[11..8])
    inst9_5_nonzero_d <= reduce_or(dtu_inst_d[9..5])
    rs2_nonzero_d <= reduce_or(dtu_inst_d[4..0])
    _rsvchk_fail_d_25 = ((((~op3[5]) | (op3_hi_2_2 & op3_lo_13_13)) | ((op3_hi_2_2 & (~op3[3])) & (~op3[2]))) | (op3_hi_2_2 & op3_lo_4_4))
    _rsvchk_fail_d_26 = (((_rsvchk_fail_d_25 | (op3_hi_3_3 & op3_lo_11_11)) | ((op3_hi_3_3 & op3[3]) & (~op3[1]))) & (~dtu_inst_d[13]))
    _rsvchk_fail_d_27 = ((op3_hi_2_2 & (((op3[3] & (~op3[2])) & (~(rs1_0f & dtu_inst_d[13]))) | op3_lo_11_11)) & ((inst12_5_nonzero_d | rs2_nonzero_d) | dtu_inst_d[13]))
    _rsvchk_fail_d_28 = (((((op3_hi_3_3 & (~op3[3])) & (~op3[2])) & (~rd_0f)) & (~dtu_inst_d[13])) & inst12_5_nonzero_d)
    _rsvchk_fail_d_29 = ((((_rsvchk_fail_d_26 & inst12_5_nonzero_d) | _rsvchk_fail_d_27) | _rsvchk_fail_d_28) | (((op3_hi_2_2 & op3_lo_12_12) & (~dtu_inst_d[13])) & (inst9_5_nonzero_d | dtu_inst_d[10])))
    _rsvchk_fail_d_30 = ((_rsvchk_fail_d_29 | (((op3_hi_2_2 & op3_lo_15_15) & (~dtu_inst_d[13])) & inst9_5_nonzero_d)) | ((op3_hi_3_3 & op3_lo_11_11) & (~rd_00)))
    _rsvchk_fail_d_31 = (((inst11_8_nonzero_d | dtu_inst_d[7]) | dtu_inst_d[6]) | (dtu_inst_d[5] & ((~dtu_inst_d[12]) | (~dtu_inst_d[13]))))
    _rsvchk_fail_d_32 = ((_rsvchk_fail_d_30 | ((op3_hi_2_2 & op3_lo_11_11) & ((~rd_00) | (~rs1_00)))) | ((op3_hi_2_2 & ((op3_lo_5_5 | op3_lo_6_6) | op3_lo_7_7)) & _rsvchk_fail_d_31))
    _rsvchk_fail_d_33 = ((((~op3[4]) & (~dtu_inst_d[13])) & inst12_5_nonzero_d) | (((op3_hi_3_3 & (op3_lo_12_12 | op3_lo_14_14)) & dtu_inst_d[13]) & inst12_5_nonzero_d))
    _rsvchk_fail_d_34 = (((op[1] & (~op[0])) & (((((op3[5] & op3[4]) & op3[3]) & (~op3[2])) & (~op3[1])) & op3[0])) & reduce_or(rd))
    rsvchk_fail_d <= (((arith_inst & _rsvchk_fail_d_32) | (mem_inst & _rsvchk_fail_d_33)) | _rsvchk_fail_d_34)
    _ill_inst_d_35 = (((((~op2[2]) & (~op2[1])) & (~op2[0])) | ((op2[2] & op2[1]) & op2[0])) | ((op2[1] & op2[0]) & (((~dtu_inst_d[25]) & (~dtu_inst_d[26])) | dtu_inst_d[28])))
    _ill_inst_d_36 = ((((((~fcn0) | fcl_dtu_tlzero_d) | rs2_nonzero_d) | inst12_5_nonzero_d) | dtu_inst_d[13]) | (~rs1_00))
    _ill_inst_d_37 = (((op3_hi_1_1 & (op3_lo_9_9 | op3_lo_13_13)) | (op3_hi_3_3 & (op3_lo_15_15 | op3_lo_7_7))) | ((op3_hi_3_3 & op3_lo_14_14) & _ill_inst_d_36))
    _ill_inst_d_38 = ((_ill_inst_d_37 | (((op3_hi_2_2 & op3_lo_12_12) & dtu_inst_d[18]) & dtu_inst_d[11])) | (((op3_hi_2_2 & op3_lo_15_15) & (~dtu_inst_d[11])) & (~dtu_inst_d[10])))
    _ill_inst_d_39 = ((_ill_inst_d_38 | (op3_hi_2_2 & op3_lo_14_14)) | ((op3_hi_2_2 & op3_lo_9_9) & ((~valid_hp_rs_d) | (rs1_01 & fcl_dtu_tlzero_d))))
    _ill_inst_d_40 = ((op3_hi_2_2 & op3_lo_10_10) & (((rs1[4] & (~rs1_10)) | rs1_0f) | ((((~rs1[4]) & (~rs1[3])) & (~rs1[2])) & fcl_dtu_tlzero_d)))
    _ill_inst_d_41 = ((op3_hi_2_2 & op3_lo_8_8) & (rs1_0f & ((((~rd_00) | dtu_inst_d[12]) | dtu_inst_d[7]) | inst11_8_nonzero_d)))
    _ill_inst_d_42 = ((op3_hi_3_3 & op3_lo_1_1) & (((((~fcn0) | (~rs1_00)) | rs2_nonzero_d) | inst12_5_nonzero_d) | dtu_inst_d[13]))
    _ill_inst_d_43 = ((inst11_8_nonzero_d | (dtu_inst_d[7] & (~(fcl_dtu_privmode_d | fcl_dtu_hprivmode_d)))) | dtu_inst_d[29])
    _ill_inst_d_44 = ((op3_hi_3_3 & op3_lo_10_10) & (_ill_inst_d_43 | ((~dtu_inst_d[13]) & (dtu_inst_d[6] | dtu_inst_d[5]))))
    _ill_inst_d_45 = (((((_ill_inst_d_39 | _ill_inst_d_40) | _ill_inst_d_41) | _ill_inst_d_42) | _ill_inst_d_44) | ((op3_hi_3_3 & op3_lo_3_3) & ((~valid_hp_rd_d) | (rd_01 & fcl_dtu_tlzero_d))))
    _ill_inst_d_46 = ((op3_hi_3_3 & op3_lo_2_2) & (((rd[4] & (~rd_10)) | rd_0f) | ((((~rd[4]) & (~rd[3])) & (~rd[2])) & fcl_dtu_tlzero_d)))
    _ill_inst_d_47 = ((_ill_inst_d_45 | _ill_inst_d_46) | ((op3_hi_3_3 & op3_lo_0_0) & (rd_0f & (~(rs1_00 & dtu_inst_d[13])))))
    _ill_inst_d_48 = ((brsethi_inst & (_ill_inst_d_35 | ((((~op2[2]) & (~op2[1])) & op2[0]) & dtu_inst_d[20]))) | (arith_inst & _ill_inst_d_47))
    _ill_inst_d_49 = ((((~op3[5]) & op3_lo_12_12) | (op3[5] & (op3_lo_2_2 | op3_lo_6_6))) | ((op3[5] & op3[3]) & (~op3[2])))
    _ill_inst_d_50 = ((_ill_inst_d_49 | (op3_hi_2_2 & ((op3_lo_12_12 | op3_lo_14_14) | op3_lo_15_15))) | (op3_hi_3_3 & ((op3_lo_1_1 | op3_lo_5_5) | op3_lo_15_15)))
    _ill_inst_d_51 = (((_ill_inst_d_50 | (((~op3[5]) & op3_lo_3_3) & rd[0])) | ((op3[5] & op3_lo_1_1) & (~fcn0))) | ((op3[5] & op3_lo_13_13) & illegal_prefetch))
    _ill_inst_d_52 = (mem_inst & ((_ill_inst_d_51 | ((op3[5] & op3_lo_5_5) & (~fcn0))) | (((~op3[5]) & op3_lo_7_7) & rd[0])))
    ill_inst_d <= (((_ill_inst_d_48 | _ill_inst_d_52) | inv_reg_access_d) | rsvchk_fail_d)
    dtu_fcl_illinst_e <= (ill_inst_e | hprivop_e)
    prefetch <= (op3_lo_13_13 & op3[5])
    impl_prefetch <= ((((~rd[4]) & (~rd[3])) & (~rd[2])) | (rd[4] & (~rd[3])))
    noop_prefetch <= (rd_04 | (rd[4] & rd[3]))
    illegal_prefetch <= ((((~rd[4]) & rd[2]) & (rd[1] | rd[0])) | ((~rd[4]) & rd[3]))
    prefetch_d <= (((mem_inst & prefetch) & impl_prefetch) & fcl_dtu_inst_vld_d)
    pref_done_d <= ((mem_inst & prefetch) & noop_prefetch)
    dec_swl_ll_done_d <= (((pref_done_d | rdsr_done_d) | rdpr_done_d) | save_retn_done_d)
    dec_swl_std_inst_d <= (((mem_inst & op3_hi_1_1) & op3_lo_7_7) & fcl_dtu_inst_vld_d)
    sext_d <= (op3[3] & (~op3[2]))
    ldstub_d <= (((mem_inst & (~op3[5])) & op3_lo_13_13) & fcl_dtu_inst_vld_d)
    casa_d <= (((mem_inst & op3[5]) & (op3_lo_12_12 | op3_lo_14_14)) & fcl_dtu_inst_vld_d)
    swap_d <= ((mem_inst & op3_lo_15_15) & fcl_dtu_inst_vld_d)
    dec_swl_ld_inst_d <= (((mem_inst & (~op3[2])) & (~op3[5])) & (~op3_lo_3_3))
    dec_swl_st_inst_d <= ((mem_inst & op3[2]) | ((arith_inst & op3_hi_3_3) & op3_lo_11_11))
    ifu_ffu_ldst_size_d <= (~(op3[1] & op3[0]))
    ldst_fp_d <= (((op3[5] & (~op3[3])) & fcl_dtu_inst_vld_d) & (~swl_dec_fpbusy_e))
    ldst_dbl_d <= (((((~op3[3]) & op3[1]) & op3[0]) | (op3[5] & (op3_lo_2_2 | op3_lo_6_6))) & fcl_dtu_inst_vld_d)
    mb_mask_d <= ((dtu_inst_d[1] | dtu_inst_d[5]) | dtu_inst_d[6])
    _mb_inst_d_53 = ((((((arith_inst & op3_hi_2_2) & op3_lo_8_8) & rs1_0f) & rd_00) & fcl_dtu_inst_vld_d) & dtu_inst_d[13])
    mb_inst_d <= (_mb_inst_d_53 & mb_mask_d)
    ifu_lsu_casa_e <= casa_e
    ifu_exu_casa_d <= casa_d
    ifu_lsu_ld_inst_e <= lstype_e[0]
    ifu_lsu_st_inst_e <= lstype_e[1]
    ifu_lsu_alt_space_e <= lstype_e[2]
    ifu_lsu_alt_space_d <= ((mem_inst & op3[4]) & fcl_dtu_inst_vld_d)
    ifu_tlu_alt_space_d <= (op3[4] & fcl_dtu_ely_inst_vld_d)
    ifu_lsu_memref_d <= (mem_inst & fcl_dtu_ely_inst_vld_d)
    ifu_tlu_mb_inst_e <= ((mb_inst_e & (~dtu_inst_anull_e)) & fcl_dtu_inst_vld_e)
    ifu_lsu_pref_inst_e <= ((fcl_dtu_inst_vld_e & prefetch_e) & (~dtu_inst_anull_e))
    rs2_hit <= (dtu_inst_d[4..0] == erb_dtu_imask[4..0])
    opf_hit <= (dtu_inst_d[12..5] == erb_dtu_imask[12..5])
    ibit_hit <= (dtu_inst_d[13] == erb_dtu_imask[13])
    rs1_hit <= (dtu_inst_d[18..14] == erb_dtu_imask[18..14])
    op3_hit <= (dtu_inst_d[24..19] == erb_dtu_imask[24..19])
    rd_hit <= (dtu_inst_d[29..25] == erb_dtu_imask[29..25])
    op_hit <= (dtu_inst_d[31..30] == erb_dtu_imask[31..30])
    _imask_hit_54 = (((rs2_hit | (~erb_dtu_imask[32])) & (opf_hit | (~erb_dtu_imask[33]))) & (ibit_hit | (~erb_dtu_imask[34])))
    _imask_hit_55 = (((_imask_hit_54 & (rs1_hit | (~erb_dtu_imask[35]))) & (op3_hit | (~erb_dtu_imask[36]))) & (rd_hit | (~erb_dtu_imask[37])))
    imask_hit <= (((_imask_hit_55 & (op_hit | (~erb_dtu_imask[38]))) & reduce_or(erb_dtu_imask[38..32])) & fcl_dtu_inst_vld_d)
    dtu_fcl_imask_hit_e <= (imask_hit_e & swl_dec_ibe_e)
    cctype_mux_in0 <= cat(dtu_inst_d[18], dtu_inst_d[12..11])
    cctype_mux_in1 <= dtu_inst_d[13..11]
    cctype_mux_in2 <= cat((~op2[2]), lit(0, width: 2))
    cctype_mux_in3 <= cat((~op2[2]), dtu_inst_d[21..20])
    qope_ff_si <= lit(0, width: 1)
    fpdise_ff_si <= lit(0, width: 1)
    wre_ff_si <= lit(0, width: 1)
    wrm_ff_si <= lit(0, width: 1)
    wrw_ff_si <= lit(0, width: 1)
    rdsre_ff_si <= lit(0, width: 1)
    flsh_ff_si <= lit(0, width: 1)
    schg_ff_si <= lit(0, width: 1)
    sta_ff_si <= lit(0, width: 1)
    stanf_ff_si <= lit(0, width: 1)
    ds_ff_si <= lit(0, width: 1)
    ifusr_ff_si <= lit(0, width: 1)
    ffusr_ff_si <= lit(0, width: 1)
    exusr_ff_si <= lit(0, width: 1)
    tcre_ff_si <= lit(0, width: 1)
    tcrm_ff_si <= lit(0, width: 1)
    tcrw_ff_si <= lit(0, width: 1)
    fprse_ff_si <= lit(0, width: 1)
    fprsm_ff_si <= lit(0, width: 1)
    fprsw_ff_si <= lit(0, width: 1)
    savd_ff_si <= lit(0, width: 1)
    restd_ff_si <= lit(0, width: 1)
    flushw_ff_si <= lit(0, width: 1)
    sire_ff_si <= lit(0, width: 1)
    sirm_ff_si <= lit(0, width: 1)
    prope_ff_si <= lit(0, width: 1)
    hprope_ff_si <= lit(0, width: 1)
    illinste_ff_si <= lit(0, width: 1)
    lstype_reg_si <= lit(0, width: 3)
    lssize_reg_si <= lit(0, width: 2)
    lsfp_reg_si <= lit(0, width: 1)
    lsdbl_reg_si <= lit(0, width: 1)
    sext_reg_si <= lit(0, width: 1)
    casa_reg_si <= lit(0, width: 1)
    ldstub_reg_si <= lit(0, width: 1)
    swap_reg_si <= lit(0, width: 1)
    pfe_ff_si <= lit(0, width: 1)
    mb_ff_si <= lit(0, width: 1)
    imsk_ff_si <= lit(0, width: 1)
    op3_hi_0_0 <= ((~op3[5]) & (~op3[4]))
    op3_hi_1_1 <= ((~op3[5]) & op3[4])
    op3_hi_2_2 <= (op3[5] & (~op3[4]))
    op3_hi_3_3 <= (op3[5] & op3[4])
    op3_hi <= cat(op3_hi_3_3, op3_hi_2_2, op3_hi_1_1, op3_hi_0_0)
    op3_lo_0_0 <= ((((~op3[3]) & (~op3[2])) & (~op3[1])) & (~op3[0]))
    op3_lo_1_1 <= ((((~op3[3]) & (~op3[2])) & (~op3[1])) & op3[0])
    op3_lo_2_2 <= ((((~op3[3]) & (~op3[2])) & op3[1]) & (~op3[0]))
    op3_lo_3_3 <= ((((~op3[3]) & (~op3[2])) & op3[1]) & op3[0])
    op3_lo_4_4 <= ((((~op3[3]) & op3[2]) & (~op3[1])) & (~op3[0]))
    op3_lo_5_5 <= ((((~op3[3]) & op3[2]) & (~op3[1])) & op3[0])
    op3_lo_6_6 <= ((((~op3[3]) & op3[2]) & op3[1]) & (~op3[0]))
    op3_lo_7_7 <= ((((~op3[3]) & op3[2]) & op3[1]) & op3[0])
    op3_lo_8_8 <= (((op3[3] & (~op3[2])) & (~op3[1])) & (~op3[0]))
    op3_lo_9_9 <= (((op3[3] & (~op3[2])) & (~op3[1])) & op3[0])
    op3_lo_10_10 <= (((op3[3] & (~op3[2])) & op3[1]) & (~op3[0]))
    op3_lo_11_11 <= (((op3[3] & (~op3[2])) & op3[1]) & op3[0])
    op3_lo_12_12 <= (((op3[3] & op3[2]) & (~op3[1])) & (~op3[0]))
    op3_lo_13_13 <= (((op3[3] & op3[2]) & (~op3[1])) & op3[0])
    op3_lo_14_14 <= (((op3[3] & op3[2]) & op3[1]) & (~op3[0]))
    op3_lo_15_15 <= (((op3[3] & op3[2]) & op3[1]) & op3[0])
    op3_lo <= cat(
      op3_lo_15_15, op3_lo_14_14, op3_lo_13_13, op3_lo_12_12, op3_lo_11_11, op3_lo_10_10, op3_lo_9_9,
      op3_lo_8_8, op3_lo_7_7, op3_lo_6_6, op3_lo_5_5, op3_lo_4_4, op3_lo_3_3, op3_lo_2_2, op3_lo_1_1,
      op3_lo_0_0
    )
    _ifu_exu_aluop_d_0_0_56 = (((op3_hi_3_3 & ((op3_lo_0_0 | op3_lo_2_2) | op3_lo_3_3)) | ((~op3[5]) & op3[0])) | (op3_hi_2_2 & op3_lo_15_15))
    ifu_exu_aluop_d_0_0 <= (arith_inst & _ifu_exu_aluop_d_0_0_56)
    ifu_exu_aluop_d_1_1 <= (arith_inst & ((op3_hi_3_3 & ((op3_lo_0_0 | op3_lo_2_2) | op3_lo_3_3)) | ((~op3[5]) & op3[1])))
    ifu_exu_aluop_d_2_2 <= ((brsethi_inst & sethi_or_nop) | ((arith_inst & op3_hi_2_2) & op3[3]))
    ifu_exu_aluop_d <= cat(ifu_exu_aluop_d_2_2, ifu_exu_aluop_d_1_1, ifu_exu_aluop_d_0_0)
    ifu_exu_shiftop_d_0_0 <= op3[0]
    ifu_exu_shiftop_d_1_1 <= op3[1]
    ifu_exu_shiftop_d_2_2 <= dtu_inst_d[12]
    ifu_exu_shiftop_d <= cat(ifu_exu_shiftop_d_2_2, ifu_exu_shiftop_d_1_1, ifu_exu_shiftop_d_0_0)
    ifu_exu_muldivop_d_0_0 <= op3[4]
    ifu_exu_muldivop_d_1_1 <= (op3_hi_2_2 | (op3[1] & op3[0]))
    ifu_exu_muldivop_d_2_2 <= (~op3[1])
    ifu_exu_muldivop_d_3_3 <= (((dec_swl_div_inst_d & (~swl_dec_divbusy_e)) & op3[3]) & fcl_dtu_ely_inst_vld_d)
    ifu_exu_muldivop_d_4_4 <= ((dec_swl_mul_inst_d & (~swl_dec_mulbusy_e)) & fcl_dtu_ely_inst_vld_d)
    ifu_exu_muldivop_d <= cat(
      ifu_exu_muldivop_d_4_4, ifu_exu_muldivop_d_3_3, ifu_exu_muldivop_d_2_2, ifu_exu_muldivop_d_1_1,
      ifu_exu_muldivop_d_0_0
    )
    _lstype_d_0_0_57 = ((((mem_inst & (~prefetch)) & fcl_dtu_inst_vld_d) & ((~op3[2]) | op3[3])) & ((~op3_lo_14_14) | op3[5]))
    lstype_d_0_0 <= (_lstype_d_0_0_57 & (~quad_ffuop_d))
    lstype_d_1_1 <= ((((mem_inst & op3[2]) & (~prefetch)) & fcl_dtu_inst_vld_d) & (~quad_ffuop_d))
    lstype_d_2_2 <= ((mem_inst & op3[4]) & fcl_dtu_inst_vld_d)
    lstype_d <= cat(lstype_d_2_2, lstype_d_1_1, lstype_d_0_0)
    lssize_d_0_0 <= ((op3[1] & (~op3_lo_15_15)) | ((op3[5] & (op3_lo_1_1 | op3_lo_5_5)) & rd[0]))
    lssize_d_1_1 <= ((((~(op3[1] ^ op3[0])) | (op3[5] & op3_lo_2_2)) | op3_lo_14_14) | (op3_hi_2_2 & (op3_lo_1_1 | op3_lo_5_5)))
    lssize_d <= cat(lssize_d_1_1, lssize_d_0_0)
    so <= lit(0, width: 1)
  end
end
