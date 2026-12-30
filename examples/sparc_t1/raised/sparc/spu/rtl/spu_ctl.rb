# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_ctl.v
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

# design/sys/iop/sparc/spu/rtl/spu_ctl.v:30 (fixed configuration)
class SpuCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_ctl"
  end

  input :cpx_spu_data_cx, width: 7
  output :spu_wen_pckt_req, width: 19
  input :lsu_spu_ldst_ack
  input :lsu_tlu_st_rs3_data_g, width: 14
  input :spu_lsurpt1_rsrv_data_e, width: 3
  input :spu_madp_mpa_addr
  input :ifu_spu_trap_ack
  input :mul_data_out
  output :spu_mul_mulres_lshft
  output :spu_mamul_oprnd2_bypass
  output :spu_mactl_ldop
  output :spu_wen_ldst_pcx_vld
  output :spu_wen_pcx_wen
  output :spu_wen_pcx_7170_sel
  output :spu_ifu_corr_err_w2
  output :spu_ifu_unc_err_w
  output :spu_lsu_unc_error_w
  output :spu_ifu_mamem_err_w
  output :spu_ifu_int_w2
  output :spu_lsu_ldxa_illgl_va_w2
  input :cpuid, width: 3
  input :ifu_spu_nceen, width: 4
  output :spu_tlu_rsrv_illgl_m
  output :spu_mul_req_vld
  output :spu_mul_areg_shf
  output :spu_mul_areg_rst
  output :spu_mul_acc
  output :spu_mared_rdn_wen
  output :spu_mared_data_sel_l, width: 4
  output :spu_mared_cin_oprnd_sub_mod
  output :spu_mamul_oprnd2_wen
  output :spu_mamul_oprnd1_mxsel_l, width: 3
  output :spu_mamul_oprnd1_wen
  output :spu_maexp_shift_e
  output :spu_maexp_e_data_wen
  output :spu_mactl_mpa_sel
  output :spu_mactl_memodd_wen
  output :spu_mactl_memmxsel_l, width: 3
  output :spu_mactl_memeve_wen
  output :spu_mactl_mamem_ren
  output :spu_mactl_mamem_wen
  output :spu_mactl_madp_parflop_wen
  output :spu_mactl_force_perr
  output :spu_maaddr_mpa_wen
  output :spu_maaddr_mpa_incr_val, width: 5
  output :spu_maaddr_mpa_addrinc
  output :spu_maaddr_memindx, width: 7
  output :spu_maaddr_mamem_eveodd_sel_l, width: 4
  output :spu_lsu_stxa_ack_tid, width: 2
  output :spu_lsu_stxa_ack
  output :spu_lsu_ldxa_tid_w2, width: 2
  output :spu_lsu_ldxa_data_vld_w2
  output :spu_ifu_ttype_w2
  output :spu_ifu_ttype_vld_w2
  output :spu_ifu_ttype_tid_w, width: 2
  output :so
  output :spu_mactl_mem_reset_l
  input :mux_drive_disable
  input :mem_bypass
  input :sehold
  output :spu_mactl_ldxa_data_w_sel_l, width: 4
  output :spu_mactl_ldxa_data_w_select
  output :spu_mactl_mpa_wen
  output :spu_mactl_maaddr_wen
  output :spu_mactl_manp_wen
  output :spu_wen_maln_wen
  output :spu_mactl_mactl_reg, width: 14
  input :spu_madp_maaddr_reg, width: 48
  input :lsu_spu_stb_empty, width: 4
  input :lsu_spu_strm_ack_cmplt, width: 2
  input :lsu_spu_early_flush_g
  input :tlu_spu_flush_w
  input :ifu_spu_flush_w
  input :spu_madp_perr
  input :spu_madp_m_lt_n
  input :spu_madp_m_eq_n
  input :spu_madp_e_eq_one
  input :spu_madp_cout_oprnd_sub_mod
  input :si
  input :se
  input :grst_l
  input :arst_l
  input :mul_spu_shf_ack
  input :mul_spu_ack
  input :lsu_spu_asi_state_e, width: 8
  input :ifu_tlu_thrid_e, width: 2
  input :ifu_spu_inst_vld_w
  input :ifu_lsu_st_inst_e
  input :ifu_lsu_ld_inst_e
  input :ifu_lsu_alt_space_e
  input :exu_lsu_ldst_va_e, width: 8
  input :rclk

  wire :spu_maaeqb_oprnd1_mxsel, width: 2
  wire :spu_maaddr_len_cntr, width: 6
  wire :spu_mactl_mactl_len, width: 6
  wire :spu_mald_ld_done
  wire :spu_wen_mast_ack
  wire :spu_wen_mald_ack
  wire :spu_wen_vld_maln
  wire :spu_mactl_streq
  wire :spu_mald_ldreq
  wire :spu_wen_allma_stacks_ok
  wire :spu_wen_ma_unc_err_pulse
  wire :spu_wen_ma_unc_err
  wire :spu_wen_ma_cor_err
  wire :spu_mactl_uncerr_rst
  wire :spu_mactl_ctl_reset
  wire :spu_mald_rstln
  wire :spu_mactl_stop
  wire :spu_maaddr_len_neqz
  wire :spu_mast_maaddr_addrinc
  wire :spu_mast_memren
  wire :spu_mast_stbuf_wen
  wire :spu_mast_mpa_addrinc
  wire :spu_mast_streq
  wire :spu_mast_done_set
  wire :spu_mactl_stxa_force_abort
  wire :spu_mactl_perr_set
  wire :spu_mactl_iss_pulse_dly
  wire :spu_mald_maaddr_addrinc
  wire :spu_mald_memwen
  wire :spu_mald_mpa_addrinc
  wire :spu_mald_force_mpa_add16
  wire :spu_mald_done_set
  wire :spu_maaddr_mpa1maddr0
  wire :spu_maaddr_wrindx_0
  wire :spu_mactl_iss_pulse_pre
  wire :spu_mactl_iss_pulse
  wire :spu_mactl_mulop
  wire :spu_mactl_redop
  wire :spu_mactl_expop
  wire :spu_mactl_ma_kill_op
  wire :spu_mamul_memwen
  wire :spu_mamul_memren
  wire :spu_maaeqb_memwen
  wire :spu_maaeqb_memren
  wire :spu_mared_memren
  wire :spu_mared_memwen
  wire :spu_mared_done_set
  wire :spu_maexp_done_set
  wire :spu_maexp_memren
  wire :spu_maaddr_nooddwr_on_leneq1
  wire :spu_mared_not_idle
  wire :spu_maaddr_iequtwolenplus2
  wire :spu_maaddr_iequtwolenplus1
  wire :spu_maaddr_jequiminus1
  wire :spu_maaddr_jequlen
  wire :spu_maaddr_halfpnt_set
  wire :spu_maaddr_len_eqmax
  wire :spu_maaddr_esmod64
  wire :spu_maaddr_esmax
  wire :spu_maaddr_jequiminus1rshft
  wire :spu_maaddr_iequtwolen
  wire :spu_maaddr_ieven
  wire :spu_maaddr_ieq0
  wire :spu_maaddr_aequb
  wire :spu_maaddr_jptr_eqz_mared
  wire :spu_mamul_rst
  wire :spu_mamul_jjptr_sel
  wire :spu_mamul_rst_iptr
  wire :spu_mamul_rst_jptr
  wire :spu_mamul_incr_iptr
  wire :spu_mamul_incr_jptr
  wire :spu_mamul_a_rd_oprnd_sel
  wire :spu_mamul_ax_rd_oprnd_sel
  wire :spu_mamul_b_rd_oprnd_sel
  wire :spu_mamul_ba_rd_oprnd_sel
  wire :spu_mamul_m_rd_oprnd_sel
  wire :spu_mamul_n_rd_oprnd_sel
  wire :spu_mamul_m_wr_oprnd_sel
  wire :spu_mared_me_rd_oprnd_sel
  wire :spu_mared_xe_wr_oprnd_sel
  wire :spu_mamul_me_rd_oprnd_sel
  wire :spu_mamul_me_wr_oprnd_sel
  wire :spu_mamul_i_ptr_sel
  wire :spu_mamul_iminus1_ptr_sel
  wire :spu_mamul_j_ptr_sel
  wire :spu_mamul_iminusj_ptr_sel
  wire :spu_mamul_iminuslenminus1_sel
  wire :spu_mamul_jjptr_wen
  wire :spu_mared_m_rd_oprnd_sel
  wire :spu_mared_nm_rd_oprnd_sel
  wire :spu_mared_x_wr_oprnd_sel
  wire :spu_mared_a_rd_oprnd_sel
  wire :spu_mared_nr_rd_oprnd_sel
  wire :spu_mared_r_wr_oprnd_sel
  wire :spu_mared_j_ptr_sel
  wire :spu_mared_update_jptr
  wire :spu_mared_rst_jptr
  wire :spu_mared_maxlen_wen
  wire :spu_mared_cin_set_4sub
  wire :spu_mared_start_wen
  wire :spu_mared_start_sel
  wire :spu_maexp_incr_es_ptr
  wire :spu_maexp_e_rd_oprnd_sel
  wire :spu_maexp_es_max_init
  wire :spu_maexp_es_e_ptr_rst
  wire :spu_maaeqb_irshft_sel
  wire :spu_mared_update_redwr_jptr
  wire :spu_mared_jjptr_wen
  wire :spu_mamul_mul_done
  wire :spu_maaeqb_jjptr_sel
  wire :spu_mared_oprnd2_wen
  wire :spu_maexp_start_mulred_anoteqb
  wire :spu_maaeqb_rst_iptr
  wire :spu_maaeqb_rst_jptr
  wire :spu_maaeqb_incr_iptr
  wire :spu_maaeqb_incr_jptr
  wire :spu_maaeqb_a_rd_oprnd_sel
  wire :spu_maaeqb_ax_rd_oprnd_sel
  wire :spu_maaeqb_m_rd_oprnd_sel
  wire :spu_maaeqb_me_rd_oprnd_sel
  wire :spu_maaeqb_n_rd_oprnd_sel
  wire :spu_maaeqb_m_wr_oprnd_sel
  wire :spu_maaeqb_me_wr_oprnd_sel
  wire :spu_maaeqb_iminus1_ptr_sel
  wire :spu_maaeqb_j_ptr_sel
  wire :spu_maaeqb_iminusj_ptr_sel
  wire :spu_maaeqb_iminuslenminus1_sel
  wire :spu_maaeqb_jjptr_wen
  wire :spu_maaeqb_oprnd2_wen
  wire :spu_maaeqb_oprnd2_bypass
  wire :spu_maaeqb_oprnd1_wen
  wire :spu_maaeqb_mul_req_vld
  wire :spu_maaeqb_mul_areg_shf
  wire :spu_maaeqb_mul_acc
  wire :spu_maaeqb_mul_areg_rst
  wire :spu_maaeqb_mul_done
  wire :spu_mared_red_done
  wire :spu_maexp_start_mulred_aequb
  wire :spu_wen_spu_wen_pckt_req, width: 19
  wire :spu_wen_lsu_spu_vload_rtntyp, width: 4
  wire :spu_wen_lsu_spu_vload_vld
  wire :spu_wen_lsu_spu_st_ack_tid, width: 2
  wire :spu_wen_lsu_spu_st_asop
  wire :spu_wen_lsu_spu_ld_ack_tid, width: 2
  wire :spu_wen_lsu_spu_ld_asop
  wire :spu_wen_l2_err, width: 2
  wire :spu_mactl_spu_mactl_memmxsel_l, width: 3
  wire :spu_mactl_spu_mactl_ldxa_data_w_sel_l, width: 4
  wire :spu_mactl_spu_lsu_ldxa_tid_w2, width: 2
  wire :spu_mactl_spu_lsu_stxa_ack_tid, width: 2
  wire :spu_mactl_spu_mactl_ldxa_mactl_reg, width: 14
  wire :spu_mactl_spu_ifu_ttype_tid_w, width: 2
  wire :spu_mactl_spu_mactl_mactl_len, width: 6
  wire :spu_maaddr_spu_maaddr_memindx, width: 7
  wire :spu_maaddr_spu_maaddr_mamem_eveodd_sel_l, width: 4
  wire :spu_maaddr_spu_maaddr_mpa_incr_val, width: 5
  wire :spu_maaddr_spu_maaddr_len_cntr, width: 6
  wire :spu_mamul_spu_mamul_oprnd1_mxsel_l, width: 3
  wire :spu_mared_spu_mared_data_sel_l, width: 4
  wire :spu_maaeqb_spu_maaeqb_oprnd1_mxsel, width: 2

  instance :spu_wen, SpuWen
  port [:spu_wen, :spu_wen_maln_wen] => :spu_wen_maln_wen
  port [:spu_wen, :spu_wen_vld_maln] => :spu_wen_vld_maln
  port [:spu_wen, :spu_wen_mast_ack] => :spu_wen_mast_ack
  port [:spu_wen, :spu_wen_mald_ack] => :spu_wen_mald_ack
  port [:spu_wen, :spu_wen_ldst_pcx_vld] => :spu_wen_ldst_pcx_vld
  port [:spu_wen, :spu_wen_allma_stacks_ok] => :spu_wen_allma_stacks_ok
  port [:spu_wen, :spu_wen_ma_unc_err_pulse] => :spu_wen_ma_unc_err_pulse
  port [:spu_wen, :spu_wen_ma_unc_err] => :spu_wen_ma_unc_err
  port [:spu_wen, :spu_wen_ma_cor_err] => :spu_wen_ma_cor_err
  port [:spu_wen, :spu_wen_pckt_req] => :spu_wen_spu_wen_pckt_req
  port :spu_mald_ldreq => [:spu_wen, :spu_mald_ldreq]
  port :spu_mactl_streq => [:spu_wen, :spu_mactl_streq]
  port :spu_wen_lsu_spu_vload_rtntyp => [:spu_wen, :lsu_spu_vload_rtntyp]
  port :spu_wen_lsu_spu_vload_vld => [:spu_wen, :lsu_spu_vload_vld]
  port :spu_wen_lsu_spu_st_ack_tid => [:spu_wen, :lsu_spu_st_ack_tid]
  port :spu_wen_lsu_spu_st_asop => [:spu_wen, :lsu_spu_st_asop]
  port :lsu_spu_ldst_ack => [:spu_wen, :lsu_spu_st_ackvld]
  port :spu_wen_lsu_spu_ld_ack_tid => [:spu_wen, :lsu_spu_ld_ack_tid]
  port :spu_wen_lsu_spu_ld_asop => [:spu_wen, :lsu_spu_ld_asop]
  port :lsu_spu_ldst_ack => [:spu_wen, :lsu_spu_ld_ackvld]
  port :spu_mald_ld_done => [:spu_wen, :spu_mald_done]
  port :spu_mald_rstln => [:spu_wen, :spu_mald_rstln]
  port :lsu_spu_strm_ack_cmplt => [:spu_wen, :lsu_spu_strm_ack_cmplt]
  port :spu_wen_l2_err => [:spu_wen, :l2_err]
  port :spu_mactl_uncerr_rst => [:spu_wen, :spu_mactl_uncerr_rst]
  port :cpuid => [:spu_wen, :cpuid]
  port :se => [:spu_wen, :se]
  port :spu_mactl_ctl_reset => [:spu_wen, :reset]
  port :rclk => [:spu_wen, :rclk]

  instance :spu_mast, SpuMast
  port [:spu_mast, :spu_mast_maaddr_addrinc] => :spu_mast_maaddr_addrinc
  port [:spu_mast, :spu_mast_memren] => :spu_mast_memren
  port [:spu_mast, :spu_mast_stbuf_wen] => :spu_mast_stbuf_wen
  port [:spu_mast, :spu_mast_mpa_addrinc] => :spu_mast_mpa_addrinc
  port [:spu_mast, :spu_mast_streq] => :spu_mast_streq
  port [:spu_mast, :spu_mast_done_set] => :spu_mast_done_set
  port :spu_mactl_iss_pulse_dly => [:spu_mast, :spu_mactl_iss_pulse_dly]
  port :spu_mactl_stop => [:spu_mast, :mactl_stop]
  port :spu_wen_mast_ack => [:spu_mast, :streq_ack]
  port :spu_maaddr_len_neqz => [:spu_mast, :len_neqz]
  port :spu_wen_allma_stacks_ok => [:spu_mast, :spu_wen_allma_stacks_ok]
  port :spu_mactl_perr_set => [:spu_mast, :spu_mactl_perr_set]
  port :spu_mactl_stxa_force_abort => [:spu_mast, :spu_mactl_stxa_force_abort]
  port :se => [:spu_mast, :se]
  port :spu_mactl_ctl_reset => [:spu_mast, :reset]
  port :rclk => [:spu_mast, :rclk]

  instance :spu_mald, SpuMald
  port [:spu_mald, :spu_mald_rstln] => :spu_mald_rstln
  port [:spu_mald, :spu_mald_maaddr_addrinc] => :spu_mald_maaddr_addrinc
  port [:spu_mald, :spu_mald_memwen] => :spu_mald_memwen
  port [:spu_mald, :spu_mald_mpa_addrinc] => :spu_mald_mpa_addrinc
  port [:spu_mald, :spu_mald_ldreq] => :spu_mald_ldreq
  port [:spu_mald, :spu_mald_done] => :spu_mald_ld_done
  port [:spu_mald, :spu_mald_force_mpa_add16] => :spu_mald_force_mpa_add16
  port [:spu_mald, :spu_mald_done_set] => :spu_mald_done_set
  port :spu_mactl_ldop => [:spu_mald, :ld_inprog]
  port :spu_wen_mald_ack => [:spu_mald, :ldreq_ack]
  port :spu_wen_vld_maln => [:spu_mald, :ln_received]
  port :spu_maaddr_len_neqz => [:spu_mald, :len_neqz]
  port :spu_mactl_ldop => [:spu_mald, :mactl_ldop]
  port :spu_maaddr_mpa1maddr0 => [:spu_mald, :spu_maaddr_mpa1maddr0]
  port :spu_mactl_iss_pulse_dly => [:spu_mald, :spu_mactl_iss_pulse_dly]
  port :spu_wen_ma_unc_err_pulse => [:spu_mald, :spu_wen_ma_unc_err_pulse]
  port :spu_mactl_stxa_force_abort => [:spu_mald, :spu_mactl_stxa_force_abort]
  port :se => [:spu_mald, :se]
  port :spu_mactl_ctl_reset => [:spu_mald, :reset]
  port :rclk => [:spu_mald, :rclk]

  instance :spu_mactl, SpuMactl
  port [:spu_mactl, :spu_mactl_iss_pulse] => :spu_mactl_iss_pulse
  port [:spu_mactl, :spu_mactl_mpa_wen] => :spu_mactl_mpa_wen
  port [:spu_mactl, :spu_mactl_maaddr_wen] => :spu_mactl_maaddr_wen
  port [:spu_mactl, :spu_mactl_manp_wen] => :spu_mactl_manp_wen
  port [:spu_mactl, :spu_mactl_ldop] => :spu_mactl_ldop
  port [:spu_mactl, :spu_mactl_stop] => :spu_mactl_stop
  port [:spu_mactl, :spu_mactl_mulop] => :spu_mactl_mulop
  port [:spu_mactl, :spu_mactl_redop] => :spu_mactl_redop
  port [:spu_mactl, :spu_mactl_expop] => :spu_mactl_expop
  port [:spu_mactl, :spu_mactl_memmxsel_l] => :spu_mactl_spu_mactl_memmxsel_l
  port [:spu_mactl, :spu_mactl_memeve_wen] => :spu_mactl_memeve_wen
  port [:spu_mactl, :spu_mactl_memodd_wen] => :spu_mactl_memodd_wen
  port [:spu_mactl, :spu_mactl_mamem_ren] => :spu_mactl_mamem_ren
  port [:spu_mactl, :spu_mactl_mamem_wen] => :spu_mactl_mamem_wen
  port [:spu_mactl, :spu_mactl_iss_pulse_dly] => :spu_mactl_iss_pulse_dly
  port [:spu_mactl, :spu_mactl_ldxa_data_w_sel_l] => :spu_mactl_spu_mactl_ldxa_data_w_sel_l
  port [:spu_mactl, :spu_mactl_ldxa_data_w_select] => :spu_mactl_ldxa_data_w_select
  port [:spu_mactl, :spu_mactl_mpa_sel] => :spu_mactl_mpa_sel
  port [:spu_mactl, :spu_mactl_madp_parflop_wen] => :spu_mactl_madp_parflop_wen
  port [:spu_mactl, :spu_lsu_ldxa_data_vld_w2] => :spu_lsu_ldxa_data_vld_w2
  port [:spu_mactl, :spu_lsu_ldxa_tid_w2] => :spu_mactl_spu_lsu_ldxa_tid_w2
  port [:spu_mactl, :spu_lsu_stxa_ack] => :spu_lsu_stxa_ack
  port [:spu_mactl, :spu_lsu_stxa_ack_tid] => :spu_mactl_spu_lsu_stxa_ack_tid
  port [:spu_mactl, :spu_mactl_ldxa_mactl_reg] => :spu_mactl_spu_mactl_ldxa_mactl_reg
  port [:spu_mactl, :spu_mactl_force_perr] => :spu_mactl_force_perr
  port [:spu_mactl, :spu_ifu_ttype_w2] => :spu_ifu_ttype_w2
  port [:spu_mactl, :spu_ifu_ttype_vld_w2] => :spu_ifu_ttype_vld_w2
  port [:spu_mactl, :spu_ifu_ttype_tid_w] => :spu_mactl_spu_ifu_ttype_tid_w
  port [:spu_mactl, :spu_tlu_rsrv_illgl_m] => :spu_tlu_rsrv_illgl_m
  port [:spu_mactl, :spu_ifu_corr_err_w2] => :spu_ifu_corr_err_w2
  port [:spu_mactl, :spu_ifu_unc_err_w] => :spu_ifu_unc_err_w
  port [:spu_mactl, :spu_lsu_unc_error_w] => :spu_lsu_unc_error_w
  port [:spu_mactl, :spu_ifu_mamem_err_w] => :spu_ifu_mamem_err_w
  port [:spu_mactl, :spu_ifu_int_w2] => :spu_ifu_int_w2
  port [:spu_mactl, :spu_lsu_ldxa_illgl_va_w2] => :spu_lsu_ldxa_illgl_va_w2
  port [:spu_mactl, :spu_mactl_streq] => :spu_mactl_streq
  port [:spu_mactl, :spu_mactl_ctl_reset] => :spu_mactl_ctl_reset
  port [:spu_mactl, :spu_mactl_mem_reset_l] => :spu_mactl_mem_reset_l
  port [:spu_mactl, :spu_mactl_ma_kill_op] => :spu_mactl_ma_kill_op
  port [:spu_mactl, :spu_mactl_stxa_force_abort] => :spu_mactl_stxa_force_abort
  port [:spu_mactl, :spu_mactl_mactl_len] => :spu_mactl_spu_mactl_mactl_len
  port [:spu_mactl, :spu_mactl_uncerr_rst] => :spu_mactl_uncerr_rst
  port [:spu_mactl, :spu_mactl_iss_pulse_pre] => :spu_mactl_iss_pulse_pre
  port [:spu_mactl, :spu_mactl_pcx_wen] => :spu_wen_pcx_wen
  port [:spu_mactl, :spu_mactl_pcx_7170_sel] => :spu_wen_pcx_7170_sel
  port [:spu_mactl, :spu_mactl_perr_set] => :spu_mactl_perr_set
  port :spu_mast_streq => [:spu_mactl, :spu_mast_streq]
  port :lsu_spu_stb_empty => [:spu_mactl, :lsu_spu_stb_empty]
  port :spu_maaddr_wrindx_0 => [:spu_mactl, :spu_maaddr_maaddr_0]
  port :spu_madp_mpa_addr => [:spu_mactl, :spu_maaddr_mpa_3]
  port :spu_mald_memwen => [:spu_mactl, :spu_mald_memwen]
  port :spu_mamul_memwen => [:spu_mactl, :spu_mamul_memwen]
  port :spu_mamul_memren => [:spu_mactl, :spu_mamul_memren]
  port :spu_maaeqb_memwen => [:spu_mactl, :spu_maaeqb_memwen]
  port :spu_maaeqb_memren => [:spu_mactl, :spu_maaeqb_memren]
  port :spu_mared_memren => [:spu_mactl, :spu_mared_memren]
  port :spu_mared_memwen => [:spu_mactl, :spu_mared_memwen]
  port :spu_mast_memren => [:spu_mactl, :spu_mast_memren]
  port :lsu_spu_early_flush_g => [:spu_mactl, :lsu_spu_early_flush_g]
  port :tlu_spu_flush_w => [:spu_mactl, :tlu_spu_flush_w]
  port :ifu_spu_flush_w => [:spu_mactl, :ifu_spu_flush_w]
  port :ifu_spu_inst_vld_w => [:spu_mactl, :ifu_spu_inst_vld_w]
  port :lsu_spu_asi_state_e => [:spu_mactl, :lsu_spu_asi_state_e]
  port :ifu_lsu_ld_inst_e => [:spu_mactl, :ifu_lsu_ld_inst_e]
  port :ifu_lsu_st_inst_e => [:spu_mactl, :ifu_lsu_st_inst_e]
  port :ifu_lsu_alt_space_e => [:spu_mactl, :ifu_lsu_alt_space_e]
  port :ifu_tlu_thrid_e => [:spu_mactl, :ifu_tlu_thrid_e]
  port :exu_lsu_ldst_va_e => [:spu_mactl, :exu_lsu_ldst_va_e]
  port :spu_mald_done_set => [:spu_mactl, :spu_mald_done_set]
  port :spu_mast_done_set => [:spu_mactl, :spu_mast_done_set]
  port :spu_mared_done_set => [:spu_mactl, :spu_mared_done_set]
  port :spu_maexp_done_set => [:spu_mactl, :spu_maexp_done_set]
  port :spu_maexp_memren => [:spu_mactl, :spu_maexp_memren]
  port :spu_maaddr_nooddwr_on_leneq1 => [:spu_mactl, :spu_maaddr_nooddwr_on_leneq1]
  port :spu_mared_not_idle => [:spu_mactl, :spu_mared_not_idle]
  port :spu_mamul_oprnd2_bypass => [:spu_mactl, :spu_mamul_oprnd2_bypass]
  port :spu_madp_perr => [:spu_mactl, :spu_madp_perr]
  port :lsu_tlu_st_rs3_data_g => [:spu_mactl, :ma_ctl_reg_data]
  port :ifu_spu_trap_ack => [:spu_mactl, :ifu_spu_trap_ack]
  port :spu_lsurpt1_rsrv_data_e => [:spu_mactl, :spu_mactl_rsrv_data_e]
  port :spu_maaddr_len_cntr => [:spu_mactl, :spu_maaddr_len_cntr]
  port :spu_wen_ma_unc_err => [:spu_mactl, :spu_wen_ma_unc_err]
  port :spu_wen_ma_cor_err => [:spu_mactl, :spu_wen_ma_cor_err]
  port :ifu_spu_nceen => [:spu_mactl, :ifu_spu_nceen]
  port :lsu_spu_ldst_ack => [:spu_mactl, :lsu_spu_ldst_ack]
  port :mux_drive_disable => [:spu_mactl, :mux_drive_disable]
  port :se => [:spu_mactl, :se]
  port :grst_l => [:spu_mactl, :grst_l]
  port :arst_l => [:spu_mactl, :arst_l]
  port :rclk => [:spu_mactl, :rclk]

  instance :spu_maaddr, SpuMaaddr
  port [:spu_maaddr, :spu_maaddr_len_neqz] => :spu_maaddr_len_neqz
  port [:spu_maaddr, :spu_maaddr_mpa1maddr0] => :spu_maaddr_mpa1maddr0
  port [:spu_maaddr, :spu_maaddr_memindx] => :spu_maaddr_spu_maaddr_memindx
  port [:spu_maaddr, :spu_maaddr_mamem_eveodd_sel_l] => :spu_maaddr_spu_maaddr_mamem_eveodd_sel_l
  port [:spu_maaddr, :spu_maaddr_iequtwolenplus2] => :spu_maaddr_iequtwolenplus2
  port [:spu_maaddr, :spu_maaddr_iequtwolenplus1] => :spu_maaddr_iequtwolenplus1
  port [:spu_maaddr, :spu_maaddr_jequiminus1] => :spu_maaddr_jequiminus1
  port [:spu_maaddr, :spu_maaddr_jequlen] => :spu_maaddr_jequlen
  port [:spu_maaddr, :spu_maaddr_halfpnt_set] => :spu_maaddr_halfpnt_set
  port [:spu_maaddr, :spu_maaddr_len_eqmax] => :spu_maaddr_len_eqmax
  port [:spu_maaddr, :spu_maaddr_esmax] => :spu_maaddr_esmax
  port [:spu_maaddr, :spu_maaddr_esmod64] => :spu_maaddr_esmod64
  port [:spu_maaddr, :spu_maaddr_nooddwr_on_leneq1] => :spu_maaddr_nooddwr_on_leneq1
  port [:spu_maaddr, :spu_maaddr_mpa_addrinc] => :spu_maaddr_mpa_addrinc
  port [:spu_maaddr, :spu_maaddr_mpa_wen] => :spu_maaddr_mpa_wen
  port [:spu_maaddr, :spu_maaddr_mpa_incr_val] => :spu_maaddr_spu_maaddr_mpa_incr_val
  port [:spu_maaddr, :spu_maaddr_len_cntr] => :spu_maaddr_spu_maaddr_len_cntr
  port [:spu_maaddr, :spu_maaddr_wrindx_0] => :spu_maaddr_wrindx_0
  port [:spu_maaddr, :spu_maaddr_jptr_eqz_mared] => :spu_maaddr_jptr_eqz_mared
  port :spu_mald_force_mpa_add16 => [:spu_maaddr, :spu_mald_force_mpa_add16]
  port :spu_mactl_iss_pulse_pre => [:spu_maaddr, :spu_mactl_iss_pulse_pre]
  port :spu_mactl_iss_pulse => [:spu_maaddr, :spu_mactl_iss_pulse]
  port :spu_mactl_ldop => [:spu_maaddr, :spu_mactl_ldop]
  port :spu_madp_maaddr_reg => [:spu_maaddr, :spu_madp_maaddr_reg_in]
  port :spu_mactl_mactl_len => [:spu_maaddr, :spu_madp_mactl_reg]
  port :spu_mald_maaddr_addrinc => [:spu_maaddr, :spu_mald_maaddr_addrinc]
  port :spu_mald_mpa_addrinc => [:spu_maaddr, :spu_mald_mpa_addrinc]
  port :spu_mast_maaddr_addrinc => [:spu_maaddr, :spu_mast_maaddr_addrinc]
  port :spu_mast_mpa_addrinc => [:spu_maaddr, :spu_mast_mpa_addrinc]
  port :spu_mamul_memwen => [:spu_maaddr, :spu_mamul_memwen]
  port :spu_mamul_rst_iptr => [:spu_maaddr, :spu_mamul_rst_iptr]
  port :spu_mamul_rst_jptr => [:spu_maaddr, :spu_mamul_rst_jptr]
  port :spu_mamul_incr_iptr => [:spu_maaddr, :spu_mamul_incr_iptr]
  port :spu_mamul_incr_jptr => [:spu_maaddr, :spu_mamul_incr_jptr]
  port :spu_mamul_a_rd_oprnd_sel => [:spu_maaddr, :spu_mamul_a_rd_oprnd_sel]
  port :spu_mamul_ax_rd_oprnd_sel => [:spu_maaddr, :spu_mamul_ax_rd_oprnd_sel]
  port :spu_mamul_b_rd_oprnd_sel => [:spu_maaddr, :spu_mamul_b_rd_oprnd_sel]
  port :spu_mamul_ba_rd_oprnd_sel => [:spu_maaddr, :spu_mamul_ba_rd_oprnd_sel]
  port :spu_mamul_m_rd_oprnd_sel => [:spu_maaddr, :spu_mamul_m_rd_oprnd_sel]
  port :spu_mamul_n_rd_oprnd_sel => [:spu_maaddr, :spu_mamul_n_rd_oprnd_sel]
  port :spu_mamul_m_wr_oprnd_sel => [:spu_maaddr, :spu_mamul_m_wr_oprnd_sel]
  port :spu_mared_me_rd_oprnd_sel => [:spu_maaddr, :spu_mared_me_rd_oprnd_sel]
  port :spu_mared_xe_wr_oprnd_sel => [:spu_maaddr, :spu_mared_xe_wr_oprnd_sel]
  port :spu_mamul_me_rd_oprnd_sel => [:spu_maaddr, :spu_mamul_me_rd_oprnd_sel]
  port :spu_mamul_me_wr_oprnd_sel => [:spu_maaddr, :spu_mamul_me_wr_oprnd_sel]
  port :spu_mamul_i_ptr_sel => [:spu_maaddr, :spu_mamul_i_ptr_sel]
  port :spu_mamul_iminus1_ptr_sel => [:spu_maaddr, :spu_mamul_iminus1_ptr_sel]
  port :spu_mamul_j_ptr_sel => [:spu_maaddr, :spu_mamul_j_ptr_sel]
  port :spu_mamul_iminusj_ptr_sel => [:spu_maaddr, :spu_mamul_iminusj_ptr_sel]
  port :spu_mamul_iminuslenminus1_sel => [:spu_maaddr, :spu_mamul_iminuslenminus1_sel]
  port :spu_mamul_jjptr_wen => [:spu_maaddr, :spu_mamul_jjptr_wen]
  port :spu_mared_m_rd_oprnd_sel => [:spu_maaddr, :spu_mared_m_rd_oprnd_sel]
  port :spu_mared_nm_rd_oprnd_sel => [:spu_maaddr, :spu_mared_nm_rd_oprnd_sel]
  port :spu_mared_x_wr_oprnd_sel => [:spu_maaddr, :spu_mared_x_wr_oprnd_sel]
  port :spu_mared_a_rd_oprnd_sel => [:spu_maaddr, :spu_mared_a_rd_oprnd_sel]
  port :spu_mared_nr_rd_oprnd_sel => [:spu_maaddr, :spu_mared_nr_rd_oprnd_sel]
  port :spu_mared_r_wr_oprnd_sel => [:spu_maaddr, :spu_mared_r_wr_oprnd_sel]
  port :spu_mared_memwen => [:spu_maaddr, :spu_mared_memwen]
  port :spu_mared_j_ptr_sel => [:spu_maaddr, :spu_mared_j_ptr_sel]
  port :spu_mared_update_jptr => [:spu_maaddr, :spu_mared_update_jptr]
  port :spu_mared_rst_jptr => [:spu_maaddr, :spu_mared_rst_jptr]
  port :spu_mared_maxlen_wen => [:spu_maaddr, :spu_mared_maxlen_wen]
  port :spu_mared_cin_set_4sub => [:spu_maaddr, :spu_mared_cin_set_4sub]
  port :spu_mast_memren => [:spu_maaddr, :spu_mast_memren]
  port :spu_mared_start_wen => [:spu_maaddr, :spu_mared_start_wen]
  port :spu_mared_start_sel => [:spu_maaddr, :spu_mared_start_sel]
  port :spu_maexp_incr_es_ptr => [:spu_maaddr, :spu_maexp_incr_es_ptr]
  port :spu_maexp_e_rd_oprnd_sel => [:spu_maaddr, :spu_maexp_e_rd_oprnd_sel]
  port :spu_maexp_es_max_init => [:spu_maaddr, :spu_maexp_es_max_init]
  port :spu_maexp_es_e_ptr_rst => [:spu_maaddr, :spu_maexp_es_e_ptr_rst]
  port :spu_madp_mpa_addr => [:spu_maaddr, :spu_madp_mpa_addr_3]
  port [:spu_maaddr, :spu_maaddr_jequiminus1rshft] => :spu_maaddr_jequiminus1rshft
  port [:spu_maaddr, :spu_maaddr_iequtwolen] => :spu_maaddr_iequtwolen
  port [:spu_maaddr, :spu_maaddr_ieven] => :spu_maaddr_ieven
  port [:spu_maaddr, :spu_maaddr_ieq0] => :spu_maaddr_ieq0
  port [:spu_maaddr, :spu_maaddr_aequb] => :spu_maaddr_aequb
  port :spu_maaeqb_memwen => [:spu_maaddr, :spu_maaeqb_memwen]
  port :spu_maaeqb_irshft_sel => [:spu_maaddr, :spu_maaeqb_irshft_sel]
  port :spu_mared_update_redwr_jptr => [:spu_maaddr, :spu_mared_update_redwr_jptr]
  port :spu_mared_jjptr_wen => [:spu_maaddr, :spu_mared_jjptr_wen]
  port :spu_mamul_jjptr_sel => [:spu_maaddr, :spu_mamul_jjptr_sel]
  port :mem_bypass => [:spu_maaddr, :mem_bypass]
  port :sehold => [:spu_maaddr, :sehold]
  port :spu_mamul_rst => [:spu_maaddr, :spu_mamul_rst]
  port :se => [:spu_maaddr, :se]
  port :spu_mactl_ctl_reset => [:spu_maaddr, :reset]
  port :rclk => [:spu_maaddr, :rclk]

  instance :spu_mamul, SpuMamul
  port [:spu_mamul, :spu_mamul_memren] => :spu_mamul_memren
  port [:spu_mamul, :spu_mamul_memwen] => :spu_mamul_memwen
  port [:spu_mamul, :spu_mamul_rst_iptr] => :spu_mamul_rst_iptr
  port [:spu_mamul, :spu_mamul_rst_jptr] => :spu_mamul_rst_jptr
  port [:spu_mamul, :spu_mamul_incr_iptr] => :spu_mamul_incr_iptr
  port [:spu_mamul, :spu_mamul_incr_jptr] => :spu_mamul_incr_jptr
  port [:spu_mamul, :spu_mamul_a_rd_oprnd_sel] => :spu_mamul_a_rd_oprnd_sel
  port [:spu_mamul, :spu_mamul_ax_rd_oprnd_sel] => :spu_mamul_ax_rd_oprnd_sel
  port [:spu_mamul, :spu_mamul_b_rd_oprnd_sel] => :spu_mamul_b_rd_oprnd_sel
  port [:spu_mamul, :spu_mamul_ba_rd_oprnd_sel] => :spu_mamul_ba_rd_oprnd_sel
  port [:spu_mamul, :spu_mamul_m_rd_oprnd_sel] => :spu_mamul_m_rd_oprnd_sel
  port [:spu_mamul, :spu_mamul_me_rd_oprnd_sel] => :spu_mamul_me_rd_oprnd_sel
  port [:spu_mamul, :spu_mamul_n_rd_oprnd_sel] => :spu_mamul_n_rd_oprnd_sel
  port [:spu_mamul, :spu_mamul_m_wr_oprnd_sel] => :spu_mamul_m_wr_oprnd_sel
  port [:spu_mamul, :spu_mamul_me_wr_oprnd_sel] => :spu_mamul_me_wr_oprnd_sel
  port [:spu_mamul, :spu_mamul_i_ptr_sel] => :spu_mamul_i_ptr_sel
  port [:spu_mamul, :spu_mamul_iminus1_ptr_sel] => :spu_mamul_iminus1_ptr_sel
  port [:spu_mamul, :spu_mamul_j_ptr_sel] => :spu_mamul_j_ptr_sel
  port [:spu_mamul, :spu_mamul_iminusj_ptr_sel] => :spu_mamul_iminusj_ptr_sel
  port [:spu_mamul, :spu_mamul_iminuslenminus1_sel] => :spu_mamul_iminuslenminus1_sel
  port [:spu_mamul, :spu_mamul_jjptr_wen] => :spu_mamul_jjptr_wen
  port [:spu_mamul, :spu_mamul_oprnd2_wen] => :spu_mamul_oprnd2_wen
  port [:spu_mamul, :spu_mamul_oprnd2_bypass] => :spu_mamul_oprnd2_bypass
  port [:spu_mamul, :spu_mamul_oprnd1_mxsel_l] => :spu_mamul_spu_mamul_oprnd1_mxsel_l
  port [:spu_mamul, :spu_mamul_oprnd1_wen] => :spu_mamul_oprnd1_wen
  port [:spu_mamul, :spu_mul_req_vld] => :spu_mul_req_vld
  port [:spu_mamul, :spu_mul_areg_shf] => :spu_mul_areg_shf
  port [:spu_mamul, :spu_mul_acc] => :spu_mul_acc
  port [:spu_mamul, :spu_mul_areg_rst] => :spu_mul_areg_rst
  port [:spu_mamul, :spu_mamul_mul_done] => :spu_mamul_mul_done
  port [:spu_mamul, :spu_mamul_jjptr_sel] => :spu_mamul_jjptr_sel
  port [:spu_mamul, :spu_mamul_rst] => :spu_mamul_rst
  port :spu_maaeqb_jjptr_sel => [:spu_mamul, :spu_maaeqb_jjptr_sel]
  port :spu_mactl_mulop => [:spu_mamul, :spu_mactl_mulop]
  port :spu_maaddr_iequtwolenplus2 => [:spu_mamul, :spu_maaddr_iequtwolenplus2]
  port :spu_maaddr_iequtwolenplus1 => [:spu_mamul, :spu_maaddr_iequtwolenplus1]
  port :spu_maaddr_jequiminus1 => [:spu_mamul, :spu_maaddr_jequiminus1]
  port :spu_maaddr_jequlen => [:spu_mamul, :spu_maaddr_jequlen]
  port :spu_maaddr_halfpnt_set => [:spu_mamul, :spu_maaddr_halfpnt_set]
  port :spu_mactl_iss_pulse_dly => [:spu_mamul, :spu_mactl_iss_pulse_dly]
  port :spu_mared_oprnd2_wen => [:spu_mamul, :spu_mared_oprnd2_wen]
  port :mul_spu_ack => [:spu_mamul, :mul_spu_ack]
  port :mul_spu_shf_ack => [:spu_mamul, :mul_spu_shf_ack]
  port :spu_maexp_start_mulred_anoteqb => [:spu_mamul, :spu_maexp_start_mulred_anoteqb]
  port :spu_mactl_expop => [:spu_mamul, :spu_mactl_expop]
  port :spu_maaddr_aequb => [:spu_mamul, :spu_maaddr_aequb]
  port :spu_maaeqb_rst_iptr => [:spu_mamul, :spu_maaeqb_rst_iptr]
  port :spu_maaeqb_rst_jptr => [:spu_mamul, :spu_maaeqb_rst_jptr]
  port :spu_maaeqb_incr_iptr => [:spu_mamul, :spu_maaeqb_incr_iptr]
  port :spu_maaeqb_incr_jptr => [:spu_mamul, :spu_maaeqb_incr_jptr]
  port :spu_maaeqb_a_rd_oprnd_sel => [:spu_mamul, :spu_maaeqb_a_rd_oprnd_sel]
  port :spu_maaeqb_ax_rd_oprnd_sel => [:spu_mamul, :spu_maaeqb_ax_rd_oprnd_sel]
  port :spu_maaeqb_m_rd_oprnd_sel => [:spu_mamul, :spu_maaeqb_m_rd_oprnd_sel]
  port :spu_maaeqb_me_rd_oprnd_sel => [:spu_mamul, :spu_maaeqb_me_rd_oprnd_sel]
  port :spu_maaeqb_n_rd_oprnd_sel => [:spu_mamul, :spu_maaeqb_n_rd_oprnd_sel]
  port :spu_maaeqb_m_wr_oprnd_sel => [:spu_mamul, :spu_maaeqb_m_wr_oprnd_sel]
  port :spu_maaeqb_me_wr_oprnd_sel => [:spu_mamul, :spu_maaeqb_me_wr_oprnd_sel]
  port :spu_maaeqb_iminus1_ptr_sel => [:spu_mamul, :spu_maaeqb_iminus1_ptr_sel]
  port :spu_maaeqb_j_ptr_sel => [:spu_mamul, :spu_maaeqb_j_ptr_sel]
  port :spu_maaeqb_iminusj_ptr_sel => [:spu_mamul, :spu_maaeqb_iminusj_ptr_sel]
  port :spu_maaeqb_iminuslenminus1_sel => [:spu_mamul, :spu_maaeqb_iminuslenminus1_sel]
  port :spu_maaeqb_jjptr_wen => [:spu_mamul, :spu_maaeqb_jjptr_wen]
  port :spu_maaeqb_oprnd2_wen => [:spu_mamul, :spu_maaeqb_oprnd2_wen]
  port :spu_maaeqb_oprnd2_bypass => [:spu_mamul, :spu_maaeqb_oprnd2_bypass]
  port :spu_maaeqb_mul_req_vld => [:spu_mamul, :spu_maaeqb_mul_req_vld]
  port :spu_maaeqb_mul_areg_shf => [:spu_mamul, :spu_maaeqb_mul_areg_shf]
  port :spu_maaeqb_mul_acc => [:spu_mamul, :spu_maaeqb_mul_acc]
  port :spu_maaeqb_mul_areg_rst => [:spu_mamul, :spu_maaeqb_mul_areg_rst]
  port :spu_maaeqb_mul_done => [:spu_mamul, :spu_maaeqb_mul_done]
  port :spu_maaeqb_oprnd1_mxsel => [:spu_mamul, :spu_maaeqb_oprnd1_mxsel]
  port :spu_maaeqb_oprnd1_wen => [:spu_mamul, :spu_maaeqb_oprnd1_wen]
  port :spu_mactl_ma_kill_op => [:spu_mamul, :spu_mactl_kill_op]
  port :spu_mactl_stxa_force_abort => [:spu_mamul, :spu_mactl_stxa_force_abort]
  port :se => [:spu_mamul, :se]
  port :spu_mactl_ctl_reset => [:spu_mamul, :reset]
  port :rclk => [:spu_mamul, :rclk]

  instance :spu_mared, SpuMared
  port [:spu_mared, :spu_mared_data_sel_l] => :spu_mared_spu_mared_data_sel_l
  port [:spu_mared, :spu_mared_j_ptr_sel] => :spu_mared_j_ptr_sel
  port [:spu_mared, :spu_mared_nm_rd_oprnd_sel] => :spu_mared_nm_rd_oprnd_sel
  port [:spu_mared, :spu_mared_m_rd_oprnd_sel] => :spu_mared_m_rd_oprnd_sel
  port [:spu_mared, :spu_mared_me_rd_oprnd_sel] => :spu_mared_me_rd_oprnd_sel
  port [:spu_mared, :spu_mared_x_wr_oprnd_sel] => :spu_mared_x_wr_oprnd_sel
  port [:spu_mared, :spu_mared_xe_wr_oprnd_sel] => :spu_mared_xe_wr_oprnd_sel
  port [:spu_mared, :spu_mared_nr_rd_oprnd_sel] => :spu_mared_nr_rd_oprnd_sel
  port [:spu_mared, :spu_mared_a_rd_oprnd_sel] => :spu_mared_a_rd_oprnd_sel
  port [:spu_mared, :spu_mared_r_wr_oprnd_sel] => :spu_mared_r_wr_oprnd_sel
  port [:spu_mared, :spu_mared_update_jptr] => :spu_mared_update_jptr
  port [:spu_mared, :spu_mared_rst_jptr] => :spu_mared_rst_jptr
  port [:spu_mared, :spu_mared_maxlen_wen] => :spu_mared_maxlen_wen
  port [:spu_mared, :spu_mared_rdn_wen] => :spu_mared_rdn_wen
  port [:spu_mared, :spu_mared_oprnd2_wen] => :spu_mared_oprnd2_wen
  port [:spu_mared, :spu_mared_memren] => :spu_mared_memren
  port [:spu_mared, :spu_mared_memwen] => :spu_mared_memwen
  port [:spu_mared, :spu_mared_cin_set_4sub] => :spu_mared_cin_set_4sub
  port [:spu_mared, :spu_mared_cin_oprnd_sub_mod] => :spu_mared_cin_oprnd_sub_mod
  port [:spu_mared, :spu_mared_done_set] => :spu_mared_done_set
  port [:spu_mared, :spu_mared_start_wen] => :spu_mared_start_wen
  port [:spu_mared, :spu_mared_start_sel] => :spu_mared_start_sel
  port [:spu_mared, :spu_mared_red_done] => :spu_mared_red_done
  port [:spu_mared, :spu_mared_update_redwr_jptr] => :spu_mared_update_redwr_jptr
  port [:spu_mared, :spu_mared_jjptr_wen] => :spu_mared_jjptr_wen
  port [:spu_mared, :spu_mared_not_idle] => :spu_mared_not_idle
  port :mul_data_out => [:spu_mared, :mul_data_out_0]
  port :spu_madp_m_eq_n => [:spu_mared, :spu_madp_m_eq_n]
  port :spu_madp_m_lt_n => [:spu_mared, :spu_madp_m_lt_n]
  port :spu_mactl_expop => [:spu_mared, :spu_mactl_expop]
  port :spu_mactl_mulop => [:spu_mared, :spu_mactl_mulop]
  port :spu_mactl_redop => [:spu_mared, :spu_mactl_redop]
  port :spu_mamul_mul_done => [:spu_mared, :spu_mamul_mul_done]
  port :spu_mactl_iss_pulse_dly => [:spu_mared, :spu_mactl_iss_pulse_dly]
  port :spu_maaddr_jptr_eqz_mared => [:spu_mared, :spu_maaddr_jptr_eqz]
  port :spu_maaddr_len_eqmax => [:spu_mared, :spu_maaddr_len_eqmax]
  port :spu_mast_stbuf_wen => [:spu_mared, :spu_mast_stbuf_wen]
  port :spu_madp_cout_oprnd_sub_mod => [:spu_mared, :spu_madp_cout_oprnd_sub_mod]
  port :spu_mactl_ma_kill_op => [:spu_mared, :spu_mactl_kill_op]
  port :spu_mactl_stxa_force_abort => [:spu_mared, :spu_mactl_stxa_force_abort]
  port :se => [:spu_mared, :se]
  port :spu_mactl_ctl_reset => [:spu_mared, :reset]
  port :rclk => [:spu_mared, :rclk]

  instance :spu_maexp, SpuMaexp
  port [:spu_maexp, :spu_maexp_e_rd_oprnd_sel] => :spu_maexp_e_rd_oprnd_sel
  port [:spu_maexp, :spu_maexp_shift_e] => :spu_maexp_shift_e
  port [:spu_maexp, :spu_maexp_e_data_wen] => :spu_maexp_e_data_wen
  port [:spu_maexp, :spu_maexp_incr_es_ptr] => :spu_maexp_incr_es_ptr
  port [:spu_maexp, :spu_maexp_es_max_init] => :spu_maexp_es_max_init
  port [:spu_maexp, :spu_maexp_es_e_ptr_rst] => :spu_maexp_es_e_ptr_rst
  port [:spu_maexp, :spu_maexp_done_set] => :spu_maexp_done_set
  port [:spu_maexp, :spu_maexp_memren] => :spu_maexp_memren
  port [:spu_maexp, :spu_maexp_start_mulred_aequb] => :spu_maexp_start_mulred_aequb
  port [:spu_maexp, :spu_maexp_start_mulred_anoteqb] => :spu_maexp_start_mulred_anoteqb
  port :spu_mactl_stxa_force_abort => [:spu_maexp, :spu_mactl_stxa_force_abort]
  port :spu_maaddr_esmax => [:spu_maexp, :spu_maaddr_esmax]
  port :spu_maaddr_esmod64 => [:spu_maexp, :spu_maaddr_esmod64]
  port :spu_madp_e_eq_one => [:spu_maexp, :spu_madp_e_eq_one]
  port :spu_mared_red_done => [:spu_maexp, :spu_mared_red_done]
  port :spu_mactl_iss_pulse_dly => [:spu_maexp, :spu_mactl_iss_pulse_dly]
  port :spu_mactl_expop => [:spu_maexp, :spu_mactl_expop]
  port :spu_mactl_ma_kill_op => [:spu_maexp, :spu_mactl_kill_op]
  port :se => [:spu_maexp, :se]
  port :spu_mactl_ctl_reset => [:spu_maexp, :reset]
  port :rclk => [:spu_maexp, :rclk]

  instance :spu_maaeqb, SpuMaaeqb
  port [:spu_maaeqb, :spu_maaeqb_memren] => :spu_maaeqb_memren
  port [:spu_maaeqb, :spu_maaeqb_memwen] => :spu_maaeqb_memwen
  port [:spu_maaeqb, :spu_maaeqb_rst_iptr] => :spu_maaeqb_rst_iptr
  port [:spu_maaeqb, :spu_maaeqb_rst_jptr] => :spu_maaeqb_rst_jptr
  port [:spu_maaeqb, :spu_maaeqb_incr_iptr] => :spu_maaeqb_incr_iptr
  port [:spu_maaeqb, :spu_maaeqb_incr_jptr] => :spu_maaeqb_incr_jptr
  port [:spu_maaeqb, :spu_maaeqb_a_rd_oprnd_sel] => :spu_maaeqb_a_rd_oprnd_sel
  port [:spu_maaeqb, :spu_maaeqb_ax_rd_oprnd_sel] => :spu_maaeqb_ax_rd_oprnd_sel
  port [:spu_maaeqb, :spu_maaeqb_m_rd_oprnd_sel] => :spu_maaeqb_m_rd_oprnd_sel
  port [:spu_maaeqb, :spu_maaeqb_me_rd_oprnd_sel] => :spu_maaeqb_me_rd_oprnd_sel
  port [:spu_maaeqb, :spu_maaeqb_n_rd_oprnd_sel] => :spu_maaeqb_n_rd_oprnd_sel
  port [:spu_maaeqb, :spu_maaeqb_m_wr_oprnd_sel] => :spu_maaeqb_m_wr_oprnd_sel
  port [:spu_maaeqb, :spu_maaeqb_me_wr_oprnd_sel] => :spu_maaeqb_me_wr_oprnd_sel
  port [:spu_maaeqb, :spu_maaeqb_iminus1_ptr_sel] => :spu_maaeqb_iminus1_ptr_sel
  port [:spu_maaeqb, :spu_maaeqb_j_ptr_sel] => :spu_maaeqb_j_ptr_sel
  port [:spu_maaeqb, :spu_maaeqb_iminusj_ptr_sel] => :spu_maaeqb_iminusj_ptr_sel
  port [:spu_maaeqb, :spu_maaeqb_iminuslenminus1_sel] => :spu_maaeqb_iminuslenminus1_sel
  port [:spu_maaeqb, :spu_maaeqb_irshft_sel] => :spu_maaeqb_irshft_sel
  port [:spu_maaeqb, :spu_maaeqb_jjptr_wen] => :spu_maaeqb_jjptr_wen
  port [:spu_maaeqb, :spu_maaeqb_oprnd2_wen] => :spu_maaeqb_oprnd2_wen
  port [:spu_maaeqb, :spu_maaeqb_oprnd2_bypass] => :spu_maaeqb_oprnd2_bypass
  port [:spu_maaeqb, :spu_maaeqb_a_leftshft] => :spu_mul_mulres_lshft
  port [:spu_maaeqb, :spu_maaeqb_oprnd1_mxsel] => :spu_maaeqb_spu_maaeqb_oprnd1_mxsel
  port [:spu_maaeqb, :spu_maaeqb_oprnd1_wen] => :spu_maaeqb_oprnd1_wen
  port [:spu_maaeqb, :spu_maaeqb_mul_req_vld] => :spu_maaeqb_mul_req_vld
  port [:spu_maaeqb, :spu_maaeqb_mul_areg_shf] => :spu_maaeqb_mul_areg_shf
  port [:spu_maaeqb, :spu_maaeqb_mul_acc] => :spu_maaeqb_mul_acc
  port [:spu_maaeqb, :spu_maaeqb_mul_areg_rst] => :spu_maaeqb_mul_areg_rst
  port [:spu_maaeqb, :spu_maaeqb_mul_done] => :spu_maaeqb_mul_done
  port [:spu_maaeqb, :spu_maaeqb_jjptr_sel] => :spu_maaeqb_jjptr_sel
  port :spu_mactl_mulop => [:spu_maaeqb, :spu_mactl_mulop]
  port :spu_maaddr_iequtwolenplus2 => [:spu_maaeqb, :spu_maaddr_iequtwolenplus2]
  port :spu_maaddr_iequtwolenplus1 => [:spu_maaeqb, :spu_maaddr_iequtwolenplus1]
  port :spu_maaddr_jequiminus1 => [:spu_maaeqb, :spu_maaddr_jequiminus1]
  port :spu_maaddr_jequlen => [:spu_maaeqb, :spu_maaddr_jequlen]
  port :spu_maaddr_halfpnt_set => [:spu_maaeqb, :spu_maaddr_halfpnt_set]
  port :spu_mactl_iss_pulse_dly => [:spu_maaeqb, :spu_mactl_iss_pulse_dly]
  port :mul_spu_ack => [:spu_maaeqb, :mul_spu_ack]
  port :mul_spu_shf_ack => [:spu_maaeqb, :mul_spu_shf_ack]
  port :spu_maexp_start_mulred_aequb => [:spu_maaeqb, :spu_maexp_start_mulred_aequb]
  port :spu_mactl_expop => [:spu_maaeqb, :spu_mactl_expop]
  port :spu_maaddr_jequiminus1rshft => [:spu_maaeqb, :spu_maaddr_jequiminus1rshft]
  port :spu_maaddr_iequtwolen => [:spu_maaeqb, :spu_maaddr_iequtwolen]
  port :spu_maaddr_ieven => [:spu_maaeqb, :spu_maaddr_ieven]
  port :spu_maaddr_ieq0 => [:spu_maaeqb, :spu_maaddr_ieq0]
  port :spu_maaddr_aequb => [:spu_maaeqb, :spu_maaddr_aequb]
  port :spu_mactl_ma_kill_op => [:spu_maaeqb, :spu_mactl_kill_op]
  port :spu_mactl_stxa_force_abort => [:spu_maaeqb, :spu_mactl_stxa_force_abort]
  port :se => [:spu_maaeqb, :se]
  port :spu_mactl_ctl_reset => [:spu_maaeqb, :reset]
  port :rclk => [:spu_maaeqb, :rclk]

  behavior do
    spu_wen_pckt_req <= spu_wen_spu_wen_pckt_req
    spu_wen_lsu_spu_vload_rtntyp <= cpx_spu_data_cx[5..2]
    spu_wen_lsu_spu_vload_vld <= cpx_spu_data_cx[6]
    spu_wen_lsu_spu_st_ack_tid <= spu_wen_pckt_req[9..8]
    spu_wen_lsu_spu_st_asop <= spu_wen_pckt_req[4]
    spu_wen_lsu_spu_ld_ack_tid <= spu_wen_pckt_req[9..8]
    spu_wen_lsu_spu_ld_asop <= spu_wen_pckt_req[2]
    spu_wen_l2_err <= cpx_spu_data_cx[1..0]
    spu_mactl_memmxsel_l <= spu_mactl_spu_mactl_memmxsel_l
    spu_mactl_ldxa_data_w_sel_l <= spu_mactl_spu_mactl_ldxa_data_w_sel_l
    spu_lsu_ldxa_tid_w2 <= spu_mactl_spu_lsu_ldxa_tid_w2
    spu_lsu_stxa_ack_tid <= spu_mactl_spu_lsu_stxa_ack_tid
    spu_mactl_mactl_reg <= spu_mactl_spu_mactl_ldxa_mactl_reg
    spu_ifu_ttype_tid_w <= spu_mactl_spu_ifu_ttype_tid_w
    spu_mactl_mactl_len <= spu_mactl_spu_mactl_mactl_len
    spu_maaddr_memindx <= spu_maaddr_spu_maaddr_memindx
    spu_maaddr_mamem_eveodd_sel_l <= spu_maaddr_spu_maaddr_mamem_eveodd_sel_l
    spu_maaddr_mpa_incr_val <= spu_maaddr_spu_maaddr_mpa_incr_val
    spu_maaddr_len_cntr <= spu_maaddr_spu_maaddr_len_cntr
    spu_mamul_oprnd1_mxsel_l <= spu_mamul_spu_mamul_oprnd1_mxsel_l
    spu_mared_data_sel_l <= spu_mared_spu_mared_data_sel_l
    spu_maaeqb_oprnd1_mxsel <= spu_maaeqb_spu_maaeqb_oprnd1_mxsel
    so <= lit(0, width: 1)
  end
end
