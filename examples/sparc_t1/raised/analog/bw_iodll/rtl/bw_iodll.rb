# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_iodll.v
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

# design/sys/iop/analog/bw_iodll/rtl/bw_iodll.v:28 (fixed configuration)
class BwIodll < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_iodll"
  end

  input :bypass_data, width: 5
  input :ddr_clk_in
  input :ddr_testmode_l
  input :delay_ctrl, width: 3
  input :io_dll_bypass_l
  input :io_dll_reset_l
  input :se
  input :si
  output :iodll_lock
  output :lpf_out, width: 5
  output :overflow
  output :so
  output :strobe

  behavior do
    lpf_out <= mux((io_dll_bypass_l == lit(0, width: 1)), bypass_data, lit(0, width: 5))
    iodll_lock <= lit(0, width: 1)
    overflow <= lit(0, width: 1)
    so <= lit(0, width: 1)
    strobe <= lit(0, width: 1)
  end
end
