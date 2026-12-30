# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_buf_pt.v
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

# design/sys/iop/ccx/rtl/pcx_buf_pt.v:38 (fixed configuration)
class PcxBufPt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_buf_pt"
  end

  output :out0_l, width: 5
  output :out1_l
  output :pcx_spc_grant_px, width: 5
  output :so
  input :in0, width: 5
  input :in1
  input :pcx_spc_grant_buf_pa, width: 5
  input :rclk
  input :si
  input :se

  wire :dff_ccx_com_spc_q, width: 5
  wire :dff_ccx_com_spc_se
  wire :dff_ccx_com_spc_si, width: 5

  instance :dff_ccx_com_spc, DffS101, SIZE: 5
  port :pcx_spc_grant_buf_pa => [:dff_ccx_com_spc, :din]
  port :rclk => [:dff_ccx_com_spc, :clk]
  port [:dff_ccx_com_spc, :q] => :dff_ccx_com_spc_q
  port :dff_ccx_com_spc_se => [:dff_ccx_com_spc, :se]
  port :dff_ccx_com_spc_si => [:dff_ccx_com_spc, :si]

  behavior do
    out0_l <= (~in0)
    out1_l <= (~in1)
    pcx_spc_grant_px <= dff_ccx_com_spc_q
    dff_ccx_com_spc_se <= lit(0, width: 1)
    dff_ccx_com_spc_si <= lit(0, width: 5)
    so <= lit(0, width: 1)
  end
end
