# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_l2d_sp_512kb_cust.v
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

# libs/tisram/soc/n2_l2d_sp_512kb_cust_l/n2_l2d_sp_512kb_cust/rtl/n2_l2d_sp_512kb_cust.v:16197 (fixed configuration)
class N2ClkClstrHdrCust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_clk_clstr_hdr_cust"
  end

  input :gclk
  input :l2clk
  input :cluster_arst_l
  input :ccu_div_ph
  input :cluster_div_en
  input :tcu_div_bypass
  input :scan_in
  input :scan_en
  input :tcu_aclk
  input :tcu_bclk
  input :ccu_cmp_slow_sync_en
  input :ccu_slow_cmp_sync_en
  input :tcu_pce_ov
  input :tcu_clk_stop
  input :rst_por_
  input :rst_wmr_
  input :rst_wmr_protect
  input :tcu_wr_inhibit
  input :tcu_atpg_mode
  output :array_wr_inhibit
  output :aclk_wmr
  output :aclk
  output :bclk
  output :cmp_slow_sync_en
  output :slow_cmp_sync_en
  output :pce_ov
  output :por_
  output :wmr_
  output :wmr_protect
  output :scan_out
  output :cclk

  wire :div_r
  wire :cluster_div_en_n
  wire :tcu_div_bypass_n
  wire :sel0
  wire :sel1
  wire :div_out
  wire :array_wr_inhibit_n
  wire :cclk_n
  wire :pre_cclk
  wire :div_clk
  wire :l1clk
  wire :l1gclk
  wire :aclk_gated
  wire :bclk_gated
  wire :scan_en_gated
  wire :scan_out_pre_mux
  wire :aclk_gated_n
  wire :bclk_gated_n
  wire :scan_en_gated_n
  wire :tcu_atpg_mode_n
  wire :scan_ch
  wire :clk_stop_synced
  wire :rst_wmr_protect_n
  wire :aclk_wmr_n
  wire :div_r_sync
  wire :sel0_n
  wire :sel1_n
  wire :div_ph_blatch
  wire :div_r_sync_n
  wire :div_mux
  wire :ccu_div_ph_ff
  wire :ccu_div_ph_flop_unused
  wire :blatch_divr_unused
  wire :gclk_reset
  wire :gclk_reset_n
  wire :alatch_unused
  wire :clk_stop_synced_stg1
  wire :clk_stop_synced_stg2
  wire :clk_stop_del_stg1_unused
  wire :clk_stop_del_stg2_unused
  wire :clk_stop_synced_stg2_gated
  wire :clk_stop_synced_stg2_n
  wire :clk_stop_synced_n
  wire :clk_stop_synced_stg3
  wire :clk_stop_synced_stg4
  wire :clk_stop_synced_stg5
  wire :array_wr_inhibit1
  wire :array_wr_inhibit2
  wire :array_wr_inhibit1_n
  wire :array_wr_inhibit2_n
  wire :cluster_arst
  wire :clk_stop_del_stg3_unused
  wire :clk_stop_del_stg4_unused
  wire :clk_stop_del_stg5_unused
  wire :gclk_header_pce
  wire :gclk_header_pce_ov
  wire :gclk_header_stop
  wire :l1_header_pce
  wire :l1_header_pce_ov
  wire :l1_header_stop
  wire :ccu_div_ph_flop_si
  wire :ccu_div_ph_flop_siclk
  wire :ccu_div_ph_flop_soclk
  wire :blatch_divr_si
  wire :blatch_divr_siclk
  wire :blatch_divr_soclk
  wire :alatch_in_sel0
  wire :alatch_si
  wire :alatch_siclk
  wire :alatch_soclk
  wire :alatch_se
  wire :clk_stop_del_stg1_si
  wire :clk_stop_del_stg1_siclk
  wire :clk_stop_del_stg1_soclk
  wire :clk_stop_del_stg2_si
  wire :clk_stop_del_stg2_siclk
  wire :clk_stop_del_stg2_soclk
  wire :clk_stop_del_stg3_si
  wire :clk_stop_del_stg3_siclk
  wire :clk_stop_del_stg3_soclk
  wire :clk_stop_del_stg4_si
  wire :clk_stop_del_stg4_siclk
  wire :clk_stop_del_stg4_soclk
  wire :clk_stop_del_stg5_si
  wire :clk_stop_del_stg5_siclk
  wire :clk_stop_del_stg5_soclk

  instance :aclk_buf, ClU1Buf1x
  port :tcu_aclk => [:aclk_buf, :_in]
  port [:aclk_buf, :out] => :aclk

  instance :bclk_buf, ClU1Buf1x
  port :tcu_bclk => [:bclk_buf, :_in]
  port [:bclk_buf, :out] => :bclk

  instance :pce_ov_buf, ClU1Buf1x
  port :tcu_pce_ov => [:pce_ov_buf, :_in]
  port [:pce_ov_buf, :out] => :pce_ov

  instance :wmr_protect_buf, ClU1Buf1x
  port :rst_wmr_protect => [:wmr_protect_buf, :_in]
  port [:wmr_protect_buf, :out] => :wmr_protect

  instance :aclk_gated_nand, ClU1Nand21x
  port :aclk => [:aclk_gated_nand, :in0]
  port :tcu_atpg_mode => [:aclk_gated_nand, :in1]
  port [:aclk_gated_nand, :out] => :aclk_gated_n

  instance :bclk_gated_nand, ClU1Nand21x
  port :bclk => [:bclk_gated_nand, :in0]
  port :tcu_atpg_mode => [:bclk_gated_nand, :in1]
  port [:bclk_gated_nand, :out] => :bclk_gated_n

  instance :scan_en_gated_nand, ClU1Nand21x
  port :scan_en => [:scan_en_gated_nand, :in0]
  port :tcu_atpg_mode => [:scan_en_gated_nand, :in1]
  port [:scan_en_gated_nand, :out] => :scan_en_gated_n

  instance :aclk_gated_inv, ClU1Inv1x
  port :aclk_gated_n => [:aclk_gated_inv, :_in]
  port [:aclk_gated_inv, :out] => :aclk_gated

  instance :bclk_gated_inv, ClU1Inv1x
  port :bclk_gated_n => [:bclk_gated_inv, :_in]
  port [:bclk_gated_inv, :out] => :bclk_gated

  instance :scan_en_gated_inv, ClU1Inv1x
  port :scan_en_gated_n => [:scan_en_gated_inv, :_in]
  port [:scan_en_gated_inv, :out] => :scan_en_gated

  instance :tcu_atpg_mode_inv, ClU1Inv1x
  port :tcu_atpg_mode => [:tcu_atpg_mode_inv, :_in]
  port [:tcu_atpg_mode_inv, :out] => :tcu_atpg_mode_n

  instance :wmr_protect_inv, ClU1Inv1x
  port :rst_wmr_protect => [:wmr_protect_inv, :_in]
  port [:wmr_protect_inv, :out] => :rst_wmr_protect_n

  instance :aclk_wmr_gate, ClU1Nand21x
  port :aclk => [:aclk_wmr_gate, :in0]
  port :rst_wmr_protect_n => [:aclk_wmr_gate, :in1]
  port [:aclk_wmr_gate, :out] => :aclk_wmr_n

  instance :aclk_wmr_inv, ClU1Inv1x
  port :aclk_wmr_n => [:aclk_wmr_inv, :_in]
  port [:aclk_wmr_inv, :out] => :aclk_wmr

  instance :gclk_header, N2ClkClstrHdrL1hdr
  port :gclk => [:gclk_header, :l2clk]
  port :scan_en_gated => [:gclk_header, :se]
  port :gclk_header_pce => [:gclk_header, :pce]
  port :gclk_header_pce_ov => [:gclk_header, :pce_ov]
  port :gclk_header_stop => [:gclk_header, :stop]
  port [:gclk_header, :l1clk] => :l1gclk

  instance :l1_header, N2ClkClstrHdrL1hdr
  port :l2clk => [:l1_header, :l2clk]
  port :scan_en_gated => [:l1_header, :se]
  port :l1_header_pce => [:l1_header, :pce]
  port :l1_header_pce_ov => [:l1_header, :pce_ov]
  port :l1_header_stop => [:l1_header, :stop]
  port [:l1_header, :l1clk] => :l1clk

  instance :observe_flops, N2ClkClstrHdrObsFlops
  port :tcu_clk_stop => [:observe_flops, :tcu_clk_stop]
  port :ccu_div_ph => [:observe_flops, :ccu_div_ph]
  port :array_wr_inhibit => [:observe_flops, :array_wr_inhibit]
  port :l1gclk => [:observe_flops, :l1clk]
  port :aclk_gated => [:observe_flops, :aclk]
  port :bclk_gated => [:observe_flops, :bclk]
  port :scan_in => [:observe_flops, :scan_in]
  port [:observe_flops, :scan_out] => :scan_ch

  instance :scan_chain_mux, ClSc1Aomux21x
  port :scan_out_pre_mux => [:scan_chain_mux, :in0]
  port :scan_in => [:scan_chain_mux, :in1]
  port :tcu_atpg_mode => [:scan_chain_mux, :sel0]
  port :tcu_atpg_mode_n => [:scan_chain_mux, :sel1]
  port [:scan_chain_mux, :out] => :scan_out

  instance :control_sig_sync, N2ClkClstrHdrSync
  port :div_r_sync => [:control_sig_sync, :div_r]
  port :l1gclk => [:control_sig_sync, :gclk]
  port :l1clk => [:control_sig_sync, :l1clk]
  port :ccu_slow_cmp_sync_en => [:control_sig_sync, :ccu_slow_cmp_sync_en]
  port :ccu_cmp_slow_sync_en => [:control_sig_sync, :ccu_cmp_slow_sync_en]
  port :rst_por_ => [:control_sig_sync, :rst_por_]
  port :rst_wmr_ => [:control_sig_sync, :rst_wmr_]
  port :scan_ch => [:control_sig_sync, :scan_in]
  port :aclk_gated => [:control_sig_sync, :aclk]
  port :bclk_gated => [:control_sig_sync, :bclk]
  port [:control_sig_sync, :slow_cmp_sync_en] => :slow_cmp_sync_en
  port [:control_sig_sync, :cmp_slow_sync_en] => :cmp_slow_sync_en
  port [:control_sig_sync, :por_] => :por_
  port [:control_sig_sync, :wmr_] => :wmr_
  port [:control_sig_sync, :scan_out] => :scan_out_pre_mux

  instance :ccu_div_ph_flop, ClSc1Msff1x
  port [:ccu_div_ph_flop, :q] => :ccu_div_ph_ff
  port [:ccu_div_ph_flop, :so] => :ccu_div_ph_flop_unused
  port :ccu_div_ph => [:ccu_div_ph_flop, :d]
  port :gclk => [:ccu_div_ph_flop, :l1clk]
  port :ccu_div_ph_flop_si => [:ccu_div_ph_flop, :si]
  port :ccu_div_ph_flop_siclk => [:ccu_div_ph_flop, :siclk]
  port :ccu_div_ph_flop_soclk => [:ccu_div_ph_flop, :soclk]

  instance :div_bypass_inv, ClU1Inv1x
  port :tcu_div_bypass => [:div_bypass_inv, :_in]
  port [:div_bypass_inv, :out] => :tcu_div_bypass_n

  instance :cluster_div_inv, ClU1Inv1x
  port :cluster_div_en => [:cluster_div_inv, :_in]
  port [:cluster_div_inv, :out] => :cluster_div_en_n

  instance :sel0_n_gen, ClU1Nand21x
  port :tcu_div_bypass_n => [:sel0_n_gen, :in0]
  port :cluster_div_en => [:sel0_n_gen, :in1]
  port [:sel0_n_gen, :out] => :sel0_n

  instance :sel0_gen, ClU1Inv1x
  port :sel0_n => [:sel0_gen, :_in]
  port [:sel0_gen, :out] => :sel0

  instance :sel2_n_gen, ClU1Nor21x
  port :cluster_div_en_n => [:sel2_n_gen, :in0]
  port :tcu_div_bypass => [:sel2_n_gen, :in1]
  port [:sel2_n_gen, :out] => :sel1_n

  instance :sel1_gen, ClU1Inv1x
  port :sel1_n => [:sel1_gen, :_in]
  port [:sel1_gen, :out] => :sel1

  instance :blatch_divr, ClSc1Blatch4x
  port [:blatch_divr, :latout] => :div_ph_blatch
  port [:blatch_divr, :so] => :blatch_divr_unused
  port :ccu_div_ph_ff => [:blatch_divr, :d]
  port :gclk => [:blatch_divr, :l1clk]
  port :blatch_divr_si => [:blatch_divr, :si]
  port :blatch_divr_siclk => [:blatch_divr, :siclk]
  port :blatch_divr_soclk => [:blatch_divr, :soclk]

  instance :div_r_buf, ClU1Buf1x
  port :div_ph_blatch => [:div_r_buf, :_in]
  port [:div_r_buf, :out] => :div_r

  instance :div_r_sync_gen_nor, ClU1Nor21x
  port :sel0_n => [:div_r_sync_gen_nor, :in0]
  port :ccu_div_ph_ff => [:div_r_sync_gen_nor, :in1]
  port [:div_r_sync_gen_nor, :out] => :div_r_sync_n

  instance :div_r_sync_gen_inv, ClU1Inv1x
  port :div_r_sync_n => [:div_r_sync_gen_inv, :_in]
  port [:div_r_sync_gen_inv, :out] => :div_r_sync

  instance :alatch_in, ClSc1Aomux21x
  port :div_r => [:alatch_in, :in0]
  port :gclk => [:alatch_in, :in1]
  port :alatch_in_sel0 => [:alatch_in, :sel0]
  port :sel1 => [:alatch_in, :sel1]
  port [:alatch_in, :out] => :div_mux

  instance :nor_gclk_reset, ClU1Nor21x
  port :sel1 => [:nor_gclk_reset, :in0]
  port :gclk => [:nor_gclk_reset, :in1]
  port [:nor_gclk_reset, :out] => :gclk_reset_n

  instance :inv_gclk_reset, ClU1Inv1x
  port :gclk_reset_n => [:inv_gclk_reset, :_in]
  port [:inv_gclk_reset, :out] => :gclk_reset

  instance :alatch, ClSc1Alatch4x
  port [:alatch, :q] => :div_out
  port [:alatch, :so] => :alatch_unused
  port :div_mux => [:alatch, :d]
  port :gclk_reset => [:alatch, :l1clk]
  port :alatch_si => [:alatch, :si]
  port :alatch_siclk => [:alatch, :siclk]
  port :alatch_soclk => [:alatch, :soclk]
  port :alatch_se => [:alatch, :se]

  instance :final_mux, ClSc1Aomux21x
  port :div_out => [:final_mux, :in0]
  port :gclk => [:final_mux, :in1]
  port :sel0 => [:final_mux, :sel0]
  port :sel1 => [:final_mux, :sel1]
  port [:final_mux, :out] => :div_clk

  instance :clk_stop_syncff, N2ClkClstrHdrClkStopSyncff
  port :tcu_clk_stop => [:clk_stop_syncff, :din]
  port [:clk_stop_syncff, :synced] => :clk_stop_synced
  port :gclk => [:clk_stop_syncff, :clkin]
  port :div_clk => [:clk_stop_syncff, :sync_clk]
  port :div_r_sync => [:clk_stop_syncff, :sel]

  instance :clk_stop_del_stg1, ClSc1Msff1x
  port [:clk_stop_del_stg1, :q] => :clk_stop_synced_stg1
  port [:clk_stop_del_stg1, :so] => :clk_stop_del_stg1_unused
  port :clk_stop_synced => [:clk_stop_del_stg1, :d]
  port :div_clk => [:clk_stop_del_stg1, :l1clk]
  port :clk_stop_del_stg1_si => [:clk_stop_del_stg1, :si]
  port :clk_stop_del_stg1_siclk => [:clk_stop_del_stg1, :siclk]
  port :clk_stop_del_stg1_soclk => [:clk_stop_del_stg1, :soclk]

  instance :clk_stop_del_stg2, ClSc1Msff1x
  port [:clk_stop_del_stg2, :q] => :clk_stop_synced_stg2
  port [:clk_stop_del_stg2, :so] => :clk_stop_del_stg2_unused
  port :clk_stop_synced_stg1 => [:clk_stop_del_stg2, :d]
  port :div_clk => [:clk_stop_del_stg2, :l1clk]
  port :clk_stop_del_stg2_si => [:clk_stop_del_stg2, :si]
  port :clk_stop_del_stg2_siclk => [:clk_stop_del_stg2, :siclk]
  port :clk_stop_del_stg2_soclk => [:clk_stop_del_stg2, :soclk]

  instance :clk_stop_stg2_inv, ClU1Inv1x
  port :clk_stop_synced_stg2 => [:clk_stop_stg2_inv, :_in]
  port [:clk_stop_stg2_inv, :out] => :clk_stop_synced_stg2_n

  instance :clk_stopper, N2ClkClstrHdrClkgate
  port :tcu_atpg_mode => [:clk_stopper, :atpg_mode]
  port :clk_stop_synced_stg2_n => [:clk_stopper, :clken]
  port :div_clk => [:clk_stopper, :l2clk]
  port [:clk_stopper, :l1clk] => :pre_cclk

  instance :cclk_nand, ClU1Nand21x
  port :pre_cclk => [:cclk_nand, :in0]
  port :cluster_arst_l => [:cclk_nand, :in1]
  port [:cclk_nand, :out] => :cclk_n

  instance :cclk_inv, ClU1Inv1x
  port :cclk_n => [:cclk_inv, :_in]
  port [:cclk_inv, :out] => :cclk

  instance :clk_stop_del_stg3, ClSc1Msff1x
  port [:clk_stop_del_stg3, :q] => :clk_stop_synced_stg3
  port [:clk_stop_del_stg3, :so] => :clk_stop_del_stg3_unused
  port :clk_stop_synced_stg2 => [:clk_stop_del_stg3, :d]
  port :div_clk => [:clk_stop_del_stg3, :l1clk]
  port :clk_stop_del_stg3_si => [:clk_stop_del_stg3, :si]
  port :clk_stop_del_stg3_siclk => [:clk_stop_del_stg3, :siclk]
  port :clk_stop_del_stg3_soclk => [:clk_stop_del_stg3, :soclk]

  instance :clk_stop_del_stg4, ClSc1Msff1x
  port [:clk_stop_del_stg4, :q] => :clk_stop_synced_stg4
  port [:clk_stop_del_stg4, :so] => :clk_stop_del_stg4_unused
  port :clk_stop_synced_stg3 => [:clk_stop_del_stg4, :d]
  port :div_clk => [:clk_stop_del_stg4, :l1clk]
  port :clk_stop_del_stg4_si => [:clk_stop_del_stg4, :si]
  port :clk_stop_del_stg4_siclk => [:clk_stop_del_stg4, :siclk]
  port :clk_stop_del_stg4_soclk => [:clk_stop_del_stg4, :soclk]

  instance :clk_stop_del_stg5, ClSc1Msff1x
  port [:clk_stop_del_stg5, :q] => :clk_stop_synced_stg5
  port [:clk_stop_del_stg5, :so] => :clk_stop_del_stg5_unused
  port :clk_stop_synced_stg4 => [:clk_stop_del_stg5, :d]
  port :div_clk => [:clk_stop_del_stg5, :l1clk]
  port :clk_stop_del_stg5_si => [:clk_stop_del_stg5, :si]
  port :clk_stop_del_stg5_siclk => [:clk_stop_del_stg5, :siclk]
  port :clk_stop_del_stg5_soclk => [:clk_stop_del_stg5, :soclk]

  instance :clk_stop_and_delayed, ClU1Nand31x
  port :clk_stop_synced => [:clk_stop_and_delayed, :in0]
  port :clk_stop_synced_stg5 => [:clk_stop_and_delayed, :in1]
  port :tcu_atpg_mode_n => [:clk_stop_and_delayed, :in2]
  port [:clk_stop_and_delayed, :out] => :array_wr_inhibit1_n

  instance :array_wr_inhibit1_inv, ClU1Inv1x
  port :array_wr_inhibit1_n => [:array_wr_inhibit1_inv, :_in]
  port [:array_wr_inhibit1_inv, :out] => :array_wr_inhibit1

  instance :clk_stop_synced_inv, ClU1Inv1x
  port :clk_stop_synced => [:clk_stop_synced_inv, :_in]
  port [:clk_stop_synced_inv, :out] => :clk_stop_synced_n

  instance :array_wr_inhibit2_buf, ClU1Buf1x
  port :tcu_wr_inhibit => [:array_wr_inhibit2_buf, :_in]
  port [:array_wr_inhibit2_buf, :out] => :array_wr_inhibit2

  instance :cluster_arst_inv, ClU1Inv1x
  port :cluster_arst_l => [:cluster_arst_inv, :_in]
  port [:cluster_arst_inv, :out] => :cluster_arst

  instance :array_wr_inhibit_nor, ClU1Nor31x
  port :array_wr_inhibit1 => [:array_wr_inhibit_nor, :in0]
  port :array_wr_inhibit2 => [:array_wr_inhibit_nor, :in1]
  port :cluster_arst => [:array_wr_inhibit_nor, :in2]
  port [:array_wr_inhibit_nor, :out] => :array_wr_inhibit_n

  instance :array_wr_inhibit_inv, ClU1Inv1x
  port :array_wr_inhibit_n => [:array_wr_inhibit_inv, :_in]
  port [:array_wr_inhibit_inv, :out] => :array_wr_inhibit

  behavior do
    gclk_header_pce <= lit(1, width: 1)
    gclk_header_pce_ov <= lit(1, width: 1)
    gclk_header_stop <= lit(0, width: 1)
    l1_header_pce <= lit(1, width: 1)
    l1_header_pce_ov <= lit(1, width: 1)
    l1_header_stop <= lit(0, width: 1)
    ccu_div_ph_flop_si <= lit(0, width: 1)
    ccu_div_ph_flop_siclk <= lit(0, width: 1)
    ccu_div_ph_flop_soclk <= lit(0, width: 1)
    blatch_divr_si <= lit(0, width: 1)
    blatch_divr_siclk <= lit(0, width: 1)
    blatch_divr_soclk <= lit(0, width: 1)
    alatch_in_sel0 <= (~sel1)
    alatch_si <= lit(0, width: 1)
    alatch_siclk <= lit(0, width: 1)
    alatch_soclk <= lit(0, width: 1)
    alatch_se <= lit(0, width: 1)
    clk_stop_del_stg1_si <= lit(0, width: 1)
    clk_stop_del_stg1_siclk <= lit(0, width: 1)
    clk_stop_del_stg1_soclk <= lit(0, width: 1)
    clk_stop_del_stg2_si <= lit(0, width: 1)
    clk_stop_del_stg2_siclk <= lit(0, width: 1)
    clk_stop_del_stg2_soclk <= lit(0, width: 1)
    clk_stop_del_stg3_si <= lit(0, width: 1)
    clk_stop_del_stg3_siclk <= lit(0, width: 1)
    clk_stop_del_stg3_soclk <= lit(0, width: 1)
    clk_stop_del_stg4_si <= lit(0, width: 1)
    clk_stop_del_stg4_siclk <= lit(0, width: 1)
    clk_stop_del_stg4_soclk <= lit(0, width: 1)
    clk_stop_del_stg5_si <= lit(0, width: 1)
    clk_stop_del_stg5_siclk <= lit(0, width: 1)
    clk_stop_del_stg5_soclk <= lit(0, width: 1)
  end
end
