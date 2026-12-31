# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_cic_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_cic_ctl.v:35 (fixed configuration)
class LsuCicCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_cic_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :const_cpuid, width: 3
  input :cpx_pkt_vld
  input :cid_d1_rtntyp, width: 5
  input :cid_d1_wv
  input :cid_d1_tid, width: 3
  input :cid_d1_rmo
  input :cid_d1_pref
  input :cid_d1_cpuid, width: 3
  input :cid_d1_inval, width: 2
  input :cid_tid, width: 3
  input :cid_cpuid, width: 3
  input :cid_pkt_type, width: 5
  input :cid_xinval
  input :cid_pref
  input :cid_inv_vec, width: 18
  input :cid_atomic
  input :cid_rmo_ack
  input :cid_set_inval
  input :cid_set_icinval
  input :cid_st_addr, width: 2
  input :cid_st_vector, width: 16
  input :cid_cpq_cmp_1
  input :cid_cpq_cmp_2
  input :cid_cpq_cmp_3
  input :dcc_cache_diag_wr_b
  input :dec_ld_inst_d
  input :fgu_fdiv_stall
  input :lmc_ldd_vld, width: 8
  input :sbc_bst_sel, width: 8
  input :mbi_run
  input :mbi_cpq_read_en
  input :mbi_cpq_write_en
  input :mbi_addr, width: 5
  input :lbist_run
  output :cic_cpq_wptr, width: 5
  output :cic_cpq_rptr, width: 5
  output :cic_cpq_rd_en
  output :cic_cpq_wr_en
  output :cic_d1_sel
  output :cic_cpq_sel
  output :cic_fifo_sel
  output :cic_byp_sel
  output :cic_fifo_clken
  output :cic_l2fill_vld_e
  output :cic_cpq_ld_rdy
  output :cic_cpq_ld_rdy_
  output :cic_cpq_ld_sel
  output :cic_div_stall_d
  output :cic_st_update_e
  output :cic_rtn_cmplt
  output :cic_invalidate_e
  output :cic_xinval_e
  output :cic_set_inval
  output :cic_xinval, width: 8
  output :cic_oddrd_e
  output :cic_st_dequeue, width: 8
  output :cic_rmo_dequeue, width: 8
  output :cic_st_ack, width: 8
  output :cic_inv_wen_e, width: 16
  output :cic_cpq_stall
  output :cic_diag_data_sel_e
  output :cic_ext_interrupt
  output :lsu_dcsoc_err_g
  output :lsu_ext_interrupt
  output :cic_mbi_run
  output :lsu_mbi_cpq_fail

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :dec_cpuid, width: 8
  wire :cpq_tid, width: 8
  wire :cpq_atomic
  wire :cpq_rmo_ack
  wire :dff_cpq_state_scanin
  wire :dff_cpq_state_scanout
  wire :state_fifo
  wire :fifo_dff_enable
  wire :last_state_fifo
  wire :fifo_clken_last
  wire :state_d1
  wire :lsu_type_d1
  wire :sel_byp_last
  wire :cpq_pkt_done
  wire :state_cpq
  wire :cpq_rptr, width: 6
  wire :cpq_wptr, width: 6
  wire :sel_d1_last
  wire :mbi_run_local
  wire :block_cpq_d
  wire :dff_cpq_sel_scanin
  wire :dff_cpq_sel_scanout
  wire :cpq_wr_en
  wire :cpq_wptr_inc, width: 6
  wire :cpq_wptr_new, width: 6
  wire :dff_cpq_wptr_scanin
  wire :dff_cpq_wptr_scanout
  wire :cpq_rd_adv
  wire :dff_cpq_rptr_scanin
  wire :dff_cpq_rptr_scanout
  wire :cpq_rptr_new, width: 6
  wire :cpq_rptr_inc, width: 6
  wire :fifo_empty
  wire :cpq_count, width: 6
  wire :cpq_gte_15
  wire :reset_ll_cnt
  wire :ll_cnt_in, width: 3
  wire :ll_cnt, width: 3
  wire :dff_ll_cnt_scanin
  wire :dff_ll_cnt_scanout
  wire :cpq_set_inval
  wire :cpq_xinval
  wire :cpq_local_pkt
  wire :cpq_ld_type
  wire :cpq_inv_type
  wire :cpq_st_update
  wire :cpq_evict_type
  wire :cpq_st_type
  wire :cpq_su_type
  wire :cpq_ldd_type
  wire :cpq_nonlsu_type
  wire :cpq_ld_vld
  wire :block_cpq_e
  wire :cpq_st_vld
  wire :cpq_su_vld
  wire :cpq_inv_vld
  wire :cpq_evict
  wire :cpq_ldd_vld
  wire :dff_ld_inst_e_scanin
  wire :dff_ld_inst_e_scanout
  wire :ld_inst_e
  wire :div_stall_in, width: 2
  wire :div_stall_d
  wire :dff_div_stall_scanin
  wire :dff_div_stall_scanout
  wire :div_stall_e
  wire :dcfill_active_e
  wire :cic_ignore_fill_e
  wire :ldd_2nd_pass
  wire :cic_st_atm_cmplt
  wire :st_dequeue
  wire :ldd_1st_pass
  wire :evict_inv_wen, width: 16
  wire :store_inv_wen, width: 16
  wire :next_ldd_2nd_pass
  wire :dff_ldd_2nd_pass_scanin
  wire :dff_ldd_2nd_pass_scanout
  wire :lsu_dcsoc_err_e
  wire :dff_dcl2_err_scanin
  wire :dff_dcl2_err_scanout
  wire :dff_diag_block_scanin
  wire :dff_diag_block_scanout
  wire :cpq_fail
  wire :bist_cpq_cmp_en
  wire :dff_bist_scanin
  wire :dff_bist_scanout
  wire :bist_cpq_rd_1
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :dff_cpq_state_din, width: 2
  wire :dff_cpq_state_dout, width: 2
  wire :dff_cpq_sel_din, width: 2
  wire :dff_cpq_sel_dout, width: 2
  wire :dff_cpq_wptr_dout, width: 6
  wire :dff_cpq_rptr_dout, width: 6
  wire :dff_ll_cnt_dout, width: 3
  wire :dff_div_stall_dout, width: 2
  wire :dff_dcl2_err_din, width: 2
  wire :dff_dcl2_err_dout, width: 2
  wire :dff_diag_block_din, width: 2
  wire :dff_diag_block_dout, width: 2
  wire :dff_bist_din, width: 4
  wire :dff_bist_dout, width: 4
  wire :dec_cpuid_0_0
  wire :dec_cpuid_1_1
  wire :dec_cpuid_2_2
  wire :dec_cpuid_3_3
  wire :dec_cpuid_4_4
  wire :dec_cpuid_5_5
  wire :dec_cpuid_6_6
  wire :dec_cpuid_7_7
  wire :cpq_tid_0_0
  wire :cpq_tid_1_1
  wire :cpq_tid_2_2
  wire :cpq_tid_3_3
  wire :cpq_tid_4_4
  wire :cpq_tid_5_5
  wire :cpq_tid_6_6
  wire :cpq_tid_7_7
  wire :cic_st_ack_0_0
  wire :cic_st_ack_1_1
  wire :cic_st_ack_2_2
  wire :cic_st_ack_3_3
  wire :cic_st_ack_4_4
  wire :cic_st_ack_5_5
  wire :cic_st_ack_6_6
  wire :cic_st_ack_7_7
  wire :evict_inv_wen_0_0
  wire :evict_inv_wen_1_1
  wire :evict_inv_wen_2_2
  wire :evict_inv_wen_3_3
  wire :evict_inv_wen_4_4
  wire :evict_inv_wen_5_5
  wire :evict_inv_wen_6_6
  wire :evict_inv_wen_7_7
  wire :evict_inv_wen_8_8
  wire :evict_inv_wen_9_9
  wire :evict_inv_wen_10_10
  wire :evict_inv_wen_11_11
  wire :evict_inv_wen_12_12
  wire :evict_inv_wen_13_13
  wire :evict_inv_wen_14_14
  wire :evict_inv_wen_15_15
  wire :store_inv_wen_0_0
  wire :store_inv_wen_1_1
  wire :store_inv_wen_2_2
  wire :store_inv_wen_3_3
  wire :store_inv_wen_4_4
  wire :store_inv_wen_5_5
  wire :store_inv_wen_6_6
  wire :store_inv_wen_7_7
  wire :store_inv_wen_8_8
  wire :store_inv_wen_9_9
  wire :store_inv_wen_10_10
  wire :store_inv_wen_11_11
  wire :store_inv_wen_12_12
  wire :store_inv_wen_13_13
  wire :store_inv_wen_14_14
  wire :store_inv_wen_15_15
  wire :cic_xinval_0_0
  wire :cic_xinval_1_1
  wire :cic_xinval_2_2
  wire :cic_xinval_3_3
  wire :cic_xinval_4_4
  wire :cic_xinval_5_5
  wire :cic_xinval_6_6
  wire :cic_xinval_7_7

  instance :clkgen, LsuCicCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :dff_cpq_state, LsuCicCtlMsffCtlMacroWidth2
  port :dff_cpq_state_din => [:dff_cpq_state, :din]
  port :l1clk => [:dff_cpq_state, :l1clk]
  port :dff_cpq_state_scanin => [:dff_cpq_state, :scan_in]
  port :siclk => [:dff_cpq_state, :siclk]
  port :soclk => [:dff_cpq_state, :soclk]
  port [:dff_cpq_state, :dout] => :dff_cpq_state_dout
  port [:dff_cpq_state, :scan_out] => :dff_cpq_state_scanout

  instance :dff_cpq_sel, LsuCicCtlMsffCtlMacroWidth2
  port :dff_cpq_sel_din => [:dff_cpq_sel, :din]
  port :l1clk => [:dff_cpq_sel, :l1clk]
  port :dff_cpq_sel_scanin => [:dff_cpq_sel, :scan_in]
  port :siclk => [:dff_cpq_sel, :siclk]
  port :soclk => [:dff_cpq_sel, :soclk]
  port [:dff_cpq_sel, :dout] => :dff_cpq_sel_dout
  port [:dff_cpq_sel, :scan_out] => :dff_cpq_sel_scanout

  instance :dff_cpq_wptr, LsuCicCtlMsffCtlMacroWidth6
  port :cpq_wptr_new => [:dff_cpq_wptr, :din]
  port :l1clk => [:dff_cpq_wptr, :l1clk]
  port :dff_cpq_wptr_scanin => [:dff_cpq_wptr, :scan_in]
  port :siclk => [:dff_cpq_wptr, :siclk]
  port :soclk => [:dff_cpq_wptr, :soclk]
  port [:dff_cpq_wptr, :dout] => :dff_cpq_wptr_dout
  port [:dff_cpq_wptr, :scan_out] => :dff_cpq_wptr_scanout

  instance :dff_cpq_rptr, LsuCicCtlMsffCtlMacroWidth6
  port :cpq_rptr_new => [:dff_cpq_rptr, :din]
  port :l1clk => [:dff_cpq_rptr, :l1clk]
  port :dff_cpq_rptr_scanin => [:dff_cpq_rptr, :scan_in]
  port :siclk => [:dff_cpq_rptr, :siclk]
  port :soclk => [:dff_cpq_rptr, :soclk]
  port [:dff_cpq_rptr, :dout] => :dff_cpq_rptr_dout
  port [:dff_cpq_rptr, :scan_out] => :dff_cpq_rptr_scanout

  instance :dff_ll_cnt, LsuCicCtlMsffCtlMacroWidth3
  port :ll_cnt_in => [:dff_ll_cnt, :din]
  port :l1clk => [:dff_ll_cnt, :l1clk]
  port :dff_ll_cnt_scanin => [:dff_ll_cnt, :scan_in]
  port :siclk => [:dff_ll_cnt, :siclk]
  port :soclk => [:dff_ll_cnt, :soclk]
  port [:dff_ll_cnt, :dout] => :dff_ll_cnt_dout
  port [:dff_ll_cnt, :scan_out] => :dff_ll_cnt_scanout

  instance :dff_ld_inst_e, LsuCicCtlMsffCtlMacroWidth1
  port :dec_ld_inst_d => [:dff_ld_inst_e, :din]
  port :l1clk => [:dff_ld_inst_e, :l1clk]
  port :dff_ld_inst_e_scanin => [:dff_ld_inst_e, :scan_in]
  port :siclk => [:dff_ld_inst_e, :siclk]
  port :soclk => [:dff_ld_inst_e, :soclk]
  port [:dff_ld_inst_e, :dout] => :ld_inst_e
  port [:dff_ld_inst_e, :scan_out] => :dff_ld_inst_e_scanout

  instance :dff_div_stall, LsuCicCtlMsffCtlMacroWidth2
  port :div_stall_in => [:dff_div_stall, :din]
  port :l1clk => [:dff_div_stall, :l1clk]
  port :dff_div_stall_scanin => [:dff_div_stall, :scan_in]
  port :siclk => [:dff_div_stall, :siclk]
  port :soclk => [:dff_div_stall, :soclk]
  port [:dff_div_stall, :dout] => :dff_div_stall_dout
  port [:dff_div_stall, :scan_out] => :dff_div_stall_scanout

  instance :dff_ldd_2nd_pass, LsuCicCtlMsffCtlMacroWidth1
  port :next_ldd_2nd_pass => [:dff_ldd_2nd_pass, :din]
  port :l1clk => [:dff_ldd_2nd_pass, :l1clk]
  port :dff_ldd_2nd_pass_scanin => [:dff_ldd_2nd_pass, :scan_in]
  port :siclk => [:dff_ldd_2nd_pass, :siclk]
  port :soclk => [:dff_ldd_2nd_pass, :soclk]
  port [:dff_ldd_2nd_pass, :dout] => :ldd_2nd_pass
  port [:dff_ldd_2nd_pass, :scan_out] => :dff_ldd_2nd_pass_scanout

  instance :dff_dcl2_err, LsuCicCtlMsffCtlMacroWidth2
  port :dff_dcl2_err_din => [:dff_dcl2_err, :din]
  port :l1clk => [:dff_dcl2_err, :l1clk]
  port :dff_dcl2_err_scanin => [:dff_dcl2_err, :scan_in]
  port :siclk => [:dff_dcl2_err, :siclk]
  port :soclk => [:dff_dcl2_err, :soclk]
  port [:dff_dcl2_err, :dout] => :dff_dcl2_err_dout
  port [:dff_dcl2_err, :scan_out] => :dff_dcl2_err_scanout

  instance :dff_diag_block, LsuCicCtlMsffCtlMacroWidth2
  port :dff_diag_block_din => [:dff_diag_block, :din]
  port :l1clk => [:dff_diag_block, :l1clk]
  port :dff_diag_block_scanin => [:dff_diag_block, :scan_in]
  port :siclk => [:dff_diag_block, :siclk]
  port :soclk => [:dff_diag_block, :soclk]
  port [:dff_diag_block, :dout] => :dff_diag_block_dout
  port [:dff_diag_block, :scan_out] => :dff_diag_block_scanout

  instance :dff_bist, LsuCicCtlMsffCtlMacroWidth4
  port :dff_bist_din => [:dff_bist, :din]
  port :l1clk => [:dff_bist, :l1clk]
  port :dff_bist_scanin => [:dff_bist, :scan_in]
  port :siclk => [:dff_bist, :siclk]
  port :soclk => [:dff_bist, :soclk]
  port [:dff_bist, :dout] => :dff_bist_dout
  port [:dff_bist, :scan_out] => :dff_bist_scanout

  instance :spares, LsuCicCtlSpareCtlMacroNum2
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    se <= tcu_scan_en
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    cpq_atomic <= cid_atomic
    cpq_rmo_ack <= cid_rmo_ack
    state_d1 <= (lsu_type_d1 & (~(sel_byp_last & cpq_pkt_done)))
    state_cpq <= ((cpq_rptr != cpq_wptr) & (~(sel_d1_last & cpq_pkt_done)))
    state_fifo <= ((fifo_clken_last | last_state_fifo) & (~cpq_pkt_done))
    fifo_dff_enable <= (state_cpq & (~state_fifo))
    cic_fifo_clken <= (mbi_run_local | fifo_dff_enable)
    cic_fifo_sel <= ((state_fifo & (~block_cpq_d)) & (~mbi_run_local))
    cic_cpq_sel <= (((state_cpq & (~state_fifo)) & (~block_cpq_d)) & (~mbi_run_local))
    cic_d1_sel <= ((((state_d1 & (~state_cpq)) & (~state_fifo)) & (~block_cpq_d)) & (~mbi_run_local))
    cic_byp_sel <= (((((~state_d1) & (~state_cpq)) & (~state_fifo)) & (~block_cpq_d)) & (~mbi_run_local))
    cpq_wr_en <= cpx_pkt_vld
    cic_cpq_wr_en <= mux((mbi_run_local | lbist_run), mbi_cpq_write_en, cpq_wr_en)
    _lsu_type_d1_1 = (((cid_d1_rtntyp[4] & (cid_d1_rtntyp[2..0] == lit(0, width: 3))) & (~cid_d1_pref)) | (cid_d1_rtntyp == lit(20, width: 5)))
    _lsu_type_d1_2 = ((_lsu_type_d1_1 | ((cid_d1_rtntyp == lit(17, width: 5)) & cid_d1_wv)) | (cid_d1_rtntyp == lit(19, width: 5)))
    lsu_type_d1 <= ((_lsu_type_d1_2 | (cid_d1_rtntyp == lit(22, width: 5))) | (cid_d1_rtntyp == lit(23, width: 5)))
    cpq_wptr_inc <= (cpq_wptr + lit(1, width: 6)).resize(6)
    cpq_wptr_new <= mux(lsu_type_d1, cpq_wptr_inc, cpq_wptr)
    cic_cpq_wptr <= mux(mbi_run_local, mbi_addr, cpq_wptr_new[4..0])
    cpq_rd_adv <= ((cpq_pkt_done & (sel_byp_last | sel_d1_last)) | fifo_dff_enable)
    cpq_rptr_inc <= (cpq_rptr + lit(1, width: 6)).resize(6)
    cpq_rptr_new <= mux(cpq_rd_adv, cpq_rptr_inc, cpq_rptr)
    cic_cpq_rptr <= mux(mbi_run_local, mbi_addr, cpq_rptr_new[4..0])
    fifo_empty <= (cpq_wptr_new == cpq_rptr_new)
    cic_cpq_rd_en <= mux(mbi_run_local, mbi_cpq_read_en, (~fifo_empty))
    cpq_count <= (cpq_wptr - cpq_rptr)
    cpq_gte_15 <= cpq_count.uge(lit(15, width: 6))
    reset_ll_cnt <= (cpq_pkt_done | (~((cic_d1_sel | cic_cpq_sel) | cic_fifo_sel)))
    ll_cnt_in <= ((~reset_ll_cnt).replicate(3) & (ll_cnt + lit(1, width: 3)).resize(3))
    cic_cpq_stall <= (cpq_gte_15 | reduce_and(ll_cnt))
    cpq_set_inval <= ((cid_pkt_type == lit(20, width: 5)) & cid_set_inval)
    cpq_xinval <= ((cid_pkt_type == lit(17, width: 5)) & cid_xinval)
    cpq_local_pkt <= (cid_cpuid == const_cpuid)
    cpq_ld_type <= ((cid_pkt_type[4] & (cid_pkt_type[2..0] == lit(0, width: 3))) & (~cid_pref))
    _cpq_inv_type_3 = (((cid_pkt_type == lit(19, width: 5)) | ((cid_pkt_type == lit(22, width: 5)) & cpq_st_update)) | cpq_set_inval)
    _cpq_inv_type_4 = ((cid_pkt_type == lit(20, width: 5)) & (((~cpq_local_pkt) | (cid_atomic & cpq_st_update)) | (cid_rmo_ack & cpq_st_update)))
    cpq_inv_type <= (_cpq_inv_type_3 | _cpq_inv_type_4)
    cpq_evict_type <= (cid_pkt_type == lit(19, width: 5))
    cpq_st_type <= (((cid_pkt_type == lit(20, width: 5)) & cpq_local_pkt) & (~(cid_set_inval | cid_set_icinval)))
    _cpq_su_type_5 = ((((cid_pkt_type == lit(20, width: 5)) & cpq_local_pkt) & cpq_st_update) & (~(cid_set_icinval | cid_set_inval)))
    cpq_su_type <= ((_cpq_su_type_5 & (~cid_atomic)) & (~cid_rmo_ack))
    _cpq_st_update_6 = (((dec_cpuid_7_7 & cid_st_vector[15]) & (~cid_st_vector[14])) | ((dec_cpuid_6_6 & cid_st_vector[13]) & (~cid_st_vector[12])))
    _cpq_st_update_7 = ((_cpq_st_update_6 | ((dec_cpuid_5_5 & cid_st_vector[11]) & (~cid_st_vector[10]))) | ((dec_cpuid_4_4 & cid_st_vector[9]) & (~cid_st_vector[8])))
    _cpq_st_update_8 = ((_cpq_st_update_7 | ((dec_cpuid_3_3 & cid_st_vector[7]) & (~cid_st_vector[6]))) | ((dec_cpuid_2_2 & cid_st_vector[5]) & (~cid_st_vector[4])))
    cpq_st_update <= ((_cpq_st_update_8 | ((dec_cpuid_1_1 & cid_st_vector[3]) & (~cid_st_vector[2]))) | ((dec_cpuid_0_0 & cid_st_vector[1]) & (~cid_st_vector[0])))
    _cpq_ldd_type_9 = ((((cid_tid == lit(0, width: 3)) & cpq_ld_type) & lmc_ldd_vld[0]) | (((cid_tid == lit(1, width: 3)) & cpq_ld_type) & lmc_ldd_vld[1]))
    _cpq_ldd_type_10 = ((_cpq_ldd_type_9 | (((cid_tid == lit(2, width: 3)) & cpq_ld_type) & lmc_ldd_vld[2])) | (((cid_tid == lit(3, width: 3)) & cpq_ld_type) & lmc_ldd_vld[3]))
    _cpq_ldd_type_11 = ((_cpq_ldd_type_10 | (((cid_tid == lit(4, width: 3)) & cpq_ld_type) & lmc_ldd_vld[4])) | (((cid_tid == lit(5, width: 3)) & cpq_ld_type) & lmc_ldd_vld[5]))
    cpq_ldd_type <= ((_cpq_ldd_type_11 | (((cid_tid == lit(6, width: 3)) & cpq_ld_type) & lmc_ldd_vld[6])) | (((cid_tid == lit(7, width: 3)) & cpq_ld_type) & lmc_ldd_vld[7]))
    cic_ext_interrupt <= (cid_pkt_type == lit(23, width: 5))
    cpq_nonlsu_type <= (cid_pkt_type[4] & (~((((cpq_ld_type | cpq_st_type) | cpq_inv_type) | cpq_evict_type) | cpq_xinval)))
    cpq_ld_vld <= (cpq_ld_type & (~block_cpq_e))
    cpq_st_vld <= (cpq_st_type & (~block_cpq_e))
    cpq_su_vld <= (cpq_su_type & (~block_cpq_e))
    cpq_inv_vld <= (cpq_inv_type & (~block_cpq_e))
    cpq_evict <= (cpq_evict_type & (~block_cpq_e))
    cpq_ldd_vld <= cpq_ldd_type
    cic_cpq_ld_rdy <= cpq_ld_vld
    cic_cpq_ld_rdy_ <= (~cpq_ld_vld)
    cic_set_inval <= cpq_set_inval
    cic_cpq_ld_sel <= ((~cid_pkt_type[2]) & (~cid_pkt_type[0]))
    cic_invalidate_e <= cpq_inv_vld
    cic_xinval_e <= (cpq_xinval & (~block_cpq_e))
    div_stall_in <= cat(fgu_fdiv_stall, div_stall_d)
    cic_div_stall_d <= div_stall_d
    dcfill_active_e <= (((cpq_ld_vld & (~ld_inst_e)) & (~div_stall_e)) & (~block_cpq_e))
    cic_l2fill_vld_e <= dcfill_active_e
    cic_ignore_fill_e <= ((cpq_ldd_vld & (~ldd_2nd_pass)) | cpq_atomic)
    cic_rtn_cmplt <= ((dcfill_active_e & (~cic_ignore_fill_e)) | cic_st_atm_cmplt)
    cic_st_update_e <= (cpq_su_vld & (~ld_inst_e))
    st_dequeue <= ((cpq_su_vld & (~ld_inst_e)) | (cpq_st_vld & (~cpq_su_vld)))
    cic_st_atm_cmplt <= ((((cid_pkt_type == lit(20, width: 5)) & cpq_local_pkt) & cid_atomic) & (~block_cpq_e))
    cic_st_dequeue <= ((cpq_tid & (st_dequeue & (~cpq_rmo_ack)).replicate(8)) | sbc_bst_sel)
    cic_rmo_dequeue <= (cpq_tid & (cpq_st_vld & cpq_rmo_ack).replicate(8))
    _cpq_pkt_done_12 = ((((dcfill_active_e & (~ldd_1st_pass)) | cic_st_update_e) | (st_dequeue & (~cic_st_update_e))) | cpq_inv_vld)
    cpq_pkt_done <= ((_cpq_pkt_done_12 | cic_xinval_e) | (cpq_nonlsu_type & ((~sel_byp_last) | lsu_type_d1)))
    cic_inv_wen_e <= mux(cpq_evict, evict_inv_wen, store_inv_wen)
    ldd_1st_pass <= ((dcfill_active_e & cpq_ldd_vld) & (~ldd_2nd_pass))
    next_ldd_2nd_pass <= ((cpq_ldd_vld & (dcfill_active_e ^ ldd_2nd_pass)) | (ldd_2nd_pass & block_cpq_e))
    cic_oddrd_e <= (ldd_2nd_pass & dcfill_active_e)
    lsu_dcsoc_err_e <= cid_pkt_type[3]
    block_cpq_d <= dcc_cache_diag_wr_b
    cpq_fail <= (bist_cpq_cmp_en & (((~cid_cpq_cmp_1) | (~cid_cpq_cmp_2)) | (~cid_cpq_cmp_3)))
    cic_mbi_run <= (mbi_run_local | lbist_run)
    dff_cpq_state_scanin <= scan_in
    dff_cpq_sel_scanin <= dff_cpq_state_scanout
    dff_cpq_wptr_scanin <= dff_cpq_sel_scanout
    dff_cpq_rptr_scanin <= dff_cpq_wptr_scanout
    dff_ll_cnt_scanin <= dff_cpq_rptr_scanout
    dff_ld_inst_e_scanin <= dff_ll_cnt_scanout
    dff_div_stall_scanin <= dff_ld_inst_e_scanout
    dff_ldd_2nd_pass_scanin <= dff_div_stall_scanout
    dff_dcl2_err_scanin <= dff_ldd_2nd_pass_scanout
    dff_diag_block_scanin <= dff_dcl2_err_scanout
    dff_bist_scanin <= dff_diag_block_scanout
    spares_scanin <= dff_bist_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    dff_cpq_state_din <= cat(state_fifo, fifo_dff_enable)
    fifo_clken_last <= dff_cpq_state_dout[0]
    last_state_fifo <= dff_cpq_state_dout[1]
    dff_cpq_sel_din <= cat(cic_byp_sel, cic_d1_sel)
    sel_d1_last <= dff_cpq_sel_dout[0]
    sel_byp_last <= dff_cpq_sel_dout[1]
    cpq_wptr <= dff_cpq_wptr_dout
    cpq_rptr <= dff_cpq_rptr_dout
    ll_cnt <= dff_ll_cnt_dout
    div_stall_e <= dff_div_stall_dout[0]
    div_stall_d <= dff_div_stall_dout[1]
    dff_dcl2_err_din <= cat(lsu_dcsoc_err_e, cic_ext_interrupt)
    lsu_ext_interrupt <= dff_dcl2_err_dout[0]
    lsu_dcsoc_err_g <= dff_dcl2_err_dout[1]
    dff_diag_block_din <= cat(block_cpq_d, block_cpq_d)
    cic_diag_data_sel_e <= dff_diag_block_dout[0]
    block_cpq_e <= dff_diag_block_dout[1]
    dff_bist_din <= cat(mbi_run, mbi_cpq_read_en, bist_cpq_rd_1, cpq_fail)
    lsu_mbi_cpq_fail <= dff_bist_dout[0]
    bist_cpq_cmp_en <= dff_bist_dout[1]
    bist_cpq_rd_1 <= dff_bist_dout[2]
    mbi_run_local <= dff_bist_dout[3]
    dec_cpuid_0_0 <= (((~const_cpuid[2]) & (~const_cpuid[1])) & (~const_cpuid[0]))
    dec_cpuid_1_1 <= (((~const_cpuid[2]) & (~const_cpuid[1])) & const_cpuid[0])
    dec_cpuid_2_2 <= (((~const_cpuid[2]) & const_cpuid[1]) & (~const_cpuid[0]))
    dec_cpuid_3_3 <= (((~const_cpuid[2]) & const_cpuid[1]) & const_cpuid[0])
    dec_cpuid_4_4 <= ((const_cpuid[2] & (~const_cpuid[1])) & (~const_cpuid[0]))
    dec_cpuid_5_5 <= ((const_cpuid[2] & (~const_cpuid[1])) & const_cpuid[0])
    dec_cpuid_6_6 <= ((const_cpuid[2] & const_cpuid[1]) & (~const_cpuid[0]))
    dec_cpuid_7_7 <= ((const_cpuid[2] & const_cpuid[1]) & const_cpuid[0])
    dec_cpuid <= cat(
      dec_cpuid_7_7, dec_cpuid_6_6, dec_cpuid_5_5, dec_cpuid_4_4, dec_cpuid_3_3, dec_cpuid_2_2,
      dec_cpuid_1_1, dec_cpuid_0_0
    )
    cpq_tid_0_0 <= (((~cid_tid[2]) & (~cid_tid[1])) & (~cid_tid[0]))
    cpq_tid_1_1 <= (((~cid_tid[2]) & (~cid_tid[1])) & cid_tid[0])
    cpq_tid_2_2 <= (((~cid_tid[2]) & cid_tid[1]) & (~cid_tid[0]))
    cpq_tid_3_3 <= (((~cid_tid[2]) & cid_tid[1]) & cid_tid[0])
    cpq_tid_4_4 <= ((cid_tid[2] & (~cid_tid[1])) & (~cid_tid[0]))
    cpq_tid_5_5 <= ((cid_tid[2] & (~cid_tid[1])) & cid_tid[0])
    cpq_tid_6_6 <= ((cid_tid[2] & cid_tid[1]) & (~cid_tid[0]))
    cpq_tid_7_7 <= ((cid_tid[2] & cid_tid[1]) & cid_tid[0])
    cpq_tid <= cat(
      cpq_tid_7_7, cpq_tid_6_6, cpq_tid_5_5, cpq_tid_4_4, cpq_tid_3_3, cpq_tid_2_2, cpq_tid_1_1,
      cpq_tid_0_0
    )
    _cic_st_ack_0_0_13 = ((((cid_d1_rtntyp == lit(20, width: 5)) & (cid_d1_cpuid == const_cpuid)) & (~cid_d1_rmo)) & (cid_d1_tid == lit(0, width: 3)))
    cic_st_ack_0_0 <= (_cic_st_ack_0_0_13 & (~reduce_or(cid_d1_inval)))
    _cic_st_ack_1_1_14 = ((((cid_d1_rtntyp == lit(20, width: 5)) & (cid_d1_cpuid == const_cpuid)) & (~cid_d1_rmo)) & (cid_d1_tid == lit(1, width: 3)))
    cic_st_ack_1_1 <= (_cic_st_ack_1_1_14 & (~reduce_or(cid_d1_inval)))
    _cic_st_ack_2_2_15 = ((((cid_d1_rtntyp == lit(20, width: 5)) & (cid_d1_cpuid == const_cpuid)) & (~cid_d1_rmo)) & (cid_d1_tid == lit(2, width: 3)))
    cic_st_ack_2_2 <= (_cic_st_ack_2_2_15 & (~reduce_or(cid_d1_inval)))
    _cic_st_ack_3_3_16 = ((((cid_d1_rtntyp == lit(20, width: 5)) & (cid_d1_cpuid == const_cpuid)) & (~cid_d1_rmo)) & (cid_d1_tid == lit(3, width: 3)))
    cic_st_ack_3_3 <= (_cic_st_ack_3_3_16 & (~reduce_or(cid_d1_inval)))
    _cic_st_ack_4_4_17 = ((((cid_d1_rtntyp == lit(20, width: 5)) & (cid_d1_cpuid == const_cpuid)) & (~cid_d1_rmo)) & (cid_d1_tid == lit(4, width: 3)))
    cic_st_ack_4_4 <= (_cic_st_ack_4_4_17 & (~reduce_or(cid_d1_inval)))
    _cic_st_ack_5_5_18 = ((((cid_d1_rtntyp == lit(20, width: 5)) & (cid_d1_cpuid == const_cpuid)) & (~cid_d1_rmo)) & (cid_d1_tid == lit(5, width: 3)))
    cic_st_ack_5_5 <= (_cic_st_ack_5_5_18 & (~reduce_or(cid_d1_inval)))
    _cic_st_ack_6_6_19 = ((((cid_d1_rtntyp == lit(20, width: 5)) & (cid_d1_cpuid == const_cpuid)) & (~cid_d1_rmo)) & (cid_d1_tid == lit(6, width: 3)))
    cic_st_ack_6_6 <= (_cic_st_ack_6_6_19 & (~reduce_or(cid_d1_inval)))
    _cic_st_ack_7_7_20 = ((((cid_d1_rtntyp == lit(20, width: 5)) & (cid_d1_cpuid == const_cpuid)) & (~cid_d1_rmo)) & (cid_d1_tid == lit(7, width: 3)))
    cic_st_ack_7_7 <= (_cic_st_ack_7_7_20 & (~reduce_or(cid_d1_inval)))
    cic_st_ack <= cat(
      cic_st_ack_7_7, cic_st_ack_6_6, cic_st_ack_5_5, cic_st_ack_4_4, cic_st_ack_3_3, cic_st_ack_2_2,
      cic_st_ack_1_1, cic_st_ack_0_0
    )
    evict_inv_wen_0_0 <= ((cid_inv_vec[1] & (~cid_inv_vec[0])) & (cid_inv_vec[3..2] == lit(0, width: 2)))
    evict_inv_wen_1_1 <= ((cid_inv_vec[1] & (~cid_inv_vec[0])) & (cid_inv_vec[3..2] == lit(1, width: 2)))
    evict_inv_wen_2_2 <= ((cid_inv_vec[1] & (~cid_inv_vec[0])) & (cid_inv_vec[3..2] == lit(2, width: 2)))
    evict_inv_wen_3_3 <= ((cid_inv_vec[1] & (~cid_inv_vec[0])) & (cid_inv_vec[3..2] == lit(3, width: 2)))
    evict_inv_wen_4_4 <= (cid_inv_vec[4] & (cid_inv_vec[6..5] == lit(0, width: 2)))
    evict_inv_wen_5_5 <= (cid_inv_vec[4] & (cid_inv_vec[6..5] == lit(1, width: 2)))
    evict_inv_wen_6_6 <= (cid_inv_vec[4] & (cid_inv_vec[6..5] == lit(2, width: 2)))
    evict_inv_wen_7_7 <= (cid_inv_vec[4] & (cid_inv_vec[6..5] == lit(3, width: 2)))
    evict_inv_wen_8_8 <= ((cid_inv_vec[8] & (~cid_inv_vec[7])) & (cid_inv_vec[10..9] == lit(0, width: 2)))
    evict_inv_wen_9_9 <= ((cid_inv_vec[8] & (~cid_inv_vec[7])) & (cid_inv_vec[10..9] == lit(1, width: 2)))
    evict_inv_wen_10_10 <= ((cid_inv_vec[8] & (~cid_inv_vec[7])) & (cid_inv_vec[10..9] == lit(2, width: 2)))
    evict_inv_wen_11_11 <= ((cid_inv_vec[8] & (~cid_inv_vec[7])) & (cid_inv_vec[10..9] == lit(3, width: 2)))
    evict_inv_wen_12_12 <= (cid_inv_vec[11] & (cid_inv_vec[13..12] == lit(0, width: 2)))
    evict_inv_wen_13_13 <= (cid_inv_vec[11] & (cid_inv_vec[13..12] == lit(1, width: 2)))
    evict_inv_wen_14_14 <= (cid_inv_vec[11] & (cid_inv_vec[13..12] == lit(2, width: 2)))
    evict_inv_wen_15_15 <= (cid_inv_vec[11] & (cid_inv_vec[13..12] == lit(3, width: 2)))
    evict_inv_wen <= cat(
      evict_inv_wen_15_15, evict_inv_wen_14_14, evict_inv_wen_13_13, evict_inv_wen_12_12,
      evict_inv_wen_11_11, evict_inv_wen_10_10, evict_inv_wen_9_9, evict_inv_wen_8_8,
      evict_inv_wen_7_7, evict_inv_wen_6_6, evict_inv_wen_5_5, evict_inv_wen_4_4, evict_inv_wen_3_3,
      evict_inv_wen_2_2, evict_inv_wen_1_1, evict_inv_wen_0_0
    )
    store_inv_wen_0_0 <= (((cid_inv_vec[17..14] == lit(2, width: 4)) | cid_set_inval) & (cid_st_addr == lit(0, width: 2)))
    store_inv_wen_1_1 <= (((cid_inv_vec[17..14] == lit(6, width: 4)) | cid_set_inval) & (cid_st_addr == lit(0, width: 2)))
    store_inv_wen_2_2 <= (((cid_inv_vec[17..14] == lit(10, width: 4)) | cid_set_inval) & (cid_st_addr == lit(0, width: 2)))
    store_inv_wen_3_3 <= (((cid_inv_vec[17..14] == lit(14, width: 4)) | cid_set_inval) & (cid_st_addr == lit(0, width: 2)))
    store_inv_wen_4_4 <= (((cid_inv_vec[17..14] == lit(2, width: 4)) | cid_set_inval) & (cid_st_addr == lit(1, width: 2)))
    store_inv_wen_5_5 <= (((cid_inv_vec[17..14] == lit(6, width: 4)) | cid_set_inval) & (cid_st_addr == lit(1, width: 2)))
    store_inv_wen_6_6 <= (((cid_inv_vec[17..14] == lit(10, width: 4)) | cid_set_inval) & (cid_st_addr == lit(1, width: 2)))
    store_inv_wen_7_7 <= (((cid_inv_vec[17..14] == lit(14, width: 4)) | cid_set_inval) & (cid_st_addr == lit(1, width: 2)))
    store_inv_wen_8_8 <= (((cid_inv_vec[17..14] == lit(2, width: 4)) | cid_set_inval) & (cid_st_addr == lit(2, width: 2)))
    store_inv_wen_9_9 <= (((cid_inv_vec[17..14] == lit(6, width: 4)) | cid_set_inval) & (cid_st_addr == lit(2, width: 2)))
    store_inv_wen_10_10 <= (((cid_inv_vec[17..14] == lit(10, width: 4)) | cid_set_inval) & (cid_st_addr == lit(2, width: 2)))
    store_inv_wen_11_11 <= (((cid_inv_vec[17..14] == lit(14, width: 4)) | cid_set_inval) & (cid_st_addr == lit(2, width: 2)))
    store_inv_wen_12_12 <= (((cid_inv_vec[17..14] == lit(2, width: 4)) | cid_set_inval) & (cid_st_addr == lit(3, width: 2)))
    store_inv_wen_13_13 <= (((cid_inv_vec[17..14] == lit(6, width: 4)) | cid_set_inval) & (cid_st_addr == lit(3, width: 2)))
    store_inv_wen_14_14 <= (((cid_inv_vec[17..14] == lit(10, width: 4)) | cid_set_inval) & (cid_st_addr == lit(3, width: 2)))
    store_inv_wen_15_15 <= (((cid_inv_vec[17..14] == lit(14, width: 4)) | cid_set_inval) & (cid_st_addr == lit(3, width: 2)))
    store_inv_wen <= cat(
      store_inv_wen_15_15, store_inv_wen_14_14, store_inv_wen_13_13, store_inv_wen_12_12,
      store_inv_wen_11_11, store_inv_wen_10_10, store_inv_wen_9_9, store_inv_wen_8_8,
      store_inv_wen_7_7, store_inv_wen_6_6, store_inv_wen_5_5, store_inv_wen_4_4, store_inv_wen_3_3,
      store_inv_wen_2_2, store_inv_wen_1_1, store_inv_wen_0_0
    )
    cic_xinval_0_0 <= (((cid_d1_rtntyp == lit(17, width: 5)) & cid_d1_wv) & (cid_d1_tid == lit(0, width: 3)))
    cic_xinval_1_1 <= (((cid_d1_rtntyp == lit(17, width: 5)) & cid_d1_wv) & (cid_d1_tid == lit(1, width: 3)))
    cic_xinval_2_2 <= (((cid_d1_rtntyp == lit(17, width: 5)) & cid_d1_wv) & (cid_d1_tid == lit(2, width: 3)))
    cic_xinval_3_3 <= (((cid_d1_rtntyp == lit(17, width: 5)) & cid_d1_wv) & (cid_d1_tid == lit(3, width: 3)))
    cic_xinval_4_4 <= (((cid_d1_rtntyp == lit(17, width: 5)) & cid_d1_wv) & (cid_d1_tid == lit(4, width: 3)))
    cic_xinval_5_5 <= (((cid_d1_rtntyp == lit(17, width: 5)) & cid_d1_wv) & (cid_d1_tid == lit(5, width: 3)))
    cic_xinval_6_6 <= (((cid_d1_rtntyp == lit(17, width: 5)) & cid_d1_wv) & (cid_d1_tid == lit(6, width: 3)))
    cic_xinval_7_7 <= (((cid_d1_rtntyp == lit(17, width: 5)) & cid_d1_wv) & (cid_d1_tid == lit(7, width: 3)))
    cic_xinval <= cat(
      cic_xinval_7_7, cic_xinval_6_6, cic_xinval_5_5, cic_xinval_4_4, cic_xinval_3_3, cic_xinval_2_2,
      cic_xinval_1_1, cic_xinval_0_0
    )
  end
end
