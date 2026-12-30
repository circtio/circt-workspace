# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_pad_logic.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/dram_pad_logic.v:21 (fixed configuration)
class DramPadLogic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_pad_logic"
  end

  output :pad_logic_clk_so
  output :io_dram_data_valid
  output :pad_pos_cnt, width: 2
  output :pad_neg_cnt, width: 2
  input :rst_l
  input :arst_l
  input :clk
  input :pad_logic_clk_si
  input :pad_logic_clk_se
  input :testmode_l
  input :dram_io_pad_clk_inv
  input :dram_io_pad_enable
  input :burst_length_four

  wire :cnt_clk
  wire :pad_data_valid_in
  wire :pad_data_valid
  wire :pad_pos_cnt_in, width: 2
  wire :tclk
  wire :dram_io_clk_inv_d1
  wire :pad_logic_clk_si1
  wire :dram_io_pad_enable_d1
  wire :pad_logic_clk_si2
  wire :dram_cnt_enable
  wire :dram_cnt_enable_d1
  wire :pad_logic_clk_si5
  wire :pad_logic_clk_si6
  wire :pad_logic_clk_si3
  wire :pad_logic_clk_si4
  wire :pad_logic_clk_si7
  wire :ff_pos_cnt0_din
  wire :ff_pos_cnt0_q
  wire :ff_pos_cnt1_din
  wire :ff_pos_cnt1_q
  wire :ff_neg_cnt0_din
  wire :ff_neg_cnt0_q
  wire :ff_neg_cnt1_din
  wire :ff_neg_cnt1_q

  instance :ff_clk_inv, DffrlS, SIZE: 1
  port :dram_io_pad_clk_inv => [:ff_clk_inv, :din]
  port :clk => [:ff_clk_inv, :clk]
  port :rst_l => [:ff_clk_inv, :rst_l]
  port [:ff_clk_inv, :q] => :dram_io_clk_inv_d1
  port :pad_logic_clk_se => [:ff_clk_inv, :se]
  port :pad_logic_clk_si => [:ff_clk_inv, :si]
  port [:ff_clk_inv, :so] => :pad_logic_clk_si1

  instance :ff_cnt_en, DffrlS, SIZE: 1
  port :dram_io_pad_enable => [:ff_cnt_en, :din]
  port :clk => [:ff_cnt_en, :clk]
  port :rst_l => [:ff_cnt_en, :rst_l]
  port [:ff_cnt_en, :q] => :dram_io_pad_enable_d1
  port :pad_logic_clk_se => [:ff_cnt_en, :se]
  port :pad_logic_clk_si1 => [:ff_cnt_en, :si]
  port [:ff_cnt_en, :so] => :pad_logic_clk_si2

  instance :ff_cnt_en_d2, DffrlAsync, SIZE: 1
  port :dram_cnt_enable => [:ff_cnt_en_d2, :din]
  port :tclk => [:ff_cnt_en_d2, :clk]
  port :arst_l => [:ff_cnt_en_d2, :rst_l]
  port [:ff_cnt_en_d2, :q] => :dram_cnt_enable_d1
  port :pad_logic_clk_se => [:ff_cnt_en_d2, :se]
  port :pad_logic_clk_si5 => [:ff_cnt_en_d2, :si]
  port [:ff_cnt_en_d2, :so] => :pad_logic_clk_si6

  instance :ff_data_vld, DffS0, SIZE: 1
  port :pad_data_valid_in => [:ff_data_vld, :din]
  port :clk => [:ff_data_vld, :clk]
  port [:ff_data_vld, :q] => :io_dram_data_valid
  port :pad_logic_clk_se => [:ff_data_vld, :se]
  port :pad_logic_clk_si2 => [:ff_data_vld, :si]
  port [:ff_data_vld, :so] => :pad_logic_clk_si3

  instance :ff_pos_cnt0, DffrlAsync, SIZE: 1
  port :ff_pos_cnt0_din => [:ff_pos_cnt0, :din]
  port :clk => [:ff_pos_cnt0, :clk]
  port :arst_l => [:ff_pos_cnt0, :rst_l]
  port [:ff_pos_cnt0, :q] => :ff_pos_cnt0_q
  port :pad_logic_clk_se => [:ff_pos_cnt0, :se]
  port :pad_logic_clk_si3 => [:ff_pos_cnt0, :si]
  port [:ff_pos_cnt0, :so] => :pad_logic_clk_si4

  instance :ff_pos_cnt1, DffrlAsync, SIZE: 1
  port :ff_pos_cnt1_din => [:ff_pos_cnt1, :din]
  port :clk => [:ff_pos_cnt1, :clk]
  port :arst_l => [:ff_pos_cnt1, :rst_l]
  port [:ff_pos_cnt1, :q] => :ff_pos_cnt1_q
  port :pad_logic_clk_se => [:ff_pos_cnt1, :se]
  port :pad_logic_clk_si4 => [:ff_pos_cnt1, :si]
  port [:ff_pos_cnt1, :so] => :pad_logic_clk_si5

  instance :ff_neg_cnt0, DffS0, SIZE: 1
  port :ff_neg_cnt0_din => [:ff_neg_cnt0, :din]
  port :tclk => [:ff_neg_cnt0, :clk]
  port [:ff_neg_cnt0, :q] => :ff_neg_cnt0_q
  port :pad_logic_clk_se => [:ff_neg_cnt0, :se]
  port :pad_logic_clk_si6 => [:ff_neg_cnt0, :si]
  port [:ff_neg_cnt0, :so] => :pad_logic_clk_si7

  instance :ff_neg_cnt1, DffS0, SIZE: 1
  port :ff_neg_cnt1_din => [:ff_neg_cnt1, :din]
  port :tclk => [:ff_neg_cnt1, :clk]
  port [:ff_neg_cnt1, :q] => :ff_neg_cnt1_q
  port :pad_logic_clk_se => [:ff_neg_cnt1, :se]
  port :pad_logic_clk_si7 => [:ff_neg_cnt1, :si]
  port [:ff_neg_cnt1, :so] => :pad_logic_clk_so

  behavior do
    tclk <= mux(testmode_l, (~clk), clk)
    dram_cnt_enable <= (rst_l & mux(dram_io_clk_inv_d1, dram_io_pad_enable_d1, dram_io_pad_enable))
    pad_data_valid_in <= ((pad_pos_cnt.resize(32) == lit(1, width: 32)) | (pad_pos_cnt.resize(32) == lit(3, width: 32)))
    _pad_pos_cnt_in_1 = mux((dram_cnt_enable_d1 | pad_data_valid_in), (pad_pos_cnt + lit(1, width: 2)).resize(2), pad_pos_cnt)
    pad_pos_cnt_in <= (cat(rst_l, rst_l) & mux(burst_length_four, _pad_pos_cnt_in_1, (pad_pos_cnt + lit(1, width: 2)).resize(2)))
    ff_pos_cnt0_din <= pad_pos_cnt_in[0]
    ff_pos_cnt1_din <= pad_pos_cnt_in[1]
    ff_neg_cnt0_din <= ff_pos_cnt0_q
    ff_neg_cnt1_din <= ff_pos_cnt1_q
    pad_pos_cnt <= cat(ff_pos_cnt1_q, ff_pos_cnt0_q)
    pad_neg_cnt <= cat(ff_neg_cnt1_q, ff_neg_cnt0_q)
  end
end
