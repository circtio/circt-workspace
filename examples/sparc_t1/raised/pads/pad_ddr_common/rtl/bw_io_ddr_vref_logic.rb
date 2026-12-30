# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_ddr_vref_logic.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_ddr_vref_logic.v:21 (fixed configuration)
class BwIoDdrVrefLogic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_ddr_vref_logic"
  end

  input :a
  output :vrefcode, width: 8
  input :c
  input :b
  input :vdd18

  wire :net202
  wire :net185
  wire :net190
  wire :net193
  wire :net0106
  wire :net196
  wire :net0107
  wire :net198
  wire :net0109
  wire :net0120
  wire :net181
  wire :x0_in, width: 7
  wire :x0_vrefcode, width: 8

  instance :I1, BwU1Nand31x
  port [:I1, :z] => :net202
  port :a => [:I1, :a]
  port :b => [:I1, :b]
  port :c => [:I1, :c]

  instance :I2, BwU1Nand21x
  port [:I2, :z] => :net196
  port :a => [:I2, :a]
  port :b => [:I2, :b]

  instance :I3, BwU1Nand21x
  port [:I3, :z] => :net193
  port :net0107 => [:I3, :a]
  port :a => [:I3, :b]

  instance :I4, BwU1Nor22x
  port [:I4, :z] => :net190
  port :c => [:I4, :a]
  port :b => [:I4, :b]

  instance :I9, BwU1Nand21x
  port [:I9, :z] => :net198
  port :b => [:I9, :a]
  port :c => [:I9, :b]

  instance :I12, BwU1Nor21x
  port [:I12, :z] => :net185
  port :b => [:I12, :a]
  port :a => [:I12, :b]

  instance :I13, BwU1Nor31x
  port [:I13, :z] => :net181
  port :c => [:I13, :a]
  port :b => [:I13, :b]
  port :a => [:I13, :c]

  instance :I47, BwU1Inv1x
  port [:I47, :z] => :net0106
  port :a => [:I47, :a]

  instance :I52, BwU1Inv1x
  port [:I52, :z] => :net0109
  port :net0120 => [:I52, :a]

  instance :I53, BwU1Nand21x
  port [:I53, :z] => :net0120
  port :net0106 => [:I53, :a]
  port :net198 => [:I53, :b]

  instance :I54, BwU1Inv1x
  port [:I54, :z] => :net0107
  port :net190 => [:I54, :a]

  instance :x0, BwIoDdrVrefLogicHigh
  port :x0_in => [:x0, :_in]
  port [:x0, :vrefcode] => :x0_vrefcode
  port :vdd18 => [:x0, :vdd18]

  behavior do
    x0_in <= cat(net202, net196, net193, net0106, net0109, net185, net181)
    vrefcode <= x0_vrefcode
  end
end
