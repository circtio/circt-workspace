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

# design/sys/iop/pr_macro/rtl/mul64.v:111 (fixed configuration)
class Mul64 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mul64"
  end

  input :rs1_l, width: 64
  input :rs2, width: 64
  input :valid
  input :areg, width: 97
  input :accreg, width: 7
  input :x2
  output :out, width: 136
  input :rclk
  input :si
  output :so
  input :se
  input :mul_rst_l
  input :mul_step

  wire :cyc1
  wire :cyc2
  wire :cyc3
  wire :b0, width: 3
  wire :b1, width: 3
  wire :b2, width: 3
  wire :b3, width: 3
  wire :b4, width: 3
  wire :b5, width: 3
  wire :b6, width: 3
  wire :b7, width: 3
  wire :b8, width: 3
  wire :b9, width: 3
  wire :b10, width: 3
  wire :b11, width: 3
  wire :b12, width: 3
  wire :b13, width: 3
  wire :b14, width: 3
  wire :b15, width: 3
  wire :b16
  wire :op1_l, width: 64
  wire :op1, width: 64
  wire :a0sum, width: 82
  wire :a1sum, width: 82
  wire :a0s, width: 82
  wire :a1s, width: 82
  wire :a0cout, width: 78
  wire :a1cout, width: 78
  wire :a0c, width: 78
  wire :a1c, width: 78
  wire :pcoutx2
  wire :psumx2
  wire :x2_c1
  wire :x2_c2
  wire :x2_c3
  wire :x2_c2c3
  wire :psum, width: 99
  wire :pcout, width: 99
  wire :pcout_in, width: 69
  wire :pc, width: 69
  wire :psum_in, width: 68
  wire :ps, width: 68
  wire :ary2_cout, width: 97
  wire :addin_cout, width: 97
  wire :ary2_sum, width: 98
  wire :addin_sum, width: 98
  wire :add_cin
  wire :addin_cin
  wire :add_co31
  wire :add_co96
  wire :addout, width: 104
  wire :clk_enb0
  wire :clk_enb1
  wire :rst
  wire :clk
  wire :tm_l
  wire :ckbuf_0_enb_l
  wire :cyc1_dff_si
  wire :cyc2_dff_si
  wire :cyc3_dff_si
  wire :x2c1_dff_si
  wire :x2c2_dff_si
  wire :x2c3_dff_si
  wire :ckbuf_1_enb_l
  wire :ffrs1_q, width: 64
  wire :ffrs1_si, width: 64
  wire :booth_si
  wire :ary1_a0_cout, width: 78
  wire :ary1_a0_sum, width: 82
  wire :ary1_a0_b8, width: 3
  wire :ary1_a0_bot
  wire :a0cot_dff_q, width: 78
  wire :a0cot_dff_si, width: 78
  wire :a0sum_dff_q, width: 82
  wire :a0sum_dff_si, width: 82
  wire :ary1_a1_cout, width: 78
  wire :ary1_a1_sum, width: 82
  wire :ary1_a1_b8, width: 3
  wire :ary1_a1_head
  wire :a1cot_dff_q, width: 78
  wire :a1cot_dff_si, width: 78
  wire :a1sum_dff_q, width: 82
  wire :a1sum_dff_si, width: 82
  wire :array2_pcout, width: 99
  wire :array2_psum, width: 99
  wire :ary2_cmux_dout, width: 97
  wire :ary2_cmux_in0, width: 97
  wire :ary2_cmux_in1, width: 97
  wire :a2cot_dff_q, width: 97
  wire :a2cot_dff_si, width: 97
  wire :ary2_smux_dout, width: 98
  wire :ary2_smux_in0, width: 98
  wire :ary2_smux_in1, width: 98
  wire :a2sum_dff_q, width: 98
  wire :a2sum_dff_si, width: 98
  wire :psum_dff_q, width: 68
  wire :psum_dff_si, width: 68
  wire :pcout_dff_q, width: 69
  wire :pcout_dff_si, width: 69
  wire :co31_dff_si
  wire :out_dff_q, width: 104
  wire :out_dff_si, width: 104
  wire :pip_dff_din, width: 32
  wire :pip_dff_q, width: 32
  wire :pip_dff_si, width: 32
  wire :psum_in_0_0
  wire :psum_in_67_1, width: 67
  wire :pcout_in_0_0
  wire :pcout_in_68_1, width: 68
  wire :addout_31_0, width: 32
  wire :addout_96_32, width: 65
  wire :addout_103_97, width: 7

  instance :ckbuf_0, ClkenBuf
  port [:ckbuf_0, :clk] => :clk_enb0
  port :clk => [:ckbuf_0, :rclk]
  port :ckbuf_0_enb_l => [:ckbuf_0, :enb_l]
  port :tm_l => [:ckbuf_0, :tmb_l]

  instance :cyc1_dff, DffrS246, SIZE: 1
  port :valid => [:cyc1_dff, :din]
  port :clk_enb0 => [:cyc1_dff, :clk]
  port :rst => [:cyc1_dff, :rst]
  port [:cyc1_dff, :q] => :cyc1
  port :se => [:cyc1_dff, :se]
  port :cyc1_dff_si => [:cyc1_dff, :si]

  instance :cyc2_dff, DffrS246, SIZE: 1
  port :cyc1 => [:cyc2_dff, :din]
  port :clk_enb0 => [:cyc2_dff, :clk]
  port :rst => [:cyc2_dff, :rst]
  port [:cyc2_dff, :q] => :cyc2
  port :se => [:cyc2_dff, :se]
  port :cyc2_dff_si => [:cyc2_dff, :si]

  instance :cyc3_dff, DffrS246, SIZE: 1
  port :cyc2 => [:cyc3_dff, :din]
  port :clk_enb0 => [:cyc3_dff, :clk]
  port :rst => [:cyc3_dff, :rst]
  port [:cyc3_dff, :q] => :cyc3
  port :se => [:cyc3_dff, :se]
  port :cyc3_dff_si => [:cyc3_dff, :si]

  instance :x2c1_dff, DffrS246, SIZE: 1
  port :x2 => [:x2c1_dff, :din]
  port :clk_enb0 => [:x2c1_dff, :clk]
  port :rst => [:x2c1_dff, :rst]
  port [:x2c1_dff, :q] => :x2_c1
  port :se => [:x2c1_dff, :se]
  port :x2c1_dff_si => [:x2c1_dff, :si]

  instance :x2c2_dff, DffrS246, SIZE: 1
  port :x2_c1 => [:x2c2_dff, :din]
  port :clk_enb0 => [:x2c2_dff, :clk]
  port :rst => [:x2c2_dff, :rst]
  port [:x2c2_dff, :q] => :x2_c2
  port :se => [:x2c2_dff, :se]
  port :x2c2_dff_si => [:x2c2_dff, :si]

  instance :x2c3_dff, DffrS246, SIZE: 1
  port :x2_c2 => [:x2c3_dff, :din]
  port :clk_enb0 => [:x2c3_dff, :clk]
  port :rst => [:x2c3_dff, :rst]
  port [:x2c3_dff, :q] => :x2_c3
  port :se => [:x2c3_dff, :se]
  port :x2c3_dff_si => [:x2c3_dff, :si]

  instance :ckbuf_1, ClkenBuf
  port [:ckbuf_1, :clk] => :clk_enb1
  port :clk => [:ckbuf_1, :rclk]
  port :ckbuf_1_enb_l => [:ckbuf_1, :enb_l]
  port :tm_l => [:ckbuf_1, :tmb_l]

  instance :ffrs1, DffS79, SIZE: 64
  port :rs1_l => [:ffrs1, :din]
  port :clk_enb1 => [:ffrs1, :clk]
  port [:ffrs1, :q] => :ffrs1_q
  port :se => [:ffrs1, :se]
  port :ffrs1_si => [:ffrs1, :si]

  instance :booth, MulBooth
  port :valid => [:booth, :head]
  port :rs2 => [:booth, :b_in]
  port [:booth, :b0] => :b0
  port [:booth, :b1] => :b1
  port [:booth, :b2] => :b2
  port [:booth, :b3] => :b3
  port [:booth, :b4] => :b4
  port [:booth, :b5] => :b5
  port [:booth, :b6] => :b6
  port [:booth, :b7] => :b7
  port [:booth, :b8] => :b8
  port [:booth, :b9] => :b9
  port [:booth, :b10] => :b10
  port [:booth, :b11] => :b11
  port [:booth, :b12] => :b12
  port [:booth, :b13] => :b13
  port [:booth, :b14] => :b14
  port [:booth, :b15] => :b15
  port [:booth, :b16] => :b16
  port :clk => [:booth, :clk]
  port :se => [:booth, :se]
  port :booth_si => [:booth, :si]
  port :mul_step => [:booth, :mul_step]
  port :tm_l => [:booth, :tm_l]

  instance :ary1_a0, MulArray1
  port [:ary1_a0, :cout] => :ary1_a0_cout
  port [:ary1_a0, :sum] => :ary1_a0_sum
  port :op1 => [:ary1_a0, :a]
  port :b0 => [:ary1_a0, :b0]
  port :b1 => [:ary1_a0, :b1]
  port :b2 => [:ary1_a0, :b2]
  port :b3 => [:ary1_a0, :b3]
  port :b4 => [:ary1_a0, :b4]
  port :b5 => [:ary1_a0, :b5]
  port :b6 => [:ary1_a0, :b6]
  port :b7 => [:ary1_a0, :b7]
  port :ary1_a0_b8 => [:ary1_a0, :b8]
  port :ary1_a0_bot => [:ary1_a0, :bot]
  port :cyc1 => [:ary1_a0, :head]

  instance :a0cot_dff, DffS68, SIZE: 78
  port :a0cout => [:a0cot_dff, :din]
  port :clk_enb0 => [:a0cot_dff, :clk]
  port [:a0cot_dff, :q] => :a0cot_dff_q
  port :se => [:a0cot_dff, :se]
  port :a0cot_dff_si => [:a0cot_dff, :si]

  instance :a0sum_dff, DffS415, SIZE: 82
  port :a0sum => [:a0sum_dff, :din]
  port :clk_enb0 => [:a0sum_dff, :clk]
  port [:a0sum_dff, :q] => :a0sum_dff_q
  port :se => [:a0sum_dff, :se]
  port :a0sum_dff_si => [:a0sum_dff, :si]

  instance :ary1_a1, MulArray1
  port [:ary1_a1, :cout] => :ary1_a1_cout
  port [:ary1_a1, :sum] => :ary1_a1_sum
  port :op1 => [:ary1_a1, :a]
  port :b8 => [:ary1_a1, :b0]
  port :b9 => [:ary1_a1, :b1]
  port :b10 => [:ary1_a1, :b2]
  port :b11 => [:ary1_a1, :b3]
  port :b12 => [:ary1_a1, :b4]
  port :b13 => [:ary1_a1, :b5]
  port :b14 => [:ary1_a1, :b6]
  port :b15 => [:ary1_a1, :b7]
  port :ary1_a1_b8 => [:ary1_a1, :b8]
  port :cyc2 => [:ary1_a1, :bot]
  port :ary1_a1_head => [:ary1_a1, :head]

  instance :a1cot_dff, DffS68, SIZE: 78
  port :a1cout => [:a1cot_dff, :din]
  port :clk_enb0 => [:a1cot_dff, :clk]
  port [:a1cot_dff, :q] => :a1cot_dff_q
  port :se => [:a1cot_dff, :se]
  port :a1cot_dff_si => [:a1cot_dff, :si]

  instance :a1sum_dff, DffS415, SIZE: 82
  port :a1sum => [:a1sum_dff, :din]
  port :clk_enb0 => [:a1sum_dff, :clk]
  port [:a1sum_dff, :q] => :a1sum_dff_q
  port :se => [:a1sum_dff, :se]
  port :a1sum_dff_si => [:a1sum_dff, :si]

  instance :array2, MulArray2
  port [:array2, :pcout] => :array2_pcout
  port [:array2, :pcoutx2] => :pcoutx2
  port [:array2, :psum] => :array2_psum
  port [:array2, :psumx2] => :psumx2
  port :a0c => [:array2, :a0c]
  port :a0s => [:array2, :a0s]
  port :a1c => [:array2, :a1c]
  port :a1s => [:array2, :a1s]
  port :areg => [:array2, :areg]
  port :cyc3 => [:array2, :bot]
  port :pc => [:array2, :pc]
  port :ps => [:array2, :ps]
  port :x2_c2c3 => [:array2, :x2]

  instance :ary2_cmux, DpMux2es416, SIZE: 97
  port [:ary2_cmux, :dout] => :ary2_cmux_dout
  port :ary2_cmux_in0 => [:ary2_cmux, :in0]
  port :ary2_cmux_in1 => [:ary2_cmux, :in1]
  port :x2_c2c3 => [:ary2_cmux, :sel]

  instance :a2cot_dff, DffS417, SIZE: 97
  port :ary2_cout => [:a2cot_dff, :din]
  port :clk_enb0 => [:a2cot_dff, :clk]
  port [:a2cot_dff, :q] => :a2cot_dff_q
  port :se => [:a2cot_dff, :se]
  port :a2cot_dff_si => [:a2cot_dff, :si]

  instance :ary2_smux, DpMux2es418, SIZE: 98
  port [:ary2_smux, :dout] => :ary2_smux_dout
  port :ary2_smux_in0 => [:ary2_smux, :in0]
  port :ary2_smux_in1 => [:ary2_smux, :in1]
  port :x2_c2c3 => [:ary2_smux, :sel]

  instance :a2sum_dff, DffS419, SIZE: 98
  port :ary2_sum => [:a2sum_dff, :din]
  port :clk_enb0 => [:a2sum_dff, :clk]
  port [:a2sum_dff, :q] => :a2sum_dff_q
  port :se => [:a2sum_dff, :se]
  port :a2sum_dff_si => [:a2sum_dff, :si]

  instance :psum_dff, DffS420, SIZE: 68
  port :psum_in => [:psum_dff, :din]
  port :clk_enb0 => [:psum_dff, :clk]
  port [:psum_dff, :q] => :psum_dff_q
  port :se => [:psum_dff, :se]
  port :psum_dff_si => [:psum_dff, :si]

  instance :pcout_dff, DffS421, SIZE: 69
  port :pcout_in => [:pcout_dff, :din]
  port :clk_enb0 => [:pcout_dff, :clk]
  port [:pcout_dff, :q] => :pcout_dff_q
  port :se => [:pcout_dff, :se]
  port :pcout_dff_si => [:pcout_dff, :si]

  instance :co31_dff, DffS0, SIZE: 1
  port :add_cin => [:co31_dff, :din]
  port :clk_enb0 => [:co31_dff, :clk]
  port [:co31_dff, :q] => :addin_cin
  port :se => [:co31_dff, :se]
  port :co31_dff_si => [:co31_dff, :si]

  instance :out_dff, DffS422, SIZE: 104
  port :addout => [:out_dff, :din]
  port :clk_enb0 => [:out_dff, :clk]
  port [:out_dff, :q] => :out_dff_q
  port :se => [:out_dff, :se]
  port :out_dff_si => [:out_dff, :si]

  instance :pip_dff, DffS3, SIZE: 32
  port :pip_dff_din => [:pip_dff, :din]
  port :clk_enb0 => [:pip_dff, :clk]
  port [:pip_dff, :q] => :pip_dff_q
  port :se => [:pip_dff, :se]
  port :pip_dff_si => [:pip_dff, :si]

  behavior do
    clk <= rclk
    rst <= (~mul_rst_l)
    tm_l <= (~se)
    x2_c2c3 <= (x2_c2 | x2_c3)
    op1 <= (~op1_l)
    add_cin <= (add_co31 & cyc3)
    _add_co31_1 = (cat(lit(0, width: 1), addin_sum[31..0]) + cat(lit(0, width: 1), addin_cout[30..0], addin_cin)).resize(33)
    add_co31 <= _add_co31_1[32]
    _add_co96_2 = ((addin_sum[97..32] + addin_cout[96..31]).resize(66) + cat(lit(0, width: 65), add_co31)).resize(66)
    add_co96 <= _add_co96_2[65]
    ckbuf_0_enb_l <= (~mul_step)
    cyc1_dff_si <= lit(0, width: 1)
    cyc2_dff_si <= lit(0, width: 1)
    cyc3_dff_si <= lit(0, width: 1)
    x2c1_dff_si <= lit(0, width: 1)
    x2c2_dff_si <= lit(0, width: 1)
    x2c3_dff_si <= lit(0, width: 1)
    ckbuf_1_enb_l <= (~(valid & mul_step))
    op1_l <= ffrs1_q
    ffrs1_si <= lit(0, width: 64)
    booth_si <= lit(0, width: 1)
    a0cout <= ary1_a0_cout
    a0sum <= ary1_a0_sum
    ary1_a0_b8 <= lit(0, width: 3)
    ary1_a0_bot <= lit(0, width: 1)
    a0c <= a0cot_dff_q
    a0cot_dff_si <= lit(0, width: 78)
    a0s <= a0sum_dff_q
    a0sum_dff_si <= lit(0, width: 82)
    a1cout <= ary1_a1_cout
    a1sum <= ary1_a1_sum
    ary1_a1_b8 <= cat(lit(0, width: 1), b16, lit(0, width: 1))
    ary1_a1_head <= lit(0, width: 1)
    a1c <= a1cot_dff_q
    a1cot_dff_si <= lit(0, width: 78)
    a1s <= a1sum_dff_q
    a1sum_dff_si <= lit(0, width: 82)
    pcout <= array2_pcout
    psum <= array2_psum
    ary2_cout <= ary2_cmux_dout
    ary2_cmux_in0 <= pcout[96..0]
    ary2_cmux_in1 <= cat(pcout[95..0], pcoutx2)
    addin_cout <= a2cot_dff_q
    a2cot_dff_si <= lit(0, width: 97)
    ary2_sum <= ary2_smux_dout
    ary2_smux_in0 <= psum[97..0]
    ary2_smux_in1 <= cat(psum[96..0], psumx2)
    addin_sum <= a2sum_dff_q
    a2sum_dff_si <= lit(0, width: 98)
    ps <= psum_dff_q
    psum_dff_si <= lit(0, width: 68)
    pc <= pcout_dff_q
    pcout_dff_si <= lit(0, width: 69)
    co31_dff_si <= lit(0, width: 1)
    out_dff_si <= lit(0, width: 104)
    pip_dff_din <= out_dff_q[31..0]
    pip_dff_si <= lit(0, width: 32)
    psum_in_0_0 <= (psum[31] & x2_c2)
    psum_in_67_1 <= (psum[98..32] & cyc2.replicate(67))
    psum_in <= cat(psum_in_67_1, psum_in_0_0)
    pcout_in_0_0 <= (pcout[30] & x2_c2)
    pcout_in_68_1 <= (pcout[98..31] & cyc2.replicate(68))
    pcout_in <= cat(pcout_in_68_1, pcout_in_0_0)
    addout_31_0 <= _add_co31_1[31..0]
    addout_96_32 <= _add_co96_2[64..0]
    addout_103_97 <= (accreg + cat(lit(0, width: 6), add_co96)).resize(7)
    addout <= cat(addout_103_97, addout_96_32, addout_31_0)
    out <= cat(out_dff_q, pip_dff_q)
    so <= lit(0, width: 1)
  end
end
