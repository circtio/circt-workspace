# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: pcx.v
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

# design/sys/iop/ccx/rtl/pcx.v:38 (fixed configuration)
class Pcx < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcx"
  end

  output :pcx_spc7_grant_px, width: 5
  output :pcx_spc6_grant_px, width: 5
  output :pcx_spc5_grant_px, width: 5
  output :pcx_spc4_grant_px, width: 5
  output :pcx_spc3_grant_px, width: 5
  output :pcx_spc2_grant_px, width: 5
  output :pcx_spc1_grant_px, width: 5
  output :pcx_spc0_grant_px, width: 5
  output :pcx_sctag3_data_rdy_px1
  output :pcx_sctag3_data_px2, width: 124
  output :pcx_sctag3_atm_px1
  output :pcx_sctag2_data_rdy_px1
  output :pcx_sctag2_data_px2, width: 124
  output :pcx_sctag2_atm_px1
  output :pcx_sctag1_data_rdy_px1
  output :pcx_sctag1_data_px2, width: 124
  output :pcx_sctag1_atm_px1
  output :pcx_sctag0_data_rdy_px1
  output :pcx_sctag0_data_px2, width: 124
  output :pcx_sctag0_atm_px1
  output :pcx_scache2_dat_px2_so_1
  output :pcx_scache1_dat_px2_so_1
  output :pcx_scache0_dat_px2_so_1
  output :pcx_iodata_px2_so_1
  output :pcx_io_data_rdy_px2
  output :pcx_io_data_px2, width: 124
  output :pcx_fpio_data_rdy_px2
  output :pcx_fpio_data_px2, width: 124
  output :pcx_buf_top_pt0_so_0
  output :arst_l_buf_fpio_inff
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
  input :se_buf2_middle
  input :se_buf2_bottom
  input :se_buf1_top
  input :se_buf1_middle
  input :se_buf1_bottom
  input :se_buf0_middle
  input :sctag3_pcx_stall_pq
  input :sctag2_pcx_stall_pq
  input :sctag1_pcx_stall_pq
  input :sctag0_pcx_stall_pq
  input :rst_l_buf2_middle
  input :rst_l_buf1_middle
  input :rclk
  input :pt1_so_1
  input :io_pcx_stall_pq
  input :cpx_buf_top_pt0_so_1
  input :cmp_arst_l
  input :ccx_clk_hdr_so_1
  input :adbginit_l_buf2_middle
  input :adbginit_l_buf1_middle
  input :spc0_pcx_data_pa, width: 124
  input :spc1_pcx_data_pa, width: 124
  input :spc2_pcx_data_pa, width: 124
  input :spc3_pcx_data_pa, width: 124
  input :spc4_pcx_data_pa, width: 124
  input :spc5_pcx_data_pa, width: 124
  input :spc6_pcx_data_pa, width: 124
  input :spc7_pcx_data_pa, width: 124

  wire :arbpc0_pcxdp_grant_arbbf_pa, width: 8
  wire :arbpc0_pcxdp_grant_pa, width: 8
  wire :arbpc0_pcxdp_q0_hold_arbbf_pa, width: 8
  wire :arbpc0_pcxdp_q0_hold_pa_l, width: 8
  wire :arbpc0_pcxdp_qsel0_arbbf_pa, width: 8
  wire :arbpc0_pcxdp_qsel0_pa, width: 8
  wire :arbpc0_pcxdp_qsel1_arbbf_pa, width: 8
  wire :arbpc0_pcxdp_qsel1_pa_l, width: 8
  wire :arbpc0_pcxdp_shift_arbbf_px, width: 8
  wire :arbpc0_pcxdp_shift_px, width: 8
  wire :arbpc1_pcxdp_grant_arbbf_pa, width: 8
  wire :arbpc1_pcxdp_grant_pa, width: 8
  wire :arbpc1_pcxdp_q0_hold_arbbf_pa, width: 8
  wire :arbpc1_pcxdp_q0_hold_pa_l, width: 8
  wire :arbpc1_pcxdp_qsel0_arbbf_pa, width: 8
  wire :arbpc1_pcxdp_qsel0_pa, width: 8
  wire :arbpc1_pcxdp_qsel1_arbbf_pa, width: 8
  wire :arbpc1_pcxdp_qsel1_pa_l, width: 8
  wire :arbpc1_pcxdp_shift_arbbf_px, width: 8
  wire :arbpc1_pcxdp_shift_px, width: 8
  wire :arbpc2_pcxdp_grant_arbbf_pa, width: 8
  wire :arbpc2_pcxdp_grant_pa, width: 8
  wire :arbpc2_pcxdp_q0_hold_arbbf_pa, width: 8
  wire :arbpc2_pcxdp_q0_hold_pa_l, width: 8
  wire :arbpc2_pcxdp_qsel0_arbbf_pa, width: 8
  wire :arbpc2_pcxdp_qsel0_pa, width: 8
  wire :arbpc2_pcxdp_qsel1_arbbf_pa, width: 8
  wire :arbpc2_pcxdp_qsel1_pa_l, width: 8
  wire :arbpc2_pcxdp_shift_arbbf_px, width: 8
  wire :arbpc2_pcxdp_shift_px, width: 8
  wire :arbpc3_pcxdp_grant_arbbf_pa, width: 8
  wire :arbpc3_pcxdp_grant_pa, width: 8
  wire :arbpc3_pcxdp_q0_hold_arbbf_pa, width: 8
  wire :arbpc3_pcxdp_q0_hold_pa_l, width: 8
  wire :arbpc3_pcxdp_qsel0_arbbf_pa, width: 8
  wire :arbpc3_pcxdp_qsel0_pa, width: 8
  wire :arbpc3_pcxdp_qsel1_arbbf_pa, width: 8
  wire :arbpc3_pcxdp_qsel1_pa_l, width: 8
  wire :arbpc3_pcxdp_shift_arbbf_px, width: 8
  wire :arbpc3_pcxdp_shift_px, width: 8
  wire :arbpc4_pcxdp_grant_arbbf_pa, width: 8
  wire :arbpc4_pcxdp_grant_pa, width: 8
  wire :arbpc4_pcxdp_q0_hold_arbbf_pa, width: 8
  wire :arbpc4_pcxdp_q0_hold_pa_l, width: 8
  wire :arbpc4_pcxdp_qsel0_arbbf_pa, width: 8
  wire :arbpc4_pcxdp_qsel0_pa, width: 8
  wire :arbpc4_pcxdp_qsel1_arbbf_pa, width: 8
  wire :arbpc4_pcxdp_qsel1_pa_l, width: 8
  wire :arbpc4_pcxdp_shift_arbbf_px, width: 8
  wire :arbpc4_pcxdp_shift_px, width: 8
  wire :io_pcx_stall_bufp3_pq
  wire :pcx_arb0_so_0
  wire :pcx_arb1_so_0
  wire :pcx_arb2_so_0
  wire :pcx_arb3_so_0
  wire :pcx_arb4_so_0
  wire :pcx_dp_array02_so_1
  wire :pcx_dp_array134_so_0
  wire :pcx_fpio_data_px_l, width: 124
  wire :pcx_fpio_data_rdy_arb_px
  wire :pcx_scache0_atom_px
  wire :pcx_scache0_data_px_l, width: 124
  wire :pcx_scache0_data_rdy_arb_px
  wire :pcx_scache1_atom_px
  wire :pcx_scache1_data_px_l, width: 124
  wire :pcx_scache1_data_rdy_arb_px
  wire :pcx_scache2_atom_px
  wire :pcx_scache2_data_px_l, width: 124
  wire :pcx_scache2_data_rdy_arb_px
  wire :pcx_scache3_atom_px
  wire :pcx_scache3_data_px_l, width: 124
  wire :pcx_scache3_data_rdy_arb_px
  wire :pcx_spc0_grant_pa, width: 5
  wire :pcx_spc1_grant_pa, width: 5
  wire :pcx_spc2_grant_pa, width: 5
  wire :pcx_spc3_grant_pa, width: 5
  wire :pcx_spc4_grant_pa, width: 5
  wire :pcx_spc5_grant_pa, width: 5
  wire :pcx_spc6_grant_pa, width: 5
  wire :pcx_spc7_grant_pa, width: 5
  wire :scache0_pcx_stall_bufp1_pq
  wire :scache3_pcx_stall_bufp3_pq
  wire :sctag1_pcx_stall_bufp1_pq
  wire :spc0_pcx_atom_bufp1_pq
  wire :spc0_pcx_data_buf_pa, width: 124
  wire :spc0_pcx_req_bufp1_pq, width: 5
  wire :spc1_pcx_atom_bufp1_pq
  wire :spc1_pcx_data_buf_pa, width: 124
  wire :spc1_pcx_req_bufp1_pq, width: 5
  wire :spc2_pcx_atom_bufp1_pq
  wire :spc2_pcx_data_buf_pa, width: 124
  wire :spc2_pcx_req_bufp1_pq, width: 5
  wire :spc3_pcx_atom_bufp1_pq
  wire :spc3_pcx_data_buf_pa, width: 124
  wire :spc3_pcx_req_bufp1_pq, width: 5
  wire :spc4_pcx_atom_bufp1_pq
  wire :spc4_pcx_data_buf_pa, width: 124
  wire :spc4_pcx_req_bufp1_pq, width: 5
  wire :spc5_pcx_atom_bufp3_pq
  wire :spc5_pcx_data_buf_pa, width: 124
  wire :spc5_pcx_req_bufp3_pq, width: 5
  wire :spc6_pcx_atom_bufp3_pq
  wire :spc6_pcx_data_buf_pa, width: 124
  wire :spc6_pcx_req_bufp3_pq, width: 5
  wire :spc7_pcx_atom_bufp3_pq
  wire :spc7_pcx_data_buf_pa, width: 124
  wire :spc7_pcx_req_bufp3_pq, width: 5
  wire :pcx_dp_array_pcx_scache3_data_px_l, width: 124
  wire :pcx_dp_array_pcx_scache2_data_px_l, width: 124
  wire :pcx_dp_array_pcx_scache1_data_px_l, width: 124
  wire :pcx_dp_array_pcx_scache0_data_px_l, width: 124
  wire :pcx_dp_array_pcx_fpio_data_px_l, width: 124
  wire :arb0_arb_src7_grant_a
  wire :arb0_arb_src6_grant_a
  wire :arb0_arb_src5_grant_a
  wire :arb0_arb_src4_grant_a
  wire :arb0_arb_src3_grant_a
  wire :arb0_arb_src2_grant_a
  wire :arb0_arb_src1_grant_a
  wire :arb0_arb_src0_grant_a
  wire :arb0_arb_dp_shift_x, width: 8
  wire :arb0_arb_dp_qsel1_a, width: 8
  wire :arb0_arb_dp_qsel0_a, width: 8
  wire :arb0_arb_dp_q0_hold_a, width: 8
  wire :arb0_arb_dp_grant_a, width: 8
  wire :arb0_stall2_q
  wire :arb0_src7_arb_req_q
  wire :arb0_src6_arb_req_q
  wire :arb0_src5_arb_req_q
  wire :arb0_src4_arb_req_q
  wire :arb0_src3_arb_req_q
  wire :arb0_src2_arb_req_q
  wire :arb0_src1_arb_req_q
  wire :arb0_src0_arb_req_q
  wire :arb1_arb_src7_grant_a
  wire :arb1_arb_src6_grant_a
  wire :arb1_arb_src5_grant_a
  wire :arb1_arb_src4_grant_a
  wire :arb1_arb_src3_grant_a
  wire :arb1_arb_src2_grant_a
  wire :arb1_arb_src1_grant_a
  wire :arb1_arb_src0_grant_a
  wire :arb1_arb_dp_shift_x, width: 8
  wire :arb1_arb_dp_qsel1_a, width: 8
  wire :arb1_arb_dp_qsel0_a, width: 8
  wire :arb1_arb_dp_q0_hold_a, width: 8
  wire :arb1_arb_dp_grant_a, width: 8
  wire :arb1_stall2_q
  wire :arb1_src7_arb_req_q
  wire :arb1_src6_arb_req_q
  wire :arb1_src5_arb_req_q
  wire :arb1_src4_arb_req_q
  wire :arb1_src3_arb_req_q
  wire :arb1_src2_arb_req_q
  wire :arb1_src1_arb_req_q
  wire :arb1_src0_arb_req_q
  wire :arb2_arb_src7_grant_a
  wire :arb2_arb_src6_grant_a
  wire :arb2_arb_src5_grant_a
  wire :arb2_arb_src4_grant_a
  wire :arb2_arb_src3_grant_a
  wire :arb2_arb_src2_grant_a
  wire :arb2_arb_src1_grant_a
  wire :arb2_arb_src0_grant_a
  wire :arb2_arb_dp_shift_x, width: 8
  wire :arb2_arb_dp_qsel1_a, width: 8
  wire :arb2_arb_dp_qsel0_a, width: 8
  wire :arb2_arb_dp_q0_hold_a, width: 8
  wire :arb2_arb_dp_grant_a, width: 8
  wire :arb2_stall2_q
  wire :arb2_src7_arb_req_q
  wire :arb2_src6_arb_req_q
  wire :arb2_src5_arb_req_q
  wire :arb2_src4_arb_req_q
  wire :arb2_src3_arb_req_q
  wire :arb2_src2_arb_req_q
  wire :arb2_src1_arb_req_q
  wire :arb2_src0_arb_req_q
  wire :arb3_arb_src7_grant_a
  wire :arb3_arb_src6_grant_a
  wire :arb3_arb_src5_grant_a
  wire :arb3_arb_src4_grant_a
  wire :arb3_arb_src3_grant_a
  wire :arb3_arb_src2_grant_a
  wire :arb3_arb_src1_grant_a
  wire :arb3_arb_src0_grant_a
  wire :arb3_arb_dp_shift_x, width: 8
  wire :arb3_arb_dp_qsel1_a, width: 8
  wire :arb3_arb_dp_qsel0_a, width: 8
  wire :arb3_arb_dp_q0_hold_a, width: 8
  wire :arb3_arb_dp_grant_a, width: 8
  wire :arb3_stall2_q
  wire :arb3_src7_arb_req_q
  wire :arb3_src6_arb_req_q
  wire :arb3_src5_arb_req_q
  wire :arb3_src4_arb_req_q
  wire :arb3_src3_arb_req_q
  wire :arb3_src2_arb_req_q
  wire :arb3_src1_arb_req_q
  wire :arb3_src0_arb_req_q
  wire :arb4_arb_src7_grant_a
  wire :arb4_arb_src6_grant_a
  wire :arb4_arb_src5_grant_a
  wire :arb4_arb_src4_grant_a
  wire :arb4_arb_src3_grant_a
  wire :arb4_arb_src2_grant_a
  wire :arb4_arb_src1_grant_a
  wire :arb4_arb_src0_grant_a
  wire :arb4_arb_dp_shift_x, width: 8
  wire :arb4_arb_dp_qsel1_a, width: 8
  wire :arb4_arb_dp_qsel0_a, width: 8
  wire :arb4_arb_dp_q0_hold_a, width: 8
  wire :arb4_arb_dp_grant_a, width: 8
  wire :arb4_stall1_q
  wire :arb4_src7_arb_req_q
  wire :arb4_src6_arb_req_q
  wire :arb4_src5_arb_req_q
  wire :arb4_src4_arb_req_q
  wire :arb4_src3_arb_req_q
  wire :arb4_src2_arb_req_q
  wire :arb4_src1_arb_req_q
  wire :arb4_src0_arb_req_q
  wire :pcx_buf_top_spc7_pcx_req_bufp3_pq, width: 5
  wire :pcx_buf_top_spc7_pcx_data_buf_pa, width: 124
  wire :pcx_buf_top_spc6_pcx_req_bufp3_pq, width: 5
  wire :pcx_buf_top_spc6_pcx_data_buf_pa, width: 124
  wire :pcx_buf_top_spc5_pcx_req_bufp3_pq, width: 5
  wire :pcx_buf_top_spc5_pcx_data_buf_pa, width: 124
  wire :pcx_buf_top_spc4_pcx_req_bufp1_pq, width: 5
  wire :pcx_buf_top_spc4_pcx_data_buf_pa, width: 124
  wire :pcx_buf_top_spc3_pcx_req_bufp1_pq, width: 5
  wire :pcx_buf_top_spc3_pcx_data_buf_pa, width: 124
  wire :pcx_buf_top_spc2_pcx_req_bufp1_pq, width: 5
  wire :pcx_buf_top_spc2_pcx_data_buf_pa, width: 124
  wire :pcx_buf_top_spc1_pcx_req_bufp1_pq, width: 5
  wire :pcx_buf_top_spc1_pcx_data_buf_pa, width: 124
  wire :pcx_buf_top_spc0_pcx_req_bufp1_pq, width: 5
  wire :pcx_buf_top_spc0_pcx_data_buf_pa, width: 124
  wire :pcx_buf_top_pcx_spc7_grant_px, width: 5
  wire :pcx_buf_top_pcx_spc6_grant_px, width: 5
  wire :pcx_buf_top_pcx_spc5_grant_px, width: 5
  wire :pcx_buf_top_pcx_spc4_grant_px, width: 5
  wire :pcx_buf_top_pcx_spc3_grant_px, width: 5
  wire :pcx_buf_top_pcx_spc2_grant_px, width: 5
  wire :pcx_buf_top_pcx_spc1_grant_px, width: 5
  wire :pcx_buf_top_pcx_spc0_grant_px, width: 5
  wire :pcx_buf_top_pcx_scache3_data_px2, width: 124
  wire :pcx_buf_top_pcx_scache2_data_px2, width: 124
  wire :pcx_buf_top_pcx_scache1_data_px2, width: 124
  wire :pcx_buf_top_pcx_scache0_data_px2, width: 124
  wire :pcx_buf_top_pcx_io_data_px2, width: 124
  wire :pcx_buf_top_pcx_fpio_data_px2, width: 124
  wire :pcx_buf_top_arbpc4_pcxdp_shift_px, width: 8
  wire :pcx_buf_top_arbpc4_pcxdp_qsel1_pa_l, width: 8
  wire :pcx_buf_top_arbpc4_pcxdp_qsel0_pa, width: 8
  wire :pcx_buf_top_arbpc4_pcxdp_q0_hold_pa_l, width: 8
  wire :pcx_buf_top_arbpc4_pcxdp_grant_pa, width: 8
  wire :pcx_buf_top_arbpc3_pcxdp_shift_px, width: 8
  wire :pcx_buf_top_arbpc3_pcxdp_qsel1_pa_l, width: 8
  wire :pcx_buf_top_arbpc3_pcxdp_qsel0_pa, width: 8
  wire :pcx_buf_top_arbpc3_pcxdp_q0_hold_pa_l, width: 8
  wire :pcx_buf_top_arbpc3_pcxdp_grant_pa, width: 8
  wire :pcx_buf_top_arbpc2_pcxdp_shift_px, width: 8
  wire :pcx_buf_top_arbpc2_pcxdp_qsel1_pa_l, width: 8
  wire :pcx_buf_top_arbpc2_pcxdp_qsel0_pa, width: 8
  wire :pcx_buf_top_arbpc2_pcxdp_q0_hold_pa_l, width: 8
  wire :pcx_buf_top_arbpc2_pcxdp_grant_pa, width: 8
  wire :pcx_buf_top_arbpc1_pcxdp_shift_px, width: 8
  wire :pcx_buf_top_arbpc1_pcxdp_qsel1_pa_l, width: 8
  wire :pcx_buf_top_arbpc1_pcxdp_qsel0_pa, width: 8
  wire :pcx_buf_top_arbpc1_pcxdp_q0_hold_pa_l, width: 8
  wire :pcx_buf_top_arbpc1_pcxdp_grant_pa, width: 8
  wire :pcx_buf_top_arbpc0_pcxdp_shift_px, width: 8
  wire :pcx_buf_top_arbpc0_pcxdp_qsel1_pa_l, width: 8
  wire :pcx_buf_top_arbpc0_pcxdp_qsel0_pa, width: 8
  wire :pcx_buf_top_arbpc0_pcxdp_q0_hold_pa_l, width: 8
  wire :pcx_buf_top_arbpc0_pcxdp_grant_pa, width: 8

  instance :pcx_dp_array, PcxDpArray
  port [:pcx_dp_array, :pcx_scache3_data_px_l] => :pcx_dp_array_pcx_scache3_data_px_l
  port [:pcx_dp_array, :pcx_scache2_data_px_l] => :pcx_dp_array_pcx_scache2_data_px_l
  port [:pcx_dp_array, :pcx_scache1_data_px_l] => :pcx_dp_array_pcx_scache1_data_px_l
  port [:pcx_dp_array, :pcx_scache0_data_px_l] => :pcx_dp_array_pcx_scache0_data_px_l
  port [:pcx_dp_array, :pcx_fpio_data_px_l] => :pcx_dp_array_pcx_fpio_data_px_l
  port [:pcx_dp_array, :pcx_dp_array134_so_0] => :pcx_dp_array134_so_0
  port [:pcx_dp_array, :pcx_dp_array02_so_1] => :pcx_dp_array02_so_1
  port :spc7_pcx_data_buf_pa => [:pcx_dp_array, :spc7_pcx_data_pa]
  port :spc6_pcx_data_buf_pa => [:pcx_dp_array, :spc6_pcx_data_pa]
  port :spc5_pcx_data_buf_pa => [:pcx_dp_array, :spc5_pcx_data_pa]
  port :spc4_pcx_data_buf_pa => [:pcx_dp_array, :spc4_pcx_data_pa]
  port :spc3_pcx_data_buf_pa => [:pcx_dp_array, :spc3_pcx_data_pa]
  port :spc2_pcx_data_buf_pa => [:pcx_dp_array, :spc2_pcx_data_pa]
  port :spc1_pcx_data_buf_pa => [:pcx_dp_array, :spc1_pcx_data_pa]
  port :spc0_pcx_data_buf_pa => [:pcx_dp_array, :spc0_pcx_data_pa]
  port :si_1 => [:pcx_dp_array, :si_1]
  port :si_0 => [:pcx_dp_array, :si_0]
  port :se_buf1_top => [:pcx_dp_array, :se_buf1_top]
  port :se_buf1_bottom => [:pcx_dp_array, :se_buf1_bottom]
  port :rclk => [:pcx_dp_array, :rclk]
  port :arbpc4_pcxdp_shift_px => [:pcx_dp_array, :arbpc4_pcxdp_shift_px]
  port :arbpc4_pcxdp_qsel1_pa_l => [:pcx_dp_array, :arbpc4_pcxdp_qsel1_pa]
  port :arbpc4_pcxdp_qsel0_pa => [:pcx_dp_array, :arbpc4_pcxdp_qsel0_pa]
  port :arbpc4_pcxdp_q0_hold_pa_l => [:pcx_dp_array, :arbpc4_pcxdp_q0_hold_pa]
  port :arbpc4_pcxdp_grant_pa => [:pcx_dp_array, :arbpc4_pcxdp_grant_pa]
  port :arbpc3_pcxdp_shift_px => [:pcx_dp_array, :arbpc3_pcxdp_shift_px]
  port :arbpc3_pcxdp_qsel1_pa_l => [:pcx_dp_array, :arbpc3_pcxdp_qsel1_pa]
  port :arbpc3_pcxdp_qsel0_pa => [:pcx_dp_array, :arbpc3_pcxdp_qsel0_pa]
  port :arbpc3_pcxdp_q0_hold_pa_l => [:pcx_dp_array, :arbpc3_pcxdp_q0_hold_pa]
  port :arbpc3_pcxdp_grant_pa => [:pcx_dp_array, :arbpc3_pcxdp_grant_pa]
  port :arbpc2_pcxdp_shift_px => [:pcx_dp_array, :arbpc2_pcxdp_shift_px]
  port :arbpc2_pcxdp_qsel1_pa_l => [:pcx_dp_array, :arbpc2_pcxdp_qsel1_pa]
  port :arbpc2_pcxdp_qsel0_pa => [:pcx_dp_array, :arbpc2_pcxdp_qsel0_pa]
  port :arbpc2_pcxdp_q0_hold_pa_l => [:pcx_dp_array, :arbpc2_pcxdp_q0_hold_pa]
  port :arbpc2_pcxdp_grant_pa => [:pcx_dp_array, :arbpc2_pcxdp_grant_pa]
  port :arbpc1_pcxdp_shift_px => [:pcx_dp_array, :arbpc1_pcxdp_shift_px]
  port :arbpc1_pcxdp_qsel1_pa_l => [:pcx_dp_array, :arbpc1_pcxdp_qsel1_pa]
  port :arbpc1_pcxdp_qsel0_pa => [:pcx_dp_array, :arbpc1_pcxdp_qsel0_pa]
  port :arbpc1_pcxdp_q0_hold_pa_l => [:pcx_dp_array, :arbpc1_pcxdp_q0_hold_pa]
  port :arbpc1_pcxdp_grant_pa => [:pcx_dp_array, :arbpc1_pcxdp_grant_pa]
  port :arbpc0_pcxdp_shift_px => [:pcx_dp_array, :arbpc0_pcxdp_shift_px]
  port :arbpc0_pcxdp_qsel1_pa_l => [:pcx_dp_array, :arbpc0_pcxdp_qsel1_pa]
  port :arbpc0_pcxdp_qsel0_pa => [:pcx_dp_array, :arbpc0_pcxdp_qsel0_pa]
  port :arbpc0_pcxdp_q0_hold_pa_l => [:pcx_dp_array, :arbpc0_pcxdp_q0_hold_pa]
  port :arbpc0_pcxdp_grant_pa => [:pcx_dp_array, :arbpc0_pcxdp_grant_pa]

  instance :arb0, CcxArb
  port [:arb0, :ccx_dest_data_rdy_x] => :pcx_scache0_data_rdy_arb_px
  port [:arb0, :ccx_dest_atom_x] => :pcx_scache0_atom_px
  port [:arb0, :arb_src7_grant_a] => :arb0_arb_src7_grant_a
  port [:arb0, :arb_src6_grant_a] => :arb0_arb_src6_grant_a
  port [:arb0, :arb_src5_grant_a] => :arb0_arb_src5_grant_a
  port [:arb0, :arb_src4_grant_a] => :arb0_arb_src4_grant_a
  port [:arb0, :arb_src3_grant_a] => :arb0_arb_src3_grant_a
  port [:arb0, :arb_src2_grant_a] => :arb0_arb_src2_grant_a
  port [:arb0, :arb_src1_grant_a] => :arb0_arb_src1_grant_a
  port [:arb0, :arb_src0_grant_a] => :arb0_arb_src0_grant_a
  port [:arb0, :arb_dp_shift_x] => :arb0_arb_dp_shift_x
  port [:arb0, :arb_dp_qsel1_a] => :arb0_arb_dp_qsel1_a
  port [:arb0, :arb_dp_qsel0_a] => :arb0_arb_dp_qsel0_a
  port [:arb0, :arb_dp_q0_hold_a] => :arb0_arb_dp_q0_hold_a
  port [:arb0, :arb_dp_grant_a] => :arb0_arb_dp_grant_a
  port [:arb0, :scan_out] => :pcx_arb0_so_0
  port :arb0_stall2_q => [:arb0, :stall2_q]
  port :scache0_pcx_stall_bufp1_pq => [:arb0, :stall1_q]
  port :arb0_src7_arb_req_q => [:arb0, :src7_arb_req_q]
  port :spc7_pcx_atom_bufp3_pq => [:arb0, :src7_arb_atom_q]
  port :arb0_src6_arb_req_q => [:arb0, :src6_arb_req_q]
  port :spc6_pcx_atom_bufp3_pq => [:arb0, :src6_arb_atom_q]
  port :arb0_src5_arb_req_q => [:arb0, :src5_arb_req_q]
  port :spc5_pcx_atom_bufp3_pq => [:arb0, :src5_arb_atom_q]
  port :arb0_src4_arb_req_q => [:arb0, :src4_arb_req_q]
  port :spc4_pcx_atom_bufp1_pq => [:arb0, :src4_arb_atom_q]
  port :arb0_src3_arb_req_q => [:arb0, :src3_arb_req_q]
  port :spc3_pcx_atom_bufp1_pq => [:arb0, :src3_arb_atom_q]
  port :arb0_src2_arb_req_q => [:arb0, :src2_arb_req_q]
  port :spc2_pcx_atom_bufp1_pq => [:arb0, :src2_arb_atom_q]
  port :arb0_src1_arb_req_q => [:arb0, :src1_arb_req_q]
  port :spc1_pcx_atom_bufp1_pq => [:arb0, :src1_arb_atom_q]
  port :arb0_src0_arb_req_q => [:arb0, :src0_arb_req_q]
  port :spc0_pcx_atom_bufp1_pq => [:arb0, :src0_arb_atom_q]
  port :rst_l_buf2_middle => [:arb0, :reset_l]
  port :rclk => [:arb0, :rclk]
  port :adbginit_l_buf2_middle => [:arb0, :adbginit_l]
  port :pcx_dp_array134_so_0 => [:arb0, :scan_in]
  port :se_buf2_middle => [:arb0, :se]

  instance :arb1, CcxArb
  port [:arb1, :ccx_dest_data_rdy_x] => :pcx_scache1_data_rdy_arb_px
  port [:arb1, :ccx_dest_atom_x] => :pcx_scache1_atom_px
  port [:arb1, :arb_src7_grant_a] => :arb1_arb_src7_grant_a
  port [:arb1, :arb_src6_grant_a] => :arb1_arb_src6_grant_a
  port [:arb1, :arb_src5_grant_a] => :arb1_arb_src5_grant_a
  port [:arb1, :arb_src4_grant_a] => :arb1_arb_src4_grant_a
  port [:arb1, :arb_src3_grant_a] => :arb1_arb_src3_grant_a
  port [:arb1, :arb_src2_grant_a] => :arb1_arb_src2_grant_a
  port [:arb1, :arb_src1_grant_a] => :arb1_arb_src1_grant_a
  port [:arb1, :arb_src0_grant_a] => :arb1_arb_src0_grant_a
  port [:arb1, :arb_dp_shift_x] => :arb1_arb_dp_shift_x
  port [:arb1, :arb_dp_qsel1_a] => :arb1_arb_dp_qsel1_a
  port [:arb1, :arb_dp_qsel0_a] => :arb1_arb_dp_qsel0_a
  port [:arb1, :arb_dp_q0_hold_a] => :arb1_arb_dp_q0_hold_a
  port [:arb1, :arb_dp_grant_a] => :arb1_arb_dp_grant_a
  port [:arb1, :scan_out] => :pcx_arb1_so_0
  port :arb1_stall2_q => [:arb1, :stall2_q]
  port :sctag1_pcx_stall_bufp1_pq => [:arb1, :stall1_q]
  port :arb1_src7_arb_req_q => [:arb1, :src7_arb_req_q]
  port :spc7_pcx_atom_bufp3_pq => [:arb1, :src7_arb_atom_q]
  port :arb1_src6_arb_req_q => [:arb1, :src6_arb_req_q]
  port :spc6_pcx_atom_bufp3_pq => [:arb1, :src6_arb_atom_q]
  port :arb1_src5_arb_req_q => [:arb1, :src5_arb_req_q]
  port :spc5_pcx_atom_bufp3_pq => [:arb1, :src5_arb_atom_q]
  port :arb1_src4_arb_req_q => [:arb1, :src4_arb_req_q]
  port :spc4_pcx_atom_bufp1_pq => [:arb1, :src4_arb_atom_q]
  port :arb1_src3_arb_req_q => [:arb1, :src3_arb_req_q]
  port :spc3_pcx_atom_bufp1_pq => [:arb1, :src3_arb_atom_q]
  port :arb1_src2_arb_req_q => [:arb1, :src2_arb_req_q]
  port :spc2_pcx_atom_bufp1_pq => [:arb1, :src2_arb_atom_q]
  port :arb1_src1_arb_req_q => [:arb1, :src1_arb_req_q]
  port :spc1_pcx_atom_bufp1_pq => [:arb1, :src1_arb_atom_q]
  port :arb1_src0_arb_req_q => [:arb1, :src0_arb_req_q]
  port :spc0_pcx_atom_bufp1_pq => [:arb1, :src0_arb_atom_q]
  port :rst_l_buf2_middle => [:arb1, :reset_l]
  port :rclk => [:arb1, :rclk]
  port :adbginit_l_buf2_middle => [:arb1, :adbginit_l]
  port :pcx_arb0_so_0 => [:arb1, :scan_in]
  port :se_buf2_middle => [:arb1, :se]

  instance :arb2, CcxArb
  port [:arb2, :ccx_dest_data_rdy_x] => :pcx_scache2_data_rdy_arb_px
  port [:arb2, :ccx_dest_atom_x] => :pcx_scache2_atom_px
  port [:arb2, :arb_src7_grant_a] => :arb2_arb_src7_grant_a
  port [:arb2, :arb_src6_grant_a] => :arb2_arb_src6_grant_a
  port [:arb2, :arb_src5_grant_a] => :arb2_arb_src5_grant_a
  port [:arb2, :arb_src4_grant_a] => :arb2_arb_src4_grant_a
  port [:arb2, :arb_src3_grant_a] => :arb2_arb_src3_grant_a
  port [:arb2, :arb_src2_grant_a] => :arb2_arb_src2_grant_a
  port [:arb2, :arb_src1_grant_a] => :arb2_arb_src1_grant_a
  port [:arb2, :arb_src0_grant_a] => :arb2_arb_src0_grant_a
  port [:arb2, :arb_dp_shift_x] => :arb2_arb_dp_shift_x
  port [:arb2, :arb_dp_qsel1_a] => :arb2_arb_dp_qsel1_a
  port [:arb2, :arb_dp_qsel0_a] => :arb2_arb_dp_qsel0_a
  port [:arb2, :arb_dp_q0_hold_a] => :arb2_arb_dp_q0_hold_a
  port [:arb2, :arb_dp_grant_a] => :arb2_arb_dp_grant_a
  port [:arb2, :scan_out] => :pcx_arb2_so_0
  port :arb2_stall2_q => [:arb2, :stall2_q]
  port :sctag2_pcx_stall_pq => [:arb2, :stall1_q]
  port :arb2_src7_arb_req_q => [:arb2, :src7_arb_req_q]
  port :spc7_pcx_atom_bufp3_pq => [:arb2, :src7_arb_atom_q]
  port :arb2_src6_arb_req_q => [:arb2, :src6_arb_req_q]
  port :spc6_pcx_atom_bufp3_pq => [:arb2, :src6_arb_atom_q]
  port :arb2_src5_arb_req_q => [:arb2, :src5_arb_req_q]
  port :spc5_pcx_atom_bufp3_pq => [:arb2, :src5_arb_atom_q]
  port :arb2_src4_arb_req_q => [:arb2, :src4_arb_req_q]
  port :spc4_pcx_atom_bufp1_pq => [:arb2, :src4_arb_atom_q]
  port :arb2_src3_arb_req_q => [:arb2, :src3_arb_req_q]
  port :spc3_pcx_atom_bufp1_pq => [:arb2, :src3_arb_atom_q]
  port :arb2_src2_arb_req_q => [:arb2, :src2_arb_req_q]
  port :spc2_pcx_atom_bufp1_pq => [:arb2, :src2_arb_atom_q]
  port :arb2_src1_arb_req_q => [:arb2, :src1_arb_req_q]
  port :spc1_pcx_atom_bufp1_pq => [:arb2, :src1_arb_atom_q]
  port :arb2_src0_arb_req_q => [:arb2, :src0_arb_req_q]
  port :spc0_pcx_atom_bufp1_pq => [:arb2, :src0_arb_atom_q]
  port :rst_l_buf2_middle => [:arb2, :reset_l]
  port :rclk => [:arb2, :rclk]
  port :adbginit_l_buf2_middle => [:arb2, :adbginit_l]
  port :pcx_arb1_so_0 => [:arb2, :scan_in]
  port :se_buf2_middle => [:arb2, :se]

  instance :arb3, CcxArb
  port [:arb3, :ccx_dest_data_rdy_x] => :pcx_scache3_data_rdy_arb_px
  port [:arb3, :ccx_dest_atom_x] => :pcx_scache3_atom_px
  port [:arb3, :arb_src7_grant_a] => :arb3_arb_src7_grant_a
  port [:arb3, :arb_src6_grant_a] => :arb3_arb_src6_grant_a
  port [:arb3, :arb_src5_grant_a] => :arb3_arb_src5_grant_a
  port [:arb3, :arb_src4_grant_a] => :arb3_arb_src4_grant_a
  port [:arb3, :arb_src3_grant_a] => :arb3_arb_src3_grant_a
  port [:arb3, :arb_src2_grant_a] => :arb3_arb_src2_grant_a
  port [:arb3, :arb_src1_grant_a] => :arb3_arb_src1_grant_a
  port [:arb3, :arb_src0_grant_a] => :arb3_arb_src0_grant_a
  port [:arb3, :arb_dp_shift_x] => :arb3_arb_dp_shift_x
  port [:arb3, :arb_dp_qsel1_a] => :arb3_arb_dp_qsel1_a
  port [:arb3, :arb_dp_qsel0_a] => :arb3_arb_dp_qsel0_a
  port [:arb3, :arb_dp_q0_hold_a] => :arb3_arb_dp_q0_hold_a
  port [:arb3, :arb_dp_grant_a] => :arb3_arb_dp_grant_a
  port [:arb3, :scan_out] => :pcx_arb3_so_0
  port :arb3_stall2_q => [:arb3, :stall2_q]
  port :scache3_pcx_stall_bufp3_pq => [:arb3, :stall1_q]
  port :arb3_src7_arb_req_q => [:arb3, :src7_arb_req_q]
  port :spc7_pcx_atom_bufp3_pq => [:arb3, :src7_arb_atom_q]
  port :arb3_src6_arb_req_q => [:arb3, :src6_arb_req_q]
  port :spc6_pcx_atom_bufp3_pq => [:arb3, :src6_arb_atom_q]
  port :arb3_src5_arb_req_q => [:arb3, :src5_arb_req_q]
  port :spc5_pcx_atom_bufp3_pq => [:arb3, :src5_arb_atom_q]
  port :arb3_src4_arb_req_q => [:arb3, :src4_arb_req_q]
  port :spc4_pcx_atom_bufp1_pq => [:arb3, :src4_arb_atom_q]
  port :arb3_src3_arb_req_q => [:arb3, :src3_arb_req_q]
  port :spc3_pcx_atom_bufp1_pq => [:arb3, :src3_arb_atom_q]
  port :arb3_src2_arb_req_q => [:arb3, :src2_arb_req_q]
  port :spc2_pcx_atom_bufp1_pq => [:arb3, :src2_arb_atom_q]
  port :arb3_src1_arb_req_q => [:arb3, :src1_arb_req_q]
  port :spc1_pcx_atom_bufp1_pq => [:arb3, :src1_arb_atom_q]
  port :arb3_src0_arb_req_q => [:arb3, :src0_arb_req_q]
  port :spc0_pcx_atom_bufp1_pq => [:arb3, :src0_arb_atom_q]
  port :rst_l_buf1_middle => [:arb3, :reset_l]
  port :rclk => [:arb3, :rclk]
  port :adbginit_l_buf1_middle => [:arb3, :adbginit_l]
  port :pcx_arb2_so_0 => [:arb3, :scan_in]
  port :se_buf1_middle => [:arb3, :se]

  instance :arb4, CcxArb
  port [:arb4, :ccx_dest_data_rdy_x] => :pcx_fpio_data_rdy_arb_px
  port [:arb4, :arb_src7_grant_a] => :arb4_arb_src7_grant_a
  port [:arb4, :arb_src6_grant_a] => :arb4_arb_src6_grant_a
  port [:arb4, :arb_src5_grant_a] => :arb4_arb_src5_grant_a
  port [:arb4, :arb_src4_grant_a] => :arb4_arb_src4_grant_a
  port [:arb4, :arb_src3_grant_a] => :arb4_arb_src3_grant_a
  port [:arb4, :arb_src2_grant_a] => :arb4_arb_src2_grant_a
  port [:arb4, :arb_src1_grant_a] => :arb4_arb_src1_grant_a
  port [:arb4, :arb_src0_grant_a] => :arb4_arb_src0_grant_a
  port [:arb4, :arb_dp_shift_x] => :arb4_arb_dp_shift_x
  port [:arb4, :arb_dp_qsel1_a] => :arb4_arb_dp_qsel1_a
  port [:arb4, :arb_dp_qsel0_a] => :arb4_arb_dp_qsel0_a
  port [:arb4, :arb_dp_q0_hold_a] => :arb4_arb_dp_q0_hold_a
  port [:arb4, :arb_dp_grant_a] => :arb4_arb_dp_grant_a
  port [:arb4, :scan_out] => :pcx_arb4_so_0
  port :io_pcx_stall_bufp3_pq => [:arb4, :stall2_q]
  port :arb4_stall1_q => [:arb4, :stall1_q]
  port :arb4_src7_arb_req_q => [:arb4, :src7_arb_req_q]
  port :spc7_pcx_atom_bufp3_pq => [:arb4, :src7_arb_atom_q]
  port :arb4_src6_arb_req_q => [:arb4, :src6_arb_req_q]
  port :spc6_pcx_atom_bufp3_pq => [:arb4, :src6_arb_atom_q]
  port :arb4_src5_arb_req_q => [:arb4, :src5_arb_req_q]
  port :spc5_pcx_atom_bufp3_pq => [:arb4, :src5_arb_atom_q]
  port :arb4_src4_arb_req_q => [:arb4, :src4_arb_req_q]
  port :spc4_pcx_atom_bufp1_pq => [:arb4, :src4_arb_atom_q]
  port :arb4_src3_arb_req_q => [:arb4, :src3_arb_req_q]
  port :spc3_pcx_atom_bufp1_pq => [:arb4, :src3_arb_atom_q]
  port :arb4_src2_arb_req_q => [:arb4, :src2_arb_req_q]
  port :spc2_pcx_atom_bufp1_pq => [:arb4, :src2_arb_atom_q]
  port :arb4_src1_arb_req_q => [:arb4, :src1_arb_req_q]
  port :spc1_pcx_atom_bufp1_pq => [:arb4, :src1_arb_atom_q]
  port :arb4_src0_arb_req_q => [:arb4, :src0_arb_req_q]
  port :spc0_pcx_atom_bufp1_pq => [:arb4, :src0_arb_atom_q]
  port :rst_l_buf1_middle => [:arb4, :reset_l]
  port :rclk => [:arb4, :rclk]
  port :adbginit_l_buf1_middle => [:arb4, :adbginit_l]
  port :pcx_arb3_so_0 => [:arb4, :scan_in]
  port :se_buf1_middle => [:arb4, :se]

  instance :pcx_buf_top, PcxBufTop
  port [:pcx_buf_top, :spc7_pcx_req_bufp3_pq] => :pcx_buf_top_spc7_pcx_req_bufp3_pq
  port [:pcx_buf_top, :spc7_pcx_data_buf_pa] => :pcx_buf_top_spc7_pcx_data_buf_pa
  port [:pcx_buf_top, :spc7_pcx_atom_bufp3_pq] => :spc7_pcx_atom_bufp3_pq
  port [:pcx_buf_top, :spc6_pcx_req_bufp3_pq] => :pcx_buf_top_spc6_pcx_req_bufp3_pq
  port [:pcx_buf_top, :spc6_pcx_data_buf_pa] => :pcx_buf_top_spc6_pcx_data_buf_pa
  port [:pcx_buf_top, :spc6_pcx_atom_bufp3_pq] => :spc6_pcx_atom_bufp3_pq
  port [:pcx_buf_top, :spc5_pcx_req_bufp3_pq] => :pcx_buf_top_spc5_pcx_req_bufp3_pq
  port [:pcx_buf_top, :spc5_pcx_data_buf_pa] => :pcx_buf_top_spc5_pcx_data_buf_pa
  port [:pcx_buf_top, :spc5_pcx_atom_bufp3_pq] => :spc5_pcx_atom_bufp3_pq
  port [:pcx_buf_top, :spc4_pcx_req_bufp1_pq] => :pcx_buf_top_spc4_pcx_req_bufp1_pq
  port [:pcx_buf_top, :spc4_pcx_data_buf_pa] => :pcx_buf_top_spc4_pcx_data_buf_pa
  port [:pcx_buf_top, :spc4_pcx_atom_bufp1_pq] => :spc4_pcx_atom_bufp1_pq
  port [:pcx_buf_top, :spc3_pcx_req_bufp1_pq] => :pcx_buf_top_spc3_pcx_req_bufp1_pq
  port [:pcx_buf_top, :spc3_pcx_data_buf_pa] => :pcx_buf_top_spc3_pcx_data_buf_pa
  port [:pcx_buf_top, :spc3_pcx_atom_bufp1_pq] => :spc3_pcx_atom_bufp1_pq
  port [:pcx_buf_top, :spc2_pcx_req_bufp1_pq] => :pcx_buf_top_spc2_pcx_req_bufp1_pq
  port [:pcx_buf_top, :spc2_pcx_data_buf_pa] => :pcx_buf_top_spc2_pcx_data_buf_pa
  port [:pcx_buf_top, :spc2_pcx_atom_bufp1_pq] => :spc2_pcx_atom_bufp1_pq
  port [:pcx_buf_top, :spc1_pcx_req_bufp1_pq] => :pcx_buf_top_spc1_pcx_req_bufp1_pq
  port [:pcx_buf_top, :spc1_pcx_data_buf_pa] => :pcx_buf_top_spc1_pcx_data_buf_pa
  port [:pcx_buf_top, :spc1_pcx_atom_bufp1_pq] => :spc1_pcx_atom_bufp1_pq
  port [:pcx_buf_top, :spc0_pcx_req_bufp1_pq] => :pcx_buf_top_spc0_pcx_req_bufp1_pq
  port [:pcx_buf_top, :spc0_pcx_data_buf_pa] => :pcx_buf_top_spc0_pcx_data_buf_pa
  port [:pcx_buf_top, :spc0_pcx_atom_bufp1_pq] => :spc0_pcx_atom_bufp1_pq
  port [:pcx_buf_top, :sctag1_pcx_stall_bufp1_pq] => :sctag1_pcx_stall_bufp1_pq
  port [:pcx_buf_top, :scache3_pcx_stall_bufp3_pq] => :scache3_pcx_stall_bufp3_pq
  port [:pcx_buf_top, :scache0_pcx_stall_bufp1_pq] => :scache0_pcx_stall_bufp1_pq
  port [:pcx_buf_top, :pcx_spc7_grant_px] => :pcx_buf_top_pcx_spc7_grant_px
  port [:pcx_buf_top, :pcx_spc6_grant_px] => :pcx_buf_top_pcx_spc6_grant_px
  port [:pcx_buf_top, :pcx_spc5_grant_px] => :pcx_buf_top_pcx_spc5_grant_px
  port [:pcx_buf_top, :pcx_spc4_grant_px] => :pcx_buf_top_pcx_spc4_grant_px
  port [:pcx_buf_top, :pcx_spc3_grant_px] => :pcx_buf_top_pcx_spc3_grant_px
  port [:pcx_buf_top, :pcx_spc2_grant_px] => :pcx_buf_top_pcx_spc2_grant_px
  port [:pcx_buf_top, :pcx_spc1_grant_px] => :pcx_buf_top_pcx_spc1_grant_px
  port [:pcx_buf_top, :pcx_spc0_grant_px] => :pcx_buf_top_pcx_spc0_grant_px
  port [:pcx_buf_top, :pcx_scache3_data_rdy_px] => :pcx_sctag3_data_rdy_px1
  port [:pcx_buf_top, :pcx_scache3_data_px2] => :pcx_buf_top_pcx_scache3_data_px2
  port [:pcx_buf_top, :pcx_scache3_atom_px1] => :pcx_sctag3_atm_px1
  port [:pcx_buf_top, :pcx_scache2_data_rdy_px] => :pcx_sctag2_data_rdy_px1
  port [:pcx_buf_top, :pcx_scache2_data_px2] => :pcx_buf_top_pcx_scache2_data_px2
  port [:pcx_buf_top, :pcx_scache2_dat_px2_so_1] => :pcx_scache2_dat_px2_so_1
  port [:pcx_buf_top, :pcx_scache2_atom_px1] => :pcx_sctag2_atm_px1
  port [:pcx_buf_top, :pcx_scache1_data_rdy_px] => :pcx_sctag1_data_rdy_px1
  port [:pcx_buf_top, :pcx_scache1_data_px2] => :pcx_buf_top_pcx_scache1_data_px2
  port [:pcx_buf_top, :pcx_scache1_dat_px2_so_1] => :pcx_scache1_dat_px2_so_1
  port [:pcx_buf_top, :pcx_scache1_atom_px1] => :pcx_sctag1_atm_px1
  port [:pcx_buf_top, :pcx_scache0_data_rdy_px] => :pcx_sctag0_data_rdy_px1
  port [:pcx_buf_top, :pcx_scache0_data_px2] => :pcx_buf_top_pcx_scache0_data_px2
  port [:pcx_buf_top, :pcx_scache0_dat_px2_so_1] => :pcx_scache0_dat_px2_so_1
  port [:pcx_buf_top, :pcx_scache0_atom_px1] => :pcx_sctag0_atm_px1
  port [:pcx_buf_top, :pcx_iodata_px2_so_1] => :pcx_iodata_px2_so_1
  port [:pcx_buf_top, :pcx_io_data_rdy_px2] => :pcx_io_data_rdy_px2
  port [:pcx_buf_top, :pcx_io_data_px2] => :pcx_buf_top_pcx_io_data_px2
  port [:pcx_buf_top, :pcx_fpio_data_rdy_px2] => :pcx_fpio_data_rdy_px2
  port [:pcx_buf_top, :pcx_fpio_data_px2] => :pcx_buf_top_pcx_fpio_data_px2
  port [:pcx_buf_top, :pcx_buf_top_pt0_so_0] => :pcx_buf_top_pt0_so_0
  port [:pcx_buf_top, :io_pcx_stall_bufp3_pq] => :io_pcx_stall_bufp3_pq
  port [:pcx_buf_top, :arst_l_buf_fpio_inff] => :arst_l_buf_fpio_inff
  port [:pcx_buf_top, :arbpc4_pcxdp_shift_px] => :pcx_buf_top_arbpc4_pcxdp_shift_px
  port [:pcx_buf_top, :arbpc4_pcxdp_qsel1_pa_l] => :pcx_buf_top_arbpc4_pcxdp_qsel1_pa_l
  port [:pcx_buf_top, :arbpc4_pcxdp_qsel0_pa] => :pcx_buf_top_arbpc4_pcxdp_qsel0_pa
  port [:pcx_buf_top, :arbpc4_pcxdp_q0_hold_pa_l] => :pcx_buf_top_arbpc4_pcxdp_q0_hold_pa_l
  port [:pcx_buf_top, :arbpc4_pcxdp_grant_pa] => :pcx_buf_top_arbpc4_pcxdp_grant_pa
  port [:pcx_buf_top, :arbpc3_pcxdp_shift_px] => :pcx_buf_top_arbpc3_pcxdp_shift_px
  port [:pcx_buf_top, :arbpc3_pcxdp_qsel1_pa_l] => :pcx_buf_top_arbpc3_pcxdp_qsel1_pa_l
  port [:pcx_buf_top, :arbpc3_pcxdp_qsel0_pa] => :pcx_buf_top_arbpc3_pcxdp_qsel0_pa
  port [:pcx_buf_top, :arbpc3_pcxdp_q0_hold_pa_l] => :pcx_buf_top_arbpc3_pcxdp_q0_hold_pa_l
  port [:pcx_buf_top, :arbpc3_pcxdp_grant_pa] => :pcx_buf_top_arbpc3_pcxdp_grant_pa
  port [:pcx_buf_top, :arbpc2_pcxdp_shift_px] => :pcx_buf_top_arbpc2_pcxdp_shift_px
  port [:pcx_buf_top, :arbpc2_pcxdp_qsel1_pa_l] => :pcx_buf_top_arbpc2_pcxdp_qsel1_pa_l
  port [:pcx_buf_top, :arbpc2_pcxdp_qsel0_pa] => :pcx_buf_top_arbpc2_pcxdp_qsel0_pa
  port [:pcx_buf_top, :arbpc2_pcxdp_q0_hold_pa_l] => :pcx_buf_top_arbpc2_pcxdp_q0_hold_pa_l
  port [:pcx_buf_top, :arbpc2_pcxdp_grant_pa] => :pcx_buf_top_arbpc2_pcxdp_grant_pa
  port [:pcx_buf_top, :arbpc1_pcxdp_shift_px] => :pcx_buf_top_arbpc1_pcxdp_shift_px
  port [:pcx_buf_top, :arbpc1_pcxdp_qsel1_pa_l] => :pcx_buf_top_arbpc1_pcxdp_qsel1_pa_l
  port [:pcx_buf_top, :arbpc1_pcxdp_qsel0_pa] => :pcx_buf_top_arbpc1_pcxdp_qsel0_pa
  port [:pcx_buf_top, :arbpc1_pcxdp_q0_hold_pa_l] => :pcx_buf_top_arbpc1_pcxdp_q0_hold_pa_l
  port [:pcx_buf_top, :arbpc1_pcxdp_grant_pa] => :pcx_buf_top_arbpc1_pcxdp_grant_pa
  port [:pcx_buf_top, :arbpc0_pcxdp_shift_px] => :pcx_buf_top_arbpc0_pcxdp_shift_px
  port [:pcx_buf_top, :arbpc0_pcxdp_qsel1_pa_l] => :pcx_buf_top_arbpc0_pcxdp_qsel1_pa_l
  port [:pcx_buf_top, :arbpc0_pcxdp_qsel0_pa] => :pcx_buf_top_arbpc0_pcxdp_qsel0_pa
  port [:pcx_buf_top, :arbpc0_pcxdp_q0_hold_pa_l] => :pcx_buf_top_arbpc0_pcxdp_q0_hold_pa_l
  port [:pcx_buf_top, :arbpc0_pcxdp_grant_pa] => :pcx_buf_top_arbpc0_pcxdp_grant_pa
  port :spc7_pcx_req_pq => [:pcx_buf_top, :spc7_pcx_req_pq]
  port :spc7_pcx_atom_pq => [:pcx_buf_top, :spc7_pcx_atom_pq]
  port :spc6_pcx_req_pq => [:pcx_buf_top, :spc6_pcx_req_pq]
  port :spc6_pcx_atom_pq => [:pcx_buf_top, :spc6_pcx_atom_pq]
  port :spc5_pcx_req_pq => [:pcx_buf_top, :spc5_pcx_req_pq]
  port :spc5_pcx_atom_pq => [:pcx_buf_top, :spc5_pcx_atom_pq]
  port :spc4_pcx_req_pq => [:pcx_buf_top, :spc4_pcx_req_pq]
  port :spc4_pcx_atom_pq => [:pcx_buf_top, :spc4_pcx_atom_pq]
  port :spc3_pcx_req_pq => [:pcx_buf_top, :spc3_pcx_req_pq]
  port :spc3_pcx_atom_pq => [:pcx_buf_top, :spc3_pcx_atom_pq]
  port :spc2_pcx_req_pq => [:pcx_buf_top, :spc2_pcx_req_pq]
  port :spc2_pcx_atom_pq => [:pcx_buf_top, :spc2_pcx_atom_pq]
  port :spc1_pcx_req_pq => [:pcx_buf_top, :spc1_pcx_req_pq]
  port :spc1_pcx_atom_pq => [:pcx_buf_top, :spc1_pcx_atom_pq]
  port :spc0_pcx_req_pq => [:pcx_buf_top, :spc0_pcx_req_pq]
  port :spc0_pcx_atom_pq => [:pcx_buf_top, :spc0_pcx_atom_pq]
  port :pcx_dp_array02_so_1 => [:pcx_buf_top, :si_1]
  port :pcx_arb4_so_0 => [:pcx_buf_top, :si_0]
  port :se_buf5_top => [:pcx_buf_top, :se_buf5_top]
  port :se_buf5_bottom => [:pcx_buf_top, :se_buf5_bottom]
  port :se_buf4_top => [:pcx_buf_top, :se_buf4_top]
  port :se_buf4_bottom => [:pcx_buf_top, :se_buf4_bottom]
  port :se_buf3_top => [:pcx_buf_top, :se_buf3_top]
  port :se_buf3_middle => [:pcx_buf_top, :se_buf3_middle]
  port :se_buf3_bottom => [:pcx_buf_top, :se_buf3_bottom]
  port :se_buf2_top => [:pcx_buf_top, :se_buf2_top]
  port :se_buf2_bottom => [:pcx_buf_top, :se_buf2_bottom]
  port :se_buf1_top => [:pcx_buf_top, :se_buf1_top]
  port :se_buf1_bottom => [:pcx_buf_top, :se_buf1_bottom]
  port :se_buf0_middle => [:pcx_buf_top, :se_buf0_middle]
  port :sctag1_pcx_stall_pq => [:pcx_buf_top, :sctag1_pcx_stall_pq]
  port :sctag3_pcx_stall_pq => [:pcx_buf_top, :scache3_pcx_stall_pq]
  port :sctag0_pcx_stall_pq => [:pcx_buf_top, :scache0_pcx_stall_pq]
  port :rclk => [:pcx_buf_top, :rclk]
  port :pt1_so_1 => [:pcx_buf_top, :pt1_so_1]
  port :pcx_spc7_grant_pa => [:pcx_buf_top, :pcx_spc7_grant_pa]
  port :pcx_spc6_grant_pa => [:pcx_buf_top, :pcx_spc6_grant_pa]
  port :pcx_spc5_grant_pa => [:pcx_buf_top, :pcx_spc5_grant_pa]
  port :pcx_spc4_grant_pa => [:pcx_buf_top, :pcx_spc4_grant_pa]
  port :pcx_spc3_grant_pa => [:pcx_buf_top, :pcx_spc3_grant_pa]
  port :pcx_spc2_grant_pa => [:pcx_buf_top, :pcx_spc2_grant_pa]
  port :pcx_spc1_grant_pa => [:pcx_buf_top, :pcx_spc1_grant_pa]
  port :pcx_spc0_grant_pa => [:pcx_buf_top, :pcx_spc0_grant_pa]
  port :pcx_scache3_data_rdy_arb_px => [:pcx_buf_top, :pcx_scache3_data_rdy_arb_px]
  port :pcx_scache3_data_px_l => [:pcx_buf_top, :pcx_scache3_data_px_l]
  port :pcx_scache3_atom_px => [:pcx_buf_top, :pcx_scache3_atom_px]
  port :pcx_scache2_data_rdy_arb_px => [:pcx_buf_top, :pcx_scache2_data_rdy_arb_px]
  port :pcx_scache2_data_px_l => [:pcx_buf_top, :pcx_scache2_data_px_l]
  port :pcx_scache2_atom_px => [:pcx_buf_top, :pcx_scache2_atom_px]
  port :pcx_scache1_data_rdy_arb_px => [:pcx_buf_top, :pcx_scache1_data_rdy_arb_px]
  port :pcx_scache1_data_px_l => [:pcx_buf_top, :pcx_scache1_data_px_l]
  port :pcx_scache1_atom_px => [:pcx_buf_top, :pcx_scache1_atom_px]
  port :pcx_scache0_data_rdy_arb_px => [:pcx_buf_top, :pcx_scache0_data_rdy_arb_px]
  port :pcx_scache0_data_px_l => [:pcx_buf_top, :pcx_scache0_data_px_l]
  port :pcx_scache0_atom_px => [:pcx_buf_top, :pcx_scache0_atom_px]
  port :pcx_fpio_data_rdy_arb_px => [:pcx_buf_top, :pcx_fpio_data_rdy_arb_px]
  port :pcx_fpio_data_px_l => [:pcx_buf_top, :pcx_fpio_data_px_l]
  port :io_pcx_stall_pq => [:pcx_buf_top, :io_pcx_stall_pq]
  port :cpx_buf_top_pt0_so_1 => [:pcx_buf_top, :cpx_buf_top_pt0_so_1]
  port :cmp_arst_l => [:pcx_buf_top, :cmp_arst_l]
  port :ccx_clk_hdr_so_1 => [:pcx_buf_top, :ccx_clk_hdr_so_1]
  port :arbpc4_pcxdp_shift_arbbf_px => [:pcx_buf_top, :arbpc4_pcxdp_shift_arbbf_px]
  port :arbpc4_pcxdp_qsel1_arbbf_pa => [:pcx_buf_top, :arbpc4_pcxdp_qsel1_arbbf_pa_l]
  port :arbpc4_pcxdp_qsel0_arbbf_pa => [:pcx_buf_top, :arbpc4_pcxdp_qsel0_arbbf_pa]
  port :arbpc4_pcxdp_q0_hold_arbbf_pa => [:pcx_buf_top, :arbpc4_pcxdp_q0_hold_arbbf_pa_l]
  port :arbpc4_pcxdp_grant_arbbf_pa => [:pcx_buf_top, :arbpc4_pcxdp_grant_arbbf_pa]
  port :arbpc3_pcxdp_shift_arbbf_px => [:pcx_buf_top, :arbpc3_pcxdp_shift_arbbf_px]
  port :arbpc3_pcxdp_qsel1_arbbf_pa => [:pcx_buf_top, :arbpc3_pcxdp_qsel1_arbbf_pa_l]
  port :arbpc3_pcxdp_qsel0_arbbf_pa => [:pcx_buf_top, :arbpc3_pcxdp_qsel0_arbbf_pa]
  port :arbpc3_pcxdp_q0_hold_arbbf_pa => [:pcx_buf_top, :arbpc3_pcxdp_q0_hold_arbbf_pa_l]
  port :arbpc3_pcxdp_grant_arbbf_pa => [:pcx_buf_top, :arbpc3_pcxdp_grant_arbbf_pa]
  port :arbpc2_pcxdp_shift_arbbf_px => [:pcx_buf_top, :arbpc2_pcxdp_shift_arbbf_px]
  port :arbpc2_pcxdp_qsel1_arbbf_pa => [:pcx_buf_top, :arbpc2_pcxdp_qsel1_arbbf_pa_l]
  port :arbpc2_pcxdp_qsel0_arbbf_pa => [:pcx_buf_top, :arbpc2_pcxdp_qsel0_arbbf_pa]
  port :arbpc2_pcxdp_q0_hold_arbbf_pa => [:pcx_buf_top, :arbpc2_pcxdp_q0_hold_arbbf_pa_l]
  port :arbpc2_pcxdp_grant_arbbf_pa => [:pcx_buf_top, :arbpc2_pcxdp_grant_arbbf_pa]
  port :arbpc1_pcxdp_shift_arbbf_px => [:pcx_buf_top, :arbpc1_pcxdp_shift_arbbf_px]
  port :arbpc1_pcxdp_qsel1_arbbf_pa => [:pcx_buf_top, :arbpc1_pcxdp_qsel1_arbbf_pa_l]
  port :arbpc1_pcxdp_qsel0_arbbf_pa => [:pcx_buf_top, :arbpc1_pcxdp_qsel0_arbbf_pa]
  port :arbpc1_pcxdp_q0_hold_arbbf_pa => [:pcx_buf_top, :arbpc1_pcxdp_q0_hold_arbbf_pa_l]
  port :arbpc1_pcxdp_grant_arbbf_pa => [:pcx_buf_top, :arbpc1_pcxdp_grant_arbbf_pa]
  port :arbpc0_pcxdp_shift_arbbf_px => [:pcx_buf_top, :arbpc0_pcxdp_shift_arbbf_px]
  port :arbpc0_pcxdp_qsel1_arbbf_pa => [:pcx_buf_top, :arbpc0_pcxdp_qsel1_arbbf_pa_l]
  port :arbpc0_pcxdp_qsel0_arbbf_pa => [:pcx_buf_top, :arbpc0_pcxdp_qsel0_arbbf_pa]
  port :arbpc0_pcxdp_q0_hold_arbbf_pa => [:pcx_buf_top, :arbpc0_pcxdp_q0_hold_arbbf_pa_l]
  port :arbpc0_pcxdp_grant_arbbf_pa => [:pcx_buf_top, :arbpc0_pcxdp_grant_arbbf_pa]
  port :spc1_pcx_data_pa => [:pcx_buf_top, :spc1_pcx_data_pa]
  port :spc3_pcx_data_pa => [:pcx_buf_top, :spc3_pcx_data_pa]
  port :spc5_pcx_data_pa => [:pcx_buf_top, :spc5_pcx_data_pa]
  port :spc7_pcx_data_pa => [:pcx_buf_top, :spc7_pcx_data_pa]
  port :spc0_pcx_data_pa => [:pcx_buf_top, :spc0_pcx_data_pa]
  port :spc2_pcx_data_pa => [:pcx_buf_top, :spc2_pcx_data_pa]
  port :spc4_pcx_data_pa => [:pcx_buf_top, :spc4_pcx_data_pa]
  port :spc6_pcx_data_pa => [:pcx_buf_top, :spc6_pcx_data_pa]

  behavior do
    pcx_scache3_data_px_l <= pcx_dp_array_pcx_scache3_data_px_l
    pcx_scache2_data_px_l <= pcx_dp_array_pcx_scache2_data_px_l
    pcx_scache1_data_px_l <= pcx_dp_array_pcx_scache1_data_px_l
    pcx_scache0_data_px_l <= pcx_dp_array_pcx_scache0_data_px_l
    pcx_fpio_data_px_l <= pcx_dp_array_pcx_fpio_data_px_l
    arbpc0_pcxdp_shift_arbbf_px <= arb0_arb_dp_shift_x
    arbpc0_pcxdp_qsel1_arbbf_pa <= arb0_arb_dp_qsel1_a
    arbpc0_pcxdp_qsel0_arbbf_pa <= arb0_arb_dp_qsel0_a
    arbpc0_pcxdp_q0_hold_arbbf_pa <= arb0_arb_dp_q0_hold_a
    arbpc0_pcxdp_grant_arbbf_pa <= arb0_arb_dp_grant_a
    arb0_stall2_q <= lit(0, width: 1)
    arb0_src7_arb_req_q <= spc7_pcx_req_bufp3_pq[0]
    arb0_src6_arb_req_q <= spc6_pcx_req_bufp3_pq[0]
    arb0_src5_arb_req_q <= spc5_pcx_req_bufp3_pq[0]
    arb0_src4_arb_req_q <= spc4_pcx_req_bufp1_pq[0]
    arb0_src3_arb_req_q <= spc3_pcx_req_bufp1_pq[0]
    arb0_src2_arb_req_q <= spc2_pcx_req_bufp1_pq[0]
    arb0_src1_arb_req_q <= spc1_pcx_req_bufp1_pq[0]
    arb0_src0_arb_req_q <= spc0_pcx_req_bufp1_pq[0]
    arbpc1_pcxdp_shift_arbbf_px <= arb1_arb_dp_shift_x
    arbpc1_pcxdp_qsel1_arbbf_pa <= arb1_arb_dp_qsel1_a
    arbpc1_pcxdp_qsel0_arbbf_pa <= arb1_arb_dp_qsel0_a
    arbpc1_pcxdp_q0_hold_arbbf_pa <= arb1_arb_dp_q0_hold_a
    arbpc1_pcxdp_grant_arbbf_pa <= arb1_arb_dp_grant_a
    arb1_stall2_q <= lit(0, width: 1)
    arb1_src7_arb_req_q <= spc7_pcx_req_bufp3_pq[1]
    arb1_src6_arb_req_q <= spc6_pcx_req_bufp3_pq[1]
    arb1_src5_arb_req_q <= spc5_pcx_req_bufp3_pq[1]
    arb1_src4_arb_req_q <= spc4_pcx_req_bufp1_pq[1]
    arb1_src3_arb_req_q <= spc3_pcx_req_bufp1_pq[1]
    arb1_src2_arb_req_q <= spc2_pcx_req_bufp1_pq[1]
    arb1_src1_arb_req_q <= spc1_pcx_req_bufp1_pq[1]
    arb1_src0_arb_req_q <= spc0_pcx_req_bufp1_pq[1]
    arbpc2_pcxdp_shift_arbbf_px <= arb2_arb_dp_shift_x
    arbpc2_pcxdp_qsel1_arbbf_pa <= arb2_arb_dp_qsel1_a
    arbpc2_pcxdp_qsel0_arbbf_pa <= arb2_arb_dp_qsel0_a
    arbpc2_pcxdp_q0_hold_arbbf_pa <= arb2_arb_dp_q0_hold_a
    arbpc2_pcxdp_grant_arbbf_pa <= arb2_arb_dp_grant_a
    arb2_stall2_q <= lit(0, width: 1)
    arb2_src7_arb_req_q <= spc7_pcx_req_bufp3_pq[2]
    arb2_src6_arb_req_q <= spc6_pcx_req_bufp3_pq[2]
    arb2_src5_arb_req_q <= spc5_pcx_req_bufp3_pq[2]
    arb2_src4_arb_req_q <= spc4_pcx_req_bufp1_pq[2]
    arb2_src3_arb_req_q <= spc3_pcx_req_bufp1_pq[2]
    arb2_src2_arb_req_q <= spc2_pcx_req_bufp1_pq[2]
    arb2_src1_arb_req_q <= spc1_pcx_req_bufp1_pq[2]
    arb2_src0_arb_req_q <= spc0_pcx_req_bufp1_pq[2]
    arbpc3_pcxdp_shift_arbbf_px <= arb3_arb_dp_shift_x
    arbpc3_pcxdp_qsel1_arbbf_pa <= arb3_arb_dp_qsel1_a
    arbpc3_pcxdp_qsel0_arbbf_pa <= arb3_arb_dp_qsel0_a
    arbpc3_pcxdp_q0_hold_arbbf_pa <= arb3_arb_dp_q0_hold_a
    arbpc3_pcxdp_grant_arbbf_pa <= arb3_arb_dp_grant_a
    arb3_stall2_q <= lit(0, width: 1)
    arb3_src7_arb_req_q <= spc7_pcx_req_bufp3_pq[3]
    arb3_src6_arb_req_q <= spc6_pcx_req_bufp3_pq[3]
    arb3_src5_arb_req_q <= spc5_pcx_req_bufp3_pq[3]
    arb3_src4_arb_req_q <= spc4_pcx_req_bufp1_pq[3]
    arb3_src3_arb_req_q <= spc3_pcx_req_bufp1_pq[3]
    arb3_src2_arb_req_q <= spc2_pcx_req_bufp1_pq[3]
    arb3_src1_arb_req_q <= spc1_pcx_req_bufp1_pq[3]
    arb3_src0_arb_req_q <= spc0_pcx_req_bufp1_pq[3]
    arbpc4_pcxdp_shift_arbbf_px <= arb4_arb_dp_shift_x
    arbpc4_pcxdp_qsel1_arbbf_pa <= arb4_arb_dp_qsel1_a
    arbpc4_pcxdp_qsel0_arbbf_pa <= arb4_arb_dp_qsel0_a
    arbpc4_pcxdp_q0_hold_arbbf_pa <= arb4_arb_dp_q0_hold_a
    arbpc4_pcxdp_grant_arbbf_pa <= arb4_arb_dp_grant_a
    arb4_stall1_q <= lit(0, width: 1)
    arb4_src7_arb_req_q <= spc7_pcx_req_bufp3_pq[4]
    arb4_src6_arb_req_q <= spc6_pcx_req_bufp3_pq[4]
    arb4_src5_arb_req_q <= spc5_pcx_req_bufp3_pq[4]
    arb4_src4_arb_req_q <= spc4_pcx_req_bufp1_pq[4]
    arb4_src3_arb_req_q <= spc3_pcx_req_bufp1_pq[4]
    arb4_src2_arb_req_q <= spc2_pcx_req_bufp1_pq[4]
    arb4_src1_arb_req_q <= spc1_pcx_req_bufp1_pq[4]
    arb4_src0_arb_req_q <= spc0_pcx_req_bufp1_pq[4]
    spc7_pcx_req_bufp3_pq <= pcx_buf_top_spc7_pcx_req_bufp3_pq
    spc7_pcx_data_buf_pa <= pcx_buf_top_spc7_pcx_data_buf_pa
    spc6_pcx_req_bufp3_pq <= pcx_buf_top_spc6_pcx_req_bufp3_pq
    spc6_pcx_data_buf_pa <= pcx_buf_top_spc6_pcx_data_buf_pa
    spc5_pcx_req_bufp3_pq <= pcx_buf_top_spc5_pcx_req_bufp3_pq
    spc5_pcx_data_buf_pa <= pcx_buf_top_spc5_pcx_data_buf_pa
    spc4_pcx_req_bufp1_pq <= pcx_buf_top_spc4_pcx_req_bufp1_pq
    spc4_pcx_data_buf_pa <= pcx_buf_top_spc4_pcx_data_buf_pa
    spc3_pcx_req_bufp1_pq <= pcx_buf_top_spc3_pcx_req_bufp1_pq
    spc3_pcx_data_buf_pa <= pcx_buf_top_spc3_pcx_data_buf_pa
    spc2_pcx_req_bufp1_pq <= pcx_buf_top_spc2_pcx_req_bufp1_pq
    spc2_pcx_data_buf_pa <= pcx_buf_top_spc2_pcx_data_buf_pa
    spc1_pcx_req_bufp1_pq <= pcx_buf_top_spc1_pcx_req_bufp1_pq
    spc1_pcx_data_buf_pa <= pcx_buf_top_spc1_pcx_data_buf_pa
    spc0_pcx_req_bufp1_pq <= pcx_buf_top_spc0_pcx_req_bufp1_pq
    spc0_pcx_data_buf_pa <= pcx_buf_top_spc0_pcx_data_buf_pa
    pcx_spc7_grant_px <= pcx_buf_top_pcx_spc7_grant_px
    pcx_spc6_grant_px <= pcx_buf_top_pcx_spc6_grant_px
    pcx_spc5_grant_px <= pcx_buf_top_pcx_spc5_grant_px
    pcx_spc4_grant_px <= pcx_buf_top_pcx_spc4_grant_px
    pcx_spc3_grant_px <= pcx_buf_top_pcx_spc3_grant_px
    pcx_spc2_grant_px <= pcx_buf_top_pcx_spc2_grant_px
    pcx_spc1_grant_px <= pcx_buf_top_pcx_spc1_grant_px
    pcx_spc0_grant_px <= pcx_buf_top_pcx_spc0_grant_px
    pcx_sctag3_data_px2 <= pcx_buf_top_pcx_scache3_data_px2
    pcx_sctag2_data_px2 <= pcx_buf_top_pcx_scache2_data_px2
    pcx_sctag1_data_px2 <= pcx_buf_top_pcx_scache1_data_px2
    pcx_sctag0_data_px2 <= pcx_buf_top_pcx_scache0_data_px2
    pcx_io_data_px2 <= pcx_buf_top_pcx_io_data_px2
    pcx_fpio_data_px2 <= pcx_buf_top_pcx_fpio_data_px2
    arbpc4_pcxdp_shift_px <= pcx_buf_top_arbpc4_pcxdp_shift_px
    arbpc4_pcxdp_qsel1_pa_l <= pcx_buf_top_arbpc4_pcxdp_qsel1_pa_l
    arbpc4_pcxdp_qsel0_pa <= pcx_buf_top_arbpc4_pcxdp_qsel0_pa
    arbpc4_pcxdp_q0_hold_pa_l <= pcx_buf_top_arbpc4_pcxdp_q0_hold_pa_l
    arbpc4_pcxdp_grant_pa <= pcx_buf_top_arbpc4_pcxdp_grant_pa
    arbpc3_pcxdp_shift_px <= pcx_buf_top_arbpc3_pcxdp_shift_px
    arbpc3_pcxdp_qsel1_pa_l <= pcx_buf_top_arbpc3_pcxdp_qsel1_pa_l
    arbpc3_pcxdp_qsel0_pa <= pcx_buf_top_arbpc3_pcxdp_qsel0_pa
    arbpc3_pcxdp_q0_hold_pa_l <= pcx_buf_top_arbpc3_pcxdp_q0_hold_pa_l
    arbpc3_pcxdp_grant_pa <= pcx_buf_top_arbpc3_pcxdp_grant_pa
    arbpc2_pcxdp_shift_px <= pcx_buf_top_arbpc2_pcxdp_shift_px
    arbpc2_pcxdp_qsel1_pa_l <= pcx_buf_top_arbpc2_pcxdp_qsel1_pa_l
    arbpc2_pcxdp_qsel0_pa <= pcx_buf_top_arbpc2_pcxdp_qsel0_pa
    arbpc2_pcxdp_q0_hold_pa_l <= pcx_buf_top_arbpc2_pcxdp_q0_hold_pa_l
    arbpc2_pcxdp_grant_pa <= pcx_buf_top_arbpc2_pcxdp_grant_pa
    arbpc1_pcxdp_shift_px <= pcx_buf_top_arbpc1_pcxdp_shift_px
    arbpc1_pcxdp_qsel1_pa_l <= pcx_buf_top_arbpc1_pcxdp_qsel1_pa_l
    arbpc1_pcxdp_qsel0_pa <= pcx_buf_top_arbpc1_pcxdp_qsel0_pa
    arbpc1_pcxdp_q0_hold_pa_l <= pcx_buf_top_arbpc1_pcxdp_q0_hold_pa_l
    arbpc1_pcxdp_grant_pa <= pcx_buf_top_arbpc1_pcxdp_grant_pa
    arbpc0_pcxdp_shift_px <= pcx_buf_top_arbpc0_pcxdp_shift_px
    arbpc0_pcxdp_qsel1_pa_l <= pcx_buf_top_arbpc0_pcxdp_qsel1_pa_l
    arbpc0_pcxdp_qsel0_pa <= pcx_buf_top_arbpc0_pcxdp_qsel0_pa
    arbpc0_pcxdp_q0_hold_pa_l <= pcx_buf_top_arbpc0_pcxdp_q0_hold_pa_l
    arbpc0_pcxdp_grant_pa <= pcx_buf_top_arbpc0_pcxdp_grant_pa
    pcx_spc7_grant_pa <= cat(
      arb4_arb_src7_grant_a, arb3_arb_src7_grant_a, arb2_arb_src7_grant_a, arb1_arb_src7_grant_a,
      arb0_arb_src7_grant_a
    )
    pcx_spc6_grant_pa <= cat(
      arb4_arb_src6_grant_a, arb3_arb_src6_grant_a, arb2_arb_src6_grant_a, arb1_arb_src6_grant_a,
      arb0_arb_src6_grant_a
    )
    pcx_spc5_grant_pa <= cat(
      arb4_arb_src5_grant_a, arb3_arb_src5_grant_a, arb2_arb_src5_grant_a, arb1_arb_src5_grant_a,
      arb0_arb_src5_grant_a
    )
    pcx_spc4_grant_pa <= cat(
      arb4_arb_src4_grant_a, arb3_arb_src4_grant_a, arb2_arb_src4_grant_a, arb1_arb_src4_grant_a,
      arb0_arb_src4_grant_a
    )
    pcx_spc3_grant_pa <= cat(
      arb4_arb_src3_grant_a, arb3_arb_src3_grant_a, arb2_arb_src3_grant_a, arb1_arb_src3_grant_a,
      arb0_arb_src3_grant_a
    )
    pcx_spc2_grant_pa <= cat(
      arb4_arb_src2_grant_a, arb3_arb_src2_grant_a, arb2_arb_src2_grant_a, arb1_arb_src2_grant_a,
      arb0_arb_src2_grant_a
    )
    pcx_spc1_grant_pa <= cat(
      arb4_arb_src1_grant_a, arb3_arb_src1_grant_a, arb2_arb_src1_grant_a, arb1_arb_src1_grant_a,
      arb0_arb_src1_grant_a
    )
    pcx_spc0_grant_pa <= cat(
      arb4_arb_src0_grant_a, arb3_arb_src0_grant_a, arb2_arb_src0_grant_a, arb1_arb_src0_grant_a,
      arb0_arb_src0_grant_a
    )
  end
end
