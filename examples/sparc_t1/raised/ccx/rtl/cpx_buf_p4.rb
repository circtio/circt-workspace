# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_buf_p4.v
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

# design/sys/iop/ccx/rtl/cpx_buf_p4.v:37 (fixed configuration)
class CpxBufP4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_buf_p4"
  end

  output :scache3_cpx_req_bufp4_cq, width: 8
  output :scache3_cpx_atom_bufp4_cq
  output :io_cpx_req_bufp4_cq, width: 8
  output :cpx_scache3_grant_bufp4_ca, width: 8
  output :cpx_spc7_data_rdy_bufp4_cx
  input :scache3_cpx_req_bufpt_cq_l, width: 8
  input :scache3_cpx_atom_bufpt_cq_l
  input :io_cpx_req_bufpt_cq_l, width: 8
  input :cpx_scache3_grant_bufp3_ca_l, width: 8
  input :cpx_spc7_data_rdy_bufp3_cx

  behavior do
    scache3_cpx_req_bufp4_cq <= (~scache3_cpx_req_bufpt_cq_l)
    scache3_cpx_atom_bufp4_cq <= (~scache3_cpx_atom_bufpt_cq_l)
    io_cpx_req_bufp4_cq <= (~io_cpx_req_bufpt_cq_l)
    cpx_scache3_grant_bufp4_ca <= (~cpx_scache3_grant_bufp3_ca_l)
    cpx_spc7_data_rdy_bufp4_cx <= cpx_spc7_data_rdy_bufp3_cx
  end
end
