# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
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

# T1-common/common/swrvr_clib.v:329 (reusable configuration)
class DffrleS < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "dffrle_s"
  end

  parameter :SIZE, default: 41

  input :din, width: :SIZE
  input :rst_l
  input :en
  input :clk
  output :q, width: :SIZE
  input :se
  input :si, width: :SIZE
  output :so, width: :SIZE

  def self.define_logic
    sequential clock: :clk do
      q <= mux(rst_l, mux(en, din, q), lit(0, width: param(:SIZE)))
    end

    behavior do
      so <= lit(0, width: param(:SIZE))
    end
  end

  define_logic
end
