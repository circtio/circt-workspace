# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_div.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_div.v:25 (fixed configuration)
class SparcExuDiv < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_div"
  end

  output :so
  output :div_ecl_xin_msb_l
  output :div_ecl_x_msb
  output :div_ecl_d_msb
  output :div_ecl_cout64
  output :div_ecl_cout32
  output :div_ecl_gencc_in_msb_l
  output :div_ecl_gencc_in_31
  output :div_ecl_upper32_equal
  output :div_ecl_low32_nonzero
  output :div_ecl_dividend_msb
  output :div_byp_muldivout_g, width: 64
  output :div_byp_yreg_e, width: 32
  output :div_ecl_yreg_0_l, width: 4
  output :exu_mul_rs1_data, width: 64
  output :exu_mul_rs2_data, width: 64
  output :div_ecl_adder_out_31
  output :div_ecl_detect_zero_low
  output :div_ecl_detect_zero_high
  output :div_ecl_d_62
  input :ecl_div_yreg_wen_w, width: 4
  input :ecl_div_yreg_wen_l, width: 4
  input :ecl_div_yreg_wen_g, width: 4
  input :ecl_div_yreg_shift_g, width: 4
  input :ecl_div_yreg_data_31_g
  input :ecl_div_thr_e, width: 4
  input :byp_div_yreg_data_w, width: 32
  input :rclk
  input :se
  input :si
  input :ecl_div_keep_d
  input :ecl_div_ld_inputs
  input :ecl_div_sel_adder
  input :ecl_div_last_cycle
  input :ecl_div_almostlast_cycle
  input :ecl_div_div64
  input :ecl_div_sel_u32
  input :ecl_div_sel_pos32
  input :ecl_div_sel_neg32
  input :ecl_div_sel_64b
  input :ecl_div_upper32_zero
  input :ecl_div_upper33_one
  input :ecl_div_upper33_zero
  input :mul_exu_data_g, width: 64
  input :ecl_div_sel_div
  input :ecl_div_mul_wen
  input :ecl_div_dividend_sign
  input :ecl_div_subtract_l
  input :ecl_div_cin
  input :ecl_div_newq
  input :ecl_div_xinmask
  input :ecl_div_keepx
  input :ecl_div_mul_get_new_data
  input :ecl_div_mul_keep_data
  input :ecl_div_mul_get_32bit_data
  input :ecl_div_mul_sext_rs2_e
  input :ecl_div_mul_sext_rs1_e
  input :byp_div_rs1_data_e, width: 64
  input :byp_div_rs2_data_e, width: 64
  input :ecl_div_muls_rs1_31_e_l
  input :ecl_div_muls
  input :ecl_div_zero_rs2_e

  wire :yreg_mdq_y_e, width: 32
  wire :clk
  wire :din, width: 128
  wire :d, width: 128
  wire :adder_out, width: 64
  wire :dnext, width: 128
  wire :adder_dnext, width: 128
  wire :x, width: 64
  wire :xin, width: 64
  wire :xnext, width: 64
  wire :adderin1, width: 64
  wire :adderin2, width: 64
  wire :curr_q, width: 64
  wire :out64, width: 64
  wire :pos32, width: 64
  wire :neg32, width: 64
  wire :u32, width: 64
  wire :gencc_in, width: 64
  wire :mul_result, width: 64
  wire :mul_result_next, width: 64
  wire :input_data_e, width: 128
  wire :dividend, width: 64
  wire :divisor, width: 64
  wire :next_mul_data, width: 128
  wire :mul_data_out, width: 128
  wire :mul32_input_data_e, width: 128
  wire :subtract
  wire :spr_out, width: 64
  wire :z_in, width: 64
  wire :buf_input_data_dout, width: 128
  wire :buf_input_data_in, width: 128
  wire :dividendmux_dout, width: 32
  wire :dividendmux_in1, width: 32
  wire :output_mux_dout, width: 64
  wire :output_mux_in1, width: 64
  wire :gencc_mux_dout, width: 64
  wire :u32eql_in, width: 32
  wire :low32or_in, width: 32
  wire :result_mux_dout, width: 64
  wire :din_mux_dout, width: 32
  wire :din_mux_in0, width: 32
  wire :din_mux_in1, width: 32
  wire :d_mux_dout, width: 128
  wire :d_mux_in0, width: 128
  wire :d_dff_q, width: 128
  wire :d_dff_si, width: 128
  wire :xin_mux_dout, width: 32
  wire :xin_mux_in0, width: 32
  wire :xin_mux_in1, width: 32
  wire :x_mux_dout, width: 64
  wire :x_mux_in2, width: 64
  wire :x_dff_q, width: 64
  wire :x_dff_si, width: 64
  wire :in1_mux_dout, width: 64
  wire :in1_mux_in0, width: 64
  wire :in1_mux_in1, width: 64
  wire :add64_adder_out, width: 64
  wire :spr_spr_out, width: 64
  wire :zero_detect_mux_dout, width: 64
  wire :yreg_yreg_mdq_y_e, width: 32
  wire :yreg_div_ecl_yreg_0_l, width: 4
  wire :yreg_mul_div_yreg_data_g, width: 32
  wire :mul_data_mux_dout, width: 128
  wire :mul_data_dff_q, width: 128
  wire :mul_data_dff_si, width: 128
  wire :mul_result_mux_dout, width: 64
  wire :mul_result_dff_q, width: 64
  wire :mul_result_dff_si, width: 64
  wire :dividend_31_0, width: 32
  wire :din_62_0, width: 63
  wire :din_127_95, width: 33
  wire :xin_31_0, width: 32
  wire :mul32_input_data_e_63_0, width: 64
  wire :mul32_input_data_e_127_64, width: 64

  instance :buf_input_data, DpBuffer342, SIZE: 128
  port [:buf_input_data, :dout] => :buf_input_data_dout
  port :buf_input_data_in => [:buf_input_data, :_in]

  instance :dividendmux, DpMux2es, SIZE: 32
  port [:dividendmux, :dout] => :dividendmux_dout
  port :yreg_mdq_y_e => [:dividendmux, :in0]
  port :dividendmux_in1 => [:dividendmux, :in1]
  port :ecl_div_div64 => [:dividendmux, :sel]

  instance :output_mux, DpMux2es277, SIZE: 64
  port [:output_mux, :dout] => :output_mux_dout
  port :mul_result => [:output_mux, :in0]
  port :output_mux_in1 => [:output_mux, :in1]
  port :ecl_div_sel_div => [:output_mux, :sel]

  instance :gencc_mux, DpMux2es277, SIZE: 64
  port [:gencc_mux, :dout] => :gencc_mux_dout
  port :mul_result => [:gencc_mux, :in0]
  port :curr_q => [:gencc_mux, :in1]
  port :ecl_div_sel_div => [:gencc_mux, :sel]

  instance :u32eql, SparcExuDiv32eql
  port [:u32eql, :equal] => :div_ecl_upper32_equal
  port :u32eql_in => [:u32eql, :_in]

  instance :low32or, SparcExuAluor32
  port [:low32or, :out] => :div_ecl_low32_nonzero
  port :low32or_in => [:low32or, :_in]

  instance :result_mux, Mux4ds160, SIZE: 64
  port [:result_mux, :dout] => :result_mux_dout
  port :curr_q => [:result_mux, :in0]
  port :u32 => [:result_mux, :in1]
  port :pos32 => [:result_mux, :in2]
  port :neg32 => [:result_mux, :in3]
  port :ecl_div_sel_64b => [:result_mux, :sel0]
  port :ecl_div_sel_u32 => [:result_mux, :sel1]
  port :ecl_div_sel_pos32 => [:result_mux, :sel2]
  port :ecl_div_sel_neg32 => [:result_mux, :sel3]

  instance :din_mux, DpMux2es, SIZE: 32
  port [:din_mux, :dout] => :din_mux_dout
  port :din_mux_in0 => [:din_mux, :in0]
  port :din_mux_in1 => [:din_mux, :in1]
  port :ecl_div_muls => [:din_mux, :sel]

  instance :d_mux, Mux3ds343, SIZE: 128
  port [:d_mux, :dout] => :d_mux_dout
  port :d_mux_in0 => [:d_mux, :in0]
  port :adder_dnext => [:d_mux, :in1]
  port :din => [:d_mux, :in2]
  port :ecl_div_keep_d => [:d_mux, :sel0]
  port :ecl_div_sel_adder => [:d_mux, :sel1]
  port :ecl_div_ld_inputs => [:d_mux, :sel2]

  instance :d_dff, DffS150, SIZE: 128
  port :dnext => [:d_dff, :din]
  port :clk => [:d_dff, :clk]
  port [:d_dff, :q] => :d_dff_q
  port :se => [:d_dff, :se]
  port :d_dff_si => [:d_dff, :si]

  instance :xin_mux, DpMux2es, SIZE: 32
  port [:xin_mux, :dout] => :xin_mux_dout
  port :xin_mux_in0 => [:xin_mux, :in0]
  port :xin_mux_in1 => [:xin_mux, :in1]
  port :ecl_div_div64 => [:xin_mux, :sel]

  instance :x_mux, Mux3ds161, SIZE: 64
  port [:x_mux, :dout] => :x_mux_dout
  port :x => [:x_mux, :in0]
  port :xin => [:x_mux, :in1]
  port :x_mux_in2 => [:x_mux, :in2]
  port :ecl_div_keepx => [:x_mux, :sel0]
  port :ecl_div_ld_inputs => [:x_mux, :sel1]
  port :ecl_div_almostlast_cycle => [:x_mux, :sel2]

  instance :x_dff, DffS79, SIZE: 64
  port :xnext => [:x_dff, :din]
  port :clk => [:x_dff, :clk]
  port [:x_dff, :q] => :x_dff_q
  port :se => [:x_dff, :se]
  port :x_dff_si => [:x_dff, :si]

  instance :in1_mux, DpMux2es277, SIZE: 64
  port [:in1_mux, :dout] => :in1_mux_dout
  port :in1_mux_in0 => [:in1_mux, :in0]
  port :in1_mux_in1 => [:in1_mux, :in1]
  port :ecl_div_last_cycle => [:in1_mux, :sel]

  instance :add64, SparcExuAluadder64
  port :adderin1 => [:add64, :rs1_data]
  port :adderin2 => [:add64, :rs2_data]
  port :ecl_div_cin => [:add64, :cin]
  port [:add64, :adder_out] => :add64_adder_out
  port [:add64, :cout32] => :div_ecl_cout32
  port [:add64, :cout64] => :div_ecl_cout64

  instance :spr, SparcExuAluspr
  port [:spr, :spr_out] => :spr_spr_out
  port :adderin1 => [:spr, :rs1_data]
  port :adderin2 => [:spr, :rs2_data]
  port :ecl_div_cin => [:spr, :cin]

  instance :zero_detect_mux, DpMux2es277, SIZE: 64
  port [:zero_detect_mux, :dout] => :zero_detect_mux_dout
  port :spr_out => [:zero_detect_mux, :in0]
  port :xin => [:zero_detect_mux, :in1]
  port :ecl_div_ld_inputs => [:zero_detect_mux, :sel]

  instance :yreg, SparcExuDivYreg
  port [:yreg, :yreg_mdq_y_e] => :yreg_yreg_mdq_y_e
  port [:yreg, :div_ecl_yreg_0_l] => :yreg_div_ecl_yreg_0_l
  port :clk => [:yreg, :clk]
  port :se => [:yreg, :se]
  port :byp_div_yreg_data_w => [:yreg, :byp_div_yreg_data_w]
  port :yreg_mul_div_yreg_data_g => [:yreg, :mul_div_yreg_data_g]
  port :ecl_div_thr_e => [:yreg, :ecl_div_thr_e]
  port :ecl_div_yreg_wen_w => [:yreg, :ecl_div_yreg_wen_w]
  port :ecl_div_yreg_wen_g => [:yreg, :ecl_div_yreg_wen_g]
  port :ecl_div_yreg_wen_l => [:yreg, :ecl_div_yreg_wen_l]
  port :ecl_div_yreg_data_31_g => [:yreg, :ecl_div_yreg_data_31_g]
  port :ecl_div_yreg_shift_g => [:yreg, :ecl_div_yreg_shift_g]

  instance :mul_data_mux, Mux3ds343, SIZE: 128
  port [:mul_data_mux, :dout] => :mul_data_mux_dout
  port :input_data_e => [:mul_data_mux, :in0]
  port :mul32_input_data_e => [:mul_data_mux, :in1]
  port :mul_data_out => [:mul_data_mux, :in2]
  port :ecl_div_mul_get_new_data => [:mul_data_mux, :sel0]
  port :ecl_div_mul_get_32bit_data => [:mul_data_mux, :sel1]
  port :ecl_div_mul_keep_data => [:mul_data_mux, :sel2]

  instance :mul_data_dff, DffS150, SIZE: 128
  port :next_mul_data => [:mul_data_dff, :din]
  port :clk => [:mul_data_dff, :clk]
  port [:mul_data_dff, :q] => :mul_data_dff_q
  port :se => [:mul_data_dff, :se]
  port :mul_data_dff_si => [:mul_data_dff, :si]

  instance :mul_result_mux, DpMux2es277, SIZE: 64
  port [:mul_result_mux, :dout] => :mul_result_mux_dout
  port :mul_result => [:mul_result_mux, :in0]
  port :mul_exu_data_g => [:mul_result_mux, :in1]
  port :ecl_div_mul_wen => [:mul_result_mux, :sel]

  instance :mul_result_dff, DffS79, SIZE: 64
  port :mul_result_next => [:mul_result_dff, :din]
  port :clk => [:mul_result_dff, :clk]
  port [:mul_result_dff, :q] => :mul_result_dff_q
  port :se => [:mul_result_dff, :se]
  port :mul_result_dff_si => [:mul_result_dff, :si]

  behavior do
    clk <= rclk
    divisor <= input_data_e[127..64]
    div_ecl_gencc_in_msb_l <= (~gencc_in[63])
    div_ecl_gencc_in_31 <= gencc_in[31]
    curr_q <= d[127..64]
    u32 <= cat(lit(0, width: 32), (curr_q[31..0] | (~ecl_div_upper32_zero).replicate(32)))
    pos32 <= cat(lit(0, width: 33), (curr_q[30..0] | (~ecl_div_upper33_zero).replicate(31)))
    neg32 <= cat(lit(1, width: 1).replicate(33), (curr_q[30..0] & ecl_div_upper33_one.replicate(31)))
    div_ecl_dividend_msb <= dividendmux_dout[31]
    div_ecl_d_62 <= d[62]
    div_ecl_xin_msb_l <= (~xin_mux_dout[31])
    div_ecl_x_msb <= x[63]
    div_ecl_d_msb <= d[127]
    subtract <= (~ecl_div_subtract_l)
    adderin2 <= (x ^ subtract.replicate(64))
    adder_dnext <= cat(adder_out, d[62..0], ecl_div_newq)
    div_ecl_adder_out_31 <= adder_out[31]
    div_ecl_detect_zero_low <= (~reduce_or(z_in[31..0]))
    div_ecl_detect_zero_high <= (~reduce_or(z_in[63..32]))
    div_byp_yreg_e <= yreg_mdq_y_e
    exu_mul_rs1_data <= mul_data_out[63..0]
    exu_mul_rs2_data <= mul_data_out[127..64]
    input_data_e <= buf_input_data_dout
    buf_input_data_in <= cat(byp_div_rs2_data_e, byp_div_rs1_data_e)
    dividendmux_in1 <= input_data_e[63..32]
    div_byp_muldivout_g <= output_mux_dout
    output_mux_in1 <= d[63..0]
    gencc_in <= gencc_mux_dout
    u32eql_in <= gencc_in[63..32]
    low32or_in <= gencc_in[31..0]
    out64 <= result_mux_dout
    din_mux_in0 <= cat(ecl_div_dividend_sign.replicate(31), dividendmux_dout[31])
    din_mux_in1 <= cat((~ecl_div_muls_rs1_31_e_l), input_data_e[31..1])
    dnext <= d_mux_dout
    d_mux_in0 <= cat(d[127..64], out64)
    d <= d_dff_q
    d_dff_si <= lit(0, width: 128)
    xin_mux_in0 <= ecl_div_xinmask.replicate(32)
    xin_mux_in1 <= divisor[63..32]
    xnext <= x_mux_dout
    x_mux_in2 <= lit(0, width: 64)
    x <= x_dff_q
    x_dff_si <= lit(0, width: 64)
    adderin1 <= in1_mux_dout
    in1_mux_in0 <= d[126..63]
    in1_mux_in1 <= cat(d[62..0], ecl_div_newq)
    adder_out <= add64_adder_out
    spr_out <= spr_spr_out
    z_in <= zero_detect_mux_dout
    yreg_mdq_y_e <= yreg_yreg_mdq_y_e
    div_ecl_yreg_0_l <= yreg_div_ecl_yreg_0_l
    yreg_mul_div_yreg_data_g <= mul_exu_data_g[63..32]
    next_mul_data <= mul_data_mux_dout
    mul_data_out <= mul_data_dff_q
    mul_data_dff_si <= lit(0, width: 128)
    mul_result_next <= mul_result_mux_dout
    mul_result <= mul_result_dff_q
    mul_result_dff_si <= lit(0, width: 64)
    dividend_31_0 <= input_data_e[31..0]
    dividend <= cat(dividendmux_dout, dividend_31_0)
    din_62_0 <= cat(dividendmux_dout[30..0], dividend_31_0)
    din_127_95 <= ecl_div_dividend_sign.replicate(33)
    din <= cat(din_127_95, din_mux_dout, din_62_0)
    xin_31_0 <= (divisor[31..0] & (~ecl_div_zero_rs2_e).replicate(32))
    xin <= cat(xin_mux_dout, xin_31_0)
    mul32_input_data_e_63_0 <= cat(ecl_div_mul_sext_rs1_e.replicate(32), input_data_e[31..0])
    mul32_input_data_e_127_64 <= cat(ecl_div_mul_sext_rs2_e.replicate(32), input_data_e[95..64])
    mul32_input_data_e <= cat(mul32_input_data_e_127_64, mul32_input_data_e_63_0)
    so <= lit(0, width: 1)
  end
end
