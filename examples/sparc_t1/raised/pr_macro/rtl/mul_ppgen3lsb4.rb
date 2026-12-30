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

# design/sys/iop/pr_macro/rtl/mul64.v:1737 (fixed configuration)
class MulPpgen3lsb4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mul_ppgen3lsb4"
  end

  output :cout, width: 3
  output :p0_l
  output :p1_l
  output :sum, width: 4
  input :a, width: 4
  input :b0, width: 3
  input :b1, width: 3

  wire :b0n
  wire :b0n_0
  wire :b0n_1
  wire :b1n_0
  wire :b1n_1
  wire :p0_0
  wire :p0_1
  wire :p0_2
  wire :p0_3
  wire :p1_2
  wire :p1_3
  wire :p0_l_0
  wire :p0_l_1
  wire :p0_l_2
  wire :p1_l_2
  wire :sc1_2__sum
  wire :sc1_2__cout
  wire :sc1_3__sum
  wire :sc1_3__cout
  wire :sc1_1__cout
  wire :sc1_1__sum
  wire :p0_3__a
  wire :p1_3__a
  wire :p0_2__a
  wire :p0_1__a
  wire :p0_0__a
  wire :p0_0__pm1_l
  wire :p1_2__a
  wire :p1_2__pm1_l
  wire :sum_0_0

  instance :p0n, MulNegen
  port [:p0n, :n0] => :b0n_0
  port [:p0n, :n1] => :b0n_1
  port :b0 => [:p0n, :b]

  instance :p1n, MulNegen
  port [:p1n, :n0] => :b1n_0
  port [:p1n, :n1] => :b1n_1
  port :b1 => [:p1n, :b]

  instance :sc1_2_, MulCsa32
  port [:sc1_2_, :sum] => :sc1_2__sum
  port [:sc1_2_, :cout] => :sc1_2__cout
  port :p0_2 => [:sc1_2_, :a]
  port :p1_2 => [:sc1_2_, :b]
  port :b1n_0 => [:sc1_2_, :c]

  instance :sc1_3_, MulCsa32
  port [:sc1_3_, :sum] => :sc1_3__sum
  port [:sc1_3_, :cout] => :sc1_3__cout
  port :p0_3 => [:sc1_3_, :a]
  port :p1_3 => [:sc1_3_, :b]
  port :b1n_1 => [:sc1_3_, :c]

  instance :sc1_1_, MulHa
  port [:sc1_1_, :cout] => :sc1_1__cout
  port [:sc1_1_, :sum] => :sc1_1__sum
  port :p0_1 => [:sc1_1_, :a]
  port :b0n => [:sc1_1_, :b]

  instance :p0_3_, MulPpgen
  port [:p0_3_, :p_l] => :p0_l
  port [:p0_3_, :z] => :p0_3
  port :p0_3__a => [:p0_3_, :a]
  port :b0 => [:p0_3_, :b]
  port :p0_l_2 => [:p0_3_, :pm1_l]

  instance :p1_3_, MulPpgen
  port [:p1_3_, :p_l] => :p1_l
  port [:p1_3_, :z] => :p1_3
  port :p1_3__a => [:p1_3_, :a]
  port :b1 => [:p1_3_, :b]
  port :p1_l_2 => [:p1_3_, :pm1_l]

  instance :p0_2_, MulPpgen
  port [:p0_2_, :p_l] => :p0_l_2
  port [:p0_2_, :z] => :p0_2
  port :p0_2__a => [:p0_2_, :a]
  port :b0 => [:p0_2_, :b]
  port :p0_l_1 => [:p0_2_, :pm1_l]

  instance :p0_1_, MulPpgen
  port [:p0_1_, :p_l] => :p0_l_1
  port [:p0_1_, :z] => :p0_1
  port :p0_1__a => [:p0_1_, :a]
  port :b0 => [:p0_1_, :b]
  port :p0_l_0 => [:p0_1_, :pm1_l]

  instance :p0_0_, MulPpgen
  port [:p0_0_, :p_l] => :p0_l_0
  port [:p0_0_, :z] => :p0_0
  port :p0_0__a => [:p0_0_, :a]
  port :b0 => [:p0_0_, :b]
  port :p0_0__pm1_l => [:p0_0_, :pm1_l]

  instance :p1_2_, MulPpgen
  port [:p1_2_, :p_l] => :p1_l_2
  port [:p1_2_, :z] => :p1_2
  port :p1_2__a => [:p1_2_, :a]
  port :b1 => [:p1_2_, :b]
  port :p1_2__pm1_l => [:p1_2_, :pm1_l]

  behavior do
    b0n <= (b0n_1 | (b0n_0 & p0_0))
    p0_3__a <= a[3]
    p1_3__a <= a[1]
    p0_2__a <= a[2]
    p0_1__a <= a[1]
    p0_0__a <= a[0]
    p0_0__pm1_l <= lit(1, width: 1)
    p1_2__a <= a[0]
    p1_2__pm1_l <= lit(1, width: 1)
    sum_0_0 <= (b0n_0 ^ p0_0)
    sum <= cat(sc1_3__sum, sc1_2__sum, sc1_1__sum, sum_0_0)
    cout <= cat(sc1_3__cout, sc1_2__cout, sc1_1__cout)
  end
end
