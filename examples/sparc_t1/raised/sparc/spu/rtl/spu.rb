# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu.v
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

# design/sys/iop/sparc/spu/rtl/spu.v:30 (fixed configuration)
class Spu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu"
  end

  input :short_si0
  output :short_so0
  input :short_si1
  output :short_so1
  input :si1
  output :so1
  output :spu_ifu_err_addr_w2, width: 36
  output :spu_ifu_mamem_err_w1
  output :spu_ifu_int_w2
  output :spu_lsu_ldxa_illgl_va_w2
  output :spu_ifu_ttype_w2
  output :spu_ifu_ttype_vld_w2
  output :spu_ifu_ttype_tid_w2, width: 2
  output :spu_lsu_ldst_pckt, width: 124
  output :spu_mul_req_vld
  output :spu_mul_areg_shf
  output :spu_mul_areg_rst
  output :spu_mul_acc
  output :spu_mul_op1_data, width: 64
  output :spu_mul_op2_data, width: 64
  output :spu_lsu_ldxa_data_w2, width: 64
  output :spu_lsu_ldxa_data_vld_w2
  output :spu_lsu_ldxa_tid_w2, width: 2
  output :spu_lsu_stxa_ack
  output :spu_lsu_stxa_ack_tid, width: 2
  output :spu_mul_mulres_lshft
  output :spu_tlu_rsrv_illgl_m
  output :spu_ifu_corr_err_w2
  output :spu_ifu_unc_err_w1
  output :spu_lsu_unc_error_w2
  input :const_cpuid, width: 3
  input :cpx_spu_data_cx, width: 135
  input :lsu_spu_ldst_ack
  input :mul_spu_ack
  input :mul_spu_shf_ack
  input :mul_data_out, width: 64
  input :lsu_spu_asi_state_e, width: 8
  input :ifu_spu_inst_vld_w
  input :ifu_lsu_ld_inst_e
  input :ifu_lsu_st_inst_e
  input :ifu_lsu_alt_space_e
  input :ifu_tlu_thrid_e, width: 2
  input :exu_lsu_ldst_va_e, width: 8
  input :exu_lsu_rs3_data_e, width: 64
  input :ifu_spu_trap_ack
  input :lsu_spu_stb_empty, width: 4
  input :lsu_spu_strm_ack_cmplt, width: 2
  input :lsu_spu_early_flush_g
  input :tlu_spu_flush_w
  input :ifu_spu_flush_w
  input :exu_spu_rsrv_data_e, width: 3
  input :ifu_spu_nceen, width: 4
  input :lsu_mamem_mrgn, width: 4
  input :mem_write_disable
  input :mux_drive_disable
  input :mem_bypass
  input :se
  input :sehold
  input :grst_l
  input :arst_l
  input :rclk

  wire :spu_madp_evedata, width: 66
  wire :spu_madp_odddata, width: 66
  wire :spu_maaddr_memindx, width: 7
  wire :spu_maaddr_mamem_eveodd_sel_l, width: 4
  wire :spu_mactl_memmxsel_l, width: 3
  wire :spu_madp_mpa_addr_out, width: 36
  wire :spu_mared_data_sel_l, width: 4
  wire :spu_madp_store_data, width: 64
  wire :spu_maaddr_mpa_incr_val, width: 5
  wire :spu_madp_perr
  wire :spu_mamul_oprnd1_mxsel_l, width: 3
  wire :spu_ctl_ldxa_tid_w2, width: 2
  wire :spu_lsurpt1_stb_empty, width: 4
  wire :spu_ctl_ldxa_data_vld_w2
  wire :spu_mactl_madp_parflop_wen
  wire :spu_mactl_force_perr
  wire :spu_mactl_memeve_wen
  wire :spu_mactl_memodd_wen
  wire :spu_mactl_mamem_ren
  wire :spu_mactl_mamem_wen
  wire :spu_mamul_oprnd1_wen
  wire :spu_mactl_mem_reset_l
  wire :spu_madp_m_eq_n
  wire :spu_madp_m_lt_n
  wire :spu_madp_cout_oprnd_sub_mod
  wire :spu_madp_e_eq_one
  wire :spu_mamul_oprnd2_wen
  wire :spu_mamul_oprnd2_bypass
  wire :spu_mared_rdn_wen
  wire :spu_mared_cin_oprnd_sub_mod
  wire :spu_maexp_e_data_wen
  wire :spu_maexp_shift_e
  wire :spu_maaddr_mpa_addrinc
  wire :spu_maaddr_mpa_wen
  wire :spu_mactl_mpa_sel
  wire :spu_mactl_ldop
  wire :spu_ctl_ldxa_illgl_va_w
  wire :spu_lsurpt1_rs3_data_g2, width: 64
  wire :spu_lsurpt1_cpx_data, width: 135
  wire :spu_lsurpt2_cpx_data, width: 135
  wire :spu_lsurpt1_ldst_pckt, width: 123
  wire :spu_lsurpt1_ldxa_data, width: 64
  wire :spu_wen_pcx_wen
  wire :spu_wen_pcx_7170_sel
  wire :spu_ifu_ttype_tid_w, width: 2
  wire :spu_lsu_unc_error_w
  wire :spu_mamem_rd_eve_data, width: 66
  wire :spu_mamem_rd_odd_data, width: 66
  wire :spu_wen_pckt_req, width: 19
  wire :spu_madp_ldxa_data, width: 64
  wire :spu_lsu_stxa_ack_tid_ctl, width: 2
  wire :spu_mactl_ldxa_data_w_sel_l, width: 4
  wire :spu_mactl_ldxa_data_w_select
  wire :spu_mactl_mpa_wen
  wire :spu_mactl_maaddr_wen
  wire :spu_mactl_manp_wen
  wire :spu_wen_maln_wen
  wire :spu_mactl_mactl_reg, width: 14
  wire :spu_madp_maaddr_reg, width: 48
  wire :scan1_1
  wire :spu_lsurpt2_spu_lsurpt_ldxa_data_out, width: 64
  wire :spu_lsurpt2_spu_lsurpt_ldst_pckt_out, width: 123
  wire :spu_lsurpt2_spu_lsurpt_cpx_data_out, width: 135
  wire :spu_lsurpt1_spu_lsu_ldxa_data_w2, width: 64
  wire :spu_lsurpt1_spu_lsu_ldxa_tid_w2, width: 2
  wire :spu_lsurpt1_spu_lsu_ldst_pckt, width: 123
  wire :spu_lsurpt1_spu_lsurpt1_rs3_data_g2, width: 64
  wire :spu_lsurpt1_spu_lsurpt1_stb_empty, width: 4
  wire :spu_lsurpt1_spu_lsurpt_cpx_data_out, width: 135
  wire :spu_lsurpt1_spu_ifu_ttype_tid_w2, width: 2
  wire :spu_lsurpt1_spu_ifu_err_addr_w2, width: 36
  wire :spu_lsurpt1_spu_lsu_stxa_ack_tid, width: 2
  wire :spu_lsurpt1_spu_ldstreq_pcx, width: 123
  wire :spu_mamem_rdtag_w0_y, width: 33
  wire :spu_mamem_rdtag_w1_y, width: 33
  wire :spu_mamem_rdtag_w2_y, width: 33
  wire :spu_mamem_rdtag_w3_y, width: 33
  wire :spu_mamem_index1_x, width: 7
  wire :spu_mamem_index_sel_x
  wire :spu_mamem_dec_wrway_x, width: 4
  wire :spu_mamem_wrtag_w0_y, width: 33
  wire :spu_mamem_wrtag_w1_y, width: 33
  wire :spu_mamem_wrtag_w2_y, width: 33
  wire :spu_mamem_wrtag_w3_y, width: 33
  wire :spu_madp_spu_madp_evedata, width: 66
  wire :spu_madp_spu_madp_odddata, width: 66
  wire :spu_madp_spu_mul_op2_data, width: 64
  wire :spu_madp_spu_madp_store_data, width: 64
  wire :spu_madp_spu_madp_mpa_addr_out, width: 36
  wire :spu_madp_spu_mul_op1_data, width: 64
  wire :spu_madp_spu_madp_maaddr_reg, width: 48
  wire :spu_madp_spu_madp_ldxa_data, width: 64
  wire :spu_madp_lsu_spu_vload_data, width: 128
  wire :spu_ctl_cpx_spu_data_cx, width: 7
  wire :spu_ctl_spu_wen_pckt_req, width: 19
  wire :spu_ctl_lsu_tlu_st_rs3_data_g, width: 14
  wire :spu_ctl_spu_madp_mpa_addr
  wire :spu_ctl_mul_data_out
  wire :spu_ctl_spu_wen_ldst_pcx_vld
  wire :spu_ctl_spu_mared_data_sel_l, width: 4
  wire :spu_ctl_spu_mamul_oprnd1_mxsel_l, width: 3
  wire :spu_ctl_spu_mactl_memmxsel_l, width: 3
  wire :spu_ctl_spu_maaddr_mpa_incr_val, width: 5
  wire :spu_ctl_spu_maaddr_memindx, width: 7
  wire :spu_ctl_spu_maaddr_mamem_eveodd_sel_l, width: 4
  wire :spu_ctl_spu_lsu_stxa_ack_tid, width: 2
  wire :spu_ctl_spu_lsu_ldxa_tid_w2, width: 2
  wire :spu_ctl_spu_ifu_ttype_tid_w, width: 2
  wire :spu_ctl_spu_mactl_ldxa_data_w_sel_l, width: 4
  wire :spu_ctl_spu_mactl_mactl_reg, width: 14
  wire :spu_mamem_rd_odd_data_31_0, width: 32
  wire :spu_mamem_rd_odd_data_63_32, width: 32
  wire :spu_mamem_rd_odd_data_64_64
  wire :spu_mamem_rd_odd_data_65_65
  wire :spu_mamem_rd_eve_data_31_0, width: 32
  wire :spu_mamem_rd_eve_data_63_32, width: 32
  wire :spu_mamem_rd_eve_data_64_64
  wire :spu_mamem_rd_eve_data_65_65

  instance :spu_lsurpt2, SpuLsurpt
  port [:spu_lsurpt2, :spu_lsurpt_ldxa_data_out] => :spu_lsurpt2_spu_lsurpt_ldxa_data_out
  port [:spu_lsurpt2, :spu_lsurpt_ldst_pckt_out] => :spu_lsurpt2_spu_lsurpt_ldst_pckt_out
  port [:spu_lsurpt2, :spu_lsurpt_cpx_data_out] => :spu_lsurpt2_spu_lsurpt_cpx_data_out
  port :spu_lsurpt1_ldxa_data => [:spu_lsurpt2, :spu_lsurpt_ldxa_data_in]
  port :spu_lsurpt1_ldst_pckt => [:spu_lsurpt2, :spu_lsurpt_ldst_pckt_in]
  port :cpx_spu_data_cx => [:spu_lsurpt2, :spu_lsurpt_cpx_data_in]

  instance :spu_lsurpt1, SpuLsurpt1
  port [:spu_lsurpt1, :so] => :scan1_1
  port [:spu_lsurpt1, :spu_lsu_ldxa_data_w2] => :spu_lsurpt1_spu_lsu_ldxa_data_w2
  port [:spu_lsurpt1, :spu_lsu_ldxa_data_vld_w2] => :spu_lsu_ldxa_data_vld_w2
  port [:spu_lsurpt1, :spu_lsu_ldxa_tid_w2] => :spu_lsurpt1_spu_lsu_ldxa_tid_w2
  port [:spu_lsurpt1, :spu_lsu_ldst_pckt] => :spu_lsurpt1_spu_lsu_ldst_pckt
  port [:spu_lsurpt1, :spu_lsurpt1_rs3_data_g2] => :spu_lsurpt1_spu_lsurpt1_rs3_data_g2
  port [:spu_lsurpt1, :spu_lsu_ldxa_illgl_va_w2] => :spu_lsu_ldxa_illgl_va_w2
  port [:spu_lsurpt1, :spu_lsurpt1_stb_empty] => :spu_lsurpt1_spu_lsurpt1_stb_empty
  port [:spu_lsurpt1, :spu_lsurpt_cpx_data_out] => :spu_lsurpt1_spu_lsurpt_cpx_data_out
  port [:spu_lsurpt1, :spu_ifu_ttype_tid_w2] => :spu_lsurpt1_spu_ifu_ttype_tid_w2
  port [:spu_lsurpt1, :spu_lsu_unc_error_w2] => :spu_lsu_unc_error_w2
  port [:spu_lsurpt1, :spu_ifu_err_addr_w2] => :spu_lsurpt1_spu_ifu_err_addr_w2
  port [:spu_lsurpt1, :spu_lsu_stxa_ack_tid] => :spu_lsurpt1_spu_lsu_stxa_ack_tid
  port :spu_ctl_ldxa_illgl_va_w => [:spu_lsurpt1, :spu_ctl_ldxa_illgl_va_w]
  port :spu_madp_ldxa_data => [:spu_lsurpt1, :spu_madp_ldxa_data]
  port :spu_lsurpt1_spu_ldstreq_pcx => [:spu_lsurpt1, :spu_ldstreq_pcx]
  port :spu_ctl_ldxa_data_vld_w2 => [:spu_lsurpt1, :spu_ctl_ldxa_data_vld_w2]
  port :spu_ctl_ldxa_tid_w2 => [:spu_lsurpt1, :spu_ctl_ldxa_tid_w2]
  port :exu_lsu_rs3_data_e => [:spu_lsurpt1, :exu_lsu_rs3_data_e]
  port :lsu_spu_stb_empty => [:spu_lsurpt1, :lsu_spu_stb_empty]
  port :spu_lsurpt2_cpx_data => [:spu_lsurpt1, :spu_lsurpt_cpx_data_in]
  port :spu_wen_pcx_wen => [:spu_lsurpt1, :spu_wen_pcx_wen]
  port :spu_wen_pcx_7170_sel => [:spu_lsurpt1, :spu_wen_pcx_7170_sel]
  port :spu_ifu_ttype_tid_w => [:spu_lsurpt1, :spu_ifu_ttype_tid_w]
  port :spu_lsu_unc_error_w => [:spu_lsurpt1, :spu_lsu_unc_error_w]
  port :spu_lsu_stxa_ack_tid_ctl => [:spu_lsurpt1, :spu_lsu_stxa_ack_tid_ctl]
  port :si1 => [:spu_lsurpt1, :si]
  port :se => [:spu_lsurpt1, :se]
  port :spu_mactl_mem_reset_l => [:spu_lsurpt1, :reset_l]
  port :rclk => [:spu_lsurpt1, :rclk]

  instance :spu_mamem, BwRIdct
  port [:spu_mamem, :rdtag_w0_y] => :spu_mamem_rdtag_w0_y
  port [:spu_mamem, :rdtag_w1_y] => :spu_mamem_rdtag_w1_y
  port [:spu_mamem, :rdtag_w2_y] => :spu_mamem_rdtag_w2_y
  port [:spu_mamem, :rdtag_w3_y] => :spu_mamem_rdtag_w3_y
  port [:spu_mamem, :so] => :short_so0
  port :rclk => [:spu_mamem, :rclk]
  port :se => [:spu_mamem, :se]
  port :short_si0 => [:spu_mamem, :si]
  port :arst_l => [:spu_mamem, :reset_l]
  port :sehold => [:spu_mamem, :sehold]
  port :mem_write_disable => [:spu_mamem, :rst_tri_en]
  port :spu_maaddr_memindx => [:spu_mamem, :index0_x]
  port :spu_mamem_index1_x => [:spu_mamem, :index1_x]
  port :spu_mamem_index_sel_x => [:spu_mamem, :index_sel_x]
  port :spu_mamem_dec_wrway_x => [:spu_mamem, :dec_wrway_x]
  port :spu_mactl_mamem_ren => [:spu_mamem, :rdreq_x]
  port :spu_mactl_mamem_wen => [:spu_mamem, :wrreq_x]
  port :spu_mamem_wrtag_w0_y => [:spu_mamem, :wrtag_w0_y]
  port :spu_mamem_wrtag_w1_y => [:spu_mamem, :wrtag_w1_y]
  port :spu_mamem_wrtag_w2_y => [:spu_mamem, :wrtag_w2_y]
  port :spu_mamem_wrtag_w3_y => [:spu_mamem, :wrtag_w3_y]
  port :lsu_mamem_mrgn => [:spu_mamem, :adj]

  instance :spu_madp, SpuMadp
  port [:spu_madp, :spu_madp_evedata] => :spu_madp_spu_madp_evedata
  port [:spu_madp, :spu_madp_odddata] => :spu_madp_spu_madp_odddata
  port [:spu_madp, :spu_mul_op2_data] => :spu_madp_spu_mul_op2_data
  port [:spu_madp, :spu_madp_m_lt_n] => :spu_madp_m_lt_n
  port [:spu_madp, :spu_madp_m_eq_n] => :spu_madp_m_eq_n
  port [:spu_madp, :spu_madp_store_data] => :spu_madp_spu_madp_store_data
  port [:spu_madp, :spu_madp_cout_oprnd_sub_mod] => :spu_madp_cout_oprnd_sub_mod
  port [:spu_madp, :spu_madp_e_eq_one] => :spu_madp_e_eq_one
  port [:spu_madp, :spu_madp_mpa_addr_out] => :spu_madp_spu_madp_mpa_addr_out
  port [:spu_madp, :spu_madp_perr] => :spu_madp_perr
  port [:spu_madp, :so] => :short_so1
  port [:spu_madp, :spu_mul_op1_data] => :spu_madp_spu_mul_op1_data
  port [:spu_madp, :spu_madp_maaddr_reg] => :spu_madp_spu_madp_maaddr_reg
  port [:spu_madp, :spu_madp_ldxa_data] => :spu_madp_spu_madp_ldxa_data
  port :spu_mamul_oprnd2_wen => [:spu_madp, :spu_mamul_oprnd2_wen]
  port :spu_mamul_oprnd2_bypass => [:spu_madp, :spu_mamul_oprnd2_bypass]
  port :mul_data_out => [:spu_madp, :mul_data_out]
  port :spu_mared_data_sel_l => [:spu_madp, :spu_mared_data_sel_l]
  port :spu_mared_rdn_wen => [:spu_madp, :spu_mared_rdn_wen]
  port :spu_mared_cin_oprnd_sub_mod => [:spu_madp, :spu_mared_cin_oprnd_sub_mod]
  port :spu_maexp_e_data_wen => [:spu_madp, :spu_maexp_e_data_wen]
  port :spu_maexp_shift_e => [:spu_madp, :spu_maexp_shift_e]
  port :spu_maaddr_mpa_incr_val => [:spu_madp, :spu_maaddr_mpa_incr_val]
  port :spu_maaddr_mpa_wen => [:spu_madp, :spu_maaddr_mpa_wen]
  port :spu_maaddr_mpa_addrinc => [:spu_madp, :spu_maaddr_mpa_addrinc]
  port :spu_mactl_mpa_sel => [:spu_madp, :spu_mactl_mpa_sel]
  port :spu_mactl_ldop => [:spu_madp, :spu_mactl_ldop]
  port :spu_mactl_madp_parflop_wen => [:spu_madp, :spu_mactl_madp_parflop_wen]
  port :spu_mactl_memmxsel_l => [:spu_madp, :spu_mactl_memmxsel_l]
  port :spu_mactl_force_perr => [:spu_madp, :spu_mactl_force_perr]
  port :spu_mamem_rd_eve_data => [:spu_madp, :spu_mamem_rd_eve_data]
  port :spu_mamem_rd_odd_data => [:spu_madp, :spu_mamem_rd_odd_data]
  port :spu_mamul_oprnd1_mxsel_l => [:spu_madp, :spu_mamul_oprnd1_mxsel_l]
  port :spu_maaddr_mamem_eveodd_sel_l => [:spu_madp, :spu_maaddr_mamem_eveodd_sel_l]
  port :spu_mamul_oprnd1_wen => [:spu_madp, :spu_mamul_oprnd1_wen]
  port :spu_lsurpt1_rs3_data_g2 => [:spu_madp, :exu_spu_st_rs3_data_g2]
  port :spu_madp_lsu_spu_vload_data => [:spu_madp, :lsu_spu_vload_data]
  port :spu_mactl_mactl_reg => [:spu_madp, :spu_mactl_mactl_reg]
  port :spu_wen_maln_wen => [:spu_madp, :spu_wen_maln_wen]
  port :spu_mactl_mpa_wen => [:spu_madp, :spu_mactl_mpa_wen]
  port :spu_mactl_maaddr_wen => [:spu_madp, :spu_mactl_maaddr_wen]
  port :spu_mactl_manp_wen => [:spu_madp, :spu_mactl_manp_wen]
  port :spu_mactl_ldxa_data_w_sel_l => [:spu_madp, :spu_mactl_ldxa_data_w_sel_l]
  port :spu_mactl_ldxa_data_w_select => [:spu_madp, :spu_mactl_ldxa_data_w_select]
  port :se => [:spu_madp, :se]
  port :short_si1 => [:spu_madp, :si]
  port :sehold => [:spu_madp, :sehold]
  port :rclk => [:spu_madp, :rclk]

  instance :spu_ctl, SpuCtl
  port :spu_ctl_cpx_spu_data_cx => [:spu_ctl, :cpx_spu_data_cx]
  port [:spu_ctl, :spu_wen_pckt_req] => :spu_ctl_spu_wen_pckt_req
  port :lsu_spu_ldst_ack => [:spu_ctl, :lsu_spu_ldst_ack]
  port :spu_ctl_lsu_tlu_st_rs3_data_g => [:spu_ctl, :lsu_tlu_st_rs3_data_g]
  port :exu_spu_rsrv_data_e => [:spu_ctl, :spu_lsurpt1_rsrv_data_e]
  port :spu_ctl_spu_madp_mpa_addr => [:spu_ctl, :spu_madp_mpa_addr]
  port :ifu_spu_trap_ack => [:spu_ctl, :ifu_spu_trap_ack]
  port :spu_ctl_mul_data_out => [:spu_ctl, :mul_data_out]
  port [:spu_ctl, :spu_mul_mulres_lshft] => :spu_mul_mulres_lshft
  port [:spu_ctl, :spu_mamul_oprnd2_bypass] => :spu_mamul_oprnd2_bypass
  port [:spu_ctl, :spu_mactl_ldop] => :spu_mactl_ldop
  port [:spu_ctl, :spu_wen_ldst_pcx_vld] => :spu_ctl_spu_wen_ldst_pcx_vld
  port [:spu_ctl, :spu_wen_pcx_wen] => :spu_wen_pcx_wen
  port [:spu_ctl, :spu_wen_pcx_7170_sel] => :spu_wen_pcx_7170_sel
  port [:spu_ctl, :spu_ifu_corr_err_w2] => :spu_ifu_corr_err_w2
  port [:spu_ctl, :spu_ifu_unc_err_w] => :spu_ifu_unc_err_w1
  port [:spu_ctl, :spu_lsu_unc_error_w] => :spu_lsu_unc_error_w
  port [:spu_ctl, :spu_ifu_mamem_err_w] => :spu_ifu_mamem_err_w1
  port [:spu_ctl, :spu_ifu_int_w2] => :spu_ifu_int_w2
  port [:spu_ctl, :spu_lsu_ldxa_illgl_va_w2] => :spu_ctl_ldxa_illgl_va_w
  port :const_cpuid => [:spu_ctl, :cpuid]
  port :ifu_spu_nceen => [:spu_ctl, :ifu_spu_nceen]
  port [:spu_ctl, :spu_tlu_rsrv_illgl_m] => :spu_tlu_rsrv_illgl_m
  port [:spu_ctl, :spu_mul_req_vld] => :spu_mul_req_vld
  port [:spu_ctl, :spu_mul_areg_shf] => :spu_mul_areg_shf
  port [:spu_ctl, :spu_mul_areg_rst] => :spu_mul_areg_rst
  port [:spu_ctl, :spu_mul_acc] => :spu_mul_acc
  port [:spu_ctl, :spu_mared_rdn_wen] => :spu_mared_rdn_wen
  port [:spu_ctl, :spu_mared_data_sel_l] => :spu_ctl_spu_mared_data_sel_l
  port [:spu_ctl, :spu_mared_cin_oprnd_sub_mod] => :spu_mared_cin_oprnd_sub_mod
  port [:spu_ctl, :spu_mamul_oprnd2_wen] => :spu_mamul_oprnd2_wen
  port [:spu_ctl, :spu_mamul_oprnd1_mxsel_l] => :spu_ctl_spu_mamul_oprnd1_mxsel_l
  port [:spu_ctl, :spu_mamul_oprnd1_wen] => :spu_mamul_oprnd1_wen
  port [:spu_ctl, :spu_maexp_shift_e] => :spu_maexp_shift_e
  port [:spu_ctl, :spu_maexp_e_data_wen] => :spu_maexp_e_data_wen
  port [:spu_ctl, :spu_mactl_mpa_sel] => :spu_mactl_mpa_sel
  port [:spu_ctl, :spu_mactl_memodd_wen] => :spu_mactl_memodd_wen
  port [:spu_ctl, :spu_mactl_memmxsel_l] => :spu_ctl_spu_mactl_memmxsel_l
  port [:spu_ctl, :spu_mactl_memeve_wen] => :spu_mactl_memeve_wen
  port [:spu_ctl, :spu_mactl_mamem_ren] => :spu_mactl_mamem_ren
  port [:spu_ctl, :spu_mactl_mamem_wen] => :spu_mactl_mamem_wen
  port [:spu_ctl, :spu_mactl_madp_parflop_wen] => :spu_mactl_madp_parflop_wen
  port [:spu_ctl, :spu_mactl_force_perr] => :spu_mactl_force_perr
  port [:spu_ctl, :spu_maaddr_mpa_wen] => :spu_maaddr_mpa_wen
  port [:spu_ctl, :spu_maaddr_mpa_incr_val] => :spu_ctl_spu_maaddr_mpa_incr_val
  port [:spu_ctl, :spu_maaddr_mpa_addrinc] => :spu_maaddr_mpa_addrinc
  port [:spu_ctl, :spu_maaddr_memindx] => :spu_ctl_spu_maaddr_memindx
  port [:spu_ctl, :spu_maaddr_mamem_eveodd_sel_l] => :spu_ctl_spu_maaddr_mamem_eveodd_sel_l
  port [:spu_ctl, :spu_lsu_stxa_ack_tid] => :spu_ctl_spu_lsu_stxa_ack_tid
  port [:spu_ctl, :spu_lsu_stxa_ack] => :spu_lsu_stxa_ack
  port [:spu_ctl, :spu_lsu_ldxa_tid_w2] => :spu_ctl_spu_lsu_ldxa_tid_w2
  port [:spu_ctl, :spu_lsu_ldxa_data_vld_w2] => :spu_ctl_ldxa_data_vld_w2
  port [:spu_ctl, :spu_ifu_ttype_w2] => :spu_ifu_ttype_w2
  port [:spu_ctl, :spu_ifu_ttype_vld_w2] => :spu_ifu_ttype_vld_w2
  port [:spu_ctl, :spu_ifu_ttype_tid_w] => :spu_ctl_spu_ifu_ttype_tid_w
  port [:spu_ctl, :so] => :so1
  port [:spu_ctl, :spu_mactl_mem_reset_l] => :spu_mactl_mem_reset_l
  port :mux_drive_disable => [:spu_ctl, :mux_drive_disable]
  port :mem_bypass => [:spu_ctl, :mem_bypass]
  port :sehold => [:spu_ctl, :sehold]
  port [:spu_ctl, :spu_mactl_ldxa_data_w_sel_l] => :spu_ctl_spu_mactl_ldxa_data_w_sel_l
  port [:spu_ctl, :spu_mactl_ldxa_data_w_select] => :spu_mactl_ldxa_data_w_select
  port [:spu_ctl, :spu_mactl_mpa_wen] => :spu_mactl_mpa_wen
  port [:spu_ctl, :spu_mactl_maaddr_wen] => :spu_mactl_maaddr_wen
  port [:spu_ctl, :spu_mactl_manp_wen] => :spu_mactl_manp_wen
  port [:spu_ctl, :spu_wen_maln_wen] => :spu_wen_maln_wen
  port [:spu_ctl, :spu_mactl_mactl_reg] => :spu_ctl_spu_mactl_mactl_reg
  port :spu_madp_maaddr_reg => [:spu_ctl, :spu_madp_maaddr_reg]
  port :spu_lsurpt1_stb_empty => [:spu_ctl, :lsu_spu_stb_empty]
  port :lsu_spu_strm_ack_cmplt => [:spu_ctl, :lsu_spu_strm_ack_cmplt]
  port :lsu_spu_early_flush_g => [:spu_ctl, :lsu_spu_early_flush_g]
  port :tlu_spu_flush_w => [:spu_ctl, :tlu_spu_flush_w]
  port :ifu_spu_flush_w => [:spu_ctl, :ifu_spu_flush_w]
  port :spu_madp_perr => [:spu_ctl, :spu_madp_perr]
  port :spu_madp_m_lt_n => [:spu_ctl, :spu_madp_m_lt_n]
  port :spu_madp_m_eq_n => [:spu_ctl, :spu_madp_m_eq_n]
  port :spu_madp_e_eq_one => [:spu_ctl, :spu_madp_e_eq_one]
  port :spu_madp_cout_oprnd_sub_mod => [:spu_ctl, :spu_madp_cout_oprnd_sub_mod]
  port :scan1_1 => [:spu_ctl, :si]
  port :se => [:spu_ctl, :se]
  port :grst_l => [:spu_ctl, :grst_l]
  port :arst_l => [:spu_ctl, :arst_l]
  port :mul_spu_shf_ack => [:spu_ctl, :mul_spu_shf_ack]
  port :mul_spu_ack => [:spu_ctl, :mul_spu_ack]
  port :lsu_spu_asi_state_e => [:spu_ctl, :lsu_spu_asi_state_e]
  port :ifu_tlu_thrid_e => [:spu_ctl, :ifu_tlu_thrid_e]
  port :ifu_spu_inst_vld_w => [:spu_ctl, :ifu_spu_inst_vld_w]
  port :ifu_lsu_st_inst_e => [:spu_ctl, :ifu_lsu_st_inst_e]
  port :ifu_lsu_ld_inst_e => [:spu_ctl, :ifu_lsu_ld_inst_e]
  port :ifu_lsu_alt_space_e => [:spu_ctl, :ifu_lsu_alt_space_e]
  port :exu_lsu_ldst_va_e => [:spu_ctl, :exu_lsu_ldst_va_e]
  port :rclk => [:spu_ctl, :rclk]

  behavior do
    spu_lsu_ldxa_data_w2 <= spu_lsurpt2_spu_lsurpt_ldxa_data_out
    spu_lsurpt2_cpx_data <= spu_lsurpt2_spu_lsurpt_cpx_data_out
    spu_lsurpt1_ldxa_data <= spu_lsurpt1_spu_lsu_ldxa_data_w2
    spu_lsu_ldxa_tid_w2 <= spu_lsurpt1_spu_lsu_ldxa_tid_w2
    spu_lsurpt1_ldst_pckt <= spu_lsurpt1_spu_lsu_ldst_pckt
    spu_lsurpt1_rs3_data_g2 <= spu_lsurpt1_spu_lsurpt1_rs3_data_g2
    spu_lsurpt1_stb_empty <= spu_lsurpt1_spu_lsurpt1_stb_empty
    spu_lsurpt1_cpx_data <= spu_lsurpt1_spu_lsurpt_cpx_data_out
    spu_ifu_ttype_tid_w2 <= spu_lsurpt1_spu_ifu_ttype_tid_w2
    spu_ifu_err_addr_w2 <= spu_lsurpt1_spu_ifu_err_addr_w2
    spu_lsu_stxa_ack_tid <= spu_lsurpt1_spu_lsu_stxa_ack_tid
    spu_lsurpt1_spu_ldstreq_pcx <= cat(
      spu_wen_pckt_req, lit(0, width: 1), spu_madp_mpa_addr_out, lit(0, width: 3),
      spu_madp_store_data
    )
    spu_mamem_index1_x <= lit(0, width: 7)
    spu_mamem_index_sel_x <= lit(0, width: 1)
    spu_mamem_dec_wrway_x <= cat(spu_mactl_memeve_wen, spu_mactl_memeve_wen, spu_mactl_memodd_wen, spu_mactl_memodd_wen)
    spu_mamem_wrtag_w0_y <= cat(spu_madp_odddata[64], spu_madp_odddata[31..0])
    spu_mamem_wrtag_w1_y <= cat(spu_madp_odddata[65], spu_madp_odddata[63..32])
    spu_mamem_wrtag_w2_y <= cat(spu_madp_evedata[64], spu_madp_evedata[31..0])
    spu_mamem_wrtag_w3_y <= cat(spu_madp_evedata[65], spu_madp_evedata[63..32])
    spu_madp_evedata <= spu_madp_spu_madp_evedata
    spu_madp_odddata <= spu_madp_spu_madp_odddata
    spu_mul_op2_data <= spu_madp_spu_mul_op2_data
    spu_madp_store_data <= spu_madp_spu_madp_store_data
    spu_madp_mpa_addr_out <= spu_madp_spu_madp_mpa_addr_out
    spu_mul_op1_data <= spu_madp_spu_mul_op1_data
    spu_madp_maaddr_reg <= spu_madp_spu_madp_maaddr_reg
    spu_madp_ldxa_data <= spu_madp_spu_madp_ldxa_data
    spu_madp_lsu_spu_vload_data <= spu_lsurpt1_cpx_data[127..0]
    spu_ctl_cpx_spu_data_cx <= spu_lsurpt1_cpx_data[134..128]
    spu_wen_pckt_req <= spu_ctl_spu_wen_pckt_req
    spu_ctl_lsu_tlu_st_rs3_data_g <= spu_lsurpt1_rs3_data_g2[13..0]
    spu_ctl_spu_madp_mpa_addr <= spu_madp_mpa_addr_out[0]
    spu_ctl_mul_data_out <= mul_data_out[0]
    spu_mared_data_sel_l <= spu_ctl_spu_mared_data_sel_l
    spu_mamul_oprnd1_mxsel_l <= spu_ctl_spu_mamul_oprnd1_mxsel_l
    spu_mactl_memmxsel_l <= spu_ctl_spu_mactl_memmxsel_l
    spu_maaddr_mpa_incr_val <= spu_ctl_spu_maaddr_mpa_incr_val
    spu_maaddr_memindx <= spu_ctl_spu_maaddr_memindx
    spu_maaddr_mamem_eveodd_sel_l <= spu_ctl_spu_maaddr_mamem_eveodd_sel_l
    spu_lsu_stxa_ack_tid_ctl <= spu_ctl_spu_lsu_stxa_ack_tid
    spu_ctl_ldxa_tid_w2 <= spu_ctl_spu_lsu_ldxa_tid_w2
    spu_ifu_ttype_tid_w <= spu_ctl_spu_ifu_ttype_tid_w
    spu_mactl_ldxa_data_w_sel_l <= spu_ctl_spu_mactl_ldxa_data_w_sel_l
    spu_mactl_mactl_reg <= spu_ctl_spu_mactl_mactl_reg
    spu_lsu_ldst_pckt <= cat(spu_ctl_spu_wen_ldst_pcx_vld, spu_lsurpt2_spu_lsurpt_ldst_pckt_out)
    spu_mamem_rd_odd_data_31_0 <= spu_mamem_rdtag_w0_y[31..0]
    spu_mamem_rd_odd_data_63_32 <= spu_mamem_rdtag_w1_y[31..0]
    spu_mamem_rd_odd_data_64_64 <= spu_mamem_rdtag_w0_y[32]
    spu_mamem_rd_odd_data_65_65 <= spu_mamem_rdtag_w1_y[32]
    spu_mamem_rd_odd_data <= cat(
      spu_mamem_rd_odd_data_65_65, spu_mamem_rd_odd_data_64_64, spu_mamem_rd_odd_data_63_32,
      spu_mamem_rd_odd_data_31_0
    )
    spu_mamem_rd_eve_data_31_0 <= spu_mamem_rdtag_w2_y[31..0]
    spu_mamem_rd_eve_data_63_32 <= spu_mamem_rdtag_w3_y[31..0]
    spu_mamem_rd_eve_data_64_64 <= spu_mamem_rdtag_w2_y[32]
    spu_mamem_rd_eve_data_65_65 <= spu_mamem_rdtag_w3_y[32]
    spu_mamem_rd_eve_data <= cat(
      spu_mamem_rd_eve_data_65_65, spu_mamem_rd_eve_data_64_64, spu_mamem_rd_eve_data_63_32,
      spu_mamem_rd_eve_data_31_0
    )
  end
end
