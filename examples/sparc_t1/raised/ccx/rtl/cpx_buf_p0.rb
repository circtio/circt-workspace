# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_buf_p0.v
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

# design/sys/iop/ccx/rtl/cpx_buf_p0.v:37 (fixed configuration)
class CpxBufP0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_buf_p0"
  end

  output :scache0_cpx_req_bufp0_cq, width: 8
  output :scache0_cpx_atom_bufp0_cq
  output :cpx_scache0_grant_bufp0_ca, width: 8
  output :cpx_spc0_data_rdy_bufp0_cx
  input :scache0_cpx_req_bufpt_cq_l, width: 8
  input :scache0_cpx_atom_bufpt_cq_l
  input :cpx_scache0_grant_bufp1_ca_l, width: 8
  input :cpx_spc0_data_rdy_bufp1_cx

  behavior do
    scache0_cpx_req_bufp0_cq <= (~scache0_cpx_req_bufpt_cq_l)
    scache0_cpx_atom_bufp0_cq <= (~scache0_cpx_atom_bufpt_cq_l)
    cpx_scache0_grant_bufp0_ca <= (~cpx_scache0_grant_bufp1_ca_l)
    cpx_spc0_data_rdy_bufp0_cx <= cpx_spc0_data_rdy_bufp1_cx
  end
end
