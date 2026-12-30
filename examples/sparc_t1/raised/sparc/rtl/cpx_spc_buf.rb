# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_spc_buf.v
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

# design/sys/iop/sparc/rtl/cpx_spc_buf.v:25 (fixed configuration)
class CpxSpcBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_spc_buf"
  end

  output :cpx_spc_data_cx2_buf, width: 145
  output :cpx_spc_data_rdy_cx2_buf
  input :cpx_spc_data_cx2, width: 145
  input :cpx_spc_data_rdy_cx2

  behavior do
    cpx_spc_data_rdy_cx2_buf <= cpx_spc_data_rdy_cx2
    cpx_spc_data_cx2_buf <= cpx_spc_data_cx2
  end
end
