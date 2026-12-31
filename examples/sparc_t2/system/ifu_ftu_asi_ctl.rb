# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_asi_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_asi_ctl.v:50 (fixed configuration)
class IfuFtuAsiCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_asi_ctl"
  end

  input :tcu_scan_en
  input :l2clk
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :scan_in
  input :rng_in_cdbus, width: 65
  input :ic_rd_data, width: 33
  input :tg_rd_data, width: 30
  input :it_rd_data, width: 64
  input :agc_vl_data_c, width: 2
  input :ftp_asi_ic_rd_done
  input :ftp_asi_ic_wr_done
  input :ftp_asi_tg_rd_done
  input :ftp_asi_tg_wr_done
  input :ftp_asi_it_rd_done
  output :asi_wr_data, width: 33
  output :asi_ic_rd_req
  output :asi_ic_wr_req
  output :asi_tg_rd_req
  output :asi_tg_wr_req
  output :asi_itd_rd_req
  output :asi_itt_rd_req
  output :asi_ith_det_req
  output :asi_wr_request
  output :asi_rd_request
  output :scan_out
  output :asi_addr_bf, width: 37
  output :asi_way_bf, width: 3
  output :asi_tid, width: 3
  output :ifu_rngl_cdbus, width: 65

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :asi_rd_data_rdy
  wire :asi_it_rd_done_p
  wire :asi_data_out, width: 64
  wire :asi_wr_done_in
  wire :l1clk
  wire :asi_it_rd_done_reg_scanin
  wire :asi_it_rd_done_reg_scanout
  wire :rng_stg1_data_scanin
  wire :rng_stg1_data_scanout
  wire :data_1f, width: 64
  wire :ic_data_parity
  wire :ic_par_err_inj
  wire :tg_data_parity
  wire :tg_par_err_inj
  wire :data_2f, width: 64
  wire :vl_bits, width: 2
  wire :asi_wr_data_mux, width: 33
  wire :asi_ic_wr_req_2f
  wire :asi_wr_data_in, width: 33
  wire :asi_wr_request_2f
  wire :asi_wr_data_hold, width: 33
  wire :wr_data_hold_scanin
  wire :wr_data_hold_scanout
  wire :rng_stg1_ctl_scanin
  wire :rng_stg1_ctl_scanout
  wire :ctl_1f
  wire :asi_ic_wr_req_in
  wire :asi_tg_wr_req_in
  wire :wr_req_ff_scanin
  wire :wr_req_ff_scanout
  wire :hole_det_1
  wire :indet_acc_1
  wire :rng_stg2_data_scanin
  wire :rng_stg2_data_scanout
  wire :rng_stg2_ctl_scanin
  wire :rng_stg2_ctl_scanout
  wire :ctl_2f
  wire :rng_stg2_decctl_scanin
  wire :rng_stg2_decctl_scanout
  wire :hole_det_2f
  wire :indet_acc_2f
  wire :next_indet_return_rd_first
  wire :indet_rd_rdy_f
  wire :indet_return_rd_first
  wire :indet_rd_done_2
  wire :indet_wr_rdy_f
  wire :indet_wr_done_2
  wire :rng_stg3_decctl_scanin
  wire :rng_stg3_decctl_scanout
  wire :indet_rd_done_3f
  wire :bypass_data_3
  wire :data_2, width: 64
  wire :indet_data_f, width: 64
  wire :valid_2
  wire :tid_2, width: 3
  wire :indet_wr_tid_f, width: 3
  wire :indet_rd_tid_f, width: 3
  wire :rdwr_2
  wire :ack_2
  wire :asi_err_2, width: 8
  wire :ctl_2, width: 64
  wire :rng_data_out_mux, width: 64
  wire :rng_stg3_scanin
  wire :rng_stg3_scanout
  wire :rng_stg3_ctl_scanin
  wire :rng_stg3_ctl_scanout
  wire :indet_rd_data_scanin
  wire :indet_rd_data_scanout
  wire :next_indet_wr_tid, width: 3
  wire :pr_tid_wr_ret_scanin
  wire :pr_tid_wr_ret_scanout
  wire :next_indet_rd_tid, width: 3
  wire :pr_tid_rd_ret_scanin
  wire :pr_tid_rd_ret_scanout
  wire :next_rd_addr_bf, width: 37
  wire :asi_rd_addr_bf, width: 37
  wire :address_rd_reg_scanin
  wire :address_rd_reg_scanout
  wire :next_wr_addr_bf, width: 37
  wire :asi_wr_addr_bf, width: 37
  wire :address_wr_reg_scanin
  wire :address_wr_reg_scanout
  wire :next_rd_way_bf, width: 3
  wire :asi_rd_way_bf, width: 3
  wire :rd_way_bf_reg_scanin
  wire :rd_way_bf_reg_scanout
  wire :next_wr_way_bf, width: 3
  wire :asi_wr_way_bf, width: 3
  wire :wr_way_bf_reg_scanin
  wire :wr_way_bf_reg_scanout
  wire :next_rd_is_first
  wire :true_old_wr_req_pending
  wire :rd_request_pending
  wire :asi_rd_is_first
  wire :rd_is_first_reg_scanin
  wire :rd_is_first_reg_scanout
  wire :wr_request_pending
  wire :next_wr_request_pending
  wire :next_rd_request_pending
  wire :wr_request_pending_reg_scanin
  wire :wr_request_pending_reg_scanout
  wire :next_asi_addr_bf, width: 37
  wire :address_reg_bf_scanin
  wire :address_reg_bf_scanout
  wire :indet_tid_f, width: 3
  wire :indet_tid_unused, width: 3
  wire :indet_rd_rdy_c
  wire :indet_wr_rdy_c
  wire :indet_comp_state_scanin
  wire :indet_comp_state_scanout
  wire :se
  wire :spares_scanin
  wire :spares_scanout
  wire :clkgen_l1en
  wire :rng_stg1_data_din, width: 64
  wire :rng_stg1_data_dout, width: 64
  wire :wr_data_hold_dout, width: 33
  wire :rng_stg1_ctl_din
  wire :wr_req_ff_din, width: 2
  wire :wr_req_ff_dout, width: 2
  wire :rng_stg2_data_dout, width: 64
  wire :rng_stg2_ctl_din, width: 3
  wire :rng_stg2_ctl_dout, width: 3
  wire :rng_stg2_decctl_din, width: 2
  wire :rng_stg2_decctl_dout, width: 2
  wire :rng_stg3_decctl_din, width: 2
  wire :rng_stg3_decctl_dout, width: 2
  wire :rng_stg3_dout, width: 64
  wire :rng_stg3_ctl_dout
  wire :indet_rd_data_dout, width: 64
  wire :pr_tid_wr_ret_dout, width: 3
  wire :pr_tid_rd_ret_dout, width: 3
  wire :address_rd_reg_dout, width: 37
  wire :address_wr_reg_dout, width: 37
  wire :rd_way_bf_reg_dout, width: 3
  wire :wr_way_bf_reg_dout, width: 3
  wire :wr_request_pending_reg_din, width: 2
  wire :wr_request_pending_reg_dout, width: 2
  wire :address_reg_bf_dout, width: 37
  wire :indet_comp_state_din, width: 2
  wire :indet_comp_state_dout, width: 2
  wire :vl_bits_0_0
  wire :vl_bits_1_1

  instance :clkgen, IfuFtuAsiCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :asi_it_rd_done_reg, IfuFtuAsiCtlMsffCtlMacroWidth1
  port :ftp_asi_it_rd_done => [:asi_it_rd_done_reg, :din]
  port :l1clk => [:asi_it_rd_done_reg, :l1clk]
  port :asi_it_rd_done_reg_scanin => [:asi_it_rd_done_reg, :scan_in]
  port :siclk => [:asi_it_rd_done_reg, :siclk]
  port :soclk => [:asi_it_rd_done_reg, :soclk]
  port [:asi_it_rd_done_reg, :dout] => :asi_it_rd_done_p
  port [:asi_it_rd_done_reg, :scan_out] => :asi_it_rd_done_reg_scanout

  instance :rng_stg1_data, IfuFtuAsiCtlMsffCtlMacroWidth64
  port :rng_stg1_data_din => [:rng_stg1_data, :din]
  port :l1clk => [:rng_stg1_data, :l1clk]
  port :rng_stg1_data_scanin => [:rng_stg1_data, :scan_in]
  port :siclk => [:rng_stg1_data, :siclk]
  port :soclk => [:rng_stg1_data, :soclk]
  port [:rng_stg1_data, :dout] => :rng_stg1_data_dout
  port [:rng_stg1_data, :scan_out] => :rng_stg1_data_scanout

  instance :wr_data_hold, IfuFtuAsiCtlMsffCtlMacroWidth33
  port :asi_wr_data_in => [:wr_data_hold, :din]
  port :l1clk => [:wr_data_hold, :l1clk]
  port :wr_data_hold_scanin => [:wr_data_hold, :scan_in]
  port :siclk => [:wr_data_hold, :siclk]
  port :soclk => [:wr_data_hold, :soclk]
  port [:wr_data_hold, :dout] => :wr_data_hold_dout
  port [:wr_data_hold, :scan_out] => :wr_data_hold_scanout

  instance :rng_stg1_ctl, IfuFtuAsiCtlMsffCtlMacroWidth1
  port :rng_stg1_ctl_din => [:rng_stg1_ctl, :din]
  port :l1clk => [:rng_stg1_ctl, :l1clk]
  port :rng_stg1_ctl_scanin => [:rng_stg1_ctl, :scan_in]
  port :siclk => [:rng_stg1_ctl, :siclk]
  port :soclk => [:rng_stg1_ctl, :soclk]
  port [:rng_stg1_ctl, :dout] => :ctl_1f
  port [:rng_stg1_ctl, :scan_out] => :rng_stg1_ctl_scanout

  instance :wr_req_ff, IfuFtuAsiCtlMsffCtlMacroWidth2
  port :wr_req_ff_din => [:wr_req_ff, :din]
  port :l1clk => [:wr_req_ff, :l1clk]
  port :wr_req_ff_scanin => [:wr_req_ff, :scan_in]
  port :siclk => [:wr_req_ff, :siclk]
  port :soclk => [:wr_req_ff, :soclk]
  port [:wr_req_ff, :dout] => :wr_req_ff_dout
  port [:wr_req_ff, :scan_out] => :wr_req_ff_scanout

  instance :rng_stg2_data, IfuFtuAsiCtlMsffCtlMacroWidth64
  port :data_1f => [:rng_stg2_data, :din]
  port :l1clk => [:rng_stg2_data, :l1clk]
  port :rng_stg2_data_scanin => [:rng_stg2_data, :scan_in]
  port :siclk => [:rng_stg2_data, :siclk]
  port :soclk => [:rng_stg2_data, :soclk]
  port [:rng_stg2_data, :dout] => :rng_stg2_data_dout
  port [:rng_stg2_data, :scan_out] => :rng_stg2_data_scanout

  instance :rng_stg2_ctl, IfuFtuAsiCtlMsffCtlMacroWidth3
  port :rng_stg2_ctl_din => [:rng_stg2_ctl, :din]
  port :l1clk => [:rng_stg2_ctl, :l1clk]
  port :rng_stg2_ctl_scanin => [:rng_stg2_ctl, :scan_in]
  port :siclk => [:rng_stg2_ctl, :siclk]
  port :soclk => [:rng_stg2_ctl, :soclk]
  port [:rng_stg2_ctl, :dout] => :rng_stg2_ctl_dout
  port [:rng_stg2_ctl, :scan_out] => :rng_stg2_ctl_scanout

  instance :rng_stg2_decctl, IfuFtuAsiCtlMsffCtlMacroWidth2
  port :rng_stg2_decctl_din => [:rng_stg2_decctl, :din]
  port :l1clk => [:rng_stg2_decctl, :l1clk]
  port :rng_stg2_decctl_scanin => [:rng_stg2_decctl, :scan_in]
  port :siclk => [:rng_stg2_decctl, :siclk]
  port :soclk => [:rng_stg2_decctl, :soclk]
  port [:rng_stg2_decctl, :dout] => :rng_stg2_decctl_dout
  port [:rng_stg2_decctl, :scan_out] => :rng_stg2_decctl_scanout

  instance :rng_stg3_decctl, IfuFtuAsiCtlMsffCtlMacroWidth2
  port :rng_stg3_decctl_din => [:rng_stg3_decctl, :din]
  port :l1clk => [:rng_stg3_decctl, :l1clk]
  port :rng_stg3_decctl_scanin => [:rng_stg3_decctl, :scan_in]
  port :siclk => [:rng_stg3_decctl, :siclk]
  port :soclk => [:rng_stg3_decctl, :soclk]
  port [:rng_stg3_decctl, :dout] => :rng_stg3_decctl_dout
  port [:rng_stg3_decctl, :scan_out] => :rng_stg3_decctl_scanout

  instance :rng_stg3, IfuFtuAsiCtlMsffCtlMacroWidth64
  port :rng_data_out_mux => [:rng_stg3, :din]
  port :l1clk => [:rng_stg3, :l1clk]
  port :rng_stg3_scanin => [:rng_stg3, :scan_in]
  port :siclk => [:rng_stg3, :siclk]
  port :soclk => [:rng_stg3, :soclk]
  port [:rng_stg3, :dout] => :rng_stg3_dout
  port [:rng_stg3, :scan_out] => :rng_stg3_scanout

  instance :rng_stg3_ctl, IfuFtuAsiCtlMsffCtlMacroWidth1
  port :ctl_2f => [:rng_stg3_ctl, :din]
  port :l1clk => [:rng_stg3_ctl, :l1clk]
  port :rng_stg3_ctl_scanin => [:rng_stg3_ctl, :scan_in]
  port :siclk => [:rng_stg3_ctl, :siclk]
  port :soclk => [:rng_stg3_ctl, :soclk]
  port [:rng_stg3_ctl, :dout] => :rng_stg3_ctl_dout
  port [:rng_stg3_ctl, :scan_out] => :rng_stg3_ctl_scanout

  instance :indet_rd_data, IfuFtuAsiCtlMsffCtlMacroEn1Width64
  port :asi_data_out => [:indet_rd_data, :din]
  port :asi_rd_data_rdy => [:indet_rd_data, :en]
  port :l1clk => [:indet_rd_data, :l1clk]
  port :indet_rd_data_scanin => [:indet_rd_data, :scan_in]
  port :siclk => [:indet_rd_data, :siclk]
  port :soclk => [:indet_rd_data, :soclk]
  port [:indet_rd_data, :dout] => :indet_rd_data_dout
  port [:indet_rd_data, :scan_out] => :indet_rd_data_scanout

  instance :pr_tid_wr_ret, IfuFtuAsiCtlMsffCtlMacroWidth3
  port :next_indet_wr_tid => [:pr_tid_wr_ret, :din]
  port :l1clk => [:pr_tid_wr_ret, :l1clk]
  port :pr_tid_wr_ret_scanin => [:pr_tid_wr_ret, :scan_in]
  port :siclk => [:pr_tid_wr_ret, :siclk]
  port :soclk => [:pr_tid_wr_ret, :soclk]
  port [:pr_tid_wr_ret, :dout] => :pr_tid_wr_ret_dout
  port [:pr_tid_wr_ret, :scan_out] => :pr_tid_wr_ret_scanout

  instance :pr_tid_rd_ret, IfuFtuAsiCtlMsffCtlMacroWidth3
  port :next_indet_rd_tid => [:pr_tid_rd_ret, :din]
  port :l1clk => [:pr_tid_rd_ret, :l1clk]
  port :pr_tid_rd_ret_scanin => [:pr_tid_rd_ret, :scan_in]
  port :siclk => [:pr_tid_rd_ret, :siclk]
  port :soclk => [:pr_tid_rd_ret, :soclk]
  port [:pr_tid_rd_ret, :dout] => :pr_tid_rd_ret_dout
  port [:pr_tid_rd_ret, :scan_out] => :pr_tid_rd_ret_scanout

  instance :address_rd_reg, IfuFtuAsiCtlMsffCtlMacroWidth37
  port :next_rd_addr_bf => [:address_rd_reg, :din]
  port :l1clk => [:address_rd_reg, :l1clk]
  port :address_rd_reg_scanin => [:address_rd_reg, :scan_in]
  port :siclk => [:address_rd_reg, :siclk]
  port :soclk => [:address_rd_reg, :soclk]
  port [:address_rd_reg, :dout] => :address_rd_reg_dout
  port [:address_rd_reg, :scan_out] => :address_rd_reg_scanout

  instance :address_wr_reg, IfuFtuAsiCtlMsffCtlMacroWidth37
  port :next_wr_addr_bf => [:address_wr_reg, :din]
  port :l1clk => [:address_wr_reg, :l1clk]
  port :address_wr_reg_scanin => [:address_wr_reg, :scan_in]
  port :siclk => [:address_wr_reg, :siclk]
  port :soclk => [:address_wr_reg, :soclk]
  port [:address_wr_reg, :dout] => :address_wr_reg_dout
  port [:address_wr_reg, :scan_out] => :address_wr_reg_scanout

  instance :rd_way_bf_reg, IfuFtuAsiCtlMsffCtlMacroWidth3
  port :next_rd_way_bf => [:rd_way_bf_reg, :din]
  port :l1clk => [:rd_way_bf_reg, :l1clk]
  port :rd_way_bf_reg_scanin => [:rd_way_bf_reg, :scan_in]
  port :siclk => [:rd_way_bf_reg, :siclk]
  port :soclk => [:rd_way_bf_reg, :soclk]
  port [:rd_way_bf_reg, :dout] => :rd_way_bf_reg_dout
  port [:rd_way_bf_reg, :scan_out] => :rd_way_bf_reg_scanout

  instance :wr_way_bf_reg, IfuFtuAsiCtlMsffCtlMacroWidth3
  port :next_wr_way_bf => [:wr_way_bf_reg, :din]
  port :l1clk => [:wr_way_bf_reg, :l1clk]
  port :wr_way_bf_reg_scanin => [:wr_way_bf_reg, :scan_in]
  port :siclk => [:wr_way_bf_reg, :siclk]
  port :soclk => [:wr_way_bf_reg, :soclk]
  port [:wr_way_bf_reg, :dout] => :wr_way_bf_reg_dout
  port [:wr_way_bf_reg, :scan_out] => :wr_way_bf_reg_scanout

  instance :rd_is_first_reg, IfuFtuAsiCtlMsffCtlMacroWidth1
  port :next_rd_is_first => [:rd_is_first_reg, :din]
  port :l1clk => [:rd_is_first_reg, :l1clk]
  port :rd_is_first_reg_scanin => [:rd_is_first_reg, :scan_in]
  port :siclk => [:rd_is_first_reg, :siclk]
  port :soclk => [:rd_is_first_reg, :soclk]
  port [:rd_is_first_reg, :dout] => :asi_rd_is_first
  port [:rd_is_first_reg, :scan_out] => :rd_is_first_reg_scanout

  instance :wr_request_pending_reg, IfuFtuAsiCtlMsffCtlMacroWidth2
  port :wr_request_pending_reg_din => [:wr_request_pending_reg, :din]
  port :l1clk => [:wr_request_pending_reg, :l1clk]
  port :wr_request_pending_reg_scanin => [:wr_request_pending_reg, :scan_in]
  port :siclk => [:wr_request_pending_reg, :siclk]
  port :soclk => [:wr_request_pending_reg, :soclk]
  port [:wr_request_pending_reg, :dout] => :wr_request_pending_reg_dout
  port [:wr_request_pending_reg, :scan_out] => :wr_request_pending_reg_scanout

  instance :address_reg_bf, IfuFtuAsiCtlMsffCtlMacroWidth37
  port :next_asi_addr_bf => [:address_reg_bf, :din]
  port :l1clk => [:address_reg_bf, :l1clk]
  port :address_reg_bf_scanin => [:address_reg_bf, :scan_in]
  port :siclk => [:address_reg_bf, :siclk]
  port :soclk => [:address_reg_bf, :soclk]
  port [:address_reg_bf, :dout] => :address_reg_bf_dout
  port [:address_reg_bf, :scan_out] => :address_reg_bf_scanout

  instance :indet_comp_state, IfuFtuAsiCtlMsffCtlMacroWidth2
  port :indet_comp_state_din => [:indet_comp_state, :din]
  port :l1clk => [:indet_comp_state, :l1clk]
  port :indet_comp_state_scanin => [:indet_comp_state, :scan_in]
  port :siclk => [:indet_comp_state, :siclk]
  port :soclk => [:indet_comp_state, :soclk]
  port [:indet_comp_state, :dout] => :indet_comp_state_dout
  port [:indet_comp_state, :scan_out] => :indet_comp_state_scanout

  instance :spares, IfuFtuAsiCtlSpareCtlMacroNum4
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    asi_rd_data_rdy <= ((ftp_asi_ic_rd_done | ftp_asi_tg_rd_done) | asi_it_rd_done_p)
    _asi_data_out_1 = ((ftp_asi_ic_rd_done.replicate(64) & cat(lit(0, width: 31), ic_rd_data)) | (ftp_asi_tg_rd_done.replicate(64) & cat(lit(0, width: 32), tg_rd_data, agc_vl_data_c)))
    asi_data_out <= (_asi_data_out_1 | (asi_it_rd_done_p.replicate(64) & it_rd_data))
    asi_wr_done_in <= (ftp_asi_ic_wr_done | ftp_asi_tg_wr_done)
    ic_data_parity <= reduce_xor(data_1f[31..0])
    ic_par_err_inj <= (ic_data_parity ^ data_1f[32])
    tg_data_parity <= reduce_xor(data_1f[30..2])
    tg_par_err_inj <= (tg_data_parity ^ data_2f[16])
    asi_wr_data_mux <= mux(asi_ic_wr_req_2f, cat(ic_par_err_inj, data_1f[31..0]), cat(lit(0, width: 1), vl_bits, tg_par_err_inj, data_1f[30..2]))
    asi_wr_data_in <= mux(asi_wr_request_2f, asi_wr_data_mux, asi_wr_data_hold)
    asi_wr_data <= asi_wr_data_hold
    _asi_ic_rd_req_2 = ((((ctl_1f & (~data_1f[62])) & data_1f[63]) & (data_1f[61..60] == lit(0, width: 2))) & data_1f[59])
    asi_ic_rd_req <= (_asi_ic_rd_req_2 & (data_1f[55..48] == lit(102, width: 8)))
    _asi_ic_wr_req_in_3 = ((((ctl_1f & (~data_1f[62])) & data_1f[63]) & (data_1f[61..60] == lit(0, width: 2))) & (~data_1f[59]))
    asi_ic_wr_req_in <= (_asi_ic_wr_req_in_3 & (data_1f[55..48] == lit(102, width: 8)))
    asi_tg_rd_req <= (_asi_ic_rd_req_2 & (data_1f[55..48] == lit(103, width: 8)))
    asi_tg_wr_req_in <= (_asi_ic_wr_req_in_3 & (data_1f[55..48] == lit(103, width: 8)))
    asi_itd_rd_req <= (_asi_ic_rd_req_2 & (data_1f[55..48] == lit(85, width: 8)))
    asi_itt_rd_req <= (_asi_ic_rd_req_2 & (data_1f[55..48] == lit(86, width: 8)))
    asi_ith_det_req <= (_asi_ic_rd_req_2 & (data_1f[55..48] == lit(83, width: 8)))
    hole_det_1 <= (ctl_1f & (~data_1f[63]))
    _indet_acc_1_4 = (((((asi_ic_rd_req | asi_ic_wr_req_in) | asi_tg_rd_req) | asi_tg_wr_req_in) | asi_itd_rd_req) | asi_itt_rd_req)
    indet_acc_1 <= (_indet_acc_1_4 | asi_ith_det_req)
    next_indet_return_rd_first <= ((hole_det_2f & (indet_rd_rdy_f | indet_rd_rdy_f)) & (~indet_return_rd_first))
    indet_rd_done_2 <= ((hole_det_2f & indet_rd_rdy_f) & ((~indet_wr_rdy_f) | indet_return_rd_first))
    indet_wr_done_2 <= ((hole_det_2f & indet_wr_rdy_f) & ((~indet_rd_rdy_f) | (~indet_return_rd_first)))
    bypass_data_3 <= (~indet_rd_done_3f)
    data_2 <= mux(bypass_data_3, data_2f, indet_data_f)
    valid_2 <= (((indet_wr_done_2 | indet_rd_done_2) | data_2f[63]) & (~indet_acc_2f))
    _tid_2_5 = (((indet_wr_done_2 & (~indet_rd_done_2)).replicate(3) & indet_wr_tid_f) | (((~indet_wr_done_2) & indet_rd_done_2).replicate(3) & indet_rd_tid_f))
    tid_2 <= (_tid_2_5 | (((~indet_wr_done_2) & (~indet_rd_done_2)).replicate(3) & data_2f[58..56]))
    rdwr_2 <= ((indet_rd_done_2 & (~indet_wr_done_2)) | (((~indet_rd_done_2) & (~indet_wr_done_2)) & data_2f[59]))
    ack_2 <= (((indet_wr_done_2 | indet_rd_done_2) | data_2f[62]) & (~indet_acc_2f))
    asi_err_2 <= mux((ack_2 & (~data_2f[62])), lit(0, width: 8), data_2f[55..48])
    ctl_2 <= cat(valid_2, ack_2, data_2f[61..60], rdwr_2, tid_2, asi_err_2, data_2f[47..0])
    rng_data_out_mux <= mux(ctl_2f, ctl_2, data_2)
    next_indet_wr_tid <= mux(asi_wr_request, data_1f[58..56], indet_wr_tid_f)
    next_indet_rd_tid <= mux(asi_rd_request, data_1f[58..56], indet_rd_tid_f)
    next_rd_addr_bf <= mux(asi_rd_request, data_1f[39..3], asi_rd_addr_bf)
    next_wr_addr_bf <= mux(asi_wr_request, data_1f[39..3], asi_wr_addr_bf)
    next_rd_way_bf <= mux(asi_rd_request, data_1f[14..12], asi_rd_way_bf)
    next_wr_way_bf <= mux(asi_wr_request, data_1f[14..12], asi_wr_way_bf)
    _next_rd_is_first_6 = ((asi_rd_request & (~true_old_wr_req_pending)) | ((rd_request_pending & (~true_old_wr_req_pending)) & (~asi_rd_data_rdy)))
    next_rd_is_first <= (_next_rd_is_first_6 | (asi_rd_is_first & (~asi_rd_data_rdy)))
    true_old_wr_req_pending <= (wr_request_pending & (~asi_wr_done_in))
    next_wr_request_pending <= (asi_wr_request | (wr_request_pending & (~asi_wr_done_in)))
    next_rd_request_pending <= (asi_rd_request | (rd_request_pending & (~asi_rd_data_rdy)))
    next_asi_addr_bf <= mux(next_rd_is_first, next_rd_addr_bf, next_wr_addr_bf)
    asi_way_bf <= mux(asi_rd_is_first, asi_rd_way_bf, asi_wr_way_bf)
    indet_tid_f <= mux(asi_rd_is_first, indet_rd_tid_f, indet_wr_tid_f)
    indet_tid_unused <= indet_tid_f
    asi_tid <= data_1f[58..56]
    indet_rd_rdy_c <= ((asi_rd_data_rdy | indet_rd_rdy_f) & (~indet_rd_done_2))
    indet_wr_rdy_c <= ((asi_wr_done_in | indet_wr_rdy_f) & (~indet_wr_done_2))
    asi_wr_request <= (asi_ic_wr_req_in | asi_tg_wr_req_in)
    asi_rd_request <= ((((asi_ic_rd_req | asi_tg_rd_req) | asi_itd_rd_req) | asi_itt_rd_req) | asi_ith_det_req)
    se <= tcu_scan_en
    asi_it_rd_done_reg_scanin <= scan_in
    rng_stg1_data_scanin <= asi_it_rd_done_reg_scanout
    wr_data_hold_scanin <= rng_stg1_data_scanout
    rng_stg1_ctl_scanin <= wr_data_hold_scanout
    wr_req_ff_scanin <= rng_stg1_ctl_scanout
    rng_stg2_data_scanin <= wr_req_ff_scanout
    rng_stg2_ctl_scanin <= rng_stg2_data_scanout
    rng_stg2_decctl_scanin <= rng_stg2_ctl_scanout
    rng_stg3_decctl_scanin <= rng_stg2_decctl_scanout
    rng_stg3_scanin <= rng_stg3_decctl_scanout
    rng_stg3_ctl_scanin <= rng_stg3_scanout
    indet_rd_data_scanin <= rng_stg3_ctl_scanout
    pr_tid_wr_ret_scanin <= indet_rd_data_scanout
    pr_tid_rd_ret_scanin <= pr_tid_wr_ret_scanout
    address_rd_reg_scanin <= pr_tid_rd_ret_scanout
    address_wr_reg_scanin <= address_rd_reg_scanout
    rd_way_bf_reg_scanin <= address_wr_reg_scanout
    wr_way_bf_reg_scanin <= rd_way_bf_reg_scanout
    rd_is_first_reg_scanin <= wr_way_bf_reg_scanout
    wr_request_pending_reg_scanin <= rd_is_first_reg_scanout
    address_reg_bf_scanin <= wr_request_pending_reg_scanout
    indet_comp_state_scanin <= address_reg_bf_scanout
    spares_scanin <= indet_comp_state_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    rng_stg1_data_din <= rng_in_cdbus[63..0]
    data_1f <= rng_stg1_data_dout
    asi_wr_data_hold <= wr_data_hold_dout
    rng_stg1_ctl_din <= rng_in_cdbus[64]
    wr_req_ff_din <= cat(asi_ic_wr_req_in, asi_tg_wr_req_in)
    asi_tg_wr_req <= wr_req_ff_dout[0]
    asi_ic_wr_req <= wr_req_ff_dout[1]
    data_2f <= rng_stg2_data_dout
    rng_stg2_ctl_din <= cat(ctl_1f, asi_ic_wr_req_in, asi_wr_request)
    asi_wr_request_2f <= rng_stg2_ctl_dout[0]
    asi_ic_wr_req_2f <= rng_stg2_ctl_dout[1]
    ctl_2f <= rng_stg2_ctl_dout[2]
    rng_stg2_decctl_din <= cat(hole_det_1, indet_acc_1)
    indet_acc_2f <= rng_stg2_decctl_dout[0]
    hole_det_2f <= rng_stg2_decctl_dout[1]
    rng_stg3_decctl_din <= cat(indet_rd_done_2, next_indet_return_rd_first)
    indet_return_rd_first <= rng_stg3_decctl_dout[0]
    indet_rd_done_3f <= rng_stg3_decctl_dout[1]
    indet_data_f <= indet_rd_data_dout
    indet_wr_tid_f <= pr_tid_wr_ret_dout
    indet_rd_tid_f <= pr_tid_rd_ret_dout
    asi_rd_addr_bf <= address_rd_reg_dout
    asi_wr_addr_bf <= address_wr_reg_dout
    asi_rd_way_bf <= rd_way_bf_reg_dout
    asi_wr_way_bf <= wr_way_bf_reg_dout
    wr_request_pending_reg_din <= cat(next_wr_request_pending, next_rd_request_pending)
    rd_request_pending <= wr_request_pending_reg_dout[0]
    wr_request_pending <= wr_request_pending_reg_dout[1]
    asi_addr_bf <= address_reg_bf_dout
    indet_comp_state_din <= cat(indet_rd_rdy_c, indet_wr_rdy_c)
    indet_wr_rdy_f <= indet_comp_state_dout[0]
    indet_rd_rdy_f <= indet_comp_state_dout[1]
    vl_bits_0_0 <= (data_1f[1] ^ data_2f[15])
    vl_bits_1_1 <= data_1f[1]
    vl_bits <= cat(vl_bits_1_1, vl_bits_0_0)
    ifu_rngl_cdbus <= cat(rng_stg3_ctl_dout, rng_stg3_dout)
  end
end
