# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ffu_dp.v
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

# design/sys/iop/sparc/ffu/rtl/sparc_ffu_dp.v:31 (fixed configuration)
class SparcFfuDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ffu_dp"
  end

  output :so
  output :dp_frf_data, width: 64
  output :ffu_lsu_data, width: 64
  output :dp_vis_rs1_data, width: 64
  output :dp_vis_rs2_data, width: 64
  output :dp_ctl_rs2_sign, width: 2
  output :dp_ctl_fsr_fcc, width: 8
  output :dp_ctl_fsr_rnd, width: 2
  output :dp_ctl_fsr_tem, width: 5
  output :dp_ctl_fsr_aexc, width: 5
  output :dp_ctl_fsr_cexc, width: 5
  output :dp_ctl_ld_fcc, width: 8
  output :dp_ctl_gsr_mask_e, width: 32
  output :dp_ctl_gsr_scale_e, width: 5
  output :dp_ctl_synd_out_low, width: 7
  output :dp_ctl_synd_out_high, width: 7
  input :rclk
  input :se
  input :si
  input :ctl_dp_rst_l
  input :frf_dp_data, width: 78
  input :cpx_fpu_data, width: 64
  input :lsu_ffu_ld_data, width: 64
  input :vis_dp_rd_data, width: 64
  input :ctl_dp_wsr_data_w2, width: 37
  input :ctl_dp_sign, width: 2
  input :ctl_dp_exc_w2, width: 10
  input :ctl_dp_fcc_w2, width: 8
  input :ctl_dp_ftt_w2, width: 3
  input :ctl_dp_noshift64_frf
  input :ctl_dp_shift_frf_right
  input :ctl_dp_shift_frf_left
  input :ctl_dp_zero_low32_frf
  input :ctl_dp_output_sel_rs1
  input :ctl_dp_output_sel_rs2
  input :ctl_dp_output_sel_frf
  input :ctl_dp_output_sel_fsr
  input :ctl_dp_noflip_lsu
  input :ctl_dp_flip_lsu
  input :ctl_dp_noflip_fpu
  input :ctl_dp_flip_fpu
  input :ctl_dp_rs2_frf_read
  input :ctl_dp_rs2_sel_vis
  input :ctl_dp_rs2_sel_fpu_lsu
  input :ctl_dp_rs2_keep_data
  input :ctl_dp_rd_ecc
  input :ctl_dp_fp_thr, width: 4
  input :ctl_dp_fsr_sel_old, width: 4
  input :ctl_dp_fsr_sel_ld, width: 4
  input :ctl_dp_fsr_sel_fpu, width: 4
  input :ctl_dp_gsr_wsr_w2, width: 4
  input :ctl_dp_thr_e, width: 4
  input :ctl_dp_new_rs1
  input :ctl_dp_ecc_sel_frf

  wire :clk
  wire :reset
  wire :fpu_ffu_data, width: 64
  wire :lsu_ffu_ld_data_d1, width: 64
  wire :rs2_rd_data, width: 64
  wire :rs2_rd_data_next, width: 64
  wire :write_data, width: 64
  wire :rs2_data_changed, width: 64
  wire :local_rd_data, width: 64
  wire :rs1_data, width: 64
  wire :rs1_data_next, width: 64
  wire :shifted_frf_data, width: 64
  wire :new_frf_data, width: 64
  wire :lsu_fpu_data, width: 64
  wire :frf_data_in, width: 64
  wire :synd_in_low, width: 7
  wire :synd_in_h, width: 7
  wire :corr_data_next, width: 64
  wire :corr_data, width: 64
  wire :ecc_data_in, width: 64
  wire :current_fsr, width: 28
  wire :t0_fsr, width: 28
  wire :t1_fsr, width: 28
  wire :t2_fsr, width: 28
  wire :t3_fsr, width: 28
  wire :t0_fsr_nxt, width: 28
  wire :t1_fsr_nxt, width: 28
  wire :t2_fsr_nxt, width: 28
  wire :t3_fsr_nxt, width: 28
  wire :t0_ldfsr_data, width: 28
  wire :t0_fpufsr_data, width: 28
  wire :t1_ldfsr_data, width: 28
  wire :t1_fpufsr_data, width: 28
  wire :t2_ldfsr_data, width: 28
  wire :t2_fpufsr_data, width: 28
  wire :t3_ldfsr_data, width: 28
  wire :t3_fpufsr_data, width: 28
  wire :gsr_e, width: 37
  wire :t0_gsr, width: 37
  wire :t0_gsr_nxt, width: 37
  wire :t1_gsr, width: 37
  wire :t1_gsr_nxt, width: 37
  wire :t2_gsr, width: 37
  wire :t2_gsr_nxt, width: 37
  wire :t3_gsr, width: 37
  wire :t3_gsr_nxt, width: 37
  wire :cpx_reg_q, width: 64
  wire :cpx_reg_si, width: 64
  wire :lsu_data_dff_q, width: 64
  wire :lsu_data_dff_si, width: 64
  wire :frf_input_mux_dout, width: 64
  wire :frf_input_mux_in1, width: 64
  wire :frf_input_mux_in2, width: 64
  wire :lsu_fpu_input_mux_dout, width: 64
  wire :lsu_fpu_input_mux_in1, width: 64
  wire :lsu_fpu_input_mux_in3, width: 64
  wire :frf_out_buf_dout, width: 64
  wire :output_mux_dout, width: 64
  wire :output_mux_in3, width: 64
  wire :local_rd_mux_dout, width: 64
  wire :rs2_rd_mux_dout, width: 64
  wire :rs2_rd_dff_q, width: 64
  wire :rs2_rd_dff_si, width: 64
  wire :write_data_dff_q, width: 64
  wire :write_data_dff_si, width: 64
  wire :rs1_mux_dout, width: 64
  wire :rs1_dff_q, width: 64
  wire :rs1_dff_si, width: 64
  wire :fsr0_mux_dout, width: 28
  wire :fsr0_mux_sel0
  wire :fsr0_mux_sel1
  wire :fsr0_mux_sel2
  wire :fsr1_mux_dout, width: 28
  wire :fsr1_mux_sel0
  wire :fsr1_mux_sel1
  wire :fsr1_mux_sel2
  wire :fsr2_mux_dout, width: 28
  wire :fsr2_mux_sel0
  wire :fsr2_mux_sel1
  wire :fsr2_mux_sel2
  wire :fsr3_mux_dout, width: 28
  wire :fsr3_mux_sel0
  wire :fsr3_mux_sel1
  wire :fsr3_mux_sel2
  wire :fsr0_reg_q, width: 28
  wire :fsr0_reg_si, width: 28
  wire :fsr1_reg_q, width: 28
  wire :fsr1_reg_si, width: 28
  wire :fsr2_reg_q, width: 28
  wire :fsr2_reg_si, width: 28
  wire :fsr3_reg_q, width: 28
  wire :fsr3_reg_si, width: 28
  wire :curr_fsr_mux_dout, width: 28
  wire :curr_fsr_mux_sel0
  wire :curr_fsr_mux_sel1
  wire :curr_fsr_mux_sel2
  wire :curr_fsr_mux_sel3
  wire :ecc_mux_dout, width: 64
  wire :ecc_mux_in1, width: 64
  wire :ecccor_low_dout, width: 32
  wire :ecccor_low_cflag, width: 6
  wire :ecccor_low_pflag
  wire :ecccor_low_din, width: 32
  wire :ecccor_high_dout, width: 32
  wire :ecccor_high_cflag, width: 6
  wire :ecccor_high_pflag
  wire :ecccor_high_din, width: 32
  wire :ecc_corr_data_q, width: 64
  wire :ecc_corr_data_si, width: 64
  wire :gsr0_reg_q, width: 37
  wire :gsr0_reg_si, width: 37
  wire :gsr1_reg_q, width: 37
  wire :gsr1_reg_si, width: 37
  wire :gsr2_reg_q, width: 37
  wire :gsr2_reg_si, width: 37
  wire :gsr3_reg_q, width: 37
  wire :gsr3_reg_si, width: 37
  wire :gsr0_mux_dout, width: 37
  wire :gsr0_mux_sel
  wire :gsr1_mux_dout, width: 37
  wire :gsr1_mux_sel
  wire :gsr2_mux_dout, width: 37
  wire :gsr2_mux_sel
  wire :gsr3_mux_dout, width: 37
  wire :gsr3_mux_sel
  wire :curr_gsr_mux_dout, width: 37
  wire :curr_gsr_mux_sel0
  wire :curr_gsr_mux_sel1
  wire :curr_gsr_mux_sel2
  wire :curr_gsr_mux_sel3
  wire :frf_data_in_31_0, width: 32
  wire :frf_data_in_63_32, width: 32
  wire :new_frf_data_31_0, width: 32
  wire :new_frf_data_63_32, width: 32

  instance :cpx_reg, DffS79, SIZE: 64
  port :cpx_fpu_data => [:cpx_reg, :din]
  port :clk => [:cpx_reg, :clk]
  port [:cpx_reg, :q] => :cpx_reg_q
  port :se => [:cpx_reg, :se]
  port :cpx_reg_si => [:cpx_reg, :si]

  instance :lsu_data_dff, DffS79, SIZE: 64
  port :lsu_ffu_ld_data => [:lsu_data_dff, :din]
  port :clk => [:lsu_data_dff, :clk]
  port [:lsu_data_dff, :q] => :lsu_data_dff_q
  port :se => [:lsu_data_dff, :se]
  port :lsu_data_dff_si => [:lsu_data_dff, :si]

  instance :frf_input_mux, Mux3ds161, SIZE: 64
  port [:frf_input_mux, :dout] => :frf_input_mux_dout
  port :frf_data_in => [:frf_input_mux, :in0]
  port :frf_input_mux_in1 => [:frf_input_mux, :in1]
  port :frf_input_mux_in2 => [:frf_input_mux, :in2]
  port :ctl_dp_noshift64_frf => [:frf_input_mux, :sel0]
  port :ctl_dp_shift_frf_right => [:frf_input_mux, :sel1]
  port :ctl_dp_shift_frf_left => [:frf_input_mux, :sel2]

  instance :lsu_fpu_input_mux, Mux4ds160, SIZE: 64
  port [:lsu_fpu_input_mux, :dout] => :lsu_fpu_input_mux_dout
  port :lsu_ffu_ld_data_d1 => [:lsu_fpu_input_mux, :in0]
  port :lsu_fpu_input_mux_in1 => [:lsu_fpu_input_mux, :in1]
  port :fpu_ffu_data => [:lsu_fpu_input_mux, :in2]
  port :lsu_fpu_input_mux_in3 => [:lsu_fpu_input_mux, :in3]
  port :ctl_dp_noflip_lsu => [:lsu_fpu_input_mux, :sel0]
  port :ctl_dp_flip_lsu => [:lsu_fpu_input_mux, :sel1]
  port :ctl_dp_noflip_fpu => [:lsu_fpu_input_mux, :sel2]
  port :ctl_dp_flip_fpu => [:lsu_fpu_input_mux, :sel3]

  instance :frf_out_buf, DpBuffer338, SIZE: 64
  port [:frf_out_buf, :dout] => :frf_out_buf_dout
  port :write_data => [:frf_out_buf, :_in]

  instance :output_mux, Mux4ds160, SIZE: 64
  port [:output_mux, :dout] => :output_mux_dout
  port :rs2_rd_data => [:output_mux, :in0]
  port :rs1_data => [:output_mux, :in1]
  port :shifted_frf_data => [:output_mux, :in2]
  port :output_mux_in3 => [:output_mux, :in3]
  port :ctl_dp_output_sel_rs2 => [:output_mux, :sel0]
  port :ctl_dp_output_sel_rs1 => [:output_mux, :sel1]
  port :ctl_dp_output_sel_frf => [:output_mux, :sel2]
  port :ctl_dp_output_sel_fsr => [:output_mux, :sel3]

  instance :local_rd_mux, DpMux2es277, SIZE: 64
  port [:local_rd_mux, :dout] => :local_rd_mux_dout
  port :rs2_data_changed => [:local_rd_mux, :in0]
  port :corr_data => [:local_rd_mux, :in1]
  port :ctl_dp_rd_ecc => [:local_rd_mux, :sel]

  instance :rs2_rd_mux, Mux4ds160, SIZE: 64
  port [:rs2_rd_mux, :dout] => :rs2_rd_mux_dout
  port :local_rd_data => [:rs2_rd_mux, :in0]
  port :vis_dp_rd_data => [:rs2_rd_mux, :in1]
  port :lsu_fpu_data => [:rs2_rd_mux, :in2]
  port :rs2_rd_data => [:rs2_rd_mux, :in3]
  port :ctl_dp_rs2_frf_read => [:rs2_rd_mux, :sel0]
  port :ctl_dp_rs2_sel_vis => [:rs2_rd_mux, :sel1]
  port :ctl_dp_rs2_sel_fpu_lsu => [:rs2_rd_mux, :sel2]
  port :ctl_dp_rs2_keep_data => [:rs2_rd_mux, :sel3]

  instance :rs2_rd_dff, DffS79, SIZE: 64
  port :rs2_rd_data_next => [:rs2_rd_dff, :din]
  port :clk => [:rs2_rd_dff, :clk]
  port [:rs2_rd_dff, :q] => :rs2_rd_dff_q
  port :se => [:rs2_rd_dff, :se]
  port :rs2_rd_dff_si => [:rs2_rd_dff, :si]

  instance :write_data_dff, DffS79, SIZE: 64
  port :rs2_rd_data => [:write_data_dff, :din]
  port :clk => [:write_data_dff, :clk]
  port [:write_data_dff, :q] => :write_data_dff_q
  port :se => [:write_data_dff, :se]
  port :write_data_dff_si => [:write_data_dff, :si]

  instance :rs1_mux, DpMux2es277, SIZE: 64
  port [:rs1_mux, :dout] => :rs1_mux_dout
  port :rs1_data => [:rs1_mux, :in0]
  port :new_frf_data => [:rs1_mux, :in1]
  port :ctl_dp_new_rs1 => [:rs1_mux, :sel]

  instance :rs1_dff, DffS79, SIZE: 64
  port :rs1_data_next => [:rs1_dff, :din]
  port :clk => [:rs1_dff, :clk]
  port [:rs1_dff, :q] => :rs1_dff_q
  port :se => [:rs1_dff, :se]
  port :rs1_dff_si => [:rs1_dff, :si]

  instance :fsr0_mux, Mux3ds, SIZE: 28
  port [:fsr0_mux, :dout] => :fsr0_mux_dout
  port :t0_fsr => [:fsr0_mux, :in0]
  port :t0_ldfsr_data => [:fsr0_mux, :in1]
  port :t0_fpufsr_data => [:fsr0_mux, :in2]
  port :fsr0_mux_sel0 => [:fsr0_mux, :sel0]
  port :fsr0_mux_sel1 => [:fsr0_mux, :sel1]
  port :fsr0_mux_sel2 => [:fsr0_mux, :sel2]

  instance :fsr1_mux, Mux3ds, SIZE: 28
  port [:fsr1_mux, :dout] => :fsr1_mux_dout
  port :t1_fsr => [:fsr1_mux, :in0]
  port :t1_ldfsr_data => [:fsr1_mux, :in1]
  port :t1_fpufsr_data => [:fsr1_mux, :in2]
  port :fsr1_mux_sel0 => [:fsr1_mux, :sel0]
  port :fsr1_mux_sel1 => [:fsr1_mux, :sel1]
  port :fsr1_mux_sel2 => [:fsr1_mux, :sel2]

  instance :fsr2_mux, Mux3ds, SIZE: 28
  port [:fsr2_mux, :dout] => :fsr2_mux_dout
  port :t2_fsr => [:fsr2_mux, :in0]
  port :t2_ldfsr_data => [:fsr2_mux, :in1]
  port :t2_fpufsr_data => [:fsr2_mux, :in2]
  port :fsr2_mux_sel0 => [:fsr2_mux, :sel0]
  port :fsr2_mux_sel1 => [:fsr2_mux, :sel1]
  port :fsr2_mux_sel2 => [:fsr2_mux, :sel2]

  instance :fsr3_mux, Mux3ds, SIZE: 28
  port [:fsr3_mux, :dout] => :fsr3_mux_dout
  port :t3_fsr => [:fsr3_mux, :in0]
  port :t3_ldfsr_data => [:fsr3_mux, :in1]
  port :t3_fpufsr_data => [:fsr3_mux, :in2]
  port :fsr3_mux_sel0 => [:fsr3_mux, :sel0]
  port :fsr3_mux_sel1 => [:fsr3_mux, :sel1]
  port :fsr3_mux_sel2 => [:fsr3_mux, :sel2]

  instance :fsr0_reg, DffrS394, SIZE: 28
  port :t0_fsr_nxt => [:fsr0_reg, :din]
  port :clk => [:fsr0_reg, :clk]
  port :reset => [:fsr0_reg, :rst]
  port [:fsr0_reg, :q] => :fsr0_reg_q
  port :se => [:fsr0_reg, :se]
  port :fsr0_reg_si => [:fsr0_reg, :si]

  instance :fsr1_reg, DffrS394, SIZE: 28
  port :t1_fsr_nxt => [:fsr1_reg, :din]
  port :clk => [:fsr1_reg, :clk]
  port :reset => [:fsr1_reg, :rst]
  port [:fsr1_reg, :q] => :fsr1_reg_q
  port :se => [:fsr1_reg, :se]
  port :fsr1_reg_si => [:fsr1_reg, :si]

  instance :fsr2_reg, DffrS394, SIZE: 28
  port :t2_fsr_nxt => [:fsr2_reg, :din]
  port :clk => [:fsr2_reg, :clk]
  port :reset => [:fsr2_reg, :rst]
  port [:fsr2_reg, :q] => :fsr2_reg_q
  port :se => [:fsr2_reg, :se]
  port :fsr2_reg_si => [:fsr2_reg, :si]

  instance :fsr3_reg, DffrS394, SIZE: 28
  port :t3_fsr_nxt => [:fsr3_reg, :din]
  port :clk => [:fsr3_reg, :clk]
  port :reset => [:fsr3_reg, :rst]
  port [:fsr3_reg, :q] => :fsr3_reg_q
  port :se => [:fsr3_reg, :se]
  port :fsr3_reg_si => [:fsr3_reg, :si]

  instance :curr_fsr_mux, Mux4ds97, SIZE: 28
  port [:curr_fsr_mux, :dout] => :curr_fsr_mux_dout
  port :t0_fsr => [:curr_fsr_mux, :in0]
  port :t1_fsr => [:curr_fsr_mux, :in1]
  port :t2_fsr => [:curr_fsr_mux, :in2]
  port :t3_fsr => [:curr_fsr_mux, :in3]
  port :curr_fsr_mux_sel0 => [:curr_fsr_mux, :sel0]
  port :curr_fsr_mux_sel1 => [:curr_fsr_mux, :sel1]
  port :curr_fsr_mux_sel2 => [:curr_fsr_mux, :sel2]
  port :curr_fsr_mux_sel3 => [:curr_fsr_mux, :sel3]

  instance :ecc_mux, DpMux2es277, SIZE: 64
  port [:ecc_mux, :dout] => :ecc_mux_dout
  port :rs2_rd_data => [:ecc_mux, :in0]
  port :ecc_mux_in1 => [:ecc_mux, :in1]
  port :ctl_dp_ecc_sel_frf => [:ecc_mux, :sel]

  instance :ecccor_low, ZzeccSctagEcc39
  port [:ecccor_low, :dout] => :ecccor_low_dout
  port [:ecccor_low, :cflag] => :ecccor_low_cflag
  port [:ecccor_low, :pflag] => :ecccor_low_pflag
  port :synd_in_low => [:ecccor_low, :parity]
  port :ecccor_low_din => [:ecccor_low, :din]

  instance :ecccor_high, ZzeccSctagEcc39
  port [:ecccor_high, :dout] => :ecccor_high_dout
  port [:ecccor_high, :cflag] => :ecccor_high_cflag
  port [:ecccor_high, :pflag] => :ecccor_high_pflag
  port :synd_in_h => [:ecccor_high, :parity]
  port :ecccor_high_din => [:ecccor_high, :din]

  instance :ecc_corr_data, DffS79, SIZE: 64
  port :corr_data_next => [:ecc_corr_data, :din]
  port :clk => [:ecc_corr_data, :clk]
  port [:ecc_corr_data, :q] => :ecc_corr_data_q
  port :se => [:ecc_corr_data, :se]
  port :ecc_corr_data_si => [:ecc_corr_data, :si]

  instance :gsr0_reg, DffrS395, SIZE: 37
  port :t0_gsr_nxt => [:gsr0_reg, :din]
  port :clk => [:gsr0_reg, :clk]
  port :reset => [:gsr0_reg, :rst]
  port [:gsr0_reg, :q] => :gsr0_reg_q
  port :se => [:gsr0_reg, :se]
  port :gsr0_reg_si => [:gsr0_reg, :si]

  instance :gsr1_reg, DffrS395, SIZE: 37
  port :t1_gsr_nxt => [:gsr1_reg, :din]
  port :clk => [:gsr1_reg, :clk]
  port :reset => [:gsr1_reg, :rst]
  port [:gsr1_reg, :q] => :gsr1_reg_q
  port :se => [:gsr1_reg, :se]
  port :gsr1_reg_si => [:gsr1_reg, :si]

  instance :gsr2_reg, DffrS395, SIZE: 37
  port :t2_gsr_nxt => [:gsr2_reg, :din]
  port :clk => [:gsr2_reg, :clk]
  port :reset => [:gsr2_reg, :rst]
  port [:gsr2_reg, :q] => :gsr2_reg_q
  port :se => [:gsr2_reg, :se]
  port :gsr2_reg_si => [:gsr2_reg, :si]

  instance :gsr3_reg, DffrS395, SIZE: 37
  port :t3_gsr_nxt => [:gsr3_reg, :din]
  port :clk => [:gsr3_reg, :clk]
  port :reset => [:gsr3_reg, :rst]
  port [:gsr3_reg, :q] => :gsr3_reg_q
  port :se => [:gsr3_reg, :se]
  port :gsr3_reg_si => [:gsr3_reg, :si]

  instance :gsr0_mux, DpMux2es396, SIZE: 37
  port [:gsr0_mux, :dout] => :gsr0_mux_dout
  port :t0_gsr => [:gsr0_mux, :in0]
  port :ctl_dp_wsr_data_w2 => [:gsr0_mux, :in1]
  port :gsr0_mux_sel => [:gsr0_mux, :sel]

  instance :gsr1_mux, DpMux2es396, SIZE: 37
  port [:gsr1_mux, :dout] => :gsr1_mux_dout
  port :t1_gsr => [:gsr1_mux, :in0]
  port :ctl_dp_wsr_data_w2 => [:gsr1_mux, :in1]
  port :gsr1_mux_sel => [:gsr1_mux, :sel]

  instance :gsr2_mux, DpMux2es396, SIZE: 37
  port [:gsr2_mux, :dout] => :gsr2_mux_dout
  port :t2_gsr => [:gsr2_mux, :in0]
  port :ctl_dp_wsr_data_w2 => [:gsr2_mux, :in1]
  port :gsr2_mux_sel => [:gsr2_mux, :sel]

  instance :gsr3_mux, DpMux2es396, SIZE: 37
  port [:gsr3_mux, :dout] => :gsr3_mux_dout
  port :t3_gsr => [:gsr3_mux, :in0]
  port :ctl_dp_wsr_data_w2 => [:gsr3_mux, :in1]
  port :gsr3_mux_sel => [:gsr3_mux, :sel]

  instance :curr_gsr_mux, Mux4ds397, SIZE: 37
  port [:curr_gsr_mux, :dout] => :curr_gsr_mux_dout
  port :t0_gsr => [:curr_gsr_mux, :in0]
  port :t1_gsr => [:curr_gsr_mux, :in1]
  port :t2_gsr => [:curr_gsr_mux, :in2]
  port :t3_gsr => [:curr_gsr_mux, :in3]
  port :curr_gsr_mux_sel0 => [:curr_gsr_mux, :sel0]
  port :curr_gsr_mux_sel1 => [:curr_gsr_mux, :sel1]
  port :curr_gsr_mux_sel2 => [:curr_gsr_mux, :sel2]
  port :curr_gsr_mux_sel3 => [:curr_gsr_mux, :sel3]

  behavior do
    reset <= (~ctl_dp_rst_l)
    clk <= rclk
    dp_ctl_ld_fcc <= cat(lsu_ffu_ld_data_d1[37..32], lsu_ffu_ld_data_d1[11..10])
    dp_ctl_rs2_sign <= cat(shifted_frf_data[63], (shifted_frf_data[31] & (~ctl_dp_zero_low32_frf)))
    rs2_data_changed <= cat(
      ctl_dp_sign[1], shifted_frf_data[62..32], ctl_dp_sign[0],
      (shifted_frf_data[30..0] & (~ctl_dp_zero_low32_frf).replicate(31))
    )
    dp_vis_rs2_data <= rs2_rd_data
    dp_vis_rs1_data <= rs1_data
    t0_ldfsr_data <= cat(
      ctl_dp_fcc_w2[7..2], lsu_ffu_ld_data_d1[31..30], lsu_ffu_ld_data_d1[27..23], t0_fsr[14..12],
      lsu_ffu_ld_data_d1[11..0]
    )
    t0_fpufsr_data <= cat(
      ctl_dp_fcc_w2[7..2], t0_fsr[21..20], t0_fsr[19..15], ctl_dp_ftt_w2, ctl_dp_fcc_w2[1..0],
      ctl_dp_exc_w2
    )
    t1_ldfsr_data <= cat(
      ctl_dp_fcc_w2[7..2], lsu_ffu_ld_data_d1[31..30], lsu_ffu_ld_data_d1[27..23], t1_fsr[14..12],
      lsu_ffu_ld_data_d1[11..0]
    )
    t1_fpufsr_data <= cat(
      ctl_dp_fcc_w2[7..2], t1_fsr[21..20], t1_fsr[19..15], ctl_dp_ftt_w2, ctl_dp_fcc_w2[1..0],
      ctl_dp_exc_w2
    )
    t2_ldfsr_data <= cat(
      ctl_dp_fcc_w2[7..2], lsu_ffu_ld_data_d1[31..30], lsu_ffu_ld_data_d1[27..23], t2_fsr[14..12],
      lsu_ffu_ld_data_d1[11..0]
    )
    t2_fpufsr_data <= cat(
      ctl_dp_fcc_w2[7..2], t2_fsr[21..20], t2_fsr[19..15], ctl_dp_ftt_w2, ctl_dp_fcc_w2[1..0],
      ctl_dp_exc_w2
    )
    t3_ldfsr_data <= cat(
      ctl_dp_fcc_w2[7..2], lsu_ffu_ld_data_d1[31..30], lsu_ffu_ld_data_d1[27..23], t3_fsr[14..12],
      lsu_ffu_ld_data_d1[11..0]
    )
    t3_fpufsr_data <= cat(
      ctl_dp_fcc_w2[7..2], t3_fsr[21..20], t3_fsr[19..15], ctl_dp_ftt_w2, ctl_dp_fcc_w2[1..0],
      ctl_dp_exc_w2
    )
    dp_ctl_fsr_fcc <= cat(current_fsr[27..22], current_fsr[11..10])
    dp_ctl_fsr_rnd <= current_fsr[21..20]
    dp_ctl_fsr_tem <= current_fsr[19..15]
    dp_ctl_fsr_aexc <= current_fsr[9..5]
    dp_ctl_fsr_cexc <= current_fsr[4..0]
    synd_in_low <= (ctl_dp_ecc_sel_frf.replicate(7) & frf_dp_data[38..32])
    synd_in_h <= (ctl_dp_ecc_sel_frf.replicate(7) & frf_dp_data[77..71])
    dp_ctl_gsr_scale_e <= gsr_e[4..0]
    dp_ctl_gsr_mask_e <= gsr_e[36..5]
    fpu_ffu_data <= cpx_reg_q
    cpx_reg_si <= lit(0, width: 64)
    lsu_ffu_ld_data_d1 <= lsu_data_dff_q
    lsu_data_dff_si <= lit(0, width: 64)
    shifted_frf_data <= frf_input_mux_dout
    frf_input_mux_in1 <= cat(lit(0, width: 32), frf_data_in_63_32)
    frf_input_mux_in2 <= cat(frf_data_in_31_0, lit(0, width: 32))
    lsu_fpu_data <= lsu_fpu_input_mux_dout
    lsu_fpu_input_mux_in1 <= cat(lsu_ffu_ld_data_d1[31..0], lit(0, width: 32))
    lsu_fpu_input_mux_in3 <= cat(lit(0, width: 32), fpu_ffu_data[63..32])
    dp_frf_data <= frf_out_buf_dout
    ffu_lsu_data <= output_mux_dout
    output_mux_in3 <= cat(
      lit(0, width: 26), current_fsr[27..20], lit(0, width: 2), current_fsr[19..15], lit(0, width: 6),
      current_fsr[14..12], lit(0, width: 2), current_fsr[11..0]
    )
    local_rd_data <= local_rd_mux_dout
    rs2_rd_data_next <= rs2_rd_mux_dout
    rs2_rd_data <= rs2_rd_dff_q
    rs2_rd_dff_si <= lit(0, width: 64)
    write_data <= write_data_dff_q
    write_data_dff_si <= lit(0, width: 64)
    rs1_data_next <= rs1_mux_dout
    rs1_data <= rs1_dff_q
    rs1_dff_si <= lit(0, width: 64)
    t0_fsr_nxt <= fsr0_mux_dout
    fsr0_mux_sel0 <= ctl_dp_fsr_sel_old[0]
    fsr0_mux_sel1 <= ctl_dp_fsr_sel_ld[0]
    fsr0_mux_sel2 <= ctl_dp_fsr_sel_fpu[0]
    t1_fsr_nxt <= fsr1_mux_dout
    fsr1_mux_sel0 <= ctl_dp_fsr_sel_old[1]
    fsr1_mux_sel1 <= ctl_dp_fsr_sel_ld[1]
    fsr1_mux_sel2 <= ctl_dp_fsr_sel_fpu[1]
    t2_fsr_nxt <= fsr2_mux_dout
    fsr2_mux_sel0 <= ctl_dp_fsr_sel_old[2]
    fsr2_mux_sel1 <= ctl_dp_fsr_sel_ld[2]
    fsr2_mux_sel2 <= ctl_dp_fsr_sel_fpu[2]
    t3_fsr_nxt <= fsr3_mux_dout
    fsr3_mux_sel0 <= ctl_dp_fsr_sel_old[3]
    fsr3_mux_sel1 <= ctl_dp_fsr_sel_ld[3]
    fsr3_mux_sel2 <= ctl_dp_fsr_sel_fpu[3]
    t0_fsr <= fsr0_reg_q
    fsr0_reg_si <= lit(0, width: 28)
    t1_fsr <= fsr1_reg_q
    fsr1_reg_si <= lit(0, width: 28)
    t2_fsr <= fsr2_reg_q
    fsr2_reg_si <= lit(0, width: 28)
    t3_fsr <= fsr3_reg_q
    fsr3_reg_si <= lit(0, width: 28)
    current_fsr <= curr_fsr_mux_dout
    curr_fsr_mux_sel0 <= ctl_dp_fp_thr[0]
    curr_fsr_mux_sel1 <= ctl_dp_fp_thr[1]
    curr_fsr_mux_sel2 <= ctl_dp_fp_thr[2]
    curr_fsr_mux_sel3 <= ctl_dp_fp_thr[3]
    ecc_data_in <= ecc_mux_dout
    ecc_mux_in1 <= cat(frf_dp_data[70..39], frf_dp_data[31..0])
    ecccor_low_din <= ecc_data_in[31..0]
    ecccor_high_din <= ecc_data_in[63..32]
    corr_data <= ecc_corr_data_q
    ecc_corr_data_si <= lit(0, width: 64)
    t0_gsr <= gsr0_reg_q
    gsr0_reg_si <= lit(0, width: 37)
    t1_gsr <= gsr1_reg_q
    gsr1_reg_si <= lit(0, width: 37)
    t2_gsr <= gsr2_reg_q
    gsr2_reg_si <= lit(0, width: 37)
    t3_gsr <= gsr3_reg_q
    gsr3_reg_si <= lit(0, width: 37)
    t0_gsr_nxt <= gsr0_mux_dout
    gsr0_mux_sel <= ctl_dp_gsr_wsr_w2[0]
    t1_gsr_nxt <= gsr1_mux_dout
    gsr1_mux_sel <= ctl_dp_gsr_wsr_w2[1]
    t2_gsr_nxt <= gsr2_mux_dout
    gsr2_mux_sel <= ctl_dp_gsr_wsr_w2[2]
    t3_gsr_nxt <= gsr3_mux_dout
    gsr3_mux_sel <= ctl_dp_gsr_wsr_w2[3]
    gsr_e <= curr_gsr_mux_dout
    curr_gsr_mux_sel0 <= ctl_dp_thr_e[0]
    curr_gsr_mux_sel1 <= ctl_dp_thr_e[1]
    curr_gsr_mux_sel2 <= ctl_dp_thr_e[2]
    curr_gsr_mux_sel3 <= ctl_dp_thr_e[3]
    frf_data_in_31_0 <= frf_dp_data[31..0]
    frf_data_in_63_32 <= frf_dp_data[70..39]
    frf_data_in <= cat(frf_data_in_63_32, frf_data_in_31_0)
    new_frf_data_31_0 <= (shifted_frf_data[31..0] & (~ctl_dp_zero_low32_frf).replicate(32))
    new_frf_data_63_32 <= shifted_frf_data[63..32]
    new_frf_data <= cat(new_frf_data_63_32, new_frf_data_31_0)
    corr_data_next <= cat(ecccor_high_dout, ecccor_low_dout)
    dp_ctl_synd_out_low <= cat(ecccor_low_pflag, ecccor_low_cflag)
    dp_ctl_synd_out_high <= cat(ecccor_high_pflag, ecccor_high_cflag)
    so <= lit(0, width: 1)
  end
end
