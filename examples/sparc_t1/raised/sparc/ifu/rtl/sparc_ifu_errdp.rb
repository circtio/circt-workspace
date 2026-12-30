# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_errdp.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_errdp.v:32 (fixed configuration)
class SparcIfuErrdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_errdp"
  end

  output :so
  output :ifu_lsu_ldxa_data_w2, width: 64
  output :erb_dtu_imask, width: 39
  output :erd_erc_tlbt_pe_s1, width: 2
  output :erd_erc_tlbd_pe_s1, width: 2
  output :erd_erc_tagpe_s1, width: 4
  output :erd_erc_nirpe_s1
  output :erd_erc_fetpe_s1
  output :erd_erc_tte_pgsz, width: 3
  input :rclk
  input :se
  input :si
  input :erb_reset
  input :itlb_rd_tte_data, width: 43
  input :itlb_rd_tte_tag, width: 59
  input :itlb_ifq_paddr_s, width: 30
  input :wsel_fdp_fetdata_s1, width: 34
  input :wsel_fdp_topdata_s1, width: 34
  input :wsel_erb_asidata_s, width: 34
  input :ict_itlb_tags_f, width: 116
  input :icv_itlb_valid_f, width: 4
  input :lsu_ifu_err_addr, width: 44
  input :spu_ifu_err_addr_w2, width: 36
  input :fdp_erb_pc_f, width: 48
  input :exu_ifu_err_reg_m, width: 8
  input :exu_ifu_err_synd_m, width: 8
  input :ffu_ifu_err_reg_w2, width: 6
  input :ffu_ifu_err_synd_w2, width: 14
  input :tlu_itlb_rw_index_g, width: 6
  input :erc_erd_pgsz_b0
  input :erc_erd_pgsz_b1
  input :erc_erd_erren_asidata, width: 2
  input :erc_erd_errstat_asidata, width: 23
  input :erc_erd_errinj_asidata, width: 32
  input :ifq_erb_asidata_i2, width: 48
  input :ifq_erb_wrtag_f, width: 28
  input :ifq_erb_wrindex_f, width: 8
  input :erc_erd_asiway_s1_l, width: 4
  input :fcl_erb_itlbrd_data_s
  input :erc_erd_ld_imask
  input :erc_erd_asisrc_sel_icd_s_l
  input :erc_erd_asisrc_sel_misc_s_l
  input :erc_erd_asisrc_sel_err_s_l
  input :erc_erd_asisrc_sel_itlb_s_l
  input :erc_erd_errasi_sel_en_l
  input :erc_erd_errasi_sel_stat_l
  input :erc_erd_errasi_sel_inj_l
  input :erc_erd_errasi_sel_addr_l
  input :erc_erd_miscasi_sel_ict_l
  input :erc_erd_miscasi_sel_imask_l
  input :erc_erd_miscasi_sel_other_l
  input :erc_erd_asi_thr_l, width: 4
  input :erc_erd_eadr0_sel_irf_l, width: 4
  input :erc_erd_eadr0_sel_itlb_l, width: 4
  input :erc_erd_eadr0_sel_frf_l, width: 4
  input :erc_erd_eadr0_sel_lsu_l, width: 4
  input :erc_erd_eadr1_sel_pcd1_l, width: 4
  input :erc_erd_eadr1_sel_l1pa_l, width: 4
  input :erc_erd_eadr1_sel_l2pa_l, width: 4
  input :erc_erd_eadr1_sel_other_l, width: 4
  input :erc_erd_eadr2_sel_mx1_l, width: 4
  input :erc_erd_eadr2_sel_wrt_l, width: 4
  input :erc_erd_eadr2_sel_mx0_l, width: 4
  input :erc_erd_eadr2_sel_old_l, width: 4

  wire :lsu_err_addr, width: 44
  wire :ictags_s1, width: 116
  wire :icv_data_s1, width: 4
  wire :tag_asi_data, width: 32
  wire :t0_eadr_mx0_out, width: 44
  wire :t1_eadr_mx0_out, width: 44
  wire :t2_eadr_mx0_out, width: 44
  wire :t3_eadr_mx0_out, width: 44
  wire :t0_eadr_mx1_out, width: 44
  wire :t1_eadr_mx1_out, width: 44
  wire :t2_eadr_mx1_out, width: 44
  wire :t3_eadr_mx1_out, width: 44
  wire :t0_err_addr_nxt, width: 44
  wire :t0_err_addr, width: 44
  wire :t1_err_addr_nxt, width: 44
  wire :t1_err_addr, width: 44
  wire :t2_err_addr_nxt, width: 44
  wire :t2_err_addr, width: 44
  wire :t3_err_addr_nxt, width: 44
  wire :t3_err_addr, width: 44
  wire :err_addr_asidata, width: 44
  wire :formatted_tte_data, width: 64
  wire :formatted_tte_tag, width: 64
  wire :tlb_asi_data, width: 64
  wire :misc_asi_data, width: 64
  wire :err_asi_data, width: 64
  wire :ldxa_data_s, width: 64
  wire :ldxa_data_d, width: 64
  wire :paddr_s1, width: 36
  wire :paddr_d1, width: 36
  wire :ifet_addr_f, width: 36
  wire :pc_s1, width: 48
  wire :pc_d1, width: 44
  wire :irfaddr_w, width: 8
  wire :irfsynd_w, width: 8
  wire :irfaddr_4_w
  wire :itlb_asi_index, width: 6
  wire :imask_next, width: 39
  wire :clk
  wire :tags_reg_si, width: 116
  wire :vbits_reg_si, width: 4
  wire :tag_par0_out
  wire :tag_par0_in, width: 32
  wire :tag_par1_out
  wire :tag_par1_in, width: 32
  wire :tag_par2_out
  wire :tag_par2_in, width: 32
  wire :tag_par3_out
  wire :tag_par3_in, width: 32
  wire :asitag_mux_dout, width: 32
  wire :asitag_mux_in0, width: 32
  wire :asitag_mux_in1, width: 32
  wire :asitag_mux_in2, width: 32
  wire :asitag_mux_in3, width: 32
  wire :asitag_mux_sel0_l
  wire :asitag_mux_sel1_l
  wire :asitag_mux_sel2_l
  wire :asitag_mux_sel3_l
  wire :tt_tag_par0_out
  wire :tt_tag_par0_in, width: 32
  wire :tt_tag_par1_out
  wire :tt_tag_par1_in, width: 32
  wire :tt_data_par0_out
  wire :tt_data_par0_in, width: 32
  wire :tt_data_par1_out
  wire :tt_data_par1_in, width: 16
  wire :itlbrd_mux_dout, width: 64
  wire :err_mux_dout, width: 64
  wire :err_mux_in0, width: 64
  wire :err_mux_in1, width: 64
  wire :err_mux_in2, width: 64
  wire :err_mux_in3, width: 64
  wire :misc_asi_mux_dout, width: 64
  wire :misc_asi_mux_in0, width: 64
  wire :misc_asi_mux_in1, width: 64
  wire :misc_asi_mux_in2, width: 64
  wire :final_asi_mux_in3, width: 64
  wire :ldxa_reg_si, width: 64
  wire :pcs1_reg_q, width: 48
  wire :pcs1_reg_si, width: 48
  wire :padd_reg_q, width: 36
  wire :padd_reg_si, width: 36
  wire :pcd1_reg_din, width: 44
  wire :pcd1_reg_q, width: 44
  wire :pcd1_reg_si, width: 44
  wire :irf_reg_din, width: 16
  wire :irf_reg_q, width: 16
  wire :irf_reg_si, width: 16
  wire :itlbidx_reg_si, width: 6
  wire :lsadr_reg_si, width: 44
  wire :t0_eadr_mx0_in0, width: 44
  wire :t0_eadr_mx0_in1, width: 44
  wire :t0_eadr_mx0_in2, width: 44
  wire :t0_eadr_mx0_sel0_l
  wire :t0_eadr_mx0_sel1_l
  wire :t0_eadr_mx0_sel2_l
  wire :t0_eadr_mx0_sel3_l
  wire :t0_eadr_mx1_in1, width: 44
  wire :t0_eadr_mx1_in2, width: 44
  wire :t0_eadr_mx1_in3, width: 44
  wire :t0_eadr_mx1_sel0_l
  wire :t0_eadr_mx1_sel1_l
  wire :t0_eadr_mx1_sel2_l
  wire :t0_eadr_mx1_sel3_l
  wire :t0_eadr_mx2_in2, width: 44
  wire :t0_eadr_mx2_sel0_l
  wire :t0_eadr_mx2_sel1_l
  wire :t0_eadr_mx2_sel2_l
  wire :t0_eadr_mx2_sel3_l
  wire :t0_eadr_reg_si, width: 44
  wire :t1_eadr_mx0_in0, width: 44
  wire :t1_eadr_mx0_in1, width: 44
  wire :t1_eadr_mx0_in2, width: 44
  wire :t1_eadr_mx0_sel0_l
  wire :t1_eadr_mx0_sel1_l
  wire :t1_eadr_mx0_sel2_l
  wire :t1_eadr_mx0_sel3_l
  wire :t1_eadr_mx1_in1, width: 44
  wire :t1_eadr_mx1_in2, width: 44
  wire :t1_eadr_mx1_in3, width: 44
  wire :t1_eadr_mx1_sel0_l
  wire :t1_eadr_mx1_sel1_l
  wire :t1_eadr_mx1_sel2_l
  wire :t1_eadr_mx1_sel3_l
  wire :t1_eadr_mx2_in2, width: 44
  wire :t1_eadr_mx2_sel0_l
  wire :t1_eadr_mx2_sel1_l
  wire :t1_eadr_mx2_sel2_l
  wire :t1_eadr_mx2_sel3_l
  wire :t1_eadr_reg_si, width: 44
  wire :t2_eadr_mx0_in0, width: 44
  wire :t2_eadr_mx0_in1, width: 44
  wire :t2_eadr_mx0_in2, width: 44
  wire :t2_eadr_mx0_sel0_l
  wire :t2_eadr_mx0_sel1_l
  wire :t2_eadr_mx0_sel2_l
  wire :t2_eadr_mx0_sel3_l
  wire :t2_eadr_mx1_in1, width: 44
  wire :t2_eadr_mx1_in2, width: 44
  wire :t2_eadr_mx1_in3, width: 44
  wire :t2_eadr_mx1_sel0_l
  wire :t2_eadr_mx1_sel1_l
  wire :t2_eadr_mx1_sel2_l
  wire :t2_eadr_mx1_sel3_l
  wire :t2_eadr_mx2_in2, width: 44
  wire :t2_eadr_mx2_sel0_l
  wire :t2_eadr_mx2_sel1_l
  wire :t2_eadr_mx2_sel2_l
  wire :t2_eadr_mx2_sel3_l
  wire :t2_eadr_reg_si, width: 44
  wire :t3_eadr_mx0_in0, width: 44
  wire :t3_eadr_mx0_in1, width: 44
  wire :t3_eadr_mx0_in2, width: 44
  wire :t3_eadr_mx0_sel0_l
  wire :t3_eadr_mx0_sel1_l
  wire :t3_eadr_mx0_sel2_l
  wire :t3_eadr_mx0_sel3_l
  wire :t3_eadr_mx1_in1, width: 44
  wire :t3_eadr_mx1_in2, width: 44
  wire :t3_eadr_mx1_in3, width: 44
  wire :t3_eadr_mx1_sel0_l
  wire :t3_eadr_mx1_sel1_l
  wire :t3_eadr_mx1_sel2_l
  wire :t3_eadr_mx1_sel3_l
  wire :t3_eadr_mx2_in2, width: 44
  wire :t3_eadr_mx2_sel0_l
  wire :t3_eadr_mx2_sel1_l
  wire :t3_eadr_mx2_sel2_l
  wire :t3_eadr_mx2_sel3_l
  wire :t3_eadr_reg_si, width: 44
  wire :asi_eadr_mx_sel0_l
  wire :asi_eadr_mx_sel1_l
  wire :asi_eadr_mx_sel2_l
  wire :asi_eadr_mx_sel3_l
  wire :imask_en_mux_in1, width: 39
  wire :imask_reg_si, width: 39
  wire :s0_in, width: 4
  wire :paddr_s1_5_0, width: 6
  wire :irfaddr_w_3_0, width: 4
  wire :irfaddr_w_4_4
  wire :irfaddr_w_7_5, width: 3

  instance :tags_reg, DffS276, SIZE: 116
  port :ict_itlb_tags_f => [:tags_reg, :din]
  port :clk => [:tags_reg, :clk]
  port [:tags_reg, :q] => :ictags_s1
  port :se => [:tags_reg, :se]
  port :tags_reg_si => [:tags_reg, :si]

  instance :vbits_reg, DffS73, SIZE: 4
  port :icv_itlb_valid_f => [:vbits_reg, :din]
  port :clk => [:vbits_reg, :clk]
  port [:vbits_reg, :q] => :icv_data_s1
  port :se => [:vbits_reg, :se]
  port :vbits_reg_si => [:vbits_reg, :si]

  instance :tag_par0, SparcIfuPar32
  port [:tag_par0, :out] => :tag_par0_out
  port :tag_par0_in => [:tag_par0, :_in]

  instance :tag_par1, SparcIfuPar32
  port [:tag_par1, :out] => :tag_par1_out
  port :tag_par1_in => [:tag_par1, :_in]

  instance :tag_par2, SparcIfuPar32
  port [:tag_par2, :out] => :tag_par2_out
  port :tag_par2_in => [:tag_par2, :_in]

  instance :tag_par3, SparcIfuPar32
  port [:tag_par3, :out] => :tag_par3_out
  port :tag_par3_in => [:tag_par3, :_in]

  instance :asitag_mux, DpMux4ds, SIZE: 32
  port [:asitag_mux, :dout] => :asitag_mux_dout
  port :asitag_mux_in0 => [:asitag_mux, :in0]
  port :asitag_mux_in1 => [:asitag_mux, :in1]
  port :asitag_mux_in2 => [:asitag_mux, :in2]
  port :asitag_mux_in3 => [:asitag_mux, :in3]
  port :asitag_mux_sel0_l => [:asitag_mux, :sel0_l]
  port :asitag_mux_sel1_l => [:asitag_mux, :sel1_l]
  port :asitag_mux_sel2_l => [:asitag_mux, :sel2_l]
  port :asitag_mux_sel3_l => [:asitag_mux, :sel3_l]

  instance :nir_par, SparcIfuPar34
  port [:nir_par, :out] => :erd_erc_nirpe_s1
  port :wsel_fdp_topdata_s1 => [:nir_par, :_in]

  instance :inst_par, SparcIfuPar34
  port [:inst_par, :out] => :erd_erc_fetpe_s1
  port :wsel_fdp_fetdata_s1 => [:inst_par, :_in]

  instance :tt_tag_par0, SparcIfuPar32
  port [:tt_tag_par0, :out] => :tt_tag_par0_out
  port :tt_tag_par0_in => [:tt_tag_par0, :_in]

  instance :tt_tag_par1, SparcIfuPar32
  port [:tt_tag_par1, :out] => :tt_tag_par1_out
  port :tt_tag_par1_in => [:tt_tag_par1, :_in]

  instance :tt_data_par0, SparcIfuPar32
  port [:tt_data_par0, :out] => :tt_data_par0_out
  port :tt_data_par0_in => [:tt_data_par0, :_in]

  instance :tt_data_par1, SparcIfuPar16
  port [:tt_data_par1, :out] => :tt_data_par1_out
  port :tt_data_par1_in => [:tt_data_par1, :_in]

  instance :itlbrd_mux, DpMux2es277, SIZE: 64
  port [:itlbrd_mux, :dout] => :itlbrd_mux_dout
  port :formatted_tte_tag => [:itlbrd_mux, :in0]
  port :formatted_tte_data => [:itlbrd_mux, :in1]
  port :fcl_erb_itlbrd_data_s => [:itlbrd_mux, :sel]

  instance :err_mux, DpMux4ds278, SIZE: 64
  port [:err_mux, :dout] => :err_mux_dout
  port :err_mux_in0 => [:err_mux, :in0]
  port :err_mux_in1 => [:err_mux, :in1]
  port :err_mux_in2 => [:err_mux, :in2]
  port :err_mux_in3 => [:err_mux, :in3]
  port :erc_erd_errasi_sel_en_l => [:err_mux, :sel0_l]
  port :erc_erd_errasi_sel_stat_l => [:err_mux, :sel1_l]
  port :erc_erd_errasi_sel_inj_l => [:err_mux, :sel2_l]
  port :erc_erd_errasi_sel_addr_l => [:err_mux, :sel3_l]

  instance :misc_asi_mux, DpMux3ds252, SIZE: 64
  port [:misc_asi_mux, :dout] => :misc_asi_mux_dout
  port :misc_asi_mux_in0 => [:misc_asi_mux, :in0]
  port :misc_asi_mux_in1 => [:misc_asi_mux, :in1]
  port :misc_asi_mux_in2 => [:misc_asi_mux, :in2]
  port :erc_erd_miscasi_sel_ict_l => [:misc_asi_mux, :sel0_l]
  port :erc_erd_miscasi_sel_imask_l => [:misc_asi_mux, :sel1_l]
  port :erc_erd_miscasi_sel_other_l => [:misc_asi_mux, :sel2_l]

  instance :final_asi_mux, DpMux4ds278, SIZE: 64
  port [:final_asi_mux, :dout] => :ldxa_data_s
  port :tlb_asi_data => [:final_asi_mux, :in0]
  port :err_asi_data => [:final_asi_mux, :in1]
  port :misc_asi_data => [:final_asi_mux, :in2]
  port :final_asi_mux_in3 => [:final_asi_mux, :in3]
  port :erc_erd_asisrc_sel_itlb_s_l => [:final_asi_mux, :sel0_l]
  port :erc_erd_asisrc_sel_err_s_l => [:final_asi_mux, :sel1_l]
  port :erc_erd_asisrc_sel_misc_s_l => [:final_asi_mux, :sel2_l]
  port :erc_erd_asisrc_sel_icd_s_l => [:final_asi_mux, :sel3_l]

  instance :ldxa_reg, DffS79, SIZE: 64
  port :ldxa_data_s => [:ldxa_reg, :din]
  port :clk => [:ldxa_reg, :clk]
  port [:ldxa_reg, :q] => :ldxa_data_d
  port :se => [:ldxa_reg, :se]
  port :ldxa_reg_si => [:ldxa_reg, :si]

  instance :pcs1_reg, DffS144, SIZE: 48
  port :fdp_erb_pc_f => [:pcs1_reg, :din]
  port :clk => [:pcs1_reg, :clk]
  port [:pcs1_reg, :q] => :pcs1_reg_q
  port :se => [:pcs1_reg, :se]
  port :pcs1_reg_si => [:pcs1_reg, :si]

  instance :padd_reg, DffS279, SIZE: 36
  port :paddr_s1 => [:padd_reg, :din]
  port :clk => [:padd_reg, :clk]
  port [:padd_reg, :q] => :padd_reg_q
  port :se => [:padd_reg, :se]
  port :padd_reg_si => [:padd_reg, :si]

  instance :pcd1_reg, DffS280, SIZE: 44
  port :pcd1_reg_din => [:pcd1_reg, :din]
  port :clk => [:pcd1_reg, :clk]
  port [:pcd1_reg, :q] => :pcd1_reg_q
  port :se => [:pcd1_reg, :se]
  port :pcd1_reg_si => [:pcd1_reg, :si]

  instance :irf_reg, DffS66, SIZE: 16
  port :irf_reg_din => [:irf_reg, :din]
  port :clk => [:irf_reg, :clk]
  port [:irf_reg, :q] => :irf_reg_q
  port :se => [:irf_reg, :se]
  port :irf_reg_si => [:irf_reg, :si]

  instance :itlbidx_reg, DffS98, SIZE: 6
  port :tlu_itlb_rw_index_g => [:itlbidx_reg, :din]
  port :clk => [:itlbidx_reg, :clk]
  port [:itlbidx_reg, :q] => :itlb_asi_index
  port :se => [:itlbidx_reg, :se]
  port :itlbidx_reg_si => [:itlbidx_reg, :si]

  instance :lsadr_reg, DffS280, SIZE: 44
  port :lsu_ifu_err_addr => [:lsadr_reg, :din]
  port :clk => [:lsadr_reg, :clk]
  port [:lsadr_reg, :q] => :lsu_err_addr
  port :se => [:lsadr_reg, :se]
  port :lsadr_reg_si => [:lsadr_reg, :si]

  instance :t0_eadr_mx0, DpMux4ds281, SIZE: 44
  port [:t0_eadr_mx0, :dout] => :t0_eadr_mx0_out
  port :t0_eadr_mx0_in0 => [:t0_eadr_mx0, :in0]
  port :t0_eadr_mx0_in1 => [:t0_eadr_mx0, :in1]
  port :t0_eadr_mx0_in2 => [:t0_eadr_mx0, :in2]
  port :lsu_err_addr => [:t0_eadr_mx0, :in3]
  port :t0_eadr_mx0_sel0_l => [:t0_eadr_mx0, :sel0_l]
  port :t0_eadr_mx0_sel1_l => [:t0_eadr_mx0, :sel1_l]
  port :t0_eadr_mx0_sel2_l => [:t0_eadr_mx0, :sel2_l]
  port :t0_eadr_mx0_sel3_l => [:t0_eadr_mx0, :sel3_l]

  instance :t0_eadr_mx1, DpMux4ds281, SIZE: 44
  port [:t0_eadr_mx1, :dout] => :t0_eadr_mx1_out
  port :pc_d1 => [:t0_eadr_mx1, :in0]
  port :t0_eadr_mx1_in1 => [:t0_eadr_mx1, :in1]
  port :t0_eadr_mx1_in2 => [:t0_eadr_mx1, :in2]
  port :t0_eadr_mx1_in3 => [:t0_eadr_mx1, :in3]
  port :t0_eadr_mx1_sel0_l => [:t0_eadr_mx1, :sel0_l]
  port :t0_eadr_mx1_sel1_l => [:t0_eadr_mx1, :sel1_l]
  port :t0_eadr_mx1_sel2_l => [:t0_eadr_mx1, :sel2_l]
  port :t0_eadr_mx1_sel3_l => [:t0_eadr_mx1, :sel3_l]

  instance :t0_eadr_mx2, DpMux4ds281, SIZE: 44
  port [:t0_eadr_mx2, :dout] => :t0_err_addr_nxt
  port :t0_eadr_mx0_out => [:t0_eadr_mx2, :in0]
  port :t0_eadr_mx1_out => [:t0_eadr_mx2, :in1]
  port :t0_eadr_mx2_in2 => [:t0_eadr_mx2, :in2]
  port :t0_err_addr => [:t0_eadr_mx2, :in3]
  port :t0_eadr_mx2_sel0_l => [:t0_eadr_mx2, :sel0_l]
  port :t0_eadr_mx2_sel1_l => [:t0_eadr_mx2, :sel1_l]
  port :t0_eadr_mx2_sel2_l => [:t0_eadr_mx2, :sel2_l]
  port :t0_eadr_mx2_sel3_l => [:t0_eadr_mx2, :sel3_l]

  instance :t0_eadr_reg, DffS280, SIZE: 44
  port :t0_err_addr_nxt => [:t0_eadr_reg, :din]
  port :clk => [:t0_eadr_reg, :clk]
  port [:t0_eadr_reg, :q] => :t0_err_addr
  port :se => [:t0_eadr_reg, :se]
  port :t0_eadr_reg_si => [:t0_eadr_reg, :si]

  instance :t1_eadr_mx0, DpMux4ds281, SIZE: 44
  port [:t1_eadr_mx0, :dout] => :t1_eadr_mx0_out
  port :t1_eadr_mx0_in0 => [:t1_eadr_mx0, :in0]
  port :t1_eadr_mx0_in1 => [:t1_eadr_mx0, :in1]
  port :t1_eadr_mx0_in2 => [:t1_eadr_mx0, :in2]
  port :lsu_err_addr => [:t1_eadr_mx0, :in3]
  port :t1_eadr_mx0_sel0_l => [:t1_eadr_mx0, :sel0_l]
  port :t1_eadr_mx0_sel1_l => [:t1_eadr_mx0, :sel1_l]
  port :t1_eadr_mx0_sel2_l => [:t1_eadr_mx0, :sel2_l]
  port :t1_eadr_mx0_sel3_l => [:t1_eadr_mx0, :sel3_l]

  instance :t1_eadr_mx1, DpMux4ds281, SIZE: 44
  port [:t1_eadr_mx1, :dout] => :t1_eadr_mx1_out
  port :pc_d1 => [:t1_eadr_mx1, :in0]
  port :t1_eadr_mx1_in1 => [:t1_eadr_mx1, :in1]
  port :t1_eadr_mx1_in2 => [:t1_eadr_mx1, :in2]
  port :t1_eadr_mx1_in3 => [:t1_eadr_mx1, :in3]
  port :t1_eadr_mx1_sel0_l => [:t1_eadr_mx1, :sel0_l]
  port :t1_eadr_mx1_sel1_l => [:t1_eadr_mx1, :sel1_l]
  port :t1_eadr_mx1_sel2_l => [:t1_eadr_mx1, :sel2_l]
  port :t1_eadr_mx1_sel3_l => [:t1_eadr_mx1, :sel3_l]

  instance :t1_eadr_mx2, DpMux4ds281, SIZE: 44
  port [:t1_eadr_mx2, :dout] => :t1_err_addr_nxt
  port :t1_eadr_mx0_out => [:t1_eadr_mx2, :in0]
  port :t1_eadr_mx1_out => [:t1_eadr_mx2, :in1]
  port :t1_eadr_mx2_in2 => [:t1_eadr_mx2, :in2]
  port :t1_err_addr => [:t1_eadr_mx2, :in3]
  port :t1_eadr_mx2_sel0_l => [:t1_eadr_mx2, :sel0_l]
  port :t1_eadr_mx2_sel1_l => [:t1_eadr_mx2, :sel1_l]
  port :t1_eadr_mx2_sel2_l => [:t1_eadr_mx2, :sel2_l]
  port :t1_eadr_mx2_sel3_l => [:t1_eadr_mx2, :sel3_l]

  instance :t1_eadr_reg, DffS280, SIZE: 44
  port :t1_err_addr_nxt => [:t1_eadr_reg, :din]
  port :clk => [:t1_eadr_reg, :clk]
  port [:t1_eadr_reg, :q] => :t1_err_addr
  port :se => [:t1_eadr_reg, :se]
  port :t1_eadr_reg_si => [:t1_eadr_reg, :si]

  instance :t2_eadr_mx0, DpMux4ds281, SIZE: 44
  port [:t2_eadr_mx0, :dout] => :t2_eadr_mx0_out
  port :t2_eadr_mx0_in0 => [:t2_eadr_mx0, :in0]
  port :t2_eadr_mx0_in1 => [:t2_eadr_mx0, :in1]
  port :t2_eadr_mx0_in2 => [:t2_eadr_mx0, :in2]
  port :lsu_err_addr => [:t2_eadr_mx0, :in3]
  port :t2_eadr_mx0_sel0_l => [:t2_eadr_mx0, :sel0_l]
  port :t2_eadr_mx0_sel1_l => [:t2_eadr_mx0, :sel1_l]
  port :t2_eadr_mx0_sel2_l => [:t2_eadr_mx0, :sel2_l]
  port :t2_eadr_mx0_sel3_l => [:t2_eadr_mx0, :sel3_l]

  instance :t2_eadr_mx1, DpMux4ds281, SIZE: 44
  port [:t2_eadr_mx1, :dout] => :t2_eadr_mx1_out
  port :pc_d1 => [:t2_eadr_mx1, :in0]
  port :t2_eadr_mx1_in1 => [:t2_eadr_mx1, :in1]
  port :t2_eadr_mx1_in2 => [:t2_eadr_mx1, :in2]
  port :t2_eadr_mx1_in3 => [:t2_eadr_mx1, :in3]
  port :t2_eadr_mx1_sel0_l => [:t2_eadr_mx1, :sel0_l]
  port :t2_eadr_mx1_sel1_l => [:t2_eadr_mx1, :sel1_l]
  port :t2_eadr_mx1_sel2_l => [:t2_eadr_mx1, :sel2_l]
  port :t2_eadr_mx1_sel3_l => [:t2_eadr_mx1, :sel3_l]

  instance :t2_eadr_mx2, DpMux4ds281, SIZE: 44
  port [:t2_eadr_mx2, :dout] => :t2_err_addr_nxt
  port :t2_eadr_mx0_out => [:t2_eadr_mx2, :in0]
  port :t2_eadr_mx1_out => [:t2_eadr_mx2, :in1]
  port :t2_eadr_mx2_in2 => [:t2_eadr_mx2, :in2]
  port :t2_err_addr => [:t2_eadr_mx2, :in3]
  port :t2_eadr_mx2_sel0_l => [:t2_eadr_mx2, :sel0_l]
  port :t2_eadr_mx2_sel1_l => [:t2_eadr_mx2, :sel1_l]
  port :t2_eadr_mx2_sel2_l => [:t2_eadr_mx2, :sel2_l]
  port :t2_eadr_mx2_sel3_l => [:t2_eadr_mx2, :sel3_l]

  instance :t2_eadr_reg, DffS280, SIZE: 44
  port :t2_err_addr_nxt => [:t2_eadr_reg, :din]
  port :clk => [:t2_eadr_reg, :clk]
  port [:t2_eadr_reg, :q] => :t2_err_addr
  port :se => [:t2_eadr_reg, :se]
  port :t2_eadr_reg_si => [:t2_eadr_reg, :si]

  instance :t3_eadr_mx0, DpMux4ds281, SIZE: 44
  port [:t3_eadr_mx0, :dout] => :t3_eadr_mx0_out
  port :t3_eadr_mx0_in0 => [:t3_eadr_mx0, :in0]
  port :t3_eadr_mx0_in1 => [:t3_eadr_mx0, :in1]
  port :t3_eadr_mx0_in2 => [:t3_eadr_mx0, :in2]
  port :lsu_err_addr => [:t3_eadr_mx0, :in3]
  port :t3_eadr_mx0_sel0_l => [:t3_eadr_mx0, :sel0_l]
  port :t3_eadr_mx0_sel1_l => [:t3_eadr_mx0, :sel1_l]
  port :t3_eadr_mx0_sel2_l => [:t3_eadr_mx0, :sel2_l]
  port :t3_eadr_mx0_sel3_l => [:t3_eadr_mx0, :sel3_l]

  instance :t3_eadr_mx1, DpMux4ds281, SIZE: 44
  port [:t3_eadr_mx1, :dout] => :t3_eadr_mx1_out
  port :pc_d1 => [:t3_eadr_mx1, :in0]
  port :t3_eadr_mx1_in1 => [:t3_eadr_mx1, :in1]
  port :t3_eadr_mx1_in2 => [:t3_eadr_mx1, :in2]
  port :t3_eadr_mx1_in3 => [:t3_eadr_mx1, :in3]
  port :t3_eadr_mx1_sel0_l => [:t3_eadr_mx1, :sel0_l]
  port :t3_eadr_mx1_sel1_l => [:t3_eadr_mx1, :sel1_l]
  port :t3_eadr_mx1_sel2_l => [:t3_eadr_mx1, :sel2_l]
  port :t3_eadr_mx1_sel3_l => [:t3_eadr_mx1, :sel3_l]

  instance :t3_eadr_mx2, DpMux4ds281, SIZE: 44
  port [:t3_eadr_mx2, :dout] => :t3_err_addr_nxt
  port :t3_eadr_mx0_out => [:t3_eadr_mx2, :in0]
  port :t3_eadr_mx1_out => [:t3_eadr_mx2, :in1]
  port :t3_eadr_mx2_in2 => [:t3_eadr_mx2, :in2]
  port :t3_err_addr => [:t3_eadr_mx2, :in3]
  port :t3_eadr_mx2_sel0_l => [:t3_eadr_mx2, :sel0_l]
  port :t3_eadr_mx2_sel1_l => [:t3_eadr_mx2, :sel1_l]
  port :t3_eadr_mx2_sel2_l => [:t3_eadr_mx2, :sel2_l]
  port :t3_eadr_mx2_sel3_l => [:t3_eadr_mx2, :sel3_l]

  instance :t3_eadr_reg, DffS280, SIZE: 44
  port :t3_err_addr_nxt => [:t3_eadr_reg, :din]
  port :clk => [:t3_eadr_reg, :clk]
  port [:t3_eadr_reg, :q] => :t3_err_addr
  port :se => [:t3_eadr_reg, :se]
  port :t3_eadr_reg_si => [:t3_eadr_reg, :si]

  instance :asi_eadr_mx, DpMux4ds281, SIZE: 44
  port [:asi_eadr_mx, :dout] => :err_addr_asidata
  port :t0_err_addr => [:asi_eadr_mx, :in0]
  port :t1_err_addr => [:asi_eadr_mx, :in1]
  port :t2_err_addr => [:asi_eadr_mx, :in2]
  port :t3_err_addr => [:asi_eadr_mx, :in3]
  port :asi_eadr_mx_sel0_l => [:asi_eadr_mx, :sel0_l]
  port :asi_eadr_mx_sel1_l => [:asi_eadr_mx, :sel1_l]
  port :asi_eadr_mx_sel2_l => [:asi_eadr_mx, :sel2_l]
  port :asi_eadr_mx_sel3_l => [:asi_eadr_mx, :sel3_l]

  instance :imask_en_mux, DpMux2es282, SIZE: 39
  port [:imask_en_mux, :dout] => :imask_next
  port :erb_dtu_imask => [:imask_en_mux, :in0]
  port :imask_en_mux_in1 => [:imask_en_mux, :in1]
  port :erc_erd_ld_imask => [:imask_en_mux, :sel]

  instance :imask_reg, DffrS283, SIZE: 39
  port :imask_next => [:imask_reg, :din]
  port :clk => [:imask_reg, :clk]
  port :erb_reset => [:imask_reg, :rst]
  port [:imask_reg, :q] => :erb_dtu_imask
  port :se => [:imask_reg, :se]
  port :imask_reg_si => [:imask_reg, :si]

  instance :s0, Sink, SIZE: 4
  port :s0_in => [:s0, :_in]

  behavior do
    clk <= rclk
    erd_erc_tte_pgsz <= cat(itlb_rd_tte_data[23], itlb_rd_tte_data[16], itlb_rd_tte_data[12])
    formatted_tte_tag <= cat(
      itlb_rd_tte_tag[58..55], itlb_rd_tte_tag[54], itlb_rd_tte_tag[27], itlb_rd_tte_tag[17],
      itlb_rd_tte_tag[13], itlb_rd_tte_tag[53].replicate(8), itlb_rd_tte_tag[53..34],
      itlb_rd_tte_tag[33..28], itlb_rd_tte_tag[23..18], itlb_rd_tte_tag[16..14],
      itlb_rd_tte_tag[12..0]
    )
    formatted_tte_data <= cat(
      itlb_rd_tte_tag[26], erc_erd_pgsz_b1, erc_erd_pgsz_b0, itlb_rd_tte_data[10],
      itlb_rd_tte_data[9], lit(0, width: 10), itlb_rd_tte_data[23], itlb_rd_tte_tag[24],
      itlb_rd_tte_data[42], itlb_rd_tte_data[23], itlb_rd_tte_data[16], itlb_rd_tte_data[12],
      lit(0, width: 2), lit(0, width: 1), itlb_rd_tte_data[41..30], itlb_rd_tte_data[29..24],
      itlb_rd_tte_data[22..17], itlb_rd_tte_data[15..13], lit(0, width: 6), itlb_rd_tte_data[8],
      itlb_rd_tte_data[7], itlb_rd_tte_data[6], itlb_rd_tte_data[5], itlb_rd_tte_data[4],
      itlb_rd_tte_data[3], lit(0, width: 1)
    )
    ifu_lsu_ldxa_data_w2 <= ldxa_data_d
    ifet_addr_f <= cat(ifq_erb_wrtag_f, ifq_erb_wrindex_f)
    tags_reg_si <= lit(0, width: 116)
    vbits_reg_si <= lit(0, width: 4)
    tag_par0_in <= cat(lit(0, width: 3), ictags_s1[28..0])
    tag_par1_in <= cat(lit(0, width: 3), ictags_s1[57..29])
    tag_par2_in <= cat(lit(0, width: 3), ictags_s1[86..58])
    tag_par3_in <= cat(lit(0, width: 3), ictags_s1[115..87])
    tag_asi_data <= asitag_mux_dout
    asitag_mux_in0 <= cat(icv_data_s1[0], lit(0, width: 1), ictags_s1[28], lit(0, width: 1), ictags_s1[27..0])
    asitag_mux_in1 <= cat(icv_data_s1[1], lit(0, width: 1), ictags_s1[57], lit(0, width: 1), ictags_s1[56..29])
    asitag_mux_in2 <= cat(icv_data_s1[2], lit(0, width: 1), ictags_s1[86], lit(0, width: 1), ictags_s1[85..58])
    asitag_mux_in3 <= cat(icv_data_s1[3], lit(0, width: 1), ictags_s1[115], lit(0, width: 1), ictags_s1[114..87])
    asitag_mux_sel0_l <= erc_erd_asiway_s1_l[0]
    asitag_mux_sel1_l <= erc_erd_asiway_s1_l[1]
    asitag_mux_sel2_l <= erc_erd_asiway_s1_l[2]
    asitag_mux_sel3_l <= erc_erd_asiway_s1_l[3]
    tt_tag_par0_in <= cat(itlb_rd_tte_tag[33..27], itlb_rd_tte_tag[25], itlb_rd_tte_tag[23..0])
    tt_tag_par1_in <= cat(lit(0, width: 7), itlb_rd_tte_tag[58..34])
    tt_data_par0_in <= itlb_rd_tte_data[31..0]
    tt_data_par1_in <= cat(lit(0, width: 5), itlb_rd_tte_data[42..32])
    tlb_asi_data <= itlbrd_mux_dout
    err_asi_data <= err_mux_dout
    err_mux_in0 <= cat(lit(0, width: 62), erc_erd_erren_asidata)
    err_mux_in1 <= cat(lit(0, width: 32), erc_erd_errstat_asidata, lit(0, width: 9))
    err_mux_in2 <= cat(lit(0, width: 32), erc_erd_errinj_asidata)
    err_mux_in3 <= cat(lit(0, width: 16), err_addr_asidata, lit(0, width: 4))
    misc_asi_data <= misc_asi_mux_dout
    misc_asi_mux_in0 <= cat(lit(0, width: 29), tag_asi_data[31..28], lit(0, width: 3), tag_asi_data[27..0])
    misc_asi_mux_in1 <= cat(lit(0, width: 25), erb_dtu_imask)
    misc_asi_mux_in2 <= lit(0, width: 64)
    final_asi_mux_in3 <= cat(lit(0, width: 30), wsel_erb_asidata_s[0], wsel_erb_asidata_s[33..1])
    ldxa_reg_si <= lit(0, width: 64)
    pc_s1 <= pcs1_reg_q
    pcs1_reg_si <= lit(0, width: 48)
    paddr_d1 <= padd_reg_q
    padd_reg_si <= lit(0, width: 36)
    pcd1_reg_din <= pc_s1[47..4]
    pc_d1 <= pcd1_reg_q
    pcd1_reg_si <= lit(0, width: 44)
    irf_reg_din <= cat(exu_ifu_err_reg_m, exu_ifu_err_synd_m)
    irfsynd_w <= irf_reg_q[7..0]
    irfaddr_4_w <= irf_reg_q[12]
    irf_reg_si <= lit(0, width: 16)
    itlbidx_reg_si <= lit(0, width: 6)
    lsadr_reg_si <= lit(0, width: 44)
    t0_eadr_mx0_in0 <= cat(lit(0, width: 24), irfsynd_w, lit(0, width: 4), irfaddr_w)
    t0_eadr_mx0_in1 <= cat(lit(0, width: 38), itlb_asi_index)
    t0_eadr_mx0_in2 <= cat(
      lit(0, width: 17), ffu_ifu_err_synd_w2[13..7], lit(0, width: 1), ffu_ifu_err_synd_w2[6..0],
      lit(0, width: 6), ffu_ifu_err_reg_w2
    )
    t0_eadr_mx0_sel0_l <= erc_erd_eadr0_sel_irf_l[0]
    t0_eadr_mx0_sel1_l <= erc_erd_eadr0_sel_itlb_l[0]
    t0_eadr_mx0_sel2_l <= erc_erd_eadr0_sel_frf_l[0]
    t0_eadr_mx0_sel3_l <= erc_erd_eadr0_sel_lsu_l[0]
    t0_eadr_mx1_in1 <= cat(lit(0, width: 8), paddr_d1)
    t0_eadr_mx1_in2 <= cat(lit(0, width: 8), ifet_addr_f)
    t0_eadr_mx1_in3 <= cat(lit(0, width: 8), spu_ifu_err_addr_w2)
    t0_eadr_mx1_sel0_l <= erc_erd_eadr1_sel_pcd1_l[0]
    t0_eadr_mx1_sel1_l <= erc_erd_eadr1_sel_l1pa_l[0]
    t0_eadr_mx1_sel2_l <= erc_erd_eadr1_sel_l2pa_l[0]
    t0_eadr_mx1_sel3_l <= erc_erd_eadr1_sel_other_l[0]
    t0_eadr_mx2_in2 <= ifq_erb_asidata_i2[47..4]
    t0_eadr_mx2_sel0_l <= erc_erd_eadr2_sel_mx0_l[0]
    t0_eadr_mx2_sel1_l <= erc_erd_eadr2_sel_mx1_l[0]
    t0_eadr_mx2_sel2_l <= erc_erd_eadr2_sel_wrt_l[0]
    t0_eadr_mx2_sel3_l <= erc_erd_eadr2_sel_old_l[0]
    t0_eadr_reg_si <= lit(0, width: 44)
    t1_eadr_mx0_in0 <= cat(lit(0, width: 24), irfsynd_w, lit(0, width: 4), irfaddr_w)
    t1_eadr_mx0_in1 <= cat(lit(0, width: 38), itlb_asi_index)
    t1_eadr_mx0_in2 <= cat(
      lit(0, width: 17), ffu_ifu_err_synd_w2[13..7], lit(0, width: 1), ffu_ifu_err_synd_w2[6..0],
      lit(0, width: 6), ffu_ifu_err_reg_w2
    )
    t1_eadr_mx0_sel0_l <= erc_erd_eadr0_sel_irf_l[1]
    t1_eadr_mx0_sel1_l <= erc_erd_eadr0_sel_itlb_l[1]
    t1_eadr_mx0_sel2_l <= erc_erd_eadr0_sel_frf_l[1]
    t1_eadr_mx0_sel3_l <= erc_erd_eadr0_sel_lsu_l[1]
    t1_eadr_mx1_in1 <= cat(lit(0, width: 8), paddr_d1)
    t1_eadr_mx1_in2 <= cat(lit(0, width: 8), ifet_addr_f)
    t1_eadr_mx1_in3 <= cat(lit(0, width: 8), spu_ifu_err_addr_w2)
    t1_eadr_mx1_sel0_l <= erc_erd_eadr1_sel_pcd1_l[1]
    t1_eadr_mx1_sel1_l <= erc_erd_eadr1_sel_l1pa_l[1]
    t1_eadr_mx1_sel2_l <= erc_erd_eadr1_sel_l2pa_l[1]
    t1_eadr_mx1_sel3_l <= erc_erd_eadr1_sel_other_l[1]
    t1_eadr_mx2_in2 <= ifq_erb_asidata_i2[47..4]
    t1_eadr_mx2_sel0_l <= erc_erd_eadr2_sel_mx0_l[1]
    t1_eadr_mx2_sel1_l <= erc_erd_eadr2_sel_mx1_l[1]
    t1_eadr_mx2_sel2_l <= erc_erd_eadr2_sel_wrt_l[1]
    t1_eadr_mx2_sel3_l <= erc_erd_eadr2_sel_old_l[1]
    t1_eadr_reg_si <= lit(0, width: 44)
    t2_eadr_mx0_in0 <= cat(lit(0, width: 24), irfsynd_w, lit(0, width: 4), irfaddr_w)
    t2_eadr_mx0_in1 <= cat(lit(0, width: 38), itlb_asi_index)
    t2_eadr_mx0_in2 <= cat(
      lit(0, width: 17), ffu_ifu_err_synd_w2[13..7], lit(0, width: 1), ffu_ifu_err_synd_w2[6..0],
      lit(0, width: 6), ffu_ifu_err_reg_w2
    )
    t2_eadr_mx0_sel0_l <= erc_erd_eadr0_sel_irf_l[2]
    t2_eadr_mx0_sel1_l <= erc_erd_eadr0_sel_itlb_l[2]
    t2_eadr_mx0_sel2_l <= erc_erd_eadr0_sel_frf_l[2]
    t2_eadr_mx0_sel3_l <= erc_erd_eadr0_sel_lsu_l[2]
    t2_eadr_mx1_in1 <= cat(lit(0, width: 8), paddr_d1)
    t2_eadr_mx1_in2 <= cat(lit(0, width: 8), ifet_addr_f)
    t2_eadr_mx1_in3 <= cat(lit(0, width: 8), spu_ifu_err_addr_w2)
    t2_eadr_mx1_sel0_l <= erc_erd_eadr1_sel_pcd1_l[2]
    t2_eadr_mx1_sel1_l <= erc_erd_eadr1_sel_l1pa_l[2]
    t2_eadr_mx1_sel2_l <= erc_erd_eadr1_sel_l2pa_l[2]
    t2_eadr_mx1_sel3_l <= erc_erd_eadr1_sel_other_l[2]
    t2_eadr_mx2_in2 <= ifq_erb_asidata_i2[47..4]
    t2_eadr_mx2_sel0_l <= erc_erd_eadr2_sel_mx0_l[2]
    t2_eadr_mx2_sel1_l <= erc_erd_eadr2_sel_mx1_l[2]
    t2_eadr_mx2_sel2_l <= erc_erd_eadr2_sel_wrt_l[2]
    t2_eadr_mx2_sel3_l <= erc_erd_eadr2_sel_old_l[2]
    t2_eadr_reg_si <= lit(0, width: 44)
    t3_eadr_mx0_in0 <= cat(lit(0, width: 24), irfsynd_w, lit(0, width: 4), irfaddr_w)
    t3_eadr_mx0_in1 <= cat(lit(0, width: 38), itlb_asi_index)
    t3_eadr_mx0_in2 <= cat(
      lit(0, width: 17), ffu_ifu_err_synd_w2[13..7], lit(0, width: 1), ffu_ifu_err_synd_w2[6..0],
      lit(0, width: 6), ffu_ifu_err_reg_w2
    )
    t3_eadr_mx0_sel0_l <= erc_erd_eadr0_sel_irf_l[3]
    t3_eadr_mx0_sel1_l <= erc_erd_eadr0_sel_itlb_l[3]
    t3_eadr_mx0_sel2_l <= erc_erd_eadr0_sel_frf_l[3]
    t3_eadr_mx0_sel3_l <= erc_erd_eadr0_sel_lsu_l[3]
    t3_eadr_mx1_in1 <= cat(lit(0, width: 8), paddr_d1)
    t3_eadr_mx1_in2 <= cat(lit(0, width: 8), ifet_addr_f)
    t3_eadr_mx1_in3 <= cat(lit(0, width: 8), spu_ifu_err_addr_w2)
    t3_eadr_mx1_sel0_l <= erc_erd_eadr1_sel_pcd1_l[3]
    t3_eadr_mx1_sel1_l <= erc_erd_eadr1_sel_l1pa_l[3]
    t3_eadr_mx1_sel2_l <= erc_erd_eadr1_sel_l2pa_l[3]
    t3_eadr_mx1_sel3_l <= erc_erd_eadr1_sel_other_l[3]
    t3_eadr_mx2_in2 <= ifq_erb_asidata_i2[47..4]
    t3_eadr_mx2_sel0_l <= erc_erd_eadr2_sel_mx0_l[3]
    t3_eadr_mx2_sel1_l <= erc_erd_eadr2_sel_mx1_l[3]
    t3_eadr_mx2_sel2_l <= erc_erd_eadr2_sel_wrt_l[3]
    t3_eadr_mx2_sel3_l <= erc_erd_eadr2_sel_old_l[3]
    t3_eadr_reg_si <= lit(0, width: 44)
    asi_eadr_mx_sel0_l <= erc_erd_asi_thr_l[0]
    asi_eadr_mx_sel1_l <= erc_erd_asi_thr_l[1]
    asi_eadr_mx_sel2_l <= erc_erd_asi_thr_l[2]
    asi_eadr_mx_sel3_l <= erc_erd_asi_thr_l[3]
    imask_en_mux_in1 <= ifq_erb_asidata_i2[38..0]
    imask_reg_si <= lit(0, width: 39)
    s0_in <= pc_s1[3..0]
    paddr_s1_5_0 <= pc_s1[9..4]
    paddr_s1 <= cat(itlb_ifq_paddr_s, paddr_s1_5_0)
    irfaddr_w_3_0 <= irf_reg_q[11..8]
    irfaddr_w_4_4 <= (irfaddr_4_w ^ (irf_reg_q[13] & irf_reg_q[11]))
    irfaddr_w_7_5 <= irf_reg_q[15..13]
    irfaddr_w <= cat(irfaddr_w_7_5, irfaddr_w_4_4, irfaddr_w_3_0)
    erd_erc_tagpe_s1 <= cat(tag_par3_out, tag_par2_out, tag_par1_out, tag_par0_out)
    erd_erc_tlbt_pe_s1 <= cat(tt_tag_par1_out, tt_tag_par0_out)
    erd_erc_tlbd_pe_s1 <= cat(tt_data_par1_out, tt_data_par0_out)
    so <= lit(0, width: 1)
  end
end
