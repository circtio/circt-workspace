# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_dbg_ctl_qctl.v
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

# design/sys/iop/jbi/jbi_dbg/rtl/jbi_dbg_ctl_qctl.v:37 (fixed configuration)
class JbiDbgCtlQctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_dbg_ctl_qctl"
  end

  output :prev_overflow
  output :empty
  output :full
  output :level, width: 6
  output :waddr, width: 5
  output :raddr, width: 5
  input :clk
  input :rst_l
  input :pop
  input :push
  input :overflow

  wire :rptr, width: 6
  wire :wptr, width: 6
  wire :next_rptr, width: 6
  wire :next_wptr, width: 6
  wire :next_prev_overflow
  wire :next_level, width: 6
  wire :prev_overflow_rst_l
  wire :popq
  wire :wptr_d1, width: 6

  instance :u_dff_wptr_d1, DffNs41, SIZE: 6
  port :wptr => [:u_dff_wptr_d1, :din]
  port :clk => [:u_dff_wptr_d1, :clk]
  port [:u_dff_wptr_d1, :q] => :wptr_d1

  instance :u_dffrl_rptr, DffrlNs234, SIZE: 6
  port :next_rptr => [:u_dffrl_rptr, :din]
  port :clk => [:u_dffrl_rptr, :clk]
  port :rst_l => [:u_dffrl_rptr, :rst_l]
  port [:u_dffrl_rptr, :q] => :rptr

  instance :u_dffrl_wptr, DffrlNs234, SIZE: 6
  port :next_wptr => [:u_dffrl_wptr, :din]
  port :clk => [:u_dffrl_wptr, :clk]
  port :rst_l => [:u_dffrl_wptr, :rst_l]
  port [:u_dffrl_wptr, :q] => :wptr

  instance :u_dffrl_level, DffrlNs234, SIZE: 6
  port :next_level => [:u_dffrl_level, :din]
  port :clk => [:u_dffrl_level, :clk]
  port :rst_l => [:u_dffrl_level, :rst_l]
  port [:u_dffrl_level, :q] => :level

  instance :u_dffrl_prev_overflow, DffrlNs20, SIZE: 1
  port :next_prev_overflow => [:u_dffrl_prev_overflow, :din]
  port :clk => [:u_dffrl_prev_overflow, :clk]
  port :prev_overflow_rst_l => [:u_dffrl_prev_overflow, :rst_l]
  port [:u_dffrl_prev_overflow, :q] => :prev_overflow

  behavior do
    prev_overflow_rst_l <= (rst_l & (~push))
    next_prev_overflow <= (prev_overflow | overflow)
    next_wptr <= mux(push, (wptr + lit(1, width: 6)).resize(6), wptr)
    empty <= (rptr == wptr_d1)
    full <= ((wptr[5] != rptr[5]) & (wptr[4..0] == rptr[4..0]))
    waddr <= wptr[4..0]
    popq <= (pop & (~empty))
    next_rptr <= mux(popq, (rptr + lit(1, width: 6)).resize(6), rptr)
    raddr <= next_rptr[4..0]
    _next_level_1 = case_expr(cat(push, popq), {
      1 => (level - lit(1, width: 6)),
      2 => (level + lit(1, width: 6)).resize(6)
    }, default: lit(0, width: 6), width: 6)
    next_level <= mux(((cat(push, popq) == lit(0, width: 2)) | (cat(push, popq) == lit(3, width: 2))), level, _next_level_1)
  end
end
