# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: swrvr_clib.v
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

# design/sys/iop/common/rtl/swrvr_clib.v:467 (reusable configuration)
class DffrlAsync < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "dffrl_async"
  end

  parameter :SIZE, default: 1

  input :din, width: :SIZE
  input :clk
  input :rst_l
  output :q, width: :SIZE
  input :se
  input :si, width: :SIZE
  output :so, width: :SIZE

  def self.define_logic
    sequential clock: :clk, reset: :rst_l, reset_active_low: true,
               reset_values: { q: 0 } do
      q <= mux(se, si, din)
    end

    behavior do
      so <= q
    end
  end

  define_logic
end
