# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_ecd_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_ecd_dp.v:35 (fixed configuration)
class TluEcdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_ecd_dp"
  end

  input :data_in, width: 68
  input :ecc_in, width: 8
  input :cerer_ce
  input :cerer_ue
  output :syndrome, width: 8
  output :cecc_err
  output :uecc_err
  output :uecc_err_

  wire :d, width: 68
  wire :e, width: 8
  wire :check0_bus, width: 38
  wire :check0_4
  wire :check0_3
  wire :check0_2
  wire :check0_1
  wire :check0_0
  wire :c0
  wire :check1_bus, width: 38
  wire :check1_4
  wire :check1_3
  wire :check1_2
  wire :check1_1
  wire :check1_0
  wire :c1
  wire :check2_bus, width: 36
  wire :check2_4
  wire :check2_3
  wire :check2_2
  wire :check2_1
  wire :check2_0
  wire :c2
  wire :check3_bus, width: 36
  wire :check3_4
  wire :check3_3
  wire :check3_2
  wire :check3_1
  wire :check3_0
  wire :c3
  wire :check4_bus, width: 32
  wire :c4
  wire :check5_bus, width: 32
  wire :c5
  wire :check6_bus, width: 12
  wire :c6
  wire :check7_bus, width: 75
  wire :check7_4
  wire :check7_3
  wire :check7_2
  wire :check7_1
  wire :check7_0
  wire :c7
  wire :e_
  wire :c7_
  wire :parity_incorrect
  wire :parity_correct
  wire :ecc_err_0
  wire :ecc_err_1
  wire :ecc_err_2
  wire :ecc_err
  wire :vss
  wire :vdd
  wire :check0_4_pty_din, width: 8
  wire :check0_3_pty_din, width: 8
  wire :check0_2_pty_din, width: 8
  wire :check0_1_pty_din, width: 8
  wire :check0_0_pty_din, width: 8
  wire :check0_pty_din, width: 8
  wire :check1_4_pty_din, width: 8
  wire :check1_3_pty_din, width: 8
  wire :check1_2_pty_din, width: 8
  wire :check1_1_pty_din, width: 8
  wire :check1_0_pty_din, width: 8
  wire :check1_pty_din, width: 8
  wire :check2_4_pty_din, width: 8
  wire :check2_3_pty_din, width: 8
  wire :check2_2_pty_din, width: 8
  wire :check2_1_pty_din, width: 8
  wire :check2_0_pty_din, width: 8
  wire :check2_pty_din, width: 8
  wire :check3_4_pty_din, width: 8
  wire :check3_3_pty_din, width: 8
  wire :check3_2_pty_din, width: 8
  wire :check3_1_pty_din, width: 8
  wire :check3_0_pty_din, width: 8
  wire :check3_pty_din, width: 8
  wire :check6_pty_din, width: 16
  wire :check7_4_pty_din, width: 16
  wire :check7_3_pty_din, width: 16
  wire :check7_2_pty_din, width: 16
  wire :check7_1_pty_din, width: 16
  wire :check7_0_pty_din, width: 16
  wire :check7_inv_pty_din, width: 8
  wire :e7_inv_din
  wire :e7_inv_dout
  wire :check7_pty_din, width: 8
  wire :ecc_err_2_nor_din0
  wire :ecc_err_2_nor_din1
  wire :ecc_err_2_nor_din2
  wire :ecc_err_1_nor_din0
  wire :ecc_err_1_nor_din1
  wire :ecc_err_0_nor_din0
  wire :ecc_err_0_nor_din1

  instance :check0_4_pty, TluEcdDpPrtyMacroWidth8
  port :check0_4_pty_din => [:check0_4_pty, :din]
  port [:check0_4_pty, :dout] => :check0_4

  instance :check0_3_pty, TluEcdDpPrtyMacroWidth8
  port :check0_3_pty_din => [:check0_3_pty, :din]
  port [:check0_3_pty, :dout] => :check0_3

  instance :check0_2_pty, TluEcdDpPrtyMacroWidth8
  port :check0_2_pty_din => [:check0_2_pty, :din]
  port [:check0_2_pty, :dout] => :check0_2

  instance :check0_1_pty, TluEcdDpPrtyMacroWidth8
  port :check0_1_pty_din => [:check0_1_pty, :din]
  port [:check0_1_pty, :dout] => :check0_1

  instance :check0_0_pty, TluEcdDpPrtyMacroWidth8
  port :check0_0_pty_din => [:check0_0_pty, :din]
  port [:check0_0_pty, :dout] => :check0_0

  instance :check0_pty, TluEcdDpPrtyMacroWidth8
  port :check0_pty_din => [:check0_pty, :din]
  port [:check0_pty, :dout] => :c0

  instance :check1_4_pty, TluEcdDpPrtyMacroWidth8
  port :check1_4_pty_din => [:check1_4_pty, :din]
  port [:check1_4_pty, :dout] => :check1_4

  instance :check1_3_pty, TluEcdDpPrtyMacroWidth8
  port :check1_3_pty_din => [:check1_3_pty, :din]
  port [:check1_3_pty, :dout] => :check1_3

  instance :check1_2_pty, TluEcdDpPrtyMacroWidth8
  port :check1_2_pty_din => [:check1_2_pty, :din]
  port [:check1_2_pty, :dout] => :check1_2

  instance :check1_1_pty, TluEcdDpPrtyMacroWidth8
  port :check1_1_pty_din => [:check1_1_pty, :din]
  port [:check1_1_pty, :dout] => :check1_1

  instance :check1_0_pty, TluEcdDpPrtyMacroWidth8
  port :check1_0_pty_din => [:check1_0_pty, :din]
  port [:check1_0_pty, :dout] => :check1_0

  instance :check1_pty, TluEcdDpPrtyMacroWidth8
  port :check1_pty_din => [:check1_pty, :din]
  port [:check1_pty, :dout] => :c1

  instance :check2_4_pty, TluEcdDpPrtyMacroWidth8
  port :check2_4_pty_din => [:check2_4_pty, :din]
  port [:check2_4_pty, :dout] => :check2_4

  instance :check2_3_pty, TluEcdDpPrtyMacroWidth8
  port :check2_3_pty_din => [:check2_3_pty, :din]
  port [:check2_3_pty, :dout] => :check2_3

  instance :check2_2_pty, TluEcdDpPrtyMacroWidth8
  port :check2_2_pty_din => [:check2_2_pty, :din]
  port [:check2_2_pty, :dout] => :check2_2

  instance :check2_1_pty, TluEcdDpPrtyMacroWidth8
  port :check2_1_pty_din => [:check2_1_pty, :din]
  port [:check2_1_pty, :dout] => :check2_1

  instance :check2_0_pty, TluEcdDpPrtyMacroWidth8
  port :check2_0_pty_din => [:check2_0_pty, :din]
  port [:check2_0_pty, :dout] => :check2_0

  instance :check2_pty, TluEcdDpPrtyMacroWidth8
  port :check2_pty_din => [:check2_pty, :din]
  port [:check2_pty, :dout] => :c2

  instance :check3_4_pty, TluEcdDpPrtyMacroWidth8
  port :check3_4_pty_din => [:check3_4_pty, :din]
  port [:check3_4_pty, :dout] => :check3_4

  instance :check3_3_pty, TluEcdDpPrtyMacroWidth8
  port :check3_3_pty_din => [:check3_3_pty, :din]
  port [:check3_3_pty, :dout] => :check3_3

  instance :check3_2_pty, TluEcdDpPrtyMacroWidth8
  port :check3_2_pty_din => [:check3_2_pty, :din]
  port [:check3_2_pty, :dout] => :check3_2

  instance :check3_1_pty, TluEcdDpPrtyMacroWidth8
  port :check3_1_pty_din => [:check3_1_pty, :din]
  port [:check3_1_pty, :dout] => :check3_1

  instance :check3_0_pty, TluEcdDpPrtyMacroWidth8
  port :check3_0_pty_din => [:check3_0_pty, :din]
  port [:check3_0_pty, :dout] => :check3_0

  instance :check3_pty, TluEcdDpPrtyMacroWidth8
  port :check3_pty_din => [:check3_pty, :din]
  port [:check3_pty, :dout] => :c3

  instance :check4_pty, TluEcdDpPrtyMacroWidth32
  port :check4_bus => [:check4_pty, :din]
  port [:check4_pty, :dout] => :c4

  instance :check5_pty, TluEcdDpPrtyMacroWidth32
  port :check5_bus => [:check5_pty, :din]
  port [:check5_pty, :dout] => :c5

  instance :check6_pty, TluEcdDpPrtyMacroWidth16
  port :check6_pty_din => [:check6_pty, :din]
  port [:check6_pty, :dout] => :c6

  instance :check7_4_pty, TluEcdDpPrtyMacroWidth16
  port :check7_4_pty_din => [:check7_4_pty, :din]
  port [:check7_4_pty, :dout] => :check7_4

  instance :check7_3_pty, TluEcdDpPrtyMacroWidth16
  port :check7_3_pty_din => [:check7_3_pty, :din]
  port [:check7_3_pty, :dout] => :check7_3

  instance :check7_2_pty, TluEcdDpPrtyMacroWidth16
  port :check7_2_pty_din => [:check7_2_pty, :din]
  port [:check7_2_pty, :dout] => :check7_2

  instance :check7_1_pty, TluEcdDpPrtyMacroWidth16
  port :check7_1_pty_din => [:check7_1_pty, :din]
  port [:check7_1_pty, :dout] => :check7_1

  instance :check7_0_pty, TluEcdDpPrtyMacroWidth16
  port :check7_0_pty_din => [:check7_0_pty, :din]
  port [:check7_0_pty, :dout] => :check7_0

  instance :check7_inv_pty, TluEcdDpPrtyMacroWidth8
  port :check7_inv_pty_din => [:check7_inv_pty, :din]
  port [:check7_inv_pty, :dout] => :c7

  instance :e7_inv, TluEcdDpInvMacroWidth1
  port :e7_inv_din => [:e7_inv, :din]
  port [:e7_inv, :dout] => :e7_inv_dout

  instance :check7_pty, TluEcdDpPrtyMacroWidth8
  port :check7_pty_din => [:check7_pty, :din]
  port [:check7_pty, :dout] => :c7_

  instance :ecc_err_2_nor, TluEcdDpNorMacroPorts3Width1
  port :ecc_err_2_nor_din0 => [:ecc_err_2_nor, :din0]
  port :ecc_err_2_nor_din1 => [:ecc_err_2_nor, :din1]
  port :ecc_err_2_nor_din2 => [:ecc_err_2_nor, :din2]
  port [:ecc_err_2_nor, :dout] => :ecc_err_0

  instance :ecc_err_1_nor, TluEcdDpNorMacroPorts2Width1
  port :ecc_err_1_nor_din0 => [:ecc_err_1_nor, :din0]
  port :ecc_err_1_nor_din1 => [:ecc_err_1_nor, :din1]
  port [:ecc_err_1_nor, :dout] => :ecc_err_1

  instance :ecc_err_0_nor, TluEcdDpNorMacroPorts2Width1
  port :ecc_err_0_nor_din0 => [:ecc_err_0_nor, :din0]
  port :ecc_err_0_nor_din1 => [:ecc_err_0_nor, :din1]
  port [:ecc_err_0_nor, :dout] => :ecc_err_2

  instance :ecc_err_nand, TluEcdDpNandMacroPorts3Width1
  port :ecc_err_0 => [:ecc_err_nand, :din0]
  port :ecc_err_1 => [:ecc_err_nand, :din1]
  port :ecc_err_2 => [:ecc_err_nand, :din2]
  port [:ecc_err_nand, :dout] => :ecc_err

  instance :cecc_err_and, TluEcdDpAndMacroPorts2Width1
  port :parity_incorrect => [:cecc_err_and, :din0]
  port :cerer_ce => [:cecc_err_and, :din1]
  port [:cecc_err_and, :dout] => :cecc_err

  instance :uecc_err_and, TluEcdDpAndMacroPorts3Width1
  port :ecc_err => [:uecc_err_and, :din0]
  port :parity_correct => [:uecc_err_and, :din1]
  port :cerer_ue => [:uecc_err_and, :din2]
  port [:uecc_err_and, :dout] => :uecc_err

  instance :uecc_err_nand, TluEcdDpNandMacroPorts3Width1
  port :ecc_err => [:uecc_err_nand, :din0]
  port :parity_correct => [:uecc_err_nand, :din1]
  port :cerer_ue => [:uecc_err_nand, :din2]
  port [:uecc_err_nand, :dout] => :uecc_err_

  behavior do
    d <= data_in
    e <= ecc_in
    check0_bus <= cat(
      d[67], d[65], d[63], d[61], d[59], d[57], d[56], d[54], d[52], d[50], d[48], d[46], d[44],
      d[42], d[40], d[38], d[36], d[34], d[32], d[30], d[28], d[26], d[25], d[23], d[21], d[19],
      d[17], d[15], d[13], d[11], d[10], d[8], d[6], d[4], d[3], d[1], d[0], e[0]
    )
    check1_bus <= cat(
      d[67..66], d[63..62], d[59..58], d[56..55], d[52..51], d[48..47], d[44..43], d[40..39],
      d[36..35], d[32..31], d[28..27], d[25..24], d[21..20], d[17..16], d[13..12], d[10..9], d[6..5],
      d[3..2], d[0], e[1]
    )
    check2_bus <= cat(
      d[63..60], d[56..53], d[48..45], d[40..37], d[32..29], d[25..22], d[17..14], d[10..7], d[3..1],
      e[2]
    )
    check3_bus <= cat(d[67..64], d[56..49], d[40..33], d[25..18], d[10..4], e[3])
    check4_bus <= cat(d[56..41], d[25..11], e[4])
    check5_bus <= cat(d[56..26], e[5])
    check6_bus <= cat(d[67..57], e[6])
    check7_bus <= cat(d, e[6..0])
    parity_incorrect <= c7
    parity_correct <= c7_
    syndrome <= cat(c7, c6, c5, c4, c3, c2, c1, c0)
    check0_4_pty_din <= check0_bus[37..30]
    check0_3_pty_din <= check0_bus[29..22]
    check0_2_pty_din <= check0_bus[21..14]
    check0_1_pty_din <= check0_bus[13..6]
    check0_0_pty_din <= cat(check0_bus[5..0], lit(0, width: 1).replicate(2))
    check0_pty_din <= cat(check0_4, check0_3, check0_2, check0_1, check0_0, lit(0, width: 1).replicate(3))
    check1_4_pty_din <= check1_bus[37..30]
    check1_3_pty_din <= check1_bus[29..22]
    check1_2_pty_din <= check1_bus[21..14]
    check1_1_pty_din <= check1_bus[13..6]
    check1_0_pty_din <= cat(check1_bus[5..0], lit(0, width: 1).replicate(2))
    check1_pty_din <= cat(check1_0, check1_1, check1_2, check1_3, check1_4, lit(0, width: 1).replicate(3))
    check2_4_pty_din <= cat(lit(0, width: 1), check2_bus[35..29])
    check2_3_pty_din <= check2_bus[28..21]
    check2_2_pty_din <= check2_bus[20..13]
    check2_1_pty_din <= check2_bus[12..5]
    check2_0_pty_din <= cat(check2_bus[4..0], lit(0, width: 1).replicate(3))
    check2_pty_din <= cat(check2_0, check2_1, check2_2, check2_3, check2_4, lit(0, width: 1).replicate(3))
    check3_4_pty_din <= cat(lit(0, width: 1).replicate(1), check3_bus[35..29])
    check3_3_pty_din <= check3_bus[28..21]
    check3_2_pty_din <= check3_bus[20..13]
    check3_1_pty_din <= check3_bus[12..5]
    check3_0_pty_din <= cat(check3_bus[4..0], lit(0, width: 1).replicate(3))
    check3_pty_din <= cat(check3_0, check3_1, check3_2, check3_3, check3_4, lit(0, width: 1).replicate(3))
    check6_pty_din <= cat(lit(0, width: 1).replicate(4), check6_bus)
    check7_4_pty_din <= cat(lit(0, width: 1).replicate(5), check7_bus[74..64])
    check7_3_pty_din <= check7_bus[63..48]
    check7_2_pty_din <= check7_bus[47..32]
    check7_1_pty_din <= check7_bus[31..16]
    check7_0_pty_din <= check7_bus[15..0]
    check7_inv_pty_din <= cat(lit(0, width: 1).replicate(2), e[7], check7_0, check7_1, check7_2, check7_3, check7_4)
    e7_inv_din <= e[7]
    e_ <= e7_inv_dout
    check7_pty_din <= cat(lit(0, width: 1).replicate(2), e_, check7_0, check7_1, check7_2, check7_3, check7_4)
    ecc_err_2_nor_din0 <= syndrome[6]
    ecc_err_2_nor_din1 <= syndrome[5]
    ecc_err_2_nor_din2 <= syndrome[4]
    ecc_err_1_nor_din0 <= syndrome[3]
    ecc_err_1_nor_din1 <= syndrome[2]
    ecc_err_0_nor_din0 <= syndrome[1]
    ecc_err_0_nor_din1 <= syndrome[0]
  end
end
