# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_thrfsm.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_thrfsm.v:31 (fixed configuration)
class SparcIfuThrfsm < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_thrfsm"
  end

  output :so
  output :thr_state, width: 5
  input :completion
  input :schedule
  input :spec_ld
  input :ldhit
  input :stall
  input :int_activate
  input :start_thread
  input :thaw_thread
  input :nuke_thread
  input :rst_thread
  input :switch_out
  input :halt_thread
  input :sw_cond
  input :clk
  input :se
  input :si
  input :reset

  wire :next_state, width: 5
  wire :tcr_si, width: 5

  instance :tcr, DffrS442, SIZE: 5
  port :next_state => [:tcr, :din]
  port :clk => [:tcr, :clk]
  port :reset => [:tcr, :rst]
  port [:tcr, :q] => :thr_state
  port :se => [:tcr, :se]
  port :tcr_si => [:tcr, :si]

  behavior do
    _next_state_1 = mux((rst_thread | thaw_thread), lit(1, width: 5), mux(start_thread, lit(25, width: 5), thr_state))
    _next_state_2 = mux((rst_thread | thaw_thread), lit(1, width: 5), mux((int_activate | start_thread), lit(25, width: 5), thr_state))
    _next_state_3 = mux(spec_ld, lit(19, width: 5), mux((completion & (~halt_thread)), lit(25, width: 5), thr_state))
    _next_state_4 = mux(nuke_thread, lit(0, width: 5), mux(halt_thread, lit(2, width: 5), mux(stall, lit(1, width: 5), _next_state_3)))
    _next_state_5 = mux((schedule & (~ldhit)), lit(7, width: 5), mux((schedule & ldhit), lit(5, width: 5), mux(ldhit, lit(25, width: 5), thr_state)))
    _next_state_6 = mux((ldhit & (~switch_out)), lit(5, width: 5), mux(((~ldhit) & switch_out), lit(19, width: 5), thr_state))
    _next_state_7 = mux((stall | sw_cond), lit(1, width: 5), mux((ldhit & switch_out), lit(25, width: 5), _next_state_6))
    next_state <= case_expr(thr_state, {
      0 => _next_state_1,
      2 => mux(nuke_thread, lit(0, width: 5), _next_state_2),
      25 => mux(stall, lit(1, width: 5), mux(schedule, lit(5, width: 5), thr_state)),
      5 => mux((stall | sw_cond), lit(1, width: 5), mux(switch_out, lit(25, width: 5), thr_state)),
      1 => _next_state_4,
      19 => mux(stall, lit(1, width: 5), _next_state_5),
      7 => _next_state_7
    }, default: mux(rst_thread, lit(1, width: 5), mux(nuke_thread, lit(0, width: 5), thr_state)), width: 5)
    tcr_si <= lit(0, width: 5)
    so <= lit(0, width: 1)
  end
end
