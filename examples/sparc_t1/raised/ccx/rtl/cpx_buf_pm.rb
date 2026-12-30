# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_buf_pm.v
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

# design/sys/iop/ccx/rtl/cpx_buf_pm.v:38 (fixed configuration)
class CpxBufPm < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_buf_pm"
  end

  output :cpx_scache_grant_bufpm_ca, width: 8
  output :scache_cpx_req_bufpm_cq, width: 8
  output :scache_cpx_atom_bufpm_cq
  input :cpx_scache_grant_ca, width: 8
  input :scache_cpx_req_bufpt_cq_l, width: 8
  input :scache_cpx_atom_bufpt_cq_l

  behavior do
    cpx_scache_grant_bufpm_ca <= cpx_scache_grant_ca
    scache_cpx_req_bufpm_cq <= (~scache_cpx_req_bufpt_cq_l)
    scache_cpx_atom_bufpm_cq <= (~scache_cpx_atom_bufpt_cq_l)
  end
end
