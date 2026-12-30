# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: cpx.v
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

# design/sys/iop/ccx/rtl/cpx.v:42 (fixed configuration)
class Cpx < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx"
  end

  output :cpx_io_grant_cx2, width: 8
  output :cpx_sctag0_grant_cx, width: 8
  output :cpx_sctag1_grant_cx, width: 8
  output :cpx_sctag2_grant_cx, width: 8
  output :cpx_sctag3_grant_cx, width: 8
  output :cpx_spc0_data_cx2, width: 145
  output :cpx_spc0_data_rdy_cx2
  output :cpx_spc1_data_cx2, width: 145
  output :cpx_spc1_data_rdy_cx2
  output :cpx_spc2_data_cx2, width: 145
  output :cpx_spc2_data_rdy_cx2
  output :cpx_spc3_data_cx2, width: 145
  output :cpx_spc3_data_rdy_cx2
  output :cpx_spc4_data_cx2, width: 145
  output :cpx_spc4_data_rdy_cx2
  output :cpx_spc5_data_cx2, width: 145
  output :cpx_spc5_data_rdy_cx2
  output :cpx_spc6_data_cx2, width: 145
  output :cpx_spc6_data_rdy_cx2
  output :cpx_spc7_data_cx2, width: 145
  output :cpx_spc7_data_rdy_cx2
  output :cpx_dp_half_array_odd_so_0
  output :cpx_arb7_so_1
  output :pt1_so_1
  output :cpx_buf_top_pt0_so_1
  input :si_1
  input :si_0
  input :se_buf6_middle
  input :se_buf5_middle
  input :se_buf4_top
  input :se_buf4_middle
  input :se_buf4_bottom
  input :se_buf3_top
  input :se_buf3_middle
  input :se_buf2_top
  input :se_buf2_bottom
  input :se_buf1_top
  input :se_buf1_bottom
  input :se_buf0_middle
  input :sctag3_cpx_req_cq, width: 8
  input :sctag3_cpx_atom_cq
  input :sctag2_cpx_req_cq, width: 8
  input :sctag2_cpx_atom_cq
  input :sctag1_cpx_req_cq, width: 8
  input :sctag1_cpx_atom_cq
  input :sctag0_cpx_req_cq, width: 8
  input :sctag0_cpx_atom_cq
  input :rst_l_buf6_middle
  input :rst_l_buf5_middle
  input :rst_l_buf4_middle
  input :rst_l_buf3_middle
  input :rclk
  input :pcx_scache2_dat_px2_so_1
  input :pcx_scache1_dat_px2_so_1
  input :io_cpx_req_cq, width: 8
  input :fp_cpx_req_cq, width: 8
  input :adbginit_l_buf6_middle
  input :adbginit_l_buf5_middle
  input :adbginit_l_buf4_middle
  input :adbginit_l_buf3_middle
  input :sctag3_cpx_data_ca, width: 145
  input :sctag2_cpx_data_ca, width: 145
  input :sctag1_cpx_data_ca, width: 145
  input :sctag0_cpx_data_ca, width: 145
  input :io_cpx_data_ca, width: 145
  input :fp_cpx_data_ca, width: 145

  wire :arbcp0_cpxdp_grant_arbbf_ca, width: 6
  wire :arbcp0_cpxdp_grant_ca, width: 6
  wire :arbcp0_cpxdp_q0_hold_arbbf_ca, width: 6
  wire :arbcp0_cpxdp_q0_hold_ca_l, width: 6
  wire :arbcp0_cpxdp_qsel0_arbbf_ca, width: 6
  wire :arbcp0_cpxdp_qsel0_ca, width: 6
  wire :arbcp0_cpxdp_qsel1_arbbf_ca, width: 6
  wire :arbcp0_cpxdp_qsel1_ca_l, width: 6
  wire :arbcp0_cpxdp_shift_arbbf_cx, width: 6
  wire :arbcp0_cpxdp_shift_cx, width: 6
  wire :arbcp1_cpxdp_grant_arbbf_ca, width: 6
  wire :arbcp1_cpxdp_grant_ca, width: 6
  wire :arbcp1_cpxdp_q0_hold_arbbf_ca, width: 6
  wire :arbcp1_cpxdp_q0_hold_ca_l, width: 6
  wire :arbcp1_cpxdp_qsel0_arbbf_ca, width: 6
  wire :arbcp1_cpxdp_qsel0_ca, width: 6
  wire :arbcp1_cpxdp_qsel1_arbbf_ca, width: 6
  wire :arbcp1_cpxdp_qsel1_ca_l, width: 6
  wire :arbcp1_cpxdp_shift_arbbf_cx, width: 6
  wire :arbcp1_cpxdp_shift_cx, width: 6
  wire :arbcp2_cpxdp_grant_arbbf_ca, width: 6
  wire :arbcp2_cpxdp_grant_ca, width: 6
  wire :arbcp2_cpxdp_q0_hold_arbbf_ca, width: 6
  wire :arbcp2_cpxdp_q0_hold_ca_l, width: 6
  wire :arbcp2_cpxdp_qsel0_arbbf_ca, width: 6
  wire :arbcp2_cpxdp_qsel0_ca, width: 6
  wire :arbcp2_cpxdp_qsel1_arbbf_ca, width: 6
  wire :arbcp2_cpxdp_qsel1_ca_l, width: 6
  wire :arbcp2_cpxdp_shift_arbbf_cx, width: 6
  wire :arbcp2_cpxdp_shift_cx, width: 6
  wire :arbcp3_cpxdp_grant_arbbf_ca, width: 6
  wire :arbcp3_cpxdp_grant_ca, width: 6
  wire :arbcp3_cpxdp_q0_hold_arbbf_ca, width: 6
  wire :arbcp3_cpxdp_q0_hold_ca_l, width: 6
  wire :arbcp3_cpxdp_qsel0_arbbf_ca, width: 6
  wire :arbcp3_cpxdp_qsel0_ca, width: 6
  wire :arbcp3_cpxdp_qsel1_arbbf_ca, width: 6
  wire :arbcp3_cpxdp_qsel1_ca_l, width: 6
  wire :arbcp3_cpxdp_shift_arbbf_cx, width: 6
  wire :arbcp3_cpxdp_shift_cx, width: 6
  wire :arbcp4_cpxdp_grant_arbbf_ca, width: 6
  wire :arbcp4_cpxdp_grant_ca, width: 6
  wire :arbcp4_cpxdp_q0_hold_arbbf_ca, width: 6
  wire :arbcp4_cpxdp_q0_hold_ca_l, width: 6
  wire :arbcp4_cpxdp_qsel0_arbbf_ca, width: 6
  wire :arbcp4_cpxdp_qsel0_ca, width: 6
  wire :arbcp4_cpxdp_qsel1_arbbf_ca, width: 6
  wire :arbcp4_cpxdp_qsel1_ca_l, width: 6
  wire :arbcp4_cpxdp_shift_arbbf_cx, width: 6
  wire :arbcp4_cpxdp_shift_cx, width: 6
  wire :arbcp5_cpxdp_grant_arbbf_ca, width: 6
  wire :arbcp5_cpxdp_grant_ca, width: 6
  wire :arbcp5_cpxdp_q0_hold_arbbf_ca, width: 6
  wire :arbcp5_cpxdp_q0_hold_ca_l, width: 6
  wire :arbcp5_cpxdp_qsel0_arbbf_ca, width: 6
  wire :arbcp5_cpxdp_qsel0_ca, width: 6
  wire :arbcp5_cpxdp_qsel1_arbbf_ca, width: 6
  wire :arbcp5_cpxdp_qsel1_ca_l, width: 6
  wire :arbcp5_cpxdp_shift_arbbf_cx, width: 6
  wire :arbcp5_cpxdp_shift_cx, width: 6
  wire :arbcp6_cpxdp_grant_arbbf_ca, width: 6
  wire :arbcp6_cpxdp_grant_ca, width: 6
  wire :arbcp6_cpxdp_q0_hold_arbbf_ca, width: 6
  wire :arbcp6_cpxdp_q0_hold_ca_l, width: 6
  wire :arbcp6_cpxdp_qsel0_arbbf_ca, width: 6
  wire :arbcp6_cpxdp_qsel0_ca, width: 6
  wire :arbcp6_cpxdp_qsel1_arbbf_ca, width: 6
  wire :arbcp6_cpxdp_qsel1_ca_l, width: 6
  wire :arbcp6_cpxdp_shift_arbbf_cx, width: 6
  wire :arbcp6_cpxdp_shift_cx, width: 6
  wire :arbcp7_cpxdp_grant_arbbf_ca, width: 6
  wire :arbcp7_cpxdp_grant_ca, width: 6
  wire :arbcp7_cpxdp_q0_hold_arbbf_ca, width: 6
  wire :arbcp7_cpxdp_q0_hold_ca_l, width: 6
  wire :arbcp7_cpxdp_qsel0_arbbf_ca, width: 6
  wire :arbcp7_cpxdp_qsel0_ca, width: 6
  wire :arbcp7_cpxdp_qsel1_arbbf_ca, width: 6
  wire :arbcp7_cpxdp_qsel1_ca_l, width: 6
  wire :arbcp7_cpxdp_shift_arbbf_cx, width: 6
  wire :arbcp7_cpxdp_shift_cx, width: 6
  wire :cpx_arb0_so_1
  wire :cpx_arb1_so_1
  wire :cpx_arb2_so_1
  wire :cpx_arb3_so_1
  wire :cpx_arb4_so_1
  wire :cpx_arb5_so_1
  wire :cpx_arb6_so_1
  wire :cpx_dp_half_array_even_so_1
  wire :cpx_io_grant_ca, width: 8
  wire :cpx_scache0_grant_ca, width: 8
  wire :cpx_scache1_grant_ca, width: 8
  wire :cpx_scache2_grant_ca, width: 8
  wire :cpx_scache3_grant_ca, width: 8
  wire :cpx_spc0_data_cx_l, width: 145
  wire :cpx_spc0_data_rdy_cx
  wire :cpx_spc1_data_cx_l, width: 145
  wire :cpx_spc1_data_rdy_cx
  wire :cpx_spc2_data_cx_l, width: 145
  wire :cpx_spc2_data_rdy_cx
  wire :cpx_spc3_data_cx_l, width: 145
  wire :cpx_spc3_data_rdy_cx
  wire :cpx_spc4_data_cx_l, width: 145
  wire :cpx_spc4_data_rdy_cx
  wire :cpx_spc5_data_cx_l, width: 145
  wire :cpx_spc5_data_rdy_cx
  wire :cpx_spc6_data_cx_l, width: 145
  wire :cpx_spc6_data_rdy_cx
  wire :cpx_spc7_data_cx_l, width: 145
  wire :cpx_spc7_data_rdy_cx
  wire :fp_cpx_req_bufp1_cq, width: 8
  wire :io_cpx_req_buf1_io_cq, width: 8
  wire :io_cpx_req_bufp3_cq, width: 8
  wire :scache0_cpx_atom_bufp1_cq
  wire :scache0_cpx_req_bufp1_cq, width: 8
  wire :scache1_cpx_atom_bufpm_cq
  wire :scache1_cpx_req_bufpm_cq, width: 8
  wire :scache2_cpx_atom_bufpm_cq
  wire :scache2_cpx_req_bufpm_cq, width: 8
  wire :scache3_cpx_atom_bufp3_cq
  wire :scache3_cpx_req_bufp3_cq, width: 8
  wire :io_cpx_data_buf1_ca2, width: 145
  wire :fp_cpx_data_buf_ca, width: 145
  wire :sctag0_cpx_data_buf_ca, width: 145
  wire :sctag1_cpx_data_buf_ca, width: 145
  wire :sctag2_cpx_data_buf_ca, width: 145
  wire :sctag3_cpx_data_buf_ca, width: 145
  wire :cpx_dp_array_cpx_spc7_data_cx_l, width: 145
  wire :cpx_dp_array_cpx_spc6_data_cx_l, width: 145
  wire :cpx_dp_array_cpx_spc5_data_cx_l, width: 145
  wire :cpx_dp_array_cpx_spc4_data_cx_l, width: 145
  wire :cpx_dp_array_cpx_spc3_data_cx_l, width: 145
  wire :cpx_dp_array_cpx_spc2_data_cx_l, width: 145
  wire :cpx_dp_array_cpx_spc1_data_cx_l, width: 145
  wire :cpx_dp_array_cpx_spc0_data_cx_l, width: 145
  wire :arb0_arb_src4_grant_a
  wire :arb0_arb_src3_grant_a
  wire :arb0_arb_src2_grant_a
  wire :arb0_arb_src1_grant_a
  wire :arb0_arb_src0_grant_a
  wire :arb0_arb_dp_grant_a, width: 6
  wire :arb0_arb_dp_q0_hold_a, width: 6
  wire :arb0_arb_dp_qsel0_a, width: 6
  wire :arb0_arb_dp_qsel1_a, width: 6
  wire :arb0_arb_dp_shift_x, width: 6
  wire :arb0_src5_arb_req_q
  wire :arb0_src5_arb_atom_q
  wire :arb0_src4_arb_req_q
  wire :arb0_src4_arb_atom_q
  wire :arb0_src3_arb_req_q
  wire :arb0_src2_arb_req_q
  wire :arb0_src1_arb_req_q
  wire :arb0_src0_arb_req_q
  wire :arb1_arb_src4_grant_a
  wire :arb1_arb_src3_grant_a
  wire :arb1_arb_src2_grant_a
  wire :arb1_arb_src1_grant_a
  wire :arb1_arb_src0_grant_a
  wire :arb1_arb_dp_grant_a, width: 6
  wire :arb1_arb_dp_q0_hold_a, width: 6
  wire :arb1_arb_dp_qsel0_a, width: 6
  wire :arb1_arb_dp_qsel1_a, width: 6
  wire :arb1_arb_dp_shift_x, width: 6
  wire :arb1_src5_arb_req_q
  wire :arb1_src5_arb_atom_q
  wire :arb1_src4_arb_req_q
  wire :arb1_src4_arb_atom_q
  wire :arb1_src3_arb_req_q
  wire :arb1_src2_arb_req_q
  wire :arb1_src1_arb_req_q
  wire :arb1_src0_arb_req_q
  wire :arb2_arb_src4_grant_a
  wire :arb2_arb_src3_grant_a
  wire :arb2_arb_src2_grant_a
  wire :arb2_arb_src1_grant_a
  wire :arb2_arb_src0_grant_a
  wire :arb2_arb_dp_grant_a, width: 6
  wire :arb2_arb_dp_q0_hold_a, width: 6
  wire :arb2_arb_dp_qsel0_a, width: 6
  wire :arb2_arb_dp_qsel1_a, width: 6
  wire :arb2_arb_dp_shift_x, width: 6
  wire :arb2_src5_arb_req_q
  wire :arb2_src5_arb_atom_q
  wire :arb2_src4_arb_req_q
  wire :arb2_src4_arb_atom_q
  wire :arb2_src3_arb_req_q
  wire :arb2_src2_arb_req_q
  wire :arb2_src1_arb_req_q
  wire :arb2_src0_arb_req_q
  wire :arb3_arb_src4_grant_a
  wire :arb3_arb_src3_grant_a
  wire :arb3_arb_src2_grant_a
  wire :arb3_arb_src1_grant_a
  wire :arb3_arb_src0_grant_a
  wire :arb3_arb_dp_grant_a, width: 6
  wire :arb3_arb_dp_q0_hold_a, width: 6
  wire :arb3_arb_dp_qsel0_a, width: 6
  wire :arb3_arb_dp_qsel1_a, width: 6
  wire :arb3_arb_dp_shift_x, width: 6
  wire :arb3_src5_arb_req_q
  wire :arb3_src5_arb_atom_q
  wire :arb3_src4_arb_req_q
  wire :arb3_src4_arb_atom_q
  wire :arb3_src3_arb_req_q
  wire :arb3_src2_arb_req_q
  wire :arb3_src1_arb_req_q
  wire :arb3_src0_arb_req_q
  wire :arb4_arb_src4_grant_a
  wire :arb4_arb_src3_grant_a
  wire :arb4_arb_src2_grant_a
  wire :arb4_arb_src1_grant_a
  wire :arb4_arb_src0_grant_a
  wire :arb4_arb_dp_grant_a, width: 6
  wire :arb4_arb_dp_q0_hold_a, width: 6
  wire :arb4_arb_dp_qsel0_a, width: 6
  wire :arb4_arb_dp_qsel1_a, width: 6
  wire :arb4_arb_dp_shift_x, width: 6
  wire :arb4_src5_arb_req_q
  wire :arb4_src5_arb_atom_q
  wire :arb4_src4_arb_req_q
  wire :arb4_src4_arb_atom_q
  wire :arb4_src3_arb_req_q
  wire :arb4_src2_arb_req_q
  wire :arb4_src1_arb_req_q
  wire :arb4_src0_arb_req_q
  wire :arb5_arb_src4_grant_a
  wire :arb5_arb_src3_grant_a
  wire :arb5_arb_src2_grant_a
  wire :arb5_arb_src1_grant_a
  wire :arb5_arb_src0_grant_a
  wire :arb5_arb_dp_grant_a, width: 6
  wire :arb5_arb_dp_q0_hold_a, width: 6
  wire :arb5_arb_dp_qsel0_a, width: 6
  wire :arb5_arb_dp_qsel1_a, width: 6
  wire :arb5_arb_dp_shift_x, width: 6
  wire :arb5_src5_arb_req_q
  wire :arb5_src5_arb_atom_q
  wire :arb5_src4_arb_req_q
  wire :arb5_src4_arb_atom_q
  wire :arb5_src3_arb_req_q
  wire :arb5_src2_arb_req_q
  wire :arb5_src1_arb_req_q
  wire :arb5_src0_arb_req_q
  wire :arb6_arb_src4_grant_a
  wire :arb6_arb_src3_grant_a
  wire :arb6_arb_src2_grant_a
  wire :arb6_arb_src1_grant_a
  wire :arb6_arb_src0_grant_a
  wire :arb6_arb_dp_grant_a, width: 6
  wire :arb6_arb_dp_q0_hold_a, width: 6
  wire :arb6_arb_dp_qsel0_a, width: 6
  wire :arb6_arb_dp_qsel1_a, width: 6
  wire :arb6_arb_dp_shift_x, width: 6
  wire :arb6_src5_arb_req_q
  wire :arb6_src5_arb_atom_q
  wire :arb6_src4_arb_req_q
  wire :arb6_src4_arb_atom_q
  wire :arb6_src3_arb_req_q
  wire :arb6_src2_arb_req_q
  wire :arb6_src1_arb_req_q
  wire :arb6_src0_arb_req_q
  wire :arb7_arb_src4_grant_a
  wire :arb7_arb_src3_grant_a
  wire :arb7_arb_src2_grant_a
  wire :arb7_arb_src1_grant_a
  wire :arb7_arb_src0_grant_a
  wire :arb7_arb_dp_grant_a, width: 6
  wire :arb7_arb_dp_q0_hold_a, width: 6
  wire :arb7_arb_dp_qsel0_a, width: 6
  wire :arb7_arb_dp_qsel1_a, width: 6
  wire :arb7_arb_dp_shift_x, width: 6
  wire :arb7_src5_arb_req_q
  wire :arb7_src5_arb_atom_q
  wire :arb7_src4_arb_req_q
  wire :arb7_src4_arb_atom_q
  wire :arb7_src3_arb_req_q
  wire :arb7_src2_arb_req_q
  wire :arb7_src1_arb_req_q
  wire :arb7_src0_arb_req_q
  wire :buf_top_sctag3_cpx_data_buf_ca, width: 145
  wire :buf_top_sctag2_cpx_data_buf_ca, width: 145
  wire :buf_top_sctag1_cpx_data_buf_ca, width: 145
  wire :buf_top_sctag0_cpx_data_buf_ca, width: 145
  wire :buf_top_scache3_cpx_req_bufp3_cq, width: 8
  wire :buf_top_scache2_cpx_req_bufpm_cq, width: 8
  wire :buf_top_scache1_cpx_req_bufpm_cq, width: 8
  wire :buf_top_scache0_cpx_req_bufp1_cq, width: 8
  wire :buf_top_io_cpx_req_bufp3_cq, width: 8
  wire :buf_top_io_cpx_req_buf1_io_cq, width: 8
  wire :buf_top_io_cpx_data_buf1_ca2, width: 145
  wire :buf_top_fp_cpx_req_bufp1_cq, width: 8
  wire :buf_top_fp_cpx_data_buf_ca, width: 145
  wire :buf_top_cpx_spc7_data_cx2, width: 145
  wire :buf_top_cpx_spc6_data_cx2, width: 145
  wire :buf_top_cpx_spc5_data_cx2, width: 145
  wire :buf_top_cpx_spc4_data_cx2, width: 145
  wire :buf_top_cpx_spc3_data_cx2, width: 145
  wire :buf_top_cpx_spc2_data_cx2, width: 145
  wire :buf_top_cpx_spc1_data_cx2, width: 145
  wire :buf_top_cpx_spc0_data_cx2, width: 145
  wire :buf_top_cpx_scache3_grant_cx, width: 8
  wire :buf_top_cpx_scache2_grant_cx, width: 8
  wire :buf_top_cpx_scache1_grant_cx, width: 8
  wire :buf_top_cpx_scache0_grant_cx, width: 8
  wire :buf_top_cpx_io_grant_cx2, width: 8
  wire :buf_top_arbcp7_cpxdp_shift_cx, width: 6
  wire :buf_top_arbcp7_cpxdp_qsel1_ca_l, width: 6
  wire :buf_top_arbcp7_cpxdp_qsel0_ca, width: 6
  wire :buf_top_arbcp7_cpxdp_q0_hold_ca_l, width: 6
  wire :buf_top_arbcp7_cpxdp_grant_ca, width: 6
  wire :buf_top_arbcp6_cpxdp_shift_cx, width: 6
  wire :buf_top_arbcp6_cpxdp_qsel1_ca_l, width: 6
  wire :buf_top_arbcp6_cpxdp_qsel0_ca, width: 6
  wire :buf_top_arbcp6_cpxdp_q0_hold_ca_l, width: 6
  wire :buf_top_arbcp6_cpxdp_grant_ca, width: 6
  wire :buf_top_arbcp5_cpxdp_shift_cx, width: 6
  wire :buf_top_arbcp5_cpxdp_qsel1_ca_l, width: 6
  wire :buf_top_arbcp5_cpxdp_qsel0_ca, width: 6
  wire :buf_top_arbcp5_cpxdp_q0_hold_ca_l, width: 6
  wire :buf_top_arbcp5_cpxdp_grant_ca, width: 6
  wire :buf_top_arbcp4_cpxdp_shift_cx, width: 6
  wire :buf_top_arbcp4_cpxdp_qsel1_ca_l, width: 6
  wire :buf_top_arbcp4_cpxdp_qsel0_ca, width: 6
  wire :buf_top_arbcp4_cpxdp_q0_hold_ca_l, width: 6
  wire :buf_top_arbcp4_cpxdp_grant_ca, width: 6
  wire :buf_top_arbcp3_cpxdp_shift_cx, width: 6
  wire :buf_top_arbcp3_cpxdp_qsel1_ca_l, width: 6
  wire :buf_top_arbcp3_cpxdp_qsel0_ca, width: 6
  wire :buf_top_arbcp3_cpxdp_q0_hold_ca_l, width: 6
  wire :buf_top_arbcp3_cpxdp_grant_ca, width: 6
  wire :buf_top_arbcp2_cpxdp_shift_cx, width: 6
  wire :buf_top_arbcp2_cpxdp_qsel1_ca_l, width: 6
  wire :buf_top_arbcp2_cpxdp_qsel0_ca, width: 6
  wire :buf_top_arbcp2_cpxdp_q0_hold_ca_l, width: 6
  wire :buf_top_arbcp2_cpxdp_grant_ca, width: 6
  wire :buf_top_arbcp1_cpxdp_shift_cx, width: 6
  wire :buf_top_arbcp1_cpxdp_qsel1_ca_l, width: 6
  wire :buf_top_arbcp1_cpxdp_qsel0_ca, width: 6
  wire :buf_top_arbcp1_cpxdp_q0_hold_ca_l, width: 6
  wire :buf_top_arbcp1_cpxdp_grant_ca, width: 6
  wire :buf_top_arbcp0_cpxdp_shift_cx, width: 6
  wire :buf_top_arbcp0_cpxdp_qsel1_ca_l, width: 6
  wire :buf_top_arbcp0_cpxdp_qsel0_ca, width: 6
  wire :buf_top_arbcp0_cpxdp_q0_hold_ca_l, width: 6
  wire :buf_top_arbcp0_cpxdp_grant_ca, width: 6

  instance :cpx_dp_array, CpxDpArray
  port [:cpx_dp_array, :cpx_spc7_data_cx_l] => :cpx_dp_array_cpx_spc7_data_cx_l
  port [:cpx_dp_array, :cpx_spc6_data_cx_l] => :cpx_dp_array_cpx_spc6_data_cx_l
  port [:cpx_dp_array, :cpx_spc5_data_cx_l] => :cpx_dp_array_cpx_spc5_data_cx_l
  port [:cpx_dp_array, :cpx_spc4_data_cx_l] => :cpx_dp_array_cpx_spc4_data_cx_l
  port [:cpx_dp_array, :cpx_spc3_data_cx_l] => :cpx_dp_array_cpx_spc3_data_cx_l
  port [:cpx_dp_array, :cpx_spc2_data_cx_l] => :cpx_dp_array_cpx_spc2_data_cx_l
  port [:cpx_dp_array, :cpx_spc1_data_cx_l] => :cpx_dp_array_cpx_spc1_data_cx_l
  port [:cpx_dp_array, :cpx_spc0_data_cx_l] => :cpx_dp_array_cpx_spc0_data_cx_l
  port [:cpx_dp_array, :cpx_dp_half_array_odd_so_0] => :cpx_dp_half_array_odd_so_0
  port [:cpx_dp_array, :cpx_dp_half_array_even_so_1] => :cpx_dp_half_array_even_so_1
  port :si_1 => [:cpx_dp_array, :si_1]
  port :si_0 => [:cpx_dp_array, :si_0]
  port :se_buf1_top => [:cpx_dp_array, :se_buf1_top]
  port :se_buf1_bottom => [:cpx_dp_array, :se_buf1_bottom]
  port :sctag3_cpx_data_buf_ca => [:cpx_dp_array, :scache3_cpx_data_ca]
  port :sctag2_cpx_data_buf_ca => [:cpx_dp_array, :scache2_cpx_data_ca]
  port :sctag1_cpx_data_buf_ca => [:cpx_dp_array, :scache1_cpx_data_ca]
  port :sctag0_cpx_data_buf_ca => [:cpx_dp_array, :scache0_cpx_data_ca]
  port :rclk => [:cpx_dp_array, :rclk]
  port :io_cpx_data_buf1_ca2 => [:cpx_dp_array, :io_cpx_data_ca]
  port :fp_cpx_data_buf_ca => [:cpx_dp_array, :fp_cpx_data_ca]
  port :arbcp7_cpxdp_shift_cx => [:cpx_dp_array, :arbcp7_cpxdp_shift_cx]
  port :arbcp7_cpxdp_qsel1_ca_l => [:cpx_dp_array, :arbcp7_cpxdp_qsel1_ca]
  port :arbcp7_cpxdp_qsel0_ca => [:cpx_dp_array, :arbcp7_cpxdp_qsel0_ca]
  port :arbcp7_cpxdp_q0_hold_ca_l => [:cpx_dp_array, :arbcp7_cpxdp_q0_hold_ca]
  port :arbcp7_cpxdp_grant_ca => [:cpx_dp_array, :arbcp7_cpxdp_grant_ca]
  port :arbcp6_cpxdp_shift_cx => [:cpx_dp_array, :arbcp6_cpxdp_shift_cx]
  port :arbcp6_cpxdp_qsel1_ca_l => [:cpx_dp_array, :arbcp6_cpxdp_qsel1_ca]
  port :arbcp6_cpxdp_qsel0_ca => [:cpx_dp_array, :arbcp6_cpxdp_qsel0_ca]
  port :arbcp6_cpxdp_q0_hold_ca_l => [:cpx_dp_array, :arbcp6_cpxdp_q0_hold_ca]
  port :arbcp6_cpxdp_grant_ca => [:cpx_dp_array, :arbcp6_cpxdp_grant_ca]
  port :arbcp5_cpxdp_shift_cx => [:cpx_dp_array, :arbcp5_cpxdp_shift_cx]
  port :arbcp5_cpxdp_qsel1_ca_l => [:cpx_dp_array, :arbcp5_cpxdp_qsel1_ca]
  port :arbcp5_cpxdp_qsel0_ca => [:cpx_dp_array, :arbcp5_cpxdp_qsel0_ca]
  port :arbcp5_cpxdp_q0_hold_ca_l => [:cpx_dp_array, :arbcp5_cpxdp_q0_hold_ca]
  port :arbcp5_cpxdp_grant_ca => [:cpx_dp_array, :arbcp5_cpxdp_grant_ca]
  port :arbcp4_cpxdp_shift_cx => [:cpx_dp_array, :arbcp4_cpxdp_shift_cx]
  port :arbcp4_cpxdp_qsel1_ca_l => [:cpx_dp_array, :arbcp4_cpxdp_qsel1_ca]
  port :arbcp4_cpxdp_qsel0_ca => [:cpx_dp_array, :arbcp4_cpxdp_qsel0_ca]
  port :arbcp4_cpxdp_q0_hold_ca_l => [:cpx_dp_array, :arbcp4_cpxdp_q0_hold_ca]
  port :arbcp4_cpxdp_grant_ca => [:cpx_dp_array, :arbcp4_cpxdp_grant_ca]
  port :arbcp3_cpxdp_shift_cx => [:cpx_dp_array, :arbcp3_cpxdp_shift_cx]
  port :arbcp3_cpxdp_qsel1_ca_l => [:cpx_dp_array, :arbcp3_cpxdp_qsel1_ca]
  port :arbcp3_cpxdp_qsel0_ca => [:cpx_dp_array, :arbcp3_cpxdp_qsel0_ca]
  port :arbcp3_cpxdp_q0_hold_ca_l => [:cpx_dp_array, :arbcp3_cpxdp_q0_hold_ca]
  port :arbcp3_cpxdp_grant_ca => [:cpx_dp_array, :arbcp3_cpxdp_grant_ca]
  port :arbcp2_cpxdp_shift_cx => [:cpx_dp_array, :arbcp2_cpxdp_shift_cx]
  port :arbcp2_cpxdp_qsel1_ca_l => [:cpx_dp_array, :arbcp2_cpxdp_qsel1_ca]
  port :arbcp2_cpxdp_qsel0_ca => [:cpx_dp_array, :arbcp2_cpxdp_qsel0_ca]
  port :arbcp2_cpxdp_q0_hold_ca_l => [:cpx_dp_array, :arbcp2_cpxdp_q0_hold_ca]
  port :arbcp2_cpxdp_grant_ca => [:cpx_dp_array, :arbcp2_cpxdp_grant_ca]
  port :arbcp1_cpxdp_shift_cx => [:cpx_dp_array, :arbcp1_cpxdp_shift_cx]
  port :arbcp1_cpxdp_qsel1_ca_l => [:cpx_dp_array, :arbcp1_cpxdp_qsel1_ca]
  port :arbcp1_cpxdp_qsel0_ca => [:cpx_dp_array, :arbcp1_cpxdp_qsel0_ca]
  port :arbcp1_cpxdp_q0_hold_ca_l => [:cpx_dp_array, :arbcp1_cpxdp_q0_hold_ca]
  port :arbcp1_cpxdp_grant_ca => [:cpx_dp_array, :arbcp1_cpxdp_grant_ca]
  port :arbcp0_cpxdp_shift_cx => [:cpx_dp_array, :arbcp0_cpxdp_shift_cx]
  port :arbcp0_cpxdp_qsel1_ca_l => [:cpx_dp_array, :arbcp0_cpxdp_qsel1_ca]
  port :arbcp0_cpxdp_qsel0_ca => [:cpx_dp_array, :arbcp0_cpxdp_qsel0_ca]
  port :arbcp0_cpxdp_q0_hold_ca_l => [:cpx_dp_array, :arbcp0_cpxdp_q0_hold_ca]
  port :arbcp0_cpxdp_grant_ca => [:cpx_dp_array, :arbcp0_cpxdp_grant_ca]

  instance :arb0, CcxArbc
  port [:arb0, :scan_out] => :cpx_arb0_so_1
  port [:arb0, :ccx_dest_data_rdy_x] => :cpx_spc0_data_rdy_cx
  port [:arb0, :arb_src4_grant_a] => :arb0_arb_src4_grant_a
  port [:arb0, :arb_src3_grant_a] => :arb0_arb_src3_grant_a
  port [:arb0, :arb_src2_grant_a] => :arb0_arb_src2_grant_a
  port [:arb0, :arb_src1_grant_a] => :arb0_arb_src1_grant_a
  port [:arb0, :arb_src0_grant_a] => :arb0_arb_src0_grant_a
  port [:arb0, :arb_dp_grant_a] => :arb0_arb_dp_grant_a
  port [:arb0, :arb_dp_q0_hold_a] => :arb0_arb_dp_q0_hold_a
  port [:arb0, :arb_dp_qsel0_a] => :arb0_arb_dp_qsel0_a
  port [:arb0, :arb_dp_qsel1_a] => :arb0_arb_dp_qsel1_a
  port [:arb0, :arb_dp_shift_x] => :arb0_arb_dp_shift_x
  port :arb0_src5_arb_req_q => [:arb0, :src5_arb_req_q]
  port :arb0_src5_arb_atom_q => [:arb0, :src5_arb_atom_q]
  port :arb0_src4_arb_req_q => [:arb0, :src4_arb_req_q]
  port :arb0_src4_arb_atom_q => [:arb0, :src4_arb_atom_q]
  port :arb0_src3_arb_req_q => [:arb0, :src3_arb_req_q]
  port :scache3_cpx_atom_bufp3_cq => [:arb0, :src3_arb_atom_q]
  port :arb0_src2_arb_req_q => [:arb0, :src2_arb_req_q]
  port :scache2_cpx_atom_bufpm_cq => [:arb0, :src2_arb_atom_q]
  port :arb0_src1_arb_req_q => [:arb0, :src1_arb_req_q]
  port :scache1_cpx_atom_bufpm_cq => [:arb0, :src1_arb_atom_q]
  port :arb0_src0_arb_req_q => [:arb0, :src0_arb_req_q]
  port :scache0_cpx_atom_bufp1_cq => [:arb0, :src0_arb_atom_q]
  port :se_buf6_middle => [:arb0, :se]
  port :pcx_scache1_dat_px2_so_1 => [:arb0, :scan_in]
  port :rst_l_buf6_middle => [:arb0, :reset_l]
  port :rclk => [:arb0, :rclk]
  port :adbginit_l_buf6_middle => [:arb0, :adbginit_l]

  instance :arb1, CcxArbc
  port [:arb1, :scan_out] => :cpx_arb1_so_1
  port [:arb1, :ccx_dest_data_rdy_x] => :cpx_spc1_data_rdy_cx
  port [:arb1, :arb_src4_grant_a] => :arb1_arb_src4_grant_a
  port [:arb1, :arb_src3_grant_a] => :arb1_arb_src3_grant_a
  port [:arb1, :arb_src2_grant_a] => :arb1_arb_src2_grant_a
  port [:arb1, :arb_src1_grant_a] => :arb1_arb_src1_grant_a
  port [:arb1, :arb_src0_grant_a] => :arb1_arb_src0_grant_a
  port [:arb1, :arb_dp_grant_a] => :arb1_arb_dp_grant_a
  port [:arb1, :arb_dp_q0_hold_a] => :arb1_arb_dp_q0_hold_a
  port [:arb1, :arb_dp_qsel0_a] => :arb1_arb_dp_qsel0_a
  port [:arb1, :arb_dp_qsel1_a] => :arb1_arb_dp_qsel1_a
  port [:arb1, :arb_dp_shift_x] => :arb1_arb_dp_shift_x
  port :arb1_src5_arb_req_q => [:arb1, :src5_arb_req_q]
  port :arb1_src5_arb_atom_q => [:arb1, :src5_arb_atom_q]
  port :arb1_src4_arb_req_q => [:arb1, :src4_arb_req_q]
  port :arb1_src4_arb_atom_q => [:arb1, :src4_arb_atom_q]
  port :arb1_src3_arb_req_q => [:arb1, :src3_arb_req_q]
  port :scache3_cpx_atom_bufp3_cq => [:arb1, :src3_arb_atom_q]
  port :arb1_src2_arb_req_q => [:arb1, :src2_arb_req_q]
  port :scache2_cpx_atom_bufpm_cq => [:arb1, :src2_arb_atom_q]
  port :arb1_src1_arb_req_q => [:arb1, :src1_arb_req_q]
  port :scache1_cpx_atom_bufpm_cq => [:arb1, :src1_arb_atom_q]
  port :arb1_src0_arb_req_q => [:arb1, :src0_arb_req_q]
  port :scache0_cpx_atom_bufp1_cq => [:arb1, :src0_arb_atom_q]
  port :se_buf6_middle => [:arb1, :se]
  port :cpx_arb0_so_1 => [:arb1, :scan_in]
  port :rst_l_buf6_middle => [:arb1, :reset_l]
  port :rclk => [:arb1, :rclk]
  port :adbginit_l_buf6_middle => [:arb1, :adbginit_l]

  instance :arb2, CcxArbc
  port [:arb2, :scan_out] => :cpx_arb2_so_1
  port [:arb2, :ccx_dest_data_rdy_x] => :cpx_spc2_data_rdy_cx
  port [:arb2, :arb_src4_grant_a] => :arb2_arb_src4_grant_a
  port [:arb2, :arb_src3_grant_a] => :arb2_arb_src3_grant_a
  port [:arb2, :arb_src2_grant_a] => :arb2_arb_src2_grant_a
  port [:arb2, :arb_src1_grant_a] => :arb2_arb_src1_grant_a
  port [:arb2, :arb_src0_grant_a] => :arb2_arb_src0_grant_a
  port [:arb2, :arb_dp_grant_a] => :arb2_arb_dp_grant_a
  port [:arb2, :arb_dp_q0_hold_a] => :arb2_arb_dp_q0_hold_a
  port [:arb2, :arb_dp_qsel0_a] => :arb2_arb_dp_qsel0_a
  port [:arb2, :arb_dp_qsel1_a] => :arb2_arb_dp_qsel1_a
  port [:arb2, :arb_dp_shift_x] => :arb2_arb_dp_shift_x
  port :arb2_src5_arb_req_q => [:arb2, :src5_arb_req_q]
  port :arb2_src5_arb_atom_q => [:arb2, :src5_arb_atom_q]
  port :arb2_src4_arb_req_q => [:arb2, :src4_arb_req_q]
  port :arb2_src4_arb_atom_q => [:arb2, :src4_arb_atom_q]
  port :arb2_src3_arb_req_q => [:arb2, :src3_arb_req_q]
  port :scache3_cpx_atom_bufp3_cq => [:arb2, :src3_arb_atom_q]
  port :arb2_src2_arb_req_q => [:arb2, :src2_arb_req_q]
  port :scache2_cpx_atom_bufpm_cq => [:arb2, :src2_arb_atom_q]
  port :arb2_src1_arb_req_q => [:arb2, :src1_arb_req_q]
  port :scache1_cpx_atom_bufpm_cq => [:arb2, :src1_arb_atom_q]
  port :arb2_src0_arb_req_q => [:arb2, :src0_arb_req_q]
  port :scache0_cpx_atom_bufp1_cq => [:arb2, :src0_arb_atom_q]
  port :se_buf5_middle => [:arb2, :se]
  port :cpx_arb1_so_1 => [:arb2, :scan_in]
  port :rst_l_buf5_middle => [:arb2, :reset_l]
  port :rclk => [:arb2, :rclk]
  port :adbginit_l_buf5_middle => [:arb2, :adbginit_l]

  instance :arb3, CcxArbc
  port [:arb3, :scan_out] => :cpx_arb3_so_1
  port [:arb3, :ccx_dest_data_rdy_x] => :cpx_spc3_data_rdy_cx
  port [:arb3, :arb_src4_grant_a] => :arb3_arb_src4_grant_a
  port [:arb3, :arb_src3_grant_a] => :arb3_arb_src3_grant_a
  port [:arb3, :arb_src2_grant_a] => :arb3_arb_src2_grant_a
  port [:arb3, :arb_src1_grant_a] => :arb3_arb_src1_grant_a
  port [:arb3, :arb_src0_grant_a] => :arb3_arb_src0_grant_a
  port [:arb3, :arb_dp_grant_a] => :arb3_arb_dp_grant_a
  port [:arb3, :arb_dp_q0_hold_a] => :arb3_arb_dp_q0_hold_a
  port [:arb3, :arb_dp_qsel0_a] => :arb3_arb_dp_qsel0_a
  port [:arb3, :arb_dp_qsel1_a] => :arb3_arb_dp_qsel1_a
  port [:arb3, :arb_dp_shift_x] => :arb3_arb_dp_shift_x
  port :arb3_src5_arb_req_q => [:arb3, :src5_arb_req_q]
  port :arb3_src5_arb_atom_q => [:arb3, :src5_arb_atom_q]
  port :arb3_src4_arb_req_q => [:arb3, :src4_arb_req_q]
  port :arb3_src4_arb_atom_q => [:arb3, :src4_arb_atom_q]
  port :arb3_src3_arb_req_q => [:arb3, :src3_arb_req_q]
  port :scache3_cpx_atom_bufp3_cq => [:arb3, :src3_arb_atom_q]
  port :arb3_src2_arb_req_q => [:arb3, :src2_arb_req_q]
  port :scache2_cpx_atom_bufpm_cq => [:arb3, :src2_arb_atom_q]
  port :arb3_src1_arb_req_q => [:arb3, :src1_arb_req_q]
  port :scache1_cpx_atom_bufpm_cq => [:arb3, :src1_arb_atom_q]
  port :arb3_src0_arb_req_q => [:arb3, :src0_arb_req_q]
  port :scache0_cpx_atom_bufp1_cq => [:arb3, :src0_arb_atom_q]
  port :se_buf5_middle => [:arb3, :se]
  port :cpx_arb2_so_1 => [:arb3, :scan_in]
  port :rst_l_buf5_middle => [:arb3, :reset_l]
  port :rclk => [:arb3, :rclk]
  port :adbginit_l_buf5_middle => [:arb3, :adbginit_l]

  instance :arb4, CcxArbc
  port [:arb4, :scan_out] => :cpx_arb4_so_1
  port [:arb4, :ccx_dest_data_rdy_x] => :cpx_spc4_data_rdy_cx
  port [:arb4, :arb_src4_grant_a] => :arb4_arb_src4_grant_a
  port [:arb4, :arb_src3_grant_a] => :arb4_arb_src3_grant_a
  port [:arb4, :arb_src2_grant_a] => :arb4_arb_src2_grant_a
  port [:arb4, :arb_src1_grant_a] => :arb4_arb_src1_grant_a
  port [:arb4, :arb_src0_grant_a] => :arb4_arb_src0_grant_a
  port [:arb4, :arb_dp_grant_a] => :arb4_arb_dp_grant_a
  port [:arb4, :arb_dp_q0_hold_a] => :arb4_arb_dp_q0_hold_a
  port [:arb4, :arb_dp_qsel0_a] => :arb4_arb_dp_qsel0_a
  port [:arb4, :arb_dp_qsel1_a] => :arb4_arb_dp_qsel1_a
  port [:arb4, :arb_dp_shift_x] => :arb4_arb_dp_shift_x
  port :arb4_src5_arb_req_q => [:arb4, :src5_arb_req_q]
  port :arb4_src5_arb_atom_q => [:arb4, :src5_arb_atom_q]
  port :arb4_src4_arb_req_q => [:arb4, :src4_arb_req_q]
  port :arb4_src4_arb_atom_q => [:arb4, :src4_arb_atom_q]
  port :arb4_src3_arb_req_q => [:arb4, :src3_arb_req_q]
  port :scache3_cpx_atom_bufp3_cq => [:arb4, :src3_arb_atom_q]
  port :arb4_src2_arb_req_q => [:arb4, :src2_arb_req_q]
  port :scache2_cpx_atom_bufpm_cq => [:arb4, :src2_arb_atom_q]
  port :arb4_src1_arb_req_q => [:arb4, :src1_arb_req_q]
  port :scache1_cpx_atom_bufpm_cq => [:arb4, :src1_arb_atom_q]
  port :arb4_src0_arb_req_q => [:arb4, :src0_arb_req_q]
  port :scache0_cpx_atom_bufp1_cq => [:arb4, :src0_arb_atom_q]
  port :se_buf4_middle => [:arb4, :se]
  port :cpx_arb3_so_1 => [:arb4, :scan_in]
  port :rst_l_buf4_middle => [:arb4, :reset_l]
  port :rclk => [:arb4, :rclk]
  port :adbginit_l_buf4_middle => [:arb4, :adbginit_l]

  instance :arb5, CcxArbc
  port [:arb5, :scan_out] => :cpx_arb5_so_1
  port [:arb5, :ccx_dest_data_rdy_x] => :cpx_spc5_data_rdy_cx
  port [:arb5, :arb_src4_grant_a] => :arb5_arb_src4_grant_a
  port [:arb5, :arb_src3_grant_a] => :arb5_arb_src3_grant_a
  port [:arb5, :arb_src2_grant_a] => :arb5_arb_src2_grant_a
  port [:arb5, :arb_src1_grant_a] => :arb5_arb_src1_grant_a
  port [:arb5, :arb_src0_grant_a] => :arb5_arb_src0_grant_a
  port [:arb5, :arb_dp_grant_a] => :arb5_arb_dp_grant_a
  port [:arb5, :arb_dp_q0_hold_a] => :arb5_arb_dp_q0_hold_a
  port [:arb5, :arb_dp_qsel0_a] => :arb5_arb_dp_qsel0_a
  port [:arb5, :arb_dp_qsel1_a] => :arb5_arb_dp_qsel1_a
  port [:arb5, :arb_dp_shift_x] => :arb5_arb_dp_shift_x
  port :arb5_src5_arb_req_q => [:arb5, :src5_arb_req_q]
  port :arb5_src5_arb_atom_q => [:arb5, :src5_arb_atom_q]
  port :arb5_src4_arb_req_q => [:arb5, :src4_arb_req_q]
  port :arb5_src4_arb_atom_q => [:arb5, :src4_arb_atom_q]
  port :arb5_src3_arb_req_q => [:arb5, :src3_arb_req_q]
  port :scache3_cpx_atom_bufp3_cq => [:arb5, :src3_arb_atom_q]
  port :arb5_src2_arb_req_q => [:arb5, :src2_arb_req_q]
  port :scache2_cpx_atom_bufpm_cq => [:arb5, :src2_arb_atom_q]
  port :arb5_src1_arb_req_q => [:arb5, :src1_arb_req_q]
  port :scache1_cpx_atom_bufpm_cq => [:arb5, :src1_arb_atom_q]
  port :arb5_src0_arb_req_q => [:arb5, :src0_arb_req_q]
  port :scache0_cpx_atom_bufp1_cq => [:arb5, :src0_arb_atom_q]
  port :se_buf4_middle => [:arb5, :se]
  port :cpx_arb4_so_1 => [:arb5, :scan_in]
  port :rst_l_buf4_middle => [:arb5, :reset_l]
  port :rclk => [:arb5, :rclk]
  port :adbginit_l_buf4_middle => [:arb5, :adbginit_l]

  instance :arb6, CcxArbc
  port [:arb6, :scan_out] => :cpx_arb6_so_1
  port [:arb6, :ccx_dest_data_rdy_x] => :cpx_spc6_data_rdy_cx
  port [:arb6, :arb_src4_grant_a] => :arb6_arb_src4_grant_a
  port [:arb6, :arb_src3_grant_a] => :arb6_arb_src3_grant_a
  port [:arb6, :arb_src2_grant_a] => :arb6_arb_src2_grant_a
  port [:arb6, :arb_src1_grant_a] => :arb6_arb_src1_grant_a
  port [:arb6, :arb_src0_grant_a] => :arb6_arb_src0_grant_a
  port [:arb6, :arb_dp_grant_a] => :arb6_arb_dp_grant_a
  port [:arb6, :arb_dp_q0_hold_a] => :arb6_arb_dp_q0_hold_a
  port [:arb6, :arb_dp_qsel0_a] => :arb6_arb_dp_qsel0_a
  port [:arb6, :arb_dp_qsel1_a] => :arb6_arb_dp_qsel1_a
  port [:arb6, :arb_dp_shift_x] => :arb6_arb_dp_shift_x
  port :arb6_src5_arb_req_q => [:arb6, :src5_arb_req_q]
  port :arb6_src5_arb_atom_q => [:arb6, :src5_arb_atom_q]
  port :arb6_src4_arb_req_q => [:arb6, :src4_arb_req_q]
  port :arb6_src4_arb_atom_q => [:arb6, :src4_arb_atom_q]
  port :arb6_src3_arb_req_q => [:arb6, :src3_arb_req_q]
  port :scache3_cpx_atom_bufp3_cq => [:arb6, :src3_arb_atom_q]
  port :arb6_src2_arb_req_q => [:arb6, :src2_arb_req_q]
  port :scache2_cpx_atom_bufpm_cq => [:arb6, :src2_arb_atom_q]
  port :arb6_src1_arb_req_q => [:arb6, :src1_arb_req_q]
  port :scache1_cpx_atom_bufpm_cq => [:arb6, :src1_arb_atom_q]
  port :arb6_src0_arb_req_q => [:arb6, :src0_arb_req_q]
  port :scache0_cpx_atom_bufp1_cq => [:arb6, :src0_arb_atom_q]
  port :se_buf3_middle => [:arb6, :se]
  port :cpx_arb5_so_1 => [:arb6, :scan_in]
  port :rst_l_buf3_middle => [:arb6, :reset_l]
  port :rclk => [:arb6, :rclk]
  port :adbginit_l_buf3_middle => [:arb6, :adbginit_l]

  instance :arb7, CcxArbc
  port [:arb7, :scan_out] => :cpx_arb7_so_1
  port [:arb7, :ccx_dest_data_rdy_x] => :cpx_spc7_data_rdy_cx
  port [:arb7, :arb_src4_grant_a] => :arb7_arb_src4_grant_a
  port [:arb7, :arb_src3_grant_a] => :arb7_arb_src3_grant_a
  port [:arb7, :arb_src2_grant_a] => :arb7_arb_src2_grant_a
  port [:arb7, :arb_src1_grant_a] => :arb7_arb_src1_grant_a
  port [:arb7, :arb_src0_grant_a] => :arb7_arb_src0_grant_a
  port [:arb7, :arb_dp_grant_a] => :arb7_arb_dp_grant_a
  port [:arb7, :arb_dp_q0_hold_a] => :arb7_arb_dp_q0_hold_a
  port [:arb7, :arb_dp_qsel0_a] => :arb7_arb_dp_qsel0_a
  port [:arb7, :arb_dp_qsel1_a] => :arb7_arb_dp_qsel1_a
  port [:arb7, :arb_dp_shift_x] => :arb7_arb_dp_shift_x
  port :arb7_src5_arb_req_q => [:arb7, :src5_arb_req_q]
  port :arb7_src5_arb_atom_q => [:arb7, :src5_arb_atom_q]
  port :arb7_src4_arb_req_q => [:arb7, :src4_arb_req_q]
  port :arb7_src4_arb_atom_q => [:arb7, :src4_arb_atom_q]
  port :arb7_src3_arb_req_q => [:arb7, :src3_arb_req_q]
  port :scache3_cpx_atom_bufp3_cq => [:arb7, :src3_arb_atom_q]
  port :arb7_src2_arb_req_q => [:arb7, :src2_arb_req_q]
  port :scache2_cpx_atom_bufpm_cq => [:arb7, :src2_arb_atom_q]
  port :arb7_src1_arb_req_q => [:arb7, :src1_arb_req_q]
  port :scache1_cpx_atom_bufpm_cq => [:arb7, :src1_arb_atom_q]
  port :arb7_src0_arb_req_q => [:arb7, :src0_arb_req_q]
  port :scache0_cpx_atom_bufp1_cq => [:arb7, :src0_arb_atom_q]
  port :se_buf3_middle => [:arb7, :se]
  port :cpx_arb6_so_1 => [:arb7, :scan_in]
  port :rst_l_buf3_middle => [:arb7, :reset_l]
  port :rclk => [:arb7, :rclk]
  port :adbginit_l_buf3_middle => [:arb7, :adbginit_l]

  instance :buf_top, CpxBufTop
  port [:buf_top, :sctag3_cpx_data_buf_ca] => :buf_top_sctag3_cpx_data_buf_ca
  port [:buf_top, :sctag2_cpx_data_buf_ca] => :buf_top_sctag2_cpx_data_buf_ca
  port [:buf_top, :sctag1_cpx_data_buf_ca] => :buf_top_sctag1_cpx_data_buf_ca
  port [:buf_top, :sctag0_cpx_data_buf_ca] => :buf_top_sctag0_cpx_data_buf_ca
  port [:buf_top, :scache3_cpx_req_bufp3_cq] => :buf_top_scache3_cpx_req_bufp3_cq
  port [:buf_top, :scache3_cpx_atom_bufp3_cq] => :scache3_cpx_atom_bufp3_cq
  port [:buf_top, :scache2_cpx_req_bufpm_cq] => :buf_top_scache2_cpx_req_bufpm_cq
  port [:buf_top, :scache2_cpx_atom_bufpm_cq] => :scache2_cpx_atom_bufpm_cq
  port [:buf_top, :scache1_cpx_req_bufpm_cq] => :buf_top_scache1_cpx_req_bufpm_cq
  port [:buf_top, :scache1_cpx_atom_bufpm_cq] => :scache1_cpx_atom_bufpm_cq
  port [:buf_top, :scache0_cpx_req_bufp1_cq] => :buf_top_scache0_cpx_req_bufp1_cq
  port [:buf_top, :scache0_cpx_atom_bufp1_cq] => :scache0_cpx_atom_bufp1_cq
  port [:buf_top, :pt1_so_1] => :pt1_so_1
  port [:buf_top, :io_cpx_req_bufp3_cq] => :buf_top_io_cpx_req_bufp3_cq
  port [:buf_top, :io_cpx_req_buf1_io_cq] => :buf_top_io_cpx_req_buf1_io_cq
  port [:buf_top, :io_cpx_data_buf1_ca2] => :buf_top_io_cpx_data_buf1_ca2
  port [:buf_top, :fp_cpx_req_bufp1_cq] => :buf_top_fp_cpx_req_bufp1_cq
  port [:buf_top, :fp_cpx_data_buf_ca] => :buf_top_fp_cpx_data_buf_ca
  port [:buf_top, :cpx_spc7_data_rdy_cx2] => :cpx_spc7_data_rdy_cx2
  port [:buf_top, :cpx_spc7_data_cx2] => :buf_top_cpx_spc7_data_cx2
  port [:buf_top, :cpx_spc6_data_rdy_cx2] => :cpx_spc6_data_rdy_cx2
  port [:buf_top, :cpx_spc6_data_cx2] => :buf_top_cpx_spc6_data_cx2
  port [:buf_top, :cpx_spc5_data_rdy_cx2] => :cpx_spc5_data_rdy_cx2
  port [:buf_top, :cpx_spc5_data_cx2] => :buf_top_cpx_spc5_data_cx2
  port [:buf_top, :cpx_spc4_data_rdy_cx2] => :cpx_spc4_data_rdy_cx2
  port [:buf_top, :cpx_spc4_data_cx2] => :buf_top_cpx_spc4_data_cx2
  port [:buf_top, :cpx_spc3_data_rdy_cx2] => :cpx_spc3_data_rdy_cx2
  port [:buf_top, :cpx_spc3_data_cx2] => :buf_top_cpx_spc3_data_cx2
  port [:buf_top, :cpx_spc2_data_rdy_cx2] => :cpx_spc2_data_rdy_cx2
  port [:buf_top, :cpx_spc2_data_cx2] => :buf_top_cpx_spc2_data_cx2
  port [:buf_top, :cpx_spc1_data_rdy_cx2] => :cpx_spc1_data_rdy_cx2
  port [:buf_top, :cpx_spc1_data_cx2] => :buf_top_cpx_spc1_data_cx2
  port [:buf_top, :cpx_spc0_data_rdy_cx2] => :cpx_spc0_data_rdy_cx2
  port [:buf_top, :cpx_spc0_data_cx2] => :buf_top_cpx_spc0_data_cx2
  port [:buf_top, :cpx_scache3_grant_cx] => :buf_top_cpx_scache3_grant_cx
  port [:buf_top, :cpx_scache2_grant_cx] => :buf_top_cpx_scache2_grant_cx
  port [:buf_top, :cpx_scache1_grant_cx] => :buf_top_cpx_scache1_grant_cx
  port [:buf_top, :cpx_scache0_grant_cx] => :buf_top_cpx_scache0_grant_cx
  port [:buf_top, :cpx_io_grant_cx2] => :buf_top_cpx_io_grant_cx2
  port [:buf_top, :cpx_buf_top_pt0_so_1] => :cpx_buf_top_pt0_so_1
  port [:buf_top, :arbcp7_cpxdp_shift_cx] => :buf_top_arbcp7_cpxdp_shift_cx
  port [:buf_top, :arbcp7_cpxdp_qsel1_ca_l] => :buf_top_arbcp7_cpxdp_qsel1_ca_l
  port [:buf_top, :arbcp7_cpxdp_qsel0_ca] => :buf_top_arbcp7_cpxdp_qsel0_ca
  port [:buf_top, :arbcp7_cpxdp_q0_hold_ca_l] => :buf_top_arbcp7_cpxdp_q0_hold_ca_l
  port [:buf_top, :arbcp7_cpxdp_grant_ca] => :buf_top_arbcp7_cpxdp_grant_ca
  port [:buf_top, :arbcp6_cpxdp_shift_cx] => :buf_top_arbcp6_cpxdp_shift_cx
  port [:buf_top, :arbcp6_cpxdp_qsel1_ca_l] => :buf_top_arbcp6_cpxdp_qsel1_ca_l
  port [:buf_top, :arbcp6_cpxdp_qsel0_ca] => :buf_top_arbcp6_cpxdp_qsel0_ca
  port [:buf_top, :arbcp6_cpxdp_q0_hold_ca_l] => :buf_top_arbcp6_cpxdp_q0_hold_ca_l
  port [:buf_top, :arbcp6_cpxdp_grant_ca] => :buf_top_arbcp6_cpxdp_grant_ca
  port [:buf_top, :arbcp5_cpxdp_shift_cx] => :buf_top_arbcp5_cpxdp_shift_cx
  port [:buf_top, :arbcp5_cpxdp_qsel1_ca_l] => :buf_top_arbcp5_cpxdp_qsel1_ca_l
  port [:buf_top, :arbcp5_cpxdp_qsel0_ca] => :buf_top_arbcp5_cpxdp_qsel0_ca
  port [:buf_top, :arbcp5_cpxdp_q0_hold_ca_l] => :buf_top_arbcp5_cpxdp_q0_hold_ca_l
  port [:buf_top, :arbcp5_cpxdp_grant_ca] => :buf_top_arbcp5_cpxdp_grant_ca
  port [:buf_top, :arbcp4_cpxdp_shift_cx] => :buf_top_arbcp4_cpxdp_shift_cx
  port [:buf_top, :arbcp4_cpxdp_qsel1_ca_l] => :buf_top_arbcp4_cpxdp_qsel1_ca_l
  port [:buf_top, :arbcp4_cpxdp_qsel0_ca] => :buf_top_arbcp4_cpxdp_qsel0_ca
  port [:buf_top, :arbcp4_cpxdp_q0_hold_ca_l] => :buf_top_arbcp4_cpxdp_q0_hold_ca_l
  port [:buf_top, :arbcp4_cpxdp_grant_ca] => :buf_top_arbcp4_cpxdp_grant_ca
  port [:buf_top, :arbcp3_cpxdp_shift_cx] => :buf_top_arbcp3_cpxdp_shift_cx
  port [:buf_top, :arbcp3_cpxdp_qsel1_ca_l] => :buf_top_arbcp3_cpxdp_qsel1_ca_l
  port [:buf_top, :arbcp3_cpxdp_qsel0_ca] => :buf_top_arbcp3_cpxdp_qsel0_ca
  port [:buf_top, :arbcp3_cpxdp_q0_hold_ca_l] => :buf_top_arbcp3_cpxdp_q0_hold_ca_l
  port [:buf_top, :arbcp3_cpxdp_grant_ca] => :buf_top_arbcp3_cpxdp_grant_ca
  port [:buf_top, :arbcp2_cpxdp_shift_cx] => :buf_top_arbcp2_cpxdp_shift_cx
  port [:buf_top, :arbcp2_cpxdp_qsel1_ca_l] => :buf_top_arbcp2_cpxdp_qsel1_ca_l
  port [:buf_top, :arbcp2_cpxdp_qsel0_ca] => :buf_top_arbcp2_cpxdp_qsel0_ca
  port [:buf_top, :arbcp2_cpxdp_q0_hold_ca_l] => :buf_top_arbcp2_cpxdp_q0_hold_ca_l
  port [:buf_top, :arbcp2_cpxdp_grant_ca] => :buf_top_arbcp2_cpxdp_grant_ca
  port [:buf_top, :arbcp1_cpxdp_shift_cx] => :buf_top_arbcp1_cpxdp_shift_cx
  port [:buf_top, :arbcp1_cpxdp_qsel1_ca_l] => :buf_top_arbcp1_cpxdp_qsel1_ca_l
  port [:buf_top, :arbcp1_cpxdp_qsel0_ca] => :buf_top_arbcp1_cpxdp_qsel0_ca
  port [:buf_top, :arbcp1_cpxdp_q0_hold_ca_l] => :buf_top_arbcp1_cpxdp_q0_hold_ca_l
  port [:buf_top, :arbcp1_cpxdp_grant_ca] => :buf_top_arbcp1_cpxdp_grant_ca
  port [:buf_top, :arbcp0_cpxdp_shift_cx] => :buf_top_arbcp0_cpxdp_shift_cx
  port [:buf_top, :arbcp0_cpxdp_qsel1_ca_l] => :buf_top_arbcp0_cpxdp_qsel1_ca_l
  port [:buf_top, :arbcp0_cpxdp_qsel0_ca] => :buf_top_arbcp0_cpxdp_qsel0_ca
  port [:buf_top, :arbcp0_cpxdp_q0_hold_ca_l] => :buf_top_arbcp0_cpxdp_q0_hold_ca_l
  port [:buf_top, :arbcp0_cpxdp_grant_ca] => :buf_top_arbcp0_cpxdp_grant_ca
  port :cpx_dp_half_array_even_so_1 => [:buf_top, :si_1]
  port :se_buf4_top => [:buf_top, :se_buf4_top]
  port :se_buf4_bottom => [:buf_top, :se_buf4_bottom]
  port :se_buf3_top => [:buf_top, :se_buf3_top]
  port :se_buf2_top => [:buf_top, :se_buf2_top]
  port :se_buf2_bottom => [:buf_top, :se_buf2_bottom]
  port :se_buf0_middle => [:buf_top, :se_buf0_middle]
  port :sctag3_cpx_data_ca => [:buf_top, :sctag3_cpx_data_ca]
  port :sctag2_cpx_data_ca => [:buf_top, :sctag2_cpx_data_ca]
  port :sctag1_cpx_data_ca => [:buf_top, :sctag1_cpx_data_ca]
  port :sctag0_cpx_data_ca => [:buf_top, :sctag0_cpx_data_ca]
  port :sctag3_cpx_req_cq => [:buf_top, :scache3_cpx_req_cq]
  port :sctag3_cpx_atom_cq => [:buf_top, :scache3_cpx_atom_cq]
  port :sctag2_cpx_req_cq => [:buf_top, :scache2_cpx_req_cq]
  port :sctag2_cpx_atom_cq => [:buf_top, :scache2_cpx_atom_cq]
  port :sctag1_cpx_req_cq => [:buf_top, :scache1_cpx_req_cq]
  port :sctag1_cpx_atom_cq => [:buf_top, :scache1_cpx_atom_cq]
  port :sctag0_cpx_req_cq => [:buf_top, :scache0_cpx_req_cq]
  port :sctag0_cpx_atom_cq => [:buf_top, :scache0_cpx_atom_cq]
  port :rclk => [:buf_top, :rclk]
  port :pcx_scache2_dat_px2_so_1 => [:buf_top, :pcx_scache2_dat_px2_so_1]
  port :io_cpx_req_cq => [:buf_top, :io_cpx_req_cq]
  port :io_cpx_data_ca => [:buf_top, :io_cpx_data_ca]
  port :fp_cpx_req_cq => [:buf_top, :fp_cpx_req_cq]
  port :fp_cpx_data_ca => [:buf_top, :fp_cpx_data_ca]
  port :cpx_spc7_data_rdy_cx => [:buf_top, :cpx_spc7_data_rdy_cx]
  port :cpx_spc7_data_cx_l => [:buf_top, :cpx_spc7_data_cx_l]
  port :cpx_spc6_data_rdy_cx => [:buf_top, :cpx_spc6_data_rdy_cx]
  port :cpx_spc6_data_cx_l => [:buf_top, :cpx_spc6_data_cx_l]
  port :cpx_spc5_data_rdy_cx => [:buf_top, :cpx_spc5_data_rdy_cx]
  port :cpx_spc5_data_cx_l => [:buf_top, :cpx_spc5_data_cx_l]
  port :cpx_spc4_data_rdy_cx => [:buf_top, :cpx_spc4_data_rdy_cx]
  port :cpx_spc4_data_cx_l => [:buf_top, :cpx_spc4_data_cx_l]
  port :cpx_spc3_data_rdy_cx => [:buf_top, :cpx_spc3_data_rdy_cx]
  port :cpx_spc3_data_cx_l => [:buf_top, :cpx_spc3_data_cx_l]
  port :cpx_spc2_data_rdy_cx => [:buf_top, :cpx_spc2_data_rdy_cx]
  port :cpx_spc2_data_cx_l => [:buf_top, :cpx_spc2_data_cx_l]
  port :cpx_spc1_data_rdy_cx => [:buf_top, :cpx_spc1_data_rdy_cx]
  port :cpx_spc1_data_cx_l => [:buf_top, :cpx_spc1_data_cx_l]
  port :cpx_spc0_data_rdy_cx => [:buf_top, :cpx_spc0_data_rdy_cx]
  port :cpx_spc0_data_cx_l => [:buf_top, :cpx_spc0_data_cx_l]
  port :cpx_scache3_grant_ca => [:buf_top, :cpx_scache3_grant_ca]
  port :cpx_scache2_grant_ca => [:buf_top, :cpx_scache2_grant_ca]
  port :cpx_scache1_grant_ca => [:buf_top, :cpx_scache1_grant_ca]
  port :cpx_scache0_grant_ca => [:buf_top, :cpx_scache0_grant_ca]
  port :cpx_io_grant_ca => [:buf_top, :cpx_io_grant_ca]
  port :arbcp7_cpxdp_shift_arbbf_cx => [:buf_top, :arbcp7_cpxdp_shift_arbbf_cx]
  port :arbcp7_cpxdp_qsel1_arbbf_ca => [:buf_top, :arbcp7_cpxdp_qsel1_arbbf_ca_l]
  port :arbcp7_cpxdp_qsel0_arbbf_ca => [:buf_top, :arbcp7_cpxdp_qsel0_arbbf_ca]
  port :arbcp7_cpxdp_q0_hold_arbbf_ca => [:buf_top, :arbcp7_cpxdp_q0_hold_arbbf_ca_l]
  port :arbcp7_cpxdp_grant_arbbf_ca => [:buf_top, :arbcp7_cpxdp_grant_arbbf_ca]
  port :arbcp6_cpxdp_shift_arbbf_cx => [:buf_top, :arbcp6_cpxdp_shift_arbbf_cx]
  port :arbcp6_cpxdp_qsel1_arbbf_ca => [:buf_top, :arbcp6_cpxdp_qsel1_arbbf_ca_l]
  port :arbcp6_cpxdp_qsel0_arbbf_ca => [:buf_top, :arbcp6_cpxdp_qsel0_arbbf_ca]
  port :arbcp6_cpxdp_q0_hold_arbbf_ca => [:buf_top, :arbcp6_cpxdp_q0_hold_arbbf_ca_l]
  port :arbcp6_cpxdp_grant_arbbf_ca => [:buf_top, :arbcp6_cpxdp_grant_arbbf_ca]
  port :arbcp5_cpxdp_shift_arbbf_cx => [:buf_top, :arbcp5_cpxdp_shift_arbbf_cx]
  port :arbcp5_cpxdp_qsel1_arbbf_ca => [:buf_top, :arbcp5_cpxdp_qsel1_arbbf_ca_l]
  port :arbcp5_cpxdp_qsel0_arbbf_ca => [:buf_top, :arbcp5_cpxdp_qsel0_arbbf_ca]
  port :arbcp5_cpxdp_q0_hold_arbbf_ca => [:buf_top, :arbcp5_cpxdp_q0_hold_arbbf_ca_l]
  port :arbcp5_cpxdp_grant_arbbf_ca => [:buf_top, :arbcp5_cpxdp_grant_arbbf_ca]
  port :arbcp4_cpxdp_shift_arbbf_cx => [:buf_top, :arbcp4_cpxdp_shift_arbbf_cx]
  port :arbcp4_cpxdp_qsel1_arbbf_ca => [:buf_top, :arbcp4_cpxdp_qsel1_arbbf_ca_l]
  port :arbcp4_cpxdp_qsel0_arbbf_ca => [:buf_top, :arbcp4_cpxdp_qsel0_arbbf_ca]
  port :arbcp4_cpxdp_q0_hold_arbbf_ca => [:buf_top, :arbcp4_cpxdp_q0_hold_arbbf_ca_l]
  port :arbcp4_cpxdp_grant_arbbf_ca => [:buf_top, :arbcp4_cpxdp_grant_arbbf_ca]
  port :arbcp3_cpxdp_shift_arbbf_cx => [:buf_top, :arbcp3_cpxdp_shift_arbbf_cx]
  port :arbcp3_cpxdp_qsel1_arbbf_ca => [:buf_top, :arbcp3_cpxdp_qsel1_arbbf_ca_l]
  port :arbcp3_cpxdp_qsel0_arbbf_ca => [:buf_top, :arbcp3_cpxdp_qsel0_arbbf_ca]
  port :arbcp3_cpxdp_q0_hold_arbbf_ca => [:buf_top, :arbcp3_cpxdp_q0_hold_arbbf_ca_l]
  port :arbcp3_cpxdp_grant_arbbf_ca => [:buf_top, :arbcp3_cpxdp_grant_arbbf_ca]
  port :arbcp2_cpxdp_shift_arbbf_cx => [:buf_top, :arbcp2_cpxdp_shift_arbbf_cx]
  port :arbcp2_cpxdp_qsel1_arbbf_ca => [:buf_top, :arbcp2_cpxdp_qsel1_arbbf_ca_l]
  port :arbcp2_cpxdp_qsel0_arbbf_ca => [:buf_top, :arbcp2_cpxdp_qsel0_arbbf_ca]
  port :arbcp2_cpxdp_q0_hold_arbbf_ca => [:buf_top, :arbcp2_cpxdp_q0_hold_arbbf_ca_l]
  port :arbcp2_cpxdp_grant_arbbf_ca => [:buf_top, :arbcp2_cpxdp_grant_arbbf_ca]
  port :arbcp1_cpxdp_shift_arbbf_cx => [:buf_top, :arbcp1_cpxdp_shift_arbbf_cx]
  port :arbcp1_cpxdp_qsel1_arbbf_ca => [:buf_top, :arbcp1_cpxdp_qsel1_arbbf_ca_l]
  port :arbcp1_cpxdp_qsel0_arbbf_ca => [:buf_top, :arbcp1_cpxdp_qsel0_arbbf_ca]
  port :arbcp1_cpxdp_q0_hold_arbbf_ca => [:buf_top, :arbcp1_cpxdp_q0_hold_arbbf_ca_l]
  port :arbcp1_cpxdp_grant_arbbf_ca => [:buf_top, :arbcp1_cpxdp_grant_arbbf_ca]
  port :arbcp0_cpxdp_shift_arbbf_cx => [:buf_top, :arbcp0_cpxdp_shift_arbbf_cx]
  port :arbcp0_cpxdp_qsel1_arbbf_ca => [:buf_top, :arbcp0_cpxdp_qsel1_arbbf_ca_l]
  port :arbcp0_cpxdp_qsel0_arbbf_ca => [:buf_top, :arbcp0_cpxdp_qsel0_arbbf_ca]
  port :arbcp0_cpxdp_q0_hold_arbbf_ca => [:buf_top, :arbcp0_cpxdp_q0_hold_arbbf_ca_l]
  port :arbcp0_cpxdp_grant_arbbf_ca => [:buf_top, :arbcp0_cpxdp_grant_arbbf_ca]

  behavior do
    cpx_spc7_data_cx_l <= cpx_dp_array_cpx_spc7_data_cx_l
    cpx_spc6_data_cx_l <= cpx_dp_array_cpx_spc6_data_cx_l
    cpx_spc5_data_cx_l <= cpx_dp_array_cpx_spc5_data_cx_l
    cpx_spc4_data_cx_l <= cpx_dp_array_cpx_spc4_data_cx_l
    cpx_spc3_data_cx_l <= cpx_dp_array_cpx_spc3_data_cx_l
    cpx_spc2_data_cx_l <= cpx_dp_array_cpx_spc2_data_cx_l
    cpx_spc1_data_cx_l <= cpx_dp_array_cpx_spc1_data_cx_l
    cpx_spc0_data_cx_l <= cpx_dp_array_cpx_spc0_data_cx_l
    arbcp0_cpxdp_grant_arbbf_ca <= arb0_arb_dp_grant_a
    arbcp0_cpxdp_q0_hold_arbbf_ca <= arb0_arb_dp_q0_hold_a
    arbcp0_cpxdp_qsel0_arbbf_ca <= arb0_arb_dp_qsel0_a
    arbcp0_cpxdp_qsel1_arbbf_ca <= arb0_arb_dp_qsel1_a
    arbcp0_cpxdp_shift_arbbf_cx <= arb0_arb_dp_shift_x
    arb0_src5_arb_req_q <= fp_cpx_req_bufp1_cq[0]
    arb0_src5_arb_atom_q <= lit(0, width: 1)
    arb0_src4_arb_req_q <= io_cpx_req_buf1_io_cq[0]
    arb0_src4_arb_atom_q <= lit(0, width: 1)
    arb0_src3_arb_req_q <= scache3_cpx_req_bufp3_cq[0]
    arb0_src2_arb_req_q <= scache2_cpx_req_bufpm_cq[0]
    arb0_src1_arb_req_q <= scache1_cpx_req_bufpm_cq[0]
    arb0_src0_arb_req_q <= scache0_cpx_req_bufp1_cq[0]
    arbcp1_cpxdp_grant_arbbf_ca <= arb1_arb_dp_grant_a
    arbcp1_cpxdp_q0_hold_arbbf_ca <= arb1_arb_dp_q0_hold_a
    arbcp1_cpxdp_qsel0_arbbf_ca <= arb1_arb_dp_qsel0_a
    arbcp1_cpxdp_qsel1_arbbf_ca <= arb1_arb_dp_qsel1_a
    arbcp1_cpxdp_shift_arbbf_cx <= arb1_arb_dp_shift_x
    arb1_src5_arb_req_q <= fp_cpx_req_bufp1_cq[1]
    arb1_src5_arb_atom_q <= lit(0, width: 1)
    arb1_src4_arb_req_q <= io_cpx_req_buf1_io_cq[1]
    arb1_src4_arb_atom_q <= lit(0, width: 1)
    arb1_src3_arb_req_q <= scache3_cpx_req_bufp3_cq[1]
    arb1_src2_arb_req_q <= scache2_cpx_req_bufpm_cq[1]
    arb1_src1_arb_req_q <= scache1_cpx_req_bufpm_cq[1]
    arb1_src0_arb_req_q <= scache0_cpx_req_bufp1_cq[1]
    arbcp2_cpxdp_grant_arbbf_ca <= arb2_arb_dp_grant_a
    arbcp2_cpxdp_q0_hold_arbbf_ca <= arb2_arb_dp_q0_hold_a
    arbcp2_cpxdp_qsel0_arbbf_ca <= arb2_arb_dp_qsel0_a
    arbcp2_cpxdp_qsel1_arbbf_ca <= arb2_arb_dp_qsel1_a
    arbcp2_cpxdp_shift_arbbf_cx <= arb2_arb_dp_shift_x
    arb2_src5_arb_req_q <= fp_cpx_req_bufp1_cq[2]
    arb2_src5_arb_atom_q <= lit(0, width: 1)
    arb2_src4_arb_req_q <= io_cpx_req_buf1_io_cq[2]
    arb2_src4_arb_atom_q <= lit(0, width: 1)
    arb2_src3_arb_req_q <= scache3_cpx_req_bufp3_cq[2]
    arb2_src2_arb_req_q <= scache2_cpx_req_bufpm_cq[2]
    arb2_src1_arb_req_q <= scache1_cpx_req_bufpm_cq[2]
    arb2_src0_arb_req_q <= scache0_cpx_req_bufp1_cq[2]
    arbcp3_cpxdp_grant_arbbf_ca <= arb3_arb_dp_grant_a
    arbcp3_cpxdp_q0_hold_arbbf_ca <= arb3_arb_dp_q0_hold_a
    arbcp3_cpxdp_qsel0_arbbf_ca <= arb3_arb_dp_qsel0_a
    arbcp3_cpxdp_qsel1_arbbf_ca <= arb3_arb_dp_qsel1_a
    arbcp3_cpxdp_shift_arbbf_cx <= arb3_arb_dp_shift_x
    arb3_src5_arb_req_q <= fp_cpx_req_bufp1_cq[3]
    arb3_src5_arb_atom_q <= lit(0, width: 1)
    arb3_src4_arb_req_q <= io_cpx_req_buf1_io_cq[3]
    arb3_src4_arb_atom_q <= lit(0, width: 1)
    arb3_src3_arb_req_q <= scache3_cpx_req_bufp3_cq[3]
    arb3_src2_arb_req_q <= scache2_cpx_req_bufpm_cq[3]
    arb3_src1_arb_req_q <= scache1_cpx_req_bufpm_cq[3]
    arb3_src0_arb_req_q <= scache0_cpx_req_bufp1_cq[3]
    arbcp4_cpxdp_grant_arbbf_ca <= arb4_arb_dp_grant_a
    arbcp4_cpxdp_q0_hold_arbbf_ca <= arb4_arb_dp_q0_hold_a
    arbcp4_cpxdp_qsel0_arbbf_ca <= arb4_arb_dp_qsel0_a
    arbcp4_cpxdp_qsel1_arbbf_ca <= arb4_arb_dp_qsel1_a
    arbcp4_cpxdp_shift_arbbf_cx <= arb4_arb_dp_shift_x
    arb4_src5_arb_req_q <= fp_cpx_req_bufp1_cq[4]
    arb4_src5_arb_atom_q <= lit(0, width: 1)
    arb4_src4_arb_req_q <= io_cpx_req_buf1_io_cq[4]
    arb4_src4_arb_atom_q <= lit(0, width: 1)
    arb4_src3_arb_req_q <= scache3_cpx_req_bufp3_cq[4]
    arb4_src2_arb_req_q <= scache2_cpx_req_bufpm_cq[4]
    arb4_src1_arb_req_q <= scache1_cpx_req_bufpm_cq[4]
    arb4_src0_arb_req_q <= scache0_cpx_req_bufp1_cq[4]
    arbcp5_cpxdp_grant_arbbf_ca <= arb5_arb_dp_grant_a
    arbcp5_cpxdp_q0_hold_arbbf_ca <= arb5_arb_dp_q0_hold_a
    arbcp5_cpxdp_qsel0_arbbf_ca <= arb5_arb_dp_qsel0_a
    arbcp5_cpxdp_qsel1_arbbf_ca <= arb5_arb_dp_qsel1_a
    arbcp5_cpxdp_shift_arbbf_cx <= arb5_arb_dp_shift_x
    arb5_src5_arb_req_q <= fp_cpx_req_bufp1_cq[5]
    arb5_src5_arb_atom_q <= lit(0, width: 1)
    arb5_src4_arb_req_q <= io_cpx_req_buf1_io_cq[5]
    arb5_src4_arb_atom_q <= lit(0, width: 1)
    arb5_src3_arb_req_q <= scache3_cpx_req_bufp3_cq[5]
    arb5_src2_arb_req_q <= scache2_cpx_req_bufpm_cq[5]
    arb5_src1_arb_req_q <= scache1_cpx_req_bufpm_cq[5]
    arb5_src0_arb_req_q <= scache0_cpx_req_bufp1_cq[5]
    arbcp6_cpxdp_grant_arbbf_ca <= arb6_arb_dp_grant_a
    arbcp6_cpxdp_q0_hold_arbbf_ca <= arb6_arb_dp_q0_hold_a
    arbcp6_cpxdp_qsel0_arbbf_ca <= arb6_arb_dp_qsel0_a
    arbcp6_cpxdp_qsel1_arbbf_ca <= arb6_arb_dp_qsel1_a
    arbcp6_cpxdp_shift_arbbf_cx <= arb6_arb_dp_shift_x
    arb6_src5_arb_req_q <= fp_cpx_req_bufp1_cq[6]
    arb6_src5_arb_atom_q <= lit(0, width: 1)
    arb6_src4_arb_req_q <= io_cpx_req_buf1_io_cq[6]
    arb6_src4_arb_atom_q <= lit(0, width: 1)
    arb6_src3_arb_req_q <= scache3_cpx_req_bufp3_cq[6]
    arb6_src2_arb_req_q <= scache2_cpx_req_bufpm_cq[6]
    arb6_src1_arb_req_q <= scache1_cpx_req_bufpm_cq[6]
    arb6_src0_arb_req_q <= scache0_cpx_req_bufp1_cq[6]
    arbcp7_cpxdp_grant_arbbf_ca <= arb7_arb_dp_grant_a
    arbcp7_cpxdp_q0_hold_arbbf_ca <= arb7_arb_dp_q0_hold_a
    arbcp7_cpxdp_qsel0_arbbf_ca <= arb7_arb_dp_qsel0_a
    arbcp7_cpxdp_qsel1_arbbf_ca <= arb7_arb_dp_qsel1_a
    arbcp7_cpxdp_shift_arbbf_cx <= arb7_arb_dp_shift_x
    arb7_src5_arb_req_q <= fp_cpx_req_bufp1_cq[7]
    arb7_src5_arb_atom_q <= lit(0, width: 1)
    arb7_src4_arb_req_q <= io_cpx_req_buf1_io_cq[7]
    arb7_src4_arb_atom_q <= lit(0, width: 1)
    arb7_src3_arb_req_q <= scache3_cpx_req_bufp3_cq[7]
    arb7_src2_arb_req_q <= scache2_cpx_req_bufpm_cq[7]
    arb7_src1_arb_req_q <= scache1_cpx_req_bufpm_cq[7]
    arb7_src0_arb_req_q <= scache0_cpx_req_bufp1_cq[7]
    sctag3_cpx_data_buf_ca <= buf_top_sctag3_cpx_data_buf_ca
    sctag2_cpx_data_buf_ca <= buf_top_sctag2_cpx_data_buf_ca
    sctag1_cpx_data_buf_ca <= buf_top_sctag1_cpx_data_buf_ca
    sctag0_cpx_data_buf_ca <= buf_top_sctag0_cpx_data_buf_ca
    scache3_cpx_req_bufp3_cq <= buf_top_scache3_cpx_req_bufp3_cq
    scache2_cpx_req_bufpm_cq <= buf_top_scache2_cpx_req_bufpm_cq
    scache1_cpx_req_bufpm_cq <= buf_top_scache1_cpx_req_bufpm_cq
    scache0_cpx_req_bufp1_cq <= buf_top_scache0_cpx_req_bufp1_cq
    io_cpx_req_bufp3_cq <= buf_top_io_cpx_req_bufp3_cq
    io_cpx_req_buf1_io_cq <= buf_top_io_cpx_req_buf1_io_cq
    io_cpx_data_buf1_ca2 <= buf_top_io_cpx_data_buf1_ca2
    fp_cpx_req_bufp1_cq <= buf_top_fp_cpx_req_bufp1_cq
    fp_cpx_data_buf_ca <= buf_top_fp_cpx_data_buf_ca
    cpx_spc7_data_cx2 <= buf_top_cpx_spc7_data_cx2
    cpx_spc6_data_cx2 <= buf_top_cpx_spc6_data_cx2
    cpx_spc5_data_cx2 <= buf_top_cpx_spc5_data_cx2
    cpx_spc4_data_cx2 <= buf_top_cpx_spc4_data_cx2
    cpx_spc3_data_cx2 <= buf_top_cpx_spc3_data_cx2
    cpx_spc2_data_cx2 <= buf_top_cpx_spc2_data_cx2
    cpx_spc1_data_cx2 <= buf_top_cpx_spc1_data_cx2
    cpx_spc0_data_cx2 <= buf_top_cpx_spc0_data_cx2
    cpx_sctag3_grant_cx <= buf_top_cpx_scache3_grant_cx
    cpx_sctag2_grant_cx <= buf_top_cpx_scache2_grant_cx
    cpx_sctag1_grant_cx <= buf_top_cpx_scache1_grant_cx
    cpx_sctag0_grant_cx <= buf_top_cpx_scache0_grant_cx
    cpx_io_grant_cx2 <= buf_top_cpx_io_grant_cx2
    arbcp7_cpxdp_shift_cx <= buf_top_arbcp7_cpxdp_shift_cx
    arbcp7_cpxdp_qsel1_ca_l <= buf_top_arbcp7_cpxdp_qsel1_ca_l
    arbcp7_cpxdp_qsel0_ca <= buf_top_arbcp7_cpxdp_qsel0_ca
    arbcp7_cpxdp_q0_hold_ca_l <= buf_top_arbcp7_cpxdp_q0_hold_ca_l
    arbcp7_cpxdp_grant_ca <= buf_top_arbcp7_cpxdp_grant_ca
    arbcp6_cpxdp_shift_cx <= buf_top_arbcp6_cpxdp_shift_cx
    arbcp6_cpxdp_qsel1_ca_l <= buf_top_arbcp6_cpxdp_qsel1_ca_l
    arbcp6_cpxdp_qsel0_ca <= buf_top_arbcp6_cpxdp_qsel0_ca
    arbcp6_cpxdp_q0_hold_ca_l <= buf_top_arbcp6_cpxdp_q0_hold_ca_l
    arbcp6_cpxdp_grant_ca <= buf_top_arbcp6_cpxdp_grant_ca
    arbcp5_cpxdp_shift_cx <= buf_top_arbcp5_cpxdp_shift_cx
    arbcp5_cpxdp_qsel1_ca_l <= buf_top_arbcp5_cpxdp_qsel1_ca_l
    arbcp5_cpxdp_qsel0_ca <= buf_top_arbcp5_cpxdp_qsel0_ca
    arbcp5_cpxdp_q0_hold_ca_l <= buf_top_arbcp5_cpxdp_q0_hold_ca_l
    arbcp5_cpxdp_grant_ca <= buf_top_arbcp5_cpxdp_grant_ca
    arbcp4_cpxdp_shift_cx <= buf_top_arbcp4_cpxdp_shift_cx
    arbcp4_cpxdp_qsel1_ca_l <= buf_top_arbcp4_cpxdp_qsel1_ca_l
    arbcp4_cpxdp_qsel0_ca <= buf_top_arbcp4_cpxdp_qsel0_ca
    arbcp4_cpxdp_q0_hold_ca_l <= buf_top_arbcp4_cpxdp_q0_hold_ca_l
    arbcp4_cpxdp_grant_ca <= buf_top_arbcp4_cpxdp_grant_ca
    arbcp3_cpxdp_shift_cx <= buf_top_arbcp3_cpxdp_shift_cx
    arbcp3_cpxdp_qsel1_ca_l <= buf_top_arbcp3_cpxdp_qsel1_ca_l
    arbcp3_cpxdp_qsel0_ca <= buf_top_arbcp3_cpxdp_qsel0_ca
    arbcp3_cpxdp_q0_hold_ca_l <= buf_top_arbcp3_cpxdp_q0_hold_ca_l
    arbcp3_cpxdp_grant_ca <= buf_top_arbcp3_cpxdp_grant_ca
    arbcp2_cpxdp_shift_cx <= buf_top_arbcp2_cpxdp_shift_cx
    arbcp2_cpxdp_qsel1_ca_l <= buf_top_arbcp2_cpxdp_qsel1_ca_l
    arbcp2_cpxdp_qsel0_ca <= buf_top_arbcp2_cpxdp_qsel0_ca
    arbcp2_cpxdp_q0_hold_ca_l <= buf_top_arbcp2_cpxdp_q0_hold_ca_l
    arbcp2_cpxdp_grant_ca <= buf_top_arbcp2_cpxdp_grant_ca
    arbcp1_cpxdp_shift_cx <= buf_top_arbcp1_cpxdp_shift_cx
    arbcp1_cpxdp_qsel1_ca_l <= buf_top_arbcp1_cpxdp_qsel1_ca_l
    arbcp1_cpxdp_qsel0_ca <= buf_top_arbcp1_cpxdp_qsel0_ca
    arbcp1_cpxdp_q0_hold_ca_l <= buf_top_arbcp1_cpxdp_q0_hold_ca_l
    arbcp1_cpxdp_grant_ca <= buf_top_arbcp1_cpxdp_grant_ca
    arbcp0_cpxdp_shift_cx <= buf_top_arbcp0_cpxdp_shift_cx
    arbcp0_cpxdp_qsel1_ca_l <= buf_top_arbcp0_cpxdp_qsel1_ca_l
    arbcp0_cpxdp_qsel0_ca <= buf_top_arbcp0_cpxdp_qsel0_ca
    arbcp0_cpxdp_q0_hold_ca_l <= buf_top_arbcp0_cpxdp_q0_hold_ca_l
    arbcp0_cpxdp_grant_ca <= buf_top_arbcp0_cpxdp_grant_ca
    cpx_io_grant_ca <= cat(
      arb7_arb_src4_grant_a, arb6_arb_src4_grant_a, arb5_arb_src4_grant_a, arb4_arb_src4_grant_a,
      arb3_arb_src4_grant_a, arb2_arb_src4_grant_a, arb1_arb_src4_grant_a, arb0_arb_src4_grant_a
    )
    cpx_scache3_grant_ca <= cat(
      arb7_arb_src3_grant_a, arb6_arb_src3_grant_a, arb5_arb_src3_grant_a, arb4_arb_src3_grant_a,
      arb3_arb_src3_grant_a, arb2_arb_src3_grant_a, arb1_arb_src3_grant_a, arb0_arb_src3_grant_a
    )
    cpx_scache2_grant_ca <= cat(
      arb7_arb_src2_grant_a, arb6_arb_src2_grant_a, arb5_arb_src2_grant_a, arb4_arb_src2_grant_a,
      arb3_arb_src2_grant_a, arb2_arb_src2_grant_a, arb1_arb_src2_grant_a, arb0_arb_src2_grant_a
    )
    cpx_scache1_grant_ca <= cat(
      arb7_arb_src1_grant_a, arb6_arb_src1_grant_a, arb5_arb_src1_grant_a, arb4_arb_src1_grant_a,
      arb3_arb_src1_grant_a, arb2_arb_src1_grant_a, arb1_arb_src1_grant_a, arb0_arb_src1_grant_a
    )
    cpx_scache0_grant_ca <= cat(
      arb7_arb_src0_grant_a, arb6_arb_src0_grant_a, arb5_arb_src0_grant_a, arb4_arb_src0_grant_a,
      arb3_arb_src0_grant_a, arb2_arb_src0_grant_a, arb1_arb_src0_grant_a, arb0_arb_src0_grant_a
    )
  end
end
