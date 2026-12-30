# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: mul64.v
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

# design/sys/iop/pr_macro/rtl/mul64.v:1827 (fixed configuration)
class MulPpgen3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mul_ppgen3"
  end

  output :cout
  output :p0_l
  output :p1_l
  output :p2_l
  output :sum
  input :am2
  input :am4
  input :a
  input :b0, width: 3
  input :b1, width: 3
  input :b2, width: 3
  input :p0m1_l
  input :p1m1_l
  input :p2m1_l

  wire :net046
  wire :net32
  wire :net043

  instance :sc1, MulCsa32
  port [:sc1, :sum] => :sum
  port [:sc1, :cout] => :cout
  port :net046 => [:sc1, :a]
  port :net32 => [:sc1, :b]
  port :net043 => [:sc1, :c]

  instance :p2, MulPpgen
  port [:p2, :p_l] => :p2_l
  port [:p2, :z] => :net043
  port :am4 => [:p2, :a]
  port :b2 => [:p2, :b]
  port :p2m1_l => [:p2, :pm1_l]

  instance :p1, MulPpgen
  port [:p1, :p_l] => :p1_l
  port [:p1, :z] => :net046
  port :am2 => [:p1, :a]
  port :b1 => [:p1, :b]
  port :p1m1_l => [:p1, :pm1_l]

  instance :p0, MulPpgen
  port [:p0, :p_l] => :p0_l
  port [:p0, :z] => :net32
  port :a => [:p0, :a]
  port :b0 => [:p0, :b]
  port :p0m1_l => [:p0, :pm1_l]
end
