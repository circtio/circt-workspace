# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_qdp1.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_qdp1.v:43 (fixed configuration)
class LsuQdp1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_qdp1"
  end

  output :so
  output :lsu_va_match_b47_b32_m
  output :lsu_va_match_b31_b3_m
  output :lsu_va_wtchpt_addr, width: 45
  output :spc_pcx_data_pa, width: 124
  output :dtag_wdata_m, width: 30
  output :lmq0_byp_misc_sz, width: 2
  output :lmq1_byp_misc_sz, width: 2
  output :lmq2_byp_misc_sz, width: 2
  output :lmq3_byp_misc_sz, width: 2
  output :lsu_byp_misc_sz_e, width: 2
  output :lsu_l2fill_sign_extend_m
  output :lsu_l2fill_bendian_m
  output :lmq0_l2fill_fpld
  output :lmq1_l2fill_fpld
  output :lmq2_l2fill_fpld
  output :lmq3_l2fill_fpld
  output :lmq_ld_rd1, width: 5
  output :lmq0_ncache_ld
  output :lmq1_ncache_ld
  output :lmq2_ncache_ld
  output :lmq3_ncache_ld
  output :lmq0_ld_rq_type, width: 3
  output :lmq1_ld_rq_type, width: 3
  output :lmq2_ld_rq_type, width: 3
  output :lmq3_ld_rq_type, width: 3
  output :lmq0_ldd_vld
  output :lmq1_ldd_vld
  output :lmq2_ldd_vld
  output :lmq3_ldd_vld
  output :ld_sec_hit_thrd0
  output :ld_sec_hit_thrd1
  output :ld_sec_hit_thrd2
  output :ld_sec_hit_thrd3
  output :lmq0_pcx_pkt_addr, width: 11
  output :lmq1_pcx_pkt_addr, width: 11
  output :lmq2_pcx_pkt_addr, width: 11
  output :lmq3_pcx_pkt_addr, width: 11
  output :lsu_mmu_rs3_data_g, width: 64
  output :lsu_tlu_rs3_data_g, width: 64
  output :lsu_diagnstc_wr_data_b0
  output :lsu_diagnstc_wr_data_e, width: 64
  output :lsu_ifu_stxa_data, width: 48
  output :lsu_ifu_ld_icache_index, width: 7
  output :lsu_ifu_ld_pcxpkt_tid, width: 2
  output :lsu_error_pa_m, width: 29
  output :lsu_pref_pcx_req
  output :st_rs3_data_g, width: 64
  output :lsu_ldst_va_way_g, width: 2
  output :dcache_alt_data_w0_m, width: 64
  input :rclk
  input :si
  input :se
  input :lsu_dcache_iob_rd_w
  input :lsu_ramtest_rd_w
  input :lsu_pcx_rq_sz_b3
  input :lsu_diagnstc_data_sel, width: 4
  input :pcx_pkt_src_sel, width: 4
  input :lsu_stb_pcx_rvld_d1
  input :imiss_pcx_mx_sel
  input :fwd_int_fp_pcx_mx_sel, width: 3
  input :spu_lsu_ldst_pckt, width: 124
  input :tlu_lsu_pcxpkt, width: 26
  input :const_cpuid, width: 3
  input :ifu_pcx_pkt, width: 52
  input :lmq_byp_data_en_w2, width: 4
  input :lmq_byp_data_sel0, width: 4
  input :lmq_byp_data_sel1, width: 4
  input :lmq_byp_data_sel2, width: 4
  input :lmq_byp_data_sel3, width: 4
  input :lmq_byp_ldxa_sel0, width: 3
  input :lmq_byp_ldxa_sel1, width: 3
  input :lmq_byp_ldxa_sel2, width: 3
  input :lmq_byp_ldxa_sel3, width: 3
  input :lmq_byp_data_fmx_sel, width: 4
  input :exu_lsu_rs3_data_e, width: 64
  input :ifu_lsu_ldxa_data_w2, width: 64
  input :tlu_lsu_int_ldxa_data_w2, width: 64
  input :spu_lsu_ldxa_data_w2, width: 64
  input :stb_rdata_ramd, width: 76
  input :stb_rdata_ramc, width: 36
  input :lmq_byp_misc_sel, width: 4
  input :dfq_byp_sel, width: 4
  input :ld_pcx_rq_sel, width: 4
  input :ld_pcx_thrd, width: 2
  input :lmq_enable, width: 4
  input :ld_pcx_pkt_g, width: 25
  input :ffu_lsu_data, width: 81
  input :lsu_tlb_st_sel_m, width: 4
  input :lsu_pcx_fwd_pkt, width: 108
  input :lsu_pcx_fwd_reply
  input :lsu_diagnstc_dtagv_prty_invrt_e
  input :lsu_misc_rdata_w2, width: 64
  input :lsu_stb_rd_tid, width: 2
  input :lsu_iobrdge_rply_data_sel, width: 3
  input :lsu_iobrdge_rd_data, width: 44
  input :lsu_atomic_pkt2_bsel_g, width: 3
  input :lsu_pcx_ld_dtag_perror_w2
  input :lsu_dcache_rdata_w, width: 64
  input :lsu_va_wtchpt0_wr_en_l
  input :lsu_va_wtchpt1_wr_en_l
  input :lsu_va_wtchpt2_wr_en_l
  input :lsu_va_wtchpt3_wr_en_l
  input :thread0_m
  input :thread1_m
  input :thread2_m
  input :thread3_m
  input :lsu_thread_g, width: 4
  input :lsu_ldst_va_m, width: 48
  input :tlb_pgnum, width: 27
  input :lsu_bld_pcx_rq
  input :lsu_bld_rq_addr, width: 2
  input :lmq0_pcx_pkt_way, width: 2
  input :lmq1_pcx_pkt_way, width: 2
  input :lmq2_pcx_pkt_way, width: 2
  input :lmq3_pcx_pkt_way, width: 2
  input :lsu_dfq_ld_vld
  input :lsu_ifu_asi_data_en_l
  input :lsu_ld0_spec_vld_kill_w2
  input :lsu_ld1_spec_vld_kill_w2
  input :lsu_ld2_spec_vld_kill_w2
  input :lsu_ld3_spec_vld_kill_w2
  input :lsu_fwd_rply_sz1_unc
  input :rst_tri_en
  input :lsu_l2fill_data, width: 64
  input :l2fill_vld_m
  input :ld_thrd_byp_sel_m, width: 4
  input :sehold

  wire :store_pcx_pkt, width: 115
  wire :pcx_pkt_data, width: 124
  wire :stb_pcx_pkt, width: 115
  wire :imiss_strm_pcx_pkt, width: 124
  wire :intrpt_full_pcxpkt, width: 124
  wire :ifu_full_pcx_pkt_e, width: 124
  wire :ifu_pcx_pkt_e, width: 52
  wire :cas_pkt2_data, width: 64
  wire :lmq0_bypass_data_in, width: 64
  wire :lmq1_bypass_data_in, width: 64
  wire :lmq2_bypass_data_in, width: 64
  wire :lmq3_bypass_data_in, width: 64
  wire :lmq0_bypass_data, width: 64
  wire :lmq1_bypass_data, width: 64
  wire :lmq2_bypass_data, width: 64
  wire :lmq3_bypass_data, width: 64
  wire :lmq_ld_addr, width: 40
  wire :load_pcx_pkt, width: 66
  wire :lmq0_pcx_pkt, width: 65
  wire :lmq1_pcx_pkt, width: 65
  wire :lmq2_pcx_pkt, width: 65
  wire :lmq3_pcx_pkt, width: 65
  wire :fpop_full_pcxpkt, width: 124
  wire :tlb_st_data, width: 64
  wire :lmq0_bypass_ldxa_data, width: 64
  wire :lmq1_bypass_ldxa_data, width: 64
  wire :lmq2_bypass_ldxa_data, width: 64
  wire :lmq3_bypass_ldxa_data, width: 64
  wire :fwd_full_pcxpkt, width: 124
  wire :lsu_tlu_st_rs3_data_g, width: 45
  wire :clk
  wire :thread0_g
  wire :thread1_g
  wire :thread2_g
  wire :thread3_g
  wire :ldst_va_g, width: 13
  wire :ld_pcx_pkt_g_tmp, width: 65
  wire :lmq0_clk
  wire :lmq0_pcx_pkt_tmp, width: 65
  wire :lmq0_pcx_pkt_vld
  wire :lmq1_clk
  wire :lmq1_pcx_pkt_tmp, width: 65
  wire :lmq1_pcx_pkt_vld
  wire :lmq2_clk
  wire :lmq2_pcx_pkt_tmp, width: 65
  wire :lmq2_pcx_pkt_vld
  wire :lmq3_clk
  wire :lmq3_pcx_pkt_tmp, width: 65
  wire :lmq3_pcx_pkt_vld
  wire :dtag_wdata_e, width: 29
  wire :dtag_wr_parity
  wire :dtag_wr_parity_7_0
  wire :dtag_wr_parity_15_8
  wire :dtag_wr_parity_23_16
  wire :dtag_wr_parity_28_24
  wire :dtag_wr_parity_28_24_with_invrt
  wire :dtag_wr_parity_7_0_m
  wire :dtag_wr_parity_15_8_m
  wire :dtag_wr_parity_23_16_m
  wire :dtag_wr_parity_28_24_m
  wire :lsu_dfq_ld_vld_m
  wire :dtag_wr_parity_28_24_with_invrt_m
  wire :dtag_wr_parity_7_0_din
  wire :dtag_wr_parity_15_8_din
  wire :dtag_wr_parity_23_16_din
  wire :dtag_wr_parity_28_24_din
  wire :dtag_wr_parity_with_invrt
  wire :dtag_wdata_e_din, width: 29
  wire :rs3_byte0, width: 8
  wire :rs3_byte1, width: 8
  wire :rs3_byte2, width: 8
  wire :rs3_byte3, width: 8
  wire :rs3_byte4, width: 8
  wire :rs3_byte5, width: 8
  wire :rs3_byte6, width: 8
  wire :rs3_byte7, width: 8
  wire :atm_byte_g, width: 64
  wire :st_rs3_data_m, width: 64
  wire :lmq_byp_ldxa_sel0_1hot, width: 3
  wire :lmq_byp_data_sel0_1hot, width: 4
  wire :lmq0_bypass_misc_data, width: 64
  wire :ldbyp0_data_clk
  wire :lmq_byp_ldxa_sel1_1hot, width: 3
  wire :lmq_byp_data_sel1_1hot, width: 4
  wire :lmq1_bypass_misc_data, width: 64
  wire :ldbyp1_data_clk
  wire :lmq_byp_ldxa_sel2_1hot, width: 3
  wire :lmq_byp_data_sel2_1hot, width: 4
  wire :lmq2_bypass_misc_data, width: 64
  wire :ldbyp2_data_clk
  wire :lmq_byp_ldxa_sel3_1hot, width: 3
  wire :lmq_byp_data_sel3_1hot, width: 4
  wire :lmq3_bypass_misc_data, width: 64
  wire :ldbyp3_data_clk
  wire :tlb_st_data_d1, width: 64
  wire :asi_data_clk
  wire :lsu_diagnstc_data_sel_1hot, width: 4
  wire :cacherd_clk
  wire :cache_rdata_w, width: 64
  wire :cache_rdata_w2, width: 64
  wire :spu_lsu_ldst_pckt_d1, width: 124
  wire :fwd_int_fp_pcx_pkt, width: 124
  wire :bld_addr_b54, width: 2
  wire :va_wtchpt0_clk
  wire :va_wtchpt0_addr, width: 45
  wire :va_wtchpt1_clk
  wire :va_wtchpt1_addr, width: 45
  wire :va_wtchpt2_clk
  wire :va_wtchpt2_addr, width: 45
  wire :va_wtchpt3_clk
  wire :va_wtchpt3_addr, width: 45
  wire :va_wtchpt_addr, width: 45
  wire :l2fill_data_m, width: 64
  wire :ld_byp_data_m, width: 64
  wire :ff_ldst_va_g_din, width: 13
  wire :ff_ldst_va_g_q, width: 13
  wire :ff_ldst_va_g_se
  wire :ff_ldst_va_g_si, width: 13
  wire :lmq0_clkbuf_enb_l
  wire :lmq0_clkbuf_tmb_l
  wire :lmq0_q, width: 65
  wire :lmq0_se
  wire :lmq0_si, width: 65
  wire :lmq1_clkbuf_enb_l
  wire :lmq1_clkbuf_tmb_l
  wire :lmq1_q, width: 65
  wire :lmq1_se
  wire :lmq1_si, width: 65
  wire :lmq2_clkbuf_enb_l
  wire :lmq2_clkbuf_tmb_l
  wire :lmq2_q, width: 65
  wire :lmq2_se
  wire :lmq2_si, width: 65
  wire :lmq3_clkbuf_enb_l
  wire :lmq3_clkbuf_tmb_l
  wire :lmq3_q, width: 65
  wire :lmq3_se
  wire :lmq3_si, width: 65
  wire :lmq_pthrd_sel_dout, width: 65
  wire :lmq_pthrd_sel_sel0
  wire :lmq_pthrd_sel_sel1
  wire :lmq_pthrd_sel_sel2
  wire :lmq_pthrd_sel_sel3
  wire :lmq_dthrd_sel1_dout, width: 42
  wire :lmq_dthrd_sel1_in0, width: 42
  wire :lmq_dthrd_sel1_in1, width: 42
  wire :lmq_dthrd_sel1_in2, width: 42
  wire :lmq_dthrd_sel1_in3, width: 42
  wire :lmq_dthrd_sel1_sel0
  wire :lmq_dthrd_sel1_sel1
  wire :lmq_dthrd_sel1_sel2
  wire :lmq_dthrd_sel1_sel3
  wire :lmq_dthrd_sel2_dout, width: 7
  wire :lmq_dthrd_sel2_in0, width: 7
  wire :lmq_dthrd_sel2_in1, width: 7
  wire :lmq_dthrd_sel2_in2, width: 7
  wire :lmq_dthrd_sel2_in3, width: 7
  wire :lmq_dthrd_sel2_sel0
  wire :lmq_dthrd_sel2_sel1
  wire :lmq_dthrd_sel2_sel2
  wire :lmq_dthrd_sel2_sel3
  wire :tag_parity_m_din, width: 6
  wire :tag_parity_m_q, width: 6
  wire :tag_parity_m_se
  wire :tag_parity_m_si, width: 6
  wire :tag_stgm_q, width: 29
  wire :tag_stgm_se
  wire :tag_stgm_si, width: 29
  wire :rs3_stgm_q, width: 64
  wire :rs3_stgm_se
  wire :rs3_stgm_si, width: 64
  wire :rs3_stgg_q, width: 64
  wire :rs3_stgg_se
  wire :rs3_stgg_si, width: 64
  wire :mx_atm_byte_g_7_0_dout, width: 8
  wire :mx_atm_byte_g_7_0_sel0
  wire :mx_atm_byte_g_7_0_sel1
  wire :mx_atm_byte_g_7_0_sel2
  wire :mx_atm_byte_g_15_8_dout, width: 8
  wire :mx_atm_byte_g_15_8_sel0
  wire :mx_atm_byte_g_15_8_sel1
  wire :mx_atm_byte_g_15_8_sel2
  wire :mx_atm_byte_g_23_16_dout, width: 8
  wire :mx_atm_byte_g_23_16_sel0
  wire :mx_atm_byte_g_23_16_sel1
  wire :mx_atm_byte_g_23_16_sel2
  wire :mx_atm_byte_g_31_24_dout, width: 8
  wire :mx_atm_byte_g_31_24_sel0
  wire :mx_atm_byte_g_31_24_sel1
  wire :mx_atm_byte_g_31_24_sel2
  wire :mx_atm_byte_g_39_32_dout, width: 8
  wire :mx_atm_byte_g_39_32_sel0
  wire :mx_atm_byte_g_39_32_sel1
  wire :mx_atm_byte_g_39_32_sel2
  wire :mx_atm_byte_g_47_40_dout, width: 8
  wire :mx_atm_byte_g_47_40_sel0
  wire :mx_atm_byte_g_47_40_sel1
  wire :mx_atm_byte_g_47_40_sel2
  wire :mx_atm_byte_g_55_48_dout, width: 8
  wire :mx_atm_byte_g_55_48_sel0
  wire :mx_atm_byte_g_55_48_sel1
  wire :mx_atm_byte_g_55_48_sel2
  wire :mx_atm_byte_g_63_56_dout, width: 8
  wire :mx_atm_byte_g_63_56_sel0
  wire :mx_atm_byte_g_63_56_sel1
  wire :mx_atm_byte_g_63_56_sel2
  wire :ldbyp0_ldxa_mx_dout, width: 64
  wire :ldbyp0_ldxa_mx_sel0
  wire :ldbyp0_ldxa_mx_sel1
  wire :ldbyp0_ldxa_mx_sel2
  wire :ldbyp0_data_mx_dout, width: 64
  wire :ldbyp0_data_mx_in0, width: 64
  wire :ldbyp0_data_mx_sel0
  wire :ldbyp0_data_mx_sel1
  wire :ldbyp0_data_mx_sel2
  wire :ldbyp0_data_mx_sel3
  wire :ldbyp0_fmx_dout, width: 64
  wire :ldbyp0_fmx_sel0
  wire :ldbyp0_fmx_sel1
  wire :ldbyp0_data_clkbuf_enb_l
  wire :ldbyp0_data_clkbuf_tmb_l
  wire :ldbyp0_data_ff_q, width: 64
  wire :ldbyp0_data_ff_se
  wire :ldbyp0_data_ff_si, width: 64
  wire :ldbyp1_ldxa_mx_dout, width: 64
  wire :ldbyp1_ldxa_mx_sel0
  wire :ldbyp1_ldxa_mx_sel1
  wire :ldbyp1_ldxa_mx_sel2
  wire :ldbyp1_data_mx_dout, width: 64
  wire :ldbyp1_data_mx_in0, width: 64
  wire :ldbyp1_data_mx_sel0
  wire :ldbyp1_data_mx_sel1
  wire :ldbyp1_data_mx_sel2
  wire :ldbyp1_data_mx_sel3
  wire :ldbyp1_fmx_dout, width: 64
  wire :ldbyp1_fmx_sel0
  wire :ldbyp1_fmx_sel1
  wire :ldbyp1_data_clkbuf_enb_l
  wire :ldbyp1_data_clkbuf_tmb_l
  wire :ldbyp1_data_ff_q, width: 64
  wire :ldbyp1_data_ff_se
  wire :ldbyp1_data_ff_si, width: 64
  wire :ldbyp2_data_mx_dout, width: 64
  wire :ldbyp2_data_mx_sel0
  wire :ldbyp2_data_mx_sel1
  wire :ldbyp2_data_mx_sel2
  wire :ldbyp2_ldxa_mx_dout, width: 64
  wire :ldbyp2_ldxa_mx_in0, width: 64
  wire :ldbyp2_ldxa_mx_sel0
  wire :ldbyp2_ldxa_mx_sel1
  wire :ldbyp2_ldxa_mx_sel2
  wire :ldbyp2_ldxa_mx_sel3
  wire :ldbyp2_fmx_dout, width: 64
  wire :ldbyp2_fmx_sel0
  wire :ldbyp2_fmx_sel1
  wire :ldbyp2_data_clkbuf_enb_l
  wire :ldbyp2_data_clkbuf_tmb_l
  wire :ldbyp2_data_ff_q, width: 64
  wire :ldbyp2_data_ff_se
  wire :ldbyp2_data_ff_si, width: 64
  wire :ldbyp3_data_mx_dout, width: 64
  wire :ldbyp3_data_mx_sel0
  wire :ldbyp3_data_mx_sel1
  wire :ldbyp3_data_mx_sel2
  wire :ldbyp3_ldxa_mx_dout, width: 64
  wire :ldbyp3_ldxa_mx_in0, width: 64
  wire :ldbyp3_ldxa_mx_sel0
  wire :ldbyp3_ldxa_mx_sel1
  wire :ldbyp3_ldxa_mx_sel2
  wire :ldbyp3_ldxa_mx_sel3
  wire :ldbyp3_fmx_dout, width: 64
  wire :ldbyp3_fmx_sel0
  wire :ldbyp3_fmx_sel1
  wire :ldbyp3_data_clkbuf_enb_l
  wire :ldbyp3_data_clkbuf_tmb_l
  wire :ldbyp3_data_ff_q, width: 64
  wire :ldbyp3_data_ff_se
  wire :ldbyp3_data_ff_si, width: 64
  wire :ld_byp_cas_mx_dout, width: 64
  wire :ld_byp_cas_mx_sel0
  wire :ld_byp_cas_mx_sel1
  wire :ld_byp_cas_mx_sel2
  wire :ld_byp_cas_mx_sel3
  wire :tlb_st_mx_dout, width: 64
  wire :tlb_st_mx_sel0
  wire :tlb_st_mx_sel1
  wire :tlb_st_mx_sel2
  wire :tlb_st_mx_sel3
  wire :std_d1_q, width: 64
  wire :std_d1_se
  wire :std_d1_si, width: 64
  wire :asid_clkbuf_tmb_l
  wire :ifu_std_d1_din, width: 48
  wire :ifu_std_d1_q, width: 48
  wire :ifu_std_d1_se
  wire :ifu_std_d1_si, width: 48
  wire :diag_st_mx_dout, width: 64
  wire :diag_st_mx_sel0
  wire :diag_st_mx_sel1
  wire :diag_st_mx_sel2
  wire :diag_st_mx_sel3
  wire :cacherd_clkbuf_enb_l
  wire :cacherd_clkbuf_tmb_l
  wire :cacherd_sel_dout, width: 64
  wire :cacherd_sel_sel0
  wire :cachedata_q, width: 64
  wire :cachedata_se
  wire :cachedata_si, width: 64
  wire :mx_fwd_full_pcxpkt_dout, width: 64
  wire :mx_fwd_full_pcxpkt_in0, width: 64
  wire :mx_fwd_full_pcxpkt_in2, width: 64
  wire :mx_fwd_full_pcxpkt_sel0
  wire :mx_fwd_full_pcxpkt_sel1
  wire :mx_fwd_full_pcxpkt_sel2
  wire :ff_spu_lsu_ldst_pckt_d1_q, width: 124
  wire :ff_spu_lsu_ldst_pckt_d1_se
  wire :ff_spu_lsu_ldst_pckt_d1_si, width: 124
  wire :mux_fwd_int_fp_pcx_pkt_dout, width: 124
  wire :mux_fwd_int_fp_pcx_pkt_sel0
  wire :mux_fwd_int_fp_pcx_pkt_sel1
  wire :mux_fwd_int_fp_pcx_pkt_sel2
  wire :pcx_pkt_src_dout, width: 124
  wire :pcx_pkt_src_in0, width: 124
  wire :pcx_pkt_src_in1, width: 124
  wire :pcx_pkt_src_sel0
  wire :pcx_pkt_src_sel1
  wire :pcx_pkt_src_sel2
  wire :pcx_pkt_src_sel3
  wire :pcx_xmit_ff_q, width: 124
  wire :pcx_xmit_ff_se
  wire :pcx_xmit_ff_si, width: 124
  wire :stg_icindx_din, width: 9
  wire :stg_icindx_q, width: 9
  wire :stg_icindx_se
  wire :stg_icindx_si, width: 9
  wire :clkbf_va_wtchpt0_tmb_l
  wire :va_wtchpt0_ff_q, width: 45
  wire :va_wtchpt0_ff_se
  wire :va_wtchpt0_ff_si, width: 45
  wire :clkbf_va_wtchpt1_tmb_l
  wire :va_wtchpt1_ff_q, width: 45
  wire :va_wtchpt1_ff_se
  wire :va_wtchpt1_ff_si, width: 45
  wire :clkbf_va_wtchpt2_tmb_l
  wire :va_wtchpt2_ff_q, width: 45
  wire :va_wtchpt2_ff_se
  wire :va_wtchpt2_ff_si, width: 45
  wire :clkbf_va_wtchpt3_tmb_l
  wire :va_wtchpt3_ff_q, width: 45
  wire :va_wtchpt3_ff_se
  wire :va_wtchpt3_ff_si, width: 45
  wire :va_wtchpt_mx_m_dout, width: 45
  wire :va_wtchpt_mx_g_dout, width: 45
  wire :ld_byp_mx_dout, width: 64
  wire :ld_byp_mx_sel0
  wire :ld_byp_mx_sel1
  wire :ld_byp_mx_sel2
  wire :ld_byp_mx_sel3
  wire :dtag_wdata_m_29_29
  wire :lmq_byp_ldxa_sel0_1hot_0_0
  wire :lmq_byp_ldxa_sel0_1hot_1_1
  wire :lmq_byp_ldxa_sel0_1hot_2_2
  wire :lmq_byp_data_sel0_1hot_0_0
  wire :lmq_byp_data_sel0_1hot_1_1
  wire :lmq_byp_data_sel0_1hot_2_2
  wire :lmq_byp_data_sel0_1hot_3_3
  wire :lmq_byp_ldxa_sel1_1hot_0_0
  wire :lmq_byp_ldxa_sel1_1hot_1_1
  wire :lmq_byp_ldxa_sel1_1hot_2_2
  wire :lmq_byp_data_sel1_1hot_0_0
  wire :lmq_byp_data_sel1_1hot_1_1
  wire :lmq_byp_data_sel1_1hot_2_2
  wire :lmq_byp_data_sel1_1hot_3_3
  wire :lmq_byp_ldxa_sel2_1hot_0_0
  wire :lmq_byp_ldxa_sel2_1hot_1_1
  wire :lmq_byp_ldxa_sel2_1hot_2_2
  wire :lmq_byp_data_sel2_1hot_0_0
  wire :lmq_byp_data_sel2_1hot_1_1
  wire :lmq_byp_data_sel2_1hot_2_2
  wire :lmq_byp_data_sel2_1hot_3_3
  wire :lmq_byp_ldxa_sel3_1hot_0_0
  wire :lmq_byp_ldxa_sel3_1hot_1_1
  wire :lmq_byp_ldxa_sel3_1hot_2_2
  wire :lmq_byp_data_sel3_1hot_0_0
  wire :lmq_byp_data_sel3_1hot_1_1
  wire :lmq_byp_data_sel3_1hot_2_2
  wire :lmq_byp_data_sel3_1hot_3_3
  wire :lsu_diagnstc_data_sel_1hot_0_0
  wire :lsu_diagnstc_data_sel_1hot_1_1
  wire :lsu_diagnstc_data_sel_1hot_2_2
  wire :lsu_diagnstc_data_sel_1hot_3_3
  wire :ifu_full_pcx_pkt_e_103_64, width: 40
  wire :ifu_full_pcx_pkt_e_108_107, width: 2
  wire :ifu_full_pcx_pkt_e_111_111
  wire :ifu_full_pcx_pkt_e_113_112, width: 2
  wire :ifu_full_pcx_pkt_e_117_117
  wire :ifu_full_pcx_pkt_e_122_118, width: 5
  wire :ifu_full_pcx_pkt_e_123_123
  wire :intrpt_full_pcxpkt_63_0, width: 64
  wire :intrpt_full_pcxpkt_113_112, width: 2
  wire :intrpt_full_pcxpkt_116_114, width: 3
  wire :intrpt_full_pcxpkt_122_118, width: 5
  wire :intrpt_full_pcxpkt_123_123
  wire :fpop_full_pcxpkt_63_0, width: 64
  wire :fpop_full_pcxpkt_67_64, width: 4
  wire :fpop_full_pcxpkt_79_72, width: 8
  wire :fpop_full_pcxpkt_113_112, width: 2
  wire :fpop_full_pcxpkt_122_118, width: 5
  wire :fpop_full_pcxpkt_123_123
  wire :fwd_full_pcxpkt_103_64, width: 40
  wire :fwd_full_pcxpkt_111_104, width: 8
  wire :fwd_full_pcxpkt_116_114, width: 3
  wire :fwd_full_pcxpkt_117_117
  wire :fwd_full_pcxpkt_122_118, width: 5
  wire :stb_pcx_pkt_63_0, width: 64
  wire :stb_pcx_pkt_103_64, width: 40
  wire :stb_pcx_pkt_105_104, width: 2
  wire :stb_pcx_pkt_107_107
  wire :stb_pcx_pkt_110_110
  wire :stb_pcx_pkt_113_111, width: 3

  instance :ff_ldst_va_g, DffS7, SIZE: 13
  port :ff_ldst_va_g_din => [:ff_ldst_va_g, :din]
  port :clk => [:ff_ldst_va_g, :clk]
  port [:ff_ldst_va_g, :q] => :ff_ldst_va_g_q
  port :ff_ldst_va_g_se => [:ff_ldst_va_g, :se]
  port :ff_ldst_va_g_si => [:ff_ldst_va_g, :si]

  instance :lmq0_clkbuf, ClkenBuf
  port [:lmq0_clkbuf, :clk] => :lmq0_clk
  port :clk => [:lmq0_clkbuf, :rclk]
  port :lmq0_clkbuf_enb_l => [:lmq0_clkbuf, :enb_l]
  port :lmq0_clkbuf_tmb_l => [:lmq0_clkbuf, :tmb_l]

  instance :lmq0, DffS319, SIZE: 65
  port :ld_pcx_pkt_g_tmp => [:lmq0, :din]
  port :lmq0_clk => [:lmq0, :clk]
  port [:lmq0, :q] => :lmq0_q
  port :lmq0_se => [:lmq0, :se]
  port :lmq0_si => [:lmq0, :si]

  instance :lmq1_clkbuf, ClkenBuf
  port [:lmq1_clkbuf, :clk] => :lmq1_clk
  port :clk => [:lmq1_clkbuf, :rclk]
  port :lmq1_clkbuf_enb_l => [:lmq1_clkbuf, :enb_l]
  port :lmq1_clkbuf_tmb_l => [:lmq1_clkbuf, :tmb_l]

  instance :lmq1, DffS319, SIZE: 65
  port :ld_pcx_pkt_g_tmp => [:lmq1, :din]
  port :lmq1_clk => [:lmq1, :clk]
  port [:lmq1, :q] => :lmq1_q
  port :lmq1_se => [:lmq1, :se]
  port :lmq1_si => [:lmq1, :si]

  instance :lmq2_clkbuf, ClkenBuf
  port [:lmq2_clkbuf, :clk] => :lmq2_clk
  port :clk => [:lmq2_clkbuf, :rclk]
  port :lmq2_clkbuf_enb_l => [:lmq2_clkbuf, :enb_l]
  port :lmq2_clkbuf_tmb_l => [:lmq2_clkbuf, :tmb_l]

  instance :lmq2, DffS319, SIZE: 65
  port :ld_pcx_pkt_g_tmp => [:lmq2, :din]
  port :lmq2_clk => [:lmq2, :clk]
  port [:lmq2, :q] => :lmq2_q
  port :lmq2_se => [:lmq2, :se]
  port :lmq2_si => [:lmq2, :si]

  instance :lmq3_clkbuf, ClkenBuf
  port [:lmq3_clkbuf, :clk] => :lmq3_clk
  port :clk => [:lmq3_clkbuf, :rclk]
  port :lmq3_clkbuf_enb_l => [:lmq3_clkbuf, :enb_l]
  port :lmq3_clkbuf_tmb_l => [:lmq3_clkbuf, :tmb_l]

  instance :lmq3, DffS319, SIZE: 65
  port :ld_pcx_pkt_g_tmp => [:lmq3, :din]
  port :lmq3_clk => [:lmq3, :clk]
  port [:lmq3, :q] => :lmq3_q
  port :lmq3_se => [:lmq3, :se]
  port :lmq3_si => [:lmq3, :si]

  instance :lmq_pthrd_sel, Mux4ds320, SIZE: 65
  port [:lmq_pthrd_sel, :dout] => :lmq_pthrd_sel_dout
  port :lmq0_pcx_pkt => [:lmq_pthrd_sel, :in0]
  port :lmq1_pcx_pkt => [:lmq_pthrd_sel, :in1]
  port :lmq2_pcx_pkt => [:lmq_pthrd_sel, :in2]
  port :lmq3_pcx_pkt => [:lmq_pthrd_sel, :in3]
  port :lmq_pthrd_sel_sel0 => [:lmq_pthrd_sel, :sel0]
  port :lmq_pthrd_sel_sel1 => [:lmq_pthrd_sel, :sel1]
  port :lmq_pthrd_sel_sel2 => [:lmq_pthrd_sel, :sel2]
  port :lmq_pthrd_sel_sel3 => [:lmq_pthrd_sel, :sel3]

  instance :lmq_dthrd_sel1, Mux4ds321, SIZE: 42
  port [:lmq_dthrd_sel1, :dout] => :lmq_dthrd_sel1_dout
  port :lmq_dthrd_sel1_in0 => [:lmq_dthrd_sel1, :in0]
  port :lmq_dthrd_sel1_in1 => [:lmq_dthrd_sel1, :in1]
  port :lmq_dthrd_sel1_in2 => [:lmq_dthrd_sel1, :in2]
  port :lmq_dthrd_sel1_in3 => [:lmq_dthrd_sel1, :in3]
  port :lmq_dthrd_sel1_sel0 => [:lmq_dthrd_sel1, :sel0]
  port :lmq_dthrd_sel1_sel1 => [:lmq_dthrd_sel1, :sel1]
  port :lmq_dthrd_sel1_sel2 => [:lmq_dthrd_sel1, :sel2]
  port :lmq_dthrd_sel1_sel3 => [:lmq_dthrd_sel1, :sel3]

  instance :lmq_dthrd_sel2, Mux4ds273, SIZE: 7
  port [:lmq_dthrd_sel2, :dout] => :lmq_dthrd_sel2_dout
  port :lmq_dthrd_sel2_in0 => [:lmq_dthrd_sel2, :in0]
  port :lmq_dthrd_sel2_in1 => [:lmq_dthrd_sel2, :in1]
  port :lmq_dthrd_sel2_in2 => [:lmq_dthrd_sel2, :in2]
  port :lmq_dthrd_sel2_in3 => [:lmq_dthrd_sel2, :in3]
  port :lmq_dthrd_sel2_sel0 => [:lmq_dthrd_sel2, :sel0]
  port :lmq_dthrd_sel2_sel1 => [:lmq_dthrd_sel2, :sel1]
  port :lmq_dthrd_sel2_sel2 => [:lmq_dthrd_sel2, :sel2]
  port :lmq_dthrd_sel2_sel3 => [:lmq_dthrd_sel2, :sel3]

  instance :tag_parity_m, DffS98, SIZE: 6
  port :tag_parity_m_din => [:tag_parity_m, :din]
  port :clk => [:tag_parity_m, :clk]
  port [:tag_parity_m, :q] => :tag_parity_m_q
  port :tag_parity_m_se => [:tag_parity_m, :se]
  port :tag_parity_m_si => [:tag_parity_m, :si]

  instance :tag_stgm, DffS100, SIZE: 29
  port :dtag_wdata_e_din => [:tag_stgm, :din]
  port :clk => [:tag_stgm, :clk]
  port [:tag_stgm, :q] => :tag_stgm_q
  port :tag_stgm_se => [:tag_stgm, :se]
  port :tag_stgm_si => [:tag_stgm, :si]

  instance :rs3_stgm, DffS79, SIZE: 64
  port :exu_lsu_rs3_data_e => [:rs3_stgm, :din]
  port :clk => [:rs3_stgm, :clk]
  port [:rs3_stgm, :q] => :rs3_stgm_q
  port :rs3_stgm_se => [:rs3_stgm, :se]
  port :rs3_stgm_si => [:rs3_stgm, :si]

  instance :rs3_stgg, DffS79, SIZE: 64
  port :st_rs3_data_m => [:rs3_stgg, :din]
  port :clk => [:rs3_stgg, :clk]
  port [:rs3_stgg, :q] => :rs3_stgg_q
  port :rs3_stgg_se => [:rs3_stgg, :se]
  port :rs3_stgg_si => [:rs3_stgg, :si]

  instance :mx_atm_byte_g_7_0, Mux3ds313, SIZE: 8
  port [:mx_atm_byte_g_7_0, :dout] => :mx_atm_byte_g_7_0_dout
  port :rs3_byte0 => [:mx_atm_byte_g_7_0, :in0]
  port :rs3_byte3 => [:mx_atm_byte_g_7_0, :in1]
  port :rs3_byte7 => [:mx_atm_byte_g_7_0, :in2]
  port :mx_atm_byte_g_7_0_sel0 => [:mx_atm_byte_g_7_0, :sel0]
  port :mx_atm_byte_g_7_0_sel1 => [:mx_atm_byte_g_7_0, :sel1]
  port :mx_atm_byte_g_7_0_sel2 => [:mx_atm_byte_g_7_0, :sel2]

  instance :mx_atm_byte_g_15_8, Mux3ds313, SIZE: 8
  port [:mx_atm_byte_g_15_8, :dout] => :mx_atm_byte_g_15_8_dout
  port :rs3_byte1 => [:mx_atm_byte_g_15_8, :in0]
  port :rs3_byte2 => [:mx_atm_byte_g_15_8, :in1]
  port :rs3_byte6 => [:mx_atm_byte_g_15_8, :in2]
  port :mx_atm_byte_g_15_8_sel0 => [:mx_atm_byte_g_15_8, :sel0]
  port :mx_atm_byte_g_15_8_sel1 => [:mx_atm_byte_g_15_8, :sel1]
  port :mx_atm_byte_g_15_8_sel2 => [:mx_atm_byte_g_15_8, :sel2]

  instance :mx_atm_byte_g_23_16, Mux3ds313, SIZE: 8
  port [:mx_atm_byte_g_23_16, :dout] => :mx_atm_byte_g_23_16_dout
  port :rs3_byte2 => [:mx_atm_byte_g_23_16, :in0]
  port :rs3_byte1 => [:mx_atm_byte_g_23_16, :in1]
  port :rs3_byte5 => [:mx_atm_byte_g_23_16, :in2]
  port :mx_atm_byte_g_23_16_sel0 => [:mx_atm_byte_g_23_16, :sel0]
  port :mx_atm_byte_g_23_16_sel1 => [:mx_atm_byte_g_23_16, :sel1]
  port :mx_atm_byte_g_23_16_sel2 => [:mx_atm_byte_g_23_16, :sel2]

  instance :mx_atm_byte_g_31_24, Mux3ds313, SIZE: 8
  port [:mx_atm_byte_g_31_24, :dout] => :mx_atm_byte_g_31_24_dout
  port :rs3_byte3 => [:mx_atm_byte_g_31_24, :in0]
  port :rs3_byte0 => [:mx_atm_byte_g_31_24, :in1]
  port :rs3_byte4 => [:mx_atm_byte_g_31_24, :in2]
  port :mx_atm_byte_g_31_24_sel0 => [:mx_atm_byte_g_31_24, :sel0]
  port :mx_atm_byte_g_31_24_sel1 => [:mx_atm_byte_g_31_24, :sel1]
  port :mx_atm_byte_g_31_24_sel2 => [:mx_atm_byte_g_31_24, :sel2]

  instance :mx_atm_byte_g_39_32, Mux3ds313, SIZE: 8
  port [:mx_atm_byte_g_39_32, :dout] => :mx_atm_byte_g_39_32_dout
  port :rs3_byte4 => [:mx_atm_byte_g_39_32, :in0]
  port :rs3_byte0 => [:mx_atm_byte_g_39_32, :in1]
  port :rs3_byte3 => [:mx_atm_byte_g_39_32, :in2]
  port :mx_atm_byte_g_39_32_sel0 => [:mx_atm_byte_g_39_32, :sel0]
  port :mx_atm_byte_g_39_32_sel1 => [:mx_atm_byte_g_39_32, :sel1]
  port :mx_atm_byte_g_39_32_sel2 => [:mx_atm_byte_g_39_32, :sel2]

  instance :mx_atm_byte_g_47_40, Mux3ds313, SIZE: 8
  port [:mx_atm_byte_g_47_40, :dout] => :mx_atm_byte_g_47_40_dout
  port :rs3_byte5 => [:mx_atm_byte_g_47_40, :in0]
  port :rs3_byte1 => [:mx_atm_byte_g_47_40, :in1]
  port :rs3_byte2 => [:mx_atm_byte_g_47_40, :in2]
  port :mx_atm_byte_g_47_40_sel0 => [:mx_atm_byte_g_47_40, :sel0]
  port :mx_atm_byte_g_47_40_sel1 => [:mx_atm_byte_g_47_40, :sel1]
  port :mx_atm_byte_g_47_40_sel2 => [:mx_atm_byte_g_47_40, :sel2]

  instance :mx_atm_byte_g_55_48, Mux3ds313, SIZE: 8
  port [:mx_atm_byte_g_55_48, :dout] => :mx_atm_byte_g_55_48_dout
  port :rs3_byte6 => [:mx_atm_byte_g_55_48, :in0]
  port :rs3_byte2 => [:mx_atm_byte_g_55_48, :in1]
  port :rs3_byte1 => [:mx_atm_byte_g_55_48, :in2]
  port :mx_atm_byte_g_55_48_sel0 => [:mx_atm_byte_g_55_48, :sel0]
  port :mx_atm_byte_g_55_48_sel1 => [:mx_atm_byte_g_55_48, :sel1]
  port :mx_atm_byte_g_55_48_sel2 => [:mx_atm_byte_g_55_48, :sel2]

  instance :mx_atm_byte_g_63_56, Mux3ds313, SIZE: 8
  port [:mx_atm_byte_g_63_56, :dout] => :mx_atm_byte_g_63_56_dout
  port :rs3_byte7 => [:mx_atm_byte_g_63_56, :in0]
  port :rs3_byte3 => [:mx_atm_byte_g_63_56, :in1]
  port :rs3_byte0 => [:mx_atm_byte_g_63_56, :in2]
  port :mx_atm_byte_g_63_56_sel0 => [:mx_atm_byte_g_63_56, :sel0]
  port :mx_atm_byte_g_63_56_sel1 => [:mx_atm_byte_g_63_56, :sel1]
  port :mx_atm_byte_g_63_56_sel2 => [:mx_atm_byte_g_63_56, :sel2]

  instance :ldbyp0_ldxa_mx, Mux3ds161, SIZE: 64
  port [:ldbyp0_ldxa_mx, :dout] => :ldbyp0_ldxa_mx_dout
  port :ifu_lsu_ldxa_data_w2 => [:ldbyp0_ldxa_mx, :in0]
  port :spu_lsu_ldxa_data_w2 => [:ldbyp0_ldxa_mx, :in1]
  port :lsu_misc_rdata_w2 => [:ldbyp0_ldxa_mx, :in2]
  port :ldbyp0_ldxa_mx_sel0 => [:ldbyp0_ldxa_mx, :sel0]
  port :ldbyp0_ldxa_mx_sel1 => [:ldbyp0_ldxa_mx, :sel1]
  port :ldbyp0_ldxa_mx_sel2 => [:ldbyp0_ldxa_mx, :sel2]

  instance :ldbyp0_data_mx, Mux4ds160, SIZE: 64
  port [:ldbyp0_data_mx, :dout] => :ldbyp0_data_mx_dout
  port :ldbyp0_data_mx_in0 => [:ldbyp0_data_mx, :in0]
  port :exu_lsu_rs3_data_e => [:ldbyp0_data_mx, :in1]
  port :atm_byte_g => [:ldbyp0_data_mx, :in2]
  port :lmq0_bypass_ldxa_data => [:ldbyp0_data_mx, :in3]
  port :ldbyp0_data_mx_sel0 => [:ldbyp0_data_mx, :sel0]
  port :ldbyp0_data_mx_sel1 => [:ldbyp0_data_mx, :sel1]
  port :ldbyp0_data_mx_sel2 => [:ldbyp0_data_mx, :sel2]
  port :ldbyp0_data_mx_sel3 => [:ldbyp0_data_mx, :sel3]

  instance :ldbyp0_fmx, Mux2ds118, SIZE: 64
  port [:ldbyp0_fmx, :dout] => :ldbyp0_fmx_dout
  port :lmq0_bypass_misc_data => [:ldbyp0_fmx, :in0]
  port :tlu_lsu_int_ldxa_data_w2 => [:ldbyp0_fmx, :in1]
  port :ldbyp0_fmx_sel0 => [:ldbyp0_fmx, :sel0]
  port :ldbyp0_fmx_sel1 => [:ldbyp0_fmx, :sel1]

  instance :ldbyp0_data_clkbuf, ClkenBuf
  port [:ldbyp0_data_clkbuf, :clk] => :ldbyp0_data_clk
  port :clk => [:ldbyp0_data_clkbuf, :rclk]
  port :ldbyp0_data_clkbuf_enb_l => [:ldbyp0_data_clkbuf, :enb_l]
  port :ldbyp0_data_clkbuf_tmb_l => [:ldbyp0_data_clkbuf, :tmb_l]

  instance :ldbyp0_data_ff, DffS79, SIZE: 64
  port :lmq0_bypass_data_in => [:ldbyp0_data_ff, :din]
  port :ldbyp0_data_clk => [:ldbyp0_data_ff, :clk]
  port [:ldbyp0_data_ff, :q] => :ldbyp0_data_ff_q
  port :ldbyp0_data_ff_se => [:ldbyp0_data_ff, :se]
  port :ldbyp0_data_ff_si => [:ldbyp0_data_ff, :si]

  instance :ldbyp1_ldxa_mx, Mux3ds161, SIZE: 64
  port [:ldbyp1_ldxa_mx, :dout] => :ldbyp1_ldxa_mx_dout
  port :ifu_lsu_ldxa_data_w2 => [:ldbyp1_ldxa_mx, :in0]
  port :spu_lsu_ldxa_data_w2 => [:ldbyp1_ldxa_mx, :in1]
  port :lsu_misc_rdata_w2 => [:ldbyp1_ldxa_mx, :in2]
  port :ldbyp1_ldxa_mx_sel0 => [:ldbyp1_ldxa_mx, :sel0]
  port :ldbyp1_ldxa_mx_sel1 => [:ldbyp1_ldxa_mx, :sel1]
  port :ldbyp1_ldxa_mx_sel2 => [:ldbyp1_ldxa_mx, :sel2]

  instance :ldbyp1_data_mx, Mux4ds160, SIZE: 64
  port [:ldbyp1_data_mx, :dout] => :ldbyp1_data_mx_dout
  port :ldbyp1_data_mx_in0 => [:ldbyp1_data_mx, :in0]
  port :exu_lsu_rs3_data_e => [:ldbyp1_data_mx, :in1]
  port :atm_byte_g => [:ldbyp1_data_mx, :in2]
  port :lmq1_bypass_ldxa_data => [:ldbyp1_data_mx, :in3]
  port :ldbyp1_data_mx_sel0 => [:ldbyp1_data_mx, :sel0]
  port :ldbyp1_data_mx_sel1 => [:ldbyp1_data_mx, :sel1]
  port :ldbyp1_data_mx_sel2 => [:ldbyp1_data_mx, :sel2]
  port :ldbyp1_data_mx_sel3 => [:ldbyp1_data_mx, :sel3]

  instance :ldbyp1_fmx, Mux2ds118, SIZE: 64
  port [:ldbyp1_fmx, :dout] => :ldbyp1_fmx_dout
  port :lmq1_bypass_misc_data => [:ldbyp1_fmx, :in0]
  port :tlu_lsu_int_ldxa_data_w2 => [:ldbyp1_fmx, :in1]
  port :ldbyp1_fmx_sel0 => [:ldbyp1_fmx, :sel0]
  port :ldbyp1_fmx_sel1 => [:ldbyp1_fmx, :sel1]

  instance :ldbyp1_data_clkbuf, ClkenBuf
  port [:ldbyp1_data_clkbuf, :clk] => :ldbyp1_data_clk
  port :clk => [:ldbyp1_data_clkbuf, :rclk]
  port :ldbyp1_data_clkbuf_enb_l => [:ldbyp1_data_clkbuf, :enb_l]
  port :ldbyp1_data_clkbuf_tmb_l => [:ldbyp1_data_clkbuf, :tmb_l]

  instance :ldbyp1_data_ff, DffS79, SIZE: 64
  port :lmq1_bypass_data_in => [:ldbyp1_data_ff, :din]
  port :ldbyp1_data_clk => [:ldbyp1_data_ff, :clk]
  port [:ldbyp1_data_ff, :q] => :ldbyp1_data_ff_q
  port :ldbyp1_data_ff_se => [:ldbyp1_data_ff, :se]
  port :ldbyp1_data_ff_si => [:ldbyp1_data_ff, :si]

  instance :ldbyp2_data_mx, Mux3ds161, SIZE: 64
  port [:ldbyp2_data_mx, :dout] => :ldbyp2_data_mx_dout
  port :ifu_lsu_ldxa_data_w2 => [:ldbyp2_data_mx, :in0]
  port :spu_lsu_ldxa_data_w2 => [:ldbyp2_data_mx, :in1]
  port :lsu_misc_rdata_w2 => [:ldbyp2_data_mx, :in2]
  port :ldbyp2_data_mx_sel0 => [:ldbyp2_data_mx, :sel0]
  port :ldbyp2_data_mx_sel1 => [:ldbyp2_data_mx, :sel1]
  port :ldbyp2_data_mx_sel2 => [:ldbyp2_data_mx, :sel2]

  instance :ldbyp2_ldxa_mx, Mux4ds160, SIZE: 64
  port [:ldbyp2_ldxa_mx, :dout] => :ldbyp2_ldxa_mx_dout
  port :ldbyp2_ldxa_mx_in0 => [:ldbyp2_ldxa_mx, :in0]
  port :exu_lsu_rs3_data_e => [:ldbyp2_ldxa_mx, :in1]
  port :atm_byte_g => [:ldbyp2_ldxa_mx, :in2]
  port :lmq2_bypass_ldxa_data => [:ldbyp2_ldxa_mx, :in3]
  port :ldbyp2_ldxa_mx_sel0 => [:ldbyp2_ldxa_mx, :sel0]
  port :ldbyp2_ldxa_mx_sel1 => [:ldbyp2_ldxa_mx, :sel1]
  port :ldbyp2_ldxa_mx_sel2 => [:ldbyp2_ldxa_mx, :sel2]
  port :ldbyp2_ldxa_mx_sel3 => [:ldbyp2_ldxa_mx, :sel3]

  instance :ldbyp2_fmx, Mux2ds118, SIZE: 64
  port [:ldbyp2_fmx, :dout] => :ldbyp2_fmx_dout
  port :lmq2_bypass_misc_data => [:ldbyp2_fmx, :in0]
  port :tlu_lsu_int_ldxa_data_w2 => [:ldbyp2_fmx, :in1]
  port :ldbyp2_fmx_sel0 => [:ldbyp2_fmx, :sel0]
  port :ldbyp2_fmx_sel1 => [:ldbyp2_fmx, :sel1]

  instance :ldbyp2_data_clkbuf, ClkenBuf
  port [:ldbyp2_data_clkbuf, :clk] => :ldbyp2_data_clk
  port :clk => [:ldbyp2_data_clkbuf, :rclk]
  port :ldbyp2_data_clkbuf_enb_l => [:ldbyp2_data_clkbuf, :enb_l]
  port :ldbyp2_data_clkbuf_tmb_l => [:ldbyp2_data_clkbuf, :tmb_l]

  instance :ldbyp2_data_ff, DffS79, SIZE: 64
  port :lmq2_bypass_data_in => [:ldbyp2_data_ff, :din]
  port :ldbyp2_data_clk => [:ldbyp2_data_ff, :clk]
  port [:ldbyp2_data_ff, :q] => :ldbyp2_data_ff_q
  port :ldbyp2_data_ff_se => [:ldbyp2_data_ff, :se]
  port :ldbyp2_data_ff_si => [:ldbyp2_data_ff, :si]

  instance :ldbyp3_data_mx, Mux3ds161, SIZE: 64
  port [:ldbyp3_data_mx, :dout] => :ldbyp3_data_mx_dout
  port :ifu_lsu_ldxa_data_w2 => [:ldbyp3_data_mx, :in0]
  port :spu_lsu_ldxa_data_w2 => [:ldbyp3_data_mx, :in1]
  port :lsu_misc_rdata_w2 => [:ldbyp3_data_mx, :in2]
  port :ldbyp3_data_mx_sel0 => [:ldbyp3_data_mx, :sel0]
  port :ldbyp3_data_mx_sel1 => [:ldbyp3_data_mx, :sel1]
  port :ldbyp3_data_mx_sel2 => [:ldbyp3_data_mx, :sel2]

  instance :ldbyp3_ldxa_mx, Mux4ds160, SIZE: 64
  port [:ldbyp3_ldxa_mx, :dout] => :ldbyp3_ldxa_mx_dout
  port :ldbyp3_ldxa_mx_in0 => [:ldbyp3_ldxa_mx, :in0]
  port :exu_lsu_rs3_data_e => [:ldbyp3_ldxa_mx, :in1]
  port :atm_byte_g => [:ldbyp3_ldxa_mx, :in2]
  port :lmq3_bypass_ldxa_data => [:ldbyp3_ldxa_mx, :in3]
  port :ldbyp3_ldxa_mx_sel0 => [:ldbyp3_ldxa_mx, :sel0]
  port :ldbyp3_ldxa_mx_sel1 => [:ldbyp3_ldxa_mx, :sel1]
  port :ldbyp3_ldxa_mx_sel2 => [:ldbyp3_ldxa_mx, :sel2]
  port :ldbyp3_ldxa_mx_sel3 => [:ldbyp3_ldxa_mx, :sel3]

  instance :ldbyp3_fmx, Mux2ds118, SIZE: 64
  port [:ldbyp3_fmx, :dout] => :ldbyp3_fmx_dout
  port :lmq3_bypass_misc_data => [:ldbyp3_fmx, :in0]
  port :tlu_lsu_int_ldxa_data_w2 => [:ldbyp3_fmx, :in1]
  port :ldbyp3_fmx_sel0 => [:ldbyp3_fmx, :sel0]
  port :ldbyp3_fmx_sel1 => [:ldbyp3_fmx, :sel1]

  instance :ldbyp3_data_clkbuf, ClkenBuf
  port [:ldbyp3_data_clkbuf, :clk] => :ldbyp3_data_clk
  port :clk => [:ldbyp3_data_clkbuf, :rclk]
  port :ldbyp3_data_clkbuf_enb_l => [:ldbyp3_data_clkbuf, :enb_l]
  port :ldbyp3_data_clkbuf_tmb_l => [:ldbyp3_data_clkbuf, :tmb_l]

  instance :ldbyp3_data_ff, DffS79, SIZE: 64
  port :lmq3_bypass_data_in => [:ldbyp3_data_ff, :din]
  port :ldbyp3_data_clk => [:ldbyp3_data_ff, :clk]
  port [:ldbyp3_data_ff, :q] => :ldbyp3_data_ff_q
  port :ldbyp3_data_ff_se => [:ldbyp3_data_ff, :se]
  port :ldbyp3_data_ff_si => [:ldbyp3_data_ff, :si]

  instance :ld_byp_cas_mx, Mux4ds160, SIZE: 64
  port [:ld_byp_cas_mx, :dout] => :ld_byp_cas_mx_dout
  port :lmq0_bypass_data => [:ld_byp_cas_mx, :in0]
  port :lmq1_bypass_data => [:ld_byp_cas_mx, :in1]
  port :lmq2_bypass_data => [:ld_byp_cas_mx, :in2]
  port :lmq3_bypass_data => [:ld_byp_cas_mx, :in3]
  port :ld_byp_cas_mx_sel0 => [:ld_byp_cas_mx, :sel0]
  port :ld_byp_cas_mx_sel1 => [:ld_byp_cas_mx, :sel1]
  port :ld_byp_cas_mx_sel2 => [:ld_byp_cas_mx, :sel2]
  port :ld_byp_cas_mx_sel3 => [:ld_byp_cas_mx, :sel3]

  instance :tlb_st_mx, Mux4ds160, SIZE: 64
  port [:tlb_st_mx, :dout] => :tlb_st_mx_dout
  port :lmq0_bypass_data => [:tlb_st_mx, :in0]
  port :lmq1_bypass_data => [:tlb_st_mx, :in1]
  port :lmq2_bypass_data => [:tlb_st_mx, :in2]
  port :lmq3_bypass_data => [:tlb_st_mx, :in3]
  port :tlb_st_mx_sel0 => [:tlb_st_mx, :sel0]
  port :tlb_st_mx_sel1 => [:tlb_st_mx, :sel1]
  port :tlb_st_mx_sel2 => [:tlb_st_mx, :sel2]
  port :tlb_st_mx_sel3 => [:tlb_st_mx, :sel3]

  instance :std_d1, DffS79, SIZE: 64
  port :tlb_st_data => [:std_d1, :din]
  port :clk => [:std_d1, :clk]
  port [:std_d1, :q] => :std_d1_q
  port :std_d1_se => [:std_d1, :se]
  port :std_d1_si => [:std_d1, :si]

  instance :asid_clkbuf, ClkenBuf
  port [:asid_clkbuf, :clk] => :asi_data_clk
  port :clk => [:asid_clkbuf, :rclk]
  port :lsu_ifu_asi_data_en_l => [:asid_clkbuf, :enb_l]
  port :asid_clkbuf_tmb_l => [:asid_clkbuf, :tmb_l]

  instance :ifu_std_d1, DffS144, SIZE: 48
  port :ifu_std_d1_din => [:ifu_std_d1, :din]
  port :asi_data_clk => [:ifu_std_d1, :clk]
  port [:ifu_std_d1, :q] => :ifu_std_d1_q
  port :ifu_std_d1_se => [:ifu_std_d1, :se]
  port :ifu_std_d1_si => [:ifu_std_d1, :si]

  instance :diag_st_mx, Mux4ds160, SIZE: 64
  port [:diag_st_mx, :dout] => :diag_st_mx_dout
  port :lmq0_bypass_data => [:diag_st_mx, :in0]
  port :lmq1_bypass_data => [:diag_st_mx, :in1]
  port :lmq2_bypass_data => [:diag_st_mx, :in2]
  port :lmq3_bypass_data => [:diag_st_mx, :in3]
  port :diag_st_mx_sel0 => [:diag_st_mx, :sel0]
  port :diag_st_mx_sel1 => [:diag_st_mx, :sel1]
  port :diag_st_mx_sel2 => [:diag_st_mx, :sel2]
  port :diag_st_mx_sel3 => [:diag_st_mx, :sel3]

  instance :cacherd_clkbuf, ClkenBuf
  port [:cacherd_clkbuf, :clk] => :cacherd_clk
  port :clk => [:cacherd_clkbuf, :rclk]
  port :cacherd_clkbuf_enb_l => [:cacherd_clkbuf, :enb_l]
  port :cacherd_clkbuf_tmb_l => [:cacherd_clkbuf, :tmb_l]

  instance :cacherd_sel, Mux2ds118, SIZE: 64
  port [:cacherd_sel, :dout] => :cacherd_sel_dout
  port :ifu_lsu_ldxa_data_w2 => [:cacherd_sel, :in0]
  port :lsu_dcache_rdata_w => [:cacherd_sel, :in1]
  port :cacherd_sel_sel0 => [:cacherd_sel, :sel0]
  port :lsu_dcache_iob_rd_w => [:cacherd_sel, :sel1]

  instance :cachedata, DffS79, SIZE: 64
  port :cache_rdata_w => [:cachedata, :din]
  port :cacherd_clk => [:cachedata, :clk]
  port [:cachedata, :q] => :cachedata_q
  port :cachedata_se => [:cachedata, :se]
  port :cachedata_si => [:cachedata, :si]

  instance :mx_fwd_full_pcxpkt, Mux3ds161, SIZE: 64
  port [:mx_fwd_full_pcxpkt, :dout] => :mx_fwd_full_pcxpkt_dout
  port :mx_fwd_full_pcxpkt_in0 => [:mx_fwd_full_pcxpkt, :in0]
  port :cache_rdata_w2 => [:mx_fwd_full_pcxpkt, :in1]
  port :mx_fwd_full_pcxpkt_in2 => [:mx_fwd_full_pcxpkt, :in2]
  port :mx_fwd_full_pcxpkt_sel0 => [:mx_fwd_full_pcxpkt, :sel0]
  port :mx_fwd_full_pcxpkt_sel1 => [:mx_fwd_full_pcxpkt, :sel1]
  port :mx_fwd_full_pcxpkt_sel2 => [:mx_fwd_full_pcxpkt, :sel2]

  instance :ff_spu_lsu_ldst_pckt_d1, DffS322, SIZE: 124
  port :spu_lsu_ldst_pckt => [:ff_spu_lsu_ldst_pckt_d1, :din]
  port :clk => [:ff_spu_lsu_ldst_pckt_d1, :clk]
  port [:ff_spu_lsu_ldst_pckt_d1, :q] => :ff_spu_lsu_ldst_pckt_d1_q
  port :ff_spu_lsu_ldst_pckt_d1_se => [:ff_spu_lsu_ldst_pckt_d1, :se]
  port :ff_spu_lsu_ldst_pckt_d1_si => [:ff_spu_lsu_ldst_pckt_d1, :si]

  instance :mux_fwd_int_fp_pcx_pkt, Mux3ds323, SIZE: 124
  port [:mux_fwd_int_fp_pcx_pkt, :dout] => :mux_fwd_int_fp_pcx_pkt_dout
  port :fwd_full_pcxpkt => [:mux_fwd_int_fp_pcx_pkt, :in0]
  port :intrpt_full_pcxpkt => [:mux_fwd_int_fp_pcx_pkt, :in1]
  port :fpop_full_pcxpkt => [:mux_fwd_int_fp_pcx_pkt, :in2]
  port :mux_fwd_int_fp_pcx_pkt_sel0 => [:mux_fwd_int_fp_pcx_pkt, :sel0]
  port :mux_fwd_int_fp_pcx_pkt_sel1 => [:mux_fwd_int_fp_pcx_pkt, :sel1]
  port :mux_fwd_int_fp_pcx_pkt_sel2 => [:mux_fwd_int_fp_pcx_pkt, :sel2]

  instance :pcx_pkt_src, Mux4ds324, SIZE: 124
  port [:pcx_pkt_src, :dout] => :pcx_pkt_src_dout
  port :pcx_pkt_src_in0 => [:pcx_pkt_src, :in0]
  port :pcx_pkt_src_in1 => [:pcx_pkt_src, :in1]
  port :imiss_strm_pcx_pkt => [:pcx_pkt_src, :in2]
  port :fwd_int_fp_pcx_pkt => [:pcx_pkt_src, :in3]
  port :pcx_pkt_src_sel0 => [:pcx_pkt_src, :sel0]
  port :pcx_pkt_src_sel1 => [:pcx_pkt_src, :sel1]
  port :pcx_pkt_src_sel2 => [:pcx_pkt_src, :sel2]
  port :pcx_pkt_src_sel3 => [:pcx_pkt_src, :sel3]

  instance :pcx_xmit_ff, DffS322, SIZE: 124
  port :pcx_pkt_data => [:pcx_xmit_ff, :din]
  port :clk => [:pcx_xmit_ff, :clk]
  port [:pcx_xmit_ff, :q] => :pcx_xmit_ff_q
  port :pcx_xmit_ff_se => [:pcx_xmit_ff, :se]
  port :pcx_xmit_ff_si => [:pcx_xmit_ff, :si]

  instance :stg_icindx, DffS82, SIZE: 9
  port :stg_icindx_din => [:stg_icindx, :din]
  port :clk => [:stg_icindx, :clk]
  port [:stg_icindx, :q] => :stg_icindx_q
  port :stg_icindx_se => [:stg_icindx, :se]
  port :stg_icindx_si => [:stg_icindx, :si]

  instance :clkbf_va_wtchpt0, ClkenBuf
  port [:clkbf_va_wtchpt0, :clk] => :va_wtchpt0_clk
  port :clk => [:clkbf_va_wtchpt0, :rclk]
  port :lsu_va_wtchpt0_wr_en_l => [:clkbf_va_wtchpt0, :enb_l]
  port :clkbf_va_wtchpt0_tmb_l => [:clkbf_va_wtchpt0, :tmb_l]

  instance :va_wtchpt0_ff, DffS325, SIZE: 45
  port :lsu_tlu_st_rs3_data_g => [:va_wtchpt0_ff, :din]
  port :va_wtchpt0_clk => [:va_wtchpt0_ff, :clk]
  port [:va_wtchpt0_ff, :q] => :va_wtchpt0_ff_q
  port :va_wtchpt0_ff_se => [:va_wtchpt0_ff, :se]
  port :va_wtchpt0_ff_si => [:va_wtchpt0_ff, :si]

  instance :clkbf_va_wtchpt1, ClkenBuf
  port [:clkbf_va_wtchpt1, :clk] => :va_wtchpt1_clk
  port :clk => [:clkbf_va_wtchpt1, :rclk]
  port :lsu_va_wtchpt1_wr_en_l => [:clkbf_va_wtchpt1, :enb_l]
  port :clkbf_va_wtchpt1_tmb_l => [:clkbf_va_wtchpt1, :tmb_l]

  instance :va_wtchpt1_ff, DffS325, SIZE: 45
  port :lsu_tlu_st_rs3_data_g => [:va_wtchpt1_ff, :din]
  port :va_wtchpt1_clk => [:va_wtchpt1_ff, :clk]
  port [:va_wtchpt1_ff, :q] => :va_wtchpt1_ff_q
  port :va_wtchpt1_ff_se => [:va_wtchpt1_ff, :se]
  port :va_wtchpt1_ff_si => [:va_wtchpt1_ff, :si]

  instance :clkbf_va_wtchpt2, ClkenBuf
  port [:clkbf_va_wtchpt2, :clk] => :va_wtchpt2_clk
  port :clk => [:clkbf_va_wtchpt2, :rclk]
  port :lsu_va_wtchpt2_wr_en_l => [:clkbf_va_wtchpt2, :enb_l]
  port :clkbf_va_wtchpt2_tmb_l => [:clkbf_va_wtchpt2, :tmb_l]

  instance :va_wtchpt2_ff, DffS325, SIZE: 45
  port :lsu_tlu_st_rs3_data_g => [:va_wtchpt2_ff, :din]
  port :va_wtchpt2_clk => [:va_wtchpt2_ff, :clk]
  port [:va_wtchpt2_ff, :q] => :va_wtchpt2_ff_q
  port :va_wtchpt2_ff_se => [:va_wtchpt2_ff, :se]
  port :va_wtchpt2_ff_si => [:va_wtchpt2_ff, :si]

  instance :clkbf_va_wtchpt3, ClkenBuf
  port [:clkbf_va_wtchpt3, :clk] => :va_wtchpt3_clk
  port :clk => [:clkbf_va_wtchpt3, :rclk]
  port :lsu_va_wtchpt3_wr_en_l => [:clkbf_va_wtchpt3, :enb_l]
  port :clkbf_va_wtchpt3_tmb_l => [:clkbf_va_wtchpt3, :tmb_l]

  instance :va_wtchpt3_ff, DffS325, SIZE: 45
  port :lsu_tlu_st_rs3_data_g => [:va_wtchpt3_ff, :din]
  port :va_wtchpt3_clk => [:va_wtchpt3_ff, :clk]
  port [:va_wtchpt3_ff, :q] => :va_wtchpt3_ff_q
  port :va_wtchpt3_ff_se => [:va_wtchpt3_ff, :se]
  port :va_wtchpt3_ff_si => [:va_wtchpt3_ff, :si]

  instance :va_wtchpt_mx_m, Mux4ds326, SIZE: 45
  port [:va_wtchpt_mx_m, :dout] => :va_wtchpt_mx_m_dout
  port :va_wtchpt0_addr => [:va_wtchpt_mx_m, :in0]
  port :va_wtchpt1_addr => [:va_wtchpt_mx_m, :in1]
  port :va_wtchpt2_addr => [:va_wtchpt_mx_m, :in2]
  port :va_wtchpt3_addr => [:va_wtchpt_mx_m, :in3]
  port :thread0_m => [:va_wtchpt_mx_m, :sel0]
  port :thread1_m => [:va_wtchpt_mx_m, :sel1]
  port :thread2_m => [:va_wtchpt_mx_m, :sel2]
  port :thread3_m => [:va_wtchpt_mx_m, :sel3]

  instance :va_wtchpt_mx_g, Mux4ds326, SIZE: 45
  port [:va_wtchpt_mx_g, :dout] => :va_wtchpt_mx_g_dout
  port :va_wtchpt0_addr => [:va_wtchpt_mx_g, :in0]
  port :va_wtchpt1_addr => [:va_wtchpt_mx_g, :in1]
  port :va_wtchpt2_addr => [:va_wtchpt_mx_g, :in2]
  port :va_wtchpt3_addr => [:va_wtchpt_mx_g, :in3]
  port :thread0_g => [:va_wtchpt_mx_g, :sel0]
  port :thread1_g => [:va_wtchpt_mx_g, :sel1]
  port :thread2_g => [:va_wtchpt_mx_g, :sel2]
  port :thread3_g => [:va_wtchpt_mx_g, :sel3]

  instance :ld_byp_mx, Mux4ds160, SIZE: 64
  port [:ld_byp_mx, :dout] => :ld_byp_mx_dout
  port :lmq0_bypass_data => [:ld_byp_mx, :in0]
  port :lmq1_bypass_data => [:ld_byp_mx, :in1]
  port :lmq2_bypass_data => [:ld_byp_mx, :in2]
  port :lmq3_bypass_data => [:ld_byp_mx, :in3]
  port :ld_byp_mx_sel0 => [:ld_byp_mx, :sel0]
  port :ld_byp_mx_sel1 => [:ld_byp_mx, :sel1]
  port :ld_byp_mx_sel2 => [:ld_byp_mx, :sel2]
  port :ld_byp_mx_sel3 => [:ld_byp_mx, :sel3]

  behavior do
    clk <= rclk
    thread0_g <= lsu_thread_g[0]
    thread1_g <= lsu_thread_g[1]
    thread2_g <= lsu_thread_g[2]
    thread3_g <= lsu_thread_g[3]
    lsu_ldst_va_way_g <= ldst_va_g[12..11]
    ld_pcx_pkt_g_tmp <= cat(ld_pcx_pkt_g[24..4], lit(0, width: 2), ld_pcx_pkt_g[1..0], tlb_pgnum, ldst_va_g)
    lmq0_pcx_pkt_vld <= (lmq0_pcx_pkt_tmp[64] & (~lsu_ld0_spec_vld_kill_w2))
    lmq0_pcx_pkt <= cat(lmq0_pcx_pkt_vld, lmq0_pcx_pkt_tmp[63..44], lmq0_pcx_pkt_way, lmq0_pcx_pkt_tmp[41..0])
    ld_sec_hit_thrd0 <= (ld_pcx_pkt_g_tmp[39..4] == lmq0_pcx_pkt[39..4])
    lmq1_pcx_pkt_vld <= (lmq1_pcx_pkt_tmp[64] & (~lsu_ld1_spec_vld_kill_w2))
    lmq1_pcx_pkt <= cat(lmq1_pcx_pkt_vld, lmq1_pcx_pkt_tmp[63..44], lmq1_pcx_pkt_way, lmq1_pcx_pkt_tmp[41..0])
    ld_sec_hit_thrd1 <= (ld_pcx_pkt_g_tmp[39..4] == lmq1_pcx_pkt[39..4])
    lmq2_pcx_pkt_vld <= (lmq2_pcx_pkt_tmp[64] & (~lsu_ld2_spec_vld_kill_w2))
    lmq2_pcx_pkt <= cat(lmq2_pcx_pkt_vld, lmq2_pcx_pkt_tmp[63..44], lmq2_pcx_pkt_way, lmq2_pcx_pkt_tmp[41..0])
    ld_sec_hit_thrd2 <= (ld_pcx_pkt_g_tmp[39..4] == lmq2_pcx_pkt[39..4])
    lmq3_pcx_pkt_vld <= (lmq3_pcx_pkt_tmp[64] & (~lsu_ld3_spec_vld_kill_w2))
    lmq3_pcx_pkt <= cat(lmq3_pcx_pkt_vld, lmq3_pcx_pkt_tmp[63..44], lmq3_pcx_pkt_way, lmq3_pcx_pkt_tmp[41..0])
    ld_sec_hit_thrd3 <= (ld_pcx_pkt_g_tmp[39..4] == lmq3_pcx_pkt[39..4])
    lsu_pref_pcx_req <= lmq_pthrd_sel_dout[62]
    lmq0_ldd_vld <= lmq0_pcx_pkt[53]
    lmq1_ldd_vld <= lmq1_pcx_pkt[53]
    lmq2_ldd_vld <= lmq2_pcx_pkt[53]
    lmq3_ldd_vld <= lmq3_pcx_pkt[53]
    lmq0_pcx_pkt_addr <= lmq0_pcx_pkt[10..0]
    lmq1_pcx_pkt_addr <= lmq1_pcx_pkt[10..0]
    lmq2_pcx_pkt_addr <= lmq2_pcx_pkt[10..0]
    lmq3_pcx_pkt_addr <= lmq3_pcx_pkt[10..0]
    lmq0_ld_rq_type <= lmq0_pcx_pkt[47..45]
    lmq1_ld_rq_type <= lmq1_pcx_pkt[47..45]
    lmq2_ld_rq_type <= lmq2_pcx_pkt[47..45]
    lmq3_ld_rq_type <= lmq3_pcx_pkt[47..45]
    lmq0_l2fill_fpld <= lmq0_pcx_pkt[61]
    lmq1_l2fill_fpld <= lmq1_pcx_pkt[61]
    lmq2_l2fill_fpld <= lmq2_pcx_pkt[61]
    lmq3_l2fill_fpld <= lmq3_pcx_pkt[61]
    lmq0_ncache_ld <= lmq0_pcx_pkt[44]
    lmq1_ncache_ld <= lmq1_pcx_pkt[44]
    lmq2_ncache_ld <= lmq2_pcx_pkt[44]
    lmq3_ncache_ld <= lmq3_pcx_pkt[44]
    lmq0_byp_misc_sz <= lmq0_pcx_pkt[41..40]
    lmq1_byp_misc_sz <= lmq1_pcx_pkt[41..40]
    lmq2_byp_misc_sz <= lmq2_pcx_pkt[41..40]
    lmq3_byp_misc_sz <= lmq3_pcx_pkt[41..40]
    dtag_wdata_e <= mux((~lsu_dfq_ld_vld), lsu_diagnstc_wr_data_e[29..1], lmq_ld_addr[39..11])
    dtag_wr_parity_7_0 <= reduce_xor(dtag_wdata_e[7..0])
    dtag_wr_parity_15_8 <= reduce_xor(dtag_wdata_e[15..8])
    dtag_wr_parity_23_16 <= reduce_xor(dtag_wdata_e[23..16])
    dtag_wr_parity_28_24 <= reduce_xor(dtag_wdata_e[28..24])
    dtag_wr_parity_28_24_with_invrt <= (reduce_xor(dtag_wdata_e[28..24]) ^ lsu_diagnstc_dtagv_prty_invrt_e)
    dtag_wr_parity_7_0_din <= mux(sehold, dtag_wr_parity_7_0_m, dtag_wr_parity_7_0)
    dtag_wr_parity_15_8_din <= mux(sehold, dtag_wr_parity_15_8_m, dtag_wr_parity_15_8)
    dtag_wr_parity_23_16_din <= mux(sehold, dtag_wr_parity_23_16_m, dtag_wr_parity_23_16)
    dtag_wr_parity_28_24_din <= mux(sehold, dtag_wr_parity_28_24_m, dtag_wr_parity_28_24)
    dtag_wr_parity <= (((dtag_wr_parity_7_0_m ^ dtag_wr_parity_15_8_m) ^ dtag_wr_parity_23_16_m) ^ dtag_wr_parity_28_24_m)
    dtag_wr_parity_with_invrt <= (((dtag_wr_parity_7_0_m ^ dtag_wr_parity_15_8_m) ^ dtag_wr_parity_23_16_m) ^ dtag_wr_parity_28_24_with_invrt_m)
    dtag_wdata_e_din <= mux(sehold, tag_stgm_q, dtag_wdata_e)
    lsu_error_pa_m <= tag_stgm_q
    rs3_byte0 <= st_rs3_data_g[7..0]
    rs3_byte1 <= st_rs3_data_g[15..8]
    rs3_byte2 <= st_rs3_data_g[23..16]
    rs3_byte3 <= st_rs3_data_g[31..24]
    rs3_byte4 <= st_rs3_data_g[39..32]
    rs3_byte5 <= st_rs3_data_g[47..40]
    rs3_byte6 <= st_rs3_data_g[55..48]
    rs3_byte7 <= st_rs3_data_g[63..56]
    lsu_diagnstc_wr_data_b0 <= lsu_diagnstc_wr_data_e[0]
    lsu_tlu_st_rs3_data_g <= tlb_st_data_d1[47..3]
    lsu_mmu_rs3_data_g <= tlb_st_data_d1
    lsu_tlu_rs3_data_g <= tlb_st_data_d1
    ifu_pcx_pkt_e <= ifu_pcx_pkt
    imiss_strm_pcx_pkt <= mux(imiss_pcx_mx_sel, ifu_full_pcx_pkt_e, spu_lsu_ldst_pckt_d1)
    store_pcx_pkt <= stb_pcx_pkt
    bld_addr_b54 <= mux(lsu_bld_pcx_rq, lsu_bld_rq_addr, lmq_pthrd_sel_dout[5..4])
    lsu_va_match_b47_b32_m <= (lsu_ldst_va_m[47..32] == va_wtchpt_addr[44..29])
    lsu_va_match_b31_b3_m <= (lsu_ldst_va_m[31..3] == va_wtchpt_addr[28..0])
    l2fill_data_m <= lsu_l2fill_data
    dcache_alt_data_w0_m <= mux(l2fill_vld_m, l2fill_data_m, ld_byp_data_m)
    ff_ldst_va_g_din <= lsu_ldst_va_m[12..0]
    ldst_va_g <= ff_ldst_va_g_q
    ff_ldst_va_g_se <= lit(0, width: 1)
    ff_ldst_va_g_si <= lit(0, width: 13)
    lmq0_clkbuf_enb_l <= (~lmq_enable[0])
    lmq0_clkbuf_tmb_l <= (~se)
    lmq0_pcx_pkt_tmp <= lmq0_q
    lmq0_se <= lit(0, width: 1)
    lmq0_si <= lit(0, width: 65)
    lmq1_clkbuf_enb_l <= (~lmq_enable[1])
    lmq1_clkbuf_tmb_l <= (~se)
    lmq1_pcx_pkt_tmp <= lmq1_q
    lmq1_se <= lit(0, width: 1)
    lmq1_si <= lit(0, width: 65)
    lmq2_clkbuf_enb_l <= (~lmq_enable[2])
    lmq2_clkbuf_tmb_l <= (~se)
    lmq2_pcx_pkt_tmp <= lmq2_q
    lmq2_se <= lit(0, width: 1)
    lmq2_si <= lit(0, width: 65)
    lmq3_clkbuf_enb_l <= (~lmq_enable[3])
    lmq3_clkbuf_tmb_l <= (~se)
    lmq3_pcx_pkt_tmp <= lmq3_q
    lmq3_se <= lit(0, width: 1)
    lmq3_si <= lit(0, width: 65)
    lmq_pthrd_sel_sel0 <= ld_pcx_rq_sel[0]
    lmq_pthrd_sel_sel1 <= ld_pcx_rq_sel[1]
    lmq_pthrd_sel_sel2 <= ld_pcx_rq_sel[2]
    lmq_pthrd_sel_sel3 <= ld_pcx_rq_sel[3]
    lsu_byp_misc_sz_e <= lmq_dthrd_sel1_dout[1..0]
    lmq_ld_addr <= lmq_dthrd_sel1_dout[41..2]
    lmq_dthrd_sel1_in0 <= cat(lmq0_pcx_pkt[39..0], lmq0_pcx_pkt[41..40])
    lmq_dthrd_sel1_in1 <= cat(lmq1_pcx_pkt[39..0], lmq1_pcx_pkt[41..40])
    lmq_dthrd_sel1_in2 <= cat(lmq2_pcx_pkt[39..0], lmq2_pcx_pkt[41..40])
    lmq_dthrd_sel1_in3 <= cat(lmq3_pcx_pkt[39..0], lmq3_pcx_pkt[41..40])
    lmq_dthrd_sel1_sel0 <= dfq_byp_sel[0]
    lmq_dthrd_sel1_sel1 <= dfq_byp_sel[1]
    lmq_dthrd_sel1_sel2 <= dfq_byp_sel[2]
    lmq_dthrd_sel1_sel3 <= dfq_byp_sel[3]
    lsu_l2fill_sign_extend_m <= lmq_dthrd_sel2_dout[0]
    lsu_l2fill_bendian_m <= lmq_dthrd_sel2_dout[1]
    lmq_ld_rd1 <= lmq_dthrd_sel2_dout[6..2]
    lmq_dthrd_sel2_in0 <= cat(lmq0_pcx_pkt[58..54], lmq0_pcx_pkt[59], lmq0_pcx_pkt[60])
    lmq_dthrd_sel2_in1 <= cat(lmq1_pcx_pkt[58..54], lmq1_pcx_pkt[59], lmq1_pcx_pkt[60])
    lmq_dthrd_sel2_in2 <= cat(lmq2_pcx_pkt[58..54], lmq2_pcx_pkt[59], lmq2_pcx_pkt[60])
    lmq_dthrd_sel2_in3 <= cat(lmq3_pcx_pkt[58..54], lmq3_pcx_pkt[59], lmq3_pcx_pkt[60])
    lmq_dthrd_sel2_sel0 <= lmq_byp_misc_sel[0]
    lmq_dthrd_sel2_sel1 <= lmq_byp_misc_sel[1]
    lmq_dthrd_sel2_sel2 <= lmq_byp_misc_sel[2]
    lmq_dthrd_sel2_sel3 <= lmq_byp_misc_sel[3]
    tag_parity_m_din <= cat(
      dtag_wr_parity_7_0_din, dtag_wr_parity_15_8_din, dtag_wr_parity_23_16_din,
      dtag_wr_parity_28_24_din, lsu_dfq_ld_vld, dtag_wr_parity_28_24_with_invrt
    )
    dtag_wr_parity_28_24_with_invrt_m <= tag_parity_m_q[0]
    lsu_dfq_ld_vld_m <= tag_parity_m_q[1]
    dtag_wr_parity_28_24_m <= tag_parity_m_q[2]
    dtag_wr_parity_23_16_m <= tag_parity_m_q[3]
    dtag_wr_parity_15_8_m <= tag_parity_m_q[4]
    dtag_wr_parity_7_0_m <= tag_parity_m_q[5]
    tag_parity_m_se <= lit(0, width: 1)
    tag_parity_m_si <= lit(0, width: 6)
    tag_stgm_se <= lit(0, width: 1)
    tag_stgm_si <= lit(0, width: 29)
    st_rs3_data_m <= rs3_stgm_q
    rs3_stgm_se <= lit(0, width: 1)
    rs3_stgm_si <= lit(0, width: 64)
    st_rs3_data_g <= rs3_stgg_q
    rs3_stgg_se <= lit(0, width: 1)
    rs3_stgg_si <= lit(0, width: 64)
    mx_atm_byte_g_7_0_sel0 <= lsu_atomic_pkt2_bsel_g[2]
    mx_atm_byte_g_7_0_sel1 <= lsu_atomic_pkt2_bsel_g[1]
    mx_atm_byte_g_7_0_sel2 <= lsu_atomic_pkt2_bsel_g[0]
    mx_atm_byte_g_15_8_sel0 <= lsu_atomic_pkt2_bsel_g[2]
    mx_atm_byte_g_15_8_sel1 <= lsu_atomic_pkt2_bsel_g[1]
    mx_atm_byte_g_15_8_sel2 <= lsu_atomic_pkt2_bsel_g[0]
    mx_atm_byte_g_23_16_sel0 <= lsu_atomic_pkt2_bsel_g[2]
    mx_atm_byte_g_23_16_sel1 <= lsu_atomic_pkt2_bsel_g[1]
    mx_atm_byte_g_23_16_sel2 <= lsu_atomic_pkt2_bsel_g[0]
    mx_atm_byte_g_31_24_sel0 <= lsu_atomic_pkt2_bsel_g[2]
    mx_atm_byte_g_31_24_sel1 <= lsu_atomic_pkt2_bsel_g[1]
    mx_atm_byte_g_31_24_sel2 <= lsu_atomic_pkt2_bsel_g[0]
    mx_atm_byte_g_39_32_sel0 <= lsu_atomic_pkt2_bsel_g[2]
    mx_atm_byte_g_39_32_sel1 <= lsu_atomic_pkt2_bsel_g[1]
    mx_atm_byte_g_39_32_sel2 <= lsu_atomic_pkt2_bsel_g[0]
    mx_atm_byte_g_47_40_sel0 <= lsu_atomic_pkt2_bsel_g[2]
    mx_atm_byte_g_47_40_sel1 <= lsu_atomic_pkt2_bsel_g[1]
    mx_atm_byte_g_47_40_sel2 <= lsu_atomic_pkt2_bsel_g[0]
    mx_atm_byte_g_55_48_sel0 <= lsu_atomic_pkt2_bsel_g[2]
    mx_atm_byte_g_55_48_sel1 <= lsu_atomic_pkt2_bsel_g[1]
    mx_atm_byte_g_55_48_sel2 <= lsu_atomic_pkt2_bsel_g[0]
    mx_atm_byte_g_63_56_sel0 <= lsu_atomic_pkt2_bsel_g[2]
    mx_atm_byte_g_63_56_sel1 <= lsu_atomic_pkt2_bsel_g[1]
    mx_atm_byte_g_63_56_sel2 <= lsu_atomic_pkt2_bsel_g[0]
    lmq0_bypass_ldxa_data <= ldbyp0_ldxa_mx_dout
    ldbyp0_ldxa_mx_sel0 <= lmq_byp_ldxa_sel0_1hot_0_0
    ldbyp0_ldxa_mx_sel1 <= lmq_byp_ldxa_sel0_1hot_1_1
    ldbyp0_ldxa_mx_sel2 <= lmq_byp_ldxa_sel0_1hot_2_2
    lmq0_bypass_misc_data <= ldbyp0_data_mx_dout
    ldbyp0_data_mx_in0 <= stb_rdata_ramd[63..0]
    ldbyp0_data_mx_sel0 <= lmq_byp_data_sel0_1hot_0_0
    ldbyp0_data_mx_sel1 <= lmq_byp_data_sel0_1hot_1_1
    ldbyp0_data_mx_sel2 <= lmq_byp_data_sel0_1hot_2_2
    ldbyp0_data_mx_sel3 <= lmq_byp_data_sel0_1hot_3_3
    lmq0_bypass_data_in <= ldbyp0_fmx_dout
    ldbyp0_fmx_sel0 <= (~lmq_byp_data_fmx_sel[0])
    ldbyp0_fmx_sel1 <= lmq_byp_data_fmx_sel[0]
    ldbyp0_data_clkbuf_enb_l <= (~lmq_byp_data_en_w2[0])
    ldbyp0_data_clkbuf_tmb_l <= (~se)
    lmq0_bypass_data <= ldbyp0_data_ff_q
    ldbyp0_data_ff_se <= lit(0, width: 1)
    ldbyp0_data_ff_si <= lit(0, width: 64)
    lmq1_bypass_ldxa_data <= ldbyp1_ldxa_mx_dout
    ldbyp1_ldxa_mx_sel0 <= lmq_byp_ldxa_sel1_1hot_0_0
    ldbyp1_ldxa_mx_sel1 <= lmq_byp_ldxa_sel1_1hot_1_1
    ldbyp1_ldxa_mx_sel2 <= lmq_byp_ldxa_sel1_1hot_2_2
    lmq1_bypass_misc_data <= ldbyp1_data_mx_dout
    ldbyp1_data_mx_in0 <= stb_rdata_ramd[63..0]
    ldbyp1_data_mx_sel0 <= lmq_byp_data_sel1_1hot_0_0
    ldbyp1_data_mx_sel1 <= lmq_byp_data_sel1_1hot_1_1
    ldbyp1_data_mx_sel2 <= lmq_byp_data_sel1_1hot_2_2
    ldbyp1_data_mx_sel3 <= lmq_byp_data_sel1_1hot_3_3
    lmq1_bypass_data_in <= ldbyp1_fmx_dout
    ldbyp1_fmx_sel0 <= (~lmq_byp_data_fmx_sel[1])
    ldbyp1_fmx_sel1 <= lmq_byp_data_fmx_sel[1]
    ldbyp1_data_clkbuf_enb_l <= (~lmq_byp_data_en_w2[1])
    ldbyp1_data_clkbuf_tmb_l <= (~se)
    lmq1_bypass_data <= ldbyp1_data_ff_q
    ldbyp1_data_ff_se <= lit(0, width: 1)
    ldbyp1_data_ff_si <= lit(0, width: 64)
    lmq2_bypass_ldxa_data <= ldbyp2_data_mx_dout
    ldbyp2_data_mx_sel0 <= lmq_byp_ldxa_sel2_1hot_0_0
    ldbyp2_data_mx_sel1 <= lmq_byp_ldxa_sel2_1hot_1_1
    ldbyp2_data_mx_sel2 <= lmq_byp_ldxa_sel2_1hot_2_2
    lmq2_bypass_misc_data <= ldbyp2_ldxa_mx_dout
    ldbyp2_ldxa_mx_in0 <= stb_rdata_ramd[63..0]
    ldbyp2_ldxa_mx_sel0 <= lmq_byp_data_sel2_1hot_0_0
    ldbyp2_ldxa_mx_sel1 <= lmq_byp_data_sel2_1hot_1_1
    ldbyp2_ldxa_mx_sel2 <= lmq_byp_data_sel2_1hot_2_2
    ldbyp2_ldxa_mx_sel3 <= lmq_byp_data_sel2_1hot_3_3
    lmq2_bypass_data_in <= ldbyp2_fmx_dout
    ldbyp2_fmx_sel0 <= (~lmq_byp_data_fmx_sel[2])
    ldbyp2_fmx_sel1 <= lmq_byp_data_fmx_sel[2]
    ldbyp2_data_clkbuf_enb_l <= (~lmq_byp_data_en_w2[2])
    ldbyp2_data_clkbuf_tmb_l <= (~se)
    lmq2_bypass_data <= ldbyp2_data_ff_q
    ldbyp2_data_ff_se <= lit(0, width: 1)
    ldbyp2_data_ff_si <= lit(0, width: 64)
    lmq3_bypass_ldxa_data <= ldbyp3_data_mx_dout
    ldbyp3_data_mx_sel0 <= lmq_byp_ldxa_sel3_1hot_0_0
    ldbyp3_data_mx_sel1 <= lmq_byp_ldxa_sel3_1hot_1_1
    ldbyp3_data_mx_sel2 <= lmq_byp_ldxa_sel3_1hot_2_2
    lmq3_bypass_misc_data <= ldbyp3_ldxa_mx_dout
    ldbyp3_ldxa_mx_in0 <= stb_rdata_ramd[63..0]
    ldbyp3_ldxa_mx_sel0 <= lmq_byp_data_sel3_1hot_0_0
    ldbyp3_ldxa_mx_sel1 <= lmq_byp_data_sel3_1hot_1_1
    ldbyp3_ldxa_mx_sel2 <= lmq_byp_data_sel3_1hot_2_2
    ldbyp3_ldxa_mx_sel3 <= lmq_byp_data_sel3_1hot_3_3
    lmq3_bypass_data_in <= ldbyp3_fmx_dout
    ldbyp3_fmx_sel0 <= (~lmq_byp_data_fmx_sel[3])
    ldbyp3_fmx_sel1 <= lmq_byp_data_fmx_sel[3]
    ldbyp3_data_clkbuf_enb_l <= (~lmq_byp_data_en_w2[3])
    ldbyp3_data_clkbuf_tmb_l <= (~se)
    lmq3_bypass_data <= ldbyp3_data_ff_q
    ldbyp3_data_ff_se <= lit(0, width: 1)
    ldbyp3_data_ff_si <= lit(0, width: 64)
    cas_pkt2_data <= ld_byp_cas_mx_dout
    ld_byp_cas_mx_sel0 <= ld_pcx_rq_sel[0]
    ld_byp_cas_mx_sel1 <= ld_pcx_rq_sel[1]
    ld_byp_cas_mx_sel2 <= ld_pcx_rq_sel[2]
    ld_byp_cas_mx_sel3 <= ld_pcx_rq_sel[3]
    tlb_st_data <= tlb_st_mx_dout
    tlb_st_mx_sel0 <= lsu_tlb_st_sel_m[0]
    tlb_st_mx_sel1 <= lsu_tlb_st_sel_m[1]
    tlb_st_mx_sel2 <= lsu_tlb_st_sel_m[2]
    tlb_st_mx_sel3 <= lsu_tlb_st_sel_m[3]
    tlb_st_data_d1 <= std_d1_q
    std_d1_se <= lit(0, width: 1)
    std_d1_si <= lit(0, width: 64)
    asid_clkbuf_tmb_l <= (~se)
    ifu_std_d1_din <= tlb_st_data[47..0]
    lsu_ifu_stxa_data <= ifu_std_d1_q
    ifu_std_d1_se <= lit(0, width: 1)
    ifu_std_d1_si <= lit(0, width: 48)
    lsu_diagnstc_wr_data_e <= diag_st_mx_dout
    diag_st_mx_sel0 <= lsu_diagnstc_data_sel_1hot_0_0
    diag_st_mx_sel1 <= lsu_diagnstc_data_sel_1hot_1_1
    diag_st_mx_sel2 <= lsu_diagnstc_data_sel_1hot_2_2
    diag_st_mx_sel3 <= lsu_diagnstc_data_sel_1hot_3_3
    cacherd_clkbuf_enb_l <= (~lsu_ramtest_rd_w)
    cacherd_clkbuf_tmb_l <= (~se)
    cache_rdata_w <= cacherd_sel_dout
    cacherd_sel_sel0 <= (~lsu_dcache_iob_rd_w)
    cache_rdata_w2 <= cachedata_q
    cachedata_se <= lit(0, width: 1)
    cachedata_si <= lit(0, width: 64)
    mx_fwd_full_pcxpkt_in0 <= cat(lit(0, width: 20), lsu_iobrdge_rd_data)
    mx_fwd_full_pcxpkt_in2 <= lsu_pcx_fwd_pkt[63..0]
    mx_fwd_full_pcxpkt_sel0 <= lsu_iobrdge_rply_data_sel[0]
    mx_fwd_full_pcxpkt_sel1 <= lsu_iobrdge_rply_data_sel[1]
    mx_fwd_full_pcxpkt_sel2 <= lsu_iobrdge_rply_data_sel[2]
    spu_lsu_ldst_pckt_d1 <= ff_spu_lsu_ldst_pckt_d1_q
    ff_spu_lsu_ldst_pckt_d1_se <= lit(0, width: 1)
    ff_spu_lsu_ldst_pckt_d1_si <= lit(0, width: 124)
    fwd_int_fp_pcx_pkt <= mux_fwd_int_fp_pcx_pkt_dout
    mux_fwd_int_fp_pcx_pkt_sel0 <= fwd_int_fp_pcx_mx_sel[0]
    mux_fwd_int_fp_pcx_pkt_sel1 <= fwd_int_fp_pcx_mx_sel[1]
    mux_fwd_int_fp_pcx_pkt_sel2 <= fwd_int_fp_pcx_mx_sel[2]
    pcx_pkt_data <= pcx_pkt_src_dout
    pcx_pkt_src_in0 <= cat(
      lmq_pthrd_sel_dout[64], lit(0, width: 2), lmq_pthrd_sel_dout[47..45], lmq_pthrd_sel_dout[44],
      const_cpuid, ld_pcx_thrd, lsu_pcx_ld_dtag_perror_w2, lmq_pthrd_sel_dout[62],
      lmq_pthrd_sel_dout[63], lmq_pthrd_sel_dout[43..42], lsu_pcx_rq_sz_b3, lmq_pthrd_sel_dout[41..6],
      bld_addr_b54, lmq_pthrd_sel_dout[3..0], cas_pkt2_data
    )
    pcx_pkt_src_in1 <= cat(
      store_pcx_pkt[114], lit(0, width: 1), store_pcx_pkt[107], store_pcx_pkt[113..111],
      store_pcx_pkt[110], const_cpuid, store_pcx_pkt[109..108], lit(0, width: 1), stb_rdata_ramd[70],
      stb_rdata_ramd[75], lit(0, width: 2), lit(0, width: 1), store_pcx_pkt[105..0]
    )
    pcx_pkt_src_sel0 <= pcx_pkt_src_sel[0]
    pcx_pkt_src_sel1 <= pcx_pkt_src_sel[1]
    pcx_pkt_src_sel2 <= pcx_pkt_src_sel[2]
    pcx_pkt_src_sel3 <= pcx_pkt_src_sel[3]
    spc_pcx_data_pa <= pcx_xmit_ff_q
    pcx_xmit_ff_se <= lit(0, width: 1)
    pcx_xmit_ff_si <= lit(0, width: 124)
    stg_icindx_din <= cat(pcx_pkt_data[75..69], pcx_pkt_data[113..112])
    lsu_ifu_ld_pcxpkt_tid <= stg_icindx_q[1..0]
    lsu_ifu_ld_icache_index <= stg_icindx_q[8..2]
    stg_icindx_se <= lit(0, width: 1)
    stg_icindx_si <= lit(0, width: 9)
    clkbf_va_wtchpt0_tmb_l <= (~se)
    va_wtchpt0_addr <= va_wtchpt0_ff_q
    va_wtchpt0_ff_se <= lit(0, width: 1)
    va_wtchpt0_ff_si <= lit(0, width: 45)
    clkbf_va_wtchpt1_tmb_l <= (~se)
    va_wtchpt1_addr <= va_wtchpt1_ff_q
    va_wtchpt1_ff_se <= lit(0, width: 1)
    va_wtchpt1_ff_si <= lit(0, width: 45)
    clkbf_va_wtchpt2_tmb_l <= (~se)
    va_wtchpt2_addr <= va_wtchpt2_ff_q
    va_wtchpt2_ff_se <= lit(0, width: 1)
    va_wtchpt2_ff_si <= lit(0, width: 45)
    clkbf_va_wtchpt3_tmb_l <= (~se)
    va_wtchpt3_addr <= va_wtchpt3_ff_q
    va_wtchpt3_ff_se <= lit(0, width: 1)
    va_wtchpt3_ff_si <= lit(0, width: 45)
    va_wtchpt_addr <= va_wtchpt_mx_m_dout
    lsu_va_wtchpt_addr <= va_wtchpt_mx_g_dout
    ld_byp_data_m <= ld_byp_mx_dout
    ld_byp_mx_sel0 <= ld_thrd_byp_sel_m[0]
    ld_byp_mx_sel1 <= ld_thrd_byp_sel_m[1]
    ld_byp_mx_sel2 <= ld_thrd_byp_sel_m[2]
    ld_byp_mx_sel3 <= ld_thrd_byp_sel_m[3]
    dtag_wdata_m_29_29 <= mux((~(lsu_dfq_ld_vld_m | sehold)), dtag_wr_parity_with_invrt, dtag_wr_parity)
    dtag_wdata_m <= cat(dtag_wdata_m_29_29, tag_stgm_q)
    lmq_byp_ldxa_sel0_1hot_0_0 <= (lmq_byp_ldxa_sel0[0] & (~rst_tri_en))
    lmq_byp_ldxa_sel0_1hot_1_1 <= (lmq_byp_ldxa_sel0[1] & (~rst_tri_en))
    lmq_byp_ldxa_sel0_1hot_2_2 <= (lmq_byp_ldxa_sel0[2] | rst_tri_en)
    lmq_byp_ldxa_sel0_1hot <= cat(lmq_byp_ldxa_sel0_1hot_2_2, lmq_byp_ldxa_sel0_1hot_1_1, lmq_byp_ldxa_sel0_1hot_0_0)
    lmq_byp_data_sel0_1hot_0_0 <= lmq_byp_data_sel0[0]
    lmq_byp_data_sel0_1hot_1_1 <= lmq_byp_data_sel0[1]
    lmq_byp_data_sel0_1hot_2_2 <= lmq_byp_data_sel0[2]
    lmq_byp_data_sel0_1hot_3_3 <= lmq_byp_data_sel0[3]
    lmq_byp_data_sel0_1hot <= cat(
      lmq_byp_data_sel0_1hot_3_3, lmq_byp_data_sel0_1hot_2_2, lmq_byp_data_sel0_1hot_1_1,
      lmq_byp_data_sel0_1hot_0_0
    )
    lmq_byp_ldxa_sel1_1hot_0_0 <= (lmq_byp_ldxa_sel1[0] & (~rst_tri_en))
    lmq_byp_ldxa_sel1_1hot_1_1 <= (lmq_byp_ldxa_sel1[1] & (~rst_tri_en))
    lmq_byp_ldxa_sel1_1hot_2_2 <= (lmq_byp_ldxa_sel1[2] | rst_tri_en)
    lmq_byp_ldxa_sel1_1hot <= cat(lmq_byp_ldxa_sel1_1hot_2_2, lmq_byp_ldxa_sel1_1hot_1_1, lmq_byp_ldxa_sel1_1hot_0_0)
    lmq_byp_data_sel1_1hot_0_0 <= lmq_byp_data_sel1[0]
    lmq_byp_data_sel1_1hot_1_1 <= lmq_byp_data_sel1[1]
    lmq_byp_data_sel1_1hot_2_2 <= lmq_byp_data_sel1[2]
    lmq_byp_data_sel1_1hot_3_3 <= lmq_byp_data_sel1[3]
    lmq_byp_data_sel1_1hot <= cat(
      lmq_byp_data_sel1_1hot_3_3, lmq_byp_data_sel1_1hot_2_2, lmq_byp_data_sel1_1hot_1_1,
      lmq_byp_data_sel1_1hot_0_0
    )
    lmq_byp_ldxa_sel2_1hot_0_0 <= (lmq_byp_ldxa_sel2[0] & (~rst_tri_en))
    lmq_byp_ldxa_sel2_1hot_1_1 <= (lmq_byp_ldxa_sel2[1] & (~rst_tri_en))
    lmq_byp_ldxa_sel2_1hot_2_2 <= (lmq_byp_ldxa_sel2[2] | rst_tri_en)
    lmq_byp_ldxa_sel2_1hot <= cat(lmq_byp_ldxa_sel2_1hot_2_2, lmq_byp_ldxa_sel2_1hot_1_1, lmq_byp_ldxa_sel2_1hot_0_0)
    lmq_byp_data_sel2_1hot_0_0 <= lmq_byp_data_sel2[0]
    lmq_byp_data_sel2_1hot_1_1 <= lmq_byp_data_sel2[1]
    lmq_byp_data_sel2_1hot_2_2 <= lmq_byp_data_sel2[2]
    lmq_byp_data_sel2_1hot_3_3 <= lmq_byp_data_sel2[3]
    lmq_byp_data_sel2_1hot <= cat(
      lmq_byp_data_sel2_1hot_3_3, lmq_byp_data_sel2_1hot_2_2, lmq_byp_data_sel2_1hot_1_1,
      lmq_byp_data_sel2_1hot_0_0
    )
    lmq_byp_ldxa_sel3_1hot_0_0 <= (lmq_byp_ldxa_sel3[0] & (~rst_tri_en))
    lmq_byp_ldxa_sel3_1hot_1_1 <= (lmq_byp_ldxa_sel3[1] & (~rst_tri_en))
    lmq_byp_ldxa_sel3_1hot_2_2 <= (lmq_byp_ldxa_sel3[2] | rst_tri_en)
    lmq_byp_ldxa_sel3_1hot <= cat(lmq_byp_ldxa_sel3_1hot_2_2, lmq_byp_ldxa_sel3_1hot_1_1, lmq_byp_ldxa_sel3_1hot_0_0)
    lmq_byp_data_sel3_1hot_0_0 <= lmq_byp_data_sel3[0]
    lmq_byp_data_sel3_1hot_1_1 <= lmq_byp_data_sel3[1]
    lmq_byp_data_sel3_1hot_2_2 <= lmq_byp_data_sel3[2]
    lmq_byp_data_sel3_1hot_3_3 <= lmq_byp_data_sel3[3]
    lmq_byp_data_sel3_1hot <= cat(
      lmq_byp_data_sel3_1hot_3_3, lmq_byp_data_sel3_1hot_2_2, lmq_byp_data_sel3_1hot_1_1,
      lmq_byp_data_sel3_1hot_0_0
    )
    lsu_diagnstc_data_sel_1hot_0_0 <= (lsu_diagnstc_data_sel[0] & (~rst_tri_en))
    lsu_diagnstc_data_sel_1hot_1_1 <= (lsu_diagnstc_data_sel[1] & (~rst_tri_en))
    lsu_diagnstc_data_sel_1hot_2_2 <= (lsu_diagnstc_data_sel[2] & (~rst_tri_en))
    lsu_diagnstc_data_sel_1hot_3_3 <= (lsu_diagnstc_data_sel[3] | rst_tri_en)
    lsu_diagnstc_data_sel_1hot <= cat(
      lsu_diagnstc_data_sel_1hot_3_3, lsu_diagnstc_data_sel_1hot_2_2, lsu_diagnstc_data_sel_1hot_1_1,
      lsu_diagnstc_data_sel_1hot_0_0
    )
    ifu_full_pcx_pkt_e_103_64 <= ifu_pcx_pkt_e[39..0]
    ifu_full_pcx_pkt_e_108_107 <= ifu_pcx_pkt_e[43..42]
    ifu_full_pcx_pkt_e_111_111 <= ifu_pcx_pkt_e[50]
    ifu_full_pcx_pkt_e_113_112 <= ifu_pcx_pkt_e[41..40]
    ifu_full_pcx_pkt_e_117_117 <= ifu_pcx_pkt_e[49]
    ifu_full_pcx_pkt_e_122_118 <= ifu_pcx_pkt_e[48..44]
    ifu_full_pcx_pkt_e_123_123 <= ifu_pcx_pkt_e[51]
    ifu_full_pcx_pkt_e <= cat(
      ifu_full_pcx_pkt_e_123_123, ifu_full_pcx_pkt_e_122_118, ifu_full_pcx_pkt_e_117_117, const_cpuid,
      ifu_full_pcx_pkt_e_113_112, ifu_full_pcx_pkt_e_111_111, lit(0, width: 2),
      ifu_full_pcx_pkt_e_108_107, lit(0, width: 3), ifu_full_pcx_pkt_e_103_64, lit(0, width: 64)
    )
    intrpt_full_pcxpkt_63_0 <= cat(lit(0, width: 46), tlu_lsu_pcxpkt[17..0])
    intrpt_full_pcxpkt_113_112 <= tlu_lsu_pcxpkt[19..18]
    intrpt_full_pcxpkt_116_114 <= tlu_lsu_pcxpkt[12..10]
    intrpt_full_pcxpkt_122_118 <= tlu_lsu_pcxpkt[24..20]
    intrpt_full_pcxpkt_123_123 <= tlu_lsu_pcxpkt[25]
    intrpt_full_pcxpkt <= cat(
      intrpt_full_pcxpkt_123_123, intrpt_full_pcxpkt_122_118, lit(0, width: 1),
      intrpt_full_pcxpkt_116_114, intrpt_full_pcxpkt_113_112, lit(0, width: 3), lit(0, width: 2),
      lit(0, width: 3), lit(0, width: 40), intrpt_full_pcxpkt_63_0
    )
    fpop_full_pcxpkt_63_0 <= ffu_lsu_data[63..0]
    fpop_full_pcxpkt_67_64 <= ffu_lsu_data[67..64]
    fpop_full_pcxpkt_79_72 <= ffu_lsu_data[75..68]
    fpop_full_pcxpkt_113_112 <= ffu_lsu_data[77..76]
    fpop_full_pcxpkt_122_118 <= cat(lit(5, width: 4), ffu_lsu_data[78])
    fpop_full_pcxpkt_123_123 <= ffu_lsu_data[80]
    fpop_full_pcxpkt <= cat(
      fpop_full_pcxpkt_123_123, fpop_full_pcxpkt_122_118, lit(0, width: 1), const_cpuid,
      fpop_full_pcxpkt_113_112, lit(0, width: 8), lit(0, width: 24), fpop_full_pcxpkt_79_72,
      lit(0, width: 4), fpop_full_pcxpkt_67_64, fpop_full_pcxpkt_63_0
    )
    fwd_full_pcxpkt_103_64 <= lsu_pcx_fwd_pkt[103..64]
    fwd_full_pcxpkt_111_104 <= cat(lit(0, width: 6), lsu_fwd_rply_sz1_unc, lit(1, width: 1))
    fwd_full_pcxpkt_116_114 <= lsu_pcx_fwd_pkt[106..104]
    fwd_full_pcxpkt_117_117 <= lsu_pcx_fwd_pkt[107]
    fwd_full_pcxpkt_122_118 <= cat(lit(3, width: 3), lsu_pcx_fwd_reply, (~lsu_pcx_fwd_reply))
    fwd_full_pcxpkt <= cat(
      lit(1, width: 1), fwd_full_pcxpkt_122_118, fwd_full_pcxpkt_117_117, fwd_full_pcxpkt_116_114,
      lit(0, width: 2), fwd_full_pcxpkt_111_104, fwd_full_pcxpkt_103_64, mx_fwd_full_pcxpkt_dout
    )
    stb_pcx_pkt_63_0 <= stb_rdata_ramd[63..0]
    stb_pcx_pkt_103_64 <= cat(stb_rdata_ramc, stb_rdata_ramd[67..64])
    stb_pcx_pkt_105_104 <= stb_rdata_ramd[69..68]
    stb_pcx_pkt_107_107 <= stb_rdata_ramd[71]
    stb_pcx_pkt_110_110 <= ((stb_rdata_ramd[74] | stb_rdata_ramd[73]) | stb_rdata_ramd[71])
    stb_pcx_pkt_113_111 <= stb_rdata_ramd[74..72]
    stb_pcx_pkt <= cat(
      lsu_stb_pcx_rvld_d1, stb_pcx_pkt_113_111, stb_pcx_pkt_110_110, lsu_stb_rd_tid,
      stb_pcx_pkt_107_107, lit(0, width: 1), stb_pcx_pkt_105_104, stb_pcx_pkt_103_64,
      stb_pcx_pkt_63_0
    )
    load_pcx_pkt <= cat(lit(0, width: 1), lmq_pthrd_sel_dout)
    atm_byte_g <= cat(
      mx_atm_byte_g_63_56_dout, mx_atm_byte_g_55_48_dout, mx_atm_byte_g_47_40_dout,
      mx_atm_byte_g_39_32_dout, mx_atm_byte_g_31_24_dout, mx_atm_byte_g_23_16_dout,
      mx_atm_byte_g_15_8_dout, mx_atm_byte_g_7_0_dout
    )
    so <= lit(0, width: 1)
  end
end
