# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_irf.v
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

# T1-common/srams/bw_r_irf.v:1029 (fixed configuration)
class BwRIrf < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "bw_r_irf"
  end

  output :so
  output :irf_byp_rs1_data_d_l, width: 72
  output :irf_byp_rs2_data_d_l, width: 72
  output :irf_byp_rs3_data_d_l, width: 72
  output :irf_byp_rs3h_data_d_l, width: 32
  input :rclk
  input :reset_l
  input :si
  input :se
  input :sehold
  input :rst_tri_en
  input :ifu_exu_tid_s2, width: 2
  input :ifu_exu_rs1_s, width: 5
  input :ifu_exu_rs2_s, width: 5
  input :ifu_exu_rs3_s, width: 5
  input :ifu_exu_ren1_s
  input :ifu_exu_ren2_s
  input :ifu_exu_ren3_s
  input :ecl_irf_wen_w
  input :ecl_irf_wen_w2
  input :ecl_irf_rd_m, width: 5
  input :ecl_irf_rd_g, width: 5
  input :byp_irf_rd_data_w, width: 72
  input :byp_irf_rd_data_w2, width: 72
  input :ecl_irf_tid_m, width: 2
  input :ecl_irf_tid_g, width: 2
  input :rml_irf_old_lo_cwp_e, width: 3
  input :rml_irf_new_lo_cwp_e, width: 3
  input :rml_irf_old_e_cwp_e, width: 2
  input :rml_irf_new_e_cwp_e, width: 2
  input :rml_irf_swap_even_e
  input :rml_irf_swap_odd_e
  input :rml_irf_swap_local_e
  input :rml_irf_kill_restore_w
  input :rml_irf_cwpswap_tid_e, width: 2
  input :rml_irf_old_agp, width: 2
  input :rml_irf_new_agp, width: 2
  input :rml_irf_swap_global
  input :rml_irf_global_tid, width: 2

  wire :irf_byp_rs1_data_d, width: 72
  wire :irf_byp_rs2_data_d, width: 72
  wire :irf_byp_rs3_data_d, width: 72
  wire :irf_byp_rs3h_data_d, width: 72
  wire :ecl_irf_tid_w, width: 2
  wire :ecl_irf_tid_w2, width: 2
  wire :ecl_irf_rd_w, width: 5
  wire :ecl_irf_rd_w2, width: 5
  wire :ifu_exu_thr_d, width: 2
  wire :ifu_exu_ren1_d
  wire :ifu_exu_ren2_d
  wire :ifu_exu_ren3_d
  wire :ifu_exu_rs1_d, width: 5
  wire :ifu_exu_rs2_d, width: 5
  wire :ifu_exu_rs3_d, width: 5
  wire :thr_rs1, width: 7
  wire :thr_rs2, width: 7
  wire :thr_rs3, width: 7
  wire :thr_rs3h, width: 7
  wire :thr_rd_w, width: 7
  wire :thr_rd_w2, width: 7
  wire :cwpswap_tid_m, width: 2
  wire :cwpswap_tid_w, width: 2
  wire :old_lo_cwp_m, width: 3
  wire :new_lo_cwp_m, width: 3
  wire :new_lo_cwp_w, width: 3
  wire :old_e_cwp_m, width: 2
  wire :new_e_cwp_m, width: 2
  wire :new_e_cwp_w, width: 2
  wire :swap_local_m
  wire :swap_local_w
  wire :swap_even_m
  wire :swap_even_w
  wire :swap_odd_m
  wire :swap_odd_w
  wire :kill_restore_d1
  wire :swap_global_d1
  wire :swap_global_d2
  wire :global_tid_d1, width: 2
  wire :global_tid_d2, width: 2
  wire :old_agp_d1, width: 2
  wire :new_agp_d1, width: 2
  wire :new_agp_d2, width: 2
  wire :active_win_thr_rd_w_neg, width: 72
  wire :active_win_thr_rd_w2_neg, width: 72
  wire :thr_rd_w_neg, width: 7
  wire :thr_rd_w2_neg, width: 7
  wire :active_win_thr_rd_w_neg_wr_en
  wire :active_win_thr_rd_w2_neg_wr_en
  wire :rst_tri_en_neg
  wire :clk
  wire :ren1_s
  wire :ren2_s
  wire :ren3_s
  wire :rs1_s, width: 5
  wire :rs2_s, width: 5
  wire :rs3_s, width: 5
  wire :tid_s, width: 2
  wire :tid_g, width: 2
  wire :tid_m, width: 2
  wire :rd_m, width: 5
  wire :rd_g, width: 5
  wire :kill_restore_w
  wire :swap_global_d1_vld
  wire :swap_local_m_vld
  wire :swap_even_m_vld
  wire :swap_odd_m_vld
  wire :wr_en
  wire :wr_en2
  wire :clk_n
  wire :dff_ren1_s2d_si
  wire :dff_ren2_s2d_si
  wire :dff_ren3_s2d_si
  wire :dff_rs1_s2d_q, width: 5
  wire :dff_rs1_s2d_si, width: 5
  wire :dff_rs2_s2d_q, width: 5
  wire :dff_rs2_s2d_si, width: 5
  wire :dff_rs3_s2d_q, width: 5
  wire :dff_rs3_s2d_si, width: 5
  wire :dff_thr_s2d_q, width: 2
  wire :dff_thr_s2d_si, width: 2
  wire :dff_thr_g2w2_q, width: 2
  wire :dff_thr_g2w2_si, width: 2
  wire :dff_thr_m2w_q, width: 2
  wire :dff_thr_m2w_si, width: 2
  wire :dff_rd_m2w_q, width: 5
  wire :dff_rd_m2w_si, width: 5
  wire :dff_rd_g2w2_q, width: 5
  wire :dff_rd_g2w2_si, width: 5

  instance :dff_ren1_s2d, DffS, SIZE: 1
  port :ren1_s => [:dff_ren1_s2d, :din]
  port :clk => [:dff_ren1_s2d, :clk]
  port [:dff_ren1_s2d, :q] => :ifu_exu_ren1_d
  port :se => [:dff_ren1_s2d, :se]
  port :dff_ren1_s2d_si => [:dff_ren1_s2d, :si]

  instance :dff_ren2_s2d, DffS, SIZE: 1
  port :ren2_s => [:dff_ren2_s2d, :din]
  port :clk => [:dff_ren2_s2d, :clk]
  port [:dff_ren2_s2d, :q] => :ifu_exu_ren2_d
  port :se => [:dff_ren2_s2d, :se]
  port :dff_ren2_s2d_si => [:dff_ren2_s2d, :si]

  instance :dff_ren3_s2d, DffS, SIZE: 1
  port :ren3_s => [:dff_ren3_s2d, :din]
  port :clk => [:dff_ren3_s2d, :clk]
  port [:dff_ren3_s2d, :q] => :ifu_exu_ren3_d
  port :se => [:dff_ren3_s2d, :se]
  port :dff_ren3_s2d_si => [:dff_ren3_s2d, :si]

  instance :dff_rs1_s2d, DffS17, SIZE: 5
  port :rs1_s => [:dff_rs1_s2d, :din]
  port :clk => [:dff_rs1_s2d, :clk]
  port [:dff_rs1_s2d, :q] => :dff_rs1_s2d_q
  port :se => [:dff_rs1_s2d, :se]
  port :dff_rs1_s2d_si => [:dff_rs1_s2d, :si]

  instance :dff_rs2_s2d, DffS17, SIZE: 5
  port :rs2_s => [:dff_rs2_s2d, :din]
  port :clk => [:dff_rs2_s2d, :clk]
  port [:dff_rs2_s2d, :q] => :dff_rs2_s2d_q
  port :se => [:dff_rs2_s2d, :se]
  port :dff_rs2_s2d_si => [:dff_rs2_s2d, :si]

  instance :dff_rs3_s2d, DffS17, SIZE: 5
  port :rs3_s => [:dff_rs3_s2d, :din]
  port :clk => [:dff_rs3_s2d, :clk]
  port [:dff_rs3_s2d, :q] => :dff_rs3_s2d_q
  port :se => [:dff_rs3_s2d, :se]
  port :dff_rs3_s2d_si => [:dff_rs3_s2d, :si]

  instance :dff_thr_s2d, DffS4, SIZE: 2
  port :tid_s => [:dff_thr_s2d, :din]
  port :clk => [:dff_thr_s2d, :clk]
  port [:dff_thr_s2d, :q] => :dff_thr_s2d_q
  port :se => [:dff_thr_s2d, :se]
  port :dff_thr_s2d_si => [:dff_thr_s2d, :si]

  instance :dff_thr_g2w2, DffS4, SIZE: 2
  port :tid_g => [:dff_thr_g2w2, :din]
  port :clk => [:dff_thr_g2w2, :clk]
  port [:dff_thr_g2w2, :q] => :dff_thr_g2w2_q
  port :se => [:dff_thr_g2w2, :se]
  port :dff_thr_g2w2_si => [:dff_thr_g2w2, :si]

  instance :dff_thr_m2w, DffS4, SIZE: 2
  port :tid_m => [:dff_thr_m2w, :din]
  port :clk => [:dff_thr_m2w, :clk]
  port [:dff_thr_m2w, :q] => :dff_thr_m2w_q
  port :se => [:dff_thr_m2w, :se]
  port :dff_thr_m2w_si => [:dff_thr_m2w, :si]

  instance :dff_rd_m2w, DffS17, SIZE: 5
  port :rd_m => [:dff_rd_m2w, :din]
  port :clk => [:dff_rd_m2w, :clk]
  port [:dff_rd_m2w, :q] => :dff_rd_m2w_q
  port :se => [:dff_rd_m2w, :se]
  port :dff_rd_m2w_si => [:dff_rd_m2w, :si]

  instance :dff_rd_g2w2, DffS17, SIZE: 5
  port :rd_g => [:dff_rd_g2w2, :din]
  port :clk => [:dff_rd_g2w2, :clk]
  port [:dff_rd_g2w2, :q] => :dff_rd_g2w2_q
  port :se => [:dff_rd_g2w2, :se]
  port :dff_rd_g2w2_si => [:dff_rd_g2w2, :si]

  instance :bw_r_irf_core, BwRIrfCore
  port :clk => [:bw_r_irf_core, :clk]
  port :ifu_exu_ren1_d => [:bw_r_irf_core, :ifu_exu_ren1_d]
  port :ifu_exu_ren2_d => [:bw_r_irf_core, :ifu_exu_ren2_d]
  port :ifu_exu_ren3_d => [:bw_r_irf_core, :ifu_exu_ren3_d]
  port :thr_rs1 => [:bw_r_irf_core, :thr_rs1]
  port :thr_rs2 => [:bw_r_irf_core, :thr_rs2]
  port :thr_rs3 => [:bw_r_irf_core, :thr_rs3]
  port :thr_rs3h => [:bw_r_irf_core, :thr_rs3h]
  port [:bw_r_irf_core, :irf_byp_rs1_data_d] => :irf_byp_rs1_data_d
  port [:bw_r_irf_core, :irf_byp_rs2_data_d] => :irf_byp_rs2_data_d
  port [:bw_r_irf_core, :irf_byp_rs3_data_d] => :irf_byp_rs3_data_d
  port [:bw_r_irf_core, :irf_byp_rs3h_data_d] => :irf_byp_rs3h_data_d
  port :wr_en => [:bw_r_irf_core, :wr_en]
  port :wr_en2 => [:bw_r_irf_core, :wr_en2]
  port :active_win_thr_rd_w_neg => [:bw_r_irf_core, :active_win_thr_rd_w_neg]
  port :active_win_thr_rd_w2_neg => [:bw_r_irf_core, :active_win_thr_rd_w2_neg]
  port :thr_rd_w_neg => [:bw_r_irf_core, :thr_rd_w_neg]
  port :thr_rd_w2_neg => [:bw_r_irf_core, :thr_rd_w2_neg]
  port :swap_global_d1_vld => [:bw_r_irf_core, :swap_global_d1_vld]
  port :swap_global_d2 => [:bw_r_irf_core, :swap_global_d2]
  port :global_tid_d1 => [:bw_r_irf_core, :global_tid_d1]
  port :global_tid_d2 => [:bw_r_irf_core, :global_tid_d2]
  port :old_agp_d1 => [:bw_r_irf_core, :old_agp_d1]
  port :new_agp_d2 => [:bw_r_irf_core, :new_agp_d2]
  port :swap_local_m_vld => [:bw_r_irf_core, :swap_local_m_vld]
  port :swap_local_w => [:bw_r_irf_core, :swap_local_w]
  port :old_lo_cwp_m => [:bw_r_irf_core, :old_lo_cwp_m]
  port :new_lo_cwp_w => [:bw_r_irf_core, :new_lo_cwp_w]
  port :swap_even_m_vld => [:bw_r_irf_core, :swap_even_m_vld]
  port :swap_even_w => [:bw_r_irf_core, :swap_even_w]
  port :old_e_cwp_m => [:bw_r_irf_core, :old_e_cwp_m]
  port :new_e_cwp_w => [:bw_r_irf_core, :new_e_cwp_w]
  port :swap_odd_m_vld => [:bw_r_irf_core, :swap_odd_m_vld]
  port :swap_odd_w => [:bw_r_irf_core, :swap_odd_w]
  port :cwpswap_tid_m => [:bw_r_irf_core, :cwpswap_tid_m]
  port :cwpswap_tid_w => [:bw_r_irf_core, :cwpswap_tid_w]
  port :kill_restore_w => [:bw_r_irf_core, :kill_restore_w]

  sequential clock: :clk_n do
    rst_tri_en_neg <= rst_tri_en
    _active_win_thr_rd_w_neg_1 = mux((ecl_irf_wen_w & (thr_rd_w[4..0] != lit(0, width: 5))), byp_irf_rd_data_w, active_win_thr_rd_w_neg)
    active_win_thr_rd_w_neg <= mux(((ecl_irf_wen_w & ecl_irf_wen_w2) & (thr_rd_w == thr_rd_w2)), lit(0, width: 72), _active_win_thr_rd_w_neg_1)
    thr_rd_w_neg <= mux(((ecl_irf_wen_w & ecl_irf_wen_w2) & (thr_rd_w == thr_rd_w2)), thr_rd_w, mux((ecl_irf_wen_w & (thr_rd_w[4..0] != lit(0, width: 5))), thr_rd_w, thr_rd_w_neg))
    active_win_thr_rd_w_neg_wr_en <= mux(((ecl_irf_wen_w & ecl_irf_wen_w2) & (thr_rd_w == thr_rd_w2)), lit(1, width: 1), (ecl_irf_wen_w & (thr_rd_w[4..0] != lit(0, width: 5))))
    active_win_thr_rd_w2_neg_wr_en <= mux(((ecl_irf_wen_w & ecl_irf_wen_w2) & (thr_rd_w == thr_rd_w2)), lit(0, width: 1), (ecl_irf_wen_w2 & (thr_rd_w2[4..0] != lit(0, width: 5))))
    _active_win_thr_rd_w2_neg_2 = mux((ecl_irf_wen_w2 & (thr_rd_w2[4..0] != lit(0, width: 5))), byp_irf_rd_data_w2, active_win_thr_rd_w2_neg)
    active_win_thr_rd_w2_neg <= mux(((ecl_irf_wen_w & ecl_irf_wen_w2) & (thr_rd_w == thr_rd_w2)), active_win_thr_rd_w2_neg, _active_win_thr_rd_w2_neg_2)
    thr_rd_w2_neg <= mux(((ecl_irf_wen_w & ecl_irf_wen_w2) & (thr_rd_w == thr_rd_w2)), thr_rd_w2_neg, mux((ecl_irf_wen_w2 & (thr_rd_w2[4..0] != lit(0, width: 5))), thr_rd_w2, thr_rd_w2_neg))
  end

  sequential clock: :clk do
    cwpswap_tid_m <= mux(sehold, cwpswap_tid_m, rml_irf_cwpswap_tid_e)
    cwpswap_tid_w <= cwpswap_tid_m
    old_lo_cwp_m <= mux(sehold, old_lo_cwp_m, rml_irf_old_lo_cwp_e)
    new_lo_cwp_m <= mux(sehold, new_lo_cwp_m, rml_irf_new_lo_cwp_e)
    new_lo_cwp_w <= new_lo_cwp_m
    old_e_cwp_m <= mux(sehold, old_e_cwp_m, rml_irf_old_e_cwp_e)
    new_e_cwp_m <= mux(sehold, new_e_cwp_m, rml_irf_new_e_cwp_e)
    new_e_cwp_w <= new_e_cwp_m
    swap_local_m <= mux(sehold, (swap_local_m & rst_tri_en), rml_irf_swap_local_e)
    swap_local_w <= swap_local_m_vld
    swap_odd_m <= mux(sehold, (swap_odd_m & rst_tri_en), rml_irf_swap_odd_e)
    swap_odd_w <= swap_odd_m_vld
    swap_even_m <= mux(sehold, (swap_even_m & rst_tri_en), rml_irf_swap_even_e)
    swap_even_w <= swap_even_m_vld
    kill_restore_d1 <= kill_restore_w
  end

  sequential clock: :clk do
    swap_global_d1 <= mux(sehold, (swap_global_d1 & rst_tri_en), rml_irf_swap_global)
    swap_global_d2 <= swap_global_d1_vld
    global_tid_d1 <= mux(sehold, global_tid_d1, rml_irf_global_tid)
    global_tid_d2 <= global_tid_d1
    old_agp_d1 <= mux(sehold, old_agp_d1, rml_irf_old_agp)
    new_agp_d1 <= mux(sehold, new_agp_d1, rml_irf_new_agp)
    new_agp_d2 <= new_agp_d1
  end

  behavior do
    clk <= rclk
    _rd_g_3 = cat(
      ifu_exu_ren1_d, ifu_exu_ren2_d, ifu_exu_ren3_d, ifu_exu_rs1_d, ifu_exu_rs2_d, ifu_exu_rs3_d,
      ifu_exu_thr_d, ecl_irf_tid_w2, ecl_irf_tid_w, ecl_irf_rd_w, ecl_irf_rd_w2
    )
    _rd_g_4 = cat(
      ifu_exu_ren1_s, ifu_exu_ren2_s, ifu_exu_ren3_s, ifu_exu_rs1_s, ifu_exu_rs2_s, ifu_exu_rs3_s,
      ifu_exu_tid_s2, ecl_irf_tid_g, ecl_irf_tid_m, ecl_irf_rd_m, ecl_irf_rd_g
    )
    rd_g <= mux(sehold, _rd_g_3, _rd_g_4)[4..0]
    rd_m <= mux(sehold, _rd_g_3, _rd_g_4)[9..5]
    tid_m <= mux(sehold, _rd_g_3, _rd_g_4)[11..10]
    tid_g <= mux(sehold, _rd_g_3, _rd_g_4)[13..12]
    tid_s <= mux(sehold, _rd_g_3, _rd_g_4)[15..14]
    rs3_s <= mux(sehold, _rd_g_3, _rd_g_4)[20..16]
    rs2_s <= mux(sehold, _rd_g_3, _rd_g_4)[25..21]
    rs1_s <= mux(sehold, _rd_g_3, _rd_g_4)[30..26]
    ren3_s <= mux(sehold, _rd_g_3, _rd_g_4)[31]
    ren2_s <= mux(sehold, _rd_g_3, _rd_g_4)[32]
    ren1_s <= mux(sehold, _rd_g_3, _rd_g_4)[33]
    thr_rs1 <= cat(ifu_exu_thr_d, ifu_exu_rs1_d)
    thr_rs2 <= cat(ifu_exu_thr_d, ifu_exu_rs2_d)
    thr_rs3 <= cat(ifu_exu_thr_d, ifu_exu_rs3_d)
    thr_rs3h <= cat(ifu_exu_thr_d, ifu_exu_rs3_d[4..1], lit(1, width: 1))
    thr_rd_w <= cat(ecl_irf_tid_w, ecl_irf_rd_w)
    thr_rd_w2 <= cat(ecl_irf_tid_w2, ecl_irf_rd_w2)
    irf_byp_rs1_data_d_l <= (~irf_byp_rs1_data_d)
    irf_byp_rs2_data_d_l <= (~irf_byp_rs2_data_d)
    irf_byp_rs3_data_d_l <= (~irf_byp_rs3_data_d)
    irf_byp_rs3h_data_d_l <= (~irf_byp_rs3h_data_d[31..0])
    kill_restore_w <= mux(sehold, kill_restore_d1, rml_irf_kill_restore_w)
    swap_local_m_vld <= (swap_local_m & (~rst_tri_en))
    swap_odd_m_vld <= (swap_odd_m & (~rst_tri_en))
    swap_even_m_vld <= (swap_even_m & (~rst_tri_en))
    swap_global_d1_vld <= (swap_global_d1 & (~rst_tri_en))
    wr_en <= (active_win_thr_rd_w_neg_wr_en & ((~rst_tri_en) | (~rst_tri_en_neg)))
    wr_en2 <= (active_win_thr_rd_w2_neg_wr_en & ((~rst_tri_en) | (~rst_tri_en_neg)))
    clk_n <= (~clk)
    dff_ren1_s2d_si <= lit(0, width: 1)
    dff_ren2_s2d_si <= lit(0, width: 1)
    dff_ren3_s2d_si <= lit(0, width: 1)
    ifu_exu_rs1_d <= dff_rs1_s2d_q
    dff_rs1_s2d_si <= lit(0, width: 5)
    ifu_exu_rs2_d <= dff_rs2_s2d_q
    dff_rs2_s2d_si <= lit(0, width: 5)
    ifu_exu_rs3_d <= dff_rs3_s2d_q
    dff_rs3_s2d_si <= lit(0, width: 5)
    ifu_exu_thr_d <= dff_thr_s2d_q
    dff_thr_s2d_si <= lit(0, width: 2)
    ecl_irf_tid_w2 <= dff_thr_g2w2_q
    dff_thr_g2w2_si <= lit(0, width: 2)
    ecl_irf_tid_w <= dff_thr_m2w_q
    dff_thr_m2w_si <= lit(0, width: 2)
    ecl_irf_rd_w <= dff_rd_m2w_q
    dff_rd_m2w_si <= lit(0, width: 5)
    ecl_irf_rd_w2 <= dff_rd_g2w2_q
    dff_rd_g2w2_si <= lit(0, width: 5)
    so <= lit(0, width: 1)
  end
end
