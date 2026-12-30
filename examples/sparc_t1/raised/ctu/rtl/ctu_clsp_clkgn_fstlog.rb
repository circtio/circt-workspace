# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn_fstlog.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn_fstlog.v:30 (fixed configuration)
class CtuClspClkgnFstlog < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn_fstlog"
  end

  output :cmp_div0
  output :cmp_div1
  output :dram_div0
  output :dram_div1
  output :jbus_div0
  output :jbus_div1
  output :jbus_dup_div0
  output :cmp_div_bypass
  output :jbus_div_bypass
  output :so
  output :jbus_mult_rst_l
  output :jbus_alt_bypsel_l
  input :clsp_fstlog_corepll_j_0
  input :clsp_fstlog_corepll_d_0
  input :clsp_fstlog_corepll_c_0
  input :cdiv_vec, width: 15
  input :ddiv_vec, width: 15
  input :jdiv_vec, width: 15
  input :stretch_cnt_vec, width: 15
  input :bypclksel
  input :se
  input :si
  input :pll_reset_ref_l
  input :start_clk_jl
  input :clk_stretch_cnt_val_6
  input :clk_stretch_cnt_val_odd
  input :clk_stretch_trig
  input :pll_clk_out
  input :pll_clk_out_l

  wire :clk_str_en_buf, width: 3
  wire :clk_str_en_buf_b, width: 3
  wire :clk_str_en_ff, width: 3
  wire :clk_str_en_ffb, width: 3
  wire :clk_str_en_nxt
  wire :clk_str_pre_en_ff
  wire :clk_str_pre_en_ffb
  wire :init_div_b_l
  wire :init_div_l
  wire :init_div_ff_b_l
  wire :init_div_ff_l
  wire :jdup_init_div_l
  wire :jdup_align_edge
  wire :jdup_align_edge_b
  wire :pll_reset_ff_dly1_l
  wire :pll_rst_ff
  wire :pll_rst_pre_ff
  wire :pll_rst_ffb
  wire :start_clk_dly_ff, width: 2
  wire :start_clk_ff
  wire :start_clk_pre_nxt
  wire :start_clk_pre_ff
  wire :pstretch
  wire :cmp_div0_pre
  wire :cmp_div1_pre
  wire :dram_div0_pre
  wire :dram_div1_pre
  wire :jbus_div0_pre
  wire :jbus_div1_pre
  wire :jbus_div0_muxed
  wire :jbus_div1_muxed
  wire :jbus_dup_div0_pre
  wire :jbus_dup_out
  wire :jbus_out
  wire :jbus_dup_1sht
  wire :jbus_1sht
  wire :clk_stretch_trig_ff
  wire :clk_stretch_trig_dly_l
  wire :clk_stretch_trig_1sht
  wire :pstretch_dly_nxt
  wire :pstretch_mode_nxt
  wire :pstretch_mode
  wire :pstretch_dly
  wire :pstretch_dly2
  wire :pstretch_dly3
  wire :pstretch_dly4
  wire :pstretch_ff_nxt
  wire :pstretch_ff
  wire :init_div_ff_dly
  wire :init_div_ff_dly2
  wire :init_div_ff_dly2_neg
  wire :init_div_ff_dly3
  wire :init_div_ff_dly3_neg
  wire :jbus_mult_rst_l_nxt
  wire :mstretch_pipe_nxt, width: 3
  wire :mstretch_pipe, width: 3
  wire :mstretch_ff
  wire :mstretch_ff_nxt
  wire :jdup_align_edge_ff
  wire :init_div_ff_dly2_neg_bar
  wire :start_clk_ff_b
  wire :clk_str_pre_en_ff_dly
  wire :pll_rst_pipe_sync_si
  wire :pll_rst_pipe_sync_sib
  wire :stsync_si
  wire :stsync_sib
  wire :strtclk_reg_din, width: 2
  wire :strtclk_reg_q, width: 2
  wire :u_clk_stretch_trig_dly_l_din
  wire :u_pstretch_mode_din
  wire :u_mstretch_pipe_1_0_din, width: 2
  wire :u_mstretch_pipe_1_0_q, width: 2
  wire :u_mstretch_pipe_2_din
  wire :u_mstretch_pipe_2_q
  wire :stretch_sync_si
  wire :stretch_sync_sib
  wire :clk_str_en_din, width: 3
  wire :clk_str_en_q, width: 3
  wire :clk_str_enb_din, width: 3
  wire :clk_str_enb_q, width: 3
  wire :u_cmp_clk_ddiv_rst_b_l
  wire :u_cmp_clk_ddiv_stretch_l
  wire :u_cmp_clk_ddiv_stretch_b_l
  wire :u_cmp_clk_ddiv_si
  wire :u_jbc_clk_ddiv_rst_b_l
  wire :u_jbc_clk_ddiv_stretch_l
  wire :u_jbc_clk_ddiv_stretch_b_l
  wire :u_jbc_clk_ddiv_si
  wire :u_jbc_clk_dup_ddiv_init_l
  wire :u_jbc_clk_dup_ddiv_stretch_l
  wire :u_jbc_clk_dup_ddiv_si
  wire :u_dram_clk_ddiv_rst_b_l
  wire :u_dram_clk_ddiv_stretch_l
  wire :u_dram_clk_ddiv_stretch_b_l
  wire :u_dram_clk_ddiv_si
  wire :u_stretch_counter_stretch_l
  wire :u_stretch_counter_si

  instance :u_pll_clk_detect, CtuSynchronizer177
  port [:u_pll_clk_detect, :syncdata] => :pll_reset_ff_dly1_l
  port :pll_clk_out => [:u_pll_clk_detect, :clk]
  port :pll_reset_ref_l => [:u_pll_clk_detect, :presyncdata]

  instance :pll_rst_pipe_sync, BwZzctuSync
  port [:pll_rst_pipe_sync, :out] => :pll_rst_ffb
  port :pll_reset_ff_dly1_l => [:pll_rst_pipe_sync, :d]
  port :pll_rst_pipe_sync_si => [:pll_rst_pipe_sync, :si]
  port :pll_rst_pipe_sync_sib => [:pll_rst_pipe_sync, :sib]
  port :pll_clk_out => [:pll_rst_pipe_sync, :pll_out]
  port :pll_clk_out_l => [:pll_rst_pipe_sync, :pll_out_l]
  port :se => [:pll_rst_pipe_sync, :se]

  instance :pll_rst_pipe0, DffNs, SIZE: 1
  port :pll_reset_ff_dly1_l => [:pll_rst_pipe0, :din]
  port :pll_clk_out => [:pll_rst_pipe0, :clk]
  port [:pll_rst_pipe0, :q] => :pll_rst_pre_ff

  instance :pll_rst_pipe1, DffNs, SIZE: 1
  port :pll_rst_pre_ff => [:pll_rst_pipe1, :din]
  port :pll_clk_out => [:pll_rst_pipe1, :clk]
  port [:pll_rst_pipe1, :q] => :pll_rst_ff

  instance :start_clk_pre_reg, DffNs, SIZE: 1
  port :start_clk_pre_nxt => [:start_clk_pre_reg, :din]
  port :pll_clk_out => [:start_clk_pre_reg, :clk]
  port [:start_clk_pre_reg, :q] => :start_clk_pre_ff

  instance :stsync, BwZzctuSync
  port [:stsync, :out] => :start_clk_ff_b
  port :start_clk_pre_ff => [:stsync, :d]
  port :stsync_si => [:stsync, :si]
  port :stsync_sib => [:stsync, :sib]
  port :pll_clk_out => [:stsync, :pll_out]
  port :pll_clk_out_l => [:stsync, :pll_out_l]
  port :se => [:stsync, :se]

  instance :strtclk_reg, DffNs24, SIZE: 2
  port :strtclk_reg_din => [:strtclk_reg, :din]
  port :pll_clk_out => [:strtclk_reg, :clk]
  port [:strtclk_reg, :q] => :strtclk_reg_q

  instance :jdup_align_dly1, DffNs, SIZE: 1
  port :jdup_align_edge => [:jdup_align_dly1, :din]
  port :pll_clk_out => [:jdup_align_dly1, :clk]
  port [:jdup_align_dly1, :q] => :jdup_align_edge_ff

  instance :init_div_reg, DffrlNs20, SIZE: 1
  port :init_div_l => [:init_div_reg, :din]
  port :pll_clk_out => [:init_div_reg, :clk]
  port :pll_rst_ff => [:init_div_reg, :rst_l]
  port [:init_div_reg, :q] => :init_div_ff_l

  instance :init_divb_reg, DffrlNs20, SIZE: 1
  port :init_div_b_l => [:init_divb_reg, :din]
  port :pll_clk_out_l => [:init_divb_reg, :clk]
  port :pll_rst_ffb => [:init_divb_reg, :rst_l]
  port [:init_divb_reg, :q] => :init_div_ff_b_l

  instance :u_init_div_ff_dly, DffrlNs20, SIZE: 1
  port :init_div_ff_l => [:u_init_div_ff_dly, :din]
  port :pll_clk_out => [:u_init_div_ff_dly, :clk]
  port :pll_rst_ff => [:u_init_div_ff_dly, :rst_l]
  port [:u_init_div_ff_dly, :q] => :init_div_ff_dly

  instance :u_init_div_ff_dly2, DffrlNs20, SIZE: 1
  port :init_div_ff_dly => [:u_init_div_ff_dly2, :din]
  port :pll_clk_out => [:u_init_div_ff_dly2, :clk]
  port :pll_rst_ff => [:u_init_div_ff_dly2, :rst_l]
  port [:u_init_div_ff_dly2, :q] => :init_div_ff_dly2

  instance :u_init_div_ff_dly2_neg, BwU1Scanl2x
  port [:u_init_div_ff_dly2_neg, :so] => :init_div_ff_dly2_neg
  port :init_div_ff_dly2 => [:u_init_div_ff_dly2_neg, :sd]
  port :pll_clk_out => [:u_init_div_ff_dly2_neg, :ck]

  instance :u_init_div_ff_dly3, DffrlNs20, SIZE: 1
  port :init_div_ff_dly2 => [:u_init_div_ff_dly3, :din]
  port :pll_clk_out => [:u_init_div_ff_dly3, :clk]
  port :pll_rst_ff => [:u_init_div_ff_dly3, :rst_l]
  port [:u_init_div_ff_dly3, :q] => :init_div_ff_dly3

  instance :u_init_div_ff_dly3_neg, BwU1Scanl2x
  port [:u_init_div_ff_dly3_neg, :so] => :init_div_ff_dly3_neg
  port :init_div_ff_dly3 => [:u_init_div_ff_dly3_neg, :sd]
  port :pll_clk_out => [:u_init_div_ff_dly3_neg, :ck]

  instance :u_jbus_mult_rst_l, DffrlNs20, SIZE: 1
  port :jbus_mult_rst_l_nxt => [:u_jbus_mult_rst_l, :din]
  port :pll_clk_out => [:u_jbus_mult_rst_l, :clk]
  port :init_div_ff_l => [:u_jbus_mult_rst_l, :rst_l]
  port [:u_jbus_mult_rst_l, :q] => :jbus_mult_rst_l

  instance :u_clk_stretch_trig, DffeNs22, SIZE: 1
  port :clk_stretch_trig => [:u_clk_stretch_trig, :din]
  port :jbus_1sht => [:u_clk_stretch_trig, :en]
  port :pll_clk_out => [:u_clk_stretch_trig, :clk]
  port [:u_clk_stretch_trig, :q] => :clk_stretch_trig_ff

  instance :u_clk_stretch_trig_dly_l, DffNs, SIZE: 1
  port :u_clk_stretch_trig_dly_l_din => [:u_clk_stretch_trig_dly_l, :din]
  port :pll_clk_out => [:u_clk_stretch_trig_dly_l, :clk]
  port [:u_clk_stretch_trig_dly_l, :q] => :clk_stretch_trig_dly_l

  instance :u_pstretch_mode, DffNs, SIZE: 1
  port :u_pstretch_mode_din => [:u_pstretch_mode, :din]
  port :pll_clk_out => [:u_pstretch_mode, :clk]
  port [:u_pstretch_mode, :q] => :pstretch_mode

  instance :u_pstretch_dly, DffNs, SIZE: 1
  port :pstretch_dly_nxt => [:u_pstretch_dly, :din]
  port :pll_clk_out => [:u_pstretch_dly, :clk]
  port [:u_pstretch_dly, :q] => :pstretch_dly

  instance :u_pstretch_dly2, DffNs, SIZE: 1
  port :pstretch_dly => [:u_pstretch_dly2, :din]
  port :pll_clk_out => [:u_pstretch_dly2, :clk]
  port [:u_pstretch_dly2, :q] => :pstretch_dly2

  instance :u_pstretch_dly3, DffNs, SIZE: 1
  port :pstretch_dly2 => [:u_pstretch_dly3, :din]
  port :pll_clk_out => [:u_pstretch_dly3, :clk]
  port [:u_pstretch_dly3, :q] => :pstretch_dly3

  instance :u_pstretch_dly4, DffNs, SIZE: 1
  port :pstretch_dly3 => [:u_pstretch_dly4, :din]
  port :pll_clk_out => [:u_pstretch_dly4, :clk]
  port [:u_pstretch_dly4, :q] => :pstretch_dly4

  instance :u_mstretch_pipe_1_0, DffNs24, SIZE: 2
  port :u_mstretch_pipe_1_0_din => [:u_mstretch_pipe_1_0, :din]
  port :pll_clk_out => [:u_mstretch_pipe_1_0, :clk]
  port [:u_mstretch_pipe_1_0, :q] => :u_mstretch_pipe_1_0_q

  instance :u_mstretch_pipe_2, DffNs, SIZE: 1
  port :u_mstretch_pipe_2_din => [:u_mstretch_pipe_2, :din]
  port :pll_clk_out => [:u_mstretch_pipe_2, :clk]
  port [:u_mstretch_pipe_2, :q] => :u_mstretch_pipe_2_q

  instance :u_mstretch_ff, DffNs, SIZE: 1
  port :mstretch_ff_nxt => [:u_mstretch_ff, :din]
  port :pll_clk_out => [:u_mstretch_ff, :clk]
  port [:u_mstretch_ff, :q] => :mstretch_ff

  instance :u_pstretch_ff, DffNs, SIZE: 1
  port :pstretch_ff_nxt => [:u_pstretch_ff, :din]
  port :pll_clk_out => [:u_pstretch_ff, :clk]
  port [:u_pstretch_ff, :q] => :pstretch_ff

  instance :stretch_sync, BwZzctuSync
  port [:stretch_sync, :out] => :clk_str_pre_en_ffb
  port :clk_str_en_nxt => [:stretch_sync, :d]
  port :stretch_sync_si => [:stretch_sync, :si]
  port :stretch_sync_sib => [:stretch_sync, :sib]
  port :pll_clk_out => [:stretch_sync, :pll_out]
  port :pll_clk_out_l => [:stretch_sync, :pll_out_l]
  port :se => [:stretch_sync, :se]

  instance :clk_str_pre_en_pipe0, DffNs, SIZE: 1
  port :clk_str_en_nxt => [:clk_str_pre_en_pipe0, :din]
  port :pll_clk_out => [:clk_str_pre_en_pipe0, :clk]
  port [:clk_str_pre_en_pipe0, :q] => :clk_str_pre_en_ff

  instance :clk_str_pre_en_pipe1, DffNs, SIZE: 1
  port :clk_str_pre_en_ff => [:clk_str_pre_en_pipe1, :din]
  port :pll_clk_out => [:clk_str_pre_en_pipe1, :clk]
  port [:clk_str_pre_en_pipe1, :q] => :clk_str_pre_en_ff_dly

  instance :clk_str_en, DffNs200, SIZE: 3
  port :clk_str_en_din => [:clk_str_en, :din]
  port :pll_clk_out => [:clk_str_en, :clk]
  port [:clk_str_en, :q] => :clk_str_en_q

  instance :clk_str_enb, DffNs200, SIZE: 3
  port :clk_str_enb_din => [:clk_str_enb, :din]
  port :pll_clk_out_l => [:clk_str_enb, :clk]
  port [:clk_str_enb, :q] => :clk_str_enb_q

  instance :u_cmp_div_bypass_gated_bar_gated, CtuAnd2
  port [:u_cmp_div_bypass_gated_bar_gated, :z] => :cmp_div_bypass
  port :pll_clk_out => [:u_cmp_div_bypass_gated_bar_gated, :a]
  port :init_div_ff_dly3_neg => [:u_cmp_div_bypass_gated_bar_gated, :b]

  instance :u_cmp_clk_ddiv, CtuClspClkgnDdiv
  port [:u_cmp_clk_ddiv, :dom_div0] => :cmp_div0_pre
  port [:u_cmp_clk_ddiv, :dom_div1] => :cmp_div1_pre
  port :pll_clk_out => [:u_cmp_clk_ddiv, :pll_clk_out]
  port :pll_clk_out_l => [:u_cmp_clk_ddiv, :pll_clk_out_l]
  port :init_div_l => [:u_cmp_clk_ddiv, :rst_l]
  port :u_cmp_clk_ddiv_rst_b_l => [:u_cmp_clk_ddiv, :rst_b_l]
  port :cdiv_vec => [:u_cmp_clk_ddiv, :div_dec]
  port :u_cmp_clk_ddiv_stretch_l => [:u_cmp_clk_ddiv, :stretch_l]
  port :u_cmp_clk_ddiv_stretch_b_l => [:u_cmp_clk_ddiv, :stretch_b_l]
  port :se => [:u_cmp_clk_ddiv, :se]
  port :u_cmp_clk_ddiv_si => [:u_cmp_clk_ddiv, :si]

  instance :u_cmp_div0_pre, DffNs, SIZE: 1
  port :cmp_div0_pre => [:u_cmp_div0_pre, :din]
  port :pll_clk_out => [:u_cmp_div0_pre, :clk]
  port [:u_cmp_div0_pre, :q] => :cmp_div0

  instance :u_cmp_div1_pre, DffNs, SIZE: 1
  port :cmp_div1_pre => [:u_cmp_div1_pre, :din]
  port :pll_clk_out_l => [:u_cmp_div1_pre, :clk]
  port [:u_cmp_div1_pre, :q] => :cmp_div1

  instance :u_jbc_clk_ddiv, CtuClspClkgnDdiv
  port [:u_jbc_clk_ddiv, :dom_div0] => :jbus_div0_pre
  port [:u_jbc_clk_ddiv, :dom_div1] => :jbus_div1_pre
  port :pll_clk_out => [:u_jbc_clk_ddiv, :pll_clk_out]
  port :pll_clk_out_l => [:u_jbc_clk_ddiv, :pll_clk_out_l]
  port :init_div_l => [:u_jbc_clk_ddiv, :rst_l]
  port :u_jbc_clk_ddiv_rst_b_l => [:u_jbc_clk_ddiv, :rst_b_l]
  port :jdiv_vec => [:u_jbc_clk_ddiv, :div_dec]
  port :u_jbc_clk_ddiv_stretch_l => [:u_jbc_clk_ddiv, :stretch_l]
  port :u_jbc_clk_ddiv_stretch_b_l => [:u_jbc_clk_ddiv, :stretch_b_l]
  port :se => [:u_jbc_clk_ddiv, :se]
  port :u_jbc_clk_ddiv_si => [:u_jbc_clk_ddiv, :si]

  instance :u_jbus_div0_pre, DffNs, SIZE: 1
  port :jbus_div0_muxed => [:u_jbus_div0_pre, :din]
  port :pll_clk_out => [:u_jbus_div0_pre, :clk]
  port [:u_jbus_div0_pre, :q] => :jbus_div0

  instance :u_jbus_out, DffNs, SIZE: 1
  port :jbus_div0 => [:u_jbus_out, :din]
  port :pll_clk_out => [:u_jbus_out, :clk]
  port [:u_jbus_out, :q] => :jbus_out

  instance :u_init_div_ff_dly2_neg_gated, CtuInv
  port [:u_init_div_ff_dly2_neg_gated, :z] => :init_div_ff_dly2_neg_bar
  port :init_div_ff_dly2_neg => [:u_init_div_ff_dly2_neg_gated, :a]

  instance :u_jbus_div_bypass_gated, CtuAnd2
  port [:u_jbus_div_bypass_gated, :z] => :jbus_div_bypass
  port :pll_clk_out => [:u_jbus_div_bypass_gated, :a]
  port :init_div_ff_dly2_neg_bar => [:u_jbus_div_bypass_gated, :b]

  instance :u_jbus_div1_pre, DffNs, SIZE: 1
  port :jbus_div1_muxed => [:u_jbus_div1_pre, :din]
  port :pll_clk_out_l => [:u_jbus_div1_pre, :clk]
  port [:u_jbus_div1_pre, :q] => :jbus_div1

  instance :u_jbc_clk_dup_ddiv, CtuClspClkgn1div
  port [:u_jbc_clk_dup_ddiv, :dom_div] => :jbus_dup_div0_pre
  port [:u_jbc_clk_dup_ddiv, :align_edge] => :jdup_align_edge
  port [:u_jbc_clk_dup_ddiv, :align_edge_b] => :jdup_align_edge_b
  port :pll_clk_out => [:u_jbc_clk_dup_ddiv, :pll_clk]
  port :pll_clk_out_l => [:u_jbc_clk_dup_ddiv, :pll_clk_l]
  port :u_jbc_clk_dup_ddiv_init_l => [:u_jbc_clk_dup_ddiv, :init_l]
  port :jdiv_vec => [:u_jbc_clk_dup_ddiv, :div_dec]
  port :u_jbc_clk_dup_ddiv_stretch_l => [:u_jbc_clk_dup_ddiv, :stretch_l]
  port :se => [:u_jbc_clk_dup_ddiv, :se]
  port :u_jbc_clk_dup_ddiv_si => [:u_jbc_clk_dup_ddiv, :si]

  instance :u_jbus_dup_div0_pre, DffNs, SIZE: 1
  port :jbus_dup_div0_pre => [:u_jbus_dup_div0_pre, :din]
  port :pll_clk_out => [:u_jbus_dup_div0_pre, :clk]
  port [:u_jbus_dup_div0_pre, :q] => :jbus_dup_div0

  instance :u_jbus_dup_out, DffNs, SIZE: 1
  port :jbus_dup_div0 => [:u_jbus_dup_out, :din]
  port :pll_clk_out => [:u_jbus_dup_out, :clk]
  port [:u_jbus_dup_out, :q] => :jbus_dup_out

  instance :u_dram_clk_ddiv, CtuClspClkgnDdiv
  port [:u_dram_clk_ddiv, :dom_div0] => :dram_div0_pre
  port [:u_dram_clk_ddiv, :dom_div1] => :dram_div1_pre
  port :pll_clk_out => [:u_dram_clk_ddiv, :pll_clk_out]
  port :pll_clk_out_l => [:u_dram_clk_ddiv, :pll_clk_out_l]
  port :init_div_l => [:u_dram_clk_ddiv, :rst_l]
  port :u_dram_clk_ddiv_rst_b_l => [:u_dram_clk_ddiv, :rst_b_l]
  port :ddiv_vec => [:u_dram_clk_ddiv, :div_dec]
  port :u_dram_clk_ddiv_stretch_l => [:u_dram_clk_ddiv, :stretch_l]
  port :u_dram_clk_ddiv_stretch_b_l => [:u_dram_clk_ddiv, :stretch_b_l]
  port :se => [:u_dram_clk_ddiv, :se]
  port :u_dram_clk_ddiv_si => [:u_dram_clk_ddiv, :si]

  instance :u_dram_div0_pre, DffNs, SIZE: 1
  port :dram_div0_pre => [:u_dram_div0_pre, :din]
  port :pll_clk_out => [:u_dram_div0_pre, :clk]
  port [:u_dram_div0_pre, :q] => :dram_div0

  instance :u_dram_div1_pre, DffNs, SIZE: 1
  port :dram_div1_pre => [:u_dram_div1_pre, :din]
  port :pll_clk_out_l => [:u_dram_div1_pre, :clk]
  port [:u_dram_div1_pre, :q] => :dram_div1

  instance :u_stretch_counter, CtuClspClkgn1div
  port [:u_stretch_counter, :align_edge] => :pstretch
  port :pll_clk_out => [:u_stretch_counter, :pll_clk]
  port :pll_clk_out_l => [:u_stretch_counter, :pll_clk_l]
  port :pstretch_mode => [:u_stretch_counter, :init_l]
  port :stretch_cnt_vec => [:u_stretch_counter, :div_dec]
  port :u_stretch_counter_stretch_l => [:u_stretch_counter, :stretch_l]
  port :se => [:u_stretch_counter, :se]
  port :u_stretch_counter_si => [:u_stretch_counter, :si]

  behavior do
    start_clk_pre_nxt <= mux(jbus_dup_1sht, start_clk_jl, start_clk_pre_ff)
    start_clk_ff <= start_clk_dly_ff[1]
    init_div_l <= mux(jdup_align_edge_ff, start_clk_ff, init_div_ff_l)
    init_div_b_l <= mux(jdup_align_edge_b, start_clk_ff_b, init_div_ff_b_l)
    jdup_init_div_l <= pll_rst_ff
    jbus_mult_rst_l_nxt <= mux(jbus_div0_pre, lit(1, width: 1), jbus_mult_rst_l)
    clk_stretch_trig_1sht <= (clk_stretch_trig_ff & clk_stretch_trig_dly_l)
    pstretch_mode_nxt <= mux(pstretch, lit(0, width: 1), mux(clk_stretch_trig_1sht, lit(1, width: 1), pstretch_mode))
    pstretch_dly_nxt <= mux((stretch_cnt_vec[3] & stretch_cnt_vec[7]), (pstretch & (~pstretch_mode)), (pstretch & pstretch_mode))
    mstretch_pipe_nxt <= mux(((clk_stretch_trig_ff & u_mstretch_pipe_2_q) | (~clk_stretch_trig_ff)), lit(1, width: 3), cat(u_mstretch_pipe_1_0_q, lit(0, width: 1)))
    mstretch_ff_nxt <= (clk_stretch_trig_ff & u_mstretch_pipe_2_q)
    pstretch_ff_nxt <= mux(clk_stretch_cnt_val_odd, ((pstretch_dly & stretch_cnt_vec[4]) | (pstretch_dly4 & (~stretch_cnt_vec[4]))), ((pstretch_dly & stretch_cnt_vec[0]) | (pstretch_dly4 & (~stretch_cnt_vec[0]))))
    clk_str_en_nxt <= (~mux(clk_stretch_cnt_val_6, mstretch_ff, pstretch_ff))
    clk_str_en_buf <= clk_str_en_ff
    clk_str_en_buf_b <= clk_str_en_ffb
    jbus_div0_muxed <= mux(init_div_ff_l, jbus_div0_pre, jbus_dup_div0_pre)
    jbus_1sht <= (jbus_div0 & (~jbus_out))
    jbus_alt_bypsel_l <= ((~init_div_ff_l) & bypclksel)
    jbus_div1_muxed <= mux(init_div_ff_b_l, jbus_div1_pre, lit(0, width: 1))
    jbus_dup_1sht <= (jbus_dup_div0 & (~jbus_dup_out))
    pll_rst_pipe_sync_si <= lit(0, width: 1)
    pll_rst_pipe_sync_sib <= lit(0, width: 1)
    stsync_si <= lit(0, width: 1)
    stsync_sib <= lit(0, width: 1)
    strtclk_reg_din <= cat(start_clk_dly_ff[0], start_clk_pre_ff)
    start_clk_dly_ff <= strtclk_reg_q
    u_clk_stretch_trig_dly_l_din <= (~clk_stretch_trig_ff)
    u_pstretch_mode_din <= (pstretch_mode_nxt & start_clk_ff)
    u_mstretch_pipe_1_0_din <= mstretch_pipe_nxt[1..0]
    u_mstretch_pipe_2_din <= mstretch_pipe_nxt[2]
    stretch_sync_si <= lit(0, width: 1)
    stretch_sync_sib <= lit(0, width: 1)
    clk_str_en_din <= clk_str_pre_en_ff_dly.replicate(3)
    clk_str_en_ff <= clk_str_en_q
    clk_str_enb_din <= clk_str_pre_en_ffb.replicate(3)
    clk_str_en_ffb <= clk_str_enb_q
    u_cmp_clk_ddiv_rst_b_l <= (init_div_b_l & clsp_fstlog_corepll_c_0)
    u_cmp_clk_ddiv_stretch_l <= clk_str_en_buf[2]
    u_cmp_clk_ddiv_stretch_b_l <= clk_str_en_buf_b[2]
    u_cmp_clk_ddiv_si <= lit(0, width: 1)
    u_jbc_clk_ddiv_rst_b_l <= (init_div_b_l & clsp_fstlog_corepll_j_0)
    u_jbc_clk_ddiv_stretch_l <= clk_str_en_buf[1]
    u_jbc_clk_ddiv_stretch_b_l <= clk_str_en_buf_b[1]
    u_jbc_clk_ddiv_si <= lit(0, width: 1)
    u_jbc_clk_dup_ddiv_init_l <= lit(1, width: 1)
    u_jbc_clk_dup_ddiv_stretch_l <= lit(1, width: 1)
    u_jbc_clk_dup_ddiv_si <= lit(0, width: 1)
    u_dram_clk_ddiv_rst_b_l <= (init_div_b_l & clsp_fstlog_corepll_d_0)
    u_dram_clk_ddiv_stretch_l <= clk_str_en_buf[0]
    u_dram_clk_ddiv_stretch_b_l <= clk_str_en_buf_b[0]
    u_dram_clk_ddiv_si <= lit(0, width: 1)
    u_stretch_counter_stretch_l <= lit(1, width: 1)
    u_stretch_counter_si <= lit(0, width: 1)
    mstretch_pipe <= cat(u_mstretch_pipe_2_q, u_mstretch_pipe_1_0_q)
    so <= lit(0, width: 1)
  end
end
