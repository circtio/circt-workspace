# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_alu.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_alu.v:27 (fixed configuration)
class SparcExuAlu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_alu"
  end

  output :so
  output :alu_byp_rd_data_e, width: 64
  output :exu_ifu_brpc_e, width: 48
  output :exu_lsu_ldst_va_e, width: 48
  output :exu_lsu_early_va_e, width: 8
  output :exu_mmu_early_va_e, width: 8
  output :alu_ecl_add_n64_e
  output :alu_ecl_add_n32_e
  output :alu_ecl_log_n64_e
  output :alu_ecl_log_n32_e
  output :alu_ecl_zhigh_e
  output :alu_ecl_zlow_e
  output :exu_ifu_regz_e
  output :exu_ifu_regn_e
  output :alu_ecl_adderin2_63_e
  output :alu_ecl_adderin2_31_e
  output :alu_ecl_adder_out_63_e
  output :alu_ecl_cout32_e
  output :alu_ecl_cout64_e_l
  output :alu_ecl_mem_addr_invalid_e_l
  input :rclk
  input :se
  input :si
  input :byp_alu_rs1_data_e, width: 64
  input :byp_alu_rs2_data_e_l, width: 64
  input :byp_alu_rs3_data_e, width: 64
  input :byp_alu_rcc_data_e, width: 64
  input :ecl_alu_cin_e
  input :ifu_exu_invert_d
  input :ecl_alu_log_sel_and_e
  input :ecl_alu_log_sel_or_e
  input :ecl_alu_log_sel_xor_e
  input :ecl_alu_log_sel_move_e
  input :ecl_alu_out_sel_sum_e_l
  input :ecl_alu_out_sel_rs3_e_l
  input :ecl_alu_out_sel_shift_e_l
  input :ecl_alu_out_sel_logic_e_l
  input :shft_alu_shift_out_e, width: 64
  input :ecl_alu_sethi_inst_e
  input :ifu_lsu_casa_e

  wire :clk
  wire :logic_out, width: 64
  wire :adder_out, width: 64
  wire :spr_out, width: 64
  wire :zcomp_in, width: 64
  wire :va_e, width: 64
  wire :byp_alu_rs2_data_e, width: 64
  wire :invert_e
  wire :ecl_alu_out_sel_sum_e
  wire :ecl_alu_out_sel_rs3_e
  wire :ecl_alu_out_sel_shift_e
  wire :ecl_alu_out_sel_logic_e
  wire :lsu_va_mux_dout, width: 64
  wire :addsub_adder_out, width: 64
  wire :addsub_spr_out, width: 64
  wire :invert_d2e_si
  wire :sun_logic_logic_out, width: 64
  wire :zcompmux_dout, width: 64
  wire :output_mux_dout, width: 64
  wire :chk_mem_addr_in, width: 17

  instance :regzcmp, SparcExuAluzcmp64
  port :byp_alu_rcc_data_e => [:regzcmp, :_in]
  port [:regzcmp, :zero64] => :exu_ifu_regz_e

  instance :lsu_va_mux, DpMux2es277, SIZE: 64
  port [:lsu_va_mux, :dout] => :lsu_va_mux_dout
  port :adder_out => [:lsu_va_mux, :in0]
  port :byp_alu_rs1_data_e => [:lsu_va_mux, :in1]
  port :ifu_lsu_casa_e => [:lsu_va_mux, :sel]

  instance :addsub, SparcExuAluaddsub
  port [:addsub, :adder_out] => :addsub_adder_out
  port [:addsub, :spr_out] => :addsub_spr_out
  port [:addsub, :alu_ecl_cout64_e_l] => :alu_ecl_cout64_e_l
  port [:addsub, :alu_ecl_cout32_e] => :alu_ecl_cout32_e
  port [:addsub, :alu_ecl_adderin2_63_e] => :alu_ecl_adderin2_63_e
  port [:addsub, :alu_ecl_adderin2_31_e] => :alu_ecl_adderin2_31_e
  port :clk => [:addsub, :clk]
  port :se => [:addsub, :se]
  port :byp_alu_rs1_data_e => [:addsub, :byp_alu_rs1_data_e]
  port :byp_alu_rs2_data_e => [:addsub, :byp_alu_rs2_data_e]
  port :ecl_alu_cin_e => [:addsub, :ecl_alu_cin_e]
  port :ifu_exu_invert_d => [:addsub, :ifu_exu_invert_d]

  instance :invert_d2e, DffS0, SIZE: 1
  port :ifu_exu_invert_d => [:invert_d2e, :din]
  port :clk => [:invert_d2e, :clk]
  port [:invert_d2e, :q] => :invert_e
  port :se => [:invert_d2e, :se]
  port :invert_d2e_si => [:invert_d2e, :si]

  instance :sun_logic, SparcExuAlulogic
  port [:sun_logic, :logic_out] => :sun_logic_logic_out
  port :byp_alu_rs1_data_e => [:sun_logic, :rs1_data]
  port :byp_alu_rs2_data_e => [:sun_logic, :rs2_data]
  port :ecl_alu_log_sel_and_e => [:sun_logic, :isand]
  port :ecl_alu_log_sel_or_e => [:sun_logic, :isor]
  port :ecl_alu_log_sel_xor_e => [:sun_logic, :isxor]
  port :ecl_alu_log_sel_move_e => [:sun_logic, :pass_rs2_data]
  port :invert_e => [:sun_logic, :inv_logic]
  port :ecl_alu_sethi_inst_e => [:sun_logic, :ifu_exu_sethi_inst_e]

  instance :zcompmux, DpMux2es277, SIZE: 64
  port [:zcompmux, :dout] => :zcompmux_dout
  port :logic_out => [:zcompmux, :in0]
  port :spr_out => [:zcompmux, :in1]
  port :ecl_alu_out_sel_sum_e => [:zcompmux, :sel]

  instance :output_mux, Mux4ds160, SIZE: 64
  port [:output_mux, :dout] => :output_mux_dout
  port :adder_out => [:output_mux, :in0]
  port :byp_alu_rs3_data_e => [:output_mux, :in1]
  port :shft_alu_shift_out_e => [:output_mux, :in2]
  port :logic_out => [:output_mux, :in3]
  port :ecl_alu_out_sel_sum_e => [:output_mux, :sel0]
  port :ecl_alu_out_sel_rs3_e => [:output_mux, :sel1]
  port :ecl_alu_out_sel_shift_e => [:output_mux, :sel2]
  port :ecl_alu_out_sel_logic_e => [:output_mux, :sel3]

  instance :chk_mem_addr, SparcExuAlu16eql
  port [:chk_mem_addr, :equal] => :alu_ecl_mem_addr_invalid_e_l
  port :chk_mem_addr_in => [:chk_mem_addr, :_in]

  behavior do
    clk <= rclk
    byp_alu_rs2_data_e <= (~byp_alu_rs2_data_e_l)
    ecl_alu_out_sel_sum_e <= (~ecl_alu_out_sel_sum_e_l)
    ecl_alu_out_sel_rs3_e <= (~ecl_alu_out_sel_rs3_e_l)
    ecl_alu_out_sel_shift_e <= (~ecl_alu_out_sel_shift_e_l)
    ecl_alu_out_sel_logic_e <= (~ecl_alu_out_sel_logic_e_l)
    exu_ifu_regn_e <= byp_alu_rcc_data_e[63]
    exu_lsu_ldst_va_e <= va_e[47..0]
    exu_lsu_early_va_e <= adder_out[10..3]
    exu_mmu_early_va_e <= adder_out[7..0]
    exu_ifu_brpc_e <= adder_out[47..0]
    alu_ecl_adder_out_63_e <= adder_out[63]
    alu_ecl_zlow_e <= (~reduce_or(zcomp_in[31..0]))
    alu_ecl_zhigh_e <= (~reduce_or(zcomp_in[63..32]))
    alu_ecl_add_n64_e <= adder_out[63]
    alu_ecl_add_n32_e <= adder_out[31]
    alu_ecl_log_n64_e <= logic_out[63]
    alu_ecl_log_n32_e <= logic_out[31]
    va_e <= lsu_va_mux_dout
    adder_out <= addsub_adder_out
    spr_out <= addsub_spr_out
    invert_d2e_si <= lit(0, width: 1)
    logic_out <= sun_logic_logic_out
    zcomp_in <= zcompmux_dout
    alu_byp_rd_data_e <= output_mux_dout
    chk_mem_addr_in <= va_e[63..47]
    so <= lit(0, width: 1)
  end
end
