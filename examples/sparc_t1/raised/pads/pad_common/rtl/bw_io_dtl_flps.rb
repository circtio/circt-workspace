# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_dtl_flps.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_dtl_flps.v:29 (fixed configuration)
class BwIoDtlFlps < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_dtl_flps"
  end

  output :q, width: 3
  output :so
  input :d, width: 3
  input :clk
  input :si
  input :se

  wire :so_0
  wire :net51
  wire :bsff_0_q
  wire :bsff_0_d
  wire :bsff_1_q
  wire :bsff_1_d
  wire :I28_q
  wire :I28_d

  instance :bsff_0, BwU1Soff2x
  port [:bsff_0, :q] => :bsff_0_q
  port [:bsff_0, :so] => :so_0
  port :clk => [:bsff_0, :ck]
  port :bsff_0_d => [:bsff_0, :d]
  port :se => [:bsff_0, :se]
  port :si => [:bsff_0, :sd]

  instance :bsff_1, BwU1Soff2x
  port [:bsff_1, :q] => :bsff_1_q
  port [:bsff_1, :so] => :net51
  port :clk => [:bsff_1, :ck]
  port :bsff_1_d => [:bsff_1, :d]
  port :se => [:bsff_1, :se]
  port :so_0 => [:bsff_1, :sd]

  instance :I28, BwU1Soff2x
  port [:I28, :q] => :I28_q
  port [:I28, :so] => :so
  port :clk => [:I28, :ck]
  port :I28_d => [:I28, :d]
  port :se => [:I28, :se]
  port :net51 => [:I28, :sd]

  behavior do
    bsff_0_d <= d[0]
    bsff_1_d <= d[1]
    self.I28_d <= d[2]
    q <= cat(self.I28_q, bsff_1_q, bsff_0_q)
  end
end
