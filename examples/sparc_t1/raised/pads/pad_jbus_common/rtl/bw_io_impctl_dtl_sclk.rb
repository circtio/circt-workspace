# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_dtl_sclk.v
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

# design/sys/iop/pads/pad_jbus_common/rtl/bw_io_impctl_dtl_sclk.v:21 (fixed configuration)
class BwIoImpctlDtlSclk < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_dtl_sclk"
  end

  input :l2clk
  output :int_sclk
  output :sclk
  output :ssclk_n
  input :se
  input :si_l
  input :global_reset_n

  wire :scarry, width: 3
  wire :scount, width: 4
  wire :next_scount, width: 4
  wire :net113
  wire :net050
  wire :scan_data_1
  wire :scan_data_2
  wire :scan_data_3
  wire :scan_data_4
  wire :scan_in
  wire :scan_out
  wire :net65
  wire :I128_q
  wire :I128_d
  wire :I159_z
  wire :I159_a
  wire :I159_b
  wire :I160_z
  wire :I160_a
  wire :I160_b
  wire :I161_z
  wire :I161_a
  wire :I162_z
  wire :I162_a
  wire :I162_b
  wire :I163_z
  wire :I163_a
  wire :I164_a
  wire :I164_b
  wire :I166_a
  wire :I167_z
  wire :I171_d
  wire :I21_q
  wire :I21_d
  wire :I180_z
  wire :I125_q
  wire :I125_d
  wire :I127_q
  wire :I127_d

  instance :I128, BwU1Soffr4x
  port [:I128, :q] => :I128_q
  port [:I128, :so] => :scan_data_3
  port :l2clk => [:I128, :ck]
  port :I128_d => [:I128, :d]
  port :se => [:I128, :se]
  port :scan_data_2 => [:I128, :sd]
  port :global_reset_n => [:I128, :r_l]

  instance :I156, BwU1Inv4x
  port [:I156, :z] => :scan_in
  port :si_l => [:I156, :a]

  instance :I159, BwU1Xor24x
  port [:I159, :z] => :I159_z
  port :I159_a => [:I159, :a]
  port :I159_b => [:I159, :b]

  instance :I160, BwU1Xor24x
  port [:I160, :z] => :I160_z
  port :I160_a => [:I160, :a]
  port :I160_b => [:I160, :b]

  instance :I161, BwU1Inv2x
  port [:I161, :z] => :I161_z
  port :I161_a => [:I161, :a]

  instance :I162, BwU1Xor24x
  port [:I162, :z] => :I162_z
  port :I162_a => [:I162, :a]
  port :I162_b => [:I162, :b]

  instance :I163, BwU1Inv4x
  port [:I163, :z] => :I163_z
  port :I163_a => [:I163, :a]

  instance :I164, BwU1Nand24x
  port [:I164, :z] => :net113
  port :I164_a => [:I164, :a]
  port :I164_b => [:I164, :b]

  instance :I165, BwU1Inv8x
  port [:I165, :z] => :int_sclk
  port :net113 => [:I165, :a]

  instance :I166, BwU1Inv4x
  port [:I166, :z] => :net65
  port :I166_a => [:I166, :a]

  instance :I167, BwU1Nor22x
  port [:I167, :z] => :I167_z
  port :net65 => [:I167, :a]
  port :net113 => [:I167, :b]

  instance :I171, BwU1Soffr4x
  port [:I171, :q] => :sclk
  port [:I171, :so] => :scan_out
  port :l2clk => [:I171, :ck]
  port :I171_d => [:I171, :d]
  port :se => [:I171, :se]
  port :scan_data_4 => [:I171, :sd]
  port :global_reset_n => [:I171, :r_l]

  instance :I21, BwU1Soffr4x
  port [:I21, :q] => :I21_q
  port [:I21, :so] => :scan_data_1
  port :l2clk => [:I21, :ck]
  port :I21_d => [:I21, :d]
  port :se => [:I21, :se]
  port :scan_in => [:I21, :sd]
  port :global_reset_n => [:I21, :r_l]

  instance :I173, BwU1Inv5x
  port [:I173, :z] => :ssclk_n
  port :scan_out => [:I173, :a]

  instance :I179, BwU1Inv2x
  port [:I179, :z] => :net050
  port :int_sclk => [:I179, :a]

  instance :I180, BwU1Inv5x
  port [:I180, :z] => :I180_z
  port :net050 => [:I180, :a]

  instance :I125, BwU1Soffr4x
  port [:I125, :q] => :I125_q
  port [:I125, :so] => :scan_data_2
  port :l2clk => [:I125, :ck]
  port :I125_d => [:I125, :d]
  port :se => [:I125, :se]
  port :scan_data_1 => [:I125, :sd]
  port :global_reset_n => [:I125, :r_l]

  instance :I127, BwU1Soffr4x
  port [:I127, :q] => :I127_q
  port [:I127, :so] => :scan_data_4
  port :l2clk => [:I127, :ck]
  port :I127_d => [:I127, :d]
  port :se => [:I127, :se]
  port :scan_data_3 => [:I127, :sd]
  port :global_reset_n => [:I127, :r_l]

  behavior do
    self.I128_d <= self.I160_z
    self.I159_a <= self.I125_q
    self.I159_b <= self.I163_z
    self.I160_a <= self.I128_q
    self.I160_b <= self.I180_z
    self.I161_a <= self.I21_q
    self.I162_a <= self.I127_q
    self.I162_b <= self.I167_z
    self.I163_a <= self.I161_z
    self.I164_a <= self.I21_q
    self.I164_b <= self.I125_q
    self.I166_a <= self.I128_q
    self.I171_d <= self.I180_z
    self.I21_d <= self.I161_z
    self.I125_d <= self.I159_z
    self.I127_d <= self.I162_z
    scount <= cat(self.I127_q, self.I128_q, self.I125_q, self.I21_q)
    next_scount <= cat(self.I162_z, self.I160_z, self.I159_z, self.I161_z)
    scarry <= cat(self.I167_z, self.I180_z, self.I163_z)
  end
end
