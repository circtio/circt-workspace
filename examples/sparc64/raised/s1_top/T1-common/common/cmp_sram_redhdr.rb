# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cmp_sram_redhdr.v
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

# T1-common/common/cmp_sram_redhdr.v:46 (fixed configuration)
class CmpSramRedhdr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cmp_sram_redhdr"
  end

  output :fuse_ary_wren
  output :fuse_ary_rid, width: 6
  output :fuse_ary_repair_value, width: 8
  output :fuse_ary_repair_en, width: 2
  output :spc_efc_xfuse_data
  output :scanout
  input :rclk
  input :se
  input :scanin
  input :arst_l
  input :testmode_l
  input :efc_spc_fuse_clk1
  input :efc_spc_fuse_clk2
  input :efc_spc_xfuse_data
  input :efc_spc_xfuse_ashift
  input :efc_spc_xfuse_dshift
  input :ary_fuse_repair_value, width: 8
  input :ary_fuse_repair_en, width: 2

  behavior do
    fuse_ary_wren <= lit(0, width: 1)
    fuse_ary_rid <= lit(0, width: 6)
    fuse_ary_repair_value <= lit(0, width: 8)
    fuse_ary_repair_en <= lit(0, width: 2)
    spc_efc_xfuse_data <= lit(0, width: 1)
    scanout <= lit(0, width: 1)
  end
end
