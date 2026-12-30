# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: tlu_mmu_dp.v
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

# design/sys/iop/sparc/tlu/rtl/tlu_mmu_dp.v:43 (fixed configuration)
class TluMmuDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_mmu_dp"
  end

  output :tlu_dtsb_split_w2
  output :tlu_dtsb_size_w2, width: 4
  output :tlu_dtag_access_w2, width: 35
  output :tlu_itsb_split_w2
  output :tlu_itsb_size_w2, width: 4
  output :tlu_itlb_tte_tag_w2, width: 59
  output :tlu_itlb_tte_data_w2, width: 43
  output :tlu_dtlb_tte_tag_w2, width: 59
  output :tlu_dtlb_tte_data_w2, width: 43
  output :tlu_idtlb_dmp_key_g, width: 41
  output :tlu_dsfsr_flt_vld, width: 4
  output :tlu_isfsr_flt_vld, width: 4
  output :mra_wdata, width: 156
  output :tlu_ctxt_cfg_w2, width: 6
  output :tlu_tag_access_ctxt_g, width: 13
  output :lsu_exu_ldxa_data_g, width: 64
  output :so
  output :tlu_tsb_base_w2_d1, width: 35
  input :tlu_addr_msk_g
  input :dmmu_any_sfsr_wr
  input :dmmu_sfsr_wr_en_l, width: 4
  input :dmmu_sfar_wr_en_l, width: 4
  input :immu_any_sfsr_wr
  input :immu_sfsr_wr_en_l, width: 4
  input :tlu_lng_ltncy_en_l
  input :lsu_tlu_dside_ctxt_m, width: 13
  input :lsu_tlu_pctxt_m, width: 13
  input :tlu_tag_access_ctxt_sel_m, width: 3
  input :lsu_tlu_st_rs3_data_b63t59_g, width: 5
  input :lsu_tlu_st_rs3_data_b47t0_g, width: 48
  input :exu_lsu_ldst_va_e, width: 48
  input :tlu_idtsb_8k_ptr, width: 48
  input :lsu_tlu_tlb_dmp_va_m, width: 35
  input :ifu_tlu_pc_m, width: 35
  input :tlu_slxa_thrd_sel, width: 4
  input :tlu_tte_tag_g, width: 3
  input :tlu_dmp_key_vld_g, width: 5
  input :tlb_access_rst_l
  input :tag_access_wdata_sel, width: 3
  input :mra_rdata, width: 150
  input :tlu_admp_key_sel
  input :tlu_isfsr_din_g, width: 24
  input :tlu_dsfsr_din_g, width: 24
  input :tlu_tte_wr_pid_g, width: 3
  input :tlu_tte_real_g
  input :tlu_ldxa_l1mx1_sel, width: 4
  input :tlu_ldxa_l1mx2_sel, width: 4
  input :tlu_ldxa_l2mx1_sel, width: 3
  input :rclk
  input :grst_l
  input :arst_l
  input :tlu_tlb_tag_invrt_parity
  input :tlu_tlb_data_invrt_parity
  input :tlu_sun4r_tte_g
  input :tlu_tsb_rd_ps0_sel
  input :si
  input :se
  input :tlu_tlb_access_en_l_d1

  wire :ldst_va_m, width: 48
  wire :ldst_va_g, width: 48
  wire :st_rs3_data_b63t59_g, width: 5
  wire :st_rs3_data_b39t8_g, width: 32
  wire :st_rs3_data_b6t1_g, width: 6
  wire :tag_target, width: 64
  wire :dtag_access_w2, width: 35
  wire :dsfsr, width: 24
  wire :isfsr, width: 24
  wire :dsfsr0, width: 24
  wire :isfsr0, width: 24
  wire :dsfsr1, width: 24
  wire :isfsr1, width: 24
  wire :dsfsr2, width: 24
  wire :isfsr2, width: 24
  wire :dsfsr3, width: 24
  wire :isfsr3, width: 24
  wire :dsfar, width: 48
  wire :dsfar0, width: 48
  wire :dsfar1, width: 48
  wire :dsfar2, width: 48
  wire :dsfar3, width: 48
  wire :dsfsr_din, width: 24
  wire :isfsr_din, width: 24
  wire :dmp_key, width: 41
  wire :tag_access_w2, width: 48
  wire :idtte_data_w2, width: 42
  wire :tlb_access0_clk
  wire :tlb_access1_clk
  wire :idtlb_dmp_key_pend, width: 41
  wire :tag_access_wdata, width: 48
  wire :tag_access_ctxt_m, width: 13
  wire :tag_access_ctxt_g, width: 13
  wire :idtte_tag_b58t55_g, width: 4
  wire :idtte_tag_b53t0_g, width: 54
  wire :idtte_tag_b58t55_w2, width: 4
  wire :idtte_tag_b53t0_w2, width: 54
  wire :idtte_data_g, width: 42
  wire :tlb_dmp_va_g, width: 35
  wire :ldxa_l1mx1_dout_e, width: 48
  wire :ldxa_l1mx1_dout_m, width: 48
  wire :clk
  wire :rst_l
  wire :pc_g, width: 35
  wire :tlu_dmp_key_vld_d1, width: 5
  wire :tlb_dmp_va_d1, width: 35
  wire :tlu_tte_tag_d1, width: 3
  wire :tlu_tte_wr_pid_d1, width: 3
  wire :tlu_tte_real_d1
  wire :tlu_tlb_tag_invrt_parity_d1
  wire :dmp_va_d1, width: 35
  wire :dmp_key_vld_d1, width: 6
  wire :tlb_access2_clk
  wire :ldst_va_masked_g, width: 16
  wire :dsfar_wdata, width: 48
  wire :tsb_ps0, width: 48
  wire :tsb_ps1, width: 48
  wire :ptr_ctxt_cfg, width: 6
  wire :tsb_base, width: 35
  wire :idtte_tag_vld_g
  wire :idtte_tag_vld_d1
  wire :idtte_tag_lock_g
  wire :idtte_tag_lock_d1
  wire :tlb_access3_clk
  wire :idtte_data_sun4r_g, width: 42
  wire :idtte_data_sun4v_g, width: 42
  wire :parity_tag
  wire :parity_data
  wire :parity_tag_d1
  wire :parity_data_d1
  wire :tlu_tlb_tag_invrt_parity_d2
  wire :tlu_tlb_data_invrt_parity_d1
  wire :dsfar_din, width: 48
  wire :dsfar0_clk
  wire :dsfar1_clk
  wire :dsfar2_clk
  wire :dsfar3_clk
  wire :dsfsr0_clk
  wire :dsfsr1_clk
  wire :dsfsr2_clk
  wire :dsfsr3_clk
  wire :isfsr0_clk
  wire :isfsr1_clk
  wire :isfsr2_clk
  wire :isfsr3_clk
  wire :ldxa_l1mx1_dout_final, width: 64
  wire :ldxa_l1mx2_dout, width: 48
  wire :tlu_ldxa_data_m, width: 64
  wire :rstff_si
  wire :stg_w_q, width: 35
  wire :stg_w_se
  wire :stg_w_si, width: 35
  wire :stg_m_q, width: 48
  wire :stg_m_se
  wire :stg_m_si, width: 48
  wire :stg_g_q, width: 48
  wire :stg_g_se
  wire :stg_g_si, width: 48
  wire :dstg_g_q, width: 35
  wire :dstg_g_se
  wire :dstg_g_si, width: 35
  wire :dstg_d1_din, width: 40
  wire :dstg_d1_q, width: 40
  wire :dstg_d1_se
  wire :dstg_d1_si, width: 40
  wire :dmp_key_sel_dout, width: 41
  wire :dmp_key_sel_in0, width: 41
  wire :dmp_key_sel_in1, width: 41
  wire :clkbf_dmpky_tmb_l
  wire :stg_w2_q, width: 41
  wire :stg_w2_se
  wire :stg_w2_si, width: 41
  wire :tag_acc_ctxtmx_dout, width: 13
  wire :tag_acc_ctxtmx_in1, width: 13
  wire :tag_acc_ctxtmx_sel0
  wire :tag_acc_ctxtmx_sel1
  wire :tag_acc_ctxtmx_sel2
  wire :ctxt_stgg_q, width: 13
  wire :ctxt_stgg_se
  wire :ctxt_stgg_si, width: 13
  wire :dtag_access_dsel_dout, width: 48
  wire :dtag_access_dsel_in0, width: 48
  wire :dtag_access_dsel_in1, width: 48
  wire :dtag_access_dsel_sel0
  wire :dtag_access_dsel_sel1
  wire :dtag_access_dsel_sel2
  wire :dsfar_dsel_dout, width: 48
  wire :dsfar_dsel_in0, width: 48
  wire :pctxt_stgm_din, width: 6
  wire :pctxt_stgm_q, width: 6
  wire :pctxt_stgm_se
  wire :pctxt_stgm_si, width: 6
  wire :tsbbase_stgm_q, width: 35
  wire :tsbbase_stgm_se
  wire :tsbbase_stgm_si, width: 35
  wire :clkbf_idttetg_tmb_l
  wire :stgd1_idttetg_din, width: 10
  wire :stgd1_idttetg_q, width: 10
  wire :stgd1_idttetg_se
  wire :stgd1_idttetg_si, width: 10
  wire :clkbf_ttetg_tmb_l
  wire :stgw2_ttetg_din, width: 58
  wire :stgw2_ttetg_q, width: 58
  wire :stgw2_ttetg_se
  wire :stgw2_ttetg_si, width: 58
  wire :clkbf_ttedt_tmb_l
  wire :stgw2_ttedt_q, width: 42
  wire :stgw2_ttedt_se
  wire :stgw2_ttedt_si, width: 42
  wire :stgw2_ttetgpar_se
  wire :stgw2_ttetgpar_si
  wire :stgw2_ttedtpar_se
  wire :stgw2_ttedtpar_si
  wire :stg_partd_din, width: 2
  wire :stg_partd_q, width: 2
  wire :stg_partd_se
  wire :stg_partd_si, width: 2
  wire :clkbf_dsfar0_enb_l
  wire :clkbf_dsfar0_tmb_l
  wire :dsfar0_ff_q, width: 48
  wire :dsfar0_ff_se
  wire :dsfar0_ff_si, width: 48
  wire :clkbf_dsfar1_enb_l
  wire :clkbf_dsfar1_tmb_l
  wire :dsfar1_ff_q, width: 48
  wire :dsfar1_ff_se
  wire :dsfar1_ff_si, width: 48
  wire :clkbf_dsfar2_enb_l
  wire :clkbf_dsfar2_tmb_l
  wire :dsfar2_ff_q, width: 48
  wire :dsfar2_ff_se
  wire :dsfar2_ff_si, width: 48
  wire :clkbf_dsfar3_enb_l
  wire :clkbf_dsfar3_tmb_l
  wire :dsfar3_ff_q, width: 48
  wire :dsfar3_ff_se
  wire :dsfar3_ff_si, width: 48
  wire :dsfar_mx_dout, width: 48
  wire :dsfar_mx_sel0
  wire :dsfar_mx_sel1
  wire :dsfar_mx_sel2
  wire :dsfar_mx_sel3
  wire :dsfsr_wdsel_dout, width: 24
  wire :dsfsr_wdsel_in1, width: 24
  wire :clkbf_dsfsr0_enb_l
  wire :clkbf_dsfsr0_tmb_l
  wire :dsfsr0_ff_din, width: 23
  wire :dsfsr0_ff_q, width: 23
  wire :dsfsr0_ff_se
  wire :dsfsr0_ff_si, width: 23
  wire :dsfsr0vld_ff_din
  wire :dsfsr0vld_ff_q
  wire :dsfsr0vld_ff_se
  wire :dsfsr0vld_ff_si
  wire :clkbf_dsfsr1_enb_l
  wire :clkbf_dsfsr1_tmb_l
  wire :dsfsr1_ff_din, width: 23
  wire :dsfsr1_ff_q, width: 23
  wire :dsfsr1_ff_se
  wire :dsfsr1_ff_si, width: 23
  wire :dsfsr1vld_ff_din
  wire :dsfsr1vld_ff_q
  wire :dsfsr1vld_ff_se
  wire :dsfsr1vld_ff_si
  wire :clkbf_dsfsr2_enb_l
  wire :clkbf_dsfsr2_tmb_l
  wire :dsfsr2_ff_din, width: 23
  wire :dsfsr2_ff_q, width: 23
  wire :dsfsr2_ff_se
  wire :dsfsr2_ff_si, width: 23
  wire :dsfsr2vld_ff_din
  wire :dsfsr2vld_ff_q
  wire :dsfsr2vld_ff_se
  wire :dsfsr2vld_ff_si
  wire :clkbf_dsfsr3_enb_l
  wire :clkbf_dsfsr3_tmb_l
  wire :dsfsr3_ff_din, width: 23
  wire :dsfsr3_ff_q, width: 23
  wire :dsfsr3_ff_se
  wire :dsfsr3_ff_si, width: 23
  wire :dsfsr3vld_ff_din
  wire :dsfsr3vld_ff_q
  wire :dsfsr3vld_ff_se
  wire :dsfsr3vld_ff_si
  wire :dsfsr_msel_dout, width: 24
  wire :dsfsr_msel_sel0_l
  wire :dsfsr_msel_sel1_l
  wire :dsfsr_msel_sel2_l
  wire :dsfsr_msel_sel3_l
  wire :isfsr_wdsel_dout, width: 24
  wire :isfsr_wdsel_in1, width: 24
  wire :clkbf_isfsr0_enb_l
  wire :clkbf_isfsr0_tmb_l
  wire :isfsr0_ff_din, width: 23
  wire :isfsr0_ff_q, width: 23
  wire :isfsr0_ff_se
  wire :isfsr0_ff_si, width: 23
  wire :isfsrvld0_ff_din
  wire :isfsrvld0_ff_q
  wire :isfsrvld0_ff_se
  wire :isfsrvld0_ff_si
  wire :clkbf_isfsr1_enb_l
  wire :clkbf_isfsr1_tmb_l
  wire :isfsr1_ff_din, width: 23
  wire :isfsr1_ff_q, width: 23
  wire :isfsr1_ff_se
  wire :isfsr1_ff_si, width: 23
  wire :isfsrvld1_ff_din
  wire :isfsrvld1_ff_q
  wire :isfsrvld1_ff_se
  wire :isfsrvld1_ff_si
  wire :clkbf_isfsr2_enb_l
  wire :clkbf_isfsr2_tmb_l
  wire :isfsr2_ff_din, width: 23
  wire :isfsr2_ff_q, width: 23
  wire :isfsr2_ff_se
  wire :isfsr2_ff_si, width: 23
  wire :isfsrvld2_ff_din
  wire :isfsrvld2_ff_q
  wire :isfsrvld2_ff_se
  wire :isfsrvld2_ff_si
  wire :clkbf_isfsr3_enb_l
  wire :clkbf_isfsr3_tmb_l
  wire :isfsr3_ff_din, width: 23
  wire :isfsr3_ff_q, width: 23
  wire :isfsr3_ff_se
  wire :isfsr3_ff_si, width: 23
  wire :isfsrvld3_ff_din
  wire :isfsrvld3_ff_q
  wire :isfsrvld3_ff_se
  wire :isfsrvld3_ff_si
  wire :isfsr_msel_dout, width: 24
  wire :isfsr_msel_sel0_l
  wire :isfsr_msel_sel1_l
  wire :isfsr_msel_sel2_l
  wire :isfsr_msel_sel3_l
  wire :ldxa_l1mx1_e_dout, width: 48
  wire :ldxa_l1mx1_e_sel0
  wire :ldxa_l1mx1_e_sel1
  wire :ldxa_l1mx1_e_sel2
  wire :l1mx1_ff_q, width: 48
  wire :l1mx1_ff_se
  wire :l1mx1_ff_si, width: 48
  wire :ldxa_l1mx2_dout_2, width: 48
  wire :ldxa_l1mx2_in0, width: 48
  wire :ldxa_l1mx2_in2, width: 48
  wire :ldxa_l1mx2_in3, width: 48
  wire :ldxa_l1mx2_sel0
  wire :ldxa_l1mx2_sel1
  wire :ldxa_l1mx2_sel2
  wire :ldxa_l1mx2_sel3
  wire :ldxa_fmx_dout, width: 64
  wire :ldxa_fmx_in1, width: 64
  wire :ldxa_fmx_in2, width: 64
  wire :ldxa_fmx_sel0
  wire :ldxa_fmx_sel1
  wire :ldxa_fmx_sel2
  wire :stgg_eldxa_q, width: 64
  wire :stgg_eldxa_se
  wire :stgg_eldxa_si, width: 64
  wire :tlu_dsfsr_flt_vld_0_0
  wire :tlu_dsfsr_flt_vld_1_1
  wire :tlu_dsfsr_flt_vld_2_2
  wire :tlu_dsfsr_flt_vld_3_3
  wire :tlu_isfsr_flt_vld_0_0
  wire :tlu_isfsr_flt_vld_1_1
  wire :tlu_isfsr_flt_vld_2_2
  wire :tlu_isfsr_flt_vld_3_3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :rst_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :stg_w, DffS163, SIZE: 35
  port :ifu_tlu_pc_m => [:stg_w, :din]
  port :clk => [:stg_w, :clk]
  port [:stg_w, :q] => :stg_w_q
  port :stg_w_se => [:stg_w, :se]
  port :stg_w_si => [:stg_w, :si]

  instance :stg_m, DffS144, SIZE: 48
  port :exu_lsu_ldst_va_e => [:stg_m, :din]
  port :clk => [:stg_m, :clk]
  port [:stg_m, :q] => :stg_m_q
  port :stg_m_se => [:stg_m, :se]
  port :stg_m_si => [:stg_m, :si]

  instance :stg_g, DffS144, SIZE: 48
  port :ldst_va_m => [:stg_g, :din]
  port :clk => [:stg_g, :clk]
  port [:stg_g, :q] => :stg_g_q
  port :stg_g_se => [:stg_g, :se]
  port :stg_g_si => [:stg_g, :si]

  instance :dstg_g, DffS163, SIZE: 35
  port :lsu_tlu_tlb_dmp_va_m => [:dstg_g, :din]
  port :clk => [:dstg_g, :clk]
  port [:dstg_g, :q] => :dstg_g_q
  port :dstg_g_se => [:dstg_g, :se]
  port :dstg_g_si => [:dstg_g, :si]

  instance :dstg_d1, DffS126, SIZE: 40
  port :dstg_d1_din => [:dstg_d1, :din]
  port :clk => [:dstg_d1, :clk]
  port [:dstg_d1, :q] => :dstg_d1_q
  port :dstg_d1_se => [:dstg_d1, :se]
  port :dstg_d1_si => [:dstg_d1, :si]

  instance :dmp_key_sel, DpMux2es375, SIZE: 41
  port [:dmp_key_sel, :dout] => :dmp_key_sel_dout
  port :dmp_key_sel_in0 => [:dmp_key_sel, :in0]
  port :dmp_key_sel_in1 => [:dmp_key_sel, :in1]
  port :tlu_admp_key_sel => [:dmp_key_sel, :sel]

  instance :clkbf_dmpky, ClkenBuf
  port [:clkbf_dmpky, :clk] => :tlb_access2_clk
  port :clk => [:clkbf_dmpky, :rclk]
  port :tlu_tlb_access_en_l_d1 => [:clkbf_dmpky, :enb_l]
  port :clkbf_dmpky_tmb_l => [:clkbf_dmpky, :tmb_l]

  instance :stg_w2, DffrlS376, SIZE: 41
  port :dmp_key => [:stg_w2, :din]
  port :tlb_access2_clk => [:stg_w2, :clk]
  port :tlb_access_rst_l => [:stg_w2, :rst_l]
  port [:stg_w2, :q] => :stg_w2_q
  port :stg_w2_se => [:stg_w2, :se]
  port :stg_w2_si => [:stg_w2, :si]

  instance :tag_acc_ctxtmx, Mux3ds302, SIZE: 13
  port [:tag_acc_ctxtmx, :dout] => :tag_acc_ctxtmx_dout
  port :lsu_tlu_pctxt_m => [:tag_acc_ctxtmx, :in0]
  port :tag_acc_ctxtmx_in1 => [:tag_acc_ctxtmx, :in1]
  port :lsu_tlu_dside_ctxt_m => [:tag_acc_ctxtmx, :in2]
  port :tag_acc_ctxtmx_sel0 => [:tag_acc_ctxtmx, :sel0]
  port :tag_acc_ctxtmx_sel1 => [:tag_acc_ctxtmx, :sel1]
  port :tag_acc_ctxtmx_sel2 => [:tag_acc_ctxtmx, :sel2]

  instance :ctxt_stgg, DffS7, SIZE: 13
  port :tag_access_ctxt_m => [:ctxt_stgg, :din]
  port :clk => [:ctxt_stgg, :clk]
  port [:ctxt_stgg, :q] => :ctxt_stgg_q
  port :ctxt_stgg_se => [:ctxt_stgg, :se]
  port :ctxt_stgg_si => [:ctxt_stgg, :si]

  instance :dtag_access_dsel, Mux3ds303, SIZE: 48
  port [:dtag_access_dsel, :dout] => :dtag_access_dsel_dout
  port :dtag_access_dsel_in0 => [:dtag_access_dsel, :in0]
  port :dtag_access_dsel_in1 => [:dtag_access_dsel, :in1]
  port :lsu_tlu_st_rs3_data_b47t0_g => [:dtag_access_dsel, :in2]
  port :dtag_access_dsel_sel0 => [:dtag_access_dsel, :sel0]
  port :dtag_access_dsel_sel1 => [:dtag_access_dsel, :sel1]
  port :dtag_access_dsel_sel2 => [:dtag_access_dsel, :sel2]

  instance :dsfar_dsel, DpMux2es377, SIZE: 48
  port [:dsfar_dsel, :dout] => :dsfar_dsel_dout
  port :dsfar_dsel_in0 => [:dsfar_dsel, :in0]
  port :lsu_tlu_st_rs3_data_b47t0_g => [:dsfar_dsel, :in1]
  port :dmmu_any_sfsr_wr => [:dsfar_dsel, :sel]

  instance :pctxt_stgm, DffS98, SIZE: 6
  port :pctxt_stgm_din => [:pctxt_stgm, :din]
  port :clk => [:pctxt_stgm, :clk]
  port [:pctxt_stgm, :q] => :pctxt_stgm_q
  port :pctxt_stgm_se => [:pctxt_stgm, :se]
  port :pctxt_stgm_si => [:pctxt_stgm, :si]

  instance :tsbbase_stgm, DffS163, SIZE: 35
  port :tsb_base => [:tsbbase_stgm, :din]
  port :clk => [:tsbbase_stgm, :clk]
  port [:tsbbase_stgm, :q] => :tsbbase_stgm_q
  port :tsbbase_stgm_se => [:tsbbase_stgm, :se]
  port :tsbbase_stgm_si => [:tsbbase_stgm, :si]

  instance :clkbf_idttetg, ClkenBuf
  port [:clkbf_idttetg, :clk] => :tlb_access3_clk
  port :clk => [:clkbf_idttetg, :rclk]
  port :tlu_lng_ltncy_en_l => [:clkbf_idttetg, :enb_l]
  port :clkbf_idttetg_tmb_l => [:clkbf_idttetg, :tmb_l]

  instance :stgd1_idttetg, DffS80, SIZE: 10
  port :stgd1_idttetg_din => [:stgd1_idttetg, :din]
  port :tlb_access3_clk => [:stgd1_idttetg, :clk]
  port [:stgd1_idttetg, :q] => :stgd1_idttetg_q
  port :stgd1_idttetg_se => [:stgd1_idttetg, :se]
  port :stgd1_idttetg_si => [:stgd1_idttetg, :si]

  instance :clkbf_ttetg, ClkenBuf
  port [:clkbf_ttetg, :clk] => :tlb_access0_clk
  port :clk => [:clkbf_ttetg, :rclk]
  port :tlu_tlb_access_en_l_d1 => [:clkbf_ttetg, :enb_l]
  port :clkbf_ttetg_tmb_l => [:clkbf_ttetg, :tmb_l]

  instance :stgw2_ttetg, DffS378, SIZE: 58
  port :stgw2_ttetg_din => [:stgw2_ttetg, :din]
  port :tlb_access0_clk => [:stgw2_ttetg, :clk]
  port [:stgw2_ttetg, :q] => :stgw2_ttetg_q
  port :stgw2_ttetg_se => [:stgw2_ttetg, :se]
  port :stgw2_ttetg_si => [:stgw2_ttetg, :si]

  instance :clkbf_ttedt, ClkenBuf
  port [:clkbf_ttedt, :clk] => :tlb_access1_clk
  port :clk => [:clkbf_ttedt, :rclk]
  port :tlu_lng_ltncy_en_l => [:clkbf_ttedt, :enb_l]
  port :clkbf_ttedt_tmb_l => [:clkbf_ttedt, :tmb_l]

  instance :stgw2_ttedt, DffS379, SIZE: 42
  port :idtte_data_g => [:stgw2_ttedt, :din]
  port :tlb_access1_clk => [:stgw2_ttedt, :clk]
  port [:stgw2_ttedt, :q] => :stgw2_ttedt_q
  port :stgw2_ttedt_se => [:stgw2_ttedt, :se]
  port :stgw2_ttedt_si => [:stgw2_ttedt, :si]

  instance :stgw2_ttetgpar, DffS0, SIZE: 1
  port :tlu_tlb_tag_invrt_parity_d1 => [:stgw2_ttetgpar, :din]
  port :tlb_access0_clk => [:stgw2_ttetgpar, :clk]
  port [:stgw2_ttetgpar, :q] => :tlu_tlb_tag_invrt_parity_d2
  port :stgw2_ttetgpar_se => [:stgw2_ttetgpar, :se]
  port :stgw2_ttetgpar_si => [:stgw2_ttetgpar, :si]

  instance :stgw2_ttedtpar, DffS0, SIZE: 1
  port :tlu_tlb_data_invrt_parity => [:stgw2_ttedtpar, :din]
  port :tlb_access1_clk => [:stgw2_ttedtpar, :clk]
  port [:stgw2_ttedtpar, :q] => :tlu_tlb_data_invrt_parity_d1
  port :stgw2_ttedtpar_se => [:stgw2_ttedtpar, :se]
  port :stgw2_ttedtpar_si => [:stgw2_ttedtpar, :si]

  instance :stg_partd, DffS76, SIZE: 2
  port :stg_partd_din => [:stg_partd, :din]
  port :clk => [:stg_partd, :clk]
  port [:stg_partd, :q] => :stg_partd_q
  port :stg_partd_se => [:stg_partd, :se]
  port :stg_partd_si => [:stg_partd, :si]

  instance :clkbf_dsfar0, ClkenBuf
  port [:clkbf_dsfar0, :clk] => :dsfar0_clk
  port :clk => [:clkbf_dsfar0, :rclk]
  port :clkbf_dsfar0_enb_l => [:clkbf_dsfar0, :enb_l]
  port :clkbf_dsfar0_tmb_l => [:clkbf_dsfar0, :tmb_l]

  instance :dsfar0_ff, DffS144, SIZE: 48
  port :dsfar_din => [:dsfar0_ff, :din]
  port :dsfar0_clk => [:dsfar0_ff, :clk]
  port [:dsfar0_ff, :q] => :dsfar0_ff_q
  port :dsfar0_ff_se => [:dsfar0_ff, :se]
  port :dsfar0_ff_si => [:dsfar0_ff, :si]

  instance :clkbf_dsfar1, ClkenBuf
  port [:clkbf_dsfar1, :clk] => :dsfar1_clk
  port :clk => [:clkbf_dsfar1, :rclk]
  port :clkbf_dsfar1_enb_l => [:clkbf_dsfar1, :enb_l]
  port :clkbf_dsfar1_tmb_l => [:clkbf_dsfar1, :tmb_l]

  instance :dsfar1_ff, DffS144, SIZE: 48
  port :dsfar_din => [:dsfar1_ff, :din]
  port :dsfar1_clk => [:dsfar1_ff, :clk]
  port [:dsfar1_ff, :q] => :dsfar1_ff_q
  port :dsfar1_ff_se => [:dsfar1_ff, :se]
  port :dsfar1_ff_si => [:dsfar1_ff, :si]

  instance :clkbf_dsfar2, ClkenBuf
  port [:clkbf_dsfar2, :clk] => :dsfar2_clk
  port :clk => [:clkbf_dsfar2, :rclk]
  port :clkbf_dsfar2_enb_l => [:clkbf_dsfar2, :enb_l]
  port :clkbf_dsfar2_tmb_l => [:clkbf_dsfar2, :tmb_l]

  instance :dsfar2_ff, DffS144, SIZE: 48
  port :dsfar_din => [:dsfar2_ff, :din]
  port :dsfar2_clk => [:dsfar2_ff, :clk]
  port [:dsfar2_ff, :q] => :dsfar2_ff_q
  port :dsfar2_ff_se => [:dsfar2_ff, :se]
  port :dsfar2_ff_si => [:dsfar2_ff, :si]

  instance :clkbf_dsfar3, ClkenBuf
  port [:clkbf_dsfar3, :clk] => :dsfar3_clk
  port :clk => [:clkbf_dsfar3, :rclk]
  port :clkbf_dsfar3_enb_l => [:clkbf_dsfar3, :enb_l]
  port :clkbf_dsfar3_tmb_l => [:clkbf_dsfar3, :tmb_l]

  instance :dsfar3_ff, DffS144, SIZE: 48
  port :dsfar_din => [:dsfar3_ff, :din]
  port :dsfar3_clk => [:dsfar3_ff, :clk]
  port [:dsfar3_ff, :q] => :dsfar3_ff_q
  port :dsfar3_ff_se => [:dsfar3_ff, :se]
  port :dsfar3_ff_si => [:dsfar3_ff, :si]

  instance :dsfar_mx, Mux4ds380, SIZE: 48
  port [:dsfar_mx, :dout] => :dsfar_mx_dout
  port :dsfar0 => [:dsfar_mx, :in0]
  port :dsfar1 => [:dsfar_mx, :in1]
  port :dsfar2 => [:dsfar_mx, :in2]
  port :dsfar3 => [:dsfar_mx, :in3]
  port :dsfar_mx_sel0 => [:dsfar_mx, :sel0]
  port :dsfar_mx_sel1 => [:dsfar_mx, :sel1]
  port :dsfar_mx_sel2 => [:dsfar_mx, :sel2]
  port :dsfar_mx_sel3 => [:dsfar_mx, :sel3]

  instance :dsfsr_wdsel, DpMux2es381, SIZE: 24
  port [:dsfsr_wdsel, :dout] => :dsfsr_wdsel_dout
  port :tlu_dsfsr_din_g => [:dsfsr_wdsel, :in0]
  port :dsfsr_wdsel_in1 => [:dsfsr_wdsel, :in1]
  port :dmmu_any_sfsr_wr => [:dsfsr_wdsel, :sel]

  instance :clkbf_dsfsr0, ClkenBuf
  port [:clkbf_dsfsr0, :clk] => :dsfsr0_clk
  port :clk => [:clkbf_dsfsr0, :rclk]
  port :clkbf_dsfsr0_enb_l => [:clkbf_dsfsr0, :enb_l]
  port :clkbf_dsfsr0_tmb_l => [:clkbf_dsfsr0, :tmb_l]

  instance :dsfsr0_ff, DffS130, SIZE: 23
  port :dsfsr0_ff_din => [:dsfsr0_ff, :din]
  port :dsfsr0_clk => [:dsfsr0_ff, :clk]
  port [:dsfsr0_ff, :q] => :dsfsr0_ff_q
  port :dsfsr0_ff_se => [:dsfsr0_ff, :se]
  port :dsfsr0_ff_si => [:dsfsr0_ff, :si]

  instance :dsfsr0vld_ff, DffrlS, SIZE: 1
  port :dsfsr0vld_ff_din => [:dsfsr0vld_ff, :din]
  port :dsfsr0_clk => [:dsfsr0vld_ff, :clk]
  port :rst_l => [:dsfsr0vld_ff, :rst_l]
  port [:dsfsr0vld_ff, :q] => :dsfsr0vld_ff_q
  port :dsfsr0vld_ff_se => [:dsfsr0vld_ff, :se]
  port :dsfsr0vld_ff_si => [:dsfsr0vld_ff, :si]

  instance :clkbf_dsfsr1, ClkenBuf
  port [:clkbf_dsfsr1, :clk] => :dsfsr1_clk
  port :clk => [:clkbf_dsfsr1, :rclk]
  port :clkbf_dsfsr1_enb_l => [:clkbf_dsfsr1, :enb_l]
  port :clkbf_dsfsr1_tmb_l => [:clkbf_dsfsr1, :tmb_l]

  instance :dsfsr1_ff, DffS130, SIZE: 23
  port :dsfsr1_ff_din => [:dsfsr1_ff, :din]
  port :dsfsr1_clk => [:dsfsr1_ff, :clk]
  port [:dsfsr1_ff, :q] => :dsfsr1_ff_q
  port :dsfsr1_ff_se => [:dsfsr1_ff, :se]
  port :dsfsr1_ff_si => [:dsfsr1_ff, :si]

  instance :dsfsr1vld_ff, DffrlS, SIZE: 1
  port :dsfsr1vld_ff_din => [:dsfsr1vld_ff, :din]
  port :dsfsr1_clk => [:dsfsr1vld_ff, :clk]
  port :rst_l => [:dsfsr1vld_ff, :rst_l]
  port [:dsfsr1vld_ff, :q] => :dsfsr1vld_ff_q
  port :dsfsr1vld_ff_se => [:dsfsr1vld_ff, :se]
  port :dsfsr1vld_ff_si => [:dsfsr1vld_ff, :si]

  instance :clkbf_dsfsr2, ClkenBuf
  port [:clkbf_dsfsr2, :clk] => :dsfsr2_clk
  port :clk => [:clkbf_dsfsr2, :rclk]
  port :clkbf_dsfsr2_enb_l => [:clkbf_dsfsr2, :enb_l]
  port :clkbf_dsfsr2_tmb_l => [:clkbf_dsfsr2, :tmb_l]

  instance :dsfsr2_ff, DffS130, SIZE: 23
  port :dsfsr2_ff_din => [:dsfsr2_ff, :din]
  port :dsfsr2_clk => [:dsfsr2_ff, :clk]
  port [:dsfsr2_ff, :q] => :dsfsr2_ff_q
  port :dsfsr2_ff_se => [:dsfsr2_ff, :se]
  port :dsfsr2_ff_si => [:dsfsr2_ff, :si]

  instance :dsfsr2vld_ff, DffrlS, SIZE: 1
  port :dsfsr2vld_ff_din => [:dsfsr2vld_ff, :din]
  port :dsfsr2_clk => [:dsfsr2vld_ff, :clk]
  port :rst_l => [:dsfsr2vld_ff, :rst_l]
  port [:dsfsr2vld_ff, :q] => :dsfsr2vld_ff_q
  port :dsfsr2vld_ff_se => [:dsfsr2vld_ff, :se]
  port :dsfsr2vld_ff_si => [:dsfsr2vld_ff, :si]

  instance :clkbf_dsfsr3, ClkenBuf
  port [:clkbf_dsfsr3, :clk] => :dsfsr3_clk
  port :clk => [:clkbf_dsfsr3, :rclk]
  port :clkbf_dsfsr3_enb_l => [:clkbf_dsfsr3, :enb_l]
  port :clkbf_dsfsr3_tmb_l => [:clkbf_dsfsr3, :tmb_l]

  instance :dsfsr3_ff, DffS130, SIZE: 23
  port :dsfsr3_ff_din => [:dsfsr3_ff, :din]
  port :dsfsr3_clk => [:dsfsr3_ff, :clk]
  port [:dsfsr3_ff, :q] => :dsfsr3_ff_q
  port :dsfsr3_ff_se => [:dsfsr3_ff, :se]
  port :dsfsr3_ff_si => [:dsfsr3_ff, :si]

  instance :dsfsr3vld_ff, DffrlS, SIZE: 1
  port :dsfsr3vld_ff_din => [:dsfsr3vld_ff, :din]
  port :dsfsr3_clk => [:dsfsr3vld_ff, :clk]
  port :rst_l => [:dsfsr3vld_ff, :rst_l]
  port [:dsfsr3vld_ff, :q] => :dsfsr3vld_ff_q
  port :dsfsr3vld_ff_se => [:dsfsr3vld_ff, :se]
  port :dsfsr3vld_ff_si => [:dsfsr3vld_ff, :si]

  instance :dsfsr_msel, DpMux4ds382, SIZE: 24
  port [:dsfsr_msel, :dout] => :dsfsr_msel_dout
  port :dsfsr0 => [:dsfsr_msel, :in0]
  port :dsfsr1 => [:dsfsr_msel, :in1]
  port :dsfsr2 => [:dsfsr_msel, :in2]
  port :dsfsr3 => [:dsfsr_msel, :in3]
  port :dsfsr_msel_sel0_l => [:dsfsr_msel, :sel0_l]
  port :dsfsr_msel_sel1_l => [:dsfsr_msel, :sel1_l]
  port :dsfsr_msel_sel2_l => [:dsfsr_msel, :sel2_l]
  port :dsfsr_msel_sel3_l => [:dsfsr_msel, :sel3_l]

  instance :isfsr_wdsel, DpMux2es381, SIZE: 24
  port [:isfsr_wdsel, :dout] => :isfsr_wdsel_dout
  port :tlu_isfsr_din_g => [:isfsr_wdsel, :in0]
  port :isfsr_wdsel_in1 => [:isfsr_wdsel, :in1]
  port :immu_any_sfsr_wr => [:isfsr_wdsel, :sel]

  instance :clkbf_isfsr0, ClkenBuf
  port [:clkbf_isfsr0, :clk] => :isfsr0_clk
  port :clk => [:clkbf_isfsr0, :rclk]
  port :clkbf_isfsr0_enb_l => [:clkbf_isfsr0, :enb_l]
  port :clkbf_isfsr0_tmb_l => [:clkbf_isfsr0, :tmb_l]

  instance :isfsr0_ff, DffS130, SIZE: 23
  port :isfsr0_ff_din => [:isfsr0_ff, :din]
  port :isfsr0_clk => [:isfsr0_ff, :clk]
  port [:isfsr0_ff, :q] => :isfsr0_ff_q
  port :isfsr0_ff_se => [:isfsr0_ff, :se]
  port :isfsr0_ff_si => [:isfsr0_ff, :si]

  instance :isfsrvld0_ff, DffrlS, SIZE: 1
  port :isfsrvld0_ff_din => [:isfsrvld0_ff, :din]
  port :isfsr0_clk => [:isfsrvld0_ff, :clk]
  port :rst_l => [:isfsrvld0_ff, :rst_l]
  port [:isfsrvld0_ff, :q] => :isfsrvld0_ff_q
  port :isfsrvld0_ff_se => [:isfsrvld0_ff, :se]
  port :isfsrvld0_ff_si => [:isfsrvld0_ff, :si]

  instance :clkbf_isfsr1, ClkenBuf
  port [:clkbf_isfsr1, :clk] => :isfsr1_clk
  port :clk => [:clkbf_isfsr1, :rclk]
  port :clkbf_isfsr1_enb_l => [:clkbf_isfsr1, :enb_l]
  port :clkbf_isfsr1_tmb_l => [:clkbf_isfsr1, :tmb_l]

  instance :isfsr1_ff, DffS130, SIZE: 23
  port :isfsr1_ff_din => [:isfsr1_ff, :din]
  port :isfsr1_clk => [:isfsr1_ff, :clk]
  port [:isfsr1_ff, :q] => :isfsr1_ff_q
  port :isfsr1_ff_se => [:isfsr1_ff, :se]
  port :isfsr1_ff_si => [:isfsr1_ff, :si]

  instance :isfsrvld1_ff, DffrlS, SIZE: 1
  port :isfsrvld1_ff_din => [:isfsrvld1_ff, :din]
  port :isfsr1_clk => [:isfsrvld1_ff, :clk]
  port :rst_l => [:isfsrvld1_ff, :rst_l]
  port [:isfsrvld1_ff, :q] => :isfsrvld1_ff_q
  port :isfsrvld1_ff_se => [:isfsrvld1_ff, :se]
  port :isfsrvld1_ff_si => [:isfsrvld1_ff, :si]

  instance :clkbf_isfsr2, ClkenBuf
  port [:clkbf_isfsr2, :clk] => :isfsr2_clk
  port :clk => [:clkbf_isfsr2, :rclk]
  port :clkbf_isfsr2_enb_l => [:clkbf_isfsr2, :enb_l]
  port :clkbf_isfsr2_tmb_l => [:clkbf_isfsr2, :tmb_l]

  instance :isfsr2_ff, DffS130, SIZE: 23
  port :isfsr2_ff_din => [:isfsr2_ff, :din]
  port :isfsr2_clk => [:isfsr2_ff, :clk]
  port [:isfsr2_ff, :q] => :isfsr2_ff_q
  port :isfsr2_ff_se => [:isfsr2_ff, :se]
  port :isfsr2_ff_si => [:isfsr2_ff, :si]

  instance :isfsrvld2_ff, DffrlS, SIZE: 1
  port :isfsrvld2_ff_din => [:isfsrvld2_ff, :din]
  port :isfsr2_clk => [:isfsrvld2_ff, :clk]
  port :rst_l => [:isfsrvld2_ff, :rst_l]
  port [:isfsrvld2_ff, :q] => :isfsrvld2_ff_q
  port :isfsrvld2_ff_se => [:isfsrvld2_ff, :se]
  port :isfsrvld2_ff_si => [:isfsrvld2_ff, :si]

  instance :clkbf_isfsr3, ClkenBuf
  port [:clkbf_isfsr3, :clk] => :isfsr3_clk
  port :clk => [:clkbf_isfsr3, :rclk]
  port :clkbf_isfsr3_enb_l => [:clkbf_isfsr3, :enb_l]
  port :clkbf_isfsr3_tmb_l => [:clkbf_isfsr3, :tmb_l]

  instance :isfsr3_ff, DffS130, SIZE: 23
  port :isfsr3_ff_din => [:isfsr3_ff, :din]
  port :isfsr3_clk => [:isfsr3_ff, :clk]
  port [:isfsr3_ff, :q] => :isfsr3_ff_q
  port :isfsr3_ff_se => [:isfsr3_ff, :se]
  port :isfsr3_ff_si => [:isfsr3_ff, :si]

  instance :isfsrvld3_ff, DffrlS, SIZE: 1
  port :isfsrvld3_ff_din => [:isfsrvld3_ff, :din]
  port :isfsr3_clk => [:isfsrvld3_ff, :clk]
  port :rst_l => [:isfsrvld3_ff, :rst_l]
  port [:isfsrvld3_ff, :q] => :isfsrvld3_ff_q
  port :isfsrvld3_ff_se => [:isfsrvld3_ff, :se]
  port :isfsrvld3_ff_si => [:isfsrvld3_ff, :si]

  instance :isfsr_msel, DpMux4ds382, SIZE: 24
  port [:isfsr_msel, :dout] => :isfsr_msel_dout
  port :isfsr0 => [:isfsr_msel, :in0]
  port :isfsr1 => [:isfsr_msel, :in1]
  port :isfsr2 => [:isfsr_msel, :in2]
  port :isfsr3 => [:isfsr_msel, :in3]
  port :isfsr_msel_sel0_l => [:isfsr_msel, :sel0_l]
  port :isfsr_msel_sel1_l => [:isfsr_msel, :sel1_l]
  port :isfsr_msel_sel2_l => [:isfsr_msel, :sel2_l]
  port :isfsr_msel_sel3_l => [:isfsr_msel, :sel3_l]

  instance :ldxa_l1mx1_e, Mux3ds303, SIZE: 48
  port [:ldxa_l1mx1_e, :dout] => :ldxa_l1mx1_e_dout
  port :tsb_ps0 => [:ldxa_l1mx1_e, :in0]
  port :tsb_ps1 => [:ldxa_l1mx1_e, :in1]
  port :tag_access_w2 => [:ldxa_l1mx1_e, :in2]
  port :ldxa_l1mx1_e_sel0 => [:ldxa_l1mx1_e, :sel0]
  port :ldxa_l1mx1_e_sel1 => [:ldxa_l1mx1_e, :sel1]
  port :ldxa_l1mx1_e_sel2 => [:ldxa_l1mx1_e, :sel2]

  instance :l1mx1_ff, DffS144, SIZE: 48
  port :ldxa_l1mx1_dout_e => [:l1mx1_ff, :din]
  port :clk => [:l1mx1_ff, :clk]
  port [:l1mx1_ff, :q] => :l1mx1_ff_q
  port :l1mx1_ff_se => [:l1mx1_ff, :se]
  port :l1mx1_ff_si => [:l1mx1_ff, :si]

  instance :ldxa_l1mx2, Mux4ds380, SIZE: 48
  port [:ldxa_l1mx2, :dout] => :ldxa_l1mx2_dout_2
  port :ldxa_l1mx2_in0 => [:ldxa_l1mx2, :in0]
  port :dsfar => [:ldxa_l1mx2, :in1]
  port :ldxa_l1mx2_in2 => [:ldxa_l1mx2, :in2]
  port :ldxa_l1mx2_in3 => [:ldxa_l1mx2, :in3]
  port :ldxa_l1mx2_sel0 => [:ldxa_l1mx2, :sel0]
  port :ldxa_l1mx2_sel1 => [:ldxa_l1mx2, :sel1]
  port :ldxa_l1mx2_sel2 => [:ldxa_l1mx2, :sel2]
  port :ldxa_l1mx2_sel3 => [:ldxa_l1mx2, :sel3]

  instance :ldxa_fmx, Mux3ds161, SIZE: 64
  port [:ldxa_fmx, :dout] => :ldxa_fmx_dout
  port :ldxa_l1mx1_dout_final => [:ldxa_fmx, :in0]
  port :ldxa_fmx_in1 => [:ldxa_fmx, :in1]
  port :ldxa_fmx_in2 => [:ldxa_fmx, :in2]
  port :ldxa_fmx_sel0 => [:ldxa_fmx, :sel0]
  port :ldxa_fmx_sel1 => [:ldxa_fmx, :sel1]
  port :ldxa_fmx_sel2 => [:ldxa_fmx, :sel2]

  instance :stgg_eldxa, DffS79, SIZE: 64
  port :tlu_ldxa_data_m => [:stgg_eldxa, :din]
  port :clk => [:stgg_eldxa, :clk]
  port [:stgg_eldxa, :q] => :stgg_eldxa_q
  port :stgg_eldxa_se => [:stgg_eldxa, :se]
  port :stgg_eldxa_si => [:stgg_eldxa, :si]

  behavior do
    clk <= rclk
    dmp_key <= cat(
      dmp_va_d1[34..15], dmp_key_vld_d1[5], dmp_va_d1[14..9], dmp_key_vld_d1[4], dmp_va_d1[8..3],
      dmp_key_vld_d1[3], dmp_va_d1[2..0], dmp_key_vld_d1[2], dmp_key_vld_d1[1], dmp_key_vld_d1[0]
    )
    tlu_idtlb_dmp_key_g <= idtlb_dmp_key_pend
    ldst_va_masked_g <= (ldst_va_g[47..32] & (~tlu_addr_msk_g).replicate(16))
    tlu_tag_access_ctxt_g <= tag_access_ctxt_g
    mra_wdata <= cat(
      lsu_tlu_st_rs3_data_b47t0_g[47..12], lit(0, width: 8), lsu_tlu_st_rs3_data_b47t0_g[3..0],
      lsu_tlu_st_rs3_data_b47t0_g[47..12], lit(0, width: 8), lsu_tlu_st_rs3_data_b47t0_g[3..0],
      tag_access_wdata, lsu_tlu_st_rs3_data_b47t0_g[10..8], lsu_tlu_st_rs3_data_b47t0_g[2..0],
      lit(0, width: 6)
    )
    dtag_access_w2 <= mra_rdata[53..19]
    tlu_dtag_access_w2 <= dtag_access_w2
    tag_target <= cat(
      lit(0, width: 3), ldxa_l1mx1_dout_m[12..0], lit(0, width: 6),
      ldxa_l1mx1_dout_m[47].replicate(16), ldxa_l1mx1_dout_m[47..22]
    )
    tsb_ps0 <= mra_rdata[149..102]
    tsb_ps1 <= mra_rdata[101..54]
    tlu_dtsb_split_w2 <= tsb_ps0[12]
    tlu_dtsb_size_w2 <= tsb_ps0[3..0]
    tlu_ctxt_cfg_w2 <= mra_rdata[5..0]
    tlu_itsb_split_w2 <= tsb_ps1[12]
    tlu_itsb_size_w2 <= tsb_ps1[3..0]
    tsb_base <= mux(tlu_tsb_rd_ps0_sel, tsb_ps0[47..13], tsb_ps1[47..13])
    st_rs3_data_b63t59_g <= lsu_tlu_st_rs3_data_b63t59_g
    st_rs3_data_b39t8_g <= lsu_tlu_st_rs3_data_b47t0_g[39..8]
    st_rs3_data_b6t1_g <= lsu_tlu_st_rs3_data_b47t0_g[6..1]
    tag_access_w2 <= mra_rdata[53..6]
    idtte_tag_vld_g <= st_rs3_data_b63t59_g[4]
    idtte_tag_lock_g <= mux(tlu_sun4r_tte_g, st_rs3_data_b6t1_g[5], st_rs3_data_b63t59_g[2])
    idtte_tag_b53t0_g <= cat(
      tag_access_w2[47..22], tlu_tte_tag_d1[2], idtte_tag_vld_d1, idtte_tag_lock_d1, lit(1, width: 1),
      tag_access_w2[21..16], tlu_tte_tag_d1[1], tag_access_w2[15..13], tlu_tte_tag_d1[0],
      tag_access_w2[12..0]
    )
    idtte_tag_b58t55_g <= cat(tlu_tte_wr_pid_d1, tlu_tte_real_d1)
    idtte_data_sun4r_g <= cat(
      st_rs3_data_b39t8_g[31..14], (~tlu_tte_tag_g[2]), st_rs3_data_b39t8_g[13..8],
      (~tlu_tte_tag_g[1]), st_rs3_data_b39t8_g[7..5], (~tlu_tte_tag_g[0]), st_rs3_data_b63t59_g[4],
      st_rs3_data_b63t59_g[1], st_rs3_data_b63t59_g[0], st_rs3_data_b6t1_g[5],
      st_rs3_data_b6t1_g[4..3], st_rs3_data_b6t1_g[2], st_rs3_data_b6t1_g[1], st_rs3_data_b6t1_g[0],
      lit(0, width: 3)
    )
    idtte_data_sun4v_g <= cat(
      st_rs3_data_b39t8_g[31..14], (~tlu_tte_tag_g[2]), st_rs3_data_b39t8_g[13..8],
      (~tlu_tte_tag_g[1]), st_rs3_data_b39t8_g[7..5], (~tlu_tte_tag_g[0]), st_rs3_data_b63t59_g[4],
      st_rs3_data_b63t59_g[3], st_rs3_data_b39t8_g[4], st_rs3_data_b63t59_g[2],
      st_rs3_data_b39t8_g[2..1], st_rs3_data_b39t8_g[3], st_rs3_data_b39t8_g[0],
      st_rs3_data_b6t1_g[5], lit(0, width: 3)
    )
    idtte_data_g <= mux(tlu_sun4r_tte_g, idtte_data_sun4r_g, idtte_data_sun4v_g)
    tlu_dtlb_tte_tag_w2 <= cat(idtte_tag_b58t55_w2, parity_tag_d1, idtte_tag_b53t0_w2)
    tlu_itlb_tte_tag_w2 <= cat(idtte_tag_b58t55_w2, parity_tag_d1, idtte_tag_b53t0_w2)
    tlu_dtlb_tte_data_w2 <= cat(parity_data_d1, idtte_data_w2)
    tlu_itlb_tte_data_w2 <= cat(parity_data_d1, idtte_data_w2)
    _parity_tag_1 = cat(
      idtte_tag_b58t55_w2, idtte_tag_b53t0_w2[53..27], idtte_tag_b53t0_w2[25],
      idtte_tag_b53t0_w2[23..0]
    )
    parity_tag <= (tlu_tlb_tag_invrt_parity_d2 ^ reduce_xor(_parity_tag_1))
    parity_data <= (tlu_tlb_data_invrt_parity_d1 ^ reduce_xor(idtte_data_w2))
    dsfar_din <= dsfar_wdata
    ldxa_l1mx1_dout_final <= mux(tlu_ldxa_l1mx1_sel[0], tag_target, cat(ldxa_l1mx1_dout_m[47].replicate(16), ldxa_l1mx1_dout_m))
    rstff_si <= lit(0, width: 1)
    pc_g <= stg_w_q
    stg_w_se <= lit(0, width: 1)
    stg_w_si <= lit(0, width: 35)
    ldst_va_m <= stg_m_q
    stg_m_se <= lit(0, width: 1)
    stg_m_si <= lit(0, width: 48)
    ldst_va_g <= stg_g_q
    stg_g_se <= lit(0, width: 1)
    stg_g_si <= lit(0, width: 48)
    tlb_dmp_va_g <= dstg_g_q
    dstg_g_se <= lit(0, width: 1)
    dstg_g_si <= lit(0, width: 35)
    dstg_d1_din <= cat(tlb_dmp_va_g, tlu_dmp_key_vld_g)
    tlu_dmp_key_vld_d1 <= dstg_d1_q[4..0]
    tlb_dmp_va_d1 <= dstg_d1_q[39..5]
    dstg_d1_se <= lit(0, width: 1)
    dstg_d1_si <= lit(0, width: 40)
    dmp_key_vld_d1 <= dmp_key_sel_dout[5..0]
    dmp_va_d1 <= dmp_key_sel_dout[40..6]
    dmp_key_sel_in0 <= cat(tlb_dmp_va_d1, tlu_dmp_key_vld_d1, tlu_tte_real_d1)
    dmp_key_sel_in1 <= cat(tag_access_w2[47..13], lit(1, width: 1), tlu_tte_tag_d1, tlu_tte_real_d1, tlu_tte_real_d1)
    clkbf_dmpky_tmb_l <= (~se)
    idtlb_dmp_key_pend <= stg_w2_q
    stg_w2_se <= lit(0, width: 1)
    stg_w2_si <= lit(0, width: 41)
    tag_access_ctxt_m <= tag_acc_ctxtmx_dout
    tag_acc_ctxtmx_in1 <= lit(0, width: 13)
    tag_acc_ctxtmx_sel0 <= tlu_tag_access_ctxt_sel_m[0]
    tag_acc_ctxtmx_sel1 <= tlu_tag_access_ctxt_sel_m[1]
    tag_acc_ctxtmx_sel2 <= tlu_tag_access_ctxt_sel_m[2]
    tag_access_ctxt_g <= ctxt_stgg_q
    ctxt_stgg_se <= lit(0, width: 1)
    ctxt_stgg_si <= lit(0, width: 13)
    tag_access_wdata <= dtag_access_dsel_dout
    dtag_access_dsel_in0 <= cat(ldst_va_masked_g, ldst_va_g[31..13], tag_access_ctxt_g)
    dtag_access_dsel_in1 <= cat(pc_g, tag_access_ctxt_g)
    dtag_access_dsel_sel0 <= tag_access_wdata_sel[0]
    dtag_access_dsel_sel1 <= tag_access_wdata_sel[1]
    dtag_access_dsel_sel2 <= tag_access_wdata_sel[2]
    dsfar_wdata <= dsfar_dsel_dout
    dsfar_dsel_in0 <= cat(ldst_va_masked_g, ldst_va_g[31..0])
    pctxt_stgm_din <= mra_rdata[5..0]
    ptr_ctxt_cfg <= pctxt_stgm_q
    pctxt_stgm_se <= lit(0, width: 1)
    pctxt_stgm_si <= lit(0, width: 6)
    tlu_tsb_base_w2_d1 <= tsbbase_stgm_q
    tsbbase_stgm_se <= lit(0, width: 1)
    tsbbase_stgm_si <= lit(0, width: 35)
    clkbf_idttetg_tmb_l <= (~se)
    stgd1_idttetg_din <= cat(
      idtte_tag_vld_g, idtte_tag_lock_g, tlu_tte_tag_g, tlu_tte_wr_pid_g, tlu_tte_real_g,
      tlu_tlb_tag_invrt_parity
    )
    tlu_tlb_tag_invrt_parity_d1 <= stgd1_idttetg_q[0]
    tlu_tte_real_d1 <= stgd1_idttetg_q[1]
    tlu_tte_wr_pid_d1 <= stgd1_idttetg_q[4..2]
    tlu_tte_tag_d1 <= stgd1_idttetg_q[7..5]
    idtte_tag_lock_d1 <= stgd1_idttetg_q[8]
    idtte_tag_vld_d1 <= stgd1_idttetg_q[9]
    stgd1_idttetg_se <= lit(0, width: 1)
    stgd1_idttetg_si <= lit(0, width: 10)
    clkbf_ttetg_tmb_l <= (~se)
    stgw2_ttetg_din <= cat(idtte_tag_b58t55_g, idtte_tag_b53t0_g)
    idtte_tag_b53t0_w2 <= stgw2_ttetg_q[53..0]
    idtte_tag_b58t55_w2 <= stgw2_ttetg_q[57..54]
    stgw2_ttetg_se <= lit(0, width: 1)
    stgw2_ttetg_si <= lit(0, width: 58)
    clkbf_ttedt_tmb_l <= (~se)
    idtte_data_w2 <= stgw2_ttedt_q
    stgw2_ttedt_se <= lit(0, width: 1)
    stgw2_ttedt_si <= lit(0, width: 42)
    stgw2_ttetgpar_se <= lit(0, width: 1)
    stgw2_ttetgpar_si <= lit(0, width: 1)
    stgw2_ttedtpar_se <= lit(0, width: 1)
    stgw2_ttedtpar_si <= lit(0, width: 1)
    stg_partd_din <= cat(parity_tag, parity_data)
    parity_data_d1 <= stg_partd_q[0]
    parity_tag_d1 <= stg_partd_q[1]
    stg_partd_se <= lit(0, width: 1)
    stg_partd_si <= lit(0, width: 2)
    clkbf_dsfar0_enb_l <= dmmu_sfar_wr_en_l[0]
    clkbf_dsfar0_tmb_l <= (~se)
    dsfar0 <= dsfar0_ff_q
    dsfar0_ff_se <= lit(0, width: 1)
    dsfar0_ff_si <= lit(0, width: 48)
    clkbf_dsfar1_enb_l <= dmmu_sfar_wr_en_l[1]
    clkbf_dsfar1_tmb_l <= (~se)
    dsfar1 <= dsfar1_ff_q
    dsfar1_ff_se <= lit(0, width: 1)
    dsfar1_ff_si <= lit(0, width: 48)
    clkbf_dsfar2_enb_l <= dmmu_sfar_wr_en_l[2]
    clkbf_dsfar2_tmb_l <= (~se)
    dsfar2 <= dsfar2_ff_q
    dsfar2_ff_se <= lit(0, width: 1)
    dsfar2_ff_si <= lit(0, width: 48)
    clkbf_dsfar3_enb_l <= dmmu_sfar_wr_en_l[3]
    clkbf_dsfar3_tmb_l <= (~se)
    dsfar3 <= dsfar3_ff_q
    dsfar3_ff_se <= lit(0, width: 1)
    dsfar3_ff_si <= lit(0, width: 48)
    dsfar <= dsfar_mx_dout
    dsfar_mx_sel0 <= tlu_slxa_thrd_sel[0]
    dsfar_mx_sel1 <= tlu_slxa_thrd_sel[1]
    dsfar_mx_sel2 <= tlu_slxa_thrd_sel[2]
    dsfar_mx_sel3 <= tlu_slxa_thrd_sel[3]
    dsfsr_din <= dsfsr_wdsel_dout
    dsfsr_wdsel_in1 <= cat(lsu_tlu_st_rs3_data_b47t0_g[23..16], lit(0, width: 2), lsu_tlu_st_rs3_data_b47t0_g[13..0])
    clkbf_dsfsr0_enb_l <= dmmu_sfsr_wr_en_l[0]
    clkbf_dsfsr0_tmb_l <= (~se)
    dsfsr0_ff_din <= dsfsr_din[23..1]
    dsfsr0_ff_se <= lit(0, width: 1)
    dsfsr0_ff_si <= lit(0, width: 23)
    dsfsr0vld_ff_din <= dsfsr_din[0]
    dsfsr0vld_ff_se <= lit(0, width: 1)
    dsfsr0vld_ff_si <= lit(0, width: 1)
    clkbf_dsfsr1_enb_l <= dmmu_sfsr_wr_en_l[1]
    clkbf_dsfsr1_tmb_l <= (~se)
    dsfsr1_ff_din <= dsfsr_din[23..1]
    dsfsr1_ff_se <= lit(0, width: 1)
    dsfsr1_ff_si <= lit(0, width: 23)
    dsfsr1vld_ff_din <= dsfsr_din[0]
    dsfsr1vld_ff_se <= lit(0, width: 1)
    dsfsr1vld_ff_si <= lit(0, width: 1)
    clkbf_dsfsr2_enb_l <= dmmu_sfsr_wr_en_l[2]
    clkbf_dsfsr2_tmb_l <= (~se)
    dsfsr2_ff_din <= dsfsr_din[23..1]
    dsfsr2_ff_se <= lit(0, width: 1)
    dsfsr2_ff_si <= lit(0, width: 23)
    dsfsr2vld_ff_din <= dsfsr_din[0]
    dsfsr2vld_ff_se <= lit(0, width: 1)
    dsfsr2vld_ff_si <= lit(0, width: 1)
    clkbf_dsfsr3_enb_l <= dmmu_sfsr_wr_en_l[3]
    clkbf_dsfsr3_tmb_l <= (~se)
    dsfsr3_ff_din <= dsfsr_din[23..1]
    dsfsr3_ff_se <= lit(0, width: 1)
    dsfsr3_ff_si <= lit(0, width: 23)
    dsfsr3vld_ff_din <= dsfsr_din[0]
    dsfsr3vld_ff_se <= lit(0, width: 1)
    dsfsr3vld_ff_si <= lit(0, width: 1)
    dsfsr <= dsfsr_msel_dout
    dsfsr_msel_sel0_l <= (~tlu_slxa_thrd_sel[0])
    dsfsr_msel_sel1_l <= (~tlu_slxa_thrd_sel[1])
    dsfsr_msel_sel2_l <= (~tlu_slxa_thrd_sel[2])
    dsfsr_msel_sel3_l <= (~tlu_slxa_thrd_sel[3])
    isfsr_din <= isfsr_wdsel_dout
    isfsr_wdsel_in1 <= cat(lsu_tlu_st_rs3_data_b47t0_g[23..16], lit(0, width: 2), lsu_tlu_st_rs3_data_b47t0_g[13..0])
    clkbf_isfsr0_enb_l <= immu_sfsr_wr_en_l[0]
    clkbf_isfsr0_tmb_l <= (~se)
    isfsr0_ff_din <= isfsr_din[23..1]
    isfsr0_ff_se <= lit(0, width: 1)
    isfsr0_ff_si <= lit(0, width: 23)
    isfsrvld0_ff_din <= isfsr_din[0]
    isfsrvld0_ff_se <= lit(0, width: 1)
    isfsrvld0_ff_si <= lit(0, width: 1)
    clkbf_isfsr1_enb_l <= immu_sfsr_wr_en_l[1]
    clkbf_isfsr1_tmb_l <= (~se)
    isfsr1_ff_din <= isfsr_din[23..1]
    isfsr1_ff_se <= lit(0, width: 1)
    isfsr1_ff_si <= lit(0, width: 23)
    isfsrvld1_ff_din <= isfsr_din[0]
    isfsrvld1_ff_se <= lit(0, width: 1)
    isfsrvld1_ff_si <= lit(0, width: 1)
    clkbf_isfsr2_enb_l <= immu_sfsr_wr_en_l[2]
    clkbf_isfsr2_tmb_l <= (~se)
    isfsr2_ff_din <= isfsr_din[23..1]
    isfsr2_ff_se <= lit(0, width: 1)
    isfsr2_ff_si <= lit(0, width: 23)
    isfsrvld2_ff_din <= isfsr_din[0]
    isfsrvld2_ff_se <= lit(0, width: 1)
    isfsrvld2_ff_si <= lit(0, width: 1)
    clkbf_isfsr3_enb_l <= immu_sfsr_wr_en_l[3]
    clkbf_isfsr3_tmb_l <= (~se)
    isfsr3_ff_din <= isfsr_din[23..1]
    isfsr3_ff_se <= lit(0, width: 1)
    isfsr3_ff_si <= lit(0, width: 23)
    isfsrvld3_ff_din <= isfsr_din[0]
    isfsrvld3_ff_se <= lit(0, width: 1)
    isfsrvld3_ff_si <= lit(0, width: 1)
    isfsr <= isfsr_msel_dout
    isfsr_msel_sel0_l <= (~tlu_slxa_thrd_sel[0])
    isfsr_msel_sel1_l <= (~tlu_slxa_thrd_sel[1])
    isfsr_msel_sel2_l <= (~tlu_slxa_thrd_sel[2])
    isfsr_msel_sel3_l <= (~tlu_slxa_thrd_sel[3])
    ldxa_l1mx1_dout_e <= ldxa_l1mx1_e_dout
    ldxa_l1mx1_e_sel0 <= tlu_ldxa_l1mx1_sel[1]
    ldxa_l1mx1_e_sel1 <= tlu_ldxa_l1mx1_sel[2]
    ldxa_l1mx1_e_sel2 <= tlu_ldxa_l1mx1_sel[3]
    ldxa_l1mx1_dout_m <= l1mx1_ff_q
    l1mx1_ff_se <= lit(0, width: 1)
    l1mx1_ff_si <= lit(0, width: 48)
    ldxa_l1mx2_dout <= ldxa_l1mx2_dout_2
    ldxa_l1mx2_in0 <= cat(lit(0, width: 24), dsfsr)
    ldxa_l1mx2_in2 <= cat(lit(0, width: 24), isfsr)
    ldxa_l1mx2_in3 <= cat(lit(0, width: 37), ptr_ctxt_cfg[5..3], lit(0, width: 5), ptr_ctxt_cfg[2..0])
    ldxa_l1mx2_sel0 <= tlu_ldxa_l1mx2_sel[0]
    ldxa_l1mx2_sel1 <= tlu_ldxa_l1mx2_sel[1]
    ldxa_l1mx2_sel2 <= tlu_ldxa_l1mx2_sel[2]
    ldxa_l1mx2_sel3 <= tlu_ldxa_l1mx2_sel[3]
    tlu_ldxa_data_m <= ldxa_fmx_dout
    ldxa_fmx_in1 <= cat(ldxa_l1mx2_dout[47].replicate(16), ldxa_l1mx2_dout)
    ldxa_fmx_in2 <= cat(tlu_idtsb_8k_ptr[47].replicate(16), tlu_idtsb_8k_ptr)
    ldxa_fmx_sel0 <= tlu_ldxa_l2mx1_sel[0]
    ldxa_fmx_sel1 <= tlu_ldxa_l2mx1_sel[1]
    ldxa_fmx_sel2 <= tlu_ldxa_l2mx1_sel[2]
    lsu_exu_ldxa_data_g <= stgg_eldxa_q
    stgg_eldxa_se <= lit(0, width: 1)
    stgg_eldxa_si <= lit(0, width: 64)
    tlu_dsfsr_flt_vld_0_0 <= dsfsr0vld_ff_q
    tlu_dsfsr_flt_vld_1_1 <= dsfsr1vld_ff_q
    tlu_dsfsr_flt_vld_2_2 <= dsfsr2vld_ff_q
    tlu_dsfsr_flt_vld_3_3 <= dsfsr3vld_ff_q
    tlu_dsfsr_flt_vld <= cat(tlu_dsfsr_flt_vld_3_3, tlu_dsfsr_flt_vld_2_2, tlu_dsfsr_flt_vld_1_1, tlu_dsfsr_flt_vld_0_0)
    tlu_isfsr_flt_vld_0_0 <= isfsrvld0_ff_q
    tlu_isfsr_flt_vld_1_1 <= isfsrvld1_ff_q
    tlu_isfsr_flt_vld_2_2 <= isfsrvld2_ff_q
    tlu_isfsr_flt_vld_3_3 <= isfsrvld3_ff_q
    tlu_isfsr_flt_vld <= cat(tlu_isfsr_flt_vld_3_3, tlu_isfsr_flt_vld_2_2, tlu_isfsr_flt_vld_1_1, tlu_isfsr_flt_vld_0_0)
    dsfsr0 <= cat(dsfsr0_ff_q, dsfsr0vld_ff_q)
    dsfsr1 <= cat(dsfsr1_ff_q, dsfsr1vld_ff_q)
    dsfsr2 <= cat(dsfsr2_ff_q, dsfsr2vld_ff_q)
    dsfsr3 <= cat(dsfsr3_ff_q, dsfsr3vld_ff_q)
    isfsr0 <= cat(isfsr0_ff_q, isfsrvld0_ff_q)
    isfsr1 <= cat(isfsr1_ff_q, isfsrvld1_ff_q)
    isfsr2 <= cat(isfsr2_ff_q, isfsrvld2_ff_q)
    isfsr3 <= cat(isfsr3_ff_q, isfsrvld3_ff_q)
    so <= lit(0, width: 1)
  end
end
