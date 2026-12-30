# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_deccdp.v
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

# design/sys/iop/sctag/rtl/sctag_deccdp.v:41 (fixed configuration)
class SctagDeccdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_deccdp"
  end

  output :retdp_data_c8, width: 128
  output :deccdp_arbdp_data_c8, width: 64
  output :retdp_diag_data_c7, width: 39
  output :lda_syndrome_c9, width: 28
  output :check0_c7, width: 6
  output :check1_c7, width: 6
  output :check2_c7, width: 6
  output :check3_c7, width: 6
  output :parity0_c7
  output :parity1_c7
  output :parity2_c7
  output :parity3_c7
  output :so
  input :sel_higher_word_c7
  input :sel_higher_dword_c7
  input :dword_sel_c7
  input :retdp_data_c7, width: 128
  input :retdp_ecc_c7, width: 28
  input :rclk
  input :si
  input :se

  wire :corr_data_c7, width: 128
  wire :data_word0_c7, width: 39
  wire :data_word1_c7, width: 39
  wire :data_word2_c7, width: 39
  wire :data_word3_c7, width: 39
  wire :left_diag_out_c7, width: 39
  wire :rgt_diag_out_c7, width: 39
  wire :error_synd_c7, width: 28
  wire :error_synd_c8, width: 28
  wire :dword_sel_c8
  wire :bit117_155_dout, width: 32
  wire :bit117_155_cflag, width: 6
  wire :bit117_155_parity, width: 7
  wire :bit117_155_din, width: 32
  wire :ff_data_rtn_c8_127_96_din, width: 32
  wire :ff_data_rtn_c8_127_96_q, width: 32
  wire :ff_data_rtn_c8_127_96_si, width: 32
  wire :bit78_116_dout, width: 32
  wire :bit78_116_cflag, width: 6
  wire :bit78_116_parity, width: 7
  wire :bit78_116_din, width: 32
  wire :ff_data_rtn_c8_95_64_din, width: 32
  wire :ff_data_rtn_c8_95_64_q, width: 32
  wire :ff_data_rtn_c8_95_64_si, width: 32
  wire :bit39_77_dout, width: 32
  wire :bit39_77_cflag, width: 6
  wire :bit39_77_parity, width: 7
  wire :bit39_77_din, width: 32
  wire :ff_data_rtn_c8_63_32_din, width: 32
  wire :ff_data_rtn_c8_63_32_q, width: 32
  wire :ff_data_rtn_c8_63_32_si, width: 32
  wire :bit0_38_dout, width: 32
  wire :bit0_38_cflag, width: 6
  wire :bit0_38_parity, width: 7
  wire :bit0_38_din, width: 32
  wire :ff_data_rtn_c8_31_0_din, width: 32
  wire :ff_data_rtn_c8_31_0_q, width: 32
  wire :ff_data_rtn_c8_31_0_si, width: 32
  wire :ff_error_synd_c8_q, width: 28
  wire :ff_error_synd_c8_si, width: 28
  wire :ff_lda_syndrome_c9_q, width: 28
  wire :ff_lda_syndrome_c9_si, width: 28
  wire :ff_dword_sel_c8_si
  wire :ret_mux_dout, width: 64
  wire :ret_mux_in0, width: 64
  wire :ret_mux_in1, width: 64
  wire :ret_mux_sel0
  wire :mux_left_diag_out_dout, width: 39
  wire :mux_left_diag_out_sel0
  wire :mux_rgt_diag_out_dout, width: 39
  wire :mux_rgt_diag_out_sel0
  wire :mux_diag_out_dout, width: 39
  wire :mux_diag_out_sel0

  instance :bit117_155, ZzeccSctagEcc39
  port [:bit117_155, :dout] => :bit117_155_dout
  port [:bit117_155, :cflag] => :bit117_155_cflag
  port [:bit117_155, :pflag] => :parity3_c7
  port :bit117_155_parity => [:bit117_155, :parity]
  port :bit117_155_din => [:bit117_155, :din]

  instance :ff_data_rtn_c8_127_96, DffS3, SIZE: 32
  port :ff_data_rtn_c8_127_96_din => [:ff_data_rtn_c8_127_96, :din]
  port :rclk => [:ff_data_rtn_c8_127_96, :clk]
  port [:ff_data_rtn_c8_127_96, :q] => :ff_data_rtn_c8_127_96_q
  port :se => [:ff_data_rtn_c8_127_96, :se]
  port :ff_data_rtn_c8_127_96_si => [:ff_data_rtn_c8_127_96, :si]

  instance :bit78_116, ZzeccSctagEcc39
  port [:bit78_116, :dout] => :bit78_116_dout
  port [:bit78_116, :cflag] => :bit78_116_cflag
  port [:bit78_116, :pflag] => :parity2_c7
  port :bit78_116_parity => [:bit78_116, :parity]
  port :bit78_116_din => [:bit78_116, :din]

  instance :ff_data_rtn_c8_95_64, DffS3, SIZE: 32
  port :ff_data_rtn_c8_95_64_din => [:ff_data_rtn_c8_95_64, :din]
  port :rclk => [:ff_data_rtn_c8_95_64, :clk]
  port [:ff_data_rtn_c8_95_64, :q] => :ff_data_rtn_c8_95_64_q
  port :se => [:ff_data_rtn_c8_95_64, :se]
  port :ff_data_rtn_c8_95_64_si => [:ff_data_rtn_c8_95_64, :si]

  instance :bit39_77, ZzeccSctagEcc39
  port [:bit39_77, :dout] => :bit39_77_dout
  port [:bit39_77, :cflag] => :bit39_77_cflag
  port [:bit39_77, :pflag] => :parity1_c7
  port :bit39_77_parity => [:bit39_77, :parity]
  port :bit39_77_din => [:bit39_77, :din]

  instance :ff_data_rtn_c8_63_32, DffS3, SIZE: 32
  port :ff_data_rtn_c8_63_32_din => [:ff_data_rtn_c8_63_32, :din]
  port :rclk => [:ff_data_rtn_c8_63_32, :clk]
  port [:ff_data_rtn_c8_63_32, :q] => :ff_data_rtn_c8_63_32_q
  port :se => [:ff_data_rtn_c8_63_32, :se]
  port :ff_data_rtn_c8_63_32_si => [:ff_data_rtn_c8_63_32, :si]

  instance :bit0_38, ZzeccSctagEcc39
  port [:bit0_38, :dout] => :bit0_38_dout
  port [:bit0_38, :cflag] => :bit0_38_cflag
  port [:bit0_38, :pflag] => :parity0_c7
  port :bit0_38_parity => [:bit0_38, :parity]
  port :bit0_38_din => [:bit0_38, :din]

  instance :ff_data_rtn_c8_31_0, DffS3, SIZE: 32
  port :ff_data_rtn_c8_31_0_din => [:ff_data_rtn_c8_31_0, :din]
  port :rclk => [:ff_data_rtn_c8_31_0, :clk]
  port [:ff_data_rtn_c8_31_0, :q] => :ff_data_rtn_c8_31_0_q
  port :se => [:ff_data_rtn_c8_31_0, :se]
  port :ff_data_rtn_c8_31_0_si => [:ff_data_rtn_c8_31_0, :si]

  instance :ff_error_synd_c8, DffS89, SIZE: 28
  port :error_synd_c7 => [:ff_error_synd_c8, :din]
  port :rclk => [:ff_error_synd_c8, :clk]
  port [:ff_error_synd_c8, :q] => :ff_error_synd_c8_q
  port :se => [:ff_error_synd_c8, :se]
  port :ff_error_synd_c8_si => [:ff_error_synd_c8, :si]

  instance :ff_lda_syndrome_c9, DffS89, SIZE: 28
  port :error_synd_c8 => [:ff_lda_syndrome_c9, :din]
  port :rclk => [:ff_lda_syndrome_c9, :clk]
  port [:ff_lda_syndrome_c9, :q] => :ff_lda_syndrome_c9_q
  port :se => [:ff_lda_syndrome_c9, :se]
  port :ff_lda_syndrome_c9_si => [:ff_lda_syndrome_c9, :si]

  instance :ff_dword_sel_c8, DffS0, SIZE: 1
  port :dword_sel_c7 => [:ff_dword_sel_c8, :din]
  port :rclk => [:ff_dword_sel_c8, :clk]
  port [:ff_dword_sel_c8, :q] => :dword_sel_c8
  port :se => [:ff_dword_sel_c8, :se]
  port :ff_dword_sel_c8_si => [:ff_dword_sel_c8, :si]

  instance :ret_mux, Mux2ds118, SIZE: 64
  port [:ret_mux, :dout] => :ret_mux_dout
  port :ret_mux_in0 => [:ret_mux, :in0]
  port :ret_mux_in1 => [:ret_mux, :in1]
  port :ret_mux_sel0 => [:ret_mux, :sel0]
  port :dword_sel_c8 => [:ret_mux, :sel1]

  instance :mux_left_diag_out, Mux2ds151, SIZE: 39
  port [:mux_left_diag_out, :dout] => :mux_left_diag_out_dout
  port :data_word0_c7 => [:mux_left_diag_out, :in0]
  port :data_word1_c7 => [:mux_left_diag_out, :in1]
  port :mux_left_diag_out_sel0 => [:mux_left_diag_out, :sel0]
  port :sel_higher_word_c7 => [:mux_left_diag_out, :sel1]

  instance :mux_rgt_diag_out, Mux2ds151, SIZE: 39
  port [:mux_rgt_diag_out, :dout] => :mux_rgt_diag_out_dout
  port :data_word2_c7 => [:mux_rgt_diag_out, :in0]
  port :data_word3_c7 => [:mux_rgt_diag_out, :in1]
  port :mux_rgt_diag_out_sel0 => [:mux_rgt_diag_out, :sel0]
  port :sel_higher_word_c7 => [:mux_rgt_diag_out, :sel1]

  instance :mux_diag_out, Mux2ds151, SIZE: 39
  port [:mux_diag_out, :dout] => :mux_diag_out_dout
  port :left_diag_out_c7 => [:mux_diag_out, :in0]
  port :rgt_diag_out_c7 => [:mux_diag_out, :in1]
  port :mux_diag_out_sel0 => [:mux_diag_out, :sel0]
  port :sel_higher_dword_c7 => [:mux_diag_out, :sel1]

  behavior do
    error_synd_c7 <= cat(parity3_c7, check3_c7, parity2_c7, check2_c7, parity1_c7, check1_c7, parity0_c7, check0_c7)
    data_word1_c7 <= cat(retdp_data_c7[95..64], retdp_ecc_c7[20..14])
    data_word0_c7 <= cat(retdp_data_c7[127..96], retdp_ecc_c7[27..21])
    data_word3_c7 <= cat(retdp_data_c7[31..0], retdp_ecc_c7[6..0])
    data_word2_c7 <= cat(retdp_data_c7[63..32], retdp_ecc_c7[13..7])
    check3_c7 <= bit117_155_cflag
    bit117_155_parity <= retdp_ecc_c7[27..21]
    bit117_155_din <= retdp_data_c7[127..96]
    ff_data_rtn_c8_127_96_din <= bit117_155_dout
    ff_data_rtn_c8_127_96_si <= lit(0, width: 32)
    check2_c7 <= bit78_116_cflag
    bit78_116_parity <= retdp_ecc_c7[20..14]
    bit78_116_din <= retdp_data_c7[95..64]
    ff_data_rtn_c8_95_64_din <= bit78_116_dout
    ff_data_rtn_c8_95_64_si <= lit(0, width: 32)
    check1_c7 <= bit39_77_cflag
    bit39_77_parity <= retdp_ecc_c7[13..7]
    bit39_77_din <= retdp_data_c7[63..32]
    ff_data_rtn_c8_63_32_din <= bit39_77_dout
    ff_data_rtn_c8_63_32_si <= lit(0, width: 32)
    check0_c7 <= bit0_38_cflag
    bit0_38_parity <= retdp_ecc_c7[6..0]
    bit0_38_din <= retdp_data_c7[31..0]
    ff_data_rtn_c8_31_0_din <= bit0_38_dout
    ff_data_rtn_c8_31_0_si <= lit(0, width: 32)
    error_synd_c8 <= ff_error_synd_c8_q
    ff_error_synd_c8_si <= lit(0, width: 28)
    lda_syndrome_c9 <= ff_lda_syndrome_c9_q
    ff_lda_syndrome_c9_si <= lit(0, width: 28)
    ff_dword_sel_c8_si <= lit(0, width: 1)
    deccdp_arbdp_data_c8 <= ret_mux_dout
    ret_mux_in0 <= cat(ff_data_rtn_c8_127_96_q, ff_data_rtn_c8_95_64_q)
    ret_mux_in1 <= cat(ff_data_rtn_c8_63_32_q, ff_data_rtn_c8_31_0_q)
    ret_mux_sel0 <= (~dword_sel_c8)
    left_diag_out_c7 <= mux_left_diag_out_dout
    mux_left_diag_out_sel0 <= (~sel_higher_word_c7)
    rgt_diag_out_c7 <= mux_rgt_diag_out_dout
    mux_rgt_diag_out_sel0 <= (~sel_higher_word_c7)
    retdp_diag_data_c7 <= mux_diag_out_dout
    mux_diag_out_sel0 <= (~sel_higher_dword_c7)
    corr_data_c7 <= cat(bit117_155_dout, bit78_116_dout, bit39_77_dout, bit0_38_dout)
    retdp_data_c8 <= cat(
      ff_data_rtn_c8_127_96_q, ff_data_rtn_c8_95_64_q, ff_data_rtn_c8_63_32_q, ff_data_rtn_c8_31_0_q
    )
    so <= lit(0, width: 1)
  end
end
