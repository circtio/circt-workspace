# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_reg.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_reg.v:21 (fixed configuration)
class SparcExuReg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_reg"
  end

  output :data_out, width: 3
  input :clk
  input :se
  input :thr_out, width: 4
  input :wen_w
  input :thr_w, width: 4
  input :data_in_w, width: 3

  wire :data_thr0, width: 3
  wire :data_thr1, width: 3
  wire :data_thr2, width: 3
  wire :data_thr3, width: 3
  wire :data_thr0_next, width: 3
  wire :data_thr1_next, width: 3
  wire :data_thr2_next, width: 3
  wire :data_thr3_next, width: 3
  wire :wen_thr0_w
  wire :wen_thr1_w
  wire :wen_thr2_w
  wire :wen_thr3_w
  wire :mux_data_out1_dout, width: 3
  wire :mux_data_out1_sel0
  wire :mux_data_out1_sel1
  wire :mux_data_out1_sel2
  wire :mux_data_out1_sel3
  wire :data_next0_mux_dout, width: 3
  wire :data_next0_mux_sel0
  wire :data_next1_mux_dout, width: 3
  wire :data_next1_mux_sel0
  wire :data_next2_mux_dout, width: 3
  wire :data_next2_mux_sel0
  wire :data_next3_mux_dout, width: 3
  wire :data_next3_mux_sel0
  wire :dff_reg_thr0_q, width: 3
  wire :dff_reg_thr0_si, width: 3
  wire :dff_reg_thr1_q, width: 3
  wire :dff_reg_thr1_si, width: 3
  wire :dff_reg_thr2_q, width: 3
  wire :dff_reg_thr2_si, width: 3
  wire :dff_reg_thr3_q, width: 3
  wire :dff_reg_thr3_si, width: 3

  instance :mux_data_out1, Mux4ds115, SIZE: 3
  port [:mux_data_out1, :dout] => :mux_data_out1_dout
  port :data_thr0 => [:mux_data_out1, :in0]
  port :data_thr1 => [:mux_data_out1, :in1]
  port :data_thr2 => [:mux_data_out1, :in2]
  port :data_thr3 => [:mux_data_out1, :in3]
  port :mux_data_out1_sel0 => [:mux_data_out1, :sel0]
  port :mux_data_out1_sel1 => [:mux_data_out1, :sel1]
  port :mux_data_out1_sel2 => [:mux_data_out1, :sel2]
  port :mux_data_out1_sel3 => [:mux_data_out1, :sel3]

  instance :data_next0_mux, Mux2ds91, SIZE: 3
  port [:data_next0_mux, :dout] => :data_next0_mux_dout
  port :data_thr0 => [:data_next0_mux, :in0]
  port :data_in_w => [:data_next0_mux, :in1]
  port :data_next0_mux_sel0 => [:data_next0_mux, :sel0]
  port :wen_thr0_w => [:data_next0_mux, :sel1]

  instance :data_next1_mux, Mux2ds91, SIZE: 3
  port [:data_next1_mux, :dout] => :data_next1_mux_dout
  port :data_thr1 => [:data_next1_mux, :in0]
  port :data_in_w => [:data_next1_mux, :in1]
  port :data_next1_mux_sel0 => [:data_next1_mux, :sel0]
  port :wen_thr1_w => [:data_next1_mux, :sel1]

  instance :data_next2_mux, Mux2ds91, SIZE: 3
  port [:data_next2_mux, :dout] => :data_next2_mux_dout
  port :data_thr2 => [:data_next2_mux, :in0]
  port :data_in_w => [:data_next2_mux, :in1]
  port :data_next2_mux_sel0 => [:data_next2_mux, :sel0]
  port :wen_thr2_w => [:data_next2_mux, :sel1]

  instance :data_next3_mux, Mux2ds91, SIZE: 3
  port [:data_next3_mux, :dout] => :data_next3_mux_dout
  port :data_thr3 => [:data_next3_mux, :in0]
  port :data_in_w => [:data_next3_mux, :in1]
  port :data_next3_mux_sel0 => [:data_next3_mux, :sel0]
  port :wen_thr3_w => [:data_next3_mux, :sel1]

  instance :dff_reg_thr0, DffS67, SIZE: 3
  port :data_thr0_next => [:dff_reg_thr0, :din]
  port :clk => [:dff_reg_thr0, :clk]
  port [:dff_reg_thr0, :q] => :dff_reg_thr0_q
  port :se => [:dff_reg_thr0, :se]
  port :dff_reg_thr0_si => [:dff_reg_thr0, :si]

  instance :dff_reg_thr1, DffS67, SIZE: 3
  port :data_thr1_next => [:dff_reg_thr1, :din]
  port :clk => [:dff_reg_thr1, :clk]
  port [:dff_reg_thr1, :q] => :dff_reg_thr1_q
  port :se => [:dff_reg_thr1, :se]
  port :dff_reg_thr1_si => [:dff_reg_thr1, :si]

  instance :dff_reg_thr2, DffS67, SIZE: 3
  port :data_thr2_next => [:dff_reg_thr2, :din]
  port :clk => [:dff_reg_thr2, :clk]
  port [:dff_reg_thr2, :q] => :dff_reg_thr2_q
  port :se => [:dff_reg_thr2, :se]
  port :dff_reg_thr2_si => [:dff_reg_thr2, :si]

  instance :dff_reg_thr3, DffS67, SIZE: 3
  port :data_thr3_next => [:dff_reg_thr3, :din]
  port :clk => [:dff_reg_thr3, :clk]
  port [:dff_reg_thr3, :q] => :dff_reg_thr3_q
  port :se => [:dff_reg_thr3, :se]
  port :dff_reg_thr3_si => [:dff_reg_thr3, :si]

  behavior do
    wen_thr0_w <= (thr_w[0] & wen_w)
    wen_thr1_w <= (thr_w[1] & wen_w)
    wen_thr2_w <= (thr_w[2] & wen_w)
    wen_thr3_w <= (thr_w[3] & wen_w)
    data_out <= mux_data_out1_dout
    mux_data_out1_sel0 <= thr_out[0]
    mux_data_out1_sel1 <= thr_out[1]
    mux_data_out1_sel2 <= thr_out[2]
    mux_data_out1_sel3 <= thr_out[3]
    data_thr0_next <= data_next0_mux_dout
    data_next0_mux_sel0 <= (~wen_thr0_w)
    data_thr1_next <= data_next1_mux_dout
    data_next1_mux_sel0 <= (~wen_thr1_w)
    data_thr2_next <= data_next2_mux_dout
    data_next2_mux_sel0 <= (~wen_thr2_w)
    data_thr3_next <= data_next3_mux_dout
    data_next3_mux_sel0 <= (~wen_thr3_w)
    data_thr0 <= dff_reg_thr0_q
    dff_reg_thr0_si <= lit(0, width: 3)
    data_thr1 <= dff_reg_thr1_q
    dff_reg_thr1_si <= lit(0, width: 3)
    data_thr2 <= dff_reg_thr2_q
    dff_reg_thr2_si <= lit(0, width: 3)
    data_thr3 <= dff_reg_thr3_q
    dff_reg_thr3_si <= lit(0, width: 3)
  end
end
