# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_dq_edgelogic.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/dram_dq_edgelogic.v:21 (fixed configuration)
class DramDqEdgelogic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_dq_edgelogic"
  end

  output :io_dram_data_in_hi
  output :io_dram_data_in
  output :dq_pad_clk_so
  output :to_pad
  output :oe
  output :afi
  input :clk
  input :rst_l
  input :arst_l
  input :dq_pad_clk_se
  input :dq_pad_clk_si
  input :dqs_read
  input :data_pos
  input :data_neg
  input :pad_pos_cnt, width: 2
  input :pad_neg_cnt, width: 2
  input :dram_io_drive_enable
  input :dram_io_pad_enable
  input :dram_io_ptr_clk_inv
  input :burst_length_four
  input :to_core
  input :testmode_l
  input :test_mode
  input :tp_out_type
  input :afo

  wire :pad_ptr0_pos
  wire :pad_ptr1_pos
  wire :pad_ptr2_pos
  wire :pad_ptr3_pos
  wire :pad_pos_data
  wire :pad_neg_data
  wire :pad_data_clk_flip_out
  wire :pad_data_cap_clk
  wire :dq_pad_enable
  wire :pad_ptr_pos0_in, width: 2
  wire :pad_ptr_pos0, width: 2
  wire :dram_io_ptr_clk_d1
  wire :tclk
  wire :dq_pad_clk_si0
  wire :dram_io_pad_enable_p_d1
  wire :dq_pad_clk_si13
  wire :dq_pad_clk_si1
  wire :dram_io_pad_enable_pn_d1
  wire :dram_io_pad_enable_n_d1
  wire :dq_pad_clk_si14
  wire :dq_pad_clk_si2
  wire :dram_io_pad_enable_np_d1
  wire :dq_pad_pos_neg_rd_en
  wire :dq_pad_neg_pos_rd_en
  wire :dram_io_pad_enable_d1
  wire :data_pos_d1
  wire :dq_pad_clk_si3
  wire :data_neg_d1
  wire :dq_pad_clk_si4
  wire :dq_pad_clk_si5
  wire :data_out
  wire :enable_q
  wire :dq_pad_clk_so_clk
  wire :enable_data
  wire :output_enable
  wire :dq_pad_clk_si15
  wire :dq_pad_clkn_si0
  wire :dq_pad_clkn_si1
  wire :dram_pad_data0
  wire :dq_pad_clk_si6
  wire :dq_pad_clk_si7
  wire :dram_pad_data1
  wire :dq_pad_clk_si8
  wire :dram_pad_data2
  wire :dq_pad_clk_si9
  wire :dram_pad_data3
  wire :dq_pad_clk_si10
  wire :dram_neg_pad_data0
  wire :dq_pad_clkn_si2
  wire :dram_neg_pad_data1
  wire :dq_pad_clkn_si3
  wire :dram_neg_pad_data2
  wire :dq_pad_clkn_si4
  wire :dram_neg_pad_data3
  wire :dq_pad_clkn_so
  wire :dq_pad_clk_si11
  wire :dq_pad_clk_si12
  wire :ff_ptr_pos0_din
  wire :ff_ptr_pos0_clk
  wire :ff_ptr_pos0_rst_l
  wire :ff_ptr_pos0_q
  wire :ff_ptr_pos1_din
  wire :ff_ptr_pos1_clk
  wire :ff_ptr_pos1_rst_l
  wire :ff_ptr_pos1_q
  wire :ff_data_neg0_in0_clk
  wire :ff_data_neg1_in0_clk
  wire :ff_data_neg2_in0_clk
  wire :ff_data_neg3_in0_clk

  instance :flop_io_pad_clk_bit1, DffS0, SIZE: 1
  port :dram_io_ptr_clk_inv => [:flop_io_pad_clk_bit1, :din]
  port :clk => [:flop_io_pad_clk_bit1, :clk]
  port [:flop_io_pad_clk_bit1, :q] => :dram_io_ptr_clk_d1
  port :dq_pad_clk_se => [:flop_io_pad_clk_bit1, :se]
  port :dq_pad_clk_si => [:flop_io_pad_clk_bit1, :si]
  port [:flop_io_pad_clk_bit1, :so] => :dq_pad_clk_si0

  instance :flop_io_pad_enable_p, DffS0, SIZE: 1
  port :dram_io_pad_enable => [:flop_io_pad_enable_p, :din]
  port :clk => [:flop_io_pad_enable_p, :clk]
  port [:flop_io_pad_enable_p, :q] => :dram_io_pad_enable_p_d1
  port :dq_pad_clk_se => [:flop_io_pad_enable_p, :se]
  port :dq_pad_clk_si13 => [:flop_io_pad_enable_p, :si]
  port [:flop_io_pad_enable_p, :so] => :dq_pad_clk_si1

  instance :flop_io_pad_enable_pn, DffS0, SIZE: 1
  port :dram_io_pad_enable_p_d1 => [:flop_io_pad_enable_pn, :din]
  port :tclk => [:flop_io_pad_enable_pn, :clk]
  port [:flop_io_pad_enable_pn, :q] => :dram_io_pad_enable_pn_d1
  port :dq_pad_clk_se => [:flop_io_pad_enable_pn, :se]
  port :dq_pad_clk_si0 => [:flop_io_pad_enable_pn, :si]
  port [:flop_io_pad_enable_pn, :so] => :dq_pad_clk_si13

  instance :flop_io_pad_enable_n, DffS0, SIZE: 1
  port :dram_io_pad_enable => [:flop_io_pad_enable_n, :din]
  port :tclk => [:flop_io_pad_enable_n, :clk]
  port [:flop_io_pad_enable_n, :q] => :dram_io_pad_enable_n_d1
  port :dq_pad_clk_se => [:flop_io_pad_enable_n, :se]
  port :dq_pad_clk_si14 => [:flop_io_pad_enable_n, :si]
  port [:flop_io_pad_enable_n, :so] => :dq_pad_clk_si2

  instance :flop_io_pad_enable_np, DffS0, SIZE: 1
  port :dram_io_pad_enable_n_d1 => [:flop_io_pad_enable_np, :din]
  port :clk => [:flop_io_pad_enable_np, :clk]
  port [:flop_io_pad_enable_np, :q] => :dram_io_pad_enable_np_d1
  port :dq_pad_clk_se => [:flop_io_pad_enable_np, :se]
  port :dq_pad_clk_si1 => [:flop_io_pad_enable_np, :si]
  port [:flop_io_pad_enable_np, :so] => :dq_pad_clk_si14

  instance :flop_data_pos, DffS0, SIZE: 1
  port :data_pos => [:flop_data_pos, :din]
  port :tclk => [:flop_data_pos, :clk]
  port [:flop_data_pos, :q] => :data_pos_d1
  port :dq_pad_clk_se => [:flop_data_pos, :se]
  port :dq_pad_clk_si2 => [:flop_data_pos, :si]
  port [:flop_data_pos, :so] => :dq_pad_clk_si3

  instance :flop_data_neg, DffS0, SIZE: 1
  port :data_neg => [:flop_data_neg, :din]
  port :clk => [:flop_data_neg, :clk]
  port [:flop_data_neg, :q] => :data_neg_d1
  port :dq_pad_clk_se => [:flop_data_neg, :se]
  port :dq_pad_clk_si4 => [:flop_data_neg, :si]
  port [:flop_data_neg, :so] => :dq_pad_clk_si5

  instance :flop_drive_dqs, DffS0, SIZE: 1
  port :dram_io_drive_enable => [:flop_drive_dqs, :din]
  port :clk => [:flop_drive_dqs, :clk]
  port [:flop_drive_dqs, :q] => :enable_q
  port :dq_pad_clk_se => [:flop_drive_dqs, :se]
  port :dq_pad_clk_si5 => [:flop_drive_dqs, :si]
  port [:flop_drive_dqs, :so] => :dq_pad_clk_so_clk

  instance :flop_drive_data, DffS0, SIZE: 1
  port :enable_q => [:flop_drive_data, :din]
  port :tclk => [:flop_drive_data, :clk]
  port [:flop_drive_data, :q] => :enable_data
  port :dq_pad_clk_se => [:flop_drive_data, :se]
  port :dq_pad_clk_si3 => [:flop_drive_data, :si]
  port [:flop_drive_data, :so] => :dq_pad_clk_si4

  instance :ff_ptr_pos0, DffrlAsync, SIZE: 1
  port :ff_ptr_pos0_din => [:ff_ptr_pos0, :din]
  port :ff_ptr_pos0_clk => [:ff_ptr_pos0, :clk]
  port :ff_ptr_pos0_rst_l => [:ff_ptr_pos0, :rst_l]
  port [:ff_ptr_pos0, :q] => :ff_ptr_pos0_q
  port :dq_pad_clk_se => [:ff_ptr_pos0, :se]
  port :dq_pad_clk_si15 => [:ff_ptr_pos0, :si]
  port [:ff_ptr_pos0, :so] => :dq_pad_clkn_si0

  instance :ff_ptr_pos1, DffrlAsync, SIZE: 1
  port :ff_ptr_pos1_din => [:ff_ptr_pos1, :din]
  port :ff_ptr_pos1_clk => [:ff_ptr_pos1, :clk]
  port :ff_ptr_pos1_rst_l => [:ff_ptr_pos1, :rst_l]
  port [:ff_ptr_pos1, :q] => :ff_ptr_pos1_q
  port :dq_pad_clk_se => [:ff_ptr_pos1, :se]
  port :dq_pad_clkn_si0 => [:ff_ptr_pos1, :si]
  port [:ff_ptr_pos1, :so] => :dq_pad_clkn_si1

  instance :ff_data_pos0_in0, DffeS113, SIZE: 1
  port :to_core => [:ff_data_pos0_in0, :din]
  port :pad_ptr0_pos => [:ff_data_pos0_in0, :en]
  port :dqs_read => [:ff_data_pos0_in0, :clk]
  port [:ff_data_pos0_in0, :q] => :dram_pad_data0
  port :dq_pad_clk_se => [:ff_data_pos0_in0, :se]
  port :dq_pad_clk_si6 => [:ff_data_pos0_in0, :si]
  port [:ff_data_pos0_in0, :so] => :dq_pad_clk_si7

  instance :ff_data_pos1_in0, DffeS113, SIZE: 1
  port :to_core => [:ff_data_pos1_in0, :din]
  port :pad_ptr1_pos => [:ff_data_pos1_in0, :en]
  port :dqs_read => [:ff_data_pos1_in0, :clk]
  port [:ff_data_pos1_in0, :q] => :dram_pad_data1
  port :dq_pad_clk_se => [:ff_data_pos1_in0, :se]
  port :dq_pad_clk_si7 => [:ff_data_pos1_in0, :si]
  port [:ff_data_pos1_in0, :so] => :dq_pad_clk_si8

  instance :ff_data_pos2_in0, DffeS113, SIZE: 1
  port :to_core => [:ff_data_pos2_in0, :din]
  port :pad_ptr2_pos => [:ff_data_pos2_in0, :en]
  port :dqs_read => [:ff_data_pos2_in0, :clk]
  port [:ff_data_pos2_in0, :q] => :dram_pad_data2
  port :dq_pad_clk_se => [:ff_data_pos2_in0, :se]
  port :dq_pad_clk_si8 => [:ff_data_pos2_in0, :si]
  port [:ff_data_pos2_in0, :so] => :dq_pad_clk_si9

  instance :ff_data_pos3_in0, DffeS113, SIZE: 1
  port :to_core => [:ff_data_pos3_in0, :din]
  port :pad_ptr3_pos => [:ff_data_pos3_in0, :en]
  port :dqs_read => [:ff_data_pos3_in0, :clk]
  port [:ff_data_pos3_in0, :q] => :dram_pad_data3
  port :dq_pad_clk_se => [:ff_data_pos3_in0, :se]
  port :dq_pad_clk_si9 => [:ff_data_pos3_in0, :si]
  port [:ff_data_pos3_in0, :so] => :dq_pad_clk_si10

  instance :ff_data_neg0_in0, DffeS113, SIZE: 1
  port :to_core => [:ff_data_neg0_in0, :din]
  port :pad_ptr0_pos => [:ff_data_neg0_in0, :en]
  port :ff_data_neg0_in0_clk => [:ff_data_neg0_in0, :clk]
  port [:ff_data_neg0_in0, :q] => :dram_neg_pad_data0
  port :dq_pad_clk_se => [:ff_data_neg0_in0, :se]
  port :dq_pad_clkn_si1 => [:ff_data_neg0_in0, :si]
  port [:ff_data_neg0_in0, :so] => :dq_pad_clkn_si2

  instance :ff_data_neg1_in0, DffeS113, SIZE: 1
  port :to_core => [:ff_data_neg1_in0, :din]
  port :pad_ptr1_pos => [:ff_data_neg1_in0, :en]
  port :ff_data_neg1_in0_clk => [:ff_data_neg1_in0, :clk]
  port [:ff_data_neg1_in0, :q] => :dram_neg_pad_data1
  port :dq_pad_clk_se => [:ff_data_neg1_in0, :se]
  port :dq_pad_clkn_si2 => [:ff_data_neg1_in0, :si]
  port [:ff_data_neg1_in0, :so] => :dq_pad_clkn_si3

  instance :ff_data_neg2_in0, DffeS113, SIZE: 1
  port :to_core => [:ff_data_neg2_in0, :din]
  port :pad_ptr2_pos => [:ff_data_neg2_in0, :en]
  port :ff_data_neg2_in0_clk => [:ff_data_neg2_in0, :clk]
  port [:ff_data_neg2_in0, :q] => :dram_neg_pad_data2
  port :dq_pad_clk_se => [:ff_data_neg2_in0, :se]
  port :dq_pad_clkn_si3 => [:ff_data_neg2_in0, :si]
  port [:ff_data_neg2_in0, :so] => :dq_pad_clkn_si4

  instance :ff_data_neg3_in0, DffeS113, SIZE: 1
  port :to_core => [:ff_data_neg3_in0, :din]
  port :pad_ptr3_pos => [:ff_data_neg3_in0, :en]
  port :ff_data_neg3_in0_clk => [:ff_data_neg3_in0, :clk]
  port [:ff_data_neg3_in0, :q] => :dram_neg_pad_data3
  port :dq_pad_clk_se => [:ff_data_neg3_in0, :se]
  port :dq_pad_clkn_si4 => [:ff_data_neg3_in0, :si]
  port [:ff_data_neg3_in0, :so] => :dq_pad_clkn_so

  instance :ff_data_pos_dqs, DffS0, SIZE: 1
  port :pad_pos_data => [:ff_data_pos_dqs, :din]
  port :clk => [:ff_data_pos_dqs, :clk]
  port [:ff_data_pos_dqs, :q] => :io_dram_data_in_hi
  port :dq_pad_clk_se => [:ff_data_pos_dqs, :se]
  port :dq_pad_clk_so_clk => [:ff_data_pos_dqs, :si]
  port [:ff_data_pos_dqs, :so] => :dq_pad_clk_si11

  instance :ff_data_neg_dqs, DffS0, SIZE: 1
  port :pad_neg_data => [:ff_data_neg_dqs, :din]
  port :tclk => [:ff_data_neg_dqs, :clk]
  port [:ff_data_neg_dqs, :q] => :io_dram_data_in
  port :dq_pad_clk_se => [:ff_data_neg_dqs, :se]
  port :dq_pad_clk_si11 => [:ff_data_neg_dqs, :si]
  port [:ff_data_neg_dqs, :so] => :dq_pad_clk_si12

  instance :lockup_latch_clk_dqs, BwU1Scanlg2x
  port [:lockup_latch_clk_dqs, :so] => :dq_pad_clk_si6
  port :dq_pad_clk_si12 => [:lockup_latch_clk_dqs, :sd]
  port :tclk => [:lockup_latch_clk_dqs, :ck]
  port :dq_pad_clk_se => [:lockup_latch_clk_dqs, :se]

  instance :lockup_latch_dqs_inv_dqs, BwU1Scanlg2x
  port [:lockup_latch_dqs_inv_dqs, :so] => :dq_pad_clk_si15
  port :dq_pad_clk_si10 => [:lockup_latch_dqs_inv_dqs, :sd]
  port :dqs_read => [:lockup_latch_dqs_inv_dqs, :ck]
  port :dq_pad_clk_se => [:lockup_latch_dqs_inv_dqs, :se]

  instance :ff_dummy_scan, DffNs, SIZE: 1
  port :dq_pad_clkn_so => [:ff_dummy_scan, :din]
  port :clk => [:ff_dummy_scan, :clk]
  port [:ff_dummy_scan, :q] => :dq_pad_clk_so

  behavior do
    tclk <= mux(testmode_l, (~clk), clk)
    dq_pad_pos_neg_rd_en <= (dram_io_pad_enable_p_d1 | dram_io_pad_enable_pn_d1)
    dq_pad_neg_pos_rd_en <= (dram_io_pad_enable_n_d1 | dram_io_pad_enable_np_d1)
    dram_io_pad_enable_d1 <= mux(dram_io_ptr_clk_d1, dq_pad_neg_pos_rd_en, dq_pad_pos_neg_rd_en)
    dq_pad_enable <= (dram_io_pad_enable_d1 | (ff_ptr_pos0_q == lit(1, width: 1)))
    data_out <= mux(dqs_read, data_neg_d1, data_pos_d1)
    output_enable <= (enable_data & enable_q)
    _pad_ptr_pos0_in_1 = mux((dram_io_pad_enable_d1 | (~(pad_ptr_pos0 == lit(0, width: 2)))), (pad_ptr_pos0 + lit(1, width: 2)).resize(2), pad_ptr_pos0)
    pad_ptr_pos0_in <= mux(burst_length_four, mux(dq_pad_enable, (pad_ptr_pos0 + lit(1, width: 2)).resize(2), pad_ptr_pos0), _pad_ptr_pos0_in_1)
    pad_ptr0_pos <= (pad_ptr_pos0.resize(32) == lit(0, width: 32))
    pad_ptr1_pos <= (pad_ptr_pos0.resize(32) == lit(1, width: 32))
    pad_ptr2_pos <= (pad_ptr_pos0.resize(32) == lit(2, width: 32))
    pad_ptr3_pos <= (pad_ptr_pos0.resize(32) == lit(3, width: 32))
    pad_pos_data <= case_expr(pad_pos_cnt.resize(32), {
      3 => dram_pad_data2,
      2 => dram_pad_data1,
      1 => dram_pad_data0
    }, default: dram_pad_data3, width: 1)
    pad_neg_data <= case_expr(pad_neg_cnt.resize(32), {
      3 => dram_neg_pad_data2,
      2 => dram_neg_pad_data1,
      1 => dram_neg_pad_data0
    }, default: dram_neg_pad_data3, width: 1)
    oe <= mux(test_mode, tp_out_type, output_enable)
    to_pad <= mux(test_mode, afo, data_out)
    afi <= (test_mode & to_core)
    ff_ptr_pos0_din <= pad_ptr_pos0_in[0]
    ff_ptr_pos0_clk <= (~dqs_read)
    ff_ptr_pos0_rst_l <= (arst_l & (rst_l | (~testmode_l)))
    ff_ptr_pos1_din <= pad_ptr_pos0_in[1]
    ff_ptr_pos1_clk <= (~dqs_read)
    ff_ptr_pos1_rst_l <= (arst_l & (rst_l | (~testmode_l)))
    ff_data_neg0_in0_clk <= (~dqs_read)
    ff_data_neg1_in0_clk <= (~dqs_read)
    ff_data_neg2_in0_clk <= (~dqs_read)
    ff_data_neg3_in0_clk <= (~dqs_read)
    pad_ptr_pos0 <= cat(ff_ptr_pos1_q, ff_ptr_pos0_q)
  end
end
