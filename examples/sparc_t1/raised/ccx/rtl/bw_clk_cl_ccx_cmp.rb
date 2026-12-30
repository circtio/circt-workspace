# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_cl_ccx_cmp.v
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

# design/sys/iop/ccx/rtl/bw_clk_cl_ccx_cmp.v:28 (fixed configuration)
class BwClkClCcxCmp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_cl_ccx_cmp"
  end

  input :phase_10ps
  output :clock_disagree
  output :so
  input :grst_l
  input :gdbginit_l
  input :gclk, width: 2
  output :dbginit_l
  output :cluster_grst_l
  output :rclk
  input :si
  input :se
  input :se2
  input :adbginit_l
  input :arst_l
  input :arst2_l
  input :cluster_cken

  wire :secondary_rclk
  wire :net73
  wire :net74
  wire :net75
  wire :so0_2_si1
  wire :Iprimary_gclk
  wire :Iseconadry_gclk
  wire :Iseconadry_grst_l
  wire :Iseconadry_adbginit_l
  wire :Iseconadry_gdbginit_l

  instance :Iprimary, ClusterHeaderDup
  port [:Iprimary, :dbginit_l] => :dbginit_l
  port [:Iprimary, :cluster_grst_l] => :cluster_grst_l
  port [:Iprimary, :rclk] => :rclk
  port [:Iprimary, :so] => :so0_2_si1
  port :Iprimary_gclk => [:Iprimary, :gclk]
  port :cluster_cken => [:Iprimary, :cluster_cken]
  port :arst_l => [:Iprimary, :arst_l]
  port :grst_l => [:Iprimary, :grst_l]
  port :adbginit_l => [:Iprimary, :adbginit_l]
  port :gdbginit_l => [:Iprimary, :gdbginit_l]
  port :si => [:Iprimary, :si]
  port :se => [:Iprimary, :se]
  port :phase_10ps => [:Iprimary, :phase_10ps]

  instance :Iseconadry, ClusterHeaderDup
  port [:Iseconadry, :dbginit_l] => :net75
  port [:Iseconadry, :cluster_grst_l] => :net73
  port [:Iseconadry, :rclk] => :secondary_rclk
  port [:Iseconadry, :so] => :so
  port :Iseconadry_gclk => [:Iseconadry, :gclk]
  port :cluster_cken => [:Iseconadry, :cluster_cken]
  port :arst2_l => [:Iseconadry, :arst_l]
  port :Iseconadry_grst_l => [:Iseconadry, :grst_l]
  port :Iseconadry_adbginit_l => [:Iseconadry, :adbginit_l]
  port :Iseconadry_gdbginit_l => [:Iseconadry, :gdbginit_l]
  port :so0_2_si1 => [:Iseconadry, :si]
  port :se2 => [:Iseconadry, :se]
  port :phase_10ps => [:Iseconadry, :phase_10ps]

  behavior do
    clock_disagree <= (rclk ^ secondary_rclk)
    self.Iprimary_gclk <= gclk[0]
    self.Iseconadry_gclk <= gclk[1]
    self.Iseconadry_grst_l <= lit(1, width: 1)
    self.Iseconadry_adbginit_l <= lit(1, width: 1)
    self.Iseconadry_gdbginit_l <= lit(1, width: 1)
  end
end
