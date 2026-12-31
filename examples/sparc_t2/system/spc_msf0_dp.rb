# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: spc_msf0_dp.v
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

# design/sys/iop/spc/rtl/spc_msf0_dp.v:35 (fixed configuration)
class SpcMsf0Dp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spc_msf0_dp"
  end

  input :l2clk
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_se_scancollar_out
  input :tcu_atpg_mode
  input :scan_in
  input :lb_lbist_running
  input :slow_cmp_sync_en
  input :cmp_slow_sync_en
  input :ncu_cmp_tick_enable
  input :ncu_wmr_vec_mask
  input :tcu_ss_mode
  input :tcu_do_mode
  input :tcu_mbist_user_mode
  input :tcu_mbist_bisi_en
  input :tcu_ss_request
  input :tcu_core_running, width: 8
  input :tcu_shscan_clk_stop
  input :tcu_shscanid, width: 3
  input :efu_spc_fuse_data
  input :efu_spc_fuse_ixfer_en
  input :efu_spc_fuse_dxfer_en
  input :efu_spc_fuse_iclr
  input :efu_spc_fuse_dclr
  output :spc_efu_fuse_ddata
  output :spc_efu_fuse_idata
  output :spc_efu_fuse_ixfer_en
  output :spc_efu_fuse_dxfer_en
  output :efu_spc_fuse_data_buf
  output :efu_spc_fuse_ixfer_en_buf
  output :efu_spc_fuse_dxfer_en_buf
  output :efu_spc_fuse_iclr_buf
  output :efu_spc_fuse_dclr_buf
  input :spc_efu_fuse_ddata_buf
  input :spc_efu_fuse_idata_buf
  input :spc_efu_fuse_ixfer_en_buf
  input :spc_efu_fuse_dxfer_en_buf
  input :tlu_core_running_status, width: 8
  input :tlu_ss_complete
  input :tlu_hardstop_request
  input :tlu_softstop_request
  input :tlu_trigger_pulse
  input :tlu_dbg_instr_cmt_grp0, width: 2
  input :tlu_dbg_instr_cmt_grp1, width: 2
  output :scan_out
  output :msf0_cmp_tick_enable
  output :msf0_wmr_vec_mask
  output :msf0_ss_mode
  output :msf0_do_mode
  output :msf0_ss_request
  output :msf0_core_running, width: 8
  output :msf0_shscan_clk_stop
  output :msf0_shscanid, width: 3
  output :msf0_mbist_user_mode_ff
  output :msf0_mbist_bisi_en_ff
  output :msf0_atpg_mode_buf
  output :spc_core_running_status, width: 8
  output :spc_ss_complete
  output :spc_hardstop_request
  output :spc_softstop_request
  output :spc_trigger_pulse
  output :spc_dbg_instr_cmt_grp0, width: 2
  output :spc_dbg_instr_cmt_grp1, width: 2
  input :power_throttle, width: 3
  output :power_throttle_buf, width: 3

  wire :stop
  wire :en
  wire :clk
  wire :pce_ov
  wire :se
  wire :siclk
  wire :soclk
  wire :bank0_lat_scanin
  wire :bank0_lat_scanout
  wire :cmp_slow_sync_en_ff
  wire :tlu_core_running_status_rep0, width: 8
  wire :tlu_ss_complete_rep0
  wire :tlu_hardstop_request_rep0
  wire :tlu_softstop_request_rep0
  wire :tlu_trigger_pulse_rep0
  wire :tlu_dbg_instr_cmt_grp0_rep0, width: 2
  wire :tlu_dbg_instr_cmt_grp1_rep0, width: 2
  wire :bank1_lat_scanin
  wire :bank1_lat_scanout
  wire :tcu_ss_request_rep0
  wire :bank2_lat_scanin
  wire :bank2_lat_scanout
  wire :slow_cmp_sync_en_ff
  wire :efu_spc_fuse_data_bufin
  wire :efu_spc_fuse_ixfer_en_bufin
  wire :efu_spc_fuse_dxfer_en_bufin
  wire :efu_spc_fuse_iclr_bufin
  wire :efu_spc_fuse_dclr_bufin
  wire :lb_lbist_running_n1
  wire :lb_efu_spc_fuse_data
  wire :lb_efu_spc_fuse_ixfer_en
  wire :lb_efu_spc_fuse_dxfer_en
  wire :lb_efu_spc_fuse_iclr
  wire :lb_efu_spc_fuse_dclr
  wire :ncu_cmp_tick_enable_rep0
  wire :tcu_core_running_rep0, width: 8
  wire :ncu_wmr_vec_mask_rep0
  wire :bank3_lat_scanin
  wire :bank3_lat_scanout
  wire :tcu_ss_mode_rep0
  wire :tcu_mbist_user_mode_rep0
  wire :tcu_mbist_bisi_en_rep0
  wire :tcu_do_mode_rep0
  wire :bank4_lat_scanin
  wire :bank4_lat_scanout
  wire :tcu_shscanid_rep0, width: 3
  wire :tcu_shscan_clk_stop_rep0
  wire :bank5_lat_scanin
  wire :bank5_lat_scanout
  wire :bank0_lat_dout, width: 8
  wire :bank0_rep_dout, width: 8
  wire :bank1_rep1_din, width: 11
  wire :bank1_rep1_dout, width: 11
  wire :bank1_lat_din, width: 8
  wire :bank1_lat_dout, width: 8
  wire :bank2_lat_din, width: 3
  wire :bank2_lat_dout, width: 3
  wire :bank3_rep0_din, width: 5
  wire :bank3_rep0_dout, width: 5
  wire :bank3_and_din0, width: 5
  wire :bank3_and_din1, width: 5
  wire :bank3_and_dout, width: 5
  wire :bank3_rep1_din, width: 19
  wire :bank3_rep1_dout, width: 19
  wire :bank3_lat_din, width: 10
  wire :bank3_lat_dout, width: 10
  wire :bank4_rep1_din, width: 5
  wire :bank4_rep1_dout, width: 5
  wire :bank4_lat_din, width: 4
  wire :bank4_lat_dout, width: 4
  wire :bank5_rep1_din, width: 4
  wire :bank5_rep1_dout, width: 4
  wire :bank5_lat_din, width: 4
  wire :bank5_lat_dout, width: 4

  instance :bank0_lat, SpcMsf0DpmsffMacroStack10rWidth8
  port :tlu_core_running_status => [:bank0_lat, :din]
  port :clk => [:bank0_lat, :clk]
  port :cmp_slow_sync_en_ff => [:bank0_lat, :en]
  port :se => [:bank0_lat, :se]
  port :bank0_lat_scanin => [:bank0_lat, :scan_in]
  port :siclk => [:bank0_lat, :siclk]
  port :soclk => [:bank0_lat, :soclk]
  port :pce_ov => [:bank0_lat, :pce_ov]
  port :stop => [:bank0_lat, :stop]
  port [:bank0_lat, :dout] => :bank0_lat_dout
  port [:bank0_lat, :scan_out] => :bank0_lat_scanout

  instance :bank0_rep, SpcMsf0DpbuffMacroDbuff32xRep1StackNoneWidth8
  port :tlu_core_running_status_rep0 => [:bank0_rep, :din]
  port [:bank0_rep, :dout] => :bank0_rep_dout

  instance :bank1_rep1, SpcMsf0DpbuffMacroDbuff32xRep1StackNoneWidth11
  port :bank1_rep1_din => [:bank1_rep1, :din]
  port [:bank1_rep1, :dout] => :bank1_rep1_dout

  instance :bank1_lat, SpcMsf0DpmsffMacroStack8rWidth8
  port :bank1_lat_din => [:bank1_lat, :din]
  port :clk => [:bank1_lat, :clk]
  port :en => [:bank1_lat, :en]
  port :se => [:bank1_lat, :se]
  port :bank1_lat_scanin => [:bank1_lat, :scan_in]
  port :siclk => [:bank1_lat, :siclk]
  port :soclk => [:bank1_lat, :soclk]
  port :pce_ov => [:bank1_lat, :pce_ov]
  port :stop => [:bank1_lat, :stop]
  port [:bank1_lat, :dout] => :bank1_lat_dout
  port [:bank1_lat, :scan_out] => :bank1_lat_scanout

  instance :bank2_rep1, SpcMsf0DpbuffMacroDbuff32xRep1StackNoneWidth1
  port :tcu_ss_request => [:bank2_rep1, :din]
  port [:bank2_rep1, :dout] => :tcu_ss_request_rep0

  instance :bank2_lat, SpcMsf0DpmsffMacroStack8rWidth3
  port :bank2_lat_din => [:bank2_lat, :din]
  port :clk => [:bank2_lat, :clk]
  port :en => [:bank2_lat, :en]
  port :tcu_se_scancollar_out => [:bank2_lat, :se]
  port :bank2_lat_scanin => [:bank2_lat, :scan_in]
  port :siclk => [:bank2_lat, :siclk]
  port :soclk => [:bank2_lat, :soclk]
  port :pce_ov => [:bank2_lat, :pce_ov]
  port :stop => [:bank2_lat, :stop]
  port [:bank2_lat, :dout] => :bank2_lat_dout
  port [:bank2_lat, :scan_out] => :bank2_lat_scanout

  instance :bank3_rep0, SpcMsf0DpbuffMacroDbuff16xRep1StackNoneWidth5
  port :bank3_rep0_din => [:bank3_rep0, :din]
  port [:bank3_rep0, :dout] => :bank3_rep0_dout

  instance :bank3_inv, SpcMsf0DpinvMacroWidth1
  port :lb_lbist_running => [:bank3_inv, :din]
  port [:bank3_inv, :dout] => :lb_lbist_running_n1

  instance :bank3_and, SpcMsf0DpandMacroWidth5
  port :bank3_and_din0 => [:bank3_and, :din0]
  port :bank3_and_din1 => [:bank3_and, :din1]
  port [:bank3_and, :dout] => :bank3_and_dout

  instance :bank3_rep1, SpcMsf0DpbuffMacroDbuff32xRep1StackNoneWidth19
  port :bank3_rep1_din => [:bank3_rep1, :din]
  port [:bank3_rep1, :dout] => :bank3_rep1_dout

  instance :bank3_lat, SpcMsf0DpmsffMacroStack10rWidth10
  port :bank3_lat_din => [:bank3_lat, :din]
  port :clk => [:bank3_lat, :clk]
  port :slow_cmp_sync_en_ff => [:bank3_lat, :en]
  port :tcu_se_scancollar_out => [:bank3_lat, :se]
  port :bank3_lat_scanin => [:bank3_lat, :scan_in]
  port :siclk => [:bank3_lat, :siclk]
  port :soclk => [:bank3_lat, :soclk]
  port :pce_ov => [:bank3_lat, :pce_ov]
  port :stop => [:bank3_lat, :stop]
  port [:bank3_lat, :dout] => :bank3_lat_dout
  port [:bank3_lat, :scan_out] => :bank3_lat_scanout

  instance :bank4_rep1, SpcMsf0DpbuffMacroDbuff32xRep1StackNoneWidth5
  port :bank4_rep1_din => [:bank4_rep1, :din]
  port [:bank4_rep1, :dout] => :bank4_rep1_dout

  instance :bank4_lat, SpcMsf0DpmsffMacroStack8rWidth4
  port :bank4_lat_din => [:bank4_lat, :din]
  port :clk => [:bank4_lat, :clk]
  port :slow_cmp_sync_en_ff => [:bank4_lat, :en]
  port :tcu_se_scancollar_out => [:bank4_lat, :se]
  port :bank4_lat_scanin => [:bank4_lat, :scan_in]
  port :siclk => [:bank4_lat, :siclk]
  port :soclk => [:bank4_lat, :soclk]
  port :pce_ov => [:bank4_lat, :pce_ov]
  port :stop => [:bank4_lat, :stop]
  port [:bank4_lat, :dout] => :bank4_lat_dout
  port [:bank4_lat, :scan_out] => :bank4_lat_scanout

  instance :bank5_rep1, SpcMsf0DpbuffMacroDbuff32xRep1StackNoneWidth4
  port :bank5_rep1_din => [:bank5_rep1, :din]
  port [:bank5_rep1, :dout] => :bank5_rep1_dout

  instance :bank5_lat, SpcMsf0DpmsffMacroStack8rWidth4
  port :bank5_lat_din => [:bank5_lat, :din]
  port :clk => [:bank5_lat, :clk]
  port :slow_cmp_sync_en_ff => [:bank5_lat, :en]
  port :tcu_se_scancollar_out => [:bank5_lat, :se]
  port :bank5_lat_scanin => [:bank5_lat, :scan_in]
  port :siclk => [:bank5_lat, :siclk]
  port :soclk => [:bank5_lat, :soclk]
  port :pce_ov => [:bank5_lat, :pce_ov]
  port :stop => [:bank5_lat, :stop]
  port [:bank5_lat, :dout] => :bank5_lat_dout
  port [:bank5_lat, :scan_out] => :bank5_lat_scanout

  behavior do
    stop <= lit(0, width: 1)
    en <= lit(1, width: 1)
    clk <= l2clk
    pce_ov <= tcu_pce_ov
    se <= tcu_scan_en
    siclk <= spc_aclk
    soclk <= spc_bclk
    bank0_lat_scanin <= scan_in
    bank1_lat_scanin <= bank0_lat_scanout
    bank2_lat_scanin <= bank1_lat_scanout
    bank3_lat_scanin <= bank2_lat_scanout
    bank4_lat_scanin <= bank3_lat_scanout
    bank5_lat_scanin <= bank4_lat_scanout
    scan_out <= bank5_lat_scanout
    tlu_core_running_status_rep0 <= bank0_lat_dout
    spc_core_running_status <= bank0_rep_dout
    bank1_rep1_din <= cat(
      tlu_ss_complete_rep0, tlu_hardstop_request_rep0, tlu_softstop_request_rep0, power_throttle,
      tlu_trigger_pulse_rep0, tlu_dbg_instr_cmt_grp0_rep0, tlu_dbg_instr_cmt_grp1_rep0
    )
    spc_dbg_instr_cmt_grp1 <= bank1_rep1_dout[1..0]
    spc_dbg_instr_cmt_grp0 <= bank1_rep1_dout[3..2]
    spc_trigger_pulse <= bank1_rep1_dout[4]
    power_throttle_buf <= bank1_rep1_dout[7..5]
    spc_softstop_request <= bank1_rep1_dout[8]
    spc_hardstop_request <= bank1_rep1_dout[9]
    spc_ss_complete <= bank1_rep1_dout[10]
    bank1_lat_din <= cat(
      tlu_ss_complete, tlu_hardstop_request, tlu_softstop_request, tlu_trigger_pulse,
      tlu_dbg_instr_cmt_grp0, tlu_dbg_instr_cmt_grp1
    )
    tlu_dbg_instr_cmt_grp1_rep0 <= bank1_lat_dout[1..0]
    tlu_dbg_instr_cmt_grp0_rep0 <= bank1_lat_dout[3..2]
    tlu_trigger_pulse_rep0 <= bank1_lat_dout[4]
    tlu_softstop_request_rep0 <= bank1_lat_dout[5]
    tlu_hardstop_request_rep0 <= bank1_lat_dout[6]
    tlu_ss_complete_rep0 <= bank1_lat_dout[7]
    bank2_lat_din <= cat(slow_cmp_sync_en, cmp_slow_sync_en, tcu_ss_request_rep0)
    msf0_ss_request <= bank2_lat_dout[0]
    cmp_slow_sync_en_ff <= bank2_lat_dout[1]
    slow_cmp_sync_en_ff <= bank2_lat_dout[2]
    bank3_rep0_din <= cat(
      efu_spc_fuse_data, efu_spc_fuse_ixfer_en, efu_spc_fuse_dxfer_en, efu_spc_fuse_iclr,
      efu_spc_fuse_dclr
    )
    efu_spc_fuse_dclr_bufin <= bank3_rep0_dout[0]
    efu_spc_fuse_iclr_bufin <= bank3_rep0_dout[1]
    efu_spc_fuse_dxfer_en_bufin <= bank3_rep0_dout[2]
    efu_spc_fuse_ixfer_en_bufin <= bank3_rep0_dout[3]
    efu_spc_fuse_data_bufin <= bank3_rep0_dout[4]
    bank3_and_din0 <= cat(
      efu_spc_fuse_data_bufin, efu_spc_fuse_ixfer_en_bufin, efu_spc_fuse_dxfer_en_bufin,
      efu_spc_fuse_iclr_bufin, efu_spc_fuse_dclr_bufin
    )
    bank3_and_din1 <= lb_lbist_running_n1.replicate(5)
    lb_efu_spc_fuse_dclr <= bank3_and_dout[0]
    lb_efu_spc_fuse_iclr <= bank3_and_dout[1]
    lb_efu_spc_fuse_dxfer_en <= bank3_and_dout[2]
    lb_efu_spc_fuse_ixfer_en <= bank3_and_dout[3]
    lb_efu_spc_fuse_data <= bank3_and_dout[4]
    bank3_rep1_din <= cat(
      ncu_cmp_tick_enable, tcu_core_running, lb_efu_spc_fuse_data, lb_efu_spc_fuse_ixfer_en,
      lb_efu_spc_fuse_dxfer_en, lb_efu_spc_fuse_iclr, lb_efu_spc_fuse_dclr, spc_efu_fuse_ddata_buf,
      spc_efu_fuse_idata_buf, spc_efu_fuse_ixfer_en_buf, spc_efu_fuse_dxfer_en_buf, ncu_wmr_vec_mask
    )
    ncu_wmr_vec_mask_rep0 <= bank3_rep1_dout[0]
    spc_efu_fuse_dxfer_en <= bank3_rep1_dout[1]
    spc_efu_fuse_ixfer_en <= bank3_rep1_dout[2]
    spc_efu_fuse_idata <= bank3_rep1_dout[3]
    spc_efu_fuse_ddata <= bank3_rep1_dout[4]
    efu_spc_fuse_dclr_buf <= bank3_rep1_dout[5]
    efu_spc_fuse_iclr_buf <= bank3_rep1_dout[6]
    efu_spc_fuse_dxfer_en_buf <= bank3_rep1_dout[7]
    efu_spc_fuse_ixfer_en_buf <= bank3_rep1_dout[8]
    efu_spc_fuse_data_buf <= bank3_rep1_dout[9]
    tcu_core_running_rep0 <= bank3_rep1_dout[17..10]
    ncu_cmp_tick_enable_rep0 <= bank3_rep1_dout[18]
    bank3_lat_din <= cat(ncu_cmp_tick_enable_rep0, tcu_core_running_rep0, ncu_wmr_vec_mask_rep0)
    msf0_wmr_vec_mask <= bank3_lat_dout[0]
    msf0_core_running <= bank3_lat_dout[8..1]
    msf0_cmp_tick_enable <= bank3_lat_dout[9]
    bank4_rep1_din <= cat(tcu_atpg_mode, tcu_ss_mode, tcu_mbist_user_mode, tcu_mbist_bisi_en, tcu_do_mode)
    tcu_do_mode_rep0 <= bank4_rep1_dout[0]
    tcu_mbist_bisi_en_rep0 <= bank4_rep1_dout[1]
    tcu_mbist_user_mode_rep0 <= bank4_rep1_dout[2]
    tcu_ss_mode_rep0 <= bank4_rep1_dout[3]
    msf0_atpg_mode_buf <= bank4_rep1_dout[4]
    bank4_lat_din <= cat(tcu_ss_mode_rep0, tcu_mbist_user_mode_rep0, tcu_mbist_bisi_en_rep0, tcu_do_mode_rep0)
    msf0_do_mode <= bank4_lat_dout[0]
    msf0_mbist_bisi_en_ff <= bank4_lat_dout[1]
    msf0_mbist_user_mode_ff <= bank4_lat_dout[2]
    msf0_ss_mode <= bank4_lat_dout[3]
    bank5_rep1_din <= cat(tcu_shscanid, tcu_shscan_clk_stop)
    tcu_shscan_clk_stop_rep0 <= bank5_rep1_dout[0]
    tcu_shscanid_rep0 <= bank5_rep1_dout[3..1]
    bank5_lat_din <= cat(tcu_shscanid_rep0, tcu_shscan_clk_stop_rep0)
    msf0_shscan_clk_stop <= bank5_lat_dout[0]
    msf0_shscanid <= bank5_lat_dout[3..1]
  end
end
