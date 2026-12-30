# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_ecl_mdqctl.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_ecl_mdqctl.v:42 (fixed configuration)
class SparcExuEclMdqctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_ecl_mdqctl"
  end

  output :mdqctl_divcntl_input_vld
  output :mdqctl_divcntl_reset_div
  output :mdqctl_divcntl_muldone
  output :ecl_div_div64
  output :ecl_div_signed_div
  output :ecl_div_muls
  output :mdqctl_wb_divthr_g, width: 2
  output :mdqctl_wb_divrd_g, width: 5
  output :mdqctl_wb_multhr_g, width: 2
  output :mdqctl_wb_mulrd_g, width: 5
  output :mdqctl_wb_divsetcc_g
  output :mdqctl_wb_mulsetcc_g
  output :mdqctl_wb_yreg_shift_g
  output :exu_mul_input_vld
  output :mdqctl_wb_yreg_wen_g
  output :ecl_div_mul_sext_rs1_e
  output :ecl_div_mul_sext_rs2_e
  output :ecl_div_mul_get_new_data
  output :ecl_div_mul_keep_data
  output :ecl_div_mul_get_32bit_data
  output :ecl_div_mul_wen
  output :div_zero_m
  input :clk
  input :se
  input :reset
  input :ifu_exu_muldivop_d, width: 5
  input :tid_d, width: 2
  input :ifu_exu_rd_d, width: 5
  input :tid_w1, width: 2
  input :flush_w1
  input :ifu_exu_inst_vld_w
  input :wb_divcntl_ack_g
  input :divcntl_wb_req_g
  input :byp_alu_rs1_data_31_e
  input :byp_alu_rs2_data_31_e
  input :mul_exu_ack
  input :ecl_div_sel_div
  input :ifu_exu_muls_d
  input :div_ecl_detect_zero_high
  input :div_ecl_detect_zero_low
  input :ifu_tlu_flush_w
  input :early_flush_w

  wire :div_data_next, width: 12
  wire :div_data, width: 12
  wire :new_div_vld
  wire :curr_div_vld
  wire :div_input_data_d, width: 12
  wire :mul_input_data_d, width: 10
  wire :mul_data, width: 10
  wire :mul_data_next, width: 10
  wire :new_mul_d
  wire :kill_thr_mul
  wire :mul_kill
  wire :invalid_mul_w
  wire :div_kill
  wire :kill_thr_div
  wire :mul_ready_next
  wire :mul_ready
  wire :mul_done_valid_c0
  wire :mul_done_valid_c1
  wire :mul_done_ack
  wire :mul_done_c0
  wire :mul_done_c1
  wire :mul_done_c2
  wire :mul_done_c3
  wire :isdiv_e_valid
  wire :isdiv_m_valid
  wire :ismul_e_valid
  wire :ismul_m_valid
  wire :isdiv_e
  wire :isdiv_m
  wire :isdiv_w
  wire :ismul_e
  wire :ismul_m
  wire :ismul_w
  wire :div_used
  wire :invalid_div_w
  wire :div_zero_e
  wire :go_mul_done
  wire :stay_mul_done
  wire :mul_done
  wire :next_mul_done
  wire :div_zero_unqual_m
  wire :div_data_mux_dout, width: 12
  wire :div_data_mux_in0, width: 12
  wire :div_data_mux_sel0
  wire :div_data_dff_q, width: 12
  wire :div_data_dff_si, width: 12
  wire :div_zero_e2m_si
  wire :isdiv_d2e_si
  wire :isdiv_e2m_si
  wire :isdiv_m2w_si
  wire :ismul_d2e_din
  wire :ismul_d2e_si
  wire :ismul_e2m_si
  wire :ismul_m2w_si
  wire :mul_data_dff_q, width: 10
  wire :mul_data_dff_si, width: 10
  wire :mul_ready_dff_si
  wire :dff_done_ack2c0_si
  wire :dff_done_c02c1_si
  wire :dff_done_c1c2_si
  wire :dff_done_c22c3_si
  wire :dff_done_c32c4_si
  wire :mulstate_dff_si

  instance :div_data_mux, Mux2ds87, SIZE: 12
  port [:div_data_mux, :dout] => :div_data_mux_dout
  port :div_data_mux_in0 => [:div_data_mux, :in0]
  port :div_input_data_d => [:div_data_mux, :in1]
  port :div_data_mux_sel0 => [:div_data_mux, :sel0]
  port :new_div_vld => [:div_data_mux, :sel1]

  instance :div_data_dff, DffrS285, SIZE: 12
  port :div_data_next => [:div_data_dff, :din]
  port :clk => [:div_data_dff, :clk]
  port :reset => [:div_data_dff, :rst]
  port [:div_data_dff, :q] => :div_data_dff_q
  port :se => [:div_data_dff, :se]
  port :div_data_dff_si => [:div_data_dff, :si]

  instance :div_zero_e2m, DffS0, SIZE: 1
  port :div_zero_e => [:div_zero_e2m, :din]
  port :clk => [:div_zero_e2m, :clk]
  port [:div_zero_e2m, :q] => :div_zero_unqual_m
  port :se => [:div_zero_e2m, :se]
  port :div_zero_e2m_si => [:div_zero_e2m, :si]

  instance :isdiv_d2e, DffS0, SIZE: 1
  port :new_div_vld => [:isdiv_d2e, :din]
  port :clk => [:isdiv_d2e, :clk]
  port [:isdiv_d2e, :q] => :isdiv_e
  port :se => [:isdiv_d2e, :se]
  port :isdiv_d2e_si => [:isdiv_d2e, :si]

  instance :isdiv_e2m, DffS0, SIZE: 1
  port :isdiv_e_valid => [:isdiv_e2m, :din]
  port :clk => [:isdiv_e2m, :clk]
  port [:isdiv_e2m, :q] => :isdiv_m
  port :se => [:isdiv_e2m, :se]
  port :isdiv_e2m_si => [:isdiv_e2m, :si]

  instance :isdiv_m2w, DffS0, SIZE: 1
  port :isdiv_m_valid => [:isdiv_m2w, :din]
  port :clk => [:isdiv_m2w, :clk]
  port [:isdiv_m2w, :q] => :isdiv_w
  port :se => [:isdiv_m2w, :se]
  port :isdiv_m2w_si => [:isdiv_m2w, :si]

  instance :ismul_d2e, DffS0, SIZE: 1
  port :ismul_d2e_din => [:ismul_d2e, :din]
  port :clk => [:ismul_d2e, :clk]
  port [:ismul_d2e, :q] => :ismul_e
  port :se => [:ismul_d2e, :se]
  port :ismul_d2e_si => [:ismul_d2e, :si]

  instance :ismul_e2m, DffS0, SIZE: 1
  port :ismul_e_valid => [:ismul_e2m, :din]
  port :clk => [:ismul_e2m, :clk]
  port [:ismul_e2m, :q] => :ismul_m
  port :se => [:ismul_e2m, :se]
  port :ismul_e2m_si => [:ismul_e2m, :si]

  instance :ismul_m2w, DffS0, SIZE: 1
  port :ismul_m_valid => [:ismul_m2w, :din]
  port :clk => [:ismul_m2w, :clk]
  port [:ismul_m2w, :q] => :ismul_w
  port :se => [:ismul_m2w, :se]
  port :ismul_m2w_si => [:ismul_m2w, :si]

  instance :mul_data_dff, DffS80, SIZE: 10
  port :mul_data_next => [:mul_data_dff, :din]
  port :clk => [:mul_data_dff, :clk]
  port [:mul_data_dff, :q] => :mul_data_dff_q
  port :se => [:mul_data_dff, :se]
  port :mul_data_dff_si => [:mul_data_dff, :si]

  instance :mul_ready_dff, DffS0, SIZE: 1
  port :mul_ready_next => [:mul_ready_dff, :din]
  port :clk => [:mul_ready_dff, :clk]
  port [:mul_ready_dff, :q] => :mul_ready
  port :se => [:mul_ready_dff, :se]
  port :mul_ready_dff_si => [:mul_ready_dff, :si]

  instance :dff_done_ack2c0, DffS0, SIZE: 1
  port :mul_done_ack => [:dff_done_ack2c0, :din]
  port :clk => [:dff_done_ack2c0, :clk]
  port [:dff_done_ack2c0, :q] => :mul_done_c0
  port :se => [:dff_done_ack2c0, :se]
  port :dff_done_ack2c0_si => [:dff_done_ack2c0, :si]

  instance :dff_done_c02c1, DffS0, SIZE: 1
  port :mul_done_valid_c0 => [:dff_done_c02c1, :din]
  port :clk => [:dff_done_c02c1, :clk]
  port [:dff_done_c02c1, :q] => :mul_done_c1
  port :se => [:dff_done_c02c1, :se]
  port :dff_done_c02c1_si => [:dff_done_c02c1, :si]

  instance :dff_done_c1c2, DffS0, SIZE: 1
  port :mul_done_valid_c1 => [:dff_done_c1c2, :din]
  port :clk => [:dff_done_c1c2, :clk]
  port [:dff_done_c1c2, :q] => :mul_done_c2
  port :se => [:dff_done_c1c2, :se]
  port :dff_done_c1c2_si => [:dff_done_c1c2, :si]

  instance :dff_done_c22c3, DffS0, SIZE: 1
  port :mul_done_c2 => [:dff_done_c22c3, :din]
  port :clk => [:dff_done_c22c3, :clk]
  port [:dff_done_c22c3, :q] => :mul_done_c3
  port :se => [:dff_done_c22c3, :se]
  port :dff_done_c22c3_si => [:dff_done_c22c3, :si]

  instance :dff_done_c32c4, DffS0, SIZE: 1
  port :mul_done_c3 => [:dff_done_c32c4, :din]
  port :clk => [:dff_done_c32c4, :clk]
  port [:dff_done_c32c4, :q] => :ecl_div_mul_wen
  port :se => [:dff_done_c32c4, :se]
  port :dff_done_c32c4_si => [:dff_done_c32c4, :si]

  instance :mulstate_dff, DffS0, SIZE: 1
  port :next_mul_done => [:mulstate_dff, :din]
  port :clk => [:mulstate_dff, :clk]
  port [:mulstate_dff, :q] => :mul_done
  port :se => [:mulstate_dff, :se]
  port :mulstate_dff_si => [:mulstate_dff, :si]

  behavior do
    div_used <= ((divcntl_wb_req_g & wb_divcntl_ack_g) & ecl_div_sel_div)
    new_div_vld <= (ifu_exu_muls_d | ifu_exu_muldivop_d[3])
    div_input_data_d <= cat(
      lit(1, width: 1), ifu_exu_muls_d, ifu_exu_muldivop_d[2], ifu_exu_muldivop_d[1],
      ifu_exu_muldivop_d[0], ifu_exu_rd_d, tid_d
    )
    div_zero_e <= (((isdiv_e & div_ecl_detect_zero_high) & div_ecl_detect_zero_low) & (~div_data[10]))
    invalid_div_w <= (isdiv_w & (((~ifu_exu_inst_vld_w) | ifu_tlu_flush_w) | early_flush_w))
    kill_thr_div <= ((~(div_data[1] ^ tid_w1[1])) & (~(div_data[0] ^ tid_w1[0])))
    div_kill <= (((flush_w1 & kill_thr_div) | invalid_div_w) | new_div_vld)
    curr_div_vld <= (((div_data[11] & (~div_zero_m)) & (~div_kill)) & (~div_used))
    div_zero_m <= (div_zero_unqual_m & isdiv_m)
    isdiv_e_valid <= (isdiv_e & (~div_kill))
    isdiv_m_valid <= (isdiv_m & (~div_kill))
    mdqctl_divcntl_reset_div <= ((~div_data[11]) | div_kill)
    mdqctl_divcntl_input_vld <= isdiv_e
    ecl_div_div64 <= div_data[9]
    ecl_div_signed_div <= div_data[8]
    ecl_div_muls <= div_data[10]
    mdqctl_wb_divrd_g <= div_data[6..2]
    mdqctl_wb_divthr_g <= div_data[1..0]
    mdqctl_wb_divsetcc_g <= (div_data[7] | div_data[10])
    mdqctl_wb_yreg_shift_g <= (div_used & div_data[10])
    ismul_e_valid <= (ismul_e & (~mul_kill))
    ismul_m_valid <= ((ismul_m & (~mul_kill)) & (~ismul_e))
    new_mul_d <= ifu_exu_muldivop_d[4]
    mul_input_data_d <= cat(ifu_exu_muldivop_d[2], ifu_exu_muldivop_d[1], ifu_exu_muldivop_d[0], ifu_exu_rd_d, tid_d)
    mul_data_next <= mux(new_mul_d, mul_input_data_d, mul_data)
    kill_thr_mul <= ((~(mul_data[1] ^ tid_w1[1])) & (~(mul_data[0] ^ tid_w1[0])))
    mul_kill <= ((flush_w1 & kill_thr_mul) | reset)
    invalid_mul_w <= (ismul_w & (~ifu_exu_inst_vld_w))
    ecl_div_mul_keep_data <= (~ismul_e)
    ecl_div_mul_get_new_data <= (ismul_e & mul_data[9])
    ecl_div_mul_get_32bit_data <= (ismul_e & (~mul_data[9]))
    ecl_div_mul_sext_rs1_e <= (byp_alu_rs1_data_31_e & mul_data[8])
    ecl_div_mul_sext_rs2_e <= (byp_alu_rs2_data_31_e & mul_data[8])
    mdqctl_wb_yreg_wen_g <= ((~mul_data[9]) & ecl_div_mul_wen)
    mdqctl_wb_multhr_g <= mul_data[1..0]
    mdqctl_wb_mulsetcc_g <= mul_data[7]
    mdqctl_wb_mulrd_g <= mul_data[6..2]
    mul_ready_next <= (ismul_e_valid | ((((mul_ready & (~mul_exu_ack)) & (~mul_kill)) & (~ismul_e)) & (~invalid_mul_w)))
    exu_mul_input_vld <= mul_ready
    mul_done_ack <= ((((mul_ready & (~mul_kill)) & (~ismul_e)) & mul_exu_ack) & (~invalid_mul_w))
    mul_done_valid_c0 <= (((mul_done_c0 & (~mul_kill)) & (~invalid_mul_w)) & (~ismul_e))
    mul_done_valid_c1 <= ((mul_done_c1 & (~mul_kill)) & (~ismul_e))
    go_mul_done <= ((~mul_done) & ecl_div_mul_wen)
    stay_mul_done <= (mul_done & ((~wb_divcntl_ack_g) | ecl_div_sel_div))
    next_mul_done <= ((~reset) & (go_mul_done | stay_mul_done))
    mdqctl_divcntl_muldone <= mul_done
    div_data_next <= div_data_mux_dout
    div_data_mux_in0 <= cat(curr_div_vld, div_data[10..0])
    div_data_mux_sel0 <= (~new_div_vld)
    div_data <= div_data_dff_q
    div_data_dff_si <= lit(0, width: 12)
    div_zero_e2m_si <= lit(0, width: 1)
    isdiv_d2e_si <= lit(0, width: 1)
    isdiv_e2m_si <= lit(0, width: 1)
    isdiv_m2w_si <= lit(0, width: 1)
    ismul_d2e_din <= ifu_exu_muldivop_d[4]
    ismul_d2e_si <= lit(0, width: 1)
    ismul_e2m_si <= lit(0, width: 1)
    ismul_m2w_si <= lit(0, width: 1)
    mul_data <= mul_data_dff_q
    mul_data_dff_si <= lit(0, width: 10)
    mul_ready_dff_si <= lit(0, width: 1)
    dff_done_ack2c0_si <= lit(0, width: 1)
    dff_done_c02c1_si <= lit(0, width: 1)
    dff_done_c1c2_si <= lit(0, width: 1)
    dff_done_c22c3_si <= lit(0, width: 1)
    dff_done_c32c4_si <= lit(0, width: 1)
    mulstate_dff_si <= lit(0, width: 1)
  end
end
