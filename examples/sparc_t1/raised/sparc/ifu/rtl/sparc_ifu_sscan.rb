# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_sscan.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_sscan.v:21 (fixed configuration)
class SparcIfuSscan < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_sscan"
  end

  input :ctu_sscan_snap
  input :ctu_sscan_se
  input :ctu_tck
  input :lsu_sscan_test_data, width: 16
  input :tlu_sscan_test_data, width: 63
  input :swl_sscan_thrstate, width: 11
  input :ifq_sscan_test_data, width: 4
  output :sparc_sscan_so
  input :rclk
  input :si
  output :so
  input :se

  wire :snap_f
  wire :snap_data, width: 94
  wire :snap_data_f, width: 94
  wire :snap_data_ff, width: 94
  wire :snap_inst0_si
  wire :snap_inst1_si, width: 94
  wire :snap_inst2_si, width: 94

  instance :snap_inst0, DffS0, SIZE: 1
  port :ctu_sscan_snap => [:snap_inst0, :din]
  port :rclk => [:snap_inst0, :clk]
  port [:snap_inst0, :q] => :snap_f
  port :se => [:snap_inst0, :se]
  port :snap_inst0_si => [:snap_inst0, :si]

  instance :snap_inst1, DffeS290, SIZE: 94
  port :snap_data => [:snap_inst1, :din]
  port :snap_f => [:snap_inst1, :en]
  port :rclk => [:snap_inst1, :clk]
  port [:snap_inst1, :q] => :snap_data_f
  port :se => [:snap_inst1, :se]
  port :snap_inst1_si => [:snap_inst1, :si]

  instance :snap_inst2, DffS291, SIZE: 94
  port :snap_data_f => [:snap_inst2, :din]
  port :ctu_tck => [:snap_inst2, :clk]
  port [:snap_inst2, :q] => :snap_data_ff
  port :ctu_sscan_se => [:snap_inst2, :se]
  port :snap_inst2_si => [:snap_inst2, :si]

  instance :s0, Sink292, SIZE: 94
  port :snap_data_ff => [:s0, :_in]

  behavior do
    snap_data <= cat(ifq_sscan_test_data, tlu_sscan_test_data, lsu_sscan_test_data, swl_sscan_thrstate)
    sparc_sscan_so <= lit(0, width: 1)
    snap_inst0_si <= lit(0, width: 1)
    snap_inst1_si <= lit(0, width: 94)
    snap_inst2_si <= lit(0, width: 94)
    so <= lit(0, width: 1)
  end
end
