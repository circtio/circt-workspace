# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_ecl_wb.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_ecl_wb.v:29 (fixed configuration)
class SparcExuEclWb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_ecl_wb"
  end

  output :wb_ccr_wrccr_w
  output :ecl_rml_cwp_wen_e
  output :ecl_rml_cansave_wen_w
  output :ecl_rml_canrestore_wen_w
  output :ecl_rml_otherwin_wen_w
  output :ecl_rml_wstate_wen_w
  output :ecl_rml_cleanwin_wen_w
  output :ecl_byp_sel_load_m
  output :ecl_byp_sel_restore_m
  output :ecl_byp_sel_pipe_m
  output :ecl_byp_restore_m
  output :ecl_irf_tid_m, width: 2
  output :ecl_irf_rd_m, width: 5
  output :ecl_irf_rd_g, width: 5
  output :ecl_irf_wen_w2
  output :ecl_irf_tid_g, width: 2
  output :wb_e
  output :bypass_m
  output :ecl_irf_wen_w
  output :ecl_byp_sel_load_g
  output :ecl_byp_sel_muldiv_g
  output :ecl_byp_sel_restore_g
  output :wb_divcntl_ack_g
  output :wb_ccr_setcc_g
  output :ecl_byp_eclpr_e, width: 8
  output :exu_ifu_longop_done_g, width: 4
  output :ecl_div_yreg_wen_w, width: 4
  output :ecl_div_yreg_wen_g, width: 4
  output :ecl_div_yreg_shift_g, width: 4
  output :ecl_div_yreg_wen_l, width: 4
  output :wb_eccctl_spec_wen_next
  output :bypass_w
  output :wb_byplog_rd_w2, width: 5
  output :wb_byplog_tid_w2, width: 2
  output :wb_byplog_wen_w2
  output :wb_byplog_rd_g2, width: 5
  output :wb_byplog_wen_g2
  output :read_yreg_e
  output :exu_ffu_wsr_inst_e
  input :clk
  input :se
  input :reset
  input :sehold
  input :ld_rd_g, width: 5
  input :ld_tid_g, width: 2
  input :lsu_exu_dfill_vld_g
  input :lsu_exu_ldst_miss_g2
  input :rd_m, width: 5
  input :tid_m, width: 2
  input :thr_m, width: 4
  input :tid_w1, width: 2
  input :ifu_exu_wen_d
  input :ifu_exu_kill_e
  input :ecl_exu_kill_m
  input :rml_ecl_kill_m
  input :ifu_tlu_flush_w
  input :flush_w1
  input :divcntl_wb_req_g
  input :mdqctl_wb_divrd_g, width: 5
  input :mdqctl_wb_divthr_g, width: 2
  input :mdqctl_wb_mulrd_g, width: 5
  input :mdqctl_wb_multhr_g, width: 2
  input :mdqctl_wb_divsetcc_g
  input :mdqctl_wb_mulsetcc_g
  input :ecl_div_sel_div
  input :ifu_tlu_wsr_inst_d
  input :ifu_tlu_sraddr_d, width: 7
  input :rml_ecl_cwp_d, width: 3
  input :rml_ecl_cansave_d, width: 3
  input :rml_ecl_canrestore_d, width: 3
  input :rml_ecl_otherwin_d, width: 3
  input :rml_ecl_wstate_d, width: 6
  input :rml_ecl_cleanwin_d, width: 3
  input :exu_ifu_cc_d, width: 8
  input :rml_ecl_swap_done, width: 4
  input :rml_ecl_rmlop_done_e
  input :mdqctl_wb_yreg_wen_g
  input :mdqctl_wb_yreg_shift_g
  input :ecl_byp_sel_ecc_m
  input :eccctl_wb_rd_m, width: 5
  input :ifu_exu_inst_vld_e
  input :ifu_exu_inst_vld_w
  input :ifu_exu_return_d
  input :restore_e
  input :rml_ecl_fill_e
  input :early_flush_w
  input :ecl_byp_ldxa_g

  wire :wb_m
  wire :wb_w
  wire :inst_vld_noflush_wen_m
  wire :inst_vld_noflush_wen_w
  wire :ecl_irf_wen_g
  wire :yreg_wen_w
  wire :yreg_wen_w1
  wire :yreg_wen_w1_vld
  wire :wen_no_inst_vld_m
  wire :wen_no_inst_vld_w
  wire :wen_w_inst_vld
  wire :valid_e
  wire :valid_m
  wire :valid_w
  wire :ecl_sel_mul_g
  wire :ecl_sel_div_g
  wire :muldiv_tid, width: 2
  wire :setcc_g
  wire :wrsr_e
  wire :wrsr_m
  wire :wrsr_w
  wire :sraddr_e, width: 7
  wire :sraddr_m, width: 7
  wire :sraddr_w, width: 7
  wire :sraddr_ccr_w
  wire :sraddr_y_w
  wire :sraddr_cwp_e
  wire :sraddr_cansave_w
  wire :sraddr_canrestore_w
  wire :sraddr_cleanwin_w
  wire :sraddr_otherwin_w
  wire :sraddr_wstate_w
  wire :sel_cleanwin_d
  wire :sel_otherwin_d
  wire :sel_wstate_d
  wire :sel_canrestore_d
  wire :sel_ccr_d
  wire :sel_cansave_d
  wire :sel_cwp_d
  wire :sel_rdpr_mux1_d
  wire :rdpr_mux1_out, width: 3
  wire :rdpr_mux2_out, width: 8
  wire :muldiv_done_g, width: 4
  wire :multhr_dec_g, width: 4
  wire :divthr_dec_g, width: 4
  wire :thrdec_w1, width: 4
  wire :short_longop_done_e
  wire :short_longop_done_m
  wire :short_longop_done, width: 4
  wire :return_e
  wire :restore_m
  wire :restore_w
  wire :vld_restore_e
  wire :vld_restore_w
  wire :restore_request
  wire :restore_wen
  wire :restore_ready
  wire :restore_ready_next
  wire :restore_picked
  wire :restore_done, width: 4
  wire :restore_tid, width: 2
  wire :restore_rd, width: 5
  wire :restore_thr, width: 4
  wire :ecl_longop_done_kill_m, width: 4
  wire :ecl_longop_done_nokill_m, width: 4
  wire :dfill_vld_g2
  wire :ld_g
  wire :ld_g2
  wire :dfill_tid_g2, width: 2
  wire :dfill_rd_g2, width: 5
  wire :kill_ld_g2
  wire :tid_w2, width: 2
  wire :rd_w2, width: 5
  wire :dfill_vld_dff_si
  wire :dfill_tid_dff_q, width: 2
  wire :dfill_tid_dff_si, width: 2
  wire :dfill_rd_dff_q, width: 5
  wire :dfill_rd_dff_si, width: 5
  wire :wen_w2_dff_si
  wire :rd_g_mux_dout, width: 5
  wire :thr_g_mux_dout, width: 2
  wire :setcc_g_mux_sel0
  wire :dff_thr_g2w2_q, width: 2
  wire :dff_thr_g2w2_si, width: 2
  wire :dff_rd_g2w2_q, width: 5
  wire :dff_rd_g2w2_si, width: 5
  wire :dff_lsu_wen_m2w_si
  wire :ecc_wen_m2w_si
  wire :rd_mux_dout, width: 5
  wire :dff_wb_d2e_si
  wire :dff_wb_e2m_si
  wire :dff_wb_m2w_si
  wire :dff_wrsr_d2e_si
  wire :dff_wrsr_e2m_si
  wire :dff_wrsr_m2w_si
  wire :dff_sraddr_d2e_q, width: 7
  wire :dff_sraddr_d2e_si, width: 7
  wire :dff_sraddr_e2m_q, width: 7
  wire :dff_sraddr_e2m_si, width: 7
  wire :dff_sraddr_m2w_q, width: 7
  wire :dff_sraddr_m2w_si, width: 7
  wire :dff_yreg_wen_w2w1_si
  wire :rdpr_mux1_dout, width: 3
  wire :rdpr_mux2_dout, width: 8
  wire :rdpr_mux2_in1, width: 8
  wire :rdpr_mux2_in2, width: 8
  wire :rdpr_mux2_in3, width: 8
  wire :rdpr_dff_q, width: 8
  wire :rdpr_dff_si, width: 8
  wire :restore_tid_dff_q, width: 2
  wire :restore_tid_dff_si, width: 2
  wire :restore_rd_dff_q, width: 5
  wire :restore_rd_dff_si, width: 5
  wire :return_d2e_si
  wire :restore_e2m_si
  wire :restore_m2w_si
  wire :restore_ready_dff_si
  wire :longop_done_e2m_si
  wire :muldiv_done_g_0_0
  wire :muldiv_done_g_1_1
  wire :muldiv_done_g_2_2
  wire :muldiv_done_g_3_3
  wire :multhr_dec_g_0_0
  wire :multhr_dec_g_1_1
  wire :multhr_dec_g_2_2
  wire :multhr_dec_g_3_3
  wire :divthr_dec_g_0_0
  wire :divthr_dec_g_1_1
  wire :divthr_dec_g_2_2
  wire :divthr_dec_g_3_3
  wire :thrdec_w1_0_0
  wire :thrdec_w1_1_1
  wire :thrdec_w1_2_2
  wire :thrdec_w1_3_3
  wire :ecl_div_yreg_shift_g_0_0
  wire :ecl_div_yreg_shift_g_1_1
  wire :ecl_div_yreg_shift_g_2_2
  wire :ecl_div_yreg_shift_g_3_3
  wire :ecl_div_yreg_wen_w_0_0
  wire :ecl_div_yreg_wen_w_1_1
  wire :ecl_div_yreg_wen_w_2_2
  wire :ecl_div_yreg_wen_w_3_3
  wire :ecl_div_yreg_wen_g_0_0
  wire :ecl_div_yreg_wen_g_1_1
  wire :ecl_div_yreg_wen_g_2_2
  wire :ecl_div_yreg_wen_g_3_3
  wire :ecl_div_yreg_wen_l_0_0
  wire :ecl_div_yreg_wen_l_1_1
  wire :ecl_div_yreg_wen_l_2_2
  wire :ecl_div_yreg_wen_l_3_3
  wire :restore_thr_0_0
  wire :restore_thr_1_1
  wire :restore_thr_2_2
  wire :restore_thr_3_3

  instance :dfill_vld_dff, DffS0, SIZE: 1
  port :ld_g => [:dfill_vld_dff, :din]
  port :clk => [:dfill_vld_dff, :clk]
  port [:dfill_vld_dff, :q] => :ld_g2
  port :se => [:dfill_vld_dff, :se]
  port :dfill_vld_dff_si => [:dfill_vld_dff, :si]

  instance :dfill_tid_dff, DffS76, SIZE: 2
  port :ld_tid_g => [:dfill_tid_dff, :din]
  port :clk => [:dfill_tid_dff, :clk]
  port [:dfill_tid_dff, :q] => :dfill_tid_dff_q
  port :se => [:dfill_tid_dff, :se]
  port :dfill_tid_dff_si => [:dfill_tid_dff, :si]

  instance :dfill_rd_dff, DffS101, SIZE: 5
  port :ld_rd_g => [:dfill_rd_dff, :din]
  port :clk => [:dfill_rd_dff, :clk]
  port [:dfill_rd_dff, :q] => :dfill_rd_dff_q
  port :se => [:dfill_rd_dff, :se]
  port :dfill_rd_dff_si => [:dfill_rd_dff, :si]

  instance :wen_w2_dff, DffS0, SIZE: 1
  port :ecl_irf_wen_g => [:wen_w2_dff, :din]
  port :clk => [:wen_w2_dff, :clk]
  port [:wen_w2_dff, :q] => :ecl_irf_wen_w2
  port :se => [:wen_w2_dff, :se]
  port :wen_w2_dff_si => [:wen_w2_dff, :si]

  instance :rd_g_mux, Mux4ds129, SIZE: 5
  port [:rd_g_mux, :dout] => :rd_g_mux_dout
  port :dfill_rd_g2 => [:rd_g_mux, :in0]
  port :mdqctl_wb_divrd_g => [:rd_g_mux, :in1]
  port :mdqctl_wb_mulrd_g => [:rd_g_mux, :in2]
  port :restore_rd => [:rd_g_mux, :in3]
  port :ecl_byp_sel_load_g => [:rd_g_mux, :sel0]
  port :ecl_sel_div_g => [:rd_g_mux, :sel1]
  port :ecl_sel_mul_g => [:rd_g_mux, :sel2]
  port :ecl_byp_sel_restore_g => [:rd_g_mux, :sel3]

  instance :thr_g_mux, Mux4ds90, SIZE: 2
  port [:thr_g_mux, :dout] => :thr_g_mux_dout
  port :dfill_tid_g2 => [:thr_g_mux, :in0]
  port :mdqctl_wb_divthr_g => [:thr_g_mux, :in1]
  port :mdqctl_wb_multhr_g => [:thr_g_mux, :in2]
  port :restore_tid => [:thr_g_mux, :in3]
  port :ecl_byp_sel_load_g => [:thr_g_mux, :sel0]
  port :ecl_sel_div_g => [:thr_g_mux, :sel1]
  port :ecl_sel_mul_g => [:thr_g_mux, :sel2]
  port :ecl_byp_sel_restore_g => [:thr_g_mux, :sel3]

  instance :setcc_g_mux, Mux2ds77, SIZE: 1
  port [:setcc_g_mux, :dout] => :setcc_g
  port :mdqctl_wb_mulsetcc_g => [:setcc_g_mux, :in0]
  port :mdqctl_wb_divsetcc_g => [:setcc_g_mux, :in1]
  port :setcc_g_mux_sel0 => [:setcc_g_mux, :sel0]
  port :ecl_div_sel_div => [:setcc_g_mux, :sel1]

  instance :dff_thr_g2w2, DffS76, SIZE: 2
  port :ecl_irf_tid_g => [:dff_thr_g2w2, :din]
  port :clk => [:dff_thr_g2w2, :clk]
  port [:dff_thr_g2w2, :q] => :dff_thr_g2w2_q
  port :se => [:dff_thr_g2w2, :se]
  port :dff_thr_g2w2_si => [:dff_thr_g2w2, :si]

  instance :dff_rd_g2w2, DffS101, SIZE: 5
  port :ecl_irf_rd_g => [:dff_rd_g2w2, :din]
  port :clk => [:dff_rd_g2w2, :clk]
  port [:dff_rd_g2w2, :q] => :dff_rd_g2w2_q
  port :se => [:dff_rd_g2w2, :se]
  port :dff_rd_g2w2_si => [:dff_rd_g2w2, :si]

  instance :dff_lsu_wen_m2w, DffS0, SIZE: 1
  port :wen_no_inst_vld_m => [:dff_lsu_wen_m2w, :din]
  port :clk => [:dff_lsu_wen_m2w, :clk]
  port [:dff_lsu_wen_m2w, :q] => :wen_no_inst_vld_w
  port :se => [:dff_lsu_wen_m2w, :se]
  port :dff_lsu_wen_m2w_si => [:dff_lsu_wen_m2w, :si]

  instance :ecc_wen_m2w, DffS0, SIZE: 1
  port :inst_vld_noflush_wen_m => [:ecc_wen_m2w, :din]
  port :clk => [:ecc_wen_m2w, :clk]
  port [:ecc_wen_m2w, :q] => :inst_vld_noflush_wen_w
  port :se => [:ecc_wen_m2w, :se]
  port :ecc_wen_m2w_si => [:ecc_wen_m2w, :si]

  instance :rd_mux, Mux4ds129, SIZE: 5
  port [:rd_mux, :dout] => :rd_mux_dout
  port :rd_m => [:rd_mux, :in0]
  port :dfill_rd_g2 => [:rd_mux, :in1]
  port :eccctl_wb_rd_m => [:rd_mux, :in2]
  port :restore_rd => [:rd_mux, :in3]
  port :ecl_byp_sel_pipe_m => [:rd_mux, :sel0]
  port :ecl_byp_sel_load_m => [:rd_mux, :sel1]
  port :ecl_byp_sel_ecc_m => [:rd_mux, :sel2]
  port :ecl_byp_sel_restore_m => [:rd_mux, :sel3]

  instance :dff_wb_d2e, DffS0, SIZE: 1
  port :ifu_exu_wen_d => [:dff_wb_d2e, :din]
  port :clk => [:dff_wb_d2e, :clk]
  port [:dff_wb_d2e, :q] => :wb_e
  port :se => [:dff_wb_d2e, :se]
  port :dff_wb_d2e_si => [:dff_wb_d2e, :si]

  instance :dff_wb_e2m, DffS0, SIZE: 1
  port :valid_e => [:dff_wb_e2m, :din]
  port :clk => [:dff_wb_e2m, :clk]
  port [:dff_wb_e2m, :q] => :wb_m
  port :se => [:dff_wb_e2m, :se]
  port :dff_wb_e2m_si => [:dff_wb_e2m, :si]

  instance :dff_wb_m2w, DffrS246, SIZE: 1
  port :valid_m => [:dff_wb_m2w, :din]
  port :clk => [:dff_wb_m2w, :clk]
  port :reset => [:dff_wb_m2w, :rst]
  port [:dff_wb_m2w, :q] => :wb_w
  port :se => [:dff_wb_m2w, :se]
  port :dff_wb_m2w_si => [:dff_wb_m2w, :si]

  instance :dff_wrsr_d2e, DffS0, SIZE: 1
  port :ifu_tlu_wsr_inst_d => [:dff_wrsr_d2e, :din]
  port :clk => [:dff_wrsr_d2e, :clk]
  port [:dff_wrsr_d2e, :q] => :wrsr_e
  port :se => [:dff_wrsr_d2e, :se]
  port :dff_wrsr_d2e_si => [:dff_wrsr_d2e, :si]

  instance :dff_wrsr_e2m, DffS0, SIZE: 1
  port :wrsr_e => [:dff_wrsr_e2m, :din]
  port :clk => [:dff_wrsr_e2m, :clk]
  port [:dff_wrsr_e2m, :q] => :wrsr_m
  port :se => [:dff_wrsr_e2m, :se]
  port :dff_wrsr_e2m_si => [:dff_wrsr_e2m, :si]

  instance :dff_wrsr_m2w, DffS0, SIZE: 1
  port :wrsr_m => [:dff_wrsr_m2w, :din]
  port :clk => [:dff_wrsr_m2w, :clk]
  port [:dff_wrsr_m2w, :q] => :wrsr_w
  port :se => [:dff_wrsr_m2w, :se]
  port :dff_wrsr_m2w_si => [:dff_wrsr_m2w, :si]

  instance :dff_sraddr_d2e, DffS120, SIZE: 7
  port :ifu_tlu_sraddr_d => [:dff_sraddr_d2e, :din]
  port :clk => [:dff_sraddr_d2e, :clk]
  port [:dff_sraddr_d2e, :q] => :dff_sraddr_d2e_q
  port :se => [:dff_sraddr_d2e, :se]
  port :dff_sraddr_d2e_si => [:dff_sraddr_d2e, :si]

  instance :dff_sraddr_e2m, DffS120, SIZE: 7
  port :sraddr_e => [:dff_sraddr_e2m, :din]
  port :clk => [:dff_sraddr_e2m, :clk]
  port [:dff_sraddr_e2m, :q] => :dff_sraddr_e2m_q
  port :se => [:dff_sraddr_e2m, :se]
  port :dff_sraddr_e2m_si => [:dff_sraddr_e2m, :si]

  instance :dff_sraddr_m2w, DffS120, SIZE: 7
  port :sraddr_m => [:dff_sraddr_m2w, :din]
  port :clk => [:dff_sraddr_m2w, :clk]
  port [:dff_sraddr_m2w, :q] => :dff_sraddr_m2w_q
  port :se => [:dff_sraddr_m2w, :se]
  port :dff_sraddr_m2w_si => [:dff_sraddr_m2w, :si]

  instance :dff_yreg_wen_w2w1, DffS0, SIZE: 1
  port :yreg_wen_w => [:dff_yreg_wen_w2w1, :din]
  port :clk => [:dff_yreg_wen_w2w1, :clk]
  port [:dff_yreg_wen_w2w1, :q] => :yreg_wen_w1
  port :se => [:dff_yreg_wen_w2w1, :se]
  port :dff_yreg_wen_w2w1_si => [:dff_yreg_wen_w2w1, :si]

  instance :rdpr_mux1, Mux4ds115, SIZE: 3
  port [:rdpr_mux1, :dout] => :rdpr_mux1_dout
  port :rml_ecl_canrestore_d => [:rdpr_mux1, :in0]
  port :rml_ecl_cleanwin_d => [:rdpr_mux1, :in1]
  port :rml_ecl_cansave_d => [:rdpr_mux1, :in2]
  port :rml_ecl_otherwin_d => [:rdpr_mux1, :in3]
  port :sel_canrestore_d => [:rdpr_mux1, :sel0]
  port :sel_cleanwin_d => [:rdpr_mux1, :sel1]
  port :sel_cansave_d => [:rdpr_mux1, :sel2]
  port :sel_otherwin_d => [:rdpr_mux1, :sel3]

  instance :rdpr_mux2, Mux4ds139, SIZE: 8
  port [:rdpr_mux2, :dout] => :rdpr_mux2_dout
  port :exu_ifu_cc_d => [:rdpr_mux2, :in0]
  port :rdpr_mux2_in1 => [:rdpr_mux2, :in1]
  port :rdpr_mux2_in2 => [:rdpr_mux2, :in2]
  port :rdpr_mux2_in3 => [:rdpr_mux2, :in3]
  port :sel_ccr_d => [:rdpr_mux2, :sel0]
  port :sel_cwp_d => [:rdpr_mux2, :sel1]
  port :sel_wstate_d => [:rdpr_mux2, :sel2]
  port :sel_rdpr_mux1_d => [:rdpr_mux2, :sel3]

  instance :rdpr_dff, DffS99, SIZE: 8
  port :rdpr_mux2_out => [:rdpr_dff, :din]
  port :clk => [:rdpr_dff, :clk]
  port [:rdpr_dff, :q] => :rdpr_dff_q
  port :se => [:rdpr_dff, :se]
  port :rdpr_dff_si => [:rdpr_dff, :si]

  instance :restore_tid_dff, DffeS166, SIZE: 2
  port :tid_m => [:restore_tid_dff, :din]
  port :restore_m => [:restore_tid_dff, :en]
  port :clk => [:restore_tid_dff, :clk]
  port [:restore_tid_dff, :q] => :restore_tid_dff_q
  port :se => [:restore_tid_dff, :se]
  port :restore_tid_dff_si => [:restore_tid_dff, :si]

  instance :restore_rd_dff, DffeS155, SIZE: 5
  port :rd_m => [:restore_rd_dff, :din]
  port :restore_m => [:restore_rd_dff, :en]
  port :clk => [:restore_rd_dff, :clk]
  port [:restore_rd_dff, :q] => :restore_rd_dff_q
  port :se => [:restore_rd_dff, :se]
  port :restore_rd_dff_si => [:restore_rd_dff, :si]

  instance :return_d2e, DffS0, SIZE: 1
  port :ifu_exu_return_d => [:return_d2e, :din]
  port :clk => [:return_d2e, :clk]
  port [:return_d2e, :q] => :return_e
  port :se => [:return_d2e, :se]
  port :return_d2e_si => [:return_d2e, :si]

  instance :restore_e2m, DffS0, SIZE: 1
  port :vld_restore_e => [:restore_e2m, :din]
  port :clk => [:restore_e2m, :clk]
  port [:restore_e2m, :q] => :restore_m
  port :se => [:restore_e2m, :se]
  port :restore_e2m_si => [:restore_e2m, :si]

  instance :restore_m2w, DffS0, SIZE: 1
  port :restore_m => [:restore_m2w, :din]
  port :clk => [:restore_m2w, :clk]
  port [:restore_m2w, :q] => :restore_w
  port :se => [:restore_m2w, :se]
  port :restore_m2w_si => [:restore_m2w, :si]

  instance :restore_ready_dff, DffS0, SIZE: 1
  port :restore_ready_next => [:restore_ready_dff, :din]
  port :clk => [:restore_ready_dff, :clk]
  port [:restore_ready_dff, :q] => :restore_ready
  port :se => [:restore_ready_dff, :se]
  port :restore_ready_dff_si => [:restore_ready_dff, :si]

  instance :longop_done_e2m, DffS0, SIZE: 1
  port :short_longop_done_e => [:longop_done_e2m, :din]
  port :clk => [:longop_done_e2m, :clk]
  port [:longop_done_e2m, :q] => :short_longop_done_m
  port :se => [:longop_done_e2m, :se]
  port :longop_done_e2m_si => [:longop_done_e2m, :si]

  behavior do
    ld_g <= (lsu_exu_dfill_vld_g | ecl_byp_ldxa_g)
    kill_ld_g2 <= (flush_w1 & (dfill_tid_g2 == tid_w1))
    dfill_vld_g2 <= ((ld_g2 & (~kill_ld_g2)) & (~lsu_exu_ldst_miss_g2))
    wb_byplog_rd_w2 <= rd_w2
    wb_byplog_wen_w2 <= ecl_irf_wen_w2
    wb_byplog_tid_w2 <= tid_w2
    wb_byplog_rd_g2 <= dfill_rd_g2
    wb_byplog_wen_g2 <= ld_g2
    ecl_byp_sel_load_g <= (ld_g2 & ((wb_m | wrsr_m) | ecl_byp_sel_ecc_m))
    ecl_byp_sel_restore_g <= (restore_request & (((wb_m | wrsr_m) | ecl_byp_sel_ecc_m) ^ ld_g2))
    ecl_byp_sel_muldiv_g <= (~(ecl_byp_sel_load_g | ecl_byp_sel_restore_g))
    ecl_sel_mul_g <= ((~ecl_div_sel_div) & ecl_byp_sel_muldiv_g)
    ecl_sel_div_g <= (ecl_div_sel_div & ecl_byp_sel_muldiv_g)
    wb_divcntl_ack_g <= ecl_byp_sel_muldiv_g
    muldiv_tid <= mux(ecl_div_sel_div, mdqctl_wb_divthr_g, mdqctl_wb_multhr_g)
    _ecl_irf_wen_g_1 = (((ecl_byp_sel_load_g & dfill_vld_g2) | (ecl_byp_sel_restore_g & restore_wen)) | (ecl_byp_sel_muldiv_g & divcntl_wb_req_g))
    ecl_irf_wen_g <= mux(sehold, ecl_irf_wen_w2, _ecl_irf_wen_g_1)
    wb_ccr_setcc_g <= ((wb_divcntl_ack_g & divcntl_wb_req_g) & setcc_g)
    ecl_byp_sel_load_m <= ((~((wb_m | wrsr_m) | ecl_byp_sel_ecc_m)) & ld_g2)
    ecl_byp_sel_pipe_m <= ((wb_m | wrsr_m) & (~ecl_byp_sel_ecc_m))
    ecl_byp_sel_restore_m <= (~(((wb_m | wrsr_m) | ld_g2) | ecl_byp_sel_ecc_m))
    wen_no_inst_vld_m <= mux(sehold, ecl_irf_wen_w, ((dfill_vld_g2 & ecl_byp_sel_load_m) | (ecl_byp_sel_restore_m & restore_wen)))
    inst_vld_noflush_wen_m <= (ecl_byp_sel_ecc_m & (~sehold))
    ecl_irf_tid_m <= mux(ecl_byp_sel_load_m, dfill_tid_g2, mux(ecl_byp_sel_restore_m, restore_tid, tid_m))
    wen_w_inst_vld <= (valid_w | inst_vld_noflush_wen_w)
    ecl_irf_wen_w <= ((ifu_exu_inst_vld_w & wen_w_inst_vld) | wen_no_inst_vld_w)
    valid_e <= (((wb_e & (~ifu_exu_kill_e)) & (~restore_e)) & (~wrsr_e))
    bypass_m <= wb_m
    valid_m <= ((bypass_m & (~rml_ecl_kill_m)) & (~sehold))
    valid_w <= ((wb_w & (~early_flush_w)) & (~ifu_tlu_flush_w))
    bypass_w <= ((wb_w | inst_vld_noflush_wen_w) | wen_no_inst_vld_w)
    wb_eccctl_spec_wen_next <= (((valid_m | dfill_vld_g2) | restore_request) | divcntl_wb_req_g)
    ecl_rml_cwp_wen_e <= (sraddr_cwp_e & wrsr_e)
    _sraddr_cwp_e_2 = ((((((~sraddr_e[6]) & sraddr_e[5]) & (~sraddr_e[4])) & sraddr_e[3]) & (~sraddr_e[2])) & (~sraddr_e[1]))
    sraddr_cwp_e <= (_sraddr_cwp_e_2 & sraddr_e[0])
    _sraddr_y_w_3 = ((((((~sraddr_w[6]) & (~sraddr_w[5])) & (~sraddr_w[4])) & (~sraddr_w[3])) & (~sraddr_w[2])) & (~sraddr_w[1]))
    sraddr_y_w <= (_sraddr_y_w_3 & (~sraddr_w[0]))
    _sraddr_ccr_w_4 = ((((((~sraddr_w[6]) & (~sraddr_w[5])) & (~sraddr_w[4])) & (~sraddr_w[3])) & (~sraddr_w[2])) & sraddr_w[1])
    sraddr_ccr_w <= (_sraddr_ccr_w_4 & (~sraddr_w[0]))
    _sraddr_cansave_w_5 = ((((((~sraddr_w[6]) & sraddr_w[5]) & (~sraddr_w[4])) & sraddr_w[3]) & (~sraddr_w[2])) & sraddr_w[1])
    sraddr_cansave_w <= (_sraddr_cansave_w_5 & (~sraddr_w[0]))
    sraddr_canrestore_w <= (_sraddr_cansave_w_5 & sraddr_w[0])
    _sraddr_cleanwin_w_6 = ((((((~sraddr_w[6]) & sraddr_w[5]) & (~sraddr_w[4])) & sraddr_w[3]) & sraddr_w[2]) & (~sraddr_w[1]))
    sraddr_cleanwin_w <= (_sraddr_cleanwin_w_6 & (~sraddr_w[0]))
    sraddr_otherwin_w <= (_sraddr_cleanwin_w_6 & sraddr_w[0])
    _sraddr_wstate_w_7 = ((((((~sraddr_w[6]) & sraddr_w[5]) & (~sraddr_w[4])) & sraddr_w[3]) & sraddr_w[2]) & sraddr_w[1])
    sraddr_wstate_w <= (_sraddr_wstate_w_7 & (~sraddr_w[0]))
    yreg_wen_w <= ((sraddr_y_w & wrsr_w) & ifu_exu_inst_vld_w)
    yreg_wen_w1_vld <= (yreg_wen_w1 & (~flush_w1))
    wb_ccr_wrccr_w <= (sraddr_ccr_w & wrsr_w)
    ecl_rml_cansave_wen_w <= (sraddr_cansave_w & wrsr_w)
    ecl_rml_canrestore_wen_w <= (sraddr_canrestore_w & wrsr_w)
    ecl_rml_cleanwin_wen_w <= (sraddr_cleanwin_w & wrsr_w)
    ecl_rml_otherwin_wen_w <= (sraddr_otherwin_w & wrsr_w)
    ecl_rml_wstate_wen_w <= (sraddr_wstate_w & wrsr_w)
    exu_ffu_wsr_inst_e <= wrsr_e
    sel_cleanwin_d <= ((~ifu_tlu_sraddr_d[1]) & (~ifu_tlu_sraddr_d[0]))
    sel_otherwin_d <= ((~ifu_tlu_sraddr_d[1]) & ifu_tlu_sraddr_d[0])
    sel_cansave_d <= (ifu_tlu_sraddr_d[1] & (~ifu_tlu_sraddr_d[0]))
    sel_canrestore_d <= (ifu_tlu_sraddr_d[1] & ifu_tlu_sraddr_d[0])
    sel_ccr_d <= (~ifu_tlu_sraddr_d[3])
    sel_cwp_d <= (((ifu_tlu_sraddr_d[3] & (~ifu_tlu_sraddr_d[2])) & (~ifu_tlu_sraddr_d[1])) & ifu_tlu_sraddr_d[0])
    sel_wstate_d <= (((ifu_tlu_sraddr_d[3] & ifu_tlu_sraddr_d[2]) & ifu_tlu_sraddr_d[1]) & (~ifu_tlu_sraddr_d[0]))
    sel_rdpr_mux1_d <= (~((sel_ccr_d | sel_cwp_d) | sel_wstate_d))
    read_yreg_e <= (~(sraddr_e[3] | sraddr_e[1]))
    ecl_byp_restore_m <= restore_m
    vld_restore_e <= ((((restore_e & wb_e) & (~return_e)) & (~rml_ecl_fill_e)) & ifu_exu_inst_vld_e)
    vld_restore_w <= ((((restore_w & (~ifu_tlu_flush_w)) & (~early_flush_w)) & ifu_exu_inst_vld_w) & (~reset))
    restore_request <= (restore_w | restore_ready)
    restore_wen <= (vld_restore_w | restore_ready)
    restore_picked <= (ecl_byp_sel_restore_m | ecl_byp_sel_restore_g)
    restore_done <= (restore_thr & (restore_picked & restore_request).replicate(4))
    restore_ready_next <= ((vld_restore_w | restore_ready) & (~restore_picked))
    short_longop_done_e <= (((rml_ecl_rmlop_done_e | ((restore_e & (~wb_e)) & (~return_e))) & ifu_exu_inst_vld_e) & (~ifu_exu_kill_e))
    short_longop_done <= (thr_m & short_longop_done_m.replicate(4))
    ecl_longop_done_nokill_m <= (((muldiv_done_g | restore_done) | short_longop_done) | rml_ecl_swap_done)
    ecl_longop_done_kill_m <= ((muldiv_done_g | restore_done) | rml_ecl_swap_done)
    exu_ifu_longop_done_g <= mux(ecl_exu_kill_m, ecl_longop_done_kill_m, ecl_longop_done_nokill_m)
    dfill_vld_dff_si <= lit(0, width: 1)
    dfill_tid_g2 <= dfill_tid_dff_q
    dfill_tid_dff_si <= lit(0, width: 2)
    dfill_rd_g2 <= dfill_rd_dff_q
    dfill_rd_dff_si <= lit(0, width: 5)
    wen_w2_dff_si <= lit(0, width: 1)
    ecl_irf_rd_g <= rd_g_mux_dout
    ecl_irf_tid_g <= thr_g_mux_dout
    setcc_g_mux_sel0 <= (~ecl_div_sel_div)
    tid_w2 <= dff_thr_g2w2_q
    dff_thr_g2w2_si <= lit(0, width: 2)
    rd_w2 <= dff_rd_g2w2_q
    dff_rd_g2w2_si <= lit(0, width: 5)
    dff_lsu_wen_m2w_si <= lit(0, width: 1)
    ecc_wen_m2w_si <= lit(0, width: 1)
    ecl_irf_rd_m <= rd_mux_dout
    dff_wb_d2e_si <= lit(0, width: 1)
    dff_wb_e2m_si <= lit(0, width: 1)
    dff_wb_m2w_si <= lit(0, width: 1)
    dff_wrsr_d2e_si <= lit(0, width: 1)
    dff_wrsr_e2m_si <= lit(0, width: 1)
    dff_wrsr_m2w_si <= lit(0, width: 1)
    sraddr_e <= dff_sraddr_d2e_q
    dff_sraddr_d2e_si <= lit(0, width: 7)
    sraddr_m <= dff_sraddr_e2m_q
    dff_sraddr_e2m_si <= lit(0, width: 7)
    sraddr_w <= dff_sraddr_m2w_q
    dff_sraddr_m2w_si <= lit(0, width: 7)
    dff_yreg_wen_w2w1_si <= lit(0, width: 1)
    rdpr_mux1_out <= rdpr_mux1_dout
    rdpr_mux2_out <= rdpr_mux2_dout
    rdpr_mux2_in1 <= cat(lit(0, width: 5), rml_ecl_cwp_d)
    rdpr_mux2_in2 <= cat(lit(0, width: 2), rml_ecl_wstate_d)
    rdpr_mux2_in3 <= cat(lit(0, width: 5), rdpr_mux1_out)
    ecl_byp_eclpr_e <= rdpr_dff_q
    rdpr_dff_si <= lit(0, width: 8)
    restore_tid <= restore_tid_dff_q
    restore_tid_dff_si <= lit(0, width: 2)
    restore_rd <= restore_rd_dff_q
    restore_rd_dff_si <= lit(0, width: 5)
    return_d2e_si <= lit(0, width: 1)
    restore_e2m_si <= lit(0, width: 1)
    restore_m2w_si <= lit(0, width: 1)
    restore_ready_dff_si <= lit(0, width: 1)
    longop_done_e2m_si <= lit(0, width: 1)
    muldiv_done_g_0_0 <= (((wb_divcntl_ack_g & divcntl_wb_req_g) & (~muldiv_tid[1])) & (~muldiv_tid[0]))
    muldiv_done_g_1_1 <= (((wb_divcntl_ack_g & divcntl_wb_req_g) & (~muldiv_tid[1])) & muldiv_tid[0])
    muldiv_done_g_2_2 <= (((wb_divcntl_ack_g & divcntl_wb_req_g) & muldiv_tid[1]) & (~muldiv_tid[0]))
    muldiv_done_g_3_3 <= (((wb_divcntl_ack_g & divcntl_wb_req_g) & muldiv_tid[1]) & muldiv_tid[0])
    muldiv_done_g <= cat(muldiv_done_g_3_3, muldiv_done_g_2_2, muldiv_done_g_1_1, muldiv_done_g_0_0)
    multhr_dec_g_0_0 <= ((~mdqctl_wb_multhr_g[1]) & (~mdqctl_wb_multhr_g[0]))
    multhr_dec_g_1_1 <= ((~mdqctl_wb_multhr_g[1]) & mdqctl_wb_multhr_g[0])
    multhr_dec_g_2_2 <= (mdqctl_wb_multhr_g[1] & (~mdqctl_wb_multhr_g[0]))
    multhr_dec_g_3_3 <= (mdqctl_wb_multhr_g[1] & mdqctl_wb_multhr_g[0])
    multhr_dec_g <= cat(multhr_dec_g_3_3, multhr_dec_g_2_2, multhr_dec_g_1_1, multhr_dec_g_0_0)
    divthr_dec_g_0_0 <= ((~mdqctl_wb_divthr_g[1]) & (~mdqctl_wb_divthr_g[0]))
    divthr_dec_g_1_1 <= ((~mdqctl_wb_divthr_g[1]) & mdqctl_wb_divthr_g[0])
    divthr_dec_g_2_2 <= (mdqctl_wb_divthr_g[1] & (~mdqctl_wb_divthr_g[0]))
    divthr_dec_g_3_3 <= (mdqctl_wb_divthr_g[1] & mdqctl_wb_divthr_g[0])
    divthr_dec_g <= cat(divthr_dec_g_3_3, divthr_dec_g_2_2, divthr_dec_g_1_1, divthr_dec_g_0_0)
    thrdec_w1_0_0 <= ((~tid_w1[1]) & (~tid_w1[0]))
    thrdec_w1_1_1 <= ((~tid_w1[1]) & tid_w1[0])
    thrdec_w1_2_2 <= (tid_w1[1] & (~tid_w1[0]))
    thrdec_w1_3_3 <= (tid_w1[1] & tid_w1[0])
    thrdec_w1 <= cat(thrdec_w1_3_3, thrdec_w1_2_2, thrdec_w1_1_1, thrdec_w1_0_0)
    ecl_div_yreg_shift_g_0_0 <= (divthr_dec_g_0_0 & mdqctl_wb_yreg_shift_g)
    ecl_div_yreg_shift_g_1_1 <= (divthr_dec_g_1_1 & mdqctl_wb_yreg_shift_g)
    ecl_div_yreg_shift_g_2_2 <= (divthr_dec_g_2_2 & mdqctl_wb_yreg_shift_g)
    ecl_div_yreg_shift_g_3_3 <= (divthr_dec_g_3_3 & mdqctl_wb_yreg_shift_g)
    ecl_div_yreg_shift_g <= cat(
      ecl_div_yreg_shift_g_3_3, ecl_div_yreg_shift_g_2_2, ecl_div_yreg_shift_g_1_1,
      ecl_div_yreg_shift_g_0_0
    )
    ecl_div_yreg_wen_w_0_0 <= (((thrdec_w1_0_0 & yreg_wen_w1_vld) & (~ecl_div_yreg_shift_g_0_0)) & (~ecl_div_yreg_wen_g_0_0))
    ecl_div_yreg_wen_w_1_1 <= (((thrdec_w1_1_1 & yreg_wen_w1_vld) & (~ecl_div_yreg_shift_g_1_1)) & (~ecl_div_yreg_wen_g_1_1))
    ecl_div_yreg_wen_w_2_2 <= (((thrdec_w1_2_2 & yreg_wen_w1_vld) & (~ecl_div_yreg_shift_g_2_2)) & (~ecl_div_yreg_wen_g_2_2))
    ecl_div_yreg_wen_w_3_3 <= (((thrdec_w1_3_3 & yreg_wen_w1_vld) & (~ecl_div_yreg_shift_g_3_3)) & (~ecl_div_yreg_wen_g_3_3))
    ecl_div_yreg_wen_w <= cat(
      ecl_div_yreg_wen_w_3_3, ecl_div_yreg_wen_w_2_2, ecl_div_yreg_wen_w_1_1, ecl_div_yreg_wen_w_0_0
    )
    ecl_div_yreg_wen_g_0_0 <= ((multhr_dec_g_0_0 & mdqctl_wb_yreg_wen_g) & (~ecl_div_yreg_shift_g_0_0))
    ecl_div_yreg_wen_g_1_1 <= ((multhr_dec_g_1_1 & mdqctl_wb_yreg_wen_g) & (~ecl_div_yreg_shift_g_1_1))
    ecl_div_yreg_wen_g_2_2 <= ((multhr_dec_g_2_2 & mdqctl_wb_yreg_wen_g) & (~ecl_div_yreg_shift_g_2_2))
    ecl_div_yreg_wen_g_3_3 <= ((multhr_dec_g_3_3 & mdqctl_wb_yreg_wen_g) & (~ecl_div_yreg_shift_g_3_3))
    ecl_div_yreg_wen_g <= cat(
      ecl_div_yreg_wen_g_3_3, ecl_div_yreg_wen_g_2_2, ecl_div_yreg_wen_g_1_1, ecl_div_yreg_wen_g_0_0
    )
    ecl_div_yreg_wen_l_0_0 <= (~((ecl_div_yreg_wen_w_0_0 | ecl_div_yreg_wen_g_0_0) | ecl_div_yreg_shift_g_0_0))
    ecl_div_yreg_wen_l_1_1 <= (~((ecl_div_yreg_wen_w_1_1 | ecl_div_yreg_wen_g_1_1) | ecl_div_yreg_shift_g_1_1))
    ecl_div_yreg_wen_l_2_2 <= (~((ecl_div_yreg_wen_w_2_2 | ecl_div_yreg_wen_g_2_2) | ecl_div_yreg_shift_g_2_2))
    ecl_div_yreg_wen_l_3_3 <= (~((ecl_div_yreg_wen_w_3_3 | ecl_div_yreg_wen_g_3_3) | ecl_div_yreg_shift_g_3_3))
    ecl_div_yreg_wen_l <= cat(
      ecl_div_yreg_wen_l_3_3, ecl_div_yreg_wen_l_2_2, ecl_div_yreg_wen_l_1_1, ecl_div_yreg_wen_l_0_0
    )
    restore_thr_0_0 <= ((~restore_tid[1]) & (~restore_tid[0]))
    restore_thr_1_1 <= ((~restore_tid[1]) & restore_tid[0])
    restore_thr_2_2 <= (restore_tid[1] & (~restore_tid[0]))
    restore_thr_3_3 <= (restore_tid[1] & restore_tid[0])
    restore_thr <= cat(restore_thr_3_3, restore_thr_2_2, restore_thr_1_1, restore_thr_0_0)
  end
end
