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

# design/sys/iop/pr_macro/rtl/mul64.v:1776 (fixed configuration)
class MulPpgen3sign < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mul_ppgen3sign"
  end

  output :cout, width: 5
  output :sum, width: 6
  input :am1
  input :am2
  input :am3
  input :am4
  input :b0, width: 3
  input :b1, width: 3
  input :b2, width: 3
  input :bot
  input :head
  input :p0m1_l
  input :p1m1_l
  input :p2m1_l

  wire :net37
  wire :net42
  wire :net075
  wire :net088
  wire :net0117
  wire :net47
  wire :net073
  wire :net38
  wire :net0118
  wire :net078
  wire :net8
  wire :net15
  wire :net43
  wire :net48
  wire :net35
  wire :p2_l_67
  wire :p2_l_66
  wire :p2_l_65
  wire :p2_l_64
  wire :p1_l_65
  wire :p1_l_64
  wire :sc1_68__cout
  wire :sc1_68__sum
  wire :sc1_68__a
  wire :sc1_67__sum
  wire :sc1_67__cout
  wire :sc1_66__sum
  wire :sc1_66__cout
  wire :sc1_65__sum
  wire :sc1_65__cout
  wire :sc1_64__sum
  wire :sc1_64__cout
  wire :sum_5_5

  instance :p0_64_, MulPpgensign
  port [:p0_64_, :p_l] => :net088
  port [:p0_64_, :z] => :net47
  port :b0 => [:p0_64_, :b]
  port :p0m1_l => [:p0_64_, :pm1_l]

  instance :p2_68_, MulPpgensign
  port [:p2_68_, :p_l] => :net075
  port [:p2_68_, :z] => :net073
  port :b2 => [:p2_68_, :b]
  port :p2_l_67 => [:p2_68_, :pm1_l]

  instance :p1_66_, MulPpgensign
  port [:p1_66_, :p_l] => :net0118
  port [:p1_66_, :z] => :net38
  port :b1 => [:p1_66_, :b]
  port :p1_l_65 => [:p1_66_, :pm1_l]

  instance :sc1_68_, MulHa
  port [:sc1_68_, :cout] => :sc1_68__cout
  port [:sc1_68_, :sum] => :sc1_68__sum
  port :sc1_68__a => [:sc1_68_, :a]
  port :net073 => [:sc1_68_, :b]

  instance :p2_67_, MulPpgen
  port [:p2_67_, :p_l] => :p2_l_67
  port [:p2_67_, :z] => :net078
  port :am1 => [:p2_67_, :a]
  port :b2 => [:p2_67_, :b]
  port :p2_l_66 => [:p2_67_, :pm1_l]

  instance :p2_66_, MulPpgen
  port [:p2_66_, :p_l] => :p2_l_66
  port [:p2_66_, :z] => :net8
  port :am2 => [:p2_66_, :a]
  port :b2 => [:p2_66_, :b]
  port :p2_l_65 => [:p2_66_, :pm1_l]

  instance :p2_65_, MulPpgen
  port [:p2_65_, :p_l] => :p2_l_65
  port [:p2_65_, :z] => :net15
  port :am3 => [:p2_65_, :a]
  port :b2 => [:p2_65_, :b]
  port :p2_l_64 => [:p2_65_, :pm1_l]

  instance :p1_65_, MulPpgen
  port [:p1_65_, :p_l] => :p1_l_65
  port [:p1_65_, :z] => :net43
  port :am1 => [:p1_65_, :a]
  port :b1 => [:p1_65_, :b]
  port :p1_l_64 => [:p1_65_, :pm1_l]

  instance :p1_64_, MulPpgen
  port [:p1_64_, :p_l] => :p1_l_64
  port [:p1_64_, :z] => :net48
  port :am2 => [:p1_64_, :a]
  port :b1 => [:p1_64_, :b]
  port :p1m1_l => [:p1_64_, :pm1_l]

  instance :p2_64_, MulPpgen
  port [:p2_64_, :p_l] => :p2_l_64
  port [:p2_64_, :z] => :net35
  port :am4 => [:p2_64_, :a]
  port :b2 => [:p2_64_, :b]
  port :p2m1_l => [:p2_64_, :pm1_l]

  instance :sc1_67_, MulCsa32
  port [:sc1_67_, :sum] => :sc1_67__sum
  port [:sc1_67_, :cout] => :sc1_67__cout
  port :net0118 => [:sc1_67_, :a]
  port :net0117 => [:sc1_67_, :b]
  port :net078 => [:sc1_67_, :c]

  instance :sc1_66_, MulCsa32
  port [:sc1_66_, :sum] => :sc1_66__sum
  port [:sc1_66_, :cout] => :sc1_66__cout
  port :net38 => [:sc1_66_, :a]
  port :net37 => [:sc1_66_, :b]
  port :net8 => [:sc1_66_, :c]

  instance :sc1_65_, MulCsa32
  port [:sc1_65_, :sum] => :sc1_65__sum
  port [:sc1_65_, :cout] => :sc1_65__cout
  port :net43 => [:sc1_65_, :a]
  port :net42 => [:sc1_65_, :b]
  port :net15 => [:sc1_65_, :c]

  instance :sc1_64_, MulCsa32
  port [:sc1_64_, :sum] => :sc1_64__sum
  port [:sc1_64_, :cout] => :sc1_64__cout
  port :net48 => [:sc1_64_, :a]
  port :net47 => [:sc1_64_, :b]
  port :net35 => [:sc1_64_, :c]

  behavior do
    net0117 <= (head & net088)
    net37 <= (~net0117)
    net42 <= (head ^ net088)
    sc1_68__a <= lit(1, width: 1)
    sum_5_5 <= (bot & net075)
    sum <= cat(sum_5_5, sc1_68__sum, sc1_67__sum, sc1_66__sum, sc1_65__sum, sc1_64__sum)
    cout <= cat(sc1_68__cout, sc1_67__cout, sc1_66__cout, sc1_65__cout, sc1_64__cout)
  end
end
