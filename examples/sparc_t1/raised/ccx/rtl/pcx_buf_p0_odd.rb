# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_buf_p0_odd.v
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

# design/sys/iop/ccx/rtl/pcx_buf_p0_odd.v:36 (fixed configuration)
class PcxBufP0Odd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_buf_p0_odd"
  end

  output :arbpc1_pcxdp_grant_pa
  output :arbpc1_pcxdp_q0_hold_pa_l
  output :arbpc1_pcxdp_qsel0_pa
  output :arbpc1_pcxdp_qsel1_pa_l
  output :arbpc1_pcxdp_shift_px
  output :arbpc3_pcxdp_grant_pa
  output :arbpc3_pcxdp_q0_hold_pa_l
  output :arbpc3_pcxdp_qsel0_pa
  output :arbpc3_pcxdp_qsel1_pa_l
  output :arbpc3_pcxdp_shift_px
  output :arbpc4_pcxdp_grant_pa
  output :arbpc4_pcxdp_q0_hold_pa_l
  output :arbpc4_pcxdp_qsel0_pa
  output :arbpc4_pcxdp_qsel1_pa_l
  output :arbpc4_pcxdp_shift_px
  output :sctag1_pcx_stall_bufp0odd_pq
  input :arbpc1_pcxdp_grant_bufp1_pa_l
  input :arbpc1_pcxdp_q0_hold_bufp1_pa
  input :arbpc1_pcxdp_qsel0_bufp1_pa_l
  input :arbpc1_pcxdp_qsel1_bufp1_pa
  input :arbpc1_pcxdp_shift_bufp1_px_l
  input :arbpc3_pcxdp_grant_bufp1_pa_l
  input :arbpc3_pcxdp_q0_hold_bufp1_pa
  input :arbpc3_pcxdp_qsel0_bufp1_pa_l
  input :arbpc3_pcxdp_qsel1_bufp1_pa
  input :arbpc3_pcxdp_shift_bufp1_px_l
  input :arbpc4_pcxdp_grant_bufp1_pa_l
  input :arbpc4_pcxdp_q0_hold_bufp1_pa
  input :arbpc4_pcxdp_qsel0_bufp1_pa_l
  input :arbpc4_pcxdp_qsel1_bufp1_pa
  input :arbpc4_pcxdp_shift_bufp1_px_l
  input :sctag1_pcx_stall_pq

  behavior do
    arbpc1_pcxdp_grant_pa <= (~arbpc1_pcxdp_grant_bufp1_pa_l)
    arbpc1_pcxdp_q0_hold_pa_l <= (~arbpc1_pcxdp_q0_hold_bufp1_pa)
    arbpc1_pcxdp_qsel0_pa <= (~arbpc1_pcxdp_qsel0_bufp1_pa_l)
    arbpc1_pcxdp_qsel1_pa_l <= (~arbpc1_pcxdp_qsel1_bufp1_pa)
    arbpc1_pcxdp_shift_px <= (~arbpc1_pcxdp_shift_bufp1_px_l)
    arbpc3_pcxdp_grant_pa <= (~arbpc3_pcxdp_grant_bufp1_pa_l)
    arbpc3_pcxdp_q0_hold_pa_l <= (~arbpc3_pcxdp_q0_hold_bufp1_pa)
    arbpc3_pcxdp_qsel0_pa <= (~arbpc3_pcxdp_qsel0_bufp1_pa_l)
    arbpc3_pcxdp_qsel1_pa_l <= (~arbpc3_pcxdp_qsel1_bufp1_pa)
    arbpc3_pcxdp_shift_px <= (~arbpc3_pcxdp_shift_bufp1_px_l)
    arbpc4_pcxdp_grant_pa <= (~arbpc4_pcxdp_grant_bufp1_pa_l)
    arbpc4_pcxdp_q0_hold_pa_l <= (~arbpc4_pcxdp_q0_hold_bufp1_pa)
    arbpc4_pcxdp_qsel0_pa <= (~arbpc4_pcxdp_qsel0_bufp1_pa_l)
    arbpc4_pcxdp_qsel1_pa_l <= (~arbpc4_pcxdp_qsel1_bufp1_pa)
    arbpc4_pcxdp_shift_px <= (~arbpc4_pcxdp_shift_bufp1_px_l)
    sctag1_pcx_stall_bufp0odd_pq <= sctag1_pcx_stall_pq
  end
end
