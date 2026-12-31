# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_irf_mp_128x72_cust.v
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

# libs/n2sram/mp/n2_irf_mp_128x72_cust_l/n2_irf_mp_128x72_cust/rtl/n2_irf_mp_128x72_cust.v:1636 (fixed configuration)
class ExuIrfArray < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "exu_irf_array"
  end

  input :clk
  input :tcu_array_wr_inhibit
  input :a_rd_en_p0
  input :a_rd_en_p1
  input :a_rd_en_p2
  input :a_rd_tid, width: 2
  input :a_rd_addr_p0, width: 5
  input :a_rd_addr_p1, width: 5
  input :a_rd_addr_p2, width: 5
  input :a_wr_en_p0
  input :a_wr_tid_p0, width: 2
  input :a_wr_addr_p0, width: 5
  input :a_wr_data_p0, width: 72
  input :a_wr_en_p1
  input :a_wr_tid_p1, width: 2
  input :a_wr_addr_p1, width: 5
  input :a_wr_data_p1, width: 72
  input :a_save_tid, width: 2
  input :a_save_global_tid, width: 2
  input :a_save_global_addr, width: 2
  input :a_save_even_addr, width: 2
  input :a_save_local_addr, width: 3
  input :a_save_odd_addr, width: 2
  input :a_save_global_en
  input :a_save_even_en
  input :a_save_local_en
  input :a_save_odd_en
  input :a_restore_tid, width: 2
  input :a_restore_global_tid, width: 2
  input :a_restore_global_addr, width: 2
  input :a_restore_even_addr, width: 2
  input :a_restore_odd_addr, width: 2
  input :a_restore_local_addr, width: 3
  input :a_restore_global_en
  input :a_restore_even_en
  input :a_restore_local_en
  input :a_restore_odd_en
  output :a_rd_data_p0, width: 72
  output :a_rd_data_p1, width: 72
  output :a_rd_data_p2, width: 72

  wire :thr_rs1, width: 7
  wire :thr_rs2, width: 7
  wire :thr_rs3, width: 7
  wire :thr_rd_w, width: 7
  wire :thr_rd_w2, width: 7
  wire :rd_en_p0
  wire :rd_en_p1
  wire :rd_en_p2
  wire :wr_en_p0
  wire :wr_en_p1
  wire :p0_rd_eq_wr
  wire :p1_rd_eq_wr
  wire :p2_rd_eq_wr
  wire :i, width: 32
  wire :rd_data_p0, width: 72
  wire :rd_data_p1, width: 72
  wire :rd_data_p2, width: 72
  wire :a_restore_global_tid_d1, width: 2
  wire :a_restore_tid_d1, width: 2
  wire :a_restore_global_addr_d1, width: 2
  wire :a_restore_odd_addr_d1, width: 2
  wire :a_restore_even_addr_d1, width: 2
  wire :a_restore_local_addr_d1, width: 3
  wire :a_save_global_en_d1
  wire :tcu_array_wr_inhibit_d1
  wire :a_save_odd_en_d1
  wire :a_save_local_en_d1
  wire :a_save_even_en_d1
  wire :a_restore_global_en_d1
  wire :a_restore_odd_en_d1
  wire :a_restore_local_en_d1
  wire :a_restore_even_en_d1
  wire :vss
  wire :vdd
  wire :open_data_p0, width: 72
  wire :open_data_p1, width: 72
  wire :open_data_p2, width: 72
  wire :clk_n
  wire :active_window_write_en
  wire :active_window_write_addr, width: 7
  wire :active_window_write_data, width: 72
  wire :active_window_write_en_2
  wire :active_window_write_addr_2, width: 7
  wire :active_window_write_data_2, width: 72
  wire :active_window_write_en_3
  wire :active_window_write_addr_3, width: 7
  wire :active_window_write_data_3, width: 72
  wire :active_window_write_en_4
  wire :active_window_write_addr_4, width: 7
  wire :active_window_write_data_4, width: 72
  wire :active_window_write_en_5
  wire :active_window_write_addr_5, width: 7
  wire :active_window_write_data_5, width: 72
  wire :active_window_write_en_6
  wire :active_window_write_addr_6, width: 7
  wire :active_window_write_data_6, width: 72
  wire :active_window_write_en_7
  wire :active_window_write_addr_7, width: 7
  wire :active_window_write_data_7, width: 72
  wire :active_window_write_en_8
  wire :active_window_write_addr_8, width: 7
  wire :active_window_write_data_8, width: 72
  wire :active_window_write_en_9
  wire :active_window_write_addr_9, width: 7
  wire :active_window_write_data_9, width: 72
  wire :active_window_write_en_10
  wire :active_window_write_addr_10, width: 7
  wire :active_window_write_data_10, width: 72
  wire :active_window_write_en_11
  wire :active_window_write_addr_11, width: 7
  wire :active_window_write_data_11, width: 72
  wire :active_window_write_en_12
  wire :active_window_write_addr_12, width: 7
  wire :active_window_write_data_12, width: 72
  wire :active_window_write_en_13
  wire :active_window_write_addr_13, width: 7
  wire :active_window_write_data_13, width: 72
  wire :active_window_write_en_14
  wire :active_window_write_addr_14, width: 7
  wire :active_window_write_data_14, width: 72
  wire :active_window_write_en_15
  wire :active_window_write_addr_15, width: 7
  wire :active_window_write_data_15, width: 72
  wire :active_window_write_en_16
  wire :active_window_write_addr_16, width: 7
  wire :active_window_write_data_16, width: 72
  wire :active_window_write_en_17
  wire :active_window_write_addr_17, width: 7
  wire :active_window_write_data_17, width: 72
  wire :active_window_write_en_18
  wire :active_window_write_addr_18, width: 7
  wire :active_window_write_data_18, width: 72
  wire :active_window_write_en_19
  wire :active_window_write_addr_19, width: 7
  wire :active_window_write_data_19, width: 72
  wire :active_window_write_en_20
  wire :active_window_write_addr_20, width: 7
  wire :active_window_write_data_20, width: 72
  wire :active_window_write_en_21
  wire :active_window_write_addr_21, width: 7
  wire :active_window_write_data_21, width: 72
  wire :active_window_write_en_22
  wire :active_window_write_addr_22, width: 7
  wire :active_window_write_data_22, width: 72
  wire :active_window_write_en_23
  wire :active_window_write_addr_23, width: 7
  wire :active_window_write_data_23, width: 72
  wire :active_window_write_en_24
  wire :active_window_write_addr_24, width: 7
  wire :active_window_write_data_24, width: 72
  wire :active_window_write_en_25
  wire :active_window_write_addr_25, width: 7
  wire :active_window_write_data_25, width: 72
  wire :active_window_write_en_26
  wire :active_window_write_addr_26, width: 7
  wire :active_window_write_data_26, width: 72
  wire :active_window_write_en_27
  wire :active_window_write_addr_27, width: 7
  wire :active_window_write_data_27, width: 72
  wire :active_window_write_en_28
  wire :active_window_write_addr_28, width: 7
  wire :active_window_write_data_28, width: 72
  wire :active_window_write_en_29
  wire :active_window_write_addr_29, width: 7
  wire :active_window_write_data_29, width: 72
  wire :active_window_write_en_30
  wire :active_window_write_addr_30, width: 7
  wire :active_window_write_data_30, width: 72
  wire :active_window_write_en_31
  wire :active_window_write_addr_31, width: 7
  wire :active_window_write_data_31, width: 72
  wire :active_window_write_en_32
  wire :active_window_write_addr_32, width: 7
  wire :active_window_write_data_32, width: 72
  wire :globals_write_en
  wire :globals_write_addr, width: 7
  wire :globals_write_data, width: 72
  wire :globals_write_en_2
  wire :globals_write_addr_2, width: 7
  wire :globals_write_data_2, width: 72
  wire :globals_write_en_3
  wire :globals_write_addr_3, width: 7
  wire :globals_write_data_3, width: 72
  wire :globals_write_en_4
  wire :globals_write_addr_4, width: 7
  wire :globals_write_data_4, width: 72
  wire :globals_write_en_5
  wire :globals_write_addr_5, width: 7
  wire :globals_write_data_5, width: 72
  wire :globals_write_en_6
  wire :globals_write_addr_6, width: 7
  wire :globals_write_data_6, width: 72
  wire :globals_write_en_7
  wire :globals_write_addr_7, width: 7
  wire :globals_write_data_7, width: 72
  wire :globals_write_en_8
  wire :globals_write_addr_8, width: 7
  wire :globals_write_data_8, width: 72
  wire :odds_write_en
  wire :odds_write_addr, width: 7
  wire :odds_write_data, width: 72
  wire :odds_write_en_2
  wire :odds_write_addr_2, width: 7
  wire :odds_write_data_2, width: 72
  wire :odds_write_en_3
  wire :odds_write_addr_3, width: 7
  wire :odds_write_data_3, width: 72
  wire :odds_write_en_4
  wire :odds_write_addr_4, width: 7
  wire :odds_write_data_4, width: 72
  wire :odds_write_en_5
  wire :odds_write_addr_5, width: 7
  wire :odds_write_data_5, width: 72
  wire :odds_write_en_6
  wire :odds_write_addr_6, width: 7
  wire :odds_write_data_6, width: 72
  wire :odds_write_en_7
  wire :odds_write_addr_7, width: 7
  wire :odds_write_data_7, width: 72
  wire :odds_write_en_8
  wire :odds_write_addr_8, width: 7
  wire :odds_write_data_8, width: 72
  wire :locals_write_en
  wire :locals_write_addr, width: 8
  wire :locals_write_data, width: 72
  wire :locals_write_en_2
  wire :locals_write_addr_2, width: 8
  wire :locals_write_data_2, width: 72
  wire :locals_write_en_3
  wire :locals_write_addr_3, width: 8
  wire :locals_write_data_3, width: 72
  wire :locals_write_en_4
  wire :locals_write_addr_4, width: 8
  wire :locals_write_data_4, width: 72
  wire :locals_write_en_5
  wire :locals_write_addr_5, width: 8
  wire :locals_write_data_5, width: 72
  wire :locals_write_en_6
  wire :locals_write_addr_6, width: 8
  wire :locals_write_data_6, width: 72
  wire :locals_write_en_7
  wire :locals_write_addr_7, width: 8
  wire :locals_write_data_7, width: 72
  wire :locals_write_en_8
  wire :locals_write_addr_8, width: 8
  wire :locals_write_data_8, width: 72
  wire :evens_write_en
  wire :evens_write_addr, width: 7
  wire :evens_write_data, width: 72
  wire :evens_write_en_2
  wire :evens_write_addr_2, width: 7
  wire :evens_write_data_2, width: 72
  wire :evens_write_en_3
  wire :evens_write_addr_3, width: 7
  wire :evens_write_data_3, width: 72
  wire :evens_write_en_4
  wire :evens_write_addr_4, width: 7
  wire :evens_write_data_4, width: 72
  wire :evens_write_en_5
  wire :evens_write_addr_5, width: 7
  wire :evens_write_data_5, width: 72
  wire :evens_write_en_6
  wire :evens_write_addr_6, width: 7
  wire :evens_write_data_6, width: 72
  wire :evens_write_en_7
  wire :evens_write_addr_7, width: 7
  wire :evens_write_data_7, width: 72
  wire :evens_write_en_8
  wire :evens_write_addr_8, width: 7
  wire :evens_write_data_8, width: 72

  memory :active_window, depth: 128, width: 72, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  memory :locals, depth: 256, width: 72, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  memory :evens, depth: 128, width: 72, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  memory :odds, depth: 128, width: 72, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  memory :globals, depth: 128, width: 72, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :active_window, clock: :clk_n, enable: :wr_en_p0,
             addr: :thr_rd_w, data: :a_wr_data_p0
  sync_write :active_window, clock: :clk_n, enable: :wr_en_p1,
             addr: :thr_rd_w2, data: :a_wr_data_p1
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en,
             addr: :active_window_write_addr, data: :active_window_write_data
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_2,
             addr: :active_window_write_addr_2, data: :active_window_write_data_2
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_3,
             addr: :active_window_write_addr_3, data: :active_window_write_data_3
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_4,
             addr: :active_window_write_addr_4, data: :active_window_write_data_4
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_5,
             addr: :active_window_write_addr_5, data: :active_window_write_data_5
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_6,
             addr: :active_window_write_addr_6, data: :active_window_write_data_6
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_7,
             addr: :active_window_write_addr_7, data: :active_window_write_data_7
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_8,
             addr: :active_window_write_addr_8, data: :active_window_write_data_8
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_9,
             addr: :active_window_write_addr_9, data: :active_window_write_data_9
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_10,
             addr: :active_window_write_addr_10, data: :active_window_write_data_10
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_11,
             addr: :active_window_write_addr_11, data: :active_window_write_data_11
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_12,
             addr: :active_window_write_addr_12, data: :active_window_write_data_12
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_13,
             addr: :active_window_write_addr_13, data: :active_window_write_data_13
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_14,
             addr: :active_window_write_addr_14, data: :active_window_write_data_14
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_15,
             addr: :active_window_write_addr_15, data: :active_window_write_data_15
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_16,
             addr: :active_window_write_addr_16, data: :active_window_write_data_16
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_17,
             addr: :active_window_write_addr_17, data: :active_window_write_data_17
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_18,
             addr: :active_window_write_addr_18, data: :active_window_write_data_18
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_19,
             addr: :active_window_write_addr_19, data: :active_window_write_data_19
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_20,
             addr: :active_window_write_addr_20, data: :active_window_write_data_20
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_21,
             addr: :active_window_write_addr_21, data: :active_window_write_data_21
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_22,
             addr: :active_window_write_addr_22, data: :active_window_write_data_22
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_23,
             addr: :active_window_write_addr_23, data: :active_window_write_data_23
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_24,
             addr: :active_window_write_addr_24, data: :active_window_write_data_24
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_25,
             addr: :active_window_write_addr_25, data: :active_window_write_data_25
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_26,
             addr: :active_window_write_addr_26, data: :active_window_write_data_26
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_27,
             addr: :active_window_write_addr_27, data: :active_window_write_data_27
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_28,
             addr: :active_window_write_addr_28, data: :active_window_write_data_28
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_29,
             addr: :active_window_write_addr_29, data: :active_window_write_data_29
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_30,
             addr: :active_window_write_addr_30, data: :active_window_write_data_30
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_31,
             addr: :active_window_write_addr_31, data: :active_window_write_data_31
  sync_write :active_window, clock: :clk_n, enable: :active_window_write_en_32,
             addr: :active_window_write_addr_32, data: :active_window_write_data_32
  sync_write :globals, clock: :clk, enable: :globals_write_en,
             addr: :globals_write_addr, data: :globals_write_data
  sync_write :globals, clock: :clk, enable: :globals_write_en_2,
             addr: :globals_write_addr_2, data: :globals_write_data_2
  sync_write :globals, clock: :clk, enable: :globals_write_en_3,
             addr: :globals_write_addr_3, data: :globals_write_data_3
  sync_write :globals, clock: :clk, enable: :globals_write_en_4,
             addr: :globals_write_addr_4, data: :globals_write_data_4
  sync_write :globals, clock: :clk, enable: :globals_write_en_5,
             addr: :globals_write_addr_5, data: :globals_write_data_5
  sync_write :globals, clock: :clk, enable: :globals_write_en_6,
             addr: :globals_write_addr_6, data: :globals_write_data_6
  sync_write :globals, clock: :clk, enable: :globals_write_en_7,
             addr: :globals_write_addr_7, data: :globals_write_data_7
  sync_write :globals, clock: :clk, enable: :globals_write_en_8,
             addr: :globals_write_addr_8, data: :globals_write_data_8
  sync_write :odds, clock: :clk, enable: :odds_write_en,
             addr: :odds_write_addr, data: :odds_write_data
  sync_write :odds, clock: :clk, enable: :odds_write_en_2,
             addr: :odds_write_addr_2, data: :odds_write_data_2
  sync_write :odds, clock: :clk, enable: :odds_write_en_3,
             addr: :odds_write_addr_3, data: :odds_write_data_3
  sync_write :odds, clock: :clk, enable: :odds_write_en_4,
             addr: :odds_write_addr_4, data: :odds_write_data_4
  sync_write :odds, clock: :clk, enable: :odds_write_en_5,
             addr: :odds_write_addr_5, data: :odds_write_data_5
  sync_write :odds, clock: :clk, enable: :odds_write_en_6,
             addr: :odds_write_addr_6, data: :odds_write_data_6
  sync_write :odds, clock: :clk, enable: :odds_write_en_7,
             addr: :odds_write_addr_7, data: :odds_write_data_7
  sync_write :odds, clock: :clk, enable: :odds_write_en_8,
             addr: :odds_write_addr_8, data: :odds_write_data_8
  sync_write :locals, clock: :clk, enable: :locals_write_en,
             addr: :locals_write_addr, data: :locals_write_data
  sync_write :locals, clock: :clk, enable: :locals_write_en_2,
             addr: :locals_write_addr_2, data: :locals_write_data_2
  sync_write :locals, clock: :clk, enable: :locals_write_en_3,
             addr: :locals_write_addr_3, data: :locals_write_data_3
  sync_write :locals, clock: :clk, enable: :locals_write_en_4,
             addr: :locals_write_addr_4, data: :locals_write_data_4
  sync_write :locals, clock: :clk, enable: :locals_write_en_5,
             addr: :locals_write_addr_5, data: :locals_write_data_5
  sync_write :locals, clock: :clk, enable: :locals_write_en_6,
             addr: :locals_write_addr_6, data: :locals_write_data_6
  sync_write :locals, clock: :clk, enable: :locals_write_en_7,
             addr: :locals_write_addr_7, data: :locals_write_data_7
  sync_write :locals, clock: :clk, enable: :locals_write_en_8,
             addr: :locals_write_addr_8, data: :locals_write_data_8
  sync_write :evens, clock: :clk, enable: :evens_write_en,
             addr: :evens_write_addr, data: :evens_write_data
  sync_write :evens, clock: :clk, enable: :evens_write_en_2,
             addr: :evens_write_addr_2, data: :evens_write_data_2
  sync_write :evens, clock: :clk, enable: :evens_write_en_3,
             addr: :evens_write_addr_3, data: :evens_write_data_3
  sync_write :evens, clock: :clk, enable: :evens_write_en_4,
             addr: :evens_write_addr_4, data: :evens_write_data_4
  sync_write :evens, clock: :clk, enable: :evens_write_en_5,
             addr: :evens_write_addr_5, data: :evens_write_data_5
  sync_write :evens, clock: :clk, enable: :evens_write_en_6,
             addr: :evens_write_addr_6, data: :evens_write_data_6
  sync_write :evens, clock: :clk, enable: :evens_write_en_7,
             addr: :evens_write_addr_7, data: :evens_write_data_7
  sync_write :evens, clock: :clk, enable: :evens_write_en_8,
             addr: :evens_write_addr_8, data: :evens_write_data_8

  sequential clock: :clk_n do
    rd_data_p0 <= open_data_p0
    rd_data_p1 <= open_data_p1
    rd_data_p2 <= open_data_p2
  end

  sequential clock: :clk do
    tcu_array_wr_inhibit_d1 <= tcu_array_wr_inhibit
    a_restore_global_tid_d1 <= a_restore_global_tid
    a_restore_global_addr_d1 <= a_restore_global_addr
    a_restore_tid_d1 <= a_restore_tid
    a_restore_odd_addr_d1 <= a_restore_odd_addr
    a_restore_local_addr_d1 <= a_restore_local_addr
    a_restore_even_addr_d1 <= a_restore_even_addr
    a_restore_global_en_d1 <= a_restore_global_en
    a_restore_odd_en_d1 <= a_restore_odd_en
    a_restore_local_en_d1 <= a_restore_local_en
    a_restore_even_en_d1 <= a_restore_even_en
  end

  behavior do
    thr_rs1 <= cat(a_rd_tid, a_rd_addr_p0)
    thr_rs2 <= cat(a_rd_tid, a_rd_addr_p1)
    thr_rs3 <= cat(a_rd_tid, a_rd_addr_p2)
    thr_rd_w <= cat(a_wr_tid_p0, a_wr_addr_p0)
    thr_rd_w2 <= cat(a_wr_tid_p1, a_wr_addr_p1)
    rd_en_p0 <= ((a_rd_en_p0 & (thr_rs1[4..0] != lit(0, width: 5))) & (~tcu_array_wr_inhibit))
    rd_en_p1 <= ((a_rd_en_p1 & (thr_rs2[4..0] != lit(0, width: 5))) & (~tcu_array_wr_inhibit))
    rd_en_p2 <= ((a_rd_en_p2 & (thr_rs3[4..0] != lit(0, width: 5))) & (~tcu_array_wr_inhibit))
    wr_en_p0 <= ((a_wr_en_p0 & (thr_rd_w[4..0] != lit(0, width: 5))) & (~tcu_array_wr_inhibit))
    wr_en_p1 <= ((a_wr_en_p1 & (thr_rd_w2[4..0] != lit(0, width: 5))) & (~tcu_array_wr_inhibit))
    p0_rd_eq_wr <= ((wr_en_p0 & (thr_rs1 == thr_rd_w)) | (wr_en_p1 & (thr_rs1 == thr_rd_w2)))
    p1_rd_eq_wr <= ((wr_en_p0 & (thr_rs2 == thr_rd_w)) | (wr_en_p1 & (thr_rs2 == thr_rd_w2)))
    p2_rd_eq_wr <= ((wr_en_p0 & (thr_rs3 == thr_rd_w)) | (wr_en_p1 & (thr_rs3 == thr_rd_w2)))
    a_rd_data_p0 <= rd_data_p0
    a_rd_data_p1 <= rd_data_p1
    a_rd_data_p2 <= rd_data_p2
    _open_data_p0_1 = mux(rd_en_p0, mux(p0_rd_eq_wr, lit(0, width: 72), mem_read_expr(:active_window, thr_rs1, width: 72)), lit(0, width: 72))
    open_data_p0 <= mux(clk, _open_data_p0_1, open_data_p0)
    _open_data_p1_2 = mux(rd_en_p1, mux(p1_rd_eq_wr, lit(0, width: 72), mem_read_expr(:active_window, thr_rs2, width: 72)), lit(0, width: 72))
    open_data_p1 <= mux(clk, _open_data_p1_2, open_data_p1)
    _open_data_p2_3 = mux(rd_en_p2, mux(p2_rd_eq_wr, lit(0, width: 72), mem_read_expr(:active_window, thr_rs3, width: 72)), lit(0, width: 72))
    open_data_p2 <= mux(clk, _open_data_p2_3, open_data_p2)
    clk_n <= (~clk)
    active_window_write_en <= (a_restore_global_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr <= cat(a_restore_global_tid_d1, lit(0, width: 5))
    active_window_write_data <= mem_read_expr(:globals, cat(a_restore_global_tid_d1, a_restore_global_addr_d1, lit(0, width: 3)), width: 72)
    active_window_write_en_2 <= (a_restore_global_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_2 <= cat(a_restore_global_tid_d1, lit(1, width: 5))
    active_window_write_data_2 <= mem_read_expr(:globals, cat(a_restore_global_tid_d1, a_restore_global_addr_d1, lit(1, width: 3)), width: 72)
    active_window_write_en_3 <= (a_restore_global_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_3 <= cat(a_restore_global_tid_d1, lit(2, width: 5))
    active_window_write_data_3 <= mem_read_expr(:globals, cat(a_restore_global_tid_d1, a_restore_global_addr_d1, lit(2, width: 3)), width: 72)
    active_window_write_en_4 <= (a_restore_global_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_4 <= cat(a_restore_global_tid_d1, lit(3, width: 5))
    active_window_write_data_4 <= mem_read_expr(:globals, cat(a_restore_global_tid_d1, a_restore_global_addr_d1, lit(3, width: 3)), width: 72)
    active_window_write_en_5 <= (a_restore_global_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_5 <= cat(a_restore_global_tid_d1, lit(4, width: 5))
    active_window_write_data_5 <= mem_read_expr(:globals, cat(a_restore_global_tid_d1, a_restore_global_addr_d1, lit(4, width: 3)), width: 72)
    active_window_write_en_6 <= (a_restore_global_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_6 <= cat(a_restore_global_tid_d1, lit(5, width: 5))
    active_window_write_data_6 <= mem_read_expr(:globals, cat(a_restore_global_tid_d1, a_restore_global_addr_d1, lit(5, width: 3)), width: 72)
    active_window_write_en_7 <= (a_restore_global_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_7 <= cat(a_restore_global_tid_d1, lit(6, width: 5))
    active_window_write_data_7 <= mem_read_expr(:globals, cat(a_restore_global_tid_d1, a_restore_global_addr_d1, lit(6, width: 3)), width: 72)
    active_window_write_en_8 <= (a_restore_global_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_8 <= cat(a_restore_global_tid_d1, lit(7, width: 5))
    active_window_write_data_8 <= mem_read_expr(:globals, cat(a_restore_global_tid_d1, a_restore_global_addr_d1, lit(7, width: 3)), width: 72)
    active_window_write_en_9 <= (a_restore_odd_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_9 <= cat(a_restore_tid_d1, lit(8, width: 5))
    active_window_write_data_9 <= mem_read_expr(:odds, cat(a_restore_tid_d1, a_restore_odd_addr_d1, lit(0, width: 3)), width: 72)
    active_window_write_en_10 <= (a_restore_odd_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_10 <= cat(a_restore_tid_d1, lit(9, width: 5))
    active_window_write_data_10 <= mem_read_expr(:odds, cat(a_restore_tid_d1, a_restore_odd_addr_d1, lit(1, width: 3)), width: 72)
    active_window_write_en_11 <= (a_restore_odd_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_11 <= cat(a_restore_tid_d1, lit(10, width: 5))
    active_window_write_data_11 <= mem_read_expr(:odds, cat(a_restore_tid_d1, a_restore_odd_addr_d1, lit(2, width: 3)), width: 72)
    active_window_write_en_12 <= (a_restore_odd_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_12 <= cat(a_restore_tid_d1, lit(11, width: 5))
    active_window_write_data_12 <= mem_read_expr(:odds, cat(a_restore_tid_d1, a_restore_odd_addr_d1, lit(3, width: 3)), width: 72)
    active_window_write_en_13 <= (a_restore_odd_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_13 <= cat(a_restore_tid_d1, lit(12, width: 5))
    active_window_write_data_13 <= mem_read_expr(:odds, cat(a_restore_tid_d1, a_restore_odd_addr_d1, lit(4, width: 3)), width: 72)
    active_window_write_en_14 <= (a_restore_odd_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_14 <= cat(a_restore_tid_d1, lit(13, width: 5))
    active_window_write_data_14 <= mem_read_expr(:odds, cat(a_restore_tid_d1, a_restore_odd_addr_d1, lit(5, width: 3)), width: 72)
    active_window_write_en_15 <= (a_restore_odd_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_15 <= cat(a_restore_tid_d1, lit(14, width: 5))
    active_window_write_data_15 <= mem_read_expr(:odds, cat(a_restore_tid_d1, a_restore_odd_addr_d1, lit(6, width: 3)), width: 72)
    active_window_write_en_16 <= (a_restore_odd_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_16 <= cat(a_restore_tid_d1, lit(15, width: 5))
    active_window_write_data_16 <= mem_read_expr(:odds, cat(a_restore_tid_d1, a_restore_odd_addr_d1, lit(7, width: 3)), width: 72)
    active_window_write_en_17 <= (a_restore_local_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_17 <= cat(a_restore_tid_d1, lit(16, width: 5))
    active_window_write_data_17 <= mem_read_expr(:locals, cat(a_restore_tid_d1, a_restore_local_addr_d1, lit(0, width: 3)), width: 72)
    active_window_write_en_18 <= (a_restore_local_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_18 <= cat(a_restore_tid_d1, lit(17, width: 5))
    active_window_write_data_18 <= mem_read_expr(:locals, cat(a_restore_tid_d1, a_restore_local_addr_d1, lit(1, width: 3)), width: 72)
    active_window_write_en_19 <= (a_restore_local_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_19 <= cat(a_restore_tid_d1, lit(18, width: 5))
    active_window_write_data_19 <= mem_read_expr(:locals, cat(a_restore_tid_d1, a_restore_local_addr_d1, lit(2, width: 3)), width: 72)
    active_window_write_en_20 <= (a_restore_local_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_20 <= cat(a_restore_tid_d1, lit(19, width: 5))
    active_window_write_data_20 <= mem_read_expr(:locals, cat(a_restore_tid_d1, a_restore_local_addr_d1, lit(3, width: 3)), width: 72)
    active_window_write_en_21 <= (a_restore_local_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_21 <= cat(a_restore_tid_d1, lit(20, width: 5))
    active_window_write_data_21 <= mem_read_expr(:locals, cat(a_restore_tid_d1, a_restore_local_addr_d1, lit(4, width: 3)), width: 72)
    active_window_write_en_22 <= (a_restore_local_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_22 <= cat(a_restore_tid_d1, lit(21, width: 5))
    active_window_write_data_22 <= mem_read_expr(:locals, cat(a_restore_tid_d1, a_restore_local_addr_d1, lit(5, width: 3)), width: 72)
    active_window_write_en_23 <= (a_restore_local_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_23 <= cat(a_restore_tid_d1, lit(22, width: 5))
    active_window_write_data_23 <= mem_read_expr(:locals, cat(a_restore_tid_d1, a_restore_local_addr_d1, lit(6, width: 3)), width: 72)
    active_window_write_en_24 <= (a_restore_local_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_24 <= cat(a_restore_tid_d1, lit(23, width: 5))
    active_window_write_data_24 <= mem_read_expr(:locals, cat(a_restore_tid_d1, a_restore_local_addr_d1, lit(7, width: 3)), width: 72)
    active_window_write_en_25 <= (a_restore_even_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_25 <= cat(a_restore_tid_d1, lit(24, width: 5))
    active_window_write_data_25 <= mem_read_expr(:evens, cat(a_restore_tid_d1, a_restore_even_addr_d1, lit(0, width: 3)), width: 72)
    active_window_write_en_26 <= (a_restore_even_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_26 <= cat(a_restore_tid_d1, lit(25, width: 5))
    active_window_write_data_26 <= mem_read_expr(:evens, cat(a_restore_tid_d1, a_restore_even_addr_d1, lit(1, width: 3)), width: 72)
    active_window_write_en_27 <= (a_restore_even_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_27 <= cat(a_restore_tid_d1, lit(26, width: 5))
    active_window_write_data_27 <= mem_read_expr(:evens, cat(a_restore_tid_d1, a_restore_even_addr_d1, lit(2, width: 3)), width: 72)
    active_window_write_en_28 <= (a_restore_even_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_28 <= cat(a_restore_tid_d1, lit(27, width: 5))
    active_window_write_data_28 <= mem_read_expr(:evens, cat(a_restore_tid_d1, a_restore_even_addr_d1, lit(3, width: 3)), width: 72)
    active_window_write_en_29 <= (a_restore_even_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_29 <= cat(a_restore_tid_d1, lit(28, width: 5))
    active_window_write_data_29 <= mem_read_expr(:evens, cat(a_restore_tid_d1, a_restore_even_addr_d1, lit(4, width: 3)), width: 72)
    active_window_write_en_30 <= (a_restore_even_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_30 <= cat(a_restore_tid_d1, lit(29, width: 5))
    active_window_write_data_30 <= mem_read_expr(:evens, cat(a_restore_tid_d1, a_restore_even_addr_d1, lit(5, width: 3)), width: 72)
    active_window_write_en_31 <= (a_restore_even_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_31 <= cat(a_restore_tid_d1, lit(30, width: 5))
    active_window_write_data_31 <= mem_read_expr(:evens, cat(a_restore_tid_d1, a_restore_even_addr_d1, lit(6, width: 3)), width: 72)
    active_window_write_en_32 <= (a_restore_even_en_d1 & (~tcu_array_wr_inhibit_d1))
    active_window_write_addr_32 <= cat(a_restore_tid_d1, lit(31, width: 5))
    active_window_write_data_32 <= mem_read_expr(:evens, cat(a_restore_tid_d1, a_restore_even_addr_d1, lit(7, width: 3)), width: 72)
    globals_write_en <= (a_save_global_en & (~tcu_array_wr_inhibit))
    globals_write_addr <= cat(a_save_global_tid, a_save_global_addr, lit(0, width: 3))
    globals_write_data <= mem_read_expr(:active_window, cat(a_save_global_tid, lit(0, width: 5)), width: 72)
    globals_write_en_2 <= (a_save_global_en & (~tcu_array_wr_inhibit))
    globals_write_addr_2 <= cat(a_save_global_tid, a_save_global_addr, lit(1, width: 3))
    globals_write_data_2 <= mem_read_expr(:active_window, cat(a_save_global_tid, lit(1, width: 5)), width: 72)
    globals_write_en_3 <= (a_save_global_en & (~tcu_array_wr_inhibit))
    globals_write_addr_3 <= cat(a_save_global_tid, a_save_global_addr, lit(2, width: 3))
    globals_write_data_3 <= mem_read_expr(:active_window, cat(a_save_global_tid, lit(2, width: 5)), width: 72)
    globals_write_en_4 <= (a_save_global_en & (~tcu_array_wr_inhibit))
    globals_write_addr_4 <= cat(a_save_global_tid, a_save_global_addr, lit(3, width: 3))
    globals_write_data_4 <= mem_read_expr(:active_window, cat(a_save_global_tid, lit(3, width: 5)), width: 72)
    globals_write_en_5 <= (a_save_global_en & (~tcu_array_wr_inhibit))
    globals_write_addr_5 <= cat(a_save_global_tid, a_save_global_addr, lit(4, width: 3))
    globals_write_data_5 <= mem_read_expr(:active_window, cat(a_save_global_tid, lit(4, width: 5)), width: 72)
    globals_write_en_6 <= (a_save_global_en & (~tcu_array_wr_inhibit))
    globals_write_addr_6 <= cat(a_save_global_tid, a_save_global_addr, lit(5, width: 3))
    globals_write_data_6 <= mem_read_expr(:active_window, cat(a_save_global_tid, lit(5, width: 5)), width: 72)
    globals_write_en_7 <= (a_save_global_en & (~tcu_array_wr_inhibit))
    globals_write_addr_7 <= cat(a_save_global_tid, a_save_global_addr, lit(6, width: 3))
    globals_write_data_7 <= mem_read_expr(:active_window, cat(a_save_global_tid, lit(6, width: 5)), width: 72)
    globals_write_en_8 <= (a_save_global_en & (~tcu_array_wr_inhibit))
    globals_write_addr_8 <= cat(a_save_global_tid, a_save_global_addr, lit(7, width: 3))
    globals_write_data_8 <= mem_read_expr(:active_window, cat(a_save_global_tid, lit(7, width: 5)), width: 72)
    odds_write_en <= (a_save_odd_en & (~tcu_array_wr_inhibit))
    odds_write_addr <= cat(a_save_tid, a_save_odd_addr, lit(0, width: 3))
    odds_write_data <= mem_read_expr(:active_window, cat(a_save_tid, lit(8, width: 5)), width: 72)
    odds_write_en_2 <= (a_save_odd_en & (~tcu_array_wr_inhibit))
    odds_write_addr_2 <= cat(a_save_tid, a_save_odd_addr, lit(1, width: 3))
    odds_write_data_2 <= mem_read_expr(:active_window, cat(a_save_tid, lit(9, width: 5)), width: 72)
    odds_write_en_3 <= (a_save_odd_en & (~tcu_array_wr_inhibit))
    odds_write_addr_3 <= cat(a_save_tid, a_save_odd_addr, lit(2, width: 3))
    odds_write_data_3 <= mem_read_expr(:active_window, cat(a_save_tid, lit(10, width: 5)), width: 72)
    odds_write_en_4 <= (a_save_odd_en & (~tcu_array_wr_inhibit))
    odds_write_addr_4 <= cat(a_save_tid, a_save_odd_addr, lit(3, width: 3))
    odds_write_data_4 <= mem_read_expr(:active_window, cat(a_save_tid, lit(11, width: 5)), width: 72)
    odds_write_en_5 <= (a_save_odd_en & (~tcu_array_wr_inhibit))
    odds_write_addr_5 <= cat(a_save_tid, a_save_odd_addr, lit(4, width: 3))
    odds_write_data_5 <= mem_read_expr(:active_window, cat(a_save_tid, lit(12, width: 5)), width: 72)
    odds_write_en_6 <= (a_save_odd_en & (~tcu_array_wr_inhibit))
    odds_write_addr_6 <= cat(a_save_tid, a_save_odd_addr, lit(5, width: 3))
    odds_write_data_6 <= mem_read_expr(:active_window, cat(a_save_tid, lit(13, width: 5)), width: 72)
    odds_write_en_7 <= (a_save_odd_en & (~tcu_array_wr_inhibit))
    odds_write_addr_7 <= cat(a_save_tid, a_save_odd_addr, lit(6, width: 3))
    odds_write_data_7 <= mem_read_expr(:active_window, cat(a_save_tid, lit(14, width: 5)), width: 72)
    odds_write_en_8 <= (a_save_odd_en & (~tcu_array_wr_inhibit))
    odds_write_addr_8 <= cat(a_save_tid, a_save_odd_addr, lit(7, width: 3))
    odds_write_data_8 <= mem_read_expr(:active_window, cat(a_save_tid, lit(15, width: 5)), width: 72)
    locals_write_en <= (a_save_local_en & (~tcu_array_wr_inhibit))
    locals_write_addr <= cat(a_save_tid, a_save_local_addr, lit(0, width: 3))
    locals_write_data <= mem_read_expr(:active_window, cat(a_save_tid, lit(16, width: 5)), width: 72)
    locals_write_en_2 <= (a_save_local_en & (~tcu_array_wr_inhibit))
    locals_write_addr_2 <= cat(a_save_tid, a_save_local_addr, lit(1, width: 3))
    locals_write_data_2 <= mem_read_expr(:active_window, cat(a_save_tid, lit(17, width: 5)), width: 72)
    locals_write_en_3 <= (a_save_local_en & (~tcu_array_wr_inhibit))
    locals_write_addr_3 <= cat(a_save_tid, a_save_local_addr, lit(2, width: 3))
    locals_write_data_3 <= mem_read_expr(:active_window, cat(a_save_tid, lit(18, width: 5)), width: 72)
    locals_write_en_4 <= (a_save_local_en & (~tcu_array_wr_inhibit))
    locals_write_addr_4 <= cat(a_save_tid, a_save_local_addr, lit(3, width: 3))
    locals_write_data_4 <= mem_read_expr(:active_window, cat(a_save_tid, lit(19, width: 5)), width: 72)
    locals_write_en_5 <= (a_save_local_en & (~tcu_array_wr_inhibit))
    locals_write_addr_5 <= cat(a_save_tid, a_save_local_addr, lit(4, width: 3))
    locals_write_data_5 <= mem_read_expr(:active_window, cat(a_save_tid, lit(20, width: 5)), width: 72)
    locals_write_en_6 <= (a_save_local_en & (~tcu_array_wr_inhibit))
    locals_write_addr_6 <= cat(a_save_tid, a_save_local_addr, lit(5, width: 3))
    locals_write_data_6 <= mem_read_expr(:active_window, cat(a_save_tid, lit(21, width: 5)), width: 72)
    locals_write_en_7 <= (a_save_local_en & (~tcu_array_wr_inhibit))
    locals_write_addr_7 <= cat(a_save_tid, a_save_local_addr, lit(6, width: 3))
    locals_write_data_7 <= mem_read_expr(:active_window, cat(a_save_tid, lit(22, width: 5)), width: 72)
    locals_write_en_8 <= (a_save_local_en & (~tcu_array_wr_inhibit))
    locals_write_addr_8 <= cat(a_save_tid, a_save_local_addr, lit(7, width: 3))
    locals_write_data_8 <= mem_read_expr(:active_window, cat(a_save_tid, lit(23, width: 5)), width: 72)
    evens_write_en <= (a_save_even_en & (~tcu_array_wr_inhibit))
    evens_write_addr <= cat(a_save_tid, a_save_even_addr, lit(0, width: 3))
    evens_write_data <= mem_read_expr(:active_window, cat(a_save_tid, lit(24, width: 5)), width: 72)
    evens_write_en_2 <= (a_save_even_en & (~tcu_array_wr_inhibit))
    evens_write_addr_2 <= cat(a_save_tid, a_save_even_addr, lit(1, width: 3))
    evens_write_data_2 <= mem_read_expr(:active_window, cat(a_save_tid, lit(25, width: 5)), width: 72)
    evens_write_en_3 <= (a_save_even_en & (~tcu_array_wr_inhibit))
    evens_write_addr_3 <= cat(a_save_tid, a_save_even_addr, lit(2, width: 3))
    evens_write_data_3 <= mem_read_expr(:active_window, cat(a_save_tid, lit(26, width: 5)), width: 72)
    evens_write_en_4 <= (a_save_even_en & (~tcu_array_wr_inhibit))
    evens_write_addr_4 <= cat(a_save_tid, a_save_even_addr, lit(3, width: 3))
    evens_write_data_4 <= mem_read_expr(:active_window, cat(a_save_tid, lit(27, width: 5)), width: 72)
    evens_write_en_5 <= (a_save_even_en & (~tcu_array_wr_inhibit))
    evens_write_addr_5 <= cat(a_save_tid, a_save_even_addr, lit(4, width: 3))
    evens_write_data_5 <= mem_read_expr(:active_window, cat(a_save_tid, lit(28, width: 5)), width: 72)
    evens_write_en_6 <= (a_save_even_en & (~tcu_array_wr_inhibit))
    evens_write_addr_6 <= cat(a_save_tid, a_save_even_addr, lit(5, width: 3))
    evens_write_data_6 <= mem_read_expr(:active_window, cat(a_save_tid, lit(29, width: 5)), width: 72)
    evens_write_en_7 <= (a_save_even_en & (~tcu_array_wr_inhibit))
    evens_write_addr_7 <= cat(a_save_tid, a_save_even_addr, lit(6, width: 3))
    evens_write_data_7 <= mem_read_expr(:active_window, cat(a_save_tid, lit(30, width: 5)), width: 72)
    evens_write_en_8 <= (a_save_even_en & (~tcu_array_wr_inhibit))
    evens_write_addr_8 <= cat(a_save_tid, a_save_even_addr, lit(7, width: 3))
    evens_write_data_8 <= mem_read_expr(:active_window, cat(a_save_tid, lit(31, width: 5)), width: 72)
  end
end
