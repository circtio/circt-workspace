# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_jid_to_yid_table.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_jid_to_yid_table.v:47 (fixed configuration)
class JbiJidToYidTable < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_jid_to_yid_table"
  end

  output :trans_yid0, width: 10
  output :trans_yid1, width: 10
  input :trans_jid0, width: 4
  input :trans_jid1, width: 4
  input :alloc
  input :alloc_jid, width: 4
  input :alloc_yid, width: 10
  input :clk
  input :rst_l

  wire :write_00
  wire :write_01
  wire :write_02
  wire :write_03
  wire :write_04
  wire :write_05
  wire :write_06
  wire :write_07
  wire :write_08
  wire :write_09
  wire :write_10
  wire :write_11
  wire :write_12
  wire :write_13
  wire :write_14
  wire :write_15
  wire :next_yid_table_00, width: 10
  wire :yid_table_00, width: 10
  wire :next_yid_table_01, width: 10
  wire :yid_table_01, width: 10
  wire :next_yid_table_02, width: 10
  wire :yid_table_02, width: 10
  wire :next_yid_table_03, width: 10
  wire :yid_table_03, width: 10
  wire :next_yid_table_04, width: 10
  wire :yid_table_04, width: 10
  wire :next_yid_table_05, width: 10
  wire :yid_table_05, width: 10
  wire :next_yid_table_06, width: 10
  wire :yid_table_06, width: 10
  wire :next_yid_table_07, width: 10
  wire :yid_table_07, width: 10
  wire :next_yid_table_08, width: 10
  wire :yid_table_08, width: 10
  wire :next_yid_table_09, width: 10
  wire :yid_table_09, width: 10
  wire :next_yid_table_10, width: 10
  wire :yid_table_10, width: 10
  wire :next_yid_table_11, width: 10
  wire :yid_table_11, width: 10
  wire :next_yid_table_12, width: 10
  wire :yid_table_12, width: 10
  wire :next_yid_table_13, width: 10
  wire :yid_table_13, width: 10
  wire :next_yid_table_14, width: 10
  wire :yid_table_14, width: 10
  wire :next_yid_table_15, width: 10
  wire :yid_table_15, width: 10

  instance :yid_table_00_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_00 => [:yid_table_00_reg, :din]
  port :rst_l => [:yid_table_00_reg, :rst_l]
  port :write_00 => [:yid_table_00_reg, :en]
  port :clk => [:yid_table_00_reg, :clk]
  port [:yid_table_00_reg, :q] => :yid_table_00

  instance :yid_table_01_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_01 => [:yid_table_01_reg, :din]
  port :rst_l => [:yid_table_01_reg, :rst_l]
  port :write_01 => [:yid_table_01_reg, :en]
  port :clk => [:yid_table_01_reg, :clk]
  port [:yid_table_01_reg, :q] => :yid_table_01

  instance :yid_table_02_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_02 => [:yid_table_02_reg, :din]
  port :rst_l => [:yid_table_02_reg, :rst_l]
  port :write_02 => [:yid_table_02_reg, :en]
  port :clk => [:yid_table_02_reg, :clk]
  port [:yid_table_02_reg, :q] => :yid_table_02

  instance :yid_table_03_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_03 => [:yid_table_03_reg, :din]
  port :rst_l => [:yid_table_03_reg, :rst_l]
  port :write_03 => [:yid_table_03_reg, :en]
  port :clk => [:yid_table_03_reg, :clk]
  port [:yid_table_03_reg, :q] => :yid_table_03

  instance :yid_table_04_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_04 => [:yid_table_04_reg, :din]
  port :rst_l => [:yid_table_04_reg, :rst_l]
  port :write_04 => [:yid_table_04_reg, :en]
  port :clk => [:yid_table_04_reg, :clk]
  port [:yid_table_04_reg, :q] => :yid_table_04

  instance :yid_table_05_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_05 => [:yid_table_05_reg, :din]
  port :rst_l => [:yid_table_05_reg, :rst_l]
  port :write_05 => [:yid_table_05_reg, :en]
  port :clk => [:yid_table_05_reg, :clk]
  port [:yid_table_05_reg, :q] => :yid_table_05

  instance :yid_table_06_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_06 => [:yid_table_06_reg, :din]
  port :rst_l => [:yid_table_06_reg, :rst_l]
  port :write_06 => [:yid_table_06_reg, :en]
  port :clk => [:yid_table_06_reg, :clk]
  port [:yid_table_06_reg, :q] => :yid_table_06

  instance :yid_table_07_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_07 => [:yid_table_07_reg, :din]
  port :rst_l => [:yid_table_07_reg, :rst_l]
  port :write_07 => [:yid_table_07_reg, :en]
  port :clk => [:yid_table_07_reg, :clk]
  port [:yid_table_07_reg, :q] => :yid_table_07

  instance :yid_table_08_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_08 => [:yid_table_08_reg, :din]
  port :rst_l => [:yid_table_08_reg, :rst_l]
  port :write_08 => [:yid_table_08_reg, :en]
  port :clk => [:yid_table_08_reg, :clk]
  port [:yid_table_08_reg, :q] => :yid_table_08

  instance :yid_table_09_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_09 => [:yid_table_09_reg, :din]
  port :rst_l => [:yid_table_09_reg, :rst_l]
  port :write_09 => [:yid_table_09_reg, :en]
  port :clk => [:yid_table_09_reg, :clk]
  port [:yid_table_09_reg, :q] => :yid_table_09

  instance :yid_table_10_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_10 => [:yid_table_10_reg, :din]
  port :rst_l => [:yid_table_10_reg, :rst_l]
  port :write_10 => [:yid_table_10_reg, :en]
  port :clk => [:yid_table_10_reg, :clk]
  port [:yid_table_10_reg, :q] => :yid_table_10

  instance :yid_table_11_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_11 => [:yid_table_11_reg, :din]
  port :rst_l => [:yid_table_11_reg, :rst_l]
  port :write_11 => [:yid_table_11_reg, :en]
  port :clk => [:yid_table_11_reg, :clk]
  port [:yid_table_11_reg, :q] => :yid_table_11

  instance :yid_table_12_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_12 => [:yid_table_12_reg, :din]
  port :rst_l => [:yid_table_12_reg, :rst_l]
  port :write_12 => [:yid_table_12_reg, :en]
  port :clk => [:yid_table_12_reg, :clk]
  port [:yid_table_12_reg, :q] => :yid_table_12

  instance :yid_table_13_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_13 => [:yid_table_13_reg, :din]
  port :rst_l => [:yid_table_13_reg, :rst_l]
  port :write_13 => [:yid_table_13_reg, :en]
  port :clk => [:yid_table_13_reg, :clk]
  port [:yid_table_13_reg, :q] => :yid_table_13

  instance :yid_table_14_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_14 => [:yid_table_14_reg, :din]
  port :rst_l => [:yid_table_14_reg, :rst_l]
  port :write_14 => [:yid_table_14_reg, :en]
  port :clk => [:yid_table_14_reg, :clk]
  port [:yid_table_14_reg, :q] => :yid_table_14

  instance :yid_table_15_reg, DffrleNs244, SIZE: 10
  port :next_yid_table_15 => [:yid_table_15_reg, :din]
  port :rst_l => [:yid_table_15_reg, :rst_l]
  port :write_15 => [:yid_table_15_reg, :en]
  port :clk => [:yid_table_15_reg, :clk]
  port [:yid_table_15_reg, :q] => :yid_table_15

  behavior do
    trans_yid0 <= case_expr(trans_jid0, {
      0 => yid_table_00,
      1 => yid_table_01,
      2 => yid_table_02,
      3 => yid_table_03,
      4 => yid_table_04,
      5 => yid_table_05,
      6 => yid_table_06,
      7 => yid_table_07,
      8 => yid_table_08,
      9 => yid_table_09,
      10 => yid_table_10,
      11 => yid_table_11,
      12 => yid_table_12,
      13 => yid_table_13,
      14 => yid_table_14
    }, default: yid_table_15, width: 10)
    trans_yid1 <= case_expr(trans_jid1, {
      0 => yid_table_00,
      1 => yid_table_01,
      2 => yid_table_02,
      3 => yid_table_03,
      4 => yid_table_04,
      5 => yid_table_05,
      6 => yid_table_06,
      7 => yid_table_07,
      8 => yid_table_08,
      9 => yid_table_09,
      10 => yid_table_10,
      11 => yid_table_11,
      12 => yid_table_12,
      13 => yid_table_13,
      14 => yid_table_14
    }, default: yid_table_15, width: 10)
    write_00 <= (alloc & (alloc_jid == lit(0, width: 4)))
    write_01 <= (alloc & (alloc_jid == lit(1, width: 4)))
    write_02 <= (alloc & (alloc_jid == lit(2, width: 4)))
    write_03 <= (alloc & (alloc_jid == lit(3, width: 4)))
    write_04 <= (alloc & (alloc_jid == lit(4, width: 4)))
    write_05 <= (alloc & (alloc_jid == lit(5, width: 4)))
    write_06 <= (alloc & (alloc_jid == lit(6, width: 4)))
    write_07 <= (alloc & (alloc_jid == lit(7, width: 4)))
    write_08 <= (alloc & (alloc_jid == lit(8, width: 4)))
    write_09 <= (alloc & (alloc_jid == lit(9, width: 4)))
    write_10 <= (alloc & (alloc_jid == lit(10, width: 4)))
    write_11 <= (alloc & (alloc_jid == lit(11, width: 4)))
    write_12 <= (alloc & (alloc_jid == lit(12, width: 4)))
    write_13 <= (alloc & (alloc_jid == lit(13, width: 4)))
    write_14 <= (alloc & (alloc_jid == lit(14, width: 4)))
    write_15 <= (alloc & (alloc_jid == lit(15, width: 4)))
    next_yid_table_00 <= alloc_yid
    next_yid_table_01 <= alloc_yid
    next_yid_table_02 <= alloc_yid
    next_yid_table_03 <= alloc_yid
    next_yid_table_04 <= alloc_yid
    next_yid_table_05 <= alloc_yid
    next_yid_table_06 <= alloc_yid
    next_yid_table_07 <= alloc_yid
    next_yid_table_08 <= alloc_yid
    next_yid_table_09 <= alloc_yid
    next_yid_table_10 <= alloc_yid
    next_yid_table_11 <= alloc_yid
    next_yid_table_12 <= alloc_yid
    next_yid_table_13 <= alloc_yid
    next_yid_table_14 <= alloc_yid
    next_yid_table_15 <= alloc_yid
  end
end
