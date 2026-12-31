# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ccx_ard_dp.v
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

# design/sys/iop/ccx/rtl/ccx_ard_dp.v:3356 (fixed configuration)
class CcxArdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_ard_dp"
  end

  output :arb_grant_a, width: 9
  output :arb_src8_grant_a
  output :arb_src7_grant_a
  output :arb_src6_grant_a
  output :arb_src5_grant_a
  output :arb_src4_grant_a
  output :arb_src3_grant_a
  output :arb_src2_grant_a
  output :arb_src1_grant_a
  output :arb_src0_grant_a
  output :ccx_dest_data_rdy_a
  output :ccx_dest_atom_a
  output :req_pkt_empty_a
  output :grant_a, width: 9
  output :req_a, width: 9
  output :atom_a, width: 9
  input :src8_arb_atom_q
  input :src7_arb_atom_q
  input :src6_arb_atom_q
  input :src5_arb_atom_q
  input :src4_arb_atom_q
  input :src3_arb_atom_q
  input :src2_arb_atom_q
  input :src1_arb_atom_q
  input :src0_arb_atom_q
  input :src8_arb_req_q
  input :src7_arb_req_q
  input :src6_arb_req_q
  input :src5_arb_req_q
  input :src4_arb_req_q
  input :src3_arb_req_q
  input :src2_arb_req_q
  input :src1_arb_req_q
  input :src0_arb_req_q
  input :qfullbar_a, width: 9
  input :direction
  input :fifo_req_sel_a
  input :input_req_sel_a
  input :input_req_sel_a_
  input :write_fifo_a, width: 18
  input :fifo_rptr_a, width: 3
  input :fifo_read_select, width: 2
  input :atom_x, width: 9
  input :stall_q_d1
  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :ccx_aclk
  input :ccx_bclk
  output :scan_out
  output :tcu_pce_ov_out
  output :tcu_scan_en_out
  output :ccx_aclk_out
  output :ccx_bclk_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :atom_q, width: 9
  wire :req_q, width: 9
  wire :i_dff_atom_a_scanin
  wire :i_dff_atom_a_scanout
  wire :direction_
  wire :dir_a_
  wire :atom_int_a, width: 9
  wire :i_dff_req_a_scanin
  wire :i_dff_req_a_scanout
  wire :dir_a
  wire :input_req_a_, width: 9
  wire :input_req_a, width: 9
  wire :fifo_wdata_prebuf, width: 10
  wire :fifo_wdata, width: 10
  wire :i_dff_fmem17_scanin
  wire :i_dff_fmem17_scanout
  wire :fifo_rdata17, width: 10
  wire :i_dff_fmem16_scanin
  wire :i_dff_fmem16_scanout
  wire :fifo_rdata16, width: 10
  wire :fifo_rdata17_16, width: 10
  wire :i_dff_fmem15_scanin
  wire :i_dff_fmem15_scanout
  wire :fifo_rdata15, width: 10
  wire :i_dff_fmem14_scanin
  wire :i_dff_fmem14_scanout
  wire :fifo_rdata14, width: 10
  wire :i_dff_fmem13_scanin
  wire :i_dff_fmem13_scanout
  wire :fifo_rdata13, width: 10
  wire :i_dff_fmem12_scanin
  wire :i_dff_fmem12_scanout
  wire :fifo_rdata12, width: 10
  wire :i_dff_fmem11_scanin
  wire :i_dff_fmem11_scanout
  wire :fifo_rdata11, width: 10
  wire :i_dff_fmem10_scanin
  wire :i_dff_fmem10_scanout
  wire :fifo_rdata10, width: 10
  wire :i_dff_fmem9_scanin
  wire :i_dff_fmem9_scanout
  wire :fifo_rdata9, width: 10
  wire :i_dff_fmem8_scanin
  wire :i_dff_fmem8_scanout
  wire :fifo_rdata8, width: 10
  wire :fifo_rdata15_8, width: 10
  wire :i_dff_fmem7_scanin
  wire :i_dff_fmem7_scanout
  wire :fifo_rdata7, width: 10
  wire :i_dff_fmem6_scanin
  wire :i_dff_fmem6_scanout
  wire :fifo_rdata6, width: 10
  wire :i_dff_fmem5_scanin
  wire :i_dff_fmem5_scanout
  wire :fifo_rdata5, width: 10
  wire :i_dff_fmem4_scanin
  wire :i_dff_fmem4_scanout
  wire :fifo_rdata4, width: 10
  wire :i_dff_fmem3_scanin
  wire :i_dff_fmem3_scanout
  wire :fifo_rdata3, width: 10
  wire :i_dff_fmem2_scanin
  wire :i_dff_fmem2_scanout
  wire :fifo_rdata2, width: 10
  wire :i_dff_fmem1_scanin
  wire :i_dff_fmem1_scanout
  wire :fifo_rdata1, width: 10
  wire :i_dff_fmem0_scanin
  wire :i_dff_fmem0_scanout
  wire :fifo_rdata0, width: 10
  wire :fifo_rdata7_0, width: 10
  wire :fifo_dir
  wire :fifo_req, width: 9
  wire :qual_dir
  wire :qual_req, width: 9
  wire :current_req_sel_a
  wire :fq_dir
  wire :fq_req, width: 9
  wire :i_dff_reqreg_scanin
  wire :i_dff_reqreg_scanout
  wire :fq_dir_a_prebuf
  wire :fq_req_a, width: 9
  wire :fq_dir_a
  wire :input_dir_a_
  wire :input_req_qfullbar_a_, width: 9
  wire :fq_input_dir_a_
  wire :fq_input_req_a_, width: 9
  wire :dir
  wire :req, width: 9
  wire :atom_req_a_, width: 9
  wire :atom_req_a, width: 9
  wire :atom, width: 9
  wire :stall_a_
  wire :input_dira_stall_
  wire :fq_input_dira_stall_
  wire :dira
  wire :fq_dir_a_
  wire :input_dird_stall_
  wire :fq_input_dird_stall_
  wire :dird
  wire :r8_
  wire :r7_
  wire :r6_
  wire :r5_
  wire :r4_
  wire :r3_
  wire :r2_
  wire :r1_
  wire :r0_
  wire :ra_or_7654_
  wire :ra_or_3210_
  wire :ra_or_654_
  wire :ra_d54x
  wire :ra_or_543_
  wire :ra_or_210_
  wire :ra_or_32_
  wire :ra_or_21_
  wire :ra_or_10_
  wire :ra_d8_
  wire :ra_d7_
  wire :ra_d6_
  wire :ra_d4_
  wire :ra_d3_
  wire :grant_asc_, width: 9
  wire :ra_d8
  wire :ra_d7
  wire :ra_d6
  wire :ra_d4
  wire :ra_d3
  wire :reqd, width: 9
  wire :rd7_
  wire :rd6_
  wire :rd5_
  wire :rd4_
  wire :rd3_
  wire :rd2_
  wire :rd1_
  wire :rd0_
  wire :rd_or_7654_
  wire :rd_or_3210_
  wire :rd_or_654_
  wire :rd_d54x
  wire :rd_or_543_
  wire :rd_or_210_
  wire :rd_or_32_
  wire :rd_or_21_
  wire :rd_or_10_
  wire :rd_d8_
  wire :rd_d7_
  wire :rd_d6_
  wire :rd_d4_
  wire :rd_d3_
  wire :grant_dsc_, width: 9
  wire :rd_d8
  wire :rd_d7
  wire :rd_d6
  wire :rd_d4
  wire :rd_d3
  wire :grant_des_, width: 9
  wire :grant_int_a, width: 9
  wire :grant_a_, width: 9
  wire :qual_atomic_d1_, width: 9
  wire :set_qual_atomic, width: 9
  wire :qual_atomic_d1, width: 9
  wire :hold_qual_atomic, width: 9
  wire :stall_q_d1_
  wire :qual_atomic, width: 9
  wire :i_dff_qual_atomic_d1_scanin
  wire :i_dff_qual_atomic_d1_scanout
  wire :req_nogrant_, width: 9
  wire :atom_2pass_, width: 9
  wire :qreq_8_6_
  wire :qreq_5_3_
  wire :qreq_2_0_
  wire :drdy_8_6
  wire :drdy_5_3
  wire :drdy_2_0
  wire :req_pkt_empty_a_
  wire :data_rdy_a
  wire :atom_8_6
  wire :atom_5_3
  wire :atom_2_0
  wire :ccx_dest_atom_a_
  wire :scan_out_prebuf
  wire :i_buf_hfn_din, width: 4
  wire :i_buf_hfn_dout, width: 4
  wire :i_dff_atom_a_din, width: 10
  wire :i_dff_atom_a_en
  wire :i_dff_atom_a_dout, width: 10
  wire :i_dff_req_a_din, width: 10
  wire :i_dff_req_a_en
  wire :i_dff_req_a_dout, width: 10
  wire :i_nand_inreq_a_dout, width: 9
  wire :i_inv_inreq_a_din, width: 10
  wire :i_inv_inreq_a_dout, width: 10
  wire :i_buf_fifo_wdata_din, width: 19
  wire :i_buf_fifo_wdata_dout, width: 19
  wire :i_dff_fmem17_en
  wire :i_dff_fmem17_dout, width: 10
  wire :i_dff_fmem16_en
  wire :i_dff_fmem16_dout, width: 10
  wire :i_mux_fmem17_16_sel0
  wire :i_mux_fmem17_16_dout, width: 10
  wire :i_dff_fmem15_en
  wire :i_dff_fmem15_dout, width: 10
  wire :i_dff_fmem14_en
  wire :i_dff_fmem14_dout, width: 10
  wire :i_dff_fmem13_en
  wire :i_dff_fmem13_dout, width: 10
  wire :i_dff_fmem12_en
  wire :i_dff_fmem12_dout, width: 10
  wire :i_dff_fmem11_en
  wire :i_dff_fmem11_dout, width: 10
  wire :i_dff_fmem10_en
  wire :i_dff_fmem10_dout, width: 10
  wire :i_dff_fmem9_en
  wire :i_dff_fmem9_dout, width: 10
  wire :i_dff_fmem8_en
  wire :i_dff_fmem8_dout, width: 10
  wire :i_mux_fmem15_8_dout, width: 10
  wire :i_dff_fmem7_en
  wire :i_dff_fmem7_dout, width: 10
  wire :i_dff_fmem6_en
  wire :i_dff_fmem6_dout, width: 10
  wire :i_dff_fmem5_en
  wire :i_dff_fmem5_dout, width: 10
  wire :i_dff_fmem4_en
  wire :i_dff_fmem4_dout, width: 10
  wire :i_dff_fmem3_en
  wire :i_dff_fmem3_dout, width: 10
  wire :i_dff_fmem2_en
  wire :i_dff_fmem2_dout, width: 10
  wire :i_dff_fmem1_en
  wire :i_dff_fmem1_dout, width: 10
  wire :i_dff_fmem0_en
  wire :i_dff_fmem0_dout, width: 10
  wire :i_mux_fmem7_0_dout, width: 10
  wire :i_mux_fifo_req_dout, width: 10
  wire :i_mux_reqmux_din0, width: 10
  wire :i_mux_reqmux_din1, width: 10
  wire :i_mux_reqmux_dout, width: 10
  wire :i_dff_reqreg_din, width: 10
  wire :i_dff_reqreg_en
  wire :i_dff_reqreg_dout, width: 10
  wire :i_nand3i_inmux_din0, width: 10
  wire :i_nand3i_inmux_din1, width: 10
  wire :i_nand3i_inmux_din2, width: 10
  wire :i_nand3i_inmux_dout, width: 10
  wire :i_nand2i_inmux_din0, width: 10
  wire :i_nand2i_inmux_din1, width: 10
  wire :i_nand2i_inmux_dout, width: 10
  wire :i_nand2o_inmux_din0, width: 10
  wire :i_nand2o_inmux_din1, width: 10
  wire :i_nand2o_inmux_dout, width: 10
  wire :i_nand_atomreq_dout, width: 9
  wire :i_inv_atomreq_dout, width: 9
  wire :i_mux_atom_dout, width: 9
  wire :i_inv_dir_dout
  wire :i_ainv_1_w9_dout, width: 9
  wire :i_aand4_1_w2_din0, width: 2
  wire :i_aand4_1_w2_din1, width: 2
  wire :i_aand4_1_w2_din2, width: 2
  wire :i_aand4_1_w2_din3, width: 2
  wire :i_aand4_1_w2_dout, width: 2
  wire :i_aand3_1_w4_din0, width: 4
  wire :i_aand3_1_w4_din1, width: 4
  wire :i_aand3_1_w4_din2, width: 4
  wire :i_aand3_1_w4_dout, width: 4
  wire :i_anor2_1_w3_din0, width: 3
  wire :i_anor2_1_w3_din1, width: 3
  wire :i_anor2_1_w3_dout, width: 3
  wire :i_anand2_1_w5_din0, width: 5
  wire :i_anand2_1_w5_din1, width: 5
  wire :i_anand2_1_w5_dout, width: 5
  wire :i_anand2_2_w1_din1
  wire :i_anand2_2_w1_dout
  wire :i_ainv_2_w5_din, width: 5
  wire :i_ainv_2_w5_dout, width: 5
  wire :i_anand3_2_w8_din0, width: 8
  wire :i_anand3_2_w8_din1, width: 8
  wire :i_anand3_2_w8_din2, width: 8
  wire :i_anand3_2_w8_dout, width: 8
  wire :i_dand4_1_w2_din0, width: 2
  wire :i_dand4_1_w2_din1, width: 2
  wire :i_dand4_1_w2_din2, width: 2
  wire :i_dand4_1_w2_din3, width: 2
  wire :i_dand4_1_w2_dout, width: 2
  wire :i_dand3_1_w4_din0, width: 4
  wire :i_dand3_1_w4_din1, width: 4
  wire :i_dand3_1_w4_din2, width: 4
  wire :i_dand3_1_w4_dout, width: 4
  wire :i_dnor2_1_w3_din0, width: 3
  wire :i_dnor2_1_w3_din1, width: 3
  wire :i_dnor2_1_w3_dout, width: 3
  wire :i_dnand2_1_w5_din0, width: 5
  wire :i_dnand2_1_w5_din1, width: 5
  wire :i_dnand2_1_w5_dout, width: 5
  wire :i_dnand2_2_w1_din1
  wire :i_dnand2_2_w1_dout
  wire :i_dinv_2_w5_din, width: 5
  wire :i_dinv_2_w5_dout, width: 5
  wire :i_dnand3_2_w8_din0, width: 8
  wire :i_dnand3_2_w8_din1, width: 8
  wire :i_dnand3_2_w8_din2, width: 8
  wire :i_dnand3_2_w8_dout, width: 8
  wire :i_nand_dirmux_dout, width: 9
  wire :i_buf_src_grant_dout, width: 9
  wire :i_buf_queue_grant_dout, width: 9
  wire :i_bufmin_grant_dout, width: 9
  wire :i_inv_grant_a_x_dout, width: 9
  wire :i_nand_set_qualatom_dout, width: 9
  wire :i_nand_hold_qualatom_dout, width: 9
  wire :i_nand_qual_atomic_din0, width: 10
  wire :i_nand_qual_atomic_din1, width: 10
  wire :i_nand_qual_atomic_dout, width: 10
  wire :i_dff_qual_atomic_d1_din, width: 10
  wire :i_dff_qual_atomic_d1_en
  wire :i_dff_qual_atomic_d1_dout, width: 10
  wire :i_inv_qual_atomic_d1_x_dout, width: 9
  wire :i_nand_req_nogrant_dout, width: 9
  wire :i_nand_set_qualatom2_dout, width: 9
  wire :i_nand_qual_req_dout, width: 9
  wire :i_nor_rpe_din0, width: 6
  wire :i_nor_rpe_din1, width: 6
  wire :i_nor_rpe_din2, width: 6
  wire :i_nor_rpe_dout, width: 6
  wire :i_nand_rpe_din0, width: 2
  wire :i_nand_rpe_din1, width: 2
  wire :i_nand_rpe_din2, width: 2
  wire :i_nand_rpe_dout, width: 2
  wire :i_nand_atom_din0, width: 3
  wire :i_nand_atom_din1, width: 3
  wire :i_nand_atom_din2, width: 3
  wire :i_nand_atom_dout, width: 3

  instance :i_buf_hfn, BuffMacroDbuff16xStackNoneWidth4
  port :i_buf_hfn_din => [:i_buf_hfn, :din]
  port [:i_buf_hfn, :dout] => :i_buf_hfn_dout

  instance :i_dff_atom_a, MsffMacroDmsff16xStack10cWidth10
  port :i_dff_atom_a_din => [:i_dff_atom_a, :din]
  port :l2clk => [:i_dff_atom_a, :clk]
  port :i_dff_atom_a_en => [:i_dff_atom_a, :en]
  port :se => [:i_dff_atom_a, :se]
  port :i_dff_atom_a_scanin => [:i_dff_atom_a, :scan_in]
  port :siclk => [:i_dff_atom_a, :siclk]
  port :soclk => [:i_dff_atom_a, :soclk]
  port :pce_ov => [:i_dff_atom_a, :pce_ov]
  port :stop => [:i_dff_atom_a, :stop]
  port [:i_dff_atom_a, :dout] => :i_dff_atom_a_dout
  port [:i_dff_atom_a, :scan_out] => :i_dff_atom_a_scanout

  instance :i_dff_req_a, MsffMacroDmsff16xStack10cWidth10
  port :i_dff_req_a_din => [:i_dff_req_a, :din]
  port :l2clk => [:i_dff_req_a, :clk]
  port :i_dff_req_a_en => [:i_dff_req_a, :en]
  port :se => [:i_dff_req_a, :se]
  port :i_dff_req_a_scanin => [:i_dff_req_a, :scan_in]
  port :siclk => [:i_dff_req_a, :siclk]
  port :soclk => [:i_dff_req_a, :soclk]
  port :pce_ov => [:i_dff_req_a, :pce_ov]
  port :stop => [:i_dff_req_a, :stop]
  port [:i_dff_req_a, :dout] => :i_dff_req_a_dout
  port [:i_dff_req_a, :scan_out] => :i_dff_req_a_scanout

  instance :i_nand_inreq_a, NandMacroDnand1xPorts2Stack10cWidth9
  port :qfullbar_a => [:i_nand_inreq_a, :din0]
  port :req_a => [:i_nand_inreq_a, :din1]
  port [:i_nand_inreq_a, :dout] => :i_nand_inreq_a_dout

  instance :i_inv_inreq_a, InvMacroDinv24xStack10cWidth10
  port :i_inv_inreq_a_din => [:i_inv_inreq_a, :din]
  port [:i_inv_inreq_a, :dout] => :i_inv_inreq_a_dout

  instance :i_buf_fifo_wdata, BuffMacroDbuff32xMinbuff1StackNoneWidth19
  port :i_buf_fifo_wdata_din => [:i_buf_fifo_wdata, :din]
  port [:i_buf_fifo_wdata, :dout] => :i_buf_fifo_wdata_dout

  instance :i_dff_fmem17, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem17, :din]
  port :l2clk => [:i_dff_fmem17, :clk]
  port :i_dff_fmem17_en => [:i_dff_fmem17, :en]
  port :se => [:i_dff_fmem17, :se]
  port :i_dff_fmem17_scanin => [:i_dff_fmem17, :scan_in]
  port :siclk => [:i_dff_fmem17, :siclk]
  port :soclk => [:i_dff_fmem17, :soclk]
  port :pce_ov => [:i_dff_fmem17, :pce_ov]
  port :stop => [:i_dff_fmem17, :stop]
  port [:i_dff_fmem17, :dout] => :i_dff_fmem17_dout
  port [:i_dff_fmem17, :scan_out] => :i_dff_fmem17_scanout

  instance :i_dff_fmem16, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem16, :din]
  port :l2clk => [:i_dff_fmem16, :clk]
  port :i_dff_fmem16_en => [:i_dff_fmem16, :en]
  port :se => [:i_dff_fmem16, :se]
  port :i_dff_fmem16_scanin => [:i_dff_fmem16, :scan_in]
  port :siclk => [:i_dff_fmem16, :siclk]
  port :soclk => [:i_dff_fmem16, :soclk]
  port :pce_ov => [:i_dff_fmem16, :pce_ov]
  port :stop => [:i_dff_fmem16, :stop]
  port [:i_dff_fmem16, :dout] => :i_dff_fmem16_dout
  port [:i_dff_fmem16, :scan_out] => :i_dff_fmem16_scanout

  instance :i_mux_fmem17_16, MuxMacroDbuff8xDmux4xMuxAopePorts2Stack10cWidth10
  port :fifo_rdata17 => [:i_mux_fmem17_16, :din0]
  port :fifo_rdata16 => [:i_mux_fmem17_16, :din1]
  port :i_mux_fmem17_16_sel0 => [:i_mux_fmem17_16, :sel0]
  port [:i_mux_fmem17_16, :dout] => :i_mux_fmem17_16_dout

  instance :i_dff_fmem15, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem15, :din]
  port :l2clk => [:i_dff_fmem15, :clk]
  port :i_dff_fmem15_en => [:i_dff_fmem15, :en]
  port :se => [:i_dff_fmem15, :se]
  port :i_dff_fmem15_scanin => [:i_dff_fmem15, :scan_in]
  port :siclk => [:i_dff_fmem15, :siclk]
  port :soclk => [:i_dff_fmem15, :soclk]
  port :pce_ov => [:i_dff_fmem15, :pce_ov]
  port :stop => [:i_dff_fmem15, :stop]
  port [:i_dff_fmem15, :dout] => :i_dff_fmem15_dout
  port [:i_dff_fmem15, :scan_out] => :i_dff_fmem15_scanout

  instance :i_dff_fmem14, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem14, :din]
  port :l2clk => [:i_dff_fmem14, :clk]
  port :i_dff_fmem14_en => [:i_dff_fmem14, :en]
  port :se => [:i_dff_fmem14, :se]
  port :i_dff_fmem14_scanin => [:i_dff_fmem14, :scan_in]
  port :siclk => [:i_dff_fmem14, :siclk]
  port :soclk => [:i_dff_fmem14, :soclk]
  port :pce_ov => [:i_dff_fmem14, :pce_ov]
  port :stop => [:i_dff_fmem14, :stop]
  port [:i_dff_fmem14, :dout] => :i_dff_fmem14_dout
  port [:i_dff_fmem14, :scan_out] => :i_dff_fmem14_scanout

  instance :i_dff_fmem13, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem13, :din]
  port :l2clk => [:i_dff_fmem13, :clk]
  port :i_dff_fmem13_en => [:i_dff_fmem13, :en]
  port :se => [:i_dff_fmem13, :se]
  port :i_dff_fmem13_scanin => [:i_dff_fmem13, :scan_in]
  port :siclk => [:i_dff_fmem13, :siclk]
  port :soclk => [:i_dff_fmem13, :soclk]
  port :pce_ov => [:i_dff_fmem13, :pce_ov]
  port :stop => [:i_dff_fmem13, :stop]
  port [:i_dff_fmem13, :dout] => :i_dff_fmem13_dout
  port [:i_dff_fmem13, :scan_out] => :i_dff_fmem13_scanout

  instance :i_dff_fmem12, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem12, :din]
  port :l2clk => [:i_dff_fmem12, :clk]
  port :i_dff_fmem12_en => [:i_dff_fmem12, :en]
  port :se => [:i_dff_fmem12, :se]
  port :i_dff_fmem12_scanin => [:i_dff_fmem12, :scan_in]
  port :siclk => [:i_dff_fmem12, :siclk]
  port :soclk => [:i_dff_fmem12, :soclk]
  port :pce_ov => [:i_dff_fmem12, :pce_ov]
  port :stop => [:i_dff_fmem12, :stop]
  port [:i_dff_fmem12, :dout] => :i_dff_fmem12_dout
  port [:i_dff_fmem12, :scan_out] => :i_dff_fmem12_scanout

  instance :i_dff_fmem11, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem11, :din]
  port :l2clk => [:i_dff_fmem11, :clk]
  port :i_dff_fmem11_en => [:i_dff_fmem11, :en]
  port :se => [:i_dff_fmem11, :se]
  port :i_dff_fmem11_scanin => [:i_dff_fmem11, :scan_in]
  port :siclk => [:i_dff_fmem11, :siclk]
  port :soclk => [:i_dff_fmem11, :soclk]
  port :pce_ov => [:i_dff_fmem11, :pce_ov]
  port :stop => [:i_dff_fmem11, :stop]
  port [:i_dff_fmem11, :dout] => :i_dff_fmem11_dout
  port [:i_dff_fmem11, :scan_out] => :i_dff_fmem11_scanout

  instance :i_dff_fmem10, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem10, :din]
  port :l2clk => [:i_dff_fmem10, :clk]
  port :i_dff_fmem10_en => [:i_dff_fmem10, :en]
  port :se => [:i_dff_fmem10, :se]
  port :i_dff_fmem10_scanin => [:i_dff_fmem10, :scan_in]
  port :siclk => [:i_dff_fmem10, :siclk]
  port :soclk => [:i_dff_fmem10, :soclk]
  port :pce_ov => [:i_dff_fmem10, :pce_ov]
  port :stop => [:i_dff_fmem10, :stop]
  port [:i_dff_fmem10, :dout] => :i_dff_fmem10_dout
  port [:i_dff_fmem10, :scan_out] => :i_dff_fmem10_scanout

  instance :i_dff_fmem9, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem9, :din]
  port :l2clk => [:i_dff_fmem9, :clk]
  port :i_dff_fmem9_en => [:i_dff_fmem9, :en]
  port :se => [:i_dff_fmem9, :se]
  port :i_dff_fmem9_scanin => [:i_dff_fmem9, :scan_in]
  port :siclk => [:i_dff_fmem9, :siclk]
  port :soclk => [:i_dff_fmem9, :soclk]
  port :pce_ov => [:i_dff_fmem9, :pce_ov]
  port :stop => [:i_dff_fmem9, :stop]
  port [:i_dff_fmem9, :dout] => :i_dff_fmem9_dout
  port [:i_dff_fmem9, :scan_out] => :i_dff_fmem9_scanout

  instance :i_dff_fmem8, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem8, :din]
  port :l2clk => [:i_dff_fmem8, :clk]
  port :i_dff_fmem8_en => [:i_dff_fmem8, :en]
  port :se => [:i_dff_fmem8, :se]
  port :i_dff_fmem8_scanin => [:i_dff_fmem8, :scan_in]
  port :siclk => [:i_dff_fmem8, :siclk]
  port :soclk => [:i_dff_fmem8, :soclk]
  port :pce_ov => [:i_dff_fmem8, :pce_ov]
  port :stop => [:i_dff_fmem8, :stop]
  port [:i_dff_fmem8, :dout] => :i_dff_fmem8_dout
  port [:i_dff_fmem8, :scan_out] => :i_dff_fmem8_scanout

  instance :i_mux_fmem15_8, MuxMacroDbuff8xDmux4xMuxAodecPorts8Stack10cWidth10
  port :fifo_rdata8 => [:i_mux_fmem15_8, :din0]
  port :fifo_rdata9 => [:i_mux_fmem15_8, :din1]
  port :fifo_rdata10 => [:i_mux_fmem15_8, :din2]
  port :fifo_rdata11 => [:i_mux_fmem15_8, :din3]
  port :fifo_rdata12 => [:i_mux_fmem15_8, :din4]
  port :fifo_rdata13 => [:i_mux_fmem15_8, :din5]
  port :fifo_rdata14 => [:i_mux_fmem15_8, :din6]
  port :fifo_rdata15 => [:i_mux_fmem15_8, :din7]
  port :fifo_rptr_a => [:i_mux_fmem15_8, :sel]
  port [:i_mux_fmem15_8, :dout] => :i_mux_fmem15_8_dout

  instance :i_dff_fmem7, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem7, :din]
  port :l2clk => [:i_dff_fmem7, :clk]
  port :i_dff_fmem7_en => [:i_dff_fmem7, :en]
  port :se => [:i_dff_fmem7, :se]
  port :i_dff_fmem7_scanin => [:i_dff_fmem7, :scan_in]
  port :siclk => [:i_dff_fmem7, :siclk]
  port :soclk => [:i_dff_fmem7, :soclk]
  port :pce_ov => [:i_dff_fmem7, :pce_ov]
  port :stop => [:i_dff_fmem7, :stop]
  port [:i_dff_fmem7, :dout] => :i_dff_fmem7_dout
  port [:i_dff_fmem7, :scan_out] => :i_dff_fmem7_scanout

  instance :i_dff_fmem6, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem6, :din]
  port :l2clk => [:i_dff_fmem6, :clk]
  port :i_dff_fmem6_en => [:i_dff_fmem6, :en]
  port :se => [:i_dff_fmem6, :se]
  port :i_dff_fmem6_scanin => [:i_dff_fmem6, :scan_in]
  port :siclk => [:i_dff_fmem6, :siclk]
  port :soclk => [:i_dff_fmem6, :soclk]
  port :pce_ov => [:i_dff_fmem6, :pce_ov]
  port :stop => [:i_dff_fmem6, :stop]
  port [:i_dff_fmem6, :dout] => :i_dff_fmem6_dout
  port [:i_dff_fmem6, :scan_out] => :i_dff_fmem6_scanout

  instance :i_dff_fmem5, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem5, :din]
  port :l2clk => [:i_dff_fmem5, :clk]
  port :i_dff_fmem5_en => [:i_dff_fmem5, :en]
  port :se => [:i_dff_fmem5, :se]
  port :i_dff_fmem5_scanin => [:i_dff_fmem5, :scan_in]
  port :siclk => [:i_dff_fmem5, :siclk]
  port :soclk => [:i_dff_fmem5, :soclk]
  port :pce_ov => [:i_dff_fmem5, :pce_ov]
  port :stop => [:i_dff_fmem5, :stop]
  port [:i_dff_fmem5, :dout] => :i_dff_fmem5_dout
  port [:i_dff_fmem5, :scan_out] => :i_dff_fmem5_scanout

  instance :i_dff_fmem4, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem4, :din]
  port :l2clk => [:i_dff_fmem4, :clk]
  port :i_dff_fmem4_en => [:i_dff_fmem4, :en]
  port :se => [:i_dff_fmem4, :se]
  port :i_dff_fmem4_scanin => [:i_dff_fmem4, :scan_in]
  port :siclk => [:i_dff_fmem4, :siclk]
  port :soclk => [:i_dff_fmem4, :soclk]
  port :pce_ov => [:i_dff_fmem4, :pce_ov]
  port :stop => [:i_dff_fmem4, :stop]
  port [:i_dff_fmem4, :dout] => :i_dff_fmem4_dout
  port [:i_dff_fmem4, :scan_out] => :i_dff_fmem4_scanout

  instance :i_dff_fmem3, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem3, :din]
  port :l2clk => [:i_dff_fmem3, :clk]
  port :i_dff_fmem3_en => [:i_dff_fmem3, :en]
  port :se => [:i_dff_fmem3, :se]
  port :i_dff_fmem3_scanin => [:i_dff_fmem3, :scan_in]
  port :siclk => [:i_dff_fmem3, :siclk]
  port :soclk => [:i_dff_fmem3, :soclk]
  port :pce_ov => [:i_dff_fmem3, :pce_ov]
  port :stop => [:i_dff_fmem3, :stop]
  port [:i_dff_fmem3, :dout] => :i_dff_fmem3_dout
  port [:i_dff_fmem3, :scan_out] => :i_dff_fmem3_scanout

  instance :i_dff_fmem2, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem2, :din]
  port :l2clk => [:i_dff_fmem2, :clk]
  port :i_dff_fmem2_en => [:i_dff_fmem2, :en]
  port :se => [:i_dff_fmem2, :se]
  port :i_dff_fmem2_scanin => [:i_dff_fmem2, :scan_in]
  port :siclk => [:i_dff_fmem2, :siclk]
  port :soclk => [:i_dff_fmem2, :soclk]
  port :pce_ov => [:i_dff_fmem2, :pce_ov]
  port :stop => [:i_dff_fmem2, :stop]
  port [:i_dff_fmem2, :dout] => :i_dff_fmem2_dout
  port [:i_dff_fmem2, :scan_out] => :i_dff_fmem2_scanout

  instance :i_dff_fmem1, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem1, :din]
  port :l2clk => [:i_dff_fmem1, :clk]
  port :i_dff_fmem1_en => [:i_dff_fmem1, :en]
  port :se => [:i_dff_fmem1, :se]
  port :i_dff_fmem1_scanin => [:i_dff_fmem1, :scan_in]
  port :siclk => [:i_dff_fmem1, :siclk]
  port :soclk => [:i_dff_fmem1, :soclk]
  port :pce_ov => [:i_dff_fmem1, :pce_ov]
  port :stop => [:i_dff_fmem1, :stop]
  port [:i_dff_fmem1, :dout] => :i_dff_fmem1_dout
  port [:i_dff_fmem1, :scan_out] => :i_dff_fmem1_scanout

  instance :i_dff_fmem0, MsffMacroStack10cWidth10
  port :fifo_wdata => [:i_dff_fmem0, :din]
  port :l2clk => [:i_dff_fmem0, :clk]
  port :i_dff_fmem0_en => [:i_dff_fmem0, :en]
  port :se => [:i_dff_fmem0, :se]
  port :i_dff_fmem0_scanin => [:i_dff_fmem0, :scan_in]
  port :siclk => [:i_dff_fmem0, :siclk]
  port :soclk => [:i_dff_fmem0, :soclk]
  port :pce_ov => [:i_dff_fmem0, :pce_ov]
  port :stop => [:i_dff_fmem0, :stop]
  port [:i_dff_fmem0, :dout] => :i_dff_fmem0_dout
  port [:i_dff_fmem0, :scan_out] => :i_dff_fmem0_scanout

  instance :i_mux_fmem7_0, MuxMacroDbuff8xDmux4xMuxAodecPorts8Stack10cWidth10
  port :fifo_rdata0 => [:i_mux_fmem7_0, :din0]
  port :fifo_rdata1 => [:i_mux_fmem7_0, :din1]
  port :fifo_rdata2 => [:i_mux_fmem7_0, :din2]
  port :fifo_rdata3 => [:i_mux_fmem7_0, :din3]
  port :fifo_rdata4 => [:i_mux_fmem7_0, :din4]
  port :fifo_rdata5 => [:i_mux_fmem7_0, :din5]
  port :fifo_rdata6 => [:i_mux_fmem7_0, :din6]
  port :fifo_rdata7 => [:i_mux_fmem7_0, :din7]
  port :fifo_rptr_a => [:i_mux_fmem7_0, :sel]
  port [:i_mux_fmem7_0, :dout] => :i_mux_fmem7_0_dout

  instance :i_mux_fifo_req, MuxMacroDmux1xMuxAodecPorts4Stack10cWidth10
  port :fifo_rdata7_0 => [:i_mux_fifo_req, :din0]
  port :fifo_rdata15_8 => [:i_mux_fifo_req, :din1]
  port :fifo_rdata17_16 => [:i_mux_fifo_req, :din2]
  port :fifo_wdata => [:i_mux_fifo_req, :din3]
  port :fifo_read_select => [:i_mux_fifo_req, :sel]
  port [:i_mux_fifo_req, :dout] => :i_mux_fifo_req_dout

  instance :i_mux_reqmux, MuxMacroDmux1xMuxAonpePorts2Stack10cWidth10
  port :i_mux_reqmux_din0 => [:i_mux_reqmux, :din0]
  port :current_req_sel_a => [:i_mux_reqmux, :sel0]
  port :i_mux_reqmux_din1 => [:i_mux_reqmux, :din1]
  port :fifo_req_sel_a => [:i_mux_reqmux, :sel1]
  port [:i_mux_reqmux, :dout] => :i_mux_reqmux_dout

  instance :i_dff_reqreg, MsffMacroStack10cWidth10
  port :i_dff_reqreg_din => [:i_dff_reqreg, :din]
  port :l2clk => [:i_dff_reqreg, :clk]
  port :i_dff_reqreg_en => [:i_dff_reqreg, :en]
  port :se => [:i_dff_reqreg, :se]
  port :i_dff_reqreg_scanin => [:i_dff_reqreg, :scan_in]
  port :siclk => [:i_dff_reqreg, :siclk]
  port :soclk => [:i_dff_reqreg, :soclk]
  port :pce_ov => [:i_dff_reqreg, :pce_ov]
  port :stop => [:i_dff_reqreg, :stop]
  port [:i_dff_reqreg, :dout] => :i_dff_reqreg_dout
  port [:i_dff_reqreg, :scan_out] => :i_dff_reqreg_scanout

  instance :i_buf_fqdir, BuffMacroDbuff8xStack10cWidth1
  port :fq_dir_a_prebuf => [:i_buf_fqdir, :din]
  port [:i_buf_fqdir, :dout] => :fq_dir_a

  instance :i_nand3i_inmux, NandMacroDnand4xPorts3Stack10cWidth10
  port :i_nand3i_inmux_din0 => [:i_nand3i_inmux, :din0]
  port :i_nand3i_inmux_din1 => [:i_nand3i_inmux, :din1]
  port :i_nand3i_inmux_din2 => [:i_nand3i_inmux, :din2]
  port [:i_nand3i_inmux, :dout] => :i_nand3i_inmux_dout

  instance :i_nand2i_inmux, NandMacroDnand4xPorts2Stack10cWidth10
  port :i_nand2i_inmux_din0 => [:i_nand2i_inmux, :din0]
  port :i_nand2i_inmux_din1 => [:i_nand2i_inmux, :din1]
  port [:i_nand2i_inmux, :dout] => :i_nand2i_inmux_dout

  instance :i_nand2o_inmux, NandMacroDnand12xPorts2Stack10cWidth10
  port :i_nand2o_inmux_din0 => [:i_nand2o_inmux, :din0]
  port :i_nand2o_inmux_din1 => [:i_nand2o_inmux, :din1]
  port [:i_nand2o_inmux, :dout] => :i_nand2o_inmux_dout

  instance :i_nand_atomreq, NandMacroDnand1xPorts2Stack10cWidth9
  port :atom_int_a => [:i_nand_atomreq, :din0]
  port :input_req_a => [:i_nand_atomreq, :din1]
  port [:i_nand_atomreq, :dout] => :i_nand_atomreq_dout

  instance :i_inv_atomreq, InvMacroDinv2xStack10cWidth9
  port :atom_req_a_ => [:i_inv_atomreq, :din]
  port [:i_inv_atomreq, :dout] => :i_inv_atomreq_dout

  instance :i_mux_atom, MuxMacroDmux8xMuxAopePorts2Stack10cWidth9
  port :atom_req_a => [:i_mux_atom, :din0]
  port :atom_x => [:i_mux_atom, :din1]
  port :input_req_sel_a => [:i_mux_atom, :sel0]
  port [:i_mux_atom, :dout] => :i_mux_atom_dout

  instance :i_nand3_dira_inmux, NandMacroDnand4xPorts3Stack10cWidth1
  port :dir_a => [:i_nand3_dira_inmux, :din0]
  port :stall_a_ => [:i_nand3_dira_inmux, :din1]
  port :input_req_sel_a => [:i_nand3_dira_inmux, :din2]
  port [:i_nand3_dira_inmux, :dout] => :input_dira_stall_

  instance :i_nand3_fq_dira_inmux, NandMacroDnand4xPorts3Stack10cWidth1
  port :fq_dir_a => [:i_nand3_fq_dira_inmux, :din0]
  port :stall_a_ => [:i_nand3_fq_dira_inmux, :din1]
  port :input_req_sel_a_ => [:i_nand3_fq_dira_inmux, :din2]
  port [:i_nand3_fq_dira_inmux, :dout] => :fq_input_dira_stall_

  instance :i_nand2o_dira_inmux, NandMacroDnand12xPorts2Stack10cWidth1
  port :input_dira_stall_ => [:i_nand2o_dira_inmux, :din0]
  port :fq_input_dira_stall_ => [:i_nand2o_dira_inmux, :din1]
  port [:i_nand2o_dira_inmux, :dout] => :dira

  instance :i_inv_dir, InvMacroDinv4xStack10cWidth1
  port :fq_dir_a => [:i_inv_dir, :din]
  port [:i_inv_dir, :dout] => :i_inv_dir_dout

  instance :i_nand3_dird_inmux, NandMacroDnand4xPorts3Stack10cWidth1
  port :dir_a_ => [:i_nand3_dird_inmux, :din0]
  port :stall_a_ => [:i_nand3_dird_inmux, :din1]
  port :input_req_sel_a => [:i_nand3_dird_inmux, :din2]
  port [:i_nand3_dird_inmux, :dout] => :input_dird_stall_

  instance :i_nand3_fq_dird_inmux, NandMacroDnand4xPorts3Stack10cWidth1
  port :fq_dir_a_ => [:i_nand3_fq_dird_inmux, :din0]
  port :stall_a_ => [:i_nand3_fq_dird_inmux, :din1]
  port :input_req_sel_a_ => [:i_nand3_fq_dird_inmux, :din2]
  port [:i_nand3_fq_dird_inmux, :dout] => :fq_input_dird_stall_

  instance :i_nand2o_dird_inmux, NandMacroDnand12xPorts2Stack10cWidth1
  port :input_dird_stall_ => [:i_nand2o_dird_inmux, :din0]
  port :fq_input_dird_stall_ => [:i_nand2o_dird_inmux, :din1]
  port [:i_nand2o_dird_inmux, :dout] => :dird

  instance :i_ainv_1_w9, InvMacroDinv12xStack10cWidth9
  port :req => [:i_ainv_1_w9, :din]
  port [:i_ainv_1_w9, :dout] => :i_ainv_1_w9_dout

  instance :i_aand4_1_w2, AndMacroDinv12xDnand4xPorts4Stack10cWidth2
  port :i_aand4_1_w2_din0 => [:i_aand4_1_w2, :din0]
  port :i_aand4_1_w2_din1 => [:i_aand4_1_w2, :din1]
  port :i_aand4_1_w2_din2 => [:i_aand4_1_w2, :din2]
  port :i_aand4_1_w2_din3 => [:i_aand4_1_w2, :din3]
  port [:i_aand4_1_w2, :dout] => :i_aand4_1_w2_dout

  instance :i_aand3_1_w4, AndMacroDinv8xDnand2xPorts3Stack10cWidth4
  port :i_aand3_1_w4_din0 => [:i_aand3_1_w4, :din0]
  port :i_aand3_1_w4_din1 => [:i_aand3_1_w4, :din1]
  port :i_aand3_1_w4_din2 => [:i_aand3_1_w4, :din2]
  port [:i_aand3_1_w4, :dout] => :i_aand3_1_w4_dout

  instance :i_anor2_1_w3, NorMacroDnor8xPorts2Stack10cWidth3
  port :i_anor2_1_w3_din0 => [:i_anor2_1_w3, :din0]
  port :i_anor2_1_w3_din1 => [:i_anor2_1_w3, :din1]
  port [:i_anor2_1_w3, :dout] => :i_anor2_1_w3_dout

  instance :i_anand2_1_w5, NandMacroDnand2xPorts2Stack10cWidth5
  port :i_anand2_1_w5_din0 => [:i_anand2_1_w5, :din0]
  port :i_anand2_1_w5_din1 => [:i_anand2_1_w5, :din1]
  port [:i_anand2_1_w5, :dout] => :i_anand2_1_w5_dout

  instance :i_anand2_2_w1, NandMacroDnand8xPorts2Stack10cWidth1
  port :dira => [:i_anand2_2_w1, :din0]
  port :i_anand2_2_w1_din1 => [:i_anand2_2_w1, :din1]
  port [:i_anand2_2_w1, :dout] => :i_anand2_2_w1_dout

  instance :i_ainv_2_w5, InvMacroDinv4xStack10cWidth5
  port :i_ainv_2_w5_din => [:i_ainv_2_w5, :din]
  port [:i_ainv_2_w5, :dout] => :i_ainv_2_w5_dout

  instance :i_anand3_2_w8, NandMacroDnand8xPorts3Stack10cWidth8
  port :i_anand3_2_w8_din0 => [:i_anand3_2_w8, :din0]
  port :i_anand3_2_w8_din1 => [:i_anand3_2_w8, :din1]
  port :i_anand3_2_w8_din2 => [:i_anand3_2_w8, :din2]
  port [:i_anand3_2_w8, :dout] => :i_anand3_2_w8_dout

  instance :i_dand4_1_w2, AndMacroDinv12xDnand4xPorts4Stack10cWidth2
  port :i_dand4_1_w2_din0 => [:i_dand4_1_w2, :din0]
  port :i_dand4_1_w2_din1 => [:i_dand4_1_w2, :din1]
  port :i_dand4_1_w2_din2 => [:i_dand4_1_w2, :din2]
  port :i_dand4_1_w2_din3 => [:i_dand4_1_w2, :din3]
  port [:i_dand4_1_w2, :dout] => :i_dand4_1_w2_dout

  instance :i_dand3_1_w4, AndMacroDinv8xDnand2xPorts3Stack10cWidth4
  port :i_dand3_1_w4_din0 => [:i_dand3_1_w4, :din0]
  port :i_dand3_1_w4_din1 => [:i_dand3_1_w4, :din1]
  port :i_dand3_1_w4_din2 => [:i_dand3_1_w4, :din2]
  port [:i_dand3_1_w4, :dout] => :i_dand3_1_w4_dout

  instance :i_dnor2_1_w3, NorMacroDnor8xPorts2Stack10cWidth3
  port :i_dnor2_1_w3_din0 => [:i_dnor2_1_w3, :din0]
  port :i_dnor2_1_w3_din1 => [:i_dnor2_1_w3, :din1]
  port [:i_dnor2_1_w3, :dout] => :i_dnor2_1_w3_dout

  instance :i_dnand2_1_w5, NandMacroDnand2xPorts2Stack10cWidth5
  port :i_dnand2_1_w5_din0 => [:i_dnand2_1_w5, :din0]
  port :i_dnand2_1_w5_din1 => [:i_dnand2_1_w5, :din1]
  port [:i_dnand2_1_w5, :dout] => :i_dnand2_1_w5_dout

  instance :i_dnand2_2_w1, NandMacroDnand8xPorts2Stack10cWidth1
  port :dird => [:i_dnand2_2_w1, :din0]
  port :i_dnand2_2_w1_din1 => [:i_dnand2_2_w1, :din1]
  port [:i_dnand2_2_w1, :dout] => :i_dnand2_2_w1_dout

  instance :i_dinv_2_w5, InvMacroDinv4xStack10cWidth5
  port :i_dinv_2_w5_din => [:i_dinv_2_w5, :din]
  port [:i_dinv_2_w5, :dout] => :i_dinv_2_w5_dout

  instance :i_dnand3_2_w8, NandMacroDnand8xPorts3Stack10cWidth8
  port :i_dnand3_2_w8_din0 => [:i_dnand3_2_w8, :din0]
  port :i_dnand3_2_w8_din1 => [:i_dnand3_2_w8, :din1]
  port :i_dnand3_2_w8_din2 => [:i_dnand3_2_w8, :din2]
  port [:i_dnand3_2_w8, :dout] => :i_dnand3_2_w8_dout

  instance :i_nand_dirmux, NandMacroDnand32xPorts2Stack10cWidth9
  port :grant_asc_ => [:i_nand_dirmux, :din0]
  port :grant_des_ => [:i_nand_dirmux, :din1]
  port [:i_nand_dirmux, :dout] => :i_nand_dirmux_dout

  instance :i_buf_src_grant, BuffMacroDbuff48xStack10cWidth9
  port :grant_int_a => [:i_buf_src_grant, :din]
  port [:i_buf_src_grant, :dout] => :i_buf_src_grant_dout

  instance :i_buf_queue_grant, BuffMacroDbuff32xStack10cWidth9
  port :grant_int_a => [:i_buf_queue_grant, :din]
  port [:i_buf_queue_grant, :dout] => :i_buf_queue_grant_dout

  instance :i_bufmin_grant, BuffMacroDbuff16xMinbuff1Stack10cWidth9
  port :grant_int_a => [:i_bufmin_grant, :din]
  port [:i_bufmin_grant, :dout] => :i_bufmin_grant_dout

  instance :i_inv_grant_a_x, InvMacroDinv8xStack10cWidth9
  port :grant_int_a => [:i_inv_grant_a_x, :din]
  port [:i_inv_grant_a_x, :dout] => :i_inv_grant_a_x_dout

  instance :i_nand_set_qualatom, NandMacroDnand1xPorts3Stack10cWidth9
  port :atom => [:i_nand_set_qualatom, :din0]
  port :grant_int_a => [:i_nand_set_qualatom, :din1]
  port :qual_atomic_d1_ => [:i_nand_set_qualatom, :din2]
  port [:i_nand_set_qualatom, :dout] => :i_nand_set_qualatom_dout

  instance :i_nand_hold_qualatom, NandMacroDnand1xPorts2Stack10cWidth9
  port :grant_a_ => [:i_nand_hold_qualatom, :din0]
  port :qual_atomic_d1 => [:i_nand_hold_qualatom, :din1]
  port [:i_nand_hold_qualatom, :dout] => :i_nand_hold_qualatom_dout

  instance :i_nand_qual_atomic, NandMacroDnand1xPorts2Stack10cWidth10
  port :i_nand_qual_atomic_din0 => [:i_nand_qual_atomic, :din0]
  port :i_nand_qual_atomic_din1 => [:i_nand_qual_atomic, :din1]
  port [:i_nand_qual_atomic, :dout] => :i_nand_qual_atomic_dout

  instance :i_dff_qual_atomic_d1, MsffMacroDmsff8xStack10cStack10cWidth10
  port :i_dff_qual_atomic_d1_din => [:i_dff_qual_atomic_d1, :din]
  port :l2clk => [:i_dff_qual_atomic_d1, :clk]
  port :i_dff_qual_atomic_d1_en => [:i_dff_qual_atomic_d1, :en]
  port :se => [:i_dff_qual_atomic_d1, :se]
  port :i_dff_qual_atomic_d1_scanin => [:i_dff_qual_atomic_d1, :scan_in]
  port :siclk => [:i_dff_qual_atomic_d1, :siclk]
  port :soclk => [:i_dff_qual_atomic_d1, :soclk]
  port :pce_ov => [:i_dff_qual_atomic_d1, :pce_ov]
  port :stop => [:i_dff_qual_atomic_d1, :stop]
  port [:i_dff_qual_atomic_d1, :dout] => :i_dff_qual_atomic_d1_dout
  port [:i_dff_qual_atomic_d1, :scan_out] => :i_dff_qual_atomic_d1_scanout

  instance :i_inv_qual_atomic_d1_x, InvMacroDinv2xStack10cWidth9
  port :qual_atomic_d1 => [:i_inv_qual_atomic_d1_x, :din]
  port [:i_inv_qual_atomic_d1_x, :dout] => :i_inv_qual_atomic_d1_x_dout

  instance :i_nand_req_nogrant, NandMacroDnand2xPorts2Stack10cWidth9
  port :req => [:i_nand_req_nogrant, :din0]
  port :grant_a_ => [:i_nand_req_nogrant, :din1]
  port [:i_nand_req_nogrant, :dout] => :i_nand_req_nogrant_dout

  instance :i_nand_set_qualatom2, NandMacroDnand4xPorts3Stack10cWidth9
  port :atom => [:i_nand_set_qualatom2, :din0]
  port :grant_int_a => [:i_nand_set_qualatom2, :din1]
  port :qual_atomic_d1_ => [:i_nand_set_qualatom2, :din2]
  port [:i_nand_set_qualatom2, :dout] => :i_nand_set_qualatom2_dout

  instance :i_nand_qual_req, NandMacroDnand8xPorts2Stack10cWidth9
  port :req_nogrant_ => [:i_nand_qual_req, :din0]
  port :atom_2pass_ => [:i_nand_qual_req, :din1]
  port [:i_nand_qual_req, :dout] => :i_nand_qual_req_dout

  instance :i_nor_rpe, NorMacroDnor4xPorts3Stack10cWidth6
  port :i_nor_rpe_din0 => [:i_nor_rpe, :din0]
  port :i_nor_rpe_din1 => [:i_nor_rpe, :din1]
  port :i_nor_rpe_din2 => [:i_nor_rpe, :din2]
  port [:i_nor_rpe, :dout] => :i_nor_rpe_dout

  instance :i_nand_rpe, NandMacroDnand8xPorts3Stack10cWidth2
  port :i_nand_rpe_din0 => [:i_nand_rpe, :din0]
  port :i_nand_rpe_din1 => [:i_nand_rpe, :din1]
  port :i_nand_rpe_din2 => [:i_nand_rpe, :din2]
  port [:i_nand_rpe, :dout] => :i_nand_rpe_dout

  instance :i_inv_rpe, InvMacroDinv32xStack10cWidth1
  port :req_pkt_empty_a_ => [:i_inv_rpe, :din]
  port [:i_inv_rpe, :dout] => :req_pkt_empty_a

  instance :buff_drdy, BuffMacroDbuff32xStackNoneWidth1
  port :data_rdy_a => [:buff_drdy, :din]
  port [:buff_drdy, :dout] => :ccx_dest_data_rdy_a

  instance :i_nand_atom, NandMacroDnand1xPorts3Stack10cWidth3
  port :i_nand_atom_din0 => [:i_nand_atom, :din0]
  port :i_nand_atom_din1 => [:i_nand_atom, :din1]
  port :i_nand_atom_din2 => [:i_nand_atom, :din2]
  port [:i_nand_atom, :dout] => :i_nand_atom_dout

  instance :i_nor_atom, NorMacroDnor4xPorts3Stack10cWidth1
  port :atom_8_6 => [:i_nor_atom, :din0]
  port :atom_5_3 => [:i_nor_atom, :din1]
  port :atom_2_0 => [:i_nor_atom, :din2]
  port [:i_nor_atom, :dout] => :ccx_dest_atom_a_

  instance :i_inv_dest_atom, InvMacroDinv32xStack10cWidth1
  port :ccx_dest_atom_a_ => [:i_inv_dest_atom, :din]
  port [:i_inv_dest_atom, :dout] => :ccx_dest_atom_a

  instance :buff_scanout, BuffMacroDbuff8xStackNoneWidth1
  port :scan_out_prebuf => [:buff_scanout, :din]
  port [:buff_scanout, :dout] => :scan_out

  behavior do
    pce_ov <= tcu_pce_ov_out
    stop <= lit(0, width: 1)
    siclk <= ccx_aclk_out
    soclk <= ccx_bclk_out
    se <= tcu_scan_en_out
    atom_q <= cat(
      src8_arb_atom_q, src7_arb_atom_q, src6_arb_atom_q, src5_arb_atom_q, src4_arb_atom_q,
      src3_arb_atom_q, src2_arb_atom_q, src1_arb_atom_q, src0_arb_atom_q
    )
    req_q <= cat(
      src8_arb_req_q, src7_arb_req_q, src6_arb_req_q, src5_arb_req_q, src4_arb_req_q, src3_arb_req_q,
      src2_arb_req_q, src1_arb_req_q, src0_arb_req_q
    )
    fifo_wdata_prebuf <= cat(dir_a, input_req_a)
    reqd <= cat(req[0], req[1], req[2], req[3], req[4], req[5], req[6], req[7], req[8])
    rd0_ <= cat(r1_, r2_, r3_, r4_, r5_, r6_, r7_, r8_)[0]
    rd1_ <= cat(r1_, r2_, r3_, r4_, r5_, r6_, r7_, r8_)[1]
    rd2_ <= cat(r1_, r2_, r3_, r4_, r5_, r6_, r7_, r8_)[2]
    rd3_ <= cat(r1_, r2_, r3_, r4_, r5_, r6_, r7_, r8_)[3]
    rd4_ <= cat(r1_, r2_, r3_, r4_, r5_, r6_, r7_, r8_)[4]
    rd5_ <= cat(r1_, r2_, r3_, r4_, r5_, r6_, r7_, r8_)[5]
    rd6_ <= cat(r1_, r2_, r3_, r4_, r5_, r6_, r7_, r8_)[6]
    rd7_ <= cat(r1_, r2_, r3_, r4_, r5_, r6_, r7_, r8_)[7]
    grant_des_ <= cat(
      i_dnand2_2_w1_dout, i_dnand3_2_w8_dout[0], i_dnand3_2_w8_dout[1], i_dnand3_2_w8_dout[2],
      i_dnand3_2_w8_dout[3], i_dnand3_2_w8_dout[4], i_dnand3_2_w8_dout[5], i_dnand3_2_w8_dout[6],
      i_dnand3_2_w8_dout[7]
    )
    qual_dir <= dir
    current_req_sel_a <= req_pkt_empty_a_
    i_dff_atom_a_scanin <= scan_in
    i_dff_req_a_scanin <= i_dff_atom_a_scanout
    i_dff_fmem17_scanin <= i_dff_req_a_scanout
    i_dff_fmem16_scanin <= i_dff_fmem17_scanout
    i_dff_fmem15_scanin <= i_dff_fmem16_scanout
    i_dff_fmem14_scanin <= i_dff_fmem15_scanout
    i_dff_fmem13_scanin <= i_dff_fmem14_scanout
    i_dff_fmem12_scanin <= i_dff_fmem13_scanout
    i_dff_fmem11_scanin <= i_dff_fmem12_scanout
    i_dff_fmem10_scanin <= i_dff_fmem11_scanout
    i_dff_fmem9_scanin <= i_dff_fmem10_scanout
    i_dff_fmem8_scanin <= i_dff_fmem9_scanout
    i_dff_fmem7_scanin <= i_dff_fmem8_scanout
    i_dff_fmem6_scanin <= i_dff_fmem7_scanout
    i_dff_fmem5_scanin <= i_dff_fmem6_scanout
    i_dff_fmem4_scanin <= i_dff_fmem5_scanout
    i_dff_fmem3_scanin <= i_dff_fmem4_scanout
    i_dff_fmem2_scanin <= i_dff_fmem3_scanout
    i_dff_fmem1_scanin <= i_dff_fmem2_scanout
    i_dff_fmem0_scanin <= i_dff_fmem1_scanout
    i_dff_reqreg_scanin <= i_dff_fmem0_scanout
    i_dff_qual_atomic_d1_scanin <= i_dff_reqreg_scanout
    scan_out_prebuf <= i_dff_qual_atomic_d1_scanout
    i_buf_hfn_din <= cat(tcu_pce_ov, tcu_scan_en, ccx_aclk, ccx_bclk)
    ccx_bclk_out <= i_buf_hfn_dout[0]
    ccx_aclk_out <= i_buf_hfn_dout[1]
    tcu_scan_en_out <= i_buf_hfn_dout[2]
    tcu_pce_ov_out <= i_buf_hfn_dout[3]
    i_dff_atom_a_din <= cat(direction_, atom_q)
    i_dff_atom_a_en <= lit(1, width: 1)
    atom_int_a <= i_dff_atom_a_dout[8..0]
    dir_a_ <= i_dff_atom_a_dout[9]
    i_dff_req_a_din <= cat(direction, req_q)
    i_dff_req_a_en <= lit(1, width: 1)
    req_a <= i_dff_req_a_dout[8..0]
    dir_a <= i_dff_req_a_dout[9]
    input_req_a_ <= i_nand_inreq_a_dout
    i_inv_inreq_a_din <= cat(direction, input_req_a_)
    input_req_a <= i_inv_inreq_a_dout[8..0]
    direction_ <= i_inv_inreq_a_dout[9]
    i_buf_fifo_wdata_din <= cat(atom_int_a, fifo_wdata_prebuf)
    fifo_wdata <= i_buf_fifo_wdata_dout[9..0]
    atom_a <= i_buf_fifo_wdata_dout[18..10]
    i_dff_fmem17_en <= write_fifo_a[17]
    fifo_rdata17 <= i_dff_fmem17_dout
    i_dff_fmem16_en <= write_fifo_a[16]
    fifo_rdata16 <= i_dff_fmem16_dout
    i_mux_fmem17_16_sel0 <= fifo_rptr_a[0]
    fifo_rdata17_16 <= i_mux_fmem17_16_dout
    i_dff_fmem15_en <= write_fifo_a[15]
    fifo_rdata15 <= i_dff_fmem15_dout
    i_dff_fmem14_en <= write_fifo_a[14]
    fifo_rdata14 <= i_dff_fmem14_dout
    i_dff_fmem13_en <= write_fifo_a[13]
    fifo_rdata13 <= i_dff_fmem13_dout
    i_dff_fmem12_en <= write_fifo_a[12]
    fifo_rdata12 <= i_dff_fmem12_dout
    i_dff_fmem11_en <= write_fifo_a[11]
    fifo_rdata11 <= i_dff_fmem11_dout
    i_dff_fmem10_en <= write_fifo_a[10]
    fifo_rdata10 <= i_dff_fmem10_dout
    i_dff_fmem9_en <= write_fifo_a[9]
    fifo_rdata9 <= i_dff_fmem9_dout
    i_dff_fmem8_en <= write_fifo_a[8]
    fifo_rdata8 <= i_dff_fmem8_dout
    fifo_rdata15_8 <= i_mux_fmem15_8_dout
    i_dff_fmem7_en <= write_fifo_a[7]
    fifo_rdata7 <= i_dff_fmem7_dout
    i_dff_fmem6_en <= write_fifo_a[6]
    fifo_rdata6 <= i_dff_fmem6_dout
    i_dff_fmem5_en <= write_fifo_a[5]
    fifo_rdata5 <= i_dff_fmem5_dout
    i_dff_fmem4_en <= write_fifo_a[4]
    fifo_rdata4 <= i_dff_fmem4_dout
    i_dff_fmem3_en <= write_fifo_a[3]
    fifo_rdata3 <= i_dff_fmem3_dout
    i_dff_fmem2_en <= write_fifo_a[2]
    fifo_rdata2 <= i_dff_fmem2_dout
    i_dff_fmem1_en <= write_fifo_a[1]
    fifo_rdata1 <= i_dff_fmem1_dout
    i_dff_fmem0_en <= write_fifo_a[0]
    fifo_rdata0 <= i_dff_fmem0_dout
    fifo_rdata7_0 <= i_mux_fmem7_0_dout
    fifo_req <= i_mux_fifo_req_dout[8..0]
    fifo_dir <= i_mux_fifo_req_dout[9]
    i_mux_reqmux_din0 <= cat(qual_dir, qual_req)
    i_mux_reqmux_din1 <= cat(fifo_dir, fifo_req)
    fq_req <= i_mux_reqmux_dout[8..0]
    fq_dir <= i_mux_reqmux_dout[9]
    i_dff_reqreg_din <= cat(fq_dir, fq_req)
    i_dff_reqreg_en <= lit(1, width: 1)
    fq_req_a <= i_dff_reqreg_dout[8..0]
    fq_dir_a_prebuf <= i_dff_reqreg_dout[9]
    i_nand3i_inmux_din0 <= cat(dir_a, req_a)
    i_nand3i_inmux_din1 <= cat(lit(1, width: 1), qfullbar_a)
    i_nand3i_inmux_din2 <= input_req_sel_a.replicate(10)
    input_req_qfullbar_a_ <= i_nand3i_inmux_dout[8..0]
    input_dir_a_ <= i_nand3i_inmux_dout[9]
    i_nand2i_inmux_din0 <= cat(fq_dir_a, fq_req_a)
    i_nand2i_inmux_din1 <= input_req_sel_a_.replicate(10)
    fq_input_req_a_ <= i_nand2i_inmux_dout[8..0]
    fq_input_dir_a_ <= i_nand2i_inmux_dout[9]
    i_nand2o_inmux_din0 <= cat(input_dir_a_, input_req_qfullbar_a_)
    i_nand2o_inmux_din1 <= cat(fq_input_dir_a_, fq_input_req_a_)
    req <= i_nand2o_inmux_dout[8..0]
    dir <= i_nand2o_inmux_dout[9]
    atom_req_a_ <= i_nand_atomreq_dout
    atom_req_a <= i_inv_atomreq_dout
    atom <= i_mux_atom_dout
    fq_dir_a_ <= i_inv_dir_dout
    r0_ <= i_ainv_1_w9_dout[0]
    r1_ <= i_ainv_1_w9_dout[1]
    r2_ <= i_ainv_1_w9_dout[2]
    r3_ <= i_ainv_1_w9_dout[3]
    r4_ <= i_ainv_1_w9_dout[4]
    r5_ <= i_ainv_1_w9_dout[5]
    r6_ <= i_ainv_1_w9_dout[6]
    r7_ <= i_ainv_1_w9_dout[7]
    r8_ <= i_ainv_1_w9_dout[8]
    i_aand4_1_w2_din0 <= cat(r4_, r0_)
    i_aand4_1_w2_din1 <= cat(r5_, r1_)
    i_aand4_1_w2_din2 <= cat(r6_, r2_)
    i_aand4_1_w2_din3 <= cat(r7_, r3_)
    ra_or_3210_ <= i_aand4_1_w2_dout[0]
    ra_or_7654_ <= i_aand4_1_w2_dout[1]
    i_aand3_1_w4_din0 <= cat(r4_, r4_, r4_, r0_)
    i_aand3_1_w4_din1 <= cat(r5_, req[5], r5_, r1_)
    i_aand3_1_w4_din2 <= cat(r6_, dira, r3_, r2_)
    ra_or_210_ <= i_aand3_1_w4_dout[0]
    ra_or_543_ <= i_aand3_1_w4_dout[1]
    ra_d54x <= i_aand3_1_w4_dout[2]
    ra_or_654_ <= i_aand3_1_w4_dout[3]
    i_anor2_1_w3_din0 <= cat(req[2], req[2], req[0])
    i_anor2_1_w3_din1 <= cat(req[3], req[1], req[1])
    ra_or_10_ <= i_anor2_1_w3_dout[0]
    ra_or_21_ <= i_anor2_1_w3_dout[1]
    ra_or_32_ <= i_anor2_1_w3_dout[2]
    i_anand2_1_w5_din0 <= cat(dira, dira, dira, dira, dira)
    i_anand2_1_w5_din1 <= cat(req[8], req[7], req[6], req[4], req[3])
    ra_d3_ <= i_anand2_1_w5_dout[0]
    ra_d4_ <= i_anand2_1_w5_dout[1]
    ra_d6_ <= i_anand2_1_w5_dout[2]
    ra_d7_ <= i_anand2_1_w5_dout[3]
    ra_d8_ <= i_anand2_1_w5_dout[4]
    i_anand2_2_w1_din1 <= req[0]
    i_ainv_2_w5_din <= cat(ra_d8_, ra_d7_, ra_d6_, ra_d4_, ra_d3_)
    ra_d3 <= i_ainv_2_w5_dout[0]
    ra_d4 <= i_ainv_2_w5_dout[1]
    ra_d6 <= i_ainv_2_w5_dout[2]
    ra_d7 <= i_ainv_2_w5_dout[3]
    ra_d8 <= i_ainv_2_w5_dout[4]
    i_anand3_2_w8_din0 <= cat(ra_or_3210_, ra_or_3210_, ra_or_210_, ra_or_10_, ra_or_10_, r0_, ra_or_10_, r0_)
    i_anand3_2_w8_din1 <= cat(ra_or_7654_, ra_or_654_, ra_or_543_, ra_or_32_, ra_or_32_, ra_or_21_, req[2], req[1])
    i_anand3_2_w8_din2 <= cat(ra_d8, ra_d7, ra_d6, ra_d54x, ra_d4, ra_d3, dira, dira)
    i_dand4_1_w2_din0 <= cat(rd4_, rd0_)
    i_dand4_1_w2_din1 <= cat(rd5_, rd1_)
    i_dand4_1_w2_din2 <= cat(rd6_, rd2_)
    i_dand4_1_w2_din3 <= cat(rd7_, rd3_)
    rd_or_3210_ <= i_dand4_1_w2_dout[0]
    rd_or_7654_ <= i_dand4_1_w2_dout[1]
    i_dand3_1_w4_din0 <= cat(rd4_, rd4_, rd4_, rd0_)
    i_dand3_1_w4_din1 <= cat(rd5_, req[3], rd5_, rd1_)
    i_dand3_1_w4_din2 <= cat(rd6_, dird, rd3_, rd2_)
    rd_or_210_ <= i_dand3_1_w4_dout[0]
    rd_or_543_ <= i_dand3_1_w4_dout[1]
    rd_d54x <= i_dand3_1_w4_dout[2]
    rd_or_654_ <= i_dand3_1_w4_dout[3]
    i_dnor2_1_w3_din0 <= cat(req[6], req[6], req[8])
    i_dnor2_1_w3_din1 <= cat(req[5], req[7], req[7])
    rd_or_10_ <= i_dnor2_1_w3_dout[0]
    rd_or_21_ <= i_dnor2_1_w3_dout[1]
    rd_or_32_ <= i_dnor2_1_w3_dout[2]
    i_dnand2_1_w5_din0 <= cat(dird, dird, dird, dird, dird)
    i_dnand2_1_w5_din1 <= cat(req[0], req[1], req[2], req[4], req[5])
    rd_d3_ <= i_dnand2_1_w5_dout[0]
    rd_d4_ <= i_dnand2_1_w5_dout[1]
    rd_d6_ <= i_dnand2_1_w5_dout[2]
    rd_d7_ <= i_dnand2_1_w5_dout[3]
    rd_d8_ <= i_dnand2_1_w5_dout[4]
    i_dnand2_2_w1_din1 <= req[8]
    i_dinv_2_w5_din <= cat(rd_d8_, rd_d7_, rd_d6_, rd_d4_, rd_d3_)
    rd_d3 <= i_dinv_2_w5_dout[0]
    rd_d4 <= i_dinv_2_w5_dout[1]
    rd_d6 <= i_dinv_2_w5_dout[2]
    rd_d7 <= i_dinv_2_w5_dout[3]
    rd_d8 <= i_dinv_2_w5_dout[4]
    i_dnand3_2_w8_din0 <= cat(rd_or_3210_, rd_or_3210_, rd_or_210_, rd_or_10_, rd_or_10_, rd0_, rd_or_10_, rd0_)
    i_dnand3_2_w8_din1 <= cat(rd_or_7654_, rd_or_654_, rd_or_543_, rd_or_32_, rd_or_32_, rd_or_21_, req[6], req[7])
    i_dnand3_2_w8_din2 <= cat(rd_d8, rd_d7, rd_d6, rd_d54x, rd_d4, rd_d3, dird, dird)
    grant_int_a <= i_nand_dirmux_dout
    arb_src0_grant_a <= i_buf_src_grant_dout[0]
    arb_src1_grant_a <= i_buf_src_grant_dout[1]
    arb_src2_grant_a <= i_buf_src_grant_dout[2]
    arb_src3_grant_a <= i_buf_src_grant_dout[3]
    arb_src4_grant_a <= i_buf_src_grant_dout[4]
    arb_src5_grant_a <= i_buf_src_grant_dout[5]
    arb_src6_grant_a <= i_buf_src_grant_dout[6]
    arb_src7_grant_a <= i_buf_src_grant_dout[7]
    arb_src8_grant_a <= i_buf_src_grant_dout[8]
    arb_grant_a <= i_buf_queue_grant_dout
    grant_a <= i_bufmin_grant_dout
    grant_a_ <= i_inv_grant_a_x_dout
    set_qual_atomic <= i_nand_set_qualatom_dout
    hold_qual_atomic <= i_nand_hold_qualatom_dout
    i_nand_qual_atomic_din0 <= cat(stall_q_d1, set_qual_atomic)
    i_nand_qual_atomic_din1 <= cat(lit(1, width: 1), hold_qual_atomic)
    qual_atomic <= i_nand_qual_atomic_dout[8..0]
    stall_q_d1_ <= i_nand_qual_atomic_dout[9]
    i_dff_qual_atomic_d1_din <= cat(stall_q_d1_, qual_atomic)
    i_dff_qual_atomic_d1_en <= lit(1, width: 1)
    qual_atomic_d1 <= i_dff_qual_atomic_d1_dout[8..0]
    stall_a_ <= i_dff_qual_atomic_d1_dout[9]
    qual_atomic_d1_ <= i_inv_qual_atomic_d1_x_dout
    req_nogrant_ <= i_nand_req_nogrant_dout
    atom_2pass_ <= i_nand_set_qualatom2_dout
    qual_req <= i_nand_qual_req_dout
    i_nor_rpe_din0 <= cat(qual_req[8], qual_req[5], qual_req[2], grant_int_a[8], grant_int_a[5], grant_int_a[2])
    i_nor_rpe_din1 <= cat(qual_req[7], qual_req[4], qual_req[1], grant_int_a[7], grant_int_a[4], grant_int_a[1])
    i_nor_rpe_din2 <= cat(qual_req[6], qual_req[3], qual_req[0], grant_int_a[6], grant_int_a[3], grant_int_a[0])
    drdy_2_0 <= i_nor_rpe_dout[0]
    drdy_5_3 <= i_nor_rpe_dout[1]
    drdy_8_6 <= i_nor_rpe_dout[2]
    qreq_2_0_ <= i_nor_rpe_dout[3]
    qreq_5_3_ <= i_nor_rpe_dout[4]
    qreq_8_6_ <= i_nor_rpe_dout[5]
    i_nand_rpe_din0 <= cat(qreq_8_6_, drdy_8_6)
    i_nand_rpe_din1 <= cat(qreq_5_3_, drdy_5_3)
    i_nand_rpe_din2 <= cat(qreq_2_0_, drdy_2_0)
    data_rdy_a <= i_nand_rpe_dout[0]
    req_pkt_empty_a_ <= i_nand_rpe_dout[1]
    i_nand_atom_din0 <= cat(atom_2pass_[8], atom_2pass_[5], atom_2pass_[2])
    i_nand_atom_din1 <= cat(atom_2pass_[7], atom_2pass_[4], atom_2pass_[1])
    i_nand_atom_din2 <= cat(atom_2pass_[6], atom_2pass_[3], atom_2pass_[0])
    atom_2_0 <= i_nand_atom_dout[0]
    atom_5_3 <= i_nand_atom_dout[1]
    atom_8_6 <= i_nand_atom_dout[2]
    grant_asc_ <= cat(i_anand3_2_w8_dout, i_anand2_2_w1_dout)
    grant_dsc_ <= cat(i_dnand3_2_w8_dout, i_dnand2_2_w1_dout)
  end
end
