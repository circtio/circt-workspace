# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_tsm_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_tsm_ctl.v:35 (fixed configuration)
class IfuFtuTsmCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_tsm_ctl"
  end

  input :l1clk
  input :scan_in
  input :spc_aclk
  input :spc_bclk
  input :asi_rd_request
  input :asi_wr_request
  input :thrx_is_null
  input :thrx_is_dupmiss
  input :ftp_asi_rd_done
  input :ftp_asi_wr_done
  input :agc_redirect_bf
  input :agc_lsu_no_ic_miss
  input :agc_tlu_redirect_bf
  input :inv_req_c
  input :err_detect_c
  input :cmu_inv_req_ack
  input :ftu_agc_cmiss_c
  input :data_ready
  input :cmu_any_data_ready
  input :itb_miss_c
  input :ftp_room_is_less_t_3
  input :tlu_flush_thrx_ifu
  input :thrx_go_to_sf_wait
  input :itc_demap_next
  input :reset_dmiss_bf
  input :ftp_reset_fill_wait
  output :tsm_fill_rdy0
  output :next_thrx_is_ready
  output :tsm_no_new_miss
  output :tsm_ignore_by_pass
  output :tsm_thrx_ifu_quiesce
  output :scan_out

  wire :siclk
  wire :soclk
  wire :next_reset_wait
  wire :reset_wait_state
  wire :next_reset_wait_
  wire :reset_wait_reg_scanin
  wire :reset_wait_reg_scanout
  wire :reset_wait_state_
  wire :go_to_rmiss_null
  wire :rmiss_wait_state
  wire :dmiss_wait_state
  wire :no_new_miss_state
  wire :can_miss_wait_state
  wire :reset_dmiss_f
  wire :inv_req_ack_ff
  wire :rmiss_null_state
  wire :tsm_ifill_done_bf
  wire :leave_rmiss_null
  wire :next_rmill_null_
  wire :rmiss_null_reg_l_scanin
  wire :rmiss_null_reg_l_scanout
  wire :rmiss_null_state_
  wire :go_to_rmiss_wait
  wire :leave_rmiss_wait
  wire :next_rmiss_wait
  wire :rmiss_wait_reg_scanin
  wire :rmiss_wait_reg_scanout
  wire :go_to_no_new_miss
  wire :leave_no_new_miss
  wire :next_no_new_miss
  wire :no_new_miss_reg_scanin
  wire :no_new_miss_reg_scanout
  wire :tsm_lsu_no_ic_miss_state
  wire :go_to_lsu_ic_miss
  wire :lsu_no_ic_miss_reg_scanin
  wire :lsu_no_ic_miss_reg_scanout
  wire :go_to_lsu_wait
  wire :tsm_lsu_wait_state
  wire :leave_lsu_wait
  wire :next_lsu_wait
  wire :lsu_stops_fetch_reg_scanin
  wire :lsu_stops_fetch_reg_scanout
  wire :go_to_inv_wait
  wire :tsm_inv_wait_state
  wire :leave_inv_wait
  wire :next_inv_wait
  wire :inv_stops_fetch_reg_scanin
  wire :inv_stops_fetch_reg_scanout
  wire :go_to_can_miss_refill
  wire :can_miss_refill_state
  wire :leave_can_miss_refill
  wire :next_can_miss_refill
  wire :can_miss_refill_reg_scanin
  wire :can_miss_refill_reg_scanout
  wire :go_to_can_miss_wait
  wire :leave_can_miss_wait
  wire :next_can_miss_wait
  wire :can_miss_wait_reg_scanin
  wire :can_miss_wait_reg_scanout
  wire :go_to_fill_rdy0
  wire :leave_fill_rdy0
  wire :fill_rdy0_state
  wire :next_fill_rdy0
  wire :fill_rdy0_reg_scanin
  wire :fill_rdy0_reg_scanout
  wire :go_to_asi_rd_wait
  wire :tsm_asi_rd_wait_state
  wire :leave_asi_rd_wait
  wire :next_asi_rd_wait
  wire :asi_rd_stops_fetch_reg_scanin
  wire :asi_rd_stops_fetch_reg_scanout
  wire :go_to_asi_wr_wait
  wire :tsm_asi_wr_wait_state
  wire :leave_asi_wr_wait
  wire :next_asi_wr_wait
  wire :asi_wr_stops_fetch_reg_scanin
  wire :asi_wr_stops_fetch_reg_scanout
  wire :go_to_dmiss_wait
  wire :leave_dmiss_wait
  wire :next_dmiss_wait
  wire :dmiss_wait_reg_scanin
  wire :dmiss_wait_reg_scanout
  wire :reset_dmiss_reg_scanin
  wire :reset_dmiss_reg_scanout
  wire :go_to_fill_wait
  wire :fill_wait_state
  wire :leave_fill_wait
  wire :next_fill_wait
  wire :fill_wait_reg_scanin
  wire :fill_wait_reg_scanout
  wire :go_to_itlb_miss_wait
  wire :itlb_miss_wait_state
  wire :leave_itlb_miss_wait
  wire :next_itlb_miss_wait
  wire :itlb_miss_wait_reg_scanin
  wire :itlb_miss_wait_reg_scanout
  wire :go_to_err_wait
  wire :err_wait_state
  wire :leave_err_wait
  wire :next_err_wait
  wire :err_wait_reg_scanin
  wire :err_wait_reg_scanout
  wire :go_to_no_room_wait
  wire :no_room_wait_state
  wire :leave_no_room_wait
  wire :next_no_room_wait
  wire :no_room_wait_reg_scanin
  wire :no_room_wait_reg_scanout
  wire :go_to_itlb_demap
  wire :leave_itlb_demap
  wire :itlb_demap_state
  wire :next_itlb_demap
  wire :itlb_demap_reg_scanin
  wire :itlb_demap_reg_scanout
  wire :go_to_itlb_write
  wire :leave_itlb_write
  wire :itlb_write_state
  wire :next_itlb_write
  wire :itlb_write_reg_scanin
  wire :itlb_write_reg_scanout
  wire :flush_ifu_reg_scanin
  wire :flush_ifu_reg_scanout
  wire :tlu_flush_thrx_ifu_d
  wire :go_to_tlu_redr
  wire :tsm_tlu_redr_wait_state
  wire :leave_tlu_redr
  wire :next_tlu_redr_wait
  wire :tlu_red_reg_scanin
  wire :tlu_red_reg_scanout
  wire :next_sf_wait
  wire :sf_wait_state
  wire :tlu_sf_reg_scanin
  wire :tlu_sf_reg_scanout
  wire :next_ignore_by_pass
  wire :ignore_by_pass_reg_scanin
  wire :ignore_by_pass_reg_scanout
  wire :next_ifu_quiesce
  wire :no_icmiss_pending_reg_scanin
  wire :no_icmiss_pending_reg_scanout
  wire :ifill_done_reg_scanin
  wire :ifill_done_reg_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :lsu_stops_fetch_reg_din, width: 2
  wire :lsu_stops_fetch_reg_dout, width: 2

  instance :reset_wait_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_reset_wait_ => [:reset_wait_reg, :din]
  port :l1clk => [:reset_wait_reg, :l1clk]
  port :reset_wait_reg_scanin => [:reset_wait_reg, :scan_in]
  port :siclk => [:reset_wait_reg, :siclk]
  port :soclk => [:reset_wait_reg, :soclk]
  port [:reset_wait_reg, :dout] => :reset_wait_state_
  port [:reset_wait_reg, :scan_out] => :reset_wait_reg_scanout

  instance :rmiss_null_reg_l, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_rmill_null_ => [:rmiss_null_reg_l, :din]
  port :l1clk => [:rmiss_null_reg_l, :l1clk]
  port :rmiss_null_reg_l_scanin => [:rmiss_null_reg_l, :scan_in]
  port :siclk => [:rmiss_null_reg_l, :siclk]
  port :soclk => [:rmiss_null_reg_l, :soclk]
  port [:rmiss_null_reg_l, :dout] => :rmiss_null_state_
  port [:rmiss_null_reg_l, :scan_out] => :rmiss_null_reg_l_scanout

  instance :rmiss_wait_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_rmiss_wait => [:rmiss_wait_reg, :din]
  port :l1clk => [:rmiss_wait_reg, :l1clk]
  port :rmiss_wait_reg_scanin => [:rmiss_wait_reg, :scan_in]
  port :siclk => [:rmiss_wait_reg, :siclk]
  port :soclk => [:rmiss_wait_reg, :soclk]
  port [:rmiss_wait_reg, :dout] => :rmiss_wait_state
  port [:rmiss_wait_reg, :scan_out] => :rmiss_wait_reg_scanout

  instance :no_new_miss_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_no_new_miss => [:no_new_miss_reg, :din]
  port :l1clk => [:no_new_miss_reg, :l1clk]
  port :no_new_miss_reg_scanin => [:no_new_miss_reg, :scan_in]
  port :siclk => [:no_new_miss_reg, :siclk]
  port :soclk => [:no_new_miss_reg, :soclk]
  port [:no_new_miss_reg, :dout] => :no_new_miss_state
  port [:no_new_miss_reg, :scan_out] => :no_new_miss_reg_scanout

  instance :lsu_no_ic_miss_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :go_to_lsu_ic_miss => [:lsu_no_ic_miss_reg, :din]
  port :l1clk => [:lsu_no_ic_miss_reg, :l1clk]
  port :lsu_no_ic_miss_reg_scanin => [:lsu_no_ic_miss_reg, :scan_in]
  port :siclk => [:lsu_no_ic_miss_reg, :siclk]
  port :soclk => [:lsu_no_ic_miss_reg, :soclk]
  port [:lsu_no_ic_miss_reg, :dout] => :tsm_lsu_no_ic_miss_state
  port [:lsu_no_ic_miss_reg, :scan_out] => :lsu_no_ic_miss_reg_scanout

  instance :lsu_stops_fetch_reg, IfuFtuTsmCtlMsffCtlMacroWidth2
  port :lsu_stops_fetch_reg_din => [:lsu_stops_fetch_reg, :din]
  port :l1clk => [:lsu_stops_fetch_reg, :l1clk]
  port :lsu_stops_fetch_reg_scanin => [:lsu_stops_fetch_reg, :scan_in]
  port :siclk => [:lsu_stops_fetch_reg, :siclk]
  port :soclk => [:lsu_stops_fetch_reg, :soclk]
  port [:lsu_stops_fetch_reg, :dout] => :lsu_stops_fetch_reg_dout
  port [:lsu_stops_fetch_reg, :scan_out] => :lsu_stops_fetch_reg_scanout

  instance :inv_stops_fetch_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_inv_wait => [:inv_stops_fetch_reg, :din]
  port :l1clk => [:inv_stops_fetch_reg, :l1clk]
  port :inv_stops_fetch_reg_scanin => [:inv_stops_fetch_reg, :scan_in]
  port :siclk => [:inv_stops_fetch_reg, :siclk]
  port :soclk => [:inv_stops_fetch_reg, :soclk]
  port [:inv_stops_fetch_reg, :dout] => :tsm_inv_wait_state
  port [:inv_stops_fetch_reg, :scan_out] => :inv_stops_fetch_reg_scanout

  instance :can_miss_refill_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_can_miss_refill => [:can_miss_refill_reg, :din]
  port :l1clk => [:can_miss_refill_reg, :l1clk]
  port :can_miss_refill_reg_scanin => [:can_miss_refill_reg, :scan_in]
  port :siclk => [:can_miss_refill_reg, :siclk]
  port :soclk => [:can_miss_refill_reg, :soclk]
  port [:can_miss_refill_reg, :dout] => :can_miss_refill_state
  port [:can_miss_refill_reg, :scan_out] => :can_miss_refill_reg_scanout

  instance :can_miss_wait_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_can_miss_wait => [:can_miss_wait_reg, :din]
  port :l1clk => [:can_miss_wait_reg, :l1clk]
  port :can_miss_wait_reg_scanin => [:can_miss_wait_reg, :scan_in]
  port :siclk => [:can_miss_wait_reg, :siclk]
  port :soclk => [:can_miss_wait_reg, :soclk]
  port [:can_miss_wait_reg, :dout] => :can_miss_wait_state
  port [:can_miss_wait_reg, :scan_out] => :can_miss_wait_reg_scanout

  instance :fill_rdy0_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_fill_rdy0 => [:fill_rdy0_reg, :din]
  port :l1clk => [:fill_rdy0_reg, :l1clk]
  port :fill_rdy0_reg_scanin => [:fill_rdy0_reg, :scan_in]
  port :siclk => [:fill_rdy0_reg, :siclk]
  port :soclk => [:fill_rdy0_reg, :soclk]
  port [:fill_rdy0_reg, :dout] => :fill_rdy0_state
  port [:fill_rdy0_reg, :scan_out] => :fill_rdy0_reg_scanout

  instance :asi_rd_stops_fetch_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_asi_rd_wait => [:asi_rd_stops_fetch_reg, :din]
  port :l1clk => [:asi_rd_stops_fetch_reg, :l1clk]
  port :asi_rd_stops_fetch_reg_scanin => [:asi_rd_stops_fetch_reg, :scan_in]
  port :siclk => [:asi_rd_stops_fetch_reg, :siclk]
  port :soclk => [:asi_rd_stops_fetch_reg, :soclk]
  port [:asi_rd_stops_fetch_reg, :dout] => :tsm_asi_rd_wait_state
  port [:asi_rd_stops_fetch_reg, :scan_out] => :asi_rd_stops_fetch_reg_scanout

  instance :asi_wr_stops_fetch_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_asi_wr_wait => [:asi_wr_stops_fetch_reg, :din]
  port :l1clk => [:asi_wr_stops_fetch_reg, :l1clk]
  port :asi_wr_stops_fetch_reg_scanin => [:asi_wr_stops_fetch_reg, :scan_in]
  port :siclk => [:asi_wr_stops_fetch_reg, :siclk]
  port :soclk => [:asi_wr_stops_fetch_reg, :soclk]
  port [:asi_wr_stops_fetch_reg, :dout] => :tsm_asi_wr_wait_state
  port [:asi_wr_stops_fetch_reg, :scan_out] => :asi_wr_stops_fetch_reg_scanout

  instance :dmiss_wait_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_dmiss_wait => [:dmiss_wait_reg, :din]
  port :l1clk => [:dmiss_wait_reg, :l1clk]
  port :dmiss_wait_reg_scanin => [:dmiss_wait_reg, :scan_in]
  port :siclk => [:dmiss_wait_reg, :siclk]
  port :soclk => [:dmiss_wait_reg, :soclk]
  port [:dmiss_wait_reg, :dout] => :dmiss_wait_state
  port [:dmiss_wait_reg, :scan_out] => :dmiss_wait_reg_scanout

  instance :reset_dmiss_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :reset_dmiss_bf => [:reset_dmiss_reg, :din]
  port :l1clk => [:reset_dmiss_reg, :l1clk]
  port :reset_dmiss_reg_scanin => [:reset_dmiss_reg, :scan_in]
  port :siclk => [:reset_dmiss_reg, :siclk]
  port :soclk => [:reset_dmiss_reg, :soclk]
  port [:reset_dmiss_reg, :dout] => :reset_dmiss_f
  port [:reset_dmiss_reg, :scan_out] => :reset_dmiss_reg_scanout

  instance :fill_wait_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_fill_wait => [:fill_wait_reg, :din]
  port :l1clk => [:fill_wait_reg, :l1clk]
  port :fill_wait_reg_scanin => [:fill_wait_reg, :scan_in]
  port :siclk => [:fill_wait_reg, :siclk]
  port :soclk => [:fill_wait_reg, :soclk]
  port [:fill_wait_reg, :dout] => :fill_wait_state
  port [:fill_wait_reg, :scan_out] => :fill_wait_reg_scanout

  instance :itlb_miss_wait_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_itlb_miss_wait => [:itlb_miss_wait_reg, :din]
  port :l1clk => [:itlb_miss_wait_reg, :l1clk]
  port :itlb_miss_wait_reg_scanin => [:itlb_miss_wait_reg, :scan_in]
  port :siclk => [:itlb_miss_wait_reg, :siclk]
  port :soclk => [:itlb_miss_wait_reg, :soclk]
  port [:itlb_miss_wait_reg, :dout] => :itlb_miss_wait_state
  port [:itlb_miss_wait_reg, :scan_out] => :itlb_miss_wait_reg_scanout

  instance :err_wait_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_err_wait => [:err_wait_reg, :din]
  port :l1clk => [:err_wait_reg, :l1clk]
  port :err_wait_reg_scanin => [:err_wait_reg, :scan_in]
  port :siclk => [:err_wait_reg, :siclk]
  port :soclk => [:err_wait_reg, :soclk]
  port [:err_wait_reg, :dout] => :err_wait_state
  port [:err_wait_reg, :scan_out] => :err_wait_reg_scanout

  instance :no_room_wait_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_no_room_wait => [:no_room_wait_reg, :din]
  port :l1clk => [:no_room_wait_reg, :l1clk]
  port :no_room_wait_reg_scanin => [:no_room_wait_reg, :scan_in]
  port :siclk => [:no_room_wait_reg, :siclk]
  port :soclk => [:no_room_wait_reg, :soclk]
  port [:no_room_wait_reg, :dout] => :no_room_wait_state
  port [:no_room_wait_reg, :scan_out] => :no_room_wait_reg_scanout

  instance :itlb_demap_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_itlb_demap => [:itlb_demap_reg, :din]
  port :l1clk => [:itlb_demap_reg, :l1clk]
  port :itlb_demap_reg_scanin => [:itlb_demap_reg, :scan_in]
  port :siclk => [:itlb_demap_reg, :siclk]
  port :soclk => [:itlb_demap_reg, :soclk]
  port [:itlb_demap_reg, :dout] => :itlb_demap_state
  port [:itlb_demap_reg, :scan_out] => :itlb_demap_reg_scanout

  instance :itlb_write_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_itlb_write => [:itlb_write_reg, :din]
  port :l1clk => [:itlb_write_reg, :l1clk]
  port :itlb_write_reg_scanin => [:itlb_write_reg, :scan_in]
  port :siclk => [:itlb_write_reg, :siclk]
  port :soclk => [:itlb_write_reg, :soclk]
  port [:itlb_write_reg, :dout] => :itlb_write_state
  port [:itlb_write_reg, :scan_out] => :itlb_write_reg_scanout

  instance :flush_ifu_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :tlu_flush_thrx_ifu => [:flush_ifu_reg, :din]
  port :l1clk => [:flush_ifu_reg, :l1clk]
  port :flush_ifu_reg_scanin => [:flush_ifu_reg, :scan_in]
  port :siclk => [:flush_ifu_reg, :siclk]
  port :soclk => [:flush_ifu_reg, :soclk]
  port [:flush_ifu_reg, :dout] => :tlu_flush_thrx_ifu_d
  port [:flush_ifu_reg, :scan_out] => :flush_ifu_reg_scanout

  instance :tlu_red_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_tlu_redr_wait => [:tlu_red_reg, :din]
  port :l1clk => [:tlu_red_reg, :l1clk]
  port :tlu_red_reg_scanin => [:tlu_red_reg, :scan_in]
  port :siclk => [:tlu_red_reg, :siclk]
  port :soclk => [:tlu_red_reg, :soclk]
  port [:tlu_red_reg, :dout] => :tsm_tlu_redr_wait_state
  port [:tlu_red_reg, :scan_out] => :tlu_red_reg_scanout

  instance :tlu_sf_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_sf_wait => [:tlu_sf_reg, :din]
  port :l1clk => [:tlu_sf_reg, :l1clk]
  port :tlu_sf_reg_scanin => [:tlu_sf_reg, :scan_in]
  port :siclk => [:tlu_sf_reg, :siclk]
  port :soclk => [:tlu_sf_reg, :soclk]
  port [:tlu_sf_reg, :dout] => :sf_wait_state
  port [:tlu_sf_reg, :scan_out] => :tlu_sf_reg_scanout

  instance :ignore_by_pass_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_ignore_by_pass => [:ignore_by_pass_reg, :din]
  port :l1clk => [:ignore_by_pass_reg, :l1clk]
  port :ignore_by_pass_reg_scanin => [:ignore_by_pass_reg, :scan_in]
  port :siclk => [:ignore_by_pass_reg, :siclk]
  port :soclk => [:ignore_by_pass_reg, :soclk]
  port [:ignore_by_pass_reg, :dout] => :tsm_ignore_by_pass
  port [:ignore_by_pass_reg, :scan_out] => :ignore_by_pass_reg_scanout

  instance :no_icmiss_pending_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :next_ifu_quiesce => [:no_icmiss_pending_reg, :din]
  port :l1clk => [:no_icmiss_pending_reg, :l1clk]
  port :no_icmiss_pending_reg_scanin => [:no_icmiss_pending_reg, :scan_in]
  port :siclk => [:no_icmiss_pending_reg, :siclk]
  port :soclk => [:no_icmiss_pending_reg, :soclk]
  port [:no_icmiss_pending_reg, :dout] => :tsm_thrx_ifu_quiesce
  port [:no_icmiss_pending_reg, :scan_out] => :no_icmiss_pending_reg_scanout

  instance :ifill_done_reg, IfuFtuTsmCtlMsffCtlMacroWidth1
  port :leave_fill_rdy0 => [:ifill_done_reg, :din]
  port :l1clk => [:ifill_done_reg, :l1clk]
  port :ifill_done_reg_scanin => [:ifill_done_reg, :scan_in]
  port :siclk => [:ifill_done_reg, :siclk]
  port :soclk => [:ifill_done_reg, :soclk]
  port [:ifill_done_reg, :dout] => :tsm_ifill_done_bf
  port [:ifill_done_reg, :scan_out] => :ifill_done_reg_scanout

  instance :spares, IfuFtuTsmCtlSpareCtlMacroNum1
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    siclk <= spc_aclk
    soclk <= spc_bclk
    next_reset_wait <= (reset_wait_state & (~agc_redirect_bf))
    next_reset_wait_ <= (~next_reset_wait)
    reset_wait_state <= (~reset_wait_state_)
    _go_to_rmiss_null_1 = (((rmiss_wait_state & thrx_is_null) | (dmiss_wait_state & (thrx_is_null | agc_redirect_bf))) | (thrx_is_dupmiss & agc_redirect_bf))
    _go_to_rmiss_null_2 = ((_go_to_rmiss_null_1 | (no_new_miss_state & thrx_is_null)) | (can_miss_wait_state & thrx_is_null))
    go_to_rmiss_null <= ((((_go_to_rmiss_null_2 | reset_dmiss_f) | inv_req_ack_ff) | rmiss_null_state) | tsm_ifill_done_bf)
    leave_rmiss_null <= (((ftu_agc_cmiss_c | inv_req_c) & (~tsm_ifill_done_bf)) & (~tsm_no_new_miss))
    next_rmill_null_ <= (~(go_to_rmiss_null & (~leave_rmiss_null)))
    rmiss_null_state <= (~rmiss_null_state_)
    go_to_rmiss_wait <= (((ftu_agc_cmiss_c & rmiss_null_state) & (~tsm_no_new_miss)) | rmiss_wait_state)
    leave_rmiss_wait <= (((agc_redirect_bf | data_ready) | (rmiss_wait_state & thrx_is_null)) | thrx_is_dupmiss)
    next_rmiss_wait <= (go_to_rmiss_wait & (~leave_rmiss_wait))
    go_to_no_new_miss <= ((((rmiss_wait_state & agc_redirect_bf) & (~thrx_is_null)) & (~thrx_is_dupmiss)) | no_new_miss_state)
    leave_no_new_miss <= (tsm_ifill_done_bf | thrx_is_null)
    next_no_new_miss <= (go_to_no_new_miss & (~leave_no_new_miss))
    tsm_no_new_miss <= (no_new_miss_state | tsm_lsu_no_ic_miss_state)
    go_to_lsu_ic_miss <= agc_lsu_no_ic_miss
    go_to_lsu_wait <= ((tsm_lsu_no_ic_miss_state & ftu_agc_cmiss_c) | tsm_lsu_wait_state)
    leave_lsu_wait <= (~agc_lsu_no_ic_miss)
    next_lsu_wait <= (go_to_lsu_wait & (~leave_lsu_wait))
    go_to_inv_wait <= (((inv_req_c & rmiss_null_state) & (~tsm_no_new_miss)) | tsm_inv_wait_state)
    leave_inv_wait <= inv_req_ack_ff
    next_inv_wait <= (go_to_inv_wait & (~leave_inv_wait))
    go_to_can_miss_refill <= (((no_new_miss_state & ftu_agc_cmiss_c) & (~thrx_is_null)) | can_miss_refill_state)
    leave_can_miss_refill <= (tsm_ifill_done_bf | thrx_is_null)
    next_can_miss_refill <= (go_to_can_miss_refill & (~leave_can_miss_refill))
    go_to_can_miss_wait <= (((no_new_miss_state & ftu_agc_cmiss_c) & (~thrx_is_null)) | can_miss_wait_state)
    leave_can_miss_wait <= ((tsm_ifill_done_bf | agc_redirect_bf) | thrx_is_null)
    next_can_miss_wait <= (go_to_can_miss_wait & (~leave_can_miss_wait))
    go_to_fill_rdy0 <= (data_ready & ((rmiss_wait_state | no_new_miss_state) | can_miss_refill_state))
    leave_fill_rdy0 <= fill_rdy0_state
    next_fill_rdy0 <= (go_to_fill_rdy0 & (~leave_fill_rdy0))
    go_to_asi_rd_wait <= (asi_rd_request | tsm_asi_rd_wait_state)
    leave_asi_rd_wait <= ftp_asi_rd_done
    next_asi_rd_wait <= (go_to_asi_rd_wait & (~leave_asi_rd_wait))
    go_to_asi_wr_wait <= (asi_wr_request | tsm_asi_wr_wait_state)
    leave_asi_wr_wait <= ftp_asi_wr_done
    next_asi_wr_wait <= (go_to_asi_wr_wait & (~leave_asi_wr_wait))
    go_to_dmiss_wait <= ((rmiss_wait_state & thrx_is_dupmiss) | dmiss_wait_state)
    leave_dmiss_wait <= ((agc_redirect_bf | reset_dmiss_f) | thrx_is_null)
    next_dmiss_wait <= (go_to_dmiss_wait & (~leave_dmiss_wait))
    go_to_fill_wait <= (cmu_any_data_ready | fill_wait_state)
    leave_fill_wait <= (ftp_reset_fill_wait & (~cmu_any_data_ready))
    next_fill_wait <= (go_to_fill_wait & (~leave_fill_wait))
    go_to_itlb_miss_wait <= (itb_miss_c | itlb_miss_wait_state)
    leave_itlb_miss_wait <= agc_redirect_bf
    next_itlb_miss_wait <= (go_to_itlb_miss_wait & (~leave_itlb_miss_wait))
    go_to_err_wait <= (err_detect_c | err_wait_state)
    leave_err_wait <= agc_redirect_bf
    next_err_wait <= (go_to_err_wait & (~leave_err_wait))
    go_to_no_room_wait <= (ftp_room_is_less_t_3 | no_room_wait_state)
    leave_no_room_wait <= (~ftp_room_is_less_t_3)
    next_no_room_wait <= (go_to_no_room_wait & (~leave_no_room_wait))
    go_to_itlb_demap <= itc_demap_next
    leave_itlb_demap <= itlb_demap_state
    next_itlb_demap <= (go_to_itlb_demap & (~leave_itlb_demap))
    go_to_itlb_write <= itlb_demap_state
    leave_itlb_write <= itlb_write_state
    next_itlb_write <= (go_to_itlb_write & (~leave_itlb_write))
    go_to_tlu_redr <= (tlu_flush_thrx_ifu_d | tsm_tlu_redr_wait_state)
    leave_tlu_redr <= agc_tlu_redirect_bf
    next_tlu_redr_wait <= (go_to_tlu_redr & (~leave_tlu_redr))
    next_sf_wait <= (((thrx_go_to_sf_wait | sf_wait_state) & (~agc_tlu_redirect_bf)) & (~ftu_agc_cmiss_c))
    _next_thrx_is_ready_3 = (((((~next_rmiss_wait) & (~next_can_miss_wait)) & (~next_itlb_write)) & (~next_itlb_miss_wait)) & (~next_err_wait))
    _next_thrx_is_ready_4 = ((((_next_thrx_is_ready_3 & (~next_dmiss_wait)) & (~next_fill_wait)) & (~next_reset_wait)) & (~next_itlb_demap))
    _next_thrx_is_ready_5 = ((((_next_thrx_is_ready_4 & (~next_lsu_wait)) & (~next_sf_wait)) & (~next_inv_wait)) & (~next_asi_rd_wait))
    next_thrx_is_ready <= (((_next_thrx_is_ready_5 & (~next_asi_wr_wait)) & (~next_itlb_demap)) & (~next_tlu_redr_wait))
    next_ignore_by_pass <= ((((~next_dmiss_wait) & (~rmiss_wait_state)) | can_miss_refill_state) | next_no_new_miss)
    next_ifu_quiesce <= (((((~rmiss_wait_state) & (~dmiss_wait_state)) & (~can_miss_wait_state)) & (~no_new_miss_state)) & (tsm_tlu_redr_wait_state | (next_sf_wait & sf_wait_state)))
    tsm_fill_rdy0 <= fill_rdy0_state
    reset_wait_reg_scanin <= scan_in
    rmiss_null_reg_l_scanin <= reset_wait_reg_scanout
    rmiss_wait_reg_scanin <= rmiss_null_reg_l_scanout
    no_new_miss_reg_scanin <= rmiss_wait_reg_scanout
    lsu_no_ic_miss_reg_scanin <= no_new_miss_reg_scanout
    lsu_stops_fetch_reg_scanin <= lsu_no_ic_miss_reg_scanout
    inv_stops_fetch_reg_scanin <= lsu_stops_fetch_reg_scanout
    can_miss_refill_reg_scanin <= inv_stops_fetch_reg_scanout
    can_miss_wait_reg_scanin <= can_miss_refill_reg_scanout
    fill_rdy0_reg_scanin <= can_miss_wait_reg_scanout
    asi_rd_stops_fetch_reg_scanin <= fill_rdy0_reg_scanout
    asi_wr_stops_fetch_reg_scanin <= asi_rd_stops_fetch_reg_scanout
    dmiss_wait_reg_scanin <= asi_wr_stops_fetch_reg_scanout
    reset_dmiss_reg_scanin <= dmiss_wait_reg_scanout
    fill_wait_reg_scanin <= reset_dmiss_reg_scanout
    itlb_miss_wait_reg_scanin <= fill_wait_reg_scanout
    err_wait_reg_scanin <= itlb_miss_wait_reg_scanout
    no_room_wait_reg_scanin <= err_wait_reg_scanout
    itlb_demap_reg_scanin <= no_room_wait_reg_scanout
    itlb_write_reg_scanin <= itlb_demap_reg_scanout
    flush_ifu_reg_scanin <= itlb_write_reg_scanout
    tlu_red_reg_scanin <= flush_ifu_reg_scanout
    tlu_sf_reg_scanin <= tlu_red_reg_scanout
    ignore_by_pass_reg_scanin <= tlu_sf_reg_scanout
    no_icmiss_pending_reg_scanin <= ignore_by_pass_reg_scanout
    ifill_done_reg_scanin <= no_icmiss_pending_reg_scanout
    spares_scanin <= ifill_done_reg_scanout
    scan_out <= spares_scanout
    lsu_stops_fetch_reg_din <= cat(next_lsu_wait, cmu_inv_req_ack)
    inv_req_ack_ff <= lsu_stops_fetch_reg_dout[0]
    tsm_lsu_wait_state <= lsu_stops_fetch_reg_dout[1]
  end
end
