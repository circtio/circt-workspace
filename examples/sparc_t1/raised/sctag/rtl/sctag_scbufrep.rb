# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_scbufrep.v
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

# design/sys/iop/sctag/rtl/sctag_scbufrep.v:21 (fixed configuration)
class SctagScbufrep < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_scbufrep"
  end

  output :sctag_scbuf_stdecc_c3, width: 78
  output :so
  input :rep_store_data_c2, width: 78
  input :rclk
  input :si
  input :se

  wire :ff_stdata_c3_q, width: 78
  wire :ff_stdata_c3_si, width: 78

  instance :ff_stdata_c3, DffS68, SIZE: 78
  port :rep_store_data_c2 => [:ff_stdata_c3, :din]
  port :rclk => [:ff_stdata_c3, :clk]
  port [:ff_stdata_c3, :q] => :ff_stdata_c3_q
  port :se => [:ff_stdata_c3, :se]
  port :ff_stdata_c3_si => [:ff_stdata_c3, :si]

  behavior do
    sctag_scbuf_stdecc_c3 <= ff_stdata_c3_q
    ff_stdata_c3_si <= lit(0, width: 78)
    so <= lit(0, width: 1)
  end
end
