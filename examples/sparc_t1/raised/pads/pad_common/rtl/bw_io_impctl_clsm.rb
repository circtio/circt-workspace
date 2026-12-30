# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_impctl_clsm.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_impctl_clsm.v:22 (fixed configuration)
class BwIoImpctlClsm < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_impctl_clsm"
  end

  input :clk
  output :deltabit
  input :sz, width: 8
  output :to_csr, width: 8
  output :z_post, width: 8
  input :we_csr
  input :from_csr, width: 8
  output :d, width: 8
  input :synced_upd_imped
  input :updclk
  input :hard_reset_n
  input :adv_sgn
  input :si_l
  input :config_pmos
  input :se
  input :freeze
  output :so_l
  input :above
  input :bypass
  input :global_reset_n

  wire :vss
  wire :net0228, width: 8
  wire :net0225, width: 8
  wire :net0237, width: 8
  wire :mz, width: 8
  wire :scan_data, width: 8
  wire :net0201, width: 8
  wire :net0247, width: 8
  wire :net0207, width: 8
  wire :precnt, width: 8
  wire :net0209, width: 8
  wire :net0189, width: 8
  wire :net0186, width: 8
  wire :net0246, width: 8
  wire :net0204, width: 8
  wire :net0146, width: 8
  wire :net0212, width: 8
  wire :net0192, width: 8
  wire :net0198, width: 8
  wire :z, width: 8
  wire :net0213, width: 8
  wire :zbuf, width: 8
  wire :net0221, width: 8
  wire :net0222, width: 8
  wire :net0174
  wire :net087
  wire :net088
  wire :net186
  wire :net189
  wire :chose_z
  wire :down_cond
  wire :net192
  wire :net195
  wire :chose_z_n
  wire :net0154
  wire :net0156
  wire :net94
  wire :net97
  wire :cofgp_n
  wire :net0130
  wire :net0134
  wire :net0234
  wire :updclkbuf
  wire :net0140
  wire :net0141
  wire :net0240
  wire :net0243
  wire :net0145
  wire :net164
  wire :net166
  wire :net0216
  wire :scan_in
  wire :net0417
  wire :chzn
  wire :net170
  wire :net0122
  wire :net172
  wire :net174
  wire :net0323
  wire :net0128
  wire :scan_out
  wire :up_cond
  wire :I223_5__z
  wire :I223_5__a
  wire :I223_5__b
  wire :I166_0__q
  wire :I166_0__d0
  wire :I166_0__d1
  wire :I166_0__sd
  wire :I265_2__z
  wire :I265_2__a
  wire :I225_1__z
  wire :I225_1__b
  wire :I264_0__z
  wire :I264_0__b
  wire :I224_7__z
  wire :I224_7__a
  wire :I229_1__z
  wire :I229_1__b
  wire :I266_4__z
  wire :I266_4__a
  wire :I266_4__b
  wire :I269_2__z
  wire :I269_2__a
  wire :I228_7__z
  wire :I228_7__a
  wire :I235_1__z
  wire :I235_1__a
  wire :I235_1__b
  wire :I230_7__z
  wire :I230_7__a
  wire :I230_7__b
  wire :I233_5__z
  wire :I233_5__b
  wire :I239_1__z
  wire :I239_1__a
  wire :I239_1__b
  wire :I237_5__z
  wire :I234_7__z
  wire :I234_7__a
  wire :I238_7__z
  wire :I241_1__z
  wire :I241_1__b
  wire :I243_5__z
  wire :I243_5__a
  wire :I243_5__b
  wire :I242_3__z
  wire :I242_3__a
  wire :I246_3__z
  wire :I246_3__a
  wire :I246_3__b
  wire :I247_5__z
  wire :I247_5__a
  wire :I248_7__z
  wire :I248_7__b
  wire :I215_0__z
  wire :I215_0__a
  wire :I214_6__z
  wire :I214_6__a
  wire :I223_4__z
  wire :I223_4__a
  wire :I223_4__b
  wire :I265_1__z
  wire :I265_1__a
  wire :I224_6__z
  wire :I224_6__a
  wire :I225_0__z
  wire :I225_0__b
  wire :I166_7__q
  wire :I166_7__so
  wire :I166_7__d0
  wire :I166_7__d1
  wire :I166_7__sd
  wire :I228_6__z
  wire :I228_6__a
  wire :I229_0__z
  wire :I266_3__z
  wire :I266_3__a
  wire :I266_3__b
  wire :I264_7__z
  wire :I264_7__b
  wire :I269_1__z
  wire :I269_1__a
  wire :I230_6__z
  wire :I230_6__a
  wire :I230_6__b
  wire :I235_0__z
  wire :I235_0__a
  wire :I235_0__b
  wire :I234_6__z
  wire :I234_6__a
  wire :I233_4__z
  wire :I233_4__b
  wire :I239_0__z
  wire :I239_0__a
  wire :I239_0__b
  wire :I238_6__z
  wire :I237_4__z
  wire :I241_0__z
  wire :I241_0__b
  wire :I242_2__z
  wire :I242_2__a
  wire :I243_4__z
  wire :I243_4__a
  wire :I243_4__b
  wire :I246_2__z
  wire :I246_2__a
  wire :I246_2__b
  wire :I248_6__z
  wire :I248_6__b
  wire :I247_4__z
  wire :I247_4__a
  wire :I214_5__z
  wire :I214_5__a
  wire :I215_7__z
  wire :I215_7__a
  wire :I223_3__z
  wire :I223_3__a
  wire :I223_3__b
  wire :I166_6__q
  wire :I166_6__so
  wire :I166_6__d0
  wire :I166_6__d1
  wire :I166_6__sd
  wire :I265_0__z
  wire :I265_0__a
  wire :I224_5__z
  wire :I224_5__a
  wire :I266_2__z
  wire :I266_2__a
  wire :I266_2__b
  wire :I264_6__z
  wire :I264_6__b
  wire :I228_5__z
  wire :I228_5__a
  wire :I225_7__z
  wire :I225_7__b
  wire :I269_0__z
  wire :I269_0__a
  wire :I229_7__z
  wire :I229_7__b
  wire :I230_5__z
  wire :I230_5__a
  wire :I230_5__b
  wire :I234_5__z
  wire :I234_5__a
  wire :I233_3__z
  wire :I233_3__b
  wire :I235_7__z
  wire :I235_7__a
  wire :I235_7__b
  wire :I238_5__z
  wire :I237_3__z
  wire :I239_7__z
  wire :I239_7__a
  wire :I239_7__b
  wire :I242_1__z
  wire :I242_1__a
  wire :I243_3__z
  wire :I243_3__a
  wire :I243_3__b
  wire :I246_1__z
  wire :I246_1__a
  wire :I246_1__b
  wire :I241_7__z
  wire :I248_5__z
  wire :I248_5__b
  wire :I247_3__z
  wire :I247_3__a
  wire :I215_6__z
  wire :I215_6__a
  wire :I214_4__z
  wire :I214_4__a
  wire :I223_2__z
  wire :I223_2__a
  wire :I223_2__b
  wire :I166_5__q
  wire :I166_5__so
  wire :I166_5__d0
  wire :I166_5__d1
  wire :I166_5__sd
  wire :I224_4__z
  wire :I224_4__a
  wire :I225_6__z
  wire :I225_6__b
  wire :I266_1__z
  wire :I266_1__a
  wire :I266_1__b
  wire :I264_5__z
  wire :I264_5__b
  wire :I228_4__z
  wire :I228_4__a
  wire :I265_7__z
  wire :I265_7__a
  wire :I229_6__z
  wire :I229_6__b
  wire :I269_7__z
  wire :I269_7__a
  wire :I230_4__z
  wire :I230_4__a
  wire :I230_4__b
  wire :I233_2__z
  wire :I233_2__b
  wire :I235_6__z
  wire :I235_6__a
  wire :I235_6__b
  wire :I237_2__z
  wire :I234_4__z
  wire :I234_4__a
  wire :I239_6__z
  wire :I239_6__a
  wire :I239_6__b
  wire :I238_4__z
  wire :I243_2__z
  wire :I243_2__a
  wire :I243_2__b
  wire :I241_6__z
  wire :I241_6__b
  wire :I242_0__z
  wire :I242_0__a
  wire :I246_0__z
  wire :I246_0__a
  wire :I246_0__b
  wire :I247_2__z
  wire :I247_2__a
  wire :I248_4__z
  wire :I248_4__b
  wire :I215_5__z
  wire :I215_5__a
  wire :I214_3__z
  wire :I214_3__a
  wire :I223_1__z
  wire :I223_1__a
  wire :I223_1__b
  wire :I166_4__q
  wire :I166_4__so
  wire :I166_4__d0
  wire :I166_4__d1
  wire :I166_4__sd
  wire :I265_6__z
  wire :I265_6__a
  wire :I224_3__z
  wire :I224_3__a
  wire :I225_5__z
  wire :I225_5__b
  wire :I266_0__z
  wire :I266_0__a
  wire :I266_0__b
  wire :I264_4__z
  wire :I264_4__b
  wire :I228_3__z
  wire :I228_3__a
  wire :I229_5__z
  wire :I229_5__b
  wire :I269_6__z
  wire :I269_6__a
  wire :I230_3__z
  wire :I230_3__a
  wire :I230_3__b
  wire :I233_1__z
  wire :I233_1__b
  wire :I235_5__z
  wire :I235_5__a
  wire :I235_5__b
  wire :I237_1__z
  wire :I234_3__z
  wire :I234_3__a
  wire :I239_5__z
  wire :I239_5__a
  wire :I239_5__b
  wire :I238_3__z
  wire :I243_1__z
  wire :I243_1__a
  wire :I243_1__b
  wire :I171_so
  wire :I241_5__z
  wire :I241_5__b
  wire :I242_7__z
  wire :I242_7__a
  wire :I247_1__z
  wire :I247_1__a
  wire :I246_7__z
  wire :I246_7__a
  wire :I246_7__b
  wire :I248_3__z
  wire :I248_3__b
  wire :I214_2__z
  wire :I214_2__a
  wire :I215_4__z
  wire :I215_4__a
  wire :I223_0__z
  wire :I223_0__a
  wire :I223_0__b
  wire :I224_2__z
  wire :I224_2__a
  wire :I166_3__q
  wire :I166_3__so
  wire :I166_3__d0
  wire :I166_3__d1
  wire :I166_3__sd
  wire :I228_2__z
  wire :I228_2__a
  wire :I265_5__z
  wire :I265_5__a
  wire :I225_4__z
  wire :I225_4__b
  wire :I264_3__z
  wire :I264_3__b
  wire :I229_4__z
  wire :I229_4__b
  wire :I266_7__z
  wire :I266_7__a
  wire :I266_7__b
  wire :I269_5__z
  wire :I269_5__a
  wire :I230_2__z
  wire :I230_2__a
  wire :I230_2__b
  wire :I234_2__z
  wire :I234_2__a
  wire :I233_0__z
  wire :I233_0__b
  wire :I235_4__z
  wire :I235_4__a
  wire :I235_4__b
  wire :I238_2__z
  wire :I237_0__z
  wire :I239_4__z
  wire :I239_4__a
  wire :I239_4__b
  wire :I243_0__z
  wire :I243_0__a
  wire :I243_0__b
  wire :I241_4__z
  wire :I241_4__b
  wire :I242_6__z
  wire :I242_6__a
  wire :I246_6__z
  wire :I246_6__a
  wire :I246_6__b
  wire :I248_2__z
  wire :I248_2__b
  wire :I247_0__z
  wire :I247_0__a
  wire :I214_1__z
  wire :I214_1__a
  wire :I215_3__z
  wire :I215_3__a
  wire :I166_2__q
  wire :I166_2__so
  wire :I166_2__d0
  wire :I166_2__d1
  wire :I166_2__sd
  wire :I224_1__z
  wire :I224_1__a
  wire :I264_2__z
  wire :I264_2__b
  wire :I223_7__z
  wire :I223_7__a
  wire :I223_7__b
  wire :I228_1__z
  wire :I228_1__a
  wire :I265_4__z
  wire :I265_4__a
  wire :I225_3__z
  wire :I225_3__b
  wire :I266_6__z
  wire :I266_6__a
  wire :I266_6__b
  wire :I229_3__z
  wire :I229_3__b
  wire :I269_4__z
  wire :I269_4__a
  wire :I230_1__z
  wire :I230_1__a
  wire :I230_1__b
  wire :I234_1__z
  wire :I234_1__a
  wire :I235_3__z
  wire :I235_3__a
  wire :I235_3__b
  wire :I238_1__z
  wire :I233_7__z
  wire :I239_3__z
  wire :I239_3__a
  wire :I239_3__b
  wire :I237_7__z
  wire :I241_3__z
  wire :I241_3__b
  wire :I242_5__z
  wire :I242_5__a
  wire :I243_7__z
  wire :I243_7__a
  wire :I243_7__b
  wire :I246_5__z
  wire :I246_5__a
  wire :I246_5__b
  wire :I248_1__z
  wire :I248_1__b
  wire :I247_7__z
  wire :I247_7__a
  wire :I215_2__z
  wire :I215_2__a
  wire :I214_0__z
  wire :I214_0__a
  wire :I223_6__z
  wire :I223_6__a
  wire :I223_6__b
  wire :I166_1__q
  wire :I166_1__so
  wire :I166_1__d0
  wire :I166_1__d1
  wire :I166_1__sd
  wire :I224_0__z
  wire :I224_0__a
  wire :I225_2__z
  wire :I225_2__b
  wire :I264_1__z
  wire :I264_1__b
  wire :I228_0__z
  wire :I228_0__a
  wire :I265_3__z
  wire :I265_3__a
  wire :I229_2__z
  wire :I229_2__b
  wire :I266_5__z
  wire :I266_5__a
  wire :I266_5__b
  wire :I269_3__z
  wire :I269_3__a
  wire :I230_0__z
  wire :I230_0__a
  wire :I230_0__b
  wire :I235_2__z
  wire :I235_2__a
  wire :I235_2__b
  wire :I234_0__z
  wire :I234_0__a
  wire :I233_6__z
  wire :I233_6__b
  wire :I239_2__z
  wire :I239_2__a
  wire :I239_2__b
  wire :I238_0__z
  wire :I237_6__z
  wire :I241_2__z
  wire :I241_2__b
  wire :I243_6__z
  wire :I243_6__a
  wire :I243_6__b
  wire :I242_4__z
  wire :I242_4__a
  wire :I246_4__z
  wire :I246_4__a
  wire :I246_4__b
  wire :I248_0__z
  wire :I248_0__b
  wire :I247_6__z
  wire :I247_6__a
  wire :I215_1__z
  wire :I215_1__a
  wire :I214_7__z
  wire :I214_7__a

  instance :I128, BwU1Inv2x
  port [:I128, :z] => :net164
  port :global_reset_n => [:I128, :a]

  instance :I223_5_, BwU1Nand24x
  port [:I223_5_, :z] => :I223_5__z
  port :I223_5__a => [:I223_5_, :a]
  port :I223_5__b => [:I223_5_, :b]

  instance :I166_0_, BwU1Soffm24x
  port [:I166_0_, :q] => :I166_0__q
  port [:I166_0_, :so] => :scan_out
  port :clk => [:I166_0_, :ck]
  port :I166_0__d0 => [:I166_0_, :d0]
  port :I166_0__d1 => [:I166_0_, :d1]
  port :hard_reset_n => [:I166_0_, :s]
  port :se => [:I166_0_, :se]
  port :I166_0__sd => [:I166_0_, :sd]

  instance :I265_2_, BwU1Nand22x
  port [:I265_2_, :z] => :I265_2__z
  port :I265_2__a => [:I265_2_, :a]
  port :net0145 => [:I265_2_, :b]

  instance :I225_1_, BwU1Nand22x
  port [:I225_1_, :z] => :I225_1__z
  port :synced_upd_imped => [:I225_1_, :a]
  port :I225_1__b => [:I225_1_, :b]

  instance :I264_0_, BwU1Nand22x
  port [:I264_0_, :z] => :I264_0__z
  port :freeze => [:I264_0_, :a]
  port :I264_0__b => [:I264_0_, :b]

  instance :I224_7_, BwU1Nand22x
  port [:I224_7_, :z] => :I224_7__z
  port :I224_7__a => [:I224_7_, :a]
  port :net0174 => [:I224_7_, :b]

  instance :I229_1_, BwU1Nand22x
  port [:I229_1_, :z] => :I229_1__z
  port :net0128 => [:I229_1_, :a]
  port :I229_1__b => [:I229_1_, :b]

  instance :I266_4_, BwU1Nand22x
  port [:I266_4_, :z] => :I266_4__z
  port :I266_4__a => [:I266_4_, :a]
  port :I266_4__b => [:I266_4_, :b]

  instance :I269_2_, BwU1Inv5x
  port [:I269_2_, :z] => :I269_2__z
  port :I269_2__a => [:I269_2_, :a]

  instance :I228_7_, BwU1Nand22x
  port [:I228_7_, :z] => :I228_7__z
  port :I228_7__a => [:I228_7_, :a]
  port :net087 => [:I228_7_, :b]

  instance :I235_1_, BwU1Nand24x
  port [:I235_1_, :z] => :I235_1__z
  port :I235_1__a => [:I235_1_, :a]
  port :I235_1__b => [:I235_1_, :b]

  instance :I230_7_, BwU1Nand22x
  port [:I230_7_, :z] => :I230_7__z
  port :I230_7__a => [:I230_7_, :a]
  port :I230_7__b => [:I230_7_, :b]

  instance :I233_5_, BwU1Nand22x
  port [:I233_5_, :z] => :I233_5__z
  port :net0141 => [:I233_5_, :a]
  port :I233_5__b => [:I233_5_, :b]

  instance :I239_1_, BwU1Nand24x
  port [:I239_1_, :z] => :I239_1__z
  port :I239_1__a => [:I239_1_, :a]
  port :I239_1__b => [:I239_1_, :b]

  instance :I237_5_, BwU1Nand22x
  port [:I237_5_, :z] => :I237_5__z
  port :net0134 => [:I237_5_, :a]
  port :vss => [:I237_5_, :b]

  instance :I234_7_, BwU1Nand22x
  port [:I234_7_, :z] => :I234_7__z
  port :I234_7__a => [:I234_7_, :a]
  port :net088 => [:I234_7_, :b]

  instance :I238_7_, BwU1Nand22x
  port [:I238_7_, :z] => :I238_7__z
  port :vss => [:I238_7_, :a]
  port :config_pmos => [:I238_7_, :b]

  instance :I241_1_, BwU1Nand22x
  port [:I241_1_, :z] => :I241_1__z
  port :net0154 => [:I241_1_, :a]
  port :I241_1__b => [:I241_1_, :b]

  instance :I131, BwU1Nor22x
  port [:I131, :z] => :net97
  port :net170 => [:I131, :a]
  port :freeze => [:I131, :b]

  instance :I243_5_, BwU1Nand24x
  port [:I243_5_, :z] => :I243_5__z
  port :I243_5__a => [:I243_5_, :a]
  port :I243_5__b => [:I243_5_, :b]

  instance :I132, BwU1Inv4x
  port [:I132, :z] => :net174
  port :net189 => [:I132, :a]

  instance :I242_3_, BwU1Nand22x
  port [:I242_3_, :z] => :I242_3__z
  port :I242_3__a => [:I242_3_, :a]
  port :chose_z => [:I242_3_, :b]

  instance :I246_3_, BwU1Nand24x
  port [:I246_3_, :z] => :I246_3__z
  port :I246_3__a => [:I246_3_, :a]
  port :I246_3__b => [:I246_3_, :b]

  instance :I133, BwU1Nand22x
  port [:I133, :z] => :net189
  port :net94 => [:I133, :a]
  port :net97 => [:I133, :b]

  instance :I247_5_, BwU1Nand22x
  port [:I247_5_, :z] => :I247_5__z
  port :I247_5__a => [:I247_5_, :a]
  port :we_csr => [:I247_5_, :b]

  instance :I231, BwU1Nand34x
  port [:I231, :z] => :net087
  port :updclkbuf => [:I231, :a]
  port :chose_z => [:I231, :b]
  port :up_cond => [:I231, :c]

  instance :I134, BwU1Nand24x
  port [:I134, :z] => :net186
  port :updclkbuf => [:I134, :a]
  port :net0417 => [:I134, :b]

  instance :I248_7_, BwU1Nand22x
  port [:I248_7_, :z] => :I248_7__z
  port :net0130 => [:I248_7_, :a]
  port :I248_7__b => [:I248_7_, :b]

  instance :I232, BwU1Inv5x
  port [:I232, :z] => :net0128
  port :net087 => [:I232, :a]

  instance :I135, BwU1Inv2x
  port [:I135, :z] => :net170
  port :net186 => [:I135, :a]

  instance :I215_0_, BwU1Inv4x
  port [:I215_0_, :z] => :I215_0__z
  port :I215_0__a => [:I215_0_, :a]

  instance :I214_6_, BwU1Inv8x
  port [:I214_6_, :z] => :I214_6__z
  port :I214_6__a => [:I214_6_, :a]

  instance :I137, BwU1Inv2x
  port [:I137, :z] => :net172
  port :above => [:I137, :a]

  instance :I236, BwU1Inv4x
  port [:I236, :z] => :net0134
  port :config_pmos => [:I236, :a]

  instance :I138, BwU1Inv2x
  port [:I138, :z] => :net166
  port :adv_sgn => [:I138, :a]

  instance :I223_4_, BwU1Nand24x
  port [:I223_4_, :z] => :I223_4__z
  port :I223_4__a => [:I223_4_, :a]
  port :I223_4__b => [:I223_4_, :b]

  instance :I265_1_, BwU1Nand22x
  port [:I265_1_, :z] => :I265_1__z
  port :I265_1__a => [:I265_1_, :a]
  port :net0145 => [:I265_1_, :b]

  instance :I224_6_, BwU1Nand22x
  port [:I224_6_, :z] => :I224_6__z
  port :I224_6__a => [:I224_6_, :a]
  port :net0174 => [:I224_6_, :b]

  instance :I225_0_, BwU1Nand22x
  port [:I225_0_, :z] => :I225_0__z
  port :synced_upd_imped => [:I225_0_, :a]
  port :I225_0__b => [:I225_0_, :b]

  instance :I166_7_, BwU1Soffm24x
  port [:I166_7_, :q] => :I166_7__q
  port [:I166_7_, :so] => :I166_7__so
  port :clk => [:I166_7_, :ck]
  port :I166_7__d0 => [:I166_7_, :d0]
  port :I166_7__d1 => [:I166_7_, :d1]
  port :hard_reset_n => [:I166_7_, :s]
  port :se => [:I166_7_, :se]
  port :I166_7__sd => [:I166_7_, :sd]

  instance :I228_6_, BwU1Nand22x
  port [:I228_6_, :z] => :I228_6__z
  port :I228_6__a => [:I228_6_, :a]
  port :net087 => [:I228_6_, :b]

  instance :I229_0_, BwU1Nand22x
  port [:I229_0_, :z] => :I229_0__z
  port :net0128 => [:I229_0_, :a]
  port :cofgp_n => [:I229_0_, :b]

  instance :I266_3_, BwU1Nand22x
  port [:I266_3_, :z] => :I266_3__z
  port :I266_3__a => [:I266_3_, :a]
  port :I266_3__b => [:I266_3_, :b]

  instance :I264_7_, BwU1Nand22x
  port [:I264_7_, :z] => :I264_7__z
  port :freeze => [:I264_7_, :a]
  port :I264_7__b => [:I264_7_, :b]

  instance :I269_1_, BwU1Inv5x
  port [:I269_1_, :z] => :I269_1__z
  port :I269_1__a => [:I269_1_, :a]

  instance :I230_6_, BwU1Nand22x
  port [:I230_6_, :z] => :I230_6__z
  port :I230_6__a => [:I230_6_, :a]
  port :I230_6__b => [:I230_6_, :b]

  instance :I235_0_, BwU1Nand24x
  port [:I235_0_, :z] => :I235_0__z
  port :I235_0__a => [:I235_0_, :a]
  port :I235_0__b => [:I235_0_, :b]

  instance :I234_6_, BwU1Nand22x
  port [:I234_6_, :z] => :I234_6__z
  port :I234_6__a => [:I234_6_, :a]
  port :net088 => [:I234_6_, :b]

  instance :I233_4_, BwU1Nand22x
  port [:I233_4_, :z] => :I233_4__z
  port :net0141 => [:I233_4_, :a]
  port :I233_4__b => [:I233_4_, :b]

  instance :I239_0_, BwU1Nand24x
  port [:I239_0_, :z] => :I239_0__z
  port :I239_0__a => [:I239_0_, :a]
  port :I239_0__b => [:I239_0_, :b]

  instance :I238_6_, BwU1Nand22x
  port [:I238_6_, :z] => :I238_6__z
  port :vss => [:I238_6_, :a]
  port :config_pmos => [:I238_6_, :b]

  instance :I237_4_, BwU1Nand22x
  port [:I237_4_, :z] => :I237_4__z
  port :net0134 => [:I237_4_, :a]
  port :vss => [:I237_4_, :b]

  instance :I141, BwU1Nand22x
  port [:I141, :z] => :net192
  port :updclkbuf => [:I141, :a]
  port :net0323 => [:I141, :b]

  instance :I241_0_, BwU1Nand22x
  port [:I241_0_, :z] => :I241_0__z
  port :net0154 => [:I241_0_, :a]
  port :I241_0__b => [:I241_0_, :b]

  instance :I242_2_, BwU1Nand22x
  port [:I242_2_, :z] => :I242_2__z
  port :I242_2__a => [:I242_2_, :a]
  port :chose_z => [:I242_2_, :b]

  instance :I243_4_, BwU1Nand24x
  port [:I243_4_, :z] => :I243_4__z
  port :I243_4__a => [:I243_4_, :a]
  port :I243_4__b => [:I243_4_, :b]

  instance :I142, BwU1Nand24x
  port [:I142, :z] => :net195
  port :net192 => [:I142, :a]
  port :chose_z => [:I142, :b]

  instance :I246_2_, BwU1Nand24x
  port [:I246_2_, :z] => :I246_2__z
  port :I246_2__a => [:I246_2_, :a]
  port :I246_2__b => [:I246_2_, :b]

  instance :I240, BwU1Inv8x
  port [:I240, :z] => :net0154
  port :chose_z => [:I240, :a]

  instance :I248_6_, BwU1Nand22x
  port [:I248_6_, :z] => :I248_6__z
  port :net0130 => [:I248_6_, :a]
  port :I248_6__b => [:I248_6_, :b]

  instance :I247_4_, BwU1Nand22x
  port [:I247_4_, :z] => :I247_4__z
  port :I247_4__a => [:I247_4_, :a]
  port :we_csr => [:I247_4_, :b]

  instance :I214_5_, BwU1Inv8x
  port [:I214_5_, :z] => :I214_5__z
  port :I214_5__a => [:I214_5_, :a]

  instance :I215_7_, BwU1Inv4x
  port [:I215_7_, :z] => :I215_7__z
  port :I215_7__a => [:I215_7_, :a]

  instance :I245, BwU1Inv8x
  port [:I245, :z] => :net0130
  port :we_csr => [:I245, :a]

  instance :I223_3_, BwU1Nand24x
  port [:I223_3_, :z] => :I223_3__z
  port :I223_3__a => [:I223_3_, :a]
  port :I223_3__b => [:I223_3_, :b]

  instance :I166_6_, BwU1Soffm24x
  port [:I166_6_, :q] => :I166_6__q
  port [:I166_6_, :so] => :I166_6__so
  port :clk => [:I166_6_, :ck]
  port :I166_6__d0 => [:I166_6_, :d0]
  port :I166_6__d1 => [:I166_6_, :d1]
  port :hard_reset_n => [:I166_6_, :s]
  port :se => [:I166_6_, :se]
  port :I166_6__sd => [:I166_6_, :sd]

  instance :I265_0_, BwU1Nand22x
  port [:I265_0_, :z] => :I265_0__z
  port :I265_0__a => [:I265_0_, :a]
  port :net0145 => [:I265_0_, :b]

  instance :I224_5_, BwU1Nand22x
  port [:I224_5_, :z] => :I224_5__z
  port :I224_5__a => [:I224_5_, :a]
  port :net0174 => [:I224_5_, :b]

  instance :I266_2_, BwU1Nand22x
  port [:I266_2_, :z] => :I266_2__z
  port :I266_2__a => [:I266_2_, :a]
  port :I266_2__b => [:I266_2_, :b]

  instance :I264_6_, BwU1Nand22x
  port [:I264_6_, :z] => :I264_6__z
  port :freeze => [:I264_6_, :a]
  port :I264_6__b => [:I264_6_, :b]

  instance :I228_5_, BwU1Nand22x
  port [:I228_5_, :z] => :I228_5__z
  port :I228_5__a => [:I228_5_, :a]
  port :net087 => [:I228_5_, :b]

  instance :I225_7_, BwU1Nand22x
  port [:I225_7_, :z] => :I225_7__z
  port :synced_upd_imped => [:I225_7_, :a]
  port :I225_7__b => [:I225_7_, :b]

  instance :I269_0_, BwU1Inv5x
  port [:I269_0_, :z] => :I269_0__z
  port :I269_0__a => [:I269_0_, :a]

  instance :I229_7_, BwU1Nand22x
  port [:I229_7_, :z] => :I229_7__z
  port :net0128 => [:I229_7_, :a]
  port :I229_7__b => [:I229_7_, :b]

  instance :I230_5_, BwU1Nand22x
  port [:I230_5_, :z] => :I230_5__z
  port :I230_5__a => [:I230_5_, :a]
  port :I230_5__b => [:I230_5_, :b]

  instance :I234_5_, BwU1Nand22x
  port [:I234_5_, :z] => :I234_5__z
  port :I234_5__a => [:I234_5_, :a]
  port :net088 => [:I234_5_, :b]

  instance :I233_3_, BwU1Nand22x
  port [:I233_3_, :z] => :I233_3__z
  port :net0141 => [:I233_3_, :a]
  port :I233_3__b => [:I233_3_, :b]

  instance :I235_7_, BwU1Nand24x
  port [:I235_7_, :z] => :I235_7__z
  port :I235_7__a => [:I235_7_, :a]
  port :I235_7__b => [:I235_7_, :b]

  instance :I238_5_, BwU1Nand22x
  port [:I238_5_, :z] => :I238_5__z
  port :vss => [:I238_5_, :a]
  port :config_pmos => [:I238_5_, :b]

  instance :I237_3_, BwU1Nand22x
  port [:I237_3_, :z] => :I237_3__z
  port :net0134 => [:I237_3_, :a]
  port :vss => [:I237_3_, :b]

  instance :I239_7_, BwU1Nand24x
  port [:I239_7_, :z] => :I239_7__z
  port :I239_7__a => [:I239_7_, :a]
  port :I239_7__b => [:I239_7_, :b]

  instance :I242_1_, BwU1Nand22x
  port [:I242_1_, :z] => :I242_1__z
  port :I242_1__a => [:I242_1_, :a]
  port :chose_z => [:I242_1_, :b]

  instance :I243_3_, BwU1Nand24x
  port [:I243_3_, :z] => :I243_3__z
  port :I243_3__a => [:I243_3_, :a]
  port :I243_3__b => [:I243_3_, :b]

  instance :I246_1_, BwU1Nand24x
  port [:I246_1_, :z] => :I246_1__z
  port :I246_1__a => [:I246_1_, :a]
  port :I246_1__b => [:I246_1_, :b]

  instance :I241_7_, BwU1Nand22x
  port [:I241_7_, :z] => :I241_7__z
  port :net0154 => [:I241_7_, :a]
  port :config_pmos => [:I241_7_, :b]

  instance :I248_5_, BwU1Nand22x
  port [:I248_5_, :z] => :I248_5__z
  port :net0130 => [:I248_5_, :a]
  port :I248_5__b => [:I248_5_, :b]

  instance :I247_3_, BwU1Nand22x
  port [:I247_3_, :z] => :I247_3__z
  port :I247_3__a => [:I247_3_, :a]
  port :we_csr => [:I247_3_, :b]

  instance :I252, BwU1Nand22x
  port [:I252, :z] => :net0234
  port :adv_sgn => [:I252, :a]
  port :net0156 => [:I252, :b]

  instance :I253, BwU1Nand22x
  port [:I253, :z] => :net0216
  port :bypass => [:I253, :a]
  port :net172 => [:I253, :b]

  instance :I215_6_, BwU1Inv4x
  port [:I215_6_, :z] => :I215_6__z
  port :I215_6__a => [:I215_6_, :a]

  instance :I254, BwU1Inv2x
  port [:I254, :z] => :net0156
  port :bypass => [:I254, :a]

  instance :I214_4_, BwU1Inv8x
  port [:I214_4_, :z] => :I214_4__z
  port :I214_4__a => [:I214_4_, :a]

  instance :I255, BwU1Nand22x
  port [:I255, :z] => :net0240
  port :net166 => [:I255, :a]
  port :net0122 => [:I255, :b]

  instance :I256, BwU1Nand22x
  port [:I256, :z] => :net0243
  port :bypass => [:I256, :a]
  port :above => [:I256, :b]

  instance :I223_2_, BwU1Nand24x
  port [:I223_2_, :z] => :I223_2__z
  port :I223_2__a => [:I223_2_, :a]
  port :I223_2__b => [:I223_2_, :b]

  instance :I257, BwU1Inv2x
  port [:I257, :z] => :net0122
  port :bypass => [:I257, :a]

  instance :I166_5_, BwU1Soffm24x
  port [:I166_5_, :q] => :I166_5__q
  port [:I166_5_, :so] => :I166_5__so
  port :clk => [:I166_5_, :ck]
  port :I166_5__d0 => [:I166_5_, :d0]
  port :I166_5__d1 => [:I166_5_, :d1]
  port :hard_reset_n => [:I166_5_, :s]
  port :se => [:I166_5_, :se]
  port :I166_5__sd => [:I166_5_, :sd]

  instance :I224_4_, BwU1Nand22x
  port [:I224_4_, :z] => :I224_4__z
  port :I224_4__a => [:I224_4_, :a]
  port :net0174 => [:I224_4_, :b]

  instance :I225_6_, BwU1Nand22x
  port [:I225_6_, :z] => :I225_6__z
  port :synced_upd_imped => [:I225_6_, :a]
  port :I225_6__b => [:I225_6_, :b]

  instance :I266_1_, BwU1Nand22x
  port [:I266_1_, :z] => :I266_1__z
  port :I266_1__a => [:I266_1_, :a]
  port :I266_1__b => [:I266_1_, :b]

  instance :I264_5_, BwU1Nand22x
  port [:I264_5_, :z] => :I264_5__z
  port :freeze => [:I264_5_, :a]
  port :I264_5__b => [:I264_5_, :b]

  instance :I258, BwU1Nand25x
  port [:I258, :z] => :up_cond
  port :net0240 => [:I258, :a]
  port :net0243 => [:I258, :b]

  instance :I259, BwU1Inv4x
  port [:I259, :z] => :net0323
  port :up_cond => [:I259, :a]

  instance :I228_4_, BwU1Nand22x
  port [:I228_4_, :z] => :I228_4__z
  port :I228_4__a => [:I228_4_, :a]
  port :net087 => [:I228_4_, :b]

  instance :I265_7_, BwU1Nand22x
  port [:I265_7_, :z] => :I265_7__z
  port :I265_7__a => [:I265_7_, :a]
  port :net0145 => [:I265_7_, :b]

  instance :I229_6_, BwU1Nand22x
  port [:I229_6_, :z] => :I229_6__z
  port :net0128 => [:I229_6_, :a]
  port :I229_6__b => [:I229_6_, :b]

  instance :I269_7_, BwU1Inv5x
  port [:I269_7_, :z] => :I269_7__z
  port :I269_7__a => [:I269_7_, :a]

  instance :I230_4_, BwU1Nand22x
  port [:I230_4_, :z] => :I230_4__z
  port :I230_4__a => [:I230_4_, :a]
  port :I230_4__b => [:I230_4_, :b]

  instance :I233_2_, BwU1Nand22x
  port [:I233_2_, :z] => :I233_2__z
  port :net0141 => [:I233_2_, :a]
  port :I233_2__b => [:I233_2_, :b]

  instance :I235_6_, BwU1Nand24x
  port [:I235_6_, :z] => :I235_6__z
  port :I235_6__a => [:I235_6_, :a]
  port :I235_6__b => [:I235_6_, :b]

  instance :I237_2_, BwU1Nand22x
  port [:I237_2_, :z] => :I237_2__z
  port :net0134 => [:I237_2_, :a]
  port :vss => [:I237_2_, :b]

  instance :I234_4_, BwU1Nand22x
  port [:I234_4_, :z] => :I234_4__z
  port :I234_4__a => [:I234_4_, :a]
  port :net088 => [:I234_4_, :b]

  instance :I239_6_, BwU1Nand24x
  port [:I239_6_, :z] => :I239_6__z
  port :I239_6__a => [:I239_6_, :a]
  port :I239_6__b => [:I239_6_, :b]

  instance :I238_4_, BwU1Nand22x
  port [:I238_4_, :z] => :I238_4__z
  port :vss => [:I238_4_, :a]
  port :config_pmos => [:I238_4_, :b]

  instance :I243_2_, BwU1Nand24x
  port [:I243_2_, :z] => :I243_2__z
  port :I243_2__a => [:I243_2_, :a]
  port :I243_2__b => [:I243_2_, :b]

  instance :I241_6_, BwU1Nand22x
  port [:I241_6_, :z] => :I241_6__z
  port :net0154 => [:I241_6_, :a]
  port :I241_6__b => [:I241_6_, :b]

  instance :I242_0_, BwU1Nand22x
  port [:I242_0_, :z] => :I242_0__z
  port :I242_0__a => [:I242_0_, :a]
  port :chose_z => [:I242_0_, :b]

  instance :I246_0_, BwU1Nand24x
  port [:I246_0_, :z] => :I246_0__z
  port :I246_0__a => [:I246_0_, :a]
  port :I246_0__b => [:I246_0_, :b]

  instance :I247_2_, BwU1Nand22x
  port [:I247_2_, :z] => :I247_2__z
  port :I247_2__a => [:I247_2_, :a]
  port :we_csr => [:I247_2_, :b]

  instance :I260, BwU1Nand25x
  port [:I260, :z] => :down_cond
  port :net0234 => [:I260, :a]
  port :net0216 => [:I260, :b]

  instance :I248_4_, BwU1Nand22x
  port [:I248_4_, :z] => :I248_4__z
  port :net0130 => [:I248_4_, :a]
  port :I248_4__b => [:I248_4_, :b]

  instance :I261, BwU1Inv2x
  port [:I261, :z] => :net0417
  port :down_cond => [:I261, :a]

  instance :I262, BwU1Inv8x
  port [:I262, :z] => :deltabit
  port :chzn => [:I262, :a]

  instance :I215_5_, BwU1Inv4x
  port [:I215_5_, :z] => :I215_5__z
  port :I215_5__a => [:I215_5_, :a]

  instance :I214_3_, BwU1Inv8x
  port [:I214_3_, :z] => :I214_3__z
  port :I214_3__a => [:I214_3_, :a]

  instance :I223_1_, BwU1Nand24x
  port [:I223_1_, :z] => :I223_1__z
  port :I223_1__a => [:I223_1_, :a]
  port :I223_1__b => [:I223_1_, :b]

  instance :I267, BwU1Inv8x
  port [:I267, :z] => :net0145
  port :freeze => [:I267, :a]

  instance :I166_4_, BwU1Soffm24x
  port [:I166_4_, :q] => :I166_4__q
  port [:I166_4_, :so] => :I166_4__so
  port :clk => [:I166_4_, :ck]
  port :I166_4__d0 => [:I166_4_, :d0]
  port :I166_4__d1 => [:I166_4_, :d1]
  port :hard_reset_n => [:I166_4_, :s]
  port :se => [:I166_4_, :se]
  port :I166_4__sd => [:I166_4_, :sd]

  instance :I265_6_, BwU1Nand22x
  port [:I265_6_, :z] => :I265_6__z
  port :I265_6__a => [:I265_6_, :a]
  port :net0145 => [:I265_6_, :b]

  instance :I224_3_, BwU1Nand22x
  port [:I224_3_, :z] => :I224_3__z
  port :I224_3__a => [:I224_3_, :a]
  port :net0174 => [:I224_3_, :b]

  instance :I225_5_, BwU1Nand22x
  port [:I225_5_, :z] => :I225_5__z
  port :synced_upd_imped => [:I225_5_, :a]
  port :I225_5__b => [:I225_5_, :b]

  instance :I266_0_, BwU1Nand22x
  port [:I266_0_, :z] => :I266_0__z
  port :I266_0__a => [:I266_0_, :a]
  port :I266_0__b => [:I266_0_, :b]

  instance :I264_4_, BwU1Nand22x
  port [:I264_4_, :z] => :I264_4__z
  port :freeze => [:I264_4_, :a]
  port :I264_4__b => [:I264_4_, :b]

  instance :I228_3_, BwU1Nand22x
  port [:I228_3_, :z] => :I228_3__z
  port :I228_3__a => [:I228_3_, :a]
  port :net087 => [:I228_3_, :b]

  instance :I229_5_, BwU1Nand22x
  port [:I229_5_, :z] => :I229_5__z
  port :net0128 => [:I229_5_, :a]
  port :I229_5__b => [:I229_5_, :b]

  instance :I269_6_, BwU1Inv5x
  port [:I269_6_, :z] => :I269_6__z
  port :I269_6__a => [:I269_6_, :a]

  instance :I230_3_, BwU1Nand22x
  port [:I230_3_, :z] => :I230_3__z
  port :I230_3__a => [:I230_3_, :a]
  port :I230_3__b => [:I230_3_, :b]

  instance :I233_1_, BwU1Nand22x
  port [:I233_1_, :z] => :I233_1__z
  port :net0141 => [:I233_1_, :a]
  port :I233_1__b => [:I233_1_, :b]

  instance :I235_5_, BwU1Nand24x
  port [:I235_5_, :z] => :I235_5__z
  port :I235_5__a => [:I235_5_, :a]
  port :I235_5__b => [:I235_5_, :b]

  instance :I237_1_, BwU1Nand22x
  port [:I237_1_, :z] => :I237_1__z
  port :net0134 => [:I237_1_, :a]
  port :vss => [:I237_1_, :b]

  instance :I234_3_, BwU1Nand22x
  port [:I234_3_, :z] => :I234_3__z
  port :I234_3__a => [:I234_3_, :a]
  port :net088 => [:I234_3_, :b]

  instance :I239_5_, BwU1Nand24x
  port [:I239_5_, :z] => :I239_5__z
  port :I239_5__a => [:I239_5_, :a]
  port :I239_5__b => [:I239_5_, :b]

  instance :I238_3_, BwU1Nand22x
  port [:I238_3_, :z] => :I238_3__z
  port :vss => [:I238_3_, :a]
  port :config_pmos => [:I238_3_, :b]

  instance :I243_1_, BwU1Nand24x
  port [:I243_1_, :z] => :I243_1__z
  port :I243_1__a => [:I243_1_, :a]
  port :I243_1__b => [:I243_1_, :b]

  instance :I171, BwU1Soffr4x
  port [:I171, :q] => :chose_z_n
  port [:I171, :so] => :I171_so
  port :clk => [:I171, :ck]
  port :net195 => [:I171, :d]
  port :se => [:I171, :se]
  port :scan_in => [:I171, :sd]
  port :net174 => [:I171, :r_l]

  instance :I241_5_, BwU1Nand22x
  port [:I241_5_, :z] => :I241_5__z
  port :net0154 => [:I241_5_, :a]
  port :I241_5__b => [:I241_5_, :b]

  instance :I242_7_, BwU1Nand22x
  port [:I242_7_, :z] => :I242_7__z
  port :I242_7__a => [:I242_7_, :a]
  port :chose_z => [:I242_7_, :b]

  instance :I247_1_, BwU1Nand22x
  port [:I247_1_, :z] => :I247_1__z
  port :I247_1__a => [:I247_1_, :a]
  port :we_csr => [:I247_1_, :b]

  instance :I270, BwU1Inv2x
  port [:I270, :z] => :net0140
  port :updclk => [:I270, :a]

  instance :I246_7_, BwU1Nand24x
  port [:I246_7_, :z] => :I246_7__z
  port :I246_7__a => [:I246_7_, :a]
  port :I246_7__b => [:I246_7_, :b]

  instance :I248_3_, BwU1Nand22x
  port [:I248_3_, :z] => :I248_3__z
  port :net0130 => [:I248_3_, :a]
  port :I248_3__b => [:I248_3_, :b]

  instance :I271, BwU1Inv5x
  port [:I271, :z] => :updclkbuf
  port :net0140 => [:I271, :a]

  instance :I214_2_, BwU1Inv8x
  port [:I214_2_, :z] => :I214_2__z
  port :I214_2__a => [:I214_2_, :a]

  instance :I215_4_, BwU1Inv4x
  port [:I215_4_, :z] => :I215_4__z
  port :I215_4__a => [:I215_4_, :a]

  instance :I223_0_, BwU1Nand24x
  port [:I223_0_, :z] => :I223_0__z
  port :I223_0__a => [:I223_0_, :a]
  port :I223_0__b => [:I223_0_, :b]

  instance :I224_2_, BwU1Nand22x
  port [:I224_2_, :z] => :I224_2__z
  port :I224_2__a => [:I224_2_, :a]
  port :net0174 => [:I224_2_, :b]

  instance :I166_3_, BwU1Soffm24x
  port [:I166_3_, :q] => :I166_3__q
  port [:I166_3_, :so] => :I166_3__so
  port :clk => [:I166_3_, :ck]
  port :I166_3__d0 => [:I166_3_, :d0]
  port :I166_3__d1 => [:I166_3_, :d1]
  port :hard_reset_n => [:I166_3_, :s]
  port :se => [:I166_3_, :se]
  port :I166_3__sd => [:I166_3_, :sd]

  instance :I228_2_, BwU1Nand22x
  port [:I228_2_, :z] => :I228_2__z
  port :I228_2__a => [:I228_2_, :a]
  port :net087 => [:I228_2_, :b]

  instance :I265_5_, BwU1Nand22x
  port [:I265_5_, :z] => :I265_5__z
  port :I265_5__a => [:I265_5_, :a]
  port :net0145 => [:I265_5_, :b]

  instance :I225_4_, BwU1Nand22x
  port [:I225_4_, :z] => :I225_4__z
  port :synced_upd_imped => [:I225_4_, :a]
  port :I225_4__b => [:I225_4_, :b]

  instance :I264_3_, BwU1Nand22x
  port [:I264_3_, :z] => :I264_3__z
  port :freeze => [:I264_3_, :a]
  port :I264_3__b => [:I264_3_, :b]

  instance :I229_4_, BwU1Nand22x
  port [:I229_4_, :z] => :I229_4__z
  port :net0128 => [:I229_4_, :a]
  port :I229_4__b => [:I229_4_, :b]

  instance :I266_7_, BwU1Nand22x
  port [:I266_7_, :z] => :I266_7__z
  port :I266_7__a => [:I266_7_, :a]
  port :I266_7__b => [:I266_7_, :b]

  instance :I269_5_, BwU1Inv5x
  port [:I269_5_, :z] => :I269_5__z
  port :I269_5__a => [:I269_5_, :a]

  instance :I230_2_, BwU1Nand22x
  port [:I230_2_, :z] => :I230_2__z
  port :I230_2__a => [:I230_2_, :a]
  port :I230_2__b => [:I230_2_, :b]

  instance :I234_2_, BwU1Nand22x
  port [:I234_2_, :z] => :I234_2__z
  port :I234_2__a => [:I234_2_, :a]
  port :net088 => [:I234_2_, :b]

  instance :I233_0_, BwU1Nand22x
  port [:I233_0_, :z] => :I233_0__z
  port :net0141 => [:I233_0_, :a]
  port :I233_0__b => [:I233_0_, :b]

  instance :I235_4_, BwU1Nand24x
  port [:I235_4_, :z] => :I235_4__z
  port :I235_4__a => [:I235_4_, :a]
  port :I235_4__b => [:I235_4_, :b]

  instance :I238_2_, BwU1Nand22x
  port [:I238_2_, :z] => :I238_2__z
  port :vss => [:I238_2_, :a]
  port :config_pmos => [:I238_2_, :b]

  instance :I237_0_, BwU1Nand22x
  port [:I237_0_, :z] => :I237_0__z
  port :net0134 => [:I237_0_, :a]
  port :vss => [:I237_0_, :b]

  instance :I239_4_, BwU1Nand24x
  port [:I239_4_, :z] => :I239_4__z
  port :I239_4__a => [:I239_4_, :a]
  port :I239_4__b => [:I239_4_, :b]

  instance :I243_0_, BwU1Nand24x
  port [:I243_0_, :z] => :I243_0__z
  port :I243_0__a => [:I243_0_, :a]
  port :I243_0__b => [:I243_0_, :b]

  instance :I241_4_, BwU1Nand22x
  port [:I241_4_, :z] => :I241_4__z
  port :net0154 => [:I241_4_, :a]
  port :I241_4__b => [:I241_4_, :b]

  instance :I242_6_, BwU1Nand22x
  port [:I242_6_, :z] => :I242_6__z
  port :I242_6__a => [:I242_6_, :a]
  port :chose_z => [:I242_6_, :b]

  instance :I246_6_, BwU1Nand24x
  port [:I246_6_, :z] => :I246_6__z
  port :I246_6__a => [:I246_6_, :a]
  port :I246_6__b => [:I246_6_, :b]

  instance :I248_2_, BwU1Nand22x
  port [:I248_2_, :z] => :I248_2__z
  port :net0130 => [:I248_2_, :a]
  port :I248_2__b => [:I248_2_, :b]

  instance :I247_0_, BwU1Nand22x
  port [:I247_0_, :z] => :I247_0__z
  port :I247_0__a => [:I247_0_, :a]
  port :we_csr => [:I247_0_, :b]

  instance :I214_1_, BwU1Inv8x
  port [:I214_1_, :z] => :I214_1__z
  port :I214_1__a => [:I214_1_, :a]

  instance :I215_3_, BwU1Inv4x
  port [:I215_3_, :z] => :I215_3__z
  port :I215_3__a => [:I215_3_, :a]

  instance :I166_2_, BwU1Soffm24x
  port [:I166_2_, :q] => :I166_2__q
  port [:I166_2_, :so] => :I166_2__so
  port :clk => [:I166_2_, :ck]
  port :I166_2__d0 => [:I166_2_, :d0]
  port :I166_2__d1 => [:I166_2_, :d1]
  port :hard_reset_n => [:I166_2_, :s]
  port :se => [:I166_2_, :se]
  port :I166_2__sd => [:I166_2_, :sd]

  instance :I224_1_, BwU1Nand22x
  port [:I224_1_, :z] => :I224_1__z
  port :I224_1__a => [:I224_1_, :a]
  port :net0174 => [:I224_1_, :b]

  instance :I264_2_, BwU1Nand22x
  port [:I264_2_, :z] => :I264_2__z
  port :freeze => [:I264_2_, :a]
  port :I264_2__b => [:I264_2_, :b]

  instance :I37, BwU1Inv10x
  port [:I37, :z] => :chose_z
  port :chose_z_n => [:I37, :a]

  instance :I223_7_, BwU1Nand24x
  port [:I223_7_, :z] => :I223_7__z
  port :I223_7__a => [:I223_7_, :a]
  port :I223_7__b => [:I223_7_, :b]

  instance :I38, BwU1Inv4x
  port [:I38, :z] => :chzn
  port :chose_z => [:I38, :a]

  instance :I228_1_, BwU1Nand22x
  port [:I228_1_, :z] => :I228_1__z
  port :I228_1__a => [:I228_1_, :a]
  port :net087 => [:I228_1_, :b]

  instance :I265_4_, BwU1Nand22x
  port [:I265_4_, :z] => :I265_4__z
  port :I265_4__a => [:I265_4_, :a]
  port :net0145 => [:I265_4_, :b]

  instance :I225_3_, BwU1Nand22x
  port [:I225_3_, :z] => :I225_3__z
  port :synced_upd_imped => [:I225_3_, :a]
  port :I225_3__b => [:I225_3_, :b]

  instance :I266_6_, BwU1Nand22x
  port [:I266_6_, :z] => :I266_6__z
  port :I266_6__a => [:I266_6_, :a]
  port :I266_6__b => [:I266_6_, :b]

  instance :I229_3_, BwU1Nand22x
  port [:I229_3_, :z] => :I229_3__z
  port :net0128 => [:I229_3_, :a]
  port :I229_3__b => [:I229_3_, :b]

  instance :I269_4_, BwU1Inv5x
  port [:I269_4_, :z] => :I269_4__z
  port :I269_4__a => [:I269_4_, :a]

  instance :I230_1_, BwU1Nand22x
  port [:I230_1_, :z] => :I230_1__z
  port :I230_1__a => [:I230_1_, :a]
  port :I230_1__b => [:I230_1_, :b]

  instance :I234_1_, BwU1Nand22x
  port [:I234_1_, :z] => :I234_1__z
  port :I234_1__a => [:I234_1_, :a]
  port :net088 => [:I234_1_, :b]

  instance :I235_3_, BwU1Nand24x
  port [:I235_3_, :z] => :I235_3__z
  port :I235_3__a => [:I235_3_, :a]
  port :I235_3__b => [:I235_3_, :b]

  instance :I238_1_, BwU1Nand22x
  port [:I238_1_, :z] => :I238_1__z
  port :vss => [:I238_1_, :a]
  port :config_pmos => [:I238_1_, :b]

  instance :I233_7_, BwU1Nand22x
  port [:I233_7_, :z] => :I233_7__z
  port :net0141 => [:I233_7_, :a]
  port :config_pmos => [:I233_7_, :b]

  instance :I239_3_, BwU1Nand24x
  port [:I239_3_, :z] => :I239_3__z
  port :I239_3__a => [:I239_3_, :a]
  port :I239_3__b => [:I239_3_, :b]

  instance :I237_7_, BwU1Nand22x
  port [:I237_7_, :z] => :I237_7__z
  port :net0134 => [:I237_7_, :a]
  port :vss => [:I237_7_, :b]

  instance :I241_3_, BwU1Nand22x
  port [:I241_3_, :z] => :I241_3__z
  port :net0154 => [:I241_3_, :a]
  port :I241_3__b => [:I241_3_, :b]

  instance :I242_5_, BwU1Nand22x
  port [:I242_5_, :z] => :I242_5__z
  port :I242_5__a => [:I242_5_, :a]
  port :chose_z => [:I242_5_, :b]

  instance :I243_7_, BwU1Nand24x
  port [:I243_7_, :z] => :I243_7__z
  port :I243_7__a => [:I243_7_, :a]
  port :I243_7__b => [:I243_7_, :b]

  instance :I246_5_, BwU1Nand24x
  port [:I246_5_, :z] => :I246_5__z
  port :I246_5__a => [:I246_5_, :a]
  port :I246_5__b => [:I246_5_, :b]

  instance :I248_1_, BwU1Nand22x
  port [:I248_1_, :z] => :I248_1__z
  port :net0130 => [:I248_1_, :a]
  port :I248_1__b => [:I248_1_, :b]

  instance :I247_7_, BwU1Nand22x
  port [:I247_7_, :z] => :I247_7__z
  port :I247_7__a => [:I247_7_, :a]
  port :we_csr => [:I247_7_, :b]

  instance :I193, BwU1Nand34x
  port [:I193, :z] => :net088
  port :updclk => [:I193, :a]
  port :chzn => [:I193, :b]
  port :down_cond => [:I193, :c]

  instance :I194, BwU1Inv5x
  port [:I194, :z] => :net0141
  port :net088 => [:I194, :a]

  instance :I215_2_, BwU1Inv4x
  port [:I215_2_, :z] => :I215_2__z
  port :I215_2__a => [:I215_2_, :a]

  instance :I214_0_, BwU1Inv8x
  port [:I214_0_, :z] => :I214_0__z
  port :I214_0__a => [:I214_0_, :a]

  instance :I196, BwU1Inv4x
  port [:I196, :z] => :cofgp_n
  port :config_pmos => [:I196, :a]

  instance :I197, BwU1Inv4x
  port [:I197, :z] => :so_l
  port :scan_out => [:I197, :a]

  instance :I223_6_, BwU1Nand24x
  port [:I223_6_, :z] => :I223_6__z
  port :I223_6__a => [:I223_6_, :a]
  port :I223_6__b => [:I223_6_, :b]

  instance :I199, BwU1Inv4x
  port [:I199, :z] => :scan_in
  port :si_l => [:I199, :a]

  instance :I166_1_, BwU1Soffm24x
  port [:I166_1_, :q] => :I166_1__q
  port [:I166_1_, :so] => :I166_1__so
  port :clk => [:I166_1_, :ck]
  port :I166_1__d0 => [:I166_1_, :d0]
  port :I166_1__d1 => [:I166_1_, :d1]
  port :hard_reset_n => [:I166_1_, :s]
  port :se => [:I166_1_, :se]
  port :I166_1__sd => [:I166_1_, :sd]

  instance :I224_0_, BwU1Nand22x
  port [:I224_0_, :z] => :I224_0__z
  port :I224_0__a => [:I224_0_, :a]
  port :net0174 => [:I224_0_, :b]

  instance :I225_2_, BwU1Nand22x
  port [:I225_2_, :z] => :I225_2__z
  port :synced_upd_imped => [:I225_2_, :a]
  port :I225_2__b => [:I225_2_, :b]

  instance :I264_1_, BwU1Nand22x
  port [:I264_1_, :z] => :I264_1__z
  port :freeze => [:I264_1_, :a]
  port :I264_1__b => [:I264_1_, :b]

  instance :I228_0_, BwU1Nand22x
  port [:I228_0_, :z] => :I228_0__z
  port :I228_0__a => [:I228_0_, :a]
  port :net087 => [:I228_0_, :b]

  instance :I265_3_, BwU1Nand22x
  port [:I265_3_, :z] => :I265_3__z
  port :I265_3__a => [:I265_3_, :a]
  port :net0145 => [:I265_3_, :b]

  instance :I229_2_, BwU1Nand22x
  port [:I229_2_, :z] => :I229_2__z
  port :net0128 => [:I229_2_, :a]
  port :I229_2__b => [:I229_2_, :b]

  instance :I266_5_, BwU1Nand22x
  port [:I266_5_, :z] => :I266_5__z
  port :I266_5__a => [:I266_5_, :a]
  port :I266_5__b => [:I266_5_, :b]

  instance :I269_3_, BwU1Inv5x
  port [:I269_3_, :z] => :I269_3__z
  port :I269_3__a => [:I269_3_, :a]

  instance :I230_0_, BwU1Nand22x
  port [:I230_0_, :z] => :I230_0__z
  port :I230_0__a => [:I230_0_, :a]
  port :I230_0__b => [:I230_0_, :b]

  instance :I235_2_, BwU1Nand24x
  port [:I235_2_, :z] => :I235_2__z
  port :I235_2__a => [:I235_2_, :a]
  port :I235_2__b => [:I235_2_, :b]

  instance :I234_0_, BwU1Nand22x
  port [:I234_0_, :z] => :I234_0__z
  port :I234_0__a => [:I234_0_, :a]
  port :net088 => [:I234_0_, :b]

  instance :I233_6_, BwU1Nand22x
  port [:I233_6_, :z] => :I233_6__z
  port :net0141 => [:I233_6_, :a]
  port :I233_6__b => [:I233_6_, :b]

  instance :I239_2_, BwU1Nand24x
  port [:I239_2_, :z] => :I239_2__z
  port :I239_2__a => [:I239_2_, :a]
  port :I239_2__b => [:I239_2_, :b]

  instance :I238_0_, BwU1Nand22x
  port [:I238_0_, :z] => :I238_0__z
  port :vss => [:I238_0_, :a]
  port :config_pmos => [:I238_0_, :b]

  instance :I237_6_, BwU1Nand22x
  port [:I237_6_, :z] => :I237_6__z
  port :net0134 => [:I237_6_, :a]
  port :vss => [:I237_6_, :b]

  instance :I241_2_, BwU1Nand22x
  port [:I241_2_, :z] => :I241_2__z
  port :net0154 => [:I241_2_, :a]
  port :I241_2__b => [:I241_2_, :b]

  instance :I243_6_, BwU1Nand24x
  port [:I243_6_, :z] => :I243_6__z
  port :I243_6__a => [:I243_6_, :a]
  port :I243_6__b => [:I243_6_, :b]

  instance :I242_4_, BwU1Nand22x
  port [:I242_4_, :z] => :I242_4__z
  port :I242_4__a => [:I242_4_, :a]
  port :chose_z => [:I242_4_, :b]

  instance :I246_4_, BwU1Nand24x
  port [:I246_4_, :z] => :I246_4__z
  port :I246_4__a => [:I246_4_, :a]
  port :I246_4__b => [:I246_4_, :b]

  instance :I248_0_, BwU1Nand22x
  port [:I248_0_, :z] => :I248_0__z
  port :net0130 => [:I248_0_, :a]
  port :I248_0__b => [:I248_0_, :b]

  instance :I247_6_, BwU1Nand22x
  port [:I247_6_, :z] => :I247_6__z
  port :I247_6__a => [:I247_6_, :a]
  port :we_csr => [:I247_6_, :b]

  instance :I222, BwU1Inv4x
  port [:I222, :z] => :net0174
  port :synced_upd_imped => [:I222, :a]

  instance :I215_1_, BwU1Inv4x
  port [:I215_1_, :z] => :I215_1__z
  port :I215_1__a => [:I215_1_, :a]

  instance :I214_7_, BwU1Inv8x
  port [:I214_7_, :z] => :I214_7__z
  port :I214_7__a => [:I214_7_, :a]

  instance :I127, BwU1Nor22x
  port [:I127, :z] => :net94
  port :synced_upd_imped => [:I127, :a]
  port :net164 => [:I127, :b]

  behavior do
    vss <= lit(0, width: 1)
    self.I223_5__a <= self.I224_5__z
    self.I223_5__b <= self.I225_5__z
    self.I166_0__d0 <= self.I239_0__z
    self.I166_0__d1 <= self.I223_0__z
    self.I166_0__sd <= self.I166_1__so
    self.I265_2__a <= self.I230_2__z
    self.I225_1__b <= sz[1]
    self.I264_0__b <= self.I269_0__z
    self.I224_7__a <= self.I266_7__z
    self.I229_1__b <= self.I269_0__z
    self.I266_4__a <= self.I265_4__z
    self.I266_4__b <= self.I264_4__z
    self.I269_2__a <= self.I215_2__z
    self.I228_7__a <= self.I235_7__z
    self.I235_1__a <= self.I234_1__z
    self.I235_1__b <= self.I233_1__z
    self.I230_7__a <= self.I228_7__z
    self.I230_7__b <= self.I229_7__z
    self.I233_5__b <= self.I166_6__q
    self.I239_1__a <= self.I238_1__z
    self.I239_1__b <= self.I237_1__z
    self.I234_7__a <= self.I166_7__q
    self.I241_1__b <= self.I269_2__z
    self.I243_5__a <= self.I242_5__z
    self.I243_5__b <= self.I241_5__z
    self.I242_3__a <= self.I269_3__z
    self.I246_3__a <= self.I247_3__z
    self.I246_3__b <= self.I248_3__z
    self.I247_5__a <= from_csr[5]
    self.I248_7__b <= self.I269_7__z
    self.I215_0__a <= self.I166_0__q
    self.I214_6__a <= self.I215_6__z
    self.I223_4__a <= self.I224_4__z
    self.I223_4__b <= self.I225_4__z
    self.I265_1__a <= self.I230_1__z
    self.I224_6__a <= self.I266_6__z
    self.I225_0__b <= sz[0]
    self.I166_7__d0 <= self.I239_7__z
    self.I166_7__d1 <= self.I223_7__z
    self.I166_7__sd <= self.I171_so
    self.I228_6__a <= self.I235_6__z
    self.I266_3__a <= self.I265_3__z
    self.I266_3__b <= self.I264_3__z
    self.I264_7__b <= self.I269_7__z
    self.I269_1__a <= self.I215_1__z
    self.I230_6__a <= self.I228_6__z
    self.I230_6__b <= self.I229_6__z
    self.I235_0__a <= self.I234_0__z
    self.I235_0__b <= self.I233_0__z
    self.I234_6__a <= self.I166_6__q
    self.I233_4__b <= self.I166_5__q
    self.I239_0__a <= self.I238_0__z
    self.I239_0__b <= self.I237_0__z
    self.I241_0__b <= self.I269_1__z
    self.I242_2__a <= self.I269_2__z
    self.I243_4__a <= self.I242_4__z
    self.I243_4__b <= self.I241_4__z
    self.I246_2__a <= self.I247_2__z
    self.I246_2__b <= self.I248_2__z
    self.I248_6__b <= self.I269_6__z
    self.I247_4__a <= from_csr[4]
    self.I214_5__a <= self.I215_5__z
    self.I215_7__a <= self.I166_7__q
    self.I223_3__a <= self.I224_3__z
    self.I223_3__b <= self.I225_3__z
    self.I166_6__d0 <= self.I239_6__z
    self.I166_6__d1 <= self.I223_6__z
    self.I166_6__sd <= self.I166_7__so
    self.I265_0__a <= self.I230_0__z
    self.I224_5__a <= self.I266_5__z
    self.I266_2__a <= self.I265_2__z
    self.I266_2__b <= self.I264_2__z
    self.I264_6__b <= self.I269_6__z
    self.I228_5__a <= self.I235_5__z
    self.I225_7__b <= sz[7]
    self.I269_0__a <= self.I215_0__z
    self.I229_7__b <= self.I269_6__z
    self.I230_5__a <= self.I228_5__z
    self.I230_5__b <= self.I229_5__z
    self.I234_5__a <= self.I166_5__q
    self.I233_3__b <= self.I166_4__q
    self.I235_7__a <= self.I234_7__z
    self.I235_7__b <= self.I233_7__z
    self.I239_7__a <= self.I238_7__z
    self.I239_7__b <= self.I237_7__z
    self.I242_1__a <= self.I269_1__z
    self.I243_3__a <= self.I242_3__z
    self.I243_3__b <= self.I241_3__z
    self.I246_1__a <= self.I247_1__z
    self.I246_1__b <= self.I248_1__z
    self.I248_5__b <= self.I269_5__z
    self.I247_3__a <= from_csr[3]
    self.I215_6__a <= self.I166_6__q
    self.I214_4__a <= self.I215_4__z
    self.I223_2__a <= self.I224_2__z
    self.I223_2__b <= self.I225_2__z
    self.I166_5__d0 <= self.I239_5__z
    self.I166_5__d1 <= self.I223_5__z
    self.I166_5__sd <= self.I166_6__so
    self.I224_4__a <= self.I266_4__z
    self.I225_6__b <= sz[6]
    self.I266_1__a <= self.I265_1__z
    self.I266_1__b <= self.I264_1__z
    self.I264_5__b <= self.I269_5__z
    self.I228_4__a <= self.I235_4__z
    self.I265_7__a <= self.I230_7__z
    self.I229_6__b <= self.I269_5__z
    self.I269_7__a <= self.I215_7__z
    self.I230_4__a <= self.I228_4__z
    self.I230_4__b <= self.I229_4__z
    self.I233_2__b <= self.I166_3__q
    self.I235_6__a <= self.I234_6__z
    self.I235_6__b <= self.I233_6__z
    self.I234_4__a <= self.I166_4__q
    self.I239_6__a <= self.I238_6__z
    self.I239_6__b <= self.I237_6__z
    self.I243_2__a <= self.I242_2__z
    self.I243_2__b <= self.I241_2__z
    self.I241_6__b <= self.I269_7__z
    self.I242_0__a <= self.I269_0__z
    self.I246_0__a <= self.I247_0__z
    self.I246_0__b <= self.I248_0__z
    self.I247_2__a <= from_csr[2]
    self.I248_4__b <= self.I269_4__z
    self.I215_5__a <= self.I166_5__q
    self.I214_3__a <= self.I215_3__z
    self.I223_1__a <= self.I224_1__z
    self.I223_1__b <= self.I225_1__z
    self.I166_4__d0 <= self.I239_4__z
    self.I166_4__d1 <= self.I223_4__z
    self.I166_4__sd <= self.I166_5__so
    self.I265_6__a <= self.I230_6__z
    self.I224_3__a <= self.I266_3__z
    self.I225_5__b <= sz[5]
    self.I266_0__a <= self.I265_0__z
    self.I266_0__b <= self.I264_0__z
    self.I264_4__b <= self.I269_4__z
    self.I228_3__a <= self.I235_3__z
    self.I229_5__b <= self.I269_4__z
    self.I269_6__a <= self.I215_6__z
    self.I230_3__a <= self.I228_3__z
    self.I230_3__b <= self.I229_3__z
    self.I233_1__b <= self.I166_2__q
    self.I235_5__a <= self.I234_5__z
    self.I235_5__b <= self.I233_5__z
    self.I234_3__a <= self.I166_3__q
    self.I239_5__a <= self.I238_5__z
    self.I239_5__b <= self.I237_5__z
    self.I243_1__a <= self.I242_1__z
    self.I243_1__b <= self.I241_1__z
    self.I241_5__b <= self.I269_6__z
    self.I242_7__a <= self.I269_7__z
    self.I247_1__a <= from_csr[1]
    self.I246_7__a <= self.I247_7__z
    self.I246_7__b <= self.I248_7__z
    self.I248_3__b <= self.I269_3__z
    self.I214_2__a <= self.I215_2__z
    self.I215_4__a <= self.I166_4__q
    self.I223_0__a <= self.I224_0__z
    self.I223_0__b <= self.I225_0__z
    self.I224_2__a <= self.I266_2__z
    self.I166_3__d0 <= self.I239_3__z
    self.I166_3__d1 <= self.I223_3__z
    self.I166_3__sd <= self.I166_4__so
    self.I228_2__a <= self.I235_2__z
    self.I265_5__a <= self.I230_5__z
    self.I225_4__b <= sz[4]
    self.I264_3__b <= self.I269_3__z
    self.I229_4__b <= self.I269_3__z
    self.I266_7__a <= self.I265_7__z
    self.I266_7__b <= self.I264_7__z
    self.I269_5__a <= self.I215_5__z
    self.I230_2__a <= self.I228_2__z
    self.I230_2__b <= self.I229_2__z
    self.I234_2__a <= self.I166_2__q
    self.I233_0__b <= self.I166_1__q
    self.I235_4__a <= self.I234_4__z
    self.I235_4__b <= self.I233_4__z
    self.I239_4__a <= self.I238_4__z
    self.I239_4__b <= self.I237_4__z
    self.I243_0__a <= self.I242_0__z
    self.I243_0__b <= self.I241_0__z
    self.I241_4__b <= self.I269_5__z
    self.I242_6__a <= self.I269_6__z
    self.I246_6__a <= self.I247_6__z
    self.I246_6__b <= self.I248_6__z
    self.I248_2__b <= self.I269_2__z
    self.I247_0__a <= from_csr[0]
    self.I214_1__a <= self.I215_1__z
    self.I215_3__a <= self.I166_3__q
    self.I166_2__d0 <= self.I239_2__z
    self.I166_2__d1 <= self.I223_2__z
    self.I166_2__sd <= self.I166_3__so
    self.I224_1__a <= self.I266_1__z
    self.I264_2__b <= self.I269_2__z
    self.I223_7__a <= self.I224_7__z
    self.I223_7__b <= self.I225_7__z
    self.I228_1__a <= self.I235_1__z
    self.I265_4__a <= self.I230_4__z
    self.I225_3__b <= sz[3]
    self.I266_6__a <= self.I265_6__z
    self.I266_6__b <= self.I264_6__z
    self.I229_3__b <= self.I269_2__z
    self.I269_4__a <= self.I215_4__z
    self.I230_1__a <= self.I228_1__z
    self.I230_1__b <= self.I229_1__z
    self.I234_1__a <= self.I166_1__q
    self.I235_3__a <= self.I234_3__z
    self.I235_3__b <= self.I233_3__z
    self.I239_3__a <= self.I238_3__z
    self.I239_3__b <= self.I237_3__z
    self.I241_3__b <= self.I269_4__z
    self.I242_5__a <= self.I269_5__z
    self.I243_7__a <= self.I242_7__z
    self.I243_7__b <= self.I241_7__z
    self.I246_5__a <= self.I247_5__z
    self.I246_5__b <= self.I248_5__z
    self.I248_1__b <= self.I269_1__z
    self.I247_7__a <= from_csr[7]
    self.I215_2__a <= self.I166_2__q
    self.I214_0__a <= self.I215_0__z
    self.I223_6__a <= self.I224_6__z
    self.I223_6__b <= self.I225_6__z
    self.I166_1__d0 <= self.I239_1__z
    self.I166_1__d1 <= self.I223_1__z
    self.I166_1__sd <= self.I166_2__so
    self.I224_0__a <= self.I266_0__z
    self.I225_2__b <= sz[2]
    self.I264_1__b <= self.I269_1__z
    self.I228_0__a <= self.I235_0__z
    self.I265_3__a <= self.I230_3__z
    self.I229_2__b <= self.I269_1__z
    self.I266_5__a <= self.I265_5__z
    self.I266_5__b <= self.I264_5__z
    self.I269_3__a <= self.I215_3__z
    self.I230_0__a <= self.I228_0__z
    self.I230_0__b <= self.I229_0__z
    self.I235_2__a <= self.I234_2__z
    self.I235_2__b <= self.I233_2__z
    self.I234_0__a <= self.I166_0__q
    self.I233_6__b <= self.I166_7__q
    self.I239_2__a <= self.I238_2__z
    self.I239_2__b <= self.I237_2__z
    self.I241_2__b <= self.I269_3__z
    self.I243_6__a <= self.I242_6__z
    self.I243_6__b <= self.I241_6__z
    self.I242_4__a <= self.I269_4__z
    self.I246_4__a <= self.I247_4__z
    self.I246_4__b <= self.I248_4__z
    self.I248_0__b <= self.I269_0__z
    self.I247_6__a <= from_csr[6]
    self.I215_1__a <= self.I166_1__q
    self.I214_7__a <= self.I215_7__z
    net0192 <= cat(
      self.I223_0__z, self.I223_1__z, self.I223_2__z, self.I223_3__z, self.I223_4__z, self.I223_5__z,
      self.I223_6__z, self.I223_7__z
    )
    z <= cat(
      self.I166_7__q, self.I166_6__q, self.I166_5__q, self.I166_4__q, self.I166_3__q, self.I166_2__q,
      self.I166_1__q, self.I166_0__q
    )
    net0209 <= cat(
      self.I265_0__z, self.I265_1__z, self.I265_2__z, self.I265_3__z, self.I265_4__z, self.I265_5__z,
      self.I265_6__z, self.I265_7__z
    )
    net0189 <= cat(
      self.I225_0__z, self.I225_1__z, self.I225_2__z, self.I225_3__z, self.I225_4__z, self.I225_5__z,
      self.I225_6__z, self.I225_7__z
    )
    net0212 <= cat(
      self.I264_0__z, self.I264_1__z, self.I264_2__z, self.I264_3__z, self.I264_4__z, self.I264_5__z,
      self.I264_6__z, self.I264_7__z
    )
    net0207 <= cat(
      self.I224_0__z, self.I224_1__z, self.I224_2__z, self.I224_3__z, self.I224_4__z, self.I224_5__z,
      self.I224_6__z, self.I224_7__z
    )
    net0204 <= cat(
      self.I229_0__z, self.I229_1__z, self.I229_2__z, self.I229_3__z, self.I229_4__z, self.I229_5__z,
      self.I229_6__z, self.I229_7__z
    )
    mz <= cat(
      self.I266_7__z, self.I266_6__z, self.I266_5__z, self.I266_4__z, self.I266_3__z, self.I266_2__z,
      self.I266_1__z, self.I266_0__z
    )
    zbuf <= cat(
      self.I269_7__z, self.I269_6__z, self.I269_5__z, self.I269_4__z, self.I269_3__z, self.I269_2__z,
      self.I269_1__z, self.I269_0__z
    )
    net0246 <= cat(
      self.I228_0__z, self.I228_1__z, self.I228_2__z, self.I228_3__z, self.I228_4__z, self.I228_5__z,
      self.I228_6__z, self.I228_7__z
    )
    net0247 <= cat(
      self.I235_0__z, self.I235_1__z, self.I235_2__z, self.I235_3__z, self.I235_4__z, self.I235_5__z,
      self.I235_6__z, self.I235_7__z
    )
    net0221 <= cat(
      self.I230_0__z, self.I230_1__z, self.I230_2__z, self.I230_3__z, self.I230_4__z, self.I230_5__z,
      self.I230_6__z, self.I230_7__z
    )
    net0186 <= cat(
      self.I233_0__z, self.I233_1__z, self.I233_2__z, self.I233_3__z, self.I233_4__z, self.I233_5__z,
      self.I233_6__z, self.I233_7__z
    )
    precnt <= cat(
      self.I239_7__z, self.I239_6__z, self.I239_5__z, self.I239_4__z, self.I239_3__z, self.I239_2__z,
      self.I239_1__z, self.I239_0__z
    )
    net0222 <= cat(
      self.I237_0__z, self.I237_1__z, self.I237_2__z, self.I237_3__z, self.I237_4__z, self.I237_5__z,
      self.I237_6__z, self.I237_7__z
    )
    net0213 <= cat(
      self.I234_0__z, self.I234_1__z, self.I234_2__z, self.I234_3__z, self.I234_4__z, self.I234_5__z,
      self.I234_6__z, self.I234_7__z
    )
    net0225 <= cat(
      self.I238_0__z, self.I238_1__z, self.I238_2__z, self.I238_3__z, self.I238_4__z, self.I238_5__z,
      self.I238_6__z, self.I238_7__z
    )
    net0237 <= cat(
      self.I241_0__z, self.I241_1__z, self.I241_2__z, self.I241_3__z, self.I241_4__z, self.I241_5__z,
      self.I241_6__z, self.I241_7__z
    )
    d <= cat(
      self.I243_7__z, self.I243_6__z, self.I243_5__z, self.I243_4__z, self.I243_3__z, self.I243_2__z,
      self.I243_1__z, self.I243_0__z
    )
    net0228 <= cat(
      self.I242_0__z, self.I242_1__z, self.I242_2__z, self.I242_3__z, self.I242_4__z, self.I242_5__z,
      self.I242_6__z, self.I242_7__z
    )
    z_post <= cat(
      self.I246_7__z, self.I246_6__z, self.I246_5__z, self.I246_4__z, self.I246_3__z, self.I246_2__z,
      self.I246_1__z, self.I246_0__z
    )
    net0198 <= cat(
      self.I247_0__z, self.I247_1__z, self.I247_2__z, self.I247_3__z, self.I247_4__z, self.I247_5__z,
      self.I247_6__z, self.I247_7__z
    )
    net0201 <= cat(
      self.I248_0__z, self.I248_1__z, self.I248_2__z, self.I248_3__z, self.I248_4__z, self.I248_5__z,
      self.I248_6__z, self.I248_7__z
    )
    net0146 <= cat(
      self.I215_0__z, self.I215_1__z, self.I215_2__z, self.I215_3__z, self.I215_4__z, self.I215_5__z,
      self.I215_6__z, self.I215_7__z
    )
    to_csr <= cat(
      self.I214_7__z, self.I214_6__z, self.I214_5__z, self.I214_4__z, self.I214_3__z, self.I214_2__z,
      self.I214_1__z, self.I214_0__z
    )
    scan_data <= cat(
      self.I166_7__so, self.I166_6__so, self.I166_5__so, self.I166_4__so, self.I166_3__so,
      self.I166_2__so, self.I166_1__so, self.I171_so
    )
  end
end
