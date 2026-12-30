# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn_shadreg.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn_shadreg.v:30 (fixed configuration)
class CtuClspClkgnShadreg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn_shadreg"
  end

  input :physical_accelerate
  output :jsync_shadreg_rx2, width: 2
  output :jsync_shadreg_rx1, width: 2
  output :jsync_shadreg_rx0, width: 2
  output :jsync_shadreg_tx2, width: 5
  output :jsync_shadreg_tx1, width: 5
  output :jsync_shadreg_tx0, width: 5
  output :jsync_shadreg_period, width: 5
  output :jsync_shadreg_init, width: 5
  output :dsync_shadreg_rx2, width: 2
  output :dsync_shadreg_rx1, width: 2
  output :dsync_shadreg_rx0, width: 2
  output :dsync_shadreg_tx2, width: 5
  output :dsync_shadreg_tx1, width: 5
  output :dsync_shadreg_tx0, width: 5
  output :dsync_shadreg_period, width: 5
  output :dsync_shadreg_init, width: 5
  output :shadreg_cdiv_vec, width: 15
  output :shadreg_cdiv_0
  output :shadreg_ddiv_vec, width: 15
  output :shadreg_ddiv_0
  output :shadreg_jdiv_vec, width: 15
  output :shadreg_jdiv_0
  output :cmp_grst_cl_l
  output :cmp_dbginit_cl_l
  output :a_grst_dl
  output :a_dbginit_dl
  output :de_grst_dsync_edge_dl
  output :de_grst_jsync_edge
  output :de_dbginit_dsync_edge_dl
  output :de_dbginit_jsync_edge
  output :coin_cnt_en
  output :coin_cnt_ld
  output :coin_edge
  output :shadreg_div_jmult, width: 10
  output :shadreg_div_dmult, width: 10
  output :shadreg_div_cmult, width: 14
  input :io_pwron_rst_l
  input :se
  input :start_clk_early_jl
  input :start_clk_cl
  input :cmp_clk
  input :jbus_tx_sync
  input :ctu_dram_tx_sync_early
  input :a_dbginit_cl
  input :de_dbginit_cl
  input :de_grst_cl
  input :a_grst_cl
  input :dram_a_grst_cl
  input :update_shadow_cl
  input :jtag_ctu_bypass_mode
  input :jsync_reg_rx2, width: 2
  input :jsync_reg_rx1, width: 2
  input :jsync_reg_rx0, width: 2
  input :jsync_reg_tx2, width: 5
  input :jsync_reg_tx1, width: 5
  input :jsync_reg_tx0, width: 5
  input :jsync_reg_period, width: 5
  input :jsync_reg_init, width: 5
  input :dsync_reg_rx2, width: 2
  input :dsync_reg_rx1, width: 2
  input :dsync_reg_rx0, width: 2
  input :dsync_reg_tx2, width: 5
  input :dsync_reg_tx1, width: 5
  input :dsync_reg_tx0, width: 5
  input :dsync_reg_period, width: 5
  input :dsync_reg_init, width: 5
  input :reg_div_cmult, width: 14
  input :reg_div_jmult, width: 10
  input :reg_div_dmult, width: 10
  input :reg_cdiv_0
  input :reg_cdiv_vec, width: 15
  input :reg_ddiv_0
  input :reg_ddiv_vec, width: 15
  input :reg_jdiv_0
  input :reg_jdiv_vec, width: 15

  wire :normal_shadreg_div_cmult, width: 14
  wire :normal_shadreg_cdiv_vec, width: 15
  wire :normal_shadreg_div_dmult, width: 10
  wire :normal_shadreg_ddiv_vec, width: 15
  wire :normal_shadreg_div_jmult, width: 10
  wire :normal_shadreg_jdiv_vec, width: 15
  wire :normal_jsync_shadreg_init, width: 5
  wire :normal_jsync_shadreg_period, width: 5
  wire :normal_jsync_shadreg_tx0, width: 5
  wire :normal_jsync_shadreg_tx1, width: 5
  wire :normal_jsync_shadreg_tx2, width: 5
  wire :normal_dsync_shadreg_init, width: 5
  wire :normal_dsync_shadreg_period, width: 5
  wire :normal_dsync_shadreg_tx0, width: 5
  wire :normal_dsync_shadreg_tx1, width: 5
  wire :normal_dsync_shadreg_tx2, width: 5
  wire :se_bar
  wire :coin_cnt_1st_en
  wire :cnt_ld
  wire :lcm_cnt_minus_1, width: 14
  wire :lcm_cnt_nxt, width: 14
  wire :lcm_cnt, width: 14
  wire :lcm_cnt_zero
  wire :grst_en_window_nxt
  wire :grst_en_window
  wire :cmp_grst_cl_l_nxt
  wire :dbginit_en_window_nxt
  wire :dbginit_en_window
  wire :cmp_dbginit_cl_l_nxt
  wire :jsync_update_shadow_cl
  wire :dsync_update_shadow_cl
  wire :jsync_shadreg_rx2_nxt, width: 2
  wire :jsync_shadreg_rx1_nxt, width: 2
  wire :jsync_shadreg_rx0_nxt, width: 2
  wire :jsync_shadreg_tx2_nxt, width: 5
  wire :jsync_shadreg_tx1_nxt, width: 5
  wire :jsync_shadreg_tx0_nxt, width: 5
  wire :jsync_shadreg_period_nxt, width: 5
  wire :jsync_shadreg_init_nxt, width: 5
  wire :dsync_shadreg_rx2_nxt, width: 2
  wire :dsync_shadreg_rx1_nxt, width: 2
  wire :dsync_shadreg_rx0_nxt, width: 2
  wire :dsync_shadreg_tx2_nxt, width: 5
  wire :dsync_shadreg_tx1_nxt, width: 5
  wire :dsync_shadreg_tx0_nxt, width: 5
  wire :dsync_shadreg_period_nxt, width: 5
  wire :dsync_shadreg_init_nxt, width: 5
  wire :update_shadow_1sht
  wire :update_shadow_cl_dly_l
  wire :mult_update_shadow_cl
  wire :shadreg_div_cmult_nxt, width: 14
  wire :shadreg_div_dmult_nxt, width: 10
  wire :shadreg_div_jmult_nxt, width: 10
  wire :div_update_shadow_cl
  wire :shadreg_cdiv_0_nxt
  wire :shadreg_jdiv_0_nxt
  wire :shadreg_ddiv_0_nxt
  wire :shadreg_cdiv_vec_nxt, width: 15
  wire :shadreg_cdiv_vec_pre, width: 15
  wire :shadreg_jdiv_vec_nxt, width: 15
  wire :shadreg_jdiv_vec_pre, width: 15
  wire :shadreg_jdiv_vec_byp, width: 15
  wire :shadreg_jdiv_vec_byp_nxt, width: 15
  wire :shadreg_ddiv_vec_nxt, width: 15
  wire :shadreg_ddiv_vec_pre, width: 15
  wire :shadreg_ddiv_vec_byp, width: 15
  wire :shadreg_ddiv_vec_byp_nxt, width: 15
  wire :coin_edge_nxt
  wire :de_grst_jsync_edge_nxt
  wire :de_grst_dsync_edge_dl_nxt
  wire :a_grst_dl_nxt
  wire :a_dbginit_dl_nxt
  wire :de_dbginit_jsync_edge_nxt
  wire :de_dbginit_dsync_edge_dl_nxt
  wire :u_update_shadow_cl_dly_l_din
  wire :u_update_shadow_cl_din, width: 4
  wire :u_update_shadow_cl_q, width: 4
  wire :u_coin_cnt_en_din
  wire :u_cnt_ld_din
  wire :u_jsync_shadreg_rx2_1_ff_async_din
  wire :u_jsync_shadreg_rx2_1_ff_async_q
  wire :u_jsync_shadreg_rx2_0_ff_async_din
  wire :u_jsync_shadreg_rx2_0_ff_async_q
  wire :u_jsync_shadreg_tx2_4_0_ff_async_q, width: 5
  wire :u_jsync_shadreg_rx1_0_ff_async_din
  wire :u_jsync_shadreg_rx1_0_ff_async_q
  wire :u_jsync_shadreg_rx1_1_ff_async_din
  wire :u_jsync_shadreg_rx1_1_ff_async_q
  wire :u_jsync_shadreg_tx1_4_0_ff_async_q, width: 5
  wire :u_jsync_shadreg_rx0_1_ff_async_din
  wire :u_jsync_shadreg_rx0_1_ff_async_q
  wire :u_jsync_shadreg_rx0_0_ff_async_din
  wire :u_jsync_shadreg_rx0_0_ff_async_q
  wire :u_jsync_shadreg_tx0_4_0_ff_async_q, width: 5
  wire :u_jsync_shadreg_period_4_2_din, width: 3
  wire :u_jsync_shadreg_period_4_2_q, width: 3
  wire :jsync_shadreg_period_1_0_ff_din, width: 2
  wire :jsync_shadreg_period_1_0_ff_q, width: 2
  wire :jsync_shadreg_init_4_2_ff_din, width: 3
  wire :jsync_shadreg_init_4_2_ff_q, width: 3
  wire :jsync_shadreg_init_1_ff_din
  wire :jsync_shadreg_init_1_ff_q
  wire :jsync_shadreg_init_0_ff_din
  wire :jsync_shadreg_init_0_ff_q
  wire :u_dsync_shadreg_rx2_1_ff_async_din
  wire :u_dsync_shadreg_rx2_1_ff_async_q
  wire :u_dsync_shadreg_rx2_0_ff_async_din
  wire :u_dsync_shadreg_rx2_0_ff_async_q
  wire :u_dsync_shadreg_tx2_4_0_ff_async_q, width: 5
  wire :u_dsync_shadreg_rx1_0_ff_async_din
  wire :u_dsync_shadreg_rx1_0_ff_async_q
  wire :u_dsync_shadreg_rx1_1_ff_async_din
  wire :u_dsync_shadreg_rx1_1_ff_async_q
  wire :u_dsync_shadreg_tx1_4_0_ff_async_q, width: 5
  wire :u_dsync_shadreg_rx0_1_ff_async_din
  wire :u_dsync_shadreg_rx0_1_ff_async_q
  wire :u_dsync_shadreg_rx0_0_ff_async_din
  wire :u_dsync_shadreg_rx0_0_ff_async_q
  wire :u_dsync_shadreg_tx0_4_0_ff_async_q, width: 5
  wire :u_dsync_shadreg_period_4_2_ff_din, width: 3
  wire :u_dsync_shadreg_period_4_2_ff_q, width: 3
  wire :dsync_shadreg_period_1_0_ff_din, width: 2
  wire :dsync_shadreg_period_1_0_ff_q, width: 2
  wire :dsync_shadreg_init_4_2_ff_din, width: 3
  wire :dsync_shadreg_init_4_2_ff_q, width: 3
  wire :dsync_shadreg_init_1_ff_din
  wire :dsync_shadreg_init_1_ff_q
  wire :dsync_shadreg_init_0_ff_din
  wire :dsync_shadreg_init_0_ff_q
  wire :u_shadreg_div_cmult_13_6_ff_din, width: 8
  wire :u_shadreg_div_cmult_13_6_ff_q, width: 8
  wire :u_shadreg_div_cmult_5_ff_din
  wire :u_shadreg_div_cmult_5_ff_q
  wire :u_shadreg_div_cmult_4_0_ff_din, width: 5
  wire :u_shadreg_div_cmult_4_0_ff_q, width: 5
  wire :u_shadreg_div_dmult_9_4_ff_din, width: 6
  wire :u_shadreg_div_dmult_9_4_ff_q, width: 6
  wire :u_shadreg_div_dmult_3_ff_din
  wire :u_shadreg_div_dmult_3_ff_q
  wire :u_shadreg_div_dmult_2_0_ff_din, width: 3
  wire :u_shadreg_div_dmult_2_0_ff_q, width: 3
  wire :u_shadreg_div_jmult_9_4_ff_din, width: 6
  wire :u_shadreg_div_jmult_9_4_ff_q, width: 6
  wire :u_shadreg_div_jmult_3_ff_din
  wire :u_shadreg_div_jmult_3_ff_q
  wire :u_shadreg_div_jmult_2_0_ff_din, width: 3
  wire :u_shadreg_div_jmult_2_0_ff_q, width: 3
  wire :u_shadreg_cdiv_vec_14_10_din, width: 5
  wire :u_shadreg_cdiv_vec_14_10_q, width: 5
  wire :u_shadreg_cdiv_vec_9_din
  wire :u_shadreg_cdiv_vec_9_q
  wire :u_shadreg_cdiv_vec_8_din
  wire :u_shadreg_cdiv_vec_8_q
  wire :u_shadreg_cdiv_vec_7_din
  wire :u_shadreg_cdiv_vec_7_q
  wire :u_shadreg_cdiv_vec_6_4_din, width: 3
  wire :u_shadreg_cdiv_vec_6_4_q, width: 3
  wire :u_shadreg_cdiv_vec_3_din
  wire :u_shadreg_cdiv_vec_3_q
  wire :u_shadreg_cdiv_vec_2_0_din, width: 3
  wire :u_shadreg_cdiv_vec_2_0_q, width: 3
  wire :u_shadreg_jdiv_vec_14_din
  wire :u_shadreg_jdiv_vec_14_q
  wire :u_shadreg_jdiv_vec_13_12_din, width: 2
  wire :u_shadreg_jdiv_vec_13_12_q, width: 2
  wire :u_shadreg_jdiv_vec_11_10_din, width: 2
  wire :u_shadreg_jdiv_vec_11_10_q, width: 2
  wire :u_shadreg_jdiv_vec_9_din
  wire :u_shadreg_jdiv_vec_9_q
  wire :u_shadreg_jdiv_vec_8_6_din, width: 3
  wire :u_shadreg_jdiv_vec_8_6_q, width: 3
  wire :u_shadreg_jdiv_vec_5_din
  wire :u_shadreg_jdiv_vec_5_q
  wire :u_shadreg_jdiv_vec_4_2_din, width: 3
  wire :u_shadreg_jdiv_vec_4_2_q, width: 3
  wire :u_shadreg_jdiv_vec_1_din
  wire :u_shadreg_jdiv_vec_1_q
  wire :u_shadreg_jdiv_vec_0_din
  wire :u_shadreg_jdiv_vec_0_q
  wire :u_shadreg_jdiv_vec_byp_14_10_din, width: 5
  wire :u_shadreg_jdiv_vec_byp_14_10_q, width: 5
  wire :u_shadreg_jdiv_vec_byp_9_din
  wire :u_shadreg_jdiv_vec_byp_9_q
  wire :u_shadreg_jdiv_vec_byp_8_din
  wire :u_shadreg_jdiv_vec_byp_8_q
  wire :u_shadreg_jdiv_vec_byp_7_din
  wire :u_shadreg_jdiv_vec_byp_7_q
  wire :u_shadreg_jdiv_vec_byp_6_4_din, width: 3
  wire :u_shadreg_jdiv_vec_byp_6_4_q, width: 3
  wire :u_shadreg_jdiv_vec_byp_3_din
  wire :u_shadreg_jdiv_vec_byp_3_q
  wire :u_shadreg_jdiv_vec_byp_2_0_din, width: 3
  wire :u_shadreg_jdiv_vec_byp_2_0_q, width: 3
  wire :u_shadreg_ddiv_vec_14_din
  wire :u_shadreg_ddiv_vec_14_q
  wire :u_shadreg_ddiv_vec_13_12_din, width: 2
  wire :u_shadreg_ddiv_vec_13_12_q, width: 2
  wire :u_shadreg_ddiv_vec_11_10_din, width: 2
  wire :u_shadreg_ddiv_vec_11_10_q, width: 2
  wire :u_shadreg_ddiv_vec_9_din
  wire :u_shadreg_ddiv_vec_9_q
  wire :u_shadreg_ddiv_vec_8_6_din, width: 3
  wire :u_shadreg_ddiv_vec_8_6_q, width: 3
  wire :u_shadreg_ddiv_vec_5_din
  wire :u_shadreg_ddiv_vec_5_q
  wire :u_shadreg_ddiv_vec_4_2_din, width: 3
  wire :u_shadreg_ddiv_vec_4_2_q, width: 3
  wire :u_shadreg_ddiv_vec_1_din
  wire :u_shadreg_ddiv_vec_1_q
  wire :u_shadreg_ddiv_vec_0_din
  wire :u_shadreg_ddiv_vec_0_q
  wire :u_shadreg_ddiv_vec_byp_14_10_din, width: 5
  wire :u_shadreg_ddiv_vec_byp_14_10_q, width: 5
  wire :u_shadreg_ddiv_vec_byp_9_din
  wire :u_shadreg_ddiv_vec_byp_9_q
  wire :u_shadreg_ddiv_vec_byp_8_din
  wire :u_shadreg_ddiv_vec_byp_8_q
  wire :u_shadreg_ddiv_vec_byp_7_din
  wire :u_shadreg_ddiv_vec_byp_7_q
  wire :u_shadreg_ddiv_vec_byp_6_4_din, width: 3
  wire :u_shadreg_ddiv_vec_byp_6_4_q, width: 3
  wire :u_shadreg_ddiv_vec_byp_3_din
  wire :u_shadreg_ddiv_vec_byp_3_q
  wire :u_shadreg_ddiv_vec_byp_2_0_din, width: 3
  wire :u_shadreg_ddiv_vec_byp_2_0_q, width: 3

  instance :u_update_shadow_cl_dly_l, DffNs, SIZE: 1
  port :u_update_shadow_cl_dly_l_din => [:u_update_shadow_cl_dly_l, :din]
  port :cmp_clk => [:u_update_shadow_cl_dly_l, :clk]
  port [:u_update_shadow_cl_dly_l, :q] => :update_shadow_cl_dly_l

  instance :u_update_shadow_cl, DffrlAsyncNs182, SIZE: 4
  port :u_update_shadow_cl_din => [:u_update_shadow_cl, :din]
  port :cmp_clk => [:u_update_shadow_cl, :clk]
  port :io_pwron_rst_l => [:u_update_shadow_cl, :rst_l]
  port [:u_update_shadow_cl, :q] => :u_update_shadow_cl_q

  instance :u_coin_cnt_en, DffrlAsyncNs, SIZE: 1
  port :u_coin_cnt_en_din => [:u_coin_cnt_en, :din]
  port :cmp_clk => [:u_coin_cnt_en, :clk]
  port :start_clk_early_jl => [:u_coin_cnt_en, :rst_l]
  port [:u_coin_cnt_en, :q] => :coin_cnt_1st_en

  instance :u_coin_cnt_en_ff, DffrlAsyncNs, SIZE: 1
  port :coin_cnt_1st_en => [:u_coin_cnt_en_ff, :din]
  port :cmp_clk => [:u_coin_cnt_en_ff, :clk]
  port :start_clk_early_jl => [:u_coin_cnt_en_ff, :rst_l]
  port [:u_coin_cnt_en_ff, :q] => :coin_cnt_en

  instance :u_cnt_ld, DffslAsyncNs169, SIZE: 1
  port :u_cnt_ld_din => [:u_cnt_ld, :din]
  port :cmp_clk => [:u_cnt_ld, :clk]
  port :start_clk_early_jl => [:u_cnt_ld, :set_l]
  port [:u_cnt_ld, :q] => :cnt_ld

  instance :u_lcm_ff, DffrlAsyncNs439, SIZE: 14
  port :lcm_cnt_nxt => [:u_lcm_ff, :din]
  port :cmp_clk => [:u_lcm_ff, :clk]
  port :start_clk_early_jl => [:u_lcm_ff, :rst_l]
  port [:u_lcm_ff, :q] => :lcm_cnt

  instance :u_coin_edge, DffrlAsyncNs, SIZE: 1
  port :coin_edge_nxt => [:u_coin_edge, :din]
  port :cmp_clk => [:u_coin_edge, :clk]
  port :io_pwron_rst_l => [:u_coin_edge, :rst_l]
  port [:u_coin_edge, :q] => :coin_edge

  instance :u_de_grst_dsync_edge_dl, DffrlAsyncNs, SIZE: 1
  port :de_grst_dsync_edge_dl_nxt => [:u_de_grst_dsync_edge_dl, :din]
  port :cmp_clk => [:u_de_grst_dsync_edge_dl, :clk]
  port :io_pwron_rst_l => [:u_de_grst_dsync_edge_dl, :rst_l]
  port [:u_de_grst_dsync_edge_dl, :q] => :de_grst_dsync_edge_dl

  instance :u_de_grst_jsync_edge, DffrlAsyncNs, SIZE: 1
  port :de_grst_jsync_edge_nxt => [:u_de_grst_jsync_edge, :din]
  port :cmp_clk => [:u_de_grst_jsync_edge, :clk]
  port :io_pwron_rst_l => [:u_de_grst_jsync_edge, :rst_l]
  port [:u_de_grst_jsync_edge, :q] => :de_grst_jsync_edge

  instance :u_de_dbginit_dsync_edge_dl, DffrlAsyncNs, SIZE: 1
  port :de_dbginit_dsync_edge_dl_nxt => [:u_de_dbginit_dsync_edge_dl, :din]
  port :cmp_clk => [:u_de_dbginit_dsync_edge_dl, :clk]
  port :io_pwron_rst_l => [:u_de_dbginit_dsync_edge_dl, :rst_l]
  port [:u_de_dbginit_dsync_edge_dl, :q] => :de_dbginit_dsync_edge_dl

  instance :u_de_dbginit_jsync_edge, DffrlAsyncNs, SIZE: 1
  port :de_dbginit_jsync_edge_nxt => [:u_de_dbginit_jsync_edge, :din]
  port :cmp_clk => [:u_de_dbginit_jsync_edge, :clk]
  port :io_pwron_rst_l => [:u_de_dbginit_jsync_edge, :rst_l]
  port [:u_de_dbginit_jsync_edge, :q] => :de_dbginit_jsync_edge

  instance :u_grst_en_window, DffrlNs20, SIZE: 1
  port :grst_en_window_nxt => [:u_grst_en_window, :din]
  port :cmp_clk => [:u_grst_en_window, :clk]
  port :start_clk_cl => [:u_grst_en_window, :rst_l]
  port [:u_grst_en_window, :q] => :grst_en_window

  instance :u_cmp_grst_cl_l, DffrlNs20, SIZE: 1
  port :cmp_grst_cl_l_nxt => [:u_cmp_grst_cl_l, :din]
  port :cmp_clk => [:u_cmp_grst_cl_l, :clk]
  port :start_clk_cl => [:u_cmp_grst_cl_l, :rst_l]
  port [:u_cmp_grst_cl_l, :q] => :cmp_grst_cl_l

  instance :u_dbginit_en_window, DffrlNs20, SIZE: 1
  port :dbginit_en_window_nxt => [:u_dbginit_en_window, :din]
  port :cmp_clk => [:u_dbginit_en_window, :clk]
  port :start_clk_cl => [:u_dbginit_en_window, :rst_l]
  port [:u_dbginit_en_window, :q] => :dbginit_en_window

  instance :u_cmp_dbginit_cl_l, DffrlNs20, SIZE: 1
  port :cmp_dbginit_cl_l_nxt => [:u_cmp_dbginit_cl_l, :din]
  port :cmp_clk => [:u_cmp_dbginit_cl_l, :clk]
  port :start_clk_cl => [:u_cmp_dbginit_cl_l, :rst_l]
  port [:u_cmp_dbginit_cl_l, :q] => :cmp_dbginit_cl_l

  instance :u_a_grst_dl, DffrlAsyncNs, SIZE: 1
  port :a_grst_dl_nxt => [:u_a_grst_dl, :din]
  port :cmp_clk => [:u_a_grst_dl, :clk]
  port :io_pwron_rst_l => [:u_a_grst_dl, :rst_l]
  port [:u_a_grst_dl, :q] => :a_grst_dl

  instance :u_a_dbginit_dl, DffrlAsyncNs, SIZE: 1
  port :a_dbginit_dl_nxt => [:u_a_dbginit_dl, :din]
  port :cmp_clk => [:u_a_dbginit_dl, :clk]
  port :io_pwron_rst_l => [:u_a_dbginit_dl, :rst_l]
  port [:u_a_dbginit_dl, :q] => :a_dbginit_dl

  instance :u_jsync_shadreg_rx2_1_ff_async, DffrlAsyncNs, SIZE: 1
  port :u_jsync_shadreg_rx2_1_ff_async_din => [:u_jsync_shadreg_rx2_1_ff_async, :din]
  port :cmp_clk => [:u_jsync_shadreg_rx2_1_ff_async, :clk]
  port :io_pwron_rst_l => [:u_jsync_shadreg_rx2_1_ff_async, :rst_l]
  port [:u_jsync_shadreg_rx2_1_ff_async, :q] => :u_jsync_shadreg_rx2_1_ff_async_q

  instance :u_jsync_shadreg_rx2_0_ff_async, DffslAsyncNs169, SIZE: 1
  port :u_jsync_shadreg_rx2_0_ff_async_din => [:u_jsync_shadreg_rx2_0_ff_async, :din]
  port :cmp_clk => [:u_jsync_shadreg_rx2_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_jsync_shadreg_rx2_0_ff_async, :set_l]
  port [:u_jsync_shadreg_rx2_0_ff_async, :q] => :u_jsync_shadreg_rx2_0_ff_async_q

  instance :u_jsync_shadreg_tx2_4_0_ff_async, DffrlAsyncNs33, SIZE: 5
  port :jsync_shadreg_tx2_nxt => [:u_jsync_shadreg_tx2_4_0_ff_async, :din]
  port :cmp_clk => [:u_jsync_shadreg_tx2_4_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_jsync_shadreg_tx2_4_0_ff_async, :rst_l]
  port [:u_jsync_shadreg_tx2_4_0_ff_async, :q] => :u_jsync_shadreg_tx2_4_0_ff_async_q

  instance :u_jsync_shadreg_rx1_0_ff_async, DffslAsyncNs169, SIZE: 1
  port :u_jsync_shadreg_rx1_0_ff_async_din => [:u_jsync_shadreg_rx1_0_ff_async, :din]
  port :cmp_clk => [:u_jsync_shadreg_rx1_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_jsync_shadreg_rx1_0_ff_async, :set_l]
  port [:u_jsync_shadreg_rx1_0_ff_async, :q] => :u_jsync_shadreg_rx1_0_ff_async_q

  instance :u_jsync_shadreg_rx1_1_ff_async, DffrlAsyncNs, SIZE: 1
  port :u_jsync_shadreg_rx1_1_ff_async_din => [:u_jsync_shadreg_rx1_1_ff_async, :din]
  port :cmp_clk => [:u_jsync_shadreg_rx1_1_ff_async, :clk]
  port :io_pwron_rst_l => [:u_jsync_shadreg_rx1_1_ff_async, :rst_l]
  port [:u_jsync_shadreg_rx1_1_ff_async, :q] => :u_jsync_shadreg_rx1_1_ff_async_q

  instance :u_jsync_shadreg_tx1_4_0_ff_async, DffrlAsyncNs33, SIZE: 5
  port :jsync_shadreg_tx1_nxt => [:u_jsync_shadreg_tx1_4_0_ff_async, :din]
  port :cmp_clk => [:u_jsync_shadreg_tx1_4_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_jsync_shadreg_tx1_4_0_ff_async, :rst_l]
  port [:u_jsync_shadreg_tx1_4_0_ff_async, :q] => :u_jsync_shadreg_tx1_4_0_ff_async_q

  instance :u_jsync_shadreg_rx0_1_ff_async, DffrlAsyncNs, SIZE: 1
  port :u_jsync_shadreg_rx0_1_ff_async_din => [:u_jsync_shadreg_rx0_1_ff_async, :din]
  port :cmp_clk => [:u_jsync_shadreg_rx0_1_ff_async, :clk]
  port :io_pwron_rst_l => [:u_jsync_shadreg_rx0_1_ff_async, :rst_l]
  port [:u_jsync_shadreg_rx0_1_ff_async, :q] => :u_jsync_shadreg_rx0_1_ff_async_q

  instance :u_jsync_shadreg_rx0_0_ff_async, DffslAsyncNs169, SIZE: 1
  port :u_jsync_shadreg_rx0_0_ff_async_din => [:u_jsync_shadreg_rx0_0_ff_async, :din]
  port :cmp_clk => [:u_jsync_shadreg_rx0_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_jsync_shadreg_rx0_0_ff_async, :set_l]
  port [:u_jsync_shadreg_rx0_0_ff_async, :q] => :u_jsync_shadreg_rx0_0_ff_async_q

  instance :u_jsync_shadreg_tx0_4_0_ff_async, DffrlAsyncNs33, SIZE: 5
  port :jsync_shadreg_tx0_nxt => [:u_jsync_shadreg_tx0_4_0_ff_async, :din]
  port :cmp_clk => [:u_jsync_shadreg_tx0_4_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_jsync_shadreg_tx0_4_0_ff_async, :rst_l]
  port [:u_jsync_shadreg_tx0_4_0_ff_async, :q] => :u_jsync_shadreg_tx0_4_0_ff_async_q

  instance :u_jsync_shadreg_period_4_2, DffrlAsyncNs8, SIZE: 3
  port :u_jsync_shadreg_period_4_2_din => [:u_jsync_shadreg_period_4_2, :din]
  port :cmp_clk => [:u_jsync_shadreg_period_4_2, :clk]
  port :io_pwron_rst_l => [:u_jsync_shadreg_period_4_2, :rst_l]
  port [:u_jsync_shadreg_period_4_2, :q] => :u_jsync_shadreg_period_4_2_q

  instance :jsync_shadreg_period_1_0_ff, DffslAsyncNs184, SIZE: 2
  port :jsync_shadreg_period_1_0_ff_din => [:jsync_shadreg_period_1_0_ff, :din]
  port :cmp_clk => [:jsync_shadreg_period_1_0_ff, :clk]
  port :io_pwron_rst_l => [:jsync_shadreg_period_1_0_ff, :set_l]
  port [:jsync_shadreg_period_1_0_ff, :q] => :jsync_shadreg_period_1_0_ff_q

  instance :jsync_shadreg_init_4_2_ff, DffrlAsyncNs8, SIZE: 3
  port :jsync_shadreg_init_4_2_ff_din => [:jsync_shadreg_init_4_2_ff, :din]
  port :cmp_clk => [:jsync_shadreg_init_4_2_ff, :clk]
  port :io_pwron_rst_l => [:jsync_shadreg_init_4_2_ff, :rst_l]
  port [:jsync_shadreg_init_4_2_ff, :q] => :jsync_shadreg_init_4_2_ff_q

  instance :jsync_shadreg_init_1_ff, DffslAsyncNs169, SIZE: 1
  port :jsync_shadreg_init_1_ff_din => [:jsync_shadreg_init_1_ff, :din]
  port :cmp_clk => [:jsync_shadreg_init_1_ff, :clk]
  port :io_pwron_rst_l => [:jsync_shadreg_init_1_ff, :set_l]
  port [:jsync_shadreg_init_1_ff, :q] => :jsync_shadreg_init_1_ff_q

  instance :jsync_shadreg_init_0_ff, DffrlAsyncNs, SIZE: 1
  port :jsync_shadreg_init_0_ff_din => [:jsync_shadreg_init_0_ff, :din]
  port :cmp_clk => [:jsync_shadreg_init_0_ff, :clk]
  port :io_pwron_rst_l => [:jsync_shadreg_init_0_ff, :rst_l]
  port [:jsync_shadreg_init_0_ff, :q] => :jsync_shadreg_init_0_ff_q

  instance :u_dsync_shadreg_rx2_1_ff_async, DffrlAsyncNs, SIZE: 1
  port :u_dsync_shadreg_rx2_1_ff_async_din => [:u_dsync_shadreg_rx2_1_ff_async, :din]
  port :cmp_clk => [:u_dsync_shadreg_rx2_1_ff_async, :clk]
  port :io_pwron_rst_l => [:u_dsync_shadreg_rx2_1_ff_async, :rst_l]
  port [:u_dsync_shadreg_rx2_1_ff_async, :q] => :u_dsync_shadreg_rx2_1_ff_async_q

  instance :u_dsync_shadreg_rx2_0_ff_async, DffslAsyncNs169, SIZE: 1
  port :u_dsync_shadreg_rx2_0_ff_async_din => [:u_dsync_shadreg_rx2_0_ff_async, :din]
  port :cmp_clk => [:u_dsync_shadreg_rx2_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_dsync_shadreg_rx2_0_ff_async, :set_l]
  port [:u_dsync_shadreg_rx2_0_ff_async, :q] => :u_dsync_shadreg_rx2_0_ff_async_q

  instance :u_dsync_shadreg_tx2_4_0_ff_async, DffrlAsyncNs33, SIZE: 5
  port :dsync_shadreg_tx2_nxt => [:u_dsync_shadreg_tx2_4_0_ff_async, :din]
  port :cmp_clk => [:u_dsync_shadreg_tx2_4_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_dsync_shadreg_tx2_4_0_ff_async, :rst_l]
  port [:u_dsync_shadreg_tx2_4_0_ff_async, :q] => :u_dsync_shadreg_tx2_4_0_ff_async_q

  instance :u_dsync_shadreg_rx1_0_ff_async, DffslAsyncNs169, SIZE: 1
  port :u_dsync_shadreg_rx1_0_ff_async_din => [:u_dsync_shadreg_rx1_0_ff_async, :din]
  port :cmp_clk => [:u_dsync_shadreg_rx1_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_dsync_shadreg_rx1_0_ff_async, :set_l]
  port [:u_dsync_shadreg_rx1_0_ff_async, :q] => :u_dsync_shadreg_rx1_0_ff_async_q

  instance :u_dsync_shadreg_rx1_1_ff_async, DffrlAsyncNs, SIZE: 1
  port :u_dsync_shadreg_rx1_1_ff_async_din => [:u_dsync_shadreg_rx1_1_ff_async, :din]
  port :cmp_clk => [:u_dsync_shadreg_rx1_1_ff_async, :clk]
  port :io_pwron_rst_l => [:u_dsync_shadreg_rx1_1_ff_async, :rst_l]
  port [:u_dsync_shadreg_rx1_1_ff_async, :q] => :u_dsync_shadreg_rx1_1_ff_async_q

  instance :u_dsync_shadreg_tx1_4_0_ff_async, DffrlAsyncNs33, SIZE: 5
  port :dsync_shadreg_tx1_nxt => [:u_dsync_shadreg_tx1_4_0_ff_async, :din]
  port :cmp_clk => [:u_dsync_shadreg_tx1_4_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_dsync_shadreg_tx1_4_0_ff_async, :rst_l]
  port [:u_dsync_shadreg_tx1_4_0_ff_async, :q] => :u_dsync_shadreg_tx1_4_0_ff_async_q

  instance :u_dsync_shadreg_rx0_1_ff_async, DffrlAsyncNs, SIZE: 1
  port :u_dsync_shadreg_rx0_1_ff_async_din => [:u_dsync_shadreg_rx0_1_ff_async, :din]
  port :cmp_clk => [:u_dsync_shadreg_rx0_1_ff_async, :clk]
  port :io_pwron_rst_l => [:u_dsync_shadreg_rx0_1_ff_async, :rst_l]
  port [:u_dsync_shadreg_rx0_1_ff_async, :q] => :u_dsync_shadreg_rx0_1_ff_async_q

  instance :u_dsync_shadreg_rx0_0_ff_async, DffslAsyncNs169, SIZE: 1
  port :u_dsync_shadreg_rx0_0_ff_async_din => [:u_dsync_shadreg_rx0_0_ff_async, :din]
  port :cmp_clk => [:u_dsync_shadreg_rx0_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_dsync_shadreg_rx0_0_ff_async, :set_l]
  port [:u_dsync_shadreg_rx0_0_ff_async, :q] => :u_dsync_shadreg_rx0_0_ff_async_q

  instance :u_dsync_shadreg_tx0_4_0_ff_async, DffrlAsyncNs33, SIZE: 5
  port :dsync_shadreg_tx0_nxt => [:u_dsync_shadreg_tx0_4_0_ff_async, :din]
  port :cmp_clk => [:u_dsync_shadreg_tx0_4_0_ff_async, :clk]
  port :io_pwron_rst_l => [:u_dsync_shadreg_tx0_4_0_ff_async, :rst_l]
  port [:u_dsync_shadreg_tx0_4_0_ff_async, :q] => :u_dsync_shadreg_tx0_4_0_ff_async_q

  instance :u_dsync_shadreg_period_4_2_ff, DffrlAsyncNs8, SIZE: 3
  port :u_dsync_shadreg_period_4_2_ff_din => [:u_dsync_shadreg_period_4_2_ff, :din]
  port :cmp_clk => [:u_dsync_shadreg_period_4_2_ff, :clk]
  port :io_pwron_rst_l => [:u_dsync_shadreg_period_4_2_ff, :rst_l]
  port [:u_dsync_shadreg_period_4_2_ff, :q] => :u_dsync_shadreg_period_4_2_ff_q

  instance :dsync_shadreg_period_1_0_ff, DffslAsyncNs184, SIZE: 2
  port :dsync_shadreg_period_1_0_ff_din => [:dsync_shadreg_period_1_0_ff, :din]
  port :cmp_clk => [:dsync_shadreg_period_1_0_ff, :clk]
  port :io_pwron_rst_l => [:dsync_shadreg_period_1_0_ff, :set_l]
  port [:dsync_shadreg_period_1_0_ff, :q] => :dsync_shadreg_period_1_0_ff_q

  instance :dsync_shadreg_init_4_2_ff, DffrlAsyncNs8, SIZE: 3
  port :dsync_shadreg_init_4_2_ff_din => [:dsync_shadreg_init_4_2_ff, :din]
  port :cmp_clk => [:dsync_shadreg_init_4_2_ff, :clk]
  port :io_pwron_rst_l => [:dsync_shadreg_init_4_2_ff, :rst_l]
  port [:dsync_shadreg_init_4_2_ff, :q] => :dsync_shadreg_init_4_2_ff_q

  instance :dsync_shadreg_init_1_ff, DffslAsyncNs169, SIZE: 1
  port :dsync_shadreg_init_1_ff_din => [:dsync_shadreg_init_1_ff, :din]
  port :cmp_clk => [:dsync_shadreg_init_1_ff, :clk]
  port :io_pwron_rst_l => [:dsync_shadreg_init_1_ff, :set_l]
  port [:dsync_shadreg_init_1_ff, :q] => :dsync_shadreg_init_1_ff_q

  instance :dsync_shadreg_init_0_ff, DffrlAsyncNs, SIZE: 1
  port :dsync_shadreg_init_0_ff_din => [:dsync_shadreg_init_0_ff, :din]
  port :cmp_clk => [:dsync_shadreg_init_0_ff, :clk]
  port :io_pwron_rst_l => [:dsync_shadreg_init_0_ff, :rst_l]
  port [:dsync_shadreg_init_0_ff, :q] => :dsync_shadreg_init_0_ff_q

  instance :u_shadreg_div_cmult_13_6_ff, DffrlAsyncNs181, SIZE: 8
  port :u_shadreg_div_cmult_13_6_ff_din => [:u_shadreg_div_cmult_13_6_ff, :din]
  port :cmp_clk => [:u_shadreg_div_cmult_13_6_ff, :clk]
  port :io_pwron_rst_l => [:u_shadreg_div_cmult_13_6_ff, :rst_l]
  port [:u_shadreg_div_cmult_13_6_ff, :q] => :u_shadreg_div_cmult_13_6_ff_q

  instance :u_shadreg_div_cmult_5_ff, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_div_cmult_5_ff_din => [:u_shadreg_div_cmult_5_ff, :din]
  port :cmp_clk => [:u_shadreg_div_cmult_5_ff, :clk]
  port :io_pwron_rst_l => [:u_shadreg_div_cmult_5_ff, :set_l]
  port [:u_shadreg_div_cmult_5_ff, :q] => :u_shadreg_div_cmult_5_ff_q

  instance :u_shadreg_div_cmult_4_0_ff, DffrlAsyncNs33, SIZE: 5
  port :u_shadreg_div_cmult_4_0_ff_din => [:u_shadreg_div_cmult_4_0_ff, :din]
  port :cmp_clk => [:u_shadreg_div_cmult_4_0_ff, :clk]
  port :io_pwron_rst_l => [:u_shadreg_div_cmult_4_0_ff, :rst_l]
  port [:u_shadreg_div_cmult_4_0_ff, :q] => :u_shadreg_div_cmult_4_0_ff_q

  instance :u_shadreg_div_dmult_9_4_ff, DffrlAsyncNs178, SIZE: 6
  port :u_shadreg_div_dmult_9_4_ff_din => [:u_shadreg_div_dmult_9_4_ff, :din]
  port :cmp_clk => [:u_shadreg_div_dmult_9_4_ff, :clk]
  port :io_pwron_rst_l => [:u_shadreg_div_dmult_9_4_ff, :rst_l]
  port [:u_shadreg_div_dmult_9_4_ff, :q] => :u_shadreg_div_dmult_9_4_ff_q

  instance :u_shadreg_div_dmult_3_ff, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_div_dmult_3_ff_din => [:u_shadreg_div_dmult_3_ff, :din]
  port :cmp_clk => [:u_shadreg_div_dmult_3_ff, :clk]
  port :io_pwron_rst_l => [:u_shadreg_div_dmult_3_ff, :set_l]
  port [:u_shadreg_div_dmult_3_ff, :q] => :u_shadreg_div_dmult_3_ff_q

  instance :u_shadreg_div_dmult_2_0_ff, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_div_dmult_2_0_ff_din => [:u_shadreg_div_dmult_2_0_ff, :din]
  port :cmp_clk => [:u_shadreg_div_dmult_2_0_ff, :clk]
  port :io_pwron_rst_l => [:u_shadreg_div_dmult_2_0_ff, :rst_l]
  port [:u_shadreg_div_dmult_2_0_ff, :q] => :u_shadreg_div_dmult_2_0_ff_q

  instance :u_shadreg_div_jmult_9_4_ff, DffrlAsyncNs178, SIZE: 6
  port :u_shadreg_div_jmult_9_4_ff_din => [:u_shadreg_div_jmult_9_4_ff, :din]
  port :cmp_clk => [:u_shadreg_div_jmult_9_4_ff, :clk]
  port :io_pwron_rst_l => [:u_shadreg_div_jmult_9_4_ff, :rst_l]
  port [:u_shadreg_div_jmult_9_4_ff, :q] => :u_shadreg_div_jmult_9_4_ff_q

  instance :u_shadreg_div_jmult_3_ff, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_div_jmult_3_ff_din => [:u_shadreg_div_jmult_3_ff, :din]
  port :cmp_clk => [:u_shadreg_div_jmult_3_ff, :clk]
  port :io_pwron_rst_l => [:u_shadreg_div_jmult_3_ff, :set_l]
  port [:u_shadreg_div_jmult_3_ff, :q] => :u_shadreg_div_jmult_3_ff_q

  instance :u_shadreg_div_jmult_2_0_ff, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_div_jmult_2_0_ff_din => [:u_shadreg_div_jmult_2_0_ff, :din]
  port :cmp_clk => [:u_shadreg_div_jmult_2_0_ff, :clk]
  port :io_pwron_rst_l => [:u_shadreg_div_jmult_2_0_ff, :rst_l]
  port [:u_shadreg_div_jmult_2_0_ff, :q] => :u_shadreg_div_jmult_2_0_ff_q

  instance :u_shadreg_cdiv_0_nxt, DffrlAsyncNs, SIZE: 1
  port :shadreg_cdiv_0_nxt => [:u_shadreg_cdiv_0_nxt, :din]
  port :cmp_clk => [:u_shadreg_cdiv_0_nxt, :clk]
  port :io_pwron_rst_l => [:u_shadreg_cdiv_0_nxt, :rst_l]
  port [:u_shadreg_cdiv_0_nxt, :q] => :shadreg_cdiv_0

  instance :u_shadreg_ddiv_0_nxt, DffrlAsyncNs, SIZE: 1
  port :shadreg_ddiv_0_nxt => [:u_shadreg_ddiv_0_nxt, :din]
  port :cmp_clk => [:u_shadreg_ddiv_0_nxt, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_0_nxt, :rst_l]
  port [:u_shadreg_ddiv_0_nxt, :q] => :shadreg_ddiv_0

  instance :u_shadreg_jdiv_0_nxt, DffrlAsyncNs, SIZE: 1
  port :shadreg_jdiv_0_nxt => [:u_shadreg_jdiv_0_nxt, :din]
  port :cmp_clk => [:u_shadreg_jdiv_0_nxt, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_0_nxt, :rst_l]
  port [:u_shadreg_jdiv_0_nxt, :q] => :shadreg_jdiv_0

  instance :u_shadreg_cdiv_vec_14_10, DffrlAsyncNs33, SIZE: 5
  port :u_shadreg_cdiv_vec_14_10_din => [:u_shadreg_cdiv_vec_14_10, :din]
  port :cmp_clk => [:u_shadreg_cdiv_vec_14_10, :clk]
  port :io_pwron_rst_l => [:u_shadreg_cdiv_vec_14_10, :rst_l]
  port [:u_shadreg_cdiv_vec_14_10, :q] => :u_shadreg_cdiv_vec_14_10_q

  instance :u_shadreg_cdiv_vec_9, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_cdiv_vec_9_din => [:u_shadreg_cdiv_vec_9, :din]
  port :cmp_clk => [:u_shadreg_cdiv_vec_9, :clk]
  port :io_pwron_rst_l => [:u_shadreg_cdiv_vec_9, :set_l]
  port [:u_shadreg_cdiv_vec_9, :q] => :u_shadreg_cdiv_vec_9_q

  instance :u_shadreg_cdiv_vec_8, DffrlAsyncNs, SIZE: 1
  port :u_shadreg_cdiv_vec_8_din => [:u_shadreg_cdiv_vec_8, :din]
  port :cmp_clk => [:u_shadreg_cdiv_vec_8, :clk]
  port :io_pwron_rst_l => [:u_shadreg_cdiv_vec_8, :rst_l]
  port [:u_shadreg_cdiv_vec_8, :q] => :u_shadreg_cdiv_vec_8_q

  instance :u_shadreg_cdiv_vec_7, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_cdiv_vec_7_din => [:u_shadreg_cdiv_vec_7, :din]
  port :cmp_clk => [:u_shadreg_cdiv_vec_7, :clk]
  port :io_pwron_rst_l => [:u_shadreg_cdiv_vec_7, :set_l]
  port [:u_shadreg_cdiv_vec_7, :q] => :u_shadreg_cdiv_vec_7_q

  instance :u_shadreg_cdiv_vec_6_4, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_cdiv_vec_6_4_din => [:u_shadreg_cdiv_vec_6_4, :din]
  port :cmp_clk => [:u_shadreg_cdiv_vec_6_4, :clk]
  port :io_pwron_rst_l => [:u_shadreg_cdiv_vec_6_4, :rst_l]
  port [:u_shadreg_cdiv_vec_6_4, :q] => :u_shadreg_cdiv_vec_6_4_q

  instance :u_shadreg_cdiv_vec_3, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_cdiv_vec_3_din => [:u_shadreg_cdiv_vec_3, :din]
  port :cmp_clk => [:u_shadreg_cdiv_vec_3, :clk]
  port :io_pwron_rst_l => [:u_shadreg_cdiv_vec_3, :set_l]
  port [:u_shadreg_cdiv_vec_3, :q] => :u_shadreg_cdiv_vec_3_q

  instance :u_shadreg_cdiv_vec_2_0, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_cdiv_vec_2_0_din => [:u_shadreg_cdiv_vec_2_0, :din]
  port :cmp_clk => [:u_shadreg_cdiv_vec_2_0, :clk]
  port :io_pwron_rst_l => [:u_shadreg_cdiv_vec_2_0, :rst_l]
  port [:u_shadreg_cdiv_vec_2_0, :q] => :u_shadreg_cdiv_vec_2_0_q

  instance :u_shadreg_jdiv_vec_14, DffrlAsyncNs, SIZE: 1
  port :u_shadreg_jdiv_vec_14_din => [:u_shadreg_jdiv_vec_14, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_14, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_14, :rst_l]
  port [:u_shadreg_jdiv_vec_14, :q] => :u_shadreg_jdiv_vec_14_q

  instance :u_shadreg_jdiv_vec_13_12, DffslAsyncNs184, SIZE: 2
  port :u_shadreg_jdiv_vec_13_12_din => [:u_shadreg_jdiv_vec_13_12, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_13_12, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_13_12, :set_l]
  port [:u_shadreg_jdiv_vec_13_12, :q] => :u_shadreg_jdiv_vec_13_12_q

  instance :u_shadreg_jdiv_vec_11_10, DffrlAsyncNs40, SIZE: 2
  port :u_shadreg_jdiv_vec_11_10_din => [:u_shadreg_jdiv_vec_11_10, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_11_10, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_11_10, :rst_l]
  port [:u_shadreg_jdiv_vec_11_10, :q] => :u_shadreg_jdiv_vec_11_10_q

  instance :u_shadreg_jdiv_vec_9, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_jdiv_vec_9_din => [:u_shadreg_jdiv_vec_9, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_9, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_9, :set_l]
  port [:u_shadreg_jdiv_vec_9, :q] => :u_shadreg_jdiv_vec_9_q

  instance :u_shadreg_jdiv_vec_8_6, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_jdiv_vec_8_6_din => [:u_shadreg_jdiv_vec_8_6, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_8_6, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_8_6, :rst_l]
  port [:u_shadreg_jdiv_vec_8_6, :q] => :u_shadreg_jdiv_vec_8_6_q

  instance :u_shadreg_jdiv_vec_5, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_jdiv_vec_5_din => [:u_shadreg_jdiv_vec_5, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_5, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_5, :set_l]
  port [:u_shadreg_jdiv_vec_5, :q] => :u_shadreg_jdiv_vec_5_q

  instance :u_shadreg_jdiv_vec_4_2, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_jdiv_vec_4_2_din => [:u_shadreg_jdiv_vec_4_2, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_4_2, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_4_2, :rst_l]
  port [:u_shadreg_jdiv_vec_4_2, :q] => :u_shadreg_jdiv_vec_4_2_q

  instance :u_shadreg_jdiv_vec_1, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_jdiv_vec_1_din => [:u_shadreg_jdiv_vec_1, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_1, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_1, :set_l]
  port [:u_shadreg_jdiv_vec_1, :q] => :u_shadreg_jdiv_vec_1_q

  instance :u_shadreg_jdiv_vec_0, DffrlAsyncNs, SIZE: 1
  port :u_shadreg_jdiv_vec_0_din => [:u_shadreg_jdiv_vec_0, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_0, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_0, :rst_l]
  port [:u_shadreg_jdiv_vec_0, :q] => :u_shadreg_jdiv_vec_0_q

  instance :u_shadreg_jdiv_vec_byp_14_10, DffrlAsyncNs33, SIZE: 5
  port :u_shadreg_jdiv_vec_byp_14_10_din => [:u_shadreg_jdiv_vec_byp_14_10, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_byp_14_10, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_byp_14_10, :rst_l]
  port [:u_shadreg_jdiv_vec_byp_14_10, :q] => :u_shadreg_jdiv_vec_byp_14_10_q

  instance :u_shadreg_jdiv_vec_byp_9, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_jdiv_vec_byp_9_din => [:u_shadreg_jdiv_vec_byp_9, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_byp_9, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_byp_9, :set_l]
  port [:u_shadreg_jdiv_vec_byp_9, :q] => :u_shadreg_jdiv_vec_byp_9_q

  instance :u_shadreg_jdiv_vec_byp_8, DffrlAsyncNs, SIZE: 1
  port :u_shadreg_jdiv_vec_byp_8_din => [:u_shadreg_jdiv_vec_byp_8, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_byp_8, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_byp_8, :rst_l]
  port [:u_shadreg_jdiv_vec_byp_8, :q] => :u_shadreg_jdiv_vec_byp_8_q

  instance :u_shadreg_jdiv_vec_byp_7, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_jdiv_vec_byp_7_din => [:u_shadreg_jdiv_vec_byp_7, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_byp_7, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_byp_7, :set_l]
  port [:u_shadreg_jdiv_vec_byp_7, :q] => :u_shadreg_jdiv_vec_byp_7_q

  instance :u_shadreg_jdiv_vec_byp_6_4, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_jdiv_vec_byp_6_4_din => [:u_shadreg_jdiv_vec_byp_6_4, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_byp_6_4, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_byp_6_4, :rst_l]
  port [:u_shadreg_jdiv_vec_byp_6_4, :q] => :u_shadreg_jdiv_vec_byp_6_4_q

  instance :u_shadreg_jdiv_vec_byp_3, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_jdiv_vec_byp_3_din => [:u_shadreg_jdiv_vec_byp_3, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_byp_3, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_byp_3, :set_l]
  port [:u_shadreg_jdiv_vec_byp_3, :q] => :u_shadreg_jdiv_vec_byp_3_q

  instance :u_shadreg_jdiv_vec_byp_2_0, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_jdiv_vec_byp_2_0_din => [:u_shadreg_jdiv_vec_byp_2_0, :din]
  port :cmp_clk => [:u_shadreg_jdiv_vec_byp_2_0, :clk]
  port :io_pwron_rst_l => [:u_shadreg_jdiv_vec_byp_2_0, :rst_l]
  port [:u_shadreg_jdiv_vec_byp_2_0, :q] => :u_shadreg_jdiv_vec_byp_2_0_q

  instance :u_shadreg_ddiv_vec_14, DffrlAsyncNs, SIZE: 1
  port :u_shadreg_ddiv_vec_14_din => [:u_shadreg_ddiv_vec_14, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_14, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_14, :rst_l]
  port [:u_shadreg_ddiv_vec_14, :q] => :u_shadreg_ddiv_vec_14_q

  instance :u_shadreg_ddiv_vec_13_12, DffslAsyncNs184, SIZE: 2
  port :u_shadreg_ddiv_vec_13_12_din => [:u_shadreg_ddiv_vec_13_12, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_13_12, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_13_12, :set_l]
  port [:u_shadreg_ddiv_vec_13_12, :q] => :u_shadreg_ddiv_vec_13_12_q

  instance :u_shadreg_ddiv_vec_11_10, DffrlAsyncNs40, SIZE: 2
  port :u_shadreg_ddiv_vec_11_10_din => [:u_shadreg_ddiv_vec_11_10, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_11_10, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_11_10, :rst_l]
  port [:u_shadreg_ddiv_vec_11_10, :q] => :u_shadreg_ddiv_vec_11_10_q

  instance :u_shadreg_ddiv_vec_9, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_ddiv_vec_9_din => [:u_shadreg_ddiv_vec_9, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_9, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_9, :set_l]
  port [:u_shadreg_ddiv_vec_9, :q] => :u_shadreg_ddiv_vec_9_q

  instance :u_shadreg_ddiv_vec_8_6, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_ddiv_vec_8_6_din => [:u_shadreg_ddiv_vec_8_6, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_8_6, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_8_6, :rst_l]
  port [:u_shadreg_ddiv_vec_8_6, :q] => :u_shadreg_ddiv_vec_8_6_q

  instance :u_shadreg_ddiv_vec_5, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_ddiv_vec_5_din => [:u_shadreg_ddiv_vec_5, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_5, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_5, :set_l]
  port [:u_shadreg_ddiv_vec_5, :q] => :u_shadreg_ddiv_vec_5_q

  instance :u_shadreg_ddiv_vec_4_2, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_ddiv_vec_4_2_din => [:u_shadreg_ddiv_vec_4_2, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_4_2, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_4_2, :rst_l]
  port [:u_shadreg_ddiv_vec_4_2, :q] => :u_shadreg_ddiv_vec_4_2_q

  instance :u_shadreg_ddiv_vec_1, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_ddiv_vec_1_din => [:u_shadreg_ddiv_vec_1, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_1, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_1, :set_l]
  port [:u_shadreg_ddiv_vec_1, :q] => :u_shadreg_ddiv_vec_1_q

  instance :u_shadreg_ddiv_vec_0, DffrlAsyncNs, SIZE: 1
  port :u_shadreg_ddiv_vec_0_din => [:u_shadreg_ddiv_vec_0, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_0, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_0, :rst_l]
  port [:u_shadreg_ddiv_vec_0, :q] => :u_shadreg_ddiv_vec_0_q

  instance :u_shadreg_ddiv_vec_byp_14_10, DffrlAsyncNs33, SIZE: 5
  port :u_shadreg_ddiv_vec_byp_14_10_din => [:u_shadreg_ddiv_vec_byp_14_10, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_byp_14_10, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_byp_14_10, :rst_l]
  port [:u_shadreg_ddiv_vec_byp_14_10, :q] => :u_shadreg_ddiv_vec_byp_14_10_q

  instance :u_shadreg_ddiv_vec_byp_9, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_ddiv_vec_byp_9_din => [:u_shadreg_ddiv_vec_byp_9, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_byp_9, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_byp_9, :set_l]
  port [:u_shadreg_ddiv_vec_byp_9, :q] => :u_shadreg_ddiv_vec_byp_9_q

  instance :u_shadreg_ddiv_vec_byp_8, DffrlAsyncNs, SIZE: 1
  port :u_shadreg_ddiv_vec_byp_8_din => [:u_shadreg_ddiv_vec_byp_8, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_byp_8, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_byp_8, :rst_l]
  port [:u_shadreg_ddiv_vec_byp_8, :q] => :u_shadreg_ddiv_vec_byp_8_q

  instance :u_shadreg_ddiv_vec_byp_7, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_ddiv_vec_byp_7_din => [:u_shadreg_ddiv_vec_byp_7, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_byp_7, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_byp_7, :set_l]
  port [:u_shadreg_ddiv_vec_byp_7, :q] => :u_shadreg_ddiv_vec_byp_7_q

  instance :u_shadreg_ddiv_vec_byp_6_4, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_ddiv_vec_byp_6_4_din => [:u_shadreg_ddiv_vec_byp_6_4, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_byp_6_4, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_byp_6_4, :rst_l]
  port [:u_shadreg_ddiv_vec_byp_6_4, :q] => :u_shadreg_ddiv_vec_byp_6_4_q

  instance :u_shadreg_ddiv_vec_byp_3, DffslAsyncNs169, SIZE: 1
  port :u_shadreg_ddiv_vec_byp_3_din => [:u_shadreg_ddiv_vec_byp_3, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_byp_3, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_byp_3, :set_l]
  port [:u_shadreg_ddiv_vec_byp_3, :q] => :u_shadreg_ddiv_vec_byp_3_q

  instance :u_shadreg_ddiv_vec_byp_2_0, DffrlAsyncNs8, SIZE: 3
  port :u_shadreg_ddiv_vec_byp_2_0_din => [:u_shadreg_ddiv_vec_byp_2_0, :din]
  port :cmp_clk => [:u_shadreg_ddiv_vec_byp_2_0, :clk]
  port :io_pwron_rst_l => [:u_shadreg_ddiv_vec_byp_2_0, :rst_l]
  port [:u_shadreg_ddiv_vec_byp_2_0, :q] => :u_shadreg_ddiv_vec_byp_2_0_q

  behavior do
    update_shadow_1sht <= (update_shadow_cl & update_shadow_cl_dly_l)
    coin_cnt_ld <= (coin_cnt_1st_en & (~coin_cnt_en))
    lcm_cnt_minus_1 <= (lcm_cnt - lit(1, width: 14))
    lcm_cnt_nxt <= mux(cnt_ld, shadreg_div_cmult, mux(reduce_or(lcm_cnt[13..1]), lcm_cnt_minus_1, shadreg_div_cmult))
    lcm_cnt_zero <= (~reduce_or(lcm_cnt[13..1]))
    coin_edge_nxt <= ((lcm_cnt == lit(2, width: 14)) & start_clk_cl)
    de_grst_dsync_edge_dl_nxt <= (mux(ctu_dram_tx_sync_early, de_grst_cl, de_grst_dsync_edge_dl) & start_clk_cl)
    de_grst_jsync_edge_nxt <= (mux(jbus_tx_sync, de_grst_cl, de_grst_jsync_edge) & start_clk_cl)
    de_dbginit_dsync_edge_dl_nxt <= (mux(ctu_dram_tx_sync_early, (de_grst_cl | de_dbginit_cl), de_dbginit_dsync_edge_dl) & start_clk_cl)
    de_dbginit_jsync_edge_nxt <= (mux(jbus_tx_sync, (de_grst_cl | de_dbginit_cl), de_dbginit_jsync_edge) & start_clk_cl)
    grst_en_window_nxt <= mux(((de_grst_dsync_edge_dl & de_grst_jsync_edge) & lcm_cnt_zero), lit(1, width: 1), mux((lcm_cnt_zero & grst_en_window), lit(0, width: 1), grst_en_window))
    cmp_grst_cl_l_nxt <= mux(((lcm_cnt == lit(7, width: 14)) & grst_en_window), lit(1, width: 1), mux(a_grst_cl, lit(0, width: 1), cmp_grst_cl_l))
    dbginit_en_window_nxt <= mux(((de_dbginit_dsync_edge_dl & de_dbginit_jsync_edge) & lcm_cnt_zero), lit(1, width: 1), mux((lcm_cnt_zero & dbginit_en_window), lit(0, width: 1), dbginit_en_window))
    cmp_dbginit_cl_l_nxt <= mux((a_grst_cl | a_dbginit_cl), lit(0, width: 1), mux(((lcm_cnt == lit(7, width: 14)) & dbginit_en_window), lit(1, width: 1), cmp_dbginit_cl_l))
    a_grst_dl_nxt <= (mux(ctu_dram_tx_sync_early, dram_a_grst_cl, a_grst_dl) & start_clk_cl)
    a_dbginit_dl_nxt <= (mux(ctu_dram_tx_sync_early, a_dbginit_cl, a_dbginit_dl) & start_clk_cl)
    jsync_shadreg_rx2_nxt <= mux(jsync_update_shadow_cl, jsync_reg_rx2, jsync_shadreg_rx2)
    jsync_shadreg_tx2_nxt <= mux(jsync_update_shadow_cl, jsync_reg_tx2, jsync_shadreg_tx2)
    jsync_shadreg_rx1_nxt <= mux(jsync_update_shadow_cl, jsync_reg_rx1, jsync_shadreg_rx1)
    jsync_shadreg_tx1_nxt <= mux(jsync_update_shadow_cl, jsync_reg_tx1, jsync_shadreg_tx1)
    jsync_shadreg_rx0_nxt <= mux(jsync_update_shadow_cl, jsync_reg_rx0, jsync_shadreg_rx0)
    jsync_shadreg_tx0_nxt <= mux(jsync_update_shadow_cl, jsync_reg_tx0, jsync_shadreg_tx0)
    jsync_shadreg_period_nxt <= mux(jsync_update_shadow_cl, jsync_reg_period, jsync_shadreg_period)
    jsync_shadreg_init_nxt <= mux(jsync_update_shadow_cl, jsync_reg_init, jsync_shadreg_init)
    dsync_shadreg_rx2_nxt <= mux(dsync_update_shadow_cl, dsync_reg_rx2, dsync_shadreg_rx2)
    dsync_shadreg_tx2_nxt <= mux(dsync_update_shadow_cl, dsync_reg_tx2, dsync_shadreg_tx2)
    dsync_shadreg_rx1_nxt <= mux(dsync_update_shadow_cl, dsync_reg_rx1, dsync_shadreg_rx1)
    dsync_shadreg_tx1_nxt <= mux(dsync_update_shadow_cl, dsync_reg_tx1, dsync_shadreg_tx1)
    dsync_shadreg_rx0_nxt <= mux(dsync_update_shadow_cl, dsync_reg_rx0, dsync_shadreg_rx0)
    dsync_shadreg_tx0_nxt <= mux(dsync_update_shadow_cl, dsync_reg_tx0, dsync_shadreg_tx0)
    dsync_shadreg_period_nxt <= mux(dsync_update_shadow_cl, dsync_reg_period, dsync_shadreg_period)
    dsync_shadreg_init_nxt <= mux(dsync_update_shadow_cl, dsync_reg_init, dsync_shadreg_init)
    shadreg_div_cmult_nxt <= mux(mult_update_shadow_cl, reg_div_cmult, shadreg_div_cmult)
    shadreg_div_dmult_nxt <= mux(mult_update_shadow_cl, reg_div_dmult, shadreg_div_dmult)
    shadreg_div_jmult_nxt <= mux(mult_update_shadow_cl, reg_div_jmult, shadreg_div_jmult)
    se_bar <= (~se)
    shadreg_cdiv_0_nxt <= mux(div_update_shadow_cl, reg_cdiv_0, shadreg_cdiv_0)
    shadreg_ddiv_0_nxt <= mux(div_update_shadow_cl, reg_ddiv_0, shadreg_ddiv_0)
    shadreg_jdiv_0_nxt <= mux(div_update_shadow_cl, reg_jdiv_0, shadreg_jdiv_0)
    shadreg_cdiv_vec_nxt <= mux(div_update_shadow_cl, reg_cdiv_vec, shadreg_cdiv_vec_pre)
    normal_shadreg_cdiv_vec <= (se_bar.replicate(15) & shadreg_cdiv_vec_pre)
    shadreg_jdiv_vec_nxt <= mux(div_update_shadow_cl, reg_jdiv_vec, shadreg_jdiv_vec_pre)
    shadreg_jdiv_vec_byp_nxt <= mux(div_update_shadow_cl, reg_jdiv_vec, shadreg_jdiv_vec_byp)
    normal_shadreg_jdiv_vec <= (se_bar.replicate(15) & mux(jtag_ctu_bypass_mode, shadreg_jdiv_vec_byp, shadreg_jdiv_vec_pre))
    shadreg_ddiv_vec_nxt <= mux(div_update_shadow_cl, reg_ddiv_vec, shadreg_ddiv_vec_pre)
    shadreg_ddiv_vec_byp_nxt <= mux(div_update_shadow_cl, reg_ddiv_vec, shadreg_ddiv_vec_byp)
    normal_shadreg_ddiv_vec <= (se_bar.replicate(15) & mux(jtag_ctu_bypass_mode, shadreg_ddiv_vec_byp, shadreg_ddiv_vec_pre))
    shadreg_div_cmult <= mux(physical_accelerate, lit(168, width: 14), normal_shadreg_div_cmult)
    shadreg_cdiv_vec <= mux(physical_accelerate, lit(0x203, width: 15), normal_shadreg_cdiv_vec)
    shadreg_div_dmult <= mux(physical_accelerate, lit(24, width: 10), normal_shadreg_div_dmult)
    shadreg_ddiv_vec <= mux(physical_accelerate, lit(0x2422, width: 15), normal_shadreg_ddiv_vec)
    shadreg_div_jmult <= mux(physical_accelerate, lit(28, width: 10), normal_shadreg_div_jmult)
    shadreg_jdiv_vec <= mux(physical_accelerate, lit(0x822, width: 15), normal_shadreg_jdiv_vec)
    jsync_shadreg_init <= mux(physical_accelerate, lit(4, width: 5), normal_jsync_shadreg_init)
    jsync_shadreg_period <= mux(physical_accelerate, lit(5, width: 5), normal_jsync_shadreg_period)
    jsync_shadreg_tx0 <= mux(physical_accelerate, lit(2, width: 5), normal_jsync_shadreg_tx0)
    jsync_shadreg_tx1 <= mux(physical_accelerate, lit(2, width: 5), normal_jsync_shadreg_tx1)
    jsync_shadreg_tx2 <= mux(physical_accelerate, lit(2, width: 5), normal_jsync_shadreg_tx2)
    dsync_shadreg_init <= mux(physical_accelerate, lit(5, width: 5), normal_dsync_shadreg_init)
    dsync_shadreg_period <= mux(physical_accelerate, lit(6, width: 5), normal_dsync_shadreg_period)
    dsync_shadreg_tx0 <= mux(physical_accelerate, lit(1, width: 5), normal_dsync_shadreg_tx0)
    dsync_shadreg_tx1 <= mux(physical_accelerate, lit(1, width: 5), normal_dsync_shadreg_tx1)
    dsync_shadreg_tx2 <= mux(physical_accelerate, lit(1, width: 5), normal_dsync_shadreg_tx2)
    u_update_shadow_cl_dly_l_din <= (~update_shadow_cl)
    u_update_shadow_cl_din <= update_shadow_1sht.replicate(4)
    div_update_shadow_cl <= u_update_shadow_cl_q[0]
    mult_update_shadow_cl <= u_update_shadow_cl_q[1]
    dsync_update_shadow_cl <= u_update_shadow_cl_q[2]
    jsync_update_shadow_cl <= u_update_shadow_cl_q[3]
    u_coin_cnt_en_din <= lit(1, width: 1)
    u_cnt_ld_din <= lit(0, width: 1)
    u_jsync_shadreg_rx2_1_ff_async_din <= jsync_shadreg_rx2_nxt[1]
    u_jsync_shadreg_rx2_0_ff_async_din <= jsync_shadreg_rx2_nxt[0]
    normal_jsync_shadreg_tx2 <= u_jsync_shadreg_tx2_4_0_ff_async_q
    u_jsync_shadreg_rx1_0_ff_async_din <= jsync_shadreg_rx1_nxt[0]
    u_jsync_shadreg_rx1_1_ff_async_din <= jsync_shadreg_rx1_nxt[1]
    normal_jsync_shadreg_tx1 <= u_jsync_shadreg_tx1_4_0_ff_async_q
    u_jsync_shadreg_rx0_1_ff_async_din <= jsync_shadreg_rx0_nxt[1]
    u_jsync_shadreg_rx0_0_ff_async_din <= jsync_shadreg_rx0_nxt[0]
    normal_jsync_shadreg_tx0 <= u_jsync_shadreg_tx0_4_0_ff_async_q
    u_jsync_shadreg_period_4_2_din <= jsync_shadreg_period_nxt[4..2]
    jsync_shadreg_period_1_0_ff_din <= jsync_shadreg_period_nxt[1..0]
    jsync_shadreg_init_4_2_ff_din <= jsync_shadreg_init_nxt[4..2]
    jsync_shadreg_init_1_ff_din <= jsync_shadreg_init_nxt[1]
    jsync_shadreg_init_0_ff_din <= jsync_shadreg_init_nxt[0]
    u_dsync_shadreg_rx2_1_ff_async_din <= dsync_shadreg_rx2_nxt[1]
    u_dsync_shadreg_rx2_0_ff_async_din <= dsync_shadreg_rx2_nxt[0]
    normal_dsync_shadreg_tx2 <= u_dsync_shadreg_tx2_4_0_ff_async_q
    u_dsync_shadreg_rx1_0_ff_async_din <= dsync_shadreg_rx1_nxt[0]
    u_dsync_shadreg_rx1_1_ff_async_din <= dsync_shadreg_rx1_nxt[1]
    normal_dsync_shadreg_tx1 <= u_dsync_shadreg_tx1_4_0_ff_async_q
    u_dsync_shadreg_rx0_1_ff_async_din <= dsync_shadreg_rx0_nxt[1]
    u_dsync_shadreg_rx0_0_ff_async_din <= dsync_shadreg_rx0_nxt[0]
    normal_dsync_shadreg_tx0 <= u_dsync_shadreg_tx0_4_0_ff_async_q
    u_dsync_shadreg_period_4_2_ff_din <= dsync_shadreg_period_nxt[4..2]
    dsync_shadreg_period_1_0_ff_din <= dsync_shadreg_period_nxt[1..0]
    dsync_shadreg_init_4_2_ff_din <= dsync_shadreg_init_nxt[4..2]
    dsync_shadreg_init_1_ff_din <= dsync_shadreg_init_nxt[1]
    dsync_shadreg_init_0_ff_din <= dsync_shadreg_init_nxt[0]
    u_shadreg_div_cmult_13_6_ff_din <= shadreg_div_cmult_nxt[13..6]
    u_shadreg_div_cmult_5_ff_din <= shadreg_div_cmult_nxt[5]
    u_shadreg_div_cmult_4_0_ff_din <= shadreg_div_cmult_nxt[4..0]
    u_shadreg_div_dmult_9_4_ff_din <= shadreg_div_dmult_nxt[9..4]
    u_shadreg_div_dmult_3_ff_din <= shadreg_div_dmult_nxt[3]
    u_shadreg_div_dmult_2_0_ff_din <= shadreg_div_dmult_nxt[2..0]
    u_shadreg_div_jmult_9_4_ff_din <= shadreg_div_jmult_nxt[9..4]
    u_shadreg_div_jmult_3_ff_din <= shadreg_div_jmult_nxt[3]
    u_shadreg_div_jmult_2_0_ff_din <= shadreg_div_jmult_nxt[2..0]
    u_shadreg_cdiv_vec_14_10_din <= shadreg_cdiv_vec_nxt[14..10]
    u_shadreg_cdiv_vec_9_din <= shadreg_cdiv_vec_nxt[9]
    u_shadreg_cdiv_vec_8_din <= shadreg_cdiv_vec_nxt[8]
    u_shadreg_cdiv_vec_7_din <= shadreg_cdiv_vec_nxt[7]
    u_shadreg_cdiv_vec_6_4_din <= shadreg_cdiv_vec_nxt[6..4]
    u_shadreg_cdiv_vec_3_din <= shadreg_cdiv_vec_nxt[3]
    u_shadreg_cdiv_vec_2_0_din <= shadreg_cdiv_vec_nxt[2..0]
    u_shadreg_jdiv_vec_14_din <= shadreg_jdiv_vec_nxt[14]
    u_shadreg_jdiv_vec_13_12_din <= shadreg_jdiv_vec_nxt[13..12]
    u_shadreg_jdiv_vec_11_10_din <= shadreg_jdiv_vec_nxt[11..10]
    u_shadreg_jdiv_vec_9_din <= shadreg_jdiv_vec_nxt[9]
    u_shadreg_jdiv_vec_8_6_din <= shadreg_jdiv_vec_nxt[8..6]
    u_shadreg_jdiv_vec_5_din <= shadreg_jdiv_vec_nxt[5]
    u_shadreg_jdiv_vec_4_2_din <= shadreg_jdiv_vec_nxt[4..2]
    u_shadreg_jdiv_vec_1_din <= shadreg_jdiv_vec_nxt[1]
    u_shadreg_jdiv_vec_0_din <= shadreg_jdiv_vec_nxt[0]
    u_shadreg_jdiv_vec_byp_14_10_din <= shadreg_jdiv_vec_byp_nxt[14..10]
    u_shadreg_jdiv_vec_byp_9_din <= shadreg_jdiv_vec_byp_nxt[9]
    u_shadreg_jdiv_vec_byp_8_din <= shadreg_jdiv_vec_byp_nxt[8]
    u_shadreg_jdiv_vec_byp_7_din <= shadreg_jdiv_vec_byp_nxt[7]
    u_shadreg_jdiv_vec_byp_6_4_din <= shadreg_jdiv_vec_byp_nxt[6..4]
    u_shadreg_jdiv_vec_byp_3_din <= shadreg_jdiv_vec_byp_nxt[3]
    u_shadreg_jdiv_vec_byp_2_0_din <= shadreg_jdiv_vec_byp_nxt[2..0]
    u_shadreg_ddiv_vec_14_din <= shadreg_ddiv_vec_nxt[14]
    u_shadreg_ddiv_vec_13_12_din <= shadreg_ddiv_vec_nxt[13..12]
    u_shadreg_ddiv_vec_11_10_din <= shadreg_ddiv_vec_nxt[11..10]
    u_shadreg_ddiv_vec_9_din <= shadreg_ddiv_vec_nxt[9]
    u_shadreg_ddiv_vec_8_6_din <= shadreg_ddiv_vec_nxt[8..6]
    u_shadreg_ddiv_vec_5_din <= shadreg_ddiv_vec_nxt[5]
    u_shadreg_ddiv_vec_4_2_din <= shadreg_ddiv_vec_nxt[4..2]
    u_shadreg_ddiv_vec_1_din <= shadreg_ddiv_vec_nxt[1]
    u_shadreg_ddiv_vec_0_din <= shadreg_ddiv_vec_nxt[0]
    u_shadreg_ddiv_vec_byp_14_10_din <= shadreg_ddiv_vec_byp_nxt[14..10]
    u_shadreg_ddiv_vec_byp_9_din <= shadreg_ddiv_vec_byp_nxt[9]
    u_shadreg_ddiv_vec_byp_8_din <= shadreg_ddiv_vec_byp_nxt[8]
    u_shadreg_ddiv_vec_byp_7_din <= shadreg_ddiv_vec_byp_nxt[7]
    u_shadreg_ddiv_vec_byp_6_4_din <= shadreg_ddiv_vec_byp_nxt[6..4]
    u_shadreg_ddiv_vec_byp_3_din <= shadreg_ddiv_vec_byp_nxt[3]
    u_shadreg_ddiv_vec_byp_2_0_din <= shadreg_ddiv_vec_byp_nxt[2..0]
    jsync_shadreg_rx2 <= cat(u_jsync_shadreg_rx2_1_ff_async_q, u_jsync_shadreg_rx2_0_ff_async_q)
    jsync_shadreg_rx1 <= cat(u_jsync_shadreg_rx1_1_ff_async_q, u_jsync_shadreg_rx1_0_ff_async_q)
    jsync_shadreg_rx0 <= cat(u_jsync_shadreg_rx0_1_ff_async_q, u_jsync_shadreg_rx0_0_ff_async_q)
    normal_jsync_shadreg_period <= cat(u_jsync_shadreg_period_4_2_q, jsync_shadreg_period_1_0_ff_q)
    normal_jsync_shadreg_init <= cat(jsync_shadreg_init_4_2_ff_q, jsync_shadreg_init_1_ff_q, jsync_shadreg_init_0_ff_q)
    dsync_shadreg_rx2 <= cat(u_dsync_shadreg_rx2_1_ff_async_q, u_dsync_shadreg_rx2_0_ff_async_q)
    dsync_shadreg_rx1 <= cat(u_dsync_shadreg_rx1_1_ff_async_q, u_dsync_shadreg_rx1_0_ff_async_q)
    dsync_shadreg_rx0 <= cat(u_dsync_shadreg_rx0_1_ff_async_q, u_dsync_shadreg_rx0_0_ff_async_q)
    normal_dsync_shadreg_period <= cat(u_dsync_shadreg_period_4_2_ff_q, dsync_shadreg_period_1_0_ff_q)
    normal_dsync_shadreg_init <= cat(dsync_shadreg_init_4_2_ff_q, dsync_shadreg_init_1_ff_q, dsync_shadreg_init_0_ff_q)
    normal_shadreg_div_cmult <= cat(u_shadreg_div_cmult_13_6_ff_q, u_shadreg_div_cmult_5_ff_q, u_shadreg_div_cmult_4_0_ff_q)
    normal_shadreg_div_dmult <= cat(u_shadreg_div_dmult_9_4_ff_q, u_shadreg_div_dmult_3_ff_q, u_shadreg_div_dmult_2_0_ff_q)
    normal_shadreg_div_jmult <= cat(u_shadreg_div_jmult_9_4_ff_q, u_shadreg_div_jmult_3_ff_q, u_shadreg_div_jmult_2_0_ff_q)
    shadreg_cdiv_vec_pre <= cat(
      u_shadreg_cdiv_vec_14_10_q, u_shadreg_cdiv_vec_9_q, u_shadreg_cdiv_vec_8_q,
      u_shadreg_cdiv_vec_7_q, u_shadreg_cdiv_vec_6_4_q, u_shadreg_cdiv_vec_3_q,
      u_shadreg_cdiv_vec_2_0_q
    )
    shadreg_jdiv_vec_pre <= cat(
      u_shadreg_jdiv_vec_14_q, u_shadreg_jdiv_vec_13_12_q, u_shadreg_jdiv_vec_11_10_q,
      u_shadreg_jdiv_vec_9_q, u_shadreg_jdiv_vec_8_6_q, u_shadreg_jdiv_vec_5_q,
      u_shadreg_jdiv_vec_4_2_q, u_shadreg_jdiv_vec_1_q, u_shadreg_jdiv_vec_0_q
    )
    shadreg_jdiv_vec_byp <= cat(
      u_shadreg_jdiv_vec_byp_14_10_q, u_shadreg_jdiv_vec_byp_9_q, u_shadreg_jdiv_vec_byp_8_q,
      u_shadreg_jdiv_vec_byp_7_q, u_shadreg_jdiv_vec_byp_6_4_q, u_shadreg_jdiv_vec_byp_3_q,
      u_shadreg_jdiv_vec_byp_2_0_q
    )
    shadreg_ddiv_vec_pre <= cat(
      u_shadreg_ddiv_vec_14_q, u_shadreg_ddiv_vec_13_12_q, u_shadreg_ddiv_vec_11_10_q,
      u_shadreg_ddiv_vec_9_q, u_shadreg_ddiv_vec_8_6_q, u_shadreg_ddiv_vec_5_q,
      u_shadreg_ddiv_vec_4_2_q, u_shadreg_ddiv_vec_1_q, u_shadreg_ddiv_vec_0_q
    )
    shadreg_ddiv_vec_byp <= cat(
      u_shadreg_ddiv_vec_byp_14_10_q, u_shadreg_ddiv_vec_byp_9_q, u_shadreg_ddiv_vec_byp_8_q,
      u_shadreg_ddiv_vec_byp_7_q, u_shadreg_ddiv_vec_byp_6_4_q, u_shadreg_ddiv_vec_byp_3_q,
      u_shadreg_ddiv_vec_byp_2_0_q
    )
  end
end
