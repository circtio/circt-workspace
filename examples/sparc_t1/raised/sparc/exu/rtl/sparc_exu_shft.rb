# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_shft.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_shft.v:29 (fixed configuration)
class SparcExuShft < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_shft"
  end

  output :shft_alu_shift_out_e, width: 64
  input :ecl_shft_lshift_e_l
  input :ecl_shft_op32_e
  input :ecl_shft_shift4_e, width: 4
  input :ecl_shft_shift1_e, width: 4
  input :byp_alu_rs1_data_e, width: 64
  input :byp_alu_rs2_data_e, width: 2
  input :ecl_shft_enshift_e_l
  input :ecl_shft_extendbit_e
  input :ecl_shft_extend32bit_e_l

  wire :shifter_input, width: 64
  wire :shifter_input_b1, width: 64
  wire :rshifterinput, width: 64
  wire :rshifterinput_b1, width: 64
  wire :lshift16, width: 64
  wire :rshift16, width: 64
  wire :lshift4, width: 64
  wire :rshift4, width: 64
  wire :lshift1, width: 64
  wire :rshift1, width: 64
  wire :lshift16_b1, width: 64
  wire :rshift16_b1, width: 64
  wire :lshift4_b1, width: 64
  wire :rshift4_b1, width: 64
  wire :shft_extendbit_e, width: 48
  wire :shift16_e, width: 4
  wire :shiftby_msb
  wire :extend32bit_e
  wire :mux_shiftout_dout, width: 64
  wire :mux_rshift_extend_dout, width: 32
  wire :mux_rshift_extend_in0, width: 32
  wire :mux_rshift_extend_in1, width: 32
  wire :mux_right16_dout, width: 64
  wire :mux_right16_in0, width: 64
  wire :mux_right16_in1, width: 64
  wire :mux_right16_in2, width: 64
  wire :mux_right16_sel0
  wire :mux_right16_sel1
  wire :mux_right16_sel2
  wire :mux_right16_sel3
  wire :mux_right4_dout, width: 64
  wire :mux_right4_in0, width: 64
  wire :mux_right4_in1, width: 64
  wire :mux_right4_in2, width: 64
  wire :mux_right4_sel0
  wire :mux_right4_sel1
  wire :mux_right4_sel2
  wire :mux_right4_sel3
  wire :mux_right1_dout, width: 64
  wire :mux_right1_in0, width: 64
  wire :mux_right1_in1, width: 64
  wire :mux_right1_in2, width: 64
  wire :mux_right1_sel0
  wire :mux_right1_sel1
  wire :mux_right1_sel2
  wire :mux_right1_sel3
  wire :buf_rshiftin_dout, width: 64
  wire :buf_rshift16_dout, width: 64
  wire :buf_rshift4_dout, width: 64
  wire :mux_left16_dout, width: 64
  wire :mux_left16_in0, width: 64
  wire :mux_left16_in1, width: 64
  wire :mux_left16_in2, width: 64
  wire :mux_left16_sel0
  wire :mux_left16_sel1
  wire :mux_left16_sel2
  wire :mux_left16_sel3
  wire :mux_left4_dout, width: 64
  wire :mux_left4_in0, width: 64
  wire :mux_left4_in1, width: 64
  wire :mux_left4_in2, width: 64
  wire :mux_left4_sel0
  wire :mux_left4_sel1
  wire :mux_left4_sel2
  wire :mux_left4_sel3
  wire :mux_left1_dout, width: 64
  wire :mux_left1_in0, width: 64
  wire :mux_left1_in1, width: 64
  wire :mux_left1_in2, width: 64
  wire :mux_left1_sel0
  wire :mux_left1_sel1
  wire :mux_left1_sel2
  wire :mux_left1_sel3
  wire :buf_lshiftin_dout, width: 64
  wire :buf_lshift16_dout, width: 64
  wire :buf_lshift4_dout, width: 64
  wire :shift16_e_0_0
  wire :shift16_e_1_1
  wire :shift16_e_2_2
  wire :shift16_e_3_3
  wire :rshifterinput_31_0, width: 32

  instance :mux_shiftout, DpMux2es277, SIZE: 64
  port [:mux_shiftout, :dout] => :mux_shiftout_dout
  port :lshift1 => [:mux_shiftout, :in0]
  port :rshift1 => [:mux_shiftout, :in1]
  port :ecl_shft_lshift_e_l => [:mux_shiftout, :sel]

  instance :mux_rshift_extend, DpMux2es, SIZE: 32
  port [:mux_rshift_extend, :dout] => :mux_rshift_extend_dout
  port :mux_rshift_extend_in0 => [:mux_rshift_extend, :in0]
  port :mux_rshift_extend_in1 => [:mux_rshift_extend, :in1]
  port :ecl_shft_op32_e => [:mux_rshift_extend, :sel]

  instance :mux_right16, Mux4ds160, SIZE: 64
  port [:mux_right16, :dout] => :mux_right16_dout
  port :mux_right16_in0 => [:mux_right16, :in0]
  port :mux_right16_in1 => [:mux_right16, :in1]
  port :mux_right16_in2 => [:mux_right16, :in2]
  port :rshifterinput_b1 => [:mux_right16, :in3]
  port :mux_right16_sel0 => [:mux_right16, :sel0]
  port :mux_right16_sel1 => [:mux_right16, :sel1]
  port :mux_right16_sel2 => [:mux_right16, :sel2]
  port :mux_right16_sel3 => [:mux_right16, :sel3]

  instance :mux_right4, Mux4ds160, SIZE: 64
  port [:mux_right4, :dout] => :mux_right4_dout
  port :mux_right4_in0 => [:mux_right4, :in0]
  port :mux_right4_in1 => [:mux_right4, :in1]
  port :mux_right4_in2 => [:mux_right4, :in2]
  port :rshift16_b1 => [:mux_right4, :in3]
  port :mux_right4_sel0 => [:mux_right4, :sel0]
  port :mux_right4_sel1 => [:mux_right4, :sel1]
  port :mux_right4_sel2 => [:mux_right4, :sel2]
  port :mux_right4_sel3 => [:mux_right4, :sel3]

  instance :mux_right1, Mux4ds160, SIZE: 64
  port [:mux_right1, :dout] => :mux_right1_dout
  port :mux_right1_in0 => [:mux_right1, :in0]
  port :mux_right1_in1 => [:mux_right1, :in1]
  port :mux_right1_in2 => [:mux_right1, :in2]
  port :rshift4_b1 => [:mux_right1, :in3]
  port :mux_right1_sel0 => [:mux_right1, :sel0]
  port :mux_right1_sel1 => [:mux_right1, :sel1]
  port :mux_right1_sel2 => [:mux_right1, :sel2]
  port :mux_right1_sel3 => [:mux_right1, :sel3]

  instance :buf_rshiftin, DpBuffer338, SIZE: 64
  port [:buf_rshiftin, :dout] => :buf_rshiftin_dout
  port :rshifterinput => [:buf_rshiftin, :_in]

  instance :buf_rshift16, DpBuffer338, SIZE: 64
  port [:buf_rshift16, :dout] => :buf_rshift16_dout
  port :rshift16 => [:buf_rshift16, :_in]

  instance :buf_rshift4, DpBuffer338, SIZE: 64
  port [:buf_rshift4, :dout] => :buf_rshift4_dout
  port :rshift4 => [:buf_rshift4, :_in]

  instance :mux_left16, Mux4ds160, SIZE: 64
  port [:mux_left16, :dout] => :mux_left16_dout
  port :mux_left16_in0 => [:mux_left16, :in0]
  port :mux_left16_in1 => [:mux_left16, :in1]
  port :mux_left16_in2 => [:mux_left16, :in2]
  port :shifter_input_b1 => [:mux_left16, :in3]
  port :mux_left16_sel0 => [:mux_left16, :sel0]
  port :mux_left16_sel1 => [:mux_left16, :sel1]
  port :mux_left16_sel2 => [:mux_left16, :sel2]
  port :mux_left16_sel3 => [:mux_left16, :sel3]

  instance :mux_left4, Mux4ds160, SIZE: 64
  port [:mux_left4, :dout] => :mux_left4_dout
  port :mux_left4_in0 => [:mux_left4, :in0]
  port :mux_left4_in1 => [:mux_left4, :in1]
  port :mux_left4_in2 => [:mux_left4, :in2]
  port :lshift16_b1 => [:mux_left4, :in3]
  port :mux_left4_sel0 => [:mux_left4, :sel0]
  port :mux_left4_sel1 => [:mux_left4, :sel1]
  port :mux_left4_sel2 => [:mux_left4, :sel2]
  port :mux_left4_sel3 => [:mux_left4, :sel3]

  instance :mux_left1, Mux4ds160, SIZE: 64
  port [:mux_left1, :dout] => :mux_left1_dout
  port :mux_left1_in0 => [:mux_left1, :in0]
  port :mux_left1_in1 => [:mux_left1, :in1]
  port :mux_left1_in2 => [:mux_left1, :in2]
  port :lshift4_b1 => [:mux_left1, :in3]
  port :mux_left1_sel0 => [:mux_left1, :sel0]
  port :mux_left1_sel1 => [:mux_left1, :sel1]
  port :mux_left1_sel2 => [:mux_left1, :sel2]
  port :mux_left1_sel3 => [:mux_left1, :sel3]

  instance :buf_lshiftin, DpBuffer338, SIZE: 64
  port [:buf_lshiftin, :dout] => :buf_lshiftin_dout
  port :shifter_input => [:buf_lshiftin, :_in]

  instance :buf_lshift16, DpBuffer338, SIZE: 64
  port [:buf_lshift16, :dout] => :buf_lshift16_dout
  port :lshift16 => [:buf_lshift16, :_in]

  instance :buf_lshift4, DpBuffer338, SIZE: 64
  port [:buf_lshift4, :dout] => :buf_lshift4_dout
  port :lshift4 => [:buf_lshift4, :_in]

  behavior do
    shiftby_msb <= (byp_alu_rs2_data_e[1] & (~ecl_shft_op32_e))
    shifter_input <= (byp_alu_rs1_data_e & (~ecl_shft_enshift_e_l).replicate(64))
    extend32bit_e <= (~ecl_shft_extend32bit_e_l)
    shft_extendbit_e <= ecl_shft_extendbit_e.replicate(48)
    shft_alu_shift_out_e <= mux_shiftout_dout
    mux_rshift_extend_in0 <= byp_alu_rs1_data_e[63..32]
    mux_rshift_extend_in1 <= extend32bit_e.replicate(32)
    rshift16 <= mux_right16_dout
    mux_right16_in0 <= cat(shft_extendbit_e, rshifterinput_b1[63..48])
    mux_right16_in1 <= cat(shft_extendbit_e[47..16], rshifterinput_b1[63..32])
    mux_right16_in2 <= cat(shft_extendbit_e[47..32], rshifterinput_b1[63..16])
    mux_right16_sel0 <= shift16_e_3_3
    mux_right16_sel1 <= shift16_e_2_2
    mux_right16_sel2 <= shift16_e_1_1
    mux_right16_sel3 <= shift16_e_0_0
    rshift4 <= mux_right4_dout
    mux_right4_in0 <= cat(shft_extendbit_e[47..36], rshift16_b1[63..12])
    mux_right4_in1 <= cat(shft_extendbit_e[47..40], rshift16_b1[63..8])
    mux_right4_in2 <= cat(shft_extendbit_e[47..44], rshift16_b1[63..4])
    mux_right4_sel0 <= ecl_shft_shift4_e[3]
    mux_right4_sel1 <= ecl_shft_shift4_e[2]
    mux_right4_sel2 <= ecl_shft_shift4_e[1]
    mux_right4_sel3 <= ecl_shft_shift4_e[0]
    rshift1 <= mux_right1_dout
    mux_right1_in0 <= cat(shft_extendbit_e[47..45], rshift4_b1[63..3])
    mux_right1_in1 <= cat(shft_extendbit_e[47..46], rshift4_b1[63..2])
    mux_right1_in2 <= cat(shft_extendbit_e[47], rshift4_b1[63..1])
    mux_right1_sel0 <= ecl_shft_shift1_e[3]
    mux_right1_sel1 <= ecl_shft_shift1_e[2]
    mux_right1_sel2 <= ecl_shft_shift1_e[1]
    mux_right1_sel3 <= ecl_shft_shift1_e[0]
    rshifterinput_b1 <= buf_rshiftin_dout
    rshift16_b1 <= buf_rshift16_dout
    rshift4_b1 <= buf_rshift4_dout
    lshift16 <= mux_left16_dout
    mux_left16_in0 <= cat(shifter_input_b1[15..0], lit(0, width: 1).replicate(48))
    mux_left16_in1 <= cat(shifter_input_b1[31..0], lit(0, width: 1).replicate(32))
    mux_left16_in2 <= cat(shifter_input_b1[47..0], lit(0, width: 1).replicate(16))
    mux_left16_sel0 <= shift16_e_3_3
    mux_left16_sel1 <= shift16_e_2_2
    mux_left16_sel2 <= shift16_e_1_1
    mux_left16_sel3 <= shift16_e_0_0
    lshift4 <= mux_left4_dout
    mux_left4_in0 <= cat(lshift16_b1[51..0], lit(0, width: 1).replicate(12))
    mux_left4_in1 <= cat(lshift16_b1[55..0], lit(0, width: 1).replicate(8))
    mux_left4_in2 <= cat(lshift16_b1[59..0], lit(0, width: 1).replicate(4))
    mux_left4_sel0 <= ecl_shft_shift4_e[3]
    mux_left4_sel1 <= ecl_shft_shift4_e[2]
    mux_left4_sel2 <= ecl_shft_shift4_e[1]
    mux_left4_sel3 <= ecl_shft_shift4_e[0]
    lshift1 <= mux_left1_dout
    mux_left1_in0 <= cat(lshift4_b1[60..0], lit(0, width: 1).replicate(3))
    mux_left1_in1 <= cat(lshift4_b1[61..0], lit(0, width: 1).replicate(2))
    mux_left1_in2 <= cat(lshift4_b1[62..0], lit(0, width: 1).replicate(1))
    mux_left1_sel0 <= ecl_shft_shift1_e[3]
    mux_left1_sel1 <= ecl_shft_shift1_e[2]
    mux_left1_sel2 <= ecl_shft_shift1_e[1]
    mux_left1_sel3 <= ecl_shft_shift1_e[0]
    shifter_input_b1 <= buf_lshiftin_dout
    lshift16_b1 <= buf_lshift16_dout
    lshift4_b1 <= buf_lshift4_dout
    shift16_e_0_0 <= ((~shiftby_msb) & (~byp_alu_rs2_data_e[0]))
    shift16_e_1_1 <= ((~shiftby_msb) & byp_alu_rs2_data_e[0])
    shift16_e_2_2 <= (shiftby_msb & (~byp_alu_rs2_data_e[0]))
    shift16_e_3_3 <= (shiftby_msb & byp_alu_rs2_data_e[0])
    shift16_e <= cat(shift16_e_3_3, shift16_e_2_2, shift16_e_1_1, shift16_e_0_0)
    rshifterinput_31_0 <= shifter_input[31..0]
    rshifterinput <= cat(mux_rshift_extend_dout, rshifterinput_31_0)
  end
end
