# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_div_yreg.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_div_yreg.v:28 (fixed configuration)
class SparcExuDivYreg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_div_yreg"
  end

  output :yreg_mdq_y_e, width: 32
  output :div_ecl_yreg_0_l, width: 4
  input :clk
  input :se
  input :byp_div_yreg_data_w, width: 32
  input :mul_div_yreg_data_g, width: 32
  input :ecl_div_thr_e, width: 4
  input :ecl_div_yreg_wen_w, width: 4
  input :ecl_div_yreg_wen_g, width: 4
  input :ecl_div_yreg_wen_l, width: 4
  input :ecl_div_yreg_data_31_g
  input :ecl_div_yreg_shift_g, width: 4

  wire :next_yreg_thr0, width: 32
  wire :next_yreg_thr1, width: 32
  wire :next_yreg_thr2, width: 32
  wire :next_yreg_thr3, width: 32
  wire :yreg_thr0, width: 32
  wire :yreg_thr1, width: 32
  wire :yreg_thr2, width: 32
  wire :yreg_thr3, width: 32
  wire :div_ecl_yreg_0, width: 4
  wire :yreg_data_w1, width: 32
  wire :mux_yreg_out_dout, width: 32
  wire :mux_yreg_out_sel0
  wire :mux_yreg_out_sel1
  wire :mux_yreg_out_sel2
  wire :mux_yreg_out_sel3
  wire :yreg_dff_w2w2_q, width: 32
  wire :yreg_dff_w2w2_si, width: 32
  wire :mux_yregin0_dout, width: 32
  wire :mux_yregin0_in3, width: 32
  wire :mux_yregin0_sel0
  wire :mux_yregin0_sel1
  wire :mux_yregin0_sel2
  wire :mux_yregin0_sel3
  wire :mux_yregin1_dout, width: 32
  wire :mux_yregin1_in3, width: 32
  wire :mux_yregin1_sel0
  wire :mux_yregin1_sel1
  wire :mux_yregin1_sel2
  wire :mux_yregin1_sel3
  wire :mux_yregin2_dout, width: 32
  wire :mux_yregin2_in3, width: 32
  wire :mux_yregin2_sel0
  wire :mux_yregin2_sel1
  wire :mux_yregin2_sel2
  wire :mux_yregin2_sel3
  wire :mux_yregin3_dout, width: 32
  wire :mux_yregin3_in3, width: 32
  wire :mux_yregin3_sel0
  wire :mux_yregin3_sel1
  wire :mux_yregin3_sel2
  wire :mux_yregin3_sel3
  wire :dff_yreg_thr0_q, width: 32
  wire :dff_yreg_thr0_si, width: 32
  wire :dff_yreg_thr1_q, width: 32
  wire :dff_yreg_thr1_si, width: 32
  wire :dff_yreg_thr2_q, width: 32
  wire :dff_yreg_thr2_si, width: 32
  wire :dff_yreg_thr3_q, width: 32
  wire :dff_yreg_thr3_si, width: 32

  instance :mux_yreg_out, Mux4ds340, SIZE: 32
  port [:mux_yreg_out, :dout] => :mux_yreg_out_dout
  port :yreg_thr0 => [:mux_yreg_out, :in0]
  port :yreg_thr1 => [:mux_yreg_out, :in1]
  port :yreg_thr2 => [:mux_yreg_out, :in2]
  port :yreg_thr3 => [:mux_yreg_out, :in3]
  port :mux_yreg_out_sel0 => [:mux_yreg_out, :sel0]
  port :mux_yreg_out_sel1 => [:mux_yreg_out, :sel1]
  port :mux_yreg_out_sel2 => [:mux_yreg_out, :sel2]
  port :mux_yreg_out_sel3 => [:mux_yreg_out, :sel3]

  instance :yreg_dff_w2w2, DffS3, SIZE: 32
  port :byp_div_yreg_data_w => [:yreg_dff_w2w2, :din]
  port :clk => [:yreg_dff_w2w2, :clk]
  port [:yreg_dff_w2w2, :q] => :yreg_dff_w2w2_q
  port :se => [:yreg_dff_w2w2, :se]
  port :yreg_dff_w2w2_si => [:yreg_dff_w2w2, :si]

  instance :mux_yregin0, Mux4ds340, SIZE: 32
  port [:mux_yregin0, :dout] => :mux_yregin0_dout
  port :yreg_data_w1 => [:mux_yregin0, :in0]
  port :mul_div_yreg_data_g => [:mux_yregin0, :in1]
  port :yreg_thr0 => [:mux_yregin0, :in2]
  port :mux_yregin0_in3 => [:mux_yregin0, :in3]
  port :mux_yregin0_sel0 => [:mux_yregin0, :sel0]
  port :mux_yregin0_sel1 => [:mux_yregin0, :sel1]
  port :mux_yregin0_sel2 => [:mux_yregin0, :sel2]
  port :mux_yregin0_sel3 => [:mux_yregin0, :sel3]

  instance :mux_yregin1, Mux4ds340, SIZE: 32
  port [:mux_yregin1, :dout] => :mux_yregin1_dout
  port :yreg_data_w1 => [:mux_yregin1, :in0]
  port :mul_div_yreg_data_g => [:mux_yregin1, :in1]
  port :yreg_thr1 => [:mux_yregin1, :in2]
  port :mux_yregin1_in3 => [:mux_yregin1, :in3]
  port :mux_yregin1_sel0 => [:mux_yregin1, :sel0]
  port :mux_yregin1_sel1 => [:mux_yregin1, :sel1]
  port :mux_yregin1_sel2 => [:mux_yregin1, :sel2]
  port :mux_yregin1_sel3 => [:mux_yregin1, :sel3]

  instance :mux_yregin2, Mux4ds340, SIZE: 32
  port [:mux_yregin2, :dout] => :mux_yregin2_dout
  port :yreg_data_w1 => [:mux_yregin2, :in0]
  port :mul_div_yreg_data_g => [:mux_yregin2, :in1]
  port :yreg_thr2 => [:mux_yregin2, :in2]
  port :mux_yregin2_in3 => [:mux_yregin2, :in3]
  port :mux_yregin2_sel0 => [:mux_yregin2, :sel0]
  port :mux_yregin2_sel1 => [:mux_yregin2, :sel1]
  port :mux_yregin2_sel2 => [:mux_yregin2, :sel2]
  port :mux_yregin2_sel3 => [:mux_yregin2, :sel3]

  instance :mux_yregin3, Mux4ds340, SIZE: 32
  port [:mux_yregin3, :dout] => :mux_yregin3_dout
  port :yreg_data_w1 => [:mux_yregin3, :in0]
  port :mul_div_yreg_data_g => [:mux_yregin3, :in1]
  port :yreg_thr3 => [:mux_yregin3, :in2]
  port :mux_yregin3_in3 => [:mux_yregin3, :in3]
  port :mux_yregin3_sel0 => [:mux_yregin3, :sel0]
  port :mux_yregin3_sel1 => [:mux_yregin3, :sel1]
  port :mux_yregin3_sel2 => [:mux_yregin3, :sel2]
  port :mux_yregin3_sel3 => [:mux_yregin3, :sel3]

  instance :dff_yreg_thr0, DffS3, SIZE: 32
  port :next_yreg_thr0 => [:dff_yreg_thr0, :din]
  port :clk => [:dff_yreg_thr0, :clk]
  port [:dff_yreg_thr0, :q] => :dff_yreg_thr0_q
  port :se => [:dff_yreg_thr0, :se]
  port :dff_yreg_thr0_si => [:dff_yreg_thr0, :si]

  instance :dff_yreg_thr1, DffS3, SIZE: 32
  port :next_yreg_thr1 => [:dff_yreg_thr1, :din]
  port :clk => [:dff_yreg_thr1, :clk]
  port [:dff_yreg_thr1, :q] => :dff_yreg_thr1_q
  port :se => [:dff_yreg_thr1, :se]
  port :dff_yreg_thr1_si => [:dff_yreg_thr1, :si]

  instance :dff_yreg_thr2, DffS3, SIZE: 32
  port :next_yreg_thr2 => [:dff_yreg_thr2, :din]
  port :clk => [:dff_yreg_thr2, :clk]
  port [:dff_yreg_thr2, :q] => :dff_yreg_thr2_q
  port :se => [:dff_yreg_thr2, :se]
  port :dff_yreg_thr2_si => [:dff_yreg_thr2, :si]

  instance :dff_yreg_thr3, DffS3, SIZE: 32
  port :next_yreg_thr3 => [:dff_yreg_thr3, :din]
  port :clk => [:dff_yreg_thr3, :clk]
  port [:dff_yreg_thr3, :q] => :dff_yreg_thr3_q
  port :se => [:dff_yreg_thr3, :se]
  port :dff_yreg_thr3_si => [:dff_yreg_thr3, :si]

  behavior do
    div_ecl_yreg_0 <= cat(yreg_thr3[0], yreg_thr2[0], yreg_thr1[0], yreg_thr0[0])
    div_ecl_yreg_0_l <= (~div_ecl_yreg_0)
    yreg_mdq_y_e <= mux_yreg_out_dout
    mux_yreg_out_sel0 <= ecl_div_thr_e[0]
    mux_yreg_out_sel1 <= ecl_div_thr_e[1]
    mux_yreg_out_sel2 <= ecl_div_thr_e[2]
    mux_yreg_out_sel3 <= ecl_div_thr_e[3]
    yreg_data_w1 <= yreg_dff_w2w2_q
    yreg_dff_w2w2_si <= lit(0, width: 32)
    next_yreg_thr0 <= mux_yregin0_dout
    mux_yregin0_in3 <= cat(ecl_div_yreg_data_31_g, yreg_thr0[31..1])
    mux_yregin0_sel0 <= ecl_div_yreg_wen_w[0]
    mux_yregin0_sel1 <= ecl_div_yreg_wen_g[0]
    mux_yregin0_sel2 <= ecl_div_yreg_wen_l[0]
    mux_yregin0_sel3 <= ecl_div_yreg_shift_g[0]
    next_yreg_thr1 <= mux_yregin1_dout
    mux_yregin1_in3 <= cat(ecl_div_yreg_data_31_g, yreg_thr1[31..1])
    mux_yregin1_sel0 <= ecl_div_yreg_wen_w[1]
    mux_yregin1_sel1 <= ecl_div_yreg_wen_g[1]
    mux_yregin1_sel2 <= ecl_div_yreg_wen_l[1]
    mux_yregin1_sel3 <= ecl_div_yreg_shift_g[1]
    next_yreg_thr2 <= mux_yregin2_dout
    mux_yregin2_in3 <= cat(ecl_div_yreg_data_31_g, yreg_thr2[31..1])
    mux_yregin2_sel0 <= ecl_div_yreg_wen_w[2]
    mux_yregin2_sel1 <= ecl_div_yreg_wen_g[2]
    mux_yregin2_sel2 <= ecl_div_yreg_wen_l[2]
    mux_yregin2_sel3 <= ecl_div_yreg_shift_g[2]
    next_yreg_thr3 <= mux_yregin3_dout
    mux_yregin3_in3 <= cat(ecl_div_yreg_data_31_g, yreg_thr3[31..1])
    mux_yregin3_sel0 <= ecl_div_yreg_wen_w[3]
    mux_yregin3_sel1 <= ecl_div_yreg_wen_g[3]
    mux_yregin3_sel2 <= ecl_div_yreg_wen_l[3]
    mux_yregin3_sel3 <= ecl_div_yreg_shift_g[3]
    yreg_thr0 <= dff_yreg_thr0_q
    dff_yreg_thr0_si <= lit(0, width: 32)
    yreg_thr1 <= dff_yreg_thr1_q
    dff_yreg_thr1_si <= lit(0, width: 32)
    yreg_thr2 <= dff_yreg_thr2_q
    dff_yreg_thr2_si <= lit(0, width: 32)
    yreg_thr3 <= dff_yreg_thr3_q
    dff_yreg_thr3_si <= lit(0, width: 32)
  end
end
