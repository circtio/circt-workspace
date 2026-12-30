# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_rf16x160.v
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

# T1-common/srams/bw_r_rf16x160.v:688 (fixed configuration)
class BwRRf16x2 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_rf16x2"
  end

  input :word_wen, width: 4
  input :wen
  input :ren
  input :wr_addr, width: 4
  input :rd_addr, width: 4
  input :wr_data, width: 8
  output :rd_data, width: 8
  input :clk
  input :rd_clk
  input :reset_l

  wire :rd_data_temp, width: 8
  wire :inq_ary0_write_en
  wire :inq_ary0_write_data, width: 2
  wire :inq_ary1_write_en
  wire :inq_ary1_write_data, width: 2
  wire :inq_ary2_write_en
  wire :inq_ary2_write_data, width: 2
  wire :inq_ary3_write_en
  wire :inq_ary3_write_data, width: 2
  wire :rd_clk_n

  memory :inq_ary0, depth: 16, width: 2
  memory :inq_ary1, depth: 16, width: 2
  memory :inq_ary2, depth: 16, width: 2
  memory :inq_ary3, depth: 16, width: 2
  sync_write :inq_ary0, clock: :clk, enable: :inq_ary0_write_en,
             addr: :wr_addr, data: :inq_ary0_write_data
  sync_write :inq_ary1, clock: :clk, enable: :inq_ary1_write_en,
             addr: :wr_addr, data: :inq_ary1_write_data
  sync_write :inq_ary2, clock: :clk, enable: :inq_ary2_write_en,
             addr: :wr_addr, data: :inq_ary2_write_data
  sync_write :inq_ary3, clock: :clk, enable: :inq_ary3_write_en,
             addr: :wr_addr, data: :inq_ary3_write_data

  sequential clock: :rd_clk_n do
    _rd_data_temp_1 = cat(
      mem_read_expr(:inq_ary3, rd_addr, width: 2), mem_read_expr(:inq_ary2, rd_addr, width: 2),
      mem_read_expr(:inq_ary1, rd_addr, width: 2), mem_read_expr(:inq_ary0, rd_addr, width: 2)
    )
    rd_data_temp <= mux((~reset_l), lit(0, width: 8), mux((ren == lit(1, width: 1)), _rd_data_temp_1, rd_data_temp))
  end

  behavior do
    inq_ary0_write_en <= ((reset_l & wen) & word_wen[0])
    inq_ary0_write_data <= cat(wr_data[4], wr_data[0])
    inq_ary1_write_en <= ((reset_l & wen) & word_wen[1])
    inq_ary1_write_data <= cat(wr_data[5], wr_data[1])
    inq_ary2_write_en <= ((reset_l & wen) & word_wen[2])
    inq_ary2_write_data <= cat(wr_data[6], wr_data[2])
    inq_ary3_write_en <= ((reset_l & wen) & word_wen[3])
    inq_ary3_write_data <= cat(wr_data[7], wr_data[3])
    rd_clk_n <= (~rd_clk)
    rd_data <= cat(
      rd_data_temp[7], rd_data_temp[5], rd_data_temp[3], rd_data_temp[1], rd_data_temp[6],
      rd_data_temp[4], rd_data_temp[2], rd_data_temp[0]
    )
  end
end
