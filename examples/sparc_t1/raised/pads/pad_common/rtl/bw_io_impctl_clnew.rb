# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_clnew.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_impctl_clnew.v:21 (fixed configuration)
class BwIoImpctlClnew < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_clnew"
  end

  input :ctu_io_sscan_update
  output :ctu_io_sscan_out
  input :clk
  input :si
  output :so
  input :ctu_global_snap
  input :ctu_io_sscan_se
  output :sz, width: 8
  input :tclk
  input :z, width: 8
  output :snap_enable
  input :se
  output :freeze
  input :hard_reset_n
  input :ctu_io_sscan_in

  wire :sz_out, width: 8
  wire :sz_in, width: 8
  wire :scan_data, width: 10
  wire :net0104, width: 8
  wire :net0106, width: 8
  wire :ssz, width: 7
  wire :net098, width: 8
  wire :net104
  wire :sfreeze
  wire :net0150
  wire :net0130
  wire :net0133
  wire :fsscan
  wire :net054
  wire :net0116
  wire :net0118
  wire :net0122
  wire :net0127
  wire :net079
  wire :I166_0__q
  wire :I166_0__so
  wire :I166_0__d
  wire :I166_0__sd
  wire :I222_3__z
  wire :I222_3__a
  wire :I202_2__z
  wire :I202_2__a
  wire :I203_4__z
  wire :I203_4__a
  wire :I203_4__b
  wire :I204_6__z
  wire :I204_6__b
  wire :I231_so
  wire :I231_sd
  wire :I214_6__q
  wire :I214_6__so
  wire :I214_6__d
  wire :I214_6__sd
  wire :I222_2__z
  wire :I222_2__a
  wire :I166_7__q
  wire :I166_7__so
  wire :I166_7__d
  wire :I166_7__sd
  wire :I202_1__z
  wire :I202_1__a
  wire :I203_3__z
  wire :I203_3__a
  wire :I203_3__b
  wire :I204_5__z
  wire :I204_5__b
  wire :I214_5__q
  wire :I214_5__so
  wire :I214_5__d
  wire :I214_5__sd
  wire :I148_sd
  wire :I222_1__z
  wire :I222_1__a
  wire :I166_6__q
  wire :I166_6__so
  wire :I166_6__d
  wire :I166_6__sd
  wire :I203_2__z
  wire :I203_2__a
  wire :I203_2__b
  wire :I202_0__z
  wire :I202_0__a
  wire :I204_4__z
  wire :I204_4__b
  wire :I214_4__q
  wire :I214_4__so
  wire :I214_4__d
  wire :I214_4__sd
  wire :I222_0__z
  wire :I222_0__a
  wire :I166_5__q
  wire :I166_5__so
  wire :I166_5__d
  wire :I166_5__sd
  wire :I203_1__z
  wire :I203_1__a
  wire :I203_1__b
  wire :I204_3__z
  wire :I204_3__b
  wire :I202_7__z
  wire :I202_7__a
  wire :I214_3__q
  wire :I214_3__so
  wire :I214_3__d
  wire :I214_3__sd
  wire :I166_4__q
  wire :I166_4__so
  wire :I166_4__d
  wire :I166_4__sd
  wire :I222_7__z
  wire :I222_7__a
  wire :I203_0__z
  wire :I203_0__a
  wire :I203_0__b
  wire :I204_2__z
  wire :I204_2__b
  wire :I202_6__z
  wire :I202_6__a
  wire :I214_2__q
  wire :I214_2__so
  wire :I214_2__d
  wire :I214_2__sd
  wire :I222_6__z
  wire :I222_6__a
  wire :I166_3__q
  wire :I166_3__so
  wire :I166_3__d
  wire :I166_3__sd
  wire :I204_1__z
  wire :I204_1__b
  wire :I202_5__z
  wire :I202_5__a
  wire :I203_7__z
  wire :I203_7__a
  wire :I203_7__b
  wire :I214_1__q
  wire :I214_1__so
  wire :I214_1__d
  wire :I214_1__sd
  wire :I166_2__q
  wire :I166_2__so
  wire :I166_2__d
  wire :I166_2__sd
  wire :I222_5__z
  wire :I222_5__a
  wire :I203_6__z
  wire :I203_6__a
  wire :I203_6__b
  wire :I204_0__z
  wire :I204_0__b
  wire :I202_4__z
  wire :I202_4__a
  wire :I214_0__q
  wire :I214_0__d
  wire :I214_0__sd
  wire :I166_1__q
  wire :I166_1__so
  wire :I166_1__d
  wire :I166_1__sd
  wire :I222_4__z
  wire :I222_4__a
  wire :I203_5__z
  wire :I203_5__a
  wire :I203_5__b
  wire :I202_3__z
  wire :I202_3__a
  wire :I204_7__z
  wire :I204_7__b
  wire :I223_so
  wire :I214_7__q
  wire :I214_7__so
  wire :I214_7__d

  instance :I166_0_, BwU1Soff4x
  port [:I166_0_, :q] => :I166_0__q
  port [:I166_0_, :so] => :I166_0__so
  port :clk => [:I166_0_, :ck]
  port :I166_0__d => [:I166_0_, :d]
  port :se => [:I166_0_, :se]
  port :I166_0__sd => [:I166_0_, :sd]

  instance :I222_3_, BwU1Buf10x
  port [:I222_3_, :z] => :I222_3__z
  port :I222_3__a => [:I222_3_, :a]

  instance :I202_2_, BwU1Nand22x
  port [:I202_2_, :z] => :I202_2__z
  port :I202_2__a => [:I202_2_, :a]
  port :net079 => [:I202_2_, :b]

  instance :I203_4_, BwU1Nand24x
  port [:I203_4_, :z] => :I203_4__z
  port :I203_4__a => [:I203_4_, :a]
  port :I203_4__b => [:I203_4_, :b]

  instance :I204_6_, BwU1Nand22x
  port [:I204_6_, :z] => :I204_6__z
  port :snap_enable => [:I204_6_, :a]
  port :I204_6__b => [:I204_6_, :b]

  instance :I231, BwU1Soffr4x
  port [:I231, :q] => :freeze
  port [:I231, :so] => :I231_so
  port :clk => [:I231, :ck]
  port :net0130 => [:I231, :d]
  port :se => [:I231, :se]
  port :I231_sd => [:I231, :sd]
  port :hard_reset_n => [:I231, :r_l]

  instance :I233, BwU1Nand24x
  port [:I233, :z] => :net0127
  port :freeze => [:I233, :a]
  port :net0118 => [:I233, :b]

  instance :I234, BwU1Nand24x
  port [:I234, :z] => :net0130
  port :net0127 => [:I234, :a]
  port :net0133 => [:I234, :b]

  instance :I214_6_, BwU1Soff4x
  port [:I214_6_, :q] => :I214_6__q
  port [:I214_6_, :so] => :I214_6__so
  port :tclk => [:I214_6_, :ck]
  port :I214_6__d => [:I214_6_, :d]
  port :ctu_io_sscan_se => [:I214_6_, :se]
  port :I214_6__sd => [:I214_6_, :sd]

  instance :I235, BwU1Nand24x
  port [:I235, :z] => :net0133
  port :net0150 => [:I235, :a]
  port :ctu_io_sscan_update => [:I235, :b]

  instance :I236, BwU1Inv4x
  port [:I236, :z] => :net0118
  port :ctu_io_sscan_update => [:I236, :a]

  instance :I222_2_, BwU1Buf10x
  port [:I222_2_, :z] => :I222_2__z
  port :I222_2__a => [:I222_2_, :a]

  instance :I166_7_, BwU1Soff4x
  port [:I166_7_, :q] => :I166_7__q
  port [:I166_7_, :so] => :I166_7__so
  port :clk => [:I166_7_, :ck]
  port :I166_7__d => [:I166_7_, :d]
  port :se => [:I166_7_, :se]
  port :I166_7__sd => [:I166_7_, :sd]

  instance :I202_1_, BwU1Nand22x
  port [:I202_1_, :z] => :I202_1__z
  port :I202_1__a => [:I202_1_, :a]
  port :net079 => [:I202_1_, :b]

  instance :I203_3_, BwU1Nand24x
  port [:I203_3_, :z] => :I203_3__z
  port :I203_3__a => [:I203_3_, :a]
  port :I203_3__b => [:I203_3_, :b]

  instance :I204_5_, BwU1Nand22x
  port [:I204_5_, :z] => :I204_5__z
  port :snap_enable => [:I204_5_, :a]
  port :I204_5__b => [:I204_5_, :b]

  instance :I214_5_, BwU1Soff4x
  port [:I214_5_, :q] => :I214_5__q
  port [:I214_5_, :so] => :I214_5__so
  port :tclk => [:I214_5_, :ck]
  port :I214_5__d => [:I214_5_, :d]
  port :ctu_io_sscan_se => [:I214_5_, :se]
  port :I214_5__sd => [:I214_5_, :sd]

  instance :I148, BwU1Soffr4x
  port [:I148, :q] => :sfreeze
  port [:I148, :so] => :so
  port :clk => [:I148, :ck]
  port :net104 => [:I148, :d]
  port :se => [:I148, :se]
  port :I148_sd => [:I148, :sd]
  port :hard_reset_n => [:I148, :r_l]

  instance :I222_1_, BwU1Buf10x
  port [:I222_1_, :z] => :I222_1__z
  port :I222_1__a => [:I222_1_, :a]

  instance :I166_6_, BwU1Soff4x
  port [:I166_6_, :q] => :I166_6__q
  port [:I166_6_, :so] => :I166_6__so
  port :clk => [:I166_6_, :ck]
  port :I166_6__d => [:I166_6_, :d]
  port :se => [:I166_6_, :se]
  port :I166_6__sd => [:I166_6_, :sd]

  instance :I203_2_, BwU1Nand24x
  port [:I203_2_, :z] => :I203_2__z
  port :I203_2__a => [:I203_2_, :a]
  port :I203_2__b => [:I203_2_, :b]

  instance :I202_0_, BwU1Nand22x
  port [:I202_0_, :z] => :I202_0__z
  port :I202_0__a => [:I202_0_, :a]
  port :net079 => [:I202_0_, :b]

  instance :I204_4_, BwU1Nand22x
  port [:I204_4_, :z] => :I204_4__z
  port :snap_enable => [:I204_4_, :a]
  port :I204_4__b => [:I204_4_, :b]

  instance :I214_4_, BwU1Soff4x
  port [:I214_4_, :q] => :I214_4__q
  port [:I214_4_, :so] => :I214_4__so
  port :tclk => [:I214_4_, :ck]
  port :I214_4__d => [:I214_4_, :d]
  port :ctu_io_sscan_se => [:I214_4_, :se]
  port :I214_4__sd => [:I214_4_, :sd]

  instance :I222_0_, BwU1Buf10x
  port [:I222_0_, :z] => :I222_0__z
  port :I222_0__a => [:I222_0_, :a]

  instance :I166_5_, BwU1Soff4x
  port [:I166_5_, :q] => :I166_5__q
  port [:I166_5_, :so] => :I166_5__so
  port :clk => [:I166_5_, :ck]
  port :I166_5__d => [:I166_5_, :d]
  port :se => [:I166_5_, :se]
  port :I166_5__sd => [:I166_5_, :sd]

  instance :I203_1_, BwU1Nand24x
  port [:I203_1_, :z] => :I203_1__z
  port :I203_1__a => [:I203_1_, :a]
  port :I203_1__b => [:I203_1_, :b]

  instance :I204_3_, BwU1Nand22x
  port [:I204_3_, :z] => :I204_3__z
  port :snap_enable => [:I204_3_, :a]
  port :I204_3__b => [:I204_3_, :b]

  instance :I202_7_, BwU1Nand22x
  port [:I202_7_, :z] => :I202_7__z
  port :I202_7__a => [:I202_7_, :a]
  port :net079 => [:I202_7_, :b]

  instance :I214_3_, BwU1Soff4x
  port [:I214_3_, :q] => :I214_3__q
  port [:I214_3_, :so] => :I214_3__so
  port :tclk => [:I214_3_, :ck]
  port :I214_3__d => [:I214_3_, :d]
  port :ctu_io_sscan_se => [:I214_3_, :se]
  port :I214_3__sd => [:I214_3_, :sd]

  instance :I166_4_, BwU1Soff4x
  port [:I166_4_, :q] => :I166_4__q
  port [:I166_4_, :so] => :I166_4__so
  port :clk => [:I166_4_, :ck]
  port :I166_4__d => [:I166_4_, :d]
  port :se => [:I166_4_, :se]
  port :I166_4__sd => [:I166_4_, :sd]

  instance :I222_7_, BwU1Buf10x
  port [:I222_7_, :z] => :I222_7__z
  port :I222_7__a => [:I222_7_, :a]

  instance :I203_0_, BwU1Nand24x
  port [:I203_0_, :z] => :I203_0__z
  port :I203_0__a => [:I203_0_, :a]
  port :I203_0__b => [:I203_0_, :b]

  instance :I204_2_, BwU1Nand22x
  port [:I204_2_, :z] => :I204_2__z
  port :snap_enable => [:I204_2_, :a]
  port :I204_2__b => [:I204_2_, :b]

  instance :I202_6_, BwU1Nand22x
  port [:I202_6_, :z] => :I202_6__z
  port :I202_6__a => [:I202_6_, :a]
  port :net079 => [:I202_6_, :b]

  instance :I214_2_, BwU1Soff4x
  port [:I214_2_, :q] => :I214_2__q
  port [:I214_2_, :so] => :I214_2__so
  port :tclk => [:I214_2_, :ck]
  port :I214_2__d => [:I214_2_, :d]
  port :ctu_io_sscan_se => [:I214_2_, :se]
  port :I214_2__sd => [:I214_2_, :sd]

  instance :I222_6_, BwU1Buf10x
  port [:I222_6_, :z] => :I222_6__z
  port :I222_6__a => [:I222_6_, :a]

  instance :I166_3_, BwU1Soff4x
  port [:I166_3_, :q] => :I166_3__q
  port [:I166_3_, :so] => :I166_3__so
  port :clk => [:I166_3_, :ck]
  port :I166_3__d => [:I166_3_, :d]
  port :se => [:I166_3_, :se]
  port :I166_3__sd => [:I166_3_, :sd]

  instance :I204_1_, BwU1Nand22x
  port [:I204_1_, :z] => :I204_1__z
  port :snap_enable => [:I204_1_, :a]
  port :I204_1__b => [:I204_1_, :b]

  instance :I202_5_, BwU1Nand22x
  port [:I202_5_, :z] => :I202_5__z
  port :I202_5__a => [:I202_5_, :a]
  port :net079 => [:I202_5_, :b]

  instance :I203_7_, BwU1Nand24x
  port [:I203_7_, :z] => :I203_7__z
  port :I203_7__a => [:I203_7_, :a]
  port :I203_7__b => [:I203_7_, :b]

  instance :I201, BwU1Inv4x
  port [:I201, :z] => :net079
  port :snap_enable => [:I201, :a]

  instance :I214_1_, BwU1Soff4x
  port [:I214_1_, :q] => :I214_1__q
  port [:I214_1_, :so] => :I214_1__so
  port :tclk => [:I214_1_, :ck]
  port :I214_1__d => [:I214_1_, :d]
  port :ctu_io_sscan_se => [:I214_1_, :se]
  port :I214_1__sd => [:I214_1_, :sd]

  instance :I166_2_, BwU1Soff4x
  port [:I166_2_, :q] => :I166_2__q
  port [:I166_2_, :so] => :I166_2__so
  port :clk => [:I166_2_, :ck]
  port :I166_2__d => [:I166_2_, :d]
  port :se => [:I166_2_, :se]
  port :I166_2__sd => [:I166_2_, :sd]

  instance :I222_5_, BwU1Buf10x
  port [:I222_5_, :z] => :I222_5__z
  port :I222_5__a => [:I222_5_, :a]

  instance :I203_6_, BwU1Nand24x
  port [:I203_6_, :z] => :I203_6__z
  port :I203_6__a => [:I203_6_, :a]
  port :I203_6__b => [:I203_6_, :b]

  instance :I204_0_, BwU1Nand22x
  port [:I204_0_, :z] => :I204_0__z
  port :snap_enable => [:I204_0_, :a]
  port :I204_0__b => [:I204_0_, :b]

  instance :I202_4_, BwU1Nand22x
  port [:I202_4_, :z] => :I202_4__z
  port :I202_4__a => [:I202_4_, :a]
  port :net079 => [:I202_4_, :b]

  instance :I195, BwU1Inv4x
  port [:I195, :z] => :net054
  port :snap_enable => [:I195, :a]

  instance :I214_0_, BwU1Soff4x
  port [:I214_0_, :q] => :I214_0__q
  port [:I214_0_, :so] => :ctu_io_sscan_out
  port :tclk => [:I214_0_, :ck]
  port :I214_0__d => [:I214_0_, :d]
  port :ctu_io_sscan_se => [:I214_0_, :se]
  port :I214_0__sd => [:I214_0_, :sd]

  instance :I196, BwU1Nand22x
  port [:I196, :z] => :net0122
  port :snap_enable => [:I196, :a]
  port :freeze => [:I196, :b]

  instance :I197, BwU1Nand24x
  port [:I197, :z] => :net104
  port :net0116 => [:I197, :a]
  port :net0122 => [:I197, :b]

  instance :I198, BwU1Nand22x
  port [:I198, :z] => :net0116
  port :sfreeze => [:I198, :a]
  port :net054 => [:I198, :b]

  instance :I166_1_, BwU1Soff4x
  port [:I166_1_, :q] => :I166_1__q
  port [:I166_1_, :so] => :I166_1__so
  port :clk => [:I166_1_, :ck]
  port :I166_1__d => [:I166_1_, :d]
  port :se => [:I166_1_, :se]
  port :I166_1__sd => [:I166_1_, :sd]

  instance :I218, BwU1Soff4x
  port [:I218, :q] => :net0150
  port [:I218, :so] => :fsscan
  port :tclk => [:I218, :ck]
  port :sfreeze => [:I218, :d]
  port :ctu_io_sscan_se => [:I218, :se]
  port :ctu_io_sscan_in => [:I218, :sd]

  instance :I222_4_, BwU1Buf10x
  port [:I222_4_, :z] => :I222_4__z
  port :I222_4__a => [:I222_4_, :a]

  instance :I203_5_, BwU1Nand24x
  port [:I203_5_, :z] => :I203_5__z
  port :I203_5__a => [:I203_5_, :a]
  port :I203_5__b => [:I203_5_, :b]

  instance :I202_3_, BwU1Nand22x
  port [:I202_3_, :z] => :I202_3__z
  port :I202_3__a => [:I202_3_, :a]
  port :net079 => [:I202_3_, :b]

  instance :I204_7_, BwU1Nand22x
  port [:I204_7_, :z] => :I204_7__z
  port :snap_enable => [:I204_7_, :a]
  port :I204_7__b => [:I204_7_, :b]

  instance :I223, BwU1Soff4x
  port [:I223, :q] => :snap_enable
  port [:I223, :so] => :I223_so
  port :clk => [:I223, :ck]
  port :ctu_global_snap => [:I223, :d]
  port :se => [:I223, :se]
  port :si => [:I223, :sd]

  instance :I214_7_, BwU1Soff4x
  port [:I214_7_, :q] => :I214_7__q
  port [:I214_7_, :so] => :I214_7__so
  port :tclk => [:I214_7_, :ck]
  port :I214_7__d => [:I214_7_, :d]
  port :ctu_io_sscan_se => [:I214_7_, :se]
  port :fsscan => [:I214_7_, :sd]

  behavior do
    self.I166_0__d <= self.I203_0__z
    self.I166_0__sd <= self.I166_1__so
    self.I222_3__a <= self.I214_3__q
    self.I202_2__a <= self.I166_2__q
    self.I203_4__a <= self.I202_4__z
    self.I203_4__b <= self.I204_4__z
    self.I204_6__b <= z[6]
    self.I231_sd <= self.I166_0__so
    self.I214_6__d <= self.I166_6__q
    self.I214_6__sd <= self.I214_7__so
    self.I222_2__a <= self.I214_2__q
    self.I166_7__d <= self.I203_7__z
    self.I166_7__sd <= self.I223_so
    self.I202_1__a <= self.I166_1__q
    self.I203_3__a <= self.I202_3__z
    self.I203_3__b <= self.I204_3__z
    self.I204_5__b <= z[5]
    self.I214_5__d <= self.I166_5__q
    self.I214_5__sd <= self.I214_6__so
    self.I148_sd <= self.I231_so
    self.I222_1__a <= self.I214_1__q
    self.I166_6__d <= self.I203_6__z
    self.I166_6__sd <= self.I166_7__so
    self.I203_2__a <= self.I202_2__z
    self.I203_2__b <= self.I204_2__z
    self.I202_0__a <= self.I166_0__q
    self.I204_4__b <= z[4]
    self.I214_4__d <= self.I166_4__q
    self.I214_4__sd <= self.I214_5__so
    self.I222_0__a <= self.I214_0__q
    self.I166_5__d <= self.I203_5__z
    self.I166_5__sd <= self.I166_6__so
    self.I203_1__a <= self.I202_1__z
    self.I203_1__b <= self.I204_1__z
    self.I204_3__b <= z[3]
    self.I202_7__a <= self.I166_7__q
    self.I214_3__d <= self.I166_3__q
    self.I214_3__sd <= self.I214_4__so
    self.I166_4__d <= self.I203_4__z
    self.I166_4__sd <= self.I166_5__so
    self.I222_7__a <= self.I214_7__q
    self.I203_0__a <= self.I202_0__z
    self.I203_0__b <= self.I204_0__z
    self.I204_2__b <= z[2]
    self.I202_6__a <= self.I166_6__q
    self.I214_2__d <= self.I166_2__q
    self.I214_2__sd <= self.I214_3__so
    self.I222_6__a <= self.I214_6__q
    self.I166_3__d <= self.I203_3__z
    self.I166_3__sd <= self.I166_4__so
    self.I204_1__b <= z[1]
    self.I202_5__a <= self.I166_5__q
    self.I203_7__a <= self.I202_7__z
    self.I203_7__b <= self.I204_7__z
    self.I214_1__d <= self.I166_1__q
    self.I214_1__sd <= self.I214_2__so
    self.I166_2__d <= self.I203_2__z
    self.I166_2__sd <= self.I166_3__so
    self.I222_5__a <= self.I214_5__q
    self.I203_6__a <= self.I202_6__z
    self.I203_6__b <= self.I204_6__z
    self.I204_0__b <= z[0]
    self.I202_4__a <= self.I166_4__q
    self.I214_0__d <= self.I166_0__q
    self.I214_0__sd <= self.I214_1__so
    self.I166_1__d <= self.I203_1__z
    self.I166_1__sd <= self.I166_2__so
    self.I222_4__a <= self.I214_4__q
    self.I203_5__a <= self.I202_5__z
    self.I203_5__b <= self.I204_5__z
    self.I202_3__a <= self.I166_3__q
    self.I204_7__b <= z[7]
    self.I214_7__d <= self.I166_7__q
    sz_in <= cat(
      self.I166_7__q, self.I166_6__q, self.I166_5__q, self.I166_4__q, self.I166_3__q, self.I166_2__q,
      self.I166_1__q, self.I166_0__q
    )
    scan_data <= cat(
      self.I223_so, self.I166_7__so, self.I166_6__so, self.I166_5__so, self.I166_4__so,
      self.I166_3__so, self.I166_2__so, self.I166_1__so, self.I166_0__so, self.I231_so
    )
    sz <= cat(
      self.I222_7__z, self.I222_6__z, self.I222_5__z, self.I222_4__z, self.I222_3__z, self.I222_2__z,
      self.I222_1__z, self.I222_0__z
    )
    net0104 <= cat(
      self.I202_0__z, self.I202_1__z, self.I202_2__z, self.I202_3__z, self.I202_4__z, self.I202_5__z,
      self.I202_6__z, self.I202_7__z
    )
    net0106 <= cat(
      self.I203_0__z, self.I203_1__z, self.I203_2__z, self.I203_3__z, self.I203_4__z, self.I203_5__z,
      self.I203_6__z, self.I203_7__z
    )
    net098 <= cat(
      self.I204_0__z, self.I204_1__z, self.I204_2__z, self.I204_3__z, self.I204_4__z, self.I204_5__z,
      self.I204_6__z, self.I204_7__z
    )
    sz_out <= cat(
      self.I214_7__q, self.I214_6__q, self.I214_5__q, self.I214_4__q, self.I214_3__q, self.I214_2__q,
      self.I214_1__q, self.I214_0__q
    )
    ssz <= cat(
      self.I214_7__so, self.I214_6__so, self.I214_5__so, self.I214_4__so, self.I214_3__so,
      self.I214_2__so, self.I214_1__so
    )
  end
end
