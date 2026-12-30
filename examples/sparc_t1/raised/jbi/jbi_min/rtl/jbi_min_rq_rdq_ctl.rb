# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_rq_rdq_ctl.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_rq_rdq_ctl.v:36 (fixed configuration)
class JbiMinRqRdqCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_rq_rdq_ctl"
  end

  output :rdq_full
  output :rdq_wr_en
  output :rdq_rd_en
  output :rdq_waddr, width: 4
  output :rdq_raddr, width: 4
  input :clk
  input :rst_l
  input :cpu_clk
  input :cpu_rst_l
  input :cpu_tx_en
  input :cpu_rx_en
  input :wdq_rdq_push
  input :issue_rdq_pop

  wire :rdq_wptr, width: 5
  wire :rdq_rptr, width: 5
  wire :next_rdq_wptr, width: 5
  wire :next_rdq_rptr, width: 5
  wire :tx_rdq_rptr, width: 5
  wire :j_rdq_rptr, width: 5
  wire :next_j_rdq_empty
  wire :next_free, width: 5
  wire :next_rdq_full
  wire :rdq_wptr_d1, width: 5
  wire :rdq_wptr_d2, width: 5
  wire :c_rdq_wptr, width: 5

  instance :u_dffrle_tx_rdq_rptr, DffrleNs30, SIZE: 5
  port :rdq_rptr => [:u_dffrle_tx_rdq_rptr, :din]
  port :cpu_rst_l => [:u_dffrle_tx_rdq_rptr, :rst_l]
  port :cpu_tx_en => [:u_dffrle_tx_rdq_rptr, :en]
  port :cpu_clk => [:u_dffrle_tx_rdq_rptr, :clk]
  port [:u_dffrle_tx_rdq_rptr, :q] => :tx_rdq_rptr

  instance :u_dffrl_j_rdq_rptr, DffrlNs188, SIZE: 5
  port :tx_rdq_rptr => [:u_dffrl_j_rdq_rptr, :din]
  port :clk => [:u_dffrl_j_rdq_rptr, :clk]
  port :rst_l => [:u_dffrl_j_rdq_rptr, :rst_l]
  port [:u_dffrl_j_rdq_rptr, :q] => :j_rdq_rptr

  instance :u_dffrle_c_rdq_wptr, DffrleNs30, SIZE: 5
  port :rdq_wptr_d2 => [:u_dffrle_c_rdq_wptr, :din]
  port :cpu_rst_l => [:u_dffrle_c_rdq_wptr, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_rdq_wptr, :en]
  port :cpu_clk => [:u_dffrle_c_rdq_wptr, :clk]
  port [:u_dffrle_c_rdq_wptr, :q] => :c_rdq_wptr

  instance :u_dff_rdq_wptr_d1, DffNs45, SIZE: 5
  port :rdq_wptr => [:u_dff_rdq_wptr_d1, :din]
  port :clk => [:u_dff_rdq_wptr_d1, :clk]
  port [:u_dff_rdq_wptr_d1, :q] => :rdq_wptr_d1

  instance :u_dff_rdq_wptr_d2, DffNs45, SIZE: 5
  port :rdq_wptr_d1 => [:u_dff_rdq_wptr_d2, :din]
  port :clk => [:u_dff_rdq_wptr_d2, :clk]
  port [:u_dff_rdq_wptr_d2, :q] => :rdq_wptr_d2

  instance :u_dffrl_rdq_wptr, DffrlNs188, SIZE: 5
  port :next_rdq_wptr => [:u_dffrl_rdq_wptr, :din]
  port :clk => [:u_dffrl_rdq_wptr, :clk]
  port :rst_l => [:u_dffrl_rdq_wptr, :rst_l]
  port [:u_dffrl_rdq_wptr, :q] => :rdq_wptr

  instance :u_dffrl_rdq_full, DffrlNs20, SIZE: 1
  port :next_rdq_full => [:u_dffrl_rdq_full, :din]
  port :clk => [:u_dffrl_rdq_full, :clk]
  port :rst_l => [:u_dffrl_rdq_full, :rst_l]
  port [:u_dffrl_rdq_full, :q] => :rdq_full

  instance :u_dffrl_rdq_rptr, DffrlNs188, SIZE: 5
  port :next_rdq_rptr => [:u_dffrl_rdq_rptr, :din]
  port :cpu_clk => [:u_dffrl_rdq_rptr, :clk]
  port :cpu_rst_l => [:u_dffrl_rdq_rptr, :rst_l]
  port [:u_dffrl_rdq_rptr, :q] => :rdq_rptr

  behavior do
    next_rdq_wptr <= mux(wdq_rdq_push, (rdq_wptr + lit(1, width: 5)).resize(5), rdq_wptr)
    rdq_waddr <= rdq_wptr[3..0]
    rdq_wr_en <= (rst_l & wdq_rdq_push)
    next_rdq_rptr <= mux(issue_rdq_pop, (rdq_rptr + lit(1, width: 5)).resize(5), rdq_rptr)
    rdq_raddr <= next_rdq_rptr[3..0]
    rdq_rd_en <= (next_rdq_rptr != c_rdq_wptr)
    next_j_rdq_empty <= (next_rdq_wptr == j_rdq_rptr)
    next_free <= (j_rdq_rptr - next_rdq_wptr)
    next_rdq_full <= ((next_free[3..0] < lit(5, width: 4)) & (~next_j_rdq_empty))
  end
end
