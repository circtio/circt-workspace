# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_timer.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_timer.v:31 (fixed configuration)
class JbiTimer < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_timer"
  end

  output :busy
  output :error
  input :start
  input :stopnclear
  input :tick
  input :clk
  input :rst_l

  wire :state, width: 2
  wire :next_state, width: 2

  instance :state_reg, DffrlNs236, SIZE: 2
  port :next_state => [:state_reg, :din]
  port :clk => [:state_reg, :clk]
  port :rst_l => [:state_reg, :rst_l]
  port [:state_reg, :q] => :state

  behavior do
    _busy_1 = mux(((cat(state, start, stopnclear, tick) & lit(26, width: 5)) == lit(24, width: 5)), lit(1, width: 1), ((cat(state, start, stopnclear, tick) & lit(26, width: 5)) == lit(26, width: 5)))
    _busy_2 = mux(((cat(state, start, stopnclear, tick) & lit(27, width: 5)) == lit(17, width: 5)), lit(1, width: 1), _busy_1)
    _busy_3 = mux(((cat(state, start, stopnclear, tick) & lit(26, width: 5)) == lit(18, width: 5)), lit(1, width: 1), _busy_2)
    _busy_4 = case_expr((cat(state, start, stopnclear, tick) & lit(27, width: 5)), {
      9 => lit(1, width: 1),
      16 => lit(1, width: 1)
    }, default: _busy_3, width: 1)
    _busy_5 = mux(((cat(state, start, stopnclear, tick) & lit(26, width: 5)) == lit(10, width: 5)), lit(1, width: 1), _busy_4)
    _busy_6 = mux(((cat(state, start, stopnclear, tick) & lit(27, width: 5)) == lit(8, width: 5)), lit(1, width: 1), _busy_5)
    busy <= case_expr((cat(state, start, stopnclear, tick) & lit(28, width: 5)), {
      0 => lit(0, width: 1),
      4 => lit(0, width: 1)
    }, default: _busy_6, width: 1)
    _error_7 = mux(((cat(state, start, stopnclear, tick) & lit(27, width: 5)) == lit(17, width: 5)), lit(0, width: 1), _busy_1)
    _error_8 = mux(((cat(state, start, stopnclear, tick) & lit(26, width: 5)) == lit(18, width: 5)), lit(0, width: 1), _error_7)
    _error_9 = case_expr((cat(state, start, stopnclear, tick) & lit(27, width: 5)), {
      9 => lit(0, width: 1),
      16 => lit(0, width: 1)
    }, default: _error_8, width: 1)
    _error_10 = mux(((cat(state, start, stopnclear, tick) & lit(26, width: 5)) == lit(10, width: 5)), lit(0, width: 1), _error_9)
    _error_11 = mux(((cat(state, start, stopnclear, tick) & lit(27, width: 5)) == lit(8, width: 5)), lit(0, width: 1), _error_10)
    error <= case_expr((cat(state, start, stopnclear, tick) & lit(28, width: 5)), {
      0 => lit(0, width: 1),
      4 => lit(0, width: 1)
    }, default: _error_11, width: 1)
    _next_state_12 = mux(((cat(state, start, stopnclear, tick) & lit(26, width: 5)) == lit(24, width: 5)), lit(3, width: 2), lit(0, width: 2))
    _next_state_13 = mux(((cat(state, start, stopnclear, tick) & lit(27, width: 5)) == lit(17, width: 5)), lit(3, width: 2), _next_state_12)
    _next_state_14 = mux(((cat(state, start, stopnclear, tick) & lit(26, width: 5)) == lit(18, width: 5)), lit(0, width: 2), _next_state_13)
    _next_state_15 = case_expr((cat(state, start, stopnclear, tick) & lit(27, width: 5)), {
      9 => lit(2, width: 2),
      16 => lit(2, width: 2)
    }, default: _next_state_14, width: 2)
    _next_state_16 = mux(((cat(state, start, stopnclear, tick) & lit(26, width: 5)) == lit(10, width: 5)), lit(0, width: 2), _next_state_15)
    _next_state_17 = mux(((cat(state, start, stopnclear, tick) & lit(27, width: 5)) == lit(8, width: 5)), lit(1, width: 2), _next_state_16)
    next_state <= case_expr((cat(state, start, stopnclear, tick) & lit(28, width: 5)), {
      0 => lit(0, width: 2),
      4 => lit(1, width: 2)
    }, default: _next_state_17, width: 2)
  end
end
