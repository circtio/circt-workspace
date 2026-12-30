# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_ifqctl.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_ifqctl.v:35 (fixed configuration)
class SparcIfuIfqctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_ifqctl"
  end

  output :ifu_lsu_inv_clear
  output :ifu_lsu_ibuf_busy
  output :ifu_lsu_asi_ack
  output :ifu_lsu_ldxa_illgl_va_w2
  output :ifu_lsu_fwd_wr_ack
  output :ifu_lsu_pcxreq_d
  output :ifu_lsu_destid_s, width: 3
  output :ifu_tlu_l2imiss, width: 4
  output :ifq_fcl_stallreq
  output :ifq_swl_stallreq
  output :ifq_fcl_flush_sonly_e
  output :ifq_fcl_wrreq_bf
  output :ifq_fcl_rdreq_bf
  output :ifq_fcl_icd_wrreq_bf
  output :ifq_fcl_ictv_wrreq_bf
  output :ifq_erb_fwdrd_bf
  output :ifq_erb_rdtag_f
  output :ifq_erb_rdinst_f
  output :ifq_erb_asi_erren_i2
  output :ifq_erb_asi_errstat_i2
  output :ifq_erb_asi_errinj_i2
  output :ifq_erb_asi_erraddr_i2
  output :ifq_erb_asi_imask_i2
  output :ifq_erb_asiwr_i2
  output :ifq_fcl_asird_bf
  output :ifq_fcl_asi_tid_bf, width: 2
  output :ifq_erb_ue_rep
  output :ifq_erb_ce_rep
  output :ifq_erb_l2_ue
  output :ifq_erb_io_ue
  output :ifq_erb_ifet_ce
  output :ifq_erb_l2err_tid, width: 2
  output :ifq_icv_wrdata_bf
  output :ifq_icd_worden_bf, width: 4
  output :ifq_fcl_fill_thr, width: 4
  output :ifq_dtu_thrrdy, width: 4
  output :ifq_dtu_pred_rdy, width: 4
  output :ifc_ifd_filladdr4_i2
  output :ifc_ifd_reqvalid_e
  output :ifc_ifd_idx_sel_fwd_i2
  output :ifc_ifd_errinv_e
  output :ifc_ifd_uncached_e
  output :ifc_ifd_thrid_e, width: 2
  output :ifc_ifd_pcxline_adj_d, width: 3
  output :ifc_inv_asireq_i2
  output :ifc_ifd_repway_s, width: 2
  output :ifq_sscan_data, width: 4
  output :ifc_ifd_milfill_sel_i2_l, width: 4
  output :ifc_ifd_finst_sel_l, width: 4
  output :ifc_ifd_milreq_sel_d_l, width: 4
  output :ifc_ifd_ifqbyp_sel_fwd_l
  output :ifc_ifd_ifqbyp_sel_inq_l
  output :ifc_ifd_ifqbyp_sel_asi_l
  output :ifc_ifd_ifqbyp_sel_lsu_l
  output :ifc_ifd_ifqbyp_en_l
  output :ifc_ifd_addr_sel_bist_i2_l
  output :ifc_ifd_addr_sel_asi_i2_l
  output :ifc_ifd_addr_sel_old_i2_l
  output :ifc_ifd_addr_sel_fill_i2_l
  output :ifq_icd_data_sel_bist_i2
  output :ifq_icd_data_sel_fill_i2
  output :ifq_icd_data_sel_old_i2
  output :ifc_ifd_ldmil_sel_new, width: 4
  output :ifc_ifd_ld_inq_i1
  output :ifc_inv_ifqadv_i2
  output :so
  input :lsu_ifu_cpxpkt_wayvld_i1
  input :ifd_ifc_milhit_s, width: 4
  input :ifd_ifc_instoffset0, width: 2
  input :ifd_ifc_instoffset1, width: 2
  input :ifd_ifc_instoffset2, width: 2
  input :ifd_ifc_instoffset3, width: 2
  input :ifd_ifc_cpxvalid_i1
  input :ifd_ifc_cpxreq_i1, width: 5
  input :ifd_ifc_cpxreq_nxt, width: 4
  input :ifd_ifc_cpxthr_nxt, width: 2
  input :ifd_ifc_cpxvld_i2
  input :ifd_ifc_iobpkt_i2
  input :ifd_ifc_4bpkt_i2
  input :ifd_ifc_cpxnc_i2
  input :ifd_ifc_fwd2ic_i2
  input :ifd_ifc_cpxce_i2
  input :ifd_ifc_cpxue_i2
  input :ifd_ifc_cpxms_i2
  input :ifd_ifc_miladdr4_i2, width: 4
  input :ifd_ifc_asiaddr_i2, width: 2
  input :ifd_ifc_asi_vachklo_i2
  input :ifd_ifc_destid0, width: 3
  input :ifd_ifc_destid1, width: 3
  input :ifd_ifc_destid2, width: 3
  input :ifd_ifc_destid3, width: 3
  input :ifd_ifc_newdestid_s, width: 3
  input :ifd_ifc_pcxline_d, width: 3
  input :inv_ifc_inv_pending
  input :fcl_ifq_icmiss_s1
  input :fcl_ifq_rdreq_s1
  input :fcl_ifq_thr_s1, width: 2
  input :fcl_ifq_canthr, width: 4
  input :fcl_ifq_grant_bf
  input :dtu_ifq_kill_latest_d
  input :erb_ifq_ifeterr_d1
  input :erb_ifq_itlberr_s1
  input :lsu_ifu_pcxpkt_ack_d
  input :lsu_ifu_direct_map_l1
  input :lsu_ifu_asi_vld
  input :lsu_ifu_asi_state, width: 8
  input :lsu_ifu_asi_load
  input :lsu_ifu_asi_thrid, width: 2
  input :fcl_ifq_icache_en_s_l
  input :mbist_ifq_run_bist
  input :mbist_icache_write
  input :mbist_icache_read
  input :ctu_sscan_tid, width: 4
  input :rclk
  input :se
  input :si
  input :gdbginit_l
  input :arst_l
  input :grst_l
  input :rst_tri_en
  input :sehold

  wire :thr_s1, width: 4
  wire :thr_d1, width: 4
  wire :thr_e1, width: 4
  wire :dfthr_f, width: 4
  wire :dfthr_next_i2, width: 4
  wire :dfthr_i2, width: 4
  wire :milfthr_i2, width: 4
  wire :dpcxthr_s, width: 4
  wire :dpcxthr_d, width: 4
  wire :thrid_d, width: 2
  wire :thrid_e, width: 2
  wire :pcx_accept_d, width: 4
  wire :req_pending_d
  wire :req_accept_d
  wire :pcxreq_vbit_d
  wire :comp_valid_s, width: 4
  wire :mil_valid_s, width: 4
  wire :mil_cancel, width: 4
  wire :finst_i2, width: 4
  wire :finst0, width: 4
  wire :finst1, width: 4
  wire :finst2, width: 4
  wire :finst3, width: 4
  wire :milchld0, width: 3
  wire :milchld1, width: 3
  wire :milchld2, width: 3
  wire :milchld3, width: 3
  wire :next_milchld, width: 3
  wire :milchld_d1, width: 3
  wire :milchld_vld_f
  wire :next_milchld_i2
  wire :milchld_vld_i2
  wire :mil0_state, width: 4
  wire :mil1_state, width: 4
  wire :mil2_state, width: 4
  wire :mil3_state, width: 4
  wire :i2out, width: 3
  wire :any_milhit_qual_s
  wire :any_qualhit_or_io_s
  wire :icmiss_qual_s
  wire :oldreq_valid
  wire :next_wrreq_i2
  wire :wrreq_f
  wire :block_fetch_s1
  wire :block_fetch_d1
  wire :mil_thr_ready, width: 4
  wire :all_retry_rdy_e1, width: 4
  wire :all_retry_rdy_m1, width: 4
  wire :retry_rdy_final_d1
  wire :retry_rdy_e1
  wire :rst_starv_ctr_l
  wire :starv_alert
  wire :milhit_vec_s, width: 4
  wire :any_milhit_s
  wire :rand_repway_s, width: 2
  wire :errthr_d1, width: 4
  wire :err_vec_d1, width: 4
  wire :err_req, width: 4
  wire :errinv_d1
  wire :ifeterr_qual_d1
  wire :ifeterr_e1
  wire :thr_match_d1e1
  wire :ifqadv_i1
  wire :ifqadvi2_nxt
  wire :ifqadv_i2_ff
  wire :access_grant_l
  wire :addrbit4_i2
  wire :addrbit4_nxt_i2
  wire :cpxreq_i2, width: 4
  wire :cpxthr_i2, width: 2
  wire :uncached_i2
  wire :uncached_s
  wire :mil_vld_i2
  wire :mil_uncan_i2
  wire :mil_nc_i2
  wire :mil_nc_e
  wire :mil_nc_d
  wire :uncached_fill_i2
  wire :uncached_f
  wire :mil_nc_vec, width: 4
  wire :mil_nc_vec_nxt, width: 4
  wire :pcxreq_s, width: 4
  wire :pcxreq_qual_s, width: 4
  wire :rr_gnt, width: 4
  wire :fill_addr4_i2, width: 4
  wire :newreq_valid
  wire :nextreq_valid_s
  wire :req_valid_d
  wire :inq_vld
  wire :inq_vld_nxt
  wire :ic_pkt_i1
  wire :filltid_i2, width: 2
  wire :next_filltid_i2, width: 2
  wire :filltid_f, width: 2
  wire :imissrtn_i2
  wire :imissrtn_next_i2
  wire :imissrtn_f
  wire :imissrtn_i1
  wire :invalidate_i1
  wire :icmiss_thr_s, width: 4
  wire :icmiss_thr_d, width: 4
  wire :icmiss_d1
  wire :icmiss_qual_d1
  wire :canthr_s1
  wire :canthr_d1
  wire :canthr_s1_del1
  wire :itlberr_d1
  wire :old_destid_s, width: 3
  wire :destid_iob_s
  wire :destid_iob_d
  wire :iosp_d1_l
  wire :n763
  wire :wrt_tir, width: 4
  wire :wr_complete_f, width: 4
  wire :pred_rdy_i2, width: 4
  wire :fill_retn_thr_i2, width: 4
  wire :filladdr4_f
  wire :milhit_to_thr_s, width: 4
  wire :icmiss_for_milchk, width: 4
  wire :qualhit_pe_s, width: 4
  wire :qualhit_or_io_s, width: 4
  wire :l2_ue_i2
  wire :l2_ce_i2
  wire :io_ue_i2
  wire :l2_miss_i2
  wire :l2_miss_f
  wire :ce_rep_i2
  wire :ue_rep_i2
  wire :fwdreq_i2
  wire :fwdreq_i3
  wire :fwd_stall
  wire :fwdwr_i3
  wire :fwdrd_i3
  wire :cpxnc_i3
  wire :stallreq_d0
  wire :stallreq_d1
  wire :ifu_asireq_i1
  wire :ifu_asireq_i0
  wire :byp_sel_asi_l
  wire :asird_i1
  wire :asireq_i2
  wire :asireq_i2_l
  wire :asi_load_i1
  wire :asi_load_i2
  wire :asi_vld_next
  wire :asi_vld_i0
  wire :asi_vld_qual_i0
  wire :asi_state_i1, width: 8
  wire :asi_ic_data_i1
  wire :asi_ic_data_i2
  wire :asi_ic_tag_i1
  wire :asi_ic_tag_i2
  wire :asi_erren_i1
  wire :asi_errstat_i1
  wire :asi_errinj_i1
  wire :asi_erraddr_i1
  wire :asi_imask_i1
  wire :asi_ic_data_unchk_i1
  wire :asi_ic_tag_unchk_i1
  wire :asi_erren_unchk_i1
  wire :asi_errstat_unchk_i1
  wire :asi_errinj_unchk_i1
  wire :asi_erraddr_unchk_i1
  wire :asi_imask_unchk_i1
  wire :illva_i0
  wire :illva_i1
  wire :illva_i2
  wire :illva_f
  wire :illva_s
  wire :illva_w2
  wire :word_sel_i2, width: 4
  wire :bist_op
  wire :rdinst_bf
  wire :rd_tag_bf
  wire :errpkt_i1
  wire :stpkt_i1
  wire :strmack_i1
  wire :ldpkt_i1
  wire :evpkt_i1
  wire :errpkt_i2
  wire :icv_wrdata_i2
  wire :icv_wbit_i2
  wire :icv_wrdata_f
  wire :rst_way_lfsr
  wire :inq_wayvld_i1
  wire :inq_wayvld_i1_nxt
  wire :ldinv_i1
  wire :ldinv_i2_nxt
  wire :ldinv_i2
  wire :ifq_reset
  wire :rnd_reset
  wire :ifq_reset_l
  wire :clk
  wire :finst_ev, width: 4
  wire :finst_od, width: 4
  wire :finst_i2_l, width: 4
  wire :filltid_i2_l, width: 2
  wire :rstff_si
  wire :mil0_fsm_ifc_errreq
  wire :mil0_fsm_ifc_wrt_tir
  wire :mil0_fsm_ifc_comp_valid
  wire :mil0_fsm_ifc_mil_valid
  wire :mil0_fsm_ifc_mil_cancel
  wire :mil0_fsm_ifc_thr_ready
  wire :mil0_fsm_ifc_pred_rdy
  wire :mil0_fsm_ifc_pcxreq
  wire :mil0_fsm_ifc_addrbit4_i2
  wire :mil0_fsm_ifc_milchld, width: 3
  wire :mil0_fsm_ifc_milstate, width: 4
  wire :mil0_ifc_fsm_can_thisthr
  wire :mil0_ifc_fsm_fill_thisthr_i2
  wire :mil0_ifc_fsm_wr_complete_f
  wire :mil0_ifc_fsm_imiss_thisthr_s
  wire :mil0_ifc_fsm_hiton_thismil_s
  wire :mil0_ifc_fsm_pcxaccept_thisthr
  wire :mil0_ifc_fsm_miladdr4
  wire :mil0_ifc_fsm_err_thisthr
  wire :mil1_fsm_ifc_errreq
  wire :mil1_fsm_ifc_wrt_tir
  wire :mil1_fsm_ifc_comp_valid
  wire :mil1_fsm_ifc_mil_valid
  wire :mil1_fsm_ifc_mil_cancel
  wire :mil1_fsm_ifc_thr_ready
  wire :mil1_fsm_ifc_pred_rdy
  wire :mil1_fsm_ifc_pcxreq
  wire :mil1_fsm_ifc_addrbit4_i2
  wire :mil1_fsm_ifc_milchld, width: 3
  wire :mil1_fsm_ifc_milstate, width: 4
  wire :mil1_ifc_fsm_can_thisthr
  wire :mil1_ifc_fsm_fill_thisthr_i2
  wire :mil1_ifc_fsm_wr_complete_f
  wire :mil1_ifc_fsm_imiss_thisthr_s
  wire :mil1_ifc_fsm_hiton_thismil_s
  wire :mil1_ifc_fsm_pcxaccept_thisthr
  wire :mil1_ifc_fsm_miladdr4
  wire :mil1_ifc_fsm_err_thisthr
  wire :mil2_fsm_ifc_errreq
  wire :mil2_fsm_ifc_wrt_tir
  wire :mil2_fsm_ifc_comp_valid
  wire :mil2_fsm_ifc_mil_valid
  wire :mil2_fsm_ifc_mil_cancel
  wire :mil2_fsm_ifc_thr_ready
  wire :mil2_fsm_ifc_pred_rdy
  wire :mil2_fsm_ifc_pcxreq
  wire :mil2_fsm_ifc_addrbit4_i2
  wire :mil2_fsm_ifc_milchld, width: 3
  wire :mil2_fsm_ifc_milstate, width: 4
  wire :mil2_ifc_fsm_can_thisthr
  wire :mil2_ifc_fsm_fill_thisthr_i2
  wire :mil2_ifc_fsm_wr_complete_f
  wire :mil2_ifc_fsm_imiss_thisthr_s
  wire :mil2_ifc_fsm_hiton_thismil_s
  wire :mil2_ifc_fsm_pcxaccept_thisthr
  wire :mil2_ifc_fsm_miladdr4
  wire :mil2_ifc_fsm_err_thisthr
  wire :mil3_fsm_ifc_errreq
  wire :mil3_fsm_ifc_wrt_tir
  wire :mil3_fsm_ifc_comp_valid
  wire :mil3_fsm_ifc_mil_valid
  wire :mil3_fsm_ifc_mil_cancel
  wire :mil3_fsm_ifc_thr_ready
  wire :mil3_fsm_ifc_pred_rdy
  wire :mil3_fsm_ifc_pcxreq
  wire :mil3_fsm_ifc_addrbit4_i2
  wire :mil3_fsm_ifc_milchld, width: 3
  wire :mil3_fsm_ifc_milstate, width: 4
  wire :mil3_ifc_fsm_can_thisthr
  wire :mil3_ifc_fsm_fill_thisthr_i2
  wire :mil3_ifc_fsm_wr_complete_f
  wire :mil3_ifc_fsm_imiss_thisthr_s
  wire :mil3_ifc_fsm_hiton_thismil_s
  wire :mil3_ifc_fsm_pcxaccept_thisthr
  wire :mil3_ifc_fsm_miladdr4
  wire :mil3_ifc_fsm_err_thisthr
  wire :cpxreq_reg_si, width: 4
  wire :cpxthr_reg_si, width: 2
  wire :imsf_ff_si
  wire :nc_reg_si, width: 4
  wire :nce_ff_si
  wire :unc_ff_si
  wire :i2out_mux_sel0
  wire :i2out_mux_sel1
  wire :i2out_mux_sel2
  wire :i2out_mux_sel3
  wire :ab4_ff_si
  wire :milchldd_reg_si, width: 3
  wire :milchldf_ff_si
  wire :wrthr_reg_si, width: 2
  wire :UZsize_ftid_bf0_z
  wire :UZsize_ftid_bf0_a
  wire :UZsize_ftid_bf1_z
  wire :UZsize_ftid_bf1_a
  wire :wrreq_ff_si
  wire :qadv_ff_si
  wire :cerep_ff_si
  wire :uerep_ff_si
  wire :l2ce_ff_si
  wire :l2ue_ff_si
  wire :ioue_ff_si
  wire :l2ms_ff_si
  wire :icmsd_ff_si
  wire :iosp_ff_si
  wire :thrdreg_si, width: 4
  wire :threreg_si, width: 4
  wire :erre_ff_si
  wire :bfd_ff_si
  wire :tlbe_ff_si
  wire :retre_ff_si
  wire :retrm_reg_si, width: 4
  wire :cans_ff_si
  wire :pcxthr_ff_si, width: 4
  wire :tide_reg_si, width: 2
  wire :dest_mux_sel0
  wire :dest_mux_sel1
  wire :dest_mux_sel2
  wire :dest_mux_sel3
  wire :destd_reg_si
  wire :pcxreqvd_ff_si
  wire :errinv_ff_si
  wire :pcxreqve_ff_si
  wire :icv_daff_si
  wire :wayvld_ff_si
  wire :ldinv_i2_ff_si
  wire :freq_ff_si
  wire :cpx3_ff_si
  wire :inqv_ff_si
  wire :asiv0_ff_si
  wire :asi_reg_si, width: 8
  wire :asi_tid_reg_q, width: 2
  wire :asi_tid_reg_si, width: 2
  wire :illvai1_ff_si
  wire :illvabf_ff_si
  wire :illvaf_ff_si
  wire :illvas_ff_si
  wire :illvaw2_ff_si
  wire :tagasi_ff_si
  wire :datasi_ff_si
  wire :asieeni2_ff_si
  wire :asieini2_ff_si
  wire :asiesti2_ff_si
  wire :asieadi2_ff_si
  wire :imaski2_ff_si
  wire :asireq1_ff_si
  wire :asivld_ff_si
  wire :stal_ff_si
  wire :asil1_ff_si
  wire :asil2_ff_si
  wire :bist_run_ff_si
  wire :asi_srcf_ff_si
  wire :asi_inst_ff_si
  wire :asirdq_ff_si
  wire :milss_mux_dout, width: 4
  wire :milss_mux_sel0
  wire :milss_mux_sel1
  wire :milss_mux_sel2
  wire :milss_mux_sel3
  wire :dfthr_f_0_0
  wire :dfthr_f_1_1
  wire :dfthr_f_2_2
  wire :dfthr_f_3_3
  wire :dfthr_i2_0_0
  wire :dfthr_i2_1_1
  wire :dfthr_i2_2_2
  wire :dfthr_i2_3_3
  wire :finst0_0_0
  wire :finst0_1_1
  wire :finst0_2_2
  wire :finst0_3_3
  wire :finst1_0_0
  wire :finst1_1_1
  wire :finst1_2_2
  wire :finst1_3_3
  wire :finst2_0_0
  wire :finst2_1_1
  wire :finst2_2_2
  wire :finst2_3_3
  wire :finst3_0_0
  wire :finst3_1_1
  wire :finst3_2_2
  wire :finst3_3_3
  wire :milfthr_i2_0_0
  wire :milfthr_i2_1_1
  wire :milfthr_i2_2_2
  wire :milfthr_i2_3_3
  wire :thr_s1_0_0
  wire :thr_s1_1_1
  wire :thr_s1_2_2
  wire :thr_s1_3_3
  wire :qualhit_pe_s_0_0
  wire :qualhit_pe_s_1_1
  wire :qualhit_pe_s_2_2
  wire :qualhit_pe_s_3_3
  wire :thrid_d_0_0
  wire :thrid_d_1_1
  wire :ifc_ifd_milreq_sel_d_l_0_0
  wire :ifc_ifd_milreq_sel_d_l_1_1
  wire :ifc_ifd_milreq_sel_d_l_2_2
  wire :ifc_ifd_milreq_sel_d_l_3_3
  wire :word_sel_i2_0_0
  wire :word_sel_i2_1_1
  wire :word_sel_i2_2_2
  wire :word_sel_i2_3_3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :ifq_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :mil0, SparcIfuMilfsm
  port [:mil0, :fsm_ifc_errreq] => :mil0_fsm_ifc_errreq
  port [:mil0, :fsm_ifc_wrt_tir] => :mil0_fsm_ifc_wrt_tir
  port [:mil0, :fsm_ifc_comp_valid] => :mil0_fsm_ifc_comp_valid
  port [:mil0, :fsm_ifc_mil_valid] => :mil0_fsm_ifc_mil_valid
  port [:mil0, :fsm_ifc_mil_cancel] => :mil0_fsm_ifc_mil_cancel
  port [:mil0, :fsm_ifc_thr_ready] => :mil0_fsm_ifc_thr_ready
  port [:mil0, :fsm_ifc_pred_rdy] => :mil0_fsm_ifc_pred_rdy
  port [:mil0, :fsm_ifc_pcxreq] => :mil0_fsm_ifc_pcxreq
  port [:mil0, :fsm_ifc_addrbit4_i2] => :mil0_fsm_ifc_addrbit4_i2
  port [:mil0, :fsm_ifc_milchld] => :mil0_fsm_ifc_milchld
  port [:mil0, :fsm_ifc_milstate] => :mil0_fsm_ifc_milstate
  port :mil0_ifc_fsm_can_thisthr => [:mil0, :ifc_fsm_can_thisthr]
  port :mil0_ifc_fsm_fill_thisthr_i2 => [:mil0, :ifc_fsm_fill_thisthr_i2]
  port :mil0_ifc_fsm_wr_complete_f => [:mil0, :ifc_fsm_wr_complete_f]
  port :ifc_inv_ifqadv_i2 => [:mil0, :ifqadv_i2]
  port :ifd_ifc_4bpkt_i2 => [:mil0, :ifd_ifc_4bpkt_i2]
  port :fcl_ifq_thr_s1 => [:mil0, :fcl_ifq_thr_s1]
  port :mil0_ifc_fsm_imiss_thisthr_s => [:mil0, :ifc_fsm_imiss_thisthr_s]
  port :any_milhit_qual_s => [:mil0, :ifc_fsm_milhit_s]
  port :mil0_ifc_fsm_hiton_thismil_s => [:mil0, :ifc_fsm_hiton_thismil_s]
  port :mil0_ifc_fsm_pcxaccept_thisthr => [:mil0, :ifc_fsm_pcxaccept_thisthr]
  port :mil0_ifc_fsm_miladdr4 => [:mil0, :ifc_fsm_miladdr4]
  port :clk => [:mil0, :clk]
  port :se => [:mil0, :se]
  port :si => [:mil0, :si]
  port :ifq_reset => [:mil0, :reset]
  port :mil0_ifc_fsm_err_thisthr => [:mil0, :ifc_fsm_err_thisthr]

  instance :mil1, SparcIfuMilfsm
  port [:mil1, :fsm_ifc_errreq] => :mil1_fsm_ifc_errreq
  port [:mil1, :fsm_ifc_wrt_tir] => :mil1_fsm_ifc_wrt_tir
  port [:mil1, :fsm_ifc_comp_valid] => :mil1_fsm_ifc_comp_valid
  port [:mil1, :fsm_ifc_mil_valid] => :mil1_fsm_ifc_mil_valid
  port [:mil1, :fsm_ifc_mil_cancel] => :mil1_fsm_ifc_mil_cancel
  port [:mil1, :fsm_ifc_thr_ready] => :mil1_fsm_ifc_thr_ready
  port [:mil1, :fsm_ifc_pred_rdy] => :mil1_fsm_ifc_pred_rdy
  port [:mil1, :fsm_ifc_pcxreq] => :mil1_fsm_ifc_pcxreq
  port [:mil1, :fsm_ifc_addrbit4_i2] => :mil1_fsm_ifc_addrbit4_i2
  port [:mil1, :fsm_ifc_milchld] => :mil1_fsm_ifc_milchld
  port [:mil1, :fsm_ifc_milstate] => :mil1_fsm_ifc_milstate
  port :mil1_ifc_fsm_can_thisthr => [:mil1, :ifc_fsm_can_thisthr]
  port :mil1_ifc_fsm_fill_thisthr_i2 => [:mil1, :ifc_fsm_fill_thisthr_i2]
  port :mil1_ifc_fsm_wr_complete_f => [:mil1, :ifc_fsm_wr_complete_f]
  port :ifc_inv_ifqadv_i2 => [:mil1, :ifqadv_i2]
  port :ifd_ifc_4bpkt_i2 => [:mil1, :ifd_ifc_4bpkt_i2]
  port :fcl_ifq_thr_s1 => [:mil1, :fcl_ifq_thr_s1]
  port :mil1_ifc_fsm_imiss_thisthr_s => [:mil1, :ifc_fsm_imiss_thisthr_s]
  port :any_milhit_qual_s => [:mil1, :ifc_fsm_milhit_s]
  port :mil1_ifc_fsm_hiton_thismil_s => [:mil1, :ifc_fsm_hiton_thismil_s]
  port :mil1_ifc_fsm_pcxaccept_thisthr => [:mil1, :ifc_fsm_pcxaccept_thisthr]
  port :mil1_ifc_fsm_miladdr4 => [:mil1, :ifc_fsm_miladdr4]
  port :clk => [:mil1, :clk]
  port :se => [:mil1, :se]
  port :si => [:mil1, :si]
  port :ifq_reset => [:mil1, :reset]
  port :mil1_ifc_fsm_err_thisthr => [:mil1, :ifc_fsm_err_thisthr]

  instance :mil2, SparcIfuMilfsm
  port [:mil2, :fsm_ifc_errreq] => :mil2_fsm_ifc_errreq
  port [:mil2, :fsm_ifc_wrt_tir] => :mil2_fsm_ifc_wrt_tir
  port [:mil2, :fsm_ifc_comp_valid] => :mil2_fsm_ifc_comp_valid
  port [:mil2, :fsm_ifc_mil_valid] => :mil2_fsm_ifc_mil_valid
  port [:mil2, :fsm_ifc_mil_cancel] => :mil2_fsm_ifc_mil_cancel
  port [:mil2, :fsm_ifc_thr_ready] => :mil2_fsm_ifc_thr_ready
  port [:mil2, :fsm_ifc_pred_rdy] => :mil2_fsm_ifc_pred_rdy
  port [:mil2, :fsm_ifc_pcxreq] => :mil2_fsm_ifc_pcxreq
  port [:mil2, :fsm_ifc_addrbit4_i2] => :mil2_fsm_ifc_addrbit4_i2
  port [:mil2, :fsm_ifc_milchld] => :mil2_fsm_ifc_milchld
  port [:mil2, :fsm_ifc_milstate] => :mil2_fsm_ifc_milstate
  port :mil2_ifc_fsm_can_thisthr => [:mil2, :ifc_fsm_can_thisthr]
  port :mil2_ifc_fsm_fill_thisthr_i2 => [:mil2, :ifc_fsm_fill_thisthr_i2]
  port :mil2_ifc_fsm_wr_complete_f => [:mil2, :ifc_fsm_wr_complete_f]
  port :ifc_inv_ifqadv_i2 => [:mil2, :ifqadv_i2]
  port :ifd_ifc_4bpkt_i2 => [:mil2, :ifd_ifc_4bpkt_i2]
  port :fcl_ifq_thr_s1 => [:mil2, :fcl_ifq_thr_s1]
  port :mil2_ifc_fsm_imiss_thisthr_s => [:mil2, :ifc_fsm_imiss_thisthr_s]
  port :any_milhit_qual_s => [:mil2, :ifc_fsm_milhit_s]
  port :mil2_ifc_fsm_hiton_thismil_s => [:mil2, :ifc_fsm_hiton_thismil_s]
  port :mil2_ifc_fsm_pcxaccept_thisthr => [:mil2, :ifc_fsm_pcxaccept_thisthr]
  port :mil2_ifc_fsm_miladdr4 => [:mil2, :ifc_fsm_miladdr4]
  port :clk => [:mil2, :clk]
  port :se => [:mil2, :se]
  port :si => [:mil2, :si]
  port :ifq_reset => [:mil2, :reset]
  port :mil2_ifc_fsm_err_thisthr => [:mil2, :ifc_fsm_err_thisthr]

  instance :mil3, SparcIfuMilfsm
  port [:mil3, :fsm_ifc_errreq] => :mil3_fsm_ifc_errreq
  port [:mil3, :fsm_ifc_wrt_tir] => :mil3_fsm_ifc_wrt_tir
  port [:mil3, :fsm_ifc_comp_valid] => :mil3_fsm_ifc_comp_valid
  port [:mil3, :fsm_ifc_mil_valid] => :mil3_fsm_ifc_mil_valid
  port [:mil3, :fsm_ifc_mil_cancel] => :mil3_fsm_ifc_mil_cancel
  port [:mil3, :fsm_ifc_thr_ready] => :mil3_fsm_ifc_thr_ready
  port [:mil3, :fsm_ifc_pred_rdy] => :mil3_fsm_ifc_pred_rdy
  port [:mil3, :fsm_ifc_pcxreq] => :mil3_fsm_ifc_pcxreq
  port [:mil3, :fsm_ifc_addrbit4_i2] => :mil3_fsm_ifc_addrbit4_i2
  port [:mil3, :fsm_ifc_milchld] => :mil3_fsm_ifc_milchld
  port [:mil3, :fsm_ifc_milstate] => :mil3_fsm_ifc_milstate
  port :mil3_ifc_fsm_can_thisthr => [:mil3, :ifc_fsm_can_thisthr]
  port :mil3_ifc_fsm_fill_thisthr_i2 => [:mil3, :ifc_fsm_fill_thisthr_i2]
  port :mil3_ifc_fsm_wr_complete_f => [:mil3, :ifc_fsm_wr_complete_f]
  port :ifc_inv_ifqadv_i2 => [:mil3, :ifqadv_i2]
  port :ifd_ifc_4bpkt_i2 => [:mil3, :ifd_ifc_4bpkt_i2]
  port :fcl_ifq_thr_s1 => [:mil3, :fcl_ifq_thr_s1]
  port :mil3_ifc_fsm_imiss_thisthr_s => [:mil3, :ifc_fsm_imiss_thisthr_s]
  port :any_milhit_qual_s => [:mil3, :ifc_fsm_milhit_s]
  port :mil3_ifc_fsm_hiton_thismil_s => [:mil3, :ifc_fsm_hiton_thismil_s]
  port :mil3_ifc_fsm_pcxaccept_thisthr => [:mil3, :ifc_fsm_pcxaccept_thisthr]
  port :mil3_ifc_fsm_miladdr4 => [:mil3, :ifc_fsm_miladdr4]
  port :clk => [:mil3, :clk]
  port :se => [:mil3, :se]
  port :si => [:mil3, :si]
  port :ifq_reset => [:mil3, :reset]
  port :mil3_ifc_fsm_err_thisthr => [:mil3, :ifc_fsm_err_thisthr]

  instance :cpxreq_reg, DffeS, SIZE: 4
  port :ifd_ifc_cpxreq_nxt => [:cpxreq_reg, :din]
  port :ifqadv_i1 => [:cpxreq_reg, :en]
  port :clk => [:cpxreq_reg, :clk]
  port [:cpxreq_reg, :q] => :cpxreq_i2
  port :se => [:cpxreq_reg, :se]
  port :cpxreq_reg_si => [:cpxreq_reg, :si]

  instance :cpxthr_reg, DffeS166, SIZE: 2
  port :ifd_ifc_cpxthr_nxt => [:cpxthr_reg, :din]
  port :ifqadv_i1 => [:cpxthr_reg, :en]
  port :clk => [:cpxthr_reg, :clk]
  port [:cpxthr_reg, :q] => :cpxthr_i2
  port :se => [:cpxthr_reg, :se]
  port :cpxthr_reg_si => [:cpxthr_reg, :si]

  instance :imsf_ff, DffS0, SIZE: 1
  port :imissrtn_next_i2 => [:imsf_ff, :din]
  port :clk => [:imsf_ff, :clk]
  port [:imsf_ff, :q] => :imissrtn_f
  port :se => [:imsf_ff, :se]
  port :imsf_ff_si => [:imsf_ff, :si]

  instance :nc_reg, DffS73, SIZE: 4
  port :mil_nc_vec_nxt => [:nc_reg, :din]
  port :clk => [:nc_reg, :clk]
  port [:nc_reg, :q] => :mil_nc_vec
  port :se => [:nc_reg, :se]
  port :nc_reg_si => [:nc_reg, :si]

  instance :nce_ff, DffS0, SIZE: 1
  port :mil_nc_d => [:nce_ff, :din]
  port :clk => [:nce_ff, :clk]
  port [:nce_ff, :q] => :mil_nc_e
  port :se => [:nce_ff, :se]
  port :nce_ff_si => [:nce_ff, :si]

  instance :unc_ff, DffS0, SIZE: 1
  port :uncached_i2 => [:unc_ff, :din]
  port :clk => [:unc_ff, :clk]
  port [:unc_ff, :q] => :uncached_f
  port :se => [:unc_ff, :se]
  port :unc_ff_si => [:unc_ff, :si]

  instance :i2out_mux, Mux4ds115, SIZE: 3
  port [:i2out_mux, :dout] => :i2out
  port :milchld0 => [:i2out_mux, :in0]
  port :milchld1 => [:i2out_mux, :in1]
  port :milchld2 => [:i2out_mux, :in2]
  port :milchld3 => [:i2out_mux, :in3]
  port :i2out_mux_sel0 => [:i2out_mux, :sel0]
  port :i2out_mux_sel1 => [:i2out_mux, :sel1]
  port :i2out_mux_sel2 => [:i2out_mux, :sel2]
  port :i2out_mux_sel3 => [:i2out_mux, :sel3]

  instance :ab4_ff, DffS0, SIZE: 1
  port :addrbit4_nxt_i2 => [:ab4_ff, :din]
  port :clk => [:ab4_ff, :clk]
  port [:ab4_ff, :q] => :filladdr4_f
  port :se => [:ab4_ff, :se]
  port :ab4_ff_si => [:ab4_ff, :si]

  instance :milchldd_reg, DffrS268, SIZE: 3
  port :next_milchld => [:milchldd_reg, :din]
  port :clk => [:milchldd_reg, :clk]
  port :ifq_reset => [:milchldd_reg, :rst]
  port [:milchldd_reg, :q] => :milchld_d1
  port :se => [:milchldd_reg, :se]
  port :milchldd_reg_si => [:milchldd_reg, :si]

  instance :milchldf_ff, DffrS246, SIZE: 1
  port :next_milchld_i2 => [:milchldf_ff, :din]
  port :clk => [:milchldf_ff, :clk]
  port :ifq_reset => [:milchldf_ff, :rst]
  port [:milchldf_ff, :q] => :milchld_vld_f
  port :se => [:milchldf_ff, :se]
  port :milchldf_ff_si => [:milchldf_ff, :si]

  instance :thren_mux, DpMux2es269, SIZE: 2
  port [:thren_mux, :dout] => :next_filltid_i2
  port :filltid_f => [:thren_mux, :in0]
  port :filltid_i2 => [:thren_mux, :in1]
  port :ifc_inv_ifqadv_i2 => [:thren_mux, :sel]

  instance :wrthr_reg, DffS76, SIZE: 2
  port :next_filltid_i2 => [:wrthr_reg, :din]
  port :clk => [:wrthr_reg, :clk]
  port [:wrthr_reg, :q] => :filltid_f
  port :se => [:wrthr_reg, :se]
  port :wrthr_reg_si => [:wrthr_reg, :si]

  instance :dthren_mux, DpMux2es270, SIZE: 4
  port [:dthren_mux, :dout] => :dfthr_next_i2
  port :dfthr_f => [:dthren_mux, :in0]
  port :dfthr_i2 => [:dthren_mux, :in1]
  port :ifc_inv_ifqadv_i2 => [:dthren_mux, :sel]

  instance :UZsize_ftid_bf0, BwU1Inv10x
  port [:UZsize_ftid_bf0, :z] => :UZsize_ftid_bf0_z
  port :UZsize_ftid_bf0_a => [:UZsize_ftid_bf0, :a]

  instance :UZsize_ftid_bf1, BwU1Inv20x
  port [:UZsize_ftid_bf1, :z] => :UZsize_ftid_bf1_z
  port :UZsize_ftid_bf1_a => [:UZsize_ftid_bf1, :a]

  instance :wrreq_ff, DffrS246, SIZE: 1
  port :ifq_fcl_wrreq_bf => [:wrreq_ff, :din]
  port :clk => [:wrreq_ff, :clk]
  port :ifq_reset => [:wrreq_ff, :rst]
  port [:wrreq_ff, :q] => :wrreq_f
  port :se => [:wrreq_ff, :se]
  port :wrreq_ff_si => [:wrreq_ff, :si]

  instance :starv_ctr, SparcIfuCtr5
  port [:starv_ctr, :limit] => :starv_alert
  port [:starv_ctr, :so] => :so
  port :clk => [:starv_ctr, :clk]
  port :se => [:starv_ctr, :se]
  port :si => [:starv_ctr, :si]
  port :rst_starv_ctr_l => [:starv_ctr, :rst_ctr_l]

  instance :UZsize_acc_n2, BwU1Nand22x
  port [:UZsize_acc_n2, :z] => :ifqadvi2_nxt
  port :ifq_fcl_wrreq_bf => [:UZsize_acc_n2, :a]
  port :access_grant_l => [:UZsize_acc_n2, :b]

  instance :qadv_ff, DffS0, SIZE: 1
  port :ifqadvi2_nxt => [:qadv_ff, :din]
  port :clk => [:qadv_ff, :clk]
  port [:qadv_ff, :q] => :ifqadv_i2_ff
  port :se => [:qadv_ff, :se]
  port :qadv_ff_si => [:qadv_ff, :si]

  instance :cerep_ff, DffS0, SIZE: 1
  port :ce_rep_i2 => [:cerep_ff, :din]
  port :clk => [:cerep_ff, :clk]
  port [:cerep_ff, :q] => :ifq_erb_ce_rep
  port :se => [:cerep_ff, :se]
  port :cerep_ff_si => [:cerep_ff, :si]

  instance :uerep_ff, DffS0, SIZE: 1
  port :ue_rep_i2 => [:uerep_ff, :din]
  port :clk => [:uerep_ff, :clk]
  port [:uerep_ff, :q] => :ifq_erb_ue_rep
  port :se => [:uerep_ff, :se]
  port :uerep_ff_si => [:uerep_ff, :si]

  instance :l2ce_ff, DffS0, SIZE: 1
  port :l2_ce_i2 => [:l2ce_ff, :din]
  port :clk => [:l2ce_ff, :clk]
  port [:l2ce_ff, :q] => :ifq_erb_ifet_ce
  port :se => [:l2ce_ff, :se]
  port :l2ce_ff_si => [:l2ce_ff, :si]

  instance :l2ue_ff, DffS0, SIZE: 1
  port :l2_ue_i2 => [:l2ue_ff, :din]
  port :clk => [:l2ue_ff, :clk]
  port [:l2ue_ff, :q] => :ifq_erb_l2_ue
  port :se => [:l2ue_ff, :se]
  port :l2ue_ff_si => [:l2ue_ff, :si]

  instance :ioue_ff, DffS0, SIZE: 1
  port :io_ue_i2 => [:ioue_ff, :din]
  port :clk => [:ioue_ff, :clk]
  port [:ioue_ff, :q] => :ifq_erb_io_ue
  port :se => [:ioue_ff, :se]
  port :ioue_ff_si => [:ioue_ff, :si]

  instance :l2ms_ff, DffS0, SIZE: 1
  port :l2_miss_i2 => [:l2ms_ff, :din]
  port :clk => [:l2ms_ff, :clk]
  port [:l2ms_ff, :q] => :l2_miss_f
  port :se => [:l2ms_ff, :se]
  port :l2ms_ff_si => [:l2ms_ff, :si]

  instance :icmsd_ff, DffS0, SIZE: 1
  port :fcl_ifq_icmiss_s1 => [:icmsd_ff, :din]
  port :clk => [:icmsd_ff, :clk]
  port [:icmsd_ff, :q] => :icmiss_d1
  port :se => [:icmsd_ff, :se]
  port :icmsd_ff_si => [:icmsd_ff, :si]

  instance :iosp_ff, DffS0, SIZE: 1
  port :n763 => [:iosp_ff, :din]
  port :clk => [:iosp_ff, :clk]
  port [:iosp_ff, :q] => :iosp_d1_l
  port :se => [:iosp_ff, :se]
  port :iosp_ff_si => [:iosp_ff, :si]

  instance :thrdreg, DffS73, SIZE: 4
  port :thr_s1 => [:thrdreg, :din]
  port :clk => [:thrdreg, :clk]
  port [:thrdreg, :q] => :thr_d1
  port :se => [:thrdreg, :se]
  port :thrdreg_si => [:thrdreg, :si]

  instance :threreg, DffS73, SIZE: 4
  port :thr_d1 => [:threreg, :din]
  port :clk => [:threreg, :clk]
  port [:threreg, :q] => :thr_e1
  port :se => [:threreg, :se]
  port :threreg_si => [:threreg, :si]

  instance :erre_ff, DffS0, SIZE: 1
  port :ifeterr_qual_d1 => [:erre_ff, :din]
  port :clk => [:erre_ff, :clk]
  port [:erre_ff, :q] => :ifeterr_e1
  port :se => [:erre_ff, :se]
  port :erre_ff_si => [:erre_ff, :si]

  instance :lfsr, SparcIfuLfsr5
  port [:lfsr, :out] => :rand_repway_s
  port :fcl_ifq_icmiss_s1 => [:lfsr, :advance]
  port :clk => [:lfsr, :clk]
  port :se => [:lfsr, :se]
  port :si => [:lfsr, :si]
  port :so => [:lfsr, :so]
  port :rst_way_lfsr => [:lfsr, :reset]

  instance :bfd_ff, DffS0, SIZE: 1
  port :block_fetch_s1 => [:bfd_ff, :din]
  port :clk => [:bfd_ff, :clk]
  port [:bfd_ff, :q] => :block_fetch_d1
  port :se => [:bfd_ff, :se]
  port :bfd_ff_si => [:bfd_ff, :si]

  instance :tlbe_ff, DffS0, SIZE: 1
  port :erb_ifq_itlberr_s1 => [:tlbe_ff, :din]
  port :clk => [:tlbe_ff, :clk]
  port [:tlbe_ff, :q] => :itlberr_d1
  port :se => [:tlbe_ff, :se]
  port :tlbe_ff_si => [:tlbe_ff, :si]

  instance :retre_ff, DffS0, SIZE: 1
  port :retry_rdy_final_d1 => [:retre_ff, :din]
  port :clk => [:retre_ff, :clk]
  port [:retre_ff, :q] => :retry_rdy_e1
  port :se => [:retre_ff, :se]
  port :retre_ff_si => [:retre_ff, :si]

  instance :retrm_reg, DffS73, SIZE: 4
  port :all_retry_rdy_e1 => [:retrm_reg, :din]
  port :clk => [:retrm_reg, :clk]
  port [:retrm_reg, :q] => :all_retry_rdy_m1
  port :se => [:retrm_reg, :se]
  port :retrm_reg_si => [:retrm_reg, :si]

  instance :cans_ff, DffS0, SIZE: 1
  port :canthr_s1 => [:cans_ff, :din]
  port :clk => [:cans_ff, :clk]
  port [:cans_ff, :q] => :canthr_s1_del1
  port :se => [:cans_ff, :se]
  port :cans_ff_si => [:cans_ff, :si]

  instance :pcxrndrob, SparcIfuRndrob
  port [:pcxrndrob, :grant_vec] => :rr_gnt
  port :clk => [:pcxrndrob, :clk]
  port :rnd_reset => [:pcxrndrob, :reset]
  port :se => [:pcxrndrob, :se]
  port :si => [:pcxrndrob, :si]
  port :pcxreq_qual_s => [:pcxrndrob, :req_vec]
  port :req_accept_d => [:pcxrndrob, :advance]
  port :rst_tri_en => [:pcxrndrob, :rst_tri_enable]

  instance :pcxthr_ff, DffS73, SIZE: 4
  port :dpcxthr_s => [:pcxthr_ff, :din]
  port :clk => [:pcxthr_ff, :clk]
  port [:pcxthr_ff, :q] => :dpcxthr_d
  port :se => [:pcxthr_ff, :se]
  port :pcxthr_ff_si => [:pcxthr_ff, :si]

  instance :tide_reg, DffS76, SIZE: 2
  port :thrid_d => [:tide_reg, :din]
  port :clk => [:tide_reg, :clk]
  port [:tide_reg, :q] => :thrid_e
  port :se => [:tide_reg, :se]
  port :tide_reg_si => [:tide_reg, :si]

  instance :dest_mux, Mux4ds115, SIZE: 3
  port [:dest_mux, :dout] => :old_destid_s
  port :ifd_ifc_destid0 => [:dest_mux, :in0]
  port :ifd_ifc_destid1 => [:dest_mux, :in1]
  port :ifd_ifc_destid2 => [:dest_mux, :in2]
  port :ifd_ifc_destid3 => [:dest_mux, :in3]
  port :dest_mux_sel0 => [:dest_mux, :sel0]
  port :dest_mux_sel1 => [:dest_mux, :sel1]
  port :dest_mux_sel2 => [:dest_mux, :sel2]
  port :dest_mux_sel3 => [:dest_mux, :sel3]

  instance :destd_reg, DffS0, SIZE: 1
  port :destid_iob_s => [:destd_reg, :din]
  port :clk => [:destd_reg, :clk]
  port [:destd_reg, :q] => :destid_iob_d
  port :se => [:destd_reg, :se]
  port :destd_reg_si => [:destd_reg, :si]

  instance :pcxreqvd_ff, DffrS246, SIZE: 1
  port :nextreq_valid_s => [:pcxreqvd_ff, :din]
  port :clk => [:pcxreqvd_ff, :clk]
  port :ifq_reset => [:pcxreqvd_ff, :rst]
  port [:pcxreqvd_ff, :q] => :req_valid_d
  port :se => [:pcxreqvd_ff, :se]
  port :pcxreqvd_ff_si => [:pcxreqvd_ff, :si]

  instance :errinv_ff, DffS0, SIZE: 1
  port :errinv_d1 => [:errinv_ff, :din]
  port :clk => [:errinv_ff, :clk]
  port [:errinv_ff, :q] => :ifc_ifd_errinv_e
  port :se => [:errinv_ff, :se]
  port :errinv_ff_si => [:errinv_ff, :si]

  instance :pcxreqve_ff, DffS0, SIZE: 1
  port :pcxreq_vbit_d => [:pcxreqve_ff, :din]
  port :clk => [:pcxreqve_ff, :clk]
  port [:pcxreqve_ff, :q] => :ifc_ifd_reqvalid_e
  port :se => [:pcxreqve_ff, :se]
  port :pcxreqve_ff_si => [:pcxreqve_ff, :si]

  instance :icv_daff, DffS0, SIZE: 1
  port :icv_wrdata_i2 => [:icv_daff, :din]
  port :clk => [:icv_daff, :clk]
  port [:icv_daff, :q] => :icv_wrdata_f
  port :se => [:icv_daff, :se]
  port :icv_daff_si => [:icv_daff, :si]

  instance :wayvld_mux, DpMux2es271, SIZE: 1
  port [:wayvld_mux, :dout] => :inq_wayvld_i1_nxt
  port :lsu_ifu_cpxpkt_wayvld_i1 => [:wayvld_mux, :in0]
  port :inq_wayvld_i1 => [:wayvld_mux, :in1]
  port :inq_vld => [:wayvld_mux, :sel]

  instance :wayvld_ff, DffS0, SIZE: 1
  port :inq_wayvld_i1_nxt => [:wayvld_ff, :din]
  port :clk => [:wayvld_ff, :clk]
  port [:wayvld_ff, :q] => :inq_wayvld_i1
  port :se => [:wayvld_ff, :se]
  port :wayvld_ff_si => [:wayvld_ff, :si]

  instance :ldinv_i2_mux, DpMux2es271, SIZE: 1
  port [:ldinv_i2_mux, :dout] => :ldinv_i2_nxt
  port :ldinv_i1 => [:ldinv_i2_mux, :in0]
  port :ldinv_i2 => [:ldinv_i2_mux, :in1]
  port :ifc_ifd_ifqbyp_en_l => [:ldinv_i2_mux, :sel]

  instance :ldinv_i2_ff, DffS0, SIZE: 1
  port :ldinv_i2_nxt => [:ldinv_i2_ff, :din]
  port :clk => [:ldinv_i2_ff, :clk]
  port [:ldinv_i2_ff, :q] => :ldinv_i2
  port :se => [:ldinv_i2_ff, :se]
  port :ldinv_i2_ff_si => [:ldinv_i2_ff, :si]

  instance :freq_ff, DffS0, SIZE: 1
  port :fwd_stall => [:freq_ff, :din]
  port :clk => [:freq_ff, :clk]
  port [:freq_ff, :q] => :fwdreq_i3
  port :se => [:freq_ff, :se]
  port :freq_ff_si => [:freq_ff, :si]

  instance :cpx3_ff, DffS0, SIZE: 1
  port :ifd_ifc_cpxnc_i2 => [:cpx3_ff, :din]
  port :clk => [:cpx3_ff, :clk]
  port [:cpx3_ff, :q] => :cpxnc_i3
  port :se => [:cpx3_ff, :se]
  port :cpx3_ff_si => [:cpx3_ff, :si]

  instance :inqv_ff, DffrS246, SIZE: 1
  port :inq_vld_nxt => [:inqv_ff, :din]
  port :clk => [:inqv_ff, :clk]
  port :ifq_reset => [:inqv_ff, :rst]
  port [:inqv_ff, :q] => :inq_vld
  port :se => [:inqv_ff, :se]
  port :inqv_ff_si => [:inqv_ff, :si]

  instance :asiv0_ff, DffS0, SIZE: 1
  port :asi_vld_next => [:asiv0_ff, :din]
  port :clk => [:asiv0_ff, :clk]
  port [:asiv0_ff, :q] => :asi_vld_i0
  port :se => [:asiv0_ff, :se]
  port :asiv0_ff_si => [:asiv0_ff, :si]

  instance :asi_reg, DffS99, SIZE: 8
  port :lsu_ifu_asi_state => [:asi_reg, :din]
  port :clk => [:asi_reg, :clk]
  port [:asi_reg, :q] => :asi_state_i1
  port :se => [:asi_reg, :se]
  port :asi_reg_si => [:asi_reg, :si]

  instance :asi_tid_reg, DffS76, SIZE: 2
  port :lsu_ifu_asi_thrid => [:asi_tid_reg, :din]
  port :clk => [:asi_tid_reg, :clk]
  port [:asi_tid_reg, :q] => :asi_tid_reg_q
  port :se => [:asi_tid_reg, :se]
  port :asi_tid_reg_si => [:asi_tid_reg, :si]

  instance :illvai1_ff, DffS0, SIZE: 1
  port :illva_i0 => [:illvai1_ff, :din]
  port :clk => [:illvai1_ff, :clk]
  port [:illvai1_ff, :q] => :illva_i1
  port :se => [:illvai1_ff, :se]
  port :illvai1_ff_si => [:illvai1_ff, :si]

  instance :illvabf_ff, DffS0, SIZE: 1
  port :illva_i1 => [:illvabf_ff, :din]
  port :clk => [:illvabf_ff, :clk]
  port [:illvabf_ff, :q] => :illva_i2
  port :se => [:illvabf_ff, :se]
  port :illvabf_ff_si => [:illvabf_ff, :si]

  instance :illvaf_ff, DffS0, SIZE: 1
  port :illva_i2 => [:illvaf_ff, :din]
  port :clk => [:illvaf_ff, :clk]
  port [:illvaf_ff, :q] => :illva_f
  port :se => [:illvaf_ff, :se]
  port :illvaf_ff_si => [:illvaf_ff, :si]

  instance :illvas_ff, DffS0, SIZE: 1
  port :illva_f => [:illvas_ff, :din]
  port :clk => [:illvas_ff, :clk]
  port [:illvas_ff, :q] => :illva_s
  port :se => [:illvas_ff, :se]
  port :illvas_ff_si => [:illvas_ff, :si]

  instance :illvaw2_ff, DffS0, SIZE: 1
  port :illva_s => [:illvaw2_ff, :din]
  port :clk => [:illvaw2_ff, :clk]
  port [:illvaw2_ff, :q] => :illva_w2
  port :se => [:illvaw2_ff, :se]
  port :illvaw2_ff_si => [:illvaw2_ff, :si]

  instance :tagasi_ff, DffS0, SIZE: 1
  port :asi_ic_tag_i1 => [:tagasi_ff, :din]
  port :clk => [:tagasi_ff, :clk]
  port [:tagasi_ff, :q] => :asi_ic_tag_i2
  port :se => [:tagasi_ff, :se]
  port :tagasi_ff_si => [:tagasi_ff, :si]

  instance :datasi_ff, DffS0, SIZE: 1
  port :asi_ic_data_i1 => [:datasi_ff, :din]
  port :clk => [:datasi_ff, :clk]
  port [:datasi_ff, :q] => :asi_ic_data_i2
  port :se => [:datasi_ff, :se]
  port :datasi_ff_si => [:datasi_ff, :si]

  instance :asieeni2_ff, DffS0, SIZE: 1
  port :asi_erren_i1 => [:asieeni2_ff, :din]
  port :clk => [:asieeni2_ff, :clk]
  port [:asieeni2_ff, :q] => :ifq_erb_asi_erren_i2
  port :se => [:asieeni2_ff, :se]
  port :asieeni2_ff_si => [:asieeni2_ff, :si]

  instance :asieini2_ff, DffS0, SIZE: 1
  port :asi_errinj_i1 => [:asieini2_ff, :din]
  port :clk => [:asieini2_ff, :clk]
  port [:asieini2_ff, :q] => :ifq_erb_asi_errinj_i2
  port :se => [:asieini2_ff, :se]
  port :asieini2_ff_si => [:asieini2_ff, :si]

  instance :asiesti2_ff, DffS0, SIZE: 1
  port :asi_errstat_i1 => [:asiesti2_ff, :din]
  port :clk => [:asiesti2_ff, :clk]
  port [:asiesti2_ff, :q] => :ifq_erb_asi_errstat_i2
  port :se => [:asiesti2_ff, :se]
  port :asiesti2_ff_si => [:asiesti2_ff, :si]

  instance :asieadi2_ff, DffS0, SIZE: 1
  port :asi_erraddr_i1 => [:asieadi2_ff, :din]
  port :clk => [:asieadi2_ff, :clk]
  port [:asieadi2_ff, :q] => :ifq_erb_asi_erraddr_i2
  port :se => [:asieadi2_ff, :se]
  port :asieadi2_ff_si => [:asieadi2_ff, :si]

  instance :imaski2_ff, DffS0, SIZE: 1
  port :asi_imask_i1 => [:imaski2_ff, :din]
  port :clk => [:imaski2_ff, :clk]
  port [:imaski2_ff, :q] => :ifq_erb_asi_imask_i2
  port :se => [:imaski2_ff, :se]
  port :imaski2_ff_si => [:imaski2_ff, :si]

  instance :asireq1_ff, DffS0, SIZE: 1
  port :ifu_asireq_i0 => [:asireq1_ff, :din]
  port :clk => [:asireq1_ff, :clk]
  port [:asireq1_ff, :q] => :ifu_asireq_i1
  port :se => [:asireq1_ff, :se]
  port :asireq1_ff_si => [:asireq1_ff, :si]

  instance :asivld_ff, DffS0, SIZE: 1
  port :byp_sel_asi_l => [:asivld_ff, :din]
  port :clk => [:asivld_ff, :clk]
  port [:asivld_ff, :q] => :asireq_i2_l
  port :se => [:asivld_ff, :se]
  port :asivld_ff_si => [:asivld_ff, :si]

  instance :stal_ff, DffS0, SIZE: 1
  port :stallreq_d0 => [:stal_ff, :din]
  port :clk => [:stal_ff, :clk]
  port [:stal_ff, :q] => :stallreq_d1
  port :se => [:stal_ff, :se]
  port :stal_ff_si => [:stal_ff, :si]

  instance :asil1_ff, DffS0, SIZE: 1
  port :lsu_ifu_asi_load => [:asil1_ff, :din]
  port :clk => [:asil1_ff, :clk]
  port [:asil1_ff, :q] => :asi_load_i1
  port :se => [:asil1_ff, :se]
  port :asil1_ff_si => [:asil1_ff, :si]

  instance :asil2_ff, DffS0, SIZE: 1
  port :asi_load_i1 => [:asil2_ff, :din]
  port :clk => [:asil2_ff, :clk]
  port [:asil2_ff, :q] => :asi_load_i2
  port :se => [:asil2_ff, :se]
  port :asil2_ff_si => [:asil2_ff, :si]

  instance :bist_run_ff, DffS0, SIZE: 1
  port :mbist_ifq_run_bist => [:bist_run_ff, :din]
  port :clk => [:bist_run_ff, :clk]
  port [:bist_run_ff, :q] => :bist_op
  port :se => [:bist_run_ff, :se]
  port :bist_run_ff_si => [:bist_run_ff, :si]

  instance :asi_srcf_ff, DffS0, SIZE: 1
  port :rd_tag_bf => [:asi_srcf_ff, :din]
  port :clk => [:asi_srcf_ff, :clk]
  port [:asi_srcf_ff, :q] => :ifq_erb_rdtag_f
  port :se => [:asi_srcf_ff, :se]
  port :asi_srcf_ff_si => [:asi_srcf_ff, :si]

  instance :asi_inst_ff, DffS0, SIZE: 1
  port :rdinst_bf => [:asi_inst_ff, :din]
  port :clk => [:asi_inst_ff, :clk]
  port [:asi_inst_ff, :q] => :ifq_erb_rdinst_f
  port :se => [:asi_inst_ff, :se]
  port :asi_inst_ff_si => [:asi_inst_ff, :si]

  instance :asirdq_ff, DffS0, SIZE: 1
  port :asird_i1 => [:asirdq_ff, :din]
  port :clk => [:asirdq_ff, :clk]
  port [:asirdq_ff, :q] => :ifq_fcl_asird_bf
  port :se => [:asirdq_ff, :se]
  port :asirdq_ff_si => [:asirdq_ff, :si]

  instance :milss_mux, Mux4ds112, SIZE: 4
  port [:milss_mux, :dout] => :milss_mux_dout
  port :mil0_state => [:milss_mux, :in0]
  port :mil1_state => [:milss_mux, :in1]
  port :mil2_state => [:milss_mux, :in2]
  port :mil3_state => [:milss_mux, :in3]
  port :milss_mux_sel0 => [:milss_mux, :sel0]
  port :milss_mux_sel1 => [:milss_mux, :sel1]
  port :milss_mux_sel2 => [:milss_mux, :sel2]
  port :milss_mux_sel3 => [:milss_mux, :sel3]

  behavior do
    clk <= rclk
    ifq_reset <= (~ifq_reset_l)
    imissrtn_i1 <= (ifd_ifc_cpxreq_i1 == lit(17, width: 5))
    imissrtn_i2 <= mux((cpxreq_i2 == lit(1, width: 4)), ifd_ifc_cpxvld_i2, lit(0, width: 1))
    imissrtn_next_i2 <= mux(ifc_inv_ifqadv_i2, imissrtn_i2, imissrtn_f)
    fill_retn_thr_i2 <= (dfthr_i2 & imissrtn_i2.replicate(4))
    uncached_s <= (ifd_ifc_newdestid_s[2] | fcl_ifq_icache_en_s_l)
    mil_nc_vec_nxt <= ((((uncached_s & fcl_ifq_rdreq_s1).replicate(4) & thr_s1) & (~errthr_d1)) | (mil_nc_vec & (mil_valid_s | errthr_d1)))
    _mil_nc_i2_1 = (((dfthr_i2_0_0 & mil_nc_vec[0]) | (dfthr_i2_1_1 & mil_nc_vec[1])) | (dfthr_i2_2_2 & mil_nc_vec[2]))
    mil_nc_i2 <= (_mil_nc_i2_1 | (dfthr_i2_3_3 & mil_nc_vec[3]))
    _mil_nc_d_2 = (((dpcxthr_d[0] & mil_nc_vec[0]) | (dpcxthr_d[1] & mil_nc_vec[1])) | (dpcxthr_d[2] & mil_nc_vec[2]))
    mil_nc_d <= (_mil_nc_d_2 | (dpcxthr_d[3] & mil_nc_vec[3]))
    ifc_ifd_uncached_e <= mil_nc_e
    uncached_fill_i2 <= (mil_nc_i2 | ifd_ifc_cpxnc_i2)
    uncached_i2 <= mux(ifc_inv_ifqadv_i2, uncached_fill_i2, uncached_f)
    wr_complete_f <= (dfthr_f & ((((wrreq_f & ifc_inv_ifqadv_i2) | milchld_vld_f) | uncached_f) & imissrtn_f).replicate(4))
    _mil_vld_i2_3 = (((mil0_fsm_ifc_mil_valid & dfthr_i2_0_0) | (mil1_fsm_ifc_mil_valid & dfthr_i2_1_1)) | (mil2_fsm_ifc_mil_valid & dfthr_i2_2_2))
    mil_vld_i2 <= (_mil_vld_i2_3 | (mil3_fsm_ifc_mil_valid & dfthr_i2_3_3))
    _mil_uncan_i2_4 = (((mil0_fsm_ifc_mil_valid & (~mil0_fsm_ifc_mil_cancel)) & dfthr_i2_0_0) | ((mil1_fsm_ifc_mil_valid & (~mil1_fsm_ifc_mil_cancel)) & dfthr_i2_1_1))
    mil_uncan_i2 <= ((_mil_uncan_i2_4 | ((mil2_fsm_ifc_mil_valid & (~mil2_fsm_ifc_mil_cancel)) & dfthr_i2_2_2)) | ((mil3_fsm_ifc_mil_valid & (~mil3_fsm_ifc_mil_cancel)) & dfthr_i2_3_3))
    next_wrreq_i2 <= ((((imissrtn_i2 & mil_vld_i2) & (~uncached_fill_i2)) & (~milchld_vld_i2)) & (~ifd_ifc_4bpkt_i2))
    _addrbit4_i2_5 = (((milfthr_i2_0_0 & mil0_fsm_ifc_addrbit4_i2) | (milfthr_i2_1_1 & mil1_fsm_ifc_addrbit4_i2)) | (milfthr_i2_2_2 & mil2_fsm_ifc_addrbit4_i2))
    addrbit4_i2 <= (_addrbit4_i2_5 | (milfthr_i2_3_3 & mil3_fsm_ifc_addrbit4_i2))
    addrbit4_nxt_i2 <= mux(ifc_inv_ifqadv_i2, addrbit4_i2, filladdr4_f)
    ifc_ifd_filladdr4_i2 <= addrbit4_nxt_i2
    next_milchld <= mux(ifc_inv_ifqadv_i2, cat((i2out[2] & imissrtn_i2), i2out[1..0]), milchld_d1)
    milchld_vld_i2 <= milchld_d1[2]
    next_milchld_i2 <= mux(ifc_inv_ifqadv_i2, milchld_d1[2], milchld_vld_f)
    filltid_i2 <= mux(milchld_vld_i2, milchld_d1[1..0], cpxthr_i2)
    ifq_dtu_pred_rdy <= ((pred_rdy_i2 & dfthr_next_i2) & imissrtn_next_i2.replicate(4))
    ifq_fcl_fill_thr <= (wrt_tir | (thr_d1 & (((itlberr_d1 & (~canthr_d1)) & icmiss_d1) & (~canthr_s1_del1)).replicate(4)))
    finst_ev <= mux(self.UZsize_ftid_bf1_z, finst0, finst2)
    finst_od <= mux(self.UZsize_ftid_bf1_z, finst1, finst3)
    finst_i2_l <= mux(self.UZsize_ftid_bf0_z, (~finst_ev), (~finst_od))
    finst_i2 <= (~finst_i2_l)
    ifc_ifd_finst_sel_l <= (~finst_i2)
    ifc_ifd_milfill_sel_i2_l <= (~milfthr_i2)
    ifq_fcl_wrreq_bf <= ((wrreq_f & (~ifc_inv_ifqadv_i2)) | next_wrreq_i2)
    rst_starv_ctr_l <= ((~ifq_reset) & wrreq_f)
    access_grant_l <= (~fcl_ifq_grant_bf)
    ifc_inv_ifqadv_i2 <= ifqadv_i2_ff
    ifqadv_i1 <= (((ifc_inv_ifqadv_i2 & (~next_milchld[2])) & (~fwd_stall)) | ifq_reset)
    errpkt_i1 <= (ifd_ifc_cpxreq_i1 == lit(28, width: 5))
    errpkt_i2 <= mux((cpxreq_i2 == lit(12, width: 4)), ifd_ifc_cpxvld_i2, lit(0, width: 1))
    ce_rep_i2 <= (((ifd_ifc_cpxce_i2 & (~ifd_ifc_cpxue_i2)) & errpkt_i2) & ifc_inv_ifqadv_i2)
    ue_rep_i2 <= ((ifd_ifc_cpxue_i2 & errpkt_i2) & ifc_inv_ifqadv_i2)
    ifq_erb_l2err_tid <= filltid_i2
    l2_ce_i2 <= ((((ifd_ifc_cpxce_i2 & (~ifd_ifc_cpxue_i2)) & imissrtn_i2) & ifc_inv_ifqadv_i2) & mil_uncan_i2)
    l2_ue_i2 <= ((((ifd_ifc_cpxue_i2 & imissrtn_i2) & (~ifd_ifc_iobpkt_i2)) & ifc_inv_ifqadv_i2) & mil_uncan_i2)
    io_ue_i2 <= ((((ifd_ifc_cpxue_i2 & imissrtn_i2) & ifd_ifc_iobpkt_i2) & ifc_inv_ifqadv_i2) & mil_uncan_i2)
    l2_miss_i2 <= ((ifd_ifc_cpxms_i2 & imissrtn_i2) & ifc_inv_ifqadv_i2)
    ifu_tlu_l2imiss <= (dfthr_f & l2_miss_f.replicate(4))
    icmiss_thr_s <= (((fcl_ifq_icmiss_s1 & (~block_fetch_s1)).replicate(4) & thr_s1) & (~icmiss_thr_d))
    icmiss_qual_d1 <= (icmiss_d1 & (~(thr_match_d1e1 & ifeterr_e1)))
    n763 <= (~ifd_ifc_newdestid_s[2])
    icmiss_thr_d <= (((icmiss_d1 | (erb_ifq_ifeterr_d1 & iosp_d1_l)).replicate(4) & thr_d1) | (ifeterr_e1.replicate(4) & thr_e1))
    thr_match_d1e1 <= ((((thr_d1[0] & thr_e1[0]) | (thr_d1[1] & thr_e1[1])) | (thr_d1[2] & thr_e1[2])) | (thr_d1[3] & thr_e1[3]))
    ifeterr_qual_d1 <= (((~(thr_match_d1e1 & ifeterr_e1)) & erb_ifq_ifeterr_d1) & iosp_d1_l)
    errthr_d1 <= (thr_d1 & (ifeterr_qual_d1 & (~block_fetch_d1)).replicate(4))
    ifc_ifd_ldmil_sel_new <= (((thr_s1 & fcl_ifq_rdreq_s1.replicate(4)) & (~errthr_d1)) & (~mil_valid_s))
    qualhit_or_io_s <= ((((ifd_ifc_milhit_s & comp_valid_s) & (~thr_s1)) & (~fill_retn_thr_i2)) & (~ifd_ifc_newdestid_s[2]).replicate(4))
    any_qualhit_or_io_s <= (((qualhit_or_io_s[0] | qualhit_or_io_s[1]) | qualhit_or_io_s[2]) | qualhit_or_io_s[3])
    any_milhit_qual_s <= any_qualhit_or_io_s
    milhit_vec_s <= (ifd_ifc_milhit_s & (mil_valid_s | errthr_d1))
    any_milhit_s <= reduce_or(milhit_vec_s)
    ifc_ifd_repway_s <= rand_repway_s
    rst_way_lfsr <= ((ifq_reset | lsu_ifu_direct_map_l1) | (~gdbginit_l))
    _canthr_s1_6 = (((fcl_ifq_canthr[0] & thr_s1_0_0) | (fcl_ifq_canthr[1] & thr_s1_1_1)) | (fcl_ifq_canthr[2] & thr_s1_2_2))
    canthr_s1 <= (_canthr_s1_6 | (fcl_ifq_canthr[3] & thr_s1_3_3))
    _canthr_d1_7 = (((fcl_ifq_canthr[0] & thr_d1[0]) | (fcl_ifq_canthr[1] & thr_d1[1])) | (fcl_ifq_canthr[2] & thr_d1[2]))
    canthr_d1 <= (_canthr_d1_7 | (fcl_ifq_canthr[3] & thr_d1[3]))
    block_fetch_s1 <= ((((any_milhit_s & (~ifd_ifc_newdestid_s[2])) & (~any_qualhit_or_io_s)) | dtu_ifq_kill_latest_d) | erb_ifq_itlberr_s1)
    retry_rdy_final_d1 <= (block_fetch_d1 & (icmiss_qual_d1 | ifeterr_qual_d1))
    all_retry_rdy_e1 <= (retry_rdy_e1.replicate(4) & thr_e1)
    ifq_dtu_thrrdy <= (mil_thr_ready | all_retry_rdy_m1)
    ifq_fcl_flush_sonly_e <= (((block_fetch_d1 & ((icmiss_qual_d1 & (~canthr_s1_del1)) | ifeterr_qual_d1)) & (~canthr_d1)) & (~itlberr_d1))
    icmiss_for_milchk <= ((thr_s1 & (~icmiss_thr_d)) & (~errthr_d1))
    icmiss_qual_s <= (((reduce_or(icmiss_for_milchk) & fcl_ifq_icmiss_s1) & (~dtu_ifq_kill_latest_d)) & (~erb_ifq_itlberr_s1))
    milhit_to_thr_s <= (qualhit_pe_s & (icmiss_qual_s & (~ifd_ifc_newdestid_s[2])).replicate(4))
    newreq_valid <= (icmiss_qual_s & ((~any_milhit_s) | ifd_ifc_newdestid_s[2]))
    pcxreq_qual_s <= (pcxreq_s & (~(dpcxthr_d & req_valid_d.replicate(4))))
    oldreq_valid <= reduce_or(pcxreq_qual_s)
    nextreq_valid_s <= ((oldreq_valid | newreq_valid) | req_pending_d)
    rnd_reset <= (ifq_reset | (~gdbginit_l))
    dpcxthr_s <= mux(req_pending_d, dpcxthr_d, mux((~oldreq_valid), thr_s1, rr_gnt))
    ifc_ifd_thrid_e <= thrid_e
    ifu_lsu_destid_s <= mux(oldreq_valid, old_destid_s, ifd_ifc_newdestid_s)
    destid_iob_s <= mux(req_pending_d, destid_iob_d, ifu_lsu_destid_s[2])
    ifc_ifd_pcxline_adj_d <= (ifd_ifc_pcxline_d & destid_iob_d.replicate(3))
    ifu_lsu_pcxreq_d <= req_valid_d
    req_pending_d <= (req_valid_d & (~(lsu_ifu_pcxpkt_ack_d & (~errinv_d1))))
    req_accept_d <= (req_valid_d & lsu_ifu_pcxpkt_ack_d)
    pcx_accept_d <= (dpcxthr_d & req_accept_d.replicate(4))
    err_vec_d1 <= (dpcxthr_d & (errthr_d1 | err_req))
    errinv_d1 <= reduce_or(err_vec_d1)
    pcxreq_vbit_d <= req_valid_d
    stpkt_i1 <= (ifd_ifc_cpxreq_i1 == lit(20, width: 5))
    strmack_i1 <= (ifd_ifc_cpxreq_i1 == lit(22, width: 5))
    evpkt_i1 <= (ifd_ifc_cpxreq_i1 == lit(19, width: 5))
    ldpkt_i1 <= (ifd_ifc_cpxreq_i1 == lit(16, width: 5))
    invalidate_i1 <= (((stpkt_i1 | strmack_i1) | evpkt_i1) | ldpkt_i1)
    ifu_lsu_inv_clear <= (~(invalidate_i1 | inv_ifc_inv_pending))
    icv_wbit_i2 <= ((imissrtn_i2 & ifc_ifd_filladdr4_i2) | (((asireq_i2 & asi_ic_tag_i2) & (~asi_load_i2)) & cpxreq_i2[2]))
    icv_wrdata_i2 <= mux(ifc_inv_ifqadv_i2, icv_wbit_i2, icv_wrdata_f)
    ifq_icv_wrdata_bf <= icv_wrdata_i2
    ldinv_i1 <= (ldpkt_i1 & inq_wayvld_i1)
    fwdreq_i2 <= mux((cpxreq_i2 == lit(10, width: 4)), ((ifd_ifc_fwd2ic_i2 & ifd_ifc_4bpkt_i2) & ifd_ifc_cpxvld_i2), lit(0, width: 1))
    fwd_stall <= (fwdreq_i2 & (~fwdreq_i3))
    fwdrd_i3 <= (fwdreq_i3 & cpxnc_i3)
    fwdwr_i3 <= (fwdreq_i3 & (~cpxnc_i3))
    ifu_lsu_fwd_wr_ack <= fwdwr_i3
    ifc_ifd_idx_sel_fwd_i2 <= fwdreq_i2
    ifq_erb_fwdrd_bf <= fwdrd_i3
    ic_pkt_i1 <= ((invalidate_i1 | imissrtn_i1) | errpkt_i1)
    inq_vld_nxt <= ((ifd_ifc_cpxvalid_i1 | (inq_vld & ic_pkt_i1)) & ((~ifqadv_i1) | ifu_asireq_i1))
    ifc_ifd_ifqbyp_en_l <= (~(ifqadv_i1 | fwd_stall))
    ifc_ifd_ifqbyp_sel_fwd_l <= (~(fwd_stall & (~ifq_reset)))
    ifc_ifd_ifqbyp_sel_asi_l <= (~(((~fwd_stall) & (~ifq_reset)) & ifu_asireq_i1))
    ifc_ifd_ifqbyp_sel_inq_l <= (~((((~fwd_stall) & (~ifq_reset)) & (~ifu_asireq_i1)) & inq_vld))
    ifc_ifd_ifqbyp_sel_lsu_l <= (~((((~fwd_stall) & (~ifu_asireq_i1)) & (~inq_vld)) | ifq_reset))
    byp_sel_asi_l <= (~(ifqadv_i1 & ifu_asireq_i1))
    ifu_lsu_ibuf_busy <= inq_vld
    ifc_ifd_ld_inq_i1 <= (~inq_vld)
    asi_vld_next <= (((lsu_ifu_asi_vld & byp_sel_asi_l) & (~asireq_i2)) & (~illva_i2))
    asi_vld_qual_i0 <= (((((asi_vld_i0 & (~asireq_i2)) & (~illva_i2)) & byp_sel_asi_l) & (~illva_i1)) & lsu_ifu_asi_vld)
    ifu_lsu_asi_ack <= (asireq_i2 | illva_i2)
    _asi_ic_data_unchk_i1_8 = (((((~asi_state_i1[7]) & asi_state_i1[6]) & asi_state_i1[5]) & (~asi_state_i1[4])) & (~asi_state_i1[3]))
    asi_ic_data_unchk_i1 <= (((_asi_ic_data_unchk_i1_8 & asi_state_i1[2]) & asi_state_i1[1]) & (~asi_state_i1[0]))
    asi_ic_data_i1 <= asi_ic_data_unchk_i1
    asi_ic_tag_unchk_i1 <= (((_asi_ic_data_unchk_i1_8 & asi_state_i1[2]) & asi_state_i1[1]) & asi_state_i1[0])
    asi_ic_tag_i1 <= asi_ic_tag_unchk_i1
    _asi_erren_unchk_i1_9 = (((((~asi_state_i1[7]) & asi_state_i1[6]) & (~asi_state_i1[5])) & (~asi_state_i1[4])) & asi_state_i1[3])
    asi_erren_unchk_i1 <= (((_asi_erren_unchk_i1_9 & (~asi_state_i1[2])) & asi_state_i1[1]) & asi_state_i1[0])
    asi_erren_i1 <= ((asi_erren_unchk_i1 & (~ifd_ifc_asi_vachklo_i2)) & (~ifd_ifc_asiaddr_i2[0]))
    asi_errstat_unchk_i1 <= (((_asi_erren_unchk_i1_9 & asi_state_i1[2]) & (~asi_state_i1[1])) & (~asi_state_i1[0]))
    asi_errstat_i1 <= ((asi_errstat_unchk_i1 & (~ifd_ifc_asi_vachklo_i2)) & (~ifd_ifc_asiaddr_i2[0]))
    asi_erraddr_unchk_i1 <= (((_asi_erren_unchk_i1_9 & asi_state_i1[2]) & (~asi_state_i1[1])) & asi_state_i1[0])
    asi_erraddr_i1 <= ((asi_erraddr_unchk_i1 & (~ifd_ifc_asi_vachklo_i2)) & (~ifd_ifc_asiaddr_i2[0]))
    _asi_errinj_unchk_i1_10 = (((((~asi_state_i1[7]) & asi_state_i1[6]) & (~asi_state_i1[5])) & (~asi_state_i1[4])) & (~asi_state_i1[3]))
    asi_errinj_unchk_i1 <= (((_asi_errinj_unchk_i1_10 & (~asi_state_i1[2])) & asi_state_i1[1]) & asi_state_i1[0])
    asi_errinj_i1 <= ((asi_errinj_unchk_i1 & (~ifd_ifc_asi_vachklo_i2)) & (~ifd_ifc_asiaddr_i2[0]))
    asi_imask_unchk_i1 <= (((_asi_errinj_unchk_i1_10 & (~asi_state_i1[2])) & asi_state_i1[1]) & (~asi_state_i1[0]))
    asi_imask_i1 <= ((asi_imask_unchk_i1 & (~ifd_ifc_asi_vachklo_i2)) & ifd_ifc_asiaddr_i2[0])
    _illva_i0_11 = ((((asi_erren_unchk_i1 | asi_errstat_unchk_i1) | asi_errinj_unchk_i1) | asi_erraddr_unchk_i1) & (ifd_ifc_asi_vachklo_i2 | ifd_ifc_asiaddr_i2[0]))
    illva_i0 <= (_illva_i0_11 & asi_vld_qual_i0)
    ifu_lsu_ldxa_illgl_va_w2 <= illva_w2
    _ifu_asireq_i0_12 = (((((asi_ic_tag_i1 | asi_ic_data_i1) | asi_erren_i1) | asi_errinj_i1) | asi_errstat_i1) | asi_erraddr_i1)
    ifu_asireq_i0 <= ((_ifu_asireq_i0_12 | asi_imask_i1) & asi_vld_qual_i0)
    asireq_i2 <= (~asireq_i2_l)
    ifc_inv_asireq_i2 <= asireq_i2
    _stallreq_d0_13 = (((((ifu_asireq_i0 | (~byp_sel_asi_l)) | fwdreq_i2) | starv_alert) | mbist_ifq_run_bist) | (ldinv_i1 & (~ifqadv_i1)))
    stallreq_d0 <= (_stallreq_d0_13 | (ldinv_i2 & (~ifc_inv_ifqadv_i2)))
    ifq_fcl_stallreq <= stallreq_d1
    ifq_swl_stallreq <= stallreq_d1
    ifq_icd_worden_bf <= (word_sel_i2 | (((~asireq_i2) & (~fwdwr_i3)) | mbist_icache_write).replicate(4))
    ifc_ifd_addr_sel_bist_i2_l <= ((~bist_op) | sehold)
    ifc_ifd_addr_sel_old_i2_l <= ((bist_op | ifc_inv_ifqadv_i2) & (~sehold))
    ifc_ifd_addr_sel_asi_i2_l <= (((bist_op | (~ifc_inv_ifqadv_i2)) | sehold) | (~(asireq_i2 | fwdreq_i3)))
    ifc_ifd_addr_sel_fill_i2_l <= ((((bist_op | (~ifc_inv_ifqadv_i2)) | sehold) | asireq_i2) | fwdreq_i3)
    ifq_icd_data_sel_bist_i2 <= (mbist_icache_write & (~sehold))
    ifq_icd_data_sel_fill_i2 <= (((~mbist_icache_write) & ifc_inv_ifqadv_i2) & (~sehold))
    ifq_icd_data_sel_old_i2 <= (((~mbist_icache_write) & (~ifc_inv_ifqadv_i2)) | sehold)
    ifq_fcl_rdreq_bf <= ((((asireq_i2 & asi_load_i2) & (asi_ic_data_i2 | asi_ic_tag_i2)) | mbist_icache_read) | fwdrd_i3)
    ifq_fcl_icd_wrreq_bf <= ((((asi_ic_data_i2 & asireq_i2) & (~asi_load_i2)) | mbist_icache_write) | fwdwr_i3)
    ifq_fcl_ictv_wrreq_bf <= ((asi_ic_tag_i2 & asireq_i2) & (~asi_load_i2))
    rd_tag_bf <= (asi_ic_tag_i2 & asi_load_i2)
    rdinst_bf <= (asi_ic_data_i2 & asi_load_i2)
    asird_i1 <= (asi_load_i1 & ((~byp_sel_asi_l) | illva_i1))
    ifq_erb_asiwr_i2 <= ((~asi_load_i2) & asireq_i2)
    rstff_si <= lit(0, width: 1)
    milchld0 <= mil0_fsm_ifc_milchld
    mil0_state <= mil0_fsm_ifc_milstate
    mil0_ifc_fsm_can_thisthr <= fcl_ifq_canthr[0]
    mil0_ifc_fsm_fill_thisthr_i2 <= fill_retn_thr_i2[0]
    mil0_ifc_fsm_wr_complete_f <= wr_complete_f[0]
    mil0_ifc_fsm_imiss_thisthr_s <= icmiss_thr_s[0]
    mil0_ifc_fsm_hiton_thismil_s <= milhit_to_thr_s[0]
    mil0_ifc_fsm_pcxaccept_thisthr <= pcx_accept_d[0]
    mil0_ifc_fsm_miladdr4 <= ifd_ifc_miladdr4_i2[0]
    mil0_ifc_fsm_err_thisthr <= errthr_d1[0]
    milchld1 <= mil1_fsm_ifc_milchld
    mil1_state <= mil1_fsm_ifc_milstate
    mil1_ifc_fsm_can_thisthr <= fcl_ifq_canthr[1]
    mil1_ifc_fsm_fill_thisthr_i2 <= fill_retn_thr_i2[1]
    mil1_ifc_fsm_wr_complete_f <= wr_complete_f[1]
    mil1_ifc_fsm_imiss_thisthr_s <= icmiss_thr_s[1]
    mil1_ifc_fsm_hiton_thismil_s <= milhit_to_thr_s[1]
    mil1_ifc_fsm_pcxaccept_thisthr <= pcx_accept_d[1]
    mil1_ifc_fsm_miladdr4 <= ifd_ifc_miladdr4_i2[1]
    mil1_ifc_fsm_err_thisthr <= errthr_d1[1]
    milchld2 <= mil2_fsm_ifc_milchld
    mil2_state <= mil2_fsm_ifc_milstate
    mil2_ifc_fsm_can_thisthr <= fcl_ifq_canthr[2]
    mil2_ifc_fsm_fill_thisthr_i2 <= fill_retn_thr_i2[2]
    mil2_ifc_fsm_wr_complete_f <= wr_complete_f[2]
    mil2_ifc_fsm_imiss_thisthr_s <= icmiss_thr_s[2]
    mil2_ifc_fsm_hiton_thismil_s <= milhit_to_thr_s[2]
    mil2_ifc_fsm_pcxaccept_thisthr <= pcx_accept_d[2]
    mil2_ifc_fsm_miladdr4 <= ifd_ifc_miladdr4_i2[2]
    mil2_ifc_fsm_err_thisthr <= errthr_d1[2]
    milchld3 <= mil3_fsm_ifc_milchld
    mil3_state <= mil3_fsm_ifc_milstate
    mil3_ifc_fsm_can_thisthr <= fcl_ifq_canthr[3]
    mil3_ifc_fsm_fill_thisthr_i2 <= fill_retn_thr_i2[3]
    mil3_ifc_fsm_wr_complete_f <= wr_complete_f[3]
    mil3_ifc_fsm_imiss_thisthr_s <= icmiss_thr_s[3]
    mil3_ifc_fsm_hiton_thismil_s <= milhit_to_thr_s[3]
    mil3_ifc_fsm_pcxaccept_thisthr <= pcx_accept_d[3]
    mil3_ifc_fsm_miladdr4 <= ifd_ifc_miladdr4_i2[3]
    mil3_ifc_fsm_err_thisthr <= errthr_d1[3]
    cpxreq_reg_si <= lit(0, width: 4)
    cpxthr_reg_si <= lit(0, width: 2)
    imsf_ff_si <= lit(0, width: 1)
    nc_reg_si <= lit(0, width: 4)
    nce_ff_si <= lit(0, width: 1)
    unc_ff_si <= lit(0, width: 1)
    i2out_mux_sel0 <= dfthr_i2_0_0
    i2out_mux_sel1 <= dfthr_i2_1_1
    i2out_mux_sel2 <= dfthr_i2_2_2
    i2out_mux_sel3 <= dfthr_i2_3_3
    ab4_ff_si <= lit(0, width: 1)
    milchldd_reg_si <= lit(0, width: 3)
    milchldf_ff_si <= lit(0, width: 1)
    wrthr_reg_si <= lit(0, width: 2)
    self.UZsize_ftid_bf0_a <= filltid_i2[0]
    self.UZsize_ftid_bf1_a <= filltid_i2[1]
    wrreq_ff_si <= lit(0, width: 1)
    qadv_ff_si <= lit(0, width: 1)
    cerep_ff_si <= lit(0, width: 1)
    uerep_ff_si <= lit(0, width: 1)
    l2ce_ff_si <= lit(0, width: 1)
    l2ue_ff_si <= lit(0, width: 1)
    ioue_ff_si <= lit(0, width: 1)
    l2ms_ff_si <= lit(0, width: 1)
    icmsd_ff_si <= lit(0, width: 1)
    iosp_ff_si <= lit(0, width: 1)
    thrdreg_si <= lit(0, width: 4)
    threreg_si <= lit(0, width: 4)
    erre_ff_si <= lit(0, width: 1)
    bfd_ff_si <= lit(0, width: 1)
    tlbe_ff_si <= lit(0, width: 1)
    retre_ff_si <= lit(0, width: 1)
    retrm_reg_si <= lit(0, width: 4)
    cans_ff_si <= lit(0, width: 1)
    pcxthr_ff_si <= lit(0, width: 4)
    tide_reg_si <= lit(0, width: 2)
    dest_mux_sel0 <= rr_gnt[0]
    dest_mux_sel1 <= rr_gnt[1]
    dest_mux_sel2 <= rr_gnt[2]
    dest_mux_sel3 <= rr_gnt[3]
    destd_reg_si <= lit(0, width: 1)
    pcxreqvd_ff_si <= lit(0, width: 1)
    errinv_ff_si <= lit(0, width: 1)
    pcxreqve_ff_si <= lit(0, width: 1)
    icv_daff_si <= lit(0, width: 1)
    wayvld_ff_si <= lit(0, width: 1)
    ldinv_i2_ff_si <= lit(0, width: 1)
    freq_ff_si <= lit(0, width: 1)
    cpx3_ff_si <= lit(0, width: 1)
    inqv_ff_si <= lit(0, width: 1)
    asiv0_ff_si <= lit(0, width: 1)
    asi_reg_si <= lit(0, width: 8)
    ifq_fcl_asi_tid_bf <= asi_tid_reg_q
    asi_tid_reg_si <= lit(0, width: 2)
    illvai1_ff_si <= lit(0, width: 1)
    illvabf_ff_si <= lit(0, width: 1)
    illvaf_ff_si <= lit(0, width: 1)
    illvas_ff_si <= lit(0, width: 1)
    illvaw2_ff_si <= lit(0, width: 1)
    tagasi_ff_si <= lit(0, width: 1)
    datasi_ff_si <= lit(0, width: 1)
    asieeni2_ff_si <= lit(0, width: 1)
    asieini2_ff_si <= lit(0, width: 1)
    asiesti2_ff_si <= lit(0, width: 1)
    asieadi2_ff_si <= lit(0, width: 1)
    imaski2_ff_si <= lit(0, width: 1)
    asireq1_ff_si <= lit(0, width: 1)
    asivld_ff_si <= lit(0, width: 1)
    stal_ff_si <= lit(0, width: 1)
    asil1_ff_si <= lit(0, width: 1)
    asil2_ff_si <= lit(0, width: 1)
    bist_run_ff_si <= lit(0, width: 1)
    asi_srcf_ff_si <= lit(0, width: 1)
    asi_inst_ff_si <= lit(0, width: 1)
    asirdq_ff_si <= lit(0, width: 1)
    ifq_sscan_data <= milss_mux_dout
    milss_mux_sel0 <= ctu_sscan_tid[0]
    milss_mux_sel1 <= ctu_sscan_tid[1]
    milss_mux_sel2 <= ctu_sscan_tid[2]
    milss_mux_sel3 <= ctu_sscan_tid[3]
    dfthr_f_0_0 <= ((~filltid_f[1]) & (~filltid_f[0]))
    dfthr_f_1_1 <= ((~filltid_f[1]) & filltid_f[0])
    dfthr_f_2_2 <= (filltid_f[1] & (~filltid_f[0]))
    dfthr_f_3_3 <= (filltid_f[1] & filltid_f[0])
    dfthr_f <= cat(dfthr_f_3_3, dfthr_f_2_2, dfthr_f_1_1, dfthr_f_0_0)
    dfthr_i2_0_0 <= ((~filltid_i2[1]) & (~filltid_i2[0]))
    dfthr_i2_1_1 <= ((~filltid_i2[1]) & filltid_i2[0])
    dfthr_i2_2_2 <= (filltid_i2[1] & (~filltid_i2[0]))
    dfthr_i2_3_3 <= (filltid_i2[1] & filltid_i2[0])
    dfthr_i2 <= cat(dfthr_i2_3_3, dfthr_i2_2_2, dfthr_i2_1_1, dfthr_i2_0_0)
    finst0_0_0 <= ((~ifd_ifc_instoffset0[1]) & (~ifd_ifc_instoffset0[0]))
    finst0_1_1 <= ((~ifd_ifc_instoffset0[1]) & ifd_ifc_instoffset0[0])
    finst0_2_2 <= (ifd_ifc_instoffset0[1] & (~ifd_ifc_instoffset0[0]))
    finst0_3_3 <= (ifd_ifc_instoffset0[1] & ifd_ifc_instoffset0[0])
    finst0 <= cat(finst0_3_3, finst0_2_2, finst0_1_1, finst0_0_0)
    finst1_0_0 <= ((~ifd_ifc_instoffset1[1]) & (~ifd_ifc_instoffset1[0]))
    finst1_1_1 <= ((~ifd_ifc_instoffset1[1]) & ifd_ifc_instoffset1[0])
    finst1_2_2 <= (ifd_ifc_instoffset1[1] & (~ifd_ifc_instoffset1[0]))
    finst1_3_3 <= (ifd_ifc_instoffset1[1] & ifd_ifc_instoffset1[0])
    finst1 <= cat(finst1_3_3, finst1_2_2, finst1_1_1, finst1_0_0)
    finst2_0_0 <= ((~ifd_ifc_instoffset2[1]) & (~ifd_ifc_instoffset2[0]))
    finst2_1_1 <= ((~ifd_ifc_instoffset2[1]) & ifd_ifc_instoffset2[0])
    finst2_2_2 <= (ifd_ifc_instoffset2[1] & (~ifd_ifc_instoffset2[0]))
    finst2_3_3 <= (ifd_ifc_instoffset2[1] & ifd_ifc_instoffset2[0])
    finst2 <= cat(finst2_3_3, finst2_2_2, finst2_1_1, finst2_0_0)
    finst3_0_0 <= ((~ifd_ifc_instoffset3[1]) & (~ifd_ifc_instoffset3[0]))
    finst3_1_1 <= ((~ifd_ifc_instoffset3[1]) & ifd_ifc_instoffset3[0])
    finst3_2_2 <= (ifd_ifc_instoffset3[1] & (~ifd_ifc_instoffset3[0]))
    finst3_3_3 <= (ifd_ifc_instoffset3[1] & ifd_ifc_instoffset3[0])
    finst3 <= cat(finst3_3_3, finst3_2_2, finst3_1_1, finst3_0_0)
    milfthr_i2_0_0 <= ((~cpxthr_i2[1]) & (~cpxthr_i2[0]))
    milfthr_i2_1_1 <= ((~cpxthr_i2[1]) & cpxthr_i2[0])
    milfthr_i2_2_2 <= (cpxthr_i2[1] & (~cpxthr_i2[0]))
    milfthr_i2_3_3 <= (cpxthr_i2[1] & cpxthr_i2[0])
    milfthr_i2 <= cat(milfthr_i2_3_3, milfthr_i2_2_2, milfthr_i2_1_1, milfthr_i2_0_0)
    thr_s1_0_0 <= ((~fcl_ifq_thr_s1[0]) & (~fcl_ifq_thr_s1[1]))
    thr_s1_1_1 <= (fcl_ifq_thr_s1[0] & (~fcl_ifq_thr_s1[1]))
    thr_s1_2_2 <= ((~fcl_ifq_thr_s1[0]) & fcl_ifq_thr_s1[1])
    thr_s1_3_3 <= (fcl_ifq_thr_s1[0] & fcl_ifq_thr_s1[1])
    thr_s1 <= cat(thr_s1_3_3, thr_s1_2_2, thr_s1_1_1, thr_s1_0_0)
    qualhit_pe_s_0_0 <= qualhit_or_io_s[0]
    qualhit_pe_s_1_1 <= ((~qualhit_or_io_s[0]) & qualhit_or_io_s[1])
    qualhit_pe_s_2_2 <= (((~qualhit_or_io_s[0]) & (~qualhit_or_io_s[1])) & qualhit_or_io_s[2])
    qualhit_pe_s_3_3 <= ((((~qualhit_or_io_s[0]) & (~qualhit_or_io_s[1])) & (~qualhit_or_io_s[2])) & qualhit_or_io_s[3])
    qualhit_pe_s <= cat(qualhit_pe_s_3_3, qualhit_pe_s_2_2, qualhit_pe_s_1_1, qualhit_pe_s_0_0)
    thrid_d_0_0 <= (dpcxthr_d[3] | dpcxthr_d[1])
    thrid_d_1_1 <= (dpcxthr_d[3] | dpcxthr_d[2])
    thrid_d <= cat(thrid_d_1_1, thrid_d_0_0)
    ifc_ifd_milreq_sel_d_l_0_0 <= ((~dpcxthr_d[0]) & (~rst_tri_en))
    ifc_ifd_milreq_sel_d_l_1_1 <= ((~dpcxthr_d[1]) | rst_tri_en)
    ifc_ifd_milreq_sel_d_l_2_2 <= ((~dpcxthr_d[2]) | rst_tri_en)
    ifc_ifd_milreq_sel_d_l_3_3 <= ((~dpcxthr_d[3]) | rst_tri_en)
    ifc_ifd_milreq_sel_d_l <= cat(
      ifc_ifd_milreq_sel_d_l_3_3, ifc_ifd_milreq_sel_d_l_2_2, ifc_ifd_milreq_sel_d_l_1_1,
      ifc_ifd_milreq_sel_d_l_0_0
    )
    word_sel_i2_0_0 <= ((~ifd_ifc_asiaddr_i2[1]) & (~ifd_ifc_asiaddr_i2[0]))
    word_sel_i2_1_1 <= ((~ifd_ifc_asiaddr_i2[1]) & ifd_ifc_asiaddr_i2[0])
    word_sel_i2_2_2 <= (ifd_ifc_asiaddr_i2[1] & (~ifd_ifc_asiaddr_i2[0]))
    word_sel_i2_3_3 <= (ifd_ifc_asiaddr_i2[1] & ifd_ifc_asiaddr_i2[0])
    word_sel_i2 <= cat(word_sel_i2_3_3, word_sel_i2_2_2, word_sel_i2_1_1, word_sel_i2_0_0)
    err_req <= cat(mil3_fsm_ifc_errreq, mil2_fsm_ifc_errreq, mil1_fsm_ifc_errreq, mil0_fsm_ifc_errreq)
    wrt_tir <= cat(mil3_fsm_ifc_wrt_tir, mil2_fsm_ifc_wrt_tir, mil1_fsm_ifc_wrt_tir, mil0_fsm_ifc_wrt_tir)
    comp_valid_s <= cat(
      mil3_fsm_ifc_comp_valid, mil2_fsm_ifc_comp_valid, mil1_fsm_ifc_comp_valid,
      mil0_fsm_ifc_comp_valid
    )
    mil_valid_s <= cat(
      mil3_fsm_ifc_mil_valid, mil2_fsm_ifc_mil_valid, mil1_fsm_ifc_mil_valid, mil0_fsm_ifc_mil_valid
    )
    mil_cancel <= cat(
      mil3_fsm_ifc_mil_cancel, mil2_fsm_ifc_mil_cancel, mil1_fsm_ifc_mil_cancel,
      mil0_fsm_ifc_mil_cancel
    )
    mil_thr_ready <= cat(
      mil3_fsm_ifc_thr_ready, mil2_fsm_ifc_thr_ready, mil1_fsm_ifc_thr_ready, mil0_fsm_ifc_thr_ready
    )
    pred_rdy_i2 <= cat(mil3_fsm_ifc_pred_rdy, mil2_fsm_ifc_pred_rdy, mil1_fsm_ifc_pred_rdy, mil0_fsm_ifc_pred_rdy)
    pcxreq_s <= cat(mil3_fsm_ifc_pcxreq, mil2_fsm_ifc_pcxreq, mil1_fsm_ifc_pcxreq, mil0_fsm_ifc_pcxreq)
    fill_addr4_i2 <= cat(
      mil3_fsm_ifc_addrbit4_i2, mil2_fsm_ifc_addrbit4_i2, mil1_fsm_ifc_addrbit4_i2,
      mil0_fsm_ifc_addrbit4_i2
    )
    filltid_i2_l <= cat(self.UZsize_ftid_bf1_z, self.UZsize_ftid_bf0_z)
  end
end
