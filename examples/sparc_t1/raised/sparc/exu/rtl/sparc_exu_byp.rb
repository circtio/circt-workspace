# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_byp.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_byp.v:38 (fixed configuration)
class SparcExuByp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_byp"
  end

  output :so
  output :byp_alu_rs1_data_e, width: 64
  output :byp_alu_rs2_data_e_l, width: 64
  output :byp_alu_rs2_data_e, width: 64
  output :exu_lsu_rs3_data_e, width: 64
  output :exu_spu_rs3_data_e, width: 64
  output :exu_lsu_rs2_data_e, width: 64
  output :byp_alu_rcc_data_e, width: 64
  output :byp_irf_rd_data_w, width: 72
  output :exu_tlu_wsr_data_m, width: 64
  output :byp_irf_rd_data_w2, width: 72
  output :byp_ecc_rs3_data_e, width: 64
  output :byp_ecc_rcc_data_e, width: 64
  output :byp_ecl_rs2_31_e
  output :byp_ecl_rs1_31_e
  output :byp_ecl_rs1_63_e
  output :byp_ecl_rs1_2_0_e, width: 3
  output :byp_ecl_rs2_3_0_e, width: 4
  output :byp_ecc_rs1_synd_d, width: 8
  output :byp_ecc_rs2_synd_d, width: 8
  output :byp_ecc_rs3_synd_d, width: 8
  input :rclk
  input :se
  input :si
  input :sehold
  input :ecl_byp_rs1_mux2_sel_e
  input :ecl_byp_rs1_mux2_sel_rf
  input :ecl_byp_rs1_mux2_sel_ld
  input :ecl_byp_rs1_mux2_sel_usemux1
  input :ecl_byp_rs1_mux1_sel_m
  input :ecl_byp_rs1_mux1_sel_w
  input :ecl_byp_rs1_mux1_sel_w2
  input :ecl_byp_rs1_mux1_sel_other
  input :ecl_byp_rcc_mux2_sel_e
  input :ecl_byp_rcc_mux2_sel_rf
  input :ecl_byp_rcc_mux2_sel_ld
  input :ecl_byp_rcc_mux2_sel_usemux1
  input :ecl_byp_rcc_mux1_sel_m
  input :ecl_byp_rcc_mux1_sel_w
  input :ecl_byp_rcc_mux1_sel_w2
  input :ecl_byp_rcc_mux1_sel_other
  input :ecl_byp_rs2_mux2_sel_e
  input :ecl_byp_rs2_mux2_sel_rf
  input :ecl_byp_rs2_mux2_sel_ld
  input :ecl_byp_rs2_mux2_sel_usemux1
  input :ecl_byp_rs2_mux1_sel_m
  input :ecl_byp_rs2_mux1_sel_w
  input :ecl_byp_rs2_mux1_sel_w2
  input :ecl_byp_rs2_mux1_sel_other
  input :ecl_byp_rs3_mux2_sel_e
  input :ecl_byp_rs3_mux2_sel_rf
  input :ecl_byp_rs3_mux2_sel_ld
  input :ecl_byp_rs3_mux2_sel_usemux1
  input :ecl_byp_rs3_mux1_sel_m
  input :ecl_byp_rs3_mux1_sel_w
  input :ecl_byp_rs3_mux1_sel_w2
  input :ecl_byp_rs3_mux1_sel_other
  input :ecl_byp_rs3h_mux2_sel_e
  input :ecl_byp_rs3h_mux2_sel_rf
  input :ecl_byp_rs3h_mux2_sel_ld
  input :ecl_byp_rs3h_mux2_sel_usemux1
  input :ecl_byp_rs3h_mux1_sel_m
  input :ecl_byp_rs3h_mux1_sel_w
  input :ecl_byp_rs3h_mux1_sel_w2
  input :ecl_byp_rs3h_mux1_sel_other
  input :ecl_byp_rs1_longmux_sel_g2
  input :ecl_byp_rs1_longmux_sel_w2
  input :ecl_byp_rs1_longmux_sel_ldxa
  input :ecl_byp_rs2_longmux_sel_g2
  input :ecl_byp_rs2_longmux_sel_w2
  input :ecl_byp_rs2_longmux_sel_ldxa
  input :ecl_byp_rs3_longmux_sel_g2
  input :ecl_byp_rs3_longmux_sel_w2
  input :ecl_byp_rs3_longmux_sel_ldxa
  input :ecl_byp_rs3h_longmux_sel_g2
  input :ecl_byp_rs3h_longmux_sel_w2
  input :ecl_byp_rs3h_longmux_sel_ldxa
  input :ecl_byp_sel_load_m
  input :ecl_byp_sel_pipe_m
  input :ecl_byp_sel_ecc_m
  input :ecl_byp_sel_muldiv_g
  input :ecl_byp_sel_load_g
  input :ecl_byp_sel_restore_g
  input :ecl_byp_std_e_l
  input :ecl_byp_ldxa_g
  input :alu_byp_rd_data_e, width: 64
  input :ifu_exu_imm_data_d, width: 32
  input :irf_byp_rs1_data_d_l, width: 72
  input :irf_byp_rs2_data_d_l, width: 72
  input :irf_byp_rs3_data_d_l, width: 72
  input :irf_byp_rs3h_data_d_l, width: 32
  input :lsu_exu_dfill_data_g, width: 64
  input :lsu_exu_ldxa_data_g, width: 64
  input :div_byp_muldivout_g, width: 64
  input :ecc_byp_ecc_result_m, width: 64
  input :ecl_byp_ecc_mask_m_l, width: 8
  input :ifu_exu_pc_d, width: 48
  input :ecl_byp_3lsb_m, width: 3
  input :ecl_byp_restore_m
  input :ecl_byp_sel_restore_m
  input :ecl_byp_eclpr_e, width: 8
  input :div_byp_yreg_e, width: 32
  input :ifu_exu_pcver_e, width: 64
  input :tlu_exu_rsr_data_m, width: 64
  input :ffu_exu_rsr_data_m, width: 64
  input :ecl_byp_sel_yreg_e
  input :ecl_byp_sel_eclpr_e
  input :ecl_byp_sel_ifusr_e
  input :ecl_byp_sel_alu_e
  input :ecl_byp_sel_ifex_m
  input :ecl_byp_sel_ffusr_m
  input :ecl_byp_sel_tlusr_m

  wire :clk
  wire :sehold_clk
  wire :irf_byp_rs1_data_d, width: 64
  wire :irf_byp_rs2_data_d, width: 64
  wire :irf_byp_rs3_data_d, width: 64
  wire :irf_byp_rs3h_data_d, width: 32
  wire :byp_alu_rs1_data_d, width: 64
  wire :byp_alu_rcc_data_d, width: 64
  wire :byp_alu_rs2_data_d, width: 64
  wire :rd_data_e, width: 64
  wire :rd_data_m, width: 64
  wire :full_rd_data_m, width: 64
  wire :rd_data_g, width: 64
  wire :byp_irf_rd_data_m, width: 64
  wire :rs1_data_btwn_mux, width: 64
  wire :rcc_data_btwn_mux, width: 64
  wire :rs2_data_btwn_mux, width: 64
  wire :rs3_data_btwn_mux, width: 64
  wire :rs3h_data_btwn_mux, width: 32
  wire :rs3_data_d, width: 64
  wire :rs3_data_e, width: 64
  wire :rs3h_data_d, width: 32
  wire :rs3h_data_e, width: 32
  wire :restore_rd_data, width: 64
  wire :restore_rd_data_next, width: 64
  wire :dfill_data_g, width: 64
  wire :dfill_data_g2, width: 64
  wire :ecl_byp_std_e
  wire :rd_synd_w_l, width: 8
  wire :rd_synd_w2_l, width: 8
  wire :rs1_data_w2, width: 64
  wire :rs2_data_w2, width: 64
  wire :rs3_data_w2, width: 64
  wire :rs3h_data_w2, width: 32
  wire :irf_write_clkbuf_tmb_l
  wire :dfill_data_mux_dout, width: 64
  wire :dfill_data_dff_q, width: 64
  wire :dfill_data_dff_si, width: 64
  wire :ifu_exu_sr_mux_dout, width: 64
  wire :ifu_exu_sr_mux_in0, width: 64
  wire :ifu_exu_sr_mux_in1, width: 64
  wire :sr_out_mux_dout, width: 64
  wire :sr_out_mux_in0, width: 64
  wire :dff_rd_data_e2m_q, width: 64
  wire :dff_rd_data_e2m_si, width: 64
  wire :wsr_data_buf_dout, width: 64
  wire :restore_buf_mux_dout, width: 64
  wire :dff_restore_buf_q, width: 64
  wire :dff_restore_buf_si, width: 64
  wire :rd_data_m_mux_dout, width: 64
  wire :dff_rd_data_m2w_q, width: 64
  wire :dff_rd_data_m2w_si, width: 64
  wire :dff_rd_data_g2w_q, width: 64
  wire :dff_rd_data_g2w_si, width: 64
  wire :rs1_data_dff_q, width: 64
  wire :rs1_data_dff_si, width: 64
  wire :rs2_data_dff_q, width: 64
  wire :rs2_data_dff_si, width: 64
  wire :rs3_data_dff_q, width: 64
  wire :rs3_data_dff_si, width: 64
  wire :rs3h_data_dff_q, width: 32
  wire :rs3h_data_dff_si, width: 32
  wire :rcc_data_dff_q, width: 64
  wire :rcc_data_dff_si, width: 64
  wire :rs2_data_out_mux_dout, width: 64
  wire :rs3_data_out_mux_dout, width: 64
  wire :rs3_data_out_mux_in1, width: 64
  wire :rs1_w2_mux_dout, width: 64
  wire :rs1_w2_mux_in0, width: 64
  wire :rs2_w2_mux_dout, width: 64
  wire :rs2_w2_mux_in0, width: 64
  wire :rs3_w2_mux_dout, width: 64
  wire :rs3_w2_mux_in0, width: 64
  wire :rs3h_w2_mux_dout, width: 32
  wire :rs3h_w2_mux_in0, width: 32
  wire :rs3h_w2_mux_in1, width: 32
  wire :rs3h_w2_mux_in2, width: 32
  wire :mux_rs1_data_1_dout, width: 64
  wire :mux_rs1_data_1_in1, width: 64
  wire :mux_rs1_data_1_in3, width: 64
  wire :mux_rs1_data_2_dout, width: 64
  wire :mux_rcc_data_1_dout, width: 64
  wire :mux_rcc_data_1_in1, width: 64
  wire :mux_rcc_data_1_in3, width: 64
  wire :mux_rcc_data_2_dout, width: 64
  wire :mux_rs2_data_1_dout, width: 64
  wire :mux_rs2_data_1_in1, width: 64
  wire :mux_rs2_data_1_in3, width: 64
  wire :mux_rs2_data_2_dout, width: 64
  wire :mux_rs3_data_1_dout, width: 64
  wire :mux_rs3_data_1_in1, width: 64
  wire :mux_rs3_data_1_in3, width: 64
  wire :mux_rs3_data_2_dout, width: 64
  wire :mux_rs3h_data_1_dout, width: 32
  wire :mux_rs3h_data_1_in0, width: 32
  wire :mux_rs3h_data_1_in1, width: 32
  wire :mux_rs3h_data_1_in3, width: 32
  wire :mux_rs3h_data_2_dout, width: 32
  wire :mux_rs3h_data_2_in2, width: 32
  wire :mux_rs3h_data_2_in3, width: 32
  wire :w1_eccgen_p, width: 8
  wire :mux_w2_data_dout, width: 64
  wire :w2_eccgen_p, width: 8
  wire :byp_irf_rd_data_w_71_64, width: 8
  wire :byp_irf_rd_data_w2_71_64, width: 8

  instance :irf_write_clkbuf, ClkenBuf
  port [:irf_write_clkbuf, :clk] => :sehold_clk
  port :clk => [:irf_write_clkbuf, :rclk]
  port :sehold => [:irf_write_clkbuf, :enb_l]
  port :irf_write_clkbuf_tmb_l => [:irf_write_clkbuf, :tmb_l]

  instance :dfill_data_mux, DpMux2es277, SIZE: 64
  port [:dfill_data_mux, :dout] => :dfill_data_mux_dout
  port :lsu_exu_dfill_data_g => [:dfill_data_mux, :in0]
  port :lsu_exu_ldxa_data_g => [:dfill_data_mux, :in1]
  port :ecl_byp_ldxa_g => [:dfill_data_mux, :sel]

  instance :dfill_data_dff, DffS79, SIZE: 64
  port :dfill_data_g => [:dfill_data_dff, :din]
  port :clk => [:dfill_data_dff, :clk]
  port [:dfill_data_dff, :q] => :dfill_data_dff_q
  port :se => [:dfill_data_dff, :se]
  port :dfill_data_dff_si => [:dfill_data_dff, :si]

  instance :ifu_exu_sr_mux, Mux4ds160, SIZE: 64
  port [:ifu_exu_sr_mux, :dout] => :ifu_exu_sr_mux_dout
  port :ifu_exu_sr_mux_in0 => [:ifu_exu_sr_mux, :in0]
  port :ifu_exu_sr_mux_in1 => [:ifu_exu_sr_mux, :in1]
  port :ifu_exu_pcver_e => [:ifu_exu_sr_mux, :in2]
  port :alu_byp_rd_data_e => [:ifu_exu_sr_mux, :in3]
  port :ecl_byp_sel_yreg_e => [:ifu_exu_sr_mux, :sel0]
  port :ecl_byp_sel_eclpr_e => [:ifu_exu_sr_mux, :sel1]
  port :ecl_byp_sel_ifusr_e => [:ifu_exu_sr_mux, :sel2]
  port :ecl_byp_sel_alu_e => [:ifu_exu_sr_mux, :sel3]

  instance :sr_out_mux, Mux3ds161, SIZE: 64
  port [:sr_out_mux, :dout] => :sr_out_mux_dout
  port :sr_out_mux_in0 => [:sr_out_mux, :in0]
  port :ffu_exu_rsr_data_m => [:sr_out_mux, :in1]
  port :tlu_exu_rsr_data_m => [:sr_out_mux, :in2]
  port :ecl_byp_sel_ifex_m => [:sr_out_mux, :sel0]
  port :ecl_byp_sel_ffusr_m => [:sr_out_mux, :sel1]
  port :ecl_byp_sel_tlusr_m => [:sr_out_mux, :sel2]

  instance :dff_rd_data_e2m, DffS79, SIZE: 64
  port :rd_data_e => [:dff_rd_data_e2m, :din]
  port :clk => [:dff_rd_data_e2m, :clk]
  port [:dff_rd_data_e2m, :q] => :dff_rd_data_e2m_q
  port :se => [:dff_rd_data_e2m, :se]
  port :dff_rd_data_e2m_si => [:dff_rd_data_e2m, :si]

  instance :wsr_data_buf, DpBuffer338, SIZE: 64
  port [:wsr_data_buf, :dout] => :wsr_data_buf_dout
  port :rd_data_m => [:wsr_data_buf, :_in]

  instance :restore_buf_mux, DpMux2es277, SIZE: 64
  port [:restore_buf_mux, :dout] => :restore_buf_mux_dout
  port :restore_rd_data => [:restore_buf_mux, :in0]
  port :rd_data_m => [:restore_buf_mux, :in1]
  port :ecl_byp_restore_m => [:restore_buf_mux, :sel]

  instance :dff_restore_buf, DffS79, SIZE: 64
  port :restore_rd_data_next => [:dff_restore_buf, :din]
  port :clk => [:dff_restore_buf, :clk]
  port [:dff_restore_buf, :q] => :dff_restore_buf_q
  port :se => [:dff_restore_buf, :se]
  port :dff_restore_buf_si => [:dff_restore_buf, :si]

  instance :rd_data_m_mux, Mux4ds160, SIZE: 64
  port [:rd_data_m_mux, :dout] => :rd_data_m_mux_dout
  port :full_rd_data_m => [:rd_data_m_mux, :in0]
  port :dfill_data_g2 => [:rd_data_m_mux, :in1]
  port :ecc_byp_ecc_result_m => [:rd_data_m_mux, :in2]
  port :restore_rd_data => [:rd_data_m_mux, :in3]
  port :ecl_byp_sel_pipe_m => [:rd_data_m_mux, :sel0]
  port :ecl_byp_sel_load_m => [:rd_data_m_mux, :sel1]
  port :ecl_byp_sel_ecc_m => [:rd_data_m_mux, :sel2]
  port :ecl_byp_sel_restore_m => [:rd_data_m_mux, :sel3]

  instance :dff_rd_data_m2w, DffS79, SIZE: 64
  port :byp_irf_rd_data_m => [:dff_rd_data_m2w, :din]
  port :sehold_clk => [:dff_rd_data_m2w, :clk]
  port [:dff_rd_data_m2w, :q] => :dff_rd_data_m2w_q
  port :se => [:dff_rd_data_m2w, :se]
  port :dff_rd_data_m2w_si => [:dff_rd_data_m2w, :si]

  instance :dff_rd_data_g2w, DffS79, SIZE: 64
  port :rd_data_g => [:dff_rd_data_g2w, :din]
  port :sehold_clk => [:dff_rd_data_g2w, :clk]
  port [:dff_rd_data_g2w, :q] => :dff_rd_data_g2w_q
  port :se => [:dff_rd_data_g2w, :se]
  port :dff_rd_data_g2w_si => [:dff_rd_data_g2w, :si]

  instance :rs1_data_dff, DffS79, SIZE: 64
  port :byp_alu_rs1_data_d => [:rs1_data_dff, :din]
  port :clk => [:rs1_data_dff, :clk]
  port [:rs1_data_dff, :q] => :rs1_data_dff_q
  port :se => [:rs1_data_dff, :se]
  port :rs1_data_dff_si => [:rs1_data_dff, :si]

  instance :rs2_data_dff, DffS79, SIZE: 64
  port :byp_alu_rs2_data_d => [:rs2_data_dff, :din]
  port :clk => [:rs2_data_dff, :clk]
  port [:rs2_data_dff, :q] => :rs2_data_dff_q
  port :se => [:rs2_data_dff, :se]
  port :rs2_data_dff_si => [:rs2_data_dff, :si]

  instance :rs3_data_dff, DffS79, SIZE: 64
  port :rs3_data_d => [:rs3_data_dff, :din]
  port :clk => [:rs3_data_dff, :clk]
  port [:rs3_data_dff, :q] => :rs3_data_dff_q
  port :se => [:rs3_data_dff, :se]
  port :rs3_data_dff_si => [:rs3_data_dff, :si]

  instance :rs3h_data_dff, DffS3, SIZE: 32
  port :rs3h_data_d => [:rs3h_data_dff, :din]
  port :clk => [:rs3h_data_dff, :clk]
  port [:rs3h_data_dff, :q] => :rs3h_data_dff_q
  port :se => [:rs3h_data_dff, :se]
  port :rs3h_data_dff_si => [:rs3h_data_dff, :si]

  instance :rcc_data_dff, DffS79, SIZE: 64
  port :byp_alu_rcc_data_d => [:rcc_data_dff, :din]
  port :clk => [:rcc_data_dff, :clk]
  port [:rcc_data_dff, :q] => :rcc_data_dff_q
  port :se => [:rcc_data_dff, :se]
  port :rcc_data_dff_si => [:rcc_data_dff, :si]

  instance :rs2_data_out_mux, DpMux2es277, SIZE: 64
  port [:rs2_data_out_mux, :dout] => :rs2_data_out_mux_dout
  port :byp_alu_rs2_data_e => [:rs2_data_out_mux, :in0]
  port :rs3_data_e => [:rs2_data_out_mux, :in1]
  port :ecl_byp_std_e => [:rs2_data_out_mux, :sel]

  instance :rs3_data_out_mux, DpMux2es277, SIZE: 64
  port [:rs3_data_out_mux, :dout] => :rs3_data_out_mux_dout
  port :rs3_data_e => [:rs3_data_out_mux, :in0]
  port :rs3_data_out_mux_in1 => [:rs3_data_out_mux, :in1]
  port :ecl_byp_std_e => [:rs3_data_out_mux, :sel]

  instance :rs1_w2_mux, Mux3ds161, SIZE: 64
  port [:rs1_w2_mux, :dout] => :rs1_w2_mux_dout
  port :rs1_w2_mux_in0 => [:rs1_w2_mux, :in0]
  port :dfill_data_g2 => [:rs1_w2_mux, :in1]
  port :lsu_exu_ldxa_data_g => [:rs1_w2_mux, :in2]
  port :ecl_byp_rs1_longmux_sel_w2 => [:rs1_w2_mux, :sel0]
  port :ecl_byp_rs1_longmux_sel_g2 => [:rs1_w2_mux, :sel1]
  port :ecl_byp_rs1_longmux_sel_ldxa => [:rs1_w2_mux, :sel2]

  instance :rs2_w2_mux, Mux3ds161, SIZE: 64
  port [:rs2_w2_mux, :dout] => :rs2_w2_mux_dout
  port :rs2_w2_mux_in0 => [:rs2_w2_mux, :in0]
  port :dfill_data_g2 => [:rs2_w2_mux, :in1]
  port :lsu_exu_ldxa_data_g => [:rs2_w2_mux, :in2]
  port :ecl_byp_rs2_longmux_sel_w2 => [:rs2_w2_mux, :sel0]
  port :ecl_byp_rs2_longmux_sel_g2 => [:rs2_w2_mux, :sel1]
  port :ecl_byp_rs2_longmux_sel_ldxa => [:rs2_w2_mux, :sel2]

  instance :rs3_w2_mux, Mux3ds161, SIZE: 64
  port [:rs3_w2_mux, :dout] => :rs3_w2_mux_dout
  port :rs3_w2_mux_in0 => [:rs3_w2_mux, :in0]
  port :dfill_data_g2 => [:rs3_w2_mux, :in1]
  port :lsu_exu_ldxa_data_g => [:rs3_w2_mux, :in2]
  port :ecl_byp_rs3_longmux_sel_w2 => [:rs3_w2_mux, :sel0]
  port :ecl_byp_rs3_longmux_sel_g2 => [:rs3_w2_mux, :sel1]
  port :ecl_byp_rs3_longmux_sel_ldxa => [:rs3_w2_mux, :sel2]

  instance :rs3h_w2_mux, Mux3ds339, SIZE: 32
  port [:rs3h_w2_mux, :dout] => :rs3h_w2_mux_dout
  port :rs3h_w2_mux_in0 => [:rs3h_w2_mux, :in0]
  port :rs3h_w2_mux_in1 => [:rs3h_w2_mux, :in1]
  port :rs3h_w2_mux_in2 => [:rs3h_w2_mux, :in2]
  port :ecl_byp_rs3h_longmux_sel_w2 => [:rs3h_w2_mux, :sel0]
  port :ecl_byp_rs3h_longmux_sel_g2 => [:rs3h_w2_mux, :sel1]
  port :ecl_byp_rs3h_longmux_sel_ldxa => [:rs3h_w2_mux, :sel2]

  instance :mux_rs1_data_1, Mux4ds160, SIZE: 64
  port [:mux_rs1_data_1, :dout] => :mux_rs1_data_1_dout
  port :rd_data_m => [:mux_rs1_data_1, :in0]
  port :mux_rs1_data_1_in1 => [:mux_rs1_data_1, :in1]
  port :rs1_data_w2 => [:mux_rs1_data_1, :in2]
  port :mux_rs1_data_1_in3 => [:mux_rs1_data_1, :in3]
  port :ecl_byp_rs1_mux1_sel_m => [:mux_rs1_data_1, :sel0]
  port :ecl_byp_rs1_mux1_sel_w => [:mux_rs1_data_1, :sel1]
  port :ecl_byp_rs1_mux1_sel_w2 => [:mux_rs1_data_1, :sel2]
  port :ecl_byp_rs1_mux1_sel_other => [:mux_rs1_data_1, :sel3]

  instance :mux_rs1_data_2, Mux4ds160, SIZE: 64
  port [:mux_rs1_data_2, :dout] => :mux_rs1_data_2_dout
  port :rs1_data_btwn_mux => [:mux_rs1_data_2, :in0]
  port :irf_byp_rs1_data_d => [:mux_rs1_data_2, :in1]
  port :alu_byp_rd_data_e => [:mux_rs1_data_2, :in2]
  port :lsu_exu_dfill_data_g => [:mux_rs1_data_2, :in3]
  port :ecl_byp_rs1_mux2_sel_usemux1 => [:mux_rs1_data_2, :sel0]
  port :ecl_byp_rs1_mux2_sel_rf => [:mux_rs1_data_2, :sel1]
  port :ecl_byp_rs1_mux2_sel_e => [:mux_rs1_data_2, :sel2]
  port :ecl_byp_rs1_mux2_sel_ld => [:mux_rs1_data_2, :sel3]

  instance :mux_rcc_data_1, Mux4ds160, SIZE: 64
  port [:mux_rcc_data_1, :dout] => :mux_rcc_data_1_dout
  port :rd_data_m => [:mux_rcc_data_1, :in0]
  port :mux_rcc_data_1_in1 => [:mux_rcc_data_1, :in1]
  port :rs1_data_w2 => [:mux_rcc_data_1, :in2]
  port :mux_rcc_data_1_in3 => [:mux_rcc_data_1, :in3]
  port :ecl_byp_rcc_mux1_sel_m => [:mux_rcc_data_1, :sel0]
  port :ecl_byp_rcc_mux1_sel_w => [:mux_rcc_data_1, :sel1]
  port :ecl_byp_rcc_mux1_sel_w2 => [:mux_rcc_data_1, :sel2]
  port :ecl_byp_rcc_mux1_sel_other => [:mux_rcc_data_1, :sel3]

  instance :mux_rcc_data_2, Mux4ds160, SIZE: 64
  port [:mux_rcc_data_2, :dout] => :mux_rcc_data_2_dout
  port :rcc_data_btwn_mux => [:mux_rcc_data_2, :in0]
  port :irf_byp_rs1_data_d => [:mux_rcc_data_2, :in1]
  port :alu_byp_rd_data_e => [:mux_rcc_data_2, :in2]
  port :lsu_exu_dfill_data_g => [:mux_rcc_data_2, :in3]
  port :ecl_byp_rcc_mux2_sel_usemux1 => [:mux_rcc_data_2, :sel0]
  port :ecl_byp_rcc_mux2_sel_rf => [:mux_rcc_data_2, :sel1]
  port :ecl_byp_rcc_mux2_sel_e => [:mux_rcc_data_2, :sel2]
  port :ecl_byp_rcc_mux2_sel_ld => [:mux_rcc_data_2, :sel3]

  instance :mux_rs2_data_1, Mux4ds160, SIZE: 64
  port [:mux_rs2_data_1, :dout] => :mux_rs2_data_1_dout
  port :rd_data_m => [:mux_rs2_data_1, :in0]
  port :mux_rs2_data_1_in1 => [:mux_rs2_data_1, :in1]
  port :rs2_data_w2 => [:mux_rs2_data_1, :in2]
  port :mux_rs2_data_1_in3 => [:mux_rs2_data_1, :in3]
  port :ecl_byp_rs2_mux1_sel_m => [:mux_rs2_data_1, :sel0]
  port :ecl_byp_rs2_mux1_sel_w => [:mux_rs2_data_1, :sel1]
  port :ecl_byp_rs2_mux1_sel_w2 => [:mux_rs2_data_1, :sel2]
  port :ecl_byp_rs2_mux1_sel_other => [:mux_rs2_data_1, :sel3]

  instance :mux_rs2_data_2, Mux4ds160, SIZE: 64
  port [:mux_rs2_data_2, :dout] => :mux_rs2_data_2_dout
  port :rs2_data_btwn_mux => [:mux_rs2_data_2, :in0]
  port :irf_byp_rs2_data_d => [:mux_rs2_data_2, :in1]
  port :alu_byp_rd_data_e => [:mux_rs2_data_2, :in2]
  port :lsu_exu_dfill_data_g => [:mux_rs2_data_2, :in3]
  port :ecl_byp_rs2_mux2_sel_usemux1 => [:mux_rs2_data_2, :sel0]
  port :ecl_byp_rs2_mux2_sel_rf => [:mux_rs2_data_2, :sel1]
  port :ecl_byp_rs2_mux2_sel_e => [:mux_rs2_data_2, :sel2]
  port :ecl_byp_rs2_mux2_sel_ld => [:mux_rs2_data_2, :sel3]

  instance :mux_rs3_data_1, Mux4ds160, SIZE: 64
  port [:mux_rs3_data_1, :dout] => :mux_rs3_data_1_dout
  port :rd_data_m => [:mux_rs3_data_1, :in0]
  port :mux_rs3_data_1_in1 => [:mux_rs3_data_1, :in1]
  port :rs3_data_w2 => [:mux_rs3_data_1, :in2]
  port :mux_rs3_data_1_in3 => [:mux_rs3_data_1, :in3]
  port :ecl_byp_rs3_mux1_sel_m => [:mux_rs3_data_1, :sel0]
  port :ecl_byp_rs3_mux1_sel_w => [:mux_rs3_data_1, :sel1]
  port :ecl_byp_rs3_mux1_sel_w2 => [:mux_rs3_data_1, :sel2]
  port :ecl_byp_rs3_mux1_sel_other => [:mux_rs3_data_1, :sel3]

  instance :mux_rs3_data_2, Mux4ds160, SIZE: 64
  port [:mux_rs3_data_2, :dout] => :mux_rs3_data_2_dout
  port :rs3_data_btwn_mux => [:mux_rs3_data_2, :in0]
  port :irf_byp_rs3_data_d => [:mux_rs3_data_2, :in1]
  port :alu_byp_rd_data_e => [:mux_rs3_data_2, :in2]
  port :lsu_exu_dfill_data_g => [:mux_rs3_data_2, :in3]
  port :ecl_byp_rs3_mux2_sel_usemux1 => [:mux_rs3_data_2, :sel0]
  port :ecl_byp_rs3_mux2_sel_rf => [:mux_rs3_data_2, :sel1]
  port :ecl_byp_rs3_mux2_sel_e => [:mux_rs3_data_2, :sel2]
  port :ecl_byp_rs3_mux2_sel_ld => [:mux_rs3_data_2, :sel3]

  instance :mux_rs3h_data_1, Mux4ds340, SIZE: 32
  port [:mux_rs3h_data_1, :dout] => :mux_rs3h_data_1_dout
  port :mux_rs3h_data_1_in0 => [:mux_rs3h_data_1, :in0]
  port :mux_rs3h_data_1_in1 => [:mux_rs3h_data_1, :in1]
  port :rs3h_data_w2 => [:mux_rs3h_data_1, :in2]
  port :mux_rs3h_data_1_in3 => [:mux_rs3h_data_1, :in3]
  port :ecl_byp_rs3h_mux1_sel_m => [:mux_rs3h_data_1, :sel0]
  port :ecl_byp_rs3h_mux1_sel_w => [:mux_rs3h_data_1, :sel1]
  port :ecl_byp_rs3h_mux1_sel_w2 => [:mux_rs3h_data_1, :sel2]
  port :ecl_byp_rs3h_mux1_sel_other => [:mux_rs3h_data_1, :sel3]

  instance :mux_rs3h_data_2, Mux4ds340, SIZE: 32
  port [:mux_rs3h_data_2, :dout] => :mux_rs3h_data_2_dout
  port :rs3h_data_btwn_mux => [:mux_rs3h_data_2, :in0]
  port :irf_byp_rs3h_data_d => [:mux_rs3h_data_2, :in1]
  port :mux_rs3h_data_2_in2 => [:mux_rs3h_data_2, :in2]
  port :mux_rs3h_data_2_in3 => [:mux_rs3h_data_2, :in3]
  port :ecl_byp_rs3h_mux2_sel_usemux1 => [:mux_rs3h_data_2, :sel0]
  port :ecl_byp_rs3h_mux2_sel_rf => [:mux_rs3h_data_2, :sel1]
  port :ecl_byp_rs3h_mux2_sel_e => [:mux_rs3h_data_2, :sel2]
  port :ecl_byp_rs3h_mux2_sel_ld => [:mux_rs3h_data_2, :sel3]

  instance :w1_eccgen, SparcExuBypEccgen
  port [:w1_eccgen, :p] => :w1_eccgen_p
  port :byp_irf_rd_data_m => [:w1_eccgen, :d]
  port :ecl_byp_ecc_mask_m_l => [:w1_eccgen, :msk]
  port :sehold_clk => [:w1_eccgen, :clk]
  port :se => [:w1_eccgen, :se]

  instance :mux_w2_data, Mux3ds161, SIZE: 64
  port [:mux_w2_data, :dout] => :mux_w2_data_dout
  port :div_byp_muldivout_g => [:mux_w2_data, :in0]
  port :dfill_data_g2 => [:mux_w2_data, :in1]
  port :restore_rd_data => [:mux_w2_data, :in2]
  port :ecl_byp_sel_muldiv_g => [:mux_w2_data, :sel0]
  port :ecl_byp_sel_load_g => [:mux_w2_data, :sel1]
  port :ecl_byp_sel_restore_g => [:mux_w2_data, :sel2]

  instance :w2_eccgen, SparcExuBypEccgen
  port [:w2_eccgen, :p] => :w2_eccgen_p
  port :rd_data_g => [:w2_eccgen, :d]
  port :ecl_byp_ecc_mask_m_l => [:w2_eccgen, :msk]
  port :sehold_clk => [:w2_eccgen, :clk]
  port :se => [:w2_eccgen, :se]

  behavior do
    clk <= rclk
    byp_ecc_rs1_synd_d <= (~irf_byp_rs1_data_d_l[71..64])
    byp_ecc_rs2_synd_d <= (~irf_byp_rs2_data_d_l[71..64])
    byp_ecc_rs3_synd_d <= (~irf_byp_rs3_data_d_l[71..64])
    byp_alu_rs2_data_e_l <= (~byp_alu_rs2_data_e)
    byp_ecl_rs2_31_e <= byp_alu_rs2_data_e[31]
    byp_ecl_rs1_63_e <= byp_alu_rs1_data_e[63]
    byp_ecl_rs1_31_e <= byp_alu_rs1_data_e[31]
    byp_ecl_rs1_2_0_e <= byp_alu_rs1_data_e[2..0]
    byp_ecl_rs2_3_0_e <= byp_alu_rs2_data_e[3..0]
    ecl_byp_std_e <= (~ecl_byp_std_e_l)
    exu_spu_rs3_data_e <= rs3_data_e
    byp_ecc_rs3_data_e <= rs3_data_e
    byp_ecc_rcc_data_e <= byp_alu_rcc_data_e
    irf_byp_rs1_data_d <= (~irf_byp_rs1_data_d_l[63..0])
    irf_byp_rs2_data_d <= (~irf_byp_rs2_data_d_l[63..0])
    irf_byp_rs3_data_d <= (~irf_byp_rs3_data_d_l[63..0])
    irf_byp_rs3h_data_d <= (~irf_byp_rs3h_data_d_l)
    irf_write_clkbuf_tmb_l <= (~se)
    dfill_data_g <= dfill_data_mux_dout
    dfill_data_g2 <= dfill_data_dff_q
    dfill_data_dff_si <= lit(0, width: 64)
    rd_data_e <= ifu_exu_sr_mux_dout
    ifu_exu_sr_mux_in0 <= cat(lit(0, width: 32), div_byp_yreg_e)
    ifu_exu_sr_mux_in1 <= cat(lit(0, width: 56), ecl_byp_eclpr_e)
    full_rd_data_m <= sr_out_mux_dout
    sr_out_mux_in0 <= cat(rd_data_m[63..3], ecl_byp_3lsb_m)
    rd_data_m <= dff_rd_data_e2m_q
    dff_rd_data_e2m_si <= lit(0, width: 64)
    exu_tlu_wsr_data_m <= wsr_data_buf_dout
    restore_rd_data_next <= restore_buf_mux_dout
    restore_rd_data <= dff_restore_buf_q
    dff_restore_buf_si <= lit(0, width: 64)
    byp_irf_rd_data_m <= rd_data_m_mux_dout
    dff_rd_data_m2w_si <= lit(0, width: 64)
    dff_rd_data_g2w_si <= lit(0, width: 64)
    byp_alu_rs1_data_e <= rs1_data_dff_q
    rs1_data_dff_si <= lit(0, width: 64)
    byp_alu_rs2_data_e <= rs2_data_dff_q
    rs2_data_dff_si <= lit(0, width: 64)
    rs3_data_e <= rs3_data_dff_q
    rs3_data_dff_si <= lit(0, width: 64)
    rs3h_data_e <= rs3h_data_dff_q
    rs3h_data_dff_si <= lit(0, width: 32)
    byp_alu_rcc_data_e <= rcc_data_dff_q
    rcc_data_dff_si <= lit(0, width: 64)
    exu_lsu_rs2_data_e <= rs2_data_out_mux_dout
    exu_lsu_rs3_data_e <= rs3_data_out_mux_dout
    rs3_data_out_mux_in1 <= cat(lit(0, width: 32), rs3h_data_e)
    rs1_data_w2 <= rs1_w2_mux_dout
    rs1_w2_mux_in0 <= dff_rd_data_g2w_q
    rs2_data_w2 <= rs2_w2_mux_dout
    rs2_w2_mux_in0 <= dff_rd_data_g2w_q
    rs3_data_w2 <= rs3_w2_mux_dout
    rs3_w2_mux_in0 <= dff_rd_data_g2w_q
    rs3h_data_w2 <= rs3h_w2_mux_dout
    rs3h_w2_mux_in0 <= dff_rd_data_g2w_q[31..0]
    rs3h_w2_mux_in1 <= dfill_data_g2[31..0]
    rs3h_w2_mux_in2 <= lsu_exu_ldxa_data_g[31..0]
    rs1_data_btwn_mux <= mux_rs1_data_1_dout
    mux_rs1_data_1_in1 <= dff_rd_data_m2w_q
    mux_rs1_data_1_in3 <= cat(ifu_exu_pc_d[47].replicate(16), ifu_exu_pc_d)
    byp_alu_rs1_data_d <= mux_rs1_data_2_dout
    rcc_data_btwn_mux <= mux_rcc_data_1_dout
    mux_rcc_data_1_in1 <= dff_rd_data_m2w_q
    mux_rcc_data_1_in3 <= lit(0, width: 64)
    byp_alu_rcc_data_d <= mux_rcc_data_2_dout
    rs2_data_btwn_mux <= mux_rs2_data_1_dout
    mux_rs2_data_1_in1 <= dff_rd_data_m2w_q
    mux_rs2_data_1_in3 <= cat(ifu_exu_imm_data_d[31].replicate(32), ifu_exu_imm_data_d)
    byp_alu_rs2_data_d <= mux_rs2_data_2_dout
    rs3_data_btwn_mux <= mux_rs3_data_1_dout
    mux_rs3_data_1_in1 <= dff_rd_data_m2w_q
    mux_rs3_data_1_in3 <= lit(0, width: 64)
    rs3_data_d <= mux_rs3_data_2_dout
    rs3h_data_btwn_mux <= mux_rs3h_data_1_dout
    mux_rs3h_data_1_in0 <= rd_data_m[31..0]
    mux_rs3h_data_1_in1 <= dff_rd_data_m2w_q[31..0]
    mux_rs3h_data_1_in3 <= lit(0, width: 32)
    rs3h_data_d <= mux_rs3h_data_2_dout
    mux_rs3h_data_2_in2 <= alu_byp_rd_data_e[31..0]
    mux_rs3h_data_2_in3 <= lsu_exu_dfill_data_g[31..0]
    rd_synd_w_l <= w1_eccgen_p
    rd_data_g <= mux_w2_data_dout
    rd_synd_w2_l <= w2_eccgen_p
    byp_irf_rd_data_w_71_64 <= (~rd_synd_w_l)
    byp_irf_rd_data_w <= cat(byp_irf_rd_data_w_71_64, dff_rd_data_m2w_q)
    byp_irf_rd_data_w2_71_64 <= (~rd_synd_w2_l)
    byp_irf_rd_data_w2 <= cat(byp_irf_rd_data_w2_71_64, dff_rd_data_g2w_q)
    so <= lit(0, width: 1)
  end
end
