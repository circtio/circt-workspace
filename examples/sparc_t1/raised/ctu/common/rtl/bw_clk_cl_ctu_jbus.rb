# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_clk_cl_ctu_jbus.v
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

# design/sys/iop/ctu/common/rtl/bw_clk_cl_ctu_jbus.v:22 (fixed configuration)
class BwClkClCtuJbus < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_clk_cl_ctu_jbus"
  end

  input :phase_10ps
  output :so
  output :rclk
  output :dbginit_l
  output :cluster_grst_l
  input :si
  input :se
  input :grst_l
  input :gdbginit_l
  input :gclk
  input :cluster_cken
  input :arst_l
  input :adbginit_l

  instance :u_cluster_header, ClusterHeaderCtu
  port [:u_cluster_header, :dbginit_l] => :dbginit_l
  port [:u_cluster_header, :cluster_grst_l] => :cluster_grst_l
  port [:u_cluster_header, :rclk] => :rclk
  port [:u_cluster_header, :so] => :so
  port :gclk => [:u_cluster_header, :gclk]
  port :cluster_cken => [:u_cluster_header, :cluster_cken]
  port :arst_l => [:u_cluster_header, :arst_l]
  port :grst_l => [:u_cluster_header, :grst_l]
  port :adbginit_l => [:u_cluster_header, :adbginit_l]
  port :gdbginit_l => [:u_cluster_header, :gdbginit_l]
  port :si => [:u_cluster_header, :si]
  port :se => [:u_cluster_header, :se]
  port :phase_10ps => [:u_cluster_header, :phase_10ps]
end
