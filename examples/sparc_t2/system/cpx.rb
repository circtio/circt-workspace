# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cpx.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/ccx/rtl/cpx.v:2850 (fixed configuration)
class Cpx < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx"
  end

  output :cpx_io_grant_cx, width: 8
  output :cpx_sctag0_grant_cx, width: 8
  output :cpx_sctag1_grant_cx, width: 8
  output :cpx_sctag2_grant_cx, width: 8
  output :cpx_sctag3_grant_cx, width: 8
  output :cpx_sctag4_grant_cx, width: 8
  output :cpx_sctag5_grant_cx, width: 8
  output :cpx_sctag6_grant_cx, width: 8
  output :cpx_sctag7_grant_cx, width: 8
  output :cpx_spc0_data_cx2, width: 146
  output :cpx_spc1_data_cx2, width: 146
  output :cpx_spc2_data_cx2, width: 146
  output :cpx_spc3_data_cx2, width: 146
  output :cpx_spc4_data_cx2, width: 146
  output :cpx_spc5_data_cx2, width: 146
  output :cpx_spc6_data_cx2, width: 146
  output :cpx_spc7_data_cx2, width: 146
  input :io_cpx_data_ca, width: 146
  input :io_cpx_req_cq, width: 8
  input :sctag0_cpx_atom_cq
  input :sctag0_cpx_data_ca, width: 146
  input :sctag0_cpx_req_cq, width: 8
  input :sctag1_cpx_atom_cq
  input :sctag1_cpx_data_ca, width: 146
  input :sctag1_cpx_req_cq, width: 8
  input :sctag2_cpx_atom_cq
  input :sctag2_cpx_data_ca, width: 146
  input :sctag2_cpx_req_cq, width: 8
  input :sctag3_cpx_atom_cq
  input :sctag3_cpx_data_ca, width: 146
  input :sctag3_cpx_req_cq, width: 8
  input :sctag4_cpx_atom_cq
  input :sctag4_cpx_data_ca, width: 146
  input :sctag4_cpx_req_cq, width: 8
  input :sctag5_cpx_atom_cq
  input :sctag5_cpx_data_ca, width: 146
  input :sctag5_cpx_req_cq, width: 8
  input :sctag6_cpx_atom_cq
  input :sctag6_cpx_data_ca, width: 146
  input :sctag6_cpx_req_cq, width: 8
  input :sctag7_cpx_atom_cq
  input :sctag7_cpx_data_ca, width: 146
  input :sctag7_cpx_req_cq, width: 8
  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :ccx_aclk
  input :ccx_bclk
  output :scan_out

  wire :cpx_sctag0_grant_a, width: 8
  wire :cpx_sctag0_grant_a_0, width: 8
  wire :cpx_sctag1_grant_a, width: 8
  wire :cpx_sctag1_grant_a_0, width: 8
  wire :cpx_sctag2_grant_a, width: 8
  wire :cpx_sctag2_grant_a_0, width: 8
  wire :cpx_sctag3_grant_a, width: 8
  wire :cpx_sctag3_grant_a_0, width: 8
  wire :cpx_sctag4_grant_a, width: 8
  wire :cpx_sctag4_grant_a_0, width: 8
  wire :cpx_sctag5_grant_a, width: 8
  wire :cpx_sctag5_grant_a_0, width: 8
  wire :cpx_sctag6_grant_a, width: 8
  wire :cpx_sctag6_grant_a_0, width: 8
  wire :cpx_sctag7_grant_a, width: 8
  wire :cpx_sctag7_grant_a_0, width: 8
  wire :cpx_io_grant_a, width: 8
  wire :cpx_io_grant_a_0, width: 8
  wire :tcu_scan_en_bfg_0
  wire :tcu_pce_ov_bfg_0
  wire :ccx_aclk_bfg_0
  wire :ccx_bclk_bfg_0
  wire :bfg0_scanin
  wire :bfg0_scanout
  wire :tcu_scan_en_bfd_lt
  wire :tcu_pce_ov_bfd_lt
  wire :ccx_aclk_bfd_lt
  wire :ccx_bclk_bfd_lt
  wire :tcu_scan_en_bfg_1_unused
  wire :tcu_pce_ov_bfg_1_unused
  wire :ccx_aclk_bfg_1_unused
  wire :ccx_bclk_bfg_1_unused
  wire :bfg1_scanin
  wire :bfg1_scanout
  wire :tcu_scan_en_bfd_t
  wire :tcu_pce_ov_bfd_t
  wire :ccx_aclk_bfd_t
  wire :ccx_bclk_bfd_t
  wire :tcu_scan_en_bfg_2_unused
  wire :tcu_pce_ov_bfg_2_unused
  wire :ccx_aclk_bfg_2_unused
  wire :ccx_bclk_bfg_2_unused
  wire :bfg2_scanin
  wire :bfg2_scanout
  wire :tcu_scan_en_bfd_lb
  wire :tcu_pce_ov_bfd_lb
  wire :ccx_aclk_bfd_lb
  wire :ccx_bclk_bfd_lb
  wire :tcu_scan_en_bfg_3_unused
  wire :tcu_pce_ov_bfg_3_unused
  wire :ccx_aclk_bfg_3_unused
  wire :ccx_bclk_bfg_3_unused
  wire :bfg3_scanin
  wire :bfg3_scanout
  wire :tcu_scan_en_bfd_b
  wire :tcu_pce_ov_bfd_b
  wire :ccx_aclk_bfd_b
  wire :ccx_bclk_bfd_b
  wire :tcu_scan_en_bfg_4_unused
  wire :tcu_pce_ov_bfg_4_unused
  wire :ccx_aclk_bfg_4_unused
  wire :ccx_bclk_bfg_4_unused
  wire :bfg4_scanin
  wire :bfg4_scanout
  wire :tcu_scan_en_bfd_rt
  wire :tcu_pce_ov_bfd_rt
  wire :ccx_aclk_bfd_rt
  wire :ccx_bclk_bfd_rt
  wire :tcu_scan_en_bfg_5_unused
  wire :tcu_pce_ov_bfg_5_unused
  wire :ccx_aclk_bfg_5_unused
  wire :ccx_bclk_bfg_5_unused
  wire :bfg5_scanin
  wire :bfg5_scanout
  wire :tcu_scan_en_bfg_6_unused
  wire :tcu_pce_ov_bfg_6_unused
  wire :ccx_aclk_bfg_6_unused
  wire :ccx_bclk_bfg_6_unused
  wire :bfg6_scanin
  wire :bfg6_scanout
  wire :tcu_scan_en_bfd_rb
  wire :tcu_pce_ov_bfd_rb
  wire :ccx_aclk_bfd_rb
  wire :ccx_bclk_bfd_rb
  wire :tcu_scan_en_bfg_7_unused
  wire :tcu_pce_ov_bfg_7_unused
  wire :ccx_aclk_bfg_7_unused
  wire :ccx_bclk_bfg_7_unused
  wire :bfg7_scanin
  wire :bfg7_scanout
  wire :tcu_scan_en_bfg_8_unused
  wire :tcu_pce_ov_bfg_8_unused
  wire :ccx_aclk_bfg_8_unused
  wire :ccx_bclk_bfg_8_unused
  wire :bfg8_scanin
  wire :bfg8_scanout
  wire :io_cpx_data_ca_buf, width: 146
  wire :io_cpx_data_ca_d1_, width: 146
  wire :tcu_scan_en_bfd_io_unused
  wire :tcu_pce_ov_bfd_io_unused
  wire :ccx_aclk_bfd_io_unused
  wire :ccx_bclk_bfd_io_unused
  wire :bfd_io_scanin
  wire :bfd_io_scanout
  wire :sctag0_cpx_req_cq_0_l, width: 8
  wire :sctag0_cpx_atom_cq_0_l
  wire :sctag0_cpx_req_cq_0_r, width: 8
  wire :sctag0_cpx_atom_cq_0_r
  wire :sctag1_cpx_req_cq_0_l, width: 8
  wire :sctag1_cpx_atom_cq_0_l
  wire :sctag1_cpx_req_cq_0_r, width: 8
  wire :sctag1_cpx_atom_cq_0_r
  wire :sctag2_cpx_req_cq_0_l, width: 8
  wire :sctag2_cpx_atom_cq_0_l
  wire :sctag2_cpx_req_cq_0_r, width: 8
  wire :sctag2_cpx_atom_cq_0_r
  wire :sctag3_cpx_req_cq_0_l, width: 8
  wire :sctag3_cpx_atom_cq_0_l
  wire :sctag3_cpx_req_cq_0_r, width: 8
  wire :sctag3_cpx_atom_cq_0_r
  wire :sctag4_cpx_req_cq_0_l, width: 8
  wire :sctag4_cpx_atom_cq_0_l
  wire :sctag4_cpx_req_cq_0_r, width: 8
  wire :sctag4_cpx_atom_cq_0_r
  wire :sctag5_cpx_req_cq_0_l, width: 8
  wire :sctag5_cpx_atom_cq_0_l
  wire :sctag5_cpx_req_cq_0_r, width: 8
  wire :sctag5_cpx_atom_cq_0_r
  wire :sctag6_cpx_req_cq_0_l, width: 8
  wire :sctag6_cpx_atom_cq_0_l
  wire :sctag6_cpx_req_cq_0_r, width: 8
  wire :sctag6_cpx_atom_cq_0_r
  wire :sctag7_cpx_req_cq_0_l, width: 8
  wire :sctag7_cpx_atom_cq_0_l
  wire :sctag7_cpx_req_cq_0_r, width: 8
  wire :sctag7_cpx_atom_cq_0_r
  wire :io_cpx_req_cq_buf, width: 8
  wire :io_cpx_req_cq_d1, width: 8
  wire :tcu_scan_en_bfg_req_8_unused
  wire :tcu_pce_ov_bfg_req_8_unused
  wire :ccx_aclk_bfg_req_8_unused
  wire :ccx_bclk_bfg_req_8_unused
  wire :bfg8_req_scanin
  wire :bfg8_req_scanout
  wire :sctag0_cpx_data_a_, width: 150
  wire :sctag0_cpx_data_a, width: 150
  wire :sctag1_cpx_data_a_, width: 150
  wire :sctag1_cpx_data_a, width: 150
  wire :sctag2_cpx_data_a_, width: 150
  wire :sctag2_cpx_data_a, width: 150
  wire :sctag3_cpx_data_a_, width: 150
  wire :sctag3_cpx_data_a, width: 150
  wire :sctag4_cpx_data_a_, width: 150
  wire :sctag4_cpx_data_a, width: 150
  wire :sctag5_cpx_data_a_, width: 150
  wire :sctag5_cpx_data_a, width: 150
  wire :sctag6_cpx_data_a_, width: 150
  wire :sctag6_cpx_data_a, width: 150
  wire :sctag7_cpx_data_a_, width: 150
  wire :sctag7_cpx_data_a, width: 150
  wire :io_cpx_data_a_, width: 150
  wire :io_cpx_data_a, width: 150
  wire :ccx_aclk_dpa_t
  wire :ccx_bclk_dpa_t
  wire :tcu_pce_ov_dpa_t
  wire :tcu_scan_en_dpa_t
  wire :ccx_aclk_dpa_b
  wire :ccx_bclk_dpa_b
  wire :tcu_pce_ov_dpa_b
  wire :tcu_scan_en_dpa_b
  wire :cpx_spc0_data_x_unused, width: 4
  wire :cpx_spc0_data_x_, width: 150
  wire :cpx_spc1_data_x_unused, width: 4
  wire :cpx_spc1_data_x_, width: 150
  wire :cpx_spc2_data_x_unused, width: 4
  wire :cpx_spc2_data_x_, width: 150
  wire :cpx_spc3_data_x_unused, width: 4
  wire :cpx_spc3_data_x_, width: 150
  wire :cpx_spc4_data_x_unused, width: 4
  wire :cpx_spc4_data_x_, width: 150
  wire :cpx_spc5_data_x_unused, width: 4
  wire :cpx_spc5_data_x_, width: 150
  wire :cpx_spc6_data_x_unused, width: 4
  wire :cpx_spc6_data_x_, width: 150
  wire :cpx_spc7_data_x_unused, width: 4
  wire :cpx_spc7_data_x_, width: 150
  wire :arb0_grant_l_a, width: 9
  wire :arb0_q0_holdbar_l_a, width: 9
  wire :arb0_qsel0_l_a, width: 9
  wire :arb0_qsel1_l_a, width: 9
  wire :arb0_shift_l_a, width: 9
  wire :arb1_grant_l_a, width: 9
  wire :arb1_q0_holdbar_l_a, width: 9
  wire :arb1_qsel0_l_a, width: 9
  wire :arb1_qsel1_l_a, width: 9
  wire :arb1_shift_l_a, width: 9
  wire :arb2_grant_l_a, width: 9
  wire :arb2_q0_holdbar_l_a, width: 9
  wire :arb2_qsel0_l_a, width: 9
  wire :arb2_qsel1_l_a, width: 9
  wire :arb2_shift_l_a, width: 9
  wire :arb3_grant_l_a, width: 9
  wire :arb3_q0_holdbar_l_a, width: 9
  wire :arb3_qsel0_l_a, width: 9
  wire :arb3_qsel1_l_a, width: 9
  wire :arb3_shift_l_a, width: 9
  wire :arb4_grant_l_a, width: 9
  wire :arb4_q0_holdbar_l_a, width: 9
  wire :arb4_qsel0_l_a, width: 9
  wire :arb4_qsel1_l_a, width: 9
  wire :arb4_shift_l_a, width: 9
  wire :arb5_grant_l_a, width: 9
  wire :arb5_q0_holdbar_l_a, width: 9
  wire :arb5_qsel0_l_a, width: 9
  wire :arb5_qsel1_l_a, width: 9
  wire :arb5_shift_l_a, width: 9
  wire :arb6_grant_l_a, width: 9
  wire :arb6_q0_holdbar_l_a, width: 9
  wire :arb6_qsel0_l_a, width: 9
  wire :arb6_qsel1_l_a, width: 9
  wire :arb6_shift_l_a, width: 9
  wire :arb7_grant_l_a, width: 9
  wire :arb7_q0_holdbar_l_a, width: 9
  wire :arb7_qsel0_l_a, width: 9
  wire :arb7_qsel1_l_a, width: 9
  wire :arb7_shift_l_a, width: 9
  wire :arb0_grant_r_a, width: 9
  wire :arb0_q0_holdbar_r_a, width: 9
  wire :arb0_qsel0_r_a, width: 9
  wire :arb0_qsel1_r_a, width: 9
  wire :arb0_shift_r_a, width: 9
  wire :arb1_grant_r_a, width: 9
  wire :arb1_q0_holdbar_r_a, width: 9
  wire :arb1_qsel0_r_a, width: 9
  wire :arb1_qsel1_r_a, width: 9
  wire :arb1_shift_r_a, width: 9
  wire :arb2_grant_r_a, width: 9
  wire :arb2_q0_holdbar_r_a, width: 9
  wire :arb2_qsel0_r_a, width: 9
  wire :arb2_qsel1_r_a, width: 9
  wire :arb2_shift_r_a, width: 9
  wire :arb3_grant_r_a, width: 9
  wire :arb3_q0_holdbar_r_a, width: 9
  wire :arb3_qsel0_r_a, width: 9
  wire :arb3_qsel1_r_a, width: 9
  wire :arb3_shift_r_a, width: 9
  wire :arb4_grant_r_a, width: 9
  wire :arb4_q0_holdbar_r_a, width: 9
  wire :arb4_qsel0_r_a, width: 9
  wire :arb4_qsel1_r_a, width: 9
  wire :arb4_shift_r_a, width: 9
  wire :arb5_grant_r_a, width: 9
  wire :arb5_q0_holdbar_r_a, width: 9
  wire :arb5_qsel0_r_a, width: 9
  wire :arb5_qsel1_r_a, width: 9
  wire :arb5_shift_r_a, width: 9
  wire :arb6_grant_r_a, width: 9
  wire :arb6_q0_holdbar_r_a, width: 9
  wire :arb6_qsel0_r_a, width: 9
  wire :arb6_qsel1_r_a, width: 9
  wire :arb6_shift_r_a, width: 9
  wire :arb7_grant_r_a, width: 9
  wire :arb7_q0_holdbar_r_a, width: 9
  wire :arb7_qsel0_r_a, width: 9
  wire :arb7_qsel1_r_a, width: 9
  wire :arb7_shift_r_a, width: 9
  wire :cpx_dpa_scanin
  wire :cpx_dpa_scanout
  wire :cpx_spc0_data_cx2_prebuf, width: 146
  wire :bfd0_scanin
  wire :bfd0_scanout
  wire :tcu_scan_en_bfd_1
  wire :tcu_pce_ov_bfd_1
  wire :ccx_aclk_bfd_1
  wire :ccx_bclk_bfd_1
  wire :cpx_spc1_data_cx2_prebuf, width: 146
  wire :bfd1_scanin
  wire :bfd1_scanout
  wire :cpx_spc2_data_cx2_prebuf, width: 146
  wire :bfd2_scanin
  wire :bfd2_scanout
  wire :tcu_scan_en_bfd_3
  wire :tcu_pce_ov_bfd_3
  wire :ccx_aclk_bfd_3
  wire :ccx_bclk_bfd_3
  wire :cpx_spc3_data_cx2_prebuf, width: 146
  wire :bfd3_scanin
  wire :bfd3_scanout
  wire :cpx_spc4_data_cx2_prebuf, width: 146
  wire :bfd4_scanin
  wire :bfd4_scanout
  wire :tcu_scan_en_bfd_5
  wire :tcu_pce_ov_bfd_5
  wire :ccx_aclk_bfd_5
  wire :ccx_bclk_bfd_5
  wire :cpx_spc5_data_cx2_prebuf, width: 146
  wire :bfd5_scanin
  wire :bfd5_scanout
  wire :cpx_spc6_data_cx2_prebuf, width: 146
  wire :bfd6_scanin
  wire :bfd6_scanout
  wire :tcu_scan_en_bfd_7
  wire :tcu_pce_ov_bfd_7
  wire :ccx_aclk_bfd_7
  wire :ccx_bclk_bfd_7
  wire :cpx_spc7_data_cx2_prebuf, width: 146
  wire :bfd7_scanin
  wire :bfd7_scanout
  wire :sctag0_cpx_req_lq, width: 8
  wire :sctag0_cpx_atom_lq_t
  wire :sctag0_cpx_atom_lq_b
  wire :sctag1_cpx_req_lq, width: 8
  wire :sctag1_cpx_atom_lq_t
  wire :sctag1_cpx_atom_lq_b
  wire :sctag2_cpx_req_lq, width: 8
  wire :sctag2_cpx_atom_lq_t
  wire :sctag2_cpx_atom_lq_b
  wire :sctag3_cpx_req_lq, width: 8
  wire :sctag3_cpx_atom_lq_t
  wire :sctag3_cpx_atom_lq_b
  wire :sctag4_cpx_req_lq, width: 8
  wire :sctag4_cpx_atom_lq_t
  wire :sctag4_cpx_atom_lq_b
  wire :sctag5_cpx_req_lq, width: 8
  wire :sctag5_cpx_atom_lq_t
  wire :sctag5_cpx_atom_lq_b
  wire :sctag6_cpx_req_lq, width: 8
  wire :sctag6_cpx_atom_lq_t
  wire :sctag6_cpx_atom_lq_b
  wire :sctag7_cpx_req_lq, width: 8
  wire :sctag7_cpx_atom_lq_t
  wire :sctag7_cpx_atom_lq_b
  wire :io_cpx_req_lq, width: 8
  wire :ccx_aclk_arb_lt
  wire :ccx_bclk_arb_lt
  wire :tcu_pce_ov_arb_lt
  wire :tcu_scan_en_arb_lt
  wire :ccx_aclk_arb_lb
  wire :ccx_bclk_arb_lb
  wire :tcu_pce_ov_arb_lb
  wire :tcu_scan_en_arb_lb
  wire :ccx_aclk_arb_rt
  wire :ccx_bclk_arb_rt
  wire :tcu_pce_ov_arb_rt
  wire :tcu_scan_en_arb_rt
  wire :ccx_aclk_arb_rb
  wire :ccx_bclk_arb_rb
  wire :tcu_pce_ov_arb_rb
  wire :tcu_scan_en_arb_rb
  wire :cpx_sctag4_grant_a_unused, width: 8
  wire :cpx_sctag5_grant_a_unused, width: 8
  wire :cpx_sctag6_grant_a_unused, width: 8
  wire :cpx_sctag7_grant_a_unused, width: 8
  wire :ccx_dest_atom_a_l_unused, width: 8
  wire :ccx_dest_data_rdy_a_l_unused, width: 8
  wire :cpx_arbl0_scanin
  wire :cpx_arbl0_scanout
  wire :cpx_arbl1_scanin
  wire :cpx_arbl1_scanout
  wire :cpx_arbl2_scanin
  wire :cpx_arbl2_scanout
  wire :cpx_arbl3_scanin
  wire :cpx_arbl3_scanout
  wire :cpx_arbl4_scanin
  wire :cpx_arbl4_scanout
  wire :cpx_arbl5_scanin
  wire :cpx_arbl5_scanout
  wire :cpx_arbl6_scanin
  wire :cpx_arbl6_scanout
  wire :cpx_arbl7_scanin
  wire :cpx_arbl7_scanout
  wire :sctag0_cpx_req_rq, width: 8
  wire :sctag0_cpx_atom_rq_t
  wire :sctag0_cpx_atom_rq_b
  wire :sctag1_cpx_req_rq, width: 8
  wire :sctag1_cpx_atom_rq_t
  wire :sctag1_cpx_atom_rq_b
  wire :sctag2_cpx_req_rq, width: 8
  wire :sctag2_cpx_atom_rq_t
  wire :sctag2_cpx_atom_rq_b
  wire :sctag3_cpx_req_rq, width: 8
  wire :sctag3_cpx_atom_rq_t
  wire :sctag3_cpx_atom_rq_b
  wire :sctag4_cpx_req_rq, width: 8
  wire :sctag4_cpx_atom_rq_t
  wire :sctag4_cpx_atom_rq_b
  wire :sctag5_cpx_req_rq, width: 8
  wire :sctag5_cpx_atom_rq_t
  wire :sctag5_cpx_atom_rq_b
  wire :sctag6_cpx_req_rq, width: 8
  wire :sctag6_cpx_atom_rq_t
  wire :sctag6_cpx_atom_rq_b
  wire :sctag7_cpx_req_rq, width: 8
  wire :sctag7_cpx_atom_rq_t
  wire :sctag7_cpx_atom_rq_b
  wire :io_cpx_req_rq, width: 8
  wire :cpx_sctag0_grant_a_unused, width: 8
  wire :cpx_sctag1_grant_a_unused, width: 8
  wire :cpx_sctag2_grant_a_unused, width: 8
  wire :cpx_sctag3_grant_a_unused, width: 8
  wire :cpx_sctag8_grant_a_unused, width: 8
  wire :ccx_dest_atom_a_r_unused, width: 8
  wire :ccx_dest_data_rdy_a_r_unused, width: 8
  wire :cpx_arbr0_scanin
  wire :cpx_arbr0_scanout
  wire :cpx_arbr1_scanin
  wire :cpx_arbr1_scanout
  wire :cpx_arbr2_scanin
  wire :cpx_arbr2_scanout
  wire :cpx_arbr3_scanin
  wire :cpx_arbr3_scanout
  wire :cpx_arbr4_scanin
  wire :cpx_arbr4_scanout
  wire :cpx_arbr5_scanin
  wire :cpx_arbr5_scanout
  wire :cpx_arbr6_scanin
  wire :cpx_arbr6_scanout
  wire :cpx_arbr7_scanin
  wire :cpx_arbr7_scanout
  wire :scan_out_prebuf
  wire :i_bufg_sct0_dout, width: 8
  wire :i_bufg_sct1_dout, width: 8
  wire :i_bufg_sct2_dout, width: 8
  wire :i_bufg_sct3_dout, width: 8
  wire :i_bufg_sct4_dout, width: 8
  wire :i_bufg_sct5_dout, width: 8
  wire :i_bufg_sct6_dout, width: 8
  wire :i_bufg_sct7_dout, width: 8
  wire :i_bufg_io_dout, width: 8
  wire :bfg0_cpx_sctag_grant_cx, width: 8
  wire :bfg1_cpx_sctag_grant_cx, width: 8
  wire :bfg2_cpx_sctag_grant_cx, width: 8
  wire :bfg3_cpx_sctag_grant_cx, width: 8
  wire :bfg4_cpx_sctag_grant_cx, width: 8
  wire :bfg5_cpx_sctag_grant_cx, width: 8
  wire :bfg6_cpx_sctag_grant_cx, width: 8
  wire :bfg7_cpx_sctag_grant_cx, width: 8
  wire :bfg8_cpx_sctag_grant_cx, width: 8
  wire :buf_io_cpx_spc_data_cx2, width: 146
  wire :bfd_io_cpx_spc_data_cx2, width: 146
  wire :i_bufq_sct0_l_din, width: 9
  wire :i_bufq_sct0_l_dout, width: 9
  wire :i_bufq_sct0_r_din, width: 9
  wire :i_bufq_sct0_r_dout, width: 9
  wire :i_bufq_sct1_l_din, width: 9
  wire :i_bufq_sct1_l_dout, width: 9
  wire :i_bufq_sct1_r_din, width: 9
  wire :i_bufq_sct1_r_dout, width: 9
  wire :i_bufq_sct2_l_din, width: 9
  wire :i_bufq_sct2_l_dout, width: 9
  wire :i_bufq_sct2_r_din, width: 9
  wire :i_bufq_sct2_r_dout, width: 9
  wire :i_bufq_sct3_l_din, width: 9
  wire :i_bufq_sct3_l_dout, width: 9
  wire :i_bufq_sct3_r_din, width: 9
  wire :i_bufq_sct3_r_dout, width: 9
  wire :i_bufq_sct4_l_din, width: 9
  wire :i_bufq_sct4_l_dout, width: 9
  wire :i_bufq_sct4_r_din, width: 9
  wire :i_bufq_sct4_r_dout, width: 9
  wire :i_bufq_sct5_l_din, width: 9
  wire :i_bufq_sct5_l_dout, width: 9
  wire :i_bufq_sct5_r_din, width: 9
  wire :i_bufq_sct5_r_dout, width: 9
  wire :i_bufq_sct6_l_din, width: 9
  wire :i_bufq_sct6_l_dout, width: 9
  wire :i_bufq_sct6_r_din, width: 9
  wire :i_bufq_sct6_r_dout, width: 9
  wire :i_bufq_sct7_l_din, width: 9
  wire :i_bufq_sct7_l_dout, width: 9
  wire :i_bufq_sct7_r_din, width: 9
  wire :i_bufq_sct7_r_dout, width: 9
  wire :buf8_req_dout, width: 8
  wire :bfg8_req_cpx_sctag_grant_cx, width: 8
  wire :i_inv_sct0_0_din, width: 150
  wire :i_inv_sct0_0_dout, width: 150
  wire :i_inv_sct0_1_dout, width: 150
  wire :i_inv_sct1_0_din, width: 150
  wire :i_inv_sct1_0_dout, width: 150
  wire :i_inv_sct1_1_dout, width: 150
  wire :i_inv_sct2_0_din, width: 150
  wire :i_inv_sct2_0_dout, width: 150
  wire :i_inv_sct2_1_dout, width: 150
  wire :i_inv_sct3_0_din, width: 150
  wire :i_inv_sct3_0_dout, width: 150
  wire :i_inv_sct3_1_dout, width: 150
  wire :i_inv_sct4_0_din, width: 150
  wire :i_inv_sct4_0_dout, width: 150
  wire :i_inv_sct4_1_dout, width: 150
  wire :i_inv_sct5_0_din, width: 150
  wire :i_inv_sct5_0_dout, width: 150
  wire :i_inv_sct5_1_dout, width: 150
  wire :i_inv_sct6_0_din, width: 150
  wire :i_inv_sct6_0_dout, width: 150
  wire :i_inv_sct6_1_dout, width: 150
  wire :i_inv_sct7_0_din, width: 150
  wire :i_inv_sct7_0_dout, width: 150
  wire :i_inv_sct7_1_dout, width: 150
  wire :i_bufd_io_1_din, width: 150
  wire :i_bufd_io_1_dout, width: 150
  wire :i_inv_io_1_dout, width: 150
  wire :buf_hfn_dpa_t_din, width: 4
  wire :buf_hfn_dpa_t_dout, width: 4
  wire :buf_hfn_bfd_t_din, width: 4
  wire :buf_hfn_bfd_t_dout, width: 4
  wire :buf_hfn_dpa_b_din, width: 4
  wire :buf_hfn_dpa_b_dout, width: 4
  wire :buf_hfn_bfd_b_din, width: 4
  wire :buf_hfn_bfd_b_dout, width: 4
  wire :cpx_dpa_cpx_spc0_data_x_, width: 150
  wire :cpx_dpa_cpx_spc1_data_x_, width: 150
  wire :cpx_dpa_cpx_spc2_data_x_, width: 150
  wire :cpx_dpa_cpx_spc3_data_x_, width: 150
  wire :cpx_dpa_cpx_spc4_data_x_, width: 150
  wire :cpx_dpa_cpx_spc5_data_x_, width: 150
  wire :cpx_dpa_cpx_spc6_data_x_, width: 150
  wire :cpx_dpa_cpx_spc7_data_x_, width: 150
  wire :bfd0_cpx_spc_data_cx2, width: 146
  wire :bfd0_cpx_spc_data_x_, width: 146
  wire :ob_0_cpx_spc_data_cx2, width: 146
  wire :bfd1_cpx_spc_data_cx2, width: 146
  wire :bfd1_cpx_spc_data_x_, width: 146
  wire :ob_1_cpx_spc_data_cx2, width: 146
  wire :bfd2_cpx_spc_data_cx2, width: 146
  wire :bfd2_cpx_spc_data_x_, width: 146
  wire :ob_2_cpx_spc_data_cx2, width: 146
  wire :bfd3_cpx_spc_data_cx2, width: 146
  wire :bfd3_cpx_spc_data_x_, width: 146
  wire :ob_3_cpx_spc_data_cx2, width: 146
  wire :bfd4_cpx_spc_data_cx2, width: 146
  wire :bfd4_cpx_spc_data_x_, width: 146
  wire :ob_4_cpx_spc_data_cx2, width: 146
  wire :bfd5_cpx_spc_data_cx2, width: 146
  wire :bfd5_cpx_spc_data_x_, width: 146
  wire :ob_5_cpx_spc_data_cx2, width: 146
  wire :bfd6_cpx_spc_data_cx2, width: 146
  wire :bfd6_cpx_spc_data_x_, width: 146
  wire :ob_6_cpx_spc_data_cx2, width: 146
  wire :bfd7_cpx_spc_data_cx2, width: 146
  wire :bfd7_cpx_spc_data_x_, width: 146
  wire :ob_7_cpx_spc_data_cx2, width: 146
  wire :i_bufq_l_sct0_din, width: 10
  wire :i_bufq_l_sct0_dout, width: 10
  wire :i_bufq_l_sct1_din, width: 10
  wire :i_bufq_l_sct1_dout, width: 10
  wire :i_bufq_l_sct2_din, width: 10
  wire :i_bufq_l_sct2_dout, width: 10
  wire :i_bufq_l_sct3_din, width: 10
  wire :i_bufq_l_sct3_dout, width: 10
  wire :i_bufq_l_sct4_din, width: 10
  wire :i_bufq_l_sct4_dout, width: 10
  wire :i_bufq_l_sct5_din, width: 10
  wire :i_bufq_l_sct5_dout, width: 10
  wire :i_bufq_l_sct6_din, width: 10
  wire :i_bufq_l_sct6_dout, width: 10
  wire :i_bufq_l_sct7_din, width: 10
  wire :i_bufq_l_sct7_dout, width: 10
  wire :i_bufq_l_io_dout, width: 8
  wire :buf_hfn_arb_lt_din, width: 4
  wire :buf_hfn_arb_lt_dout, width: 4
  wire :buf_hfn_arb_lb_din, width: 4
  wire :buf_hfn_arb_lb_dout, width: 4
  wire :buf_hfn_arb_rt_din, width: 4
  wire :buf_hfn_arb_rt_dout, width: 4
  wire :buf_hfn_arb_rb_din, width: 4
  wire :buf_hfn_arb_rb_dout, width: 4
  wire :cpx_arbl0_arb_grant_a, width: 9
  wire :cpx_arbl0_arb_q0_holdbar_a, width: 9
  wire :cpx_arbl0_arb_qsel0_a, width: 9
  wire :cpx_arbl0_arb_qsel1_a, width: 9
  wire :cpx_arbl0_arb_shift_a, width: 9
  wire :cpx_arbl0_arb_src0_grant_a
  wire :cpx_arbl0_arb_src1_grant_a
  wire :cpx_arbl0_arb_src2_grant_a
  wire :cpx_arbl0_arb_src3_grant_a
  wire :cpx_arbl0_arb_src4_grant_a
  wire :cpx_arbl0_arb_src5_grant_a
  wire :cpx_arbl0_arb_src6_grant_a
  wire :cpx_arbl0_arb_src7_grant_a
  wire :cpx_arbl0_arb_src8_grant_a
  wire :cpx_arbl0_ccx_dest_atom_a
  wire :cpx_arbl0_ccx_dest_data_rdy_a
  wire :cpx_arbl0_src0_arb_req_q
  wire :cpx_arbl0_src1_arb_req_q
  wire :cpx_arbl0_src2_arb_req_q
  wire :cpx_arbl0_src3_arb_req_q
  wire :cpx_arbl0_src4_arb_req_q
  wire :cpx_arbl0_src5_arb_req_q
  wire :cpx_arbl0_src6_arb_req_q
  wire :cpx_arbl0_src7_arb_req_q
  wire :cpx_arbl0_src8_arb_atom_q
  wire :cpx_arbl0_src8_arb_req_q
  wire :cpx_arbl0_stall_q_d1
  wire :cpx_arbl1_arb_grant_a, width: 9
  wire :cpx_arbl1_arb_q0_holdbar_a, width: 9
  wire :cpx_arbl1_arb_qsel0_a, width: 9
  wire :cpx_arbl1_arb_qsel1_a, width: 9
  wire :cpx_arbl1_arb_shift_a, width: 9
  wire :cpx_arbl1_arb_src0_grant_a
  wire :cpx_arbl1_arb_src1_grant_a
  wire :cpx_arbl1_arb_src2_grant_a
  wire :cpx_arbl1_arb_src3_grant_a
  wire :cpx_arbl1_arb_src4_grant_a
  wire :cpx_arbl1_arb_src5_grant_a
  wire :cpx_arbl1_arb_src6_grant_a
  wire :cpx_arbl1_arb_src7_grant_a
  wire :cpx_arbl1_arb_src8_grant_a
  wire :cpx_arbl1_ccx_dest_atom_a
  wire :cpx_arbl1_ccx_dest_data_rdy_a
  wire :cpx_arbl1_src0_arb_req_q
  wire :cpx_arbl1_src1_arb_req_q
  wire :cpx_arbl1_src2_arb_req_q
  wire :cpx_arbl1_src3_arb_req_q
  wire :cpx_arbl1_src4_arb_req_q
  wire :cpx_arbl1_src5_arb_req_q
  wire :cpx_arbl1_src6_arb_req_q
  wire :cpx_arbl1_src7_arb_req_q
  wire :cpx_arbl1_src8_arb_atom_q
  wire :cpx_arbl1_src8_arb_req_q
  wire :cpx_arbl1_stall_q_d1
  wire :cpx_arbl2_arb_grant_a, width: 9
  wire :cpx_arbl2_arb_q0_holdbar_a, width: 9
  wire :cpx_arbl2_arb_qsel0_a, width: 9
  wire :cpx_arbl2_arb_qsel1_a, width: 9
  wire :cpx_arbl2_arb_shift_a, width: 9
  wire :cpx_arbl2_arb_src0_grant_a
  wire :cpx_arbl2_arb_src1_grant_a
  wire :cpx_arbl2_arb_src2_grant_a
  wire :cpx_arbl2_arb_src3_grant_a
  wire :cpx_arbl2_arb_src4_grant_a
  wire :cpx_arbl2_arb_src5_grant_a
  wire :cpx_arbl2_arb_src6_grant_a
  wire :cpx_arbl2_arb_src7_grant_a
  wire :cpx_arbl2_arb_src8_grant_a
  wire :cpx_arbl2_ccx_dest_atom_a
  wire :cpx_arbl2_ccx_dest_data_rdy_a
  wire :cpx_arbl2_src0_arb_req_q
  wire :cpx_arbl2_src1_arb_req_q
  wire :cpx_arbl2_src2_arb_req_q
  wire :cpx_arbl2_src3_arb_req_q
  wire :cpx_arbl2_src4_arb_req_q
  wire :cpx_arbl2_src5_arb_req_q
  wire :cpx_arbl2_src6_arb_req_q
  wire :cpx_arbl2_src7_arb_req_q
  wire :cpx_arbl2_src8_arb_atom_q
  wire :cpx_arbl2_src8_arb_req_q
  wire :cpx_arbl2_stall_q_d1
  wire :cpx_arbl3_arb_grant_a, width: 9
  wire :cpx_arbl3_arb_q0_holdbar_a, width: 9
  wire :cpx_arbl3_arb_qsel0_a, width: 9
  wire :cpx_arbl3_arb_qsel1_a, width: 9
  wire :cpx_arbl3_arb_shift_a, width: 9
  wire :cpx_arbl3_arb_src0_grant_a
  wire :cpx_arbl3_arb_src1_grant_a
  wire :cpx_arbl3_arb_src2_grant_a
  wire :cpx_arbl3_arb_src3_grant_a
  wire :cpx_arbl3_arb_src4_grant_a
  wire :cpx_arbl3_arb_src5_grant_a
  wire :cpx_arbl3_arb_src6_grant_a
  wire :cpx_arbl3_arb_src7_grant_a
  wire :cpx_arbl3_arb_src8_grant_a
  wire :cpx_arbl3_ccx_dest_atom_a
  wire :cpx_arbl3_ccx_dest_data_rdy_a
  wire :cpx_arbl3_src0_arb_req_q
  wire :cpx_arbl3_src1_arb_req_q
  wire :cpx_arbl3_src2_arb_req_q
  wire :cpx_arbl3_src3_arb_req_q
  wire :cpx_arbl3_src4_arb_req_q
  wire :cpx_arbl3_src5_arb_req_q
  wire :cpx_arbl3_src6_arb_req_q
  wire :cpx_arbl3_src7_arb_req_q
  wire :cpx_arbl3_src8_arb_atom_q
  wire :cpx_arbl3_src8_arb_req_q
  wire :cpx_arbl3_stall_q_d1
  wire :cpx_arbl4_arb_grant_a, width: 9
  wire :cpx_arbl4_arb_q0_holdbar_a, width: 9
  wire :cpx_arbl4_arb_qsel0_a, width: 9
  wire :cpx_arbl4_arb_qsel1_a, width: 9
  wire :cpx_arbl4_arb_shift_a, width: 9
  wire :cpx_arbl4_arb_src0_grant_a
  wire :cpx_arbl4_arb_src1_grant_a
  wire :cpx_arbl4_arb_src2_grant_a
  wire :cpx_arbl4_arb_src3_grant_a
  wire :cpx_arbl4_arb_src4_grant_a
  wire :cpx_arbl4_arb_src5_grant_a
  wire :cpx_arbl4_arb_src6_grant_a
  wire :cpx_arbl4_arb_src7_grant_a
  wire :cpx_arbl4_arb_src8_grant_a
  wire :cpx_arbl4_ccx_dest_atom_a
  wire :cpx_arbl4_ccx_dest_data_rdy_a
  wire :cpx_arbl4_src0_arb_req_q
  wire :cpx_arbl4_src1_arb_req_q
  wire :cpx_arbl4_src2_arb_req_q
  wire :cpx_arbl4_src3_arb_req_q
  wire :cpx_arbl4_src4_arb_req_q
  wire :cpx_arbl4_src5_arb_req_q
  wire :cpx_arbl4_src6_arb_req_q
  wire :cpx_arbl4_src7_arb_req_q
  wire :cpx_arbl4_src8_arb_atom_q
  wire :cpx_arbl4_src8_arb_req_q
  wire :cpx_arbl4_stall_q_d1
  wire :cpx_arbl5_arb_grant_a, width: 9
  wire :cpx_arbl5_arb_q0_holdbar_a, width: 9
  wire :cpx_arbl5_arb_qsel0_a, width: 9
  wire :cpx_arbl5_arb_qsel1_a, width: 9
  wire :cpx_arbl5_arb_shift_a, width: 9
  wire :cpx_arbl5_arb_src0_grant_a
  wire :cpx_arbl5_arb_src1_grant_a
  wire :cpx_arbl5_arb_src2_grant_a
  wire :cpx_arbl5_arb_src3_grant_a
  wire :cpx_arbl5_arb_src4_grant_a
  wire :cpx_arbl5_arb_src5_grant_a
  wire :cpx_arbl5_arb_src6_grant_a
  wire :cpx_arbl5_arb_src7_grant_a
  wire :cpx_arbl5_arb_src8_grant_a
  wire :cpx_arbl5_ccx_dest_atom_a
  wire :cpx_arbl5_ccx_dest_data_rdy_a
  wire :cpx_arbl5_src0_arb_req_q
  wire :cpx_arbl5_src1_arb_req_q
  wire :cpx_arbl5_src2_arb_req_q
  wire :cpx_arbl5_src3_arb_req_q
  wire :cpx_arbl5_src4_arb_req_q
  wire :cpx_arbl5_src5_arb_req_q
  wire :cpx_arbl5_src6_arb_req_q
  wire :cpx_arbl5_src7_arb_req_q
  wire :cpx_arbl5_src8_arb_atom_q
  wire :cpx_arbl5_src8_arb_req_q
  wire :cpx_arbl5_stall_q_d1
  wire :cpx_arbl6_arb_grant_a, width: 9
  wire :cpx_arbl6_arb_q0_holdbar_a, width: 9
  wire :cpx_arbl6_arb_qsel0_a, width: 9
  wire :cpx_arbl6_arb_qsel1_a, width: 9
  wire :cpx_arbl6_arb_shift_a, width: 9
  wire :cpx_arbl6_arb_src0_grant_a
  wire :cpx_arbl6_arb_src1_grant_a
  wire :cpx_arbl6_arb_src2_grant_a
  wire :cpx_arbl6_arb_src3_grant_a
  wire :cpx_arbl6_arb_src4_grant_a
  wire :cpx_arbl6_arb_src5_grant_a
  wire :cpx_arbl6_arb_src6_grant_a
  wire :cpx_arbl6_arb_src7_grant_a
  wire :cpx_arbl6_arb_src8_grant_a
  wire :cpx_arbl6_ccx_dest_atom_a
  wire :cpx_arbl6_ccx_dest_data_rdy_a
  wire :cpx_arbl6_src0_arb_req_q
  wire :cpx_arbl6_src1_arb_req_q
  wire :cpx_arbl6_src2_arb_req_q
  wire :cpx_arbl6_src3_arb_req_q
  wire :cpx_arbl6_src4_arb_req_q
  wire :cpx_arbl6_src5_arb_req_q
  wire :cpx_arbl6_src6_arb_req_q
  wire :cpx_arbl6_src7_arb_req_q
  wire :cpx_arbl6_src8_arb_atom_q
  wire :cpx_arbl6_src8_arb_req_q
  wire :cpx_arbl6_stall_q_d1
  wire :cpx_arbl7_arb_grant_a, width: 9
  wire :cpx_arbl7_arb_q0_holdbar_a, width: 9
  wire :cpx_arbl7_arb_qsel0_a, width: 9
  wire :cpx_arbl7_arb_qsel1_a, width: 9
  wire :cpx_arbl7_arb_shift_a, width: 9
  wire :cpx_arbl7_arb_src0_grant_a
  wire :cpx_arbl7_arb_src1_grant_a
  wire :cpx_arbl7_arb_src2_grant_a
  wire :cpx_arbl7_arb_src3_grant_a
  wire :cpx_arbl7_arb_src4_grant_a
  wire :cpx_arbl7_arb_src5_grant_a
  wire :cpx_arbl7_arb_src6_grant_a
  wire :cpx_arbl7_arb_src7_grant_a
  wire :cpx_arbl7_arb_src8_grant_a
  wire :cpx_arbl7_ccx_dest_atom_a
  wire :cpx_arbl7_ccx_dest_data_rdy_a
  wire :cpx_arbl7_src0_arb_req_q
  wire :cpx_arbl7_src1_arb_req_q
  wire :cpx_arbl7_src2_arb_req_q
  wire :cpx_arbl7_src3_arb_req_q
  wire :cpx_arbl7_src4_arb_req_q
  wire :cpx_arbl7_src5_arb_req_q
  wire :cpx_arbl7_src6_arb_req_q
  wire :cpx_arbl7_src7_arb_req_q
  wire :cpx_arbl7_src8_arb_atom_q
  wire :cpx_arbl7_src8_arb_req_q
  wire :cpx_arbl7_stall_q_d1
  wire :i_bufq_r_sct0_din, width: 10
  wire :i_bufq_r_sct0_dout, width: 10
  wire :i_bufq_r_sct1_din, width: 10
  wire :i_bufq_r_sct1_dout, width: 10
  wire :i_bufq_r_sct2_din, width: 10
  wire :i_bufq_r_sct2_dout, width: 10
  wire :i_bufq_r_sct3_din, width: 10
  wire :i_bufq_r_sct3_dout, width: 10
  wire :i_bufq_r_sct4_din, width: 10
  wire :i_bufq_r_sct4_dout, width: 10
  wire :i_bufq_r_sct5_din, width: 10
  wire :i_bufq_r_sct5_dout, width: 10
  wire :i_bufq_r_sct6_din, width: 10
  wire :i_bufq_r_sct6_dout, width: 10
  wire :i_bufq_r_sct7_din, width: 10
  wire :i_bufq_r_sct7_dout, width: 10
  wire :i_bufq_r_io_dout, width: 8
  wire :cpx_arbr0_arb_grant_a, width: 9
  wire :cpx_arbr0_arb_q0_holdbar_a, width: 9
  wire :cpx_arbr0_arb_qsel0_a, width: 9
  wire :cpx_arbr0_arb_qsel1_a, width: 9
  wire :cpx_arbr0_arb_shift_a, width: 9
  wire :cpx_arbr0_arb_src0_grant_a
  wire :cpx_arbr0_arb_src1_grant_a
  wire :cpx_arbr0_arb_src2_grant_a
  wire :cpx_arbr0_arb_src3_grant_a
  wire :cpx_arbr0_arb_src4_grant_a
  wire :cpx_arbr0_arb_src5_grant_a
  wire :cpx_arbr0_arb_src6_grant_a
  wire :cpx_arbr0_arb_src7_grant_a
  wire :cpx_arbr0_arb_src8_grant_a
  wire :cpx_arbr0_ccx_dest_atom_a
  wire :cpx_arbr0_ccx_dest_data_rdy_a
  wire :cpx_arbr0_src0_arb_req_q
  wire :cpx_arbr0_src1_arb_req_q
  wire :cpx_arbr0_src2_arb_req_q
  wire :cpx_arbr0_src3_arb_req_q
  wire :cpx_arbr0_src4_arb_req_q
  wire :cpx_arbr0_src5_arb_req_q
  wire :cpx_arbr0_src6_arb_req_q
  wire :cpx_arbr0_src7_arb_req_q
  wire :cpx_arbr0_src8_arb_atom_q
  wire :cpx_arbr0_src8_arb_req_q
  wire :cpx_arbr0_stall_q_d1
  wire :cpx_arbr1_arb_grant_a, width: 9
  wire :cpx_arbr1_arb_q0_holdbar_a, width: 9
  wire :cpx_arbr1_arb_qsel0_a, width: 9
  wire :cpx_arbr1_arb_qsel1_a, width: 9
  wire :cpx_arbr1_arb_shift_a, width: 9
  wire :cpx_arbr1_arb_src0_grant_a
  wire :cpx_arbr1_arb_src1_grant_a
  wire :cpx_arbr1_arb_src2_grant_a
  wire :cpx_arbr1_arb_src3_grant_a
  wire :cpx_arbr1_arb_src4_grant_a
  wire :cpx_arbr1_arb_src5_grant_a
  wire :cpx_arbr1_arb_src6_grant_a
  wire :cpx_arbr1_arb_src7_grant_a
  wire :cpx_arbr1_arb_src8_grant_a
  wire :cpx_arbr1_ccx_dest_atom_a
  wire :cpx_arbr1_ccx_dest_data_rdy_a
  wire :cpx_arbr1_src0_arb_req_q
  wire :cpx_arbr1_src1_arb_req_q
  wire :cpx_arbr1_src2_arb_req_q
  wire :cpx_arbr1_src3_arb_req_q
  wire :cpx_arbr1_src4_arb_req_q
  wire :cpx_arbr1_src5_arb_req_q
  wire :cpx_arbr1_src6_arb_req_q
  wire :cpx_arbr1_src7_arb_req_q
  wire :cpx_arbr1_src8_arb_atom_q
  wire :cpx_arbr1_src8_arb_req_q
  wire :cpx_arbr1_stall_q_d1
  wire :cpx_arbr2_arb_grant_a, width: 9
  wire :cpx_arbr2_arb_q0_holdbar_a, width: 9
  wire :cpx_arbr2_arb_qsel0_a, width: 9
  wire :cpx_arbr2_arb_qsel1_a, width: 9
  wire :cpx_arbr2_arb_shift_a, width: 9
  wire :cpx_arbr2_arb_src0_grant_a
  wire :cpx_arbr2_arb_src1_grant_a
  wire :cpx_arbr2_arb_src2_grant_a
  wire :cpx_arbr2_arb_src3_grant_a
  wire :cpx_arbr2_arb_src4_grant_a
  wire :cpx_arbr2_arb_src5_grant_a
  wire :cpx_arbr2_arb_src6_grant_a
  wire :cpx_arbr2_arb_src7_grant_a
  wire :cpx_arbr2_arb_src8_grant_a
  wire :cpx_arbr2_ccx_dest_atom_a
  wire :cpx_arbr2_ccx_dest_data_rdy_a
  wire :cpx_arbr2_src0_arb_req_q
  wire :cpx_arbr2_src1_arb_req_q
  wire :cpx_arbr2_src2_arb_req_q
  wire :cpx_arbr2_src3_arb_req_q
  wire :cpx_arbr2_src4_arb_req_q
  wire :cpx_arbr2_src5_arb_req_q
  wire :cpx_arbr2_src6_arb_req_q
  wire :cpx_arbr2_src7_arb_req_q
  wire :cpx_arbr2_src8_arb_atom_q
  wire :cpx_arbr2_src8_arb_req_q
  wire :cpx_arbr2_stall_q_d1
  wire :cpx_arbr3_arb_grant_a, width: 9
  wire :cpx_arbr3_arb_q0_holdbar_a, width: 9
  wire :cpx_arbr3_arb_qsel0_a, width: 9
  wire :cpx_arbr3_arb_qsel1_a, width: 9
  wire :cpx_arbr3_arb_shift_a, width: 9
  wire :cpx_arbr3_arb_src0_grant_a
  wire :cpx_arbr3_arb_src1_grant_a
  wire :cpx_arbr3_arb_src2_grant_a
  wire :cpx_arbr3_arb_src3_grant_a
  wire :cpx_arbr3_arb_src4_grant_a
  wire :cpx_arbr3_arb_src5_grant_a
  wire :cpx_arbr3_arb_src6_grant_a
  wire :cpx_arbr3_arb_src7_grant_a
  wire :cpx_arbr3_arb_src8_grant_a
  wire :cpx_arbr3_ccx_dest_atom_a
  wire :cpx_arbr3_ccx_dest_data_rdy_a
  wire :cpx_arbr3_src0_arb_req_q
  wire :cpx_arbr3_src1_arb_req_q
  wire :cpx_arbr3_src2_arb_req_q
  wire :cpx_arbr3_src3_arb_req_q
  wire :cpx_arbr3_src4_arb_req_q
  wire :cpx_arbr3_src5_arb_req_q
  wire :cpx_arbr3_src6_arb_req_q
  wire :cpx_arbr3_src7_arb_req_q
  wire :cpx_arbr3_src8_arb_atom_q
  wire :cpx_arbr3_src8_arb_req_q
  wire :cpx_arbr3_stall_q_d1
  wire :cpx_arbr4_arb_grant_a, width: 9
  wire :cpx_arbr4_arb_q0_holdbar_a, width: 9
  wire :cpx_arbr4_arb_qsel0_a, width: 9
  wire :cpx_arbr4_arb_qsel1_a, width: 9
  wire :cpx_arbr4_arb_shift_a, width: 9
  wire :cpx_arbr4_arb_src0_grant_a
  wire :cpx_arbr4_arb_src1_grant_a
  wire :cpx_arbr4_arb_src2_grant_a
  wire :cpx_arbr4_arb_src3_grant_a
  wire :cpx_arbr4_arb_src4_grant_a
  wire :cpx_arbr4_arb_src5_grant_a
  wire :cpx_arbr4_arb_src6_grant_a
  wire :cpx_arbr4_arb_src7_grant_a
  wire :cpx_arbr4_arb_src8_grant_a
  wire :cpx_arbr4_ccx_dest_atom_a
  wire :cpx_arbr4_ccx_dest_data_rdy_a
  wire :cpx_arbr4_src0_arb_req_q
  wire :cpx_arbr4_src1_arb_req_q
  wire :cpx_arbr4_src2_arb_req_q
  wire :cpx_arbr4_src3_arb_req_q
  wire :cpx_arbr4_src4_arb_req_q
  wire :cpx_arbr4_src5_arb_req_q
  wire :cpx_arbr4_src6_arb_req_q
  wire :cpx_arbr4_src7_arb_req_q
  wire :cpx_arbr4_src8_arb_atom_q
  wire :cpx_arbr4_src8_arb_req_q
  wire :cpx_arbr4_stall_q_d1
  wire :cpx_arbr5_arb_grant_a, width: 9
  wire :cpx_arbr5_arb_q0_holdbar_a, width: 9
  wire :cpx_arbr5_arb_qsel0_a, width: 9
  wire :cpx_arbr5_arb_qsel1_a, width: 9
  wire :cpx_arbr5_arb_shift_a, width: 9
  wire :cpx_arbr5_arb_src0_grant_a
  wire :cpx_arbr5_arb_src1_grant_a
  wire :cpx_arbr5_arb_src2_grant_a
  wire :cpx_arbr5_arb_src3_grant_a
  wire :cpx_arbr5_arb_src4_grant_a
  wire :cpx_arbr5_arb_src5_grant_a
  wire :cpx_arbr5_arb_src6_grant_a
  wire :cpx_arbr5_arb_src7_grant_a
  wire :cpx_arbr5_arb_src8_grant_a
  wire :cpx_arbr5_ccx_dest_atom_a
  wire :cpx_arbr5_ccx_dest_data_rdy_a
  wire :cpx_arbr5_src0_arb_req_q
  wire :cpx_arbr5_src1_arb_req_q
  wire :cpx_arbr5_src2_arb_req_q
  wire :cpx_arbr5_src3_arb_req_q
  wire :cpx_arbr5_src4_arb_req_q
  wire :cpx_arbr5_src5_arb_req_q
  wire :cpx_arbr5_src6_arb_req_q
  wire :cpx_arbr5_src7_arb_req_q
  wire :cpx_arbr5_src8_arb_atom_q
  wire :cpx_arbr5_src8_arb_req_q
  wire :cpx_arbr5_stall_q_d1
  wire :cpx_arbr6_arb_grant_a, width: 9
  wire :cpx_arbr6_arb_q0_holdbar_a, width: 9
  wire :cpx_arbr6_arb_qsel0_a, width: 9
  wire :cpx_arbr6_arb_qsel1_a, width: 9
  wire :cpx_arbr6_arb_shift_a, width: 9
  wire :cpx_arbr6_arb_src0_grant_a
  wire :cpx_arbr6_arb_src1_grant_a
  wire :cpx_arbr6_arb_src2_grant_a
  wire :cpx_arbr6_arb_src3_grant_a
  wire :cpx_arbr6_arb_src4_grant_a
  wire :cpx_arbr6_arb_src5_grant_a
  wire :cpx_arbr6_arb_src6_grant_a
  wire :cpx_arbr6_arb_src7_grant_a
  wire :cpx_arbr6_arb_src8_grant_a
  wire :cpx_arbr6_ccx_dest_atom_a
  wire :cpx_arbr6_ccx_dest_data_rdy_a
  wire :cpx_arbr6_src0_arb_req_q
  wire :cpx_arbr6_src1_arb_req_q
  wire :cpx_arbr6_src2_arb_req_q
  wire :cpx_arbr6_src3_arb_req_q
  wire :cpx_arbr6_src4_arb_req_q
  wire :cpx_arbr6_src5_arb_req_q
  wire :cpx_arbr6_src6_arb_req_q
  wire :cpx_arbr6_src7_arb_req_q
  wire :cpx_arbr6_src8_arb_atom_q
  wire :cpx_arbr6_src8_arb_req_q
  wire :cpx_arbr6_stall_q_d1
  wire :cpx_arbr7_arb_grant_a, width: 9
  wire :cpx_arbr7_arb_q0_holdbar_a, width: 9
  wire :cpx_arbr7_arb_qsel0_a, width: 9
  wire :cpx_arbr7_arb_qsel1_a, width: 9
  wire :cpx_arbr7_arb_shift_a, width: 9
  wire :cpx_arbr7_arb_src0_grant_a
  wire :cpx_arbr7_arb_src1_grant_a
  wire :cpx_arbr7_arb_src2_grant_a
  wire :cpx_arbr7_arb_src3_grant_a
  wire :cpx_arbr7_arb_src4_grant_a
  wire :cpx_arbr7_arb_src5_grant_a
  wire :cpx_arbr7_arb_src6_grant_a
  wire :cpx_arbr7_arb_src7_grant_a
  wire :cpx_arbr7_arb_src8_grant_a
  wire :cpx_arbr7_ccx_dest_atom_a
  wire :cpx_arbr7_ccx_dest_data_rdy_a
  wire :cpx_arbr7_src0_arb_req_q
  wire :cpx_arbr7_src1_arb_req_q
  wire :cpx_arbr7_src2_arb_req_q
  wire :cpx_arbr7_src3_arb_req_q
  wire :cpx_arbr7_src4_arb_req_q
  wire :cpx_arbr7_src5_arb_req_q
  wire :cpx_arbr7_src6_arb_req_q
  wire :cpx_arbr7_src7_arb_req_q
  wire :cpx_arbr7_src8_arb_atom_q
  wire :cpx_arbr7_src8_arb_req_q
  wire :cpx_arbr7_stall_q_d1

  instance :i_bufg_sct0, BuffMacroDbuff32xRep1StackNoneWidth8
  port :cpx_sctag0_grant_a => [:i_bufg_sct0, :din]
  port [:i_bufg_sct0, :dout] => :i_bufg_sct0_dout

  instance :i_bufg_sct1, BuffMacroDbuff32xRep1StackNoneWidth8
  port :cpx_sctag1_grant_a => [:i_bufg_sct1, :din]
  port [:i_bufg_sct1, :dout] => :i_bufg_sct1_dout

  instance :i_bufg_sct2, BuffMacroDbuff32xRep1StackNoneWidth8
  port :cpx_sctag2_grant_a => [:i_bufg_sct2, :din]
  port [:i_bufg_sct2, :dout] => :i_bufg_sct2_dout

  instance :i_bufg_sct3, BuffMacroDbuff32xRep1StackNoneWidth8
  port :cpx_sctag3_grant_a => [:i_bufg_sct3, :din]
  port [:i_bufg_sct3, :dout] => :i_bufg_sct3_dout

  instance :i_bufg_sct4, BuffMacroDbuff32xRep1StackNoneWidth8
  port :cpx_sctag4_grant_a => [:i_bufg_sct4, :din]
  port [:i_bufg_sct4, :dout] => :i_bufg_sct4_dout

  instance :i_bufg_sct5, BuffMacroDbuff32xRep1StackNoneWidth8
  port :cpx_sctag5_grant_a => [:i_bufg_sct5, :din]
  port [:i_bufg_sct5, :dout] => :i_bufg_sct5_dout

  instance :i_bufg_sct6, BuffMacroDbuff32xRep1StackNoneWidth8
  port :cpx_sctag6_grant_a => [:i_bufg_sct6, :din]
  port [:i_bufg_sct6, :dout] => :i_bufg_sct6_dout

  instance :i_bufg_sct7, BuffMacroDbuff32xRep1StackNoneWidth8
  port :cpx_sctag7_grant_a => [:i_bufg_sct7, :din]
  port [:i_bufg_sct7, :dout] => :i_bufg_sct7_dout

  instance :i_bufg_io, BuffMacroDbuff32xRep1StackNoneWidth8
  port :cpx_io_grant_a => [:i_bufg_io, :din]
  port [:i_bufg_io, :dout] => :i_bufg_io_dout

  instance :bfg0, CpxBfgDp
  port [:bfg0, :cpx_sctag_grant_cx] => :bfg0_cpx_sctag_grant_cx
  port :cpx_sctag0_grant_a_0 => [:bfg0, :cpx_sctag_grant_ca]
  port :tcu_scan_en_bfd_lt => [:bfg0, :tcu_scan_en]
  port :l2clk => [:bfg0, :l2clk]
  port :bfg0_scanin => [:bfg0, :scan_in]
  port :tcu_pce_ov_bfd_lt => [:bfg0, :tcu_pce_ov]
  port :ccx_aclk_bfd_lt => [:bfg0, :ccx_aclk]
  port :ccx_bclk_bfd_lt => [:bfg0, :ccx_bclk]
  port [:bfg0, :scan_out] => :bfg0_scanout
  port [:bfg0, :ccx_aclk_out] => :ccx_aclk_bfg_0
  port [:bfg0, :ccx_bclk_out] => :ccx_bclk_bfg_0
  port [:bfg0, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_0
  port [:bfg0, :tcu_scan_en_out] => :tcu_scan_en_bfg_0

  instance :bfg1, CpxBfgDp
  port [:bfg1, :cpx_sctag_grant_cx] => :bfg1_cpx_sctag_grant_cx
  port :cpx_sctag1_grant_a_0 => [:bfg1, :cpx_sctag_grant_ca]
  port :tcu_scan_en_bfd_t => [:bfg1, :tcu_scan_en]
  port :l2clk => [:bfg1, :l2clk]
  port :bfg1_scanin => [:bfg1, :scan_in]
  port :tcu_pce_ov_bfd_t => [:bfg1, :tcu_pce_ov]
  port :ccx_aclk_bfd_t => [:bfg1, :ccx_aclk]
  port :ccx_bclk_bfd_t => [:bfg1, :ccx_bclk]
  port [:bfg1, :scan_out] => :bfg1_scanout
  port [:bfg1, :ccx_aclk_out] => :ccx_aclk_bfg_1_unused
  port [:bfg1, :ccx_bclk_out] => :ccx_bclk_bfg_1_unused
  port [:bfg1, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_1_unused
  port [:bfg1, :tcu_scan_en_out] => :tcu_scan_en_bfg_1_unused

  instance :bfg2, CpxBfgDp
  port [:bfg2, :cpx_sctag_grant_cx] => :bfg2_cpx_sctag_grant_cx
  port :cpx_sctag2_grant_a_0 => [:bfg2, :cpx_sctag_grant_ca]
  port :tcu_scan_en_bfd_lb => [:bfg2, :tcu_scan_en]
  port :l2clk => [:bfg2, :l2clk]
  port :bfg2_scanin => [:bfg2, :scan_in]
  port :tcu_pce_ov_bfd_lb => [:bfg2, :tcu_pce_ov]
  port :ccx_aclk_bfd_lb => [:bfg2, :ccx_aclk]
  port :ccx_bclk_bfd_lb => [:bfg2, :ccx_bclk]
  port [:bfg2, :scan_out] => :bfg2_scanout
  port [:bfg2, :ccx_aclk_out] => :ccx_aclk_bfg_2_unused
  port [:bfg2, :ccx_bclk_out] => :ccx_bclk_bfg_2_unused
  port [:bfg2, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_2_unused
  port [:bfg2, :tcu_scan_en_out] => :tcu_scan_en_bfg_2_unused

  instance :bfg3, CpxBfgDp
  port [:bfg3, :cpx_sctag_grant_cx] => :bfg3_cpx_sctag_grant_cx
  port :cpx_sctag3_grant_a_0 => [:bfg3, :cpx_sctag_grant_ca]
  port :tcu_scan_en_bfd_b => [:bfg3, :tcu_scan_en]
  port :l2clk => [:bfg3, :l2clk]
  port :bfg3_scanin => [:bfg3, :scan_in]
  port :tcu_pce_ov_bfd_b => [:bfg3, :tcu_pce_ov]
  port :ccx_aclk_bfd_b => [:bfg3, :ccx_aclk]
  port :ccx_bclk_bfd_b => [:bfg3, :ccx_bclk]
  port [:bfg3, :scan_out] => :bfg3_scanout
  port [:bfg3, :ccx_aclk_out] => :ccx_aclk_bfg_3_unused
  port [:bfg3, :ccx_bclk_out] => :ccx_bclk_bfg_3_unused
  port [:bfg3, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_3_unused
  port [:bfg3, :tcu_scan_en_out] => :tcu_scan_en_bfg_3_unused

  instance :bfg4, CpxBfgDp
  port [:bfg4, :cpx_sctag_grant_cx] => :bfg4_cpx_sctag_grant_cx
  port :cpx_sctag4_grant_a_0 => [:bfg4, :cpx_sctag_grant_ca]
  port :tcu_scan_en_bfd_rt => [:bfg4, :tcu_scan_en]
  port :l2clk => [:bfg4, :l2clk]
  port :bfg4_scanin => [:bfg4, :scan_in]
  port :tcu_pce_ov_bfd_rt => [:bfg4, :tcu_pce_ov]
  port :ccx_aclk_bfd_rt => [:bfg4, :ccx_aclk]
  port :ccx_bclk_bfd_rt => [:bfg4, :ccx_bclk]
  port [:bfg4, :scan_out] => :bfg4_scanout
  port [:bfg4, :ccx_aclk_out] => :ccx_aclk_bfg_4_unused
  port [:bfg4, :ccx_bclk_out] => :ccx_bclk_bfg_4_unused
  port [:bfg4, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_4_unused
  port [:bfg4, :tcu_scan_en_out] => :tcu_scan_en_bfg_4_unused

  instance :bfg5, CpxBfgDp
  port [:bfg5, :cpx_sctag_grant_cx] => :bfg5_cpx_sctag_grant_cx
  port :cpx_sctag5_grant_a_0 => [:bfg5, :cpx_sctag_grant_ca]
  port :tcu_scan_en_bfd_t => [:bfg5, :tcu_scan_en]
  port :l2clk => [:bfg5, :l2clk]
  port :bfg5_scanin => [:bfg5, :scan_in]
  port :tcu_pce_ov_bfd_t => [:bfg5, :tcu_pce_ov]
  port :ccx_aclk_bfd_t => [:bfg5, :ccx_aclk]
  port :ccx_bclk_bfd_t => [:bfg5, :ccx_bclk]
  port [:bfg5, :scan_out] => :bfg5_scanout
  port [:bfg5, :ccx_aclk_out] => :ccx_aclk_bfg_5_unused
  port [:bfg5, :ccx_bclk_out] => :ccx_bclk_bfg_5_unused
  port [:bfg5, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_5_unused
  port [:bfg5, :tcu_scan_en_out] => :tcu_scan_en_bfg_5_unused

  instance :bfg6, CpxBfgDp
  port [:bfg6, :cpx_sctag_grant_cx] => :bfg6_cpx_sctag_grant_cx
  port :cpx_sctag6_grant_a_0 => [:bfg6, :cpx_sctag_grant_ca]
  port :tcu_scan_en_bfd_rb => [:bfg6, :tcu_scan_en]
  port :l2clk => [:bfg6, :l2clk]
  port :bfg6_scanin => [:bfg6, :scan_in]
  port :tcu_pce_ov_bfd_rb => [:bfg6, :tcu_pce_ov]
  port :ccx_aclk_bfd_rb => [:bfg6, :ccx_aclk]
  port :ccx_bclk_bfd_rb => [:bfg6, :ccx_bclk]
  port [:bfg6, :scan_out] => :bfg6_scanout
  port [:bfg6, :ccx_aclk_out] => :ccx_aclk_bfg_6_unused
  port [:bfg6, :ccx_bclk_out] => :ccx_bclk_bfg_6_unused
  port [:bfg6, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_6_unused
  port [:bfg6, :tcu_scan_en_out] => :tcu_scan_en_bfg_6_unused

  instance :bfg7, CpxBfgDp
  port [:bfg7, :cpx_sctag_grant_cx] => :bfg7_cpx_sctag_grant_cx
  port :cpx_sctag7_grant_a_0 => [:bfg7, :cpx_sctag_grant_ca]
  port :tcu_scan_en_bfd_b => [:bfg7, :tcu_scan_en]
  port :l2clk => [:bfg7, :l2clk]
  port :bfg7_scanin => [:bfg7, :scan_in]
  port :tcu_pce_ov_bfd_b => [:bfg7, :tcu_pce_ov]
  port :ccx_aclk_bfd_b => [:bfg7, :ccx_aclk]
  port :ccx_bclk_bfd_b => [:bfg7, :ccx_bclk]
  port [:bfg7, :scan_out] => :bfg7_scanout
  port [:bfg7, :ccx_aclk_out] => :ccx_aclk_bfg_7_unused
  port [:bfg7, :ccx_bclk_out] => :ccx_bclk_bfg_7_unused
  port [:bfg7, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_7_unused
  port [:bfg7, :tcu_scan_en_out] => :tcu_scan_en_bfg_7_unused

  instance :bfg8, CpxBfgDp
  port [:bfg8, :cpx_sctag_grant_cx] => :bfg8_cpx_sctag_grant_cx
  port :cpx_io_grant_a_0 => [:bfg8, :cpx_sctag_grant_ca]
  port :tcu_scan_en_bfg_0 => [:bfg8, :tcu_scan_en]
  port :l2clk => [:bfg8, :l2clk]
  port :bfg8_scanin => [:bfg8, :scan_in]
  port :tcu_pce_ov_bfg_0 => [:bfg8, :tcu_pce_ov]
  port :ccx_aclk_bfg_0 => [:bfg8, :ccx_aclk]
  port :ccx_bclk_bfg_0 => [:bfg8, :ccx_bclk]
  port [:bfg8, :scan_out] => :bfg8_scanout
  port [:bfg8, :ccx_aclk_out] => :ccx_aclk_bfg_8_unused
  port [:bfg8, :ccx_bclk_out] => :ccx_bclk_bfg_8_unused
  port [:bfg8, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_8_unused
  port [:bfg8, :tcu_scan_en_out] => :tcu_scan_en_bfg_8_unused

  instance :buf_io, CpxOb1Dp
  port [:buf_io, :cpx_spc_data_cx2] => :buf_io_cpx_spc_data_cx2
  port :io_cpx_data_ca => [:buf_io, :cpx_spc_data_cx2_prebuf]

  instance :bfd_io, CpxBfdDp
  port [:bfd_io, :cpx_spc_data_cx2] => :bfd_io_cpx_spc_data_cx2
  port :io_cpx_data_ca_buf => [:bfd_io, :cpx_spc_data_x_]
  port :tcu_scan_en_bfd_lt => [:bfd_io, :tcu_scan_en]
  port :l2clk => [:bfd_io, :l2clk]
  port :bfd_io_scanin => [:bfd_io, :scan_in]
  port :tcu_pce_ov_bfd_lt => [:bfd_io, :tcu_pce_ov]
  port :ccx_aclk_bfd_lt => [:bfd_io, :ccx_aclk]
  port :ccx_bclk_bfd_lt => [:bfd_io, :ccx_bclk]
  port [:bfd_io, :scan_out] => :bfd_io_scanout
  port [:bfd_io, :ccx_aclk_out] => :ccx_aclk_bfd_io_unused
  port [:bfd_io, :ccx_bclk_out] => :ccx_bclk_bfd_io_unused
  port [:bfd_io, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_io_unused
  port [:bfd_io, :tcu_scan_en_out] => :tcu_scan_en_bfd_io_unused

  instance :i_bufq_sct0_l, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct0_l_din => [:i_bufq_sct0_l, :din]
  port [:i_bufq_sct0_l, :dout] => :i_bufq_sct0_l_dout

  instance :i_bufq_sct0_r, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct0_r_din => [:i_bufq_sct0_r, :din]
  port [:i_bufq_sct0_r, :dout] => :i_bufq_sct0_r_dout

  instance :i_bufq_sct1_l, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct1_l_din => [:i_bufq_sct1_l, :din]
  port [:i_bufq_sct1_l, :dout] => :i_bufq_sct1_l_dout

  instance :i_bufq_sct1_r, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct1_r_din => [:i_bufq_sct1_r, :din]
  port [:i_bufq_sct1_r, :dout] => :i_bufq_sct1_r_dout

  instance :i_bufq_sct2_l, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct2_l_din => [:i_bufq_sct2_l, :din]
  port [:i_bufq_sct2_l, :dout] => :i_bufq_sct2_l_dout

  instance :i_bufq_sct2_r, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct2_r_din => [:i_bufq_sct2_r, :din]
  port [:i_bufq_sct2_r, :dout] => :i_bufq_sct2_r_dout

  instance :i_bufq_sct3_l, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct3_l_din => [:i_bufq_sct3_l, :din]
  port [:i_bufq_sct3_l, :dout] => :i_bufq_sct3_l_dout

  instance :i_bufq_sct3_r, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct3_r_din => [:i_bufq_sct3_r, :din]
  port [:i_bufq_sct3_r, :dout] => :i_bufq_sct3_r_dout

  instance :i_bufq_sct4_l, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct4_l_din => [:i_bufq_sct4_l, :din]
  port [:i_bufq_sct4_l, :dout] => :i_bufq_sct4_l_dout

  instance :i_bufq_sct4_r, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct4_r_din => [:i_bufq_sct4_r, :din]
  port [:i_bufq_sct4_r, :dout] => :i_bufq_sct4_r_dout

  instance :i_bufq_sct5_l, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct5_l_din => [:i_bufq_sct5_l, :din]
  port [:i_bufq_sct5_l, :dout] => :i_bufq_sct5_l_dout

  instance :i_bufq_sct5_r, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct5_r_din => [:i_bufq_sct5_r, :din]
  port [:i_bufq_sct5_r, :dout] => :i_bufq_sct5_r_dout

  instance :i_bufq_sct6_l, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct6_l_din => [:i_bufq_sct6_l, :din]
  port [:i_bufq_sct6_l, :dout] => :i_bufq_sct6_l_dout

  instance :i_bufq_sct6_r, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct6_r_din => [:i_bufq_sct6_r, :din]
  port [:i_bufq_sct6_r, :dout] => :i_bufq_sct6_r_dout

  instance :i_bufq_sct7_l, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct7_l_din => [:i_bufq_sct7_l, :din]
  port [:i_bufq_sct7_l, :dout] => :i_bufq_sct7_l_dout

  instance :i_bufq_sct7_r, BuffMacroDbuff48xRep1Stack10rWidth9
  port :i_bufq_sct7_r_din => [:i_bufq_sct7_r, :din]
  port [:i_bufq_sct7_r, :dout] => :i_bufq_sct7_r_dout

  instance :buf8_req, BuffMacroDbuff16xRep1StackNoneWidth8
  port :io_cpx_req_cq => [:buf8_req, :din]
  port [:buf8_req, :dout] => :buf8_req_dout

  instance :bfg8_req, CpxBfgDp
  port [:bfg8_req, :cpx_sctag_grant_cx] => :bfg8_req_cpx_sctag_grant_cx
  port :io_cpx_req_cq_buf => [:bfg8_req, :cpx_sctag_grant_ca]
  port :tcu_scan_en_bfg_0 => [:bfg8_req, :tcu_scan_en]
  port :l2clk => [:bfg8_req, :l2clk]
  port :bfg8_req_scanin => [:bfg8_req, :scan_in]
  port :tcu_pce_ov_bfg_0 => [:bfg8_req, :tcu_pce_ov]
  port :ccx_aclk_bfg_0 => [:bfg8_req, :ccx_aclk]
  port :ccx_bclk_bfg_0 => [:bfg8_req, :ccx_bclk]
  port [:bfg8_req, :scan_out] => :bfg8_req_scanout
  port [:bfg8_req, :ccx_aclk_out] => :ccx_aclk_bfg_req_8_unused
  port [:bfg8_req, :ccx_bclk_out] => :ccx_bclk_bfg_req_8_unused
  port [:bfg8_req, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_req_8_unused
  port [:bfg8_req, :tcu_scan_en_out] => :tcu_scan_en_bfg_req_8_unused

  instance :i_inv_sct0_0, InvDiodeMacroDinv16xStack150cWidth150
  port :i_inv_sct0_0_din => [:i_inv_sct0_0, :din]
  port [:i_inv_sct0_0, :dout] => :i_inv_sct0_0_dout

  instance :i_inv_sct0_1, InvMacroDinv40xStack150cWidth150
  port :sctag0_cpx_data_a_ => [:i_inv_sct0_1, :din]
  port [:i_inv_sct0_1, :dout] => :i_inv_sct0_1_dout

  instance :i_inv_sct1_0, InvDiodeMacroDinv16xStack150cWidth150
  port :i_inv_sct1_0_din => [:i_inv_sct1_0, :din]
  port [:i_inv_sct1_0, :dout] => :i_inv_sct1_0_dout

  instance :i_inv_sct1_1, InvMacroDinv40xStack150cWidth150
  port :sctag1_cpx_data_a_ => [:i_inv_sct1_1, :din]
  port [:i_inv_sct1_1, :dout] => :i_inv_sct1_1_dout

  instance :i_inv_sct2_0, InvDiodeMacroDinv16xStack150cWidth150
  port :i_inv_sct2_0_din => [:i_inv_sct2_0, :din]
  port [:i_inv_sct2_0, :dout] => :i_inv_sct2_0_dout

  instance :i_inv_sct2_1, InvMacroDinv40xStack150cWidth150
  port :sctag2_cpx_data_a_ => [:i_inv_sct2_1, :din]
  port [:i_inv_sct2_1, :dout] => :i_inv_sct2_1_dout

  instance :i_inv_sct3_0, InvDiodeMacroDinv16xStack150cWidth150
  port :i_inv_sct3_0_din => [:i_inv_sct3_0, :din]
  port [:i_inv_sct3_0, :dout] => :i_inv_sct3_0_dout

  instance :i_inv_sct3_1, InvMacroDinv40xStack150cWidth150
  port :sctag3_cpx_data_a_ => [:i_inv_sct3_1, :din]
  port [:i_inv_sct3_1, :dout] => :i_inv_sct3_1_dout

  instance :i_inv_sct4_0, InvDiodeMacroDinv16xStack150cWidth150
  port :i_inv_sct4_0_din => [:i_inv_sct4_0, :din]
  port [:i_inv_sct4_0, :dout] => :i_inv_sct4_0_dout

  instance :i_inv_sct4_1, InvMacroDinv40xStack150cWidth150
  port :sctag4_cpx_data_a_ => [:i_inv_sct4_1, :din]
  port [:i_inv_sct4_1, :dout] => :i_inv_sct4_1_dout

  instance :i_inv_sct5_0, InvDiodeMacroDinv16xStack150cWidth150
  port :i_inv_sct5_0_din => [:i_inv_sct5_0, :din]
  port [:i_inv_sct5_0, :dout] => :i_inv_sct5_0_dout

  instance :i_inv_sct5_1, InvMacroDinv40xStack150cWidth150
  port :sctag5_cpx_data_a_ => [:i_inv_sct5_1, :din]
  port [:i_inv_sct5_1, :dout] => :i_inv_sct5_1_dout

  instance :i_inv_sct6_0, InvDiodeMacroDinv16xStack150cWidth150
  port :i_inv_sct6_0_din => [:i_inv_sct6_0, :din]
  port [:i_inv_sct6_0, :dout] => :i_inv_sct6_0_dout

  instance :i_inv_sct6_1, InvMacroDinv40xStack150cWidth150
  port :sctag6_cpx_data_a_ => [:i_inv_sct6_1, :din]
  port [:i_inv_sct6_1, :dout] => :i_inv_sct6_1_dout

  instance :i_inv_sct7_0, InvDiodeMacroDinv16xStack150cWidth150
  port :i_inv_sct7_0_din => [:i_inv_sct7_0, :din]
  port [:i_inv_sct7_0, :dout] => :i_inv_sct7_0_dout

  instance :i_inv_sct7_1, InvMacroDinv40xStack150cWidth150
  port :sctag7_cpx_data_a_ => [:i_inv_sct7_1, :din]
  port [:i_inv_sct7_1, :dout] => :i_inv_sct7_1_dout

  instance :i_bufd_io_1, BuffMacroDbuff8xMinbuff1Stack150cWidth150
  port :i_bufd_io_1_din => [:i_bufd_io_1, :din]
  port [:i_bufd_io_1, :dout] => :i_bufd_io_1_dout

  instance :i_inv_io_1, InvMacroDinv32xStack150cWidth150
  port :io_cpx_data_a_ => [:i_inv_io_1, :din]
  port [:i_inv_io_1, :dout] => :i_inv_io_1_dout

  instance :buf_hfn_dpa_t, BuffMacroDbuff32xRep1StackNoneWidth4
  port :buf_hfn_dpa_t_din => [:buf_hfn_dpa_t, :din]
  port [:buf_hfn_dpa_t, :dout] => :buf_hfn_dpa_t_dout

  instance :buf_hfn_bfd_t, BuffMacroDbuff32xRep1StackNoneWidth4
  port :buf_hfn_bfd_t_din => [:buf_hfn_bfd_t, :din]
  port [:buf_hfn_bfd_t, :dout] => :buf_hfn_bfd_t_dout

  instance :buf_hfn_dpa_b, BuffMacroDbuff32xRep1StackNoneWidth4
  port :buf_hfn_dpa_b_din => [:buf_hfn_dpa_b, :din]
  port [:buf_hfn_dpa_b, :dout] => :buf_hfn_dpa_b_dout

  instance :buf_hfn_bfd_b, BuffMacroDbuff32xRep1StackNoneWidth4
  port :buf_hfn_bfd_b_din => [:buf_hfn_bfd_b, :din]
  port [:buf_hfn_bfd_b, :dout] => :buf_hfn_bfd_b_dout

  instance :cpx_dpa, CpxDpa
  port [:cpx_dpa, :cpx_spc0_data_x_] => :cpx_dpa_cpx_spc0_data_x_
  port [:cpx_dpa, :cpx_spc1_data_x_] => :cpx_dpa_cpx_spc1_data_x_
  port [:cpx_dpa, :cpx_spc2_data_x_] => :cpx_dpa_cpx_spc2_data_x_
  port [:cpx_dpa, :cpx_spc3_data_x_] => :cpx_dpa_cpx_spc3_data_x_
  port [:cpx_dpa, :cpx_spc4_data_x_] => :cpx_dpa_cpx_spc4_data_x_
  port [:cpx_dpa, :cpx_spc5_data_x_] => :cpx_dpa_cpx_spc5_data_x_
  port [:cpx_dpa, :cpx_spc6_data_x_] => :cpx_dpa_cpx_spc6_data_x_
  port [:cpx_dpa, :cpx_spc7_data_x_] => :cpx_dpa_cpx_spc7_data_x_
  port :arb0_grant_l_a => [:cpx_dpa, :arb0_grant_l_a]
  port :arb0_q0_holdbar_l_a => [:cpx_dpa, :arb0_q0_holdbar_l_a]
  port :arb0_qsel0_l_a => [:cpx_dpa, :arb0_qsel0_l_a]
  port :arb0_qsel1_l_a => [:cpx_dpa, :arb0_qsel1_l_a]
  port :arb0_shift_l_a => [:cpx_dpa, :arb0_shift_l_a]
  port :arb1_grant_l_a => [:cpx_dpa, :arb1_grant_l_a]
  port :arb1_q0_holdbar_l_a => [:cpx_dpa, :arb1_q0_holdbar_l_a]
  port :arb1_qsel0_l_a => [:cpx_dpa, :arb1_qsel0_l_a]
  port :arb1_qsel1_l_a => [:cpx_dpa, :arb1_qsel1_l_a]
  port :arb1_shift_l_a => [:cpx_dpa, :arb1_shift_l_a]
  port :arb2_grant_l_a => [:cpx_dpa, :arb2_grant_l_a]
  port :arb2_q0_holdbar_l_a => [:cpx_dpa, :arb2_q0_holdbar_l_a]
  port :arb2_qsel0_l_a => [:cpx_dpa, :arb2_qsel0_l_a]
  port :arb2_qsel1_l_a => [:cpx_dpa, :arb2_qsel1_l_a]
  port :arb2_shift_l_a => [:cpx_dpa, :arb2_shift_l_a]
  port :arb3_grant_l_a => [:cpx_dpa, :arb3_grant_l_a]
  port :arb3_q0_holdbar_l_a => [:cpx_dpa, :arb3_q0_holdbar_l_a]
  port :arb3_qsel0_l_a => [:cpx_dpa, :arb3_qsel0_l_a]
  port :arb3_qsel1_l_a => [:cpx_dpa, :arb3_qsel1_l_a]
  port :arb3_shift_l_a => [:cpx_dpa, :arb3_shift_l_a]
  port :arb4_grant_l_a => [:cpx_dpa, :arb4_grant_l_a]
  port :arb4_q0_holdbar_l_a => [:cpx_dpa, :arb4_q0_holdbar_l_a]
  port :arb4_qsel0_l_a => [:cpx_dpa, :arb4_qsel0_l_a]
  port :arb4_qsel1_l_a => [:cpx_dpa, :arb4_qsel1_l_a]
  port :arb4_shift_l_a => [:cpx_dpa, :arb4_shift_l_a]
  port :arb5_grant_l_a => [:cpx_dpa, :arb5_grant_l_a]
  port :arb5_q0_holdbar_l_a => [:cpx_dpa, :arb5_q0_holdbar_l_a]
  port :arb5_qsel0_l_a => [:cpx_dpa, :arb5_qsel0_l_a]
  port :arb5_qsel1_l_a => [:cpx_dpa, :arb5_qsel1_l_a]
  port :arb5_shift_l_a => [:cpx_dpa, :arb5_shift_l_a]
  port :arb6_grant_l_a => [:cpx_dpa, :arb6_grant_l_a]
  port :arb6_q0_holdbar_l_a => [:cpx_dpa, :arb6_q0_holdbar_l_a]
  port :arb6_qsel0_l_a => [:cpx_dpa, :arb6_qsel0_l_a]
  port :arb6_qsel1_l_a => [:cpx_dpa, :arb6_qsel1_l_a]
  port :arb6_shift_l_a => [:cpx_dpa, :arb6_shift_l_a]
  port :arb7_grant_l_a => [:cpx_dpa, :arb7_grant_l_a]
  port :arb7_q0_holdbar_l_a => [:cpx_dpa, :arb7_q0_holdbar_l_a]
  port :arb7_qsel0_l_a => [:cpx_dpa, :arb7_qsel0_l_a]
  port :arb7_qsel1_l_a => [:cpx_dpa, :arb7_qsel1_l_a]
  port :arb7_shift_l_a => [:cpx_dpa, :arb7_shift_l_a]
  port :arb0_grant_r_a => [:cpx_dpa, :arb0_grant_r_a]
  port :arb0_q0_holdbar_r_a => [:cpx_dpa, :arb0_q0_holdbar_r_a]
  port :arb0_qsel0_r_a => [:cpx_dpa, :arb0_qsel0_r_a]
  port :arb0_qsel1_r_a => [:cpx_dpa, :arb0_qsel1_r_a]
  port :arb0_shift_r_a => [:cpx_dpa, :arb0_shift_r_a]
  port :arb1_grant_r_a => [:cpx_dpa, :arb1_grant_r_a]
  port :arb1_q0_holdbar_r_a => [:cpx_dpa, :arb1_q0_holdbar_r_a]
  port :arb1_qsel0_r_a => [:cpx_dpa, :arb1_qsel0_r_a]
  port :arb1_qsel1_r_a => [:cpx_dpa, :arb1_qsel1_r_a]
  port :arb1_shift_r_a => [:cpx_dpa, :arb1_shift_r_a]
  port :arb2_grant_r_a => [:cpx_dpa, :arb2_grant_r_a]
  port :arb2_q0_holdbar_r_a => [:cpx_dpa, :arb2_q0_holdbar_r_a]
  port :arb2_qsel0_r_a => [:cpx_dpa, :arb2_qsel0_r_a]
  port :arb2_qsel1_r_a => [:cpx_dpa, :arb2_qsel1_r_a]
  port :arb2_shift_r_a => [:cpx_dpa, :arb2_shift_r_a]
  port :arb3_grant_r_a => [:cpx_dpa, :arb3_grant_r_a]
  port :arb3_q0_holdbar_r_a => [:cpx_dpa, :arb3_q0_holdbar_r_a]
  port :arb3_qsel0_r_a => [:cpx_dpa, :arb3_qsel0_r_a]
  port :arb3_qsel1_r_a => [:cpx_dpa, :arb3_qsel1_r_a]
  port :arb3_shift_r_a => [:cpx_dpa, :arb3_shift_r_a]
  port :arb4_grant_r_a => [:cpx_dpa, :arb4_grant_r_a]
  port :arb4_q0_holdbar_r_a => [:cpx_dpa, :arb4_q0_holdbar_r_a]
  port :arb4_qsel0_r_a => [:cpx_dpa, :arb4_qsel0_r_a]
  port :arb4_qsel1_r_a => [:cpx_dpa, :arb4_qsel1_r_a]
  port :arb4_shift_r_a => [:cpx_dpa, :arb4_shift_r_a]
  port :arb5_grant_r_a => [:cpx_dpa, :arb5_grant_r_a]
  port :arb5_q0_holdbar_r_a => [:cpx_dpa, :arb5_q0_holdbar_r_a]
  port :arb5_qsel0_r_a => [:cpx_dpa, :arb5_qsel0_r_a]
  port :arb5_qsel1_r_a => [:cpx_dpa, :arb5_qsel1_r_a]
  port :arb5_shift_r_a => [:cpx_dpa, :arb5_shift_r_a]
  port :arb6_grant_r_a => [:cpx_dpa, :arb6_grant_r_a]
  port :arb6_q0_holdbar_r_a => [:cpx_dpa, :arb6_q0_holdbar_r_a]
  port :arb6_qsel0_r_a => [:cpx_dpa, :arb6_qsel0_r_a]
  port :arb6_qsel1_r_a => [:cpx_dpa, :arb6_qsel1_r_a]
  port :arb6_shift_r_a => [:cpx_dpa, :arb6_shift_r_a]
  port :arb7_grant_r_a => [:cpx_dpa, :arb7_grant_r_a]
  port :arb7_q0_holdbar_r_a => [:cpx_dpa, :arb7_q0_holdbar_r_a]
  port :arb7_qsel0_r_a => [:cpx_dpa, :arb7_qsel0_r_a]
  port :arb7_qsel1_r_a => [:cpx_dpa, :arb7_qsel1_r_a]
  port :arb7_shift_r_a => [:cpx_dpa, :arb7_shift_r_a]
  port :io_cpx_data_a => [:cpx_dpa, :io_cpx_data_a]
  port :sctag0_cpx_data_a => [:cpx_dpa, :scache0_cpx_data_a]
  port :sctag1_cpx_data_a => [:cpx_dpa, :scache1_cpx_data_a]
  port :sctag2_cpx_data_a => [:cpx_dpa, :scache2_cpx_data_a]
  port :sctag3_cpx_data_a => [:cpx_dpa, :scache3_cpx_data_a]
  port :sctag4_cpx_data_a => [:cpx_dpa, :scache4_cpx_data_a]
  port :sctag5_cpx_data_a => [:cpx_dpa, :scache5_cpx_data_a]
  port :sctag6_cpx_data_a => [:cpx_dpa, :scache6_cpx_data_a]
  port :sctag7_cpx_data_a => [:cpx_dpa, :scache7_cpx_data_a]
  port :l2clk => [:cpx_dpa, :l2clk]
  port :cpx_dpa_scanin => [:cpx_dpa, :scan_in]
  port :tcu_pce_ov_dpa_t => [:cpx_dpa, :tcu_pce_ov_t]
  port :tcu_scan_en_dpa_t => [:cpx_dpa, :tcu_scan_en_t]
  port :ccx_aclk_dpa_t => [:cpx_dpa, :ccx_aclk_t]
  port :ccx_bclk_dpa_t => [:cpx_dpa, :ccx_bclk_t]
  port :tcu_pce_ov_dpa_b => [:cpx_dpa, :tcu_pce_ov_b]
  port :tcu_scan_en_dpa_b => [:cpx_dpa, :tcu_scan_en_b]
  port :ccx_aclk_dpa_b => [:cpx_dpa, :ccx_aclk_b]
  port :ccx_bclk_dpa_b => [:cpx_dpa, :ccx_bclk_b]
  port [:cpx_dpa, :scan_out] => :cpx_dpa_scanout

  instance :bfd0, CpxBfdDp
  port [:bfd0, :cpx_spc_data_cx2] => :bfd0_cpx_spc_data_cx2
  port :bfd0_cpx_spc_data_x_ => [:bfd0, :cpx_spc_data_x_]
  port :tcu_scan_en_bfd_1 => [:bfd0, :tcu_scan_en]
  port :l2clk => [:bfd0, :l2clk]
  port :bfd0_scanin => [:bfd0, :scan_in]
  port :tcu_pce_ov_bfd_1 => [:bfd0, :tcu_pce_ov]
  port :ccx_aclk_bfd_1 => [:bfd0, :ccx_aclk]
  port :ccx_bclk_bfd_1 => [:bfd0, :ccx_bclk]
  port [:bfd0, :scan_out] => :bfd0_scanout
  port [:bfd0, :ccx_aclk_out] => :ccx_aclk_bfd_lt
  port [:bfd0, :ccx_bclk_out] => :ccx_bclk_bfd_lt
  port [:bfd0, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_lt
  port [:bfd0, :tcu_scan_en_out] => :tcu_scan_en_bfd_lt

  instance :ob_0, CpxOb1Dp
  port [:ob_0, :cpx_spc_data_cx2] => :ob_0_cpx_spc_data_cx2
  port :cpx_spc0_data_cx2_prebuf => [:ob_0, :cpx_spc_data_cx2_prebuf]

  instance :bfd1, CpxBfdDp
  port [:bfd1, :cpx_spc_data_cx2] => :bfd1_cpx_spc_data_cx2
  port :bfd1_cpx_spc_data_x_ => [:bfd1, :cpx_spc_data_x_]
  port :tcu_scan_en_bfd_t => [:bfd1, :tcu_scan_en]
  port :l2clk => [:bfd1, :l2clk]
  port :bfd1_scanin => [:bfd1, :scan_in]
  port :tcu_pce_ov_bfd_t => [:bfd1, :tcu_pce_ov]
  port :ccx_aclk_bfd_t => [:bfd1, :ccx_aclk]
  port :ccx_bclk_bfd_t => [:bfd1, :ccx_bclk]
  port [:bfd1, :scan_out] => :bfd1_scanout
  port [:bfd1, :ccx_aclk_out] => :ccx_aclk_bfd_1
  port [:bfd1, :ccx_bclk_out] => :ccx_bclk_bfd_1
  port [:bfd1, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_1
  port [:bfd1, :tcu_scan_en_out] => :tcu_scan_en_bfd_1

  instance :ob_1, CpxOb1Dp
  port [:ob_1, :cpx_spc_data_cx2] => :ob_1_cpx_spc_data_cx2
  port :cpx_spc1_data_cx2_prebuf => [:ob_1, :cpx_spc_data_cx2_prebuf]

  instance :bfd2, CpxBfdDp
  port [:bfd2, :cpx_spc_data_cx2] => :bfd2_cpx_spc_data_cx2
  port :bfd2_cpx_spc_data_x_ => [:bfd2, :cpx_spc_data_x_]
  port :tcu_scan_en_bfd_3 => [:bfd2, :tcu_scan_en]
  port :l2clk => [:bfd2, :l2clk]
  port :bfd2_scanin => [:bfd2, :scan_in]
  port :tcu_pce_ov_bfd_3 => [:bfd2, :tcu_pce_ov]
  port :ccx_aclk_bfd_3 => [:bfd2, :ccx_aclk]
  port :ccx_bclk_bfd_3 => [:bfd2, :ccx_bclk]
  port [:bfd2, :scan_out] => :bfd2_scanout
  port [:bfd2, :ccx_aclk_out] => :ccx_aclk_bfd_lb
  port [:bfd2, :ccx_bclk_out] => :ccx_bclk_bfd_lb
  port [:bfd2, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_lb
  port [:bfd2, :tcu_scan_en_out] => :tcu_scan_en_bfd_lb

  instance :ob_2, CpxOb1Dp
  port [:ob_2, :cpx_spc_data_cx2] => :ob_2_cpx_spc_data_cx2
  port :cpx_spc2_data_cx2_prebuf => [:ob_2, :cpx_spc_data_cx2_prebuf]

  instance :bfd3, CpxBfdDp
  port [:bfd3, :cpx_spc_data_cx2] => :bfd3_cpx_spc_data_cx2
  port :bfd3_cpx_spc_data_x_ => [:bfd3, :cpx_spc_data_x_]
  port :tcu_scan_en_bfd_b => [:bfd3, :tcu_scan_en]
  port :l2clk => [:bfd3, :l2clk]
  port :bfd3_scanin => [:bfd3, :scan_in]
  port :tcu_pce_ov_bfd_b => [:bfd3, :tcu_pce_ov]
  port :ccx_aclk_bfd_b => [:bfd3, :ccx_aclk]
  port :ccx_bclk_bfd_b => [:bfd3, :ccx_bclk]
  port [:bfd3, :scan_out] => :bfd3_scanout
  port [:bfd3, :ccx_aclk_out] => :ccx_aclk_bfd_3
  port [:bfd3, :ccx_bclk_out] => :ccx_bclk_bfd_3
  port [:bfd3, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_3
  port [:bfd3, :tcu_scan_en_out] => :tcu_scan_en_bfd_3

  instance :ob_3, CpxOb1Dp
  port [:ob_3, :cpx_spc_data_cx2] => :ob_3_cpx_spc_data_cx2
  port :cpx_spc3_data_cx2_prebuf => [:ob_3, :cpx_spc_data_cx2_prebuf]

  instance :bfd4, CpxBfdDp
  port [:bfd4, :cpx_spc_data_cx2] => :bfd4_cpx_spc_data_cx2
  port :bfd4_cpx_spc_data_x_ => [:bfd4, :cpx_spc_data_x_]
  port :tcu_scan_en_bfd_5 => [:bfd4, :tcu_scan_en]
  port :l2clk => [:bfd4, :l2clk]
  port :bfd4_scanin => [:bfd4, :scan_in]
  port :tcu_pce_ov_bfd_5 => [:bfd4, :tcu_pce_ov]
  port :ccx_aclk_bfd_5 => [:bfd4, :ccx_aclk]
  port :ccx_bclk_bfd_5 => [:bfd4, :ccx_bclk]
  port [:bfd4, :scan_out] => :bfd4_scanout
  port [:bfd4, :ccx_aclk_out] => :ccx_aclk_bfd_rt
  port [:bfd4, :ccx_bclk_out] => :ccx_bclk_bfd_rt
  port [:bfd4, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_rt
  port [:bfd4, :tcu_scan_en_out] => :tcu_scan_en_bfd_rt

  instance :ob_4, CpxOb2Dp
  port [:ob_4, :cpx_spc_data_cx2] => :ob_4_cpx_spc_data_cx2
  port :cpx_spc4_data_cx2_prebuf => [:ob_4, :cpx_spc_data_cx2_prebuf]

  instance :bfd5, CpxBfdDp
  port [:bfd5, :cpx_spc_data_cx2] => :bfd5_cpx_spc_data_cx2
  port :bfd5_cpx_spc_data_x_ => [:bfd5, :cpx_spc_data_x_]
  port :tcu_scan_en_bfd_t => [:bfd5, :tcu_scan_en]
  port :l2clk => [:bfd5, :l2clk]
  port :bfd5_scanin => [:bfd5, :scan_in]
  port :tcu_pce_ov_bfd_t => [:bfd5, :tcu_pce_ov]
  port :ccx_aclk_bfd_t => [:bfd5, :ccx_aclk]
  port :ccx_bclk_bfd_t => [:bfd5, :ccx_bclk]
  port [:bfd5, :scan_out] => :bfd5_scanout
  port [:bfd5, :ccx_aclk_out] => :ccx_aclk_bfd_5
  port [:bfd5, :ccx_bclk_out] => :ccx_bclk_bfd_5
  port [:bfd5, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_5
  port [:bfd5, :tcu_scan_en_out] => :tcu_scan_en_bfd_5

  instance :ob_5, CpxOb2Dp
  port [:ob_5, :cpx_spc_data_cx2] => :ob_5_cpx_spc_data_cx2
  port :cpx_spc5_data_cx2_prebuf => [:ob_5, :cpx_spc_data_cx2_prebuf]

  instance :bfd6, CpxBfdDp
  port [:bfd6, :cpx_spc_data_cx2] => :bfd6_cpx_spc_data_cx2
  port :bfd6_cpx_spc_data_x_ => [:bfd6, :cpx_spc_data_x_]
  port :tcu_scan_en_bfd_7 => [:bfd6, :tcu_scan_en]
  port :l2clk => [:bfd6, :l2clk]
  port :bfd6_scanin => [:bfd6, :scan_in]
  port :tcu_pce_ov_bfd_7 => [:bfd6, :tcu_pce_ov]
  port :ccx_aclk_bfd_7 => [:bfd6, :ccx_aclk]
  port :ccx_bclk_bfd_7 => [:bfd6, :ccx_bclk]
  port [:bfd6, :scan_out] => :bfd6_scanout
  port [:bfd6, :ccx_aclk_out] => :ccx_aclk_bfd_rb
  port [:bfd6, :ccx_bclk_out] => :ccx_bclk_bfd_rb
  port [:bfd6, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_rb
  port [:bfd6, :tcu_scan_en_out] => :tcu_scan_en_bfd_rb

  instance :ob_6, CpxOb2Dp
  port [:ob_6, :cpx_spc_data_cx2] => :ob_6_cpx_spc_data_cx2
  port :cpx_spc6_data_cx2_prebuf => [:ob_6, :cpx_spc_data_cx2_prebuf]

  instance :bfd7, CpxBfdDp
  port [:bfd7, :cpx_spc_data_cx2] => :bfd7_cpx_spc_data_cx2
  port :bfd7_cpx_spc_data_x_ => [:bfd7, :cpx_spc_data_x_]
  port :tcu_scan_en_bfd_b => [:bfd7, :tcu_scan_en]
  port :l2clk => [:bfd7, :l2clk]
  port :bfd7_scanin => [:bfd7, :scan_in]
  port :tcu_pce_ov_bfd_b => [:bfd7, :tcu_pce_ov]
  port :ccx_aclk_bfd_b => [:bfd7, :ccx_aclk]
  port :ccx_bclk_bfd_b => [:bfd7, :ccx_bclk]
  port [:bfd7, :scan_out] => :bfd7_scanout
  port [:bfd7, :ccx_aclk_out] => :ccx_aclk_bfd_7
  port [:bfd7, :ccx_bclk_out] => :ccx_bclk_bfd_7
  port [:bfd7, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_7
  port [:bfd7, :tcu_scan_en_out] => :tcu_scan_en_bfd_7

  instance :ob_7, CpxOb2Dp
  port [:ob_7, :cpx_spc_data_cx2] => :ob_7_cpx_spc_data_cx2
  port :cpx_spc7_data_cx2_prebuf => [:ob_7, :cpx_spc_data_cx2_prebuf]

  instance :i_bufq_l_sct0, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_l_sct0_din => [:i_bufq_l_sct0, :din]
  port [:i_bufq_l_sct0, :dout] => :i_bufq_l_sct0_dout

  instance :i_bufq_l_sct1, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_l_sct1_din => [:i_bufq_l_sct1, :din]
  port [:i_bufq_l_sct1, :dout] => :i_bufq_l_sct1_dout

  instance :i_bufq_l_sct2, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_l_sct2_din => [:i_bufq_l_sct2, :din]
  port [:i_bufq_l_sct2, :dout] => :i_bufq_l_sct2_dout

  instance :i_bufq_l_sct3, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_l_sct3_din => [:i_bufq_l_sct3, :din]
  port [:i_bufq_l_sct3, :dout] => :i_bufq_l_sct3_dout

  instance :i_bufq_l_sct4, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_l_sct4_din => [:i_bufq_l_sct4, :din]
  port [:i_bufq_l_sct4, :dout] => :i_bufq_l_sct4_dout

  instance :i_bufq_l_sct5, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_l_sct5_din => [:i_bufq_l_sct5, :din]
  port [:i_bufq_l_sct5, :dout] => :i_bufq_l_sct5_dout

  instance :i_bufq_l_sct6, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_l_sct6_din => [:i_bufq_l_sct6, :din]
  port [:i_bufq_l_sct6, :dout] => :i_bufq_l_sct6_dout

  instance :i_bufq_l_sct7, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_l_sct7_din => [:i_bufq_l_sct7, :din]
  port [:i_bufq_l_sct7, :dout] => :i_bufq_l_sct7_dout

  instance :i_bufq_l_io, BuffMacroDbuff48xRep1Stack10rWidth8
  port :io_cpx_req_cq_d1 => [:i_bufq_l_io, :din]
  port [:i_bufq_l_io, :dout] => :i_bufq_l_io_dout

  instance :buf_hfn_arb_lt, BuffMacroDbuff32xRep1StackNoneWidth4
  port :buf_hfn_arb_lt_din => [:buf_hfn_arb_lt, :din]
  port [:buf_hfn_arb_lt, :dout] => :buf_hfn_arb_lt_dout

  instance :buf_hfn_arb_lb, BuffMacroDbuff32xRep1StackNoneWidth4
  port :buf_hfn_arb_lb_din => [:buf_hfn_arb_lb, :din]
  port [:buf_hfn_arb_lb, :dout] => :buf_hfn_arb_lb_dout

  instance :buf_hfn_arb_rt, BuffMacroDbuff32xRep1StackNoneWidth4
  port :buf_hfn_arb_rt_din => [:buf_hfn_arb_rt, :din]
  port [:buf_hfn_arb_rt, :dout] => :buf_hfn_arb_rt_dout

  instance :buf_hfn_arb_rb, BuffMacroDbuff32xRep1StackNoneWidth4
  port :buf_hfn_arb_rb_din => [:buf_hfn_arb_rb, :din]
  port [:buf_hfn_arb_rb, :dout] => :buf_hfn_arb_rb_dout

  instance :cpx_arbl0, CcxArb
  port [:cpx_arbl0, :arb_grant_a] => :cpx_arbl0_arb_grant_a
  port [:cpx_arbl0, :arb_q0_holdbar_a] => :cpx_arbl0_arb_q0_holdbar_a
  port [:cpx_arbl0, :arb_qsel0_a] => :cpx_arbl0_arb_qsel0_a
  port [:cpx_arbl0, :arb_qsel1_a] => :cpx_arbl0_arb_qsel1_a
  port [:cpx_arbl0, :arb_shift_a] => :cpx_arbl0_arb_shift_a
  port [:cpx_arbl0, :arb_src0_grant_a] => :cpx_arbl0_arb_src0_grant_a
  port [:cpx_arbl0, :arb_src1_grant_a] => :cpx_arbl0_arb_src1_grant_a
  port [:cpx_arbl0, :arb_src2_grant_a] => :cpx_arbl0_arb_src2_grant_a
  port [:cpx_arbl0, :arb_src3_grant_a] => :cpx_arbl0_arb_src3_grant_a
  port [:cpx_arbl0, :arb_src4_grant_a] => :cpx_arbl0_arb_src4_grant_a
  port [:cpx_arbl0, :arb_src5_grant_a] => :cpx_arbl0_arb_src5_grant_a
  port [:cpx_arbl0, :arb_src6_grant_a] => :cpx_arbl0_arb_src6_grant_a
  port [:cpx_arbl0, :arb_src7_grant_a] => :cpx_arbl0_arb_src7_grant_a
  port [:cpx_arbl0, :arb_src8_grant_a] => :cpx_arbl0_arb_src8_grant_a
  port [:cpx_arbl0, :ccx_dest_atom_a] => :cpx_arbl0_ccx_dest_atom_a
  port [:cpx_arbl0, :ccx_dest_data_rdy_a] => :cpx_arbl0_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_lq_t => [:cpx_arbl0, :src0_arb_atom_q]
  port :cpx_arbl0_src0_arb_req_q => [:cpx_arbl0, :src0_arb_req_q]
  port :sctag1_cpx_atom_lq_t => [:cpx_arbl0, :src1_arb_atom_q]
  port :cpx_arbl0_src1_arb_req_q => [:cpx_arbl0, :src1_arb_req_q]
  port :sctag2_cpx_atom_lq_t => [:cpx_arbl0, :src2_arb_atom_q]
  port :cpx_arbl0_src2_arb_req_q => [:cpx_arbl0, :src2_arb_req_q]
  port :sctag3_cpx_atom_lq_t => [:cpx_arbl0, :src3_arb_atom_q]
  port :cpx_arbl0_src3_arb_req_q => [:cpx_arbl0, :src3_arb_req_q]
  port :sctag4_cpx_atom_lq_t => [:cpx_arbl0, :src4_arb_atom_q]
  port :cpx_arbl0_src4_arb_req_q => [:cpx_arbl0, :src4_arb_req_q]
  port :sctag5_cpx_atom_lq_t => [:cpx_arbl0, :src5_arb_atom_q]
  port :cpx_arbl0_src5_arb_req_q => [:cpx_arbl0, :src5_arb_req_q]
  port :sctag6_cpx_atom_lq_t => [:cpx_arbl0, :src6_arb_atom_q]
  port :cpx_arbl0_src6_arb_req_q => [:cpx_arbl0, :src6_arb_req_q]
  port :sctag7_cpx_atom_lq_t => [:cpx_arbl0, :src7_arb_atom_q]
  port :cpx_arbl0_src7_arb_req_q => [:cpx_arbl0, :src7_arb_req_q]
  port :cpx_arbl0_src8_arb_atom_q => [:cpx_arbl0, :src8_arb_atom_q]
  port :cpx_arbl0_src8_arb_req_q => [:cpx_arbl0, :src8_arb_req_q]
  port :cpx_arbl0_stall_q_d1 => [:cpx_arbl0, :stall_q_d1]
  port :tcu_scan_en_arb_lt => [:cpx_arbl0, :tcu_scan_en]
  port :l2clk => [:cpx_arbl0, :l2clk]
  port :cpx_arbl0_scanin => [:cpx_arbl0, :scan_in]
  port :tcu_pce_ov_arb_lt => [:cpx_arbl0, :tcu_pce_ov]
  port :ccx_aclk_arb_lt => [:cpx_arbl0, :ccx_aclk]
  port :ccx_bclk_arb_lt => [:cpx_arbl0, :ccx_bclk]
  port [:cpx_arbl0, :scan_out] => :cpx_arbl0_scanout

  instance :cpx_arbl1, CcxArb
  port [:cpx_arbl1, :arb_grant_a] => :cpx_arbl1_arb_grant_a
  port [:cpx_arbl1, :arb_q0_holdbar_a] => :cpx_arbl1_arb_q0_holdbar_a
  port [:cpx_arbl1, :arb_qsel0_a] => :cpx_arbl1_arb_qsel0_a
  port [:cpx_arbl1, :arb_qsel1_a] => :cpx_arbl1_arb_qsel1_a
  port [:cpx_arbl1, :arb_shift_a] => :cpx_arbl1_arb_shift_a
  port [:cpx_arbl1, :arb_src0_grant_a] => :cpx_arbl1_arb_src0_grant_a
  port [:cpx_arbl1, :arb_src1_grant_a] => :cpx_arbl1_arb_src1_grant_a
  port [:cpx_arbl1, :arb_src2_grant_a] => :cpx_arbl1_arb_src2_grant_a
  port [:cpx_arbl1, :arb_src3_grant_a] => :cpx_arbl1_arb_src3_grant_a
  port [:cpx_arbl1, :arb_src4_grant_a] => :cpx_arbl1_arb_src4_grant_a
  port [:cpx_arbl1, :arb_src5_grant_a] => :cpx_arbl1_arb_src5_grant_a
  port [:cpx_arbl1, :arb_src6_grant_a] => :cpx_arbl1_arb_src6_grant_a
  port [:cpx_arbl1, :arb_src7_grant_a] => :cpx_arbl1_arb_src7_grant_a
  port [:cpx_arbl1, :arb_src8_grant_a] => :cpx_arbl1_arb_src8_grant_a
  port [:cpx_arbl1, :ccx_dest_atom_a] => :cpx_arbl1_ccx_dest_atom_a
  port [:cpx_arbl1, :ccx_dest_data_rdy_a] => :cpx_arbl1_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_lq_t => [:cpx_arbl1, :src0_arb_atom_q]
  port :cpx_arbl1_src0_arb_req_q => [:cpx_arbl1, :src0_arb_req_q]
  port :sctag1_cpx_atom_lq_t => [:cpx_arbl1, :src1_arb_atom_q]
  port :cpx_arbl1_src1_arb_req_q => [:cpx_arbl1, :src1_arb_req_q]
  port :sctag2_cpx_atom_lq_t => [:cpx_arbl1, :src2_arb_atom_q]
  port :cpx_arbl1_src2_arb_req_q => [:cpx_arbl1, :src2_arb_req_q]
  port :sctag3_cpx_atom_lq_t => [:cpx_arbl1, :src3_arb_atom_q]
  port :cpx_arbl1_src3_arb_req_q => [:cpx_arbl1, :src3_arb_req_q]
  port :sctag4_cpx_atom_lq_t => [:cpx_arbl1, :src4_arb_atom_q]
  port :cpx_arbl1_src4_arb_req_q => [:cpx_arbl1, :src4_arb_req_q]
  port :sctag5_cpx_atom_lq_t => [:cpx_arbl1, :src5_arb_atom_q]
  port :cpx_arbl1_src5_arb_req_q => [:cpx_arbl1, :src5_arb_req_q]
  port :sctag6_cpx_atom_lq_t => [:cpx_arbl1, :src6_arb_atom_q]
  port :cpx_arbl1_src6_arb_req_q => [:cpx_arbl1, :src6_arb_req_q]
  port :sctag7_cpx_atom_lq_t => [:cpx_arbl1, :src7_arb_atom_q]
  port :cpx_arbl1_src7_arb_req_q => [:cpx_arbl1, :src7_arb_req_q]
  port :cpx_arbl1_src8_arb_atom_q => [:cpx_arbl1, :src8_arb_atom_q]
  port :cpx_arbl1_src8_arb_req_q => [:cpx_arbl1, :src8_arb_req_q]
  port :cpx_arbl1_stall_q_d1 => [:cpx_arbl1, :stall_q_d1]
  port :tcu_scan_en_arb_lt => [:cpx_arbl1, :tcu_scan_en]
  port :l2clk => [:cpx_arbl1, :l2clk]
  port :cpx_arbl1_scanin => [:cpx_arbl1, :scan_in]
  port :tcu_pce_ov_arb_lt => [:cpx_arbl1, :tcu_pce_ov]
  port :ccx_aclk_arb_lt => [:cpx_arbl1, :ccx_aclk]
  port :ccx_bclk_arb_lt => [:cpx_arbl1, :ccx_bclk]
  port [:cpx_arbl1, :scan_out] => :cpx_arbl1_scanout

  instance :cpx_arbl2, CcxArb
  port [:cpx_arbl2, :arb_grant_a] => :cpx_arbl2_arb_grant_a
  port [:cpx_arbl2, :arb_q0_holdbar_a] => :cpx_arbl2_arb_q0_holdbar_a
  port [:cpx_arbl2, :arb_qsel0_a] => :cpx_arbl2_arb_qsel0_a
  port [:cpx_arbl2, :arb_qsel1_a] => :cpx_arbl2_arb_qsel1_a
  port [:cpx_arbl2, :arb_shift_a] => :cpx_arbl2_arb_shift_a
  port [:cpx_arbl2, :arb_src0_grant_a] => :cpx_arbl2_arb_src0_grant_a
  port [:cpx_arbl2, :arb_src1_grant_a] => :cpx_arbl2_arb_src1_grant_a
  port [:cpx_arbl2, :arb_src2_grant_a] => :cpx_arbl2_arb_src2_grant_a
  port [:cpx_arbl2, :arb_src3_grant_a] => :cpx_arbl2_arb_src3_grant_a
  port [:cpx_arbl2, :arb_src4_grant_a] => :cpx_arbl2_arb_src4_grant_a
  port [:cpx_arbl2, :arb_src5_grant_a] => :cpx_arbl2_arb_src5_grant_a
  port [:cpx_arbl2, :arb_src6_grant_a] => :cpx_arbl2_arb_src6_grant_a
  port [:cpx_arbl2, :arb_src7_grant_a] => :cpx_arbl2_arb_src7_grant_a
  port [:cpx_arbl2, :arb_src8_grant_a] => :cpx_arbl2_arb_src8_grant_a
  port [:cpx_arbl2, :ccx_dest_atom_a] => :cpx_arbl2_ccx_dest_atom_a
  port [:cpx_arbl2, :ccx_dest_data_rdy_a] => :cpx_arbl2_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_lq_b => [:cpx_arbl2, :src0_arb_atom_q]
  port :cpx_arbl2_src0_arb_req_q => [:cpx_arbl2, :src0_arb_req_q]
  port :sctag1_cpx_atom_lq_b => [:cpx_arbl2, :src1_arb_atom_q]
  port :cpx_arbl2_src1_arb_req_q => [:cpx_arbl2, :src1_arb_req_q]
  port :sctag2_cpx_atom_lq_b => [:cpx_arbl2, :src2_arb_atom_q]
  port :cpx_arbl2_src2_arb_req_q => [:cpx_arbl2, :src2_arb_req_q]
  port :sctag3_cpx_atom_lq_b => [:cpx_arbl2, :src3_arb_atom_q]
  port :cpx_arbl2_src3_arb_req_q => [:cpx_arbl2, :src3_arb_req_q]
  port :sctag4_cpx_atom_lq_b => [:cpx_arbl2, :src4_arb_atom_q]
  port :cpx_arbl2_src4_arb_req_q => [:cpx_arbl2, :src4_arb_req_q]
  port :sctag5_cpx_atom_lq_b => [:cpx_arbl2, :src5_arb_atom_q]
  port :cpx_arbl2_src5_arb_req_q => [:cpx_arbl2, :src5_arb_req_q]
  port :sctag6_cpx_atom_lq_b => [:cpx_arbl2, :src6_arb_atom_q]
  port :cpx_arbl2_src6_arb_req_q => [:cpx_arbl2, :src6_arb_req_q]
  port :sctag7_cpx_atom_lq_b => [:cpx_arbl2, :src7_arb_atom_q]
  port :cpx_arbl2_src7_arb_req_q => [:cpx_arbl2, :src7_arb_req_q]
  port :cpx_arbl2_src8_arb_atom_q => [:cpx_arbl2, :src8_arb_atom_q]
  port :cpx_arbl2_src8_arb_req_q => [:cpx_arbl2, :src8_arb_req_q]
  port :cpx_arbl2_stall_q_d1 => [:cpx_arbl2, :stall_q_d1]
  port :tcu_scan_en_arb_lb => [:cpx_arbl2, :tcu_scan_en]
  port :l2clk => [:cpx_arbl2, :l2clk]
  port :cpx_arbl2_scanin => [:cpx_arbl2, :scan_in]
  port :tcu_pce_ov_arb_lb => [:cpx_arbl2, :tcu_pce_ov]
  port :ccx_aclk_arb_lb => [:cpx_arbl2, :ccx_aclk]
  port :ccx_bclk_arb_lb => [:cpx_arbl2, :ccx_bclk]
  port [:cpx_arbl2, :scan_out] => :cpx_arbl2_scanout

  instance :cpx_arbl3, CcxArb
  port [:cpx_arbl3, :arb_grant_a] => :cpx_arbl3_arb_grant_a
  port [:cpx_arbl3, :arb_q0_holdbar_a] => :cpx_arbl3_arb_q0_holdbar_a
  port [:cpx_arbl3, :arb_qsel0_a] => :cpx_arbl3_arb_qsel0_a
  port [:cpx_arbl3, :arb_qsel1_a] => :cpx_arbl3_arb_qsel1_a
  port [:cpx_arbl3, :arb_shift_a] => :cpx_arbl3_arb_shift_a
  port [:cpx_arbl3, :arb_src0_grant_a] => :cpx_arbl3_arb_src0_grant_a
  port [:cpx_arbl3, :arb_src1_grant_a] => :cpx_arbl3_arb_src1_grant_a
  port [:cpx_arbl3, :arb_src2_grant_a] => :cpx_arbl3_arb_src2_grant_a
  port [:cpx_arbl3, :arb_src3_grant_a] => :cpx_arbl3_arb_src3_grant_a
  port [:cpx_arbl3, :arb_src4_grant_a] => :cpx_arbl3_arb_src4_grant_a
  port [:cpx_arbl3, :arb_src5_grant_a] => :cpx_arbl3_arb_src5_grant_a
  port [:cpx_arbl3, :arb_src6_grant_a] => :cpx_arbl3_arb_src6_grant_a
  port [:cpx_arbl3, :arb_src7_grant_a] => :cpx_arbl3_arb_src7_grant_a
  port [:cpx_arbl3, :arb_src8_grant_a] => :cpx_arbl3_arb_src8_grant_a
  port [:cpx_arbl3, :ccx_dest_atom_a] => :cpx_arbl3_ccx_dest_atom_a
  port [:cpx_arbl3, :ccx_dest_data_rdy_a] => :cpx_arbl3_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_lq_b => [:cpx_arbl3, :src0_arb_atom_q]
  port :cpx_arbl3_src0_arb_req_q => [:cpx_arbl3, :src0_arb_req_q]
  port :sctag1_cpx_atom_lq_b => [:cpx_arbl3, :src1_arb_atom_q]
  port :cpx_arbl3_src1_arb_req_q => [:cpx_arbl3, :src1_arb_req_q]
  port :sctag2_cpx_atom_lq_b => [:cpx_arbl3, :src2_arb_atom_q]
  port :cpx_arbl3_src2_arb_req_q => [:cpx_arbl3, :src2_arb_req_q]
  port :sctag3_cpx_atom_lq_b => [:cpx_arbl3, :src3_arb_atom_q]
  port :cpx_arbl3_src3_arb_req_q => [:cpx_arbl3, :src3_arb_req_q]
  port :sctag4_cpx_atom_lq_b => [:cpx_arbl3, :src4_arb_atom_q]
  port :cpx_arbl3_src4_arb_req_q => [:cpx_arbl3, :src4_arb_req_q]
  port :sctag5_cpx_atom_lq_b => [:cpx_arbl3, :src5_arb_atom_q]
  port :cpx_arbl3_src5_arb_req_q => [:cpx_arbl3, :src5_arb_req_q]
  port :sctag6_cpx_atom_lq_b => [:cpx_arbl3, :src6_arb_atom_q]
  port :cpx_arbl3_src6_arb_req_q => [:cpx_arbl3, :src6_arb_req_q]
  port :sctag7_cpx_atom_lq_b => [:cpx_arbl3, :src7_arb_atom_q]
  port :cpx_arbl3_src7_arb_req_q => [:cpx_arbl3, :src7_arb_req_q]
  port :cpx_arbl3_src8_arb_atom_q => [:cpx_arbl3, :src8_arb_atom_q]
  port :cpx_arbl3_src8_arb_req_q => [:cpx_arbl3, :src8_arb_req_q]
  port :cpx_arbl3_stall_q_d1 => [:cpx_arbl3, :stall_q_d1]
  port :tcu_scan_en_arb_lb => [:cpx_arbl3, :tcu_scan_en]
  port :l2clk => [:cpx_arbl3, :l2clk]
  port :cpx_arbl3_scanin => [:cpx_arbl3, :scan_in]
  port :tcu_pce_ov_arb_lb => [:cpx_arbl3, :tcu_pce_ov]
  port :ccx_aclk_arb_lb => [:cpx_arbl3, :ccx_aclk]
  port :ccx_bclk_arb_lb => [:cpx_arbl3, :ccx_bclk]
  port [:cpx_arbl3, :scan_out] => :cpx_arbl3_scanout

  instance :cpx_arbl4, CcxArb
  port [:cpx_arbl4, :arb_grant_a] => :cpx_arbl4_arb_grant_a
  port [:cpx_arbl4, :arb_q0_holdbar_a] => :cpx_arbl4_arb_q0_holdbar_a
  port [:cpx_arbl4, :arb_qsel0_a] => :cpx_arbl4_arb_qsel0_a
  port [:cpx_arbl4, :arb_qsel1_a] => :cpx_arbl4_arb_qsel1_a
  port [:cpx_arbl4, :arb_shift_a] => :cpx_arbl4_arb_shift_a
  port [:cpx_arbl4, :arb_src0_grant_a] => :cpx_arbl4_arb_src0_grant_a
  port [:cpx_arbl4, :arb_src1_grant_a] => :cpx_arbl4_arb_src1_grant_a
  port [:cpx_arbl4, :arb_src2_grant_a] => :cpx_arbl4_arb_src2_grant_a
  port [:cpx_arbl4, :arb_src3_grant_a] => :cpx_arbl4_arb_src3_grant_a
  port [:cpx_arbl4, :arb_src4_grant_a] => :cpx_arbl4_arb_src4_grant_a
  port [:cpx_arbl4, :arb_src5_grant_a] => :cpx_arbl4_arb_src5_grant_a
  port [:cpx_arbl4, :arb_src6_grant_a] => :cpx_arbl4_arb_src6_grant_a
  port [:cpx_arbl4, :arb_src7_grant_a] => :cpx_arbl4_arb_src7_grant_a
  port [:cpx_arbl4, :arb_src8_grant_a] => :cpx_arbl4_arb_src8_grant_a
  port [:cpx_arbl4, :ccx_dest_atom_a] => :cpx_arbl4_ccx_dest_atom_a
  port [:cpx_arbl4, :ccx_dest_data_rdy_a] => :cpx_arbl4_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_lq_t => [:cpx_arbl4, :src0_arb_atom_q]
  port :cpx_arbl4_src0_arb_req_q => [:cpx_arbl4, :src0_arb_req_q]
  port :sctag1_cpx_atom_lq_t => [:cpx_arbl4, :src1_arb_atom_q]
  port :cpx_arbl4_src1_arb_req_q => [:cpx_arbl4, :src1_arb_req_q]
  port :sctag2_cpx_atom_lq_t => [:cpx_arbl4, :src2_arb_atom_q]
  port :cpx_arbl4_src2_arb_req_q => [:cpx_arbl4, :src2_arb_req_q]
  port :sctag3_cpx_atom_lq_t => [:cpx_arbl4, :src3_arb_atom_q]
  port :cpx_arbl4_src3_arb_req_q => [:cpx_arbl4, :src3_arb_req_q]
  port :sctag4_cpx_atom_lq_t => [:cpx_arbl4, :src4_arb_atom_q]
  port :cpx_arbl4_src4_arb_req_q => [:cpx_arbl4, :src4_arb_req_q]
  port :sctag5_cpx_atom_lq_t => [:cpx_arbl4, :src5_arb_atom_q]
  port :cpx_arbl4_src5_arb_req_q => [:cpx_arbl4, :src5_arb_req_q]
  port :sctag6_cpx_atom_lq_t => [:cpx_arbl4, :src6_arb_atom_q]
  port :cpx_arbl4_src6_arb_req_q => [:cpx_arbl4, :src6_arb_req_q]
  port :sctag7_cpx_atom_lq_t => [:cpx_arbl4, :src7_arb_atom_q]
  port :cpx_arbl4_src7_arb_req_q => [:cpx_arbl4, :src7_arb_req_q]
  port :cpx_arbl4_src8_arb_atom_q => [:cpx_arbl4, :src8_arb_atom_q]
  port :cpx_arbl4_src8_arb_req_q => [:cpx_arbl4, :src8_arb_req_q]
  port :cpx_arbl4_stall_q_d1 => [:cpx_arbl4, :stall_q_d1]
  port :tcu_scan_en_arb_lt => [:cpx_arbl4, :tcu_scan_en]
  port :l2clk => [:cpx_arbl4, :l2clk]
  port :cpx_arbl4_scanin => [:cpx_arbl4, :scan_in]
  port :tcu_pce_ov_arb_lt => [:cpx_arbl4, :tcu_pce_ov]
  port :ccx_aclk_arb_lt => [:cpx_arbl4, :ccx_aclk]
  port :ccx_bclk_arb_lt => [:cpx_arbl4, :ccx_bclk]
  port [:cpx_arbl4, :scan_out] => :cpx_arbl4_scanout

  instance :cpx_arbl5, CcxArb
  port [:cpx_arbl5, :arb_grant_a] => :cpx_arbl5_arb_grant_a
  port [:cpx_arbl5, :arb_q0_holdbar_a] => :cpx_arbl5_arb_q0_holdbar_a
  port [:cpx_arbl5, :arb_qsel0_a] => :cpx_arbl5_arb_qsel0_a
  port [:cpx_arbl5, :arb_qsel1_a] => :cpx_arbl5_arb_qsel1_a
  port [:cpx_arbl5, :arb_shift_a] => :cpx_arbl5_arb_shift_a
  port [:cpx_arbl5, :arb_src0_grant_a] => :cpx_arbl5_arb_src0_grant_a
  port [:cpx_arbl5, :arb_src1_grant_a] => :cpx_arbl5_arb_src1_grant_a
  port [:cpx_arbl5, :arb_src2_grant_a] => :cpx_arbl5_arb_src2_grant_a
  port [:cpx_arbl5, :arb_src3_grant_a] => :cpx_arbl5_arb_src3_grant_a
  port [:cpx_arbl5, :arb_src4_grant_a] => :cpx_arbl5_arb_src4_grant_a
  port [:cpx_arbl5, :arb_src5_grant_a] => :cpx_arbl5_arb_src5_grant_a
  port [:cpx_arbl5, :arb_src6_grant_a] => :cpx_arbl5_arb_src6_grant_a
  port [:cpx_arbl5, :arb_src7_grant_a] => :cpx_arbl5_arb_src7_grant_a
  port [:cpx_arbl5, :arb_src8_grant_a] => :cpx_arbl5_arb_src8_grant_a
  port [:cpx_arbl5, :ccx_dest_atom_a] => :cpx_arbl5_ccx_dest_atom_a
  port [:cpx_arbl5, :ccx_dest_data_rdy_a] => :cpx_arbl5_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_lq_t => [:cpx_arbl5, :src0_arb_atom_q]
  port :cpx_arbl5_src0_arb_req_q => [:cpx_arbl5, :src0_arb_req_q]
  port :sctag1_cpx_atom_lq_t => [:cpx_arbl5, :src1_arb_atom_q]
  port :cpx_arbl5_src1_arb_req_q => [:cpx_arbl5, :src1_arb_req_q]
  port :sctag2_cpx_atom_lq_t => [:cpx_arbl5, :src2_arb_atom_q]
  port :cpx_arbl5_src2_arb_req_q => [:cpx_arbl5, :src2_arb_req_q]
  port :sctag3_cpx_atom_lq_t => [:cpx_arbl5, :src3_arb_atom_q]
  port :cpx_arbl5_src3_arb_req_q => [:cpx_arbl5, :src3_arb_req_q]
  port :sctag4_cpx_atom_lq_t => [:cpx_arbl5, :src4_arb_atom_q]
  port :cpx_arbl5_src4_arb_req_q => [:cpx_arbl5, :src4_arb_req_q]
  port :sctag5_cpx_atom_lq_t => [:cpx_arbl5, :src5_arb_atom_q]
  port :cpx_arbl5_src5_arb_req_q => [:cpx_arbl5, :src5_arb_req_q]
  port :sctag6_cpx_atom_lq_t => [:cpx_arbl5, :src6_arb_atom_q]
  port :cpx_arbl5_src6_arb_req_q => [:cpx_arbl5, :src6_arb_req_q]
  port :sctag7_cpx_atom_lq_t => [:cpx_arbl5, :src7_arb_atom_q]
  port :cpx_arbl5_src7_arb_req_q => [:cpx_arbl5, :src7_arb_req_q]
  port :cpx_arbl5_src8_arb_atom_q => [:cpx_arbl5, :src8_arb_atom_q]
  port :cpx_arbl5_src8_arb_req_q => [:cpx_arbl5, :src8_arb_req_q]
  port :cpx_arbl5_stall_q_d1 => [:cpx_arbl5, :stall_q_d1]
  port :tcu_scan_en_arb_lt => [:cpx_arbl5, :tcu_scan_en]
  port :l2clk => [:cpx_arbl5, :l2clk]
  port :cpx_arbl5_scanin => [:cpx_arbl5, :scan_in]
  port :tcu_pce_ov_arb_lt => [:cpx_arbl5, :tcu_pce_ov]
  port :ccx_aclk_arb_lt => [:cpx_arbl5, :ccx_aclk]
  port :ccx_bclk_arb_lt => [:cpx_arbl5, :ccx_bclk]
  port [:cpx_arbl5, :scan_out] => :cpx_arbl5_scanout

  instance :cpx_arbl6, CcxArb
  port [:cpx_arbl6, :arb_grant_a] => :cpx_arbl6_arb_grant_a
  port [:cpx_arbl6, :arb_q0_holdbar_a] => :cpx_arbl6_arb_q0_holdbar_a
  port [:cpx_arbl6, :arb_qsel0_a] => :cpx_arbl6_arb_qsel0_a
  port [:cpx_arbl6, :arb_qsel1_a] => :cpx_arbl6_arb_qsel1_a
  port [:cpx_arbl6, :arb_shift_a] => :cpx_arbl6_arb_shift_a
  port [:cpx_arbl6, :arb_src0_grant_a] => :cpx_arbl6_arb_src0_grant_a
  port [:cpx_arbl6, :arb_src1_grant_a] => :cpx_arbl6_arb_src1_grant_a
  port [:cpx_arbl6, :arb_src2_grant_a] => :cpx_arbl6_arb_src2_grant_a
  port [:cpx_arbl6, :arb_src3_grant_a] => :cpx_arbl6_arb_src3_grant_a
  port [:cpx_arbl6, :arb_src4_grant_a] => :cpx_arbl6_arb_src4_grant_a
  port [:cpx_arbl6, :arb_src5_grant_a] => :cpx_arbl6_arb_src5_grant_a
  port [:cpx_arbl6, :arb_src6_grant_a] => :cpx_arbl6_arb_src6_grant_a
  port [:cpx_arbl6, :arb_src7_grant_a] => :cpx_arbl6_arb_src7_grant_a
  port [:cpx_arbl6, :arb_src8_grant_a] => :cpx_arbl6_arb_src8_grant_a
  port [:cpx_arbl6, :ccx_dest_atom_a] => :cpx_arbl6_ccx_dest_atom_a
  port [:cpx_arbl6, :ccx_dest_data_rdy_a] => :cpx_arbl6_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_lq_b => [:cpx_arbl6, :src0_arb_atom_q]
  port :cpx_arbl6_src0_arb_req_q => [:cpx_arbl6, :src0_arb_req_q]
  port :sctag1_cpx_atom_lq_b => [:cpx_arbl6, :src1_arb_atom_q]
  port :cpx_arbl6_src1_arb_req_q => [:cpx_arbl6, :src1_arb_req_q]
  port :sctag2_cpx_atom_lq_b => [:cpx_arbl6, :src2_arb_atom_q]
  port :cpx_arbl6_src2_arb_req_q => [:cpx_arbl6, :src2_arb_req_q]
  port :sctag3_cpx_atom_lq_b => [:cpx_arbl6, :src3_arb_atom_q]
  port :cpx_arbl6_src3_arb_req_q => [:cpx_arbl6, :src3_arb_req_q]
  port :sctag4_cpx_atom_lq_b => [:cpx_arbl6, :src4_arb_atom_q]
  port :cpx_arbl6_src4_arb_req_q => [:cpx_arbl6, :src4_arb_req_q]
  port :sctag5_cpx_atom_lq_b => [:cpx_arbl6, :src5_arb_atom_q]
  port :cpx_arbl6_src5_arb_req_q => [:cpx_arbl6, :src5_arb_req_q]
  port :sctag6_cpx_atom_lq_b => [:cpx_arbl6, :src6_arb_atom_q]
  port :cpx_arbl6_src6_arb_req_q => [:cpx_arbl6, :src6_arb_req_q]
  port :sctag7_cpx_atom_lq_b => [:cpx_arbl6, :src7_arb_atom_q]
  port :cpx_arbl6_src7_arb_req_q => [:cpx_arbl6, :src7_arb_req_q]
  port :cpx_arbl6_src8_arb_atom_q => [:cpx_arbl6, :src8_arb_atom_q]
  port :cpx_arbl6_src8_arb_req_q => [:cpx_arbl6, :src8_arb_req_q]
  port :cpx_arbl6_stall_q_d1 => [:cpx_arbl6, :stall_q_d1]
  port :tcu_scan_en_arb_lb => [:cpx_arbl6, :tcu_scan_en]
  port :l2clk => [:cpx_arbl6, :l2clk]
  port :cpx_arbl6_scanin => [:cpx_arbl6, :scan_in]
  port :tcu_pce_ov_arb_lb => [:cpx_arbl6, :tcu_pce_ov]
  port :ccx_aclk_arb_lb => [:cpx_arbl6, :ccx_aclk]
  port :ccx_bclk_arb_lb => [:cpx_arbl6, :ccx_bclk]
  port [:cpx_arbl6, :scan_out] => :cpx_arbl6_scanout

  instance :cpx_arbl7, CcxArb
  port [:cpx_arbl7, :arb_grant_a] => :cpx_arbl7_arb_grant_a
  port [:cpx_arbl7, :arb_q0_holdbar_a] => :cpx_arbl7_arb_q0_holdbar_a
  port [:cpx_arbl7, :arb_qsel0_a] => :cpx_arbl7_arb_qsel0_a
  port [:cpx_arbl7, :arb_qsel1_a] => :cpx_arbl7_arb_qsel1_a
  port [:cpx_arbl7, :arb_shift_a] => :cpx_arbl7_arb_shift_a
  port [:cpx_arbl7, :arb_src0_grant_a] => :cpx_arbl7_arb_src0_grant_a
  port [:cpx_arbl7, :arb_src1_grant_a] => :cpx_arbl7_arb_src1_grant_a
  port [:cpx_arbl7, :arb_src2_grant_a] => :cpx_arbl7_arb_src2_grant_a
  port [:cpx_arbl7, :arb_src3_grant_a] => :cpx_arbl7_arb_src3_grant_a
  port [:cpx_arbl7, :arb_src4_grant_a] => :cpx_arbl7_arb_src4_grant_a
  port [:cpx_arbl7, :arb_src5_grant_a] => :cpx_arbl7_arb_src5_grant_a
  port [:cpx_arbl7, :arb_src6_grant_a] => :cpx_arbl7_arb_src6_grant_a
  port [:cpx_arbl7, :arb_src7_grant_a] => :cpx_arbl7_arb_src7_grant_a
  port [:cpx_arbl7, :arb_src8_grant_a] => :cpx_arbl7_arb_src8_grant_a
  port [:cpx_arbl7, :ccx_dest_atom_a] => :cpx_arbl7_ccx_dest_atom_a
  port [:cpx_arbl7, :ccx_dest_data_rdy_a] => :cpx_arbl7_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_lq_b => [:cpx_arbl7, :src0_arb_atom_q]
  port :cpx_arbl7_src0_arb_req_q => [:cpx_arbl7, :src0_arb_req_q]
  port :sctag1_cpx_atom_lq_b => [:cpx_arbl7, :src1_arb_atom_q]
  port :cpx_arbl7_src1_arb_req_q => [:cpx_arbl7, :src1_arb_req_q]
  port :sctag2_cpx_atom_lq_b => [:cpx_arbl7, :src2_arb_atom_q]
  port :cpx_arbl7_src2_arb_req_q => [:cpx_arbl7, :src2_arb_req_q]
  port :sctag3_cpx_atom_lq_b => [:cpx_arbl7, :src3_arb_atom_q]
  port :cpx_arbl7_src3_arb_req_q => [:cpx_arbl7, :src3_arb_req_q]
  port :sctag4_cpx_atom_lq_b => [:cpx_arbl7, :src4_arb_atom_q]
  port :cpx_arbl7_src4_arb_req_q => [:cpx_arbl7, :src4_arb_req_q]
  port :sctag5_cpx_atom_lq_b => [:cpx_arbl7, :src5_arb_atom_q]
  port :cpx_arbl7_src5_arb_req_q => [:cpx_arbl7, :src5_arb_req_q]
  port :sctag6_cpx_atom_lq_b => [:cpx_arbl7, :src6_arb_atom_q]
  port :cpx_arbl7_src6_arb_req_q => [:cpx_arbl7, :src6_arb_req_q]
  port :sctag7_cpx_atom_lq_b => [:cpx_arbl7, :src7_arb_atom_q]
  port :cpx_arbl7_src7_arb_req_q => [:cpx_arbl7, :src7_arb_req_q]
  port :cpx_arbl7_src8_arb_atom_q => [:cpx_arbl7, :src8_arb_atom_q]
  port :cpx_arbl7_src8_arb_req_q => [:cpx_arbl7, :src8_arb_req_q]
  port :cpx_arbl7_stall_q_d1 => [:cpx_arbl7, :stall_q_d1]
  port :tcu_scan_en_arb_lb => [:cpx_arbl7, :tcu_scan_en]
  port :l2clk => [:cpx_arbl7, :l2clk]
  port :cpx_arbl7_scanin => [:cpx_arbl7, :scan_in]
  port :tcu_pce_ov_arb_lb => [:cpx_arbl7, :tcu_pce_ov]
  port :ccx_aclk_arb_lb => [:cpx_arbl7, :ccx_aclk]
  port :ccx_bclk_arb_lb => [:cpx_arbl7, :ccx_bclk]
  port [:cpx_arbl7, :scan_out] => :cpx_arbl7_scanout

  instance :i_bufq_r_sct0, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_r_sct0_din => [:i_bufq_r_sct0, :din]
  port [:i_bufq_r_sct0, :dout] => :i_bufq_r_sct0_dout

  instance :i_bufq_r_sct1, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_r_sct1_din => [:i_bufq_r_sct1, :din]
  port [:i_bufq_r_sct1, :dout] => :i_bufq_r_sct1_dout

  instance :i_bufq_r_sct2, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_r_sct2_din => [:i_bufq_r_sct2, :din]
  port [:i_bufq_r_sct2, :dout] => :i_bufq_r_sct2_dout

  instance :i_bufq_r_sct3, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_r_sct3_din => [:i_bufq_r_sct3, :din]
  port [:i_bufq_r_sct3, :dout] => :i_bufq_r_sct3_dout

  instance :i_bufq_r_sct4, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_r_sct4_din => [:i_bufq_r_sct4, :din]
  port [:i_bufq_r_sct4, :dout] => :i_bufq_r_sct4_dout

  instance :i_bufq_r_sct5, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_r_sct5_din => [:i_bufq_r_sct5, :din]
  port [:i_bufq_r_sct5, :dout] => :i_bufq_r_sct5_dout

  instance :i_bufq_r_sct6, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_r_sct6_din => [:i_bufq_r_sct6, :din]
  port [:i_bufq_r_sct6, :dout] => :i_bufq_r_sct6_dout

  instance :i_bufq_r_sct7, BuffMacroDbuff48xRep1Stack10rWidth10
  port :i_bufq_r_sct7_din => [:i_bufq_r_sct7, :din]
  port [:i_bufq_r_sct7, :dout] => :i_bufq_r_sct7_dout

  instance :i_bufq_r_io, BuffMacroDbuff48xRep1Stack10rWidth8
  port :io_cpx_req_cq_d1 => [:i_bufq_r_io, :din]
  port [:i_bufq_r_io, :dout] => :i_bufq_r_io_dout

  instance :cpx_arbr0, CcxArb
  port [:cpx_arbr0, :arb_grant_a] => :cpx_arbr0_arb_grant_a
  port [:cpx_arbr0, :arb_q0_holdbar_a] => :cpx_arbr0_arb_q0_holdbar_a
  port [:cpx_arbr0, :arb_qsel0_a] => :cpx_arbr0_arb_qsel0_a
  port [:cpx_arbr0, :arb_qsel1_a] => :cpx_arbr0_arb_qsel1_a
  port [:cpx_arbr0, :arb_shift_a] => :cpx_arbr0_arb_shift_a
  port [:cpx_arbr0, :arb_src0_grant_a] => :cpx_arbr0_arb_src0_grant_a
  port [:cpx_arbr0, :arb_src1_grant_a] => :cpx_arbr0_arb_src1_grant_a
  port [:cpx_arbr0, :arb_src2_grant_a] => :cpx_arbr0_arb_src2_grant_a
  port [:cpx_arbr0, :arb_src3_grant_a] => :cpx_arbr0_arb_src3_grant_a
  port [:cpx_arbr0, :arb_src4_grant_a] => :cpx_arbr0_arb_src4_grant_a
  port [:cpx_arbr0, :arb_src5_grant_a] => :cpx_arbr0_arb_src5_grant_a
  port [:cpx_arbr0, :arb_src6_grant_a] => :cpx_arbr0_arb_src6_grant_a
  port [:cpx_arbr0, :arb_src7_grant_a] => :cpx_arbr0_arb_src7_grant_a
  port [:cpx_arbr0, :arb_src8_grant_a] => :cpx_arbr0_arb_src8_grant_a
  port [:cpx_arbr0, :ccx_dest_atom_a] => :cpx_arbr0_ccx_dest_atom_a
  port [:cpx_arbr0, :ccx_dest_data_rdy_a] => :cpx_arbr0_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_rq_t => [:cpx_arbr0, :src0_arb_atom_q]
  port :cpx_arbr0_src0_arb_req_q => [:cpx_arbr0, :src0_arb_req_q]
  port :sctag1_cpx_atom_rq_t => [:cpx_arbr0, :src1_arb_atom_q]
  port :cpx_arbr0_src1_arb_req_q => [:cpx_arbr0, :src1_arb_req_q]
  port :sctag2_cpx_atom_rq_t => [:cpx_arbr0, :src2_arb_atom_q]
  port :cpx_arbr0_src2_arb_req_q => [:cpx_arbr0, :src2_arb_req_q]
  port :sctag3_cpx_atom_rq_t => [:cpx_arbr0, :src3_arb_atom_q]
  port :cpx_arbr0_src3_arb_req_q => [:cpx_arbr0, :src3_arb_req_q]
  port :sctag4_cpx_atom_rq_t => [:cpx_arbr0, :src4_arb_atom_q]
  port :cpx_arbr0_src4_arb_req_q => [:cpx_arbr0, :src4_arb_req_q]
  port :sctag5_cpx_atom_rq_t => [:cpx_arbr0, :src5_arb_atom_q]
  port :cpx_arbr0_src5_arb_req_q => [:cpx_arbr0, :src5_arb_req_q]
  port :sctag6_cpx_atom_rq_t => [:cpx_arbr0, :src6_arb_atom_q]
  port :cpx_arbr0_src6_arb_req_q => [:cpx_arbr0, :src6_arb_req_q]
  port :sctag7_cpx_atom_rq_t => [:cpx_arbr0, :src7_arb_atom_q]
  port :cpx_arbr0_src7_arb_req_q => [:cpx_arbr0, :src7_arb_req_q]
  port :cpx_arbr0_src8_arb_atom_q => [:cpx_arbr0, :src8_arb_atom_q]
  port :cpx_arbr0_src8_arb_req_q => [:cpx_arbr0, :src8_arb_req_q]
  port :cpx_arbr0_stall_q_d1 => [:cpx_arbr0, :stall_q_d1]
  port :tcu_scan_en_arb_rt => [:cpx_arbr0, :tcu_scan_en]
  port :l2clk => [:cpx_arbr0, :l2clk]
  port :cpx_arbr0_scanin => [:cpx_arbr0, :scan_in]
  port :tcu_pce_ov_arb_rt => [:cpx_arbr0, :tcu_pce_ov]
  port :ccx_aclk_arb_rt => [:cpx_arbr0, :ccx_aclk]
  port :ccx_bclk_arb_rt => [:cpx_arbr0, :ccx_bclk]
  port [:cpx_arbr0, :scan_out] => :cpx_arbr0_scanout

  instance :cpx_arbr1, CcxArb
  port [:cpx_arbr1, :arb_grant_a] => :cpx_arbr1_arb_grant_a
  port [:cpx_arbr1, :arb_q0_holdbar_a] => :cpx_arbr1_arb_q0_holdbar_a
  port [:cpx_arbr1, :arb_qsel0_a] => :cpx_arbr1_arb_qsel0_a
  port [:cpx_arbr1, :arb_qsel1_a] => :cpx_arbr1_arb_qsel1_a
  port [:cpx_arbr1, :arb_shift_a] => :cpx_arbr1_arb_shift_a
  port [:cpx_arbr1, :arb_src0_grant_a] => :cpx_arbr1_arb_src0_grant_a
  port [:cpx_arbr1, :arb_src1_grant_a] => :cpx_arbr1_arb_src1_grant_a
  port [:cpx_arbr1, :arb_src2_grant_a] => :cpx_arbr1_arb_src2_grant_a
  port [:cpx_arbr1, :arb_src3_grant_a] => :cpx_arbr1_arb_src3_grant_a
  port [:cpx_arbr1, :arb_src4_grant_a] => :cpx_arbr1_arb_src4_grant_a
  port [:cpx_arbr1, :arb_src5_grant_a] => :cpx_arbr1_arb_src5_grant_a
  port [:cpx_arbr1, :arb_src6_grant_a] => :cpx_arbr1_arb_src6_grant_a
  port [:cpx_arbr1, :arb_src7_grant_a] => :cpx_arbr1_arb_src7_grant_a
  port [:cpx_arbr1, :arb_src8_grant_a] => :cpx_arbr1_arb_src8_grant_a
  port [:cpx_arbr1, :ccx_dest_atom_a] => :cpx_arbr1_ccx_dest_atom_a
  port [:cpx_arbr1, :ccx_dest_data_rdy_a] => :cpx_arbr1_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_rq_t => [:cpx_arbr1, :src0_arb_atom_q]
  port :cpx_arbr1_src0_arb_req_q => [:cpx_arbr1, :src0_arb_req_q]
  port :sctag1_cpx_atom_rq_t => [:cpx_arbr1, :src1_arb_atom_q]
  port :cpx_arbr1_src1_arb_req_q => [:cpx_arbr1, :src1_arb_req_q]
  port :sctag2_cpx_atom_rq_t => [:cpx_arbr1, :src2_arb_atom_q]
  port :cpx_arbr1_src2_arb_req_q => [:cpx_arbr1, :src2_arb_req_q]
  port :sctag3_cpx_atom_rq_t => [:cpx_arbr1, :src3_arb_atom_q]
  port :cpx_arbr1_src3_arb_req_q => [:cpx_arbr1, :src3_arb_req_q]
  port :sctag4_cpx_atom_rq_t => [:cpx_arbr1, :src4_arb_atom_q]
  port :cpx_arbr1_src4_arb_req_q => [:cpx_arbr1, :src4_arb_req_q]
  port :sctag5_cpx_atom_rq_t => [:cpx_arbr1, :src5_arb_atom_q]
  port :cpx_arbr1_src5_arb_req_q => [:cpx_arbr1, :src5_arb_req_q]
  port :sctag6_cpx_atom_rq_t => [:cpx_arbr1, :src6_arb_atom_q]
  port :cpx_arbr1_src6_arb_req_q => [:cpx_arbr1, :src6_arb_req_q]
  port :sctag7_cpx_atom_rq_t => [:cpx_arbr1, :src7_arb_atom_q]
  port :cpx_arbr1_src7_arb_req_q => [:cpx_arbr1, :src7_arb_req_q]
  port :cpx_arbr1_src8_arb_atom_q => [:cpx_arbr1, :src8_arb_atom_q]
  port :cpx_arbr1_src8_arb_req_q => [:cpx_arbr1, :src8_arb_req_q]
  port :cpx_arbr1_stall_q_d1 => [:cpx_arbr1, :stall_q_d1]
  port :tcu_scan_en_arb_rt => [:cpx_arbr1, :tcu_scan_en]
  port :l2clk => [:cpx_arbr1, :l2clk]
  port :cpx_arbr1_scanin => [:cpx_arbr1, :scan_in]
  port :tcu_pce_ov_arb_rt => [:cpx_arbr1, :tcu_pce_ov]
  port :ccx_aclk_arb_rt => [:cpx_arbr1, :ccx_aclk]
  port :ccx_bclk_arb_rt => [:cpx_arbr1, :ccx_bclk]
  port [:cpx_arbr1, :scan_out] => :cpx_arbr1_scanout

  instance :cpx_arbr2, CcxArb
  port [:cpx_arbr2, :arb_grant_a] => :cpx_arbr2_arb_grant_a
  port [:cpx_arbr2, :arb_q0_holdbar_a] => :cpx_arbr2_arb_q0_holdbar_a
  port [:cpx_arbr2, :arb_qsel0_a] => :cpx_arbr2_arb_qsel0_a
  port [:cpx_arbr2, :arb_qsel1_a] => :cpx_arbr2_arb_qsel1_a
  port [:cpx_arbr2, :arb_shift_a] => :cpx_arbr2_arb_shift_a
  port [:cpx_arbr2, :arb_src0_grant_a] => :cpx_arbr2_arb_src0_grant_a
  port [:cpx_arbr2, :arb_src1_grant_a] => :cpx_arbr2_arb_src1_grant_a
  port [:cpx_arbr2, :arb_src2_grant_a] => :cpx_arbr2_arb_src2_grant_a
  port [:cpx_arbr2, :arb_src3_grant_a] => :cpx_arbr2_arb_src3_grant_a
  port [:cpx_arbr2, :arb_src4_grant_a] => :cpx_arbr2_arb_src4_grant_a
  port [:cpx_arbr2, :arb_src5_grant_a] => :cpx_arbr2_arb_src5_grant_a
  port [:cpx_arbr2, :arb_src6_grant_a] => :cpx_arbr2_arb_src6_grant_a
  port [:cpx_arbr2, :arb_src7_grant_a] => :cpx_arbr2_arb_src7_grant_a
  port [:cpx_arbr2, :arb_src8_grant_a] => :cpx_arbr2_arb_src8_grant_a
  port [:cpx_arbr2, :ccx_dest_atom_a] => :cpx_arbr2_ccx_dest_atom_a
  port [:cpx_arbr2, :ccx_dest_data_rdy_a] => :cpx_arbr2_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_rq_b => [:cpx_arbr2, :src0_arb_atom_q]
  port :cpx_arbr2_src0_arb_req_q => [:cpx_arbr2, :src0_arb_req_q]
  port :sctag1_cpx_atom_rq_b => [:cpx_arbr2, :src1_arb_atom_q]
  port :cpx_arbr2_src1_arb_req_q => [:cpx_arbr2, :src1_arb_req_q]
  port :sctag2_cpx_atom_rq_b => [:cpx_arbr2, :src2_arb_atom_q]
  port :cpx_arbr2_src2_arb_req_q => [:cpx_arbr2, :src2_arb_req_q]
  port :sctag3_cpx_atom_rq_b => [:cpx_arbr2, :src3_arb_atom_q]
  port :cpx_arbr2_src3_arb_req_q => [:cpx_arbr2, :src3_arb_req_q]
  port :sctag4_cpx_atom_rq_b => [:cpx_arbr2, :src4_arb_atom_q]
  port :cpx_arbr2_src4_arb_req_q => [:cpx_arbr2, :src4_arb_req_q]
  port :sctag5_cpx_atom_rq_b => [:cpx_arbr2, :src5_arb_atom_q]
  port :cpx_arbr2_src5_arb_req_q => [:cpx_arbr2, :src5_arb_req_q]
  port :sctag6_cpx_atom_rq_b => [:cpx_arbr2, :src6_arb_atom_q]
  port :cpx_arbr2_src6_arb_req_q => [:cpx_arbr2, :src6_arb_req_q]
  port :sctag7_cpx_atom_rq_b => [:cpx_arbr2, :src7_arb_atom_q]
  port :cpx_arbr2_src7_arb_req_q => [:cpx_arbr2, :src7_arb_req_q]
  port :cpx_arbr2_src8_arb_atom_q => [:cpx_arbr2, :src8_arb_atom_q]
  port :cpx_arbr2_src8_arb_req_q => [:cpx_arbr2, :src8_arb_req_q]
  port :cpx_arbr2_stall_q_d1 => [:cpx_arbr2, :stall_q_d1]
  port :tcu_scan_en_arb_rb => [:cpx_arbr2, :tcu_scan_en]
  port :l2clk => [:cpx_arbr2, :l2clk]
  port :cpx_arbr2_scanin => [:cpx_arbr2, :scan_in]
  port :tcu_pce_ov_arb_rb => [:cpx_arbr2, :tcu_pce_ov]
  port :ccx_aclk_arb_rb => [:cpx_arbr2, :ccx_aclk]
  port :ccx_bclk_arb_rb => [:cpx_arbr2, :ccx_bclk]
  port [:cpx_arbr2, :scan_out] => :cpx_arbr2_scanout

  instance :cpx_arbr3, CcxArb
  port [:cpx_arbr3, :arb_grant_a] => :cpx_arbr3_arb_grant_a
  port [:cpx_arbr3, :arb_q0_holdbar_a] => :cpx_arbr3_arb_q0_holdbar_a
  port [:cpx_arbr3, :arb_qsel0_a] => :cpx_arbr3_arb_qsel0_a
  port [:cpx_arbr3, :arb_qsel1_a] => :cpx_arbr3_arb_qsel1_a
  port [:cpx_arbr3, :arb_shift_a] => :cpx_arbr3_arb_shift_a
  port [:cpx_arbr3, :arb_src0_grant_a] => :cpx_arbr3_arb_src0_grant_a
  port [:cpx_arbr3, :arb_src1_grant_a] => :cpx_arbr3_arb_src1_grant_a
  port [:cpx_arbr3, :arb_src2_grant_a] => :cpx_arbr3_arb_src2_grant_a
  port [:cpx_arbr3, :arb_src3_grant_a] => :cpx_arbr3_arb_src3_grant_a
  port [:cpx_arbr3, :arb_src4_grant_a] => :cpx_arbr3_arb_src4_grant_a
  port [:cpx_arbr3, :arb_src5_grant_a] => :cpx_arbr3_arb_src5_grant_a
  port [:cpx_arbr3, :arb_src6_grant_a] => :cpx_arbr3_arb_src6_grant_a
  port [:cpx_arbr3, :arb_src7_grant_a] => :cpx_arbr3_arb_src7_grant_a
  port [:cpx_arbr3, :arb_src8_grant_a] => :cpx_arbr3_arb_src8_grant_a
  port [:cpx_arbr3, :ccx_dest_atom_a] => :cpx_arbr3_ccx_dest_atom_a
  port [:cpx_arbr3, :ccx_dest_data_rdy_a] => :cpx_arbr3_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_rq_b => [:cpx_arbr3, :src0_arb_atom_q]
  port :cpx_arbr3_src0_arb_req_q => [:cpx_arbr3, :src0_arb_req_q]
  port :sctag1_cpx_atom_rq_b => [:cpx_arbr3, :src1_arb_atom_q]
  port :cpx_arbr3_src1_arb_req_q => [:cpx_arbr3, :src1_arb_req_q]
  port :sctag2_cpx_atom_rq_b => [:cpx_arbr3, :src2_arb_atom_q]
  port :cpx_arbr3_src2_arb_req_q => [:cpx_arbr3, :src2_arb_req_q]
  port :sctag3_cpx_atom_rq_b => [:cpx_arbr3, :src3_arb_atom_q]
  port :cpx_arbr3_src3_arb_req_q => [:cpx_arbr3, :src3_arb_req_q]
  port :sctag4_cpx_atom_rq_b => [:cpx_arbr3, :src4_arb_atom_q]
  port :cpx_arbr3_src4_arb_req_q => [:cpx_arbr3, :src4_arb_req_q]
  port :sctag5_cpx_atom_rq_b => [:cpx_arbr3, :src5_arb_atom_q]
  port :cpx_arbr3_src5_arb_req_q => [:cpx_arbr3, :src5_arb_req_q]
  port :sctag6_cpx_atom_rq_b => [:cpx_arbr3, :src6_arb_atom_q]
  port :cpx_arbr3_src6_arb_req_q => [:cpx_arbr3, :src6_arb_req_q]
  port :sctag7_cpx_atom_rq_b => [:cpx_arbr3, :src7_arb_atom_q]
  port :cpx_arbr3_src7_arb_req_q => [:cpx_arbr3, :src7_arb_req_q]
  port :cpx_arbr3_src8_arb_atom_q => [:cpx_arbr3, :src8_arb_atom_q]
  port :cpx_arbr3_src8_arb_req_q => [:cpx_arbr3, :src8_arb_req_q]
  port :cpx_arbr3_stall_q_d1 => [:cpx_arbr3, :stall_q_d1]
  port :tcu_scan_en_arb_rb => [:cpx_arbr3, :tcu_scan_en]
  port :l2clk => [:cpx_arbr3, :l2clk]
  port :cpx_arbr3_scanin => [:cpx_arbr3, :scan_in]
  port :tcu_pce_ov_arb_rb => [:cpx_arbr3, :tcu_pce_ov]
  port :ccx_aclk_arb_rb => [:cpx_arbr3, :ccx_aclk]
  port :ccx_bclk_arb_rb => [:cpx_arbr3, :ccx_bclk]
  port [:cpx_arbr3, :scan_out] => :cpx_arbr3_scanout

  instance :cpx_arbr4, CcxArb
  port [:cpx_arbr4, :arb_grant_a] => :cpx_arbr4_arb_grant_a
  port [:cpx_arbr4, :arb_q0_holdbar_a] => :cpx_arbr4_arb_q0_holdbar_a
  port [:cpx_arbr4, :arb_qsel0_a] => :cpx_arbr4_arb_qsel0_a
  port [:cpx_arbr4, :arb_qsel1_a] => :cpx_arbr4_arb_qsel1_a
  port [:cpx_arbr4, :arb_shift_a] => :cpx_arbr4_arb_shift_a
  port [:cpx_arbr4, :arb_src0_grant_a] => :cpx_arbr4_arb_src0_grant_a
  port [:cpx_arbr4, :arb_src1_grant_a] => :cpx_arbr4_arb_src1_grant_a
  port [:cpx_arbr4, :arb_src2_grant_a] => :cpx_arbr4_arb_src2_grant_a
  port [:cpx_arbr4, :arb_src3_grant_a] => :cpx_arbr4_arb_src3_grant_a
  port [:cpx_arbr4, :arb_src4_grant_a] => :cpx_arbr4_arb_src4_grant_a
  port [:cpx_arbr4, :arb_src5_grant_a] => :cpx_arbr4_arb_src5_grant_a
  port [:cpx_arbr4, :arb_src6_grant_a] => :cpx_arbr4_arb_src6_grant_a
  port [:cpx_arbr4, :arb_src7_grant_a] => :cpx_arbr4_arb_src7_grant_a
  port [:cpx_arbr4, :arb_src8_grant_a] => :cpx_arbr4_arb_src8_grant_a
  port [:cpx_arbr4, :ccx_dest_atom_a] => :cpx_arbr4_ccx_dest_atom_a
  port [:cpx_arbr4, :ccx_dest_data_rdy_a] => :cpx_arbr4_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_rq_t => [:cpx_arbr4, :src0_arb_atom_q]
  port :cpx_arbr4_src0_arb_req_q => [:cpx_arbr4, :src0_arb_req_q]
  port :sctag1_cpx_atom_rq_t => [:cpx_arbr4, :src1_arb_atom_q]
  port :cpx_arbr4_src1_arb_req_q => [:cpx_arbr4, :src1_arb_req_q]
  port :sctag2_cpx_atom_rq_t => [:cpx_arbr4, :src2_arb_atom_q]
  port :cpx_arbr4_src2_arb_req_q => [:cpx_arbr4, :src2_arb_req_q]
  port :sctag3_cpx_atom_rq_t => [:cpx_arbr4, :src3_arb_atom_q]
  port :cpx_arbr4_src3_arb_req_q => [:cpx_arbr4, :src3_arb_req_q]
  port :sctag4_cpx_atom_rq_t => [:cpx_arbr4, :src4_arb_atom_q]
  port :cpx_arbr4_src4_arb_req_q => [:cpx_arbr4, :src4_arb_req_q]
  port :sctag5_cpx_atom_rq_t => [:cpx_arbr4, :src5_arb_atom_q]
  port :cpx_arbr4_src5_arb_req_q => [:cpx_arbr4, :src5_arb_req_q]
  port :sctag6_cpx_atom_rq_t => [:cpx_arbr4, :src6_arb_atom_q]
  port :cpx_arbr4_src6_arb_req_q => [:cpx_arbr4, :src6_arb_req_q]
  port :sctag7_cpx_atom_rq_t => [:cpx_arbr4, :src7_arb_atom_q]
  port :cpx_arbr4_src7_arb_req_q => [:cpx_arbr4, :src7_arb_req_q]
  port :cpx_arbr4_src8_arb_atom_q => [:cpx_arbr4, :src8_arb_atom_q]
  port :cpx_arbr4_src8_arb_req_q => [:cpx_arbr4, :src8_arb_req_q]
  port :cpx_arbr4_stall_q_d1 => [:cpx_arbr4, :stall_q_d1]
  port :tcu_scan_en_arb_rt => [:cpx_arbr4, :tcu_scan_en]
  port :l2clk => [:cpx_arbr4, :l2clk]
  port :cpx_arbr4_scanin => [:cpx_arbr4, :scan_in]
  port :tcu_pce_ov_arb_rt => [:cpx_arbr4, :tcu_pce_ov]
  port :ccx_aclk_arb_rt => [:cpx_arbr4, :ccx_aclk]
  port :ccx_bclk_arb_rt => [:cpx_arbr4, :ccx_bclk]
  port [:cpx_arbr4, :scan_out] => :cpx_arbr4_scanout

  instance :cpx_arbr5, CcxArb
  port [:cpx_arbr5, :arb_grant_a] => :cpx_arbr5_arb_grant_a
  port [:cpx_arbr5, :arb_q0_holdbar_a] => :cpx_arbr5_arb_q0_holdbar_a
  port [:cpx_arbr5, :arb_qsel0_a] => :cpx_arbr5_arb_qsel0_a
  port [:cpx_arbr5, :arb_qsel1_a] => :cpx_arbr5_arb_qsel1_a
  port [:cpx_arbr5, :arb_shift_a] => :cpx_arbr5_arb_shift_a
  port [:cpx_arbr5, :arb_src0_grant_a] => :cpx_arbr5_arb_src0_grant_a
  port [:cpx_arbr5, :arb_src1_grant_a] => :cpx_arbr5_arb_src1_grant_a
  port [:cpx_arbr5, :arb_src2_grant_a] => :cpx_arbr5_arb_src2_grant_a
  port [:cpx_arbr5, :arb_src3_grant_a] => :cpx_arbr5_arb_src3_grant_a
  port [:cpx_arbr5, :arb_src4_grant_a] => :cpx_arbr5_arb_src4_grant_a
  port [:cpx_arbr5, :arb_src5_grant_a] => :cpx_arbr5_arb_src5_grant_a
  port [:cpx_arbr5, :arb_src6_grant_a] => :cpx_arbr5_arb_src6_grant_a
  port [:cpx_arbr5, :arb_src7_grant_a] => :cpx_arbr5_arb_src7_grant_a
  port [:cpx_arbr5, :arb_src8_grant_a] => :cpx_arbr5_arb_src8_grant_a
  port [:cpx_arbr5, :ccx_dest_atom_a] => :cpx_arbr5_ccx_dest_atom_a
  port [:cpx_arbr5, :ccx_dest_data_rdy_a] => :cpx_arbr5_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_rq_t => [:cpx_arbr5, :src0_arb_atom_q]
  port :cpx_arbr5_src0_arb_req_q => [:cpx_arbr5, :src0_arb_req_q]
  port :sctag1_cpx_atom_rq_t => [:cpx_arbr5, :src1_arb_atom_q]
  port :cpx_arbr5_src1_arb_req_q => [:cpx_arbr5, :src1_arb_req_q]
  port :sctag2_cpx_atom_rq_t => [:cpx_arbr5, :src2_arb_atom_q]
  port :cpx_arbr5_src2_arb_req_q => [:cpx_arbr5, :src2_arb_req_q]
  port :sctag3_cpx_atom_rq_t => [:cpx_arbr5, :src3_arb_atom_q]
  port :cpx_arbr5_src3_arb_req_q => [:cpx_arbr5, :src3_arb_req_q]
  port :sctag4_cpx_atom_rq_t => [:cpx_arbr5, :src4_arb_atom_q]
  port :cpx_arbr5_src4_arb_req_q => [:cpx_arbr5, :src4_arb_req_q]
  port :sctag5_cpx_atom_rq_t => [:cpx_arbr5, :src5_arb_atom_q]
  port :cpx_arbr5_src5_arb_req_q => [:cpx_arbr5, :src5_arb_req_q]
  port :sctag6_cpx_atom_rq_t => [:cpx_arbr5, :src6_arb_atom_q]
  port :cpx_arbr5_src6_arb_req_q => [:cpx_arbr5, :src6_arb_req_q]
  port :sctag7_cpx_atom_rq_t => [:cpx_arbr5, :src7_arb_atom_q]
  port :cpx_arbr5_src7_arb_req_q => [:cpx_arbr5, :src7_arb_req_q]
  port :cpx_arbr5_src8_arb_atom_q => [:cpx_arbr5, :src8_arb_atom_q]
  port :cpx_arbr5_src8_arb_req_q => [:cpx_arbr5, :src8_arb_req_q]
  port :cpx_arbr5_stall_q_d1 => [:cpx_arbr5, :stall_q_d1]
  port :tcu_scan_en_arb_rt => [:cpx_arbr5, :tcu_scan_en]
  port :l2clk => [:cpx_arbr5, :l2clk]
  port :cpx_arbr5_scanin => [:cpx_arbr5, :scan_in]
  port :tcu_pce_ov_arb_rt => [:cpx_arbr5, :tcu_pce_ov]
  port :ccx_aclk_arb_rt => [:cpx_arbr5, :ccx_aclk]
  port :ccx_bclk_arb_rt => [:cpx_arbr5, :ccx_bclk]
  port [:cpx_arbr5, :scan_out] => :cpx_arbr5_scanout

  instance :cpx_arbr6, CcxArb
  port [:cpx_arbr6, :arb_grant_a] => :cpx_arbr6_arb_grant_a
  port [:cpx_arbr6, :arb_q0_holdbar_a] => :cpx_arbr6_arb_q0_holdbar_a
  port [:cpx_arbr6, :arb_qsel0_a] => :cpx_arbr6_arb_qsel0_a
  port [:cpx_arbr6, :arb_qsel1_a] => :cpx_arbr6_arb_qsel1_a
  port [:cpx_arbr6, :arb_shift_a] => :cpx_arbr6_arb_shift_a
  port [:cpx_arbr6, :arb_src0_grant_a] => :cpx_arbr6_arb_src0_grant_a
  port [:cpx_arbr6, :arb_src1_grant_a] => :cpx_arbr6_arb_src1_grant_a
  port [:cpx_arbr6, :arb_src2_grant_a] => :cpx_arbr6_arb_src2_grant_a
  port [:cpx_arbr6, :arb_src3_grant_a] => :cpx_arbr6_arb_src3_grant_a
  port [:cpx_arbr6, :arb_src4_grant_a] => :cpx_arbr6_arb_src4_grant_a
  port [:cpx_arbr6, :arb_src5_grant_a] => :cpx_arbr6_arb_src5_grant_a
  port [:cpx_arbr6, :arb_src6_grant_a] => :cpx_arbr6_arb_src6_grant_a
  port [:cpx_arbr6, :arb_src7_grant_a] => :cpx_arbr6_arb_src7_grant_a
  port [:cpx_arbr6, :arb_src8_grant_a] => :cpx_arbr6_arb_src8_grant_a
  port [:cpx_arbr6, :ccx_dest_atom_a] => :cpx_arbr6_ccx_dest_atom_a
  port [:cpx_arbr6, :ccx_dest_data_rdy_a] => :cpx_arbr6_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_rq_b => [:cpx_arbr6, :src0_arb_atom_q]
  port :cpx_arbr6_src0_arb_req_q => [:cpx_arbr6, :src0_arb_req_q]
  port :sctag1_cpx_atom_rq_b => [:cpx_arbr6, :src1_arb_atom_q]
  port :cpx_arbr6_src1_arb_req_q => [:cpx_arbr6, :src1_arb_req_q]
  port :sctag2_cpx_atom_rq_b => [:cpx_arbr6, :src2_arb_atom_q]
  port :cpx_arbr6_src2_arb_req_q => [:cpx_arbr6, :src2_arb_req_q]
  port :sctag3_cpx_atom_rq_b => [:cpx_arbr6, :src3_arb_atom_q]
  port :cpx_arbr6_src3_arb_req_q => [:cpx_arbr6, :src3_arb_req_q]
  port :sctag4_cpx_atom_rq_b => [:cpx_arbr6, :src4_arb_atom_q]
  port :cpx_arbr6_src4_arb_req_q => [:cpx_arbr6, :src4_arb_req_q]
  port :sctag5_cpx_atom_rq_b => [:cpx_arbr6, :src5_arb_atom_q]
  port :cpx_arbr6_src5_arb_req_q => [:cpx_arbr6, :src5_arb_req_q]
  port :sctag6_cpx_atom_rq_b => [:cpx_arbr6, :src6_arb_atom_q]
  port :cpx_arbr6_src6_arb_req_q => [:cpx_arbr6, :src6_arb_req_q]
  port :sctag7_cpx_atom_rq_b => [:cpx_arbr6, :src7_arb_atom_q]
  port :cpx_arbr6_src7_arb_req_q => [:cpx_arbr6, :src7_arb_req_q]
  port :cpx_arbr6_src8_arb_atom_q => [:cpx_arbr6, :src8_arb_atom_q]
  port :cpx_arbr6_src8_arb_req_q => [:cpx_arbr6, :src8_arb_req_q]
  port :cpx_arbr6_stall_q_d1 => [:cpx_arbr6, :stall_q_d1]
  port :tcu_scan_en_arb_rb => [:cpx_arbr6, :tcu_scan_en]
  port :l2clk => [:cpx_arbr6, :l2clk]
  port :cpx_arbr6_scanin => [:cpx_arbr6, :scan_in]
  port :tcu_pce_ov_arb_rb => [:cpx_arbr6, :tcu_pce_ov]
  port :ccx_aclk_arb_rb => [:cpx_arbr6, :ccx_aclk]
  port :ccx_bclk_arb_rb => [:cpx_arbr6, :ccx_bclk]
  port [:cpx_arbr6, :scan_out] => :cpx_arbr6_scanout

  instance :cpx_arbr7, CcxArb
  port [:cpx_arbr7, :arb_grant_a] => :cpx_arbr7_arb_grant_a
  port [:cpx_arbr7, :arb_q0_holdbar_a] => :cpx_arbr7_arb_q0_holdbar_a
  port [:cpx_arbr7, :arb_qsel0_a] => :cpx_arbr7_arb_qsel0_a
  port [:cpx_arbr7, :arb_qsel1_a] => :cpx_arbr7_arb_qsel1_a
  port [:cpx_arbr7, :arb_shift_a] => :cpx_arbr7_arb_shift_a
  port [:cpx_arbr7, :arb_src0_grant_a] => :cpx_arbr7_arb_src0_grant_a
  port [:cpx_arbr7, :arb_src1_grant_a] => :cpx_arbr7_arb_src1_grant_a
  port [:cpx_arbr7, :arb_src2_grant_a] => :cpx_arbr7_arb_src2_grant_a
  port [:cpx_arbr7, :arb_src3_grant_a] => :cpx_arbr7_arb_src3_grant_a
  port [:cpx_arbr7, :arb_src4_grant_a] => :cpx_arbr7_arb_src4_grant_a
  port [:cpx_arbr7, :arb_src5_grant_a] => :cpx_arbr7_arb_src5_grant_a
  port [:cpx_arbr7, :arb_src6_grant_a] => :cpx_arbr7_arb_src6_grant_a
  port [:cpx_arbr7, :arb_src7_grant_a] => :cpx_arbr7_arb_src7_grant_a
  port [:cpx_arbr7, :arb_src8_grant_a] => :cpx_arbr7_arb_src8_grant_a
  port [:cpx_arbr7, :ccx_dest_atom_a] => :cpx_arbr7_ccx_dest_atom_a
  port [:cpx_arbr7, :ccx_dest_data_rdy_a] => :cpx_arbr7_ccx_dest_data_rdy_a
  port :sctag0_cpx_atom_rq_b => [:cpx_arbr7, :src0_arb_atom_q]
  port :cpx_arbr7_src0_arb_req_q => [:cpx_arbr7, :src0_arb_req_q]
  port :sctag1_cpx_atom_rq_b => [:cpx_arbr7, :src1_arb_atom_q]
  port :cpx_arbr7_src1_arb_req_q => [:cpx_arbr7, :src1_arb_req_q]
  port :sctag2_cpx_atom_rq_b => [:cpx_arbr7, :src2_arb_atom_q]
  port :cpx_arbr7_src2_arb_req_q => [:cpx_arbr7, :src2_arb_req_q]
  port :sctag3_cpx_atom_rq_b => [:cpx_arbr7, :src3_arb_atom_q]
  port :cpx_arbr7_src3_arb_req_q => [:cpx_arbr7, :src3_arb_req_q]
  port :sctag4_cpx_atom_rq_b => [:cpx_arbr7, :src4_arb_atom_q]
  port :cpx_arbr7_src4_arb_req_q => [:cpx_arbr7, :src4_arb_req_q]
  port :sctag5_cpx_atom_rq_b => [:cpx_arbr7, :src5_arb_atom_q]
  port :cpx_arbr7_src5_arb_req_q => [:cpx_arbr7, :src5_arb_req_q]
  port :sctag6_cpx_atom_rq_b => [:cpx_arbr7, :src6_arb_atom_q]
  port :cpx_arbr7_src6_arb_req_q => [:cpx_arbr7, :src6_arb_req_q]
  port :sctag7_cpx_atom_rq_b => [:cpx_arbr7, :src7_arb_atom_q]
  port :cpx_arbr7_src7_arb_req_q => [:cpx_arbr7, :src7_arb_req_q]
  port :cpx_arbr7_src8_arb_atom_q => [:cpx_arbr7, :src8_arb_atom_q]
  port :cpx_arbr7_src8_arb_req_q => [:cpx_arbr7, :src8_arb_req_q]
  port :cpx_arbr7_stall_q_d1 => [:cpx_arbr7, :stall_q_d1]
  port :tcu_scan_en_arb_rb => [:cpx_arbr7, :tcu_scan_en]
  port :l2clk => [:cpx_arbr7, :l2clk]
  port :cpx_arbr7_scanin => [:cpx_arbr7, :scan_in]
  port :tcu_pce_ov_arb_rb => [:cpx_arbr7, :tcu_pce_ov]
  port :ccx_aclk_arb_rb => [:cpx_arbr7, :ccx_aclk]
  port :ccx_bclk_arb_rb => [:cpx_arbr7, :ccx_bclk]
  port [:cpx_arbr7, :scan_out] => :cpx_arbr7_scanout

  instance :buf_scanout, BuffMacroDbuff16xRep1StackNoneWidth1
  port :scan_out_prebuf => [:buf_scanout, :din]
  port [:buf_scanout, :dout] => :scan_out

  behavior do
    cpx_spc0_data_x_unused <= cpx_spc0_data_x_[149..146]
    cpx_spc1_data_x_unused <= cpx_spc1_data_x_[149..146]
    cpx_spc2_data_x_unused <= cpx_spc2_data_x_[149..146]
    cpx_spc3_data_x_unused <= cpx_spc3_data_x_[149..146]
    cpx_spc4_data_x_unused <= cpx_spc4_data_x_[149..146]
    cpx_spc5_data_x_unused <= cpx_spc5_data_x_[149..146]
    cpx_spc6_data_x_unused <= cpx_spc6_data_x_[149..146]
    cpx_spc7_data_x_unused <= cpx_spc7_data_x_[149..146]
    bfd4_scanin <= scan_in
    bfd5_scanin <= bfd4_scanout
    bfg4_scanin <= bfd5_scanout
    bfg1_scanin <= bfg4_scanout
    bfd1_scanin <= bfg1_scanout
    bfd0_scanin <= bfd1_scanout
    bfg0_scanin <= bfd0_scanout
    bfg8_req_scanin <= bfg0_scanout
    bfg8_scanin <= bfg8_req_scanout
    bfd_io_scanin <= bfg8_scanout
    cpx_arbl0_scanin <= bfd_io_scanout
    cpx_arbl4_scanin <= cpx_arbl0_scanout
    cpx_arbl5_scanin <= cpx_arbl4_scanout
    cpx_arbl1_scanin <= cpx_arbl5_scanout
    cpx_arbl3_scanin <= cpx_arbl1_scanout
    cpx_arbl7_scanin <= cpx_arbl3_scanout
    cpx_arbl2_scanin <= cpx_arbl7_scanout
    cpx_arbl6_scanin <= cpx_arbl2_scanout
    bfg2_scanin <= cpx_arbl6_scanout
    bfd2_scanin <= bfg2_scanout
    bfd3_scanin <= bfd2_scanout
    bfg3_scanin <= bfd3_scanout
    bfg7_scanin <= bfg3_scanout
    bfd7_scanin <= bfg7_scanout
    bfd6_scanin <= bfd7_scanout
    bfg6_scanin <= bfd6_scanout
    cpx_arbr6_scanin <= bfg6_scanout
    cpx_arbr2_scanin <= cpx_arbr6_scanout
    cpx_arbr7_scanin <= cpx_arbr2_scanout
    cpx_arbr3_scanin <= cpx_arbr7_scanout
    cpx_arbr1_scanin <= cpx_arbr3_scanout
    cpx_arbr5_scanin <= cpx_arbr1_scanout
    cpx_arbr4_scanin <= cpx_arbr5_scanout
    cpx_arbr0_scanin <= cpx_arbr4_scanout
    bfg5_scanin <= cpx_arbr0_scanout
    cpx_dpa_scanin <= bfg5_scanout
    scan_out_prebuf <= cpx_dpa_scanout
    cpx_sctag0_grant_a_0 <= i_bufg_sct0_dout
    cpx_sctag1_grant_a_0 <= i_bufg_sct1_dout
    cpx_sctag2_grant_a_0 <= i_bufg_sct2_dout
    cpx_sctag3_grant_a_0 <= i_bufg_sct3_dout
    cpx_sctag4_grant_a_0 <= i_bufg_sct4_dout
    cpx_sctag5_grant_a_0 <= i_bufg_sct5_dout
    cpx_sctag6_grant_a_0 <= i_bufg_sct6_dout
    cpx_sctag7_grant_a_0 <= i_bufg_sct7_dout
    cpx_io_grant_a_0 <= i_bufg_io_dout
    cpx_sctag0_grant_cx <= bfg0_cpx_sctag_grant_cx
    cpx_sctag1_grant_cx <= bfg1_cpx_sctag_grant_cx
    cpx_sctag2_grant_cx <= bfg2_cpx_sctag_grant_cx
    cpx_sctag3_grant_cx <= bfg3_cpx_sctag_grant_cx
    cpx_sctag4_grant_cx <= bfg4_cpx_sctag_grant_cx
    cpx_sctag5_grant_cx <= bfg5_cpx_sctag_grant_cx
    cpx_sctag6_grant_cx <= bfg6_cpx_sctag_grant_cx
    cpx_sctag7_grant_cx <= bfg7_cpx_sctag_grant_cx
    cpx_io_grant_cx <= bfg8_cpx_sctag_grant_cx
    io_cpx_data_ca_buf <= buf_io_cpx_spc_data_cx2
    io_cpx_data_ca_d1_ <= bfd_io_cpx_spc_data_cx2
    i_bufq_sct0_l_din <= cat(sctag0_cpx_req_cq, sctag0_cpx_atom_cq)
    sctag0_cpx_atom_cq_0_l <= i_bufq_sct0_l_dout[0]
    sctag0_cpx_req_cq_0_l <= i_bufq_sct0_l_dout[8..1]
    i_bufq_sct0_r_din <= cat(sctag0_cpx_req_cq, sctag0_cpx_atom_cq)
    sctag0_cpx_atom_cq_0_r <= i_bufq_sct0_r_dout[0]
    sctag0_cpx_req_cq_0_r <= i_bufq_sct0_r_dout[8..1]
    i_bufq_sct1_l_din <= cat(sctag1_cpx_req_cq, sctag1_cpx_atom_cq)
    sctag1_cpx_atom_cq_0_l <= i_bufq_sct1_l_dout[0]
    sctag1_cpx_req_cq_0_l <= i_bufq_sct1_l_dout[8..1]
    i_bufq_sct1_r_din <= cat(sctag1_cpx_req_cq, sctag1_cpx_atom_cq)
    sctag1_cpx_atom_cq_0_r <= i_bufq_sct1_r_dout[0]
    sctag1_cpx_req_cq_0_r <= i_bufq_sct1_r_dout[8..1]
    i_bufq_sct2_l_din <= cat(sctag2_cpx_req_cq, sctag2_cpx_atom_cq)
    sctag2_cpx_atom_cq_0_l <= i_bufq_sct2_l_dout[0]
    sctag2_cpx_req_cq_0_l <= i_bufq_sct2_l_dout[8..1]
    i_bufq_sct2_r_din <= cat(sctag2_cpx_req_cq, sctag2_cpx_atom_cq)
    sctag2_cpx_atom_cq_0_r <= i_bufq_sct2_r_dout[0]
    sctag2_cpx_req_cq_0_r <= i_bufq_sct2_r_dout[8..1]
    i_bufq_sct3_l_din <= cat(sctag3_cpx_req_cq, sctag3_cpx_atom_cq)
    sctag3_cpx_atom_cq_0_l <= i_bufq_sct3_l_dout[0]
    sctag3_cpx_req_cq_0_l <= i_bufq_sct3_l_dout[8..1]
    i_bufq_sct3_r_din <= cat(sctag3_cpx_req_cq, sctag3_cpx_atom_cq)
    sctag3_cpx_atom_cq_0_r <= i_bufq_sct3_r_dout[0]
    sctag3_cpx_req_cq_0_r <= i_bufq_sct3_r_dout[8..1]
    i_bufq_sct4_l_din <= cat(sctag4_cpx_req_cq, sctag4_cpx_atom_cq)
    sctag4_cpx_atom_cq_0_l <= i_bufq_sct4_l_dout[0]
    sctag4_cpx_req_cq_0_l <= i_bufq_sct4_l_dout[8..1]
    i_bufq_sct4_r_din <= cat(sctag4_cpx_req_cq, sctag4_cpx_atom_cq)
    sctag4_cpx_atom_cq_0_r <= i_bufq_sct4_r_dout[0]
    sctag4_cpx_req_cq_0_r <= i_bufq_sct4_r_dout[8..1]
    i_bufq_sct5_l_din <= cat(sctag5_cpx_req_cq, sctag5_cpx_atom_cq)
    sctag5_cpx_atom_cq_0_l <= i_bufq_sct5_l_dout[0]
    sctag5_cpx_req_cq_0_l <= i_bufq_sct5_l_dout[8..1]
    i_bufq_sct5_r_din <= cat(sctag5_cpx_req_cq, sctag5_cpx_atom_cq)
    sctag5_cpx_atom_cq_0_r <= i_bufq_sct5_r_dout[0]
    sctag5_cpx_req_cq_0_r <= i_bufq_sct5_r_dout[8..1]
    i_bufq_sct6_l_din <= cat(sctag6_cpx_req_cq, sctag6_cpx_atom_cq)
    sctag6_cpx_atom_cq_0_l <= i_bufq_sct6_l_dout[0]
    sctag6_cpx_req_cq_0_l <= i_bufq_sct6_l_dout[8..1]
    i_bufq_sct6_r_din <= cat(sctag6_cpx_req_cq, sctag6_cpx_atom_cq)
    sctag6_cpx_atom_cq_0_r <= i_bufq_sct6_r_dout[0]
    sctag6_cpx_req_cq_0_r <= i_bufq_sct6_r_dout[8..1]
    i_bufq_sct7_l_din <= cat(sctag7_cpx_req_cq, sctag7_cpx_atom_cq)
    sctag7_cpx_atom_cq_0_l <= i_bufq_sct7_l_dout[0]
    sctag7_cpx_req_cq_0_l <= i_bufq_sct7_l_dout[8..1]
    i_bufq_sct7_r_din <= cat(sctag7_cpx_req_cq, sctag7_cpx_atom_cq)
    sctag7_cpx_atom_cq_0_r <= i_bufq_sct7_r_dout[0]
    sctag7_cpx_req_cq_0_r <= i_bufq_sct7_r_dout[8..1]
    io_cpx_req_cq_buf <= buf8_req_dout
    io_cpx_req_cq_d1 <= bfg8_req_cpx_sctag_grant_cx
    i_inv_sct0_0_din <= cat(lit(0, width: 4), sctag0_cpx_data_ca)
    sctag0_cpx_data_a_ <= i_inv_sct0_0_dout
    sctag0_cpx_data_a <= i_inv_sct0_1_dout
    i_inv_sct1_0_din <= cat(lit(0, width: 4), sctag1_cpx_data_ca)
    sctag1_cpx_data_a_ <= i_inv_sct1_0_dout
    sctag1_cpx_data_a <= i_inv_sct1_1_dout
    i_inv_sct2_0_din <= cat(lit(0, width: 4), sctag2_cpx_data_ca)
    sctag2_cpx_data_a_ <= i_inv_sct2_0_dout
    sctag2_cpx_data_a <= i_inv_sct2_1_dout
    i_inv_sct3_0_din <= cat(lit(0, width: 4), sctag3_cpx_data_ca)
    sctag3_cpx_data_a_ <= i_inv_sct3_0_dout
    sctag3_cpx_data_a <= i_inv_sct3_1_dout
    i_inv_sct4_0_din <= cat(lit(0, width: 4), sctag4_cpx_data_ca)
    sctag4_cpx_data_a_ <= i_inv_sct4_0_dout
    sctag4_cpx_data_a <= i_inv_sct4_1_dout
    i_inv_sct5_0_din <= cat(lit(0, width: 4), sctag5_cpx_data_ca)
    sctag5_cpx_data_a_ <= i_inv_sct5_0_dout
    sctag5_cpx_data_a <= i_inv_sct5_1_dout
    i_inv_sct6_0_din <= cat(lit(0, width: 4), sctag6_cpx_data_ca)
    sctag6_cpx_data_a_ <= i_inv_sct6_0_dout
    sctag6_cpx_data_a <= i_inv_sct6_1_dout
    i_inv_sct7_0_din <= cat(lit(0, width: 4), sctag7_cpx_data_ca)
    sctag7_cpx_data_a_ <= i_inv_sct7_0_dout
    sctag7_cpx_data_a <= i_inv_sct7_1_dout
    i_bufd_io_1_din <= cat(lit(0, width: 4), io_cpx_data_ca_d1_)
    io_cpx_data_a_ <= i_bufd_io_1_dout
    io_cpx_data_a <= i_inv_io_1_dout
    buf_hfn_dpa_t_din <= cat(ccx_aclk, ccx_bclk, tcu_pce_ov, tcu_scan_en)
    tcu_scan_en_dpa_t <= buf_hfn_dpa_t_dout[0]
    tcu_pce_ov_dpa_t <= buf_hfn_dpa_t_dout[1]
    ccx_bclk_dpa_t <= buf_hfn_dpa_t_dout[2]
    ccx_aclk_dpa_t <= buf_hfn_dpa_t_dout[3]
    buf_hfn_bfd_t_din <= cat(ccx_aclk, ccx_bclk, tcu_pce_ov, tcu_scan_en)
    tcu_scan_en_bfd_t <= buf_hfn_bfd_t_dout[0]
    tcu_pce_ov_bfd_t <= buf_hfn_bfd_t_dout[1]
    ccx_bclk_bfd_t <= buf_hfn_bfd_t_dout[2]
    ccx_aclk_bfd_t <= buf_hfn_bfd_t_dout[3]
    buf_hfn_dpa_b_din <= cat(ccx_aclk, ccx_bclk, tcu_pce_ov, tcu_scan_en)
    tcu_scan_en_dpa_b <= buf_hfn_dpa_b_dout[0]
    tcu_pce_ov_dpa_b <= buf_hfn_dpa_b_dout[1]
    ccx_bclk_dpa_b <= buf_hfn_dpa_b_dout[2]
    ccx_aclk_dpa_b <= buf_hfn_dpa_b_dout[3]
    buf_hfn_bfd_b_din <= cat(ccx_aclk, ccx_bclk, tcu_pce_ov, tcu_scan_en)
    tcu_scan_en_bfd_b <= buf_hfn_bfd_b_dout[0]
    tcu_pce_ov_bfd_b <= buf_hfn_bfd_b_dout[1]
    ccx_bclk_bfd_b <= buf_hfn_bfd_b_dout[2]
    ccx_aclk_bfd_b <= buf_hfn_bfd_b_dout[3]
    cpx_spc0_data_x_ <= cpx_dpa_cpx_spc0_data_x_
    cpx_spc1_data_x_ <= cpx_dpa_cpx_spc1_data_x_
    cpx_spc2_data_x_ <= cpx_dpa_cpx_spc2_data_x_
    cpx_spc3_data_x_ <= cpx_dpa_cpx_spc3_data_x_
    cpx_spc4_data_x_ <= cpx_dpa_cpx_spc4_data_x_
    cpx_spc5_data_x_ <= cpx_dpa_cpx_spc5_data_x_
    cpx_spc6_data_x_ <= cpx_dpa_cpx_spc6_data_x_
    cpx_spc7_data_x_ <= cpx_dpa_cpx_spc7_data_x_
    cpx_spc0_data_cx2_prebuf <= bfd0_cpx_spc_data_cx2
    bfd0_cpx_spc_data_x_ <= cpx_spc0_data_x_[145..0]
    cpx_spc0_data_cx2 <= ob_0_cpx_spc_data_cx2
    cpx_spc1_data_cx2_prebuf <= bfd1_cpx_spc_data_cx2
    bfd1_cpx_spc_data_x_ <= cpx_spc1_data_x_[145..0]
    cpx_spc1_data_cx2 <= ob_1_cpx_spc_data_cx2
    cpx_spc2_data_cx2_prebuf <= bfd2_cpx_spc_data_cx2
    bfd2_cpx_spc_data_x_ <= cpx_spc2_data_x_[145..0]
    cpx_spc2_data_cx2 <= ob_2_cpx_spc_data_cx2
    cpx_spc3_data_cx2_prebuf <= bfd3_cpx_spc_data_cx2
    bfd3_cpx_spc_data_x_ <= cpx_spc3_data_x_[145..0]
    cpx_spc3_data_cx2 <= ob_3_cpx_spc_data_cx2
    cpx_spc4_data_cx2_prebuf <= bfd4_cpx_spc_data_cx2
    bfd4_cpx_spc_data_x_ <= cpx_spc4_data_x_[145..0]
    cpx_spc4_data_cx2 <= ob_4_cpx_spc_data_cx2
    cpx_spc5_data_cx2_prebuf <= bfd5_cpx_spc_data_cx2
    bfd5_cpx_spc_data_x_ <= cpx_spc5_data_x_[145..0]
    cpx_spc5_data_cx2 <= ob_5_cpx_spc_data_cx2
    cpx_spc6_data_cx2_prebuf <= bfd6_cpx_spc_data_cx2
    bfd6_cpx_spc_data_x_ <= cpx_spc6_data_x_[145..0]
    cpx_spc6_data_cx2 <= ob_6_cpx_spc_data_cx2
    cpx_spc7_data_cx2_prebuf <= bfd7_cpx_spc_data_cx2
    bfd7_cpx_spc_data_x_ <= cpx_spc7_data_x_[145..0]
    cpx_spc7_data_cx2 <= ob_7_cpx_spc_data_cx2
    i_bufq_l_sct0_din <= cat(sctag0_cpx_req_cq_0_l, sctag0_cpx_atom_cq_0_l, sctag0_cpx_atom_cq_0_l)
    sctag0_cpx_atom_lq_b <= i_bufq_l_sct0_dout[0]
    sctag0_cpx_atom_lq_t <= i_bufq_l_sct0_dout[1]
    sctag0_cpx_req_lq <= i_bufq_l_sct0_dout[9..2]
    i_bufq_l_sct1_din <= cat(sctag1_cpx_req_cq_0_l, sctag1_cpx_atom_cq_0_l, sctag1_cpx_atom_cq_0_l)
    sctag1_cpx_atom_lq_b <= i_bufq_l_sct1_dout[0]
    sctag1_cpx_atom_lq_t <= i_bufq_l_sct1_dout[1]
    sctag1_cpx_req_lq <= i_bufq_l_sct1_dout[9..2]
    i_bufq_l_sct2_din <= cat(sctag2_cpx_req_cq_0_l, sctag2_cpx_atom_cq_0_l, sctag2_cpx_atom_cq_0_l)
    sctag2_cpx_atom_lq_b <= i_bufq_l_sct2_dout[0]
    sctag2_cpx_atom_lq_t <= i_bufq_l_sct2_dout[1]
    sctag2_cpx_req_lq <= i_bufq_l_sct2_dout[9..2]
    i_bufq_l_sct3_din <= cat(sctag3_cpx_req_cq_0_l, sctag3_cpx_atom_cq_0_l, sctag3_cpx_atom_cq_0_l)
    sctag3_cpx_atom_lq_b <= i_bufq_l_sct3_dout[0]
    sctag3_cpx_atom_lq_t <= i_bufq_l_sct3_dout[1]
    sctag3_cpx_req_lq <= i_bufq_l_sct3_dout[9..2]
    i_bufq_l_sct4_din <= cat(sctag4_cpx_req_cq_0_l, sctag4_cpx_atom_cq_0_l, sctag4_cpx_atom_cq_0_l)
    sctag4_cpx_atom_lq_b <= i_bufq_l_sct4_dout[0]
    sctag4_cpx_atom_lq_t <= i_bufq_l_sct4_dout[1]
    sctag4_cpx_req_lq <= i_bufq_l_sct4_dout[9..2]
    i_bufq_l_sct5_din <= cat(sctag5_cpx_req_cq_0_l, sctag5_cpx_atom_cq_0_l, sctag5_cpx_atom_cq_0_l)
    sctag5_cpx_atom_lq_b <= i_bufq_l_sct5_dout[0]
    sctag5_cpx_atom_lq_t <= i_bufq_l_sct5_dout[1]
    sctag5_cpx_req_lq <= i_bufq_l_sct5_dout[9..2]
    i_bufq_l_sct6_din <= cat(sctag6_cpx_req_cq_0_l, sctag6_cpx_atom_cq_0_l, sctag6_cpx_atom_cq_0_l)
    sctag6_cpx_atom_lq_b <= i_bufq_l_sct6_dout[0]
    sctag6_cpx_atom_lq_t <= i_bufq_l_sct6_dout[1]
    sctag6_cpx_req_lq <= i_bufq_l_sct6_dout[9..2]
    i_bufq_l_sct7_din <= cat(sctag7_cpx_req_cq_0_l, sctag7_cpx_atom_cq_0_l, sctag7_cpx_atom_cq_0_l)
    sctag7_cpx_atom_lq_b <= i_bufq_l_sct7_dout[0]
    sctag7_cpx_atom_lq_t <= i_bufq_l_sct7_dout[1]
    sctag7_cpx_req_lq <= i_bufq_l_sct7_dout[9..2]
    io_cpx_req_lq <= i_bufq_l_io_dout
    buf_hfn_arb_lt_din <= cat(ccx_aclk_bfd_lt, ccx_bclk_bfd_lt, tcu_pce_ov_bfd_lt, tcu_scan_en_bfd_lt)
    tcu_scan_en_arb_lt <= buf_hfn_arb_lt_dout[0]
    tcu_pce_ov_arb_lt <= buf_hfn_arb_lt_dout[1]
    ccx_bclk_arb_lt <= buf_hfn_arb_lt_dout[2]
    ccx_aclk_arb_lt <= buf_hfn_arb_lt_dout[3]
    buf_hfn_arb_lb_din <= cat(ccx_aclk_bfd_lb, ccx_bclk_bfd_lb, tcu_pce_ov_bfd_lb, tcu_scan_en_bfd_lb)
    tcu_scan_en_arb_lb <= buf_hfn_arb_lb_dout[0]
    tcu_pce_ov_arb_lb <= buf_hfn_arb_lb_dout[1]
    ccx_bclk_arb_lb <= buf_hfn_arb_lb_dout[2]
    ccx_aclk_arb_lb <= buf_hfn_arb_lb_dout[3]
    buf_hfn_arb_rt_din <= cat(ccx_aclk_bfd_rt, ccx_bclk_bfd_rt, tcu_pce_ov_bfd_rt, tcu_scan_en_bfd_rt)
    tcu_scan_en_arb_rt <= buf_hfn_arb_rt_dout[0]
    tcu_pce_ov_arb_rt <= buf_hfn_arb_rt_dout[1]
    ccx_bclk_arb_rt <= buf_hfn_arb_rt_dout[2]
    ccx_aclk_arb_rt <= buf_hfn_arb_rt_dout[3]
    buf_hfn_arb_rb_din <= cat(ccx_aclk_bfd_rb, ccx_bclk_bfd_rb, tcu_pce_ov_bfd_rb, tcu_scan_en_bfd_rb)
    tcu_scan_en_arb_rb <= buf_hfn_arb_rb_dout[0]
    tcu_pce_ov_arb_rb <= buf_hfn_arb_rb_dout[1]
    ccx_bclk_arb_rb <= buf_hfn_arb_rb_dout[2]
    ccx_aclk_arb_rb <= buf_hfn_arb_rb_dout[3]
    arb0_grant_l_a <= cpx_arbl0_arb_grant_a
    arb0_q0_holdbar_l_a <= cpx_arbl0_arb_q0_holdbar_a
    arb0_qsel0_l_a <= cpx_arbl0_arb_qsel0_a
    arb0_qsel1_l_a <= cpx_arbl0_arb_qsel1_a
    arb0_shift_l_a <= cpx_arbl0_arb_shift_a
    cpx_arbl0_src0_arb_req_q <= sctag0_cpx_req_lq[0]
    cpx_arbl0_src1_arb_req_q <= sctag1_cpx_req_lq[0]
    cpx_arbl0_src2_arb_req_q <= sctag2_cpx_req_lq[0]
    cpx_arbl0_src3_arb_req_q <= sctag3_cpx_req_lq[0]
    cpx_arbl0_src4_arb_req_q <= sctag4_cpx_req_lq[0]
    cpx_arbl0_src5_arb_req_q <= sctag5_cpx_req_lq[0]
    cpx_arbl0_src6_arb_req_q <= sctag6_cpx_req_lq[0]
    cpx_arbl0_src7_arb_req_q <= sctag7_cpx_req_lq[0]
    cpx_arbl0_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbl0_src8_arb_req_q <= io_cpx_req_lq[0]
    cpx_arbl0_stall_q_d1 <= lit(0, width: 1)
    arb1_grant_l_a <= cpx_arbl1_arb_grant_a
    arb1_q0_holdbar_l_a <= cpx_arbl1_arb_q0_holdbar_a
    arb1_qsel0_l_a <= cpx_arbl1_arb_qsel0_a
    arb1_qsel1_l_a <= cpx_arbl1_arb_qsel1_a
    arb1_shift_l_a <= cpx_arbl1_arb_shift_a
    cpx_arbl1_src0_arb_req_q <= sctag0_cpx_req_lq[1]
    cpx_arbl1_src1_arb_req_q <= sctag1_cpx_req_lq[1]
    cpx_arbl1_src2_arb_req_q <= sctag2_cpx_req_lq[1]
    cpx_arbl1_src3_arb_req_q <= sctag3_cpx_req_lq[1]
    cpx_arbl1_src4_arb_req_q <= sctag4_cpx_req_lq[1]
    cpx_arbl1_src5_arb_req_q <= sctag5_cpx_req_lq[1]
    cpx_arbl1_src6_arb_req_q <= sctag6_cpx_req_lq[1]
    cpx_arbl1_src7_arb_req_q <= sctag7_cpx_req_lq[1]
    cpx_arbl1_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbl1_src8_arb_req_q <= io_cpx_req_lq[1]
    cpx_arbl1_stall_q_d1 <= lit(0, width: 1)
    arb2_grant_l_a <= cpx_arbl2_arb_grant_a
    arb2_q0_holdbar_l_a <= cpx_arbl2_arb_q0_holdbar_a
    arb2_qsel0_l_a <= cpx_arbl2_arb_qsel0_a
    arb2_qsel1_l_a <= cpx_arbl2_arb_qsel1_a
    arb2_shift_l_a <= cpx_arbl2_arb_shift_a
    cpx_arbl2_src0_arb_req_q <= sctag0_cpx_req_lq[2]
    cpx_arbl2_src1_arb_req_q <= sctag1_cpx_req_lq[2]
    cpx_arbl2_src2_arb_req_q <= sctag2_cpx_req_lq[2]
    cpx_arbl2_src3_arb_req_q <= sctag3_cpx_req_lq[2]
    cpx_arbl2_src4_arb_req_q <= sctag4_cpx_req_lq[2]
    cpx_arbl2_src5_arb_req_q <= sctag5_cpx_req_lq[2]
    cpx_arbl2_src6_arb_req_q <= sctag6_cpx_req_lq[2]
    cpx_arbl2_src7_arb_req_q <= sctag7_cpx_req_lq[2]
    cpx_arbl2_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbl2_src8_arb_req_q <= io_cpx_req_lq[2]
    cpx_arbl2_stall_q_d1 <= lit(0, width: 1)
    arb3_grant_l_a <= cpx_arbl3_arb_grant_a
    arb3_q0_holdbar_l_a <= cpx_arbl3_arb_q0_holdbar_a
    arb3_qsel0_l_a <= cpx_arbl3_arb_qsel0_a
    arb3_qsel1_l_a <= cpx_arbl3_arb_qsel1_a
    arb3_shift_l_a <= cpx_arbl3_arb_shift_a
    cpx_arbl3_src0_arb_req_q <= sctag0_cpx_req_lq[3]
    cpx_arbl3_src1_arb_req_q <= sctag1_cpx_req_lq[3]
    cpx_arbl3_src2_arb_req_q <= sctag2_cpx_req_lq[3]
    cpx_arbl3_src3_arb_req_q <= sctag3_cpx_req_lq[3]
    cpx_arbl3_src4_arb_req_q <= sctag4_cpx_req_lq[3]
    cpx_arbl3_src5_arb_req_q <= sctag5_cpx_req_lq[3]
    cpx_arbl3_src6_arb_req_q <= sctag6_cpx_req_lq[3]
    cpx_arbl3_src7_arb_req_q <= sctag7_cpx_req_lq[3]
    cpx_arbl3_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbl3_src8_arb_req_q <= io_cpx_req_lq[3]
    cpx_arbl3_stall_q_d1 <= lit(0, width: 1)
    arb4_grant_l_a <= cpx_arbl4_arb_grant_a
    arb4_q0_holdbar_l_a <= cpx_arbl4_arb_q0_holdbar_a
    arb4_qsel0_l_a <= cpx_arbl4_arb_qsel0_a
    arb4_qsel1_l_a <= cpx_arbl4_arb_qsel1_a
    arb4_shift_l_a <= cpx_arbl4_arb_shift_a
    cpx_arbl4_src0_arb_req_q <= sctag0_cpx_req_lq[4]
    cpx_arbl4_src1_arb_req_q <= sctag1_cpx_req_lq[4]
    cpx_arbl4_src2_arb_req_q <= sctag2_cpx_req_lq[4]
    cpx_arbl4_src3_arb_req_q <= sctag3_cpx_req_lq[4]
    cpx_arbl4_src4_arb_req_q <= sctag4_cpx_req_lq[4]
    cpx_arbl4_src5_arb_req_q <= sctag5_cpx_req_lq[4]
    cpx_arbl4_src6_arb_req_q <= sctag6_cpx_req_lq[4]
    cpx_arbl4_src7_arb_req_q <= sctag7_cpx_req_lq[4]
    cpx_arbl4_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbl4_src8_arb_req_q <= io_cpx_req_lq[4]
    cpx_arbl4_stall_q_d1 <= lit(0, width: 1)
    arb5_grant_l_a <= cpx_arbl5_arb_grant_a
    arb5_q0_holdbar_l_a <= cpx_arbl5_arb_q0_holdbar_a
    arb5_qsel0_l_a <= cpx_arbl5_arb_qsel0_a
    arb5_qsel1_l_a <= cpx_arbl5_arb_qsel1_a
    arb5_shift_l_a <= cpx_arbl5_arb_shift_a
    cpx_arbl5_src0_arb_req_q <= sctag0_cpx_req_lq[5]
    cpx_arbl5_src1_arb_req_q <= sctag1_cpx_req_lq[5]
    cpx_arbl5_src2_arb_req_q <= sctag2_cpx_req_lq[5]
    cpx_arbl5_src3_arb_req_q <= sctag3_cpx_req_lq[5]
    cpx_arbl5_src4_arb_req_q <= sctag4_cpx_req_lq[5]
    cpx_arbl5_src5_arb_req_q <= sctag5_cpx_req_lq[5]
    cpx_arbl5_src6_arb_req_q <= sctag6_cpx_req_lq[5]
    cpx_arbl5_src7_arb_req_q <= sctag7_cpx_req_lq[5]
    cpx_arbl5_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbl5_src8_arb_req_q <= io_cpx_req_lq[5]
    cpx_arbl5_stall_q_d1 <= lit(0, width: 1)
    arb6_grant_l_a <= cpx_arbl6_arb_grant_a
    arb6_q0_holdbar_l_a <= cpx_arbl6_arb_q0_holdbar_a
    arb6_qsel0_l_a <= cpx_arbl6_arb_qsel0_a
    arb6_qsel1_l_a <= cpx_arbl6_arb_qsel1_a
    arb6_shift_l_a <= cpx_arbl6_arb_shift_a
    cpx_arbl6_src0_arb_req_q <= sctag0_cpx_req_lq[6]
    cpx_arbl6_src1_arb_req_q <= sctag1_cpx_req_lq[6]
    cpx_arbl6_src2_arb_req_q <= sctag2_cpx_req_lq[6]
    cpx_arbl6_src3_arb_req_q <= sctag3_cpx_req_lq[6]
    cpx_arbl6_src4_arb_req_q <= sctag4_cpx_req_lq[6]
    cpx_arbl6_src5_arb_req_q <= sctag5_cpx_req_lq[6]
    cpx_arbl6_src6_arb_req_q <= sctag6_cpx_req_lq[6]
    cpx_arbl6_src7_arb_req_q <= sctag7_cpx_req_lq[6]
    cpx_arbl6_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbl6_src8_arb_req_q <= io_cpx_req_lq[6]
    cpx_arbl6_stall_q_d1 <= lit(0, width: 1)
    arb7_grant_l_a <= cpx_arbl7_arb_grant_a
    arb7_q0_holdbar_l_a <= cpx_arbl7_arb_q0_holdbar_a
    arb7_qsel0_l_a <= cpx_arbl7_arb_qsel0_a
    arb7_qsel1_l_a <= cpx_arbl7_arb_qsel1_a
    arb7_shift_l_a <= cpx_arbl7_arb_shift_a
    cpx_arbl7_src0_arb_req_q <= sctag0_cpx_req_lq[7]
    cpx_arbl7_src1_arb_req_q <= sctag1_cpx_req_lq[7]
    cpx_arbl7_src2_arb_req_q <= sctag2_cpx_req_lq[7]
    cpx_arbl7_src3_arb_req_q <= sctag3_cpx_req_lq[7]
    cpx_arbl7_src4_arb_req_q <= sctag4_cpx_req_lq[7]
    cpx_arbl7_src5_arb_req_q <= sctag5_cpx_req_lq[7]
    cpx_arbl7_src6_arb_req_q <= sctag6_cpx_req_lq[7]
    cpx_arbl7_src7_arb_req_q <= sctag7_cpx_req_lq[7]
    cpx_arbl7_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbl7_src8_arb_req_q <= io_cpx_req_lq[7]
    cpx_arbl7_stall_q_d1 <= lit(0, width: 1)
    i_bufq_r_sct0_din <= cat(sctag0_cpx_req_cq_0_r, sctag0_cpx_atom_cq_0_r, sctag0_cpx_atom_cq_0_r)
    sctag0_cpx_atom_rq_b <= i_bufq_r_sct0_dout[0]
    sctag0_cpx_atom_rq_t <= i_bufq_r_sct0_dout[1]
    sctag0_cpx_req_rq <= i_bufq_r_sct0_dout[9..2]
    i_bufq_r_sct1_din <= cat(sctag1_cpx_req_cq_0_r, sctag1_cpx_atom_cq_0_r, sctag1_cpx_atom_cq_0_r)
    sctag1_cpx_atom_rq_b <= i_bufq_r_sct1_dout[0]
    sctag1_cpx_atom_rq_t <= i_bufq_r_sct1_dout[1]
    sctag1_cpx_req_rq <= i_bufq_r_sct1_dout[9..2]
    i_bufq_r_sct2_din <= cat(sctag2_cpx_req_cq_0_r, sctag2_cpx_atom_cq_0_r, sctag2_cpx_atom_cq_0_r)
    sctag2_cpx_atom_rq_b <= i_bufq_r_sct2_dout[0]
    sctag2_cpx_atom_rq_t <= i_bufq_r_sct2_dout[1]
    sctag2_cpx_req_rq <= i_bufq_r_sct2_dout[9..2]
    i_bufq_r_sct3_din <= cat(sctag3_cpx_req_cq_0_r, sctag3_cpx_atom_cq_0_r, sctag3_cpx_atom_cq_0_r)
    sctag3_cpx_atom_rq_b <= i_bufq_r_sct3_dout[0]
    sctag3_cpx_atom_rq_t <= i_bufq_r_sct3_dout[1]
    sctag3_cpx_req_rq <= i_bufq_r_sct3_dout[9..2]
    i_bufq_r_sct4_din <= cat(sctag4_cpx_req_cq_0_r, sctag4_cpx_atom_cq_0_r, sctag4_cpx_atom_cq_0_r)
    sctag4_cpx_atom_rq_b <= i_bufq_r_sct4_dout[0]
    sctag4_cpx_atom_rq_t <= i_bufq_r_sct4_dout[1]
    sctag4_cpx_req_rq <= i_bufq_r_sct4_dout[9..2]
    i_bufq_r_sct5_din <= cat(sctag5_cpx_req_cq_0_r, sctag5_cpx_atom_cq_0_r, sctag5_cpx_atom_cq_0_r)
    sctag5_cpx_atom_rq_b <= i_bufq_r_sct5_dout[0]
    sctag5_cpx_atom_rq_t <= i_bufq_r_sct5_dout[1]
    sctag5_cpx_req_rq <= i_bufq_r_sct5_dout[9..2]
    i_bufq_r_sct6_din <= cat(sctag6_cpx_req_cq_0_r, sctag6_cpx_atom_cq_0_r, sctag6_cpx_atom_cq_0_r)
    sctag6_cpx_atom_rq_b <= i_bufq_r_sct6_dout[0]
    sctag6_cpx_atom_rq_t <= i_bufq_r_sct6_dout[1]
    sctag6_cpx_req_rq <= i_bufq_r_sct6_dout[9..2]
    i_bufq_r_sct7_din <= cat(sctag7_cpx_req_cq_0_r, sctag7_cpx_atom_cq_0_r, sctag7_cpx_atom_cq_0_r)
    sctag7_cpx_atom_rq_b <= i_bufq_r_sct7_dout[0]
    sctag7_cpx_atom_rq_t <= i_bufq_r_sct7_dout[1]
    sctag7_cpx_req_rq <= i_bufq_r_sct7_dout[9..2]
    io_cpx_req_rq <= i_bufq_r_io_dout
    arb0_grant_r_a <= cpx_arbr0_arb_grant_a
    arb0_q0_holdbar_r_a <= cpx_arbr0_arb_q0_holdbar_a
    arb0_qsel0_r_a <= cpx_arbr0_arb_qsel0_a
    arb0_qsel1_r_a <= cpx_arbr0_arb_qsel1_a
    arb0_shift_r_a <= cpx_arbr0_arb_shift_a
    cpx_arbr0_src0_arb_req_q <= sctag0_cpx_req_rq[0]
    cpx_arbr0_src1_arb_req_q <= sctag1_cpx_req_rq[0]
    cpx_arbr0_src2_arb_req_q <= sctag2_cpx_req_rq[0]
    cpx_arbr0_src3_arb_req_q <= sctag3_cpx_req_rq[0]
    cpx_arbr0_src4_arb_req_q <= sctag4_cpx_req_rq[0]
    cpx_arbr0_src5_arb_req_q <= sctag5_cpx_req_rq[0]
    cpx_arbr0_src6_arb_req_q <= sctag6_cpx_req_rq[0]
    cpx_arbr0_src7_arb_req_q <= sctag7_cpx_req_rq[0]
    cpx_arbr0_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbr0_src8_arb_req_q <= io_cpx_req_rq[0]
    cpx_arbr0_stall_q_d1 <= lit(0, width: 1)
    arb1_grant_r_a <= cpx_arbr1_arb_grant_a
    arb1_q0_holdbar_r_a <= cpx_arbr1_arb_q0_holdbar_a
    arb1_qsel0_r_a <= cpx_arbr1_arb_qsel0_a
    arb1_qsel1_r_a <= cpx_arbr1_arb_qsel1_a
    arb1_shift_r_a <= cpx_arbr1_arb_shift_a
    cpx_arbr1_src0_arb_req_q <= sctag0_cpx_req_rq[1]
    cpx_arbr1_src1_arb_req_q <= sctag1_cpx_req_rq[1]
    cpx_arbr1_src2_arb_req_q <= sctag2_cpx_req_rq[1]
    cpx_arbr1_src3_arb_req_q <= sctag3_cpx_req_rq[1]
    cpx_arbr1_src4_arb_req_q <= sctag4_cpx_req_rq[1]
    cpx_arbr1_src5_arb_req_q <= sctag5_cpx_req_rq[1]
    cpx_arbr1_src6_arb_req_q <= sctag6_cpx_req_rq[1]
    cpx_arbr1_src7_arb_req_q <= sctag7_cpx_req_rq[1]
    cpx_arbr1_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbr1_src8_arb_req_q <= io_cpx_req_rq[1]
    cpx_arbr1_stall_q_d1 <= lit(0, width: 1)
    arb2_grant_r_a <= cpx_arbr2_arb_grant_a
    arb2_q0_holdbar_r_a <= cpx_arbr2_arb_q0_holdbar_a
    arb2_qsel0_r_a <= cpx_arbr2_arb_qsel0_a
    arb2_qsel1_r_a <= cpx_arbr2_arb_qsel1_a
    arb2_shift_r_a <= cpx_arbr2_arb_shift_a
    cpx_arbr2_src0_arb_req_q <= sctag0_cpx_req_rq[2]
    cpx_arbr2_src1_arb_req_q <= sctag1_cpx_req_rq[2]
    cpx_arbr2_src2_arb_req_q <= sctag2_cpx_req_rq[2]
    cpx_arbr2_src3_arb_req_q <= sctag3_cpx_req_rq[2]
    cpx_arbr2_src4_arb_req_q <= sctag4_cpx_req_rq[2]
    cpx_arbr2_src5_arb_req_q <= sctag5_cpx_req_rq[2]
    cpx_arbr2_src6_arb_req_q <= sctag6_cpx_req_rq[2]
    cpx_arbr2_src7_arb_req_q <= sctag7_cpx_req_rq[2]
    cpx_arbr2_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbr2_src8_arb_req_q <= io_cpx_req_rq[2]
    cpx_arbr2_stall_q_d1 <= lit(0, width: 1)
    arb3_grant_r_a <= cpx_arbr3_arb_grant_a
    arb3_q0_holdbar_r_a <= cpx_arbr3_arb_q0_holdbar_a
    arb3_qsel0_r_a <= cpx_arbr3_arb_qsel0_a
    arb3_qsel1_r_a <= cpx_arbr3_arb_qsel1_a
    arb3_shift_r_a <= cpx_arbr3_arb_shift_a
    cpx_arbr3_src0_arb_req_q <= sctag0_cpx_req_rq[3]
    cpx_arbr3_src1_arb_req_q <= sctag1_cpx_req_rq[3]
    cpx_arbr3_src2_arb_req_q <= sctag2_cpx_req_rq[3]
    cpx_arbr3_src3_arb_req_q <= sctag3_cpx_req_rq[3]
    cpx_arbr3_src4_arb_req_q <= sctag4_cpx_req_rq[3]
    cpx_arbr3_src5_arb_req_q <= sctag5_cpx_req_rq[3]
    cpx_arbr3_src6_arb_req_q <= sctag6_cpx_req_rq[3]
    cpx_arbr3_src7_arb_req_q <= sctag7_cpx_req_rq[3]
    cpx_arbr3_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbr3_src8_arb_req_q <= io_cpx_req_rq[3]
    cpx_arbr3_stall_q_d1 <= lit(0, width: 1)
    arb4_grant_r_a <= cpx_arbr4_arb_grant_a
    arb4_q0_holdbar_r_a <= cpx_arbr4_arb_q0_holdbar_a
    arb4_qsel0_r_a <= cpx_arbr4_arb_qsel0_a
    arb4_qsel1_r_a <= cpx_arbr4_arb_qsel1_a
    arb4_shift_r_a <= cpx_arbr4_arb_shift_a
    cpx_arbr4_src0_arb_req_q <= sctag0_cpx_req_rq[4]
    cpx_arbr4_src1_arb_req_q <= sctag1_cpx_req_rq[4]
    cpx_arbr4_src2_arb_req_q <= sctag2_cpx_req_rq[4]
    cpx_arbr4_src3_arb_req_q <= sctag3_cpx_req_rq[4]
    cpx_arbr4_src4_arb_req_q <= sctag4_cpx_req_rq[4]
    cpx_arbr4_src5_arb_req_q <= sctag5_cpx_req_rq[4]
    cpx_arbr4_src6_arb_req_q <= sctag6_cpx_req_rq[4]
    cpx_arbr4_src7_arb_req_q <= sctag7_cpx_req_rq[4]
    cpx_arbr4_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbr4_src8_arb_req_q <= io_cpx_req_rq[4]
    cpx_arbr4_stall_q_d1 <= lit(0, width: 1)
    arb5_grant_r_a <= cpx_arbr5_arb_grant_a
    arb5_q0_holdbar_r_a <= cpx_arbr5_arb_q0_holdbar_a
    arb5_qsel0_r_a <= cpx_arbr5_arb_qsel0_a
    arb5_qsel1_r_a <= cpx_arbr5_arb_qsel1_a
    arb5_shift_r_a <= cpx_arbr5_arb_shift_a
    cpx_arbr5_src0_arb_req_q <= sctag0_cpx_req_rq[5]
    cpx_arbr5_src1_arb_req_q <= sctag1_cpx_req_rq[5]
    cpx_arbr5_src2_arb_req_q <= sctag2_cpx_req_rq[5]
    cpx_arbr5_src3_arb_req_q <= sctag3_cpx_req_rq[5]
    cpx_arbr5_src4_arb_req_q <= sctag4_cpx_req_rq[5]
    cpx_arbr5_src5_arb_req_q <= sctag5_cpx_req_rq[5]
    cpx_arbr5_src6_arb_req_q <= sctag6_cpx_req_rq[5]
    cpx_arbr5_src7_arb_req_q <= sctag7_cpx_req_rq[5]
    cpx_arbr5_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbr5_src8_arb_req_q <= io_cpx_req_rq[5]
    cpx_arbr5_stall_q_d1 <= lit(0, width: 1)
    arb6_grant_r_a <= cpx_arbr6_arb_grant_a
    arb6_q0_holdbar_r_a <= cpx_arbr6_arb_q0_holdbar_a
    arb6_qsel0_r_a <= cpx_arbr6_arb_qsel0_a
    arb6_qsel1_r_a <= cpx_arbr6_arb_qsel1_a
    arb6_shift_r_a <= cpx_arbr6_arb_shift_a
    cpx_arbr6_src0_arb_req_q <= sctag0_cpx_req_rq[6]
    cpx_arbr6_src1_arb_req_q <= sctag1_cpx_req_rq[6]
    cpx_arbr6_src2_arb_req_q <= sctag2_cpx_req_rq[6]
    cpx_arbr6_src3_arb_req_q <= sctag3_cpx_req_rq[6]
    cpx_arbr6_src4_arb_req_q <= sctag4_cpx_req_rq[6]
    cpx_arbr6_src5_arb_req_q <= sctag5_cpx_req_rq[6]
    cpx_arbr6_src6_arb_req_q <= sctag6_cpx_req_rq[6]
    cpx_arbr6_src7_arb_req_q <= sctag7_cpx_req_rq[6]
    cpx_arbr6_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbr6_src8_arb_req_q <= io_cpx_req_rq[6]
    cpx_arbr6_stall_q_d1 <= lit(0, width: 1)
    arb7_grant_r_a <= cpx_arbr7_arb_grant_a
    arb7_q0_holdbar_r_a <= cpx_arbr7_arb_q0_holdbar_a
    arb7_qsel0_r_a <= cpx_arbr7_arb_qsel0_a
    arb7_qsel1_r_a <= cpx_arbr7_arb_qsel1_a
    arb7_shift_r_a <= cpx_arbr7_arb_shift_a
    cpx_arbr7_src0_arb_req_q <= sctag0_cpx_req_rq[7]
    cpx_arbr7_src1_arb_req_q <= sctag1_cpx_req_rq[7]
    cpx_arbr7_src2_arb_req_q <= sctag2_cpx_req_rq[7]
    cpx_arbr7_src3_arb_req_q <= sctag3_cpx_req_rq[7]
    cpx_arbr7_src4_arb_req_q <= sctag4_cpx_req_rq[7]
    cpx_arbr7_src5_arb_req_q <= sctag5_cpx_req_rq[7]
    cpx_arbr7_src6_arb_req_q <= sctag6_cpx_req_rq[7]
    cpx_arbr7_src7_arb_req_q <= sctag7_cpx_req_rq[7]
    cpx_arbr7_src8_arb_atom_q <= lit(0, width: 1)
    cpx_arbr7_src8_arb_req_q <= io_cpx_req_rq[7]
    cpx_arbr7_stall_q_d1 <= lit(0, width: 1)
    cpx_sctag0_grant_a <= cat(
      cpx_arbl7_arb_src0_grant_a, cpx_arbl6_arb_src0_grant_a, cpx_arbl5_arb_src0_grant_a,
      cpx_arbl4_arb_src0_grant_a, cpx_arbl3_arb_src0_grant_a, cpx_arbl2_arb_src0_grant_a,
      cpx_arbl1_arb_src0_grant_a, cpx_arbl0_arb_src0_grant_a
    )
    cpx_sctag1_grant_a <= cat(
      cpx_arbl7_arb_src1_grant_a, cpx_arbl6_arb_src1_grant_a, cpx_arbl5_arb_src1_grant_a,
      cpx_arbl4_arb_src1_grant_a, cpx_arbl3_arb_src1_grant_a, cpx_arbl2_arb_src1_grant_a,
      cpx_arbl1_arb_src1_grant_a, cpx_arbl0_arb_src1_grant_a
    )
    cpx_sctag2_grant_a <= cat(
      cpx_arbl7_arb_src2_grant_a, cpx_arbl6_arb_src2_grant_a, cpx_arbl5_arb_src2_grant_a,
      cpx_arbl4_arb_src2_grant_a, cpx_arbl3_arb_src2_grant_a, cpx_arbl2_arb_src2_grant_a,
      cpx_arbl1_arb_src2_grant_a, cpx_arbl0_arb_src2_grant_a
    )
    cpx_sctag3_grant_a <= cat(
      cpx_arbl7_arb_src3_grant_a, cpx_arbl6_arb_src3_grant_a, cpx_arbl5_arb_src3_grant_a,
      cpx_arbl4_arb_src3_grant_a, cpx_arbl3_arb_src3_grant_a, cpx_arbl2_arb_src3_grant_a,
      cpx_arbl1_arb_src3_grant_a, cpx_arbl0_arb_src3_grant_a
    )
    cpx_sctag4_grant_a_unused <= cat(
      cpx_arbl7_arb_src4_grant_a, cpx_arbl6_arb_src4_grant_a, cpx_arbl5_arb_src4_grant_a,
      cpx_arbl4_arb_src4_grant_a, cpx_arbl3_arb_src4_grant_a, cpx_arbl2_arb_src4_grant_a,
      cpx_arbl1_arb_src4_grant_a, cpx_arbl0_arb_src4_grant_a
    )
    cpx_sctag5_grant_a_unused <= cat(
      cpx_arbl7_arb_src5_grant_a, cpx_arbl6_arb_src5_grant_a, cpx_arbl5_arb_src5_grant_a,
      cpx_arbl4_arb_src5_grant_a, cpx_arbl3_arb_src5_grant_a, cpx_arbl2_arb_src5_grant_a,
      cpx_arbl1_arb_src5_grant_a, cpx_arbl0_arb_src5_grant_a
    )
    cpx_sctag6_grant_a_unused <= cat(
      cpx_arbl7_arb_src6_grant_a, cpx_arbl6_arb_src6_grant_a, cpx_arbl5_arb_src6_grant_a,
      cpx_arbl4_arb_src6_grant_a, cpx_arbl3_arb_src6_grant_a, cpx_arbl2_arb_src6_grant_a,
      cpx_arbl1_arb_src6_grant_a, cpx_arbl0_arb_src6_grant_a
    )
    cpx_sctag7_grant_a_unused <= cat(
      cpx_arbl7_arb_src7_grant_a, cpx_arbl6_arb_src7_grant_a, cpx_arbl5_arb_src7_grant_a,
      cpx_arbl4_arb_src7_grant_a, cpx_arbl3_arb_src7_grant_a, cpx_arbl2_arb_src7_grant_a,
      cpx_arbl1_arb_src7_grant_a, cpx_arbl0_arb_src7_grant_a
    )
    cpx_io_grant_a <= cat(
      cpx_arbl7_arb_src8_grant_a, cpx_arbl6_arb_src8_grant_a, cpx_arbl5_arb_src8_grant_a,
      cpx_arbl4_arb_src8_grant_a, cpx_arbl3_arb_src8_grant_a, cpx_arbl2_arb_src8_grant_a,
      cpx_arbl1_arb_src8_grant_a, cpx_arbl0_arb_src8_grant_a
    )
    ccx_dest_atom_a_l_unused <= cat(
      cpx_arbl7_ccx_dest_atom_a, cpx_arbl6_ccx_dest_atom_a, cpx_arbl5_ccx_dest_atom_a,
      cpx_arbl4_ccx_dest_atom_a, cpx_arbl3_ccx_dest_atom_a, cpx_arbl2_ccx_dest_atom_a,
      cpx_arbl1_ccx_dest_atom_a, cpx_arbl0_ccx_dest_atom_a
    )
    ccx_dest_data_rdy_a_l_unused <= cat(
      cpx_arbl7_ccx_dest_data_rdy_a, cpx_arbl6_ccx_dest_data_rdy_a, cpx_arbl5_ccx_dest_data_rdy_a,
      cpx_arbl4_ccx_dest_data_rdy_a, cpx_arbl3_ccx_dest_data_rdy_a, cpx_arbl2_ccx_dest_data_rdy_a,
      cpx_arbl1_ccx_dest_data_rdy_a, cpx_arbl0_ccx_dest_data_rdy_a
    )
    cpx_sctag0_grant_a_unused <= cat(
      cpx_arbr7_arb_src0_grant_a, cpx_arbr6_arb_src0_grant_a, cpx_arbr5_arb_src0_grant_a,
      cpx_arbr4_arb_src0_grant_a, cpx_arbr3_arb_src0_grant_a, cpx_arbr2_arb_src0_grant_a,
      cpx_arbr1_arb_src0_grant_a, cpx_arbr0_arb_src0_grant_a
    )
    cpx_sctag1_grant_a_unused <= cat(
      cpx_arbr7_arb_src1_grant_a, cpx_arbr6_arb_src1_grant_a, cpx_arbr5_arb_src1_grant_a,
      cpx_arbr4_arb_src1_grant_a, cpx_arbr3_arb_src1_grant_a, cpx_arbr2_arb_src1_grant_a,
      cpx_arbr1_arb_src1_grant_a, cpx_arbr0_arb_src1_grant_a
    )
    cpx_sctag2_grant_a_unused <= cat(
      cpx_arbr7_arb_src2_grant_a, cpx_arbr6_arb_src2_grant_a, cpx_arbr5_arb_src2_grant_a,
      cpx_arbr4_arb_src2_grant_a, cpx_arbr3_arb_src2_grant_a, cpx_arbr2_arb_src2_grant_a,
      cpx_arbr1_arb_src2_grant_a, cpx_arbr0_arb_src2_grant_a
    )
    cpx_sctag3_grant_a_unused <= cat(
      cpx_arbr7_arb_src3_grant_a, cpx_arbr6_arb_src3_grant_a, cpx_arbr5_arb_src3_grant_a,
      cpx_arbr4_arb_src3_grant_a, cpx_arbr3_arb_src3_grant_a, cpx_arbr2_arb_src3_grant_a,
      cpx_arbr1_arb_src3_grant_a, cpx_arbr0_arb_src3_grant_a
    )
    cpx_sctag4_grant_a <= cat(
      cpx_arbr7_arb_src4_grant_a, cpx_arbr6_arb_src4_grant_a, cpx_arbr5_arb_src4_grant_a,
      cpx_arbr4_arb_src4_grant_a, cpx_arbr3_arb_src4_grant_a, cpx_arbr2_arb_src4_grant_a,
      cpx_arbr1_arb_src4_grant_a, cpx_arbr0_arb_src4_grant_a
    )
    cpx_sctag5_grant_a <= cat(
      cpx_arbr7_arb_src5_grant_a, cpx_arbr6_arb_src5_grant_a, cpx_arbr5_arb_src5_grant_a,
      cpx_arbr4_arb_src5_grant_a, cpx_arbr3_arb_src5_grant_a, cpx_arbr2_arb_src5_grant_a,
      cpx_arbr1_arb_src5_grant_a, cpx_arbr0_arb_src5_grant_a
    )
    cpx_sctag6_grant_a <= cat(
      cpx_arbr7_arb_src6_grant_a, cpx_arbr6_arb_src6_grant_a, cpx_arbr5_arb_src6_grant_a,
      cpx_arbr4_arb_src6_grant_a, cpx_arbr3_arb_src6_grant_a, cpx_arbr2_arb_src6_grant_a,
      cpx_arbr1_arb_src6_grant_a, cpx_arbr0_arb_src6_grant_a
    )
    cpx_sctag7_grant_a <= cat(
      cpx_arbr7_arb_src7_grant_a, cpx_arbr6_arb_src7_grant_a, cpx_arbr5_arb_src7_grant_a,
      cpx_arbr4_arb_src7_grant_a, cpx_arbr3_arb_src7_grant_a, cpx_arbr2_arb_src7_grant_a,
      cpx_arbr1_arb_src7_grant_a, cpx_arbr0_arb_src7_grant_a
    )
    cpx_sctag8_grant_a_unused <= cat(
      cpx_arbr7_arb_src8_grant_a, cpx_arbr6_arb_src8_grant_a, cpx_arbr5_arb_src8_grant_a,
      cpx_arbr4_arb_src8_grant_a, cpx_arbr3_arb_src8_grant_a, cpx_arbr2_arb_src8_grant_a,
      cpx_arbr1_arb_src8_grant_a, cpx_arbr0_arb_src8_grant_a
    )
    ccx_dest_atom_a_r_unused <= cat(
      cpx_arbr7_ccx_dest_atom_a, cpx_arbr6_ccx_dest_atom_a, cpx_arbr5_ccx_dest_atom_a,
      cpx_arbr4_ccx_dest_atom_a, cpx_arbr3_ccx_dest_atom_a, cpx_arbr2_ccx_dest_atom_a,
      cpx_arbr1_ccx_dest_atom_a, cpx_arbr0_ccx_dest_atom_a
    )
    ccx_dest_data_rdy_a_r_unused <= cat(
      cpx_arbr7_ccx_dest_data_rdy_a, cpx_arbr6_ccx_dest_data_rdy_a, cpx_arbr5_ccx_dest_data_rdy_a,
      cpx_arbr4_ccx_dest_data_rdy_a, cpx_arbr3_ccx_dest_data_rdy_a, cpx_arbr2_ccx_dest_data_rdy_a,
      cpx_arbr1_ccx_dest_data_rdy_a, cpx_arbr0_ccx_dest_data_rdy_a
    )
  end
end
