# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: efc_lib.v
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

# design/sys/iop/efc/rtl/efc_lib.v:29 (fixed configuration)
class BwEfcLatch14 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_efc_latch_14"
  end

  input :d, width: 6
  input :c
  output :q, width: 6

  wire :gen_u_lat_0_u_lat_so
  wire :gen_u_lat_0_u_lat_sd
  wire :gen_u_lat_0_u_lat_se
  wire :gen_u_lat_1_u_lat_so
  wire :gen_u_lat_1_u_lat_sd
  wire :gen_u_lat_1_u_lat_se
  wire :gen_u_lat_2_u_lat_so
  wire :gen_u_lat_2_u_lat_sd
  wire :gen_u_lat_2_u_lat_se
  wire :gen_u_lat_3_u_lat_so
  wire :gen_u_lat_3_u_lat_sd
  wire :gen_u_lat_3_u_lat_se
  wire :gen_u_lat_4_u_lat_so
  wire :gen_u_lat_4_u_lat_sd
  wire :gen_u_lat_4_u_lat_se
  wire :gen_u_lat_5_u_lat_so
  wire :gen_u_lat_5_u_lat_sd
  wire :gen_u_lat_5_u_lat_se

  instance :gen_u_lat_0_u_lat, BwU1Scanlg2x
  port [:gen_u_lat_0_u_lat, :so] => :gen_u_lat_0_u_lat_so
  port :gen_u_lat_0_u_lat_sd => [:gen_u_lat_0_u_lat, :sd]
  port :c => [:gen_u_lat_0_u_lat, :ck]
  port :gen_u_lat_0_u_lat_se => [:gen_u_lat_0_u_lat, :se]

  instance :gen_u_lat_1_u_lat, BwU1Scanlg2x
  port [:gen_u_lat_1_u_lat, :so] => :gen_u_lat_1_u_lat_so
  port :gen_u_lat_1_u_lat_sd => [:gen_u_lat_1_u_lat, :sd]
  port :c => [:gen_u_lat_1_u_lat, :ck]
  port :gen_u_lat_1_u_lat_se => [:gen_u_lat_1_u_lat, :se]

  instance :gen_u_lat_2_u_lat, BwU1Scanlg2x
  port [:gen_u_lat_2_u_lat, :so] => :gen_u_lat_2_u_lat_so
  port :gen_u_lat_2_u_lat_sd => [:gen_u_lat_2_u_lat, :sd]
  port :c => [:gen_u_lat_2_u_lat, :ck]
  port :gen_u_lat_2_u_lat_se => [:gen_u_lat_2_u_lat, :se]

  instance :gen_u_lat_3_u_lat, BwU1Scanlg2x
  port [:gen_u_lat_3_u_lat, :so] => :gen_u_lat_3_u_lat_so
  port :gen_u_lat_3_u_lat_sd => [:gen_u_lat_3_u_lat, :sd]
  port :c => [:gen_u_lat_3_u_lat, :ck]
  port :gen_u_lat_3_u_lat_se => [:gen_u_lat_3_u_lat, :se]

  instance :gen_u_lat_4_u_lat, BwU1Scanlg2x
  port [:gen_u_lat_4_u_lat, :so] => :gen_u_lat_4_u_lat_so
  port :gen_u_lat_4_u_lat_sd => [:gen_u_lat_4_u_lat, :sd]
  port :c => [:gen_u_lat_4_u_lat, :ck]
  port :gen_u_lat_4_u_lat_se => [:gen_u_lat_4_u_lat, :se]

  instance :gen_u_lat_5_u_lat, BwU1Scanlg2x
  port [:gen_u_lat_5_u_lat, :so] => :gen_u_lat_5_u_lat_so
  port :gen_u_lat_5_u_lat_sd => [:gen_u_lat_5_u_lat, :sd]
  port :c => [:gen_u_lat_5_u_lat, :ck]
  port :gen_u_lat_5_u_lat_se => [:gen_u_lat_5_u_lat, :se]

  behavior do
    gen_u_lat_0_u_lat_sd <= d[0]
    gen_u_lat_0_u_lat_se <= lit(1, width: 1)
    gen_u_lat_1_u_lat_sd <= d[1]
    gen_u_lat_1_u_lat_se <= lit(1, width: 1)
    gen_u_lat_2_u_lat_sd <= d[2]
    gen_u_lat_2_u_lat_se <= lit(1, width: 1)
    gen_u_lat_3_u_lat_sd <= d[3]
    gen_u_lat_3_u_lat_se <= lit(1, width: 1)
    gen_u_lat_4_u_lat_sd <= d[4]
    gen_u_lat_4_u_lat_se <= lit(1, width: 1)
    gen_u_lat_5_u_lat_sd <= d[5]
    gen_u_lat_5_u_lat_se <= lit(1, width: 1)
    q <= cat(
      gen_u_lat_5_u_lat_so, gen_u_lat_4_u_lat_so, gen_u_lat_3_u_lat_so, gen_u_lat_2_u_lat_so,
      gen_u_lat_1_u_lat_so, gen_u_lat_0_u_lat_so
    )
  end
end
