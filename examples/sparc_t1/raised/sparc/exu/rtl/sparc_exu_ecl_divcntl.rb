# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_ecl_divcntl.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_ecl_divcntl.v:37 (fixed configuration)
class SparcExuEclDivcntl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_ecl_divcntl"
  end

  output :ecl_div_xinmask
  output :ecl_div_keep_d
  output :ecl_div_ld_inputs
  output :ecl_div_sel_adder
  output :ecl_div_last_cycle
  output :ecl_div_almostlast_cycle
  output :ecl_div_sel_div
  output :divcntl_wb_req_g
  output :divcntl_ccr_cc_w2, width: 8
  output :ecl_div_sel_64b
  output :ecl_div_sel_u32
  output :ecl_div_sel_pos32
  output :ecl_div_sel_neg32
  output :ecl_div_upper32_zero
  output :ecl_div_upper33_one
  output :ecl_div_upper33_zero
  output :ecl_div_dividend_sign
  output :ecl_div_newq
  output :ecl_div_subtract_l
  output :ecl_div_keepx
  output :ecl_div_cin
  input :clk
  input :se
  input :reset
  input :mdqctl_divcntl_input_vld
  input :wb_divcntl_ack_g
  input :mdqctl_divcntl_reset_div
  input :div_ecl_gencc_in_msb_l
  input :div_ecl_gencc_in_31
  input :div_ecl_upper32_equal
  input :div_ecl_low32_nonzero
  input :ecl_div_signed_div
  input :div_ecl_dividend_msb
  input :div_ecl_xin_msb_l
  input :div_ecl_x_msb
  input :div_ecl_d_msb
  input :div_ecl_cout64
  input :div_ecl_divisorin_31
  input :ecl_div_div64
  input :mdqctl_divcntl_muldone
  input :ecl_div_muls
  input :div_ecl_adder_out_31
  input :muls_rs1_31_m_l
  input :div_ecl_cout32
  input :rs2_data_31_m
  input :div_ecl_detect_zero_high
  input :div_ecl_detect_zero_low
  input :div_ecl_d_62

  wire :firstq
  wire :q_next
  wire :adderin1_64
  wire :adderin2_64
  wire :firstlast_sub
  wire :sub_next
  wire :subtract
  wire :bit64_halfadd
  wire :partial_qpredict
  wire :q_next_nocout, width: 2
  wire :sub_next_nocout, width: 2
  wire :partial_qpredict_l
  wire :divisor_sign
  wire :detect_zero
  wire :new_zero_rem_with_zero
  wire :new_zero_rem_no_zero
  wire :zero_rem_d
  wire :zero_rem_q
  wire :last_cin_with_zero
  wire :last_cin_no_zero
  wire :last_cin
  wire :last_cin_next
  wire :upper32_equal_d1
  wire :gencc_in_msb_l_d1
  wire :gencc_in_31_d1
  wire :sel_div_d1
  wire :low32_nonzero_d1
  wire :xcc, width: 4
  wire :icc, width: 4
  wire :unsign_ovfl
  wire :pos_ovfl
  wire :neg_ovfl
  wire :muls_c
  wire :next_muls_c
  wire :muls_v
  wire :next_muls_v
  wire :muls_rs1_data_31_m
  wire :div_adder_out_31_w
  wire :rs2_data_31_w
  wire :muls_rs1_data_31_w
  wire :ovfl_32
  wire :div_v
  wire :div_state, width: 6
  wire :next_state, width: 6
  wire :go_idle
  wire :stay_idle
  wire :go_run
  wire :stay_run
  wire :go_last_calc
  wire :go_chk_ovfl
  wire :go_fix_ovfl
  wire :go_done
  wire :stay_done
  wire :reset_cnt
  wire :cntr, width: 6
  wire :cntris63
  wire :inputs_neg_d
  wire :inputs_neg_q
  wire :large_neg_ovfl
  wire :divstate_dff_q, width: 6
  wire :divstate_dff_si, width: 6
  wire :cnt6_cntr, width: 6
  wire :qnext_mux_dout, width: 2
  wire :qnext_mux_in0, width: 2
  wire :qnext_mux_in1, width: 2
  wire :qnext_mux_sel0
  wire :qnext_cout_mux_in0
  wire :qnext_cout_mux_in1
  wire :q_dff_si
  wire :subnext_mux_dout, width: 2
  wire :subnext_mux_in0, width: 2
  wire :subnext_mux_in1, width: 2
  wire :subnext_mux_sel0
  wire :subtract_cout_mux_in0
  wire :subtract_cout_mux_in1
  wire :sub_dff_si
  wire :zero_rem_dff_si
  wire :last_cin_dff_si
  wire :inputs_neg_dff_si
  wire :cc_sig_dff_din, width: 5
  wire :cc_sig_dff_q, width: 5
  wire :cc_sig_dff_si, width: 5
  wire :muls_overlow_dff_din, width: 3
  wire :muls_overlow_dff_q, width: 3
  wire :muls_overlow_dff_si, width: 3
  wire :muls_c_dff_si
  wire :muls_v_dff_si
  wire :next_state_0_0
  wire :next_state_1_1
  wire :next_state_2_2
  wire :next_state_3_3
  wire :next_state_4_4
  wire :next_state_5_5
  wire :xcc_2_2
  wire :xcc_3_3
  wire :icc_0_0
  wire :icc_1_1
  wire :icc_2_2
  wire :icc_3_3

  instance :divstate_dff, DffS98, SIZE: 6
  port :next_state => [:divstate_dff, :din]
  port :clk => [:divstate_dff, :clk]
  port [:divstate_dff, :q] => :divstate_dff_q
  port :se => [:divstate_dff, :se]
  port :divstate_dff_si => [:divstate_dff, :si]

  instance :cnt6, SparcExuEclCnt6
  port [:cnt6, :cntr] => :cnt6_cntr
  port :reset_cnt => [:cnt6, :reset]
  port :clk => [:cnt6, :clk]
  port :se => [:cnt6, :se]

  instance :qnext_mux, Mux2ds104, SIZE: 2
  port [:qnext_mux, :dout] => :qnext_mux_dout
  port :qnext_mux_in0 => [:qnext_mux, :in0]
  port :qnext_mux_in1 => [:qnext_mux, :in1]
  port :qnext_mux_sel0 => [:qnext_mux, :sel0]
  port :ecl_div_ld_inputs => [:qnext_mux, :sel1]

  instance :qnext_cout_mux, DpMux2es271, SIZE: 1
  port [:qnext_cout_mux, :dout] => :q_next
  port :qnext_cout_mux_in0 => [:qnext_cout_mux, :in0]
  port :qnext_cout_mux_in1 => [:qnext_cout_mux, :in1]
  port :div_ecl_cout64 => [:qnext_cout_mux, :sel]

  instance :q_dff, DffS0, SIZE: 1
  port :q_next => [:q_dff, :din]
  port :clk => [:q_dff, :clk]
  port [:q_dff, :q] => :ecl_div_newq
  port :se => [:q_dff, :se]
  port :q_dff_si => [:q_dff, :si]

  instance :subnext_mux, Mux2ds104, SIZE: 2
  port [:subnext_mux, :dout] => :subnext_mux_dout
  port :subnext_mux_in0 => [:subnext_mux, :in0]
  port :subnext_mux_in1 => [:subnext_mux, :in1]
  port :subnext_mux_sel0 => [:subnext_mux, :sel0]
  port :ecl_div_keepx => [:subnext_mux, :sel1]

  instance :subtract_cout_mux, DpMux2es271, SIZE: 1
  port [:subtract_cout_mux, :dout] => :sub_next
  port :subtract_cout_mux_in0 => [:subtract_cout_mux, :in0]
  port :subtract_cout_mux_in1 => [:subtract_cout_mux, :in1]
  port :div_ecl_cout64 => [:subtract_cout_mux, :sel]

  instance :sub_dff, DffS0, SIZE: 1
  port :sub_next => [:sub_dff, :din]
  port :clk => [:sub_dff, :clk]
  port [:sub_dff, :q] => :subtract
  port :se => [:sub_dff, :se]
  port :sub_dff_si => [:sub_dff, :si]

  instance :zero_rem_dff, DffS0, SIZE: 1
  port :zero_rem_d => [:zero_rem_dff, :din]
  port :clk => [:zero_rem_dff, :clk]
  port [:zero_rem_dff, :q] => :zero_rem_q
  port :se => [:zero_rem_dff, :se]
  port :zero_rem_dff_si => [:zero_rem_dff, :si]

  instance :last_cin_dff, DffS0, SIZE: 1
  port :last_cin_next => [:last_cin_dff, :din]
  port :clk => [:last_cin_dff, :clk]
  port [:last_cin_dff, :q] => :last_cin
  port :se => [:last_cin_dff, :se]
  port :last_cin_dff_si => [:last_cin_dff, :si]

  instance :inputs_neg_dff, DffeS113, SIZE: 1
  port :inputs_neg_d => [:inputs_neg_dff, :din]
  port :ecl_div_ld_inputs => [:inputs_neg_dff, :en]
  port :clk => [:inputs_neg_dff, :clk]
  port [:inputs_neg_dff, :q] => :inputs_neg_q
  port :se => [:inputs_neg_dff, :se]
  port :inputs_neg_dff_si => [:inputs_neg_dff, :si]

  instance :cc_sig_dff, DffS101, SIZE: 5
  port :cc_sig_dff_din => [:cc_sig_dff, :din]
  port :clk => [:cc_sig_dff, :clk]
  port [:cc_sig_dff, :q] => :cc_sig_dff_q
  port :se => [:cc_sig_dff, :se]
  port :cc_sig_dff_si => [:cc_sig_dff, :si]

  instance :muls_overlow_dff, DffS67, SIZE: 3
  port :muls_overlow_dff_din => [:muls_overlow_dff, :din]
  port :clk => [:muls_overlow_dff, :clk]
  port [:muls_overlow_dff, :q] => :muls_overlow_dff_q
  port :se => [:muls_overlow_dff, :se]
  port :muls_overlow_dff_si => [:muls_overlow_dff, :si]

  instance :muls_c_dff, DffS0, SIZE: 1
  port :next_muls_c => [:muls_c_dff, :din]
  port :clk => [:muls_c_dff, :clk]
  port [:muls_c_dff, :q] => :muls_c
  port :se => [:muls_c_dff, :se]
  port :muls_c_dff_si => [:muls_c_dff, :si]

  instance :muls_v_dff, DffS0, SIZE: 1
  port :next_muls_v => [:muls_v_dff, :din]
  port :clk => [:muls_v_dff, :clk]
  port [:muls_v_dff, :q] => :muls_v
  port :se => [:muls_v_dff, :se]
  port :muls_v_dff_si => [:muls_v_dff, :si]

  behavior do
    divcntl_wb_req_g <= (div_state[5] | ((~((div_state[5] | div_state[3]) | div_state[4])) & mdqctl_divcntl_muldone))
    ecl_div_sel_div <= (~((~((div_state[5] | div_state[3]) | div_state[4])) & mdqctl_divcntl_muldone))
    ecl_div_almostlast_cycle <= (go_last_calc & (~ecl_div_ld_inputs))
    ecl_div_sel_adder <= ((div_state[1] | div_state[2]) & (~ecl_div_ld_inputs))
    ecl_div_last_cycle <= div_state[2]
    ecl_div_ld_inputs <= mdqctl_divcntl_input_vld
    ecl_div_keep_d <= (~(ecl_div_sel_adder | ecl_div_ld_inputs))
    reset_cnt <= (~div_state[1])
    stay_idle <= (div_state[0] & (~mdqctl_divcntl_input_vld))
    go_idle <= (div_state[5] & wb_divcntl_ack_g)
    stay_run <= ((div_state[1] & (~cntris63)) & (~ecl_div_muls))
    go_run <= (div_state[0] & mdqctl_divcntl_input_vld)
    go_last_calc <= (div_state[1] & cntris63)
    go_chk_ovfl <= div_state[2]
    go_fix_ovfl <= (div_state[3] | (div_state[1] & ecl_div_muls))
    go_done <= div_state[4]
    stay_done <= (div_state[5] & (~wb_divcntl_ack_g))
    cntris63 <= (((((cntr[5] & cntr[4]) & cntr[3]) & cntr[2]) & cntr[1]) & cntr[0])
    ecl_div_dividend_sign <= (ecl_div_signed_div & div_ecl_dividend_msb)
    ecl_div_xinmask <= (div_ecl_divisorin_31 & ecl_div_signed_div)
    divisor_sign <= (div_ecl_x_msb & ecl_div_signed_div)
    adderin1_64 <= div_ecl_d_msb
    adderin2_64 <= ((ecl_div_signed_div & div_ecl_x_msb) ^ subtract)
    bit64_halfadd <= (adderin1_64 ^ adderin2_64)
    partial_qpredict <= (bit64_halfadd ^ (~(div_ecl_x_msb & ecl_div_signed_div)))
    partial_qpredict_l <= (~partial_qpredict)
    firstq <= ecl_div_dividend_sign
    firstlast_sub <= (((~ecl_div_almostlast_cycle) & (~ecl_div_muls)) & ((~ecl_div_signed_div) | (~(div_ecl_dividend_msb ^ (~div_ecl_xin_msb_l)))))
    ecl_div_keepx <= (~(ecl_div_ld_inputs | ecl_div_almostlast_cycle))
    ecl_div_subtract_l <= (~subtract)
    detect_zero <= (div_ecl_detect_zero_low & div_ecl_detect_zero_high)
    ecl_div_cin <= mux(ecl_div_last_cycle, last_cin, subtract)
    new_zero_rem_with_zero <= ((~ecl_div_ld_inputs) & ((~div_ecl_d_62) | ecl_div_almostlast_cycle))
    new_zero_rem_no_zero <= (zero_rem_q & new_zero_rem_with_zero)
    zero_rem_d <= mux(detect_zero, new_zero_rem_with_zero, new_zero_rem_no_zero)
    _last_cin_with_zero_1 = ((divisor_sign & (~div_ecl_d_62)) | (((~divisor_sign) & div_ecl_d_62) & (~new_zero_rem_with_zero)))
    last_cin_with_zero <= (ecl_div_signed_div & (_last_cin_with_zero_1 | ((divisor_sign & div_ecl_d_62) & new_zero_rem_with_zero)))
    _last_cin_no_zero_2 = ((divisor_sign & (~div_ecl_d_62)) | (((~divisor_sign) & div_ecl_d_62) & (~new_zero_rem_no_zero)))
    last_cin_no_zero <= (ecl_div_signed_div & (_last_cin_no_zero_2 | ((divisor_sign & div_ecl_d_62) & new_zero_rem_no_zero)))
    last_cin_next <= mux(detect_zero, last_cin_with_zero, last_cin_no_zero)
    inputs_neg_d <= (div_ecl_dividend_msb & div_ecl_divisorin_31)
    large_neg_ovfl <= (inputs_neg_q & (~gencc_in_msb_l_d1))
    ecl_div_sel_64b <= (ecl_div_div64 | ecl_div_muls)
    ecl_div_sel_u32 <= ((~ecl_div_sel_64b) & (~ecl_div_signed_div))
    ecl_div_sel_pos32 <= (((~ecl_div_sel_64b) & ecl_div_signed_div) & (gencc_in_msb_l_d1 | large_neg_ovfl))
    ecl_div_sel_neg32 <= ((((~ecl_div_sel_64b) & ecl_div_signed_div) & (~gencc_in_msb_l_d1)) & (~large_neg_ovfl))
    ecl_div_upper32_zero <= (upper32_equal_d1 & gencc_in_msb_l_d1)
    ecl_div_upper33_zero <= ((upper32_equal_d1 & gencc_in_msb_l_d1) & (~gencc_in_31_d1))
    ecl_div_upper33_one <= ((upper32_equal_d1 & (~gencc_in_msb_l_d1)) & gencc_in_31_d1)
    unsign_ovfl <= ((ecl_div_sel_u32 & (~ecl_div_upper32_zero)) & sel_div_d1)
    pos_ovfl <= ((ecl_div_sel_pos32 & (~ecl_div_upper33_zero)) & sel_div_d1)
    neg_ovfl <= ((ecl_div_sel_neg32 & (~ecl_div_upper33_one)) & sel_div_d1)
    div_v <= ((pos_ovfl | unsign_ovfl) | neg_ovfl)
    next_muls_c <= mux(div_state[1], div_ecl_cout32, muls_c)
    muls_rs1_data_31_m <= (~muls_rs1_31_m_l)
    ovfl_32 <= (((muls_rs1_data_31_w & rs2_data_31_w) & (~div_adder_out_31_w)) | (((~muls_rs1_data_31_w) & (~rs2_data_31_w)) & div_adder_out_31_w))
    next_muls_v <= mux(div_state[4], ovfl_32, muls_v)
    divcntl_ccr_cc_w2 <= cat(xcc, icc)
    div_state <= divstate_dff_q
    divstate_dff_si <= lit(0, width: 6)
    cntr <= cnt6_cntr
    q_next_nocout <= qnext_mux_dout
    qnext_mux_in0 <= cat(partial_qpredict, partial_qpredict_l)
    qnext_mux_in1 <= firstq.replicate(2)
    qnext_mux_sel0 <= (~ecl_div_ld_inputs)
    qnext_cout_mux_in0 <= q_next_nocout[1]
    qnext_cout_mux_in1 <= q_next_nocout[0]
    q_dff_si <= lit(0, width: 1)
    sub_next_nocout <= subnext_mux_dout
    subnext_mux_in0 <= firstlast_sub.replicate(2)
    subnext_mux_in1 <= cat(partial_qpredict, partial_qpredict_l)
    subnext_mux_sel0 <= (~ecl_div_keepx)
    subtract_cout_mux_in0 <= sub_next_nocout[1]
    subtract_cout_mux_in1 <= sub_next_nocout[0]
    sub_dff_si <= lit(0, width: 1)
    zero_rem_dff_si <= lit(0, width: 1)
    last_cin_dff_si <= lit(0, width: 1)
    inputs_neg_dff_si <= lit(0, width: 1)
    cc_sig_dff_din <= cat(
      div_ecl_upper32_equal, div_ecl_gencc_in_msb_l, div_ecl_gencc_in_31, ecl_div_sel_div,
      div_ecl_low32_nonzero
    )
    low32_nonzero_d1 <= cc_sig_dff_q[0]
    sel_div_d1 <= cc_sig_dff_q[1]
    gencc_in_31_d1 <= cc_sig_dff_q[2]
    gencc_in_msb_l_d1 <= cc_sig_dff_q[3]
    upper32_equal_d1 <= cc_sig_dff_q[4]
    cc_sig_dff_si <= lit(0, width: 5)
    muls_overlow_dff_din <= cat(muls_rs1_data_31_m, rs2_data_31_m, div_ecl_adder_out_31)
    div_adder_out_31_w <= muls_overlow_dff_q[0]
    rs2_data_31_w <= muls_overlow_dff_q[1]
    muls_rs1_data_31_w <= muls_overlow_dff_q[2]
    muls_overlow_dff_si <= lit(0, width: 3)
    muls_c_dff_si <= lit(0, width: 1)
    muls_v_dff_si <= lit(0, width: 1)
    next_state_0_0 <= (((go_idle | stay_idle) | mdqctl_divcntl_reset_div) | reset)
    next_state_1_1 <= (((go_run | stay_run) & (~mdqctl_divcntl_reset_div)) & (~reset))
    next_state_2_2 <= ((go_last_calc & (~mdqctl_divcntl_reset_div)) & (~reset))
    next_state_3_3 <= ((go_chk_ovfl & (~mdqctl_divcntl_reset_div)) & (~reset))
    next_state_4_4 <= ((go_fix_ovfl & (~mdqctl_divcntl_reset_div)) & (~reset))
    next_state_5_5 <= (((go_done | stay_done) & (~mdqctl_divcntl_reset_div)) & (~reset))
    next_state <= cat(
      next_state_5_5, next_state_4_4, next_state_3_3, next_state_2_2, next_state_1_1, next_state_0_0
    )
    xcc_2_2 <= ((upper32_equal_d1 & gencc_in_msb_l_d1) & (~low32_nonzero_d1))
    xcc_3_3 <= (((~gencc_in_msb_l_d1) & (~unsign_ovfl)) & (~pos_ovfl))
    xcc <= cat(xcc_3_3, xcc_2_2, lit(0, width: 1), lit(0, width: 1))
    icc_0_0 <= ((ecl_div_muls & sel_div_d1) & muls_c)
    icc_1_1 <= mux((ecl_div_muls & sel_div_d1), muls_v, div_v)
    icc_2_2 <= ((~low32_nonzero_d1) & (~div_v))
    icc_3_3 <= (((gencc_in_31_d1 & (~pos_ovfl)) | neg_ovfl) | unsign_ovfl)
    icc <= cat(icc_3_3, icc_2_2, icc_1_1, icc_0_0)
  end
end
