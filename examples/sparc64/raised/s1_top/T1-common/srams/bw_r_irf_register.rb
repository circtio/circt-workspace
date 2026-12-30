# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_irf_register.v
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

# T1-common/srams/bw_r_irf_register.v:148 (fixed configuration)
class BwRIrfRegister < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_irf_register"
  end

  input :clk
  input :wrens, width: 4
  input :save
  input :save_addr, width: 5
  input :restore
  input :restore_addr, width: 5
  input :wr_data0, width: 72
  input :wr_data1, width: 72
  input :wr_data2, width: 72
  input :wr_data3, width: 72
  input :rd_thread, width: 2
  output :rd_data, width: 72

  wire :reg_th0, width: 72
  wire :reg_th1, width: 72
  wire :reg_th2, width: 72
  wire :reg_th3, width: 72
  wire :rd_addr, width: 5
  wire :wr_addr, width: 5
  wire :save_d
  wire :restore_data, width: 72
  wire :save_data, width: 72
  wire :restores, width: 4
  wire :wrdata0, width: 72
  wire :wrdata1, width: 72
  wire :wrdata2, width: 72
  wire :wrdata3, width: 72
  wire :wr_en, width: 4
  wire :clk_n
  wire :mux4_2_sel, width: 2
  wire :mux2_5_sel
  wire :mux2_6_sel
  wire :mux2_7_sel
  wire :mux2_8_sel

  memory :window, depth: 32, width: 72
  sync_write :window, clock: :clk_n, enable: :save_d,
             addr: :wr_addr, data: :save_data

  instance :mux4_1, BwRIrf724x1Mux
  port :rd_thread => [:mux4_1, :sel]
  port [:mux4_1, :y] => :rd_data
  port :reg_th0 => [:mux4_1, :x0]
  port :reg_th1 => [:mux4_1, :x1]
  port :reg_th2 => [:mux4_1, :x2]
  port :reg_th3 => [:mux4_1, :x3]

  instance :mux4_2, BwRIrf724x1Mux
  port :mux4_2_sel => [:mux4_2, :sel]
  port [:mux4_2, :y] => :save_data
  port :reg_th0 => [:mux4_2, :x0]
  port :reg_th1 => [:mux4_2, :x1]
  port :reg_th2 => [:mux4_2, :x2]
  port :reg_th3 => [:mux4_2, :x3]

  instance :mux2_5, BwRIrf722x1Mux
  port :mux2_5_sel => [:mux2_5, :sel]
  port [:mux2_5, :y] => :wrdata0
  port :wr_data0 => [:mux2_5, :x0]
  port :restore_data => [:mux2_5, :x1]

  instance :mux2_6, BwRIrf722x1Mux
  port :mux2_6_sel => [:mux2_6, :sel]
  port [:mux2_6, :y] => :wrdata1
  port :wr_data1 => [:mux2_6, :x0]
  port :restore_data => [:mux2_6, :x1]

  instance :mux2_7, BwRIrf722x1Mux
  port :mux2_7_sel => [:mux2_7, :sel]
  port [:mux2_7, :y] => :wrdata2
  port :wr_data2 => [:mux2_7, :x0]
  port :restore_data => [:mux2_7, :x1]

  instance :mux2_8, BwRIrf722x1Mux
  port :mux2_8_sel => [:mux2_8, :sel]
  port [:mux2_8, :y] => :wrdata3
  port :wr_data3 => [:mux2_8, :x0]
  port :restore_data => [:mux2_8, :x1]

  sequential clock: :clk_n do
    rd_addr <= restore_addr
  end

  sequential clock: :clk do
    wr_addr <= save_addr
  end

  sequential clock: :clk do
    save_d <= save
  end

  sequential clock: :clk,
             initial_values: { reg_th0: 0, reg_th1: 0, reg_th2: 0, reg_th3: 0 } do
    reg_th0 <= mux(wr_en[0], wrdata0, reg_th0)
    reg_th1 <= mux(wr_en[1], wrdata1, reg_th1)
    reg_th2 <= mux(wr_en[2], wrdata2, reg_th2)
    reg_th3 <= mux(wr_en[3], wrdata3, reg_th3)
  end

  behavior do
    clk_n <= (~clk)
    restore_data <= mem_read_expr(:window, rd_addr, width: 72)
    restores <= ((lit(1, width: 4) << rd_addr[4..3]) & restore.replicate(4))
    wr_en <= (wrens | (restores & (wr_addr != rd_addr).replicate(4)))
    mux4_2_sel <= wr_addr[4..3]
    mux2_5_sel <= restores[0]
    mux2_6_sel <= restores[1]
    mux2_7_sel <= restores[2]
    mux2_8_sel <= restores[3]
  end
end
