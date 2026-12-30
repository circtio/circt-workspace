# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_dcache_lfsr.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_dcache_lfsr.v:27 (fixed configuration)
class LsuDcacheLfsr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dcache_lfsr"
  end

  output :out, width: 2
  input :advance
  input :clk
  input :se
  input :si
  input :so
  input :reset

  wire :q_next, width: 5
  wire :q, width: 5
  wire :lfsr_reg_si, width: 5

  instance :lfsr_reg, DffS101, SIZE: 5
  port :q_next => [:lfsr_reg, :din]
  port :clk => [:lfsr_reg, :clk]
  port [:lfsr_reg, :q] => :q
  port :se => [:lfsr_reg, :se]
  port :lfsr_reg_si => [:lfsr_reg, :si]

  behavior do
    _q_next_1 = cat(
      cat(lit(0, width: 3), q[0], lit(0, width: 1))[4..3], q[1],
      cat(lit(0, width: 3), q[0], lit(0, width: 1))[1..0]
    )
    _q_next_2 = mux(advance, cat(cat(q[3], cat(_q_next_1[4], q[2], _q_next_1[2..0])[3..0])[4..1], (q[1] ^ q[4])), q)
    q_next <= mux(reset, lit(31, width: 5), _q_next_2)
    out <= cat(q[0], q[2])
    lfsr_reg_si <= lit(0, width: 5)
  end
end
