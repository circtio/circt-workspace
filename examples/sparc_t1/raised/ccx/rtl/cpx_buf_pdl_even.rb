# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_buf_pdl_even.v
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

# design/sys/iop/ccx/rtl/cpx_buf_pdl_even.v:38 (fixed configuration)
class CpxBufPdlEven < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_buf_pdl_even"
  end

  output :arbcp0_cpxdp_grant_ca
  output :arbcp0_cpxdp_q0_hold_ca_l
  output :arbcp0_cpxdp_qsel0_ca
  output :arbcp0_cpxdp_qsel1_ca_l
  output :arbcp0_cpxdp_shift_cx
  output :arbcp2_cpxdp_grant_ca
  output :arbcp2_cpxdp_q0_hold_ca_l
  output :arbcp2_cpxdp_qsel0_ca
  output :arbcp2_cpxdp_qsel1_ca_l
  output :arbcp2_cpxdp_shift_cx
  output :arbcp4_cpxdp_grant_ca
  output :arbcp4_cpxdp_q0_hold_ca_l
  output :arbcp4_cpxdp_qsel0_ca
  output :arbcp4_cpxdp_qsel1_ca_l
  output :arbcp4_cpxdp_shift_cx
  output :arbcp6_cpxdp_grant_ca
  output :arbcp6_cpxdp_q0_hold_ca_l
  output :arbcp6_cpxdp_qsel0_ca
  output :arbcp6_cpxdp_qsel1_ca_l
  output :arbcp6_cpxdp_shift_cx
  input :arbcp0_cpxdp_grant_bufp1_ca_l
  input :arbcp0_cpxdp_q0_hold_bufp1_ca
  input :arbcp0_cpxdp_qsel0_bufp1_ca_l
  input :arbcp0_cpxdp_qsel1_bufp1_ca
  input :arbcp0_cpxdp_shift_bufp1_cx_l
  input :arbcp2_cpxdp_grant_bufp1_ca_l
  input :arbcp2_cpxdp_q0_hold_bufp1_ca
  input :arbcp2_cpxdp_qsel0_bufp1_ca_l
  input :arbcp2_cpxdp_qsel1_bufp1_ca
  input :arbcp2_cpxdp_shift_bufp1_cx_l
  input :arbcp4_cpxdp_grant_bufp1_ca_l
  input :arbcp4_cpxdp_q0_hold_bufp1_ca
  input :arbcp4_cpxdp_qsel0_bufp1_ca_l
  input :arbcp4_cpxdp_qsel1_bufp1_ca
  input :arbcp4_cpxdp_shift_bufp1_cx_l
  input :arbcp6_cpxdp_grant_bufp1_ca_l
  input :arbcp6_cpxdp_q0_hold_bufp1_ca
  input :arbcp6_cpxdp_qsel0_bufp1_ca_l
  input :arbcp6_cpxdp_qsel1_bufp1_ca
  input :arbcp6_cpxdp_shift_bufp1_cx_l

  behavior do
    arbcp0_cpxdp_grant_ca <= (~arbcp0_cpxdp_grant_bufp1_ca_l)
    arbcp0_cpxdp_q0_hold_ca_l <= (~arbcp0_cpxdp_q0_hold_bufp1_ca)
    arbcp0_cpxdp_qsel0_ca <= (~arbcp0_cpxdp_qsel0_bufp1_ca_l)
    arbcp0_cpxdp_qsel1_ca_l <= (~arbcp0_cpxdp_qsel1_bufp1_ca)
    arbcp0_cpxdp_shift_cx <= (~arbcp0_cpxdp_shift_bufp1_cx_l)
    arbcp2_cpxdp_grant_ca <= (~arbcp2_cpxdp_grant_bufp1_ca_l)
    arbcp2_cpxdp_q0_hold_ca_l <= (~arbcp2_cpxdp_q0_hold_bufp1_ca)
    arbcp2_cpxdp_qsel0_ca <= (~arbcp2_cpxdp_qsel0_bufp1_ca_l)
    arbcp2_cpxdp_qsel1_ca_l <= (~arbcp2_cpxdp_qsel1_bufp1_ca)
    arbcp2_cpxdp_shift_cx <= (~arbcp2_cpxdp_shift_bufp1_cx_l)
    arbcp4_cpxdp_grant_ca <= (~arbcp4_cpxdp_grant_bufp1_ca_l)
    arbcp4_cpxdp_q0_hold_ca_l <= (~arbcp4_cpxdp_q0_hold_bufp1_ca)
    arbcp4_cpxdp_qsel0_ca <= (~arbcp4_cpxdp_qsel0_bufp1_ca_l)
    arbcp4_cpxdp_qsel1_ca_l <= (~arbcp4_cpxdp_qsel1_bufp1_ca)
    arbcp4_cpxdp_shift_cx <= (~arbcp4_cpxdp_shift_bufp1_cx_l)
    arbcp6_cpxdp_grant_ca <= (~arbcp6_cpxdp_grant_bufp1_ca_l)
    arbcp6_cpxdp_q0_hold_ca_l <= (~arbcp6_cpxdp_q0_hold_bufp1_ca)
    arbcp6_cpxdp_qsel0_ca <= (~arbcp6_cpxdp_qsel0_bufp1_ca_l)
    arbcp6_cpxdp_qsel1_ca_l <= (~arbcp6_cpxdp_qsel1_bufp1_ca)
    arbcp6_cpxdp_shift_cx <= (~arbcp6_cpxdp_shift_bufp1_cx_l)
  end
end
