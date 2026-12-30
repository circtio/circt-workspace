# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: mul64.v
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

# design/sys/iop/pr_macro/rtl/mul64.v:2201 (fixed configuration)
class MulBooth < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mul_booth"
  end

  input :head
  input :b_in, width: 64
  output :b0, width: 3
  output :b1, width: 3
  output :b2, width: 3
  output :b3, width: 3
  output :b4, width: 3
  output :b5, width: 3
  output :b6, width: 3
  output :b7, width: 3
  output :b8, width: 3
  output :b9, width: 3
  output :b10, width: 3
  output :b11, width: 3
  output :b12, width: 3
  output :b13, width: 3
  output :b14, width: 3
  output :b15, width: 3
  output :b16
  input :clk
  input :se
  input :si
  output :so
  input :mul_step
  input :tm_l

  wire :b, width: 33
  wire :b0_in0, width: 3
  wire :b1_in0, width: 3
  wire :b2_in0, width: 3
  wire :b3_in0, width: 3
  wire :b4_in0, width: 3
  wire :b5_in0, width: 3
  wire :b6_in0, width: 3
  wire :b7_in0, width: 3
  wire :b8_in0, width: 3
  wire :b9_in0, width: 3
  wire :b10_in0, width: 3
  wire :b11_in0, width: 3
  wire :b12_in0, width: 3
  wire :b13_in0, width: 3
  wire :b14_in0, width: 3
  wire :b15_in0, width: 3
  wire :b0_in1, width: 3
  wire :b1_in1, width: 3
  wire :b2_in1, width: 3
  wire :b3_in1, width: 3
  wire :b4_in1, width: 3
  wire :b5_in1, width: 3
  wire :b6_in1, width: 3
  wire :b7_in1, width: 3
  wire :b8_in1, width: 3
  wire :b9_in1, width: 3
  wire :b10_in1, width: 3
  wire :b11_in1, width: 3
  wire :b12_in1, width: 3
  wire :b13_in1, width: 3
  wire :b14_in1, width: 3
  wire :b15_in1, width: 3
  wire :b16_in1
  wire :b0_outmx, width: 3
  wire :b1_outmx, width: 3
  wire :b2_outmx, width: 3
  wire :b3_outmx, width: 3
  wire :b4_outmx, width: 3
  wire :b5_outmx, width: 3
  wire :b6_outmx, width: 3
  wire :b7_outmx, width: 3
  wire :b8_outmx, width: 3
  wire :b9_outmx, width: 3
  wire :b10_outmx, width: 3
  wire :b11_outmx, width: 3
  wire :b12_outmx, width: 3
  wire :b13_outmx, width: 3
  wire :b14_outmx, width: 3
  wire :b15_outmx, width: 3
  wire :b16_outmx
  wire :clk_enb0
  wire :clk_enb1
  wire :encode0_a_x
  wire :encode0_a_b, width: 16
  wire :encode0_b_x
  wire :encode0_b_b, width: 16
  wire :ckbuf_0_enb_l
  wire :ckbuf_1_enb_l
  wire :hld_dff0_din
  wire :hld_dff0_q
  wire :hld_dff0_si
  wire :hld_dff_din, width: 32
  wire :hld_dff_q, width: 32
  wire :hld_dff_si, width: 32
  wire :encode1_a_x
  wire :encode1_a_b, width: 16
  wire :encode1_b_x
  wire :encode1_b_b, width: 16
  wire :out_mux0_dout, width: 3
  wire :out_mux0_sel
  wire :out_mux1_dout, width: 3
  wire :out_mux1_sel
  wire :out_mux2_dout, width: 3
  wire :out_mux2_sel
  wire :out_mux3_dout, width: 3
  wire :out_mux3_sel
  wire :out_mux4_dout, width: 3
  wire :out_mux4_sel
  wire :out_mux5_dout, width: 3
  wire :out_mux5_sel
  wire :out_mux6_dout, width: 3
  wire :out_mux6_sel
  wire :out_mux7_dout, width: 3
  wire :out_mux7_sel
  wire :out_mux8_dout, width: 3
  wire :out_mux8_sel
  wire :out_mux9_dout, width: 3
  wire :out_mux9_sel
  wire :out_mux10_dout, width: 3
  wire :out_mux10_sel
  wire :out_mux11_dout, width: 3
  wire :out_mux11_sel
  wire :out_mux12_dout, width: 3
  wire :out_mux12_sel
  wire :out_mux13_dout, width: 3
  wire :out_mux13_sel
  wire :out_mux14_dout, width: 3
  wire :out_mux14_sel
  wire :out_mux15_dout, width: 3
  wire :out_mux15_sel
  wire :out_mux16_in0
  wire :out_mux16_sel
  wire :out_dff0_q, width: 3
  wire :out_dff0_si, width: 3
  wire :out_dff1_q, width: 3
  wire :out_dff1_si, width: 3
  wire :out_dff2_q, width: 3
  wire :out_dff2_si, width: 3
  wire :out_dff3_q, width: 3
  wire :out_dff3_si, width: 3
  wire :out_dff4_q, width: 3
  wire :out_dff4_si, width: 3
  wire :out_dff5_q, width: 3
  wire :out_dff5_si, width: 3
  wire :out_dff6_q, width: 3
  wire :out_dff6_si, width: 3
  wire :out_dff7_q, width: 3
  wire :out_dff7_si, width: 3
  wire :out_dff8_q, width: 3
  wire :out_dff8_si, width: 3
  wire :out_dff9_q, width: 3
  wire :out_dff9_si, width: 3
  wire :out_dff10_q, width: 3
  wire :out_dff10_si, width: 3
  wire :out_dff11_q, width: 3
  wire :out_dff11_si, width: 3
  wire :out_dff12_q, width: 3
  wire :out_dff12_si, width: 3
  wire :out_dff13_q, width: 3
  wire :out_dff13_si, width: 3
  wire :out_dff14_q, width: 3
  wire :out_dff14_si, width: 3
  wire :out_dff15_q, width: 3
  wire :out_dff15_si, width: 3
  wire :out_dff16_si

  instance :encode0_a, MulBodec
  port :encode0_a_x => [:encode0_a, :x]
  port :encode0_a_b => [:encode0_a, :b]
  port [:encode0_a, :b0] => :b0_in0
  port [:encode0_a, :b1] => :b1_in0
  port [:encode0_a, :b2] => :b2_in0
  port [:encode0_a, :b3] => :b3_in0
  port [:encode0_a, :b4] => :b4_in0
  port [:encode0_a, :b5] => :b5_in0
  port [:encode0_a, :b6] => :b6_in0
  port [:encode0_a, :b7] => :b7_in0

  instance :encode0_b, MulBodec
  port :encode0_b_x => [:encode0_b, :x]
  port :encode0_b_b => [:encode0_b, :b]
  port [:encode0_b, :b0] => :b8_in0
  port [:encode0_b, :b1] => :b9_in0
  port [:encode0_b, :b2] => :b10_in0
  port [:encode0_b, :b3] => :b11_in0
  port [:encode0_b, :b4] => :b12_in0
  port [:encode0_b, :b5] => :b13_in0
  port [:encode0_b, :b6] => :b14_in0
  port [:encode0_b, :b7] => :b15_in0

  instance :ckbuf_0, ClkenBuf
  port [:ckbuf_0, :clk] => :clk_enb0
  port :clk => [:ckbuf_0, :rclk]
  port :ckbuf_0_enb_l => [:ckbuf_0, :enb_l]
  port :tm_l => [:ckbuf_0, :tmb_l]

  instance :ckbuf_1, ClkenBuf
  port [:ckbuf_1, :clk] => :clk_enb1
  port :clk => [:ckbuf_1, :rclk]
  port :ckbuf_1_enb_l => [:ckbuf_1, :enb_l]
  port :tm_l => [:ckbuf_1, :tmb_l]

  instance :hld_dff0, DffS0, SIZE: 1
  port :hld_dff0_din => [:hld_dff0, :din]
  port :clk_enb1 => [:hld_dff0, :clk]
  port [:hld_dff0, :q] => :hld_dff0_q
  port :se => [:hld_dff0, :se]
  port :hld_dff0_si => [:hld_dff0, :si]

  instance :hld_dff, DffS3, SIZE: 32
  port :hld_dff_din => [:hld_dff, :din]
  port :clk_enb1 => [:hld_dff, :clk]
  port [:hld_dff, :q] => :hld_dff_q
  port :se => [:hld_dff, :se]
  port :hld_dff_si => [:hld_dff, :si]

  instance :encode1_a, MulBodec
  port :encode1_a_x => [:encode1_a, :x]
  port :encode1_a_b => [:encode1_a, :b]
  port [:encode1_a, :b0] => :b0_in1
  port [:encode1_a, :b1] => :b1_in1
  port [:encode1_a, :b2] => :b2_in1
  port [:encode1_a, :b3] => :b3_in1
  port [:encode1_a, :b4] => :b4_in1
  port [:encode1_a, :b5] => :b5_in1
  port [:encode1_a, :b6] => :b6_in1
  port [:encode1_a, :b7] => :b7_in1

  instance :encode1_b, MulBodec
  port :encode1_b_x => [:encode1_b, :x]
  port :encode1_b_b => [:encode1_b, :b]
  port [:encode1_b, :b0] => :b8_in1
  port [:encode1_b, :b1] => :b9_in1
  port [:encode1_b, :b2] => :b10_in1
  port [:encode1_b, :b3] => :b11_in1
  port [:encode1_b, :b4] => :b12_in1
  port [:encode1_b, :b5] => :b13_in1
  port [:encode1_b, :b6] => :b14_in1
  port [:encode1_b, :b7] => :b15_in1

  instance :out_mux0, DpMux2es453, SIZE: 3
  port [:out_mux0, :dout] => :out_mux0_dout
  port :b0_in0 => [:out_mux0, :in0]
  port :b0_in1 => [:out_mux0, :in1]
  port :out_mux0_sel => [:out_mux0, :sel]

  instance :out_mux1, DpMux2es453, SIZE: 3
  port [:out_mux1, :dout] => :out_mux1_dout
  port :b1_in0 => [:out_mux1, :in0]
  port :b1_in1 => [:out_mux1, :in1]
  port :out_mux1_sel => [:out_mux1, :sel]

  instance :out_mux2, DpMux2es453, SIZE: 3
  port [:out_mux2, :dout] => :out_mux2_dout
  port :b2_in0 => [:out_mux2, :in0]
  port :b2_in1 => [:out_mux2, :in1]
  port :out_mux2_sel => [:out_mux2, :sel]

  instance :out_mux3, DpMux2es453, SIZE: 3
  port [:out_mux3, :dout] => :out_mux3_dout
  port :b3_in0 => [:out_mux3, :in0]
  port :b3_in1 => [:out_mux3, :in1]
  port :out_mux3_sel => [:out_mux3, :sel]

  instance :out_mux4, DpMux2es453, SIZE: 3
  port [:out_mux4, :dout] => :out_mux4_dout
  port :b4_in0 => [:out_mux4, :in0]
  port :b4_in1 => [:out_mux4, :in1]
  port :out_mux4_sel => [:out_mux4, :sel]

  instance :out_mux5, DpMux2es453, SIZE: 3
  port [:out_mux5, :dout] => :out_mux5_dout
  port :b5_in0 => [:out_mux5, :in0]
  port :b5_in1 => [:out_mux5, :in1]
  port :out_mux5_sel => [:out_mux5, :sel]

  instance :out_mux6, DpMux2es453, SIZE: 3
  port [:out_mux6, :dout] => :out_mux6_dout
  port :b6_in0 => [:out_mux6, :in0]
  port :b6_in1 => [:out_mux6, :in1]
  port :out_mux6_sel => [:out_mux6, :sel]

  instance :out_mux7, DpMux2es453, SIZE: 3
  port [:out_mux7, :dout] => :out_mux7_dout
  port :b7_in0 => [:out_mux7, :in0]
  port :b7_in1 => [:out_mux7, :in1]
  port :out_mux7_sel => [:out_mux7, :sel]

  instance :out_mux8, DpMux2es453, SIZE: 3
  port [:out_mux8, :dout] => :out_mux8_dout
  port :b8_in0 => [:out_mux8, :in0]
  port :b8_in1 => [:out_mux8, :in1]
  port :out_mux8_sel => [:out_mux8, :sel]

  instance :out_mux9, DpMux2es453, SIZE: 3
  port [:out_mux9, :dout] => :out_mux9_dout
  port :b9_in0 => [:out_mux9, :in0]
  port :b9_in1 => [:out_mux9, :in1]
  port :out_mux9_sel => [:out_mux9, :sel]

  instance :out_mux10, DpMux2es453, SIZE: 3
  port [:out_mux10, :dout] => :out_mux10_dout
  port :b10_in0 => [:out_mux10, :in0]
  port :b10_in1 => [:out_mux10, :in1]
  port :out_mux10_sel => [:out_mux10, :sel]

  instance :out_mux11, DpMux2es453, SIZE: 3
  port [:out_mux11, :dout] => :out_mux11_dout
  port :b11_in0 => [:out_mux11, :in0]
  port :b11_in1 => [:out_mux11, :in1]
  port :out_mux11_sel => [:out_mux11, :sel]

  instance :out_mux12, DpMux2es453, SIZE: 3
  port [:out_mux12, :dout] => :out_mux12_dout
  port :b12_in0 => [:out_mux12, :in0]
  port :b12_in1 => [:out_mux12, :in1]
  port :out_mux12_sel => [:out_mux12, :sel]

  instance :out_mux13, DpMux2es453, SIZE: 3
  port [:out_mux13, :dout] => :out_mux13_dout
  port :b13_in0 => [:out_mux13, :in0]
  port :b13_in1 => [:out_mux13, :in1]
  port :out_mux13_sel => [:out_mux13, :sel]

  instance :out_mux14, DpMux2es453, SIZE: 3
  port [:out_mux14, :dout] => :out_mux14_dout
  port :b14_in0 => [:out_mux14, :in0]
  port :b14_in1 => [:out_mux14, :in1]
  port :out_mux14_sel => [:out_mux14, :sel]

  instance :out_mux15, DpMux2es453, SIZE: 3
  port [:out_mux15, :dout] => :out_mux15_dout
  port :b15_in0 => [:out_mux15, :in0]
  port :b15_in1 => [:out_mux15, :in1]
  port :out_mux15_sel => [:out_mux15, :sel]

  instance :out_mux16, DpMux2es271, SIZE: 1
  port [:out_mux16, :dout] => :b16_outmx
  port :out_mux16_in0 => [:out_mux16, :in0]
  port :b16_in1 => [:out_mux16, :in1]
  port :out_mux16_sel => [:out_mux16, :sel]

  instance :out_dff0, DffS67, SIZE: 3
  port :b0_outmx => [:out_dff0, :din]
  port :clk_enb0 => [:out_dff0, :clk]
  port [:out_dff0, :q] => :out_dff0_q
  port :se => [:out_dff0, :se]
  port :out_dff0_si => [:out_dff0, :si]

  instance :out_dff1, DffS67, SIZE: 3
  port :b1_outmx => [:out_dff1, :din]
  port :clk_enb0 => [:out_dff1, :clk]
  port [:out_dff1, :q] => :out_dff1_q
  port :se => [:out_dff1, :se]
  port :out_dff1_si => [:out_dff1, :si]

  instance :out_dff2, DffS67, SIZE: 3
  port :b2_outmx => [:out_dff2, :din]
  port :clk_enb0 => [:out_dff2, :clk]
  port [:out_dff2, :q] => :out_dff2_q
  port :se => [:out_dff2, :se]
  port :out_dff2_si => [:out_dff2, :si]

  instance :out_dff3, DffS67, SIZE: 3
  port :b3_outmx => [:out_dff3, :din]
  port :clk_enb0 => [:out_dff3, :clk]
  port [:out_dff3, :q] => :out_dff3_q
  port :se => [:out_dff3, :se]
  port :out_dff3_si => [:out_dff3, :si]

  instance :out_dff4, DffS67, SIZE: 3
  port :b4_outmx => [:out_dff4, :din]
  port :clk_enb0 => [:out_dff4, :clk]
  port [:out_dff4, :q] => :out_dff4_q
  port :se => [:out_dff4, :se]
  port :out_dff4_si => [:out_dff4, :si]

  instance :out_dff5, DffS67, SIZE: 3
  port :b5_outmx => [:out_dff5, :din]
  port :clk_enb0 => [:out_dff5, :clk]
  port [:out_dff5, :q] => :out_dff5_q
  port :se => [:out_dff5, :se]
  port :out_dff5_si => [:out_dff5, :si]

  instance :out_dff6, DffS67, SIZE: 3
  port :b6_outmx => [:out_dff6, :din]
  port :clk_enb0 => [:out_dff6, :clk]
  port [:out_dff6, :q] => :out_dff6_q
  port :se => [:out_dff6, :se]
  port :out_dff6_si => [:out_dff6, :si]

  instance :out_dff7, DffS67, SIZE: 3
  port :b7_outmx => [:out_dff7, :din]
  port :clk_enb0 => [:out_dff7, :clk]
  port [:out_dff7, :q] => :out_dff7_q
  port :se => [:out_dff7, :se]
  port :out_dff7_si => [:out_dff7, :si]

  instance :out_dff8, DffS67, SIZE: 3
  port :b8_outmx => [:out_dff8, :din]
  port :clk_enb0 => [:out_dff8, :clk]
  port [:out_dff8, :q] => :out_dff8_q
  port :se => [:out_dff8, :se]
  port :out_dff8_si => [:out_dff8, :si]

  instance :out_dff9, DffS67, SIZE: 3
  port :b9_outmx => [:out_dff9, :din]
  port :clk_enb0 => [:out_dff9, :clk]
  port [:out_dff9, :q] => :out_dff9_q
  port :se => [:out_dff9, :se]
  port :out_dff9_si => [:out_dff9, :si]

  instance :out_dff10, DffS67, SIZE: 3
  port :b10_outmx => [:out_dff10, :din]
  port :clk_enb0 => [:out_dff10, :clk]
  port [:out_dff10, :q] => :out_dff10_q
  port :se => [:out_dff10, :se]
  port :out_dff10_si => [:out_dff10, :si]

  instance :out_dff11, DffS67, SIZE: 3
  port :b11_outmx => [:out_dff11, :din]
  port :clk_enb0 => [:out_dff11, :clk]
  port [:out_dff11, :q] => :out_dff11_q
  port :se => [:out_dff11, :se]
  port :out_dff11_si => [:out_dff11, :si]

  instance :out_dff12, DffS67, SIZE: 3
  port :b12_outmx => [:out_dff12, :din]
  port :clk_enb0 => [:out_dff12, :clk]
  port [:out_dff12, :q] => :out_dff12_q
  port :se => [:out_dff12, :se]
  port :out_dff12_si => [:out_dff12, :si]

  instance :out_dff13, DffS67, SIZE: 3
  port :b13_outmx => [:out_dff13, :din]
  port :clk_enb0 => [:out_dff13, :clk]
  port [:out_dff13, :q] => :out_dff13_q
  port :se => [:out_dff13, :se]
  port :out_dff13_si => [:out_dff13, :si]

  instance :out_dff14, DffS67, SIZE: 3
  port :b14_outmx => [:out_dff14, :din]
  port :clk_enb0 => [:out_dff14, :clk]
  port [:out_dff14, :q] => :out_dff14_q
  port :se => [:out_dff14, :se]
  port :out_dff14_si => [:out_dff14, :si]

  instance :out_dff15, DffS67, SIZE: 3
  port :b15_outmx => [:out_dff15, :din]
  port :clk_enb0 => [:out_dff15, :clk]
  port [:out_dff15, :q] => :out_dff15_q
  port :se => [:out_dff15, :se]
  port :out_dff15_si => [:out_dff15, :si]

  instance :out_dff16, DffS0, SIZE: 1
  port :b16_outmx => [:out_dff16, :din]
  port :clk_enb0 => [:out_dff16, :clk]
  port [:out_dff16, :q] => :b16
  port :se => [:out_dff16, :se]
  port :out_dff16_si => [:out_dff16, :si]

  behavior do
    b16_in1 <= hld_dff_q[31]
    encode0_a_x <= lit(0, width: 1)
    encode0_a_b <= b_in[15..0]
    encode0_b_x <= b_in[15]
    encode0_b_b <= b_in[31..16]
    ckbuf_0_enb_l <= (~mul_step)
    ckbuf_1_enb_l <= (~(head & mul_step))
    hld_dff0_din <= b_in[31]
    hld_dff0_si <= lit(0, width: 1)
    hld_dff_din <= b_in[63..32]
    hld_dff_si <= lit(0, width: 32)
    encode1_a_x <= hld_dff0_q
    encode1_a_b <= hld_dff_q[15..0]
    encode1_b_x <= hld_dff_q[15]
    encode1_b_b <= hld_dff_q[31..16]
    b0_outmx <= out_mux0_dout
    out_mux0_sel <= (~head)
    b1_outmx <= out_mux1_dout
    out_mux1_sel <= (~head)
    b2_outmx <= out_mux2_dout
    out_mux2_sel <= (~head)
    b3_outmx <= out_mux3_dout
    out_mux3_sel <= (~head)
    b4_outmx <= out_mux4_dout
    out_mux4_sel <= (~head)
    b5_outmx <= out_mux5_dout
    out_mux5_sel <= (~head)
    b6_outmx <= out_mux6_dout
    out_mux6_sel <= (~head)
    b7_outmx <= out_mux7_dout
    out_mux7_sel <= (~head)
    b8_outmx <= out_mux8_dout
    out_mux8_sel <= (~head)
    b9_outmx <= out_mux9_dout
    out_mux9_sel <= (~head)
    b10_outmx <= out_mux10_dout
    out_mux10_sel <= (~head)
    b11_outmx <= out_mux11_dout
    out_mux11_sel <= (~head)
    b12_outmx <= out_mux12_dout
    out_mux12_sel <= (~head)
    b13_outmx <= out_mux13_dout
    out_mux13_sel <= (~head)
    b14_outmx <= out_mux14_dout
    out_mux14_sel <= (~head)
    b15_outmx <= out_mux15_dout
    out_mux15_sel <= (~head)
    out_mux16_in0 <= lit(0, width: 1)
    out_mux16_sel <= (~head)
    b0 <= out_dff0_q
    out_dff0_si <= lit(0, width: 3)
    b1 <= out_dff1_q
    out_dff1_si <= lit(0, width: 3)
    b2 <= out_dff2_q
    out_dff2_si <= lit(0, width: 3)
    b3 <= out_dff3_q
    out_dff3_si <= lit(0, width: 3)
    b4 <= out_dff4_q
    out_dff4_si <= lit(0, width: 3)
    b5 <= out_dff5_q
    out_dff5_si <= lit(0, width: 3)
    b6 <= out_dff6_q
    out_dff6_si <= lit(0, width: 3)
    b7 <= out_dff7_q
    out_dff7_si <= lit(0, width: 3)
    b8 <= out_dff8_q
    out_dff8_si <= lit(0, width: 3)
    b9 <= out_dff9_q
    out_dff9_si <= lit(0, width: 3)
    b10 <= out_dff10_q
    out_dff10_si <= lit(0, width: 3)
    b11 <= out_dff11_q
    out_dff11_si <= lit(0, width: 3)
    b12 <= out_dff12_q
    out_dff12_si <= lit(0, width: 3)
    b13 <= out_dff13_q
    out_dff13_si <= lit(0, width: 3)
    b14 <= out_dff14_q
    out_dff14_si <= lit(0, width: 3)
    b15 <= out_dff15_q
    out_dff15_si <= lit(0, width: 3)
    out_dff16_si <= lit(0, width: 1)
    b <= cat(hld_dff_q, hld_dff0_q)
    so <= lit(0, width: 1)
  end
end
