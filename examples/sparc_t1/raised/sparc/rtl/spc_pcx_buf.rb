# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spc_pcx_buf.v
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

# design/sys/iop/sparc/rtl/spc_pcx_buf.v:24 (fixed configuration)
class SpcPcxBuf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spc_pcx_buf"
  end

  output :spc_pcx_data_pa, width: 124
  output :spc_pcx_atom_pq
  output :spc_pcx_req_pq, width: 5
  output :pcx_spc_grant_px_buf, width: 5
  input :spc_pcx_data_pa_buf, width: 124
  input :spc_pcx_atom_pq_buf
  input :spc_pcx_req_pq_buf, width: 5
  input :pcx_spc_grant_px, width: 5

  behavior do
    spc_pcx_req_pq <= spc_pcx_req_pq_buf
    spc_pcx_atom_pq <= spc_pcx_atom_pq_buf
    spc_pcx_data_pa <= spc_pcx_data_pa_buf
    pcx_spc_grant_px_buf <= pcx_spc_grant_px
  end
end
