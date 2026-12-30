# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_bscl1.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_dtl_bscl1.v:22 (fixed configuration)
class BwIoDtlBscl1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_bscl1"
  end

  output :intest_oe
  output :intest_d
  input :q_dn_pad
  input :q25_dn_pad
  input :q_up_pad

  wire :net016
  wire :n1

  instance :up_inv2x, BwU1Inv2x
  port [:up_inv2x, :z] => :intest_d
  port :net016 => [:up_inv2x, :a]

  instance :nand1, BwU1Nand21x
  port [:nand1, :z] => :n1
  port :q_up_pad => [:nand1, :a]
  port :q25_dn_pad => [:nand1, :b]

  instance :nand2, BwU1Nand21x
  port [:nand2, :z] => :intest_oe
  port :q_dn_pad => [:nand2, :a]
  port :n1 => [:nand2, :b]

  instance :up_inv1x, BwU1Inv1x
  port [:up_inv1x, :z] => :net016
  port :q_up_pad => [:up_inv1x, :a]
end
