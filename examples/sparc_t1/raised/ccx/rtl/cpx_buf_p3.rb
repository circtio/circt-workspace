# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_buf_p3.v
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

# design/sys/iop/ccx/rtl/cpx_buf_p3.v:37 (fixed configuration)
class CpxBufP3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_buf_p3"
  end

  output :scache3_cpx_req_bufp3_cq, width: 8
  output :scache3_cpx_atom_bufp3_cq
  output :io_cpx_req_bufp3_cq, width: 8
  output :cpx_scache3_grant_bufp3_ca_l, width: 8
  output :cpx_spc5_data_rdy_bufp3_cx
  output :cpx_spc6_data_rdy_bufp3_cx
  output :cpx_spc7_data_rdy_bufp3_cx
  output :arbcp0_cpxdp_grant_bufp3_ca_l_5
  output :arbcp0_cpxdp_q0_hold_bufp3_ca_5
  output :arbcp0_cpxdp_qsel0_bufp3_ca_l_5
  output :arbcp0_cpxdp_qsel1_bufp3_ca_5
  output :arbcp0_cpxdp_shift_bufp3_cx_l_5
  output :arbcp1_cpxdp_grant_bufp3_ca_l_5
  output :arbcp1_cpxdp_q0_hold_bufp3_ca_5
  output :arbcp1_cpxdp_qsel0_bufp3_ca_l_5
  output :arbcp1_cpxdp_qsel1_bufp3_ca_5
  output :arbcp1_cpxdp_shift_bufp3_cx_l_5
  output :arbcp2_cpxdp_grant_bufp3_ca_l_5
  output :arbcp2_cpxdp_q0_hold_bufp3_ca_5
  output :arbcp2_cpxdp_qsel0_bufp3_ca_l_5
  output :arbcp2_cpxdp_qsel1_bufp3_ca_5
  output :arbcp2_cpxdp_shift_bufp3_cx_l_5
  output :arbcp3_cpxdp_grant_bufp3_ca_l_5
  output :arbcp3_cpxdp_q0_hold_bufp3_ca_5
  output :arbcp3_cpxdp_qsel0_bufp3_ca_l_5
  output :arbcp3_cpxdp_qsel1_bufp3_ca_5
  output :arbcp3_cpxdp_shift_bufp3_cx_l_5
  output :arbcp4_cpxdp_grant_bufp3_ca_l_5
  output :arbcp4_cpxdp_q0_hold_bufp3_ca_5
  output :arbcp4_cpxdp_qsel0_bufp3_ca_l_5
  output :arbcp4_cpxdp_qsel1_bufp3_ca_5
  output :arbcp4_cpxdp_shift_bufp3_cx_l_5
  output :arbcp5_cpxdp_grant_bufp3_ca_l_5
  output :arbcp5_cpxdp_q0_hold_bufp3_ca_5
  output :arbcp5_cpxdp_qsel0_bufp3_ca_l_5
  output :arbcp5_cpxdp_qsel1_bufp3_ca_5
  output :arbcp5_cpxdp_shift_bufp3_cx_l_5
  output :arbcp6_cpxdp_grant_bufp3_ca_l_5
  output :arbcp6_cpxdp_q0_hold_bufp3_ca_5
  output :arbcp6_cpxdp_qsel0_bufp3_ca_l_5
  output :arbcp6_cpxdp_qsel1_bufp3_ca_5
  output :arbcp6_cpxdp_shift_bufp3_cx_l_5
  output :arbcp7_cpxdp_grant_bufp3_ca_l_5
  output :arbcp7_cpxdp_q0_hold_bufp3_ca_5
  output :arbcp7_cpxdp_qsel0_bufp3_ca_l_5
  output :arbcp7_cpxdp_qsel1_bufp3_ca_5
  output :arbcp7_cpxdp_shift_bufp3_cx_l_5
  output :arbcp0_cpxdp_grant_bufp3_ca_l_2
  output :arbcp0_cpxdp_q0_hold_bufp3_ca_2
  output :arbcp0_cpxdp_qsel0_bufp3_ca_l_2
  output :arbcp0_cpxdp_qsel1_bufp3_ca_2
  output :arbcp0_cpxdp_shift_bufp3_cx_l_2
  output :arbcp1_cpxdp_grant_bufp3_ca_l_2
  output :arbcp1_cpxdp_q0_hold_bufp3_ca_2
  output :arbcp1_cpxdp_qsel0_bufp3_ca_l_2
  output :arbcp1_cpxdp_qsel1_bufp3_ca_2
  output :arbcp1_cpxdp_shift_bufp3_cx_l_2
  output :arbcp2_cpxdp_grant_bufp3_ca_l_2
  output :arbcp2_cpxdp_q0_hold_bufp3_ca_2
  output :arbcp2_cpxdp_qsel0_bufp3_ca_l_2
  output :arbcp2_cpxdp_qsel1_bufp3_ca_2
  output :arbcp2_cpxdp_shift_bufp3_cx_l_2
  output :arbcp3_cpxdp_grant_bufp3_ca_l_2
  output :arbcp3_cpxdp_q0_hold_bufp3_ca_2
  output :arbcp3_cpxdp_qsel0_bufp3_ca_l_2
  output :arbcp3_cpxdp_qsel1_bufp3_ca_2
  output :arbcp3_cpxdp_shift_bufp3_cx_l_2
  output :arbcp4_cpxdp_grant_bufp3_ca_l_2
  output :arbcp4_cpxdp_q0_hold_bufp3_ca_2
  output :arbcp4_cpxdp_qsel0_bufp3_ca_l_2
  output :arbcp4_cpxdp_qsel1_bufp3_ca_2
  output :arbcp4_cpxdp_shift_bufp3_cx_l_2
  output :arbcp5_cpxdp_grant_bufp3_ca_l_2
  output :arbcp5_cpxdp_q0_hold_bufp3_ca_2
  output :arbcp5_cpxdp_qsel0_bufp3_ca_l_2
  output :arbcp5_cpxdp_qsel1_bufp3_ca_2
  output :arbcp5_cpxdp_shift_bufp3_cx_l_2
  output :arbcp6_cpxdp_grant_bufp3_ca_l_2
  output :arbcp6_cpxdp_q0_hold_bufp3_ca_2
  output :arbcp6_cpxdp_qsel0_bufp3_ca_l_2
  output :arbcp6_cpxdp_qsel1_bufp3_ca_2
  output :arbcp6_cpxdp_shift_bufp3_cx_l_2
  output :arbcp7_cpxdp_grant_bufp3_ca_l_2
  output :arbcp7_cpxdp_q0_hold_bufp3_ca_2
  output :arbcp7_cpxdp_qsel0_bufp3_ca_l_2
  output :arbcp7_cpxdp_qsel1_bufp3_ca_2
  output :arbcp7_cpxdp_shift_bufp3_cx_l_2
  input :scache3_cpx_req_bufp4_cq, width: 8
  input :scache3_cpx_atom_bufp4_cq
  input :io_cpx_req_bufp4_cq, width: 8
  input :cpx_scache3_grant_ca, width: 8
  input :cpx_spc5_data_rdy_cx
  input :cpx_spc6_data_rdy_cx
  input :cpx_spc7_data_rdy_cx
  input :arbcp0_cpxdp_grant_arbbf_ca_5
  input :arbcp0_cpxdp_q0_hold_arbbf_ca_l_5
  input :arbcp0_cpxdp_qsel0_arbbf_ca_5
  input :arbcp0_cpxdp_qsel1_arbbf_ca_l_5
  input :arbcp0_cpxdp_shift_arbbf_cx_5
  input :arbcp1_cpxdp_grant_arbbf_ca_5
  input :arbcp1_cpxdp_q0_hold_arbbf_ca_l_5
  input :arbcp1_cpxdp_qsel0_arbbf_ca_5
  input :arbcp1_cpxdp_qsel1_arbbf_ca_l_5
  input :arbcp1_cpxdp_shift_arbbf_cx_5
  input :arbcp2_cpxdp_grant_arbbf_ca_5
  input :arbcp2_cpxdp_q0_hold_arbbf_ca_l_5
  input :arbcp2_cpxdp_qsel0_arbbf_ca_5
  input :arbcp2_cpxdp_qsel1_arbbf_ca_l_5
  input :arbcp2_cpxdp_shift_arbbf_cx_5
  input :arbcp3_cpxdp_grant_arbbf_ca_5
  input :arbcp3_cpxdp_q0_hold_arbbf_ca_l_5
  input :arbcp3_cpxdp_qsel0_arbbf_ca_5
  input :arbcp3_cpxdp_qsel1_arbbf_ca_l_5
  input :arbcp3_cpxdp_shift_arbbf_cx_5
  input :arbcp4_cpxdp_grant_arbbf_ca_5
  input :arbcp4_cpxdp_q0_hold_arbbf_ca_l_5
  input :arbcp4_cpxdp_qsel0_arbbf_ca_5
  input :arbcp4_cpxdp_qsel1_arbbf_ca_l_5
  input :arbcp4_cpxdp_shift_arbbf_cx_5
  input :arbcp5_cpxdp_grant_arbbf_ca_5
  input :arbcp5_cpxdp_q0_hold_arbbf_ca_l_5
  input :arbcp5_cpxdp_qsel0_arbbf_ca_5
  input :arbcp5_cpxdp_qsel1_arbbf_ca_l_5
  input :arbcp5_cpxdp_shift_arbbf_cx_5
  input :arbcp6_cpxdp_grant_arbbf_ca_5
  input :arbcp6_cpxdp_q0_hold_arbbf_ca_l_5
  input :arbcp6_cpxdp_qsel0_arbbf_ca_5
  input :arbcp6_cpxdp_qsel1_arbbf_ca_l_5
  input :arbcp6_cpxdp_shift_arbbf_cx_5
  input :arbcp7_cpxdp_grant_arbbf_ca_5
  input :arbcp7_cpxdp_q0_hold_arbbf_ca_l_5
  input :arbcp7_cpxdp_qsel0_arbbf_ca_5
  input :arbcp7_cpxdp_qsel1_arbbf_ca_l_5
  input :arbcp7_cpxdp_shift_arbbf_cx_5
  input :arbcp0_cpxdp_grant_arbbf_ca_2
  input :arbcp0_cpxdp_q0_hold_arbbf_ca_l_2
  input :arbcp0_cpxdp_qsel0_arbbf_ca_2
  input :arbcp0_cpxdp_qsel1_arbbf_ca_l_2
  input :arbcp0_cpxdp_shift_arbbf_cx_2
  input :arbcp1_cpxdp_grant_arbbf_ca_2
  input :arbcp1_cpxdp_q0_hold_arbbf_ca_l_2
  input :arbcp1_cpxdp_qsel0_arbbf_ca_2
  input :arbcp1_cpxdp_qsel1_arbbf_ca_l_2
  input :arbcp1_cpxdp_shift_arbbf_cx_2
  input :arbcp2_cpxdp_grant_arbbf_ca_2
  input :arbcp2_cpxdp_q0_hold_arbbf_ca_l_2
  input :arbcp2_cpxdp_qsel0_arbbf_ca_2
  input :arbcp2_cpxdp_qsel1_arbbf_ca_l_2
  input :arbcp2_cpxdp_shift_arbbf_cx_2
  input :arbcp3_cpxdp_grant_arbbf_ca_2
  input :arbcp3_cpxdp_q0_hold_arbbf_ca_l_2
  input :arbcp3_cpxdp_qsel0_arbbf_ca_2
  input :arbcp3_cpxdp_qsel1_arbbf_ca_l_2
  input :arbcp3_cpxdp_shift_arbbf_cx_2
  input :arbcp4_cpxdp_grant_arbbf_ca_2
  input :arbcp4_cpxdp_q0_hold_arbbf_ca_l_2
  input :arbcp4_cpxdp_qsel0_arbbf_ca_2
  input :arbcp4_cpxdp_qsel1_arbbf_ca_l_2
  input :arbcp4_cpxdp_shift_arbbf_cx_2
  input :arbcp5_cpxdp_grant_arbbf_ca_2
  input :arbcp5_cpxdp_q0_hold_arbbf_ca_l_2
  input :arbcp5_cpxdp_qsel0_arbbf_ca_2
  input :arbcp5_cpxdp_qsel1_arbbf_ca_l_2
  input :arbcp5_cpxdp_shift_arbbf_cx_2
  input :arbcp6_cpxdp_grant_arbbf_ca_2
  input :arbcp6_cpxdp_q0_hold_arbbf_ca_l_2
  input :arbcp6_cpxdp_qsel0_arbbf_ca_2
  input :arbcp6_cpxdp_qsel1_arbbf_ca_l_2
  input :arbcp6_cpxdp_shift_arbbf_cx_2
  input :arbcp7_cpxdp_grant_arbbf_ca_2
  input :arbcp7_cpxdp_q0_hold_arbbf_ca_l_2
  input :arbcp7_cpxdp_qsel0_arbbf_ca_2
  input :arbcp7_cpxdp_qsel1_arbbf_ca_l_2
  input :arbcp7_cpxdp_shift_arbbf_cx_2

  behavior do
    scache3_cpx_req_bufp3_cq <= scache3_cpx_req_bufp4_cq
    scache3_cpx_atom_bufp3_cq <= scache3_cpx_atom_bufp4_cq
    io_cpx_req_bufp3_cq <= io_cpx_req_bufp4_cq
    cpx_scache3_grant_bufp3_ca_l <= (~cpx_scache3_grant_ca)
    cpx_spc5_data_rdy_bufp3_cx <= cpx_spc5_data_rdy_cx
    cpx_spc6_data_rdy_bufp3_cx <= cpx_spc6_data_rdy_cx
    cpx_spc7_data_rdy_bufp3_cx <= cpx_spc7_data_rdy_cx
    arbcp0_cpxdp_grant_bufp3_ca_l_5 <= (~arbcp0_cpxdp_grant_arbbf_ca_5)
    arbcp0_cpxdp_q0_hold_bufp3_ca_5 <= (~arbcp0_cpxdp_q0_hold_arbbf_ca_l_5)
    arbcp0_cpxdp_qsel0_bufp3_ca_l_5 <= (~arbcp0_cpxdp_qsel0_arbbf_ca_5)
    arbcp0_cpxdp_qsel1_bufp3_ca_5 <= (~arbcp0_cpxdp_qsel1_arbbf_ca_l_5)
    arbcp0_cpxdp_shift_bufp3_cx_l_5 <= (~arbcp0_cpxdp_shift_arbbf_cx_5)
    arbcp1_cpxdp_grant_bufp3_ca_l_5 <= (~arbcp1_cpxdp_grant_arbbf_ca_5)
    arbcp1_cpxdp_q0_hold_bufp3_ca_5 <= (~arbcp1_cpxdp_q0_hold_arbbf_ca_l_5)
    arbcp1_cpxdp_qsel0_bufp3_ca_l_5 <= (~arbcp1_cpxdp_qsel0_arbbf_ca_5)
    arbcp1_cpxdp_qsel1_bufp3_ca_5 <= (~arbcp1_cpxdp_qsel1_arbbf_ca_l_5)
    arbcp1_cpxdp_shift_bufp3_cx_l_5 <= (~arbcp1_cpxdp_shift_arbbf_cx_5)
    arbcp2_cpxdp_grant_bufp3_ca_l_5 <= (~arbcp2_cpxdp_grant_arbbf_ca_5)
    arbcp2_cpxdp_q0_hold_bufp3_ca_5 <= (~arbcp2_cpxdp_q0_hold_arbbf_ca_l_5)
    arbcp2_cpxdp_qsel0_bufp3_ca_l_5 <= (~arbcp2_cpxdp_qsel0_arbbf_ca_5)
    arbcp2_cpxdp_qsel1_bufp3_ca_5 <= (~arbcp2_cpxdp_qsel1_arbbf_ca_l_5)
    arbcp2_cpxdp_shift_bufp3_cx_l_5 <= (~arbcp2_cpxdp_shift_arbbf_cx_5)
    arbcp3_cpxdp_grant_bufp3_ca_l_5 <= (~arbcp3_cpxdp_grant_arbbf_ca_5)
    arbcp3_cpxdp_q0_hold_bufp3_ca_5 <= (~arbcp3_cpxdp_q0_hold_arbbf_ca_l_5)
    arbcp3_cpxdp_qsel0_bufp3_ca_l_5 <= (~arbcp3_cpxdp_qsel0_arbbf_ca_5)
    arbcp3_cpxdp_qsel1_bufp3_ca_5 <= (~arbcp3_cpxdp_qsel1_arbbf_ca_l_5)
    arbcp3_cpxdp_shift_bufp3_cx_l_5 <= (~arbcp3_cpxdp_shift_arbbf_cx_5)
    arbcp4_cpxdp_grant_bufp3_ca_l_5 <= (~arbcp4_cpxdp_grant_arbbf_ca_5)
    arbcp4_cpxdp_q0_hold_bufp3_ca_5 <= (~arbcp4_cpxdp_q0_hold_arbbf_ca_l_5)
    arbcp4_cpxdp_qsel0_bufp3_ca_l_5 <= (~arbcp4_cpxdp_qsel0_arbbf_ca_5)
    arbcp4_cpxdp_qsel1_bufp3_ca_5 <= (~arbcp4_cpxdp_qsel1_arbbf_ca_l_5)
    arbcp4_cpxdp_shift_bufp3_cx_l_5 <= (~arbcp4_cpxdp_shift_arbbf_cx_5)
    arbcp5_cpxdp_grant_bufp3_ca_l_5 <= (~arbcp5_cpxdp_grant_arbbf_ca_5)
    arbcp5_cpxdp_q0_hold_bufp3_ca_5 <= (~arbcp5_cpxdp_q0_hold_arbbf_ca_l_5)
    arbcp5_cpxdp_qsel0_bufp3_ca_l_5 <= (~arbcp5_cpxdp_qsel0_arbbf_ca_5)
    arbcp5_cpxdp_qsel1_bufp3_ca_5 <= (~arbcp5_cpxdp_qsel1_arbbf_ca_l_5)
    arbcp5_cpxdp_shift_bufp3_cx_l_5 <= (~arbcp5_cpxdp_shift_arbbf_cx_5)
    arbcp6_cpxdp_grant_bufp3_ca_l_5 <= (~arbcp6_cpxdp_grant_arbbf_ca_5)
    arbcp6_cpxdp_q0_hold_bufp3_ca_5 <= (~arbcp6_cpxdp_q0_hold_arbbf_ca_l_5)
    arbcp6_cpxdp_qsel0_bufp3_ca_l_5 <= (~arbcp6_cpxdp_qsel0_arbbf_ca_5)
    arbcp6_cpxdp_qsel1_bufp3_ca_5 <= (~arbcp6_cpxdp_qsel1_arbbf_ca_l_5)
    arbcp6_cpxdp_shift_bufp3_cx_l_5 <= (~arbcp6_cpxdp_shift_arbbf_cx_5)
    arbcp7_cpxdp_grant_bufp3_ca_l_5 <= (~arbcp7_cpxdp_grant_arbbf_ca_5)
    arbcp7_cpxdp_q0_hold_bufp3_ca_5 <= (~arbcp7_cpxdp_q0_hold_arbbf_ca_l_5)
    arbcp7_cpxdp_qsel0_bufp3_ca_l_5 <= (~arbcp7_cpxdp_qsel0_arbbf_ca_5)
    arbcp7_cpxdp_qsel1_bufp3_ca_5 <= (~arbcp7_cpxdp_qsel1_arbbf_ca_l_5)
    arbcp7_cpxdp_shift_bufp3_cx_l_5 <= (~arbcp7_cpxdp_shift_arbbf_cx_5)
    arbcp0_cpxdp_grant_bufp3_ca_l_2 <= (~arbcp0_cpxdp_grant_arbbf_ca_2)
    arbcp0_cpxdp_q0_hold_bufp3_ca_2 <= (~arbcp0_cpxdp_q0_hold_arbbf_ca_l_2)
    arbcp0_cpxdp_qsel0_bufp3_ca_l_2 <= (~arbcp0_cpxdp_qsel0_arbbf_ca_2)
    arbcp0_cpxdp_qsel1_bufp3_ca_2 <= (~arbcp0_cpxdp_qsel1_arbbf_ca_l_2)
    arbcp0_cpxdp_shift_bufp3_cx_l_2 <= (~arbcp0_cpxdp_shift_arbbf_cx_2)
    arbcp1_cpxdp_grant_bufp3_ca_l_2 <= (~arbcp1_cpxdp_grant_arbbf_ca_2)
    arbcp1_cpxdp_q0_hold_bufp3_ca_2 <= (~arbcp1_cpxdp_q0_hold_arbbf_ca_l_2)
    arbcp1_cpxdp_qsel0_bufp3_ca_l_2 <= (~arbcp1_cpxdp_qsel0_arbbf_ca_2)
    arbcp1_cpxdp_qsel1_bufp3_ca_2 <= (~arbcp1_cpxdp_qsel1_arbbf_ca_l_2)
    arbcp1_cpxdp_shift_bufp3_cx_l_2 <= (~arbcp1_cpxdp_shift_arbbf_cx_2)
    arbcp2_cpxdp_grant_bufp3_ca_l_2 <= (~arbcp2_cpxdp_grant_arbbf_ca_2)
    arbcp2_cpxdp_q0_hold_bufp3_ca_2 <= (~arbcp2_cpxdp_q0_hold_arbbf_ca_l_2)
    arbcp2_cpxdp_qsel0_bufp3_ca_l_2 <= (~arbcp2_cpxdp_qsel0_arbbf_ca_2)
    arbcp2_cpxdp_qsel1_bufp3_ca_2 <= (~arbcp2_cpxdp_qsel1_arbbf_ca_l_2)
    arbcp2_cpxdp_shift_bufp3_cx_l_2 <= (~arbcp2_cpxdp_shift_arbbf_cx_2)
    arbcp3_cpxdp_grant_bufp3_ca_l_2 <= (~arbcp3_cpxdp_grant_arbbf_ca_2)
    arbcp3_cpxdp_q0_hold_bufp3_ca_2 <= (~arbcp3_cpxdp_q0_hold_arbbf_ca_l_2)
    arbcp3_cpxdp_qsel0_bufp3_ca_l_2 <= (~arbcp3_cpxdp_qsel0_arbbf_ca_2)
    arbcp3_cpxdp_qsel1_bufp3_ca_2 <= (~arbcp3_cpxdp_qsel1_arbbf_ca_l_2)
    arbcp3_cpxdp_shift_bufp3_cx_l_2 <= (~arbcp3_cpxdp_shift_arbbf_cx_2)
    arbcp4_cpxdp_grant_bufp3_ca_l_2 <= (~arbcp4_cpxdp_grant_arbbf_ca_2)
    arbcp4_cpxdp_q0_hold_bufp3_ca_2 <= (~arbcp4_cpxdp_q0_hold_arbbf_ca_l_2)
    arbcp4_cpxdp_qsel0_bufp3_ca_l_2 <= (~arbcp4_cpxdp_qsel0_arbbf_ca_2)
    arbcp4_cpxdp_qsel1_bufp3_ca_2 <= (~arbcp4_cpxdp_qsel1_arbbf_ca_l_2)
    arbcp4_cpxdp_shift_bufp3_cx_l_2 <= (~arbcp4_cpxdp_shift_arbbf_cx_2)
    arbcp5_cpxdp_grant_bufp3_ca_l_2 <= (~arbcp5_cpxdp_grant_arbbf_ca_2)
    arbcp5_cpxdp_q0_hold_bufp3_ca_2 <= (~arbcp5_cpxdp_q0_hold_arbbf_ca_l_2)
    arbcp5_cpxdp_qsel0_bufp3_ca_l_2 <= (~arbcp5_cpxdp_qsel0_arbbf_ca_2)
    arbcp5_cpxdp_qsel1_bufp3_ca_2 <= (~arbcp5_cpxdp_qsel1_arbbf_ca_l_2)
    arbcp5_cpxdp_shift_bufp3_cx_l_2 <= (~arbcp5_cpxdp_shift_arbbf_cx_2)
    arbcp6_cpxdp_grant_bufp3_ca_l_2 <= (~arbcp6_cpxdp_grant_arbbf_ca_2)
    arbcp6_cpxdp_q0_hold_bufp3_ca_2 <= (~arbcp6_cpxdp_q0_hold_arbbf_ca_l_2)
    arbcp6_cpxdp_qsel0_bufp3_ca_l_2 <= (~arbcp6_cpxdp_qsel0_arbbf_ca_2)
    arbcp6_cpxdp_qsel1_bufp3_ca_2 <= (~arbcp6_cpxdp_qsel1_arbbf_ca_l_2)
    arbcp6_cpxdp_shift_bufp3_cx_l_2 <= (~arbcp6_cpxdp_shift_arbbf_cx_2)
    arbcp7_cpxdp_grant_bufp3_ca_l_2 <= (~arbcp7_cpxdp_grant_arbbf_ca_2)
    arbcp7_cpxdp_q0_hold_bufp3_ca_2 <= (~arbcp7_cpxdp_q0_hold_arbbf_ca_l_2)
    arbcp7_cpxdp_qsel0_bufp3_ca_l_2 <= (~arbcp7_cpxdp_qsel0_arbbf_ca_2)
    arbcp7_cpxdp_qsel1_bufp3_ca_2 <= (~arbcp7_cpxdp_qsel1_arbbf_ca_l_2)
    arbcp7_cpxdp_shift_bufp3_cx_l_2 <= (~arbcp7_cpxdp_shift_arbbf_cx_2)
  end
end
