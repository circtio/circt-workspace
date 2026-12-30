# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_qctl2.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_qctl2.v:43 (fixed configuration)
class LsuQctl2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_qctl2"
  end

  output :so
  output :lsu_fwd_rply_sz1_unc
  output :lsu_dcache_iob_rd_w
  output :ldd_in_dfq_out
  output :lsu_dfq_rd_vld_d1
  output :dfq_byp_ff_en
  output :lsu_dfill_data_sel_hi
  output :lsu_ifill_pkt_vld
  output :cpx_fwd_pkt_en_cx
  output :lsu_cpxpkt_type_dcd_cx, width: 6
  output :lsu_cpu_dcd_sel, width: 8
  output :lsu_cpu_uhlf_sel
  output :lsu_iobrdge_rply_data_sel, width: 3
  output :lsu_iobrdge_fwd_pkt_vld
  output :lsu_tlu_cpx_vld
  output :lsu_tlu_cpx_req, width: 4
  output :lsu_tlu_intpkt, width: 18
  output :ld_sec_active
  output :dfq_byp_sel, width: 4
  output :lsu_cpx_ld_dtag_perror_e
  output :lsu_cpx_ld_dcache_perror_e
  output :lsu_exu_rd_m, width: 5
  output :lsu_spu_strm_ack_cmplt, width: 2
  output :lsu_atm_st_cmplt_e
  output :dva_svld_e
  output :dfq_wptr_vld
  output :dfq_wptr, width: 5
  output :lsu_dfq_flsh_cmplt, width: 4
  output :dfq_rptr_vld
  output :dfq_rptr, width: 5
  output :lsu_ifu_stallreq
  output :dva_snp_addr_e, width: 5
  output :lsu_st_ack_dq_stb, width: 4
  output :lsu_cpx_rmo_st_ack, width: 4
  output :lsu_st_wr_dcache
  output :cpx_st_ack_tid0
  output :cpx_st_ack_tid1
  output :cpx_st_ack_tid2
  output :cpx_st_ack_tid3
  output :lsu_tlu_l2_dmiss, width: 4
  output :lsu_l2fill_vld
  output :lsu_byp_ldd_oddrd_m
  output :lsu_pcx_fwd_reply
  output :lsu_fwdpkt_vld
  output :lsu_dcfill_active_e
  output :lsu_dfq_ld_vld
  output :lsu_fldd_vld_en
  output :lsu_dfill_dcd_thrd, width: 4
  output :lsu_fwdpkt_dest, width: 5
  output :dva_snp_bit_wr_en_e, width: 16
  output :lsu_cpx_spc_inv_vld
  output :lsu_cpx_thrdid, width: 4
  output :lsu_cpx_stack_dcfill_vld
  output :lsu_dfq_vld_entry_w
  output :lsu_cpx_stack_icfill_vld
  output :lsu_dfq_st_vld
  output :lsu_dfq_ldst_vld
  output :lsu_qdp2_dfq_ld_vld
  output :lsu_qdp2_dfq_st_vld
  output :lsu_cpx_stack_dcfill_vld_b130
  output :lsu_dfq_vld
  output :lsu_dfq_byp_ff_en
  input :rclk
  input :grst_l
  input :arst_l
  input :si
  input :se
  input :rst_tri_en
  input :ld_inst_vld_e
  input :ifu_pcx_pkt_b51
  input :ifu_pcx_pkt_b41t40, width: 2
  input :ifu_pcx_pkt_b10t5, width: 6
  input :lsu_dfq_rdata_flush_bit
  input :lsu_dfq_rdata_b17_b0, width: 18
  input :cpx_spc_data_cx_b144to140, width: 5
  input :cpx_spc_data_cx_b138
  input :cpx_spc_data_cx_b135to134, width: 2
  input :cpx_spc_data_cx_b133
  input :cpx_spc_data_cx_b130
  input :cpx_spc_data_cx_b129
  input :cpx_spc_data_cx_b128
  input :cpx_spc_data_cx_b125
  input :cpx_spc_data_cx_b124to123, width: 2
  input :cpx_spc_data_cx_b120to118, width: 3
  input :cpx_spc_data_cx_b71to70, width: 2
  input :cpx_spc_data_cx_b0
  input :cpx_spc_data_cx_b4
  input :cpx_spc_data_cx_b8
  input :cpx_spc_data_cx_b12
  input :cpx_spc_data_cx_b16
  input :cpx_spc_data_cx_b20
  input :cpx_spc_data_cx_b24
  input :cpx_spc_data_cx_b28
  input :cpx_spc_data_cx_b32
  input :cpx_spc_data_cx_b35
  input :cpx_spc_data_cx_b38
  input :cpx_spc_data_cx_b41
  input :cpx_spc_data_cx_b44
  input :cpx_spc_data_cx_b47
  input :cpx_spc_data_cx_b50
  input :cpx_spc_data_cx_b53
  input :cpx_spc_data_cx_b56
  input :cpx_spc_data_cx_b60
  input :cpx_spc_data_cx_b64
  input :cpx_spc_data_cx_b68
  input :cpx_spc_data_cx_b72
  input :cpx_spc_data_cx_b76
  input :cpx_spc_data_cx_b80
  input :cpx_spc_data_cx_b84
  input :cpx_spc_data_cx_b88
  input :cpx_spc_data_cx_b91
  input :cpx_spc_data_cx_b94
  input :cpx_spc_data_cx_b97
  input :cpx_spc_data_cx_b100
  input :cpx_spc_data_cx_b103
  input :cpx_spc_data_cx_b106
  input :cpx_spc_data_cx_b109
  input :cpx_spc_data_cx_b1
  input :cpx_spc_data_cx_b5
  input :cpx_spc_data_cx_b9
  input :cpx_spc_data_cx_b13
  input :cpx_spc_data_cx_b17
  input :cpx_spc_data_cx_b21
  input :cpx_spc_data_cx_b25
  input :cpx_spc_data_cx_b29
  input :cpx_spc_data_cx_b57
  input :cpx_spc_data_cx_b61
  input :cpx_spc_data_cx_b65
  input :cpx_spc_data_cx_b69
  input :cpx_spc_data_cx_b73
  input :cpx_spc_data_cx_b77
  input :cpx_spc_data_cx_b81
  input :cpx_spc_data_cx_b85
  input :ifu_lsu_rd_e, width: 5
  input :lmq_ld_rd1, width: 5
  input :lmq_ldd_vld
  input :dfq_tid, width: 2
  input :const_cpuid, width: 3
  input :lmq_ld_addr_b3
  input :ifu_lsu_ibuf_busy
  input :ifu_lsu_inv_clear
  input :lsu_byp_misc_sz_e, width: 2
  input :lsu_dfq_byp_tid, width: 2
  input :lsu_cpx_pkt_atm_st_cmplt
  input :lsu_cpx_pkt_l2miss
  input :lsu_cpx_pkt_tid, width: 2
  input :lsu_cpx_pkt_invwy, width: 2
  input :lsu_dfq_byp_flush
  input :lsu_dfq_byp_type, width: 6
  input :lsu_dfq_byp_invwy_vld
  input :lsu_cpu_inv_data_b13to9, width: 5
  input :lsu_cpu_inv_data_b7to2, width: 6
  input :lsu_cpu_inv_data_b0
  input :lsu_cpx_pkt_inv_pa, width: 5
  input :lsu_cpx_pkt_ifill_type
  input :lsu_cpx_pkt_atomic
  input :lsu_cpx_pkt_binit_st
  input :lsu_cpx_pkt_prefetch
  input :lsu_dfq_byp_binit_st
  input :lsu_tlbop_force_swo
  input :lsu_iobrdge_tap_rq_type, width: 5
  input :lsu_dcache_tag_perror_g
  input :lsu_dcache_data_perror_g
  input :lsu_cpx_pkt_perror_iinv
  input :lsu_cpx_pkt_perror_dinv
  input :lsu_cpx_pkt_perror_set, width: 2
  input :lsu_l2fill_fpld_e
  input :lsu_cpx_pkt_strm_ack
  input :ifu_lsu_memref_d
  input :lsu_fwdpkt_pcx_rq_sel
  input :lsu_imiss_pcx_rq_sel_d1
  input :lsu_dfq_byp_cpx_inv
  input :lsu_dfq_byp_stack_adr_b54, width: 2
  input :lsu_dfq_byp_stack_wrway, width: 2
  input :lsu_dfq_rdata_st_ack_type
  input :lsu_dfq_rdata_stack_dcfill_vld
  input :lsu_dfq_rdata_stack_iinv_vld
  input :lsu_dfq_rdata_cpuid, width: 3
  input :lsu_dfq_byp_atm
  input :lsu_ld_inst_vld_g, width: 4
  input :lsu_dfq_rdata_type, width: 6
  input :lsu_dfq_rdata_invwy_vld
  input :ifu_lsu_fwd_data_vld
  input :ifu_lsu_fwd_wr_ack
  input :lsu_dfq_rdata_rq_type, width: 4
  input :lsu_dfq_rdata_b103
  input :sehold

  wire :cpx_local_st_ack_type
  wire :cpx_pkt_thrd_sel, width: 4
  wire :cpx_reverse_req
  wire :cpx_reverse_req_d1
  wire :cpx_fwd_req
  wire :cpx_fwd_reply
  wire :fwdpkt_reset
  wire :dfq_inv_vld
  wire :dfq_byp_ld_vld
  wire :dfq_rptr_vld_d1
  wire :dfq_rd_advance
  wire :dfq_wr_en
  wire :dfq_byp_full
  wire :dcfill_active_e
  wire :dfq_thread0
  wire :dfq_thread1
  wire :dfq_thread2
  wire :dfq_thread3
  wire :stwr_active_e
  wire :stdq_active_e
  wire :error_en, width: 4
  wire :ldd_vld_reset
  wire :ldd_vld_en
  wire :ldd_non_alt_space
  wire :ldd_oddrd_e
  wire :inv_active_e
  wire :dfq_st_vld
  wire :dfq_local_inv
  wire :dfq_byp_inv_vld
  wire :dfq_invwy_vld
  wire :local_pkt
  wire :dfq_byp_st_vld
  wire :dfq_vld_reset
  wire :dfq_vld_en
  wire :dfq_vld_entry_exists
  wire :cpx_st_ack_type
  wire :cpx_strm_st_ack_type
  wire :cpx_int_type
  wire :cpx_ld_type
  wire :cpx_ifill_type
  wire :cpx_evict_type
  wire :dfq_wptr_new_w_wrap, width: 6
  wire :dfq_rptr_new_w_wrap, width: 6
  wire :dfq_wptr_w_wrap, width: 6
  wire :dfq_ld_type
  wire :dfq_ifill_type
  wire :dfq_evict_type
  wire :dfq_st_ack_type
  wire :dfq_strm_st_ack_type
  wire :dfq_int_type
  wire :dfq_rptr_w_wrap, width: 6
  wire :imiss_dcd_b54, width: 4
  wire :cpu_sel, width: 4
  wire :fwdpkt_l2bnk_addr, width: 2
  wire :ld_l1hit_rd_m, width: 5
  wire :dfq_inv_data_b13to9, width: 5
  wire :dfq_inv_data_b7to2, width: 6
  wire :dfq_inv_data_b0
  wire :fwdpkt_vld
  wire :dfill_dcd_thrd, width: 4
  wire :error_rst, width: 4
  wire :dfq_ld_vld
  wire :dfq_byp_vld
  wire :reset
  wire :st_rd_advance
  wire :vld_dfq_pkt
  wire :dfq_vld_entry_exists_w
  wire :dfq_rdata_local_pkt
  wire :dfq_st_cmplt
  wire :cpx_fp_type
  wire :dfq_stall
  wire :dfq_stall_d1
  wire :cpx_error_type
  wire :dfq_error_type
  wire :cpx_fwd_req_ic
  wire :dfq_fwd_req_ic_type
  wire :dfq_rd_vld_d1
  wire :dbb_reset_l
  wire :clk
  wire :imiss0_inv_en
  wire :imiss1_inv_en
  wire :imiss2_inv_en
  wire :imiss3_inv_en
  wire :imiss0_set_index, width: 6
  wire :imiss1_set_index, width: 6
  wire :imiss2_set_index, width: 6
  wire :imiss3_set_index, width: 6
  wire :imiss_inv_set_index, width: 6
  wire :dcache_iob_rd
  wire :dcache_iob_rd_e
  wire :dcache_iob_rd_m
  wire :dcache_iob_rd_w
  wire :cpx_fwd_rq_type
  wire :cpx_fwd_rply_type
  wire :fwd_reply_vld
  wire :fwdpkt_vld_unmasked
  wire :fwdpkt_vld_unmasked_d1
  wire :fwd_unc_err
  wire :fwd_req_vld
  wire :fwd_rply_sz1_unc
  wire :icache_rd_done
  wire :icache_wr_done
  wire :lsu_tlu_cpx_vld_din_l
  wire :lsu_tlu_intpkt_din, width: 18
  wire :lsu_tlu_cpx_req_din_l, width: 4
  wire :lsu_tlu_cpx_vld_l
  wire :lsu_tlu_cpx_req_l, width: 4
  wire :dfq_byp_sel_tmp, width: 4
  wire :dtag_perror3
  wire :dtag_perror2
  wire :dtag_perror1
  wire :dtag_perror0
  wire :dcache_perror0
  wire :dcache_perror1
  wire :dcache_perror2
  wire :dcache_perror3
  wire :memref_e
  wire :lsu_ignore_fill
  wire :ldd_in_dfq_out_d1
  wire :l2fill_vld_e
  wire :l2fill_vld_m
  wire :ld_inst_vld_m
  wire :ldd_in_dfq_out_vld
  wire :dfq_local_pkt
  wire :strmack_cmplt1
  wire :strmack_cmplt2
  wire :strmack_cmplt3
  wire :strmack_cmplt1_d1
  wire :strmack_cmplt2_d1
  wire :strmack_cmplt3_d1
  wire :atm_st_cmplt
  wire :dfq_byp_cpuid, width: 3
  wire :dfq_rd_advance_buf1
  wire :dfq_wptr_minbuf, width: 5
  wire :ifill_pkt_fwd_done
  wire :ifill_pkt_fwd_done_d1
  wire :ifill_dinv_head_of_dfq_pend
  wire :inv_clear_d1
  wire :dfq_rd_advance_d1
  wire :dfq_int_type_d1
  wire :int_skid_c1
  wire :int_skid_c2
  wire :int_skid_stall
  wire :dfq_rd_advance_dup
  wire :local_flush
  wire :dfq_flsh_cmplt, width: 4
  wire :dfq_rptr_new_w_wrap_inc, width: 6
  wire :dfq_rptr_vld_w_d1
  wire :dfq_vld_entry_exists_d1
  wire :dfq_rptr_w_wrap_minbuf, width: 5
  wire :dfq_rptr_inc, width: 5
  wire :dfq_vld_entries, width: 6
  wire :cpxpkt_ifill_b4
  wire :perror_dcd_b54, width: 4
  wire :dva_snp_set_vld_e, width: 4
  wire :dva_snp_wy0_e, width: 2
  wire :dva_snp_wy1_e, width: 2
  wire :dva_snp_wy2_e, width: 2
  wire :dva_snp_wy3_e, width: 2
  wire :stack_type_dcfill_vld
  wire :stack_type_dcfill_vld_d1
  wire :lsu_dfq_byp_stack_adr_b54_d1, width: 2
  wire :lsu_dfq_byp_stack_wrway_d1, width: 2
  wire :derror_inv_vld
  wire :squash_ack
  wire :cpx_inv_vld, width: 8
  wire :cpu_sel_dcd, width: 8
  wire :cpx_iinv_vld, width: 8
  wire :cpx_spc_iinv_vld
  wire :rstff_si
  wire :imiss_inv0_q, width: 6
  wire :imiss_inv0_se
  wire :imiss_inv0_si, width: 6
  wire :imiss_inv1_q, width: 6
  wire :imiss_inv1_se
  wire :imiss_inv1_si, width: 6
  wire :imiss_inv2_q, width: 6
  wire :imiss_inv2_se
  wire :imiss_inv2_si, width: 6
  wire :imiss_inv3_q, width: 6
  wire :imiss_inv3_se
  wire :imiss_inv3_si, width: 6
  wire :dciob_rd_e_se
  wire :dciob_rd_e_si
  wire :dciob_rd_m_se
  wire :dciob_rd_m_si
  wire :dciob_rd_w_se
  wire :dciob_rd_w_si
  wire :fwdpkt_stgd1_se
  wire :fwdpkt_stgd1_si
  wire :fwdpkt_ff_din, width: 7
  wire :fwdpkt_ff_q, width: 7
  wire :fwdpkt_ff_se
  wire :fwdpkt_ff_si, width: 7
  wire :fpktunc_d1_se
  wire :fpktunc_d1_si
  wire :fpktv_d1_se
  wire :fpktv_d1_si
  wire :ifwd_d1_din, width: 2
  wire :ifwd_d1_q, width: 2
  wire :ifwd_d1_se
  wire :ifwd_d1_si, width: 2
  wire :lsu_tlu_stg_din, width: 23
  wire :lsu_tlu_stg_q, width: 23
  wire :lsu_tlu_stg_se
  wire :lsu_tlu_stg_si, width: 23
  wire :error_t0_din, width: 2
  wire :error_t0_rst
  wire :error_t0_en
  wire :error_t0_q, width: 2
  wire :error_t0_se
  wire :error_t0_si, width: 2
  wire :error_t1_din, width: 2
  wire :error_t1_rst
  wire :error_t1_en
  wire :error_t1_q, width: 2
  wire :error_t1_se
  wire :error_t1_si, width: 2
  wire :error_t2_din, width: 2
  wire :error_t2_rst
  wire :error_t2_en
  wire :error_t2_q, width: 2
  wire :error_t2_se
  wire :error_t2_si, width: 2
  wire :error_t3_din, width: 2
  wire :error_t3_rst
  wire :error_t3_en
  wire :error_t3_q, width: 2
  wire :error_t3_se
  wire :error_t3_si, width: 2
  wire :stge_ad_e_se
  wire :stge_ad_e_si
  wire :ldd_in_dfq_ff_se
  wire :ldd_in_dfq_ff_si
  wire :dfq_rd_m_q, width: 5
  wire :dfq_rd_m_se
  wire :dfq_rd_m_si, width: 5
  wire :stgd1_lrd_se
  wire :stgd1_lrd_si
  wire :l2fv_stgm_se
  wire :l2fv_stgm_si
  wire :lvld_stgm_se
  wire :lvld_stgm_si
  wire :ldd_stgm_se
  wire :ldd_stgm_si
  wire :strmackcnt_stg_din, width: 3
  wire :strmackcnt_stg_q, width: 3
  wire :strmackcnt_stg_se
  wire :strmackcnt_stg_si, width: 3
  wire :dfq_vld_din, width: 10
  wire :dfq_vld_q, width: 10
  wire :dfq_vld_se
  wire :dfq_vld_si, width: 10
  wire :dfq_inv_din, width: 12
  wire :dfq_inv_q, width: 12
  wire :dfq_inv_se
  wire :dfq_inv_si, width: 12
  wire :dfq_wptr_ff_q, width: 6
  wire :dfq_wptr_ff_se
  wire :dfq_wptr_ff_si, width: 6
  wire :UZfix_dfq_wptr_b0_minbuf_z
  wire :UZfix_dfq_wptr_b0_minbuf_a
  wire :UZfix_dfq_wptr_b1_minbuf_z
  wire :UZfix_dfq_wptr_b1_minbuf_a
  wire :UZfix_dfq_wptr_b2_minbuf_z
  wire :UZfix_dfq_wptr_b2_minbuf_a
  wire :UZfix_dfq_wptr_b3_minbuf_z
  wire :UZfix_dfq_wptr_b3_minbuf_a
  wire :UZfix_dfq_wptr_b4_minbuf_z
  wire :UZfix_dfq_wptr_b4_minbuf_a
  wire :UZsize_dfq_wptr_b0_buf2_z
  wire :UZsize_dfq_wptr_b0_buf2_a
  wire :UZsize_dfq_wptr_b1_buf2_z
  wire :UZsize_dfq_wptr_b1_buf2_a
  wire :UZsize_dfq_wptr_b2_buf2_z
  wire :UZsize_dfq_wptr_b2_buf2_a
  wire :UZsize_dfq_wptr_b3_buf2_z
  wire :UZsize_dfq_wptr_b3_buf2_a
  wire :UZsize_dfq_wptr_b4_buf2_z
  wire :UZsize_dfq_wptr_b4_buf2_a
  wire :ifill_pkt_fwd_done_ff_se
  wire :ifill_pkt_fwd_done_ff_si
  wire :invclr_d1_se
  wire :invclr_d1_si
  wire :rda_d1_se
  wire :rda_d1_si
  wire :itype_d1_se
  wire :itype_d1_si
  wire :iskid_c2_se
  wire :iskid_c2_si
  wire :flshcmplt_q, width: 4
  wire :flshcmplt_se
  wire :flshcmplt_si, width: 4
  wire :rvld_stgd1_new_se
  wire :rvld_stgd1_new_si
  wire :rvld_stgd1_se
  wire :rvld_stgd1_si
  wire :dfq_rptr_ff_q, width: 6
  wire :dfq_rptr_ff_se
  wire :dfq_rptr_ff_si, width: 6
  wire :UZfix_dfq_rptr_b0_z
  wire :UZfix_dfq_rptr_b0_a
  wire :UZfix_dfq_rptr_b1_z
  wire :UZfix_dfq_rptr_b1_a
  wire :UZfix_dfq_rptr_b2_z
  wire :UZfix_dfq_rptr_b2_a
  wire :UZfix_dfq_rptr_b3_z
  wire :UZfix_dfq_rptr_b3_a
  wire :UZfix_dfq_rptr_b4_z
  wire :UZfix_dfq_rptr_b4_a
  wire :dfqst_d1_se
  wire :dfqst_d1_si
  wire :dfq_by_wrway_ad54_ff_din, width: 5
  wire :dfq_by_wrway_ad54_ff_q, width: 5
  wire :dfq_by_wrway_ad54_ff_se
  wire :dfq_by_wrway_ad54_ff_si, width: 5
  wire :cpx_pkt_thrd_sel_0_0
  wire :cpx_pkt_thrd_sel_1_1
  wire :cpx_pkt_thrd_sel_2_2
  wire :cpx_pkt_thrd_sel_3_3
  wire :lsu_iobrdge_rply_data_sel_0_0
  wire :lsu_iobrdge_rply_data_sel_1_1
  wire :lsu_iobrdge_rply_data_sel_2_2
  wire :lsu_fwdpkt_dest_0_0
  wire :lsu_fwdpkt_dest_1_1
  wire :lsu_fwdpkt_dest_2_2
  wire :lsu_fwdpkt_dest_3_3
  wire :dfq_byp_sel_tmp_0_0
  wire :dfq_byp_sel_tmp_1_1
  wire :dfq_byp_sel_tmp_2_2
  wire :dfq_byp_sel_tmp_3_3
  wire :dfq_byp_sel_2_0, width: 3
  wire :dfq_byp_sel_3_3
  wire :dfill_dcd_thrd_0_0
  wire :dfill_dcd_thrd_1_1
  wire :dfill_dcd_thrd_2_2
  wire :dfill_dcd_thrd_3_3
  wire :error_en_0_0
  wire :error_en_1_1
  wire :error_en_2_2
  wire :error_en_3_3
  wire :lsu_spu_strm_ack_cmplt_0_0
  wire :lsu_spu_strm_ack_cmplt_1_1
  wire :dfq_flsh_cmplt_0_0
  wire :dfq_flsh_cmplt_1_1
  wire :dfq_flsh_cmplt_2_2
  wire :dfq_flsh_cmplt_3_3
  wire :imiss_dcd_b54_0_0
  wire :imiss_dcd_b54_1_1
  wire :imiss_dcd_b54_2_2
  wire :imiss_dcd_b54_3_3
  wire :perror_dcd_b54_0_0
  wire :perror_dcd_b54_1_1
  wire :perror_dcd_b54_2_2
  wire :perror_dcd_b54_3_3
  wire :dva_snp_set_vld_e_0_0
  wire :dva_snp_set_vld_e_1_1
  wire :dva_snp_set_vld_e_2_2
  wire :dva_snp_set_vld_e_3_3
  wire :dva_snp_bit_wr_en_e_0_0
  wire :dva_snp_bit_wr_en_e_1_1
  wire :dva_snp_bit_wr_en_e_2_2
  wire :dva_snp_bit_wr_en_e_3_3
  wire :dva_snp_bit_wr_en_e_4_4
  wire :dva_snp_bit_wr_en_e_5_5
  wire :dva_snp_bit_wr_en_e_6_6
  wire :dva_snp_bit_wr_en_e_7_7
  wire :dva_snp_bit_wr_en_e_8_8
  wire :dva_snp_bit_wr_en_e_9_9
  wire :dva_snp_bit_wr_en_e_10_10
  wire :dva_snp_bit_wr_en_e_11_11
  wire :dva_snp_bit_wr_en_e_12_12
  wire :dva_snp_bit_wr_en_e_13_13
  wire :dva_snp_bit_wr_en_e_14_14
  wire :dva_snp_bit_wr_en_e_15_15
  wire :lsu_st_ack_dq_stb_0_0
  wire :lsu_st_ack_dq_stb_1_1
  wire :lsu_st_ack_dq_stb_2_2
  wire :lsu_st_ack_dq_stb_3_3
  wire :lsu_cpx_rmo_st_ack_0_0
  wire :lsu_cpx_rmo_st_ack_1_1
  wire :lsu_cpx_rmo_st_ack_2_2
  wire :lsu_cpx_rmo_st_ack_3_3
  wire :cpu_sel_0_0
  wire :cpu_sel_1_1
  wire :cpu_sel_2_2
  wire :cpu_sel_3_3
  wire :lsu_tlu_l2_dmiss_0_0
  wire :lsu_tlu_l2_dmiss_1_1
  wire :lsu_tlu_l2_dmiss_2_2
  wire :lsu_tlu_l2_dmiss_3_3
  wire :cpx_inv_vld_0_0
  wire :cpx_inv_vld_1_1
  wire :cpx_inv_vld_2_2
  wire :cpx_inv_vld_3_3
  wire :cpx_inv_vld_4_4
  wire :cpx_inv_vld_5_5
  wire :cpx_inv_vld_6_6
  wire :cpx_inv_vld_7_7
  wire :cpu_sel_dcd_3_0, width: 4
  wire :cpu_sel_dcd_7_4, width: 4
  wire :cpx_iinv_vld_0_0
  wire :cpx_iinv_vld_1_1
  wire :cpx_iinv_vld_2_2
  wire :cpx_iinv_vld_3_3
  wire :cpx_iinv_vld_4_4
  wire :cpx_iinv_vld_5_5
  wire :cpx_iinv_vld_6_6
  wire :cpx_iinv_vld_7_7
  wire :lsu_cpx_thrdid_0_0
  wire :lsu_cpx_thrdid_1_1
  wire :lsu_cpx_thrdid_2_2
  wire :lsu_cpx_thrdid_3_3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :dbb_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :imiss_inv0, DffeS293, SIZE: 6
  port :ifu_pcx_pkt_b10t5 => [:imiss_inv0, :din]
  port :imiss0_inv_en => [:imiss_inv0, :en]
  port :clk => [:imiss_inv0, :clk]
  port [:imiss_inv0, :q] => :imiss_inv0_q
  port :imiss_inv0_se => [:imiss_inv0, :se]
  port :imiss_inv0_si => [:imiss_inv0, :si]

  instance :imiss_inv1, DffeS293, SIZE: 6
  port :ifu_pcx_pkt_b10t5 => [:imiss_inv1, :din]
  port :imiss1_inv_en => [:imiss_inv1, :en]
  port :clk => [:imiss_inv1, :clk]
  port [:imiss_inv1, :q] => :imiss_inv1_q
  port :imiss_inv1_se => [:imiss_inv1, :se]
  port :imiss_inv1_si => [:imiss_inv1, :si]

  instance :imiss_inv2, DffeS293, SIZE: 6
  port :ifu_pcx_pkt_b10t5 => [:imiss_inv2, :din]
  port :imiss2_inv_en => [:imiss_inv2, :en]
  port :clk => [:imiss_inv2, :clk]
  port [:imiss_inv2, :q] => :imiss_inv2_q
  port :imiss_inv2_se => [:imiss_inv2, :se]
  port :imiss_inv2_si => [:imiss_inv2, :si]

  instance :imiss_inv3, DffeS293, SIZE: 6
  port :ifu_pcx_pkt_b10t5 => [:imiss_inv3, :din]
  port :imiss3_inv_en => [:imiss_inv3, :en]
  port :clk => [:imiss_inv3, :clk]
  port [:imiss_inv3, :q] => :imiss_inv3_q
  port :imiss_inv3_se => [:imiss_inv3, :se]
  port :imiss_inv3_si => [:imiss_inv3, :si]

  instance :dciob_rd_e, DffS0, SIZE: 1
  port :dcache_iob_rd => [:dciob_rd_e, :din]
  port :clk => [:dciob_rd_e, :clk]
  port [:dciob_rd_e, :q] => :dcache_iob_rd_e
  port :dciob_rd_e_se => [:dciob_rd_e, :se]
  port :dciob_rd_e_si => [:dciob_rd_e, :si]

  instance :dciob_rd_m, DffS0, SIZE: 1
  port :dcache_iob_rd_e => [:dciob_rd_m, :din]
  port :clk => [:dciob_rd_m, :clk]
  port [:dciob_rd_m, :q] => :dcache_iob_rd_m
  port :dciob_rd_m_se => [:dciob_rd_m, :se]
  port :dciob_rd_m_si => [:dciob_rd_m, :si]

  instance :dciob_rd_w, DffS0, SIZE: 1
  port :dcache_iob_rd_m => [:dciob_rd_w, :din]
  port :clk => [:dciob_rd_w, :clk]
  port [:dciob_rd_w, :q] => :dcache_iob_rd_w
  port :dciob_rd_w_se => [:dciob_rd_w, :se]
  port :dciob_rd_w_si => [:dciob_rd_w, :si]

  instance :fwdpkt_stgd1, DffS0, SIZE: 1
  port :fwd_reply_vld => [:fwdpkt_stgd1, :din]
  port :clk => [:fwdpkt_stgd1, :clk]
  port [:fwdpkt_stgd1, :q] => :lsu_pcx_fwd_reply
  port :fwdpkt_stgd1_se => [:fwdpkt_stgd1, :se]
  port :fwdpkt_stgd1_si => [:fwdpkt_stgd1, :si]

  instance :fwdpkt_ff, DffreS106, SIZE: 7
  port :fwdpkt_ff_din => [:fwdpkt_ff, :din]
  port :fwdpkt_reset => [:fwdpkt_ff, :rst]
  port :cpx_fwd_pkt_en_cx => [:fwdpkt_ff, :en]
  port :clk => [:fwdpkt_ff, :clk]
  port [:fwdpkt_ff, :q] => :fwdpkt_ff_q
  port :fwdpkt_ff_se => [:fwdpkt_ff, :se]
  port :fwdpkt_ff_si => [:fwdpkt_ff, :si]

  instance :fpktunc_d1, DffS0, SIZE: 1
  port :fwd_rply_sz1_unc => [:fpktunc_d1, :din]
  port :clk => [:fpktunc_d1, :clk]
  port [:fpktunc_d1, :q] => :lsu_fwd_rply_sz1_unc
  port :fpktunc_d1_se => [:fpktunc_d1, :se]
  port :fpktunc_d1_si => [:fpktunc_d1, :si]

  instance :fpktv_d1, DffS0, SIZE: 1
  port :fwdpkt_vld_unmasked => [:fpktv_d1, :din]
  port :clk => [:fpktv_d1, :clk]
  port [:fpktv_d1, :q] => :fwdpkt_vld_unmasked_d1
  port :fpktv_d1_se => [:fpktv_d1, :se]
  port :fpktv_d1_si => [:fpktv_d1, :si]

  instance :ifwd_d1, DffS76, SIZE: 2
  port :ifwd_d1_din => [:ifwd_d1, :din]
  port :clk => [:ifwd_d1, :clk]
  port [:ifwd_d1, :q] => :ifwd_d1_q
  port :ifwd_d1_se => [:ifwd_d1, :se]
  port :ifwd_d1_si => [:ifwd_d1, :si]

  instance :lsu_tlu_stg, DffS130, SIZE: 23
  port :lsu_tlu_stg_din => [:lsu_tlu_stg, :din]
  port :clk => [:lsu_tlu_stg, :clk]
  port [:lsu_tlu_stg, :q] => :lsu_tlu_stg_q
  port :lsu_tlu_stg_se => [:lsu_tlu_stg, :se]
  port :lsu_tlu_stg_si => [:lsu_tlu_stg, :si]

  instance :error_t0, DffreS117, SIZE: 2
  port :error_t0_din => [:error_t0, :din]
  port :error_t0_rst => [:error_t0, :rst]
  port :error_t0_en => [:error_t0, :en]
  port :clk => [:error_t0, :clk]
  port [:error_t0, :q] => :error_t0_q
  port :error_t0_se => [:error_t0, :se]
  port :error_t0_si => [:error_t0, :si]

  instance :error_t1, DffreS117, SIZE: 2
  port :error_t1_din => [:error_t1, :din]
  port :error_t1_rst => [:error_t1, :rst]
  port :error_t1_en => [:error_t1, :en]
  port :clk => [:error_t1, :clk]
  port [:error_t1, :q] => :error_t1_q
  port :error_t1_se => [:error_t1, :se]
  port :error_t1_si => [:error_t1, :si]

  instance :error_t2, DffreS117, SIZE: 2
  port :error_t2_din => [:error_t2, :din]
  port :error_t2_rst => [:error_t2, :rst]
  port :error_t2_en => [:error_t2, :en]
  port :clk => [:error_t2, :clk]
  port [:error_t2, :q] => :error_t2_q
  port :error_t2_se => [:error_t2, :se]
  port :error_t2_si => [:error_t2, :si]

  instance :error_t3, DffreS117, SIZE: 2
  port :error_t3_din => [:error_t3, :din]
  port :error_t3_rst => [:error_t3, :rst]
  port :error_t3_en => [:error_t3, :en]
  port :clk => [:error_t3, :clk]
  port [:error_t3, :q] => :error_t3_q
  port :error_t3_se => [:error_t3, :se]
  port :error_t3_si => [:error_t3, :si]

  instance :stge_ad_e, DffS0, SIZE: 1
  port :ifu_lsu_memref_d => [:stge_ad_e, :din]
  port :clk => [:stge_ad_e, :clk]
  port [:stge_ad_e, :q] => :memref_e
  port :stge_ad_e_se => [:stge_ad_e, :se]
  port :stge_ad_e_si => [:stge_ad_e, :si]

  instance :ldd_in_dfq_ff, DffreS107, SIZE: 1
  port :lmq_ldd_vld => [:ldd_in_dfq_ff, :din]
  port :ldd_vld_reset => [:ldd_in_dfq_ff, :rst]
  port :ldd_vld_en => [:ldd_in_dfq_ff, :en]
  port :clk => [:ldd_in_dfq_ff, :clk]
  port [:ldd_in_dfq_ff, :q] => :ldd_in_dfq_out
  port :ldd_in_dfq_ff_se => [:ldd_in_dfq_ff, :se]
  port :ldd_in_dfq_ff_si => [:ldd_in_dfq_ff, :si]

  instance :dfq_rd_m, DffS101, SIZE: 5
  port :ifu_lsu_rd_e => [:dfq_rd_m, :din]
  port :clk => [:dfq_rd_m, :clk]
  port [:dfq_rd_m, :q] => :dfq_rd_m_q
  port :dfq_rd_m_se => [:dfq_rd_m, :se]
  port :dfq_rd_m_si => [:dfq_rd_m, :si]

  instance :stgd1_lrd, DffS0, SIZE: 1
  port :ldd_in_dfq_out => [:stgd1_lrd, :din]
  port :clk => [:stgd1_lrd, :clk]
  port [:stgd1_lrd, :q] => :ldd_in_dfq_out_d1
  port :stgd1_lrd_se => [:stgd1_lrd, :se]
  port :stgd1_lrd_si => [:stgd1_lrd, :si]

  instance :l2fv_stgm, DffS0, SIZE: 1
  port :l2fill_vld_e => [:l2fv_stgm, :din]
  port :clk => [:l2fv_stgm, :clk]
  port [:l2fv_stgm, :q] => :l2fill_vld_m
  port :l2fv_stgm_se => [:l2fv_stgm, :se]
  port :l2fv_stgm_si => [:l2fv_stgm, :si]

  instance :lvld_stgm, DffS0, SIZE: 1
  port :ld_inst_vld_e => [:lvld_stgm, :din]
  port :clk => [:lvld_stgm, :clk]
  port [:lvld_stgm, :q] => :ld_inst_vld_m
  port :lvld_stgm_se => [:lvld_stgm, :se]
  port :lvld_stgm_si => [:lvld_stgm, :si]

  instance :ldd_stgm, DffS0, SIZE: 1
  port :ldd_oddrd_e => [:ldd_stgm, :din]
  port :clk => [:ldd_stgm, :clk]
  port [:ldd_stgm, :q] => :lsu_byp_ldd_oddrd_m
  port :ldd_stgm_se => [:ldd_stgm, :se]
  port :ldd_stgm_si => [:ldd_stgm, :si]

  instance :strmackcnt_stg, DffS67, SIZE: 3
  port :strmackcnt_stg_din => [:strmackcnt_stg, :din]
  port :clk => [:strmackcnt_stg, :clk]
  port [:strmackcnt_stg, :q] => :strmackcnt_stg_q
  port :strmackcnt_stg_se => [:strmackcnt_stg, :se]
  port :strmackcnt_stg_si => [:strmackcnt_stg, :si]

  instance :dfq_vld, DffreS294, SIZE: 10
  port :dfq_vld_din => [:dfq_vld, :din]
  port :dfq_vld_reset => [:dfq_vld, :rst]
  port :dfq_vld_en => [:dfq_vld, :en]
  port :clk => [:dfq_vld, :clk]
  port [:dfq_vld, :q] => :dfq_vld_q
  port :dfq_vld_se => [:dfq_vld, :se]
  port :dfq_vld_si => [:dfq_vld, :si]

  instance :dfq_inv, DffeS141, SIZE: 12
  port :dfq_inv_din => [:dfq_inv, :din]
  port :dfq_vld_en => [:dfq_inv, :en]
  port :clk => [:dfq_inv, :clk]
  port [:dfq_inv, :q] => :dfq_inv_q
  port :dfq_inv_se => [:dfq_inv, :se]
  port :dfq_inv_si => [:dfq_inv, :si]

  instance :dfq_wptr_ff, DffreS295, SIZE: 6
  port :dfq_wptr_new_w_wrap => [:dfq_wptr_ff, :din]
  port :reset => [:dfq_wptr_ff, :rst]
  port :dfq_wr_en => [:dfq_wptr_ff, :en]
  port :clk => [:dfq_wptr_ff, :clk]
  port [:dfq_wptr_ff, :q] => :dfq_wptr_ff_q
  port :dfq_wptr_ff_se => [:dfq_wptr_ff, :se]
  port :dfq_wptr_ff_si => [:dfq_wptr_ff, :si]

  instance :UZfix_dfq_wptr_b0_minbuf, BwU1Minbuf5x
  port [:UZfix_dfq_wptr_b0_minbuf, :z] => :UZfix_dfq_wptr_b0_minbuf_z
  port :UZfix_dfq_wptr_b0_minbuf_a => [:UZfix_dfq_wptr_b0_minbuf, :a]

  instance :UZfix_dfq_wptr_b1_minbuf, BwU1Minbuf5x
  port [:UZfix_dfq_wptr_b1_minbuf, :z] => :UZfix_dfq_wptr_b1_minbuf_z
  port :UZfix_dfq_wptr_b1_minbuf_a => [:UZfix_dfq_wptr_b1_minbuf, :a]

  instance :UZfix_dfq_wptr_b2_minbuf, BwU1Minbuf5x
  port [:UZfix_dfq_wptr_b2_minbuf, :z] => :UZfix_dfq_wptr_b2_minbuf_z
  port :UZfix_dfq_wptr_b2_minbuf_a => [:UZfix_dfq_wptr_b2_minbuf, :a]

  instance :UZfix_dfq_wptr_b3_minbuf, BwU1Minbuf5x
  port [:UZfix_dfq_wptr_b3_minbuf, :z] => :UZfix_dfq_wptr_b3_minbuf_z
  port :UZfix_dfq_wptr_b3_minbuf_a => [:UZfix_dfq_wptr_b3_minbuf, :a]

  instance :UZfix_dfq_wptr_b4_minbuf, BwU1Minbuf5x
  port [:UZfix_dfq_wptr_b4_minbuf, :z] => :UZfix_dfq_wptr_b4_minbuf_z
  port :UZfix_dfq_wptr_b4_minbuf_a => [:UZfix_dfq_wptr_b4_minbuf, :a]

  instance :UZsize_dfq_wptr_b0_buf2, BwU1Buf10x
  port [:UZsize_dfq_wptr_b0_buf2, :z] => :UZsize_dfq_wptr_b0_buf2_z
  port :UZsize_dfq_wptr_b0_buf2_a => [:UZsize_dfq_wptr_b0_buf2, :a]

  instance :UZsize_dfq_wptr_b1_buf2, BwU1Buf10x
  port [:UZsize_dfq_wptr_b1_buf2, :z] => :UZsize_dfq_wptr_b1_buf2_z
  port :UZsize_dfq_wptr_b1_buf2_a => [:UZsize_dfq_wptr_b1_buf2, :a]

  instance :UZsize_dfq_wptr_b2_buf2, BwU1Buf10x
  port [:UZsize_dfq_wptr_b2_buf2, :z] => :UZsize_dfq_wptr_b2_buf2_z
  port :UZsize_dfq_wptr_b2_buf2_a => [:UZsize_dfq_wptr_b2_buf2, :a]

  instance :UZsize_dfq_wptr_b3_buf2, BwU1Buf10x
  port [:UZsize_dfq_wptr_b3_buf2, :z] => :UZsize_dfq_wptr_b3_buf2_z
  port :UZsize_dfq_wptr_b3_buf2_a => [:UZsize_dfq_wptr_b3_buf2, :a]

  instance :UZsize_dfq_wptr_b4_buf2, BwU1Buf10x
  port [:UZsize_dfq_wptr_b4_buf2, :z] => :UZsize_dfq_wptr_b4_buf2_z
  port :UZsize_dfq_wptr_b4_buf2_a => [:UZsize_dfq_wptr_b4_buf2, :a]

  instance :ifill_pkt_fwd_done_ff, DffS0, SIZE: 1
  port :ifill_pkt_fwd_done => [:ifill_pkt_fwd_done_ff, :din]
  port :clk => [:ifill_pkt_fwd_done_ff, :clk]
  port [:ifill_pkt_fwd_done_ff, :q] => :ifill_pkt_fwd_done_d1
  port :ifill_pkt_fwd_done_ff_se => [:ifill_pkt_fwd_done_ff, :se]
  port :ifill_pkt_fwd_done_ff_si => [:ifill_pkt_fwd_done_ff, :si]

  instance :invclr_d1, DffS0, SIZE: 1
  port :ifu_lsu_inv_clear => [:invclr_d1, :din]
  port :clk => [:invclr_d1, :clk]
  port [:invclr_d1, :q] => :inv_clear_d1
  port :invclr_d1_se => [:invclr_d1, :se]
  port :invclr_d1_si => [:invclr_d1, :si]

  instance :rda_d1, DffS0, SIZE: 1
  port :dfq_rd_advance => [:rda_d1, :din]
  port :clk => [:rda_d1, :clk]
  port [:rda_d1, :q] => :dfq_rd_advance_d1
  port :rda_d1_se => [:rda_d1, :se]
  port :rda_d1_si => [:rda_d1, :si]

  instance :itype_d1, DffS0, SIZE: 1
  port :dfq_int_type => [:itype_d1, :din]
  port :clk => [:itype_d1, :clk]
  port [:itype_d1, :q] => :dfq_int_type_d1
  port :itype_d1_se => [:itype_d1, :se]
  port :itype_d1_si => [:itype_d1, :si]

  instance :iskid_c2, DffS0, SIZE: 1
  port :int_skid_c1 => [:iskid_c2, :din]
  port :clk => [:iskid_c2, :clk]
  port [:iskid_c2, :q] => :int_skid_c2
  port :iskid_c2_se => [:iskid_c2, :se]
  port :iskid_c2_si => [:iskid_c2, :si]

  instance :UZsize_dfq_rd_advance_buf1, BwU1Buf30x
  port [:UZsize_dfq_rd_advance_buf1, :z] => :dfq_rd_advance_buf1
  port :dfq_rd_advance => [:UZsize_dfq_rd_advance_buf1, :a]

  instance :flshcmplt, DffS73, SIZE: 4
  port :dfq_flsh_cmplt => [:flshcmplt, :din]
  port :clk => [:flshcmplt, :clk]
  port [:flshcmplt, :q] => :flshcmplt_q
  port :flshcmplt_se => [:flshcmplt, :se]
  port :flshcmplt_si => [:flshcmplt, :si]

  instance :rvld_stgd1_new, DffS0, SIZE: 1
  port :dfq_vld_entry_exists => [:rvld_stgd1_new, :din]
  port :clk => [:rvld_stgd1_new, :clk]
  port [:rvld_stgd1_new, :q] => :dfq_vld_entry_exists_d1
  port :rvld_stgd1_new_se => [:rvld_stgd1_new, :se]
  port :rvld_stgd1_new_si => [:rvld_stgd1_new, :si]

  instance :rvld_stgd1, DffS0, SIZE: 1
  port :dfq_rptr_vld => [:rvld_stgd1, :din]
  port :clk => [:rvld_stgd1, :clk]
  port [:rvld_stgd1, :q] => :dfq_rptr_vld_w_d1
  port :rvld_stgd1_se => [:rvld_stgd1, :se]
  port :rvld_stgd1_si => [:rvld_stgd1, :si]

  instance :dfq_rptr_ff, DffreS295, SIZE: 6
  port :dfq_rptr_new_w_wrap => [:dfq_rptr_ff, :din]
  port :reset => [:dfq_rptr_ff, :rst]
  port :dfq_rd_advance => [:dfq_rptr_ff, :en]
  port :clk => [:dfq_rptr_ff, :clk]
  port [:dfq_rptr_ff, :q] => :dfq_rptr_ff_q
  port :dfq_rptr_ff_se => [:dfq_rptr_ff, :se]
  port :dfq_rptr_ff_si => [:dfq_rptr_ff, :si]

  instance :UZfix_dfq_rptr_b0, BwU1Minbuf5x
  port [:UZfix_dfq_rptr_b0, :z] => :UZfix_dfq_rptr_b0_z
  port :UZfix_dfq_rptr_b0_a => [:UZfix_dfq_rptr_b0, :a]

  instance :UZfix_dfq_rptr_b1, BwU1Minbuf5x
  port [:UZfix_dfq_rptr_b1, :z] => :UZfix_dfq_rptr_b1_z
  port :UZfix_dfq_rptr_b1_a => [:UZfix_dfq_rptr_b1, :a]

  instance :UZfix_dfq_rptr_b2, BwU1Minbuf5x
  port [:UZfix_dfq_rptr_b2, :z] => :UZfix_dfq_rptr_b2_z
  port :UZfix_dfq_rptr_b2_a => [:UZfix_dfq_rptr_b2, :a]

  instance :UZfix_dfq_rptr_b3, BwU1Minbuf5x
  port [:UZfix_dfq_rptr_b3, :z] => :UZfix_dfq_rptr_b3_z
  port :UZfix_dfq_rptr_b3_a => [:UZfix_dfq_rptr_b3, :a]

  instance :UZfix_dfq_rptr_b4, BwU1Minbuf5x
  port [:UZfix_dfq_rptr_b4, :z] => :UZfix_dfq_rptr_b4_z
  port :UZfix_dfq_rptr_b4_a => [:UZfix_dfq_rptr_b4, :a]

  instance :dfqst_d1, DffS0, SIZE: 1
  port :dfq_stall => [:dfqst_d1, :din]
  port :clk => [:dfqst_d1, :clk]
  port [:dfqst_d1, :q] => :dfq_stall_d1
  port :dfqst_d1_se => [:dfqst_d1, :se]
  port :dfqst_d1_si => [:dfqst_d1, :si]

  instance :dfq_by_wrway_ad54_ff, DffeS155, SIZE: 5
  port :dfq_by_wrway_ad54_ff_din => [:dfq_by_wrway_ad54_ff, :din]
  port :dfq_vld_en => [:dfq_by_wrway_ad54_ff, :en]
  port :clk => [:dfq_by_wrway_ad54_ff, :clk]
  port [:dfq_by_wrway_ad54_ff, :q] => :dfq_by_wrway_ad54_ff_q
  port :dfq_by_wrway_ad54_ff_se => [:dfq_by_wrway_ad54_ff, :se]
  port :dfq_by_wrway_ad54_ff_si => [:dfq_by_wrway_ad54_ff, :si]

  behavior do
    reset <= (~dbb_reset_l)
    clk <= rclk
    lsu_dfq_vld_entry_w <= dfq_vld_entry_exists_w
    imiss0_inv_en <= (((ifu_pcx_pkt_b51 & (~ifu_pcx_pkt_b41t40[1])) & (~ifu_pcx_pkt_b41t40[0])) & lsu_imiss_pcx_rq_sel_d1)
    imiss1_inv_en <= (((ifu_pcx_pkt_b51 & (~ifu_pcx_pkt_b41t40[1])) & ifu_pcx_pkt_b41t40[0]) & lsu_imiss_pcx_rq_sel_d1)
    imiss2_inv_en <= (((ifu_pcx_pkt_b51 & ifu_pcx_pkt_b41t40[1]) & (~ifu_pcx_pkt_b41t40[0])) & lsu_imiss_pcx_rq_sel_d1)
    imiss3_inv_en <= (((ifu_pcx_pkt_b51 & ifu_pcx_pkt_b41t40[1]) & ifu_pcx_pkt_b41t40[0]) & lsu_imiss_pcx_rq_sel_d1)
    _imiss_inv_set_index_1 = mux(cpx_pkt_thrd_sel_2_2, imiss2_set_index, mux(cpx_pkt_thrd_sel_3_3, imiss3_set_index, lit(0, width: 6)))
    imiss_inv_set_index <= mux(cpx_pkt_thrd_sel_0_0, imiss0_set_index, mux(cpx_pkt_thrd_sel_1_1, imiss1_set_index, _imiss_inv_set_index_1))
    cpx_reverse_req <= cpx_spc_data_cx_b130
    dcache_iob_rd <= (lsu_iobrdge_tap_rq_type[3] & lsu_iobrdge_fwd_pkt_vld)
    lsu_dcache_iob_rd_w <= dcache_iob_rd_w
    _cpx_fwd_rq_type_2 = ((cpx_spc_data_cx_b144to140[3] & (~cpx_spc_data_cx_b144to140[2])) & cpx_spc_data_cx_b144to140[1])
    cpx_fwd_rq_type <= (_cpx_fwd_rq_type_2 & (~cpx_spc_data_cx_b144to140[0]))
    cpx_fwd_rply_type <= (_cpx_fwd_rq_type_2 & cpx_spc_data_cx_b144to140[0])
    cpx_fwd_req <= ((cpx_spc_data_cx_b144to140[4] & (~cpx_reverse_req)) & cpx_fwd_rq_type)
    cpx_fwd_req_ic <= (((cpx_spc_data_cx_b144to140[4] & cpx_fwd_rq_type) & cpx_reverse_req) & cpx_spc_data_cx_b103)
    cpx_fwd_pkt_en_cx <= (cpx_fwd_req | cpx_fwd_reply)
    cpx_fwd_reply <= (cpx_spc_data_cx_b144to140[4] & (cpx_fwd_rply_type | (cpx_fwd_rq_type & cpx_reverse_req)))
    fwdpkt_reset <= (reset | lsu_fwdpkt_pcx_rq_sel)
    fwd_rply_sz1_unc <= mux(fwd_reply_vld, fwd_unc_err, lit(1, width: 1))
    lsu_iobrdge_fwd_pkt_vld <= ((fwdpkt_vld_unmasked & (~fwdpkt_vld_unmasked_d1)) & cpx_reverse_req_d1)
    _fwdpkt_vld_3 = (((fwdpkt_vld_unmasked & lsu_iobrdge_tap_rq_type[3]) & cpx_reverse_req_d1) & (~(((dcache_iob_rd | dcache_iob_rd_e) | dcache_iob_rd_m) | dcache_iob_rd_w)))
    _fwdpkt_vld_4 = ((fwdpkt_vld_unmasked & (~(reduce_or(lsu_iobrdge_tap_rq_type[4..3]) & cpx_reverse_req_d1))) | _fwdpkt_vld_3)
    _fwdpkt_vld_5 = (((fwdpkt_vld_unmasked & lsu_iobrdge_tap_rq_type[4]) & cpx_reverse_req_d1) & (icache_rd_done | icache_wr_done))
    fwdpkt_vld <= (_fwdpkt_vld_4 | _fwdpkt_vld_5)
    lsu_fwdpkt_vld <= fwdpkt_vld
    lsu_tlu_cpx_vld_din_l <= (~((dfq_int_type & (~lsu_dfq_rdata_flush_bit)) & dfq_rd_advance))
    lsu_tlu_intpkt_din <= lsu_dfq_rdata_b17_b0
    lsu_tlu_cpx_req_din_l <= (~lsu_dfq_rdata_rq_type)
    lsu_tlu_cpx_vld <= (~lsu_tlu_cpx_vld_l)
    lsu_tlu_cpx_req <= (~lsu_tlu_cpx_req_l)
    ld_sec_active <= lit(0, width: 1)
    dfq_thread0 <= ((~dfq_tid[1]) & (~dfq_tid[0]))
    dfq_thread1 <= ((~dfq_tid[1]) & dfq_tid[0])
    dfq_thread2 <= (dfq_tid[1] & (~dfq_tid[0]))
    dfq_thread3 <= (dfq_tid[1] & dfq_tid[0])
    lsu_dfill_dcd_thrd <= dfill_dcd_thrd
    _lsu_cpx_ld_dtag_perror_e_6 = mux((dfq_byp_sel_tmp_1_1 & (~rst_tri_en)), dtag_perror1, mux((dfq_byp_sel_tmp_2_2 & (~rst_tri_en)), dtag_perror2, (dfq_byp_sel_3_3 & dtag_perror3)))
    lsu_cpx_ld_dtag_perror_e <= mux((dfq_byp_sel_tmp_0_0 & (~rst_tri_en)), dtag_perror0, _lsu_cpx_ld_dtag_perror_e_6)
    _lsu_cpx_ld_dcache_perror_e_7 = mux((dfq_byp_sel_tmp_1_1 & (~rst_tri_en)), dcache_perror1, mux((dfq_byp_sel_tmp_2_2 & (~rst_tri_en)), dcache_perror2, (dfq_byp_sel_3_3 & dcache_perror3)))
    lsu_cpx_ld_dcache_perror_e <= mux((dfq_byp_sel_tmp_0_0 & (~rst_tri_en)), dcache_perror0, _lsu_cpx_ld_dcache_perror_e_7)
    ldd_vld_reset <= (reset | (dcfill_active_e & ldd_in_dfq_out))
    ldd_vld_en <= ((lmq_ldd_vld & (~lsu_cpx_pkt_prefetch)) & dcfill_active_e)
    lsu_fldd_vld_en <= (((lmq_ldd_vld & (~lsu_cpx_pkt_prefetch)) & lsu_l2fill_fpld_e) & dcfill_active_e)
    lsu_ignore_fill <= (((dfq_ld_vld & lmq_ldd_vld) & (~ldd_in_dfq_out)) & dcfill_active_e)
    ldd_in_dfq_out_vld <= (ldd_in_dfq_out_d1 & l2fill_vld_m)
    lsu_exu_rd_m <= mux(ld_inst_vld_m, ld_l1hit_rd_m, mux(ldd_in_dfq_out_vld, cat(lmq_ld_rd1[4..1], (~lmq_ld_rd1[0])), lmq_ld_rd1))
    lsu_dfill_data_sel_hi <= ((~lmq_ld_addr_b3) ^ (ldd_in_dfq_out & (~ldd_non_alt_space)))
    ldd_non_alt_space <= (lsu_byp_misc_sz_e[1] & (~lsu_byp_misc_sz_e[0]))
    ldd_oddrd_e <= (ldd_in_dfq_out & ldd_non_alt_space)
    strmack_cmplt1 <= ((cpx_strm_st_ack_type & (~(dfq_wr_en | lsu_cpx_spc_inv_vld))) & (const_cpuid == cpx_spc_data_cx_b120to118))
    strmack_cmplt2 <= (((lsu_dfq_byp_type[1] & dfq_rd_advance) & (~lsu_dfq_byp_cpx_inv)) & local_pkt)
    strmack_cmplt3 <= (((lsu_cpx_pkt_strm_ack & inv_active_e) & dfq_inv_vld) & dfq_local_pkt)
    inv_active_e <= dfq_inv_vld
    stwr_active_e <= ((((dfq_st_vld & dfq_local_inv) & (~memref_e)) & (~lsu_cpx_pkt_atm_st_cmplt)) & (~lsu_cpx_pkt_binit_st))
    stdq_active_e <= (dfq_st_vld & ((~dfq_local_inv) | (dfq_local_inv & (~memref_e))))
    dfq_st_cmplt <= (stdq_active_e | (inv_active_e & dfq_st_vld))
    atm_st_cmplt <= (dfq_st_cmplt & lsu_cpx_pkt_atm_st_cmplt)
    lsu_atm_st_cmplt_e <= atm_st_cmplt
    dcfill_active_e <= (dfq_ld_vld & (~memref_e))
    lsu_dcfill_active_e <= (dcfill_active_e & (~lsu_ignore_fill))
    dva_svld_e <= ((inv_active_e | (dfq_st_vld & lsu_cpx_pkt_perror_dinv)) | ((dfq_local_inv & dfq_st_vld) & lsu_cpx_pkt_atomic))
    l2fill_vld_e <= (dcfill_active_e & (~lsu_cpx_pkt_prefetch))
    lsu_l2fill_vld <= dcfill_active_e
    dfq_byp_ld_vld <= lsu_dfq_byp_type[5]
    _dfq_byp_inv_vld_8 = (((lsu_dfq_byp_type[3] | (lsu_dfq_byp_type[2] & (~local_pkt))) | lsu_dfq_byp_type[1]) | ((lsu_dfq_byp_type[2] & local_pkt) & lsu_dfq_byp_binit_st))
    dfq_byp_inv_vld <= ((lsu_dfq_byp_type[4] & dfq_invwy_vld) | (_dfq_byp_inv_vld_8 & lsu_dfq_byp_cpx_inv))
    dfq_byp_cpuid <= mux(dfq_rd_vld_d1, lsu_dfq_rdata_cpuid, cpx_spc_data_cx_b120to118)
    local_pkt <= reduce_and((~(const_cpuid ^ dfq_byp_cpuid)))
    dfq_rdata_local_pkt <= reduce_and((~(const_cpuid ^ lsu_dfq_rdata_cpuid)))
    dfq_byp_st_vld <= (lsu_dfq_byp_type[2] & local_pkt)
    dfq_byp_vld <= (((dfq_byp_ld_vld | dfq_byp_inv_vld) | dfq_byp_st_vld) & (dfq_rd_vld_d1 | ((~dfq_rd_vld_d1) & (~dfq_wr_en))))
    dfq_vld_reset <= ((reset | (dcfill_active_e & (~(dfq_vld_en | (lsu_ignore_fill & (~lsu_cpx_pkt_prefetch)))))) | ((inv_active_e | stdq_active_e) & (~dfq_vld_en)))
    dfq_vld_en <= (dfq_byp_vld & (dfq_rd_advance_buf1 | ((cpx_spc_data_cx_b144to140[4] & vld_dfq_pkt) & (~dfq_wr_en))))
    dfq_byp_ff_en <= ((~dfq_byp_full) | (dfq_byp_full & ((dcfill_active_e & (~lsu_ignore_fill)) | (inv_active_e | stdq_active_e))))
    lsu_dfq_byp_ff_en <= (sehold | dfq_byp_ff_en)
    lsu_dfq_ld_vld <= dfq_ld_vld
    lsu_dfq_ldst_vld <= (lsu_qdp2_dfq_ld_vld | lsu_qdp2_dfq_st_vld)
    _vld_dfq_pkt_9 = (((((cpx_int_type | cpx_ld_type) | cpx_ifill_type) | cpx_evict_type) | cpx_st_ack_type) | cpx_strm_st_ack_type)
    vld_dfq_pkt <= ((_vld_dfq_pkt_9 | cpx_error_type) | cpx_fwd_req_ic)
    _dfq_wr_en_10 = (((cpx_st_ack_type | (vld_dfq_pkt & (dfq_vld_entry_exists_w | dfq_rptr_vld_d1))) | cpx_int_type) | ((cpx_error_type | cpx_fwd_req_ic) & ifu_lsu_ibuf_busy))
    _dfq_wr_en_11 = (((cpx_ld_type & (~dfq_byp_ff_en)) | ((cpx_ld_type & cpx_spc_data_cx_b133) & ifu_lsu_ibuf_busy)) | (cpx_ifill_type & ifu_lsu_ibuf_busy))
    _dfq_wr_en_12 = (((cpx_evict_type | cpx_st_ack_type) | cpx_strm_st_ack_type) & (ifu_lsu_ibuf_busy | (~dfq_byp_ff_en)))
    _dfq_wr_en_13 = ((_dfq_wr_en_11 | ((cpx_ifill_type & cpx_spc_data_cx_b133) & (~dfq_byp_ff_en))) | _dfq_wr_en_12)
    dfq_wr_en <= (_dfq_wr_en_10 | _dfq_wr_en_13)
    dfq_wptr_new_w_wrap <= (dfq_wptr_w_wrap + cat(lit(0, width: 5), dfq_wr_en)).resize(6)
    dfq_wptr_vld <= cpx_spc_data_cx_b144to140[4]
    dfq_vld_entry_exists <= (dfq_rptr_new_w_wrap != dfq_wptr_w_wrap)
    dfq_vld_entry_exists_w <= (dfq_rptr_w_wrap != dfq_wptr_w_wrap)
    ifill_dinv_head_of_dfq_pend <= ((lsu_dfq_rdata_type[4] & lsu_dfq_rdata_invwy_vld) & (~dfq_byp_ff_en))
    _lsu_ifill_pkt_vld_14 = ((dfq_rptr_vld_d1 & (~(lsu_dfq_rdata_st_ack_type & lsu_dfq_rdata_stack_dcfill_vld))) & (~ifill_dinv_head_of_dfq_pend))
    _lsu_ifill_pkt_vld_15 = (((~dfq_rptr_vld_d1) & cpx_spc_data_cx_b144to140[4]) & (~((dfq_wr_en | cpx_fwd_rply_type) | cpx_fp_type)))
    lsu_ifill_pkt_vld <= ((_lsu_ifill_pkt_vld_14 & (~ifill_pkt_fwd_done_d1)) | _lsu_ifill_pkt_vld_15)
    _ifill_pkt_fwd_done_16 = (((dfq_rptr_vld_d1 & (~ifu_lsu_ibuf_busy)) & (~ifill_dinv_head_of_dfq_pend)) | ifill_pkt_fwd_done_d1)
    ifill_pkt_fwd_done <= ((~reset) & (_ifill_pkt_fwd_done_16 & (~dfq_rd_advance)))
    dfq_ld_type <= lsu_dfq_rdata_type[5]
    dfq_ifill_type <= lsu_dfq_rdata_type[4]
    dfq_evict_type <= lsu_dfq_rdata_type[3]
    dfq_st_ack_type <= lsu_dfq_rdata_type[2]
    dfq_strm_st_ack_type <= lsu_dfq_rdata_type[1]
    dfq_int_type <= lsu_dfq_rdata_type[0]
    dfq_error_type <= (lsu_dfq_rdata_rq_type == lit(12, width: 4))
    dfq_fwd_req_ic_type <= ((lsu_dfq_rdata_rq_type == lit(10, width: 4)) & lsu_dfq_rdata_b103)
    dfq_invwy_vld <= lsu_dfq_byp_invwy_vld
    _st_rd_advance_17 = (((dfq_st_ack_type & dfq_rdata_local_pkt) & lsu_dfq_rdata_stack_iinv_vld) & (~ifu_lsu_ibuf_busy))
    st_rd_advance <= ((((dfq_st_ack_type & dfq_rdata_local_pkt) & (~lsu_dfq_rdata_stack_iinv_vld)) & dfq_byp_ff_en) | (_st_rd_advance_17 & dfq_byp_ff_en))
    int_skid_c1 <= ((dfq_int_type_d1 & dfq_rd_advance_d1) & (~inv_clear_d1))
    int_skid_stall <= (int_skid_c1 | int_skid_c2)
    _dfq_rd_advance_18 = ((st_rd_advance | ((dfq_ld_type & (~lsu_dfq_rdata_invwy_vld)) & dfq_byp_ff_en)) | ((dfq_ld_type & lsu_dfq_rdata_invwy_vld) & (dfq_byp_ff_en & (~ifu_lsu_ibuf_busy))))
    _dfq_rd_advance_19 = ((_dfq_rd_advance_18 | ((dfq_ifill_type & (~lsu_dfq_rdata_invwy_vld)) & (~ifu_lsu_ibuf_busy))) | ((dfq_ifill_type & lsu_dfq_rdata_invwy_vld) & (dfq_byp_ff_en & (~ifu_lsu_ibuf_busy))))
    _dfq_rd_advance_20 = (((dfq_evict_type | (dfq_st_ack_type & (~dfq_rdata_local_pkt))) | dfq_strm_st_ack_type) & (dfq_byp_ff_en & (~ifu_lsu_ibuf_busy)))
    _dfq_rd_advance_21 = ((dfq_byp_ff_en & (~ifu_lsu_ibuf_busy)) & ((inv_clear_d1 & (~dfq_rd_advance_d1)) | dfq_stall_d1))
    _dfq_rd_advance_22 = (((_dfq_rd_advance_19 | _dfq_rd_advance_20) | (dfq_int_type & _dfq_rd_advance_21)) | ((dfq_error_type | dfq_fwd_req_ic_type) & (~ifu_lsu_ibuf_busy)))
    dfq_rd_advance <= ((_dfq_rd_advance_22 & dfq_rptr_vld_d1) & (~reset))
    dfq_rd_advance_dup <= dfq_rd_advance
    local_flush <= (((lsu_dfq_byp_type[0] & lsu_dfq_byp_flush) & local_pkt) & dfq_rd_advance)
    dfq_rptr_new_w_wrap_inc <= (dfq_rptr_w_wrap + lit(1, width: 6)).resize(6)
    dfq_rptr_new_w_wrap <= mux(dfq_rd_advance, dfq_rptr_new_w_wrap_inc, dfq_rptr_w_wrap)
    dfq_rptr_vld <= dfq_vld_entry_exists_w
    dfq_rptr_vld_d1 <= (dfq_rptr_vld_w_d1 & dfq_vld_entry_exists_d1)
    dfq_rd_vld_d1 <= dfq_rptr_vld_d1
    lsu_dfq_rd_vld_d1 <= (sehold | dfq_rptr_vld_d1)
    dfq_rptr_inc <= (dfq_rptr_w_wrap[4..0] + lit(1, width: 5)).resize(5)
    dfq_rptr <= mux(dfq_rd_advance_dup, dfq_rptr_inc, dfq_rptr_w_wrap_minbuf)
    dfq_vld_entries <= (dfq_wptr_w_wrap - dfq_rptr_w_wrap)
    dfq_stall <= dfq_vld_entries.uge(lit(4, width: 6))
    lsu_ifu_stallreq <= ((dfq_stall | int_skid_stall) | lsu_tlbop_force_swo)
    dva_snp_addr_e <= mux(lsu_cpx_pkt_ifill_type, imiss_inv_set_index[5..1], lsu_cpx_pkt_inv_pa)
    cpxpkt_ifill_b4 <= (lsu_cpx_pkt_atm_st_cmplt & lsu_cpx_pkt_ifill_type)
    stack_type_dcfill_vld <= (((lsu_dfq_byp_type[2] & local_pkt) & lsu_dfq_byp_cpx_inv) & (~(lsu_dfq_byp_atm | lsu_dfq_byp_binit_st)))
    dva_snp_wy0_e <= mux(lsu_cpx_pkt_ifill_type, lsu_cpx_pkt_invwy, mux(stack_type_dcfill_vld_d1, lsu_dfq_byp_stack_wrway_d1, dfq_inv_data_b7to2[1..0]))
    dva_snp_wy1_e <= mux(lsu_cpx_pkt_ifill_type, lsu_cpx_pkt_invwy, mux(stack_type_dcfill_vld_d1, lsu_dfq_byp_stack_wrway_d1, dfq_inv_data_b7to2[4..3]))
    dva_snp_wy2_e <= mux(lsu_cpx_pkt_ifill_type, lsu_cpx_pkt_invwy, mux(stack_type_dcfill_vld_d1, lsu_dfq_byp_stack_wrway_d1, dfq_inv_data_b13to9[1..0]))
    dva_snp_wy3_e <= mux(lsu_cpx_pkt_ifill_type, lsu_cpx_pkt_invwy, mux(stack_type_dcfill_vld_d1, lsu_dfq_byp_stack_wrway_d1, dfq_inv_data_b13to9[4..3]))
    derror_inv_vld <= (dfq_st_vld & lsu_cpx_pkt_perror_dinv)
    lsu_st_wr_dcache <= stwr_active_e
    lsu_cpxpkt_type_dcd_cx <= cat(
      cpx_ld_type, cpx_ifill_type, cpx_evict_type, cpx_st_ack_type, cpx_strm_st_ack_type,
      cpx_int_type
    )
    _cpx_ld_type_23 = (((~cpx_spc_data_cx_b144to140[3]) & (~cpx_spc_data_cx_b144to140[2])) & (~cpx_spc_data_cx_b144to140[1]))
    cpx_ld_type <= (cpx_spc_data_cx_b144to140[4] & (_cpx_ld_type_23 & (~cpx_spc_data_cx_b144to140[0])))
    cpx_ifill_type <= (cpx_spc_data_cx_b144to140[4] & (_cpx_ld_type_23 & cpx_spc_data_cx_b144to140[0]))
    _cpx_evict_type_24 = (((~cpx_spc_data_cx_b144to140[3]) & (~cpx_spc_data_cx_b144to140[2])) & cpx_spc_data_cx_b144to140[1])
    cpx_evict_type <= (cpx_spc_data_cx_b144to140[4] & (_cpx_evict_type_24 & cpx_spc_data_cx_b144to140[0]))
    _cpx_st_ack_type_25 = (((~cpx_spc_data_cx_b144to140[3]) & cpx_spc_data_cx_b144to140[2]) & (~cpx_spc_data_cx_b144to140[1]))
    cpx_st_ack_type <= (cpx_spc_data_cx_b144to140[4] & (_cpx_st_ack_type_25 & (~cpx_spc_data_cx_b144to140[0])))
    _cpx_strm_st_ack_type_26 = (((~cpx_spc_data_cx_b144to140[3]) & cpx_spc_data_cx_b144to140[2]) & cpx_spc_data_cx_b144to140[1])
    cpx_strm_st_ack_type <= (cpx_spc_data_cx_b144to140[4] & (_cpx_strm_st_ack_type_26 & (~cpx_spc_data_cx_b144to140[0])))
    cpx_int_type <= (cpx_spc_data_cx_b144to140[4] & (_cpx_strm_st_ack_type_26 & cpx_spc_data_cx_b144to140[0]))
    _cpx_fp_type_27 = ((cpx_spc_data_cx_b144to140[3] & (~cpx_spc_data_cx_b144to140[2])) & (~cpx_spc_data_cx_b144to140[1]))
    cpx_fp_type <= (cpx_spc_data_cx_b144to140[4] & (_cpx_fp_type_27 & (~cpx_spc_data_cx_b144to140[0])))
    _cpx_error_type_28 = ((cpx_spc_data_cx_b144to140[3] & cpx_spc_data_cx_b144to140[2]) & (~cpx_spc_data_cx_b144to140[1]))
    cpx_error_type <= (cpx_spc_data_cx_b144to140[4] & (_cpx_error_type_28 & (~cpx_spc_data_cx_b144to140[0])))
    lsu_cpu_dcd_sel <= cat(cpu_sel, cpu_sel)
    lsu_cpu_uhlf_sel <= const_cpuid[2]
    cpx_local_st_ack_type <= (cpx_st_ack_type & (const_cpuid == cpx_spc_data_cx_b120to118))
    squash_ack <= (cpx_spc_data_cx_b125 | reduce_or(cpx_spc_data_cx_b124to123))
    cpx_st_ack_tid0 <= (((cpx_local_st_ack_type & (~squash_ack)) & (~cpx_spc_data_cx_b135to134[1])) & (~cpx_spc_data_cx_b135to134[0]))
    cpx_st_ack_tid1 <= (((cpx_local_st_ack_type & (~squash_ack)) & (~cpx_spc_data_cx_b135to134[1])) & cpx_spc_data_cx_b135to134[0])
    cpx_st_ack_tid2 <= (((cpx_local_st_ack_type & (~squash_ack)) & cpx_spc_data_cx_b135to134[1]) & (~cpx_spc_data_cx_b135to134[0]))
    cpx_st_ack_tid3 <= (((cpx_local_st_ack_type & (~squash_ack)) & cpx_spc_data_cx_b135to134[1]) & cpx_spc_data_cx_b135to134[0])
    lsu_cpx_spc_inv_vld <= reduce_or((cpx_inv_vld & cpu_sel_dcd))
    cpx_spc_iinv_vld <= reduce_or(((cpx_iinv_vld | cpx_spc_data_cx_b124to123[1].replicate(8)) & cpu_sel_dcd))
    lsu_cpx_stack_icfill_vld <= ((cpx_local_st_ack_type & cpx_spc_iinv_vld) | ((~cpx_local_st_ack_type) & cpx_spc_data_cx_b128))
    lsu_cpx_stack_dcfill_vld <= ((cpx_local_st_ack_type & (~(cpx_spc_data_cx_b129 | cpx_spc_data_cx_b125))) & lsu_cpx_spc_inv_vld)
    lsu_cpx_stack_dcfill_vld_b130 <= (lsu_cpx_stack_dcfill_vld | ((~cpx_st_ack_type) & cpx_spc_data_cx_b130))
    rstff_si <= lit(0, width: 1)
    imiss0_set_index <= imiss_inv0_q
    imiss_inv0_se <= lit(0, width: 1)
    imiss_inv0_si <= lit(0, width: 6)
    imiss1_set_index <= imiss_inv1_q
    imiss_inv1_se <= lit(0, width: 1)
    imiss_inv1_si <= lit(0, width: 6)
    imiss2_set_index <= imiss_inv2_q
    imiss_inv2_se <= lit(0, width: 1)
    imiss_inv2_si <= lit(0, width: 6)
    imiss3_set_index <= imiss_inv3_q
    imiss_inv3_se <= lit(0, width: 1)
    imiss_inv3_si <= lit(0, width: 6)
    dciob_rd_e_se <= lit(0, width: 1)
    dciob_rd_e_si <= lit(0, width: 1)
    dciob_rd_m_se <= lit(0, width: 1)
    dciob_rd_m_si <= lit(0, width: 1)
    dciob_rd_w_se <= lit(0, width: 1)
    dciob_rd_w_si <= lit(0, width: 1)
    fwdpkt_stgd1_se <= lit(0, width: 1)
    fwdpkt_stgd1_si <= lit(0, width: 1)
    fwdpkt_ff_din <= cat(
      cpx_fwd_pkt_en_cx, cpx_fwd_req, cpx_fwd_reply, cpx_spc_data_cx_b138, cpx_spc_data_cx_b71to70,
      cpx_reverse_req
    )
    cpx_reverse_req_d1 <= fwdpkt_ff_q[0]
    fwdpkt_l2bnk_addr <= fwdpkt_ff_q[2..1]
    fwd_unc_err <= fwdpkt_ff_q[3]
    fwd_reply_vld <= fwdpkt_ff_q[4]
    fwd_req_vld <= fwdpkt_ff_q[5]
    fwdpkt_vld_unmasked <= fwdpkt_ff_q[6]
    fwdpkt_ff_se <= lit(0, width: 1)
    fwdpkt_ff_si <= lit(0, width: 7)
    fpktunc_d1_se <= lit(0, width: 1)
    fpktunc_d1_si <= lit(0, width: 1)
    fpktv_d1_se <= lit(0, width: 1)
    fpktv_d1_si <= lit(0, width: 1)
    ifwd_d1_din <= cat(ifu_lsu_fwd_data_vld, ifu_lsu_fwd_wr_ack)
    icache_wr_done <= ifwd_d1_q[0]
    icache_rd_done <= ifwd_d1_q[1]
    ifwd_d1_se <= lit(0, width: 1)
    ifwd_d1_si <= lit(0, width: 2)
    lsu_tlu_stg_din <= cat(lsu_tlu_cpx_vld_din_l, lsu_tlu_intpkt_din, lsu_tlu_cpx_req_din_l)
    lsu_tlu_cpx_req_l <= lsu_tlu_stg_q[3..0]
    lsu_tlu_intpkt <= lsu_tlu_stg_q[21..4]
    lsu_tlu_cpx_vld_l <= lsu_tlu_stg_q[22]
    lsu_tlu_stg_se <= lit(0, width: 1)
    lsu_tlu_stg_si <= lit(0, width: 23)
    error_t0_din <= cat(lsu_dcache_tag_perror_g, lsu_dcache_data_perror_g)
    error_t0_rst <= reset
    error_t0_en <= error_en_0_0
    dcache_perror0 <= error_t0_q[0]
    dtag_perror0 <= error_t0_q[1]
    error_t0_se <= lit(0, width: 1)
    error_t0_si <= lit(0, width: 2)
    error_t1_din <= cat(lsu_dcache_tag_perror_g, lsu_dcache_data_perror_g)
    error_t1_rst <= reset
    error_t1_en <= error_en_1_1
    dcache_perror1 <= error_t1_q[0]
    dtag_perror1 <= error_t1_q[1]
    error_t1_se <= lit(0, width: 1)
    error_t1_si <= lit(0, width: 2)
    error_t2_din <= cat(lsu_dcache_tag_perror_g, lsu_dcache_data_perror_g)
    error_t2_rst <= reset
    error_t2_en <= error_en_2_2
    dcache_perror2 <= error_t2_q[0]
    dtag_perror2 <= error_t2_q[1]
    error_t2_se <= lit(0, width: 1)
    error_t2_si <= lit(0, width: 2)
    error_t3_din <= cat(lsu_dcache_tag_perror_g, lsu_dcache_data_perror_g)
    error_t3_rst <= reset
    error_t3_en <= error_en_3_3
    dcache_perror3 <= error_t3_q[0]
    dtag_perror3 <= error_t3_q[1]
    error_t3_se <= lit(0, width: 1)
    error_t3_si <= lit(0, width: 2)
    stge_ad_e_se <= lit(0, width: 1)
    stge_ad_e_si <= lit(0, width: 1)
    ldd_in_dfq_ff_se <= lit(0, width: 1)
    ldd_in_dfq_ff_si <= lit(0, width: 1)
    ld_l1hit_rd_m <= dfq_rd_m_q
    dfq_rd_m_se <= lit(0, width: 1)
    dfq_rd_m_si <= lit(0, width: 5)
    stgd1_lrd_se <= lit(0, width: 1)
    stgd1_lrd_si <= lit(0, width: 1)
    l2fv_stgm_se <= lit(0, width: 1)
    l2fv_stgm_si <= lit(0, width: 1)
    lvld_stgm_se <= lit(0, width: 1)
    lvld_stgm_si <= lit(0, width: 1)
    ldd_stgm_se <= lit(0, width: 1)
    ldd_stgm_si <= lit(0, width: 1)
    strmackcnt_stg_din <= cat(strmack_cmplt3, strmack_cmplt2, strmack_cmplt1)
    strmack_cmplt1_d1 <= strmackcnt_stg_q[0]
    strmack_cmplt2_d1 <= strmackcnt_stg_q[1]
    strmack_cmplt3_d1 <= strmackcnt_stg_q[2]
    strmackcnt_stg_se <= lit(0, width: 1)
    strmackcnt_stg_si <= lit(0, width: 3)
    dfq_vld_din <= cat(
      local_pkt, dfq_byp_st_vld, dfq_byp_vld, dfq_byp_vld, dfq_byp_ld_vld, dfq_byp_inv_vld,
      dfq_byp_st_vld, lsu_dfq_byp_cpx_inv, dfq_byp_ld_vld, dfq_byp_st_vld
    )
    lsu_qdp2_dfq_st_vld <= dfq_vld_q[0]
    lsu_qdp2_dfq_ld_vld <= dfq_vld_q[1]
    dfq_local_inv <= dfq_vld_q[2]
    dfq_st_vld <= dfq_vld_q[3]
    dfq_inv_vld <= dfq_vld_q[4]
    dfq_ld_vld <= dfq_vld_q[5]
    dfq_byp_full <= dfq_vld_q[6]
    lsu_dfq_vld <= dfq_vld_q[7]
    lsu_dfq_st_vld <= dfq_vld_q[8]
    dfq_local_pkt <= dfq_vld_q[9]
    dfq_vld_se <= lit(0, width: 1)
    dfq_vld_si <= lit(0, width: 10)
    dfq_inv_din <= cat(lsu_cpu_inv_data_b13to9, lsu_cpu_inv_data_b7to2, lsu_cpu_inv_data_b0)
    dfq_inv_data_b0 <= dfq_inv_q[0]
    dfq_inv_data_b7to2 <= dfq_inv_q[6..1]
    dfq_inv_data_b13to9 <= dfq_inv_q[11..7]
    dfq_inv_se <= lit(0, width: 1)
    dfq_inv_si <= lit(0, width: 12)
    dfq_wptr_w_wrap <= dfq_wptr_ff_q
    dfq_wptr_ff_se <= lit(0, width: 1)
    dfq_wptr_ff_si <= lit(0, width: 6)
    self.UZfix_dfq_wptr_b0_minbuf_a <= dfq_wptr_w_wrap[0]
    self.UZfix_dfq_wptr_b1_minbuf_a <= dfq_wptr_w_wrap[1]
    self.UZfix_dfq_wptr_b2_minbuf_a <= dfq_wptr_w_wrap[2]
    self.UZfix_dfq_wptr_b3_minbuf_a <= dfq_wptr_w_wrap[3]
    self.UZfix_dfq_wptr_b4_minbuf_a <= dfq_wptr_w_wrap[4]
    self.UZsize_dfq_wptr_b0_buf2_a <= self.UZfix_dfq_wptr_b0_minbuf_z
    self.UZsize_dfq_wptr_b1_buf2_a <= self.UZfix_dfq_wptr_b1_minbuf_z
    self.UZsize_dfq_wptr_b2_buf2_a <= self.UZfix_dfq_wptr_b2_minbuf_z
    self.UZsize_dfq_wptr_b3_buf2_a <= self.UZfix_dfq_wptr_b3_minbuf_z
    self.UZsize_dfq_wptr_b4_buf2_a <= self.UZfix_dfq_wptr_b4_minbuf_z
    ifill_pkt_fwd_done_ff_se <= lit(0, width: 1)
    ifill_pkt_fwd_done_ff_si <= lit(0, width: 1)
    invclr_d1_se <= lit(0, width: 1)
    invclr_d1_si <= lit(0, width: 1)
    rda_d1_se <= lit(0, width: 1)
    rda_d1_si <= lit(0, width: 1)
    itype_d1_se <= lit(0, width: 1)
    itype_d1_si <= lit(0, width: 1)
    iskid_c2_se <= lit(0, width: 1)
    iskid_c2_si <= lit(0, width: 1)
    lsu_dfq_flsh_cmplt <= flshcmplt_q
    flshcmplt_se <= lit(0, width: 1)
    flshcmplt_si <= lit(0, width: 4)
    rvld_stgd1_new_se <= lit(0, width: 1)
    rvld_stgd1_new_si <= lit(0, width: 1)
    rvld_stgd1_se <= lit(0, width: 1)
    rvld_stgd1_si <= lit(0, width: 1)
    dfq_rptr_w_wrap <= dfq_rptr_ff_q
    dfq_rptr_ff_se <= lit(0, width: 1)
    dfq_rptr_ff_si <= lit(0, width: 6)
    self.UZfix_dfq_rptr_b0_a <= dfq_rptr_w_wrap[0]
    self.UZfix_dfq_rptr_b1_a <= dfq_rptr_w_wrap[1]
    self.UZfix_dfq_rptr_b2_a <= dfq_rptr_w_wrap[2]
    self.UZfix_dfq_rptr_b3_a <= dfq_rptr_w_wrap[3]
    self.UZfix_dfq_rptr_b4_a <= dfq_rptr_w_wrap[4]
    dfqst_d1_se <= lit(0, width: 1)
    dfqst_d1_si <= lit(0, width: 1)
    dfq_by_wrway_ad54_ff_din <= cat(stack_type_dcfill_vld, lsu_dfq_byp_stack_adr_b54, lsu_dfq_byp_stack_wrway)
    lsu_dfq_byp_stack_wrway_d1 <= dfq_by_wrway_ad54_ff_q[1..0]
    lsu_dfq_byp_stack_adr_b54_d1 <= dfq_by_wrway_ad54_ff_q[3..2]
    stack_type_dcfill_vld_d1 <= dfq_by_wrway_ad54_ff_q[4]
    dfq_by_wrway_ad54_ff_se <= lit(0, width: 1)
    dfq_by_wrway_ad54_ff_si <= lit(0, width: 5)
    cpx_pkt_thrd_sel_0_0 <= ((~lsu_cpx_pkt_tid[1]) & (~lsu_cpx_pkt_tid[0]))
    cpx_pkt_thrd_sel_1_1 <= ((~lsu_cpx_pkt_tid[1]) & lsu_cpx_pkt_tid[0])
    cpx_pkt_thrd_sel_2_2 <= (lsu_cpx_pkt_tid[1] & (~lsu_cpx_pkt_tid[0]))
    cpx_pkt_thrd_sel_3_3 <= (lsu_cpx_pkt_tid[1] & lsu_cpx_pkt_tid[0])
    cpx_pkt_thrd_sel <= cat(cpx_pkt_thrd_sel_3_3, cpx_pkt_thrd_sel_2_2, cpx_pkt_thrd_sel_1_1, cpx_pkt_thrd_sel_0_0)
    lsu_iobrdge_rply_data_sel_0_0 <= (reduce_or(lsu_iobrdge_tap_rq_type[2..0]) & cpx_reverse_req_d1)
    lsu_iobrdge_rply_data_sel_1_1 <= ((reduce_or(lsu_iobrdge_tap_rq_type[4..3]) & (~reduce_or(lsu_iobrdge_tap_rq_type[2..0]))) & cpx_reverse_req_d1)
    lsu_iobrdge_rply_data_sel_2_2 <= (~reduce_or(cat(lsu_iobrdge_rply_data_sel_1_1, lsu_iobrdge_rply_data_sel_0_0)))
    lsu_iobrdge_rply_data_sel <= cat(
      lsu_iobrdge_rply_data_sel_2_2, lsu_iobrdge_rply_data_sel_1_1, lsu_iobrdge_rply_data_sel_0_0
    )
    lsu_fwdpkt_dest_0_0 <= ((fwd_req_vld & (~fwdpkt_l2bnk_addr[1])) & (~fwdpkt_l2bnk_addr[0]))
    lsu_fwdpkt_dest_1_1 <= ((fwd_req_vld & (~fwdpkt_l2bnk_addr[1])) & fwdpkt_l2bnk_addr[0])
    lsu_fwdpkt_dest_2_2 <= ((fwd_req_vld & fwdpkt_l2bnk_addr[1]) & (~fwdpkt_l2bnk_addr[0]))
    lsu_fwdpkt_dest_3_3 <= ((fwd_req_vld & fwdpkt_l2bnk_addr[1]) & fwdpkt_l2bnk_addr[0])
    lsu_fwdpkt_dest <= cat(
      fwd_reply_vld, lsu_fwdpkt_dest_3_3, lsu_fwdpkt_dest_2_2, lsu_fwdpkt_dest_1_1,
      lsu_fwdpkt_dest_0_0
    )
    dfq_byp_sel_tmp_0_0 <= ((dfq_thread0 & dcfill_active_e) & (~lsu_cpx_pkt_prefetch))
    dfq_byp_sel_tmp_1_1 <= ((dfq_thread1 & dcfill_active_e) & (~lsu_cpx_pkt_prefetch))
    dfq_byp_sel_tmp_2_2 <= ((dfq_thread2 & dcfill_active_e) & (~lsu_cpx_pkt_prefetch))
    dfq_byp_sel_tmp_3_3 <= ((dfq_thread3 & dcfill_active_e) & (~lsu_cpx_pkt_prefetch))
    dfq_byp_sel_tmp <= cat(dfq_byp_sel_tmp_3_3, dfq_byp_sel_tmp_2_2, dfq_byp_sel_tmp_1_1, dfq_byp_sel_tmp_0_0)
    dfq_byp_sel_2_0 <= (cat(dfq_byp_sel_tmp_2_2, dfq_byp_sel_tmp_1_1, dfq_byp_sel_tmp_0_0) & (~rst_tri_en).replicate(3))
    dfq_byp_sel_3_3 <= (dfq_byp_sel_tmp_3_3 | rst_tri_en)
    dfq_byp_sel <= cat(dfq_byp_sel_3_3, dfq_byp_sel_2_0)
    dfill_dcd_thrd_0_0 <= ((dfq_byp_sel_tmp_0_0 & (~rst_tri_en)) | (dfq_thread0 & stdq_active_e))
    dfill_dcd_thrd_1_1 <= ((dfq_byp_sel_tmp_1_1 & (~rst_tri_en)) | (dfq_thread1 & stdq_active_e))
    dfill_dcd_thrd_2_2 <= ((dfq_byp_sel_tmp_2_2 & (~rst_tri_en)) | (dfq_thread2 & stdq_active_e))
    dfill_dcd_thrd_3_3 <= (dfq_byp_sel_3_3 | (dfq_thread3 & stdq_active_e))
    dfill_dcd_thrd <= cat(dfill_dcd_thrd_3_3, dfill_dcd_thrd_2_2, dfill_dcd_thrd_1_1, dfill_dcd_thrd_0_0)
    error_en_0_0 <= lsu_ld_inst_vld_g[0]
    error_en_1_1 <= lsu_ld_inst_vld_g[1]
    error_en_2_2 <= lsu_ld_inst_vld_g[2]
    error_en_3_3 <= lsu_ld_inst_vld_g[3]
    error_en <= cat(error_en_3_3, error_en_2_2, error_en_1_1, error_en_0_0)
    error_rst <= cat(reset, reset, reset, reset)
    _lsu_spu_strm_ack_cmplt_0_0_29 = ((((~strmack_cmplt1_d1) & (~strmack_cmplt2_d1)) & strmack_cmplt3_d1) | (((~strmack_cmplt1_d1) & strmack_cmplt2_d1) & (~strmack_cmplt3_d1)))
    _lsu_spu_strm_ack_cmplt_0_0_30 = (_lsu_spu_strm_ack_cmplt_0_0_29 | ((strmack_cmplt1_d1 & strmack_cmplt2_d1) & strmack_cmplt3_d1))
    lsu_spu_strm_ack_cmplt_0_0 <= (_lsu_spu_strm_ack_cmplt_0_0_30 | ((strmack_cmplt1_d1 & (~strmack_cmplt2_d1)) & (~strmack_cmplt3_d1)))
    lsu_spu_strm_ack_cmplt_1_1 <= (((strmack_cmplt1_d1 & strmack_cmplt2_d1) | (strmack_cmplt2_d1 & strmack_cmplt3_d1)) | (strmack_cmplt1_d1 & strmack_cmplt3_d1))
    lsu_spu_strm_ack_cmplt <= cat(lsu_spu_strm_ack_cmplt_1_1, lsu_spu_strm_ack_cmplt_0_0)
    dfq_flsh_cmplt_0_0 <= ((local_flush & (~lsu_dfq_byp_tid[1])) & (~lsu_dfq_byp_tid[0]))
    dfq_flsh_cmplt_1_1 <= ((local_flush & (~lsu_dfq_byp_tid[1])) & lsu_dfq_byp_tid[0])
    dfq_flsh_cmplt_2_2 <= ((local_flush & lsu_dfq_byp_tid[1]) & (~lsu_dfq_byp_tid[0]))
    dfq_flsh_cmplt_3_3 <= ((local_flush & lsu_dfq_byp_tid[1]) & lsu_dfq_byp_tid[0])
    dfq_flsh_cmplt <= cat(dfq_flsh_cmplt_3_3, dfq_flsh_cmplt_2_2, dfq_flsh_cmplt_1_1, dfq_flsh_cmplt_0_0)
    imiss_dcd_b54_0_0 <= ((~imiss_inv_set_index[0]) & (~cpxpkt_ifill_b4))
    imiss_dcd_b54_1_1 <= ((~imiss_inv_set_index[0]) & cpxpkt_ifill_b4)
    imiss_dcd_b54_2_2 <= (imiss_inv_set_index[0] & (~cpxpkt_ifill_b4))
    imiss_dcd_b54_3_3 <= (imiss_inv_set_index[0] & cpxpkt_ifill_b4)
    imiss_dcd_b54 <= cat(imiss_dcd_b54_3_3, imiss_dcd_b54_2_2, imiss_dcd_b54_1_1, imiss_dcd_b54_0_0)
    perror_dcd_b54_0_0 <= ((~lsu_cpx_pkt_perror_set[1]) & (~lsu_cpx_pkt_perror_set[0]))
    perror_dcd_b54_1_1 <= ((~lsu_cpx_pkt_perror_set[1]) & lsu_cpx_pkt_perror_set[0])
    perror_dcd_b54_2_2 <= (lsu_cpx_pkt_perror_set[1] & (~lsu_cpx_pkt_perror_set[0]))
    perror_dcd_b54_3_3 <= (lsu_cpx_pkt_perror_set[1] & lsu_cpx_pkt_perror_set[0])
    perror_dcd_b54 <= cat(perror_dcd_b54_3_3, perror_dcd_b54_2_2, perror_dcd_b54_1_1, perror_dcd_b54_0_0)
    _dva_snp_set_vld_e_0_0_31 = mux(stack_type_dcfill_vld_d1, (lsu_dfq_byp_stack_adr_b54_d1 == lit(0, width: 2)), dfq_inv_data_b0)
    dva_snp_set_vld_e_0_0 <= mux(lsu_cpx_pkt_ifill_type, imiss_dcd_b54_0_0, mux(lsu_cpx_pkt_perror_dinv, perror_dcd_b54_0_0, _dva_snp_set_vld_e_0_0_31))
    _dva_snp_set_vld_e_1_1_32 = mux(stack_type_dcfill_vld_d1, (lsu_dfq_byp_stack_adr_b54_d1 == lit(1, width: 2)), dfq_inv_data_b7to2[2])
    dva_snp_set_vld_e_1_1 <= mux(lsu_cpx_pkt_ifill_type, imiss_dcd_b54_1_1, mux(lsu_cpx_pkt_perror_dinv, perror_dcd_b54_1_1, _dva_snp_set_vld_e_1_1_32))
    _dva_snp_set_vld_e_2_2_33 = mux(stack_type_dcfill_vld_d1, (lsu_dfq_byp_stack_adr_b54_d1 == lit(2, width: 2)), dfq_inv_data_b7to2[5])
    dva_snp_set_vld_e_2_2 <= mux(lsu_cpx_pkt_ifill_type, imiss_dcd_b54_2_2, mux(lsu_cpx_pkt_perror_dinv, perror_dcd_b54_2_2, _dva_snp_set_vld_e_2_2_33))
    _dva_snp_set_vld_e_3_3_34 = mux(stack_type_dcfill_vld_d1, (lsu_dfq_byp_stack_adr_b54_d1 == lit(3, width: 2)), dfq_inv_data_b13to9[2])
    dva_snp_set_vld_e_3_3 <= mux(lsu_cpx_pkt_ifill_type, imiss_dcd_b54_3_3, mux(lsu_cpx_pkt_perror_dinv, perror_dcd_b54_3_3, _dva_snp_set_vld_e_3_3_34))
    dva_snp_set_vld_e <= cat(dva_snp_set_vld_e_3_3, dva_snp_set_vld_e_2_2, dva_snp_set_vld_e_1_1, dva_snp_set_vld_e_0_0)
    dva_snp_bit_wr_en_e_0_0 <= (dva_snp_set_vld_e_0_0 & (((~dva_snp_wy0_e[1]) & (~dva_snp_wy0_e[0])) | derror_inv_vld))
    dva_snp_bit_wr_en_e_1_1 <= (dva_snp_set_vld_e_0_0 & (((~dva_snp_wy0_e[1]) & dva_snp_wy0_e[0]) | derror_inv_vld))
    dva_snp_bit_wr_en_e_2_2 <= (dva_snp_set_vld_e_0_0 & ((dva_snp_wy0_e[1] & (~dva_snp_wy0_e[0])) | derror_inv_vld))
    dva_snp_bit_wr_en_e_3_3 <= (dva_snp_set_vld_e_0_0 & ((dva_snp_wy0_e[1] & dva_snp_wy0_e[0]) | derror_inv_vld))
    dva_snp_bit_wr_en_e_4_4 <= (dva_snp_set_vld_e_1_1 & (((~dva_snp_wy1_e[1]) & (~dva_snp_wy1_e[0])) | derror_inv_vld))
    dva_snp_bit_wr_en_e_5_5 <= (dva_snp_set_vld_e_1_1 & (((~dva_snp_wy1_e[1]) & dva_snp_wy1_e[0]) | derror_inv_vld))
    dva_snp_bit_wr_en_e_6_6 <= (dva_snp_set_vld_e_1_1 & ((dva_snp_wy1_e[1] & (~dva_snp_wy1_e[0])) | derror_inv_vld))
    dva_snp_bit_wr_en_e_7_7 <= (dva_snp_set_vld_e_1_1 & ((dva_snp_wy1_e[1] & dva_snp_wy1_e[0]) | derror_inv_vld))
    dva_snp_bit_wr_en_e_8_8 <= (dva_snp_set_vld_e_2_2 & (((~dva_snp_wy2_e[1]) & (~dva_snp_wy2_e[0])) | derror_inv_vld))
    dva_snp_bit_wr_en_e_9_9 <= (dva_snp_set_vld_e_2_2 & (((~dva_snp_wy2_e[1]) & dva_snp_wy2_e[0]) | derror_inv_vld))
    dva_snp_bit_wr_en_e_10_10 <= (dva_snp_set_vld_e_2_2 & ((dva_snp_wy2_e[1] & (~dva_snp_wy2_e[0])) | derror_inv_vld))
    dva_snp_bit_wr_en_e_11_11 <= (dva_snp_set_vld_e_2_2 & ((dva_snp_wy2_e[1] & dva_snp_wy2_e[0]) | derror_inv_vld))
    dva_snp_bit_wr_en_e_12_12 <= (dva_snp_set_vld_e_3_3 & (((~dva_snp_wy3_e[1]) & (~dva_snp_wy3_e[0])) | derror_inv_vld))
    dva_snp_bit_wr_en_e_13_13 <= (dva_snp_set_vld_e_3_3 & (((~dva_snp_wy3_e[1]) & dva_snp_wy3_e[0]) | derror_inv_vld))
    dva_snp_bit_wr_en_e_14_14 <= (dva_snp_set_vld_e_3_3 & ((dva_snp_wy3_e[1] & (~dva_snp_wy3_e[0])) | derror_inv_vld))
    dva_snp_bit_wr_en_e_15_15 <= (dva_snp_set_vld_e_3_3 & ((dva_snp_wy3_e[1] & dva_snp_wy3_e[0]) | derror_inv_vld))
    dva_snp_bit_wr_en_e <= cat(
      dva_snp_bit_wr_en_e_15_15, dva_snp_bit_wr_en_e_14_14, dva_snp_bit_wr_en_e_13_13,
      dva_snp_bit_wr_en_e_12_12, dva_snp_bit_wr_en_e_11_11, dva_snp_bit_wr_en_e_10_10,
      dva_snp_bit_wr_en_e_9_9, dva_snp_bit_wr_en_e_8_8, dva_snp_bit_wr_en_e_7_7,
      dva_snp_bit_wr_en_e_6_6, dva_snp_bit_wr_en_e_5_5, dva_snp_bit_wr_en_e_4_4,
      dva_snp_bit_wr_en_e_3_3, dva_snp_bit_wr_en_e_2_2, dva_snp_bit_wr_en_e_1_1,
      dva_snp_bit_wr_en_e_0_0
    )
    lsu_st_ack_dq_stb_0_0 <= ((cpx_pkt_thrd_sel_0_0 & dfq_st_cmplt) & (~((lsu_cpx_pkt_perror_dinv | lsu_cpx_pkt_perror_iinv) | lsu_cpx_pkt_binit_st)))
    lsu_st_ack_dq_stb_1_1 <= ((cpx_pkt_thrd_sel_1_1 & dfq_st_cmplt) & (~((lsu_cpx_pkt_perror_dinv | lsu_cpx_pkt_perror_iinv) | lsu_cpx_pkt_binit_st)))
    lsu_st_ack_dq_stb_2_2 <= ((cpx_pkt_thrd_sel_2_2 & dfq_st_cmplt) & (~((lsu_cpx_pkt_perror_dinv | lsu_cpx_pkt_perror_iinv) | lsu_cpx_pkt_binit_st)))
    lsu_st_ack_dq_stb_3_3 <= ((cpx_pkt_thrd_sel_3_3 & dfq_st_cmplt) & (~((lsu_cpx_pkt_perror_dinv | lsu_cpx_pkt_perror_iinv) | lsu_cpx_pkt_binit_st)))
    lsu_st_ack_dq_stb <= cat(lsu_st_ack_dq_stb_3_3, lsu_st_ack_dq_stb_2_2, lsu_st_ack_dq_stb_1_1, lsu_st_ack_dq_stb_0_0)
    lsu_cpx_rmo_st_ack_0_0 <= ((cpx_pkt_thrd_sel_0_0 & dfq_st_cmplt) & lsu_cpx_pkt_binit_st)
    lsu_cpx_rmo_st_ack_1_1 <= ((cpx_pkt_thrd_sel_1_1 & dfq_st_cmplt) & lsu_cpx_pkt_binit_st)
    lsu_cpx_rmo_st_ack_2_2 <= ((cpx_pkt_thrd_sel_2_2 & dfq_st_cmplt) & lsu_cpx_pkt_binit_st)
    lsu_cpx_rmo_st_ack_3_3 <= ((cpx_pkt_thrd_sel_3_3 & dfq_st_cmplt) & lsu_cpx_pkt_binit_st)
    lsu_cpx_rmo_st_ack <= cat(
      lsu_cpx_rmo_st_ack_3_3, lsu_cpx_rmo_st_ack_2_2, lsu_cpx_rmo_st_ack_1_1, lsu_cpx_rmo_st_ack_0_0
    )
    cpu_sel_0_0 <= ((~const_cpuid[1]) & (~const_cpuid[0]))
    cpu_sel_1_1 <= ((~const_cpuid[1]) & const_cpuid[0])
    cpu_sel_2_2 <= (const_cpuid[1] & (~const_cpuid[0]))
    cpu_sel_3_3 <= (const_cpuid[1] & const_cpuid[0])
    cpu_sel <= cat(cpu_sel_3_3, cpu_sel_2_2, cpu_sel_1_1, cpu_sel_0_0)
    lsu_tlu_l2_dmiss_0_0 <= ((dfq_thread0 & dcfill_active_e) & lsu_cpx_pkt_l2miss)
    lsu_tlu_l2_dmiss_1_1 <= ((dfq_thread1 & dcfill_active_e) & lsu_cpx_pkt_l2miss)
    lsu_tlu_l2_dmiss_2_2 <= ((dfq_thread2 & dcfill_active_e) & lsu_cpx_pkt_l2miss)
    lsu_tlu_l2_dmiss_3_3 <= ((dfq_thread3 & dcfill_active_e) & lsu_cpx_pkt_l2miss)
    lsu_tlu_l2_dmiss <= cat(lsu_tlu_l2_dmiss_3_3, lsu_tlu_l2_dmiss_2_2, lsu_tlu_l2_dmiss_1_1, lsu_tlu_l2_dmiss_0_0)
    cpx_inv_vld_0_0 <= (((cpx_spc_data_cx_b88 | cpx_spc_data_cx_b56) | cpx_spc_data_cx_b32) | cpx_spc_data_cx_b0)
    cpx_inv_vld_1_1 <= (((cpx_spc_data_cx_b91 | cpx_spc_data_cx_b60) | cpx_spc_data_cx_b35) | cpx_spc_data_cx_b4)
    cpx_inv_vld_2_2 <= (((cpx_spc_data_cx_b94 | cpx_spc_data_cx_b64) | cpx_spc_data_cx_b38) | cpx_spc_data_cx_b8)
    cpx_inv_vld_3_3 <= (((cpx_spc_data_cx_b97 | cpx_spc_data_cx_b68) | cpx_spc_data_cx_b41) | cpx_spc_data_cx_b12)
    cpx_inv_vld_4_4 <= (((cpx_spc_data_cx_b100 | cpx_spc_data_cx_b72) | cpx_spc_data_cx_b44) | cpx_spc_data_cx_b16)
    cpx_inv_vld_5_5 <= (((cpx_spc_data_cx_b103 | cpx_spc_data_cx_b76) | cpx_spc_data_cx_b47) | cpx_spc_data_cx_b20)
    cpx_inv_vld_6_6 <= (((cpx_spc_data_cx_b106 | cpx_spc_data_cx_b80) | cpx_spc_data_cx_b50) | cpx_spc_data_cx_b24)
    cpx_inv_vld_7_7 <= (((cpx_spc_data_cx_b109 | cpx_spc_data_cx_b84) | cpx_spc_data_cx_b53) | cpx_spc_data_cx_b28)
    cpx_inv_vld <= cat(
      cpx_inv_vld_7_7, cpx_inv_vld_6_6, cpx_inv_vld_5_5, cpx_inv_vld_4_4, cpx_inv_vld_3_3,
      cpx_inv_vld_2_2, cpx_inv_vld_1_1, cpx_inv_vld_0_0
    )
    cpu_sel_dcd_3_0 <= ((~lsu_cpu_uhlf_sel).replicate(4) & cpu_sel)
    cpu_sel_dcd_7_4 <= (lsu_cpu_uhlf_sel.replicate(4) & cpu_sel)
    cpu_sel_dcd <= cat(cpu_sel_dcd_7_4, cpu_sel_dcd_3_0)
    cpx_iinv_vld_0_0 <= (cpx_spc_data_cx_b57 | cpx_spc_data_cx_b1)
    cpx_iinv_vld_1_1 <= (cpx_spc_data_cx_b61 | cpx_spc_data_cx_b5)
    cpx_iinv_vld_2_2 <= (cpx_spc_data_cx_b65 | cpx_spc_data_cx_b9)
    cpx_iinv_vld_3_3 <= (cpx_spc_data_cx_b69 | cpx_spc_data_cx_b13)
    cpx_iinv_vld_4_4 <= (cpx_spc_data_cx_b73 | cpx_spc_data_cx_b17)
    cpx_iinv_vld_5_5 <= (cpx_spc_data_cx_b77 | cpx_spc_data_cx_b21)
    cpx_iinv_vld_6_6 <= (cpx_spc_data_cx_b81 | cpx_spc_data_cx_b25)
    cpx_iinv_vld_7_7 <= (cpx_spc_data_cx_b85 | cpx_spc_data_cx_b29)
    cpx_iinv_vld <= cat(
      cpx_iinv_vld_7_7, cpx_iinv_vld_6_6, cpx_iinv_vld_5_5, cpx_iinv_vld_4_4, cpx_iinv_vld_3_3,
      cpx_iinv_vld_2_2, cpx_iinv_vld_1_1, cpx_iinv_vld_0_0
    )
    lsu_cpx_thrdid_0_0 <= ((~cpx_spc_data_cx_b135to134[1]) & (~cpx_spc_data_cx_b135to134[0]))
    lsu_cpx_thrdid_1_1 <= ((~cpx_spc_data_cx_b135to134[1]) & cpx_spc_data_cx_b135to134[0])
    lsu_cpx_thrdid_2_2 <= (cpx_spc_data_cx_b135to134[1] & (~cpx_spc_data_cx_b135to134[0]))
    lsu_cpx_thrdid_3_3 <= (cpx_spc_data_cx_b135to134[1] & cpx_spc_data_cx_b135to134[0])
    lsu_cpx_thrdid <= cat(lsu_cpx_thrdid_3_3, lsu_cpx_thrdid_2_2, lsu_cpx_thrdid_1_1, lsu_cpx_thrdid_0_0)
    dfq_wptr_minbuf <= cat(
      self.UZfix_dfq_wptr_b4_minbuf_z, self.UZfix_dfq_wptr_b3_minbuf_z,
      self.UZfix_dfq_wptr_b2_minbuf_z, self.UZfix_dfq_wptr_b1_minbuf_z,
      self.UZfix_dfq_wptr_b0_minbuf_z
    )
    dfq_wptr <= cat(
      self.UZsize_dfq_wptr_b4_buf2_z, self.UZsize_dfq_wptr_b3_buf2_z, self.UZsize_dfq_wptr_b2_buf2_z,
      self.UZsize_dfq_wptr_b1_buf2_z, self.UZsize_dfq_wptr_b0_buf2_z
    )
    dfq_rptr_w_wrap_minbuf <= cat(
      self.UZfix_dfq_rptr_b4_z, self.UZfix_dfq_rptr_b3_z, self.UZfix_dfq_rptr_b2_z,
      self.UZfix_dfq_rptr_b1_z, self.UZfix_dfq_rptr_b0_z
    )
    so <= lit(0, width: 1)
  end
end
