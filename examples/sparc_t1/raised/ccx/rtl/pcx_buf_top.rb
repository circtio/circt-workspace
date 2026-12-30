# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx_buf_top.v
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

# design/sys/iop/ccx/rtl/pcx_buf_top.v:44 (fixed configuration)
class PcxBufTop < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx_buf_top"
  end

  output :spc7_pcx_req_bufp3_pq, width: 5
  output :spc7_pcx_data_buf_pa, width: 124
  output :spc7_pcx_atom_bufp3_pq
  output :spc6_pcx_req_bufp3_pq, width: 5
  output :spc6_pcx_data_buf_pa, width: 124
  output :spc6_pcx_atom_bufp3_pq
  output :spc5_pcx_req_bufp3_pq, width: 5
  output :spc5_pcx_data_buf_pa, width: 124
  output :spc5_pcx_atom_bufp3_pq
  output :spc4_pcx_req_bufp1_pq, width: 5
  output :spc4_pcx_data_buf_pa, width: 124
  output :spc4_pcx_atom_bufp1_pq
  output :spc3_pcx_req_bufp1_pq, width: 5
  output :spc3_pcx_data_buf_pa, width: 124
  output :spc3_pcx_atom_bufp1_pq
  output :spc2_pcx_req_bufp1_pq, width: 5
  output :spc2_pcx_data_buf_pa, width: 124
  output :spc2_pcx_atom_bufp1_pq
  output :spc1_pcx_req_bufp1_pq, width: 5
  output :spc1_pcx_data_buf_pa, width: 124
  output :spc1_pcx_atom_bufp1_pq
  output :spc0_pcx_req_bufp1_pq, width: 5
  output :spc0_pcx_data_buf_pa, width: 124
  output :spc0_pcx_atom_bufp1_pq
  output :sctag1_pcx_stall_bufp1_pq
  output :scache3_pcx_stall_bufp3_pq
  output :scache0_pcx_stall_bufp1_pq
  output :pcx_spc7_grant_px, width: 5
  output :pcx_spc6_grant_px, width: 5
  output :pcx_spc5_grant_px, width: 5
  output :pcx_spc4_grant_px, width: 5
  output :pcx_spc3_grant_px, width: 5
  output :pcx_spc2_grant_px, width: 5
  output :pcx_spc1_grant_px, width: 5
  output :pcx_spc0_grant_px, width: 5
  output :pcx_scache3_data_rdy_px
  output :pcx_scache3_data_px2, width: 124
  output :pcx_scache3_atom_px1
  output :pcx_scache2_data_rdy_px
  output :pcx_scache2_data_px2, width: 124
  output :pcx_scache2_dat_px2_so_1
  output :pcx_scache2_atom_px1
  output :pcx_scache1_data_rdy_px
  output :pcx_scache1_data_px2, width: 124
  output :pcx_scache1_dat_px2_so_1
  output :pcx_scache1_atom_px1
  output :pcx_scache0_data_rdy_px
  output :pcx_scache0_data_px2, width: 124
  output :pcx_scache0_dat_px2_so_1
  output :pcx_scache0_atom_px1
  output :pcx_iodata_px2_so_1
  output :pcx_io_data_rdy_px2
  output :pcx_io_data_px2, width: 124
  output :pcx_fpio_data_rdy_px2
  output :pcx_fpio_data_px2, width: 124
  output :pcx_buf_top_pt0_so_0
  output :io_pcx_stall_bufp3_pq
  output :arst_l_buf_fpio_inff
  output :arbpc4_pcxdp_shift_px, width: 8
  output :arbpc4_pcxdp_qsel1_pa_l, width: 8
  output :arbpc4_pcxdp_qsel0_pa, width: 8
  output :arbpc4_pcxdp_q0_hold_pa_l, width: 8
  output :arbpc4_pcxdp_grant_pa, width: 8
  output :arbpc3_pcxdp_shift_px, width: 8
  output :arbpc3_pcxdp_qsel1_pa_l, width: 8
  output :arbpc3_pcxdp_qsel0_pa, width: 8
  output :arbpc3_pcxdp_q0_hold_pa_l, width: 8
  output :arbpc3_pcxdp_grant_pa, width: 8
  output :arbpc2_pcxdp_shift_px, width: 8
  output :arbpc2_pcxdp_qsel1_pa_l, width: 8
  output :arbpc2_pcxdp_qsel0_pa, width: 8
  output :arbpc2_pcxdp_q0_hold_pa_l, width: 8
  output :arbpc2_pcxdp_grant_pa, width: 8
  output :arbpc1_pcxdp_shift_px, width: 8
  output :arbpc1_pcxdp_qsel1_pa_l, width: 8
  output :arbpc1_pcxdp_qsel0_pa, width: 8
  output :arbpc1_pcxdp_q0_hold_pa_l, width: 8
  output :arbpc1_pcxdp_grant_pa, width: 8
  output :arbpc0_pcxdp_shift_px, width: 8
  output :arbpc0_pcxdp_qsel1_pa_l, width: 8
  output :arbpc0_pcxdp_qsel0_pa, width: 8
  output :arbpc0_pcxdp_q0_hold_pa_l, width: 8
  output :arbpc0_pcxdp_grant_pa, width: 8
  input :spc7_pcx_req_pq, width: 5
  input :spc7_pcx_atom_pq
  input :spc6_pcx_req_pq, width: 5
  input :spc6_pcx_atom_pq
  input :spc5_pcx_req_pq, width: 5
  input :spc5_pcx_atom_pq
  input :spc4_pcx_req_pq, width: 5
  input :spc4_pcx_atom_pq
  input :spc3_pcx_req_pq, width: 5
  input :spc3_pcx_atom_pq
  input :spc2_pcx_req_pq, width: 5
  input :spc2_pcx_atom_pq
  input :spc1_pcx_req_pq, width: 5
  input :spc1_pcx_atom_pq
  input :spc0_pcx_req_pq, width: 5
  input :spc0_pcx_atom_pq
  input :si_1
  input :si_0
  input :se_buf5_top
  input :se_buf5_bottom
  input :se_buf4_top
  input :se_buf4_bottom
  input :se_buf3_top
  input :se_buf3_middle
  input :se_buf3_bottom
  input :se_buf2_top
  input :se_buf2_bottom
  input :se_buf1_top
  input :se_buf1_bottom
  input :se_buf0_middle
  input :sctag1_pcx_stall_pq
  input :scache3_pcx_stall_pq
  input :scache0_pcx_stall_pq
  input :rclk
  input :pt1_so_1
  input :pcx_spc7_grant_pa, width: 5
  input :pcx_spc6_grant_pa, width: 5
  input :pcx_spc5_grant_pa, width: 5
  input :pcx_spc4_grant_pa, width: 5
  input :pcx_spc3_grant_pa, width: 5
  input :pcx_spc2_grant_pa, width: 5
  input :pcx_spc1_grant_pa, width: 5
  input :pcx_spc0_grant_pa, width: 5
  input :pcx_scache3_data_rdy_arb_px
  input :pcx_scache3_data_px_l, width: 124
  input :pcx_scache3_atom_px
  input :pcx_scache2_data_rdy_arb_px
  input :pcx_scache2_data_px_l, width: 124
  input :pcx_scache2_atom_px
  input :pcx_scache1_data_rdy_arb_px
  input :pcx_scache1_data_px_l, width: 124
  input :pcx_scache1_atom_px
  input :pcx_scache0_data_rdy_arb_px
  input :pcx_scache0_data_px_l, width: 124
  input :pcx_scache0_atom_px
  input :pcx_fpio_data_rdy_arb_px
  input :pcx_fpio_data_px_l, width: 124
  input :io_pcx_stall_pq
  input :cpx_buf_top_pt0_so_1
  input :cmp_arst_l
  input :ccx_clk_hdr_so_1
  input :arbpc4_pcxdp_shift_arbbf_px, width: 8
  input :arbpc4_pcxdp_qsel1_arbbf_pa_l, width: 8
  input :arbpc4_pcxdp_qsel0_arbbf_pa, width: 8
  input :arbpc4_pcxdp_q0_hold_arbbf_pa_l, width: 8
  input :arbpc4_pcxdp_grant_arbbf_pa, width: 8
  input :arbpc3_pcxdp_shift_arbbf_px, width: 8
  input :arbpc3_pcxdp_qsel1_arbbf_pa_l, width: 8
  input :arbpc3_pcxdp_qsel0_arbbf_pa, width: 8
  input :arbpc3_pcxdp_q0_hold_arbbf_pa_l, width: 8
  input :arbpc3_pcxdp_grant_arbbf_pa, width: 8
  input :arbpc2_pcxdp_shift_arbbf_px, width: 8
  input :arbpc2_pcxdp_qsel1_arbbf_pa_l, width: 8
  input :arbpc2_pcxdp_qsel0_arbbf_pa, width: 8
  input :arbpc2_pcxdp_q0_hold_arbbf_pa_l, width: 8
  input :arbpc2_pcxdp_grant_arbbf_pa, width: 8
  input :arbpc1_pcxdp_shift_arbbf_px, width: 8
  input :arbpc1_pcxdp_qsel1_arbbf_pa_l, width: 8
  input :arbpc1_pcxdp_qsel0_arbbf_pa, width: 8
  input :arbpc1_pcxdp_q0_hold_arbbf_pa_l, width: 8
  input :arbpc1_pcxdp_grant_arbbf_pa, width: 8
  input :arbpc0_pcxdp_shift_arbbf_px, width: 8
  input :arbpc0_pcxdp_qsel1_arbbf_pa_l, width: 8
  input :arbpc0_pcxdp_qsel0_arbbf_pa, width: 8
  input :arbpc0_pcxdp_q0_hold_arbbf_pa_l, width: 8
  input :arbpc0_pcxdp_grant_arbbf_pa, width: 8
  input :spc1_pcx_data_pa, width: 124
  input :spc3_pcx_data_pa, width: 124
  input :spc5_pcx_data_pa, width: 124
  input :spc7_pcx_data_pa, width: 124
  input :spc0_pcx_data_pa, width: 124
  input :spc2_pcx_data_pa, width: 124
  input :spc4_pcx_data_pa, width: 124
  input :spc6_pcx_data_pa, width: 124

  wire :arbpc0_pcxdp_grant_bufp1_pa_l, width: 3
  wire :arbpc0_pcxdp_grant_bufp3_pa_l, width: 3
  wire :arbpc0_pcxdp_q0_hold_bufp1_pa, width: 3
  wire :arbpc0_pcxdp_q0_hold_bufp3_pa, width: 3
  wire :arbpc0_pcxdp_qsel0_bufp1_pa_l, width: 3
  wire :arbpc0_pcxdp_qsel0_bufp3_pa_l, width: 3
  wire :arbpc0_pcxdp_qsel1_bufp1_pa, width: 3
  wire :arbpc0_pcxdp_qsel1_bufp3_pa, width: 3
  wire :arbpc0_pcxdp_shift_bufp1_px_l, width: 3
  wire :arbpc0_pcxdp_shift_bufp3_px_l, width: 3
  wire :arbpc1_pcxdp_grant_bufp1_pa_l, width: 3
  wire :arbpc1_pcxdp_grant_bufp3_pa_l, width: 3
  wire :arbpc1_pcxdp_q0_hold_bufp1_pa, width: 3
  wire :arbpc1_pcxdp_q0_hold_bufp3_pa, width: 3
  wire :arbpc1_pcxdp_qsel0_bufp1_pa_l, width: 3
  wire :arbpc1_pcxdp_qsel0_bufp3_pa_l, width: 3
  wire :arbpc1_pcxdp_qsel1_bufp1_pa, width: 3
  wire :arbpc1_pcxdp_qsel1_bufp3_pa, width: 3
  wire :arbpc1_pcxdp_shift_bufp1_px_l, width: 3
  wire :arbpc1_pcxdp_shift_bufp3_px_l, width: 3
  wire :arbpc2_pcxdp_grant_bufp1_pa_l, width: 3
  wire :arbpc2_pcxdp_grant_bufp3_pa_l, width: 3
  wire :arbpc2_pcxdp_q0_hold_bufp1_pa, width: 3
  wire :arbpc2_pcxdp_q0_hold_bufp3_pa, width: 3
  wire :arbpc2_pcxdp_qsel0_bufp1_pa_l, width: 3
  wire :arbpc2_pcxdp_qsel0_bufp3_pa_l, width: 3
  wire :arbpc2_pcxdp_qsel1_bufp1_pa, width: 3
  wire :arbpc2_pcxdp_qsel1_bufp3_pa, width: 3
  wire :arbpc2_pcxdp_shift_bufp1_px_l, width: 3
  wire :arbpc2_pcxdp_shift_bufp3_px_l, width: 3
  wire :arbpc3_pcxdp_grant_bufp1_pa_l, width: 3
  wire :arbpc3_pcxdp_grant_bufp3_pa_l, width: 3
  wire :arbpc3_pcxdp_q0_hold_bufp1_pa, width: 3
  wire :arbpc3_pcxdp_q0_hold_bufp3_pa, width: 3
  wire :arbpc3_pcxdp_qsel0_bufp1_pa_l, width: 3
  wire :arbpc3_pcxdp_qsel0_bufp3_pa_l, width: 3
  wire :arbpc3_pcxdp_qsel1_bufp1_pa, width: 3
  wire :arbpc3_pcxdp_qsel1_bufp3_pa, width: 3
  wire :arbpc3_pcxdp_shift_bufp1_px_l, width: 3
  wire :arbpc3_pcxdp_shift_bufp3_px_l, width: 3
  wire :arbpc4_pcxdp_grant_bufp1_pa_l, width: 3
  wire :arbpc4_pcxdp_grant_bufp3_pa_l, width: 3
  wire :arbpc4_pcxdp_q0_hold_bufp1_pa, width: 3
  wire :arbpc4_pcxdp_q0_hold_bufp3_pa, width: 3
  wire :arbpc4_pcxdp_qsel0_bufp1_pa_l, width: 3
  wire :arbpc4_pcxdp_qsel0_bufp3_pa_l, width: 3
  wire :arbpc4_pcxdp_qsel1_bufp1_pa, width: 3
  wire :arbpc4_pcxdp_qsel1_bufp3_pa, width: 3
  wire :arbpc4_pcxdp_shift_bufp1_px_l, width: 3
  wire :arbpc4_pcxdp_shift_bufp3_px_l, width: 3
  wire :io_pcx_stall_buf1_pq
  wire :pcx_fpio_data_ff_px2, width: 124
  wire :pcx_fpio_data_px_buf_l, width: 124
  wire :pcx_fpio_data_rdy_ff_px2
  wire :pcx_fpiodata_px2_so_1
  wire :pcx_io_data_ff_px2, width: 124
  wire :pcx_io_data_px_buf_l, width: 124
  wire :pcx_io_data_rdy_arb_buf_px
  wire :pcx_io_data_rdy_ff_px2
  wire :pcx_scache0_atom_buf0_2_px1
  wire :pcx_scache0_data_buf2_l, width: 124
  wire :pcx_scache0_data_px_buf1, width: 124
  wire :pcx_scache0_data_px_buf3, width: 124
  wire :pcx_scache0_data_px_buf4_l, width: 124
  wire :pcx_scache0_data_rdy_buf1_px
  wire :pcx_scache1_atom_buf1_2_px1
  wire :pcx_scache1_data_buf2_l, width: 124
  wire :pcx_scache1_data_px_buf1, width: 124
  wire :pcx_scache1_data_px_buf3, width: 124
  wire :pcx_scache1_data_px_buf4_l, width: 124
  wire :pcx_scache1_data_rdy_buf1_px
  wire :pcx_scache2_data_buf2_l, width: 124
  wire :pcx_scache2_data_px_buf1, width: 124
  wire :pcx_scache2_data_px_buf3, width: 124
  wire :pcx_scache2_data_px_buf4_l, width: 124
  wire :pcx_scache2_data_rdy_buf1_px
  wire :pcx_scache3_dat_px2_so_1
  wire :pcx_scache3_data_buf2_l, width: 124
  wire :pcx_scache3_data_px_buf1, width: 124
  wire :pcx_scache3_data_px_buf3, width: 124
  wire :pcx_scache3_data_px_buf4_l, width: 124
  wire :pcx_scache3_data_rdy_buf1_px
  wire :pcx_spc0_grant_bufp0_pa, width: 5
  wire :pcx_spc0_grant_bufp1_pa_l, width: 5
  wire :pcx_spc1_grant_bufp1_pa_l, width: 5
  wire :pcx_spc1_grant_bufpdl_pa, width: 5
  wire :pcx_spc2_grant_bufp1_pa_l, width: 5
  wire :pcx_spc2_grant_bufpdl_pa, width: 5
  wire :pcx_spc3_grant_bufpm_pa, width: 5
  wire :pcx_spc4_grant_bufpm_pa, width: 5
  wire :pcx_spc5_grant_bufp3_pa_l, width: 5
  wire :pcx_spc5_grant_bufpdr_pa, width: 5
  wire :pcx_spc6_grant_bufp3_pa_l, width: 5
  wire :pcx_spc6_grant_bufpdr_pa, width: 5
  wire :pcx_spc7_grant_bufp3_pa_l, width: 5
  wire :pcx_spc7_grant_bufp4_pa, width: 5
  wire :pt1_so_0
  wire :pt2_so_0
  wire :pt3_so_0
  wire :pt4_so_0
  wire :pt5_so_0
  wire :pt6_so_0
  wire :pt7_so_0
  wire :scache0_pcx_stall_bufp0even_pq
  wire :sctag1_pcx_stall_bufp0odd_pq
  wire :spc0_pcx_atom_bufp0_pq
  wire :spc0_pcx_atom_bufpt_pq_l
  wire :spc0_pcx_req_bufp0_pq, width: 5
  wire :spc0_pcx_req_bufpt_pq_l, width: 5
  wire :spc1_pcx_atom_bufp0_pq
  wire :spc1_pcx_atom_bufpt_pq_l
  wire :spc1_pcx_req_bufp0_pq, width: 5
  wire :spc1_pcx_req_bufpt_pq_l, width: 5
  wire :spc2_pcx_atom_bufpt_pq_l
  wire :spc2_pcx_req_bufpt_pq_l, width: 5
  wire :spc3_pcx_atom_bufpt1_pq
  wire :spc3_pcx_req_bufpt1_pq, width: 5
  wire :spc4_pcx_atom_bufpt1_pq
  wire :spc4_pcx_req_bufpt1_pq, width: 5
  wire :spc5_pcx_atom_bufpt_pq_l
  wire :spc5_pcx_req_bufpt_pq_l, width: 5
  wire :spc6_pcx_atom_bufp4_pq
  wire :spc6_pcx_atom_bufpt_pq_l
  wire :spc6_pcx_req_bufp4_pq, width: 5
  wire :spc6_pcx_req_bufpt_pq_l, width: 5
  wire :spc7_pcx_atom_bufp4_pq
  wire :spc7_pcx_atom_bufpt_pq_l
  wire :spc7_pcx_req_bufp4_pq, width: 5
  wire :spc7_pcx_req_bufpt_pq_l, width: 5
  wire :pm3_pcx_spc_grant_bufpm_pa, width: 5
  wire :pm3_pcx_stall_pq
  wire :pm4_pcx_spc_grant_bufpm_pa, width: 5
  wire :pm3_even_arbpc0_pcxdp_grant_pa
  wire :pm3_even_arbpc0_pcxdp_q0_hold_pa_l
  wire :pm3_even_arbpc0_pcxdp_qsel0_pa
  wire :pm3_even_arbpc0_pcxdp_qsel1_pa_l
  wire :pm3_even_arbpc0_pcxdp_shift_px
  wire :pm3_even_arbpc2_pcxdp_grant_pa
  wire :pm3_even_arbpc2_pcxdp_q0_hold_pa_l
  wire :pm3_even_arbpc2_pcxdp_qsel0_pa
  wire :pm3_even_arbpc2_pcxdp_qsel1_pa_l
  wire :pm3_even_arbpc2_pcxdp_shift_px
  wire :pm3_even_arbpc0_pcxdp_grant_arbbf_pa
  wire :pm3_even_arbpc0_pcxdp_q0_hold_arbbf_pa_l
  wire :pm3_even_arbpc0_pcxdp_qsel0_arbbf_pa
  wire :pm3_even_arbpc0_pcxdp_qsel1_arbbf_pa_l
  wire :pm3_even_arbpc0_pcxdp_shift_arbbf_px
  wire :pm3_even_arbpc2_pcxdp_grant_arbbf_pa
  wire :pm3_even_arbpc2_pcxdp_q0_hold_arbbf_pa_l
  wire :pm3_even_arbpc2_pcxdp_qsel0_arbbf_pa
  wire :pm3_even_arbpc2_pcxdp_qsel1_arbbf_pa_l
  wire :pm3_even_arbpc2_pcxdp_shift_arbbf_px
  wire :pm4_even_arbpc0_pcxdp_grant_pa
  wire :pm4_even_arbpc0_pcxdp_q0_hold_pa_l
  wire :pm4_even_arbpc0_pcxdp_qsel0_pa
  wire :pm4_even_arbpc0_pcxdp_qsel1_pa_l
  wire :pm4_even_arbpc0_pcxdp_shift_px
  wire :pm4_even_arbpc2_pcxdp_grant_pa
  wire :pm4_even_arbpc2_pcxdp_q0_hold_pa_l
  wire :pm4_even_arbpc2_pcxdp_qsel0_pa
  wire :pm4_even_arbpc2_pcxdp_qsel1_pa_l
  wire :pm4_even_arbpc2_pcxdp_shift_px
  wire :pm4_even_arbpc0_pcxdp_grant_arbbf_pa
  wire :pm4_even_arbpc0_pcxdp_q0_hold_arbbf_pa_l
  wire :pm4_even_arbpc0_pcxdp_qsel0_arbbf_pa
  wire :pm4_even_arbpc0_pcxdp_qsel1_arbbf_pa_l
  wire :pm4_even_arbpc0_pcxdp_shift_arbbf_px
  wire :pm4_even_arbpc2_pcxdp_grant_arbbf_pa
  wire :pm4_even_arbpc2_pcxdp_q0_hold_arbbf_pa_l
  wire :pm4_even_arbpc2_pcxdp_qsel0_arbbf_pa
  wire :pm4_even_arbpc2_pcxdp_qsel1_arbbf_pa_l
  wire :pm4_even_arbpc2_pcxdp_shift_arbbf_px
  wire :pm3_odd_arbpc1_pcxdp_grant_pa
  wire :pm3_odd_arbpc1_pcxdp_q0_hold_pa_l
  wire :pm3_odd_arbpc1_pcxdp_qsel0_pa
  wire :pm3_odd_arbpc1_pcxdp_qsel1_pa_l
  wire :pm3_odd_arbpc1_pcxdp_shift_px
  wire :pm3_odd_arbpc3_pcxdp_grant_pa
  wire :pm3_odd_arbpc3_pcxdp_q0_hold_pa_l
  wire :pm3_odd_arbpc3_pcxdp_qsel0_pa
  wire :pm3_odd_arbpc3_pcxdp_qsel1_pa_l
  wire :pm3_odd_arbpc3_pcxdp_shift_px
  wire :pm3_odd_arbpc4_pcxdp_grant_pa
  wire :pm3_odd_arbpc4_pcxdp_q0_hold_pa_l
  wire :pm3_odd_arbpc4_pcxdp_qsel0_pa
  wire :pm3_odd_arbpc4_pcxdp_qsel1_pa_l
  wire :pm3_odd_arbpc4_pcxdp_shift_px
  wire :pm3_odd_arbpc1_pcxdp_grant_arbbf_pa
  wire :pm3_odd_arbpc1_pcxdp_q0_hold_arbbf_pa_l
  wire :pm3_odd_arbpc1_pcxdp_qsel0_arbbf_pa
  wire :pm3_odd_arbpc1_pcxdp_qsel1_arbbf_pa_l
  wire :pm3_odd_arbpc1_pcxdp_shift_arbbf_px
  wire :pm3_odd_arbpc3_pcxdp_grant_arbbf_pa
  wire :pm3_odd_arbpc3_pcxdp_q0_hold_arbbf_pa_l
  wire :pm3_odd_arbpc3_pcxdp_qsel0_arbbf_pa
  wire :pm3_odd_arbpc3_pcxdp_qsel1_arbbf_pa_l
  wire :pm3_odd_arbpc3_pcxdp_shift_arbbf_px
  wire :pm3_odd_arbpc4_pcxdp_grant_arbbf_pa
  wire :pm3_odd_arbpc4_pcxdp_q0_hold_arbbf_pa_l
  wire :pm3_odd_arbpc4_pcxdp_qsel0_arbbf_pa
  wire :pm3_odd_arbpc4_pcxdp_qsel1_arbbf_pa_l
  wire :pm3_odd_arbpc4_pcxdp_shift_arbbf_px
  wire :pm4_odd_arbpc1_pcxdp_grant_pa
  wire :pm4_odd_arbpc1_pcxdp_q0_hold_pa_l
  wire :pm4_odd_arbpc1_pcxdp_qsel0_pa
  wire :pm4_odd_arbpc1_pcxdp_qsel1_pa_l
  wire :pm4_odd_arbpc1_pcxdp_shift_px
  wire :pm4_odd_arbpc3_pcxdp_grant_pa
  wire :pm4_odd_arbpc3_pcxdp_q0_hold_pa_l
  wire :pm4_odd_arbpc3_pcxdp_qsel0_pa
  wire :pm4_odd_arbpc3_pcxdp_qsel1_pa_l
  wire :pm4_odd_arbpc3_pcxdp_shift_px
  wire :pm4_odd_arbpc4_pcxdp_grant_pa
  wire :pm4_odd_arbpc4_pcxdp_q0_hold_pa_l
  wire :pm4_odd_arbpc4_pcxdp_qsel0_pa
  wire :pm4_odd_arbpc4_pcxdp_qsel1_pa_l
  wire :pm4_odd_arbpc4_pcxdp_shift_px
  wire :pm4_odd_arbpc1_pcxdp_grant_arbbf_pa
  wire :pm4_odd_arbpc1_pcxdp_q0_hold_arbbf_pa_l
  wire :pm4_odd_arbpc1_pcxdp_qsel0_arbbf_pa
  wire :pm4_odd_arbpc1_pcxdp_qsel1_arbbf_pa_l
  wire :pm4_odd_arbpc1_pcxdp_shift_arbbf_px
  wire :pm4_odd_arbpc3_pcxdp_grant_arbbf_pa
  wire :pm4_odd_arbpc3_pcxdp_q0_hold_arbbf_pa_l
  wire :pm4_odd_arbpc3_pcxdp_qsel0_arbbf_pa
  wire :pm4_odd_arbpc3_pcxdp_qsel1_arbbf_pa_l
  wire :pm4_odd_arbpc3_pcxdp_shift_arbbf_px
  wire :pm4_odd_arbpc4_pcxdp_grant_arbbf_pa
  wire :pm4_odd_arbpc4_pcxdp_q0_hold_arbbf_pa_l
  wire :pm4_odd_arbpc4_pcxdp_qsel0_arbbf_pa
  wire :pm4_odd_arbpc4_pcxdp_qsel1_arbbf_pa_l
  wire :pm4_odd_arbpc4_pcxdp_shift_arbbf_px
  wire :pt0_out0_l, width: 5
  wire :pt0_pcx_spc_grant_px, width: 5
  wire :pt1_out0_l, width: 5
  wire :pt1_pcx_spc_grant_px, width: 5
  wire :pt2_out0_l, width: 5
  wire :pt2_pcx_spc_grant_px, width: 5
  wire :pt5_out0_l, width: 5
  wire :pt5_pcx_spc_grant_px, width: 5
  wire :pt6_out0_l, width: 5
  wire :pt6_pcx_spc_grant_px, width: 5
  wire :pt7_out0_l, width: 5
  wire :pt7_pcx_spc_grant_px, width: 5
  wire :pt3_out0, width: 5
  wire :pt3_pcx_spc_grant_px, width: 5
  wire :pt4_out0, width: 5
  wire :pt4_pcx_spc_grant_px, width: 5
  wire :p0_pcx_spc0_grant_bufp0_pa, width: 5
  wire :p0_spc0_pcx_req_bufp0_pq, width: 5
  wire :p0_spc1_pcx_req_bufp0_pq, width: 5
  wire :p0_even_arbpc0_pcxdp_grant_pa
  wire :p0_even_arbpc0_pcxdp_q0_hold_pa_l
  wire :p0_even_arbpc0_pcxdp_qsel0_pa
  wire :p0_even_arbpc0_pcxdp_qsel1_pa_l
  wire :p0_even_arbpc0_pcxdp_shift_px
  wire :p0_even_arbpc2_pcxdp_grant_pa
  wire :p0_even_arbpc2_pcxdp_q0_hold_pa_l
  wire :p0_even_arbpc2_pcxdp_qsel0_pa
  wire :p0_even_arbpc2_pcxdp_qsel1_pa_l
  wire :p0_even_arbpc2_pcxdp_shift_px
  wire :p0_even_arbpc0_pcxdp_grant_bufp1_pa_l
  wire :p0_even_arbpc0_pcxdp_q0_hold_bufp1_pa
  wire :p0_even_arbpc0_pcxdp_qsel0_bufp1_pa_l
  wire :p0_even_arbpc0_pcxdp_qsel1_bufp1_pa
  wire :p0_even_arbpc0_pcxdp_shift_bufp1_px_l
  wire :p0_even_arbpc2_pcxdp_grant_bufp1_pa_l
  wire :p0_even_arbpc2_pcxdp_q0_hold_bufp1_pa
  wire :p0_even_arbpc2_pcxdp_qsel0_bufp1_pa_l
  wire :p0_even_arbpc2_pcxdp_qsel1_bufp1_pa
  wire :p0_even_arbpc2_pcxdp_shift_bufp1_px_l
  wire :p0_odd_arbpc1_pcxdp_grant_pa
  wire :p0_odd_arbpc1_pcxdp_q0_hold_pa_l
  wire :p0_odd_arbpc1_pcxdp_qsel0_pa
  wire :p0_odd_arbpc1_pcxdp_qsel1_pa_l
  wire :p0_odd_arbpc1_pcxdp_shift_px
  wire :p0_odd_arbpc3_pcxdp_grant_pa
  wire :p0_odd_arbpc3_pcxdp_q0_hold_pa_l
  wire :p0_odd_arbpc3_pcxdp_qsel0_pa
  wire :p0_odd_arbpc3_pcxdp_qsel1_pa_l
  wire :p0_odd_arbpc3_pcxdp_shift_px
  wire :p0_odd_arbpc4_pcxdp_grant_pa
  wire :p0_odd_arbpc4_pcxdp_q0_hold_pa_l
  wire :p0_odd_arbpc4_pcxdp_qsel0_pa
  wire :p0_odd_arbpc4_pcxdp_qsel1_pa_l
  wire :p0_odd_arbpc4_pcxdp_shift_px
  wire :p0_odd_arbpc1_pcxdp_grant_bufp1_pa_l
  wire :p0_odd_arbpc1_pcxdp_q0_hold_bufp1_pa
  wire :p0_odd_arbpc1_pcxdp_qsel0_bufp1_pa_l
  wire :p0_odd_arbpc1_pcxdp_qsel1_bufp1_pa
  wire :p0_odd_arbpc1_pcxdp_shift_bufp1_px_l
  wire :p0_odd_arbpc3_pcxdp_grant_bufp1_pa_l
  wire :p0_odd_arbpc3_pcxdp_q0_hold_bufp1_pa
  wire :p0_odd_arbpc3_pcxdp_qsel0_bufp1_pa_l
  wire :p0_odd_arbpc3_pcxdp_qsel1_bufp1_pa
  wire :p0_odd_arbpc3_pcxdp_shift_bufp1_px_l
  wire :p0_odd_arbpc4_pcxdp_grant_bufp1_pa_l
  wire :p0_odd_arbpc4_pcxdp_q0_hold_bufp1_pa
  wire :p0_odd_arbpc4_pcxdp_qsel0_bufp1_pa_l
  wire :p0_odd_arbpc4_pcxdp_qsel1_bufp1_pa
  wire :p0_odd_arbpc4_pcxdp_shift_bufp1_px_l
  wire :p1_spc0_pcx_req_bufp1_pq, width: 5
  wire :p1_spc1_pcx_req_bufp1_pq, width: 5
  wire :p1_spc2_pcx_req_bufp1_pq, width: 5
  wire :p1_spc3_pcx_req_bufp1_pq, width: 5
  wire :p1_spc4_pcx_req_bufp1_pq, width: 5
  wire :p1_pcx_spc0_grant_bufp1_pa_l, width: 5
  wire :p1_pcx_spc1_grant_bufp1_pa_l, width: 5
  wire :p1_pcx_spc2_grant_bufp1_pa_l, width: 5
  wire :p1_arbpc0_pcxdp_grant_bufp1_pa_l, width: 3
  wire :p1_arbpc0_pcxdp_q0_hold_bufp1_pa, width: 3
  wire :p1_arbpc0_pcxdp_qsel0_bufp1_pa_l, width: 3
  wire :p1_arbpc0_pcxdp_qsel1_bufp1_pa, width: 3
  wire :p1_arbpc0_pcxdp_shift_bufp1_px_l, width: 3
  wire :p1_arbpc1_pcxdp_grant_bufp1_pa_l, width: 3
  wire :p1_arbpc1_pcxdp_q0_hold_bufp1_pa, width: 3
  wire :p1_arbpc1_pcxdp_qsel0_bufp1_pa_l, width: 3
  wire :p1_arbpc1_pcxdp_qsel1_bufp1_pa, width: 3
  wire :p1_arbpc1_pcxdp_shift_bufp1_px_l, width: 3
  wire :p1_arbpc2_pcxdp_grant_bufp1_pa_l, width: 3
  wire :p1_arbpc2_pcxdp_q0_hold_bufp1_pa, width: 3
  wire :p1_arbpc2_pcxdp_qsel0_bufp1_pa_l, width: 3
  wire :p1_arbpc2_pcxdp_qsel1_bufp1_pa, width: 3
  wire :p1_arbpc2_pcxdp_shift_bufp1_px_l, width: 3
  wire :p1_arbpc3_pcxdp_grant_bufp1_pa_l, width: 3
  wire :p1_arbpc3_pcxdp_q0_hold_bufp1_pa, width: 3
  wire :p1_arbpc3_pcxdp_qsel0_bufp1_pa_l, width: 3
  wire :p1_arbpc3_pcxdp_qsel1_bufp1_pa, width: 3
  wire :p1_arbpc3_pcxdp_shift_bufp1_px_l, width: 3
  wire :p1_arbpc4_pcxdp_grant_bufp1_pa_l, width: 3
  wire :p1_arbpc4_pcxdp_q0_hold_bufp1_pa, width: 3
  wire :p1_arbpc4_pcxdp_qsel0_bufp1_pa_l, width: 3
  wire :p1_arbpc4_pcxdp_qsel1_bufp1_pa, width: 3
  wire :p1_arbpc4_pcxdp_shift_bufp1_px_l, width: 3
  wire :p1_arbpc0_pcxdp_grant_arbbf_pa, width: 3
  wire :p1_arbpc0_pcxdp_q0_hold_arbbf_pa_l, width: 3
  wire :p1_arbpc0_pcxdp_qsel0_arbbf_pa, width: 3
  wire :p1_arbpc0_pcxdp_qsel1_arbbf_pa_l, width: 3
  wire :p1_arbpc0_pcxdp_shift_arbbf_px, width: 3
  wire :p1_arbpc1_pcxdp_grant_arbbf_pa, width: 3
  wire :p1_arbpc1_pcxdp_q0_hold_arbbf_pa_l, width: 3
  wire :p1_arbpc1_pcxdp_qsel0_arbbf_pa, width: 3
  wire :p1_arbpc1_pcxdp_qsel1_arbbf_pa_l, width: 3
  wire :p1_arbpc1_pcxdp_shift_arbbf_px, width: 3
  wire :p1_arbpc2_pcxdp_grant_arbbf_pa, width: 3
  wire :p1_arbpc2_pcxdp_q0_hold_arbbf_pa_l, width: 3
  wire :p1_arbpc2_pcxdp_qsel0_arbbf_pa, width: 3
  wire :p1_arbpc2_pcxdp_qsel1_arbbf_pa_l, width: 3
  wire :p1_arbpc2_pcxdp_shift_arbbf_px, width: 3
  wire :p1_arbpc3_pcxdp_grant_arbbf_pa, width: 3
  wire :p1_arbpc3_pcxdp_q0_hold_arbbf_pa_l, width: 3
  wire :p1_arbpc3_pcxdp_qsel0_arbbf_pa, width: 3
  wire :p1_arbpc3_pcxdp_qsel1_arbbf_pa_l, width: 3
  wire :p1_arbpc3_pcxdp_shift_arbbf_px, width: 3
  wire :p1_arbpc4_pcxdp_grant_arbbf_pa, width: 3
  wire :p1_arbpc4_pcxdp_q0_hold_arbbf_pa_l, width: 3
  wire :p1_arbpc4_pcxdp_qsel0_arbbf_pa, width: 3
  wire :p1_arbpc4_pcxdp_qsel1_arbbf_pa_l, width: 3
  wire :p1_arbpc4_pcxdp_shift_arbbf_px, width: 3
  wire :pdl1_pcx_spc_grant_bufpdl_pa, width: 5
  wire :pdl2_pcx_spc_grant_bufpdl_pa, width: 5
  wire :pdl1_even_arbpc0_pcxdp_grant_pa
  wire :pdl1_even_arbpc0_pcxdp_q0_hold_pa_l
  wire :pdl1_even_arbpc0_pcxdp_qsel0_pa
  wire :pdl1_even_arbpc0_pcxdp_qsel1_pa_l
  wire :pdl1_even_arbpc0_pcxdp_shift_px
  wire :pdl1_even_arbpc2_pcxdp_grant_pa
  wire :pdl1_even_arbpc2_pcxdp_q0_hold_pa_l
  wire :pdl1_even_arbpc2_pcxdp_qsel0_pa
  wire :pdl1_even_arbpc2_pcxdp_qsel1_pa_l
  wire :pdl1_even_arbpc2_pcxdp_shift_px
  wire :pdl1_even_arbpc0_pcxdp_grant_bufp1_pa_l
  wire :pdl1_even_arbpc0_pcxdp_q0_hold_bufp1_pa
  wire :pdl1_even_arbpc0_pcxdp_qsel0_bufp1_pa_l
  wire :pdl1_even_arbpc0_pcxdp_qsel1_bufp1_pa
  wire :pdl1_even_arbpc0_pcxdp_shift_bufp1_px_l
  wire :pdl1_even_arbpc2_pcxdp_grant_bufp1_pa_l
  wire :pdl1_even_arbpc2_pcxdp_q0_hold_bufp1_pa
  wire :pdl1_even_arbpc2_pcxdp_qsel0_bufp1_pa_l
  wire :pdl1_even_arbpc2_pcxdp_qsel1_bufp1_pa
  wire :pdl1_even_arbpc2_pcxdp_shift_bufp1_px_l
  wire :pdl2_even_arbpc0_pcxdp_grant_pa
  wire :pdl2_even_arbpc0_pcxdp_q0_hold_pa_l
  wire :pdl2_even_arbpc0_pcxdp_qsel0_pa
  wire :pdl2_even_arbpc0_pcxdp_qsel1_pa_l
  wire :pdl2_even_arbpc0_pcxdp_shift_px
  wire :pdl2_even_arbpc2_pcxdp_grant_pa
  wire :pdl2_even_arbpc2_pcxdp_q0_hold_pa_l
  wire :pdl2_even_arbpc2_pcxdp_qsel0_pa
  wire :pdl2_even_arbpc2_pcxdp_qsel1_pa_l
  wire :pdl2_even_arbpc2_pcxdp_shift_px
  wire :pdl2_even_arbpc0_pcxdp_grant_bufp1_pa_l
  wire :pdl2_even_arbpc0_pcxdp_q0_hold_bufp1_pa
  wire :pdl2_even_arbpc0_pcxdp_qsel0_bufp1_pa_l
  wire :pdl2_even_arbpc0_pcxdp_qsel1_bufp1_pa
  wire :pdl2_even_arbpc0_pcxdp_shift_bufp1_px_l
  wire :pdl2_even_arbpc2_pcxdp_grant_bufp1_pa_l
  wire :pdl2_even_arbpc2_pcxdp_q0_hold_bufp1_pa
  wire :pdl2_even_arbpc2_pcxdp_qsel0_bufp1_pa_l
  wire :pdl2_even_arbpc2_pcxdp_qsel1_bufp1_pa
  wire :pdl2_even_arbpc2_pcxdp_shift_bufp1_px_l
  wire :pdl1_odd_arbpc1_pcxdp_grant_pa
  wire :pdl1_odd_arbpc1_pcxdp_q0_hold_pa_l
  wire :pdl1_odd_arbpc1_pcxdp_qsel0_pa
  wire :pdl1_odd_arbpc1_pcxdp_qsel1_pa_l
  wire :pdl1_odd_arbpc1_pcxdp_shift_px
  wire :pdl1_odd_arbpc3_pcxdp_grant_pa
  wire :pdl1_odd_arbpc3_pcxdp_q0_hold_pa_l
  wire :pdl1_odd_arbpc3_pcxdp_qsel0_pa
  wire :pdl1_odd_arbpc3_pcxdp_qsel1_pa_l
  wire :pdl1_odd_arbpc3_pcxdp_shift_px
  wire :pdl1_odd_arbpc4_pcxdp_grant_pa
  wire :pdl1_odd_arbpc4_pcxdp_q0_hold_pa_l
  wire :pdl1_odd_arbpc4_pcxdp_qsel0_pa
  wire :pdl1_odd_arbpc4_pcxdp_qsel1_pa_l
  wire :pdl1_odd_arbpc4_pcxdp_shift_px
  wire :pdl1_odd_arbpc1_pcxdp_grant_bufp1_pa_l
  wire :pdl1_odd_arbpc1_pcxdp_q0_hold_bufp1_pa
  wire :pdl1_odd_arbpc1_pcxdp_qsel0_bufp1_pa_l
  wire :pdl1_odd_arbpc1_pcxdp_qsel1_bufp1_pa
  wire :pdl1_odd_arbpc1_pcxdp_shift_bufp1_px_l
  wire :pdl1_odd_arbpc3_pcxdp_grant_bufp1_pa_l
  wire :pdl1_odd_arbpc3_pcxdp_q0_hold_bufp1_pa
  wire :pdl1_odd_arbpc3_pcxdp_qsel0_bufp1_pa_l
  wire :pdl1_odd_arbpc3_pcxdp_qsel1_bufp1_pa
  wire :pdl1_odd_arbpc3_pcxdp_shift_bufp1_px_l
  wire :pdl1_odd_arbpc4_pcxdp_grant_bufp1_pa_l
  wire :pdl1_odd_arbpc4_pcxdp_q0_hold_bufp1_pa
  wire :pdl1_odd_arbpc4_pcxdp_qsel0_bufp1_pa_l
  wire :pdl1_odd_arbpc4_pcxdp_qsel1_bufp1_pa
  wire :pdl1_odd_arbpc4_pcxdp_shift_bufp1_px_l
  wire :pdl2_odd_arbpc1_pcxdp_grant_pa
  wire :pdl2_odd_arbpc1_pcxdp_q0_hold_pa_l
  wire :pdl2_odd_arbpc1_pcxdp_qsel0_pa
  wire :pdl2_odd_arbpc1_pcxdp_qsel1_pa_l
  wire :pdl2_odd_arbpc1_pcxdp_shift_px
  wire :pdl2_odd_arbpc3_pcxdp_grant_pa
  wire :pdl2_odd_arbpc3_pcxdp_q0_hold_pa_l
  wire :pdl2_odd_arbpc3_pcxdp_qsel0_pa
  wire :pdl2_odd_arbpc3_pcxdp_qsel1_pa_l
  wire :pdl2_odd_arbpc3_pcxdp_shift_px
  wire :pdl2_odd_arbpc4_pcxdp_grant_pa
  wire :pdl2_odd_arbpc4_pcxdp_q0_hold_pa_l
  wire :pdl2_odd_arbpc4_pcxdp_qsel0_pa
  wire :pdl2_odd_arbpc4_pcxdp_qsel1_pa_l
  wire :pdl2_odd_arbpc4_pcxdp_shift_px
  wire :pdl2_odd_arbpc1_pcxdp_grant_bufp1_pa_l
  wire :pdl2_odd_arbpc1_pcxdp_q0_hold_bufp1_pa
  wire :pdl2_odd_arbpc1_pcxdp_qsel0_bufp1_pa_l
  wire :pdl2_odd_arbpc1_pcxdp_qsel1_bufp1_pa
  wire :pdl2_odd_arbpc1_pcxdp_shift_bufp1_px_l
  wire :pdl2_odd_arbpc3_pcxdp_grant_bufp1_pa_l
  wire :pdl2_odd_arbpc3_pcxdp_q0_hold_bufp1_pa
  wire :pdl2_odd_arbpc3_pcxdp_qsel0_bufp1_pa_l
  wire :pdl2_odd_arbpc3_pcxdp_qsel1_bufp1_pa
  wire :pdl2_odd_arbpc3_pcxdp_shift_bufp1_px_l
  wire :pdl2_odd_arbpc4_pcxdp_grant_bufp1_pa_l
  wire :pdl2_odd_arbpc4_pcxdp_q0_hold_bufp1_pa
  wire :pdl2_odd_arbpc4_pcxdp_qsel0_bufp1_pa_l
  wire :pdl2_odd_arbpc4_pcxdp_qsel1_bufp1_pa
  wire :pdl2_odd_arbpc4_pcxdp_shift_bufp1_px_l
  wire :p3_spc7_pcx_req_bufp3_pq, width: 5
  wire :p3_spc6_pcx_req_bufp3_pq, width: 5
  wire :p3_spc5_pcx_req_bufp3_pq, width: 5
  wire :p3_pcx_spc5_grant_bufp3_pa_l, width: 5
  wire :p3_pcx_spc6_grant_bufp3_pa_l, width: 5
  wire :p3_pcx_spc7_grant_bufp3_pa_l, width: 5
  wire :p3_arbpc0_pcxdp_grant_bufp3_pa_l, width: 3
  wire :p3_arbpc0_pcxdp_q0_hold_bufp3_pa, width: 3
  wire :p3_arbpc0_pcxdp_qsel0_bufp3_pa_l, width: 3
  wire :p3_arbpc0_pcxdp_qsel1_bufp3_pa, width: 3
  wire :p3_arbpc0_pcxdp_shift_bufp3_px_l, width: 3
  wire :p3_arbpc1_pcxdp_grant_bufp3_pa_l, width: 3
  wire :p3_arbpc1_pcxdp_q0_hold_bufp3_pa, width: 3
  wire :p3_arbpc1_pcxdp_qsel0_bufp3_pa_l, width: 3
  wire :p3_arbpc1_pcxdp_qsel1_bufp3_pa, width: 3
  wire :p3_arbpc1_pcxdp_shift_bufp3_px_l, width: 3
  wire :p3_arbpc2_pcxdp_grant_bufp3_pa_l, width: 3
  wire :p3_arbpc2_pcxdp_q0_hold_bufp3_pa, width: 3
  wire :p3_arbpc2_pcxdp_qsel0_bufp3_pa_l, width: 3
  wire :p3_arbpc2_pcxdp_qsel1_bufp3_pa, width: 3
  wire :p3_arbpc2_pcxdp_shift_bufp3_px_l, width: 3
  wire :p3_arbpc3_pcxdp_grant_bufp3_pa_l, width: 3
  wire :p3_arbpc3_pcxdp_q0_hold_bufp3_pa, width: 3
  wire :p3_arbpc3_pcxdp_qsel0_bufp3_pa_l, width: 3
  wire :p3_arbpc3_pcxdp_qsel1_bufp3_pa, width: 3
  wire :p3_arbpc3_pcxdp_shift_bufp3_px_l, width: 3
  wire :p3_arbpc4_pcxdp_grant_bufp3_pa_l, width: 3
  wire :p3_arbpc4_pcxdp_q0_hold_bufp3_pa, width: 3
  wire :p3_arbpc4_pcxdp_qsel0_bufp3_pa_l, width: 3
  wire :p3_arbpc4_pcxdp_qsel1_bufp3_pa, width: 3
  wire :p3_arbpc4_pcxdp_shift_bufp3_px_l, width: 3
  wire :p3_arbpc0_pcxdp_grant_arbbf_pa, width: 3
  wire :p3_arbpc0_pcxdp_q0_hold_arbbf_pa_l, width: 3
  wire :p3_arbpc0_pcxdp_qsel0_arbbf_pa, width: 3
  wire :p3_arbpc0_pcxdp_qsel1_arbbf_pa_l, width: 3
  wire :p3_arbpc0_pcxdp_shift_arbbf_px, width: 3
  wire :p3_arbpc1_pcxdp_grant_arbbf_pa, width: 3
  wire :p3_arbpc1_pcxdp_q0_hold_arbbf_pa_l, width: 3
  wire :p3_arbpc1_pcxdp_qsel0_arbbf_pa, width: 3
  wire :p3_arbpc1_pcxdp_qsel1_arbbf_pa_l, width: 3
  wire :p3_arbpc1_pcxdp_shift_arbbf_px, width: 3
  wire :p3_arbpc2_pcxdp_grant_arbbf_pa, width: 3
  wire :p3_arbpc2_pcxdp_q0_hold_arbbf_pa_l, width: 3
  wire :p3_arbpc2_pcxdp_qsel0_arbbf_pa, width: 3
  wire :p3_arbpc2_pcxdp_qsel1_arbbf_pa_l, width: 3
  wire :p3_arbpc2_pcxdp_shift_arbbf_px, width: 3
  wire :p3_arbpc3_pcxdp_grant_arbbf_pa, width: 3
  wire :p3_arbpc3_pcxdp_q0_hold_arbbf_pa_l, width: 3
  wire :p3_arbpc3_pcxdp_qsel0_arbbf_pa, width: 3
  wire :p3_arbpc3_pcxdp_qsel1_arbbf_pa_l, width: 3
  wire :p3_arbpc3_pcxdp_shift_arbbf_px, width: 3
  wire :p3_arbpc4_pcxdp_grant_arbbf_pa, width: 3
  wire :p3_arbpc4_pcxdp_q0_hold_arbbf_pa_l, width: 3
  wire :p3_arbpc4_pcxdp_qsel0_arbbf_pa, width: 3
  wire :p3_arbpc4_pcxdp_qsel1_arbbf_pa_l, width: 3
  wire :p3_arbpc4_pcxdp_shift_arbbf_px, width: 3
  wire :pdr5_pcx_spc_grant_bufpdr_pa, width: 5
  wire :pdr6_pcx_spc_grant_bufpdr_pa, width: 5
  wire :pdr5_even_arbpc0_pcxdp_grant_pa
  wire :pdr5_even_arbpc0_pcxdp_q0_hold_pa_l
  wire :pdr5_even_arbpc0_pcxdp_qsel0_pa
  wire :pdr5_even_arbpc0_pcxdp_qsel1_pa_l
  wire :pdr5_even_arbpc0_pcxdp_shift_px
  wire :pdr5_even_arbpc2_pcxdp_grant_pa
  wire :pdr5_even_arbpc2_pcxdp_q0_hold_pa_l
  wire :pdr5_even_arbpc2_pcxdp_qsel0_pa
  wire :pdr5_even_arbpc2_pcxdp_qsel1_pa_l
  wire :pdr5_even_arbpc2_pcxdp_shift_px
  wire :pdr5_even_arbpc0_pcxdp_grant_bufp3_pa_l
  wire :pdr5_even_arbpc0_pcxdp_q0_hold_bufp3_pa
  wire :pdr5_even_arbpc0_pcxdp_qsel0_bufp3_pa_l
  wire :pdr5_even_arbpc0_pcxdp_qsel1_bufp3_pa
  wire :pdr5_even_arbpc0_pcxdp_shift_bufp3_px_l
  wire :pdr5_even_arbpc2_pcxdp_grant_bufp3_pa_l
  wire :pdr5_even_arbpc2_pcxdp_q0_hold_bufp3_pa
  wire :pdr5_even_arbpc2_pcxdp_qsel0_bufp3_pa_l
  wire :pdr5_even_arbpc2_pcxdp_qsel1_bufp3_pa
  wire :pdr5_even_arbpc2_pcxdp_shift_bufp3_px_l
  wire :pdr6_even_arbpc0_pcxdp_grant_pa
  wire :pdr6_even_arbpc0_pcxdp_q0_hold_pa_l
  wire :pdr6_even_arbpc0_pcxdp_qsel0_pa
  wire :pdr6_even_arbpc0_pcxdp_qsel1_pa_l
  wire :pdr6_even_arbpc0_pcxdp_shift_px
  wire :pdr6_even_arbpc2_pcxdp_grant_pa
  wire :pdr6_even_arbpc2_pcxdp_q0_hold_pa_l
  wire :pdr6_even_arbpc2_pcxdp_qsel0_pa
  wire :pdr6_even_arbpc2_pcxdp_qsel1_pa_l
  wire :pdr6_even_arbpc2_pcxdp_shift_px
  wire :pdr6_even_arbpc0_pcxdp_grant_bufp3_pa_l
  wire :pdr6_even_arbpc0_pcxdp_q0_hold_bufp3_pa
  wire :pdr6_even_arbpc0_pcxdp_qsel0_bufp3_pa_l
  wire :pdr6_even_arbpc0_pcxdp_qsel1_bufp3_pa
  wire :pdr6_even_arbpc0_pcxdp_shift_bufp3_px_l
  wire :pdr6_even_arbpc2_pcxdp_grant_bufp3_pa_l
  wire :pdr6_even_arbpc2_pcxdp_q0_hold_bufp3_pa
  wire :pdr6_even_arbpc2_pcxdp_qsel0_bufp3_pa_l
  wire :pdr6_even_arbpc2_pcxdp_qsel1_bufp3_pa
  wire :pdr6_even_arbpc2_pcxdp_shift_bufp3_px_l
  wire :pdr5_odd_arbpc1_pcxdp_grant_pa
  wire :pdr5_odd_arbpc1_pcxdp_q0_hold_pa_l
  wire :pdr5_odd_arbpc1_pcxdp_qsel0_pa
  wire :pdr5_odd_arbpc1_pcxdp_qsel1_pa_l
  wire :pdr5_odd_arbpc1_pcxdp_shift_px
  wire :pdr5_odd_arbpc3_pcxdp_grant_pa
  wire :pdr5_odd_arbpc3_pcxdp_q0_hold_pa_l
  wire :pdr5_odd_arbpc3_pcxdp_qsel0_pa
  wire :pdr5_odd_arbpc3_pcxdp_qsel1_pa_l
  wire :pdr5_odd_arbpc3_pcxdp_shift_px
  wire :pdr5_odd_arbpc4_pcxdp_grant_pa
  wire :pdr5_odd_arbpc4_pcxdp_q0_hold_pa_l
  wire :pdr5_odd_arbpc4_pcxdp_qsel0_pa
  wire :pdr5_odd_arbpc4_pcxdp_qsel1_pa_l
  wire :pdr5_odd_arbpc4_pcxdp_shift_px
  wire :pdr5_odd_arbpc1_pcxdp_grant_bufp3_pa_l
  wire :pdr5_odd_arbpc1_pcxdp_q0_hold_bufp3_pa
  wire :pdr5_odd_arbpc1_pcxdp_qsel0_bufp3_pa_l
  wire :pdr5_odd_arbpc1_pcxdp_qsel1_bufp3_pa
  wire :pdr5_odd_arbpc1_pcxdp_shift_bufp3_px_l
  wire :pdr5_odd_arbpc3_pcxdp_grant_bufp3_pa_l
  wire :pdr5_odd_arbpc3_pcxdp_q0_hold_bufp3_pa
  wire :pdr5_odd_arbpc3_pcxdp_qsel0_bufp3_pa_l
  wire :pdr5_odd_arbpc3_pcxdp_qsel1_bufp3_pa
  wire :pdr5_odd_arbpc3_pcxdp_shift_bufp3_px_l
  wire :pdr5_odd_arbpc4_pcxdp_grant_bufp3_pa_l
  wire :pdr5_odd_arbpc4_pcxdp_q0_hold_bufp3_pa
  wire :pdr5_odd_arbpc4_pcxdp_qsel0_bufp3_pa_l
  wire :pdr5_odd_arbpc4_pcxdp_qsel1_bufp3_pa
  wire :pdr5_odd_arbpc4_pcxdp_shift_bufp3_px_l
  wire :pdr6_odd_arbpc1_pcxdp_grant_pa
  wire :pdr6_odd_arbpc1_pcxdp_q0_hold_pa_l
  wire :pdr6_odd_arbpc1_pcxdp_qsel0_pa
  wire :pdr6_odd_arbpc1_pcxdp_qsel1_pa_l
  wire :pdr6_odd_arbpc1_pcxdp_shift_px
  wire :pdr6_odd_arbpc3_pcxdp_grant_pa
  wire :pdr6_odd_arbpc3_pcxdp_q0_hold_pa_l
  wire :pdr6_odd_arbpc3_pcxdp_qsel0_pa
  wire :pdr6_odd_arbpc3_pcxdp_qsel1_pa_l
  wire :pdr6_odd_arbpc3_pcxdp_shift_px
  wire :pdr6_odd_arbpc4_pcxdp_grant_pa
  wire :pdr6_odd_arbpc4_pcxdp_q0_hold_pa_l
  wire :pdr6_odd_arbpc4_pcxdp_qsel0_pa
  wire :pdr6_odd_arbpc4_pcxdp_qsel1_pa_l
  wire :pdr6_odd_arbpc4_pcxdp_shift_px
  wire :pdr6_odd_arbpc1_pcxdp_grant_bufp3_pa_l
  wire :pdr6_odd_arbpc1_pcxdp_q0_hold_bufp3_pa
  wire :pdr6_odd_arbpc1_pcxdp_qsel0_bufp3_pa_l
  wire :pdr6_odd_arbpc1_pcxdp_qsel1_bufp3_pa
  wire :pdr6_odd_arbpc1_pcxdp_shift_bufp3_px_l
  wire :pdr6_odd_arbpc3_pcxdp_grant_bufp3_pa_l
  wire :pdr6_odd_arbpc3_pcxdp_q0_hold_bufp3_pa
  wire :pdr6_odd_arbpc3_pcxdp_qsel0_bufp3_pa_l
  wire :pdr6_odd_arbpc3_pcxdp_qsel1_bufp3_pa
  wire :pdr6_odd_arbpc3_pcxdp_shift_bufp3_px_l
  wire :pdr6_odd_arbpc4_pcxdp_grant_bufp3_pa_l
  wire :pdr6_odd_arbpc4_pcxdp_q0_hold_bufp3_pa
  wire :pdr6_odd_arbpc4_pcxdp_qsel0_bufp3_pa_l
  wire :pdr6_odd_arbpc4_pcxdp_qsel1_bufp3_pa
  wire :pdr6_odd_arbpc4_pcxdp_shift_bufp3_px_l
  wire :p4_pcx_spc7_grant_bufp4_pa, width: 5
  wire :p4_spc6_pcx_req_bufp4_pq, width: 5
  wire :p4_spc7_pcx_req_bufp4_pq, width: 5
  wire :p4_even_arbpc0_pcxdp_grant_pa
  wire :p4_even_arbpc0_pcxdp_q0_hold_pa_l
  wire :p4_even_arbpc0_pcxdp_qsel0_pa
  wire :p4_even_arbpc0_pcxdp_qsel1_pa_l
  wire :p4_even_arbpc0_pcxdp_shift_px
  wire :p4_even_arbpc2_pcxdp_grant_pa
  wire :p4_even_arbpc2_pcxdp_q0_hold_pa_l
  wire :p4_even_arbpc2_pcxdp_qsel0_pa
  wire :p4_even_arbpc2_pcxdp_qsel1_pa_l
  wire :p4_even_arbpc2_pcxdp_shift_px
  wire :p4_even_arbpc0_pcxdp_grant_bufp3_pa_l
  wire :p4_even_arbpc0_pcxdp_q0_hold_bufp3_pa
  wire :p4_even_arbpc0_pcxdp_qsel0_bufp3_pa_l
  wire :p4_even_arbpc0_pcxdp_qsel1_bufp3_pa
  wire :p4_even_arbpc0_pcxdp_shift_bufp3_px_l
  wire :p4_even_arbpc2_pcxdp_grant_bufp3_pa_l
  wire :p4_even_arbpc2_pcxdp_q0_hold_bufp3_pa
  wire :p4_even_arbpc2_pcxdp_qsel0_bufp3_pa_l
  wire :p4_even_arbpc2_pcxdp_qsel1_bufp3_pa
  wire :p4_even_arbpc2_pcxdp_shift_bufp3_px_l
  wire :p4_odd_arbpc1_pcxdp_grant_pa
  wire :p4_odd_arbpc1_pcxdp_q0_hold_pa_l
  wire :p4_odd_arbpc1_pcxdp_qsel0_pa
  wire :p4_odd_arbpc1_pcxdp_qsel1_pa_l
  wire :p4_odd_arbpc1_pcxdp_shift_px
  wire :p4_odd_arbpc3_pcxdp_grant_pa
  wire :p4_odd_arbpc3_pcxdp_q0_hold_pa_l
  wire :p4_odd_arbpc3_pcxdp_qsel0_pa
  wire :p4_odd_arbpc3_pcxdp_qsel1_pa_l
  wire :p4_odd_arbpc3_pcxdp_shift_px
  wire :p4_odd_arbpc4_pcxdp_grant_pa
  wire :p4_odd_arbpc4_pcxdp_q0_hold_pa_l
  wire :p4_odd_arbpc4_pcxdp_qsel0_pa
  wire :p4_odd_arbpc4_pcxdp_qsel1_pa_l
  wire :p4_odd_arbpc4_pcxdp_shift_px
  wire :p4_odd_arbpc1_pcxdp_grant_bufp3_pa_l
  wire :p4_odd_arbpc1_pcxdp_q0_hold_bufp3_pa
  wire :p4_odd_arbpc1_pcxdp_qsel0_bufp3_pa_l
  wire :p4_odd_arbpc1_pcxdp_qsel1_bufp3_pa
  wire :p4_odd_arbpc1_pcxdp_shift_bufp3_px_l
  wire :p4_odd_arbpc3_pcxdp_grant_bufp3_pa_l
  wire :p4_odd_arbpc3_pcxdp_q0_hold_bufp3_pa
  wire :p4_odd_arbpc3_pcxdp_qsel0_bufp3_pa_l
  wire :p4_odd_arbpc3_pcxdp_qsel1_bufp3_pa
  wire :p4_odd_arbpc3_pcxdp_shift_bufp3_px_l
  wire :p4_odd_arbpc4_pcxdp_grant_bufp3_pa_l
  wire :p4_odd_arbpc4_pcxdp_q0_hold_bufp3_pa
  wire :p4_odd_arbpc4_pcxdp_qsel0_bufp3_pa_l
  wire :p4_odd_arbpc4_pcxdp_qsel1_bufp3_pa
  wire :p4_odd_arbpc4_pcxdp_shift_bufp3_px_l
  wire :buf0_1_pcx_scache_data_px, width: 124
  wire :buf1_1_pcx_scache_data_px, width: 124
  wire :buf2_1_pcx_scache_data_px, width: 124
  wire :buf3_1_pcx_scache_data_px, width: 124
  wire :buf0_2_pcx_scache_data_px, width: 124
  wire :buf1_2_pcx_scache_data_px, width: 124
  wire :buf2_2_pcx_scache_data_px, width: 124
  wire :buf2_2_pcx_scache_data_rdy_arb_px
  wire :buf3_2_pcx_scache_data_px, width: 124
  wire :buf3_2_pcx_scache_data_rdy_arb_px
  wire :buf0_3_pcx_scache_data_px, width: 124
  wire :buf1_3_pcx_scache_data_px, width: 124
  wire :buf2_3_pcx_scache_data_px, width: 124
  wire :buf3_3_pcx_scache_data_px, width: 124
  wire :buf0_4_pcx_scache_data_px, width: 124
  wire :buf1_4_pcx_scache_data_px, width: 124
  wire :buf2_4_pcx_scache_data_px, width: 124
  wire :buf3_4_pcx_scache_data_px, width: 124
  wire :pcx_scache0_dat_px2_pcx_data_px2, width: 124
  wire :pcx_scache0_dat_px2_pcx_data_rdy_px
  wire :pcx_scache0_dat_px2_pcx_stall_pq
  wire :pcx_scache1_dat_px2_pcx_data_px2, width: 124
  wire :pcx_scache1_dat_px2_pcx_data_rdy_px
  wire :pcx_scache1_dat_px2_pcx_stall_pq
  wire :pcx_scache2_dat_px2_pcx_data_px2, width: 124
  wire :pcx_scache2_dat_px2_pcx_data_rdy_px
  wire :pcx_scache2_dat_px2_pcx_stall_pq
  wire :pcx_scache3_dat_px2_pcx_data_px2, width: 124
  wire :pcx_scache3_dat_px2_pcx_data_rdy_px
  wire :pcx_scache3_dat_px2_pcx_stall_pq
  wire :buffpio_pcx_fpio_data_px, width: 124
  wire :pcx_fpiodata_px2_pcx_data_px2, width: 124
  wire :pcx_fpiodata_px2_pcx_stall_pq
  wire :buffpio_inff_pcx_fpio_data_px, width: 124
  wire :bufio_outff_spc_pcx_data_buf_pa, width: 124
  wire :pcx_iodata_px2_pcx_data_px2, width: 124
  wire :bufio_inff_spc_pcx_data_buf_pa, width: 124
  wire :pcx_databuf_pa1_spc_pcx_data_buf_pa, width: 124
  wire :pcx_databuf_pa1_spc_pcx_data_rdy
  wire :pcx_databuf_pa3_spc_pcx_data_buf_pa, width: 124
  wire :pcx_databuf_pa3_spc_pcx_data_rdy
  wire :pcx_databuf_pa5_spc_pcx_data_buf_pa, width: 124
  wire :pcx_databuf_pa5_spc_pcx_data_rdy
  wire :pcx_databuf_pa7_spc_pcx_data_buf_pa, width: 124
  wire :pcx_databuf_pa7_spc_pcx_data_rdy
  wire :pcx_databuf_pa0_spc_pcx_data_buf_pa, width: 124
  wire :pcx_databuf_pa0_spc_pcx_data_rdy
  wire :pcx_databuf_pa2_spc_pcx_data_buf_pa, width: 124
  wire :pcx_databuf_pa2_spc_pcx_data_rdy
  wire :pcx_databuf_pa4_spc_pcx_data_buf_pa, width: 124
  wire :pcx_databuf_pa4_spc_pcx_data_rdy
  wire :pcx_databuf_pa6_spc_pcx_data_buf_pa, width: 124
  wire :pcx_databuf_pa6_spc_pcx_data_rdy

  instance :pm3, PcxBufPm
  port [:pm3, :pcx_spc_grant_bufpm_pa] => :pm3_pcx_spc_grant_bufpm_pa
  port :pcx_spc3_grant_pa => [:pm3, :pcx_spc_grant_pa]
  port :pm3_pcx_stall_pq => [:pm3, :pcx_stall_pq]

  instance :pm4, PcxBufPm
  port [:pm4, :pcx_spc_grant_bufpm_pa] => :pm4_pcx_spc_grant_bufpm_pa
  port [:pm4, :pcx_stall_bufpm_pq] => :io_pcx_stall_bufp3_pq
  port :pcx_spc4_grant_pa => [:pm4, :pcx_spc_grant_pa]
  port :io_pcx_stall_buf1_pq => [:pm4, :pcx_stall_pq]

  instance :pm3_even, PcxBufPmEven
  port [:pm3_even, :arbpc0_pcxdp_grant_pa] => :pm3_even_arbpc0_pcxdp_grant_pa
  port [:pm3_even, :arbpc0_pcxdp_q0_hold_pa_l] => :pm3_even_arbpc0_pcxdp_q0_hold_pa_l
  port [:pm3_even, :arbpc0_pcxdp_qsel0_pa] => :pm3_even_arbpc0_pcxdp_qsel0_pa
  port [:pm3_even, :arbpc0_pcxdp_qsel1_pa_l] => :pm3_even_arbpc0_pcxdp_qsel1_pa_l
  port [:pm3_even, :arbpc0_pcxdp_shift_px] => :pm3_even_arbpc0_pcxdp_shift_px
  port [:pm3_even, :arbpc2_pcxdp_grant_pa] => :pm3_even_arbpc2_pcxdp_grant_pa
  port [:pm3_even, :arbpc2_pcxdp_q0_hold_pa_l] => :pm3_even_arbpc2_pcxdp_q0_hold_pa_l
  port [:pm3_even, :arbpc2_pcxdp_qsel0_pa] => :pm3_even_arbpc2_pcxdp_qsel0_pa
  port [:pm3_even, :arbpc2_pcxdp_qsel1_pa_l] => :pm3_even_arbpc2_pcxdp_qsel1_pa_l
  port [:pm3_even, :arbpc2_pcxdp_shift_px] => :pm3_even_arbpc2_pcxdp_shift_px
  port :pm3_even_arbpc0_pcxdp_grant_arbbf_pa => [:pm3_even, :arbpc0_pcxdp_grant_arbbf_pa]
  port :pm3_even_arbpc0_pcxdp_q0_hold_arbbf_pa_l => [:pm3_even, :arbpc0_pcxdp_q0_hold_arbbf_pa_l]
  port :pm3_even_arbpc0_pcxdp_qsel0_arbbf_pa => [:pm3_even, :arbpc0_pcxdp_qsel0_arbbf_pa]
  port :pm3_even_arbpc0_pcxdp_qsel1_arbbf_pa_l => [:pm3_even, :arbpc0_pcxdp_qsel1_arbbf_pa_l]
  port :pm3_even_arbpc0_pcxdp_shift_arbbf_px => [:pm3_even, :arbpc0_pcxdp_shift_arbbf_px]
  port :pm3_even_arbpc2_pcxdp_grant_arbbf_pa => [:pm3_even, :arbpc2_pcxdp_grant_arbbf_pa]
  port :pm3_even_arbpc2_pcxdp_q0_hold_arbbf_pa_l => [:pm3_even, :arbpc2_pcxdp_q0_hold_arbbf_pa_l]
  port :pm3_even_arbpc2_pcxdp_qsel0_arbbf_pa => [:pm3_even, :arbpc2_pcxdp_qsel0_arbbf_pa]
  port :pm3_even_arbpc2_pcxdp_qsel1_arbbf_pa_l => [:pm3_even, :arbpc2_pcxdp_qsel1_arbbf_pa_l]
  port :pm3_even_arbpc2_pcxdp_shift_arbbf_px => [:pm3_even, :arbpc2_pcxdp_shift_arbbf_px]

  instance :pm4_even, PcxBufPmEven
  port [:pm4_even, :arbpc0_pcxdp_grant_pa] => :pm4_even_arbpc0_pcxdp_grant_pa
  port [:pm4_even, :arbpc0_pcxdp_q0_hold_pa_l] => :pm4_even_arbpc0_pcxdp_q0_hold_pa_l
  port [:pm4_even, :arbpc0_pcxdp_qsel0_pa] => :pm4_even_arbpc0_pcxdp_qsel0_pa
  port [:pm4_even, :arbpc0_pcxdp_qsel1_pa_l] => :pm4_even_arbpc0_pcxdp_qsel1_pa_l
  port [:pm4_even, :arbpc0_pcxdp_shift_px] => :pm4_even_arbpc0_pcxdp_shift_px
  port [:pm4_even, :arbpc2_pcxdp_grant_pa] => :pm4_even_arbpc2_pcxdp_grant_pa
  port [:pm4_even, :arbpc2_pcxdp_q0_hold_pa_l] => :pm4_even_arbpc2_pcxdp_q0_hold_pa_l
  port [:pm4_even, :arbpc2_pcxdp_qsel0_pa] => :pm4_even_arbpc2_pcxdp_qsel0_pa
  port [:pm4_even, :arbpc2_pcxdp_qsel1_pa_l] => :pm4_even_arbpc2_pcxdp_qsel1_pa_l
  port [:pm4_even, :arbpc2_pcxdp_shift_px] => :pm4_even_arbpc2_pcxdp_shift_px
  port :pm4_even_arbpc0_pcxdp_grant_arbbf_pa => [:pm4_even, :arbpc0_pcxdp_grant_arbbf_pa]
  port :pm4_even_arbpc0_pcxdp_q0_hold_arbbf_pa_l => [:pm4_even, :arbpc0_pcxdp_q0_hold_arbbf_pa_l]
  port :pm4_even_arbpc0_pcxdp_qsel0_arbbf_pa => [:pm4_even, :arbpc0_pcxdp_qsel0_arbbf_pa]
  port :pm4_even_arbpc0_pcxdp_qsel1_arbbf_pa_l => [:pm4_even, :arbpc0_pcxdp_qsel1_arbbf_pa_l]
  port :pm4_even_arbpc0_pcxdp_shift_arbbf_px => [:pm4_even, :arbpc0_pcxdp_shift_arbbf_px]
  port :pm4_even_arbpc2_pcxdp_grant_arbbf_pa => [:pm4_even, :arbpc2_pcxdp_grant_arbbf_pa]
  port :pm4_even_arbpc2_pcxdp_q0_hold_arbbf_pa_l => [:pm4_even, :arbpc2_pcxdp_q0_hold_arbbf_pa_l]
  port :pm4_even_arbpc2_pcxdp_qsel0_arbbf_pa => [:pm4_even, :arbpc2_pcxdp_qsel0_arbbf_pa]
  port :pm4_even_arbpc2_pcxdp_qsel1_arbbf_pa_l => [:pm4_even, :arbpc2_pcxdp_qsel1_arbbf_pa_l]
  port :pm4_even_arbpc2_pcxdp_shift_arbbf_px => [:pm4_even, :arbpc2_pcxdp_shift_arbbf_px]

  instance :pm3_odd, PcxBufPmOdd
  port [:pm3_odd, :arbpc1_pcxdp_grant_pa] => :pm3_odd_arbpc1_pcxdp_grant_pa
  port [:pm3_odd, :arbpc1_pcxdp_q0_hold_pa_l] => :pm3_odd_arbpc1_pcxdp_q0_hold_pa_l
  port [:pm3_odd, :arbpc1_pcxdp_qsel0_pa] => :pm3_odd_arbpc1_pcxdp_qsel0_pa
  port [:pm3_odd, :arbpc1_pcxdp_qsel1_pa_l] => :pm3_odd_arbpc1_pcxdp_qsel1_pa_l
  port [:pm3_odd, :arbpc1_pcxdp_shift_px] => :pm3_odd_arbpc1_pcxdp_shift_px
  port [:pm3_odd, :arbpc3_pcxdp_grant_pa] => :pm3_odd_arbpc3_pcxdp_grant_pa
  port [:pm3_odd, :arbpc3_pcxdp_q0_hold_pa_l] => :pm3_odd_arbpc3_pcxdp_q0_hold_pa_l
  port [:pm3_odd, :arbpc3_pcxdp_qsel0_pa] => :pm3_odd_arbpc3_pcxdp_qsel0_pa
  port [:pm3_odd, :arbpc3_pcxdp_qsel1_pa_l] => :pm3_odd_arbpc3_pcxdp_qsel1_pa_l
  port [:pm3_odd, :arbpc3_pcxdp_shift_px] => :pm3_odd_arbpc3_pcxdp_shift_px
  port [:pm3_odd, :arbpc4_pcxdp_grant_pa] => :pm3_odd_arbpc4_pcxdp_grant_pa
  port [:pm3_odd, :arbpc4_pcxdp_q0_hold_pa_l] => :pm3_odd_arbpc4_pcxdp_q0_hold_pa_l
  port [:pm3_odd, :arbpc4_pcxdp_qsel0_pa] => :pm3_odd_arbpc4_pcxdp_qsel0_pa
  port [:pm3_odd, :arbpc4_pcxdp_qsel1_pa_l] => :pm3_odd_arbpc4_pcxdp_qsel1_pa_l
  port [:pm3_odd, :arbpc4_pcxdp_shift_px] => :pm3_odd_arbpc4_pcxdp_shift_px
  port :pm3_odd_arbpc1_pcxdp_grant_arbbf_pa => [:pm3_odd, :arbpc1_pcxdp_grant_arbbf_pa]
  port :pm3_odd_arbpc1_pcxdp_q0_hold_arbbf_pa_l => [:pm3_odd, :arbpc1_pcxdp_q0_hold_arbbf_pa_l]
  port :pm3_odd_arbpc1_pcxdp_qsel0_arbbf_pa => [:pm3_odd, :arbpc1_pcxdp_qsel0_arbbf_pa]
  port :pm3_odd_arbpc1_pcxdp_qsel1_arbbf_pa_l => [:pm3_odd, :arbpc1_pcxdp_qsel1_arbbf_pa_l]
  port :pm3_odd_arbpc1_pcxdp_shift_arbbf_px => [:pm3_odd, :arbpc1_pcxdp_shift_arbbf_px]
  port :pm3_odd_arbpc3_pcxdp_grant_arbbf_pa => [:pm3_odd, :arbpc3_pcxdp_grant_arbbf_pa]
  port :pm3_odd_arbpc3_pcxdp_q0_hold_arbbf_pa_l => [:pm3_odd, :arbpc3_pcxdp_q0_hold_arbbf_pa_l]
  port :pm3_odd_arbpc3_pcxdp_qsel0_arbbf_pa => [:pm3_odd, :arbpc3_pcxdp_qsel0_arbbf_pa]
  port :pm3_odd_arbpc3_pcxdp_qsel1_arbbf_pa_l => [:pm3_odd, :arbpc3_pcxdp_qsel1_arbbf_pa_l]
  port :pm3_odd_arbpc3_pcxdp_shift_arbbf_px => [:pm3_odd, :arbpc3_pcxdp_shift_arbbf_px]
  port :pm3_odd_arbpc4_pcxdp_grant_arbbf_pa => [:pm3_odd, :arbpc4_pcxdp_grant_arbbf_pa]
  port :pm3_odd_arbpc4_pcxdp_q0_hold_arbbf_pa_l => [:pm3_odd, :arbpc4_pcxdp_q0_hold_arbbf_pa_l]
  port :pm3_odd_arbpc4_pcxdp_qsel0_arbbf_pa => [:pm3_odd, :arbpc4_pcxdp_qsel0_arbbf_pa]
  port :pm3_odd_arbpc4_pcxdp_qsel1_arbbf_pa_l => [:pm3_odd, :arbpc4_pcxdp_qsel1_arbbf_pa_l]
  port :pm3_odd_arbpc4_pcxdp_shift_arbbf_px => [:pm3_odd, :arbpc4_pcxdp_shift_arbbf_px]

  instance :pm4_odd, PcxBufPmOdd
  port [:pm4_odd, :arbpc1_pcxdp_grant_pa] => :pm4_odd_arbpc1_pcxdp_grant_pa
  port [:pm4_odd, :arbpc1_pcxdp_q0_hold_pa_l] => :pm4_odd_arbpc1_pcxdp_q0_hold_pa_l
  port [:pm4_odd, :arbpc1_pcxdp_qsel0_pa] => :pm4_odd_arbpc1_pcxdp_qsel0_pa
  port [:pm4_odd, :arbpc1_pcxdp_qsel1_pa_l] => :pm4_odd_arbpc1_pcxdp_qsel1_pa_l
  port [:pm4_odd, :arbpc1_pcxdp_shift_px] => :pm4_odd_arbpc1_pcxdp_shift_px
  port [:pm4_odd, :arbpc3_pcxdp_grant_pa] => :pm4_odd_arbpc3_pcxdp_grant_pa
  port [:pm4_odd, :arbpc3_pcxdp_q0_hold_pa_l] => :pm4_odd_arbpc3_pcxdp_q0_hold_pa_l
  port [:pm4_odd, :arbpc3_pcxdp_qsel0_pa] => :pm4_odd_arbpc3_pcxdp_qsel0_pa
  port [:pm4_odd, :arbpc3_pcxdp_qsel1_pa_l] => :pm4_odd_arbpc3_pcxdp_qsel1_pa_l
  port [:pm4_odd, :arbpc3_pcxdp_shift_px] => :pm4_odd_arbpc3_pcxdp_shift_px
  port [:pm4_odd, :arbpc4_pcxdp_grant_pa] => :pm4_odd_arbpc4_pcxdp_grant_pa
  port [:pm4_odd, :arbpc4_pcxdp_q0_hold_pa_l] => :pm4_odd_arbpc4_pcxdp_q0_hold_pa_l
  port [:pm4_odd, :arbpc4_pcxdp_qsel0_pa] => :pm4_odd_arbpc4_pcxdp_qsel0_pa
  port [:pm4_odd, :arbpc4_pcxdp_qsel1_pa_l] => :pm4_odd_arbpc4_pcxdp_qsel1_pa_l
  port [:pm4_odd, :arbpc4_pcxdp_shift_px] => :pm4_odd_arbpc4_pcxdp_shift_px
  port :pm4_odd_arbpc1_pcxdp_grant_arbbf_pa => [:pm4_odd, :arbpc1_pcxdp_grant_arbbf_pa]
  port :pm4_odd_arbpc1_pcxdp_q0_hold_arbbf_pa_l => [:pm4_odd, :arbpc1_pcxdp_q0_hold_arbbf_pa_l]
  port :pm4_odd_arbpc1_pcxdp_qsel0_arbbf_pa => [:pm4_odd, :arbpc1_pcxdp_qsel0_arbbf_pa]
  port :pm4_odd_arbpc1_pcxdp_qsel1_arbbf_pa_l => [:pm4_odd, :arbpc1_pcxdp_qsel1_arbbf_pa_l]
  port :pm4_odd_arbpc1_pcxdp_shift_arbbf_px => [:pm4_odd, :arbpc1_pcxdp_shift_arbbf_px]
  port :pm4_odd_arbpc3_pcxdp_grant_arbbf_pa => [:pm4_odd, :arbpc3_pcxdp_grant_arbbf_pa]
  port :pm4_odd_arbpc3_pcxdp_q0_hold_arbbf_pa_l => [:pm4_odd, :arbpc3_pcxdp_q0_hold_arbbf_pa_l]
  port :pm4_odd_arbpc3_pcxdp_qsel0_arbbf_pa => [:pm4_odd, :arbpc3_pcxdp_qsel0_arbbf_pa]
  port :pm4_odd_arbpc3_pcxdp_qsel1_arbbf_pa_l => [:pm4_odd, :arbpc3_pcxdp_qsel1_arbbf_pa_l]
  port :pm4_odd_arbpc3_pcxdp_shift_arbbf_px => [:pm4_odd, :arbpc3_pcxdp_shift_arbbf_px]
  port :pm4_odd_arbpc4_pcxdp_grant_arbbf_pa => [:pm4_odd, :arbpc4_pcxdp_grant_arbbf_pa]
  port :pm4_odd_arbpc4_pcxdp_q0_hold_arbbf_pa_l => [:pm4_odd, :arbpc4_pcxdp_q0_hold_arbbf_pa_l]
  port :pm4_odd_arbpc4_pcxdp_qsel0_arbbf_pa => [:pm4_odd, :arbpc4_pcxdp_qsel0_arbbf_pa]
  port :pm4_odd_arbpc4_pcxdp_qsel1_arbbf_pa_l => [:pm4_odd, :arbpc4_pcxdp_qsel1_arbbf_pa_l]
  port :pm4_odd_arbpc4_pcxdp_shift_arbbf_px => [:pm4_odd, :arbpc4_pcxdp_shift_arbbf_px]

  instance :pt0, PcxBufPt
  port [:pt0, :out0_l] => :pt0_out0_l
  port [:pt0, :out1_l] => :spc0_pcx_atom_bufpt_pq_l
  port [:pt0, :pcx_spc_grant_px] => :pt0_pcx_spc_grant_px
  port [:pt0, :so] => :pcx_buf_top_pt0_so_0
  port :spc0_pcx_req_pq => [:pt0, :in0]
  port :spc0_pcx_atom_pq => [:pt0, :in1]
  port :pcx_spc0_grant_bufp0_pa => [:pt0, :pcx_spc_grant_buf_pa]
  port :rclk => [:pt0, :rclk]
  port :pt1_so_0 => [:pt0, :si]
  port :se_buf5_top => [:pt0, :se]

  instance :pt1, PcxBufPt
  port [:pt1, :out0_l] => :pt1_out0_l
  port [:pt1, :out1_l] => :spc1_pcx_atom_bufpt_pq_l
  port [:pt1, :pcx_spc_grant_px] => :pt1_pcx_spc_grant_px
  port [:pt1, :so] => :pt1_so_0
  port :spc1_pcx_req_pq => [:pt1, :in0]
  port :spc1_pcx_atom_pq => [:pt1, :in1]
  port :pcx_spc1_grant_bufpdl_pa => [:pt1, :pcx_spc_grant_buf_pa]
  port :rclk => [:pt1, :rclk]
  port :pt2_so_0 => [:pt1, :si]
  port :se_buf5_bottom => [:pt1, :se]

  instance :pt2, PcxBufPt
  port [:pt2, :out0_l] => :pt2_out0_l
  port [:pt2, :out1_l] => :spc2_pcx_atom_bufpt_pq_l
  port [:pt2, :pcx_spc_grant_px] => :pt2_pcx_spc_grant_px
  port [:pt2, :so] => :pt2_so_0
  port :spc2_pcx_req_pq => [:pt2, :in0]
  port :spc2_pcx_atom_pq => [:pt2, :in1]
  port :pcx_spc2_grant_bufpdl_pa => [:pt2, :pcx_spc_grant_buf_pa]
  port :rclk => [:pt2, :rclk]
  port :pt4_so_0 => [:pt2, :si]
  port :se_buf3_top => [:pt2, :se]

  instance :pt5, PcxBufPt
  port [:pt5, :out0_l] => :pt5_out0_l
  port [:pt5, :out1_l] => :spc5_pcx_atom_bufpt_pq_l
  port [:pt5, :pcx_spc_grant_px] => :pt5_pcx_spc_grant_px
  port [:pt5, :so] => :pt5_so_0
  port :spc5_pcx_req_pq => [:pt5, :in0]
  port :spc5_pcx_atom_pq => [:pt5, :in1]
  port :pcx_spc5_grant_bufpdr_pa => [:pt5, :pcx_spc_grant_buf_pa]
  port :rclk => [:pt5, :rclk]
  port :pt3_so_0 => [:pt5, :si]
  port :se_buf3_bottom => [:pt5, :se]

  instance :pt6, PcxBufPt
  port [:pt6, :out0_l] => :pt6_out0_l
  port [:pt6, :out1_l] => :spc6_pcx_atom_bufpt_pq_l
  port [:pt6, :pcx_spc_grant_px] => :pt6_pcx_spc_grant_px
  port [:pt6, :so] => :pt6_so_0
  port :spc6_pcx_req_pq => [:pt6, :in0]
  port :spc6_pcx_atom_pq => [:pt6, :in1]
  port :pcx_spc6_grant_bufpdr_pa => [:pt6, :pcx_spc_grant_buf_pa]
  port :rclk => [:pt6, :rclk]
  port :pt7_so_0 => [:pt6, :si]
  port :se_buf1_top => [:pt6, :se]

  instance :pt7, PcxBufPt
  port [:pt7, :out0_l] => :pt7_out0_l
  port [:pt7, :out1_l] => :spc7_pcx_atom_bufpt_pq_l
  port [:pt7, :pcx_spc_grant_px] => :pt7_pcx_spc_grant_px
  port [:pt7, :so] => :pt7_so_0
  port :spc7_pcx_req_pq => [:pt7, :in0]
  port :spc7_pcx_atom_pq => [:pt7, :in1]
  port :pcx_spc7_grant_bufp4_pa => [:pt7, :pcx_spc_grant_buf_pa]
  port :rclk => [:pt7, :rclk]
  port :pt5_so_0 => [:pt7, :si]
  port :se_buf1_bottom => [:pt7, :se]

  instance :pt3, PcxBufPt1
  port [:pt3, :out0] => :pt3_out0
  port [:pt3, :out1] => :spc3_pcx_atom_bufpt1_pq
  port [:pt3, :pcx_spc_grant_px] => :pt3_pcx_spc_grant_px
  port [:pt3, :so] => :pt3_so_0
  port :spc3_pcx_req_pq => [:pt3, :in0]
  port :spc3_pcx_atom_pq => [:pt3, :in1]
  port :pcx_spc3_grant_bufpm_pa => [:pt3, :pcx_spc_grant_buf_pa]
  port :rclk => [:pt3, :rclk]
  port :si_0 => [:pt3, :si]
  port :se_buf3_bottom => [:pt3, :se]

  instance :pt4, PcxBufPt1
  port [:pt4, :out0] => :pt4_out0
  port [:pt4, :out1] => :spc4_pcx_atom_bufpt1_pq
  port [:pt4, :pcx_spc_grant_px] => :pt4_pcx_spc_grant_px
  port [:pt4, :so] => :pt4_so_0
  port :spc4_pcx_req_pq => [:pt4, :in0]
  port :spc4_pcx_atom_pq => [:pt4, :in1]
  port :pcx_spc4_grant_bufpm_pa => [:pt4, :pcx_spc_grant_buf_pa]
  port :rclk => [:pt4, :rclk]
  port :pt6_so_0 => [:pt4, :si]
  port :se_buf3_top => [:pt4, :se]

  instance :p0, PcxBufP0
  port [:p0, :pcx_spc0_grant_bufp0_pa] => :p0_pcx_spc0_grant_bufp0_pa
  port [:p0, :spc0_pcx_req_bufp0_pq] => :p0_spc0_pcx_req_bufp0_pq
  port [:p0, :spc0_pcx_atom_bufp0_pq] => :spc0_pcx_atom_bufp0_pq
  port [:p0, :spc1_pcx_req_bufp0_pq] => :p0_spc1_pcx_req_bufp0_pq
  port [:p0, :spc1_pcx_atom_bufp0_pq] => :spc1_pcx_atom_bufp0_pq
  port :spc0_pcx_req_bufpt_pq_l => [:p0, :spc0_pcx_req_bufpt_pq_l]
  port :spc0_pcx_atom_bufpt_pq_l => [:p0, :spc0_pcx_atom_bufpt_pq_l]
  port :spc1_pcx_req_bufpt_pq_l => [:p0, :spc1_pcx_req_bufpt_pq_l]
  port :spc1_pcx_atom_bufpt_pq_l => [:p0, :spc1_pcx_atom_bufpt_pq_l]
  port :pcx_spc0_grant_bufp1_pa_l => [:p0, :pcx_spc0_grant_bufp1_pa_l]

  instance :p0_even, PcxBufP0Even
  port [:p0_even, :arbpc0_pcxdp_grant_pa] => :p0_even_arbpc0_pcxdp_grant_pa
  port [:p0_even, :arbpc0_pcxdp_q0_hold_pa_l] => :p0_even_arbpc0_pcxdp_q0_hold_pa_l
  port [:p0_even, :arbpc0_pcxdp_qsel0_pa] => :p0_even_arbpc0_pcxdp_qsel0_pa
  port [:p0_even, :arbpc0_pcxdp_qsel1_pa_l] => :p0_even_arbpc0_pcxdp_qsel1_pa_l
  port [:p0_even, :arbpc0_pcxdp_shift_px] => :p0_even_arbpc0_pcxdp_shift_px
  port [:p0_even, :arbpc2_pcxdp_grant_pa] => :p0_even_arbpc2_pcxdp_grant_pa
  port [:p0_even, :arbpc2_pcxdp_q0_hold_pa_l] => :p0_even_arbpc2_pcxdp_q0_hold_pa_l
  port [:p0_even, :arbpc2_pcxdp_qsel0_pa] => :p0_even_arbpc2_pcxdp_qsel0_pa
  port [:p0_even, :arbpc2_pcxdp_qsel1_pa_l] => :p0_even_arbpc2_pcxdp_qsel1_pa_l
  port [:p0_even, :arbpc2_pcxdp_shift_px] => :p0_even_arbpc2_pcxdp_shift_px
  port [:p0_even, :scache0_pcx_stall_bufp0even_pq] => :scache0_pcx_stall_bufp0even_pq
  port :p0_even_arbpc0_pcxdp_grant_bufp1_pa_l => [:p0_even, :arbpc0_pcxdp_grant_bufp1_pa_l]
  port :p0_even_arbpc0_pcxdp_q0_hold_bufp1_pa => [:p0_even, :arbpc0_pcxdp_q0_hold_bufp1_pa]
  port :p0_even_arbpc0_pcxdp_qsel0_bufp1_pa_l => [:p0_even, :arbpc0_pcxdp_qsel0_bufp1_pa_l]
  port :p0_even_arbpc0_pcxdp_qsel1_bufp1_pa => [:p0_even, :arbpc0_pcxdp_qsel1_bufp1_pa]
  port :p0_even_arbpc0_pcxdp_shift_bufp1_px_l => [:p0_even, :arbpc0_pcxdp_shift_bufp1_px_l]
  port :p0_even_arbpc2_pcxdp_grant_bufp1_pa_l => [:p0_even, :arbpc2_pcxdp_grant_bufp1_pa_l]
  port :p0_even_arbpc2_pcxdp_q0_hold_bufp1_pa => [:p0_even, :arbpc2_pcxdp_q0_hold_bufp1_pa]
  port :p0_even_arbpc2_pcxdp_qsel0_bufp1_pa_l => [:p0_even, :arbpc2_pcxdp_qsel0_bufp1_pa_l]
  port :p0_even_arbpc2_pcxdp_qsel1_bufp1_pa => [:p0_even, :arbpc2_pcxdp_qsel1_bufp1_pa]
  port :p0_even_arbpc2_pcxdp_shift_bufp1_px_l => [:p0_even, :arbpc2_pcxdp_shift_bufp1_px_l]
  port :scache0_pcx_stall_pq => [:p0_even, :scache0_pcx_stall_pq]

  instance :p0_odd, PcxBufP0Odd
  port [:p0_odd, :arbpc1_pcxdp_grant_pa] => :p0_odd_arbpc1_pcxdp_grant_pa
  port [:p0_odd, :arbpc1_pcxdp_q0_hold_pa_l] => :p0_odd_arbpc1_pcxdp_q0_hold_pa_l
  port [:p0_odd, :arbpc1_pcxdp_qsel0_pa] => :p0_odd_arbpc1_pcxdp_qsel0_pa
  port [:p0_odd, :arbpc1_pcxdp_qsel1_pa_l] => :p0_odd_arbpc1_pcxdp_qsel1_pa_l
  port [:p0_odd, :arbpc1_pcxdp_shift_px] => :p0_odd_arbpc1_pcxdp_shift_px
  port [:p0_odd, :arbpc3_pcxdp_grant_pa] => :p0_odd_arbpc3_pcxdp_grant_pa
  port [:p0_odd, :arbpc3_pcxdp_q0_hold_pa_l] => :p0_odd_arbpc3_pcxdp_q0_hold_pa_l
  port [:p0_odd, :arbpc3_pcxdp_qsel0_pa] => :p0_odd_arbpc3_pcxdp_qsel0_pa
  port [:p0_odd, :arbpc3_pcxdp_qsel1_pa_l] => :p0_odd_arbpc3_pcxdp_qsel1_pa_l
  port [:p0_odd, :arbpc3_pcxdp_shift_px] => :p0_odd_arbpc3_pcxdp_shift_px
  port [:p0_odd, :arbpc4_pcxdp_grant_pa] => :p0_odd_arbpc4_pcxdp_grant_pa
  port [:p0_odd, :arbpc4_pcxdp_q0_hold_pa_l] => :p0_odd_arbpc4_pcxdp_q0_hold_pa_l
  port [:p0_odd, :arbpc4_pcxdp_qsel0_pa] => :p0_odd_arbpc4_pcxdp_qsel0_pa
  port [:p0_odd, :arbpc4_pcxdp_qsel1_pa_l] => :p0_odd_arbpc4_pcxdp_qsel1_pa_l
  port [:p0_odd, :arbpc4_pcxdp_shift_px] => :p0_odd_arbpc4_pcxdp_shift_px
  port [:p0_odd, :sctag1_pcx_stall_bufp0odd_pq] => :sctag1_pcx_stall_bufp0odd_pq
  port :p0_odd_arbpc1_pcxdp_grant_bufp1_pa_l => [:p0_odd, :arbpc1_pcxdp_grant_bufp1_pa_l]
  port :p0_odd_arbpc1_pcxdp_q0_hold_bufp1_pa => [:p0_odd, :arbpc1_pcxdp_q0_hold_bufp1_pa]
  port :p0_odd_arbpc1_pcxdp_qsel0_bufp1_pa_l => [:p0_odd, :arbpc1_pcxdp_qsel0_bufp1_pa_l]
  port :p0_odd_arbpc1_pcxdp_qsel1_bufp1_pa => [:p0_odd, :arbpc1_pcxdp_qsel1_bufp1_pa]
  port :p0_odd_arbpc1_pcxdp_shift_bufp1_px_l => [:p0_odd, :arbpc1_pcxdp_shift_bufp1_px_l]
  port :p0_odd_arbpc3_pcxdp_grant_bufp1_pa_l => [:p0_odd, :arbpc3_pcxdp_grant_bufp1_pa_l]
  port :p0_odd_arbpc3_pcxdp_q0_hold_bufp1_pa => [:p0_odd, :arbpc3_pcxdp_q0_hold_bufp1_pa]
  port :p0_odd_arbpc3_pcxdp_qsel0_bufp1_pa_l => [:p0_odd, :arbpc3_pcxdp_qsel0_bufp1_pa_l]
  port :p0_odd_arbpc3_pcxdp_qsel1_bufp1_pa => [:p0_odd, :arbpc3_pcxdp_qsel1_bufp1_pa]
  port :p0_odd_arbpc3_pcxdp_shift_bufp1_px_l => [:p0_odd, :arbpc3_pcxdp_shift_bufp1_px_l]
  port :p0_odd_arbpc4_pcxdp_grant_bufp1_pa_l => [:p0_odd, :arbpc4_pcxdp_grant_bufp1_pa_l]
  port :p0_odd_arbpc4_pcxdp_q0_hold_bufp1_pa => [:p0_odd, :arbpc4_pcxdp_q0_hold_bufp1_pa]
  port :p0_odd_arbpc4_pcxdp_qsel0_bufp1_pa_l => [:p0_odd, :arbpc4_pcxdp_qsel0_bufp1_pa_l]
  port :p0_odd_arbpc4_pcxdp_qsel1_bufp1_pa => [:p0_odd, :arbpc4_pcxdp_qsel1_bufp1_pa]
  port :p0_odd_arbpc4_pcxdp_shift_bufp1_px_l => [:p0_odd, :arbpc4_pcxdp_shift_bufp1_px_l]
  port :sctag1_pcx_stall_pq => [:p0_odd, :sctag1_pcx_stall_pq]

  instance :p1, PcxBufP1
  port [:p1, :scache0_pcx_stall_bufp1_pq] => :scache0_pcx_stall_bufp1_pq
  port [:p1, :spc0_pcx_req_bufp1_pq] => :p1_spc0_pcx_req_bufp1_pq
  port [:p1, :spc0_pcx_atom_bufp1_pq] => :spc0_pcx_atom_bufp1_pq
  port [:p1, :spc1_pcx_req_bufp1_pq] => :p1_spc1_pcx_req_bufp1_pq
  port [:p1, :spc1_pcx_atom_bufp1_pq] => :spc1_pcx_atom_bufp1_pq
  port [:p1, :spc2_pcx_req_bufp1_pq] => :p1_spc2_pcx_req_bufp1_pq
  port [:p1, :spc2_pcx_atom_bufp1_pq] => :spc2_pcx_atom_bufp1_pq
  port [:p1, :spc3_pcx_req_bufp1_pq] => :p1_spc3_pcx_req_bufp1_pq
  port [:p1, :spc3_pcx_atom_bufp1_pq] => :spc3_pcx_atom_bufp1_pq
  port [:p1, :spc4_pcx_req_bufp1_pq] => :p1_spc4_pcx_req_bufp1_pq
  port [:p1, :spc4_pcx_atom_bufp1_pq] => :spc4_pcx_atom_bufp1_pq
  port [:p1, :pcx_spc0_grant_bufp1_pa_l] => :p1_pcx_spc0_grant_bufp1_pa_l
  port [:p1, :pcx_spc1_grant_bufp1_pa_l] => :p1_pcx_spc1_grant_bufp1_pa_l
  port [:p1, :pcx_spc2_grant_bufp1_pa_l] => :p1_pcx_spc2_grant_bufp1_pa_l
  port [:p1, :arbpc0_pcxdp_grant_bufp1_pa_l] => :p1_arbpc0_pcxdp_grant_bufp1_pa_l
  port [:p1, :arbpc0_pcxdp_q0_hold_bufp1_pa] => :p1_arbpc0_pcxdp_q0_hold_bufp1_pa
  port [:p1, :arbpc0_pcxdp_qsel0_bufp1_pa_l] => :p1_arbpc0_pcxdp_qsel0_bufp1_pa_l
  port [:p1, :arbpc0_pcxdp_qsel1_bufp1_pa] => :p1_arbpc0_pcxdp_qsel1_bufp1_pa
  port [:p1, :arbpc0_pcxdp_shift_bufp1_px_l] => :p1_arbpc0_pcxdp_shift_bufp1_px_l
  port [:p1, :arbpc1_pcxdp_grant_bufp1_pa_l] => :p1_arbpc1_pcxdp_grant_bufp1_pa_l
  port [:p1, :arbpc1_pcxdp_q0_hold_bufp1_pa] => :p1_arbpc1_pcxdp_q0_hold_bufp1_pa
  port [:p1, :arbpc1_pcxdp_qsel0_bufp1_pa_l] => :p1_arbpc1_pcxdp_qsel0_bufp1_pa_l
  port [:p1, :arbpc1_pcxdp_qsel1_bufp1_pa] => :p1_arbpc1_pcxdp_qsel1_bufp1_pa
  port [:p1, :arbpc1_pcxdp_shift_bufp1_px_l] => :p1_arbpc1_pcxdp_shift_bufp1_px_l
  port [:p1, :arbpc2_pcxdp_grant_bufp1_pa_l] => :p1_arbpc2_pcxdp_grant_bufp1_pa_l
  port [:p1, :arbpc2_pcxdp_q0_hold_bufp1_pa] => :p1_arbpc2_pcxdp_q0_hold_bufp1_pa
  port [:p1, :arbpc2_pcxdp_qsel0_bufp1_pa_l] => :p1_arbpc2_pcxdp_qsel0_bufp1_pa_l
  port [:p1, :arbpc2_pcxdp_qsel1_bufp1_pa] => :p1_arbpc2_pcxdp_qsel1_bufp1_pa
  port [:p1, :arbpc2_pcxdp_shift_bufp1_px_l] => :p1_arbpc2_pcxdp_shift_bufp1_px_l
  port [:p1, :arbpc3_pcxdp_grant_bufp1_pa_l] => :p1_arbpc3_pcxdp_grant_bufp1_pa_l
  port [:p1, :arbpc3_pcxdp_q0_hold_bufp1_pa] => :p1_arbpc3_pcxdp_q0_hold_bufp1_pa
  port [:p1, :arbpc3_pcxdp_qsel0_bufp1_pa_l] => :p1_arbpc3_pcxdp_qsel0_bufp1_pa_l
  port [:p1, :arbpc3_pcxdp_qsel1_bufp1_pa] => :p1_arbpc3_pcxdp_qsel1_bufp1_pa
  port [:p1, :arbpc3_pcxdp_shift_bufp1_px_l] => :p1_arbpc3_pcxdp_shift_bufp1_px_l
  port [:p1, :arbpc4_pcxdp_grant_bufp1_pa_l] => :p1_arbpc4_pcxdp_grant_bufp1_pa_l
  port [:p1, :arbpc4_pcxdp_q0_hold_bufp1_pa] => :p1_arbpc4_pcxdp_q0_hold_bufp1_pa
  port [:p1, :arbpc4_pcxdp_qsel0_bufp1_pa_l] => :p1_arbpc4_pcxdp_qsel0_bufp1_pa_l
  port [:p1, :arbpc4_pcxdp_qsel1_bufp1_pa] => :p1_arbpc4_pcxdp_qsel1_bufp1_pa
  port [:p1, :arbpc4_pcxdp_shift_bufp1_px_l] => :p1_arbpc4_pcxdp_shift_bufp1_px_l
  port [:p1, :sctag1_pcx_stall_bufp1_pq] => :sctag1_pcx_stall_bufp1_pq
  port :scache0_pcx_stall_bufp0even_pq => [:p1, :scache0_pcx_stall_bufp0even_pq]
  port :spc0_pcx_req_bufp0_pq => [:p1, :spc0_pcx_req_bufp0_pq]
  port :spc0_pcx_atom_bufp0_pq => [:p1, :spc0_pcx_atom_bufp0_pq]
  port :spc1_pcx_req_bufp0_pq => [:p1, :spc1_pcx_req_bufp0_pq]
  port :spc1_pcx_atom_bufp0_pq => [:p1, :spc1_pcx_atom_bufp0_pq]
  port :spc2_pcx_req_bufpt_pq_l => [:p1, :spc2_pcx_req_bufpt_pq_l]
  port :spc2_pcx_atom_bufpt_pq_l => [:p1, :spc2_pcx_atom_bufpt_pq_l]
  port :spc3_pcx_req_bufpt1_pq => [:p1, :spc3_pcx_req_bufpt1_pq]
  port :spc3_pcx_atom_bufpt1_pq => [:p1, :spc3_pcx_atom_bufpt1_pq]
  port :spc4_pcx_req_bufpt1_pq => [:p1, :spc4_pcx_req_bufpt1_pq]
  port :spc4_pcx_atom_bufpt1_pq => [:p1, :spc4_pcx_atom_bufpt1_pq]
  port :pcx_spc0_grant_pa => [:p1, :pcx_spc0_grant_pa]
  port :pcx_spc1_grant_pa => [:p1, :pcx_spc1_grant_pa]
  port :pcx_spc2_grant_pa => [:p1, :pcx_spc2_grant_pa]
  port :p1_arbpc0_pcxdp_grant_arbbf_pa => [:p1, :arbpc0_pcxdp_grant_arbbf_pa]
  port :p1_arbpc0_pcxdp_q0_hold_arbbf_pa_l => [:p1, :arbpc0_pcxdp_q0_hold_arbbf_pa_l]
  port :p1_arbpc0_pcxdp_qsel0_arbbf_pa => [:p1, :arbpc0_pcxdp_qsel0_arbbf_pa]
  port :p1_arbpc0_pcxdp_qsel1_arbbf_pa_l => [:p1, :arbpc0_pcxdp_qsel1_arbbf_pa_l]
  port :p1_arbpc0_pcxdp_shift_arbbf_px => [:p1, :arbpc0_pcxdp_shift_arbbf_px]
  port :p1_arbpc1_pcxdp_grant_arbbf_pa => [:p1, :arbpc1_pcxdp_grant_arbbf_pa]
  port :p1_arbpc1_pcxdp_q0_hold_arbbf_pa_l => [:p1, :arbpc1_pcxdp_q0_hold_arbbf_pa_l]
  port :p1_arbpc1_pcxdp_qsel0_arbbf_pa => [:p1, :arbpc1_pcxdp_qsel0_arbbf_pa]
  port :p1_arbpc1_pcxdp_qsel1_arbbf_pa_l => [:p1, :arbpc1_pcxdp_qsel1_arbbf_pa_l]
  port :p1_arbpc1_pcxdp_shift_arbbf_px => [:p1, :arbpc1_pcxdp_shift_arbbf_px]
  port :p1_arbpc2_pcxdp_grant_arbbf_pa => [:p1, :arbpc2_pcxdp_grant_arbbf_pa]
  port :p1_arbpc2_pcxdp_q0_hold_arbbf_pa_l => [:p1, :arbpc2_pcxdp_q0_hold_arbbf_pa_l]
  port :p1_arbpc2_pcxdp_qsel0_arbbf_pa => [:p1, :arbpc2_pcxdp_qsel0_arbbf_pa]
  port :p1_arbpc2_pcxdp_qsel1_arbbf_pa_l => [:p1, :arbpc2_pcxdp_qsel1_arbbf_pa_l]
  port :p1_arbpc2_pcxdp_shift_arbbf_px => [:p1, :arbpc2_pcxdp_shift_arbbf_px]
  port :p1_arbpc3_pcxdp_grant_arbbf_pa => [:p1, :arbpc3_pcxdp_grant_arbbf_pa]
  port :p1_arbpc3_pcxdp_q0_hold_arbbf_pa_l => [:p1, :arbpc3_pcxdp_q0_hold_arbbf_pa_l]
  port :p1_arbpc3_pcxdp_qsel0_arbbf_pa => [:p1, :arbpc3_pcxdp_qsel0_arbbf_pa]
  port :p1_arbpc3_pcxdp_qsel1_arbbf_pa_l => [:p1, :arbpc3_pcxdp_qsel1_arbbf_pa_l]
  port :p1_arbpc3_pcxdp_shift_arbbf_px => [:p1, :arbpc3_pcxdp_shift_arbbf_px]
  port :p1_arbpc4_pcxdp_grant_arbbf_pa => [:p1, :arbpc4_pcxdp_grant_arbbf_pa]
  port :p1_arbpc4_pcxdp_q0_hold_arbbf_pa_l => [:p1, :arbpc4_pcxdp_q0_hold_arbbf_pa_l]
  port :p1_arbpc4_pcxdp_qsel0_arbbf_pa => [:p1, :arbpc4_pcxdp_qsel0_arbbf_pa]
  port :p1_arbpc4_pcxdp_qsel1_arbbf_pa_l => [:p1, :arbpc4_pcxdp_qsel1_arbbf_pa_l]
  port :p1_arbpc4_pcxdp_shift_arbbf_px => [:p1, :arbpc4_pcxdp_shift_arbbf_px]
  port :sctag1_pcx_stall_bufp0odd_pq => [:p1, :sctag1_pcx_stall_bufp0odd_pq]

  instance :pdl1, PcxBufPdl
  port [:pdl1, :pcx_spc_grant_bufpdl_pa] => :pdl1_pcx_spc_grant_bufpdl_pa
  port :pcx_spc1_grant_bufp1_pa_l => [:pdl1, :pcx_spc_grant_bufp1_pa_l]

  instance :pdl2, PcxBufPdl
  port [:pdl2, :pcx_spc_grant_bufpdl_pa] => :pdl2_pcx_spc_grant_bufpdl_pa
  port :pcx_spc2_grant_bufp1_pa_l => [:pdl2, :pcx_spc_grant_bufp1_pa_l]

  instance :pdl1_even, PcxBufPdlEven
  port [:pdl1_even, :arbpc0_pcxdp_grant_pa] => :pdl1_even_arbpc0_pcxdp_grant_pa
  port [:pdl1_even, :arbpc0_pcxdp_q0_hold_pa_l] => :pdl1_even_arbpc0_pcxdp_q0_hold_pa_l
  port [:pdl1_even, :arbpc0_pcxdp_qsel0_pa] => :pdl1_even_arbpc0_pcxdp_qsel0_pa
  port [:pdl1_even, :arbpc0_pcxdp_qsel1_pa_l] => :pdl1_even_arbpc0_pcxdp_qsel1_pa_l
  port [:pdl1_even, :arbpc0_pcxdp_shift_px] => :pdl1_even_arbpc0_pcxdp_shift_px
  port [:pdl1_even, :arbpc2_pcxdp_grant_pa] => :pdl1_even_arbpc2_pcxdp_grant_pa
  port [:pdl1_even, :arbpc2_pcxdp_q0_hold_pa_l] => :pdl1_even_arbpc2_pcxdp_q0_hold_pa_l
  port [:pdl1_even, :arbpc2_pcxdp_qsel0_pa] => :pdl1_even_arbpc2_pcxdp_qsel0_pa
  port [:pdl1_even, :arbpc2_pcxdp_qsel1_pa_l] => :pdl1_even_arbpc2_pcxdp_qsel1_pa_l
  port [:pdl1_even, :arbpc2_pcxdp_shift_px] => :pdl1_even_arbpc2_pcxdp_shift_px
  port :pdl1_even_arbpc0_pcxdp_grant_bufp1_pa_l => [:pdl1_even, :arbpc0_pcxdp_grant_bufp1_pa_l]
  port :pdl1_even_arbpc0_pcxdp_q0_hold_bufp1_pa => [:pdl1_even, :arbpc0_pcxdp_q0_hold_bufp1_pa]
  port :pdl1_even_arbpc0_pcxdp_qsel0_bufp1_pa_l => [:pdl1_even, :arbpc0_pcxdp_qsel0_bufp1_pa_l]
  port :pdl1_even_arbpc0_pcxdp_qsel1_bufp1_pa => [:pdl1_even, :arbpc0_pcxdp_qsel1_bufp1_pa]
  port :pdl1_even_arbpc0_pcxdp_shift_bufp1_px_l => [:pdl1_even, :arbpc0_pcxdp_shift_bufp1_px_l]
  port :pdl1_even_arbpc2_pcxdp_grant_bufp1_pa_l => [:pdl1_even, :arbpc2_pcxdp_grant_bufp1_pa_l]
  port :pdl1_even_arbpc2_pcxdp_q0_hold_bufp1_pa => [:pdl1_even, :arbpc2_pcxdp_q0_hold_bufp1_pa]
  port :pdl1_even_arbpc2_pcxdp_qsel0_bufp1_pa_l => [:pdl1_even, :arbpc2_pcxdp_qsel0_bufp1_pa_l]
  port :pdl1_even_arbpc2_pcxdp_qsel1_bufp1_pa => [:pdl1_even, :arbpc2_pcxdp_qsel1_bufp1_pa]
  port :pdl1_even_arbpc2_pcxdp_shift_bufp1_px_l => [:pdl1_even, :arbpc2_pcxdp_shift_bufp1_px_l]

  instance :pdl2_even, PcxBufPdlEven
  port [:pdl2_even, :arbpc0_pcxdp_grant_pa] => :pdl2_even_arbpc0_pcxdp_grant_pa
  port [:pdl2_even, :arbpc0_pcxdp_q0_hold_pa_l] => :pdl2_even_arbpc0_pcxdp_q0_hold_pa_l
  port [:pdl2_even, :arbpc0_pcxdp_qsel0_pa] => :pdl2_even_arbpc0_pcxdp_qsel0_pa
  port [:pdl2_even, :arbpc0_pcxdp_qsel1_pa_l] => :pdl2_even_arbpc0_pcxdp_qsel1_pa_l
  port [:pdl2_even, :arbpc0_pcxdp_shift_px] => :pdl2_even_arbpc0_pcxdp_shift_px
  port [:pdl2_even, :arbpc2_pcxdp_grant_pa] => :pdl2_even_arbpc2_pcxdp_grant_pa
  port [:pdl2_even, :arbpc2_pcxdp_q0_hold_pa_l] => :pdl2_even_arbpc2_pcxdp_q0_hold_pa_l
  port [:pdl2_even, :arbpc2_pcxdp_qsel0_pa] => :pdl2_even_arbpc2_pcxdp_qsel0_pa
  port [:pdl2_even, :arbpc2_pcxdp_qsel1_pa_l] => :pdl2_even_arbpc2_pcxdp_qsel1_pa_l
  port [:pdl2_even, :arbpc2_pcxdp_shift_px] => :pdl2_even_arbpc2_pcxdp_shift_px
  port :pdl2_even_arbpc0_pcxdp_grant_bufp1_pa_l => [:pdl2_even, :arbpc0_pcxdp_grant_bufp1_pa_l]
  port :pdl2_even_arbpc0_pcxdp_q0_hold_bufp1_pa => [:pdl2_even, :arbpc0_pcxdp_q0_hold_bufp1_pa]
  port :pdl2_even_arbpc0_pcxdp_qsel0_bufp1_pa_l => [:pdl2_even, :arbpc0_pcxdp_qsel0_bufp1_pa_l]
  port :pdl2_even_arbpc0_pcxdp_qsel1_bufp1_pa => [:pdl2_even, :arbpc0_pcxdp_qsel1_bufp1_pa]
  port :pdl2_even_arbpc0_pcxdp_shift_bufp1_px_l => [:pdl2_even, :arbpc0_pcxdp_shift_bufp1_px_l]
  port :pdl2_even_arbpc2_pcxdp_grant_bufp1_pa_l => [:pdl2_even, :arbpc2_pcxdp_grant_bufp1_pa_l]
  port :pdl2_even_arbpc2_pcxdp_q0_hold_bufp1_pa => [:pdl2_even, :arbpc2_pcxdp_q0_hold_bufp1_pa]
  port :pdl2_even_arbpc2_pcxdp_qsel0_bufp1_pa_l => [:pdl2_even, :arbpc2_pcxdp_qsel0_bufp1_pa_l]
  port :pdl2_even_arbpc2_pcxdp_qsel1_bufp1_pa => [:pdl2_even, :arbpc2_pcxdp_qsel1_bufp1_pa]
  port :pdl2_even_arbpc2_pcxdp_shift_bufp1_px_l => [:pdl2_even, :arbpc2_pcxdp_shift_bufp1_px_l]

  instance :pdl1_odd, PcxBufPdlOdd
  port [:pdl1_odd, :arbpc1_pcxdp_grant_pa] => :pdl1_odd_arbpc1_pcxdp_grant_pa
  port [:pdl1_odd, :arbpc1_pcxdp_q0_hold_pa_l] => :pdl1_odd_arbpc1_pcxdp_q0_hold_pa_l
  port [:pdl1_odd, :arbpc1_pcxdp_qsel0_pa] => :pdl1_odd_arbpc1_pcxdp_qsel0_pa
  port [:pdl1_odd, :arbpc1_pcxdp_qsel1_pa_l] => :pdl1_odd_arbpc1_pcxdp_qsel1_pa_l
  port [:pdl1_odd, :arbpc1_pcxdp_shift_px] => :pdl1_odd_arbpc1_pcxdp_shift_px
  port [:pdl1_odd, :arbpc3_pcxdp_grant_pa] => :pdl1_odd_arbpc3_pcxdp_grant_pa
  port [:pdl1_odd, :arbpc3_pcxdp_q0_hold_pa_l] => :pdl1_odd_arbpc3_pcxdp_q0_hold_pa_l
  port [:pdl1_odd, :arbpc3_pcxdp_qsel0_pa] => :pdl1_odd_arbpc3_pcxdp_qsel0_pa
  port [:pdl1_odd, :arbpc3_pcxdp_qsel1_pa_l] => :pdl1_odd_arbpc3_pcxdp_qsel1_pa_l
  port [:pdl1_odd, :arbpc3_pcxdp_shift_px] => :pdl1_odd_arbpc3_pcxdp_shift_px
  port [:pdl1_odd, :arbpc4_pcxdp_grant_pa] => :pdl1_odd_arbpc4_pcxdp_grant_pa
  port [:pdl1_odd, :arbpc4_pcxdp_q0_hold_pa_l] => :pdl1_odd_arbpc4_pcxdp_q0_hold_pa_l
  port [:pdl1_odd, :arbpc4_pcxdp_qsel0_pa] => :pdl1_odd_arbpc4_pcxdp_qsel0_pa
  port [:pdl1_odd, :arbpc4_pcxdp_qsel1_pa_l] => :pdl1_odd_arbpc4_pcxdp_qsel1_pa_l
  port [:pdl1_odd, :arbpc4_pcxdp_shift_px] => :pdl1_odd_arbpc4_pcxdp_shift_px
  port :pdl1_odd_arbpc1_pcxdp_grant_bufp1_pa_l => [:pdl1_odd, :arbpc1_pcxdp_grant_bufp1_pa_l]
  port :pdl1_odd_arbpc1_pcxdp_q0_hold_bufp1_pa => [:pdl1_odd, :arbpc1_pcxdp_q0_hold_bufp1_pa]
  port :pdl1_odd_arbpc1_pcxdp_qsel0_bufp1_pa_l => [:pdl1_odd, :arbpc1_pcxdp_qsel0_bufp1_pa_l]
  port :pdl1_odd_arbpc1_pcxdp_qsel1_bufp1_pa => [:pdl1_odd, :arbpc1_pcxdp_qsel1_bufp1_pa]
  port :pdl1_odd_arbpc1_pcxdp_shift_bufp1_px_l => [:pdl1_odd, :arbpc1_pcxdp_shift_bufp1_px_l]
  port :pdl1_odd_arbpc3_pcxdp_grant_bufp1_pa_l => [:pdl1_odd, :arbpc3_pcxdp_grant_bufp1_pa_l]
  port :pdl1_odd_arbpc3_pcxdp_q0_hold_bufp1_pa => [:pdl1_odd, :arbpc3_pcxdp_q0_hold_bufp1_pa]
  port :pdl1_odd_arbpc3_pcxdp_qsel0_bufp1_pa_l => [:pdl1_odd, :arbpc3_pcxdp_qsel0_bufp1_pa_l]
  port :pdl1_odd_arbpc3_pcxdp_qsel1_bufp1_pa => [:pdl1_odd, :arbpc3_pcxdp_qsel1_bufp1_pa]
  port :pdl1_odd_arbpc3_pcxdp_shift_bufp1_px_l => [:pdl1_odd, :arbpc3_pcxdp_shift_bufp1_px_l]
  port :pdl1_odd_arbpc4_pcxdp_grant_bufp1_pa_l => [:pdl1_odd, :arbpc4_pcxdp_grant_bufp1_pa_l]
  port :pdl1_odd_arbpc4_pcxdp_q0_hold_bufp1_pa => [:pdl1_odd, :arbpc4_pcxdp_q0_hold_bufp1_pa]
  port :pdl1_odd_arbpc4_pcxdp_qsel0_bufp1_pa_l => [:pdl1_odd, :arbpc4_pcxdp_qsel0_bufp1_pa_l]
  port :pdl1_odd_arbpc4_pcxdp_qsel1_bufp1_pa => [:pdl1_odd, :arbpc4_pcxdp_qsel1_bufp1_pa]
  port :pdl1_odd_arbpc4_pcxdp_shift_bufp1_px_l => [:pdl1_odd, :arbpc4_pcxdp_shift_bufp1_px_l]

  instance :pdl2_odd, PcxBufPdlOdd
  port [:pdl2_odd, :arbpc1_pcxdp_grant_pa] => :pdl2_odd_arbpc1_pcxdp_grant_pa
  port [:pdl2_odd, :arbpc1_pcxdp_q0_hold_pa_l] => :pdl2_odd_arbpc1_pcxdp_q0_hold_pa_l
  port [:pdl2_odd, :arbpc1_pcxdp_qsel0_pa] => :pdl2_odd_arbpc1_pcxdp_qsel0_pa
  port [:pdl2_odd, :arbpc1_pcxdp_qsel1_pa_l] => :pdl2_odd_arbpc1_pcxdp_qsel1_pa_l
  port [:pdl2_odd, :arbpc1_pcxdp_shift_px] => :pdl2_odd_arbpc1_pcxdp_shift_px
  port [:pdl2_odd, :arbpc3_pcxdp_grant_pa] => :pdl2_odd_arbpc3_pcxdp_grant_pa
  port [:pdl2_odd, :arbpc3_pcxdp_q0_hold_pa_l] => :pdl2_odd_arbpc3_pcxdp_q0_hold_pa_l
  port [:pdl2_odd, :arbpc3_pcxdp_qsel0_pa] => :pdl2_odd_arbpc3_pcxdp_qsel0_pa
  port [:pdl2_odd, :arbpc3_pcxdp_qsel1_pa_l] => :pdl2_odd_arbpc3_pcxdp_qsel1_pa_l
  port [:pdl2_odd, :arbpc3_pcxdp_shift_px] => :pdl2_odd_arbpc3_pcxdp_shift_px
  port [:pdl2_odd, :arbpc4_pcxdp_grant_pa] => :pdl2_odd_arbpc4_pcxdp_grant_pa
  port [:pdl2_odd, :arbpc4_pcxdp_q0_hold_pa_l] => :pdl2_odd_arbpc4_pcxdp_q0_hold_pa_l
  port [:pdl2_odd, :arbpc4_pcxdp_qsel0_pa] => :pdl2_odd_arbpc4_pcxdp_qsel0_pa
  port [:pdl2_odd, :arbpc4_pcxdp_qsel1_pa_l] => :pdl2_odd_arbpc4_pcxdp_qsel1_pa_l
  port [:pdl2_odd, :arbpc4_pcxdp_shift_px] => :pdl2_odd_arbpc4_pcxdp_shift_px
  port :pdl2_odd_arbpc1_pcxdp_grant_bufp1_pa_l => [:pdl2_odd, :arbpc1_pcxdp_grant_bufp1_pa_l]
  port :pdl2_odd_arbpc1_pcxdp_q0_hold_bufp1_pa => [:pdl2_odd, :arbpc1_pcxdp_q0_hold_bufp1_pa]
  port :pdl2_odd_arbpc1_pcxdp_qsel0_bufp1_pa_l => [:pdl2_odd, :arbpc1_pcxdp_qsel0_bufp1_pa_l]
  port :pdl2_odd_arbpc1_pcxdp_qsel1_bufp1_pa => [:pdl2_odd, :arbpc1_pcxdp_qsel1_bufp1_pa]
  port :pdl2_odd_arbpc1_pcxdp_shift_bufp1_px_l => [:pdl2_odd, :arbpc1_pcxdp_shift_bufp1_px_l]
  port :pdl2_odd_arbpc3_pcxdp_grant_bufp1_pa_l => [:pdl2_odd, :arbpc3_pcxdp_grant_bufp1_pa_l]
  port :pdl2_odd_arbpc3_pcxdp_q0_hold_bufp1_pa => [:pdl2_odd, :arbpc3_pcxdp_q0_hold_bufp1_pa]
  port :pdl2_odd_arbpc3_pcxdp_qsel0_bufp1_pa_l => [:pdl2_odd, :arbpc3_pcxdp_qsel0_bufp1_pa_l]
  port :pdl2_odd_arbpc3_pcxdp_qsel1_bufp1_pa => [:pdl2_odd, :arbpc3_pcxdp_qsel1_bufp1_pa]
  port :pdl2_odd_arbpc3_pcxdp_shift_bufp1_px_l => [:pdl2_odd, :arbpc3_pcxdp_shift_bufp1_px_l]
  port :pdl2_odd_arbpc4_pcxdp_grant_bufp1_pa_l => [:pdl2_odd, :arbpc4_pcxdp_grant_bufp1_pa_l]
  port :pdl2_odd_arbpc4_pcxdp_q0_hold_bufp1_pa => [:pdl2_odd, :arbpc4_pcxdp_q0_hold_bufp1_pa]
  port :pdl2_odd_arbpc4_pcxdp_qsel0_bufp1_pa_l => [:pdl2_odd, :arbpc4_pcxdp_qsel0_bufp1_pa_l]
  port :pdl2_odd_arbpc4_pcxdp_qsel1_bufp1_pa => [:pdl2_odd, :arbpc4_pcxdp_qsel1_bufp1_pa]
  port :pdl2_odd_arbpc4_pcxdp_shift_bufp1_px_l => [:pdl2_odd, :arbpc4_pcxdp_shift_bufp1_px_l]

  instance :p3, PcxBufP3
  port [:p3, :scache3_pcx_stall_bufp3_pq] => :scache3_pcx_stall_bufp3_pq
  port [:p3, :spc7_pcx_req_bufp3_pq] => :p3_spc7_pcx_req_bufp3_pq
  port [:p3, :spc7_pcx_atom_bufp3_pq] => :spc7_pcx_atom_bufp3_pq
  port [:p3, :spc6_pcx_req_bufp3_pq] => :p3_spc6_pcx_req_bufp3_pq
  port [:p3, :spc6_pcx_atom_bufp3_pq] => :spc6_pcx_atom_bufp3_pq
  port [:p3, :spc5_pcx_req_bufp3_pq] => :p3_spc5_pcx_req_bufp3_pq
  port [:p3, :spc5_pcx_atom_bufp3_pq] => :spc5_pcx_atom_bufp3_pq
  port [:p3, :pcx_spc5_grant_bufp3_pa_l] => :p3_pcx_spc5_grant_bufp3_pa_l
  port [:p3, :pcx_spc6_grant_bufp3_pa_l] => :p3_pcx_spc6_grant_bufp3_pa_l
  port [:p3, :pcx_spc7_grant_bufp3_pa_l] => :p3_pcx_spc7_grant_bufp3_pa_l
  port [:p3, :arbpc0_pcxdp_grant_bufp3_pa_l] => :p3_arbpc0_pcxdp_grant_bufp3_pa_l
  port [:p3, :arbpc0_pcxdp_q0_hold_bufp3_pa] => :p3_arbpc0_pcxdp_q0_hold_bufp3_pa
  port [:p3, :arbpc0_pcxdp_qsel0_bufp3_pa_l] => :p3_arbpc0_pcxdp_qsel0_bufp3_pa_l
  port [:p3, :arbpc0_pcxdp_qsel1_bufp3_pa] => :p3_arbpc0_pcxdp_qsel1_bufp3_pa
  port [:p3, :arbpc0_pcxdp_shift_bufp3_px_l] => :p3_arbpc0_pcxdp_shift_bufp3_px_l
  port [:p3, :arbpc1_pcxdp_grant_bufp3_pa_l] => :p3_arbpc1_pcxdp_grant_bufp3_pa_l
  port [:p3, :arbpc1_pcxdp_q0_hold_bufp3_pa] => :p3_arbpc1_pcxdp_q0_hold_bufp3_pa
  port [:p3, :arbpc1_pcxdp_qsel0_bufp3_pa_l] => :p3_arbpc1_pcxdp_qsel0_bufp3_pa_l
  port [:p3, :arbpc1_pcxdp_qsel1_bufp3_pa] => :p3_arbpc1_pcxdp_qsel1_bufp3_pa
  port [:p3, :arbpc1_pcxdp_shift_bufp3_px_l] => :p3_arbpc1_pcxdp_shift_bufp3_px_l
  port [:p3, :arbpc2_pcxdp_grant_bufp3_pa_l] => :p3_arbpc2_pcxdp_grant_bufp3_pa_l
  port [:p3, :arbpc2_pcxdp_q0_hold_bufp3_pa] => :p3_arbpc2_pcxdp_q0_hold_bufp3_pa
  port [:p3, :arbpc2_pcxdp_qsel0_bufp3_pa_l] => :p3_arbpc2_pcxdp_qsel0_bufp3_pa_l
  port [:p3, :arbpc2_pcxdp_qsel1_bufp3_pa] => :p3_arbpc2_pcxdp_qsel1_bufp3_pa
  port [:p3, :arbpc2_pcxdp_shift_bufp3_px_l] => :p3_arbpc2_pcxdp_shift_bufp3_px_l
  port [:p3, :arbpc3_pcxdp_grant_bufp3_pa_l] => :p3_arbpc3_pcxdp_grant_bufp3_pa_l
  port [:p3, :arbpc3_pcxdp_q0_hold_bufp3_pa] => :p3_arbpc3_pcxdp_q0_hold_bufp3_pa
  port [:p3, :arbpc3_pcxdp_qsel0_bufp3_pa_l] => :p3_arbpc3_pcxdp_qsel0_bufp3_pa_l
  port [:p3, :arbpc3_pcxdp_qsel1_bufp3_pa] => :p3_arbpc3_pcxdp_qsel1_bufp3_pa
  port [:p3, :arbpc3_pcxdp_shift_bufp3_px_l] => :p3_arbpc3_pcxdp_shift_bufp3_px_l
  port [:p3, :arbpc4_pcxdp_grant_bufp3_pa_l] => :p3_arbpc4_pcxdp_grant_bufp3_pa_l
  port [:p3, :arbpc4_pcxdp_q0_hold_bufp3_pa] => :p3_arbpc4_pcxdp_q0_hold_bufp3_pa
  port [:p3, :arbpc4_pcxdp_qsel0_bufp3_pa_l] => :p3_arbpc4_pcxdp_qsel0_bufp3_pa_l
  port [:p3, :arbpc4_pcxdp_qsel1_bufp3_pa] => :p3_arbpc4_pcxdp_qsel1_bufp3_pa
  port [:p3, :arbpc4_pcxdp_shift_bufp3_px_l] => :p3_arbpc4_pcxdp_shift_bufp3_px_l
  port :scache3_pcx_stall_pq => [:p3, :scache3_pcx_stall_pq]
  port :spc7_pcx_req_bufp4_pq => [:p3, :spc7_pcx_req_bufp4_pq]
  port :spc7_pcx_atom_bufp4_pq => [:p3, :spc7_pcx_atom_bufp4_pq]
  port :spc6_pcx_req_bufp4_pq => [:p3, :spc6_pcx_req_bufp4_pq]
  port :spc6_pcx_atom_bufp4_pq => [:p3, :spc6_pcx_atom_bufp4_pq]
  port :spc5_pcx_req_bufpt_pq_l => [:p3, :spc5_pcx_req_bufpt_pq_l]
  port :spc5_pcx_atom_bufpt_pq_l => [:p3, :spc5_pcx_atom_bufpt_pq_l]
  port :pcx_spc5_grant_pa => [:p3, :pcx_spc5_grant_pa]
  port :pcx_spc6_grant_pa => [:p3, :pcx_spc6_grant_pa]
  port :pcx_spc7_grant_pa => [:p3, :pcx_spc7_grant_pa]
  port :p3_arbpc0_pcxdp_grant_arbbf_pa => [:p3, :arbpc0_pcxdp_grant_arbbf_pa]
  port :p3_arbpc0_pcxdp_q0_hold_arbbf_pa_l => [:p3, :arbpc0_pcxdp_q0_hold_arbbf_pa_l]
  port :p3_arbpc0_pcxdp_qsel0_arbbf_pa => [:p3, :arbpc0_pcxdp_qsel0_arbbf_pa]
  port :p3_arbpc0_pcxdp_qsel1_arbbf_pa_l => [:p3, :arbpc0_pcxdp_qsel1_arbbf_pa_l]
  port :p3_arbpc0_pcxdp_shift_arbbf_px => [:p3, :arbpc0_pcxdp_shift_arbbf_px]
  port :p3_arbpc1_pcxdp_grant_arbbf_pa => [:p3, :arbpc1_pcxdp_grant_arbbf_pa]
  port :p3_arbpc1_pcxdp_q0_hold_arbbf_pa_l => [:p3, :arbpc1_pcxdp_q0_hold_arbbf_pa_l]
  port :p3_arbpc1_pcxdp_qsel0_arbbf_pa => [:p3, :arbpc1_pcxdp_qsel0_arbbf_pa]
  port :p3_arbpc1_pcxdp_qsel1_arbbf_pa_l => [:p3, :arbpc1_pcxdp_qsel1_arbbf_pa_l]
  port :p3_arbpc1_pcxdp_shift_arbbf_px => [:p3, :arbpc1_pcxdp_shift_arbbf_px]
  port :p3_arbpc2_pcxdp_grant_arbbf_pa => [:p3, :arbpc2_pcxdp_grant_arbbf_pa]
  port :p3_arbpc2_pcxdp_q0_hold_arbbf_pa_l => [:p3, :arbpc2_pcxdp_q0_hold_arbbf_pa_l]
  port :p3_arbpc2_pcxdp_qsel0_arbbf_pa => [:p3, :arbpc2_pcxdp_qsel0_arbbf_pa]
  port :p3_arbpc2_pcxdp_qsel1_arbbf_pa_l => [:p3, :arbpc2_pcxdp_qsel1_arbbf_pa_l]
  port :p3_arbpc2_pcxdp_shift_arbbf_px => [:p3, :arbpc2_pcxdp_shift_arbbf_px]
  port :p3_arbpc3_pcxdp_grant_arbbf_pa => [:p3, :arbpc3_pcxdp_grant_arbbf_pa]
  port :p3_arbpc3_pcxdp_q0_hold_arbbf_pa_l => [:p3, :arbpc3_pcxdp_q0_hold_arbbf_pa_l]
  port :p3_arbpc3_pcxdp_qsel0_arbbf_pa => [:p3, :arbpc3_pcxdp_qsel0_arbbf_pa]
  port :p3_arbpc3_pcxdp_qsel1_arbbf_pa_l => [:p3, :arbpc3_pcxdp_qsel1_arbbf_pa_l]
  port :p3_arbpc3_pcxdp_shift_arbbf_px => [:p3, :arbpc3_pcxdp_shift_arbbf_px]
  port :p3_arbpc4_pcxdp_grant_arbbf_pa => [:p3, :arbpc4_pcxdp_grant_arbbf_pa]
  port :p3_arbpc4_pcxdp_q0_hold_arbbf_pa_l => [:p3, :arbpc4_pcxdp_q0_hold_arbbf_pa_l]
  port :p3_arbpc4_pcxdp_qsel0_arbbf_pa => [:p3, :arbpc4_pcxdp_qsel0_arbbf_pa]
  port :p3_arbpc4_pcxdp_qsel1_arbbf_pa_l => [:p3, :arbpc4_pcxdp_qsel1_arbbf_pa_l]
  port :p3_arbpc4_pcxdp_shift_arbbf_px => [:p3, :arbpc4_pcxdp_shift_arbbf_px]

  instance :pdr5, PcxBufPdr
  port [:pdr5, :pcx_spc_grant_bufpdr_pa] => :pdr5_pcx_spc_grant_bufpdr_pa
  port :pcx_spc5_grant_bufp3_pa_l => [:pdr5, :pcx_spc_grant_bufp3_pa_l]

  instance :pdr6, PcxBufPdr
  port [:pdr6, :pcx_spc_grant_bufpdr_pa] => :pdr6_pcx_spc_grant_bufpdr_pa
  port :pcx_spc6_grant_bufp3_pa_l => [:pdr6, :pcx_spc_grant_bufp3_pa_l]

  instance :pdr5_even, PcxBufPdrEven
  port [:pdr5_even, :arbpc0_pcxdp_grant_pa] => :pdr5_even_arbpc0_pcxdp_grant_pa
  port [:pdr5_even, :arbpc0_pcxdp_q0_hold_pa_l] => :pdr5_even_arbpc0_pcxdp_q0_hold_pa_l
  port [:pdr5_even, :arbpc0_pcxdp_qsel0_pa] => :pdr5_even_arbpc0_pcxdp_qsel0_pa
  port [:pdr5_even, :arbpc0_pcxdp_qsel1_pa_l] => :pdr5_even_arbpc0_pcxdp_qsel1_pa_l
  port [:pdr5_even, :arbpc0_pcxdp_shift_px] => :pdr5_even_arbpc0_pcxdp_shift_px
  port [:pdr5_even, :arbpc2_pcxdp_grant_pa] => :pdr5_even_arbpc2_pcxdp_grant_pa
  port [:pdr5_even, :arbpc2_pcxdp_q0_hold_pa_l] => :pdr5_even_arbpc2_pcxdp_q0_hold_pa_l
  port [:pdr5_even, :arbpc2_pcxdp_qsel0_pa] => :pdr5_even_arbpc2_pcxdp_qsel0_pa
  port [:pdr5_even, :arbpc2_pcxdp_qsel1_pa_l] => :pdr5_even_arbpc2_pcxdp_qsel1_pa_l
  port [:pdr5_even, :arbpc2_pcxdp_shift_px] => :pdr5_even_arbpc2_pcxdp_shift_px
  port :pdr5_even_arbpc0_pcxdp_grant_bufp3_pa_l => [:pdr5_even, :arbpc0_pcxdp_grant_bufp3_pa_l]
  port :pdr5_even_arbpc0_pcxdp_q0_hold_bufp3_pa => [:pdr5_even, :arbpc0_pcxdp_q0_hold_bufp3_pa]
  port :pdr5_even_arbpc0_pcxdp_qsel0_bufp3_pa_l => [:pdr5_even, :arbpc0_pcxdp_qsel0_bufp3_pa_l]
  port :pdr5_even_arbpc0_pcxdp_qsel1_bufp3_pa => [:pdr5_even, :arbpc0_pcxdp_qsel1_bufp3_pa]
  port :pdr5_even_arbpc0_pcxdp_shift_bufp3_px_l => [:pdr5_even, :arbpc0_pcxdp_shift_bufp3_px_l]
  port :pdr5_even_arbpc2_pcxdp_grant_bufp3_pa_l => [:pdr5_even, :arbpc2_pcxdp_grant_bufp3_pa_l]
  port :pdr5_even_arbpc2_pcxdp_q0_hold_bufp3_pa => [:pdr5_even, :arbpc2_pcxdp_q0_hold_bufp3_pa]
  port :pdr5_even_arbpc2_pcxdp_qsel0_bufp3_pa_l => [:pdr5_even, :arbpc2_pcxdp_qsel0_bufp3_pa_l]
  port :pdr5_even_arbpc2_pcxdp_qsel1_bufp3_pa => [:pdr5_even, :arbpc2_pcxdp_qsel1_bufp3_pa]
  port :pdr5_even_arbpc2_pcxdp_shift_bufp3_px_l => [:pdr5_even, :arbpc2_pcxdp_shift_bufp3_px_l]

  instance :pdr6_even, PcxBufPdrEven
  port [:pdr6_even, :arbpc0_pcxdp_grant_pa] => :pdr6_even_arbpc0_pcxdp_grant_pa
  port [:pdr6_even, :arbpc0_pcxdp_q0_hold_pa_l] => :pdr6_even_arbpc0_pcxdp_q0_hold_pa_l
  port [:pdr6_even, :arbpc0_pcxdp_qsel0_pa] => :pdr6_even_arbpc0_pcxdp_qsel0_pa
  port [:pdr6_even, :arbpc0_pcxdp_qsel1_pa_l] => :pdr6_even_arbpc0_pcxdp_qsel1_pa_l
  port [:pdr6_even, :arbpc0_pcxdp_shift_px] => :pdr6_even_arbpc0_pcxdp_shift_px
  port [:pdr6_even, :arbpc2_pcxdp_grant_pa] => :pdr6_even_arbpc2_pcxdp_grant_pa
  port [:pdr6_even, :arbpc2_pcxdp_q0_hold_pa_l] => :pdr6_even_arbpc2_pcxdp_q0_hold_pa_l
  port [:pdr6_even, :arbpc2_pcxdp_qsel0_pa] => :pdr6_even_arbpc2_pcxdp_qsel0_pa
  port [:pdr6_even, :arbpc2_pcxdp_qsel1_pa_l] => :pdr6_even_arbpc2_pcxdp_qsel1_pa_l
  port [:pdr6_even, :arbpc2_pcxdp_shift_px] => :pdr6_even_arbpc2_pcxdp_shift_px
  port :pdr6_even_arbpc0_pcxdp_grant_bufp3_pa_l => [:pdr6_even, :arbpc0_pcxdp_grant_bufp3_pa_l]
  port :pdr6_even_arbpc0_pcxdp_q0_hold_bufp3_pa => [:pdr6_even, :arbpc0_pcxdp_q0_hold_bufp3_pa]
  port :pdr6_even_arbpc0_pcxdp_qsel0_bufp3_pa_l => [:pdr6_even, :arbpc0_pcxdp_qsel0_bufp3_pa_l]
  port :pdr6_even_arbpc0_pcxdp_qsel1_bufp3_pa => [:pdr6_even, :arbpc0_pcxdp_qsel1_bufp3_pa]
  port :pdr6_even_arbpc0_pcxdp_shift_bufp3_px_l => [:pdr6_even, :arbpc0_pcxdp_shift_bufp3_px_l]
  port :pdr6_even_arbpc2_pcxdp_grant_bufp3_pa_l => [:pdr6_even, :arbpc2_pcxdp_grant_bufp3_pa_l]
  port :pdr6_even_arbpc2_pcxdp_q0_hold_bufp3_pa => [:pdr6_even, :arbpc2_pcxdp_q0_hold_bufp3_pa]
  port :pdr6_even_arbpc2_pcxdp_qsel0_bufp3_pa_l => [:pdr6_even, :arbpc2_pcxdp_qsel0_bufp3_pa_l]
  port :pdr6_even_arbpc2_pcxdp_qsel1_bufp3_pa => [:pdr6_even, :arbpc2_pcxdp_qsel1_bufp3_pa]
  port :pdr6_even_arbpc2_pcxdp_shift_bufp3_px_l => [:pdr6_even, :arbpc2_pcxdp_shift_bufp3_px_l]

  instance :pdr5_odd, PcxBufPdrOdd
  port [:pdr5_odd, :arbpc1_pcxdp_grant_pa] => :pdr5_odd_arbpc1_pcxdp_grant_pa
  port [:pdr5_odd, :arbpc1_pcxdp_q0_hold_pa_l] => :pdr5_odd_arbpc1_pcxdp_q0_hold_pa_l
  port [:pdr5_odd, :arbpc1_pcxdp_qsel0_pa] => :pdr5_odd_arbpc1_pcxdp_qsel0_pa
  port [:pdr5_odd, :arbpc1_pcxdp_qsel1_pa_l] => :pdr5_odd_arbpc1_pcxdp_qsel1_pa_l
  port [:pdr5_odd, :arbpc1_pcxdp_shift_px] => :pdr5_odd_arbpc1_pcxdp_shift_px
  port [:pdr5_odd, :arbpc3_pcxdp_grant_pa] => :pdr5_odd_arbpc3_pcxdp_grant_pa
  port [:pdr5_odd, :arbpc3_pcxdp_q0_hold_pa_l] => :pdr5_odd_arbpc3_pcxdp_q0_hold_pa_l
  port [:pdr5_odd, :arbpc3_pcxdp_qsel0_pa] => :pdr5_odd_arbpc3_pcxdp_qsel0_pa
  port [:pdr5_odd, :arbpc3_pcxdp_qsel1_pa_l] => :pdr5_odd_arbpc3_pcxdp_qsel1_pa_l
  port [:pdr5_odd, :arbpc3_pcxdp_shift_px] => :pdr5_odd_arbpc3_pcxdp_shift_px
  port [:pdr5_odd, :arbpc4_pcxdp_grant_pa] => :pdr5_odd_arbpc4_pcxdp_grant_pa
  port [:pdr5_odd, :arbpc4_pcxdp_q0_hold_pa_l] => :pdr5_odd_arbpc4_pcxdp_q0_hold_pa_l
  port [:pdr5_odd, :arbpc4_pcxdp_qsel0_pa] => :pdr5_odd_arbpc4_pcxdp_qsel0_pa
  port [:pdr5_odd, :arbpc4_pcxdp_qsel1_pa_l] => :pdr5_odd_arbpc4_pcxdp_qsel1_pa_l
  port [:pdr5_odd, :arbpc4_pcxdp_shift_px] => :pdr5_odd_arbpc4_pcxdp_shift_px
  port :pdr5_odd_arbpc1_pcxdp_grant_bufp3_pa_l => [:pdr5_odd, :arbpc1_pcxdp_grant_bufp3_pa_l]
  port :pdr5_odd_arbpc1_pcxdp_q0_hold_bufp3_pa => [:pdr5_odd, :arbpc1_pcxdp_q0_hold_bufp3_pa]
  port :pdr5_odd_arbpc1_pcxdp_qsel0_bufp3_pa_l => [:pdr5_odd, :arbpc1_pcxdp_qsel0_bufp3_pa_l]
  port :pdr5_odd_arbpc1_pcxdp_qsel1_bufp3_pa => [:pdr5_odd, :arbpc1_pcxdp_qsel1_bufp3_pa]
  port :pdr5_odd_arbpc1_pcxdp_shift_bufp3_px_l => [:pdr5_odd, :arbpc1_pcxdp_shift_bufp3_px_l]
  port :pdr5_odd_arbpc3_pcxdp_grant_bufp3_pa_l => [:pdr5_odd, :arbpc3_pcxdp_grant_bufp3_pa_l]
  port :pdr5_odd_arbpc3_pcxdp_q0_hold_bufp3_pa => [:pdr5_odd, :arbpc3_pcxdp_q0_hold_bufp3_pa]
  port :pdr5_odd_arbpc3_pcxdp_qsel0_bufp3_pa_l => [:pdr5_odd, :arbpc3_pcxdp_qsel0_bufp3_pa_l]
  port :pdr5_odd_arbpc3_pcxdp_qsel1_bufp3_pa => [:pdr5_odd, :arbpc3_pcxdp_qsel1_bufp3_pa]
  port :pdr5_odd_arbpc3_pcxdp_shift_bufp3_px_l => [:pdr5_odd, :arbpc3_pcxdp_shift_bufp3_px_l]
  port :pdr5_odd_arbpc4_pcxdp_grant_bufp3_pa_l => [:pdr5_odd, :arbpc4_pcxdp_grant_bufp3_pa_l]
  port :pdr5_odd_arbpc4_pcxdp_q0_hold_bufp3_pa => [:pdr5_odd, :arbpc4_pcxdp_q0_hold_bufp3_pa]
  port :pdr5_odd_arbpc4_pcxdp_qsel0_bufp3_pa_l => [:pdr5_odd, :arbpc4_pcxdp_qsel0_bufp3_pa_l]
  port :pdr5_odd_arbpc4_pcxdp_qsel1_bufp3_pa => [:pdr5_odd, :arbpc4_pcxdp_qsel1_bufp3_pa]
  port :pdr5_odd_arbpc4_pcxdp_shift_bufp3_px_l => [:pdr5_odd, :arbpc4_pcxdp_shift_bufp3_px_l]

  instance :pdr6_odd, PcxBufPdrOdd
  port [:pdr6_odd, :arbpc1_pcxdp_grant_pa] => :pdr6_odd_arbpc1_pcxdp_grant_pa
  port [:pdr6_odd, :arbpc1_pcxdp_q0_hold_pa_l] => :pdr6_odd_arbpc1_pcxdp_q0_hold_pa_l
  port [:pdr6_odd, :arbpc1_pcxdp_qsel0_pa] => :pdr6_odd_arbpc1_pcxdp_qsel0_pa
  port [:pdr6_odd, :arbpc1_pcxdp_qsel1_pa_l] => :pdr6_odd_arbpc1_pcxdp_qsel1_pa_l
  port [:pdr6_odd, :arbpc1_pcxdp_shift_px] => :pdr6_odd_arbpc1_pcxdp_shift_px
  port [:pdr6_odd, :arbpc3_pcxdp_grant_pa] => :pdr6_odd_arbpc3_pcxdp_grant_pa
  port [:pdr6_odd, :arbpc3_pcxdp_q0_hold_pa_l] => :pdr6_odd_arbpc3_pcxdp_q0_hold_pa_l
  port [:pdr6_odd, :arbpc3_pcxdp_qsel0_pa] => :pdr6_odd_arbpc3_pcxdp_qsel0_pa
  port [:pdr6_odd, :arbpc3_pcxdp_qsel1_pa_l] => :pdr6_odd_arbpc3_pcxdp_qsel1_pa_l
  port [:pdr6_odd, :arbpc3_pcxdp_shift_px] => :pdr6_odd_arbpc3_pcxdp_shift_px
  port [:pdr6_odd, :arbpc4_pcxdp_grant_pa] => :pdr6_odd_arbpc4_pcxdp_grant_pa
  port [:pdr6_odd, :arbpc4_pcxdp_q0_hold_pa_l] => :pdr6_odd_arbpc4_pcxdp_q0_hold_pa_l
  port [:pdr6_odd, :arbpc4_pcxdp_qsel0_pa] => :pdr6_odd_arbpc4_pcxdp_qsel0_pa
  port [:pdr6_odd, :arbpc4_pcxdp_qsel1_pa_l] => :pdr6_odd_arbpc4_pcxdp_qsel1_pa_l
  port [:pdr6_odd, :arbpc4_pcxdp_shift_px] => :pdr6_odd_arbpc4_pcxdp_shift_px
  port :pdr6_odd_arbpc1_pcxdp_grant_bufp3_pa_l => [:pdr6_odd, :arbpc1_pcxdp_grant_bufp3_pa_l]
  port :pdr6_odd_arbpc1_pcxdp_q0_hold_bufp3_pa => [:pdr6_odd, :arbpc1_pcxdp_q0_hold_bufp3_pa]
  port :pdr6_odd_arbpc1_pcxdp_qsel0_bufp3_pa_l => [:pdr6_odd, :arbpc1_pcxdp_qsel0_bufp3_pa_l]
  port :pdr6_odd_arbpc1_pcxdp_qsel1_bufp3_pa => [:pdr6_odd, :arbpc1_pcxdp_qsel1_bufp3_pa]
  port :pdr6_odd_arbpc1_pcxdp_shift_bufp3_px_l => [:pdr6_odd, :arbpc1_pcxdp_shift_bufp3_px_l]
  port :pdr6_odd_arbpc3_pcxdp_grant_bufp3_pa_l => [:pdr6_odd, :arbpc3_pcxdp_grant_bufp3_pa_l]
  port :pdr6_odd_arbpc3_pcxdp_q0_hold_bufp3_pa => [:pdr6_odd, :arbpc3_pcxdp_q0_hold_bufp3_pa]
  port :pdr6_odd_arbpc3_pcxdp_qsel0_bufp3_pa_l => [:pdr6_odd, :arbpc3_pcxdp_qsel0_bufp3_pa_l]
  port :pdr6_odd_arbpc3_pcxdp_qsel1_bufp3_pa => [:pdr6_odd, :arbpc3_pcxdp_qsel1_bufp3_pa]
  port :pdr6_odd_arbpc3_pcxdp_shift_bufp3_px_l => [:pdr6_odd, :arbpc3_pcxdp_shift_bufp3_px_l]
  port :pdr6_odd_arbpc4_pcxdp_grant_bufp3_pa_l => [:pdr6_odd, :arbpc4_pcxdp_grant_bufp3_pa_l]
  port :pdr6_odd_arbpc4_pcxdp_q0_hold_bufp3_pa => [:pdr6_odd, :arbpc4_pcxdp_q0_hold_bufp3_pa]
  port :pdr6_odd_arbpc4_pcxdp_qsel0_bufp3_pa_l => [:pdr6_odd, :arbpc4_pcxdp_qsel0_bufp3_pa_l]
  port :pdr6_odd_arbpc4_pcxdp_qsel1_bufp3_pa => [:pdr6_odd, :arbpc4_pcxdp_qsel1_bufp3_pa]
  port :pdr6_odd_arbpc4_pcxdp_shift_bufp3_px_l => [:pdr6_odd, :arbpc4_pcxdp_shift_bufp3_px_l]

  instance :p4, PcxBufP4
  port [:p4, :pcx_spc7_grant_bufp4_pa] => :p4_pcx_spc7_grant_bufp4_pa
  port [:p4, :spc6_pcx_req_bufp4_pq] => :p4_spc6_pcx_req_bufp4_pq
  port [:p4, :spc6_pcx_atom_bufp4_pq] => :spc6_pcx_atom_bufp4_pq
  port [:p4, :spc7_pcx_req_bufp4_pq] => :p4_spc7_pcx_req_bufp4_pq
  port [:p4, :spc7_pcx_atom_bufp4_pq] => :spc7_pcx_atom_bufp4_pq
  port :spc6_pcx_req_bufpt_pq_l => [:p4, :spc6_pcx_req_bufpt_pq_l]
  port :spc6_pcx_atom_bufpt_pq_l => [:p4, :spc6_pcx_atom_bufpt_pq_l]
  port :spc7_pcx_req_bufpt_pq_l => [:p4, :spc7_pcx_req_bufpt_pq_l]
  port :spc7_pcx_atom_bufpt_pq_l => [:p4, :spc7_pcx_atom_bufpt_pq_l]
  port :pcx_spc7_grant_bufp3_pa_l => [:p4, :pcx_spc7_grant_bufp3_pa_l]

  instance :p4_even, PcxBufP4Even
  port [:p4_even, :arbpc0_pcxdp_grant_pa] => :p4_even_arbpc0_pcxdp_grant_pa
  port [:p4_even, :arbpc0_pcxdp_q0_hold_pa_l] => :p4_even_arbpc0_pcxdp_q0_hold_pa_l
  port [:p4_even, :arbpc0_pcxdp_qsel0_pa] => :p4_even_arbpc0_pcxdp_qsel0_pa
  port [:p4_even, :arbpc0_pcxdp_qsel1_pa_l] => :p4_even_arbpc0_pcxdp_qsel1_pa_l
  port [:p4_even, :arbpc0_pcxdp_shift_px] => :p4_even_arbpc0_pcxdp_shift_px
  port [:p4_even, :arbpc2_pcxdp_grant_pa] => :p4_even_arbpc2_pcxdp_grant_pa
  port [:p4_even, :arbpc2_pcxdp_q0_hold_pa_l] => :p4_even_arbpc2_pcxdp_q0_hold_pa_l
  port [:p4_even, :arbpc2_pcxdp_qsel0_pa] => :p4_even_arbpc2_pcxdp_qsel0_pa
  port [:p4_even, :arbpc2_pcxdp_qsel1_pa_l] => :p4_even_arbpc2_pcxdp_qsel1_pa_l
  port [:p4_even, :arbpc2_pcxdp_shift_px] => :p4_even_arbpc2_pcxdp_shift_px
  port :p4_even_arbpc0_pcxdp_grant_bufp3_pa_l => [:p4_even, :arbpc0_pcxdp_grant_bufp3_pa_l]
  port :p4_even_arbpc0_pcxdp_q0_hold_bufp3_pa => [:p4_even, :arbpc0_pcxdp_q0_hold_bufp3_pa]
  port :p4_even_arbpc0_pcxdp_qsel0_bufp3_pa_l => [:p4_even, :arbpc0_pcxdp_qsel0_bufp3_pa_l]
  port :p4_even_arbpc0_pcxdp_qsel1_bufp3_pa => [:p4_even, :arbpc0_pcxdp_qsel1_bufp3_pa]
  port :p4_even_arbpc0_pcxdp_shift_bufp3_px_l => [:p4_even, :arbpc0_pcxdp_shift_bufp3_px_l]
  port :p4_even_arbpc2_pcxdp_grant_bufp3_pa_l => [:p4_even, :arbpc2_pcxdp_grant_bufp3_pa_l]
  port :p4_even_arbpc2_pcxdp_q0_hold_bufp3_pa => [:p4_even, :arbpc2_pcxdp_q0_hold_bufp3_pa]
  port :p4_even_arbpc2_pcxdp_qsel0_bufp3_pa_l => [:p4_even, :arbpc2_pcxdp_qsel0_bufp3_pa_l]
  port :p4_even_arbpc2_pcxdp_qsel1_bufp3_pa => [:p4_even, :arbpc2_pcxdp_qsel1_bufp3_pa]
  port :p4_even_arbpc2_pcxdp_shift_bufp3_px_l => [:p4_even, :arbpc2_pcxdp_shift_bufp3_px_l]

  instance :p4_odd, PcxBufP4Odd
  port [:p4_odd, :arbpc1_pcxdp_grant_pa] => :p4_odd_arbpc1_pcxdp_grant_pa
  port [:p4_odd, :arbpc1_pcxdp_q0_hold_pa_l] => :p4_odd_arbpc1_pcxdp_q0_hold_pa_l
  port [:p4_odd, :arbpc1_pcxdp_qsel0_pa] => :p4_odd_arbpc1_pcxdp_qsel0_pa
  port [:p4_odd, :arbpc1_pcxdp_qsel1_pa_l] => :p4_odd_arbpc1_pcxdp_qsel1_pa_l
  port [:p4_odd, :arbpc1_pcxdp_shift_px] => :p4_odd_arbpc1_pcxdp_shift_px
  port [:p4_odd, :arbpc3_pcxdp_grant_pa] => :p4_odd_arbpc3_pcxdp_grant_pa
  port [:p4_odd, :arbpc3_pcxdp_q0_hold_pa_l] => :p4_odd_arbpc3_pcxdp_q0_hold_pa_l
  port [:p4_odd, :arbpc3_pcxdp_qsel0_pa] => :p4_odd_arbpc3_pcxdp_qsel0_pa
  port [:p4_odd, :arbpc3_pcxdp_qsel1_pa_l] => :p4_odd_arbpc3_pcxdp_qsel1_pa_l
  port [:p4_odd, :arbpc3_pcxdp_shift_px] => :p4_odd_arbpc3_pcxdp_shift_px
  port [:p4_odd, :arbpc4_pcxdp_grant_pa] => :p4_odd_arbpc4_pcxdp_grant_pa
  port [:p4_odd, :arbpc4_pcxdp_q0_hold_pa_l] => :p4_odd_arbpc4_pcxdp_q0_hold_pa_l
  port [:p4_odd, :arbpc4_pcxdp_qsel0_pa] => :p4_odd_arbpc4_pcxdp_qsel0_pa
  port [:p4_odd, :arbpc4_pcxdp_qsel1_pa_l] => :p4_odd_arbpc4_pcxdp_qsel1_pa_l
  port [:p4_odd, :arbpc4_pcxdp_shift_px] => :p4_odd_arbpc4_pcxdp_shift_px
  port :p4_odd_arbpc1_pcxdp_grant_bufp3_pa_l => [:p4_odd, :arbpc1_pcxdp_grant_bufp3_pa_l]
  port :p4_odd_arbpc1_pcxdp_q0_hold_bufp3_pa => [:p4_odd, :arbpc1_pcxdp_q0_hold_bufp3_pa]
  port :p4_odd_arbpc1_pcxdp_qsel0_bufp3_pa_l => [:p4_odd, :arbpc1_pcxdp_qsel0_bufp3_pa_l]
  port :p4_odd_arbpc1_pcxdp_qsel1_bufp3_pa => [:p4_odd, :arbpc1_pcxdp_qsel1_bufp3_pa]
  port :p4_odd_arbpc1_pcxdp_shift_bufp3_px_l => [:p4_odd, :arbpc1_pcxdp_shift_bufp3_px_l]
  port :p4_odd_arbpc3_pcxdp_grant_bufp3_pa_l => [:p4_odd, :arbpc3_pcxdp_grant_bufp3_pa_l]
  port :p4_odd_arbpc3_pcxdp_q0_hold_bufp3_pa => [:p4_odd, :arbpc3_pcxdp_q0_hold_bufp3_pa]
  port :p4_odd_arbpc3_pcxdp_qsel0_bufp3_pa_l => [:p4_odd, :arbpc3_pcxdp_qsel0_bufp3_pa_l]
  port :p4_odd_arbpc3_pcxdp_qsel1_bufp3_pa => [:p4_odd, :arbpc3_pcxdp_qsel1_bufp3_pa]
  port :p4_odd_arbpc3_pcxdp_shift_bufp3_px_l => [:p4_odd, :arbpc3_pcxdp_shift_bufp3_px_l]
  port :p4_odd_arbpc4_pcxdp_grant_bufp3_pa_l => [:p4_odd, :arbpc4_pcxdp_grant_bufp3_pa_l]
  port :p4_odd_arbpc4_pcxdp_q0_hold_bufp3_pa => [:p4_odd, :arbpc4_pcxdp_q0_hold_bufp3_pa]
  port :p4_odd_arbpc4_pcxdp_qsel0_bufp3_pa_l => [:p4_odd, :arbpc4_pcxdp_qsel0_bufp3_pa_l]
  port :p4_odd_arbpc4_pcxdp_qsel1_bufp3_pa => [:p4_odd, :arbpc4_pcxdp_qsel1_bufp3_pa]
  port :p4_odd_arbpc4_pcxdp_shift_bufp3_px_l => [:p4_odd, :arbpc4_pcxdp_shift_bufp3_px_l]

  instance :buf0_1, PcxBufScache
  port [:buf0_1, :pcx_scache_data_px] => :buf0_1_pcx_scache_data_px
  port [:buf0_1, :pcx_scache_data_rdy_px] => :pcx_scache0_data_rdy_buf1_px
  port :pcx_scache0_data_px_l => [:buf0_1, :pcx_scache_data_px_l]
  port :pcx_scache0_data_rdy_arb_px => [:buf0_1, :pcx_scache_data_rdy_arb_px]

  instance :buf1_1, PcxBufScache
  port [:buf1_1, :pcx_scache_data_px] => :buf1_1_pcx_scache_data_px
  port [:buf1_1, :pcx_scache_data_rdy_px] => :pcx_scache1_data_rdy_buf1_px
  port :pcx_scache1_data_px_l => [:buf1_1, :pcx_scache_data_px_l]
  port :pcx_scache1_data_rdy_arb_px => [:buf1_1, :pcx_scache_data_rdy_arb_px]

  instance :buf2_1, PcxBufScache
  port [:buf2_1, :pcx_scache_data_px] => :buf2_1_pcx_scache_data_px
  port [:buf2_1, :pcx_scache_data_rdy_px] => :pcx_scache2_data_rdy_buf1_px
  port :pcx_scache2_data_px_l => [:buf2_1, :pcx_scache_data_px_l]
  port :pcx_scache2_data_rdy_arb_px => [:buf2_1, :pcx_scache_data_rdy_arb_px]

  instance :buf3_1, PcxBufScache
  port [:buf3_1, :pcx_scache_data_px] => :buf3_1_pcx_scache_data_px
  port [:buf3_1, :pcx_scache_data_rdy_px] => :pcx_scache3_data_rdy_buf1_px
  port :pcx_scache3_data_px_l => [:buf3_1, :pcx_scache_data_px_l]
  port :pcx_scache3_data_rdy_arb_px => [:buf3_1, :pcx_scache_data_rdy_arb_px]

  instance :buf0_2, PcxBufScache
  port [:buf0_2, :pcx_scache_data_px] => :buf0_2_pcx_scache_data_px
  port [:buf0_2, :pcx_scache_data_rdy_px] => :pcx_scache0_atom_buf0_2_px1
  port :pcx_scache0_data_px_buf1 => [:buf0_2, :pcx_scache_data_px_l]
  port :pcx_scache0_atom_px => [:buf0_2, :pcx_scache_data_rdy_arb_px]

  instance :buf1_2, PcxBufScache
  port [:buf1_2, :pcx_scache_data_px] => :buf1_2_pcx_scache_data_px
  port [:buf1_2, :pcx_scache_data_rdy_px] => :pcx_scache1_atom_buf1_2_px1
  port :pcx_scache1_data_px_buf1 => [:buf1_2, :pcx_scache_data_px_l]
  port :pcx_scache1_atom_px => [:buf1_2, :pcx_scache_data_rdy_arb_px]

  instance :buf2_2, PcxBufScache
  port [:buf2_2, :pcx_scache_data_px] => :buf2_2_pcx_scache_data_px
  port :pcx_scache2_data_px_buf1 => [:buf2_2, :pcx_scache_data_px_l]
  port :buf2_2_pcx_scache_data_rdy_arb_px => [:buf2_2, :pcx_scache_data_rdy_arb_px]

  instance :buf3_2, PcxBufScache
  port [:buf3_2, :pcx_scache_data_px] => :buf3_2_pcx_scache_data_px
  port :pcx_scache3_data_px_buf1 => [:buf3_2, :pcx_scache_data_px_l]
  port :buf3_2_pcx_scache_data_rdy_arb_px => [:buf3_2, :pcx_scache_data_rdy_arb_px]

  instance :buf0_3, PcxBufScache
  port [:buf0_3, :pcx_scache_data_px] => :buf0_3_pcx_scache_data_px
  port [:buf0_3, :pcx_scache_data_rdy_px] => :pcx_scache0_data_rdy_px
  port :pcx_scache0_data_buf2_l => [:buf0_3, :pcx_scache_data_px_l]
  port :pcx_scache0_data_rdy_buf1_px => [:buf0_3, :pcx_scache_data_rdy_arb_px]

  instance :buf1_3, PcxBufScache
  port [:buf1_3, :pcx_scache_data_px] => :buf1_3_pcx_scache_data_px
  port [:buf1_3, :pcx_scache_data_rdy_px] => :pcx_scache1_data_rdy_px
  port :pcx_scache1_data_buf2_l => [:buf1_3, :pcx_scache_data_px_l]
  port :pcx_scache1_data_rdy_buf1_px => [:buf1_3, :pcx_scache_data_rdy_arb_px]

  instance :buf2_3, PcxBufScache
  port [:buf2_3, :pcx_scache_data_px] => :buf2_3_pcx_scache_data_px
  port [:buf2_3, :pcx_scache_data_rdy_px] => :pcx_scache2_data_rdy_px
  port :pcx_scache2_data_buf2_l => [:buf2_3, :pcx_scache_data_px_l]
  port :pcx_scache2_data_rdy_buf1_px => [:buf2_3, :pcx_scache_data_rdy_arb_px]

  instance :buf3_3, PcxBufScache
  port [:buf3_3, :pcx_scache_data_px] => :buf3_3_pcx_scache_data_px
  port [:buf3_3, :pcx_scache_data_rdy_px] => :pcx_scache3_data_rdy_px
  port :pcx_scache3_data_buf2_l => [:buf3_3, :pcx_scache_data_px_l]
  port :pcx_scache3_data_rdy_buf1_px => [:buf3_3, :pcx_scache_data_rdy_arb_px]

  instance :buf0_4, PcxBufScache
  port [:buf0_4, :pcx_scache_data_px] => :buf0_4_pcx_scache_data_px
  port [:buf0_4, :pcx_scache_data_rdy_px] => :pcx_scache0_atom_px1
  port :pcx_scache0_data_px_buf3 => [:buf0_4, :pcx_scache_data_px_l]
  port :pcx_scache0_atom_buf0_2_px1 => [:buf0_4, :pcx_scache_data_rdy_arb_px]

  instance :buf1_4, PcxBufScache
  port [:buf1_4, :pcx_scache_data_px] => :buf1_4_pcx_scache_data_px
  port [:buf1_4, :pcx_scache_data_rdy_px] => :pcx_scache1_atom_px1
  port :pcx_scache1_data_px_buf3 => [:buf1_4, :pcx_scache_data_px_l]
  port :pcx_scache1_atom_buf1_2_px1 => [:buf1_4, :pcx_scache_data_rdy_arb_px]

  instance :buf2_4, PcxBufScache
  port [:buf2_4, :pcx_scache_data_px] => :buf2_4_pcx_scache_data_px
  port [:buf2_4, :pcx_scache_data_rdy_px] => :pcx_scache2_atom_px1
  port :pcx_scache2_data_px_buf3 => [:buf2_4, :pcx_scache_data_px_l]
  port :pcx_scache2_atom_px => [:buf2_4, :pcx_scache_data_rdy_arb_px]

  instance :buf3_4, PcxBufScache
  port [:buf3_4, :pcx_scache_data_px] => :buf3_4_pcx_scache_data_px
  port [:buf3_4, :pcx_scache_data_rdy_px] => :pcx_scache3_atom_px1
  port :pcx_scache3_data_px_buf3 => [:buf3_4, :pcx_scache_data_px_l]
  port :pcx_scache3_atom_px => [:buf3_4, :pcx_scache_data_rdy_arb_px]

  instance :pcx_scache0_dat_px2, PcxDataPx2
  port [:pcx_scache0_dat_px2, :pcx_data_px2] => :pcx_scache0_dat_px2_pcx_data_px2
  port [:pcx_scache0_dat_px2, :so] => :pcx_scache0_dat_px2_so_1
  port :pcx_scache0_data_px_buf4_l => [:pcx_scache0_dat_px2, :pcx_data_px_l]
  port :pcx_scache0_dat_px2_pcx_data_rdy_px => [:pcx_scache0_dat_px2, :pcx_data_rdy_px]
  port :pcx_scache0_dat_px2_pcx_stall_pq => [:pcx_scache0_dat_px2, :pcx_stall_pq]
  port :rclk => [:pcx_scache0_dat_px2, :rclk]
  port :cpx_buf_top_pt0_so_1 => [:pcx_scache0_dat_px2, :si]
  port :se_buf4_top => [:pcx_scache0_dat_px2, :se]

  instance :pcx_scache1_dat_px2, PcxDataPx2
  port [:pcx_scache1_dat_px2, :pcx_data_px2] => :pcx_scache1_dat_px2_pcx_data_px2
  port [:pcx_scache1_dat_px2, :so] => :pcx_scache1_dat_px2_so_1
  port :pcx_scache1_data_px_buf4_l => [:pcx_scache1_dat_px2, :pcx_data_px_l]
  port :pcx_scache1_dat_px2_pcx_data_rdy_px => [:pcx_scache1_dat_px2, :pcx_data_rdy_px]
  port :pcx_scache1_dat_px2_pcx_stall_pq => [:pcx_scache1_dat_px2, :pcx_stall_pq]
  port :rclk => [:pcx_scache1_dat_px2, :rclk]
  port :pt1_so_1 => [:pcx_scache1_dat_px2, :si]
  port :se_buf4_bottom => [:pcx_scache1_dat_px2, :se]

  instance :pcx_scache2_dat_px2, PcxDataPx2
  port [:pcx_scache2_dat_px2, :pcx_data_px2] => :pcx_scache2_dat_px2_pcx_data_px2
  port [:pcx_scache2_dat_px2, :so] => :pcx_scache2_dat_px2_so_1
  port :pcx_scache2_data_px_buf4_l => [:pcx_scache2_dat_px2, :pcx_data_px_l]
  port :pcx_scache2_dat_px2_pcx_data_rdy_px => [:pcx_scache2_dat_px2, :pcx_data_rdy_px]
  port :pcx_scache2_dat_px2_pcx_stall_pq => [:pcx_scache2_dat_px2, :pcx_stall_pq]
  port :rclk => [:pcx_scache2_dat_px2, :rclk]
  port :pcx_scache3_dat_px2_so_1 => [:pcx_scache2_dat_px2, :si]
  port :se_buf2_top => [:pcx_scache2_dat_px2, :se]

  instance :pcx_scache3_dat_px2, PcxDataPx2
  port [:pcx_scache3_dat_px2, :pcx_data_px2] => :pcx_scache3_dat_px2_pcx_data_px2
  port [:pcx_scache3_dat_px2, :so] => :pcx_scache3_dat_px2_so_1
  port :pcx_scache3_data_px_buf4_l => [:pcx_scache3_dat_px2, :pcx_data_px_l]
  port :pcx_scache3_dat_px2_pcx_data_rdy_px => [:pcx_scache3_dat_px2, :pcx_data_rdy_px]
  port :pcx_scache3_dat_px2_pcx_stall_pq => [:pcx_scache3_dat_px2, :pcx_stall_pq]
  port :rclk => [:pcx_scache3_dat_px2, :rclk]
  port :pcx_fpiodata_px2_so_1 => [:pcx_scache3_dat_px2, :si]
  port :se_buf2_bottom => [:pcx_scache3_dat_px2, :se]

  instance :buffpio, PcxBufFpio
  port [:buffpio, :pcx_fpio_data_px] => :buffpio_pcx_fpio_data_px
  port [:buffpio, :pcx_fpio_data_rdy_px] => :pcx_fpio_data_rdy_px2
  port :pcx_fpio_data_ff_px2 => [:buffpio, :pcx_fpio_data_ff_px]
  port :pcx_fpio_data_rdy_ff_px2 => [:buffpio, :pcx_fpio_data_rdy_arb_px]

  instance :pcx_fpiodata_px2, PcxDataPx2
  port [:pcx_fpiodata_px2, :pcx_data_px2] => :pcx_fpiodata_px2_pcx_data_px2
  port [:pcx_fpiodata_px2, :pcx_data_rdy_px2] => :pcx_fpio_data_rdy_ff_px2
  port [:pcx_fpiodata_px2, :so] => :pcx_fpiodata_px2_so_1
  port :pcx_fpio_data_px_buf_l => [:pcx_fpiodata_px2, :pcx_data_px_l]
  port :pcx_fpio_data_rdy_arb_px => [:pcx_fpiodata_px2, :pcx_data_rdy_px]
  port :pcx_fpiodata_px2_pcx_stall_pq => [:pcx_fpiodata_px2, :pcx_stall_pq]
  port :rclk => [:pcx_fpiodata_px2, :rclk]
  port :si_1 => [:pcx_fpiodata_px2, :si]
  port :se_buf0_middle => [:pcx_fpiodata_px2, :se]

  instance :buffpio_inff, PcxBufFpio
  port [:buffpio_inff, :pcx_fpio_data_px] => :buffpio_inff_pcx_fpio_data_px
  port [:buffpio_inff, :pcx_fpio_data_rdy_px] => :arst_l_buf_fpio_inff
  port :pcx_fpio_data_px_l => [:buffpio_inff, :pcx_fpio_data_ff_px]
  port :cmp_arst_l => [:buffpio_inff, :pcx_fpio_data_rdy_arb_px]

  instance :bufio_outff, PcxDatabufPa
  port [:bufio_outff, :spc_pcx_data_buf_pa] => :bufio_outff_spc_pcx_data_buf_pa
  port [:bufio_outff, :spc_pcx_data_buf_rdy] => :pcx_io_data_rdy_px2
  port :pcx_io_data_ff_px2 => [:bufio_outff, :spc_pcx_data_pa]
  port :pcx_io_data_rdy_ff_px2 => [:bufio_outff, :spc_pcx_data_rdy]

  instance :pcx_iodata_px2, PcxDataPx2
  port [:pcx_iodata_px2, :pcx_data_px2] => :pcx_iodata_px2_pcx_data_px2
  port [:pcx_iodata_px2, :pcx_data_rdy_px2] => :pcx_io_data_rdy_ff_px2
  port [:pcx_iodata_px2, :pcx_stall_pq_buf] => :io_pcx_stall_buf1_pq
  port [:pcx_iodata_px2, :so] => :pcx_iodata_px2_so_1
  port :pcx_io_data_px_buf_l => [:pcx_iodata_px2, :pcx_data_px_l]
  port :pcx_io_data_rdy_arb_buf_px => [:pcx_iodata_px2, :pcx_data_rdy_px]
  port :io_pcx_stall_pq => [:pcx_iodata_px2, :pcx_stall_pq]
  port :rclk => [:pcx_iodata_px2, :rclk]
  port :ccx_clk_hdr_so_1 => [:pcx_iodata_px2, :si]
  port :se_buf3_middle => [:pcx_iodata_px2, :se]

  instance :bufio_inff, PcxDatabufPa
  port [:bufio_inff, :spc_pcx_data_buf_pa] => :bufio_inff_spc_pcx_data_buf_pa
  port [:bufio_inff, :spc_pcx_data_buf_rdy] => :pcx_io_data_rdy_arb_buf_px
  port :pcx_fpio_data_px_l => [:bufio_inff, :spc_pcx_data_pa]
  port :pcx_fpio_data_rdy_arb_px => [:bufio_inff, :spc_pcx_data_rdy]

  instance :pcx_databuf_pa1, PcxDatabufPa
  port [:pcx_databuf_pa1, :spc_pcx_data_buf_pa] => :pcx_databuf_pa1_spc_pcx_data_buf_pa
  port :spc1_pcx_data_pa => [:pcx_databuf_pa1, :spc_pcx_data_pa]
  port :pcx_databuf_pa1_spc_pcx_data_rdy => [:pcx_databuf_pa1, :spc_pcx_data_rdy]

  instance :pcx_databuf_pa3, PcxDatabufPa
  port [:pcx_databuf_pa3, :spc_pcx_data_buf_pa] => :pcx_databuf_pa3_spc_pcx_data_buf_pa
  port :spc3_pcx_data_pa => [:pcx_databuf_pa3, :spc_pcx_data_pa]
  port :pcx_databuf_pa3_spc_pcx_data_rdy => [:pcx_databuf_pa3, :spc_pcx_data_rdy]

  instance :pcx_databuf_pa5, PcxDatabufPa
  port [:pcx_databuf_pa5, :spc_pcx_data_buf_pa] => :pcx_databuf_pa5_spc_pcx_data_buf_pa
  port :spc5_pcx_data_pa => [:pcx_databuf_pa5, :spc_pcx_data_pa]
  port :pcx_databuf_pa5_spc_pcx_data_rdy => [:pcx_databuf_pa5, :spc_pcx_data_rdy]

  instance :pcx_databuf_pa7, PcxDatabufPa
  port [:pcx_databuf_pa7, :spc_pcx_data_buf_pa] => :pcx_databuf_pa7_spc_pcx_data_buf_pa
  port :spc7_pcx_data_pa => [:pcx_databuf_pa7, :spc_pcx_data_pa]
  port :pcx_databuf_pa7_spc_pcx_data_rdy => [:pcx_databuf_pa7, :spc_pcx_data_rdy]

  instance :pcx_databuf_pa0, PcxDatabufPa
  port [:pcx_databuf_pa0, :spc_pcx_data_buf_pa] => :pcx_databuf_pa0_spc_pcx_data_buf_pa
  port :spc0_pcx_data_pa => [:pcx_databuf_pa0, :spc_pcx_data_pa]
  port :pcx_databuf_pa0_spc_pcx_data_rdy => [:pcx_databuf_pa0, :spc_pcx_data_rdy]

  instance :pcx_databuf_pa2, PcxDatabufPa
  port [:pcx_databuf_pa2, :spc_pcx_data_buf_pa] => :pcx_databuf_pa2_spc_pcx_data_buf_pa
  port :spc2_pcx_data_pa => [:pcx_databuf_pa2, :spc_pcx_data_pa]
  port :pcx_databuf_pa2_spc_pcx_data_rdy => [:pcx_databuf_pa2, :spc_pcx_data_rdy]

  instance :pcx_databuf_pa4, PcxDatabufPa
  port [:pcx_databuf_pa4, :spc_pcx_data_buf_pa] => :pcx_databuf_pa4_spc_pcx_data_buf_pa
  port :spc4_pcx_data_pa => [:pcx_databuf_pa4, :spc_pcx_data_pa]
  port :pcx_databuf_pa4_spc_pcx_data_rdy => [:pcx_databuf_pa4, :spc_pcx_data_rdy]

  instance :pcx_databuf_pa6, PcxDatabufPa
  port [:pcx_databuf_pa6, :spc_pcx_data_buf_pa] => :pcx_databuf_pa6_spc_pcx_data_buf_pa
  port :spc6_pcx_data_pa => [:pcx_databuf_pa6, :spc_pcx_data_pa]
  port :pcx_databuf_pa6_spc_pcx_data_rdy => [:pcx_databuf_pa6, :spc_pcx_data_rdy]

  behavior do
    pcx_spc3_grant_bufpm_pa <= pm3_pcx_spc_grant_bufpm_pa
    pm3_pcx_stall_pq <= lit(0, width: 1)
    pcx_spc4_grant_bufpm_pa <= pm4_pcx_spc_grant_bufpm_pa
    pm3_even_arbpc0_pcxdp_grant_arbbf_pa <= arbpc0_pcxdp_grant_arbbf_pa[3]
    pm3_even_arbpc0_pcxdp_q0_hold_arbbf_pa_l <= arbpc0_pcxdp_q0_hold_arbbf_pa_l[3]
    pm3_even_arbpc0_pcxdp_qsel0_arbbf_pa <= arbpc0_pcxdp_qsel0_arbbf_pa[3]
    pm3_even_arbpc0_pcxdp_qsel1_arbbf_pa_l <= arbpc0_pcxdp_qsel1_arbbf_pa_l[3]
    pm3_even_arbpc0_pcxdp_shift_arbbf_px <= arbpc0_pcxdp_shift_arbbf_px[3]
    pm3_even_arbpc2_pcxdp_grant_arbbf_pa <= arbpc2_pcxdp_grant_arbbf_pa[3]
    pm3_even_arbpc2_pcxdp_q0_hold_arbbf_pa_l <= arbpc2_pcxdp_q0_hold_arbbf_pa_l[3]
    pm3_even_arbpc2_pcxdp_qsel0_arbbf_pa <= arbpc2_pcxdp_qsel0_arbbf_pa[3]
    pm3_even_arbpc2_pcxdp_qsel1_arbbf_pa_l <= arbpc2_pcxdp_qsel1_arbbf_pa_l[3]
    pm3_even_arbpc2_pcxdp_shift_arbbf_px <= arbpc2_pcxdp_shift_arbbf_px[3]
    pm4_even_arbpc0_pcxdp_grant_arbbf_pa <= arbpc0_pcxdp_grant_arbbf_pa[4]
    pm4_even_arbpc0_pcxdp_q0_hold_arbbf_pa_l <= arbpc0_pcxdp_q0_hold_arbbf_pa_l[4]
    pm4_even_arbpc0_pcxdp_qsel0_arbbf_pa <= arbpc0_pcxdp_qsel0_arbbf_pa[4]
    pm4_even_arbpc0_pcxdp_qsel1_arbbf_pa_l <= arbpc0_pcxdp_qsel1_arbbf_pa_l[4]
    pm4_even_arbpc0_pcxdp_shift_arbbf_px <= arbpc0_pcxdp_shift_arbbf_px[4]
    pm4_even_arbpc2_pcxdp_grant_arbbf_pa <= arbpc2_pcxdp_grant_arbbf_pa[4]
    pm4_even_arbpc2_pcxdp_q0_hold_arbbf_pa_l <= arbpc2_pcxdp_q0_hold_arbbf_pa_l[4]
    pm4_even_arbpc2_pcxdp_qsel0_arbbf_pa <= arbpc2_pcxdp_qsel0_arbbf_pa[4]
    pm4_even_arbpc2_pcxdp_qsel1_arbbf_pa_l <= arbpc2_pcxdp_qsel1_arbbf_pa_l[4]
    pm4_even_arbpc2_pcxdp_shift_arbbf_px <= arbpc2_pcxdp_shift_arbbf_px[4]
    pm3_odd_arbpc1_pcxdp_grant_arbbf_pa <= arbpc1_pcxdp_grant_arbbf_pa[3]
    pm3_odd_arbpc1_pcxdp_q0_hold_arbbf_pa_l <= arbpc1_pcxdp_q0_hold_arbbf_pa_l[3]
    pm3_odd_arbpc1_pcxdp_qsel0_arbbf_pa <= arbpc1_pcxdp_qsel0_arbbf_pa[3]
    pm3_odd_arbpc1_pcxdp_qsel1_arbbf_pa_l <= arbpc1_pcxdp_qsel1_arbbf_pa_l[3]
    pm3_odd_arbpc1_pcxdp_shift_arbbf_px <= arbpc1_pcxdp_shift_arbbf_px[3]
    pm3_odd_arbpc3_pcxdp_grant_arbbf_pa <= arbpc3_pcxdp_grant_arbbf_pa[3]
    pm3_odd_arbpc3_pcxdp_q0_hold_arbbf_pa_l <= arbpc3_pcxdp_q0_hold_arbbf_pa_l[3]
    pm3_odd_arbpc3_pcxdp_qsel0_arbbf_pa <= arbpc3_pcxdp_qsel0_arbbf_pa[3]
    pm3_odd_arbpc3_pcxdp_qsel1_arbbf_pa_l <= arbpc3_pcxdp_qsel1_arbbf_pa_l[3]
    pm3_odd_arbpc3_pcxdp_shift_arbbf_px <= arbpc3_pcxdp_shift_arbbf_px[3]
    pm3_odd_arbpc4_pcxdp_grant_arbbf_pa <= arbpc4_pcxdp_grant_arbbf_pa[3]
    pm3_odd_arbpc4_pcxdp_q0_hold_arbbf_pa_l <= arbpc4_pcxdp_q0_hold_arbbf_pa_l[3]
    pm3_odd_arbpc4_pcxdp_qsel0_arbbf_pa <= arbpc4_pcxdp_qsel0_arbbf_pa[3]
    pm3_odd_arbpc4_pcxdp_qsel1_arbbf_pa_l <= arbpc4_pcxdp_qsel1_arbbf_pa_l[3]
    pm3_odd_arbpc4_pcxdp_shift_arbbf_px <= arbpc4_pcxdp_shift_arbbf_px[3]
    pm4_odd_arbpc1_pcxdp_grant_arbbf_pa <= arbpc1_pcxdp_grant_arbbf_pa[4]
    pm4_odd_arbpc1_pcxdp_q0_hold_arbbf_pa_l <= arbpc1_pcxdp_q0_hold_arbbf_pa_l[4]
    pm4_odd_arbpc1_pcxdp_qsel0_arbbf_pa <= arbpc1_pcxdp_qsel0_arbbf_pa[4]
    pm4_odd_arbpc1_pcxdp_qsel1_arbbf_pa_l <= arbpc1_pcxdp_qsel1_arbbf_pa_l[4]
    pm4_odd_arbpc1_pcxdp_shift_arbbf_px <= arbpc1_pcxdp_shift_arbbf_px[4]
    pm4_odd_arbpc3_pcxdp_grant_arbbf_pa <= arbpc3_pcxdp_grant_arbbf_pa[4]
    pm4_odd_arbpc3_pcxdp_q0_hold_arbbf_pa_l <= arbpc3_pcxdp_q0_hold_arbbf_pa_l[4]
    pm4_odd_arbpc3_pcxdp_qsel0_arbbf_pa <= arbpc3_pcxdp_qsel0_arbbf_pa[4]
    pm4_odd_arbpc3_pcxdp_qsel1_arbbf_pa_l <= arbpc3_pcxdp_qsel1_arbbf_pa_l[4]
    pm4_odd_arbpc3_pcxdp_shift_arbbf_px <= arbpc3_pcxdp_shift_arbbf_px[4]
    pm4_odd_arbpc4_pcxdp_grant_arbbf_pa <= arbpc4_pcxdp_grant_arbbf_pa[4]
    pm4_odd_arbpc4_pcxdp_q0_hold_arbbf_pa_l <= arbpc4_pcxdp_q0_hold_arbbf_pa_l[4]
    pm4_odd_arbpc4_pcxdp_qsel0_arbbf_pa <= arbpc4_pcxdp_qsel0_arbbf_pa[4]
    pm4_odd_arbpc4_pcxdp_qsel1_arbbf_pa_l <= arbpc4_pcxdp_qsel1_arbbf_pa_l[4]
    pm4_odd_arbpc4_pcxdp_shift_arbbf_px <= arbpc4_pcxdp_shift_arbbf_px[4]
    spc0_pcx_req_bufpt_pq_l <= pt0_out0_l
    pcx_spc0_grant_px <= pt0_pcx_spc_grant_px
    spc1_pcx_req_bufpt_pq_l <= pt1_out0_l
    pcx_spc1_grant_px <= pt1_pcx_spc_grant_px
    spc2_pcx_req_bufpt_pq_l <= pt2_out0_l
    pcx_spc2_grant_px <= pt2_pcx_spc_grant_px
    spc5_pcx_req_bufpt_pq_l <= pt5_out0_l
    pcx_spc5_grant_px <= pt5_pcx_spc_grant_px
    spc6_pcx_req_bufpt_pq_l <= pt6_out0_l
    pcx_spc6_grant_px <= pt6_pcx_spc_grant_px
    spc7_pcx_req_bufpt_pq_l <= pt7_out0_l
    pcx_spc7_grant_px <= pt7_pcx_spc_grant_px
    spc3_pcx_req_bufpt1_pq <= pt3_out0
    pcx_spc3_grant_px <= pt3_pcx_spc_grant_px
    spc4_pcx_req_bufpt1_pq <= pt4_out0
    pcx_spc4_grant_px <= pt4_pcx_spc_grant_px
    pcx_spc0_grant_bufp0_pa <= p0_pcx_spc0_grant_bufp0_pa
    spc0_pcx_req_bufp0_pq <= p0_spc0_pcx_req_bufp0_pq
    spc1_pcx_req_bufp0_pq <= p0_spc1_pcx_req_bufp0_pq
    p0_even_arbpc0_pcxdp_grant_bufp1_pa_l <= arbpc0_pcxdp_grant_bufp1_pa_l[0]
    p0_even_arbpc0_pcxdp_q0_hold_bufp1_pa <= arbpc0_pcxdp_q0_hold_bufp1_pa[0]
    p0_even_arbpc0_pcxdp_qsel0_bufp1_pa_l <= arbpc0_pcxdp_qsel0_bufp1_pa_l[0]
    p0_even_arbpc0_pcxdp_qsel1_bufp1_pa <= arbpc0_pcxdp_qsel1_bufp1_pa[0]
    p0_even_arbpc0_pcxdp_shift_bufp1_px_l <= arbpc0_pcxdp_shift_bufp1_px_l[0]
    p0_even_arbpc2_pcxdp_grant_bufp1_pa_l <= arbpc2_pcxdp_grant_bufp1_pa_l[0]
    p0_even_arbpc2_pcxdp_q0_hold_bufp1_pa <= arbpc2_pcxdp_q0_hold_bufp1_pa[0]
    p0_even_arbpc2_pcxdp_qsel0_bufp1_pa_l <= arbpc2_pcxdp_qsel0_bufp1_pa_l[0]
    p0_even_arbpc2_pcxdp_qsel1_bufp1_pa <= arbpc2_pcxdp_qsel1_bufp1_pa[0]
    p0_even_arbpc2_pcxdp_shift_bufp1_px_l <= arbpc2_pcxdp_shift_bufp1_px_l[0]
    p0_odd_arbpc1_pcxdp_grant_bufp1_pa_l <= arbpc1_pcxdp_grant_bufp1_pa_l[0]
    p0_odd_arbpc1_pcxdp_q0_hold_bufp1_pa <= arbpc1_pcxdp_q0_hold_bufp1_pa[0]
    p0_odd_arbpc1_pcxdp_qsel0_bufp1_pa_l <= arbpc1_pcxdp_qsel0_bufp1_pa_l[0]
    p0_odd_arbpc1_pcxdp_qsel1_bufp1_pa <= arbpc1_pcxdp_qsel1_bufp1_pa[0]
    p0_odd_arbpc1_pcxdp_shift_bufp1_px_l <= arbpc1_pcxdp_shift_bufp1_px_l[0]
    p0_odd_arbpc3_pcxdp_grant_bufp1_pa_l <= arbpc3_pcxdp_grant_bufp1_pa_l[0]
    p0_odd_arbpc3_pcxdp_q0_hold_bufp1_pa <= arbpc3_pcxdp_q0_hold_bufp1_pa[0]
    p0_odd_arbpc3_pcxdp_qsel0_bufp1_pa_l <= arbpc3_pcxdp_qsel0_bufp1_pa_l[0]
    p0_odd_arbpc3_pcxdp_qsel1_bufp1_pa <= arbpc3_pcxdp_qsel1_bufp1_pa[0]
    p0_odd_arbpc3_pcxdp_shift_bufp1_px_l <= arbpc3_pcxdp_shift_bufp1_px_l[0]
    p0_odd_arbpc4_pcxdp_grant_bufp1_pa_l <= arbpc4_pcxdp_grant_bufp1_pa_l[0]
    p0_odd_arbpc4_pcxdp_q0_hold_bufp1_pa <= arbpc4_pcxdp_q0_hold_bufp1_pa[0]
    p0_odd_arbpc4_pcxdp_qsel0_bufp1_pa_l <= arbpc4_pcxdp_qsel0_bufp1_pa_l[0]
    p0_odd_arbpc4_pcxdp_qsel1_bufp1_pa <= arbpc4_pcxdp_qsel1_bufp1_pa[0]
    p0_odd_arbpc4_pcxdp_shift_bufp1_px_l <= arbpc4_pcxdp_shift_bufp1_px_l[0]
    spc0_pcx_req_bufp1_pq <= p1_spc0_pcx_req_bufp1_pq
    spc1_pcx_req_bufp1_pq <= p1_spc1_pcx_req_bufp1_pq
    spc2_pcx_req_bufp1_pq <= p1_spc2_pcx_req_bufp1_pq
    spc3_pcx_req_bufp1_pq <= p1_spc3_pcx_req_bufp1_pq
    spc4_pcx_req_bufp1_pq <= p1_spc4_pcx_req_bufp1_pq
    pcx_spc0_grant_bufp1_pa_l <= p1_pcx_spc0_grant_bufp1_pa_l
    pcx_spc1_grant_bufp1_pa_l <= p1_pcx_spc1_grant_bufp1_pa_l
    pcx_spc2_grant_bufp1_pa_l <= p1_pcx_spc2_grant_bufp1_pa_l
    arbpc0_pcxdp_grant_bufp1_pa_l <= p1_arbpc0_pcxdp_grant_bufp1_pa_l
    arbpc0_pcxdp_q0_hold_bufp1_pa <= p1_arbpc0_pcxdp_q0_hold_bufp1_pa
    arbpc0_pcxdp_qsel0_bufp1_pa_l <= p1_arbpc0_pcxdp_qsel0_bufp1_pa_l
    arbpc0_pcxdp_qsel1_bufp1_pa <= p1_arbpc0_pcxdp_qsel1_bufp1_pa
    arbpc0_pcxdp_shift_bufp1_px_l <= p1_arbpc0_pcxdp_shift_bufp1_px_l
    arbpc1_pcxdp_grant_bufp1_pa_l <= p1_arbpc1_pcxdp_grant_bufp1_pa_l
    arbpc1_pcxdp_q0_hold_bufp1_pa <= p1_arbpc1_pcxdp_q0_hold_bufp1_pa
    arbpc1_pcxdp_qsel0_bufp1_pa_l <= p1_arbpc1_pcxdp_qsel0_bufp1_pa_l
    arbpc1_pcxdp_qsel1_bufp1_pa <= p1_arbpc1_pcxdp_qsel1_bufp1_pa
    arbpc1_pcxdp_shift_bufp1_px_l <= p1_arbpc1_pcxdp_shift_bufp1_px_l
    arbpc2_pcxdp_grant_bufp1_pa_l <= p1_arbpc2_pcxdp_grant_bufp1_pa_l
    arbpc2_pcxdp_q0_hold_bufp1_pa <= p1_arbpc2_pcxdp_q0_hold_bufp1_pa
    arbpc2_pcxdp_qsel0_bufp1_pa_l <= p1_arbpc2_pcxdp_qsel0_bufp1_pa_l
    arbpc2_pcxdp_qsel1_bufp1_pa <= p1_arbpc2_pcxdp_qsel1_bufp1_pa
    arbpc2_pcxdp_shift_bufp1_px_l <= p1_arbpc2_pcxdp_shift_bufp1_px_l
    arbpc3_pcxdp_grant_bufp1_pa_l <= p1_arbpc3_pcxdp_grant_bufp1_pa_l
    arbpc3_pcxdp_q0_hold_bufp1_pa <= p1_arbpc3_pcxdp_q0_hold_bufp1_pa
    arbpc3_pcxdp_qsel0_bufp1_pa_l <= p1_arbpc3_pcxdp_qsel0_bufp1_pa_l
    arbpc3_pcxdp_qsel1_bufp1_pa <= p1_arbpc3_pcxdp_qsel1_bufp1_pa
    arbpc3_pcxdp_shift_bufp1_px_l <= p1_arbpc3_pcxdp_shift_bufp1_px_l
    arbpc4_pcxdp_grant_bufp1_pa_l <= p1_arbpc4_pcxdp_grant_bufp1_pa_l
    arbpc4_pcxdp_q0_hold_bufp1_pa <= p1_arbpc4_pcxdp_q0_hold_bufp1_pa
    arbpc4_pcxdp_qsel0_bufp1_pa_l <= p1_arbpc4_pcxdp_qsel0_bufp1_pa_l
    arbpc4_pcxdp_qsel1_bufp1_pa <= p1_arbpc4_pcxdp_qsel1_bufp1_pa
    arbpc4_pcxdp_shift_bufp1_px_l <= p1_arbpc4_pcxdp_shift_bufp1_px_l
    p1_arbpc0_pcxdp_grant_arbbf_pa <= arbpc0_pcxdp_grant_arbbf_pa[2..0]
    p1_arbpc0_pcxdp_q0_hold_arbbf_pa_l <= arbpc0_pcxdp_q0_hold_arbbf_pa_l[2..0]
    p1_arbpc0_pcxdp_qsel0_arbbf_pa <= arbpc0_pcxdp_qsel0_arbbf_pa[2..0]
    p1_arbpc0_pcxdp_qsel1_arbbf_pa_l <= arbpc0_pcxdp_qsel1_arbbf_pa_l[2..0]
    p1_arbpc0_pcxdp_shift_arbbf_px <= arbpc0_pcxdp_shift_arbbf_px[2..0]
    p1_arbpc1_pcxdp_grant_arbbf_pa <= arbpc1_pcxdp_grant_arbbf_pa[2..0]
    p1_arbpc1_pcxdp_q0_hold_arbbf_pa_l <= arbpc1_pcxdp_q0_hold_arbbf_pa_l[2..0]
    p1_arbpc1_pcxdp_qsel0_arbbf_pa <= arbpc1_pcxdp_qsel0_arbbf_pa[2..0]
    p1_arbpc1_pcxdp_qsel1_arbbf_pa_l <= arbpc1_pcxdp_qsel1_arbbf_pa_l[2..0]
    p1_arbpc1_pcxdp_shift_arbbf_px <= arbpc1_pcxdp_shift_arbbf_px[2..0]
    p1_arbpc2_pcxdp_grant_arbbf_pa <= arbpc2_pcxdp_grant_arbbf_pa[2..0]
    p1_arbpc2_pcxdp_q0_hold_arbbf_pa_l <= arbpc2_pcxdp_q0_hold_arbbf_pa_l[2..0]
    p1_arbpc2_pcxdp_qsel0_arbbf_pa <= arbpc2_pcxdp_qsel0_arbbf_pa[2..0]
    p1_arbpc2_pcxdp_qsel1_arbbf_pa_l <= arbpc2_pcxdp_qsel1_arbbf_pa_l[2..0]
    p1_arbpc2_pcxdp_shift_arbbf_px <= arbpc2_pcxdp_shift_arbbf_px[2..0]
    p1_arbpc3_pcxdp_grant_arbbf_pa <= arbpc3_pcxdp_grant_arbbf_pa[2..0]
    p1_arbpc3_pcxdp_q0_hold_arbbf_pa_l <= arbpc3_pcxdp_q0_hold_arbbf_pa_l[2..0]
    p1_arbpc3_pcxdp_qsel0_arbbf_pa <= arbpc3_pcxdp_qsel0_arbbf_pa[2..0]
    p1_arbpc3_pcxdp_qsel1_arbbf_pa_l <= arbpc3_pcxdp_qsel1_arbbf_pa_l[2..0]
    p1_arbpc3_pcxdp_shift_arbbf_px <= arbpc3_pcxdp_shift_arbbf_px[2..0]
    p1_arbpc4_pcxdp_grant_arbbf_pa <= arbpc4_pcxdp_grant_arbbf_pa[2..0]
    p1_arbpc4_pcxdp_q0_hold_arbbf_pa_l <= arbpc4_pcxdp_q0_hold_arbbf_pa_l[2..0]
    p1_arbpc4_pcxdp_qsel0_arbbf_pa <= arbpc4_pcxdp_qsel0_arbbf_pa[2..0]
    p1_arbpc4_pcxdp_qsel1_arbbf_pa_l <= arbpc4_pcxdp_qsel1_arbbf_pa_l[2..0]
    p1_arbpc4_pcxdp_shift_arbbf_px <= arbpc4_pcxdp_shift_arbbf_px[2..0]
    pcx_spc1_grant_bufpdl_pa <= pdl1_pcx_spc_grant_bufpdl_pa
    pcx_spc2_grant_bufpdl_pa <= pdl2_pcx_spc_grant_bufpdl_pa
    pdl1_even_arbpc0_pcxdp_grant_bufp1_pa_l <= arbpc0_pcxdp_grant_bufp1_pa_l[1]
    pdl1_even_arbpc0_pcxdp_q0_hold_bufp1_pa <= arbpc0_pcxdp_q0_hold_bufp1_pa[1]
    pdl1_even_arbpc0_pcxdp_qsel0_bufp1_pa_l <= arbpc0_pcxdp_qsel0_bufp1_pa_l[1]
    pdl1_even_arbpc0_pcxdp_qsel1_bufp1_pa <= arbpc0_pcxdp_qsel1_bufp1_pa[1]
    pdl1_even_arbpc0_pcxdp_shift_bufp1_px_l <= arbpc0_pcxdp_shift_bufp1_px_l[1]
    pdl1_even_arbpc2_pcxdp_grant_bufp1_pa_l <= arbpc2_pcxdp_grant_bufp1_pa_l[1]
    pdl1_even_arbpc2_pcxdp_q0_hold_bufp1_pa <= arbpc2_pcxdp_q0_hold_bufp1_pa[1]
    pdl1_even_arbpc2_pcxdp_qsel0_bufp1_pa_l <= arbpc2_pcxdp_qsel0_bufp1_pa_l[1]
    pdl1_even_arbpc2_pcxdp_qsel1_bufp1_pa <= arbpc2_pcxdp_qsel1_bufp1_pa[1]
    pdl1_even_arbpc2_pcxdp_shift_bufp1_px_l <= arbpc2_pcxdp_shift_bufp1_px_l[1]
    pdl2_even_arbpc0_pcxdp_grant_bufp1_pa_l <= arbpc0_pcxdp_grant_bufp1_pa_l[2]
    pdl2_even_arbpc0_pcxdp_q0_hold_bufp1_pa <= arbpc0_pcxdp_q0_hold_bufp1_pa[2]
    pdl2_even_arbpc0_pcxdp_qsel0_bufp1_pa_l <= arbpc0_pcxdp_qsel0_bufp1_pa_l[2]
    pdl2_even_arbpc0_pcxdp_qsel1_bufp1_pa <= arbpc0_pcxdp_qsel1_bufp1_pa[2]
    pdl2_even_arbpc0_pcxdp_shift_bufp1_px_l <= arbpc0_pcxdp_shift_bufp1_px_l[2]
    pdl2_even_arbpc2_pcxdp_grant_bufp1_pa_l <= arbpc2_pcxdp_grant_bufp1_pa_l[2]
    pdl2_even_arbpc2_pcxdp_q0_hold_bufp1_pa <= arbpc2_pcxdp_q0_hold_bufp1_pa[2]
    pdl2_even_arbpc2_pcxdp_qsel0_bufp1_pa_l <= arbpc2_pcxdp_qsel0_bufp1_pa_l[2]
    pdl2_even_arbpc2_pcxdp_qsel1_bufp1_pa <= arbpc2_pcxdp_qsel1_bufp1_pa[2]
    pdl2_even_arbpc2_pcxdp_shift_bufp1_px_l <= arbpc2_pcxdp_shift_bufp1_px_l[2]
    pdl1_odd_arbpc1_pcxdp_grant_bufp1_pa_l <= arbpc1_pcxdp_grant_bufp1_pa_l[1]
    pdl1_odd_arbpc1_pcxdp_q0_hold_bufp1_pa <= arbpc1_pcxdp_q0_hold_bufp1_pa[1]
    pdl1_odd_arbpc1_pcxdp_qsel0_bufp1_pa_l <= arbpc1_pcxdp_qsel0_bufp1_pa_l[1]
    pdl1_odd_arbpc1_pcxdp_qsel1_bufp1_pa <= arbpc1_pcxdp_qsel1_bufp1_pa[1]
    pdl1_odd_arbpc1_pcxdp_shift_bufp1_px_l <= arbpc1_pcxdp_shift_bufp1_px_l[1]
    pdl1_odd_arbpc3_pcxdp_grant_bufp1_pa_l <= arbpc3_pcxdp_grant_bufp1_pa_l[1]
    pdl1_odd_arbpc3_pcxdp_q0_hold_bufp1_pa <= arbpc3_pcxdp_q0_hold_bufp1_pa[1]
    pdl1_odd_arbpc3_pcxdp_qsel0_bufp1_pa_l <= arbpc3_pcxdp_qsel0_bufp1_pa_l[1]
    pdl1_odd_arbpc3_pcxdp_qsel1_bufp1_pa <= arbpc3_pcxdp_qsel1_bufp1_pa[1]
    pdl1_odd_arbpc3_pcxdp_shift_bufp1_px_l <= arbpc3_pcxdp_shift_bufp1_px_l[1]
    pdl1_odd_arbpc4_pcxdp_grant_bufp1_pa_l <= arbpc4_pcxdp_grant_bufp1_pa_l[1]
    pdl1_odd_arbpc4_pcxdp_q0_hold_bufp1_pa <= arbpc4_pcxdp_q0_hold_bufp1_pa[1]
    pdl1_odd_arbpc4_pcxdp_qsel0_bufp1_pa_l <= arbpc4_pcxdp_qsel0_bufp1_pa_l[1]
    pdl1_odd_arbpc4_pcxdp_qsel1_bufp1_pa <= arbpc4_pcxdp_qsel1_bufp1_pa[1]
    pdl1_odd_arbpc4_pcxdp_shift_bufp1_px_l <= arbpc4_pcxdp_shift_bufp1_px_l[1]
    pdl2_odd_arbpc1_pcxdp_grant_bufp1_pa_l <= arbpc1_pcxdp_grant_bufp1_pa_l[2]
    pdl2_odd_arbpc1_pcxdp_q0_hold_bufp1_pa <= arbpc1_pcxdp_q0_hold_bufp1_pa[2]
    pdl2_odd_arbpc1_pcxdp_qsel0_bufp1_pa_l <= arbpc1_pcxdp_qsel0_bufp1_pa_l[2]
    pdl2_odd_arbpc1_pcxdp_qsel1_bufp1_pa <= arbpc1_pcxdp_qsel1_bufp1_pa[2]
    pdl2_odd_arbpc1_pcxdp_shift_bufp1_px_l <= arbpc1_pcxdp_shift_bufp1_px_l[2]
    pdl2_odd_arbpc3_pcxdp_grant_bufp1_pa_l <= arbpc3_pcxdp_grant_bufp1_pa_l[2]
    pdl2_odd_arbpc3_pcxdp_q0_hold_bufp1_pa <= arbpc3_pcxdp_q0_hold_bufp1_pa[2]
    pdl2_odd_arbpc3_pcxdp_qsel0_bufp1_pa_l <= arbpc3_pcxdp_qsel0_bufp1_pa_l[2]
    pdl2_odd_arbpc3_pcxdp_qsel1_bufp1_pa <= arbpc3_pcxdp_qsel1_bufp1_pa[2]
    pdl2_odd_arbpc3_pcxdp_shift_bufp1_px_l <= arbpc3_pcxdp_shift_bufp1_px_l[2]
    pdl2_odd_arbpc4_pcxdp_grant_bufp1_pa_l <= arbpc4_pcxdp_grant_bufp1_pa_l[2]
    pdl2_odd_arbpc4_pcxdp_q0_hold_bufp1_pa <= arbpc4_pcxdp_q0_hold_bufp1_pa[2]
    pdl2_odd_arbpc4_pcxdp_qsel0_bufp1_pa_l <= arbpc4_pcxdp_qsel0_bufp1_pa_l[2]
    pdl2_odd_arbpc4_pcxdp_qsel1_bufp1_pa <= arbpc4_pcxdp_qsel1_bufp1_pa[2]
    pdl2_odd_arbpc4_pcxdp_shift_bufp1_px_l <= arbpc4_pcxdp_shift_bufp1_px_l[2]
    spc7_pcx_req_bufp3_pq <= p3_spc7_pcx_req_bufp3_pq
    spc6_pcx_req_bufp3_pq <= p3_spc6_pcx_req_bufp3_pq
    spc5_pcx_req_bufp3_pq <= p3_spc5_pcx_req_bufp3_pq
    pcx_spc5_grant_bufp3_pa_l <= p3_pcx_spc5_grant_bufp3_pa_l
    pcx_spc6_grant_bufp3_pa_l <= p3_pcx_spc6_grant_bufp3_pa_l
    pcx_spc7_grant_bufp3_pa_l <= p3_pcx_spc7_grant_bufp3_pa_l
    arbpc0_pcxdp_grant_bufp3_pa_l <= p3_arbpc0_pcxdp_grant_bufp3_pa_l
    arbpc0_pcxdp_q0_hold_bufp3_pa <= p3_arbpc0_pcxdp_q0_hold_bufp3_pa
    arbpc0_pcxdp_qsel0_bufp3_pa_l <= p3_arbpc0_pcxdp_qsel0_bufp3_pa_l
    arbpc0_pcxdp_qsel1_bufp3_pa <= p3_arbpc0_pcxdp_qsel1_bufp3_pa
    arbpc0_pcxdp_shift_bufp3_px_l <= p3_arbpc0_pcxdp_shift_bufp3_px_l
    arbpc1_pcxdp_grant_bufp3_pa_l <= p3_arbpc1_pcxdp_grant_bufp3_pa_l
    arbpc1_pcxdp_q0_hold_bufp3_pa <= p3_arbpc1_pcxdp_q0_hold_bufp3_pa
    arbpc1_pcxdp_qsel0_bufp3_pa_l <= p3_arbpc1_pcxdp_qsel0_bufp3_pa_l
    arbpc1_pcxdp_qsel1_bufp3_pa <= p3_arbpc1_pcxdp_qsel1_bufp3_pa
    arbpc1_pcxdp_shift_bufp3_px_l <= p3_arbpc1_pcxdp_shift_bufp3_px_l
    arbpc2_pcxdp_grant_bufp3_pa_l <= p3_arbpc2_pcxdp_grant_bufp3_pa_l
    arbpc2_pcxdp_q0_hold_bufp3_pa <= p3_arbpc2_pcxdp_q0_hold_bufp3_pa
    arbpc2_pcxdp_qsel0_bufp3_pa_l <= p3_arbpc2_pcxdp_qsel0_bufp3_pa_l
    arbpc2_pcxdp_qsel1_bufp3_pa <= p3_arbpc2_pcxdp_qsel1_bufp3_pa
    arbpc2_pcxdp_shift_bufp3_px_l <= p3_arbpc2_pcxdp_shift_bufp3_px_l
    arbpc3_pcxdp_grant_bufp3_pa_l <= p3_arbpc3_pcxdp_grant_bufp3_pa_l
    arbpc3_pcxdp_q0_hold_bufp3_pa <= p3_arbpc3_pcxdp_q0_hold_bufp3_pa
    arbpc3_pcxdp_qsel0_bufp3_pa_l <= p3_arbpc3_pcxdp_qsel0_bufp3_pa_l
    arbpc3_pcxdp_qsel1_bufp3_pa <= p3_arbpc3_pcxdp_qsel1_bufp3_pa
    arbpc3_pcxdp_shift_bufp3_px_l <= p3_arbpc3_pcxdp_shift_bufp3_px_l
    arbpc4_pcxdp_grant_bufp3_pa_l <= p3_arbpc4_pcxdp_grant_bufp3_pa_l
    arbpc4_pcxdp_q0_hold_bufp3_pa <= p3_arbpc4_pcxdp_q0_hold_bufp3_pa
    arbpc4_pcxdp_qsel0_bufp3_pa_l <= p3_arbpc4_pcxdp_qsel0_bufp3_pa_l
    arbpc4_pcxdp_qsel1_bufp3_pa <= p3_arbpc4_pcxdp_qsel1_bufp3_pa
    arbpc4_pcxdp_shift_bufp3_px_l <= p3_arbpc4_pcxdp_shift_bufp3_px_l
    p3_arbpc0_pcxdp_grant_arbbf_pa <= arbpc0_pcxdp_grant_arbbf_pa[7..5]
    p3_arbpc0_pcxdp_q0_hold_arbbf_pa_l <= arbpc0_pcxdp_q0_hold_arbbf_pa_l[7..5]
    p3_arbpc0_pcxdp_qsel0_arbbf_pa <= arbpc0_pcxdp_qsel0_arbbf_pa[7..5]
    p3_arbpc0_pcxdp_qsel1_arbbf_pa_l <= arbpc0_pcxdp_qsel1_arbbf_pa_l[7..5]
    p3_arbpc0_pcxdp_shift_arbbf_px <= arbpc0_pcxdp_shift_arbbf_px[7..5]
    p3_arbpc1_pcxdp_grant_arbbf_pa <= arbpc1_pcxdp_grant_arbbf_pa[7..5]
    p3_arbpc1_pcxdp_q0_hold_arbbf_pa_l <= arbpc1_pcxdp_q0_hold_arbbf_pa_l[7..5]
    p3_arbpc1_pcxdp_qsel0_arbbf_pa <= arbpc1_pcxdp_qsel0_arbbf_pa[7..5]
    p3_arbpc1_pcxdp_qsel1_arbbf_pa_l <= arbpc1_pcxdp_qsel1_arbbf_pa_l[7..5]
    p3_arbpc1_pcxdp_shift_arbbf_px <= arbpc1_pcxdp_shift_arbbf_px[7..5]
    p3_arbpc2_pcxdp_grant_arbbf_pa <= arbpc2_pcxdp_grant_arbbf_pa[7..5]
    p3_arbpc2_pcxdp_q0_hold_arbbf_pa_l <= arbpc2_pcxdp_q0_hold_arbbf_pa_l[7..5]
    p3_arbpc2_pcxdp_qsel0_arbbf_pa <= arbpc2_pcxdp_qsel0_arbbf_pa[7..5]
    p3_arbpc2_pcxdp_qsel1_arbbf_pa_l <= arbpc2_pcxdp_qsel1_arbbf_pa_l[7..5]
    p3_arbpc2_pcxdp_shift_arbbf_px <= arbpc2_pcxdp_shift_arbbf_px[7..5]
    p3_arbpc3_pcxdp_grant_arbbf_pa <= arbpc3_pcxdp_grant_arbbf_pa[7..5]
    p3_arbpc3_pcxdp_q0_hold_arbbf_pa_l <= arbpc3_pcxdp_q0_hold_arbbf_pa_l[7..5]
    p3_arbpc3_pcxdp_qsel0_arbbf_pa <= arbpc3_pcxdp_qsel0_arbbf_pa[7..5]
    p3_arbpc3_pcxdp_qsel1_arbbf_pa_l <= arbpc3_pcxdp_qsel1_arbbf_pa_l[7..5]
    p3_arbpc3_pcxdp_shift_arbbf_px <= arbpc3_pcxdp_shift_arbbf_px[7..5]
    p3_arbpc4_pcxdp_grant_arbbf_pa <= arbpc4_pcxdp_grant_arbbf_pa[7..5]
    p3_arbpc4_pcxdp_q0_hold_arbbf_pa_l <= arbpc4_pcxdp_q0_hold_arbbf_pa_l[7..5]
    p3_arbpc4_pcxdp_qsel0_arbbf_pa <= arbpc4_pcxdp_qsel0_arbbf_pa[7..5]
    p3_arbpc4_pcxdp_qsel1_arbbf_pa_l <= arbpc4_pcxdp_qsel1_arbbf_pa_l[7..5]
    p3_arbpc4_pcxdp_shift_arbbf_px <= arbpc4_pcxdp_shift_arbbf_px[7..5]
    pcx_spc5_grant_bufpdr_pa <= pdr5_pcx_spc_grant_bufpdr_pa
    pcx_spc6_grant_bufpdr_pa <= pdr6_pcx_spc_grant_bufpdr_pa
    pdr5_even_arbpc0_pcxdp_grant_bufp3_pa_l <= arbpc0_pcxdp_grant_bufp3_pa_l[0]
    pdr5_even_arbpc0_pcxdp_q0_hold_bufp3_pa <= arbpc0_pcxdp_q0_hold_bufp3_pa[0]
    pdr5_even_arbpc0_pcxdp_qsel0_bufp3_pa_l <= arbpc0_pcxdp_qsel0_bufp3_pa_l[0]
    pdr5_even_arbpc0_pcxdp_qsel1_bufp3_pa <= arbpc0_pcxdp_qsel1_bufp3_pa[0]
    pdr5_even_arbpc0_pcxdp_shift_bufp3_px_l <= arbpc0_pcxdp_shift_bufp3_px_l[0]
    pdr5_even_arbpc2_pcxdp_grant_bufp3_pa_l <= arbpc2_pcxdp_grant_bufp3_pa_l[0]
    pdr5_even_arbpc2_pcxdp_q0_hold_bufp3_pa <= arbpc2_pcxdp_q0_hold_bufp3_pa[0]
    pdr5_even_arbpc2_pcxdp_qsel0_bufp3_pa_l <= arbpc2_pcxdp_qsel0_bufp3_pa_l[0]
    pdr5_even_arbpc2_pcxdp_qsel1_bufp3_pa <= arbpc2_pcxdp_qsel1_bufp3_pa[0]
    pdr5_even_arbpc2_pcxdp_shift_bufp3_px_l <= arbpc2_pcxdp_shift_bufp3_px_l[0]
    pdr6_even_arbpc0_pcxdp_grant_bufp3_pa_l <= arbpc0_pcxdp_grant_bufp3_pa_l[1]
    pdr6_even_arbpc0_pcxdp_q0_hold_bufp3_pa <= arbpc0_pcxdp_q0_hold_bufp3_pa[1]
    pdr6_even_arbpc0_pcxdp_qsel0_bufp3_pa_l <= arbpc0_pcxdp_qsel0_bufp3_pa_l[1]
    pdr6_even_arbpc0_pcxdp_qsel1_bufp3_pa <= arbpc0_pcxdp_qsel1_bufp3_pa[1]
    pdr6_even_arbpc0_pcxdp_shift_bufp3_px_l <= arbpc0_pcxdp_shift_bufp3_px_l[1]
    pdr6_even_arbpc2_pcxdp_grant_bufp3_pa_l <= arbpc2_pcxdp_grant_bufp3_pa_l[1]
    pdr6_even_arbpc2_pcxdp_q0_hold_bufp3_pa <= arbpc2_pcxdp_q0_hold_bufp3_pa[1]
    pdr6_even_arbpc2_pcxdp_qsel0_bufp3_pa_l <= arbpc2_pcxdp_qsel0_bufp3_pa_l[1]
    pdr6_even_arbpc2_pcxdp_qsel1_bufp3_pa <= arbpc2_pcxdp_qsel1_bufp3_pa[1]
    pdr6_even_arbpc2_pcxdp_shift_bufp3_px_l <= arbpc2_pcxdp_shift_bufp3_px_l[1]
    pdr5_odd_arbpc1_pcxdp_grant_bufp3_pa_l <= arbpc1_pcxdp_grant_bufp3_pa_l[0]
    pdr5_odd_arbpc1_pcxdp_q0_hold_bufp3_pa <= arbpc1_pcxdp_q0_hold_bufp3_pa[0]
    pdr5_odd_arbpc1_pcxdp_qsel0_bufp3_pa_l <= arbpc1_pcxdp_qsel0_bufp3_pa_l[0]
    pdr5_odd_arbpc1_pcxdp_qsel1_bufp3_pa <= arbpc1_pcxdp_qsel1_bufp3_pa[0]
    pdr5_odd_arbpc1_pcxdp_shift_bufp3_px_l <= arbpc1_pcxdp_shift_bufp3_px_l[0]
    pdr5_odd_arbpc3_pcxdp_grant_bufp3_pa_l <= arbpc3_pcxdp_grant_bufp3_pa_l[0]
    pdr5_odd_arbpc3_pcxdp_q0_hold_bufp3_pa <= arbpc3_pcxdp_q0_hold_bufp3_pa[0]
    pdr5_odd_arbpc3_pcxdp_qsel0_bufp3_pa_l <= arbpc3_pcxdp_qsel0_bufp3_pa_l[0]
    pdr5_odd_arbpc3_pcxdp_qsel1_bufp3_pa <= arbpc3_pcxdp_qsel1_bufp3_pa[0]
    pdr5_odd_arbpc3_pcxdp_shift_bufp3_px_l <= arbpc3_pcxdp_shift_bufp3_px_l[0]
    pdr5_odd_arbpc4_pcxdp_grant_bufp3_pa_l <= arbpc4_pcxdp_grant_bufp3_pa_l[0]
    pdr5_odd_arbpc4_pcxdp_q0_hold_bufp3_pa <= arbpc4_pcxdp_q0_hold_bufp3_pa[0]
    pdr5_odd_arbpc4_pcxdp_qsel0_bufp3_pa_l <= arbpc4_pcxdp_qsel0_bufp3_pa_l[0]
    pdr5_odd_arbpc4_pcxdp_qsel1_bufp3_pa <= arbpc4_pcxdp_qsel1_bufp3_pa[0]
    pdr5_odd_arbpc4_pcxdp_shift_bufp3_px_l <= arbpc4_pcxdp_shift_bufp3_px_l[0]
    pdr6_odd_arbpc1_pcxdp_grant_bufp3_pa_l <= arbpc1_pcxdp_grant_bufp3_pa_l[1]
    pdr6_odd_arbpc1_pcxdp_q0_hold_bufp3_pa <= arbpc1_pcxdp_q0_hold_bufp3_pa[1]
    pdr6_odd_arbpc1_pcxdp_qsel0_bufp3_pa_l <= arbpc1_pcxdp_qsel0_bufp3_pa_l[1]
    pdr6_odd_arbpc1_pcxdp_qsel1_bufp3_pa <= arbpc1_pcxdp_qsel1_bufp3_pa[1]
    pdr6_odd_arbpc1_pcxdp_shift_bufp3_px_l <= arbpc1_pcxdp_shift_bufp3_px_l[1]
    pdr6_odd_arbpc3_pcxdp_grant_bufp3_pa_l <= arbpc3_pcxdp_grant_bufp3_pa_l[1]
    pdr6_odd_arbpc3_pcxdp_q0_hold_bufp3_pa <= arbpc3_pcxdp_q0_hold_bufp3_pa[1]
    pdr6_odd_arbpc3_pcxdp_qsel0_bufp3_pa_l <= arbpc3_pcxdp_qsel0_bufp3_pa_l[1]
    pdr6_odd_arbpc3_pcxdp_qsel1_bufp3_pa <= arbpc3_pcxdp_qsel1_bufp3_pa[1]
    pdr6_odd_arbpc3_pcxdp_shift_bufp3_px_l <= arbpc3_pcxdp_shift_bufp3_px_l[1]
    pdr6_odd_arbpc4_pcxdp_grant_bufp3_pa_l <= arbpc4_pcxdp_grant_bufp3_pa_l[1]
    pdr6_odd_arbpc4_pcxdp_q0_hold_bufp3_pa <= arbpc4_pcxdp_q0_hold_bufp3_pa[1]
    pdr6_odd_arbpc4_pcxdp_qsel0_bufp3_pa_l <= arbpc4_pcxdp_qsel0_bufp3_pa_l[1]
    pdr6_odd_arbpc4_pcxdp_qsel1_bufp3_pa <= arbpc4_pcxdp_qsel1_bufp3_pa[1]
    pdr6_odd_arbpc4_pcxdp_shift_bufp3_px_l <= arbpc4_pcxdp_shift_bufp3_px_l[1]
    pcx_spc7_grant_bufp4_pa <= p4_pcx_spc7_grant_bufp4_pa
    spc6_pcx_req_bufp4_pq <= p4_spc6_pcx_req_bufp4_pq
    spc7_pcx_req_bufp4_pq <= p4_spc7_pcx_req_bufp4_pq
    p4_even_arbpc0_pcxdp_grant_bufp3_pa_l <= arbpc0_pcxdp_grant_bufp3_pa_l[2]
    p4_even_arbpc0_pcxdp_q0_hold_bufp3_pa <= arbpc0_pcxdp_q0_hold_bufp3_pa[2]
    p4_even_arbpc0_pcxdp_qsel0_bufp3_pa_l <= arbpc0_pcxdp_qsel0_bufp3_pa_l[2]
    p4_even_arbpc0_pcxdp_qsel1_bufp3_pa <= arbpc0_pcxdp_qsel1_bufp3_pa[2]
    p4_even_arbpc0_pcxdp_shift_bufp3_px_l <= arbpc0_pcxdp_shift_bufp3_px_l[2]
    p4_even_arbpc2_pcxdp_grant_bufp3_pa_l <= arbpc2_pcxdp_grant_bufp3_pa_l[2]
    p4_even_arbpc2_pcxdp_q0_hold_bufp3_pa <= arbpc2_pcxdp_q0_hold_bufp3_pa[2]
    p4_even_arbpc2_pcxdp_qsel0_bufp3_pa_l <= arbpc2_pcxdp_qsel0_bufp3_pa_l[2]
    p4_even_arbpc2_pcxdp_qsel1_bufp3_pa <= arbpc2_pcxdp_qsel1_bufp3_pa[2]
    p4_even_arbpc2_pcxdp_shift_bufp3_px_l <= arbpc2_pcxdp_shift_bufp3_px_l[2]
    p4_odd_arbpc1_pcxdp_grant_bufp3_pa_l <= arbpc1_pcxdp_grant_bufp3_pa_l[2]
    p4_odd_arbpc1_pcxdp_q0_hold_bufp3_pa <= arbpc1_pcxdp_q0_hold_bufp3_pa[2]
    p4_odd_arbpc1_pcxdp_qsel0_bufp3_pa_l <= arbpc1_pcxdp_qsel0_bufp3_pa_l[2]
    p4_odd_arbpc1_pcxdp_qsel1_bufp3_pa <= arbpc1_pcxdp_qsel1_bufp3_pa[2]
    p4_odd_arbpc1_pcxdp_shift_bufp3_px_l <= arbpc1_pcxdp_shift_bufp3_px_l[2]
    p4_odd_arbpc3_pcxdp_grant_bufp3_pa_l <= arbpc3_pcxdp_grant_bufp3_pa_l[2]
    p4_odd_arbpc3_pcxdp_q0_hold_bufp3_pa <= arbpc3_pcxdp_q0_hold_bufp3_pa[2]
    p4_odd_arbpc3_pcxdp_qsel0_bufp3_pa_l <= arbpc3_pcxdp_qsel0_bufp3_pa_l[2]
    p4_odd_arbpc3_pcxdp_qsel1_bufp3_pa <= arbpc3_pcxdp_qsel1_bufp3_pa[2]
    p4_odd_arbpc3_pcxdp_shift_bufp3_px_l <= arbpc3_pcxdp_shift_bufp3_px_l[2]
    p4_odd_arbpc4_pcxdp_grant_bufp3_pa_l <= arbpc4_pcxdp_grant_bufp3_pa_l[2]
    p4_odd_arbpc4_pcxdp_q0_hold_bufp3_pa <= arbpc4_pcxdp_q0_hold_bufp3_pa[2]
    p4_odd_arbpc4_pcxdp_qsel0_bufp3_pa_l <= arbpc4_pcxdp_qsel0_bufp3_pa_l[2]
    p4_odd_arbpc4_pcxdp_qsel1_bufp3_pa <= arbpc4_pcxdp_qsel1_bufp3_pa[2]
    p4_odd_arbpc4_pcxdp_shift_bufp3_px_l <= arbpc4_pcxdp_shift_bufp3_px_l[2]
    pcx_scache0_data_px_buf1 <= buf0_1_pcx_scache_data_px
    pcx_scache1_data_px_buf1 <= buf1_1_pcx_scache_data_px
    pcx_scache2_data_px_buf1 <= buf2_1_pcx_scache_data_px
    pcx_scache3_data_px_buf1 <= buf3_1_pcx_scache_data_px
    pcx_scache0_data_buf2_l <= buf0_2_pcx_scache_data_px
    pcx_scache1_data_buf2_l <= buf1_2_pcx_scache_data_px
    pcx_scache2_data_buf2_l <= buf2_2_pcx_scache_data_px
    buf2_2_pcx_scache_data_rdy_arb_px <= lit(0, width: 1)
    pcx_scache3_data_buf2_l <= buf3_2_pcx_scache_data_px
    buf3_2_pcx_scache_data_rdy_arb_px <= lit(0, width: 1)
    pcx_scache0_data_px_buf3 <= buf0_3_pcx_scache_data_px
    pcx_scache1_data_px_buf3 <= buf1_3_pcx_scache_data_px
    pcx_scache2_data_px_buf3 <= buf2_3_pcx_scache_data_px
    pcx_scache3_data_px_buf3 <= buf3_3_pcx_scache_data_px
    pcx_scache0_data_px_buf4_l <= buf0_4_pcx_scache_data_px
    pcx_scache1_data_px_buf4_l <= buf1_4_pcx_scache_data_px
    pcx_scache2_data_px_buf4_l <= buf2_4_pcx_scache_data_px
    pcx_scache3_data_px_buf4_l <= buf3_4_pcx_scache_data_px
    pcx_scache0_data_px2 <= pcx_scache0_dat_px2_pcx_data_px2
    pcx_scache0_dat_px2_pcx_data_rdy_px <= lit(0, width: 1)
    pcx_scache0_dat_px2_pcx_stall_pq <= lit(0, width: 1)
    pcx_scache1_data_px2 <= pcx_scache1_dat_px2_pcx_data_px2
    pcx_scache1_dat_px2_pcx_data_rdy_px <= lit(0, width: 1)
    pcx_scache1_dat_px2_pcx_stall_pq <= lit(0, width: 1)
    pcx_scache2_data_px2 <= pcx_scache2_dat_px2_pcx_data_px2
    pcx_scache2_dat_px2_pcx_data_rdy_px <= lit(0, width: 1)
    pcx_scache2_dat_px2_pcx_stall_pq <= lit(0, width: 1)
    pcx_scache3_data_px2 <= pcx_scache3_dat_px2_pcx_data_px2
    pcx_scache3_dat_px2_pcx_data_rdy_px <= lit(0, width: 1)
    pcx_scache3_dat_px2_pcx_stall_pq <= lit(0, width: 1)
    pcx_fpio_data_px2 <= buffpio_pcx_fpio_data_px
    pcx_fpio_data_ff_px2 <= pcx_fpiodata_px2_pcx_data_px2
    pcx_fpiodata_px2_pcx_stall_pq <= lit(0, width: 1)
    pcx_fpio_data_px_buf_l <= buffpio_inff_pcx_fpio_data_px
    pcx_io_data_px2 <= bufio_outff_spc_pcx_data_buf_pa
    pcx_io_data_ff_px2 <= pcx_iodata_px2_pcx_data_px2
    pcx_io_data_px_buf_l <= bufio_inff_spc_pcx_data_buf_pa
    spc1_pcx_data_buf_pa <= pcx_databuf_pa1_spc_pcx_data_buf_pa
    pcx_databuf_pa1_spc_pcx_data_rdy <= lit(0, width: 1)
    spc3_pcx_data_buf_pa <= pcx_databuf_pa3_spc_pcx_data_buf_pa
    pcx_databuf_pa3_spc_pcx_data_rdy <= lit(0, width: 1)
    spc5_pcx_data_buf_pa <= pcx_databuf_pa5_spc_pcx_data_buf_pa
    pcx_databuf_pa5_spc_pcx_data_rdy <= lit(0, width: 1)
    spc7_pcx_data_buf_pa <= pcx_databuf_pa7_spc_pcx_data_buf_pa
    pcx_databuf_pa7_spc_pcx_data_rdy <= lit(0, width: 1)
    spc0_pcx_data_buf_pa <= pcx_databuf_pa0_spc_pcx_data_buf_pa
    pcx_databuf_pa0_spc_pcx_data_rdy <= lit(0, width: 1)
    spc2_pcx_data_buf_pa <= pcx_databuf_pa2_spc_pcx_data_buf_pa
    pcx_databuf_pa2_spc_pcx_data_rdy <= lit(0, width: 1)
    spc4_pcx_data_buf_pa <= pcx_databuf_pa4_spc_pcx_data_buf_pa
    pcx_databuf_pa4_spc_pcx_data_rdy <= lit(0, width: 1)
    spc6_pcx_data_buf_pa <= pcx_databuf_pa6_spc_pcx_data_buf_pa
    pcx_databuf_pa6_spc_pcx_data_rdy <= lit(0, width: 1)
    arbpc0_pcxdp_grant_pa <= cat(
      p4_even_arbpc0_pcxdp_grant_pa, pdr6_even_arbpc0_pcxdp_grant_pa, pdr5_even_arbpc0_pcxdp_grant_pa,
      pm4_even_arbpc0_pcxdp_grant_pa, pm3_even_arbpc0_pcxdp_grant_pa, pdl2_even_arbpc0_pcxdp_grant_pa,
      pdl1_even_arbpc0_pcxdp_grant_pa, p0_even_arbpc0_pcxdp_grant_pa
    )
    arbpc0_pcxdp_q0_hold_pa_l <= cat(
      p4_even_arbpc0_pcxdp_q0_hold_pa_l, pdr6_even_arbpc0_pcxdp_q0_hold_pa_l,
      pdr5_even_arbpc0_pcxdp_q0_hold_pa_l, pm4_even_arbpc0_pcxdp_q0_hold_pa_l,
      pm3_even_arbpc0_pcxdp_q0_hold_pa_l, pdl2_even_arbpc0_pcxdp_q0_hold_pa_l,
      pdl1_even_arbpc0_pcxdp_q0_hold_pa_l, p0_even_arbpc0_pcxdp_q0_hold_pa_l
    )
    arbpc0_pcxdp_qsel0_pa <= cat(
      p4_even_arbpc0_pcxdp_qsel0_pa, pdr6_even_arbpc0_pcxdp_qsel0_pa, pdr5_even_arbpc0_pcxdp_qsel0_pa,
      pm4_even_arbpc0_pcxdp_qsel0_pa, pm3_even_arbpc0_pcxdp_qsel0_pa, pdl2_even_arbpc0_pcxdp_qsel0_pa,
      pdl1_even_arbpc0_pcxdp_qsel0_pa, p0_even_arbpc0_pcxdp_qsel0_pa
    )
    arbpc0_pcxdp_qsel1_pa_l <= cat(
      p4_even_arbpc0_pcxdp_qsel1_pa_l, pdr6_even_arbpc0_pcxdp_qsel1_pa_l,
      pdr5_even_arbpc0_pcxdp_qsel1_pa_l, pm4_even_arbpc0_pcxdp_qsel1_pa_l,
      pm3_even_arbpc0_pcxdp_qsel1_pa_l, pdl2_even_arbpc0_pcxdp_qsel1_pa_l,
      pdl1_even_arbpc0_pcxdp_qsel1_pa_l, p0_even_arbpc0_pcxdp_qsel1_pa_l
    )
    arbpc0_pcxdp_shift_px <= cat(
      p4_even_arbpc0_pcxdp_shift_px, pdr6_even_arbpc0_pcxdp_shift_px, pdr5_even_arbpc0_pcxdp_shift_px,
      pm4_even_arbpc0_pcxdp_shift_px, pm3_even_arbpc0_pcxdp_shift_px, pdl2_even_arbpc0_pcxdp_shift_px,
      pdl1_even_arbpc0_pcxdp_shift_px, p0_even_arbpc0_pcxdp_shift_px
    )
    arbpc2_pcxdp_grant_pa <= cat(
      p4_even_arbpc2_pcxdp_grant_pa, pdr6_even_arbpc2_pcxdp_grant_pa, pdr5_even_arbpc2_pcxdp_grant_pa,
      pm4_even_arbpc2_pcxdp_grant_pa, pm3_even_arbpc2_pcxdp_grant_pa, pdl2_even_arbpc2_pcxdp_grant_pa,
      pdl1_even_arbpc2_pcxdp_grant_pa, p0_even_arbpc2_pcxdp_grant_pa
    )
    arbpc2_pcxdp_q0_hold_pa_l <= cat(
      p4_even_arbpc2_pcxdp_q0_hold_pa_l, pdr6_even_arbpc2_pcxdp_q0_hold_pa_l,
      pdr5_even_arbpc2_pcxdp_q0_hold_pa_l, pm4_even_arbpc2_pcxdp_q0_hold_pa_l,
      pm3_even_arbpc2_pcxdp_q0_hold_pa_l, pdl2_even_arbpc2_pcxdp_q0_hold_pa_l,
      pdl1_even_arbpc2_pcxdp_q0_hold_pa_l, p0_even_arbpc2_pcxdp_q0_hold_pa_l
    )
    arbpc2_pcxdp_qsel0_pa <= cat(
      p4_even_arbpc2_pcxdp_qsel0_pa, pdr6_even_arbpc2_pcxdp_qsel0_pa, pdr5_even_arbpc2_pcxdp_qsel0_pa,
      pm4_even_arbpc2_pcxdp_qsel0_pa, pm3_even_arbpc2_pcxdp_qsel0_pa, pdl2_even_arbpc2_pcxdp_qsel0_pa,
      pdl1_even_arbpc2_pcxdp_qsel0_pa, p0_even_arbpc2_pcxdp_qsel0_pa
    )
    arbpc2_pcxdp_qsel1_pa_l <= cat(
      p4_even_arbpc2_pcxdp_qsel1_pa_l, pdr6_even_arbpc2_pcxdp_qsel1_pa_l,
      pdr5_even_arbpc2_pcxdp_qsel1_pa_l, pm4_even_arbpc2_pcxdp_qsel1_pa_l,
      pm3_even_arbpc2_pcxdp_qsel1_pa_l, pdl2_even_arbpc2_pcxdp_qsel1_pa_l,
      pdl1_even_arbpc2_pcxdp_qsel1_pa_l, p0_even_arbpc2_pcxdp_qsel1_pa_l
    )
    arbpc2_pcxdp_shift_px <= cat(
      p4_even_arbpc2_pcxdp_shift_px, pdr6_even_arbpc2_pcxdp_shift_px, pdr5_even_arbpc2_pcxdp_shift_px,
      pm4_even_arbpc2_pcxdp_shift_px, pm3_even_arbpc2_pcxdp_shift_px, pdl2_even_arbpc2_pcxdp_shift_px,
      pdl1_even_arbpc2_pcxdp_shift_px, p0_even_arbpc2_pcxdp_shift_px
    )
    arbpc1_pcxdp_grant_pa <= cat(
      p4_odd_arbpc1_pcxdp_grant_pa, pdr6_odd_arbpc1_pcxdp_grant_pa, pdr5_odd_arbpc1_pcxdp_grant_pa,
      pm4_odd_arbpc1_pcxdp_grant_pa, pm3_odd_arbpc1_pcxdp_grant_pa, pdl2_odd_arbpc1_pcxdp_grant_pa,
      pdl1_odd_arbpc1_pcxdp_grant_pa, p0_odd_arbpc1_pcxdp_grant_pa
    )
    arbpc1_pcxdp_q0_hold_pa_l <= cat(
      p4_odd_arbpc1_pcxdp_q0_hold_pa_l, pdr6_odd_arbpc1_pcxdp_q0_hold_pa_l,
      pdr5_odd_arbpc1_pcxdp_q0_hold_pa_l, pm4_odd_arbpc1_pcxdp_q0_hold_pa_l,
      pm3_odd_arbpc1_pcxdp_q0_hold_pa_l, pdl2_odd_arbpc1_pcxdp_q0_hold_pa_l,
      pdl1_odd_arbpc1_pcxdp_q0_hold_pa_l, p0_odd_arbpc1_pcxdp_q0_hold_pa_l
    )
    arbpc1_pcxdp_qsel0_pa <= cat(
      p4_odd_arbpc1_pcxdp_qsel0_pa, pdr6_odd_arbpc1_pcxdp_qsel0_pa, pdr5_odd_arbpc1_pcxdp_qsel0_pa,
      pm4_odd_arbpc1_pcxdp_qsel0_pa, pm3_odd_arbpc1_pcxdp_qsel0_pa, pdl2_odd_arbpc1_pcxdp_qsel0_pa,
      pdl1_odd_arbpc1_pcxdp_qsel0_pa, p0_odd_arbpc1_pcxdp_qsel0_pa
    )
    arbpc1_pcxdp_qsel1_pa_l <= cat(
      p4_odd_arbpc1_pcxdp_qsel1_pa_l, pdr6_odd_arbpc1_pcxdp_qsel1_pa_l,
      pdr5_odd_arbpc1_pcxdp_qsel1_pa_l, pm4_odd_arbpc1_pcxdp_qsel1_pa_l,
      pm3_odd_arbpc1_pcxdp_qsel1_pa_l, pdl2_odd_arbpc1_pcxdp_qsel1_pa_l,
      pdl1_odd_arbpc1_pcxdp_qsel1_pa_l, p0_odd_arbpc1_pcxdp_qsel1_pa_l
    )
    arbpc1_pcxdp_shift_px <= cat(
      p4_odd_arbpc1_pcxdp_shift_px, pdr6_odd_arbpc1_pcxdp_shift_px, pdr5_odd_arbpc1_pcxdp_shift_px,
      pm4_odd_arbpc1_pcxdp_shift_px, pm3_odd_arbpc1_pcxdp_shift_px, pdl2_odd_arbpc1_pcxdp_shift_px,
      pdl1_odd_arbpc1_pcxdp_shift_px, p0_odd_arbpc1_pcxdp_shift_px
    )
    arbpc3_pcxdp_grant_pa <= cat(
      p4_odd_arbpc3_pcxdp_grant_pa, pdr6_odd_arbpc3_pcxdp_grant_pa, pdr5_odd_arbpc3_pcxdp_grant_pa,
      pm4_odd_arbpc3_pcxdp_grant_pa, pm3_odd_arbpc3_pcxdp_grant_pa, pdl2_odd_arbpc3_pcxdp_grant_pa,
      pdl1_odd_arbpc3_pcxdp_grant_pa, p0_odd_arbpc3_pcxdp_grant_pa
    )
    arbpc3_pcxdp_q0_hold_pa_l <= cat(
      p4_odd_arbpc3_pcxdp_q0_hold_pa_l, pdr6_odd_arbpc3_pcxdp_q0_hold_pa_l,
      pdr5_odd_arbpc3_pcxdp_q0_hold_pa_l, pm4_odd_arbpc3_pcxdp_q0_hold_pa_l,
      pm3_odd_arbpc3_pcxdp_q0_hold_pa_l, pdl2_odd_arbpc3_pcxdp_q0_hold_pa_l,
      pdl1_odd_arbpc3_pcxdp_q0_hold_pa_l, p0_odd_arbpc3_pcxdp_q0_hold_pa_l
    )
    arbpc3_pcxdp_qsel0_pa <= cat(
      p4_odd_arbpc3_pcxdp_qsel0_pa, pdr6_odd_arbpc3_pcxdp_qsel0_pa, pdr5_odd_arbpc3_pcxdp_qsel0_pa,
      pm4_odd_arbpc3_pcxdp_qsel0_pa, pm3_odd_arbpc3_pcxdp_qsel0_pa, pdl2_odd_arbpc3_pcxdp_qsel0_pa,
      pdl1_odd_arbpc3_pcxdp_qsel0_pa, p0_odd_arbpc3_pcxdp_qsel0_pa
    )
    arbpc3_pcxdp_qsel1_pa_l <= cat(
      p4_odd_arbpc3_pcxdp_qsel1_pa_l, pdr6_odd_arbpc3_pcxdp_qsel1_pa_l,
      pdr5_odd_arbpc3_pcxdp_qsel1_pa_l, pm4_odd_arbpc3_pcxdp_qsel1_pa_l,
      pm3_odd_arbpc3_pcxdp_qsel1_pa_l, pdl2_odd_arbpc3_pcxdp_qsel1_pa_l,
      pdl1_odd_arbpc3_pcxdp_qsel1_pa_l, p0_odd_arbpc3_pcxdp_qsel1_pa_l
    )
    arbpc3_pcxdp_shift_px <= cat(
      p4_odd_arbpc3_pcxdp_shift_px, pdr6_odd_arbpc3_pcxdp_shift_px, pdr5_odd_arbpc3_pcxdp_shift_px,
      pm4_odd_arbpc3_pcxdp_shift_px, pm3_odd_arbpc3_pcxdp_shift_px, pdl2_odd_arbpc3_pcxdp_shift_px,
      pdl1_odd_arbpc3_pcxdp_shift_px, p0_odd_arbpc3_pcxdp_shift_px
    )
    arbpc4_pcxdp_grant_pa <= cat(
      p4_odd_arbpc4_pcxdp_grant_pa, pdr6_odd_arbpc4_pcxdp_grant_pa, pdr5_odd_arbpc4_pcxdp_grant_pa,
      pm4_odd_arbpc4_pcxdp_grant_pa, pm3_odd_arbpc4_pcxdp_grant_pa, pdl2_odd_arbpc4_pcxdp_grant_pa,
      pdl1_odd_arbpc4_pcxdp_grant_pa, p0_odd_arbpc4_pcxdp_grant_pa
    )
    arbpc4_pcxdp_q0_hold_pa_l <= cat(
      p4_odd_arbpc4_pcxdp_q0_hold_pa_l, pdr6_odd_arbpc4_pcxdp_q0_hold_pa_l,
      pdr5_odd_arbpc4_pcxdp_q0_hold_pa_l, pm4_odd_arbpc4_pcxdp_q0_hold_pa_l,
      pm3_odd_arbpc4_pcxdp_q0_hold_pa_l, pdl2_odd_arbpc4_pcxdp_q0_hold_pa_l,
      pdl1_odd_arbpc4_pcxdp_q0_hold_pa_l, p0_odd_arbpc4_pcxdp_q0_hold_pa_l
    )
    arbpc4_pcxdp_qsel0_pa <= cat(
      p4_odd_arbpc4_pcxdp_qsel0_pa, pdr6_odd_arbpc4_pcxdp_qsel0_pa, pdr5_odd_arbpc4_pcxdp_qsel0_pa,
      pm4_odd_arbpc4_pcxdp_qsel0_pa, pm3_odd_arbpc4_pcxdp_qsel0_pa, pdl2_odd_arbpc4_pcxdp_qsel0_pa,
      pdl1_odd_arbpc4_pcxdp_qsel0_pa, p0_odd_arbpc4_pcxdp_qsel0_pa
    )
    arbpc4_pcxdp_qsel1_pa_l <= cat(
      p4_odd_arbpc4_pcxdp_qsel1_pa_l, pdr6_odd_arbpc4_pcxdp_qsel1_pa_l,
      pdr5_odd_arbpc4_pcxdp_qsel1_pa_l, pm4_odd_arbpc4_pcxdp_qsel1_pa_l,
      pm3_odd_arbpc4_pcxdp_qsel1_pa_l, pdl2_odd_arbpc4_pcxdp_qsel1_pa_l,
      pdl1_odd_arbpc4_pcxdp_qsel1_pa_l, p0_odd_arbpc4_pcxdp_qsel1_pa_l
    )
    arbpc4_pcxdp_shift_px <= cat(
      p4_odd_arbpc4_pcxdp_shift_px, pdr6_odd_arbpc4_pcxdp_shift_px, pdr5_odd_arbpc4_pcxdp_shift_px,
      pm4_odd_arbpc4_pcxdp_shift_px, pm3_odd_arbpc4_pcxdp_shift_px, pdl2_odd_arbpc4_pcxdp_shift_px,
      pdl1_odd_arbpc4_pcxdp_shift_px, p0_odd_arbpc4_pcxdp_shift_px
    )
  end
end
