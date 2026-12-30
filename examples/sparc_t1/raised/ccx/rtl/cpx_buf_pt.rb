# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_buf_pt.v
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

# design/sys/iop/ccx/rtl/cpx_buf_pt.v:38 (fixed configuration)
class CpxBufPt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_buf_pt"
  end

  output :out0_l, width: 8
  output :out1_l
  output :cpx_src_grant_cx, width: 8
  output :so
  input :in0, width: 8
  input :in1
  input :cpx_src_grant_ca, width: 8
  input :rclk
  input :si
  input :se

  wire :dff_ccx_com_src_q, width: 8
  wire :dff_ccx_com_src_se
  wire :dff_ccx_com_src_si, width: 8

  instance :dff_ccx_com_src, DffS99, SIZE: 8
  port :cpx_src_grant_ca => [:dff_ccx_com_src, :din]
  port :rclk => [:dff_ccx_com_src, :clk]
  port [:dff_ccx_com_src, :q] => :dff_ccx_com_src_q
  port :dff_ccx_com_src_se => [:dff_ccx_com_src, :se]
  port :dff_ccx_com_src_si => [:dff_ccx_com_src, :si]

  behavior do
    out0_l <= (~in0)
    out1_l <= (~in1)
    cpx_src_grant_cx <= dff_ccx_com_src_q
    dff_ccx_com_src_se <= lit(0, width: 1)
    dff_ccx_com_src_si <= lit(0, width: 8)
    so <= lit(0, width: 1)
  end
end
