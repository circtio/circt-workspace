# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_buf_p3.v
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

# design/sys/iop/ccx/rtl/pcx_buf_p3.v:38 (fixed configuration)
class PcxBufP3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_buf_p3"
  end

  output :scache3_pcx_stall_bufp3_pq
  output :spc7_pcx_req_bufp3_pq, width: 5
  output :spc7_pcx_atom_bufp3_pq
  output :spc6_pcx_req_bufp3_pq, width: 5
  output :spc6_pcx_atom_bufp3_pq
  output :spc5_pcx_req_bufp3_pq, width: 5
  output :spc5_pcx_atom_bufp3_pq
  output :pcx_spc5_grant_bufp3_pa_l, width: 5
  output :pcx_spc6_grant_bufp3_pa_l, width: 5
  output :pcx_spc7_grant_bufp3_pa_l, width: 5
  output :arbpc0_pcxdp_grant_bufp3_pa_l, width: 3
  output :arbpc0_pcxdp_q0_hold_bufp3_pa, width: 3
  output :arbpc0_pcxdp_qsel0_bufp3_pa_l, width: 3
  output :arbpc0_pcxdp_qsel1_bufp3_pa, width: 3
  output :arbpc0_pcxdp_shift_bufp3_px_l, width: 3
  output :arbpc1_pcxdp_grant_bufp3_pa_l, width: 3
  output :arbpc1_pcxdp_q0_hold_bufp3_pa, width: 3
  output :arbpc1_pcxdp_qsel0_bufp3_pa_l, width: 3
  output :arbpc1_pcxdp_qsel1_bufp3_pa, width: 3
  output :arbpc1_pcxdp_shift_bufp3_px_l, width: 3
  output :arbpc2_pcxdp_grant_bufp3_pa_l, width: 3
  output :arbpc2_pcxdp_q0_hold_bufp3_pa, width: 3
  output :arbpc2_pcxdp_qsel0_bufp3_pa_l, width: 3
  output :arbpc2_pcxdp_qsel1_bufp3_pa, width: 3
  output :arbpc2_pcxdp_shift_bufp3_px_l, width: 3
  output :arbpc3_pcxdp_grant_bufp3_pa_l, width: 3
  output :arbpc3_pcxdp_q0_hold_bufp3_pa, width: 3
  output :arbpc3_pcxdp_qsel0_bufp3_pa_l, width: 3
  output :arbpc3_pcxdp_qsel1_bufp3_pa, width: 3
  output :arbpc3_pcxdp_shift_bufp3_px_l, width: 3
  output :arbpc4_pcxdp_grant_bufp3_pa_l, width: 3
  output :arbpc4_pcxdp_q0_hold_bufp3_pa, width: 3
  output :arbpc4_pcxdp_qsel0_bufp3_pa_l, width: 3
  output :arbpc4_pcxdp_qsel1_bufp3_pa, width: 3
  output :arbpc4_pcxdp_shift_bufp3_px_l, width: 3
  input :scache3_pcx_stall_pq
  input :spc7_pcx_req_bufp4_pq, width: 5
  input :spc7_pcx_atom_bufp4_pq
  input :spc6_pcx_req_bufp4_pq, width: 5
  input :spc6_pcx_atom_bufp4_pq
  input :spc5_pcx_req_bufpt_pq_l, width: 5
  input :spc5_pcx_atom_bufpt_pq_l
  input :pcx_spc5_grant_pa, width: 5
  input :pcx_spc6_grant_pa, width: 5
  input :pcx_spc7_grant_pa, width: 5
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

  behavior do
    scache3_pcx_stall_bufp3_pq <= scache3_pcx_stall_pq
    spc7_pcx_req_bufp3_pq <= spc7_pcx_req_bufp4_pq
    spc7_pcx_atom_bufp3_pq <= spc7_pcx_atom_bufp4_pq
    spc6_pcx_req_bufp3_pq <= spc6_pcx_req_bufp4_pq
    spc6_pcx_atom_bufp3_pq <= spc6_pcx_atom_bufp4_pq
    spc5_pcx_req_bufp3_pq <= (~spc5_pcx_req_bufpt_pq_l)
    spc5_pcx_atom_bufp3_pq <= (~spc5_pcx_atom_bufpt_pq_l)
    pcx_spc5_grant_bufp3_pa_l <= (~pcx_spc5_grant_pa)
    pcx_spc6_grant_bufp3_pa_l <= (~pcx_spc6_grant_pa)
    pcx_spc7_grant_bufp3_pa_l <= (~pcx_spc7_grant_pa)
    arbpc0_pcxdp_grant_bufp3_pa_l <= (~arbpc0_pcxdp_grant_arbbf_pa)
    arbpc0_pcxdp_q0_hold_bufp3_pa <= (~arbpc0_pcxdp_q0_hold_arbbf_pa_l)
    arbpc0_pcxdp_qsel0_bufp3_pa_l <= (~arbpc0_pcxdp_qsel0_arbbf_pa)
    arbpc0_pcxdp_qsel1_bufp3_pa <= (~arbpc0_pcxdp_qsel1_arbbf_pa_l)
    arbpc0_pcxdp_shift_bufp3_px_l <= (~arbpc0_pcxdp_shift_arbbf_px)
    arbpc1_pcxdp_grant_bufp3_pa_l <= (~arbpc1_pcxdp_grant_arbbf_pa)
    arbpc1_pcxdp_q0_hold_bufp3_pa <= (~arbpc1_pcxdp_q0_hold_arbbf_pa_l)
    arbpc1_pcxdp_qsel0_bufp3_pa_l <= (~arbpc1_pcxdp_qsel0_arbbf_pa)
    arbpc1_pcxdp_qsel1_bufp3_pa <= (~arbpc1_pcxdp_qsel1_arbbf_pa_l)
    arbpc1_pcxdp_shift_bufp3_px_l <= (~arbpc1_pcxdp_shift_arbbf_px)
    arbpc2_pcxdp_grant_bufp3_pa_l <= (~arbpc2_pcxdp_grant_arbbf_pa)
    arbpc2_pcxdp_q0_hold_bufp3_pa <= (~arbpc2_pcxdp_q0_hold_arbbf_pa_l)
    arbpc2_pcxdp_qsel0_bufp3_pa_l <= (~arbpc2_pcxdp_qsel0_arbbf_pa)
    arbpc2_pcxdp_qsel1_bufp3_pa <= (~arbpc2_pcxdp_qsel1_arbbf_pa_l)
    arbpc2_pcxdp_shift_bufp3_px_l <= (~arbpc2_pcxdp_shift_arbbf_px)
    arbpc3_pcxdp_grant_bufp3_pa_l <= (~arbpc3_pcxdp_grant_arbbf_pa)
    arbpc3_pcxdp_q0_hold_bufp3_pa <= (~arbpc3_pcxdp_q0_hold_arbbf_pa_l)
    arbpc3_pcxdp_qsel0_bufp3_pa_l <= (~arbpc3_pcxdp_qsel0_arbbf_pa)
    arbpc3_pcxdp_qsel1_bufp3_pa <= (~arbpc3_pcxdp_qsel1_arbbf_pa_l)
    arbpc3_pcxdp_shift_bufp3_px_l <= (~arbpc3_pcxdp_shift_arbbf_px)
    arbpc4_pcxdp_grant_bufp3_pa_l <= (~arbpc4_pcxdp_grant_arbbf_pa)
    arbpc4_pcxdp_q0_hold_bufp3_pa <= (~arbpc4_pcxdp_q0_hold_arbbf_pa_l)
    arbpc4_pcxdp_qsel0_bufp3_pa_l <= (~arbpc4_pcxdp_qsel0_arbbf_pa)
    arbpc4_pcxdp_qsel1_bufp3_pa <= (~arbpc4_pcxdp_qsel1_arbbf_pa_l)
    arbpc4_pcxdp_shift_bufp3_px_l <= (~arbpc4_pcxdp_shift_arbbf_px)
  end
end
