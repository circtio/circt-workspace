# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_lmc_ctl.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/lsu/rtl/lsu_lmc_ctl.v:35 (fixed configuration)
class LsuLmcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_lmc_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :dcc_tid_m, width: 3
  input :dcc_ld_inst_vld_m
  input :dcc_pref_inst_m
  input :dcc_ld_miss_b
  input :dcc_ld_miss_ldd
  input :dcc_asi_load_b
  input :dcc_asi_iomap_b
  input :dcc_blk_inst_b
  input :dcc_ldbl_b
  input :dcc_ncache_b
  input :dcc_ld_miss_ctl_b43
  input :dcc_atomic_b
  input :dcc_casa_inst_b
  input :dcc_lsu_asi_rd_b
  input :dcc_lsu_asi_sel_w
  input :dcc_ceter_wr_w
  input :dcc_stb_diag_sel_w3
  input :dcc_exception_flush_b
  input :dcc_perror_b
  input :dcc_sync_pipe_w
  input :dcc_cache_diag_wr_b
  input :dcc_asi_rtn_vld, width: 8
  input :dcc_asi_rtn_excp
  input :dcc_asi_rtn_rd
  input :pic_casa_squash_req
  input :pic_early_ld_b_sel_p3
  input :pic_no_load_p3
  input :pic_asi_busy
  input :lmd_pcx_pref
  input :lmd_asi_ld, width: 8
  input :lmd_asi_indet, width: 8
  input :lmd_sec_cmp_b, width: 8
  input :lmd_addrb2
  input :lmd_sz_b1
  input :lmd_sz_b0
  input :lmd_ldbl
  input :lmd_rd_e, width: 2
  input :lmd_dc_err_e, width: 2
  input :lmd_fill_addr_b3_e
  input :lmd_fill_sz_b0_e
  input :tlb_pgnum_b39
  input :tlb_cam_mhit
  input :tlu_flush_lsu_b
  input :tlu_cerer_sbdlc
  input :tlu_cerer_sbdlu
  input :tlu_cerer_dcl2c
  input :tlu_cerer_dcl2u
  input :tlu_cerer_dcl2nd
  input :tlu_cerer_l2c_socc
  input :tlu_cerer_l2u_socu
  input :dec_flush_lm
  input :dec_flush_lb
  input :dec_ld_inst_d
  input :cic_l2fill_vld_e
  input :cic_cpq_ld_rdy
  input :cic_cpq_ld_rdy_
  input :cic_div_stall_d
  input :cic_oddrd_e
  input :cic_xinval_e
  input :cic_xinval, width: 8
  input :cic_set_inval
  input :cic_rtn_cmplt
  input :cic_cpq_stall
  input :cic_ext_interrupt
  input :cid_tid, width: 3
  input :cid_err, width: 2
  input :cid_dcsoc_err_e
  input :cid_l2miss
  input :stb_cam_hit
  input :stb_cam_mhit
  input :stb_ld_part_raw
  input :stb_cecc_err
  input :stb_uecc_err
  input :sbd_st_data_b_62
  input :sbs_all_commited, width: 8
  input :sbc_st_atom_p3, width: 8
  input :sbc_rawp_rst, width: 8
  input :sbc_st_sel_tid_p4, width: 3
  input :sbc_force_inv
  input :sbc_kill_store_p4_
  input :lsu_lsu_pmen
  output :lmc_lmq_enable_b, width: 8
  output :lmc_pcx_sel_p4, width: 8
  output :lmc_pcx_rq_vld
  output :lmc_asi_rq_vld
  output :lmc_ld_rq_p3
  output :lmc_ld_vld_p4
  output :lmc_ld_no_req_p4
  output :lmc_ld_inv_p4
  output :lmc_ld_tid, width: 3
  output :lmc_byp_sel_e, width: 8
  output :lmc_cpq_tid_m, width: 3
  output :lmc_lmq_bypass_en, width: 8
  output :lmc_asi_bypass_m
  output :lmc_bld_addr54, width: 2
  output :lmc_bld_req
  output :lmc_bld_req_
  output :lmc_bld_annul
  output :lmc_bld_miss_e
  output :lmc_bld_last_e
  output :lmc_rd_update, width: 8
  output :lmc_pref_issued, width: 8
  output :lmc_ldd_vld, width: 8
  output :lmc_ld_unfilled, width: 8
  output :lmc_lmd_ncache_b
  output :lmc_ld_sz, width: 5
  output :lmc_ld_inst_w
  output :lmc_full_raw_w
  output :lmc_ld_stall
  output :lmc_l2_err_noup
  output :lmc_l2_uerr
  output :lmc_byp_data_hi
  output :lmc_byp_data_enable
  output :lmc_thrd_byp_sel_e, width: 8
  output :lmc_thrd_byp_sel_m, width: 8
  output :lmc_byp_tid_m, width: 3
  output :lmc_byp_vld_m
  output :lmc_lmq0_byp_sel, width: 5
  output :lmc_lmq1_byp_sel, width: 5
  output :lmc_lmq2_byp_sel, width: 5
  output :lmc_lmq3_byp_sel, width: 5
  output :lmc_lmq4_byp_sel, width: 5
  output :lmc_lmq5_byp_sel, width: 5
  output :lmc_lmq6_byp_sel, width: 5
  output :lmc_lmq7_byp_sel, width: 5
  output :lmc_asi_indet_retire
  output :lsu_ifu_no_miss, width: 8
  output :lsu_dcmh_err_g
  output :lsu_dcvp_err_g
  output :lsu_dctp_err_g
  output :lsu_dcdp_err_g
  output :lsu_dcerr_tid_g, width: 3
  output :lsu_dcl2c_err_g
  output :lsu_dcl2u_err_g
  output :lsu_dcl2nd_err_g
  output :lsu_sbdlc_err_g
  output :lsu_sbdlu_err_g
  output :lsu_stberr_tid_g, width: 3
  input :lbist_run
  input :mbi_run
  output :lmc_mbi_run
  output :lmc_bist_or_diag_e

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :rqpend_clken
  wire :l1clk_pm1
  wire :cpq_mx_thread, width: 8
  wire :ceter_pscce_in, width: 8
  wire :thread_w, width: 8
  wire :st_data_w_62
  wire :ceter_pscce_reg, width: 8
  wire :dff_ceter_scanin
  wire :dff_ceter_scanout
  wire :ceter_pscce_cpq
  wire :ceter_pscce_w3
  wire :thread_w3, width: 8
  wire :dff_cerer_scanin
  wire :dff_cerer_scanout
  wire :cerer_sbdlc
  wire :cerer_sbdlu
  wire :cerer_dcl2c
  wire :cerer_dcl2u
  wire :cerer_dcl2nd
  wire :cerer_socc
  wire :cerer_socu
  wire :thread_b, width: 8
  wire :tid_b, width: 3
  wire :dff_thread_w_scanin
  wire :dff_thread_w_scanout
  wire :dff_flush_b_scanin
  wire :dff_flush_b_scanout
  wire :local_flush_b
  wire :flush_b
  wire :excep_only_flush_b
  wire :dff_flush_w_scanin
  wire :dff_flush_w_scanout
  wire :flush_w
  wire :perror_w
  wire :dff_inst_b_scanin
  wire :dff_inst_b_scanout
  wire :ld_inst_vld_b
  wire :pref_inst_b
  wire :blk_inst_w
  wire :dff_inst_w_scanin
  wire :dff_inst_w_scanout
  wire :pref_inst_w
  wire :excep_only_flush_w
  wire :load_lmq_entry, width: 8
  wire :dff_l2fill_scanin
  wire :dff_l2fill_scanout
  wire :l2fill_vld_m
  wire :ld_fill, width: 8
  wire :ld_unfilled_in, width: 8
  wire :ld_unfilled, width: 8
  wire :dff_unfilled_scanin
  wire :dff_unfilled_scanout
  wire :ld_unfilled_out, width: 8
  wire :ld_pcx_vld_set, width: 8
  wire :ncache_w
  wire :ld_sec_hit_b
  wire :tlb_pgnum_b39_b
  wire :stb_cam_hit_b
  wire :stb_cam_mhit_b
  wire :stb_ld_part_raw_b
  wire :dff_stb_raw_scanin
  wire :dff_stb_raw_scanout
  wire :stb_cam_hit_w
  wire :stb_cam_mhit_w
  wire :stb_ld_part_raw_w
  wire :tlb_pgnum_b39_w
  wire :ldbl_w
  wire :ld_full_raw_w
  wire :ld_part_raw_w
  wire :ld_rawp_disabled_asi_b
  wire :ld_rawp_disabled_in, width: 8
  wire :ld_rawp_disabled, width: 8
  wire :dff_rawp_disable_scanin
  wire :dff_rawp_disable_scanout
  wire :ld_rawp_disabled_asi_w
  wire :ld_rawp_disabled_out, width: 8
  wire :ld_rawp_disabled_set, width: 8
  wire :ldd_vld_in, width: 8
  wire :dff_ldd_vld_scanin
  wire :dff_ldd_vld_scanout
  wire :lmq_vld_enable_b
  wire :lmq_vld_cancel_b
  wire :dff_ld_lmq_en_b_scanin
  wire :dff_ld_lmq_en_b_scanout
  wire :lmq_vld_enable_w_pre
  wire :lmq_vld_cancel_w_pre
  wire :lmq_vld_cancel_w
  wire :lmq_vld_enable_w
  wire :ld_pcx_vld_rst, width: 8
  wire :ld_pcx_commit, width: 8
  wire :kill_pcx_ld_req, width: 8
  wire :bld_hold, width: 8
  wire :perr_inv, width: 8
  wire :ld_pcx_vld_in, width: 8
  wire :ld_pcx_vld, width: 8
  wire :dff_ld_pcx_vld_scanin
  wire :dff_ld_pcx_vld_scanout
  wire :ld_pcx_vld_out, width: 8
  wire :ld_asi_vld_set_b
  wire :ld_asi_vld_set, width: 8
  wire :ld_asi_vld_set_w
  wire :ld_asi_vld_in, width: 8
  wire :ld_asi_vld_rst, width: 8
  wire :ld_asi_vld, width: 8
  wire :dff_ld_asi_vld_scanin
  wire :dff_ld_asi_vld_scanout
  wire :ld_asi_vld_out, width: 8
  wire :early_ld_cancel_w
  wire :ld_pcx_rq_vld, width: 8
  wire :early_ld_b_sel_p4
  wire :block_ldd_req
  wire :ld_asi_rq_vld, width: 8
  wire :asi_indet_block
  wire :ld_rq_vld, width: 8
  wire :load_miss_w, width: 8
  wire :ld_inst_unflushed_w
  wire :ld_inst_vld_w
  wire :lru8_scanin
  wire :lru8_scanout
  wire :ld_rq_sel, width: 8
  wire :ld_pcx_rq_sel, width: 8
  wire :ld_asi_rq_sel, width: 8
  wire :ld_pcx_sel_p3
  wire :ld_asi_sel_p3
  wire :ld_early_rq_sel, width: 8
  wire :ld_all_rq_sel, width: 8
  wire :st_atom_p4_dec, width: 8
  wire :dff_ld_sel_scanin
  wire :dff_ld_sel_scanout
  wire :ld_all_sel_p4, width: 8
  wire :ld_pcx_sel_p4
  wire :ldd_count_p1, width: 4
  wire :ldd_count, width: 4
  wire :ldd_count_m1, width: 4
  wire :inc_ldd_count_pre
  wire :dec_ldd_count
  wire :ldd_count_in, width: 4
  wire :inc_ldd_count
  wire :dff_ldd_out_scanin
  wire :dff_ldd_out_scanout
  wire :cpq_stall
  wire :casa_ld_to_pcx
  wire :st_atom_p3, width: 4
  wire :casa_bypass_d
  wire :dff_st_atom_p4_scanin
  wire :dff_st_atom_p4_scanout
  wire :st_atom_p4, width: 4
  wire :casa_bypass_e
  wire :st_atom_p4_in, width: 4
  wire :dff_st_atom_p5_scanin
  wire :dff_st_atom_p5_scanout
  wire :asi_indet_sel
  wire :asi_indet_retire
  wire :asi_indet_in
  wire :dff_asi_indet_scanin
  wire :dff_asi_indet_scanout
  wire :dff_cpq_tid_scanin
  wire :dff_cpq_tid_scanout
  wire :ld_inst_nopref_b
  wire :dff_ld_raw_w_scanin
  wire :dff_ld_raw_w_scanout
  wire :ld_inst_nopref_w
  wire :tid_w, width: 3
  wire :ld_raw_bypass_w
  wire :dff_ld_raw_w2_scanin
  wire :dff_ld_raw_w2_scanout
  wire :ld_raw_bypass_w2
  wire :tid_w2, width: 3
  wire :dff_ld_raw_w3_scanin
  wire :dff_ld_raw_w3_scanout
  wire :ld_raw_bypass_w3
  wire :tid_w3, width: 3
  wire :sbdlc_err
  wire :sbdlu_err
  wire :lmq_bypass_vld, width: 8
  wire :ldbyp_vld_en, width: 8
  wire :ldbyp_rst, width: 8
  wire :ldbyp_vld, width: 8
  wire :dff_ldbyp_vld_scanin
  wire :dff_ldbyp_vld_scanout
  wire :ld_bypass_ok_d
  wire :dff_ld_inst_e_scanin
  wire :dff_ld_inst_e_scanout
  wire :ld_bypass_ok_e
  wire :byp_cnt_rst
  wire :byp_cnt_in, width: 3
  wire :byp_cnt, width: 3
  wire :dff_byp_cnt_scanin
  wire :dff_byp_cnt_scanout
  wire :ld_bypass_e
  wire :byp_vld_e
  wire :thrd_byp_sel_e, width: 8
  wire :dff_thrd_byp_sel_m_scanin
  wire :dff_thrd_byp_sel_m_scanout
  wire :thrd_byp_sel_m, width: 8
  wire :bld_inst_w, width: 8
  wire :bld_pending, width: 8
  wire :bld_pend_hold, width: 8
  wire :bld_pending_in, width: 8
  wire :bld_reset, width: 8
  wire :dff_bld_pending_scanin
  wire :dff_bld_pending_scanout
  wire :bld_addr54_p3, width: 2
  wire :bld_cnt0, width: 2
  wire :bld_cnt1, width: 2
  wire :bld_cnt2, width: 2
  wire :bld_cnt3, width: 2
  wire :bld_cnt4, width: 2
  wire :bld_cnt5, width: 2
  wire :bld_cnt6, width: 2
  wire :bld_cnt7, width: 2
  wire :bld_req_p3
  wire :dff_bld_addr_scanin
  wire :dff_bld_addr_scanout
  wire :bld_cnt0_in, width: 2
  wire :inc_bld0_cnt
  wire :dff_bld_cnt0_scanin
  wire :dff_bld_cnt0_scanout
  wire :bld_cnt1_in, width: 2
  wire :inc_bld1_cnt
  wire :dff_bld_cnt1_scanin
  wire :dff_bld_cnt1_scanout
  wire :bld_cnt2_in, width: 2
  wire :inc_bld2_cnt
  wire :dff_bld_cnt2_scanin
  wire :dff_bld_cnt2_scanout
  wire :bld_cnt3_in, width: 2
  wire :inc_bld3_cnt
  wire :dff_bld_cnt3_scanin
  wire :dff_bld_cnt3_scanout
  wire :bld_cnt4_in, width: 2
  wire :inc_bld4_cnt
  wire :dff_bld_cnt4_scanin
  wire :dff_bld_cnt4_scanout
  wire :bld_cnt5_in, width: 2
  wire :inc_bld5_cnt
  wire :dff_bld_cnt5_scanin
  wire :dff_bld_cnt5_scanout
  wire :bld_cnt6_in, width: 2
  wire :inc_bld6_cnt
  wire :dff_bld_cnt6_scanin
  wire :dff_bld_cnt6_scanout
  wire :bld_cnt7_in, width: 2
  wire :inc_bld7_cnt
  wire :dff_bld_cnt7_scanin
  wire :dff_bld_cnt7_scanout
  wire :bld_annul_rst, width: 8
  wire :bld_annul_in, width: 8
  wire :bld_annul, width: 8
  wire :dff_bld_bypass_scanin
  wire :dff_bld_bypass_scanout
  wire :block_load_annul
  wire :bld_miss_set, width: 8
  wire :bld_miss_in, width: 8
  wire :bld_miss, width: 8
  wire :report_and_clear_error
  wire :bld_miss_out, width: 8
  wire :bld_pass7
  wire :dff_bld_miss_scanin
  wire :dff_bld_miss_scanout
  wire :bld_pass7_done
  wire :pref_issued, width: 8
  wire :dff_pref_issued_scanin
  wire :dff_pref_issued_scanout
  wire :perr_set, width: 8
  wire :perr_inv_in, width: 8
  wire :dff_perr_scanin
  wire :dff_perr_scanout
  wire :ld_inv_p3
  wire :perr_inv_out, width: 8
  wire :ld_inv_p4
  wire :lsu_dcvp_err_e2
  wire :lsu_dctp_err_e2
  wire :lsu_dcmh_err_e2
  wire :lsu_dcdp_err_e2
  wire :dff_dcerr_scanin
  wire :dff_dcerr_scanout
  wire :l2_err, width: 2
  wire :l2_err0, width: 2
  wire :l2_err1, width: 2
  wire :l2_err2, width: 2
  wire :l2_err3, width: 2
  wire :l2_err4, width: 2
  wire :l2_err5, width: 2
  wire :l2_err6, width: 2
  wire :l2_err7, width: 2
  wire :l2_err_qual, width: 2
  wire :l2_err_new, width: 2
  wire :l2_err0_in, width: 2
  wire :l2_err1_in, width: 2
  wire :l2_err2_in, width: 2
  wire :l2_err3_in, width: 2
  wire :l2_err4_in, width: 2
  wire :l2_err5_in, width: 2
  wire :l2_err6_in, width: 2
  wire :l2_err7_in, width: 2
  wire :dff_l2errcode_scanin
  wire :dff_l2errcode_scanout
  wire :dcl2c_err
  wire :dcl2u_err
  wire :dcl2nd_err
  wire :dff_l2err_scanin
  wire :dff_l2err_scanout
  wire :stberr_tid, width: 3
  wire :dff_stberr_scanin
  wire :dff_stberr_scanout
  wire :xinval_pend_in, width: 8
  wire :xinval_pend, width: 8
  wire :cpq_xinval_m
  wire :dff_xinval_pend_scanin
  wire :dff_xinval_pend_scanout
  wire :dff_bist_diag_scanin
  wire :dff_bist_diag_scanout
  wire :bist_or_diag_d
  wire :spares_scanin
  wire :spares_scanout
  wire :unused, width: 5
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :dff_ceter_din, width: 9
  wire :dff_ceter_dout, width: 9
  wire :dff_cerer_din, width: 7
  wire :dff_cerer_dout, width: 7
  wire :dff_thread_w_dout, width: 8
  wire :dff_flush_w_din, width: 2
  wire :dff_flush_w_dout, width: 2
  wire :dff_inst_b_din, width: 6
  wire :dff_inst_b_dout, width: 6
  wire :dff_inst_w_din, width: 2
  wire :dff_inst_w_dout, width: 2
  wire :dff_unfilled_dout, width: 8
  wire :dff_stb_raw_din, width: 5
  wire :dff_stb_raw_dout, width: 5
  wire :dff_rawp_disable_din, width: 9
  wire :dff_rawp_disable_dout, width: 9
  wire :dff_ldd_vld_dout, width: 8
  wire :dff_ld_lmq_en_b_din, width: 3
  wire :dff_ld_lmq_en_b_dout, width: 3
  wire :dff_ld_pcx_vld_dout, width: 8
  wire :dff_ld_asi_vld_din, width: 9
  wire :dff_ld_asi_vld_dout, width: 9
  wire :lru8_select, width: 8
  wire :dff_ld_sel_din, width: 10
  wire :dff_ld_sel_dout, width: 10
  wire :dff_ldd_out_din, width: 6
  wire :dff_ldd_out_dout, width: 6
  wire :dff_st_atom_p4_dout, width: 4
  wire :dff_st_atom_p5_din
  wire :dff_cpq_tid_dout, width: 3
  wire :dff_ld_raw_w_din, width: 4
  wire :dff_ld_raw_w_dout, width: 4
  wire :dff_ld_raw_w2_din, width: 4
  wire :dff_ld_raw_w2_dout, width: 4
  wire :dff_ld_raw_w3_din, width: 4
  wire :dff_ld_raw_w3_dout, width: 4
  wire :dff_ldbyp_vld_dout, width: 8
  wire :dff_byp_cnt_dout, width: 3
  wire :dff_thrd_byp_sel_m_din, width: 9
  wire :dff_thrd_byp_sel_m_dout, width: 9
  wire :dff_bld_pending_dout, width: 8
  wire :dff_bld_addr_din, width: 3
  wire :dff_bld_addr_dout, width: 3
  wire :dff_bld_cnt0_dout, width: 2
  wire :dff_bld_cnt1_dout, width: 2
  wire :dff_bld_cnt2_dout, width: 2
  wire :dff_bld_cnt3_dout, width: 2
  wire :dff_bld_cnt4_dout, width: 2
  wire :dff_bld_cnt5_dout, width: 2
  wire :dff_bld_cnt6_dout, width: 2
  wire :dff_bld_cnt7_dout, width: 2
  wire :dff_bld_bypass_dout, width: 8
  wire :dff_bld_miss_din, width: 9
  wire :dff_bld_miss_dout, width: 9
  wire :dff_pref_issued_dout, width: 8
  wire :dff_perr_din, width: 9
  wire :dff_perr_dout, width: 9
  wire :dff_dcerr_din, width: 4
  wire :dff_dcerr_dout, width: 4
  wire :dff_l2errcode_din, width: 16
  wire :dff_l2errcode_dout, width: 16
  wire :dff_l2err_din, width: 3
  wire :dff_l2err_dout, width: 3
  wire :dff_stberr_din, width: 5
  wire :dff_stberr_dout, width: 5
  wire :dff_xinval_pend_din, width: 9
  wire :dff_xinval_pend_dout, width: 9
  wire :dff_bist_diag_din, width: 2
  wire :dff_bist_diag_dout, width: 2
  wire :dff_spares_din, width: 6
  wire :dff_spares_dout, width: 6
  wire :cpq_mx_thread_0_0
  wire :cpq_mx_thread_1_1
  wire :cpq_mx_thread_2_2
  wire :cpq_mx_thread_3_3
  wire :cpq_mx_thread_4_4
  wire :cpq_mx_thread_5_5
  wire :cpq_mx_thread_6_6
  wire :cpq_mx_thread_7_7
  wire :ceter_pscce_in_0_0
  wire :ceter_pscce_in_1_1
  wire :ceter_pscce_in_2_2
  wire :ceter_pscce_in_3_3
  wire :ceter_pscce_in_4_4
  wire :ceter_pscce_in_5_5
  wire :ceter_pscce_in_6_6
  wire :ceter_pscce_in_7_7
  wire :thread_b_0_0
  wire :thread_b_1_1
  wire :thread_b_2_2
  wire :thread_b_3_3
  wire :thread_b_4_4
  wire :thread_b_5_5
  wire :thread_b_6_6
  wire :thread_b_7_7
  wire :ld_fill_0_0
  wire :ld_fill_1_1
  wire :ld_fill_2_2
  wire :ld_fill_3_3
  wire :ld_fill_4_4
  wire :ld_fill_5_5
  wire :ld_fill_6_6
  wire :ld_fill_7_7
  wire :ld_pcx_vld_set_0_0
  wire :ld_pcx_vld_set_1_1
  wire :ld_pcx_vld_set_2_2
  wire :ld_pcx_vld_set_3_3
  wire :ld_pcx_vld_set_4_4
  wire :ld_pcx_vld_set_5_5
  wire :ld_pcx_vld_set_6_6
  wire :ld_pcx_vld_set_7_7
  wire :ld_asi_vld_set_0_0
  wire :ld_asi_vld_set_1_1
  wire :ld_asi_vld_set_2_2
  wire :ld_asi_vld_set_3_3
  wire :ld_asi_vld_set_4_4
  wire :ld_asi_vld_set_5_5
  wire :ld_asi_vld_set_6_6
  wire :ld_asi_vld_set_7_7
  wire :lmc_ld_tid_0_0
  wire :lmc_ld_tid_1_1
  wire :lmc_ld_tid_2_2
  wire :st_atom_p3_0_0
  wire :st_atom_p3_1_1
  wire :st_atom_p3_2_2
  wire :st_atom_p3_3_3
  wire :st_atom_p4_in_2_0, width: 3
  wire :st_atom_p4_in_3_3
  wire :st_atom_p4_dec_0_0
  wire :st_atom_p4_dec_1_1
  wire :st_atom_p4_dec_2_2
  wire :st_atom_p4_dec_3_3
  wire :st_atom_p4_dec_4_4
  wire :st_atom_p4_dec_5_5
  wire :st_atom_p4_dec_6_6
  wire :st_atom_p4_dec_7_7
  wire :lmc_byp_sel_e_0_0
  wire :lmc_byp_sel_e_1_1
  wire :lmc_byp_sel_e_2_2
  wire :lmc_byp_sel_e_3_3
  wire :lmc_byp_sel_e_4_4
  wire :lmc_byp_sel_e_5_5
  wire :lmc_byp_sel_e_6_6
  wire :lmc_byp_sel_e_7_7
  wire :thread_w3_0_0
  wire :thread_w3_1_1
  wire :thread_w3_2_2
  wire :thread_w3_3_3
  wire :thread_w3_4_4
  wire :thread_w3_5_5
  wire :thread_w3_6_6
  wire :thread_w3_7_7
  wire :lmc_lmq0_byp_sel_0_0
  wire :lmc_lmq0_byp_sel_1_1
  wire :lmc_lmq0_byp_sel_2_2
  wire :lmc_lmq0_byp_sel_3_3
  wire :lmc_lmq0_byp_sel_4_4
  wire :lmc_lmq1_byp_sel_0_0
  wire :lmc_lmq1_byp_sel_1_1
  wire :lmc_lmq1_byp_sel_2_2
  wire :lmc_lmq1_byp_sel_3_3
  wire :lmc_lmq1_byp_sel_4_4
  wire :lmc_lmq2_byp_sel_0_0
  wire :lmc_lmq2_byp_sel_1_1
  wire :lmc_lmq2_byp_sel_2_2
  wire :lmc_lmq2_byp_sel_3_3
  wire :lmc_lmq2_byp_sel_4_4
  wire :lmc_lmq3_byp_sel_0_0
  wire :lmc_lmq3_byp_sel_1_1
  wire :lmc_lmq3_byp_sel_2_2
  wire :lmc_lmq3_byp_sel_3_3
  wire :lmc_lmq3_byp_sel_4_4
  wire :lmc_lmq4_byp_sel_0_0
  wire :lmc_lmq4_byp_sel_1_1
  wire :lmc_lmq4_byp_sel_2_2
  wire :lmc_lmq4_byp_sel_3_3
  wire :lmc_lmq4_byp_sel_4_4
  wire :lmc_lmq5_byp_sel_0_0
  wire :lmc_lmq5_byp_sel_1_1
  wire :lmc_lmq5_byp_sel_2_2
  wire :lmc_lmq5_byp_sel_3_3
  wire :lmc_lmq5_byp_sel_4_4
  wire :lmc_lmq6_byp_sel_0_0
  wire :lmc_lmq6_byp_sel_1_1
  wire :lmc_lmq6_byp_sel_2_2
  wire :lmc_lmq6_byp_sel_3_3
  wire :lmc_lmq6_byp_sel_4_4
  wire :lmc_lmq7_byp_sel_0_0
  wire :lmc_lmq7_byp_sel_1_1
  wire :lmc_lmq7_byp_sel_2_2
  wire :lmc_lmq7_byp_sel_3_3
  wire :lmc_lmq7_byp_sel_4_4
  wire :lmc_lmq_bypass_en_0_0
  wire :lmc_lmq_bypass_en_1_1
  wire :lmc_lmq_bypass_en_2_2
  wire :lmc_lmq_bypass_en_3_3
  wire :lmc_lmq_bypass_en_4_4
  wire :lmc_lmq_bypass_en_5_5
  wire :lmc_lmq_bypass_en_6_6
  wire :lmc_lmq_bypass_en_7_7
  wire :lmq_bypass_vld_0_0
  wire :lmq_bypass_vld_1_1
  wire :lmq_bypass_vld_2_2
  wire :lmq_bypass_vld_3_3
  wire :lmq_bypass_vld_4_4
  wire :lmq_bypass_vld_5_5
  wire :lmq_bypass_vld_6_6
  wire :lmq_bypass_vld_7_7
  wire :lmc_thrd_byp_sel_e_0_0
  wire :lmc_thrd_byp_sel_e_1_1
  wire :lmc_thrd_byp_sel_e_2_2
  wire :lmc_thrd_byp_sel_e_3_3
  wire :lmc_thrd_byp_sel_e_4_4
  wire :lmc_thrd_byp_sel_e_5_5
  wire :lmc_thrd_byp_sel_e_6_6
  wire :lmc_thrd_byp_sel_e_7_7
  wire :lmc_byp_tid_m_0_0
  wire :lmc_byp_tid_m_1_1
  wire :lmc_byp_tid_m_2_2
  wire :bld_reset_0_0
  wire :bld_reset_1_1
  wire :bld_reset_2_2
  wire :bld_reset_3_3
  wire :bld_reset_4_4
  wire :bld_reset_5_5
  wire :bld_reset_6_6
  wire :bld_reset_7_7
  wire :bld_hold_0_0
  wire :bld_hold_1_1
  wire :bld_hold_2_2
  wire :bld_hold_3_3
  wire :bld_hold_4_4
  wire :bld_hold_5_5
  wire :bld_hold_6_6
  wire :bld_hold_7_7
  wire :lmc_ld_sz_0_0
  wire :lmc_ld_sz_1_1
  wire :lmc_ld_sz_2_2
  wire :lmc_ld_sz_3_3
  wire :lmc_ld_sz_4_4
  wire :l2_err_qual_0_0
  wire :l2_err_qual_1_1
  wire :l2_err_new_0_0
  wire :l2_err_new_1_1
  wire :xinval_pend_in_0_0
  wire :xinval_pend_in_1_1
  wire :xinval_pend_in_2_2
  wire :xinval_pend_in_3_3
  wire :xinval_pend_in_4_4
  wire :xinval_pend_in_5_5
  wire :xinval_pend_in_6_6
  wire :xinval_pend_in_7_7

  instance :clkgen, LsuLmcCtll1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :rqpend_clkgen, LsuLmcCtll1clkhdrCtlMacro
  port :l2clk => [:rqpend_clkgen, :l2clk]
  port :rqpend_clken => [:rqpend_clkgen, :l1en]
  port :pce_ov => [:rqpend_clkgen, :pce_ov]
  port :stop => [:rqpend_clkgen, :stop]
  port :se => [:rqpend_clkgen, :se]
  port [:rqpend_clkgen, :l1clk] => :l1clk_pm1

  instance :dff_ceter, LsuLmcCtlmsffCtlMacroWidth9
  port :dff_ceter_din => [:dff_ceter, :din]
  port :l1clk => [:dff_ceter, :l1clk]
  port :dff_ceter_scanin => [:dff_ceter, :scan_in]
  port :siclk => [:dff_ceter, :siclk]
  port :soclk => [:dff_ceter, :soclk]
  port [:dff_ceter, :dout] => :dff_ceter_dout
  port [:dff_ceter, :scan_out] => :dff_ceter_scanout

  instance :dff_cerer, LsuLmcCtlmsffCtlMacroWidth7
  port :dff_cerer_din => [:dff_cerer, :din]
  port :l1clk => [:dff_cerer, :l1clk]
  port :dff_cerer_scanin => [:dff_cerer, :scan_in]
  port :siclk => [:dff_cerer, :siclk]
  port :soclk => [:dff_cerer, :soclk]
  port [:dff_cerer, :dout] => :dff_cerer_dout
  port [:dff_cerer, :scan_out] => :dff_cerer_scanout

  instance :dff_thread_w, LsuLmcCtlmsffCtlMacroWidth8
  port :thread_b => [:dff_thread_w, :din]
  port :l1clk_pm1 => [:dff_thread_w, :l1clk]
  port :dff_thread_w_scanin => [:dff_thread_w, :scan_in]
  port :siclk => [:dff_thread_w, :siclk]
  port :soclk => [:dff_thread_w, :soclk]
  port [:dff_thread_w, :dout] => :dff_thread_w_dout
  port [:dff_thread_w, :scan_out] => :dff_thread_w_scanout

  instance :dff_flush_b, LsuLmcCtlmsffCtlMacroWidth1
  port :dec_flush_lm => [:dff_flush_b, :din]
  port :l1clk => [:dff_flush_b, :l1clk]
  port :dff_flush_b_scanin => [:dff_flush_b, :scan_in]
  port :siclk => [:dff_flush_b, :siclk]
  port :soclk => [:dff_flush_b, :soclk]
  port [:dff_flush_b, :dout] => :local_flush_b
  port [:dff_flush_b, :scan_out] => :dff_flush_b_scanout

  instance :dff_flush_w, LsuLmcCtlmsffCtlMacroWidth2
  port :dff_flush_w_din => [:dff_flush_w, :din]
  port :l1clk => [:dff_flush_w, :l1clk]
  port :dff_flush_w_scanin => [:dff_flush_w, :scan_in]
  port :siclk => [:dff_flush_w, :siclk]
  port :soclk => [:dff_flush_w, :soclk]
  port [:dff_flush_w, :dout] => :dff_flush_w_dout
  port [:dff_flush_w, :scan_out] => :dff_flush_w_scanout

  instance :dff_inst_b, LsuLmcCtlmsffCtlMacroWidth6
  port :dff_inst_b_din => [:dff_inst_b, :din]
  port :l1clk => [:dff_inst_b, :l1clk]
  port :dff_inst_b_scanin => [:dff_inst_b, :scan_in]
  port :siclk => [:dff_inst_b, :siclk]
  port :soclk => [:dff_inst_b, :soclk]
  port [:dff_inst_b, :dout] => :dff_inst_b_dout
  port [:dff_inst_b, :scan_out] => :dff_inst_b_scanout

  instance :dff_inst_w, LsuLmcCtlmsffCtlMacroWidth2
  port :dff_inst_w_din => [:dff_inst_w, :din]
  port :l1clk_pm1 => [:dff_inst_w, :l1clk]
  port :dff_inst_w_scanin => [:dff_inst_w, :scan_in]
  port :siclk => [:dff_inst_w, :siclk]
  port :soclk => [:dff_inst_w, :soclk]
  port [:dff_inst_w, :dout] => :dff_inst_w_dout
  port [:dff_inst_w, :scan_out] => :dff_inst_w_scanout

  instance :dff_l2fill, LsuLmcCtlmsffCtlMacroWidth1
  port :cic_l2fill_vld_e => [:dff_l2fill, :din]
  port :l1clk => [:dff_l2fill, :l1clk]
  port :dff_l2fill_scanin => [:dff_l2fill, :scan_in]
  port :siclk => [:dff_l2fill, :siclk]
  port :soclk => [:dff_l2fill, :soclk]
  port [:dff_l2fill, :dout] => :l2fill_vld_m
  port [:dff_l2fill, :scan_out] => :dff_l2fill_scanout

  instance :dff_unfilled, LsuLmcCtlmsffCtlMacroWidth8
  port :ld_unfilled_in => [:dff_unfilled, :din]
  port :l1clk => [:dff_unfilled, :l1clk]
  port :dff_unfilled_scanin => [:dff_unfilled, :scan_in]
  port :siclk => [:dff_unfilled, :siclk]
  port :soclk => [:dff_unfilled, :soclk]
  port [:dff_unfilled, :dout] => :dff_unfilled_dout
  port [:dff_unfilled, :scan_out] => :dff_unfilled_scanout

  instance :dff_stb_raw, LsuLmcCtlmsffCtlMacroWidth5
  port :dff_stb_raw_din => [:dff_stb_raw, :din]
  port :l1clk_pm1 => [:dff_stb_raw, :l1clk]
  port :dff_stb_raw_scanin => [:dff_stb_raw, :scan_in]
  port :siclk => [:dff_stb_raw, :siclk]
  port :soclk => [:dff_stb_raw, :soclk]
  port [:dff_stb_raw, :dout] => :dff_stb_raw_dout
  port [:dff_stb_raw, :scan_out] => :dff_stb_raw_scanout

  instance :dff_rawp_disable, LsuLmcCtlmsffCtlMacroWidth9
  port :dff_rawp_disable_din => [:dff_rawp_disable, :din]
  port :l1clk_pm1 => [:dff_rawp_disable, :l1clk]
  port :dff_rawp_disable_scanin => [:dff_rawp_disable, :scan_in]
  port :siclk => [:dff_rawp_disable, :siclk]
  port :soclk => [:dff_rawp_disable, :soclk]
  port [:dff_rawp_disable, :dout] => :dff_rawp_disable_dout
  port [:dff_rawp_disable, :scan_out] => :dff_rawp_disable_scanout

  instance :dff_ldd_vld, LsuLmcCtlmsffCtlMacroWidth8
  port :ldd_vld_in => [:dff_ldd_vld, :din]
  port :l1clk_pm1 => [:dff_ldd_vld, :l1clk]
  port :dff_ldd_vld_scanin => [:dff_ldd_vld, :scan_in]
  port :siclk => [:dff_ldd_vld, :siclk]
  port :soclk => [:dff_ldd_vld, :soclk]
  port [:dff_ldd_vld, :dout] => :dff_ldd_vld_dout
  port [:dff_ldd_vld, :scan_out] => :dff_ldd_vld_scanout

  instance :dff_ld_lmq_en_b, LsuLmcCtlmsffCtlMacroWidth3
  port :dff_ld_lmq_en_b_din => [:dff_ld_lmq_en_b, :din]
  port :l1clk_pm1 => [:dff_ld_lmq_en_b, :l1clk]
  port :dff_ld_lmq_en_b_scanin => [:dff_ld_lmq_en_b, :scan_in]
  port :siclk => [:dff_ld_lmq_en_b, :siclk]
  port :soclk => [:dff_ld_lmq_en_b, :soclk]
  port [:dff_ld_lmq_en_b, :dout] => :dff_ld_lmq_en_b_dout
  port [:dff_ld_lmq_en_b, :scan_out] => :dff_ld_lmq_en_b_scanout

  instance :dff_ld_pcx_vld, LsuLmcCtlmsffCtlMacroWidth8
  port :ld_pcx_vld_in => [:dff_ld_pcx_vld, :din]
  port :l1clk_pm1 => [:dff_ld_pcx_vld, :l1clk]
  port :dff_ld_pcx_vld_scanin => [:dff_ld_pcx_vld, :scan_in]
  port :siclk => [:dff_ld_pcx_vld, :siclk]
  port :soclk => [:dff_ld_pcx_vld, :soclk]
  port [:dff_ld_pcx_vld, :dout] => :dff_ld_pcx_vld_dout
  port [:dff_ld_pcx_vld, :scan_out] => :dff_ld_pcx_vld_scanout

  instance :dff_ld_asi_vld, LsuLmcCtlmsffCtlMacroWidth9
  port :dff_ld_asi_vld_din => [:dff_ld_asi_vld, :din]
  port :l1clk_pm1 => [:dff_ld_asi_vld, :l1clk]
  port :dff_ld_asi_vld_scanin => [:dff_ld_asi_vld, :scan_in]
  port :siclk => [:dff_ld_asi_vld, :siclk]
  port :soclk => [:dff_ld_asi_vld, :soclk]
  port [:dff_ld_asi_vld, :dout] => :dff_ld_asi_vld_dout
  port [:dff_ld_asi_vld, :scan_out] => :dff_ld_asi_vld_scanout

  instance :lru8, LsuLru8Ctl
  port :l1clk => [:lru8, :l1clk]
  port :lru8_scanin => [:lru8, :scan_in]
  port :spc_aclk => [:lru8, :spc_aclk]
  port :spc_bclk => [:lru8, :spc_bclk]
  port [:lru8, :scan_out] => :lru8_scanout
  port :ld_rq_vld => [:lru8, :request]
  port :load_miss_w => [:lru8, :enable]
  port [:lru8, :select] => :lru8_select

  instance :dff_ld_sel, LsuLmcCtlmsffCtlMacroWidth10
  port :dff_ld_sel_din => [:dff_ld_sel, :din]
  port :l1clk_pm1 => [:dff_ld_sel, :l1clk]
  port :dff_ld_sel_scanin => [:dff_ld_sel, :scan_in]
  port :siclk => [:dff_ld_sel, :siclk]
  port :soclk => [:dff_ld_sel, :soclk]
  port [:dff_ld_sel, :dout] => :dff_ld_sel_dout
  port [:dff_ld_sel, :scan_out] => :dff_ld_sel_scanout

  instance :dff_ldd_out, LsuLmcCtlmsffCtlMacroWidth6
  port :dff_ldd_out_din => [:dff_ldd_out, :din]
  port :l1clk => [:dff_ldd_out, :l1clk]
  port :dff_ldd_out_scanin => [:dff_ldd_out, :scan_in]
  port :siclk => [:dff_ldd_out, :siclk]
  port :soclk => [:dff_ldd_out, :soclk]
  port [:dff_ldd_out, :dout] => :dff_ldd_out_dout
  port [:dff_ldd_out, :scan_out] => :dff_ldd_out_scanout

  instance :dff_st_atom_p4, LsuLmcCtlmsffCtlMacroWidth4
  port :st_atom_p3 => [:dff_st_atom_p4, :din]
  port :l1clk => [:dff_st_atom_p4, :l1clk]
  port :dff_st_atom_p4_scanin => [:dff_st_atom_p4, :scan_in]
  port :siclk => [:dff_st_atom_p4, :siclk]
  port :soclk => [:dff_st_atom_p4, :soclk]
  port [:dff_st_atom_p4, :dout] => :dff_st_atom_p4_dout
  port [:dff_st_atom_p4, :scan_out] => :dff_st_atom_p4_scanout

  instance :dff_st_atom_p5, LsuLmcCtlmsffCtlMacroWidth1
  port :dff_st_atom_p5_din => [:dff_st_atom_p5, :din]
  port :l1clk => [:dff_st_atom_p5, :l1clk]
  port :dff_st_atom_p5_scanin => [:dff_st_atom_p5, :scan_in]
  port :siclk => [:dff_st_atom_p5, :siclk]
  port :soclk => [:dff_st_atom_p5, :soclk]
  port [:dff_st_atom_p5, :dout] => :casa_ld_to_pcx
  port [:dff_st_atom_p5, :scan_out] => :dff_st_atom_p5_scanout

  instance :dff_asi_indet, LsuLmcCtlmsffCtlMacroWidth1
  port :asi_indet_in => [:dff_asi_indet, :din]
  port :l1clk => [:dff_asi_indet, :l1clk]
  port :dff_asi_indet_scanin => [:dff_asi_indet, :scan_in]
  port :siclk => [:dff_asi_indet, :siclk]
  port :soclk => [:dff_asi_indet, :soclk]
  port [:dff_asi_indet, :dout] => :asi_indet_block
  port [:dff_asi_indet, :scan_out] => :dff_asi_indet_scanout

  instance :dff_cpq_tid, LsuLmcCtlmsffCtlMacroWidth3
  port :cid_tid => [:dff_cpq_tid, :din]
  port :l1clk => [:dff_cpq_tid, :l1clk]
  port :dff_cpq_tid_scanin => [:dff_cpq_tid, :scan_in]
  port :siclk => [:dff_cpq_tid, :siclk]
  port :soclk => [:dff_cpq_tid, :soclk]
  port [:dff_cpq_tid, :dout] => :dff_cpq_tid_dout
  port [:dff_cpq_tid, :scan_out] => :dff_cpq_tid_scanout

  instance :dff_ld_raw_w, LsuLmcCtlmsffCtlMacroWidth4
  port :dff_ld_raw_w_din => [:dff_ld_raw_w, :din]
  port :l1clk_pm1 => [:dff_ld_raw_w, :l1clk]
  port :dff_ld_raw_w_scanin => [:dff_ld_raw_w, :scan_in]
  port :siclk => [:dff_ld_raw_w, :siclk]
  port :soclk => [:dff_ld_raw_w, :soclk]
  port [:dff_ld_raw_w, :dout] => :dff_ld_raw_w_dout
  port [:dff_ld_raw_w, :scan_out] => :dff_ld_raw_w_scanout

  instance :dff_ld_raw_w2, LsuLmcCtlmsffCtlMacroWidth4
  port :dff_ld_raw_w2_din => [:dff_ld_raw_w2, :din]
  port :l1clk => [:dff_ld_raw_w2, :l1clk]
  port :dff_ld_raw_w2_scanin => [:dff_ld_raw_w2, :scan_in]
  port :siclk => [:dff_ld_raw_w2, :siclk]
  port :soclk => [:dff_ld_raw_w2, :soclk]
  port [:dff_ld_raw_w2, :dout] => :dff_ld_raw_w2_dout
  port [:dff_ld_raw_w2, :scan_out] => :dff_ld_raw_w2_scanout

  instance :dff_ld_raw_w3, LsuLmcCtlmsffCtlMacroWidth4
  port :dff_ld_raw_w3_din => [:dff_ld_raw_w3, :din]
  port :l1clk => [:dff_ld_raw_w3, :l1clk]
  port :dff_ld_raw_w3_scanin => [:dff_ld_raw_w3, :scan_in]
  port :siclk => [:dff_ld_raw_w3, :siclk]
  port :soclk => [:dff_ld_raw_w3, :soclk]
  port [:dff_ld_raw_w3, :dout] => :dff_ld_raw_w3_dout
  port [:dff_ld_raw_w3, :scan_out] => :dff_ld_raw_w3_scanout

  instance :dff_ldbyp_vld, LsuLmcCtlmsffCtlMacroWidth8
  port :ldbyp_vld_en => [:dff_ldbyp_vld, :din]
  port :l1clk => [:dff_ldbyp_vld, :l1clk]
  port :dff_ldbyp_vld_scanin => [:dff_ldbyp_vld, :scan_in]
  port :siclk => [:dff_ldbyp_vld, :siclk]
  port :soclk => [:dff_ldbyp_vld, :soclk]
  port [:dff_ldbyp_vld, :dout] => :dff_ldbyp_vld_dout
  port [:dff_ldbyp_vld, :scan_out] => :dff_ldbyp_vld_scanout

  instance :dff_ld_inst_e, LsuLmcCtlmsffCtlMacroWidth1
  port :ld_bypass_ok_d => [:dff_ld_inst_e, :din]
  port :l1clk => [:dff_ld_inst_e, :l1clk]
  port :dff_ld_inst_e_scanin => [:dff_ld_inst_e, :scan_in]
  port :siclk => [:dff_ld_inst_e, :siclk]
  port :soclk => [:dff_ld_inst_e, :soclk]
  port [:dff_ld_inst_e, :dout] => :ld_bypass_ok_e
  port [:dff_ld_inst_e, :scan_out] => :dff_ld_inst_e_scanout

  instance :dff_byp_cnt, LsuLmcCtlmsffCtlMacroWidth3
  port :byp_cnt_in => [:dff_byp_cnt, :din]
  port :l1clk => [:dff_byp_cnt, :l1clk]
  port :dff_byp_cnt_scanin => [:dff_byp_cnt, :scan_in]
  port :siclk => [:dff_byp_cnt, :siclk]
  port :soclk => [:dff_byp_cnt, :soclk]
  port [:dff_byp_cnt, :dout] => :dff_byp_cnt_dout
  port [:dff_byp_cnt, :scan_out] => :dff_byp_cnt_scanout

  instance :dff_thrd_byp_sel_m, LsuLmcCtlmsffCtlMacroWidth9
  port :dff_thrd_byp_sel_m_din => [:dff_thrd_byp_sel_m, :din]
  port :l1clk => [:dff_thrd_byp_sel_m, :l1clk]
  port :dff_thrd_byp_sel_m_scanin => [:dff_thrd_byp_sel_m, :scan_in]
  port :siclk => [:dff_thrd_byp_sel_m, :siclk]
  port :soclk => [:dff_thrd_byp_sel_m, :soclk]
  port [:dff_thrd_byp_sel_m, :dout] => :dff_thrd_byp_sel_m_dout
  port [:dff_thrd_byp_sel_m, :scan_out] => :dff_thrd_byp_sel_m_scanout

  instance :dff_bld_pending, LsuLmcCtlmsffCtlMacroWidth8
  port :bld_pending_in => [:dff_bld_pending, :din]
  port :l1clk_pm1 => [:dff_bld_pending, :l1clk]
  port :dff_bld_pending_scanin => [:dff_bld_pending, :scan_in]
  port :siclk => [:dff_bld_pending, :siclk]
  port :soclk => [:dff_bld_pending, :soclk]
  port [:dff_bld_pending, :dout] => :dff_bld_pending_dout
  port [:dff_bld_pending, :scan_out] => :dff_bld_pending_scanout

  instance :dff_bld_addr, LsuLmcCtlmsffCtlMacroWidth3
  port :dff_bld_addr_din => [:dff_bld_addr, :din]
  port :l1clk_pm1 => [:dff_bld_addr, :l1clk]
  port :dff_bld_addr_scanin => [:dff_bld_addr, :scan_in]
  port :siclk => [:dff_bld_addr, :siclk]
  port :soclk => [:dff_bld_addr, :soclk]
  port [:dff_bld_addr, :dout] => :dff_bld_addr_dout
  port [:dff_bld_addr, :scan_out] => :dff_bld_addr_scanout

  instance :dff_bld_cnt0, LsuLmcCtlmsffCtlMacroWidth2
  port :bld_cnt0_in => [:dff_bld_cnt0, :din]
  port :l1clk_pm1 => [:dff_bld_cnt0, :l1clk]
  port :dff_bld_cnt0_scanin => [:dff_bld_cnt0, :scan_in]
  port :siclk => [:dff_bld_cnt0, :siclk]
  port :soclk => [:dff_bld_cnt0, :soclk]
  port [:dff_bld_cnt0, :dout] => :dff_bld_cnt0_dout
  port [:dff_bld_cnt0, :scan_out] => :dff_bld_cnt0_scanout

  instance :dff_bld_cnt1, LsuLmcCtlmsffCtlMacroWidth2
  port :bld_cnt1_in => [:dff_bld_cnt1, :din]
  port :l1clk_pm1 => [:dff_bld_cnt1, :l1clk]
  port :dff_bld_cnt1_scanin => [:dff_bld_cnt1, :scan_in]
  port :siclk => [:dff_bld_cnt1, :siclk]
  port :soclk => [:dff_bld_cnt1, :soclk]
  port [:dff_bld_cnt1, :dout] => :dff_bld_cnt1_dout
  port [:dff_bld_cnt1, :scan_out] => :dff_bld_cnt1_scanout

  instance :dff_bld_cnt2, LsuLmcCtlmsffCtlMacroWidth2
  port :bld_cnt2_in => [:dff_bld_cnt2, :din]
  port :l1clk_pm1 => [:dff_bld_cnt2, :l1clk]
  port :dff_bld_cnt2_scanin => [:dff_bld_cnt2, :scan_in]
  port :siclk => [:dff_bld_cnt2, :siclk]
  port :soclk => [:dff_bld_cnt2, :soclk]
  port [:dff_bld_cnt2, :dout] => :dff_bld_cnt2_dout
  port [:dff_bld_cnt2, :scan_out] => :dff_bld_cnt2_scanout

  instance :dff_bld_cnt3, LsuLmcCtlmsffCtlMacroWidth2
  port :bld_cnt3_in => [:dff_bld_cnt3, :din]
  port :l1clk_pm1 => [:dff_bld_cnt3, :l1clk]
  port :dff_bld_cnt3_scanin => [:dff_bld_cnt3, :scan_in]
  port :siclk => [:dff_bld_cnt3, :siclk]
  port :soclk => [:dff_bld_cnt3, :soclk]
  port [:dff_bld_cnt3, :dout] => :dff_bld_cnt3_dout
  port [:dff_bld_cnt3, :scan_out] => :dff_bld_cnt3_scanout

  instance :dff_bld_cnt4, LsuLmcCtlmsffCtlMacroWidth2
  port :bld_cnt4_in => [:dff_bld_cnt4, :din]
  port :l1clk_pm1 => [:dff_bld_cnt4, :l1clk]
  port :dff_bld_cnt4_scanin => [:dff_bld_cnt4, :scan_in]
  port :siclk => [:dff_bld_cnt4, :siclk]
  port :soclk => [:dff_bld_cnt4, :soclk]
  port [:dff_bld_cnt4, :dout] => :dff_bld_cnt4_dout
  port [:dff_bld_cnt4, :scan_out] => :dff_bld_cnt4_scanout

  instance :dff_bld_cnt5, LsuLmcCtlmsffCtlMacroWidth2
  port :bld_cnt5_in => [:dff_bld_cnt5, :din]
  port :l1clk_pm1 => [:dff_bld_cnt5, :l1clk]
  port :dff_bld_cnt5_scanin => [:dff_bld_cnt5, :scan_in]
  port :siclk => [:dff_bld_cnt5, :siclk]
  port :soclk => [:dff_bld_cnt5, :soclk]
  port [:dff_bld_cnt5, :dout] => :dff_bld_cnt5_dout
  port [:dff_bld_cnt5, :scan_out] => :dff_bld_cnt5_scanout

  instance :dff_bld_cnt6, LsuLmcCtlmsffCtlMacroWidth2
  port :bld_cnt6_in => [:dff_bld_cnt6, :din]
  port :l1clk_pm1 => [:dff_bld_cnt6, :l1clk]
  port :dff_bld_cnt6_scanin => [:dff_bld_cnt6, :scan_in]
  port :siclk => [:dff_bld_cnt6, :siclk]
  port :soclk => [:dff_bld_cnt6, :soclk]
  port [:dff_bld_cnt6, :dout] => :dff_bld_cnt6_dout
  port [:dff_bld_cnt6, :scan_out] => :dff_bld_cnt6_scanout

  instance :dff_bld_cnt7, LsuLmcCtlmsffCtlMacroWidth2
  port :bld_cnt7_in => [:dff_bld_cnt7, :din]
  port :l1clk_pm1 => [:dff_bld_cnt7, :l1clk]
  port :dff_bld_cnt7_scanin => [:dff_bld_cnt7, :scan_in]
  port :siclk => [:dff_bld_cnt7, :siclk]
  port :soclk => [:dff_bld_cnt7, :soclk]
  port [:dff_bld_cnt7, :dout] => :dff_bld_cnt7_dout
  port [:dff_bld_cnt7, :scan_out] => :dff_bld_cnt7_scanout

  instance :dff_bld_bypass, LsuLmcCtlmsffCtlMacroWidth8
  port :bld_annul_in => [:dff_bld_bypass, :din]
  port :l1clk => [:dff_bld_bypass, :l1clk]
  port :dff_bld_bypass_scanin => [:dff_bld_bypass, :scan_in]
  port :siclk => [:dff_bld_bypass, :siclk]
  port :soclk => [:dff_bld_bypass, :soclk]
  port [:dff_bld_bypass, :dout] => :dff_bld_bypass_dout
  port [:dff_bld_bypass, :scan_out] => :dff_bld_bypass_scanout

  instance :dff_bld_miss, LsuLmcCtlmsffCtlMacroWidth9
  port :dff_bld_miss_din => [:dff_bld_miss, :din]
  port :l1clk => [:dff_bld_miss, :l1clk]
  port :dff_bld_miss_scanin => [:dff_bld_miss, :scan_in]
  port :siclk => [:dff_bld_miss, :siclk]
  port :soclk => [:dff_bld_miss, :soclk]
  port [:dff_bld_miss, :dout] => :dff_bld_miss_dout
  port [:dff_bld_miss, :scan_out] => :dff_bld_miss_scanout

  instance :dff_pref_issued, LsuLmcCtlmsffCtlMacroWidth8
  port :pref_issued => [:dff_pref_issued, :din]
  port :l1clk => [:dff_pref_issued, :l1clk]
  port :dff_pref_issued_scanin => [:dff_pref_issued, :scan_in]
  port :siclk => [:dff_pref_issued, :siclk]
  port :soclk => [:dff_pref_issued, :soclk]
  port [:dff_pref_issued, :dout] => :dff_pref_issued_dout
  port [:dff_pref_issued, :scan_out] => :dff_pref_issued_scanout

  instance :dff_perr, LsuLmcCtlmsffCtlMacroWidth9
  port :dff_perr_din => [:dff_perr, :din]
  port :l1clk_pm1 => [:dff_perr, :l1clk]
  port :dff_perr_scanin => [:dff_perr, :scan_in]
  port :siclk => [:dff_perr, :siclk]
  port :soclk => [:dff_perr, :soclk]
  port [:dff_perr, :dout] => :dff_perr_dout
  port [:dff_perr, :scan_out] => :dff_perr_scanout

  instance :dff_dcerr, LsuLmcCtlmsffCtlMacroWidth4
  port :dff_dcerr_din => [:dff_dcerr, :din]
  port :l1clk => [:dff_dcerr, :l1clk]
  port :dff_dcerr_scanin => [:dff_dcerr, :scan_in]
  port :siclk => [:dff_dcerr, :siclk]
  port :soclk => [:dff_dcerr, :soclk]
  port [:dff_dcerr, :dout] => :dff_dcerr_dout
  port [:dff_dcerr, :scan_out] => :dff_dcerr_scanout

  instance :dff_l2errcode, LsuLmcCtlmsffCtlMacroWidth16
  port :dff_l2errcode_din => [:dff_l2errcode, :din]
  port :l1clk => [:dff_l2errcode, :l1clk]
  port :dff_l2errcode_scanin => [:dff_l2errcode, :scan_in]
  port :siclk => [:dff_l2errcode, :siclk]
  port :soclk => [:dff_l2errcode, :soclk]
  port [:dff_l2errcode, :dout] => :dff_l2errcode_dout
  port [:dff_l2errcode, :scan_out] => :dff_l2errcode_scanout

  instance :dff_l2err, LsuLmcCtlmsffCtlMacroWidth3
  port :dff_l2err_din => [:dff_l2err, :din]
  port :l1clk => [:dff_l2err, :l1clk]
  port :dff_l2err_scanin => [:dff_l2err, :scan_in]
  port :siclk => [:dff_l2err, :siclk]
  port :soclk => [:dff_l2err, :soclk]
  port [:dff_l2err, :dout] => :dff_l2err_dout
  port [:dff_l2err, :scan_out] => :dff_l2err_scanout

  instance :dff_stberr, LsuLmcCtlmsffCtlMacroWidth5
  port :dff_stberr_din => [:dff_stberr, :din]
  port :l1clk => [:dff_stberr, :l1clk]
  port :dff_stberr_scanin => [:dff_stberr, :scan_in]
  port :siclk => [:dff_stberr, :siclk]
  port :soclk => [:dff_stberr, :soclk]
  port [:dff_stberr, :dout] => :dff_stberr_dout
  port [:dff_stberr, :scan_out] => :dff_stberr_scanout

  instance :dff_xinval_pend, LsuLmcCtlmsffCtlMacroWidth9
  port :dff_xinval_pend_din => [:dff_xinval_pend, :din]
  port :l1clk => [:dff_xinval_pend, :l1clk]
  port :dff_xinval_pend_scanin => [:dff_xinval_pend, :scan_in]
  port :siclk => [:dff_xinval_pend, :siclk]
  port :soclk => [:dff_xinval_pend, :soclk]
  port [:dff_xinval_pend, :dout] => :dff_xinval_pend_dout
  port [:dff_xinval_pend, :scan_out] => :dff_xinval_pend_scanout

  instance :dff_bist_diag, LsuLmcCtlmsffCtlMacroWidth2
  port :dff_bist_diag_din => [:dff_bist_diag, :din]
  port :l1clk => [:dff_bist_diag, :l1clk]
  port :dff_bist_diag_scanin => [:dff_bist_diag, :scan_in]
  port :siclk => [:dff_bist_diag, :siclk]
  port :soclk => [:dff_bist_diag, :soclk]
  port [:dff_bist_diag, :dout] => :dff_bist_diag_dout
  port [:dff_bist_diag, :scan_out] => :dff_bist_diag_scanout

  instance :dff_spares, LsuLmcCtlmsffCtlMacroScanreverse1Width6
  port :dff_spares_din => [:dff_spares, :din]
  port :l1clk => [:dff_spares, :l1clk]
  port :spares_scanin => [:dff_spares, :scan_in]
  port :siclk => [:dff_spares, :siclk]
  port :soclk => [:dff_spares, :soclk]
  port [:dff_spares, :dout] => :dff_spares_dout
  port [:dff_spares, :scan_out] => :spares_scanout

  behavior do
    se <= tcu_scan_en
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    _ceter_pscce_cpq_1 = (((cpq_mx_thread_0_0 & ceter_pscce_reg[0]) | (cpq_mx_thread_1_1 & ceter_pscce_reg[1])) | (cpq_mx_thread_2_2 & ceter_pscce_reg[2]))
    _ceter_pscce_cpq_2 = ((_ceter_pscce_cpq_1 | (cpq_mx_thread_3_3 & ceter_pscce_reg[3])) | (cpq_mx_thread_4_4 & ceter_pscce_reg[4]))
    _ceter_pscce_cpq_3 = ((_ceter_pscce_cpq_2 | (cpq_mx_thread_5_5 & ceter_pscce_reg[5])) | (cpq_mx_thread_6_6 & ceter_pscce_reg[6]))
    ceter_pscce_cpq <= (_ceter_pscce_cpq_3 | (cpq_mx_thread_7_7 & ceter_pscce_reg[7]))
    _ceter_pscce_w3_4 = (((thread_w3_0_0 & ceter_pscce_reg[0]) | (thread_w3_1_1 & ceter_pscce_reg[1])) | (thread_w3_2_2 & ceter_pscce_reg[2]))
    _ceter_pscce_w3_5 = ((_ceter_pscce_w3_4 | (thread_w3_3_3 & ceter_pscce_reg[3])) | (thread_w3_4_4 & ceter_pscce_reg[4]))
    _ceter_pscce_w3_6 = ((_ceter_pscce_w3_5 | (thread_w3_5_5 & ceter_pscce_reg[5])) | (thread_w3_6_6 & ceter_pscce_reg[6]))
    ceter_pscce_w3 <= (_ceter_pscce_w3_6 | (thread_w3_7_7 & ceter_pscce_reg[7]))
    flush_b <= (((tlu_flush_lsu_b | dec_flush_lb) | local_flush_b) | dcc_exception_flush_b)
    excep_only_flush_b <= (dcc_exception_flush_b & (~((tlu_flush_lsu_b | dec_flush_lb) | local_flush_b)))
    load_lmq_entry <= ((ld_inst_vld_b.replicate(8) & thread_b) & (~((dcc_sync_pipe_w.replicate(8) & thread_w) | local_flush_b.replicate(8))))
    lmc_lmq_enable_b <= (load_lmq_entry | lmc_rd_update)
    ld_unfilled_in <= (ld_unfilled & (~ld_fill))
    ld_unfilled <= ((ld_pcx_vld_set & (~ncache_w).replicate(8)) | ld_unfilled_out)
    lmc_ld_unfilled <= ld_unfilled
    ld_sec_hit_b <= (reduce_or(lmd_sec_cmp_b) & (~dcc_asi_load_b))
    lmc_lmd_ncache_b <= (dcc_ld_miss_ctl_b43 | ld_sec_hit_b)
    tlb_pgnum_b39_b <= ((ld_inst_vld_b & tlb_pgnum_b39) & (~tlb_cam_mhit))
    stb_cam_hit_b <= (stb_cam_hit & (~(lbist_run | lmc_mbi_run)))
    stb_cam_mhit_b <= (stb_cam_mhit & (~(lbist_run | lmc_mbi_run)))
    stb_ld_part_raw_b <= (stb_ld_part_raw & (~(lbist_run | lmc_mbi_run)))
    ld_full_raw_w <= (stb_cam_hit_w & (~ld_part_raw_w))
    ld_part_raw_w <= (((stb_ld_part_raw_w | stb_cam_mhit_w) | tlb_pgnum_b39_w) | (ldbl_w & stb_cam_hit_w))
    ld_rawp_disabled_asi_b <= ((dcc_asi_load_b & (~dcc_lsu_asi_rd_b)) & ld_inst_vld_b)
    ld_rawp_disabled_in <= ((ld_rawp_disabled & (~sbc_rawp_rst)) & (~sbs_all_commited))
    ld_rawp_disabled_set <= (((ld_rawp_disabled_asi_w | ld_part_raw_w) & (~flush_w)).replicate(8) & thread_w)
    ld_rawp_disabled <= (ld_rawp_disabled_set | ld_rawp_disabled_out)
    ldd_vld_in <= ((load_lmq_entry & dcc_ld_miss_ldd.replicate(8)) | ((~load_lmq_entry) & lmc_ldd_vld))
    lmq_vld_enable_b <= (dcc_ld_miss_b & ld_inst_vld_b)
    lmq_vld_cancel_b <= ((dcc_asi_load_b & (~dcc_asi_iomap_b)) | dcc_atomic_b)
    lmq_vld_cancel_w <= (lmq_vld_cancel_w_pre | ld_full_raw_w)
    lmq_vld_enable_w <= ((lmq_vld_enable_w_pre | ld_part_raw_w) & (~lmq_vld_cancel_w))
    ld_pcx_vld_rst <= ((ld_pcx_commit | kill_pcx_ld_req) & (~(bld_hold | perr_inv)))
    ld_pcx_vld_in <= ((~ld_pcx_vld_rst) & ld_pcx_vld)
    ld_pcx_vld <= (ld_pcx_vld_set | ld_pcx_vld_out)
    ld_asi_vld_set_b <= ((dcc_asi_load_b & (~dcc_asi_iomap_b)) & (~dcc_lsu_asi_rd_b))
    ld_asi_vld_in <= ((~ld_asi_vld_rst) & ld_asi_vld)
    ld_asi_vld <= (ld_asi_vld_set | ld_asi_vld_out)
    early_ld_cancel_w <= (((ld_full_raw_w | ld_part_raw_w) | flush_w) | perror_w)
    ld_pcx_rq_vld <= (((ld_pcx_vld & (~ld_rawp_disabled)) & (~(early_ld_b_sel_p4.replicate(8) & thread_w))) & (~(block_ldd_req.replicate(8) & lmc_ldd_vld)))
    ld_asi_rq_vld <= ((ld_asi_vld & (~ld_rawp_disabled)) & (~((lmd_asi_ld & lmd_asi_indet) & asi_indet_block.replicate(8))))
    ld_rq_vld <= (ld_pcx_rq_vld | ld_asi_rq_vld)
    lmc_ld_rq_p3 <= reduce_or(ld_rq_vld)
    load_miss_w <= (((ld_inst_unflushed_w | (ld_inst_vld_w & (~flush_w))).replicate(8) & thread_w) & (ld_pcx_vld | ld_asi_vld))
    lmc_pcx_rq_vld <= reduce_or((ld_rq_sel & ld_pcx_rq_vld))
    lmc_asi_rq_vld <= reduce_or((ld_rq_sel & ld_asi_rq_vld))
    ld_pcx_rq_sel <= ((ld_rq_sel & ld_pcx_rq_vld) & (~pic_no_load_p3).replicate(8))
    ld_asi_rq_sel <= ((ld_rq_sel & ld_asi_rq_vld) & (~(pic_no_load_p3 | pic_asi_busy)).replicate(8))
    ld_pcx_sel_p3 <= reduce_or(ld_pcx_rq_sel)
    ld_asi_sel_p3 <= reduce_or(ld_asi_rq_sel)
    ld_early_rq_sel <= ((~((ld_pcx_sel_p3 | ld_asi_sel_p3) | pic_casa_squash_req)).replicate(8) & thread_b)
    ld_all_rq_sel <= (((ld_pcx_rq_sel | ld_asi_rq_sel) | ld_early_rq_sel) | st_atom_p4_dec)
    ld_pcx_commit <= ld_pcx_rq_sel
    ld_asi_vld_rst <= ld_asi_rq_sel
    ldd_count_p1 <= (ldd_count + lit(1, width: 4)).resize(4)
    ldd_count_m1 <= (ldd_count - lit(1, width: 4))
    inc_ldd_count_pre <= reduce_or(((ld_pcx_rq_sel & lmc_ldd_vld) & (~perr_inv)))
    dec_ldd_count <= cic_oddrd_e
    _ldd_count_in_7 = (((inc_ldd_count & (~dec_ldd_count)).replicate(4) & ldd_count_p1) | ((dec_ldd_count & (~inc_ldd_count)).replicate(4) & ldd_count_m1))
    ldd_count_in <= (_ldd_count_in_7 | ((~(inc_ldd_count ^ dec_ldd_count)).replicate(4) & ldd_count))
    block_ldd_req <= (((ldd_count[3..2] == lit(3, width: 2)) & (ldd_count[1] | (ldd_count[0] & inc_ldd_count))) | cpq_stall)
    lmc_ld_no_req_p4 <= (early_ld_b_sel_p4 & early_ld_cancel_w)
    kill_pcx_ld_req <= ((early_ld_b_sel_p4 & (~early_ld_cancel_w)).replicate(8) & thread_w)
    lmc_ld_vld_p4 <= ((casa_ld_to_pcx | ld_pcx_sel_p4) | (early_ld_b_sel_p4 & (~early_ld_cancel_w)))
    lmc_pcx_sel_p4 <= ld_all_sel_p4
    casa_bypass_d <= st_atom_p3_3_3
    casa_bypass_e <= st_atom_p4[3]
    asi_indet_sel <= reduce_or((ld_asi_vld_rst & lmd_asi_indet))
    _asi_indet_retire_8 = (((lmc_lmq0_byp_sel_1_1 & lmd_asi_indet[0]) | (lmc_lmq1_byp_sel_1_1 & lmd_asi_indet[1])) | (lmc_lmq2_byp_sel_1_1 & lmd_asi_indet[2]))
    _asi_indet_retire_9 = ((_asi_indet_retire_8 | (lmc_lmq3_byp_sel_1_1 & lmd_asi_indet[3])) | (lmc_lmq4_byp_sel_1_1 & lmd_asi_indet[4]))
    _asi_indet_retire_10 = ((_asi_indet_retire_9 | (lmc_lmq5_byp_sel_1_1 & lmd_asi_indet[5])) | (lmc_lmq6_byp_sel_1_1 & lmd_asi_indet[6]))
    asi_indet_retire <= (_asi_indet_retire_10 | (lmc_lmq7_byp_sel_1_1 & lmd_asi_indet[7]))
    lmc_asi_indet_retire <= asi_indet_retire
    asi_indet_in <= (asi_indet_sel | (asi_indet_block & (~asi_indet_retire)))
    ld_inst_nopref_b <= (ld_inst_vld_b & (~pref_inst_b))
    ld_inst_unflushed_w <= (ld_inst_nopref_w & (~flush_w))
    lmc_ld_inst_w <= ld_inst_unflushed_w
    ld_raw_bypass_w <= (((ld_inst_unflushed_w & ld_full_raw_w) & (~stb_cam_mhit_w)) & (~ldbl_w))
    lmc_full_raw_w <= ld_raw_bypass_w
    ldbyp_vld_en <= ((~ldbyp_rst) & (lmq_bypass_vld | ldbyp_vld))
    ld_bypass_ok_d <= (((~dec_ld_inst_d) & (~cic_div_stall_d)) & (~casa_bypass_d))
    byp_cnt_rst <= reduce_and(((~ldbyp_vld) | lmc_thrd_byp_sel_e))
    byp_cnt_in <= ((~byp_cnt_rst).replicate(3) & mux(lmc_ld_stall, byp_cnt, (byp_cnt + lit(1, width: 3)).resize(3)))
    lmc_ld_stall <= reduce_and(byp_cnt)
    ld_bypass_e <= (ld_bypass_ok_e & cic_cpq_ld_rdy_)
    byp_vld_e <= reduce_or(lmc_thrd_byp_sel_e)
    ldbyp_rst <= lmc_thrd_byp_sel_e
    thrd_byp_sel_e <= (lmc_thrd_byp_sel_e | st_atom_p4_dec)
    lmc_thrd_byp_sel_m <= thrd_byp_sel_m
    lmc_asi_bypass_m <= reduce_or((thrd_byp_sel_m & lmd_asi_ld))
    bld_inst_w <= ((blk_inst_w & ld_inst_unflushed_w).replicate(8) & thread_w)
    bld_pending <= (bld_inst_w | bld_pend_hold)
    bld_pending_in <= (bld_pending & (~bld_reset))
    _bld_addr54_p3_11 = (((ld_pcx_rq_sel[0].replicate(2) & bld_cnt0) | (ld_pcx_rq_sel[1].replicate(2) & bld_cnt1)) | (ld_pcx_rq_sel[2].replicate(2) & bld_cnt2))
    _bld_addr54_p3_12 = ((_bld_addr54_p3_11 | (ld_pcx_rq_sel[3].replicate(2) & bld_cnt3)) | (ld_pcx_rq_sel[4].replicate(2) & bld_cnt4))
    _bld_addr54_p3_13 = ((_bld_addr54_p3_12 | (ld_pcx_rq_sel[5].replicate(2) & bld_cnt5)) | (ld_pcx_rq_sel[6].replicate(2) & bld_cnt6))
    bld_addr54_p3 <= (_bld_addr54_p3_13 | (ld_pcx_rq_sel[7].replicate(2) & bld_cnt7))
    bld_req_p3 <= reduce_or((ld_pcx_rq_sel & bld_pending))
    lmc_bld_req_ <= (~lmc_bld_req)
    bld_cnt0_in <= (bld_cnt0 + cat(lit(0, width: 1), inc_bld0_cnt)).resize(2)
    inc_bld0_cnt <= ((ld_pcx_rq_sel[0] & (~perr_inv[0])) & bld_pending[0])
    bld_cnt1_in <= (bld_cnt1 + cat(lit(0, width: 1), inc_bld1_cnt)).resize(2)
    inc_bld1_cnt <= ((ld_pcx_rq_sel[1] & (~perr_inv[1])) & bld_pending[1])
    bld_cnt2_in <= (bld_cnt2 + cat(lit(0, width: 1), inc_bld2_cnt)).resize(2)
    inc_bld2_cnt <= ((ld_pcx_rq_sel[2] & (~perr_inv[2])) & bld_pending[2])
    bld_cnt3_in <= (bld_cnt3 + cat(lit(0, width: 1), inc_bld3_cnt)).resize(2)
    inc_bld3_cnt <= ((ld_pcx_rq_sel[3] & (~perr_inv[3])) & bld_pending[3])
    bld_cnt4_in <= (bld_cnt4 + cat(lit(0, width: 1), inc_bld4_cnt)).resize(2)
    inc_bld4_cnt <= ((ld_pcx_rq_sel[4] & (~perr_inv[4])) & bld_pending[4])
    bld_cnt5_in <= (bld_cnt5 + cat(lit(0, width: 1), inc_bld5_cnt)).resize(2)
    inc_bld5_cnt <= ((ld_pcx_rq_sel[5] & (~perr_inv[5])) & bld_pending[5])
    bld_cnt6_in <= (bld_cnt6 + cat(lit(0, width: 1), inc_bld6_cnt)).resize(2)
    inc_bld6_cnt <= ((ld_pcx_rq_sel[6] & (~perr_inv[6])) & bld_pending[6])
    bld_cnt7_in <= (bld_cnt7 + cat(lit(0, width: 1), inc_bld7_cnt)).resize(2)
    inc_bld7_cnt <= ((ld_pcx_rq_sel[7] & (~perr_inv[7])) & bld_pending[7])
    lmc_rd_update <= (cic_l2fill_vld_e.replicate(8) & lmc_byp_sel_e)
    bld_annul_rst <= ((reduce_and(lmd_rd_e) & cic_l2fill_vld_e).replicate(8) & lmc_byp_sel_e)
    bld_annul_in <= ((~bld_annul_rst) & (bld_annul | bld_inst_w))
    _block_load_annul_14 = (((cpq_mx_thread_0_0 & bld_annul[0]) | (cpq_mx_thread_1_1 & bld_annul[1])) | (cpq_mx_thread_2_2 & bld_annul[2]))
    _block_load_annul_15 = ((_block_load_annul_14 | (cpq_mx_thread_3_3 & bld_annul[3])) | (cpq_mx_thread_4_4 & bld_annul[4]))
    _block_load_annul_16 = ((_block_load_annul_15 | (cpq_mx_thread_5_5 & bld_annul[5])) | (cpq_mx_thread_6_6 & bld_annul[6]))
    block_load_annul <= (_block_load_annul_16 | (cpq_mx_thread_7_7 & bld_annul[7]))
    lmc_bld_annul <= block_load_annul
    bld_miss_set <= (((bld_annul & cpq_mx_thread) & (lmd_rd_e == lit(0, width: 2)).replicate(8)) & cid_l2miss.replicate(8))
    bld_miss_in <= ((bld_miss_set | bld_miss) & (~(report_and_clear_error.replicate(8) & cpq_mx_thread)))
    bld_miss <= (bld_miss_set | bld_miss_out)
    bld_pass7 <= (reduce_or(bld_annul_rst) & (~report_and_clear_error))
    lmc_bld_last_e <= (bld_pass7_done & report_and_clear_error)
    _lmc_bld_miss_e_17 = (((cpq_mx_thread_0_0 & bld_miss[0]) | (cpq_mx_thread_1_1 & bld_miss[1])) | (cpq_mx_thread_2_2 & bld_miss[2]))
    _lmc_bld_miss_e_18 = (((_lmc_bld_miss_e_17 | (cpq_mx_thread_3_3 & bld_miss[3])) | (cpq_mx_thread_4_4 & bld_miss[4])) | (cpq_mx_thread_5_5 & bld_miss[5]))
    lmc_bld_miss_e <= ((_lmc_bld_miss_e_18 | (cpq_mx_thread_6_6 & bld_miss[6])) | (cpq_mx_thread_7_7 & bld_miss[7]))
    _pref_issued_19 = (ld_all_sel_p4 & ((ld_pcx_sel_p4 & lmd_pcx_pref) & (~(early_ld_b_sel_p4 & flush_w))).replicate(8))
    pref_issued <= (_pref_issued_19 | (thread_w & (pref_inst_w & excep_only_flush_w).replicate(8)))
    lmc_byp_data_hi <= ((cic_cpq_ld_rdy & (~lmd_fill_addr_b3_e)) & (~(cic_oddrd_e & lmd_fill_sz_b0_e)))
    lmc_byp_data_enable <= ((cic_l2fill_vld_e | byp_vld_e) | cic_ext_interrupt)
    perr_set <= ((perror_w & (~(ld_raw_bypass_w | flush_w))).replicate(8) & thread_w)
    perr_inv_in <= (perr_inv & (~ld_pcx_rq_sel))
    perr_inv <= (perr_inv_out | perr_set)
    ld_inv_p3 <= (reduce_or((ld_pcx_rq_sel & perr_inv)) | (sbc_force_inv & casa_bypass_e))
    lmc_ld_inv_p4 <= (ld_inv_p4 | (lmd_pcx_pref & lmd_ldbl))
    lsu_dcvp_err_e2 <= (cic_set_inval & ((~lmd_dc_err_e[1]) & (~lmd_dc_err_e[0])))
    lsu_dctp_err_e2 <= (cic_set_inval & ((~lmd_dc_err_e[1]) & lmd_dc_err_e[0]))
    lsu_dcmh_err_e2 <= (cic_set_inval & (lmd_dc_err_e[1] & (~lmd_dc_err_e[0])))
    lsu_dcdp_err_e2 <= (cic_set_inval & (lmd_dc_err_e[1] & lmd_dc_err_e[0]))
    lsu_dcerr_tid_g <= lmc_cpq_tid_m
    _l2_err_20 = (((cpq_mx_thread_0_0.replicate(2) & l2_err0) | (cpq_mx_thread_1_1.replicate(2) & l2_err1)) | (cpq_mx_thread_2_2.replicate(2) & l2_err2))
    _l2_err_21 = ((_l2_err_20 | (cpq_mx_thread_3_3.replicate(2) & l2_err3)) | (cpq_mx_thread_4_4.replicate(2) & l2_err4))
    _l2_err_22 = ((_l2_err_21 | (cpq_mx_thread_5_5.replicate(2) & l2_err5)) | (cpq_mx_thread_6_6.replicate(2) & l2_err6))
    l2_err <= (_l2_err_22 | (cpq_mx_thread_7_7.replicate(2) & l2_err7))
    lmc_l2_err_noup <= l2_err_new_1_1
    lmc_l2_uerr <= (((cerer_dcl2u & cid_err[1]) & (~cid_err[0])) | ((cerer_dcl2nd & cid_err[1]) & cid_err[0]))
    l2_err0_in <= mux(cpq_mx_thread_0_0, (l2_err_new & (~report_and_clear_error).replicate(2)), l2_err0)
    l2_err1_in <= mux(cpq_mx_thread_1_1, (l2_err_new & (~report_and_clear_error).replicate(2)), l2_err1)
    l2_err2_in <= mux(cpq_mx_thread_2_2, (l2_err_new & (~report_and_clear_error).replicate(2)), l2_err2)
    l2_err3_in <= mux(cpq_mx_thread_3_3, (l2_err_new & (~report_and_clear_error).replicate(2)), l2_err3)
    l2_err4_in <= mux(cpq_mx_thread_4_4, (l2_err_new & (~report_and_clear_error).replicate(2)), l2_err4)
    l2_err5_in <= mux(cpq_mx_thread_5_5, (l2_err_new & (~report_and_clear_error).replicate(2)), l2_err5)
    l2_err6_in <= mux(cpq_mx_thread_6_6, (l2_err_new & (~report_and_clear_error).replicate(2)), l2_err6)
    l2_err7_in <= mux(cpq_mx_thread_7_7, (l2_err_new & (~report_and_clear_error).replicate(2)), l2_err7)
    report_and_clear_error <= (cic_rtn_cmplt & (~block_load_annul))
    dcl2c_err <= (report_and_clear_error & ((~l2_err_new_1_1) & l2_err_new_0_0))
    dcl2u_err <= (report_and_clear_error & (l2_err_new_1_1 & (~l2_err_new_0_0)))
    dcl2nd_err <= (report_and_clear_error & (l2_err_new_1_1 & l2_err_new_0_0))
    sbdlc_err <= ((((ld_raw_bypass_w3 & stb_cecc_err) & (~stb_uecc_err)) & ceter_pscce_w3) & cerer_sbdlc)
    sbdlu_err <= (((ld_raw_bypass_w3 & stb_uecc_err) & ceter_pscce_w3) & cerer_sbdlu)
    stberr_tid <= mux(ld_raw_bypass_w3, tid_w3, sbc_st_sel_tid_p4)
    lsu_ifu_no_miss <= xinval_pend
    _rqpend_clken_23 = (((((~lsu_lsu_pmen) | ld_inst_vld_b) | ld_inst_nopref_w) | pref_inst_w) | reduce_or(ld_pcx_vld))
    rqpend_clken <= ((_rqpend_clken_23 | reduce_or(ld_asi_vld)) | reduce_or(ld_all_sel_p4))
    bist_or_diag_d <= (lmc_mbi_run | dcc_cache_diag_wr_b)
    dff_ceter_scanin <= scan_in
    dff_cerer_scanin <= dff_ceter_scanout
    dff_thread_w_scanin <= dff_cerer_scanout
    dff_flush_b_scanin <= dff_thread_w_scanout
    dff_flush_w_scanin <= dff_flush_b_scanout
    dff_inst_b_scanin <= dff_flush_w_scanout
    dff_inst_w_scanin <= dff_inst_b_scanout
    dff_l2fill_scanin <= dff_inst_w_scanout
    dff_unfilled_scanin <= dff_l2fill_scanout
    dff_stb_raw_scanin <= dff_unfilled_scanout
    dff_rawp_disable_scanin <= dff_stb_raw_scanout
    dff_ldd_vld_scanin <= dff_rawp_disable_scanout
    dff_ld_lmq_en_b_scanin <= dff_ldd_vld_scanout
    dff_ld_pcx_vld_scanin <= dff_ld_lmq_en_b_scanout
    dff_ld_asi_vld_scanin <= dff_ld_pcx_vld_scanout
    lru8_scanin <= dff_ld_asi_vld_scanout
    dff_ld_sel_scanin <= lru8_scanout
    dff_ldd_out_scanin <= dff_ld_sel_scanout
    dff_st_atom_p4_scanin <= dff_ldd_out_scanout
    dff_st_atom_p5_scanin <= dff_st_atom_p4_scanout
    dff_asi_indet_scanin <= dff_st_atom_p5_scanout
    dff_cpq_tid_scanin <= dff_asi_indet_scanout
    dff_ld_raw_w_scanin <= dff_cpq_tid_scanout
    dff_ld_raw_w2_scanin <= dff_ld_raw_w_scanout
    dff_ld_raw_w3_scanin <= dff_ld_raw_w2_scanout
    dff_ldbyp_vld_scanin <= dff_ld_raw_w3_scanout
    dff_ld_inst_e_scanin <= dff_ldbyp_vld_scanout
    dff_byp_cnt_scanin <= dff_ld_inst_e_scanout
    dff_thrd_byp_sel_m_scanin <= dff_byp_cnt_scanout
    dff_bld_pending_scanin <= dff_thrd_byp_sel_m_scanout
    dff_bld_addr_scanin <= dff_bld_pending_scanout
    dff_bld_cnt0_scanin <= dff_bld_addr_scanout
    dff_bld_cnt1_scanin <= dff_bld_cnt0_scanout
    dff_bld_cnt2_scanin <= dff_bld_cnt1_scanout
    dff_bld_cnt3_scanin <= dff_bld_cnt2_scanout
    dff_bld_cnt4_scanin <= dff_bld_cnt3_scanout
    dff_bld_cnt5_scanin <= dff_bld_cnt4_scanout
    dff_bld_cnt6_scanin <= dff_bld_cnt5_scanout
    dff_bld_cnt7_scanin <= dff_bld_cnt6_scanout
    dff_bld_bypass_scanin <= dff_bld_cnt7_scanout
    dff_bld_miss_scanin <= dff_bld_bypass_scanout
    dff_pref_issued_scanin <= dff_bld_miss_scanout
    dff_perr_scanin <= dff_pref_issued_scanout
    dff_dcerr_scanin <= dff_perr_scanout
    dff_l2errcode_scanin <= dff_dcerr_scanout
    dff_l2err_scanin <= dff_l2errcode_scanout
    dff_stberr_scanin <= dff_l2err_scanout
    dff_xinval_pend_scanin <= dff_stberr_scanout
    dff_bist_diag_scanin <= dff_xinval_pend_scanout
    spares_scanin <= dff_bist_diag_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    dff_ceter_din <= cat(sbd_st_data_b_62, ceter_pscce_in)
    ceter_pscce_reg <= dff_ceter_dout[7..0]
    st_data_w_62 <= dff_ceter_dout[8]
    dff_cerer_din <= cat(
      tlu_cerer_sbdlc, tlu_cerer_sbdlu, tlu_cerer_dcl2c, tlu_cerer_dcl2u, tlu_cerer_dcl2nd,
      tlu_cerer_l2c_socc, tlu_cerer_l2u_socu
    )
    cerer_socu <= dff_cerer_dout[0]
    cerer_socc <= dff_cerer_dout[1]
    cerer_dcl2nd <= dff_cerer_dout[2]
    cerer_dcl2u <= dff_cerer_dout[3]
    cerer_dcl2c <= dff_cerer_dout[4]
    cerer_sbdlu <= dff_cerer_dout[5]
    cerer_sbdlc <= dff_cerer_dout[6]
    thread_w <= dff_thread_w_dout
    dff_flush_w_din <= cat(flush_b, dcc_perror_b)
    perror_w <= dff_flush_w_dout[0]
    flush_w <= dff_flush_w_dout[1]
    dff_inst_b_din <= cat(dcc_ld_inst_vld_m, dcc_pref_inst_m, dcc_blk_inst_b, dcc_tid_m)
    tid_b <= dff_inst_b_dout[2..0]
    blk_inst_w <= dff_inst_b_dout[3]
    pref_inst_b <= dff_inst_b_dout[4]
    ld_inst_vld_b <= dff_inst_b_dout[5]
    dff_inst_w_din <= cat(pref_inst_b, excep_only_flush_b)
    excep_only_flush_w <= dff_inst_w_dout[0]
    pref_inst_w <= dff_inst_w_dout[1]
    ld_unfilled_out <= dff_unfilled_dout
    dff_stb_raw_din <= cat(stb_cam_hit_b, stb_cam_mhit_b, stb_ld_part_raw_b, tlb_pgnum_b39_b, dcc_ldbl_b)
    ldbl_w <= dff_stb_raw_dout[0]
    tlb_pgnum_b39_w <= dff_stb_raw_dout[1]
    stb_ld_part_raw_w <= dff_stb_raw_dout[2]
    stb_cam_mhit_w <= dff_stb_raw_dout[3]
    stb_cam_hit_w <= dff_stb_raw_dout[4]
    dff_rawp_disable_din <= cat(ld_rawp_disabled_asi_b, ld_rawp_disabled_in)
    ld_rawp_disabled_out <= dff_rawp_disable_dout[7..0]
    ld_rawp_disabled_asi_w <= dff_rawp_disable_dout[8]
    lmc_ldd_vld <= dff_ldd_vld_dout
    dff_ld_lmq_en_b_din <= cat(lmq_vld_enable_b, lmq_vld_cancel_b, lmc_lmd_ncache_b)
    ncache_w <= dff_ld_lmq_en_b_dout[0]
    lmq_vld_cancel_w_pre <= dff_ld_lmq_en_b_dout[1]
    lmq_vld_enable_w_pre <= dff_ld_lmq_en_b_dout[2]
    ld_pcx_vld_out <= dff_ld_pcx_vld_dout
    dff_ld_asi_vld_din <= cat(ld_asi_vld_set_b, ld_asi_vld_in)
    ld_asi_vld_out <= dff_ld_asi_vld_dout[7..0]
    ld_asi_vld_set_w <= dff_ld_asi_vld_dout[8]
    ld_rq_sel <= lru8_select
    dff_ld_sel_din <= cat(ld_all_rq_sel, ld_pcx_sel_p3, pic_early_ld_b_sel_p3)
    early_ld_b_sel_p4 <= dff_ld_sel_dout[0]
    ld_pcx_sel_p4 <= dff_ld_sel_dout[1]
    ld_all_sel_p4 <= dff_ld_sel_dout[9..2]
    dff_ldd_out_din <= cat(cic_cpq_stall, inc_ldd_count_pre, ldd_count_in)
    ldd_count <= dff_ldd_out_dout[3..0]
    inc_ldd_count <= dff_ldd_out_dout[4]
    cpq_stall <= dff_ldd_out_dout[5]
    st_atom_p4 <= dff_st_atom_p4_dout
    dff_st_atom_p5_din <= st_atom_p4_in_3_3
    lmc_cpq_tid_m <= dff_cpq_tid_dout
    dff_ld_raw_w_din <= cat(ld_inst_nopref_b, tid_b)
    tid_w <= dff_ld_raw_w_dout[2..0]
    ld_inst_nopref_w <= dff_ld_raw_w_dout[3]
    dff_ld_raw_w2_din <= cat(ld_raw_bypass_w, tid_w)
    tid_w2 <= dff_ld_raw_w2_dout[2..0]
    ld_raw_bypass_w2 <= dff_ld_raw_w2_dout[3]
    dff_ld_raw_w3_din <= cat(ld_raw_bypass_w2, tid_w2)
    tid_w3 <= dff_ld_raw_w3_dout[2..0]
    ld_raw_bypass_w3 <= dff_ld_raw_w3_dout[3]
    ldbyp_vld <= dff_ldbyp_vld_dout
    byp_cnt <= dff_byp_cnt_dout
    dff_thrd_byp_sel_m_din <= cat(byp_vld_e, thrd_byp_sel_e)
    thrd_byp_sel_m <= dff_thrd_byp_sel_m_dout[7..0]
    lmc_byp_vld_m <= dff_thrd_byp_sel_m_dout[8]
    bld_pend_hold <= dff_bld_pending_dout
    dff_bld_addr_din <= cat(bld_addr54_p3, bld_req_p3)
    lmc_bld_req <= dff_bld_addr_dout[0]
    lmc_bld_addr54 <= dff_bld_addr_dout[2..1]
    bld_cnt0 <= dff_bld_cnt0_dout
    bld_cnt1 <= dff_bld_cnt1_dout
    bld_cnt2 <= dff_bld_cnt2_dout
    bld_cnt3 <= dff_bld_cnt3_dout
    bld_cnt4 <= dff_bld_cnt4_dout
    bld_cnt5 <= dff_bld_cnt5_dout
    bld_cnt6 <= dff_bld_cnt6_dout
    bld_cnt7 <= dff_bld_cnt7_dout
    bld_annul <= dff_bld_bypass_dout
    dff_bld_miss_din <= cat(bld_miss_in, bld_pass7)
    bld_pass7_done <= dff_bld_miss_dout[0]
    bld_miss_out <= dff_bld_miss_dout[8..1]
    lmc_pref_issued <= dff_pref_issued_dout
    dff_perr_din <= cat(perr_inv_in, ld_inv_p3)
    ld_inv_p4 <= dff_perr_dout[0]
    perr_inv_out <= dff_perr_dout[8..1]
    dff_dcerr_din <= cat(lsu_dcvp_err_e2, lsu_dctp_err_e2, lsu_dcmh_err_e2, lsu_dcdp_err_e2)
    lsu_dcdp_err_g <= dff_dcerr_dout[0]
    lsu_dcmh_err_g <= dff_dcerr_dout[1]
    lsu_dctp_err_g <= dff_dcerr_dout[2]
    lsu_dcvp_err_g <= dff_dcerr_dout[3]
    dff_l2errcode_din <= cat(
      l2_err0_in, l2_err1_in, l2_err2_in, l2_err3_in, l2_err4_in, l2_err5_in, l2_err6_in, l2_err7_in
    )
    l2_err7 <= dff_l2errcode_dout[1..0]
    l2_err6 <= dff_l2errcode_dout[3..2]
    l2_err5 <= dff_l2errcode_dout[5..4]
    l2_err4 <= dff_l2errcode_dout[7..6]
    l2_err3 <= dff_l2errcode_dout[9..8]
    l2_err2 <= dff_l2errcode_dout[11..10]
    l2_err1 <= dff_l2errcode_dout[13..12]
    l2_err0 <= dff_l2errcode_dout[15..14]
    dff_l2err_din <= cat(dcl2c_err, dcl2u_err, dcl2nd_err)
    lsu_dcl2nd_err_g <= dff_l2err_dout[0]
    lsu_dcl2u_err_g <= dff_l2err_dout[1]
    lsu_dcl2c_err_g <= dff_l2err_dout[2]
    dff_stberr_din <= cat(sbdlc_err, sbdlu_err, stberr_tid)
    lsu_stberr_tid_g <= dff_stberr_dout[2..0]
    lsu_sbdlu_err_g <= dff_stberr_dout[3]
    lsu_sbdlc_err_g <= dff_stberr_dout[4]
    dff_xinval_pend_din <= cat(xinval_pend_in, cic_xinval_e)
    cpq_xinval_m <= dff_xinval_pend_dout[0]
    xinval_pend <= dff_xinval_pend_dout[8..1]
    dff_bist_diag_din <= cat(mbi_run, bist_or_diag_d)
    lmc_bist_or_diag_e <= dff_bist_diag_dout[0]
    lmc_mbi_run <= dff_bist_diag_dout[1]
    dff_spares_din <= cat(ld_inst_vld_b, lit(0, width: 5))
    unused <= dff_spares_dout[4..0]
    ld_inst_vld_w <= dff_spares_dout[5]
    cpq_mx_thread_0_0 <= (cid_tid == lit(0, width: 3))
    cpq_mx_thread_1_1 <= (cid_tid == lit(1, width: 3))
    cpq_mx_thread_2_2 <= (cid_tid == lit(2, width: 3))
    cpq_mx_thread_3_3 <= (cid_tid == lit(3, width: 3))
    cpq_mx_thread_4_4 <= (cid_tid == lit(4, width: 3))
    cpq_mx_thread_5_5 <= (cid_tid == lit(5, width: 3))
    cpq_mx_thread_6_6 <= (cid_tid == lit(6, width: 3))
    cpq_mx_thread_7_7 <= (cid_tid == lit(7, width: 3))
    cpq_mx_thread <= cat(
      cpq_mx_thread_7_7, cpq_mx_thread_6_6, cpq_mx_thread_5_5, cpq_mx_thread_4_4, cpq_mx_thread_3_3,
      cpq_mx_thread_2_2, cpq_mx_thread_1_1, cpq_mx_thread_0_0
    )
    ceter_pscce_in_0_0 <= mux((dcc_ceter_wr_w & thread_w[0]), st_data_w_62, ceter_pscce_reg[0])
    ceter_pscce_in_1_1 <= mux((dcc_ceter_wr_w & thread_w[1]), st_data_w_62, ceter_pscce_reg[1])
    ceter_pscce_in_2_2 <= mux((dcc_ceter_wr_w & thread_w[2]), st_data_w_62, ceter_pscce_reg[2])
    ceter_pscce_in_3_3 <= mux((dcc_ceter_wr_w & thread_w[3]), st_data_w_62, ceter_pscce_reg[3])
    ceter_pscce_in_4_4 <= mux((dcc_ceter_wr_w & thread_w[4]), st_data_w_62, ceter_pscce_reg[4])
    ceter_pscce_in_5_5 <= mux((dcc_ceter_wr_w & thread_w[5]), st_data_w_62, ceter_pscce_reg[5])
    ceter_pscce_in_6_6 <= mux((dcc_ceter_wr_w & thread_w[6]), st_data_w_62, ceter_pscce_reg[6])
    ceter_pscce_in_7_7 <= mux((dcc_ceter_wr_w & thread_w[7]), st_data_w_62, ceter_pscce_reg[7])
    ceter_pscce_in <= cat(
      ceter_pscce_in_7_7, ceter_pscce_in_6_6, ceter_pscce_in_5_5, ceter_pscce_in_4_4,
      ceter_pscce_in_3_3, ceter_pscce_in_2_2, ceter_pscce_in_1_1, ceter_pscce_in_0_0
    )
    thread_b_0_0 <= (((~tid_b[2]) & (~tid_b[1])) & (~tid_b[0]))
    thread_b_1_1 <= (((~tid_b[2]) & (~tid_b[1])) & tid_b[0])
    thread_b_2_2 <= (((~tid_b[2]) & tid_b[1]) & (~tid_b[0]))
    thread_b_3_3 <= (((~tid_b[2]) & tid_b[1]) & tid_b[0])
    thread_b_4_4 <= ((tid_b[2] & (~tid_b[1])) & (~tid_b[0]))
    thread_b_5_5 <= ((tid_b[2] & (~tid_b[1])) & tid_b[0])
    thread_b_6_6 <= ((tid_b[2] & tid_b[1]) & (~tid_b[0]))
    thread_b_7_7 <= ((tid_b[2] & tid_b[1]) & tid_b[0])
    thread_b <= cat(
      thread_b_7_7, thread_b_6_6, thread_b_5_5, thread_b_4_4, thread_b_3_3, thread_b_2_2,
      thread_b_1_1, thread_b_0_0
    )
    ld_fill_0_0 <= (l2fill_vld_m & (lmc_cpq_tid_m == lit(0, width: 3)))
    ld_fill_1_1 <= (l2fill_vld_m & (lmc_cpq_tid_m == lit(1, width: 3)))
    ld_fill_2_2 <= (l2fill_vld_m & (lmc_cpq_tid_m == lit(2, width: 3)))
    ld_fill_3_3 <= (l2fill_vld_m & (lmc_cpq_tid_m == lit(3, width: 3)))
    ld_fill_4_4 <= (l2fill_vld_m & (lmc_cpq_tid_m == lit(4, width: 3)))
    ld_fill_5_5 <= (l2fill_vld_m & (lmc_cpq_tid_m == lit(5, width: 3)))
    ld_fill_6_6 <= (l2fill_vld_m & (lmc_cpq_tid_m == lit(6, width: 3)))
    ld_fill_7_7 <= (l2fill_vld_m & (lmc_cpq_tid_m == lit(7, width: 3)))
    ld_fill <= cat(
      ld_fill_7_7, ld_fill_6_6, ld_fill_5_5, ld_fill_4_4, ld_fill_3_3, ld_fill_2_2, ld_fill_1_1,
      ld_fill_0_0
    )
    ld_pcx_vld_set_0_0 <= ((lmq_vld_enable_w & (~flush_w)) & thread_w[0])
    ld_pcx_vld_set_1_1 <= ((lmq_vld_enable_w & (~flush_w)) & thread_w[1])
    ld_pcx_vld_set_2_2 <= ((lmq_vld_enable_w & (~flush_w)) & thread_w[2])
    ld_pcx_vld_set_3_3 <= ((lmq_vld_enable_w & (~flush_w)) & thread_w[3])
    ld_pcx_vld_set_4_4 <= ((lmq_vld_enable_w & (~flush_w)) & thread_w[4])
    ld_pcx_vld_set_5_5 <= ((lmq_vld_enable_w & (~flush_w)) & thread_w[5])
    ld_pcx_vld_set_6_6 <= ((lmq_vld_enable_w & (~flush_w)) & thread_w[6])
    ld_pcx_vld_set_7_7 <= ((lmq_vld_enable_w & (~flush_w)) & thread_w[7])
    ld_pcx_vld_set <= cat(
      ld_pcx_vld_set_7_7, ld_pcx_vld_set_6_6, ld_pcx_vld_set_5_5, ld_pcx_vld_set_4_4,
      ld_pcx_vld_set_3_3, ld_pcx_vld_set_2_2, ld_pcx_vld_set_1_1, ld_pcx_vld_set_0_0
    )
    ld_asi_vld_set_0_0 <= ((ld_asi_vld_set_w & (~flush_w)) & thread_w[0])
    ld_asi_vld_set_1_1 <= ((ld_asi_vld_set_w & (~flush_w)) & thread_w[1])
    ld_asi_vld_set_2_2 <= ((ld_asi_vld_set_w & (~flush_w)) & thread_w[2])
    ld_asi_vld_set_3_3 <= ((ld_asi_vld_set_w & (~flush_w)) & thread_w[3])
    ld_asi_vld_set_4_4 <= ((ld_asi_vld_set_w & (~flush_w)) & thread_w[4])
    ld_asi_vld_set_5_5 <= ((ld_asi_vld_set_w & (~flush_w)) & thread_w[5])
    ld_asi_vld_set_6_6 <= ((ld_asi_vld_set_w & (~flush_w)) & thread_w[6])
    ld_asi_vld_set_7_7 <= ((ld_asi_vld_set_w & (~flush_w)) & thread_w[7])
    ld_asi_vld_set <= cat(
      ld_asi_vld_set_7_7, ld_asi_vld_set_6_6, ld_asi_vld_set_5_5, ld_asi_vld_set_4_4,
      ld_asi_vld_set_3_3, ld_asi_vld_set_2_2, ld_asi_vld_set_1_1, ld_asi_vld_set_0_0
    )
    lmc_ld_tid_0_0 <= (((lmc_pcx_sel_p4[7] | lmc_pcx_sel_p4[5]) | lmc_pcx_sel_p4[3]) | lmc_pcx_sel_p4[1])
    lmc_ld_tid_1_1 <= (((lmc_pcx_sel_p4[7] | lmc_pcx_sel_p4[6]) | lmc_pcx_sel_p4[3]) | lmc_pcx_sel_p4[2])
    lmc_ld_tid_2_2 <= (((lmc_pcx_sel_p4[7] | lmc_pcx_sel_p4[6]) | lmc_pcx_sel_p4[5]) | lmc_pcx_sel_p4[4])
    lmc_ld_tid <= cat(lmc_ld_tid_2_2, lmc_ld_tid_1_1, lmc_ld_tid_0_0)
    st_atom_p3_0_0 <= (((sbc_st_atom_p3[7] | sbc_st_atom_p3[5]) | sbc_st_atom_p3[3]) | sbc_st_atom_p3[1])
    st_atom_p3_1_1 <= (((sbc_st_atom_p3[7] | sbc_st_atom_p3[6]) | sbc_st_atom_p3[3]) | sbc_st_atom_p3[2])
    st_atom_p3_2_2 <= (((sbc_st_atom_p3[7] | sbc_st_atom_p3[6]) | sbc_st_atom_p3[5]) | sbc_st_atom_p3[4])
    st_atom_p3_3_3 <= reduce_or(sbc_st_atom_p3)
    st_atom_p3 <= cat(st_atom_p3_3_3, st_atom_p3_2_2, st_atom_p3_1_1, st_atom_p3_0_0)
    st_atom_p4_in_2_0 <= st_atom_p4[2..0]
    st_atom_p4_in_3_3 <= (st_atom_p4[3] & sbc_kill_store_p4_)
    st_atom_p4_in <= cat(st_atom_p4_in_3_3, st_atom_p4_in_2_0)
    st_atom_p4_dec_0_0 <= (((st_atom_p4[3] & (~st_atom_p4[2])) & (~st_atom_p4[1])) & (~st_atom_p4[0]))
    st_atom_p4_dec_1_1 <= (((st_atom_p4[3] & (~st_atom_p4[2])) & (~st_atom_p4[1])) & st_atom_p4[0])
    st_atom_p4_dec_2_2 <= (((st_atom_p4[3] & (~st_atom_p4[2])) & st_atom_p4[1]) & (~st_atom_p4[0]))
    st_atom_p4_dec_3_3 <= (((st_atom_p4[3] & (~st_atom_p4[2])) & st_atom_p4[1]) & st_atom_p4[0])
    st_atom_p4_dec_4_4 <= (((st_atom_p4[3] & st_atom_p4[2]) & (~st_atom_p4[1])) & (~st_atom_p4[0]))
    st_atom_p4_dec_5_5 <= (((st_atom_p4[3] & st_atom_p4[2]) & (~st_atom_p4[1])) & st_atom_p4[0])
    st_atom_p4_dec_6_6 <= (((st_atom_p4[3] & st_atom_p4[2]) & st_atom_p4[1]) & (~st_atom_p4[0]))
    st_atom_p4_dec_7_7 <= (((st_atom_p4[3] & st_atom_p4[2]) & st_atom_p4[1]) & st_atom_p4[0])
    st_atom_p4_dec <= cat(
      st_atom_p4_dec_7_7, st_atom_p4_dec_6_6, st_atom_p4_dec_5_5, st_atom_p4_dec_4_4,
      st_atom_p4_dec_3_3, st_atom_p4_dec_2_2, st_atom_p4_dec_1_1, st_atom_p4_dec_0_0
    )
    lmc_byp_sel_e_0_0 <= ((cpq_mx_thread_0_0 & cic_cpq_ld_rdy) | lmc_thrd_byp_sel_e_0_0)
    lmc_byp_sel_e_1_1 <= ((cpq_mx_thread_1_1 & cic_cpq_ld_rdy) | lmc_thrd_byp_sel_e_1_1)
    lmc_byp_sel_e_2_2 <= ((cpq_mx_thread_2_2 & cic_cpq_ld_rdy) | lmc_thrd_byp_sel_e_2_2)
    lmc_byp_sel_e_3_3 <= ((cpq_mx_thread_3_3 & cic_cpq_ld_rdy) | lmc_thrd_byp_sel_e_3_3)
    lmc_byp_sel_e_4_4 <= ((cpq_mx_thread_4_4 & cic_cpq_ld_rdy) | lmc_thrd_byp_sel_e_4_4)
    lmc_byp_sel_e_5_5 <= ((cpq_mx_thread_5_5 & cic_cpq_ld_rdy) | lmc_thrd_byp_sel_e_5_5)
    lmc_byp_sel_e_6_6 <= ((cpq_mx_thread_6_6 & cic_cpq_ld_rdy) | lmc_thrd_byp_sel_e_6_6)
    lmc_byp_sel_e_7_7 <= ((cpq_mx_thread_7_7 & cic_cpq_ld_rdy) | lmc_thrd_byp_sel_e_7_7)
    lmc_byp_sel_e <= cat(
      lmc_byp_sel_e_7_7, lmc_byp_sel_e_6_6, lmc_byp_sel_e_5_5, lmc_byp_sel_e_4_4, lmc_byp_sel_e_3_3,
      lmc_byp_sel_e_2_2, lmc_byp_sel_e_1_1, lmc_byp_sel_e_0_0
    )
    thread_w3_0_0 <= (((~tid_w3[2]) & (~tid_w3[1])) & (~tid_w3[0]))
    thread_w3_1_1 <= (((~tid_w3[2]) & (~tid_w3[1])) & tid_w3[0])
    thread_w3_2_2 <= (((~tid_w3[2]) & tid_w3[1]) & (~tid_w3[0]))
    thread_w3_3_3 <= (((~tid_w3[2]) & tid_w3[1]) & tid_w3[0])
    thread_w3_4_4 <= ((tid_w3[2] & (~tid_w3[1])) & (~tid_w3[0]))
    thread_w3_5_5 <= ((tid_w3[2] & (~tid_w3[1])) & tid_w3[0])
    thread_w3_6_6 <= ((tid_w3[2] & tid_w3[1]) & (~tid_w3[0]))
    thread_w3_7_7 <= ((tid_w3[2] & tid_w3[1]) & tid_w3[0])
    thread_w3 <= cat(
      thread_w3_7_7, thread_w3_6_6, thread_w3_5_5, thread_w3_4_4, thread_w3_3_3, thread_w3_2_2,
      thread_w3_1_1, thread_w3_0_0
    )
    lmc_lmq0_byp_sel_0_0 <= (((dcc_casa_inst_b & thread_b_0_0) & (~(dcc_sync_pipe_w & thread_w[0]))) & (~local_flush_b))
    lmc_lmq0_byp_sel_1_1 <= ((dcc_asi_rtn_vld[0] & dcc_asi_rtn_rd) & (~dcc_asi_rtn_excp))
    lmc_lmq0_byp_sel_2_2 <= ((ld_raw_bypass_w3 & (~(sbdlc_err | sbdlu_err))) & thread_w3_0_0)
    lmc_lmq0_byp_sel_3_3 <= ((dcc_lsu_asi_sel_w & thread_w[0]) & (~flush_w))
    lmc_lmq0_byp_sel_4_4 <= (dcc_stb_diag_sel_w3 & thread_w3_0_0)
    lmc_lmq0_byp_sel <= cat(
      lmc_lmq0_byp_sel_4_4, lmc_lmq0_byp_sel_3_3, lmc_lmq0_byp_sel_2_2, lmc_lmq0_byp_sel_1_1,
      lmc_lmq0_byp_sel_0_0
    )
    lmc_lmq1_byp_sel_0_0 <= (((dcc_casa_inst_b & thread_b_1_1) & (~(dcc_sync_pipe_w & thread_w[1]))) & (~local_flush_b))
    lmc_lmq1_byp_sel_1_1 <= ((dcc_asi_rtn_vld[1] & dcc_asi_rtn_rd) & (~dcc_asi_rtn_excp))
    lmc_lmq1_byp_sel_2_2 <= ((ld_raw_bypass_w3 & (~(sbdlc_err | sbdlu_err))) & thread_w3_1_1)
    lmc_lmq1_byp_sel_3_3 <= ((dcc_lsu_asi_sel_w & thread_w[1]) & (~flush_w))
    lmc_lmq1_byp_sel_4_4 <= (dcc_stb_diag_sel_w3 & thread_w3_1_1)
    lmc_lmq1_byp_sel <= cat(
      lmc_lmq1_byp_sel_4_4, lmc_lmq1_byp_sel_3_3, lmc_lmq1_byp_sel_2_2, lmc_lmq1_byp_sel_1_1,
      lmc_lmq1_byp_sel_0_0
    )
    lmc_lmq2_byp_sel_0_0 <= (((dcc_casa_inst_b & thread_b_2_2) & (~(dcc_sync_pipe_w & thread_w[2]))) & (~local_flush_b))
    lmc_lmq2_byp_sel_1_1 <= ((dcc_asi_rtn_vld[2] & dcc_asi_rtn_rd) & (~dcc_asi_rtn_excp))
    lmc_lmq2_byp_sel_2_2 <= ((ld_raw_bypass_w3 & (~(sbdlc_err | sbdlu_err))) & thread_w3_2_2)
    lmc_lmq2_byp_sel_3_3 <= ((dcc_lsu_asi_sel_w & thread_w[2]) & (~flush_w))
    lmc_lmq2_byp_sel_4_4 <= (dcc_stb_diag_sel_w3 & thread_w3_2_2)
    lmc_lmq2_byp_sel <= cat(
      lmc_lmq2_byp_sel_4_4, lmc_lmq2_byp_sel_3_3, lmc_lmq2_byp_sel_2_2, lmc_lmq2_byp_sel_1_1,
      lmc_lmq2_byp_sel_0_0
    )
    lmc_lmq3_byp_sel_0_0 <= (((dcc_casa_inst_b & thread_b_3_3) & (~(dcc_sync_pipe_w & thread_w[3]))) & (~local_flush_b))
    lmc_lmq3_byp_sel_1_1 <= ((dcc_asi_rtn_vld[3] & dcc_asi_rtn_rd) & (~dcc_asi_rtn_excp))
    lmc_lmq3_byp_sel_2_2 <= ((ld_raw_bypass_w3 & (~(sbdlc_err | sbdlu_err))) & thread_w3_3_3)
    lmc_lmq3_byp_sel_3_3 <= ((dcc_lsu_asi_sel_w & thread_w[3]) & (~flush_w))
    lmc_lmq3_byp_sel_4_4 <= (dcc_stb_diag_sel_w3 & thread_w3_3_3)
    lmc_lmq3_byp_sel <= cat(
      lmc_lmq3_byp_sel_4_4, lmc_lmq3_byp_sel_3_3, lmc_lmq3_byp_sel_2_2, lmc_lmq3_byp_sel_1_1,
      lmc_lmq3_byp_sel_0_0
    )
    lmc_lmq4_byp_sel_0_0 <= (((dcc_casa_inst_b & thread_b_4_4) & (~(dcc_sync_pipe_w & thread_w[4]))) & (~local_flush_b))
    lmc_lmq4_byp_sel_1_1 <= ((dcc_asi_rtn_vld[4] & dcc_asi_rtn_rd) & (~dcc_asi_rtn_excp))
    lmc_lmq4_byp_sel_2_2 <= ((ld_raw_bypass_w3 & (~(sbdlc_err | sbdlu_err))) & thread_w3_4_4)
    lmc_lmq4_byp_sel_3_3 <= ((dcc_lsu_asi_sel_w & thread_w[4]) & (~flush_w))
    lmc_lmq4_byp_sel_4_4 <= (dcc_stb_diag_sel_w3 & thread_w3_4_4)
    lmc_lmq4_byp_sel <= cat(
      lmc_lmq4_byp_sel_4_4, lmc_lmq4_byp_sel_3_3, lmc_lmq4_byp_sel_2_2, lmc_lmq4_byp_sel_1_1,
      lmc_lmq4_byp_sel_0_0
    )
    lmc_lmq5_byp_sel_0_0 <= (((dcc_casa_inst_b & thread_b_5_5) & (~(dcc_sync_pipe_w & thread_w[5]))) & (~local_flush_b))
    lmc_lmq5_byp_sel_1_1 <= ((dcc_asi_rtn_vld[5] & dcc_asi_rtn_rd) & (~dcc_asi_rtn_excp))
    lmc_lmq5_byp_sel_2_2 <= ((ld_raw_bypass_w3 & (~(sbdlc_err | sbdlu_err))) & thread_w3_5_5)
    lmc_lmq5_byp_sel_3_3 <= ((dcc_lsu_asi_sel_w & thread_w[5]) & (~flush_w))
    lmc_lmq5_byp_sel_4_4 <= (dcc_stb_diag_sel_w3 & thread_w3_5_5)
    lmc_lmq5_byp_sel <= cat(
      lmc_lmq5_byp_sel_4_4, lmc_lmq5_byp_sel_3_3, lmc_lmq5_byp_sel_2_2, lmc_lmq5_byp_sel_1_1,
      lmc_lmq5_byp_sel_0_0
    )
    lmc_lmq6_byp_sel_0_0 <= (((dcc_casa_inst_b & thread_b_6_6) & (~(dcc_sync_pipe_w & thread_w[6]))) & (~local_flush_b))
    lmc_lmq6_byp_sel_1_1 <= ((dcc_asi_rtn_vld[6] & dcc_asi_rtn_rd) & (~dcc_asi_rtn_excp))
    lmc_lmq6_byp_sel_2_2 <= ((ld_raw_bypass_w3 & (~(sbdlc_err | sbdlu_err))) & thread_w3_6_6)
    lmc_lmq6_byp_sel_3_3 <= ((dcc_lsu_asi_sel_w & thread_w[6]) & (~flush_w))
    lmc_lmq6_byp_sel_4_4 <= (dcc_stb_diag_sel_w3 & thread_w3_6_6)
    lmc_lmq6_byp_sel <= cat(
      lmc_lmq6_byp_sel_4_4, lmc_lmq6_byp_sel_3_3, lmc_lmq6_byp_sel_2_2, lmc_lmq6_byp_sel_1_1,
      lmc_lmq6_byp_sel_0_0
    )
    lmc_lmq7_byp_sel_0_0 <= (((dcc_casa_inst_b & thread_b_7_7) & (~(dcc_sync_pipe_w & thread_w[7]))) & (~local_flush_b))
    lmc_lmq7_byp_sel_1_1 <= ((dcc_asi_rtn_vld[7] & dcc_asi_rtn_rd) & (~dcc_asi_rtn_excp))
    lmc_lmq7_byp_sel_2_2 <= ((ld_raw_bypass_w3 & (~(sbdlc_err | sbdlu_err))) & thread_w3_7_7)
    lmc_lmq7_byp_sel_3_3 <= ((dcc_lsu_asi_sel_w & thread_w[7]) & (~flush_w))
    lmc_lmq7_byp_sel_4_4 <= (dcc_stb_diag_sel_w3 & thread_w3_7_7)
    lmc_lmq7_byp_sel <= cat(
      lmc_lmq7_byp_sel_4_4, lmc_lmq7_byp_sel_3_3, lmc_lmq7_byp_sel_2_2, lmc_lmq7_byp_sel_1_1,
      lmc_lmq7_byp_sel_0_0
    )
    lmc_lmq_bypass_en_0_0 <= reduce_or(lmc_lmq0_byp_sel)
    lmc_lmq_bypass_en_1_1 <= reduce_or(lmc_lmq1_byp_sel)
    lmc_lmq_bypass_en_2_2 <= reduce_or(lmc_lmq2_byp_sel)
    lmc_lmq_bypass_en_3_3 <= reduce_or(lmc_lmq3_byp_sel)
    lmc_lmq_bypass_en_4_4 <= reduce_or(lmc_lmq4_byp_sel)
    lmc_lmq_bypass_en_5_5 <= reduce_or(lmc_lmq5_byp_sel)
    lmc_lmq_bypass_en_6_6 <= reduce_or(lmc_lmq6_byp_sel)
    lmc_lmq_bypass_en_7_7 <= reduce_or(lmc_lmq7_byp_sel)
    lmc_lmq_bypass_en <= cat(
      lmc_lmq_bypass_en_7_7, lmc_lmq_bypass_en_6_6, lmc_lmq_bypass_en_5_5, lmc_lmq_bypass_en_4_4,
      lmc_lmq_bypass_en_3_3, lmc_lmq_bypass_en_2_2, lmc_lmq_bypass_en_1_1, lmc_lmq_bypass_en_0_0
    )
    lmq_bypass_vld_0_0 <= reduce_or(cat(lmc_lmq0_byp_sel_4_4, lmc_lmq0_byp_sel_3_3, lmc_lmq0_byp_sel_2_2, lmc_lmq0_byp_sel_1_1))
    lmq_bypass_vld_1_1 <= reduce_or(cat(lmc_lmq1_byp_sel_4_4, lmc_lmq1_byp_sel_3_3, lmc_lmq1_byp_sel_2_2, lmc_lmq1_byp_sel_1_1))
    lmq_bypass_vld_2_2 <= reduce_or(cat(lmc_lmq2_byp_sel_4_4, lmc_lmq2_byp_sel_3_3, lmc_lmq2_byp_sel_2_2, lmc_lmq2_byp_sel_1_1))
    lmq_bypass_vld_3_3 <= reduce_or(cat(lmc_lmq3_byp_sel_4_4, lmc_lmq3_byp_sel_3_3, lmc_lmq3_byp_sel_2_2, lmc_lmq3_byp_sel_1_1))
    lmq_bypass_vld_4_4 <= reduce_or(cat(lmc_lmq4_byp_sel_4_4, lmc_lmq4_byp_sel_3_3, lmc_lmq4_byp_sel_2_2, lmc_lmq4_byp_sel_1_1))
    lmq_bypass_vld_5_5 <= reduce_or(cat(lmc_lmq5_byp_sel_4_4, lmc_lmq5_byp_sel_3_3, lmc_lmq5_byp_sel_2_2, lmc_lmq5_byp_sel_1_1))
    lmq_bypass_vld_6_6 <= reduce_or(cat(lmc_lmq6_byp_sel_4_4, lmc_lmq6_byp_sel_3_3, lmc_lmq6_byp_sel_2_2, lmc_lmq6_byp_sel_1_1))
    lmq_bypass_vld_7_7 <= reduce_or(cat(lmc_lmq7_byp_sel_4_4, lmc_lmq7_byp_sel_3_3, lmc_lmq7_byp_sel_2_2, lmc_lmq7_byp_sel_1_1))
    lmq_bypass_vld <= cat(
      lmq_bypass_vld_7_7, lmq_bypass_vld_6_6, lmq_bypass_vld_5_5, lmq_bypass_vld_4_4,
      lmq_bypass_vld_3_3, lmq_bypass_vld_2_2, lmq_bypass_vld_1_1, lmq_bypass_vld_0_0
    )
    lmc_thrd_byp_sel_e_0_0 <= (ldbyp_vld[0] & ld_bypass_e)
    lmc_thrd_byp_sel_e_1_1 <= ((ldbyp_vld[1] & (~ldbyp_vld[0])) & ld_bypass_e)
    lmc_thrd_byp_sel_e_2_2 <= ((ldbyp_vld[2] & (~reduce_or(ldbyp_vld[1..0]))) & ld_bypass_e)
    lmc_thrd_byp_sel_e_3_3 <= ((ldbyp_vld[3] & (~reduce_or(ldbyp_vld[2..0]))) & ld_bypass_e)
    lmc_thrd_byp_sel_e_4_4 <= ((ldbyp_vld[4] & (~reduce_or(ldbyp_vld[3..0]))) & ld_bypass_e)
    lmc_thrd_byp_sel_e_5_5 <= ((ldbyp_vld[5] & (~reduce_or(ldbyp_vld[4..0]))) & ld_bypass_e)
    lmc_thrd_byp_sel_e_6_6 <= ((ldbyp_vld[6] & (~reduce_or(ldbyp_vld[5..0]))) & ld_bypass_e)
    lmc_thrd_byp_sel_e_7_7 <= ((ldbyp_vld[7] & (~reduce_or(ldbyp_vld[6..0]))) & ld_bypass_e)
    lmc_thrd_byp_sel_e <= cat(
      lmc_thrd_byp_sel_e_7_7, lmc_thrd_byp_sel_e_6_6, lmc_thrd_byp_sel_e_5_5, lmc_thrd_byp_sel_e_4_4,
      lmc_thrd_byp_sel_e_3_3, lmc_thrd_byp_sel_e_2_2, lmc_thrd_byp_sel_e_1_1, lmc_thrd_byp_sel_e_0_0
    )
    lmc_byp_tid_m_0_0 <= (((thrd_byp_sel_m[7] | thrd_byp_sel_m[5]) | thrd_byp_sel_m[3]) | thrd_byp_sel_m[1])
    lmc_byp_tid_m_1_1 <= (((thrd_byp_sel_m[7] | thrd_byp_sel_m[6]) | thrd_byp_sel_m[3]) | thrd_byp_sel_m[2])
    lmc_byp_tid_m_2_2 <= (((thrd_byp_sel_m[7] | thrd_byp_sel_m[6]) | thrd_byp_sel_m[5]) | thrd_byp_sel_m[4])
    lmc_byp_tid_m <= cat(lmc_byp_tid_m_2_2, lmc_byp_tid_m_1_1, lmc_byp_tid_m_0_0)
    bld_reset_0_0 <= (ld_pcx_rq_sel[0] & reduce_and(bld_cnt0))
    bld_reset_1_1 <= (ld_pcx_rq_sel[1] & reduce_and(bld_cnt1))
    bld_reset_2_2 <= (ld_pcx_rq_sel[2] & reduce_and(bld_cnt2))
    bld_reset_3_3 <= (ld_pcx_rq_sel[3] & reduce_and(bld_cnt3))
    bld_reset_4_4 <= (ld_pcx_rq_sel[4] & reduce_and(bld_cnt4))
    bld_reset_5_5 <= (ld_pcx_rq_sel[5] & reduce_and(bld_cnt5))
    bld_reset_6_6 <= (ld_pcx_rq_sel[6] & reduce_and(bld_cnt6))
    bld_reset_7_7 <= (ld_pcx_rq_sel[7] & reduce_and(bld_cnt7))
    bld_reset <= cat(
      bld_reset_7_7, bld_reset_6_6, bld_reset_5_5, bld_reset_4_4, bld_reset_3_3, bld_reset_2_2,
      bld_reset_1_1, bld_reset_0_0
    )
    bld_hold_0_0 <= ((~reduce_and(bld_cnt0)) & bld_pending[0])
    bld_hold_1_1 <= ((~reduce_and(bld_cnt1)) & bld_pending[1])
    bld_hold_2_2 <= ((~reduce_and(bld_cnt2)) & bld_pending[2])
    bld_hold_3_3 <= ((~reduce_and(bld_cnt3)) & bld_pending[3])
    bld_hold_4_4 <= ((~reduce_and(bld_cnt4)) & bld_pending[4])
    bld_hold_5_5 <= ((~reduce_and(bld_cnt5)) & bld_pending[5])
    bld_hold_6_6 <= ((~reduce_and(bld_cnt6)) & bld_pending[6])
    bld_hold_7_7 <= ((~reduce_and(bld_cnt7)) & bld_pending[7])
    bld_hold <= cat(
      bld_hold_7_7, bld_hold_6_6, bld_hold_5_5, bld_hold_4_4, bld_hold_3_3, bld_hold_2_2,
      bld_hold_1_1, bld_hold_0_0
    )
    lmc_ld_sz_0_0 <= ((casa_ld_to_pcx & lmd_addrb2) | (lmd_ldbl ^ lmd_sz_b0))
    lmc_ld_sz_1_1 <= ((lmc_ld_sz_3_3 | (((~casa_ld_to_pcx) & lmd_sz_b1) & (~lmd_sz_b0))) | (((~lmd_ldbl) & lmd_sz_b1) & lmd_sz_b0))
    lmc_ld_sz_2_2 <= (lmc_ld_sz_3_3 | (lmd_ldbl & lmd_sz_b0))
    lmc_ld_sz_3_3 <= (casa_ld_to_pcx & (lmd_addrb2 | lmd_sz_b0))
    lmc_ld_sz_4_4 <= (casa_ld_to_pcx & ((~lmd_addrb2) | lmd_sz_b0))
    lmc_ld_sz <= cat(lmc_ld_sz_4_4, lmc_ld_sz_3_3, lmc_ld_sz_2_2, lmc_ld_sz_1_1, lmc_ld_sz_0_0)
    _l2_err_qual_0_0_24 = (((((~cid_err[1]) & cid_err[0]) & cid_dcsoc_err_e) & cerer_socc) | ((((~cid_err[1]) & cid_err[0]) & (~cid_dcsoc_err_e)) & cerer_dcl2c))
    l2_err_qual_0_0 <= (cic_cpq_ld_rdy & (_l2_err_qual_0_0_24 | (((cid_err[1] & cid_err[0]) & ceter_pscce_cpq) & cerer_dcl2nd)))
    _l2_err_qual_1_1_25 = ((((cid_err[1] & (~cid_err[0])) & cid_dcsoc_err_e) & cerer_socu) | (((cid_err[1] & (~cid_err[0])) & (~cid_dcsoc_err_e)) & cerer_dcl2u))
    l2_err_qual_1_1 <= ((cic_cpq_ld_rdy & ceter_pscce_cpq) & (_l2_err_qual_1_1_25 | ((cid_err[1] & cid_err[0]) & cerer_dcl2nd)))
    l2_err_qual <= cat(l2_err_qual_1_1, l2_err_qual_0_0)
    _l2_err_new_0_0_26 = (((l2_err[0] & (~l2_err_qual_1_1)) | (l2_err_qual_1_1 & l2_err_qual_0_0)) | ((~l2_err[1]) & l2_err_qual_0_0))
    l2_err_new_0_0 <= (_l2_err_new_0_0_26 | (l2_err[1] & l2_err[0]))
    l2_err_new_1_1 <= (l2_err[1] | l2_err_qual_1_1)
    l2_err_new <= cat(l2_err_new_1_1, l2_err_new_0_0)
    xinval_pend_in_0_0 <= (cic_xinval[0] | (xinval_pend[0] & (~(cpq_xinval_m & (lmc_cpq_tid_m == lit(0, width: 3))))))
    xinval_pend_in_1_1 <= (cic_xinval[1] | (xinval_pend[1] & (~(cpq_xinval_m & (lmc_cpq_tid_m == lit(1, width: 3))))))
    xinval_pend_in_2_2 <= (cic_xinval[2] | (xinval_pend[2] & (~(cpq_xinval_m & (lmc_cpq_tid_m == lit(2, width: 3))))))
    xinval_pend_in_3_3 <= (cic_xinval[3] | (xinval_pend[3] & (~(cpq_xinval_m & (lmc_cpq_tid_m == lit(3, width: 3))))))
    xinval_pend_in_4_4 <= (cic_xinval[4] | (xinval_pend[4] & (~(cpq_xinval_m & (lmc_cpq_tid_m == lit(4, width: 3))))))
    xinval_pend_in_5_5 <= (cic_xinval[5] | (xinval_pend[5] & (~(cpq_xinval_m & (lmc_cpq_tid_m == lit(5, width: 3))))))
    xinval_pend_in_6_6 <= (cic_xinval[6] | (xinval_pend[6] & (~(cpq_xinval_m & (lmc_cpq_tid_m == lit(6, width: 3))))))
    xinval_pend_in_7_7 <= (cic_xinval[7] | (xinval_pend[7] & (~(cpq_xinval_m & (lmc_cpq_tid_m == lit(7, width: 3))))))
    xinval_pend_in <= cat(
      xinval_pend_in_7_7, xinval_pend_in_6_6, xinval_pend_in_5_5, xinval_pend_in_4_4,
      xinval_pend_in_3_3, xinval_pend_in_2_2, xinval_pend_in_1_1, xinval_pend_in_0_0
    )
  end
end
