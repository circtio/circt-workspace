# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_dbgdp.v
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

# design/sys/iop/sctag/rtl/sctag_dbgdp.v:24 (fixed configuration)
class SctagDbgdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_dbgdp"
  end

  output :so
  output :sctag_dbgbus_out, width: 41
  input :arbdp_dbg_addr_c3, width: 30
  input :arbdec_dbgdp_inst_c3, width: 9
  input :arbctl_dbgdp_inst_vld_c3
  input :l2_dbg_en
  input :rclk
  input :si
  input :se

  wire :dbgbus_c3, width: 41
  wire :ff_sctag_dbgbus_out_q, width: 41
  wire :ff_sctag_dbgbus_out_si, width: 41

  instance :ff_sctag_dbgbus_out, DffS5, SIZE: 41
  port :dbgbus_c3 => [:ff_sctag_dbgbus_out, :din]
  port :rclk => [:ff_sctag_dbgbus_out, :clk]
  port [:ff_sctag_dbgbus_out, :q] => :ff_sctag_dbgbus_out_q
  port :se => [:ff_sctag_dbgbus_out, :se]
  port :ff_sctag_dbgbus_out_si => [:ff_sctag_dbgbus_out, :si]

  behavior do
    dbgbus_c3 <= cat(l2_dbg_en, arbctl_dbgdp_inst_vld_c3, arbdec_dbgdp_inst_c3, arbdp_dbg_addr_c3)
    sctag_dbgbus_out <= ff_sctag_dbgbus_out_q
    ff_sctag_dbgbus_out_si <= lit(0, width: 41)
    so <= lit(0, width: 1)
  end
end
