# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_spc_rpt.v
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

# design/sys/iop/sparc/rtl/cpx_spc_rpt.v:26 (fixed configuration)
class CpxSpcRpt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "cpx_spc_rpt"
  end

  output :so
  output :cpx_spc_data_cx3, width: 145
  output :cpx_spc_data_rdy_cx3
  output :cpx_spc_data_cx3_b144to140, width: 5
  output :cpx_spc_data_cx3_b120to118, width: 3
  output :cpx_spc_data_cx3_b0
  output :cpx_spc_data_cx3_b4
  output :cpx_spc_data_cx3_b8
  output :cpx_spc_data_cx3_b12
  output :cpx_spc_data_cx3_b16
  output :cpx_spc_data_cx3_b20
  output :cpx_spc_data_cx3_b24
  output :cpx_spc_data_cx3_b28
  output :cpx_spc_data_cx3_b32
  output :cpx_spc_data_cx3_b35
  output :cpx_spc_data_cx3_b38
  output :cpx_spc_data_cx3_b41
  output :cpx_spc_data_cx3_b44
  output :cpx_spc_data_cx3_b47
  output :cpx_spc_data_cx3_b50
  output :cpx_spc_data_cx3_b53
  output :cpx_spc_data_cx3_b56
  output :cpx_spc_data_cx3_b60
  output :cpx_spc_data_cx3_b64
  output :cpx_spc_data_cx3_b68
  output :cpx_spc_data_cx3_b72
  output :cpx_spc_data_cx3_b76
  output :cpx_spc_data_cx3_b80
  output :cpx_spc_data_cx3_b84
  output :cpx_spc_data_cx3_b88
  output :cpx_spc_data_cx3_b91
  output :cpx_spc_data_cx3_b94
  output :cpx_spc_data_cx3_b97
  output :cpx_spc_data_cx3_b100
  output :cpx_spc_data_cx3_b103
  output :cpx_spc_data_cx3_b106
  output :cpx_spc_data_cx3_b109
  input :rclk
  input :si
  input :se
  input :cpx_spc_data_cx2, width: 145
  input :cpx_spc_data_rdy_cx2

  sequential clock: :rclk do
    cpx_spc_data_cx3 <= cpx_spc_data_cx2
    cpx_spc_data_rdy_cx3 <= cpx_spc_data_rdy_cx2
  end

  behavior do
    cpx_spc_data_cx3_b144to140 <= cpx_spc_data_cx3[144..140]
    cpx_spc_data_cx3_b120to118 <= cpx_spc_data_cx3[120..118]
    cpx_spc_data_cx3_b0 <= cpx_spc_data_cx3[0]
    cpx_spc_data_cx3_b4 <= cpx_spc_data_cx3[4]
    cpx_spc_data_cx3_b8 <= cpx_spc_data_cx3[8]
    cpx_spc_data_cx3_b12 <= cpx_spc_data_cx3[12]
    cpx_spc_data_cx3_b16 <= cpx_spc_data_cx3[16]
    cpx_spc_data_cx3_b20 <= cpx_spc_data_cx3[20]
    cpx_spc_data_cx3_b24 <= cpx_spc_data_cx3[24]
    cpx_spc_data_cx3_b28 <= cpx_spc_data_cx3[28]
    cpx_spc_data_cx3_b32 <= cpx_spc_data_cx3[32]
    cpx_spc_data_cx3_b35 <= cpx_spc_data_cx3[35]
    cpx_spc_data_cx3_b38 <= cpx_spc_data_cx3[38]
    cpx_spc_data_cx3_b41 <= cpx_spc_data_cx3[41]
    cpx_spc_data_cx3_b44 <= cpx_spc_data_cx3[44]
    cpx_spc_data_cx3_b47 <= cpx_spc_data_cx3[47]
    cpx_spc_data_cx3_b50 <= cpx_spc_data_cx3[50]
    cpx_spc_data_cx3_b53 <= cpx_spc_data_cx3[53]
    cpx_spc_data_cx3_b56 <= cpx_spc_data_cx3[56]
    cpx_spc_data_cx3_b60 <= cpx_spc_data_cx3[60]
    cpx_spc_data_cx3_b64 <= cpx_spc_data_cx3[64]
    cpx_spc_data_cx3_b68 <= cpx_spc_data_cx3[68]
    cpx_spc_data_cx3_b72 <= cpx_spc_data_cx3[72]
    cpx_spc_data_cx3_b76 <= cpx_spc_data_cx3[76]
    cpx_spc_data_cx3_b80 <= cpx_spc_data_cx3[80]
    cpx_spc_data_cx3_b84 <= cpx_spc_data_cx3[84]
    cpx_spc_data_cx3_b88 <= cpx_spc_data_cx3[88]
    cpx_spc_data_cx3_b91 <= cpx_spc_data_cx3[91]
    cpx_spc_data_cx3_b94 <= cpx_spc_data_cx3[94]
    cpx_spc_data_cx3_b97 <= cpx_spc_data_cx3[97]
    cpx_spc_data_cx3_b100 <= cpx_spc_data_cx3[100]
    cpx_spc_data_cx3_b103 <= cpx_spc_data_cx3[103]
    cpx_spc_data_cx3_b106 <= cpx_spc_data_cx3[106]
    cpx_spc_data_cx3_b109 <= cpx_spc_data_cx3[109]
    so <= lit(0, width: 1)
  end
end
