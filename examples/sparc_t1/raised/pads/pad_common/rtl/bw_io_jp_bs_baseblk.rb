# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_jp_bs_baseblk.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_jp_bs_baseblk.v:22 (fixed configuration)
class BwIoJpBsBaseblk < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_jp_bs_baseblk"
  end

  output :upd_q
  input :bsr_si
  input :update_dr
  input :clock_dr
  input :shift_dr
  output :bsr_so
  input :_in

  wire :vdd
  wire :net73
  wire :qn
  wire :net032
  wire :net037

  instance :bsff, BwU1Soff2x
  port [:bsff, :q] => :qn
  port [:bsff, :so] => :net73
  port :clock_dr => [:bsff, :ck]
  port :_in => [:bsff, :d]
  port :shift_dr => [:bsff, :se]
  port :bsr_si => [:bsff, :sd]

  instance :ud_inv1x, BwU1Inv1x
  port [:ud_inv1x, :z] => :net032
  port :update_dr => [:ud_inv1x, :a]

  instance :so_inv4x, BwU1Inv4x
  port [:so_inv4x, :z] => :bsr_so
  port :net037 => [:so_inv4x, :a]

  instance :so_inv2x, BwU1Inv1x
  port [:so_inv2x, :z] => :net037
  port :qn => [:so_inv2x, :a]

  instance :latch_bsrc, BwU1Scanlg2x
  port [:latch_bsrc, :so] => :upd_q
  port :qn => [:latch_bsrc, :sd]
  port :net032 => [:latch_bsrc, :ck]
  port :vdd => [:latch_bsrc, :se]

  behavior do
    vdd <= lit(1, width: 1)
  end
end
