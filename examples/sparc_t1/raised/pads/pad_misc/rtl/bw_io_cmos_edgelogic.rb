# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_cmos_edgelogic.v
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

# design/sys/iop/pads/pad_misc/rtl/bw_io_cmos_edgelogic.v:30 (fixed configuration)
class BwIoCmosEdgelogic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_cmos_edgelogic"
  end

  output :to_core
  output :por
  output :pad_up
  output :bsr_up
  output :pad_dn_l
  output :bsr_dn_l
  input :data
  input :oe
  input :bsr_mode
  input :por_l
  input :bsr_data_to_core
  input :se
  input :rcvr_data

  wire :vss

  behavior do
    vss <= lit(0, width: 1)
    bsr_up <= pad_up
    bsr_dn_l <= pad_dn_l
    por <= (~por_l)
    pad_up <= (data & oe)
    pad_dn_l <= (~((~data) & oe))
    to_core <= mux((bsr_mode & (~se)), bsr_data_to_core, rcvr_data)
  end
end
