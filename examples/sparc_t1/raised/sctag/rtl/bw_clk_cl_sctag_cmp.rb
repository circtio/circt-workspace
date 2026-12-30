# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_cl_sctag_cmp.v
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

# design/sys/iop/sctag/rtl/bw_clk_cl_sctag_cmp.v:22 (fixed configuration)
class BwClkClSctagCmp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_cl_sctag_cmp"
  end

  input :phase_10ps
  output :dbginit_l
  output :cluster_grst_l
  output :rclk
  output :so
  input :gclk
  input :cluster_cken
  input :arst_l
  input :grst_l
  input :adbginit_l
  input :gdbginit_l
  input :si
  input :se

  instance :I0, ClusterHeader
  port [:I0, :dbginit_l] => :dbginit_l
  port [:I0, :cluster_grst_l] => :cluster_grst_l
  port [:I0, :rclk] => :rclk
  port [:I0, :so] => :so
  port :gclk => [:I0, :gclk]
  port :cluster_cken => [:I0, :cluster_cken]
  port :arst_l => [:I0, :arst_l]
  port :grst_l => [:I0, :grst_l]
  port :adbginit_l => [:I0, :adbginit_l]
  port :gdbginit_l => [:I0, :gdbginit_l]
  port :si => [:I0, :si]
  port :se => [:I0, :se]
  port :phase_10ps => [:I0, :phase_10ps]
end
