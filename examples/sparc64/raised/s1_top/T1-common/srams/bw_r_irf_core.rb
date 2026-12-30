# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_irf.v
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

# T1-common/srams/bw_r_irf.v:1368 (fixed configuration)
class BwRIrfCore < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "bw_r_irf_core"
  end

  input :clk
  input :ifu_exu_ren1_d
  input :ifu_exu_ren2_d
  input :ifu_exu_ren3_d
  input :thr_rs1, width: 7
  input :thr_rs2, width: 7
  input :thr_rs3, width: 7
  input :thr_rs3h, width: 7
  output :irf_byp_rs1_data_d, width: 72
  output :irf_byp_rs2_data_d, width: 72
  output :irf_byp_rs3_data_d, width: 72
  output :irf_byp_rs3h_data_d, width: 72
  input :wr_en
  input :wr_en2
  input :active_win_thr_rd_w_neg, width: 72
  input :active_win_thr_rd_w2_neg, width: 72
  input :thr_rd_w_neg, width: 7
  input :thr_rd_w2_neg, width: 7
  input :swap_global_d1_vld
  input :swap_global_d2
  input :global_tid_d1, width: 2
  input :global_tid_d2, width: 2
  input :old_agp_d1, width: 2
  input :new_agp_d2, width: 2
  input :swap_local_m_vld
  input :swap_local_w
  input :old_lo_cwp_m, width: 3
  input :new_lo_cwp_w, width: 3
  input :swap_even_m_vld
  input :swap_even_w
  input :old_e_cwp_m, width: 2
  input :new_e_cwp_w, width: 2
  input :swap_odd_m_vld
  input :swap_odd_w
  input :cwpswap_tid_m, width: 2
  input :cwpswap_tid_w, width: 2
  input :kill_restore_w

  wire :rd_data00, width: 72
  wire :rd_data01, width: 72
  wire :rd_data02, width: 72
  wire :rd_data03, width: 72
  wire :rd_data04, width: 72
  wire :rd_data05, width: 72
  wire :rd_data06, width: 72
  wire :rd_data07, width: 72
  wire :rd_data08, width: 72
  wire :rd_data09, width: 72
  wire :rd_data10, width: 72
  wire :rd_data11, width: 72
  wire :rd_data12, width: 72
  wire :rd_data13, width: 72
  wire :rd_data14, width: 72
  wire :rd_data15, width: 72
  wire :rd_data16, width: 72
  wire :rd_data17, width: 72
  wire :rd_data18, width: 72
  wire :rd_data19, width: 72
  wire :rd_data20, width: 72
  wire :rd_data21, width: 72
  wire :rd_data22, width: 72
  wire :rd_data23, width: 72
  wire :rd_data24, width: 72
  wire :rd_data25, width: 72
  wire :rd_data26, width: 72
  wire :rd_data27, width: 72
  wire :rd_data28, width: 72
  wire :rd_data29, width: 72
  wire :rd_data30, width: 72
  wire :rd_data31, width: 72
  wire :wren
  wire :wr_addr, width: 5
  wire :wr_data, width: 72
  wire :wr_en1s, width: 128
  wire :wr_en2s, width: 128
  wire :wrens, width: 128
  wire :wr_th1, width: 4
  wire :wr_data0, width: 72
  wire :wr_data1, width: 72
  wire :wr_data2, width: 72
  wire :wr_data3, width: 72
  wire :clk_n
  wire :register00_wrens, width: 4
  wire :register00_save_addr, width: 5
  wire :register00_restore_addr, width: 5
  wire :register00_wr_data0, width: 72
  wire :register00_wr_data1, width: 72
  wire :register00_wr_data2, width: 72
  wire :register00_wr_data3, width: 72
  wire :register00_rd_thread, width: 2
  wire :register01_wrens, width: 4
  wire :register01_save_addr, width: 5
  wire :register01_restore_addr, width: 5
  wire :register01_rd_thread, width: 2
  wire :register02_wrens, width: 4
  wire :register02_save_addr, width: 5
  wire :register02_restore_addr, width: 5
  wire :register02_rd_thread, width: 2
  wire :register03_wrens, width: 4
  wire :register03_save_addr, width: 5
  wire :register03_restore_addr, width: 5
  wire :register03_rd_thread, width: 2
  wire :register04_wrens, width: 4
  wire :register04_save_addr, width: 5
  wire :register04_restore_addr, width: 5
  wire :register04_rd_thread, width: 2
  wire :register05_wrens, width: 4
  wire :register05_save_addr, width: 5
  wire :register05_restore_addr, width: 5
  wire :register05_rd_thread, width: 2
  wire :register06_wrens, width: 4
  wire :register06_save_addr, width: 5
  wire :register06_restore_addr, width: 5
  wire :register06_rd_thread, width: 2
  wire :register07_wrens, width: 4
  wire :register07_save_addr, width: 5
  wire :register07_restore_addr, width: 5
  wire :register07_rd_thread, width: 2
  wire :register08_wrens, width: 4
  wire :register08_save_addr, width: 5
  wire :register08_restore
  wire :register08_restore_addr, width: 5
  wire :register08_rd_thread, width: 2
  wire :register09_wrens, width: 4
  wire :register09_save_addr, width: 5
  wire :register09_restore
  wire :register09_restore_addr, width: 5
  wire :register09_rd_thread, width: 2
  wire :register10_wrens, width: 4
  wire :register10_save_addr, width: 5
  wire :register10_restore
  wire :register10_restore_addr, width: 5
  wire :register10_rd_thread, width: 2
  wire :register11_wrens, width: 4
  wire :register11_save_addr, width: 5
  wire :register11_restore
  wire :register11_restore_addr, width: 5
  wire :register11_rd_thread, width: 2
  wire :register12_wrens, width: 4
  wire :register12_save_addr, width: 5
  wire :register12_restore
  wire :register12_restore_addr, width: 5
  wire :register12_rd_thread, width: 2
  wire :register13_wrens, width: 4
  wire :register13_save_addr, width: 5
  wire :register13_restore
  wire :register13_restore_addr, width: 5
  wire :register13_rd_thread, width: 2
  wire :register14_wrens, width: 4
  wire :register14_save_addr, width: 5
  wire :register14_restore
  wire :register14_restore_addr, width: 5
  wire :register14_rd_thread, width: 2
  wire :register15_wrens, width: 4
  wire :register15_save_addr, width: 5
  wire :register15_restore
  wire :register15_restore_addr, width: 5
  wire :register15_rd_thread, width: 2
  wire :register16_wrens, width: 4
  wire :register16_save_addr, width: 5
  wire :register16_restore
  wire :register16_restore_addr, width: 5
  wire :register16_rd_thread, width: 2
  wire :register17_wrens, width: 4
  wire :register17_save_addr, width: 5
  wire :register17_restore
  wire :register17_restore_addr, width: 5
  wire :register17_rd_thread, width: 2
  wire :register18_wrens, width: 4
  wire :register18_save_addr, width: 5
  wire :register18_restore
  wire :register18_restore_addr, width: 5
  wire :register18_rd_thread, width: 2
  wire :register19_wrens, width: 4
  wire :register19_save_addr, width: 5
  wire :register19_restore
  wire :register19_restore_addr, width: 5
  wire :register19_rd_thread, width: 2
  wire :register20_wrens, width: 4
  wire :register20_save_addr, width: 5
  wire :register20_restore
  wire :register20_restore_addr, width: 5
  wire :register20_rd_thread, width: 2
  wire :register21_wrens, width: 4
  wire :register21_save_addr, width: 5
  wire :register21_restore
  wire :register21_restore_addr, width: 5
  wire :register21_rd_thread, width: 2
  wire :register22_wrens, width: 4
  wire :register22_save_addr, width: 5
  wire :register22_restore
  wire :register22_restore_addr, width: 5
  wire :register22_rd_thread, width: 2
  wire :register23_wrens, width: 4
  wire :register23_save_addr, width: 5
  wire :register23_restore
  wire :register23_restore_addr, width: 5
  wire :register23_rd_thread, width: 2
  wire :register24_wrens, width: 4
  wire :register24_save_addr, width: 5
  wire :register24_restore
  wire :register24_restore_addr, width: 5
  wire :register24_rd_thread, width: 2
  wire :register25_wrens, width: 4
  wire :register25_save_addr, width: 5
  wire :register25_restore
  wire :register25_restore_addr, width: 5
  wire :register25_rd_thread, width: 2
  wire :register26_wrens, width: 4
  wire :register26_save_addr, width: 5
  wire :register26_restore
  wire :register26_restore_addr, width: 5
  wire :register26_rd_thread, width: 2
  wire :register27_wrens, width: 4
  wire :register27_save_addr, width: 5
  wire :register27_restore
  wire :register27_restore_addr, width: 5
  wire :register27_rd_thread, width: 2
  wire :register28_wrens, width: 4
  wire :register28_save_addr, width: 5
  wire :register28_restore
  wire :register28_restore_addr, width: 5
  wire :register28_rd_thread, width: 2
  wire :register29_wrens, width: 4
  wire :register29_save_addr, width: 5
  wire :register29_restore
  wire :register29_restore_addr, width: 5
  wire :register29_rd_thread, width: 2
  wire :register30_wrens, width: 4
  wire :register30_save_addr, width: 5
  wire :register30_restore
  wire :register30_restore_addr, width: 5
  wire :register30_rd_thread, width: 2
  wire :register31_wrens, width: 4
  wire :register31_save_addr, width: 5
  wire :register31_restore
  wire :register31_restore_addr, width: 5
  wire :register31_rd_thread, width: 2

  instance :register00, BwRIrfRegister
  port :clk => [:register00, :clk]
  port :register00_wrens => [:register00, :wrens]
  port :swap_global_d1_vld => [:register00, :save]
  port :register00_save_addr => [:register00, :save_addr]
  port :swap_global_d2 => [:register00, :restore]
  port :register00_restore_addr => [:register00, :restore_addr]
  port :register00_wr_data0 => [:register00, :wr_data0]
  port :register00_wr_data1 => [:register00, :wr_data1]
  port :register00_wr_data2 => [:register00, :wr_data2]
  port :register00_wr_data3 => [:register00, :wr_data3]
  port :register00_rd_thread => [:register00, :rd_thread]
  port [:register00, :rd_data] => :rd_data00

  instance :register01, BwRIrfRegister
  port :clk => [:register01, :clk]
  port :register01_wrens => [:register01, :wrens]
  port :swap_global_d1_vld => [:register01, :save]
  port :register01_save_addr => [:register01, :save_addr]
  port :swap_global_d2 => [:register01, :restore]
  port :register01_restore_addr => [:register01, :restore_addr]
  port :wr_data0 => [:register01, :wr_data0]
  port :wr_data1 => [:register01, :wr_data1]
  port :wr_data2 => [:register01, :wr_data2]
  port :wr_data3 => [:register01, :wr_data3]
  port :register01_rd_thread => [:register01, :rd_thread]
  port [:register01, :rd_data] => :rd_data01

  instance :register02, BwRIrfRegister
  port :clk => [:register02, :clk]
  port :register02_wrens => [:register02, :wrens]
  port :swap_global_d1_vld => [:register02, :save]
  port :register02_save_addr => [:register02, :save_addr]
  port :swap_global_d2 => [:register02, :restore]
  port :register02_restore_addr => [:register02, :restore_addr]
  port :wr_data0 => [:register02, :wr_data0]
  port :wr_data1 => [:register02, :wr_data1]
  port :wr_data2 => [:register02, :wr_data2]
  port :wr_data3 => [:register02, :wr_data3]
  port :register02_rd_thread => [:register02, :rd_thread]
  port [:register02, :rd_data] => :rd_data02

  instance :register03, BwRIrfRegister
  port :clk => [:register03, :clk]
  port :register03_wrens => [:register03, :wrens]
  port :swap_global_d1_vld => [:register03, :save]
  port :register03_save_addr => [:register03, :save_addr]
  port :swap_global_d2 => [:register03, :restore]
  port :register03_restore_addr => [:register03, :restore_addr]
  port :wr_data0 => [:register03, :wr_data0]
  port :wr_data1 => [:register03, :wr_data1]
  port :wr_data2 => [:register03, :wr_data2]
  port :wr_data3 => [:register03, :wr_data3]
  port :register03_rd_thread => [:register03, :rd_thread]
  port [:register03, :rd_data] => :rd_data03

  instance :register04, BwRIrfRegister
  port :clk => [:register04, :clk]
  port :register04_wrens => [:register04, :wrens]
  port :swap_global_d1_vld => [:register04, :save]
  port :register04_save_addr => [:register04, :save_addr]
  port :swap_global_d2 => [:register04, :restore]
  port :register04_restore_addr => [:register04, :restore_addr]
  port :wr_data0 => [:register04, :wr_data0]
  port :wr_data1 => [:register04, :wr_data1]
  port :wr_data2 => [:register04, :wr_data2]
  port :wr_data3 => [:register04, :wr_data3]
  port :register04_rd_thread => [:register04, :rd_thread]
  port [:register04, :rd_data] => :rd_data04

  instance :register05, BwRIrfRegister
  port :clk => [:register05, :clk]
  port :register05_wrens => [:register05, :wrens]
  port :swap_global_d1_vld => [:register05, :save]
  port :register05_save_addr => [:register05, :save_addr]
  port :swap_global_d2 => [:register05, :restore]
  port :register05_restore_addr => [:register05, :restore_addr]
  port :wr_data0 => [:register05, :wr_data0]
  port :wr_data1 => [:register05, :wr_data1]
  port :wr_data2 => [:register05, :wr_data2]
  port :wr_data3 => [:register05, :wr_data3]
  port :register05_rd_thread => [:register05, :rd_thread]
  port [:register05, :rd_data] => :rd_data05

  instance :register06, BwRIrfRegister
  port :clk => [:register06, :clk]
  port :register06_wrens => [:register06, :wrens]
  port :swap_global_d1_vld => [:register06, :save]
  port :register06_save_addr => [:register06, :save_addr]
  port :swap_global_d2 => [:register06, :restore]
  port :register06_restore_addr => [:register06, :restore_addr]
  port :wr_data0 => [:register06, :wr_data0]
  port :wr_data1 => [:register06, :wr_data1]
  port :wr_data2 => [:register06, :wr_data2]
  port :wr_data3 => [:register06, :wr_data3]
  port :register06_rd_thread => [:register06, :rd_thread]
  port [:register06, :rd_data] => :rd_data06

  instance :register07, BwRIrfRegister
  port :clk => [:register07, :clk]
  port :register07_wrens => [:register07, :wrens]
  port :swap_global_d1_vld => [:register07, :save]
  port :register07_save_addr => [:register07, :save_addr]
  port :swap_global_d2 => [:register07, :restore]
  port :register07_restore_addr => [:register07, :restore_addr]
  port :wr_data0 => [:register07, :wr_data0]
  port :wr_data1 => [:register07, :wr_data1]
  port :wr_data2 => [:register07, :wr_data2]
  port :wr_data3 => [:register07, :wr_data3]
  port :register07_rd_thread => [:register07, :rd_thread]
  port [:register07, :rd_data] => :rd_data07

  instance :register08, BwRIrfRegister
  port :clk => [:register08, :clk]
  port :register08_wrens => [:register08, :wrens]
  port :swap_odd_m_vld => [:register08, :save]
  port :register08_save_addr => [:register08, :save_addr]
  port :register08_restore => [:register08, :restore]
  port :register08_restore_addr => [:register08, :restore_addr]
  port :wr_data0 => [:register08, :wr_data0]
  port :wr_data1 => [:register08, :wr_data1]
  port :wr_data2 => [:register08, :wr_data2]
  port :wr_data3 => [:register08, :wr_data3]
  port :register08_rd_thread => [:register08, :rd_thread]
  port [:register08, :rd_data] => :rd_data08

  instance :register09, BwRIrfRegister
  port :clk => [:register09, :clk]
  port :register09_wrens => [:register09, :wrens]
  port :swap_odd_m_vld => [:register09, :save]
  port :register09_save_addr => [:register09, :save_addr]
  port :register09_restore => [:register09, :restore]
  port :register09_restore_addr => [:register09, :restore_addr]
  port :wr_data0 => [:register09, :wr_data0]
  port :wr_data1 => [:register09, :wr_data1]
  port :wr_data2 => [:register09, :wr_data2]
  port :wr_data3 => [:register09, :wr_data3]
  port :register09_rd_thread => [:register09, :rd_thread]
  port [:register09, :rd_data] => :rd_data09

  instance :register10, BwRIrfRegister
  port :clk => [:register10, :clk]
  port :register10_wrens => [:register10, :wrens]
  port :swap_odd_m_vld => [:register10, :save]
  port :register10_save_addr => [:register10, :save_addr]
  port :register10_restore => [:register10, :restore]
  port :register10_restore_addr => [:register10, :restore_addr]
  port :wr_data0 => [:register10, :wr_data0]
  port :wr_data1 => [:register10, :wr_data1]
  port :wr_data2 => [:register10, :wr_data2]
  port :wr_data3 => [:register10, :wr_data3]
  port :register10_rd_thread => [:register10, :rd_thread]
  port [:register10, :rd_data] => :rd_data10

  instance :register11, BwRIrfRegister
  port :clk => [:register11, :clk]
  port :register11_wrens => [:register11, :wrens]
  port :swap_odd_m_vld => [:register11, :save]
  port :register11_save_addr => [:register11, :save_addr]
  port :register11_restore => [:register11, :restore]
  port :register11_restore_addr => [:register11, :restore_addr]
  port :wr_data0 => [:register11, :wr_data0]
  port :wr_data1 => [:register11, :wr_data1]
  port :wr_data2 => [:register11, :wr_data2]
  port :wr_data3 => [:register11, :wr_data3]
  port :register11_rd_thread => [:register11, :rd_thread]
  port [:register11, :rd_data] => :rd_data11

  instance :register12, BwRIrfRegister
  port :clk => [:register12, :clk]
  port :register12_wrens => [:register12, :wrens]
  port :swap_odd_m_vld => [:register12, :save]
  port :register12_save_addr => [:register12, :save_addr]
  port :register12_restore => [:register12, :restore]
  port :register12_restore_addr => [:register12, :restore_addr]
  port :wr_data0 => [:register12, :wr_data0]
  port :wr_data1 => [:register12, :wr_data1]
  port :wr_data2 => [:register12, :wr_data2]
  port :wr_data3 => [:register12, :wr_data3]
  port :register12_rd_thread => [:register12, :rd_thread]
  port [:register12, :rd_data] => :rd_data12

  instance :register13, BwRIrfRegister
  port :clk => [:register13, :clk]
  port :register13_wrens => [:register13, :wrens]
  port :swap_odd_m_vld => [:register13, :save]
  port :register13_save_addr => [:register13, :save_addr]
  port :register13_restore => [:register13, :restore]
  port :register13_restore_addr => [:register13, :restore_addr]
  port :wr_data0 => [:register13, :wr_data0]
  port :wr_data1 => [:register13, :wr_data1]
  port :wr_data2 => [:register13, :wr_data2]
  port :wr_data3 => [:register13, :wr_data3]
  port :register13_rd_thread => [:register13, :rd_thread]
  port [:register13, :rd_data] => :rd_data13

  instance :register14, BwRIrfRegister
  port :clk => [:register14, :clk]
  port :register14_wrens => [:register14, :wrens]
  port :swap_odd_m_vld => [:register14, :save]
  port :register14_save_addr => [:register14, :save_addr]
  port :register14_restore => [:register14, :restore]
  port :register14_restore_addr => [:register14, :restore_addr]
  port :wr_data0 => [:register14, :wr_data0]
  port :wr_data1 => [:register14, :wr_data1]
  port :wr_data2 => [:register14, :wr_data2]
  port :wr_data3 => [:register14, :wr_data3]
  port :register14_rd_thread => [:register14, :rd_thread]
  port [:register14, :rd_data] => :rd_data14

  instance :register15, BwRIrfRegister
  port :clk => [:register15, :clk]
  port :register15_wrens => [:register15, :wrens]
  port :swap_odd_m_vld => [:register15, :save]
  port :register15_save_addr => [:register15, :save_addr]
  port :register15_restore => [:register15, :restore]
  port :register15_restore_addr => [:register15, :restore_addr]
  port :wr_data0 => [:register15, :wr_data0]
  port :wr_data1 => [:register15, :wr_data1]
  port :wr_data2 => [:register15, :wr_data2]
  port :wr_data3 => [:register15, :wr_data3]
  port :register15_rd_thread => [:register15, :rd_thread]
  port [:register15, :rd_data] => :rd_data15

  instance :register16, BwRIrfRegister
  port :clk => [:register16, :clk]
  port :register16_wrens => [:register16, :wrens]
  port :swap_local_m_vld => [:register16, :save]
  port :register16_save_addr => [:register16, :save_addr]
  port :register16_restore => [:register16, :restore]
  port :register16_restore_addr => [:register16, :restore_addr]
  port :wr_data0 => [:register16, :wr_data0]
  port :wr_data1 => [:register16, :wr_data1]
  port :wr_data2 => [:register16, :wr_data2]
  port :wr_data3 => [:register16, :wr_data3]
  port :register16_rd_thread => [:register16, :rd_thread]
  port [:register16, :rd_data] => :rd_data16

  instance :register17, BwRIrfRegister
  port :clk => [:register17, :clk]
  port :register17_wrens => [:register17, :wrens]
  port :swap_local_m_vld => [:register17, :save]
  port :register17_save_addr => [:register17, :save_addr]
  port :register17_restore => [:register17, :restore]
  port :register17_restore_addr => [:register17, :restore_addr]
  port :wr_data0 => [:register17, :wr_data0]
  port :wr_data1 => [:register17, :wr_data1]
  port :wr_data2 => [:register17, :wr_data2]
  port :wr_data3 => [:register17, :wr_data3]
  port :register17_rd_thread => [:register17, :rd_thread]
  port [:register17, :rd_data] => :rd_data17

  instance :register18, BwRIrfRegister
  port :clk => [:register18, :clk]
  port :register18_wrens => [:register18, :wrens]
  port :swap_local_m_vld => [:register18, :save]
  port :register18_save_addr => [:register18, :save_addr]
  port :register18_restore => [:register18, :restore]
  port :register18_restore_addr => [:register18, :restore_addr]
  port :wr_data0 => [:register18, :wr_data0]
  port :wr_data1 => [:register18, :wr_data1]
  port :wr_data2 => [:register18, :wr_data2]
  port :wr_data3 => [:register18, :wr_data3]
  port :register18_rd_thread => [:register18, :rd_thread]
  port [:register18, :rd_data] => :rd_data18

  instance :register19, BwRIrfRegister
  port :clk => [:register19, :clk]
  port :register19_wrens => [:register19, :wrens]
  port :swap_local_m_vld => [:register19, :save]
  port :register19_save_addr => [:register19, :save_addr]
  port :register19_restore => [:register19, :restore]
  port :register19_restore_addr => [:register19, :restore_addr]
  port :wr_data0 => [:register19, :wr_data0]
  port :wr_data1 => [:register19, :wr_data1]
  port :wr_data2 => [:register19, :wr_data2]
  port :wr_data3 => [:register19, :wr_data3]
  port :register19_rd_thread => [:register19, :rd_thread]
  port [:register19, :rd_data] => :rd_data19

  instance :register20, BwRIrfRegister
  port :clk => [:register20, :clk]
  port :register20_wrens => [:register20, :wrens]
  port :swap_local_m_vld => [:register20, :save]
  port :register20_save_addr => [:register20, :save_addr]
  port :register20_restore => [:register20, :restore]
  port :register20_restore_addr => [:register20, :restore_addr]
  port :wr_data0 => [:register20, :wr_data0]
  port :wr_data1 => [:register20, :wr_data1]
  port :wr_data2 => [:register20, :wr_data2]
  port :wr_data3 => [:register20, :wr_data3]
  port :register20_rd_thread => [:register20, :rd_thread]
  port [:register20, :rd_data] => :rd_data20

  instance :register21, BwRIrfRegister
  port :clk => [:register21, :clk]
  port :register21_wrens => [:register21, :wrens]
  port :swap_local_m_vld => [:register21, :save]
  port :register21_save_addr => [:register21, :save_addr]
  port :register21_restore => [:register21, :restore]
  port :register21_restore_addr => [:register21, :restore_addr]
  port :wr_data0 => [:register21, :wr_data0]
  port :wr_data1 => [:register21, :wr_data1]
  port :wr_data2 => [:register21, :wr_data2]
  port :wr_data3 => [:register21, :wr_data3]
  port :register21_rd_thread => [:register21, :rd_thread]
  port [:register21, :rd_data] => :rd_data21

  instance :register22, BwRIrfRegister
  port :clk => [:register22, :clk]
  port :register22_wrens => [:register22, :wrens]
  port :swap_local_m_vld => [:register22, :save]
  port :register22_save_addr => [:register22, :save_addr]
  port :register22_restore => [:register22, :restore]
  port :register22_restore_addr => [:register22, :restore_addr]
  port :wr_data0 => [:register22, :wr_data0]
  port :wr_data1 => [:register22, :wr_data1]
  port :wr_data2 => [:register22, :wr_data2]
  port :wr_data3 => [:register22, :wr_data3]
  port :register22_rd_thread => [:register22, :rd_thread]
  port [:register22, :rd_data] => :rd_data22

  instance :register23, BwRIrfRegister
  port :clk => [:register23, :clk]
  port :register23_wrens => [:register23, :wrens]
  port :swap_local_m_vld => [:register23, :save]
  port :register23_save_addr => [:register23, :save_addr]
  port :register23_restore => [:register23, :restore]
  port :register23_restore_addr => [:register23, :restore_addr]
  port :wr_data0 => [:register23, :wr_data0]
  port :wr_data1 => [:register23, :wr_data1]
  port :wr_data2 => [:register23, :wr_data2]
  port :wr_data3 => [:register23, :wr_data3]
  port :register23_rd_thread => [:register23, :rd_thread]
  port [:register23, :rd_data] => :rd_data23

  instance :register24, BwRIrfRegister
  port :clk => [:register24, :clk]
  port :register24_wrens => [:register24, :wrens]
  port :swap_even_m_vld => [:register24, :save]
  port :register24_save_addr => [:register24, :save_addr]
  port :register24_restore => [:register24, :restore]
  port :register24_restore_addr => [:register24, :restore_addr]
  port :wr_data0 => [:register24, :wr_data0]
  port :wr_data1 => [:register24, :wr_data1]
  port :wr_data2 => [:register24, :wr_data2]
  port :wr_data3 => [:register24, :wr_data3]
  port :register24_rd_thread => [:register24, :rd_thread]
  port [:register24, :rd_data] => :rd_data24

  instance :register25, BwRIrfRegister
  port :clk => [:register25, :clk]
  port :register25_wrens => [:register25, :wrens]
  port :swap_even_m_vld => [:register25, :save]
  port :register25_save_addr => [:register25, :save_addr]
  port :register25_restore => [:register25, :restore]
  port :register25_restore_addr => [:register25, :restore_addr]
  port :wr_data0 => [:register25, :wr_data0]
  port :wr_data1 => [:register25, :wr_data1]
  port :wr_data2 => [:register25, :wr_data2]
  port :wr_data3 => [:register25, :wr_data3]
  port :register25_rd_thread => [:register25, :rd_thread]
  port [:register25, :rd_data] => :rd_data25

  instance :register26, BwRIrfRegister
  port :clk => [:register26, :clk]
  port :register26_wrens => [:register26, :wrens]
  port :swap_even_m_vld => [:register26, :save]
  port :register26_save_addr => [:register26, :save_addr]
  port :register26_restore => [:register26, :restore]
  port :register26_restore_addr => [:register26, :restore_addr]
  port :wr_data0 => [:register26, :wr_data0]
  port :wr_data1 => [:register26, :wr_data1]
  port :wr_data2 => [:register26, :wr_data2]
  port :wr_data3 => [:register26, :wr_data3]
  port :register26_rd_thread => [:register26, :rd_thread]
  port [:register26, :rd_data] => :rd_data26

  instance :register27, BwRIrfRegister
  port :clk => [:register27, :clk]
  port :register27_wrens => [:register27, :wrens]
  port :swap_even_m_vld => [:register27, :save]
  port :register27_save_addr => [:register27, :save_addr]
  port :register27_restore => [:register27, :restore]
  port :register27_restore_addr => [:register27, :restore_addr]
  port :wr_data0 => [:register27, :wr_data0]
  port :wr_data1 => [:register27, :wr_data1]
  port :wr_data2 => [:register27, :wr_data2]
  port :wr_data3 => [:register27, :wr_data3]
  port :register27_rd_thread => [:register27, :rd_thread]
  port [:register27, :rd_data] => :rd_data27

  instance :register28, BwRIrfRegister
  port :clk => [:register28, :clk]
  port :register28_wrens => [:register28, :wrens]
  port :swap_even_m_vld => [:register28, :save]
  port :register28_save_addr => [:register28, :save_addr]
  port :register28_restore => [:register28, :restore]
  port :register28_restore_addr => [:register28, :restore_addr]
  port :wr_data0 => [:register28, :wr_data0]
  port :wr_data1 => [:register28, :wr_data1]
  port :wr_data2 => [:register28, :wr_data2]
  port :wr_data3 => [:register28, :wr_data3]
  port :register28_rd_thread => [:register28, :rd_thread]
  port [:register28, :rd_data] => :rd_data28

  instance :register29, BwRIrfRegister
  port :clk => [:register29, :clk]
  port :register29_wrens => [:register29, :wrens]
  port :swap_even_m_vld => [:register29, :save]
  port :register29_save_addr => [:register29, :save_addr]
  port :register29_restore => [:register29, :restore]
  port :register29_restore_addr => [:register29, :restore_addr]
  port :wr_data0 => [:register29, :wr_data0]
  port :wr_data1 => [:register29, :wr_data1]
  port :wr_data2 => [:register29, :wr_data2]
  port :wr_data3 => [:register29, :wr_data3]
  port :register29_rd_thread => [:register29, :rd_thread]
  port [:register29, :rd_data] => :rd_data29

  instance :register30, BwRIrfRegister
  port :clk => [:register30, :clk]
  port :register30_wrens => [:register30, :wrens]
  port :swap_even_m_vld => [:register30, :save]
  port :register30_save_addr => [:register30, :save_addr]
  port :register30_restore => [:register30, :restore]
  port :register30_restore_addr => [:register30, :restore_addr]
  port :wr_data0 => [:register30, :wr_data0]
  port :wr_data1 => [:register30, :wr_data1]
  port :wr_data2 => [:register30, :wr_data2]
  port :wr_data3 => [:register30, :wr_data3]
  port :register30_rd_thread => [:register30, :rd_thread]
  port [:register30, :rd_data] => :rd_data30

  instance :register31, BwRIrfRegister
  port :clk => [:register31, :clk]
  port :register31_wrens => [:register31, :wrens]
  port :swap_even_m_vld => [:register31, :save]
  port :register31_save_addr => [:register31, :save_addr]
  port :register31_restore => [:register31, :restore]
  port :register31_restore_addr => [:register31, :restore_addr]
  port :wr_data0 => [:register31, :wr_data0]
  port :wr_data1 => [:register31, :wr_data1]
  port :wr_data2 => [:register31, :wr_data2]
  port :wr_data3 => [:register31, :wr_data3]
  port :register31_rd_thread => [:register31, :rd_thread]
  port [:register31, :rd_data] => :rd_data31

  sequential clock: :clk_n do
    _irf_byp_rs1_data_d_1 = case_expr(thr_rs1[4..0], {
      0 => rd_data00,
      1 => rd_data01,
      2 => rd_data02,
      3 => rd_data03,
      4 => rd_data04,
      5 => rd_data05,
      6 => rd_data06,
      7 => rd_data07,
      8 => rd_data08,
      9 => rd_data09,
      10 => rd_data10,
      11 => rd_data11,
      12 => rd_data12,
      13 => rd_data13,
      14 => rd_data14,
      15 => rd_data15,
      16 => rd_data16,
      17 => rd_data17,
      18 => rd_data18,
      19 => rd_data19,
      20 => rd_data20,
      21 => rd_data21,
      22 => rd_data22,
      23 => rd_data23,
      24 => rd_data24,
      25 => rd_data25,
      26 => rd_data26,
      27 => rd_data27,
      28 => rd_data28,
      29 => rd_data29,
      30 => rd_data30
    }, default: rd_data31, width: 72)
    irf_byp_rs1_data_d <= mux(ifu_exu_ren1_d, _irf_byp_rs1_data_d_1, irf_byp_rs1_data_d)
  end

  sequential clock: :clk_n do
    _irf_byp_rs2_data_d_2 = case_expr(thr_rs2[4..0], {
      0 => rd_data00,
      1 => rd_data01,
      2 => rd_data02,
      3 => rd_data03,
      4 => rd_data04,
      5 => rd_data05,
      6 => rd_data06,
      7 => rd_data07,
      8 => rd_data08,
      9 => rd_data09,
      10 => rd_data10,
      11 => rd_data11,
      12 => rd_data12,
      13 => rd_data13,
      14 => rd_data14,
      15 => rd_data15,
      16 => rd_data16,
      17 => rd_data17,
      18 => rd_data18,
      19 => rd_data19,
      20 => rd_data20,
      21 => rd_data21,
      22 => rd_data22,
      23 => rd_data23,
      24 => rd_data24,
      25 => rd_data25,
      26 => rd_data26,
      27 => rd_data27,
      28 => rd_data28,
      29 => rd_data29,
      30 => rd_data30
    }, default: rd_data31, width: 72)
    irf_byp_rs2_data_d <= mux(ifu_exu_ren2_d, _irf_byp_rs2_data_d_2, irf_byp_rs2_data_d)
  end

  sequential clock: :clk_n do
    _irf_byp_rs3_data_d_3 = case_expr(thr_rs3[4..0], {
      0 => rd_data00,
      1 => rd_data01,
      2 => rd_data02,
      3 => rd_data03,
      4 => rd_data04,
      5 => rd_data05,
      6 => rd_data06,
      7 => rd_data07,
      8 => rd_data08,
      9 => rd_data09,
      10 => rd_data10,
      11 => rd_data11,
      12 => rd_data12,
      13 => rd_data13,
      14 => rd_data14,
      15 => rd_data15,
      16 => rd_data16,
      17 => rd_data17,
      18 => rd_data18,
      19 => rd_data19,
      20 => rd_data20,
      21 => rd_data21,
      22 => rd_data22,
      23 => rd_data23,
      24 => rd_data24,
      25 => rd_data25,
      26 => rd_data26,
      27 => rd_data27,
      28 => rd_data28,
      29 => rd_data29,
      30 => rd_data30
    }, default: rd_data31, width: 72)
    irf_byp_rs3_data_d <= mux(ifu_exu_ren3_d, _irf_byp_rs3_data_d_3, irf_byp_rs3_data_d)
  end

  sequential clock: :clk_n do
    _irf_byp_rs3h_data_d_4 = case_expr(thr_rs3h[4..1], {
      0 => rd_data01,
      1 => rd_data03,
      2 => rd_data05,
      3 => rd_data07,
      4 => rd_data09,
      5 => rd_data11,
      6 => rd_data13,
      7 => rd_data15,
      8 => rd_data17,
      9 => rd_data19,
      10 => rd_data21,
      11 => rd_data23,
      12 => rd_data25,
      13 => rd_data27,
      14 => rd_data29
    }, default: rd_data31, width: 72)
    irf_byp_rs3h_data_d <= mux(ifu_exu_ren3_d, _irf_byp_rs3h_data_d_4, irf_byp_rs3h_data_d)
  end

  behavior do
    wr_en1s <= (wr_en.resize(128) << cat(thr_rd_w_neg[4..0], thr_rd_w_neg[6..5]))
    wr_en2s <= (wr_en2.resize(128) << cat(thr_rd_w2_neg[4..0], thr_rd_w2_neg[6..5]))
    wrens <= (wr_en1s | wr_en2s)
    wr_th1 <= (wr_en.resize(4) << thr_rd_w_neg[6..5])
    wr_data0 <= mux(wr_th1[0], active_win_thr_rd_w_neg, active_win_thr_rd_w2_neg)
    wr_data1 <= mux(wr_th1[1], active_win_thr_rd_w_neg, active_win_thr_rd_w2_neg)
    wr_data2 <= mux(wr_th1[2], active_win_thr_rd_w_neg, active_win_thr_rd_w2_neg)
    wr_data3 <= mux(wr_th1[3], active_win_thr_rd_w_neg, active_win_thr_rd_w2_neg)
    clk_n <= (~clk)
    register00_wrens <= wrens[3..0]
    register00_save_addr <= cat(global_tid_d1, lit(0, width: 1), old_agp_d1)
    register00_restore_addr <= cat(global_tid_d2, lit(0, width: 1), new_agp_d2)
    register00_wr_data0 <= lit(0, width: 72)
    register00_wr_data1 <= lit(0, width: 72)
    register00_wr_data2 <= lit(0, width: 72)
    register00_wr_data3 <= lit(0, width: 72)
    register00_rd_thread <= thr_rs1[6..5]
    register01_wrens <= wrens[7..4]
    register01_save_addr <= cat(global_tid_d1, lit(0, width: 1), old_agp_d1)
    register01_restore_addr <= cat(global_tid_d2, lit(0, width: 1), new_agp_d2)
    register01_rd_thread <= thr_rs1[6..5]
    register02_wrens <= wrens[11..8]
    register02_save_addr <= cat(global_tid_d1, lit(0, width: 1), old_agp_d1)
    register02_restore_addr <= cat(global_tid_d2, lit(0, width: 1), new_agp_d2)
    register02_rd_thread <= thr_rs1[6..5]
    register03_wrens <= wrens[15..12]
    register03_save_addr <= cat(global_tid_d1, lit(0, width: 1), old_agp_d1)
    register03_restore_addr <= cat(global_tid_d2, lit(0, width: 1), new_agp_d2)
    register03_rd_thread <= thr_rs1[6..5]
    register04_wrens <= wrens[19..16]
    register04_save_addr <= cat(global_tid_d1, lit(0, width: 1), old_agp_d1)
    register04_restore_addr <= cat(global_tid_d2, lit(0, width: 1), new_agp_d2)
    register04_rd_thread <= thr_rs1[6..5]
    register05_wrens <= wrens[23..20]
    register05_save_addr <= cat(global_tid_d1, lit(0, width: 1), old_agp_d1)
    register05_restore_addr <= cat(global_tid_d2, lit(0, width: 1), new_agp_d2)
    register05_rd_thread <= thr_rs1[6..5]
    register06_wrens <= wrens[27..24]
    register06_save_addr <= cat(global_tid_d1, lit(0, width: 1), old_agp_d1)
    register06_restore_addr <= cat(global_tid_d2, lit(0, width: 1), new_agp_d2)
    register06_rd_thread <= thr_rs1[6..5]
    register07_wrens <= wrens[31..28]
    register07_save_addr <= cat(global_tid_d1, lit(0, width: 1), old_agp_d1)
    register07_restore_addr <= cat(global_tid_d2, lit(0, width: 1), new_agp_d2)
    register07_rd_thread <= thr_rs1[6..5]
    register08_wrens <= wrens[35..32]
    register08_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_lo_cwp_m[2..1])
    register08_restore <= (swap_odd_w & (~kill_restore_w))
    register08_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_lo_cwp_w[2..1])
    register08_rd_thread <= thr_rs1[6..5]
    register09_wrens <= wrens[39..36]
    register09_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_lo_cwp_m[2..1])
    register09_restore <= (swap_odd_w & (~kill_restore_w))
    register09_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_lo_cwp_w[2..1])
    register09_rd_thread <= thr_rs1[6..5]
    register10_wrens <= wrens[43..40]
    register10_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_lo_cwp_m[2..1])
    register10_restore <= (swap_odd_w & (~kill_restore_w))
    register10_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_lo_cwp_w[2..1])
    register10_rd_thread <= thr_rs1[6..5]
    register11_wrens <= wrens[47..44]
    register11_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_lo_cwp_m[2..1])
    register11_restore <= (swap_odd_w & (~kill_restore_w))
    register11_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_lo_cwp_w[2..1])
    register11_rd_thread <= thr_rs1[6..5]
    register12_wrens <= wrens[51..48]
    register12_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_lo_cwp_m[2..1])
    register12_restore <= (swap_odd_w & (~kill_restore_w))
    register12_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_lo_cwp_w[2..1])
    register12_rd_thread <= thr_rs1[6..5]
    register13_wrens <= wrens[55..52]
    register13_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_lo_cwp_m[2..1])
    register13_restore <= (swap_odd_w & (~kill_restore_w))
    register13_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_lo_cwp_w[2..1])
    register13_rd_thread <= thr_rs1[6..5]
    register14_wrens <= wrens[59..56]
    register14_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_lo_cwp_m[2..1])
    register14_restore <= (swap_odd_w & (~kill_restore_w))
    register14_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_lo_cwp_w[2..1])
    register14_rd_thread <= thr_rs1[6..5]
    register15_wrens <= wrens[63..60]
    register15_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_lo_cwp_m[2..1])
    register15_restore <= (swap_odd_w & (~kill_restore_w))
    register15_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_lo_cwp_w[2..1])
    register15_rd_thread <= thr_rs1[6..5]
    register16_wrens <= wrens[67..64]
    register16_save_addr <= cat(cwpswap_tid_m, old_lo_cwp_m)
    register16_restore <= (swap_local_w & (~kill_restore_w))
    register16_restore_addr <= cat(cwpswap_tid_w, new_lo_cwp_w)
    register16_rd_thread <= thr_rs1[6..5]
    register17_wrens <= wrens[71..68]
    register17_save_addr <= cat(cwpswap_tid_m, old_lo_cwp_m)
    register17_restore <= (swap_local_w & (~kill_restore_w))
    register17_restore_addr <= cat(cwpswap_tid_w, new_lo_cwp_w)
    register17_rd_thread <= thr_rs1[6..5]
    register18_wrens <= wrens[75..72]
    register18_save_addr <= cat(cwpswap_tid_m, old_lo_cwp_m)
    register18_restore <= (swap_local_w & (~kill_restore_w))
    register18_restore_addr <= cat(cwpswap_tid_w, new_lo_cwp_w)
    register18_rd_thread <= thr_rs1[6..5]
    register19_wrens <= wrens[79..76]
    register19_save_addr <= cat(cwpswap_tid_m, old_lo_cwp_m)
    register19_restore <= (swap_local_w & (~kill_restore_w))
    register19_restore_addr <= cat(cwpswap_tid_w, new_lo_cwp_w)
    register19_rd_thread <= thr_rs1[6..5]
    register20_wrens <= wrens[83..80]
    register20_save_addr <= cat(cwpswap_tid_m, old_lo_cwp_m)
    register20_restore <= (swap_local_w & (~kill_restore_w))
    register20_restore_addr <= cat(cwpswap_tid_w, new_lo_cwp_w)
    register20_rd_thread <= thr_rs1[6..5]
    register21_wrens <= wrens[87..84]
    register21_save_addr <= cat(cwpswap_tid_m, old_lo_cwp_m)
    register21_restore <= (swap_local_w & (~kill_restore_w))
    register21_restore_addr <= cat(cwpswap_tid_w, new_lo_cwp_w)
    register21_rd_thread <= thr_rs1[6..5]
    register22_wrens <= wrens[91..88]
    register22_save_addr <= cat(cwpswap_tid_m, old_lo_cwp_m)
    register22_restore <= (swap_local_w & (~kill_restore_w))
    register22_restore_addr <= cat(cwpswap_tid_w, new_lo_cwp_w)
    register22_rd_thread <= thr_rs1[6..5]
    register23_wrens <= wrens[95..92]
    register23_save_addr <= cat(cwpswap_tid_m, old_lo_cwp_m)
    register23_restore <= (swap_local_w & (~kill_restore_w))
    register23_restore_addr <= cat(cwpswap_tid_w, new_lo_cwp_w)
    register23_rd_thread <= thr_rs1[6..5]
    register24_wrens <= wrens[99..96]
    register24_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_e_cwp_m)
    register24_restore <= (swap_even_w & (~kill_restore_w))
    register24_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_e_cwp_w)
    register24_rd_thread <= thr_rs1[6..5]
    register25_wrens <= wrens[103..100]
    register25_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_e_cwp_m)
    register25_restore <= (swap_even_w & (~kill_restore_w))
    register25_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_e_cwp_w)
    register25_rd_thread <= thr_rs1[6..5]
    register26_wrens <= wrens[107..104]
    register26_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_e_cwp_m)
    register26_restore <= (swap_even_w & (~kill_restore_w))
    register26_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_e_cwp_w)
    register26_rd_thread <= thr_rs1[6..5]
    register27_wrens <= wrens[111..108]
    register27_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_e_cwp_m)
    register27_restore <= (swap_even_w & (~kill_restore_w))
    register27_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_e_cwp_w)
    register27_rd_thread <= thr_rs1[6..5]
    register28_wrens <= wrens[115..112]
    register28_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_e_cwp_m)
    register28_restore <= (swap_even_w & (~kill_restore_w))
    register28_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_e_cwp_w)
    register28_rd_thread <= thr_rs1[6..5]
    register29_wrens <= wrens[119..116]
    register29_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_e_cwp_m)
    register29_restore <= (swap_even_w & (~kill_restore_w))
    register29_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_e_cwp_w)
    register29_rd_thread <= thr_rs1[6..5]
    register30_wrens <= wrens[123..120]
    register30_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_e_cwp_m)
    register30_restore <= (swap_even_w & (~kill_restore_w))
    register30_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_e_cwp_w)
    register30_rd_thread <= thr_rs1[6..5]
    register31_wrens <= wrens[127..124]
    register31_save_addr <= cat(cwpswap_tid_m, lit(0, width: 1), old_e_cwp_m)
    register31_restore <= (swap_even_w & (~kill_restore_w))
    register31_restore_addr <= cat(cwpswap_tid_w, lit(0, width: 1), new_e_cwp_w)
    register31_rd_thread <= thr_rs1[6..5]
  end
end
