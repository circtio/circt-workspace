# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_ecc.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_ecc.v:27 (fixed configuration)
class SparcExuEcc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_ecc"
  end

  output :so
  output :ecc_ecl_rs1_ce
  output :ecc_ecl_rs1_ue
  output :ecc_ecl_rs2_ce
  output :ecc_ecl_rs2_ue
  output :ecc_ecl_rs3_ce
  output :ecc_ecl_rs3_ue
  output :ecc_byp_ecc_result_m, width: 64
  output :exu_ifu_err_synd_m, width: 7
  input :rclk
  input :se
  input :si
  input :byp_ecc_rcc_data_e, width: 64
  input :ecl_ecc_rs1_use_rf_e
  input :byp_ecc_rs1_synd_d, width: 8
  input :byp_alu_rs2_data_e, width: 64
  input :ecl_ecc_rs2_use_rf_e
  input :byp_ecc_rs2_synd_d, width: 8
  input :byp_ecc_rs3_data_e, width: 64
  input :ecl_ecc_rs3_use_rf_e
  input :byp_ecc_rs3_synd_d, width: 8
  input :ecl_ecc_sel_rs1_m_l
  input :ecl_ecc_sel_rs2_m_l
  input :ecl_ecc_sel_rs3_m_l
  input :ecl_ecc_log_rs1_m
  input :ecl_ecc_log_rs2_m
  input :ecl_ecc_log_rs3_m

  wire :clk
  wire :sel_rs1_m
  wire :sel_rs2_m
  wire :sel_rs3_m
  wire :rs1_ecc_e, width: 8
  wire :rs1_err_e, width: 7
  wire :rs1_err_m, width: 7
  wire :rs2_ecc_e, width: 8
  wire :rs2_err_e, width: 7
  wire :rs2_err_m, width: 7
  wire :rs3_ecc_e, width: 8
  wire :rs3_err_e, width: 7
  wire :rs3_err_m, width: 7
  wire :err_m, width: 7
  wire :ecc_datain_m, width: 64
  wire :byp_ecc_rcc_data_m, width: 64
  wire :byp_alu_rs2_data_m, width: 64
  wire :exu_lsu_rs3_data_m, width: 64
  wire :error_data_m, width: 64
  wire :rs1_ecc_d2e_q, width: 8
  wire :rs1_ecc_d2e_si, width: 8
  wire :rs2_ecc_d2e_q, width: 8
  wire :rs2_ecc_d2e_si, width: 8
  wire :rs3_ecc_d2e_q, width: 8
  wire :rs3_ecc_d2e_si, width: 8
  wire :chk_rs1_q, width: 7
  wire :chk_rs2_q, width: 7
  wire :chk_rs3_q, width: 7
  wire :rs1_err_e2m_q, width: 7
  wire :rs1_err_e2m_si, width: 7
  wire :rs2_err_e2m_q, width: 7
  wire :rs2_err_e2m_si, width: 7
  wire :rs3o_err_e2m_q, width: 7
  wire :rs3o_err_e2m_si, width: 7
  wire :rs1_data_e2m_q, width: 64
  wire :rs1_data_e2m_si, width: 64
  wire :rs2_data_e2m_q, width: 64
  wire :rs2_data_e2m_si, width: 64
  wire :rs3_data_e2m_q, width: 64
  wire :rs3_data_e2m_si, width: 64
  wire :syn_mux_dout, width: 7
  wire :data_m_mux_dout, width: 64
  wire :syn_log_mux_dout, width: 7
  wire :decode_e, width: 64

  instance :rs1_ecc_d2e, DffS99, SIZE: 8
  port :byp_ecc_rs1_synd_d => [:rs1_ecc_d2e, :din]
  port :clk => [:rs1_ecc_d2e, :clk]
  port [:rs1_ecc_d2e, :q] => :rs1_ecc_d2e_q
  port :se => [:rs1_ecc_d2e, :se]
  port :rs1_ecc_d2e_si => [:rs1_ecc_d2e, :si]

  instance :rs2_ecc_d2e, DffS99, SIZE: 8
  port :byp_ecc_rs2_synd_d => [:rs2_ecc_d2e, :din]
  port :clk => [:rs2_ecc_d2e, :clk]
  port [:rs2_ecc_d2e, :q] => :rs2_ecc_d2e_q
  port :se => [:rs2_ecc_d2e, :se]
  port :rs2_ecc_d2e_si => [:rs2_ecc_d2e, :si]

  instance :rs3_ecc_d2e, DffS99, SIZE: 8
  port :byp_ecc_rs3_synd_d => [:rs3_ecc_d2e, :din]
  port :clk => [:rs3_ecc_d2e, :clk]
  port [:rs3_ecc_d2e, :q] => :rs3_ecc_d2e_q
  port :se => [:rs3_ecc_d2e, :se]
  port :rs3_ecc_d2e_si => [:rs3_ecc_d2e, :si]

  instance :chk_rs1, ZzeccExuChkecc2
  port [:chk_rs1, :q] => :chk_rs1_q
  port [:chk_rs1, :ce] => :ecc_ecl_rs1_ce
  port [:chk_rs1, :ue] => :ecc_ecl_rs1_ue
  port :byp_ecc_rcc_data_e => [:chk_rs1, :d]
  port :rs1_ecc_e => [:chk_rs1, :p]
  port :ecl_ecc_rs1_use_rf_e => [:chk_rs1, :vld]

  instance :chk_rs2, ZzeccExuChkecc2
  port [:chk_rs2, :q] => :chk_rs2_q
  port [:chk_rs2, :ce] => :ecc_ecl_rs2_ce
  port [:chk_rs2, :ue] => :ecc_ecl_rs2_ue
  port :byp_alu_rs2_data_e => [:chk_rs2, :d]
  port :rs2_ecc_e => [:chk_rs2, :p]
  port :ecl_ecc_rs2_use_rf_e => [:chk_rs2, :vld]

  instance :chk_rs3, ZzeccExuChkecc2
  port [:chk_rs3, :q] => :chk_rs3_q
  port [:chk_rs3, :ce] => :ecc_ecl_rs3_ce
  port [:chk_rs3, :ue] => :ecc_ecl_rs3_ue
  port :byp_ecc_rs3_data_e => [:chk_rs3, :d]
  port :rs3_ecc_e => [:chk_rs3, :p]
  port :ecl_ecc_rs3_use_rf_e => [:chk_rs3, :vld]

  instance :rs1_err_e2m, DffS120, SIZE: 7
  port :rs1_err_e => [:rs1_err_e2m, :din]
  port :clk => [:rs1_err_e2m, :clk]
  port [:rs1_err_e2m, :q] => :rs1_err_e2m_q
  port :se => [:rs1_err_e2m, :se]
  port :rs1_err_e2m_si => [:rs1_err_e2m, :si]

  instance :rs2_err_e2m, DffS120, SIZE: 7
  port :rs2_err_e => [:rs2_err_e2m, :din]
  port :clk => [:rs2_err_e2m, :clk]
  port [:rs2_err_e2m, :q] => :rs2_err_e2m_q
  port :se => [:rs2_err_e2m, :se]
  port :rs2_err_e2m_si => [:rs2_err_e2m, :si]

  instance :rs3o_err_e2m, DffS120, SIZE: 7
  port :rs3_err_e => [:rs3o_err_e2m, :din]
  port :clk => [:rs3o_err_e2m, :clk]
  port [:rs3o_err_e2m, :q] => :rs3o_err_e2m_q
  port :se => [:rs3o_err_e2m, :se]
  port :rs3o_err_e2m_si => [:rs3o_err_e2m, :si]

  instance :rs1_data_e2m, DffS79, SIZE: 64
  port :byp_ecc_rcc_data_e => [:rs1_data_e2m, :din]
  port :clk => [:rs1_data_e2m, :clk]
  port [:rs1_data_e2m, :q] => :rs1_data_e2m_q
  port :se => [:rs1_data_e2m, :se]
  port :rs1_data_e2m_si => [:rs1_data_e2m, :si]

  instance :rs2_data_e2m, DffS79, SIZE: 64
  port :byp_alu_rs2_data_e => [:rs2_data_e2m, :din]
  port :clk => [:rs2_data_e2m, :clk]
  port [:rs2_data_e2m, :q] => :rs2_data_e2m_q
  port :se => [:rs2_data_e2m, :se]
  port :rs2_data_e2m_si => [:rs2_data_e2m, :si]

  instance :rs3_data_e2m, DffS79, SIZE: 64
  port :byp_ecc_rs3_data_e => [:rs3_data_e2m, :din]
  port :clk => [:rs3_data_e2m, :clk]
  port [:rs3_data_e2m, :q] => :rs3_data_e2m_q
  port :se => [:rs3_data_e2m, :se]
  port :rs3_data_e2m_si => [:rs3_data_e2m, :si]

  instance :syn_mux, Mux3ds274, SIZE: 7
  port [:syn_mux, :dout] => :syn_mux_dout
  port :rs1_err_m => [:syn_mux, :in0]
  port :rs2_err_m => [:syn_mux, :in1]
  port :rs3_err_m => [:syn_mux, :in2]
  port :sel_rs1_m => [:syn_mux, :sel0]
  port :sel_rs2_m => [:syn_mux, :sel1]
  port :sel_rs3_m => [:syn_mux, :sel2]

  instance :data_m_mux, Mux3ds161, SIZE: 64
  port [:data_m_mux, :dout] => :data_m_mux_dout
  port :byp_ecc_rcc_data_m => [:data_m_mux, :in0]
  port :byp_alu_rs2_data_m => [:data_m_mux, :in1]
  port :exu_lsu_rs3_data_m => [:data_m_mux, :in2]
  port :sel_rs1_m => [:data_m_mux, :sel0]
  port :sel_rs2_m => [:data_m_mux, :sel1]
  port :sel_rs3_m => [:data_m_mux, :sel2]

  instance :syn_log_mux, Mux3ds274, SIZE: 7
  port [:syn_log_mux, :dout] => :syn_log_mux_dout
  port :rs1_err_m => [:syn_log_mux, :in0]
  port :rs2_err_m => [:syn_log_mux, :in1]
  port :rs3_err_m => [:syn_log_mux, :in2]
  port :ecl_ecc_log_rs1_m => [:syn_log_mux, :sel0]
  port :ecl_ecc_log_rs2_m => [:syn_log_mux, :sel1]
  port :ecl_ecc_log_rs3_m => [:syn_log_mux, :sel2]

  instance :decode, SparcExuEccDec
  port [:decode, :e] => :decode_e
  port :err_m => [:decode, :q]

  behavior do
    clk <= rclk
    sel_rs1_m <= (~ecl_ecc_sel_rs1_m_l)
    sel_rs2_m <= (~ecl_ecc_sel_rs2_m_l)
    sel_rs3_m <= (~ecl_ecc_sel_rs3_m_l)
    ecc_byp_ecc_result_m <= (ecc_datain_m ^ error_data_m)
    rs1_ecc_e <= rs1_ecc_d2e_q
    rs1_ecc_d2e_si <= lit(0, width: 8)
    rs2_ecc_e <= rs2_ecc_d2e_q
    rs2_ecc_d2e_si <= lit(0, width: 8)
    rs3_ecc_e <= rs3_ecc_d2e_q
    rs3_ecc_d2e_si <= lit(0, width: 8)
    rs1_err_e <= chk_rs1_q
    rs2_err_e <= chk_rs2_q
    rs3_err_e <= chk_rs3_q
    rs1_err_m <= rs1_err_e2m_q
    rs1_err_e2m_si <= lit(0, width: 7)
    rs2_err_m <= rs2_err_e2m_q
    rs2_err_e2m_si <= lit(0, width: 7)
    rs3_err_m <= rs3o_err_e2m_q
    rs3o_err_e2m_si <= lit(0, width: 7)
    byp_ecc_rcc_data_m <= rs1_data_e2m_q
    rs1_data_e2m_si <= lit(0, width: 64)
    byp_alu_rs2_data_m <= rs2_data_e2m_q
    rs2_data_e2m_si <= lit(0, width: 64)
    exu_lsu_rs3_data_m <= rs3_data_e2m_q
    rs3_data_e2m_si <= lit(0, width: 64)
    err_m <= syn_mux_dout
    ecc_datain_m <= data_m_mux_dout
    exu_ifu_err_synd_m <= syn_log_mux_dout
    error_data_m <= decode_e
    so <= lit(0, width: 1)
  end
end
