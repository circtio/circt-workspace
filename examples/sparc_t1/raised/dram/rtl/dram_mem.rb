# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_mem.v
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

# design/sys/iop/dram/rtl/dram_mem.v:23 (fixed configuration)
class DramMem < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_mem"
  end

  output :que_mem_data, width: 256
  output :listen_out, width: 65
  input :que_mem_addr, width: 5
  input :dram_cpu_wr_addr, width: 4
  input :dram_cpu_wr_data, width: 64
  input :dram_clk
  input :clk
  input :dram_cpu_wr_en, width: 4
  input :margin, width: 5
  input :sehold
  input :mem_bypass

  wire :temp0
  wire :temp1
  wire :temp2
  wire :temp3
  wire :si
  wire :listen_out1, width: 65
  wire :listen_out2, width: 65
  wire :listen_out3, width: 65
  wire :dramdatawrqent0b01_csn_rd
  wire :dramdatawrqent0b01_csn_wr
  wire :dramdatawrqent0b01_scan_en
  wire :dramdatawrqent0b01_rd_a, width: 4
  wire :dramdatawrqent0b01_di, width: 65
  wire :dramdatawrqent0b01_listen_out, width: 65
  wire :dramdatawrqent0b01_sun_do, width: 65
  wire :dramdatawrqent1b01_csn_rd
  wire :dramdatawrqent1b01_csn_wr
  wire :dramdatawrqent1b01_scan_en
  wire :dramdatawrqent1b01_rd_a, width: 4
  wire :dramdatawrqent1b01_di, width: 65
  wire :dramdatawrqent1b01_listen_out, width: 65
  wire :dramdatawrqent1b01_sun_do, width: 65
  wire :dramdatawrqent2b01_csn_rd
  wire :dramdatawrqent2b01_csn_wr
  wire :dramdatawrqent2b01_scan_en
  wire :dramdatawrqent2b01_rd_a, width: 4
  wire :dramdatawrqent2b01_di, width: 65
  wire :dramdatawrqent2b01_listen_out, width: 65
  wire :dramdatawrqent2b01_sun_do, width: 65
  wire :dramdatawrqent3b01_csn_rd
  wire :dramdatawrqent3b01_csn_wr
  wire :dramdatawrqent3b01_scan_en
  wire :dramdatawrqent3b01_rd_a, width: 4
  wire :dramdatawrqent3b01_di, width: 65
  wire :dramdatawrqent3b01_listen_out, width: 65
  wire :dramdatawrqent3b01_sun_do, width: 65
  wire :que_mem_data_63_0, width: 64
  wire :que_mem_data_127_64, width: 64
  wire :que_mem_data_191_128, width: 64
  wire :que_mem_data_255_192, width: 64

  instance :dramdatawrqent0b01, BwRf16x65
  port :dram_clk => [:dramdatawrqent0b01, :rd_clk]
  port :clk => [:dramdatawrqent0b01, :wr_clk]
  port :dramdatawrqent0b01_csn_rd => [:dramdatawrqent0b01, :csn_rd]
  port :dramdatawrqent0b01_csn_wr => [:dramdatawrqent0b01, :csn_wr]
  port :sehold => [:dramdatawrqent0b01, :hold]
  port :mem_bypass => [:dramdatawrqent0b01, :testmux_sel]
  port :dramdatawrqent0b01_scan_en => [:dramdatawrqent0b01, :scan_en]
  port :margin => [:dramdatawrqent0b01, :margin]
  port :dramdatawrqent0b01_rd_a => [:dramdatawrqent0b01, :rd_a]
  port :dram_cpu_wr_addr => [:dramdatawrqent0b01, :wr_a]
  port :dramdatawrqent0b01_di => [:dramdatawrqent0b01, :di]
  port :si => [:dramdatawrqent0b01, :si]
  port [:dramdatawrqent0b01, :listen_out] => :dramdatawrqent0b01_listen_out
  port [:dramdatawrqent0b01, :sun_do] => :dramdatawrqent0b01_sun_do

  instance :dramdatawrqent1b01, BwRf16x65
  port :dram_clk => [:dramdatawrqent1b01, :rd_clk]
  port :clk => [:dramdatawrqent1b01, :wr_clk]
  port :dramdatawrqent1b01_csn_rd => [:dramdatawrqent1b01, :csn_rd]
  port :dramdatawrqent1b01_csn_wr => [:dramdatawrqent1b01, :csn_wr]
  port :sehold => [:dramdatawrqent1b01, :hold]
  port :mem_bypass => [:dramdatawrqent1b01, :testmux_sel]
  port :dramdatawrqent1b01_scan_en => [:dramdatawrqent1b01, :scan_en]
  port :margin => [:dramdatawrqent1b01, :margin]
  port :dramdatawrqent1b01_rd_a => [:dramdatawrqent1b01, :rd_a]
  port :dram_cpu_wr_addr => [:dramdatawrqent1b01, :wr_a]
  port :dramdatawrqent1b01_di => [:dramdatawrqent1b01, :di]
  port :si => [:dramdatawrqent1b01, :si]
  port [:dramdatawrqent1b01, :listen_out] => :dramdatawrqent1b01_listen_out
  port [:dramdatawrqent1b01, :sun_do] => :dramdatawrqent1b01_sun_do

  instance :dramdatawrqent2b01, BwRf16x65
  port :dram_clk => [:dramdatawrqent2b01, :rd_clk]
  port :clk => [:dramdatawrqent2b01, :wr_clk]
  port :dramdatawrqent2b01_csn_rd => [:dramdatawrqent2b01, :csn_rd]
  port :dramdatawrqent2b01_csn_wr => [:dramdatawrqent2b01, :csn_wr]
  port :sehold => [:dramdatawrqent2b01, :hold]
  port :mem_bypass => [:dramdatawrqent2b01, :testmux_sel]
  port :dramdatawrqent2b01_scan_en => [:dramdatawrqent2b01, :scan_en]
  port :margin => [:dramdatawrqent2b01, :margin]
  port :dramdatawrqent2b01_rd_a => [:dramdatawrqent2b01, :rd_a]
  port :dram_cpu_wr_addr => [:dramdatawrqent2b01, :wr_a]
  port :dramdatawrqent2b01_di => [:dramdatawrqent2b01, :di]
  port :si => [:dramdatawrqent2b01, :si]
  port [:dramdatawrqent2b01, :listen_out] => :dramdatawrqent2b01_listen_out
  port [:dramdatawrqent2b01, :sun_do] => :dramdatawrqent2b01_sun_do

  instance :dramdatawrqent3b01, BwRf16x65
  port :dram_clk => [:dramdatawrqent3b01, :rd_clk]
  port :clk => [:dramdatawrqent3b01, :wr_clk]
  port :dramdatawrqent3b01_csn_rd => [:dramdatawrqent3b01, :csn_rd]
  port :dramdatawrqent3b01_csn_wr => [:dramdatawrqent3b01, :csn_wr]
  port :sehold => [:dramdatawrqent3b01, :hold]
  port :mem_bypass => [:dramdatawrqent3b01, :testmux_sel]
  port :dramdatawrqent3b01_scan_en => [:dramdatawrqent3b01, :scan_en]
  port :margin => [:dramdatawrqent3b01, :margin]
  port :dramdatawrqent3b01_rd_a => [:dramdatawrqent3b01, :rd_a]
  port :dram_cpu_wr_addr => [:dramdatawrqent3b01, :wr_a]
  port :dramdatawrqent3b01_di => [:dramdatawrqent3b01, :di]
  port :si => [:dramdatawrqent3b01, :si]
  port [:dramdatawrqent3b01, :listen_out] => :dramdatawrqent3b01_listen_out
  port [:dramdatawrqent3b01, :sun_do] => :dramdatawrqent3b01_sun_do

  behavior do
    dramdatawrqent0b01_csn_rd <= que_mem_addr[4]
    dramdatawrqent0b01_csn_wr <= dram_cpu_wr_en[0]
    dramdatawrqent0b01_scan_en <= lit(0, width: 1)
    dramdatawrqent0b01_rd_a <= que_mem_addr[3..0]
    dramdatawrqent0b01_di <= cat(lit(0, width: 1), dram_cpu_wr_data)
    listen_out <= dramdatawrqent0b01_listen_out
    temp0 <= dramdatawrqent0b01_sun_do[64]
    dramdatawrqent1b01_csn_rd <= que_mem_addr[4]
    dramdatawrqent1b01_csn_wr <= dram_cpu_wr_en[1]
    dramdatawrqent1b01_scan_en <= lit(0, width: 1)
    dramdatawrqent1b01_rd_a <= que_mem_addr[3..0]
    dramdatawrqent1b01_di <= cat(lit(0, width: 1), dram_cpu_wr_data)
    listen_out1 <= dramdatawrqent1b01_listen_out
    temp1 <= dramdatawrqent1b01_sun_do[64]
    dramdatawrqent2b01_csn_rd <= que_mem_addr[4]
    dramdatawrqent2b01_csn_wr <= dram_cpu_wr_en[2]
    dramdatawrqent2b01_scan_en <= lit(0, width: 1)
    dramdatawrqent2b01_rd_a <= que_mem_addr[3..0]
    dramdatawrqent2b01_di <= cat(lit(0, width: 1), dram_cpu_wr_data)
    listen_out2 <= dramdatawrqent2b01_listen_out
    temp2 <= dramdatawrqent2b01_sun_do[64]
    dramdatawrqent3b01_csn_rd <= que_mem_addr[4]
    dramdatawrqent3b01_csn_wr <= dram_cpu_wr_en[3]
    dramdatawrqent3b01_scan_en <= lit(0, width: 1)
    dramdatawrqent3b01_rd_a <= que_mem_addr[3..0]
    dramdatawrqent3b01_di <= cat(lit(0, width: 1), dram_cpu_wr_data)
    listen_out3 <= dramdatawrqent3b01_listen_out
    temp3 <= dramdatawrqent3b01_sun_do[64]
    que_mem_data_63_0 <= dramdatawrqent0b01_sun_do[63..0]
    que_mem_data_127_64 <= dramdatawrqent1b01_sun_do[63..0]
    que_mem_data_191_128 <= dramdatawrqent2b01_sun_do[63..0]
    que_mem_data_255_192 <= dramdatawrqent3b01_sun_do[63..0]
    que_mem_data <= cat(que_mem_data_255_192, que_mem_data_191_128, que_mem_data_127_64, que_mem_data_63_0)
    si <= lit(0, width: 1)
  end
end
