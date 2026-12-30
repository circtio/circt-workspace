# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn_nstep_cnt.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn_nstep_cnt.v:29 (fixed configuration)
class CtuClspClkgnNstepCnt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn_nstep_cnt"
  end

  output :nstep_sel
  input :io_pwron_rst_l
  input :clk
  input :jtag_clock_dr
  input :jtag_nstep_count, width: 4
  input :jtag_nstep_domain
  input :jtag_nstep_vld
  input :capture_l
  input :testmode_l
  input :start_clk_early_jl
  input :shadreg_div_mult, width: 14
  input :force_cken

  wire :cnt_ld_sync
  wire :cnt_ld_sync_dly_l
  wire :cnt_ld_1sht
  wire :nstep_init_cnt_nxt, width: 4
  wire :nstep_init_cnt, width: 4
  wire :nstep_cnt_nxt, width: 4
  wire :nstep_cnt, width: 4
  wire :nstep_cnt_minus_1, width: 4
  wire :trigger_sync
  wire :nstep_start
  wire :nstep_start_1sht
  wire :nstep_start_1sht_dly
  wire :nstep_start_dly
  wire :nstep_start_dly1
  wire :nstep_start_nxt
  wire :nstep_en_nxt
  wire :nstep_active
  wire :coin_edge_nxt
  wire :nstep_sel_pre
  wire :cnt_ld
  wire :cnt_ld_nxt
  wire :lcm_cnt_minus_1, width: 14
  wire :lcm_cnt_nxt, width: 14
  wire :lcm_cnt, width: 14
  wire :coin_edge
  wire :force_cken_l
  wire :u_nstep_active_nsr_din
  wire :u_cnt_ld_sync_nsr_din

  instance :u_nstep_active_nsr, DffrlAsyncNs, SIZE: 1
  port :u_nstep_active_nsr_din => [:u_nstep_active_nsr, :din]
  port :jtag_clock_dr => [:u_nstep_active_nsr, :clk]
  port :io_pwron_rst_l => [:u_nstep_active_nsr, :rst_l]
  port [:u_nstep_active_nsr, :q] => :nstep_active

  instance :u_jtag_nstep_vld_nsr, CtuSynchronizer177
  port [:u_jtag_nstep_vld_nsr, :syncdata] => :cnt_ld_sync
  port :clk => [:u_jtag_nstep_vld_nsr, :clk]
  port :jtag_nstep_vld => [:u_jtag_nstep_vld_nsr, :presyncdata]

  instance :u_jtag_trigger_nsr, CtuSynchronizer177
  port [:u_jtag_trigger_nsr, :syncdata] => :trigger_sync
  port :clk => [:u_jtag_trigger_nsr, :clk]
  port :nstep_active => [:u_jtag_trigger_nsr, :presyncdata]

  instance :u_nstep_start_nsr, DffrlAsyncNs, SIZE: 1
  port :nstep_start_nxt => [:u_nstep_start_nsr, :din]
  port :clk => [:u_nstep_start_nsr, :clk]
  port :io_pwron_rst_l => [:u_nstep_start_nsr, :rst_l]
  port [:u_nstep_start_nsr, :q] => :nstep_start

  instance :u_nstep_start_dly_nsr, DffNs, SIZE: 1
  port :nstep_start => [:u_nstep_start_dly_nsr, :din]
  port :clk => [:u_nstep_start_dly_nsr, :clk]
  port [:u_nstep_start_dly_nsr, :q] => :nstep_start_dly

  instance :u_nstep_start_dly1_nsr, DffNs, SIZE: 1
  port :nstep_start_dly => [:u_nstep_start_dly1_nsr, :din]
  port :clk => [:u_nstep_start_dly1_nsr, :clk]
  port [:u_nstep_start_dly1_nsr, :q] => :nstep_start_dly1

  instance :u_cnt_ld_sync_nsr, DffNs, SIZE: 1
  port :u_cnt_ld_sync_nsr_din => [:u_cnt_ld_sync_nsr, :din]
  port :clk => [:u_cnt_ld_sync_nsr, :clk]
  port [:u_cnt_ld_sync_nsr, :q] => :cnt_ld_sync_dly_l

  instance :u_nstep_init_cnt_nsr, DffrlAsyncNs182, SIZE: 4
  port :nstep_init_cnt_nxt => [:u_nstep_init_cnt_nsr, :din]
  port :clk => [:u_nstep_init_cnt_nsr, :clk]
  port :io_pwron_rst_l => [:u_nstep_init_cnt_nsr, :rst_l]
  port [:u_nstep_init_cnt_nsr, :q] => :nstep_init_cnt

  instance :u_nstep_en_nsr, DffrlAsyncNs, SIZE: 1
  port :nstep_en_nxt => [:u_nstep_en_nsr, :din]
  port :clk => [:u_nstep_en_nsr, :clk]
  port :io_pwron_rst_l => [:u_nstep_en_nsr, :rst_l]
  port [:u_nstep_en_nsr, :q] => :nstep_sel_pre

  instance :u_force_cken_l, CtuInv
  port [:u_force_cken_l, :z] => :force_cken_l
  port :force_cken => [:u_force_cken_l, :a]

  instance :u_nstep_sel, CtuAnd3
  port [:u_nstep_sel, :z] => :nstep_sel
  port :nstep_sel_pre => [:u_nstep_sel, :a]
  port :force_cken_l => [:u_nstep_sel, :b]
  port :testmode_l => [:u_nstep_sel, :c]

  instance :u_nstep_cnt_nsr, DffrlAsyncNs182, SIZE: 4
  port :nstep_cnt_nxt => [:u_nstep_cnt_nsr, :din]
  port :clk => [:u_nstep_cnt_nsr, :clk]
  port :io_pwron_rst_l => [:u_nstep_cnt_nsr, :rst_l]
  port [:u_nstep_cnt_nsr, :q] => :nstep_cnt

  instance :u_cnt_ld_nsr, DffslAsyncNs169, SIZE: 1
  port :cnt_ld_nxt => [:u_cnt_ld_nsr, :din]
  port :clk => [:u_cnt_ld_nsr, :clk]
  port :start_clk_early_jl => [:u_cnt_ld_nsr, :set_l]
  port [:u_cnt_ld_nsr, :q] => :cnt_ld

  instance :u_lcm_ff_nsr, DffrlAsyncNs439, SIZE: 14
  port :lcm_cnt_nxt => [:u_lcm_ff_nsr, :din]
  port :clk => [:u_lcm_ff_nsr, :clk]
  port :start_clk_early_jl => [:u_lcm_ff_nsr, :rst_l]
  port [:u_lcm_ff_nsr, :q] => :lcm_cnt

  instance :u_start_clk_edge_nsr, DffNs, SIZE: 1
  port :coin_edge_nxt => [:u_start_clk_edge_nsr, :din]
  port :clk => [:u_start_clk_edge_nsr, :clk]
  port [:u_start_clk_edge_nsr, :q] => :coin_edge

  behavior do
    nstep_start_nxt <= mux(coin_edge, trigger_sync, nstep_start)
    nstep_start_1sht <= (nstep_start & (~nstep_start_dly))
    nstep_start_1sht_dly <= (nstep_start_dly & (~nstep_start_dly1))
    cnt_ld_1sht <= (cnt_ld_sync & cnt_ld_sync_dly_l)
    nstep_init_cnt_nxt <= mux((cnt_ld_1sht & jtag_nstep_domain), jtag_nstep_count, nstep_init_cnt)
    nstep_en_nxt <= ((((nstep_init_cnt == lit(1, width: 4)) & nstep_start_1sht_dly) | reduce_or(nstep_cnt[3..1])) | reduce_and(nstep_init_cnt))
    nstep_cnt_minus_1 <= (nstep_cnt - lit(1, width: 4))
    nstep_cnt_nxt <= mux(nstep_start_1sht, nstep_init_cnt, mux((nstep_sel & reduce_or(nstep_init_cnt)), nstep_cnt_minus_1, nstep_cnt))
    cnt_ld_nxt <= mux(cnt_ld, lit(0, width: 1), cnt_ld)
    lcm_cnt_minus_1 <= (lcm_cnt - lit(1, width: 14))
    lcm_cnt_nxt <= mux(cnt_ld, shadreg_div_mult, mux(reduce_or(lcm_cnt[13..1]), lcm_cnt_minus_1, shadreg_div_mult))
    coin_edge_nxt <= (lcm_cnt == lit(3, width: 14))
    u_nstep_active_nsr_din <= (~capture_l)
    u_cnt_ld_sync_nsr_din <= (~cnt_ld_sync)
  end
end
