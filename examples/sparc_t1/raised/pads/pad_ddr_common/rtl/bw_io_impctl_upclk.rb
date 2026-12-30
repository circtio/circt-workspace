# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_upclk.v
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

# design/sys/iop/pads/pad_ddr_common/rtl/bw_io_impctl_upclk.v:21 (fixed configuration)
class BwIoImpctlUpclk < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_upclk"
  end

  input :int_sclk
  input :l2clk
  input :synced_upd_imped
  output :updclk
  input :reset_l
  output :oe_out
  output :bypass
  output :avgcntr_rst
  output :so_l
  input :hard_reset_n
  input :si_l
  input :se
  output :global_reset_n

  wire :scan_data, width: 10
  wire :ucarry, width: 8
  wire :next_ucount, width: 8
  wire :ucount, width: 8
  wire :net183
  wire :net184
  wire :net106
  wire :net187
  wire :net72
  wire :net74
  wire :net190
  wire :net78
  wire :net193
  wire :net112
  wire :net80
  wire :net82
  wire :net88
  wire :net121
  wire :int_avgcntr_rst
  wire :net91
  wire :net94
  wire :net97
  wire :osflag_n
  wire :net164
  wire :net166
  wire :net168
  wire :scan_in
  wire :scan_out
  wire :net178
  wire :osflag
  wire :oneshot_trig
  wire :net181
  wire :I226_so
  wire :I218_7__z
  wire :I218_7__a
  wire :I218_7__b
  wire :I229_so
  wire :I229_sd
  wire :I217_4__q
  wire :I217_4__so
  wire :I217_4__d
  wire :I217_4__sd
  wire :I218_6__z
  wire :I218_6__a
  wire :I218_6__b
  wire :I217_3__q
  wire :I217_3__so
  wire :I217_3__d
  wire :I217_3__sd
  wire :I218_5__z
  wire :I218_5__a
  wire :I218_5__b
  wire :I253_b
  wire :I217_2__q
  wire :I217_2__so
  wire :I217_2__d
  wire :I217_2__sd
  wire :I218_4__z
  wire :I218_4__a
  wire :I218_4__b
  wire :I256_a
  wire :I256_b
  wire :I257_z
  wire :I260_a
  wire :I163_z
  wire :I164_a
  wire :I164_b
  wire :I262_a
  wire :I165_z
  wire :I217_1__q
  wire :I217_1__so
  wire :I217_1__d
  wire :I217_1__sd
  wire :I166_a
  wire :I218_3__z
  wire :I218_3__a
  wire :I218_3__b
  wire :I167_z
  wire :I175_z
  wire :I217_0__q
  wire :I217_0__so
  wire :I217_0__d
  wire :I217_0__sd
  wire :I218_2__z
  wire :I218_2__a
  wire :I218_2__b
  wire :I179_z
  wire :I180_a
  wire :I205_z
  wire :I218_1__z
  wire :I218_1__a
  wire :I218_1__b
  wire :I187_z
  wire :I217_7__q
  wire :I217_7__so
  wire :I217_7__d
  wire :I217_7__sd
  wire :I207_a
  wire :I207_b
  wire :I189_b
  wire :I189_c
  wire :I217_6__q
  wire :I217_6__so
  wire :I217_6__d
  wire :I217_6__sd
  wire :I218_0__z
  wire :I218_0__b
  wire :I196_b
  wire :I199_sd
  wire :I217_5__q
  wire :I217_5__so
  wire :I217_5__d
  wire :I217_5__sd

  instance :I226, BwU1Soffr4x
  port [:I226, :q] => :osflag_n
  port [:I226, :so] => :I226_so
  port :l2clk => [:I226, :ck]
  port :net187 => [:I226, :d]
  port :se => [:I226, :se]
  port :scan_in => [:I226, :sd]
  port :hard_reset_n => [:I226, :r_l]

  instance :I218_7_, BwU1Xor24x
  port [:I218_7_, :z] => :I218_7__z
  port :I218_7__a => [:I218_7_, :a]
  port :I218_7__b => [:I218_7_, :b]

  instance :I228, BwU1Inv5x
  port [:I228, :z] => :int_avgcntr_rst
  port :net72 => [:I228, :a]

  instance :I229, BwU1Soffr4x
  port [:I229, :q] => :avgcntr_rst
  port [:I229, :so] => :I229_so
  port :l2clk => [:I229, :ck]
  port :int_avgcntr_rst => [:I229, :d]
  port :se => [:I229, :se]
  port :I229_sd => [:I229, :sd]
  port :global_reset_n => [:I229, :r_l]

  instance :I234, BwU1Inv5x
  port [:I234, :z] => :scan_in
  port :si_l => [:I234, :a]

  instance :I217_4_, BwU1Soffr4x
  port [:I217_4_, :q] => :I217_4__q
  port [:I217_4_, :so] => :I217_4__so
  port :l2clk => [:I217_4_, :ck]
  port :I217_4__d => [:I217_4_, :d]
  port :se => [:I217_4_, :se]
  port :I217_4__sd => [:I217_4_, :sd]
  port :global_reset_n => [:I217_4_, :r_l]

  instance :I218_6_, BwU1Xor24x
  port [:I218_6_, :z] => :I218_6__z
  port :I218_6__a => [:I218_6_, :a]
  port :I218_6__b => [:I218_6_, :b]

  instance :I241, BwU1Nand27x
  port [:I241, :z] => :net106
  port :net121 => [:I241, :a]
  port :net164 => [:I241, :b]

  instance :I242, BwU1Nor24x
  port [:I242, :z] => :net121
  port :net168 => [:I242, :a]
  port :synced_upd_imped => [:I242, :b]

  instance :I217_3_, BwU1Soffr4x
  port [:I217_3_, :q] => :I217_3__q
  port [:I217_3_, :so] => :I217_3__so
  port :l2clk => [:I217_3_, :ck]
  port :I217_3__d => [:I217_3_, :d]
  port :se => [:I217_3_, :se]
  port :I217_3__sd => [:I217_3_, :sd]
  port :global_reset_n => [:I217_3_, :r_l]

  instance :I218_5_, BwU1Xor24x
  port [:I218_5_, :z] => :I218_5__z
  port :I218_5__a => [:I218_5_, :a]
  port :I218_5__b => [:I218_5_, :b]

  instance :I245, BwU1Nand22x
  port [:I245, :z] => :net94
  port :osflag => [:I245, :a]
  port :oneshot_trig => [:I245, :b]

  instance :I246, BwU1Inv4x
  port [:I246, :z] => :net168
  port :net94 => [:I246, :a]

  instance :I248, BwU1Nand22x
  port [:I248, :z] => :net91
  port :hard_reset_n => [:I248, :a]
  port :reset_l => [:I248, :b]

  instance :I249, BwU1Inv4x
  port [:I249, :z] => :net164
  port :net91 => [:I249, :a]

  instance :I252, BwU1Inv20x
  port [:I252, :z] => :global_reset_n
  port :net106 => [:I252, :a]

  instance :I253, BwU1Nand24x
  port [:I253, :z] => :net190
  port :int_sclk => [:I253, :a]
  port :I253_b => [:I253, :b]

  instance :I217_2_, BwU1Soffr4x
  port [:I217_2_, :q] => :I217_2__q
  port [:I217_2_, :so] => :I217_2__so
  port :l2clk => [:I217_2_, :ck]
  port :I217_2__d => [:I217_2_, :d]
  port :se => [:I217_2_, :se]
  port :I217_2__sd => [:I217_2_, :sd]
  port :global_reset_n => [:I217_2_, :r_l]

  instance :I218_4_, BwU1Xor24x
  port [:I218_4_, :z] => :I218_4__z
  port :I218_4__a => [:I218_4_, :a]
  port :I218_4__b => [:I218_4_, :b]

  instance :I255, BwU1Nor26x
  port [:I255, :z] => :oneshot_trig
  port :net181 => [:I255, :a]
  port :net193 => [:I255, :b]

  instance :I256, BwU1Nand24x
  port [:I256, :z] => :net181
  port :I256_a => [:I256, :a]
  port :I256_b => [:I256, :b]

  instance :I257, BwU1Nor22x
  port [:I257, :z] => :I257_z
  port :net97 => [:I257, :a]
  port :net112 => [:I257, :b]

  instance :I258, BwU1Nand27x
  port [:I258, :z] => :oe_out
  port :net97 => [:I258, :a]
  port :net178 => [:I258, :b]

  instance :I259, BwU1Inv5x
  port [:I259, :z] => :bypass
  port :osflag_n => [:I259, :a]

  instance :I260, BwU1Inv4x
  port [:I260, :z] => :net166
  port :I260_a => [:I260, :a]

  instance :I163, BwU1Inv4x
  port [:I163, :z] => :I163_z
  port :net190 => [:I163, :a]

  instance :I261, BwU1Inv2x
  port [:I261, :z] => :net74
  port :oneshot_trig => [:I261, :a]

  instance :I164, BwU1Nand24x
  port [:I164, :z] => :net193
  port :I164_a => [:I164, :a]
  port :I164_b => [:I164, :b]

  instance :I262, BwU1Inv2x
  port [:I262, :z] => :net72
  port :I262_a => [:I262, :a]

  instance :I165, BwU1Inv4x
  port [:I165, :z] => :I165_z
  port :net193 => [:I165, :a]

  instance :I217_1_, BwU1Soffr4x
  port [:I217_1_, :q] => :I217_1__q
  port [:I217_1_, :so] => :I217_1__so
  port :l2clk => [:I217_1_, :ck]
  port :I217_1__d => [:I217_1_, :d]
  port :se => [:I217_1_, :se]
  port :I217_1__sd => [:I217_1_, :sd]
  port :global_reset_n => [:I217_1_, :r_l]

  instance :I166, BwU1Inv2x
  port [:I166, :z] => :net82
  port :I166_a => [:I166, :a]

  instance :I218_3_, BwU1Xor24x
  port [:I218_3_, :z] => :I218_3__z
  port :I218_3__a => [:I218_3_, :a]
  port :I218_3__b => [:I218_3_, :b]

  instance :I167, BwU1Nor24x
  port [:I167, :z] => :I167_z
  port :net82 => [:I167, :a]
  port :net193 => [:I167, :b]

  instance :I175, BwU1Nor24x
  port [:I175, :z] => :I175_z
  port :net78 => [:I175, :a]
  port :net112 => [:I175, :b]

  instance :I217_0_, BwU1Soffr4x
  port [:I217_0_, :q] => :I217_0__q
  port [:I217_0_, :so] => :I217_0__so
  port :l2clk => [:I217_0_, :ck]
  port :I217_0__d => [:I217_0_, :d]
  port :se => [:I217_0_, :se]
  port :I217_0__sd => [:I217_0_, :sd]
  port :global_reset_n => [:I217_0_, :r_l]

  instance :I218_2_, BwU1Xor24x
  port [:I218_2_, :z] => :I218_2__z
  port :I218_2__a => [:I218_2_, :a]
  port :I218_2__b => [:I218_2_, :b]

  instance :I179, BwU1Inv5x
  port [:I179, :z] => :I179_z
  port :net112 => [:I179, :a]

  instance :I180, BwU1Inv2x
  port [:I180, :z] => :net78
  port :I180_a => [:I180, :a]

  instance :I205, BwU1Inv4x
  port [:I205, :z] => :I205_z
  port :net74 => [:I205, :a]

  instance :I218_1_, BwU1Xor24x
  port [:I218_1_, :z] => :I218_1__z
  port :I218_1__a => [:I218_1_, :a]
  port :I218_1__b => [:I218_1_, :b]

  instance :I187, BwU1Inv4x
  port [:I187, :z] => :I187_z
  port :net88 => [:I187, :a]

  instance :I217_7_, BwU1Soffr4x
  port [:I217_7_, :q] => :I217_7__q
  port [:I217_7_, :so] => :I217_7__so
  port :l2clk => [:I217_7_, :ck]
  port :I217_7__d => [:I217_7_, :d]
  port :se => [:I217_7_, :se]
  port :I217_7__sd => [:I217_7_, :sd]
  port :global_reset_n => [:I217_7_, :r_l]

  instance :I207, BwU1Nand25x
  port [:I207, :z] => :net97
  port :I207_a => [:I207, :a]
  port :I207_b => [:I207, :b]

  instance :I208, BwU1Inv4x
  port [:I208, :z] => :net178
  port :bypass => [:I208, :a]

  instance :I189, BwU1Nand34x
  port [:I189, :z] => :net112
  port :oneshot_trig => [:I189, :a]
  port :I189_b => [:I189, :b]
  port :I189_c => [:I189, :c]

  instance :I211, BwU1Nand24x
  port [:I211, :z] => :net184
  port :net166 => [:I211, :a]
  port :net183 => [:I211, :b]

  instance :I212, BwU1Nand22x
  port [:I212, :z] => :net183
  port :bypass => [:I212, :a]
  port :int_sclk => [:I212, :b]

  instance :I217_6_, BwU1Soffr4x
  port [:I217_6_, :q] => :I217_6__q
  port [:I217_6_, :so] => :I217_6__so
  port :l2clk => [:I217_6_, :ck]
  port :I217_6__d => [:I217_6_, :d]
  port :se => [:I217_6_, :se]
  port :I217_6__sd => [:I217_6_, :sd]
  port :global_reset_n => [:I217_6_, :r_l]

  instance :I218_0_, BwU1Xor24x
  port [:I218_0_, :z] => :I218_0__z
  port :int_sclk => [:I218_0_, :a]
  port :I218_0__b => [:I218_0_, :b]

  instance :I196, BwU1Nand22x
  port [:I196, :z] => :net88
  port :oneshot_trig => [:I196, :a]
  port :I196_b => [:I196, :b]

  instance :I198, BwU1Inv5x
  port [:I198, :z] => :so_l
  port :scan_out => [:I198, :a]

  instance :I199, BwU1Soffr4x
  port [:I199, :q] => :updclk
  port [:I199, :so] => :scan_out
  port :l2clk => [:I199, :ck]
  port :net184 => [:I199, :d]
  port :se => [:I199, :se]
  port :I199_sd => [:I199, :sd]
  port :global_reset_n => [:I199, :r_l]

  instance :I223, BwU1Nand24x
  port [:I223, :z] => :net187
  port :osflag => [:I223, :a]
  port :net80 => [:I223, :b]

  instance :I224, BwU1Inv2x
  port [:I224, :z] => :net80
  port :oneshot_trig => [:I224, :a]

  instance :I217_5_, BwU1Soffr4x
  port [:I217_5_, :q] => :I217_5__q
  port [:I217_5_, :so] => :I217_5__so
  port :l2clk => [:I217_5_, :ck]
  port :I217_5__d => [:I217_5_, :d]
  port :se => [:I217_5_, :se]
  port :I217_5__sd => [:I217_5_, :sd]
  port :global_reset_n => [:I217_5_, :r_l]

  instance :I225, BwU1Inv2x
  port [:I225, :z] => :osflag
  port :osflag_n => [:I225, :a]

  behavior do
    self.I218_7__a <= self.I175_z
    self.I218_7__b <= self.I217_7__q
    self.I229_sd <= self.I226_so
    self.I217_4__d <= self.I218_4__z
    self.I217_4__sd <= self.I217_5__so
    self.I218_6__a <= self.I179_z
    self.I218_6__b <= self.I217_6__q
    self.I217_3__d <= self.I218_3__z
    self.I217_3__sd <= self.I217_4__so
    self.I218_5__a <= self.I187_z
    self.I218_5__b <= self.I217_5__q
    self.I253_b <= self.I217_0__q
    self.I217_2__d <= self.I218_2__z
    self.I217_2__sd <= self.I217_3__so
    self.I218_4__a <= self.I205_z
    self.I218_4__b <= self.I217_4__q
    self.I256_a <= self.I217_2__q
    self.I256_b <= self.I217_3__q
    self.I260_a <= self.I257_z
    self.I164_a <= self.I163_z
    self.I164_b <= self.I217_1__q
    self.I262_a <= self.I179_z
    self.I217_1__d <= self.I218_1__z
    self.I217_1__sd <= self.I217_2__so
    self.I166_a <= self.I217_2__q
    self.I218_3__a <= self.I167_z
    self.I218_3__b <= self.I217_3__q
    self.I217_0__d <= self.I218_0__z
    self.I217_0__sd <= self.I217_1__so
    self.I218_2__a <= self.I165_z
    self.I218_2__b <= self.I217_2__q
    self.I180_a <= self.I217_6__q
    self.I218_1__a <= self.I163_z
    self.I218_1__b <= self.I217_1__q
    self.I217_7__d <= self.I218_7__z
    self.I217_7__sd <= self.I229_so
    self.I207_a <= self.I217_6__q
    self.I207_b <= self.I217_7__q
    self.I189_b <= self.I217_4__q
    self.I189_c <= self.I217_5__q
    self.I217_6__d <= self.I218_6__z
    self.I217_6__sd <= self.I217_7__so
    self.I218_0__b <= self.I217_0__q
    self.I196_b <= self.I217_4__q
    self.I199_sd <= self.I217_0__so
    self.I217_5__d <= self.I218_5__z
    self.I217_5__sd <= self.I217_6__so
    scan_data <= cat(
      self.I226_so, self.I229_so, self.I217_7__so, self.I217_6__so, self.I217_5__so, self.I217_4__so,
      self.I217_3__so, self.I217_2__so, self.I217_1__so, self.I217_0__so
    )
    next_ucount <= cat(
      self.I218_7__z, self.I218_6__z, self.I218_5__z, self.I218_4__z, self.I218_3__z, self.I218_2__z,
      self.I218_1__z, self.I218_0__z
    )
    ucount <= cat(
      self.I217_7__q, self.I217_6__q, self.I217_5__q, self.I217_4__q, self.I217_3__q, self.I217_2__q,
      self.I217_1__q, self.I217_0__q
    )
    ucarry <= cat(
      self.I257_z, self.I175_z, self.I179_z, self.I187_z, self.I205_z, self.I167_z, self.I165_z,
      self.I163_z
    )
  end
end
