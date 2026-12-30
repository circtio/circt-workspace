# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_madp.v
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

# design/sys/iop/sparc/spu/rtl/spu_madp.v:33 (fixed configuration)
class SpuMadp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_madp"
  end

  output :spu_madp_evedata, width: 66
  output :spu_madp_odddata, width: 66
  output :spu_mul_op2_data, width: 64
  output :spu_madp_m_lt_n
  output :spu_madp_m_eq_n
  output :spu_madp_store_data, width: 64
  output :spu_madp_cout_oprnd_sub_mod
  output :spu_madp_e_eq_one
  output :spu_madp_mpa_addr_out, width: 36
  output :spu_madp_perr
  output :so
  output :spu_mul_op1_data, width: 64
  output :spu_madp_maaddr_reg, width: 48
  output :spu_madp_ldxa_data, width: 64
  input :spu_mamul_oprnd2_wen
  input :spu_mamul_oprnd2_bypass
  input :mul_data_out, width: 64
  input :spu_mared_data_sel_l, width: 4
  input :spu_mared_rdn_wen
  input :spu_mared_cin_oprnd_sub_mod
  input :spu_maexp_e_data_wen
  input :spu_maexp_shift_e
  input :spu_maaddr_mpa_incr_val, width: 5
  input :spu_maaddr_mpa_wen
  input :spu_maaddr_mpa_addrinc
  input :spu_mactl_mpa_sel
  input :spu_mactl_ldop
  input :spu_mactl_madp_parflop_wen
  input :spu_mactl_memmxsel_l, width: 3
  input :spu_mactl_force_perr
  input :spu_mamem_rd_eve_data, width: 66
  input :spu_mamem_rd_odd_data, width: 66
  input :spu_mamul_oprnd1_mxsel_l, width: 3
  input :spu_maaddr_mamem_eveodd_sel_l, width: 4
  input :spu_mamul_oprnd1_wen
  input :exu_spu_st_rs3_data_g2, width: 64
  input :lsu_spu_vload_data, width: 128
  input :spu_mactl_mactl_reg, width: 14
  input :spu_wen_maln_wen
  input :spu_mactl_mpa_wen
  input :spu_mactl_maaddr_wen
  input :spu_mactl_manp_wen
  input :spu_mactl_ldxa_data_w_sel_l, width: 4
  input :spu_mactl_ldxa_data_w_select
  input :se
  input :si
  input :sehold
  input :rclk

  wire :spu_madp_maaddr_reg_int, width: 48
  wire :spu_madp_mpa_addr, width: 40
  wire :spu_madp_oprnd2_data, width: 64
  wire :oprand_minus_modulus_or_mpa, width: 65
  wire :spu_madp_modulus, width: 64
  wire :spu_madp_mpa_or_m, width: 64
  wire :spu_madp_mpa_or_n_b, width: 64
  wire :spu_madp_mpa_mx, width: 40
  wire :carry_out
  wire :mulorred_data, width: 64
  wire :spu_madp_exp_e_data, width: 64
  wire :spu_madp_exp_e_data_q, width: 64
  wire :mulorred_data_q, width: 64
  wire :mul_ldlower_data_mx, width: 64
  wire :mul_ldlower_data_par, width: 2
  wire :mem_ldupper_data_par, width: 2
  wire :mul_ldlower_data_par_pre, width: 2
  wire :mem_ldupper_data_par_pre, width: 2
  wire :mem_ldupper_data_mx, width: 64
  wire :spu_madp_odddata_mx, width: 66
  wire :spu_madp_mem_rd_data, width: 64
  wire :spu_madp_evedata_mx, width: 66
  wire :spu_mamem_rd_data_unbuf, width: 66
  wire :spu_mamem_rd_data, width: 64
  wire :spu_madp_rdmem_pargen, width: 2
  wire :spu_madp_mpa_reg, width: 36
  wire :spu_madp_manp_reg, width: 64
  wire :spu_madp_lnupper_data, width: 64
  wire :spu_madp_lnlower_data, width: 64
  wire :testmode_l
  wire :read_data_q, width: 64
  wire :spu_madp_par_data, width: 2
  wire :mem_rddata_clk
  wire :spu_mul_op1_data_unbuf, width: 64
  wire :spu_madp_mamem_rddata_par, width: 2
  wire :spu_madp_upper_perr
  wire :spu_madp_lower_perr
  wire :spu_mactl_ldop_q
  wire :spu_madp_ldop_q_buf1
  wire :spu_madp_ldop_q_buf2
  wire :oprnd2_clk
  wire :spu_mactl_mpa_sel_q_upper
  wire :spu_mactl_mpa_sel_q_lower
  wire :spu_madp_mpa_sel_q_buf1_upper
  wire :spu_madp_mpa_sel_q_buf1_lower
  wire :spu_madp_mpa_sel_q_buf2_upper
  wire :spu_madp_mpa_sel_q_buf2_lower
  wire :spu_maaddr_mpa_incr_val_q, width: 5
  wire :spu_maaddr_mpa_incr_val_q_l, width: 5
  wire :spu_madp_mpa_or_n, width: 64
  wire :mpa_clk
  wire :modulus_clk
  wire :exp_e_data_clk
  wire :mem_ldupper_data_mx_l, width: 64
  wire :mulorred_data_clk
  wire :mul_ldlower_data_mx_l, width: 64
  wire :spu_madp_odddata_mx_l, width: 66
  wire :spu_madp_odddata_mx_sehold, width: 66
  wire :spu_madp_evedata_mx_l, width: 66
  wire :spu_madp_evedata_mx_sehold, width: 66
  wire :mampa_reg_clk
  wire :maaddr_reg_clk
  wire :manp_reg_clk
  wire :spu_madp_ldxa_data_a, width: 64
  wire :lnupper_data_clk
  wire :lnlower_data_clk
  wire :mamem_rd_data_mx_dout, width: 66
  wire :mamem_rd_data_mx_in2, width: 66
  wire :mamem_rd_data_mx_in3, width: 66
  wire :mamem_rd_data_mx_sel0_l
  wire :mamem_rd_data_mx_sel1_l
  wire :mamem_rd_data_mx_sel2_l
  wire :mamem_rd_data_mx_sel3_l
  wire :mem_rddata_lcd_enb_l
  wire :mem_rddata_ff_din, width: 64
  wire :mem_rddata_ff_q, width: 64
  wire :mem_rddata_ff_se
  wire :mem_rddata_ff_si, width: 64
  wire :oprnd1_mx_dout, width: 64
  wire :oprnd1_mx_in1, width: 64
  wire :oprnd1_mx_sel0_l
  wire :oprnd1_mx_sel1_l
  wire :oprnd1_mx_sel2_l
  wire :par_ff_q, width: 2
  wire :par_ff_si, width: 2
  wire :ldop_ff_si
  wire :oprnd2_mx2_dout, width: 64
  wire :oprnd2_lcd_enb_l
  wire :oprnd2_ff_q, width: 64
  wire :oprnd2_ff_se
  wire :oprnd2_ff_si, width: 64
  wire :spu_mactl_mpa_sel_upper_ff_se
  wire :spu_mactl_mpa_sel_upper_ff_si
  wire :spu_mactl_mpa_sel_lower_ff_se
  wire :spu_mactl_mpa_sel_lower_ff_si
  wire :mpa_or_m_mx_upper_dout, width: 32
  wire :mpa_or_m_mx_upper_in0, width: 32
  wire :mpa_or_m_mx_upper_in1, width: 32
  wire :mpa_or_m_mx_lower_dout, width: 32
  wire :mpa_or_m_mx_lower_in0, width: 32
  wire :mpa_or_m_mx_lower_in1, width: 32
  wire :spu_maaddr_mpa_incr_val_ff_q, width: 5
  wire :spu_maaddr_mpa_incr_val_ff_se
  wire :spu_maaddr_mpa_incr_val_ff_si, width: 5
  wire :mpa_or_n_mx_upper_dout, width: 32
  wire :mpa_or_n_mx_upper_in0, width: 32
  wire :mpa_or_n_mx_upper_in1, width: 32
  wire :mpa_or_n_mx_lower_dout, width: 32
  wire :mpa_or_n_mx_lower_in0, width: 32
  wire :mpa_or_n_mx_lower_in1, width: 32
  wire :mpa_pa_iss_mx_dout, width: 40
  wire :mpa_pa_iss_mx_in0, width: 40
  wire :mpa_pa_iss_mx_in1, width: 40
  wire :mpa_lcd_enb_l
  wire :mpa_ff_din, width: 40
  wire :mpa_ff_q, width: 40
  wire :mpa_ff_se
  wire :mpa_ff_si, width: 40
  wire :modulus_lcd_enb_l
  wire :modulus_ff_q, width: 64
  wire :modulus_ff_se
  wire :modulus_ff_si, width: 64
  wire :modred_data_mx3_dout, width: 64
  wire :modred_data_mx3_in1, width: 64
  wire :modred_data_mx3_in3, width: 64
  wire :modred_data_mx3_sel0_l
  wire :modred_data_mx3_sel1_l
  wire :modred_data_mx3_sel2_l
  wire :modred_data_mx3_sel3_l
  wire :exp_e_data_mx_dout, width: 64
  wire :exp_e_data_mx_in1, width: 64
  wire :exp_e_data_lcd_enb_l
  wire :exp_e_data_ff_q, width: 64
  wire :exp_e_data_ff_se
  wire :exp_e_data_ff_si, width: 64
  wire :mulorred_data_lcd_enb_l
  wire :mulorred_data_ff_q, width: 64
  wire :mulorred_data_ff_se
  wire :mulorred_data_ff_si, width: 64
  wire :mul_ldlower_mx_dout, width: 64
  wire :odd_data_mx_dout, width: 66
  wire :odd_data_mx_in0, width: 66
  wire :odd_data_mx_in1, width: 66
  wire :odd_data_mx_in2, width: 66
  wire :odd_data_mx_sel0_l
  wire :odd_data_mx_sel1_l
  wire :odd_data_mx_sel2_l
  wire :odddata_mx_sehold_dout, width: 66
  wire :mul_ldlower_ff_q, width: 66
  wire :mul_ldlower_ff_se
  wire :mul_ldlower_ff_si, width: 66
  wire :mem_data_ff_q, width: 64
  wire :mem_data_ff_se
  wire :mem_data_ff_si, width: 64
  wire :mem_ldupper_mx_dout, width: 64
  wire :eve_data_mx_dout, width: 66
  wire :eve_data_mx_in0, width: 66
  wire :eve_data_mx_in1, width: 66
  wire :eve_data_mx_in2, width: 66
  wire :eve_data_mx_sel0_l
  wire :eve_data_mx_sel1_l
  wire :eve_data_mx_sel2_l
  wire :evedata_mx_sehold_dout, width: 66
  wire :mem_ldupper_ff_q, width: 66
  wire :mem_ldupper_ff_se
  wire :mem_ldupper_ff_si, width: 66
  wire :mampa_reg_lcd_enb_l
  wire :mampa_reg_ff_din, width: 36
  wire :mampa_reg_ff_q, width: 36
  wire :mampa_reg_ff_se
  wire :mampa_reg_ff_si, width: 36
  wire :maaddr_reg_lcd_enb_l
  wire :maaddr_reg_ff_din, width: 48
  wire :maaddr_reg_ff_q, width: 48
  wire :maaddr_reg_ff_se
  wire :maaddr_reg_ff_si, width: 48
  wire :manp_reg_lcd_enb_l
  wire :manp_reg_ff_q, width: 64
  wire :manp_reg_ff_se
  wire :manp_reg_ff_si, width: 64
  wire :ldxa_data_a_mx_dout, width: 64
  wire :ldxa_data_a_mx_in0, width: 64
  wire :ldxa_data_a_mx_in1, width: 64
  wire :ldxa_data_a_mx_in3, width: 64
  wire :ldxa_data_a_mx_sel0_l
  wire :ldxa_data_a_mx_sel1_l
  wire :ldxa_data_a_mx_sel2_l
  wire :ldxa_data_a_mx_sel3_l
  wire :ldxa_data_mx_dout, width: 64
  wire :ldxa_data_mx_in1, width: 64
  wire :lnupper_data_lcd_enb_l
  wire :lnupper_data_ff_din, width: 64
  wire :lnupper_data_ff_q, width: 64
  wire :lnupper_data_ff_se
  wire :lnupper_data_ff_si, width: 64
  wire :lnlower_data_lcd_enb_l
  wire :lnlower_data_ff_din, width: 64
  wire :lnlower_data_ff_q, width: 64
  wire :lnlower_data_ff_se
  wire :lnlower_data_ff_si, width: 64
  wire :mul_ldlower_data_par_pre_0_0
  wire :mul_ldlower_data_par_pre_1_1
  wire :mul_ldlower_data_par_0_0
  wire :mul_ldlower_data_par_1_1
  wire :mem_ldupper_data_par_pre_0_0
  wire :mem_ldupper_data_par_pre_1_1
  wire :mem_ldupper_data_par_0_0
  wire :mem_ldupper_data_par_1_1

  instance :mamem_rd_data_mx, DpMux4ds388, SIZE: 66
  port [:mamem_rd_data_mx, :dout] => :mamem_rd_data_mx_dout
  port :spu_mamem_rd_eve_data => [:mamem_rd_data_mx, :in0]
  port :spu_mamem_rd_odd_data => [:mamem_rd_data_mx, :in1]
  port :mamem_rd_data_mx_in2 => [:mamem_rd_data_mx, :in2]
  port :mamem_rd_data_mx_in3 => [:mamem_rd_data_mx, :in3]
  port :mamem_rd_data_mx_sel0_l => [:mamem_rd_data_mx, :sel0_l]
  port :mamem_rd_data_mx_sel1_l => [:mamem_rd_data_mx, :sel1_l]
  port :mamem_rd_data_mx_sel2_l => [:mamem_rd_data_mx, :sel2_l]
  port :mamem_rd_data_mx_sel3_l => [:mamem_rd_data_mx, :sel3_l]

  instance :mem_rddata_lcd, ClkenBuf
  port [:mem_rddata_lcd, :clk] => :mem_rddata_clk
  port :rclk => [:mem_rddata_lcd, :rclk]
  port :mem_rddata_lcd_enb_l => [:mem_rddata_lcd, :enb_l]
  port :testmode_l => [:mem_rddata_lcd, :tmb_l]

  instance :mem_rddata_ff, DffS79, SIZE: 64
  port :mem_rddata_ff_din => [:mem_rddata_ff, :din]
  port :mem_rddata_clk => [:mem_rddata_ff, :clk]
  port [:mem_rddata_ff, :q] => :mem_rddata_ff_q
  port :mem_rddata_ff_se => [:mem_rddata_ff, :se]
  port :mem_rddata_ff_si => [:mem_rddata_ff, :si]

  instance :oprnd1_mx, DpMux3ds252, SIZE: 64
  port [:oprnd1_mx, :dout] => :oprnd1_mx_dout
  port :read_data_q => [:oprnd1_mx, :in0]
  port :oprnd1_mx_in1 => [:oprnd1_mx, :in1]
  port :spu_madp_manp_reg => [:oprnd1_mx, :in2]
  port :oprnd1_mx_sel0_l => [:oprnd1_mx, :sel0_l]
  port :oprnd1_mx_sel1_l => [:oprnd1_mx, :sel1_l]
  port :oprnd1_mx_sel2_l => [:oprnd1_mx, :sel2_l]

  instance :par_ff, DffS76, SIZE: 2
  port :spu_madp_mamem_rddata_par => [:par_ff, :din]
  port :rclk => [:par_ff, :clk]
  port [:par_ff, :q] => :par_ff_q
  port :se => [:par_ff, :se]
  port :par_ff_si => [:par_ff, :si]

  instance :ldop_ff, DffS0, SIZE: 1
  port :spu_mactl_ldop => [:ldop_ff, :din]
  port :rclk => [:ldop_ff, :clk]
  port [:ldop_ff, :q] => :spu_mactl_ldop_q
  port :se => [:ldop_ff, :se]
  port :ldop_ff_si => [:ldop_ff, :si]

  instance :oprnd2_mx2, DpMux2es277, SIZE: 64
  port [:oprnd2_mx2, :dout] => :oprnd2_mx2_dout
  port :spu_mamem_rd_data => [:oprnd2_mx2, :in0]
  port :mul_data_out => [:oprnd2_mx2, :in1]
  port :spu_mamul_oprnd2_bypass => [:oprnd2_mx2, :sel]

  instance :oprnd2_lcd, ClkenBuf
  port [:oprnd2_lcd, :clk] => :oprnd2_clk
  port :rclk => [:oprnd2_lcd, :rclk]
  port :oprnd2_lcd_enb_l => [:oprnd2_lcd, :enb_l]
  port :testmode_l => [:oprnd2_lcd, :tmb_l]

  instance :oprnd2_ff, DffS79, SIZE: 64
  port :spu_madp_oprnd2_data => [:oprnd2_ff, :din]
  port :oprnd2_clk => [:oprnd2_ff, :clk]
  port [:oprnd2_ff, :q] => :oprnd2_ff_q
  port :oprnd2_ff_se => [:oprnd2_ff, :se]
  port :oprnd2_ff_si => [:oprnd2_ff, :si]

  instance :spu_mactl_mpa_sel_upper_ff, DffS0, SIZE: 1
  port :spu_mactl_mpa_sel => [:spu_mactl_mpa_sel_upper_ff, :din]
  port :rclk => [:spu_mactl_mpa_sel_upper_ff, :clk]
  port [:spu_mactl_mpa_sel_upper_ff, :q] => :spu_mactl_mpa_sel_q_upper
  port :spu_mactl_mpa_sel_upper_ff_se => [:spu_mactl_mpa_sel_upper_ff, :se]
  port :spu_mactl_mpa_sel_upper_ff_si => [:spu_mactl_mpa_sel_upper_ff, :si]

  instance :spu_mactl_mpa_sel_lower_ff, DffS0, SIZE: 1
  port :spu_mactl_mpa_sel => [:spu_mactl_mpa_sel_lower_ff, :din]
  port :rclk => [:spu_mactl_mpa_sel_lower_ff, :clk]
  port [:spu_mactl_mpa_sel_lower_ff, :q] => :spu_mactl_mpa_sel_q_lower
  port :spu_mactl_mpa_sel_lower_ff_se => [:spu_mactl_mpa_sel_lower_ff, :se]
  port :spu_mactl_mpa_sel_lower_ff_si => [:spu_mactl_mpa_sel_lower_ff, :si]

  instance :mpa_or_m_mx_upper, DpMux2es, SIZE: 32
  port [:mpa_or_m_mx_upper, :dout] => :mpa_or_m_mx_upper_dout
  port :mpa_or_m_mx_upper_in0 => [:mpa_or_m_mx_upper, :in0]
  port :mpa_or_m_mx_upper_in1 => [:mpa_or_m_mx_upper, :in1]
  port :spu_madp_mpa_sel_q_buf1_upper => [:mpa_or_m_mx_upper, :sel]

  instance :mpa_or_m_mx_lower, DpMux2es, SIZE: 32
  port [:mpa_or_m_mx_lower, :dout] => :mpa_or_m_mx_lower_dout
  port :mpa_or_m_mx_lower_in0 => [:mpa_or_m_mx_lower, :in0]
  port :mpa_or_m_mx_lower_in1 => [:mpa_or_m_mx_lower, :in1]
  port :spu_madp_mpa_sel_q_buf1_lower => [:mpa_or_m_mx_lower, :sel]

  instance :spu_maaddr_mpa_incr_val_ff, DffS101, SIZE: 5
  port :spu_maaddr_mpa_incr_val => [:spu_maaddr_mpa_incr_val_ff, :din]
  port :rclk => [:spu_maaddr_mpa_incr_val_ff, :clk]
  port [:spu_maaddr_mpa_incr_val_ff, :q] => :spu_maaddr_mpa_incr_val_ff_q
  port :spu_maaddr_mpa_incr_val_ff_se => [:spu_maaddr_mpa_incr_val_ff, :se]
  port :spu_maaddr_mpa_incr_val_ff_si => [:spu_maaddr_mpa_incr_val_ff, :si]

  instance :mpa_or_n_mx_upper, DpMux2es, SIZE: 32
  port [:mpa_or_n_mx_upper, :dout] => :mpa_or_n_mx_upper_dout
  port :mpa_or_n_mx_upper_in0 => [:mpa_or_n_mx_upper, :in0]
  port :mpa_or_n_mx_upper_in1 => [:mpa_or_n_mx_upper, :in1]
  port :spu_madp_mpa_sel_q_buf2_upper => [:mpa_or_n_mx_upper, :sel]

  instance :mpa_or_n_mx_lower, DpMux2es, SIZE: 32
  port [:mpa_or_n_mx_lower, :dout] => :mpa_or_n_mx_lower_dout
  port :mpa_or_n_mx_lower_in0 => [:mpa_or_n_mx_lower, :in0]
  port :mpa_or_n_mx_lower_in1 => [:mpa_or_n_mx_lower, :in1]
  port :spu_madp_mpa_sel_q_buf2_lower => [:mpa_or_n_mx_lower, :sel]

  instance :mpa_pa_iss_mx, DpMux2es389, SIZE: 40
  port [:mpa_pa_iss_mx, :dout] => :mpa_pa_iss_mx_dout
  port :mpa_pa_iss_mx_in0 => [:mpa_pa_iss_mx, :in0]
  port :mpa_pa_iss_mx_in1 => [:mpa_pa_iss_mx, :in1]
  port :spu_maaddr_mpa_addrinc => [:mpa_pa_iss_mx, :sel]

  instance :mpa_lcd, ClkenBuf
  port [:mpa_lcd, :clk] => :mpa_clk
  port :rclk => [:mpa_lcd, :rclk]
  port :mpa_lcd_enb_l => [:mpa_lcd, :enb_l]
  port :testmode_l => [:mpa_lcd, :tmb_l]

  instance :mpa_ff, DffS126, SIZE: 40
  port :mpa_ff_din => [:mpa_ff, :din]
  port :mpa_clk => [:mpa_ff, :clk]
  port [:mpa_ff, :q] => :mpa_ff_q
  port :mpa_ff_se => [:mpa_ff, :se]
  port :mpa_ff_si => [:mpa_ff, :si]

  instance :modulus_lcd, ClkenBuf
  port [:modulus_lcd, :clk] => :modulus_clk
  port :rclk => [:modulus_lcd, :rclk]
  port :modulus_lcd_enb_l => [:modulus_lcd, :enb_l]
  port :testmode_l => [:modulus_lcd, :tmb_l]

  instance :modulus_ff, DffS79, SIZE: 64
  port :spu_mamem_rd_data => [:modulus_ff, :din]
  port :modulus_clk => [:modulus_ff, :clk]
  port [:modulus_ff, :q] => :modulus_ff_q
  port :modulus_ff_se => [:modulus_ff, :se]
  port :modulus_ff_si => [:modulus_ff, :si]

  instance :modred_data_mx3, DpMux4ds278, SIZE: 64
  port [:modred_data_mx3, :dout] => :modred_data_mx3_dout
  port :mul_data_out => [:modred_data_mx3, :in0]
  port :modred_data_mx3_in1 => [:modred_data_mx3, :in1]
  port :spu_mul_op2_data => [:modred_data_mx3, :in2]
  port :modred_data_mx3_in3 => [:modred_data_mx3, :in3]
  port :modred_data_mx3_sel0_l => [:modred_data_mx3, :sel0_l]
  port :modred_data_mx3_sel1_l => [:modred_data_mx3, :sel1_l]
  port :modred_data_mx3_sel2_l => [:modred_data_mx3, :sel2_l]
  port :modred_data_mx3_sel3_l => [:modred_data_mx3, :sel3_l]

  instance :exp_e_data_mx, DpMux2es277, SIZE: 64
  port [:exp_e_data_mx, :dout] => :exp_e_data_mx_dout
  port :spu_mamem_rd_data => [:exp_e_data_mx, :in0]
  port :exp_e_data_mx_in1 => [:exp_e_data_mx, :in1]
  port :spu_maexp_shift_e => [:exp_e_data_mx, :sel]

  instance :exp_e_data_lcd, ClkenBuf
  port [:exp_e_data_lcd, :clk] => :exp_e_data_clk
  port :rclk => [:exp_e_data_lcd, :rclk]
  port :exp_e_data_lcd_enb_l => [:exp_e_data_lcd, :enb_l]
  port :testmode_l => [:exp_e_data_lcd, :tmb_l]

  instance :exp_e_data_ff, DffS79, SIZE: 64
  port :spu_madp_exp_e_data => [:exp_e_data_ff, :din]
  port :exp_e_data_clk => [:exp_e_data_ff, :clk]
  port [:exp_e_data_ff, :q] => :exp_e_data_ff_q
  port :exp_e_data_ff_se => [:exp_e_data_ff, :se]
  port :exp_e_data_ff_si => [:exp_e_data_ff, :si]

  instance :mulorred_data_lcd, ClkenBuf
  port [:mulorred_data_lcd, :clk] => :mulorred_data_clk
  port :rclk => [:mulorred_data_lcd, :rclk]
  port :mulorred_data_lcd_enb_l => [:mulorred_data_lcd, :enb_l]
  port :testmode_l => [:mulorred_data_lcd, :tmb_l]

  instance :mulorred_data_ff, DffS79, SIZE: 64
  port :mulorred_data => [:mulorred_data_ff, :din]
  port :mulorred_data_clk => [:mulorred_data_ff, :clk]
  port [:mulorred_data_ff, :q] => :mulorred_data_ff_q
  port :mulorred_data_ff_se => [:mulorred_data_ff, :se]
  port :mulorred_data_ff_si => [:mulorred_data_ff, :si]

  instance :mul_ldlower_mx, DpMux2es277, SIZE: 64
  port [:mul_ldlower_mx, :dout] => :mul_ldlower_mx_dout
  port :mulorred_data_q => [:mul_ldlower_mx, :in0]
  port :spu_madp_lnlower_data => [:mul_ldlower_mx, :in1]
  port :spu_madp_ldop_q_buf1 => [:mul_ldlower_mx, :sel]

  instance :odd_data_mx, DpMux3ds390, SIZE: 66
  port [:odd_data_mx, :dout] => :odd_data_mx_dout
  port :odd_data_mx_in0 => [:odd_data_mx, :in0]
  port :odd_data_mx_in1 => [:odd_data_mx, :in1]
  port :odd_data_mx_in2 => [:odd_data_mx, :in2]
  port :odd_data_mx_sel0_l => [:odd_data_mx, :sel0_l]
  port :odd_data_mx_sel1_l => [:odd_data_mx, :sel1_l]
  port :odd_data_mx_sel2_l => [:odd_data_mx, :sel2_l]

  instance :odddata_mx_sehold, DpMux2es391, SIZE: 66
  port [:odddata_mx_sehold, :dout] => :odddata_mx_sehold_dout
  port :spu_madp_odddata_mx => [:odddata_mx_sehold, :in0]
  port :spu_madp_odddata => [:odddata_mx_sehold, :in1]
  port :sehold => [:odddata_mx_sehold, :sel]

  instance :mul_ldlower_ff, DffS392, SIZE: 66
  port :spu_madp_odddata_mx_sehold => [:mul_ldlower_ff, :din]
  port :rclk => [:mul_ldlower_ff, :clk]
  port [:mul_ldlower_ff, :q] => :mul_ldlower_ff_q
  port :mul_ldlower_ff_se => [:mul_ldlower_ff, :se]
  port :mul_ldlower_ff_si => [:mul_ldlower_ff, :si]

  instance :mem_data_ff, DffS79, SIZE: 64
  port :spu_mamem_rd_data => [:mem_data_ff, :din]
  port :rclk => [:mem_data_ff, :clk]
  port [:mem_data_ff, :q] => :mem_data_ff_q
  port :mem_data_ff_se => [:mem_data_ff, :se]
  port :mem_data_ff_si => [:mem_data_ff, :si]

  instance :mem_ldupper_mx, DpMux2es277, SIZE: 64
  port [:mem_ldupper_mx, :dout] => :mem_ldupper_mx_dout
  port :spu_madp_mem_rd_data => [:mem_ldupper_mx, :in0]
  port :spu_madp_lnupper_data => [:mem_ldupper_mx, :in1]
  port :spu_madp_ldop_q_buf2 => [:mem_ldupper_mx, :sel]

  instance :eve_data_mx, DpMux3ds390, SIZE: 66
  port [:eve_data_mx, :dout] => :eve_data_mx_dout
  port :eve_data_mx_in0 => [:eve_data_mx, :in0]
  port :eve_data_mx_in1 => [:eve_data_mx, :in1]
  port :eve_data_mx_in2 => [:eve_data_mx, :in2]
  port :eve_data_mx_sel0_l => [:eve_data_mx, :sel0_l]
  port :eve_data_mx_sel1_l => [:eve_data_mx, :sel1_l]
  port :eve_data_mx_sel2_l => [:eve_data_mx, :sel2_l]

  instance :evedata_mx_sehold, DpMux2es391, SIZE: 66
  port [:evedata_mx_sehold, :dout] => :evedata_mx_sehold_dout
  port :spu_madp_evedata_mx => [:evedata_mx_sehold, :in0]
  port :spu_madp_evedata => [:evedata_mx_sehold, :in1]
  port :sehold => [:evedata_mx_sehold, :sel]

  instance :mem_ldupper_ff, DffS392, SIZE: 66
  port :spu_madp_evedata_mx_sehold => [:mem_ldupper_ff, :din]
  port :rclk => [:mem_ldupper_ff, :clk]
  port [:mem_ldupper_ff, :q] => :mem_ldupper_ff_q
  port :mem_ldupper_ff_se => [:mem_ldupper_ff, :se]
  port :mem_ldupper_ff_si => [:mem_ldupper_ff, :si]

  instance :mampa_reg_lcd, ClkenBuf
  port [:mampa_reg_lcd, :clk] => :mampa_reg_clk
  port :rclk => [:mampa_reg_lcd, :rclk]
  port :mampa_reg_lcd_enb_l => [:mampa_reg_lcd, :enb_l]
  port :testmode_l => [:mampa_reg_lcd, :tmb_l]

  instance :mampa_reg_ff, DffS279, SIZE: 36
  port :mampa_reg_ff_din => [:mampa_reg_ff, :din]
  port :mampa_reg_clk => [:mampa_reg_ff, :clk]
  port [:mampa_reg_ff, :q] => :mampa_reg_ff_q
  port :mampa_reg_ff_se => [:mampa_reg_ff, :se]
  port :mampa_reg_ff_si => [:mampa_reg_ff, :si]

  instance :maaddr_reg_lcd, ClkenBuf
  port [:maaddr_reg_lcd, :clk] => :maaddr_reg_clk
  port :rclk => [:maaddr_reg_lcd, :rclk]
  port :maaddr_reg_lcd_enb_l => [:maaddr_reg_lcd, :enb_l]
  port :testmode_l => [:maaddr_reg_lcd, :tmb_l]

  instance :maaddr_reg_ff, DffS144, SIZE: 48
  port :maaddr_reg_ff_din => [:maaddr_reg_ff, :din]
  port :maaddr_reg_clk => [:maaddr_reg_ff, :clk]
  port [:maaddr_reg_ff, :q] => :maaddr_reg_ff_q
  port :maaddr_reg_ff_se => [:maaddr_reg_ff, :se]
  port :maaddr_reg_ff_si => [:maaddr_reg_ff, :si]

  instance :manp_reg_lcd, ClkenBuf
  port [:manp_reg_lcd, :clk] => :manp_reg_clk
  port :rclk => [:manp_reg_lcd, :rclk]
  port :manp_reg_lcd_enb_l => [:manp_reg_lcd, :enb_l]
  port :testmode_l => [:manp_reg_lcd, :tmb_l]

  instance :manp_reg_ff, DffS79, SIZE: 64
  port :exu_spu_st_rs3_data_g2 => [:manp_reg_ff, :din]
  port :manp_reg_clk => [:manp_reg_ff, :clk]
  port [:manp_reg_ff, :q] => :manp_reg_ff_q
  port :manp_reg_ff_se => [:manp_reg_ff, :se]
  port :manp_reg_ff_si => [:manp_reg_ff, :si]

  instance :ldxa_data_a_mx, DpMux4ds278, SIZE: 64
  port [:ldxa_data_a_mx, :dout] => :ldxa_data_a_mx_dout
  port :ldxa_data_a_mx_in0 => [:ldxa_data_a_mx, :in0]
  port :ldxa_data_a_mx_in1 => [:ldxa_data_a_mx, :in1]
  port :spu_madp_manp_reg => [:ldxa_data_a_mx, :in2]
  port :ldxa_data_a_mx_in3 => [:ldxa_data_a_mx, :in3]
  port :ldxa_data_a_mx_sel0_l => [:ldxa_data_a_mx, :sel0_l]
  port :ldxa_data_a_mx_sel1_l => [:ldxa_data_a_mx, :sel1_l]
  port :ldxa_data_a_mx_sel2_l => [:ldxa_data_a_mx, :sel2_l]
  port :ldxa_data_a_mx_sel3_l => [:ldxa_data_a_mx, :sel3_l]

  instance :ldxa_data_mx, DpMux2es277, SIZE: 64
  port [:ldxa_data_mx, :dout] => :ldxa_data_mx_dout
  port :spu_madp_ldxa_data_a => [:ldxa_data_mx, :in0]
  port :ldxa_data_mx_in1 => [:ldxa_data_mx, :in1]
  port :spu_mactl_ldxa_data_w_select => [:ldxa_data_mx, :sel]

  instance :lnupper_data_lcd, ClkenBuf
  port [:lnupper_data_lcd, :clk] => :lnupper_data_clk
  port :rclk => [:lnupper_data_lcd, :rclk]
  port :lnupper_data_lcd_enb_l => [:lnupper_data_lcd, :enb_l]
  port :testmode_l => [:lnupper_data_lcd, :tmb_l]

  instance :lnupper_data_ff, DffS79, SIZE: 64
  port :lnupper_data_ff_din => [:lnupper_data_ff, :din]
  port :lnupper_data_clk => [:lnupper_data_ff, :clk]
  port [:lnupper_data_ff, :q] => :lnupper_data_ff_q
  port :lnupper_data_ff_se => [:lnupper_data_ff, :se]
  port :lnupper_data_ff_si => [:lnupper_data_ff, :si]

  instance :lnlower_data_lcd, ClkenBuf
  port [:lnlower_data_lcd, :clk] => :lnlower_data_clk
  port :rclk => [:lnlower_data_lcd, :rclk]
  port :lnlower_data_lcd_enb_l => [:lnlower_data_lcd, :enb_l]
  port :testmode_l => [:lnlower_data_lcd, :tmb_l]

  instance :lnlower_data_ff, DffS79, SIZE: 64
  port :lnlower_data_ff_din => [:lnlower_data_ff, :din]
  port :lnlower_data_clk => [:lnlower_data_ff, :clk]
  port [:lnlower_data_ff, :q] => :lnlower_data_ff_q
  port :lnlower_data_ff_se => [:lnlower_data_ff, :se]
  port :lnlower_data_ff_si => [:lnlower_data_ff, :si]

  behavior do
    testmode_l <= (~se)
    spu_mamem_rd_data <= spu_mamem_rd_data_unbuf[63..0]
    spu_mul_op1_data <= spu_mul_op1_data_unbuf
    spu_madp_mamem_rddata_par <= spu_mamem_rd_data_unbuf[65..64]
    spu_madp_upper_perr <= (spu_madp_par_data[1] ^ (~spu_madp_rdmem_pargen[1]))
    spu_madp_lower_perr <= (spu_madp_par_data[0] ^ (~spu_madp_rdmem_pargen[0]))
    spu_madp_perr <= (spu_madp_upper_perr | spu_madp_lower_perr)
    spu_madp_ldop_q_buf1 <= spu_mactl_ldop_q
    spu_madp_ldop_q_buf2 <= spu_mactl_ldop_q
    spu_madp_mpa_sel_q_buf1_upper <= spu_mactl_mpa_sel_q_upper
    spu_madp_mpa_sel_q_buf1_lower <= spu_mactl_mpa_sel_q_lower
    spu_madp_mpa_sel_q_buf2_upper <= spu_mactl_mpa_sel_q_upper
    spu_madp_mpa_sel_q_buf2_lower <= spu_mactl_mpa_sel_q_lower
    spu_maaddr_mpa_incr_val_q_l <= (~spu_maaddr_mpa_incr_val_q)
    spu_madp_mpa_or_n_b <= (~spu_madp_mpa_or_n)
    spu_madp_mpa_addr_out <= spu_madp_mpa_addr[38..3]
    _oprand_minus_modulus_or_mpa_1 = (cat(lit(0, width: 1), spu_madp_mpa_or_m) + cat(lit(0, width: 1), spu_madp_mpa_or_n_b)).resize(65)
    oprand_minus_modulus_or_mpa <= (_oprand_minus_modulus_or_mpa_1 + cat(lit(0, width: 64), spu_mared_cin_oprnd_sub_mod)).resize(65)
    carry_out <= oprand_minus_modulus_or_mpa[64]
    spu_madp_cout_oprnd_sub_mod <= carry_out
    spu_madp_m_lt_n <= (~carry_out)
    spu_madp_m_eq_n <= (spu_mul_op2_data == spu_madp_modulus)
    spu_madp_store_data <= spu_madp_modulus
    spu_madp_e_eq_one <= spu_madp_exp_e_data_q[63]
    mul_ldlower_data_mx_l <= (~mul_ldlower_data_mx)
    spu_madp_odddata_mx <= (~spu_madp_odddata_mx_l)
    mem_ldupper_data_mx_l <= (~mem_ldupper_data_mx)
    spu_madp_evedata_mx <= (~spu_madp_evedata_mx_l)
    spu_madp_rdmem_pargen <= mem_ldupper_data_par_pre
    spu_madp_maaddr_reg <= spu_madp_maaddr_reg_int
    spu_mamem_rd_data_unbuf <= mamem_rd_data_mx_dout
    mamem_rd_data_mx_in2 <= lit(0x30000000000000000, width: 66)
    mamem_rd_data_mx_in3 <= cat(spu_madp_par_data, read_data_q)
    mamem_rd_data_mx_sel0_l <= spu_maaddr_mamem_eveodd_sel_l[0]
    mamem_rd_data_mx_sel1_l <= spu_maaddr_mamem_eveodd_sel_l[1]
    mamem_rd_data_mx_sel2_l <= spu_maaddr_mamem_eveodd_sel_l[2]
    mamem_rd_data_mx_sel3_l <= spu_maaddr_mamem_eveodd_sel_l[3]
    mem_rddata_lcd_enb_l <= (~spu_mamul_oprnd1_wen)
    mem_rddata_ff_din <= spu_mamem_rd_data_unbuf[63..0]
    read_data_q <= mem_rddata_ff_q
    mem_rddata_ff_se <= lit(0, width: 1)
    mem_rddata_ff_si <= lit(0, width: 64)
    spu_mul_op1_data_unbuf <= oprnd1_mx_dout
    oprnd1_mx_in1 <= spu_mamem_rd_data_unbuf[63..0]
    oprnd1_mx_sel0_l <= spu_mamul_oprnd1_mxsel_l[0]
    oprnd1_mx_sel1_l <= spu_mamul_oprnd1_mxsel_l[1]
    oprnd1_mx_sel2_l <= spu_mamul_oprnd1_mxsel_l[2]
    spu_madp_par_data <= par_ff_q
    par_ff_si <= lit(0, width: 2)
    ldop_ff_si <= lit(0, width: 1)
    spu_madp_oprnd2_data <= oprnd2_mx2_dout
    oprnd2_lcd_enb_l <= (~spu_mamul_oprnd2_wen)
    spu_mul_op2_data <= oprnd2_ff_q
    oprnd2_ff_se <= lit(0, width: 1)
    oprnd2_ff_si <= lit(0, width: 64)
    spu_mactl_mpa_sel_upper_ff_se <= lit(0, width: 1)
    spu_mactl_mpa_sel_upper_ff_si <= lit(0, width: 1)
    spu_mactl_mpa_sel_lower_ff_se <= lit(0, width: 1)
    spu_mactl_mpa_sel_lower_ff_si <= lit(0, width: 1)
    mpa_or_m_mx_upper_in0 <= spu_mul_op2_data[63..32]
    mpa_or_m_mx_upper_in1 <= cat(lit(0, width: 24), spu_madp_mpa_addr[39..32])
    mpa_or_m_mx_lower_in0 <= spu_mul_op2_data[31..0]
    mpa_or_m_mx_lower_in1 <= spu_madp_mpa_addr[31..0]
    spu_maaddr_mpa_incr_val_q <= spu_maaddr_mpa_incr_val_ff_q
    spu_maaddr_mpa_incr_val_ff_se <= lit(0, width: 1)
    spu_maaddr_mpa_incr_val_ff_si <= lit(0, width: 5)
    mpa_or_n_mx_upper_in0 <= spu_madp_modulus[63..32]
    mpa_or_n_mx_upper_in1 <= lit(0xffffffff, width: 32)
    mpa_or_n_mx_lower_in0 <= spu_madp_modulus[31..0]
    mpa_or_n_mx_lower_in1 <= cat(lit(0xffffff, width: 24), lit(7, width: 3), spu_maaddr_mpa_incr_val_q_l)
    spu_madp_mpa_mx <= mpa_pa_iss_mx_dout
    mpa_pa_iss_mx_in0 <= cat(lit(0, width: 1), spu_madp_mpa_reg, lit(0, width: 3))
    mpa_pa_iss_mx_in1 <= oprand_minus_modulus_or_mpa[39..0]
    mpa_lcd_enb_l <= (~spu_maaddr_mpa_wen)
    mpa_ff_din <= cat(spu_madp_mpa_mx[39..3], lit(0, width: 3))
    spu_madp_mpa_addr <= mpa_ff_q
    mpa_ff_se <= lit(0, width: 1)
    mpa_ff_si <= lit(0, width: 40)
    modulus_lcd_enb_l <= (~spu_mared_rdn_wen)
    spu_madp_modulus <= modulus_ff_q
    modulus_ff_se <= lit(0, width: 1)
    modulus_ff_si <= lit(0, width: 64)
    mulorred_data <= modred_data_mx3_dout
    modred_data_mx3_in1 <= lit(0, width: 64)
    modred_data_mx3_in3 <= oprand_minus_modulus_or_mpa[63..0]
    modred_data_mx3_sel0_l <= spu_mared_data_sel_l[0]
    modred_data_mx3_sel1_l <= spu_mared_data_sel_l[1]
    modred_data_mx3_sel2_l <= spu_mared_data_sel_l[2]
    modred_data_mx3_sel3_l <= spu_mared_data_sel_l[3]
    spu_madp_exp_e_data <= exp_e_data_mx_dout
    exp_e_data_mx_in1 <= cat(spu_madp_exp_e_data_q[62..0], lit(0, width: 1))
    exp_e_data_lcd_enb_l <= (~spu_maexp_e_data_wen)
    spu_madp_exp_e_data_q <= exp_e_data_ff_q
    exp_e_data_ff_se <= lit(0, width: 1)
    exp_e_data_ff_si <= lit(0, width: 64)
    mulorred_data_lcd_enb_l <= (~spu_mactl_madp_parflop_wen)
    mulorred_data_q <= mulorred_data_ff_q
    mulorred_data_ff_se <= lit(0, width: 1)
    mulorred_data_ff_si <= lit(0, width: 64)
    mul_ldlower_data_mx <= mul_ldlower_mx_dout
    spu_madp_odddata_mx_l <= odd_data_mx_dout
    odd_data_mx_in0 <= cat(mul_ldlower_data_par, mul_ldlower_data_mx_l)
    odd_data_mx_in1 <= cat(mem_ldupper_data_par, mem_ldupper_data_mx_l)
    odd_data_mx_in2 <= cat(mul_ldlower_data_par, mul_ldlower_data_mx_l)
    odd_data_mx_sel0_l <= spu_mactl_memmxsel_l[0]
    odd_data_mx_sel1_l <= spu_mactl_memmxsel_l[1]
    odd_data_mx_sel2_l <= spu_mactl_memmxsel_l[2]
    spu_madp_odddata_mx_sehold <= odddata_mx_sehold_dout
    spu_madp_odddata <= mul_ldlower_ff_q
    mul_ldlower_ff_se <= lit(0, width: 1)
    mul_ldlower_ff_si <= lit(0, width: 66)
    spu_madp_mem_rd_data <= mem_data_ff_q
    mem_data_ff_se <= lit(0, width: 1)
    mem_data_ff_si <= lit(0, width: 64)
    mem_ldupper_data_mx <= mem_ldupper_mx_dout
    spu_madp_evedata_mx_l <= eve_data_mx_dout
    eve_data_mx_in0 <= cat(mem_ldupper_data_par, mem_ldupper_data_mx_l)
    eve_data_mx_in1 <= cat(mul_ldlower_data_par, mul_ldlower_data_mx_l)
    eve_data_mx_in2 <= cat(mul_ldlower_data_par, mul_ldlower_data_mx_l)
    eve_data_mx_sel0_l <= spu_mactl_memmxsel_l[0]
    eve_data_mx_sel1_l <= spu_mactl_memmxsel_l[1]
    eve_data_mx_sel2_l <= spu_mactl_memmxsel_l[2]
    spu_madp_evedata_mx_sehold <= evedata_mx_sehold_dout
    spu_madp_evedata <= mem_ldupper_ff_q
    mem_ldupper_ff_se <= lit(0, width: 1)
    mem_ldupper_ff_si <= lit(0, width: 66)
    mampa_reg_lcd_enb_l <= (~spu_mactl_mpa_wen)
    mampa_reg_ff_din <= exu_spu_st_rs3_data_g2[38..3]
    spu_madp_mpa_reg <= mampa_reg_ff_q
    mampa_reg_ff_se <= lit(0, width: 1)
    mampa_reg_ff_si <= lit(0, width: 36)
    maaddr_reg_lcd_enb_l <= (~spu_mactl_maaddr_wen)
    maaddr_reg_ff_din <= exu_spu_st_rs3_data_g2[47..0]
    spu_madp_maaddr_reg_int <= maaddr_reg_ff_q
    maaddr_reg_ff_se <= lit(0, width: 1)
    maaddr_reg_ff_si <= lit(0, width: 48)
    manp_reg_lcd_enb_l <= (~spu_mactl_manp_wen)
    spu_madp_manp_reg <= manp_reg_ff_q
    manp_reg_ff_se <= lit(0, width: 1)
    manp_reg_ff_si <= lit(0, width: 64)
    spu_madp_ldxa_data_a <= ldxa_data_a_mx_dout
    ldxa_data_a_mx_in0 <= cat(lit(0, width: 24), lit(0, width: 1), spu_madp_mpa_reg, lit(0, width: 3))
    ldxa_data_a_mx_in1 <= cat(lit(0, width: 16), spu_madp_maaddr_reg_int)
    ldxa_data_a_mx_in3 <= cat(lit(0, width: 50), spu_mactl_mactl_reg)
    ldxa_data_a_mx_sel0_l <= spu_mactl_ldxa_data_w_sel_l[0]
    ldxa_data_a_mx_sel1_l <= spu_mactl_ldxa_data_w_sel_l[1]
    ldxa_data_a_mx_sel2_l <= spu_mactl_ldxa_data_w_sel_l[2]
    ldxa_data_a_mx_sel3_l <= spu_mactl_ldxa_data_w_sel_l[3]
    spu_madp_ldxa_data <= ldxa_data_mx_dout
    ldxa_data_mx_in1 <= lit(0, width: 64)
    lnupper_data_lcd_enb_l <= (~spu_wen_maln_wen)
    lnupper_data_ff_din <= lsu_spu_vload_data[127..64]
    spu_madp_lnupper_data <= lnupper_data_ff_q
    lnupper_data_ff_se <= lit(0, width: 1)
    lnupper_data_ff_si <= lit(0, width: 64)
    lnlower_data_lcd_enb_l <= (~spu_wen_maln_wen)
    lnlower_data_ff_din <= lsu_spu_vload_data[63..0]
    spu_madp_lnlower_data <= lnlower_data_ff_q
    lnlower_data_ff_se <= lit(0, width: 1)
    lnlower_data_ff_si <= lit(0, width: 64)
    mul_ldlower_data_par_pre_0_0 <= reduce_xor(mul_ldlower_data_mx_l[31..0])
    mul_ldlower_data_par_pre_1_1 <= reduce_xor(mul_ldlower_data_mx_l[63..32])
    mul_ldlower_data_par_pre <= cat(mul_ldlower_data_par_pre_1_1, mul_ldlower_data_par_pre_0_0)
    mul_ldlower_data_par_0_0 <= (mul_ldlower_data_par_pre_0_0 ^ spu_mactl_force_perr)
    mul_ldlower_data_par_1_1 <= (mul_ldlower_data_par_pre_1_1 ^ spu_mactl_force_perr)
    mul_ldlower_data_par <= cat(mul_ldlower_data_par_1_1, mul_ldlower_data_par_0_0)
    mem_ldupper_data_par_pre_0_0 <= reduce_xor(mem_ldupper_data_mx_l[31..0])
    mem_ldupper_data_par_pre_1_1 <= reduce_xor(mem_ldupper_data_mx_l[63..32])
    mem_ldupper_data_par_pre <= cat(mem_ldupper_data_par_pre_1_1, mem_ldupper_data_par_pre_0_0)
    mem_ldupper_data_par_0_0 <= (mem_ldupper_data_par_pre_0_0 ^ spu_mactl_force_perr)
    mem_ldupper_data_par_1_1 <= (mem_ldupper_data_par_pre_1_1 ^ spu_mactl_force_perr)
    mem_ldupper_data_par <= cat(mem_ldupper_data_par_1_1, mem_ldupper_data_par_0_0)
    spu_madp_mpa_or_m <= cat(mpa_or_m_mx_upper_dout, mpa_or_m_mx_lower_dout)
    spu_madp_mpa_or_n <= cat(mpa_or_n_mx_upper_dout, mpa_or_n_mx_lower_dout)
    so <= lit(0, width: 1)
  end
end
