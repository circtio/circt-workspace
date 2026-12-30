# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# /*
#  * Simply RISC S1 Core Top-Level
#  *
#  * (C) 2007 Simply RISC LLP
#  * AUTHOR: Fabrizio Fazzino <fabrizio.fazzino@srisc.com>
#  *
#  * LICENSE:
#  * This is a Free Hardware Design; you can redistribute it and/or
#  * modify it under the terms of the GNU General Public License
#  * version 2 as published by the Free Software Foundation.
#  * The above named program is distributed in the hope that it will
#  * be useful, but WITHOUT ANY WARRANTY; without even the implied
#  * warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#  * See the GNU General Public License for more details.
#  *
#  * DESCRIPTION:
#  * This block implements the top-level of the S1 Core.
#  * It is just a schematic with four instances:
#  * 1) one single SPARC Core of the OpenSPARC T1;
#  * 2) a SPARC Core to Wishbone Master bridge;
#  * 3) a Reset Controller;
#  * 4) an Interrupt Controller.
#  *
#  */

# os2wb/s1_top.v:26 (fixed configuration)
class S1Top < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "s1_top"
  end

  input :sys_clock_i
  input :sys_reset_i
  input :eth_irq_i
  input :wbm_ack_i
  input :wbm_data_i, width: 64
  output :wbm_cycle_o
  output :wbm_strobe_o
  output :wbm_we_o
  output :wbm_addr_o, width: 64
  output :wbm_data_o, width: 64
  output :wbm_sel_o, width: 8

  wire :spc_pcx_req_pq, width: 5
  wire :spc_pcx_atom_pq
  wire :spc_pcx_data_pa, width: 124
  wire :spc1_pcx_req_pq, width: 5
  wire :spc1_pcx_atom_pq
  wire :spc1_pcx_data_pa, width: 124
  wire :pcx_spc_grant_px, width: 5
  wire :cpx_spc_data_rdy_cx2
  wire :cpx_spc_data_cx2, width: 145
  wire :pcx1_spc_grant_px, width: 5
  wire :cpx1_spc_data_rdy_cx2
  wire :cpx1_spc_data_cx2, width: 145
  wire :const_cpuid, width: 4
  wire :const_cpuid1, width: 4
  wire :const_maskid, width: 8
  wire :ctu_tck
  wire :ctu_sscan_se
  wire :ctu_sscan_snap
  wire :ctu_sscan_tid, width: 4
  wire :ctu_tst_mbist_enable
  wire :efc_spc_fuse_clk1
  wire :efc_spc_fuse_clk2
  wire :efc_spc_ifuse_ashift
  wire :efc_spc_ifuse_dshift
  wire :efc_spc_ifuse_data
  wire :efc_spc_dfuse_ashift
  wire :efc_spc_dfuse_dshift
  wire :efc_spc_dfuse_data
  wire :ctu_tst_macrotest
  wire :ctu_tst_scan_disable
  wire :ctu_tst_short_chain
  wire :global_shift_enable
  wire :ctu_tst_scanmode
  wire :spc_scanin0
  wire :spc_scanin1
  wire :cluster_cken
  wire :gclk
  wire :cmp_grst_l
  wire :cmp_arst_l
  wire :ctu_tst_pre_grst_l
  wire :adbginit_l
  wire :gdbginit_l
  wire :sys_reset_final
  wire :pcx_spc_grant_px_fifo, width: 5
  wire :pcx1_spc_grant_px_fifo, width: 5
  wire :fp_req
  wire :fp_pcx, width: 124
  wire :fp_rdy, width: 8
  wire :fp_cpx, width: 145
  wire :os2wb_inst_rstn
  wire :os2wb_inst_fp_rdy
  wire :os2wb_inst_eth_int
  wire :fpu_inst_si

  instance :sparc_0, Sparc
  port [:sparc_0, :spc_pcx_req_pq] => :spc_pcx_req_pq
  port [:sparc_0, :spc_pcx_atom_pq] => :spc_pcx_atom_pq
  port [:sparc_0, :spc_pcx_data_pa] => :spc_pcx_data_pa
  port :pcx_spc_grant_px => [:sparc_0, :pcx_spc_grant_px]
  port :cpx_spc_data_rdy_cx2 => [:sparc_0, :cpx_spc_data_rdy_cx2]
  port :cpx_spc_data_cx2 => [:sparc_0, :cpx_spc_data_cx2]
  port :const_cpuid => [:sparc_0, :const_cpuid]
  port :const_maskid => [:sparc_0, :const_maskid]
  port :ctu_tck => [:sparc_0, :ctu_tck]
  port :ctu_sscan_se => [:sparc_0, :ctu_sscan_se]
  port :ctu_sscan_snap => [:sparc_0, :ctu_sscan_snap]
  port :ctu_sscan_tid => [:sparc_0, :ctu_sscan_tid]
  port :ctu_tst_mbist_enable => [:sparc_0, :ctu_tst_mbist_enable]
  port :efc_spc_fuse_clk1 => [:sparc_0, :efc_spc_fuse_clk1]
  port :efc_spc_fuse_clk2 => [:sparc_0, :efc_spc_fuse_clk2]
  port :efc_spc_ifuse_ashift => [:sparc_0, :efc_spc_ifuse_ashift]
  port :efc_spc_ifuse_dshift => [:sparc_0, :efc_spc_ifuse_dshift]
  port :efc_spc_ifuse_data => [:sparc_0, :efc_spc_ifuse_data]
  port :efc_spc_dfuse_ashift => [:sparc_0, :efc_spc_dfuse_ashift]
  port :efc_spc_dfuse_dshift => [:sparc_0, :efc_spc_dfuse_dshift]
  port :efc_spc_dfuse_data => [:sparc_0, :efc_spc_dfuse_data]
  port :ctu_tst_macrotest => [:sparc_0, :ctu_tst_macrotest]
  port :ctu_tst_scan_disable => [:sparc_0, :ctu_tst_scan_disable]
  port :ctu_tst_short_chain => [:sparc_0, :ctu_tst_short_chain]
  port :global_shift_enable => [:sparc_0, :global_shift_enable]
  port :ctu_tst_scanmode => [:sparc_0, :ctu_tst_scanmode]
  port :spc_scanin0 => [:sparc_0, :spc_scanin0]
  port :spc_scanin1 => [:sparc_0, :spc_scanin1]
  port :cluster_cken => [:sparc_0, :cluster_cken]
  port :gclk => [:sparc_0, :gclk]
  port :cmp_grst_l => [:sparc_0, :cmp_grst_l]
  port :cmp_arst_l => [:sparc_0, :cmp_arst_l]
  port :ctu_tst_pre_grst_l => [:sparc_0, :ctu_tst_pre_grst_l]
  port :adbginit_l => [:sparc_0, :adbginit_l]
  port :gdbginit_l => [:sparc_0, :gdbginit_l]

  instance :sparc_1, Sparc
  port [:sparc_1, :spc_pcx_req_pq] => :spc1_pcx_req_pq
  port [:sparc_1, :spc_pcx_atom_pq] => :spc1_pcx_atom_pq
  port [:sparc_1, :spc_pcx_data_pa] => :spc1_pcx_data_pa
  port :pcx1_spc_grant_px => [:sparc_1, :pcx_spc_grant_px]
  port :cpx1_spc_data_rdy_cx2 => [:sparc_1, :cpx_spc_data_rdy_cx2]
  port :cpx1_spc_data_cx2 => [:sparc_1, :cpx_spc_data_cx2]
  port :const_cpuid1 => [:sparc_1, :const_cpuid]
  port :const_maskid => [:sparc_1, :const_maskid]
  port :ctu_tck => [:sparc_1, :ctu_tck]
  port :ctu_sscan_se => [:sparc_1, :ctu_sscan_se]
  port :ctu_sscan_snap => [:sparc_1, :ctu_sscan_snap]
  port :ctu_sscan_tid => [:sparc_1, :ctu_sscan_tid]
  port :ctu_tst_mbist_enable => [:sparc_1, :ctu_tst_mbist_enable]
  port :efc_spc_fuse_clk1 => [:sparc_1, :efc_spc_fuse_clk1]
  port :efc_spc_fuse_clk2 => [:sparc_1, :efc_spc_fuse_clk2]
  port :efc_spc_ifuse_ashift => [:sparc_1, :efc_spc_ifuse_ashift]
  port :efc_spc_ifuse_dshift => [:sparc_1, :efc_spc_ifuse_dshift]
  port :efc_spc_ifuse_data => [:sparc_1, :efc_spc_ifuse_data]
  port :efc_spc_dfuse_ashift => [:sparc_1, :efc_spc_dfuse_ashift]
  port :efc_spc_dfuse_dshift => [:sparc_1, :efc_spc_dfuse_dshift]
  port :efc_spc_dfuse_data => [:sparc_1, :efc_spc_dfuse_data]
  port :ctu_tst_macrotest => [:sparc_1, :ctu_tst_macrotest]
  port :ctu_tst_scan_disable => [:sparc_1, :ctu_tst_scan_disable]
  port :ctu_tst_short_chain => [:sparc_1, :ctu_tst_short_chain]
  port :global_shift_enable => [:sparc_1, :global_shift_enable]
  port :ctu_tst_scanmode => [:sparc_1, :ctu_tst_scanmode]
  port :spc_scanin0 => [:sparc_1, :spc_scanin0]
  port :spc_scanin1 => [:sparc_1, :spc_scanin1]
  port :cluster_cken => [:sparc_1, :cluster_cken]
  port :gclk => [:sparc_1, :gclk]
  port :cmp_grst_l => [:sparc_1, :cmp_grst_l]
  port :cmp_arst_l => [:sparc_1, :cmp_arst_l]
  port :ctu_tst_pre_grst_l => [:sparc_1, :ctu_tst_pre_grst_l]
  port :adbginit_l => [:sparc_1, :adbginit_l]
  port :gdbginit_l => [:sparc_1, :gdbginit_l]

  instance :os2wb_inst, Os2wbDual
  port :sys_clock_i => [:os2wb_inst, :clk]
  port :os2wb_inst_rstn => [:os2wb_inst, :rstn]
  port :spc_pcx_req_pq => [:os2wb_inst, :pcx_req]
  port :spc_pcx_atom_pq => [:os2wb_inst, :pcx_atom]
  port :spc_pcx_data_pa => [:os2wb_inst, :pcx_data]
  port [:os2wb_inst, :pcx_grant] => :pcx_spc_grant_px
  port [:os2wb_inst, :cpx_ready] => :cpx_spc_data_rdy_cx2
  port [:os2wb_inst, :cpx_packet] => :cpx_spc_data_cx2
  port :spc1_pcx_req_pq => [:os2wb_inst, :pcx1_req]
  port :spc1_pcx_atom_pq => [:os2wb_inst, :pcx1_atom]
  port :spc1_pcx_data_pa => [:os2wb_inst, :pcx1_data]
  port [:os2wb_inst, :pcx1_grant] => :pcx1_spc_grant_px
  port [:os2wb_inst, :cpx1_ready] => :cpx1_spc_data_rdy_cx2
  port [:os2wb_inst, :cpx1_packet] => :cpx1_spc_data_cx2
  port :wbm_data_i => [:os2wb_inst, :wb_data_i]
  port :wbm_ack_i => [:os2wb_inst, :wb_ack]
  port [:os2wb_inst, :wb_cycle] => :wbm_cycle_o
  port [:os2wb_inst, :wb_strobe] => :wbm_strobe_o
  port [:os2wb_inst, :wb_we] => :wbm_we_o
  port [:os2wb_inst, :wb_sel] => :wbm_sel_o
  port [:os2wb_inst, :wb_addr] => :wbm_addr_o
  port [:os2wb_inst, :wb_data_o] => :wbm_data_o
  port [:os2wb_inst, :fp_pcx] => :fp_pcx
  port [:os2wb_inst, :fp_req] => :fp_req
  port :fp_cpx => [:os2wb_inst, :fp_cpx]
  port :os2wb_inst_fp_rdy => [:os2wb_inst, :fp_rdy]
  port :os2wb_inst_eth_int => [:os2wb_inst, :eth_int]

  instance :fpu_inst, Fpu
  port :fp_req => [:fpu_inst, :pcx_fpio_data_rdy_px2]
  port :fp_pcx => [:fpu_inst, :pcx_fpio_data_px2]
  port :cmp_arst_l => [:fpu_inst, :arst_l]
  port :cmp_grst_l => [:fpu_inst, :grst_l]
  port :gclk => [:fpu_inst, :gclk]
  port :cluster_cken => [:fpu_inst, :cluster_cken]
  port [:fpu_inst, :fp_cpx_req_cq] => :fp_rdy
  port [:fpu_inst, :fp_cpx_data_ca] => :fp_cpx
  port :ctu_tst_pre_grst_l => [:fpu_inst, :ctu_tst_pre_grst_l]
  port :global_shift_enable => [:fpu_inst, :global_shift_enable]
  port :ctu_tst_scan_disable => [:fpu_inst, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:fpu_inst, :ctu_tst_scanmode]
  port :ctu_tst_macrotest => [:fpu_inst, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:fpu_inst, :ctu_tst_short_chain]
  port :fpu_inst_si => [:fpu_inst, :si]

  instance :rst_ctrl_0, RstCtrl
  port :sys_clock_i => [:rst_ctrl_0, :sys_clock_i]
  port :sys_reset_i => [:rst_ctrl_0, :sys_reset_i]
  port [:rst_ctrl_0, :cluster_cken_o] => :cluster_cken
  port [:rst_ctrl_0, :gclk_o] => :gclk
  port [:rst_ctrl_0, :cmp_grst_o] => :cmp_grst_l
  port [:rst_ctrl_0, :cmp_arst_o] => :cmp_arst_l
  port [:rst_ctrl_0, :ctu_tst_pre_grst_o] => :ctu_tst_pre_grst_l
  port [:rst_ctrl_0, :adbginit_o] => :adbginit_l
  port [:rst_ctrl_0, :gdbginit_o] => :gdbginit_l
  port [:rst_ctrl_0, :sys_reset_final_o] => :sys_reset_final

  behavior do
    const_cpuid <= lit(0, width: 4)
    const_cpuid1 <= lit(1, width: 4)
    const_maskid <= lit(32, width: 8)
    ctu_tck <= lit(0, width: 1)
    ctu_sscan_se <= lit(0, width: 1)
    ctu_sscan_snap <= lit(0, width: 1)
    ctu_sscan_tid <= lit(1, width: 4)
    ctu_tst_mbist_enable <= lit(0, width: 1)
    efc_spc_fuse_clk1 <= lit(0, width: 1)
    efc_spc_fuse_clk2 <= lit(0, width: 1)
    efc_spc_ifuse_ashift <= lit(0, width: 1)
    efc_spc_ifuse_dshift <= lit(0, width: 1)
    efc_spc_ifuse_data <= lit(0, width: 1)
    efc_spc_dfuse_ashift <= lit(0, width: 1)
    efc_spc_dfuse_dshift <= lit(0, width: 1)
    efc_spc_dfuse_data <= lit(0, width: 1)
    ctu_tst_macrotest <= lit(0, width: 1)
    ctu_tst_scan_disable <= lit(0, width: 1)
    ctu_tst_short_chain <= lit(0, width: 1)
    global_shift_enable <= lit(0, width: 1)
    ctu_tst_scanmode <= lit(0, width: 1)
    spc_scanin0 <= lit(0, width: 1)
    spc_scanin1 <= lit(0, width: 1)
    os2wb_inst_rstn <= (~sys_reset_final)
    os2wb_inst_fp_rdy <= (fp_rdy != lit(0, width: 8))
    os2wb_inst_eth_int <= lit(0, width: 1)
    fpu_inst_si <= lit(0, width: 1)
  end
end
