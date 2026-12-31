# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: t2.v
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

# design/fpga/rtl/t2.v:36 (fixed configuration)
class T2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "t2"
  end

  input :enabled, width: 8
  output :picked, width: 8
  output :tag0, width: 3
  output :tag1, width: 3
  input :sys_interrupt_source_i, width: 6
  input :ccx_lstg_in, width: 160
  input :ccx_rstg_in, width: 160
  input :cluster_arst_l
  input :cpu_rep0_in, width: 192
  input :cpu_rep1_in, width: 192
  input :gclk
  input :sctag2_cpx_atom_cq
  input :sctag2_cpx_data_ca, width: 146
  input :sctag2_cpx_req_cq, width: 8
  input :sctag2_pcx_stall_pq
  input :sctag3_cpx_atom_cq
  input :sctag3_cpx_data_ca, width: 146
  input :sctag3_cpx_req_cq, width: 8
  input :sctag3_pcx_stall_pq
  input :sctag4_cpx_atom_cq
  input :sctag4_cpx_data_ca, width: 146
  input :sctag4_cpx_req_cq, width: 8
  input :sctag4_pcx_stall_pq
  input :sctag5_cpx_atom_cq
  input :sctag5_cpx_data_ca, width: 146
  input :sctag5_cpx_req_cq, width: 8
  input :sctag5_pcx_stall_pq
  input :sctag6_cpx_atom_cq
  input :sctag6_cpx_data_ca, width: 146
  input :sctag6_cpx_req_cq, width: 8
  input :sctag6_pcx_stall_pq
  input :sctag7_cpx_atom_cq
  input :sctag7_cpx_data_ca, width: 146
  input :sctag7_cpx_req_cq, width: 8
  input :sctag7_pcx_stall_pq
  input :spc1_pcx_atm_pq, width: 9
  input :spc1_pcx_data_pa, width: 130
  input :spc1_pcx_req_pq, width: 9
  input :spc2_pcx_atm_pq, width: 9
  input :spc2_pcx_data_pa, width: 130
  input :spc2_pcx_req_pq, width: 9
  input :spc3_pcx_atm_pq, width: 9
  input :spc3_pcx_data_pa, width: 130
  input :spc3_pcx_req_pq, width: 9
  input :spc4_pcx_atm_pq, width: 9
  input :spc4_pcx_data_pa, width: 130
  input :spc4_pcx_req_pq, width: 9
  input :spc5_pcx_atm_pq, width: 9
  input :spc5_pcx_data_pa, width: 130
  input :spc5_pcx_req_pq, width: 9
  input :spc6_pcx_atm_pq, width: 9
  input :spc6_pcx_data_pa, width: 130
  input :spc6_pcx_req_pq, width: 9
  input :spc7_pcx_atm_pq, width: 9
  input :spc7_pcx_data_pa, width: 130
  input :spc7_pcx_req_pq, width: 9
  input :tcu_aclk
  input :wbm_ack_i0
  input :wbm_ack_i1
  input :wbm_ack_i8
  input :wbm_data_i0, width: 64
  input :wbm_data_i1, width: 64
  input :wbm_data_i8, width: 64
  output :ccx_lstg_out, width: 160
  output :ccx_rstg_out, width: 160
  output :cpu_rep0_out, width: 192
  output :cpu_rep1_out, width: 192
  output :cpx_io_grant_cx, width: 8
  output :cpx_sctag0_grant_cx, width: 8
  output :cpx_sctag1_grant_cx, width: 8
  output :cpx_sctag2_grant_cx, width: 8
  output :cpx_sctag3_grant_cx, width: 8
  output :cpx_sctag4_grant_cx, width: 8
  output :cpx_sctag5_grant_cx, width: 8
  output :cpx_sctag6_grant_cx, width: 8
  output :cpx_sctag7_grant_cx, width: 8
  output :cpx_spc1_data_cx2, width: 146
  output :cpx_spc2_data_cx2, width: 146
  output :cpx_spc3_data_cx2, width: 146
  output :cpx_spc4_data_cx2, width: 146
  output :cpx_spc5_data_cx2, width: 146
  output :cpx_spc6_data_cx2, width: 146
  output :cpx_spc7_data_cx2, width: 146
  output :dmo_dout, width: 36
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
  output :pcx_spc1_grant_px, width: 9
  output :pcx_spc2_grant_px, width: 9
  output :pcx_spc3_grant_px, width: 9
  output :pcx_spc4_grant_px, width: 9
  output :pcx_spc5_grant_px, width: 9
  output :pcx_spc6_grant_px, width: 9
  output :pcx_spc7_grant_px, width: 9
  output :scan_out, width: 2
  output :spc_core_running_status, width: 8
  output :spc_dbg_instr_cmt_grp0, width: 2
  output :spc_dbg_instr_cmt_grp1, width: 2
  output :spc_efu_fuse_ddata
  output :spc_efu_fuse_dxfer_en
  output :spc_efu_fuse_idata
  output :spc_efu_fuse_ixfer_en
  output :spc_grant_o, width: 5
  output :spc_grant_o_8
  output :spc_hardstop_request
  output :spc_mbist_done
  output :spc_mbist_fail
  output :spc_shscan_scan_out
  output :spc_softstop_request
  output :spc_ss_complete
  output :spc_tcu_lbist_done
  output :spc_tcu_lbist_scan_out
  output :spc_tcu_mbist_scan_out
  output :spc_trigger_pulse
  output :wbm_addr_o0, width: 64
  output :wbm_addr_o1, width: 64
  output :wbm_addr_o8, width: 64
  output :wbm_cycle_o0
  output :wbm_cycle_o1
  output :wbm_cycle_o8
  output :wbm_data_o0, width: 64
  output :wbm_data_o1, width: 64
  output :wbm_data_o8, width: 64
  output :wbm_sel_o0, width: 8
  output :wbm_sel_o1, width: 8
  output :wbm_sel_o8, width: 8
  output :wbm_strobe_o0
  output :wbm_strobe_o1
  output :wbm_strobe_o8
  output :wbm_we_o0
  output :wbm_we_o1
  output :wbm_we_o8

  wire :cpx_spc0_data_cx2, width: 146
  wire :io_cpx_data_ca, width: 146
  wire :io_cpx_req_cq, width: 8
  wire :io_pcx_stall_pq
  wire :pcx_fpio_data_px2, width: 130
  wire :pcx_sctag0_atm_px1
  wire :pcx_sctag0_data_rdy_px1
  wire :pcx_sctag1_atm_px1
  wire :pcx_sctag1_data_rdy_px1
  wire :pcx_spc0_grant_px, width: 9
  wire :sctag0_pcx_stall_pq
  wire :sctag1_pcx_stall_pq
  wire :spc0_pcx_atm_pq, width: 9
  wire :spc0_pcx_data_pa, width: 130
  wire :spc0_pcx_req_pq, width: 9
  wire :spc_packetin_o_0, width: 146
  wire :spc_packetin_o_1, width: 146
  wire :spc_packetout_i_0, width: 130
  wire :spc_packetout_i_1, width: 130
  wire :spc_ready_o_0
  wire :spc_ready_o_1
  wire :spc_req_i_8
  wire :tcu_clk_stop
  wire :tcu_dectest
  wire :tcu_muxtest
  wire :tcu_array_wr_inhibit
  wire :tcu_se_scancollar_in
  wire :tcu_se_scancollar_out
  wire :rst_wmr_protect
  wire :tcu_shscan_pce_ov
  wire :tcu_shscan_clk_stop
  wire :tcu_shscan_aclk
  wire :tcu_shscan_bclk
  wire :tcu_shscan_scan_in
  wire :tcu_shscan_scan_en
  wire :tcu_shscanid, width: 3
  wire :tcu_spc_mbist_scan_in
  wire :tcu_mbist_bisi_en
  wire :tcu_spc_mbist_start
  wire :tcu_mbist_user_mode
  wire :const_cpuid, width: 3
  wire :tcu_ss_mode
  wire :tcu_do_mode
  wire :tcu_ss_request
  wire :ncu_cmp_tick_enable
  wire :ncu_wmr_vec_mask
  wire :ncu_spc_pm
  wire :ncu_spc_ba01
  wire :ncu_spc_ba23
  wire :ncu_spc_ba45
  wire :ncu_spc_ba67
  wire :efu_spc_fuse_data
  wire :efu_spc_fuse_ixfer_en
  wire :efu_spc_fuse_dxfer_en
  wire :efu_spc_fuse_iclr
  wire :efu_spc_fuse_dclr
  wire :vnw_ary0
  wire :vnw_ary1
  wire :tcu_spc_lbist_start
  wire :tcu_spc_lbist_scan_in
  wire :tcu_spc_lbist_pgm
  wire :tcu_spc_test_mode
  wire :dmo_din, width: 36
  wire :dmo_coresel
  wire :dmo_icmuxctl
  wire :dmo_dcmuxctl
  wire :ncu_spc_l2_idx_hash_en
  wire :tcu_core_running, width: 8
  wire :power_throttle, width: 3
  wire :hver_mask_minor_rev, width: 4
  wire :ccu_slow_cmp_sync_en
  wire :ccu_cmp_slow_sync_en
  wire :cmp_gclk_c2_ccx_left
  wire :cmp_gclk_c2_ccx_right
  wire :scan_in, width: 2
  wire :tcu_pce_ov
  wire :gl_ccx_clk_stop_left
  wire :gl_ccx_clk_stop_right
  wire :tcu_bclk
  wire :tcu_scan_en
  wire :tcu_atpg_mode
  wire :spc_dmo_dout, width: 36
  wire :spc_spc_core_running_status, width: 8
  wire :spc_spc_dbg_instr_cmt_grp0, width: 2
  wire :spc_spc_dbg_instr_cmt_grp1, width: 2
  wire :spc2wbm0_sys_reset_i
  wire :spc2wbm0_spc_req_i, width: 5
  wire :spc2wbm0_spc_grant_o, width: 5
  wire :spc2wbm0_spc_packetin_o, width: 146
  wire :spc2wbm0_wbm_addr_o, width: 64
  wire :spc2wbm0_wbm_data_o, width: 64
  wire :spc2wbm0_wbm_sel_o, width: 8
  wire :spc2wbm1_sys_reset_i
  wire :spc2wbm1_spc_req_i, width: 5
  wire :spc2wbm1_spc_packetin_o, width: 146
  wire :spc2wbm1_wbm_addr_o, width: 64
  wire :spc2wbm1_wbm_data_o, width: 64
  wire :spc2wbm1_wbm_sel_o, width: 8
  wire :spc2wbm_ncu_sys_reset_i
  wire :spc2wbm_ncu_spc_req_i, width: 5
  wire :spc2wbm_ncu_spc_atom_i
  wire :spc2wbm_ncu_spc_grant_o, width: 5
  wire :spc2wbm_ncu_spc_ready_o
  wire :spc2wbm_ncu_wbm_addr_o, width: 64
  wire :spc2wbm_ncu_wbm_data_o, width: 64
  wire :spc2wbm_ncu_wbm_sel_o, width: 8
  wire :ccx_cpu_rep0_out, width: 192
  wire :ccx_cpu_rep1_out, width: 192
  wire :ccx_ccx_lstg_out, width: 160
  wire :ccx_ccx_rstg_out, width: 160
  wire :ccx_pcx_spc0_grant_px, width: 9
  wire :ccx_pcx_spc1_grant_px, width: 9
  wire :ccx_pcx_spc2_grant_px, width: 9
  wire :ccx_pcx_spc3_grant_px, width: 9
  wire :ccx_pcx_spc4_grant_px, width: 9
  wire :ccx_pcx_spc5_grant_px, width: 9
  wire :ccx_pcx_spc6_grant_px, width: 9
  wire :ccx_pcx_spc7_grant_px, width: 9
  wire :ccx_pcx_fpio_data_px2, width: 130
  wire :ccx_pcx_sctag0_data_px2, width: 130
  wire :ccx_pcx_sctag1_data_px2, width: 130
  wire :ccx_pcx_sctag2_data_px2, width: 130
  wire :ccx_pcx_sctag3_data_px2, width: 130
  wire :ccx_pcx_sctag4_data_px2, width: 130
  wire :ccx_pcx_sctag5_data_px2, width: 130
  wire :ccx_pcx_sctag6_data_px2, width: 130
  wire :ccx_pcx_sctag7_data_px2, width: 130
  wire :ccx_sctag0_cpx_atom_cq
  wire :ccx_sctag0_cpx_req_cq, width: 8
  wire :ccx_sctag1_cpx_atom_cq
  wire :ccx_sctag1_cpx_req_cq, width: 8
  wire :ccx_cpx_io_grant_cx, width: 8
  wire :ccx_cpx_sctag0_grant_cx, width: 8
  wire :ccx_cpx_sctag1_grant_cx, width: 8
  wire :ccx_cpx_sctag2_grant_cx, width: 8
  wire :ccx_cpx_sctag3_grant_cx, width: 8
  wire :ccx_cpx_sctag4_grant_cx, width: 8
  wire :ccx_cpx_sctag5_grant_cx, width: 8
  wire :ccx_cpx_sctag6_grant_cx, width: 8
  wire :ccx_cpx_sctag7_grant_cx, width: 8
  wire :ccx_cpx_spc0_data_cx2, width: 146
  wire :ccx_cpx_spc1_data_cx2, width: 146
  wire :ccx_cpx_spc2_data_cx2, width: 146
  wire :ccx_cpx_spc3_data_cx2, width: 146
  wire :ccx_cpx_spc4_data_cx2, width: 146
  wire :ccx_cpx_spc5_data_cx2, width: 146
  wire :ccx_cpx_spc6_data_cx2, width: 146
  wire :ccx_cpx_spc7_data_cx2, width: 146

  instance :spc, Spc
  port [:spc, :monitor] => :picked
  port :gclk => [:spc, :gclk]
  port :scan_in => [:spc, :scan_in]
  port :tcu_pce_ov => [:spc, :tcu_pce_ov]
  port :tcu_clk_stop => [:spc, :tcu_clk_stop]
  port :tcu_aclk => [:spc, :tcu_aclk]
  port :tcu_bclk => [:spc, :tcu_bclk]
  port :tcu_dectest => [:spc, :tcu_dectest]
  port :tcu_muxtest => [:spc, :tcu_muxtest]
  port :tcu_scan_en => [:spc, :tcu_scan_en]
  port :tcu_array_wr_inhibit => [:spc, :tcu_array_wr_inhibit]
  port :tcu_se_scancollar_in => [:spc, :tcu_se_scancollar_in]
  port :tcu_se_scancollar_out => [:spc, :tcu_se_scancollar_out]
  port :tcu_atpg_mode => [:spc, :tcu_atpg_mode]
  port :rst_wmr_protect => [:spc, :rst_wmr_protect]
  port :tcu_shscan_pce_ov => [:spc, :tcu_shscan_pce_ov]
  port :tcu_shscan_clk_stop => [:spc, :tcu_shscan_clk_stop]
  port :tcu_shscan_aclk => [:spc, :tcu_shscan_aclk]
  port :tcu_shscan_bclk => [:spc, :tcu_shscan_bclk]
  port :tcu_shscan_scan_in => [:spc, :tcu_shscan_scan_in]
  port :tcu_shscan_scan_en => [:spc, :tcu_shscan_scan_en]
  port :tcu_shscanid => [:spc, :tcu_shscanid]
  port [:spc, :spc_shscan_scan_out] => :spc_shscan_scan_out
  port :cluster_arst_l => [:spc, :cluster_arst_l]
  port :tcu_spc_mbist_scan_in => [:spc, :tcu_spc_mbist_scan_in]
  port :tcu_mbist_bisi_en => [:spc, :tcu_mbist_bisi_en]
  port :tcu_spc_mbist_start => [:spc, :tcu_spc_mbist_start]
  port :tcu_mbist_user_mode => [:spc, :tcu_mbist_user_mode]
  port [:spc, :spc_mbist_fail] => :spc_mbist_fail
  port [:spc, :spc_mbist_done] => :spc_mbist_done
  port [:spc, :spc_tcu_mbist_scan_out] => :spc_tcu_mbist_scan_out
  port :const_cpuid => [:spc, :const_cpuid]
  port :tcu_ss_mode => [:spc, :tcu_ss_mode]
  port :tcu_do_mode => [:spc, :tcu_do_mode]
  port :tcu_ss_request => [:spc, :tcu_ss_request]
  port :ncu_cmp_tick_enable => [:spc, :ncu_cmp_tick_enable]
  port [:spc, :spc_ss_complete] => :spc_ss_complete
  port :ncu_wmr_vec_mask => [:spc, :ncu_wmr_vec_mask]
  port [:spc, :spc_hardstop_request] => :spc_hardstop_request
  port [:spc, :spc_softstop_request] => :spc_softstop_request
  port [:spc, :spc_trigger_pulse] => :spc_trigger_pulse
  port :ncu_spc_pm => [:spc, :ncu_spc_pm]
  port :ncu_spc_ba01 => [:spc, :ncu_spc_ba01]
  port :ncu_spc_ba23 => [:spc, :ncu_spc_ba23]
  port :ncu_spc_ba45 => [:spc, :ncu_spc_ba45]
  port :ncu_spc_ba67 => [:spc, :ncu_spc_ba67]
  port :efu_spc_fuse_data => [:spc, :efu_spc_fuse_data]
  port :efu_spc_fuse_ixfer_en => [:spc, :efu_spc_fuse_ixfer_en]
  port :efu_spc_fuse_dxfer_en => [:spc, :efu_spc_fuse_dxfer_en]
  port :efu_spc_fuse_iclr => [:spc, :efu_spc_fuse_iclr]
  port :efu_spc_fuse_dclr => [:spc, :efu_spc_fuse_dclr]
  port [:spc, :spc_efu_fuse_ddata] => :spc_efu_fuse_ddata
  port [:spc, :spc_efu_fuse_idata] => :spc_efu_fuse_idata
  port [:spc, :spc_efu_fuse_ixfer_en] => :spc_efu_fuse_ixfer_en
  port [:spc, :spc_efu_fuse_dxfer_en] => :spc_efu_fuse_dxfer_en
  port :vnw_ary0 => [:spc, :vnw_ary0]
  port :vnw_ary1 => [:spc, :vnw_ary1]
  port :tcu_spc_lbist_start => [:spc, :tcu_spc_lbist_start]
  port :tcu_spc_lbist_scan_in => [:spc, :tcu_spc_lbist_scan_in]
  port :tcu_spc_lbist_pgm => [:spc, :tcu_spc_lbist_pgm]
  port :tcu_spc_test_mode => [:spc, :tcu_spc_test_mode]
  port [:spc, :spc_tcu_lbist_done] => :spc_tcu_lbist_done
  port [:spc, :spc_tcu_lbist_scan_out] => :spc_tcu_lbist_scan_out
  port :dmo_din => [:spc, :dmo_din]
  port :dmo_coresel => [:spc, :dmo_coresel]
  port :dmo_icmuxctl => [:spc, :dmo_icmuxctl]
  port :dmo_dcmuxctl => [:spc, :dmo_dcmuxctl]
  port [:spc, :dmo_dout] => :spc_dmo_dout
  port :ncu_spc_l2_idx_hash_en => [:spc, :ncu_spc_l2_idx_hash_en]
  port :cpx_spc0_data_cx2 => [:spc, :cpx_spc_data_cx]
  port :pcx_spc0_grant_px => [:spc, :pcx_spc_grant_px]
  port [:spc, :spc_pcx_req_pq] => :spc0_pcx_req_pq
  port [:spc, :spc_pcx_atm_pq] => :spc0_pcx_atm_pq
  port [:spc, :spc_pcx_data_pa] => :spc0_pcx_data_pa
  port :tcu_core_running => [:spc, :tcu_core_running]
  port [:spc, :spc_core_running_status] => :spc_spc_core_running_status
  port :power_throttle => [:spc, :power_throttle]
  port [:spc, :spc_dbg_instr_cmt_grp0] => :spc_spc_dbg_instr_cmt_grp0
  port [:spc, :spc_dbg_instr_cmt_grp1] => :spc_spc_dbg_instr_cmt_grp1
  port :hver_mask_minor_rev => [:spc, :hver_mask_minor_rev]
  port :ccu_slow_cmp_sync_en => [:spc, :ccu_slow_cmp_sync_en]
  port :ccu_cmp_slow_sync_en => [:spc, :ccu_cmp_slow_sync_en]

  instance :spc2wbm0, Spc2wbm
  port [:spc2wbm0, :monitor] => :tag0
  port :gclk => [:spc2wbm0, :sys_clock_i]
  port :spc2wbm0_sys_reset_i => [:spc2wbm0, :sys_reset_i]
  port :sys_interrupt_source_i => [:spc2wbm0, :sys_interrupt_source_i]
  port :spc2wbm0_spc_req_i => [:spc2wbm0, :spc_req_i]
  port :pcx_sctag0_atm_px1 => [:spc2wbm0, :spc_atom_i]
  port :spc_packetout_i_0 => [:spc2wbm0, :spc_packetout_i]
  port [:spc2wbm0, :spc_grant_o] => :spc2wbm0_spc_grant_o
  port [:spc2wbm0, :spc_ready_o] => :spc_ready_o_0
  port [:spc2wbm0, :spc_packetin_o] => :spc2wbm0_spc_packetin_o
  port [:spc2wbm0, :spc_stallreq_o] => :sctag0_pcx_stall_pq
  port :wbm_ack_i0 => [:spc2wbm0, :wbm_ack_i]
  port :wbm_data_i0 => [:spc2wbm0, :wbm_data_i]
  port [:spc2wbm0, :wbm_cycle_o] => :wbm_cycle_o0
  port [:spc2wbm0, :wbm_strobe_o] => :wbm_strobe_o0
  port [:spc2wbm0, :wbm_we_o] => :wbm_we_o0
  port [:spc2wbm0, :wbm_addr_o] => :spc2wbm0_wbm_addr_o
  port [:spc2wbm0, :wbm_data_o] => :spc2wbm0_wbm_data_o
  port [:spc2wbm0, :wbm_sel_o] => :spc2wbm0_wbm_sel_o

  instance :spc2wbm1, Spc2wbm
  port [:spc2wbm1, :monitor] => :tag1
  port :gclk => [:spc2wbm1, :sys_clock_i]
  port :spc2wbm1_sys_reset_i => [:spc2wbm1, :sys_reset_i]
  port :sys_interrupt_source_i => [:spc2wbm1, :sys_interrupt_source_i]
  port :spc2wbm1_spc_req_i => [:spc2wbm1, :spc_req_i]
  port :pcx_sctag1_atm_px1 => [:spc2wbm1, :spc_atom_i]
  port :spc_packetout_i_1 => [:spc2wbm1, :spc_packetout_i]
  port [:spc2wbm1, :spc_ready_o] => :spc_ready_o_1
  port [:spc2wbm1, :spc_packetin_o] => :spc2wbm1_spc_packetin_o
  port [:spc2wbm1, :spc_stallreq_o] => :sctag1_pcx_stall_pq
  port :wbm_ack_i1 => [:spc2wbm1, :wbm_ack_i]
  port :wbm_data_i1 => [:spc2wbm1, :wbm_data_i]
  port [:spc2wbm1, :wbm_cycle_o] => :wbm_cycle_o1
  port [:spc2wbm1, :wbm_strobe_o] => :wbm_strobe_o1
  port [:spc2wbm1, :wbm_we_o] => :wbm_we_o1
  port [:spc2wbm1, :wbm_addr_o] => :spc2wbm1_wbm_addr_o
  port [:spc2wbm1, :wbm_data_o] => :spc2wbm1_wbm_data_o
  port [:spc2wbm1, :wbm_sel_o] => :spc2wbm1_wbm_sel_o

  instance :spc2wbm_ncu, Spc2wbm
  port :gclk => [:spc2wbm_ncu, :sys_clock_i]
  port :spc2wbm_ncu_sys_reset_i => [:spc2wbm_ncu, :sys_reset_i]
  port :sys_interrupt_source_i => [:spc2wbm_ncu, :sys_interrupt_source_i]
  port :spc2wbm_ncu_spc_req_i => [:spc2wbm_ncu, :spc_req_i]
  port :spc2wbm_ncu_spc_atom_i => [:spc2wbm_ncu, :spc_atom_i]
  port :pcx_fpio_data_px2 => [:spc2wbm_ncu, :spc_packetout_i]
  port [:spc2wbm_ncu, :spc_grant_o] => :spc2wbm_ncu_spc_grant_o
  port [:spc2wbm_ncu, :spc_ready_o] => :spc2wbm_ncu_spc_ready_o
  port [:spc2wbm_ncu, :spc_packetin_o] => :io_cpx_data_ca
  port [:spc2wbm_ncu, :spc_stallreq_o] => :io_pcx_stall_pq
  port :wbm_ack_i8 => [:spc2wbm_ncu, :wbm_ack_i]
  port :wbm_data_i8 => [:spc2wbm_ncu, :wbm_data_i]
  port [:spc2wbm_ncu, :wbm_cycle_o] => :wbm_cycle_o8
  port [:spc2wbm_ncu, :wbm_strobe_o] => :wbm_strobe_o8
  port [:spc2wbm_ncu, :wbm_we_o] => :wbm_we_o8
  port [:spc2wbm_ncu, :wbm_addr_o] => :spc2wbm_ncu_wbm_addr_o
  port [:spc2wbm_ncu, :wbm_data_o] => :spc2wbm_ncu_wbm_data_o
  port [:spc2wbm_ncu, :wbm_sel_o] => :spc2wbm_ncu_wbm_sel_o

  instance :ccx, Ccx
  port :cmp_gclk_c2_ccx_left => [:ccx, :cmp_gclk_c2_ccx_left]
  port :cmp_gclk_c2_ccx_right => [:ccx, :cmp_gclk_c2_ccx_right]
  port :scan_in => [:ccx, :scan_in]
  port :tcu_pce_ov => [:ccx, :tcu_pce_ov]
  port :gl_ccx_clk_stop_left => [:ccx, :gl_ccx_clk_stop_left]
  port :gl_ccx_clk_stop_right => [:ccx, :gl_ccx_clk_stop_right]
  port :tcu_aclk => [:ccx, :tcu_aclk]
  port :tcu_bclk => [:ccx, :tcu_bclk]
  port :tcu_scan_en => [:ccx, :tcu_scan_en]
  port :cluster_arst_l => [:ccx, :cluster_arst_l]
  port :tcu_atpg_mode => [:ccx, :tcu_atpg_mode]
  port :cpu_rep0_in => [:ccx, :cpu_rep0_in]
  port [:ccx, :cpu_rep0_out] => :ccx_cpu_rep0_out
  port :cpu_rep1_in => [:ccx, :cpu_rep1_in]
  port [:ccx, :cpu_rep1_out] => :ccx_cpu_rep1_out
  port :ccx_lstg_in => [:ccx, :ccx_lstg_in]
  port [:ccx, :ccx_lstg_out] => :ccx_ccx_lstg_out
  port :ccx_rstg_in => [:ccx, :ccx_rstg_in]
  port [:ccx, :ccx_rstg_out] => :ccx_ccx_rstg_out
  port :spc0_pcx_data_pa => [:ccx, :spc0_pcx_data_pa]
  port :spc0_pcx_req_pq => [:ccx, :spc0_pcx_req_pq]
  port :spc0_pcx_atm_pq => [:ccx, :spc0_pcx_atm_pq]
  port :spc1_pcx_data_pa => [:ccx, :spc1_pcx_data_pa]
  port :spc1_pcx_req_pq => [:ccx, :spc1_pcx_req_pq]
  port :spc1_pcx_atm_pq => [:ccx, :spc1_pcx_atm_pq]
  port :spc2_pcx_data_pa => [:ccx, :spc2_pcx_data_pa]
  port :spc2_pcx_req_pq => [:ccx, :spc2_pcx_req_pq]
  port :spc2_pcx_atm_pq => [:ccx, :spc2_pcx_atm_pq]
  port :spc3_pcx_data_pa => [:ccx, :spc3_pcx_data_pa]
  port :spc3_pcx_req_pq => [:ccx, :spc3_pcx_req_pq]
  port :spc3_pcx_atm_pq => [:ccx, :spc3_pcx_atm_pq]
  port :spc4_pcx_data_pa => [:ccx, :spc4_pcx_data_pa]
  port :spc4_pcx_req_pq => [:ccx, :spc4_pcx_req_pq]
  port :spc4_pcx_atm_pq => [:ccx, :spc4_pcx_atm_pq]
  port :spc5_pcx_data_pa => [:ccx, :spc5_pcx_data_pa]
  port :spc5_pcx_req_pq => [:ccx, :spc5_pcx_req_pq]
  port :spc5_pcx_atm_pq => [:ccx, :spc5_pcx_atm_pq]
  port :spc6_pcx_data_pa => [:ccx, :spc6_pcx_data_pa]
  port :spc6_pcx_req_pq => [:ccx, :spc6_pcx_req_pq]
  port :spc6_pcx_atm_pq => [:ccx, :spc6_pcx_atm_pq]
  port :spc7_pcx_data_pa => [:ccx, :spc7_pcx_data_pa]
  port :spc7_pcx_req_pq => [:ccx, :spc7_pcx_req_pq]
  port :spc7_pcx_atm_pq => [:ccx, :spc7_pcx_atm_pq]
  port :io_pcx_stall_pq => [:ccx, :io_pcx_stall_pq]
  port :sctag0_pcx_stall_pq => [:ccx, :sctag0_pcx_stall_pq]
  port :sctag1_pcx_stall_pq => [:ccx, :sctag1_pcx_stall_pq]
  port :sctag2_pcx_stall_pq => [:ccx, :sctag2_pcx_stall_pq]
  port :sctag3_pcx_stall_pq => [:ccx, :sctag3_pcx_stall_pq]
  port :sctag4_pcx_stall_pq => [:ccx, :sctag4_pcx_stall_pq]
  port :sctag5_pcx_stall_pq => [:ccx, :sctag5_pcx_stall_pq]
  port :sctag6_pcx_stall_pq => [:ccx, :sctag6_pcx_stall_pq]
  port :sctag7_pcx_stall_pq => [:ccx, :sctag7_pcx_stall_pq]
  port [:ccx, :pcx_spc0_grant_px] => :ccx_pcx_spc0_grant_px
  port [:ccx, :pcx_spc1_grant_px] => :ccx_pcx_spc1_grant_px
  port [:ccx, :pcx_spc2_grant_px] => :ccx_pcx_spc2_grant_px
  port [:ccx, :pcx_spc3_grant_px] => :ccx_pcx_spc3_grant_px
  port [:ccx, :pcx_spc4_grant_px] => :ccx_pcx_spc4_grant_px
  port [:ccx, :pcx_spc5_grant_px] => :ccx_pcx_spc5_grant_px
  port [:ccx, :pcx_spc6_grant_px] => :ccx_pcx_spc6_grant_px
  port [:ccx, :pcx_spc7_grant_px] => :ccx_pcx_spc7_grant_px
  port [:ccx, :pcx_fpio_data_px2] => :ccx_pcx_fpio_data_px2
  port [:ccx, :pcx_fpio_data_rdy_px1] => :spc_req_i_8
  port [:ccx, :pcx_sctag0_atm_px1] => :pcx_sctag0_atm_px1
  port [:ccx, :pcx_sctag0_data_px2] => :ccx_pcx_sctag0_data_px2
  port [:ccx, :pcx_sctag0_data_rdy_px1] => :pcx_sctag0_data_rdy_px1
  port [:ccx, :pcx_sctag1_atm_px1] => :pcx_sctag1_atm_px1
  port [:ccx, :pcx_sctag1_data_px2] => :ccx_pcx_sctag1_data_px2
  port [:ccx, :pcx_sctag1_data_rdy_px1] => :pcx_sctag1_data_rdy_px1
  port [:ccx, :pcx_sctag2_atm_px1] => :pcx_sctag2_atm_px1
  port [:ccx, :pcx_sctag2_data_px2] => :ccx_pcx_sctag2_data_px2
  port [:ccx, :pcx_sctag2_data_rdy_px1] => :pcx_sctag2_data_rdy_px1
  port [:ccx, :pcx_sctag3_atm_px1] => :pcx_sctag3_atm_px1
  port [:ccx, :pcx_sctag3_data_px2] => :ccx_pcx_sctag3_data_px2
  port [:ccx, :pcx_sctag3_data_rdy_px1] => :pcx_sctag3_data_rdy_px1
  port [:ccx, :pcx_sctag4_atm_px1] => :pcx_sctag4_atm_px1
  port [:ccx, :pcx_sctag4_data_px2] => :ccx_pcx_sctag4_data_px2
  port [:ccx, :pcx_sctag4_data_rdy_px1] => :pcx_sctag4_data_rdy_px1
  port [:ccx, :pcx_sctag5_atm_px1] => :pcx_sctag5_atm_px1
  port [:ccx, :pcx_sctag5_data_px2] => :ccx_pcx_sctag5_data_px2
  port [:ccx, :pcx_sctag5_data_rdy_px1] => :pcx_sctag5_data_rdy_px1
  port [:ccx, :pcx_sctag6_atm_px1] => :pcx_sctag6_atm_px1
  port [:ccx, :pcx_sctag6_data_px2] => :ccx_pcx_sctag6_data_px2
  port [:ccx, :pcx_sctag6_data_rdy_px1] => :pcx_sctag6_data_rdy_px1
  port [:ccx, :pcx_sctag7_atm_px1] => :pcx_sctag7_atm_px1
  port [:ccx, :pcx_sctag7_data_px2] => :ccx_pcx_sctag7_data_px2
  port [:ccx, :pcx_sctag7_data_rdy_px1] => :pcx_sctag7_data_rdy_px1
  port :io_cpx_data_ca => [:ccx, :io_cpx_data_ca]
  port :io_cpx_req_cq => [:ccx, :io_cpx_req_cq]
  port :ccx_sctag0_cpx_atom_cq => [:ccx, :sctag0_cpx_atom_cq]
  port :spc_packetin_o_0 => [:ccx, :sctag0_cpx_data_ca]
  port :ccx_sctag0_cpx_req_cq => [:ccx, :sctag0_cpx_req_cq]
  port :ccx_sctag1_cpx_atom_cq => [:ccx, :sctag1_cpx_atom_cq]
  port :spc_packetin_o_1 => [:ccx, :sctag1_cpx_data_ca]
  port :ccx_sctag1_cpx_req_cq => [:ccx, :sctag1_cpx_req_cq]
  port :sctag2_cpx_atom_cq => [:ccx, :sctag2_cpx_atom_cq]
  port :sctag2_cpx_data_ca => [:ccx, :sctag2_cpx_data_ca]
  port :sctag2_cpx_req_cq => [:ccx, :sctag2_cpx_req_cq]
  port :sctag3_cpx_atom_cq => [:ccx, :sctag3_cpx_atom_cq]
  port :sctag3_cpx_data_ca => [:ccx, :sctag3_cpx_data_ca]
  port :sctag3_cpx_req_cq => [:ccx, :sctag3_cpx_req_cq]
  port :sctag4_cpx_atom_cq => [:ccx, :sctag4_cpx_atom_cq]
  port :sctag4_cpx_data_ca => [:ccx, :sctag4_cpx_data_ca]
  port :sctag4_cpx_req_cq => [:ccx, :sctag4_cpx_req_cq]
  port :sctag5_cpx_atom_cq => [:ccx, :sctag5_cpx_atom_cq]
  port :sctag5_cpx_data_ca => [:ccx, :sctag5_cpx_data_ca]
  port :sctag5_cpx_req_cq => [:ccx, :sctag5_cpx_req_cq]
  port :sctag6_cpx_atom_cq => [:ccx, :sctag6_cpx_atom_cq]
  port :sctag6_cpx_data_ca => [:ccx, :sctag6_cpx_data_ca]
  port :sctag6_cpx_req_cq => [:ccx, :sctag6_cpx_req_cq]
  port :sctag7_cpx_atom_cq => [:ccx, :sctag7_cpx_atom_cq]
  port :sctag7_cpx_data_ca => [:ccx, :sctag7_cpx_data_ca]
  port :sctag7_cpx_req_cq => [:ccx, :sctag7_cpx_req_cq]
  port [:ccx, :cpx_io_grant_cx] => :ccx_cpx_io_grant_cx
  port [:ccx, :cpx_sctag0_grant_cx] => :ccx_cpx_sctag0_grant_cx
  port [:ccx, :cpx_sctag1_grant_cx] => :ccx_cpx_sctag1_grant_cx
  port [:ccx, :cpx_sctag2_grant_cx] => :ccx_cpx_sctag2_grant_cx
  port [:ccx, :cpx_sctag3_grant_cx] => :ccx_cpx_sctag3_grant_cx
  port [:ccx, :cpx_sctag4_grant_cx] => :ccx_cpx_sctag4_grant_cx
  port [:ccx, :cpx_sctag5_grant_cx] => :ccx_cpx_sctag5_grant_cx
  port [:ccx, :cpx_sctag6_grant_cx] => :ccx_cpx_sctag6_grant_cx
  port [:ccx, :cpx_sctag7_grant_cx] => :ccx_cpx_sctag7_grant_cx
  port [:ccx, :cpx_spc0_data_cx2] => :ccx_cpx_spc0_data_cx2
  port [:ccx, :cpx_spc1_data_cx2] => :ccx_cpx_spc1_data_cx2
  port [:ccx, :cpx_spc2_data_cx2] => :ccx_cpx_spc2_data_cx2
  port [:ccx, :cpx_spc3_data_cx2] => :ccx_cpx_spc3_data_cx2
  port [:ccx, :cpx_spc4_data_cx2] => :ccx_cpx_spc4_data_cx2
  port [:ccx, :cpx_spc5_data_cx2] => :ccx_cpx_spc5_data_cx2
  port [:ccx, :cpx_spc6_data_cx2] => :ccx_cpx_spc6_data_cx2
  port [:ccx, :cpx_spc7_data_cx2] => :ccx_cpx_spc7_data_cx2

  behavior do
    tcu_clk_stop <= lit(0, width: 1)
    tcu_dectest <= lit(1, width: 1)
    tcu_muxtest <= lit(1, width: 1)
    tcu_array_wr_inhibit <= lit(0, width: 1)
    tcu_se_scancollar_in <= lit(0, width: 1)
    tcu_se_scancollar_out <= lit(0, width: 1)
    rst_wmr_protect <= lit(0, width: 1)
    tcu_shscan_pce_ov <= lit(0, width: 1)
    tcu_shscan_clk_stop <= lit(0, width: 1)
    tcu_shscan_aclk <= lit(0, width: 1)
    tcu_shscan_bclk <= lit(0, width: 1)
    tcu_shscan_scan_in <= lit(0, width: 1)
    tcu_shscan_scan_en <= lit(0, width: 1)
    tcu_shscanid <= lit(0, width: 3)
    tcu_spc_mbist_scan_in <= lit(0, width: 1)
    tcu_mbist_bisi_en <= lit(0, width: 1)
    tcu_spc_mbist_start <= lit(0, width: 1)
    tcu_mbist_user_mode <= lit(0, width: 1)
    const_cpuid <= lit(0, width: 3)
    tcu_ss_mode <= lit(0, width: 1)
    tcu_do_mode <= lit(0, width: 1)
    tcu_ss_request <= lit(0, width: 1)
    ncu_cmp_tick_enable <= lit(1, width: 1)
    ncu_wmr_vec_mask <= lit(1, width: 1)
    ncu_spc_pm <= lit(1, width: 1)
    ncu_spc_ba01 <= lit(1, width: 1)
    ncu_spc_ba23 <= lit(0, width: 1)
    ncu_spc_ba45 <= lit(0, width: 1)
    ncu_spc_ba67 <= lit(0, width: 1)
    efu_spc_fuse_data <= lit(0, width: 1)
    efu_spc_fuse_ixfer_en <= lit(0, width: 1)
    efu_spc_fuse_dxfer_en <= lit(0, width: 1)
    efu_spc_fuse_iclr <= lit(0, width: 1)
    efu_spc_fuse_dclr <= lit(0, width: 1)
    vnw_ary0 <= lit(1, width: 1)
    vnw_ary1 <= lit(1, width: 1)
    tcu_spc_lbist_start <= lit(0, width: 1)
    tcu_spc_lbist_scan_in <= lit(0, width: 1)
    tcu_spc_lbist_pgm <= lit(0, width: 1)
    tcu_spc_test_mode <= lit(0, width: 1)
    dmo_din <= lit(0, width: 36)
    dmo_coresel <= lit(0, width: 1)
    dmo_icmuxctl <= lit(0, width: 1)
    dmo_dcmuxctl <= lit(0, width: 1)
    ncu_spc_l2_idx_hash_en <= lit(0, width: 1)
    tcu_core_running <= enabled
    power_throttle <= lit(0, width: 3)
    hver_mask_minor_rev <= lit(0, width: 4)
    ccu_slow_cmp_sync_en <= lit(1, width: 1)
    ccu_cmp_slow_sync_en <= lit(1, width: 1)
    cmp_gclk_c2_ccx_left <= gclk
    cmp_gclk_c2_ccx_right <= gclk
    scan_in <= lit(0, width: 2)
    tcu_pce_ov <= lit(0, width: 1)
    gl_ccx_clk_stop_left <= lit(0, width: 1)
    gl_ccx_clk_stop_right <= lit(0, width: 1)
    tcu_bclk <= lit(0, width: 1)
    tcu_scan_en <= lit(0, width: 1)
    tcu_atpg_mode <= lit(0, width: 1)
    scan_out <= lit(0, width: 2)
    dmo_dout <= spc_dmo_dout
    spc_core_running_status <= spc_spc_core_running_status
    spc_dbg_instr_cmt_grp0 <= spc_spc_dbg_instr_cmt_grp0
    spc_dbg_instr_cmt_grp1 <= spc_spc_dbg_instr_cmt_grp1
    spc2wbm0_sys_reset_i <= (~cluster_arst_l)
    spc2wbm0_spc_req_i <= cat(lit(0, width: 4), pcx_sctag0_data_rdy_px1)
    spc_grant_o <= spc2wbm0_spc_grant_o
    spc_packetin_o_0 <= spc2wbm0_spc_packetin_o
    wbm_addr_o0 <= spc2wbm0_wbm_addr_o
    wbm_data_o0 <= spc2wbm0_wbm_data_o
    wbm_sel_o0 <= spc2wbm0_wbm_sel_o
    spc2wbm1_sys_reset_i <= (~cluster_arst_l)
    spc2wbm1_spc_req_i <= cat(lit(0, width: 4), pcx_sctag1_data_rdy_px1)
    spc_packetin_o_1 <= spc2wbm1_spc_packetin_o
    wbm_addr_o1 <= spc2wbm1_wbm_addr_o
    wbm_data_o1 <= spc2wbm1_wbm_data_o
    wbm_sel_o1 <= spc2wbm1_wbm_sel_o
    spc2wbm_ncu_sys_reset_i <= (~cluster_arst_l)
    spc2wbm_ncu_spc_req_i <= cat(lit(0, width: 4), spc_req_i_8)
    spc2wbm_ncu_spc_atom_i <= lit(0, width: 1)
    spc_grant_o_8 <= spc2wbm_ncu_spc_grant_o.resize(1)
    io_cpx_req_cq <= spc2wbm_ncu_spc_ready_o.resize(8)
    wbm_addr_o8 <= spc2wbm_ncu_wbm_addr_o
    wbm_data_o8 <= spc2wbm_ncu_wbm_data_o
    wbm_sel_o8 <= spc2wbm_ncu_wbm_sel_o
    cpu_rep0_out <= ccx_cpu_rep0_out
    cpu_rep1_out <= ccx_cpu_rep1_out
    ccx_lstg_out <= ccx_ccx_lstg_out
    ccx_rstg_out <= ccx_ccx_rstg_out
    pcx_spc0_grant_px <= ccx_pcx_spc0_grant_px
    pcx_spc1_grant_px <= ccx_pcx_spc1_grant_px
    pcx_spc2_grant_px <= ccx_pcx_spc2_grant_px
    pcx_spc3_grant_px <= ccx_pcx_spc3_grant_px
    pcx_spc4_grant_px <= ccx_pcx_spc4_grant_px
    pcx_spc5_grant_px <= ccx_pcx_spc5_grant_px
    pcx_spc6_grant_px <= ccx_pcx_spc6_grant_px
    pcx_spc7_grant_px <= ccx_pcx_spc7_grant_px
    pcx_fpio_data_px2 <= ccx_pcx_fpio_data_px2
    spc_packetout_i_0 <= ccx_pcx_sctag0_data_px2
    spc_packetout_i_1 <= ccx_pcx_sctag1_data_px2
    pcx_sctag2_data_px2 <= ccx_pcx_sctag2_data_px2
    pcx_sctag3_data_px2 <= ccx_pcx_sctag3_data_px2
    pcx_sctag4_data_px2 <= ccx_pcx_sctag4_data_px2
    pcx_sctag5_data_px2 <= ccx_pcx_sctag5_data_px2
    pcx_sctag6_data_px2 <= ccx_pcx_sctag6_data_px2
    pcx_sctag7_data_px2 <= ccx_pcx_sctag7_data_px2
    ccx_sctag0_cpx_atom_cq <= lit(0, width: 1)
    ccx_sctag0_cpx_req_cq <= spc_ready_o_0.resize(8)
    ccx_sctag1_cpx_atom_cq <= lit(0, width: 1)
    ccx_sctag1_cpx_req_cq <= spc_ready_o_1.resize(8)
    cpx_io_grant_cx <= ccx_cpx_io_grant_cx
    cpx_sctag0_grant_cx <= ccx_cpx_sctag0_grant_cx
    cpx_sctag1_grant_cx <= ccx_cpx_sctag1_grant_cx
    cpx_sctag2_grant_cx <= ccx_cpx_sctag2_grant_cx
    cpx_sctag3_grant_cx <= ccx_cpx_sctag3_grant_cx
    cpx_sctag4_grant_cx <= ccx_cpx_sctag4_grant_cx
    cpx_sctag5_grant_cx <= ccx_cpx_sctag5_grant_cx
    cpx_sctag6_grant_cx <= ccx_cpx_sctag6_grant_cx
    cpx_sctag7_grant_cx <= ccx_cpx_sctag7_grant_cx
    cpx_spc0_data_cx2 <= ccx_cpx_spc0_data_cx2
    cpx_spc1_data_cx2 <= ccx_cpx_spc1_data_cx2
    cpx_spc2_data_cx2 <= ccx_cpx_spc2_data_cx2
    cpx_spc3_data_cx2 <= ccx_cpx_spc3_data_cx2
    cpx_spc4_data_cx2 <= ccx_cpx_spc4_data_cx2
    cpx_spc5_data_cx2 <= ccx_cpx_spc5_data_cx2
    cpx_spc6_data_cx2 <= ccx_cpx_spc6_data_cx2
    cpx_spc7_data_cx2 <= ccx_cpx_spc7_data_cx2
  end
end
