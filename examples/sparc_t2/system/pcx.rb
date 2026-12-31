# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: pcx.v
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

# design/sys/iop/ccx/rtl/pcx.v:3026 (fixed configuration)
class Pcx < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx"
  end

  output :pcx_fpio_data_px2, width: 130
  output :pcx_fpio_data_rdy_px1
  output :pcx_sctag0_atm_px1
  output :pcx_sctag0_data_px2, width: 130
  output :pcx_sctag0_data_rdy_px1
  output :pcx_sctag1_atm_px1
  output :pcx_sctag1_data_px2, width: 130
  output :pcx_sctag1_data_rdy_px1
  output :pcx_sctag2_atm_px1
  output :pcx_sctag2_data_px2, width: 130
  output :pcx_sctag2_data_rdy_px1
  output :pcx_sctag3_atm_px1
  output :pcx_sctag3_data_px2, width: 130
  output :pcx_sctag3_data_rdy_px1
  output :pcx_sctag4_atm_px1
  output :pcx_sctag4_data_px2, width: 130
  output :pcx_sctag4_data_rdy_px1
  output :pcx_sctag5_atm_px1
  output :pcx_sctag5_data_px2, width: 130
  output :pcx_sctag5_data_rdy_px1
  output :pcx_sctag6_atm_px1
  output :pcx_sctag6_data_px2, width: 130
  output :pcx_sctag6_data_rdy_px1
  output :pcx_sctag7_atm_px1
  output :pcx_sctag7_data_px2, width: 130
  output :pcx_sctag7_data_rdy_px1
  output :pcx_spc0_grant_px, width: 9
  output :pcx_spc1_grant_px, width: 9
  output :pcx_spc2_grant_px, width: 9
  output :pcx_spc3_grant_px, width: 9
  output :pcx_spc4_grant_px, width: 9
  output :pcx_spc5_grant_px, width: 9
  output :pcx_spc6_grant_px, width: 9
  output :pcx_spc7_grant_px, width: 9
  input :io_pcx_stall_pq
  input :sctag0_pcx_stall_pq
  input :sctag1_pcx_stall_pq
  input :sctag2_pcx_stall_pq
  input :sctag3_pcx_stall_pq
  input :sctag4_pcx_stall_pq
  input :sctag5_pcx_stall_pq
  input :sctag6_pcx_stall_pq
  input :sctag7_pcx_stall_pq
  input :spc0_pcx_data_pa, width: 130
  input :spc0_pcx_req_pq, width: 9
  input :spc0_pcx_atm_pq, width: 9
  input :spc1_pcx_data_pa, width: 130
  input :spc1_pcx_req_pq, width: 9
  input :spc1_pcx_atm_pq, width: 9
  input :spc2_pcx_data_pa, width: 130
  input :spc2_pcx_req_pq, width: 9
  input :spc2_pcx_atm_pq, width: 9
  input :spc3_pcx_data_pa, width: 130
  input :spc3_pcx_req_pq, width: 9
  input :spc3_pcx_atm_pq, width: 9
  input :spc4_pcx_data_pa, width: 130
  input :spc4_pcx_req_pq, width: 9
  input :spc4_pcx_atm_pq, width: 9
  input :spc5_pcx_data_pa, width: 130
  input :spc5_pcx_req_pq, width: 9
  input :spc5_pcx_atm_pq, width: 9
  input :spc6_pcx_data_pa, width: 130
  input :spc6_pcx_req_pq, width: 9
  input :spc6_pcx_atm_pq, width: 9
  input :spc7_pcx_data_pa, width: 130
  input :spc7_pcx_req_pq, width: 9
  input :spc7_pcx_atm_pq, width: 9
  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :ccx_aclk
  input :ccx_bclk
  output :scan_out

  wire :pcx_fpio_data_px2_0, width: 130
  wire :pcx_sctag1_data_rdy_px1_0
  wire :pcx_sctag1_atm_px1_0
  wire :pcx_sctag3_data_rdy_px1_0
  wire :pcx_sctag3_atm_px1_0
  wire :pcx_sctag5_data_rdy_px1_0
  wire :pcx_sctag5_atm_px1_0
  wire :pcx_sctag7_data_rdy_px1_0
  wire :pcx_sctag7_atm_px1_0
  wire :pcx_spc0_grant_a, width: 9
  wire :pcx_spc0_grant_a_0, width: 9
  wire :pcx_spc1_grant_a, width: 9
  wire :pcx_spc1_grant_a_0, width: 9
  wire :pcx_spc2_grant_a, width: 9
  wire :pcx_spc2_grant_a_0, width: 9
  wire :pcx_spc3_grant_a, width: 9
  wire :pcx_spc3_grant_a_0, width: 9
  wire :pcx_spc4_grant_a, width: 9
  wire :pcx_spc4_grant_a_0, width: 9
  wire :pcx_spc5_grant_a, width: 9
  wire :pcx_spc5_grant_a_0, width: 9
  wire :pcx_spc6_grant_a, width: 9
  wire :pcx_spc6_grant_a_0, width: 9
  wire :pcx_spc7_grant_a, width: 9
  wire :pcx_spc7_grant_a_0, width: 9
  wire :io_pcx_stall_pq_buf
  wire :fpio_atm1_unused
  wire :fpio_atm2_unused
  wire :rdy8_1_unused
  wire :io_pcx_stall_pq_d1
  wire :grant8_unused, width: 9
  wire :tcu_scan_en_bfg_8_unused
  wire :tcu_pce_ov_bfg_8_unused
  wire :ccx_aclk_bfg_8_unused
  wire :ccx_bclk_bfg_8_unused
  wire :pcx_fpio_data_rdy_a
  wire :bfg8_scanin
  wire :bfg8_scanout
  wire :tcu_scan_en_bfd_lt
  wire :tcu_pce_ov_bfd_lt
  wire :ccx_aclk_bfd_lt
  wire :ccx_bclk_bfd_lt
  wire :sctag0_pcx_stall_pq_buf
  wire :sctag0_pcx_stall_pq_d1
  wire :tcu_scan_en_bfg_0_unused
  wire :tcu_pce_ov_bfg_0_unused
  wire :ccx_aclk_bfg_0_unused
  wire :ccx_bclk_bfg_0_unused
  wire :pcx_sctag0_atm_a
  wire :pcx_sctag1_atm_a
  wire :pcx_sctag0_data_rdy_a
  wire :pcx_sctag1_data_rdy_a
  wire :bfg0_scanin
  wire :bfg0_scanout
  wire :sctag1_pcx_stall_pq_buf
  wire :atm10_unused
  wire :atm11_unused
  wire :rdy10_unused
  wire :rdy11_unused
  wire :sctag1_pcx_stall_pq_d1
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
  wire :sctag2_pcx_stall_pq_buf
  wire :sctag2_pcx_stall_pq_d1
  wire :tcu_scan_en_bfg_2_unused
  wire :tcu_pce_ov_bfg_2_unused
  wire :ccx_aclk_bfg_2_unused
  wire :ccx_bclk_bfg_2_unused
  wire :pcx_sctag2_atm_a
  wire :pcx_sctag3_atm_a
  wire :pcx_sctag2_data_rdy_a
  wire :pcx_sctag3_data_rdy_a
  wire :bfg2_scanin
  wire :bfg2_scanout
  wire :tcu_scan_en_bfd_lb
  wire :tcu_pce_ov_bfd_lb
  wire :ccx_aclk_bfd_lb
  wire :ccx_bclk_bfd_lb
  wire :sctag3_pcx_stall_pq_buf
  wire :atm30_unused
  wire :atm31_unused
  wire :rdy30_unused
  wire :rdy31_unused
  wire :sctag3_pcx_stall_pq_d1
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
  wire :sctag4_pcx_stall_pq_buf
  wire :sctag4_pcx_stall_pq_d1
  wire :tcu_scan_en_bfg_4_unused
  wire :tcu_pce_ov_bfg_4_unused
  wire :ccx_aclk_bfg_4_unused
  wire :ccx_bclk_bfg_4_unused
  wire :pcx_sctag4_atm_a
  wire :pcx_sctag5_atm_a
  wire :pcx_sctag4_data_rdy_a
  wire :pcx_sctag5_data_rdy_a
  wire :bfg4_scanin
  wire :bfg4_scanout
  wire :tcu_scan_en_bfd_rt
  wire :tcu_pce_ov_bfd_rt
  wire :ccx_aclk_bfd_rt
  wire :ccx_bclk_bfd_rt
  wire :sctag5_pcx_stall_pq_buf
  wire :atm50_unused
  wire :atm51_unused
  wire :rdy50_unused
  wire :rdy51_unused
  wire :sctag5_pcx_stall_pq_d1
  wire :tcu_scan_en_bfg_5_unused
  wire :tcu_pce_ov_bfg_5_unused
  wire :ccx_aclk_bfg_5_unused
  wire :ccx_bclk_bfg_5_unused
  wire :bfg5_scanin
  wire :bfg5_scanout
  wire :sctag6_pcx_stall_pq_buf
  wire :sctag6_pcx_stall_pq_d1
  wire :tcu_scan_en_bfg_6_unused
  wire :tcu_pce_ov_bfg_6_unused
  wire :ccx_aclk_bfg_6_unused
  wire :ccx_bclk_bfg_6_unused
  wire :pcx_sctag6_atm_a
  wire :pcx_sctag7_atm_a
  wire :pcx_sctag6_data_rdy_a
  wire :pcx_sctag7_data_rdy_a
  wire :bfg6_scanin
  wire :bfg6_scanout
  wire :tcu_scan_en_bfd_rb
  wire :tcu_pce_ov_bfd_rb
  wire :ccx_aclk_bfd_rb
  wire :ccx_bclk_bfd_rb
  wire :sctag7_pcx_stall_pq_buf
  wire :atm70_unused
  wire :atm71_unused
  wire :rdy70_unused
  wire :rdy71_unused
  wire :sctag7_pcx_stall_pq_d1
  wire :tcu_scan_en_bfg_7_unused
  wire :tcu_pce_ov_bfg_7_unused
  wire :ccx_aclk_bfg_7_unused
  wire :ccx_bclk_bfg_7_unused
  wire :bfg7_scanin
  wire :bfg7_scanout
  wire :spc0_pcx_req_pq_l_0, width: 9
  wire :spc0_pcx_atm_pq_l_0, width: 9
  wire :spc0_pcx_req_pq_r_0, width: 9
  wire :spc0_pcx_atm_pq_r_0, width: 9
  wire :spc1_pcx_req_pq_l_0, width: 9
  wire :spc1_pcx_atm_pq_l_0, width: 9
  wire :spc1_pcx_req_pq_r_0, width: 9
  wire :spc1_pcx_atm_pq_r_0, width: 9
  wire :spc2_pcx_req_pq_l_0, width: 9
  wire :spc2_pcx_atm_pq_l_0, width: 9
  wire :spc2_pcx_req_pq_r_0, width: 9
  wire :spc2_pcx_atm_pq_r_0, width: 9
  wire :spc3_pcx_req_pq_l_0, width: 9
  wire :spc3_pcx_atm_pq_l_0, width: 9
  wire :spc3_pcx_req_pq_r_0, width: 9
  wire :spc3_pcx_atm_pq_r_0, width: 9
  wire :spc4_pcx_req_pq_l_0, width: 9
  wire :spc4_pcx_atm_pq_l_0, width: 9
  wire :spc4_pcx_req_pq_r_0, width: 9
  wire :spc4_pcx_atm_pq_r_0, width: 9
  wire :spc5_pcx_req_pq_l_0, width: 9
  wire :spc5_pcx_atm_pq_l_0, width: 9
  wire :spc5_pcx_req_pq_r_0, width: 9
  wire :spc5_pcx_atm_pq_r_0, width: 9
  wire :spc6_pcx_req_pq_l_0, width: 9
  wire :spc6_pcx_atm_pq_l_0, width: 9
  wire :spc6_pcx_req_pq_r_0, width: 9
  wire :spc6_pcx_atm_pq_r_0, width: 9
  wire :spc7_pcx_req_pq_l_0, width: 9
  wire :spc7_pcx_atm_pq_l_0, width: 9
  wire :spc7_pcx_req_pq_r_0, width: 9
  wire :spc7_pcx_atm_pq_r_0, width: 9
  wire :spc0_pcx_data_a, width: 130
  wire :spc1_pcx_data_a, width: 130
  wire :spc2_pcx_data_a, width: 130
  wire :spc3_pcx_data_a, width: 130
  wire :spc4_pcx_data_a, width: 130
  wire :spc5_pcx_data_a, width: 130
  wire :spc6_pcx_data_a, width: 130
  wire :spc7_pcx_data_a, width: 130
  wire :ccx_aclk_dpa_t
  wire :ccx_bclk_dpa_t
  wire :tcu_pce_ov_dpa_t
  wire :tcu_scan_en_dpa_t
  wire :ccx_aclk_dpa_b
  wire :ccx_bclk_dpa_b
  wire :tcu_pce_ov_dpa_b
  wire :tcu_scan_en_dpa_b
  wire :pcx_fpio_data_x_l, width: 130
  wire :pcx_scache0_data_x_l, width: 130
  wire :pcx_scache1_data_x_l, width: 130
  wire :pcx_scache2_data_x_l, width: 130
  wire :pcx_scache3_data_x_l, width: 130
  wire :pcx_scache4_data_x_l, width: 130
  wire :pcx_scache5_data_x_l, width: 130
  wire :pcx_scache6_data_x_l, width: 130
  wire :pcx_scache7_data_x_l, width: 130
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
  wire :arb8_grant_l_a, width: 9
  wire :arb8_q0_holdbar_l_a, width: 9
  wire :arb8_qsel0_l_a, width: 9
  wire :arb8_qsel1_l_a, width: 9
  wire :arb8_shift_l_a, width: 9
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
  wire :arb8_grant_r_a, width: 9
  wire :arb8_q0_holdbar_r_a, width: 9
  wire :arb8_qsel0_r_a, width: 9
  wire :arb8_qsel1_r_a, width: 9
  wire :arb8_shift_r_a, width: 9
  wire :pcx_dpa_scanin
  wire :pcx_dpa_scanout
  wire :bfd_io_scanin
  wire :bfd_io_scanout
  wire :tcu_scan_en_bfd_0
  wire :tcu_pce_ov_bfd_0
  wire :ccx_aclk_bfd_0
  wire :ccx_bclk_bfd_0
  wire :pcx_sctag0_data_px2_prebuf, width: 130
  wire :bfd0_scanin
  wire :bfd0_scanout
  wire :tcu_scan_en_bfd_1
  wire :tcu_pce_ov_bfd_1
  wire :ccx_aclk_bfd_1
  wire :ccx_bclk_bfd_1
  wire :pcx_sctag1_data_px2_prebuf, width: 130
  wire :bfd1_scanin
  wire :bfd1_scanout
  wire :pcx_sctag2_data_px2_prebuf, width: 130
  wire :bfd2_scanin
  wire :bfd2_scanout
  wire :tcu_scan_en_bfd_3
  wire :tcu_pce_ov_bfd_3
  wire :ccx_aclk_bfd_3
  wire :ccx_bclk_bfd_3
  wire :pcx_sctag3_data_px2_prebuf, width: 130
  wire :bfd3_scanin
  wire :bfd3_scanout
  wire :pcx_sctag4_data_px2_prebuf, width: 130
  wire :bfd4_scanin
  wire :bfd4_scanout
  wire :tcu_scan_en_bfd_5
  wire :tcu_pce_ov_bfd_5
  wire :ccx_aclk_bfd_5
  wire :ccx_bclk_bfd_5
  wire :pcx_sctag5_data_px2_prebuf, width: 130
  wire :bfd5_scanin
  wire :bfd5_scanout
  wire :pcx_sctag6_data_px2_prebuf, width: 130
  wire :bfd6_scanin
  wire :bfd6_scanout
  wire :tcu_scan_en_bfd_7
  wire :tcu_pce_ov_bfd_7
  wire :ccx_aclk_bfd_7
  wire :ccx_bclk_bfd_7
  wire :pcx_sctag7_data_px2_prebuf, width: 130
  wire :bfd7_scanin
  wire :bfd7_scanout
  wire :arb_grant_l_unused, width: 9
  wire :arb_q0_hold_l_unused, width: 9
  wire :arb_qsel0_l_unused, width: 9
  wire :arb_qsel1_l_unused, width: 9
  wire :arb_shift_l_unused, width: 9
  wire :arb_grant_r_unused, width: 9
  wire :arb_q0_hold_r_unused, width: 9
  wire :arb_qsel0_r_unused, width: 9
  wire :arb_qsel1_r_unused, width: 9
  wire :arb_shift_r_unused, width: 9
  wire :sctag0_pcx_stall_lq_d1
  wire :spc0_pcx_req_lq, width: 9
  wire :spc0_pcx_atm_lq, width: 9
  wire :sctag1_pcx_stall_lq_d1
  wire :spc1_pcx_req_lq, width: 9
  wire :spc1_pcx_atm_lq, width: 9
  wire :io_pcx_stall_lq_d1
  wire :sctag2_pcx_stall_lq_d1
  wire :spc2_pcx_req_lq, width: 9
  wire :spc2_pcx_atm_lq, width: 9
  wire :sctag3_pcx_stall_lq_d1
  wire :spc3_pcx_req_lq, width: 9
  wire :spc3_pcx_atm_lq, width: 9
  wire :sctag4_pcx_stall_lq_d1
  wire :spc4_pcx_req_lq, width: 9
  wire :spc4_pcx_atm_lq, width: 9
  wire :sctag5_pcx_stall_lq_d1
  wire :spc5_pcx_req_lq, width: 9
  wire :spc5_pcx_atm_lq, width: 9
  wire :sctag6_pcx_stall_lq_d1
  wire :spc6_pcx_req_lq, width: 9
  wire :spc6_pcx_atm_lq, width: 9
  wire :sctag7_pcx_stall_lq_d1
  wire :spc7_pcx_req_lq, width: 9
  wire :spc7_pcx_atm_lq, width: 9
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
  wire :pcx_spc4_grant_a_unused, width: 9
  wire :pcx_spc5_grant_a_unused, width: 9
  wire :pcx_spc6_grant_a_unused, width: 9
  wire :pcx_spc7_grant_a_unused, width: 9
  wire :arb0_src8_grant_l_unused
  wire :pcx_arbl0_scanin
  wire :pcx_arbl0_scanout
  wire :arb1_src8_grant_l_unused
  wire :pcx_arbl1_scanin
  wire :pcx_arbl1_scanout
  wire :arb2_src8_grant_l_unused
  wire :pcx_arbl2_scanin
  wire :pcx_arbl2_scanout
  wire :arb3_src8_grant_l_unused
  wire :pcx_arbl3_scanin
  wire :pcx_arbl3_scanout
  wire :arb4_src8_grant_l_unused
  wire :pcx_sctag4_atm_a_unused
  wire :pcx_sctag4_data_rdy_a_unused
  wire :pcx_arbl4_scanin
  wire :pcx_arbl4_scanout
  wire :arb5_src8_grant_l_unused
  wire :pcx_sctag5_atm_a_unused
  wire :pcx_sctag5_data_rdy_a_unused
  wire :pcx_arbl5_scanin
  wire :pcx_arbl5_scanout
  wire :arb6_src8_grant_l_unused
  wire :pcx_sctag6_atm_a_unused
  wire :pcx_sctag6_data_rdy_a_unused
  wire :pcx_arbl6_scanin
  wire :pcx_arbl6_scanout
  wire :arb7_src8_grant_l_unused
  wire :pcx_sctag7_atm_a_unused
  wire :pcx_sctag7_data_rdy_a_unused
  wire :pcx_arbl7_scanin
  wire :pcx_arbl7_scanout
  wire :arb8_src8_grant_l_unused
  wire :arb8_dest_atom_l_unused
  wire :pcx_arbl8_scanin
  wire :pcx_arbl8_scanout
  wire :sctag0_pcx_stall_rq_d1
  wire :spc0_pcx_req_rq, width: 9
  wire :spc0_pcx_atm_rq, width: 9
  wire :sctag1_pcx_stall_rq_d1
  wire :spc1_pcx_req_rq, width: 9
  wire :spc1_pcx_atm_rq, width: 9
  wire :io_pcx_stall_rq_d1
  wire :sctag2_pcx_stall_rq_d1
  wire :spc2_pcx_req_rq, width: 9
  wire :spc2_pcx_atm_rq, width: 9
  wire :sctag3_pcx_stall_rq_d1
  wire :spc3_pcx_req_rq, width: 9
  wire :spc3_pcx_atm_rq, width: 9
  wire :sctag4_pcx_stall_rq_d1
  wire :spc4_pcx_req_rq, width: 9
  wire :spc4_pcx_atm_rq, width: 9
  wire :sctag5_pcx_stall_rq_d1
  wire :spc5_pcx_req_rq, width: 9
  wire :spc5_pcx_atm_rq, width: 9
  wire :sctag6_pcx_stall_rq_d1
  wire :spc6_pcx_req_rq, width: 9
  wire :spc6_pcx_atm_rq, width: 9
  wire :sctag7_pcx_stall_rq_d1
  wire :spc7_pcx_req_rq, width: 9
  wire :spc7_pcx_atm_rq, width: 9
  wire :pcx_spc0_grant_a_unused, width: 9
  wire :pcx_spc1_grant_a_unused, width: 9
  wire :pcx_spc2_grant_a_unused, width: 9
  wire :pcx_spc3_grant_a_unused, width: 9
  wire :arb0_src8_grant_r_unused
  wire :pcx_sctag0_atm_a_unused
  wire :pcx_sctag0_data_rdy_a_unused
  wire :pcx_arbr0_scanin
  wire :pcx_arbr0_scanout
  wire :arb1_src8_grant_r_unused
  wire :pcx_sctag1_atm_a_unused
  wire :pcx_sctag1_data_rdy_a_unused
  wire :pcx_arbr1_scanin
  wire :pcx_arbr1_scanout
  wire :arb2_src8_grant_r_unused
  wire :pcx_sctag2_atm_a_unused
  wire :pcx_sctag2_data_rdy_a_unused
  wire :pcx_arbr2_scanin
  wire :pcx_arbr2_scanout
  wire :arb3_src8_grant_r_unused
  wire :pcx_sctag3_atm_a_unused
  wire :pcx_sctag3_data_rdy_a_unused
  wire :pcx_arbr3_scanin
  wire :pcx_arbr3_scanout
  wire :arb4_src8_grant_r_unused
  wire :pcx_arbr4_scanin
  wire :pcx_arbr4_scanout
  wire :arb5_src8_grant_r_unused
  wire :pcx_arbr5_scanin
  wire :pcx_arbr5_scanout
  wire :arb6_src8_grant_r_unused
  wire :pcx_arbr6_scanin
  wire :pcx_arbr6_scanout
  wire :arb7_src8_grant_r_unused
  wire :pcx_arbr7_scanin
  wire :pcx_arbr7_scanout
  wire :arb8_src8_grant_r_unused
  wire :arb8_dest_atom_r_unused
  wire :pcx_fpio_data_rdy_a_unused
  wire :pcx_arbr8_scanin
  wire :pcx_arbr8_scanout
  wire :i_bufd_io_dout, width: 130
  wire :i_bufd_sct1_1_din, width: 2
  wire :i_bufd_sct1_1_dout, width: 2
  wire :i_bufd_sct3_1_din, width: 2
  wire :i_bufd_sct3_1_dout, width: 2
  wire :i_bufd_sct5_1_din, width: 2
  wire :i_bufd_sct5_1_dout, width: 2
  wire :i_bufd_sct7_1_din, width: 2
  wire :i_bufd_sct7_1_dout, width: 2
  wire :i_bufg_spc0_dout, width: 9
  wire :i_bufg_spc1_dout, width: 9
  wire :i_bufg_spc2_dout, width: 9
  wire :i_bufg_spc3_dout, width: 9
  wire :i_bufg_spc4_dout, width: 9
  wire :i_bufg_spc5_dout, width: 9
  wire :i_bufg_spc6_dout, width: 9
  wire :i_bufg_spc7_dout, width: 9
  wire :bfg8_pcx_spc_grant_px, width: 14
  wire :bfg8_pcx_spc_grant_pa, width: 14
  wire :bfg0_pcx_spc_grant_px, width: 14
  wire :bfg0_pcx_spc_grant_pa, width: 14
  wire :bfg1_pcx_spc_grant_px, width: 14
  wire :bfg1_pcx_spc_grant_pa, width: 14
  wire :bfg2_pcx_spc_grant_px, width: 14
  wire :bfg2_pcx_spc_grant_pa, width: 14
  wire :bfg3_pcx_spc_grant_px, width: 14
  wire :bfg3_pcx_spc_grant_pa, width: 14
  wire :bfg4_pcx_spc_grant_px, width: 14
  wire :bfg4_pcx_spc_grant_pa, width: 14
  wire :bfg5_pcx_spc_grant_px, width: 14
  wire :bfg5_pcx_spc_grant_pa, width: 14
  wire :bfg6_pcx_spc_grant_px, width: 14
  wire :bfg6_pcx_spc_grant_pa, width: 14
  wire :bfg7_pcx_spc_grant_px, width: 14
  wire :bfg7_pcx_spc_grant_pa, width: 14
  wire :i_bufq_spc0_l_din, width: 18
  wire :i_bufq_spc0_l_dout, width: 18
  wire :i_bufq_spc0_r_din, width: 18
  wire :i_bufq_spc0_r_dout, width: 18
  wire :i_bufq_spc1_l_din, width: 18
  wire :i_bufq_spc1_l_dout, width: 18
  wire :i_bufq_spc1_r_din, width: 18
  wire :i_bufq_spc1_r_dout, width: 18
  wire :i_bufq_spc2_l_din, width: 18
  wire :i_bufq_spc2_l_dout, width: 18
  wire :i_bufq_spc2_r_din, width: 18
  wire :i_bufq_spc2_r_dout, width: 18
  wire :i_bufq_spc3_l_din, width: 18
  wire :i_bufq_spc3_l_dout, width: 18
  wire :i_bufq_spc3_r_din, width: 18
  wire :i_bufq_spc3_r_dout, width: 18
  wire :i_bufq_spc4_l_din, width: 18
  wire :i_bufq_spc4_l_dout, width: 18
  wire :i_bufq_spc4_r_din, width: 18
  wire :i_bufq_spc4_r_dout, width: 18
  wire :i_bufq_spc5_l_din, width: 18
  wire :i_bufq_spc5_l_dout, width: 18
  wire :i_bufq_spc5_r_din, width: 18
  wire :i_bufq_spc5_r_dout, width: 18
  wire :i_bufq_spc6_l_din, width: 18
  wire :i_bufq_spc6_l_dout, width: 18
  wire :i_bufq_spc6_r_din, width: 18
  wire :i_bufq_spc6_r_dout, width: 18
  wire :i_bufq_spc7_l_din, width: 18
  wire :i_bufq_spc7_l_dout, width: 18
  wire :i_bufq_spc7_r_din, width: 18
  wire :i_bufq_spc7_r_dout, width: 18
  wire :i_bufd_spc0_1_dout, width: 130
  wire :i_bufd_spc1_1_dout, width: 130
  wire :i_bufd_spc2_1_dout, width: 130
  wire :i_bufd_spc3_1_dout, width: 130
  wire :i_bufd_spc4_1_dout, width: 130
  wire :i_bufd_spc5_1_dout, width: 130
  wire :i_bufd_spc6_1_dout, width: 130
  wire :i_bufd_spc7_1_dout, width: 130
  wire :buf_hfn_dpa_t_din, width: 4
  wire :buf_hfn_dpa_t_dout, width: 4
  wire :buf_hfn_bfd_t_din, width: 4
  wire :buf_hfn_bfd_t_dout, width: 4
  wire :buf_hfn_dpa_b_din, width: 4
  wire :buf_hfn_dpa_b_dout, width: 4
  wire :buf_hfn_bfd_b_din, width: 4
  wire :buf_hfn_bfd_b_dout, width: 4
  wire :pcx_dpa_pcx_io_data_x_, width: 130
  wire :pcx_dpa_pcx_scache0_data_x_, width: 130
  wire :pcx_dpa_pcx_scache1_data_x_, width: 130
  wire :pcx_dpa_pcx_scache2_data_x_, width: 130
  wire :pcx_dpa_pcx_scache3_data_x_, width: 130
  wire :pcx_dpa_pcx_scache4_data_x_, width: 130
  wire :pcx_dpa_pcx_scache5_data_x_, width: 130
  wire :pcx_dpa_pcx_scache6_data_x_, width: 130
  wire :pcx_dpa_pcx_scache7_data_x_, width: 130
  wire :pcx_dpa_arb0_grant_l_a, width: 8
  wire :pcx_dpa_arb0_q0_holdbar_l_a, width: 8
  wire :pcx_dpa_arb0_qsel0_l_a, width: 8
  wire :pcx_dpa_arb0_qsel1_l_a, width: 8
  wire :pcx_dpa_arb0_shift_l_a, width: 8
  wire :pcx_dpa_arb1_grant_l_a, width: 8
  wire :pcx_dpa_arb1_q0_holdbar_l_a, width: 8
  wire :pcx_dpa_arb1_qsel0_l_a, width: 8
  wire :pcx_dpa_arb1_qsel1_l_a, width: 8
  wire :pcx_dpa_arb1_shift_l_a, width: 8
  wire :pcx_dpa_arb2_grant_l_a, width: 8
  wire :pcx_dpa_arb2_q0_holdbar_l_a, width: 8
  wire :pcx_dpa_arb2_qsel0_l_a, width: 8
  wire :pcx_dpa_arb2_qsel1_l_a, width: 8
  wire :pcx_dpa_arb2_shift_l_a, width: 8
  wire :pcx_dpa_arb3_grant_l_a, width: 8
  wire :pcx_dpa_arb3_q0_holdbar_l_a, width: 8
  wire :pcx_dpa_arb3_qsel0_l_a, width: 8
  wire :pcx_dpa_arb3_qsel1_l_a, width: 8
  wire :pcx_dpa_arb3_shift_l_a, width: 8
  wire :pcx_dpa_arb4_grant_l_a, width: 8
  wire :pcx_dpa_arb4_q0_holdbar_l_a, width: 8
  wire :pcx_dpa_arb4_qsel0_l_a, width: 8
  wire :pcx_dpa_arb4_qsel1_l_a, width: 8
  wire :pcx_dpa_arb4_shift_l_a, width: 8
  wire :pcx_dpa_arb5_grant_l_a, width: 8
  wire :pcx_dpa_arb5_q0_holdbar_l_a, width: 8
  wire :pcx_dpa_arb5_qsel0_l_a, width: 8
  wire :pcx_dpa_arb5_qsel1_l_a, width: 8
  wire :pcx_dpa_arb5_shift_l_a, width: 8
  wire :pcx_dpa_arb6_grant_l_a, width: 8
  wire :pcx_dpa_arb6_q0_holdbar_l_a, width: 8
  wire :pcx_dpa_arb6_qsel0_l_a, width: 8
  wire :pcx_dpa_arb6_qsel1_l_a, width: 8
  wire :pcx_dpa_arb6_shift_l_a, width: 8
  wire :pcx_dpa_arb7_grant_l_a, width: 8
  wire :pcx_dpa_arb7_q0_holdbar_l_a, width: 8
  wire :pcx_dpa_arb7_qsel0_l_a, width: 8
  wire :pcx_dpa_arb7_qsel1_l_a, width: 8
  wire :pcx_dpa_arb7_shift_l_a, width: 8
  wire :pcx_dpa_arb8_grant_l_a, width: 8
  wire :pcx_dpa_arb8_q0_holdbar_l_a, width: 8
  wire :pcx_dpa_arb8_qsel0_l_a, width: 8
  wire :pcx_dpa_arb8_qsel1_l_a, width: 8
  wire :pcx_dpa_arb8_shift_l_a, width: 8
  wire :pcx_dpa_arb0_grant_r_a, width: 8
  wire :pcx_dpa_arb0_q0_holdbar_r_a, width: 8
  wire :pcx_dpa_arb0_qsel0_r_a, width: 8
  wire :pcx_dpa_arb0_qsel1_r_a, width: 8
  wire :pcx_dpa_arb0_shift_r_a, width: 8
  wire :pcx_dpa_arb1_grant_r_a, width: 8
  wire :pcx_dpa_arb1_q0_holdbar_r_a, width: 8
  wire :pcx_dpa_arb1_qsel0_r_a, width: 8
  wire :pcx_dpa_arb1_qsel1_r_a, width: 8
  wire :pcx_dpa_arb1_shift_r_a, width: 8
  wire :pcx_dpa_arb2_grant_r_a, width: 8
  wire :pcx_dpa_arb2_q0_holdbar_r_a, width: 8
  wire :pcx_dpa_arb2_qsel0_r_a, width: 8
  wire :pcx_dpa_arb2_qsel1_r_a, width: 8
  wire :pcx_dpa_arb2_shift_r_a, width: 8
  wire :pcx_dpa_arb3_grant_r_a, width: 8
  wire :pcx_dpa_arb3_q0_holdbar_r_a, width: 8
  wire :pcx_dpa_arb3_qsel0_r_a, width: 8
  wire :pcx_dpa_arb3_qsel1_r_a, width: 8
  wire :pcx_dpa_arb3_shift_r_a, width: 8
  wire :pcx_dpa_arb4_grant_r_a, width: 8
  wire :pcx_dpa_arb4_q0_holdbar_r_a, width: 8
  wire :pcx_dpa_arb4_qsel0_r_a, width: 8
  wire :pcx_dpa_arb4_qsel1_r_a, width: 8
  wire :pcx_dpa_arb4_shift_r_a, width: 8
  wire :pcx_dpa_arb5_grant_r_a, width: 8
  wire :pcx_dpa_arb5_q0_holdbar_r_a, width: 8
  wire :pcx_dpa_arb5_qsel0_r_a, width: 8
  wire :pcx_dpa_arb5_qsel1_r_a, width: 8
  wire :pcx_dpa_arb5_shift_r_a, width: 8
  wire :pcx_dpa_arb6_grant_r_a, width: 8
  wire :pcx_dpa_arb6_q0_holdbar_r_a, width: 8
  wire :pcx_dpa_arb6_qsel0_r_a, width: 8
  wire :pcx_dpa_arb6_qsel1_r_a, width: 8
  wire :pcx_dpa_arb6_shift_r_a, width: 8
  wire :pcx_dpa_arb7_grant_r_a, width: 8
  wire :pcx_dpa_arb7_q0_holdbar_r_a, width: 8
  wire :pcx_dpa_arb7_qsel0_r_a, width: 8
  wire :pcx_dpa_arb7_qsel1_r_a, width: 8
  wire :pcx_dpa_arb7_shift_r_a, width: 8
  wire :pcx_dpa_arb8_grant_r_a, width: 8
  wire :pcx_dpa_arb8_q0_holdbar_r_a, width: 8
  wire :pcx_dpa_arb8_qsel0_r_a, width: 8
  wire :pcx_dpa_arb8_qsel1_r_a, width: 8
  wire :pcx_dpa_arb8_shift_r_a, width: 8
  wire :bfd_io_pcx_sctag_data_px2, width: 130
  wire :bfd0_pcx_sctag_data_px2, width: 130
  wire :ob_0_pcx_sctag_data_px2, width: 130
  wire :bfd1_pcx_sctag_data_px2, width: 130
  wire :ob_1_pcx_sctag_data_px2, width: 130
  wire :bfd2_pcx_sctag_data_px2, width: 130
  wire :ob_2_pcx_sctag_data_px2, width: 130
  wire :bfd3_pcx_sctag_data_px2, width: 130
  wire :ob_3_pcx_sctag_data_px2, width: 130
  wire :bfd4_pcx_sctag_data_px2, width: 130
  wire :ob_4_pcx_sctag_data_px2, width: 130
  wire :bfd5_pcx_sctag_data_px2, width: 130
  wire :ob_5_pcx_sctag_data_px2, width: 130
  wire :bfd6_pcx_sctag_data_px2, width: 130
  wire :ob_6_pcx_sctag_data_px2, width: 130
  wire :bfd7_pcx_sctag_data_px2, width: 130
  wire :ob_7_pcx_sctag_data_px2, width: 130
  wire :i_bufq_l_spc0_din, width: 19
  wire :i_bufq_l_spc0_dout, width: 19
  wire :i_bufq_l_spc1_din, width: 19
  wire :i_bufq_l_spc1_dout, width: 19
  wire :i_bufq_l_spc2_din, width: 20
  wire :i_bufq_l_spc2_dout, width: 20
  wire :i_bufq_l_spc3_din, width: 19
  wire :i_bufq_l_spc3_dout, width: 19
  wire :i_bufq_l_spc4_din, width: 19
  wire :i_bufq_l_spc4_dout, width: 19
  wire :i_bufq_l_spc5_din, width: 19
  wire :i_bufq_l_spc5_dout, width: 19
  wire :i_bufq_l_spc6_din, width: 19
  wire :i_bufq_l_spc6_dout, width: 19
  wire :i_bufq_l_spc7_din, width: 19
  wire :i_bufq_l_spc7_dout, width: 19
  wire :buf_hfn_arb_lt_din, width: 4
  wire :buf_hfn_arb_lt_dout, width: 4
  wire :buf_hfn_arb_lb_din, width: 4
  wire :buf_hfn_arb_lb_dout, width: 4
  wire :buf_hfn_arb_rt_din, width: 4
  wire :buf_hfn_arb_rt_dout, width: 4
  wire :buf_hfn_arb_rb_din, width: 4
  wire :buf_hfn_arb_rb_dout, width: 4
  wire :pcx_arbl0_arb_grant_a, width: 9
  wire :pcx_arbl0_arb_q0_holdbar_a, width: 9
  wire :pcx_arbl0_arb_qsel0_a, width: 9
  wire :pcx_arbl0_arb_qsel1_a, width: 9
  wire :pcx_arbl0_arb_shift_a, width: 9
  wire :pcx_arbl0_arb_src0_grant_a
  wire :pcx_arbl0_arb_src1_grant_a
  wire :pcx_arbl0_arb_src2_grant_a
  wire :pcx_arbl0_arb_src3_grant_a
  wire :pcx_arbl0_arb_src4_grant_a
  wire :pcx_arbl0_arb_src5_grant_a
  wire :pcx_arbl0_arb_src6_grant_a
  wire :pcx_arbl0_arb_src7_grant_a
  wire :pcx_arbl0_src0_arb_atom_q
  wire :pcx_arbl0_src0_arb_req_q
  wire :pcx_arbl0_src1_arb_atom_q
  wire :pcx_arbl0_src1_arb_req_q
  wire :pcx_arbl0_src2_arb_atom_q
  wire :pcx_arbl0_src2_arb_req_q
  wire :pcx_arbl0_src3_arb_atom_q
  wire :pcx_arbl0_src3_arb_req_q
  wire :pcx_arbl0_src4_arb_atom_q
  wire :pcx_arbl0_src4_arb_req_q
  wire :pcx_arbl0_src5_arb_atom_q
  wire :pcx_arbl0_src5_arb_req_q
  wire :pcx_arbl0_src6_arb_atom_q
  wire :pcx_arbl0_src6_arb_req_q
  wire :pcx_arbl0_src7_arb_atom_q
  wire :pcx_arbl0_src7_arb_req_q
  wire :pcx_arbl0_src8_arb_atom_q
  wire :pcx_arbl0_src8_arb_req_q
  wire :pcx_arbl1_arb_grant_a, width: 9
  wire :pcx_arbl1_arb_q0_holdbar_a, width: 9
  wire :pcx_arbl1_arb_qsel0_a, width: 9
  wire :pcx_arbl1_arb_qsel1_a, width: 9
  wire :pcx_arbl1_arb_shift_a, width: 9
  wire :pcx_arbl1_arb_src0_grant_a
  wire :pcx_arbl1_arb_src1_grant_a
  wire :pcx_arbl1_arb_src2_grant_a
  wire :pcx_arbl1_arb_src3_grant_a
  wire :pcx_arbl1_arb_src4_grant_a
  wire :pcx_arbl1_arb_src5_grant_a
  wire :pcx_arbl1_arb_src6_grant_a
  wire :pcx_arbl1_arb_src7_grant_a
  wire :pcx_arbl1_src0_arb_atom_q
  wire :pcx_arbl1_src0_arb_req_q
  wire :pcx_arbl1_src1_arb_atom_q
  wire :pcx_arbl1_src1_arb_req_q
  wire :pcx_arbl1_src2_arb_atom_q
  wire :pcx_arbl1_src2_arb_req_q
  wire :pcx_arbl1_src3_arb_atom_q
  wire :pcx_arbl1_src3_arb_req_q
  wire :pcx_arbl1_src4_arb_atom_q
  wire :pcx_arbl1_src4_arb_req_q
  wire :pcx_arbl1_src5_arb_atom_q
  wire :pcx_arbl1_src5_arb_req_q
  wire :pcx_arbl1_src6_arb_atom_q
  wire :pcx_arbl1_src6_arb_req_q
  wire :pcx_arbl1_src7_arb_atom_q
  wire :pcx_arbl1_src7_arb_req_q
  wire :pcx_arbl1_src8_arb_atom_q
  wire :pcx_arbl1_src8_arb_req_q
  wire :pcx_arbl2_arb_grant_a, width: 9
  wire :pcx_arbl2_arb_q0_holdbar_a, width: 9
  wire :pcx_arbl2_arb_qsel0_a, width: 9
  wire :pcx_arbl2_arb_qsel1_a, width: 9
  wire :pcx_arbl2_arb_shift_a, width: 9
  wire :pcx_arbl2_arb_src0_grant_a
  wire :pcx_arbl2_arb_src1_grant_a
  wire :pcx_arbl2_arb_src2_grant_a
  wire :pcx_arbl2_arb_src3_grant_a
  wire :pcx_arbl2_arb_src4_grant_a
  wire :pcx_arbl2_arb_src5_grant_a
  wire :pcx_arbl2_arb_src6_grant_a
  wire :pcx_arbl2_arb_src7_grant_a
  wire :pcx_arbl2_src0_arb_atom_q
  wire :pcx_arbl2_src0_arb_req_q
  wire :pcx_arbl2_src1_arb_atom_q
  wire :pcx_arbl2_src1_arb_req_q
  wire :pcx_arbl2_src2_arb_atom_q
  wire :pcx_arbl2_src2_arb_req_q
  wire :pcx_arbl2_src3_arb_atom_q
  wire :pcx_arbl2_src3_arb_req_q
  wire :pcx_arbl2_src4_arb_atom_q
  wire :pcx_arbl2_src4_arb_req_q
  wire :pcx_arbl2_src5_arb_atom_q
  wire :pcx_arbl2_src5_arb_req_q
  wire :pcx_arbl2_src6_arb_atom_q
  wire :pcx_arbl2_src6_arb_req_q
  wire :pcx_arbl2_src7_arb_atom_q
  wire :pcx_arbl2_src7_arb_req_q
  wire :pcx_arbl2_src8_arb_atom_q
  wire :pcx_arbl2_src8_arb_req_q
  wire :pcx_arbl3_arb_grant_a, width: 9
  wire :pcx_arbl3_arb_q0_holdbar_a, width: 9
  wire :pcx_arbl3_arb_qsel0_a, width: 9
  wire :pcx_arbl3_arb_qsel1_a, width: 9
  wire :pcx_arbl3_arb_shift_a, width: 9
  wire :pcx_arbl3_arb_src0_grant_a
  wire :pcx_arbl3_arb_src1_grant_a
  wire :pcx_arbl3_arb_src2_grant_a
  wire :pcx_arbl3_arb_src3_grant_a
  wire :pcx_arbl3_arb_src4_grant_a
  wire :pcx_arbl3_arb_src5_grant_a
  wire :pcx_arbl3_arb_src6_grant_a
  wire :pcx_arbl3_arb_src7_grant_a
  wire :pcx_arbl3_src0_arb_atom_q
  wire :pcx_arbl3_src0_arb_req_q
  wire :pcx_arbl3_src1_arb_atom_q
  wire :pcx_arbl3_src1_arb_req_q
  wire :pcx_arbl3_src2_arb_atom_q
  wire :pcx_arbl3_src2_arb_req_q
  wire :pcx_arbl3_src3_arb_atom_q
  wire :pcx_arbl3_src3_arb_req_q
  wire :pcx_arbl3_src4_arb_atom_q
  wire :pcx_arbl3_src4_arb_req_q
  wire :pcx_arbl3_src5_arb_atom_q
  wire :pcx_arbl3_src5_arb_req_q
  wire :pcx_arbl3_src6_arb_atom_q
  wire :pcx_arbl3_src6_arb_req_q
  wire :pcx_arbl3_src7_arb_atom_q
  wire :pcx_arbl3_src7_arb_req_q
  wire :pcx_arbl3_src8_arb_atom_q
  wire :pcx_arbl3_src8_arb_req_q
  wire :pcx_arbl4_arb_grant_a, width: 9
  wire :pcx_arbl4_arb_q0_holdbar_a, width: 9
  wire :pcx_arbl4_arb_qsel0_a, width: 9
  wire :pcx_arbl4_arb_qsel1_a, width: 9
  wire :pcx_arbl4_arb_shift_a, width: 9
  wire :pcx_arbl4_arb_src0_grant_a
  wire :pcx_arbl4_arb_src1_grant_a
  wire :pcx_arbl4_arb_src2_grant_a
  wire :pcx_arbl4_arb_src3_grant_a
  wire :pcx_arbl4_arb_src4_grant_a
  wire :pcx_arbl4_arb_src5_grant_a
  wire :pcx_arbl4_arb_src6_grant_a
  wire :pcx_arbl4_arb_src7_grant_a
  wire :pcx_arbl4_src0_arb_atom_q
  wire :pcx_arbl4_src0_arb_req_q
  wire :pcx_arbl4_src1_arb_atom_q
  wire :pcx_arbl4_src1_arb_req_q
  wire :pcx_arbl4_src2_arb_atom_q
  wire :pcx_arbl4_src2_arb_req_q
  wire :pcx_arbl4_src3_arb_atom_q
  wire :pcx_arbl4_src3_arb_req_q
  wire :pcx_arbl4_src4_arb_atom_q
  wire :pcx_arbl4_src4_arb_req_q
  wire :pcx_arbl4_src5_arb_atom_q
  wire :pcx_arbl4_src5_arb_req_q
  wire :pcx_arbl4_src6_arb_atom_q
  wire :pcx_arbl4_src6_arb_req_q
  wire :pcx_arbl4_src7_arb_atom_q
  wire :pcx_arbl4_src7_arb_req_q
  wire :pcx_arbl4_src8_arb_atom_q
  wire :pcx_arbl4_src8_arb_req_q
  wire :pcx_arbl5_arb_grant_a, width: 9
  wire :pcx_arbl5_arb_q0_holdbar_a, width: 9
  wire :pcx_arbl5_arb_qsel0_a, width: 9
  wire :pcx_arbl5_arb_qsel1_a, width: 9
  wire :pcx_arbl5_arb_shift_a, width: 9
  wire :pcx_arbl5_arb_src0_grant_a
  wire :pcx_arbl5_arb_src1_grant_a
  wire :pcx_arbl5_arb_src2_grant_a
  wire :pcx_arbl5_arb_src3_grant_a
  wire :pcx_arbl5_arb_src4_grant_a
  wire :pcx_arbl5_arb_src5_grant_a
  wire :pcx_arbl5_arb_src6_grant_a
  wire :pcx_arbl5_arb_src7_grant_a
  wire :pcx_arbl5_src0_arb_atom_q
  wire :pcx_arbl5_src0_arb_req_q
  wire :pcx_arbl5_src1_arb_atom_q
  wire :pcx_arbl5_src1_arb_req_q
  wire :pcx_arbl5_src2_arb_atom_q
  wire :pcx_arbl5_src2_arb_req_q
  wire :pcx_arbl5_src3_arb_atom_q
  wire :pcx_arbl5_src3_arb_req_q
  wire :pcx_arbl5_src4_arb_atom_q
  wire :pcx_arbl5_src4_arb_req_q
  wire :pcx_arbl5_src5_arb_atom_q
  wire :pcx_arbl5_src5_arb_req_q
  wire :pcx_arbl5_src6_arb_atom_q
  wire :pcx_arbl5_src6_arb_req_q
  wire :pcx_arbl5_src7_arb_atom_q
  wire :pcx_arbl5_src7_arb_req_q
  wire :pcx_arbl5_src8_arb_atom_q
  wire :pcx_arbl5_src8_arb_req_q
  wire :pcx_arbl6_arb_grant_a, width: 9
  wire :pcx_arbl6_arb_q0_holdbar_a, width: 9
  wire :pcx_arbl6_arb_qsel0_a, width: 9
  wire :pcx_arbl6_arb_qsel1_a, width: 9
  wire :pcx_arbl6_arb_shift_a, width: 9
  wire :pcx_arbl6_arb_src0_grant_a
  wire :pcx_arbl6_arb_src1_grant_a
  wire :pcx_arbl6_arb_src2_grant_a
  wire :pcx_arbl6_arb_src3_grant_a
  wire :pcx_arbl6_arb_src4_grant_a
  wire :pcx_arbl6_arb_src5_grant_a
  wire :pcx_arbl6_arb_src6_grant_a
  wire :pcx_arbl6_arb_src7_grant_a
  wire :pcx_arbl6_src0_arb_atom_q
  wire :pcx_arbl6_src0_arb_req_q
  wire :pcx_arbl6_src1_arb_atom_q
  wire :pcx_arbl6_src1_arb_req_q
  wire :pcx_arbl6_src2_arb_atom_q
  wire :pcx_arbl6_src2_arb_req_q
  wire :pcx_arbl6_src3_arb_atom_q
  wire :pcx_arbl6_src3_arb_req_q
  wire :pcx_arbl6_src4_arb_atom_q
  wire :pcx_arbl6_src4_arb_req_q
  wire :pcx_arbl6_src5_arb_atom_q
  wire :pcx_arbl6_src5_arb_req_q
  wire :pcx_arbl6_src6_arb_atom_q
  wire :pcx_arbl6_src6_arb_req_q
  wire :pcx_arbl6_src7_arb_atom_q
  wire :pcx_arbl6_src7_arb_req_q
  wire :pcx_arbl6_src8_arb_atom_q
  wire :pcx_arbl6_src8_arb_req_q
  wire :pcx_arbl7_arb_grant_a, width: 9
  wire :pcx_arbl7_arb_q0_holdbar_a, width: 9
  wire :pcx_arbl7_arb_qsel0_a, width: 9
  wire :pcx_arbl7_arb_qsel1_a, width: 9
  wire :pcx_arbl7_arb_shift_a, width: 9
  wire :pcx_arbl7_arb_src0_grant_a
  wire :pcx_arbl7_arb_src1_grant_a
  wire :pcx_arbl7_arb_src2_grant_a
  wire :pcx_arbl7_arb_src3_grant_a
  wire :pcx_arbl7_arb_src4_grant_a
  wire :pcx_arbl7_arb_src5_grant_a
  wire :pcx_arbl7_arb_src6_grant_a
  wire :pcx_arbl7_arb_src7_grant_a
  wire :pcx_arbl7_src0_arb_atom_q
  wire :pcx_arbl7_src0_arb_req_q
  wire :pcx_arbl7_src1_arb_atom_q
  wire :pcx_arbl7_src1_arb_req_q
  wire :pcx_arbl7_src2_arb_atom_q
  wire :pcx_arbl7_src2_arb_req_q
  wire :pcx_arbl7_src3_arb_atom_q
  wire :pcx_arbl7_src3_arb_req_q
  wire :pcx_arbl7_src4_arb_atom_q
  wire :pcx_arbl7_src4_arb_req_q
  wire :pcx_arbl7_src5_arb_atom_q
  wire :pcx_arbl7_src5_arb_req_q
  wire :pcx_arbl7_src6_arb_atom_q
  wire :pcx_arbl7_src6_arb_req_q
  wire :pcx_arbl7_src7_arb_atom_q
  wire :pcx_arbl7_src7_arb_req_q
  wire :pcx_arbl7_src8_arb_atom_q
  wire :pcx_arbl7_src8_arb_req_q
  wire :pcx_arbl8_arb_grant_a, width: 9
  wire :pcx_arbl8_arb_q0_holdbar_a, width: 9
  wire :pcx_arbl8_arb_qsel0_a, width: 9
  wire :pcx_arbl8_arb_qsel1_a, width: 9
  wire :pcx_arbl8_arb_shift_a, width: 9
  wire :pcx_arbl8_arb_src0_grant_a
  wire :pcx_arbl8_arb_src1_grant_a
  wire :pcx_arbl8_arb_src2_grant_a
  wire :pcx_arbl8_arb_src3_grant_a
  wire :pcx_arbl8_arb_src4_grant_a
  wire :pcx_arbl8_arb_src5_grant_a
  wire :pcx_arbl8_arb_src6_grant_a
  wire :pcx_arbl8_arb_src7_grant_a
  wire :pcx_arbl8_src0_arb_atom_q
  wire :pcx_arbl8_src0_arb_req_q
  wire :pcx_arbl8_src1_arb_atom_q
  wire :pcx_arbl8_src1_arb_req_q
  wire :pcx_arbl8_src2_arb_atom_q
  wire :pcx_arbl8_src2_arb_req_q
  wire :pcx_arbl8_src3_arb_atom_q
  wire :pcx_arbl8_src3_arb_req_q
  wire :pcx_arbl8_src4_arb_atom_q
  wire :pcx_arbl8_src4_arb_req_q
  wire :pcx_arbl8_src5_arb_atom_q
  wire :pcx_arbl8_src5_arb_req_q
  wire :pcx_arbl8_src6_arb_atom_q
  wire :pcx_arbl8_src6_arb_req_q
  wire :pcx_arbl8_src7_arb_atom_q
  wire :pcx_arbl8_src7_arb_req_q
  wire :pcx_arbl8_src8_arb_atom_q
  wire :pcx_arbl8_src8_arb_req_q
  wire :i_bufq_r_spc0_din, width: 19
  wire :i_bufq_r_spc0_dout, width: 19
  wire :i_bufq_r_spc1_din, width: 19
  wire :i_bufq_r_spc1_dout, width: 19
  wire :i_bufq_r_spc2_din, width: 20
  wire :i_bufq_r_spc2_dout, width: 20
  wire :i_bufq_r_spc3_din, width: 19
  wire :i_bufq_r_spc3_dout, width: 19
  wire :i_bufq_r_spc4_din, width: 19
  wire :i_bufq_r_spc4_dout, width: 19
  wire :i_bufq_r_spc5_din, width: 19
  wire :i_bufq_r_spc5_dout, width: 19
  wire :i_bufq_r_spc6_din, width: 19
  wire :i_bufq_r_spc6_dout, width: 19
  wire :i_bufq_r_spc7_din, width: 19
  wire :i_bufq_r_spc7_dout, width: 19
  wire :pcx_arbr0_arb_grant_a, width: 9
  wire :pcx_arbr0_arb_q0_holdbar_a, width: 9
  wire :pcx_arbr0_arb_qsel0_a, width: 9
  wire :pcx_arbr0_arb_qsel1_a, width: 9
  wire :pcx_arbr0_arb_shift_a, width: 9
  wire :pcx_arbr0_arb_src0_grant_a
  wire :pcx_arbr0_arb_src1_grant_a
  wire :pcx_arbr0_arb_src2_grant_a
  wire :pcx_arbr0_arb_src3_grant_a
  wire :pcx_arbr0_arb_src4_grant_a
  wire :pcx_arbr0_arb_src5_grant_a
  wire :pcx_arbr0_arb_src6_grant_a
  wire :pcx_arbr0_arb_src7_grant_a
  wire :pcx_arbr0_src0_arb_atom_q
  wire :pcx_arbr0_src0_arb_req_q
  wire :pcx_arbr0_src1_arb_atom_q
  wire :pcx_arbr0_src1_arb_req_q
  wire :pcx_arbr0_src2_arb_atom_q
  wire :pcx_arbr0_src2_arb_req_q
  wire :pcx_arbr0_src3_arb_atom_q
  wire :pcx_arbr0_src3_arb_req_q
  wire :pcx_arbr0_src4_arb_atom_q
  wire :pcx_arbr0_src4_arb_req_q
  wire :pcx_arbr0_src5_arb_atom_q
  wire :pcx_arbr0_src5_arb_req_q
  wire :pcx_arbr0_src6_arb_atom_q
  wire :pcx_arbr0_src6_arb_req_q
  wire :pcx_arbr0_src7_arb_atom_q
  wire :pcx_arbr0_src7_arb_req_q
  wire :pcx_arbr0_src8_arb_atom_q
  wire :pcx_arbr0_src8_arb_req_q
  wire :pcx_arbr1_arb_grant_a, width: 9
  wire :pcx_arbr1_arb_q0_holdbar_a, width: 9
  wire :pcx_arbr1_arb_qsel0_a, width: 9
  wire :pcx_arbr1_arb_qsel1_a, width: 9
  wire :pcx_arbr1_arb_shift_a, width: 9
  wire :pcx_arbr1_arb_src0_grant_a
  wire :pcx_arbr1_arb_src1_grant_a
  wire :pcx_arbr1_arb_src2_grant_a
  wire :pcx_arbr1_arb_src3_grant_a
  wire :pcx_arbr1_arb_src4_grant_a
  wire :pcx_arbr1_arb_src5_grant_a
  wire :pcx_arbr1_arb_src6_grant_a
  wire :pcx_arbr1_arb_src7_grant_a
  wire :pcx_arbr1_src0_arb_atom_q
  wire :pcx_arbr1_src0_arb_req_q
  wire :pcx_arbr1_src1_arb_atom_q
  wire :pcx_arbr1_src1_arb_req_q
  wire :pcx_arbr1_src2_arb_atom_q
  wire :pcx_arbr1_src2_arb_req_q
  wire :pcx_arbr1_src3_arb_atom_q
  wire :pcx_arbr1_src3_arb_req_q
  wire :pcx_arbr1_src4_arb_atom_q
  wire :pcx_arbr1_src4_arb_req_q
  wire :pcx_arbr1_src5_arb_atom_q
  wire :pcx_arbr1_src5_arb_req_q
  wire :pcx_arbr1_src6_arb_atom_q
  wire :pcx_arbr1_src6_arb_req_q
  wire :pcx_arbr1_src7_arb_atom_q
  wire :pcx_arbr1_src7_arb_req_q
  wire :pcx_arbr1_src8_arb_atom_q
  wire :pcx_arbr1_src8_arb_req_q
  wire :pcx_arbr2_arb_grant_a, width: 9
  wire :pcx_arbr2_arb_q0_holdbar_a, width: 9
  wire :pcx_arbr2_arb_qsel0_a, width: 9
  wire :pcx_arbr2_arb_qsel1_a, width: 9
  wire :pcx_arbr2_arb_shift_a, width: 9
  wire :pcx_arbr2_arb_src0_grant_a
  wire :pcx_arbr2_arb_src1_grant_a
  wire :pcx_arbr2_arb_src2_grant_a
  wire :pcx_arbr2_arb_src3_grant_a
  wire :pcx_arbr2_arb_src4_grant_a
  wire :pcx_arbr2_arb_src5_grant_a
  wire :pcx_arbr2_arb_src6_grant_a
  wire :pcx_arbr2_arb_src7_grant_a
  wire :pcx_arbr2_src0_arb_atom_q
  wire :pcx_arbr2_src0_arb_req_q
  wire :pcx_arbr2_src1_arb_atom_q
  wire :pcx_arbr2_src1_arb_req_q
  wire :pcx_arbr2_src2_arb_atom_q
  wire :pcx_arbr2_src2_arb_req_q
  wire :pcx_arbr2_src3_arb_atom_q
  wire :pcx_arbr2_src3_arb_req_q
  wire :pcx_arbr2_src4_arb_atom_q
  wire :pcx_arbr2_src4_arb_req_q
  wire :pcx_arbr2_src5_arb_atom_q
  wire :pcx_arbr2_src5_arb_req_q
  wire :pcx_arbr2_src6_arb_atom_q
  wire :pcx_arbr2_src6_arb_req_q
  wire :pcx_arbr2_src7_arb_atom_q
  wire :pcx_arbr2_src7_arb_req_q
  wire :pcx_arbr2_src8_arb_atom_q
  wire :pcx_arbr2_src8_arb_req_q
  wire :pcx_arbr3_arb_grant_a, width: 9
  wire :pcx_arbr3_arb_q0_holdbar_a, width: 9
  wire :pcx_arbr3_arb_qsel0_a, width: 9
  wire :pcx_arbr3_arb_qsel1_a, width: 9
  wire :pcx_arbr3_arb_shift_a, width: 9
  wire :pcx_arbr3_arb_src0_grant_a
  wire :pcx_arbr3_arb_src1_grant_a
  wire :pcx_arbr3_arb_src2_grant_a
  wire :pcx_arbr3_arb_src3_grant_a
  wire :pcx_arbr3_arb_src4_grant_a
  wire :pcx_arbr3_arb_src5_grant_a
  wire :pcx_arbr3_arb_src6_grant_a
  wire :pcx_arbr3_arb_src7_grant_a
  wire :pcx_arbr3_src0_arb_atom_q
  wire :pcx_arbr3_src0_arb_req_q
  wire :pcx_arbr3_src1_arb_atom_q
  wire :pcx_arbr3_src1_arb_req_q
  wire :pcx_arbr3_src2_arb_atom_q
  wire :pcx_arbr3_src2_arb_req_q
  wire :pcx_arbr3_src3_arb_atom_q
  wire :pcx_arbr3_src3_arb_req_q
  wire :pcx_arbr3_src4_arb_atom_q
  wire :pcx_arbr3_src4_arb_req_q
  wire :pcx_arbr3_src5_arb_atom_q
  wire :pcx_arbr3_src5_arb_req_q
  wire :pcx_arbr3_src6_arb_atom_q
  wire :pcx_arbr3_src6_arb_req_q
  wire :pcx_arbr3_src7_arb_atom_q
  wire :pcx_arbr3_src7_arb_req_q
  wire :pcx_arbr3_src8_arb_atom_q
  wire :pcx_arbr3_src8_arb_req_q
  wire :pcx_arbr4_arb_grant_a, width: 9
  wire :pcx_arbr4_arb_q0_holdbar_a, width: 9
  wire :pcx_arbr4_arb_qsel0_a, width: 9
  wire :pcx_arbr4_arb_qsel1_a, width: 9
  wire :pcx_arbr4_arb_shift_a, width: 9
  wire :pcx_arbr4_arb_src0_grant_a
  wire :pcx_arbr4_arb_src1_grant_a
  wire :pcx_arbr4_arb_src2_grant_a
  wire :pcx_arbr4_arb_src3_grant_a
  wire :pcx_arbr4_arb_src4_grant_a
  wire :pcx_arbr4_arb_src5_grant_a
  wire :pcx_arbr4_arb_src6_grant_a
  wire :pcx_arbr4_arb_src7_grant_a
  wire :pcx_arbr4_src0_arb_atom_q
  wire :pcx_arbr4_src0_arb_req_q
  wire :pcx_arbr4_src1_arb_atom_q
  wire :pcx_arbr4_src1_arb_req_q
  wire :pcx_arbr4_src2_arb_atom_q
  wire :pcx_arbr4_src2_arb_req_q
  wire :pcx_arbr4_src3_arb_atom_q
  wire :pcx_arbr4_src3_arb_req_q
  wire :pcx_arbr4_src4_arb_atom_q
  wire :pcx_arbr4_src4_arb_req_q
  wire :pcx_arbr4_src5_arb_atom_q
  wire :pcx_arbr4_src5_arb_req_q
  wire :pcx_arbr4_src6_arb_atom_q
  wire :pcx_arbr4_src6_arb_req_q
  wire :pcx_arbr4_src7_arb_atom_q
  wire :pcx_arbr4_src7_arb_req_q
  wire :pcx_arbr4_src8_arb_atom_q
  wire :pcx_arbr4_src8_arb_req_q
  wire :pcx_arbr5_arb_grant_a, width: 9
  wire :pcx_arbr5_arb_q0_holdbar_a, width: 9
  wire :pcx_arbr5_arb_qsel0_a, width: 9
  wire :pcx_arbr5_arb_qsel1_a, width: 9
  wire :pcx_arbr5_arb_shift_a, width: 9
  wire :pcx_arbr5_arb_src0_grant_a
  wire :pcx_arbr5_arb_src1_grant_a
  wire :pcx_arbr5_arb_src2_grant_a
  wire :pcx_arbr5_arb_src3_grant_a
  wire :pcx_arbr5_arb_src4_grant_a
  wire :pcx_arbr5_arb_src5_grant_a
  wire :pcx_arbr5_arb_src6_grant_a
  wire :pcx_arbr5_arb_src7_grant_a
  wire :pcx_arbr5_src0_arb_atom_q
  wire :pcx_arbr5_src0_arb_req_q
  wire :pcx_arbr5_src1_arb_atom_q
  wire :pcx_arbr5_src1_arb_req_q
  wire :pcx_arbr5_src2_arb_atom_q
  wire :pcx_arbr5_src2_arb_req_q
  wire :pcx_arbr5_src3_arb_atom_q
  wire :pcx_arbr5_src3_arb_req_q
  wire :pcx_arbr5_src4_arb_atom_q
  wire :pcx_arbr5_src4_arb_req_q
  wire :pcx_arbr5_src5_arb_atom_q
  wire :pcx_arbr5_src5_arb_req_q
  wire :pcx_arbr5_src6_arb_atom_q
  wire :pcx_arbr5_src6_arb_req_q
  wire :pcx_arbr5_src7_arb_atom_q
  wire :pcx_arbr5_src7_arb_req_q
  wire :pcx_arbr5_src8_arb_atom_q
  wire :pcx_arbr5_src8_arb_req_q
  wire :pcx_arbr6_arb_grant_a, width: 9
  wire :pcx_arbr6_arb_q0_holdbar_a, width: 9
  wire :pcx_arbr6_arb_qsel0_a, width: 9
  wire :pcx_arbr6_arb_qsel1_a, width: 9
  wire :pcx_arbr6_arb_shift_a, width: 9
  wire :pcx_arbr6_arb_src0_grant_a
  wire :pcx_arbr6_arb_src1_grant_a
  wire :pcx_arbr6_arb_src2_grant_a
  wire :pcx_arbr6_arb_src3_grant_a
  wire :pcx_arbr6_arb_src4_grant_a
  wire :pcx_arbr6_arb_src5_grant_a
  wire :pcx_arbr6_arb_src6_grant_a
  wire :pcx_arbr6_arb_src7_grant_a
  wire :pcx_arbr6_src0_arb_atom_q
  wire :pcx_arbr6_src0_arb_req_q
  wire :pcx_arbr6_src1_arb_atom_q
  wire :pcx_arbr6_src1_arb_req_q
  wire :pcx_arbr6_src2_arb_atom_q
  wire :pcx_arbr6_src2_arb_req_q
  wire :pcx_arbr6_src3_arb_atom_q
  wire :pcx_arbr6_src3_arb_req_q
  wire :pcx_arbr6_src4_arb_atom_q
  wire :pcx_arbr6_src4_arb_req_q
  wire :pcx_arbr6_src5_arb_atom_q
  wire :pcx_arbr6_src5_arb_req_q
  wire :pcx_arbr6_src6_arb_atom_q
  wire :pcx_arbr6_src6_arb_req_q
  wire :pcx_arbr6_src7_arb_atom_q
  wire :pcx_arbr6_src7_arb_req_q
  wire :pcx_arbr6_src8_arb_atom_q
  wire :pcx_arbr6_src8_arb_req_q
  wire :pcx_arbr7_arb_grant_a, width: 9
  wire :pcx_arbr7_arb_q0_holdbar_a, width: 9
  wire :pcx_arbr7_arb_qsel0_a, width: 9
  wire :pcx_arbr7_arb_qsel1_a, width: 9
  wire :pcx_arbr7_arb_shift_a, width: 9
  wire :pcx_arbr7_arb_src0_grant_a
  wire :pcx_arbr7_arb_src1_grant_a
  wire :pcx_arbr7_arb_src2_grant_a
  wire :pcx_arbr7_arb_src3_grant_a
  wire :pcx_arbr7_arb_src4_grant_a
  wire :pcx_arbr7_arb_src5_grant_a
  wire :pcx_arbr7_arb_src6_grant_a
  wire :pcx_arbr7_arb_src7_grant_a
  wire :pcx_arbr7_src0_arb_atom_q
  wire :pcx_arbr7_src0_arb_req_q
  wire :pcx_arbr7_src1_arb_atom_q
  wire :pcx_arbr7_src1_arb_req_q
  wire :pcx_arbr7_src2_arb_atom_q
  wire :pcx_arbr7_src2_arb_req_q
  wire :pcx_arbr7_src3_arb_atom_q
  wire :pcx_arbr7_src3_arb_req_q
  wire :pcx_arbr7_src4_arb_atom_q
  wire :pcx_arbr7_src4_arb_req_q
  wire :pcx_arbr7_src5_arb_atom_q
  wire :pcx_arbr7_src5_arb_req_q
  wire :pcx_arbr7_src6_arb_atom_q
  wire :pcx_arbr7_src6_arb_req_q
  wire :pcx_arbr7_src7_arb_atom_q
  wire :pcx_arbr7_src7_arb_req_q
  wire :pcx_arbr7_src8_arb_atom_q
  wire :pcx_arbr7_src8_arb_req_q
  wire :pcx_arbr8_arb_grant_a, width: 9
  wire :pcx_arbr8_arb_q0_holdbar_a, width: 9
  wire :pcx_arbr8_arb_qsel0_a, width: 9
  wire :pcx_arbr8_arb_qsel1_a, width: 9
  wire :pcx_arbr8_arb_shift_a, width: 9
  wire :pcx_arbr8_arb_src0_grant_a
  wire :pcx_arbr8_arb_src1_grant_a
  wire :pcx_arbr8_arb_src2_grant_a
  wire :pcx_arbr8_arb_src3_grant_a
  wire :pcx_arbr8_arb_src4_grant_a
  wire :pcx_arbr8_arb_src5_grant_a
  wire :pcx_arbr8_arb_src6_grant_a
  wire :pcx_arbr8_arb_src7_grant_a
  wire :pcx_arbr8_src0_arb_atom_q
  wire :pcx_arbr8_src0_arb_req_q
  wire :pcx_arbr8_src1_arb_atom_q
  wire :pcx_arbr8_src1_arb_req_q
  wire :pcx_arbr8_src2_arb_atom_q
  wire :pcx_arbr8_src2_arb_req_q
  wire :pcx_arbr8_src3_arb_atom_q
  wire :pcx_arbr8_src3_arb_req_q
  wire :pcx_arbr8_src4_arb_atom_q
  wire :pcx_arbr8_src4_arb_req_q
  wire :pcx_arbr8_src5_arb_atom_q
  wire :pcx_arbr8_src5_arb_req_q
  wire :pcx_arbr8_src6_arb_atom_q
  wire :pcx_arbr8_src6_arb_req_q
  wire :pcx_arbr8_src7_arb_atom_q
  wire :pcx_arbr8_src7_arb_req_q
  wire :pcx_arbr8_src8_arb_atom_q
  wire :pcx_arbr8_src8_arb_req_q

  instance :i_bufd_io, BuffMacroDbuff32xRep1Stack150cWidth130
  port :pcx_fpio_data_px2_0 => [:i_bufd_io, :din]
  port [:i_bufd_io, :dout] => :i_bufd_io_dout

  instance :i_bufd_sct1_1, BuffMacroDbuff32xRep1StackNoneWidth2
  port :i_bufd_sct1_1_din => [:i_bufd_sct1_1, :din]
  port [:i_bufd_sct1_1, :dout] => :i_bufd_sct1_1_dout

  instance :i_bufd_sct3_1, BuffMacroDbuff32xRep1StackNoneWidth2
  port :i_bufd_sct3_1_din => [:i_bufd_sct3_1, :din]
  port [:i_bufd_sct3_1, :dout] => :i_bufd_sct3_1_dout

  instance :i_bufd_sct5_1, BuffMacroDbuff32xRep1StackNoneWidth2
  port :i_bufd_sct5_1_din => [:i_bufd_sct5_1, :din]
  port [:i_bufd_sct5_1, :dout] => :i_bufd_sct5_1_dout

  instance :i_bufd_sct7_1, BuffMacroDbuff32xRep1StackNoneWidth2
  port :i_bufd_sct7_1_din => [:i_bufd_sct7_1, :din]
  port [:i_bufd_sct7_1, :dout] => :i_bufd_sct7_1_dout

  instance :i_bufg_spc0, BuffMacroDbuff32xRep1StackNoneWidth9
  port :pcx_spc0_grant_a => [:i_bufg_spc0, :din]
  port [:i_bufg_spc0, :dout] => :i_bufg_spc0_dout

  instance :i_bufg_spc1, BuffMacroDbuff32xRep1StackNoneWidth9
  port :pcx_spc1_grant_a => [:i_bufg_spc1, :din]
  port [:i_bufg_spc1, :dout] => :i_bufg_spc1_dout

  instance :i_bufg_spc2, BuffMacroDbuff32xRep1StackNoneWidth9
  port :pcx_spc2_grant_a => [:i_bufg_spc2, :din]
  port [:i_bufg_spc2, :dout] => :i_bufg_spc2_dout

  instance :i_bufg_spc3, BuffMacroDbuff32xRep1StackNoneWidth9
  port :pcx_spc3_grant_a => [:i_bufg_spc3, :din]
  port [:i_bufg_spc3, :dout] => :i_bufg_spc3_dout

  instance :i_bufg_spc4, BuffMacroDbuff32xRep1StackNoneWidth9
  port :pcx_spc4_grant_a => [:i_bufg_spc4, :din]
  port [:i_bufg_spc4, :dout] => :i_bufg_spc4_dout

  instance :i_bufg_spc5, BuffMacroDbuff32xRep1StackNoneWidth9
  port :pcx_spc5_grant_a => [:i_bufg_spc5, :din]
  port [:i_bufg_spc5, :dout] => :i_bufg_spc5_dout

  instance :i_bufg_spc6, BuffMacroDbuff32xRep1StackNoneWidth9
  port :pcx_spc6_grant_a => [:i_bufg_spc6, :din]
  port [:i_bufg_spc6, :dout] => :i_bufg_spc6_dout

  instance :i_bufg_spc7, BuffMacroDbuff32xRep1StackNoneWidth9
  port :pcx_spc7_grant_a => [:i_bufg_spc7, :din]
  port [:i_bufg_spc7, :dout] => :i_bufg_spc7_dout

  instance :buf_io_stall, BuffMacroDbuff16xRep1StackNoneWidth1
  port :io_pcx_stall_pq => [:buf_io_stall, :din]
  port [:buf_io_stall, :dout] => :io_pcx_stall_pq_buf

  instance :bfg8, PcxBfgDp
  port [:bfg8, :pcx_spc_grant_px] => :bfg8_pcx_spc_grant_px
  port :bfg8_pcx_spc_grant_pa => [:bfg8, :pcx_spc_grant_pa]
  port :tcu_scan_en_bfd_lt => [:bfg8, :tcu_scan_en]
  port :l2clk => [:bfg8, :l2clk]
  port :bfg8_scanin => [:bfg8, :scan_in]
  port :tcu_pce_ov_bfd_lt => [:bfg8, :tcu_pce_ov]
  port :ccx_aclk_bfd_lt => [:bfg8, :ccx_aclk]
  port :ccx_bclk_bfd_lt => [:bfg8, :ccx_bclk]
  port [:bfg8, :scan_out] => :bfg8_scanout
  port [:bfg8, :ccx_aclk_out] => :ccx_aclk_bfg_8_unused
  port [:bfg8, :ccx_bclk_out] => :ccx_bclk_bfg_8_unused
  port [:bfg8, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_8_unused
  port [:bfg8, :tcu_scan_en_out] => :tcu_scan_en_bfg_8_unused

  instance :buf_sct0_stall, BuffMacroDbuff16xRep1StackNoneWidth1
  port :sctag0_pcx_stall_pq => [:buf_sct0_stall, :din]
  port [:buf_sct0_stall, :dout] => :sctag0_pcx_stall_pq_buf

  instance :bfg0, PcxBfgDp
  port [:bfg0, :pcx_spc_grant_px] => :bfg0_pcx_spc_grant_px
  port :bfg0_pcx_spc_grant_pa => [:bfg0, :pcx_spc_grant_pa]
  port :tcu_scan_en_bfd_lt => [:bfg0, :tcu_scan_en]
  port :l2clk => [:bfg0, :l2clk]
  port :bfg0_scanin => [:bfg0, :scan_in]
  port :tcu_pce_ov_bfd_lt => [:bfg0, :tcu_pce_ov]
  port :ccx_aclk_bfd_lt => [:bfg0, :ccx_aclk]
  port :ccx_bclk_bfd_lt => [:bfg0, :ccx_bclk]
  port [:bfg0, :scan_out] => :bfg0_scanout
  port [:bfg0, :ccx_aclk_out] => :ccx_aclk_bfg_0_unused
  port [:bfg0, :ccx_bclk_out] => :ccx_bclk_bfg_0_unused
  port [:bfg0, :tcu_pce_ov_out] => :tcu_pce_ov_bfg_0_unused
  port [:bfg0, :tcu_scan_en_out] => :tcu_scan_en_bfg_0_unused

  instance :buf_sct1_stall, BuffMacroDbuff16xRep1StackNoneWidth1
  port :sctag1_pcx_stall_pq => [:buf_sct1_stall, :din]
  port [:buf_sct1_stall, :dout] => :sctag1_pcx_stall_pq_buf

  instance :bfg1, PcxBfgDp
  port [:bfg1, :pcx_spc_grant_px] => :bfg1_pcx_spc_grant_px
  port :bfg1_pcx_spc_grant_pa => [:bfg1, :pcx_spc_grant_pa]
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

  instance :buf_sct2_stall, BuffMacroDbuff16xRep1StackNoneWidth1
  port :sctag2_pcx_stall_pq => [:buf_sct2_stall, :din]
  port [:buf_sct2_stall, :dout] => :sctag2_pcx_stall_pq_buf

  instance :bfg2, PcxBfgDp
  port [:bfg2, :pcx_spc_grant_px] => :bfg2_pcx_spc_grant_px
  port :bfg2_pcx_spc_grant_pa => [:bfg2, :pcx_spc_grant_pa]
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

  instance :buf_sct3_stall, BuffMacroDbuff16xRep1StackNoneWidth1
  port :sctag3_pcx_stall_pq => [:buf_sct3_stall, :din]
  port [:buf_sct3_stall, :dout] => :sctag3_pcx_stall_pq_buf

  instance :bfg3, PcxBfgDp
  port [:bfg3, :pcx_spc_grant_px] => :bfg3_pcx_spc_grant_px
  port :bfg3_pcx_spc_grant_pa => [:bfg3, :pcx_spc_grant_pa]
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

  instance :buf_sct4_stall, BuffMacroDbuff16xRep1StackNoneWidth1
  port :sctag4_pcx_stall_pq => [:buf_sct4_stall, :din]
  port [:buf_sct4_stall, :dout] => :sctag4_pcx_stall_pq_buf

  instance :bfg4, PcxBfgDp
  port [:bfg4, :pcx_spc_grant_px] => :bfg4_pcx_spc_grant_px
  port :bfg4_pcx_spc_grant_pa => [:bfg4, :pcx_spc_grant_pa]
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

  instance :buf_sct5_stall, BuffMacroDbuff16xRep1StackNoneWidth1
  port :sctag5_pcx_stall_pq => [:buf_sct5_stall, :din]
  port [:buf_sct5_stall, :dout] => :sctag5_pcx_stall_pq_buf

  instance :bfg5, PcxBfgDp
  port [:bfg5, :pcx_spc_grant_px] => :bfg5_pcx_spc_grant_px
  port :bfg5_pcx_spc_grant_pa => [:bfg5, :pcx_spc_grant_pa]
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

  instance :buf_sct6_stall, BuffMacroDbuff16xRep1StackNoneWidth1
  port :sctag6_pcx_stall_pq => [:buf_sct6_stall, :din]
  port [:buf_sct6_stall, :dout] => :sctag6_pcx_stall_pq_buf

  instance :bfg6, PcxBfgDp
  port [:bfg6, :pcx_spc_grant_px] => :bfg6_pcx_spc_grant_px
  port :bfg6_pcx_spc_grant_pa => [:bfg6, :pcx_spc_grant_pa]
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

  instance :buf_sct7_stall, BuffMacroDbuff16xRep1StackNoneWidth1
  port :sctag7_pcx_stall_pq => [:buf_sct7_stall, :din]
  port [:buf_sct7_stall, :dout] => :sctag7_pcx_stall_pq_buf

  instance :bfg7, PcxBfgDp
  port [:bfg7, :pcx_spc_grant_px] => :bfg7_pcx_spc_grant_px
  port :bfg7_pcx_spc_grant_pa => [:bfg7, :pcx_spc_grant_pa]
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

  instance :i_bufq_spc0_l, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc0_l_din => [:i_bufq_spc0_l, :din]
  port [:i_bufq_spc0_l, :dout] => :i_bufq_spc0_l_dout

  instance :i_bufq_spc0_r, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc0_r_din => [:i_bufq_spc0_r, :din]
  port [:i_bufq_spc0_r, :dout] => :i_bufq_spc0_r_dout

  instance :i_bufq_spc1_l, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc1_l_din => [:i_bufq_spc1_l, :din]
  port [:i_bufq_spc1_l, :dout] => :i_bufq_spc1_l_dout

  instance :i_bufq_spc1_r, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc1_r_din => [:i_bufq_spc1_r, :din]
  port [:i_bufq_spc1_r, :dout] => :i_bufq_spc1_r_dout

  instance :i_bufq_spc2_l, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc2_l_din => [:i_bufq_spc2_l, :din]
  port [:i_bufq_spc2_l, :dout] => :i_bufq_spc2_l_dout

  instance :i_bufq_spc2_r, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc2_r_din => [:i_bufq_spc2_r, :din]
  port [:i_bufq_spc2_r, :dout] => :i_bufq_spc2_r_dout

  instance :i_bufq_spc3_l, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc3_l_din => [:i_bufq_spc3_l, :din]
  port [:i_bufq_spc3_l, :dout] => :i_bufq_spc3_l_dout

  instance :i_bufq_spc3_r, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc3_r_din => [:i_bufq_spc3_r, :din]
  port [:i_bufq_spc3_r, :dout] => :i_bufq_spc3_r_dout

  instance :i_bufq_spc4_l, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc4_l_din => [:i_bufq_spc4_l, :din]
  port [:i_bufq_spc4_l, :dout] => :i_bufq_spc4_l_dout

  instance :i_bufq_spc4_r, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc4_r_din => [:i_bufq_spc4_r, :din]
  port [:i_bufq_spc4_r, :dout] => :i_bufq_spc4_r_dout

  instance :i_bufq_spc5_l, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc5_l_din => [:i_bufq_spc5_l, :din]
  port [:i_bufq_spc5_l, :dout] => :i_bufq_spc5_l_dout

  instance :i_bufq_spc5_r, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc5_r_din => [:i_bufq_spc5_r, :din]
  port [:i_bufq_spc5_r, :dout] => :i_bufq_spc5_r_dout

  instance :i_bufq_spc6_l, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc6_l_din => [:i_bufq_spc6_l, :din]
  port [:i_bufq_spc6_l, :dout] => :i_bufq_spc6_l_dout

  instance :i_bufq_spc6_r, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc6_r_din => [:i_bufq_spc6_r, :din]
  port [:i_bufq_spc6_r, :dout] => :i_bufq_spc6_r_dout

  instance :i_bufq_spc7_l, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc7_l_din => [:i_bufq_spc7_l, :din]
  port [:i_bufq_spc7_l, :dout] => :i_bufq_spc7_l_dout

  instance :i_bufq_spc7_r, BuffMacroDbuff48xRep1StackNoneWidth18
  port :i_bufq_spc7_r_din => [:i_bufq_spc7_r, :din]
  port [:i_bufq_spc7_r, :dout] => :i_bufq_spc7_r_dout

  instance :i_bufd_spc0_1, BuffMacroDbuff40xRep1Stack130cWidth130
  port :spc0_pcx_data_pa => [:i_bufd_spc0_1, :din]
  port [:i_bufd_spc0_1, :dout] => :i_bufd_spc0_1_dout

  instance :i_bufd_spc1_1, BuffMacroDbuff40xRep1Stack130cWidth130
  port :spc1_pcx_data_pa => [:i_bufd_spc1_1, :din]
  port [:i_bufd_spc1_1, :dout] => :i_bufd_spc1_1_dout

  instance :i_bufd_spc2_1, BuffMacroDbuff40xRep1Stack130cWidth130
  port :spc2_pcx_data_pa => [:i_bufd_spc2_1, :din]
  port [:i_bufd_spc2_1, :dout] => :i_bufd_spc2_1_dout

  instance :i_bufd_spc3_1, BuffMacroDbuff40xRep1Stack130cWidth130
  port :spc3_pcx_data_pa => [:i_bufd_spc3_1, :din]
  port [:i_bufd_spc3_1, :dout] => :i_bufd_spc3_1_dout

  instance :i_bufd_spc4_1, BuffMacroDbuff40xRep1Stack130cWidth130
  port :spc4_pcx_data_pa => [:i_bufd_spc4_1, :din]
  port [:i_bufd_spc4_1, :dout] => :i_bufd_spc4_1_dout

  instance :i_bufd_spc5_1, BuffMacroDbuff40xRep1Stack130cWidth130
  port :spc5_pcx_data_pa => [:i_bufd_spc5_1, :din]
  port [:i_bufd_spc5_1, :dout] => :i_bufd_spc5_1_dout

  instance :i_bufd_spc6_1, BuffMacroDbuff40xRep1Stack130cWidth130
  port :spc6_pcx_data_pa => [:i_bufd_spc6_1, :din]
  port [:i_bufd_spc6_1, :dout] => :i_bufd_spc6_1_dout

  instance :i_bufd_spc7_1, BuffMacroDbuff40xRep1Stack130cWidth130
  port :spc7_pcx_data_pa => [:i_bufd_spc7_1, :din]
  port [:i_bufd_spc7_1, :dout] => :i_bufd_spc7_1_dout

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

  instance :pcx_dpa, PcxDpa
  port [:pcx_dpa, :pcx_io_data_x_] => :pcx_dpa_pcx_io_data_x_
  port [:pcx_dpa, :pcx_scache0_data_x_] => :pcx_dpa_pcx_scache0_data_x_
  port [:pcx_dpa, :pcx_scache1_data_x_] => :pcx_dpa_pcx_scache1_data_x_
  port [:pcx_dpa, :pcx_scache2_data_x_] => :pcx_dpa_pcx_scache2_data_x_
  port [:pcx_dpa, :pcx_scache3_data_x_] => :pcx_dpa_pcx_scache3_data_x_
  port [:pcx_dpa, :pcx_scache4_data_x_] => :pcx_dpa_pcx_scache4_data_x_
  port [:pcx_dpa, :pcx_scache5_data_x_] => :pcx_dpa_pcx_scache5_data_x_
  port [:pcx_dpa, :pcx_scache6_data_x_] => :pcx_dpa_pcx_scache6_data_x_
  port [:pcx_dpa, :pcx_scache7_data_x_] => :pcx_dpa_pcx_scache7_data_x_
  port :pcx_dpa_arb0_grant_l_a => [:pcx_dpa, :arb0_grant_l_a]
  port :pcx_dpa_arb0_q0_holdbar_l_a => [:pcx_dpa, :arb0_q0_holdbar_l_a]
  port :pcx_dpa_arb0_qsel0_l_a => [:pcx_dpa, :arb0_qsel0_l_a]
  port :pcx_dpa_arb0_qsel1_l_a => [:pcx_dpa, :arb0_qsel1_l_a]
  port :pcx_dpa_arb0_shift_l_a => [:pcx_dpa, :arb0_shift_l_a]
  port :pcx_dpa_arb1_grant_l_a => [:pcx_dpa, :arb1_grant_l_a]
  port :pcx_dpa_arb1_q0_holdbar_l_a => [:pcx_dpa, :arb1_q0_holdbar_l_a]
  port :pcx_dpa_arb1_qsel0_l_a => [:pcx_dpa, :arb1_qsel0_l_a]
  port :pcx_dpa_arb1_qsel1_l_a => [:pcx_dpa, :arb1_qsel1_l_a]
  port :pcx_dpa_arb1_shift_l_a => [:pcx_dpa, :arb1_shift_l_a]
  port :pcx_dpa_arb2_grant_l_a => [:pcx_dpa, :arb2_grant_l_a]
  port :pcx_dpa_arb2_q0_holdbar_l_a => [:pcx_dpa, :arb2_q0_holdbar_l_a]
  port :pcx_dpa_arb2_qsel0_l_a => [:pcx_dpa, :arb2_qsel0_l_a]
  port :pcx_dpa_arb2_qsel1_l_a => [:pcx_dpa, :arb2_qsel1_l_a]
  port :pcx_dpa_arb2_shift_l_a => [:pcx_dpa, :arb2_shift_l_a]
  port :pcx_dpa_arb3_grant_l_a => [:pcx_dpa, :arb3_grant_l_a]
  port :pcx_dpa_arb3_q0_holdbar_l_a => [:pcx_dpa, :arb3_q0_holdbar_l_a]
  port :pcx_dpa_arb3_qsel0_l_a => [:pcx_dpa, :arb3_qsel0_l_a]
  port :pcx_dpa_arb3_qsel1_l_a => [:pcx_dpa, :arb3_qsel1_l_a]
  port :pcx_dpa_arb3_shift_l_a => [:pcx_dpa, :arb3_shift_l_a]
  port :pcx_dpa_arb4_grant_l_a => [:pcx_dpa, :arb4_grant_l_a]
  port :pcx_dpa_arb4_q0_holdbar_l_a => [:pcx_dpa, :arb4_q0_holdbar_l_a]
  port :pcx_dpa_arb4_qsel0_l_a => [:pcx_dpa, :arb4_qsel0_l_a]
  port :pcx_dpa_arb4_qsel1_l_a => [:pcx_dpa, :arb4_qsel1_l_a]
  port :pcx_dpa_arb4_shift_l_a => [:pcx_dpa, :arb4_shift_l_a]
  port :pcx_dpa_arb5_grant_l_a => [:pcx_dpa, :arb5_grant_l_a]
  port :pcx_dpa_arb5_q0_holdbar_l_a => [:pcx_dpa, :arb5_q0_holdbar_l_a]
  port :pcx_dpa_arb5_qsel0_l_a => [:pcx_dpa, :arb5_qsel0_l_a]
  port :pcx_dpa_arb5_qsel1_l_a => [:pcx_dpa, :arb5_qsel1_l_a]
  port :pcx_dpa_arb5_shift_l_a => [:pcx_dpa, :arb5_shift_l_a]
  port :pcx_dpa_arb6_grant_l_a => [:pcx_dpa, :arb6_grant_l_a]
  port :pcx_dpa_arb6_q0_holdbar_l_a => [:pcx_dpa, :arb6_q0_holdbar_l_a]
  port :pcx_dpa_arb6_qsel0_l_a => [:pcx_dpa, :arb6_qsel0_l_a]
  port :pcx_dpa_arb6_qsel1_l_a => [:pcx_dpa, :arb6_qsel1_l_a]
  port :pcx_dpa_arb6_shift_l_a => [:pcx_dpa, :arb6_shift_l_a]
  port :pcx_dpa_arb7_grant_l_a => [:pcx_dpa, :arb7_grant_l_a]
  port :pcx_dpa_arb7_q0_holdbar_l_a => [:pcx_dpa, :arb7_q0_holdbar_l_a]
  port :pcx_dpa_arb7_qsel0_l_a => [:pcx_dpa, :arb7_qsel0_l_a]
  port :pcx_dpa_arb7_qsel1_l_a => [:pcx_dpa, :arb7_qsel1_l_a]
  port :pcx_dpa_arb7_shift_l_a => [:pcx_dpa, :arb7_shift_l_a]
  port :pcx_dpa_arb8_grant_l_a => [:pcx_dpa, :arb8_grant_l_a]
  port :pcx_dpa_arb8_q0_holdbar_l_a => [:pcx_dpa, :arb8_q0_holdbar_l_a]
  port :pcx_dpa_arb8_qsel0_l_a => [:pcx_dpa, :arb8_qsel0_l_a]
  port :pcx_dpa_arb8_qsel1_l_a => [:pcx_dpa, :arb8_qsel1_l_a]
  port :pcx_dpa_arb8_shift_l_a => [:pcx_dpa, :arb8_shift_l_a]
  port :pcx_dpa_arb0_grant_r_a => [:pcx_dpa, :arb0_grant_r_a]
  port :pcx_dpa_arb0_q0_holdbar_r_a => [:pcx_dpa, :arb0_q0_holdbar_r_a]
  port :pcx_dpa_arb0_qsel0_r_a => [:pcx_dpa, :arb0_qsel0_r_a]
  port :pcx_dpa_arb0_qsel1_r_a => [:pcx_dpa, :arb0_qsel1_r_a]
  port :pcx_dpa_arb0_shift_r_a => [:pcx_dpa, :arb0_shift_r_a]
  port :pcx_dpa_arb1_grant_r_a => [:pcx_dpa, :arb1_grant_r_a]
  port :pcx_dpa_arb1_q0_holdbar_r_a => [:pcx_dpa, :arb1_q0_holdbar_r_a]
  port :pcx_dpa_arb1_qsel0_r_a => [:pcx_dpa, :arb1_qsel0_r_a]
  port :pcx_dpa_arb1_qsel1_r_a => [:pcx_dpa, :arb1_qsel1_r_a]
  port :pcx_dpa_arb1_shift_r_a => [:pcx_dpa, :arb1_shift_r_a]
  port :pcx_dpa_arb2_grant_r_a => [:pcx_dpa, :arb2_grant_r_a]
  port :pcx_dpa_arb2_q0_holdbar_r_a => [:pcx_dpa, :arb2_q0_holdbar_r_a]
  port :pcx_dpa_arb2_qsel0_r_a => [:pcx_dpa, :arb2_qsel0_r_a]
  port :pcx_dpa_arb2_qsel1_r_a => [:pcx_dpa, :arb2_qsel1_r_a]
  port :pcx_dpa_arb2_shift_r_a => [:pcx_dpa, :arb2_shift_r_a]
  port :pcx_dpa_arb3_grant_r_a => [:pcx_dpa, :arb3_grant_r_a]
  port :pcx_dpa_arb3_q0_holdbar_r_a => [:pcx_dpa, :arb3_q0_holdbar_r_a]
  port :pcx_dpa_arb3_qsel0_r_a => [:pcx_dpa, :arb3_qsel0_r_a]
  port :pcx_dpa_arb3_qsel1_r_a => [:pcx_dpa, :arb3_qsel1_r_a]
  port :pcx_dpa_arb3_shift_r_a => [:pcx_dpa, :arb3_shift_r_a]
  port :pcx_dpa_arb4_grant_r_a => [:pcx_dpa, :arb4_grant_r_a]
  port :pcx_dpa_arb4_q0_holdbar_r_a => [:pcx_dpa, :arb4_q0_holdbar_r_a]
  port :pcx_dpa_arb4_qsel0_r_a => [:pcx_dpa, :arb4_qsel0_r_a]
  port :pcx_dpa_arb4_qsel1_r_a => [:pcx_dpa, :arb4_qsel1_r_a]
  port :pcx_dpa_arb4_shift_r_a => [:pcx_dpa, :arb4_shift_r_a]
  port :pcx_dpa_arb5_grant_r_a => [:pcx_dpa, :arb5_grant_r_a]
  port :pcx_dpa_arb5_q0_holdbar_r_a => [:pcx_dpa, :arb5_q0_holdbar_r_a]
  port :pcx_dpa_arb5_qsel0_r_a => [:pcx_dpa, :arb5_qsel0_r_a]
  port :pcx_dpa_arb5_qsel1_r_a => [:pcx_dpa, :arb5_qsel1_r_a]
  port :pcx_dpa_arb5_shift_r_a => [:pcx_dpa, :arb5_shift_r_a]
  port :pcx_dpa_arb6_grant_r_a => [:pcx_dpa, :arb6_grant_r_a]
  port :pcx_dpa_arb6_q0_holdbar_r_a => [:pcx_dpa, :arb6_q0_holdbar_r_a]
  port :pcx_dpa_arb6_qsel0_r_a => [:pcx_dpa, :arb6_qsel0_r_a]
  port :pcx_dpa_arb6_qsel1_r_a => [:pcx_dpa, :arb6_qsel1_r_a]
  port :pcx_dpa_arb6_shift_r_a => [:pcx_dpa, :arb6_shift_r_a]
  port :pcx_dpa_arb7_grant_r_a => [:pcx_dpa, :arb7_grant_r_a]
  port :pcx_dpa_arb7_q0_holdbar_r_a => [:pcx_dpa, :arb7_q0_holdbar_r_a]
  port :pcx_dpa_arb7_qsel0_r_a => [:pcx_dpa, :arb7_qsel0_r_a]
  port :pcx_dpa_arb7_qsel1_r_a => [:pcx_dpa, :arb7_qsel1_r_a]
  port :pcx_dpa_arb7_shift_r_a => [:pcx_dpa, :arb7_shift_r_a]
  port :pcx_dpa_arb8_grant_r_a => [:pcx_dpa, :arb8_grant_r_a]
  port :pcx_dpa_arb8_q0_holdbar_r_a => [:pcx_dpa, :arb8_q0_holdbar_r_a]
  port :pcx_dpa_arb8_qsel0_r_a => [:pcx_dpa, :arb8_qsel0_r_a]
  port :pcx_dpa_arb8_qsel1_r_a => [:pcx_dpa, :arb8_qsel1_r_a]
  port :pcx_dpa_arb8_shift_r_a => [:pcx_dpa, :arb8_shift_r_a]
  port :spc0_pcx_data_a => [:pcx_dpa, :spc0_pcx_data_a]
  port :spc1_pcx_data_a => [:pcx_dpa, :spc1_pcx_data_a]
  port :spc2_pcx_data_a => [:pcx_dpa, :spc2_pcx_data_a]
  port :spc3_pcx_data_a => [:pcx_dpa, :spc3_pcx_data_a]
  port :spc4_pcx_data_a => [:pcx_dpa, :spc4_pcx_data_a]
  port :spc5_pcx_data_a => [:pcx_dpa, :spc5_pcx_data_a]
  port :spc6_pcx_data_a => [:pcx_dpa, :spc6_pcx_data_a]
  port :spc7_pcx_data_a => [:pcx_dpa, :spc7_pcx_data_a]
  port :l2clk => [:pcx_dpa, :l2clk]
  port :pcx_dpa_scanin => [:pcx_dpa, :scan_in]
  port :tcu_pce_ov_dpa_t => [:pcx_dpa, :tcu_pce_ov_t]
  port :tcu_scan_en_dpa_t => [:pcx_dpa, :tcu_scan_en_t]
  port :ccx_aclk_dpa_t => [:pcx_dpa, :ccx_aclk_t]
  port :ccx_bclk_dpa_t => [:pcx_dpa, :ccx_bclk_t]
  port :tcu_pce_ov_dpa_b => [:pcx_dpa, :tcu_pce_ov_b]
  port :tcu_scan_en_dpa_b => [:pcx_dpa, :tcu_scan_en_b]
  port :ccx_aclk_dpa_b => [:pcx_dpa, :ccx_aclk_b]
  port :ccx_bclk_dpa_b => [:pcx_dpa, :ccx_bclk_b]
  port [:pcx_dpa, :scan_out] => :pcx_dpa_scanout

  instance :bfd_io, PcxBfdDp
  port [:bfd_io, :pcx_sctag_data_px2] => :bfd_io_pcx_sctag_data_px2
  port :pcx_fpio_data_x_l => [:bfd_io, :pcx_scache_data_px_]
  port :tcu_scan_en_bfd_0 => [:bfd_io, :tcu_scan_en]
  port :l2clk => [:bfd_io, :l2clk]
  port :bfd_io_scanin => [:bfd_io, :scan_in]
  port :tcu_pce_ov_bfd_0 => [:bfd_io, :tcu_pce_ov]
  port :ccx_aclk_bfd_0 => [:bfd_io, :ccx_aclk]
  port :ccx_bclk_bfd_0 => [:bfd_io, :ccx_bclk]
  port [:bfd_io, :scan_out] => :bfd_io_scanout
  port [:bfd_io, :ccx_aclk_out] => :ccx_aclk_bfd_lt
  port [:bfd_io, :ccx_bclk_out] => :ccx_bclk_bfd_lt
  port [:bfd_io, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_lt
  port [:bfd_io, :tcu_scan_en_out] => :tcu_scan_en_bfd_lt

  instance :bfd0, PcxBfdDp
  port [:bfd0, :pcx_sctag_data_px2] => :bfd0_pcx_sctag_data_px2
  port :pcx_scache0_data_x_l => [:bfd0, :pcx_scache_data_px_]
  port :tcu_scan_en_bfd_1 => [:bfd0, :tcu_scan_en]
  port :l2clk => [:bfd0, :l2clk]
  port :bfd0_scanin => [:bfd0, :scan_in]
  port :tcu_pce_ov_bfd_1 => [:bfd0, :tcu_pce_ov]
  port :ccx_aclk_bfd_1 => [:bfd0, :ccx_aclk]
  port :ccx_bclk_bfd_1 => [:bfd0, :ccx_bclk]
  port [:bfd0, :scan_out] => :bfd0_scanout
  port [:bfd0, :ccx_aclk_out] => :ccx_aclk_bfd_0
  port [:bfd0, :ccx_bclk_out] => :ccx_bclk_bfd_0
  port [:bfd0, :tcu_pce_ov_out] => :tcu_pce_ov_bfd_0
  port [:bfd0, :tcu_scan_en_out] => :tcu_scan_en_bfd_0

  instance :ob_0, PcxOb1Dp
  port [:ob_0, :pcx_sctag_data_px2] => :ob_0_pcx_sctag_data_px2
  port :pcx_sctag0_data_px2_prebuf => [:ob_0, :pcx_sctag_data_px2_prebuf]

  instance :bfd1, PcxBfdDp
  port [:bfd1, :pcx_sctag_data_px2] => :bfd1_pcx_sctag_data_px2
  port :pcx_scache1_data_x_l => [:bfd1, :pcx_scache_data_px_]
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

  instance :ob_1, PcxOb1Dp
  port [:ob_1, :pcx_sctag_data_px2] => :ob_1_pcx_sctag_data_px2
  port :pcx_sctag1_data_px2_prebuf => [:ob_1, :pcx_sctag_data_px2_prebuf]

  instance :bfd2, PcxBfdDp
  port [:bfd2, :pcx_sctag_data_px2] => :bfd2_pcx_sctag_data_px2
  port :pcx_scache2_data_x_l => [:bfd2, :pcx_scache_data_px_]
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

  instance :ob_2, PcxOb1Dp
  port [:ob_2, :pcx_sctag_data_px2] => :ob_2_pcx_sctag_data_px2
  port :pcx_sctag2_data_px2_prebuf => [:ob_2, :pcx_sctag_data_px2_prebuf]

  instance :bfd3, PcxBfdDp
  port [:bfd3, :pcx_sctag_data_px2] => :bfd3_pcx_sctag_data_px2
  port :pcx_scache3_data_x_l => [:bfd3, :pcx_scache_data_px_]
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

  instance :ob_3, PcxOb1Dp
  port [:ob_3, :pcx_sctag_data_px2] => :ob_3_pcx_sctag_data_px2
  port :pcx_sctag3_data_px2_prebuf => [:ob_3, :pcx_sctag_data_px2_prebuf]

  instance :bfd4, PcxBfdDp
  port [:bfd4, :pcx_sctag_data_px2] => :bfd4_pcx_sctag_data_px2
  port :pcx_scache4_data_x_l => [:bfd4, :pcx_scache_data_px_]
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

  instance :ob_4, PcxOb1Dp
  port [:ob_4, :pcx_sctag_data_px2] => :ob_4_pcx_sctag_data_px2
  port :pcx_sctag4_data_px2_prebuf => [:ob_4, :pcx_sctag_data_px2_prebuf]

  instance :bfd5, PcxBfdDp
  port [:bfd5, :pcx_sctag_data_px2] => :bfd5_pcx_sctag_data_px2
  port :pcx_scache5_data_x_l => [:bfd5, :pcx_scache_data_px_]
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

  instance :ob_5, PcxOb1Dp
  port [:ob_5, :pcx_sctag_data_px2] => :ob_5_pcx_sctag_data_px2
  port :pcx_sctag5_data_px2_prebuf => [:ob_5, :pcx_sctag_data_px2_prebuf]

  instance :bfd6, PcxBfdDp
  port [:bfd6, :pcx_sctag_data_px2] => :bfd6_pcx_sctag_data_px2
  port :pcx_scache6_data_x_l => [:bfd6, :pcx_scache_data_px_]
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

  instance :ob_6, PcxOb1Dp
  port [:ob_6, :pcx_sctag_data_px2] => :ob_6_pcx_sctag_data_px2
  port :pcx_sctag6_data_px2_prebuf => [:ob_6, :pcx_sctag_data_px2_prebuf]

  instance :bfd7, PcxBfdDp
  port [:bfd7, :pcx_sctag_data_px2] => :bfd7_pcx_sctag_data_px2
  port :pcx_scache7_data_x_l => [:bfd7, :pcx_scache_data_px_]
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

  instance :ob_7, PcxOb1Dp
  port [:ob_7, :pcx_sctag_data_px2] => :ob_7_pcx_sctag_data_px2
  port :pcx_sctag7_data_px2_prebuf => [:ob_7, :pcx_sctag_data_px2_prebuf]

  instance :i_bufq_l_spc0, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_l_spc0_din => [:i_bufq_l_spc0, :din]
  port [:i_bufq_l_spc0, :dout] => :i_bufq_l_spc0_dout

  instance :i_bufq_l_spc1, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_l_spc1_din => [:i_bufq_l_spc1, :din]
  port [:i_bufq_l_spc1, :dout] => :i_bufq_l_spc1_dout

  instance :i_bufq_l_spc2, BuffMacroDbuff48xRep1Stack20rWidth20
  port :i_bufq_l_spc2_din => [:i_bufq_l_spc2, :din]
  port [:i_bufq_l_spc2, :dout] => :i_bufq_l_spc2_dout

  instance :i_bufq_l_spc3, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_l_spc3_din => [:i_bufq_l_spc3, :din]
  port [:i_bufq_l_spc3, :dout] => :i_bufq_l_spc3_dout

  instance :i_bufq_l_spc4, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_l_spc4_din => [:i_bufq_l_spc4, :din]
  port [:i_bufq_l_spc4, :dout] => :i_bufq_l_spc4_dout

  instance :i_bufq_l_spc5, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_l_spc5_din => [:i_bufq_l_spc5, :din]
  port [:i_bufq_l_spc5, :dout] => :i_bufq_l_spc5_dout

  instance :i_bufq_l_spc6, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_l_spc6_din => [:i_bufq_l_spc6, :din]
  port [:i_bufq_l_spc6, :dout] => :i_bufq_l_spc6_dout

  instance :i_bufq_l_spc7, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_l_spc7_din => [:i_bufq_l_spc7, :din]
  port [:i_bufq_l_spc7, :dout] => :i_bufq_l_spc7_dout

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

  instance :pcx_arbl0, CcxArb
  port [:pcx_arbl0, :arb_grant_a] => :pcx_arbl0_arb_grant_a
  port [:pcx_arbl0, :arb_q0_holdbar_a] => :pcx_arbl0_arb_q0_holdbar_a
  port [:pcx_arbl0, :arb_qsel0_a] => :pcx_arbl0_arb_qsel0_a
  port [:pcx_arbl0, :arb_qsel1_a] => :pcx_arbl0_arb_qsel1_a
  port [:pcx_arbl0, :arb_shift_a] => :pcx_arbl0_arb_shift_a
  port [:pcx_arbl0, :arb_src0_grant_a] => :pcx_arbl0_arb_src0_grant_a
  port [:pcx_arbl0, :arb_src1_grant_a] => :pcx_arbl0_arb_src1_grant_a
  port [:pcx_arbl0, :arb_src2_grant_a] => :pcx_arbl0_arb_src2_grant_a
  port [:pcx_arbl0, :arb_src3_grant_a] => :pcx_arbl0_arb_src3_grant_a
  port [:pcx_arbl0, :arb_src4_grant_a] => :pcx_arbl0_arb_src4_grant_a
  port [:pcx_arbl0, :arb_src5_grant_a] => :pcx_arbl0_arb_src5_grant_a
  port [:pcx_arbl0, :arb_src6_grant_a] => :pcx_arbl0_arb_src6_grant_a
  port [:pcx_arbl0, :arb_src7_grant_a] => :pcx_arbl0_arb_src7_grant_a
  port [:pcx_arbl0, :arb_src8_grant_a] => :arb0_src8_grant_l_unused
  port [:pcx_arbl0, :ccx_dest_atom_a] => :pcx_sctag0_atm_a
  port [:pcx_arbl0, :ccx_dest_data_rdy_a] => :pcx_sctag0_data_rdy_a
  port :pcx_arbl0_src0_arb_atom_q => [:pcx_arbl0, :src0_arb_atom_q]
  port :pcx_arbl0_src0_arb_req_q => [:pcx_arbl0, :src0_arb_req_q]
  port :pcx_arbl0_src1_arb_atom_q => [:pcx_arbl0, :src1_arb_atom_q]
  port :pcx_arbl0_src1_arb_req_q => [:pcx_arbl0, :src1_arb_req_q]
  port :pcx_arbl0_src2_arb_atom_q => [:pcx_arbl0, :src2_arb_atom_q]
  port :pcx_arbl0_src2_arb_req_q => [:pcx_arbl0, :src2_arb_req_q]
  port :pcx_arbl0_src3_arb_atom_q => [:pcx_arbl0, :src3_arb_atom_q]
  port :pcx_arbl0_src3_arb_req_q => [:pcx_arbl0, :src3_arb_req_q]
  port :pcx_arbl0_src4_arb_atom_q => [:pcx_arbl0, :src4_arb_atom_q]
  port :pcx_arbl0_src4_arb_req_q => [:pcx_arbl0, :src4_arb_req_q]
  port :pcx_arbl0_src5_arb_atom_q => [:pcx_arbl0, :src5_arb_atom_q]
  port :pcx_arbl0_src5_arb_req_q => [:pcx_arbl0, :src5_arb_req_q]
  port :pcx_arbl0_src6_arb_atom_q => [:pcx_arbl0, :src6_arb_atom_q]
  port :pcx_arbl0_src6_arb_req_q => [:pcx_arbl0, :src6_arb_req_q]
  port :pcx_arbl0_src7_arb_atom_q => [:pcx_arbl0, :src7_arb_atom_q]
  port :pcx_arbl0_src7_arb_req_q => [:pcx_arbl0, :src7_arb_req_q]
  port :pcx_arbl0_src8_arb_atom_q => [:pcx_arbl0, :src8_arb_atom_q]
  port :pcx_arbl0_src8_arb_req_q => [:pcx_arbl0, :src8_arb_req_q]
  port :sctag0_pcx_stall_lq_d1 => [:pcx_arbl0, :stall_q_d1]
  port :tcu_scan_en_arb_lt => [:pcx_arbl0, :tcu_scan_en]
  port :l2clk => [:pcx_arbl0, :l2clk]
  port :pcx_arbl0_scanin => [:pcx_arbl0, :scan_in]
  port :tcu_pce_ov_arb_lt => [:pcx_arbl0, :tcu_pce_ov]
  port :ccx_aclk_arb_lt => [:pcx_arbl0, :ccx_aclk]
  port :ccx_bclk_arb_lt => [:pcx_arbl0, :ccx_bclk]
  port [:pcx_arbl0, :scan_out] => :pcx_arbl0_scanout

  instance :pcx_arbl1, CcxArb
  port [:pcx_arbl1, :arb_grant_a] => :pcx_arbl1_arb_grant_a
  port [:pcx_arbl1, :arb_q0_holdbar_a] => :pcx_arbl1_arb_q0_holdbar_a
  port [:pcx_arbl1, :arb_qsel0_a] => :pcx_arbl1_arb_qsel0_a
  port [:pcx_arbl1, :arb_qsel1_a] => :pcx_arbl1_arb_qsel1_a
  port [:pcx_arbl1, :arb_shift_a] => :pcx_arbl1_arb_shift_a
  port [:pcx_arbl1, :arb_src0_grant_a] => :pcx_arbl1_arb_src0_grant_a
  port [:pcx_arbl1, :arb_src1_grant_a] => :pcx_arbl1_arb_src1_grant_a
  port [:pcx_arbl1, :arb_src2_grant_a] => :pcx_arbl1_arb_src2_grant_a
  port [:pcx_arbl1, :arb_src3_grant_a] => :pcx_arbl1_arb_src3_grant_a
  port [:pcx_arbl1, :arb_src4_grant_a] => :pcx_arbl1_arb_src4_grant_a
  port [:pcx_arbl1, :arb_src5_grant_a] => :pcx_arbl1_arb_src5_grant_a
  port [:pcx_arbl1, :arb_src6_grant_a] => :pcx_arbl1_arb_src6_grant_a
  port [:pcx_arbl1, :arb_src7_grant_a] => :pcx_arbl1_arb_src7_grant_a
  port [:pcx_arbl1, :arb_src8_grant_a] => :arb1_src8_grant_l_unused
  port [:pcx_arbl1, :ccx_dest_atom_a] => :pcx_sctag1_atm_a
  port [:pcx_arbl1, :ccx_dest_data_rdy_a] => :pcx_sctag1_data_rdy_a
  port :pcx_arbl1_src0_arb_atom_q => [:pcx_arbl1, :src0_arb_atom_q]
  port :pcx_arbl1_src0_arb_req_q => [:pcx_arbl1, :src0_arb_req_q]
  port :pcx_arbl1_src1_arb_atom_q => [:pcx_arbl1, :src1_arb_atom_q]
  port :pcx_arbl1_src1_arb_req_q => [:pcx_arbl1, :src1_arb_req_q]
  port :pcx_arbl1_src2_arb_atom_q => [:pcx_arbl1, :src2_arb_atom_q]
  port :pcx_arbl1_src2_arb_req_q => [:pcx_arbl1, :src2_arb_req_q]
  port :pcx_arbl1_src3_arb_atom_q => [:pcx_arbl1, :src3_arb_atom_q]
  port :pcx_arbl1_src3_arb_req_q => [:pcx_arbl1, :src3_arb_req_q]
  port :pcx_arbl1_src4_arb_atom_q => [:pcx_arbl1, :src4_arb_atom_q]
  port :pcx_arbl1_src4_arb_req_q => [:pcx_arbl1, :src4_arb_req_q]
  port :pcx_arbl1_src5_arb_atom_q => [:pcx_arbl1, :src5_arb_atom_q]
  port :pcx_arbl1_src5_arb_req_q => [:pcx_arbl1, :src5_arb_req_q]
  port :pcx_arbl1_src6_arb_atom_q => [:pcx_arbl1, :src6_arb_atom_q]
  port :pcx_arbl1_src6_arb_req_q => [:pcx_arbl1, :src6_arb_req_q]
  port :pcx_arbl1_src7_arb_atom_q => [:pcx_arbl1, :src7_arb_atom_q]
  port :pcx_arbl1_src7_arb_req_q => [:pcx_arbl1, :src7_arb_req_q]
  port :pcx_arbl1_src8_arb_atom_q => [:pcx_arbl1, :src8_arb_atom_q]
  port :pcx_arbl1_src8_arb_req_q => [:pcx_arbl1, :src8_arb_req_q]
  port :sctag1_pcx_stall_lq_d1 => [:pcx_arbl1, :stall_q_d1]
  port :tcu_scan_en_arb_lt => [:pcx_arbl1, :tcu_scan_en]
  port :l2clk => [:pcx_arbl1, :l2clk]
  port :pcx_arbl1_scanin => [:pcx_arbl1, :scan_in]
  port :tcu_pce_ov_arb_lt => [:pcx_arbl1, :tcu_pce_ov]
  port :ccx_aclk_arb_lt => [:pcx_arbl1, :ccx_aclk]
  port :ccx_bclk_arb_lt => [:pcx_arbl1, :ccx_bclk]
  port [:pcx_arbl1, :scan_out] => :pcx_arbl1_scanout

  instance :pcx_arbl2, CcxArb
  port [:pcx_arbl2, :arb_grant_a] => :pcx_arbl2_arb_grant_a
  port [:pcx_arbl2, :arb_q0_holdbar_a] => :pcx_arbl2_arb_q0_holdbar_a
  port [:pcx_arbl2, :arb_qsel0_a] => :pcx_arbl2_arb_qsel0_a
  port [:pcx_arbl2, :arb_qsel1_a] => :pcx_arbl2_arb_qsel1_a
  port [:pcx_arbl2, :arb_shift_a] => :pcx_arbl2_arb_shift_a
  port [:pcx_arbl2, :arb_src0_grant_a] => :pcx_arbl2_arb_src0_grant_a
  port [:pcx_arbl2, :arb_src1_grant_a] => :pcx_arbl2_arb_src1_grant_a
  port [:pcx_arbl2, :arb_src2_grant_a] => :pcx_arbl2_arb_src2_grant_a
  port [:pcx_arbl2, :arb_src3_grant_a] => :pcx_arbl2_arb_src3_grant_a
  port [:pcx_arbl2, :arb_src4_grant_a] => :pcx_arbl2_arb_src4_grant_a
  port [:pcx_arbl2, :arb_src5_grant_a] => :pcx_arbl2_arb_src5_grant_a
  port [:pcx_arbl2, :arb_src6_grant_a] => :pcx_arbl2_arb_src6_grant_a
  port [:pcx_arbl2, :arb_src7_grant_a] => :pcx_arbl2_arb_src7_grant_a
  port [:pcx_arbl2, :arb_src8_grant_a] => :arb2_src8_grant_l_unused
  port [:pcx_arbl2, :ccx_dest_atom_a] => :pcx_sctag2_atm_a
  port [:pcx_arbl2, :ccx_dest_data_rdy_a] => :pcx_sctag2_data_rdy_a
  port :pcx_arbl2_src0_arb_atom_q => [:pcx_arbl2, :src0_arb_atom_q]
  port :pcx_arbl2_src0_arb_req_q => [:pcx_arbl2, :src0_arb_req_q]
  port :pcx_arbl2_src1_arb_atom_q => [:pcx_arbl2, :src1_arb_atom_q]
  port :pcx_arbl2_src1_arb_req_q => [:pcx_arbl2, :src1_arb_req_q]
  port :pcx_arbl2_src2_arb_atom_q => [:pcx_arbl2, :src2_arb_atom_q]
  port :pcx_arbl2_src2_arb_req_q => [:pcx_arbl2, :src2_arb_req_q]
  port :pcx_arbl2_src3_arb_atom_q => [:pcx_arbl2, :src3_arb_atom_q]
  port :pcx_arbl2_src3_arb_req_q => [:pcx_arbl2, :src3_arb_req_q]
  port :pcx_arbl2_src4_arb_atom_q => [:pcx_arbl2, :src4_arb_atom_q]
  port :pcx_arbl2_src4_arb_req_q => [:pcx_arbl2, :src4_arb_req_q]
  port :pcx_arbl2_src5_arb_atom_q => [:pcx_arbl2, :src5_arb_atom_q]
  port :pcx_arbl2_src5_arb_req_q => [:pcx_arbl2, :src5_arb_req_q]
  port :pcx_arbl2_src6_arb_atom_q => [:pcx_arbl2, :src6_arb_atom_q]
  port :pcx_arbl2_src6_arb_req_q => [:pcx_arbl2, :src6_arb_req_q]
  port :pcx_arbl2_src7_arb_atom_q => [:pcx_arbl2, :src7_arb_atom_q]
  port :pcx_arbl2_src7_arb_req_q => [:pcx_arbl2, :src7_arb_req_q]
  port :pcx_arbl2_src8_arb_atom_q => [:pcx_arbl2, :src8_arb_atom_q]
  port :pcx_arbl2_src8_arb_req_q => [:pcx_arbl2, :src8_arb_req_q]
  port :sctag2_pcx_stall_lq_d1 => [:pcx_arbl2, :stall_q_d1]
  port :tcu_scan_en_arb_lb => [:pcx_arbl2, :tcu_scan_en]
  port :l2clk => [:pcx_arbl2, :l2clk]
  port :pcx_arbl2_scanin => [:pcx_arbl2, :scan_in]
  port :tcu_pce_ov_arb_lb => [:pcx_arbl2, :tcu_pce_ov]
  port :ccx_aclk_arb_lb => [:pcx_arbl2, :ccx_aclk]
  port :ccx_bclk_arb_lb => [:pcx_arbl2, :ccx_bclk]
  port [:pcx_arbl2, :scan_out] => :pcx_arbl2_scanout

  instance :pcx_arbl3, CcxArb
  port [:pcx_arbl3, :arb_grant_a] => :pcx_arbl3_arb_grant_a
  port [:pcx_arbl3, :arb_q0_holdbar_a] => :pcx_arbl3_arb_q0_holdbar_a
  port [:pcx_arbl3, :arb_qsel0_a] => :pcx_arbl3_arb_qsel0_a
  port [:pcx_arbl3, :arb_qsel1_a] => :pcx_arbl3_arb_qsel1_a
  port [:pcx_arbl3, :arb_shift_a] => :pcx_arbl3_arb_shift_a
  port [:pcx_arbl3, :arb_src0_grant_a] => :pcx_arbl3_arb_src0_grant_a
  port [:pcx_arbl3, :arb_src1_grant_a] => :pcx_arbl3_arb_src1_grant_a
  port [:pcx_arbl3, :arb_src2_grant_a] => :pcx_arbl3_arb_src2_grant_a
  port [:pcx_arbl3, :arb_src3_grant_a] => :pcx_arbl3_arb_src3_grant_a
  port [:pcx_arbl3, :arb_src4_grant_a] => :pcx_arbl3_arb_src4_grant_a
  port [:pcx_arbl3, :arb_src5_grant_a] => :pcx_arbl3_arb_src5_grant_a
  port [:pcx_arbl3, :arb_src6_grant_a] => :pcx_arbl3_arb_src6_grant_a
  port [:pcx_arbl3, :arb_src7_grant_a] => :pcx_arbl3_arb_src7_grant_a
  port [:pcx_arbl3, :arb_src8_grant_a] => :arb3_src8_grant_l_unused
  port [:pcx_arbl3, :ccx_dest_atom_a] => :pcx_sctag3_atm_a
  port [:pcx_arbl3, :ccx_dest_data_rdy_a] => :pcx_sctag3_data_rdy_a
  port :pcx_arbl3_src0_arb_atom_q => [:pcx_arbl3, :src0_arb_atom_q]
  port :pcx_arbl3_src0_arb_req_q => [:pcx_arbl3, :src0_arb_req_q]
  port :pcx_arbl3_src1_arb_atom_q => [:pcx_arbl3, :src1_arb_atom_q]
  port :pcx_arbl3_src1_arb_req_q => [:pcx_arbl3, :src1_arb_req_q]
  port :pcx_arbl3_src2_arb_atom_q => [:pcx_arbl3, :src2_arb_atom_q]
  port :pcx_arbl3_src2_arb_req_q => [:pcx_arbl3, :src2_arb_req_q]
  port :pcx_arbl3_src3_arb_atom_q => [:pcx_arbl3, :src3_arb_atom_q]
  port :pcx_arbl3_src3_arb_req_q => [:pcx_arbl3, :src3_arb_req_q]
  port :pcx_arbl3_src4_arb_atom_q => [:pcx_arbl3, :src4_arb_atom_q]
  port :pcx_arbl3_src4_arb_req_q => [:pcx_arbl3, :src4_arb_req_q]
  port :pcx_arbl3_src5_arb_atom_q => [:pcx_arbl3, :src5_arb_atom_q]
  port :pcx_arbl3_src5_arb_req_q => [:pcx_arbl3, :src5_arb_req_q]
  port :pcx_arbl3_src6_arb_atom_q => [:pcx_arbl3, :src6_arb_atom_q]
  port :pcx_arbl3_src6_arb_req_q => [:pcx_arbl3, :src6_arb_req_q]
  port :pcx_arbl3_src7_arb_atom_q => [:pcx_arbl3, :src7_arb_atom_q]
  port :pcx_arbl3_src7_arb_req_q => [:pcx_arbl3, :src7_arb_req_q]
  port :pcx_arbl3_src8_arb_atom_q => [:pcx_arbl3, :src8_arb_atom_q]
  port :pcx_arbl3_src8_arb_req_q => [:pcx_arbl3, :src8_arb_req_q]
  port :sctag3_pcx_stall_lq_d1 => [:pcx_arbl3, :stall_q_d1]
  port :tcu_scan_en_arb_lb => [:pcx_arbl3, :tcu_scan_en]
  port :l2clk => [:pcx_arbl3, :l2clk]
  port :pcx_arbl3_scanin => [:pcx_arbl3, :scan_in]
  port :tcu_pce_ov_arb_lb => [:pcx_arbl3, :tcu_pce_ov]
  port :ccx_aclk_arb_lb => [:pcx_arbl3, :ccx_aclk]
  port :ccx_bclk_arb_lb => [:pcx_arbl3, :ccx_bclk]
  port [:pcx_arbl3, :scan_out] => :pcx_arbl3_scanout

  instance :pcx_arbl4, CcxArb
  port [:pcx_arbl4, :arb_grant_a] => :pcx_arbl4_arb_grant_a
  port [:pcx_arbl4, :arb_q0_holdbar_a] => :pcx_arbl4_arb_q0_holdbar_a
  port [:pcx_arbl4, :arb_qsel0_a] => :pcx_arbl4_arb_qsel0_a
  port [:pcx_arbl4, :arb_qsel1_a] => :pcx_arbl4_arb_qsel1_a
  port [:pcx_arbl4, :arb_shift_a] => :pcx_arbl4_arb_shift_a
  port [:pcx_arbl4, :arb_src0_grant_a] => :pcx_arbl4_arb_src0_grant_a
  port [:pcx_arbl4, :arb_src1_grant_a] => :pcx_arbl4_arb_src1_grant_a
  port [:pcx_arbl4, :arb_src2_grant_a] => :pcx_arbl4_arb_src2_grant_a
  port [:pcx_arbl4, :arb_src3_grant_a] => :pcx_arbl4_arb_src3_grant_a
  port [:pcx_arbl4, :arb_src4_grant_a] => :pcx_arbl4_arb_src4_grant_a
  port [:pcx_arbl4, :arb_src5_grant_a] => :pcx_arbl4_arb_src5_grant_a
  port [:pcx_arbl4, :arb_src6_grant_a] => :pcx_arbl4_arb_src6_grant_a
  port [:pcx_arbl4, :arb_src7_grant_a] => :pcx_arbl4_arb_src7_grant_a
  port [:pcx_arbl4, :arb_src8_grant_a] => :arb4_src8_grant_l_unused
  port [:pcx_arbl4, :ccx_dest_atom_a] => :pcx_sctag4_atm_a_unused
  port [:pcx_arbl4, :ccx_dest_data_rdy_a] => :pcx_sctag4_data_rdy_a_unused
  port :pcx_arbl4_src0_arb_atom_q => [:pcx_arbl4, :src0_arb_atom_q]
  port :pcx_arbl4_src0_arb_req_q => [:pcx_arbl4, :src0_arb_req_q]
  port :pcx_arbl4_src1_arb_atom_q => [:pcx_arbl4, :src1_arb_atom_q]
  port :pcx_arbl4_src1_arb_req_q => [:pcx_arbl4, :src1_arb_req_q]
  port :pcx_arbl4_src2_arb_atom_q => [:pcx_arbl4, :src2_arb_atom_q]
  port :pcx_arbl4_src2_arb_req_q => [:pcx_arbl4, :src2_arb_req_q]
  port :pcx_arbl4_src3_arb_atom_q => [:pcx_arbl4, :src3_arb_atom_q]
  port :pcx_arbl4_src3_arb_req_q => [:pcx_arbl4, :src3_arb_req_q]
  port :pcx_arbl4_src4_arb_atom_q => [:pcx_arbl4, :src4_arb_atom_q]
  port :pcx_arbl4_src4_arb_req_q => [:pcx_arbl4, :src4_arb_req_q]
  port :pcx_arbl4_src5_arb_atom_q => [:pcx_arbl4, :src5_arb_atom_q]
  port :pcx_arbl4_src5_arb_req_q => [:pcx_arbl4, :src5_arb_req_q]
  port :pcx_arbl4_src6_arb_atom_q => [:pcx_arbl4, :src6_arb_atom_q]
  port :pcx_arbl4_src6_arb_req_q => [:pcx_arbl4, :src6_arb_req_q]
  port :pcx_arbl4_src7_arb_atom_q => [:pcx_arbl4, :src7_arb_atom_q]
  port :pcx_arbl4_src7_arb_req_q => [:pcx_arbl4, :src7_arb_req_q]
  port :pcx_arbl4_src8_arb_atom_q => [:pcx_arbl4, :src8_arb_atom_q]
  port :pcx_arbl4_src8_arb_req_q => [:pcx_arbl4, :src8_arb_req_q]
  port :sctag4_pcx_stall_lq_d1 => [:pcx_arbl4, :stall_q_d1]
  port :tcu_scan_en_arb_lt => [:pcx_arbl4, :tcu_scan_en]
  port :l2clk => [:pcx_arbl4, :l2clk]
  port :pcx_arbl4_scanin => [:pcx_arbl4, :scan_in]
  port :tcu_pce_ov_arb_lt => [:pcx_arbl4, :tcu_pce_ov]
  port :ccx_aclk_arb_lt => [:pcx_arbl4, :ccx_aclk]
  port :ccx_bclk_arb_lt => [:pcx_arbl4, :ccx_bclk]
  port [:pcx_arbl4, :scan_out] => :pcx_arbl4_scanout

  instance :pcx_arbl5, CcxArb
  port [:pcx_arbl5, :arb_grant_a] => :pcx_arbl5_arb_grant_a
  port [:pcx_arbl5, :arb_q0_holdbar_a] => :pcx_arbl5_arb_q0_holdbar_a
  port [:pcx_arbl5, :arb_qsel0_a] => :pcx_arbl5_arb_qsel0_a
  port [:pcx_arbl5, :arb_qsel1_a] => :pcx_arbl5_arb_qsel1_a
  port [:pcx_arbl5, :arb_shift_a] => :pcx_arbl5_arb_shift_a
  port [:pcx_arbl5, :arb_src0_grant_a] => :pcx_arbl5_arb_src0_grant_a
  port [:pcx_arbl5, :arb_src1_grant_a] => :pcx_arbl5_arb_src1_grant_a
  port [:pcx_arbl5, :arb_src2_grant_a] => :pcx_arbl5_arb_src2_grant_a
  port [:pcx_arbl5, :arb_src3_grant_a] => :pcx_arbl5_arb_src3_grant_a
  port [:pcx_arbl5, :arb_src4_grant_a] => :pcx_arbl5_arb_src4_grant_a
  port [:pcx_arbl5, :arb_src5_grant_a] => :pcx_arbl5_arb_src5_grant_a
  port [:pcx_arbl5, :arb_src6_grant_a] => :pcx_arbl5_arb_src6_grant_a
  port [:pcx_arbl5, :arb_src7_grant_a] => :pcx_arbl5_arb_src7_grant_a
  port [:pcx_arbl5, :arb_src8_grant_a] => :arb5_src8_grant_l_unused
  port [:pcx_arbl5, :ccx_dest_atom_a] => :pcx_sctag5_atm_a_unused
  port [:pcx_arbl5, :ccx_dest_data_rdy_a] => :pcx_sctag5_data_rdy_a_unused
  port :pcx_arbl5_src0_arb_atom_q => [:pcx_arbl5, :src0_arb_atom_q]
  port :pcx_arbl5_src0_arb_req_q => [:pcx_arbl5, :src0_arb_req_q]
  port :pcx_arbl5_src1_arb_atom_q => [:pcx_arbl5, :src1_arb_atom_q]
  port :pcx_arbl5_src1_arb_req_q => [:pcx_arbl5, :src1_arb_req_q]
  port :pcx_arbl5_src2_arb_atom_q => [:pcx_arbl5, :src2_arb_atom_q]
  port :pcx_arbl5_src2_arb_req_q => [:pcx_arbl5, :src2_arb_req_q]
  port :pcx_arbl5_src3_arb_atom_q => [:pcx_arbl5, :src3_arb_atom_q]
  port :pcx_arbl5_src3_arb_req_q => [:pcx_arbl5, :src3_arb_req_q]
  port :pcx_arbl5_src4_arb_atom_q => [:pcx_arbl5, :src4_arb_atom_q]
  port :pcx_arbl5_src4_arb_req_q => [:pcx_arbl5, :src4_arb_req_q]
  port :pcx_arbl5_src5_arb_atom_q => [:pcx_arbl5, :src5_arb_atom_q]
  port :pcx_arbl5_src5_arb_req_q => [:pcx_arbl5, :src5_arb_req_q]
  port :pcx_arbl5_src6_arb_atom_q => [:pcx_arbl5, :src6_arb_atom_q]
  port :pcx_arbl5_src6_arb_req_q => [:pcx_arbl5, :src6_arb_req_q]
  port :pcx_arbl5_src7_arb_atom_q => [:pcx_arbl5, :src7_arb_atom_q]
  port :pcx_arbl5_src7_arb_req_q => [:pcx_arbl5, :src7_arb_req_q]
  port :pcx_arbl5_src8_arb_atom_q => [:pcx_arbl5, :src8_arb_atom_q]
  port :pcx_arbl5_src8_arb_req_q => [:pcx_arbl5, :src8_arb_req_q]
  port :sctag5_pcx_stall_lq_d1 => [:pcx_arbl5, :stall_q_d1]
  port :tcu_scan_en_arb_lt => [:pcx_arbl5, :tcu_scan_en]
  port :l2clk => [:pcx_arbl5, :l2clk]
  port :pcx_arbl5_scanin => [:pcx_arbl5, :scan_in]
  port :tcu_pce_ov_arb_lt => [:pcx_arbl5, :tcu_pce_ov]
  port :ccx_aclk_arb_lt => [:pcx_arbl5, :ccx_aclk]
  port :ccx_bclk_arb_lt => [:pcx_arbl5, :ccx_bclk]
  port [:pcx_arbl5, :scan_out] => :pcx_arbl5_scanout

  instance :pcx_arbl6, CcxArb
  port [:pcx_arbl6, :arb_grant_a] => :pcx_arbl6_arb_grant_a
  port [:pcx_arbl6, :arb_q0_holdbar_a] => :pcx_arbl6_arb_q0_holdbar_a
  port [:pcx_arbl6, :arb_qsel0_a] => :pcx_arbl6_arb_qsel0_a
  port [:pcx_arbl6, :arb_qsel1_a] => :pcx_arbl6_arb_qsel1_a
  port [:pcx_arbl6, :arb_shift_a] => :pcx_arbl6_arb_shift_a
  port [:pcx_arbl6, :arb_src0_grant_a] => :pcx_arbl6_arb_src0_grant_a
  port [:pcx_arbl6, :arb_src1_grant_a] => :pcx_arbl6_arb_src1_grant_a
  port [:pcx_arbl6, :arb_src2_grant_a] => :pcx_arbl6_arb_src2_grant_a
  port [:pcx_arbl6, :arb_src3_grant_a] => :pcx_arbl6_arb_src3_grant_a
  port [:pcx_arbl6, :arb_src4_grant_a] => :pcx_arbl6_arb_src4_grant_a
  port [:pcx_arbl6, :arb_src5_grant_a] => :pcx_arbl6_arb_src5_grant_a
  port [:pcx_arbl6, :arb_src6_grant_a] => :pcx_arbl6_arb_src6_grant_a
  port [:pcx_arbl6, :arb_src7_grant_a] => :pcx_arbl6_arb_src7_grant_a
  port [:pcx_arbl6, :arb_src8_grant_a] => :arb6_src8_grant_l_unused
  port [:pcx_arbl6, :ccx_dest_atom_a] => :pcx_sctag6_atm_a_unused
  port [:pcx_arbl6, :ccx_dest_data_rdy_a] => :pcx_sctag6_data_rdy_a_unused
  port :pcx_arbl6_src0_arb_atom_q => [:pcx_arbl6, :src0_arb_atom_q]
  port :pcx_arbl6_src0_arb_req_q => [:pcx_arbl6, :src0_arb_req_q]
  port :pcx_arbl6_src1_arb_atom_q => [:pcx_arbl6, :src1_arb_atom_q]
  port :pcx_arbl6_src1_arb_req_q => [:pcx_arbl6, :src1_arb_req_q]
  port :pcx_arbl6_src2_arb_atom_q => [:pcx_arbl6, :src2_arb_atom_q]
  port :pcx_arbl6_src2_arb_req_q => [:pcx_arbl6, :src2_arb_req_q]
  port :pcx_arbl6_src3_arb_atom_q => [:pcx_arbl6, :src3_arb_atom_q]
  port :pcx_arbl6_src3_arb_req_q => [:pcx_arbl6, :src3_arb_req_q]
  port :pcx_arbl6_src4_arb_atom_q => [:pcx_arbl6, :src4_arb_atom_q]
  port :pcx_arbl6_src4_arb_req_q => [:pcx_arbl6, :src4_arb_req_q]
  port :pcx_arbl6_src5_arb_atom_q => [:pcx_arbl6, :src5_arb_atom_q]
  port :pcx_arbl6_src5_arb_req_q => [:pcx_arbl6, :src5_arb_req_q]
  port :pcx_arbl6_src6_arb_atom_q => [:pcx_arbl6, :src6_arb_atom_q]
  port :pcx_arbl6_src6_arb_req_q => [:pcx_arbl6, :src6_arb_req_q]
  port :pcx_arbl6_src7_arb_atom_q => [:pcx_arbl6, :src7_arb_atom_q]
  port :pcx_arbl6_src7_arb_req_q => [:pcx_arbl6, :src7_arb_req_q]
  port :pcx_arbl6_src8_arb_atom_q => [:pcx_arbl6, :src8_arb_atom_q]
  port :pcx_arbl6_src8_arb_req_q => [:pcx_arbl6, :src8_arb_req_q]
  port :sctag6_pcx_stall_lq_d1 => [:pcx_arbl6, :stall_q_d1]
  port :tcu_scan_en_arb_lb => [:pcx_arbl6, :tcu_scan_en]
  port :l2clk => [:pcx_arbl6, :l2clk]
  port :pcx_arbl6_scanin => [:pcx_arbl6, :scan_in]
  port :tcu_pce_ov_arb_lb => [:pcx_arbl6, :tcu_pce_ov]
  port :ccx_aclk_arb_lb => [:pcx_arbl6, :ccx_aclk]
  port :ccx_bclk_arb_lb => [:pcx_arbl6, :ccx_bclk]
  port [:pcx_arbl6, :scan_out] => :pcx_arbl6_scanout

  instance :pcx_arbl7, CcxArb
  port [:pcx_arbl7, :arb_grant_a] => :pcx_arbl7_arb_grant_a
  port [:pcx_arbl7, :arb_q0_holdbar_a] => :pcx_arbl7_arb_q0_holdbar_a
  port [:pcx_arbl7, :arb_qsel0_a] => :pcx_arbl7_arb_qsel0_a
  port [:pcx_arbl7, :arb_qsel1_a] => :pcx_arbl7_arb_qsel1_a
  port [:pcx_arbl7, :arb_shift_a] => :pcx_arbl7_arb_shift_a
  port [:pcx_arbl7, :arb_src0_grant_a] => :pcx_arbl7_arb_src0_grant_a
  port [:pcx_arbl7, :arb_src1_grant_a] => :pcx_arbl7_arb_src1_grant_a
  port [:pcx_arbl7, :arb_src2_grant_a] => :pcx_arbl7_arb_src2_grant_a
  port [:pcx_arbl7, :arb_src3_grant_a] => :pcx_arbl7_arb_src3_grant_a
  port [:pcx_arbl7, :arb_src4_grant_a] => :pcx_arbl7_arb_src4_grant_a
  port [:pcx_arbl7, :arb_src5_grant_a] => :pcx_arbl7_arb_src5_grant_a
  port [:pcx_arbl7, :arb_src6_grant_a] => :pcx_arbl7_arb_src6_grant_a
  port [:pcx_arbl7, :arb_src7_grant_a] => :pcx_arbl7_arb_src7_grant_a
  port [:pcx_arbl7, :arb_src8_grant_a] => :arb7_src8_grant_l_unused
  port [:pcx_arbl7, :ccx_dest_atom_a] => :pcx_sctag7_atm_a_unused
  port [:pcx_arbl7, :ccx_dest_data_rdy_a] => :pcx_sctag7_data_rdy_a_unused
  port :pcx_arbl7_src0_arb_atom_q => [:pcx_arbl7, :src0_arb_atom_q]
  port :pcx_arbl7_src0_arb_req_q => [:pcx_arbl7, :src0_arb_req_q]
  port :pcx_arbl7_src1_arb_atom_q => [:pcx_arbl7, :src1_arb_atom_q]
  port :pcx_arbl7_src1_arb_req_q => [:pcx_arbl7, :src1_arb_req_q]
  port :pcx_arbl7_src2_arb_atom_q => [:pcx_arbl7, :src2_arb_atom_q]
  port :pcx_arbl7_src2_arb_req_q => [:pcx_arbl7, :src2_arb_req_q]
  port :pcx_arbl7_src3_arb_atom_q => [:pcx_arbl7, :src3_arb_atom_q]
  port :pcx_arbl7_src3_arb_req_q => [:pcx_arbl7, :src3_arb_req_q]
  port :pcx_arbl7_src4_arb_atom_q => [:pcx_arbl7, :src4_arb_atom_q]
  port :pcx_arbl7_src4_arb_req_q => [:pcx_arbl7, :src4_arb_req_q]
  port :pcx_arbl7_src5_arb_atom_q => [:pcx_arbl7, :src5_arb_atom_q]
  port :pcx_arbl7_src5_arb_req_q => [:pcx_arbl7, :src5_arb_req_q]
  port :pcx_arbl7_src6_arb_atom_q => [:pcx_arbl7, :src6_arb_atom_q]
  port :pcx_arbl7_src6_arb_req_q => [:pcx_arbl7, :src6_arb_req_q]
  port :pcx_arbl7_src7_arb_atom_q => [:pcx_arbl7, :src7_arb_atom_q]
  port :pcx_arbl7_src7_arb_req_q => [:pcx_arbl7, :src7_arb_req_q]
  port :pcx_arbl7_src8_arb_atom_q => [:pcx_arbl7, :src8_arb_atom_q]
  port :pcx_arbl7_src8_arb_req_q => [:pcx_arbl7, :src8_arb_req_q]
  port :sctag7_pcx_stall_lq_d1 => [:pcx_arbl7, :stall_q_d1]
  port :tcu_scan_en_arb_lb => [:pcx_arbl7, :tcu_scan_en]
  port :l2clk => [:pcx_arbl7, :l2clk]
  port :pcx_arbl7_scanin => [:pcx_arbl7, :scan_in]
  port :tcu_pce_ov_arb_lb => [:pcx_arbl7, :tcu_pce_ov]
  port :ccx_aclk_arb_lb => [:pcx_arbl7, :ccx_aclk]
  port :ccx_bclk_arb_lb => [:pcx_arbl7, :ccx_bclk]
  port [:pcx_arbl7, :scan_out] => :pcx_arbl7_scanout

  instance :pcx_arbl8, CcxArb
  port [:pcx_arbl8, :arb_grant_a] => :pcx_arbl8_arb_grant_a
  port [:pcx_arbl8, :arb_q0_holdbar_a] => :pcx_arbl8_arb_q0_holdbar_a
  port [:pcx_arbl8, :arb_qsel0_a] => :pcx_arbl8_arb_qsel0_a
  port [:pcx_arbl8, :arb_qsel1_a] => :pcx_arbl8_arb_qsel1_a
  port [:pcx_arbl8, :arb_shift_a] => :pcx_arbl8_arb_shift_a
  port [:pcx_arbl8, :arb_src0_grant_a] => :pcx_arbl8_arb_src0_grant_a
  port [:pcx_arbl8, :arb_src1_grant_a] => :pcx_arbl8_arb_src1_grant_a
  port [:pcx_arbl8, :arb_src2_grant_a] => :pcx_arbl8_arb_src2_grant_a
  port [:pcx_arbl8, :arb_src3_grant_a] => :pcx_arbl8_arb_src3_grant_a
  port [:pcx_arbl8, :arb_src4_grant_a] => :pcx_arbl8_arb_src4_grant_a
  port [:pcx_arbl8, :arb_src5_grant_a] => :pcx_arbl8_arb_src5_grant_a
  port [:pcx_arbl8, :arb_src6_grant_a] => :pcx_arbl8_arb_src6_grant_a
  port [:pcx_arbl8, :arb_src7_grant_a] => :pcx_arbl8_arb_src7_grant_a
  port [:pcx_arbl8, :arb_src8_grant_a] => :arb8_src8_grant_l_unused
  port [:pcx_arbl8, :ccx_dest_atom_a] => :arb8_dest_atom_l_unused
  port [:pcx_arbl8, :ccx_dest_data_rdy_a] => :pcx_fpio_data_rdy_a
  port :pcx_arbl8_src0_arb_atom_q => [:pcx_arbl8, :src0_arb_atom_q]
  port :pcx_arbl8_src0_arb_req_q => [:pcx_arbl8, :src0_arb_req_q]
  port :pcx_arbl8_src1_arb_atom_q => [:pcx_arbl8, :src1_arb_atom_q]
  port :pcx_arbl8_src1_arb_req_q => [:pcx_arbl8, :src1_arb_req_q]
  port :pcx_arbl8_src2_arb_atom_q => [:pcx_arbl8, :src2_arb_atom_q]
  port :pcx_arbl8_src2_arb_req_q => [:pcx_arbl8, :src2_arb_req_q]
  port :pcx_arbl8_src3_arb_atom_q => [:pcx_arbl8, :src3_arb_atom_q]
  port :pcx_arbl8_src3_arb_req_q => [:pcx_arbl8, :src3_arb_req_q]
  port :pcx_arbl8_src4_arb_atom_q => [:pcx_arbl8, :src4_arb_atom_q]
  port :pcx_arbl8_src4_arb_req_q => [:pcx_arbl8, :src4_arb_req_q]
  port :pcx_arbl8_src5_arb_atom_q => [:pcx_arbl8, :src5_arb_atom_q]
  port :pcx_arbl8_src5_arb_req_q => [:pcx_arbl8, :src5_arb_req_q]
  port :pcx_arbl8_src6_arb_atom_q => [:pcx_arbl8, :src6_arb_atom_q]
  port :pcx_arbl8_src6_arb_req_q => [:pcx_arbl8, :src6_arb_req_q]
  port :pcx_arbl8_src7_arb_atom_q => [:pcx_arbl8, :src7_arb_atom_q]
  port :pcx_arbl8_src7_arb_req_q => [:pcx_arbl8, :src7_arb_req_q]
  port :pcx_arbl8_src8_arb_atom_q => [:pcx_arbl8, :src8_arb_atom_q]
  port :pcx_arbl8_src8_arb_req_q => [:pcx_arbl8, :src8_arb_req_q]
  port :io_pcx_stall_lq_d1 => [:pcx_arbl8, :stall_q_d1]
  port :tcu_scan_en_arb_lt => [:pcx_arbl8, :tcu_scan_en]
  port :l2clk => [:pcx_arbl8, :l2clk]
  port :pcx_arbl8_scanin => [:pcx_arbl8, :scan_in]
  port :tcu_pce_ov_arb_lt => [:pcx_arbl8, :tcu_pce_ov]
  port :ccx_aclk_arb_lt => [:pcx_arbl8, :ccx_aclk]
  port :ccx_bclk_arb_lt => [:pcx_arbl8, :ccx_bclk]
  port [:pcx_arbl8, :scan_out] => :pcx_arbl8_scanout

  instance :i_bufq_r_spc0, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_r_spc0_din => [:i_bufq_r_spc0, :din]
  port [:i_bufq_r_spc0, :dout] => :i_bufq_r_spc0_dout

  instance :i_bufq_r_spc1, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_r_spc1_din => [:i_bufq_r_spc1, :din]
  port [:i_bufq_r_spc1, :dout] => :i_bufq_r_spc1_dout

  instance :i_bufq_r_spc2, BuffMacroDbuff48xRep1Stack20rWidth20
  port :i_bufq_r_spc2_din => [:i_bufq_r_spc2, :din]
  port [:i_bufq_r_spc2, :dout] => :i_bufq_r_spc2_dout

  instance :i_bufq_r_spc3, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_r_spc3_din => [:i_bufq_r_spc3, :din]
  port [:i_bufq_r_spc3, :dout] => :i_bufq_r_spc3_dout

  instance :i_bufq_r_spc4, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_r_spc4_din => [:i_bufq_r_spc4, :din]
  port [:i_bufq_r_spc4, :dout] => :i_bufq_r_spc4_dout

  instance :i_bufq_r_spc5, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_r_spc5_din => [:i_bufq_r_spc5, :din]
  port [:i_bufq_r_spc5, :dout] => :i_bufq_r_spc5_dout

  instance :i_bufq_r_spc6, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_r_spc6_din => [:i_bufq_r_spc6, :din]
  port [:i_bufq_r_spc6, :dout] => :i_bufq_r_spc6_dout

  instance :i_bufq_r_spc7, BuffMacroDbuff48xRep1Stack20rWidth19
  port :i_bufq_r_spc7_din => [:i_bufq_r_spc7, :din]
  port [:i_bufq_r_spc7, :dout] => :i_bufq_r_spc7_dout

  instance :pcx_arbr0, CcxArb
  port [:pcx_arbr0, :arb_grant_a] => :pcx_arbr0_arb_grant_a
  port [:pcx_arbr0, :arb_q0_holdbar_a] => :pcx_arbr0_arb_q0_holdbar_a
  port [:pcx_arbr0, :arb_qsel0_a] => :pcx_arbr0_arb_qsel0_a
  port [:pcx_arbr0, :arb_qsel1_a] => :pcx_arbr0_arb_qsel1_a
  port [:pcx_arbr0, :arb_shift_a] => :pcx_arbr0_arb_shift_a
  port [:pcx_arbr0, :arb_src0_grant_a] => :pcx_arbr0_arb_src0_grant_a
  port [:pcx_arbr0, :arb_src1_grant_a] => :pcx_arbr0_arb_src1_grant_a
  port [:pcx_arbr0, :arb_src2_grant_a] => :pcx_arbr0_arb_src2_grant_a
  port [:pcx_arbr0, :arb_src3_grant_a] => :pcx_arbr0_arb_src3_grant_a
  port [:pcx_arbr0, :arb_src4_grant_a] => :pcx_arbr0_arb_src4_grant_a
  port [:pcx_arbr0, :arb_src5_grant_a] => :pcx_arbr0_arb_src5_grant_a
  port [:pcx_arbr0, :arb_src6_grant_a] => :pcx_arbr0_arb_src6_grant_a
  port [:pcx_arbr0, :arb_src7_grant_a] => :pcx_arbr0_arb_src7_grant_a
  port [:pcx_arbr0, :arb_src8_grant_a] => :arb0_src8_grant_r_unused
  port [:pcx_arbr0, :ccx_dest_atom_a] => :pcx_sctag0_atm_a_unused
  port [:pcx_arbr0, :ccx_dest_data_rdy_a] => :pcx_sctag0_data_rdy_a_unused
  port :pcx_arbr0_src0_arb_atom_q => [:pcx_arbr0, :src0_arb_atom_q]
  port :pcx_arbr0_src0_arb_req_q => [:pcx_arbr0, :src0_arb_req_q]
  port :pcx_arbr0_src1_arb_atom_q => [:pcx_arbr0, :src1_arb_atom_q]
  port :pcx_arbr0_src1_arb_req_q => [:pcx_arbr0, :src1_arb_req_q]
  port :pcx_arbr0_src2_arb_atom_q => [:pcx_arbr0, :src2_arb_atom_q]
  port :pcx_arbr0_src2_arb_req_q => [:pcx_arbr0, :src2_arb_req_q]
  port :pcx_arbr0_src3_arb_atom_q => [:pcx_arbr0, :src3_arb_atom_q]
  port :pcx_arbr0_src3_arb_req_q => [:pcx_arbr0, :src3_arb_req_q]
  port :pcx_arbr0_src4_arb_atom_q => [:pcx_arbr0, :src4_arb_atom_q]
  port :pcx_arbr0_src4_arb_req_q => [:pcx_arbr0, :src4_arb_req_q]
  port :pcx_arbr0_src5_arb_atom_q => [:pcx_arbr0, :src5_arb_atom_q]
  port :pcx_arbr0_src5_arb_req_q => [:pcx_arbr0, :src5_arb_req_q]
  port :pcx_arbr0_src6_arb_atom_q => [:pcx_arbr0, :src6_arb_atom_q]
  port :pcx_arbr0_src6_arb_req_q => [:pcx_arbr0, :src6_arb_req_q]
  port :pcx_arbr0_src7_arb_atom_q => [:pcx_arbr0, :src7_arb_atom_q]
  port :pcx_arbr0_src7_arb_req_q => [:pcx_arbr0, :src7_arb_req_q]
  port :pcx_arbr0_src8_arb_atom_q => [:pcx_arbr0, :src8_arb_atom_q]
  port :pcx_arbr0_src8_arb_req_q => [:pcx_arbr0, :src8_arb_req_q]
  port :sctag0_pcx_stall_rq_d1 => [:pcx_arbr0, :stall_q_d1]
  port :tcu_scan_en_arb_rt => [:pcx_arbr0, :tcu_scan_en]
  port :l2clk => [:pcx_arbr0, :l2clk]
  port :pcx_arbr0_scanin => [:pcx_arbr0, :scan_in]
  port :tcu_pce_ov_arb_rt => [:pcx_arbr0, :tcu_pce_ov]
  port :ccx_aclk_arb_rt => [:pcx_arbr0, :ccx_aclk]
  port :ccx_bclk_arb_rt => [:pcx_arbr0, :ccx_bclk]
  port [:pcx_arbr0, :scan_out] => :pcx_arbr0_scanout

  instance :pcx_arbr1, CcxArb
  port [:pcx_arbr1, :arb_grant_a] => :pcx_arbr1_arb_grant_a
  port [:pcx_arbr1, :arb_q0_holdbar_a] => :pcx_arbr1_arb_q0_holdbar_a
  port [:pcx_arbr1, :arb_qsel0_a] => :pcx_arbr1_arb_qsel0_a
  port [:pcx_arbr1, :arb_qsel1_a] => :pcx_arbr1_arb_qsel1_a
  port [:pcx_arbr1, :arb_shift_a] => :pcx_arbr1_arb_shift_a
  port [:pcx_arbr1, :arb_src0_grant_a] => :pcx_arbr1_arb_src0_grant_a
  port [:pcx_arbr1, :arb_src1_grant_a] => :pcx_arbr1_arb_src1_grant_a
  port [:pcx_arbr1, :arb_src2_grant_a] => :pcx_arbr1_arb_src2_grant_a
  port [:pcx_arbr1, :arb_src3_grant_a] => :pcx_arbr1_arb_src3_grant_a
  port [:pcx_arbr1, :arb_src4_grant_a] => :pcx_arbr1_arb_src4_grant_a
  port [:pcx_arbr1, :arb_src5_grant_a] => :pcx_arbr1_arb_src5_grant_a
  port [:pcx_arbr1, :arb_src6_grant_a] => :pcx_arbr1_arb_src6_grant_a
  port [:pcx_arbr1, :arb_src7_grant_a] => :pcx_arbr1_arb_src7_grant_a
  port [:pcx_arbr1, :arb_src8_grant_a] => :arb1_src8_grant_r_unused
  port [:pcx_arbr1, :ccx_dest_atom_a] => :pcx_sctag1_atm_a_unused
  port [:pcx_arbr1, :ccx_dest_data_rdy_a] => :pcx_sctag1_data_rdy_a_unused
  port :pcx_arbr1_src0_arb_atom_q => [:pcx_arbr1, :src0_arb_atom_q]
  port :pcx_arbr1_src0_arb_req_q => [:pcx_arbr1, :src0_arb_req_q]
  port :pcx_arbr1_src1_arb_atom_q => [:pcx_arbr1, :src1_arb_atom_q]
  port :pcx_arbr1_src1_arb_req_q => [:pcx_arbr1, :src1_arb_req_q]
  port :pcx_arbr1_src2_arb_atom_q => [:pcx_arbr1, :src2_arb_atom_q]
  port :pcx_arbr1_src2_arb_req_q => [:pcx_arbr1, :src2_arb_req_q]
  port :pcx_arbr1_src3_arb_atom_q => [:pcx_arbr1, :src3_arb_atom_q]
  port :pcx_arbr1_src3_arb_req_q => [:pcx_arbr1, :src3_arb_req_q]
  port :pcx_arbr1_src4_arb_atom_q => [:pcx_arbr1, :src4_arb_atom_q]
  port :pcx_arbr1_src4_arb_req_q => [:pcx_arbr1, :src4_arb_req_q]
  port :pcx_arbr1_src5_arb_atom_q => [:pcx_arbr1, :src5_arb_atom_q]
  port :pcx_arbr1_src5_arb_req_q => [:pcx_arbr1, :src5_arb_req_q]
  port :pcx_arbr1_src6_arb_atom_q => [:pcx_arbr1, :src6_arb_atom_q]
  port :pcx_arbr1_src6_arb_req_q => [:pcx_arbr1, :src6_arb_req_q]
  port :pcx_arbr1_src7_arb_atom_q => [:pcx_arbr1, :src7_arb_atom_q]
  port :pcx_arbr1_src7_arb_req_q => [:pcx_arbr1, :src7_arb_req_q]
  port :pcx_arbr1_src8_arb_atom_q => [:pcx_arbr1, :src8_arb_atom_q]
  port :pcx_arbr1_src8_arb_req_q => [:pcx_arbr1, :src8_arb_req_q]
  port :sctag1_pcx_stall_rq_d1 => [:pcx_arbr1, :stall_q_d1]
  port :tcu_scan_en_arb_rt => [:pcx_arbr1, :tcu_scan_en]
  port :l2clk => [:pcx_arbr1, :l2clk]
  port :pcx_arbr1_scanin => [:pcx_arbr1, :scan_in]
  port :tcu_pce_ov_arb_rt => [:pcx_arbr1, :tcu_pce_ov]
  port :ccx_aclk_arb_rt => [:pcx_arbr1, :ccx_aclk]
  port :ccx_bclk_arb_rt => [:pcx_arbr1, :ccx_bclk]
  port [:pcx_arbr1, :scan_out] => :pcx_arbr1_scanout

  instance :pcx_arbr2, CcxArb
  port [:pcx_arbr2, :arb_grant_a] => :pcx_arbr2_arb_grant_a
  port [:pcx_arbr2, :arb_q0_holdbar_a] => :pcx_arbr2_arb_q0_holdbar_a
  port [:pcx_arbr2, :arb_qsel0_a] => :pcx_arbr2_arb_qsel0_a
  port [:pcx_arbr2, :arb_qsel1_a] => :pcx_arbr2_arb_qsel1_a
  port [:pcx_arbr2, :arb_shift_a] => :pcx_arbr2_arb_shift_a
  port [:pcx_arbr2, :arb_src0_grant_a] => :pcx_arbr2_arb_src0_grant_a
  port [:pcx_arbr2, :arb_src1_grant_a] => :pcx_arbr2_arb_src1_grant_a
  port [:pcx_arbr2, :arb_src2_grant_a] => :pcx_arbr2_arb_src2_grant_a
  port [:pcx_arbr2, :arb_src3_grant_a] => :pcx_arbr2_arb_src3_grant_a
  port [:pcx_arbr2, :arb_src4_grant_a] => :pcx_arbr2_arb_src4_grant_a
  port [:pcx_arbr2, :arb_src5_grant_a] => :pcx_arbr2_arb_src5_grant_a
  port [:pcx_arbr2, :arb_src6_grant_a] => :pcx_arbr2_arb_src6_grant_a
  port [:pcx_arbr2, :arb_src7_grant_a] => :pcx_arbr2_arb_src7_grant_a
  port [:pcx_arbr2, :arb_src8_grant_a] => :arb2_src8_grant_r_unused
  port [:pcx_arbr2, :ccx_dest_atom_a] => :pcx_sctag2_atm_a_unused
  port [:pcx_arbr2, :ccx_dest_data_rdy_a] => :pcx_sctag2_data_rdy_a_unused
  port :pcx_arbr2_src0_arb_atom_q => [:pcx_arbr2, :src0_arb_atom_q]
  port :pcx_arbr2_src0_arb_req_q => [:pcx_arbr2, :src0_arb_req_q]
  port :pcx_arbr2_src1_arb_atom_q => [:pcx_arbr2, :src1_arb_atom_q]
  port :pcx_arbr2_src1_arb_req_q => [:pcx_arbr2, :src1_arb_req_q]
  port :pcx_arbr2_src2_arb_atom_q => [:pcx_arbr2, :src2_arb_atom_q]
  port :pcx_arbr2_src2_arb_req_q => [:pcx_arbr2, :src2_arb_req_q]
  port :pcx_arbr2_src3_arb_atom_q => [:pcx_arbr2, :src3_arb_atom_q]
  port :pcx_arbr2_src3_arb_req_q => [:pcx_arbr2, :src3_arb_req_q]
  port :pcx_arbr2_src4_arb_atom_q => [:pcx_arbr2, :src4_arb_atom_q]
  port :pcx_arbr2_src4_arb_req_q => [:pcx_arbr2, :src4_arb_req_q]
  port :pcx_arbr2_src5_arb_atom_q => [:pcx_arbr2, :src5_arb_atom_q]
  port :pcx_arbr2_src5_arb_req_q => [:pcx_arbr2, :src5_arb_req_q]
  port :pcx_arbr2_src6_arb_atom_q => [:pcx_arbr2, :src6_arb_atom_q]
  port :pcx_arbr2_src6_arb_req_q => [:pcx_arbr2, :src6_arb_req_q]
  port :pcx_arbr2_src7_arb_atom_q => [:pcx_arbr2, :src7_arb_atom_q]
  port :pcx_arbr2_src7_arb_req_q => [:pcx_arbr2, :src7_arb_req_q]
  port :pcx_arbr2_src8_arb_atom_q => [:pcx_arbr2, :src8_arb_atom_q]
  port :pcx_arbr2_src8_arb_req_q => [:pcx_arbr2, :src8_arb_req_q]
  port :sctag2_pcx_stall_rq_d1 => [:pcx_arbr2, :stall_q_d1]
  port :tcu_scan_en_arb_rb => [:pcx_arbr2, :tcu_scan_en]
  port :l2clk => [:pcx_arbr2, :l2clk]
  port :pcx_arbr2_scanin => [:pcx_arbr2, :scan_in]
  port :tcu_pce_ov_arb_rb => [:pcx_arbr2, :tcu_pce_ov]
  port :ccx_aclk_arb_rb => [:pcx_arbr2, :ccx_aclk]
  port :ccx_bclk_arb_rb => [:pcx_arbr2, :ccx_bclk]
  port [:pcx_arbr2, :scan_out] => :pcx_arbr2_scanout

  instance :pcx_arbr3, CcxArb
  port [:pcx_arbr3, :arb_grant_a] => :pcx_arbr3_arb_grant_a
  port [:pcx_arbr3, :arb_q0_holdbar_a] => :pcx_arbr3_arb_q0_holdbar_a
  port [:pcx_arbr3, :arb_qsel0_a] => :pcx_arbr3_arb_qsel0_a
  port [:pcx_arbr3, :arb_qsel1_a] => :pcx_arbr3_arb_qsel1_a
  port [:pcx_arbr3, :arb_shift_a] => :pcx_arbr3_arb_shift_a
  port [:pcx_arbr3, :arb_src0_grant_a] => :pcx_arbr3_arb_src0_grant_a
  port [:pcx_arbr3, :arb_src1_grant_a] => :pcx_arbr3_arb_src1_grant_a
  port [:pcx_arbr3, :arb_src2_grant_a] => :pcx_arbr3_arb_src2_grant_a
  port [:pcx_arbr3, :arb_src3_grant_a] => :pcx_arbr3_arb_src3_grant_a
  port [:pcx_arbr3, :arb_src4_grant_a] => :pcx_arbr3_arb_src4_grant_a
  port [:pcx_arbr3, :arb_src5_grant_a] => :pcx_arbr3_arb_src5_grant_a
  port [:pcx_arbr3, :arb_src6_grant_a] => :pcx_arbr3_arb_src6_grant_a
  port [:pcx_arbr3, :arb_src7_grant_a] => :pcx_arbr3_arb_src7_grant_a
  port [:pcx_arbr3, :arb_src8_grant_a] => :arb3_src8_grant_r_unused
  port [:pcx_arbr3, :ccx_dest_atom_a] => :pcx_sctag3_atm_a_unused
  port [:pcx_arbr3, :ccx_dest_data_rdy_a] => :pcx_sctag3_data_rdy_a_unused
  port :pcx_arbr3_src0_arb_atom_q => [:pcx_arbr3, :src0_arb_atom_q]
  port :pcx_arbr3_src0_arb_req_q => [:pcx_arbr3, :src0_arb_req_q]
  port :pcx_arbr3_src1_arb_atom_q => [:pcx_arbr3, :src1_arb_atom_q]
  port :pcx_arbr3_src1_arb_req_q => [:pcx_arbr3, :src1_arb_req_q]
  port :pcx_arbr3_src2_arb_atom_q => [:pcx_arbr3, :src2_arb_atom_q]
  port :pcx_arbr3_src2_arb_req_q => [:pcx_arbr3, :src2_arb_req_q]
  port :pcx_arbr3_src3_arb_atom_q => [:pcx_arbr3, :src3_arb_atom_q]
  port :pcx_arbr3_src3_arb_req_q => [:pcx_arbr3, :src3_arb_req_q]
  port :pcx_arbr3_src4_arb_atom_q => [:pcx_arbr3, :src4_arb_atom_q]
  port :pcx_arbr3_src4_arb_req_q => [:pcx_arbr3, :src4_arb_req_q]
  port :pcx_arbr3_src5_arb_atom_q => [:pcx_arbr3, :src5_arb_atom_q]
  port :pcx_arbr3_src5_arb_req_q => [:pcx_arbr3, :src5_arb_req_q]
  port :pcx_arbr3_src6_arb_atom_q => [:pcx_arbr3, :src6_arb_atom_q]
  port :pcx_arbr3_src6_arb_req_q => [:pcx_arbr3, :src6_arb_req_q]
  port :pcx_arbr3_src7_arb_atom_q => [:pcx_arbr3, :src7_arb_atom_q]
  port :pcx_arbr3_src7_arb_req_q => [:pcx_arbr3, :src7_arb_req_q]
  port :pcx_arbr3_src8_arb_atom_q => [:pcx_arbr3, :src8_arb_atom_q]
  port :pcx_arbr3_src8_arb_req_q => [:pcx_arbr3, :src8_arb_req_q]
  port :sctag3_pcx_stall_rq_d1 => [:pcx_arbr3, :stall_q_d1]
  port :tcu_scan_en_arb_rb => [:pcx_arbr3, :tcu_scan_en]
  port :l2clk => [:pcx_arbr3, :l2clk]
  port :pcx_arbr3_scanin => [:pcx_arbr3, :scan_in]
  port :tcu_pce_ov_arb_rb => [:pcx_arbr3, :tcu_pce_ov]
  port :ccx_aclk_arb_rb => [:pcx_arbr3, :ccx_aclk]
  port :ccx_bclk_arb_rb => [:pcx_arbr3, :ccx_bclk]
  port [:pcx_arbr3, :scan_out] => :pcx_arbr3_scanout

  instance :pcx_arbr4, CcxArb
  port [:pcx_arbr4, :arb_grant_a] => :pcx_arbr4_arb_grant_a
  port [:pcx_arbr4, :arb_q0_holdbar_a] => :pcx_arbr4_arb_q0_holdbar_a
  port [:pcx_arbr4, :arb_qsel0_a] => :pcx_arbr4_arb_qsel0_a
  port [:pcx_arbr4, :arb_qsel1_a] => :pcx_arbr4_arb_qsel1_a
  port [:pcx_arbr4, :arb_shift_a] => :pcx_arbr4_arb_shift_a
  port [:pcx_arbr4, :arb_src0_grant_a] => :pcx_arbr4_arb_src0_grant_a
  port [:pcx_arbr4, :arb_src1_grant_a] => :pcx_arbr4_arb_src1_grant_a
  port [:pcx_arbr4, :arb_src2_grant_a] => :pcx_arbr4_arb_src2_grant_a
  port [:pcx_arbr4, :arb_src3_grant_a] => :pcx_arbr4_arb_src3_grant_a
  port [:pcx_arbr4, :arb_src4_grant_a] => :pcx_arbr4_arb_src4_grant_a
  port [:pcx_arbr4, :arb_src5_grant_a] => :pcx_arbr4_arb_src5_grant_a
  port [:pcx_arbr4, :arb_src6_grant_a] => :pcx_arbr4_arb_src6_grant_a
  port [:pcx_arbr4, :arb_src7_grant_a] => :pcx_arbr4_arb_src7_grant_a
  port [:pcx_arbr4, :arb_src8_grant_a] => :arb4_src8_grant_r_unused
  port [:pcx_arbr4, :ccx_dest_atom_a] => :pcx_sctag4_atm_a
  port [:pcx_arbr4, :ccx_dest_data_rdy_a] => :pcx_sctag4_data_rdy_a
  port :pcx_arbr4_src0_arb_atom_q => [:pcx_arbr4, :src0_arb_atom_q]
  port :pcx_arbr4_src0_arb_req_q => [:pcx_arbr4, :src0_arb_req_q]
  port :pcx_arbr4_src1_arb_atom_q => [:pcx_arbr4, :src1_arb_atom_q]
  port :pcx_arbr4_src1_arb_req_q => [:pcx_arbr4, :src1_arb_req_q]
  port :pcx_arbr4_src2_arb_atom_q => [:pcx_arbr4, :src2_arb_atom_q]
  port :pcx_arbr4_src2_arb_req_q => [:pcx_arbr4, :src2_arb_req_q]
  port :pcx_arbr4_src3_arb_atom_q => [:pcx_arbr4, :src3_arb_atom_q]
  port :pcx_arbr4_src3_arb_req_q => [:pcx_arbr4, :src3_arb_req_q]
  port :pcx_arbr4_src4_arb_atom_q => [:pcx_arbr4, :src4_arb_atom_q]
  port :pcx_arbr4_src4_arb_req_q => [:pcx_arbr4, :src4_arb_req_q]
  port :pcx_arbr4_src5_arb_atom_q => [:pcx_arbr4, :src5_arb_atom_q]
  port :pcx_arbr4_src5_arb_req_q => [:pcx_arbr4, :src5_arb_req_q]
  port :pcx_arbr4_src6_arb_atom_q => [:pcx_arbr4, :src6_arb_atom_q]
  port :pcx_arbr4_src6_arb_req_q => [:pcx_arbr4, :src6_arb_req_q]
  port :pcx_arbr4_src7_arb_atom_q => [:pcx_arbr4, :src7_arb_atom_q]
  port :pcx_arbr4_src7_arb_req_q => [:pcx_arbr4, :src7_arb_req_q]
  port :pcx_arbr4_src8_arb_atom_q => [:pcx_arbr4, :src8_arb_atom_q]
  port :pcx_arbr4_src8_arb_req_q => [:pcx_arbr4, :src8_arb_req_q]
  port :sctag4_pcx_stall_rq_d1 => [:pcx_arbr4, :stall_q_d1]
  port :tcu_scan_en_arb_rt => [:pcx_arbr4, :tcu_scan_en]
  port :l2clk => [:pcx_arbr4, :l2clk]
  port :pcx_arbr4_scanin => [:pcx_arbr4, :scan_in]
  port :tcu_pce_ov_arb_rt => [:pcx_arbr4, :tcu_pce_ov]
  port :ccx_aclk_arb_rt => [:pcx_arbr4, :ccx_aclk]
  port :ccx_bclk_arb_rt => [:pcx_arbr4, :ccx_bclk]
  port [:pcx_arbr4, :scan_out] => :pcx_arbr4_scanout

  instance :pcx_arbr5, CcxArb
  port [:pcx_arbr5, :arb_grant_a] => :pcx_arbr5_arb_grant_a
  port [:pcx_arbr5, :arb_q0_holdbar_a] => :pcx_arbr5_arb_q0_holdbar_a
  port [:pcx_arbr5, :arb_qsel0_a] => :pcx_arbr5_arb_qsel0_a
  port [:pcx_arbr5, :arb_qsel1_a] => :pcx_arbr5_arb_qsel1_a
  port [:pcx_arbr5, :arb_shift_a] => :pcx_arbr5_arb_shift_a
  port [:pcx_arbr5, :arb_src0_grant_a] => :pcx_arbr5_arb_src0_grant_a
  port [:pcx_arbr5, :arb_src1_grant_a] => :pcx_arbr5_arb_src1_grant_a
  port [:pcx_arbr5, :arb_src2_grant_a] => :pcx_arbr5_arb_src2_grant_a
  port [:pcx_arbr5, :arb_src3_grant_a] => :pcx_arbr5_arb_src3_grant_a
  port [:pcx_arbr5, :arb_src4_grant_a] => :pcx_arbr5_arb_src4_grant_a
  port [:pcx_arbr5, :arb_src5_grant_a] => :pcx_arbr5_arb_src5_grant_a
  port [:pcx_arbr5, :arb_src6_grant_a] => :pcx_arbr5_arb_src6_grant_a
  port [:pcx_arbr5, :arb_src7_grant_a] => :pcx_arbr5_arb_src7_grant_a
  port [:pcx_arbr5, :arb_src8_grant_a] => :arb5_src8_grant_r_unused
  port [:pcx_arbr5, :ccx_dest_atom_a] => :pcx_sctag5_atm_a
  port [:pcx_arbr5, :ccx_dest_data_rdy_a] => :pcx_sctag5_data_rdy_a
  port :pcx_arbr5_src0_arb_atom_q => [:pcx_arbr5, :src0_arb_atom_q]
  port :pcx_arbr5_src0_arb_req_q => [:pcx_arbr5, :src0_arb_req_q]
  port :pcx_arbr5_src1_arb_atom_q => [:pcx_arbr5, :src1_arb_atom_q]
  port :pcx_arbr5_src1_arb_req_q => [:pcx_arbr5, :src1_arb_req_q]
  port :pcx_arbr5_src2_arb_atom_q => [:pcx_arbr5, :src2_arb_atom_q]
  port :pcx_arbr5_src2_arb_req_q => [:pcx_arbr5, :src2_arb_req_q]
  port :pcx_arbr5_src3_arb_atom_q => [:pcx_arbr5, :src3_arb_atom_q]
  port :pcx_arbr5_src3_arb_req_q => [:pcx_arbr5, :src3_arb_req_q]
  port :pcx_arbr5_src4_arb_atom_q => [:pcx_arbr5, :src4_arb_atom_q]
  port :pcx_arbr5_src4_arb_req_q => [:pcx_arbr5, :src4_arb_req_q]
  port :pcx_arbr5_src5_arb_atom_q => [:pcx_arbr5, :src5_arb_atom_q]
  port :pcx_arbr5_src5_arb_req_q => [:pcx_arbr5, :src5_arb_req_q]
  port :pcx_arbr5_src6_arb_atom_q => [:pcx_arbr5, :src6_arb_atom_q]
  port :pcx_arbr5_src6_arb_req_q => [:pcx_arbr5, :src6_arb_req_q]
  port :pcx_arbr5_src7_arb_atom_q => [:pcx_arbr5, :src7_arb_atom_q]
  port :pcx_arbr5_src7_arb_req_q => [:pcx_arbr5, :src7_arb_req_q]
  port :pcx_arbr5_src8_arb_atom_q => [:pcx_arbr5, :src8_arb_atom_q]
  port :pcx_arbr5_src8_arb_req_q => [:pcx_arbr5, :src8_arb_req_q]
  port :sctag5_pcx_stall_rq_d1 => [:pcx_arbr5, :stall_q_d1]
  port :tcu_scan_en_arb_rt => [:pcx_arbr5, :tcu_scan_en]
  port :l2clk => [:pcx_arbr5, :l2clk]
  port :pcx_arbr5_scanin => [:pcx_arbr5, :scan_in]
  port :tcu_pce_ov_arb_rt => [:pcx_arbr5, :tcu_pce_ov]
  port :ccx_aclk_arb_rt => [:pcx_arbr5, :ccx_aclk]
  port :ccx_bclk_arb_rt => [:pcx_arbr5, :ccx_bclk]
  port [:pcx_arbr5, :scan_out] => :pcx_arbr5_scanout

  instance :pcx_arbr6, CcxArb
  port [:pcx_arbr6, :arb_grant_a] => :pcx_arbr6_arb_grant_a
  port [:pcx_arbr6, :arb_q0_holdbar_a] => :pcx_arbr6_arb_q0_holdbar_a
  port [:pcx_arbr6, :arb_qsel0_a] => :pcx_arbr6_arb_qsel0_a
  port [:pcx_arbr6, :arb_qsel1_a] => :pcx_arbr6_arb_qsel1_a
  port [:pcx_arbr6, :arb_shift_a] => :pcx_arbr6_arb_shift_a
  port [:pcx_arbr6, :arb_src0_grant_a] => :pcx_arbr6_arb_src0_grant_a
  port [:pcx_arbr6, :arb_src1_grant_a] => :pcx_arbr6_arb_src1_grant_a
  port [:pcx_arbr6, :arb_src2_grant_a] => :pcx_arbr6_arb_src2_grant_a
  port [:pcx_arbr6, :arb_src3_grant_a] => :pcx_arbr6_arb_src3_grant_a
  port [:pcx_arbr6, :arb_src4_grant_a] => :pcx_arbr6_arb_src4_grant_a
  port [:pcx_arbr6, :arb_src5_grant_a] => :pcx_arbr6_arb_src5_grant_a
  port [:pcx_arbr6, :arb_src6_grant_a] => :pcx_arbr6_arb_src6_grant_a
  port [:pcx_arbr6, :arb_src7_grant_a] => :pcx_arbr6_arb_src7_grant_a
  port [:pcx_arbr6, :arb_src8_grant_a] => :arb6_src8_grant_r_unused
  port [:pcx_arbr6, :ccx_dest_atom_a] => :pcx_sctag6_atm_a
  port [:pcx_arbr6, :ccx_dest_data_rdy_a] => :pcx_sctag6_data_rdy_a
  port :pcx_arbr6_src0_arb_atom_q => [:pcx_arbr6, :src0_arb_atom_q]
  port :pcx_arbr6_src0_arb_req_q => [:pcx_arbr6, :src0_arb_req_q]
  port :pcx_arbr6_src1_arb_atom_q => [:pcx_arbr6, :src1_arb_atom_q]
  port :pcx_arbr6_src1_arb_req_q => [:pcx_arbr6, :src1_arb_req_q]
  port :pcx_arbr6_src2_arb_atom_q => [:pcx_arbr6, :src2_arb_atom_q]
  port :pcx_arbr6_src2_arb_req_q => [:pcx_arbr6, :src2_arb_req_q]
  port :pcx_arbr6_src3_arb_atom_q => [:pcx_arbr6, :src3_arb_atom_q]
  port :pcx_arbr6_src3_arb_req_q => [:pcx_arbr6, :src3_arb_req_q]
  port :pcx_arbr6_src4_arb_atom_q => [:pcx_arbr6, :src4_arb_atom_q]
  port :pcx_arbr6_src4_arb_req_q => [:pcx_arbr6, :src4_arb_req_q]
  port :pcx_arbr6_src5_arb_atom_q => [:pcx_arbr6, :src5_arb_atom_q]
  port :pcx_arbr6_src5_arb_req_q => [:pcx_arbr6, :src5_arb_req_q]
  port :pcx_arbr6_src6_arb_atom_q => [:pcx_arbr6, :src6_arb_atom_q]
  port :pcx_arbr6_src6_arb_req_q => [:pcx_arbr6, :src6_arb_req_q]
  port :pcx_arbr6_src7_arb_atom_q => [:pcx_arbr6, :src7_arb_atom_q]
  port :pcx_arbr6_src7_arb_req_q => [:pcx_arbr6, :src7_arb_req_q]
  port :pcx_arbr6_src8_arb_atom_q => [:pcx_arbr6, :src8_arb_atom_q]
  port :pcx_arbr6_src8_arb_req_q => [:pcx_arbr6, :src8_arb_req_q]
  port :sctag6_pcx_stall_rq_d1 => [:pcx_arbr6, :stall_q_d1]
  port :tcu_scan_en_arb_rb => [:pcx_arbr6, :tcu_scan_en]
  port :l2clk => [:pcx_arbr6, :l2clk]
  port :pcx_arbr6_scanin => [:pcx_arbr6, :scan_in]
  port :tcu_pce_ov_arb_rb => [:pcx_arbr6, :tcu_pce_ov]
  port :ccx_aclk_arb_rb => [:pcx_arbr6, :ccx_aclk]
  port :ccx_bclk_arb_rb => [:pcx_arbr6, :ccx_bclk]
  port [:pcx_arbr6, :scan_out] => :pcx_arbr6_scanout

  instance :pcx_arbr7, CcxArb
  port [:pcx_arbr7, :arb_grant_a] => :pcx_arbr7_arb_grant_a
  port [:pcx_arbr7, :arb_q0_holdbar_a] => :pcx_arbr7_arb_q0_holdbar_a
  port [:pcx_arbr7, :arb_qsel0_a] => :pcx_arbr7_arb_qsel0_a
  port [:pcx_arbr7, :arb_qsel1_a] => :pcx_arbr7_arb_qsel1_a
  port [:pcx_arbr7, :arb_shift_a] => :pcx_arbr7_arb_shift_a
  port [:pcx_arbr7, :arb_src0_grant_a] => :pcx_arbr7_arb_src0_grant_a
  port [:pcx_arbr7, :arb_src1_grant_a] => :pcx_arbr7_arb_src1_grant_a
  port [:pcx_arbr7, :arb_src2_grant_a] => :pcx_arbr7_arb_src2_grant_a
  port [:pcx_arbr7, :arb_src3_grant_a] => :pcx_arbr7_arb_src3_grant_a
  port [:pcx_arbr7, :arb_src4_grant_a] => :pcx_arbr7_arb_src4_grant_a
  port [:pcx_arbr7, :arb_src5_grant_a] => :pcx_arbr7_arb_src5_grant_a
  port [:pcx_arbr7, :arb_src6_grant_a] => :pcx_arbr7_arb_src6_grant_a
  port [:pcx_arbr7, :arb_src7_grant_a] => :pcx_arbr7_arb_src7_grant_a
  port [:pcx_arbr7, :arb_src8_grant_a] => :arb7_src8_grant_r_unused
  port [:pcx_arbr7, :ccx_dest_atom_a] => :pcx_sctag7_atm_a
  port [:pcx_arbr7, :ccx_dest_data_rdy_a] => :pcx_sctag7_data_rdy_a
  port :pcx_arbr7_src0_arb_atom_q => [:pcx_arbr7, :src0_arb_atom_q]
  port :pcx_arbr7_src0_arb_req_q => [:pcx_arbr7, :src0_arb_req_q]
  port :pcx_arbr7_src1_arb_atom_q => [:pcx_arbr7, :src1_arb_atom_q]
  port :pcx_arbr7_src1_arb_req_q => [:pcx_arbr7, :src1_arb_req_q]
  port :pcx_arbr7_src2_arb_atom_q => [:pcx_arbr7, :src2_arb_atom_q]
  port :pcx_arbr7_src2_arb_req_q => [:pcx_arbr7, :src2_arb_req_q]
  port :pcx_arbr7_src3_arb_atom_q => [:pcx_arbr7, :src3_arb_atom_q]
  port :pcx_arbr7_src3_arb_req_q => [:pcx_arbr7, :src3_arb_req_q]
  port :pcx_arbr7_src4_arb_atom_q => [:pcx_arbr7, :src4_arb_atom_q]
  port :pcx_arbr7_src4_arb_req_q => [:pcx_arbr7, :src4_arb_req_q]
  port :pcx_arbr7_src5_arb_atom_q => [:pcx_arbr7, :src5_arb_atom_q]
  port :pcx_arbr7_src5_arb_req_q => [:pcx_arbr7, :src5_arb_req_q]
  port :pcx_arbr7_src6_arb_atom_q => [:pcx_arbr7, :src6_arb_atom_q]
  port :pcx_arbr7_src6_arb_req_q => [:pcx_arbr7, :src6_arb_req_q]
  port :pcx_arbr7_src7_arb_atom_q => [:pcx_arbr7, :src7_arb_atom_q]
  port :pcx_arbr7_src7_arb_req_q => [:pcx_arbr7, :src7_arb_req_q]
  port :pcx_arbr7_src8_arb_atom_q => [:pcx_arbr7, :src8_arb_atom_q]
  port :pcx_arbr7_src8_arb_req_q => [:pcx_arbr7, :src8_arb_req_q]
  port :sctag7_pcx_stall_rq_d1 => [:pcx_arbr7, :stall_q_d1]
  port :tcu_scan_en_arb_rb => [:pcx_arbr7, :tcu_scan_en]
  port :l2clk => [:pcx_arbr7, :l2clk]
  port :pcx_arbr7_scanin => [:pcx_arbr7, :scan_in]
  port :tcu_pce_ov_arb_rb => [:pcx_arbr7, :tcu_pce_ov]
  port :ccx_aclk_arb_rb => [:pcx_arbr7, :ccx_aclk]
  port :ccx_bclk_arb_rb => [:pcx_arbr7, :ccx_bclk]
  port [:pcx_arbr7, :scan_out] => :pcx_arbr7_scanout

  instance :pcx_arbr8, CcxArb
  port [:pcx_arbr8, :arb_grant_a] => :pcx_arbr8_arb_grant_a
  port [:pcx_arbr8, :arb_q0_holdbar_a] => :pcx_arbr8_arb_q0_holdbar_a
  port [:pcx_arbr8, :arb_qsel0_a] => :pcx_arbr8_arb_qsel0_a
  port [:pcx_arbr8, :arb_qsel1_a] => :pcx_arbr8_arb_qsel1_a
  port [:pcx_arbr8, :arb_shift_a] => :pcx_arbr8_arb_shift_a
  port [:pcx_arbr8, :arb_src0_grant_a] => :pcx_arbr8_arb_src0_grant_a
  port [:pcx_arbr8, :arb_src1_grant_a] => :pcx_arbr8_arb_src1_grant_a
  port [:pcx_arbr8, :arb_src2_grant_a] => :pcx_arbr8_arb_src2_grant_a
  port [:pcx_arbr8, :arb_src3_grant_a] => :pcx_arbr8_arb_src3_grant_a
  port [:pcx_arbr8, :arb_src4_grant_a] => :pcx_arbr8_arb_src4_grant_a
  port [:pcx_arbr8, :arb_src5_grant_a] => :pcx_arbr8_arb_src5_grant_a
  port [:pcx_arbr8, :arb_src6_grant_a] => :pcx_arbr8_arb_src6_grant_a
  port [:pcx_arbr8, :arb_src7_grant_a] => :pcx_arbr8_arb_src7_grant_a
  port [:pcx_arbr8, :arb_src8_grant_a] => :arb8_src8_grant_r_unused
  port [:pcx_arbr8, :ccx_dest_atom_a] => :arb8_dest_atom_r_unused
  port [:pcx_arbr8, :ccx_dest_data_rdy_a] => :pcx_fpio_data_rdy_a_unused
  port :pcx_arbr8_src0_arb_atom_q => [:pcx_arbr8, :src0_arb_atom_q]
  port :pcx_arbr8_src0_arb_req_q => [:pcx_arbr8, :src0_arb_req_q]
  port :pcx_arbr8_src1_arb_atom_q => [:pcx_arbr8, :src1_arb_atom_q]
  port :pcx_arbr8_src1_arb_req_q => [:pcx_arbr8, :src1_arb_req_q]
  port :pcx_arbr8_src2_arb_atom_q => [:pcx_arbr8, :src2_arb_atom_q]
  port :pcx_arbr8_src2_arb_req_q => [:pcx_arbr8, :src2_arb_req_q]
  port :pcx_arbr8_src3_arb_atom_q => [:pcx_arbr8, :src3_arb_atom_q]
  port :pcx_arbr8_src3_arb_req_q => [:pcx_arbr8, :src3_arb_req_q]
  port :pcx_arbr8_src4_arb_atom_q => [:pcx_arbr8, :src4_arb_atom_q]
  port :pcx_arbr8_src4_arb_req_q => [:pcx_arbr8, :src4_arb_req_q]
  port :pcx_arbr8_src5_arb_atom_q => [:pcx_arbr8, :src5_arb_atom_q]
  port :pcx_arbr8_src5_arb_req_q => [:pcx_arbr8, :src5_arb_req_q]
  port :pcx_arbr8_src6_arb_atom_q => [:pcx_arbr8, :src6_arb_atom_q]
  port :pcx_arbr8_src6_arb_req_q => [:pcx_arbr8, :src6_arb_req_q]
  port :pcx_arbr8_src7_arb_atom_q => [:pcx_arbr8, :src7_arb_atom_q]
  port :pcx_arbr8_src7_arb_req_q => [:pcx_arbr8, :src7_arb_req_q]
  port :pcx_arbr8_src8_arb_atom_q => [:pcx_arbr8, :src8_arb_atom_q]
  port :pcx_arbr8_src8_arb_req_q => [:pcx_arbr8, :src8_arb_req_q]
  port :io_pcx_stall_rq_d1 => [:pcx_arbr8, :stall_q_d1]
  port :tcu_scan_en_arb_rt => [:pcx_arbr8, :tcu_scan_en]
  port :l2clk => [:pcx_arbr8, :l2clk]
  port :pcx_arbr8_scanin => [:pcx_arbr8, :scan_in]
  port :tcu_pce_ov_arb_rt => [:pcx_arbr8, :tcu_pce_ov]
  port :ccx_aclk_arb_rt => [:pcx_arbr8, :ccx_aclk]
  port :ccx_bclk_arb_rt => [:pcx_arbr8, :ccx_bclk]
  port [:pcx_arbr8, :scan_out] => :pcx_arbr8_scanout

  behavior do
    arb_grant_l_unused <= cat(
      arb8_grant_l_a[8], arb7_grant_l_a[8], arb6_grant_l_a[8], arb5_grant_l_a[8], arb4_grant_l_a[8],
      arb3_grant_l_a[8], arb2_grant_l_a[8], arb1_grant_l_a[8], arb0_grant_l_a[8]
    )
    arb_q0_hold_l_unused <= cat(
      arb8_q0_holdbar_l_a[8], arb7_q0_holdbar_l_a[8], arb6_q0_holdbar_l_a[8], arb5_q0_holdbar_l_a[8],
      arb4_q0_holdbar_l_a[8], arb3_q0_holdbar_l_a[8], arb2_q0_holdbar_l_a[8], arb1_q0_holdbar_l_a[8],
      arb0_q0_holdbar_l_a[8]
    )
    arb_qsel0_l_unused <= cat(
      arb8_qsel0_l_a[8], arb7_qsel0_l_a[8], arb6_qsel0_l_a[8], arb5_qsel0_l_a[8], arb4_qsel0_l_a[8],
      arb3_qsel0_l_a[8], arb2_qsel0_l_a[8], arb1_qsel0_l_a[8], arb0_qsel0_l_a[8]
    )
    arb_qsel1_l_unused <= cat(
      arb8_qsel1_l_a[8], arb7_qsel1_l_a[8], arb6_qsel1_l_a[8], arb5_qsel1_l_a[8], arb4_qsel1_l_a[8],
      arb3_qsel1_l_a[8], arb2_qsel1_l_a[8], arb1_qsel1_l_a[8], arb0_qsel1_l_a[8]
    )
    arb_shift_l_unused <= cat(
      arb8_shift_l_a[8], arb7_shift_l_a[8], arb6_shift_l_a[8], arb5_shift_l_a[8], arb4_shift_l_a[8],
      arb3_shift_l_a[8], arb2_shift_l_a[8], arb1_shift_l_a[8], arb0_shift_l_a[8]
    )
    arb_grant_r_unused <= cat(
      arb8_grant_r_a[8], arb7_grant_r_a[8], arb6_grant_r_a[8], arb5_grant_r_a[8], arb4_grant_r_a[8],
      arb3_grant_r_a[8], arb2_grant_r_a[8], arb1_grant_r_a[8], arb0_grant_r_a[8]
    )
    arb_q0_hold_r_unused <= cat(
      arb8_q0_holdbar_r_a[8], arb7_q0_holdbar_r_a[8], arb6_q0_holdbar_r_a[8], arb5_q0_holdbar_r_a[8],
      arb4_q0_holdbar_r_a[8], arb3_q0_holdbar_r_a[8], arb2_q0_holdbar_r_a[8], arb1_q0_holdbar_r_a[8],
      arb0_q0_holdbar_r_a[8]
    )
    arb_qsel0_r_unused <= cat(
      arb8_qsel0_r_a[8], arb7_qsel0_r_a[8], arb6_qsel0_r_a[8], arb5_qsel0_r_a[8], arb4_qsel0_r_a[8],
      arb3_qsel0_r_a[8], arb2_qsel0_r_a[8], arb1_qsel0_r_a[8], arb0_qsel0_r_a[8]
    )
    arb_qsel1_r_unused <= cat(
      arb8_qsel1_r_a[8], arb7_qsel1_r_a[8], arb6_qsel1_r_a[8], arb5_qsel1_r_a[8], arb4_qsel1_r_a[8],
      arb3_qsel1_r_a[8], arb2_qsel1_r_a[8], arb1_qsel1_r_a[8], arb0_qsel1_r_a[8]
    )
    arb_shift_r_unused <= cat(
      arb8_shift_r_a[8], arb7_shift_r_a[8], arb6_shift_r_a[8], arb5_shift_r_a[8], arb4_shift_r_a[8],
      arb3_shift_r_a[8], arb2_shift_r_a[8], arb1_shift_r_a[8], arb0_shift_r_a[8]
    )
    bfd4_scanin <= scan_in
    bfd5_scanin <= bfd4_scanout
    bfg4_scanin <= bfd5_scanout
    bfg1_scanin <= bfg4_scanout
    bfd1_scanin <= bfg1_scanout
    bfd0_scanin <= bfd1_scanout
    bfd_io_scanin <= bfd0_scanout
    bfg8_scanin <= bfd_io_scanout
    bfg0_scanin <= bfg8_scanout
    pcx_arbl0_scanin <= bfg0_scanout
    pcx_arbl4_scanin <= pcx_arbl0_scanout
    pcx_arbl8_scanin <= pcx_arbl4_scanout
    pcx_arbl3_scanin <= pcx_arbl8_scanout
    pcx_arbl5_scanin <= pcx_arbl3_scanout
    pcx_arbl1_scanin <= pcx_arbl5_scanout
    pcx_arbl7_scanin <= pcx_arbl1_scanout
    pcx_arbl2_scanin <= pcx_arbl7_scanout
    pcx_arbl6_scanin <= pcx_arbl2_scanout
    bfg2_scanin <= pcx_arbl6_scanout
    bfd2_scanin <= bfg2_scanout
    bfd3_scanin <= bfd2_scanout
    bfg3_scanin <= bfd3_scanout
    bfg7_scanin <= bfg3_scanout
    bfd7_scanin <= bfg7_scanout
    bfd6_scanin <= bfd7_scanout
    bfg6_scanin <= bfd6_scanout
    pcx_arbr6_scanin <= bfg6_scanout
    pcx_arbr2_scanin <= pcx_arbr6_scanout
    pcx_arbr7_scanin <= pcx_arbr2_scanout
    pcx_arbr1_scanin <= pcx_arbr7_scanout
    pcx_arbr5_scanin <= pcx_arbr1_scanout
    pcx_arbr3_scanin <= pcx_arbr5_scanout
    pcx_arbr8_scanin <= pcx_arbr3_scanout
    pcx_arbr4_scanin <= pcx_arbr8_scanout
    pcx_arbr0_scanin <= pcx_arbr4_scanout
    bfg5_scanin <= pcx_arbr0_scanout
    pcx_dpa_scanin <= bfg5_scanout
    scan_out <= pcx_dpa_scanout
    pcx_fpio_data_px2 <= i_bufd_io_dout
    i_bufd_sct1_1_din <= cat(pcx_sctag1_data_rdy_px1_0, pcx_sctag1_atm_px1_0)
    pcx_sctag1_atm_px1 <= i_bufd_sct1_1_dout[0]
    pcx_sctag1_data_rdy_px1 <= i_bufd_sct1_1_dout[1]
    i_bufd_sct3_1_din <= cat(pcx_sctag3_data_rdy_px1_0, pcx_sctag3_atm_px1_0)
    pcx_sctag3_atm_px1 <= i_bufd_sct3_1_dout[0]
    pcx_sctag3_data_rdy_px1 <= i_bufd_sct3_1_dout[1]
    i_bufd_sct5_1_din <= cat(pcx_sctag5_data_rdy_px1_0, pcx_sctag5_atm_px1_0)
    pcx_sctag5_atm_px1 <= i_bufd_sct5_1_dout[0]
    pcx_sctag5_data_rdy_px1 <= i_bufd_sct5_1_dout[1]
    i_bufd_sct7_1_din <= cat(pcx_sctag7_data_rdy_px1_0, pcx_sctag7_atm_px1_0)
    pcx_sctag7_atm_px1 <= i_bufd_sct7_1_dout[0]
    pcx_sctag7_data_rdy_px1 <= i_bufd_sct7_1_dout[1]
    pcx_spc0_grant_a_0 <= i_bufg_spc0_dout
    pcx_spc1_grant_a_0 <= i_bufg_spc1_dout
    pcx_spc2_grant_a_0 <= i_bufg_spc2_dout
    pcx_spc3_grant_a_0 <= i_bufg_spc3_dout
    pcx_spc4_grant_a_0 <= i_bufg_spc4_dout
    pcx_spc5_grant_a_0 <= i_bufg_spc5_dout
    pcx_spc6_grant_a_0 <= i_bufg_spc6_dout
    pcx_spc7_grant_a_0 <= i_bufg_spc7_dout
    grant8_unused <= bfg8_pcx_spc_grant_px[8..0]
    io_pcx_stall_pq_d1 <= bfg8_pcx_spc_grant_px[9]
    rdy8_1_unused <= bfg8_pcx_spc_grant_px[10]
    pcx_fpio_data_rdy_px1 <= bfg8_pcx_spc_grant_px[11]
    fpio_atm2_unused <= bfg8_pcx_spc_grant_px[12]
    fpio_atm1_unused <= bfg8_pcx_spc_grant_px[13]
    bfg8_pcx_spc_grant_pa <= cat(
      lit(0, width: 2), pcx_fpio_data_rdy_a, lit(0, width: 1), io_pcx_stall_pq_buf, lit(0, width: 9)
    )
    pcx_spc0_grant_px <= bfg0_pcx_spc_grant_px[8..0]
    sctag0_pcx_stall_pq_d1 <= bfg0_pcx_spc_grant_px[9]
    pcx_sctag1_data_rdy_px1_0 <= bfg0_pcx_spc_grant_px[10]
    pcx_sctag0_data_rdy_px1 <= bfg0_pcx_spc_grant_px[11]
    pcx_sctag1_atm_px1_0 <= bfg0_pcx_spc_grant_px[12]
    pcx_sctag0_atm_px1 <= bfg0_pcx_spc_grant_px[13]
    bfg0_pcx_spc_grant_pa <= cat(
      pcx_sctag0_atm_a, pcx_sctag1_atm_a, pcx_sctag0_data_rdy_a, pcx_sctag1_data_rdy_a,
      sctag0_pcx_stall_pq_buf, pcx_spc0_grant_a_0
    )
    pcx_spc1_grant_px <= bfg1_pcx_spc_grant_px[8..0]
    sctag1_pcx_stall_pq_d1 <= bfg1_pcx_spc_grant_px[9]
    rdy11_unused <= bfg1_pcx_spc_grant_px[10]
    rdy10_unused <= bfg1_pcx_spc_grant_px[11]
    atm11_unused <= bfg1_pcx_spc_grant_px[12]
    atm10_unused <= bfg1_pcx_spc_grant_px[13]
    bfg1_pcx_spc_grant_pa <= cat(lit(0, width: 4), sctag1_pcx_stall_pq_buf, pcx_spc1_grant_a_0)
    pcx_spc2_grant_px <= bfg2_pcx_spc_grant_px[8..0]
    sctag2_pcx_stall_pq_d1 <= bfg2_pcx_spc_grant_px[9]
    pcx_sctag3_data_rdy_px1_0 <= bfg2_pcx_spc_grant_px[10]
    pcx_sctag2_data_rdy_px1 <= bfg2_pcx_spc_grant_px[11]
    pcx_sctag3_atm_px1_0 <= bfg2_pcx_spc_grant_px[12]
    pcx_sctag2_atm_px1 <= bfg2_pcx_spc_grant_px[13]
    bfg2_pcx_spc_grant_pa <= cat(
      pcx_sctag2_atm_a, pcx_sctag3_atm_a, pcx_sctag2_data_rdy_a, pcx_sctag3_data_rdy_a,
      sctag2_pcx_stall_pq_buf, pcx_spc2_grant_a_0
    )
    pcx_spc3_grant_px <= bfg3_pcx_spc_grant_px[8..0]
    sctag3_pcx_stall_pq_d1 <= bfg3_pcx_spc_grant_px[9]
    rdy31_unused <= bfg3_pcx_spc_grant_px[10]
    rdy30_unused <= bfg3_pcx_spc_grant_px[11]
    atm31_unused <= bfg3_pcx_spc_grant_px[12]
    atm30_unused <= bfg3_pcx_spc_grant_px[13]
    bfg3_pcx_spc_grant_pa <= cat(lit(0, width: 4), sctag3_pcx_stall_pq_buf, pcx_spc3_grant_a_0)
    pcx_spc4_grant_px <= bfg4_pcx_spc_grant_px[8..0]
    sctag4_pcx_stall_pq_d1 <= bfg4_pcx_spc_grant_px[9]
    pcx_sctag5_data_rdy_px1_0 <= bfg4_pcx_spc_grant_px[10]
    pcx_sctag4_data_rdy_px1 <= bfg4_pcx_spc_grant_px[11]
    pcx_sctag5_atm_px1_0 <= bfg4_pcx_spc_grant_px[12]
    pcx_sctag4_atm_px1 <= bfg4_pcx_spc_grant_px[13]
    bfg4_pcx_spc_grant_pa <= cat(
      pcx_sctag4_atm_a, pcx_sctag5_atm_a, pcx_sctag4_data_rdy_a, pcx_sctag5_data_rdy_a,
      sctag4_pcx_stall_pq_buf, pcx_spc4_grant_a_0
    )
    pcx_spc5_grant_px <= bfg5_pcx_spc_grant_px[8..0]
    sctag5_pcx_stall_pq_d1 <= bfg5_pcx_spc_grant_px[9]
    rdy51_unused <= bfg5_pcx_spc_grant_px[10]
    rdy50_unused <= bfg5_pcx_spc_grant_px[11]
    atm51_unused <= bfg5_pcx_spc_grant_px[12]
    atm50_unused <= bfg5_pcx_spc_grant_px[13]
    bfg5_pcx_spc_grant_pa <= cat(lit(0, width: 4), sctag5_pcx_stall_pq_buf, pcx_spc5_grant_a_0)
    pcx_spc6_grant_px <= bfg6_pcx_spc_grant_px[8..0]
    sctag6_pcx_stall_pq_d1 <= bfg6_pcx_spc_grant_px[9]
    pcx_sctag7_data_rdy_px1_0 <= bfg6_pcx_spc_grant_px[10]
    pcx_sctag6_data_rdy_px1 <= bfg6_pcx_spc_grant_px[11]
    pcx_sctag7_atm_px1_0 <= bfg6_pcx_spc_grant_px[12]
    pcx_sctag6_atm_px1 <= bfg6_pcx_spc_grant_px[13]
    bfg6_pcx_spc_grant_pa <= cat(
      pcx_sctag6_atm_a, pcx_sctag7_atm_a, pcx_sctag6_data_rdy_a, pcx_sctag7_data_rdy_a,
      sctag6_pcx_stall_pq_buf, pcx_spc6_grant_a_0
    )
    pcx_spc7_grant_px <= bfg7_pcx_spc_grant_px[8..0]
    sctag7_pcx_stall_pq_d1 <= bfg7_pcx_spc_grant_px[9]
    rdy71_unused <= bfg7_pcx_spc_grant_px[10]
    rdy70_unused <= bfg7_pcx_spc_grant_px[11]
    atm71_unused <= bfg7_pcx_spc_grant_px[12]
    atm70_unused <= bfg7_pcx_spc_grant_px[13]
    bfg7_pcx_spc_grant_pa <= cat(lit(0, width: 4), sctag7_pcx_stall_pq_buf, pcx_spc7_grant_a_0)
    i_bufq_spc0_l_din <= cat(spc0_pcx_req_pq, spc0_pcx_atm_pq)
    spc0_pcx_atm_pq_l_0 <= i_bufq_spc0_l_dout[8..0]
    spc0_pcx_req_pq_l_0 <= i_bufq_spc0_l_dout[17..9]
    i_bufq_spc0_r_din <= cat(spc0_pcx_req_pq, spc0_pcx_atm_pq)
    spc0_pcx_atm_pq_r_0 <= i_bufq_spc0_r_dout[8..0]
    spc0_pcx_req_pq_r_0 <= i_bufq_spc0_r_dout[17..9]
    i_bufq_spc1_l_din <= cat(spc1_pcx_req_pq, spc1_pcx_atm_pq)
    spc1_pcx_atm_pq_l_0 <= i_bufq_spc1_l_dout[8..0]
    spc1_pcx_req_pq_l_0 <= i_bufq_spc1_l_dout[17..9]
    i_bufq_spc1_r_din <= cat(spc1_pcx_req_pq, spc1_pcx_atm_pq)
    spc1_pcx_atm_pq_r_0 <= i_bufq_spc1_r_dout[8..0]
    spc1_pcx_req_pq_r_0 <= i_bufq_spc1_r_dout[17..9]
    i_bufq_spc2_l_din <= cat(spc2_pcx_req_pq, spc2_pcx_atm_pq)
    spc2_pcx_atm_pq_l_0 <= i_bufq_spc2_l_dout[8..0]
    spc2_pcx_req_pq_l_0 <= i_bufq_spc2_l_dout[17..9]
    i_bufq_spc2_r_din <= cat(spc2_pcx_req_pq, spc2_pcx_atm_pq)
    spc2_pcx_atm_pq_r_0 <= i_bufq_spc2_r_dout[8..0]
    spc2_pcx_req_pq_r_0 <= i_bufq_spc2_r_dout[17..9]
    i_bufq_spc3_l_din <= cat(spc3_pcx_req_pq, spc3_pcx_atm_pq)
    spc3_pcx_atm_pq_l_0 <= i_bufq_spc3_l_dout[8..0]
    spc3_pcx_req_pq_l_0 <= i_bufq_spc3_l_dout[17..9]
    i_bufq_spc3_r_din <= cat(spc3_pcx_req_pq, spc3_pcx_atm_pq)
    spc3_pcx_atm_pq_r_0 <= i_bufq_spc3_r_dout[8..0]
    spc3_pcx_req_pq_r_0 <= i_bufq_spc3_r_dout[17..9]
    i_bufq_spc4_l_din <= cat(spc4_pcx_req_pq, spc4_pcx_atm_pq)
    spc4_pcx_atm_pq_l_0 <= i_bufq_spc4_l_dout[8..0]
    spc4_pcx_req_pq_l_0 <= i_bufq_spc4_l_dout[17..9]
    i_bufq_spc4_r_din <= cat(spc4_pcx_req_pq, spc4_pcx_atm_pq)
    spc4_pcx_atm_pq_r_0 <= i_bufq_spc4_r_dout[8..0]
    spc4_pcx_req_pq_r_0 <= i_bufq_spc4_r_dout[17..9]
    i_bufq_spc5_l_din <= cat(spc5_pcx_req_pq, spc5_pcx_atm_pq)
    spc5_pcx_atm_pq_l_0 <= i_bufq_spc5_l_dout[8..0]
    spc5_pcx_req_pq_l_0 <= i_bufq_spc5_l_dout[17..9]
    i_bufq_spc5_r_din <= cat(spc5_pcx_req_pq, spc5_pcx_atm_pq)
    spc5_pcx_atm_pq_r_0 <= i_bufq_spc5_r_dout[8..0]
    spc5_pcx_req_pq_r_0 <= i_bufq_spc5_r_dout[17..9]
    i_bufq_spc6_l_din <= cat(spc6_pcx_req_pq, spc6_pcx_atm_pq)
    spc6_pcx_atm_pq_l_0 <= i_bufq_spc6_l_dout[8..0]
    spc6_pcx_req_pq_l_0 <= i_bufq_spc6_l_dout[17..9]
    i_bufq_spc6_r_din <= cat(spc6_pcx_req_pq, spc6_pcx_atm_pq)
    spc6_pcx_atm_pq_r_0 <= i_bufq_spc6_r_dout[8..0]
    spc6_pcx_req_pq_r_0 <= i_bufq_spc6_r_dout[17..9]
    i_bufq_spc7_l_din <= cat(spc7_pcx_req_pq, spc7_pcx_atm_pq)
    spc7_pcx_atm_pq_l_0 <= i_bufq_spc7_l_dout[8..0]
    spc7_pcx_req_pq_l_0 <= i_bufq_spc7_l_dout[17..9]
    i_bufq_spc7_r_din <= cat(spc7_pcx_req_pq, spc7_pcx_atm_pq)
    spc7_pcx_atm_pq_r_0 <= i_bufq_spc7_r_dout[8..0]
    spc7_pcx_req_pq_r_0 <= i_bufq_spc7_r_dout[17..9]
    spc0_pcx_data_a <= i_bufd_spc0_1_dout
    spc1_pcx_data_a <= i_bufd_spc1_1_dout
    spc2_pcx_data_a <= i_bufd_spc2_1_dout
    spc3_pcx_data_a <= i_bufd_spc3_1_dout
    spc4_pcx_data_a <= i_bufd_spc4_1_dout
    spc5_pcx_data_a <= i_bufd_spc5_1_dout
    spc6_pcx_data_a <= i_bufd_spc6_1_dout
    spc7_pcx_data_a <= i_bufd_spc7_1_dout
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
    pcx_fpio_data_x_l <= pcx_dpa_pcx_io_data_x_
    pcx_scache0_data_x_l <= pcx_dpa_pcx_scache0_data_x_
    pcx_scache1_data_x_l <= pcx_dpa_pcx_scache1_data_x_
    pcx_scache2_data_x_l <= pcx_dpa_pcx_scache2_data_x_
    pcx_scache3_data_x_l <= pcx_dpa_pcx_scache3_data_x_
    pcx_scache4_data_x_l <= pcx_dpa_pcx_scache4_data_x_
    pcx_scache5_data_x_l <= pcx_dpa_pcx_scache5_data_x_
    pcx_scache6_data_x_l <= pcx_dpa_pcx_scache6_data_x_
    pcx_scache7_data_x_l <= pcx_dpa_pcx_scache7_data_x_
    pcx_dpa_arb0_grant_l_a <= arb0_grant_l_a[7..0]
    pcx_dpa_arb0_q0_holdbar_l_a <= arb0_q0_holdbar_l_a[7..0]
    pcx_dpa_arb0_qsel0_l_a <= arb0_qsel0_l_a[7..0]
    pcx_dpa_arb0_qsel1_l_a <= arb0_qsel1_l_a[7..0]
    pcx_dpa_arb0_shift_l_a <= arb0_shift_l_a[7..0]
    pcx_dpa_arb1_grant_l_a <= arb1_grant_l_a[7..0]
    pcx_dpa_arb1_q0_holdbar_l_a <= arb1_q0_holdbar_l_a[7..0]
    pcx_dpa_arb1_qsel0_l_a <= arb1_qsel0_l_a[7..0]
    pcx_dpa_arb1_qsel1_l_a <= arb1_qsel1_l_a[7..0]
    pcx_dpa_arb1_shift_l_a <= arb1_shift_l_a[7..0]
    pcx_dpa_arb2_grant_l_a <= arb2_grant_l_a[7..0]
    pcx_dpa_arb2_q0_holdbar_l_a <= arb2_q0_holdbar_l_a[7..0]
    pcx_dpa_arb2_qsel0_l_a <= arb2_qsel0_l_a[7..0]
    pcx_dpa_arb2_qsel1_l_a <= arb2_qsel1_l_a[7..0]
    pcx_dpa_arb2_shift_l_a <= arb2_shift_l_a[7..0]
    pcx_dpa_arb3_grant_l_a <= arb3_grant_l_a[7..0]
    pcx_dpa_arb3_q0_holdbar_l_a <= arb3_q0_holdbar_l_a[7..0]
    pcx_dpa_arb3_qsel0_l_a <= arb3_qsel0_l_a[7..0]
    pcx_dpa_arb3_qsel1_l_a <= arb3_qsel1_l_a[7..0]
    pcx_dpa_arb3_shift_l_a <= arb3_shift_l_a[7..0]
    pcx_dpa_arb4_grant_l_a <= arb4_grant_l_a[7..0]
    pcx_dpa_arb4_q0_holdbar_l_a <= arb4_q0_holdbar_l_a[7..0]
    pcx_dpa_arb4_qsel0_l_a <= arb4_qsel0_l_a[7..0]
    pcx_dpa_arb4_qsel1_l_a <= arb4_qsel1_l_a[7..0]
    pcx_dpa_arb4_shift_l_a <= arb4_shift_l_a[7..0]
    pcx_dpa_arb5_grant_l_a <= arb5_grant_l_a[7..0]
    pcx_dpa_arb5_q0_holdbar_l_a <= arb5_q0_holdbar_l_a[7..0]
    pcx_dpa_arb5_qsel0_l_a <= arb5_qsel0_l_a[7..0]
    pcx_dpa_arb5_qsel1_l_a <= arb5_qsel1_l_a[7..0]
    pcx_dpa_arb5_shift_l_a <= arb5_shift_l_a[7..0]
    pcx_dpa_arb6_grant_l_a <= arb6_grant_l_a[7..0]
    pcx_dpa_arb6_q0_holdbar_l_a <= arb6_q0_holdbar_l_a[7..0]
    pcx_dpa_arb6_qsel0_l_a <= arb6_qsel0_l_a[7..0]
    pcx_dpa_arb6_qsel1_l_a <= arb6_qsel1_l_a[7..0]
    pcx_dpa_arb6_shift_l_a <= arb6_shift_l_a[7..0]
    pcx_dpa_arb7_grant_l_a <= arb7_grant_l_a[7..0]
    pcx_dpa_arb7_q0_holdbar_l_a <= arb7_q0_holdbar_l_a[7..0]
    pcx_dpa_arb7_qsel0_l_a <= arb7_qsel0_l_a[7..0]
    pcx_dpa_arb7_qsel1_l_a <= arb7_qsel1_l_a[7..0]
    pcx_dpa_arb7_shift_l_a <= arb7_shift_l_a[7..0]
    pcx_dpa_arb8_grant_l_a <= arb8_grant_l_a[7..0]
    pcx_dpa_arb8_q0_holdbar_l_a <= arb8_q0_holdbar_l_a[7..0]
    pcx_dpa_arb8_qsel0_l_a <= arb8_qsel0_l_a[7..0]
    pcx_dpa_arb8_qsel1_l_a <= arb8_qsel1_l_a[7..0]
    pcx_dpa_arb8_shift_l_a <= arb8_shift_l_a[7..0]
    pcx_dpa_arb0_grant_r_a <= arb0_grant_r_a[7..0]
    pcx_dpa_arb0_q0_holdbar_r_a <= arb0_q0_holdbar_r_a[7..0]
    pcx_dpa_arb0_qsel0_r_a <= arb0_qsel0_r_a[7..0]
    pcx_dpa_arb0_qsel1_r_a <= arb0_qsel1_r_a[7..0]
    pcx_dpa_arb0_shift_r_a <= arb0_shift_r_a[7..0]
    pcx_dpa_arb1_grant_r_a <= arb1_grant_r_a[7..0]
    pcx_dpa_arb1_q0_holdbar_r_a <= arb1_q0_holdbar_r_a[7..0]
    pcx_dpa_arb1_qsel0_r_a <= arb1_qsel0_r_a[7..0]
    pcx_dpa_arb1_qsel1_r_a <= arb1_qsel1_r_a[7..0]
    pcx_dpa_arb1_shift_r_a <= arb1_shift_r_a[7..0]
    pcx_dpa_arb2_grant_r_a <= arb2_grant_r_a[7..0]
    pcx_dpa_arb2_q0_holdbar_r_a <= arb2_q0_holdbar_r_a[7..0]
    pcx_dpa_arb2_qsel0_r_a <= arb2_qsel0_r_a[7..0]
    pcx_dpa_arb2_qsel1_r_a <= arb2_qsel1_r_a[7..0]
    pcx_dpa_arb2_shift_r_a <= arb2_shift_r_a[7..0]
    pcx_dpa_arb3_grant_r_a <= arb3_grant_r_a[7..0]
    pcx_dpa_arb3_q0_holdbar_r_a <= arb3_q0_holdbar_r_a[7..0]
    pcx_dpa_arb3_qsel0_r_a <= arb3_qsel0_r_a[7..0]
    pcx_dpa_arb3_qsel1_r_a <= arb3_qsel1_r_a[7..0]
    pcx_dpa_arb3_shift_r_a <= arb3_shift_r_a[7..0]
    pcx_dpa_arb4_grant_r_a <= arb4_grant_r_a[7..0]
    pcx_dpa_arb4_q0_holdbar_r_a <= arb4_q0_holdbar_r_a[7..0]
    pcx_dpa_arb4_qsel0_r_a <= arb4_qsel0_r_a[7..0]
    pcx_dpa_arb4_qsel1_r_a <= arb4_qsel1_r_a[7..0]
    pcx_dpa_arb4_shift_r_a <= arb4_shift_r_a[7..0]
    pcx_dpa_arb5_grant_r_a <= arb5_grant_r_a[7..0]
    pcx_dpa_arb5_q0_holdbar_r_a <= arb5_q0_holdbar_r_a[7..0]
    pcx_dpa_arb5_qsel0_r_a <= arb5_qsel0_r_a[7..0]
    pcx_dpa_arb5_qsel1_r_a <= arb5_qsel1_r_a[7..0]
    pcx_dpa_arb5_shift_r_a <= arb5_shift_r_a[7..0]
    pcx_dpa_arb6_grant_r_a <= arb6_grant_r_a[7..0]
    pcx_dpa_arb6_q0_holdbar_r_a <= arb6_q0_holdbar_r_a[7..0]
    pcx_dpa_arb6_qsel0_r_a <= arb6_qsel0_r_a[7..0]
    pcx_dpa_arb6_qsel1_r_a <= arb6_qsel1_r_a[7..0]
    pcx_dpa_arb6_shift_r_a <= arb6_shift_r_a[7..0]
    pcx_dpa_arb7_grant_r_a <= arb7_grant_r_a[7..0]
    pcx_dpa_arb7_q0_holdbar_r_a <= arb7_q0_holdbar_r_a[7..0]
    pcx_dpa_arb7_qsel0_r_a <= arb7_qsel0_r_a[7..0]
    pcx_dpa_arb7_qsel1_r_a <= arb7_qsel1_r_a[7..0]
    pcx_dpa_arb7_shift_r_a <= arb7_shift_r_a[7..0]
    pcx_dpa_arb8_grant_r_a <= arb8_grant_r_a[7..0]
    pcx_dpa_arb8_q0_holdbar_r_a <= arb8_q0_holdbar_r_a[7..0]
    pcx_dpa_arb8_qsel0_r_a <= arb8_qsel0_r_a[7..0]
    pcx_dpa_arb8_qsel1_r_a <= arb8_qsel1_r_a[7..0]
    pcx_dpa_arb8_shift_r_a <= arb8_shift_r_a[7..0]
    pcx_fpio_data_px2_0 <= bfd_io_pcx_sctag_data_px2
    pcx_sctag0_data_px2_prebuf <= bfd0_pcx_sctag_data_px2
    pcx_sctag0_data_px2 <= ob_0_pcx_sctag_data_px2
    pcx_sctag1_data_px2_prebuf <= bfd1_pcx_sctag_data_px2
    pcx_sctag1_data_px2 <= ob_1_pcx_sctag_data_px2
    pcx_sctag2_data_px2_prebuf <= bfd2_pcx_sctag_data_px2
    pcx_sctag2_data_px2 <= ob_2_pcx_sctag_data_px2
    pcx_sctag3_data_px2_prebuf <= bfd3_pcx_sctag_data_px2
    pcx_sctag3_data_px2 <= ob_3_pcx_sctag_data_px2
    pcx_sctag4_data_px2_prebuf <= bfd4_pcx_sctag_data_px2
    pcx_sctag4_data_px2 <= ob_4_pcx_sctag_data_px2
    pcx_sctag5_data_px2_prebuf <= bfd5_pcx_sctag_data_px2
    pcx_sctag5_data_px2 <= ob_5_pcx_sctag_data_px2
    pcx_sctag6_data_px2_prebuf <= bfd6_pcx_sctag_data_px2
    pcx_sctag6_data_px2 <= ob_6_pcx_sctag_data_px2
    pcx_sctag7_data_px2_prebuf <= bfd7_pcx_sctag_data_px2
    pcx_sctag7_data_px2 <= ob_7_pcx_sctag_data_px2
    i_bufq_l_spc0_din <= cat(sctag0_pcx_stall_pq_d1, spc0_pcx_req_pq_l_0, spc0_pcx_atm_pq_l_0)
    spc0_pcx_atm_lq <= i_bufq_l_spc0_dout[8..0]
    spc0_pcx_req_lq <= i_bufq_l_spc0_dout[17..9]
    sctag0_pcx_stall_lq_d1 <= i_bufq_l_spc0_dout[18]
    i_bufq_l_spc1_din <= cat(sctag1_pcx_stall_pq_d1, spc1_pcx_req_pq_l_0, spc1_pcx_atm_pq_l_0)
    spc1_pcx_atm_lq <= i_bufq_l_spc1_dout[8..0]
    spc1_pcx_req_lq <= i_bufq_l_spc1_dout[17..9]
    sctag1_pcx_stall_lq_d1 <= i_bufq_l_spc1_dout[18]
    i_bufq_l_spc2_din <= cat(io_pcx_stall_pq_d1, sctag2_pcx_stall_pq_d1, spc2_pcx_req_pq_l_0, spc2_pcx_atm_pq_l_0)
    spc2_pcx_atm_lq <= i_bufq_l_spc2_dout[8..0]
    spc2_pcx_req_lq <= i_bufq_l_spc2_dout[17..9]
    sctag2_pcx_stall_lq_d1 <= i_bufq_l_spc2_dout[18]
    io_pcx_stall_lq_d1 <= i_bufq_l_spc2_dout[19]
    i_bufq_l_spc3_din <= cat(sctag3_pcx_stall_pq_d1, spc3_pcx_req_pq_l_0, spc3_pcx_atm_pq_l_0)
    spc3_pcx_atm_lq <= i_bufq_l_spc3_dout[8..0]
    spc3_pcx_req_lq <= i_bufq_l_spc3_dout[17..9]
    sctag3_pcx_stall_lq_d1 <= i_bufq_l_spc3_dout[18]
    i_bufq_l_spc4_din <= cat(sctag4_pcx_stall_pq_d1, spc4_pcx_req_pq_l_0, spc4_pcx_atm_pq_l_0)
    spc4_pcx_atm_lq <= i_bufq_l_spc4_dout[8..0]
    spc4_pcx_req_lq <= i_bufq_l_spc4_dout[17..9]
    sctag4_pcx_stall_lq_d1 <= i_bufq_l_spc4_dout[18]
    i_bufq_l_spc5_din <= cat(sctag5_pcx_stall_pq_d1, spc5_pcx_req_pq_l_0, spc5_pcx_atm_pq_l_0)
    spc5_pcx_atm_lq <= i_bufq_l_spc5_dout[8..0]
    spc5_pcx_req_lq <= i_bufq_l_spc5_dout[17..9]
    sctag5_pcx_stall_lq_d1 <= i_bufq_l_spc5_dout[18]
    i_bufq_l_spc6_din <= cat(sctag6_pcx_stall_pq_d1, spc6_pcx_req_pq_l_0, spc6_pcx_atm_pq_l_0)
    spc6_pcx_atm_lq <= i_bufq_l_spc6_dout[8..0]
    spc6_pcx_req_lq <= i_bufq_l_spc6_dout[17..9]
    sctag6_pcx_stall_lq_d1 <= i_bufq_l_spc6_dout[18]
    i_bufq_l_spc7_din <= cat(sctag7_pcx_stall_pq_d1, spc7_pcx_req_pq_l_0, spc7_pcx_atm_pq_l_0)
    spc7_pcx_atm_lq <= i_bufq_l_spc7_dout[8..0]
    spc7_pcx_req_lq <= i_bufq_l_spc7_dout[17..9]
    sctag7_pcx_stall_lq_d1 <= i_bufq_l_spc7_dout[18]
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
    arb0_grant_l_a <= pcx_arbl0_arb_grant_a
    arb0_q0_holdbar_l_a <= pcx_arbl0_arb_q0_holdbar_a
    arb0_qsel0_l_a <= pcx_arbl0_arb_qsel0_a
    arb0_qsel1_l_a <= pcx_arbl0_arb_qsel1_a
    arb0_shift_l_a <= pcx_arbl0_arb_shift_a
    pcx_arbl0_src0_arb_atom_q <= spc0_pcx_atm_lq[0]
    pcx_arbl0_src0_arb_req_q <= spc0_pcx_req_lq[0]
    pcx_arbl0_src1_arb_atom_q <= spc1_pcx_atm_lq[0]
    pcx_arbl0_src1_arb_req_q <= spc1_pcx_req_lq[0]
    pcx_arbl0_src2_arb_atom_q <= spc2_pcx_atm_lq[0]
    pcx_arbl0_src2_arb_req_q <= spc2_pcx_req_lq[0]
    pcx_arbl0_src3_arb_atom_q <= spc3_pcx_atm_lq[0]
    pcx_arbl0_src3_arb_req_q <= spc3_pcx_req_lq[0]
    pcx_arbl0_src4_arb_atom_q <= spc4_pcx_atm_lq[0]
    pcx_arbl0_src4_arb_req_q <= spc4_pcx_req_lq[0]
    pcx_arbl0_src5_arb_atom_q <= spc5_pcx_atm_lq[0]
    pcx_arbl0_src5_arb_req_q <= spc5_pcx_req_lq[0]
    pcx_arbl0_src6_arb_atom_q <= spc6_pcx_atm_lq[0]
    pcx_arbl0_src6_arb_req_q <= spc6_pcx_req_lq[0]
    pcx_arbl0_src7_arb_atom_q <= spc7_pcx_atm_lq[0]
    pcx_arbl0_src7_arb_req_q <= spc7_pcx_req_lq[0]
    pcx_arbl0_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbl0_src8_arb_req_q <= lit(0, width: 1)
    arb1_grant_l_a <= pcx_arbl1_arb_grant_a
    arb1_q0_holdbar_l_a <= pcx_arbl1_arb_q0_holdbar_a
    arb1_qsel0_l_a <= pcx_arbl1_arb_qsel0_a
    arb1_qsel1_l_a <= pcx_arbl1_arb_qsel1_a
    arb1_shift_l_a <= pcx_arbl1_arb_shift_a
    pcx_arbl1_src0_arb_atom_q <= spc0_pcx_atm_lq[1]
    pcx_arbl1_src0_arb_req_q <= spc0_pcx_req_lq[1]
    pcx_arbl1_src1_arb_atom_q <= spc1_pcx_atm_lq[1]
    pcx_arbl1_src1_arb_req_q <= spc1_pcx_req_lq[1]
    pcx_arbl1_src2_arb_atom_q <= spc2_pcx_atm_lq[1]
    pcx_arbl1_src2_arb_req_q <= spc2_pcx_req_lq[1]
    pcx_arbl1_src3_arb_atom_q <= spc3_pcx_atm_lq[1]
    pcx_arbl1_src3_arb_req_q <= spc3_pcx_req_lq[1]
    pcx_arbl1_src4_arb_atom_q <= spc4_pcx_atm_lq[1]
    pcx_arbl1_src4_arb_req_q <= spc4_pcx_req_lq[1]
    pcx_arbl1_src5_arb_atom_q <= spc5_pcx_atm_lq[1]
    pcx_arbl1_src5_arb_req_q <= spc5_pcx_req_lq[1]
    pcx_arbl1_src6_arb_atom_q <= spc6_pcx_atm_lq[1]
    pcx_arbl1_src6_arb_req_q <= spc6_pcx_req_lq[1]
    pcx_arbl1_src7_arb_atom_q <= spc7_pcx_atm_lq[1]
    pcx_arbl1_src7_arb_req_q <= spc7_pcx_req_lq[1]
    pcx_arbl1_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbl1_src8_arb_req_q <= lit(0, width: 1)
    arb2_grant_l_a <= pcx_arbl2_arb_grant_a
    arb2_q0_holdbar_l_a <= pcx_arbl2_arb_q0_holdbar_a
    arb2_qsel0_l_a <= pcx_arbl2_arb_qsel0_a
    arb2_qsel1_l_a <= pcx_arbl2_arb_qsel1_a
    arb2_shift_l_a <= pcx_arbl2_arb_shift_a
    pcx_arbl2_src0_arb_atom_q <= spc0_pcx_atm_lq[2]
    pcx_arbl2_src0_arb_req_q <= spc0_pcx_req_lq[2]
    pcx_arbl2_src1_arb_atom_q <= spc1_pcx_atm_lq[2]
    pcx_arbl2_src1_arb_req_q <= spc1_pcx_req_lq[2]
    pcx_arbl2_src2_arb_atom_q <= spc2_pcx_atm_lq[2]
    pcx_arbl2_src2_arb_req_q <= spc2_pcx_req_lq[2]
    pcx_arbl2_src3_arb_atom_q <= spc3_pcx_atm_lq[2]
    pcx_arbl2_src3_arb_req_q <= spc3_pcx_req_lq[2]
    pcx_arbl2_src4_arb_atom_q <= spc4_pcx_atm_lq[2]
    pcx_arbl2_src4_arb_req_q <= spc4_pcx_req_lq[2]
    pcx_arbl2_src5_arb_atom_q <= spc5_pcx_atm_lq[2]
    pcx_arbl2_src5_arb_req_q <= spc5_pcx_req_lq[2]
    pcx_arbl2_src6_arb_atom_q <= spc6_pcx_atm_lq[2]
    pcx_arbl2_src6_arb_req_q <= spc6_pcx_req_lq[2]
    pcx_arbl2_src7_arb_atom_q <= spc7_pcx_atm_lq[2]
    pcx_arbl2_src7_arb_req_q <= spc7_pcx_req_lq[2]
    pcx_arbl2_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbl2_src8_arb_req_q <= lit(0, width: 1)
    arb3_grant_l_a <= pcx_arbl3_arb_grant_a
    arb3_q0_holdbar_l_a <= pcx_arbl3_arb_q0_holdbar_a
    arb3_qsel0_l_a <= pcx_arbl3_arb_qsel0_a
    arb3_qsel1_l_a <= pcx_arbl3_arb_qsel1_a
    arb3_shift_l_a <= pcx_arbl3_arb_shift_a
    pcx_arbl3_src0_arb_atom_q <= spc0_pcx_atm_lq[3]
    pcx_arbl3_src0_arb_req_q <= spc0_pcx_req_lq[3]
    pcx_arbl3_src1_arb_atom_q <= spc1_pcx_atm_lq[3]
    pcx_arbl3_src1_arb_req_q <= spc1_pcx_req_lq[3]
    pcx_arbl3_src2_arb_atom_q <= spc2_pcx_atm_lq[3]
    pcx_arbl3_src2_arb_req_q <= spc2_pcx_req_lq[3]
    pcx_arbl3_src3_arb_atom_q <= spc3_pcx_atm_lq[3]
    pcx_arbl3_src3_arb_req_q <= spc3_pcx_req_lq[3]
    pcx_arbl3_src4_arb_atom_q <= spc4_pcx_atm_lq[3]
    pcx_arbl3_src4_arb_req_q <= spc4_pcx_req_lq[3]
    pcx_arbl3_src5_arb_atom_q <= spc5_pcx_atm_lq[3]
    pcx_arbl3_src5_arb_req_q <= spc5_pcx_req_lq[3]
    pcx_arbl3_src6_arb_atom_q <= spc6_pcx_atm_lq[3]
    pcx_arbl3_src6_arb_req_q <= spc6_pcx_req_lq[3]
    pcx_arbl3_src7_arb_atom_q <= spc7_pcx_atm_lq[3]
    pcx_arbl3_src7_arb_req_q <= spc7_pcx_req_lq[3]
    pcx_arbl3_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbl3_src8_arb_req_q <= lit(0, width: 1)
    arb4_grant_l_a <= pcx_arbl4_arb_grant_a
    arb4_q0_holdbar_l_a <= pcx_arbl4_arb_q0_holdbar_a
    arb4_qsel0_l_a <= pcx_arbl4_arb_qsel0_a
    arb4_qsel1_l_a <= pcx_arbl4_arb_qsel1_a
    arb4_shift_l_a <= pcx_arbl4_arb_shift_a
    pcx_arbl4_src0_arb_atom_q <= spc0_pcx_atm_lq[4]
    pcx_arbl4_src0_arb_req_q <= spc0_pcx_req_lq[4]
    pcx_arbl4_src1_arb_atom_q <= spc1_pcx_atm_lq[4]
    pcx_arbl4_src1_arb_req_q <= spc1_pcx_req_lq[4]
    pcx_arbl4_src2_arb_atom_q <= spc2_pcx_atm_lq[4]
    pcx_arbl4_src2_arb_req_q <= spc2_pcx_req_lq[4]
    pcx_arbl4_src3_arb_atom_q <= spc3_pcx_atm_lq[4]
    pcx_arbl4_src3_arb_req_q <= spc3_pcx_req_lq[4]
    pcx_arbl4_src4_arb_atom_q <= spc4_pcx_atm_lq[4]
    pcx_arbl4_src4_arb_req_q <= spc4_pcx_req_lq[4]
    pcx_arbl4_src5_arb_atom_q <= spc5_pcx_atm_lq[4]
    pcx_arbl4_src5_arb_req_q <= spc5_pcx_req_lq[4]
    pcx_arbl4_src6_arb_atom_q <= spc6_pcx_atm_lq[4]
    pcx_arbl4_src6_arb_req_q <= spc6_pcx_req_lq[4]
    pcx_arbl4_src7_arb_atom_q <= spc7_pcx_atm_lq[4]
    pcx_arbl4_src7_arb_req_q <= spc7_pcx_req_lq[4]
    pcx_arbl4_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbl4_src8_arb_req_q <= lit(0, width: 1)
    arb5_grant_l_a <= pcx_arbl5_arb_grant_a
    arb5_q0_holdbar_l_a <= pcx_arbl5_arb_q0_holdbar_a
    arb5_qsel0_l_a <= pcx_arbl5_arb_qsel0_a
    arb5_qsel1_l_a <= pcx_arbl5_arb_qsel1_a
    arb5_shift_l_a <= pcx_arbl5_arb_shift_a
    pcx_arbl5_src0_arb_atom_q <= spc0_pcx_atm_lq[5]
    pcx_arbl5_src0_arb_req_q <= spc0_pcx_req_lq[5]
    pcx_arbl5_src1_arb_atom_q <= spc1_pcx_atm_lq[5]
    pcx_arbl5_src1_arb_req_q <= spc1_pcx_req_lq[5]
    pcx_arbl5_src2_arb_atom_q <= spc2_pcx_atm_lq[5]
    pcx_arbl5_src2_arb_req_q <= spc2_pcx_req_lq[5]
    pcx_arbl5_src3_arb_atom_q <= spc3_pcx_atm_lq[5]
    pcx_arbl5_src3_arb_req_q <= spc3_pcx_req_lq[5]
    pcx_arbl5_src4_arb_atom_q <= spc4_pcx_atm_lq[5]
    pcx_arbl5_src4_arb_req_q <= spc4_pcx_req_lq[5]
    pcx_arbl5_src5_arb_atom_q <= spc5_pcx_atm_lq[5]
    pcx_arbl5_src5_arb_req_q <= spc5_pcx_req_lq[5]
    pcx_arbl5_src6_arb_atom_q <= spc6_pcx_atm_lq[5]
    pcx_arbl5_src6_arb_req_q <= spc6_pcx_req_lq[5]
    pcx_arbl5_src7_arb_atom_q <= spc7_pcx_atm_lq[5]
    pcx_arbl5_src7_arb_req_q <= spc7_pcx_req_lq[5]
    pcx_arbl5_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbl5_src8_arb_req_q <= lit(0, width: 1)
    arb6_grant_l_a <= pcx_arbl6_arb_grant_a
    arb6_q0_holdbar_l_a <= pcx_arbl6_arb_q0_holdbar_a
    arb6_qsel0_l_a <= pcx_arbl6_arb_qsel0_a
    arb6_qsel1_l_a <= pcx_arbl6_arb_qsel1_a
    arb6_shift_l_a <= pcx_arbl6_arb_shift_a
    pcx_arbl6_src0_arb_atom_q <= spc0_pcx_atm_lq[6]
    pcx_arbl6_src0_arb_req_q <= spc0_pcx_req_lq[6]
    pcx_arbl6_src1_arb_atom_q <= spc1_pcx_atm_lq[6]
    pcx_arbl6_src1_arb_req_q <= spc1_pcx_req_lq[6]
    pcx_arbl6_src2_arb_atom_q <= spc2_pcx_atm_lq[6]
    pcx_arbl6_src2_arb_req_q <= spc2_pcx_req_lq[6]
    pcx_arbl6_src3_arb_atom_q <= spc3_pcx_atm_lq[6]
    pcx_arbl6_src3_arb_req_q <= spc3_pcx_req_lq[6]
    pcx_arbl6_src4_arb_atom_q <= spc4_pcx_atm_lq[6]
    pcx_arbl6_src4_arb_req_q <= spc4_pcx_req_lq[6]
    pcx_arbl6_src5_arb_atom_q <= spc5_pcx_atm_lq[6]
    pcx_arbl6_src5_arb_req_q <= spc5_pcx_req_lq[6]
    pcx_arbl6_src6_arb_atom_q <= spc6_pcx_atm_lq[6]
    pcx_arbl6_src6_arb_req_q <= spc6_pcx_req_lq[6]
    pcx_arbl6_src7_arb_atom_q <= spc7_pcx_atm_lq[6]
    pcx_arbl6_src7_arb_req_q <= spc7_pcx_req_lq[6]
    pcx_arbl6_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbl6_src8_arb_req_q <= lit(0, width: 1)
    arb7_grant_l_a <= pcx_arbl7_arb_grant_a
    arb7_q0_holdbar_l_a <= pcx_arbl7_arb_q0_holdbar_a
    arb7_qsel0_l_a <= pcx_arbl7_arb_qsel0_a
    arb7_qsel1_l_a <= pcx_arbl7_arb_qsel1_a
    arb7_shift_l_a <= pcx_arbl7_arb_shift_a
    pcx_arbl7_src0_arb_atom_q <= spc0_pcx_atm_lq[7]
    pcx_arbl7_src0_arb_req_q <= spc0_pcx_req_lq[7]
    pcx_arbl7_src1_arb_atom_q <= spc1_pcx_atm_lq[7]
    pcx_arbl7_src1_arb_req_q <= spc1_pcx_req_lq[7]
    pcx_arbl7_src2_arb_atom_q <= spc2_pcx_atm_lq[7]
    pcx_arbl7_src2_arb_req_q <= spc2_pcx_req_lq[7]
    pcx_arbl7_src3_arb_atom_q <= spc3_pcx_atm_lq[7]
    pcx_arbl7_src3_arb_req_q <= spc3_pcx_req_lq[7]
    pcx_arbl7_src4_arb_atom_q <= spc4_pcx_atm_lq[7]
    pcx_arbl7_src4_arb_req_q <= spc4_pcx_req_lq[7]
    pcx_arbl7_src5_arb_atom_q <= spc5_pcx_atm_lq[7]
    pcx_arbl7_src5_arb_req_q <= spc5_pcx_req_lq[7]
    pcx_arbl7_src6_arb_atom_q <= spc6_pcx_atm_lq[7]
    pcx_arbl7_src6_arb_req_q <= spc6_pcx_req_lq[7]
    pcx_arbl7_src7_arb_atom_q <= spc7_pcx_atm_lq[7]
    pcx_arbl7_src7_arb_req_q <= spc7_pcx_req_lq[7]
    pcx_arbl7_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbl7_src8_arb_req_q <= lit(0, width: 1)
    arb8_grant_l_a <= pcx_arbl8_arb_grant_a
    arb8_q0_holdbar_l_a <= pcx_arbl8_arb_q0_holdbar_a
    arb8_qsel0_l_a <= pcx_arbl8_arb_qsel0_a
    arb8_qsel1_l_a <= pcx_arbl8_arb_qsel1_a
    arb8_shift_l_a <= pcx_arbl8_arb_shift_a
    pcx_arbl8_src0_arb_atom_q <= spc0_pcx_atm_lq[8]
    pcx_arbl8_src0_arb_req_q <= spc0_pcx_req_lq[8]
    pcx_arbl8_src1_arb_atom_q <= spc1_pcx_atm_lq[8]
    pcx_arbl8_src1_arb_req_q <= spc1_pcx_req_lq[8]
    pcx_arbl8_src2_arb_atom_q <= spc2_pcx_atm_lq[8]
    pcx_arbl8_src2_arb_req_q <= spc2_pcx_req_lq[8]
    pcx_arbl8_src3_arb_atom_q <= spc3_pcx_atm_lq[8]
    pcx_arbl8_src3_arb_req_q <= spc3_pcx_req_lq[8]
    pcx_arbl8_src4_arb_atom_q <= spc4_pcx_atm_lq[8]
    pcx_arbl8_src4_arb_req_q <= spc4_pcx_req_lq[8]
    pcx_arbl8_src5_arb_atom_q <= spc5_pcx_atm_lq[8]
    pcx_arbl8_src5_arb_req_q <= spc5_pcx_req_lq[8]
    pcx_arbl8_src6_arb_atom_q <= spc6_pcx_atm_lq[8]
    pcx_arbl8_src6_arb_req_q <= spc6_pcx_req_lq[8]
    pcx_arbl8_src7_arb_atom_q <= spc7_pcx_atm_lq[8]
    pcx_arbl8_src7_arb_req_q <= spc7_pcx_req_lq[8]
    pcx_arbl8_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbl8_src8_arb_req_q <= lit(0, width: 1)
    i_bufq_r_spc0_din <= cat(sctag0_pcx_stall_pq_d1, spc0_pcx_req_pq_r_0, spc0_pcx_atm_pq_r_0)
    spc0_pcx_atm_rq <= i_bufq_r_spc0_dout[8..0]
    spc0_pcx_req_rq <= i_bufq_r_spc0_dout[17..9]
    sctag0_pcx_stall_rq_d1 <= i_bufq_r_spc0_dout[18]
    i_bufq_r_spc1_din <= cat(sctag1_pcx_stall_pq_d1, spc1_pcx_req_pq_r_0, spc1_pcx_atm_pq_r_0)
    spc1_pcx_atm_rq <= i_bufq_r_spc1_dout[8..0]
    spc1_pcx_req_rq <= i_bufq_r_spc1_dout[17..9]
    sctag1_pcx_stall_rq_d1 <= i_bufq_r_spc1_dout[18]
    i_bufq_r_spc2_din <= cat(io_pcx_stall_pq_d1, sctag2_pcx_stall_pq_d1, spc2_pcx_req_pq_r_0, spc2_pcx_atm_pq_r_0)
    spc2_pcx_atm_rq <= i_bufq_r_spc2_dout[8..0]
    spc2_pcx_req_rq <= i_bufq_r_spc2_dout[17..9]
    sctag2_pcx_stall_rq_d1 <= i_bufq_r_spc2_dout[18]
    io_pcx_stall_rq_d1 <= i_bufq_r_spc2_dout[19]
    i_bufq_r_spc3_din <= cat(sctag3_pcx_stall_pq_d1, spc3_pcx_req_pq_r_0, spc3_pcx_atm_pq_r_0)
    spc3_pcx_atm_rq <= i_bufq_r_spc3_dout[8..0]
    spc3_pcx_req_rq <= i_bufq_r_spc3_dout[17..9]
    sctag3_pcx_stall_rq_d1 <= i_bufq_r_spc3_dout[18]
    i_bufq_r_spc4_din <= cat(sctag4_pcx_stall_pq_d1, spc4_pcx_req_pq_r_0, spc4_pcx_atm_pq_r_0)
    spc4_pcx_atm_rq <= i_bufq_r_spc4_dout[8..0]
    spc4_pcx_req_rq <= i_bufq_r_spc4_dout[17..9]
    sctag4_pcx_stall_rq_d1 <= i_bufq_r_spc4_dout[18]
    i_bufq_r_spc5_din <= cat(sctag5_pcx_stall_pq_d1, spc5_pcx_req_pq_r_0, spc5_pcx_atm_pq_r_0)
    spc5_pcx_atm_rq <= i_bufq_r_spc5_dout[8..0]
    spc5_pcx_req_rq <= i_bufq_r_spc5_dout[17..9]
    sctag5_pcx_stall_rq_d1 <= i_bufq_r_spc5_dout[18]
    i_bufq_r_spc6_din <= cat(sctag6_pcx_stall_pq_d1, spc6_pcx_req_pq_r_0, spc6_pcx_atm_pq_r_0)
    spc6_pcx_atm_rq <= i_bufq_r_spc6_dout[8..0]
    spc6_pcx_req_rq <= i_bufq_r_spc6_dout[17..9]
    sctag6_pcx_stall_rq_d1 <= i_bufq_r_spc6_dout[18]
    i_bufq_r_spc7_din <= cat(sctag7_pcx_stall_pq_d1, spc7_pcx_req_pq_r_0, spc7_pcx_atm_pq_r_0)
    spc7_pcx_atm_rq <= i_bufq_r_spc7_dout[8..0]
    spc7_pcx_req_rq <= i_bufq_r_spc7_dout[17..9]
    sctag7_pcx_stall_rq_d1 <= i_bufq_r_spc7_dout[18]
    arb0_grant_r_a <= pcx_arbr0_arb_grant_a
    arb0_q0_holdbar_r_a <= pcx_arbr0_arb_q0_holdbar_a
    arb0_qsel0_r_a <= pcx_arbr0_arb_qsel0_a
    arb0_qsel1_r_a <= pcx_arbr0_arb_qsel1_a
    arb0_shift_r_a <= pcx_arbr0_arb_shift_a
    pcx_arbr0_src0_arb_atom_q <= spc0_pcx_atm_rq[0]
    pcx_arbr0_src0_arb_req_q <= spc0_pcx_req_rq[0]
    pcx_arbr0_src1_arb_atom_q <= spc1_pcx_atm_rq[0]
    pcx_arbr0_src1_arb_req_q <= spc1_pcx_req_rq[0]
    pcx_arbr0_src2_arb_atom_q <= spc2_pcx_atm_rq[0]
    pcx_arbr0_src2_arb_req_q <= spc2_pcx_req_rq[0]
    pcx_arbr0_src3_arb_atom_q <= spc3_pcx_atm_rq[0]
    pcx_arbr0_src3_arb_req_q <= spc3_pcx_req_rq[0]
    pcx_arbr0_src4_arb_atom_q <= spc4_pcx_atm_rq[0]
    pcx_arbr0_src4_arb_req_q <= spc4_pcx_req_rq[0]
    pcx_arbr0_src5_arb_atom_q <= spc5_pcx_atm_rq[0]
    pcx_arbr0_src5_arb_req_q <= spc5_pcx_req_rq[0]
    pcx_arbr0_src6_arb_atom_q <= spc6_pcx_atm_rq[0]
    pcx_arbr0_src6_arb_req_q <= spc6_pcx_req_rq[0]
    pcx_arbr0_src7_arb_atom_q <= spc7_pcx_atm_rq[0]
    pcx_arbr0_src7_arb_req_q <= spc7_pcx_req_rq[0]
    pcx_arbr0_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbr0_src8_arb_req_q <= lit(0, width: 1)
    arb1_grant_r_a <= pcx_arbr1_arb_grant_a
    arb1_q0_holdbar_r_a <= pcx_arbr1_arb_q0_holdbar_a
    arb1_qsel0_r_a <= pcx_arbr1_arb_qsel0_a
    arb1_qsel1_r_a <= pcx_arbr1_arb_qsel1_a
    arb1_shift_r_a <= pcx_arbr1_arb_shift_a
    pcx_arbr1_src0_arb_atom_q <= spc0_pcx_atm_rq[1]
    pcx_arbr1_src0_arb_req_q <= spc0_pcx_req_rq[1]
    pcx_arbr1_src1_arb_atom_q <= spc1_pcx_atm_rq[1]
    pcx_arbr1_src1_arb_req_q <= spc1_pcx_req_rq[1]
    pcx_arbr1_src2_arb_atom_q <= spc2_pcx_atm_rq[1]
    pcx_arbr1_src2_arb_req_q <= spc2_pcx_req_rq[1]
    pcx_arbr1_src3_arb_atom_q <= spc3_pcx_atm_rq[1]
    pcx_arbr1_src3_arb_req_q <= spc3_pcx_req_rq[1]
    pcx_arbr1_src4_arb_atom_q <= spc4_pcx_atm_rq[1]
    pcx_arbr1_src4_arb_req_q <= spc4_pcx_req_rq[1]
    pcx_arbr1_src5_arb_atom_q <= spc5_pcx_atm_rq[1]
    pcx_arbr1_src5_arb_req_q <= spc5_pcx_req_rq[1]
    pcx_arbr1_src6_arb_atom_q <= spc6_pcx_atm_rq[1]
    pcx_arbr1_src6_arb_req_q <= spc6_pcx_req_rq[1]
    pcx_arbr1_src7_arb_atom_q <= spc7_pcx_atm_rq[1]
    pcx_arbr1_src7_arb_req_q <= spc7_pcx_req_rq[1]
    pcx_arbr1_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbr1_src8_arb_req_q <= lit(0, width: 1)
    arb2_grant_r_a <= pcx_arbr2_arb_grant_a
    arb2_q0_holdbar_r_a <= pcx_arbr2_arb_q0_holdbar_a
    arb2_qsel0_r_a <= pcx_arbr2_arb_qsel0_a
    arb2_qsel1_r_a <= pcx_arbr2_arb_qsel1_a
    arb2_shift_r_a <= pcx_arbr2_arb_shift_a
    pcx_arbr2_src0_arb_atom_q <= spc0_pcx_atm_rq[2]
    pcx_arbr2_src0_arb_req_q <= spc0_pcx_req_rq[2]
    pcx_arbr2_src1_arb_atom_q <= spc1_pcx_atm_rq[2]
    pcx_arbr2_src1_arb_req_q <= spc1_pcx_req_rq[2]
    pcx_arbr2_src2_arb_atom_q <= spc2_pcx_atm_rq[2]
    pcx_arbr2_src2_arb_req_q <= spc2_pcx_req_rq[2]
    pcx_arbr2_src3_arb_atom_q <= spc3_pcx_atm_rq[2]
    pcx_arbr2_src3_arb_req_q <= spc3_pcx_req_rq[2]
    pcx_arbr2_src4_arb_atom_q <= spc4_pcx_atm_rq[2]
    pcx_arbr2_src4_arb_req_q <= spc4_pcx_req_rq[2]
    pcx_arbr2_src5_arb_atom_q <= spc5_pcx_atm_rq[2]
    pcx_arbr2_src5_arb_req_q <= spc5_pcx_req_rq[2]
    pcx_arbr2_src6_arb_atom_q <= spc6_pcx_atm_rq[2]
    pcx_arbr2_src6_arb_req_q <= spc6_pcx_req_rq[2]
    pcx_arbr2_src7_arb_atom_q <= spc7_pcx_atm_rq[2]
    pcx_arbr2_src7_arb_req_q <= spc7_pcx_req_rq[2]
    pcx_arbr2_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbr2_src8_arb_req_q <= lit(0, width: 1)
    arb3_grant_r_a <= pcx_arbr3_arb_grant_a
    arb3_q0_holdbar_r_a <= pcx_arbr3_arb_q0_holdbar_a
    arb3_qsel0_r_a <= pcx_arbr3_arb_qsel0_a
    arb3_qsel1_r_a <= pcx_arbr3_arb_qsel1_a
    arb3_shift_r_a <= pcx_arbr3_arb_shift_a
    pcx_arbr3_src0_arb_atom_q <= spc0_pcx_atm_rq[3]
    pcx_arbr3_src0_arb_req_q <= spc0_pcx_req_rq[3]
    pcx_arbr3_src1_arb_atom_q <= spc1_pcx_atm_rq[3]
    pcx_arbr3_src1_arb_req_q <= spc1_pcx_req_rq[3]
    pcx_arbr3_src2_arb_atom_q <= spc2_pcx_atm_rq[3]
    pcx_arbr3_src2_arb_req_q <= spc2_pcx_req_rq[3]
    pcx_arbr3_src3_arb_atom_q <= spc3_pcx_atm_rq[3]
    pcx_arbr3_src3_arb_req_q <= spc3_pcx_req_rq[3]
    pcx_arbr3_src4_arb_atom_q <= spc4_pcx_atm_rq[3]
    pcx_arbr3_src4_arb_req_q <= spc4_pcx_req_rq[3]
    pcx_arbr3_src5_arb_atom_q <= spc5_pcx_atm_rq[3]
    pcx_arbr3_src5_arb_req_q <= spc5_pcx_req_rq[3]
    pcx_arbr3_src6_arb_atom_q <= spc6_pcx_atm_rq[3]
    pcx_arbr3_src6_arb_req_q <= spc6_pcx_req_rq[3]
    pcx_arbr3_src7_arb_atom_q <= spc7_pcx_atm_rq[3]
    pcx_arbr3_src7_arb_req_q <= spc7_pcx_req_rq[3]
    pcx_arbr3_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbr3_src8_arb_req_q <= lit(0, width: 1)
    arb4_grant_r_a <= pcx_arbr4_arb_grant_a
    arb4_q0_holdbar_r_a <= pcx_arbr4_arb_q0_holdbar_a
    arb4_qsel0_r_a <= pcx_arbr4_arb_qsel0_a
    arb4_qsel1_r_a <= pcx_arbr4_arb_qsel1_a
    arb4_shift_r_a <= pcx_arbr4_arb_shift_a
    pcx_arbr4_src0_arb_atom_q <= spc0_pcx_atm_rq[4]
    pcx_arbr4_src0_arb_req_q <= spc0_pcx_req_rq[4]
    pcx_arbr4_src1_arb_atom_q <= spc1_pcx_atm_rq[4]
    pcx_arbr4_src1_arb_req_q <= spc1_pcx_req_rq[4]
    pcx_arbr4_src2_arb_atom_q <= spc2_pcx_atm_rq[4]
    pcx_arbr4_src2_arb_req_q <= spc2_pcx_req_rq[4]
    pcx_arbr4_src3_arb_atom_q <= spc3_pcx_atm_rq[4]
    pcx_arbr4_src3_arb_req_q <= spc3_pcx_req_rq[4]
    pcx_arbr4_src4_arb_atom_q <= spc4_pcx_atm_rq[4]
    pcx_arbr4_src4_arb_req_q <= spc4_pcx_req_rq[4]
    pcx_arbr4_src5_arb_atom_q <= spc5_pcx_atm_rq[4]
    pcx_arbr4_src5_arb_req_q <= spc5_pcx_req_rq[4]
    pcx_arbr4_src6_arb_atom_q <= spc6_pcx_atm_rq[4]
    pcx_arbr4_src6_arb_req_q <= spc6_pcx_req_rq[4]
    pcx_arbr4_src7_arb_atom_q <= spc7_pcx_atm_rq[4]
    pcx_arbr4_src7_arb_req_q <= spc7_pcx_req_rq[4]
    pcx_arbr4_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbr4_src8_arb_req_q <= lit(0, width: 1)
    arb5_grant_r_a <= pcx_arbr5_arb_grant_a
    arb5_q0_holdbar_r_a <= pcx_arbr5_arb_q0_holdbar_a
    arb5_qsel0_r_a <= pcx_arbr5_arb_qsel0_a
    arb5_qsel1_r_a <= pcx_arbr5_arb_qsel1_a
    arb5_shift_r_a <= pcx_arbr5_arb_shift_a
    pcx_arbr5_src0_arb_atom_q <= spc0_pcx_atm_rq[5]
    pcx_arbr5_src0_arb_req_q <= spc0_pcx_req_rq[5]
    pcx_arbr5_src1_arb_atom_q <= spc1_pcx_atm_rq[5]
    pcx_arbr5_src1_arb_req_q <= spc1_pcx_req_rq[5]
    pcx_arbr5_src2_arb_atom_q <= spc2_pcx_atm_rq[5]
    pcx_arbr5_src2_arb_req_q <= spc2_pcx_req_rq[5]
    pcx_arbr5_src3_arb_atom_q <= spc3_pcx_atm_rq[5]
    pcx_arbr5_src3_arb_req_q <= spc3_pcx_req_rq[5]
    pcx_arbr5_src4_arb_atom_q <= spc4_pcx_atm_rq[5]
    pcx_arbr5_src4_arb_req_q <= spc4_pcx_req_rq[5]
    pcx_arbr5_src5_arb_atom_q <= spc5_pcx_atm_rq[5]
    pcx_arbr5_src5_arb_req_q <= spc5_pcx_req_rq[5]
    pcx_arbr5_src6_arb_atom_q <= spc6_pcx_atm_rq[5]
    pcx_arbr5_src6_arb_req_q <= spc6_pcx_req_rq[5]
    pcx_arbr5_src7_arb_atom_q <= spc7_pcx_atm_rq[5]
    pcx_arbr5_src7_arb_req_q <= spc7_pcx_req_rq[5]
    pcx_arbr5_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbr5_src8_arb_req_q <= lit(0, width: 1)
    arb6_grant_r_a <= pcx_arbr6_arb_grant_a
    arb6_q0_holdbar_r_a <= pcx_arbr6_arb_q0_holdbar_a
    arb6_qsel0_r_a <= pcx_arbr6_arb_qsel0_a
    arb6_qsel1_r_a <= pcx_arbr6_arb_qsel1_a
    arb6_shift_r_a <= pcx_arbr6_arb_shift_a
    pcx_arbr6_src0_arb_atom_q <= spc0_pcx_atm_rq[6]
    pcx_arbr6_src0_arb_req_q <= spc0_pcx_req_rq[6]
    pcx_arbr6_src1_arb_atom_q <= spc1_pcx_atm_rq[6]
    pcx_arbr6_src1_arb_req_q <= spc1_pcx_req_rq[6]
    pcx_arbr6_src2_arb_atom_q <= spc2_pcx_atm_rq[6]
    pcx_arbr6_src2_arb_req_q <= spc2_pcx_req_rq[6]
    pcx_arbr6_src3_arb_atom_q <= spc3_pcx_atm_rq[6]
    pcx_arbr6_src3_arb_req_q <= spc3_pcx_req_rq[6]
    pcx_arbr6_src4_arb_atom_q <= spc4_pcx_atm_rq[6]
    pcx_arbr6_src4_arb_req_q <= spc4_pcx_req_rq[6]
    pcx_arbr6_src5_arb_atom_q <= spc5_pcx_atm_rq[6]
    pcx_arbr6_src5_arb_req_q <= spc5_pcx_req_rq[6]
    pcx_arbr6_src6_arb_atom_q <= spc6_pcx_atm_rq[6]
    pcx_arbr6_src6_arb_req_q <= spc6_pcx_req_rq[6]
    pcx_arbr6_src7_arb_atom_q <= spc7_pcx_atm_rq[6]
    pcx_arbr6_src7_arb_req_q <= spc7_pcx_req_rq[6]
    pcx_arbr6_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbr6_src8_arb_req_q <= lit(0, width: 1)
    arb7_grant_r_a <= pcx_arbr7_arb_grant_a
    arb7_q0_holdbar_r_a <= pcx_arbr7_arb_q0_holdbar_a
    arb7_qsel0_r_a <= pcx_arbr7_arb_qsel0_a
    arb7_qsel1_r_a <= pcx_arbr7_arb_qsel1_a
    arb7_shift_r_a <= pcx_arbr7_arb_shift_a
    pcx_arbr7_src0_arb_atom_q <= spc0_pcx_atm_rq[7]
    pcx_arbr7_src0_arb_req_q <= spc0_pcx_req_rq[7]
    pcx_arbr7_src1_arb_atom_q <= spc1_pcx_atm_rq[7]
    pcx_arbr7_src1_arb_req_q <= spc1_pcx_req_rq[7]
    pcx_arbr7_src2_arb_atom_q <= spc2_pcx_atm_rq[7]
    pcx_arbr7_src2_arb_req_q <= spc2_pcx_req_rq[7]
    pcx_arbr7_src3_arb_atom_q <= spc3_pcx_atm_rq[7]
    pcx_arbr7_src3_arb_req_q <= spc3_pcx_req_rq[7]
    pcx_arbr7_src4_arb_atom_q <= spc4_pcx_atm_rq[7]
    pcx_arbr7_src4_arb_req_q <= spc4_pcx_req_rq[7]
    pcx_arbr7_src5_arb_atom_q <= spc5_pcx_atm_rq[7]
    pcx_arbr7_src5_arb_req_q <= spc5_pcx_req_rq[7]
    pcx_arbr7_src6_arb_atom_q <= spc6_pcx_atm_rq[7]
    pcx_arbr7_src6_arb_req_q <= spc6_pcx_req_rq[7]
    pcx_arbr7_src7_arb_atom_q <= spc7_pcx_atm_rq[7]
    pcx_arbr7_src7_arb_req_q <= spc7_pcx_req_rq[7]
    pcx_arbr7_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbr7_src8_arb_req_q <= lit(0, width: 1)
    arb8_grant_r_a <= pcx_arbr8_arb_grant_a
    arb8_q0_holdbar_r_a <= pcx_arbr8_arb_q0_holdbar_a
    arb8_qsel0_r_a <= pcx_arbr8_arb_qsel0_a
    arb8_qsel1_r_a <= pcx_arbr8_arb_qsel1_a
    arb8_shift_r_a <= pcx_arbr8_arb_shift_a
    pcx_arbr8_src0_arb_atom_q <= spc0_pcx_atm_rq[8]
    pcx_arbr8_src0_arb_req_q <= spc0_pcx_req_rq[8]
    pcx_arbr8_src1_arb_atom_q <= spc1_pcx_atm_rq[8]
    pcx_arbr8_src1_arb_req_q <= spc1_pcx_req_rq[8]
    pcx_arbr8_src2_arb_atom_q <= spc2_pcx_atm_rq[8]
    pcx_arbr8_src2_arb_req_q <= spc2_pcx_req_rq[8]
    pcx_arbr8_src3_arb_atom_q <= spc3_pcx_atm_rq[8]
    pcx_arbr8_src3_arb_req_q <= spc3_pcx_req_rq[8]
    pcx_arbr8_src4_arb_atom_q <= spc4_pcx_atm_rq[8]
    pcx_arbr8_src4_arb_req_q <= spc4_pcx_req_rq[8]
    pcx_arbr8_src5_arb_atom_q <= spc5_pcx_atm_rq[8]
    pcx_arbr8_src5_arb_req_q <= spc5_pcx_req_rq[8]
    pcx_arbr8_src6_arb_atom_q <= spc6_pcx_atm_rq[8]
    pcx_arbr8_src6_arb_req_q <= spc6_pcx_req_rq[8]
    pcx_arbr8_src7_arb_atom_q <= spc7_pcx_atm_rq[8]
    pcx_arbr8_src7_arb_req_q <= spc7_pcx_req_rq[8]
    pcx_arbr8_src8_arb_atom_q <= lit(0, width: 1)
    pcx_arbr8_src8_arb_req_q <= lit(0, width: 1)
    pcx_spc0_grant_a <= cat(
      pcx_arbl8_arb_src0_grant_a, pcx_arbl7_arb_src0_grant_a, pcx_arbl6_arb_src0_grant_a,
      pcx_arbl5_arb_src0_grant_a, pcx_arbl4_arb_src0_grant_a, pcx_arbl3_arb_src0_grant_a,
      pcx_arbl2_arb_src0_grant_a, pcx_arbl1_arb_src0_grant_a, pcx_arbl0_arb_src0_grant_a
    )
    pcx_spc1_grant_a <= cat(
      pcx_arbl8_arb_src1_grant_a, pcx_arbl7_arb_src1_grant_a, pcx_arbl6_arb_src1_grant_a,
      pcx_arbl5_arb_src1_grant_a, pcx_arbl4_arb_src1_grant_a, pcx_arbl3_arb_src1_grant_a,
      pcx_arbl2_arb_src1_grant_a, pcx_arbl1_arb_src1_grant_a, pcx_arbl0_arb_src1_grant_a
    )
    pcx_spc2_grant_a <= cat(
      pcx_arbl8_arb_src2_grant_a, pcx_arbl7_arb_src2_grant_a, pcx_arbl6_arb_src2_grant_a,
      pcx_arbl5_arb_src2_grant_a, pcx_arbl4_arb_src2_grant_a, pcx_arbl3_arb_src2_grant_a,
      pcx_arbl2_arb_src2_grant_a, pcx_arbl1_arb_src2_grant_a, pcx_arbl0_arb_src2_grant_a
    )
    pcx_spc3_grant_a <= cat(
      pcx_arbl8_arb_src3_grant_a, pcx_arbl7_arb_src3_grant_a, pcx_arbl6_arb_src3_grant_a,
      pcx_arbl5_arb_src3_grant_a, pcx_arbl4_arb_src3_grant_a, pcx_arbl3_arb_src3_grant_a,
      pcx_arbl2_arb_src3_grant_a, pcx_arbl1_arb_src3_grant_a, pcx_arbl0_arb_src3_grant_a
    )
    pcx_spc4_grant_a_unused <= cat(
      pcx_arbl8_arb_src4_grant_a, pcx_arbl7_arb_src4_grant_a, pcx_arbl6_arb_src4_grant_a,
      pcx_arbl5_arb_src4_grant_a, pcx_arbl4_arb_src4_grant_a, pcx_arbl3_arb_src4_grant_a,
      pcx_arbl2_arb_src4_grant_a, pcx_arbl1_arb_src4_grant_a, pcx_arbl0_arb_src4_grant_a
    )
    pcx_spc5_grant_a_unused <= cat(
      pcx_arbl8_arb_src5_grant_a, pcx_arbl7_arb_src5_grant_a, pcx_arbl6_arb_src5_grant_a,
      pcx_arbl5_arb_src5_grant_a, pcx_arbl4_arb_src5_grant_a, pcx_arbl3_arb_src5_grant_a,
      pcx_arbl2_arb_src5_grant_a, pcx_arbl1_arb_src5_grant_a, pcx_arbl0_arb_src5_grant_a
    )
    pcx_spc6_grant_a_unused <= cat(
      pcx_arbl8_arb_src6_grant_a, pcx_arbl7_arb_src6_grant_a, pcx_arbl6_arb_src6_grant_a,
      pcx_arbl5_arb_src6_grant_a, pcx_arbl4_arb_src6_grant_a, pcx_arbl3_arb_src6_grant_a,
      pcx_arbl2_arb_src6_grant_a, pcx_arbl1_arb_src6_grant_a, pcx_arbl0_arb_src6_grant_a
    )
    pcx_spc7_grant_a_unused <= cat(
      pcx_arbl8_arb_src7_grant_a, pcx_arbl7_arb_src7_grant_a, pcx_arbl6_arb_src7_grant_a,
      pcx_arbl5_arb_src7_grant_a, pcx_arbl4_arb_src7_grant_a, pcx_arbl3_arb_src7_grant_a,
      pcx_arbl2_arb_src7_grant_a, pcx_arbl1_arb_src7_grant_a, pcx_arbl0_arb_src7_grant_a
    )
    pcx_spc0_grant_a_unused <= cat(
      pcx_arbr8_arb_src0_grant_a, pcx_arbr7_arb_src0_grant_a, pcx_arbr6_arb_src0_grant_a,
      pcx_arbr5_arb_src0_grant_a, pcx_arbr4_arb_src0_grant_a, pcx_arbr3_arb_src0_grant_a,
      pcx_arbr2_arb_src0_grant_a, pcx_arbr1_arb_src0_grant_a, pcx_arbr0_arb_src0_grant_a
    )
    pcx_spc1_grant_a_unused <= cat(
      pcx_arbr8_arb_src1_grant_a, pcx_arbr7_arb_src1_grant_a, pcx_arbr6_arb_src1_grant_a,
      pcx_arbr5_arb_src1_grant_a, pcx_arbr4_arb_src1_grant_a, pcx_arbr3_arb_src1_grant_a,
      pcx_arbr2_arb_src1_grant_a, pcx_arbr1_arb_src1_grant_a, pcx_arbr0_arb_src1_grant_a
    )
    pcx_spc2_grant_a_unused <= cat(
      pcx_arbr8_arb_src2_grant_a, pcx_arbr7_arb_src2_grant_a, pcx_arbr6_arb_src2_grant_a,
      pcx_arbr5_arb_src2_grant_a, pcx_arbr4_arb_src2_grant_a, pcx_arbr3_arb_src2_grant_a,
      pcx_arbr2_arb_src2_grant_a, pcx_arbr1_arb_src2_grant_a, pcx_arbr0_arb_src2_grant_a
    )
    pcx_spc3_grant_a_unused <= cat(
      pcx_arbr8_arb_src3_grant_a, pcx_arbr7_arb_src3_grant_a, pcx_arbr6_arb_src3_grant_a,
      pcx_arbr5_arb_src3_grant_a, pcx_arbr4_arb_src3_grant_a, pcx_arbr3_arb_src3_grant_a,
      pcx_arbr2_arb_src3_grant_a, pcx_arbr1_arb_src3_grant_a, pcx_arbr0_arb_src3_grant_a
    )
    pcx_spc4_grant_a <= cat(
      pcx_arbr8_arb_src4_grant_a, pcx_arbr7_arb_src4_grant_a, pcx_arbr6_arb_src4_grant_a,
      pcx_arbr5_arb_src4_grant_a, pcx_arbr4_arb_src4_grant_a, pcx_arbr3_arb_src4_grant_a,
      pcx_arbr2_arb_src4_grant_a, pcx_arbr1_arb_src4_grant_a, pcx_arbr0_arb_src4_grant_a
    )
    pcx_spc5_grant_a <= cat(
      pcx_arbr8_arb_src5_grant_a, pcx_arbr7_arb_src5_grant_a, pcx_arbr6_arb_src5_grant_a,
      pcx_arbr5_arb_src5_grant_a, pcx_arbr4_arb_src5_grant_a, pcx_arbr3_arb_src5_grant_a,
      pcx_arbr2_arb_src5_grant_a, pcx_arbr1_arb_src5_grant_a, pcx_arbr0_arb_src5_grant_a
    )
    pcx_spc6_grant_a <= cat(
      pcx_arbr8_arb_src6_grant_a, pcx_arbr7_arb_src6_grant_a, pcx_arbr6_arb_src6_grant_a,
      pcx_arbr5_arb_src6_grant_a, pcx_arbr4_arb_src6_grant_a, pcx_arbr3_arb_src6_grant_a,
      pcx_arbr2_arb_src6_grant_a, pcx_arbr1_arb_src6_grant_a, pcx_arbr0_arb_src6_grant_a
    )
    pcx_spc7_grant_a <= cat(
      pcx_arbr8_arb_src7_grant_a, pcx_arbr7_arb_src7_grant_a, pcx_arbr6_arb_src7_grant_a,
      pcx_arbr5_arb_src7_grant_a, pcx_arbr4_arb_src7_grant_a, pcx_arbr3_arb_src7_grant_a,
      pcx_arbr2_arb_src7_grant_a, pcx_arbr1_arb_src7_grant_a, pcx_arbr0_arb_src7_grant_a
    )
  end
end
