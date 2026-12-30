# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: tlu_misctl.v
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

# design/sys/iop/sparc/tlu/rtl/tlu_misctl.v:39 (fixed configuration)
class TluMisctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_misctl"
  end

  output :tlu_exu_cwp_m, width: 3
  output :tlu_exu_ccr_m, width: 8
  output :tlu_lsu_asi_m, width: 8
  output :tlu_cwp_no_change_m
  output :tlu_sscan_misctl_data, width: 9
  output :tlu_ifu_trappc_w2, width: 49
  output :tlu_ifu_trapnpc_w2, width: 49
  output :tlu_pc_new_w, width: 49
  output :tlu_npc_new_w, width: 49
  output :so
  output :tlu_exu_pic_onebelow_m
  output :tlu_exu_pic_twobelow_m
  input :ctu_sscan_tid, width: 4
  input :ifu_tlu_pc_m, width: 49
  input :exu_tlu_cwp0, width: 3
  input :exu_tlu_cwp1, width: 3
  input :exu_tlu_cwp2, width: 3
  input :exu_tlu_cwp3, width: 3
  input :tlu_final_ttype_w2, width: 9
  input :tsa_wr_tid, width: 2
  input :tlu_true_pc_sel_w, width: 3
  input :tsa1_wr_vld
  input :tsa_ttype_en
  input :tsa_rd_vld_e
  input :tsa0_rdata_cwp, width: 3
  input :tsa0_rdata_pstate, width: 8
  input :tsa0_rdata_asi, width: 8
  input :tsa0_rdata_ccr, width: 8
  input :tsa0_rdata_gl, width: 2
  input :tsa0_rdata_pc, width: 47
  input :tsa1_rdata_ttype, width: 9
  input :tsa1_rdata_npc, width: 47
  input :tsa1_rdata_htstate, width: 4
  input :tlu_thrd_rsel_e, width: 4
  input :tlu_final_offset_w1, width: 9
  input :tlu_partial_trap_pc_w1, width: 34
  input :tlu_restore_pc_w1, width: 49
  input :tlu_restore_npc_w1, width: 49
  input :ifu_npc_w, width: 49
  input :tlu_restore_pc_sel_w1
  input :tlu_pic_cnt_en_m
  input :tlu_pic_onebelow_e
  input :tlu_pic_twobelow_e
  input :tlu_rst
  input :si
  input :se
  input :rclk

  wire :clk
  wire :thrd_sel_m, width: 4
  wire :tsa_wsel_thrd_w2, width: 4
  wire :tsa_rd_vld_m
  wire :tsa0_asi_m, width: 8
  wire :tsa0_cwp_m, width: 3
  wire :tsa0_ccr_m, width: 8
  wire :tsa0_pstate_m, width: 8
  wire :tsa0_gl_m, width: 2
  wire :tsa0_pc_m, width: 47
  wire :tsa1_ttype_m, width: 9
  wire :tsa1_htstate_m, width: 4
  wire :tsa1_npc_m, width: 47
  wire :pc_new_w, width: 49
  wire :npc_new_w, width: 49
  wire :ifu_pc_w, width: 49
  wire :tsa0_pc_w, width: 47
  wire :tsa1_npc_w, width: 47
  wire :sscan_tid_sel, width: 4
  wire :sscan_ttype_en, width: 4
  wire :sscan_tt_rd_sel, width: 4
  wire :sscan_tt_wr_sel, width: 4
  wire :sscan_tt0_data, width: 9
  wire :sscan_tt1_data, width: 9
  wire :sscan_tt2_data, width: 9
  wire :sscan_tt3_data, width: 9
  wire :sscan_tt0_din, width: 9
  wire :sscan_tt1_din, width: 9
  wire :sscan_tt2_din, width: 9
  wire :sscan_tt3_din, width: 9
  wire :misctl_sscan_test_data, width: 9
  wire :cwp_no_change_m
  wire :cwp_xor_m, width: 3
  wire :trap_old_cwp_m, width: 3
  wire :normal_trap_pc_w1, width: 49
  wire :normal_trap_npc_w1, width: 49
  wire :trap_pc_w1, width: 49
  wire :trap_npc_w1, width: 49
  wire :trap_pc_w2, width: 49
  wire :trap_npc_w2, width: 49
  wire :tlu_pic_onebelow_m
  wire :tlu_pic_twobelow_m
  wire :local_rst
  wire :dff_tsa0_ccr_m_q, width: 8
  wire :dff_tsa0_ccr_m_si, width: 8
  wire :dff_tsa0_cwp_m_q, width: 3
  wire :dff_tsa0_cwp_m_si, width: 3
  wire :dff_lsu_asi_m_q, width: 8
  wire :dff_lsu_asi_m_si, width: 8
  wire :dff_tsa0_pstate_m_q, width: 8
  wire :dff_tsa0_pstate_m_si, width: 8
  wire :dff_tsa0_gl_m_q, width: 2
  wire :dff_tsa0_gl_m_si, width: 2
  wire :dff_tsa0_pc_m_q, width: 47
  wire :dff_tsa0_pc_m_si, width: 47
  wire :dff_tsa1_ttype_m_q, width: 9
  wire :dff_tsa1_ttype_m_si, width: 9
  wire :dff_tsa1_htstate_m_q, width: 4
  wire :dff_tsa1_htstate_m_si, width: 4
  wire :dff_tsa1_npc_m_q, width: 47
  wire :dff_tsa1_npc_m_si, width: 47
  wire :dff_thrd_sel_m_q, width: 4
  wire :dff_thrd_sel_m_si, width: 4
  wire :mux_trap_old_cwp_m_dout, width: 3
  wire :mux_trap_old_cwp_m_sel0
  wire :mux_trap_old_cwp_m_sel1
  wire :mux_trap_old_cwp_m_sel2
  wire :mux_trap_old_cwp_m_sel3
  wire :dff_tsa_rd_vld_m_si
  wire :dffe_sscan_tt0_data_en
  wire :dffe_sscan_tt0_data_q, width: 9
  wire :dffe_sscan_tt0_data_si, width: 9
  wire :dffe_sscan_tt1_data_en
  wire :dffe_sscan_tt1_data_q, width: 9
  wire :dffe_sscan_tt1_data_si, width: 9
  wire :dffe_sscan_tt2_data_en
  wire :dffe_sscan_tt2_data_q, width: 9
  wire :dffe_sscan_tt2_data_si, width: 9
  wire :dffe_sscan_tt3_data_en
  wire :dffe_sscan_tt3_data_q, width: 9
  wire :dffe_sscan_tt3_data_si, width: 9
  wire :mx_sscan_test_data_dout, width: 9
  wire :mx_sscan_test_data_sel0
  wire :mx_sscan_test_data_sel1
  wire :mx_sscan_test_data_sel2
  wire :mx_sscan_test_data_sel3
  wire :mx_trap_pc_w1_dout, width: 49
  wire :mx_trap_pc_w1_sel0
  wire :dff_trap_pc_w2_q, width: 49
  wire :dff_trap_pc_w2_si, width: 49
  wire :mx_trap_npc_w1_dout, width: 49
  wire :mx_trap_npc_w1_sel0
  wire :dff_trap_npc_w2_q, width: 49
  wire :dff_trap_npc_w2_si, width: 49
  wire :dff_tsa0_pc_w_q, width: 47
  wire :dff_tsa0_pc_w_si, width: 47
  wire :dff_ifu_pc_w_q, width: 49
  wire :dff_ifu_pc_w_si, width: 49
  wire :mux_pc_new_w_dout, width: 49
  wire :mux_pc_new_w_in0, width: 49
  wire :mux_pc_new_w_in1, width: 49
  wire :mux_pc_new_w_sel0
  wire :mux_pc_new_w_sel1
  wire :mux_pc_new_w_sel2
  wire :dff_tsa1_npc_w_q, width: 47
  wire :dff_tsa1_npc_w_si, width: 47
  wire :mux_npc_new_w_dout, width: 49
  wire :mux_npc_new_w_in0, width: 49
  wire :mux_npc_new_w_sel0
  wire :mux_npc_new_w_sel1
  wire :dffr_tlu_exu_pic_onebelow_m_si
  wire :dffr_tlu_exu_pic_twobelow_m_si
  wire :tsa_wsel_thrd_w2_0_0
  wire :tsa_wsel_thrd_w2_1_1
  wire :tsa_wsel_thrd_w2_2_2
  wire :tsa_wsel_thrd_w2_3_3
  wire :sscan_tt_wr_sel_0_0
  wire :sscan_tt_wr_sel_1_1
  wire :sscan_tt_wr_sel_2_2
  wire :sscan_tt_wr_sel_3_3
  wire :sscan_tt_rd_sel_0_0
  wire :sscan_tt_rd_sel_1_1
  wire :sscan_tt_rd_sel_2_2
  wire :sscan_tt_rd_sel_3_3
  wire :sscan_ttype_en_0_0
  wire :sscan_ttype_en_1_1
  wire :sscan_ttype_en_2_2
  wire :sscan_ttype_en_3_3

  instance :dff_tsa0_ccr_m, DffS99, SIZE: 8
  port :tsa0_rdata_ccr => [:dff_tsa0_ccr_m, :din]
  port :clk => [:dff_tsa0_ccr_m, :clk]
  port [:dff_tsa0_ccr_m, :q] => :dff_tsa0_ccr_m_q
  port :se => [:dff_tsa0_ccr_m, :se]
  port :dff_tsa0_ccr_m_si => [:dff_tsa0_ccr_m, :si]

  instance :dff_tsa0_cwp_m, DffS67, SIZE: 3
  port :tsa0_rdata_cwp => [:dff_tsa0_cwp_m, :din]
  port :clk => [:dff_tsa0_cwp_m, :clk]
  port [:dff_tsa0_cwp_m, :q] => :dff_tsa0_cwp_m_q
  port :se => [:dff_tsa0_cwp_m, :se]
  port :dff_tsa0_cwp_m_si => [:dff_tsa0_cwp_m, :si]

  instance :dff_lsu_asi_m, DffS99, SIZE: 8
  port :tsa0_rdata_asi => [:dff_lsu_asi_m, :din]
  port :clk => [:dff_lsu_asi_m, :clk]
  port [:dff_lsu_asi_m, :q] => :dff_lsu_asi_m_q
  port :se => [:dff_lsu_asi_m, :se]
  port :dff_lsu_asi_m_si => [:dff_lsu_asi_m, :si]

  instance :dff_tsa0_pstate_m, DffS99, SIZE: 8
  port :tsa0_rdata_pstate => [:dff_tsa0_pstate_m, :din]
  port :clk => [:dff_tsa0_pstate_m, :clk]
  port [:dff_tsa0_pstate_m, :q] => :dff_tsa0_pstate_m_q
  port :se => [:dff_tsa0_pstate_m, :se]
  port :dff_tsa0_pstate_m_si => [:dff_tsa0_pstate_m, :si]

  instance :dff_tsa0_gl_m, DffS76, SIZE: 2
  port :tsa0_rdata_gl => [:dff_tsa0_gl_m, :din]
  port :clk => [:dff_tsa0_gl_m, :clk]
  port [:dff_tsa0_gl_m, :q] => :dff_tsa0_gl_m_q
  port :se => [:dff_tsa0_gl_m, :se]
  port :dff_tsa0_gl_m_si => [:dff_tsa0_gl_m, :si]

  instance :dff_tsa0_pc_m, DffS348, SIZE: 47
  port :tsa0_rdata_pc => [:dff_tsa0_pc_m, :din]
  port :clk => [:dff_tsa0_pc_m, :clk]
  port [:dff_tsa0_pc_m, :q] => :dff_tsa0_pc_m_q
  port :se => [:dff_tsa0_pc_m, :se]
  port :dff_tsa0_pc_m_si => [:dff_tsa0_pc_m, :si]

  instance :dff_tsa1_ttype_m, DffS82, SIZE: 9
  port :tsa1_rdata_ttype => [:dff_tsa1_ttype_m, :din]
  port :clk => [:dff_tsa1_ttype_m, :clk]
  port [:dff_tsa1_ttype_m, :q] => :dff_tsa1_ttype_m_q
  port :se => [:dff_tsa1_ttype_m, :se]
  port :dff_tsa1_ttype_m_si => [:dff_tsa1_ttype_m, :si]

  instance :dff_tsa1_htstate_m, DffS73, SIZE: 4
  port :tsa1_rdata_htstate => [:dff_tsa1_htstate_m, :din]
  port :clk => [:dff_tsa1_htstate_m, :clk]
  port [:dff_tsa1_htstate_m, :q] => :dff_tsa1_htstate_m_q
  port :se => [:dff_tsa1_htstate_m, :se]
  port :dff_tsa1_htstate_m_si => [:dff_tsa1_htstate_m, :si]

  instance :dff_tsa1_npc_m, DffS348, SIZE: 47
  port :tsa1_rdata_npc => [:dff_tsa1_npc_m, :din]
  port :clk => [:dff_tsa1_npc_m, :clk]
  port [:dff_tsa1_npc_m, :q] => :dff_tsa1_npc_m_q
  port :se => [:dff_tsa1_npc_m, :se]
  port :dff_tsa1_npc_m_si => [:dff_tsa1_npc_m, :si]

  instance :dff_thrd_sel_m, DffS73, SIZE: 4
  port :tlu_thrd_rsel_e => [:dff_thrd_sel_m, :din]
  port :clk => [:dff_thrd_sel_m, :clk]
  port [:dff_thrd_sel_m, :q] => :dff_thrd_sel_m_q
  port :se => [:dff_thrd_sel_m, :se]
  port :dff_thrd_sel_m_si => [:dff_thrd_sel_m, :si]

  instance :mux_trap_old_cwp_m, Mux4ds115, SIZE: 3
  port [:mux_trap_old_cwp_m, :dout] => :mux_trap_old_cwp_m_dout
  port :exu_tlu_cwp0 => [:mux_trap_old_cwp_m, :in0]
  port :exu_tlu_cwp1 => [:mux_trap_old_cwp_m, :in1]
  port :exu_tlu_cwp2 => [:mux_trap_old_cwp_m, :in2]
  port :exu_tlu_cwp3 => [:mux_trap_old_cwp_m, :in3]
  port :mux_trap_old_cwp_m_sel0 => [:mux_trap_old_cwp_m, :sel0]
  port :mux_trap_old_cwp_m_sel1 => [:mux_trap_old_cwp_m, :sel1]
  port :mux_trap_old_cwp_m_sel2 => [:mux_trap_old_cwp_m, :sel2]
  port :mux_trap_old_cwp_m_sel3 => [:mux_trap_old_cwp_m, :sel3]

  instance :dff_tsa_rd_vld_m, DffS0, SIZE: 1
  port :tsa_rd_vld_e => [:dff_tsa_rd_vld_m, :din]
  port :clk => [:dff_tsa_rd_vld_m, :clk]
  port [:dff_tsa_rd_vld_m, :q] => :tsa_rd_vld_m
  port :se => [:dff_tsa_rd_vld_m, :se]
  port :dff_tsa_rd_vld_m_si => [:dff_tsa_rd_vld_m, :si]

  instance :dffe_sscan_tt0_data, DffeS308, SIZE: 9
  port :sscan_tt0_din => [:dffe_sscan_tt0_data, :din]
  port :dffe_sscan_tt0_data_en => [:dffe_sscan_tt0_data, :en]
  port :clk => [:dffe_sscan_tt0_data, :clk]
  port [:dffe_sscan_tt0_data, :q] => :dffe_sscan_tt0_data_q
  port :se => [:dffe_sscan_tt0_data, :se]
  port :dffe_sscan_tt0_data_si => [:dffe_sscan_tt0_data, :si]

  instance :dffe_sscan_tt1_data, DffeS308, SIZE: 9
  port :sscan_tt1_din => [:dffe_sscan_tt1_data, :din]
  port :dffe_sscan_tt1_data_en => [:dffe_sscan_tt1_data, :en]
  port :clk => [:dffe_sscan_tt1_data, :clk]
  port [:dffe_sscan_tt1_data, :q] => :dffe_sscan_tt1_data_q
  port :se => [:dffe_sscan_tt1_data, :se]
  port :dffe_sscan_tt1_data_si => [:dffe_sscan_tt1_data, :si]

  instance :dffe_sscan_tt2_data, DffeS308, SIZE: 9
  port :sscan_tt2_din => [:dffe_sscan_tt2_data, :din]
  port :dffe_sscan_tt2_data_en => [:dffe_sscan_tt2_data, :en]
  port :clk => [:dffe_sscan_tt2_data, :clk]
  port [:dffe_sscan_tt2_data, :q] => :dffe_sscan_tt2_data_q
  port :se => [:dffe_sscan_tt2_data, :se]
  port :dffe_sscan_tt2_data_si => [:dffe_sscan_tt2_data, :si]

  instance :dffe_sscan_tt3_data, DffeS308, SIZE: 9
  port :sscan_tt3_din => [:dffe_sscan_tt3_data, :din]
  port :dffe_sscan_tt3_data_en => [:dffe_sscan_tt3_data, :en]
  port :clk => [:dffe_sscan_tt3_data, :clk]
  port [:dffe_sscan_tt3_data, :q] => :dffe_sscan_tt3_data_q
  port :se => [:dffe_sscan_tt3_data, :se]
  port :dffe_sscan_tt3_data_si => [:dffe_sscan_tt3_data, :si]

  instance :mx_sscan_test_data, Mux4ds349, SIZE: 9
  port [:mx_sscan_test_data, :dout] => :mx_sscan_test_data_dout
  port :sscan_tt0_data => [:mx_sscan_test_data, :in0]
  port :sscan_tt1_data => [:mx_sscan_test_data, :in1]
  port :sscan_tt2_data => [:mx_sscan_test_data, :in2]
  port :sscan_tt3_data => [:mx_sscan_test_data, :in3]
  port :mx_sscan_test_data_sel0 => [:mx_sscan_test_data, :sel0]
  port :mx_sscan_test_data_sel1 => [:mx_sscan_test_data, :sel1]
  port :mx_sscan_test_data_sel2 => [:mx_sscan_test_data, :sel2]
  port :mx_sscan_test_data_sel3 => [:mx_sscan_test_data, :sel3]

  instance :mx_trap_pc_w1, Mux2ds350, SIZE: 49
  port [:mx_trap_pc_w1, :dout] => :mx_trap_pc_w1_dout
  port :normal_trap_pc_w1 => [:mx_trap_pc_w1, :in0]
  port :tlu_restore_pc_w1 => [:mx_trap_pc_w1, :in1]
  port :mx_trap_pc_w1_sel0 => [:mx_trap_pc_w1, :sel0]
  port :tlu_restore_pc_sel_w1 => [:mx_trap_pc_w1, :sel1]

  instance :dff_trap_pc_w2, DffS254, SIZE: 49
  port :trap_pc_w1 => [:dff_trap_pc_w2, :din]
  port :clk => [:dff_trap_pc_w2, :clk]
  port [:dff_trap_pc_w2, :q] => :dff_trap_pc_w2_q
  port :se => [:dff_trap_pc_w2, :se]
  port :dff_trap_pc_w2_si => [:dff_trap_pc_w2, :si]

  instance :mx_trap_npc_w1, Mux2ds350, SIZE: 49
  port [:mx_trap_npc_w1, :dout] => :mx_trap_npc_w1_dout
  port :normal_trap_npc_w1 => [:mx_trap_npc_w1, :in0]
  port :tlu_restore_npc_w1 => [:mx_trap_npc_w1, :in1]
  port :mx_trap_npc_w1_sel0 => [:mx_trap_npc_w1, :sel0]
  port :tlu_restore_pc_sel_w1 => [:mx_trap_npc_w1, :sel1]

  instance :dff_trap_npc_w2, DffS254, SIZE: 49
  port :trap_npc_w1 => [:dff_trap_npc_w2, :din]
  port :clk => [:dff_trap_npc_w2, :clk]
  port [:dff_trap_npc_w2, :q] => :dff_trap_npc_w2_q
  port :se => [:dff_trap_npc_w2, :se]
  port :dff_trap_npc_w2_si => [:dff_trap_npc_w2, :si]

  instance :dff_tsa0_pc_w, DffS348, SIZE: 47
  port :tsa0_pc_m => [:dff_tsa0_pc_w, :din]
  port :clk => [:dff_tsa0_pc_w, :clk]
  port [:dff_tsa0_pc_w, :q] => :dff_tsa0_pc_w_q
  port :se => [:dff_tsa0_pc_w, :se]
  port :dff_tsa0_pc_w_si => [:dff_tsa0_pc_w, :si]

  instance :dff_ifu_pc_w, DffS254, SIZE: 49
  port :ifu_tlu_pc_m => [:dff_ifu_pc_w, :din]
  port :clk => [:dff_ifu_pc_w, :clk]
  port [:dff_ifu_pc_w, :q] => :dff_ifu_pc_w_q
  port :se => [:dff_ifu_pc_w, :se]
  port :dff_ifu_pc_w_si => [:dff_ifu_pc_w, :si]

  instance :mux_pc_new_w, Mux3ds351, SIZE: 49
  port [:mux_pc_new_w, :dout] => :mux_pc_new_w_dout
  port :mux_pc_new_w_in0 => [:mux_pc_new_w, :in0]
  port :mux_pc_new_w_in1 => [:mux_pc_new_w, :in1]
  port :ifu_pc_w => [:mux_pc_new_w, :in2]
  port :mux_pc_new_w_sel0 => [:mux_pc_new_w, :sel0]
  port :mux_pc_new_w_sel1 => [:mux_pc_new_w, :sel1]
  port :mux_pc_new_w_sel2 => [:mux_pc_new_w, :sel2]

  instance :dff_tsa1_npc_w, DffS348, SIZE: 47
  port :tsa1_npc_m => [:dff_tsa1_npc_w, :din]
  port :clk => [:dff_tsa1_npc_w, :clk]
  port [:dff_tsa1_npc_w, :q] => :dff_tsa1_npc_w_q
  port :se => [:dff_tsa1_npc_w, :se]
  port :dff_tsa1_npc_w_si => [:dff_tsa1_npc_w, :si]

  instance :mux_npc_new_w, Mux2ds350, SIZE: 49
  port [:mux_npc_new_w, :dout] => :mux_npc_new_w_dout
  port :mux_npc_new_w_in0 => [:mux_npc_new_w, :in0]
  port :ifu_npc_w => [:mux_npc_new_w, :in1]
  port :mux_npc_new_w_sel0 => [:mux_npc_new_w, :sel0]
  port :mux_npc_new_w_sel1 => [:mux_npc_new_w, :sel1]

  instance :dffr_tlu_exu_pic_onebelow_m, DffrS246, SIZE: 1
  port :tlu_pic_onebelow_e => [:dffr_tlu_exu_pic_onebelow_m, :din]
  port :clk => [:dffr_tlu_exu_pic_onebelow_m, :clk]
  port :local_rst => [:dffr_tlu_exu_pic_onebelow_m, :rst]
  port [:dffr_tlu_exu_pic_onebelow_m, :q] => :tlu_pic_onebelow_m
  port :se => [:dffr_tlu_exu_pic_onebelow_m, :se]
  port :dffr_tlu_exu_pic_onebelow_m_si => [:dffr_tlu_exu_pic_onebelow_m, :si]

  instance :dffr_tlu_exu_pic_twobelow_m, DffrS246, SIZE: 1
  port :tlu_pic_twobelow_e => [:dffr_tlu_exu_pic_twobelow_m, :din]
  port :clk => [:dffr_tlu_exu_pic_twobelow_m, :clk]
  port :local_rst => [:dffr_tlu_exu_pic_twobelow_m, :rst]
  port [:dffr_tlu_exu_pic_twobelow_m, :q] => :tlu_pic_twobelow_m
  port :se => [:dffr_tlu_exu_pic_twobelow_m, :se]
  port :dffr_tlu_exu_pic_twobelow_m_si => [:dffr_tlu_exu_pic_twobelow_m, :si]

  behavior do
    clk <= rclk
    tlu_exu_ccr_m <= tsa0_ccr_m
    tlu_exu_cwp_m <= tsa0_cwp_m
    tlu_lsu_asi_m <= tsa0_asi_m
    cwp_xor_m <= (trap_old_cwp_m ^ tlu_exu_cwp_m)
    cwp_no_change_m <= (~reduce_or(cwp_xor_m))
    tlu_cwp_no_change_m <= cwp_no_change_m
    sscan_tt0_din <= mux(sscan_tt_wr_sel_0_0, tlu_final_ttype_w2, tsa1_ttype_m)
    sscan_tt1_din <= mux(sscan_tt_wr_sel_1_1, tlu_final_ttype_w2, tsa1_ttype_m)
    sscan_tt2_din <= mux(sscan_tt_wr_sel_2_2, tlu_final_ttype_w2, tsa1_ttype_m)
    sscan_tt3_din <= mux(sscan_tt_wr_sel_3_3, tlu_final_ttype_w2, tsa1_ttype_m)
    sscan_tid_sel <= ctu_sscan_tid
    tlu_sscan_misctl_data <= misctl_sscan_test_data
    normal_trap_pc_w1 <= cat(lit(0, width: 1), tlu_partial_trap_pc_w1, tlu_final_offset_w1, lit(0, width: 5))
    normal_trap_npc_w1 <= cat(lit(0, width: 1), tlu_partial_trap_pc_w1, tlu_final_offset_w1, lit(4, width: 5))
    tlu_ifu_trappc_w2 <= trap_pc_w2
    tlu_ifu_trapnpc_w2 <= trap_npc_w2
    tlu_pc_new_w <= pc_new_w
    tlu_npc_new_w <= npc_new_w
    local_rst <= tlu_rst
    tlu_exu_pic_onebelow_m <= (tlu_pic_onebelow_m & tlu_pic_cnt_en_m)
    tlu_exu_pic_twobelow_m <= (tlu_pic_twobelow_m & tlu_pic_cnt_en_m)
    tsa0_ccr_m <= dff_tsa0_ccr_m_q
    dff_tsa0_ccr_m_si <= lit(0, width: 8)
    tsa0_cwp_m <= dff_tsa0_cwp_m_q
    dff_tsa0_cwp_m_si <= lit(0, width: 3)
    tsa0_asi_m <= dff_lsu_asi_m_q
    dff_lsu_asi_m_si <= lit(0, width: 8)
    tsa0_pstate_m <= dff_tsa0_pstate_m_q
    dff_tsa0_pstate_m_si <= lit(0, width: 8)
    tsa0_gl_m <= dff_tsa0_gl_m_q
    dff_tsa0_gl_m_si <= lit(0, width: 2)
    tsa0_pc_m <= dff_tsa0_pc_m_q
    dff_tsa0_pc_m_si <= lit(0, width: 47)
    tsa1_ttype_m <= dff_tsa1_ttype_m_q
    dff_tsa1_ttype_m_si <= lit(0, width: 9)
    tsa1_htstate_m <= dff_tsa1_htstate_m_q
    dff_tsa1_htstate_m_si <= lit(0, width: 4)
    tsa1_npc_m <= dff_tsa1_npc_m_q
    dff_tsa1_npc_m_si <= lit(0, width: 47)
    thrd_sel_m <= dff_thrd_sel_m_q
    dff_thrd_sel_m_si <= lit(0, width: 4)
    trap_old_cwp_m <= mux_trap_old_cwp_m_dout
    mux_trap_old_cwp_m_sel0 <= thrd_sel_m[0]
    mux_trap_old_cwp_m_sel1 <= thrd_sel_m[1]
    mux_trap_old_cwp_m_sel2 <= thrd_sel_m[2]
    mux_trap_old_cwp_m_sel3 <= thrd_sel_m[3]
    dff_tsa_rd_vld_m_si <= lit(0, width: 1)
    dffe_sscan_tt0_data_en <= sscan_ttype_en_0_0
    sscan_tt0_data <= dffe_sscan_tt0_data_q
    dffe_sscan_tt0_data_si <= lit(0, width: 9)
    dffe_sscan_tt1_data_en <= sscan_ttype_en_1_1
    sscan_tt1_data <= dffe_sscan_tt1_data_q
    dffe_sscan_tt1_data_si <= lit(0, width: 9)
    dffe_sscan_tt2_data_en <= sscan_ttype_en_2_2
    sscan_tt2_data <= dffe_sscan_tt2_data_q
    dffe_sscan_tt2_data_si <= lit(0, width: 9)
    dffe_sscan_tt3_data_en <= sscan_ttype_en_3_3
    sscan_tt3_data <= dffe_sscan_tt3_data_q
    dffe_sscan_tt3_data_si <= lit(0, width: 9)
    misctl_sscan_test_data <= mx_sscan_test_data_dout
    mx_sscan_test_data_sel0 <= sscan_tid_sel[0]
    mx_sscan_test_data_sel1 <= sscan_tid_sel[1]
    mx_sscan_test_data_sel2 <= sscan_tid_sel[2]
    mx_sscan_test_data_sel3 <= sscan_tid_sel[3]
    trap_pc_w1 <= mx_trap_pc_w1_dout
    mx_trap_pc_w1_sel0 <= (~tlu_restore_pc_sel_w1)
    trap_pc_w2 <= dff_trap_pc_w2_q
    dff_trap_pc_w2_si <= lit(0, width: 49)
    trap_npc_w1 <= mx_trap_npc_w1_dout
    mx_trap_npc_w1_sel0 <= (~tlu_restore_pc_sel_w1)
    trap_npc_w2 <= dff_trap_npc_w2_q
    dff_trap_npc_w2_si <= lit(0, width: 49)
    tsa0_pc_w <= dff_tsa0_pc_w_q
    dff_tsa0_pc_w_si <= lit(0, width: 47)
    ifu_pc_w <= dff_ifu_pc_w_q
    dff_ifu_pc_w_si <= lit(0, width: 49)
    pc_new_w <= mux_pc_new_w_dout
    mux_pc_new_w_in0 <= cat(tsa0_pc_w, lit(0, width: 2))
    mux_pc_new_w_in1 <= cat(tsa1_npc_w, lit(0, width: 2))
    mux_pc_new_w_sel0 <= tlu_true_pc_sel_w[0]
    mux_pc_new_w_sel1 <= tlu_true_pc_sel_w[1]
    mux_pc_new_w_sel2 <= tlu_true_pc_sel_w[2]
    tsa1_npc_w <= dff_tsa1_npc_w_q
    dff_tsa1_npc_w_si <= lit(0, width: 47)
    npc_new_w <= mux_npc_new_w_dout
    mux_npc_new_w_in0 <= cat(tsa1_npc_w, lit(0, width: 2))
    mux_npc_new_w_sel0 <= (~tlu_true_pc_sel_w[2])
    mux_npc_new_w_sel1 <= tlu_true_pc_sel_w[2]
    dffr_tlu_exu_pic_onebelow_m_si <= lit(0, width: 1)
    dffr_tlu_exu_pic_twobelow_m_si <= lit(0, width: 1)
    tsa_wsel_thrd_w2_0_0 <= ((~tsa_wr_tid[1]) & (~tsa_wr_tid[0]))
    tsa_wsel_thrd_w2_1_1 <= ((~tsa_wr_tid[1]) & tsa_wr_tid[0])
    tsa_wsel_thrd_w2_2_2 <= (tsa_wr_tid[1] & (~tsa_wr_tid[0]))
    tsa_wsel_thrd_w2_3_3 <= (tsa_wr_tid[1] & tsa_wr_tid[0])
    tsa_wsel_thrd_w2 <= cat(tsa_wsel_thrd_w2_3_3, tsa_wsel_thrd_w2_2_2, tsa_wsel_thrd_w2_1_1, tsa_wsel_thrd_w2_0_0)
    sscan_tt_wr_sel_0_0 <= ((tsa_ttype_en & tsa1_wr_vld) & tsa_wsel_thrd_w2_0_0)
    sscan_tt_wr_sel_1_1 <= ((tsa_ttype_en & tsa1_wr_vld) & tsa_wsel_thrd_w2_1_1)
    sscan_tt_wr_sel_2_2 <= ((tsa_ttype_en & tsa1_wr_vld) & tsa_wsel_thrd_w2_2_2)
    sscan_tt_wr_sel_3_3 <= ((tsa_ttype_en & tsa1_wr_vld) & tsa_wsel_thrd_w2_3_3)
    sscan_tt_wr_sel <= cat(sscan_tt_wr_sel_3_3, sscan_tt_wr_sel_2_2, sscan_tt_wr_sel_1_1, sscan_tt_wr_sel_0_0)
    sscan_tt_rd_sel_0_0 <= (tsa_rd_vld_m & thrd_sel_m[0])
    sscan_tt_rd_sel_1_1 <= (tsa_rd_vld_m & thrd_sel_m[1])
    sscan_tt_rd_sel_2_2 <= (tsa_rd_vld_m & thrd_sel_m[2])
    sscan_tt_rd_sel_3_3 <= (tsa_rd_vld_m & thrd_sel_m[3])
    sscan_tt_rd_sel <= cat(sscan_tt_rd_sel_3_3, sscan_tt_rd_sel_2_2, sscan_tt_rd_sel_1_1, sscan_tt_rd_sel_0_0)
    sscan_ttype_en_0_0 <= (sscan_tt_rd_sel_0_0 | sscan_tt_wr_sel_0_0)
    sscan_ttype_en_1_1 <= (sscan_tt_rd_sel_1_1 | sscan_tt_wr_sel_1_1)
    sscan_ttype_en_2_2 <= (sscan_tt_rd_sel_2_2 | sscan_tt_wr_sel_2_2)
    sscan_ttype_en_3_3 <= (sscan_tt_rd_sel_3_3 | sscan_tt_wr_sel_3_3)
    sscan_ttype_en <= cat(sscan_ttype_en_3_3, sscan_ttype_en_2_2, sscan_ttype_en_1_1, sscan_ttype_en_0_0)
    so <= lit(0, width: 1)
  end
end
