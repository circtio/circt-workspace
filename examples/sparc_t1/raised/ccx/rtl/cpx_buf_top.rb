# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx_buf_top.v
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

# design/sys/iop/ccx/rtl/cpx_buf_top.v:43 (fixed configuration)
class CpxBufTop < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_buf_top"
  end

  output :sctag3_cpx_data_buf_ca, width: 145
  output :sctag2_cpx_data_buf_ca, width: 145
  output :sctag1_cpx_data_buf_ca, width: 145
  output :sctag0_cpx_data_buf_ca, width: 145
  output :scache3_cpx_req_bufp3_cq, width: 8
  output :scache3_cpx_atom_bufp3_cq
  output :scache2_cpx_req_bufpm_cq, width: 8
  output :scache2_cpx_atom_bufpm_cq
  output :scache1_cpx_req_bufpm_cq, width: 8
  output :scache1_cpx_atom_bufpm_cq
  output :scache0_cpx_req_bufp1_cq, width: 8
  output :scache0_cpx_atom_bufp1_cq
  output :pt1_so_1
  output :io_cpx_req_bufp3_cq, width: 8
  output :io_cpx_req_buf1_io_cq, width: 8
  output :io_cpx_data_buf1_ca2, width: 145
  output :fp_cpx_req_bufp1_cq, width: 8
  output :fp_cpx_data_buf_ca, width: 145
  output :cpx_spc7_data_rdy_cx2
  output :cpx_spc7_data_cx2, width: 145
  output :cpx_spc6_data_rdy_cx2
  output :cpx_spc6_data_cx2, width: 145
  output :cpx_spc5_data_rdy_cx2
  output :cpx_spc5_data_cx2, width: 145
  output :cpx_spc4_data_rdy_cx2
  output :cpx_spc4_data_cx2, width: 145
  output :cpx_spc3_data_rdy_cx2
  output :cpx_spc3_data_cx2, width: 145
  output :cpx_spc2_data_rdy_cx2
  output :cpx_spc2_data_cx2, width: 145
  output :cpx_spc1_data_rdy_cx2
  output :cpx_spc1_data_cx2, width: 145
  output :cpx_spc0_data_rdy_cx2
  output :cpx_spc0_data_cx2, width: 145
  output :cpx_scache3_grant_cx, width: 8
  output :cpx_scache2_grant_cx, width: 8
  output :cpx_scache1_grant_cx, width: 8
  output :cpx_scache0_grant_cx, width: 8
  output :cpx_io_grant_cx2, width: 8
  output :cpx_buf_top_pt0_so_1
  output :arbcp7_cpxdp_shift_cx, width: 6
  output :arbcp7_cpxdp_qsel1_ca_l, width: 6
  output :arbcp7_cpxdp_qsel0_ca, width: 6
  output :arbcp7_cpxdp_q0_hold_ca_l, width: 6
  output :arbcp7_cpxdp_grant_ca, width: 6
  output :arbcp6_cpxdp_shift_cx, width: 6
  output :arbcp6_cpxdp_qsel1_ca_l, width: 6
  output :arbcp6_cpxdp_qsel0_ca, width: 6
  output :arbcp6_cpxdp_q0_hold_ca_l, width: 6
  output :arbcp6_cpxdp_grant_ca, width: 6
  output :arbcp5_cpxdp_shift_cx, width: 6
  output :arbcp5_cpxdp_qsel1_ca_l, width: 6
  output :arbcp5_cpxdp_qsel0_ca, width: 6
  output :arbcp5_cpxdp_q0_hold_ca_l, width: 6
  output :arbcp5_cpxdp_grant_ca, width: 6
  output :arbcp4_cpxdp_shift_cx, width: 6
  output :arbcp4_cpxdp_qsel1_ca_l, width: 6
  output :arbcp4_cpxdp_qsel0_ca, width: 6
  output :arbcp4_cpxdp_q0_hold_ca_l, width: 6
  output :arbcp4_cpxdp_grant_ca, width: 6
  output :arbcp3_cpxdp_shift_cx, width: 6
  output :arbcp3_cpxdp_qsel1_ca_l, width: 6
  output :arbcp3_cpxdp_qsel0_ca, width: 6
  output :arbcp3_cpxdp_q0_hold_ca_l, width: 6
  output :arbcp3_cpxdp_grant_ca, width: 6
  output :arbcp2_cpxdp_shift_cx, width: 6
  output :arbcp2_cpxdp_qsel1_ca_l, width: 6
  output :arbcp2_cpxdp_qsel0_ca, width: 6
  output :arbcp2_cpxdp_q0_hold_ca_l, width: 6
  output :arbcp2_cpxdp_grant_ca, width: 6
  output :arbcp1_cpxdp_shift_cx, width: 6
  output :arbcp1_cpxdp_qsel1_ca_l, width: 6
  output :arbcp1_cpxdp_qsel0_ca, width: 6
  output :arbcp1_cpxdp_q0_hold_ca_l, width: 6
  output :arbcp1_cpxdp_grant_ca, width: 6
  output :arbcp0_cpxdp_shift_cx, width: 6
  output :arbcp0_cpxdp_qsel1_ca_l, width: 6
  output :arbcp0_cpxdp_qsel0_ca, width: 6
  output :arbcp0_cpxdp_q0_hold_ca_l, width: 6
  output :arbcp0_cpxdp_grant_ca, width: 6
  input :si_1
  input :se_buf4_top
  input :se_buf4_bottom
  input :se_buf3_top
  input :se_buf2_top
  input :se_buf2_bottom
  input :se_buf0_middle
  input :sctag3_cpx_data_ca, width: 145
  input :sctag2_cpx_data_ca, width: 145
  input :sctag1_cpx_data_ca, width: 145
  input :sctag0_cpx_data_ca, width: 145
  input :scache3_cpx_req_cq, width: 8
  input :scache3_cpx_atom_cq
  input :scache2_cpx_req_cq, width: 8
  input :scache2_cpx_atom_cq
  input :scache1_cpx_req_cq, width: 8
  input :scache1_cpx_atom_cq
  input :scache0_cpx_req_cq, width: 8
  input :scache0_cpx_atom_cq
  input :rclk
  input :pcx_scache2_dat_px2_so_1
  input :io_cpx_req_cq, width: 8
  input :io_cpx_data_ca, width: 145
  input :fp_cpx_req_cq, width: 8
  input :fp_cpx_data_ca, width: 145
  input :cpx_spc7_data_rdy_cx
  input :cpx_spc7_data_cx_l, width: 145
  input :cpx_spc6_data_rdy_cx
  input :cpx_spc6_data_cx_l, width: 145
  input :cpx_spc5_data_rdy_cx
  input :cpx_spc5_data_cx_l, width: 145
  input :cpx_spc4_data_rdy_cx
  input :cpx_spc4_data_cx_l, width: 145
  input :cpx_spc3_data_rdy_cx
  input :cpx_spc3_data_cx_l, width: 145
  input :cpx_spc2_data_rdy_cx
  input :cpx_spc2_data_cx_l, width: 145
  input :cpx_spc1_data_rdy_cx
  input :cpx_spc1_data_cx_l, width: 145
  input :cpx_spc0_data_rdy_cx
  input :cpx_spc0_data_cx_l, width: 145
  input :cpx_scache3_grant_ca, width: 8
  input :cpx_scache2_grant_ca, width: 8
  input :cpx_scache1_grant_ca, width: 8
  input :cpx_scache0_grant_ca, width: 8
  input :cpx_io_grant_ca, width: 8
  input :arbcp7_cpxdp_shift_arbbf_cx, width: 6
  input :arbcp7_cpxdp_qsel1_arbbf_ca_l, width: 6
  input :arbcp7_cpxdp_qsel0_arbbf_ca, width: 6
  input :arbcp7_cpxdp_q0_hold_arbbf_ca_l, width: 6
  input :arbcp7_cpxdp_grant_arbbf_ca, width: 6
  input :arbcp6_cpxdp_shift_arbbf_cx, width: 6
  input :arbcp6_cpxdp_qsel1_arbbf_ca_l, width: 6
  input :arbcp6_cpxdp_qsel0_arbbf_ca, width: 6
  input :arbcp6_cpxdp_q0_hold_arbbf_ca_l, width: 6
  input :arbcp6_cpxdp_grant_arbbf_ca, width: 6
  input :arbcp5_cpxdp_shift_arbbf_cx, width: 6
  input :arbcp5_cpxdp_qsel1_arbbf_ca_l, width: 6
  input :arbcp5_cpxdp_qsel0_arbbf_ca, width: 6
  input :arbcp5_cpxdp_q0_hold_arbbf_ca_l, width: 6
  input :arbcp5_cpxdp_grant_arbbf_ca, width: 6
  input :arbcp4_cpxdp_shift_arbbf_cx, width: 6
  input :arbcp4_cpxdp_qsel1_arbbf_ca_l, width: 6
  input :arbcp4_cpxdp_qsel0_arbbf_ca, width: 6
  input :arbcp4_cpxdp_q0_hold_arbbf_ca_l, width: 6
  input :arbcp4_cpxdp_grant_arbbf_ca, width: 6
  input :arbcp3_cpxdp_shift_arbbf_cx, width: 6
  input :arbcp3_cpxdp_qsel1_arbbf_ca_l, width: 6
  input :arbcp3_cpxdp_qsel0_arbbf_ca, width: 6
  input :arbcp3_cpxdp_q0_hold_arbbf_ca_l, width: 6
  input :arbcp3_cpxdp_grant_arbbf_ca, width: 6
  input :arbcp2_cpxdp_shift_arbbf_cx, width: 6
  input :arbcp2_cpxdp_qsel1_arbbf_ca_l, width: 6
  input :arbcp2_cpxdp_qsel0_arbbf_ca, width: 6
  input :arbcp2_cpxdp_q0_hold_arbbf_ca_l, width: 6
  input :arbcp2_cpxdp_grant_arbbf_ca, width: 6
  input :arbcp1_cpxdp_shift_arbbf_cx, width: 6
  input :arbcp1_cpxdp_qsel1_arbbf_ca_l, width: 6
  input :arbcp1_cpxdp_qsel0_arbbf_ca, width: 6
  input :arbcp1_cpxdp_q0_hold_arbbf_ca_l, width: 6
  input :arbcp1_cpxdp_grant_arbbf_ca, width: 6
  input :arbcp0_cpxdp_shift_arbbf_cx, width: 6
  input :arbcp0_cpxdp_qsel1_arbbf_ca_l, width: 6
  input :arbcp0_cpxdp_qsel0_arbbf_ca, width: 6
  input :arbcp0_cpxdp_q0_hold_arbbf_ca_l, width: 6
  input :arbcp0_cpxdp_grant_arbbf_ca, width: 6

  wire :arbcp0_cpxdp_grant_bufp1_ca_l, width: 4
  wire :arbcp0_cpxdp_grant_bufp3_ca_l, width: 4
  wire :arbcp0_cpxdp_q0_hold_bufp1_ca, width: 4
  wire :arbcp0_cpxdp_q0_hold_bufp3_ca, width: 4
  wire :arbcp0_cpxdp_qsel0_bufp1_ca_l, width: 4
  wire :arbcp0_cpxdp_qsel0_bufp3_ca_l, width: 4
  wire :arbcp0_cpxdp_qsel1_bufp1_ca, width: 4
  wire :arbcp0_cpxdp_qsel1_bufp3_ca, width: 4
  wire :arbcp0_cpxdp_shift_bufp1_cx_l, width: 4
  wire :arbcp0_cpxdp_shift_bufp3_cx_l, width: 4
  wire :arbcp1_cpxdp_grant_bufp1_ca_l, width: 4
  wire :arbcp1_cpxdp_grant_bufp3_ca_l, width: 4
  wire :arbcp1_cpxdp_q0_hold_bufp1_ca, width: 4
  wire :arbcp1_cpxdp_q0_hold_bufp3_ca, width: 4
  wire :arbcp1_cpxdp_qsel0_bufp1_ca_l, width: 4
  wire :arbcp1_cpxdp_qsel0_bufp3_ca_l, width: 4
  wire :arbcp1_cpxdp_qsel1_bufp1_ca, width: 4
  wire :arbcp1_cpxdp_qsel1_bufp3_ca, width: 4
  wire :arbcp1_cpxdp_shift_bufp1_cx_l, width: 4
  wire :arbcp1_cpxdp_shift_bufp3_cx_l, width: 4
  wire :arbcp2_cpxdp_grant_bufp1_ca_l, width: 4
  wire :arbcp2_cpxdp_grant_bufp3_ca_l, width: 4
  wire :arbcp2_cpxdp_q0_hold_bufp1_ca, width: 4
  wire :arbcp2_cpxdp_q0_hold_bufp3_ca, width: 4
  wire :arbcp2_cpxdp_qsel0_bufp1_ca_l, width: 4
  wire :arbcp2_cpxdp_qsel0_bufp3_ca_l, width: 4
  wire :arbcp2_cpxdp_qsel1_bufp1_ca, width: 4
  wire :arbcp2_cpxdp_qsel1_bufp3_ca, width: 4
  wire :arbcp2_cpxdp_shift_bufp1_cx_l, width: 4
  wire :arbcp2_cpxdp_shift_bufp3_cx_l, width: 4
  wire :arbcp3_cpxdp_grant_bufp1_ca_l, width: 4
  wire :arbcp3_cpxdp_grant_bufp3_ca_l, width: 4
  wire :arbcp3_cpxdp_q0_hold_bufp1_ca, width: 4
  wire :arbcp3_cpxdp_q0_hold_bufp3_ca, width: 4
  wire :arbcp3_cpxdp_qsel0_bufp1_ca_l, width: 4
  wire :arbcp3_cpxdp_qsel0_bufp3_ca_l, width: 4
  wire :arbcp3_cpxdp_qsel1_bufp1_ca, width: 4
  wire :arbcp3_cpxdp_qsel1_bufp3_ca, width: 4
  wire :arbcp3_cpxdp_shift_bufp1_cx_l, width: 4
  wire :arbcp3_cpxdp_shift_bufp3_cx_l, width: 4
  wire :arbcp4_cpxdp_grant_bufp1_ca_l, width: 4
  wire :arbcp4_cpxdp_grant_bufp3_ca_l, width: 4
  wire :arbcp4_cpxdp_q0_hold_bufp1_ca, width: 4
  wire :arbcp4_cpxdp_q0_hold_bufp3_ca, width: 4
  wire :arbcp4_cpxdp_qsel0_bufp1_ca_l, width: 4
  wire :arbcp4_cpxdp_qsel0_bufp3_ca_l, width: 4
  wire :arbcp4_cpxdp_qsel1_bufp1_ca, width: 4
  wire :arbcp4_cpxdp_qsel1_bufp3_ca, width: 4
  wire :arbcp4_cpxdp_shift_bufp1_cx_l, width: 4
  wire :arbcp4_cpxdp_shift_bufp3_cx_l, width: 4
  wire :arbcp5_cpxdp_grant_bufp1_ca_l, width: 4
  wire :arbcp5_cpxdp_grant_bufp3_ca_l, width: 4
  wire :arbcp5_cpxdp_q0_hold_bufp1_ca, width: 4
  wire :arbcp5_cpxdp_q0_hold_bufp3_ca, width: 4
  wire :arbcp5_cpxdp_qsel0_bufp1_ca_l, width: 4
  wire :arbcp5_cpxdp_qsel0_bufp3_ca_l, width: 4
  wire :arbcp5_cpxdp_qsel1_bufp1_ca, width: 4
  wire :arbcp5_cpxdp_qsel1_bufp3_ca, width: 4
  wire :arbcp5_cpxdp_shift_bufp1_cx_l, width: 4
  wire :arbcp5_cpxdp_shift_bufp3_cx_l, width: 4
  wire :arbcp6_cpxdp_grant_bufp1_ca_l, width: 4
  wire :arbcp6_cpxdp_grant_bufp3_ca_l, width: 4
  wire :arbcp6_cpxdp_q0_hold_bufp1_ca, width: 4
  wire :arbcp6_cpxdp_q0_hold_bufp3_ca, width: 4
  wire :arbcp6_cpxdp_qsel0_bufp1_ca_l, width: 4
  wire :arbcp6_cpxdp_qsel0_bufp3_ca_l, width: 4
  wire :arbcp6_cpxdp_qsel1_bufp1_ca, width: 4
  wire :arbcp6_cpxdp_qsel1_bufp3_ca, width: 4
  wire :arbcp6_cpxdp_shift_bufp1_cx_l, width: 4
  wire :arbcp6_cpxdp_shift_bufp3_cx_l, width: 4
  wire :arbcp7_cpxdp_grant_bufp1_ca_l, width: 4
  wire :arbcp7_cpxdp_grant_bufp3_ca_l, width: 4
  wire :arbcp7_cpxdp_q0_hold_bufp1_ca, width: 4
  wire :arbcp7_cpxdp_q0_hold_bufp3_ca, width: 4
  wire :arbcp7_cpxdp_qsel0_bufp1_ca_l, width: 4
  wire :arbcp7_cpxdp_qsel0_bufp3_ca_l, width: 4
  wire :arbcp7_cpxdp_qsel1_bufp1_ca, width: 4
  wire :arbcp7_cpxdp_qsel1_bufp3_ca, width: 4
  wire :arbcp7_cpxdp_shift_bufp1_cx_l, width: 4
  wire :arbcp7_cpxdp_shift_bufp3_cx_l, width: 4
  wire :cpx_io_grant_buf1_io_ca, width: 8
  wire :cpx_io_grant_cx, width: 8
  wire :cpx_scache0_grant_bufp0_ca, width: 8
  wire :cpx_scache0_grant_bufp1_ca_l, width: 8
  wire :cpx_scache1_grant_bufpm_ca, width: 8
  wire :cpx_scache2_grant_bufpm_ca, width: 8
  wire :cpx_scache3_grant_bufp3_ca_l, width: 8
  wire :cpx_scache3_grant_bufp4_ca, width: 8
  wire :cpx_spc0_data_rdy_bufp0_cx
  wire :cpx_spc0_data_rdy_bufp1_cx
  wire :cpx_spc1_data_rdy_bufp1_cx
  wire :cpx_spc2_data_rdy_bufp1_cx
  wire :cpx_spc5_data_rdy_bufp3_cx
  wire :cpx_spc6_data_rdy_bufp3_cx
  wire :cpx_spc7_data_rdy_bufp3_cx
  wire :cpx_spc7_data_rdy_bufp4_cx
  wire :ff0_so_1
  wire :ff1_so_1
  wire :ff2_so_1
  wire :ff3_so_1
  wire :ff4_so_1
  wire :ff5_so_1
  wire :ff6_so_1
  wire :ff7_so_1
  wire :ff_io_grant_so_1
  wire :fp_cpx_data_buf1_ca, width: 145
  wire :fp_cpx_req_bufp0_cq, width: 8
  wire :fp_cpx_req_bufpt_cq_l, width: 8
  wire :fp_so_1
  wire :io_cpx_data_ca2, width: 145
  wire :io_cpx_req_bufp4_cq, width: 8
  wire :io_cpx_req_bufpt_cq_l, width: 8
  wire :io_cpx_req_cq2, width: 8
  wire :io_cpx_reqdata_ff_so_1
  wire :io_so_1
  wire :pt2_so_1
  wire :pt3_so_1
  wire :scache0_cpx_atom_bufp0_cq
  wire :scache0_cpx_atom_bufpt_cq_l
  wire :scache0_cpx_req_bufp0_cq, width: 8
  wire :scache0_cpx_req_bufpt_cq_l, width: 8
  wire :scache1_cpx_atom_bufpt_cq_l
  wire :scache1_cpx_req_bufpt_cq_l, width: 8
  wire :scache2_cpx_atom_bufpt_cq_l
  wire :scache2_cpx_req_bufpt_cq_l, width: 8
  wire :scache3_cpx_atom_bufp4_cq
  wire :scache3_cpx_atom_bufpt_cq_l
  wire :scache3_cpx_req_bufp4_cq, width: 8
  wire :scache3_cpx_req_bufpt_cq_l, width: 8
  wire :pm1_cpx_scache_grant_bufpm_ca, width: 8
  wire :pm1_scache_cpx_req_bufpm_cq, width: 8
  wire :pm2_cpx_scache_grant_bufpm_ca, width: 8
  wire :pm2_scache_cpx_req_bufpm_cq, width: 8
  wire :pm1_even_arbcp0_cpxdp_grant_ca
  wire :pm1_even_arbcp0_cpxdp_q0_hold_ca_l
  wire :pm1_even_arbcp0_cpxdp_qsel0_ca
  wire :pm1_even_arbcp0_cpxdp_qsel1_ca_l
  wire :pm1_even_arbcp0_cpxdp_shift_cx
  wire :pm1_even_arbcp2_cpxdp_grant_ca
  wire :pm1_even_arbcp2_cpxdp_q0_hold_ca_l
  wire :pm1_even_arbcp2_cpxdp_qsel0_ca
  wire :pm1_even_arbcp2_cpxdp_qsel1_ca_l
  wire :pm1_even_arbcp2_cpxdp_shift_cx
  wire :pm1_even_arbcp4_cpxdp_grant_ca
  wire :pm1_even_arbcp4_cpxdp_q0_hold_ca_l
  wire :pm1_even_arbcp4_cpxdp_qsel0_ca
  wire :pm1_even_arbcp4_cpxdp_qsel1_ca_l
  wire :pm1_even_arbcp4_cpxdp_shift_cx
  wire :pm1_even_arbcp6_cpxdp_grant_ca
  wire :pm1_even_arbcp6_cpxdp_q0_hold_ca_l
  wire :pm1_even_arbcp6_cpxdp_qsel0_ca
  wire :pm1_even_arbcp6_cpxdp_qsel1_ca_l
  wire :pm1_even_arbcp6_cpxdp_shift_cx
  wire :pm1_even_arbcp0_cpxdp_grant_arbbf_ca_l
  wire :pm1_even_arbcp0_cpxdp_q0_hold_arbbf_ca
  wire :pm1_even_arbcp0_cpxdp_qsel0_arbbf_ca_l
  wire :pm1_even_arbcp0_cpxdp_qsel1_arbbf_ca
  wire :pm1_even_arbcp0_cpxdp_shift_arbbf_cx_l
  wire :pm1_even_arbcp2_cpxdp_grant_arbbf_ca_l
  wire :pm1_even_arbcp2_cpxdp_q0_hold_arbbf_ca
  wire :pm1_even_arbcp2_cpxdp_qsel0_arbbf_ca_l
  wire :pm1_even_arbcp2_cpxdp_qsel1_arbbf_ca
  wire :pm1_even_arbcp2_cpxdp_shift_arbbf_cx_l
  wire :pm1_even_arbcp4_cpxdp_grant_arbbf_ca_l
  wire :pm1_even_arbcp4_cpxdp_q0_hold_arbbf_ca
  wire :pm1_even_arbcp4_cpxdp_qsel0_arbbf_ca_l
  wire :pm1_even_arbcp4_cpxdp_qsel1_arbbf_ca
  wire :pm1_even_arbcp4_cpxdp_shift_arbbf_cx_l
  wire :pm1_even_arbcp6_cpxdp_grant_arbbf_ca_l
  wire :pm1_even_arbcp6_cpxdp_q0_hold_arbbf_ca
  wire :pm1_even_arbcp6_cpxdp_qsel0_arbbf_ca_l
  wire :pm1_even_arbcp6_cpxdp_qsel1_arbbf_ca
  wire :pm1_even_arbcp6_cpxdp_shift_arbbf_cx_l
  wire :pm2_even_arbcp0_cpxdp_grant_ca
  wire :pm2_even_arbcp0_cpxdp_q0_hold_ca_l
  wire :pm2_even_arbcp0_cpxdp_qsel0_ca
  wire :pm2_even_arbcp0_cpxdp_qsel1_ca_l
  wire :pm2_even_arbcp0_cpxdp_shift_cx
  wire :pm2_even_arbcp2_cpxdp_grant_ca
  wire :pm2_even_arbcp2_cpxdp_q0_hold_ca_l
  wire :pm2_even_arbcp2_cpxdp_qsel0_ca
  wire :pm2_even_arbcp2_cpxdp_qsel1_ca_l
  wire :pm2_even_arbcp2_cpxdp_shift_cx
  wire :pm2_even_arbcp4_cpxdp_grant_ca
  wire :pm2_even_arbcp4_cpxdp_q0_hold_ca_l
  wire :pm2_even_arbcp4_cpxdp_qsel0_ca
  wire :pm2_even_arbcp4_cpxdp_qsel1_ca_l
  wire :pm2_even_arbcp4_cpxdp_shift_cx
  wire :pm2_even_arbcp6_cpxdp_grant_ca
  wire :pm2_even_arbcp6_cpxdp_q0_hold_ca_l
  wire :pm2_even_arbcp6_cpxdp_qsel0_ca
  wire :pm2_even_arbcp6_cpxdp_qsel1_ca_l
  wire :pm2_even_arbcp6_cpxdp_shift_cx
  wire :pm2_even_arbcp0_cpxdp_grant_arbbf_ca_l
  wire :pm2_even_arbcp0_cpxdp_q0_hold_arbbf_ca
  wire :pm2_even_arbcp0_cpxdp_qsel0_arbbf_ca_l
  wire :pm2_even_arbcp0_cpxdp_qsel1_arbbf_ca
  wire :pm2_even_arbcp0_cpxdp_shift_arbbf_cx_l
  wire :pm2_even_arbcp2_cpxdp_grant_arbbf_ca_l
  wire :pm2_even_arbcp2_cpxdp_q0_hold_arbbf_ca
  wire :pm2_even_arbcp2_cpxdp_qsel0_arbbf_ca_l
  wire :pm2_even_arbcp2_cpxdp_qsel1_arbbf_ca
  wire :pm2_even_arbcp2_cpxdp_shift_arbbf_cx_l
  wire :pm2_even_arbcp4_cpxdp_grant_arbbf_ca_l
  wire :pm2_even_arbcp4_cpxdp_q0_hold_arbbf_ca
  wire :pm2_even_arbcp4_cpxdp_qsel0_arbbf_ca_l
  wire :pm2_even_arbcp4_cpxdp_qsel1_arbbf_ca
  wire :pm2_even_arbcp4_cpxdp_shift_arbbf_cx_l
  wire :pm2_even_arbcp6_cpxdp_grant_arbbf_ca_l
  wire :pm2_even_arbcp6_cpxdp_q0_hold_arbbf_ca
  wire :pm2_even_arbcp6_cpxdp_qsel0_arbbf_ca_l
  wire :pm2_even_arbcp6_cpxdp_qsel1_arbbf_ca
  wire :pm2_even_arbcp6_cpxdp_shift_arbbf_cx_l
  wire :pm1_odd_arbcp0_cpxdp_grant_ca
  wire :pm1_odd_arbcp0_cpxdp_q0_hold_ca_l
  wire :pm1_odd_arbcp0_cpxdp_qsel0_ca
  wire :pm1_odd_arbcp0_cpxdp_qsel1_ca_l
  wire :pm1_odd_arbcp0_cpxdp_shift_cx
  wire :pm1_odd_arbcp2_cpxdp_grant_ca
  wire :pm1_odd_arbcp2_cpxdp_q0_hold_ca_l
  wire :pm1_odd_arbcp2_cpxdp_qsel0_ca
  wire :pm1_odd_arbcp2_cpxdp_qsel1_ca_l
  wire :pm1_odd_arbcp2_cpxdp_shift_cx
  wire :pm1_odd_arbcp4_cpxdp_grant_ca
  wire :pm1_odd_arbcp4_cpxdp_q0_hold_ca_l
  wire :pm1_odd_arbcp4_cpxdp_qsel0_ca
  wire :pm1_odd_arbcp4_cpxdp_qsel1_ca_l
  wire :pm1_odd_arbcp4_cpxdp_shift_cx
  wire :pm1_odd_arbcp6_cpxdp_grant_ca
  wire :pm1_odd_arbcp6_cpxdp_q0_hold_ca_l
  wire :pm1_odd_arbcp6_cpxdp_qsel0_ca
  wire :pm1_odd_arbcp6_cpxdp_qsel1_ca_l
  wire :pm1_odd_arbcp6_cpxdp_shift_cx
  wire :pm1_odd_arbcp0_cpxdp_grant_arbbf_ca_l
  wire :pm1_odd_arbcp0_cpxdp_q0_hold_arbbf_ca
  wire :pm1_odd_arbcp0_cpxdp_qsel0_arbbf_ca_l
  wire :pm1_odd_arbcp0_cpxdp_qsel1_arbbf_ca
  wire :pm1_odd_arbcp0_cpxdp_shift_arbbf_cx_l
  wire :pm1_odd_arbcp2_cpxdp_grant_arbbf_ca_l
  wire :pm1_odd_arbcp2_cpxdp_q0_hold_arbbf_ca
  wire :pm1_odd_arbcp2_cpxdp_qsel0_arbbf_ca_l
  wire :pm1_odd_arbcp2_cpxdp_qsel1_arbbf_ca
  wire :pm1_odd_arbcp2_cpxdp_shift_arbbf_cx_l
  wire :pm1_odd_arbcp4_cpxdp_grant_arbbf_ca_l
  wire :pm1_odd_arbcp4_cpxdp_q0_hold_arbbf_ca
  wire :pm1_odd_arbcp4_cpxdp_qsel0_arbbf_ca_l
  wire :pm1_odd_arbcp4_cpxdp_qsel1_arbbf_ca
  wire :pm1_odd_arbcp4_cpxdp_shift_arbbf_cx_l
  wire :pm1_odd_arbcp6_cpxdp_grant_arbbf_ca_l
  wire :pm1_odd_arbcp6_cpxdp_q0_hold_arbbf_ca
  wire :pm1_odd_arbcp6_cpxdp_qsel0_arbbf_ca_l
  wire :pm1_odd_arbcp6_cpxdp_qsel1_arbbf_ca
  wire :pm1_odd_arbcp6_cpxdp_shift_arbbf_cx_l
  wire :pm2_odd_arbcp0_cpxdp_grant_ca
  wire :pm2_odd_arbcp0_cpxdp_q0_hold_ca_l
  wire :pm2_odd_arbcp0_cpxdp_qsel0_ca
  wire :pm2_odd_arbcp0_cpxdp_qsel1_ca_l
  wire :pm2_odd_arbcp0_cpxdp_shift_cx
  wire :pm2_odd_arbcp2_cpxdp_grant_ca
  wire :pm2_odd_arbcp2_cpxdp_q0_hold_ca_l
  wire :pm2_odd_arbcp2_cpxdp_qsel0_ca
  wire :pm2_odd_arbcp2_cpxdp_qsel1_ca_l
  wire :pm2_odd_arbcp2_cpxdp_shift_cx
  wire :pm2_odd_arbcp4_cpxdp_grant_ca
  wire :pm2_odd_arbcp4_cpxdp_q0_hold_ca_l
  wire :pm2_odd_arbcp4_cpxdp_qsel0_ca
  wire :pm2_odd_arbcp4_cpxdp_qsel1_ca_l
  wire :pm2_odd_arbcp4_cpxdp_shift_cx
  wire :pm2_odd_arbcp6_cpxdp_grant_ca
  wire :pm2_odd_arbcp6_cpxdp_q0_hold_ca_l
  wire :pm2_odd_arbcp6_cpxdp_qsel0_ca
  wire :pm2_odd_arbcp6_cpxdp_qsel1_ca_l
  wire :pm2_odd_arbcp6_cpxdp_shift_cx
  wire :pm2_odd_arbcp0_cpxdp_grant_arbbf_ca_l
  wire :pm2_odd_arbcp0_cpxdp_q0_hold_arbbf_ca
  wire :pm2_odd_arbcp0_cpxdp_qsel0_arbbf_ca_l
  wire :pm2_odd_arbcp0_cpxdp_qsel1_arbbf_ca
  wire :pm2_odd_arbcp0_cpxdp_shift_arbbf_cx_l
  wire :pm2_odd_arbcp2_cpxdp_grant_arbbf_ca_l
  wire :pm2_odd_arbcp2_cpxdp_q0_hold_arbbf_ca
  wire :pm2_odd_arbcp2_cpxdp_qsel0_arbbf_ca_l
  wire :pm2_odd_arbcp2_cpxdp_qsel1_arbbf_ca
  wire :pm2_odd_arbcp2_cpxdp_shift_arbbf_cx_l
  wire :pm2_odd_arbcp4_cpxdp_grant_arbbf_ca_l
  wire :pm2_odd_arbcp4_cpxdp_q0_hold_arbbf_ca
  wire :pm2_odd_arbcp4_cpxdp_qsel0_arbbf_ca_l
  wire :pm2_odd_arbcp4_cpxdp_qsel1_arbbf_ca
  wire :pm2_odd_arbcp4_cpxdp_shift_arbbf_cx_l
  wire :pm2_odd_arbcp6_cpxdp_grant_arbbf_ca_l
  wire :pm2_odd_arbcp6_cpxdp_q0_hold_arbbf_ca
  wire :pm2_odd_arbcp6_cpxdp_qsel0_arbbf_ca_l
  wire :pm2_odd_arbcp6_cpxdp_qsel1_arbbf_ca
  wire :pm2_odd_arbcp6_cpxdp_shift_arbbf_cx_l
  wire :pt0_out0_l, width: 8
  wire :pt0_cpx_src_grant_cx, width: 8
  wire :pt3_out0_l, width: 8
  wire :pt3_cpx_src_grant_cx, width: 8
  wire :pt1_out0_l, width: 8
  wire :pt1_cpx_src_grant_cx, width: 8
  wire :pt2_out0_l, width: 8
  wire :pt2_cpx_src_grant_cx, width: 8
  wire :fp_out0_l, width: 8
  wire :fp_in1
  wire :fp_cpx_src_grant_ca, width: 8
  wire :io_out0_l, width: 8
  wire :io_cpx_src_grant_cx, width: 8
  wire :io_in1
  wire :p0_scache0_cpx_req_bufp0_cq, width: 8
  wire :p0_cpx_scache0_grant_bufp0_ca, width: 8
  wire :p0_even_arbcp0_cpxdp_grant_ca
  wire :p0_even_arbcp0_cpxdp_q0_hold_ca_l
  wire :p0_even_arbcp0_cpxdp_qsel0_ca
  wire :p0_even_arbcp0_cpxdp_qsel1_ca_l
  wire :p0_even_arbcp0_cpxdp_shift_cx
  wire :p0_even_arbcp2_cpxdp_grant_ca
  wire :p0_even_arbcp2_cpxdp_q0_hold_ca_l
  wire :p0_even_arbcp2_cpxdp_qsel0_ca
  wire :p0_even_arbcp2_cpxdp_qsel1_ca_l
  wire :p0_even_arbcp2_cpxdp_shift_cx
  wire :p0_even_arbcp4_cpxdp_grant_ca
  wire :p0_even_arbcp4_cpxdp_q0_hold_ca_l
  wire :p0_even_arbcp4_cpxdp_qsel0_ca
  wire :p0_even_arbcp4_cpxdp_qsel1_ca_l
  wire :p0_even_arbcp4_cpxdp_shift_cx
  wire :p0_even_arbcp6_cpxdp_grant_ca
  wire :p0_even_arbcp6_cpxdp_q0_hold_ca_l
  wire :p0_even_arbcp6_cpxdp_qsel0_ca
  wire :p0_even_arbcp6_cpxdp_qsel1_ca_l
  wire :p0_even_arbcp6_cpxdp_shift_cx
  wire :p0_even_arbcp0_cpxdp_grant_bufp1_ca_l
  wire :p0_even_arbcp0_cpxdp_q0_hold_bufp1_ca
  wire :p0_even_arbcp0_cpxdp_qsel0_bufp1_ca_l
  wire :p0_even_arbcp0_cpxdp_qsel1_bufp1_ca
  wire :p0_even_arbcp0_cpxdp_shift_bufp1_cx_l
  wire :p0_even_arbcp2_cpxdp_grant_bufp1_ca_l
  wire :p0_even_arbcp2_cpxdp_q0_hold_bufp1_ca
  wire :p0_even_arbcp2_cpxdp_qsel0_bufp1_ca_l
  wire :p0_even_arbcp2_cpxdp_qsel1_bufp1_ca
  wire :p0_even_arbcp2_cpxdp_shift_bufp1_cx_l
  wire :p0_even_arbcp4_cpxdp_grant_bufp1_ca_l
  wire :p0_even_arbcp4_cpxdp_q0_hold_bufp1_ca
  wire :p0_even_arbcp4_cpxdp_qsel0_bufp1_ca_l
  wire :p0_even_arbcp4_cpxdp_qsel1_bufp1_ca
  wire :p0_even_arbcp4_cpxdp_shift_bufp1_cx_l
  wire :p0_even_arbcp6_cpxdp_grant_bufp1_ca_l
  wire :p0_even_arbcp6_cpxdp_q0_hold_bufp1_ca
  wire :p0_even_arbcp6_cpxdp_qsel0_bufp1_ca_l
  wire :p0_even_arbcp6_cpxdp_qsel1_bufp1_ca
  wire :p0_even_arbcp6_cpxdp_shift_bufp1_cx_l
  wire :p0_odd_arbcp0_cpxdp_grant_ca
  wire :p0_odd_arbcp0_cpxdp_q0_hold_ca_l
  wire :p0_odd_arbcp0_cpxdp_qsel0_ca
  wire :p0_odd_arbcp0_cpxdp_qsel1_ca_l
  wire :p0_odd_arbcp0_cpxdp_shift_cx
  wire :p0_odd_arbcp2_cpxdp_grant_ca
  wire :p0_odd_arbcp2_cpxdp_q0_hold_ca_l
  wire :p0_odd_arbcp2_cpxdp_qsel0_ca
  wire :p0_odd_arbcp2_cpxdp_qsel1_ca_l
  wire :p0_odd_arbcp2_cpxdp_shift_cx
  wire :p0_odd_arbcp4_cpxdp_grant_ca
  wire :p0_odd_arbcp4_cpxdp_q0_hold_ca_l
  wire :p0_odd_arbcp4_cpxdp_qsel0_ca
  wire :p0_odd_arbcp4_cpxdp_qsel1_ca_l
  wire :p0_odd_arbcp4_cpxdp_shift_cx
  wire :p0_odd_arbcp6_cpxdp_grant_ca
  wire :p0_odd_arbcp6_cpxdp_q0_hold_ca_l
  wire :p0_odd_arbcp6_cpxdp_qsel0_ca
  wire :p0_odd_arbcp6_cpxdp_qsel1_ca_l
  wire :p0_odd_arbcp6_cpxdp_shift_cx
  wire :p0_odd_arbcp0_cpxdp_grant_bufp1_ca_l
  wire :p0_odd_arbcp0_cpxdp_q0_hold_bufp1_ca
  wire :p0_odd_arbcp0_cpxdp_qsel0_bufp1_ca_l
  wire :p0_odd_arbcp0_cpxdp_qsel1_bufp1_ca
  wire :p0_odd_arbcp0_cpxdp_shift_bufp1_cx_l
  wire :p0_odd_arbcp2_cpxdp_grant_bufp1_ca_l
  wire :p0_odd_arbcp2_cpxdp_q0_hold_bufp1_ca
  wire :p0_odd_arbcp2_cpxdp_qsel0_bufp1_ca_l
  wire :p0_odd_arbcp2_cpxdp_qsel1_bufp1_ca
  wire :p0_odd_arbcp2_cpxdp_shift_bufp1_cx_l
  wire :p0_odd_arbcp4_cpxdp_grant_bufp1_ca_l
  wire :p0_odd_arbcp4_cpxdp_q0_hold_bufp1_ca
  wire :p0_odd_arbcp4_cpxdp_qsel0_bufp1_ca_l
  wire :p0_odd_arbcp4_cpxdp_qsel1_bufp1_ca
  wire :p0_odd_arbcp4_cpxdp_shift_bufp1_cx_l
  wire :p0_odd_arbcp6_cpxdp_grant_bufp1_ca_l
  wire :p0_odd_arbcp6_cpxdp_q0_hold_bufp1_ca
  wire :p0_odd_arbcp6_cpxdp_qsel0_bufp1_ca_l
  wire :p0_odd_arbcp6_cpxdp_qsel1_bufp1_ca
  wire :p0_odd_arbcp6_cpxdp_shift_bufp1_cx_l
  wire :p1_scache0_cpx_req_bufp1_cq, width: 8
  wire :p1_cpx_scache0_grant_bufp1_ca_l, width: 8
  wire :p1_arbcp0_cpxdp_grant_bufp1_ca_l_0
  wire :p1_arbcp0_cpxdp_q0_hold_bufp1_ca_0
  wire :p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_0
  wire :p1_arbcp0_cpxdp_qsel1_bufp1_ca_0
  wire :p1_arbcp0_cpxdp_shift_bufp1_cx_l_0
  wire :p1_arbcp1_cpxdp_grant_bufp1_ca_l_0
  wire :p1_arbcp1_cpxdp_q0_hold_bufp1_ca_0
  wire :p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_0
  wire :p1_arbcp1_cpxdp_qsel1_bufp1_ca_0
  wire :p1_arbcp1_cpxdp_shift_bufp1_cx_l_0
  wire :p1_arbcp2_cpxdp_grant_bufp1_ca_l_0
  wire :p1_arbcp2_cpxdp_q0_hold_bufp1_ca_0
  wire :p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_0
  wire :p1_arbcp2_cpxdp_qsel1_bufp1_ca_0
  wire :p1_arbcp2_cpxdp_shift_bufp1_cx_l_0
  wire :p1_arbcp3_cpxdp_grant_bufp1_ca_l_0
  wire :p1_arbcp3_cpxdp_q0_hold_bufp1_ca_0
  wire :p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_0
  wire :p1_arbcp3_cpxdp_qsel1_bufp1_ca_0
  wire :p1_arbcp3_cpxdp_shift_bufp1_cx_l_0
  wire :p1_arbcp4_cpxdp_grant_bufp1_ca_l_0
  wire :p1_arbcp4_cpxdp_q0_hold_bufp1_ca_0
  wire :p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_0
  wire :p1_arbcp4_cpxdp_qsel1_bufp1_ca_0
  wire :p1_arbcp4_cpxdp_shift_bufp1_cx_l_0
  wire :p1_arbcp5_cpxdp_grant_bufp1_ca_l_0
  wire :p1_arbcp5_cpxdp_q0_hold_bufp1_ca_0
  wire :p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_0
  wire :p1_arbcp5_cpxdp_qsel1_bufp1_ca_0
  wire :p1_arbcp5_cpxdp_shift_bufp1_cx_l_0
  wire :p1_arbcp6_cpxdp_grant_bufp1_ca_l_0
  wire :p1_arbcp6_cpxdp_q0_hold_bufp1_ca_0
  wire :p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_0
  wire :p1_arbcp6_cpxdp_qsel1_bufp1_ca_0
  wire :p1_arbcp6_cpxdp_shift_bufp1_cx_l_0
  wire :p1_arbcp7_cpxdp_grant_bufp1_ca_l_0
  wire :p1_arbcp7_cpxdp_q0_hold_bufp1_ca_0
  wire :p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_0
  wire :p1_arbcp7_cpxdp_qsel1_bufp1_ca_0
  wire :p1_arbcp7_cpxdp_shift_bufp1_cx_l_0
  wire :p1_arbcp0_cpxdp_grant_bufp1_ca_l_1
  wire :p1_arbcp0_cpxdp_q0_hold_bufp1_ca_1
  wire :p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_1
  wire :p1_arbcp0_cpxdp_qsel1_bufp1_ca_1
  wire :p1_arbcp0_cpxdp_shift_bufp1_cx_l_1
  wire :p1_arbcp1_cpxdp_grant_bufp1_ca_l_1
  wire :p1_arbcp1_cpxdp_q0_hold_bufp1_ca_1
  wire :p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_1
  wire :p1_arbcp1_cpxdp_qsel1_bufp1_ca_1
  wire :p1_arbcp1_cpxdp_shift_bufp1_cx_l_1
  wire :p1_arbcp2_cpxdp_grant_bufp1_ca_l_1
  wire :p1_arbcp2_cpxdp_q0_hold_bufp1_ca_1
  wire :p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_1
  wire :p1_arbcp2_cpxdp_qsel1_bufp1_ca_1
  wire :p1_arbcp2_cpxdp_shift_bufp1_cx_l_1
  wire :p1_arbcp3_cpxdp_grant_bufp1_ca_l_1
  wire :p1_arbcp3_cpxdp_q0_hold_bufp1_ca_1
  wire :p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_1
  wire :p1_arbcp3_cpxdp_qsel1_bufp1_ca_1
  wire :p1_arbcp3_cpxdp_shift_bufp1_cx_l_1
  wire :p1_arbcp4_cpxdp_grant_bufp1_ca_l_1
  wire :p1_arbcp4_cpxdp_q0_hold_bufp1_ca_1
  wire :p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_1
  wire :p1_arbcp4_cpxdp_qsel1_bufp1_ca_1
  wire :p1_arbcp4_cpxdp_shift_bufp1_cx_l_1
  wire :p1_arbcp5_cpxdp_grant_bufp1_ca_l_1
  wire :p1_arbcp5_cpxdp_q0_hold_bufp1_ca_1
  wire :p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_1
  wire :p1_arbcp5_cpxdp_qsel1_bufp1_ca_1
  wire :p1_arbcp5_cpxdp_shift_bufp1_cx_l_1
  wire :p1_arbcp6_cpxdp_grant_bufp1_ca_l_1
  wire :p1_arbcp6_cpxdp_q0_hold_bufp1_ca_1
  wire :p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_1
  wire :p1_arbcp6_cpxdp_qsel1_bufp1_ca_1
  wire :p1_arbcp6_cpxdp_shift_bufp1_cx_l_1
  wire :p1_arbcp7_cpxdp_grant_bufp1_ca_l_1
  wire :p1_arbcp7_cpxdp_q0_hold_bufp1_ca_1
  wire :p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_1
  wire :p1_arbcp7_cpxdp_qsel1_bufp1_ca_1
  wire :p1_arbcp7_cpxdp_shift_bufp1_cx_l_1
  wire :p1_arbcp0_cpxdp_grant_arbbf_ca_0
  wire :p1_arbcp0_cpxdp_q0_hold_arbbf_ca_l_0
  wire :p1_arbcp0_cpxdp_qsel0_arbbf_ca_0
  wire :p1_arbcp0_cpxdp_qsel1_arbbf_ca_l_0
  wire :p1_arbcp0_cpxdp_shift_arbbf_cx_0
  wire :p1_arbcp1_cpxdp_grant_arbbf_ca_0
  wire :p1_arbcp1_cpxdp_q0_hold_arbbf_ca_l_0
  wire :p1_arbcp1_cpxdp_qsel0_arbbf_ca_0
  wire :p1_arbcp1_cpxdp_qsel1_arbbf_ca_l_0
  wire :p1_arbcp1_cpxdp_shift_arbbf_cx_0
  wire :p1_arbcp2_cpxdp_grant_arbbf_ca_0
  wire :p1_arbcp2_cpxdp_q0_hold_arbbf_ca_l_0
  wire :p1_arbcp2_cpxdp_qsel0_arbbf_ca_0
  wire :p1_arbcp2_cpxdp_qsel1_arbbf_ca_l_0
  wire :p1_arbcp2_cpxdp_shift_arbbf_cx_0
  wire :p1_arbcp3_cpxdp_grant_arbbf_ca_0
  wire :p1_arbcp3_cpxdp_q0_hold_arbbf_ca_l_0
  wire :p1_arbcp3_cpxdp_qsel0_arbbf_ca_0
  wire :p1_arbcp3_cpxdp_qsel1_arbbf_ca_l_0
  wire :p1_arbcp3_cpxdp_shift_arbbf_cx_0
  wire :p1_arbcp4_cpxdp_grant_arbbf_ca_0
  wire :p1_arbcp4_cpxdp_q0_hold_arbbf_ca_l_0
  wire :p1_arbcp4_cpxdp_qsel0_arbbf_ca_0
  wire :p1_arbcp4_cpxdp_qsel1_arbbf_ca_l_0
  wire :p1_arbcp4_cpxdp_shift_arbbf_cx_0
  wire :p1_arbcp5_cpxdp_grant_arbbf_ca_0
  wire :p1_arbcp5_cpxdp_q0_hold_arbbf_ca_l_0
  wire :p1_arbcp5_cpxdp_qsel0_arbbf_ca_0
  wire :p1_arbcp5_cpxdp_qsel1_arbbf_ca_l_0
  wire :p1_arbcp5_cpxdp_shift_arbbf_cx_0
  wire :p1_arbcp6_cpxdp_grant_arbbf_ca_0
  wire :p1_arbcp6_cpxdp_q0_hold_arbbf_ca_l_0
  wire :p1_arbcp6_cpxdp_qsel0_arbbf_ca_0
  wire :p1_arbcp6_cpxdp_qsel1_arbbf_ca_l_0
  wire :p1_arbcp6_cpxdp_shift_arbbf_cx_0
  wire :p1_arbcp7_cpxdp_grant_arbbf_ca_0
  wire :p1_arbcp7_cpxdp_q0_hold_arbbf_ca_l_0
  wire :p1_arbcp7_cpxdp_qsel0_arbbf_ca_0
  wire :p1_arbcp7_cpxdp_qsel1_arbbf_ca_l_0
  wire :p1_arbcp7_cpxdp_shift_arbbf_cx_0
  wire :p1_arbcp0_cpxdp_grant_arbbf_ca_1
  wire :p1_arbcp0_cpxdp_q0_hold_arbbf_ca_l_1
  wire :p1_arbcp0_cpxdp_qsel0_arbbf_ca_1
  wire :p1_arbcp0_cpxdp_qsel1_arbbf_ca_l_1
  wire :p1_arbcp0_cpxdp_shift_arbbf_cx_1
  wire :p1_arbcp1_cpxdp_grant_arbbf_ca_1
  wire :p1_arbcp1_cpxdp_q0_hold_arbbf_ca_l_1
  wire :p1_arbcp1_cpxdp_qsel0_arbbf_ca_1
  wire :p1_arbcp1_cpxdp_qsel1_arbbf_ca_l_1
  wire :p1_arbcp1_cpxdp_shift_arbbf_cx_1
  wire :p1_arbcp2_cpxdp_grant_arbbf_ca_1
  wire :p1_arbcp2_cpxdp_q0_hold_arbbf_ca_l_1
  wire :p1_arbcp2_cpxdp_qsel0_arbbf_ca_1
  wire :p1_arbcp2_cpxdp_qsel1_arbbf_ca_l_1
  wire :p1_arbcp2_cpxdp_shift_arbbf_cx_1
  wire :p1_arbcp3_cpxdp_grant_arbbf_ca_1
  wire :p1_arbcp3_cpxdp_q0_hold_arbbf_ca_l_1
  wire :p1_arbcp3_cpxdp_qsel0_arbbf_ca_1
  wire :p1_arbcp3_cpxdp_qsel1_arbbf_ca_l_1
  wire :p1_arbcp3_cpxdp_shift_arbbf_cx_1
  wire :p1_arbcp4_cpxdp_grant_arbbf_ca_1
  wire :p1_arbcp4_cpxdp_q0_hold_arbbf_ca_l_1
  wire :p1_arbcp4_cpxdp_qsel0_arbbf_ca_1
  wire :p1_arbcp4_cpxdp_qsel1_arbbf_ca_l_1
  wire :p1_arbcp4_cpxdp_shift_arbbf_cx_1
  wire :p1_arbcp5_cpxdp_grant_arbbf_ca_1
  wire :p1_arbcp5_cpxdp_q0_hold_arbbf_ca_l_1
  wire :p1_arbcp5_cpxdp_qsel0_arbbf_ca_1
  wire :p1_arbcp5_cpxdp_qsel1_arbbf_ca_l_1
  wire :p1_arbcp5_cpxdp_shift_arbbf_cx_1
  wire :p1_arbcp6_cpxdp_grant_arbbf_ca_1
  wire :p1_arbcp6_cpxdp_q0_hold_arbbf_ca_l_1
  wire :p1_arbcp6_cpxdp_qsel0_arbbf_ca_1
  wire :p1_arbcp6_cpxdp_qsel1_arbbf_ca_l_1
  wire :p1_arbcp6_cpxdp_shift_arbbf_cx_1
  wire :p1_arbcp7_cpxdp_grant_arbbf_ca_1
  wire :p1_arbcp7_cpxdp_q0_hold_arbbf_ca_l_1
  wire :p1_arbcp7_cpxdp_qsel0_arbbf_ca_1
  wire :p1_arbcp7_cpxdp_qsel1_arbbf_ca_l_1
  wire :p1_arbcp7_cpxdp_shift_arbbf_cx_1
  wire :fpbuf_p0_fp_cpx_req_bufp0_cq, width: 8
  wire :fpbuf_p1_fp_cpx_req_bufp1_cq, width: 8
  wire :fpbuf_p1_arbcp0_cpxdp_grant_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp0_cpxdp_q0_hold_bufp1_ca_1
  wire :fpbuf_p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp0_cpxdp_qsel1_bufp1_ca_1
  wire :fpbuf_p1_arbcp0_cpxdp_shift_bufp1_cx_l_1
  wire :fpbuf_p1_arbcp1_cpxdp_grant_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp1_cpxdp_q0_hold_bufp1_ca_1
  wire :fpbuf_p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp1_cpxdp_qsel1_bufp1_ca_1
  wire :fpbuf_p1_arbcp1_cpxdp_shift_bufp1_cx_l_1
  wire :fpbuf_p1_arbcp2_cpxdp_grant_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp2_cpxdp_q0_hold_bufp1_ca_1
  wire :fpbuf_p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp2_cpxdp_qsel1_bufp1_ca_1
  wire :fpbuf_p1_arbcp2_cpxdp_shift_bufp1_cx_l_1
  wire :fpbuf_p1_arbcp3_cpxdp_grant_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp3_cpxdp_q0_hold_bufp1_ca_1
  wire :fpbuf_p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp3_cpxdp_qsel1_bufp1_ca_1
  wire :fpbuf_p1_arbcp3_cpxdp_shift_bufp1_cx_l_1
  wire :fpbuf_p1_arbcp4_cpxdp_grant_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp4_cpxdp_q0_hold_bufp1_ca_1
  wire :fpbuf_p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp4_cpxdp_qsel1_bufp1_ca_1
  wire :fpbuf_p1_arbcp4_cpxdp_shift_bufp1_cx_l_1
  wire :fpbuf_p1_arbcp5_cpxdp_grant_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp5_cpxdp_q0_hold_bufp1_ca_1
  wire :fpbuf_p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp5_cpxdp_qsel1_bufp1_ca_1
  wire :fpbuf_p1_arbcp5_cpxdp_shift_bufp1_cx_l_1
  wire :fpbuf_p1_arbcp6_cpxdp_grant_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp6_cpxdp_q0_hold_bufp1_ca_1
  wire :fpbuf_p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp6_cpxdp_qsel1_bufp1_ca_1
  wire :fpbuf_p1_arbcp6_cpxdp_shift_bufp1_cx_l_1
  wire :fpbuf_p1_arbcp7_cpxdp_grant_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp7_cpxdp_q0_hold_bufp1_ca_1
  wire :fpbuf_p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_1
  wire :fpbuf_p1_arbcp7_cpxdp_qsel1_bufp1_ca_1
  wire :fpbuf_p1_arbcp7_cpxdp_shift_bufp1_cx_l_1
  wire :fpbuf_p1_arbcp0_cpxdp_grant_arbbf_ca_1
  wire :fpbuf_p1_arbcp0_cpxdp_q0_hold_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp0_cpxdp_qsel0_arbbf_ca_1
  wire :fpbuf_p1_arbcp0_cpxdp_qsel1_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp0_cpxdp_shift_arbbf_cx_1
  wire :fpbuf_p1_arbcp1_cpxdp_grant_arbbf_ca_1
  wire :fpbuf_p1_arbcp1_cpxdp_q0_hold_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp1_cpxdp_qsel0_arbbf_ca_1
  wire :fpbuf_p1_arbcp1_cpxdp_qsel1_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp1_cpxdp_shift_arbbf_cx_1
  wire :fpbuf_p1_arbcp2_cpxdp_grant_arbbf_ca_1
  wire :fpbuf_p1_arbcp2_cpxdp_q0_hold_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp2_cpxdp_qsel0_arbbf_ca_1
  wire :fpbuf_p1_arbcp2_cpxdp_qsel1_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp2_cpxdp_shift_arbbf_cx_1
  wire :fpbuf_p1_arbcp3_cpxdp_grant_arbbf_ca_1
  wire :fpbuf_p1_arbcp3_cpxdp_q0_hold_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp3_cpxdp_qsel0_arbbf_ca_1
  wire :fpbuf_p1_arbcp3_cpxdp_qsel1_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp3_cpxdp_shift_arbbf_cx_1
  wire :fpbuf_p1_arbcp4_cpxdp_grant_arbbf_ca_1
  wire :fpbuf_p1_arbcp4_cpxdp_q0_hold_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp4_cpxdp_qsel0_arbbf_ca_1
  wire :fpbuf_p1_arbcp4_cpxdp_qsel1_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp4_cpxdp_shift_arbbf_cx_1
  wire :fpbuf_p1_arbcp5_cpxdp_grant_arbbf_ca_1
  wire :fpbuf_p1_arbcp5_cpxdp_q0_hold_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp5_cpxdp_qsel0_arbbf_ca_1
  wire :fpbuf_p1_arbcp5_cpxdp_qsel1_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp5_cpxdp_shift_arbbf_cx_1
  wire :fpbuf_p1_arbcp6_cpxdp_grant_arbbf_ca_1
  wire :fpbuf_p1_arbcp6_cpxdp_q0_hold_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp6_cpxdp_qsel0_arbbf_ca_1
  wire :fpbuf_p1_arbcp6_cpxdp_qsel1_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp6_cpxdp_shift_arbbf_cx_1
  wire :fpbuf_p1_arbcp7_cpxdp_grant_arbbf_ca_1
  wire :fpbuf_p1_arbcp7_cpxdp_q0_hold_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp7_cpxdp_qsel0_arbbf_ca_1
  wire :fpbuf_p1_arbcp7_cpxdp_qsel1_arbbf_ca_l_1
  wire :fpbuf_p1_arbcp7_cpxdp_shift_arbbf_cx_1
  wire :pdl_even_arbcp0_cpxdp_grant_ca
  wire :pdl_even_arbcp0_cpxdp_q0_hold_ca_l
  wire :pdl_even_arbcp0_cpxdp_qsel0_ca
  wire :pdl_even_arbcp0_cpxdp_qsel1_ca_l
  wire :pdl_even_arbcp0_cpxdp_shift_cx
  wire :pdl_even_arbcp2_cpxdp_grant_ca
  wire :pdl_even_arbcp2_cpxdp_q0_hold_ca_l
  wire :pdl_even_arbcp2_cpxdp_qsel0_ca
  wire :pdl_even_arbcp2_cpxdp_qsel1_ca_l
  wire :pdl_even_arbcp2_cpxdp_shift_cx
  wire :pdl_even_arbcp4_cpxdp_grant_ca
  wire :pdl_even_arbcp4_cpxdp_q0_hold_ca_l
  wire :pdl_even_arbcp4_cpxdp_qsel0_ca
  wire :pdl_even_arbcp4_cpxdp_qsel1_ca_l
  wire :pdl_even_arbcp4_cpxdp_shift_cx
  wire :pdl_even_arbcp6_cpxdp_grant_ca
  wire :pdl_even_arbcp6_cpxdp_q0_hold_ca_l
  wire :pdl_even_arbcp6_cpxdp_qsel0_ca
  wire :pdl_even_arbcp6_cpxdp_qsel1_ca_l
  wire :pdl_even_arbcp6_cpxdp_shift_cx
  wire :pdl_even_arbcp0_cpxdp_grant_bufp1_ca_l
  wire :pdl_even_arbcp0_cpxdp_q0_hold_bufp1_ca
  wire :pdl_even_arbcp0_cpxdp_qsel0_bufp1_ca_l
  wire :pdl_even_arbcp0_cpxdp_qsel1_bufp1_ca
  wire :pdl_even_arbcp0_cpxdp_shift_bufp1_cx_l
  wire :pdl_even_arbcp2_cpxdp_grant_bufp1_ca_l
  wire :pdl_even_arbcp2_cpxdp_q0_hold_bufp1_ca
  wire :pdl_even_arbcp2_cpxdp_qsel0_bufp1_ca_l
  wire :pdl_even_arbcp2_cpxdp_qsel1_bufp1_ca
  wire :pdl_even_arbcp2_cpxdp_shift_bufp1_cx_l
  wire :pdl_even_arbcp4_cpxdp_grant_bufp1_ca_l
  wire :pdl_even_arbcp4_cpxdp_q0_hold_bufp1_ca
  wire :pdl_even_arbcp4_cpxdp_qsel0_bufp1_ca_l
  wire :pdl_even_arbcp4_cpxdp_qsel1_bufp1_ca
  wire :pdl_even_arbcp4_cpxdp_shift_bufp1_cx_l
  wire :pdl_even_arbcp6_cpxdp_grant_bufp1_ca_l
  wire :pdl_even_arbcp6_cpxdp_q0_hold_bufp1_ca
  wire :pdl_even_arbcp6_cpxdp_qsel0_bufp1_ca_l
  wire :pdl_even_arbcp6_cpxdp_qsel1_bufp1_ca
  wire :pdl_even_arbcp6_cpxdp_shift_bufp1_cx_l
  wire :pdl_odd_arbcp0_cpxdp_grant_ca
  wire :pdl_odd_arbcp0_cpxdp_q0_hold_ca_l
  wire :pdl_odd_arbcp0_cpxdp_qsel0_ca
  wire :pdl_odd_arbcp0_cpxdp_qsel1_ca_l
  wire :pdl_odd_arbcp0_cpxdp_shift_cx
  wire :pdl_odd_arbcp2_cpxdp_grant_ca
  wire :pdl_odd_arbcp2_cpxdp_q0_hold_ca_l
  wire :pdl_odd_arbcp2_cpxdp_qsel0_ca
  wire :pdl_odd_arbcp2_cpxdp_qsel1_ca_l
  wire :pdl_odd_arbcp2_cpxdp_shift_cx
  wire :pdl_odd_arbcp4_cpxdp_grant_ca
  wire :pdl_odd_arbcp4_cpxdp_q0_hold_ca_l
  wire :pdl_odd_arbcp4_cpxdp_qsel0_ca
  wire :pdl_odd_arbcp4_cpxdp_qsel1_ca_l
  wire :pdl_odd_arbcp4_cpxdp_shift_cx
  wire :pdl_odd_arbcp6_cpxdp_grant_ca
  wire :pdl_odd_arbcp6_cpxdp_q0_hold_ca_l
  wire :pdl_odd_arbcp6_cpxdp_qsel0_ca
  wire :pdl_odd_arbcp6_cpxdp_qsel1_ca_l
  wire :pdl_odd_arbcp6_cpxdp_shift_cx
  wire :pdl_odd_arbcp0_cpxdp_grant_bufp1_ca_l
  wire :pdl_odd_arbcp0_cpxdp_q0_hold_bufp1_ca
  wire :pdl_odd_arbcp0_cpxdp_qsel0_bufp1_ca_l
  wire :pdl_odd_arbcp0_cpxdp_qsel1_bufp1_ca
  wire :pdl_odd_arbcp0_cpxdp_shift_bufp1_cx_l
  wire :pdl_odd_arbcp2_cpxdp_grant_bufp1_ca_l
  wire :pdl_odd_arbcp2_cpxdp_q0_hold_bufp1_ca
  wire :pdl_odd_arbcp2_cpxdp_qsel0_bufp1_ca_l
  wire :pdl_odd_arbcp2_cpxdp_qsel1_bufp1_ca
  wire :pdl_odd_arbcp2_cpxdp_shift_bufp1_cx_l
  wire :pdl_odd_arbcp4_cpxdp_grant_bufp1_ca_l
  wire :pdl_odd_arbcp4_cpxdp_q0_hold_bufp1_ca
  wire :pdl_odd_arbcp4_cpxdp_qsel0_bufp1_ca_l
  wire :pdl_odd_arbcp4_cpxdp_qsel1_bufp1_ca
  wire :pdl_odd_arbcp4_cpxdp_shift_bufp1_cx_l
  wire :pdl_odd_arbcp6_cpxdp_grant_bufp1_ca_l
  wire :pdl_odd_arbcp6_cpxdp_q0_hold_bufp1_ca
  wire :pdl_odd_arbcp6_cpxdp_qsel0_bufp1_ca_l
  wire :pdl_odd_arbcp6_cpxdp_qsel1_bufp1_ca
  wire :pdl_odd_arbcp6_cpxdp_shift_bufp1_cx_l
  wire :p3_scache3_cpx_req_bufp3_cq, width: 8
  wire :p3_io_cpx_req_bufp3_cq, width: 8
  wire :p3_cpx_scache3_grant_bufp3_ca_l, width: 8
  wire :p3_arbcp0_cpxdp_grant_bufp3_ca_l_5
  wire :p3_arbcp0_cpxdp_q0_hold_bufp3_ca_5
  wire :p3_arbcp0_cpxdp_qsel0_bufp3_ca_l_5
  wire :p3_arbcp0_cpxdp_qsel1_bufp3_ca_5
  wire :p3_arbcp0_cpxdp_shift_bufp3_cx_l_5
  wire :p3_arbcp1_cpxdp_grant_bufp3_ca_l_5
  wire :p3_arbcp1_cpxdp_q0_hold_bufp3_ca_5
  wire :p3_arbcp1_cpxdp_qsel0_bufp3_ca_l_5
  wire :p3_arbcp1_cpxdp_qsel1_bufp3_ca_5
  wire :p3_arbcp1_cpxdp_shift_bufp3_cx_l_5
  wire :p3_arbcp2_cpxdp_grant_bufp3_ca_l_5
  wire :p3_arbcp2_cpxdp_q0_hold_bufp3_ca_5
  wire :p3_arbcp2_cpxdp_qsel0_bufp3_ca_l_5
  wire :p3_arbcp2_cpxdp_qsel1_bufp3_ca_5
  wire :p3_arbcp2_cpxdp_shift_bufp3_cx_l_5
  wire :p3_arbcp3_cpxdp_grant_bufp3_ca_l_5
  wire :p3_arbcp3_cpxdp_q0_hold_bufp3_ca_5
  wire :p3_arbcp3_cpxdp_qsel0_bufp3_ca_l_5
  wire :p3_arbcp3_cpxdp_qsel1_bufp3_ca_5
  wire :p3_arbcp3_cpxdp_shift_bufp3_cx_l_5
  wire :p3_arbcp4_cpxdp_grant_bufp3_ca_l_5
  wire :p3_arbcp4_cpxdp_q0_hold_bufp3_ca_5
  wire :p3_arbcp4_cpxdp_qsel0_bufp3_ca_l_5
  wire :p3_arbcp4_cpxdp_qsel1_bufp3_ca_5
  wire :p3_arbcp4_cpxdp_shift_bufp3_cx_l_5
  wire :p3_arbcp5_cpxdp_grant_bufp3_ca_l_5
  wire :p3_arbcp5_cpxdp_q0_hold_bufp3_ca_5
  wire :p3_arbcp5_cpxdp_qsel0_bufp3_ca_l_5
  wire :p3_arbcp5_cpxdp_qsel1_bufp3_ca_5
  wire :p3_arbcp5_cpxdp_shift_bufp3_cx_l_5
  wire :p3_arbcp6_cpxdp_grant_bufp3_ca_l_5
  wire :p3_arbcp6_cpxdp_q0_hold_bufp3_ca_5
  wire :p3_arbcp6_cpxdp_qsel0_bufp3_ca_l_5
  wire :p3_arbcp6_cpxdp_qsel1_bufp3_ca_5
  wire :p3_arbcp6_cpxdp_shift_bufp3_cx_l_5
  wire :p3_arbcp7_cpxdp_grant_bufp3_ca_l_5
  wire :p3_arbcp7_cpxdp_q0_hold_bufp3_ca_5
  wire :p3_arbcp7_cpxdp_qsel0_bufp3_ca_l_5
  wire :p3_arbcp7_cpxdp_qsel1_bufp3_ca_5
  wire :p3_arbcp7_cpxdp_shift_bufp3_cx_l_5
  wire :p3_arbcp0_cpxdp_grant_bufp3_ca_l_2
  wire :p3_arbcp0_cpxdp_q0_hold_bufp3_ca_2
  wire :p3_arbcp0_cpxdp_qsel0_bufp3_ca_l_2
  wire :p3_arbcp0_cpxdp_qsel1_bufp3_ca_2
  wire :p3_arbcp0_cpxdp_shift_bufp3_cx_l_2
  wire :p3_arbcp1_cpxdp_grant_bufp3_ca_l_2
  wire :p3_arbcp1_cpxdp_q0_hold_bufp3_ca_2
  wire :p3_arbcp1_cpxdp_qsel0_bufp3_ca_l_2
  wire :p3_arbcp1_cpxdp_qsel1_bufp3_ca_2
  wire :p3_arbcp1_cpxdp_shift_bufp3_cx_l_2
  wire :p3_arbcp2_cpxdp_grant_bufp3_ca_l_2
  wire :p3_arbcp2_cpxdp_q0_hold_bufp3_ca_2
  wire :p3_arbcp2_cpxdp_qsel0_bufp3_ca_l_2
  wire :p3_arbcp2_cpxdp_qsel1_bufp3_ca_2
  wire :p3_arbcp2_cpxdp_shift_bufp3_cx_l_2
  wire :p3_arbcp3_cpxdp_grant_bufp3_ca_l_2
  wire :p3_arbcp3_cpxdp_q0_hold_bufp3_ca_2
  wire :p3_arbcp3_cpxdp_qsel0_bufp3_ca_l_2
  wire :p3_arbcp3_cpxdp_qsel1_bufp3_ca_2
  wire :p3_arbcp3_cpxdp_shift_bufp3_cx_l_2
  wire :p3_arbcp4_cpxdp_grant_bufp3_ca_l_2
  wire :p3_arbcp4_cpxdp_q0_hold_bufp3_ca_2
  wire :p3_arbcp4_cpxdp_qsel0_bufp3_ca_l_2
  wire :p3_arbcp4_cpxdp_qsel1_bufp3_ca_2
  wire :p3_arbcp4_cpxdp_shift_bufp3_cx_l_2
  wire :p3_arbcp5_cpxdp_grant_bufp3_ca_l_2
  wire :p3_arbcp5_cpxdp_q0_hold_bufp3_ca_2
  wire :p3_arbcp5_cpxdp_qsel0_bufp3_ca_l_2
  wire :p3_arbcp5_cpxdp_qsel1_bufp3_ca_2
  wire :p3_arbcp5_cpxdp_shift_bufp3_cx_l_2
  wire :p3_arbcp6_cpxdp_grant_bufp3_ca_l_2
  wire :p3_arbcp6_cpxdp_q0_hold_bufp3_ca_2
  wire :p3_arbcp6_cpxdp_qsel0_bufp3_ca_l_2
  wire :p3_arbcp6_cpxdp_qsel1_bufp3_ca_2
  wire :p3_arbcp6_cpxdp_shift_bufp3_cx_l_2
  wire :p3_arbcp7_cpxdp_grant_bufp3_ca_l_2
  wire :p3_arbcp7_cpxdp_q0_hold_bufp3_ca_2
  wire :p3_arbcp7_cpxdp_qsel0_bufp3_ca_l_2
  wire :p3_arbcp7_cpxdp_qsel1_bufp3_ca_2
  wire :p3_arbcp7_cpxdp_shift_bufp3_cx_l_2
  wire :p3_arbcp0_cpxdp_grant_arbbf_ca_5
  wire :p3_arbcp0_cpxdp_q0_hold_arbbf_ca_l_5
  wire :p3_arbcp0_cpxdp_qsel0_arbbf_ca_5
  wire :p3_arbcp0_cpxdp_qsel1_arbbf_ca_l_5
  wire :p3_arbcp0_cpxdp_shift_arbbf_cx_5
  wire :p3_arbcp1_cpxdp_grant_arbbf_ca_5
  wire :p3_arbcp1_cpxdp_q0_hold_arbbf_ca_l_5
  wire :p3_arbcp1_cpxdp_qsel0_arbbf_ca_5
  wire :p3_arbcp1_cpxdp_qsel1_arbbf_ca_l_5
  wire :p3_arbcp1_cpxdp_shift_arbbf_cx_5
  wire :p3_arbcp2_cpxdp_grant_arbbf_ca_5
  wire :p3_arbcp2_cpxdp_q0_hold_arbbf_ca_l_5
  wire :p3_arbcp2_cpxdp_qsel0_arbbf_ca_5
  wire :p3_arbcp2_cpxdp_qsel1_arbbf_ca_l_5
  wire :p3_arbcp2_cpxdp_shift_arbbf_cx_5
  wire :p3_arbcp3_cpxdp_grant_arbbf_ca_5
  wire :p3_arbcp3_cpxdp_q0_hold_arbbf_ca_l_5
  wire :p3_arbcp3_cpxdp_qsel0_arbbf_ca_5
  wire :p3_arbcp3_cpxdp_qsel1_arbbf_ca_l_5
  wire :p3_arbcp3_cpxdp_shift_arbbf_cx_5
  wire :p3_arbcp4_cpxdp_grant_arbbf_ca_5
  wire :p3_arbcp4_cpxdp_q0_hold_arbbf_ca_l_5
  wire :p3_arbcp4_cpxdp_qsel0_arbbf_ca_5
  wire :p3_arbcp4_cpxdp_qsel1_arbbf_ca_l_5
  wire :p3_arbcp4_cpxdp_shift_arbbf_cx_5
  wire :p3_arbcp5_cpxdp_grant_arbbf_ca_5
  wire :p3_arbcp5_cpxdp_q0_hold_arbbf_ca_l_5
  wire :p3_arbcp5_cpxdp_qsel0_arbbf_ca_5
  wire :p3_arbcp5_cpxdp_qsel1_arbbf_ca_l_5
  wire :p3_arbcp5_cpxdp_shift_arbbf_cx_5
  wire :p3_arbcp6_cpxdp_grant_arbbf_ca_5
  wire :p3_arbcp6_cpxdp_q0_hold_arbbf_ca_l_5
  wire :p3_arbcp6_cpxdp_qsel0_arbbf_ca_5
  wire :p3_arbcp6_cpxdp_qsel1_arbbf_ca_l_5
  wire :p3_arbcp6_cpxdp_shift_arbbf_cx_5
  wire :p3_arbcp7_cpxdp_grant_arbbf_ca_5
  wire :p3_arbcp7_cpxdp_q0_hold_arbbf_ca_l_5
  wire :p3_arbcp7_cpxdp_qsel0_arbbf_ca_5
  wire :p3_arbcp7_cpxdp_qsel1_arbbf_ca_l_5
  wire :p3_arbcp7_cpxdp_shift_arbbf_cx_5
  wire :p3_arbcp0_cpxdp_grant_arbbf_ca_2
  wire :p3_arbcp0_cpxdp_q0_hold_arbbf_ca_l_2
  wire :p3_arbcp0_cpxdp_qsel0_arbbf_ca_2
  wire :p3_arbcp0_cpxdp_qsel1_arbbf_ca_l_2
  wire :p3_arbcp0_cpxdp_shift_arbbf_cx_2
  wire :p3_arbcp1_cpxdp_grant_arbbf_ca_2
  wire :p3_arbcp1_cpxdp_q0_hold_arbbf_ca_l_2
  wire :p3_arbcp1_cpxdp_qsel0_arbbf_ca_2
  wire :p3_arbcp1_cpxdp_qsel1_arbbf_ca_l_2
  wire :p3_arbcp1_cpxdp_shift_arbbf_cx_2
  wire :p3_arbcp2_cpxdp_grant_arbbf_ca_2
  wire :p3_arbcp2_cpxdp_q0_hold_arbbf_ca_l_2
  wire :p3_arbcp2_cpxdp_qsel0_arbbf_ca_2
  wire :p3_arbcp2_cpxdp_qsel1_arbbf_ca_l_2
  wire :p3_arbcp2_cpxdp_shift_arbbf_cx_2
  wire :p3_arbcp3_cpxdp_grant_arbbf_ca_2
  wire :p3_arbcp3_cpxdp_q0_hold_arbbf_ca_l_2
  wire :p3_arbcp3_cpxdp_qsel0_arbbf_ca_2
  wire :p3_arbcp3_cpxdp_qsel1_arbbf_ca_l_2
  wire :p3_arbcp3_cpxdp_shift_arbbf_cx_2
  wire :p3_arbcp4_cpxdp_grant_arbbf_ca_2
  wire :p3_arbcp4_cpxdp_q0_hold_arbbf_ca_l_2
  wire :p3_arbcp4_cpxdp_qsel0_arbbf_ca_2
  wire :p3_arbcp4_cpxdp_qsel1_arbbf_ca_l_2
  wire :p3_arbcp4_cpxdp_shift_arbbf_cx_2
  wire :p3_arbcp5_cpxdp_grant_arbbf_ca_2
  wire :p3_arbcp5_cpxdp_q0_hold_arbbf_ca_l_2
  wire :p3_arbcp5_cpxdp_qsel0_arbbf_ca_2
  wire :p3_arbcp5_cpxdp_qsel1_arbbf_ca_l_2
  wire :p3_arbcp5_cpxdp_shift_arbbf_cx_2
  wire :p3_arbcp6_cpxdp_grant_arbbf_ca_2
  wire :p3_arbcp6_cpxdp_q0_hold_arbbf_ca_l_2
  wire :p3_arbcp6_cpxdp_qsel0_arbbf_ca_2
  wire :p3_arbcp6_cpxdp_qsel1_arbbf_ca_l_2
  wire :p3_arbcp6_cpxdp_shift_arbbf_cx_2
  wire :p3_arbcp7_cpxdp_grant_arbbf_ca_2
  wire :p3_arbcp7_cpxdp_q0_hold_arbbf_ca_l_2
  wire :p3_arbcp7_cpxdp_qsel0_arbbf_ca_2
  wire :p3_arbcp7_cpxdp_qsel1_arbbf_ca_l_2
  wire :p3_arbcp7_cpxdp_shift_arbbf_cx_2
  wire :pdr_even_arbcp0_cpxdp_grant_ca
  wire :pdr_even_arbcp0_cpxdp_q0_hold_ca_l
  wire :pdr_even_arbcp0_cpxdp_qsel0_ca
  wire :pdr_even_arbcp0_cpxdp_qsel1_ca_l
  wire :pdr_even_arbcp0_cpxdp_shift_cx
  wire :pdr_even_arbcp2_cpxdp_grant_ca
  wire :pdr_even_arbcp2_cpxdp_q0_hold_ca_l
  wire :pdr_even_arbcp2_cpxdp_qsel0_ca
  wire :pdr_even_arbcp2_cpxdp_qsel1_ca_l
  wire :pdr_even_arbcp2_cpxdp_shift_cx
  wire :pdr_even_arbcp4_cpxdp_grant_ca
  wire :pdr_even_arbcp4_cpxdp_q0_hold_ca_l
  wire :pdr_even_arbcp4_cpxdp_qsel0_ca
  wire :pdr_even_arbcp4_cpxdp_qsel1_ca_l
  wire :pdr_even_arbcp4_cpxdp_shift_cx
  wire :pdr_even_arbcp6_cpxdp_grant_ca
  wire :pdr_even_arbcp6_cpxdp_q0_hold_ca_l
  wire :pdr_even_arbcp6_cpxdp_qsel0_ca
  wire :pdr_even_arbcp6_cpxdp_qsel1_ca_l
  wire :pdr_even_arbcp6_cpxdp_shift_cx
  wire :pdr_even_arbcp0_cpxdp_grant_bufp3_ca
  wire :pdr_even_arbcp0_cpxdp_q0_hold_bufp3_ca_l
  wire :pdr_even_arbcp0_cpxdp_qsel0_bufp3_ca
  wire :pdr_even_arbcp0_cpxdp_qsel1_bufp3_ca_l
  wire :pdr_even_arbcp0_cpxdp_shift_bufp3_cx
  wire :pdr_even_arbcp2_cpxdp_grant_bufp3_ca
  wire :pdr_even_arbcp2_cpxdp_q0_hold_bufp3_ca_l
  wire :pdr_even_arbcp2_cpxdp_qsel0_bufp3_ca
  wire :pdr_even_arbcp2_cpxdp_qsel1_bufp3_ca_l
  wire :pdr_even_arbcp2_cpxdp_shift_bufp3_cx
  wire :pdr_even_arbcp4_cpxdp_grant_bufp3_ca
  wire :pdr_even_arbcp4_cpxdp_q0_hold_bufp3_ca_l
  wire :pdr_even_arbcp4_cpxdp_qsel0_bufp3_ca
  wire :pdr_even_arbcp4_cpxdp_qsel1_bufp3_ca_l
  wire :pdr_even_arbcp4_cpxdp_shift_bufp3_cx
  wire :pdr_even_arbcp6_cpxdp_grant_bufp3_ca
  wire :pdr_even_arbcp6_cpxdp_q0_hold_bufp3_ca_l
  wire :pdr_even_arbcp6_cpxdp_qsel0_bufp3_ca
  wire :pdr_even_arbcp6_cpxdp_qsel1_bufp3_ca_l
  wire :pdr_even_arbcp6_cpxdp_shift_bufp3_cx
  wire :pdr_odd_arbcp0_cpxdp_grant_ca
  wire :pdr_odd_arbcp0_cpxdp_q0_hold_ca_l
  wire :pdr_odd_arbcp0_cpxdp_qsel0_ca
  wire :pdr_odd_arbcp0_cpxdp_qsel1_ca_l
  wire :pdr_odd_arbcp0_cpxdp_shift_cx
  wire :pdr_odd_arbcp2_cpxdp_grant_ca
  wire :pdr_odd_arbcp2_cpxdp_q0_hold_ca_l
  wire :pdr_odd_arbcp2_cpxdp_qsel0_ca
  wire :pdr_odd_arbcp2_cpxdp_qsel1_ca_l
  wire :pdr_odd_arbcp2_cpxdp_shift_cx
  wire :pdr_odd_arbcp4_cpxdp_grant_ca
  wire :pdr_odd_arbcp4_cpxdp_q0_hold_ca_l
  wire :pdr_odd_arbcp4_cpxdp_qsel0_ca
  wire :pdr_odd_arbcp4_cpxdp_qsel1_ca_l
  wire :pdr_odd_arbcp4_cpxdp_shift_cx
  wire :pdr_odd_arbcp6_cpxdp_grant_ca
  wire :pdr_odd_arbcp6_cpxdp_q0_hold_ca_l
  wire :pdr_odd_arbcp6_cpxdp_qsel0_ca
  wire :pdr_odd_arbcp6_cpxdp_qsel1_ca_l
  wire :pdr_odd_arbcp6_cpxdp_shift_cx
  wire :pdr_odd_arbcp0_cpxdp_grant_bufp3_ca
  wire :pdr_odd_arbcp0_cpxdp_q0_hold_bufp3_ca_l
  wire :pdr_odd_arbcp0_cpxdp_qsel0_bufp3_ca
  wire :pdr_odd_arbcp0_cpxdp_qsel1_bufp3_ca_l
  wire :pdr_odd_arbcp0_cpxdp_shift_bufp3_cx
  wire :pdr_odd_arbcp2_cpxdp_grant_bufp3_ca
  wire :pdr_odd_arbcp2_cpxdp_q0_hold_bufp3_ca_l
  wire :pdr_odd_arbcp2_cpxdp_qsel0_bufp3_ca
  wire :pdr_odd_arbcp2_cpxdp_qsel1_bufp3_ca_l
  wire :pdr_odd_arbcp2_cpxdp_shift_bufp3_cx
  wire :pdr_odd_arbcp4_cpxdp_grant_bufp3_ca
  wire :pdr_odd_arbcp4_cpxdp_q0_hold_bufp3_ca_l
  wire :pdr_odd_arbcp4_cpxdp_qsel0_bufp3_ca
  wire :pdr_odd_arbcp4_cpxdp_qsel1_bufp3_ca_l
  wire :pdr_odd_arbcp4_cpxdp_shift_bufp3_cx
  wire :pdr_odd_arbcp6_cpxdp_grant_bufp3_ca
  wire :pdr_odd_arbcp6_cpxdp_q0_hold_bufp3_ca_l
  wire :pdr_odd_arbcp6_cpxdp_qsel0_bufp3_ca
  wire :pdr_odd_arbcp6_cpxdp_qsel1_bufp3_ca_l
  wire :pdr_odd_arbcp6_cpxdp_shift_bufp3_cx
  wire :p4_scache3_cpx_req_bufp4_cq, width: 8
  wire :p4_io_cpx_req_bufp4_cq, width: 8
  wire :p4_cpx_scache3_grant_bufp4_ca, width: 8
  wire :p4_even_arbcp0_cpxdp_grant_ca
  wire :p4_even_arbcp0_cpxdp_q0_hold_ca_l
  wire :p4_even_arbcp0_cpxdp_qsel0_ca
  wire :p4_even_arbcp0_cpxdp_qsel1_ca_l
  wire :p4_even_arbcp0_cpxdp_shift_cx
  wire :p4_even_arbcp2_cpxdp_grant_ca
  wire :p4_even_arbcp2_cpxdp_q0_hold_ca_l
  wire :p4_even_arbcp2_cpxdp_qsel0_ca
  wire :p4_even_arbcp2_cpxdp_qsel1_ca_l
  wire :p4_even_arbcp2_cpxdp_shift_cx
  wire :p4_even_arbcp4_cpxdp_grant_ca
  wire :p4_even_arbcp4_cpxdp_q0_hold_ca_l
  wire :p4_even_arbcp4_cpxdp_qsel0_ca
  wire :p4_even_arbcp4_cpxdp_qsel1_ca_l
  wire :p4_even_arbcp4_cpxdp_shift_cx
  wire :p4_even_arbcp6_cpxdp_grant_ca
  wire :p4_even_arbcp6_cpxdp_q0_hold_ca_l
  wire :p4_even_arbcp6_cpxdp_qsel0_ca
  wire :p4_even_arbcp6_cpxdp_qsel1_ca_l
  wire :p4_even_arbcp6_cpxdp_shift_cx
  wire :p4_even_arbcp0_cpxdp_grant_bufp3_ca_l
  wire :p4_even_arbcp0_cpxdp_q0_hold_bufp3_ca
  wire :p4_even_arbcp0_cpxdp_qsel0_bufp3_ca_l
  wire :p4_even_arbcp0_cpxdp_qsel1_bufp3_ca
  wire :p4_even_arbcp0_cpxdp_shift_bufp3_cx_l
  wire :p4_even_arbcp2_cpxdp_grant_bufp3_ca_l
  wire :p4_even_arbcp2_cpxdp_q0_hold_bufp3_ca
  wire :p4_even_arbcp2_cpxdp_qsel0_bufp3_ca_l
  wire :p4_even_arbcp2_cpxdp_qsel1_bufp3_ca
  wire :p4_even_arbcp2_cpxdp_shift_bufp3_cx_l
  wire :p4_even_arbcp4_cpxdp_grant_bufp3_ca_l
  wire :p4_even_arbcp4_cpxdp_q0_hold_bufp3_ca
  wire :p4_even_arbcp4_cpxdp_qsel0_bufp3_ca_l
  wire :p4_even_arbcp4_cpxdp_qsel1_bufp3_ca
  wire :p4_even_arbcp4_cpxdp_shift_bufp3_cx_l
  wire :p4_even_arbcp6_cpxdp_grant_bufp3_ca_l
  wire :p4_even_arbcp6_cpxdp_q0_hold_bufp3_ca
  wire :p4_even_arbcp6_cpxdp_qsel0_bufp3_ca_l
  wire :p4_even_arbcp6_cpxdp_qsel1_bufp3_ca
  wire :p4_even_arbcp6_cpxdp_shift_bufp3_cx_l
  wire :p4_odd_arbcp0_cpxdp_grant_ca
  wire :p4_odd_arbcp0_cpxdp_q0_hold_ca_l
  wire :p4_odd_arbcp0_cpxdp_qsel0_ca
  wire :p4_odd_arbcp0_cpxdp_qsel1_ca_l
  wire :p4_odd_arbcp0_cpxdp_shift_cx
  wire :p4_odd_arbcp2_cpxdp_grant_ca
  wire :p4_odd_arbcp2_cpxdp_q0_hold_ca_l
  wire :p4_odd_arbcp2_cpxdp_qsel0_ca
  wire :p4_odd_arbcp2_cpxdp_qsel1_ca_l
  wire :p4_odd_arbcp2_cpxdp_shift_cx
  wire :p4_odd_arbcp4_cpxdp_grant_ca
  wire :p4_odd_arbcp4_cpxdp_q0_hold_ca_l
  wire :p4_odd_arbcp4_cpxdp_qsel0_ca
  wire :p4_odd_arbcp4_cpxdp_qsel1_ca_l
  wire :p4_odd_arbcp4_cpxdp_shift_cx
  wire :p4_odd_arbcp6_cpxdp_grant_ca
  wire :p4_odd_arbcp6_cpxdp_q0_hold_ca_l
  wire :p4_odd_arbcp6_cpxdp_qsel0_ca
  wire :p4_odd_arbcp6_cpxdp_qsel1_ca_l
  wire :p4_odd_arbcp6_cpxdp_shift_cx
  wire :p4_odd_arbcp0_cpxdp_grant_bufp3_ca_l
  wire :p4_odd_arbcp0_cpxdp_q0_hold_bufp3_ca
  wire :p4_odd_arbcp0_cpxdp_qsel0_bufp3_ca_l
  wire :p4_odd_arbcp0_cpxdp_qsel1_bufp3_ca
  wire :p4_odd_arbcp0_cpxdp_shift_bufp3_cx_l
  wire :p4_odd_arbcp2_cpxdp_grant_bufp3_ca_l
  wire :p4_odd_arbcp2_cpxdp_q0_hold_bufp3_ca
  wire :p4_odd_arbcp2_cpxdp_qsel0_bufp3_ca_l
  wire :p4_odd_arbcp2_cpxdp_qsel1_bufp3_ca
  wire :p4_odd_arbcp2_cpxdp_shift_bufp3_cx_l
  wire :p4_odd_arbcp4_cpxdp_grant_bufp3_ca_l
  wire :p4_odd_arbcp4_cpxdp_q0_hold_bufp3_ca
  wire :p4_odd_arbcp4_cpxdp_qsel0_bufp3_ca_l
  wire :p4_odd_arbcp4_cpxdp_qsel1_bufp3_ca
  wire :p4_odd_arbcp4_cpxdp_shift_bufp3_cx_l
  wire :p4_odd_arbcp6_cpxdp_grant_bufp3_ca_l
  wire :p4_odd_arbcp6_cpxdp_q0_hold_bufp3_ca
  wire :p4_odd_arbcp6_cpxdp_qsel0_bufp3_ca_l
  wire :p4_odd_arbcp6_cpxdp_qsel1_bufp3_ca
  wire :p4_odd_arbcp6_cpxdp_shift_bufp3_cx_l
  wire :ff0_cpx_spc_data_cx2, width: 145
  wire :ff1_cpx_spc_data_cx2, width: 145
  wire :ff2_cpx_spc_data_cx2, width: 145
  wire :ff3_cpx_spc_data_cx2, width: 145
  wire :ff4_cpx_spc_data_cx2, width: 145
  wire :ff5_cpx_spc_data_cx2, width: 145
  wire :ff6_cpx_spc_data_cx2, width: 145
  wire :ff7_cpx_spc_data_cx2, width: 145
  wire :ff_io_io_cpx_data_ca2, width: 145
  wire :ff_io_io_cpx_req_cq2, width: 8
  wire :ff_io_grant_cpx_io_grant_cx2, width: 8
  wire :buf_fp_cpx_data_sctag_cpx_data_buf_pa, width: 145
  wire :buf2_fp_cpx_data_sctag_cpx_data_buf_pa, width: 145
  wire :buf_sctag0_cpx_data_sctag_cpx_data_buf_pa, width: 145
  wire :buf_sctag1_cpx_data_sctag_cpx_data_buf_pa, width: 145
  wire :buf_sctag2_cpx_data_sctag_cpx_data_buf_pa, width: 145
  wire :buf_sctag3_cpx_data_sctag_cpx_data_buf_pa, width: 145
  wire :buf1_io_cpx_data_sctag_cpx_data_buf_pa, width: 145
  wire :buf1_io_cpx_io_grant_bufio_ca, width: 8
  wire :buf1_io_io_cpx_req_bufio_cq_l, width: 8

  instance :pm1, CpxBufPm
  port [:pm1, :cpx_scache_grant_bufpm_ca] => :pm1_cpx_scache_grant_bufpm_ca
  port [:pm1, :scache_cpx_req_bufpm_cq] => :pm1_scache_cpx_req_bufpm_cq
  port [:pm1, :scache_cpx_atom_bufpm_cq] => :scache1_cpx_atom_bufpm_cq
  port :cpx_scache1_grant_ca => [:pm1, :cpx_scache_grant_ca]
  port :scache1_cpx_req_bufpt_cq_l => [:pm1, :scache_cpx_req_bufpt_cq_l]
  port :scache1_cpx_atom_bufpt_cq_l => [:pm1, :scache_cpx_atom_bufpt_cq_l]

  instance :pm2, CpxBufPm
  port [:pm2, :cpx_scache_grant_bufpm_ca] => :pm2_cpx_scache_grant_bufpm_ca
  port [:pm2, :scache_cpx_req_bufpm_cq] => :pm2_scache_cpx_req_bufpm_cq
  port [:pm2, :scache_cpx_atom_bufpm_cq] => :scache2_cpx_atom_bufpm_cq
  port :cpx_scache2_grant_ca => [:pm2, :cpx_scache_grant_ca]
  port :scache2_cpx_req_bufpt_cq_l => [:pm2, :scache_cpx_req_bufpt_cq_l]
  port :scache2_cpx_atom_bufpt_cq_l => [:pm2, :scache_cpx_atom_bufpt_cq_l]

  instance :pm1_even, CpxBufPmEven
  port [:pm1_even, :arbcp0_cpxdp_grant_ca] => :pm1_even_arbcp0_cpxdp_grant_ca
  port [:pm1_even, :arbcp0_cpxdp_q0_hold_ca_l] => :pm1_even_arbcp0_cpxdp_q0_hold_ca_l
  port [:pm1_even, :arbcp0_cpxdp_qsel0_ca] => :pm1_even_arbcp0_cpxdp_qsel0_ca
  port [:pm1_even, :arbcp0_cpxdp_qsel1_ca_l] => :pm1_even_arbcp0_cpxdp_qsel1_ca_l
  port [:pm1_even, :arbcp0_cpxdp_shift_cx] => :pm1_even_arbcp0_cpxdp_shift_cx
  port [:pm1_even, :arbcp2_cpxdp_grant_ca] => :pm1_even_arbcp2_cpxdp_grant_ca
  port [:pm1_even, :arbcp2_cpxdp_q0_hold_ca_l] => :pm1_even_arbcp2_cpxdp_q0_hold_ca_l
  port [:pm1_even, :arbcp2_cpxdp_qsel0_ca] => :pm1_even_arbcp2_cpxdp_qsel0_ca
  port [:pm1_even, :arbcp2_cpxdp_qsel1_ca_l] => :pm1_even_arbcp2_cpxdp_qsel1_ca_l
  port [:pm1_even, :arbcp2_cpxdp_shift_cx] => :pm1_even_arbcp2_cpxdp_shift_cx
  port [:pm1_even, :arbcp4_cpxdp_grant_ca] => :pm1_even_arbcp4_cpxdp_grant_ca
  port [:pm1_even, :arbcp4_cpxdp_q0_hold_ca_l] => :pm1_even_arbcp4_cpxdp_q0_hold_ca_l
  port [:pm1_even, :arbcp4_cpxdp_qsel0_ca] => :pm1_even_arbcp4_cpxdp_qsel0_ca
  port [:pm1_even, :arbcp4_cpxdp_qsel1_ca_l] => :pm1_even_arbcp4_cpxdp_qsel1_ca_l
  port [:pm1_even, :arbcp4_cpxdp_shift_cx] => :pm1_even_arbcp4_cpxdp_shift_cx
  port [:pm1_even, :arbcp6_cpxdp_grant_ca] => :pm1_even_arbcp6_cpxdp_grant_ca
  port [:pm1_even, :arbcp6_cpxdp_q0_hold_ca_l] => :pm1_even_arbcp6_cpxdp_q0_hold_ca_l
  port [:pm1_even, :arbcp6_cpxdp_qsel0_ca] => :pm1_even_arbcp6_cpxdp_qsel0_ca
  port [:pm1_even, :arbcp6_cpxdp_qsel1_ca_l] => :pm1_even_arbcp6_cpxdp_qsel1_ca_l
  port [:pm1_even, :arbcp6_cpxdp_shift_cx] => :pm1_even_arbcp6_cpxdp_shift_cx
  port :pm1_even_arbcp0_cpxdp_grant_arbbf_ca_l => [:pm1_even, :arbcp0_cpxdp_grant_arbbf_ca_l]
  port :pm1_even_arbcp0_cpxdp_q0_hold_arbbf_ca => [:pm1_even, :arbcp0_cpxdp_q0_hold_arbbf_ca]
  port :pm1_even_arbcp0_cpxdp_qsel0_arbbf_ca_l => [:pm1_even, :arbcp0_cpxdp_qsel0_arbbf_ca_l]
  port :pm1_even_arbcp0_cpxdp_qsel1_arbbf_ca => [:pm1_even, :arbcp0_cpxdp_qsel1_arbbf_ca]
  port :pm1_even_arbcp0_cpxdp_shift_arbbf_cx_l => [:pm1_even, :arbcp0_cpxdp_shift_arbbf_cx_l]
  port :pm1_even_arbcp2_cpxdp_grant_arbbf_ca_l => [:pm1_even, :arbcp2_cpxdp_grant_arbbf_ca_l]
  port :pm1_even_arbcp2_cpxdp_q0_hold_arbbf_ca => [:pm1_even, :arbcp2_cpxdp_q0_hold_arbbf_ca]
  port :pm1_even_arbcp2_cpxdp_qsel0_arbbf_ca_l => [:pm1_even, :arbcp2_cpxdp_qsel0_arbbf_ca_l]
  port :pm1_even_arbcp2_cpxdp_qsel1_arbbf_ca => [:pm1_even, :arbcp2_cpxdp_qsel1_arbbf_ca]
  port :pm1_even_arbcp2_cpxdp_shift_arbbf_cx_l => [:pm1_even, :arbcp2_cpxdp_shift_arbbf_cx_l]
  port :pm1_even_arbcp4_cpxdp_grant_arbbf_ca_l => [:pm1_even, :arbcp4_cpxdp_grant_arbbf_ca_l]
  port :pm1_even_arbcp4_cpxdp_q0_hold_arbbf_ca => [:pm1_even, :arbcp4_cpxdp_q0_hold_arbbf_ca]
  port :pm1_even_arbcp4_cpxdp_qsel0_arbbf_ca_l => [:pm1_even, :arbcp4_cpxdp_qsel0_arbbf_ca_l]
  port :pm1_even_arbcp4_cpxdp_qsel1_arbbf_ca => [:pm1_even, :arbcp4_cpxdp_qsel1_arbbf_ca]
  port :pm1_even_arbcp4_cpxdp_shift_arbbf_cx_l => [:pm1_even, :arbcp4_cpxdp_shift_arbbf_cx_l]
  port :pm1_even_arbcp6_cpxdp_grant_arbbf_ca_l => [:pm1_even, :arbcp6_cpxdp_grant_arbbf_ca_l]
  port :pm1_even_arbcp6_cpxdp_q0_hold_arbbf_ca => [:pm1_even, :arbcp6_cpxdp_q0_hold_arbbf_ca]
  port :pm1_even_arbcp6_cpxdp_qsel0_arbbf_ca_l => [:pm1_even, :arbcp6_cpxdp_qsel0_arbbf_ca_l]
  port :pm1_even_arbcp6_cpxdp_qsel1_arbbf_ca => [:pm1_even, :arbcp6_cpxdp_qsel1_arbbf_ca]
  port :pm1_even_arbcp6_cpxdp_shift_arbbf_cx_l => [:pm1_even, :arbcp6_cpxdp_shift_arbbf_cx_l]

  instance :pm2_even, CpxBufPmEven
  port [:pm2_even, :arbcp0_cpxdp_grant_ca] => :pm2_even_arbcp0_cpxdp_grant_ca
  port [:pm2_even, :arbcp0_cpxdp_q0_hold_ca_l] => :pm2_even_arbcp0_cpxdp_q0_hold_ca_l
  port [:pm2_even, :arbcp0_cpxdp_qsel0_ca] => :pm2_even_arbcp0_cpxdp_qsel0_ca
  port [:pm2_even, :arbcp0_cpxdp_qsel1_ca_l] => :pm2_even_arbcp0_cpxdp_qsel1_ca_l
  port [:pm2_even, :arbcp0_cpxdp_shift_cx] => :pm2_even_arbcp0_cpxdp_shift_cx
  port [:pm2_even, :arbcp2_cpxdp_grant_ca] => :pm2_even_arbcp2_cpxdp_grant_ca
  port [:pm2_even, :arbcp2_cpxdp_q0_hold_ca_l] => :pm2_even_arbcp2_cpxdp_q0_hold_ca_l
  port [:pm2_even, :arbcp2_cpxdp_qsel0_ca] => :pm2_even_arbcp2_cpxdp_qsel0_ca
  port [:pm2_even, :arbcp2_cpxdp_qsel1_ca_l] => :pm2_even_arbcp2_cpxdp_qsel1_ca_l
  port [:pm2_even, :arbcp2_cpxdp_shift_cx] => :pm2_even_arbcp2_cpxdp_shift_cx
  port [:pm2_even, :arbcp4_cpxdp_grant_ca] => :pm2_even_arbcp4_cpxdp_grant_ca
  port [:pm2_even, :arbcp4_cpxdp_q0_hold_ca_l] => :pm2_even_arbcp4_cpxdp_q0_hold_ca_l
  port [:pm2_even, :arbcp4_cpxdp_qsel0_ca] => :pm2_even_arbcp4_cpxdp_qsel0_ca
  port [:pm2_even, :arbcp4_cpxdp_qsel1_ca_l] => :pm2_even_arbcp4_cpxdp_qsel1_ca_l
  port [:pm2_even, :arbcp4_cpxdp_shift_cx] => :pm2_even_arbcp4_cpxdp_shift_cx
  port [:pm2_even, :arbcp6_cpxdp_grant_ca] => :pm2_even_arbcp6_cpxdp_grant_ca
  port [:pm2_even, :arbcp6_cpxdp_q0_hold_ca_l] => :pm2_even_arbcp6_cpxdp_q0_hold_ca_l
  port [:pm2_even, :arbcp6_cpxdp_qsel0_ca] => :pm2_even_arbcp6_cpxdp_qsel0_ca
  port [:pm2_even, :arbcp6_cpxdp_qsel1_ca_l] => :pm2_even_arbcp6_cpxdp_qsel1_ca_l
  port [:pm2_even, :arbcp6_cpxdp_shift_cx] => :pm2_even_arbcp6_cpxdp_shift_cx
  port :pm2_even_arbcp0_cpxdp_grant_arbbf_ca_l => [:pm2_even, :arbcp0_cpxdp_grant_arbbf_ca_l]
  port :pm2_even_arbcp0_cpxdp_q0_hold_arbbf_ca => [:pm2_even, :arbcp0_cpxdp_q0_hold_arbbf_ca]
  port :pm2_even_arbcp0_cpxdp_qsel0_arbbf_ca_l => [:pm2_even, :arbcp0_cpxdp_qsel0_arbbf_ca_l]
  port :pm2_even_arbcp0_cpxdp_qsel1_arbbf_ca => [:pm2_even, :arbcp0_cpxdp_qsel1_arbbf_ca]
  port :pm2_even_arbcp0_cpxdp_shift_arbbf_cx_l => [:pm2_even, :arbcp0_cpxdp_shift_arbbf_cx_l]
  port :pm2_even_arbcp2_cpxdp_grant_arbbf_ca_l => [:pm2_even, :arbcp2_cpxdp_grant_arbbf_ca_l]
  port :pm2_even_arbcp2_cpxdp_q0_hold_arbbf_ca => [:pm2_even, :arbcp2_cpxdp_q0_hold_arbbf_ca]
  port :pm2_even_arbcp2_cpxdp_qsel0_arbbf_ca_l => [:pm2_even, :arbcp2_cpxdp_qsel0_arbbf_ca_l]
  port :pm2_even_arbcp2_cpxdp_qsel1_arbbf_ca => [:pm2_even, :arbcp2_cpxdp_qsel1_arbbf_ca]
  port :pm2_even_arbcp2_cpxdp_shift_arbbf_cx_l => [:pm2_even, :arbcp2_cpxdp_shift_arbbf_cx_l]
  port :pm2_even_arbcp4_cpxdp_grant_arbbf_ca_l => [:pm2_even, :arbcp4_cpxdp_grant_arbbf_ca_l]
  port :pm2_even_arbcp4_cpxdp_q0_hold_arbbf_ca => [:pm2_even, :arbcp4_cpxdp_q0_hold_arbbf_ca]
  port :pm2_even_arbcp4_cpxdp_qsel0_arbbf_ca_l => [:pm2_even, :arbcp4_cpxdp_qsel0_arbbf_ca_l]
  port :pm2_even_arbcp4_cpxdp_qsel1_arbbf_ca => [:pm2_even, :arbcp4_cpxdp_qsel1_arbbf_ca]
  port :pm2_even_arbcp4_cpxdp_shift_arbbf_cx_l => [:pm2_even, :arbcp4_cpxdp_shift_arbbf_cx_l]
  port :pm2_even_arbcp6_cpxdp_grant_arbbf_ca_l => [:pm2_even, :arbcp6_cpxdp_grant_arbbf_ca_l]
  port :pm2_even_arbcp6_cpxdp_q0_hold_arbbf_ca => [:pm2_even, :arbcp6_cpxdp_q0_hold_arbbf_ca]
  port :pm2_even_arbcp6_cpxdp_qsel0_arbbf_ca_l => [:pm2_even, :arbcp6_cpxdp_qsel0_arbbf_ca_l]
  port :pm2_even_arbcp6_cpxdp_qsel1_arbbf_ca => [:pm2_even, :arbcp6_cpxdp_qsel1_arbbf_ca]
  port :pm2_even_arbcp6_cpxdp_shift_arbbf_cx_l => [:pm2_even, :arbcp6_cpxdp_shift_arbbf_cx_l]

  instance :pm1_odd, CpxBufPmEven
  port [:pm1_odd, :arbcp0_cpxdp_grant_ca] => :pm1_odd_arbcp0_cpxdp_grant_ca
  port [:pm1_odd, :arbcp0_cpxdp_q0_hold_ca_l] => :pm1_odd_arbcp0_cpxdp_q0_hold_ca_l
  port [:pm1_odd, :arbcp0_cpxdp_qsel0_ca] => :pm1_odd_arbcp0_cpxdp_qsel0_ca
  port [:pm1_odd, :arbcp0_cpxdp_qsel1_ca_l] => :pm1_odd_arbcp0_cpxdp_qsel1_ca_l
  port [:pm1_odd, :arbcp0_cpxdp_shift_cx] => :pm1_odd_arbcp0_cpxdp_shift_cx
  port [:pm1_odd, :arbcp2_cpxdp_grant_ca] => :pm1_odd_arbcp2_cpxdp_grant_ca
  port [:pm1_odd, :arbcp2_cpxdp_q0_hold_ca_l] => :pm1_odd_arbcp2_cpxdp_q0_hold_ca_l
  port [:pm1_odd, :arbcp2_cpxdp_qsel0_ca] => :pm1_odd_arbcp2_cpxdp_qsel0_ca
  port [:pm1_odd, :arbcp2_cpxdp_qsel1_ca_l] => :pm1_odd_arbcp2_cpxdp_qsel1_ca_l
  port [:pm1_odd, :arbcp2_cpxdp_shift_cx] => :pm1_odd_arbcp2_cpxdp_shift_cx
  port [:pm1_odd, :arbcp4_cpxdp_grant_ca] => :pm1_odd_arbcp4_cpxdp_grant_ca
  port [:pm1_odd, :arbcp4_cpxdp_q0_hold_ca_l] => :pm1_odd_arbcp4_cpxdp_q0_hold_ca_l
  port [:pm1_odd, :arbcp4_cpxdp_qsel0_ca] => :pm1_odd_arbcp4_cpxdp_qsel0_ca
  port [:pm1_odd, :arbcp4_cpxdp_qsel1_ca_l] => :pm1_odd_arbcp4_cpxdp_qsel1_ca_l
  port [:pm1_odd, :arbcp4_cpxdp_shift_cx] => :pm1_odd_arbcp4_cpxdp_shift_cx
  port [:pm1_odd, :arbcp6_cpxdp_grant_ca] => :pm1_odd_arbcp6_cpxdp_grant_ca
  port [:pm1_odd, :arbcp6_cpxdp_q0_hold_ca_l] => :pm1_odd_arbcp6_cpxdp_q0_hold_ca_l
  port [:pm1_odd, :arbcp6_cpxdp_qsel0_ca] => :pm1_odd_arbcp6_cpxdp_qsel0_ca
  port [:pm1_odd, :arbcp6_cpxdp_qsel1_ca_l] => :pm1_odd_arbcp6_cpxdp_qsel1_ca_l
  port [:pm1_odd, :arbcp6_cpxdp_shift_cx] => :pm1_odd_arbcp6_cpxdp_shift_cx
  port :pm1_odd_arbcp0_cpxdp_grant_arbbf_ca_l => [:pm1_odd, :arbcp0_cpxdp_grant_arbbf_ca_l]
  port :pm1_odd_arbcp0_cpxdp_q0_hold_arbbf_ca => [:pm1_odd, :arbcp0_cpxdp_q0_hold_arbbf_ca]
  port :pm1_odd_arbcp0_cpxdp_qsel0_arbbf_ca_l => [:pm1_odd, :arbcp0_cpxdp_qsel0_arbbf_ca_l]
  port :pm1_odd_arbcp0_cpxdp_qsel1_arbbf_ca => [:pm1_odd, :arbcp0_cpxdp_qsel1_arbbf_ca]
  port :pm1_odd_arbcp0_cpxdp_shift_arbbf_cx_l => [:pm1_odd, :arbcp0_cpxdp_shift_arbbf_cx_l]
  port :pm1_odd_arbcp2_cpxdp_grant_arbbf_ca_l => [:pm1_odd, :arbcp2_cpxdp_grant_arbbf_ca_l]
  port :pm1_odd_arbcp2_cpxdp_q0_hold_arbbf_ca => [:pm1_odd, :arbcp2_cpxdp_q0_hold_arbbf_ca]
  port :pm1_odd_arbcp2_cpxdp_qsel0_arbbf_ca_l => [:pm1_odd, :arbcp2_cpxdp_qsel0_arbbf_ca_l]
  port :pm1_odd_arbcp2_cpxdp_qsel1_arbbf_ca => [:pm1_odd, :arbcp2_cpxdp_qsel1_arbbf_ca]
  port :pm1_odd_arbcp2_cpxdp_shift_arbbf_cx_l => [:pm1_odd, :arbcp2_cpxdp_shift_arbbf_cx_l]
  port :pm1_odd_arbcp4_cpxdp_grant_arbbf_ca_l => [:pm1_odd, :arbcp4_cpxdp_grant_arbbf_ca_l]
  port :pm1_odd_arbcp4_cpxdp_q0_hold_arbbf_ca => [:pm1_odd, :arbcp4_cpxdp_q0_hold_arbbf_ca]
  port :pm1_odd_arbcp4_cpxdp_qsel0_arbbf_ca_l => [:pm1_odd, :arbcp4_cpxdp_qsel0_arbbf_ca_l]
  port :pm1_odd_arbcp4_cpxdp_qsel1_arbbf_ca => [:pm1_odd, :arbcp4_cpxdp_qsel1_arbbf_ca]
  port :pm1_odd_arbcp4_cpxdp_shift_arbbf_cx_l => [:pm1_odd, :arbcp4_cpxdp_shift_arbbf_cx_l]
  port :pm1_odd_arbcp6_cpxdp_grant_arbbf_ca_l => [:pm1_odd, :arbcp6_cpxdp_grant_arbbf_ca_l]
  port :pm1_odd_arbcp6_cpxdp_q0_hold_arbbf_ca => [:pm1_odd, :arbcp6_cpxdp_q0_hold_arbbf_ca]
  port :pm1_odd_arbcp6_cpxdp_qsel0_arbbf_ca_l => [:pm1_odd, :arbcp6_cpxdp_qsel0_arbbf_ca_l]
  port :pm1_odd_arbcp6_cpxdp_qsel1_arbbf_ca => [:pm1_odd, :arbcp6_cpxdp_qsel1_arbbf_ca]
  port :pm1_odd_arbcp6_cpxdp_shift_arbbf_cx_l => [:pm1_odd, :arbcp6_cpxdp_shift_arbbf_cx_l]

  instance :pm2_odd, CpxBufPmEven
  port [:pm2_odd, :arbcp0_cpxdp_grant_ca] => :pm2_odd_arbcp0_cpxdp_grant_ca
  port [:pm2_odd, :arbcp0_cpxdp_q0_hold_ca_l] => :pm2_odd_arbcp0_cpxdp_q0_hold_ca_l
  port [:pm2_odd, :arbcp0_cpxdp_qsel0_ca] => :pm2_odd_arbcp0_cpxdp_qsel0_ca
  port [:pm2_odd, :arbcp0_cpxdp_qsel1_ca_l] => :pm2_odd_arbcp0_cpxdp_qsel1_ca_l
  port [:pm2_odd, :arbcp0_cpxdp_shift_cx] => :pm2_odd_arbcp0_cpxdp_shift_cx
  port [:pm2_odd, :arbcp2_cpxdp_grant_ca] => :pm2_odd_arbcp2_cpxdp_grant_ca
  port [:pm2_odd, :arbcp2_cpxdp_q0_hold_ca_l] => :pm2_odd_arbcp2_cpxdp_q0_hold_ca_l
  port [:pm2_odd, :arbcp2_cpxdp_qsel0_ca] => :pm2_odd_arbcp2_cpxdp_qsel0_ca
  port [:pm2_odd, :arbcp2_cpxdp_qsel1_ca_l] => :pm2_odd_arbcp2_cpxdp_qsel1_ca_l
  port [:pm2_odd, :arbcp2_cpxdp_shift_cx] => :pm2_odd_arbcp2_cpxdp_shift_cx
  port [:pm2_odd, :arbcp4_cpxdp_grant_ca] => :pm2_odd_arbcp4_cpxdp_grant_ca
  port [:pm2_odd, :arbcp4_cpxdp_q0_hold_ca_l] => :pm2_odd_arbcp4_cpxdp_q0_hold_ca_l
  port [:pm2_odd, :arbcp4_cpxdp_qsel0_ca] => :pm2_odd_arbcp4_cpxdp_qsel0_ca
  port [:pm2_odd, :arbcp4_cpxdp_qsel1_ca_l] => :pm2_odd_arbcp4_cpxdp_qsel1_ca_l
  port [:pm2_odd, :arbcp4_cpxdp_shift_cx] => :pm2_odd_arbcp4_cpxdp_shift_cx
  port [:pm2_odd, :arbcp6_cpxdp_grant_ca] => :pm2_odd_arbcp6_cpxdp_grant_ca
  port [:pm2_odd, :arbcp6_cpxdp_q0_hold_ca_l] => :pm2_odd_arbcp6_cpxdp_q0_hold_ca_l
  port [:pm2_odd, :arbcp6_cpxdp_qsel0_ca] => :pm2_odd_arbcp6_cpxdp_qsel0_ca
  port [:pm2_odd, :arbcp6_cpxdp_qsel1_ca_l] => :pm2_odd_arbcp6_cpxdp_qsel1_ca_l
  port [:pm2_odd, :arbcp6_cpxdp_shift_cx] => :pm2_odd_arbcp6_cpxdp_shift_cx
  port :pm2_odd_arbcp0_cpxdp_grant_arbbf_ca_l => [:pm2_odd, :arbcp0_cpxdp_grant_arbbf_ca_l]
  port :pm2_odd_arbcp0_cpxdp_q0_hold_arbbf_ca => [:pm2_odd, :arbcp0_cpxdp_q0_hold_arbbf_ca]
  port :pm2_odd_arbcp0_cpxdp_qsel0_arbbf_ca_l => [:pm2_odd, :arbcp0_cpxdp_qsel0_arbbf_ca_l]
  port :pm2_odd_arbcp0_cpxdp_qsel1_arbbf_ca => [:pm2_odd, :arbcp0_cpxdp_qsel1_arbbf_ca]
  port :pm2_odd_arbcp0_cpxdp_shift_arbbf_cx_l => [:pm2_odd, :arbcp0_cpxdp_shift_arbbf_cx_l]
  port :pm2_odd_arbcp2_cpxdp_grant_arbbf_ca_l => [:pm2_odd, :arbcp2_cpxdp_grant_arbbf_ca_l]
  port :pm2_odd_arbcp2_cpxdp_q0_hold_arbbf_ca => [:pm2_odd, :arbcp2_cpxdp_q0_hold_arbbf_ca]
  port :pm2_odd_arbcp2_cpxdp_qsel0_arbbf_ca_l => [:pm2_odd, :arbcp2_cpxdp_qsel0_arbbf_ca_l]
  port :pm2_odd_arbcp2_cpxdp_qsel1_arbbf_ca => [:pm2_odd, :arbcp2_cpxdp_qsel1_arbbf_ca]
  port :pm2_odd_arbcp2_cpxdp_shift_arbbf_cx_l => [:pm2_odd, :arbcp2_cpxdp_shift_arbbf_cx_l]
  port :pm2_odd_arbcp4_cpxdp_grant_arbbf_ca_l => [:pm2_odd, :arbcp4_cpxdp_grant_arbbf_ca_l]
  port :pm2_odd_arbcp4_cpxdp_q0_hold_arbbf_ca => [:pm2_odd, :arbcp4_cpxdp_q0_hold_arbbf_ca]
  port :pm2_odd_arbcp4_cpxdp_qsel0_arbbf_ca_l => [:pm2_odd, :arbcp4_cpxdp_qsel0_arbbf_ca_l]
  port :pm2_odd_arbcp4_cpxdp_qsel1_arbbf_ca => [:pm2_odd, :arbcp4_cpxdp_qsel1_arbbf_ca]
  port :pm2_odd_arbcp4_cpxdp_shift_arbbf_cx_l => [:pm2_odd, :arbcp4_cpxdp_shift_arbbf_cx_l]
  port :pm2_odd_arbcp6_cpxdp_grant_arbbf_ca_l => [:pm2_odd, :arbcp6_cpxdp_grant_arbbf_ca_l]
  port :pm2_odd_arbcp6_cpxdp_q0_hold_arbbf_ca => [:pm2_odd, :arbcp6_cpxdp_q0_hold_arbbf_ca]
  port :pm2_odd_arbcp6_cpxdp_qsel0_arbbf_ca_l => [:pm2_odd, :arbcp6_cpxdp_qsel0_arbbf_ca_l]
  port :pm2_odd_arbcp6_cpxdp_qsel1_arbbf_ca => [:pm2_odd, :arbcp6_cpxdp_qsel1_arbbf_ca]
  port :pm2_odd_arbcp6_cpxdp_shift_arbbf_cx_l => [:pm2_odd, :arbcp6_cpxdp_shift_arbbf_cx_l]

  instance :pt0, CpxBufPt
  port [:pt0, :out0_l] => :pt0_out0_l
  port [:pt0, :out1_l] => :scache0_cpx_atom_bufpt_cq_l
  port [:pt0, :cpx_src_grant_cx] => :pt0_cpx_src_grant_cx
  port [:pt0, :so] => :cpx_buf_top_pt0_so_1
  port :scache0_cpx_req_cq => [:pt0, :in0]
  port :scache0_cpx_atom_cq => [:pt0, :in1]
  port :cpx_scache0_grant_bufp0_ca => [:pt0, :cpx_src_grant_ca]
  port :rclk => [:pt0, :rclk]
  port :pt2_so_1 => [:pt0, :si]
  port :se_buf4_top => [:pt0, :se]

  instance :pt3, CpxBufPt
  port [:pt3, :out0_l] => :pt3_out0_l
  port [:pt3, :out1_l] => :scache3_cpx_atom_bufpt_cq_l
  port [:pt3, :cpx_src_grant_cx] => :pt3_cpx_src_grant_cx
  port [:pt3, :so] => :pt3_so_1
  port :scache3_cpx_req_cq => [:pt3, :in0]
  port :scache3_cpx_atom_cq => [:pt3, :in1]
  port :cpx_scache3_grant_bufp4_ca => [:pt3, :cpx_src_grant_ca]
  port :rclk => [:pt3, :rclk]
  port :fp_so_1 => [:pt3, :si]
  port :se_buf2_bottom => [:pt3, :se]

  instance :pt1, CpxBufPt
  port [:pt1, :out0_l] => :pt1_out0_l
  port [:pt1, :out1_l] => :scache1_cpx_atom_bufpt_cq_l
  port [:pt1, :cpx_src_grant_cx] => :pt1_cpx_src_grant_cx
  port [:pt1, :so] => :pt1_so_1
  port :scache1_cpx_req_cq => [:pt1, :in0]
  port :scache1_cpx_atom_cq => [:pt1, :in1]
  port :cpx_scache1_grant_bufpm_ca => [:pt1, :cpx_src_grant_ca]
  port :rclk => [:pt1, :rclk]
  port :pt3_so_1 => [:pt1, :si]
  port :se_buf4_bottom => [:pt1, :se]

  instance :pt2, CpxBufPt
  port [:pt2, :out0_l] => :pt2_out0_l
  port [:pt2, :out1_l] => :scache2_cpx_atom_bufpt_cq_l
  port [:pt2, :cpx_src_grant_cx] => :pt2_cpx_src_grant_cx
  port [:pt2, :so] => :pt2_so_1
  port :scache2_cpx_req_cq => [:pt2, :in0]
  port :scache2_cpx_atom_cq => [:pt2, :in1]
  port :cpx_scache2_grant_bufpm_ca => [:pt2, :cpx_src_grant_ca]
  port :rclk => [:pt2, :rclk]
  port :pcx_scache2_dat_px2_so_1 => [:pt2, :si]
  port :se_buf2_top => [:pt2, :se]

  instance :fp, CpxBufPt
  port [:fp, :out0_l] => :fp_out0_l
  port [:fp, :so] => :fp_so_1
  port :fp_cpx_req_cq => [:fp, :in0]
  port :fp_in1 => [:fp, :in1]
  port :fp_cpx_src_grant_ca => [:fp, :cpx_src_grant_ca]
  port :rclk => [:fp, :rclk]
  port :io_so_1 => [:fp, :si]
  port :se_buf0_middle => [:fp, :se]

  instance :io, CpxBufPt
  port [:io, :out0_l] => :io_out0_l
  port [:io, :cpx_src_grant_cx] => :io_cpx_src_grant_cx
  port [:io, :so] => :io_so_1
  port :io_cpx_req_cq2 => [:io, :in0]
  port :io_in1 => [:io, :in1]
  port :cpx_io_grant_buf1_io_ca => [:io, :cpx_src_grant_ca]
  port :rclk => [:io, :rclk]
  port :io_cpx_reqdata_ff_so_1 => [:io, :si]
  port :se_buf3_top => [:io, :se]

  instance :p0, CpxBufP0
  port [:p0, :scache0_cpx_req_bufp0_cq] => :p0_scache0_cpx_req_bufp0_cq
  port [:p0, :scache0_cpx_atom_bufp0_cq] => :scache0_cpx_atom_bufp0_cq
  port [:p0, :cpx_scache0_grant_bufp0_ca] => :p0_cpx_scache0_grant_bufp0_ca
  port [:p0, :cpx_spc0_data_rdy_bufp0_cx] => :cpx_spc0_data_rdy_bufp0_cx
  port :scache0_cpx_req_bufpt_cq_l => [:p0, :scache0_cpx_req_bufpt_cq_l]
  port :scache0_cpx_atom_bufpt_cq_l => [:p0, :scache0_cpx_atom_bufpt_cq_l]
  port :cpx_scache0_grant_bufp1_ca_l => [:p0, :cpx_scache0_grant_bufp1_ca_l]
  port :cpx_spc0_data_rdy_bufp1_cx => [:p0, :cpx_spc0_data_rdy_bufp1_cx]

  instance :p0_even, CpxBufP0Even
  port [:p0_even, :arbcp0_cpxdp_grant_ca] => :p0_even_arbcp0_cpxdp_grant_ca
  port [:p0_even, :arbcp0_cpxdp_q0_hold_ca_l] => :p0_even_arbcp0_cpxdp_q0_hold_ca_l
  port [:p0_even, :arbcp0_cpxdp_qsel0_ca] => :p0_even_arbcp0_cpxdp_qsel0_ca
  port [:p0_even, :arbcp0_cpxdp_qsel1_ca_l] => :p0_even_arbcp0_cpxdp_qsel1_ca_l
  port [:p0_even, :arbcp0_cpxdp_shift_cx] => :p0_even_arbcp0_cpxdp_shift_cx
  port [:p0_even, :arbcp2_cpxdp_grant_ca] => :p0_even_arbcp2_cpxdp_grant_ca
  port [:p0_even, :arbcp2_cpxdp_q0_hold_ca_l] => :p0_even_arbcp2_cpxdp_q0_hold_ca_l
  port [:p0_even, :arbcp2_cpxdp_qsel0_ca] => :p0_even_arbcp2_cpxdp_qsel0_ca
  port [:p0_even, :arbcp2_cpxdp_qsel1_ca_l] => :p0_even_arbcp2_cpxdp_qsel1_ca_l
  port [:p0_even, :arbcp2_cpxdp_shift_cx] => :p0_even_arbcp2_cpxdp_shift_cx
  port [:p0_even, :arbcp4_cpxdp_grant_ca] => :p0_even_arbcp4_cpxdp_grant_ca
  port [:p0_even, :arbcp4_cpxdp_q0_hold_ca_l] => :p0_even_arbcp4_cpxdp_q0_hold_ca_l
  port [:p0_even, :arbcp4_cpxdp_qsel0_ca] => :p0_even_arbcp4_cpxdp_qsel0_ca
  port [:p0_even, :arbcp4_cpxdp_qsel1_ca_l] => :p0_even_arbcp4_cpxdp_qsel1_ca_l
  port [:p0_even, :arbcp4_cpxdp_shift_cx] => :p0_even_arbcp4_cpxdp_shift_cx
  port [:p0_even, :arbcp6_cpxdp_grant_ca] => :p0_even_arbcp6_cpxdp_grant_ca
  port [:p0_even, :arbcp6_cpxdp_q0_hold_ca_l] => :p0_even_arbcp6_cpxdp_q0_hold_ca_l
  port [:p0_even, :arbcp6_cpxdp_qsel0_ca] => :p0_even_arbcp6_cpxdp_qsel0_ca
  port [:p0_even, :arbcp6_cpxdp_qsel1_ca_l] => :p0_even_arbcp6_cpxdp_qsel1_ca_l
  port [:p0_even, :arbcp6_cpxdp_shift_cx] => :p0_even_arbcp6_cpxdp_shift_cx
  port :p0_even_arbcp0_cpxdp_grant_bufp1_ca_l => [:p0_even, :arbcp0_cpxdp_grant_bufp1_ca_l]
  port :p0_even_arbcp0_cpxdp_q0_hold_bufp1_ca => [:p0_even, :arbcp0_cpxdp_q0_hold_bufp1_ca]
  port :p0_even_arbcp0_cpxdp_qsel0_bufp1_ca_l => [:p0_even, :arbcp0_cpxdp_qsel0_bufp1_ca_l]
  port :p0_even_arbcp0_cpxdp_qsel1_bufp1_ca => [:p0_even, :arbcp0_cpxdp_qsel1_bufp1_ca]
  port :p0_even_arbcp0_cpxdp_shift_bufp1_cx_l => [:p0_even, :arbcp0_cpxdp_shift_bufp1_cx_l]
  port :p0_even_arbcp2_cpxdp_grant_bufp1_ca_l => [:p0_even, :arbcp2_cpxdp_grant_bufp1_ca_l]
  port :p0_even_arbcp2_cpxdp_q0_hold_bufp1_ca => [:p0_even, :arbcp2_cpxdp_q0_hold_bufp1_ca]
  port :p0_even_arbcp2_cpxdp_qsel0_bufp1_ca_l => [:p0_even, :arbcp2_cpxdp_qsel0_bufp1_ca_l]
  port :p0_even_arbcp2_cpxdp_qsel1_bufp1_ca => [:p0_even, :arbcp2_cpxdp_qsel1_bufp1_ca]
  port :p0_even_arbcp2_cpxdp_shift_bufp1_cx_l => [:p0_even, :arbcp2_cpxdp_shift_bufp1_cx_l]
  port :p0_even_arbcp4_cpxdp_grant_bufp1_ca_l => [:p0_even, :arbcp4_cpxdp_grant_bufp1_ca_l]
  port :p0_even_arbcp4_cpxdp_q0_hold_bufp1_ca => [:p0_even, :arbcp4_cpxdp_q0_hold_bufp1_ca]
  port :p0_even_arbcp4_cpxdp_qsel0_bufp1_ca_l => [:p0_even, :arbcp4_cpxdp_qsel0_bufp1_ca_l]
  port :p0_even_arbcp4_cpxdp_qsel1_bufp1_ca => [:p0_even, :arbcp4_cpxdp_qsel1_bufp1_ca]
  port :p0_even_arbcp4_cpxdp_shift_bufp1_cx_l => [:p0_even, :arbcp4_cpxdp_shift_bufp1_cx_l]
  port :p0_even_arbcp6_cpxdp_grant_bufp1_ca_l => [:p0_even, :arbcp6_cpxdp_grant_bufp1_ca_l]
  port :p0_even_arbcp6_cpxdp_q0_hold_bufp1_ca => [:p0_even, :arbcp6_cpxdp_q0_hold_bufp1_ca]
  port :p0_even_arbcp6_cpxdp_qsel0_bufp1_ca_l => [:p0_even, :arbcp6_cpxdp_qsel0_bufp1_ca_l]
  port :p0_even_arbcp6_cpxdp_qsel1_bufp1_ca => [:p0_even, :arbcp6_cpxdp_qsel1_bufp1_ca]
  port :p0_even_arbcp6_cpxdp_shift_bufp1_cx_l => [:p0_even, :arbcp6_cpxdp_shift_bufp1_cx_l]

  instance :p0_odd, CpxBufP0Even
  port [:p0_odd, :arbcp0_cpxdp_grant_ca] => :p0_odd_arbcp0_cpxdp_grant_ca
  port [:p0_odd, :arbcp0_cpxdp_q0_hold_ca_l] => :p0_odd_arbcp0_cpxdp_q0_hold_ca_l
  port [:p0_odd, :arbcp0_cpxdp_qsel0_ca] => :p0_odd_arbcp0_cpxdp_qsel0_ca
  port [:p0_odd, :arbcp0_cpxdp_qsel1_ca_l] => :p0_odd_arbcp0_cpxdp_qsel1_ca_l
  port [:p0_odd, :arbcp0_cpxdp_shift_cx] => :p0_odd_arbcp0_cpxdp_shift_cx
  port [:p0_odd, :arbcp2_cpxdp_grant_ca] => :p0_odd_arbcp2_cpxdp_grant_ca
  port [:p0_odd, :arbcp2_cpxdp_q0_hold_ca_l] => :p0_odd_arbcp2_cpxdp_q0_hold_ca_l
  port [:p0_odd, :arbcp2_cpxdp_qsel0_ca] => :p0_odd_arbcp2_cpxdp_qsel0_ca
  port [:p0_odd, :arbcp2_cpxdp_qsel1_ca_l] => :p0_odd_arbcp2_cpxdp_qsel1_ca_l
  port [:p0_odd, :arbcp2_cpxdp_shift_cx] => :p0_odd_arbcp2_cpxdp_shift_cx
  port [:p0_odd, :arbcp4_cpxdp_grant_ca] => :p0_odd_arbcp4_cpxdp_grant_ca
  port [:p0_odd, :arbcp4_cpxdp_q0_hold_ca_l] => :p0_odd_arbcp4_cpxdp_q0_hold_ca_l
  port [:p0_odd, :arbcp4_cpxdp_qsel0_ca] => :p0_odd_arbcp4_cpxdp_qsel0_ca
  port [:p0_odd, :arbcp4_cpxdp_qsel1_ca_l] => :p0_odd_arbcp4_cpxdp_qsel1_ca_l
  port [:p0_odd, :arbcp4_cpxdp_shift_cx] => :p0_odd_arbcp4_cpxdp_shift_cx
  port [:p0_odd, :arbcp6_cpxdp_grant_ca] => :p0_odd_arbcp6_cpxdp_grant_ca
  port [:p0_odd, :arbcp6_cpxdp_q0_hold_ca_l] => :p0_odd_arbcp6_cpxdp_q0_hold_ca_l
  port [:p0_odd, :arbcp6_cpxdp_qsel0_ca] => :p0_odd_arbcp6_cpxdp_qsel0_ca
  port [:p0_odd, :arbcp6_cpxdp_qsel1_ca_l] => :p0_odd_arbcp6_cpxdp_qsel1_ca_l
  port [:p0_odd, :arbcp6_cpxdp_shift_cx] => :p0_odd_arbcp6_cpxdp_shift_cx
  port :p0_odd_arbcp0_cpxdp_grant_bufp1_ca_l => [:p0_odd, :arbcp0_cpxdp_grant_bufp1_ca_l]
  port :p0_odd_arbcp0_cpxdp_q0_hold_bufp1_ca => [:p0_odd, :arbcp0_cpxdp_q0_hold_bufp1_ca]
  port :p0_odd_arbcp0_cpxdp_qsel0_bufp1_ca_l => [:p0_odd, :arbcp0_cpxdp_qsel0_bufp1_ca_l]
  port :p0_odd_arbcp0_cpxdp_qsel1_bufp1_ca => [:p0_odd, :arbcp0_cpxdp_qsel1_bufp1_ca]
  port :p0_odd_arbcp0_cpxdp_shift_bufp1_cx_l => [:p0_odd, :arbcp0_cpxdp_shift_bufp1_cx_l]
  port :p0_odd_arbcp2_cpxdp_grant_bufp1_ca_l => [:p0_odd, :arbcp2_cpxdp_grant_bufp1_ca_l]
  port :p0_odd_arbcp2_cpxdp_q0_hold_bufp1_ca => [:p0_odd, :arbcp2_cpxdp_q0_hold_bufp1_ca]
  port :p0_odd_arbcp2_cpxdp_qsel0_bufp1_ca_l => [:p0_odd, :arbcp2_cpxdp_qsel0_bufp1_ca_l]
  port :p0_odd_arbcp2_cpxdp_qsel1_bufp1_ca => [:p0_odd, :arbcp2_cpxdp_qsel1_bufp1_ca]
  port :p0_odd_arbcp2_cpxdp_shift_bufp1_cx_l => [:p0_odd, :arbcp2_cpxdp_shift_bufp1_cx_l]
  port :p0_odd_arbcp4_cpxdp_grant_bufp1_ca_l => [:p0_odd, :arbcp4_cpxdp_grant_bufp1_ca_l]
  port :p0_odd_arbcp4_cpxdp_q0_hold_bufp1_ca => [:p0_odd, :arbcp4_cpxdp_q0_hold_bufp1_ca]
  port :p0_odd_arbcp4_cpxdp_qsel0_bufp1_ca_l => [:p0_odd, :arbcp4_cpxdp_qsel0_bufp1_ca_l]
  port :p0_odd_arbcp4_cpxdp_qsel1_bufp1_ca => [:p0_odd, :arbcp4_cpxdp_qsel1_bufp1_ca]
  port :p0_odd_arbcp4_cpxdp_shift_bufp1_cx_l => [:p0_odd, :arbcp4_cpxdp_shift_bufp1_cx_l]
  port :p0_odd_arbcp6_cpxdp_grant_bufp1_ca_l => [:p0_odd, :arbcp6_cpxdp_grant_bufp1_ca_l]
  port :p0_odd_arbcp6_cpxdp_q0_hold_bufp1_ca => [:p0_odd, :arbcp6_cpxdp_q0_hold_bufp1_ca]
  port :p0_odd_arbcp6_cpxdp_qsel0_bufp1_ca_l => [:p0_odd, :arbcp6_cpxdp_qsel0_bufp1_ca_l]
  port :p0_odd_arbcp6_cpxdp_qsel1_bufp1_ca => [:p0_odd, :arbcp6_cpxdp_qsel1_bufp1_ca]
  port :p0_odd_arbcp6_cpxdp_shift_bufp1_cx_l => [:p0_odd, :arbcp6_cpxdp_shift_bufp1_cx_l]

  instance :p1, CpxBufP1
  port [:p1, :scache0_cpx_req_bufp1_cq] => :p1_scache0_cpx_req_bufp1_cq
  port [:p1, :scache0_cpx_atom_bufp1_cq] => :scache0_cpx_atom_bufp1_cq
  port [:p1, :cpx_scache0_grant_bufp1_ca_l] => :p1_cpx_scache0_grant_bufp1_ca_l
  port [:p1, :cpx_spc0_data_rdy_bufp1_cx] => :cpx_spc0_data_rdy_bufp1_cx
  port [:p1, :cpx_spc1_data_rdy_bufp1_cx] => :cpx_spc1_data_rdy_bufp1_cx
  port [:p1, :cpx_spc2_data_rdy_bufp1_cx] => :cpx_spc2_data_rdy_bufp1_cx
  port [:p1, :arbcp0_cpxdp_grant_bufp1_ca_l_0] => :p1_arbcp0_cpxdp_grant_bufp1_ca_l_0
  port [:p1, :arbcp0_cpxdp_q0_hold_bufp1_ca_0] => :p1_arbcp0_cpxdp_q0_hold_bufp1_ca_0
  port [:p1, :arbcp0_cpxdp_qsel0_bufp1_ca_l_0] => :p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_0
  port [:p1, :arbcp0_cpxdp_qsel1_bufp1_ca_0] => :p1_arbcp0_cpxdp_qsel1_bufp1_ca_0
  port [:p1, :arbcp0_cpxdp_shift_bufp1_cx_l_0] => :p1_arbcp0_cpxdp_shift_bufp1_cx_l_0
  port [:p1, :arbcp1_cpxdp_grant_bufp1_ca_l_0] => :p1_arbcp1_cpxdp_grant_bufp1_ca_l_0
  port [:p1, :arbcp1_cpxdp_q0_hold_bufp1_ca_0] => :p1_arbcp1_cpxdp_q0_hold_bufp1_ca_0
  port [:p1, :arbcp1_cpxdp_qsel0_bufp1_ca_l_0] => :p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_0
  port [:p1, :arbcp1_cpxdp_qsel1_bufp1_ca_0] => :p1_arbcp1_cpxdp_qsel1_bufp1_ca_0
  port [:p1, :arbcp1_cpxdp_shift_bufp1_cx_l_0] => :p1_arbcp1_cpxdp_shift_bufp1_cx_l_0
  port [:p1, :arbcp2_cpxdp_grant_bufp1_ca_l_0] => :p1_arbcp2_cpxdp_grant_bufp1_ca_l_0
  port [:p1, :arbcp2_cpxdp_q0_hold_bufp1_ca_0] => :p1_arbcp2_cpxdp_q0_hold_bufp1_ca_0
  port [:p1, :arbcp2_cpxdp_qsel0_bufp1_ca_l_0] => :p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_0
  port [:p1, :arbcp2_cpxdp_qsel1_bufp1_ca_0] => :p1_arbcp2_cpxdp_qsel1_bufp1_ca_0
  port [:p1, :arbcp2_cpxdp_shift_bufp1_cx_l_0] => :p1_arbcp2_cpxdp_shift_bufp1_cx_l_0
  port [:p1, :arbcp3_cpxdp_grant_bufp1_ca_l_0] => :p1_arbcp3_cpxdp_grant_bufp1_ca_l_0
  port [:p1, :arbcp3_cpxdp_q0_hold_bufp1_ca_0] => :p1_arbcp3_cpxdp_q0_hold_bufp1_ca_0
  port [:p1, :arbcp3_cpxdp_qsel0_bufp1_ca_l_0] => :p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_0
  port [:p1, :arbcp3_cpxdp_qsel1_bufp1_ca_0] => :p1_arbcp3_cpxdp_qsel1_bufp1_ca_0
  port [:p1, :arbcp3_cpxdp_shift_bufp1_cx_l_0] => :p1_arbcp3_cpxdp_shift_bufp1_cx_l_0
  port [:p1, :arbcp4_cpxdp_grant_bufp1_ca_l_0] => :p1_arbcp4_cpxdp_grant_bufp1_ca_l_0
  port [:p1, :arbcp4_cpxdp_q0_hold_bufp1_ca_0] => :p1_arbcp4_cpxdp_q0_hold_bufp1_ca_0
  port [:p1, :arbcp4_cpxdp_qsel0_bufp1_ca_l_0] => :p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_0
  port [:p1, :arbcp4_cpxdp_qsel1_bufp1_ca_0] => :p1_arbcp4_cpxdp_qsel1_bufp1_ca_0
  port [:p1, :arbcp4_cpxdp_shift_bufp1_cx_l_0] => :p1_arbcp4_cpxdp_shift_bufp1_cx_l_0
  port [:p1, :arbcp5_cpxdp_grant_bufp1_ca_l_0] => :p1_arbcp5_cpxdp_grant_bufp1_ca_l_0
  port [:p1, :arbcp5_cpxdp_q0_hold_bufp1_ca_0] => :p1_arbcp5_cpxdp_q0_hold_bufp1_ca_0
  port [:p1, :arbcp5_cpxdp_qsel0_bufp1_ca_l_0] => :p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_0
  port [:p1, :arbcp5_cpxdp_qsel1_bufp1_ca_0] => :p1_arbcp5_cpxdp_qsel1_bufp1_ca_0
  port [:p1, :arbcp5_cpxdp_shift_bufp1_cx_l_0] => :p1_arbcp5_cpxdp_shift_bufp1_cx_l_0
  port [:p1, :arbcp6_cpxdp_grant_bufp1_ca_l_0] => :p1_arbcp6_cpxdp_grant_bufp1_ca_l_0
  port [:p1, :arbcp6_cpxdp_q0_hold_bufp1_ca_0] => :p1_arbcp6_cpxdp_q0_hold_bufp1_ca_0
  port [:p1, :arbcp6_cpxdp_qsel0_bufp1_ca_l_0] => :p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_0
  port [:p1, :arbcp6_cpxdp_qsel1_bufp1_ca_0] => :p1_arbcp6_cpxdp_qsel1_bufp1_ca_0
  port [:p1, :arbcp6_cpxdp_shift_bufp1_cx_l_0] => :p1_arbcp6_cpxdp_shift_bufp1_cx_l_0
  port [:p1, :arbcp7_cpxdp_grant_bufp1_ca_l_0] => :p1_arbcp7_cpxdp_grant_bufp1_ca_l_0
  port [:p1, :arbcp7_cpxdp_q0_hold_bufp1_ca_0] => :p1_arbcp7_cpxdp_q0_hold_bufp1_ca_0
  port [:p1, :arbcp7_cpxdp_qsel0_bufp1_ca_l_0] => :p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_0
  port [:p1, :arbcp7_cpxdp_qsel1_bufp1_ca_0] => :p1_arbcp7_cpxdp_qsel1_bufp1_ca_0
  port [:p1, :arbcp7_cpxdp_shift_bufp1_cx_l_0] => :p1_arbcp7_cpxdp_shift_bufp1_cx_l_0
  port [:p1, :arbcp0_cpxdp_grant_bufp1_ca_l_1] => :p1_arbcp0_cpxdp_grant_bufp1_ca_l_1
  port [:p1, :arbcp0_cpxdp_q0_hold_bufp1_ca_1] => :p1_arbcp0_cpxdp_q0_hold_bufp1_ca_1
  port [:p1, :arbcp0_cpxdp_qsel0_bufp1_ca_l_1] => :p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_1
  port [:p1, :arbcp0_cpxdp_qsel1_bufp1_ca_1] => :p1_arbcp0_cpxdp_qsel1_bufp1_ca_1
  port [:p1, :arbcp0_cpxdp_shift_bufp1_cx_l_1] => :p1_arbcp0_cpxdp_shift_bufp1_cx_l_1
  port [:p1, :arbcp1_cpxdp_grant_bufp1_ca_l_1] => :p1_arbcp1_cpxdp_grant_bufp1_ca_l_1
  port [:p1, :arbcp1_cpxdp_q0_hold_bufp1_ca_1] => :p1_arbcp1_cpxdp_q0_hold_bufp1_ca_1
  port [:p1, :arbcp1_cpxdp_qsel0_bufp1_ca_l_1] => :p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_1
  port [:p1, :arbcp1_cpxdp_qsel1_bufp1_ca_1] => :p1_arbcp1_cpxdp_qsel1_bufp1_ca_1
  port [:p1, :arbcp1_cpxdp_shift_bufp1_cx_l_1] => :p1_arbcp1_cpxdp_shift_bufp1_cx_l_1
  port [:p1, :arbcp2_cpxdp_grant_bufp1_ca_l_1] => :p1_arbcp2_cpxdp_grant_bufp1_ca_l_1
  port [:p1, :arbcp2_cpxdp_q0_hold_bufp1_ca_1] => :p1_arbcp2_cpxdp_q0_hold_bufp1_ca_1
  port [:p1, :arbcp2_cpxdp_qsel0_bufp1_ca_l_1] => :p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_1
  port [:p1, :arbcp2_cpxdp_qsel1_bufp1_ca_1] => :p1_arbcp2_cpxdp_qsel1_bufp1_ca_1
  port [:p1, :arbcp2_cpxdp_shift_bufp1_cx_l_1] => :p1_arbcp2_cpxdp_shift_bufp1_cx_l_1
  port [:p1, :arbcp3_cpxdp_grant_bufp1_ca_l_1] => :p1_arbcp3_cpxdp_grant_bufp1_ca_l_1
  port [:p1, :arbcp3_cpxdp_q0_hold_bufp1_ca_1] => :p1_arbcp3_cpxdp_q0_hold_bufp1_ca_1
  port [:p1, :arbcp3_cpxdp_qsel0_bufp1_ca_l_1] => :p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_1
  port [:p1, :arbcp3_cpxdp_qsel1_bufp1_ca_1] => :p1_arbcp3_cpxdp_qsel1_bufp1_ca_1
  port [:p1, :arbcp3_cpxdp_shift_bufp1_cx_l_1] => :p1_arbcp3_cpxdp_shift_bufp1_cx_l_1
  port [:p1, :arbcp4_cpxdp_grant_bufp1_ca_l_1] => :p1_arbcp4_cpxdp_grant_bufp1_ca_l_1
  port [:p1, :arbcp4_cpxdp_q0_hold_bufp1_ca_1] => :p1_arbcp4_cpxdp_q0_hold_bufp1_ca_1
  port [:p1, :arbcp4_cpxdp_qsel0_bufp1_ca_l_1] => :p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_1
  port [:p1, :arbcp4_cpxdp_qsel1_bufp1_ca_1] => :p1_arbcp4_cpxdp_qsel1_bufp1_ca_1
  port [:p1, :arbcp4_cpxdp_shift_bufp1_cx_l_1] => :p1_arbcp4_cpxdp_shift_bufp1_cx_l_1
  port [:p1, :arbcp5_cpxdp_grant_bufp1_ca_l_1] => :p1_arbcp5_cpxdp_grant_bufp1_ca_l_1
  port [:p1, :arbcp5_cpxdp_q0_hold_bufp1_ca_1] => :p1_arbcp5_cpxdp_q0_hold_bufp1_ca_1
  port [:p1, :arbcp5_cpxdp_qsel0_bufp1_ca_l_1] => :p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_1
  port [:p1, :arbcp5_cpxdp_qsel1_bufp1_ca_1] => :p1_arbcp5_cpxdp_qsel1_bufp1_ca_1
  port [:p1, :arbcp5_cpxdp_shift_bufp1_cx_l_1] => :p1_arbcp5_cpxdp_shift_bufp1_cx_l_1
  port [:p1, :arbcp6_cpxdp_grant_bufp1_ca_l_1] => :p1_arbcp6_cpxdp_grant_bufp1_ca_l_1
  port [:p1, :arbcp6_cpxdp_q0_hold_bufp1_ca_1] => :p1_arbcp6_cpxdp_q0_hold_bufp1_ca_1
  port [:p1, :arbcp6_cpxdp_qsel0_bufp1_ca_l_1] => :p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_1
  port [:p1, :arbcp6_cpxdp_qsel1_bufp1_ca_1] => :p1_arbcp6_cpxdp_qsel1_bufp1_ca_1
  port [:p1, :arbcp6_cpxdp_shift_bufp1_cx_l_1] => :p1_arbcp6_cpxdp_shift_bufp1_cx_l_1
  port [:p1, :arbcp7_cpxdp_grant_bufp1_ca_l_1] => :p1_arbcp7_cpxdp_grant_bufp1_ca_l_1
  port [:p1, :arbcp7_cpxdp_q0_hold_bufp1_ca_1] => :p1_arbcp7_cpxdp_q0_hold_bufp1_ca_1
  port [:p1, :arbcp7_cpxdp_qsel0_bufp1_ca_l_1] => :p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_1
  port [:p1, :arbcp7_cpxdp_qsel1_bufp1_ca_1] => :p1_arbcp7_cpxdp_qsel1_bufp1_ca_1
  port [:p1, :arbcp7_cpxdp_shift_bufp1_cx_l_1] => :p1_arbcp7_cpxdp_shift_bufp1_cx_l_1
  port :scache0_cpx_req_bufp0_cq => [:p1, :scache0_cpx_req_bufp0_cq]
  port :scache0_cpx_atom_bufp0_cq => [:p1, :scache0_cpx_atom_bufp0_cq]
  port :cpx_scache0_grant_ca => [:p1, :cpx_scache0_grant_ca]
  port :cpx_spc0_data_rdy_cx => [:p1, :cpx_spc0_data_rdy_cx]
  port :cpx_spc1_data_rdy_cx => [:p1, :cpx_spc1_data_rdy_cx]
  port :cpx_spc2_data_rdy_cx => [:p1, :cpx_spc2_data_rdy_cx]
  port :p1_arbcp0_cpxdp_grant_arbbf_ca_0 => [:p1, :arbcp0_cpxdp_grant_arbbf_ca_0]
  port :p1_arbcp0_cpxdp_q0_hold_arbbf_ca_l_0 => [:p1, :arbcp0_cpxdp_q0_hold_arbbf_ca_l_0]
  port :p1_arbcp0_cpxdp_qsel0_arbbf_ca_0 => [:p1, :arbcp0_cpxdp_qsel0_arbbf_ca_0]
  port :p1_arbcp0_cpxdp_qsel1_arbbf_ca_l_0 => [:p1, :arbcp0_cpxdp_qsel1_arbbf_ca_l_0]
  port :p1_arbcp0_cpxdp_shift_arbbf_cx_0 => [:p1, :arbcp0_cpxdp_shift_arbbf_cx_0]
  port :p1_arbcp1_cpxdp_grant_arbbf_ca_0 => [:p1, :arbcp1_cpxdp_grant_arbbf_ca_0]
  port :p1_arbcp1_cpxdp_q0_hold_arbbf_ca_l_0 => [:p1, :arbcp1_cpxdp_q0_hold_arbbf_ca_l_0]
  port :p1_arbcp1_cpxdp_qsel0_arbbf_ca_0 => [:p1, :arbcp1_cpxdp_qsel0_arbbf_ca_0]
  port :p1_arbcp1_cpxdp_qsel1_arbbf_ca_l_0 => [:p1, :arbcp1_cpxdp_qsel1_arbbf_ca_l_0]
  port :p1_arbcp1_cpxdp_shift_arbbf_cx_0 => [:p1, :arbcp1_cpxdp_shift_arbbf_cx_0]
  port :p1_arbcp2_cpxdp_grant_arbbf_ca_0 => [:p1, :arbcp2_cpxdp_grant_arbbf_ca_0]
  port :p1_arbcp2_cpxdp_q0_hold_arbbf_ca_l_0 => [:p1, :arbcp2_cpxdp_q0_hold_arbbf_ca_l_0]
  port :p1_arbcp2_cpxdp_qsel0_arbbf_ca_0 => [:p1, :arbcp2_cpxdp_qsel0_arbbf_ca_0]
  port :p1_arbcp2_cpxdp_qsel1_arbbf_ca_l_0 => [:p1, :arbcp2_cpxdp_qsel1_arbbf_ca_l_0]
  port :p1_arbcp2_cpxdp_shift_arbbf_cx_0 => [:p1, :arbcp2_cpxdp_shift_arbbf_cx_0]
  port :p1_arbcp3_cpxdp_grant_arbbf_ca_0 => [:p1, :arbcp3_cpxdp_grant_arbbf_ca_0]
  port :p1_arbcp3_cpxdp_q0_hold_arbbf_ca_l_0 => [:p1, :arbcp3_cpxdp_q0_hold_arbbf_ca_l_0]
  port :p1_arbcp3_cpxdp_qsel0_arbbf_ca_0 => [:p1, :arbcp3_cpxdp_qsel0_arbbf_ca_0]
  port :p1_arbcp3_cpxdp_qsel1_arbbf_ca_l_0 => [:p1, :arbcp3_cpxdp_qsel1_arbbf_ca_l_0]
  port :p1_arbcp3_cpxdp_shift_arbbf_cx_0 => [:p1, :arbcp3_cpxdp_shift_arbbf_cx_0]
  port :p1_arbcp4_cpxdp_grant_arbbf_ca_0 => [:p1, :arbcp4_cpxdp_grant_arbbf_ca_0]
  port :p1_arbcp4_cpxdp_q0_hold_arbbf_ca_l_0 => [:p1, :arbcp4_cpxdp_q0_hold_arbbf_ca_l_0]
  port :p1_arbcp4_cpxdp_qsel0_arbbf_ca_0 => [:p1, :arbcp4_cpxdp_qsel0_arbbf_ca_0]
  port :p1_arbcp4_cpxdp_qsel1_arbbf_ca_l_0 => [:p1, :arbcp4_cpxdp_qsel1_arbbf_ca_l_0]
  port :p1_arbcp4_cpxdp_shift_arbbf_cx_0 => [:p1, :arbcp4_cpxdp_shift_arbbf_cx_0]
  port :p1_arbcp5_cpxdp_grant_arbbf_ca_0 => [:p1, :arbcp5_cpxdp_grant_arbbf_ca_0]
  port :p1_arbcp5_cpxdp_q0_hold_arbbf_ca_l_0 => [:p1, :arbcp5_cpxdp_q0_hold_arbbf_ca_l_0]
  port :p1_arbcp5_cpxdp_qsel0_arbbf_ca_0 => [:p1, :arbcp5_cpxdp_qsel0_arbbf_ca_0]
  port :p1_arbcp5_cpxdp_qsel1_arbbf_ca_l_0 => [:p1, :arbcp5_cpxdp_qsel1_arbbf_ca_l_0]
  port :p1_arbcp5_cpxdp_shift_arbbf_cx_0 => [:p1, :arbcp5_cpxdp_shift_arbbf_cx_0]
  port :p1_arbcp6_cpxdp_grant_arbbf_ca_0 => [:p1, :arbcp6_cpxdp_grant_arbbf_ca_0]
  port :p1_arbcp6_cpxdp_q0_hold_arbbf_ca_l_0 => [:p1, :arbcp6_cpxdp_q0_hold_arbbf_ca_l_0]
  port :p1_arbcp6_cpxdp_qsel0_arbbf_ca_0 => [:p1, :arbcp6_cpxdp_qsel0_arbbf_ca_0]
  port :p1_arbcp6_cpxdp_qsel1_arbbf_ca_l_0 => [:p1, :arbcp6_cpxdp_qsel1_arbbf_ca_l_0]
  port :p1_arbcp6_cpxdp_shift_arbbf_cx_0 => [:p1, :arbcp6_cpxdp_shift_arbbf_cx_0]
  port :p1_arbcp7_cpxdp_grant_arbbf_ca_0 => [:p1, :arbcp7_cpxdp_grant_arbbf_ca_0]
  port :p1_arbcp7_cpxdp_q0_hold_arbbf_ca_l_0 => [:p1, :arbcp7_cpxdp_q0_hold_arbbf_ca_l_0]
  port :p1_arbcp7_cpxdp_qsel0_arbbf_ca_0 => [:p1, :arbcp7_cpxdp_qsel0_arbbf_ca_0]
  port :p1_arbcp7_cpxdp_qsel1_arbbf_ca_l_0 => [:p1, :arbcp7_cpxdp_qsel1_arbbf_ca_l_0]
  port :p1_arbcp7_cpxdp_shift_arbbf_cx_0 => [:p1, :arbcp7_cpxdp_shift_arbbf_cx_0]
  port :p1_arbcp0_cpxdp_grant_arbbf_ca_1 => [:p1, :arbcp0_cpxdp_grant_arbbf_ca_1]
  port :p1_arbcp0_cpxdp_q0_hold_arbbf_ca_l_1 => [:p1, :arbcp0_cpxdp_q0_hold_arbbf_ca_l_1]
  port :p1_arbcp0_cpxdp_qsel0_arbbf_ca_1 => [:p1, :arbcp0_cpxdp_qsel0_arbbf_ca_1]
  port :p1_arbcp0_cpxdp_qsel1_arbbf_ca_l_1 => [:p1, :arbcp0_cpxdp_qsel1_arbbf_ca_l_1]
  port :p1_arbcp0_cpxdp_shift_arbbf_cx_1 => [:p1, :arbcp0_cpxdp_shift_arbbf_cx_1]
  port :p1_arbcp1_cpxdp_grant_arbbf_ca_1 => [:p1, :arbcp1_cpxdp_grant_arbbf_ca_1]
  port :p1_arbcp1_cpxdp_q0_hold_arbbf_ca_l_1 => [:p1, :arbcp1_cpxdp_q0_hold_arbbf_ca_l_1]
  port :p1_arbcp1_cpxdp_qsel0_arbbf_ca_1 => [:p1, :arbcp1_cpxdp_qsel0_arbbf_ca_1]
  port :p1_arbcp1_cpxdp_qsel1_arbbf_ca_l_1 => [:p1, :arbcp1_cpxdp_qsel1_arbbf_ca_l_1]
  port :p1_arbcp1_cpxdp_shift_arbbf_cx_1 => [:p1, :arbcp1_cpxdp_shift_arbbf_cx_1]
  port :p1_arbcp2_cpxdp_grant_arbbf_ca_1 => [:p1, :arbcp2_cpxdp_grant_arbbf_ca_1]
  port :p1_arbcp2_cpxdp_q0_hold_arbbf_ca_l_1 => [:p1, :arbcp2_cpxdp_q0_hold_arbbf_ca_l_1]
  port :p1_arbcp2_cpxdp_qsel0_arbbf_ca_1 => [:p1, :arbcp2_cpxdp_qsel0_arbbf_ca_1]
  port :p1_arbcp2_cpxdp_qsel1_arbbf_ca_l_1 => [:p1, :arbcp2_cpxdp_qsel1_arbbf_ca_l_1]
  port :p1_arbcp2_cpxdp_shift_arbbf_cx_1 => [:p1, :arbcp2_cpxdp_shift_arbbf_cx_1]
  port :p1_arbcp3_cpxdp_grant_arbbf_ca_1 => [:p1, :arbcp3_cpxdp_grant_arbbf_ca_1]
  port :p1_arbcp3_cpxdp_q0_hold_arbbf_ca_l_1 => [:p1, :arbcp3_cpxdp_q0_hold_arbbf_ca_l_1]
  port :p1_arbcp3_cpxdp_qsel0_arbbf_ca_1 => [:p1, :arbcp3_cpxdp_qsel0_arbbf_ca_1]
  port :p1_arbcp3_cpxdp_qsel1_arbbf_ca_l_1 => [:p1, :arbcp3_cpxdp_qsel1_arbbf_ca_l_1]
  port :p1_arbcp3_cpxdp_shift_arbbf_cx_1 => [:p1, :arbcp3_cpxdp_shift_arbbf_cx_1]
  port :p1_arbcp4_cpxdp_grant_arbbf_ca_1 => [:p1, :arbcp4_cpxdp_grant_arbbf_ca_1]
  port :p1_arbcp4_cpxdp_q0_hold_arbbf_ca_l_1 => [:p1, :arbcp4_cpxdp_q0_hold_arbbf_ca_l_1]
  port :p1_arbcp4_cpxdp_qsel0_arbbf_ca_1 => [:p1, :arbcp4_cpxdp_qsel0_arbbf_ca_1]
  port :p1_arbcp4_cpxdp_qsel1_arbbf_ca_l_1 => [:p1, :arbcp4_cpxdp_qsel1_arbbf_ca_l_1]
  port :p1_arbcp4_cpxdp_shift_arbbf_cx_1 => [:p1, :arbcp4_cpxdp_shift_arbbf_cx_1]
  port :p1_arbcp5_cpxdp_grant_arbbf_ca_1 => [:p1, :arbcp5_cpxdp_grant_arbbf_ca_1]
  port :p1_arbcp5_cpxdp_q0_hold_arbbf_ca_l_1 => [:p1, :arbcp5_cpxdp_q0_hold_arbbf_ca_l_1]
  port :p1_arbcp5_cpxdp_qsel0_arbbf_ca_1 => [:p1, :arbcp5_cpxdp_qsel0_arbbf_ca_1]
  port :p1_arbcp5_cpxdp_qsel1_arbbf_ca_l_1 => [:p1, :arbcp5_cpxdp_qsel1_arbbf_ca_l_1]
  port :p1_arbcp5_cpxdp_shift_arbbf_cx_1 => [:p1, :arbcp5_cpxdp_shift_arbbf_cx_1]
  port :p1_arbcp6_cpxdp_grant_arbbf_ca_1 => [:p1, :arbcp6_cpxdp_grant_arbbf_ca_1]
  port :p1_arbcp6_cpxdp_q0_hold_arbbf_ca_l_1 => [:p1, :arbcp6_cpxdp_q0_hold_arbbf_ca_l_1]
  port :p1_arbcp6_cpxdp_qsel0_arbbf_ca_1 => [:p1, :arbcp6_cpxdp_qsel0_arbbf_ca_1]
  port :p1_arbcp6_cpxdp_qsel1_arbbf_ca_l_1 => [:p1, :arbcp6_cpxdp_qsel1_arbbf_ca_l_1]
  port :p1_arbcp6_cpxdp_shift_arbbf_cx_1 => [:p1, :arbcp6_cpxdp_shift_arbbf_cx_1]
  port :p1_arbcp7_cpxdp_grant_arbbf_ca_1 => [:p1, :arbcp7_cpxdp_grant_arbbf_ca_1]
  port :p1_arbcp7_cpxdp_q0_hold_arbbf_ca_l_1 => [:p1, :arbcp7_cpxdp_q0_hold_arbbf_ca_l_1]
  port :p1_arbcp7_cpxdp_qsel0_arbbf_ca_1 => [:p1, :arbcp7_cpxdp_qsel0_arbbf_ca_1]
  port :p1_arbcp7_cpxdp_qsel1_arbbf_ca_l_1 => [:p1, :arbcp7_cpxdp_qsel1_arbbf_ca_l_1]
  port :p1_arbcp7_cpxdp_shift_arbbf_cx_1 => [:p1, :arbcp7_cpxdp_shift_arbbf_cx_1]

  instance :fpbuf_p0, CpxFpbufP0
  port [:fpbuf_p0, :fp_cpx_req_bufp0_cq] => :fpbuf_p0_fp_cpx_req_bufp0_cq
  port :fp_cpx_req_bufpt_cq_l => [:fpbuf_p0, :fp_cpx_req_bufpt_cq_l]

  instance :fpbuf_p1, CpxFpbufP1
  port [:fpbuf_p1, :fp_cpx_req_bufp1_cq] => :fpbuf_p1_fp_cpx_req_bufp1_cq
  port [:fpbuf_p1, :arbcp0_cpxdp_grant_bufp1_ca_l_1] => :fpbuf_p1_arbcp0_cpxdp_grant_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp0_cpxdp_q0_hold_bufp1_ca_1] => :fpbuf_p1_arbcp0_cpxdp_q0_hold_bufp1_ca_1
  port [:fpbuf_p1, :arbcp0_cpxdp_qsel0_bufp1_ca_l_1] => :fpbuf_p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp0_cpxdp_qsel1_bufp1_ca_1] => :fpbuf_p1_arbcp0_cpxdp_qsel1_bufp1_ca_1
  port [:fpbuf_p1, :arbcp0_cpxdp_shift_bufp1_cx_l_1] => :fpbuf_p1_arbcp0_cpxdp_shift_bufp1_cx_l_1
  port [:fpbuf_p1, :arbcp1_cpxdp_grant_bufp1_ca_l_1] => :fpbuf_p1_arbcp1_cpxdp_grant_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp1_cpxdp_q0_hold_bufp1_ca_1] => :fpbuf_p1_arbcp1_cpxdp_q0_hold_bufp1_ca_1
  port [:fpbuf_p1, :arbcp1_cpxdp_qsel0_bufp1_ca_l_1] => :fpbuf_p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp1_cpxdp_qsel1_bufp1_ca_1] => :fpbuf_p1_arbcp1_cpxdp_qsel1_bufp1_ca_1
  port [:fpbuf_p1, :arbcp1_cpxdp_shift_bufp1_cx_l_1] => :fpbuf_p1_arbcp1_cpxdp_shift_bufp1_cx_l_1
  port [:fpbuf_p1, :arbcp2_cpxdp_grant_bufp1_ca_l_1] => :fpbuf_p1_arbcp2_cpxdp_grant_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp2_cpxdp_q0_hold_bufp1_ca_1] => :fpbuf_p1_arbcp2_cpxdp_q0_hold_bufp1_ca_1
  port [:fpbuf_p1, :arbcp2_cpxdp_qsel0_bufp1_ca_l_1] => :fpbuf_p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp2_cpxdp_qsel1_bufp1_ca_1] => :fpbuf_p1_arbcp2_cpxdp_qsel1_bufp1_ca_1
  port [:fpbuf_p1, :arbcp2_cpxdp_shift_bufp1_cx_l_1] => :fpbuf_p1_arbcp2_cpxdp_shift_bufp1_cx_l_1
  port [:fpbuf_p1, :arbcp3_cpxdp_grant_bufp1_ca_l_1] => :fpbuf_p1_arbcp3_cpxdp_grant_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp3_cpxdp_q0_hold_bufp1_ca_1] => :fpbuf_p1_arbcp3_cpxdp_q0_hold_bufp1_ca_1
  port [:fpbuf_p1, :arbcp3_cpxdp_qsel0_bufp1_ca_l_1] => :fpbuf_p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp3_cpxdp_qsel1_bufp1_ca_1] => :fpbuf_p1_arbcp3_cpxdp_qsel1_bufp1_ca_1
  port [:fpbuf_p1, :arbcp3_cpxdp_shift_bufp1_cx_l_1] => :fpbuf_p1_arbcp3_cpxdp_shift_bufp1_cx_l_1
  port [:fpbuf_p1, :arbcp4_cpxdp_grant_bufp1_ca_l_1] => :fpbuf_p1_arbcp4_cpxdp_grant_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp4_cpxdp_q0_hold_bufp1_ca_1] => :fpbuf_p1_arbcp4_cpxdp_q0_hold_bufp1_ca_1
  port [:fpbuf_p1, :arbcp4_cpxdp_qsel0_bufp1_ca_l_1] => :fpbuf_p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp4_cpxdp_qsel1_bufp1_ca_1] => :fpbuf_p1_arbcp4_cpxdp_qsel1_bufp1_ca_1
  port [:fpbuf_p1, :arbcp4_cpxdp_shift_bufp1_cx_l_1] => :fpbuf_p1_arbcp4_cpxdp_shift_bufp1_cx_l_1
  port [:fpbuf_p1, :arbcp5_cpxdp_grant_bufp1_ca_l_1] => :fpbuf_p1_arbcp5_cpxdp_grant_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp5_cpxdp_q0_hold_bufp1_ca_1] => :fpbuf_p1_arbcp5_cpxdp_q0_hold_bufp1_ca_1
  port [:fpbuf_p1, :arbcp5_cpxdp_qsel0_bufp1_ca_l_1] => :fpbuf_p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp5_cpxdp_qsel1_bufp1_ca_1] => :fpbuf_p1_arbcp5_cpxdp_qsel1_bufp1_ca_1
  port [:fpbuf_p1, :arbcp5_cpxdp_shift_bufp1_cx_l_1] => :fpbuf_p1_arbcp5_cpxdp_shift_bufp1_cx_l_1
  port [:fpbuf_p1, :arbcp6_cpxdp_grant_bufp1_ca_l_1] => :fpbuf_p1_arbcp6_cpxdp_grant_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp6_cpxdp_q0_hold_bufp1_ca_1] => :fpbuf_p1_arbcp6_cpxdp_q0_hold_bufp1_ca_1
  port [:fpbuf_p1, :arbcp6_cpxdp_qsel0_bufp1_ca_l_1] => :fpbuf_p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp6_cpxdp_qsel1_bufp1_ca_1] => :fpbuf_p1_arbcp6_cpxdp_qsel1_bufp1_ca_1
  port [:fpbuf_p1, :arbcp6_cpxdp_shift_bufp1_cx_l_1] => :fpbuf_p1_arbcp6_cpxdp_shift_bufp1_cx_l_1
  port [:fpbuf_p1, :arbcp7_cpxdp_grant_bufp1_ca_l_1] => :fpbuf_p1_arbcp7_cpxdp_grant_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp7_cpxdp_q0_hold_bufp1_ca_1] => :fpbuf_p1_arbcp7_cpxdp_q0_hold_bufp1_ca_1
  port [:fpbuf_p1, :arbcp7_cpxdp_qsel0_bufp1_ca_l_1] => :fpbuf_p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_1
  port [:fpbuf_p1, :arbcp7_cpxdp_qsel1_bufp1_ca_1] => :fpbuf_p1_arbcp7_cpxdp_qsel1_bufp1_ca_1
  port [:fpbuf_p1, :arbcp7_cpxdp_shift_bufp1_cx_l_1] => :fpbuf_p1_arbcp7_cpxdp_shift_bufp1_cx_l_1
  port :fp_cpx_req_bufp0_cq => [:fpbuf_p1, :fp_cpx_req_bufp0_cq]
  port :fpbuf_p1_arbcp0_cpxdp_grant_arbbf_ca_1 => [:fpbuf_p1, :arbcp0_cpxdp_grant_arbbf_ca_1]
  port :fpbuf_p1_arbcp0_cpxdp_q0_hold_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp0_cpxdp_q0_hold_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp0_cpxdp_qsel0_arbbf_ca_1 => [:fpbuf_p1, :arbcp0_cpxdp_qsel0_arbbf_ca_1]
  port :fpbuf_p1_arbcp0_cpxdp_qsel1_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp0_cpxdp_qsel1_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp0_cpxdp_shift_arbbf_cx_1 => [:fpbuf_p1, :arbcp0_cpxdp_shift_arbbf_cx_1]
  port :fpbuf_p1_arbcp1_cpxdp_grant_arbbf_ca_1 => [:fpbuf_p1, :arbcp1_cpxdp_grant_arbbf_ca_1]
  port :fpbuf_p1_arbcp1_cpxdp_q0_hold_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp1_cpxdp_q0_hold_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp1_cpxdp_qsel0_arbbf_ca_1 => [:fpbuf_p1, :arbcp1_cpxdp_qsel0_arbbf_ca_1]
  port :fpbuf_p1_arbcp1_cpxdp_qsel1_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp1_cpxdp_qsel1_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp1_cpxdp_shift_arbbf_cx_1 => [:fpbuf_p1, :arbcp1_cpxdp_shift_arbbf_cx_1]
  port :fpbuf_p1_arbcp2_cpxdp_grant_arbbf_ca_1 => [:fpbuf_p1, :arbcp2_cpxdp_grant_arbbf_ca_1]
  port :fpbuf_p1_arbcp2_cpxdp_q0_hold_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp2_cpxdp_q0_hold_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp2_cpxdp_qsel0_arbbf_ca_1 => [:fpbuf_p1, :arbcp2_cpxdp_qsel0_arbbf_ca_1]
  port :fpbuf_p1_arbcp2_cpxdp_qsel1_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp2_cpxdp_qsel1_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp2_cpxdp_shift_arbbf_cx_1 => [:fpbuf_p1, :arbcp2_cpxdp_shift_arbbf_cx_1]
  port :fpbuf_p1_arbcp3_cpxdp_grant_arbbf_ca_1 => [:fpbuf_p1, :arbcp3_cpxdp_grant_arbbf_ca_1]
  port :fpbuf_p1_arbcp3_cpxdp_q0_hold_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp3_cpxdp_q0_hold_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp3_cpxdp_qsel0_arbbf_ca_1 => [:fpbuf_p1, :arbcp3_cpxdp_qsel0_arbbf_ca_1]
  port :fpbuf_p1_arbcp3_cpxdp_qsel1_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp3_cpxdp_qsel1_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp3_cpxdp_shift_arbbf_cx_1 => [:fpbuf_p1, :arbcp3_cpxdp_shift_arbbf_cx_1]
  port :fpbuf_p1_arbcp4_cpxdp_grant_arbbf_ca_1 => [:fpbuf_p1, :arbcp4_cpxdp_grant_arbbf_ca_1]
  port :fpbuf_p1_arbcp4_cpxdp_q0_hold_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp4_cpxdp_q0_hold_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp4_cpxdp_qsel0_arbbf_ca_1 => [:fpbuf_p1, :arbcp4_cpxdp_qsel0_arbbf_ca_1]
  port :fpbuf_p1_arbcp4_cpxdp_qsel1_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp4_cpxdp_qsel1_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp4_cpxdp_shift_arbbf_cx_1 => [:fpbuf_p1, :arbcp4_cpxdp_shift_arbbf_cx_1]
  port :fpbuf_p1_arbcp5_cpxdp_grant_arbbf_ca_1 => [:fpbuf_p1, :arbcp5_cpxdp_grant_arbbf_ca_1]
  port :fpbuf_p1_arbcp5_cpxdp_q0_hold_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp5_cpxdp_q0_hold_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp5_cpxdp_qsel0_arbbf_ca_1 => [:fpbuf_p1, :arbcp5_cpxdp_qsel0_arbbf_ca_1]
  port :fpbuf_p1_arbcp5_cpxdp_qsel1_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp5_cpxdp_qsel1_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp5_cpxdp_shift_arbbf_cx_1 => [:fpbuf_p1, :arbcp5_cpxdp_shift_arbbf_cx_1]
  port :fpbuf_p1_arbcp6_cpxdp_grant_arbbf_ca_1 => [:fpbuf_p1, :arbcp6_cpxdp_grant_arbbf_ca_1]
  port :fpbuf_p1_arbcp6_cpxdp_q0_hold_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp6_cpxdp_q0_hold_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp6_cpxdp_qsel0_arbbf_ca_1 => [:fpbuf_p1, :arbcp6_cpxdp_qsel0_arbbf_ca_1]
  port :fpbuf_p1_arbcp6_cpxdp_qsel1_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp6_cpxdp_qsel1_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp6_cpxdp_shift_arbbf_cx_1 => [:fpbuf_p1, :arbcp6_cpxdp_shift_arbbf_cx_1]
  port :fpbuf_p1_arbcp7_cpxdp_grant_arbbf_ca_1 => [:fpbuf_p1, :arbcp7_cpxdp_grant_arbbf_ca_1]
  port :fpbuf_p1_arbcp7_cpxdp_q0_hold_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp7_cpxdp_q0_hold_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp7_cpxdp_qsel0_arbbf_ca_1 => [:fpbuf_p1, :arbcp7_cpxdp_qsel0_arbbf_ca_1]
  port :fpbuf_p1_arbcp7_cpxdp_qsel1_arbbf_ca_l_1 => [:fpbuf_p1, :arbcp7_cpxdp_qsel1_arbbf_ca_l_1]
  port :fpbuf_p1_arbcp7_cpxdp_shift_arbbf_cx_1 => [:fpbuf_p1, :arbcp7_cpxdp_shift_arbbf_cx_1]

  instance :pdl_even, CpxBufPdlEven
  port [:pdl_even, :arbcp0_cpxdp_grant_ca] => :pdl_even_arbcp0_cpxdp_grant_ca
  port [:pdl_even, :arbcp0_cpxdp_q0_hold_ca_l] => :pdl_even_arbcp0_cpxdp_q0_hold_ca_l
  port [:pdl_even, :arbcp0_cpxdp_qsel0_ca] => :pdl_even_arbcp0_cpxdp_qsel0_ca
  port [:pdl_even, :arbcp0_cpxdp_qsel1_ca_l] => :pdl_even_arbcp0_cpxdp_qsel1_ca_l
  port [:pdl_even, :arbcp0_cpxdp_shift_cx] => :pdl_even_arbcp0_cpxdp_shift_cx
  port [:pdl_even, :arbcp2_cpxdp_grant_ca] => :pdl_even_arbcp2_cpxdp_grant_ca
  port [:pdl_even, :arbcp2_cpxdp_q0_hold_ca_l] => :pdl_even_arbcp2_cpxdp_q0_hold_ca_l
  port [:pdl_even, :arbcp2_cpxdp_qsel0_ca] => :pdl_even_arbcp2_cpxdp_qsel0_ca
  port [:pdl_even, :arbcp2_cpxdp_qsel1_ca_l] => :pdl_even_arbcp2_cpxdp_qsel1_ca_l
  port [:pdl_even, :arbcp2_cpxdp_shift_cx] => :pdl_even_arbcp2_cpxdp_shift_cx
  port [:pdl_even, :arbcp4_cpxdp_grant_ca] => :pdl_even_arbcp4_cpxdp_grant_ca
  port [:pdl_even, :arbcp4_cpxdp_q0_hold_ca_l] => :pdl_even_arbcp4_cpxdp_q0_hold_ca_l
  port [:pdl_even, :arbcp4_cpxdp_qsel0_ca] => :pdl_even_arbcp4_cpxdp_qsel0_ca
  port [:pdl_even, :arbcp4_cpxdp_qsel1_ca_l] => :pdl_even_arbcp4_cpxdp_qsel1_ca_l
  port [:pdl_even, :arbcp4_cpxdp_shift_cx] => :pdl_even_arbcp4_cpxdp_shift_cx
  port [:pdl_even, :arbcp6_cpxdp_grant_ca] => :pdl_even_arbcp6_cpxdp_grant_ca
  port [:pdl_even, :arbcp6_cpxdp_q0_hold_ca_l] => :pdl_even_arbcp6_cpxdp_q0_hold_ca_l
  port [:pdl_even, :arbcp6_cpxdp_qsel0_ca] => :pdl_even_arbcp6_cpxdp_qsel0_ca
  port [:pdl_even, :arbcp6_cpxdp_qsel1_ca_l] => :pdl_even_arbcp6_cpxdp_qsel1_ca_l
  port [:pdl_even, :arbcp6_cpxdp_shift_cx] => :pdl_even_arbcp6_cpxdp_shift_cx
  port :pdl_even_arbcp0_cpxdp_grant_bufp1_ca_l => [:pdl_even, :arbcp0_cpxdp_grant_bufp1_ca_l]
  port :pdl_even_arbcp0_cpxdp_q0_hold_bufp1_ca => [:pdl_even, :arbcp0_cpxdp_q0_hold_bufp1_ca]
  port :pdl_even_arbcp0_cpxdp_qsel0_bufp1_ca_l => [:pdl_even, :arbcp0_cpxdp_qsel0_bufp1_ca_l]
  port :pdl_even_arbcp0_cpxdp_qsel1_bufp1_ca => [:pdl_even, :arbcp0_cpxdp_qsel1_bufp1_ca]
  port :pdl_even_arbcp0_cpxdp_shift_bufp1_cx_l => [:pdl_even, :arbcp0_cpxdp_shift_bufp1_cx_l]
  port :pdl_even_arbcp2_cpxdp_grant_bufp1_ca_l => [:pdl_even, :arbcp2_cpxdp_grant_bufp1_ca_l]
  port :pdl_even_arbcp2_cpxdp_q0_hold_bufp1_ca => [:pdl_even, :arbcp2_cpxdp_q0_hold_bufp1_ca]
  port :pdl_even_arbcp2_cpxdp_qsel0_bufp1_ca_l => [:pdl_even, :arbcp2_cpxdp_qsel0_bufp1_ca_l]
  port :pdl_even_arbcp2_cpxdp_qsel1_bufp1_ca => [:pdl_even, :arbcp2_cpxdp_qsel1_bufp1_ca]
  port :pdl_even_arbcp2_cpxdp_shift_bufp1_cx_l => [:pdl_even, :arbcp2_cpxdp_shift_bufp1_cx_l]
  port :pdl_even_arbcp4_cpxdp_grant_bufp1_ca_l => [:pdl_even, :arbcp4_cpxdp_grant_bufp1_ca_l]
  port :pdl_even_arbcp4_cpxdp_q0_hold_bufp1_ca => [:pdl_even, :arbcp4_cpxdp_q0_hold_bufp1_ca]
  port :pdl_even_arbcp4_cpxdp_qsel0_bufp1_ca_l => [:pdl_even, :arbcp4_cpxdp_qsel0_bufp1_ca_l]
  port :pdl_even_arbcp4_cpxdp_qsel1_bufp1_ca => [:pdl_even, :arbcp4_cpxdp_qsel1_bufp1_ca]
  port :pdl_even_arbcp4_cpxdp_shift_bufp1_cx_l => [:pdl_even, :arbcp4_cpxdp_shift_bufp1_cx_l]
  port :pdl_even_arbcp6_cpxdp_grant_bufp1_ca_l => [:pdl_even, :arbcp6_cpxdp_grant_bufp1_ca_l]
  port :pdl_even_arbcp6_cpxdp_q0_hold_bufp1_ca => [:pdl_even, :arbcp6_cpxdp_q0_hold_bufp1_ca]
  port :pdl_even_arbcp6_cpxdp_qsel0_bufp1_ca_l => [:pdl_even, :arbcp6_cpxdp_qsel0_bufp1_ca_l]
  port :pdl_even_arbcp6_cpxdp_qsel1_bufp1_ca => [:pdl_even, :arbcp6_cpxdp_qsel1_bufp1_ca]
  port :pdl_even_arbcp6_cpxdp_shift_bufp1_cx_l => [:pdl_even, :arbcp6_cpxdp_shift_bufp1_cx_l]

  instance :pdl_odd, CpxBufPdlEven
  port [:pdl_odd, :arbcp0_cpxdp_grant_ca] => :pdl_odd_arbcp0_cpxdp_grant_ca
  port [:pdl_odd, :arbcp0_cpxdp_q0_hold_ca_l] => :pdl_odd_arbcp0_cpxdp_q0_hold_ca_l
  port [:pdl_odd, :arbcp0_cpxdp_qsel0_ca] => :pdl_odd_arbcp0_cpxdp_qsel0_ca
  port [:pdl_odd, :arbcp0_cpxdp_qsel1_ca_l] => :pdl_odd_arbcp0_cpxdp_qsel1_ca_l
  port [:pdl_odd, :arbcp0_cpxdp_shift_cx] => :pdl_odd_arbcp0_cpxdp_shift_cx
  port [:pdl_odd, :arbcp2_cpxdp_grant_ca] => :pdl_odd_arbcp2_cpxdp_grant_ca
  port [:pdl_odd, :arbcp2_cpxdp_q0_hold_ca_l] => :pdl_odd_arbcp2_cpxdp_q0_hold_ca_l
  port [:pdl_odd, :arbcp2_cpxdp_qsel0_ca] => :pdl_odd_arbcp2_cpxdp_qsel0_ca
  port [:pdl_odd, :arbcp2_cpxdp_qsel1_ca_l] => :pdl_odd_arbcp2_cpxdp_qsel1_ca_l
  port [:pdl_odd, :arbcp2_cpxdp_shift_cx] => :pdl_odd_arbcp2_cpxdp_shift_cx
  port [:pdl_odd, :arbcp4_cpxdp_grant_ca] => :pdl_odd_arbcp4_cpxdp_grant_ca
  port [:pdl_odd, :arbcp4_cpxdp_q0_hold_ca_l] => :pdl_odd_arbcp4_cpxdp_q0_hold_ca_l
  port [:pdl_odd, :arbcp4_cpxdp_qsel0_ca] => :pdl_odd_arbcp4_cpxdp_qsel0_ca
  port [:pdl_odd, :arbcp4_cpxdp_qsel1_ca_l] => :pdl_odd_arbcp4_cpxdp_qsel1_ca_l
  port [:pdl_odd, :arbcp4_cpxdp_shift_cx] => :pdl_odd_arbcp4_cpxdp_shift_cx
  port [:pdl_odd, :arbcp6_cpxdp_grant_ca] => :pdl_odd_arbcp6_cpxdp_grant_ca
  port [:pdl_odd, :arbcp6_cpxdp_q0_hold_ca_l] => :pdl_odd_arbcp6_cpxdp_q0_hold_ca_l
  port [:pdl_odd, :arbcp6_cpxdp_qsel0_ca] => :pdl_odd_arbcp6_cpxdp_qsel0_ca
  port [:pdl_odd, :arbcp6_cpxdp_qsel1_ca_l] => :pdl_odd_arbcp6_cpxdp_qsel1_ca_l
  port [:pdl_odd, :arbcp6_cpxdp_shift_cx] => :pdl_odd_arbcp6_cpxdp_shift_cx
  port :pdl_odd_arbcp0_cpxdp_grant_bufp1_ca_l => [:pdl_odd, :arbcp0_cpxdp_grant_bufp1_ca_l]
  port :pdl_odd_arbcp0_cpxdp_q0_hold_bufp1_ca => [:pdl_odd, :arbcp0_cpxdp_q0_hold_bufp1_ca]
  port :pdl_odd_arbcp0_cpxdp_qsel0_bufp1_ca_l => [:pdl_odd, :arbcp0_cpxdp_qsel0_bufp1_ca_l]
  port :pdl_odd_arbcp0_cpxdp_qsel1_bufp1_ca => [:pdl_odd, :arbcp0_cpxdp_qsel1_bufp1_ca]
  port :pdl_odd_arbcp0_cpxdp_shift_bufp1_cx_l => [:pdl_odd, :arbcp0_cpxdp_shift_bufp1_cx_l]
  port :pdl_odd_arbcp2_cpxdp_grant_bufp1_ca_l => [:pdl_odd, :arbcp2_cpxdp_grant_bufp1_ca_l]
  port :pdl_odd_arbcp2_cpxdp_q0_hold_bufp1_ca => [:pdl_odd, :arbcp2_cpxdp_q0_hold_bufp1_ca]
  port :pdl_odd_arbcp2_cpxdp_qsel0_bufp1_ca_l => [:pdl_odd, :arbcp2_cpxdp_qsel0_bufp1_ca_l]
  port :pdl_odd_arbcp2_cpxdp_qsel1_bufp1_ca => [:pdl_odd, :arbcp2_cpxdp_qsel1_bufp1_ca]
  port :pdl_odd_arbcp2_cpxdp_shift_bufp1_cx_l => [:pdl_odd, :arbcp2_cpxdp_shift_bufp1_cx_l]
  port :pdl_odd_arbcp4_cpxdp_grant_bufp1_ca_l => [:pdl_odd, :arbcp4_cpxdp_grant_bufp1_ca_l]
  port :pdl_odd_arbcp4_cpxdp_q0_hold_bufp1_ca => [:pdl_odd, :arbcp4_cpxdp_q0_hold_bufp1_ca]
  port :pdl_odd_arbcp4_cpxdp_qsel0_bufp1_ca_l => [:pdl_odd, :arbcp4_cpxdp_qsel0_bufp1_ca_l]
  port :pdl_odd_arbcp4_cpxdp_qsel1_bufp1_ca => [:pdl_odd, :arbcp4_cpxdp_qsel1_bufp1_ca]
  port :pdl_odd_arbcp4_cpxdp_shift_bufp1_cx_l => [:pdl_odd, :arbcp4_cpxdp_shift_bufp1_cx_l]
  port :pdl_odd_arbcp6_cpxdp_grant_bufp1_ca_l => [:pdl_odd, :arbcp6_cpxdp_grant_bufp1_ca_l]
  port :pdl_odd_arbcp6_cpxdp_q0_hold_bufp1_ca => [:pdl_odd, :arbcp6_cpxdp_q0_hold_bufp1_ca]
  port :pdl_odd_arbcp6_cpxdp_qsel0_bufp1_ca_l => [:pdl_odd, :arbcp6_cpxdp_qsel0_bufp1_ca_l]
  port :pdl_odd_arbcp6_cpxdp_qsel1_bufp1_ca => [:pdl_odd, :arbcp6_cpxdp_qsel1_bufp1_ca]
  port :pdl_odd_arbcp6_cpxdp_shift_bufp1_cx_l => [:pdl_odd, :arbcp6_cpxdp_shift_bufp1_cx_l]

  instance :p3, CpxBufP3
  port [:p3, :scache3_cpx_req_bufp3_cq] => :p3_scache3_cpx_req_bufp3_cq
  port [:p3, :scache3_cpx_atom_bufp3_cq] => :scache3_cpx_atom_bufp3_cq
  port [:p3, :io_cpx_req_bufp3_cq] => :p3_io_cpx_req_bufp3_cq
  port [:p3, :cpx_scache3_grant_bufp3_ca_l] => :p3_cpx_scache3_grant_bufp3_ca_l
  port [:p3, :cpx_spc5_data_rdy_bufp3_cx] => :cpx_spc5_data_rdy_bufp3_cx
  port [:p3, :cpx_spc6_data_rdy_bufp3_cx] => :cpx_spc6_data_rdy_bufp3_cx
  port [:p3, :cpx_spc7_data_rdy_bufp3_cx] => :cpx_spc7_data_rdy_bufp3_cx
  port [:p3, :arbcp0_cpxdp_grant_bufp3_ca_l_5] => :p3_arbcp0_cpxdp_grant_bufp3_ca_l_5
  port [:p3, :arbcp0_cpxdp_q0_hold_bufp3_ca_5] => :p3_arbcp0_cpxdp_q0_hold_bufp3_ca_5
  port [:p3, :arbcp0_cpxdp_qsel0_bufp3_ca_l_5] => :p3_arbcp0_cpxdp_qsel0_bufp3_ca_l_5
  port [:p3, :arbcp0_cpxdp_qsel1_bufp3_ca_5] => :p3_arbcp0_cpxdp_qsel1_bufp3_ca_5
  port [:p3, :arbcp0_cpxdp_shift_bufp3_cx_l_5] => :p3_arbcp0_cpxdp_shift_bufp3_cx_l_5
  port [:p3, :arbcp1_cpxdp_grant_bufp3_ca_l_5] => :p3_arbcp1_cpxdp_grant_bufp3_ca_l_5
  port [:p3, :arbcp1_cpxdp_q0_hold_bufp3_ca_5] => :p3_arbcp1_cpxdp_q0_hold_bufp3_ca_5
  port [:p3, :arbcp1_cpxdp_qsel0_bufp3_ca_l_5] => :p3_arbcp1_cpxdp_qsel0_bufp3_ca_l_5
  port [:p3, :arbcp1_cpxdp_qsel1_bufp3_ca_5] => :p3_arbcp1_cpxdp_qsel1_bufp3_ca_5
  port [:p3, :arbcp1_cpxdp_shift_bufp3_cx_l_5] => :p3_arbcp1_cpxdp_shift_bufp3_cx_l_5
  port [:p3, :arbcp2_cpxdp_grant_bufp3_ca_l_5] => :p3_arbcp2_cpxdp_grant_bufp3_ca_l_5
  port [:p3, :arbcp2_cpxdp_q0_hold_bufp3_ca_5] => :p3_arbcp2_cpxdp_q0_hold_bufp3_ca_5
  port [:p3, :arbcp2_cpxdp_qsel0_bufp3_ca_l_5] => :p3_arbcp2_cpxdp_qsel0_bufp3_ca_l_5
  port [:p3, :arbcp2_cpxdp_qsel1_bufp3_ca_5] => :p3_arbcp2_cpxdp_qsel1_bufp3_ca_5
  port [:p3, :arbcp2_cpxdp_shift_bufp3_cx_l_5] => :p3_arbcp2_cpxdp_shift_bufp3_cx_l_5
  port [:p3, :arbcp3_cpxdp_grant_bufp3_ca_l_5] => :p3_arbcp3_cpxdp_grant_bufp3_ca_l_5
  port [:p3, :arbcp3_cpxdp_q0_hold_bufp3_ca_5] => :p3_arbcp3_cpxdp_q0_hold_bufp3_ca_5
  port [:p3, :arbcp3_cpxdp_qsel0_bufp3_ca_l_5] => :p3_arbcp3_cpxdp_qsel0_bufp3_ca_l_5
  port [:p3, :arbcp3_cpxdp_qsel1_bufp3_ca_5] => :p3_arbcp3_cpxdp_qsel1_bufp3_ca_5
  port [:p3, :arbcp3_cpxdp_shift_bufp3_cx_l_5] => :p3_arbcp3_cpxdp_shift_bufp3_cx_l_5
  port [:p3, :arbcp4_cpxdp_grant_bufp3_ca_l_5] => :p3_arbcp4_cpxdp_grant_bufp3_ca_l_5
  port [:p3, :arbcp4_cpxdp_q0_hold_bufp3_ca_5] => :p3_arbcp4_cpxdp_q0_hold_bufp3_ca_5
  port [:p3, :arbcp4_cpxdp_qsel0_bufp3_ca_l_5] => :p3_arbcp4_cpxdp_qsel0_bufp3_ca_l_5
  port [:p3, :arbcp4_cpxdp_qsel1_bufp3_ca_5] => :p3_arbcp4_cpxdp_qsel1_bufp3_ca_5
  port [:p3, :arbcp4_cpxdp_shift_bufp3_cx_l_5] => :p3_arbcp4_cpxdp_shift_bufp3_cx_l_5
  port [:p3, :arbcp5_cpxdp_grant_bufp3_ca_l_5] => :p3_arbcp5_cpxdp_grant_bufp3_ca_l_5
  port [:p3, :arbcp5_cpxdp_q0_hold_bufp3_ca_5] => :p3_arbcp5_cpxdp_q0_hold_bufp3_ca_5
  port [:p3, :arbcp5_cpxdp_qsel0_bufp3_ca_l_5] => :p3_arbcp5_cpxdp_qsel0_bufp3_ca_l_5
  port [:p3, :arbcp5_cpxdp_qsel1_bufp3_ca_5] => :p3_arbcp5_cpxdp_qsel1_bufp3_ca_5
  port [:p3, :arbcp5_cpxdp_shift_bufp3_cx_l_5] => :p3_arbcp5_cpxdp_shift_bufp3_cx_l_5
  port [:p3, :arbcp6_cpxdp_grant_bufp3_ca_l_5] => :p3_arbcp6_cpxdp_grant_bufp3_ca_l_5
  port [:p3, :arbcp6_cpxdp_q0_hold_bufp3_ca_5] => :p3_arbcp6_cpxdp_q0_hold_bufp3_ca_5
  port [:p3, :arbcp6_cpxdp_qsel0_bufp3_ca_l_5] => :p3_arbcp6_cpxdp_qsel0_bufp3_ca_l_5
  port [:p3, :arbcp6_cpxdp_qsel1_bufp3_ca_5] => :p3_arbcp6_cpxdp_qsel1_bufp3_ca_5
  port [:p3, :arbcp6_cpxdp_shift_bufp3_cx_l_5] => :p3_arbcp6_cpxdp_shift_bufp3_cx_l_5
  port [:p3, :arbcp7_cpxdp_grant_bufp3_ca_l_5] => :p3_arbcp7_cpxdp_grant_bufp3_ca_l_5
  port [:p3, :arbcp7_cpxdp_q0_hold_bufp3_ca_5] => :p3_arbcp7_cpxdp_q0_hold_bufp3_ca_5
  port [:p3, :arbcp7_cpxdp_qsel0_bufp3_ca_l_5] => :p3_arbcp7_cpxdp_qsel0_bufp3_ca_l_5
  port [:p3, :arbcp7_cpxdp_qsel1_bufp3_ca_5] => :p3_arbcp7_cpxdp_qsel1_bufp3_ca_5
  port [:p3, :arbcp7_cpxdp_shift_bufp3_cx_l_5] => :p3_arbcp7_cpxdp_shift_bufp3_cx_l_5
  port [:p3, :arbcp0_cpxdp_grant_bufp3_ca_l_2] => :p3_arbcp0_cpxdp_grant_bufp3_ca_l_2
  port [:p3, :arbcp0_cpxdp_q0_hold_bufp3_ca_2] => :p3_arbcp0_cpxdp_q0_hold_bufp3_ca_2
  port [:p3, :arbcp0_cpxdp_qsel0_bufp3_ca_l_2] => :p3_arbcp0_cpxdp_qsel0_bufp3_ca_l_2
  port [:p3, :arbcp0_cpxdp_qsel1_bufp3_ca_2] => :p3_arbcp0_cpxdp_qsel1_bufp3_ca_2
  port [:p3, :arbcp0_cpxdp_shift_bufp3_cx_l_2] => :p3_arbcp0_cpxdp_shift_bufp3_cx_l_2
  port [:p3, :arbcp1_cpxdp_grant_bufp3_ca_l_2] => :p3_arbcp1_cpxdp_grant_bufp3_ca_l_2
  port [:p3, :arbcp1_cpxdp_q0_hold_bufp3_ca_2] => :p3_arbcp1_cpxdp_q0_hold_bufp3_ca_2
  port [:p3, :arbcp1_cpxdp_qsel0_bufp3_ca_l_2] => :p3_arbcp1_cpxdp_qsel0_bufp3_ca_l_2
  port [:p3, :arbcp1_cpxdp_qsel1_bufp3_ca_2] => :p3_arbcp1_cpxdp_qsel1_bufp3_ca_2
  port [:p3, :arbcp1_cpxdp_shift_bufp3_cx_l_2] => :p3_arbcp1_cpxdp_shift_bufp3_cx_l_2
  port [:p3, :arbcp2_cpxdp_grant_bufp3_ca_l_2] => :p3_arbcp2_cpxdp_grant_bufp3_ca_l_2
  port [:p3, :arbcp2_cpxdp_q0_hold_bufp3_ca_2] => :p3_arbcp2_cpxdp_q0_hold_bufp3_ca_2
  port [:p3, :arbcp2_cpxdp_qsel0_bufp3_ca_l_2] => :p3_arbcp2_cpxdp_qsel0_bufp3_ca_l_2
  port [:p3, :arbcp2_cpxdp_qsel1_bufp3_ca_2] => :p3_arbcp2_cpxdp_qsel1_bufp3_ca_2
  port [:p3, :arbcp2_cpxdp_shift_bufp3_cx_l_2] => :p3_arbcp2_cpxdp_shift_bufp3_cx_l_2
  port [:p3, :arbcp3_cpxdp_grant_bufp3_ca_l_2] => :p3_arbcp3_cpxdp_grant_bufp3_ca_l_2
  port [:p3, :arbcp3_cpxdp_q0_hold_bufp3_ca_2] => :p3_arbcp3_cpxdp_q0_hold_bufp3_ca_2
  port [:p3, :arbcp3_cpxdp_qsel0_bufp3_ca_l_2] => :p3_arbcp3_cpxdp_qsel0_bufp3_ca_l_2
  port [:p3, :arbcp3_cpxdp_qsel1_bufp3_ca_2] => :p3_arbcp3_cpxdp_qsel1_bufp3_ca_2
  port [:p3, :arbcp3_cpxdp_shift_bufp3_cx_l_2] => :p3_arbcp3_cpxdp_shift_bufp3_cx_l_2
  port [:p3, :arbcp4_cpxdp_grant_bufp3_ca_l_2] => :p3_arbcp4_cpxdp_grant_bufp3_ca_l_2
  port [:p3, :arbcp4_cpxdp_q0_hold_bufp3_ca_2] => :p3_arbcp4_cpxdp_q0_hold_bufp3_ca_2
  port [:p3, :arbcp4_cpxdp_qsel0_bufp3_ca_l_2] => :p3_arbcp4_cpxdp_qsel0_bufp3_ca_l_2
  port [:p3, :arbcp4_cpxdp_qsel1_bufp3_ca_2] => :p3_arbcp4_cpxdp_qsel1_bufp3_ca_2
  port [:p3, :arbcp4_cpxdp_shift_bufp3_cx_l_2] => :p3_arbcp4_cpxdp_shift_bufp3_cx_l_2
  port [:p3, :arbcp5_cpxdp_grant_bufp3_ca_l_2] => :p3_arbcp5_cpxdp_grant_bufp3_ca_l_2
  port [:p3, :arbcp5_cpxdp_q0_hold_bufp3_ca_2] => :p3_arbcp5_cpxdp_q0_hold_bufp3_ca_2
  port [:p3, :arbcp5_cpxdp_qsel0_bufp3_ca_l_2] => :p3_arbcp5_cpxdp_qsel0_bufp3_ca_l_2
  port [:p3, :arbcp5_cpxdp_qsel1_bufp3_ca_2] => :p3_arbcp5_cpxdp_qsel1_bufp3_ca_2
  port [:p3, :arbcp5_cpxdp_shift_bufp3_cx_l_2] => :p3_arbcp5_cpxdp_shift_bufp3_cx_l_2
  port [:p3, :arbcp6_cpxdp_grant_bufp3_ca_l_2] => :p3_arbcp6_cpxdp_grant_bufp3_ca_l_2
  port [:p3, :arbcp6_cpxdp_q0_hold_bufp3_ca_2] => :p3_arbcp6_cpxdp_q0_hold_bufp3_ca_2
  port [:p3, :arbcp6_cpxdp_qsel0_bufp3_ca_l_2] => :p3_arbcp6_cpxdp_qsel0_bufp3_ca_l_2
  port [:p3, :arbcp6_cpxdp_qsel1_bufp3_ca_2] => :p3_arbcp6_cpxdp_qsel1_bufp3_ca_2
  port [:p3, :arbcp6_cpxdp_shift_bufp3_cx_l_2] => :p3_arbcp6_cpxdp_shift_bufp3_cx_l_2
  port [:p3, :arbcp7_cpxdp_grant_bufp3_ca_l_2] => :p3_arbcp7_cpxdp_grant_bufp3_ca_l_2
  port [:p3, :arbcp7_cpxdp_q0_hold_bufp3_ca_2] => :p3_arbcp7_cpxdp_q0_hold_bufp3_ca_2
  port [:p3, :arbcp7_cpxdp_qsel0_bufp3_ca_l_2] => :p3_arbcp7_cpxdp_qsel0_bufp3_ca_l_2
  port [:p3, :arbcp7_cpxdp_qsel1_bufp3_ca_2] => :p3_arbcp7_cpxdp_qsel1_bufp3_ca_2
  port [:p3, :arbcp7_cpxdp_shift_bufp3_cx_l_2] => :p3_arbcp7_cpxdp_shift_bufp3_cx_l_2
  port :scache3_cpx_req_bufp4_cq => [:p3, :scache3_cpx_req_bufp4_cq]
  port :scache3_cpx_atom_bufp4_cq => [:p3, :scache3_cpx_atom_bufp4_cq]
  port :io_cpx_req_bufp4_cq => [:p3, :io_cpx_req_bufp4_cq]
  port :cpx_scache3_grant_ca => [:p3, :cpx_scache3_grant_ca]
  port :cpx_spc5_data_rdy_cx => [:p3, :cpx_spc5_data_rdy_cx]
  port :cpx_spc6_data_rdy_cx => [:p3, :cpx_spc6_data_rdy_cx]
  port :cpx_spc7_data_rdy_cx => [:p3, :cpx_spc7_data_rdy_cx]
  port :p3_arbcp0_cpxdp_grant_arbbf_ca_5 => [:p3, :arbcp0_cpxdp_grant_arbbf_ca_5]
  port :p3_arbcp0_cpxdp_q0_hold_arbbf_ca_l_5 => [:p3, :arbcp0_cpxdp_q0_hold_arbbf_ca_l_5]
  port :p3_arbcp0_cpxdp_qsel0_arbbf_ca_5 => [:p3, :arbcp0_cpxdp_qsel0_arbbf_ca_5]
  port :p3_arbcp0_cpxdp_qsel1_arbbf_ca_l_5 => [:p3, :arbcp0_cpxdp_qsel1_arbbf_ca_l_5]
  port :p3_arbcp0_cpxdp_shift_arbbf_cx_5 => [:p3, :arbcp0_cpxdp_shift_arbbf_cx_5]
  port :p3_arbcp1_cpxdp_grant_arbbf_ca_5 => [:p3, :arbcp1_cpxdp_grant_arbbf_ca_5]
  port :p3_arbcp1_cpxdp_q0_hold_arbbf_ca_l_5 => [:p3, :arbcp1_cpxdp_q0_hold_arbbf_ca_l_5]
  port :p3_arbcp1_cpxdp_qsel0_arbbf_ca_5 => [:p3, :arbcp1_cpxdp_qsel0_arbbf_ca_5]
  port :p3_arbcp1_cpxdp_qsel1_arbbf_ca_l_5 => [:p3, :arbcp1_cpxdp_qsel1_arbbf_ca_l_5]
  port :p3_arbcp1_cpxdp_shift_arbbf_cx_5 => [:p3, :arbcp1_cpxdp_shift_arbbf_cx_5]
  port :p3_arbcp2_cpxdp_grant_arbbf_ca_5 => [:p3, :arbcp2_cpxdp_grant_arbbf_ca_5]
  port :p3_arbcp2_cpxdp_q0_hold_arbbf_ca_l_5 => [:p3, :arbcp2_cpxdp_q0_hold_arbbf_ca_l_5]
  port :p3_arbcp2_cpxdp_qsel0_arbbf_ca_5 => [:p3, :arbcp2_cpxdp_qsel0_arbbf_ca_5]
  port :p3_arbcp2_cpxdp_qsel1_arbbf_ca_l_5 => [:p3, :arbcp2_cpxdp_qsel1_arbbf_ca_l_5]
  port :p3_arbcp2_cpxdp_shift_arbbf_cx_5 => [:p3, :arbcp2_cpxdp_shift_arbbf_cx_5]
  port :p3_arbcp3_cpxdp_grant_arbbf_ca_5 => [:p3, :arbcp3_cpxdp_grant_arbbf_ca_5]
  port :p3_arbcp3_cpxdp_q0_hold_arbbf_ca_l_5 => [:p3, :arbcp3_cpxdp_q0_hold_arbbf_ca_l_5]
  port :p3_arbcp3_cpxdp_qsel0_arbbf_ca_5 => [:p3, :arbcp3_cpxdp_qsel0_arbbf_ca_5]
  port :p3_arbcp3_cpxdp_qsel1_arbbf_ca_l_5 => [:p3, :arbcp3_cpxdp_qsel1_arbbf_ca_l_5]
  port :p3_arbcp3_cpxdp_shift_arbbf_cx_5 => [:p3, :arbcp3_cpxdp_shift_arbbf_cx_5]
  port :p3_arbcp4_cpxdp_grant_arbbf_ca_5 => [:p3, :arbcp4_cpxdp_grant_arbbf_ca_5]
  port :p3_arbcp4_cpxdp_q0_hold_arbbf_ca_l_5 => [:p3, :arbcp4_cpxdp_q0_hold_arbbf_ca_l_5]
  port :p3_arbcp4_cpxdp_qsel0_arbbf_ca_5 => [:p3, :arbcp4_cpxdp_qsel0_arbbf_ca_5]
  port :p3_arbcp4_cpxdp_qsel1_arbbf_ca_l_5 => [:p3, :arbcp4_cpxdp_qsel1_arbbf_ca_l_5]
  port :p3_arbcp4_cpxdp_shift_arbbf_cx_5 => [:p3, :arbcp4_cpxdp_shift_arbbf_cx_5]
  port :p3_arbcp5_cpxdp_grant_arbbf_ca_5 => [:p3, :arbcp5_cpxdp_grant_arbbf_ca_5]
  port :p3_arbcp5_cpxdp_q0_hold_arbbf_ca_l_5 => [:p3, :arbcp5_cpxdp_q0_hold_arbbf_ca_l_5]
  port :p3_arbcp5_cpxdp_qsel0_arbbf_ca_5 => [:p3, :arbcp5_cpxdp_qsel0_arbbf_ca_5]
  port :p3_arbcp5_cpxdp_qsel1_arbbf_ca_l_5 => [:p3, :arbcp5_cpxdp_qsel1_arbbf_ca_l_5]
  port :p3_arbcp5_cpxdp_shift_arbbf_cx_5 => [:p3, :arbcp5_cpxdp_shift_arbbf_cx_5]
  port :p3_arbcp6_cpxdp_grant_arbbf_ca_5 => [:p3, :arbcp6_cpxdp_grant_arbbf_ca_5]
  port :p3_arbcp6_cpxdp_q0_hold_arbbf_ca_l_5 => [:p3, :arbcp6_cpxdp_q0_hold_arbbf_ca_l_5]
  port :p3_arbcp6_cpxdp_qsel0_arbbf_ca_5 => [:p3, :arbcp6_cpxdp_qsel0_arbbf_ca_5]
  port :p3_arbcp6_cpxdp_qsel1_arbbf_ca_l_5 => [:p3, :arbcp6_cpxdp_qsel1_arbbf_ca_l_5]
  port :p3_arbcp6_cpxdp_shift_arbbf_cx_5 => [:p3, :arbcp6_cpxdp_shift_arbbf_cx_5]
  port :p3_arbcp7_cpxdp_grant_arbbf_ca_5 => [:p3, :arbcp7_cpxdp_grant_arbbf_ca_5]
  port :p3_arbcp7_cpxdp_q0_hold_arbbf_ca_l_5 => [:p3, :arbcp7_cpxdp_q0_hold_arbbf_ca_l_5]
  port :p3_arbcp7_cpxdp_qsel0_arbbf_ca_5 => [:p3, :arbcp7_cpxdp_qsel0_arbbf_ca_5]
  port :p3_arbcp7_cpxdp_qsel1_arbbf_ca_l_5 => [:p3, :arbcp7_cpxdp_qsel1_arbbf_ca_l_5]
  port :p3_arbcp7_cpxdp_shift_arbbf_cx_5 => [:p3, :arbcp7_cpxdp_shift_arbbf_cx_5]
  port :p3_arbcp0_cpxdp_grant_arbbf_ca_2 => [:p3, :arbcp0_cpxdp_grant_arbbf_ca_2]
  port :p3_arbcp0_cpxdp_q0_hold_arbbf_ca_l_2 => [:p3, :arbcp0_cpxdp_q0_hold_arbbf_ca_l_2]
  port :p3_arbcp0_cpxdp_qsel0_arbbf_ca_2 => [:p3, :arbcp0_cpxdp_qsel0_arbbf_ca_2]
  port :p3_arbcp0_cpxdp_qsel1_arbbf_ca_l_2 => [:p3, :arbcp0_cpxdp_qsel1_arbbf_ca_l_2]
  port :p3_arbcp0_cpxdp_shift_arbbf_cx_2 => [:p3, :arbcp0_cpxdp_shift_arbbf_cx_2]
  port :p3_arbcp1_cpxdp_grant_arbbf_ca_2 => [:p3, :arbcp1_cpxdp_grant_arbbf_ca_2]
  port :p3_arbcp1_cpxdp_q0_hold_arbbf_ca_l_2 => [:p3, :arbcp1_cpxdp_q0_hold_arbbf_ca_l_2]
  port :p3_arbcp1_cpxdp_qsel0_arbbf_ca_2 => [:p3, :arbcp1_cpxdp_qsel0_arbbf_ca_2]
  port :p3_arbcp1_cpxdp_qsel1_arbbf_ca_l_2 => [:p3, :arbcp1_cpxdp_qsel1_arbbf_ca_l_2]
  port :p3_arbcp1_cpxdp_shift_arbbf_cx_2 => [:p3, :arbcp1_cpxdp_shift_arbbf_cx_2]
  port :p3_arbcp2_cpxdp_grant_arbbf_ca_2 => [:p3, :arbcp2_cpxdp_grant_arbbf_ca_2]
  port :p3_arbcp2_cpxdp_q0_hold_arbbf_ca_l_2 => [:p3, :arbcp2_cpxdp_q0_hold_arbbf_ca_l_2]
  port :p3_arbcp2_cpxdp_qsel0_arbbf_ca_2 => [:p3, :arbcp2_cpxdp_qsel0_arbbf_ca_2]
  port :p3_arbcp2_cpxdp_qsel1_arbbf_ca_l_2 => [:p3, :arbcp2_cpxdp_qsel1_arbbf_ca_l_2]
  port :p3_arbcp2_cpxdp_shift_arbbf_cx_2 => [:p3, :arbcp2_cpxdp_shift_arbbf_cx_2]
  port :p3_arbcp3_cpxdp_grant_arbbf_ca_2 => [:p3, :arbcp3_cpxdp_grant_arbbf_ca_2]
  port :p3_arbcp3_cpxdp_q0_hold_arbbf_ca_l_2 => [:p3, :arbcp3_cpxdp_q0_hold_arbbf_ca_l_2]
  port :p3_arbcp3_cpxdp_qsel0_arbbf_ca_2 => [:p3, :arbcp3_cpxdp_qsel0_arbbf_ca_2]
  port :p3_arbcp3_cpxdp_qsel1_arbbf_ca_l_2 => [:p3, :arbcp3_cpxdp_qsel1_arbbf_ca_l_2]
  port :p3_arbcp3_cpxdp_shift_arbbf_cx_2 => [:p3, :arbcp3_cpxdp_shift_arbbf_cx_2]
  port :p3_arbcp4_cpxdp_grant_arbbf_ca_2 => [:p3, :arbcp4_cpxdp_grant_arbbf_ca_2]
  port :p3_arbcp4_cpxdp_q0_hold_arbbf_ca_l_2 => [:p3, :arbcp4_cpxdp_q0_hold_arbbf_ca_l_2]
  port :p3_arbcp4_cpxdp_qsel0_arbbf_ca_2 => [:p3, :arbcp4_cpxdp_qsel0_arbbf_ca_2]
  port :p3_arbcp4_cpxdp_qsel1_arbbf_ca_l_2 => [:p3, :arbcp4_cpxdp_qsel1_arbbf_ca_l_2]
  port :p3_arbcp4_cpxdp_shift_arbbf_cx_2 => [:p3, :arbcp4_cpxdp_shift_arbbf_cx_2]
  port :p3_arbcp5_cpxdp_grant_arbbf_ca_2 => [:p3, :arbcp5_cpxdp_grant_arbbf_ca_2]
  port :p3_arbcp5_cpxdp_q0_hold_arbbf_ca_l_2 => [:p3, :arbcp5_cpxdp_q0_hold_arbbf_ca_l_2]
  port :p3_arbcp5_cpxdp_qsel0_arbbf_ca_2 => [:p3, :arbcp5_cpxdp_qsel0_arbbf_ca_2]
  port :p3_arbcp5_cpxdp_qsel1_arbbf_ca_l_2 => [:p3, :arbcp5_cpxdp_qsel1_arbbf_ca_l_2]
  port :p3_arbcp5_cpxdp_shift_arbbf_cx_2 => [:p3, :arbcp5_cpxdp_shift_arbbf_cx_2]
  port :p3_arbcp6_cpxdp_grant_arbbf_ca_2 => [:p3, :arbcp6_cpxdp_grant_arbbf_ca_2]
  port :p3_arbcp6_cpxdp_q0_hold_arbbf_ca_l_2 => [:p3, :arbcp6_cpxdp_q0_hold_arbbf_ca_l_2]
  port :p3_arbcp6_cpxdp_qsel0_arbbf_ca_2 => [:p3, :arbcp6_cpxdp_qsel0_arbbf_ca_2]
  port :p3_arbcp6_cpxdp_qsel1_arbbf_ca_l_2 => [:p3, :arbcp6_cpxdp_qsel1_arbbf_ca_l_2]
  port :p3_arbcp6_cpxdp_shift_arbbf_cx_2 => [:p3, :arbcp6_cpxdp_shift_arbbf_cx_2]
  port :p3_arbcp7_cpxdp_grant_arbbf_ca_2 => [:p3, :arbcp7_cpxdp_grant_arbbf_ca_2]
  port :p3_arbcp7_cpxdp_q0_hold_arbbf_ca_l_2 => [:p3, :arbcp7_cpxdp_q0_hold_arbbf_ca_l_2]
  port :p3_arbcp7_cpxdp_qsel0_arbbf_ca_2 => [:p3, :arbcp7_cpxdp_qsel0_arbbf_ca_2]
  port :p3_arbcp7_cpxdp_qsel1_arbbf_ca_l_2 => [:p3, :arbcp7_cpxdp_qsel1_arbbf_ca_l_2]
  port :p3_arbcp7_cpxdp_shift_arbbf_cx_2 => [:p3, :arbcp7_cpxdp_shift_arbbf_cx_2]

  instance :pdr_even, CpxBufPdrEven
  port [:pdr_even, :arbcp0_cpxdp_grant_ca] => :pdr_even_arbcp0_cpxdp_grant_ca
  port [:pdr_even, :arbcp0_cpxdp_q0_hold_ca_l] => :pdr_even_arbcp0_cpxdp_q0_hold_ca_l
  port [:pdr_even, :arbcp0_cpxdp_qsel0_ca] => :pdr_even_arbcp0_cpxdp_qsel0_ca
  port [:pdr_even, :arbcp0_cpxdp_qsel1_ca_l] => :pdr_even_arbcp0_cpxdp_qsel1_ca_l
  port [:pdr_even, :arbcp0_cpxdp_shift_cx] => :pdr_even_arbcp0_cpxdp_shift_cx
  port [:pdr_even, :arbcp2_cpxdp_grant_ca] => :pdr_even_arbcp2_cpxdp_grant_ca
  port [:pdr_even, :arbcp2_cpxdp_q0_hold_ca_l] => :pdr_even_arbcp2_cpxdp_q0_hold_ca_l
  port [:pdr_even, :arbcp2_cpxdp_qsel0_ca] => :pdr_even_arbcp2_cpxdp_qsel0_ca
  port [:pdr_even, :arbcp2_cpxdp_qsel1_ca_l] => :pdr_even_arbcp2_cpxdp_qsel1_ca_l
  port [:pdr_even, :arbcp2_cpxdp_shift_cx] => :pdr_even_arbcp2_cpxdp_shift_cx
  port [:pdr_even, :arbcp4_cpxdp_grant_ca] => :pdr_even_arbcp4_cpxdp_grant_ca
  port [:pdr_even, :arbcp4_cpxdp_q0_hold_ca_l] => :pdr_even_arbcp4_cpxdp_q0_hold_ca_l
  port [:pdr_even, :arbcp4_cpxdp_qsel0_ca] => :pdr_even_arbcp4_cpxdp_qsel0_ca
  port [:pdr_even, :arbcp4_cpxdp_qsel1_ca_l] => :pdr_even_arbcp4_cpxdp_qsel1_ca_l
  port [:pdr_even, :arbcp4_cpxdp_shift_cx] => :pdr_even_arbcp4_cpxdp_shift_cx
  port [:pdr_even, :arbcp6_cpxdp_grant_ca] => :pdr_even_arbcp6_cpxdp_grant_ca
  port [:pdr_even, :arbcp6_cpxdp_q0_hold_ca_l] => :pdr_even_arbcp6_cpxdp_q0_hold_ca_l
  port [:pdr_even, :arbcp6_cpxdp_qsel0_ca] => :pdr_even_arbcp6_cpxdp_qsel0_ca
  port [:pdr_even, :arbcp6_cpxdp_qsel1_ca_l] => :pdr_even_arbcp6_cpxdp_qsel1_ca_l
  port [:pdr_even, :arbcp6_cpxdp_shift_cx] => :pdr_even_arbcp6_cpxdp_shift_cx
  port :pdr_even_arbcp0_cpxdp_grant_bufp3_ca => [:pdr_even, :arbcp0_cpxdp_grant_bufp3_ca]
  port :pdr_even_arbcp0_cpxdp_q0_hold_bufp3_ca_l => [:pdr_even, :arbcp0_cpxdp_q0_hold_bufp3_ca_l]
  port :pdr_even_arbcp0_cpxdp_qsel0_bufp3_ca => [:pdr_even, :arbcp0_cpxdp_qsel0_bufp3_ca]
  port :pdr_even_arbcp0_cpxdp_qsel1_bufp3_ca_l => [:pdr_even, :arbcp0_cpxdp_qsel1_bufp3_ca_l]
  port :pdr_even_arbcp0_cpxdp_shift_bufp3_cx => [:pdr_even, :arbcp0_cpxdp_shift_bufp3_cx]
  port :pdr_even_arbcp2_cpxdp_grant_bufp3_ca => [:pdr_even, :arbcp2_cpxdp_grant_bufp3_ca]
  port :pdr_even_arbcp2_cpxdp_q0_hold_bufp3_ca_l => [:pdr_even, :arbcp2_cpxdp_q0_hold_bufp3_ca_l]
  port :pdr_even_arbcp2_cpxdp_qsel0_bufp3_ca => [:pdr_even, :arbcp2_cpxdp_qsel0_bufp3_ca]
  port :pdr_even_arbcp2_cpxdp_qsel1_bufp3_ca_l => [:pdr_even, :arbcp2_cpxdp_qsel1_bufp3_ca_l]
  port :pdr_even_arbcp2_cpxdp_shift_bufp3_cx => [:pdr_even, :arbcp2_cpxdp_shift_bufp3_cx]
  port :pdr_even_arbcp4_cpxdp_grant_bufp3_ca => [:pdr_even, :arbcp4_cpxdp_grant_bufp3_ca]
  port :pdr_even_arbcp4_cpxdp_q0_hold_bufp3_ca_l => [:pdr_even, :arbcp4_cpxdp_q0_hold_bufp3_ca_l]
  port :pdr_even_arbcp4_cpxdp_qsel0_bufp3_ca => [:pdr_even, :arbcp4_cpxdp_qsel0_bufp3_ca]
  port :pdr_even_arbcp4_cpxdp_qsel1_bufp3_ca_l => [:pdr_even, :arbcp4_cpxdp_qsel1_bufp3_ca_l]
  port :pdr_even_arbcp4_cpxdp_shift_bufp3_cx => [:pdr_even, :arbcp4_cpxdp_shift_bufp3_cx]
  port :pdr_even_arbcp6_cpxdp_grant_bufp3_ca => [:pdr_even, :arbcp6_cpxdp_grant_bufp3_ca]
  port :pdr_even_arbcp6_cpxdp_q0_hold_bufp3_ca_l => [:pdr_even, :arbcp6_cpxdp_q0_hold_bufp3_ca_l]
  port :pdr_even_arbcp6_cpxdp_qsel0_bufp3_ca => [:pdr_even, :arbcp6_cpxdp_qsel0_bufp3_ca]
  port :pdr_even_arbcp6_cpxdp_qsel1_bufp3_ca_l => [:pdr_even, :arbcp6_cpxdp_qsel1_bufp3_ca_l]
  port :pdr_even_arbcp6_cpxdp_shift_bufp3_cx => [:pdr_even, :arbcp6_cpxdp_shift_bufp3_cx]

  instance :pdr_odd, CpxBufPdrEven
  port [:pdr_odd, :arbcp0_cpxdp_grant_ca] => :pdr_odd_arbcp0_cpxdp_grant_ca
  port [:pdr_odd, :arbcp0_cpxdp_q0_hold_ca_l] => :pdr_odd_arbcp0_cpxdp_q0_hold_ca_l
  port [:pdr_odd, :arbcp0_cpxdp_qsel0_ca] => :pdr_odd_arbcp0_cpxdp_qsel0_ca
  port [:pdr_odd, :arbcp0_cpxdp_qsel1_ca_l] => :pdr_odd_arbcp0_cpxdp_qsel1_ca_l
  port [:pdr_odd, :arbcp0_cpxdp_shift_cx] => :pdr_odd_arbcp0_cpxdp_shift_cx
  port [:pdr_odd, :arbcp2_cpxdp_grant_ca] => :pdr_odd_arbcp2_cpxdp_grant_ca
  port [:pdr_odd, :arbcp2_cpxdp_q0_hold_ca_l] => :pdr_odd_arbcp2_cpxdp_q0_hold_ca_l
  port [:pdr_odd, :arbcp2_cpxdp_qsel0_ca] => :pdr_odd_arbcp2_cpxdp_qsel0_ca
  port [:pdr_odd, :arbcp2_cpxdp_qsel1_ca_l] => :pdr_odd_arbcp2_cpxdp_qsel1_ca_l
  port [:pdr_odd, :arbcp2_cpxdp_shift_cx] => :pdr_odd_arbcp2_cpxdp_shift_cx
  port [:pdr_odd, :arbcp4_cpxdp_grant_ca] => :pdr_odd_arbcp4_cpxdp_grant_ca
  port [:pdr_odd, :arbcp4_cpxdp_q0_hold_ca_l] => :pdr_odd_arbcp4_cpxdp_q0_hold_ca_l
  port [:pdr_odd, :arbcp4_cpxdp_qsel0_ca] => :pdr_odd_arbcp4_cpxdp_qsel0_ca
  port [:pdr_odd, :arbcp4_cpxdp_qsel1_ca_l] => :pdr_odd_arbcp4_cpxdp_qsel1_ca_l
  port [:pdr_odd, :arbcp4_cpxdp_shift_cx] => :pdr_odd_arbcp4_cpxdp_shift_cx
  port [:pdr_odd, :arbcp6_cpxdp_grant_ca] => :pdr_odd_arbcp6_cpxdp_grant_ca
  port [:pdr_odd, :arbcp6_cpxdp_q0_hold_ca_l] => :pdr_odd_arbcp6_cpxdp_q0_hold_ca_l
  port [:pdr_odd, :arbcp6_cpxdp_qsel0_ca] => :pdr_odd_arbcp6_cpxdp_qsel0_ca
  port [:pdr_odd, :arbcp6_cpxdp_qsel1_ca_l] => :pdr_odd_arbcp6_cpxdp_qsel1_ca_l
  port [:pdr_odd, :arbcp6_cpxdp_shift_cx] => :pdr_odd_arbcp6_cpxdp_shift_cx
  port :pdr_odd_arbcp0_cpxdp_grant_bufp3_ca => [:pdr_odd, :arbcp0_cpxdp_grant_bufp3_ca]
  port :pdr_odd_arbcp0_cpxdp_q0_hold_bufp3_ca_l => [:pdr_odd, :arbcp0_cpxdp_q0_hold_bufp3_ca_l]
  port :pdr_odd_arbcp0_cpxdp_qsel0_bufp3_ca => [:pdr_odd, :arbcp0_cpxdp_qsel0_bufp3_ca]
  port :pdr_odd_arbcp0_cpxdp_qsel1_bufp3_ca_l => [:pdr_odd, :arbcp0_cpxdp_qsel1_bufp3_ca_l]
  port :pdr_odd_arbcp0_cpxdp_shift_bufp3_cx => [:pdr_odd, :arbcp0_cpxdp_shift_bufp3_cx]
  port :pdr_odd_arbcp2_cpxdp_grant_bufp3_ca => [:pdr_odd, :arbcp2_cpxdp_grant_bufp3_ca]
  port :pdr_odd_arbcp2_cpxdp_q0_hold_bufp3_ca_l => [:pdr_odd, :arbcp2_cpxdp_q0_hold_bufp3_ca_l]
  port :pdr_odd_arbcp2_cpxdp_qsel0_bufp3_ca => [:pdr_odd, :arbcp2_cpxdp_qsel0_bufp3_ca]
  port :pdr_odd_arbcp2_cpxdp_qsel1_bufp3_ca_l => [:pdr_odd, :arbcp2_cpxdp_qsel1_bufp3_ca_l]
  port :pdr_odd_arbcp2_cpxdp_shift_bufp3_cx => [:pdr_odd, :arbcp2_cpxdp_shift_bufp3_cx]
  port :pdr_odd_arbcp4_cpxdp_grant_bufp3_ca => [:pdr_odd, :arbcp4_cpxdp_grant_bufp3_ca]
  port :pdr_odd_arbcp4_cpxdp_q0_hold_bufp3_ca_l => [:pdr_odd, :arbcp4_cpxdp_q0_hold_bufp3_ca_l]
  port :pdr_odd_arbcp4_cpxdp_qsel0_bufp3_ca => [:pdr_odd, :arbcp4_cpxdp_qsel0_bufp3_ca]
  port :pdr_odd_arbcp4_cpxdp_qsel1_bufp3_ca_l => [:pdr_odd, :arbcp4_cpxdp_qsel1_bufp3_ca_l]
  port :pdr_odd_arbcp4_cpxdp_shift_bufp3_cx => [:pdr_odd, :arbcp4_cpxdp_shift_bufp3_cx]
  port :pdr_odd_arbcp6_cpxdp_grant_bufp3_ca => [:pdr_odd, :arbcp6_cpxdp_grant_bufp3_ca]
  port :pdr_odd_arbcp6_cpxdp_q0_hold_bufp3_ca_l => [:pdr_odd, :arbcp6_cpxdp_q0_hold_bufp3_ca_l]
  port :pdr_odd_arbcp6_cpxdp_qsel0_bufp3_ca => [:pdr_odd, :arbcp6_cpxdp_qsel0_bufp3_ca]
  port :pdr_odd_arbcp6_cpxdp_qsel1_bufp3_ca_l => [:pdr_odd, :arbcp6_cpxdp_qsel1_bufp3_ca_l]
  port :pdr_odd_arbcp6_cpxdp_shift_bufp3_cx => [:pdr_odd, :arbcp6_cpxdp_shift_bufp3_cx]

  instance :p4, CpxBufP4
  port [:p4, :scache3_cpx_req_bufp4_cq] => :p4_scache3_cpx_req_bufp4_cq
  port [:p4, :scache3_cpx_atom_bufp4_cq] => :scache3_cpx_atom_bufp4_cq
  port [:p4, :io_cpx_req_bufp4_cq] => :p4_io_cpx_req_bufp4_cq
  port [:p4, :cpx_scache3_grant_bufp4_ca] => :p4_cpx_scache3_grant_bufp4_ca
  port [:p4, :cpx_spc7_data_rdy_bufp4_cx] => :cpx_spc7_data_rdy_bufp4_cx
  port :scache3_cpx_req_bufpt_cq_l => [:p4, :scache3_cpx_req_bufpt_cq_l]
  port :scache3_cpx_atom_bufpt_cq_l => [:p4, :scache3_cpx_atom_bufpt_cq_l]
  port :io_cpx_req_bufpt_cq_l => [:p4, :io_cpx_req_bufpt_cq_l]
  port :cpx_scache3_grant_bufp3_ca_l => [:p4, :cpx_scache3_grant_bufp3_ca_l]
  port :cpx_spc7_data_rdy_bufp3_cx => [:p4, :cpx_spc7_data_rdy_bufp3_cx]

  instance :p4_even, CpxBufP4Even
  port [:p4_even, :arbcp0_cpxdp_grant_ca] => :p4_even_arbcp0_cpxdp_grant_ca
  port [:p4_even, :arbcp0_cpxdp_q0_hold_ca_l] => :p4_even_arbcp0_cpxdp_q0_hold_ca_l
  port [:p4_even, :arbcp0_cpxdp_qsel0_ca] => :p4_even_arbcp0_cpxdp_qsel0_ca
  port [:p4_even, :arbcp0_cpxdp_qsel1_ca_l] => :p4_even_arbcp0_cpxdp_qsel1_ca_l
  port [:p4_even, :arbcp0_cpxdp_shift_cx] => :p4_even_arbcp0_cpxdp_shift_cx
  port [:p4_even, :arbcp2_cpxdp_grant_ca] => :p4_even_arbcp2_cpxdp_grant_ca
  port [:p4_even, :arbcp2_cpxdp_q0_hold_ca_l] => :p4_even_arbcp2_cpxdp_q0_hold_ca_l
  port [:p4_even, :arbcp2_cpxdp_qsel0_ca] => :p4_even_arbcp2_cpxdp_qsel0_ca
  port [:p4_even, :arbcp2_cpxdp_qsel1_ca_l] => :p4_even_arbcp2_cpxdp_qsel1_ca_l
  port [:p4_even, :arbcp2_cpxdp_shift_cx] => :p4_even_arbcp2_cpxdp_shift_cx
  port [:p4_even, :arbcp4_cpxdp_grant_ca] => :p4_even_arbcp4_cpxdp_grant_ca
  port [:p4_even, :arbcp4_cpxdp_q0_hold_ca_l] => :p4_even_arbcp4_cpxdp_q0_hold_ca_l
  port [:p4_even, :arbcp4_cpxdp_qsel0_ca] => :p4_even_arbcp4_cpxdp_qsel0_ca
  port [:p4_even, :arbcp4_cpxdp_qsel1_ca_l] => :p4_even_arbcp4_cpxdp_qsel1_ca_l
  port [:p4_even, :arbcp4_cpxdp_shift_cx] => :p4_even_arbcp4_cpxdp_shift_cx
  port [:p4_even, :arbcp6_cpxdp_grant_ca] => :p4_even_arbcp6_cpxdp_grant_ca
  port [:p4_even, :arbcp6_cpxdp_q0_hold_ca_l] => :p4_even_arbcp6_cpxdp_q0_hold_ca_l
  port [:p4_even, :arbcp6_cpxdp_qsel0_ca] => :p4_even_arbcp6_cpxdp_qsel0_ca
  port [:p4_even, :arbcp6_cpxdp_qsel1_ca_l] => :p4_even_arbcp6_cpxdp_qsel1_ca_l
  port [:p4_even, :arbcp6_cpxdp_shift_cx] => :p4_even_arbcp6_cpxdp_shift_cx
  port :p4_even_arbcp0_cpxdp_grant_bufp3_ca_l => [:p4_even, :arbcp0_cpxdp_grant_bufp3_ca_l]
  port :p4_even_arbcp0_cpxdp_q0_hold_bufp3_ca => [:p4_even, :arbcp0_cpxdp_q0_hold_bufp3_ca]
  port :p4_even_arbcp0_cpxdp_qsel0_bufp3_ca_l => [:p4_even, :arbcp0_cpxdp_qsel0_bufp3_ca_l]
  port :p4_even_arbcp0_cpxdp_qsel1_bufp3_ca => [:p4_even, :arbcp0_cpxdp_qsel1_bufp3_ca]
  port :p4_even_arbcp0_cpxdp_shift_bufp3_cx_l => [:p4_even, :arbcp0_cpxdp_shift_bufp3_cx_l]
  port :p4_even_arbcp2_cpxdp_grant_bufp3_ca_l => [:p4_even, :arbcp2_cpxdp_grant_bufp3_ca_l]
  port :p4_even_arbcp2_cpxdp_q0_hold_bufp3_ca => [:p4_even, :arbcp2_cpxdp_q0_hold_bufp3_ca]
  port :p4_even_arbcp2_cpxdp_qsel0_bufp3_ca_l => [:p4_even, :arbcp2_cpxdp_qsel0_bufp3_ca_l]
  port :p4_even_arbcp2_cpxdp_qsel1_bufp3_ca => [:p4_even, :arbcp2_cpxdp_qsel1_bufp3_ca]
  port :p4_even_arbcp2_cpxdp_shift_bufp3_cx_l => [:p4_even, :arbcp2_cpxdp_shift_bufp3_cx_l]
  port :p4_even_arbcp4_cpxdp_grant_bufp3_ca_l => [:p4_even, :arbcp4_cpxdp_grant_bufp3_ca_l]
  port :p4_even_arbcp4_cpxdp_q0_hold_bufp3_ca => [:p4_even, :arbcp4_cpxdp_q0_hold_bufp3_ca]
  port :p4_even_arbcp4_cpxdp_qsel0_bufp3_ca_l => [:p4_even, :arbcp4_cpxdp_qsel0_bufp3_ca_l]
  port :p4_even_arbcp4_cpxdp_qsel1_bufp3_ca => [:p4_even, :arbcp4_cpxdp_qsel1_bufp3_ca]
  port :p4_even_arbcp4_cpxdp_shift_bufp3_cx_l => [:p4_even, :arbcp4_cpxdp_shift_bufp3_cx_l]
  port :p4_even_arbcp6_cpxdp_grant_bufp3_ca_l => [:p4_even, :arbcp6_cpxdp_grant_bufp3_ca_l]
  port :p4_even_arbcp6_cpxdp_q0_hold_bufp3_ca => [:p4_even, :arbcp6_cpxdp_q0_hold_bufp3_ca]
  port :p4_even_arbcp6_cpxdp_qsel0_bufp3_ca_l => [:p4_even, :arbcp6_cpxdp_qsel0_bufp3_ca_l]
  port :p4_even_arbcp6_cpxdp_qsel1_bufp3_ca => [:p4_even, :arbcp6_cpxdp_qsel1_bufp3_ca]
  port :p4_even_arbcp6_cpxdp_shift_bufp3_cx_l => [:p4_even, :arbcp6_cpxdp_shift_bufp3_cx_l]

  instance :p4_odd, CpxBufP4Even
  port [:p4_odd, :arbcp0_cpxdp_grant_ca] => :p4_odd_arbcp0_cpxdp_grant_ca
  port [:p4_odd, :arbcp0_cpxdp_q0_hold_ca_l] => :p4_odd_arbcp0_cpxdp_q0_hold_ca_l
  port [:p4_odd, :arbcp0_cpxdp_qsel0_ca] => :p4_odd_arbcp0_cpxdp_qsel0_ca
  port [:p4_odd, :arbcp0_cpxdp_qsel1_ca_l] => :p4_odd_arbcp0_cpxdp_qsel1_ca_l
  port [:p4_odd, :arbcp0_cpxdp_shift_cx] => :p4_odd_arbcp0_cpxdp_shift_cx
  port [:p4_odd, :arbcp2_cpxdp_grant_ca] => :p4_odd_arbcp2_cpxdp_grant_ca
  port [:p4_odd, :arbcp2_cpxdp_q0_hold_ca_l] => :p4_odd_arbcp2_cpxdp_q0_hold_ca_l
  port [:p4_odd, :arbcp2_cpxdp_qsel0_ca] => :p4_odd_arbcp2_cpxdp_qsel0_ca
  port [:p4_odd, :arbcp2_cpxdp_qsel1_ca_l] => :p4_odd_arbcp2_cpxdp_qsel1_ca_l
  port [:p4_odd, :arbcp2_cpxdp_shift_cx] => :p4_odd_arbcp2_cpxdp_shift_cx
  port [:p4_odd, :arbcp4_cpxdp_grant_ca] => :p4_odd_arbcp4_cpxdp_grant_ca
  port [:p4_odd, :arbcp4_cpxdp_q0_hold_ca_l] => :p4_odd_arbcp4_cpxdp_q0_hold_ca_l
  port [:p4_odd, :arbcp4_cpxdp_qsel0_ca] => :p4_odd_arbcp4_cpxdp_qsel0_ca
  port [:p4_odd, :arbcp4_cpxdp_qsel1_ca_l] => :p4_odd_arbcp4_cpxdp_qsel1_ca_l
  port [:p4_odd, :arbcp4_cpxdp_shift_cx] => :p4_odd_arbcp4_cpxdp_shift_cx
  port [:p4_odd, :arbcp6_cpxdp_grant_ca] => :p4_odd_arbcp6_cpxdp_grant_ca
  port [:p4_odd, :arbcp6_cpxdp_q0_hold_ca_l] => :p4_odd_arbcp6_cpxdp_q0_hold_ca_l
  port [:p4_odd, :arbcp6_cpxdp_qsel0_ca] => :p4_odd_arbcp6_cpxdp_qsel0_ca
  port [:p4_odd, :arbcp6_cpxdp_qsel1_ca_l] => :p4_odd_arbcp6_cpxdp_qsel1_ca_l
  port [:p4_odd, :arbcp6_cpxdp_shift_cx] => :p4_odd_arbcp6_cpxdp_shift_cx
  port :p4_odd_arbcp0_cpxdp_grant_bufp3_ca_l => [:p4_odd, :arbcp0_cpxdp_grant_bufp3_ca_l]
  port :p4_odd_arbcp0_cpxdp_q0_hold_bufp3_ca => [:p4_odd, :arbcp0_cpxdp_q0_hold_bufp3_ca]
  port :p4_odd_arbcp0_cpxdp_qsel0_bufp3_ca_l => [:p4_odd, :arbcp0_cpxdp_qsel0_bufp3_ca_l]
  port :p4_odd_arbcp0_cpxdp_qsel1_bufp3_ca => [:p4_odd, :arbcp0_cpxdp_qsel1_bufp3_ca]
  port :p4_odd_arbcp0_cpxdp_shift_bufp3_cx_l => [:p4_odd, :arbcp0_cpxdp_shift_bufp3_cx_l]
  port :p4_odd_arbcp2_cpxdp_grant_bufp3_ca_l => [:p4_odd, :arbcp2_cpxdp_grant_bufp3_ca_l]
  port :p4_odd_arbcp2_cpxdp_q0_hold_bufp3_ca => [:p4_odd, :arbcp2_cpxdp_q0_hold_bufp3_ca]
  port :p4_odd_arbcp2_cpxdp_qsel0_bufp3_ca_l => [:p4_odd, :arbcp2_cpxdp_qsel0_bufp3_ca_l]
  port :p4_odd_arbcp2_cpxdp_qsel1_bufp3_ca => [:p4_odd, :arbcp2_cpxdp_qsel1_bufp3_ca]
  port :p4_odd_arbcp2_cpxdp_shift_bufp3_cx_l => [:p4_odd, :arbcp2_cpxdp_shift_bufp3_cx_l]
  port :p4_odd_arbcp4_cpxdp_grant_bufp3_ca_l => [:p4_odd, :arbcp4_cpxdp_grant_bufp3_ca_l]
  port :p4_odd_arbcp4_cpxdp_q0_hold_bufp3_ca => [:p4_odd, :arbcp4_cpxdp_q0_hold_bufp3_ca]
  port :p4_odd_arbcp4_cpxdp_qsel0_bufp3_ca_l => [:p4_odd, :arbcp4_cpxdp_qsel0_bufp3_ca_l]
  port :p4_odd_arbcp4_cpxdp_qsel1_bufp3_ca => [:p4_odd, :arbcp4_cpxdp_qsel1_bufp3_ca]
  port :p4_odd_arbcp4_cpxdp_shift_bufp3_cx_l => [:p4_odd, :arbcp4_cpxdp_shift_bufp3_cx_l]
  port :p4_odd_arbcp6_cpxdp_grant_bufp3_ca_l => [:p4_odd, :arbcp6_cpxdp_grant_bufp3_ca_l]
  port :p4_odd_arbcp6_cpxdp_q0_hold_bufp3_ca => [:p4_odd, :arbcp6_cpxdp_q0_hold_bufp3_ca]
  port :p4_odd_arbcp6_cpxdp_qsel0_bufp3_ca_l => [:p4_odd, :arbcp6_cpxdp_qsel0_bufp3_ca_l]
  port :p4_odd_arbcp6_cpxdp_qsel1_bufp3_ca => [:p4_odd, :arbcp6_cpxdp_qsel1_bufp3_ca]
  port :p4_odd_arbcp6_cpxdp_shift_bufp3_cx_l => [:p4_odd, :arbcp6_cpxdp_shift_bufp3_cx_l]

  instance :ff0, CpxDatacx2Ff
  port [:ff0, :cpx_spc_data_cx2] => :ff0_cpx_spc_data_cx2
  port [:ff0, :cpx_spc_data_rdy_cx2] => :cpx_spc0_data_rdy_cx2
  port [:ff0, :so] => :ff0_so_1
  port :cpx_spc0_data_cx_l => [:ff0, :cpx_spc_data_cx_l]
  port :cpx_spc0_data_rdy_bufp0_cx => [:ff0, :cpx_spc_data_rdy_cx]
  port :rclk => [:ff0, :rclk]
  port :ff1_so_1 => [:ff0, :si]
  port :se_buf4_top => [:ff0, :se]

  instance :ff1, CpxDatacx2Ff
  port [:ff1, :cpx_spc_data_cx2] => :ff1_cpx_spc_data_cx2
  port [:ff1, :cpx_spc_data_rdy_cx2] => :cpx_spc1_data_rdy_cx2
  port [:ff1, :so] => :ff1_so_1
  port :cpx_spc1_data_cx_l => [:ff1, :cpx_spc_data_cx_l]
  port :cpx_spc1_data_rdy_bufp1_cx => [:ff1, :cpx_spc_data_rdy_cx]
  port :rclk => [:ff1, :rclk]
  port :ff3_so_1 => [:ff1, :si]
  port :se_buf4_bottom => [:ff1, :se]

  instance :ff2, CpxDatacx2Ff
  port [:ff2, :cpx_spc_data_cx2] => :ff2_cpx_spc_data_cx2
  port [:ff2, :cpx_spc_data_rdy_cx2] => :cpx_spc2_data_rdy_cx2
  port [:ff2, :so] => :ff2_so_1
  port :cpx_spc2_data_cx_l => [:ff2, :cpx_spc_data_cx_l]
  port :cpx_spc2_data_rdy_bufp1_cx => [:ff2, :cpx_spc_data_rdy_cx]
  port :rclk => [:ff2, :rclk]
  port :ff4_so_1 => [:ff2, :si]
  port :se_buf4_top => [:ff2, :se]

  instance :ff3, CpxDatacx2Ff
  port [:ff3, :cpx_spc_data_cx2] => :ff3_cpx_spc_data_cx2
  port [:ff3, :cpx_spc_data_rdy_cx2] => :cpx_spc3_data_rdy_cx2
  port [:ff3, :so] => :ff3_so_1
  port :cpx_spc3_data_cx_l => [:ff3, :cpx_spc_data_cx_l]
  port :cpx_spc3_data_rdy_cx => [:ff3, :cpx_spc_data_rdy_cx]
  port :rclk => [:ff3, :rclk]
  port :ff2_so_1 => [:ff3, :si]
  port :se_buf4_bottom => [:ff3, :se]

  instance :ff4, CpxDatacx2Ff
  port [:ff4, :cpx_spc_data_cx2] => :ff4_cpx_spc_data_cx2
  port [:ff4, :cpx_spc_data_rdy_cx2] => :cpx_spc4_data_rdy_cx2
  port [:ff4, :so] => :ff4_so_1
  port :cpx_spc4_data_cx_l => [:ff4, :cpx_spc_data_cx_l]
  port :cpx_spc4_data_rdy_cx => [:ff4, :cpx_spc_data_rdy_cx]
  port :rclk => [:ff4, :rclk]
  port :ff5_so_1 => [:ff4, :si]
  port :se_buf2_top => [:ff4, :se]

  instance :ff5, CpxDatacx2Ff
  port [:ff5, :cpx_spc_data_cx2] => :ff5_cpx_spc_data_cx2
  port [:ff5, :cpx_spc_data_rdy_cx2] => :cpx_spc5_data_rdy_cx2
  port [:ff5, :so] => :ff5_so_1
  port :cpx_spc5_data_cx_l => [:ff5, :cpx_spc_data_cx_l]
  port :cpx_spc5_data_rdy_bufp3_cx => [:ff5, :cpx_spc_data_rdy_cx]
  port :rclk => [:ff5, :rclk]
  port :ff6_so_1 => [:ff5, :si]
  port :se_buf2_bottom => [:ff5, :se]

  instance :ff6, CpxDatacx2Ff
  port [:ff6, :cpx_spc_data_cx2] => :ff6_cpx_spc_data_cx2
  port [:ff6, :cpx_spc_data_rdy_cx2] => :cpx_spc6_data_rdy_cx2
  port [:ff6, :so] => :ff6_so_1
  port :cpx_spc6_data_cx_l => [:ff6, :cpx_spc_data_cx_l]
  port :cpx_spc6_data_rdy_bufp3_cx => [:ff6, :cpx_spc_data_rdy_cx]
  port :rclk => [:ff6, :rclk]
  port :ff7_so_1 => [:ff6, :si]
  port :se_buf2_top => [:ff6, :se]

  instance :ff7, CpxDatacx2Ff
  port [:ff7, :cpx_spc_data_cx2] => :ff7_cpx_spc_data_cx2
  port [:ff7, :cpx_spc_data_rdy_cx2] => :cpx_spc7_data_rdy_cx2
  port [:ff7, :so] => :ff7_so_1
  port :cpx_spc7_data_cx_l => [:ff7, :cpx_spc_data_cx_l]
  port :cpx_spc7_data_rdy_bufp4_cx => [:ff7, :cpx_spc_data_rdy_cx]
  port :rclk => [:ff7, :rclk]
  port :si_1 => [:ff7, :si]
  port :se_buf2_bottom => [:ff7, :se]

  instance :ff_io, IoCpxReqdataFf
  port [:ff_io, :io_cpx_data_ca2] => :ff_io_io_cpx_data_ca2
  port [:ff_io, :io_cpx_req_cq2] => :ff_io_io_cpx_req_cq2
  port [:ff_io, :scan_out] => :io_cpx_reqdata_ff_so_1
  port :io_cpx_data_ca => [:ff_io, :io_cpx_data_ca]
  port :io_cpx_req_cq => [:ff_io, :io_cpx_req_cq]
  port :rclk => [:ff_io, :rclk]
  port :ff_io_grant_so_1 => [:ff_io, :scan_in]
  port :se_buf3_top => [:ff_io, :se]

  instance :ff_io_grant, CpxIoGrantFf
  port [:ff_io_grant, :cpx_io_grant_cx2] => :ff_io_grant_cpx_io_grant_cx2
  port [:ff_io_grant, :so] => :ff_io_grant_so_1
  port :cpx_io_grant_cx => [:ff_io_grant, :cpx_io_grant_cx]
  port :rclk => [:ff_io_grant, :rclk]
  port :ff0_so_1 => [:ff_io_grant, :si]
  port :se_buf3_top => [:ff_io_grant, :se]

  instance :buf_fp_cpx_data, CpxDatabufCa
  port [:buf_fp_cpx_data, :sctag_cpx_data_buf_pa] => :buf_fp_cpx_data_sctag_cpx_data_buf_pa
  port :fp_cpx_data_buf1_ca => [:buf_fp_cpx_data, :sctag_cpx_data_pa]

  instance :buf2_fp_cpx_data, CpxDatabufCa2
  port [:buf2_fp_cpx_data, :sctag_cpx_data_buf_pa] => :buf2_fp_cpx_data_sctag_cpx_data_buf_pa
  port :fp_cpx_data_ca => [:buf2_fp_cpx_data, :sctag_cpx_data_pa]

  instance :buf_sctag0_cpx_data, CpxDatabufCa
  port [:buf_sctag0_cpx_data, :sctag_cpx_data_buf_pa] => :buf_sctag0_cpx_data_sctag_cpx_data_buf_pa
  port :sctag0_cpx_data_ca => [:buf_sctag0_cpx_data, :sctag_cpx_data_pa]

  instance :buf_sctag1_cpx_data, CpxDatabufCa
  port [:buf_sctag1_cpx_data, :sctag_cpx_data_buf_pa] => :buf_sctag1_cpx_data_sctag_cpx_data_buf_pa
  port :sctag1_cpx_data_ca => [:buf_sctag1_cpx_data, :sctag_cpx_data_pa]

  instance :buf_sctag2_cpx_data, CpxDatabufCa
  port [:buf_sctag2_cpx_data, :sctag_cpx_data_buf_pa] => :buf_sctag2_cpx_data_sctag_cpx_data_buf_pa
  port :sctag2_cpx_data_ca => [:buf_sctag2_cpx_data, :sctag_cpx_data_pa]

  instance :buf_sctag3_cpx_data, CpxDatabufCa
  port [:buf_sctag3_cpx_data, :sctag_cpx_data_buf_pa] => :buf_sctag3_cpx_data_sctag_cpx_data_buf_pa
  port :sctag3_cpx_data_ca => [:buf_sctag3_cpx_data, :sctag_cpx_data_pa]

  instance :buf1_io_cpx_data, CpxDatabufCa
  port [:buf1_io_cpx_data, :sctag_cpx_data_buf_pa] => :buf1_io_cpx_data_sctag_cpx_data_buf_pa
  port :io_cpx_data_ca2 => [:buf1_io_cpx_data, :sctag_cpx_data_pa]

  instance :buf1_io, CpxBufIo
  port [:buf1_io, :cpx_io_grant_bufio_ca] => :buf1_io_cpx_io_grant_bufio_ca
  port [:buf1_io, :io_cpx_req_bufio_cq_l] => :buf1_io_io_cpx_req_bufio_cq_l
  port :cpx_io_grant_ca => [:buf1_io, :cpx_io_grant_ca]
  port :io_cpx_req_bufpt_cq_l => [:buf1_io, :io_cpx_req_cq]

  behavior do
    cpx_scache1_grant_bufpm_ca <= pm1_cpx_scache_grant_bufpm_ca
    scache1_cpx_req_bufpm_cq <= pm1_scache_cpx_req_bufpm_cq
    cpx_scache2_grant_bufpm_ca <= pm2_cpx_scache_grant_bufpm_ca
    scache2_cpx_req_bufpm_cq <= pm2_scache_cpx_req_bufpm_cq
    pm1_even_arbcp0_cpxdp_grant_arbbf_ca_l <= p1_arbcp0_cpxdp_grant_bufp1_ca_l_1
    pm1_even_arbcp0_cpxdp_q0_hold_arbbf_ca <= p1_arbcp0_cpxdp_q0_hold_bufp1_ca_1
    pm1_even_arbcp0_cpxdp_qsel0_arbbf_ca_l <= p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_1
    pm1_even_arbcp0_cpxdp_qsel1_arbbf_ca <= p1_arbcp0_cpxdp_qsel1_bufp1_ca_1
    pm1_even_arbcp0_cpxdp_shift_arbbf_cx_l <= p1_arbcp0_cpxdp_shift_bufp1_cx_l_1
    pm1_even_arbcp2_cpxdp_grant_arbbf_ca_l <= p1_arbcp2_cpxdp_grant_bufp1_ca_l_1
    pm1_even_arbcp2_cpxdp_q0_hold_arbbf_ca <= p1_arbcp2_cpxdp_q0_hold_bufp1_ca_1
    pm1_even_arbcp2_cpxdp_qsel0_arbbf_ca_l <= p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_1
    pm1_even_arbcp2_cpxdp_qsel1_arbbf_ca <= p1_arbcp2_cpxdp_qsel1_bufp1_ca_1
    pm1_even_arbcp2_cpxdp_shift_arbbf_cx_l <= p1_arbcp2_cpxdp_shift_bufp1_cx_l_1
    pm1_even_arbcp4_cpxdp_grant_arbbf_ca_l <= p1_arbcp4_cpxdp_grant_bufp1_ca_l_1
    pm1_even_arbcp4_cpxdp_q0_hold_arbbf_ca <= p1_arbcp4_cpxdp_q0_hold_bufp1_ca_1
    pm1_even_arbcp4_cpxdp_qsel0_arbbf_ca_l <= p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_1
    pm1_even_arbcp4_cpxdp_qsel1_arbbf_ca <= p1_arbcp4_cpxdp_qsel1_bufp1_ca_1
    pm1_even_arbcp4_cpxdp_shift_arbbf_cx_l <= p1_arbcp4_cpxdp_shift_bufp1_cx_l_1
    pm1_even_arbcp6_cpxdp_grant_arbbf_ca_l <= p1_arbcp6_cpxdp_grant_bufp1_ca_l_1
    pm1_even_arbcp6_cpxdp_q0_hold_arbbf_ca <= p1_arbcp6_cpxdp_q0_hold_bufp1_ca_1
    pm1_even_arbcp6_cpxdp_qsel0_arbbf_ca_l <= p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_1
    pm1_even_arbcp6_cpxdp_qsel1_arbbf_ca <= p1_arbcp6_cpxdp_qsel1_bufp1_ca_1
    pm1_even_arbcp6_cpxdp_shift_arbbf_cx_l <= p1_arbcp6_cpxdp_shift_bufp1_cx_l_1
    pm2_even_arbcp0_cpxdp_grant_arbbf_ca_l <= p3_arbcp0_cpxdp_grant_bufp3_ca_l_2
    pm2_even_arbcp0_cpxdp_q0_hold_arbbf_ca <= p3_arbcp0_cpxdp_q0_hold_bufp3_ca_2
    pm2_even_arbcp0_cpxdp_qsel0_arbbf_ca_l <= p3_arbcp0_cpxdp_qsel0_bufp3_ca_l_2
    pm2_even_arbcp0_cpxdp_qsel1_arbbf_ca <= p3_arbcp0_cpxdp_qsel1_bufp3_ca_2
    pm2_even_arbcp0_cpxdp_shift_arbbf_cx_l <= p3_arbcp0_cpxdp_shift_bufp3_cx_l_2
    pm2_even_arbcp2_cpxdp_grant_arbbf_ca_l <= p3_arbcp2_cpxdp_grant_bufp3_ca_l_2
    pm2_even_arbcp2_cpxdp_q0_hold_arbbf_ca <= p3_arbcp2_cpxdp_q0_hold_bufp3_ca_2
    pm2_even_arbcp2_cpxdp_qsel0_arbbf_ca_l <= p3_arbcp2_cpxdp_qsel0_bufp3_ca_l_2
    pm2_even_arbcp2_cpxdp_qsel1_arbbf_ca <= p3_arbcp2_cpxdp_qsel1_bufp3_ca_2
    pm2_even_arbcp2_cpxdp_shift_arbbf_cx_l <= p3_arbcp2_cpxdp_shift_bufp3_cx_l_2
    pm2_even_arbcp4_cpxdp_grant_arbbf_ca_l <= p3_arbcp4_cpxdp_grant_bufp3_ca_l_2
    pm2_even_arbcp4_cpxdp_q0_hold_arbbf_ca <= p3_arbcp4_cpxdp_q0_hold_bufp3_ca_2
    pm2_even_arbcp4_cpxdp_qsel0_arbbf_ca_l <= p3_arbcp4_cpxdp_qsel0_bufp3_ca_l_2
    pm2_even_arbcp4_cpxdp_qsel1_arbbf_ca <= p3_arbcp4_cpxdp_qsel1_bufp3_ca_2
    pm2_even_arbcp4_cpxdp_shift_arbbf_cx_l <= p3_arbcp4_cpxdp_shift_bufp3_cx_l_2
    pm2_even_arbcp6_cpxdp_grant_arbbf_ca_l <= p3_arbcp6_cpxdp_grant_bufp3_ca_l_2
    pm2_even_arbcp6_cpxdp_q0_hold_arbbf_ca <= p3_arbcp6_cpxdp_q0_hold_bufp3_ca_2
    pm2_even_arbcp6_cpxdp_qsel0_arbbf_ca_l <= p3_arbcp6_cpxdp_qsel0_bufp3_ca_l_2
    pm2_even_arbcp6_cpxdp_qsel1_arbbf_ca <= p3_arbcp6_cpxdp_qsel1_bufp3_ca_2
    pm2_even_arbcp6_cpxdp_shift_arbbf_cx_l <= p3_arbcp6_cpxdp_shift_bufp3_cx_l_2
    pm1_odd_arbcp0_cpxdp_grant_arbbf_ca_l <= p1_arbcp1_cpxdp_grant_bufp1_ca_l_1
    pm1_odd_arbcp0_cpxdp_q0_hold_arbbf_ca <= p1_arbcp1_cpxdp_q0_hold_bufp1_ca_1
    pm1_odd_arbcp0_cpxdp_qsel0_arbbf_ca_l <= p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_1
    pm1_odd_arbcp0_cpxdp_qsel1_arbbf_ca <= p1_arbcp1_cpxdp_qsel1_bufp1_ca_1
    pm1_odd_arbcp0_cpxdp_shift_arbbf_cx_l <= p1_arbcp1_cpxdp_shift_bufp1_cx_l_1
    pm1_odd_arbcp2_cpxdp_grant_arbbf_ca_l <= p1_arbcp3_cpxdp_grant_bufp1_ca_l_1
    pm1_odd_arbcp2_cpxdp_q0_hold_arbbf_ca <= p1_arbcp3_cpxdp_q0_hold_bufp1_ca_1
    pm1_odd_arbcp2_cpxdp_qsel0_arbbf_ca_l <= p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_1
    pm1_odd_arbcp2_cpxdp_qsel1_arbbf_ca <= p1_arbcp3_cpxdp_qsel1_bufp1_ca_1
    pm1_odd_arbcp2_cpxdp_shift_arbbf_cx_l <= p1_arbcp3_cpxdp_shift_bufp1_cx_l_1
    pm1_odd_arbcp4_cpxdp_grant_arbbf_ca_l <= p1_arbcp5_cpxdp_grant_bufp1_ca_l_1
    pm1_odd_arbcp4_cpxdp_q0_hold_arbbf_ca <= p1_arbcp5_cpxdp_q0_hold_bufp1_ca_1
    pm1_odd_arbcp4_cpxdp_qsel0_arbbf_ca_l <= p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_1
    pm1_odd_arbcp4_cpxdp_qsel1_arbbf_ca <= p1_arbcp5_cpxdp_qsel1_bufp1_ca_1
    pm1_odd_arbcp4_cpxdp_shift_arbbf_cx_l <= p1_arbcp5_cpxdp_shift_bufp1_cx_l_1
    pm1_odd_arbcp6_cpxdp_grant_arbbf_ca_l <= p1_arbcp7_cpxdp_grant_bufp1_ca_l_1
    pm1_odd_arbcp6_cpxdp_q0_hold_arbbf_ca <= p1_arbcp7_cpxdp_q0_hold_bufp1_ca_1
    pm1_odd_arbcp6_cpxdp_qsel0_arbbf_ca_l <= p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_1
    pm1_odd_arbcp6_cpxdp_qsel1_arbbf_ca <= p1_arbcp7_cpxdp_qsel1_bufp1_ca_1
    pm1_odd_arbcp6_cpxdp_shift_arbbf_cx_l <= p1_arbcp7_cpxdp_shift_bufp1_cx_l_1
    pm2_odd_arbcp0_cpxdp_grant_arbbf_ca_l <= p3_arbcp1_cpxdp_grant_bufp3_ca_l_2
    pm2_odd_arbcp0_cpxdp_q0_hold_arbbf_ca <= p3_arbcp1_cpxdp_q0_hold_bufp3_ca_2
    pm2_odd_arbcp0_cpxdp_qsel0_arbbf_ca_l <= p3_arbcp1_cpxdp_qsel0_bufp3_ca_l_2
    pm2_odd_arbcp0_cpxdp_qsel1_arbbf_ca <= p3_arbcp1_cpxdp_qsel1_bufp3_ca_2
    pm2_odd_arbcp0_cpxdp_shift_arbbf_cx_l <= p3_arbcp1_cpxdp_shift_bufp3_cx_l_2
    pm2_odd_arbcp2_cpxdp_grant_arbbf_ca_l <= p3_arbcp3_cpxdp_grant_bufp3_ca_l_2
    pm2_odd_arbcp2_cpxdp_q0_hold_arbbf_ca <= p3_arbcp3_cpxdp_q0_hold_bufp3_ca_2
    pm2_odd_arbcp2_cpxdp_qsel0_arbbf_ca_l <= p3_arbcp3_cpxdp_qsel0_bufp3_ca_l_2
    pm2_odd_arbcp2_cpxdp_qsel1_arbbf_ca <= p3_arbcp3_cpxdp_qsel1_bufp3_ca_2
    pm2_odd_arbcp2_cpxdp_shift_arbbf_cx_l <= p3_arbcp3_cpxdp_shift_bufp3_cx_l_2
    pm2_odd_arbcp4_cpxdp_grant_arbbf_ca_l <= p3_arbcp5_cpxdp_grant_bufp3_ca_l_2
    pm2_odd_arbcp4_cpxdp_q0_hold_arbbf_ca <= p3_arbcp5_cpxdp_q0_hold_bufp3_ca_2
    pm2_odd_arbcp4_cpxdp_qsel0_arbbf_ca_l <= p3_arbcp5_cpxdp_qsel0_bufp3_ca_l_2
    pm2_odd_arbcp4_cpxdp_qsel1_arbbf_ca <= p3_arbcp5_cpxdp_qsel1_bufp3_ca_2
    pm2_odd_arbcp4_cpxdp_shift_arbbf_cx_l <= p3_arbcp5_cpxdp_shift_bufp3_cx_l_2
    pm2_odd_arbcp6_cpxdp_grant_arbbf_ca_l <= p3_arbcp7_cpxdp_grant_bufp3_ca_l_2
    pm2_odd_arbcp6_cpxdp_q0_hold_arbbf_ca <= p3_arbcp7_cpxdp_q0_hold_bufp3_ca_2
    pm2_odd_arbcp6_cpxdp_qsel0_arbbf_ca_l <= p3_arbcp7_cpxdp_qsel0_bufp3_ca_l_2
    pm2_odd_arbcp6_cpxdp_qsel1_arbbf_ca <= p3_arbcp7_cpxdp_qsel1_bufp3_ca_2
    pm2_odd_arbcp6_cpxdp_shift_arbbf_cx_l <= p3_arbcp7_cpxdp_shift_bufp3_cx_l_2
    scache0_cpx_req_bufpt_cq_l <= pt0_out0_l
    cpx_scache0_grant_cx <= pt0_cpx_src_grant_cx
    scache3_cpx_req_bufpt_cq_l <= pt3_out0_l
    cpx_scache3_grant_cx <= pt3_cpx_src_grant_cx
    scache1_cpx_req_bufpt_cq_l <= pt1_out0_l
    cpx_scache1_grant_cx <= pt1_cpx_src_grant_cx
    scache2_cpx_req_bufpt_cq_l <= pt2_out0_l
    cpx_scache2_grant_cx <= pt2_cpx_src_grant_cx
    fp_cpx_req_bufpt_cq_l <= fp_out0_l
    fp_in1 <= lit(0, width: 1)
    fp_cpx_src_grant_ca <= lit(0, width: 8)
    io_cpx_req_bufpt_cq_l <= io_out0_l
    cpx_io_grant_cx <= io_cpx_src_grant_cx
    io_in1 <= lit(0, width: 1)
    scache0_cpx_req_bufp0_cq <= p0_scache0_cpx_req_bufp0_cq
    cpx_scache0_grant_bufp0_ca <= p0_cpx_scache0_grant_bufp0_ca
    p0_even_arbcp0_cpxdp_grant_bufp1_ca_l <= p1_arbcp0_cpxdp_grant_bufp1_ca_l_0
    p0_even_arbcp0_cpxdp_q0_hold_bufp1_ca <= p1_arbcp0_cpxdp_q0_hold_bufp1_ca_0
    p0_even_arbcp0_cpxdp_qsel0_bufp1_ca_l <= p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_0
    p0_even_arbcp0_cpxdp_qsel1_bufp1_ca <= p1_arbcp0_cpxdp_qsel1_bufp1_ca_0
    p0_even_arbcp0_cpxdp_shift_bufp1_cx_l <= p1_arbcp0_cpxdp_shift_bufp1_cx_l_0
    p0_even_arbcp2_cpxdp_grant_bufp1_ca_l <= p1_arbcp2_cpxdp_grant_bufp1_ca_l_0
    p0_even_arbcp2_cpxdp_q0_hold_bufp1_ca <= p1_arbcp2_cpxdp_q0_hold_bufp1_ca_0
    p0_even_arbcp2_cpxdp_qsel0_bufp1_ca_l <= p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_0
    p0_even_arbcp2_cpxdp_qsel1_bufp1_ca <= p1_arbcp2_cpxdp_qsel1_bufp1_ca_0
    p0_even_arbcp2_cpxdp_shift_bufp1_cx_l <= p1_arbcp2_cpxdp_shift_bufp1_cx_l_0
    p0_even_arbcp4_cpxdp_grant_bufp1_ca_l <= p1_arbcp4_cpxdp_grant_bufp1_ca_l_0
    p0_even_arbcp4_cpxdp_q0_hold_bufp1_ca <= p1_arbcp4_cpxdp_q0_hold_bufp1_ca_0
    p0_even_arbcp4_cpxdp_qsel0_bufp1_ca_l <= p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_0
    p0_even_arbcp4_cpxdp_qsel1_bufp1_ca <= p1_arbcp4_cpxdp_qsel1_bufp1_ca_0
    p0_even_arbcp4_cpxdp_shift_bufp1_cx_l <= p1_arbcp4_cpxdp_shift_bufp1_cx_l_0
    p0_even_arbcp6_cpxdp_grant_bufp1_ca_l <= p1_arbcp6_cpxdp_grant_bufp1_ca_l_0
    p0_even_arbcp6_cpxdp_q0_hold_bufp1_ca <= p1_arbcp6_cpxdp_q0_hold_bufp1_ca_0
    p0_even_arbcp6_cpxdp_qsel0_bufp1_ca_l <= p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_0
    p0_even_arbcp6_cpxdp_qsel1_bufp1_ca <= p1_arbcp6_cpxdp_qsel1_bufp1_ca_0
    p0_even_arbcp6_cpxdp_shift_bufp1_cx_l <= p1_arbcp6_cpxdp_shift_bufp1_cx_l_0
    p0_odd_arbcp0_cpxdp_grant_bufp1_ca_l <= p1_arbcp1_cpxdp_grant_bufp1_ca_l_0
    p0_odd_arbcp0_cpxdp_q0_hold_bufp1_ca <= p1_arbcp1_cpxdp_q0_hold_bufp1_ca_0
    p0_odd_arbcp0_cpxdp_qsel0_bufp1_ca_l <= p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_0
    p0_odd_arbcp0_cpxdp_qsel1_bufp1_ca <= p1_arbcp1_cpxdp_qsel1_bufp1_ca_0
    p0_odd_arbcp0_cpxdp_shift_bufp1_cx_l <= p1_arbcp1_cpxdp_shift_bufp1_cx_l_0
    p0_odd_arbcp2_cpxdp_grant_bufp1_ca_l <= p1_arbcp3_cpxdp_grant_bufp1_ca_l_0
    p0_odd_arbcp2_cpxdp_q0_hold_bufp1_ca <= p1_arbcp3_cpxdp_q0_hold_bufp1_ca_0
    p0_odd_arbcp2_cpxdp_qsel0_bufp1_ca_l <= p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_0
    p0_odd_arbcp2_cpxdp_qsel1_bufp1_ca <= p1_arbcp3_cpxdp_qsel1_bufp1_ca_0
    p0_odd_arbcp2_cpxdp_shift_bufp1_cx_l <= p1_arbcp3_cpxdp_shift_bufp1_cx_l_0
    p0_odd_arbcp4_cpxdp_grant_bufp1_ca_l <= p1_arbcp5_cpxdp_grant_bufp1_ca_l_0
    p0_odd_arbcp4_cpxdp_q0_hold_bufp1_ca <= p1_arbcp5_cpxdp_q0_hold_bufp1_ca_0
    p0_odd_arbcp4_cpxdp_qsel0_bufp1_ca_l <= p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_0
    p0_odd_arbcp4_cpxdp_qsel1_bufp1_ca <= p1_arbcp5_cpxdp_qsel1_bufp1_ca_0
    p0_odd_arbcp4_cpxdp_shift_bufp1_cx_l <= p1_arbcp5_cpxdp_shift_bufp1_cx_l_0
    p0_odd_arbcp6_cpxdp_grant_bufp1_ca_l <= p1_arbcp7_cpxdp_grant_bufp1_ca_l_0
    p0_odd_arbcp6_cpxdp_q0_hold_bufp1_ca <= p1_arbcp7_cpxdp_q0_hold_bufp1_ca_0
    p0_odd_arbcp6_cpxdp_qsel0_bufp1_ca_l <= p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_0
    p0_odd_arbcp6_cpxdp_qsel1_bufp1_ca <= p1_arbcp7_cpxdp_qsel1_bufp1_ca_0
    p0_odd_arbcp6_cpxdp_shift_bufp1_cx_l <= p1_arbcp7_cpxdp_shift_bufp1_cx_l_0
    scache0_cpx_req_bufp1_cq <= p1_scache0_cpx_req_bufp1_cq
    cpx_scache0_grant_bufp1_ca_l <= p1_cpx_scache0_grant_bufp1_ca_l
    p1_arbcp0_cpxdp_grant_arbbf_ca_0 <= arbcp0_cpxdp_grant_arbbf_ca[0]
    p1_arbcp0_cpxdp_q0_hold_arbbf_ca_l_0 <= arbcp0_cpxdp_q0_hold_arbbf_ca_l[0]
    p1_arbcp0_cpxdp_qsel0_arbbf_ca_0 <= arbcp0_cpxdp_qsel0_arbbf_ca[0]
    p1_arbcp0_cpxdp_qsel1_arbbf_ca_l_0 <= arbcp0_cpxdp_qsel1_arbbf_ca_l[0]
    p1_arbcp0_cpxdp_shift_arbbf_cx_0 <= arbcp0_cpxdp_shift_arbbf_cx[0]
    p1_arbcp1_cpxdp_grant_arbbf_ca_0 <= arbcp1_cpxdp_grant_arbbf_ca[0]
    p1_arbcp1_cpxdp_q0_hold_arbbf_ca_l_0 <= arbcp1_cpxdp_q0_hold_arbbf_ca_l[0]
    p1_arbcp1_cpxdp_qsel0_arbbf_ca_0 <= arbcp1_cpxdp_qsel0_arbbf_ca[0]
    p1_arbcp1_cpxdp_qsel1_arbbf_ca_l_0 <= arbcp1_cpxdp_qsel1_arbbf_ca_l[0]
    p1_arbcp1_cpxdp_shift_arbbf_cx_0 <= arbcp1_cpxdp_shift_arbbf_cx[0]
    p1_arbcp2_cpxdp_grant_arbbf_ca_0 <= arbcp2_cpxdp_grant_arbbf_ca[0]
    p1_arbcp2_cpxdp_q0_hold_arbbf_ca_l_0 <= arbcp2_cpxdp_q0_hold_arbbf_ca_l[0]
    p1_arbcp2_cpxdp_qsel0_arbbf_ca_0 <= arbcp2_cpxdp_qsel0_arbbf_ca[0]
    p1_arbcp2_cpxdp_qsel1_arbbf_ca_l_0 <= arbcp2_cpxdp_qsel1_arbbf_ca_l[0]
    p1_arbcp2_cpxdp_shift_arbbf_cx_0 <= arbcp2_cpxdp_shift_arbbf_cx[0]
    p1_arbcp3_cpxdp_grant_arbbf_ca_0 <= arbcp3_cpxdp_grant_arbbf_ca[0]
    p1_arbcp3_cpxdp_q0_hold_arbbf_ca_l_0 <= arbcp3_cpxdp_q0_hold_arbbf_ca_l[0]
    p1_arbcp3_cpxdp_qsel0_arbbf_ca_0 <= arbcp3_cpxdp_qsel0_arbbf_ca[0]
    p1_arbcp3_cpxdp_qsel1_arbbf_ca_l_0 <= arbcp3_cpxdp_qsel1_arbbf_ca_l[0]
    p1_arbcp3_cpxdp_shift_arbbf_cx_0 <= arbcp3_cpxdp_shift_arbbf_cx[0]
    p1_arbcp4_cpxdp_grant_arbbf_ca_0 <= arbcp4_cpxdp_grant_arbbf_ca[0]
    p1_arbcp4_cpxdp_q0_hold_arbbf_ca_l_0 <= arbcp4_cpxdp_q0_hold_arbbf_ca_l[0]
    p1_arbcp4_cpxdp_qsel0_arbbf_ca_0 <= arbcp4_cpxdp_qsel0_arbbf_ca[0]
    p1_arbcp4_cpxdp_qsel1_arbbf_ca_l_0 <= arbcp4_cpxdp_qsel1_arbbf_ca_l[0]
    p1_arbcp4_cpxdp_shift_arbbf_cx_0 <= arbcp4_cpxdp_shift_arbbf_cx[0]
    p1_arbcp5_cpxdp_grant_arbbf_ca_0 <= arbcp5_cpxdp_grant_arbbf_ca[0]
    p1_arbcp5_cpxdp_q0_hold_arbbf_ca_l_0 <= arbcp5_cpxdp_q0_hold_arbbf_ca_l[0]
    p1_arbcp5_cpxdp_qsel0_arbbf_ca_0 <= arbcp5_cpxdp_qsel0_arbbf_ca[0]
    p1_arbcp5_cpxdp_qsel1_arbbf_ca_l_0 <= arbcp5_cpxdp_qsel1_arbbf_ca_l[0]
    p1_arbcp5_cpxdp_shift_arbbf_cx_0 <= arbcp5_cpxdp_shift_arbbf_cx[0]
    p1_arbcp6_cpxdp_grant_arbbf_ca_0 <= arbcp6_cpxdp_grant_arbbf_ca[0]
    p1_arbcp6_cpxdp_q0_hold_arbbf_ca_l_0 <= arbcp6_cpxdp_q0_hold_arbbf_ca_l[0]
    p1_arbcp6_cpxdp_qsel0_arbbf_ca_0 <= arbcp6_cpxdp_qsel0_arbbf_ca[0]
    p1_arbcp6_cpxdp_qsel1_arbbf_ca_l_0 <= arbcp6_cpxdp_qsel1_arbbf_ca_l[0]
    p1_arbcp6_cpxdp_shift_arbbf_cx_0 <= arbcp6_cpxdp_shift_arbbf_cx[0]
    p1_arbcp7_cpxdp_grant_arbbf_ca_0 <= arbcp7_cpxdp_grant_arbbf_ca[0]
    p1_arbcp7_cpxdp_q0_hold_arbbf_ca_l_0 <= arbcp7_cpxdp_q0_hold_arbbf_ca_l[0]
    p1_arbcp7_cpxdp_qsel0_arbbf_ca_0 <= arbcp7_cpxdp_qsel0_arbbf_ca[0]
    p1_arbcp7_cpxdp_qsel1_arbbf_ca_l_0 <= arbcp7_cpxdp_qsel1_arbbf_ca_l[0]
    p1_arbcp7_cpxdp_shift_arbbf_cx_0 <= arbcp7_cpxdp_shift_arbbf_cx[0]
    p1_arbcp0_cpxdp_grant_arbbf_ca_1 <= arbcp0_cpxdp_grant_arbbf_ca[1]
    p1_arbcp0_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp0_cpxdp_q0_hold_arbbf_ca_l[1]
    p1_arbcp0_cpxdp_qsel0_arbbf_ca_1 <= arbcp0_cpxdp_qsel0_arbbf_ca[1]
    p1_arbcp0_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp0_cpxdp_qsel1_arbbf_ca_l[1]
    p1_arbcp0_cpxdp_shift_arbbf_cx_1 <= arbcp0_cpxdp_shift_arbbf_cx[1]
    p1_arbcp1_cpxdp_grant_arbbf_ca_1 <= arbcp1_cpxdp_grant_arbbf_ca[1]
    p1_arbcp1_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp1_cpxdp_q0_hold_arbbf_ca_l[1]
    p1_arbcp1_cpxdp_qsel0_arbbf_ca_1 <= arbcp1_cpxdp_qsel0_arbbf_ca[1]
    p1_arbcp1_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp1_cpxdp_qsel1_arbbf_ca_l[1]
    p1_arbcp1_cpxdp_shift_arbbf_cx_1 <= arbcp1_cpxdp_shift_arbbf_cx[1]
    p1_arbcp2_cpxdp_grant_arbbf_ca_1 <= arbcp2_cpxdp_grant_arbbf_ca[1]
    p1_arbcp2_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp2_cpxdp_q0_hold_arbbf_ca_l[1]
    p1_arbcp2_cpxdp_qsel0_arbbf_ca_1 <= arbcp2_cpxdp_qsel0_arbbf_ca[1]
    p1_arbcp2_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp2_cpxdp_qsel1_arbbf_ca_l[1]
    p1_arbcp2_cpxdp_shift_arbbf_cx_1 <= arbcp2_cpxdp_shift_arbbf_cx[1]
    p1_arbcp3_cpxdp_grant_arbbf_ca_1 <= arbcp3_cpxdp_grant_arbbf_ca[1]
    p1_arbcp3_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp3_cpxdp_q0_hold_arbbf_ca_l[1]
    p1_arbcp3_cpxdp_qsel0_arbbf_ca_1 <= arbcp3_cpxdp_qsel0_arbbf_ca[1]
    p1_arbcp3_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp3_cpxdp_qsel1_arbbf_ca_l[1]
    p1_arbcp3_cpxdp_shift_arbbf_cx_1 <= arbcp3_cpxdp_shift_arbbf_cx[1]
    p1_arbcp4_cpxdp_grant_arbbf_ca_1 <= arbcp4_cpxdp_grant_arbbf_ca[1]
    p1_arbcp4_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp4_cpxdp_q0_hold_arbbf_ca_l[1]
    p1_arbcp4_cpxdp_qsel0_arbbf_ca_1 <= arbcp4_cpxdp_qsel0_arbbf_ca[1]
    p1_arbcp4_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp4_cpxdp_qsel1_arbbf_ca_l[1]
    p1_arbcp4_cpxdp_shift_arbbf_cx_1 <= arbcp4_cpxdp_shift_arbbf_cx[1]
    p1_arbcp5_cpxdp_grant_arbbf_ca_1 <= arbcp5_cpxdp_grant_arbbf_ca[1]
    p1_arbcp5_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp5_cpxdp_q0_hold_arbbf_ca_l[1]
    p1_arbcp5_cpxdp_qsel0_arbbf_ca_1 <= arbcp5_cpxdp_qsel0_arbbf_ca[1]
    p1_arbcp5_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp5_cpxdp_qsel1_arbbf_ca_l[1]
    p1_arbcp5_cpxdp_shift_arbbf_cx_1 <= arbcp5_cpxdp_shift_arbbf_cx[1]
    p1_arbcp6_cpxdp_grant_arbbf_ca_1 <= arbcp6_cpxdp_grant_arbbf_ca[1]
    p1_arbcp6_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp6_cpxdp_q0_hold_arbbf_ca_l[1]
    p1_arbcp6_cpxdp_qsel0_arbbf_ca_1 <= arbcp6_cpxdp_qsel0_arbbf_ca[1]
    p1_arbcp6_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp6_cpxdp_qsel1_arbbf_ca_l[1]
    p1_arbcp6_cpxdp_shift_arbbf_cx_1 <= arbcp6_cpxdp_shift_arbbf_cx[1]
    p1_arbcp7_cpxdp_grant_arbbf_ca_1 <= arbcp7_cpxdp_grant_arbbf_ca[1]
    p1_arbcp7_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp7_cpxdp_q0_hold_arbbf_ca_l[1]
    p1_arbcp7_cpxdp_qsel0_arbbf_ca_1 <= arbcp7_cpxdp_qsel0_arbbf_ca[1]
    p1_arbcp7_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp7_cpxdp_qsel1_arbbf_ca_l[1]
    p1_arbcp7_cpxdp_shift_arbbf_cx_1 <= arbcp7_cpxdp_shift_arbbf_cx[1]
    fp_cpx_req_bufp0_cq <= fpbuf_p0_fp_cpx_req_bufp0_cq
    fp_cpx_req_bufp1_cq <= fpbuf_p1_fp_cpx_req_bufp1_cq
    fpbuf_p1_arbcp0_cpxdp_grant_arbbf_ca_1 <= arbcp0_cpxdp_grant_arbbf_ca[3]
    fpbuf_p1_arbcp0_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp0_cpxdp_q0_hold_arbbf_ca_l[3]
    fpbuf_p1_arbcp0_cpxdp_qsel0_arbbf_ca_1 <= arbcp0_cpxdp_qsel0_arbbf_ca[3]
    fpbuf_p1_arbcp0_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp0_cpxdp_qsel1_arbbf_ca_l[3]
    fpbuf_p1_arbcp0_cpxdp_shift_arbbf_cx_1 <= arbcp0_cpxdp_shift_arbbf_cx[3]
    fpbuf_p1_arbcp1_cpxdp_grant_arbbf_ca_1 <= arbcp1_cpxdp_grant_arbbf_ca[3]
    fpbuf_p1_arbcp1_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp1_cpxdp_q0_hold_arbbf_ca_l[3]
    fpbuf_p1_arbcp1_cpxdp_qsel0_arbbf_ca_1 <= arbcp1_cpxdp_qsel0_arbbf_ca[3]
    fpbuf_p1_arbcp1_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp1_cpxdp_qsel1_arbbf_ca_l[3]
    fpbuf_p1_arbcp1_cpxdp_shift_arbbf_cx_1 <= arbcp1_cpxdp_shift_arbbf_cx[3]
    fpbuf_p1_arbcp2_cpxdp_grant_arbbf_ca_1 <= arbcp2_cpxdp_grant_arbbf_ca[3]
    fpbuf_p1_arbcp2_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp2_cpxdp_q0_hold_arbbf_ca_l[3]
    fpbuf_p1_arbcp2_cpxdp_qsel0_arbbf_ca_1 <= arbcp2_cpxdp_qsel0_arbbf_ca[3]
    fpbuf_p1_arbcp2_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp2_cpxdp_qsel1_arbbf_ca_l[3]
    fpbuf_p1_arbcp2_cpxdp_shift_arbbf_cx_1 <= arbcp2_cpxdp_shift_arbbf_cx[3]
    fpbuf_p1_arbcp3_cpxdp_grant_arbbf_ca_1 <= arbcp3_cpxdp_grant_arbbf_ca[3]
    fpbuf_p1_arbcp3_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp3_cpxdp_q0_hold_arbbf_ca_l[3]
    fpbuf_p1_arbcp3_cpxdp_qsel0_arbbf_ca_1 <= arbcp3_cpxdp_qsel0_arbbf_ca[3]
    fpbuf_p1_arbcp3_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp3_cpxdp_qsel1_arbbf_ca_l[3]
    fpbuf_p1_arbcp3_cpxdp_shift_arbbf_cx_1 <= arbcp3_cpxdp_shift_arbbf_cx[3]
    fpbuf_p1_arbcp4_cpxdp_grant_arbbf_ca_1 <= arbcp4_cpxdp_grant_arbbf_ca[3]
    fpbuf_p1_arbcp4_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp4_cpxdp_q0_hold_arbbf_ca_l[3]
    fpbuf_p1_arbcp4_cpxdp_qsel0_arbbf_ca_1 <= arbcp4_cpxdp_qsel0_arbbf_ca[3]
    fpbuf_p1_arbcp4_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp4_cpxdp_qsel1_arbbf_ca_l[3]
    fpbuf_p1_arbcp4_cpxdp_shift_arbbf_cx_1 <= arbcp4_cpxdp_shift_arbbf_cx[3]
    fpbuf_p1_arbcp5_cpxdp_grant_arbbf_ca_1 <= arbcp5_cpxdp_grant_arbbf_ca[3]
    fpbuf_p1_arbcp5_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp5_cpxdp_q0_hold_arbbf_ca_l[3]
    fpbuf_p1_arbcp5_cpxdp_qsel0_arbbf_ca_1 <= arbcp5_cpxdp_qsel0_arbbf_ca[3]
    fpbuf_p1_arbcp5_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp5_cpxdp_qsel1_arbbf_ca_l[3]
    fpbuf_p1_arbcp5_cpxdp_shift_arbbf_cx_1 <= arbcp5_cpxdp_shift_arbbf_cx[3]
    fpbuf_p1_arbcp6_cpxdp_grant_arbbf_ca_1 <= arbcp6_cpxdp_grant_arbbf_ca[3]
    fpbuf_p1_arbcp6_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp6_cpxdp_q0_hold_arbbf_ca_l[3]
    fpbuf_p1_arbcp6_cpxdp_qsel0_arbbf_ca_1 <= arbcp6_cpxdp_qsel0_arbbf_ca[3]
    fpbuf_p1_arbcp6_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp6_cpxdp_qsel1_arbbf_ca_l[3]
    fpbuf_p1_arbcp6_cpxdp_shift_arbbf_cx_1 <= arbcp6_cpxdp_shift_arbbf_cx[3]
    fpbuf_p1_arbcp7_cpxdp_grant_arbbf_ca_1 <= arbcp7_cpxdp_grant_arbbf_ca[3]
    fpbuf_p1_arbcp7_cpxdp_q0_hold_arbbf_ca_l_1 <= arbcp7_cpxdp_q0_hold_arbbf_ca_l[3]
    fpbuf_p1_arbcp7_cpxdp_qsel0_arbbf_ca_1 <= arbcp7_cpxdp_qsel0_arbbf_ca[3]
    fpbuf_p1_arbcp7_cpxdp_qsel1_arbbf_ca_l_1 <= arbcp7_cpxdp_qsel1_arbbf_ca_l[3]
    fpbuf_p1_arbcp7_cpxdp_shift_arbbf_cx_1 <= arbcp7_cpxdp_shift_arbbf_cx[3]
    pdl_even_arbcp0_cpxdp_grant_bufp1_ca_l <= p3_arbcp0_cpxdp_grant_bufp3_ca_l_5
    pdl_even_arbcp0_cpxdp_q0_hold_bufp1_ca <= p3_arbcp0_cpxdp_q0_hold_bufp3_ca_5
    pdl_even_arbcp0_cpxdp_qsel0_bufp1_ca_l <= p3_arbcp0_cpxdp_qsel0_bufp3_ca_l_5
    pdl_even_arbcp0_cpxdp_qsel1_bufp1_ca <= p3_arbcp0_cpxdp_qsel1_bufp3_ca_5
    pdl_even_arbcp0_cpxdp_shift_bufp1_cx_l <= p3_arbcp0_cpxdp_shift_bufp3_cx_l_5
    pdl_even_arbcp2_cpxdp_grant_bufp1_ca_l <= p3_arbcp2_cpxdp_grant_bufp3_ca_l_5
    pdl_even_arbcp2_cpxdp_q0_hold_bufp1_ca <= p3_arbcp2_cpxdp_q0_hold_bufp3_ca_5
    pdl_even_arbcp2_cpxdp_qsel0_bufp1_ca_l <= p3_arbcp2_cpxdp_qsel0_bufp3_ca_l_5
    pdl_even_arbcp2_cpxdp_qsel1_bufp1_ca <= p3_arbcp2_cpxdp_qsel1_bufp3_ca_5
    pdl_even_arbcp2_cpxdp_shift_bufp1_cx_l <= p3_arbcp2_cpxdp_shift_bufp3_cx_l_5
    pdl_even_arbcp4_cpxdp_grant_bufp1_ca_l <= p3_arbcp4_cpxdp_grant_bufp3_ca_l_5
    pdl_even_arbcp4_cpxdp_q0_hold_bufp1_ca <= p3_arbcp4_cpxdp_q0_hold_bufp3_ca_5
    pdl_even_arbcp4_cpxdp_qsel0_bufp1_ca_l <= p3_arbcp4_cpxdp_qsel0_bufp3_ca_l_5
    pdl_even_arbcp4_cpxdp_qsel1_bufp1_ca <= p3_arbcp4_cpxdp_qsel1_bufp3_ca_5
    pdl_even_arbcp4_cpxdp_shift_bufp1_cx_l <= p3_arbcp4_cpxdp_shift_bufp3_cx_l_5
    pdl_even_arbcp6_cpxdp_grant_bufp1_ca_l <= p3_arbcp6_cpxdp_grant_bufp3_ca_l_5
    pdl_even_arbcp6_cpxdp_q0_hold_bufp1_ca <= p3_arbcp6_cpxdp_q0_hold_bufp3_ca_5
    pdl_even_arbcp6_cpxdp_qsel0_bufp1_ca_l <= p3_arbcp6_cpxdp_qsel0_bufp3_ca_l_5
    pdl_even_arbcp6_cpxdp_qsel1_bufp1_ca <= p3_arbcp6_cpxdp_qsel1_bufp3_ca_5
    pdl_even_arbcp6_cpxdp_shift_bufp1_cx_l <= p3_arbcp6_cpxdp_shift_bufp3_cx_l_5
    pdl_odd_arbcp0_cpxdp_grant_bufp1_ca_l <= p3_arbcp1_cpxdp_grant_bufp3_ca_l_5
    pdl_odd_arbcp0_cpxdp_q0_hold_bufp1_ca <= p3_arbcp1_cpxdp_q0_hold_bufp3_ca_5
    pdl_odd_arbcp0_cpxdp_qsel0_bufp1_ca_l <= p3_arbcp1_cpxdp_qsel0_bufp3_ca_l_5
    pdl_odd_arbcp0_cpxdp_qsel1_bufp1_ca <= p3_arbcp1_cpxdp_qsel1_bufp3_ca_5
    pdl_odd_arbcp0_cpxdp_shift_bufp1_cx_l <= p3_arbcp1_cpxdp_shift_bufp3_cx_l_5
    pdl_odd_arbcp2_cpxdp_grant_bufp1_ca_l <= p3_arbcp3_cpxdp_grant_bufp3_ca_l_5
    pdl_odd_arbcp2_cpxdp_q0_hold_bufp1_ca <= p3_arbcp3_cpxdp_q0_hold_bufp3_ca_5
    pdl_odd_arbcp2_cpxdp_qsel0_bufp1_ca_l <= p3_arbcp3_cpxdp_qsel0_bufp3_ca_l_5
    pdl_odd_arbcp2_cpxdp_qsel1_bufp1_ca <= p3_arbcp3_cpxdp_qsel1_bufp3_ca_5
    pdl_odd_arbcp2_cpxdp_shift_bufp1_cx_l <= p3_arbcp3_cpxdp_shift_bufp3_cx_l_5
    pdl_odd_arbcp4_cpxdp_grant_bufp1_ca_l <= p3_arbcp5_cpxdp_grant_bufp3_ca_l_5
    pdl_odd_arbcp4_cpxdp_q0_hold_bufp1_ca <= p3_arbcp5_cpxdp_q0_hold_bufp3_ca_5
    pdl_odd_arbcp4_cpxdp_qsel0_bufp1_ca_l <= p3_arbcp5_cpxdp_qsel0_bufp3_ca_l_5
    pdl_odd_arbcp4_cpxdp_qsel1_bufp1_ca <= p3_arbcp5_cpxdp_qsel1_bufp3_ca_5
    pdl_odd_arbcp4_cpxdp_shift_bufp1_cx_l <= p3_arbcp5_cpxdp_shift_bufp3_cx_l_5
    pdl_odd_arbcp6_cpxdp_grant_bufp1_ca_l <= p3_arbcp7_cpxdp_grant_bufp3_ca_l_5
    pdl_odd_arbcp6_cpxdp_q0_hold_bufp1_ca <= p3_arbcp7_cpxdp_q0_hold_bufp3_ca_5
    pdl_odd_arbcp6_cpxdp_qsel0_bufp1_ca_l <= p3_arbcp7_cpxdp_qsel0_bufp3_ca_l_5
    pdl_odd_arbcp6_cpxdp_qsel1_bufp1_ca <= p3_arbcp7_cpxdp_qsel1_bufp3_ca_5
    pdl_odd_arbcp6_cpxdp_shift_bufp1_cx_l <= p3_arbcp7_cpxdp_shift_bufp3_cx_l_5
    scache3_cpx_req_bufp3_cq <= p3_scache3_cpx_req_bufp3_cq
    io_cpx_req_bufp3_cq <= p3_io_cpx_req_bufp3_cq
    cpx_scache3_grant_bufp3_ca_l <= p3_cpx_scache3_grant_bufp3_ca_l
    p3_arbcp0_cpxdp_grant_arbbf_ca_5 <= arbcp0_cpxdp_grant_arbbf_ca[5]
    p3_arbcp0_cpxdp_q0_hold_arbbf_ca_l_5 <= arbcp0_cpxdp_q0_hold_arbbf_ca_l[5]
    p3_arbcp0_cpxdp_qsel0_arbbf_ca_5 <= arbcp0_cpxdp_qsel0_arbbf_ca[5]
    p3_arbcp0_cpxdp_qsel1_arbbf_ca_l_5 <= arbcp0_cpxdp_qsel1_arbbf_ca_l[5]
    p3_arbcp0_cpxdp_shift_arbbf_cx_5 <= arbcp0_cpxdp_shift_arbbf_cx[5]
    p3_arbcp1_cpxdp_grant_arbbf_ca_5 <= arbcp1_cpxdp_grant_arbbf_ca[5]
    p3_arbcp1_cpxdp_q0_hold_arbbf_ca_l_5 <= arbcp1_cpxdp_q0_hold_arbbf_ca_l[5]
    p3_arbcp1_cpxdp_qsel0_arbbf_ca_5 <= arbcp1_cpxdp_qsel0_arbbf_ca[5]
    p3_arbcp1_cpxdp_qsel1_arbbf_ca_l_5 <= arbcp1_cpxdp_qsel1_arbbf_ca_l[5]
    p3_arbcp1_cpxdp_shift_arbbf_cx_5 <= arbcp1_cpxdp_shift_arbbf_cx[5]
    p3_arbcp2_cpxdp_grant_arbbf_ca_5 <= arbcp2_cpxdp_grant_arbbf_ca[5]
    p3_arbcp2_cpxdp_q0_hold_arbbf_ca_l_5 <= arbcp2_cpxdp_q0_hold_arbbf_ca_l[5]
    p3_arbcp2_cpxdp_qsel0_arbbf_ca_5 <= arbcp2_cpxdp_qsel0_arbbf_ca[5]
    p3_arbcp2_cpxdp_qsel1_arbbf_ca_l_5 <= arbcp2_cpxdp_qsel1_arbbf_ca_l[5]
    p3_arbcp2_cpxdp_shift_arbbf_cx_5 <= arbcp2_cpxdp_shift_arbbf_cx[5]
    p3_arbcp3_cpxdp_grant_arbbf_ca_5 <= arbcp3_cpxdp_grant_arbbf_ca[5]
    p3_arbcp3_cpxdp_q0_hold_arbbf_ca_l_5 <= arbcp3_cpxdp_q0_hold_arbbf_ca_l[5]
    p3_arbcp3_cpxdp_qsel0_arbbf_ca_5 <= arbcp3_cpxdp_qsel0_arbbf_ca[5]
    p3_arbcp3_cpxdp_qsel1_arbbf_ca_l_5 <= arbcp3_cpxdp_qsel1_arbbf_ca_l[5]
    p3_arbcp3_cpxdp_shift_arbbf_cx_5 <= arbcp3_cpxdp_shift_arbbf_cx[5]
    p3_arbcp4_cpxdp_grant_arbbf_ca_5 <= arbcp4_cpxdp_grant_arbbf_ca[5]
    p3_arbcp4_cpxdp_q0_hold_arbbf_ca_l_5 <= arbcp4_cpxdp_q0_hold_arbbf_ca_l[5]
    p3_arbcp4_cpxdp_qsel0_arbbf_ca_5 <= arbcp4_cpxdp_qsel0_arbbf_ca[5]
    p3_arbcp4_cpxdp_qsel1_arbbf_ca_l_5 <= arbcp4_cpxdp_qsel1_arbbf_ca_l[5]
    p3_arbcp4_cpxdp_shift_arbbf_cx_5 <= arbcp4_cpxdp_shift_arbbf_cx[5]
    p3_arbcp5_cpxdp_grant_arbbf_ca_5 <= arbcp5_cpxdp_grant_arbbf_ca[5]
    p3_arbcp5_cpxdp_q0_hold_arbbf_ca_l_5 <= arbcp5_cpxdp_q0_hold_arbbf_ca_l[5]
    p3_arbcp5_cpxdp_qsel0_arbbf_ca_5 <= arbcp5_cpxdp_qsel0_arbbf_ca[5]
    p3_arbcp5_cpxdp_qsel1_arbbf_ca_l_5 <= arbcp5_cpxdp_qsel1_arbbf_ca_l[5]
    p3_arbcp5_cpxdp_shift_arbbf_cx_5 <= arbcp5_cpxdp_shift_arbbf_cx[5]
    p3_arbcp6_cpxdp_grant_arbbf_ca_5 <= arbcp6_cpxdp_grant_arbbf_ca[5]
    p3_arbcp6_cpxdp_q0_hold_arbbf_ca_l_5 <= arbcp6_cpxdp_q0_hold_arbbf_ca_l[5]
    p3_arbcp6_cpxdp_qsel0_arbbf_ca_5 <= arbcp6_cpxdp_qsel0_arbbf_ca[5]
    p3_arbcp6_cpxdp_qsel1_arbbf_ca_l_5 <= arbcp6_cpxdp_qsel1_arbbf_ca_l[5]
    p3_arbcp6_cpxdp_shift_arbbf_cx_5 <= arbcp6_cpxdp_shift_arbbf_cx[5]
    p3_arbcp7_cpxdp_grant_arbbf_ca_5 <= arbcp7_cpxdp_grant_arbbf_ca[5]
    p3_arbcp7_cpxdp_q0_hold_arbbf_ca_l_5 <= arbcp7_cpxdp_q0_hold_arbbf_ca_l[5]
    p3_arbcp7_cpxdp_qsel0_arbbf_ca_5 <= arbcp7_cpxdp_qsel0_arbbf_ca[5]
    p3_arbcp7_cpxdp_qsel1_arbbf_ca_l_5 <= arbcp7_cpxdp_qsel1_arbbf_ca_l[5]
    p3_arbcp7_cpxdp_shift_arbbf_cx_5 <= arbcp7_cpxdp_shift_arbbf_cx[5]
    p3_arbcp0_cpxdp_grant_arbbf_ca_2 <= arbcp0_cpxdp_grant_arbbf_ca[2]
    p3_arbcp0_cpxdp_q0_hold_arbbf_ca_l_2 <= arbcp0_cpxdp_q0_hold_arbbf_ca_l[2]
    p3_arbcp0_cpxdp_qsel0_arbbf_ca_2 <= arbcp0_cpxdp_qsel0_arbbf_ca[2]
    p3_arbcp0_cpxdp_qsel1_arbbf_ca_l_2 <= arbcp0_cpxdp_qsel1_arbbf_ca_l[2]
    p3_arbcp0_cpxdp_shift_arbbf_cx_2 <= arbcp0_cpxdp_shift_arbbf_cx[2]
    p3_arbcp1_cpxdp_grant_arbbf_ca_2 <= arbcp1_cpxdp_grant_arbbf_ca[2]
    p3_arbcp1_cpxdp_q0_hold_arbbf_ca_l_2 <= arbcp1_cpxdp_q0_hold_arbbf_ca_l[2]
    p3_arbcp1_cpxdp_qsel0_arbbf_ca_2 <= arbcp1_cpxdp_qsel0_arbbf_ca[2]
    p3_arbcp1_cpxdp_qsel1_arbbf_ca_l_2 <= arbcp1_cpxdp_qsel1_arbbf_ca_l[2]
    p3_arbcp1_cpxdp_shift_arbbf_cx_2 <= arbcp1_cpxdp_shift_arbbf_cx[2]
    p3_arbcp2_cpxdp_grant_arbbf_ca_2 <= arbcp2_cpxdp_grant_arbbf_ca[2]
    p3_arbcp2_cpxdp_q0_hold_arbbf_ca_l_2 <= arbcp2_cpxdp_q0_hold_arbbf_ca_l[2]
    p3_arbcp2_cpxdp_qsel0_arbbf_ca_2 <= arbcp2_cpxdp_qsel0_arbbf_ca[2]
    p3_arbcp2_cpxdp_qsel1_arbbf_ca_l_2 <= arbcp2_cpxdp_qsel1_arbbf_ca_l[2]
    p3_arbcp2_cpxdp_shift_arbbf_cx_2 <= arbcp2_cpxdp_shift_arbbf_cx[2]
    p3_arbcp3_cpxdp_grant_arbbf_ca_2 <= arbcp3_cpxdp_grant_arbbf_ca[2]
    p3_arbcp3_cpxdp_q0_hold_arbbf_ca_l_2 <= arbcp3_cpxdp_q0_hold_arbbf_ca_l[2]
    p3_arbcp3_cpxdp_qsel0_arbbf_ca_2 <= arbcp3_cpxdp_qsel0_arbbf_ca[2]
    p3_arbcp3_cpxdp_qsel1_arbbf_ca_l_2 <= arbcp3_cpxdp_qsel1_arbbf_ca_l[2]
    p3_arbcp3_cpxdp_shift_arbbf_cx_2 <= arbcp3_cpxdp_shift_arbbf_cx[2]
    p3_arbcp4_cpxdp_grant_arbbf_ca_2 <= arbcp4_cpxdp_grant_arbbf_ca[2]
    p3_arbcp4_cpxdp_q0_hold_arbbf_ca_l_2 <= arbcp4_cpxdp_q0_hold_arbbf_ca_l[2]
    p3_arbcp4_cpxdp_qsel0_arbbf_ca_2 <= arbcp4_cpxdp_qsel0_arbbf_ca[2]
    p3_arbcp4_cpxdp_qsel1_arbbf_ca_l_2 <= arbcp4_cpxdp_qsel1_arbbf_ca_l[2]
    p3_arbcp4_cpxdp_shift_arbbf_cx_2 <= arbcp4_cpxdp_shift_arbbf_cx[2]
    p3_arbcp5_cpxdp_grant_arbbf_ca_2 <= arbcp5_cpxdp_grant_arbbf_ca[2]
    p3_arbcp5_cpxdp_q0_hold_arbbf_ca_l_2 <= arbcp5_cpxdp_q0_hold_arbbf_ca_l[2]
    p3_arbcp5_cpxdp_qsel0_arbbf_ca_2 <= arbcp5_cpxdp_qsel0_arbbf_ca[2]
    p3_arbcp5_cpxdp_qsel1_arbbf_ca_l_2 <= arbcp5_cpxdp_qsel1_arbbf_ca_l[2]
    p3_arbcp5_cpxdp_shift_arbbf_cx_2 <= arbcp5_cpxdp_shift_arbbf_cx[2]
    p3_arbcp6_cpxdp_grant_arbbf_ca_2 <= arbcp6_cpxdp_grant_arbbf_ca[2]
    p3_arbcp6_cpxdp_q0_hold_arbbf_ca_l_2 <= arbcp6_cpxdp_q0_hold_arbbf_ca_l[2]
    p3_arbcp6_cpxdp_qsel0_arbbf_ca_2 <= arbcp6_cpxdp_qsel0_arbbf_ca[2]
    p3_arbcp6_cpxdp_qsel1_arbbf_ca_l_2 <= arbcp6_cpxdp_qsel1_arbbf_ca_l[2]
    p3_arbcp6_cpxdp_shift_arbbf_cx_2 <= arbcp6_cpxdp_shift_arbbf_cx[2]
    p3_arbcp7_cpxdp_grant_arbbf_ca_2 <= arbcp7_cpxdp_grant_arbbf_ca[2]
    p3_arbcp7_cpxdp_q0_hold_arbbf_ca_l_2 <= arbcp7_cpxdp_q0_hold_arbbf_ca_l[2]
    p3_arbcp7_cpxdp_qsel0_arbbf_ca_2 <= arbcp7_cpxdp_qsel0_arbbf_ca[2]
    p3_arbcp7_cpxdp_qsel1_arbbf_ca_l_2 <= arbcp7_cpxdp_qsel1_arbbf_ca_l[2]
    p3_arbcp7_cpxdp_shift_arbbf_cx_2 <= arbcp7_cpxdp_shift_arbbf_cx[2]
    pdr_even_arbcp0_cpxdp_grant_bufp3_ca <= arbcp0_cpxdp_grant_arbbf_ca[4]
    pdr_even_arbcp0_cpxdp_q0_hold_bufp3_ca_l <= arbcp0_cpxdp_q0_hold_arbbf_ca_l[4]
    pdr_even_arbcp0_cpxdp_qsel0_bufp3_ca <= arbcp0_cpxdp_qsel0_arbbf_ca[4]
    pdr_even_arbcp0_cpxdp_qsel1_bufp3_ca_l <= arbcp0_cpxdp_qsel1_arbbf_ca_l[4]
    pdr_even_arbcp0_cpxdp_shift_bufp3_cx <= arbcp0_cpxdp_shift_arbbf_cx[4]
    pdr_even_arbcp2_cpxdp_grant_bufp3_ca <= arbcp2_cpxdp_grant_arbbf_ca[4]
    pdr_even_arbcp2_cpxdp_q0_hold_bufp3_ca_l <= arbcp2_cpxdp_q0_hold_arbbf_ca_l[4]
    pdr_even_arbcp2_cpxdp_qsel0_bufp3_ca <= arbcp2_cpxdp_qsel0_arbbf_ca[4]
    pdr_even_arbcp2_cpxdp_qsel1_bufp3_ca_l <= arbcp2_cpxdp_qsel1_arbbf_ca_l[4]
    pdr_even_arbcp2_cpxdp_shift_bufp3_cx <= arbcp2_cpxdp_shift_arbbf_cx[4]
    pdr_even_arbcp4_cpxdp_grant_bufp3_ca <= arbcp4_cpxdp_grant_arbbf_ca[4]
    pdr_even_arbcp4_cpxdp_q0_hold_bufp3_ca_l <= arbcp4_cpxdp_q0_hold_arbbf_ca_l[4]
    pdr_even_arbcp4_cpxdp_qsel0_bufp3_ca <= arbcp4_cpxdp_qsel0_arbbf_ca[4]
    pdr_even_arbcp4_cpxdp_qsel1_bufp3_ca_l <= arbcp4_cpxdp_qsel1_arbbf_ca_l[4]
    pdr_even_arbcp4_cpxdp_shift_bufp3_cx <= arbcp4_cpxdp_shift_arbbf_cx[4]
    pdr_even_arbcp6_cpxdp_grant_bufp3_ca <= arbcp6_cpxdp_grant_arbbf_ca[4]
    pdr_even_arbcp6_cpxdp_q0_hold_bufp3_ca_l <= arbcp6_cpxdp_q0_hold_arbbf_ca_l[4]
    pdr_even_arbcp6_cpxdp_qsel0_bufp3_ca <= arbcp6_cpxdp_qsel0_arbbf_ca[4]
    pdr_even_arbcp6_cpxdp_qsel1_bufp3_ca_l <= arbcp6_cpxdp_qsel1_arbbf_ca_l[4]
    pdr_even_arbcp6_cpxdp_shift_bufp3_cx <= arbcp6_cpxdp_shift_arbbf_cx[4]
    pdr_odd_arbcp0_cpxdp_grant_bufp3_ca <= arbcp1_cpxdp_grant_arbbf_ca[4]
    pdr_odd_arbcp0_cpxdp_q0_hold_bufp3_ca_l <= arbcp1_cpxdp_q0_hold_arbbf_ca_l[4]
    pdr_odd_arbcp0_cpxdp_qsel0_bufp3_ca <= arbcp1_cpxdp_qsel0_arbbf_ca[4]
    pdr_odd_arbcp0_cpxdp_qsel1_bufp3_ca_l <= arbcp1_cpxdp_qsel1_arbbf_ca_l[4]
    pdr_odd_arbcp0_cpxdp_shift_bufp3_cx <= arbcp1_cpxdp_shift_arbbf_cx[4]
    pdr_odd_arbcp2_cpxdp_grant_bufp3_ca <= arbcp3_cpxdp_grant_arbbf_ca[4]
    pdr_odd_arbcp2_cpxdp_q0_hold_bufp3_ca_l <= arbcp3_cpxdp_q0_hold_arbbf_ca_l[4]
    pdr_odd_arbcp2_cpxdp_qsel0_bufp3_ca <= arbcp3_cpxdp_qsel0_arbbf_ca[4]
    pdr_odd_arbcp2_cpxdp_qsel1_bufp3_ca_l <= arbcp3_cpxdp_qsel1_arbbf_ca_l[4]
    pdr_odd_arbcp2_cpxdp_shift_bufp3_cx <= arbcp3_cpxdp_shift_arbbf_cx[4]
    pdr_odd_arbcp4_cpxdp_grant_bufp3_ca <= arbcp5_cpxdp_grant_arbbf_ca[4]
    pdr_odd_arbcp4_cpxdp_q0_hold_bufp3_ca_l <= arbcp5_cpxdp_q0_hold_arbbf_ca_l[4]
    pdr_odd_arbcp4_cpxdp_qsel0_bufp3_ca <= arbcp5_cpxdp_qsel0_arbbf_ca[4]
    pdr_odd_arbcp4_cpxdp_qsel1_bufp3_ca_l <= arbcp5_cpxdp_qsel1_arbbf_ca_l[4]
    pdr_odd_arbcp4_cpxdp_shift_bufp3_cx <= arbcp5_cpxdp_shift_arbbf_cx[4]
    pdr_odd_arbcp6_cpxdp_grant_bufp3_ca <= arbcp7_cpxdp_grant_arbbf_ca[4]
    pdr_odd_arbcp6_cpxdp_q0_hold_bufp3_ca_l <= arbcp7_cpxdp_q0_hold_arbbf_ca_l[4]
    pdr_odd_arbcp6_cpxdp_qsel0_bufp3_ca <= arbcp7_cpxdp_qsel0_arbbf_ca[4]
    pdr_odd_arbcp6_cpxdp_qsel1_bufp3_ca_l <= arbcp7_cpxdp_qsel1_arbbf_ca_l[4]
    pdr_odd_arbcp6_cpxdp_shift_bufp3_cx <= arbcp7_cpxdp_shift_arbbf_cx[4]
    scache3_cpx_req_bufp4_cq <= p4_scache3_cpx_req_bufp4_cq
    io_cpx_req_bufp4_cq <= p4_io_cpx_req_bufp4_cq
    cpx_scache3_grant_bufp4_ca <= p4_cpx_scache3_grant_bufp4_ca
    p4_even_arbcp0_cpxdp_grant_bufp3_ca_l <= fpbuf_p1_arbcp0_cpxdp_grant_bufp1_ca_l_1
    p4_even_arbcp0_cpxdp_q0_hold_bufp3_ca <= fpbuf_p1_arbcp0_cpxdp_q0_hold_bufp1_ca_1
    p4_even_arbcp0_cpxdp_qsel0_bufp3_ca_l <= fpbuf_p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_1
    p4_even_arbcp0_cpxdp_qsel1_bufp3_ca <= fpbuf_p1_arbcp0_cpxdp_qsel1_bufp1_ca_1
    p4_even_arbcp0_cpxdp_shift_bufp3_cx_l <= fpbuf_p1_arbcp0_cpxdp_shift_bufp1_cx_l_1
    p4_even_arbcp2_cpxdp_grant_bufp3_ca_l <= fpbuf_p1_arbcp2_cpxdp_grant_bufp1_ca_l_1
    p4_even_arbcp2_cpxdp_q0_hold_bufp3_ca <= fpbuf_p1_arbcp2_cpxdp_q0_hold_bufp1_ca_1
    p4_even_arbcp2_cpxdp_qsel0_bufp3_ca_l <= fpbuf_p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_1
    p4_even_arbcp2_cpxdp_qsel1_bufp3_ca <= fpbuf_p1_arbcp2_cpxdp_qsel1_bufp1_ca_1
    p4_even_arbcp2_cpxdp_shift_bufp3_cx_l <= fpbuf_p1_arbcp2_cpxdp_shift_bufp1_cx_l_1
    p4_even_arbcp4_cpxdp_grant_bufp3_ca_l <= fpbuf_p1_arbcp4_cpxdp_grant_bufp1_ca_l_1
    p4_even_arbcp4_cpxdp_q0_hold_bufp3_ca <= fpbuf_p1_arbcp4_cpxdp_q0_hold_bufp1_ca_1
    p4_even_arbcp4_cpxdp_qsel0_bufp3_ca_l <= fpbuf_p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_1
    p4_even_arbcp4_cpxdp_qsel1_bufp3_ca <= fpbuf_p1_arbcp4_cpxdp_qsel1_bufp1_ca_1
    p4_even_arbcp4_cpxdp_shift_bufp3_cx_l <= fpbuf_p1_arbcp4_cpxdp_shift_bufp1_cx_l_1
    p4_even_arbcp6_cpxdp_grant_bufp3_ca_l <= fpbuf_p1_arbcp6_cpxdp_grant_bufp1_ca_l_1
    p4_even_arbcp6_cpxdp_q0_hold_bufp3_ca <= fpbuf_p1_arbcp6_cpxdp_q0_hold_bufp1_ca_1
    p4_even_arbcp6_cpxdp_qsel0_bufp3_ca_l <= fpbuf_p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_1
    p4_even_arbcp6_cpxdp_qsel1_bufp3_ca <= fpbuf_p1_arbcp6_cpxdp_qsel1_bufp1_ca_1
    p4_even_arbcp6_cpxdp_shift_bufp3_cx_l <= fpbuf_p1_arbcp6_cpxdp_shift_bufp1_cx_l_1
    p4_odd_arbcp0_cpxdp_grant_bufp3_ca_l <= fpbuf_p1_arbcp1_cpxdp_grant_bufp1_ca_l_1
    p4_odd_arbcp0_cpxdp_q0_hold_bufp3_ca <= fpbuf_p1_arbcp1_cpxdp_q0_hold_bufp1_ca_1
    p4_odd_arbcp0_cpxdp_qsel0_bufp3_ca_l <= fpbuf_p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_1
    p4_odd_arbcp0_cpxdp_qsel1_bufp3_ca <= fpbuf_p1_arbcp1_cpxdp_qsel1_bufp1_ca_1
    p4_odd_arbcp0_cpxdp_shift_bufp3_cx_l <= fpbuf_p1_arbcp1_cpxdp_shift_bufp1_cx_l_1
    p4_odd_arbcp2_cpxdp_grant_bufp3_ca_l <= fpbuf_p1_arbcp3_cpxdp_grant_bufp1_ca_l_1
    p4_odd_arbcp2_cpxdp_q0_hold_bufp3_ca <= fpbuf_p1_arbcp3_cpxdp_q0_hold_bufp1_ca_1
    p4_odd_arbcp2_cpxdp_qsel0_bufp3_ca_l <= fpbuf_p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_1
    p4_odd_arbcp2_cpxdp_qsel1_bufp3_ca <= fpbuf_p1_arbcp3_cpxdp_qsel1_bufp1_ca_1
    p4_odd_arbcp2_cpxdp_shift_bufp3_cx_l <= fpbuf_p1_arbcp3_cpxdp_shift_bufp1_cx_l_1
    p4_odd_arbcp4_cpxdp_grant_bufp3_ca_l <= fpbuf_p1_arbcp5_cpxdp_grant_bufp1_ca_l_1
    p4_odd_arbcp4_cpxdp_q0_hold_bufp3_ca <= fpbuf_p1_arbcp5_cpxdp_q0_hold_bufp1_ca_1
    p4_odd_arbcp4_cpxdp_qsel0_bufp3_ca_l <= fpbuf_p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_1
    p4_odd_arbcp4_cpxdp_qsel1_bufp3_ca <= fpbuf_p1_arbcp5_cpxdp_qsel1_bufp1_ca_1
    p4_odd_arbcp4_cpxdp_shift_bufp3_cx_l <= fpbuf_p1_arbcp5_cpxdp_shift_bufp1_cx_l_1
    p4_odd_arbcp6_cpxdp_grant_bufp3_ca_l <= fpbuf_p1_arbcp7_cpxdp_grant_bufp1_ca_l_1
    p4_odd_arbcp6_cpxdp_q0_hold_bufp3_ca <= fpbuf_p1_arbcp7_cpxdp_q0_hold_bufp1_ca_1
    p4_odd_arbcp6_cpxdp_qsel0_bufp3_ca_l <= fpbuf_p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_1
    p4_odd_arbcp6_cpxdp_qsel1_bufp3_ca <= fpbuf_p1_arbcp7_cpxdp_qsel1_bufp1_ca_1
    p4_odd_arbcp6_cpxdp_shift_bufp3_cx_l <= fpbuf_p1_arbcp7_cpxdp_shift_bufp1_cx_l_1
    cpx_spc0_data_cx2 <= ff0_cpx_spc_data_cx2
    cpx_spc1_data_cx2 <= ff1_cpx_spc_data_cx2
    cpx_spc2_data_cx2 <= ff2_cpx_spc_data_cx2
    cpx_spc3_data_cx2 <= ff3_cpx_spc_data_cx2
    cpx_spc4_data_cx2 <= ff4_cpx_spc_data_cx2
    cpx_spc5_data_cx2 <= ff5_cpx_spc_data_cx2
    cpx_spc6_data_cx2 <= ff6_cpx_spc_data_cx2
    cpx_spc7_data_cx2 <= ff7_cpx_spc_data_cx2
    io_cpx_data_ca2 <= ff_io_io_cpx_data_ca2
    io_cpx_req_cq2 <= ff_io_io_cpx_req_cq2
    cpx_io_grant_cx2 <= ff_io_grant_cpx_io_grant_cx2
    fp_cpx_data_buf_ca <= buf_fp_cpx_data_sctag_cpx_data_buf_pa
    fp_cpx_data_buf1_ca <= buf2_fp_cpx_data_sctag_cpx_data_buf_pa
    sctag0_cpx_data_buf_ca <= buf_sctag0_cpx_data_sctag_cpx_data_buf_pa
    sctag1_cpx_data_buf_ca <= buf_sctag1_cpx_data_sctag_cpx_data_buf_pa
    sctag2_cpx_data_buf_ca <= buf_sctag2_cpx_data_sctag_cpx_data_buf_pa
    sctag3_cpx_data_buf_ca <= buf_sctag3_cpx_data_sctag_cpx_data_buf_pa
    io_cpx_data_buf1_ca2 <= buf1_io_cpx_data_sctag_cpx_data_buf_pa
    cpx_io_grant_buf1_io_ca <= buf1_io_cpx_io_grant_bufio_ca
    io_cpx_req_buf1_io_cq <= buf1_io_io_cpx_req_bufio_cq_l
    arbcp0_cpxdp_grant_ca <= cat(
      pdl_even_arbcp0_cpxdp_grant_ca, pdr_even_arbcp0_cpxdp_grant_ca, p4_even_arbcp0_cpxdp_grant_ca,
      pm2_even_arbcp0_cpxdp_grant_ca, pm1_even_arbcp0_cpxdp_grant_ca, p0_even_arbcp0_cpxdp_grant_ca
    )
    arbcp0_cpxdp_q0_hold_ca_l <= cat(
      pdl_even_arbcp0_cpxdp_q0_hold_ca_l, pdr_even_arbcp0_cpxdp_q0_hold_ca_l,
      p4_even_arbcp0_cpxdp_q0_hold_ca_l, pm2_even_arbcp0_cpxdp_q0_hold_ca_l,
      pm1_even_arbcp0_cpxdp_q0_hold_ca_l, p0_even_arbcp0_cpxdp_q0_hold_ca_l
    )
    arbcp0_cpxdp_qsel0_ca <= cat(
      pdl_even_arbcp0_cpxdp_qsel0_ca, pdr_even_arbcp0_cpxdp_qsel0_ca, p4_even_arbcp0_cpxdp_qsel0_ca,
      pm2_even_arbcp0_cpxdp_qsel0_ca, pm1_even_arbcp0_cpxdp_qsel0_ca, p0_even_arbcp0_cpxdp_qsel0_ca
    )
    arbcp0_cpxdp_qsel1_ca_l <= cat(
      pdl_even_arbcp0_cpxdp_qsel1_ca_l, pdr_even_arbcp0_cpxdp_qsel1_ca_l,
      p4_even_arbcp0_cpxdp_qsel1_ca_l, pm2_even_arbcp0_cpxdp_qsel1_ca_l,
      pm1_even_arbcp0_cpxdp_qsel1_ca_l, p0_even_arbcp0_cpxdp_qsel1_ca_l
    )
    arbcp0_cpxdp_shift_cx <= cat(
      pdl_even_arbcp0_cpxdp_shift_cx, pdr_even_arbcp0_cpxdp_shift_cx, p4_even_arbcp0_cpxdp_shift_cx,
      pm2_even_arbcp0_cpxdp_shift_cx, pm1_even_arbcp0_cpxdp_shift_cx, p0_even_arbcp0_cpxdp_shift_cx
    )
    arbcp2_cpxdp_grant_ca <= cat(
      pdl_even_arbcp2_cpxdp_grant_ca, pdr_even_arbcp2_cpxdp_grant_ca, p4_even_arbcp2_cpxdp_grant_ca,
      pm2_even_arbcp2_cpxdp_grant_ca, pm1_even_arbcp2_cpxdp_grant_ca, p0_even_arbcp2_cpxdp_grant_ca
    )
    arbcp2_cpxdp_q0_hold_ca_l <= cat(
      pdl_even_arbcp2_cpxdp_q0_hold_ca_l, pdr_even_arbcp2_cpxdp_q0_hold_ca_l,
      p4_even_arbcp2_cpxdp_q0_hold_ca_l, pm2_even_arbcp2_cpxdp_q0_hold_ca_l,
      pm1_even_arbcp2_cpxdp_q0_hold_ca_l, p0_even_arbcp2_cpxdp_q0_hold_ca_l
    )
    arbcp2_cpxdp_qsel0_ca <= cat(
      pdl_even_arbcp2_cpxdp_qsel0_ca, pdr_even_arbcp2_cpxdp_qsel0_ca, p4_even_arbcp2_cpxdp_qsel0_ca,
      pm2_even_arbcp2_cpxdp_qsel0_ca, pm1_even_arbcp2_cpxdp_qsel0_ca, p0_even_arbcp2_cpxdp_qsel0_ca
    )
    arbcp2_cpxdp_qsel1_ca_l <= cat(
      pdl_even_arbcp2_cpxdp_qsel1_ca_l, pdr_even_arbcp2_cpxdp_qsel1_ca_l,
      p4_even_arbcp2_cpxdp_qsel1_ca_l, pm2_even_arbcp2_cpxdp_qsel1_ca_l,
      pm1_even_arbcp2_cpxdp_qsel1_ca_l, p0_even_arbcp2_cpxdp_qsel1_ca_l
    )
    arbcp2_cpxdp_shift_cx <= cat(
      pdl_even_arbcp2_cpxdp_shift_cx, pdr_even_arbcp2_cpxdp_shift_cx, p4_even_arbcp2_cpxdp_shift_cx,
      pm2_even_arbcp2_cpxdp_shift_cx, pm1_even_arbcp2_cpxdp_shift_cx, p0_even_arbcp2_cpxdp_shift_cx
    )
    arbcp4_cpxdp_grant_ca <= cat(
      pdl_even_arbcp4_cpxdp_grant_ca, pdr_even_arbcp4_cpxdp_grant_ca, p4_even_arbcp4_cpxdp_grant_ca,
      pm2_even_arbcp4_cpxdp_grant_ca, pm1_even_arbcp4_cpxdp_grant_ca, p0_even_arbcp4_cpxdp_grant_ca
    )
    arbcp4_cpxdp_q0_hold_ca_l <= cat(
      pdl_even_arbcp4_cpxdp_q0_hold_ca_l, pdr_even_arbcp4_cpxdp_q0_hold_ca_l,
      p4_even_arbcp4_cpxdp_q0_hold_ca_l, pm2_even_arbcp4_cpxdp_q0_hold_ca_l,
      pm1_even_arbcp4_cpxdp_q0_hold_ca_l, p0_even_arbcp4_cpxdp_q0_hold_ca_l
    )
    arbcp4_cpxdp_qsel0_ca <= cat(
      pdl_even_arbcp4_cpxdp_qsel0_ca, pdr_even_arbcp4_cpxdp_qsel0_ca, p4_even_arbcp4_cpxdp_qsel0_ca,
      pm2_even_arbcp4_cpxdp_qsel0_ca, pm1_even_arbcp4_cpxdp_qsel0_ca, p0_even_arbcp4_cpxdp_qsel0_ca
    )
    arbcp4_cpxdp_qsel1_ca_l <= cat(
      pdl_even_arbcp4_cpxdp_qsel1_ca_l, pdr_even_arbcp4_cpxdp_qsel1_ca_l,
      p4_even_arbcp4_cpxdp_qsel1_ca_l, pm2_even_arbcp4_cpxdp_qsel1_ca_l,
      pm1_even_arbcp4_cpxdp_qsel1_ca_l, p0_even_arbcp4_cpxdp_qsel1_ca_l
    )
    arbcp4_cpxdp_shift_cx <= cat(
      pdl_even_arbcp4_cpxdp_shift_cx, pdr_even_arbcp4_cpxdp_shift_cx, p4_even_arbcp4_cpxdp_shift_cx,
      pm2_even_arbcp4_cpxdp_shift_cx, pm1_even_arbcp4_cpxdp_shift_cx, p0_even_arbcp4_cpxdp_shift_cx
    )
    arbcp6_cpxdp_grant_ca <= cat(
      pdl_even_arbcp6_cpxdp_grant_ca, pdr_even_arbcp6_cpxdp_grant_ca, p4_even_arbcp6_cpxdp_grant_ca,
      pm2_even_arbcp6_cpxdp_grant_ca, pm1_even_arbcp6_cpxdp_grant_ca, p0_even_arbcp6_cpxdp_grant_ca
    )
    arbcp6_cpxdp_q0_hold_ca_l <= cat(
      pdl_even_arbcp6_cpxdp_q0_hold_ca_l, pdr_even_arbcp6_cpxdp_q0_hold_ca_l,
      p4_even_arbcp6_cpxdp_q0_hold_ca_l, pm2_even_arbcp6_cpxdp_q0_hold_ca_l,
      pm1_even_arbcp6_cpxdp_q0_hold_ca_l, p0_even_arbcp6_cpxdp_q0_hold_ca_l
    )
    arbcp6_cpxdp_qsel0_ca <= cat(
      pdl_even_arbcp6_cpxdp_qsel0_ca, pdr_even_arbcp6_cpxdp_qsel0_ca, p4_even_arbcp6_cpxdp_qsel0_ca,
      pm2_even_arbcp6_cpxdp_qsel0_ca, pm1_even_arbcp6_cpxdp_qsel0_ca, p0_even_arbcp6_cpxdp_qsel0_ca
    )
    arbcp6_cpxdp_qsel1_ca_l <= cat(
      pdl_even_arbcp6_cpxdp_qsel1_ca_l, pdr_even_arbcp6_cpxdp_qsel1_ca_l,
      p4_even_arbcp6_cpxdp_qsel1_ca_l, pm2_even_arbcp6_cpxdp_qsel1_ca_l,
      pm1_even_arbcp6_cpxdp_qsel1_ca_l, p0_even_arbcp6_cpxdp_qsel1_ca_l
    )
    arbcp6_cpxdp_shift_cx <= cat(
      pdl_even_arbcp6_cpxdp_shift_cx, pdr_even_arbcp6_cpxdp_shift_cx, p4_even_arbcp6_cpxdp_shift_cx,
      pm2_even_arbcp6_cpxdp_shift_cx, pm1_even_arbcp6_cpxdp_shift_cx, p0_even_arbcp6_cpxdp_shift_cx
    )
    arbcp1_cpxdp_grant_ca <= cat(
      pdl_odd_arbcp0_cpxdp_grant_ca, pdr_odd_arbcp0_cpxdp_grant_ca, p4_odd_arbcp0_cpxdp_grant_ca,
      pm2_odd_arbcp0_cpxdp_grant_ca, pm1_odd_arbcp0_cpxdp_grant_ca, p0_odd_arbcp0_cpxdp_grant_ca
    )
    arbcp1_cpxdp_q0_hold_ca_l <= cat(
      pdl_odd_arbcp0_cpxdp_q0_hold_ca_l, pdr_odd_arbcp0_cpxdp_q0_hold_ca_l,
      p4_odd_arbcp0_cpxdp_q0_hold_ca_l, pm2_odd_arbcp0_cpxdp_q0_hold_ca_l,
      pm1_odd_arbcp0_cpxdp_q0_hold_ca_l, p0_odd_arbcp0_cpxdp_q0_hold_ca_l
    )
    arbcp1_cpxdp_qsel0_ca <= cat(
      pdl_odd_arbcp0_cpxdp_qsel0_ca, pdr_odd_arbcp0_cpxdp_qsel0_ca, p4_odd_arbcp0_cpxdp_qsel0_ca,
      pm2_odd_arbcp0_cpxdp_qsel0_ca, pm1_odd_arbcp0_cpxdp_qsel0_ca, p0_odd_arbcp0_cpxdp_qsel0_ca
    )
    arbcp1_cpxdp_qsel1_ca_l <= cat(
      pdl_odd_arbcp0_cpxdp_qsel1_ca_l, pdr_odd_arbcp0_cpxdp_qsel1_ca_l,
      p4_odd_arbcp0_cpxdp_qsel1_ca_l, pm2_odd_arbcp0_cpxdp_qsel1_ca_l,
      pm1_odd_arbcp0_cpxdp_qsel1_ca_l, p0_odd_arbcp0_cpxdp_qsel1_ca_l
    )
    arbcp1_cpxdp_shift_cx <= cat(
      pdl_odd_arbcp0_cpxdp_shift_cx, pdr_odd_arbcp0_cpxdp_shift_cx, p4_odd_arbcp0_cpxdp_shift_cx,
      pm2_odd_arbcp0_cpxdp_shift_cx, pm1_odd_arbcp0_cpxdp_shift_cx, p0_odd_arbcp0_cpxdp_shift_cx
    )
    arbcp3_cpxdp_grant_ca <= cat(
      pdl_odd_arbcp2_cpxdp_grant_ca, pdr_odd_arbcp2_cpxdp_grant_ca, p4_odd_arbcp2_cpxdp_grant_ca,
      pm2_odd_arbcp2_cpxdp_grant_ca, pm1_odd_arbcp2_cpxdp_grant_ca, p0_odd_arbcp2_cpxdp_grant_ca
    )
    arbcp3_cpxdp_q0_hold_ca_l <= cat(
      pdl_odd_arbcp2_cpxdp_q0_hold_ca_l, pdr_odd_arbcp2_cpxdp_q0_hold_ca_l,
      p4_odd_arbcp2_cpxdp_q0_hold_ca_l, pm2_odd_arbcp2_cpxdp_q0_hold_ca_l,
      pm1_odd_arbcp2_cpxdp_q0_hold_ca_l, p0_odd_arbcp2_cpxdp_q0_hold_ca_l
    )
    arbcp3_cpxdp_qsel0_ca <= cat(
      pdl_odd_arbcp2_cpxdp_qsel0_ca, pdr_odd_arbcp2_cpxdp_qsel0_ca, p4_odd_arbcp2_cpxdp_qsel0_ca,
      pm2_odd_arbcp2_cpxdp_qsel0_ca, pm1_odd_arbcp2_cpxdp_qsel0_ca, p0_odd_arbcp2_cpxdp_qsel0_ca
    )
    arbcp3_cpxdp_qsel1_ca_l <= cat(
      pdl_odd_arbcp2_cpxdp_qsel1_ca_l, pdr_odd_arbcp2_cpxdp_qsel1_ca_l,
      p4_odd_arbcp2_cpxdp_qsel1_ca_l, pm2_odd_arbcp2_cpxdp_qsel1_ca_l,
      pm1_odd_arbcp2_cpxdp_qsel1_ca_l, p0_odd_arbcp2_cpxdp_qsel1_ca_l
    )
    arbcp3_cpxdp_shift_cx <= cat(
      pdl_odd_arbcp2_cpxdp_shift_cx, pdr_odd_arbcp2_cpxdp_shift_cx, p4_odd_arbcp2_cpxdp_shift_cx,
      pm2_odd_arbcp2_cpxdp_shift_cx, pm1_odd_arbcp2_cpxdp_shift_cx, p0_odd_arbcp2_cpxdp_shift_cx
    )
    arbcp5_cpxdp_grant_ca <= cat(
      pdl_odd_arbcp4_cpxdp_grant_ca, pdr_odd_arbcp4_cpxdp_grant_ca, p4_odd_arbcp4_cpxdp_grant_ca,
      pm2_odd_arbcp4_cpxdp_grant_ca, pm1_odd_arbcp4_cpxdp_grant_ca, p0_odd_arbcp4_cpxdp_grant_ca
    )
    arbcp5_cpxdp_q0_hold_ca_l <= cat(
      pdl_odd_arbcp4_cpxdp_q0_hold_ca_l, pdr_odd_arbcp4_cpxdp_q0_hold_ca_l,
      p4_odd_arbcp4_cpxdp_q0_hold_ca_l, pm2_odd_arbcp4_cpxdp_q0_hold_ca_l,
      pm1_odd_arbcp4_cpxdp_q0_hold_ca_l, p0_odd_arbcp4_cpxdp_q0_hold_ca_l
    )
    arbcp5_cpxdp_qsel0_ca <= cat(
      pdl_odd_arbcp4_cpxdp_qsel0_ca, pdr_odd_arbcp4_cpxdp_qsel0_ca, p4_odd_arbcp4_cpxdp_qsel0_ca,
      pm2_odd_arbcp4_cpxdp_qsel0_ca, pm1_odd_arbcp4_cpxdp_qsel0_ca, p0_odd_arbcp4_cpxdp_qsel0_ca
    )
    arbcp5_cpxdp_qsel1_ca_l <= cat(
      pdl_odd_arbcp4_cpxdp_qsel1_ca_l, pdr_odd_arbcp4_cpxdp_qsel1_ca_l,
      p4_odd_arbcp4_cpxdp_qsel1_ca_l, pm2_odd_arbcp4_cpxdp_qsel1_ca_l,
      pm1_odd_arbcp4_cpxdp_qsel1_ca_l, p0_odd_arbcp4_cpxdp_qsel1_ca_l
    )
    arbcp5_cpxdp_shift_cx <= cat(
      pdl_odd_arbcp4_cpxdp_shift_cx, pdr_odd_arbcp4_cpxdp_shift_cx, p4_odd_arbcp4_cpxdp_shift_cx,
      pm2_odd_arbcp4_cpxdp_shift_cx, pm1_odd_arbcp4_cpxdp_shift_cx, p0_odd_arbcp4_cpxdp_shift_cx
    )
    arbcp7_cpxdp_grant_ca <= cat(
      pdl_odd_arbcp6_cpxdp_grant_ca, pdr_odd_arbcp6_cpxdp_grant_ca, p4_odd_arbcp6_cpxdp_grant_ca,
      pm2_odd_arbcp6_cpxdp_grant_ca, pm1_odd_arbcp6_cpxdp_grant_ca, p0_odd_arbcp6_cpxdp_grant_ca
    )
    arbcp7_cpxdp_q0_hold_ca_l <= cat(
      pdl_odd_arbcp6_cpxdp_q0_hold_ca_l, pdr_odd_arbcp6_cpxdp_q0_hold_ca_l,
      p4_odd_arbcp6_cpxdp_q0_hold_ca_l, pm2_odd_arbcp6_cpxdp_q0_hold_ca_l,
      pm1_odd_arbcp6_cpxdp_q0_hold_ca_l, p0_odd_arbcp6_cpxdp_q0_hold_ca_l
    )
    arbcp7_cpxdp_qsel0_ca <= cat(
      pdl_odd_arbcp6_cpxdp_qsel0_ca, pdr_odd_arbcp6_cpxdp_qsel0_ca, p4_odd_arbcp6_cpxdp_qsel0_ca,
      pm2_odd_arbcp6_cpxdp_qsel0_ca, pm1_odd_arbcp6_cpxdp_qsel0_ca, p0_odd_arbcp6_cpxdp_qsel0_ca
    )
    arbcp7_cpxdp_qsel1_ca_l <= cat(
      pdl_odd_arbcp6_cpxdp_qsel1_ca_l, pdr_odd_arbcp6_cpxdp_qsel1_ca_l,
      p4_odd_arbcp6_cpxdp_qsel1_ca_l, pm2_odd_arbcp6_cpxdp_qsel1_ca_l,
      pm1_odd_arbcp6_cpxdp_qsel1_ca_l, p0_odd_arbcp6_cpxdp_qsel1_ca_l
    )
    arbcp7_cpxdp_shift_cx <= cat(
      pdl_odd_arbcp6_cpxdp_shift_cx, pdr_odd_arbcp6_cpxdp_shift_cx, p4_odd_arbcp6_cpxdp_shift_cx,
      pm2_odd_arbcp6_cpxdp_shift_cx, pm1_odd_arbcp6_cpxdp_shift_cx, p0_odd_arbcp6_cpxdp_shift_cx
    )
    arbcp0_cpxdp_grant_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp0_cpxdp_grant_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp0_cpxdp_grant_bufp1_ca_l_1,
      p1_arbcp0_cpxdp_grant_bufp1_ca_l_0
    )
    arbcp0_cpxdp_q0_hold_bufp1_ca <= cat(
      fpbuf_p1_arbcp0_cpxdp_q0_hold_bufp1_ca_1, lit(0, width: 1), p1_arbcp0_cpxdp_q0_hold_bufp1_ca_1,
      p1_arbcp0_cpxdp_q0_hold_bufp1_ca_0
    )
    arbcp0_cpxdp_qsel0_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_1,
      p1_arbcp0_cpxdp_qsel0_bufp1_ca_l_0
    )
    arbcp0_cpxdp_qsel1_bufp1_ca <= cat(
      fpbuf_p1_arbcp0_cpxdp_qsel1_bufp1_ca_1, lit(0, width: 1), p1_arbcp0_cpxdp_qsel1_bufp1_ca_1,
      p1_arbcp0_cpxdp_qsel1_bufp1_ca_0
    )
    arbcp0_cpxdp_shift_bufp1_cx_l <= cat(
      fpbuf_p1_arbcp0_cpxdp_shift_bufp1_cx_l_1, lit(0, width: 1), p1_arbcp0_cpxdp_shift_bufp1_cx_l_1,
      p1_arbcp0_cpxdp_shift_bufp1_cx_l_0
    )
    arbcp1_cpxdp_grant_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp1_cpxdp_grant_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp1_cpxdp_grant_bufp1_ca_l_1,
      p1_arbcp1_cpxdp_grant_bufp1_ca_l_0
    )
    arbcp1_cpxdp_q0_hold_bufp1_ca <= cat(
      fpbuf_p1_arbcp1_cpxdp_q0_hold_bufp1_ca_1, lit(0, width: 1), p1_arbcp1_cpxdp_q0_hold_bufp1_ca_1,
      p1_arbcp1_cpxdp_q0_hold_bufp1_ca_0
    )
    arbcp1_cpxdp_qsel0_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_1,
      p1_arbcp1_cpxdp_qsel0_bufp1_ca_l_0
    )
    arbcp1_cpxdp_qsel1_bufp1_ca <= cat(
      fpbuf_p1_arbcp1_cpxdp_qsel1_bufp1_ca_1, lit(0, width: 1), p1_arbcp1_cpxdp_qsel1_bufp1_ca_1,
      p1_arbcp1_cpxdp_qsel1_bufp1_ca_0
    )
    arbcp1_cpxdp_shift_bufp1_cx_l <= cat(
      fpbuf_p1_arbcp1_cpxdp_shift_bufp1_cx_l_1, lit(0, width: 1), p1_arbcp1_cpxdp_shift_bufp1_cx_l_1,
      p1_arbcp1_cpxdp_shift_bufp1_cx_l_0
    )
    arbcp2_cpxdp_grant_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp2_cpxdp_grant_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp2_cpxdp_grant_bufp1_ca_l_1,
      p1_arbcp2_cpxdp_grant_bufp1_ca_l_0
    )
    arbcp2_cpxdp_q0_hold_bufp1_ca <= cat(
      fpbuf_p1_arbcp2_cpxdp_q0_hold_bufp1_ca_1, lit(0, width: 1), p1_arbcp2_cpxdp_q0_hold_bufp1_ca_1,
      p1_arbcp2_cpxdp_q0_hold_bufp1_ca_0
    )
    arbcp2_cpxdp_qsel0_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_1,
      p1_arbcp2_cpxdp_qsel0_bufp1_ca_l_0
    )
    arbcp2_cpxdp_qsel1_bufp1_ca <= cat(
      fpbuf_p1_arbcp2_cpxdp_qsel1_bufp1_ca_1, lit(0, width: 1), p1_arbcp2_cpxdp_qsel1_bufp1_ca_1,
      p1_arbcp2_cpxdp_qsel1_bufp1_ca_0
    )
    arbcp2_cpxdp_shift_bufp1_cx_l <= cat(
      fpbuf_p1_arbcp2_cpxdp_shift_bufp1_cx_l_1, lit(0, width: 1), p1_arbcp2_cpxdp_shift_bufp1_cx_l_1,
      p1_arbcp2_cpxdp_shift_bufp1_cx_l_0
    )
    arbcp3_cpxdp_grant_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp3_cpxdp_grant_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp3_cpxdp_grant_bufp1_ca_l_1,
      p1_arbcp3_cpxdp_grant_bufp1_ca_l_0
    )
    arbcp3_cpxdp_q0_hold_bufp1_ca <= cat(
      fpbuf_p1_arbcp3_cpxdp_q0_hold_bufp1_ca_1, lit(0, width: 1), p1_arbcp3_cpxdp_q0_hold_bufp1_ca_1,
      p1_arbcp3_cpxdp_q0_hold_bufp1_ca_0
    )
    arbcp3_cpxdp_qsel0_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_1,
      p1_arbcp3_cpxdp_qsel0_bufp1_ca_l_0
    )
    arbcp3_cpxdp_qsel1_bufp1_ca <= cat(
      fpbuf_p1_arbcp3_cpxdp_qsel1_bufp1_ca_1, lit(0, width: 1), p1_arbcp3_cpxdp_qsel1_bufp1_ca_1,
      p1_arbcp3_cpxdp_qsel1_bufp1_ca_0
    )
    arbcp3_cpxdp_shift_bufp1_cx_l <= cat(
      fpbuf_p1_arbcp3_cpxdp_shift_bufp1_cx_l_1, lit(0, width: 1), p1_arbcp3_cpxdp_shift_bufp1_cx_l_1,
      p1_arbcp3_cpxdp_shift_bufp1_cx_l_0
    )
    arbcp4_cpxdp_grant_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp4_cpxdp_grant_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp4_cpxdp_grant_bufp1_ca_l_1,
      p1_arbcp4_cpxdp_grant_bufp1_ca_l_0
    )
    arbcp4_cpxdp_q0_hold_bufp1_ca <= cat(
      fpbuf_p1_arbcp4_cpxdp_q0_hold_bufp1_ca_1, lit(0, width: 1), p1_arbcp4_cpxdp_q0_hold_bufp1_ca_1,
      p1_arbcp4_cpxdp_q0_hold_bufp1_ca_0
    )
    arbcp4_cpxdp_qsel0_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_1,
      p1_arbcp4_cpxdp_qsel0_bufp1_ca_l_0
    )
    arbcp4_cpxdp_qsel1_bufp1_ca <= cat(
      fpbuf_p1_arbcp4_cpxdp_qsel1_bufp1_ca_1, lit(0, width: 1), p1_arbcp4_cpxdp_qsel1_bufp1_ca_1,
      p1_arbcp4_cpxdp_qsel1_bufp1_ca_0
    )
    arbcp4_cpxdp_shift_bufp1_cx_l <= cat(
      fpbuf_p1_arbcp4_cpxdp_shift_bufp1_cx_l_1, lit(0, width: 1), p1_arbcp4_cpxdp_shift_bufp1_cx_l_1,
      p1_arbcp4_cpxdp_shift_bufp1_cx_l_0
    )
    arbcp5_cpxdp_grant_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp5_cpxdp_grant_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp5_cpxdp_grant_bufp1_ca_l_1,
      p1_arbcp5_cpxdp_grant_bufp1_ca_l_0
    )
    arbcp5_cpxdp_q0_hold_bufp1_ca <= cat(
      fpbuf_p1_arbcp5_cpxdp_q0_hold_bufp1_ca_1, lit(0, width: 1), p1_arbcp5_cpxdp_q0_hold_bufp1_ca_1,
      p1_arbcp5_cpxdp_q0_hold_bufp1_ca_0
    )
    arbcp5_cpxdp_qsel0_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_1,
      p1_arbcp5_cpxdp_qsel0_bufp1_ca_l_0
    )
    arbcp5_cpxdp_qsel1_bufp1_ca <= cat(
      fpbuf_p1_arbcp5_cpxdp_qsel1_bufp1_ca_1, lit(0, width: 1), p1_arbcp5_cpxdp_qsel1_bufp1_ca_1,
      p1_arbcp5_cpxdp_qsel1_bufp1_ca_0
    )
    arbcp5_cpxdp_shift_bufp1_cx_l <= cat(
      fpbuf_p1_arbcp5_cpxdp_shift_bufp1_cx_l_1, lit(0, width: 1), p1_arbcp5_cpxdp_shift_bufp1_cx_l_1,
      p1_arbcp5_cpxdp_shift_bufp1_cx_l_0
    )
    arbcp6_cpxdp_grant_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp6_cpxdp_grant_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp6_cpxdp_grant_bufp1_ca_l_1,
      p1_arbcp6_cpxdp_grant_bufp1_ca_l_0
    )
    arbcp6_cpxdp_q0_hold_bufp1_ca <= cat(
      fpbuf_p1_arbcp6_cpxdp_q0_hold_bufp1_ca_1, lit(0, width: 1), p1_arbcp6_cpxdp_q0_hold_bufp1_ca_1,
      p1_arbcp6_cpxdp_q0_hold_bufp1_ca_0
    )
    arbcp6_cpxdp_qsel0_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_1,
      p1_arbcp6_cpxdp_qsel0_bufp1_ca_l_0
    )
    arbcp6_cpxdp_qsel1_bufp1_ca <= cat(
      fpbuf_p1_arbcp6_cpxdp_qsel1_bufp1_ca_1, lit(0, width: 1), p1_arbcp6_cpxdp_qsel1_bufp1_ca_1,
      p1_arbcp6_cpxdp_qsel1_bufp1_ca_0
    )
    arbcp6_cpxdp_shift_bufp1_cx_l <= cat(
      fpbuf_p1_arbcp6_cpxdp_shift_bufp1_cx_l_1, lit(0, width: 1), p1_arbcp6_cpxdp_shift_bufp1_cx_l_1,
      p1_arbcp6_cpxdp_shift_bufp1_cx_l_0
    )
    arbcp7_cpxdp_grant_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp7_cpxdp_grant_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp7_cpxdp_grant_bufp1_ca_l_1,
      p1_arbcp7_cpxdp_grant_bufp1_ca_l_0
    )
    arbcp7_cpxdp_q0_hold_bufp1_ca <= cat(
      fpbuf_p1_arbcp7_cpxdp_q0_hold_bufp1_ca_1, lit(0, width: 1), p1_arbcp7_cpxdp_q0_hold_bufp1_ca_1,
      p1_arbcp7_cpxdp_q0_hold_bufp1_ca_0
    )
    arbcp7_cpxdp_qsel0_bufp1_ca_l <= cat(
      fpbuf_p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_1, lit(0, width: 1), p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_1,
      p1_arbcp7_cpxdp_qsel0_bufp1_ca_l_0
    )
    arbcp7_cpxdp_qsel1_bufp1_ca <= cat(
      fpbuf_p1_arbcp7_cpxdp_qsel1_bufp1_ca_1, lit(0, width: 1), p1_arbcp7_cpxdp_qsel1_bufp1_ca_1,
      p1_arbcp7_cpxdp_qsel1_bufp1_ca_0
    )
    arbcp7_cpxdp_shift_bufp1_cx_l <= cat(
      fpbuf_p1_arbcp7_cpxdp_shift_bufp1_cx_l_1, lit(0, width: 1), p1_arbcp7_cpxdp_shift_bufp1_cx_l_1,
      p1_arbcp7_cpxdp_shift_bufp1_cx_l_0
    )
    arbcp0_cpxdp_grant_bufp3_ca_l <= cat(p3_arbcp0_cpxdp_grant_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp0_cpxdp_grant_bufp3_ca_l_2)
    arbcp0_cpxdp_q0_hold_bufp3_ca <= cat(p3_arbcp0_cpxdp_q0_hold_bufp3_ca_5, lit(0, width: 2), p3_arbcp0_cpxdp_q0_hold_bufp3_ca_2)
    arbcp0_cpxdp_qsel0_bufp3_ca_l <= cat(p3_arbcp0_cpxdp_qsel0_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp0_cpxdp_qsel0_bufp3_ca_l_2)
    arbcp0_cpxdp_qsel1_bufp3_ca <= cat(p3_arbcp0_cpxdp_qsel1_bufp3_ca_5, lit(0, width: 2), p3_arbcp0_cpxdp_qsel1_bufp3_ca_2)
    arbcp0_cpxdp_shift_bufp3_cx_l <= cat(p3_arbcp0_cpxdp_shift_bufp3_cx_l_5, lit(0, width: 2), p3_arbcp0_cpxdp_shift_bufp3_cx_l_2)
    arbcp1_cpxdp_grant_bufp3_ca_l <= cat(p3_arbcp1_cpxdp_grant_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp1_cpxdp_grant_bufp3_ca_l_2)
    arbcp1_cpxdp_q0_hold_bufp3_ca <= cat(p3_arbcp1_cpxdp_q0_hold_bufp3_ca_5, lit(0, width: 2), p3_arbcp1_cpxdp_q0_hold_bufp3_ca_2)
    arbcp1_cpxdp_qsel0_bufp3_ca_l <= cat(p3_arbcp1_cpxdp_qsel0_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp1_cpxdp_qsel0_bufp3_ca_l_2)
    arbcp1_cpxdp_qsel1_bufp3_ca <= cat(p3_arbcp1_cpxdp_qsel1_bufp3_ca_5, lit(0, width: 2), p3_arbcp1_cpxdp_qsel1_bufp3_ca_2)
    arbcp1_cpxdp_shift_bufp3_cx_l <= cat(p3_arbcp1_cpxdp_shift_bufp3_cx_l_5, lit(0, width: 2), p3_arbcp1_cpxdp_shift_bufp3_cx_l_2)
    arbcp2_cpxdp_grant_bufp3_ca_l <= cat(p3_arbcp2_cpxdp_grant_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp2_cpxdp_grant_bufp3_ca_l_2)
    arbcp2_cpxdp_q0_hold_bufp3_ca <= cat(p3_arbcp2_cpxdp_q0_hold_bufp3_ca_5, lit(0, width: 2), p3_arbcp2_cpxdp_q0_hold_bufp3_ca_2)
    arbcp2_cpxdp_qsel0_bufp3_ca_l <= cat(p3_arbcp2_cpxdp_qsel0_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp2_cpxdp_qsel0_bufp3_ca_l_2)
    arbcp2_cpxdp_qsel1_bufp3_ca <= cat(p3_arbcp2_cpxdp_qsel1_bufp3_ca_5, lit(0, width: 2), p3_arbcp2_cpxdp_qsel1_bufp3_ca_2)
    arbcp2_cpxdp_shift_bufp3_cx_l <= cat(p3_arbcp2_cpxdp_shift_bufp3_cx_l_5, lit(0, width: 2), p3_arbcp2_cpxdp_shift_bufp3_cx_l_2)
    arbcp3_cpxdp_grant_bufp3_ca_l <= cat(p3_arbcp3_cpxdp_grant_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp3_cpxdp_grant_bufp3_ca_l_2)
    arbcp3_cpxdp_q0_hold_bufp3_ca <= cat(p3_arbcp3_cpxdp_q0_hold_bufp3_ca_5, lit(0, width: 2), p3_arbcp3_cpxdp_q0_hold_bufp3_ca_2)
    arbcp3_cpxdp_qsel0_bufp3_ca_l <= cat(p3_arbcp3_cpxdp_qsel0_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp3_cpxdp_qsel0_bufp3_ca_l_2)
    arbcp3_cpxdp_qsel1_bufp3_ca <= cat(p3_arbcp3_cpxdp_qsel1_bufp3_ca_5, lit(0, width: 2), p3_arbcp3_cpxdp_qsel1_bufp3_ca_2)
    arbcp3_cpxdp_shift_bufp3_cx_l <= cat(p3_arbcp3_cpxdp_shift_bufp3_cx_l_5, lit(0, width: 2), p3_arbcp3_cpxdp_shift_bufp3_cx_l_2)
    arbcp4_cpxdp_grant_bufp3_ca_l <= cat(p3_arbcp4_cpxdp_grant_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp4_cpxdp_grant_bufp3_ca_l_2)
    arbcp4_cpxdp_q0_hold_bufp3_ca <= cat(p3_arbcp4_cpxdp_q0_hold_bufp3_ca_5, lit(0, width: 2), p3_arbcp4_cpxdp_q0_hold_bufp3_ca_2)
    arbcp4_cpxdp_qsel0_bufp3_ca_l <= cat(p3_arbcp4_cpxdp_qsel0_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp4_cpxdp_qsel0_bufp3_ca_l_2)
    arbcp4_cpxdp_qsel1_bufp3_ca <= cat(p3_arbcp4_cpxdp_qsel1_bufp3_ca_5, lit(0, width: 2), p3_arbcp4_cpxdp_qsel1_bufp3_ca_2)
    arbcp4_cpxdp_shift_bufp3_cx_l <= cat(p3_arbcp4_cpxdp_shift_bufp3_cx_l_5, lit(0, width: 2), p3_arbcp4_cpxdp_shift_bufp3_cx_l_2)
    arbcp5_cpxdp_grant_bufp3_ca_l <= cat(p3_arbcp5_cpxdp_grant_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp5_cpxdp_grant_bufp3_ca_l_2)
    arbcp5_cpxdp_q0_hold_bufp3_ca <= cat(p3_arbcp5_cpxdp_q0_hold_bufp3_ca_5, lit(0, width: 2), p3_arbcp5_cpxdp_q0_hold_bufp3_ca_2)
    arbcp5_cpxdp_qsel0_bufp3_ca_l <= cat(p3_arbcp5_cpxdp_qsel0_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp5_cpxdp_qsel0_bufp3_ca_l_2)
    arbcp5_cpxdp_qsel1_bufp3_ca <= cat(p3_arbcp5_cpxdp_qsel1_bufp3_ca_5, lit(0, width: 2), p3_arbcp5_cpxdp_qsel1_bufp3_ca_2)
    arbcp5_cpxdp_shift_bufp3_cx_l <= cat(p3_arbcp5_cpxdp_shift_bufp3_cx_l_5, lit(0, width: 2), p3_arbcp5_cpxdp_shift_bufp3_cx_l_2)
    arbcp6_cpxdp_grant_bufp3_ca_l <= cat(p3_arbcp6_cpxdp_grant_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp6_cpxdp_grant_bufp3_ca_l_2)
    arbcp6_cpxdp_q0_hold_bufp3_ca <= cat(p3_arbcp6_cpxdp_q0_hold_bufp3_ca_5, lit(0, width: 2), p3_arbcp6_cpxdp_q0_hold_bufp3_ca_2)
    arbcp6_cpxdp_qsel0_bufp3_ca_l <= cat(p3_arbcp6_cpxdp_qsel0_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp6_cpxdp_qsel0_bufp3_ca_l_2)
    arbcp6_cpxdp_qsel1_bufp3_ca <= cat(p3_arbcp6_cpxdp_qsel1_bufp3_ca_5, lit(0, width: 2), p3_arbcp6_cpxdp_qsel1_bufp3_ca_2)
    arbcp6_cpxdp_shift_bufp3_cx_l <= cat(p3_arbcp6_cpxdp_shift_bufp3_cx_l_5, lit(0, width: 2), p3_arbcp6_cpxdp_shift_bufp3_cx_l_2)
    arbcp7_cpxdp_grant_bufp3_ca_l <= cat(p3_arbcp7_cpxdp_grant_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp7_cpxdp_grant_bufp3_ca_l_2)
    arbcp7_cpxdp_q0_hold_bufp3_ca <= cat(p3_arbcp7_cpxdp_q0_hold_bufp3_ca_5, lit(0, width: 2), p3_arbcp7_cpxdp_q0_hold_bufp3_ca_2)
    arbcp7_cpxdp_qsel0_bufp3_ca_l <= cat(p3_arbcp7_cpxdp_qsel0_bufp3_ca_l_5, lit(0, width: 2), p3_arbcp7_cpxdp_qsel0_bufp3_ca_l_2)
    arbcp7_cpxdp_qsel1_bufp3_ca <= cat(p3_arbcp7_cpxdp_qsel1_bufp3_ca_5, lit(0, width: 2), p3_arbcp7_cpxdp_qsel1_bufp3_ca_2)
    arbcp7_cpxdp_shift_bufp3_cx_l <= cat(p3_arbcp7_cpxdp_shift_bufp3_cx_l_5, lit(0, width: 2), p3_arbcp7_cpxdp_shift_bufp3_cx_l_2)
  end
end
