# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ccx.v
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

# design/sys/iop/ccx/rtl/ccx.v:26 (fixed configuration)
class Ccx < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx"
  end

  input :phase_10ps
  output :clock_disagree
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
  output :pcx_iob_data_rdy_px2
  output :pcx_iob_data_px2, width: 124
  output :pcx_fp_data_rdy_px2
  output :pcx_fp_data_px2, width: 124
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
  output :cpx_sctag3_grant_cx, width: 8
  output :cpx_sctag2_grant_cx, width: 8
  output :cpx_sctag1_grant_cx, width: 8
  output :cpx_sctag0_grant_cx, width: 8
  output :cpx_iob_grant_cx2, width: 8
  output :ccx_scanout1
  output :ccx_scanout0
  output :rclk
  input :spc7_pcx_req_pq, width: 5
  input :spc7_pcx_data_pa, width: 124
  input :spc7_pcx_atom_pq
  input :spc6_pcx_req_pq, width: 5
  input :spc6_pcx_data_pa, width: 124
  input :spc6_pcx_atom_pq
  input :spc5_pcx_req_pq, width: 5
  input :spc5_pcx_data_pa, width: 124
  input :spc5_pcx_atom_pq
  input :spc4_pcx_req_pq, width: 5
  input :spc4_pcx_data_pa, width: 124
  input :spc4_pcx_atom_pq
  input :spc3_pcx_req_pq, width: 5
  input :spc3_pcx_data_pa, width: 124
  input :spc3_pcx_atom_pq
  input :spc2_pcx_req_pq, width: 5
  input :spc2_pcx_data_pa, width: 124
  input :spc2_pcx_atom_pq
  input :spc1_pcx_req_pq, width: 5
  input :spc1_pcx_data_pa, width: 124
  input :spc1_pcx_atom_pq
  input :spc0_pcx_req_pq, width: 5
  input :spc0_pcx_data_pa, width: 124
  input :spc0_pcx_atom_pq
  input :sctag3_pcx_stall_pq
  input :sctag3_cpx_req_cq, width: 8
  input :sctag3_cpx_data_ca, width: 145
  input :sctag3_cpx_atom_cq
  input :sctag2_pcx_stall_pq
  input :sctag2_cpx_req_cq, width: 8
  input :sctag2_cpx_data_ca, width: 145
  input :sctag2_cpx_atom_cq
  input :sctag1_pcx_stall_pq
  input :sctag1_cpx_req_cq, width: 8
  input :sctag1_cpx_data_ca, width: 145
  input :sctag1_cpx_atom_cq
  input :sctag0_pcx_stall_pq
  input :sctag0_cpx_req_cq, width: 8
  input :sctag0_cpx_data_ca, width: 145
  input :sctag0_cpx_atom_cq
  input :iob_cpx_req_cq, width: 8
  input :iob_cpx_data_ca, width: 145
  input :global_shift_enable
  input :gdbginit_l
  input :gclk, width: 2
  input :fp_cpx_req_cq, width: 8
  input :fp_cpx_data_ca, width: 145
  input :ctu_tst_short_chain
  input :ctu_tst_scanmode
  input :ctu_tst_scan_disable
  input :ctu_tst_pre_grst_l
  input :ctu_tst_macrotest
  input :cmp_grst_l
  input :cmp_arst_l
  input :clk_ccx_cken
  input :ccx_scanin1
  input :ccx_scanin0
  input :adbginit_l
  input :iob_pcx_stall_pq

  wire :adbginit_l_buf0_middle
  wire :adbginit_l_buf1_middle
  wire :adbginit_l_buf2_middle
  wire :adbginit_l_buf3_middle
  wire :adbginit_l_buf4_middle
  wire :adbginit_l_buf5_middle
  wire :adbginit_l_buf6_middle
  wire :arst_l_buf_fpio_inff
  wire :ccx_clk_hdr_so_1
  wire :ccx_gdbginit_l
  wire :cpx_arb7_so_1
  wire :cpx_buf_top_pt0_so_1
  wire :cpx_dp_half_array_odd_so_0
  wire :pcx_buf_top_pt0_so_0
  wire :pcx_iodata_px2_so_1
  wire :pcx_scache0_dat_px2_so_1
  wire :pcx_scache1_dat_px2_so_1
  wire :pcx_scache2_dat_px2_so_1
  wire :pt1_so_1
  wire :rst_l_buf1_middle
  wire :rst_l_buf2_middle
  wire :rst_l_buf3_middle
  wire :rst_l_buf4_middle
  wire :rst_l_buf5_middle
  wire :rst_l_buf6_middle
  wire :se
  wire :se_buf0_middle
  wire :se_buf1_bottom
  wire :se_buf1_middle
  wire :se_buf1_top
  wire :se_buf2_bottom
  wire :se_buf2_middle
  wire :se_buf2_top
  wire :se_buf3_bottom
  wire :se_buf3_middle
  wire :se_buf3_top
  wire :se_buf4_bottom
  wire :se_buf4_middle
  wire :se_buf4_top
  wire :se_buf5_bottom
  wire :se_buf5_middle
  wire :se_buf5_top
  wire :se_buf6_middle
  wire :ccx_test_stub_short_chain_so_0
  wire :ccx_test_stub_short_chain_so_1
  wire :ccx_test_stub_long_chain_so_2
  wire :ccx_test_stub_short_chain_so_2
  wire :cpx_cpx_io_grant_cx2, width: 8
  wire :cpx_cpx_sctag0_grant_cx, width: 8
  wire :cpx_cpx_sctag1_grant_cx, width: 8
  wire :cpx_cpx_sctag2_grant_cx, width: 8
  wire :cpx_cpx_sctag3_grant_cx, width: 8
  wire :cpx_cpx_spc0_data_cx2, width: 145
  wire :cpx_cpx_spc1_data_cx2, width: 145
  wire :cpx_cpx_spc2_data_cx2, width: 145
  wire :cpx_cpx_spc3_data_cx2, width: 145
  wire :cpx_cpx_spc4_data_cx2, width: 145
  wire :cpx_cpx_spc5_data_cx2, width: 145
  wire :cpx_cpx_spc6_data_cx2, width: 145
  wire :cpx_cpx_spc7_data_cx2, width: 145
  wire :pcx_pcx_spc7_grant_px, width: 5
  wire :pcx_pcx_spc6_grant_px, width: 5
  wire :pcx_pcx_spc5_grant_px, width: 5
  wire :pcx_pcx_spc4_grant_px, width: 5
  wire :pcx_pcx_spc3_grant_px, width: 5
  wire :pcx_pcx_spc2_grant_px, width: 5
  wire :pcx_pcx_spc1_grant_px, width: 5
  wire :pcx_pcx_spc0_grant_px, width: 5
  wire :pcx_pcx_sctag3_data_px2, width: 124
  wire :pcx_pcx_sctag2_data_px2, width: 124
  wire :pcx_pcx_sctag1_data_px2, width: 124
  wire :pcx_pcx_sctag0_data_px2, width: 124
  wire :pcx_pcx_io_data_px2, width: 124
  wire :pcx_pcx_fpio_data_px2, width: 124
  wire :buf_global_top1_rst_l
  wire :buf_global_top1_adbginit_l
  wire :buf_global_top2_rst_l
  wire :buf_global_top2_adbginit_l
  wire :buf_global_top3_rst_l
  wire :buf_global_top3_adbginit_l
  wire :buf_global_top4_rst_l
  wire :buf_global_top4_adbginit_l
  wire :buf_global_top5_rst_l
  wire :buf_global_top5_adbginit_l
  wire :buf_global_bottom1_rst_l
  wire :buf_global_bottom1_adbginit_l
  wire :buf_global_bottom2_rst_l
  wire :buf_global_bottom2_adbginit_l
  wire :buf_global_bottom3_rst_l
  wire :buf_global_bottom3_adbginit_l
  wire :buf_global_bottom4_rst_l
  wire :buf_global_bottom4_adbginit_l
  wire :buf_global_bottom5_rst_l
  wire :buf_global_bottom5_adbginit_l
  wire :buf_global_middle0_rst_l

  instance :ccx_hdr, BwClkClCcxCmp
  port :phase_10ps => [:ccx_hdr, :phase_10ps]
  port [:ccx_hdr, :clock_disagree] => :clock_disagree
  port [:ccx_hdr, :so] => :ccx_clk_hdr_so_1
  port :cmp_grst_l => [:ccx_hdr, :grst_l]
  port :gdbginit_l => [:ccx_hdr, :gdbginit_l]
  port :gclk => [:ccx_hdr, :gclk]
  port [:ccx_hdr, :dbginit_l] => :ccx_gdbginit_l
  port [:ccx_hdr, :rclk] => :rclk
  port :pcx_scache0_dat_px2_so_1 => [:ccx_hdr, :si]
  port :se_buf5_middle => [:ccx_hdr, :se]
  port :se_buf2_middle => [:ccx_hdr, :se2]
  port :adbginit_l_buf5_middle => [:ccx_hdr, :adbginit_l]
  port :arst_l_buf_fpio_inff => [:ccx_hdr, :arst_l]
  port :arst_l_buf_fpio_inff => [:ccx_hdr, :arst2_l]
  port :clk_ccx_cken => [:ccx_hdr, :cluster_cken]

  instance :ccx_test_stub, TestStubScan
  port [:ccx_test_stub, :se] => :se
  port [:ccx_test_stub, :so_0] => :ccx_scanout0
  port [:ccx_test_stub, :so_1] => :ccx_scanout1
  port :ctu_tst_pre_grst_l => [:ccx_test_stub, :ctu_tst_pre_grst_l]
  port :cmp_arst_l => [:ccx_test_stub, :arst_l]
  port :global_shift_enable => [:ccx_test_stub, :global_shift_enable]
  port :ctu_tst_scan_disable => [:ccx_test_stub, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:ccx_test_stub, :ctu_tst_scanmode]
  port :ctu_tst_macrotest => [:ccx_test_stub, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:ccx_test_stub, :ctu_tst_short_chain]
  port :cpx_dp_half_array_odd_so_0 => [:ccx_test_stub, :long_chain_so_0]
  port :ccx_test_stub_short_chain_so_0 => [:ccx_test_stub, :short_chain_so_0]
  port :pcx_iodata_px2_so_1 => [:ccx_test_stub, :long_chain_so_1]
  port :ccx_test_stub_short_chain_so_1 => [:ccx_test_stub, :short_chain_so_1]
  port :ccx_test_stub_long_chain_so_2 => [:ccx_test_stub, :long_chain_so_2]
  port :ccx_test_stub_short_chain_so_2 => [:ccx_test_stub, :short_chain_so_2]

  instance :cpx, Cpx
  port [:cpx, :cpx_io_grant_cx2] => :cpx_cpx_io_grant_cx2
  port [:cpx, :cpx_sctag0_grant_cx] => :cpx_cpx_sctag0_grant_cx
  port [:cpx, :cpx_sctag1_grant_cx] => :cpx_cpx_sctag1_grant_cx
  port [:cpx, :cpx_sctag2_grant_cx] => :cpx_cpx_sctag2_grant_cx
  port [:cpx, :cpx_sctag3_grant_cx] => :cpx_cpx_sctag3_grant_cx
  port [:cpx, :cpx_spc0_data_cx2] => :cpx_cpx_spc0_data_cx2
  port [:cpx, :cpx_spc0_data_rdy_cx2] => :cpx_spc0_data_rdy_cx2
  port [:cpx, :cpx_spc1_data_cx2] => :cpx_cpx_spc1_data_cx2
  port [:cpx, :cpx_spc1_data_rdy_cx2] => :cpx_spc1_data_rdy_cx2
  port [:cpx, :cpx_spc2_data_cx2] => :cpx_cpx_spc2_data_cx2
  port [:cpx, :cpx_spc2_data_rdy_cx2] => :cpx_spc2_data_rdy_cx2
  port [:cpx, :cpx_spc3_data_cx2] => :cpx_cpx_spc3_data_cx2
  port [:cpx, :cpx_spc3_data_rdy_cx2] => :cpx_spc3_data_rdy_cx2
  port [:cpx, :cpx_spc4_data_cx2] => :cpx_cpx_spc4_data_cx2
  port [:cpx, :cpx_spc4_data_rdy_cx2] => :cpx_spc4_data_rdy_cx2
  port [:cpx, :cpx_spc5_data_cx2] => :cpx_cpx_spc5_data_cx2
  port [:cpx, :cpx_spc5_data_rdy_cx2] => :cpx_spc5_data_rdy_cx2
  port [:cpx, :cpx_spc6_data_cx2] => :cpx_cpx_spc6_data_cx2
  port [:cpx, :cpx_spc6_data_rdy_cx2] => :cpx_spc6_data_rdy_cx2
  port [:cpx, :cpx_spc7_data_cx2] => :cpx_cpx_spc7_data_cx2
  port [:cpx, :cpx_spc7_data_rdy_cx2] => :cpx_spc7_data_rdy_cx2
  port [:cpx, :cpx_dp_half_array_odd_so_0] => :cpx_dp_half_array_odd_so_0
  port [:cpx, :cpx_arb7_so_1] => :cpx_arb7_so_1
  port [:cpx, :pt1_so_1] => :pt1_so_1
  port [:cpx, :cpx_buf_top_pt0_so_1] => :cpx_buf_top_pt0_so_1
  port :ccx_scanin1 => [:cpx, :si_1]
  port :pcx_buf_top_pt0_so_0 => [:cpx, :si_0]
  port :se_buf6_middle => [:cpx, :se_buf6_middle]
  port :se_buf5_middle => [:cpx, :se_buf5_middle]
  port :se_buf4_top => [:cpx, :se_buf4_top]
  port :se_buf4_middle => [:cpx, :se_buf4_middle]
  port :se_buf4_bottom => [:cpx, :se_buf4_bottom]
  port :se_buf3_top => [:cpx, :se_buf3_top]
  port :se_buf3_middle => [:cpx, :se_buf3_middle]
  port :se_buf2_top => [:cpx, :se_buf2_top]
  port :se_buf2_bottom => [:cpx, :se_buf2_bottom]
  port :se_buf1_top => [:cpx, :se_buf1_top]
  port :se_buf1_bottom => [:cpx, :se_buf1_bottom]
  port :se_buf0_middle => [:cpx, :se_buf0_middle]
  port :sctag3_cpx_req_cq => [:cpx, :sctag3_cpx_req_cq]
  port :sctag3_cpx_atom_cq => [:cpx, :sctag3_cpx_atom_cq]
  port :sctag2_cpx_req_cq => [:cpx, :sctag2_cpx_req_cq]
  port :sctag2_cpx_atom_cq => [:cpx, :sctag2_cpx_atom_cq]
  port :sctag1_cpx_req_cq => [:cpx, :sctag1_cpx_req_cq]
  port :sctag1_cpx_atom_cq => [:cpx, :sctag1_cpx_atom_cq]
  port :sctag0_cpx_req_cq => [:cpx, :sctag0_cpx_req_cq]
  port :sctag0_cpx_atom_cq => [:cpx, :sctag0_cpx_atom_cq]
  port :rst_l_buf6_middle => [:cpx, :rst_l_buf6_middle]
  port :rst_l_buf5_middle => [:cpx, :rst_l_buf5_middle]
  port :rst_l_buf4_middle => [:cpx, :rst_l_buf4_middle]
  port :rst_l_buf3_middle => [:cpx, :rst_l_buf3_middle]
  port :rclk => [:cpx, :rclk]
  port :pcx_scache2_dat_px2_so_1 => [:cpx, :pcx_scache2_dat_px2_so_1]
  port :pcx_scache1_dat_px2_so_1 => [:cpx, :pcx_scache1_dat_px2_so_1]
  port :iob_cpx_req_cq => [:cpx, :io_cpx_req_cq]
  port :fp_cpx_req_cq => [:cpx, :fp_cpx_req_cq]
  port :adbginit_l_buf6_middle => [:cpx, :adbginit_l_buf6_middle]
  port :adbginit_l_buf5_middle => [:cpx, :adbginit_l_buf5_middle]
  port :adbginit_l_buf4_middle => [:cpx, :adbginit_l_buf4_middle]
  port :adbginit_l_buf3_middle => [:cpx, :adbginit_l_buf3_middle]
  port :sctag3_cpx_data_ca => [:cpx, :sctag3_cpx_data_ca]
  port :sctag2_cpx_data_ca => [:cpx, :sctag2_cpx_data_ca]
  port :sctag1_cpx_data_ca => [:cpx, :sctag1_cpx_data_ca]
  port :sctag0_cpx_data_ca => [:cpx, :sctag0_cpx_data_ca]
  port :iob_cpx_data_ca => [:cpx, :io_cpx_data_ca]
  port :fp_cpx_data_ca => [:cpx, :fp_cpx_data_ca]

  instance :pcx, Pcx
  port [:pcx, :pcx_spc7_grant_px] => :pcx_pcx_spc7_grant_px
  port [:pcx, :pcx_spc6_grant_px] => :pcx_pcx_spc6_grant_px
  port [:pcx, :pcx_spc5_grant_px] => :pcx_pcx_spc5_grant_px
  port [:pcx, :pcx_spc4_grant_px] => :pcx_pcx_spc4_grant_px
  port [:pcx, :pcx_spc3_grant_px] => :pcx_pcx_spc3_grant_px
  port [:pcx, :pcx_spc2_grant_px] => :pcx_pcx_spc2_grant_px
  port [:pcx, :pcx_spc1_grant_px] => :pcx_pcx_spc1_grant_px
  port [:pcx, :pcx_spc0_grant_px] => :pcx_pcx_spc0_grant_px
  port [:pcx, :pcx_sctag3_data_rdy_px1] => :pcx_sctag3_data_rdy_px1
  port [:pcx, :pcx_sctag3_data_px2] => :pcx_pcx_sctag3_data_px2
  port [:pcx, :pcx_sctag3_atm_px1] => :pcx_sctag3_atm_px1
  port [:pcx, :pcx_sctag2_data_rdy_px1] => :pcx_sctag2_data_rdy_px1
  port [:pcx, :pcx_sctag2_data_px2] => :pcx_pcx_sctag2_data_px2
  port [:pcx, :pcx_sctag2_atm_px1] => :pcx_sctag2_atm_px1
  port [:pcx, :pcx_sctag1_data_rdy_px1] => :pcx_sctag1_data_rdy_px1
  port [:pcx, :pcx_sctag1_data_px2] => :pcx_pcx_sctag1_data_px2
  port [:pcx, :pcx_sctag1_atm_px1] => :pcx_sctag1_atm_px1
  port [:pcx, :pcx_sctag0_data_rdy_px1] => :pcx_sctag0_data_rdy_px1
  port [:pcx, :pcx_sctag0_data_px2] => :pcx_pcx_sctag0_data_px2
  port [:pcx, :pcx_sctag0_atm_px1] => :pcx_sctag0_atm_px1
  port [:pcx, :pcx_scache2_dat_px2_so_1] => :pcx_scache2_dat_px2_so_1
  port [:pcx, :pcx_scache1_dat_px2_so_1] => :pcx_scache1_dat_px2_so_1
  port [:pcx, :pcx_scache0_dat_px2_so_1] => :pcx_scache0_dat_px2_so_1
  port [:pcx, :pcx_iodata_px2_so_1] => :pcx_iodata_px2_so_1
  port [:pcx, :pcx_io_data_rdy_px2] => :pcx_iob_data_rdy_px2
  port [:pcx, :pcx_io_data_px2] => :pcx_pcx_io_data_px2
  port [:pcx, :pcx_fpio_data_rdy_px2] => :pcx_fp_data_rdy_px2
  port [:pcx, :pcx_fpio_data_px2] => :pcx_pcx_fpio_data_px2
  port [:pcx, :pcx_buf_top_pt0_so_0] => :pcx_buf_top_pt0_so_0
  port [:pcx, :arst_l_buf_fpio_inff] => :arst_l_buf_fpio_inff
  port :spc7_pcx_req_pq => [:pcx, :spc7_pcx_req_pq]
  port :spc7_pcx_atom_pq => [:pcx, :spc7_pcx_atom_pq]
  port :spc6_pcx_req_pq => [:pcx, :spc6_pcx_req_pq]
  port :spc6_pcx_atom_pq => [:pcx, :spc6_pcx_atom_pq]
  port :spc5_pcx_req_pq => [:pcx, :spc5_pcx_req_pq]
  port :spc5_pcx_atom_pq => [:pcx, :spc5_pcx_atom_pq]
  port :spc4_pcx_req_pq => [:pcx, :spc4_pcx_req_pq]
  port :spc4_pcx_atom_pq => [:pcx, :spc4_pcx_atom_pq]
  port :spc3_pcx_req_pq => [:pcx, :spc3_pcx_req_pq]
  port :spc3_pcx_atom_pq => [:pcx, :spc3_pcx_atom_pq]
  port :spc2_pcx_req_pq => [:pcx, :spc2_pcx_req_pq]
  port :spc2_pcx_atom_pq => [:pcx, :spc2_pcx_atom_pq]
  port :spc1_pcx_req_pq => [:pcx, :spc1_pcx_req_pq]
  port :spc1_pcx_atom_pq => [:pcx, :spc1_pcx_atom_pq]
  port :spc0_pcx_req_pq => [:pcx, :spc0_pcx_req_pq]
  port :spc0_pcx_atom_pq => [:pcx, :spc0_pcx_atom_pq]
  port :cpx_arb7_so_1 => [:pcx, :si_1]
  port :ccx_scanin0 => [:pcx, :si_0]
  port :se_buf5_top => [:pcx, :se_buf5_top]
  port :se_buf5_bottom => [:pcx, :se_buf5_bottom]
  port :se_buf4_top => [:pcx, :se_buf4_top]
  port :se_buf4_bottom => [:pcx, :se_buf4_bottom]
  port :se_buf3_top => [:pcx, :se_buf3_top]
  port :se_buf3_middle => [:pcx, :se_buf3_middle]
  port :se_buf3_bottom => [:pcx, :se_buf3_bottom]
  port :se_buf2_top => [:pcx, :se_buf2_top]
  port :se_buf2_middle => [:pcx, :se_buf2_middle]
  port :se_buf2_bottom => [:pcx, :se_buf2_bottom]
  port :se_buf1_top => [:pcx, :se_buf1_top]
  port :se_buf1_middle => [:pcx, :se_buf1_middle]
  port :se_buf1_bottom => [:pcx, :se_buf1_bottom]
  port :se_buf0_middle => [:pcx, :se_buf0_middle]
  port :sctag3_pcx_stall_pq => [:pcx, :sctag3_pcx_stall_pq]
  port :sctag2_pcx_stall_pq => [:pcx, :sctag2_pcx_stall_pq]
  port :sctag1_pcx_stall_pq => [:pcx, :sctag1_pcx_stall_pq]
  port :sctag0_pcx_stall_pq => [:pcx, :sctag0_pcx_stall_pq]
  port :rst_l_buf2_middle => [:pcx, :rst_l_buf2_middle]
  port :rst_l_buf1_middle => [:pcx, :rst_l_buf1_middle]
  port :rclk => [:pcx, :rclk]
  port :pt1_so_1 => [:pcx, :pt1_so_1]
  port :iob_pcx_stall_pq => [:pcx, :io_pcx_stall_pq]
  port :cpx_buf_top_pt0_so_1 => [:pcx, :cpx_buf_top_pt0_so_1]
  port :cmp_arst_l => [:pcx, :cmp_arst_l]
  port :ccx_clk_hdr_so_1 => [:pcx, :ccx_clk_hdr_so_1]
  port :adbginit_l_buf2_middle => [:pcx, :adbginit_l_buf2_middle]
  port :adbginit_l_buf1_middle => [:pcx, :adbginit_l_buf1_middle]
  port :spc0_pcx_data_pa => [:pcx, :spc0_pcx_data_pa]
  port :spc1_pcx_data_pa => [:pcx, :spc1_pcx_data_pa]
  port :spc2_pcx_data_pa => [:pcx, :spc2_pcx_data_pa]
  port :spc3_pcx_data_pa => [:pcx, :spc3_pcx_data_pa]
  port :spc4_pcx_data_pa => [:pcx, :spc4_pcx_data_pa]
  port :spc5_pcx_data_pa => [:pcx, :spc5_pcx_data_pa]
  port :spc6_pcx_data_pa => [:pcx, :spc6_pcx_data_pa]
  port :spc7_pcx_data_pa => [:pcx, :spc7_pcx_data_pa]

  instance :buf_global_top1, CcxGlobalIntBuf
  port [:buf_global_top1, :se_buf] => :se_buf1_top
  port :buf_global_top1_rst_l => [:buf_global_top1, :rst_l]
  port :se => [:buf_global_top1, :se]
  port :buf_global_top1_adbginit_l => [:buf_global_top1, :adbginit_l]

  instance :buf_global_top2, CcxGlobalIntBuf
  port [:buf_global_top2, :se_buf] => :se_buf2_top
  port :buf_global_top2_rst_l => [:buf_global_top2, :rst_l]
  port :se_buf1_top => [:buf_global_top2, :se]
  port :buf_global_top2_adbginit_l => [:buf_global_top2, :adbginit_l]

  instance :buf_global_top3, CcxGlobalIntBuf
  port [:buf_global_top3, :se_buf] => :se_buf3_top
  port :buf_global_top3_rst_l => [:buf_global_top3, :rst_l]
  port :se_buf2_top => [:buf_global_top3, :se]
  port :buf_global_top3_adbginit_l => [:buf_global_top3, :adbginit_l]

  instance :buf_global_top4, CcxGlobalIntBuf
  port [:buf_global_top4, :se_buf] => :se_buf4_top
  port :buf_global_top4_rst_l => [:buf_global_top4, :rst_l]
  port :se_buf3_top => [:buf_global_top4, :se]
  port :buf_global_top4_adbginit_l => [:buf_global_top4, :adbginit_l]

  instance :buf_global_top5, CcxGlobalIntBuf
  port [:buf_global_top5, :se_buf] => :se_buf5_top
  port :buf_global_top5_rst_l => [:buf_global_top5, :rst_l]
  port :se_buf4_top => [:buf_global_top5, :se]
  port :buf_global_top5_adbginit_l => [:buf_global_top5, :adbginit_l]

  instance :buf_global_bottom1, CcxGlobalIntBuf
  port [:buf_global_bottom1, :se_buf] => :se_buf1_bottom
  port :buf_global_bottom1_rst_l => [:buf_global_bottom1, :rst_l]
  port :se => [:buf_global_bottom1, :se]
  port :buf_global_bottom1_adbginit_l => [:buf_global_bottom1, :adbginit_l]

  instance :buf_global_bottom2, CcxGlobalIntBuf
  port [:buf_global_bottom2, :se_buf] => :se_buf2_bottom
  port :buf_global_bottom2_rst_l => [:buf_global_bottom2, :rst_l]
  port :se_buf1_bottom => [:buf_global_bottom2, :se]
  port :buf_global_bottom2_adbginit_l => [:buf_global_bottom2, :adbginit_l]

  instance :buf_global_bottom3, CcxGlobalIntBuf
  port [:buf_global_bottom3, :se_buf] => :se_buf3_bottom
  port :buf_global_bottom3_rst_l => [:buf_global_bottom3, :rst_l]
  port :se_buf2_bottom => [:buf_global_bottom3, :se]
  port :buf_global_bottom3_adbginit_l => [:buf_global_bottom3, :adbginit_l]

  instance :buf_global_bottom4, CcxGlobalIntBuf
  port [:buf_global_bottom4, :se_buf] => :se_buf4_bottom
  port :buf_global_bottom4_rst_l => [:buf_global_bottom4, :rst_l]
  port :se_buf3_bottom => [:buf_global_bottom4, :se]
  port :buf_global_bottom4_adbginit_l => [:buf_global_bottom4, :adbginit_l]

  instance :buf_global_bottom5, CcxGlobalIntBuf
  port [:buf_global_bottom5, :se_buf] => :se_buf5_bottom
  port :buf_global_bottom5_rst_l => [:buf_global_bottom5, :rst_l]
  port :se_buf4_bottom => [:buf_global_bottom5, :se]
  port :buf_global_bottom5_adbginit_l => [:buf_global_bottom5, :adbginit_l]

  instance :buf_global_middle0, CcxGlobalIntBuf
  port [:buf_global_middle0, :se_buf] => :se_buf0_middle
  port [:buf_global_middle0, :adbginit_l_buf] => :adbginit_l_buf0_middle
  port :buf_global_middle0_rst_l => [:buf_global_middle0, :rst_l]
  port :se => [:buf_global_middle0, :se]
  port :adbginit_l => [:buf_global_middle0, :adbginit_l]

  instance :buf_global_middle1, CcxGlobalIntBuf
  port [:buf_global_middle1, :rst_l_buf] => :rst_l_buf1_middle
  port [:buf_global_middle1, :se_buf] => :se_buf1_middle
  port [:buf_global_middle1, :adbginit_l_buf] => :adbginit_l_buf1_middle
  port :rst_l_buf2_middle => [:buf_global_middle1, :rst_l]
  port :se_buf0_middle => [:buf_global_middle1, :se]
  port :adbginit_l_buf0_middle => [:buf_global_middle1, :adbginit_l]

  instance :buf_global_middle2, CcxGlobalIntBuf
  port [:buf_global_middle2, :rst_l_buf] => :rst_l_buf2_middle
  port [:buf_global_middle2, :se_buf] => :se_buf2_middle
  port [:buf_global_middle2, :adbginit_l_buf] => :adbginit_l_buf2_middle
  port :rst_l_buf3_middle => [:buf_global_middle2, :rst_l]
  port :se_buf1_middle => [:buf_global_middle2, :se]
  port :adbginit_l_buf1_middle => [:buf_global_middle2, :adbginit_l]

  instance :buf_global_middle3, CcxGlobalIntBuf
  port [:buf_global_middle3, :rst_l_buf] => :rst_l_buf3_middle
  port [:buf_global_middle3, :se_buf] => :se_buf3_middle
  port [:buf_global_middle3, :adbginit_l_buf] => :adbginit_l_buf3_middle
  port :rst_l_buf4_middle => [:buf_global_middle3, :rst_l]
  port :se_buf2_middle => [:buf_global_middle3, :se]
  port :adbginit_l_buf2_middle => [:buf_global_middle3, :adbginit_l]

  instance :buf_global_middle4, CcxGlobalIntBuf
  port [:buf_global_middle4, :rst_l_buf] => :rst_l_buf4_middle
  port [:buf_global_middle4, :se_buf] => :se_buf4_middle
  port [:buf_global_middle4, :adbginit_l_buf] => :adbginit_l_buf4_middle
  port :rst_l_buf5_middle => [:buf_global_middle4, :rst_l]
  port :se_buf3_middle => [:buf_global_middle4, :se]
  port :adbginit_l_buf3_middle => [:buf_global_middle4, :adbginit_l]

  instance :buf_global_middle5, CcxGlobalIntBuf
  port [:buf_global_middle5, :rst_l_buf] => :rst_l_buf5_middle
  port [:buf_global_middle5, :se_buf] => :se_buf5_middle
  port [:buf_global_middle5, :adbginit_l_buf] => :adbginit_l_buf5_middle
  port :rst_l_buf6_middle => [:buf_global_middle5, :rst_l]
  port :se_buf4_middle => [:buf_global_middle5, :se]
  port :adbginit_l_buf4_middle => [:buf_global_middle5, :adbginit_l]

  instance :buf_global_middle6, CcxGlobalIntBuf
  port [:buf_global_middle6, :rst_l_buf] => :rst_l_buf6_middle
  port [:buf_global_middle6, :se_buf] => :se_buf6_middle
  port [:buf_global_middle6, :adbginit_l_buf] => :adbginit_l_buf6_middle
  port :ccx_gdbginit_l => [:buf_global_middle6, :rst_l]
  port :se_buf5_middle => [:buf_global_middle6, :se]
  port :adbginit_l_buf5_middle => [:buf_global_middle6, :adbginit_l]

  behavior do
    ccx_test_stub_short_chain_so_0 <= lit(0, width: 1)
    ccx_test_stub_short_chain_so_1 <= lit(0, width: 1)
    ccx_test_stub_long_chain_so_2 <= lit(0, width: 1)
    ccx_test_stub_short_chain_so_2 <= lit(0, width: 1)
    cpx_iob_grant_cx2 <= cpx_cpx_io_grant_cx2
    cpx_sctag0_grant_cx <= cpx_cpx_sctag0_grant_cx
    cpx_sctag1_grant_cx <= cpx_cpx_sctag1_grant_cx
    cpx_sctag2_grant_cx <= cpx_cpx_sctag2_grant_cx
    cpx_sctag3_grant_cx <= cpx_cpx_sctag3_grant_cx
    cpx_spc0_data_cx2 <= cpx_cpx_spc0_data_cx2
    cpx_spc1_data_cx2 <= cpx_cpx_spc1_data_cx2
    cpx_spc2_data_cx2 <= cpx_cpx_spc2_data_cx2
    cpx_spc3_data_cx2 <= cpx_cpx_spc3_data_cx2
    cpx_spc4_data_cx2 <= cpx_cpx_spc4_data_cx2
    cpx_spc5_data_cx2 <= cpx_cpx_spc5_data_cx2
    cpx_spc6_data_cx2 <= cpx_cpx_spc6_data_cx2
    cpx_spc7_data_cx2 <= cpx_cpx_spc7_data_cx2
    pcx_spc7_grant_px <= pcx_pcx_spc7_grant_px
    pcx_spc6_grant_px <= pcx_pcx_spc6_grant_px
    pcx_spc5_grant_px <= pcx_pcx_spc5_grant_px
    pcx_spc4_grant_px <= pcx_pcx_spc4_grant_px
    pcx_spc3_grant_px <= pcx_pcx_spc3_grant_px
    pcx_spc2_grant_px <= pcx_pcx_spc2_grant_px
    pcx_spc1_grant_px <= pcx_pcx_spc1_grant_px
    pcx_spc0_grant_px <= pcx_pcx_spc0_grant_px
    pcx_sctag3_data_px2 <= pcx_pcx_sctag3_data_px2
    pcx_sctag2_data_px2 <= pcx_pcx_sctag2_data_px2
    pcx_sctag1_data_px2 <= pcx_pcx_sctag1_data_px2
    pcx_sctag0_data_px2 <= pcx_pcx_sctag0_data_px2
    pcx_iob_data_px2 <= pcx_pcx_io_data_px2
    pcx_fp_data_px2 <= pcx_pcx_fpio_data_px2
    buf_global_top1_rst_l <= lit(1, width: 1)
    buf_global_top1_adbginit_l <= lit(1, width: 1)
    buf_global_top2_rst_l <= lit(1, width: 1)
    buf_global_top2_adbginit_l <= lit(1, width: 1)
    buf_global_top3_rst_l <= lit(1, width: 1)
    buf_global_top3_adbginit_l <= lit(1, width: 1)
    buf_global_top4_rst_l <= lit(1, width: 1)
    buf_global_top4_adbginit_l <= lit(1, width: 1)
    buf_global_top5_rst_l <= lit(1, width: 1)
    buf_global_top5_adbginit_l <= lit(1, width: 1)
    buf_global_bottom1_rst_l <= lit(1, width: 1)
    buf_global_bottom1_adbginit_l <= lit(1, width: 1)
    buf_global_bottom2_rst_l <= lit(1, width: 1)
    buf_global_bottom2_adbginit_l <= lit(1, width: 1)
    buf_global_bottom3_rst_l <= lit(1, width: 1)
    buf_global_bottom3_adbginit_l <= lit(1, width: 1)
    buf_global_bottom4_rst_l <= lit(1, width: 1)
    buf_global_bottom4_adbginit_l <= lit(1, width: 1)
    buf_global_bottom5_rst_l <= lit(1, width: 1)
    buf_global_bottom5_adbginit_l <= lit(1, width: 1)
    buf_global_middle0_rst_l <= lit(1, width: 1)
  end
end
