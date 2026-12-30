# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cluster_header.v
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

# T1-common/common/cluster_header.v:25 (fixed configuration)
class ClusterHeader < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "cluster_header"
  end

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

  wire :rclk_n

  sequential clock: :rclk_n do
    dbginit_l <= gdbginit_l
    cluster_grst_l <= grst_l
  end

  behavior do
    rclk <= gclk
    rclk_n <= (~rclk)
    so <= lit(0, width: 1)
  end
end
