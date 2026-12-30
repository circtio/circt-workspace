# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_csr.v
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

# design/sys/iop/sctag/rtl/sctag_csr.v:42 (fixed configuration)
class SctagCsr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_csr"
  end

  output :so
  output :csr_fbctl_scrub_ready
  output :l2_bypass_mode_on
  output :csr_fbctl_l2off
  output :csr_tagctl_l2off
  output :csr_wbctl_l2off
  output :csr_mbctl_l2off
  output :csr_vuad_l2off
  output :l2_dir_map_on
  output :l2_dbg_en
  output :l2_steering_tid, width: 5
  output :error_nceen
  output :error_ceen
  output :csr_wr_dirpinj_en
  output :oneshot_dir_clear_c3
  output :csr_rd_data_c8, width: 64
  output :error_status_veu
  output :error_status_vec
  output :sctag_clk_tr
  input :csr_inst_wr_data_c8, width: 64
  input :csr_bist_read_data, width: 13
  input :arst_l
  input :grst_l
  input :si
  input :se
  input :dbginit_l
  input :rclk
  input :csr_erren_wr_en_c8
  input :csr_ctl_wr_en_c8
  input :csr_errstate_wr_en_c8
  input :csr_errinj_wr_en_c8
  input :csr_rd_mux1_sel_c7, width: 4
  input :csr_rd_mux2_sel_c7
  input :csr_rd_mux3_sel_c7, width: 2
  input :arbdp_csr_addr_c9, width: 36
  input :evict_addr, width: 34
  input :rdmard_addr_c12, width: 34
  input :dir_addr_c9, width: 11
  input :scrub_addr_way, width: 4
  input :data_ecc_idx, width: 10
  input :err_state_in_rw
  input :err_state_in_mec
  input :err_state_in_meu
  input :err_state_in, width: 19
  input :mux1_synd_sel, width: 2
  input :mux2_synd_sel, width: 2
  input :csr_synd_wr_en
  input :vuad_syndrome_c9, width: 4
  input :lda_syndrome_c9, width: 28
  input :wr_enable_tid_c9
  input :csr_tid_wr_en
  input :csr_async_wr_en
  input :set_async_c9
  input :error_rw_en
  input :diag_wr_en
  input :mux1_addr_sel, width: 4
  input :mux2_addr_sel, width: 3
  input :csr_addr_wr_en
  input :arbctl_dir_wr_en_c4
  input :oqdp_tid_c8, width: 5

  wire :inst_tid_c9, width: 5
  wire :csr_l2_control_prev, width: 21
  wire :csr_l2_control_reg, width: 22
  wire :scrub_counter, width: 32
  wire :scrub_counter_plus1, width: 32
  wire :scrub_counter_p, width: 32
  wire :csr_l2_erren_prev, width: 3
  wire :csr_l2_erren_reg, width: 3
  wire :unqual_scrub_ready
  wire :sel_scrub_zero
  wire :csr_l2_erraddr_reg, width: 36
  wire :csr_l2_errstate_reg, width: 64
  wire :csr_l2_errinj_reg, width: 2
  wire :mux1_data_out_c7, width: 64
  wire :mux2_data_out_c7, width: 64
  wire :csr_l2_control_prev_0_l
  wire :csr_l2_control_reg_0_l
  wire :csr_rd_data_c7, width: 64
  wire :mux1_synd_c9, width: 32
  wire :csr_l2_errstate_prev, width: 64
  wire :scrub_addr, width: 14
  wire :mux1_addr_c9, width: 36
  wire :csr_l2_erraddr_prev, width: 36
  wire :csr_l2_errinj_prev, width: 2
  wire :rd_errstate_reg, width: 64
  wire :dbb_rst_l
  wire :dbg_trigger
  wire :error_in
  wire :sctag_clk_tr_prev
  wire :dir_clr_d1
  wire :dir_clr_d2
  wire :reset_flop_si
  wire :ff_csr_l2_control_reg_0_rst
  wire :ff_csr_l2_control_reg_0_si
  wire :ff_csr_l2_control_reg_2to1_din, width: 2
  wire :ff_csr_l2_control_reg_2to1_rst
  wire :ff_csr_l2_control_reg_2to1_q, width: 2
  wire :ff_csr_l2_control_reg_2to1_si, width: 2
  wire :ff_csr_l2_control_reg_scb_int_din, width: 12
  wire :ff_csr_l2_control_reg_scb_int_rst
  wire :ff_csr_l2_control_reg_scb_int_q, width: 12
  wire :ff_csr_l2_control_reg_scb_int_si, width: 12
  wire :ff_csr_l2_control_reg_steering_din, width: 5
  wire :ff_csr_l2_control_reg_steering_rst
  wire :ff_csr_l2_control_reg_steering_q, width: 5
  wire :ff_csr_l2_control_reg_steering_si, width: 5
  wire :ff_csr_l2_control_reg_dbg_din
  wire :ff_csr_l2_control_reg_dbg_q
  wire :ff_csr_l2_control_reg_dbg_si
  wire :ff_csr_l2_control_reg_dir_clr_din
  wire :ff_csr_l2_control_reg_dir_clr_rst
  wire :ff_csr_l2_control_reg_dir_clr_q
  wire :ff_csr_l2_control_reg_dir_clr_si
  wire :ff_dir_clr_d1_din
  wire :ff_dir_clr_d1_si
  wire :ff_dir_clr_d2_si
  wire :mux_scrub_count_dout, width: 32
  wire :mux_scrub_count_in0, width: 32
  wire :mux_scrub_count_sel1
  wire :ff_scrub_count_q, width: 32
  wire :ff_scrub_count_si, width: 32
  wire :ff_csr_l2_erren_d1_rst
  wire :ff_csr_l2_erren_d1_q, width: 3
  wire :ff_csr_l2_erren_d1_si, width: 3
  wire :synd_c9_mux1_dout, width: 32
  wire :synd_c9_mux1_in0, width: 32
  wire :synd_c9_mux1_in1, width: 32
  wire :synd_c9_mux1_sel0
  wire :synd_c9_mux1_sel1
  wire :synd_c9_mux2_dout, width: 32
  wire :synd_c9_mux2_in1, width: 32
  wire :synd_c9_mux2_sel0
  wire :synd_c9_mux2_sel1
  wire :ff_csr_l2_errsynd_d1_din, width: 32
  wire :ff_csr_l2_errsynd_d1_q, width: 32
  wire :ff_csr_l2_errsynd_d1_si, width: 32
  wire :ff_inst_tid_c9_q, width: 5
  wire :ff_inst_tid_c9_si, width: 5
  wire :mux_tid_c9_dout, width: 5
  wire :mux_tid_c9_in1, width: 5
  wire :mux_tid_c9_sel1
  wire :ff_csr_l2_erritid_d1_din, width: 5
  wire :ff_csr_l2_erritid_d1_q, width: 5
  wire :ff_csr_l2_erritid_d1_si, width: 5
  wire :ff_async_bit_din
  wire :ff_async_bit_q
  wire :ff_async_bit_si
  wire :ff_csr_l2_errrw_d1_din
  wire :ff_csr_l2_errrw_d1_q
  wire :ff_csr_l2_errrw_d1_si
  wire :ff_csr_l2_errmeu_d1_din
  wire :ff_csr_l2_errmeu_d1_q
  wire :ff_csr_l2_errmeu_d1_si
  wire :ff_csr_l2_errmec_d1_din
  wire :ff_csr_l2_errmec_d1_q
  wire :ff_csr_l2_errmec_d1_si
  wire :ff_csr_l2_errstate_d1_din, width: 19
  wire :ff_csr_l2_errstate_d1_q, width: 19
  wire :ff_csr_l2_errstate_d1_si, width: 19
  wire :ff_sctag_clk_tr_si
  wire :addr_c9_mux1_dout, width: 36
  wire :addr_c9_mux1_in0, width: 36
  wire :addr_c9_mux1_in1, width: 36
  wire :addr_c9_mux1_in2, width: 36
  wire :addr_c9_mux1_in3, width: 36
  wire :addr_c9_mux1_sel0
  wire :addr_c9_mux1_sel1
  wire :addr_c9_mux1_sel2
  wire :addr_c9_mux1_sel3
  wire :addr_c9_mux2_dout, width: 36
  wire :addr_c9_mux2_in2, width: 36
  wire :addr_c9_mux2_sel0
  wire :addr_c9_mux2_sel1
  wire :addr_c9_mux2_sel2
  wire :ff_csr_l2_erraddr_d1_q, width: 36
  wire :ff_csr_l2_erraddr_d1_si, width: 36
  wire :ff_csr_l2_errinj_d1_q, width: 2
  wire :ff_csr_l2_errinj_d1_si, width: 2
  wire :mux_mux1_data_out_c7_dout, width: 64
  wire :mux_mux1_data_out_c7_in0, width: 64
  wire :mux_mux1_data_out_c7_in1, width: 64
  wire :mux_mux1_data_out_c7_in2, width: 64
  wire :mux_mux1_data_out_c7_sel0
  wire :mux_mux1_data_out_c7_sel1
  wire :mux_mux1_data_out_c7_sel2
  wire :mux_mux1_data_out_c7_sel3
  wire :mux_mux2_data_out_c7_dout, width: 64
  wire :mux_mux2_data_out_c7_in0, width: 64
  wire :mux_mux2_data_out_c7_in1, width: 64
  wire :mux_mux2_data_out_c7_in2, width: 64
  wire :mux_mux2_data_out_c7_sel0
  wire :mux_mux2_data_out_c7_sel1
  wire :mux3_data_out_c8_dout, width: 64
  wire :mux3_data_out_c8_sel0
  wire :mux3_data_out_c8_sel1
  wire :ff_csr_rd_data_c8_q, width: 64
  wire :ff_csr_rd_data_c8_si, width: 64
  wire :csr_l2_control_reg_0_0
  wire :csr_l2_erren_prev_0_0
  wire :csr_l2_erren_prev_1_1
  wire :csr_l2_erren_prev_2_2
  wire :csr_l2_errstate_prev_53_35, width: 19
  wire :csr_l2_errstate_prev_59_59
  wire :csr_l2_errstate_prev_60_60
  wire :csr_l2_errstate_prev_61_61
  wire :csr_l2_errstate_prev_62_62
  wire :csr_l2_errstate_prev_63_63
  wire :csr_l2_errinj_prev_0_0
  wire :csr_l2_errinj_prev_1_1

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_csr_l2_control_reg_0, DffreS107, SIZE: 1
  port :csr_l2_control_prev_0_l => [:ff_csr_l2_control_reg_0, :din]
  port :ff_csr_l2_control_reg_0_rst => [:ff_csr_l2_control_reg_0, :rst]
  port :csr_ctl_wr_en_c8 => [:ff_csr_l2_control_reg_0, :en]
  port :rclk => [:ff_csr_l2_control_reg_0, :clk]
  port [:ff_csr_l2_control_reg_0, :q] => :csr_l2_control_reg_0_l
  port :se => [:ff_csr_l2_control_reg_0, :se]
  port :ff_csr_l2_control_reg_0_si => [:ff_csr_l2_control_reg_0, :si]

  instance :ff_csr_l2_control_reg_2to1, DffreS117, SIZE: 2
  port :ff_csr_l2_control_reg_2to1_din => [:ff_csr_l2_control_reg_2to1, :din]
  port :ff_csr_l2_control_reg_2to1_rst => [:ff_csr_l2_control_reg_2to1, :rst]
  port :csr_ctl_wr_en_c8 => [:ff_csr_l2_control_reg_2to1, :en]
  port :rclk => [:ff_csr_l2_control_reg_2to1, :clk]
  port [:ff_csr_l2_control_reg_2to1, :q] => :ff_csr_l2_control_reg_2to1_q
  port :se => [:ff_csr_l2_control_reg_2to1, :se]
  port :ff_csr_l2_control_reg_2to1_si => [:ff_csr_l2_control_reg_2to1, :si]

  instance :ff_csr_l2_control_reg_scb_int, DffreS152, SIZE: 12
  port :ff_csr_l2_control_reg_scb_int_din => [:ff_csr_l2_control_reg_scb_int, :din]
  port :ff_csr_l2_control_reg_scb_int_rst => [:ff_csr_l2_control_reg_scb_int, :rst]
  port :csr_ctl_wr_en_c8 => [:ff_csr_l2_control_reg_scb_int, :en]
  port :rclk => [:ff_csr_l2_control_reg_scb_int, :clk]
  port [:ff_csr_l2_control_reg_scb_int, :q] => :ff_csr_l2_control_reg_scb_int_q
  port :se => [:ff_csr_l2_control_reg_scb_int, :se]
  port :ff_csr_l2_control_reg_scb_int_si => [:ff_csr_l2_control_reg_scb_int, :si]

  instance :ff_csr_l2_control_reg_steering, DffreS110, SIZE: 5
  port :ff_csr_l2_control_reg_steering_din => [:ff_csr_l2_control_reg_steering, :din]
  port :ff_csr_l2_control_reg_steering_rst => [:ff_csr_l2_control_reg_steering, :rst]
  port :csr_ctl_wr_en_c8 => [:ff_csr_l2_control_reg_steering, :en]
  port :rclk => [:ff_csr_l2_control_reg_steering, :clk]
  port [:ff_csr_l2_control_reg_steering, :q] => :ff_csr_l2_control_reg_steering_q
  port :se => [:ff_csr_l2_control_reg_steering, :se]
  port :ff_csr_l2_control_reg_steering_si => [:ff_csr_l2_control_reg_steering, :si]

  instance :ff_csr_l2_control_reg_dbg, DffeS113, SIZE: 1
  port :ff_csr_l2_control_reg_dbg_din => [:ff_csr_l2_control_reg_dbg, :din]
  port :csr_ctl_wr_en_c8 => [:ff_csr_l2_control_reg_dbg, :en]
  port :rclk => [:ff_csr_l2_control_reg_dbg, :clk]
  port [:ff_csr_l2_control_reg_dbg, :q] => :ff_csr_l2_control_reg_dbg_q
  port :se => [:ff_csr_l2_control_reg_dbg, :se]
  port :ff_csr_l2_control_reg_dbg_si => [:ff_csr_l2_control_reg_dbg, :si]

  instance :ff_csr_l2_control_reg_dir_clr, DffreS107, SIZE: 1
  port :ff_csr_l2_control_reg_dir_clr_din => [:ff_csr_l2_control_reg_dir_clr, :din]
  port :ff_csr_l2_control_reg_dir_clr_rst => [:ff_csr_l2_control_reg_dir_clr, :rst]
  port :csr_ctl_wr_en_c8 => [:ff_csr_l2_control_reg_dir_clr, :en]
  port :rclk => [:ff_csr_l2_control_reg_dir_clr, :clk]
  port [:ff_csr_l2_control_reg_dir_clr, :q] => :ff_csr_l2_control_reg_dir_clr_q
  port :se => [:ff_csr_l2_control_reg_dir_clr, :se]
  port :ff_csr_l2_control_reg_dir_clr_si => [:ff_csr_l2_control_reg_dir_clr, :si]

  instance :ff_dir_clr_d1, DffS0, SIZE: 1
  port :ff_dir_clr_d1_din => [:ff_dir_clr_d1, :din]
  port :rclk => [:ff_dir_clr_d1, :clk]
  port [:ff_dir_clr_d1, :q] => :dir_clr_d1
  port :se => [:ff_dir_clr_d1, :se]
  port :ff_dir_clr_d1_si => [:ff_dir_clr_d1, :si]

  instance :ff_dir_clr_d2, DffS0, SIZE: 1
  port :dir_clr_d1 => [:ff_dir_clr_d2, :din]
  port :rclk => [:ff_dir_clr_d2, :clk]
  port [:ff_dir_clr_d2, :q] => :dir_clr_d2
  port :se => [:ff_dir_clr_d2, :se]
  port :ff_dir_clr_d2_si => [:ff_dir_clr_d2, :si]

  instance :mux_scrub_count, Mux2ds75, SIZE: 32
  port [:mux_scrub_count, :dout] => :mux_scrub_count_dout
  port :mux_scrub_count_in0 => [:mux_scrub_count, :in0]
  port :scrub_counter_plus1 => [:mux_scrub_count, :in1]
  port :sel_scrub_zero => [:mux_scrub_count, :sel0]
  port :mux_scrub_count_sel1 => [:mux_scrub_count, :sel1]

  instance :ff_scrub_count, DffS3, SIZE: 32
  port :scrub_counter_p => [:ff_scrub_count, :din]
  port :rclk => [:ff_scrub_count, :clk]
  port [:ff_scrub_count, :q] => :ff_scrub_count_q
  port :se => [:ff_scrub_count, :se]
  port :ff_scrub_count_si => [:ff_scrub_count, :si]

  instance :ff_csr_l2_erren_d1, DffreS153, SIZE: 3
  port :csr_l2_erren_prev => [:ff_csr_l2_erren_d1, :din]
  port :ff_csr_l2_erren_d1_rst => [:ff_csr_l2_erren_d1, :rst]
  port :csr_erren_wr_en_c8 => [:ff_csr_l2_erren_d1, :en]
  port :rclk => [:ff_csr_l2_erren_d1, :clk]
  port [:ff_csr_l2_erren_d1, :q] => :ff_csr_l2_erren_d1_q
  port :se => [:ff_csr_l2_erren_d1, :se]
  port :ff_csr_l2_erren_d1_si => [:ff_csr_l2_erren_d1, :si]

  instance :synd_c9_mux1, Mux2ds75, SIZE: 32
  port [:synd_c9_mux1, :dout] => :synd_c9_mux1_dout
  port :synd_c9_mux1_in0 => [:synd_c9_mux1, :in0]
  port :synd_c9_mux1_in1 => [:synd_c9_mux1, :in1]
  port :synd_c9_mux1_sel0 => [:synd_c9_mux1, :sel0]
  port :synd_c9_mux1_sel1 => [:synd_c9_mux1, :sel1]

  instance :synd_c9_mux2, Mux2ds75, SIZE: 32
  port [:synd_c9_mux2, :dout] => :synd_c9_mux2_dout
  port :mux1_synd_c9 => [:synd_c9_mux2, :in0]
  port :synd_c9_mux2_in1 => [:synd_c9_mux2, :in1]
  port :synd_c9_mux2_sel0 => [:synd_c9_mux2, :sel0]
  port :synd_c9_mux2_sel1 => [:synd_c9_mux2, :sel1]

  instance :ff_csr_l2_errsynd_d1, DffeS154, SIZE: 32
  port :ff_csr_l2_errsynd_d1_din => [:ff_csr_l2_errsynd_d1, :din]
  port :csr_synd_wr_en => [:ff_csr_l2_errsynd_d1, :en]
  port :rclk => [:ff_csr_l2_errsynd_d1, :clk]
  port [:ff_csr_l2_errsynd_d1, :q] => :ff_csr_l2_errsynd_d1_q
  port :se => [:ff_csr_l2_errsynd_d1, :se]
  port :ff_csr_l2_errsynd_d1_si => [:ff_csr_l2_errsynd_d1, :si]

  instance :ff_inst_tid_c9, DffS101, SIZE: 5
  port :oqdp_tid_c8 => [:ff_inst_tid_c9, :din]
  port :rclk => [:ff_inst_tid_c9, :clk]
  port [:ff_inst_tid_c9, :q] => :ff_inst_tid_c9_q
  port :se => [:ff_inst_tid_c9, :se]
  port :ff_inst_tid_c9_si => [:ff_inst_tid_c9, :si]

  instance :mux_tid_c9, Mux2ds109, SIZE: 5
  port [:mux_tid_c9, :dout] => :mux_tid_c9_dout
  port :inst_tid_c9 => [:mux_tid_c9, :in0]
  port :mux_tid_c9_in1 => [:mux_tid_c9, :in1]
  port :wr_enable_tid_c9 => [:mux_tid_c9, :sel0]
  port :mux_tid_c9_sel1 => [:mux_tid_c9, :sel1]

  instance :ff_csr_l2_erritid_d1, DffeS155, SIZE: 5
  port :ff_csr_l2_erritid_d1_din => [:ff_csr_l2_erritid_d1, :din]
  port :csr_tid_wr_en => [:ff_csr_l2_erritid_d1, :en]
  port :rclk => [:ff_csr_l2_erritid_d1, :clk]
  port [:ff_csr_l2_erritid_d1, :q] => :ff_csr_l2_erritid_d1_q
  port :se => [:ff_csr_l2_erritid_d1, :se]
  port :ff_csr_l2_erritid_d1_si => [:ff_csr_l2_erritid_d1, :si]

  instance :ff_async_bit, DffeS113, SIZE: 1
  port :ff_async_bit_din => [:ff_async_bit, :din]
  port :csr_async_wr_en => [:ff_async_bit, :en]
  port :rclk => [:ff_async_bit, :clk]
  port [:ff_async_bit, :q] => :ff_async_bit_q
  port :se => [:ff_async_bit, :se]
  port :ff_async_bit_si => [:ff_async_bit, :si]

  instance :ff_csr_l2_errrw_d1, DffeS113, SIZE: 1
  port :ff_csr_l2_errrw_d1_din => [:ff_csr_l2_errrw_d1, :din]
  port :error_rw_en => [:ff_csr_l2_errrw_d1, :en]
  port :rclk => [:ff_csr_l2_errrw_d1, :clk]
  port [:ff_csr_l2_errrw_d1, :q] => :ff_csr_l2_errrw_d1_q
  port :se => [:ff_csr_l2_errrw_d1, :se]
  port :ff_csr_l2_errrw_d1_si => [:ff_csr_l2_errrw_d1, :si]

  instance :ff_csr_l2_errmeu_d1, DffS0, SIZE: 1
  port :ff_csr_l2_errmeu_d1_din => [:ff_csr_l2_errmeu_d1, :din]
  port :rclk => [:ff_csr_l2_errmeu_d1, :clk]
  port [:ff_csr_l2_errmeu_d1, :q] => :ff_csr_l2_errmeu_d1_q
  port :se => [:ff_csr_l2_errmeu_d1, :se]
  port :ff_csr_l2_errmeu_d1_si => [:ff_csr_l2_errmeu_d1, :si]

  instance :ff_csr_l2_errmec_d1, DffS0, SIZE: 1
  port :ff_csr_l2_errmec_d1_din => [:ff_csr_l2_errmec_d1, :din]
  port :rclk => [:ff_csr_l2_errmec_d1, :clk]
  port [:ff_csr_l2_errmec_d1, :q] => :ff_csr_l2_errmec_d1_q
  port :se => [:ff_csr_l2_errmec_d1, :se]
  port :ff_csr_l2_errmec_d1_si => [:ff_csr_l2_errmec_d1, :si]

  instance :ff_csr_l2_errstate_d1, DffS156, SIZE: 19
  port :ff_csr_l2_errstate_d1_din => [:ff_csr_l2_errstate_d1, :din]
  port :rclk => [:ff_csr_l2_errstate_d1, :clk]
  port [:ff_csr_l2_errstate_d1, :q] => :ff_csr_l2_errstate_d1_q
  port :se => [:ff_csr_l2_errstate_d1, :se]
  port :ff_csr_l2_errstate_d1_si => [:ff_csr_l2_errstate_d1, :si]

  instance :ff_sctag_clk_tr, DffS0, SIZE: 1
  port :sctag_clk_tr_prev => [:ff_sctag_clk_tr, :din]
  port :rclk => [:ff_sctag_clk_tr, :clk]
  port [:ff_sctag_clk_tr, :q] => :sctag_clk_tr
  port :se => [:ff_sctag_clk_tr, :se]
  port :ff_sctag_clk_tr_si => [:ff_sctag_clk_tr, :si]

  instance :addr_c9_mux1, Mux4ds157, SIZE: 36
  port [:addr_c9_mux1, :dout] => :addr_c9_mux1_dout
  port :addr_c9_mux1_in0 => [:addr_c9_mux1, :in0]
  port :addr_c9_mux1_in1 => [:addr_c9_mux1, :in1]
  port :addr_c9_mux1_in2 => [:addr_c9_mux1, :in2]
  port :addr_c9_mux1_in3 => [:addr_c9_mux1, :in3]
  port :addr_c9_mux1_sel0 => [:addr_c9_mux1, :sel0]
  port :addr_c9_mux1_sel1 => [:addr_c9_mux1, :sel1]
  port :addr_c9_mux1_sel2 => [:addr_c9_mux1, :sel2]
  port :addr_c9_mux1_sel3 => [:addr_c9_mux1, :sel3]

  instance :addr_c9_mux2, Mux3ds158, SIZE: 36
  port [:addr_c9_mux2, :dout] => :addr_c9_mux2_dout
  port :mux1_addr_c9 => [:addr_c9_mux2, :in0]
  port :arbdp_csr_addr_c9 => [:addr_c9_mux2, :in1]
  port :addr_c9_mux2_in2 => [:addr_c9_mux2, :in2]
  port :addr_c9_mux2_sel0 => [:addr_c9_mux2, :sel0]
  port :addr_c9_mux2_sel1 => [:addr_c9_mux2, :sel1]
  port :addr_c9_mux2_sel2 => [:addr_c9_mux2, :sel2]

  instance :ff_csr_l2_erraddr_d1, DffeS159, SIZE: 36
  port :csr_l2_erraddr_prev => [:ff_csr_l2_erraddr_d1, :din]
  port :csr_addr_wr_en => [:ff_csr_l2_erraddr_d1, :en]
  port :rclk => [:ff_csr_l2_erraddr_d1, :clk]
  port [:ff_csr_l2_erraddr_d1, :q] => :ff_csr_l2_erraddr_d1_q
  port :se => [:ff_csr_l2_erraddr_d1, :se]
  port :ff_csr_l2_erraddr_d1_si => [:ff_csr_l2_erraddr_d1, :si]

  instance :ff_csr_l2_errinj_d1, DffrlS108, SIZE: 2
  port :csr_l2_errinj_prev => [:ff_csr_l2_errinj_d1, :din]
  port :rclk => [:ff_csr_l2_errinj_d1, :clk]
  port :dbb_rst_l => [:ff_csr_l2_errinj_d1, :rst_l]
  port [:ff_csr_l2_errinj_d1, :q] => :ff_csr_l2_errinj_d1_q
  port :se => [:ff_csr_l2_errinj_d1, :se]
  port :ff_csr_l2_errinj_d1_si => [:ff_csr_l2_errinj_d1, :si]

  instance :mux_mux1_data_out_c7, Mux4ds160, SIZE: 64
  port [:mux_mux1_data_out_c7, :dout] => :mux_mux1_data_out_c7_dout
  port :mux_mux1_data_out_c7_in0 => [:mux_mux1_data_out_c7, :in0]
  port :mux_mux1_data_out_c7_in1 => [:mux_mux1_data_out_c7, :in1]
  port :mux_mux1_data_out_c7_in2 => [:mux_mux1_data_out_c7, :in2]
  port :rd_errstate_reg => [:mux_mux1_data_out_c7, :in3]
  port :mux_mux1_data_out_c7_sel0 => [:mux_mux1_data_out_c7, :sel0]
  port :mux_mux1_data_out_c7_sel1 => [:mux_mux1_data_out_c7, :sel1]
  port :mux_mux1_data_out_c7_sel2 => [:mux_mux1_data_out_c7, :sel2]
  port :mux_mux1_data_out_c7_sel3 => [:mux_mux1_data_out_c7, :sel3]

  instance :mux_mux2_data_out_c7, Mux3ds161, SIZE: 64
  port [:mux_mux2_data_out_c7, :dout] => :mux_mux2_data_out_c7_dout
  port :mux_mux2_data_out_c7_in0 => [:mux_mux2_data_out_c7, :in0]
  port :mux_mux2_data_out_c7_in1 => [:mux_mux2_data_out_c7, :in1]
  port :mux_mux2_data_out_c7_in2 => [:mux_mux2_data_out_c7, :in2]
  port :mux_mux2_data_out_c7_sel0 => [:mux_mux2_data_out_c7, :sel0]
  port :mux_mux2_data_out_c7_sel1 => [:mux_mux2_data_out_c7, :sel1]
  port :csr_rd_mux2_sel_c7 => [:mux_mux2_data_out_c7, :sel2]

  instance :mux3_data_out_c8, Mux2ds118, SIZE: 64
  port [:mux3_data_out_c8, :dout] => :mux3_data_out_c8_dout
  port :mux1_data_out_c7 => [:mux3_data_out_c8, :in0]
  port :mux2_data_out_c7 => [:mux3_data_out_c8, :in1]
  port :mux3_data_out_c8_sel0 => [:mux3_data_out_c8, :sel0]
  port :mux3_data_out_c8_sel1 => [:mux3_data_out_c8, :sel1]

  instance :ff_csr_rd_data_c8, DffS79, SIZE: 64
  port :csr_rd_data_c7 => [:ff_csr_rd_data_c8, :din]
  port :rclk => [:ff_csr_rd_data_c8, :clk]
  port [:ff_csr_rd_data_c8, :q] => :ff_csr_rd_data_c8_q
  port :se => [:ff_csr_rd_data_c8, :se]
  port :ff_csr_rd_data_c8_si => [:ff_csr_rd_data_c8, :si]

  behavior do
    csr_l2_control_prev <= csr_inst_wr_data_c8[21..1]
    csr_l2_control_prev_0_l <= (~csr_inst_wr_data_c8[0])
    l2_bypass_mode_on <= csr_l2_control_reg_0_0
    csr_fbctl_l2off <= csr_l2_control_reg_0_0
    csr_tagctl_l2off <= csr_l2_control_reg_0_0
    csr_wbctl_l2off <= csr_l2_control_reg_0_0
    csr_mbctl_l2off <= csr_l2_control_reg_0_0
    csr_vuad_l2off <= csr_l2_control_reg_0_0
    l2_dir_map_on <= (ff_csr_l2_control_reg_2to1_q[0] & (~csr_l2_control_reg_0_0))
    l2_steering_tid <= ff_csr_l2_control_reg_steering_q
    l2_dbg_en <= ff_csr_l2_control_reg_dbg_q
    oneshot_dir_clear_c3 <= (dir_clr_d1 & (~dir_clr_d2))
    sel_scrub_zero <= (((~dbginit_l) | (~dbb_rst_l)) | unqual_scrub_ready)
    scrub_counter_plus1 <= (scrub_counter + lit(1, width: 32)).resize(32)
    unqual_scrub_ready <= (scrub_counter == cat(ff_csr_l2_control_reg_scb_int_q, lit(0, width: 20)))
    csr_fbctl_scrub_ready <= (unqual_scrub_ready & ff_csr_l2_control_reg_2to1_q[1])
    dbg_trigger <= csr_l2_erren_reg[2]
    error_nceen <= csr_l2_erren_reg[1]
    error_ceen <= csr_l2_erren_reg[0]
    error_status_veu <= ff_csr_l2_errstate_d1_q[0]
    error_status_vec <= ff_csr_l2_errstate_d1_q[1]
    error_in <= (err_state_in[0] | err_state_in[1])
    sctag_clk_tr_prev <= (error_in & dbg_trigger)
    scrub_addr <= cat(scrub_addr_way, data_ecc_idx)
    csr_wr_dirpinj_en <= csr_l2_errinj_reg[0]
    rd_errstate_reg <= cat(
      cat(ff_csr_l2_errmeu_d1_q, ff_csr_l2_errmec_d1_q, ff_csr_l2_errrw_d1_q), lit(0, width: 1),
      cat(ff_async_bit_q, ff_csr_l2_erritid_d1_q, ff_csr_l2_errstate_d1_q), lit(0, width: 3),
      ff_csr_l2_errsynd_d1_q
    )
    reset_flop_si <= lit(0, width: 1)
    ff_csr_l2_control_reg_0_rst <= (~dbb_rst_l)
    ff_csr_l2_control_reg_0_si <= lit(0, width: 1)
    ff_csr_l2_control_reg_2to1_din <= csr_l2_control_prev[1..0]
    ff_csr_l2_control_reg_2to1_rst <= (~dbb_rst_l)
    ff_csr_l2_control_reg_2to1_si <= lit(0, width: 2)
    ff_csr_l2_control_reg_scb_int_din <= csr_l2_control_prev[13..2]
    ff_csr_l2_control_reg_scb_int_rst <= (~dbb_rst_l)
    ff_csr_l2_control_reg_scb_int_si <= lit(0, width: 12)
    ff_csr_l2_control_reg_steering_din <= csr_l2_control_prev[18..14]
    ff_csr_l2_control_reg_steering_rst <= (~dbb_rst_l)
    ff_csr_l2_control_reg_steering_si <= lit(0, width: 5)
    ff_csr_l2_control_reg_dbg_din <= csr_l2_control_prev[19]
    ff_csr_l2_control_reg_dbg_si <= lit(0, width: 1)
    ff_csr_l2_control_reg_dir_clr_din <= csr_l2_control_prev[20]
    ff_csr_l2_control_reg_dir_clr_rst <= (~dbb_rst_l)
    ff_csr_l2_control_reg_dir_clr_si <= lit(0, width: 1)
    ff_dir_clr_d1_din <= ff_csr_l2_control_reg_dir_clr_q
    ff_dir_clr_d1_si <= lit(0, width: 1)
    ff_dir_clr_d2_si <= lit(0, width: 1)
    scrub_counter_p <= mux_scrub_count_dout
    mux_scrub_count_in0 <= lit(0, width: 32)
    mux_scrub_count_sel1 <= (~sel_scrub_zero)
    scrub_counter <= ff_scrub_count_q
    ff_scrub_count_si <= lit(0, width: 32)
    ff_csr_l2_erren_d1_rst <= (~dbb_rst_l)
    csr_l2_erren_reg <= ff_csr_l2_erren_d1_q
    ff_csr_l2_erren_d1_si <= lit(0, width: 3)
    mux1_synd_c9 <= synd_c9_mux1_dout
    synd_c9_mux1_in0 <= cat(lit(0, width: 28), vuad_syndrome_c9)
    synd_c9_mux1_in1 <= csr_inst_wr_data_c8[31..0]
    synd_c9_mux1_sel0 <= mux1_synd_sel[0]
    synd_c9_mux1_sel1 <= mux1_synd_sel[1]
    synd_c9_mux2_in1 <= cat(lit(0, width: 4), lda_syndrome_c9)
    synd_c9_mux2_sel0 <= mux2_synd_sel[1]
    synd_c9_mux2_sel1 <= mux2_synd_sel[0]
    ff_csr_l2_errsynd_d1_din <= synd_c9_mux2_dout
    ff_csr_l2_errsynd_d1_si <= lit(0, width: 32)
    inst_tid_c9 <= ff_inst_tid_c9_q
    ff_inst_tid_c9_si <= lit(0, width: 5)
    mux_tid_c9_in1 <= csr_inst_wr_data_c8[58..54]
    mux_tid_c9_sel1 <= (~wr_enable_tid_c9)
    ff_csr_l2_erritid_d1_din <= mux_tid_c9_dout
    ff_csr_l2_erritid_d1_si <= lit(0, width: 5)
    ff_async_bit_din <= csr_l2_errstate_prev_59_59
    ff_async_bit_si <= lit(0, width: 1)
    ff_csr_l2_errrw_d1_din <= csr_l2_errstate_prev_61_61
    ff_csr_l2_errrw_d1_si <= lit(0, width: 1)
    ff_csr_l2_errmeu_d1_din <= csr_l2_errstate_prev_63_63
    ff_csr_l2_errmeu_d1_si <= lit(0, width: 1)
    ff_csr_l2_errmec_d1_din <= csr_l2_errstate_prev_62_62
    ff_csr_l2_errmec_d1_si <= lit(0, width: 1)
    ff_csr_l2_errstate_d1_din <= csr_l2_errstate_prev_53_35
    ff_csr_l2_errstate_d1_si <= lit(0, width: 19)
    ff_sctag_clk_tr_si <= lit(0, width: 1)
    mux1_addr_c9 <= addr_c9_mux1_dout
    addr_c9_mux1_in0 <= cat(lit(0, width: 23), dir_addr_c9, lit(0, width: 2))
    addr_c9_mux1_in1 <= cat(lit(0, width: 20), scrub_addr, lit(0, width: 2))
    addr_c9_mux1_in2 <= cat(evict_addr, lit(0, width: 2))
    addr_c9_mux1_in3 <= cat(rdmard_addr_c12, lit(0, width: 2))
    addr_c9_mux1_sel0 <= mux1_addr_sel[0]
    addr_c9_mux1_sel1 <= mux1_addr_sel[1]
    addr_c9_mux1_sel2 <= mux1_addr_sel[2]
    addr_c9_mux1_sel3 <= mux1_addr_sel[3]
    csr_l2_erraddr_prev <= addr_c9_mux2_dout
    addr_c9_mux2_in2 <= csr_inst_wr_data_c8[39..4]
    addr_c9_mux2_sel0 <= mux2_addr_sel[0]
    addr_c9_mux2_sel1 <= mux2_addr_sel[1]
    addr_c9_mux2_sel2 <= mux2_addr_sel[2]
    csr_l2_erraddr_reg <= ff_csr_l2_erraddr_d1_q
    ff_csr_l2_erraddr_d1_si <= lit(0, width: 36)
    csr_l2_errinj_reg <= ff_csr_l2_errinj_d1_q
    ff_csr_l2_errinj_d1_si <= lit(0, width: 2)
    mux1_data_out_c7 <= mux_mux1_data_out_c7_dout
    mux_mux1_data_out_c7_in0 <= cat(lit(0, width: 51), csr_bist_read_data)
    mux_mux1_data_out_c7_in1 <= cat(lit(0, width: 42), csr_l2_control_reg)
    mux_mux1_data_out_c7_in2 <= cat(lit(0, width: 61), csr_l2_erren_reg)
    mux_mux1_data_out_c7_sel0 <= csr_rd_mux1_sel_c7[0]
    mux_mux1_data_out_c7_sel1 <= csr_rd_mux1_sel_c7[1]
    mux_mux1_data_out_c7_sel2 <= csr_rd_mux1_sel_c7[2]
    mux_mux1_data_out_c7_sel3 <= csr_rd_mux1_sel_c7[3]
    mux2_data_out_c7 <= mux_mux2_data_out_c7_dout
    mux_mux2_data_out_c7_in0 <= cat(lit(0, width: 24), csr_l2_erraddr_reg, lit(0, width: 4))
    mux_mux2_data_out_c7_in1 <= cat(lit(0, width: 62), csr_l2_errinj_reg)
    mux_mux2_data_out_c7_in2 <= lit(0, width: 64)
    mux_mux2_data_out_c7_sel0 <= csr_rd_mux1_sel_c7[0]
    mux_mux2_data_out_c7_sel1 <= csr_rd_mux1_sel_c7[1]
    csr_rd_data_c7 <= mux3_data_out_c8_dout
    mux3_data_out_c8_sel0 <= csr_rd_mux3_sel_c7[0]
    mux3_data_out_c8_sel1 <= csr_rd_mux3_sel_c7[1]
    csr_rd_data_c8 <= ff_csr_rd_data_c8_q
    ff_csr_rd_data_c8_si <= lit(0, width: 64)
    csr_l2_control_reg_0_0 <= (~csr_l2_control_reg_0_l)
    csr_l2_control_reg <= cat(
      ff_csr_l2_control_reg_dir_clr_q, ff_csr_l2_control_reg_dbg_q, ff_csr_l2_control_reg_steering_q,
      ff_csr_l2_control_reg_scb_int_q, ff_csr_l2_control_reg_2to1_q, csr_l2_control_reg_0_0
    )
    csr_l2_erren_prev_0_0 <= csr_inst_wr_data_c8[0]
    csr_l2_erren_prev_1_1 <= csr_inst_wr_data_c8[1]
    csr_l2_erren_prev_2_2 <= csr_inst_wr_data_c8[2]
    csr_l2_erren_prev <= cat(csr_l2_erren_prev_2_2, csr_l2_erren_prev_1_1, csr_l2_erren_prev_0_0)
    _csr_l2_errstate_prev_53_35_1 = ((~(csr_errstate_wr_en_c8.replicate(19) & csr_inst_wr_data_c8[53..35])) & ff_csr_l2_errstate_d1_q)
    csr_l2_errstate_prev_53_35 <= (_csr_l2_errstate_prev_53_35_1 | err_state_in)
    csr_l2_errstate_prev_59_59 <= ((diag_wr_en & csr_inst_wr_data_c8[59]) | set_async_c9)
    csr_l2_errstate_prev_60_60 <= csr_inst_wr_data_c8[60]
    csr_l2_errstate_prev_61_61 <= ((diag_wr_en & csr_inst_wr_data_c8[61]) | err_state_in_rw)
    csr_l2_errstate_prev_62_62 <= (((~(csr_errstate_wr_en_c8 & csr_inst_wr_data_c8[62])) & ff_csr_l2_errmec_d1_q) | err_state_in_mec)
    csr_l2_errstate_prev_63_63 <= (((~(csr_errstate_wr_en_c8 & csr_inst_wr_data_c8[63])) & ff_csr_l2_errmeu_d1_q) | err_state_in_meu)
    csr_l2_errstate_prev <= cat(
      csr_l2_errstate_prev_63_63, csr_l2_errstate_prev_62_62, csr_l2_errstate_prev_61_61,
      csr_l2_errstate_prev_60_60, csr_l2_errstate_prev_59_59, mux_tid_c9_dout,
      csr_l2_errstate_prev_53_35, lit(0, width: 3), synd_c9_mux2_dout
    )
    _csr_l2_errinj_prev_0_0_2 = ((arbctl_dir_wr_en_c4 & csr_l2_errinj_reg[1]) | (csr_errinj_wr_en_c8 & (~csr_inst_wr_data_c8[0])))
    csr_l2_errinj_prev_0_0 <= ((csr_l2_errinj_reg[0] | (csr_errinj_wr_en_c8 & csr_inst_wr_data_c8[0])) & (~_csr_l2_errinj_prev_0_0_2))
    csr_l2_errinj_prev_1_1 <= ((csr_l2_errinj_reg[1] | (csr_errinj_wr_en_c8 & csr_inst_wr_data_c8[1])) & (~(csr_errinj_wr_en_c8 & (~csr_inst_wr_data_c8[1]))))
    csr_l2_errinj_prev <= cat(csr_l2_errinj_prev_1_1, csr_l2_errinj_prev_0_0)
    csr_l2_errstate_reg <= cat(
      ff_csr_l2_errmeu_d1_q, ff_csr_l2_errmec_d1_q, ff_csr_l2_errrw_d1_q, lit(0, width: 1),
      ff_async_bit_q, ff_csr_l2_erritid_d1_q, ff_csr_l2_errstate_d1_q, lit(0, width: 3),
      ff_csr_l2_errsynd_d1_q
    )
    so <= lit(0, width: 1)
  end
end
