# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_dramgif.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_dramgif.v:29 (fixed configuration)
class CtuClspDramgif < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_dramgif"
  end

  output :dram_grst_out_l
  output :dram_arst_l
  output :dram_gdbginit_out_l
  output :dram_adbginit_l
  output :ctu_dram02_dram_cken
  output :ctu_dram13_dram_cken
  output :ctu_ddr0_dram_cken
  output :ctu_ddr1_dram_cken
  output :ctu_ddr2_dram_cken
  output :ctu_ddr3_dram_cken
  input :io_pwron_rst_l
  input :start_clk_early_jl
  input :testmode_l
  input :dram_gclk
  input :start_clk_dg
  input :shadreg_div_dmult, width: 10
  input :de_grst_dsync_edge_dg
  input :de_dbginit_dsync_edge_dg
  input :a_grst_dg
  input :a_dbginit_dg
  input :ctu_dram02_dram_cken_dg
  input :ctu_dram13_dram_cken_dg
  input :ctu_ddr0_dram_cken_dg
  input :ctu_ddr1_dram_cken_dg
  input :ctu_ddr2_dram_cken_dg
  input :ctu_ddr3_dram_cken_dg
  input :jtag_clsp_force_cken_dram

  wire :ctu_dram02_dram_cken_muxed
  wire :ctu_dram13_dram_cken_muxed
  wire :ctu_ddr0_dram_cken_muxed
  wire :ctu_ddr1_dram_cken_muxed
  wire :ctu_ddr2_dram_cken_muxed
  wire :ctu_ddr3_dram_cken_muxed
  wire :force_cken
  wire :lcm_cnt_minus_1, width: 10
  wire :lcm_cnt_nxt, width: 10
  wire :lcm_cnt, width: 10
  wire :lcm_cnt_zero
  wire :cnt_ld
  wire :dram_grst_l_nxt
  wire :dram_dbginit_l_nxt
  wire :dbginit_en_window_nxt
  wire :dbginit_en_window
  wire :grst_en_window_nxt
  wire :grst_en_window
  wire :u_cnt_ld_din
  wire :u_dram_grst_jl_l_din
  wire :u_dram_dbginit_l_din
  wire :u_grst_en_window_din
  wire :u_dbginit_en_window_din

  instance :u_ctu_dram02_dram_cken_async_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_dram02_dram_cken_muxed => [:u_ctu_dram02_dram_cken_async_nsr, :din]
  port :dram_gclk => [:u_ctu_dram02_dram_cken_async_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_dram02_dram_cken_async_nsr, :rst_l]
  port [:u_ctu_dram02_dram_cken_async_nsr, :q] => :ctu_dram02_dram_cken

  instance :u_ctu_dram13_dram_cken_async_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_dram13_dram_cken_muxed => [:u_ctu_dram13_dram_cken_async_nsr, :din]
  port :dram_gclk => [:u_ctu_dram13_dram_cken_async_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_dram13_dram_cken_async_nsr, :rst_l]
  port [:u_ctu_dram13_dram_cken_async_nsr, :q] => :ctu_dram13_dram_cken

  instance :u_ctu_ddr0_dram_cken_async_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_ddr0_dram_cken_muxed => [:u_ctu_ddr0_dram_cken_async_nsr, :din]
  port :dram_gclk => [:u_ctu_ddr0_dram_cken_async_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_ddr0_dram_cken_async_nsr, :rst_l]
  port [:u_ctu_ddr0_dram_cken_async_nsr, :q] => :ctu_ddr0_dram_cken

  instance :u_ctu_ddr1_dram_cken_async_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_ddr1_dram_cken_muxed => [:u_ctu_ddr1_dram_cken_async_nsr, :din]
  port :dram_gclk => [:u_ctu_ddr1_dram_cken_async_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_ddr1_dram_cken_async_nsr, :rst_l]
  port [:u_ctu_ddr1_dram_cken_async_nsr, :q] => :ctu_ddr1_dram_cken

  instance :u_ctu_ddr2_dram_cken_async_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_ddr2_dram_cken_muxed => [:u_ctu_ddr2_dram_cken_async_nsr, :din]
  port :dram_gclk => [:u_ctu_ddr2_dram_cken_async_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_ddr2_dram_cken_async_nsr, :rst_l]
  port [:u_ctu_ddr2_dram_cken_async_nsr, :q] => :ctu_ddr2_dram_cken

  instance :u_ctu_ddr3_dram_cken_async_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_ddr3_dram_cken_muxed => [:u_ctu_ddr3_dram_cken_async_nsr, :din]
  port :dram_gclk => [:u_ctu_ddr3_dram_cken_async_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_ddr3_dram_cken_async_nsr, :rst_l]
  port [:u_ctu_ddr3_dram_cken_async_nsr, :q] => :ctu_ddr3_dram_cken

  instance :u_cnt_ld, DffslAsyncNs169, SIZE: 1
  port :u_cnt_ld_din => [:u_cnt_ld, :din]
  port :dram_gclk => [:u_cnt_ld, :clk]
  port :start_clk_early_jl => [:u_cnt_ld, :set_l]
  port [:u_cnt_ld, :q] => :cnt_ld

  instance :u_lcm_ff, DffrlAsyncNs172, SIZE: 10
  port :lcm_cnt_nxt => [:u_lcm_ff, :din]
  port :dram_gclk => [:u_lcm_ff, :clk]
  port :start_clk_early_jl => [:u_lcm_ff, :rst_l]
  port [:u_lcm_ff, :q] => :lcm_cnt

  instance :u_dram_grst_jl_l, DffrlAsyncNs, SIZE: 1
  port :u_dram_grst_jl_l_din => [:u_dram_grst_jl_l, :din]
  port :dram_gclk => [:u_dram_grst_jl_l, :clk]
  port :io_pwron_rst_l => [:u_dram_grst_jl_l, :rst_l]
  port [:u_dram_grst_jl_l, :q] => :dram_grst_out_l

  instance :u_dram_dbginit_l, DffrlAsyncNs, SIZE: 1
  port :u_dram_dbginit_l_din => [:u_dram_dbginit_l, :din]
  port :dram_gclk => [:u_dram_dbginit_l, :clk]
  port :io_pwron_rst_l => [:u_dram_dbginit_l, :rst_l]
  port [:u_dram_dbginit_l, :q] => :dram_gdbginit_out_l

  instance :u_grst_en_window, DffrlAsyncNs, SIZE: 1
  port :u_grst_en_window_din => [:u_grst_en_window, :din]
  port :dram_gclk => [:u_grst_en_window, :clk]
  port :io_pwron_rst_l => [:u_grst_en_window, :rst_l]
  port [:u_grst_en_window, :q] => :grst_en_window

  instance :u_dbginit_en_window, DffrlAsyncNs, SIZE: 1
  port :u_dbginit_en_window_din => [:u_dbginit_en_window, :din]
  port :dram_gclk => [:u_dbginit_en_window, :clk]
  port :io_pwron_rst_l => [:u_dbginit_en_window, :rst_l]
  port [:u_dbginit_en_window, :q] => :dbginit_en_window

  behavior do
    dram_arst_l <= io_pwron_rst_l
    dram_adbginit_l <= io_pwron_rst_l
    force_cken <= (jtag_clsp_force_cken_dram | (~testmode_l))
    ctu_dram02_dram_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_dram02_dram_cken_dg & start_clk_dg))
    ctu_dram13_dram_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_dram13_dram_cken_dg & start_clk_dg))
    ctu_ddr0_dram_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_ddr0_dram_cken_dg & start_clk_dg))
    ctu_ddr1_dram_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_ddr1_dram_cken_dg & start_clk_dg))
    ctu_ddr2_dram_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_ddr2_dram_cken_dg & start_clk_dg))
    ctu_ddr3_dram_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_ddr3_dram_cken_dg & start_clk_dg))
    lcm_cnt_minus_1 <= (lcm_cnt - lit(1, width: 10))
    lcm_cnt_nxt <= mux(cnt_ld, shadreg_div_dmult, mux(reduce_or(lcm_cnt[9..1]), lcm_cnt_minus_1, shadreg_div_dmult))
    lcm_cnt_zero <= (~reduce_or(lcm_cnt[9..1]))
    dram_grst_l_nxt <= mux(((lcm_cnt == lit(2, width: 10)) & grst_en_window), lit(1, width: 1), mux(a_grst_dg, lit(0, width: 1), dram_grst_out_l))
    _dram_dbginit_l_nxt_1 = mux(((lcm_cnt == lit(2, width: 10)) & dbginit_en_window), lit(1, width: 1), dram_gdbginit_out_l)
    dram_dbginit_l_nxt <= mux((a_dbginit_dg | a_grst_dg), lit(0, width: 1), _dram_dbginit_l_nxt_1)
    grst_en_window_nxt <= mux((de_grst_dsync_edge_dg & lcm_cnt_zero), lit(1, width: 1), mux((lcm_cnt_zero & grst_en_window), lit(0, width: 1), grst_en_window))
    dbginit_en_window_nxt <= mux((de_dbginit_dsync_edge_dg & lcm_cnt_zero), lit(1, width: 1), mux((lcm_cnt_zero & dbginit_en_window), lit(0, width: 1), dbginit_en_window))
    u_cnt_ld_din <= lit(0, width: 1)
    u_dram_grst_jl_l_din <= (dram_grst_l_nxt & start_clk_dg)
    u_dram_dbginit_l_din <= (dram_dbginit_l_nxt & start_clk_dg)
    u_grst_en_window_din <= (grst_en_window_nxt & start_clk_dg)
    u_dbginit_en_window_din <= (dbginit_en_window_nxt & start_clk_dg)
  end
end
