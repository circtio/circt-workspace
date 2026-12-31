# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_ctx_dp.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_ctx_dp.v:35 (fixed configuration)
class IfuFtuCtxDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_ctx_dp"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :spc_aclk_wmr
  input :wmr_scan_in
  output :wmr_scan_out
  input :lsu_ifu_ctxt_data, width: 13
  input :agc_thr0_cntx_0_sel_ff
  input :agc_thr0_cntx_1_sel_ff
  input :agc_thr1_cntx_0_sel_ff
  input :agc_thr1_cntx_1_sel_ff
  input :agc_thr2_cntx_0_sel_ff
  input :agc_thr2_cntx_1_sel_ff
  input :agc_thr3_cntx_0_sel_ff
  input :agc_thr3_cntx_1_sel_ff
  input :agc_thr4_cntx_0_sel_ff
  input :agc_thr4_cntx_1_sel_ff
  input :agc_thr5_cntx_0_sel_ff
  input :agc_thr5_cntx_1_sel_ff
  input :agc_thr6_cntx_0_sel_ff
  input :agc_thr6_cntx_1_sel_ff
  input :agc_thr7_cntx_0_sel_ff
  input :agc_thr7_cntx_1_sel_ff
  input :agc_thr0_cntx_0_sel, width: 2
  input :agc_thr0_cntx_1_sel, width: 2
  input :agc_thr1_cntx_0_sel, width: 2
  input :agc_thr1_cntx_1_sel, width: 2
  input :agc_thr2_cntx_0_sel, width: 2
  input :agc_thr2_cntx_1_sel, width: 2
  input :agc_thr3_cntx_0_sel, width: 2
  input :agc_thr3_cntx_1_sel, width: 2
  input :agc_thr4_cntx_0_sel, width: 2
  input :agc_thr4_cntx_1_sel, width: 2
  input :agc_thr5_cntx_0_sel, width: 2
  input :agc_thr5_cntx_1_sel, width: 2
  input :agc_thr6_cntx_0_sel, width: 2
  input :agc_thr6_cntx_1_sel, width: 2
  input :agc_thr7_cntx_0_sel, width: 2
  input :agc_thr7_cntx_1_sel, width: 2
  input :ftp_itb_fetch_thr_bf, width: 8
  input :itc_thr_to_write, width: 8
  input :tlu_tl_gt_0, width: 8
  input :ftp_itlb_probe_req_l
  output :ctx_curr_cntx_0_bf, width: 13
  output :ctx_curr_cntx_1_bf, width: 13
  output :ctx_cntx_0_to_write_bf, width: 14
  output :ctx_cntx_1_to_write_bf, width: 14
  output :scan_out

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :tlu_tl_gt_0_reg_scanin
  wire :tlu_tl_gt_0_reg_scanout
  wire :gt_t_zero_to_buf, width: 8
  wire :gt_t_zero, width: 8
  wire :lsu_ifu_data_reg_scanin
  wire :lsu_ifu_data_reg_scanout
  wire :ifu_ctx_data_ff, width: 13
  wire :prty_ctxt
  wire :thr0_cntx_0, width: 14
  wire :thr0_prty_ctx_0
  wire :thr0_cntx_1, width: 14
  wire :thr0_prty_ctx_1
  wire :thr1_cntx_0, width: 14
  wire :thr1_prty_ctx_0
  wire :thr1_cntx_1, width: 14
  wire :thr1_prty_ctx_1
  wire :thr2_cntx_0, width: 14
  wire :thr2_prty_ctx_0
  wire :thr2_cntx_1, width: 14
  wire :thr2_prty_ctx_1
  wire :thr3_cntx_0, width: 14
  wire :thr3_prty_ctx_0
  wire :thr3_cntx_1, width: 14
  wire :thr3_prty_ctx_1
  wire :thr4_cntx_0, width: 14
  wire :thr4_prty_ctx_0
  wire :thr4_cntx_1, width: 14
  wire :thr4_prty_ctx_1
  wire :thr5_cntx_0, width: 14
  wire :thr5_prty_ctx_0
  wire :thr5_cntx_1, width: 14
  wire :thr5_prty_ctx_1
  wire :thr6_cntx_0, width: 14
  wire :thr6_prty_ctx_0
  wire :thr6_cntx_1, width: 14
  wire :thr6_prty_ctx_1
  wire :thr7_cntx_0, width: 14
  wire :thr7_prty_ctx_0
  wire :thr7_cntx_1, width: 14
  wire :thr7_prty_ctx_1
  wire :next_thr0_cnxt_0_data, width: 14
  wire :next_thr0_cnxt_1_data, width: 14
  wire :next_thr1_cnxt_0_data, width: 14
  wire :next_thr1_cnxt_1_data, width: 14
  wire :next_thr2_cnxt_0_data, width: 14
  wire :next_thr2_cnxt_1_data, width: 14
  wire :next_thr3_cnxt_0_data, width: 14
  wire :next_thr3_cnxt_1_data, width: 14
  wire :next_thr4_cnxt_0_data, width: 14
  wire :next_thr4_cnxt_1_data, width: 14
  wire :next_thr5_cnxt_0_data, width: 14
  wire :next_thr5_cnxt_1_data, width: 14
  wire :next_thr6_cnxt_0_data, width: 14
  wire :next_thr6_cnxt_1_data, width: 14
  wire :next_thr7_cnxt_0_data, width: 14
  wire :next_thr7_cnxt_1_data, width: 14
  wire :thr0_cntx_0_reg_wmr_scanin
  wire :thr0_cntx_0_reg_wmr_scanout
  wire :ctx_gt_zero_0_, width: 8
  wire :thr0_cntx_0_q, width: 13
  wire :thr0_cntx_1_reg_wmr_scanin
  wire :thr0_cntx_1_reg_wmr_scanout
  wire :thr0_cntx_1_q, width: 13
  wire :thr1_cntx_0_reg_wmr_scanin
  wire :thr1_cntx_0_reg_wmr_scanout
  wire :thr1_cntx_0_q, width: 13
  wire :thr1_cntx_1_reg_wmr_scanin
  wire :thr1_cntx_1_reg_wmr_scanout
  wire :thr1_cntx_1_q, width: 13
  wire :thr2_cntx_0_reg_wmr_scanin
  wire :thr2_cntx_0_reg_wmr_scanout
  wire :thr2_cntx_0_q, width: 13
  wire :thr2_cntx_1_reg_wmr_scanin
  wire :thr2_cntx_1_reg_wmr_scanout
  wire :thr2_cntx_1_q, width: 13
  wire :thr3_cntx_0_reg_wmr_scanin
  wire :thr3_cntx_0_reg_wmr_scanout
  wire :thr3_cntx_0_q, width: 13
  wire :thr3_cntx_1_reg_wmr_scanin
  wire :thr3_cntx_1_reg_wmr_scanout
  wire :thr3_cntx_1_q, width: 13
  wire :thr4_cntx_0_reg_wmr_scanin
  wire :thr4_cntx_0_reg_wmr_scanout
  wire :thr4_cntx_0_q, width: 13
  wire :thr4_cntx_1_reg_wmr_scanin
  wire :thr4_cntx_1_reg_wmr_scanout
  wire :thr4_cntx_1_q, width: 13
  wire :thr5_cntx_0_reg_wmr_scanin
  wire :thr5_cntx_0_reg_wmr_scanout
  wire :thr5_cntx_0_q, width: 13
  wire :thr5_cntx_1_reg_wmr_scanin
  wire :thr5_cntx_1_reg_wmr_scanout
  wire :thr5_cntx_1_q, width: 13
  wire :thr6_cntx_0_reg_wmr_scanin
  wire :thr6_cntx_0_reg_wmr_scanout
  wire :thr6_cntx_0_q, width: 13
  wire :thr6_cntx_1_reg_wmr_scanin
  wire :thr6_cntx_1_reg_wmr_scanout
  wire :thr6_cntx_1_q, width: 13
  wire :thr7_cntx_0_reg_wmr_scanin
  wire :thr7_cntx_0_reg_wmr_scanout
  wire :thr7_cntx_0_q, width: 13
  wire :thr7_cntx_1_reg_wmr_scanin
  wire :thr7_cntx_1_reg_wmr_scanout
  wire :thr7_cntx_1_q, width: 13
  wire :ctx_curr_cntx_0_to_buf, width: 13
  wire :ctx_curr_cntx_1_to_buf, width: 13
  wire :ctx_cntx_0_to_write_to_buf, width: 14
  wire :ctx_cntx_1_to_write_to_buf, width: 14
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :tlu_tl_gt_0_reg_en
  wire :tlu_tl_gt_0_reg_dout, width: 8
  wire :tlu_tl_gt_0_buf_dout, width: 8
  wire :lsu_ifu_data_reg_en
  wire :lsu_ifu_data_reg_dout, width: 13
  wire :pgen_lsu_ctxt_din, width: 16
  wire :thr0_cntx_0_parity_mux_din1
  wire :thr0_cntx_1_parity_mux_din1
  wire :thr1_cntx_0_parity_mux_din1
  wire :thr1_cntx_1_parity_mux_din1
  wire :thr2_cntx_0_parity_mux_din1
  wire :thr2_cntx_1_parity_mux_din1
  wire :thr3_cntx_0_parity_mux_din1
  wire :thr3_cntx_1_parity_mux_din1
  wire :thr4_cntx_0_parity_mux_din1
  wire :thr4_cntx_1_parity_mux_din1
  wire :thr5_cntx_0_parity_mux_din1
  wire :thr5_cntx_1_parity_mux_din1
  wire :thr6_cntx_0_parity_mux_din1
  wire :thr6_cntx_1_parity_mux_din1
  wire :thr7_cntx_0_parity_mux_din1
  wire :thr7_cntx_1_parity_mux_din1
  wire :thr0_cntx_0_mux_din0, width: 14
  wire :thr0_cntx_0_mux_sel0
  wire :thr0_cntx_0_mux_din1, width: 14
  wire :thr0_cntx_0_mux_sel1
  wire :thr0_cntx_0_mux_dout, width: 14
  wire :thr0_cntx_1_mux_din0, width: 14
  wire :thr0_cntx_1_mux_sel0
  wire :thr0_cntx_1_mux_din1, width: 14
  wire :thr0_cntx_1_mux_sel1
  wire :thr0_cntx_1_mux_dout, width: 14
  wire :thr1_cntx_0_mux_din0, width: 14
  wire :thr1_cntx_0_mux_sel0
  wire :thr1_cntx_0_mux_din1, width: 14
  wire :thr1_cntx_0_mux_sel1
  wire :thr1_cntx_0_mux_dout, width: 14
  wire :thr1_cntx_1_mux_din0, width: 14
  wire :thr1_cntx_1_mux_sel0
  wire :thr1_cntx_1_mux_din1, width: 14
  wire :thr1_cntx_1_mux_sel1
  wire :thr1_cntx_1_mux_dout, width: 14
  wire :thr2_cntx_0_mux_din0, width: 14
  wire :thr2_cntx_0_mux_sel0
  wire :thr2_cntx_0_mux_din1, width: 14
  wire :thr2_cntx_0_mux_sel1
  wire :thr2_cntx_0_mux_dout, width: 14
  wire :thr2_cntx_1_mux_din0, width: 14
  wire :thr2_cntx_1_mux_sel0
  wire :thr2_cntx_1_mux_din1, width: 14
  wire :thr2_cntx_1_mux_sel1
  wire :thr2_cntx_1_mux_dout, width: 14
  wire :thr3_cntx_0_mux_din0, width: 14
  wire :thr3_cntx_0_mux_sel0
  wire :thr3_cntx_0_mux_din1, width: 14
  wire :thr3_cntx_0_mux_sel1
  wire :thr3_cntx_0_mux_dout, width: 14
  wire :thr3_cntx_1_mux_din0, width: 14
  wire :thr3_cntx_1_mux_sel0
  wire :thr3_cntx_1_mux_din1, width: 14
  wire :thr3_cntx_1_mux_sel1
  wire :thr3_cntx_1_mux_dout, width: 14
  wire :thr4_cntx_0_mux_din0, width: 14
  wire :thr4_cntx_0_mux_sel0
  wire :thr4_cntx_0_mux_din1, width: 14
  wire :thr4_cntx_0_mux_sel1
  wire :thr4_cntx_0_mux_dout, width: 14
  wire :thr4_cntx_1_mux_din0, width: 14
  wire :thr4_cntx_1_mux_sel0
  wire :thr4_cntx_1_mux_din1, width: 14
  wire :thr4_cntx_1_mux_sel1
  wire :thr4_cntx_1_mux_dout, width: 14
  wire :thr5_cntx_0_mux_din0, width: 14
  wire :thr5_cntx_0_mux_sel0
  wire :thr5_cntx_0_mux_din1, width: 14
  wire :thr5_cntx_0_mux_sel1
  wire :thr5_cntx_0_mux_dout, width: 14
  wire :thr5_cntx_1_mux_din0, width: 14
  wire :thr5_cntx_1_mux_sel0
  wire :thr5_cntx_1_mux_din1, width: 14
  wire :thr5_cntx_1_mux_sel1
  wire :thr5_cntx_1_mux_dout, width: 14
  wire :thr6_cntx_0_mux_din0, width: 14
  wire :thr6_cntx_0_mux_sel0
  wire :thr6_cntx_0_mux_din1, width: 14
  wire :thr6_cntx_0_mux_sel1
  wire :thr6_cntx_0_mux_dout, width: 14
  wire :thr6_cntx_1_mux_din0, width: 14
  wire :thr6_cntx_1_mux_sel0
  wire :thr6_cntx_1_mux_din1, width: 14
  wire :thr6_cntx_1_mux_sel1
  wire :thr6_cntx_1_mux_dout, width: 14
  wire :thr7_cntx_0_mux_din0, width: 14
  wire :thr7_cntx_0_mux_sel0
  wire :thr7_cntx_0_mux_din1, width: 14
  wire :thr7_cntx_0_mux_sel1
  wire :thr7_cntx_0_mux_dout, width: 14
  wire :thr7_cntx_1_mux_din0, width: 14
  wire :thr7_cntx_1_mux_sel0
  wire :thr7_cntx_1_mux_din1, width: 14
  wire :thr7_cntx_1_mux_sel1
  wire :thr7_cntx_1_mux_dout, width: 14
  wire :thr0_cntx_0_reg_en
  wire :thr0_cntx_0_reg_dout, width: 14
  wire :gt_z_nand_din1, width: 8
  wire :gt_z_nand_dout, width: 8
  wire :thr0_cntx_0_and_din0, width: 13
  wire :thr0_cntx_0_and_din1, width: 13
  wire :thr0_cntx_0_and_dout, width: 13
  wire :thr0_cntx_1_reg_en
  wire :thr0_cntx_1_reg_dout, width: 14
  wire :thr0_cntx_1_and_din0, width: 13
  wire :thr0_cntx_1_and_din1, width: 13
  wire :thr0_cntx_1_and_dout, width: 13
  wire :thr1_cntx_0_reg_en
  wire :thr1_cntx_0_reg_dout, width: 14
  wire :thr1_cntx_0_and_din0, width: 13
  wire :thr1_cntx_0_and_din1, width: 13
  wire :thr1_cntx_0_and_dout, width: 13
  wire :thr1_cntx_1_reg_en
  wire :thr1_cntx_1_reg_dout, width: 14
  wire :thr1_cntx_1_and_din0, width: 13
  wire :thr1_cntx_1_and_din1, width: 13
  wire :thr1_cntx_1_and_dout, width: 13
  wire :thr2_cntx_0_reg_en
  wire :thr2_cntx_0_reg_dout, width: 14
  wire :thr2_cntx_0_and_din0, width: 13
  wire :thr2_cntx_0_and_din1, width: 13
  wire :thr2_cntx_0_and_dout, width: 13
  wire :thr2_cntx_1_reg_en
  wire :thr2_cntx_1_reg_dout, width: 14
  wire :thr2_cntx_1_and_din0, width: 13
  wire :thr2_cntx_1_and_din1, width: 13
  wire :thr2_cntx_1_and_dout, width: 13
  wire :thr3_cntx_0_reg_en
  wire :thr3_cntx_0_reg_dout, width: 14
  wire :thr3_cntx_0_and_din0, width: 13
  wire :thr3_cntx_0_and_din1, width: 13
  wire :thr3_cntx_0_and_dout, width: 13
  wire :thr3_cntx_1_reg_en
  wire :thr3_cntx_1_reg_dout, width: 14
  wire :thr3_cntx_1_and_din0, width: 13
  wire :thr3_cntx_1_and_din1, width: 13
  wire :thr3_cntx_1_and_dout, width: 13
  wire :thr4_cntx_0_reg_en
  wire :thr4_cntx_0_reg_dout, width: 14
  wire :thr4_cntx_0_and_din0, width: 13
  wire :thr4_cntx_0_and_din1, width: 13
  wire :thr4_cntx_0_and_dout, width: 13
  wire :thr4_cntx_1_reg_en
  wire :thr4_cntx_1_reg_dout, width: 14
  wire :thr4_cntx_1_and_din0, width: 13
  wire :thr4_cntx_1_and_din1, width: 13
  wire :thr4_cntx_1_and_dout, width: 13
  wire :thr5_cntx_0_reg_en
  wire :thr5_cntx_0_reg_dout, width: 14
  wire :thr5_cntx_0_and_din0, width: 13
  wire :thr5_cntx_0_and_din1, width: 13
  wire :thr5_cntx_0_and_dout, width: 13
  wire :thr5_cntx_1_reg_en
  wire :thr5_cntx_1_reg_dout, width: 14
  wire :thr5_cntx_1_and_din0, width: 13
  wire :thr5_cntx_1_and_din1, width: 13
  wire :thr5_cntx_1_and_dout, width: 13
  wire :thr6_cntx_0_reg_en
  wire :thr6_cntx_0_reg_dout, width: 14
  wire :thr6_cntx_0_and_din0, width: 13
  wire :thr6_cntx_0_and_din1, width: 13
  wire :thr6_cntx_0_and_dout, width: 13
  wire :thr6_cntx_1_reg_en
  wire :thr6_cntx_1_reg_dout, width: 14
  wire :thr6_cntx_1_and_din0, width: 13
  wire :thr6_cntx_1_and_din1, width: 13
  wire :thr6_cntx_1_and_dout, width: 13
  wire :thr7_cntx_0_reg_en
  wire :thr7_cntx_0_reg_dout, width: 14
  wire :thr7_cntx_0_and_din0, width: 13
  wire :thr7_cntx_0_and_din1, width: 13
  wire :thr7_cntx_0_and_dout, width: 13
  wire :thr7_cntx_1_reg_en
  wire :thr7_cntx_1_reg_dout, width: 14
  wire :thr7_cntx_1_and_din0, width: 13
  wire :thr7_cntx_1_and_din1, width: 13
  wire :thr7_cntx_1_and_dout, width: 13
  wire :curr_cntx_0_mux_sel0
  wire :curr_cntx_0_mux_sel1
  wire :curr_cntx_0_mux_sel2
  wire :curr_cntx_0_mux_sel3
  wire :curr_cntx_0_mux_sel4
  wire :curr_cntx_0_mux_sel5
  wire :curr_cntx_0_mux_sel6
  wire :curr_cntx_0_mux_sel7
  wire :curr_cntx_0_mux_dout, width: 13
  wire :curr_cntx_0_buff_dout, width: 13
  wire :curr_cntx_1_mux_sel0
  wire :curr_cntx_1_mux_sel1
  wire :curr_cntx_1_mux_sel2
  wire :curr_cntx_1_mux_sel3
  wire :curr_cntx_1_mux_sel4
  wire :curr_cntx_1_mux_sel5
  wire :curr_cntx_1_mux_sel6
  wire :curr_cntx_1_mux_sel7
  wire :curr_cntx_1_mux_dout, width: 13
  wire :curr_cntx_1_buff_dout, width: 13
  wire :cntx_0_to_write_mux_sel0
  wire :cntx_0_to_write_mux_sel1
  wire :cntx_0_to_write_mux_sel2
  wire :cntx_0_to_write_mux_sel3
  wire :cntx_0_to_write_mux_sel4
  wire :cntx_0_to_write_mux_sel5
  wire :cntx_0_to_write_mux_sel6
  wire :cntx_0_to_write_mux_sel7
  wire :cntx_0_to_write_mux_dout, width: 14
  wire :cntx_0_to_write_buf_dout, width: 14
  wire :cntx_1_to_write_mux_sel0
  wire :cntx_1_to_write_mux_sel1
  wire :cntx_1_to_write_mux_sel2
  wire :cntx_1_to_write_mux_sel3
  wire :cntx_1_to_write_mux_sel4
  wire :cntx_1_to_write_mux_sel5
  wire :cntx_1_to_write_mux_sel6
  wire :cntx_1_to_write_mux_sel7
  wire :cntx_1_to_write_mux_dout, width: 14
  wire :cntx_1_to_write_buf_dout, width: 14

  instance :test_rep0, IfuFtuCtxDpBuffMacroDbuff32xStackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :tlu_tl_gt_0_reg, IfuFtuCtxDpMsffMacroStack14cWidth8
  port :tlu_tl_gt_0 => [:tlu_tl_gt_0_reg, :din]
  port :l2clk => [:tlu_tl_gt_0_reg, :clk]
  port :tlu_tl_gt_0_reg_en => [:tlu_tl_gt_0_reg, :en]
  port :se => [:tlu_tl_gt_0_reg, :se]
  port :tlu_tl_gt_0_reg_scanin => [:tlu_tl_gt_0_reg, :scan_in]
  port :siclk => [:tlu_tl_gt_0_reg, :siclk]
  port :soclk => [:tlu_tl_gt_0_reg, :soclk]
  port :pce_ov => [:tlu_tl_gt_0_reg, :pce_ov]
  port :stop => [:tlu_tl_gt_0_reg, :stop]
  port [:tlu_tl_gt_0_reg, :dout] => :tlu_tl_gt_0_reg_dout
  port [:tlu_tl_gt_0_reg, :scan_out] => :tlu_tl_gt_0_reg_scanout

  instance :tlu_tl_gt_0_buf, IfuFtuCtxDpBuffMacroStack14cWidth8
  port :gt_t_zero_to_buf => [:tlu_tl_gt_0_buf, :din]
  port [:tlu_tl_gt_0_buf, :dout] => :tlu_tl_gt_0_buf_dout

  instance :lsu_ifu_data_reg, IfuFtuCtxDpMsffMacroStack14cWidth13
  port :lsu_ifu_ctxt_data => [:lsu_ifu_data_reg, :din]
  port :l2clk => [:lsu_ifu_data_reg, :clk]
  port :lsu_ifu_data_reg_en => [:lsu_ifu_data_reg, :en]
  port :se => [:lsu_ifu_data_reg, :se]
  port :lsu_ifu_data_reg_scanin => [:lsu_ifu_data_reg, :scan_in]
  port :siclk => [:lsu_ifu_data_reg, :siclk]
  port :soclk => [:lsu_ifu_data_reg, :soclk]
  port :pce_ov => [:lsu_ifu_data_reg, :pce_ov]
  port :stop => [:lsu_ifu_data_reg, :stop]
  port [:lsu_ifu_data_reg, :dout] => :lsu_ifu_data_reg_dout
  port [:lsu_ifu_data_reg, :scan_out] => :lsu_ifu_data_reg_scanout

  instance :pgen_lsu_ctxt, IfuFtuCtxDpPrtyMacroWidth16
  port :pgen_lsu_ctxt_din => [:pgen_lsu_ctxt, :din]
  port [:pgen_lsu_ctxt, :dout] => :prty_ctxt

  instance :thr0_cntx_0_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr0_cntx_0_parity_mux, :din0]
  port :thr0_cntx_0_parity_mux_din1 => [:thr0_cntx_0_parity_mux, :din1]
  port :agc_thr0_cntx_0_sel_ff => [:thr0_cntx_0_parity_mux, :sel0]
  port [:thr0_cntx_0_parity_mux, :dout] => :thr0_prty_ctx_0

  instance :thr0_cntx_1_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr0_cntx_1_parity_mux, :din0]
  port :thr0_cntx_1_parity_mux_din1 => [:thr0_cntx_1_parity_mux, :din1]
  port :agc_thr0_cntx_1_sel_ff => [:thr0_cntx_1_parity_mux, :sel0]
  port [:thr0_cntx_1_parity_mux, :dout] => :thr0_prty_ctx_1

  instance :thr1_cntx_0_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr1_cntx_0_parity_mux, :din0]
  port :thr1_cntx_0_parity_mux_din1 => [:thr1_cntx_0_parity_mux, :din1]
  port :agc_thr1_cntx_0_sel_ff => [:thr1_cntx_0_parity_mux, :sel0]
  port [:thr1_cntx_0_parity_mux, :dout] => :thr1_prty_ctx_0

  instance :thr1_cntx_1_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr1_cntx_1_parity_mux, :din0]
  port :thr1_cntx_1_parity_mux_din1 => [:thr1_cntx_1_parity_mux, :din1]
  port :agc_thr1_cntx_1_sel_ff => [:thr1_cntx_1_parity_mux, :sel0]
  port [:thr1_cntx_1_parity_mux, :dout] => :thr1_prty_ctx_1

  instance :thr2_cntx_0_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr2_cntx_0_parity_mux, :din0]
  port :thr2_cntx_0_parity_mux_din1 => [:thr2_cntx_0_parity_mux, :din1]
  port :agc_thr2_cntx_0_sel_ff => [:thr2_cntx_0_parity_mux, :sel0]
  port [:thr2_cntx_0_parity_mux, :dout] => :thr2_prty_ctx_0

  instance :thr2_cntx_1_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr2_cntx_1_parity_mux, :din0]
  port :thr2_cntx_1_parity_mux_din1 => [:thr2_cntx_1_parity_mux, :din1]
  port :agc_thr2_cntx_1_sel_ff => [:thr2_cntx_1_parity_mux, :sel0]
  port [:thr2_cntx_1_parity_mux, :dout] => :thr2_prty_ctx_1

  instance :thr3_cntx_0_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr3_cntx_0_parity_mux, :din0]
  port :thr3_cntx_0_parity_mux_din1 => [:thr3_cntx_0_parity_mux, :din1]
  port :agc_thr3_cntx_0_sel_ff => [:thr3_cntx_0_parity_mux, :sel0]
  port [:thr3_cntx_0_parity_mux, :dout] => :thr3_prty_ctx_0

  instance :thr3_cntx_1_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr3_cntx_1_parity_mux, :din0]
  port :thr3_cntx_1_parity_mux_din1 => [:thr3_cntx_1_parity_mux, :din1]
  port :agc_thr3_cntx_1_sel_ff => [:thr3_cntx_1_parity_mux, :sel0]
  port [:thr3_cntx_1_parity_mux, :dout] => :thr3_prty_ctx_1

  instance :thr4_cntx_0_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr4_cntx_0_parity_mux, :din0]
  port :thr4_cntx_0_parity_mux_din1 => [:thr4_cntx_0_parity_mux, :din1]
  port :agc_thr4_cntx_0_sel_ff => [:thr4_cntx_0_parity_mux, :sel0]
  port [:thr4_cntx_0_parity_mux, :dout] => :thr4_prty_ctx_0

  instance :thr4_cntx_1_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr4_cntx_1_parity_mux, :din0]
  port :thr4_cntx_1_parity_mux_din1 => [:thr4_cntx_1_parity_mux, :din1]
  port :agc_thr4_cntx_1_sel_ff => [:thr4_cntx_1_parity_mux, :sel0]
  port [:thr4_cntx_1_parity_mux, :dout] => :thr4_prty_ctx_1

  instance :thr5_cntx_0_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr5_cntx_0_parity_mux, :din0]
  port :thr5_cntx_0_parity_mux_din1 => [:thr5_cntx_0_parity_mux, :din1]
  port :agc_thr5_cntx_0_sel_ff => [:thr5_cntx_0_parity_mux, :sel0]
  port [:thr5_cntx_0_parity_mux, :dout] => :thr5_prty_ctx_0

  instance :thr5_cntx_1_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr5_cntx_1_parity_mux, :din0]
  port :thr5_cntx_1_parity_mux_din1 => [:thr5_cntx_1_parity_mux, :din1]
  port :agc_thr5_cntx_1_sel_ff => [:thr5_cntx_1_parity_mux, :sel0]
  port [:thr5_cntx_1_parity_mux, :dout] => :thr5_prty_ctx_1

  instance :thr6_cntx_0_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr6_cntx_0_parity_mux, :din0]
  port :thr6_cntx_0_parity_mux_din1 => [:thr6_cntx_0_parity_mux, :din1]
  port :agc_thr6_cntx_0_sel_ff => [:thr6_cntx_0_parity_mux, :sel0]
  port [:thr6_cntx_0_parity_mux, :dout] => :thr6_prty_ctx_0

  instance :thr6_cntx_1_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr6_cntx_1_parity_mux, :din0]
  port :thr6_cntx_1_parity_mux_din1 => [:thr6_cntx_1_parity_mux, :din1]
  port :agc_thr6_cntx_1_sel_ff => [:thr6_cntx_1_parity_mux, :sel0]
  port [:thr6_cntx_1_parity_mux, :dout] => :thr6_prty_ctx_1

  instance :thr7_cntx_0_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr7_cntx_0_parity_mux, :din0]
  port :thr7_cntx_0_parity_mux_din1 => [:thr7_cntx_0_parity_mux, :din1]
  port :agc_thr7_cntx_0_sel_ff => [:thr7_cntx_0_parity_mux, :sel0]
  port [:thr7_cntx_0_parity_mux, :dout] => :thr7_prty_ctx_0

  instance :thr7_cntx_1_parity_mux, IfuFtuCtxDpMuxMacroMuxAopePorts2Stack2cWidth1
  port :prty_ctxt => [:thr7_cntx_1_parity_mux, :din0]
  port :thr7_cntx_1_parity_mux_din1 => [:thr7_cntx_1_parity_mux, :din1]
  port :agc_thr7_cntx_1_sel_ff => [:thr7_cntx_1_parity_mux, :sel0]
  port [:thr7_cntx_1_parity_mux, :dout] => :thr7_prty_ctx_1

  instance :thr0_cntx_0_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr0_cntx_0_mux_din0 => [:thr0_cntx_0_mux, :din0]
  port :thr0_cntx_0_mux_sel0 => [:thr0_cntx_0_mux, :sel0]
  port :thr0_cntx_0_mux_din1 => [:thr0_cntx_0_mux, :din1]
  port :thr0_cntx_0_mux_sel1 => [:thr0_cntx_0_mux, :sel1]
  port [:thr0_cntx_0_mux, :dout] => :thr0_cntx_0_mux_dout

  instance :thr0_cntx_1_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr0_cntx_1_mux_din0 => [:thr0_cntx_1_mux, :din0]
  port :thr0_cntx_1_mux_sel0 => [:thr0_cntx_1_mux, :sel0]
  port :thr0_cntx_1_mux_din1 => [:thr0_cntx_1_mux, :din1]
  port :thr0_cntx_1_mux_sel1 => [:thr0_cntx_1_mux, :sel1]
  port [:thr0_cntx_1_mux, :dout] => :thr0_cntx_1_mux_dout

  instance :thr1_cntx_0_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr1_cntx_0_mux_din0 => [:thr1_cntx_0_mux, :din0]
  port :thr1_cntx_0_mux_sel0 => [:thr1_cntx_0_mux, :sel0]
  port :thr1_cntx_0_mux_din1 => [:thr1_cntx_0_mux, :din1]
  port :thr1_cntx_0_mux_sel1 => [:thr1_cntx_0_mux, :sel1]
  port [:thr1_cntx_0_mux, :dout] => :thr1_cntx_0_mux_dout

  instance :thr1_cntx_1_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr1_cntx_1_mux_din0 => [:thr1_cntx_1_mux, :din0]
  port :thr1_cntx_1_mux_sel0 => [:thr1_cntx_1_mux, :sel0]
  port :thr1_cntx_1_mux_din1 => [:thr1_cntx_1_mux, :din1]
  port :thr1_cntx_1_mux_sel1 => [:thr1_cntx_1_mux, :sel1]
  port [:thr1_cntx_1_mux, :dout] => :thr1_cntx_1_mux_dout

  instance :thr2_cntx_0_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr2_cntx_0_mux_din0 => [:thr2_cntx_0_mux, :din0]
  port :thr2_cntx_0_mux_sel0 => [:thr2_cntx_0_mux, :sel0]
  port :thr2_cntx_0_mux_din1 => [:thr2_cntx_0_mux, :din1]
  port :thr2_cntx_0_mux_sel1 => [:thr2_cntx_0_mux, :sel1]
  port [:thr2_cntx_0_mux, :dout] => :thr2_cntx_0_mux_dout

  instance :thr2_cntx_1_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr2_cntx_1_mux_din0 => [:thr2_cntx_1_mux, :din0]
  port :thr2_cntx_1_mux_sel0 => [:thr2_cntx_1_mux, :sel0]
  port :thr2_cntx_1_mux_din1 => [:thr2_cntx_1_mux, :din1]
  port :thr2_cntx_1_mux_sel1 => [:thr2_cntx_1_mux, :sel1]
  port [:thr2_cntx_1_mux, :dout] => :thr2_cntx_1_mux_dout

  instance :thr3_cntx_0_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr3_cntx_0_mux_din0 => [:thr3_cntx_0_mux, :din0]
  port :thr3_cntx_0_mux_sel0 => [:thr3_cntx_0_mux, :sel0]
  port :thr3_cntx_0_mux_din1 => [:thr3_cntx_0_mux, :din1]
  port :thr3_cntx_0_mux_sel1 => [:thr3_cntx_0_mux, :sel1]
  port [:thr3_cntx_0_mux, :dout] => :thr3_cntx_0_mux_dout

  instance :thr3_cntx_1_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr3_cntx_1_mux_din0 => [:thr3_cntx_1_mux, :din0]
  port :thr3_cntx_1_mux_sel0 => [:thr3_cntx_1_mux, :sel0]
  port :thr3_cntx_1_mux_din1 => [:thr3_cntx_1_mux, :din1]
  port :thr3_cntx_1_mux_sel1 => [:thr3_cntx_1_mux, :sel1]
  port [:thr3_cntx_1_mux, :dout] => :thr3_cntx_1_mux_dout

  instance :thr4_cntx_0_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr4_cntx_0_mux_din0 => [:thr4_cntx_0_mux, :din0]
  port :thr4_cntx_0_mux_sel0 => [:thr4_cntx_0_mux, :sel0]
  port :thr4_cntx_0_mux_din1 => [:thr4_cntx_0_mux, :din1]
  port :thr4_cntx_0_mux_sel1 => [:thr4_cntx_0_mux, :sel1]
  port [:thr4_cntx_0_mux, :dout] => :thr4_cntx_0_mux_dout

  instance :thr4_cntx_1_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr4_cntx_1_mux_din0 => [:thr4_cntx_1_mux, :din0]
  port :thr4_cntx_1_mux_sel0 => [:thr4_cntx_1_mux, :sel0]
  port :thr4_cntx_1_mux_din1 => [:thr4_cntx_1_mux, :din1]
  port :thr4_cntx_1_mux_sel1 => [:thr4_cntx_1_mux, :sel1]
  port [:thr4_cntx_1_mux, :dout] => :thr4_cntx_1_mux_dout

  instance :thr5_cntx_0_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr5_cntx_0_mux_din0 => [:thr5_cntx_0_mux, :din0]
  port :thr5_cntx_0_mux_sel0 => [:thr5_cntx_0_mux, :sel0]
  port :thr5_cntx_0_mux_din1 => [:thr5_cntx_0_mux, :din1]
  port :thr5_cntx_0_mux_sel1 => [:thr5_cntx_0_mux, :sel1]
  port [:thr5_cntx_0_mux, :dout] => :thr5_cntx_0_mux_dout

  instance :thr5_cntx_1_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr5_cntx_1_mux_din0 => [:thr5_cntx_1_mux, :din0]
  port :thr5_cntx_1_mux_sel0 => [:thr5_cntx_1_mux, :sel0]
  port :thr5_cntx_1_mux_din1 => [:thr5_cntx_1_mux, :din1]
  port :thr5_cntx_1_mux_sel1 => [:thr5_cntx_1_mux, :sel1]
  port [:thr5_cntx_1_mux, :dout] => :thr5_cntx_1_mux_dout

  instance :thr6_cntx_0_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr6_cntx_0_mux_din0 => [:thr6_cntx_0_mux, :din0]
  port :thr6_cntx_0_mux_sel0 => [:thr6_cntx_0_mux, :sel0]
  port :thr6_cntx_0_mux_din1 => [:thr6_cntx_0_mux, :din1]
  port :thr6_cntx_0_mux_sel1 => [:thr6_cntx_0_mux, :sel1]
  port [:thr6_cntx_0_mux, :dout] => :thr6_cntx_0_mux_dout

  instance :thr6_cntx_1_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr6_cntx_1_mux_din0 => [:thr6_cntx_1_mux, :din0]
  port :thr6_cntx_1_mux_sel0 => [:thr6_cntx_1_mux, :sel0]
  port :thr6_cntx_1_mux_din1 => [:thr6_cntx_1_mux, :din1]
  port :thr6_cntx_1_mux_sel1 => [:thr6_cntx_1_mux, :sel1]
  port [:thr6_cntx_1_mux, :dout] => :thr6_cntx_1_mux_dout

  instance :thr7_cntx_0_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr7_cntx_0_mux_din0 => [:thr7_cntx_0_mux, :din0]
  port :thr7_cntx_0_mux_sel0 => [:thr7_cntx_0_mux, :sel0]
  port :thr7_cntx_0_mux_din1 => [:thr7_cntx_0_mux, :din1]
  port :thr7_cntx_0_mux_sel1 => [:thr7_cntx_0_mux, :sel1]
  port [:thr7_cntx_0_mux, :dout] => :thr7_cntx_0_mux_dout

  instance :thr7_cntx_1_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts2Stack14cWidth14
  port :thr7_cntx_1_mux_din0 => [:thr7_cntx_1_mux, :din0]
  port :thr7_cntx_1_mux_sel0 => [:thr7_cntx_1_mux, :sel0]
  port :thr7_cntx_1_mux_din1 => [:thr7_cntx_1_mux, :din1]
  port :thr7_cntx_1_mux_sel1 => [:thr7_cntx_1_mux, :sel1]
  port [:thr7_cntx_1_mux, :dout] => :thr7_cntx_1_mux_dout

  instance :thr0_cntx_0_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr0_cnxt_0_data => [:thr0_cntx_0_reg, :din]
  port :l2clk => [:thr0_cntx_0_reg, :clk]
  port :thr0_cntx_0_reg_en => [:thr0_cntx_0_reg, :en]
  port :se => [:thr0_cntx_0_reg, :se]
  port :thr0_cntx_0_reg_wmr_scanin => [:thr0_cntx_0_reg, :scan_in]
  port :spc_aclk_wmr => [:thr0_cntx_0_reg, :siclk]
  port :soclk => [:thr0_cntx_0_reg, :soclk]
  port :pce_ov => [:thr0_cntx_0_reg, :pce_ov]
  port :stop => [:thr0_cntx_0_reg, :stop]
  port [:thr0_cntx_0_reg, :dout] => :thr0_cntx_0_reg_dout
  port [:thr0_cntx_0_reg, :scan_out] => :thr0_cntx_0_reg_wmr_scanout

  instance :gt_z_nand, IfuFtuCtxDpNandMacroPorts2Stack14cWidth8
  port :gt_t_zero => [:gt_z_nand, :din0]
  port :gt_z_nand_din1 => [:gt_z_nand, :din1]
  port [:gt_z_nand, :dout] => :gt_z_nand_dout

  instance :thr0_cntx_0_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr0_cntx_0_and_din0 => [:thr0_cntx_0_and, :din0]
  port :thr0_cntx_0_and_din1 => [:thr0_cntx_0_and, :din1]
  port [:thr0_cntx_0_and, :dout] => :thr0_cntx_0_and_dout

  instance :thr0_cntx_1_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr0_cnxt_1_data => [:thr0_cntx_1_reg, :din]
  port :l2clk => [:thr0_cntx_1_reg, :clk]
  port :thr0_cntx_1_reg_en => [:thr0_cntx_1_reg, :en]
  port :se => [:thr0_cntx_1_reg, :se]
  port :thr0_cntx_1_reg_wmr_scanin => [:thr0_cntx_1_reg, :scan_in]
  port :spc_aclk_wmr => [:thr0_cntx_1_reg, :siclk]
  port :soclk => [:thr0_cntx_1_reg, :soclk]
  port :pce_ov => [:thr0_cntx_1_reg, :pce_ov]
  port :stop => [:thr0_cntx_1_reg, :stop]
  port [:thr0_cntx_1_reg, :dout] => :thr0_cntx_1_reg_dout
  port [:thr0_cntx_1_reg, :scan_out] => :thr0_cntx_1_reg_wmr_scanout

  instance :thr0_cntx_1_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr0_cntx_1_and_din0 => [:thr0_cntx_1_and, :din0]
  port :thr0_cntx_1_and_din1 => [:thr0_cntx_1_and, :din1]
  port [:thr0_cntx_1_and, :dout] => :thr0_cntx_1_and_dout

  instance :thr1_cntx_0_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr1_cnxt_0_data => [:thr1_cntx_0_reg, :din]
  port :l2clk => [:thr1_cntx_0_reg, :clk]
  port :thr1_cntx_0_reg_en => [:thr1_cntx_0_reg, :en]
  port :se => [:thr1_cntx_0_reg, :se]
  port :thr1_cntx_0_reg_wmr_scanin => [:thr1_cntx_0_reg, :scan_in]
  port :spc_aclk_wmr => [:thr1_cntx_0_reg, :siclk]
  port :soclk => [:thr1_cntx_0_reg, :soclk]
  port :pce_ov => [:thr1_cntx_0_reg, :pce_ov]
  port :stop => [:thr1_cntx_0_reg, :stop]
  port [:thr1_cntx_0_reg, :dout] => :thr1_cntx_0_reg_dout
  port [:thr1_cntx_0_reg, :scan_out] => :thr1_cntx_0_reg_wmr_scanout

  instance :thr1_cntx_0_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr1_cntx_0_and_din0 => [:thr1_cntx_0_and, :din0]
  port :thr1_cntx_0_and_din1 => [:thr1_cntx_0_and, :din1]
  port [:thr1_cntx_0_and, :dout] => :thr1_cntx_0_and_dout

  instance :thr1_cntx_1_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr1_cnxt_1_data => [:thr1_cntx_1_reg, :din]
  port :l2clk => [:thr1_cntx_1_reg, :clk]
  port :thr1_cntx_1_reg_en => [:thr1_cntx_1_reg, :en]
  port :se => [:thr1_cntx_1_reg, :se]
  port :thr1_cntx_1_reg_wmr_scanin => [:thr1_cntx_1_reg, :scan_in]
  port :spc_aclk_wmr => [:thr1_cntx_1_reg, :siclk]
  port :soclk => [:thr1_cntx_1_reg, :soclk]
  port :pce_ov => [:thr1_cntx_1_reg, :pce_ov]
  port :stop => [:thr1_cntx_1_reg, :stop]
  port [:thr1_cntx_1_reg, :dout] => :thr1_cntx_1_reg_dout
  port [:thr1_cntx_1_reg, :scan_out] => :thr1_cntx_1_reg_wmr_scanout

  instance :thr1_cntx_1_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr1_cntx_1_and_din0 => [:thr1_cntx_1_and, :din0]
  port :thr1_cntx_1_and_din1 => [:thr1_cntx_1_and, :din1]
  port [:thr1_cntx_1_and, :dout] => :thr1_cntx_1_and_dout

  instance :thr2_cntx_0_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr2_cnxt_0_data => [:thr2_cntx_0_reg, :din]
  port :l2clk => [:thr2_cntx_0_reg, :clk]
  port :thr2_cntx_0_reg_en => [:thr2_cntx_0_reg, :en]
  port :se => [:thr2_cntx_0_reg, :se]
  port :thr2_cntx_0_reg_wmr_scanin => [:thr2_cntx_0_reg, :scan_in]
  port :spc_aclk_wmr => [:thr2_cntx_0_reg, :siclk]
  port :soclk => [:thr2_cntx_0_reg, :soclk]
  port :pce_ov => [:thr2_cntx_0_reg, :pce_ov]
  port :stop => [:thr2_cntx_0_reg, :stop]
  port [:thr2_cntx_0_reg, :dout] => :thr2_cntx_0_reg_dout
  port [:thr2_cntx_0_reg, :scan_out] => :thr2_cntx_0_reg_wmr_scanout

  instance :thr2_cntx_0_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr2_cntx_0_and_din0 => [:thr2_cntx_0_and, :din0]
  port :thr2_cntx_0_and_din1 => [:thr2_cntx_0_and, :din1]
  port [:thr2_cntx_0_and, :dout] => :thr2_cntx_0_and_dout

  instance :thr2_cntx_1_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr2_cnxt_1_data => [:thr2_cntx_1_reg, :din]
  port :l2clk => [:thr2_cntx_1_reg, :clk]
  port :thr2_cntx_1_reg_en => [:thr2_cntx_1_reg, :en]
  port :se => [:thr2_cntx_1_reg, :se]
  port :thr2_cntx_1_reg_wmr_scanin => [:thr2_cntx_1_reg, :scan_in]
  port :spc_aclk_wmr => [:thr2_cntx_1_reg, :siclk]
  port :soclk => [:thr2_cntx_1_reg, :soclk]
  port :pce_ov => [:thr2_cntx_1_reg, :pce_ov]
  port :stop => [:thr2_cntx_1_reg, :stop]
  port [:thr2_cntx_1_reg, :dout] => :thr2_cntx_1_reg_dout
  port [:thr2_cntx_1_reg, :scan_out] => :thr2_cntx_1_reg_wmr_scanout

  instance :thr2_cntx_1_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr2_cntx_1_and_din0 => [:thr2_cntx_1_and, :din0]
  port :thr2_cntx_1_and_din1 => [:thr2_cntx_1_and, :din1]
  port [:thr2_cntx_1_and, :dout] => :thr2_cntx_1_and_dout

  instance :thr3_cntx_0_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr3_cnxt_0_data => [:thr3_cntx_0_reg, :din]
  port :l2clk => [:thr3_cntx_0_reg, :clk]
  port :thr3_cntx_0_reg_en => [:thr3_cntx_0_reg, :en]
  port :se => [:thr3_cntx_0_reg, :se]
  port :thr3_cntx_0_reg_wmr_scanin => [:thr3_cntx_0_reg, :scan_in]
  port :spc_aclk_wmr => [:thr3_cntx_0_reg, :siclk]
  port :soclk => [:thr3_cntx_0_reg, :soclk]
  port :pce_ov => [:thr3_cntx_0_reg, :pce_ov]
  port :stop => [:thr3_cntx_0_reg, :stop]
  port [:thr3_cntx_0_reg, :dout] => :thr3_cntx_0_reg_dout
  port [:thr3_cntx_0_reg, :scan_out] => :thr3_cntx_0_reg_wmr_scanout

  instance :thr3_cntx_0_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr3_cntx_0_and_din0 => [:thr3_cntx_0_and, :din0]
  port :thr3_cntx_0_and_din1 => [:thr3_cntx_0_and, :din1]
  port [:thr3_cntx_0_and, :dout] => :thr3_cntx_0_and_dout

  instance :thr3_cntx_1_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr3_cnxt_1_data => [:thr3_cntx_1_reg, :din]
  port :l2clk => [:thr3_cntx_1_reg, :clk]
  port :thr3_cntx_1_reg_en => [:thr3_cntx_1_reg, :en]
  port :se => [:thr3_cntx_1_reg, :se]
  port :thr3_cntx_1_reg_wmr_scanin => [:thr3_cntx_1_reg, :scan_in]
  port :spc_aclk_wmr => [:thr3_cntx_1_reg, :siclk]
  port :soclk => [:thr3_cntx_1_reg, :soclk]
  port :pce_ov => [:thr3_cntx_1_reg, :pce_ov]
  port :stop => [:thr3_cntx_1_reg, :stop]
  port [:thr3_cntx_1_reg, :dout] => :thr3_cntx_1_reg_dout
  port [:thr3_cntx_1_reg, :scan_out] => :thr3_cntx_1_reg_wmr_scanout

  instance :thr3_cntx_1_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr3_cntx_1_and_din0 => [:thr3_cntx_1_and, :din0]
  port :thr3_cntx_1_and_din1 => [:thr3_cntx_1_and, :din1]
  port [:thr3_cntx_1_and, :dout] => :thr3_cntx_1_and_dout

  instance :thr4_cntx_0_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr4_cnxt_0_data => [:thr4_cntx_0_reg, :din]
  port :l2clk => [:thr4_cntx_0_reg, :clk]
  port :thr4_cntx_0_reg_en => [:thr4_cntx_0_reg, :en]
  port :se => [:thr4_cntx_0_reg, :se]
  port :thr4_cntx_0_reg_wmr_scanin => [:thr4_cntx_0_reg, :scan_in]
  port :spc_aclk_wmr => [:thr4_cntx_0_reg, :siclk]
  port :soclk => [:thr4_cntx_0_reg, :soclk]
  port :pce_ov => [:thr4_cntx_0_reg, :pce_ov]
  port :stop => [:thr4_cntx_0_reg, :stop]
  port [:thr4_cntx_0_reg, :dout] => :thr4_cntx_0_reg_dout
  port [:thr4_cntx_0_reg, :scan_out] => :thr4_cntx_0_reg_wmr_scanout

  instance :thr4_cntx_0_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr4_cntx_0_and_din0 => [:thr4_cntx_0_and, :din0]
  port :thr4_cntx_0_and_din1 => [:thr4_cntx_0_and, :din1]
  port [:thr4_cntx_0_and, :dout] => :thr4_cntx_0_and_dout

  instance :thr4_cntx_1_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr4_cnxt_1_data => [:thr4_cntx_1_reg, :din]
  port :l2clk => [:thr4_cntx_1_reg, :clk]
  port :thr4_cntx_1_reg_en => [:thr4_cntx_1_reg, :en]
  port :se => [:thr4_cntx_1_reg, :se]
  port :thr4_cntx_1_reg_wmr_scanin => [:thr4_cntx_1_reg, :scan_in]
  port :spc_aclk_wmr => [:thr4_cntx_1_reg, :siclk]
  port :soclk => [:thr4_cntx_1_reg, :soclk]
  port :pce_ov => [:thr4_cntx_1_reg, :pce_ov]
  port :stop => [:thr4_cntx_1_reg, :stop]
  port [:thr4_cntx_1_reg, :dout] => :thr4_cntx_1_reg_dout
  port [:thr4_cntx_1_reg, :scan_out] => :thr4_cntx_1_reg_wmr_scanout

  instance :thr4_cntx_1_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr4_cntx_1_and_din0 => [:thr4_cntx_1_and, :din0]
  port :thr4_cntx_1_and_din1 => [:thr4_cntx_1_and, :din1]
  port [:thr4_cntx_1_and, :dout] => :thr4_cntx_1_and_dout

  instance :thr5_cntx_0_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr5_cnxt_0_data => [:thr5_cntx_0_reg, :din]
  port :l2clk => [:thr5_cntx_0_reg, :clk]
  port :thr5_cntx_0_reg_en => [:thr5_cntx_0_reg, :en]
  port :se => [:thr5_cntx_0_reg, :se]
  port :thr5_cntx_0_reg_wmr_scanin => [:thr5_cntx_0_reg, :scan_in]
  port :spc_aclk_wmr => [:thr5_cntx_0_reg, :siclk]
  port :soclk => [:thr5_cntx_0_reg, :soclk]
  port :pce_ov => [:thr5_cntx_0_reg, :pce_ov]
  port :stop => [:thr5_cntx_0_reg, :stop]
  port [:thr5_cntx_0_reg, :dout] => :thr5_cntx_0_reg_dout
  port [:thr5_cntx_0_reg, :scan_out] => :thr5_cntx_0_reg_wmr_scanout

  instance :thr5_cntx_0_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr5_cntx_0_and_din0 => [:thr5_cntx_0_and, :din0]
  port :thr5_cntx_0_and_din1 => [:thr5_cntx_0_and, :din1]
  port [:thr5_cntx_0_and, :dout] => :thr5_cntx_0_and_dout

  instance :thr5_cntx_1_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr5_cnxt_1_data => [:thr5_cntx_1_reg, :din]
  port :l2clk => [:thr5_cntx_1_reg, :clk]
  port :thr5_cntx_1_reg_en => [:thr5_cntx_1_reg, :en]
  port :se => [:thr5_cntx_1_reg, :se]
  port :thr5_cntx_1_reg_wmr_scanin => [:thr5_cntx_1_reg, :scan_in]
  port :spc_aclk_wmr => [:thr5_cntx_1_reg, :siclk]
  port :soclk => [:thr5_cntx_1_reg, :soclk]
  port :pce_ov => [:thr5_cntx_1_reg, :pce_ov]
  port :stop => [:thr5_cntx_1_reg, :stop]
  port [:thr5_cntx_1_reg, :dout] => :thr5_cntx_1_reg_dout
  port [:thr5_cntx_1_reg, :scan_out] => :thr5_cntx_1_reg_wmr_scanout

  instance :thr5_cntx_1_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr5_cntx_1_and_din0 => [:thr5_cntx_1_and, :din0]
  port :thr5_cntx_1_and_din1 => [:thr5_cntx_1_and, :din1]
  port [:thr5_cntx_1_and, :dout] => :thr5_cntx_1_and_dout

  instance :thr6_cntx_0_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr6_cnxt_0_data => [:thr6_cntx_0_reg, :din]
  port :l2clk => [:thr6_cntx_0_reg, :clk]
  port :thr6_cntx_0_reg_en => [:thr6_cntx_0_reg, :en]
  port :se => [:thr6_cntx_0_reg, :se]
  port :thr6_cntx_0_reg_wmr_scanin => [:thr6_cntx_0_reg, :scan_in]
  port :spc_aclk_wmr => [:thr6_cntx_0_reg, :siclk]
  port :soclk => [:thr6_cntx_0_reg, :soclk]
  port :pce_ov => [:thr6_cntx_0_reg, :pce_ov]
  port :stop => [:thr6_cntx_0_reg, :stop]
  port [:thr6_cntx_0_reg, :dout] => :thr6_cntx_0_reg_dout
  port [:thr6_cntx_0_reg, :scan_out] => :thr6_cntx_0_reg_wmr_scanout

  instance :thr6_cntx_0_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr6_cntx_0_and_din0 => [:thr6_cntx_0_and, :din0]
  port :thr6_cntx_0_and_din1 => [:thr6_cntx_0_and, :din1]
  port [:thr6_cntx_0_and, :dout] => :thr6_cntx_0_and_dout

  instance :thr6_cntx_1_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr6_cnxt_1_data => [:thr6_cntx_1_reg, :din]
  port :l2clk => [:thr6_cntx_1_reg, :clk]
  port :thr6_cntx_1_reg_en => [:thr6_cntx_1_reg, :en]
  port :se => [:thr6_cntx_1_reg, :se]
  port :thr6_cntx_1_reg_wmr_scanin => [:thr6_cntx_1_reg, :scan_in]
  port :spc_aclk_wmr => [:thr6_cntx_1_reg, :siclk]
  port :soclk => [:thr6_cntx_1_reg, :soclk]
  port :pce_ov => [:thr6_cntx_1_reg, :pce_ov]
  port :stop => [:thr6_cntx_1_reg, :stop]
  port [:thr6_cntx_1_reg, :dout] => :thr6_cntx_1_reg_dout
  port [:thr6_cntx_1_reg, :scan_out] => :thr6_cntx_1_reg_wmr_scanout

  instance :thr6_cntx_1_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr6_cntx_1_and_din0 => [:thr6_cntx_1_and, :din0]
  port :thr6_cntx_1_and_din1 => [:thr6_cntx_1_and, :din1]
  port [:thr6_cntx_1_and, :dout] => :thr6_cntx_1_and_dout

  instance :thr7_cntx_0_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr7_cnxt_0_data => [:thr7_cntx_0_reg, :din]
  port :l2clk => [:thr7_cntx_0_reg, :clk]
  port :thr7_cntx_0_reg_en => [:thr7_cntx_0_reg, :en]
  port :se => [:thr7_cntx_0_reg, :se]
  port :thr7_cntx_0_reg_wmr_scanin => [:thr7_cntx_0_reg, :scan_in]
  port :spc_aclk_wmr => [:thr7_cntx_0_reg, :siclk]
  port :soclk => [:thr7_cntx_0_reg, :soclk]
  port :pce_ov => [:thr7_cntx_0_reg, :pce_ov]
  port :stop => [:thr7_cntx_0_reg, :stop]
  port [:thr7_cntx_0_reg, :dout] => :thr7_cntx_0_reg_dout
  port [:thr7_cntx_0_reg, :scan_out] => :thr7_cntx_0_reg_wmr_scanout

  instance :thr7_cntx_0_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr7_cntx_0_and_din0 => [:thr7_cntx_0_and, :din0]
  port :thr7_cntx_0_and_din1 => [:thr7_cntx_0_and, :din1]
  port [:thr7_cntx_0_and, :dout] => :thr7_cntx_0_and_dout

  instance :thr7_cntx_1_reg, IfuFtuCtxDpMsffMacroStack14cWidth14
  port :next_thr7_cnxt_1_data => [:thr7_cntx_1_reg, :din]
  port :l2clk => [:thr7_cntx_1_reg, :clk]
  port :thr7_cntx_1_reg_en => [:thr7_cntx_1_reg, :en]
  port :se => [:thr7_cntx_1_reg, :se]
  port :thr7_cntx_1_reg_wmr_scanin => [:thr7_cntx_1_reg, :scan_in]
  port :spc_aclk_wmr => [:thr7_cntx_1_reg, :siclk]
  port :soclk => [:thr7_cntx_1_reg, :soclk]
  port :pce_ov => [:thr7_cntx_1_reg, :pce_ov]
  port :stop => [:thr7_cntx_1_reg, :stop]
  port [:thr7_cntx_1_reg, :dout] => :thr7_cntx_1_reg_dout
  port [:thr7_cntx_1_reg, :scan_out] => :thr7_cntx_1_reg_wmr_scanout

  instance :thr7_cntx_1_and, IfuFtuCtxDpAndMacroPorts2Stack14cWidth13
  port :thr7_cntx_1_and_din0 => [:thr7_cntx_1_and, :din0]
  port :thr7_cntx_1_and_din1 => [:thr7_cntx_1_and, :din1]
  port [:thr7_cntx_1_and, :dout] => :thr7_cntx_1_and_dout

  instance :curr_cntx_0_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts8Stack14cWidth13
  port :thr0_cntx_0_q => [:curr_cntx_0_mux, :din0]
  port :curr_cntx_0_mux_sel0 => [:curr_cntx_0_mux, :sel0]
  port :thr1_cntx_0_q => [:curr_cntx_0_mux, :din1]
  port :curr_cntx_0_mux_sel1 => [:curr_cntx_0_mux, :sel1]
  port :thr2_cntx_0_q => [:curr_cntx_0_mux, :din2]
  port :curr_cntx_0_mux_sel2 => [:curr_cntx_0_mux, :sel2]
  port :thr3_cntx_0_q => [:curr_cntx_0_mux, :din3]
  port :curr_cntx_0_mux_sel3 => [:curr_cntx_0_mux, :sel3]
  port :thr4_cntx_0_q => [:curr_cntx_0_mux, :din4]
  port :curr_cntx_0_mux_sel4 => [:curr_cntx_0_mux, :sel4]
  port :thr5_cntx_0_q => [:curr_cntx_0_mux, :din5]
  port :curr_cntx_0_mux_sel5 => [:curr_cntx_0_mux, :sel5]
  port :thr6_cntx_0_q => [:curr_cntx_0_mux, :din6]
  port :curr_cntx_0_mux_sel6 => [:curr_cntx_0_mux, :sel6]
  port :thr7_cntx_0_q => [:curr_cntx_0_mux, :din7]
  port :curr_cntx_0_mux_sel7 => [:curr_cntx_0_mux, :sel7]
  port [:curr_cntx_0_mux, :dout] => :curr_cntx_0_mux_dout

  instance :curr_cntx_0_buff, IfuFtuCtxDpBuffMacroStack14cWidth13
  port :ctx_curr_cntx_0_to_buf => [:curr_cntx_0_buff, :din]
  port [:curr_cntx_0_buff, :dout] => :curr_cntx_0_buff_dout

  instance :curr_cntx_1_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts8Stack14cWidth13
  port :thr0_cntx_1_q => [:curr_cntx_1_mux, :din0]
  port :curr_cntx_1_mux_sel0 => [:curr_cntx_1_mux, :sel0]
  port :thr1_cntx_1_q => [:curr_cntx_1_mux, :din1]
  port :curr_cntx_1_mux_sel1 => [:curr_cntx_1_mux, :sel1]
  port :thr2_cntx_1_q => [:curr_cntx_1_mux, :din2]
  port :curr_cntx_1_mux_sel2 => [:curr_cntx_1_mux, :sel2]
  port :thr3_cntx_1_q => [:curr_cntx_1_mux, :din3]
  port :curr_cntx_1_mux_sel3 => [:curr_cntx_1_mux, :sel3]
  port :thr4_cntx_1_q => [:curr_cntx_1_mux, :din4]
  port :curr_cntx_1_mux_sel4 => [:curr_cntx_1_mux, :sel4]
  port :thr5_cntx_1_q => [:curr_cntx_1_mux, :din5]
  port :curr_cntx_1_mux_sel5 => [:curr_cntx_1_mux, :sel5]
  port :thr6_cntx_1_q => [:curr_cntx_1_mux, :din6]
  port :curr_cntx_1_mux_sel6 => [:curr_cntx_1_mux, :sel6]
  port :thr7_cntx_1_q => [:curr_cntx_1_mux, :din7]
  port :curr_cntx_1_mux_sel7 => [:curr_cntx_1_mux, :sel7]
  port [:curr_cntx_1_mux, :dout] => :curr_cntx_1_mux_dout

  instance :curr_cntx_1_buff, IfuFtuCtxDpBuffMacroStack14cWidth13
  port :ctx_curr_cntx_1_to_buf => [:curr_cntx_1_buff, :din]
  port [:curr_cntx_1_buff, :dout] => :curr_cntx_1_buff_dout

  instance :cntx_0_to_write_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts8Stack14cWidth14
  port :thr0_cntx_0 => [:cntx_0_to_write_mux, :din0]
  port :cntx_0_to_write_mux_sel0 => [:cntx_0_to_write_mux, :sel0]
  port :thr1_cntx_0 => [:cntx_0_to_write_mux, :din1]
  port :cntx_0_to_write_mux_sel1 => [:cntx_0_to_write_mux, :sel1]
  port :thr2_cntx_0 => [:cntx_0_to_write_mux, :din2]
  port :cntx_0_to_write_mux_sel2 => [:cntx_0_to_write_mux, :sel2]
  port :thr3_cntx_0 => [:cntx_0_to_write_mux, :din3]
  port :cntx_0_to_write_mux_sel3 => [:cntx_0_to_write_mux, :sel3]
  port :thr4_cntx_0 => [:cntx_0_to_write_mux, :din4]
  port :cntx_0_to_write_mux_sel4 => [:cntx_0_to_write_mux, :sel4]
  port :thr5_cntx_0 => [:cntx_0_to_write_mux, :din5]
  port :cntx_0_to_write_mux_sel5 => [:cntx_0_to_write_mux, :sel5]
  port :thr6_cntx_0 => [:cntx_0_to_write_mux, :din6]
  port :cntx_0_to_write_mux_sel6 => [:cntx_0_to_write_mux, :sel6]
  port :thr7_cntx_0 => [:cntx_0_to_write_mux, :din7]
  port :cntx_0_to_write_mux_sel7 => [:cntx_0_to_write_mux, :sel7]
  port [:cntx_0_to_write_mux, :dout] => :cntx_0_to_write_mux_dout

  instance :cntx_0_to_write_buf, IfuFtuCtxDpBuffMacroStack14cWidth14
  port :ctx_cntx_0_to_write_to_buf => [:cntx_0_to_write_buf, :din]
  port [:cntx_0_to_write_buf, :dout] => :cntx_0_to_write_buf_dout

  instance :cntx_1_to_write_mux, IfuFtuCtxDpMuxMacroMuxAonpePorts8Stack14cWidth14
  port :thr0_cntx_1 => [:cntx_1_to_write_mux, :din0]
  port :cntx_1_to_write_mux_sel0 => [:cntx_1_to_write_mux, :sel0]
  port :thr1_cntx_1 => [:cntx_1_to_write_mux, :din1]
  port :cntx_1_to_write_mux_sel1 => [:cntx_1_to_write_mux, :sel1]
  port :thr2_cntx_1 => [:cntx_1_to_write_mux, :din2]
  port :cntx_1_to_write_mux_sel2 => [:cntx_1_to_write_mux, :sel2]
  port :thr3_cntx_1 => [:cntx_1_to_write_mux, :din3]
  port :cntx_1_to_write_mux_sel3 => [:cntx_1_to_write_mux, :sel3]
  port :thr4_cntx_1 => [:cntx_1_to_write_mux, :din4]
  port :cntx_1_to_write_mux_sel4 => [:cntx_1_to_write_mux, :sel4]
  port :thr5_cntx_1 => [:cntx_1_to_write_mux, :din5]
  port :cntx_1_to_write_mux_sel5 => [:cntx_1_to_write_mux, :sel5]
  port :thr6_cntx_1 => [:cntx_1_to_write_mux, :din6]
  port :cntx_1_to_write_mux_sel6 => [:cntx_1_to_write_mux, :sel6]
  port :thr7_cntx_1 => [:cntx_1_to_write_mux, :din7]
  port :cntx_1_to_write_mux_sel7 => [:cntx_1_to_write_mux, :sel7]
  port [:cntx_1_to_write_mux, :dout] => :cntx_1_to_write_mux_dout

  instance :cntx_1_to_write_buf, IfuFtuCtxDpBuffMacroStack14cWidth14
  port :ctx_cntx_1_to_write_to_buf => [:cntx_1_to_write_buf, :din]
  port [:cntx_1_to_write_buf, :dout] => :cntx_1_to_write_buf_dout

  behavior do
    stop <= lit(0, width: 1)
    tlu_tl_gt_0_reg_scanin <= scan_in
    lsu_ifu_data_reg_scanin <= tlu_tl_gt_0_reg_scanout
    scan_out <= lsu_ifu_data_reg_scanout
    thr0_cntx_0_reg_wmr_scanin <= wmr_scan_in
    thr0_cntx_1_reg_wmr_scanin <= thr0_cntx_0_reg_wmr_scanout
    thr1_cntx_0_reg_wmr_scanin <= thr0_cntx_1_reg_wmr_scanout
    thr1_cntx_1_reg_wmr_scanin <= thr1_cntx_0_reg_wmr_scanout
    thr2_cntx_0_reg_wmr_scanin <= thr1_cntx_1_reg_wmr_scanout
    thr2_cntx_1_reg_wmr_scanin <= thr2_cntx_0_reg_wmr_scanout
    thr3_cntx_0_reg_wmr_scanin <= thr2_cntx_1_reg_wmr_scanout
    thr3_cntx_1_reg_wmr_scanin <= thr3_cntx_0_reg_wmr_scanout
    thr4_cntx_0_reg_wmr_scanin <= thr3_cntx_1_reg_wmr_scanout
    thr4_cntx_1_reg_wmr_scanin <= thr4_cntx_0_reg_wmr_scanout
    thr5_cntx_0_reg_wmr_scanin <= thr4_cntx_1_reg_wmr_scanout
    thr5_cntx_1_reg_wmr_scanin <= thr5_cntx_0_reg_wmr_scanout
    thr6_cntx_0_reg_wmr_scanin <= thr5_cntx_1_reg_wmr_scanout
    thr6_cntx_1_reg_wmr_scanin <= thr6_cntx_0_reg_wmr_scanout
    thr7_cntx_0_reg_wmr_scanin <= thr6_cntx_1_reg_wmr_scanout
    thr7_cntx_1_reg_wmr_scanin <= thr7_cntx_0_reg_wmr_scanout
    wmr_scan_out <= thr7_cntx_1_reg_wmr_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    tlu_tl_gt_0_reg_en <= lit(1, width: 1)
    gt_t_zero_to_buf <= tlu_tl_gt_0_reg_dout
    gt_t_zero <= tlu_tl_gt_0_buf_dout
    lsu_ifu_data_reg_en <= lit(1, width: 1)
    ifu_ctx_data_ff <= lsu_ifu_data_reg_dout
    pgen_lsu_ctxt_din <= cat(lit(0, width: 1), ifu_ctx_data_ff, lit(0, width: 2))
    thr0_cntx_0_parity_mux_din1 <= thr0_cntx_0[13]
    thr0_cntx_1_parity_mux_din1 <= thr0_cntx_1[13]
    thr1_cntx_0_parity_mux_din1 <= thr1_cntx_0[13]
    thr1_cntx_1_parity_mux_din1 <= thr1_cntx_1[13]
    thr2_cntx_0_parity_mux_din1 <= thr2_cntx_0[13]
    thr2_cntx_1_parity_mux_din1 <= thr2_cntx_1[13]
    thr3_cntx_0_parity_mux_din1 <= thr3_cntx_0[13]
    thr3_cntx_1_parity_mux_din1 <= thr3_cntx_1[13]
    thr4_cntx_0_parity_mux_din1 <= thr4_cntx_0[13]
    thr4_cntx_1_parity_mux_din1 <= thr4_cntx_1[13]
    thr5_cntx_0_parity_mux_din1 <= thr5_cntx_0[13]
    thr5_cntx_1_parity_mux_din1 <= thr5_cntx_1[13]
    thr6_cntx_0_parity_mux_din1 <= thr6_cntx_0[13]
    thr6_cntx_1_parity_mux_din1 <= thr6_cntx_1[13]
    thr7_cntx_0_parity_mux_din1 <= thr7_cntx_0[13]
    thr7_cntx_1_parity_mux_din1 <= thr7_cntx_1[13]
    thr0_cntx_0_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr0_cntx_0_mux_sel0 <= agc_thr0_cntx_0_sel[0]
    thr0_cntx_0_mux_din1 <= cat(thr0_prty_ctx_0, thr0_cntx_0[12..0])
    thr0_cntx_0_mux_sel1 <= agc_thr0_cntx_0_sel[1]
    next_thr0_cnxt_0_data <= thr0_cntx_0_mux_dout
    thr0_cntx_1_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr0_cntx_1_mux_sel0 <= agc_thr0_cntx_1_sel[0]
    thr0_cntx_1_mux_din1 <= cat(thr0_prty_ctx_1, thr0_cntx_1[12..0])
    thr0_cntx_1_mux_sel1 <= agc_thr0_cntx_1_sel[1]
    next_thr0_cnxt_1_data <= thr0_cntx_1_mux_dout
    thr1_cntx_0_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr1_cntx_0_mux_sel0 <= agc_thr1_cntx_0_sel[0]
    thr1_cntx_0_mux_din1 <= cat(thr1_prty_ctx_0, thr1_cntx_0[12..0])
    thr1_cntx_0_mux_sel1 <= agc_thr1_cntx_0_sel[1]
    next_thr1_cnxt_0_data <= thr1_cntx_0_mux_dout
    thr1_cntx_1_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr1_cntx_1_mux_sel0 <= agc_thr1_cntx_1_sel[0]
    thr1_cntx_1_mux_din1 <= cat(thr1_prty_ctx_1, thr1_cntx_1[12..0])
    thr1_cntx_1_mux_sel1 <= agc_thr1_cntx_1_sel[1]
    next_thr1_cnxt_1_data <= thr1_cntx_1_mux_dout
    thr2_cntx_0_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr2_cntx_0_mux_sel0 <= agc_thr2_cntx_0_sel[0]
    thr2_cntx_0_mux_din1 <= cat(thr2_prty_ctx_0, thr2_cntx_0[12..0])
    thr2_cntx_0_mux_sel1 <= agc_thr2_cntx_0_sel[1]
    next_thr2_cnxt_0_data <= thr2_cntx_0_mux_dout
    thr2_cntx_1_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr2_cntx_1_mux_sel0 <= agc_thr2_cntx_1_sel[0]
    thr2_cntx_1_mux_din1 <= cat(thr2_prty_ctx_1, thr2_cntx_1[12..0])
    thr2_cntx_1_mux_sel1 <= agc_thr2_cntx_1_sel[1]
    next_thr2_cnxt_1_data <= thr2_cntx_1_mux_dout
    thr3_cntx_0_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr3_cntx_0_mux_sel0 <= agc_thr3_cntx_0_sel[0]
    thr3_cntx_0_mux_din1 <= cat(thr3_prty_ctx_0, thr3_cntx_0[12..0])
    thr3_cntx_0_mux_sel1 <= agc_thr3_cntx_0_sel[1]
    next_thr3_cnxt_0_data <= thr3_cntx_0_mux_dout
    thr3_cntx_1_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr3_cntx_1_mux_sel0 <= agc_thr3_cntx_1_sel[0]
    thr3_cntx_1_mux_din1 <= cat(thr3_prty_ctx_1, thr3_cntx_1[12..0])
    thr3_cntx_1_mux_sel1 <= agc_thr3_cntx_1_sel[1]
    next_thr3_cnxt_1_data <= thr3_cntx_1_mux_dout
    thr4_cntx_0_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr4_cntx_0_mux_sel0 <= agc_thr4_cntx_0_sel[0]
    thr4_cntx_0_mux_din1 <= cat(thr4_prty_ctx_0, thr4_cntx_0[12..0])
    thr4_cntx_0_mux_sel1 <= agc_thr4_cntx_0_sel[1]
    next_thr4_cnxt_0_data <= thr4_cntx_0_mux_dout
    thr4_cntx_1_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr4_cntx_1_mux_sel0 <= agc_thr4_cntx_1_sel[0]
    thr4_cntx_1_mux_din1 <= cat(thr4_prty_ctx_1, thr4_cntx_1[12..0])
    thr4_cntx_1_mux_sel1 <= agc_thr4_cntx_1_sel[1]
    next_thr4_cnxt_1_data <= thr4_cntx_1_mux_dout
    thr5_cntx_0_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr5_cntx_0_mux_sel0 <= agc_thr5_cntx_0_sel[0]
    thr5_cntx_0_mux_din1 <= cat(thr5_prty_ctx_0, thr5_cntx_0[12..0])
    thr5_cntx_0_mux_sel1 <= agc_thr5_cntx_0_sel[1]
    next_thr5_cnxt_0_data <= thr5_cntx_0_mux_dout
    thr5_cntx_1_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr5_cntx_1_mux_sel0 <= agc_thr5_cntx_1_sel[0]
    thr5_cntx_1_mux_din1 <= cat(thr5_prty_ctx_1, thr5_cntx_1[12..0])
    thr5_cntx_1_mux_sel1 <= agc_thr5_cntx_1_sel[1]
    next_thr5_cnxt_1_data <= thr5_cntx_1_mux_dout
    thr6_cntx_0_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr6_cntx_0_mux_sel0 <= agc_thr6_cntx_0_sel[0]
    thr6_cntx_0_mux_din1 <= cat(thr6_prty_ctx_0, thr6_cntx_0[12..0])
    thr6_cntx_0_mux_sel1 <= agc_thr6_cntx_0_sel[1]
    next_thr6_cnxt_0_data <= thr6_cntx_0_mux_dout
    thr6_cntx_1_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr6_cntx_1_mux_sel0 <= agc_thr6_cntx_1_sel[0]
    thr6_cntx_1_mux_din1 <= cat(thr6_prty_ctx_1, thr6_cntx_1[12..0])
    thr6_cntx_1_mux_sel1 <= agc_thr6_cntx_1_sel[1]
    next_thr6_cnxt_1_data <= thr6_cntx_1_mux_dout
    thr7_cntx_0_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr7_cntx_0_mux_sel0 <= agc_thr7_cntx_0_sel[0]
    thr7_cntx_0_mux_din1 <= cat(thr7_prty_ctx_0, thr7_cntx_0[12..0])
    thr7_cntx_0_mux_sel1 <= agc_thr7_cntx_0_sel[1]
    next_thr7_cnxt_0_data <= thr7_cntx_0_mux_dout
    thr7_cntx_1_mux_din0 <= cat(lit(0, width: 1), lsu_ifu_ctxt_data)
    thr7_cntx_1_mux_sel0 <= agc_thr7_cntx_1_sel[0]
    thr7_cntx_1_mux_din1 <= cat(thr7_prty_ctx_1, thr7_cntx_1[12..0])
    thr7_cntx_1_mux_sel1 <= agc_thr7_cntx_1_sel[1]
    next_thr7_cnxt_1_data <= thr7_cntx_1_mux_dout
    thr0_cntx_0_reg_en <= lit(1, width: 1)
    thr0_cntx_0 <= thr0_cntx_0_reg_dout
    gt_z_nand_din1 <= ftp_itlb_probe_req_l.replicate(8)
    ctx_gt_zero_0_ <= gt_z_nand_dout
    thr0_cntx_0_and_din0 <= ctx_gt_zero_0_[0].replicate(13)
    thr0_cntx_0_and_din1 <= thr0_cntx_0[12..0]
    thr0_cntx_0_q <= thr0_cntx_0_and_dout
    thr0_cntx_1_reg_en <= lit(1, width: 1)
    thr0_cntx_1 <= thr0_cntx_1_reg_dout
    thr0_cntx_1_and_din0 <= ctx_gt_zero_0_[0].replicate(13)
    thr0_cntx_1_and_din1 <= thr0_cntx_1[12..0]
    thr0_cntx_1_q <= thr0_cntx_1_and_dout
    thr1_cntx_0_reg_en <= lit(1, width: 1)
    thr1_cntx_0 <= thr1_cntx_0_reg_dout
    thr1_cntx_0_and_din0 <= ctx_gt_zero_0_[1].replicate(13)
    thr1_cntx_0_and_din1 <= thr1_cntx_0[12..0]
    thr1_cntx_0_q <= thr1_cntx_0_and_dout
    thr1_cntx_1_reg_en <= lit(1, width: 1)
    thr1_cntx_1 <= thr1_cntx_1_reg_dout
    thr1_cntx_1_and_din0 <= ctx_gt_zero_0_[1].replicate(13)
    thr1_cntx_1_and_din1 <= thr1_cntx_1[12..0]
    thr1_cntx_1_q <= thr1_cntx_1_and_dout
    thr2_cntx_0_reg_en <= lit(1, width: 1)
    thr2_cntx_0 <= thr2_cntx_0_reg_dout
    thr2_cntx_0_and_din0 <= ctx_gt_zero_0_[2].replicate(13)
    thr2_cntx_0_and_din1 <= thr2_cntx_0[12..0]
    thr2_cntx_0_q <= thr2_cntx_0_and_dout
    thr2_cntx_1_reg_en <= lit(1, width: 1)
    thr2_cntx_1 <= thr2_cntx_1_reg_dout
    thr2_cntx_1_and_din0 <= ctx_gt_zero_0_[2].replicate(13)
    thr2_cntx_1_and_din1 <= thr2_cntx_1[12..0]
    thr2_cntx_1_q <= thr2_cntx_1_and_dout
    thr3_cntx_0_reg_en <= lit(1, width: 1)
    thr3_cntx_0 <= thr3_cntx_0_reg_dout
    thr3_cntx_0_and_din0 <= ctx_gt_zero_0_[3].replicate(13)
    thr3_cntx_0_and_din1 <= thr3_cntx_0[12..0]
    thr3_cntx_0_q <= thr3_cntx_0_and_dout
    thr3_cntx_1_reg_en <= lit(1, width: 1)
    thr3_cntx_1 <= thr3_cntx_1_reg_dout
    thr3_cntx_1_and_din0 <= ctx_gt_zero_0_[3].replicate(13)
    thr3_cntx_1_and_din1 <= thr3_cntx_1[12..0]
    thr3_cntx_1_q <= thr3_cntx_1_and_dout
    thr4_cntx_0_reg_en <= lit(1, width: 1)
    thr4_cntx_0 <= thr4_cntx_0_reg_dout
    thr4_cntx_0_and_din0 <= ctx_gt_zero_0_[4].replicate(13)
    thr4_cntx_0_and_din1 <= thr4_cntx_0[12..0]
    thr4_cntx_0_q <= thr4_cntx_0_and_dout
    thr4_cntx_1_reg_en <= lit(1, width: 1)
    thr4_cntx_1 <= thr4_cntx_1_reg_dout
    thr4_cntx_1_and_din0 <= ctx_gt_zero_0_[4].replicate(13)
    thr4_cntx_1_and_din1 <= thr4_cntx_1[12..0]
    thr4_cntx_1_q <= thr4_cntx_1_and_dout
    thr5_cntx_0_reg_en <= lit(1, width: 1)
    thr5_cntx_0 <= thr5_cntx_0_reg_dout
    thr5_cntx_0_and_din0 <= ctx_gt_zero_0_[5].replicate(13)
    thr5_cntx_0_and_din1 <= thr5_cntx_0[12..0]
    thr5_cntx_0_q <= thr5_cntx_0_and_dout
    thr5_cntx_1_reg_en <= lit(1, width: 1)
    thr5_cntx_1 <= thr5_cntx_1_reg_dout
    thr5_cntx_1_and_din0 <= ctx_gt_zero_0_[5].replicate(13)
    thr5_cntx_1_and_din1 <= thr5_cntx_1[12..0]
    thr5_cntx_1_q <= thr5_cntx_1_and_dout
    thr6_cntx_0_reg_en <= lit(1, width: 1)
    thr6_cntx_0 <= thr6_cntx_0_reg_dout
    thr6_cntx_0_and_din0 <= ctx_gt_zero_0_[6].replicate(13)
    thr6_cntx_0_and_din1 <= thr6_cntx_0[12..0]
    thr6_cntx_0_q <= thr6_cntx_0_and_dout
    thr6_cntx_1_reg_en <= lit(1, width: 1)
    thr6_cntx_1 <= thr6_cntx_1_reg_dout
    thr6_cntx_1_and_din0 <= ctx_gt_zero_0_[6].replicate(13)
    thr6_cntx_1_and_din1 <= thr6_cntx_1[12..0]
    thr6_cntx_1_q <= thr6_cntx_1_and_dout
    thr7_cntx_0_reg_en <= lit(1, width: 1)
    thr7_cntx_0 <= thr7_cntx_0_reg_dout
    thr7_cntx_0_and_din0 <= ctx_gt_zero_0_[7].replicate(13)
    thr7_cntx_0_and_din1 <= thr7_cntx_0[12..0]
    thr7_cntx_0_q <= thr7_cntx_0_and_dout
    thr7_cntx_1_reg_en <= lit(1, width: 1)
    thr7_cntx_1 <= thr7_cntx_1_reg_dout
    thr7_cntx_1_and_din0 <= ctx_gt_zero_0_[7].replicate(13)
    thr7_cntx_1_and_din1 <= thr7_cntx_1[12..0]
    thr7_cntx_1_q <= thr7_cntx_1_and_dout
    curr_cntx_0_mux_sel0 <= ftp_itb_fetch_thr_bf[0]
    curr_cntx_0_mux_sel1 <= ftp_itb_fetch_thr_bf[1]
    curr_cntx_0_mux_sel2 <= ftp_itb_fetch_thr_bf[2]
    curr_cntx_0_mux_sel3 <= ftp_itb_fetch_thr_bf[3]
    curr_cntx_0_mux_sel4 <= ftp_itb_fetch_thr_bf[4]
    curr_cntx_0_mux_sel5 <= ftp_itb_fetch_thr_bf[5]
    curr_cntx_0_mux_sel6 <= ftp_itb_fetch_thr_bf[6]
    curr_cntx_0_mux_sel7 <= ftp_itb_fetch_thr_bf[7]
    ctx_curr_cntx_0_to_buf <= curr_cntx_0_mux_dout
    ctx_curr_cntx_0_bf <= curr_cntx_0_buff_dout
    curr_cntx_1_mux_sel0 <= ftp_itb_fetch_thr_bf[0]
    curr_cntx_1_mux_sel1 <= ftp_itb_fetch_thr_bf[1]
    curr_cntx_1_mux_sel2 <= ftp_itb_fetch_thr_bf[2]
    curr_cntx_1_mux_sel3 <= ftp_itb_fetch_thr_bf[3]
    curr_cntx_1_mux_sel4 <= ftp_itb_fetch_thr_bf[4]
    curr_cntx_1_mux_sel5 <= ftp_itb_fetch_thr_bf[5]
    curr_cntx_1_mux_sel6 <= ftp_itb_fetch_thr_bf[6]
    curr_cntx_1_mux_sel7 <= ftp_itb_fetch_thr_bf[7]
    ctx_curr_cntx_1_to_buf <= curr_cntx_1_mux_dout
    ctx_curr_cntx_1_bf <= curr_cntx_1_buff_dout
    cntx_0_to_write_mux_sel0 <= itc_thr_to_write[0]
    cntx_0_to_write_mux_sel1 <= itc_thr_to_write[1]
    cntx_0_to_write_mux_sel2 <= itc_thr_to_write[2]
    cntx_0_to_write_mux_sel3 <= itc_thr_to_write[3]
    cntx_0_to_write_mux_sel4 <= itc_thr_to_write[4]
    cntx_0_to_write_mux_sel5 <= itc_thr_to_write[5]
    cntx_0_to_write_mux_sel6 <= itc_thr_to_write[6]
    cntx_0_to_write_mux_sel7 <= itc_thr_to_write[7]
    ctx_cntx_0_to_write_to_buf <= cntx_0_to_write_mux_dout
    ctx_cntx_0_to_write_bf <= cntx_0_to_write_buf_dout
    cntx_1_to_write_mux_sel0 <= itc_thr_to_write[0]
    cntx_1_to_write_mux_sel1 <= itc_thr_to_write[1]
    cntx_1_to_write_mux_sel2 <= itc_thr_to_write[2]
    cntx_1_to_write_mux_sel3 <= itc_thr_to_write[3]
    cntx_1_to_write_mux_sel4 <= itc_thr_to_write[4]
    cntx_1_to_write_mux_sel5 <= itc_thr_to_write[5]
    cntx_1_to_write_mux_sel6 <= itc_thr_to_write[6]
    cntx_1_to_write_mux_sel7 <= itc_thr_to_write[7]
    ctx_cntx_1_to_write_to_buf <= cntx_1_to_write_mux_dout
    ctx_cntx_1_to_write_bf <= cntx_1_to_write_buf_dout
  end
end
