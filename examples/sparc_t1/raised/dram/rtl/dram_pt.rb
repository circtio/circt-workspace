# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_pt.v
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

# design/sys/iop/dram/rtl/dram_pt.v:21 (fixed configuration)
class DramPt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_pt"
  end

  output :pt_ch0_blk_new_openbank
  output :pt_ch1_blk_new_openbank
  output :pt_max_banks_open, width: 17
  output :pt_max_time, width: 16
  output :dram_pt_max_banks_open_valid
  output :dram_pt_max_time_valid
  output :dram_pt_ucb_data, width: 17
  input :clk
  input :rst_l
  input :dram_local_pt0_opened_bank
  input :dram_local_pt1_opened_bank
  input :dram_other_pt0_opened_bank
  input :dram_other_pt1_opened_bank
  input :que_max_banks_open_valid0
  input :que_max_banks_open_valid1
  input :que_max_banks_open0, width: 17
  input :que_max_banks_open1, width: 17
  input :que_max_time_valid0
  input :que_max_time_valid1
  input :arst_l
  input :dram_other_pt_max_banks_open_valid
  input :dram_other_pt_max_time_valid
  input :dram_other_pt_ucb_data, width: 17

  wire :pt_time_cntr_in, width: 16
  wire :pt_time_cntr, width: 16
  wire :pt_other_pt0_opened_bank
  wire :pt_other_pt1_opened_bank
  wire :pt_max_banks_open_in, width: 17
  wire :pt_max_time_en
  wire :pt_max_time_in, width: 16
  wire :pt_banks_open_en
  wire :pt_banks_open_in, width: 17
  wire :pt_banks_open, width: 17
  wire :pt_banks_open_rst_l
  wire :pt_time_cntr_rst_l
  wire :pt_blk_new_openbank
  wire :pt_blk_new_openbank_d1
  wire :ff_max_banks_open_q, width: 17
  wire :ff_max_time_q, width: 16
  wire :ff_banks_open_q, width: 17
  wire :ff_time_cntr_q, width: 16

  instance :ff_max_banks_open, DffslAsyncNs60, SIZE: 17
  port :pt_max_banks_open_in => [:ff_max_banks_open, :din]
  port :clk => [:ff_max_banks_open, :clk]
  port :arst_l => [:ff_max_banks_open, :set_l]
  port [:ff_max_banks_open, :q] => :ff_max_banks_open_q

  instance :ff_max_time, DffslAsyncNs61, SIZE: 16
  port :pt_max_time_in => [:ff_max_time, :din]
  port :clk => [:ff_max_time, :clk]
  port :arst_l => [:ff_max_time, :set_l]
  port [:ff_max_time, :q] => :ff_max_time_q

  instance :ff_banks_open, DffrleNs62, SIZE: 17
  port :pt_banks_open_in => [:ff_banks_open, :din]
  port :pt_banks_open_rst_l => [:ff_banks_open, :rst_l]
  port :pt_banks_open_en => [:ff_banks_open, :en]
  port :clk => [:ff_banks_open, :clk]
  port [:ff_banks_open, :q] => :ff_banks_open_q

  instance :ff_time_cntr, DffrlNs63, SIZE: 16
  port :pt_time_cntr_in => [:ff_time_cntr, :din]
  port :clk => [:ff_time_cntr, :clk]
  port :pt_time_cntr_rst_l => [:ff_time_cntr, :rst_l]
  port [:ff_time_cntr, :q] => :ff_time_cntr_q

  instance :ff_blk_openbank, DffNs, SIZE: 1
  port :pt_blk_new_openbank => [:ff_blk_openbank, :din]
  port :clk => [:ff_blk_openbank, :clk]
  port [:ff_blk_openbank, :q] => :pt_blk_new_openbank_d1

  behavior do
    pt_other_pt0_opened_bank <= dram_other_pt0_opened_bank
    pt_other_pt1_opened_bank <= dram_other_pt1_opened_bank
    dram_pt_max_banks_open_valid <= (que_max_banks_open_valid0 | que_max_banks_open_valid1)
    dram_pt_max_time_valid <= (que_max_time_valid0 | que_max_time_valid1)
    _dram_pt_ucb_data_1 = mux(que_max_time_valid0, cat(lit(0, width: 1), que_max_banks_open0[15..0]), cat(lit(0, width: 1), que_max_banks_open1[15..0]))
    dram_pt_ucb_data <= mux(que_max_banks_open_valid0, que_max_banks_open0, mux(que_max_banks_open_valid1, que_max_banks_open1, _dram_pt_ucb_data_1))
    _pt_max_banks_open_in_2 = mux(que_max_banks_open_valid0, que_max_banks_open0, mux(que_max_banks_open_valid1, que_max_banks_open1, pt_max_banks_open))
    pt_max_banks_open_in <= mux((~rst_l), pt_max_banks_open, mux(dram_other_pt_max_banks_open_valid, dram_other_pt_ucb_data, _pt_max_banks_open_in_2))
    pt_max_time_en <= ((((~rst_l) | que_max_time_valid0) | que_max_time_valid1) | dram_other_pt_max_time_valid)
    _pt_max_time_in_3 = mux(que_max_time_valid0, que_max_banks_open0[15..0], mux(que_max_time_valid1, que_max_banks_open1[15..0], pt_max_time))
    pt_max_time_in <= mux((~rst_l), pt_max_time, mux(dram_other_pt_max_time_valid, dram_other_pt_ucb_data[15..0], _pt_max_time_in_3))
    pt_banks_open_en <= (((dram_local_pt0_opened_bank | dram_local_pt1_opened_bank) | pt_other_pt0_opened_bank) | pt_other_pt1_opened_bank)
    _pt_banks_open_in_4 = ((pt_banks_open + cat(lit(0, width: 16), dram_local_pt0_opened_bank)).resize(17) + cat(lit(0, width: 16), dram_local_pt1_opened_bank)).resize(17)
    pt_banks_open_in <= ((_pt_banks_open_in_4 + cat(lit(0, width: 16), pt_other_pt0_opened_bank)).resize(17) + cat(lit(0, width: 16), pt_other_pt1_opened_bank)).resize(17)
    pt_banks_open_rst_l <= (rst_l & (~(pt_max_time == pt_time_cntr)))
    pt_time_cntr_in <= (pt_time_cntr + lit(1, width: 16)).resize(16)
    pt_time_cntr_rst_l <= (rst_l & (~pt_time_cntr.uge(pt_max_time)))
    pt_blk_new_openbank <= pt_banks_open_in.uge(pt_max_banks_open)
    pt_ch0_blk_new_openbank <= pt_blk_new_openbank_d1
    pt_ch1_blk_new_openbank <= pt_blk_new_openbank_d1
    pt_max_banks_open <= ff_max_banks_open_q
    pt_max_time <= ff_max_time_q
    pt_banks_open <= ff_banks_open_q
    pt_time_cntr <= ff_time_cntr_q
  end
end
