# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_ecg_dp.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/tlu/rtl/tlu_ecg_dp.v:35 (fixed configuration)
class TluEcgDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_ecg_dp"
  end

  input :data_in, width: 68
  output :ecc_out, width: 8

  wire :d, width: 68
  wire :check0_bus, width: 37
  wire :check0_4
  wire :check0_3
  wire :check0_2
  wire :check0_1
  wire :check0_0
  wire :c0
  wire :check1_bus, width: 37
  wire :check1_4
  wire :check1_3
  wire :check1_2
  wire :check1_1
  wire :check1_0
  wire :c1
  wire :check2_bus, width: 35
  wire :check2_3
  wire :check2_2
  wire :check2_1
  wire :check2_0
  wire :c2
  wire :check3_bus, width: 35
  wire :check3_3
  wire :check3_2
  wire :check3_1
  wire :check3_0
  wire :c3
  wire :check4_bus, width: 31
  wire :c4
  wire :check5_bus, width: 31
  wire :c5
  wire :check6_bus, width: 11
  wire :c6
  wire :check7_bus, width: 37
  wire :check7_4
  wire :check7_3
  wire :check7_2
  wire :check7_1
  wire :check7_0
  wire :c7
  wire :vss
  wire :vdd
  wire :check0_4_pty_din, width: 4
  wire :check0_3_pty_din, width: 8
  wire :check0_2_pty_din, width: 8
  wire :check0_1_pty_din, width: 8
  wire :check0_0_pty_din, width: 8
  wire :check0_pty_din, width: 8
  wire :check1_4_pty_din, width: 4
  wire :check1_3_pty_din, width: 8
  wire :check1_2_pty_din, width: 8
  wire :check1_1_pty_din, width: 8
  wire :check1_0_pty_din, width: 8
  wire :check1_pty_din, width: 8
  wire :check2_3_pty_din, width: 8
  wire :check2_2_pty_din, width: 8
  wire :check2_1_pty_din, width: 8
  wire :check2_0_pty_din, width: 8
  wire :check2_pty_din, width: 8
  wire :check3_3_pty_din, width: 8
  wire :check3_2_pty_din, width: 8
  wire :check3_1_pty_din, width: 8
  wire :check3_0_pty_din, width: 8
  wire :check3_pty_din, width: 8
  wire :check4_pty_din, width: 32
  wire :check5_pty_din, width: 32
  wire :check6_pty_din, width: 16
  wire :check7_4_pty_din, width: 4
  wire :check7_3_pty_din, width: 8
  wire :check7_2_pty_din, width: 8
  wire :check7_1_pty_din, width: 8
  wire :check7_0_pty_din, width: 8
  wire :check7_pty_din, width: 8

  instance :check0_4_pty, TluEcgDpPrtyMacroWidth4
  port :check0_4_pty_din => [:check0_4_pty, :din]
  port [:check0_4_pty, :dout] => :check0_4

  instance :check0_3_pty, TluEcgDpPrtyMacroWidth8
  port :check0_3_pty_din => [:check0_3_pty, :din]
  port [:check0_3_pty, :dout] => :check0_3

  instance :check0_2_pty, TluEcgDpPrtyMacroWidth8
  port :check0_2_pty_din => [:check0_2_pty, :din]
  port [:check0_2_pty, :dout] => :check0_2

  instance :check0_1_pty, TluEcgDpPrtyMacroWidth8
  port :check0_1_pty_din => [:check0_1_pty, :din]
  port [:check0_1_pty, :dout] => :check0_1

  instance :check0_0_pty, TluEcgDpPrtyMacroWidth8
  port :check0_0_pty_din => [:check0_0_pty, :din]
  port [:check0_0_pty, :dout] => :check0_0

  instance :check0_pty, TluEcgDpPrtyMacroWidth8
  port :check0_pty_din => [:check0_pty, :din]
  port [:check0_pty, :dout] => :c0

  instance :check1_4_pty, TluEcgDpPrtyMacroWidth4
  port :check1_4_pty_din => [:check1_4_pty, :din]
  port [:check1_4_pty, :dout] => :check1_4

  instance :check1_3_pty, TluEcgDpPrtyMacroWidth8
  port :check1_3_pty_din => [:check1_3_pty, :din]
  port [:check1_3_pty, :dout] => :check1_3

  instance :check1_2_pty, TluEcgDpPrtyMacroWidth8
  port :check1_2_pty_din => [:check1_2_pty, :din]
  port [:check1_2_pty, :dout] => :check1_2

  instance :check1_1_pty, TluEcgDpPrtyMacroWidth8
  port :check1_1_pty_din => [:check1_1_pty, :din]
  port [:check1_1_pty, :dout] => :check1_1

  instance :check1_0_pty, TluEcgDpPrtyMacroWidth8
  port :check1_0_pty_din => [:check1_0_pty, :din]
  port [:check1_0_pty, :dout] => :check1_0

  instance :check1_pty, TluEcgDpPrtyMacroWidth8
  port :check1_pty_din => [:check1_pty, :din]
  port [:check1_pty, :dout] => :c1

  instance :check2_3_pty, TluEcgDpPrtyMacroWidth8
  port :check2_3_pty_din => [:check2_3_pty, :din]
  port [:check2_3_pty, :dout] => :check2_3

  instance :check2_2_pty, TluEcgDpPrtyMacroWidth8
  port :check2_2_pty_din => [:check2_2_pty, :din]
  port [:check2_2_pty, :dout] => :check2_2

  instance :check2_1_pty, TluEcgDpPrtyMacroWidth8
  port :check2_1_pty_din => [:check2_1_pty, :din]
  port [:check2_1_pty, :dout] => :check2_1

  instance :check2_0_pty, TluEcgDpPrtyMacroWidth8
  port :check2_0_pty_din => [:check2_0_pty, :din]
  port [:check2_0_pty, :dout] => :check2_0

  instance :check2_pty, TluEcgDpPrtyMacroWidth8
  port :check2_pty_din => [:check2_pty, :din]
  port [:check2_pty, :dout] => :c2

  instance :check3_3_pty, TluEcgDpPrtyMacroWidth8
  port :check3_3_pty_din => [:check3_3_pty, :din]
  port [:check3_3_pty, :dout] => :check3_3

  instance :check3_2_pty, TluEcgDpPrtyMacroWidth8
  port :check3_2_pty_din => [:check3_2_pty, :din]
  port [:check3_2_pty, :dout] => :check3_2

  instance :check3_1_pty, TluEcgDpPrtyMacroWidth8
  port :check3_1_pty_din => [:check3_1_pty, :din]
  port [:check3_1_pty, :dout] => :check3_1

  instance :check3_0_pty, TluEcgDpPrtyMacroWidth8
  port :check3_0_pty_din => [:check3_0_pty, :din]
  port [:check3_0_pty, :dout] => :check3_0

  instance :check3_pty, TluEcgDpPrtyMacroWidth8
  port :check3_pty_din => [:check3_pty, :din]
  port [:check3_pty, :dout] => :c3

  instance :check4_pty, TluEcgDpPrtyMacroWidth32
  port :check4_pty_din => [:check4_pty, :din]
  port [:check4_pty, :dout] => :c4

  instance :check5_pty, TluEcgDpPrtyMacroWidth32
  port :check5_pty_din => [:check5_pty, :din]
  port [:check5_pty, :dout] => :c5

  instance :check6_pty, TluEcgDpPrtyMacroWidth16
  port :check6_pty_din => [:check6_pty, :din]
  port [:check6_pty, :dout] => :c6

  instance :check7_4_pty, TluEcgDpPrtyMacroWidth4
  port :check7_4_pty_din => [:check7_4_pty, :din]
  port [:check7_4_pty, :dout] => :check7_4

  instance :check7_3_pty, TluEcgDpPrtyMacroWidth8
  port :check7_3_pty_din => [:check7_3_pty, :din]
  port [:check7_3_pty, :dout] => :check7_3

  instance :check7_2_pty, TluEcgDpPrtyMacroWidth8
  port :check7_2_pty_din => [:check7_2_pty, :din]
  port [:check7_2_pty, :dout] => :check7_2

  instance :check7_1_pty, TluEcgDpPrtyMacroWidth8
  port :check7_1_pty_din => [:check7_1_pty, :din]
  port [:check7_1_pty, :dout] => :check7_1

  instance :check7_0_pty, TluEcgDpPrtyMacroWidth8
  port :check7_0_pty_din => [:check7_0_pty, :din]
  port [:check7_0_pty, :dout] => :check7_0

  instance :check7_pty, TluEcgDpPrtyMacroWidth8
  port :check7_pty_din => [:check7_pty, :din]
  port [:check7_pty, :dout] => :c7

  behavior do
    d <= data_in
    check0_bus <= cat(
      d[67], d[65], d[63], d[61], d[59], d[57], d[56], d[54], d[52], d[50], d[48], d[46], d[44],
      d[42], d[40], d[38], d[36], d[34], d[32], d[30], d[28], d[26], d[25], d[23], d[21], d[19],
      d[17], d[15], d[13], d[11], d[10], d[8], d[6], d[4], d[3], d[1], d[0]
    )
    check1_bus <= cat(
      d[67..66], d[63..62], d[59..58], d[56..55], d[52..51], d[48..47], d[44..43], d[40..39],
      d[36..35], d[32..31], d[28..27], d[25..24], d[21..20], d[17..16], d[13..12], d[10..9], d[6..5],
      d[3..2], d[0]
    )
    check2_bus <= cat(
      d[63..60], d[56..53], d[48..45], d[40..37], d[32..29], d[25..22], d[17..14], d[10..7], d[3..1]
    )
    check3_bus <= cat(d[67..64], d[56..49], d[40..33], d[25..18], d[10..4])
    check4_bus <= cat(d[56..41], d[25..11])
    check5_bus <= d[56..26]
    check6_bus <= d[67..57]
    check7_bus <= cat(
      d[67], d[64], d[63], d[60], d[58], d[57], d[56], d[53], d[51], d[50], d[47], d[46], d[44],
      d[41], d[39], d[38], d[36], d[33], d[32], d[29], d[27], d[26], d[24], d[23], d[21], d[18],
      d[17], d[14], d[12], d[11], d[10], d[7], d[5], d[4], d[2], d[1], d[0]
    )
    ecc_out <= cat(c7, c6, c5, c4, c3, c2, c1, c0)
    check0_4_pty_din <= check0_bus[35..32]
    check0_3_pty_din <= check0_bus[31..24]
    check0_2_pty_din <= check0_bus[23..16]
    check0_1_pty_din <= check0_bus[15..8]
    check0_0_pty_din <= check0_bus[7..0]
    check0_pty_din <= cat(
      lit(0, width: 1).replicate(2), check0_bus[36], check0_4, check0_3, check0_2, check0_1, check0_0
    )
    check1_4_pty_din <= check1_bus[35..32]
    check1_3_pty_din <= check1_bus[31..24]
    check1_2_pty_din <= check1_bus[23..16]
    check1_1_pty_din <= check1_bus[15..8]
    check1_0_pty_din <= check1_bus[7..0]
    check1_pty_din <= cat(
      lit(0, width: 1).replicate(2), check1_bus[36], check1_4, check1_3, check1_2, check1_1, check1_0
    )
    check2_3_pty_din <= check2_bus[31..24]
    check2_2_pty_din <= check2_bus[23..16]
    check2_1_pty_din <= check2_bus[15..8]
    check2_0_pty_din <= check2_bus[7..0]
    check2_pty_din <= cat(lit(0, width: 1).replicate(1), check2_bus[34..32], check2_3, check2_2, check2_1, check2_0)
    check3_3_pty_din <= check3_bus[31..24]
    check3_2_pty_din <= check3_bus[23..16]
    check3_1_pty_din <= check3_bus[15..8]
    check3_0_pty_din <= check3_bus[7..0]
    check3_pty_din <= cat(lit(0, width: 1).replicate(1), check3_bus[34..32], check3_3, check3_2, check3_1, check3_0)
    check4_pty_din <= cat(lit(0, width: 1).replicate(1), check4_bus)
    check5_pty_din <= cat(lit(0, width: 1).replicate(1), check5_bus)
    check6_pty_din <= cat(lit(0, width: 1).replicate(5), check6_bus)
    check7_4_pty_din <= check7_bus[35..32]
    check7_3_pty_din <= check7_bus[31..24]
    check7_2_pty_din <= check7_bus[23..16]
    check7_1_pty_din <= check7_bus[15..8]
    check7_0_pty_din <= check7_bus[7..0]
    check7_pty_din <= cat(
      lit(0, width: 1).replicate(2), check7_bus[36], check7_4, check7_3, check7_2, check7_1, check7_0
    )
  end
end
