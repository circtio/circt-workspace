# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_buf_p1.v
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

# design/sys/iop/ccx/rtl/pcx_buf_p1.v:37 (fixed configuration)
class PcxBufP1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_buf_p1"
  end

  output :scache0_pcx_stall_bufp1_pq
  output :spc0_pcx_req_bufp1_pq, width: 5
  output :spc0_pcx_atom_bufp1_pq
  output :spc1_pcx_req_bufp1_pq, width: 5
  output :spc1_pcx_atom_bufp1_pq
  output :spc2_pcx_req_bufp1_pq, width: 5
  output :spc2_pcx_atom_bufp1_pq
  output :spc3_pcx_req_bufp1_pq, width: 5
  output :spc3_pcx_atom_bufp1_pq
  output :spc4_pcx_req_bufp1_pq, width: 5
  output :spc4_pcx_atom_bufp1_pq
  output :pcx_spc0_grant_bufp1_pa_l, width: 5
  output :pcx_spc1_grant_bufp1_pa_l, width: 5
  output :pcx_spc2_grant_bufp1_pa_l, width: 5
  output :arbpc0_pcxdp_grant_bufp1_pa_l, width: 3
  output :arbpc0_pcxdp_q0_hold_bufp1_pa, width: 3
  output :arbpc0_pcxdp_qsel0_bufp1_pa_l, width: 3
  output :arbpc0_pcxdp_qsel1_bufp1_pa, width: 3
  output :arbpc0_pcxdp_shift_bufp1_px_l, width: 3
  output :arbpc1_pcxdp_grant_bufp1_pa_l, width: 3
  output :arbpc1_pcxdp_q0_hold_bufp1_pa, width: 3
  output :arbpc1_pcxdp_qsel0_bufp1_pa_l, width: 3
  output :arbpc1_pcxdp_qsel1_bufp1_pa, width: 3
  output :arbpc1_pcxdp_shift_bufp1_px_l, width: 3
  output :arbpc2_pcxdp_grant_bufp1_pa_l, width: 3
  output :arbpc2_pcxdp_q0_hold_bufp1_pa, width: 3
  output :arbpc2_pcxdp_qsel0_bufp1_pa_l, width: 3
  output :arbpc2_pcxdp_qsel1_bufp1_pa, width: 3
  output :arbpc2_pcxdp_shift_bufp1_px_l, width: 3
  output :arbpc3_pcxdp_grant_bufp1_pa_l, width: 3
  output :arbpc3_pcxdp_q0_hold_bufp1_pa, width: 3
  output :arbpc3_pcxdp_qsel0_bufp1_pa_l, width: 3
  output :arbpc3_pcxdp_qsel1_bufp1_pa, width: 3
  output :arbpc3_pcxdp_shift_bufp1_px_l, width: 3
  output :arbpc4_pcxdp_grant_bufp1_pa_l, width: 3
  output :arbpc4_pcxdp_q0_hold_bufp1_pa, width: 3
  output :arbpc4_pcxdp_qsel0_bufp1_pa_l, width: 3
  output :arbpc4_pcxdp_qsel1_bufp1_pa, width: 3
  output :arbpc4_pcxdp_shift_bufp1_px_l, width: 3
  output :sctag1_pcx_stall_bufp1_pq
  input :scache0_pcx_stall_bufp0even_pq
  input :spc0_pcx_req_bufp0_pq, width: 5
  input :spc0_pcx_atom_bufp0_pq
  input :spc1_pcx_req_bufp0_pq, width: 5
  input :spc1_pcx_atom_bufp0_pq
  input :spc2_pcx_req_bufpt_pq_l, width: 5
  input :spc2_pcx_atom_bufpt_pq_l
  input :spc3_pcx_req_bufpt1_pq, width: 5
  input :spc3_pcx_atom_bufpt1_pq
  input :spc4_pcx_req_bufpt1_pq, width: 5
  input :spc4_pcx_atom_bufpt1_pq
  input :pcx_spc0_grant_pa, width: 5
  input :pcx_spc1_grant_pa, width: 5
  input :pcx_spc2_grant_pa, width: 5
  input :arbpc0_pcxdp_grant_arbbf_pa, width: 3
  input :arbpc0_pcxdp_q0_hold_arbbf_pa_l, width: 3
  input :arbpc0_pcxdp_qsel0_arbbf_pa, width: 3
  input :arbpc0_pcxdp_qsel1_arbbf_pa_l, width: 3
  input :arbpc0_pcxdp_shift_arbbf_px, width: 3
  input :arbpc1_pcxdp_grant_arbbf_pa, width: 3
  input :arbpc1_pcxdp_q0_hold_arbbf_pa_l, width: 3
  input :arbpc1_pcxdp_qsel0_arbbf_pa, width: 3
  input :arbpc1_pcxdp_qsel1_arbbf_pa_l, width: 3
  input :arbpc1_pcxdp_shift_arbbf_px, width: 3
  input :arbpc2_pcxdp_grant_arbbf_pa, width: 3
  input :arbpc2_pcxdp_q0_hold_arbbf_pa_l, width: 3
  input :arbpc2_pcxdp_qsel0_arbbf_pa, width: 3
  input :arbpc2_pcxdp_qsel1_arbbf_pa_l, width: 3
  input :arbpc2_pcxdp_shift_arbbf_px, width: 3
  input :arbpc3_pcxdp_grant_arbbf_pa, width: 3
  input :arbpc3_pcxdp_q0_hold_arbbf_pa_l, width: 3
  input :arbpc3_pcxdp_qsel0_arbbf_pa, width: 3
  input :arbpc3_pcxdp_qsel1_arbbf_pa_l, width: 3
  input :arbpc3_pcxdp_shift_arbbf_px, width: 3
  input :arbpc4_pcxdp_grant_arbbf_pa, width: 3
  input :arbpc4_pcxdp_q0_hold_arbbf_pa_l, width: 3
  input :arbpc4_pcxdp_qsel0_arbbf_pa, width: 3
  input :arbpc4_pcxdp_qsel1_arbbf_pa_l, width: 3
  input :arbpc4_pcxdp_shift_arbbf_px, width: 3
  input :sctag1_pcx_stall_bufp0odd_pq

  behavior do
    sctag1_pcx_stall_bufp1_pq <= sctag1_pcx_stall_bufp0odd_pq
    scache0_pcx_stall_bufp1_pq <= scache0_pcx_stall_bufp0even_pq
    spc0_pcx_req_bufp1_pq <= spc0_pcx_req_bufp0_pq
    spc0_pcx_atom_bufp1_pq <= spc0_pcx_atom_bufp0_pq
    spc1_pcx_req_bufp1_pq <= spc1_pcx_req_bufp0_pq
    spc1_pcx_atom_bufp1_pq <= spc1_pcx_atom_bufp0_pq
    spc2_pcx_req_bufp1_pq <= (~spc2_pcx_req_bufpt_pq_l)
    spc2_pcx_atom_bufp1_pq <= (~spc2_pcx_atom_bufpt_pq_l)
    spc3_pcx_req_bufp1_pq <= spc3_pcx_req_bufpt1_pq
    spc3_pcx_atom_bufp1_pq <= spc3_pcx_atom_bufpt1_pq
    spc4_pcx_req_bufp1_pq <= spc4_pcx_req_bufpt1_pq
    spc4_pcx_atom_bufp1_pq <= spc4_pcx_atom_bufpt1_pq
    pcx_spc0_grant_bufp1_pa_l <= (~pcx_spc0_grant_pa)
    pcx_spc1_grant_bufp1_pa_l <= (~pcx_spc1_grant_pa)
    pcx_spc2_grant_bufp1_pa_l <= (~pcx_spc2_grant_pa)
    arbpc0_pcxdp_grant_bufp1_pa_l <= (~arbpc0_pcxdp_grant_arbbf_pa)
    arbpc0_pcxdp_q0_hold_bufp1_pa <= (~arbpc0_pcxdp_q0_hold_arbbf_pa_l)
    arbpc0_pcxdp_qsel0_bufp1_pa_l <= (~arbpc0_pcxdp_qsel0_arbbf_pa)
    arbpc0_pcxdp_qsel1_bufp1_pa <= (~arbpc0_pcxdp_qsel1_arbbf_pa_l)
    arbpc0_pcxdp_shift_bufp1_px_l <= (~arbpc0_pcxdp_shift_arbbf_px)
    arbpc1_pcxdp_grant_bufp1_pa_l <= (~arbpc1_pcxdp_grant_arbbf_pa)
    arbpc1_pcxdp_q0_hold_bufp1_pa <= (~arbpc1_pcxdp_q0_hold_arbbf_pa_l)
    arbpc1_pcxdp_qsel0_bufp1_pa_l <= (~arbpc1_pcxdp_qsel0_arbbf_pa)
    arbpc1_pcxdp_qsel1_bufp1_pa <= (~arbpc1_pcxdp_qsel1_arbbf_pa_l)
    arbpc1_pcxdp_shift_bufp1_px_l <= (~arbpc1_pcxdp_shift_arbbf_px)
    arbpc2_pcxdp_grant_bufp1_pa_l <= (~arbpc2_pcxdp_grant_arbbf_pa)
    arbpc2_pcxdp_q0_hold_bufp1_pa <= (~arbpc2_pcxdp_q0_hold_arbbf_pa_l)
    arbpc2_pcxdp_qsel0_bufp1_pa_l <= (~arbpc2_pcxdp_qsel0_arbbf_pa)
    arbpc2_pcxdp_qsel1_bufp1_pa <= (~arbpc2_pcxdp_qsel1_arbbf_pa_l)
    arbpc2_pcxdp_shift_bufp1_px_l <= (~arbpc2_pcxdp_shift_arbbf_px)
    arbpc3_pcxdp_grant_bufp1_pa_l <= (~arbpc3_pcxdp_grant_arbbf_pa)
    arbpc3_pcxdp_q0_hold_bufp1_pa <= (~arbpc3_pcxdp_q0_hold_arbbf_pa_l)
    arbpc3_pcxdp_qsel0_bufp1_pa_l <= (~arbpc3_pcxdp_qsel0_arbbf_pa)
    arbpc3_pcxdp_qsel1_bufp1_pa <= (~arbpc3_pcxdp_qsel1_arbbf_pa_l)
    arbpc3_pcxdp_shift_bufp1_px_l <= (~arbpc3_pcxdp_shift_arbbf_px)
    arbpc4_pcxdp_grant_bufp1_pa_l <= (~arbpc4_pcxdp_grant_arbbf_pa)
    arbpc4_pcxdp_q0_hold_bufp1_pa <= (~arbpc4_pcxdp_q0_hold_arbbf_pa_l)
    arbpc4_pcxdp_qsel0_bufp1_pa_l <= (~arbpc4_pcxdp_qsel0_arbbf_pa)
    arbpc4_pcxdp_qsel1_bufp1_pa <= (~arbpc4_pcxdp_qsel1_arbbf_pa_l)
    arbpc4_pcxdp_shift_bufp1_px_l <= (~arbpc4_pcxdp_shift_arbbf_px)
  end
end
