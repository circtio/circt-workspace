# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_slow_rptr.v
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

# design/sys/iop/sctag/rtl/sctag_slow_rptr.v:21 (fixed configuration)
class SctagSlowRptr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_slow_rptr"
  end

  output :areset_l_0_buf
  output :areset_l_1_buf
  output :greset_l_0_buf
  output :greset_l_1_buf
  output :scan_enable_0_buf
  output :scan_enable_1_buf
  output :sehold_0_buf
  output :sehold_1_buf
  output :mux_drive_disable_0_buf
  output :mux_drive_disable_1_buf
  output :mem_write_disable_0_buf
  output :mem_write_disable_1_buf
  output :sig0_buf
  output :sig1_buf
  output :sig2_buf
  output :sig3_buf
  input :areset_l_0
  input :areset_l_1
  input :greset_l_0
  input :greset_l_1
  input :scan_enable_0
  input :scan_enable_1
  input :sehold_0
  input :sehold_1
  input :mux_drive_disable_0
  input :mux_drive_disable_1
  input :mem_write_disable_0
  input :mem_write_disable_1
  input :sig0
  input :sig1
  input :sig2
  input :sig3

  behavior do
    areset_l_0_buf <= areset_l_0
    areset_l_1_buf <= areset_l_1
    greset_l_0_buf <= greset_l_0
    greset_l_1_buf <= greset_l_1
    scan_enable_0_buf <= scan_enable_0
    scan_enable_1_buf <= scan_enable_1
    sehold_0_buf <= sehold_0
    sehold_1_buf <= sehold_1
    mux_drive_disable_0_buf <= mux_drive_disable_0
    mux_drive_disable_1_buf <= mux_drive_disable_1
    mem_write_disable_0_buf <= mem_write_disable_0
    mem_write_disable_1_buf <= mem_write_disable_1
    sig0_buf <= sig0
    sig1_buf <= sig1
    sig2_buf <= sig2
    sig3_buf <= sig3
  end
end
