# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: pmu_pct_ctl.v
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

# design/sys/iop/spc/pmu/rtl/pmu_pct_ctl.v:35 (fixed configuration)
class PmuPctCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pmu_pct_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  output :scan_out
  input :lsu_asi_clken
  input :lsu_pmu_pmen
  input :dec_pmu_instr0_type_d, width: 13
  input :dec_pmu_instr1_type_d, width: 13
  input :dec_br_taken_e, width: 2
  input :lsu_pmu_mem_type_b, width: 6
  input :dec_lsu_sel0_d
  input :mmu_pmu_l2ret
  input :mmu_pmu_l2miss
  input :mmu_pmu_dtlb
  input :mmu_pmu_tid, width: 3
  input :l15_pmu_xbar_optype, width: 7
  input :spu_pmu_cwq_busy, width: 5
  input :spu_pmu_cwq_tid, width: 3
  input :spu_pmu_ma_busy, width: 4
  input :tlu_pmu_pstate_priv, width: 8
  input :tlu_pmu_hpstate_hpriv, width: 8
  input :tlu_pmu_trap_taken, width: 8
  input :tlu_pmu_trap_mask_e, width: 2
  input :tlu_flush_pmu_b, width: 2
  input :tlu_flush_pmu_w, width: 2
  input :dec_valid_e, width: 2
  input :dec_flush_m, width: 2
  input :dec_flush_b, width: 2
  input :pdp_pich_cout07
  input :pdp_picl_cout07
  input :pdp_pich_wrap, width: 8
  input :pdp_picl_wrap, width: 8
  input :in_rngl_cdbus_ctl_ndata
  input :pdp_asi_ctlin_to_pctl_15_8, width: 8
  input :pdp_asi_ctlin_to_pctl_4_0, width: 5
  input :pdp_asi_din_to_pctl, width: 32
  output :pmu_tlu_trap_m, width: 8
  output :pmu_tlu_debug_event, width: 8
  output :pct_pich07_add_w2, width: 4
  output :pct_picl07_add_w2, width: 4
  output :pmu_lsu_dcmiss_trap_m
  output :pmu_lsu_dtmiss_trap_m
  output :pmu_lsu_l2dmiss_trap_m, width: 8
  output :pct_rd_pic, width: 8
  output :pct_rd_a_pic
  output :pct_rd_pic_pcr
  output :pct_bypass_asi
  output :pct_pcr_data, width: 32
  output :pct_rngl_cdbus_ctl_ndata
  output :pct_exception
  output :pct_wr_pic_w2, width: 8
  output :pct_incr_pic_w1, width: 7
  output :pct_incr_asi_w1
  output :pct_pic_clken, width: 8
  output :pct_pic07_w2_clken
  output :pmu_asi_clken

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :pwrm_scanin
  wire :pwrm_scanout
  wire :pmu_pmen
  wire :pmu_busy
  wire :skip_wakeup_in
  wire :pmu_pmen_del_1
  wire :pmu_busy_del_1
  wire :skip_wakeup
  wire :pcr7_dout, width: 32
  wire :pcr6_dout, width: 32
  wire :pcr5_dout, width: 32
  wire :pcr4_dout, width: 32
  wire :pcr3_dout, width: 32
  wire :pcr2_dout, width: 32
  wire :pcr1_dout, width: 32
  wire :pcr0_dout, width: 32
  wire :wakeup
  wire :p_wr
  wire :atid, width: 8
  wire :pic_std_w2, width: 8
  wire :sleep
  wire :sleep_cnt_scanin
  wire :sleep_cnt_scanout
  wire :sleep_cntr_din, width: 4
  wire :sleep_cntr, width: 4
  wire :wait_for_sleep
  wire :l1b
  wire :l1clk_pm1
  wire :ov_busy
  wire :wr_pcr, width: 8
  wire :rd_pcr, width: 8
  wire :l1clk_pm2
  wire :hpstate_scanin
  wire :hpstate_scanout
  wire :hpriv, width: 8
  wire :priv, width: 8
  wire :mmu_mtyp, width: 6
  wire :events_scanin
  wire :events_scanout
  wire :rc4
  wire :hash
  wire :des
  wire :crc
  wire :aes
  wire :ma, width: 4
  wire :tg0_e, width: 13
  wire :tg1_e, width: 13
  wire :dec_br_taken_m, width: 2
  wire :mm_mtyp, width: 6
  wire :mem_typ_w, width: 6
  wire :xbar, width: 7
  wire :spu_tid, width: 3
  wire :rc4_d1
  wire :hash_d1
  wire :des_d1
  wire :crc_d1
  wire :aes_d1
  wire :ma_3_d1
  wire :dec_lsu_sel0_e
  wire :tg0_ityp_e, width: 12
  wire :tg1_ityp_e, width: 12
  wire :lsu_tid_e, width: 3
  wire :lsutid_scanin
  wire :lsutid_scanout
  wire :lsu_tid_m, width: 3
  wire :lsu_tid_b, width: 3
  wire :lsu_tid_w, width: 3
  wire :all_idle_e
  wire :th, width: 8
  wire :cwq_tid, width: 8
  wire :desb, width: 8
  wire :aesb, width: 8
  wire :rc4b, width: 8
  wire :hashb, width: 8
  wire :crcb, width: 8
  wire :ma_tid, width: 8
  wire :mab, width: 8
  wire :dcm, width: 8
  wire :dtm, width: 8
  wire :l2m, width: 8
  wire :ov1, width: 8
  wire :set_ovh_spec, width: 8
  wire :ov0, width: 8
  wire :set_ovl_spec, width: 8
  wire :ht_in, width: 8
  wire :pcr0_din, width: 30
  wire :disable_h, width: 8
  wire :disable_l, width: 8
  wire :l1clk_pm3
  wire :pcr0_scanin
  wire :pcr0_scanout
  wire :bit63
  wire :bit62
  wire :x0, width: 2
  wire :pcr0_ov_scanin
  wire :pcr0_ov_scanout
  wire :pcr1_din, width: 30
  wire :pcr1_scanin
  wire :pcr1_scanout
  wire :x1, width: 2
  wire :pcr1_ov_scanin
  wire :pcr1_ov_scanout
  wire :pcr2_din, width: 30
  wire :pcr2_scanin
  wire :pcr2_scanout
  wire :x2, width: 2
  wire :pcr2_ov_scanin
  wire :pcr2_ov_scanout
  wire :pcr3_din, width: 30
  wire :pcr3_scanin
  wire :pcr3_scanout
  wire :x3, width: 2
  wire :pcr3_ov_scanin
  wire :pcr3_ov_scanout
  wire :pcr4_din, width: 30
  wire :pcr4_scanin
  wire :pcr4_scanout
  wire :x4, width: 2
  wire :pcr4_ov_scanin
  wire :pcr4_ov_scanout
  wire :pcr5_din, width: 30
  wire :pcr5_scanin
  wire :pcr5_scanout
  wire :x5, width: 2
  wire :pcr5_ov_scanin
  wire :pcr5_ov_scanout
  wire :pcr6_din, width: 30
  wire :pcr6_scanin
  wire :pcr6_scanout
  wire :x6, width: 2
  wire :pcr6_ov_scanin
  wire :pcr6_ov_scanout
  wire :pcr7_din, width: 30
  wire :pcr7_scanin
  wire :pcr7_scanout
  wire :x7, width: 2
  wire :pcr7_ov_scanin
  wire :pcr7_ov_scanout
  wire :pcr_ov_del_scanin
  wire :pcr_ov_del_scanout
  wire :x7_1, width: 2
  wire :x6_1, width: 2
  wire :x5_1, width: 2
  wire :x4_1, width: 2
  wire :x3_1, width: 2
  wire :x2_1, width: 2
  wire :x1_1, width: 2
  wire :x0_1, width: 2
  wire :p_cnt_en, width: 8
  wire :ph_all_idle, width: 8
  wire :ph_ig, width: 8
  wire :ph_cg, width: 8
  wire :ph_mm, width: 8
  wire :ph_xb, width: 8
  wire :ph_so, width: 8
  wire :ph_sb, width: 8
  wire :pl_all_idle, width: 8
  wire :pl_ig, width: 8
  wire :pl_cg, width: 8
  wire :pl_mm, width: 8
  wire :pl_xb, width: 8
  wire :pl_so, width: 8
  wire :pl_sb, width: 8
  wire :dcm_h, width: 8
  wire :dcm_l, width: 8
  wire :pmu_lsu_dcmiss_trap_e, width: 8
  wire :pich_wrap, width: 8
  wire :picl_wrap, width: 8
  wire :t, width: 8
  wire :pmu_lsu_dcm_trap_e
  wire :dtm_h, width: 8
  wire :dtm_l, width: 8
  wire :pmu_lsu_dtmiss_trap_e, width: 8
  wire :pmu_lsu_dtm_trap_e
  wire :l2dm_h, width: 8
  wire :l2dm_l, width: 8
  wire :lsu_e2m_scanin
  wire :lsu_e2m_scanout
  wire :l2dm_wrap_e, width: 8
  wire :lsu_trap_mask_m_din, width: 8
  wire :l2dm_wrap_m, width: 8
  wire :lsu_trap_mask_m, width: 8
  wire :th_m, width: 8
  wire :tlu_pmu_trap_mask_m, width: 2
  wire :lsu_tidm_update_m, width: 8
  wire :dec_valid_m, width: 2
  wire :ph_ai, width: 8
  wire :pl_ai, width: 8
  wire :ph_ige, width: 8
  wire :pl_ige, width: 8
  wire :ph_bre, width: 8
  wire :pl_bre, width: 8
  wire :dcm_he, width: 8
  wire :dtm_he, width: 8
  wire :l2m_he, width: 8
  wire :dcm_le, width: 8
  wire :dtm_le, width: 8
  wire :l2m_le, width: 8
  wire :ph_icge, width: 8
  wire :pl_icge, width: 8
  wire :mm_tid, width: 8
  wire :mm_l2e, width: 4
  wire :ph_mme, width: 8
  wire :pl_mme, width: 8
  wire :xb, width: 6
  wire :use_ma
  wire :use_cwq
  wire :xbtid, width: 3
  wire :ph_xbe, width: 8
  wire :pl_xbe, width: 8
  wire :spu_des, width: 8
  wire :spu_aes, width: 8
  wire :spu_rc4, width: 8
  wire :spu_hash, width: 8
  wire :spu_ma, width: 8
  wire :spu_crc, width: 8
  wire :ph_soe, width: 8
  wire :pl_soe, width: 8
  wire :ph_sbe, width: 8
  wire :pl_sbe, width: 8
  wire :ovh, width: 8
  wire :ovl, width: 8
  wire :pipeh_incr_e, width: 8
  wire :pipel_incr_e, width: 8
  wire :pipeh_incr_m, width: 8
  wire :ph_brm, width: 8
  wire :pipel_incr_m, width: 8
  wire :pl_brm, width: 8
  wire :pipeh_incr_w, width: 8
  wire :pipel_incr_w, width: 8
  wire :pipeh_async, width: 8
  wire :pipel_async, width: 8
  wire :tp_scanin
  wire :tp_scanout
  wire :trap_e, width: 8
  wire :trap_b_in, width: 8
  wire :trap_w_in, width: 8
  wire :trap_w1_in, width: 8
  wire :tpt, width: 8
  wire :trap_m, width: 8
  wire :trap_b, width: 8
  wire :trap_w, width: 8
  wire :trap_w1, width: 8
  wire :tp1_scanin
  wire :tp1_scanout
  wire :trap_hold_in, width: 8
  wire :trap_hold, width: 8
  wire :br_scanin
  wire :br_scanout
  wire :ph_br_may_trap_m, width: 8
  wire :ifu_fl_b, width: 2
  wire :fl_w, width: 2
  wire :trap_w1_final, width: 8
  wire :tlu_fl_w1, width: 2
  wire :async, width: 8
  wire :ti_e2m_scanin
  wire :ti_e2m_scanout
  wire :ph_incr_m, width: 8
  wire :pl_incr_m, width: 8
  wire :ph_i_m, width: 8
  wire :pl_i_m, width: 8
  wire :ti_m2b_scanin
  wire :ti_m2b_scanout
  wire :ph_incr_b, width: 8
  wire :pl_incr_b, width: 8
  wire :ph_i_b, width: 8
  wire :pl_i_b, width: 8
  wire :ti_b2w_scanin
  wire :ti_b2w_scanout
  wire :ph_incr_w, width: 8
  wire :pl_incr_w, width: 8
  wire :ph_i_w, width: 8
  wire :pl_i_w, width: 8
  wire :ti_w2w1_scanin
  wire :ti_w2w1_scanout
  wire :ph_incr_w1, width: 8
  wire :pl_incr_w1, width: 8
  wire :flush_h, width: 8
  wire :flush_l, width: 8
  wire :ph_final_incr_w1, width: 8
  wire :pl_final_incr_w1, width: 8
  wire :pic_std_w1, width: 8
  wire :pic_st_dout, width: 8
  wire :pic_st_din, width: 8
  wire :pic_st_scanin
  wire :pic_st_scanout
  wire :t0h_din, width: 4
  wire :t0h_dout, width: 4
  wire :t0h_scanin
  wire :t0h_scanout
  wire :t1h_din, width: 4
  wire :t1h_dout, width: 4
  wire :t1h_scanin
  wire :t1h_scanout
  wire :t2h_din, width: 4
  wire :t2h_dout, width: 4
  wire :t2h_scanin
  wire :t2h_scanout
  wire :t3h_din, width: 4
  wire :t3h_dout, width: 4
  wire :t3h_scanin
  wire :t3h_scanout
  wire :t4h_din, width: 4
  wire :t4h_dout, width: 4
  wire :t4h_scanin
  wire :t4h_scanout
  wire :t5h_din, width: 4
  wire :t5h_dout, width: 4
  wire :t5h_scanin
  wire :t5h_scanout
  wire :t6h_din, width: 4
  wire :t6h_dout, width: 4
  wire :t6h_scanin
  wire :t6h_scanout
  wire :t7h_din, width: 4
  wire :t7h_dout, width: 4
  wire :t7h_scanin
  wire :t7h_scanout
  wire :t0l_din, width: 4
  wire :t0l_dout, width: 4
  wire :t0l_scanin
  wire :t0l_scanout
  wire :t1l_din, width: 4
  wire :t1l_dout, width: 4
  wire :t1l_scanin
  wire :t1l_scanout
  wire :t2l_din, width: 4
  wire :t2l_dout, width: 4
  wire :t2l_scanin
  wire :t2l_scanout
  wire :t3l_din, width: 4
  wire :t3l_dout, width: 4
  wire :t3l_scanin
  wire :t3l_scanout
  wire :t4l_din, width: 4
  wire :t4l_dout, width: 4
  wire :t4l_scanin
  wire :t4l_scanout
  wire :t5l_din, width: 4
  wire :t5l_dout, width: 4
  wire :t5l_scanin
  wire :t5l_scanout
  wire :t6l_din, width: 4
  wire :t6l_dout, width: 4
  wire :t6l_scanin
  wire :t6l_scanout
  wire :t7l_din, width: 4
  wire :t7l_dout, width: 4
  wire :t7l_scanin
  wire :t7l_scanout
  wire :pich07_add_in_w1, width: 4
  wire :incr_asi, width: 8
  wire :picl07_add_in_w1, width: 4
  wire :accum_scanin
  wire :accum_scanout
  wire :asi_cntrl_h, width: 8
  wire :asi_cntrl, width: 5
  wire :asr
  wire :asr_rd
  wire :asi_ctl_ndata
  wire :asr_wr
  wire :pcr
  wire :pic
  wire :pic_rd
  wire :pic_wr
  wire :pcr_rd
  wire :pcr_wr
  wire :tid, width: 8
  wire :asr_priv, width: 8
  wire :priv_ex
  wire :pmu_op
  wire :l1clk_pm4
  wire :asi_scanin
  wire :asi_scanout
  wire :p_rd
  wire :pc_rd
  wire :pc_wr
  wire :pcr0_read, width: 32
  wire :pcr1_read, width: 32
  wire :pcr2_read, width: 32
  wire :pcr3_read, width: 32
  wire :pcr4_read, width: 32
  wire :pcr5_read, width: 32
  wire :pcr6_read, width: 32
  wire :pcr7_read, width: 32
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :pwrm_din, width: 5
  wire :pwrm_dout, width: 5
  wire :sleep_cnt_dout, width: 4
  wire :ov_busy_clkgen_l1en
  wire :hpstate_din, width: 16
  wire :hpstate_dout, width: 16
  wire :events_din, width: 66
  wire :events_dout, width: 66
  wire :lsutid_din, width: 9
  wire :lsutid_dout, width: 9
  wire :wr_pcr_clkgen_l1en
  wire :pcr0_dout_2, width: 30
  wire :pcr0_ov_dout, width: 2
  wire :pcr1_dout_2, width: 30
  wire :pcr1_ov_dout, width: 2
  wire :pcr2_dout_2, width: 30
  wire :pcr2_ov_dout, width: 2
  wire :pcr3_dout_2, width: 30
  wire :pcr3_ov_dout, width: 2
  wire :pcr4_dout_2, width: 30
  wire :pcr4_ov_dout, width: 2
  wire :pcr5_dout_2, width: 30
  wire :pcr5_ov_dout, width: 2
  wire :pcr6_dout_2, width: 30
  wire :pcr6_ov_dout, width: 2
  wire :pcr7_dout_2, width: 30
  wire :pcr7_ov_dout, width: 2
  wire :pcr_ov_del_din, width: 16
  wire :pcr_ov_del_dout, width: 16
  wire :lsu_e2m_din, width: 28
  wire :lsu_e2m_dout, width: 28
  wire :tp_din, width: 32
  wire :tp_dout, width: 32
  wire :tp1_dout, width: 8
  wire :br_din, width: 24
  wire :br_dout, width: 24
  wire :ti_e2m_din, width: 18
  wire :ti_e2m_dout, width: 18
  wire :ti_m2b_din, width: 18
  wire :ti_m2b_dout, width: 18
  wire :ti_b2w_din, width: 18
  wire :ti_b2w_dout, width: 18
  wire :ti_w2w1_din, width: 18
  wire :ti_w2w1_dout, width: 18
  wire :pic_st_dout_2, width: 8
  wire :t0h_dout_2, width: 4
  wire :t1h_dout_2, width: 4
  wire :t2h_dout_2, width: 4
  wire :t3h_dout_2, width: 4
  wire :t4h_dout_2, width: 4
  wire :t5h_dout_2, width: 4
  wire :t6h_dout_2, width: 4
  wire :t7h_dout_2, width: 4
  wire :t0l_dout_2, width: 4
  wire :t1l_dout_2, width: 4
  wire :t2l_dout_2, width: 4
  wire :t3l_dout_2, width: 4
  wire :t4l_dout_2, width: 4
  wire :t5l_dout_2, width: 4
  wire :t6l_dout_2, width: 4
  wire :t7l_dout_2, width: 4
  wire :accum_din, width: 8
  wire :accum_dout, width: 8
  wire :asi_din, width: 14
  wire :asi_dout, width: 14
  wire :th_0_0
  wire :th_1_1
  wire :th_2_2
  wire :th_3_3
  wire :th_4_4
  wire :th_5_5
  wire :th_6_6
  wire :th_7_7
  wire :cwq_tid_0_0
  wire :cwq_tid_1_1
  wire :cwq_tid_2_2
  wire :cwq_tid_3_3
  wire :cwq_tid_4_4
  wire :cwq_tid_5_5
  wire :cwq_tid_6_6
  wire :cwq_tid_7_7
  wire :ma_tid_0_0
  wire :ma_tid_1_1
  wire :ma_tid_2_2
  wire :ma_tid_3_3
  wire :ma_tid_4_4
  wire :ma_tid_5_5
  wire :ma_tid_6_6
  wire :ma_tid_7_7
  wire :dcm_0_0
  wire :dcm_1_1
  wire :dcm_2_2
  wire :dcm_3_3
  wire :dcm_4_4
  wire :dcm_5_5
  wire :dcm_6_6
  wire :dcm_7_7
  wire :dtm_0_0
  wire :dtm_1_1
  wire :dtm_2_2
  wire :dtm_3_3
  wire :dtm_4_4
  wire :dtm_5_5
  wire :dtm_6_6
  wire :dtm_7_7
  wire :l2m_0_0
  wire :l2m_1_1
  wire :l2m_2_2
  wire :l2m_3_3
  wire :l2m_4_4
  wire :l2m_5_5
  wire :l2m_6_6
  wire :l2m_7_7
  wire :pcr0_dout_16_0, width: 17
  wire :pcr0_dout_18_18
  wire :pcr0_dout_29_19, width: 11
  wire :pcr0_dout_31_31
  wire :pcr1_dout_16_0, width: 17
  wire :pcr1_dout_18_18
  wire :pcr1_dout_29_19, width: 11
  wire :pcr1_dout_31_31
  wire :pcr2_dout_16_0, width: 17
  wire :pcr2_dout_18_18
  wire :pcr2_dout_29_19, width: 11
  wire :pcr2_dout_31_31
  wire :pcr3_dout_16_0, width: 17
  wire :pcr3_dout_18_18
  wire :pcr3_dout_29_19, width: 11
  wire :pcr3_dout_31_31
  wire :pcr4_dout_16_0, width: 17
  wire :pcr4_dout_18_18
  wire :pcr4_dout_29_19, width: 11
  wire :pcr4_dout_31_31
  wire :pcr5_dout_16_0, width: 17
  wire :pcr5_dout_18_18
  wire :pcr5_dout_29_19, width: 11
  wire :pcr5_dout_31_31
  wire :pcr6_dout_16_0, width: 17
  wire :pcr6_dout_18_18
  wire :pcr6_dout_29_19, width: 11
  wire :pcr6_dout_31_31
  wire :pcr7_dout_16_0, width: 17
  wire :pcr7_dout_18_18
  wire :pcr7_dout_29_19, width: 11
  wire :pcr7_dout_31_31
  wire :p_cnt_en_0_0
  wire :p_cnt_en_1_1
  wire :p_cnt_en_2_2
  wire :p_cnt_en_3_3
  wire :p_cnt_en_4_4
  wire :p_cnt_en_5_5
  wire :p_cnt_en_6_6
  wire :p_cnt_en_7_7
  wire :ph_all_idle_0_0
  wire :ph_all_idle_1_1
  wire :ph_all_idle_2_2
  wire :ph_all_idle_3_3
  wire :ph_all_idle_4_4
  wire :ph_all_idle_5_5
  wire :ph_all_idle_6_6
  wire :ph_all_idle_7_7
  wire :ph_ig_0_0
  wire :ph_ig_1_1
  wire :ph_ig_2_2
  wire :ph_ig_3_3
  wire :ph_ig_4_4
  wire :ph_ig_5_5
  wire :ph_ig_6_6
  wire :ph_ig_7_7
  wire :ph_cg_0_0
  wire :ph_cg_1_1
  wire :ph_cg_2_2
  wire :ph_cg_3_3
  wire :ph_cg_4_4
  wire :ph_cg_5_5
  wire :ph_cg_6_6
  wire :ph_cg_7_7
  wire :ph_mm_0_0
  wire :ph_mm_1_1
  wire :ph_mm_2_2
  wire :ph_mm_3_3
  wire :ph_mm_4_4
  wire :ph_mm_5_5
  wire :ph_mm_6_6
  wire :ph_mm_7_7
  wire :ph_xb_0_0
  wire :ph_xb_1_1
  wire :ph_xb_2_2
  wire :ph_xb_3_3
  wire :ph_xb_4_4
  wire :ph_xb_5_5
  wire :ph_xb_6_6
  wire :ph_xb_7_7
  wire :ph_so_0_0
  wire :ph_so_1_1
  wire :ph_so_2_2
  wire :ph_so_3_3
  wire :ph_so_4_4
  wire :ph_so_5_5
  wire :ph_so_6_6
  wire :ph_so_7_7
  wire :ph_sb_0_0
  wire :ph_sb_1_1
  wire :ph_sb_2_2
  wire :ph_sb_3_3
  wire :ph_sb_4_4
  wire :ph_sb_5_5
  wire :ph_sb_6_6
  wire :ph_sb_7_7
  wire :pl_all_idle_0_0
  wire :pl_all_idle_1_1
  wire :pl_all_idle_2_2
  wire :pl_all_idle_3_3
  wire :pl_all_idle_4_4
  wire :pl_all_idle_5_5
  wire :pl_all_idle_6_6
  wire :pl_all_idle_7_7
  wire :pl_ig_0_0
  wire :pl_ig_1_1
  wire :pl_ig_2_2
  wire :pl_ig_3_3
  wire :pl_ig_4_4
  wire :pl_ig_5_5
  wire :pl_ig_6_6
  wire :pl_ig_7_7
  wire :pl_cg_0_0
  wire :pl_cg_1_1
  wire :pl_cg_2_2
  wire :pl_cg_3_3
  wire :pl_cg_4_4
  wire :pl_cg_5_5
  wire :pl_cg_6_6
  wire :pl_cg_7_7
  wire :pl_mm_0_0
  wire :pl_mm_1_1
  wire :pl_mm_2_2
  wire :pl_mm_3_3
  wire :pl_mm_4_4
  wire :pl_mm_5_5
  wire :pl_mm_6_6
  wire :pl_mm_7_7
  wire :pl_xb_0_0
  wire :pl_xb_1_1
  wire :pl_xb_2_2
  wire :pl_xb_3_3
  wire :pl_xb_4_4
  wire :pl_xb_5_5
  wire :pl_xb_6_6
  wire :pl_xb_7_7
  wire :pl_so_0_0
  wire :pl_so_1_1
  wire :pl_so_2_2
  wire :pl_so_3_3
  wire :pl_so_4_4
  wire :pl_so_5_5
  wire :pl_so_6_6
  wire :pl_so_7_7
  wire :pl_sb_0_0
  wire :pl_sb_1_1
  wire :pl_sb_2_2
  wire :pl_sb_3_3
  wire :pl_sb_4_4
  wire :pl_sb_5_5
  wire :pl_sb_6_6
  wire :pl_sb_7_7
  wire :t_0_0
  wire :t_1_1
  wire :t_2_2
  wire :t_3_3
  wire :t_4_4
  wire :t_5_5
  wire :t_6_6
  wire :t_7_7
  wire :ph_ige_0_0
  wire :ph_ige_1_1
  wire :ph_ige_2_2
  wire :ph_ige_3_3
  wire :ph_ige_4_4
  wire :ph_ige_5_5
  wire :ph_ige_6_6
  wire :ph_ige_7_7
  wire :pl_ige_0_0
  wire :pl_ige_1_1
  wire :pl_ige_2_2
  wire :pl_ige_3_3
  wire :pl_ige_4_4
  wire :pl_ige_5_5
  wire :pl_ige_6_6
  wire :pl_ige_7_7
  wire :ph_bre_0_0
  wire :ph_bre_1_1
  wire :ph_bre_2_2
  wire :ph_bre_3_3
  wire :ph_bre_4_4
  wire :ph_bre_5_5
  wire :ph_bre_6_6
  wire :ph_bre_7_7
  wire :pl_bre_0_0
  wire :pl_bre_1_1
  wire :pl_bre_2_2
  wire :pl_bre_3_3
  wire :pl_bre_4_4
  wire :pl_bre_5_5
  wire :pl_bre_6_6
  wire :pl_bre_7_7
  wire :dcm_he_0_0
  wire :dcm_he_1_1
  wire :dcm_he_2_2
  wire :dcm_he_3_3
  wire :dcm_he_4_4
  wire :dcm_he_5_5
  wire :dcm_he_6_6
  wire :dcm_he_7_7
  wire :dtm_he_0_0
  wire :dtm_he_1_1
  wire :dtm_he_2_2
  wire :dtm_he_3_3
  wire :dtm_he_4_4
  wire :dtm_he_5_5
  wire :dtm_he_6_6
  wire :dtm_he_7_7
  wire :l2m_he_0_0
  wire :l2m_he_1_1
  wire :l2m_he_2_2
  wire :l2m_he_3_3
  wire :l2m_he_4_4
  wire :l2m_he_5_5
  wire :l2m_he_6_6
  wire :l2m_he_7_7
  wire :dcm_le_0_0
  wire :dcm_le_1_1
  wire :dcm_le_2_2
  wire :dcm_le_3_3
  wire :dcm_le_4_4
  wire :dcm_le_5_5
  wire :dcm_le_6_6
  wire :dcm_le_7_7
  wire :dtm_le_0_0
  wire :dtm_le_1_1
  wire :dtm_le_2_2
  wire :dtm_le_3_3
  wire :dtm_le_4_4
  wire :dtm_le_5_5
  wire :dtm_le_6_6
  wire :dtm_le_7_7
  wire :l2m_le_0_0
  wire :l2m_le_1_1
  wire :l2m_le_2_2
  wire :l2m_le_3_3
  wire :l2m_le_4_4
  wire :l2m_le_5_5
  wire :l2m_le_6_6
  wire :l2m_le_7_7
  wire :ph_icge_0_0
  wire :ph_icge_1_1
  wire :ph_icge_2_2
  wire :ph_icge_3_3
  wire :ph_icge_4_4
  wire :ph_icge_5_5
  wire :ph_icge_6_6
  wire :ph_icge_7_7
  wire :pl_icge_0_0
  wire :pl_icge_1_1
  wire :pl_icge_2_2
  wire :pl_icge_3_3
  wire :pl_icge_4_4
  wire :pl_icge_5_5
  wire :pl_icge_6_6
  wire :pl_icge_7_7
  wire :mm_tid_0_0
  wire :mm_tid_1_1
  wire :mm_tid_2_2
  wire :mm_tid_3_3
  wire :mm_tid_4_4
  wire :mm_tid_5_5
  wire :mm_tid_6_6
  wire :mm_tid_7_7
  wire :ph_mme_0_0
  wire :ph_mme_1_1
  wire :ph_mme_2_2
  wire :ph_mme_3_3
  wire :ph_mme_4_4
  wire :ph_mme_5_5
  wire :ph_mme_6_6
  wire :ph_mme_7_7
  wire :pl_mme_0_0
  wire :pl_mme_1_1
  wire :pl_mme_2_2
  wire :pl_mme_3_3
  wire :pl_mme_4_4
  wire :pl_mme_5_5
  wire :pl_mme_6_6
  wire :pl_mme_7_7
  wire :xb_0_0
  wire :xb_1_1
  wire :xb_2_2
  wire :xb_3_3
  wire :xb_4_4
  wire :xb_5_5
  wire :ph_xbe_0_0
  wire :ph_xbe_1_1
  wire :ph_xbe_2_2
  wire :ph_xbe_3_3
  wire :ph_xbe_4_4
  wire :ph_xbe_5_5
  wire :ph_xbe_6_6
  wire :ph_xbe_7_7
  wire :pl_xbe_0_0
  wire :pl_xbe_1_1
  wire :pl_xbe_2_2
  wire :pl_xbe_3_3
  wire :pl_xbe_4_4
  wire :pl_xbe_5_5
  wire :pl_xbe_6_6
  wire :pl_xbe_7_7
  wire :ph_soe_0_0
  wire :ph_soe_1_1
  wire :ph_soe_2_2
  wire :ph_soe_3_3
  wire :ph_soe_4_4
  wire :ph_soe_5_5
  wire :ph_soe_6_6
  wire :ph_soe_7_7
  wire :pl_soe_0_0
  wire :pl_soe_1_1
  wire :pl_soe_2_2
  wire :pl_soe_3_3
  wire :pl_soe_4_4
  wire :pl_soe_5_5
  wire :pl_soe_6_6
  wire :pl_soe_7_7
  wire :ph_sbe_0_0
  wire :ph_sbe_1_1
  wire :ph_sbe_2_2
  wire :ph_sbe_3_3
  wire :ph_sbe_4_4
  wire :ph_sbe_5_5
  wire :ph_sbe_6_6
  wire :ph_sbe_7_7
  wire :pl_sbe_0_0
  wire :pl_sbe_1_1
  wire :pl_sbe_2_2
  wire :pl_sbe_3_3
  wire :pl_sbe_4_4
  wire :pl_sbe_5_5
  wire :pl_sbe_6_6
  wire :pl_sbe_7_7
  wire :pich_wrap_0_0
  wire :pich_wrap_1_1
  wire :pich_wrap_2_2
  wire :pich_wrap_3_3
  wire :pich_wrap_4_4
  wire :pich_wrap_5_5
  wire :pich_wrap_6_6
  wire :pich_wrap_7_7
  wire :picl_wrap_0_0
  wire :picl_wrap_1_1
  wire :picl_wrap_2_2
  wire :picl_wrap_3_3
  wire :picl_wrap_4_4
  wire :picl_wrap_5_5
  wire :picl_wrap_6_6
  wire :picl_wrap_7_7
  wire :disable_l_0_0
  wire :disable_l_1_1
  wire :disable_l_2_2
  wire :disable_l_3_3
  wire :disable_l_4_4
  wire :disable_l_5_5
  wire :disable_l_6_6
  wire :disable_l_7_7
  wire :disable_h_0_0
  wire :disable_h_1_1
  wire :disable_h_2_2
  wire :disable_h_3_3
  wire :disable_h_4_4
  wire :disable_h_5_5
  wire :disable_h_6_6
  wire :disable_h_7_7

  instance :clkgen, PmuPctCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :pwrm, PmuPctCtlMsffCtlMacroWidth5
  port :pwrm_din => [:pwrm, :din]
  port :l1clk => [:pwrm, :l1clk]
  port :pwrm_scanin => [:pwrm, :scan_in]
  port :siclk => [:pwrm, :siclk]
  port :soclk => [:pwrm, :soclk]
  port [:pwrm, :dout] => :pwrm_dout
  port [:pwrm, :scan_out] => :pwrm_scanout

  instance :sleep_cnt, PmuPctCtlMsffCtlMacroWidth4
  port :sleep_cntr_din => [:sleep_cnt, :din]
  port :l1clk => [:sleep_cnt, :l1clk]
  port :sleep_cnt_scanin => [:sleep_cnt, :scan_in]
  port :siclk => [:sleep_cnt, :siclk]
  port :soclk => [:sleep_cnt, :soclk]
  port [:sleep_cnt, :dout] => :sleep_cnt_dout
  port [:sleep_cnt, :scan_out] => :sleep_cnt_scanout

  instance :pmu_busy_clkgen, PmuPctCtlL1clkhdrCtlMacro
  port :l2clk => [:pmu_busy_clkgen, :l2clk]
  port :l1b => [:pmu_busy_clkgen, :l1en]
  port :pce_ov => [:pmu_busy_clkgen, :pce_ov]
  port :stop => [:pmu_busy_clkgen, :stop]
  port :se => [:pmu_busy_clkgen, :se]
  port [:pmu_busy_clkgen, :l1clk] => :l1clk_pm1

  instance :ov_busy_clkgen, PmuPctCtlL1clkhdrCtlMacro
  port :l2clk => [:ov_busy_clkgen, :l2clk]
  port :ov_busy_clkgen_l1en => [:ov_busy_clkgen, :l1en]
  port :pce_ov => [:ov_busy_clkgen, :pce_ov]
  port :stop => [:ov_busy_clkgen, :stop]
  port :se => [:ov_busy_clkgen, :se]
  port [:ov_busy_clkgen, :l1clk] => :l1clk_pm2

  instance :hpstate, PmuPctCtlMsffCtlMacroWidth16
  port :hpstate_din => [:hpstate, :din]
  port :l1clk => [:hpstate, :l1clk]
  port :hpstate_scanin => [:hpstate, :scan_in]
  port :siclk => [:hpstate, :siclk]
  port :soclk => [:hpstate, :soclk]
  port [:hpstate, :dout] => :hpstate_dout
  port [:hpstate, :scan_out] => :hpstate_scanout

  instance :events, PmuPctCtlMsffCtlMacroWidth66
  port :events_din => [:events, :din]
  port :l1clk_pm1 => [:events, :l1clk]
  port :events_scanin => [:events, :scan_in]
  port :siclk => [:events, :siclk]
  port :soclk => [:events, :soclk]
  port [:events, :dout] => :events_dout
  port [:events, :scan_out] => :events_scanout

  instance :lsutid, PmuPctCtlMsffCtlMacroWidth9
  port :lsutid_din => [:lsutid, :din]
  port :l1clk_pm1 => [:lsutid, :l1clk]
  port :lsutid_scanin => [:lsutid, :scan_in]
  port :siclk => [:lsutid, :siclk]
  port :soclk => [:lsutid, :soclk]
  port [:lsutid, :dout] => :lsutid_dout
  port [:lsutid, :scan_out] => :lsutid_scanout

  instance :wr_pcr_clkgen, PmuPctCtlL1clkhdrCtlMacro
  port :l2clk => [:wr_pcr_clkgen, :l2clk]
  port :wr_pcr_clkgen_l1en => [:wr_pcr_clkgen, :l1en]
  port :pce_ov => [:wr_pcr_clkgen, :pce_ov]
  port :stop => [:wr_pcr_clkgen, :stop]
  port :se => [:wr_pcr_clkgen, :se]
  port [:wr_pcr_clkgen, :l1clk] => :l1clk_pm3

  instance :pcr0, PmuPctCtlMsffCtlMacroWidth30
  port :pcr0_din => [:pcr0, :din]
  port :l1clk_pm3 => [:pcr0, :l1clk]
  port :pcr0_scanin => [:pcr0, :scan_in]
  port :siclk => [:pcr0, :siclk]
  port :soclk => [:pcr0, :soclk]
  port [:pcr0, :dout] => :pcr0_dout_2
  port [:pcr0, :scan_out] => :pcr0_scanout

  instance :pcr0_ov, PmuPctCtlMsffCtlMacroWidth2
  port :x0 => [:pcr0_ov, :din]
  port :l1clk_pm2 => [:pcr0_ov, :l1clk]
  port :pcr0_ov_scanin => [:pcr0_ov, :scan_in]
  port :siclk => [:pcr0_ov, :siclk]
  port :soclk => [:pcr0_ov, :soclk]
  port [:pcr0_ov, :dout] => :pcr0_ov_dout
  port [:pcr0_ov, :scan_out] => :pcr0_ov_scanout

  instance :pcr1, PmuPctCtlMsffCtlMacroWidth30
  port :pcr1_din => [:pcr1, :din]
  port :l1clk_pm3 => [:pcr1, :l1clk]
  port :pcr1_scanin => [:pcr1, :scan_in]
  port :siclk => [:pcr1, :siclk]
  port :soclk => [:pcr1, :soclk]
  port [:pcr1, :dout] => :pcr1_dout_2
  port [:pcr1, :scan_out] => :pcr1_scanout

  instance :pcr1_ov, PmuPctCtlMsffCtlMacroWidth2
  port :x1 => [:pcr1_ov, :din]
  port :l1clk_pm2 => [:pcr1_ov, :l1clk]
  port :pcr1_ov_scanin => [:pcr1_ov, :scan_in]
  port :siclk => [:pcr1_ov, :siclk]
  port :soclk => [:pcr1_ov, :soclk]
  port [:pcr1_ov, :dout] => :pcr1_ov_dout
  port [:pcr1_ov, :scan_out] => :pcr1_ov_scanout

  instance :pcr2, PmuPctCtlMsffCtlMacroWidth30
  port :pcr2_din => [:pcr2, :din]
  port :l1clk_pm3 => [:pcr2, :l1clk]
  port :pcr2_scanin => [:pcr2, :scan_in]
  port :siclk => [:pcr2, :siclk]
  port :soclk => [:pcr2, :soclk]
  port [:pcr2, :dout] => :pcr2_dout_2
  port [:pcr2, :scan_out] => :pcr2_scanout

  instance :pcr2_ov, PmuPctCtlMsffCtlMacroWidth2
  port :x2 => [:pcr2_ov, :din]
  port :l1clk_pm2 => [:pcr2_ov, :l1clk]
  port :pcr2_ov_scanin => [:pcr2_ov, :scan_in]
  port :siclk => [:pcr2_ov, :siclk]
  port :soclk => [:pcr2_ov, :soclk]
  port [:pcr2_ov, :dout] => :pcr2_ov_dout
  port [:pcr2_ov, :scan_out] => :pcr2_ov_scanout

  instance :pcr3, PmuPctCtlMsffCtlMacroWidth30
  port :pcr3_din => [:pcr3, :din]
  port :l1clk_pm3 => [:pcr3, :l1clk]
  port :pcr3_scanin => [:pcr3, :scan_in]
  port :siclk => [:pcr3, :siclk]
  port :soclk => [:pcr3, :soclk]
  port [:pcr3, :dout] => :pcr3_dout_2
  port [:pcr3, :scan_out] => :pcr3_scanout

  instance :pcr3_ov, PmuPctCtlMsffCtlMacroWidth2
  port :x3 => [:pcr3_ov, :din]
  port :l1clk_pm2 => [:pcr3_ov, :l1clk]
  port :pcr3_ov_scanin => [:pcr3_ov, :scan_in]
  port :siclk => [:pcr3_ov, :siclk]
  port :soclk => [:pcr3_ov, :soclk]
  port [:pcr3_ov, :dout] => :pcr3_ov_dout
  port [:pcr3_ov, :scan_out] => :pcr3_ov_scanout

  instance :pcr4, PmuPctCtlMsffCtlMacroWidth30
  port :pcr4_din => [:pcr4, :din]
  port :l1clk_pm3 => [:pcr4, :l1clk]
  port :pcr4_scanin => [:pcr4, :scan_in]
  port :siclk => [:pcr4, :siclk]
  port :soclk => [:pcr4, :soclk]
  port [:pcr4, :dout] => :pcr4_dout_2
  port [:pcr4, :scan_out] => :pcr4_scanout

  instance :pcr4_ov, PmuPctCtlMsffCtlMacroWidth2
  port :x4 => [:pcr4_ov, :din]
  port :l1clk_pm2 => [:pcr4_ov, :l1clk]
  port :pcr4_ov_scanin => [:pcr4_ov, :scan_in]
  port :siclk => [:pcr4_ov, :siclk]
  port :soclk => [:pcr4_ov, :soclk]
  port [:pcr4_ov, :dout] => :pcr4_ov_dout
  port [:pcr4_ov, :scan_out] => :pcr4_ov_scanout

  instance :pcr5, PmuPctCtlMsffCtlMacroWidth30
  port :pcr5_din => [:pcr5, :din]
  port :l1clk_pm3 => [:pcr5, :l1clk]
  port :pcr5_scanin => [:pcr5, :scan_in]
  port :siclk => [:pcr5, :siclk]
  port :soclk => [:pcr5, :soclk]
  port [:pcr5, :dout] => :pcr5_dout_2
  port [:pcr5, :scan_out] => :pcr5_scanout

  instance :pcr5_ov, PmuPctCtlMsffCtlMacroWidth2
  port :x5 => [:pcr5_ov, :din]
  port :l1clk_pm2 => [:pcr5_ov, :l1clk]
  port :pcr5_ov_scanin => [:pcr5_ov, :scan_in]
  port :siclk => [:pcr5_ov, :siclk]
  port :soclk => [:pcr5_ov, :soclk]
  port [:pcr5_ov, :dout] => :pcr5_ov_dout
  port [:pcr5_ov, :scan_out] => :pcr5_ov_scanout

  instance :pcr6, PmuPctCtlMsffCtlMacroWidth30
  port :pcr6_din => [:pcr6, :din]
  port :l1clk_pm3 => [:pcr6, :l1clk]
  port :pcr6_scanin => [:pcr6, :scan_in]
  port :siclk => [:pcr6, :siclk]
  port :soclk => [:pcr6, :soclk]
  port [:pcr6, :dout] => :pcr6_dout_2
  port [:pcr6, :scan_out] => :pcr6_scanout

  instance :pcr6_ov, PmuPctCtlMsffCtlMacroWidth2
  port :x6 => [:pcr6_ov, :din]
  port :l1clk_pm2 => [:pcr6_ov, :l1clk]
  port :pcr6_ov_scanin => [:pcr6_ov, :scan_in]
  port :siclk => [:pcr6_ov, :siclk]
  port :soclk => [:pcr6_ov, :soclk]
  port [:pcr6_ov, :dout] => :pcr6_ov_dout
  port [:pcr6_ov, :scan_out] => :pcr6_ov_scanout

  instance :pcr7, PmuPctCtlMsffCtlMacroWidth30
  port :pcr7_din => [:pcr7, :din]
  port :l1clk_pm3 => [:pcr7, :l1clk]
  port :pcr7_scanin => [:pcr7, :scan_in]
  port :siclk => [:pcr7, :siclk]
  port :soclk => [:pcr7, :soclk]
  port [:pcr7, :dout] => :pcr7_dout_2
  port [:pcr7, :scan_out] => :pcr7_scanout

  instance :pcr7_ov, PmuPctCtlMsffCtlMacroWidth2
  port :x7 => [:pcr7_ov, :din]
  port :l1clk_pm2 => [:pcr7_ov, :l1clk]
  port :pcr7_ov_scanin => [:pcr7_ov, :scan_in]
  port :siclk => [:pcr7_ov, :siclk]
  port :soclk => [:pcr7_ov, :soclk]
  port [:pcr7_ov, :dout] => :pcr7_ov_dout
  port [:pcr7_ov, :scan_out] => :pcr7_ov_scanout

  instance :pcr_ov_del, PmuPctCtlMsffCtlMacroWidth16
  port :pcr_ov_del_din => [:pcr_ov_del, :din]
  port :l1clk => [:pcr_ov_del, :l1clk]
  port :pcr_ov_del_scanin => [:pcr_ov_del, :scan_in]
  port :siclk => [:pcr_ov_del, :siclk]
  port :soclk => [:pcr_ov_del, :soclk]
  port [:pcr_ov_del, :dout] => :pcr_ov_del_dout
  port [:pcr_ov_del, :scan_out] => :pcr_ov_del_scanout

  instance :lsu_e2m, PmuPctCtlMsffCtlMacroWidth28
  port :lsu_e2m_din => [:lsu_e2m, :din]
  port :l1clk_pm1 => [:lsu_e2m, :l1clk]
  port :lsu_e2m_scanin => [:lsu_e2m, :scan_in]
  port :siclk => [:lsu_e2m, :siclk]
  port :soclk => [:lsu_e2m, :soclk]
  port [:lsu_e2m, :dout] => :lsu_e2m_dout
  port [:lsu_e2m, :scan_out] => :lsu_e2m_scanout

  instance :tp, PmuPctCtlMsffCtlMacroWidth32
  port :tp_din => [:tp, :din]
  port :l1clk_pm1 => [:tp, :l1clk]
  port :tp_scanin => [:tp, :scan_in]
  port :siclk => [:tp, :siclk]
  port :soclk => [:tp, :soclk]
  port [:tp, :dout] => :tp_dout
  port [:tp, :scan_out] => :tp_scanout

  instance :tp1, PmuPctCtlMsffCtlMacroWidth8
  port :trap_hold_in => [:tp1, :din]
  port :l1clk => [:tp1, :l1clk]
  port :tp1_scanin => [:tp1, :scan_in]
  port :siclk => [:tp1, :siclk]
  port :soclk => [:tp1, :soclk]
  port [:tp1, :dout] => :tp1_dout
  port [:tp1, :scan_out] => :tp1_scanout

  instance :br, PmuPctCtlMsffCtlMacroWidth24
  port :br_din => [:br, :din]
  port :l1clk_pm1 => [:br, :l1clk]
  port :br_scanin => [:br, :scan_in]
  port :siclk => [:br, :siclk]
  port :soclk => [:br, :soclk]
  port [:br, :dout] => :br_dout
  port [:br, :scan_out] => :br_scanout

  instance :ti_e2m, PmuPctCtlMsffCtlMacroWidth18
  port :ti_e2m_din => [:ti_e2m, :din]
  port :l1clk_pm1 => [:ti_e2m, :l1clk]
  port :ti_e2m_scanin => [:ti_e2m, :scan_in]
  port :siclk => [:ti_e2m, :siclk]
  port :soclk => [:ti_e2m, :soclk]
  port [:ti_e2m, :dout] => :ti_e2m_dout
  port [:ti_e2m, :scan_out] => :ti_e2m_scanout

  instance :ti_m2b, PmuPctCtlMsffCtlMacroWidth18
  port :ti_m2b_din => [:ti_m2b, :din]
  port :l1clk_pm1 => [:ti_m2b, :l1clk]
  port :ti_m2b_scanin => [:ti_m2b, :scan_in]
  port :siclk => [:ti_m2b, :siclk]
  port :soclk => [:ti_m2b, :soclk]
  port [:ti_m2b, :dout] => :ti_m2b_dout
  port [:ti_m2b, :scan_out] => :ti_m2b_scanout

  instance :ti_b2w, PmuPctCtlMsffCtlMacroWidth18
  port :ti_b2w_din => [:ti_b2w, :din]
  port :l1clk_pm1 => [:ti_b2w, :l1clk]
  port :ti_b2w_scanin => [:ti_b2w, :scan_in]
  port :siclk => [:ti_b2w, :siclk]
  port :soclk => [:ti_b2w, :soclk]
  port [:ti_b2w, :dout] => :ti_b2w_dout
  port [:ti_b2w, :scan_out] => :ti_b2w_scanout

  instance :ti_w2w1, PmuPctCtlMsffCtlMacroWidth18
  port :ti_w2w1_din => [:ti_w2w1, :din]
  port :l1clk_pm1 => [:ti_w2w1, :l1clk]
  port :ti_w2w1_scanin => [:ti_w2w1, :scan_in]
  port :siclk => [:ti_w2w1, :siclk]
  port :soclk => [:ti_w2w1, :soclk]
  port [:ti_w2w1, :dout] => :ti_w2w1_dout
  port [:ti_w2w1, :scan_out] => :ti_w2w1_scanout

  instance :pic_st, PmuPctCtlMsffCtlMacroWidth8
  port :pic_st_din => [:pic_st, :din]
  port :l1clk_pm1 => [:pic_st, :l1clk]
  port :pic_st_scanin => [:pic_st, :scan_in]
  port :siclk => [:pic_st, :siclk]
  port :soclk => [:pic_st, :soclk]
  port [:pic_st, :dout] => :pic_st_dout_2
  port [:pic_st, :scan_out] => :pic_st_scanout

  instance :t0h, PmuPctCtlMsffCtlMacroWidth4
  port :t0h_din => [:t0h, :din]
  port :l1clk_pm1 => [:t0h, :l1clk]
  port :t0h_scanin => [:t0h, :scan_in]
  port :siclk => [:t0h, :siclk]
  port :soclk => [:t0h, :soclk]
  port [:t0h, :dout] => :t0h_dout_2
  port [:t0h, :scan_out] => :t0h_scanout

  instance :t1h, PmuPctCtlMsffCtlMacroWidth4
  port :t1h_din => [:t1h, :din]
  port :l1clk_pm1 => [:t1h, :l1clk]
  port :t1h_scanin => [:t1h, :scan_in]
  port :siclk => [:t1h, :siclk]
  port :soclk => [:t1h, :soclk]
  port [:t1h, :dout] => :t1h_dout_2
  port [:t1h, :scan_out] => :t1h_scanout

  instance :t2h, PmuPctCtlMsffCtlMacroWidth4
  port :t2h_din => [:t2h, :din]
  port :l1clk_pm1 => [:t2h, :l1clk]
  port :t2h_scanin => [:t2h, :scan_in]
  port :siclk => [:t2h, :siclk]
  port :soclk => [:t2h, :soclk]
  port [:t2h, :dout] => :t2h_dout_2
  port [:t2h, :scan_out] => :t2h_scanout

  instance :t3h, PmuPctCtlMsffCtlMacroWidth4
  port :t3h_din => [:t3h, :din]
  port :l1clk_pm1 => [:t3h, :l1clk]
  port :t3h_scanin => [:t3h, :scan_in]
  port :siclk => [:t3h, :siclk]
  port :soclk => [:t3h, :soclk]
  port [:t3h, :dout] => :t3h_dout_2
  port [:t3h, :scan_out] => :t3h_scanout

  instance :t4h, PmuPctCtlMsffCtlMacroWidth4
  port :t4h_din => [:t4h, :din]
  port :l1clk_pm1 => [:t4h, :l1clk]
  port :t4h_scanin => [:t4h, :scan_in]
  port :siclk => [:t4h, :siclk]
  port :soclk => [:t4h, :soclk]
  port [:t4h, :dout] => :t4h_dout_2
  port [:t4h, :scan_out] => :t4h_scanout

  instance :t5h, PmuPctCtlMsffCtlMacroWidth4
  port :t5h_din => [:t5h, :din]
  port :l1clk_pm1 => [:t5h, :l1clk]
  port :t5h_scanin => [:t5h, :scan_in]
  port :siclk => [:t5h, :siclk]
  port :soclk => [:t5h, :soclk]
  port [:t5h, :dout] => :t5h_dout_2
  port [:t5h, :scan_out] => :t5h_scanout

  instance :t6h, PmuPctCtlMsffCtlMacroWidth4
  port :t6h_din => [:t6h, :din]
  port :l1clk_pm1 => [:t6h, :l1clk]
  port :t6h_scanin => [:t6h, :scan_in]
  port :siclk => [:t6h, :siclk]
  port :soclk => [:t6h, :soclk]
  port [:t6h, :dout] => :t6h_dout_2
  port [:t6h, :scan_out] => :t6h_scanout

  instance :t7h, PmuPctCtlMsffCtlMacroWidth4
  port :t7h_din => [:t7h, :din]
  port :l1clk_pm1 => [:t7h, :l1clk]
  port :t7h_scanin => [:t7h, :scan_in]
  port :siclk => [:t7h, :siclk]
  port :soclk => [:t7h, :soclk]
  port [:t7h, :dout] => :t7h_dout_2
  port [:t7h, :scan_out] => :t7h_scanout

  instance :t0l, PmuPctCtlMsffCtlMacroWidth4
  port :t0l_din => [:t0l, :din]
  port :l1clk_pm1 => [:t0l, :l1clk]
  port :t0l_scanin => [:t0l, :scan_in]
  port :siclk => [:t0l, :siclk]
  port :soclk => [:t0l, :soclk]
  port [:t0l, :dout] => :t0l_dout_2
  port [:t0l, :scan_out] => :t0l_scanout

  instance :t1l, PmuPctCtlMsffCtlMacroWidth4
  port :t1l_din => [:t1l, :din]
  port :l1clk_pm1 => [:t1l, :l1clk]
  port :t1l_scanin => [:t1l, :scan_in]
  port :siclk => [:t1l, :siclk]
  port :soclk => [:t1l, :soclk]
  port [:t1l, :dout] => :t1l_dout_2
  port [:t1l, :scan_out] => :t1l_scanout

  instance :t2l, PmuPctCtlMsffCtlMacroWidth4
  port :t2l_din => [:t2l, :din]
  port :l1clk_pm1 => [:t2l, :l1clk]
  port :t2l_scanin => [:t2l, :scan_in]
  port :siclk => [:t2l, :siclk]
  port :soclk => [:t2l, :soclk]
  port [:t2l, :dout] => :t2l_dout_2
  port [:t2l, :scan_out] => :t2l_scanout

  instance :t3l, PmuPctCtlMsffCtlMacroWidth4
  port :t3l_din => [:t3l, :din]
  port :l1clk_pm1 => [:t3l, :l1clk]
  port :t3l_scanin => [:t3l, :scan_in]
  port :siclk => [:t3l, :siclk]
  port :soclk => [:t3l, :soclk]
  port [:t3l, :dout] => :t3l_dout_2
  port [:t3l, :scan_out] => :t3l_scanout

  instance :t4l, PmuPctCtlMsffCtlMacroWidth4
  port :t4l_din => [:t4l, :din]
  port :l1clk_pm1 => [:t4l, :l1clk]
  port :t4l_scanin => [:t4l, :scan_in]
  port :siclk => [:t4l, :siclk]
  port :soclk => [:t4l, :soclk]
  port [:t4l, :dout] => :t4l_dout_2
  port [:t4l, :scan_out] => :t4l_scanout

  instance :t5l, PmuPctCtlMsffCtlMacroWidth4
  port :t5l_din => [:t5l, :din]
  port :l1clk_pm1 => [:t5l, :l1clk]
  port :t5l_scanin => [:t5l, :scan_in]
  port :siclk => [:t5l, :siclk]
  port :soclk => [:t5l, :soclk]
  port [:t5l, :dout] => :t5l_dout_2
  port [:t5l, :scan_out] => :t5l_scanout

  instance :t6l, PmuPctCtlMsffCtlMacroWidth4
  port :t6l_din => [:t6l, :din]
  port :l1clk_pm1 => [:t6l, :l1clk]
  port :t6l_scanin => [:t6l, :scan_in]
  port :siclk => [:t6l, :siclk]
  port :soclk => [:t6l, :soclk]
  port [:t6l, :dout] => :t6l_dout_2
  port [:t6l, :scan_out] => :t6l_scanout

  instance :t7l, PmuPctCtlMsffCtlMacroWidth4
  port :t7l_din => [:t7l, :din]
  port :l1clk_pm1 => [:t7l, :l1clk]
  port :t7l_scanin => [:t7l, :scan_in]
  port :siclk => [:t7l, :siclk]
  port :soclk => [:t7l, :soclk]
  port [:t7l, :dout] => :t7l_dout_2
  port [:t7l, :scan_out] => :t7l_scanout

  instance :accum, PmuPctCtlMsffCtlMacroWidth8
  port :accum_din => [:accum, :din]
  port :l1clk_pm1 => [:accum, :l1clk]
  port :accum_scanin => [:accum, :scan_in]
  port :siclk => [:accum, :siclk]
  port :soclk => [:accum, :soclk]
  port [:accum, :dout] => :accum_dout
  port [:accum, :scan_out] => :accum_scanout

  instance :asi_busy_clkgen, PmuPctCtlL1clkhdrCtlMacro
  port :l2clk => [:asi_busy_clkgen, :l2clk]
  port :pmu_asi_clken => [:asi_busy_clkgen, :l1en]
  port :pce_ov => [:asi_busy_clkgen, :pce_ov]
  port :stop => [:asi_busy_clkgen, :stop]
  port :se => [:asi_busy_clkgen, :se]
  port [:asi_busy_clkgen, :l1clk] => :l1clk_pm4

  instance :asi, PmuPctCtlMsffCtlMacroWidth14
  port :asi_din => [:asi, :din]
  port :l1clk_pm4 => [:asi, :l1clk]
  port :asi_scanin => [:asi, :scan_in]
  port :siclk => [:asi, :siclk]
  port :soclk => [:asi, :soclk]
  port [:asi, :dout] => :asi_dout
  port [:asi, :scan_out] => :asi_scanout

  instance :spares, PmuPctCtlSpareCtlMacroNum12
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    _pmu_busy_1 = (((reduce_or(pcr7_dout_2[3..1]) | reduce_or(pcr6_dout_2[3..1])) | reduce_or(pcr5_dout_2[3..1])) | reduce_or(pcr4_dout_2[3..1]))
    _pmu_busy_2 = (((_pmu_busy_1 | reduce_or(pcr3_dout_2[3..1])) | reduce_or(pcr2_dout_2[3..1])) | reduce_or(pcr1_dout_2[3..1]))
    pmu_busy <= (_pmu_busy_2 | reduce_or(pcr0_dout_2[3..1]))
    _skip_wakeup_in_3 = (skip_wakeup | (((~pmu_busy) & pmu_pmen) & reduce_or(((p_wr.replicate(8) & atid) & pic_std_w2))))
    skip_wakeup_in <= ((~wakeup) & _skip_wakeup_in_3)
    wakeup <= (pmu_busy & (~pmu_busy_del_1))
    sleep <= ((((~pmu_busy) & pmu_busy_del_1) & pmu_pmen) | ((pmu_pmen & (~pmu_pmen_del_1)) & (~pmu_busy)))
    wait_for_sleep <= reduce_or(sleep_cntr)
    sleep_cntr_din <= ((sleep.replicate(4) & lit(12, width: 4)) | (((~sleep) & wait_for_sleep).replicate(4) & (sleep_cntr - lit(1, width: 4))))
    l1b <= (((pmu_busy | sleep) | wait_for_sleep) | (~pmu_pmen))
    ov_busy <= ((((reduce_or(wr_pcr) | reduce_or(rd_pcr)) | pmu_busy) | sleep) | wait_for_sleep)
    mmu_mtyp <= cat(mmu_pmu_l2ret, mmu_pmu_tid, mmu_pmu_dtlb, mmu_pmu_l2miss)
    tg0_ityp_e <= (tg0_e[12].replicate(12) & tg0_e[11..0])
    tg1_ityp_e <= (tg1_e[12].replicate(12) & tg1_e[11..0])
    _lsu_tid_e_4 = ((dec_lsu_sel0_e.replicate(2) & tg0_ityp_e[11..10]) | ((~dec_lsu_sel0_e).replicate(2) & tg1_ityp_e[11..10]))
    lsu_tid_e <= cat((~dec_lsu_sel0_e), _lsu_tid_e_4)
    all_idle_e <= ((~tg0_e[12]) & (~tg1_e[12]))
    desb <= (des.replicate(8) & cwq_tid)
    aesb <= (aes.replicate(8) & cwq_tid)
    rc4b <= (rc4.replicate(8) & cwq_tid)
    hashb <= (hash.replicate(8) & cwq_tid)
    crcb <= (crc.replicate(8) & cwq_tid)
    mab <= (ma[3].replicate(8) & ma_tid)
    ov1 <= ((pdp_pich_cout07.replicate(8) & pic_std_w2) | set_ovh_spec)
    ov0 <= ((pdp_picl_cout07.replicate(8) & pic_std_w2) | set_ovl_spec)
    _pct_pic_clken_5 = cat(
      reduce_or(pcr7_dout_2[3..1]), reduce_or(pcr6_dout_2[3..1]), reduce_or(pcr5_dout_2[3..1]),
      reduce_or(pcr4_dout_2[3..1]), reduce_or(pcr3_dout_2[3..1]), reduce_or(pcr2_dout_2[3..1]),
      reduce_or(pcr1_dout_2[3..1]), reduce_or(pcr0_dout_2[3..1])
    )
    pct_pic_clken <= (pct_wr_pic_w2 | ((pic_std_w2 & (~skip_wakeup.replicate(8))) & _pct_pic_clken_5))
    _ht_in_6 = cat(
      pcr7_dout_2[3], pcr6_dout_2[3], pcr5_dout_2[3], pcr4_dout_2[3], pcr3_dout_2[3], pcr2_dout_2[3],
      pcr1_dout_2[3], pcr0_dout_2[3]
    )
    ht_in <= ((hpriv & pdp_asi_din_to_pctl[3].replicate(8)) | ((~hpriv) & _ht_in_6))
    _pcr0_din_7 = cat(
      pdp_asi_din_to_pctl[30..19], pdp_asi_din_to_pctl[17..4], ht_in[0], pdp_asi_din_to_pctl[2..0]
    )
    _pcr0_din_8 = ((~wr_pcr[0]).replicate(30) & cat(disable_h_0_0, pcr0_dout_29_19, disable_l_0_0, pcr0_dout_16_0))
    pcr0_din <= ((wr_pcr[0].replicate(30) & _pcr0_din_7) | _pcr0_din_8)
    bit63 <= pdp_asi_ctlin_to_pctl_15_8[7]
    bit62 <= pdp_asi_ctlin_to_pctl_15_8[6]
    _x0_9 = ((wr_pcr[0].replicate(2) & cat((~bit63), (~bit62))) & cat(pdp_asi_din_to_pctl[31], pdp_asi_din_to_pctl[18]))
    _x0_10 = ((~(wr_pcr[0].replicate(2) & cat((~bit63), (~bit62)))) & cat((ov1[0] | pcr0_dout_31_31), (ov0[0] | pcr0_dout_18_18)))
    x0 <= (_x0_9 | _x0_10)
    _pcr1_din_11 = cat(
      pdp_asi_din_to_pctl[30..19], pdp_asi_din_to_pctl[17..4], ht_in[1], pdp_asi_din_to_pctl[2..0]
    )
    _pcr1_din_12 = ((~wr_pcr[1]).replicate(30) & cat(disable_h_1_1, pcr1_dout_29_19, disable_l_1_1, pcr1_dout_16_0))
    pcr1_din <= ((wr_pcr[1].replicate(30) & _pcr1_din_11) | _pcr1_din_12)
    _x1_13 = ((wr_pcr[1].replicate(2) & cat((~bit63), (~bit62))) & cat(pdp_asi_din_to_pctl[31], pdp_asi_din_to_pctl[18]))
    _x1_14 = ((~(wr_pcr[1].replicate(2) & cat((~bit63), (~bit62)))) & cat((ov1[1] | pcr1_dout_31_31), (ov0[1] | pcr1_dout_18_18)))
    x1 <= (_x1_13 | _x1_14)
    _pcr2_din_15 = cat(
      pdp_asi_din_to_pctl[30..19], pdp_asi_din_to_pctl[17..4], ht_in[2], pdp_asi_din_to_pctl[2..0]
    )
    _pcr2_din_16 = ((~wr_pcr[2]).replicate(30) & cat(disable_h_2_2, pcr2_dout_29_19, disable_l_2_2, pcr2_dout_16_0))
    pcr2_din <= ((wr_pcr[2].replicate(30) & _pcr2_din_15) | _pcr2_din_16)
    _x2_17 = ((wr_pcr[2].replicate(2) & cat((~bit63), (~bit62))) & cat(pdp_asi_din_to_pctl[31], pdp_asi_din_to_pctl[18]))
    _x2_18 = ((~(wr_pcr[2].replicate(2) & cat((~bit63), (~bit62)))) & cat((ov1[2] | pcr2_dout_31_31), (ov0[2] | pcr2_dout_18_18)))
    x2 <= (_x2_17 | _x2_18)
    _pcr3_din_19 = cat(
      pdp_asi_din_to_pctl[30..19], pdp_asi_din_to_pctl[17..4], ht_in[3], pdp_asi_din_to_pctl[2..0]
    )
    _pcr3_din_20 = ((~wr_pcr[3]).replicate(30) & cat(disable_h_3_3, pcr3_dout_29_19, disable_l_3_3, pcr3_dout_16_0))
    pcr3_din <= ((wr_pcr[3].replicate(30) & _pcr3_din_19) | _pcr3_din_20)
    _x3_21 = ((wr_pcr[3].replicate(2) & cat((~bit63), (~bit62))) & cat(pdp_asi_din_to_pctl[31], pdp_asi_din_to_pctl[18]))
    _x3_22 = ((~(wr_pcr[3].replicate(2) & cat((~bit63), (~bit62)))) & cat((ov1[3] | pcr3_dout_31_31), (ov0[3] | pcr3_dout_18_18)))
    x3 <= (_x3_21 | _x3_22)
    _pcr4_din_23 = cat(
      pdp_asi_din_to_pctl[30..19], pdp_asi_din_to_pctl[17..4], ht_in[4], pdp_asi_din_to_pctl[2..0]
    )
    _pcr4_din_24 = ((~wr_pcr[4]).replicate(30) & cat(disable_h_4_4, pcr4_dout_29_19, disable_l_4_4, pcr4_dout_16_0))
    pcr4_din <= ((wr_pcr[4].replicate(30) & _pcr4_din_23) | _pcr4_din_24)
    _x4_25 = ((wr_pcr[4].replicate(2) & cat((~bit63), (~bit62))) & cat(pdp_asi_din_to_pctl[31], pdp_asi_din_to_pctl[18]))
    _x4_26 = ((~(wr_pcr[4].replicate(2) & cat((~bit63), (~bit62)))) & cat((ov1[4] | pcr4_dout_31_31), (ov0[4] | pcr4_dout_18_18)))
    x4 <= (_x4_25 | _x4_26)
    _pcr5_din_27 = cat(
      pdp_asi_din_to_pctl[30..19], pdp_asi_din_to_pctl[17..4], ht_in[5], pdp_asi_din_to_pctl[2..0]
    )
    _pcr5_din_28 = ((~wr_pcr[5]).replicate(30) & cat(disable_h_5_5, pcr5_dout_29_19, disable_l_5_5, pcr5_dout_16_0))
    pcr5_din <= ((wr_pcr[5].replicate(30) & _pcr5_din_27) | _pcr5_din_28)
    _x5_29 = ((wr_pcr[5].replicate(2) & cat((~bit63), (~bit62))) & cat(pdp_asi_din_to_pctl[31], pdp_asi_din_to_pctl[18]))
    _x5_30 = ((~(wr_pcr[5].replicate(2) & cat((~bit63), (~bit62)))) & cat((ov1[5] | pcr5_dout_31_31), (ov0[5] | pcr5_dout_18_18)))
    x5 <= (_x5_29 | _x5_30)
    _pcr6_din_31 = cat(
      pdp_asi_din_to_pctl[30..19], pdp_asi_din_to_pctl[17..4], ht_in[6], pdp_asi_din_to_pctl[2..0]
    )
    _pcr6_din_32 = ((~wr_pcr[6]).replicate(30) & cat(disable_h_6_6, pcr6_dout_29_19, disable_l_6_6, pcr6_dout_16_0))
    pcr6_din <= ((wr_pcr[6].replicate(30) & _pcr6_din_31) | _pcr6_din_32)
    _x6_33 = ((wr_pcr[6].replicate(2) & cat((~bit63), (~bit62))) & cat(pdp_asi_din_to_pctl[31], pdp_asi_din_to_pctl[18]))
    _x6_34 = ((~(wr_pcr[6].replicate(2) & cat((~bit63), (~bit62)))) & cat((ov1[6] | pcr6_dout_31_31), (ov0[6] | pcr6_dout_18_18)))
    x6 <= (_x6_33 | _x6_34)
    _pcr7_din_35 = cat(
      pdp_asi_din_to_pctl[30..19], pdp_asi_din_to_pctl[17..4], ht_in[7], pdp_asi_din_to_pctl[2..0]
    )
    _pcr7_din_36 = ((~wr_pcr[7]).replicate(30) & cat(disable_h_7_7, pcr7_dout_29_19, disable_l_7_7, pcr7_dout_16_0))
    pcr7_din <= ((wr_pcr[7].replicate(30) & _pcr7_din_35) | _pcr7_din_36)
    _x7_37 = ((wr_pcr[7].replicate(2) & cat((~bit63), (~bit62))) & cat(pdp_asi_din_to_pctl[31], pdp_asi_din_to_pctl[18]))
    _x7_38 = ((~(wr_pcr[7].replicate(2) & cat((~bit63), (~bit62)))) & cat((ov1[7] | pcr7_dout_31_31), (ov0[7] | pcr7_dout_18_18)))
    x7 <= (_x7_37 | _x7_38)
    _dcm_h_39 = cat(
      pcr7_dout_2[19], pcr6_dout_2[19], pcr5_dout_2[19], pcr4_dout_2[19], pcr3_dout_2[19],
      pcr2_dout_2[19], pcr1_dout_2[19], pcr0_dout_2[19]
    )
    dcm_h <= (ph_cg & _dcm_h_39)
    _dcm_l_40 = cat(
      pcr7_dout_2[7], pcr6_dout_2[7], pcr5_dout_2[7], pcr4_dout_2[7], pcr3_dout_2[7], pcr2_dout_2[7],
      pcr1_dout_2[7], pcr0_dout_2[7]
    )
    dcm_l <= (pl_cg & _dcm_l_40)
    pmu_lsu_dcmiss_trap_e <= ((dcm_h & pich_wrap) | (dcm_l & picl_wrap))
    _pmu_lsu_dcm_trap_e_41 = ((t & pmu_lsu_dcmiss_trap_e) & cat(tlu_pmu_trap_mask_e[1].replicate(4), tlu_pmu_trap_mask_e[0].replicate(4)))
    pmu_lsu_dcm_trap_e <= reduce_or(_pmu_lsu_dcm_trap_e_41)
    _dtm_h_42 = cat(
      pcr7_dout_2[21], pcr6_dout_2[21], pcr5_dout_2[21], pcr4_dout_2[21], pcr3_dout_2[21],
      pcr2_dout_2[21], pcr1_dout_2[21], pcr0_dout_2[21]
    )
    dtm_h <= (ph_cg & _dtm_h_42)
    _dtm_l_43 = cat(
      pcr7_dout_2[9], pcr6_dout_2[9], pcr5_dout_2[9], pcr4_dout_2[9], pcr3_dout_2[9], pcr2_dout_2[9],
      pcr1_dout_2[9], pcr0_dout_2[9]
    )
    dtm_l <= (pl_cg & _dtm_l_43)
    pmu_lsu_dtmiss_trap_e <= ((dtm_h & pich_wrap) | (dtm_l & picl_wrap))
    _pmu_lsu_dtm_trap_e_44 = ((t & pmu_lsu_dtmiss_trap_e) & cat(tlu_pmu_trap_mask_e[1].replicate(4), tlu_pmu_trap_mask_e[0].replicate(4)))
    pmu_lsu_dtm_trap_e <= reduce_or(_pmu_lsu_dtm_trap_e_44)
    _l2dm_h_45 = cat(
      pcr7_dout_2[23], pcr6_dout_2[23], pcr5_dout_2[23], pcr4_dout_2[23], pcr3_dout_2[23],
      pcr2_dout_2[23], pcr1_dout_2[23], pcr0_dout_2[23]
    )
    l2dm_h <= (ph_cg & _l2dm_h_45)
    _l2dm_l_46 = cat(
      pcr7_dout_2[11], pcr6_dout_2[11], pcr5_dout_2[11], pcr4_dout_2[11], pcr3_dout_2[11],
      pcr2_dout_2[11], pcr1_dout_2[11], pcr0_dout_2[11]
    )
    l2dm_l <= (pl_cg & _l2dm_l_46)
    lsu_tidm_update_m <= (cat(dec_valid_m[1].replicate(4), dec_valid_m[0].replicate(4)) & th_m)
    _lsu_trap_mask_m_din_47 = (lsu_tidm_update_m & cat(tlu_pmu_trap_mask_m[1].replicate(4), tlu_pmu_trap_mask_m[0].replicate(4)))
    lsu_trap_mask_m_din <= (((~lsu_tidm_update_m) & lsu_trap_mask_m) | _lsu_trap_mask_m_din_47)
    l2dm_wrap_e <= ((l2dm_h & pich_wrap) | (l2dm_l & picl_wrap))
    pmu_lsu_l2dmiss_trap_m <= (l2dm_wrap_m & lsu_trap_mask_m_din)
    ph_ai <= (ph_all_idle & all_idle_e.replicate(8))
    pl_ai <= (pl_all_idle & all_idle_e.replicate(8))
    mm_l2e <= (mm_mtyp[5].replicate(4) & cat((mm_mtyp[1] & mm_mtyp[0]), ((~mm_mtyp[1]) & mm_mtyp[0]), mm_mtyp[1], (~mm_mtyp[1])))
    use_ma <= (xbar[2] & xbar[1])
    use_cwq <= ((~xbar[2]) & xbar[1])
    xbtid <= (((use_ma.replicate(3) & ma[2..0]) | (use_cwq.replicate(3) & spu_tid)) | (((~use_ma) & (~use_cwq)).replicate(3) & xbar[5..3]))
    spu_des <= ((des & (~des_d1)).replicate(8) & cwq_tid)
    spu_aes <= ((aes & (~aes_d1)).replicate(8) & cwq_tid)
    spu_rc4 <= ((rc4 & (~rc4_d1)).replicate(8) & cwq_tid)
    spu_hash <= ((hash & (~hash_d1)).replicate(8) & cwq_tid)
    spu_ma <= ((ma[3] & (~ma_3_d1)).replicate(8) & ma_tid)
    spu_crc <= ((crc & (~crc_d1)).replicate(8) & cwq_tid)
    ovh <= cat(
      (pcr7_dout_31_31 & pcr7_dout_2[5]), (pcr6_dout_31_31 & pcr6_dout_2[5]),
      (pcr5_dout_31_31 & pcr5_dout_2[5]), (pcr4_dout_31_31 & pcr4_dout_2[5]),
      (pcr3_dout_31_31 & pcr3_dout_2[5]), (pcr2_dout_31_31 & pcr2_dout_2[5]),
      (pcr1_dout_31_31 & pcr1_dout_2[5]), (pcr0_dout_31_31 & pcr0_dout_2[5])
    )
    ovl <= cat(
      (pcr7_dout_18_18 & pcr7_dout_2[4]), (pcr6_dout_18_18 & pcr6_dout_2[4]),
      (pcr5_dout_18_18 & pcr5_dout_2[4]), (pcr4_dout_18_18 & pcr4_dout_2[4]),
      (pcr3_dout_18_18 & pcr3_dout_2[4]), (pcr2_dout_18_18 & pcr2_dout_2[4]),
      (pcr1_dout_18_18 & pcr1_dout_2[4]), (pcr0_dout_18_18 & pcr0_dout_2[4])
    )
    pipeh_incr_e <= ((ph_ige | ph_icge) & (~wakeup.replicate(8)))
    pipel_incr_e <= ((pl_ige | pl_icge) & (~wakeup.replicate(8)))
    _pipeh_incr_m_48 = cat(
      (dec_br_taken_m[1] & dec_valid_m[1]).replicate(4),
      (dec_br_taken_m[0] & dec_valid_m[0]).replicate(4)
    )
    pipeh_incr_m <= (ph_brm & _pipeh_incr_m_48)
    pipel_incr_m <= (pl_brm & _pipeh_incr_m_48)
    pipeh_incr_w <= ((dcm_he | dtm_he) & (~wakeup.replicate(8)))
    pipel_incr_w <= ((dcm_le | dtm_le) & (~wakeup.replicate(8)))
    pipeh_async <= ((((((ph_ai | ph_xbe) | ph_soe) | ph_sbe) | ph_mme) | l2m_he) & (~(wait_for_sleep | wakeup).replicate(8)))
    pipel_async <= ((((((pl_ai | pl_xbe) | pl_soe) | pl_sbe) | pl_mme) | l2m_le) & (~(wait_for_sleep | wakeup).replicate(8)))
    tpt <= tlu_pmu_trap_taken
    trap_e <= ((pipeh_incr_e & pich_wrap) | (pipel_incr_e & picl_wrap))
    _trap_b_in_49 = (trap_m | (ph_br_may_trap_m & cat(dec_br_taken_m[1].replicate(4), dec_br_taken_m[0].replicate(4))))
    trap_b_in <= (_trap_b_in_49 & cat(dec_valid_m[1].replicate(4), dec_valid_m[0].replicate(4)))
    trap_w_in <= (trap_b & (~cat(ifu_fl_b[1].replicate(4), ifu_fl_b[0].replicate(4))))
    trap_w1_in <= (trap_w & (~cat(fl_w[1].replicate(4), fl_w[0].replicate(4))))
    trap_w1_final <= (trap_w1 & (~cat(tlu_fl_w1[1].replicate(4), tlu_fl_w1[0].replicate(4))))
    async <= ((pipeh_async & pich_wrap) | (pipel_async & picl_wrap))
    trap_hold_in <= async
    pmu_tlu_trap_m <= ((((((trap_b_in | trap_w_in) | trap_w1_in) | trap_w1_final) | trap_hold) | ovh) | ovl)
    ph_i_m <= ((ph_incr_m | pipeh_incr_m) & cat(dec_valid_m[1].replicate(4), dec_valid_m[0].replicate(4)))
    pl_i_m <= ((pl_incr_m | pipel_incr_m) & cat(dec_valid_m[1].replicate(4), dec_valid_m[0].replicate(4)))
    ph_i_b <= (ph_incr_b & (~cat(ifu_fl_b[1].replicate(4), ifu_fl_b[0].replicate(4))))
    pl_i_b <= (pl_incr_b & (~cat(ifu_fl_b[1].replicate(4), ifu_fl_b[0].replicate(4))))
    ph_i_w <= ((ph_incr_w | pipeh_incr_w) & (~cat(fl_w[1].replicate(4), fl_w[0].replicate(4))))
    pl_i_w <= ((pl_incr_w | pipel_incr_w) & (~cat(fl_w[1].replicate(4), fl_w[0].replicate(4))))
    flush_h <= ((~disable_h) & cat(tlu_fl_w1[1].replicate(4), tlu_fl_w1[0].replicate(4)))
    flush_l <= ((~disable_l) & cat(tlu_fl_w1[1].replicate(4), tlu_fl_w1[0].replicate(4)))
    ph_final_incr_w1 <= ((ph_incr_w1 & (~flush_h)) | pipeh_async)
    pl_final_incr_w1 <= ((pl_incr_w1 & (~flush_l)) | pipel_async)
    pmu_tlu_debug_event <= cat(
      reduce_or((cat(pcr7_dout_31_31, pcr7_dout_18_18) & (~x7_1))),
      reduce_or((cat(pcr6_dout_31_31, pcr6_dout_18_18) & (~x6_1))),
      reduce_or((cat(pcr5_dout_31_31, pcr5_dout_18_18) & (~x5_1))),
      reduce_or((cat(pcr4_dout_31_31, pcr4_dout_18_18) & (~x4_1))),
      reduce_or((cat(pcr3_dout_31_31, pcr3_dout_18_18) & (~x3_1))),
      reduce_or((cat(pcr2_dout_31_31, pcr2_dout_18_18) & (~x2_1))),
      reduce_or((cat(pcr1_dout_31_31, pcr1_dout_18_18) & (~x1_1))),
      reduce_or((cat(pcr0_dout_31_31, pcr0_dout_18_18) & (~x0_1)))
    )
    set_ovh_spec <= (ph_final_incr_w1 & pich_wrap)
    set_ovl_spec <= (pl_final_incr_w1 & picl_wrap)
    pic_std_w1 <= cat(pic_st_dout[7..1], (~pic_st_dout[0]))
    pic_st_din <= cat(cat(pic_st_dout[6..1], (~pic_st_dout[0])), (~pic_st_dout[7]))
    pct_incr_pic_w1 <= cat(pic_st_dout[6..1], (~pic_st_dout[0]))
    _t0h_din_50 = (((~(~pic_st_dout[0])).replicate(4) & t0h_dout) + cat(lit(0, width: 3), ph_final_incr_w1[0])).resize(4)
    _t0h_din_51 = (wr_pcr[0] & (pdp_asi_din_to_pctl[30..27] != cat(lit(0, width: 1), pcr0_dout_2[28..26]))).replicate(4)
    t0h_din <= (_t0h_din_50 & (~_t0h_din_51))
    _t1h_din_52 = (((~pic_st_dout[1]).replicate(4) & t1h_dout) + cat(lit(0, width: 3), ph_final_incr_w1[1])).resize(4)
    _t1h_din_53 = (wr_pcr[1] & (pdp_asi_din_to_pctl[30..27] != cat(lit(0, width: 1), pcr1_dout_2[28..26]))).replicate(4)
    t1h_din <= (_t1h_din_52 & (~_t1h_din_53))
    _t2h_din_54 = (((~pic_st_dout[2]).replicate(4) & t2h_dout) + cat(lit(0, width: 3), ph_final_incr_w1[2])).resize(4)
    _t2h_din_55 = (wr_pcr[2] & (pdp_asi_din_to_pctl[30..27] != cat(lit(0, width: 1), pcr2_dout_2[28..26]))).replicate(4)
    t2h_din <= (_t2h_din_54 & (~_t2h_din_55))
    _t3h_din_56 = (((~pic_st_dout[3]).replicate(4) & t3h_dout) + cat(lit(0, width: 3), ph_final_incr_w1[3])).resize(4)
    _t3h_din_57 = (wr_pcr[3] & (pdp_asi_din_to_pctl[30..27] != cat(lit(0, width: 1), pcr3_dout_2[28..26]))).replicate(4)
    t3h_din <= (_t3h_din_56 & (~_t3h_din_57))
    _t4h_din_58 = (((~pic_st_dout[4]).replicate(4) & t4h_dout) + cat(lit(0, width: 3), ph_final_incr_w1[4])).resize(4)
    _t4h_din_59 = (wr_pcr[4] & (pdp_asi_din_to_pctl[30..27] != cat(lit(0, width: 1), pcr4_dout_2[28..26]))).replicate(4)
    t4h_din <= (_t4h_din_58 & (~_t4h_din_59))
    _t5h_din_60 = (((~pic_st_dout[5]).replicate(4) & t5h_dout) + cat(lit(0, width: 3), ph_final_incr_w1[5])).resize(4)
    _t5h_din_61 = (wr_pcr[5] & (pdp_asi_din_to_pctl[30..27] != cat(lit(0, width: 1), pcr5_dout_2[28..26]))).replicate(4)
    t5h_din <= (_t5h_din_60 & (~_t5h_din_61))
    _t6h_din_62 = (((~pic_st_dout[6]).replicate(4) & t6h_dout) + cat(lit(0, width: 3), ph_final_incr_w1[6])).resize(4)
    _t6h_din_63 = (wr_pcr[6] & (pdp_asi_din_to_pctl[30..27] != cat(lit(0, width: 1), pcr6_dout_2[28..26]))).replicate(4)
    t6h_din <= (_t6h_din_62 & (~_t6h_din_63))
    _t7h_din_64 = (((~pic_st_dout[7]).replicate(4) & t7h_dout) + cat(lit(0, width: 3), ph_final_incr_w1[7])).resize(4)
    _t7h_din_65 = (wr_pcr[7] & (pdp_asi_din_to_pctl[30..27] != cat(lit(0, width: 1), pcr7_dout_2[28..26]))).replicate(4)
    t7h_din <= (_t7h_din_64 & (~_t7h_din_65))
    _t0l_din_66 = (((~(~pic_st_dout[0])).replicate(4) & t0l_dout) + cat(lit(0, width: 3), pl_final_incr_w1[0])).resize(4)
    _t0l_din_67 = (wr_pcr[0] & (pdp_asi_din_to_pctl[17..14] != cat(lit(0, width: 1), pcr0_dout_2[16..14]))).replicate(4)
    t0l_din <= (_t0l_din_66 & (~_t0l_din_67))
    _t1l_din_68 = (((~pic_st_dout[1]).replicate(4) & t1l_dout) + cat(lit(0, width: 3), pl_final_incr_w1[1])).resize(4)
    _t1l_din_69 = (wr_pcr[1] & (pdp_asi_din_to_pctl[17..14] != cat(lit(0, width: 1), pcr1_dout_2[16..14]))).replicate(4)
    t1l_din <= (_t1l_din_68 & (~_t1l_din_69))
    _t2l_din_70 = (((~pic_st_dout[2]).replicate(4) & t2l_dout) + cat(lit(0, width: 3), pl_final_incr_w1[2])).resize(4)
    _t2l_din_71 = (wr_pcr[2] & (pdp_asi_din_to_pctl[17..14] != cat(lit(0, width: 1), pcr2_dout_2[16..14]))).replicate(4)
    t2l_din <= (_t2l_din_70 & (~_t2l_din_71))
    _t3l_din_72 = (((~pic_st_dout[3]).replicate(4) & t3l_dout) + cat(lit(0, width: 3), pl_final_incr_w1[3])).resize(4)
    _t3l_din_73 = (wr_pcr[3] & (pdp_asi_din_to_pctl[17..14] != cat(lit(0, width: 1), pcr3_dout_2[16..14]))).replicate(4)
    t3l_din <= (_t3l_din_72 & (~_t3l_din_73))
    _t4l_din_74 = (((~pic_st_dout[4]).replicate(4) & t4l_dout) + cat(lit(0, width: 3), pl_final_incr_w1[4])).resize(4)
    _t4l_din_75 = (wr_pcr[4] & (pdp_asi_din_to_pctl[17..14] != cat(lit(0, width: 1), pcr4_dout_2[16..14]))).replicate(4)
    t4l_din <= (_t4l_din_74 & (~_t4l_din_75))
    _t5l_din_76 = (((~pic_st_dout[5]).replicate(4) & t5l_dout) + cat(lit(0, width: 3), pl_final_incr_w1[5])).resize(4)
    _t5l_din_77 = (wr_pcr[5] & (pdp_asi_din_to_pctl[17..14] != cat(lit(0, width: 1), pcr5_dout_2[16..14]))).replicate(4)
    t5l_din <= (_t5l_din_76 & (~_t5l_din_77))
    _t6l_din_78 = (((~pic_st_dout[6]).replicate(4) & t6l_dout) + cat(lit(0, width: 3), pl_final_incr_w1[6])).resize(4)
    _t6l_din_79 = (wr_pcr[6] & (pdp_asi_din_to_pctl[17..14] != cat(lit(0, width: 1), pcr6_dout_2[16..14]))).replicate(4)
    t6l_din <= (_t6l_din_78 & (~_t6l_din_79))
    _t7l_din_80 = (((~pic_st_dout[7]).replicate(4) & t7l_dout) + cat(lit(0, width: 3), pl_final_incr_w1[7])).resize(4)
    _t7l_din_81 = (wr_pcr[7] & (pdp_asi_din_to_pctl[17..14] != cat(lit(0, width: 1), pcr7_dout_2[16..14]))).replicate(4)
    t7l_din <= (_t7l_din_80 & (~_t7l_din_81))
    _pich07_add_in_w1_82 = (((pic_st_dout[7] & (~incr_asi[7])).replicate(4) & t7h_dout) | ((pic_st_dout[6] & (~incr_asi[6])).replicate(4) & t6h_dout))
    _pich07_add_in_w1_83 = ((_pich07_add_in_w1_82 | ((pic_st_dout[5] & (~incr_asi[5])).replicate(4) & t5h_dout)) | ((pic_st_dout[4] & (~incr_asi[4])).replicate(4) & t4h_dout))
    _pich07_add_in_w1_84 = ((_pich07_add_in_w1_83 | ((pic_st_dout[3] & (~incr_asi[3])).replicate(4) & t3h_dout)) | ((pic_st_dout[2] & (~incr_asi[2])).replicate(4) & t2h_dout))
    pich07_add_in_w1 <= ((_pich07_add_in_w1_84 | ((pic_st_dout[1] & (~incr_asi[1])).replicate(4) & t1h_dout)) | (((~pic_st_dout[0]) & (~incr_asi[0])).replicate(4) & t0h_dout))
    _picl07_add_in_w1_85 = (((pic_st_dout[7] & (~incr_asi[7])).replicate(4) & t7l_dout) | ((pic_st_dout[6] & (~incr_asi[6])).replicate(4) & t6l_dout))
    _picl07_add_in_w1_86 = ((_picl07_add_in_w1_85 | ((pic_st_dout[5] & (~incr_asi[5])).replicate(4) & t5l_dout)) | ((pic_st_dout[4] & (~incr_asi[4])).replicate(4) & t4l_dout))
    _picl07_add_in_w1_87 = ((_picl07_add_in_w1_86 | ((pic_st_dout[3] & (~incr_asi[3])).replicate(4) & t3l_dout)) | ((pic_st_dout[2] & (~incr_asi[2])).replicate(4) & t2l_dout))
    picl07_add_in_w1 <= ((_picl07_add_in_w1_87 | ((pic_st_dout[1] & (~incr_asi[1])).replicate(4) & t1l_dout)) | (((~pic_st_dout[0]) & (~incr_asi[0])).replicate(4) & t0l_dout))
    pic_std_w2 <= cat((~pic_st_dout[0]), pic_st_dout[7..1])
    asi_cntrl_h <= pdp_asi_ctlin_to_pctl_15_8
    asi_cntrl <= pdp_asi_ctlin_to_pctl_4_0
    asr <= ((~asi_cntrl_h[5]) & asi_cntrl_h[4])
    asr_rd <= ((((asi_ctl_ndata & asi_cntrl_h[7]) & (~asi_cntrl_h[6])) & asr) & asi_cntrl_h[3])
    asr_wr <= ((((asi_ctl_ndata & asi_cntrl_h[7]) & (~asi_cntrl_h[6])) & asr) & (~asi_cntrl_h[3]))
    pcr <= ((((asi_cntrl[4] & (~asi_cntrl[3])) & (~asi_cntrl[2])) & (~asi_cntrl[1])) & (~asi_cntrl[0]))
    pic <= ((((asi_cntrl[4] & (~asi_cntrl[3])) & (~asi_cntrl[2])) & (~asi_cntrl[1])) & asi_cntrl[0])
    pic_rd <= (asr_rd & pic)
    pic_wr <= (asr_wr & pic)
    pcr_rd <= (asr_rd & pcr)
    pcr_wr <= (asr_wr & pcr)
    tid <= cat(
      ((asi_cntrl_h[2] & asi_cntrl_h[1]) & asi_cntrl_h[0]),
      ((asi_cntrl_h[2] & asi_cntrl_h[1]) & (~asi_cntrl_h[0])),
      ((asi_cntrl_h[2] & (~asi_cntrl_h[1])) & asi_cntrl_h[0]),
      ((asi_cntrl_h[2] & (~asi_cntrl_h[1])) & (~asi_cntrl_h[0])),
      (((~asi_cntrl_h[2]) & asi_cntrl_h[1]) & asi_cntrl_h[0]),
      (((~asi_cntrl_h[2]) & asi_cntrl_h[1]) & (~asi_cntrl_h[0])),
      (((~asi_cntrl_h[2]) & (~asi_cntrl_h[1])) & asi_cntrl_h[0]),
      (((~asi_cntrl_h[2]) & (~asi_cntrl_h[1])) & (~asi_cntrl_h[0]))
    )
    _asr_priv_88 = cat(
      pcr7_dout_2[0], pcr6_dout_2[0], pcr5_dout_2[0], pcr4_dout_2[0], pcr3_dout_2[0], pcr2_dout_2[0],
      pcr1_dout_2[0], pcr0_dout_2[0]
    )
    asr_priv <= ((tid & (~(hpriv | priv))) & ((pcr_rd | pcr_wr).replicate(8) | ((pic_rd | pic_wr).replicate(8) & _asr_priv_88)))
    priv_ex <= reduce_or(asr_priv)
    pmu_op <= (((pic_rd | pic_wr) | pcr_rd) | pcr_wr)
    pct_exception <= priv_ex
    pcr0_read <= cat(
      pcr0_dout_31_31, disable_h_0_0, cat(pcr0_dout_29_19, pcr0_dout_18_18), disable_l_0_0,
      pcr0_dout_16_0
    )
    pcr1_read <= cat(
      pcr1_dout_31_31, disable_h_1_1, cat(pcr1_dout_29_19, pcr1_dout_18_18), disable_l_1_1,
      pcr1_dout_16_0
    )
    pcr2_read <= cat(
      pcr2_dout_31_31, disable_h_2_2, cat(pcr2_dout_29_19, pcr2_dout_18_18), disable_l_2_2,
      pcr2_dout_16_0
    )
    pcr3_read <= cat(
      pcr3_dout_31_31, disable_h_3_3, cat(pcr3_dout_29_19, pcr3_dout_18_18), disable_l_3_3,
      pcr3_dout_16_0
    )
    pcr4_read <= cat(
      pcr4_dout_31_31, disable_h_4_4, cat(pcr4_dout_29_19, pcr4_dout_18_18), disable_l_4_4,
      pcr4_dout_16_0
    )
    pcr5_read <= cat(
      pcr5_dout_31_31, disable_h_5_5, cat(pcr5_dout_29_19, pcr5_dout_18_18), disable_l_5_5,
      pcr5_dout_16_0
    )
    pcr6_read <= cat(
      pcr6_dout_31_31, disable_h_6_6, cat(pcr6_dout_29_19, pcr6_dout_18_18), disable_l_6_6,
      pcr6_dout_16_0
    )
    pcr7_read <= cat(
      pcr7_dout_31_31, disable_h_7_7, cat(pcr7_dout_29_19, pcr7_dout_18_18), disable_l_7_7,
      pcr7_dout_16_0
    )
    _pct_pcr_data_89 = ((((pc_rd & atid[0]).replicate(32) & pcr0_read) | ((pc_rd & atid[1]).replicate(32) & pcr1_read)) | ((pc_rd & atid[2]).replicate(32) & pcr2_read))
    _pct_pcr_data_90 = ((_pct_pcr_data_89 | ((pc_rd & atid[3]).replicate(32) & pcr3_read)) | ((pc_rd & atid[4]).replicate(32) & pcr4_read))
    _pct_pcr_data_91 = ((_pct_pcr_data_90 | ((pc_rd & atid[5]).replicate(32) & pcr5_read)) | ((pc_rd & atid[6]).replicate(32) & pcr6_read))
    pct_pcr_data <= (_pct_pcr_data_91 | ((pc_rd & atid[7]).replicate(32) & pcr7_read))
    pct_rd_pic_pcr <= (p_rd | pc_rd)
    pct_rd_pic <= (p_rd.replicate(8) & atid)
    pct_rd_a_pic <= p_rd
    pct_bypass_asi <= (~((p_rd | pc_rd) | pmu_op))
    pct_wr_pic_w2 <= (p_wr.replicate(8) & atid)
    incr_asi <= ((pic_std_w1 & p_wr.replicate(8)) & atid)
    pct_incr_asi_w1 <= reduce_or(incr_asi)
    pct_pic07_w2_clken <= (((~pmu_pmen) | pct_incr_asi_w1) | reduce_or((pic_std_w1 & (wr_pcr | _pct_pic_clken_5))))
    wr_pcr <= (pc_wr.replicate(8) & atid)
    rd_pcr <= (pc_rd.replicate(8) & atid)
    pwrm_scanin <= scan_in
    sleep_cnt_scanin <= pwrm_scanout
    hpstate_scanin <= sleep_cnt_scanout
    events_scanin <= hpstate_scanout
    lsutid_scanin <= events_scanout
    pcr0_scanin <= lsutid_scanout
    pcr0_ov_scanin <= pcr0_scanout
    pcr1_scanin <= pcr0_ov_scanout
    pcr1_ov_scanin <= pcr1_scanout
    pcr2_scanin <= pcr1_ov_scanout
    pcr2_ov_scanin <= pcr2_scanout
    pcr3_scanin <= pcr2_ov_scanout
    pcr3_ov_scanin <= pcr3_scanout
    pcr4_scanin <= pcr3_ov_scanout
    pcr4_ov_scanin <= pcr4_scanout
    pcr5_scanin <= pcr4_ov_scanout
    pcr5_ov_scanin <= pcr5_scanout
    pcr6_scanin <= pcr5_ov_scanout
    pcr6_ov_scanin <= pcr6_scanout
    pcr7_scanin <= pcr6_ov_scanout
    pcr7_ov_scanin <= pcr7_scanout
    pcr_ov_del_scanin <= pcr7_ov_scanout
    lsu_e2m_scanin <= pcr_ov_del_scanout
    tp_scanin <= lsu_e2m_scanout
    tp1_scanin <= tp_scanout
    br_scanin <= tp1_scanout
    ti_e2m_scanin <= br_scanout
    ti_m2b_scanin <= ti_e2m_scanout
    ti_b2w_scanin <= ti_m2b_scanout
    ti_w2w1_scanin <= ti_b2w_scanout
    pic_st_scanin <= ti_w2w1_scanout
    t0h_scanin <= pic_st_scanout
    t1h_scanin <= t0h_scanout
    t2h_scanin <= t1h_scanout
    t3h_scanin <= t2h_scanout
    t4h_scanin <= t3h_scanout
    t5h_scanin <= t4h_scanout
    t6h_scanin <= t5h_scanout
    t7h_scanin <= t6h_scanout
    t0l_scanin <= t7h_scanout
    t1l_scanin <= t0l_scanout
    t2l_scanin <= t1l_scanout
    t3l_scanin <= t2l_scanout
    t4l_scanin <= t3l_scanout
    t5l_scanin <= t4l_scanout
    t6l_scanin <= t5l_scanout
    t7l_scanin <= t6l_scanout
    accum_scanin <= t7l_scanout
    asi_scanin <= accum_scanout
    spares_scanin <= asi_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    pwrm_din <= cat(lsu_pmu_pmen, pmu_pmen, lsu_asi_clken, pmu_busy, skip_wakeup_in)
    skip_wakeup <= pwrm_dout[0]
    pmu_busy_del_1 <= pwrm_dout[1]
    pmu_asi_clken <= pwrm_dout[2]
    pmu_pmen_del_1 <= pwrm_dout[3]
    pmu_pmen <= pwrm_dout[4]
    sleep_cntr <= sleep_cnt_dout
    ov_busy_clkgen_l1en <= (ov_busy | (~pmu_pmen))
    hpstate_din <= cat(tlu_pmu_hpstate_hpriv, tlu_pmu_pstate_priv)
    priv <= hpstate_dout[7..0]
    hpriv <= hpstate_dout[15..8]
    events_din <= cat(
      dec_pmu_instr0_type_d, dec_pmu_instr1_type_d, dec_br_taken_e, mmu_mtyp, lsu_pmu_mem_type_b,
      l15_pmu_xbar_optype, spu_pmu_cwq_busy, spu_pmu_cwq_tid, spu_pmu_ma_busy, rc4, hash, des, crc,
      aes, ma[3], dec_lsu_sel0_d
    )
    dec_lsu_sel0_e <= events_dout[0]
    ma_3_d1 <= events_dout[1]
    aes_d1 <= events_dout[2]
    crc_d1 <= events_dout[3]
    des_d1 <= events_dout[4]
    hash_d1 <= events_dout[5]
    rc4_d1 <= events_dout[6]
    ma <= events_dout[10..7]
    spu_tid <= events_dout[13..11]
    aes <= events_dout[14]
    crc <= events_dout[15]
    des <= events_dout[16]
    hash <= events_dout[17]
    rc4 <= events_dout[18]
    xbar <= events_dout[25..19]
    mem_typ_w <= events_dout[31..26]
    mm_mtyp <= events_dout[37..32]
    dec_br_taken_m <= events_dout[39..38]
    tg1_e <= events_dout[52..40]
    tg0_e <= events_dout[65..53]
    lsutid_din <= cat(lsu_tid_e, lsu_tid_m, lsu_tid_b)
    lsu_tid_w <= lsutid_dout[2..0]
    lsu_tid_b <= lsutid_dout[5..3]
    lsu_tid_m <= lsutid_dout[8..6]
    wr_pcr_clkgen_l1en <= reduce_or(wr_pcr)
    pcr_ov_del_din <= cat(
      pcr7_dout_31_31, pcr7_dout_18_18, pcr6_dout_31_31, pcr6_dout_18_18, pcr5_dout_31_31,
      pcr5_dout_18_18, pcr4_dout_31_31, pcr4_dout_18_18, pcr3_dout_31_31, pcr3_dout_18_18,
      pcr2_dout_31_31, pcr2_dout_18_18, pcr1_dout_31_31, pcr1_dout_18_18, pcr0_dout_31_31,
      pcr0_dout_18_18
    )
    x0_1 <= pcr_ov_del_dout[1..0]
    x1_1 <= pcr_ov_del_dout[3..2]
    x2_1 <= pcr_ov_del_dout[5..4]
    x3_1 <= pcr_ov_del_dout[7..6]
    x4_1 <= pcr_ov_del_dout[9..8]
    x5_1 <= pcr_ov_del_dout[11..10]
    x6_1 <= pcr_ov_del_dout[13..12]
    x7_1 <= pcr_ov_del_dout[15..14]
    lsu_e2m_din <= cat(
      pmu_lsu_dcm_trap_e, pmu_lsu_dtm_trap_e, l2dm_wrap_e, lsu_trap_mask_m_din, th,
      tlu_pmu_trap_mask_e
    )
    tlu_pmu_trap_mask_m <= lsu_e2m_dout[1..0]
    th_m <= lsu_e2m_dout[9..2]
    lsu_trap_mask_m <= lsu_e2m_dout[17..10]
    l2dm_wrap_m <= lsu_e2m_dout[25..18]
    pmu_lsu_dtmiss_trap_m <= lsu_e2m_dout[26]
    pmu_lsu_dcmiss_trap_m <= lsu_e2m_dout[27]
    tp_din <= (cat(trap_e, trap_b_in, trap_w_in, trap_w1_in) & (~tpt.replicate(4)))
    trap_w1 <= tp_dout[7..0]
    trap_w <= tp_dout[15..8]
    trap_b <= tp_dout[23..16]
    trap_m <= tp_dout[31..24]
    trap_hold <= tp1_dout
    br_din <= ((~wakeup.replicate(24)) & cat(ph_bre, pl_bre, ((ph_bre & pich_wrap) | (pl_bre & picl_wrap))))
    ph_br_may_trap_m <= br_dout[7..0]
    pl_brm <= br_dout[15..8]
    ph_brm <= br_dout[23..16]
    ti_e2m_din <= cat(((~wait_for_sleep.replicate(16)) & cat(pipeh_incr_e, pipel_incr_e)), dec_valid_e)
    dec_valid_m <= ti_e2m_dout[1..0]
    pl_incr_m <= ti_e2m_dout[9..2]
    ph_incr_m <= ti_e2m_dout[17..10]
    ti_m2b_din <= cat(ph_i_m, pl_i_m, dec_flush_m)
    ifu_fl_b <= ti_m2b_dout[1..0]
    pl_incr_b <= ti_m2b_dout[9..2]
    ph_incr_b <= ti_m2b_dout[17..10]
    ti_b2w_din <= cat(ph_i_b, pl_i_b, (tlu_flush_pmu_b | dec_flush_b))
    fl_w <= ti_b2w_dout[1..0]
    pl_incr_w <= ti_b2w_dout[9..2]
    ph_incr_w <= ti_b2w_dout[17..10]
    ti_w2w1_din <= cat(ph_i_w, pl_i_w, tlu_flush_pmu_w)
    tlu_fl_w1 <= ti_w2w1_dout[1..0]
    pl_incr_w1 <= ti_w2w1_dout[9..2]
    ph_incr_w1 <= ti_w2w1_dout[17..10]
    pic_st_dout <= pic_st_dout_2
    t0h_dout <= t0h_dout_2
    t1h_dout <= t1h_dout_2
    t2h_dout <= t2h_dout_2
    t3h_dout <= t3h_dout_2
    t4h_dout <= t4h_dout_2
    t5h_dout <= t5h_dout_2
    t6h_dout <= t6h_dout_2
    t7h_dout <= t7h_dout_2
    t0l_dout <= t0l_dout_2
    t1l_dout <= t1l_dout_2
    t2l_dout <= t2l_dout_2
    t3l_dout <= t3l_dout_2
    t4l_dout <= t4l_dout_2
    t5l_dout <= t5l_dout_2
    t6l_dout <= t6l_dout_2
    t7l_dout <= t7l_dout_2
    accum_din <= cat(pich07_add_in_w1, picl07_add_in_w1)
    pct_picl07_add_w2 <= accum_dout[3..0]
    pct_pich07_add_w2 <= accum_dout[7..4]
    asi_din <= cat(
      (pic_rd & (~priv_ex)), (pic_wr & (~priv_ex)), (pcr_rd & (~priv_ex)), (pcr_wr & (~priv_ex)), tid,
      in_rngl_cdbus_ctl_ndata, asi_ctl_ndata
    )
    pct_rngl_cdbus_ctl_ndata <= asi_dout[0]
    asi_ctl_ndata <= asi_dout[1]
    atid <= asi_dout[9..2]
    pc_wr <= asi_dout[10]
    pc_rd <= asi_dout[11]
    p_wr <= asi_dout[12]
    p_rd <= asi_dout[13]
    th_0_0 <= ((~tg0_ityp_e[11]) & (~tg0_ityp_e[10]))
    th_1_1 <= ((~tg0_ityp_e[11]) & tg0_ityp_e[10])
    th_2_2 <= (tg0_ityp_e[11] & (~tg0_ityp_e[10]))
    th_3_3 <= (tg0_ityp_e[11] & tg0_ityp_e[10])
    th_4_4 <= ((~tg1_ityp_e[11]) & (~tg1_ityp_e[10]))
    th_5_5 <= ((~tg1_ityp_e[11]) & tg1_ityp_e[10])
    th_6_6 <= (tg1_ityp_e[11] & (~tg1_ityp_e[10]))
    th_7_7 <= (tg1_ityp_e[11] & tg1_ityp_e[10])
    th <= cat(th_7_7, th_6_6, th_5_5, th_4_4, th_3_3, th_2_2, th_1_1, th_0_0)
    cwq_tid_0_0 <= (((~spu_tid[2]) & (~spu_tid[1])) & (~spu_tid[0]))
    cwq_tid_1_1 <= (((~spu_tid[2]) & (~spu_tid[1])) & spu_tid[0])
    cwq_tid_2_2 <= (((~spu_tid[2]) & spu_tid[1]) & (~spu_tid[0]))
    cwq_tid_3_3 <= (((~spu_tid[2]) & spu_tid[1]) & spu_tid[0])
    cwq_tid_4_4 <= ((spu_tid[2] & (~spu_tid[1])) & (~spu_tid[0]))
    cwq_tid_5_5 <= ((spu_tid[2] & (~spu_tid[1])) & spu_tid[0])
    cwq_tid_6_6 <= ((spu_tid[2] & spu_tid[1]) & (~spu_tid[0]))
    cwq_tid_7_7 <= ((spu_tid[2] & spu_tid[1]) & spu_tid[0])
    cwq_tid <= cat(
      cwq_tid_7_7, cwq_tid_6_6, cwq_tid_5_5, cwq_tid_4_4, cwq_tid_3_3, cwq_tid_2_2, cwq_tid_1_1,
      cwq_tid_0_0
    )
    ma_tid_0_0 <= (((~ma[2]) & (~ma[1])) & (~ma[0]))
    ma_tid_1_1 <= (((~ma[2]) & (~ma[1])) & ma[0])
    ma_tid_2_2 <= (((~ma[2]) & ma[1]) & (~ma[0]))
    ma_tid_3_3 <= (((~ma[2]) & ma[1]) & ma[0])
    ma_tid_4_4 <= ((ma[2] & (~ma[1])) & (~ma[0]))
    ma_tid_5_5 <= ((ma[2] & (~ma[1])) & ma[0])
    ma_tid_6_6 <= ((ma[2] & ma[1]) & (~ma[0]))
    ma_tid_7_7 <= ((ma[2] & ma[1]) & ma[0])
    ma_tid <= cat(
      ma_tid_7_7, ma_tid_6_6, ma_tid_5_5, ma_tid_4_4, ma_tid_3_3, ma_tid_2_2, ma_tid_1_1, ma_tid_0_0
    )
    dcm_0_0 <= ((((~lsu_tid_w[2]) & (~lsu_tid_w[1])) & (~lsu_tid_w[0])) & mem_typ_w[0])
    dcm_1_1 <= ((((~lsu_tid_w[2]) & (~lsu_tid_w[1])) & lsu_tid_w[0]) & mem_typ_w[0])
    dcm_2_2 <= ((((~lsu_tid_w[2]) & lsu_tid_w[1]) & (~lsu_tid_w[0])) & mem_typ_w[0])
    dcm_3_3 <= ((((~lsu_tid_w[2]) & lsu_tid_w[1]) & lsu_tid_w[0]) & mem_typ_w[0])
    dcm_4_4 <= (((lsu_tid_w[2] & (~lsu_tid_w[1])) & (~lsu_tid_w[0])) & mem_typ_w[0])
    dcm_5_5 <= (((lsu_tid_w[2] & (~lsu_tid_w[1])) & lsu_tid_w[0]) & mem_typ_w[0])
    dcm_6_6 <= (((lsu_tid_w[2] & lsu_tid_w[1]) & (~lsu_tid_w[0])) & mem_typ_w[0])
    dcm_7_7 <= (((lsu_tid_w[2] & lsu_tid_w[1]) & lsu_tid_w[0]) & mem_typ_w[0])
    dcm <= cat(dcm_7_7, dcm_6_6, dcm_5_5, dcm_4_4, dcm_3_3, dcm_2_2, dcm_1_1, dcm_0_0)
    dtm_0_0 <= ((((~lsu_tid_w[2]) & (~lsu_tid_w[1])) & (~lsu_tid_w[0])) & mem_typ_w[1])
    dtm_1_1 <= ((((~lsu_tid_w[2]) & (~lsu_tid_w[1])) & lsu_tid_w[0]) & mem_typ_w[1])
    dtm_2_2 <= ((((~lsu_tid_w[2]) & lsu_tid_w[1]) & (~lsu_tid_w[0])) & mem_typ_w[1])
    dtm_3_3 <= ((((~lsu_tid_w[2]) & lsu_tid_w[1]) & lsu_tid_w[0]) & mem_typ_w[1])
    dtm_4_4 <= (((lsu_tid_w[2] & (~lsu_tid_w[1])) & (~lsu_tid_w[0])) & mem_typ_w[1])
    dtm_5_5 <= (((lsu_tid_w[2] & (~lsu_tid_w[1])) & lsu_tid_w[0]) & mem_typ_w[1])
    dtm_6_6 <= (((lsu_tid_w[2] & lsu_tid_w[1]) & (~lsu_tid_w[0])) & mem_typ_w[1])
    dtm_7_7 <= (((lsu_tid_w[2] & lsu_tid_w[1]) & lsu_tid_w[0]) & mem_typ_w[1])
    dtm <= cat(dtm_7_7, dtm_6_6, dtm_5_5, dtm_4_4, dtm_3_3, dtm_2_2, dtm_1_1, dtm_0_0)
    l2m_0_0 <= ((((~mem_typ_w[5]) & (~mem_typ_w[4])) & (~mem_typ_w[3])) & mem_typ_w[2])
    l2m_1_1 <= ((((~mem_typ_w[5]) & (~mem_typ_w[4])) & mem_typ_w[3]) & mem_typ_w[2])
    l2m_2_2 <= ((((~mem_typ_w[5]) & mem_typ_w[4]) & (~mem_typ_w[3])) & mem_typ_w[2])
    l2m_3_3 <= ((((~mem_typ_w[5]) & mem_typ_w[4]) & mem_typ_w[3]) & mem_typ_w[2])
    l2m_4_4 <= (((mem_typ_w[5] & (~mem_typ_w[4])) & (~mem_typ_w[3])) & mem_typ_w[2])
    l2m_5_5 <= (((mem_typ_w[5] & (~mem_typ_w[4])) & mem_typ_w[3]) & mem_typ_w[2])
    l2m_6_6 <= (((mem_typ_w[5] & mem_typ_w[4]) & (~mem_typ_w[3])) & mem_typ_w[2])
    l2m_7_7 <= (((mem_typ_w[5] & mem_typ_w[4]) & mem_typ_w[3]) & mem_typ_w[2])
    l2m <= cat(l2m_7_7, l2m_6_6, l2m_5_5, l2m_4_4, l2m_3_3, l2m_2_2, l2m_1_1, l2m_0_0)
    pcr0_dout_16_0 <= pcr0_dout_2[16..0]
    pcr0_dout_18_18 <= pcr0_ov_dout[0]
    pcr0_dout_29_19 <= pcr0_dout_2[28..18]
    pcr0_dout_31_31 <= pcr0_ov_dout[1]
    pcr0_dout <= cat(
      pcr0_dout_31_31, lit(0, width: 1), pcr0_dout_29_19, pcr0_dout_18_18, lit(0, width: 1),
      pcr0_dout_16_0
    )
    pcr1_dout_16_0 <= pcr1_dout_2[16..0]
    pcr1_dout_18_18 <= pcr1_ov_dout[0]
    pcr1_dout_29_19 <= pcr1_dout_2[28..18]
    pcr1_dout_31_31 <= pcr1_ov_dout[1]
    pcr1_dout <= cat(
      pcr1_dout_31_31, lit(0, width: 1), pcr1_dout_29_19, pcr1_dout_18_18, lit(0, width: 1),
      pcr1_dout_16_0
    )
    pcr2_dout_16_0 <= pcr2_dout_2[16..0]
    pcr2_dout_18_18 <= pcr2_ov_dout[0]
    pcr2_dout_29_19 <= pcr2_dout_2[28..18]
    pcr2_dout_31_31 <= pcr2_ov_dout[1]
    pcr2_dout <= cat(
      pcr2_dout_31_31, lit(0, width: 1), pcr2_dout_29_19, pcr2_dout_18_18, lit(0, width: 1),
      pcr2_dout_16_0
    )
    pcr3_dout_16_0 <= pcr3_dout_2[16..0]
    pcr3_dout_18_18 <= pcr3_ov_dout[0]
    pcr3_dout_29_19 <= pcr3_dout_2[28..18]
    pcr3_dout_31_31 <= pcr3_ov_dout[1]
    pcr3_dout <= cat(
      pcr3_dout_31_31, lit(0, width: 1), pcr3_dout_29_19, pcr3_dout_18_18, lit(0, width: 1),
      pcr3_dout_16_0
    )
    pcr4_dout_16_0 <= pcr4_dout_2[16..0]
    pcr4_dout_18_18 <= pcr4_ov_dout[0]
    pcr4_dout_29_19 <= pcr4_dout_2[28..18]
    pcr4_dout_31_31 <= pcr4_ov_dout[1]
    pcr4_dout <= cat(
      pcr4_dout_31_31, lit(0, width: 1), pcr4_dout_29_19, pcr4_dout_18_18, lit(0, width: 1),
      pcr4_dout_16_0
    )
    pcr5_dout_16_0 <= pcr5_dout_2[16..0]
    pcr5_dout_18_18 <= pcr5_ov_dout[0]
    pcr5_dout_29_19 <= pcr5_dout_2[28..18]
    pcr5_dout_31_31 <= pcr5_ov_dout[1]
    pcr5_dout <= cat(
      pcr5_dout_31_31, lit(0, width: 1), pcr5_dout_29_19, pcr5_dout_18_18, lit(0, width: 1),
      pcr5_dout_16_0
    )
    pcr6_dout_16_0 <= pcr6_dout_2[16..0]
    pcr6_dout_18_18 <= pcr6_ov_dout[0]
    pcr6_dout_29_19 <= pcr6_dout_2[28..18]
    pcr6_dout_31_31 <= pcr6_ov_dout[1]
    pcr6_dout <= cat(
      pcr6_dout_31_31, lit(0, width: 1), pcr6_dout_29_19, pcr6_dout_18_18, lit(0, width: 1),
      pcr6_dout_16_0
    )
    pcr7_dout_16_0 <= pcr7_dout_2[16..0]
    pcr7_dout_18_18 <= pcr7_ov_dout[0]
    pcr7_dout_29_19 <= pcr7_dout_2[28..18]
    pcr7_dout_31_31 <= pcr7_ov_dout[1]
    pcr7_dout <= cat(
      pcr7_dout_31_31, lit(0, width: 1), pcr7_dout_29_19, pcr7_dout_18_18, lit(0, width: 1),
      pcr7_dout_16_0
    )
    p_cnt_en_0_0 <= (((pcr0_dout_2[3] & hpriv[0]) | ((pcr0_dout_2[1] & (~hpriv[0])) & priv[0])) | ((pcr0_dout_2[2] & (~hpriv[0])) & (~priv[0])))
    p_cnt_en_1_1 <= (((pcr1_dout_2[3] & hpriv[1]) | ((pcr1_dout_2[1] & (~hpriv[1])) & priv[1])) | ((pcr1_dout_2[2] & (~hpriv[1])) & (~priv[1])))
    p_cnt_en_2_2 <= (((pcr2_dout_2[3] & hpriv[2]) | ((pcr2_dout_2[1] & (~hpriv[2])) & priv[2])) | ((pcr2_dout_2[2] & (~hpriv[2])) & (~priv[2])))
    p_cnt_en_3_3 <= (((pcr3_dout_2[3] & hpriv[3]) | ((pcr3_dout_2[1] & (~hpriv[3])) & priv[3])) | ((pcr3_dout_2[2] & (~hpriv[3])) & (~priv[3])))
    p_cnt_en_4_4 <= (((pcr4_dout_2[3] & hpriv[4]) | ((pcr4_dout_2[1] & (~hpriv[4])) & priv[4])) | ((pcr4_dout_2[2] & (~hpriv[4])) & (~priv[4])))
    p_cnt_en_5_5 <= (((pcr5_dout_2[3] & hpriv[5]) | ((pcr5_dout_2[1] & (~hpriv[5])) & priv[5])) | ((pcr5_dout_2[2] & (~hpriv[5])) & (~priv[5])))
    p_cnt_en_6_6 <= (((pcr6_dout_2[3] & hpriv[6]) | ((pcr6_dout_2[1] & (~hpriv[6])) & priv[6])) | ((pcr6_dout_2[2] & (~hpriv[6])) & (~priv[6])))
    p_cnt_en_7_7 <= (((pcr7_dout_2[3] & hpriv[7]) | ((pcr7_dout_2[1] & (~hpriv[7])) & priv[7])) | ((pcr7_dout_2[2] & (~hpriv[7])) & (~priv[7])))
    p_cnt_en <= cat(
      p_cnt_en_7_7, p_cnt_en_6_6, p_cnt_en_5_5, p_cnt_en_4_4, p_cnt_en_3_3, p_cnt_en_2_2,
      p_cnt_en_1_1, p_cnt_en_0_0
    )
    ph_all_idle_0_0 <= ((~reduce_or(cat(lit(0, width: 1), pcr0_dout_2[28..26]))) & p_cnt_en_0_0)
    ph_all_idle_1_1 <= ((~reduce_or(cat(lit(0, width: 1), pcr1_dout_2[28..26]))) & p_cnt_en_1_1)
    ph_all_idle_2_2 <= ((~reduce_or(cat(lit(0, width: 1), pcr2_dout_2[28..26]))) & p_cnt_en_2_2)
    ph_all_idle_3_3 <= ((~reduce_or(cat(lit(0, width: 1), pcr3_dout_2[28..26]))) & p_cnt_en_3_3)
    ph_all_idle_4_4 <= ((~reduce_or(cat(lit(0, width: 1), pcr4_dout_2[28..26]))) & p_cnt_en_4_4)
    ph_all_idle_5_5 <= ((~reduce_or(cat(lit(0, width: 1), pcr5_dout_2[28..26]))) & p_cnt_en_5_5)
    ph_all_idle_6_6 <= ((~reduce_or(cat(lit(0, width: 1), pcr6_dout_2[28..26]))) & p_cnt_en_6_6)
    ph_all_idle_7_7 <= ((~reduce_or(cat(lit(0, width: 1), pcr7_dout_2[28..26]))) & p_cnt_en_7_7)
    ph_all_idle <= cat(
      ph_all_idle_7_7, ph_all_idle_6_6, ph_all_idle_5_5, ph_all_idle_4_4, ph_all_idle_3_3,
      ph_all_idle_2_2, ph_all_idle_1_1, ph_all_idle_0_0
    )
    ph_ig_0_0 <= (((((~lit(0, width: 1)) & (~pcr0_dout_2[28])) & pcr0_dout_2[27]) & (~pcr0_dout_2[26])) & p_cnt_en_0_0)
    ph_ig_1_1 <= (((((~lit(0, width: 1)) & (~pcr1_dout_2[28])) & pcr1_dout_2[27]) & (~pcr1_dout_2[26])) & p_cnt_en_1_1)
    ph_ig_2_2 <= (((((~lit(0, width: 1)) & (~pcr2_dout_2[28])) & pcr2_dout_2[27]) & (~pcr2_dout_2[26])) & p_cnt_en_2_2)
    ph_ig_3_3 <= (((((~lit(0, width: 1)) & (~pcr3_dout_2[28])) & pcr3_dout_2[27]) & (~pcr3_dout_2[26])) & p_cnt_en_3_3)
    ph_ig_4_4 <= (((((~lit(0, width: 1)) & (~pcr4_dout_2[28])) & pcr4_dout_2[27]) & (~pcr4_dout_2[26])) & p_cnt_en_4_4)
    ph_ig_5_5 <= (((((~lit(0, width: 1)) & (~pcr5_dout_2[28])) & pcr5_dout_2[27]) & (~pcr5_dout_2[26])) & p_cnt_en_5_5)
    ph_ig_6_6 <= (((((~lit(0, width: 1)) & (~pcr6_dout_2[28])) & pcr6_dout_2[27]) & (~pcr6_dout_2[26])) & p_cnt_en_6_6)
    ph_ig_7_7 <= (((((~lit(0, width: 1)) & (~pcr7_dout_2[28])) & pcr7_dout_2[27]) & (~pcr7_dout_2[26])) & p_cnt_en_7_7)
    ph_ig <= cat(ph_ig_7_7, ph_ig_6_6, ph_ig_5_5, ph_ig_4_4, ph_ig_3_3, ph_ig_2_2, ph_ig_1_1, ph_ig_0_0)
    ph_cg_0_0 <= (((((~lit(0, width: 1)) & (~pcr0_dout_2[28])) & pcr0_dout_2[27]) & pcr0_dout_2[26]) & p_cnt_en_0_0)
    ph_cg_1_1 <= (((((~lit(0, width: 1)) & (~pcr1_dout_2[28])) & pcr1_dout_2[27]) & pcr1_dout_2[26]) & p_cnt_en_1_1)
    ph_cg_2_2 <= (((((~lit(0, width: 1)) & (~pcr2_dout_2[28])) & pcr2_dout_2[27]) & pcr2_dout_2[26]) & p_cnt_en_2_2)
    ph_cg_3_3 <= (((((~lit(0, width: 1)) & (~pcr3_dout_2[28])) & pcr3_dout_2[27]) & pcr3_dout_2[26]) & p_cnt_en_3_3)
    ph_cg_4_4 <= (((((~lit(0, width: 1)) & (~pcr4_dout_2[28])) & pcr4_dout_2[27]) & pcr4_dout_2[26]) & p_cnt_en_4_4)
    ph_cg_5_5 <= (((((~lit(0, width: 1)) & (~pcr5_dout_2[28])) & pcr5_dout_2[27]) & pcr5_dout_2[26]) & p_cnt_en_5_5)
    ph_cg_6_6 <= (((((~lit(0, width: 1)) & (~pcr6_dout_2[28])) & pcr6_dout_2[27]) & pcr6_dout_2[26]) & p_cnt_en_6_6)
    ph_cg_7_7 <= (((((~lit(0, width: 1)) & (~pcr7_dout_2[28])) & pcr7_dout_2[27]) & pcr7_dout_2[26]) & p_cnt_en_7_7)
    ph_cg <= cat(ph_cg_7_7, ph_cg_6_6, ph_cg_5_5, ph_cg_4_4, ph_cg_3_3, ph_cg_2_2, ph_cg_1_1, ph_cg_0_0)
    ph_mm_0_0 <= (((((~lit(0, width: 1)) & pcr0_dout_2[28]) & (~pcr0_dout_2[27])) & (~pcr0_dout_2[26])) & p_cnt_en_0_0)
    ph_mm_1_1 <= (((((~lit(0, width: 1)) & pcr1_dout_2[28]) & (~pcr1_dout_2[27])) & (~pcr1_dout_2[26])) & p_cnt_en_1_1)
    ph_mm_2_2 <= (((((~lit(0, width: 1)) & pcr2_dout_2[28]) & (~pcr2_dout_2[27])) & (~pcr2_dout_2[26])) & p_cnt_en_2_2)
    ph_mm_3_3 <= (((((~lit(0, width: 1)) & pcr3_dout_2[28]) & (~pcr3_dout_2[27])) & (~pcr3_dout_2[26])) & p_cnt_en_3_3)
    ph_mm_4_4 <= (((((~lit(0, width: 1)) & pcr4_dout_2[28]) & (~pcr4_dout_2[27])) & (~pcr4_dout_2[26])) & p_cnt_en_4_4)
    ph_mm_5_5 <= (((((~lit(0, width: 1)) & pcr5_dout_2[28]) & (~pcr5_dout_2[27])) & (~pcr5_dout_2[26])) & p_cnt_en_5_5)
    ph_mm_6_6 <= (((((~lit(0, width: 1)) & pcr6_dout_2[28]) & (~pcr6_dout_2[27])) & (~pcr6_dout_2[26])) & p_cnt_en_6_6)
    ph_mm_7_7 <= (((((~lit(0, width: 1)) & pcr7_dout_2[28]) & (~pcr7_dout_2[27])) & (~pcr7_dout_2[26])) & p_cnt_en_7_7)
    ph_mm <= cat(ph_mm_7_7, ph_mm_6_6, ph_mm_5_5, ph_mm_4_4, ph_mm_3_3, ph_mm_2_2, ph_mm_1_1, ph_mm_0_0)
    ph_xb_0_0 <= (((((~lit(0, width: 1)) & pcr0_dout_2[28]) & (~pcr0_dout_2[27])) & pcr0_dout_2[26]) & p_cnt_en_0_0)
    ph_xb_1_1 <= (((((~lit(0, width: 1)) & pcr1_dout_2[28]) & (~pcr1_dout_2[27])) & pcr1_dout_2[26]) & p_cnt_en_1_1)
    ph_xb_2_2 <= (((((~lit(0, width: 1)) & pcr2_dout_2[28]) & (~pcr2_dout_2[27])) & pcr2_dout_2[26]) & p_cnt_en_2_2)
    ph_xb_3_3 <= (((((~lit(0, width: 1)) & pcr3_dout_2[28]) & (~pcr3_dout_2[27])) & pcr3_dout_2[26]) & p_cnt_en_3_3)
    ph_xb_4_4 <= (((((~lit(0, width: 1)) & pcr4_dout_2[28]) & (~pcr4_dout_2[27])) & pcr4_dout_2[26]) & p_cnt_en_4_4)
    ph_xb_5_5 <= (((((~lit(0, width: 1)) & pcr5_dout_2[28]) & (~pcr5_dout_2[27])) & pcr5_dout_2[26]) & p_cnt_en_5_5)
    ph_xb_6_6 <= (((((~lit(0, width: 1)) & pcr6_dout_2[28]) & (~pcr6_dout_2[27])) & pcr6_dout_2[26]) & p_cnt_en_6_6)
    ph_xb_7_7 <= (((((~lit(0, width: 1)) & pcr7_dout_2[28]) & (~pcr7_dout_2[27])) & pcr7_dout_2[26]) & p_cnt_en_7_7)
    ph_xb <= cat(ph_xb_7_7, ph_xb_6_6, ph_xb_5_5, ph_xb_4_4, ph_xb_3_3, ph_xb_2_2, ph_xb_1_1, ph_xb_0_0)
    ph_so_0_0 <= (((((~lit(0, width: 1)) & pcr0_dout_2[28]) & pcr0_dout_2[27]) & (~pcr0_dout_2[26])) & p_cnt_en_0_0)
    ph_so_1_1 <= (((((~lit(0, width: 1)) & pcr1_dout_2[28]) & pcr1_dout_2[27]) & (~pcr1_dout_2[26])) & p_cnt_en_1_1)
    ph_so_2_2 <= (((((~lit(0, width: 1)) & pcr2_dout_2[28]) & pcr2_dout_2[27]) & (~pcr2_dout_2[26])) & p_cnt_en_2_2)
    ph_so_3_3 <= (((((~lit(0, width: 1)) & pcr3_dout_2[28]) & pcr3_dout_2[27]) & (~pcr3_dout_2[26])) & p_cnt_en_3_3)
    ph_so_4_4 <= (((((~lit(0, width: 1)) & pcr4_dout_2[28]) & pcr4_dout_2[27]) & (~pcr4_dout_2[26])) & p_cnt_en_4_4)
    ph_so_5_5 <= (((((~lit(0, width: 1)) & pcr5_dout_2[28]) & pcr5_dout_2[27]) & (~pcr5_dout_2[26])) & p_cnt_en_5_5)
    ph_so_6_6 <= (((((~lit(0, width: 1)) & pcr6_dout_2[28]) & pcr6_dout_2[27]) & (~pcr6_dout_2[26])) & p_cnt_en_6_6)
    ph_so_7_7 <= (((((~lit(0, width: 1)) & pcr7_dout_2[28]) & pcr7_dout_2[27]) & (~pcr7_dout_2[26])) & p_cnt_en_7_7)
    ph_so <= cat(ph_so_7_7, ph_so_6_6, ph_so_5_5, ph_so_4_4, ph_so_3_3, ph_so_2_2, ph_so_1_1, ph_so_0_0)
    ph_sb_0_0 <= (((((~lit(0, width: 1)) & pcr0_dout_2[28]) & pcr0_dout_2[27]) & pcr0_dout_2[26]) & p_cnt_en_0_0)
    ph_sb_1_1 <= (((((~lit(0, width: 1)) & pcr1_dout_2[28]) & pcr1_dout_2[27]) & pcr1_dout_2[26]) & p_cnt_en_1_1)
    ph_sb_2_2 <= (((((~lit(0, width: 1)) & pcr2_dout_2[28]) & pcr2_dout_2[27]) & pcr2_dout_2[26]) & p_cnt_en_2_2)
    ph_sb_3_3 <= (((((~lit(0, width: 1)) & pcr3_dout_2[28]) & pcr3_dout_2[27]) & pcr3_dout_2[26]) & p_cnt_en_3_3)
    ph_sb_4_4 <= (((((~lit(0, width: 1)) & pcr4_dout_2[28]) & pcr4_dout_2[27]) & pcr4_dout_2[26]) & p_cnt_en_4_4)
    ph_sb_5_5 <= (((((~lit(0, width: 1)) & pcr5_dout_2[28]) & pcr5_dout_2[27]) & pcr5_dout_2[26]) & p_cnt_en_5_5)
    ph_sb_6_6 <= (((((~lit(0, width: 1)) & pcr6_dout_2[28]) & pcr6_dout_2[27]) & pcr6_dout_2[26]) & p_cnt_en_6_6)
    ph_sb_7_7 <= (((((~lit(0, width: 1)) & pcr7_dout_2[28]) & pcr7_dout_2[27]) & pcr7_dout_2[26]) & p_cnt_en_7_7)
    ph_sb <= cat(ph_sb_7_7, ph_sb_6_6, ph_sb_5_5, ph_sb_4_4, ph_sb_3_3, ph_sb_2_2, ph_sb_1_1, ph_sb_0_0)
    pl_all_idle_0_0 <= ((~reduce_or(cat(lit(0, width: 1), pcr0_dout_2[16..14]))) & p_cnt_en_0_0)
    pl_all_idle_1_1 <= ((~reduce_or(cat(lit(0, width: 1), pcr1_dout_2[16..14]))) & p_cnt_en_1_1)
    pl_all_idle_2_2 <= ((~reduce_or(cat(lit(0, width: 1), pcr2_dout_2[16..14]))) & p_cnt_en_2_2)
    pl_all_idle_3_3 <= ((~reduce_or(cat(lit(0, width: 1), pcr3_dout_2[16..14]))) & p_cnt_en_3_3)
    pl_all_idle_4_4 <= ((~reduce_or(cat(lit(0, width: 1), pcr4_dout_2[16..14]))) & p_cnt_en_4_4)
    pl_all_idle_5_5 <= ((~reduce_or(cat(lit(0, width: 1), pcr5_dout_2[16..14]))) & p_cnt_en_5_5)
    pl_all_idle_6_6 <= ((~reduce_or(cat(lit(0, width: 1), pcr6_dout_2[16..14]))) & p_cnt_en_6_6)
    pl_all_idle_7_7 <= ((~reduce_or(cat(lit(0, width: 1), pcr7_dout_2[16..14]))) & p_cnt_en_7_7)
    pl_all_idle <= cat(
      pl_all_idle_7_7, pl_all_idle_6_6, pl_all_idle_5_5, pl_all_idle_4_4, pl_all_idle_3_3,
      pl_all_idle_2_2, pl_all_idle_1_1, pl_all_idle_0_0
    )
    pl_ig_0_0 <= (((((~lit(0, width: 1)) & (~pcr0_dout_2[16])) & pcr0_dout_2[15]) & (~pcr0_dout_2[14])) & p_cnt_en_0_0)
    pl_ig_1_1 <= (((((~lit(0, width: 1)) & (~pcr1_dout_2[16])) & pcr1_dout_2[15]) & (~pcr1_dout_2[14])) & p_cnt_en_1_1)
    pl_ig_2_2 <= (((((~lit(0, width: 1)) & (~pcr2_dout_2[16])) & pcr2_dout_2[15]) & (~pcr2_dout_2[14])) & p_cnt_en_2_2)
    pl_ig_3_3 <= (((((~lit(0, width: 1)) & (~pcr3_dout_2[16])) & pcr3_dout_2[15]) & (~pcr3_dout_2[14])) & p_cnt_en_3_3)
    pl_ig_4_4 <= (((((~lit(0, width: 1)) & (~pcr4_dout_2[16])) & pcr4_dout_2[15]) & (~pcr4_dout_2[14])) & p_cnt_en_4_4)
    pl_ig_5_5 <= (((((~lit(0, width: 1)) & (~pcr5_dout_2[16])) & pcr5_dout_2[15]) & (~pcr5_dout_2[14])) & p_cnt_en_5_5)
    pl_ig_6_6 <= (((((~lit(0, width: 1)) & (~pcr6_dout_2[16])) & pcr6_dout_2[15]) & (~pcr6_dout_2[14])) & p_cnt_en_6_6)
    pl_ig_7_7 <= (((((~lit(0, width: 1)) & (~pcr7_dout_2[16])) & pcr7_dout_2[15]) & (~pcr7_dout_2[14])) & p_cnt_en_7_7)
    pl_ig <= cat(pl_ig_7_7, pl_ig_6_6, pl_ig_5_5, pl_ig_4_4, pl_ig_3_3, pl_ig_2_2, pl_ig_1_1, pl_ig_0_0)
    pl_cg_0_0 <= (((((~lit(0, width: 1)) & (~pcr0_dout_2[16])) & pcr0_dout_2[15]) & pcr0_dout_2[14]) & p_cnt_en_0_0)
    pl_cg_1_1 <= (((((~lit(0, width: 1)) & (~pcr1_dout_2[16])) & pcr1_dout_2[15]) & pcr1_dout_2[14]) & p_cnt_en_1_1)
    pl_cg_2_2 <= (((((~lit(0, width: 1)) & (~pcr2_dout_2[16])) & pcr2_dout_2[15]) & pcr2_dout_2[14]) & p_cnt_en_2_2)
    pl_cg_3_3 <= (((((~lit(0, width: 1)) & (~pcr3_dout_2[16])) & pcr3_dout_2[15]) & pcr3_dout_2[14]) & p_cnt_en_3_3)
    pl_cg_4_4 <= (((((~lit(0, width: 1)) & (~pcr4_dout_2[16])) & pcr4_dout_2[15]) & pcr4_dout_2[14]) & p_cnt_en_4_4)
    pl_cg_5_5 <= (((((~lit(0, width: 1)) & (~pcr5_dout_2[16])) & pcr5_dout_2[15]) & pcr5_dout_2[14]) & p_cnt_en_5_5)
    pl_cg_6_6 <= (((((~lit(0, width: 1)) & (~pcr6_dout_2[16])) & pcr6_dout_2[15]) & pcr6_dout_2[14]) & p_cnt_en_6_6)
    pl_cg_7_7 <= (((((~lit(0, width: 1)) & (~pcr7_dout_2[16])) & pcr7_dout_2[15]) & pcr7_dout_2[14]) & p_cnt_en_7_7)
    pl_cg <= cat(pl_cg_7_7, pl_cg_6_6, pl_cg_5_5, pl_cg_4_4, pl_cg_3_3, pl_cg_2_2, pl_cg_1_1, pl_cg_0_0)
    pl_mm_0_0 <= (((((~lit(0, width: 1)) & pcr0_dout_2[16]) & (~pcr0_dout_2[15])) & (~pcr0_dout_2[14])) & p_cnt_en_0_0)
    pl_mm_1_1 <= (((((~lit(0, width: 1)) & pcr1_dout_2[16]) & (~pcr1_dout_2[15])) & (~pcr1_dout_2[14])) & p_cnt_en_1_1)
    pl_mm_2_2 <= (((((~lit(0, width: 1)) & pcr2_dout_2[16]) & (~pcr2_dout_2[15])) & (~pcr2_dout_2[14])) & p_cnt_en_2_2)
    pl_mm_3_3 <= (((((~lit(0, width: 1)) & pcr3_dout_2[16]) & (~pcr3_dout_2[15])) & (~pcr3_dout_2[14])) & p_cnt_en_3_3)
    pl_mm_4_4 <= (((((~lit(0, width: 1)) & pcr4_dout_2[16]) & (~pcr4_dout_2[15])) & (~pcr4_dout_2[14])) & p_cnt_en_4_4)
    pl_mm_5_5 <= (((((~lit(0, width: 1)) & pcr5_dout_2[16]) & (~pcr5_dout_2[15])) & (~pcr5_dout_2[14])) & p_cnt_en_5_5)
    pl_mm_6_6 <= (((((~lit(0, width: 1)) & pcr6_dout_2[16]) & (~pcr6_dout_2[15])) & (~pcr6_dout_2[14])) & p_cnt_en_6_6)
    pl_mm_7_7 <= (((((~lit(0, width: 1)) & pcr7_dout_2[16]) & (~pcr7_dout_2[15])) & (~pcr7_dout_2[14])) & p_cnt_en_7_7)
    pl_mm <= cat(pl_mm_7_7, pl_mm_6_6, pl_mm_5_5, pl_mm_4_4, pl_mm_3_3, pl_mm_2_2, pl_mm_1_1, pl_mm_0_0)
    pl_xb_0_0 <= (((((~lit(0, width: 1)) & pcr0_dout_2[16]) & (~pcr0_dout_2[15])) & pcr0_dout_2[14]) & p_cnt_en_0_0)
    pl_xb_1_1 <= (((((~lit(0, width: 1)) & pcr1_dout_2[16]) & (~pcr1_dout_2[15])) & pcr1_dout_2[14]) & p_cnt_en_1_1)
    pl_xb_2_2 <= (((((~lit(0, width: 1)) & pcr2_dout_2[16]) & (~pcr2_dout_2[15])) & pcr2_dout_2[14]) & p_cnt_en_2_2)
    pl_xb_3_3 <= (((((~lit(0, width: 1)) & pcr3_dout_2[16]) & (~pcr3_dout_2[15])) & pcr3_dout_2[14]) & p_cnt_en_3_3)
    pl_xb_4_4 <= (((((~lit(0, width: 1)) & pcr4_dout_2[16]) & (~pcr4_dout_2[15])) & pcr4_dout_2[14]) & p_cnt_en_4_4)
    pl_xb_5_5 <= (((((~lit(0, width: 1)) & pcr5_dout_2[16]) & (~pcr5_dout_2[15])) & pcr5_dout_2[14]) & p_cnt_en_5_5)
    pl_xb_6_6 <= (((((~lit(0, width: 1)) & pcr6_dout_2[16]) & (~pcr6_dout_2[15])) & pcr6_dout_2[14]) & p_cnt_en_6_6)
    pl_xb_7_7 <= (((((~lit(0, width: 1)) & pcr7_dout_2[16]) & (~pcr7_dout_2[15])) & pcr7_dout_2[14]) & p_cnt_en_7_7)
    pl_xb <= cat(pl_xb_7_7, pl_xb_6_6, pl_xb_5_5, pl_xb_4_4, pl_xb_3_3, pl_xb_2_2, pl_xb_1_1, pl_xb_0_0)
    pl_so_0_0 <= (((((~lit(0, width: 1)) & pcr0_dout_2[16]) & pcr0_dout_2[15]) & (~pcr0_dout_2[14])) & p_cnt_en_0_0)
    pl_so_1_1 <= (((((~lit(0, width: 1)) & pcr1_dout_2[16]) & pcr1_dout_2[15]) & (~pcr1_dout_2[14])) & p_cnt_en_1_1)
    pl_so_2_2 <= (((((~lit(0, width: 1)) & pcr2_dout_2[16]) & pcr2_dout_2[15]) & (~pcr2_dout_2[14])) & p_cnt_en_2_2)
    pl_so_3_3 <= (((((~lit(0, width: 1)) & pcr3_dout_2[16]) & pcr3_dout_2[15]) & (~pcr3_dout_2[14])) & p_cnt_en_3_3)
    pl_so_4_4 <= (((((~lit(0, width: 1)) & pcr4_dout_2[16]) & pcr4_dout_2[15]) & (~pcr4_dout_2[14])) & p_cnt_en_4_4)
    pl_so_5_5 <= (((((~lit(0, width: 1)) & pcr5_dout_2[16]) & pcr5_dout_2[15]) & (~pcr5_dout_2[14])) & p_cnt_en_5_5)
    pl_so_6_6 <= (((((~lit(0, width: 1)) & pcr6_dout_2[16]) & pcr6_dout_2[15]) & (~pcr6_dout_2[14])) & p_cnt_en_6_6)
    pl_so_7_7 <= (((((~lit(0, width: 1)) & pcr7_dout_2[16]) & pcr7_dout_2[15]) & (~pcr7_dout_2[14])) & p_cnt_en_7_7)
    pl_so <= cat(pl_so_7_7, pl_so_6_6, pl_so_5_5, pl_so_4_4, pl_so_3_3, pl_so_2_2, pl_so_1_1, pl_so_0_0)
    pl_sb_0_0 <= (((((~lit(0, width: 1)) & pcr0_dout_2[16]) & pcr0_dout_2[15]) & pcr0_dout_2[14]) & p_cnt_en_0_0)
    pl_sb_1_1 <= (((((~lit(0, width: 1)) & pcr1_dout_2[16]) & pcr1_dout_2[15]) & pcr1_dout_2[14]) & p_cnt_en_1_1)
    pl_sb_2_2 <= (((((~lit(0, width: 1)) & pcr2_dout_2[16]) & pcr2_dout_2[15]) & pcr2_dout_2[14]) & p_cnt_en_2_2)
    pl_sb_3_3 <= (((((~lit(0, width: 1)) & pcr3_dout_2[16]) & pcr3_dout_2[15]) & pcr3_dout_2[14]) & p_cnt_en_3_3)
    pl_sb_4_4 <= (((((~lit(0, width: 1)) & pcr4_dout_2[16]) & pcr4_dout_2[15]) & pcr4_dout_2[14]) & p_cnt_en_4_4)
    pl_sb_5_5 <= (((((~lit(0, width: 1)) & pcr5_dout_2[16]) & pcr5_dout_2[15]) & pcr5_dout_2[14]) & p_cnt_en_5_5)
    pl_sb_6_6 <= (((((~lit(0, width: 1)) & pcr6_dout_2[16]) & pcr6_dout_2[15]) & pcr6_dout_2[14]) & p_cnt_en_6_6)
    pl_sb_7_7 <= (((((~lit(0, width: 1)) & pcr7_dout_2[16]) & pcr7_dout_2[15]) & pcr7_dout_2[14]) & p_cnt_en_7_7)
    pl_sb <= cat(pl_sb_7_7, pl_sb_6_6, pl_sb_5_5, pl_sb_4_4, pl_sb_3_3, pl_sb_2_2, pl_sb_1_1, pl_sb_0_0)
    _t_0_0_92 = ((~(~dec_lsu_sel0_e)) & (~((dec_lsu_sel0_e & tg0_ityp_e[11]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[11]))))
    t_0_0 <= (_t_0_0_92 & (~((dec_lsu_sel0_e & tg0_ityp_e[10]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[10]))))
    t_1_1 <= (_t_0_0_92 & ((dec_lsu_sel0_e & tg0_ityp_e[10]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[10])))
    _t_2_2_93 = ((~(~dec_lsu_sel0_e)) & ((dec_lsu_sel0_e & tg0_ityp_e[11]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[11])))
    t_2_2 <= (_t_2_2_93 & (~((dec_lsu_sel0_e & tg0_ityp_e[10]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[10]))))
    t_3_3 <= (_t_2_2_93 & ((dec_lsu_sel0_e & tg0_ityp_e[10]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[10])))
    _t_4_4_94 = ((~dec_lsu_sel0_e) & (~((dec_lsu_sel0_e & tg0_ityp_e[11]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[11]))))
    t_4_4 <= (_t_4_4_94 & (~((dec_lsu_sel0_e & tg0_ityp_e[10]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[10]))))
    t_5_5 <= (_t_4_4_94 & ((dec_lsu_sel0_e & tg0_ityp_e[10]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[10])))
    _t_6_6_95 = ((~dec_lsu_sel0_e) & ((dec_lsu_sel0_e & tg0_ityp_e[11]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[11])))
    t_6_6 <= (_t_6_6_95 & (~((dec_lsu_sel0_e & tg0_ityp_e[10]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[10]))))
    t_7_7 <= (_t_6_6_95 & ((dec_lsu_sel0_e & tg0_ityp_e[10]) | ((~dec_lsu_sel0_e) & tg1_ityp_e[10])))
    t <= cat(t_7_7, t_6_6, t_5_5, t_4_4, t_3_3, t_2_2, t_1_1, t_0_0)
    _ph_ige_0_0_96 = (((ph_ig_0_0 & th_0_0).replicate(7) & cat(tg0_ityp_e[9], tg0_ityp_e[5..0])) & cat(pcr0_dout_2[25..20], pcr0_dout_2[18]))
    ph_ige_0_0 <= reduce_or(_ph_ige_0_0_96)
    _ph_ige_1_1_97 = (((ph_ig_1_1 & th_1_1).replicate(7) & cat(tg0_ityp_e[9], tg0_ityp_e[5..0])) & cat(pcr1_dout_2[25..20], pcr1_dout_2[18]))
    ph_ige_1_1 <= reduce_or(_ph_ige_1_1_97)
    _ph_ige_2_2_98 = (((ph_ig_2_2 & th_2_2).replicate(7) & cat(tg0_ityp_e[9], tg0_ityp_e[5..0])) & cat(pcr2_dout_2[25..20], pcr2_dout_2[18]))
    ph_ige_2_2 <= reduce_or(_ph_ige_2_2_98)
    _ph_ige_3_3_99 = (((ph_ig_3_3 & th_3_3).replicate(7) & cat(tg0_ityp_e[9], tg0_ityp_e[5..0])) & cat(pcr3_dout_2[25..20], pcr3_dout_2[18]))
    ph_ige_3_3 <= reduce_or(_ph_ige_3_3_99)
    _ph_ige_4_4_100 = (((ph_ig_4_4 & th_4_4).replicate(7) & cat(tg1_ityp_e[9], tg1_ityp_e[5..0])) & cat(pcr4_dout_2[25..20], pcr4_dout_2[18]))
    ph_ige_4_4 <= reduce_or(_ph_ige_4_4_100)
    _ph_ige_5_5_101 = (((ph_ig_5_5 & th_5_5).replicate(7) & cat(tg1_ityp_e[9], tg1_ityp_e[5..0])) & cat(pcr5_dout_2[25..20], pcr5_dout_2[18]))
    ph_ige_5_5 <= reduce_or(_ph_ige_5_5_101)
    _ph_ige_6_6_102 = (((ph_ig_6_6 & th_6_6).replicate(7) & cat(tg1_ityp_e[9], tg1_ityp_e[5..0])) & cat(pcr6_dout_2[25..20], pcr6_dout_2[18]))
    ph_ige_6_6 <= reduce_or(_ph_ige_6_6_102)
    _ph_ige_7_7_103 = (((ph_ig_7_7 & th_7_7).replicate(7) & cat(tg1_ityp_e[9], tg1_ityp_e[5..0])) & cat(pcr7_dout_2[25..20], pcr7_dout_2[18]))
    ph_ige_7_7 <= reduce_or(_ph_ige_7_7_103)
    ph_ige <= cat(
      ph_ige_7_7, ph_ige_6_6, ph_ige_5_5, ph_ige_4_4, ph_ige_3_3, ph_ige_2_2, ph_ige_1_1, ph_ige_0_0
    )
    _pl_ige_0_0_104 = (((pl_ig_0_0 & th_0_0).replicate(7) & cat(tg0_ityp_e[9], tg0_ityp_e[5..0])) & cat(pcr0_dout_2[13..8], pcr0_dout_2[6]))
    pl_ige_0_0 <= reduce_or(_pl_ige_0_0_104)
    _pl_ige_1_1_105 = (((pl_ig_1_1 & th_1_1).replicate(7) & cat(tg0_ityp_e[9], tg0_ityp_e[5..0])) & cat(pcr1_dout_2[13..8], pcr1_dout_2[6]))
    pl_ige_1_1 <= reduce_or(_pl_ige_1_1_105)
    _pl_ige_2_2_106 = (((pl_ig_2_2 & th_2_2).replicate(7) & cat(tg0_ityp_e[9], tg0_ityp_e[5..0])) & cat(pcr2_dout_2[13..8], pcr2_dout_2[6]))
    pl_ige_2_2 <= reduce_or(_pl_ige_2_2_106)
    _pl_ige_3_3_107 = (((pl_ig_3_3 & th_3_3).replicate(7) & cat(tg0_ityp_e[9], tg0_ityp_e[5..0])) & cat(pcr3_dout_2[13..8], pcr3_dout_2[6]))
    pl_ige_3_3 <= reduce_or(_pl_ige_3_3_107)
    _pl_ige_4_4_108 = (((pl_ig_4_4 & th_4_4).replicate(7) & cat(tg1_ityp_e[9], tg1_ityp_e[5..0])) & cat(pcr4_dout_2[13..8], pcr4_dout_2[6]))
    pl_ige_4_4 <= reduce_or(_pl_ige_4_4_108)
    _pl_ige_5_5_109 = (((pl_ig_5_5 & th_5_5).replicate(7) & cat(tg1_ityp_e[9], tg1_ityp_e[5..0])) & cat(pcr5_dout_2[13..8], pcr5_dout_2[6]))
    pl_ige_5_5 <= reduce_or(_pl_ige_5_5_109)
    _pl_ige_6_6_110 = (((pl_ig_6_6 & th_6_6).replicate(7) & cat(tg1_ityp_e[9], tg1_ityp_e[5..0])) & cat(pcr6_dout_2[13..8], pcr6_dout_2[6]))
    pl_ige_6_6 <= reduce_or(_pl_ige_6_6_110)
    _pl_ige_7_7_111 = (((pl_ig_7_7 & th_7_7).replicate(7) & cat(tg1_ityp_e[9], tg1_ityp_e[5..0])) & cat(pcr7_dout_2[13..8], pcr7_dout_2[6]))
    pl_ige_7_7 <= reduce_or(_pl_ige_7_7_111)
    pl_ige <= cat(
      pl_ige_7_7, pl_ige_6_6, pl_ige_5_5, pl_ige_4_4, pl_ige_3_3, pl_ige_2_2, pl_ige_1_1, pl_ige_0_0
    )
    ph_bre_0_0 <= ((ph_ig_0_0 & th_0_0) & pcr0_dout_2[19])
    ph_bre_1_1 <= ((ph_ig_1_1 & th_1_1) & pcr1_dout_2[19])
    ph_bre_2_2 <= ((ph_ig_2_2 & th_2_2) & pcr2_dout_2[19])
    ph_bre_3_3 <= ((ph_ig_3_3 & th_3_3) & pcr3_dout_2[19])
    ph_bre_4_4 <= ((ph_ig_4_4 & th_4_4) & pcr4_dout_2[19])
    ph_bre_5_5 <= ((ph_ig_5_5 & th_5_5) & pcr5_dout_2[19])
    ph_bre_6_6 <= ((ph_ig_6_6 & th_6_6) & pcr6_dout_2[19])
    ph_bre_7_7 <= ((ph_ig_7_7 & th_7_7) & pcr7_dout_2[19])
    ph_bre <= cat(
      ph_bre_7_7, ph_bre_6_6, ph_bre_5_5, ph_bre_4_4, ph_bre_3_3, ph_bre_2_2, ph_bre_1_1, ph_bre_0_0
    )
    pl_bre_0_0 <= ((pl_ig_0_0 & th_0_0) & pcr0_dout_2[7])
    pl_bre_1_1 <= ((pl_ig_1_1 & th_1_1) & pcr1_dout_2[7])
    pl_bre_2_2 <= ((pl_ig_2_2 & th_2_2) & pcr2_dout_2[7])
    pl_bre_3_3 <= ((pl_ig_3_3 & th_3_3) & pcr3_dout_2[7])
    pl_bre_4_4 <= ((pl_ig_4_4 & th_4_4) & pcr4_dout_2[7])
    pl_bre_5_5 <= ((pl_ig_5_5 & th_5_5) & pcr5_dout_2[7])
    pl_bre_6_6 <= ((pl_ig_6_6 & th_6_6) & pcr6_dout_2[7])
    pl_bre_7_7 <= ((pl_ig_7_7 & th_7_7) & pcr7_dout_2[7])
    pl_bre <= cat(
      pl_bre_7_7, pl_bre_6_6, pl_bre_5_5, pl_bre_4_4, pl_bre_3_3, pl_bre_2_2, pl_bre_1_1, pl_bre_0_0
    )
    dcm_he_0_0 <= ((ph_cg_0_0 & pcr0_dout_2[19]) & dcm_0_0)
    dcm_he_1_1 <= ((ph_cg_1_1 & pcr1_dout_2[19]) & dcm_1_1)
    dcm_he_2_2 <= ((ph_cg_2_2 & pcr2_dout_2[19]) & dcm_2_2)
    dcm_he_3_3 <= ((ph_cg_3_3 & pcr3_dout_2[19]) & dcm_3_3)
    dcm_he_4_4 <= ((ph_cg_4_4 & pcr4_dout_2[19]) & dcm_4_4)
    dcm_he_5_5 <= ((ph_cg_5_5 & pcr5_dout_2[19]) & dcm_5_5)
    dcm_he_6_6 <= ((ph_cg_6_6 & pcr6_dout_2[19]) & dcm_6_6)
    dcm_he_7_7 <= ((ph_cg_7_7 & pcr7_dout_2[19]) & dcm_7_7)
    dcm_he <= cat(
      dcm_he_7_7, dcm_he_6_6, dcm_he_5_5, dcm_he_4_4, dcm_he_3_3, dcm_he_2_2, dcm_he_1_1, dcm_he_0_0
    )
    dtm_he_0_0 <= ((ph_cg_0_0 & pcr0_dout_2[21]) & dtm_0_0)
    dtm_he_1_1 <= ((ph_cg_1_1 & pcr1_dout_2[21]) & dtm_1_1)
    dtm_he_2_2 <= ((ph_cg_2_2 & pcr2_dout_2[21]) & dtm_2_2)
    dtm_he_3_3 <= ((ph_cg_3_3 & pcr3_dout_2[21]) & dtm_3_3)
    dtm_he_4_4 <= ((ph_cg_4_4 & pcr4_dout_2[21]) & dtm_4_4)
    dtm_he_5_5 <= ((ph_cg_5_5 & pcr5_dout_2[21]) & dtm_5_5)
    dtm_he_6_6 <= ((ph_cg_6_6 & pcr6_dout_2[21]) & dtm_6_6)
    dtm_he_7_7 <= ((ph_cg_7_7 & pcr7_dout_2[21]) & dtm_7_7)
    dtm_he <= cat(
      dtm_he_7_7, dtm_he_6_6, dtm_he_5_5, dtm_he_4_4, dtm_he_3_3, dtm_he_2_2, dtm_he_1_1, dtm_he_0_0
    )
    l2m_he_0_0 <= ((ph_cg_0_0 & pcr0_dout_2[23]) & l2m_0_0)
    l2m_he_1_1 <= ((ph_cg_1_1 & pcr1_dout_2[23]) & l2m_1_1)
    l2m_he_2_2 <= ((ph_cg_2_2 & pcr2_dout_2[23]) & l2m_2_2)
    l2m_he_3_3 <= ((ph_cg_3_3 & pcr3_dout_2[23]) & l2m_3_3)
    l2m_he_4_4 <= ((ph_cg_4_4 & pcr4_dout_2[23]) & l2m_4_4)
    l2m_he_5_5 <= ((ph_cg_5_5 & pcr5_dout_2[23]) & l2m_5_5)
    l2m_he_6_6 <= ((ph_cg_6_6 & pcr6_dout_2[23]) & l2m_6_6)
    l2m_he_7_7 <= ((ph_cg_7_7 & pcr7_dout_2[23]) & l2m_7_7)
    l2m_he <= cat(
      l2m_he_7_7, l2m_he_6_6, l2m_he_5_5, l2m_he_4_4, l2m_he_3_3, l2m_he_2_2, l2m_he_1_1, l2m_he_0_0
    )
    dcm_le_0_0 <= ((pl_cg_0_0 & pcr0_dout_2[7]) & dcm_0_0)
    dcm_le_1_1 <= ((pl_cg_1_1 & pcr1_dout_2[7]) & dcm_1_1)
    dcm_le_2_2 <= ((pl_cg_2_2 & pcr2_dout_2[7]) & dcm_2_2)
    dcm_le_3_3 <= ((pl_cg_3_3 & pcr3_dout_2[7]) & dcm_3_3)
    dcm_le_4_4 <= ((pl_cg_4_4 & pcr4_dout_2[7]) & dcm_4_4)
    dcm_le_5_5 <= ((pl_cg_5_5 & pcr5_dout_2[7]) & dcm_5_5)
    dcm_le_6_6 <= ((pl_cg_6_6 & pcr6_dout_2[7]) & dcm_6_6)
    dcm_le_7_7 <= ((pl_cg_7_7 & pcr7_dout_2[7]) & dcm_7_7)
    dcm_le <= cat(
      dcm_le_7_7, dcm_le_6_6, dcm_le_5_5, dcm_le_4_4, dcm_le_3_3, dcm_le_2_2, dcm_le_1_1, dcm_le_0_0
    )
    dtm_le_0_0 <= ((pl_cg_0_0 & pcr0_dout_2[9]) & dtm_0_0)
    dtm_le_1_1 <= ((pl_cg_1_1 & pcr1_dout_2[9]) & dtm_1_1)
    dtm_le_2_2 <= ((pl_cg_2_2 & pcr2_dout_2[9]) & dtm_2_2)
    dtm_le_3_3 <= ((pl_cg_3_3 & pcr3_dout_2[9]) & dtm_3_3)
    dtm_le_4_4 <= ((pl_cg_4_4 & pcr4_dout_2[9]) & dtm_4_4)
    dtm_le_5_5 <= ((pl_cg_5_5 & pcr5_dout_2[9]) & dtm_5_5)
    dtm_le_6_6 <= ((pl_cg_6_6 & pcr6_dout_2[9]) & dtm_6_6)
    dtm_le_7_7 <= ((pl_cg_7_7 & pcr7_dout_2[9]) & dtm_7_7)
    dtm_le <= cat(
      dtm_le_7_7, dtm_le_6_6, dtm_le_5_5, dtm_le_4_4, dtm_le_3_3, dtm_le_2_2, dtm_le_1_1, dtm_le_0_0
    )
    l2m_le_0_0 <= ((pl_cg_0_0 & pcr0_dout_2[11]) & l2m_0_0)
    l2m_le_1_1 <= ((pl_cg_1_1 & pcr1_dout_2[11]) & l2m_1_1)
    l2m_le_2_2 <= ((pl_cg_2_2 & pcr2_dout_2[11]) & l2m_2_2)
    l2m_le_3_3 <= ((pl_cg_3_3 & pcr3_dout_2[11]) & l2m_3_3)
    l2m_le_4_4 <= ((pl_cg_4_4 & pcr4_dout_2[11]) & l2m_4_4)
    l2m_le_5_5 <= ((pl_cg_5_5 & pcr5_dout_2[11]) & l2m_5_5)
    l2m_le_6_6 <= ((pl_cg_6_6 & pcr6_dout_2[11]) & l2m_6_6)
    l2m_le_7_7 <= ((pl_cg_7_7 & pcr7_dout_2[11]) & l2m_7_7)
    l2m_le <= cat(
      l2m_le_7_7, l2m_le_6_6, l2m_le_5_5, l2m_le_4_4, l2m_le_3_3, l2m_le_2_2, l2m_le_1_1, l2m_le_0_0
    )
    _ph_icge_0_0_112 = (((ph_cg_0_0 & th_0_0).replicate(3) & tg0_ityp_e[8..6]) & cat(pcr0_dout_2[22], pcr0_dout_2[20], pcr0_dout_2[18]))
    ph_icge_0_0 <= reduce_or(_ph_icge_0_0_112)
    _ph_icge_1_1_113 = (((ph_cg_1_1 & th_1_1).replicate(3) & tg0_ityp_e[8..6]) & cat(pcr1_dout_2[22], pcr1_dout_2[20], pcr1_dout_2[18]))
    ph_icge_1_1 <= reduce_or(_ph_icge_1_1_113)
    _ph_icge_2_2_114 = (((ph_cg_2_2 & th_2_2).replicate(3) & tg0_ityp_e[8..6]) & cat(pcr2_dout_2[22], pcr2_dout_2[20], pcr2_dout_2[18]))
    ph_icge_2_2 <= reduce_or(_ph_icge_2_2_114)
    _ph_icge_3_3_115 = (((ph_cg_3_3 & th_3_3).replicate(3) & tg0_ityp_e[8..6]) & cat(pcr3_dout_2[22], pcr3_dout_2[20], pcr3_dout_2[18]))
    ph_icge_3_3 <= reduce_or(_ph_icge_3_3_115)
    _ph_icge_4_4_116 = (((ph_cg_4_4 & th_4_4).replicate(3) & tg1_ityp_e[8..6]) & cat(pcr4_dout_2[22], pcr4_dout_2[20], pcr4_dout_2[18]))
    ph_icge_4_4 <= reduce_or(_ph_icge_4_4_116)
    _ph_icge_5_5_117 = (((ph_cg_5_5 & th_5_5).replicate(3) & tg1_ityp_e[8..6]) & cat(pcr5_dout_2[22], pcr5_dout_2[20], pcr5_dout_2[18]))
    ph_icge_5_5 <= reduce_or(_ph_icge_5_5_117)
    _ph_icge_6_6_118 = (((ph_cg_6_6 & th_6_6).replicate(3) & tg1_ityp_e[8..6]) & cat(pcr6_dout_2[22], pcr6_dout_2[20], pcr6_dout_2[18]))
    ph_icge_6_6 <= reduce_or(_ph_icge_6_6_118)
    _ph_icge_7_7_119 = (((ph_cg_7_7 & th_7_7).replicate(3) & tg1_ityp_e[8..6]) & cat(pcr7_dout_2[22], pcr7_dout_2[20], pcr7_dout_2[18]))
    ph_icge_7_7 <= reduce_or(_ph_icge_7_7_119)
    ph_icge <= cat(
      ph_icge_7_7, ph_icge_6_6, ph_icge_5_5, ph_icge_4_4, ph_icge_3_3, ph_icge_2_2, ph_icge_1_1,
      ph_icge_0_0
    )
    _pl_icge_0_0_120 = (((pl_cg_0_0 & th_0_0).replicate(3) & tg0_ityp_e[8..6]) & cat(pcr0_dout_2[10], pcr0_dout_2[8], pcr0_dout_2[6]))
    pl_icge_0_0 <= reduce_or(_pl_icge_0_0_120)
    _pl_icge_1_1_121 = (((pl_cg_1_1 & th_1_1).replicate(3) & tg0_ityp_e[8..6]) & cat(pcr1_dout_2[10], pcr1_dout_2[8], pcr1_dout_2[6]))
    pl_icge_1_1 <= reduce_or(_pl_icge_1_1_121)
    _pl_icge_2_2_122 = (((pl_cg_2_2 & th_2_2).replicate(3) & tg0_ityp_e[8..6]) & cat(pcr2_dout_2[10], pcr2_dout_2[8], pcr2_dout_2[6]))
    pl_icge_2_2 <= reduce_or(_pl_icge_2_2_122)
    _pl_icge_3_3_123 = (((pl_cg_3_3 & th_3_3).replicate(3) & tg0_ityp_e[8..6]) & cat(pcr3_dout_2[10], pcr3_dout_2[8], pcr3_dout_2[6]))
    pl_icge_3_3 <= reduce_or(_pl_icge_3_3_123)
    _pl_icge_4_4_124 = (((pl_cg_4_4 & th_4_4).replicate(3) & tg1_ityp_e[8..6]) & cat(pcr4_dout_2[10], pcr4_dout_2[8], pcr4_dout_2[6]))
    pl_icge_4_4 <= reduce_or(_pl_icge_4_4_124)
    _pl_icge_5_5_125 = (((pl_cg_5_5 & th_5_5).replicate(3) & tg1_ityp_e[8..6]) & cat(pcr5_dout_2[10], pcr5_dout_2[8], pcr5_dout_2[6]))
    pl_icge_5_5 <= reduce_or(_pl_icge_5_5_125)
    _pl_icge_6_6_126 = (((pl_cg_6_6 & th_6_6).replicate(3) & tg1_ityp_e[8..6]) & cat(pcr6_dout_2[10], pcr6_dout_2[8], pcr6_dout_2[6]))
    pl_icge_6_6 <= reduce_or(_pl_icge_6_6_126)
    _pl_icge_7_7_127 = (((pl_cg_7_7 & th_7_7).replicate(3) & tg1_ityp_e[8..6]) & cat(pcr7_dout_2[10], pcr7_dout_2[8], pcr7_dout_2[6]))
    pl_icge_7_7 <= reduce_or(_pl_icge_7_7_127)
    pl_icge <= cat(
      pl_icge_7_7, pl_icge_6_6, pl_icge_5_5, pl_icge_4_4, pl_icge_3_3, pl_icge_2_2, pl_icge_1_1,
      pl_icge_0_0
    )
    mm_tid_0_0 <= (((~mm_mtyp[4]) & (~mm_mtyp[3])) & (~mm_mtyp[2]))
    mm_tid_1_1 <= (((~mm_mtyp[4]) & (~mm_mtyp[3])) & mm_mtyp[2])
    mm_tid_2_2 <= (((~mm_mtyp[4]) & mm_mtyp[3]) & (~mm_mtyp[2]))
    mm_tid_3_3 <= (((~mm_mtyp[4]) & mm_mtyp[3]) & mm_mtyp[2])
    mm_tid_4_4 <= ((mm_mtyp[4] & (~mm_mtyp[3])) & (~mm_mtyp[2]))
    mm_tid_5_5 <= ((mm_mtyp[4] & (~mm_mtyp[3])) & mm_mtyp[2])
    mm_tid_6_6 <= ((mm_mtyp[4] & mm_mtyp[3]) & (~mm_mtyp[2]))
    mm_tid_7_7 <= ((mm_mtyp[4] & mm_mtyp[3]) & mm_mtyp[2])
    mm_tid <= cat(
      mm_tid_7_7, mm_tid_6_6, mm_tid_5_5, mm_tid_4_4, mm_tid_3_3, mm_tid_2_2, mm_tid_1_1, mm_tid_0_0
    )
    ph_mme_0_0 <= ((ph_mm_0_0 & mm_tid_0_0) & reduce_or((mm_l2e & pcr0_dout_2[23..20])))
    ph_mme_1_1 <= ((ph_mm_1_1 & mm_tid_1_1) & reduce_or((mm_l2e & pcr1_dout_2[23..20])))
    ph_mme_2_2 <= ((ph_mm_2_2 & mm_tid_2_2) & reduce_or((mm_l2e & pcr2_dout_2[23..20])))
    ph_mme_3_3 <= ((ph_mm_3_3 & mm_tid_3_3) & reduce_or((mm_l2e & pcr3_dout_2[23..20])))
    ph_mme_4_4 <= ((ph_mm_4_4 & mm_tid_4_4) & reduce_or((mm_l2e & pcr4_dout_2[23..20])))
    ph_mme_5_5 <= ((ph_mm_5_5 & mm_tid_5_5) & reduce_or((mm_l2e & pcr5_dout_2[23..20])))
    ph_mme_6_6 <= ((ph_mm_6_6 & mm_tid_6_6) & reduce_or((mm_l2e & pcr6_dout_2[23..20])))
    ph_mme_7_7 <= ((ph_mm_7_7 & mm_tid_7_7) & reduce_or((mm_l2e & pcr7_dout_2[23..20])))
    ph_mme <= cat(
      ph_mme_7_7, ph_mme_6_6, ph_mme_5_5, ph_mme_4_4, ph_mme_3_3, ph_mme_2_2, ph_mme_1_1, ph_mme_0_0
    )
    pl_mme_0_0 <= ((pl_mm_0_0 & mm_tid_0_0) & reduce_or((mm_l2e & pcr0_dout_2[11..8])))
    pl_mme_1_1 <= ((pl_mm_1_1 & mm_tid_1_1) & reduce_or((mm_l2e & pcr1_dout_2[11..8])))
    pl_mme_2_2 <= ((pl_mm_2_2 & mm_tid_2_2) & reduce_or((mm_l2e & pcr2_dout_2[11..8])))
    pl_mme_3_3 <= ((pl_mm_3_3 & mm_tid_3_3) & reduce_or((mm_l2e & pcr3_dout_2[11..8])))
    pl_mme_4_4 <= ((pl_mm_4_4 & mm_tid_4_4) & reduce_or((mm_l2e & pcr4_dout_2[11..8])))
    pl_mme_5_5 <= ((pl_mm_5_5 & mm_tid_5_5) & reduce_or((mm_l2e & pcr5_dout_2[11..8])))
    pl_mme_6_6 <= ((pl_mm_6_6 & mm_tid_6_6) & reduce_or((mm_l2e & pcr6_dout_2[11..8])))
    pl_mme_7_7 <= ((pl_mm_7_7 & mm_tid_7_7) & reduce_or((mm_l2e & pcr7_dout_2[11..8])))
    pl_mme <= cat(
      pl_mme_7_7, pl_mme_6_6, pl_mme_5_5, pl_mme_4_4, pl_mme_3_3, pl_mme_2_2, pl_mme_1_1, pl_mme_0_0
    )
    xb_0_0 <= ((((~xbar[2]) & xbar[1]) & (~xbar[0])) | ((xbar[2] & xbar[1]) & (~xbar[0])))
    xb_1_1 <= ((((~xbar[2]) & xbar[1]) & xbar[0]) | ((xbar[2] & xbar[1]) & xbar[0]))
    xb_2_2 <= (((~xbar[2]) & (~xbar[1])) & (~xbar[0]))
    xb_3_3 <= ((xbar[2] & (~xbar[1])) & xbar[0])
    xb_4_4 <= (((~xbar[2]) & (~xbar[1])) & xbar[0])
    xb_5_5 <= ((xbar[2] & (~xbar[1])) & (~xbar[0]))
    xb <= cat(xb_5_5, xb_4_4, xb_3_3, xb_2_2, xb_1_1, xb_0_0)
    ph_xbe_0_0 <= (((((ph_xb_0_0 & xbar[6]) & (~xbtid[2])) & (~xbtid[1])) & (~xbtid[0])) & reduce_or((xb & pcr0_dout_2[23..18])))
    ph_xbe_1_1 <= (((((ph_xb_1_1 & xbar[6]) & (~xbtid[2])) & (~xbtid[1])) & xbtid[0]) & reduce_or((xb & pcr1_dout_2[23..18])))
    ph_xbe_2_2 <= (((((ph_xb_2_2 & xbar[6]) & (~xbtid[2])) & xbtid[1]) & (~xbtid[0])) & reduce_or((xb & pcr2_dout_2[23..18])))
    ph_xbe_3_3 <= (((((ph_xb_3_3 & xbar[6]) & (~xbtid[2])) & xbtid[1]) & xbtid[0]) & reduce_or((xb & pcr3_dout_2[23..18])))
    ph_xbe_4_4 <= (((((ph_xb_4_4 & xbar[6]) & xbtid[2]) & (~xbtid[1])) & (~xbtid[0])) & reduce_or((xb & pcr4_dout_2[23..18])))
    ph_xbe_5_5 <= (((((ph_xb_5_5 & xbar[6]) & xbtid[2]) & (~xbtid[1])) & xbtid[0]) & reduce_or((xb & pcr5_dout_2[23..18])))
    ph_xbe_6_6 <= (((((ph_xb_6_6 & xbar[6]) & xbtid[2]) & xbtid[1]) & (~xbtid[0])) & reduce_or((xb & pcr6_dout_2[23..18])))
    ph_xbe_7_7 <= (((((ph_xb_7_7 & xbar[6]) & xbtid[2]) & xbtid[1]) & xbtid[0]) & reduce_or((xb & pcr7_dout_2[23..18])))
    ph_xbe <= cat(
      ph_xbe_7_7, ph_xbe_6_6, ph_xbe_5_5, ph_xbe_4_4, ph_xbe_3_3, ph_xbe_2_2, ph_xbe_1_1, ph_xbe_0_0
    )
    pl_xbe_0_0 <= (((((pl_xb_0_0 & xbar[6]) & (~xbtid[2])) & (~xbtid[1])) & (~xbtid[0])) & reduce_or((xb & pcr0_dout_2[11..6])))
    pl_xbe_1_1 <= (((((pl_xb_1_1 & xbar[6]) & (~xbtid[2])) & (~xbtid[1])) & xbtid[0]) & reduce_or((xb & pcr1_dout_2[11..6])))
    pl_xbe_2_2 <= (((((pl_xb_2_2 & xbar[6]) & (~xbtid[2])) & xbtid[1]) & (~xbtid[0])) & reduce_or((xb & pcr2_dout_2[11..6])))
    pl_xbe_3_3 <= (((((pl_xb_3_3 & xbar[6]) & (~xbtid[2])) & xbtid[1]) & xbtid[0]) & reduce_or((xb & pcr3_dout_2[11..6])))
    pl_xbe_4_4 <= (((((pl_xb_4_4 & xbar[6]) & xbtid[2]) & (~xbtid[1])) & (~xbtid[0])) & reduce_or((xb & pcr4_dout_2[11..6])))
    pl_xbe_5_5 <= (((((pl_xb_5_5 & xbar[6]) & xbtid[2]) & (~xbtid[1])) & xbtid[0]) & reduce_or((xb & pcr5_dout_2[11..6])))
    pl_xbe_6_6 <= (((((pl_xb_6_6 & xbar[6]) & xbtid[2]) & xbtid[1]) & (~xbtid[0])) & reduce_or((xb & pcr6_dout_2[11..6])))
    pl_xbe_7_7 <= (((((pl_xb_7_7 & xbar[6]) & xbtid[2]) & xbtid[1]) & xbtid[0]) & reduce_or((xb & pcr7_dout_2[11..6])))
    pl_xbe <= cat(
      pl_xbe_7_7, pl_xbe_6_6, pl_xbe_5_5, pl_xbe_4_4, pl_xbe_3_3, pl_xbe_2_2, pl_xbe_1_1, pl_xbe_0_0
    )
    _ph_soe_0_0_128 = (cat(spu_crc[0], spu_ma[0], spu_hash[0], spu_rc4[0], spu_aes[0], spu_des[0]) & pcr0_dout_2[23..18])
    ph_soe_0_0 <= (ph_so_0_0 & reduce_or(_ph_soe_0_0_128))
    _ph_soe_1_1_129 = (cat(spu_crc[1], spu_ma[1], spu_hash[1], spu_rc4[1], spu_aes[1], spu_des[1]) & pcr1_dout_2[23..18])
    ph_soe_1_1 <= (ph_so_1_1 & reduce_or(_ph_soe_1_1_129))
    _ph_soe_2_2_130 = (cat(spu_crc[2], spu_ma[2], spu_hash[2], spu_rc4[2], spu_aes[2], spu_des[2]) & pcr2_dout_2[23..18])
    ph_soe_2_2 <= (ph_so_2_2 & reduce_or(_ph_soe_2_2_130))
    _ph_soe_3_3_131 = (cat(spu_crc[3], spu_ma[3], spu_hash[3], spu_rc4[3], spu_aes[3], spu_des[3]) & pcr3_dout_2[23..18])
    ph_soe_3_3 <= (ph_so_3_3 & reduce_or(_ph_soe_3_3_131))
    _ph_soe_4_4_132 = (cat(spu_crc[4], spu_ma[4], spu_hash[4], spu_rc4[4], spu_aes[4], spu_des[4]) & pcr4_dout_2[23..18])
    ph_soe_4_4 <= (ph_so_4_4 & reduce_or(_ph_soe_4_4_132))
    _ph_soe_5_5_133 = (cat(spu_crc[5], spu_ma[5], spu_hash[5], spu_rc4[5], spu_aes[5], spu_des[5]) & pcr5_dout_2[23..18])
    ph_soe_5_5 <= (ph_so_5_5 & reduce_or(_ph_soe_5_5_133))
    _ph_soe_6_6_134 = (cat(spu_crc[6], spu_ma[6], spu_hash[6], spu_rc4[6], spu_aes[6], spu_des[6]) & pcr6_dout_2[23..18])
    ph_soe_6_6 <= (ph_so_6_6 & reduce_or(_ph_soe_6_6_134))
    _ph_soe_7_7_135 = (cat(spu_crc[7], spu_ma[7], spu_hash[7], spu_rc4[7], spu_aes[7], spu_des[7]) & pcr7_dout_2[23..18])
    ph_soe_7_7 <= (ph_so_7_7 & reduce_or(_ph_soe_7_7_135))
    ph_soe <= cat(
      ph_soe_7_7, ph_soe_6_6, ph_soe_5_5, ph_soe_4_4, ph_soe_3_3, ph_soe_2_2, ph_soe_1_1, ph_soe_0_0
    )
    _pl_soe_0_0_136 = (cat(spu_crc[0], spu_ma[0], spu_hash[0], spu_rc4[0], spu_aes[0], spu_des[0]) & pcr0_dout_2[11..6])
    pl_soe_0_0 <= (pl_so_0_0 & reduce_or(_pl_soe_0_0_136))
    _pl_soe_1_1_137 = (cat(spu_crc[1], spu_ma[1], spu_hash[1], spu_rc4[1], spu_aes[1], spu_des[1]) & pcr1_dout_2[11..6])
    pl_soe_1_1 <= (pl_so_1_1 & reduce_or(_pl_soe_1_1_137))
    _pl_soe_2_2_138 = (cat(spu_crc[2], spu_ma[2], spu_hash[2], spu_rc4[2], spu_aes[2], spu_des[2]) & pcr2_dout_2[11..6])
    pl_soe_2_2 <= (pl_so_2_2 & reduce_or(_pl_soe_2_2_138))
    _pl_soe_3_3_139 = (cat(spu_crc[3], spu_ma[3], spu_hash[3], spu_rc4[3], spu_aes[3], spu_des[3]) & pcr3_dout_2[11..6])
    pl_soe_3_3 <= (pl_so_3_3 & reduce_or(_pl_soe_3_3_139))
    _pl_soe_4_4_140 = (cat(spu_crc[4], spu_ma[4], spu_hash[4], spu_rc4[4], spu_aes[4], spu_des[4]) & pcr4_dout_2[11..6])
    pl_soe_4_4 <= (pl_so_4_4 & reduce_or(_pl_soe_4_4_140))
    _pl_soe_5_5_141 = (cat(spu_crc[5], spu_ma[5], spu_hash[5], spu_rc4[5], spu_aes[5], spu_des[5]) & pcr5_dout_2[11..6])
    pl_soe_5_5 <= (pl_so_5_5 & reduce_or(_pl_soe_5_5_141))
    _pl_soe_6_6_142 = (cat(spu_crc[6], spu_ma[6], spu_hash[6], spu_rc4[6], spu_aes[6], spu_des[6]) & pcr6_dout_2[11..6])
    pl_soe_6_6 <= (pl_so_6_6 & reduce_or(_pl_soe_6_6_142))
    _pl_soe_7_7_143 = (cat(spu_crc[7], spu_ma[7], spu_hash[7], spu_rc4[7], spu_aes[7], spu_des[7]) & pcr7_dout_2[11..6])
    pl_soe_7_7 <= (pl_so_7_7 & reduce_or(_pl_soe_7_7_143))
    pl_soe <= cat(
      pl_soe_7_7, pl_soe_6_6, pl_soe_5_5, pl_soe_4_4, pl_soe_3_3, pl_soe_2_2, pl_soe_1_1, pl_soe_0_0
    )
    ph_sbe_0_0 <= (ph_sb_0_0 & reduce_or((cat(crcb[0], mab[0], hashb[0], rc4b[0], aesb[0], desb[0]) & pcr0_dout_2[23..18])))
    ph_sbe_1_1 <= (ph_sb_1_1 & reduce_or((cat(crcb[1], mab[1], hashb[1], rc4b[1], aesb[1], desb[1]) & pcr1_dout_2[23..18])))
    ph_sbe_2_2 <= (ph_sb_2_2 & reduce_or((cat(crcb[2], mab[2], hashb[2], rc4b[2], aesb[2], desb[2]) & pcr2_dout_2[23..18])))
    ph_sbe_3_3 <= (ph_sb_3_3 & reduce_or((cat(crcb[3], mab[3], hashb[3], rc4b[3], aesb[3], desb[3]) & pcr3_dout_2[23..18])))
    ph_sbe_4_4 <= (ph_sb_4_4 & reduce_or((cat(crcb[4], mab[4], hashb[4], rc4b[4], aesb[4], desb[4]) & pcr4_dout_2[23..18])))
    ph_sbe_5_5 <= (ph_sb_5_5 & reduce_or((cat(crcb[5], mab[5], hashb[5], rc4b[5], aesb[5], desb[5]) & pcr5_dout_2[23..18])))
    ph_sbe_6_6 <= (ph_sb_6_6 & reduce_or((cat(crcb[6], mab[6], hashb[6], rc4b[6], aesb[6], desb[6]) & pcr6_dout_2[23..18])))
    ph_sbe_7_7 <= (ph_sb_7_7 & reduce_or((cat(crcb[7], mab[7], hashb[7], rc4b[7], aesb[7], desb[7]) & pcr7_dout_2[23..18])))
    ph_sbe <= cat(
      ph_sbe_7_7, ph_sbe_6_6, ph_sbe_5_5, ph_sbe_4_4, ph_sbe_3_3, ph_sbe_2_2, ph_sbe_1_1, ph_sbe_0_0
    )
    pl_sbe_0_0 <= (pl_sb_0_0 & reduce_or((cat(crcb[0], mab[0], hashb[0], rc4b[0], aesb[0], desb[0]) & pcr0_dout_2[11..6])))
    pl_sbe_1_1 <= (pl_sb_1_1 & reduce_or((cat(crcb[1], mab[1], hashb[1], rc4b[1], aesb[1], desb[1]) & pcr1_dout_2[11..6])))
    pl_sbe_2_2 <= (pl_sb_2_2 & reduce_or((cat(crcb[2], mab[2], hashb[2], rc4b[2], aesb[2], desb[2]) & pcr2_dout_2[11..6])))
    pl_sbe_3_3 <= (pl_sb_3_3 & reduce_or((cat(crcb[3], mab[3], hashb[3], rc4b[3], aesb[3], desb[3]) & pcr3_dout_2[11..6])))
    pl_sbe_4_4 <= (pl_sb_4_4 & reduce_or((cat(crcb[4], mab[4], hashb[4], rc4b[4], aesb[4], desb[4]) & pcr4_dout_2[11..6])))
    pl_sbe_5_5 <= (pl_sb_5_5 & reduce_or((cat(crcb[5], mab[5], hashb[5], rc4b[5], aesb[5], desb[5]) & pcr5_dout_2[11..6])))
    pl_sbe_6_6 <= (pl_sb_6_6 & reduce_or((cat(crcb[6], mab[6], hashb[6], rc4b[6], aesb[6], desb[6]) & pcr6_dout_2[11..6])))
    pl_sbe_7_7 <= (pl_sb_7_7 & reduce_or((cat(crcb[7], mab[7], hashb[7], rc4b[7], aesb[7], desb[7]) & pcr7_dout_2[11..6])))
    pl_sbe <= cat(
      pl_sbe_7_7, pl_sbe_6_6, pl_sbe_5_5, pl_sbe_4_4, pl_sbe_3_3, pl_sbe_2_2, pl_sbe_1_1, pl_sbe_0_0
    )
    pich_wrap_0_0 <= (pdp_pich_wrap[0] & pcr0_dout_2[5])
    pich_wrap_1_1 <= (pdp_pich_wrap[1] & pcr1_dout_2[5])
    pich_wrap_2_2 <= (pdp_pich_wrap[2] & pcr2_dout_2[5])
    pich_wrap_3_3 <= (pdp_pich_wrap[3] & pcr3_dout_2[5])
    pich_wrap_4_4 <= (pdp_pich_wrap[4] & pcr4_dout_2[5])
    pich_wrap_5_5 <= (pdp_pich_wrap[5] & pcr5_dout_2[5])
    pich_wrap_6_6 <= (pdp_pich_wrap[6] & pcr6_dout_2[5])
    pich_wrap_7_7 <= (pdp_pich_wrap[7] & pcr7_dout_2[5])
    pich_wrap <= cat(
      pich_wrap_7_7, pich_wrap_6_6, pich_wrap_5_5, pich_wrap_4_4, pich_wrap_3_3, pich_wrap_2_2,
      pich_wrap_1_1, pich_wrap_0_0
    )
    picl_wrap_0_0 <= (pdp_picl_wrap[0] & pcr0_dout_2[4])
    picl_wrap_1_1 <= (pdp_picl_wrap[1] & pcr1_dout_2[4])
    picl_wrap_2_2 <= (pdp_picl_wrap[2] & pcr2_dout_2[4])
    picl_wrap_3_3 <= (pdp_picl_wrap[3] & pcr3_dout_2[4])
    picl_wrap_4_4 <= (pdp_picl_wrap[4] & pcr4_dout_2[4])
    picl_wrap_5_5 <= (pdp_picl_wrap[5] & pcr5_dout_2[4])
    picl_wrap_6_6 <= (pdp_picl_wrap[6] & pcr6_dout_2[4])
    picl_wrap_7_7 <= (pdp_picl_wrap[7] & pcr7_dout_2[4])
    picl_wrap <= cat(
      picl_wrap_7_7, picl_wrap_6_6, picl_wrap_5_5, picl_wrap_4_4, picl_wrap_3_3, picl_wrap_2_2,
      picl_wrap_1_1, picl_wrap_0_0
    )
    disable_l_0_0 <= pcr0_dout_2[17]
    disable_l_1_1 <= pcr1_dout_2[17]
    disable_l_2_2 <= pcr2_dout_2[17]
    disable_l_3_3 <= pcr3_dout_2[17]
    disable_l_4_4 <= pcr4_dout_2[17]
    disable_l_5_5 <= pcr5_dout_2[17]
    disable_l_6_6 <= pcr6_dout_2[17]
    disable_l_7_7 <= pcr7_dout_2[17]
    disable_l <= cat(
      disable_l_7_7, disable_l_6_6, disable_l_5_5, disable_l_4_4, disable_l_3_3, disable_l_2_2,
      disable_l_1_1, disable_l_0_0
    )
    disable_h_0_0 <= pcr0_dout_2[29]
    disable_h_1_1 <= pcr1_dout_2[29]
    disable_h_2_2 <= pcr2_dout_2[29]
    disable_h_3_3 <= pcr3_dout_2[29]
    disable_h_4_4 <= pcr4_dout_2[29]
    disable_h_5_5 <= pcr5_dout_2[29]
    disable_h_6_6 <= pcr6_dout_2[29]
    disable_h_7_7 <= pcr7_dout_2[29]
    disable_h <= cat(
      disable_h_7_7, disable_h_6_6, disable_h_5_5, disable_h_4_4, disable_h_3_3, disable_h_2_2,
      disable_h_1_1, disable_h_0_0
    )
  end
end
