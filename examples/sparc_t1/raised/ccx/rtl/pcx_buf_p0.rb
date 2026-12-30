# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_buf_p0.v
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

# design/sys/iop/ccx/rtl/pcx_buf_p0.v:36 (fixed configuration)
class PcxBufP0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_buf_p0"
  end

  output :pcx_spc0_grant_bufp0_pa, width: 5
  output :spc0_pcx_req_bufp0_pq, width: 5
  output :spc0_pcx_atom_bufp0_pq
  output :spc1_pcx_req_bufp0_pq, width: 5
  output :spc1_pcx_atom_bufp0_pq
  input :spc0_pcx_req_bufpt_pq_l, width: 5
  input :spc0_pcx_atom_bufpt_pq_l
  input :spc1_pcx_req_bufpt_pq_l, width: 5
  input :spc1_pcx_atom_bufpt_pq_l
  input :pcx_spc0_grant_bufp1_pa_l, width: 5

  behavior do
    spc0_pcx_req_bufp0_pq <= (~spc0_pcx_req_bufpt_pq_l)
    spc0_pcx_atom_bufp0_pq <= (~spc0_pcx_atom_bufpt_pq_l)
    pcx_spc0_grant_bufp0_pa <= (~pcx_spc0_grant_bufp1_pa_l)
    spc1_pcx_req_bufp0_pq <= (~spc1_pcx_req_bufpt_pq_l)
    spc1_pcx_atom_bufp0_pq <= (~spc1_pcx_atom_bufpt_pq_l)
  end
end
