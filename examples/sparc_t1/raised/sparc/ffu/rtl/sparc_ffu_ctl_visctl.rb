# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ffu_ctl_visctl.v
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

# design/sys/iop/sparc/ffu/rtl/sparc_ffu_ctl_visctl.v:27 (fixed configuration)
class SparcFfuCtlVisctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ffu_ctl_visctl"
  end

  output :ctl_vis_sel_add
  output :ctl_vis_sel_log
  output :ctl_vis_sel_align
  output :ctl_vis_add32
  output :ctl_vis_subtract
  output :ctl_vis_cin
  output :ctl_vis_align0
  output :ctl_vis_align2
  output :ctl_vis_align4
  output :ctl_vis_align6
  output :ctl_vis_align_odd
  output :ctl_vis_log_sel_pass
  output :ctl_vis_log_sel_nand
  output :ctl_vis_log_sel_nor
  output :ctl_vis_log_sel_xor
  output :ctl_vis_log_invert_rs1
  output :ctl_vis_log_invert_rs2
  output :ctl_vis_log_constant
  output :ctl_vis_log_pass_const
  output :ctl_vis_log_pass_rs1
  output :ctl_vis_log_pass_rs2
  output :vis_result
  output :illegal_vis_e
  output :vis_nofrf_e
  output :visop_m
  output :visop_w_vld
  output :vis_wen_next
  output :fpu_rnd, width: 2
  output :ffu_exu_rsr_data_hi_m, width: 32
  output :ffu_exu_rsr_data_mid_m, width: 3
  output :ffu_exu_rsr_data_lo_m, width: 8
  output :ctl_dp_wsr_data_w2, width: 37
  output :ctl_dp_gsr_wsr_w2, width: 4
  output :ctl_dp_thr_e, width: 4
  input :clk
  input :se
  input :reset
  input :opf, width: 9
  input :tid_w2, width: 2
  input :tid_e, width: 2
  input :tid, width: 2
  input :visop_e
  input :kill_w
  input :ifu_tlu_sraddr_d, width: 7
  input :exu_ffu_wsr_inst_e
  input :exu_ffu_gsr_align_m, width: 3
  input :exu_ffu_gsr_rnd_m, width: 3
  input :exu_ffu_gsr_mask_m, width: 32
  input :exu_ffu_gsr_scale_m, width: 5
  input :ifu_ffu_rnd_e, width: 3
  input :dp_ctl_fsr_rnd, width: 2
  input :flush_w2
  input :thr_match_mw2
  input :thr_match_ww2
  input :ifu_tlu_inst_vld_w
  input :ue_trap_w3
  input :frs1_e, width: 5
  input :frs2_e, width: 5
  input :frd_e, width: 5
  input :rollback_c3
  input :rollback_rs2_w2
  input :visop
  input :rollback_rs1_w3
  input :dp_ctl_gsr_mask_e, width: 32
  input :dp_ctl_gsr_scale_e, width: 5

  wire :illegal_rs1_e
  wire :illegal_rs2_e
  wire :illegal_siam_e
  wire :rs2_check_nonzero_e
  wire :rs1_check_nonzero_e
  wire :issue_visop_e
  wire :visop_w
  wire :visop_w2_vld
  wire :visop_w2
  wire :visop_w3
  wire :visop_w3_vld
  wire :add
  wire :align
  wire :sun_logic
  wire :siam
  wire :alignaddr
  wire :opf_log_zero
  wire :opf_log_one
  wire :opf_log_src1
  wire :opf_log_src2
  wire :opf_log_not1
  wire :opf_log_not2
  wire :opf_log_or
  wire :opf_log_nor
  wire :opf_log_and
  wire :opf_log_nand
  wire :opf_log_xor
  wire :opf_log_xnor
  wire :opf_log_ornot1
  wire :opf_log_ornot2
  wire :opf_log_andnot1
  wire :opf_log_andnot2
  wire :invert_rs1_next
  wire :invert_rs2_next
  wire :log_pass_rs1_next
  wire :log_pass_rs2_next
  wire :log_pass_rs1
  wire :log_pass_rs2
  wire :t0_gsr_rnd, width: 3
  wire :t1_gsr_rnd, width: 3
  wire :t2_gsr_rnd, width: 3
  wire :t3_gsr_rnd, width: 3
  wire :t0_gsr_align, width: 3
  wire :t1_gsr_align, width: 3
  wire :t2_gsr_align, width: 3
  wire :t3_gsr_align, width: 3
  wire :t0_gsr_rnd_next, width: 3
  wire :t1_gsr_rnd_next, width: 3
  wire :t2_gsr_rnd_next, width: 3
  wire :t3_gsr_rnd_next, width: 3
  wire :t0_gsr_align_next, width: 3
  wire :t1_gsr_align_next, width: 3
  wire :t2_gsr_align_next, width: 3
  wire :t3_gsr_align_next, width: 3
  wire :gsr_rnd_e, width: 3
  wire :gsr_align_e, width: 3
  wire :t0_rnd_wen_l
  wire :t0_gsr_wsr_w2
  wire :t0_siam_w2
  wire :t0_align_wen_l
  wire :t0_alignaddr_w2
  wire :t1_rnd_wen_l
  wire :t1_gsr_wsr_w2
  wire :t1_siam_w2
  wire :t1_align_wen_l
  wire :t1_alignaddr_w2
  wire :t2_rnd_wen_l
  wire :t2_gsr_wsr_w2
  wire :t2_siam_w2
  wire :t2_align_wen_l
  wire :t2_alignaddr_w2
  wire :t3_rnd_wen_l
  wire :t3_gsr_wsr_w2
  wire :t3_siam_w2
  wire :t3_align_wen_l
  wire :t3_alignaddr_w2
  wire :siam_rnd, width: 3
  wire :thr_w2, width: 4
  wire :thr_fp, width: 4
  wire :gsr_addr_d
  wire :gsr_addr_e
  wire :wgsr_e
  wire :wgsr_m
  wire :wgsr_w
  wire :wgsr_vld_m
  wire :wgsr_vld_w
  wire :wgsr_vld_w2
  wire :wgsr_w2
  wire :gsr_rnd, width: 3
  wire :fpu_rnd_next, width: 2
  wire :gsr_align, width: 3
  wire :gsr_align_d1, width: 3
  wire :align_addr_data_w2, width: 3
  wire :wgsr_align_offset_w, width: 3
  wire :wgsr_rnd_w, width: 3
  wire :wgsr_align_offset_w2, width: 3
  wire :wgsr_rnd_w2, width: 3
  wire :wsr_data_m, width: 37
  wire :wsr_data_w, width: 37
  wire :visop_e2m_si
  wire :visop_m2w_si
  wire :visop_w2w2_si
  wire :visop_w22w3_si
  wire :sub_dff_din
  wire :sub_dff_si
  wire :invert_rs1_dff_si
  wire :invert_rs2_dff_si
  wire :log_pass_dff_din, width: 2
  wire :log_pass_dff_q, width: 2
  wire :log_pass_dff_si, width: 2
  wire :curr_gsr_mux_dout, width: 6
  wire :curr_gsr_mux_in0, width: 6
  wire :curr_gsr_mux_in1, width: 6
  wire :curr_gsr_mux_in2, width: 6
  wire :curr_gsr_mux_in3, width: 6
  wire :curr_gsr_mux_sel0
  wire :curr_gsr_mux_sel1
  wire :curr_gsr_mux_sel2
  wire :curr_gsr_mux_sel3
  wire :gsr_e_mux_dout, width: 6
  wire :gsr_e_mux_in0, width: 6
  wire :gsr_e_mux_in1, width: 6
  wire :gsr_e_mux_in2, width: 6
  wire :gsr_e_mux_in3, width: 6
  wire :gsr_e_mux_sel0
  wire :gsr_e_mux_sel1
  wire :gsr_e_mux_sel2
  wire :gsr_e_mux_sel3
  wire :gsr_e2m_din, width: 43
  wire :gsr_e2m_q, width: 43
  wire :gsr_e2m_si, width: 43
  wire :gsr_align_dff_q, width: 3
  wire :gsr_align_dff_si, width: 3
  wire :fpu_rnd_dff_q, width: 2
  wire :fpu_rnd_dff_si, width: 2
  wire :gsr_addr_d2e_si
  wire :wgsr_e2m_si
  wire :wgsr_m2w_si
  wire :wgsr_w2w2_si
  wire :t0_rnd_mux_dout, width: 3
  wire :t0_align_mux_dout, width: 3
  wire :t1_rnd_mux_dout, width: 3
  wire :t1_align_mux_dout, width: 3
  wire :t2_rnd_mux_dout, width: 3
  wire :t2_align_mux_dout, width: 3
  wire :t3_rnd_mux_dout, width: 3
  wire :t3_align_mux_dout, width: 3
  wire :t0_gsr_dff_din, width: 6
  wire :t0_gsr_dff_q, width: 6
  wire :t0_gsr_dff_si, width: 6
  wire :t1_gsr_dff_din, width: 6
  wire :t1_gsr_dff_q, width: 6
  wire :t1_gsr_dff_si, width: 6
  wire :t2_gsr_dff_din, width: 6
  wire :t2_gsr_dff_q, width: 6
  wire :t2_gsr_dff_si, width: 6
  wire :t3_gsr_dff_din, width: 6
  wire :t3_gsr_dff_q, width: 6
  wire :t3_gsr_dff_si, width: 6
  wire :siam_rnd_dff_si, width: 3
  wire :align_offset_dff1_q, width: 3
  wire :align_offset_dff1_si, width: 3
  wire :align_offset_dff2_q, width: 3
  wire :align_offset_dff2_si, width: 3
  wire :rnd_dff1_q, width: 3
  wire :rnd_dff1_si, width: 3
  wire :rnd_dff2_q, width: 3
  wire :rnd_dff2_si, width: 3
  wire :wsr_data_m2w_q, width: 37
  wire :wsr_data_m2w_si, width: 37
  wire :wsr_data_w2w2_q, width: 37
  wire :wsr_data_w2w2_si, width: 37
  wire :thr_w2_0_0
  wire :thr_w2_1_1
  wire :thr_w2_2_2
  wire :thr_w2_3_3
  wire :ctl_dp_thr_e_0_0
  wire :ctl_dp_thr_e_1_1
  wire :ctl_dp_thr_e_2_2
  wire :ctl_dp_thr_e_3_3
  wire :thr_fp_0_0
  wire :thr_fp_1_1
  wire :thr_fp_2_2
  wire :thr_fp_3_3

  instance :visop_e2m, DffS0, SIZE: 1
  port :issue_visop_e => [:visop_e2m, :din]
  port :clk => [:visop_e2m, :clk]
  port [:visop_e2m, :q] => :visop_m
  port :se => [:visop_e2m, :se]
  port :visop_e2m_si => [:visop_e2m, :si]

  instance :visop_m2w, DffS0, SIZE: 1
  port :visop_m => [:visop_m2w, :din]
  port :clk => [:visop_m2w, :clk]
  port [:visop_m2w, :q] => :visop_w
  port :se => [:visop_m2w, :se]
  port :visop_m2w_si => [:visop_m2w, :si]

  instance :visop_w2w2, DffS0, SIZE: 1
  port :visop_w_vld => [:visop_w2w2, :din]
  port :clk => [:visop_w2w2, :clk]
  port [:visop_w2w2, :q] => :visop_w2
  port :se => [:visop_w2w2, :se]
  port :visop_w2w2_si => [:visop_w2w2, :si]

  instance :visop_w22w3, DffS0, SIZE: 1
  port :visop_w2_vld => [:visop_w22w3, :din]
  port :clk => [:visop_w22w3, :clk]
  port [:visop_w22w3, :q] => :visop_w3
  port :se => [:visop_w22w3, :se]
  port :visop_w22w3_si => [:visop_w22w3, :si]

  instance :sub_dff, DffS0, SIZE: 1
  port :sub_dff_din => [:sub_dff, :din]
  port :clk => [:sub_dff, :clk]
  port [:sub_dff, :q] => :ctl_vis_subtract
  port :se => [:sub_dff, :se]
  port :sub_dff_si => [:sub_dff, :si]

  instance :invert_rs1_dff, DffS0, SIZE: 1
  port :invert_rs1_next => [:invert_rs1_dff, :din]
  port :clk => [:invert_rs1_dff, :clk]
  port [:invert_rs1_dff, :q] => :ctl_vis_log_invert_rs1
  port :se => [:invert_rs1_dff, :se]
  port :invert_rs1_dff_si => [:invert_rs1_dff, :si]

  instance :invert_rs2_dff, DffS0, SIZE: 1
  port :invert_rs2_next => [:invert_rs2_dff, :din]
  port :clk => [:invert_rs2_dff, :clk]
  port [:invert_rs2_dff, :q] => :ctl_vis_log_invert_rs2
  port :se => [:invert_rs2_dff, :se]
  port :invert_rs2_dff_si => [:invert_rs2_dff, :si]

  instance :log_pass_dff, DffS76, SIZE: 2
  port :log_pass_dff_din => [:log_pass_dff, :din]
  port :clk => [:log_pass_dff, :clk]
  port [:log_pass_dff, :q] => :log_pass_dff_q
  port :se => [:log_pass_dff, :se]
  port :log_pass_dff_si => [:log_pass_dff, :si]

  instance :curr_gsr_mux, Mux4ds450, SIZE: 6
  port [:curr_gsr_mux, :dout] => :curr_gsr_mux_dout
  port :curr_gsr_mux_in0 => [:curr_gsr_mux, :in0]
  port :curr_gsr_mux_in1 => [:curr_gsr_mux, :in1]
  port :curr_gsr_mux_in2 => [:curr_gsr_mux, :in2]
  port :curr_gsr_mux_in3 => [:curr_gsr_mux, :in3]
  port :curr_gsr_mux_sel0 => [:curr_gsr_mux, :sel0]
  port :curr_gsr_mux_sel1 => [:curr_gsr_mux, :sel1]
  port :curr_gsr_mux_sel2 => [:curr_gsr_mux, :sel2]
  port :curr_gsr_mux_sel3 => [:curr_gsr_mux, :sel3]

  instance :gsr_e_mux, Mux4ds450, SIZE: 6
  port [:gsr_e_mux, :dout] => :gsr_e_mux_dout
  port :gsr_e_mux_in0 => [:gsr_e_mux, :in0]
  port :gsr_e_mux_in1 => [:gsr_e_mux, :in1]
  port :gsr_e_mux_in2 => [:gsr_e_mux, :in2]
  port :gsr_e_mux_in3 => [:gsr_e_mux, :in3]
  port :gsr_e_mux_sel0 => [:gsr_e_mux, :sel0]
  port :gsr_e_mux_sel1 => [:gsr_e_mux, :sel1]
  port :gsr_e_mux_sel2 => [:gsr_e_mux, :sel2]
  port :gsr_e_mux_sel3 => [:gsr_e_mux, :sel3]

  instance :gsr_e2m, DffS451, SIZE: 43
  port :gsr_e2m_din => [:gsr_e2m, :din]
  port :clk => [:gsr_e2m, :clk]
  port [:gsr_e2m, :q] => :gsr_e2m_q
  port :se => [:gsr_e2m, :se]
  port :gsr_e2m_si => [:gsr_e2m, :si]

  instance :gsr_align_dff, DffS67, SIZE: 3
  port :gsr_align => [:gsr_align_dff, :din]
  port :clk => [:gsr_align_dff, :clk]
  port [:gsr_align_dff, :q] => :gsr_align_dff_q
  port :se => [:gsr_align_dff, :se]
  port :gsr_align_dff_si => [:gsr_align_dff, :si]

  instance :fpu_rnd_dff, DffS76, SIZE: 2
  port :fpu_rnd_next => [:fpu_rnd_dff, :din]
  port :clk => [:fpu_rnd_dff, :clk]
  port [:fpu_rnd_dff, :q] => :fpu_rnd_dff_q
  port :se => [:fpu_rnd_dff, :se]
  port :fpu_rnd_dff_si => [:fpu_rnd_dff, :si]

  instance :gsr_addr_d2e, DffS0, SIZE: 1
  port :gsr_addr_d => [:gsr_addr_d2e, :din]
  port :clk => [:gsr_addr_d2e, :clk]
  port [:gsr_addr_d2e, :q] => :gsr_addr_e
  port :se => [:gsr_addr_d2e, :se]
  port :gsr_addr_d2e_si => [:gsr_addr_d2e, :si]

  instance :wgsr_e2m, DffS0, SIZE: 1
  port :wgsr_e => [:wgsr_e2m, :din]
  port :clk => [:wgsr_e2m, :clk]
  port [:wgsr_e2m, :q] => :wgsr_m
  port :se => [:wgsr_e2m, :se]
  port :wgsr_e2m_si => [:wgsr_e2m, :si]

  instance :wgsr_m2w, DffS0, SIZE: 1
  port :wgsr_vld_m => [:wgsr_m2w, :din]
  port :clk => [:wgsr_m2w, :clk]
  port [:wgsr_m2w, :q] => :wgsr_w
  port :se => [:wgsr_m2w, :se]
  port :wgsr_m2w_si => [:wgsr_m2w, :si]

  instance :wgsr_w2w2, DffS0, SIZE: 1
  port :wgsr_vld_w => [:wgsr_w2w2, :din]
  port :clk => [:wgsr_w2w2, :clk]
  port [:wgsr_w2w2, :q] => :wgsr_w2
  port :se => [:wgsr_w2w2, :se]
  port :wgsr_w2w2_si => [:wgsr_w2w2, :si]

  instance :t0_rnd_mux, Mux3ds93, SIZE: 3
  port [:t0_rnd_mux, :dout] => :t0_rnd_mux_dout
  port :t0_gsr_rnd => [:t0_rnd_mux, :in0]
  port :wgsr_rnd_w2 => [:t0_rnd_mux, :in1]
  port :siam_rnd => [:t0_rnd_mux, :in2]
  port :t0_rnd_wen_l => [:t0_rnd_mux, :sel0]
  port :t0_gsr_wsr_w2 => [:t0_rnd_mux, :sel1]
  port :t0_siam_w2 => [:t0_rnd_mux, :sel2]

  instance :t0_align_mux, Mux3ds93, SIZE: 3
  port [:t0_align_mux, :dout] => :t0_align_mux_dout
  port :t0_gsr_align => [:t0_align_mux, :in0]
  port :wgsr_align_offset_w2 => [:t0_align_mux, :in1]
  port :align_addr_data_w2 => [:t0_align_mux, :in2]
  port :t0_align_wen_l => [:t0_align_mux, :sel0]
  port :t0_gsr_wsr_w2 => [:t0_align_mux, :sel1]
  port :t0_alignaddr_w2 => [:t0_align_mux, :sel2]

  instance :t1_rnd_mux, Mux3ds93, SIZE: 3
  port [:t1_rnd_mux, :dout] => :t1_rnd_mux_dout
  port :t1_gsr_rnd => [:t1_rnd_mux, :in0]
  port :wgsr_rnd_w2 => [:t1_rnd_mux, :in1]
  port :siam_rnd => [:t1_rnd_mux, :in2]
  port :t1_rnd_wen_l => [:t1_rnd_mux, :sel0]
  port :t1_gsr_wsr_w2 => [:t1_rnd_mux, :sel1]
  port :t1_siam_w2 => [:t1_rnd_mux, :sel2]

  instance :t1_align_mux, Mux3ds93, SIZE: 3
  port [:t1_align_mux, :dout] => :t1_align_mux_dout
  port :t1_gsr_align => [:t1_align_mux, :in0]
  port :wgsr_align_offset_w2 => [:t1_align_mux, :in1]
  port :align_addr_data_w2 => [:t1_align_mux, :in2]
  port :t1_align_wen_l => [:t1_align_mux, :sel0]
  port :t1_gsr_wsr_w2 => [:t1_align_mux, :sel1]
  port :t1_alignaddr_w2 => [:t1_align_mux, :sel2]

  instance :t2_rnd_mux, Mux3ds93, SIZE: 3
  port [:t2_rnd_mux, :dout] => :t2_rnd_mux_dout
  port :t2_gsr_rnd => [:t2_rnd_mux, :in0]
  port :wgsr_rnd_w2 => [:t2_rnd_mux, :in1]
  port :siam_rnd => [:t2_rnd_mux, :in2]
  port :t2_rnd_wen_l => [:t2_rnd_mux, :sel0]
  port :t2_gsr_wsr_w2 => [:t2_rnd_mux, :sel1]
  port :t2_siam_w2 => [:t2_rnd_mux, :sel2]

  instance :t2_align_mux, Mux3ds93, SIZE: 3
  port [:t2_align_mux, :dout] => :t2_align_mux_dout
  port :t2_gsr_align => [:t2_align_mux, :in0]
  port :wgsr_align_offset_w2 => [:t2_align_mux, :in1]
  port :align_addr_data_w2 => [:t2_align_mux, :in2]
  port :t2_align_wen_l => [:t2_align_mux, :sel0]
  port :t2_gsr_wsr_w2 => [:t2_align_mux, :sel1]
  port :t2_alignaddr_w2 => [:t2_align_mux, :sel2]

  instance :t3_rnd_mux, Mux3ds93, SIZE: 3
  port [:t3_rnd_mux, :dout] => :t3_rnd_mux_dout
  port :t3_gsr_rnd => [:t3_rnd_mux, :in0]
  port :wgsr_rnd_w2 => [:t3_rnd_mux, :in1]
  port :siam_rnd => [:t3_rnd_mux, :in2]
  port :t3_rnd_wen_l => [:t3_rnd_mux, :sel0]
  port :t3_gsr_wsr_w2 => [:t3_rnd_mux, :sel1]
  port :t3_siam_w2 => [:t3_rnd_mux, :sel2]

  instance :t3_align_mux, Mux3ds93, SIZE: 3
  port [:t3_align_mux, :dout] => :t3_align_mux_dout
  port :t3_gsr_align => [:t3_align_mux, :in0]
  port :wgsr_align_offset_w2 => [:t3_align_mux, :in1]
  port :align_addr_data_w2 => [:t3_align_mux, :in2]
  port :t3_align_wen_l => [:t3_align_mux, :sel0]
  port :t3_gsr_wsr_w2 => [:t3_align_mux, :sel1]
  port :t3_alignaddr_w2 => [:t3_align_mux, :sel2]

  instance :t0_gsr_dff, DffrS452, SIZE: 6
  port :t0_gsr_dff_din => [:t0_gsr_dff, :din]
  port :clk => [:t0_gsr_dff, :clk]
  port :reset => [:t0_gsr_dff, :rst]
  port [:t0_gsr_dff, :q] => :t0_gsr_dff_q
  port :se => [:t0_gsr_dff, :se]
  port :t0_gsr_dff_si => [:t0_gsr_dff, :si]

  instance :t1_gsr_dff, DffrS452, SIZE: 6
  port :t1_gsr_dff_din => [:t1_gsr_dff, :din]
  port :clk => [:t1_gsr_dff, :clk]
  port :reset => [:t1_gsr_dff, :rst]
  port [:t1_gsr_dff, :q] => :t1_gsr_dff_q
  port :se => [:t1_gsr_dff, :se]
  port :t1_gsr_dff_si => [:t1_gsr_dff, :si]

  instance :t2_gsr_dff, DffrS452, SIZE: 6
  port :t2_gsr_dff_din => [:t2_gsr_dff, :din]
  port :clk => [:t2_gsr_dff, :clk]
  port :reset => [:t2_gsr_dff, :rst]
  port [:t2_gsr_dff, :q] => :t2_gsr_dff_q
  port :se => [:t2_gsr_dff, :se]
  port :t2_gsr_dff_si => [:t2_gsr_dff, :si]

  instance :t3_gsr_dff, DffrS452, SIZE: 6
  port :t3_gsr_dff_din => [:t3_gsr_dff, :din]
  port :clk => [:t3_gsr_dff, :clk]
  port :reset => [:t3_gsr_dff, :rst]
  port [:t3_gsr_dff, :q] => :t3_gsr_dff_q
  port :se => [:t3_gsr_dff, :se]
  port :t3_gsr_dff_si => [:t3_gsr_dff, :si]

  instance :siam_rnd_dff, DffreS153, SIZE: 3
  port :ifu_ffu_rnd_e => [:siam_rnd_dff, :din]
  port :reset => [:siam_rnd_dff, :rst]
  port :visop_e => [:siam_rnd_dff, :en]
  port :clk => [:siam_rnd_dff, :clk]
  port [:siam_rnd_dff, :q] => :siam_rnd
  port :se => [:siam_rnd_dff, :se]
  port :siam_rnd_dff_si => [:siam_rnd_dff, :si]

  instance :align_offset_dff1, DffS67, SIZE: 3
  port :exu_ffu_gsr_align_m => [:align_offset_dff1, :din]
  port :clk => [:align_offset_dff1, :clk]
  port [:align_offset_dff1, :q] => :align_offset_dff1_q
  port :se => [:align_offset_dff1, :se]
  port :align_offset_dff1_si => [:align_offset_dff1, :si]

  instance :align_offset_dff2, DffS67, SIZE: 3
  port :wgsr_align_offset_w => [:align_offset_dff2, :din]
  port :clk => [:align_offset_dff2, :clk]
  port [:align_offset_dff2, :q] => :align_offset_dff2_q
  port :se => [:align_offset_dff2, :se]
  port :align_offset_dff2_si => [:align_offset_dff2, :si]

  instance :rnd_dff1, DffS67, SIZE: 3
  port :exu_ffu_gsr_rnd_m => [:rnd_dff1, :din]
  port :clk => [:rnd_dff1, :clk]
  port [:rnd_dff1, :q] => :rnd_dff1_q
  port :se => [:rnd_dff1, :se]
  port :rnd_dff1_si => [:rnd_dff1, :si]

  instance :rnd_dff2, DffS67, SIZE: 3
  port :wgsr_rnd_w => [:rnd_dff2, :din]
  port :clk => [:rnd_dff2, :clk]
  port [:rnd_dff2, :q] => :rnd_dff2_q
  port :se => [:rnd_dff2, :se]
  port :rnd_dff2_si => [:rnd_dff2, :si]

  instance :wsr_data_m2w, DffS312, SIZE: 37
  port :wsr_data_m => [:wsr_data_m2w, :din]
  port :clk => [:wsr_data_m2w, :clk]
  port [:wsr_data_m2w, :q] => :wsr_data_m2w_q
  port :se => [:wsr_data_m2w, :se]
  port :wsr_data_m2w_si => [:wsr_data_m2w, :si]

  instance :wsr_data_w2w2, DffS312, SIZE: 37
  port :wsr_data_w => [:wsr_data_w2w2, :din]
  port :clk => [:wsr_data_w2w2, :clk]
  port [:wsr_data_w2w2, :q] => :wsr_data_w2w2_q
  port :se => [:wsr_data_w2w2, :se]
  port :wsr_data_w2w2_si => [:wsr_data_w2w2, :si]

  behavior do
    issue_visop_e <= (visop_e | (visop & rollback_c3))
    visop_w_vld <= (visop_w & (~kill_w))
    visop_w2_vld <= ((visop_w2 & (~flush_w2)) & (~rollback_rs2_w2))
    visop_w3_vld <= ((visop_w3 & (~ue_trap_w3)) & (~rollback_rs1_w3))
    vis_result <= visop_w3_vld
    vis_wen_next <= ((vis_result & (~siam)) & (~alignaddr))
    add <= ((((((~opf[8]) & (~opf[7])) & opf[6]) & (~opf[5])) & opf[4]) & (~opf[3]))
    _align_1 = ((((((((~opf[8]) & (~opf[7])) & opf[6]) & (~opf[5])) & (~opf[4])) & opf[3]) & (~opf[2])) & (~opf[1]))
    align <= (_align_1 & (~opf[0]))
    sun_logic <= ((((~opf[8]) & (~opf[7])) & opf[6]) & opf[5])
    _siam_2 = ((((((((~opf[8]) & opf[7]) & (~opf[6])) & (~opf[5])) & (~opf[4])) & (~opf[3])) & (~opf[2])) & (~opf[1]))
    siam <= (_siam_2 & opf[0])
    alignaddr <= ((((((((~opf[8]) & (~opf[7])) & (~opf[6])) & (~opf[5])) & opf[4]) & opf[3]) & (~opf[2])) & (~opf[0]))
    _illegal_vis_e_3 = (((visop_e & (~((((add | align) | sun_logic) | siam) | alignaddr))) | illegal_rs1_e) | illegal_rs2_e)
    illegal_vis_e <= (_illegal_vis_e_3 | illegal_siam_e)
    rs1_check_nonzero_e <= (visop_e & (siam | (sun_logic & (((opf_log_zero | opf_log_one) | opf_log_src2) | opf_log_not2))))
    rs2_check_nonzero_e <= ((visop_e & sun_logic) & (((opf_log_zero | opf_log_one) | opf_log_src1) | opf_log_not1))
    illegal_rs1_e <= ((frs1_e != lit(0, width: 5)) & rs1_check_nonzero_e)
    illegal_rs2_e <= ((frs2_e != lit(0, width: 5)) & rs2_check_nonzero_e)
    illegal_siam_e <= (((((frd_e != lit(0, width: 5)) | frs2_e[4]) | frs2_e[3]) & siam) & visop_e)
    vis_nofrf_e <= (visop_e & (((siam | alignaddr) | opf_log_zero) | opf_log_one))
    ctl_vis_cin <= opf[2]
    ctl_vis_add32 <= opf[1]
    opf_log_zero <= ((((~opf[4]) & (~opf[3])) & (~opf[2])) & (~opf[1]))
    opf_log_nor <= ((((~opf[4]) & (~opf[3])) & (~opf[2])) & opf[1])
    opf_log_andnot2 <= ((((~opf[4]) & (~opf[3])) & opf[2]) & (~opf[1]))
    opf_log_not2 <= ((((~opf[4]) & (~opf[3])) & opf[2]) & opf[1])
    opf_log_andnot1 <= ((((~opf[4]) & opf[3]) & (~opf[2])) & (~opf[1]))
    opf_log_not1 <= ((((~opf[4]) & opf[3]) & (~opf[2])) & opf[1])
    opf_log_xor <= ((((~opf[4]) & opf[3]) & opf[2]) & (~opf[1]))
    opf_log_nand <= ((((~opf[4]) & opf[3]) & opf[2]) & opf[1])
    opf_log_and <= (((opf[4] & (~opf[3])) & (~opf[2])) & (~opf[1]))
    opf_log_xnor <= (((opf[4] & (~opf[3])) & (~opf[2])) & opf[1])
    opf_log_src1 <= (((opf[4] & (~opf[3])) & opf[2]) & (~opf[1]))
    opf_log_ornot2 <= (((opf[4] & (~opf[3])) & opf[2]) & opf[1])
    opf_log_src2 <= (((opf[4] & opf[3]) & (~opf[2])) & (~opf[1]))
    opf_log_ornot1 <= (((opf[4] & opf[3]) & (~opf[2])) & opf[1])
    opf_log_or <= (((opf[4] & opf[3]) & opf[2]) & (~opf[1]))
    opf_log_one <= (((opf[4] & opf[3]) & opf[2]) & opf[1])
    ctl_vis_log_sel_nand <= (((opf_log_or | opf_log_nand) | opf_log_ornot1) | opf_log_ornot2)
    ctl_vis_log_sel_xor <= (opf_log_xor | opf_log_xnor)
    ctl_vis_log_sel_nor <= (((opf_log_and | opf_log_nor) | opf_log_andnot1) | opf_log_andnot2)
    ctl_vis_log_sel_pass <= (((((opf_log_zero | opf_log_one) | opf_log_src1) | opf_log_src2) | opf_log_not1) | opf_log_not2)
    invert_rs1_next <= ((((opf_log_not1 | opf_log_or) | opf_log_and) | opf_log_ornot2) | opf_log_andnot2)
    invert_rs2_next <= (((((opf_log_not2 | opf_log_or) | opf_log_and) | opf_log_ornot1) | opf_log_andnot1) | opf_log_xnor)
    log_pass_rs1_next <= (opf_log_src1 | opf_log_not1)
    log_pass_rs2_next <= (opf_log_src2 | opf_log_not2)
    ctl_vis_log_pass_rs1 <= log_pass_rs1
    ctl_vis_log_pass_rs2 <= (log_pass_rs2 & (~log_pass_rs1))
    ctl_vis_log_constant <= opf_log_one
    ctl_vis_log_pass_const <= (~(ctl_vis_log_pass_rs1 | ctl_vis_log_pass_rs2))
    ctl_vis_align0 <= ((~gsr_align_d1[2]) & (~gsr_align_d1[1]))
    ctl_vis_align2 <= ((~gsr_align_d1[2]) & gsr_align_d1[1])
    ctl_vis_align4 <= (gsr_align_d1[2] & (~gsr_align_d1[1]))
    ctl_vis_align6 <= (gsr_align_d1[2] & gsr_align_d1[1])
    ctl_vis_align_odd <= gsr_align_d1[0]
    ctl_vis_sel_add <= add
    ctl_vis_sel_align <= align
    ctl_vis_sel_log <= (~(add | align))
    fpu_rnd_next <= mux(gsr_rnd[2], gsr_rnd[1..0], dp_ctl_fsr_rnd)
    align_addr_data_w2 <= mux(opf[1], ((~wgsr_align_offset_w2) + lit(1, width: 3)).resize(3), wgsr_align_offset_w2)
    gsr_addr_d <= (ifu_tlu_sraddr_d == lit(19, width: 7))
    wgsr_e <= (exu_ffu_wsr_inst_e & gsr_addr_e)
    wgsr_vld_m <= (wgsr_m & (~(thr_match_mw2 & flush_w2)))
    wgsr_vld_w <= ((wgsr_w & ifu_tlu_inst_vld_w) & (~(thr_match_ww2 & flush_w2)))
    wgsr_vld_w2 <= (wgsr_w2 & (~flush_w2))
    t0_siam_w2 <= ((thr_fp_0_0 & siam) & visop_w2_vld)
    t0_gsr_wsr_w2 <= (thr_w2_0_0 & wgsr_vld_w2)
    t0_alignaddr_w2 <= ((thr_fp_0_0 & alignaddr) & visop_w2_vld)
    t0_rnd_wen_l <= (~(t0_gsr_wsr_w2 | t0_siam_w2))
    t0_align_wen_l <= (~(t0_gsr_wsr_w2 | t0_alignaddr_w2))
    t1_siam_w2 <= ((thr_fp_1_1 & siam) & visop_w2_vld)
    t1_gsr_wsr_w2 <= (thr_w2_1_1 & wgsr_vld_w2)
    t1_alignaddr_w2 <= ((thr_fp_1_1 & alignaddr) & visop_w2_vld)
    t1_rnd_wen_l <= (~(t1_gsr_wsr_w2 | t1_siam_w2))
    t1_align_wen_l <= (~(t1_gsr_wsr_w2 | t1_alignaddr_w2))
    t2_siam_w2 <= ((thr_fp_2_2 & siam) & visop_w2_vld)
    t2_gsr_wsr_w2 <= (thr_w2_2_2 & wgsr_vld_w2)
    t2_alignaddr_w2 <= ((thr_fp_2_2 & alignaddr) & visop_w2_vld)
    t2_rnd_wen_l <= (~(t2_gsr_wsr_w2 | t2_siam_w2))
    t2_align_wen_l <= (~(t2_gsr_wsr_w2 | t2_alignaddr_w2))
    t3_siam_w2 <= ((thr_fp_3_3 & siam) & visop_w2_vld)
    t3_gsr_wsr_w2 <= (thr_w2_3_3 & wgsr_vld_w2)
    t3_alignaddr_w2 <= ((thr_fp_3_3 & alignaddr) & visop_w2_vld)
    t3_rnd_wen_l <= (~(t3_gsr_wsr_w2 | t3_siam_w2))
    t3_align_wen_l <= (~(t3_gsr_wsr_w2 | t3_alignaddr_w2))
    ctl_dp_gsr_wsr_w2 <= cat(t3_gsr_wsr_w2, t2_gsr_wsr_w2, t1_gsr_wsr_w2, t0_gsr_wsr_w2)
    wsr_data_m <= cat(exu_ffu_gsr_mask_m, exu_ffu_gsr_scale_m)
    visop_e2m_si <= lit(0, width: 1)
    visop_m2w_si <= lit(0, width: 1)
    visop_w2w2_si <= lit(0, width: 1)
    visop_w22w3_si <= lit(0, width: 1)
    sub_dff_din <= opf[2]
    sub_dff_si <= lit(0, width: 1)
    invert_rs1_dff_si <= lit(0, width: 1)
    invert_rs2_dff_si <= lit(0, width: 1)
    log_pass_dff_din <= cat(log_pass_rs1_next, log_pass_rs2_next)
    log_pass_rs2 <= log_pass_dff_q[0]
    log_pass_rs1 <= log_pass_dff_q[1]
    log_pass_dff_si <= lit(0, width: 2)
    gsr_align <= curr_gsr_mux_dout[2..0]
    gsr_rnd <= curr_gsr_mux_dout[5..3]
    curr_gsr_mux_in0 <= cat(t0_gsr_rnd, t0_gsr_align)
    curr_gsr_mux_in1 <= cat(t1_gsr_rnd, t1_gsr_align)
    curr_gsr_mux_in2 <= cat(t2_gsr_rnd, t2_gsr_align)
    curr_gsr_mux_in3 <= cat(t3_gsr_rnd, t3_gsr_align)
    curr_gsr_mux_sel0 <= thr_fp_0_0
    curr_gsr_mux_sel1 <= thr_fp_1_1
    curr_gsr_mux_sel2 <= thr_fp_2_2
    curr_gsr_mux_sel3 <= thr_fp_3_3
    gsr_align_e <= gsr_e_mux_dout[2..0]
    gsr_rnd_e <= gsr_e_mux_dout[5..3]
    gsr_e_mux_in0 <= cat(t0_gsr_rnd, t0_gsr_align)
    gsr_e_mux_in1 <= cat(t1_gsr_rnd, t1_gsr_align)
    gsr_e_mux_in2 <= cat(t2_gsr_rnd, t2_gsr_align)
    gsr_e_mux_in3 <= cat(t3_gsr_rnd, t3_gsr_align)
    gsr_e_mux_sel0 <= ctl_dp_thr_e_0_0
    gsr_e_mux_sel1 <= ctl_dp_thr_e_1_1
    gsr_e_mux_sel2 <= ctl_dp_thr_e_2_2
    gsr_e_mux_sel3 <= ctl_dp_thr_e_3_3
    gsr_e2m_din <= cat(dp_ctl_gsr_mask_e, gsr_rnd_e, dp_ctl_gsr_scale_e, gsr_align_e)
    ffu_exu_rsr_data_lo_m <= gsr_e2m_q[7..0]
    ffu_exu_rsr_data_mid_m <= gsr_e2m_q[10..8]
    ffu_exu_rsr_data_hi_m <= gsr_e2m_q[42..11]
    gsr_e2m_si <= lit(0, width: 43)
    gsr_align_d1 <= gsr_align_dff_q
    gsr_align_dff_si <= lit(0, width: 3)
    fpu_rnd <= fpu_rnd_dff_q
    fpu_rnd_dff_si <= lit(0, width: 2)
    gsr_addr_d2e_si <= lit(0, width: 1)
    wgsr_e2m_si <= lit(0, width: 1)
    wgsr_m2w_si <= lit(0, width: 1)
    wgsr_w2w2_si <= lit(0, width: 1)
    t0_gsr_rnd_next <= t0_rnd_mux_dout
    t0_gsr_align_next <= t0_align_mux_dout
    t1_gsr_rnd_next <= t1_rnd_mux_dout
    t1_gsr_align_next <= t1_align_mux_dout
    t2_gsr_rnd_next <= t2_rnd_mux_dout
    t2_gsr_align_next <= t2_align_mux_dout
    t3_gsr_rnd_next <= t3_rnd_mux_dout
    t3_gsr_align_next <= t3_align_mux_dout
    t0_gsr_dff_din <= cat(t0_gsr_rnd_next, t0_gsr_align_next)
    t0_gsr_align <= t0_gsr_dff_q[2..0]
    t0_gsr_rnd <= t0_gsr_dff_q[5..3]
    t0_gsr_dff_si <= lit(0, width: 6)
    t1_gsr_dff_din <= cat(t1_gsr_rnd_next, t1_gsr_align_next)
    t1_gsr_align <= t1_gsr_dff_q[2..0]
    t1_gsr_rnd <= t1_gsr_dff_q[5..3]
    t1_gsr_dff_si <= lit(0, width: 6)
    t2_gsr_dff_din <= cat(t2_gsr_rnd_next, t2_gsr_align_next)
    t2_gsr_align <= t2_gsr_dff_q[2..0]
    t2_gsr_rnd <= t2_gsr_dff_q[5..3]
    t2_gsr_dff_si <= lit(0, width: 6)
    t3_gsr_dff_din <= cat(t3_gsr_rnd_next, t3_gsr_align_next)
    t3_gsr_align <= t3_gsr_dff_q[2..0]
    t3_gsr_rnd <= t3_gsr_dff_q[5..3]
    t3_gsr_dff_si <= lit(0, width: 6)
    siam_rnd_dff_si <= lit(0, width: 3)
    wgsr_align_offset_w <= align_offset_dff1_q
    align_offset_dff1_si <= lit(0, width: 3)
    wgsr_align_offset_w2 <= align_offset_dff2_q
    align_offset_dff2_si <= lit(0, width: 3)
    wgsr_rnd_w <= rnd_dff1_q
    rnd_dff1_si <= lit(0, width: 3)
    wgsr_rnd_w2 <= rnd_dff2_q
    rnd_dff2_si <= lit(0, width: 3)
    wsr_data_w <= wsr_data_m2w_q
    wsr_data_m2w_si <= lit(0, width: 37)
    ctl_dp_wsr_data_w2 <= wsr_data_w2w2_q
    wsr_data_w2w2_si <= lit(0, width: 37)
    thr_w2_0_0 <= (tid_w2 == lit(0, width: 2))
    thr_w2_1_1 <= (tid_w2 == lit(1, width: 2))
    thr_w2_2_2 <= (tid_w2 == lit(2, width: 2))
    thr_w2_3_3 <= (tid_w2 == lit(3, width: 2))
    thr_w2 <= cat(thr_w2_3_3, thr_w2_2_2, thr_w2_1_1, thr_w2_0_0)
    ctl_dp_thr_e_0_0 <= (tid_e == lit(0, width: 2))
    ctl_dp_thr_e_1_1 <= (tid_e == lit(1, width: 2))
    ctl_dp_thr_e_2_2 <= (tid_e == lit(2, width: 2))
    ctl_dp_thr_e_3_3 <= (tid_e == lit(3, width: 2))
    ctl_dp_thr_e <= cat(ctl_dp_thr_e_3_3, ctl_dp_thr_e_2_2, ctl_dp_thr_e_1_1, ctl_dp_thr_e_0_0)
    thr_fp_0_0 <= (tid == lit(0, width: 2))
    thr_fp_1_1 <= (tid == lit(1, width: 2))
    thr_fp_2_2 <= (tid == lit(2, width: 2))
    thr_fp_3_3 <= (tid == lit(3, width: 2))
    thr_fp <= cat(thr_fp_3_3, thr_fp_2_2, thr_fp_1_1, thr_fp_0_0)
  end
end
