# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: scdata_periph_io.v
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

# design/sys/iop/scdata/rtl/scdata_periph_io.v:22 (fixed configuration)
class ScdataPeriphIo < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "scdata_periph_io"
  end

  output :so
  output :scdata_scbuf_decc_out_c7, width: 624
  output :scbuf_scdata_fbdecc_c5, width: 624
  input :scdata_decc_out_c6, width: 624
  input :scbuf_scdata_fbdecc_c4, width: 624
  input :rclk
  input :se
  input :si

  wire :ff_scbuf_scdata_fbdecc_c5_q, width: 624
  wire :ff_scbuf_scdata_fbdecc_c5_si, width: 624
  wire :ff_scdata_scbuf_decc_out_c7_q, width: 624
  wire :ff_scdata_scbuf_decc_out_c7_si, width: 624

  instance :ff_scbuf_scdata_fbdecc_c5, DffS72, SIZE: 624
  port :scbuf_scdata_fbdecc_c4 => [:ff_scbuf_scdata_fbdecc_c5, :din]
  port :rclk => [:ff_scbuf_scdata_fbdecc_c5, :clk]
  port [:ff_scbuf_scdata_fbdecc_c5, :q] => :ff_scbuf_scdata_fbdecc_c5_q
  port :se => [:ff_scbuf_scdata_fbdecc_c5, :se]
  port :ff_scbuf_scdata_fbdecc_c5_si => [:ff_scbuf_scdata_fbdecc_c5, :si]

  instance :ff_scdata_scbuf_decc_out_c7, DffS72, SIZE: 624
  port :scdata_decc_out_c6 => [:ff_scdata_scbuf_decc_out_c7, :din]
  port :rclk => [:ff_scdata_scbuf_decc_out_c7, :clk]
  port [:ff_scdata_scbuf_decc_out_c7, :q] => :ff_scdata_scbuf_decc_out_c7_q
  port :se => [:ff_scdata_scbuf_decc_out_c7, :se]
  port :ff_scdata_scbuf_decc_out_c7_si => [:ff_scdata_scbuf_decc_out_c7, :si]

  behavior do
    scbuf_scdata_fbdecc_c5 <= ff_scbuf_scdata_fbdecc_c5_q
    ff_scbuf_scdata_fbdecc_c5_si <= lit(0, width: 624)
    scdata_scbuf_decc_out_c7 <= ff_scdata_scbuf_decc_out_c7_q
    ff_scdata_scbuf_decc_out_c7_si <= lit(0, width: 624)
    so <= lit(0, width: 1)
  end
end
