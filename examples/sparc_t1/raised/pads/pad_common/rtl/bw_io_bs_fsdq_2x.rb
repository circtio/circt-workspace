# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_bs_fsdq_2x.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_bs_fsdq_2x.v:29 (fixed configuration)
class BwIoBsFsdq2x < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_bs_fsdq_2x"
  end

  output :q, width: 3
  input :d, width: 3
  input :up_dr

  wire :vdd
  wire :Iq0_so
  wire :Iq0_sd
  wire :Iq1_so
  wire :Iq1_sd
  wire :Iq2_so
  wire :Iq2_sd

  instance :Iq0, BwU1Scanlg2x
  port [:Iq0, :so] => :Iq0_so
  port :Iq0_sd => [:Iq0, :sd]
  port :up_dr => [:Iq0, :ck]
  port :vdd => [:Iq0, :se]

  instance :Iq1, BwU1Scanlg2x
  port [:Iq1, :so] => :Iq1_so
  port :Iq1_sd => [:Iq1, :sd]
  port :up_dr => [:Iq1, :ck]
  port :vdd => [:Iq1, :se]

  instance :Iq2, BwU1Scanlg2x
  port [:Iq2, :so] => :Iq2_so
  port :Iq2_sd => [:Iq2, :sd]
  port :up_dr => [:Iq2, :ck]
  port :vdd => [:Iq2, :se]

  behavior do
    vdd <= lit(1, width: 1)
    self.Iq0_sd <= d[0]
    self.Iq1_sd <= d[1]
    self.Iq2_sd <= d[2]
    q <= cat(self.Iq2_so, self.Iq1_so, self.Iq0_so)
  end
end
