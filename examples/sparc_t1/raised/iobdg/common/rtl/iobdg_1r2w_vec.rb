# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_1r2w_vec.v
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

# design/sys/iop/iobdg/common/rtl/iobdg_1r2w_vec.v:40 (fixed configuration)
class Iobdg1r2wVec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_1r2w_vec"
  end

  output :dout
  output :dout_vec, width: 32
  input :clk
  input :rst_l
  input :tx_en
  input :rd_a, width: 5
  input :wr1_a, width: 5
  input :wr2_a, width: 5
  input :din1
  input :din2
  input :wen1
  input :wen2

  wire :wr1_a_d1, width: 5
  wire :wr2_a_d1, width: 5
  wire :din1_d1
  wire :din2_d1
  wire :wen1_d1
  wire :wen2_d1
  wire :wr1_a_dec_d1, width: 32
  wire :wr2_a_dec_d1, width: 32
  wire :wen1_dec_d1, width: 32
  wire :wen2_dec_d1, width: 32
  wire :vec, width: 32
  wire :vec_next, width: 32
  wire :rd_a_d1, width: 5
  wire :rd_a_dec_d1, width: 32
  wire :i, width: 32

  instance :wr1_a_d1_ff, DffNs45, SIZE: 5
  port :wr1_a => [:wr1_a_d1_ff, :din]
  port :clk => [:wr1_a_d1_ff, :clk]
  port [:wr1_a_d1_ff, :q] => :wr1_a_d1

  instance :wr2_a_d1_ff, DffNs45, SIZE: 5
  port :wr2_a => [:wr2_a_d1_ff, :din]
  port :clk => [:wr2_a_d1_ff, :clk]
  port [:wr2_a_d1_ff, :q] => :wr2_a_d1

  instance :din1_d1_ff, DffNs, SIZE: 1
  port :din1 => [:din1_d1_ff, :din]
  port :clk => [:din1_d1_ff, :clk]
  port [:din1_d1_ff, :q] => :din1_d1

  instance :din2_d1_ff, DffNs, SIZE: 1
  port :din2 => [:din2_d1_ff, :din]
  port :clk => [:din2_d1_ff, :clk]
  port [:din2_d1_ff, :q] => :din2_d1

  instance :wen1_d1_ff, DffNs, SIZE: 1
  port :wen1 => [:wen1_d1_ff, :din]
  port :clk => [:wen1_d1_ff, :clk]
  port [:wen1_d1_ff, :q] => :wen1_d1

  instance :wen2_d1_ff, DffNs, SIZE: 1
  port :wen2 => [:wen2_d1_ff, :din]
  port :clk => [:wen2_d1_ff, :clk]
  port [:wen2_d1_ff, :q] => :wen2_d1

  instance :vec_ff, DffNs47, SIZE: 32
  port :vec_next => [:vec_ff, :din]
  port :clk => [:vec_ff, :clk]
  port [:vec_ff, :q] => :vec

  instance :dout_vec_ff, DffeNs11, SIZE: 32
  port :vec => [:dout_vec_ff, :din]
  port :tx_en => [:dout_vec_ff, :en]
  port :clk => [:dout_vec_ff, :clk]
  port [:dout_vec_ff, :q] => :dout_vec

  instance :rd_a_d1_ff, DffNs45, SIZE: 5
  port :rd_a => [:rd_a_d1_ff, :din]
  port :clk => [:rd_a_d1_ff, :clk]
  port [:rd_a_d1_ff, :q] => :rd_a_d1

  behavior do
    wr1_a_dec_d1 <= (lit(1, width: 32) << wr1_a_d1)
    wr2_a_dec_d1 <= (lit(1, width: 32) << wr2_a_d1)
    wen1_dec_d1 <= (wen1_d1.replicate(32) & wr1_a_dec_d1)
    wen2_dec_d1 <= (wen2_d1.replicate(32) & wr2_a_dec_d1)
    _vec_next_1 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[31], din1_d1, mux(wen2_dec_d1[31], din2_d1, vec[31])))
    _vec_next_2 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[0], din1_d1, mux(wen2_dec_d1[0], din2_d1, vec[0])))
    _vec_next_3 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[1], din1_d1, mux(wen2_dec_d1[1], din2_d1, vec[1])))
    _vec_next_4 = cat(
      cat(lit(0, width: 31), _vec_next_2)[31..2], _vec_next_3, cat(lit(0, width: 31), _vec_next_2)[0]
    )
    _vec_next_5 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[2], din1_d1, mux(wen2_dec_d1[2], din2_d1, vec[2])))
    _vec_next_6 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[3], din1_d1, mux(wen2_dec_d1[3], din2_d1, vec[3])))
    _vec_next_7 = cat(
      cat(_vec_next_4[31..3], _vec_next_5, _vec_next_4[1..0])[31..4], _vec_next_6,
      cat(_vec_next_4[31..3], _vec_next_5, _vec_next_4[1..0])[2..0]
    )
    _vec_next_8 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[4], din1_d1, mux(wen2_dec_d1[4], din2_d1, vec[4])))
    _vec_next_9 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[5], din1_d1, mux(wen2_dec_d1[5], din2_d1, vec[5])))
    _vec_next_10 = cat(
      cat(_vec_next_7[31..5], _vec_next_8, _vec_next_7[3..0])[31..6], _vec_next_9,
      cat(_vec_next_7[31..5], _vec_next_8, _vec_next_7[3..0])[4..0]
    )
    _vec_next_11 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[6], din1_d1, mux(wen2_dec_d1[6], din2_d1, vec[6])))
    _vec_next_12 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[7], din1_d1, mux(wen2_dec_d1[7], din2_d1, vec[7])))
    _vec_next_13 = cat(
      cat(_vec_next_10[31..7], _vec_next_11, _vec_next_10[5..0])[31..8], _vec_next_12,
      cat(_vec_next_10[31..7], _vec_next_11, _vec_next_10[5..0])[6..0]
    )
    _vec_next_14 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[8], din1_d1, mux(wen2_dec_d1[8], din2_d1, vec[8])))
    _vec_next_15 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[9], din1_d1, mux(wen2_dec_d1[9], din2_d1, vec[9])))
    _vec_next_16 = cat(
      cat(_vec_next_13[31..9], _vec_next_14, _vec_next_13[7..0])[31..10], _vec_next_15,
      cat(_vec_next_13[31..9], _vec_next_14, _vec_next_13[7..0])[8..0]
    )
    _vec_next_17 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[10], din1_d1, mux(wen2_dec_d1[10], din2_d1, vec[10])))
    _vec_next_18 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[11], din1_d1, mux(wen2_dec_d1[11], din2_d1, vec[11])))
    _vec_next_19 = cat(
      cat(_vec_next_16[31..11], _vec_next_17, _vec_next_16[9..0])[31..12], _vec_next_18,
      cat(_vec_next_16[31..11], _vec_next_17, _vec_next_16[9..0])[10..0]
    )
    _vec_next_20 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[12], din1_d1, mux(wen2_dec_d1[12], din2_d1, vec[12])))
    _vec_next_21 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[13], din1_d1, mux(wen2_dec_d1[13], din2_d1, vec[13])))
    _vec_next_22 = cat(
      cat(_vec_next_19[31..13], _vec_next_20, _vec_next_19[11..0])[31..14], _vec_next_21,
      cat(_vec_next_19[31..13], _vec_next_20, _vec_next_19[11..0])[12..0]
    )
    _vec_next_23 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[14], din1_d1, mux(wen2_dec_d1[14], din2_d1, vec[14])))
    _vec_next_24 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[15], din1_d1, mux(wen2_dec_d1[15], din2_d1, vec[15])))
    _vec_next_25 = cat(
      cat(_vec_next_22[31..15], _vec_next_23, _vec_next_22[13..0])[31..16], _vec_next_24,
      cat(_vec_next_22[31..15], _vec_next_23, _vec_next_22[13..0])[14..0]
    )
    _vec_next_26 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[16], din1_d1, mux(wen2_dec_d1[16], din2_d1, vec[16])))
    _vec_next_27 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[17], din1_d1, mux(wen2_dec_d1[17], din2_d1, vec[17])))
    _vec_next_28 = cat(
      cat(_vec_next_25[31..17], _vec_next_26, _vec_next_25[15..0])[31..18], _vec_next_27,
      cat(_vec_next_25[31..17], _vec_next_26, _vec_next_25[15..0])[16..0]
    )
    _vec_next_29 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[18], din1_d1, mux(wen2_dec_d1[18], din2_d1, vec[18])))
    _vec_next_30 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[19], din1_d1, mux(wen2_dec_d1[19], din2_d1, vec[19])))
    _vec_next_31 = cat(
      cat(_vec_next_28[31..19], _vec_next_29, _vec_next_28[17..0])[31..20], _vec_next_30,
      cat(_vec_next_28[31..19], _vec_next_29, _vec_next_28[17..0])[18..0]
    )
    _vec_next_32 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[20], din1_d1, mux(wen2_dec_d1[20], din2_d1, vec[20])))
    _vec_next_33 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[21], din1_d1, mux(wen2_dec_d1[21], din2_d1, vec[21])))
    _vec_next_34 = cat(
      cat(_vec_next_31[31..21], _vec_next_32, _vec_next_31[19..0])[31..22], _vec_next_33,
      cat(_vec_next_31[31..21], _vec_next_32, _vec_next_31[19..0])[20..0]
    )
    _vec_next_35 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[22], din1_d1, mux(wen2_dec_d1[22], din2_d1, vec[22])))
    _vec_next_36 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[23], din1_d1, mux(wen2_dec_d1[23], din2_d1, vec[23])))
    _vec_next_37 = cat(
      cat(_vec_next_34[31..23], _vec_next_35, _vec_next_34[21..0])[31..24], _vec_next_36,
      cat(_vec_next_34[31..23], _vec_next_35, _vec_next_34[21..0])[22..0]
    )
    _vec_next_38 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[24], din1_d1, mux(wen2_dec_d1[24], din2_d1, vec[24])))
    _vec_next_39 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[25], din1_d1, mux(wen2_dec_d1[25], din2_d1, vec[25])))
    _vec_next_40 = cat(
      cat(_vec_next_37[31..25], _vec_next_38, _vec_next_37[23..0])[31..26], _vec_next_39,
      cat(_vec_next_37[31..25], _vec_next_38, _vec_next_37[23..0])[24..0]
    )
    _vec_next_41 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[26], din1_d1, mux(wen2_dec_d1[26], din2_d1, vec[26])))
    _vec_next_42 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[27], din1_d1, mux(wen2_dec_d1[27], din2_d1, vec[27])))
    _vec_next_43 = cat(
      cat(_vec_next_40[31..27], _vec_next_41, _vec_next_40[25..0])[31..28], _vec_next_42,
      cat(_vec_next_40[31..27], _vec_next_41, _vec_next_40[25..0])[26..0]
    )
    _vec_next_44 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[28], din1_d1, mux(wen2_dec_d1[28], din2_d1, vec[28])))
    _vec_next_45 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[29], din1_d1, mux(wen2_dec_d1[29], din2_d1, vec[29])))
    _vec_next_46 = cat(
      cat(_vec_next_43[31..29], _vec_next_44, _vec_next_43[27..0])[31..30], _vec_next_45,
      cat(_vec_next_43[31..29], _vec_next_44, _vec_next_43[27..0])[28..0]
    )
    _vec_next_47 = mux((~rst_l), lit(0, width: 1), mux(wen1_dec_d1[30], din1_d1, mux(wen2_dec_d1[30], din2_d1, vec[30])))
    vec_next <= cat(_vec_next_1, cat(_vec_next_46[31], _vec_next_47, _vec_next_46[29..0])[30..0])
    rd_a_dec_d1 <= (lit(1, width: 32) << rd_a_d1)
    dout <= reduce_or((vec & rd_a_dec_d1))
  end
end
