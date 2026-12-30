# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_creg.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_creg.v:41 (fixed configuration)
class CtuClspCreg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_creg"
  end

  input :physical_accelerate
  output :reg_cdiv_0
  output :reg_ddiv_0
  output :reg_jdiv_0
  output :reg_cdiv_vec, width: 15
  output :reg_ddiv_vec, width: 15
  output :reg_jdiv_vec, width: 15
  output :stretch_cnt_vec, width: 15
  output :clk_stretch_cnt_val_6
  output :clk_stretch_cnt_val_odd
  output :reg_div_cmult, width: 14
  output :reg_div_dmult, width: 10
  output :reg_div_jmult, width: 10
  output :dsync_reg_init, width: 5
  output :dsync_reg_period, width: 5
  output :dsync_reg_rx0, width: 2
  output :dsync_reg_rx1, width: 2
  output :dsync_reg_rx2, width: 2
  output :dsync_reg_tx0, width: 5
  output :dsync_reg_tx1, width: 5
  output :dsync_reg_tx2, width: 5
  output :jsync_reg_init, width: 5
  output :jsync_reg_period, width: 5
  output :jsync_reg_rx0, width: 2
  output :jsync_reg_rx1, width: 2
  output :jsync_reg_rx2, width: 2
  output :jsync_reg_tx0, width: 5
  output :jsync_reg_tx1, width: 5
  output :jsync_reg_tx2, width: 5
  output :ctu_spc_const_maskid, width: 8
  output :frq_chng_pending_jl
  output :ctu_ddr0_dll_delayctr_jl, width: 3
  output :ctu_ddr1_dll_delayctr_jl, width: 3
  output :ctu_ddr2_dll_delayctr_jl, width: 3
  output :ctu_ddr3_dll_delayctr_jl, width: 3
  output :de_dbginit_jl
  output :a_dbginit_jl
  output :clsp_ucb_rd_ack_vld
  output :clsp_ucb_rd_nack_vld
  output :clsp_ucb_thr_id_out, width: 6
  output :clsp_ucb_buf_id_out, width: 2
  output :clsp_ucb_data_out, width: 64
  output :dbgtrig_dly_cnt_val, width: 5
  output :jbus_grst_jl_l
  output :jbus_dbginit_jl_l
  output :clk_stretch_trig
  output :ctu_dll3_byp_val_jl, width: 5
  output :ctu_dll2_byp_val_jl, width: 5
  output :ctu_dll1_byp_val_jl, width: 5
  output :ctu_dll0_byp_val_jl, width: 5
  output :ctu_dll3_byp_l_jl
  output :ctu_dll2_byp_l_jl
  output :ctu_dll1_byp_l_jl
  output :ctu_dll0_byp_l_jl
  output :stop_id_vld_jl
  output :stop_id_decoded, width: 31
  output :update_clkctrl_reg_jl
  output :clkctrl_data_in_reg, width: 64
  output :rd_clkctrl_reg_jl
  input :se
  input :mask_major_id, width: 4
  input :mask_minor_id, width: 4
  input :ddr0_ctu_dll_lock
  input :ddr1_ctu_dll_lock
  input :ddr2_ctu_dll_lock
  input :ddr3_ctu_dll_lock
  input :ddr0_ctu_dll_overflow
  input :ddr1_ctu_dll_overflow
  input :ddr2_ctu_dll_overflow
  input :ddr3_ctu_dll_overflow
  input :jbus_clk
  input :rst_l
  input :io_pwron_rst_l
  input :start_clk_jl
  input :start_clk_early_jl
  input :a_grst_jl
  input :io_clk_stretch
  input :clsp_ctrl_rd_bus_cl, width: 64
  input :shadreg_div_jmult, width: 10
  input :de_grst_jsync_edge
  input :de_dbginit_jsync_edge
  input :ucb_clsp_rd_req_vld
  input :ucb_clsp_wr_req_vld
  input :ucb_clsp_addr_in, width: 40
  input :ucb_clsp_data_in, width: 64
  input :ucb_clsp_thr_id_in, width: 6
  input :ucb_clsp_buf_id_in, width: 2
  input :bypclksel
  input :jbus_mult_rst_l
  input :jtag_clsp_stop_id_vld
  input :jtag_clsp_stop_id, width: 6
  input :dll3_ctu_ctrl, width: 5
  input :dll2_ctu_ctrl, width: 5
  input :dll1_ctu_ctrl, width: 5
  input :dll0_ctu_ctrl, width: 5

  wire :normal_reg_cdiv, width: 5
  wire :normal_reg_div_cmult, width: 14
  wire :normal_reg_cdiv_vec, width: 15
  wire :normal_reg_ddiv, width: 5
  wire :normal_reg_div_dmult, width: 10
  wire :normal_reg_ddiv_vec, width: 15
  wire :normal_reg_jdiv, width: 5
  wire :normal_reg_div_jmult, width: 10
  wire :normal_reg_jdiv_vec, width: 15
  wire :normal_jsync_reg_init, width: 5
  wire :normal_jsync_reg_period, width: 5
  wire :normal_jsync_reg_tx0, width: 5
  wire :normal_jsync_reg_tx1, width: 5
  wire :normal_jsync_reg_tx2, width: 5
  wire :normal_dsync_reg_init, width: 5
  wire :normal_dsync_reg_period, width: 5
  wire :normal_dsync_reg_tx0, width: 5
  wire :normal_dsync_reg_tx1, width: 5
  wire :normal_dsync_reg_tx2, width: 5
  wire :mult_rst_l
  wire :se_bar
  wire :ucb_clsp_rd_req_vld_reg
  wire :ucb_clsp_wr_req_vld_reg
  wire :ucb_clsp_thr_id_in_reg, width: 6
  wire :ucb_clsp_buf_id_in_reg, width: 2
  wire :ucb_clsp_addr_in_reg, width: 40
  wire :ucb_clsp_data_in_reg, width: 64
  wire :ucb_clsp_addr_in_reg_nxt, width: 40
  wire :ucb_clsp_data_in_reg_nxt, width: 64
  wire :ucb_data_out_nxt, width: 64
  wire :clsp_div_sel
  wire :clsp_ctrl_sel
  wire :clsp_dbg_init_sel
  wire :clsp_dll_ctrl_sel
  wire :clsp_jsync_sel
  wire :clsp_dsync_sel
  wire :clsp_upper_addr_vld
  wire :clsp_lower_addr_vld
  wire :clsp_wr_req_nxt
  wire :clsp_wr_req_vld
  wire :clsp_wr_req_vld_d
  wire :clsp_rd_req_vld_nxt
  wire :clsp_rd_req_vld
  wire :clsp_rd_req_vld_d
  wire :clsp_rd_req_vld_1sht
  wire :rd_nack_vld_nxt
  wire :rd_nack_vld
  wire :rd_nack_vld_d
  wire :rd_nack_vld_1sht
  wire :reg_div_cmult_nxt, width: 14
  wire :reg_div_dmult_nxt, width: 10
  wire :reg_div_jmult_nxt, width: 10
  wire :frq_chng_pending_nxt
  wire :reg_jdiv_nxt, width: 5
  wire :reg_ddiv_nxt, width: 5
  wire :reg_cdiv_nxt, width: 5
  wire :reg_jdiv, width: 5
  wire :reg_ddiv, width: 5
  wire :reg_cdiv, width: 5
  wire :clsp_div_rd_vld
  wire :clsp_div_rd_bus, width: 64
  wire :clsp_ctrl_rd_bus, width: 64
  wire :dbgtrig_dly_cnt_val_nxt, width: 5
  wire :clk_stretch_cnt_val_6_nxt
  wire :clk_stretch_cnt_val, width: 5
  wire :clk_stretch_cnt_val_nxt, width: 5
  wire :clsp_ddr3_dll_delayctr_jl, width: 3
  wire :clsp_ddr3_dll_delay_nxt, width: 3
  wire :clsp_ddr2_dll_delayctr_jl, width: 3
  wire :clsp_ddr2_dll_delay_nxt, width: 3
  wire :clsp_ddr1_dll_delayctr_jl, width: 3
  wire :clsp_ddr1_dll_delay_nxt, width: 3
  wire :clsp_ddr0_dll_delayctr_jl, width: 3
  wire :clsp_ddr0_dll_delay_nxt, width: 3
  wire :ddr0_dll_lock_jl
  wire :ddr1_dll_lock_jl
  wire :ddr2_dll_lock_jl
  wire :ddr3_dll_lock_jl
  wire :ddr0_dll_overflow_jl
  wire :ddr1_dll_overflow_jl
  wire :ddr2_dll_overflow_jl
  wire :ddr3_dll_overflow_jl
  wire :ddr0_dll_lock_nxt
  wire :ddr1_dll_lock_nxt
  wire :ddr2_dll_lock_nxt
  wire :ddr3_dll_lock_nxt
  wire :ddr0_dll_overflow_nxt
  wire :ddr1_dll_overflow_nxt
  wire :ddr2_dll_overflow_nxt
  wire :ddr3_dll_overflow_nxt
  wire :ddr0_dll_lock
  wire :ddr1_dll_lock
  wire :ddr2_dll_lock
  wire :ddr3_dll_lock
  wire :ddr0_dll_overflow
  wire :ddr1_dll_overflow
  wire :ddr2_dll_overflow
  wire :ddr3_dll_overflow
  wire :clsp_dll_ctrl_rd_vld
  wire :clsp_dll_ctrl_rd_bus, width: 64
  wire :jsync_reg_rx2_nxt, width: 2
  wire :jsync_reg_rx1_nxt, width: 2
  wire :jsync_reg_rx0_nxt, width: 2
  wire :jsync_reg_tx2_nxt, width: 5
  wire :jsync_reg_tx1_nxt, width: 5
  wire :jsync_reg_tx0_nxt, width: 5
  wire :jsync_reg_period_nxt, width: 5
  wire :jsync_reg_init_nxt, width: 5
  wire :clsp_jsync_rd_vld
  wire :clsp_jsync_rd_bus, width: 64
  wire :dsync_reg_rx2_nxt, width: 2
  wire :dsync_reg_rx1_nxt, width: 2
  wire :dsync_reg_rx0_nxt, width: 2
  wire :dsync_reg_tx2_nxt, width: 5
  wire :dsync_reg_tx1_nxt, width: 5
  wire :dsync_reg_tx0_nxt, width: 5
  wire :dsync_reg_period_nxt, width: 5
  wire :dsync_reg_init_nxt, width: 5
  wire :clsp_dsync_rd_vld
  wire :clsp_dsync_rd_bus, width: 64
  wire :data_out, width: 64
  wire :ucb_data_out, width: 64
  wire :ucb_rd_ack_vld
  wire :dbginit_1sht
  wire :dbg_init_cnt_plus1, width: 5
  wire :dbg_init_cnt_nxt, width: 5
  wire :dbg_init_cnt, width: 5
  wire :dbg_init_cnt_dn
  wire :de_dbginit_jl_nxt
  wire :a_dbginit_jl_nxt
  wire :jbus_grst_jl_l_nxt
  wire :jbus_dbginit_jl_l_nxt
  wire :rd_clkctrl_reg_nxt
  wire :update_clkctrl_reg_nxt
  wire :lcm_cnt_minus_1, width: 10
  wire :lcm_cnt_nxt, width: 10
  wire :lcm_cnt, width: 10
  wire :lcm_cnt_zero
  wire :cnt_ld
  wire :grst_en_window_nxt
  wire :grst_en_window
  wire :dbginit_en_window
  wire :dbginit_en_window_nxt
  wire :dbginit_rd_vld_window_nxt
  wire :dbginit_rd_vld_window
  wire :dbginit_rd_vld
  wire :ucb_rd_ack_vld_nxt
  wire :ucb_clsp_thr_id_in_nxt, width: 6
  wire :ucb_clsp_buf_id_in_nxt, width: 2
  wire :cdiv_vec_nxt, width: 15
  wire :jdiv_vec_nxt, width: 15
  wire :ddiv_vec_nxt, width: 15
  wire :stretch_cnt_vec_nxt, width: 15
  wire :new_id_nxt, width: 6
  wire :new_id, width: 6
  wire :jtag_clsp_stop_id_decoded, width: 31
  wire :jtag_clsp_stop_id_vld_jl
  wire :jtag_clsp_stop_id_vld_jl_dly_l
  wire :jtag_clsp_stop_id_vld_1sht
  wire :stop_id_vld_dly
  wire :clsp_dll_byp_sel
  wire :ctu_dll3_byp_l_nxt
  wire :ctu_dll2_byp_l_nxt
  wire :ctu_dll1_byp_l_nxt
  wire :ctu_dll0_byp_l_nxt
  wire :ctu_dll3_byp_val_nxt, width: 5
  wire :ctu_dll2_byp_val_nxt, width: 5
  wire :ctu_dll1_byp_val_nxt, width: 5
  wire :ctu_dll0_byp_val_nxt, width: 5
  wire :clsp_dll_byp_rd_vld
  wire :clsp_dll_byp_rd_bus, width: 64
  wire :dll3_ctu_ctrl_jl, width: 5
  wire :dll2_ctu_ctrl_jl, width: 5
  wire :dll1_ctu_ctrl_jl, width: 5
  wire :dll0_ctu_ctrl_jl, width: 5
  wire :manufacture_code, width: 16
  wire :impl_code, width: 16
  wire :mask_id, width: 8
  wire :max_glb_reg, width: 3
  wire :max_trap_level, width: 8
  wire :max_cwp, width: 5
  wire :clsp_version_rd_bus, width: 64
  wire :clsp_version_sel
  wire :clsp_version_rd_vld
  wire :bypclksel_sync
  wire :stretch_cnt_vec_pre, width: 15
  wire :rd_clkctrl_reg_dly
  wire :clsp_ctrl_rd_vld
  wire :u_clk_stretch_trig_din
  wire :u_reg_cdiv_4_3_ff_din, width: 2
  wire :u_reg_cdiv_4_3_ff_q, width: 2
  wire :u_reg_cdiv_2_ff_din
  wire :u_reg_cdiv_2_ff_q
  wire :u_reg_cdiv_1_0_ff_din, width: 2
  wire :u_reg_cdiv_1_0_ff_q, width: 2
  wire :u_reg_div_cmult_13_6_ff_din, width: 8
  wire :u_reg_div_cmult_13_6_ff_q, width: 8
  wire :u_reg_div_cmult_5_ff_din
  wire :u_reg_div_cmult_5_ff_q
  wire :u_reg_div_cmult_4_0_ff_din, width: 5
  wire :u_reg_div_cmult_4_0_ff_q, width: 5
  wire :u_reg_div_dmult_9_4_ff_din, width: 6
  wire :u_reg_div_dmult_9_4_ff_q, width: 6
  wire :u_reg_div_dmult_3_ff_din
  wire :u_reg_div_dmult_3_ff_q
  wire :u_reg_div_dmult_2_0_ff_din, width: 3
  wire :u_reg_div_dmult_2_0_ff_q, width: 3
  wire :u_reg_div_jmult_9_4_ff_din, width: 6
  wire :u_reg_div_jmult_9_4_ff_q, width: 6
  wire :u_reg_div_jmult_3_ff_din
  wire :u_reg_div_jmult_3_ff_q
  wire :u_reg_div_jmult_2_0_ff_din, width: 3
  wire :u_reg_div_jmult_2_0_ff_q, width: 3
  wire :u_reg_jdiv_4_ff_din
  wire :u_reg_jdiv_4_ff_q
  wire :u_reg_jdiv_3_0_ff_din, width: 4
  wire :u_reg_jdiv_3_0_ff_q, width: 4
  wire :u_reg_ddiv_4_ff_din
  wire :u_reg_ddiv_4_ff_q
  wire :u_reg_ddiv_3_0_ff_din, width: 4
  wire :u_reg_ddiv_3_0_ff_q, width: 4
  wire :u_clk_stretch_cnt_val_4_2_ff_din, width: 3
  wire :u_clk_stretch_cnt_val_4_2_ff_q, width: 3
  wire :u_clk_stretch_cnt_val_1_ff_din
  wire :u_clk_stretch_cnt_val_1_ff_q
  wire :u_clk_stretch_cnt_val_0_ff_din
  wire :u_clk_stretch_cnt_val_0_ff_q
  wire :u_clsp_ddr3_dll_delay_2_ff_din
  wire :u_clsp_ddr3_dll_delay_2_ff_q
  wire :u_clsp_ddr3_dll_delay_1_0_ff_din, width: 2
  wire :u_clsp_ddr3_dll_delay_1_0_ff_q, width: 2
  wire :u_clsp_ddr2_dll_delay_2_ff_din
  wire :u_clsp_ddr2_dll_delay_2_ff_q
  wire :u_clsp_ddr2_dll_delay_1_0_ff_din, width: 2
  wire :u_clsp_ddr2_dll_delay_1_0_ff_q, width: 2
  wire :u_clsp_ddr1_dll_delay_2_ff_din
  wire :u_clsp_ddr1_dll_delay_2_ff_q
  wire :u_clsp_ddr1_dll_delay_1_0_ff_din, width: 2
  wire :u_clsp_ddr1_dll_delay_1_0_ff_q, width: 2
  wire :u_clsp_ddr0_dll_delay_2_ff_din
  wire :u_clsp_ddr0_dll_delay_2_ff_q
  wire :u_clsp_ddr0_dll_delay_1_0_ff_din, width: 2
  wire :u_clsp_ddr0_dll_delay_1_0_ff_q, width: 2
  wire :u_jsync_reg_rx2_1_ff_din
  wire :u_jsync_reg_rx2_1_ff_q
  wire :u_jsync_reg_rx2_0_ff_din
  wire :u_jsync_reg_rx2_0_ff_q
  wire :u_jsync_reg_tx2_4_0_ff_q, width: 5
  wire :u_jsync_reg_rx1_1_ff_din
  wire :u_jsync_reg_rx1_1_ff_q
  wire :u_jsync_reg_rx1_0_ff_din
  wire :u_jsync_reg_rx1_0_ff_q
  wire :u_jsync_reg_tx1_4_0_ff_q, width: 5
  wire :u_jsync_reg_rx0_1_ff_din
  wire :u_jsync_reg_rx0_1_ff_q
  wire :u_jsync_reg_rx0_0_ff_din
  wire :u_jsync_reg_rx0_0_ff_q
  wire :u_jsync_reg_tx0_4_0_ff_q, width: 5
  wire :u_jsync_reg_4_3_init_din, width: 3
  wire :u_jsync_reg_4_3_init_q, width: 3
  wire :u_jsync_reg_2_1_init_din
  wire :u_jsync_reg_2_1_init_q
  wire :u_jsync_reg_0_init_din
  wire :u_jsync_reg_0_init_q
  wire :u_jsync_reg_4_2_period_din, width: 3
  wire :u_jsync_reg_4_2_period_q, width: 3
  wire :u_jsync_reg_1_0_period_din, width: 2
  wire :u_jsync_reg_1_0_period_q, width: 2
  wire :u_dsync_reg_rx2_1_ff_din
  wire :u_dsync_reg_rx2_1_ff_q
  wire :u_dsync_reg_rx2_0_ff_din
  wire :u_dsync_reg_rx2_0_ff_q
  wire :u_dsync_reg_tx2_4_0_ff_q, width: 5
  wire :u_dsync_reg_rx1_1_ff_din
  wire :u_dsync_reg_rx1_1_ff_q
  wire :u_dsync_reg_rx1_0_ff_din
  wire :u_dsync_reg_rx1_0_ff_q
  wire :u_dsync_reg_tx1_4_0_ff_q, width: 5
  wire :u_dsync_reg_rx0_1_ff_din
  wire :u_dsync_reg_rx0_1_ff_q
  wire :u_dsync_reg_rx0_0_ff_din
  wire :u_dsync_reg_rx0_0_ff_q
  wire :u_dsync_reg_tx0_4_0_ff_q, width: 5
  wire :u_dsync_reg_4_2_init_din, width: 3
  wire :u_dsync_reg_4_2_init_q, width: 3
  wire :u_dsync_reg_1_init_din
  wire :u_dsync_reg_1_init_q
  wire :u_dsync_reg_0_init_din
  wire :u_dsync_reg_0_init_q
  wire :u_dsync_reg_4_2_period_din, width: 3
  wire :u_dsync_reg_4_2_period_q, width: 3
  wire :u_dsync_reg_1_0_period_din, width: 2
  wire :u_dsync_reg_1_0_period_q, width: 2
  wire :u_ucb_data_out_ff_q, width: 64
  wire :u_cdiv_vec_14_10_din, width: 5
  wire :u_cdiv_vec_14_10_q, width: 5
  wire :u_cdiv_vec_9_din
  wire :u_cdiv_vec_9_q
  wire :u_cdiv_vec_8_din
  wire :u_cdiv_vec_8_q
  wire :u_cdiv_vec_7_din
  wire :u_cdiv_vec_7_q
  wire :u_cdiv_vec_6_4_din, width: 3
  wire :u_cdiv_vec_6_4_q, width: 3
  wire :u_cdiv_vec_3_din
  wire :u_cdiv_vec_3_q
  wire :u_cdiv_vec_2_0_din, width: 3
  wire :u_cdiv_vec_2_0_q, width: 3
  wire :u_jdiv_vec_14_din
  wire :u_jdiv_vec_14_q
  wire :u_jdiv_vec_13_12_din, width: 2
  wire :u_jdiv_vec_13_12_q, width: 2
  wire :u_jdiv_vec_11_10_din, width: 2
  wire :u_jdiv_vec_11_10_q, width: 2
  wire :u_jdiv_vec_9_din
  wire :u_jdiv_vec_9_q
  wire :u_jdiv_vec_8_6_din, width: 3
  wire :u_jdiv_vec_8_6_q, width: 3
  wire :u_jdiv_vec_5_din
  wire :u_jdiv_vec_5_q
  wire :u_jdiv_vec_4_2_din, width: 3
  wire :u_jdiv_vec_4_2_q, width: 3
  wire :u_jdiv_vec_1_din
  wire :u_jdiv_vec_1_q
  wire :u_jdiv_vec_0_din
  wire :u_jdiv_vec_0_q
  wire :u_ddiv_vec_14_din
  wire :u_ddiv_vec_14_q
  wire :u_ddiv_vec_13_12_din, width: 2
  wire :u_ddiv_vec_13_12_q, width: 2
  wire :u_ddiv_vec_11_10_din, width: 2
  wire :u_ddiv_vec_11_10_q, width: 2
  wire :u_ddiv_vec_9_din
  wire :u_ddiv_vec_9_q
  wire :u_ddiv_vec_8_6_din, width: 3
  wire :u_ddiv_vec_8_6_q, width: 3
  wire :u_ddiv_vec_5_din
  wire :u_ddiv_vec_5_q
  wire :u_ddiv_vec_4_2_din, width: 3
  wire :u_ddiv_vec_4_2_q, width: 3
  wire :u_ddiv_vec_1_din
  wire :u_ddiv_vec_1_q
  wire :u_ddiv_vec_0_din
  wire :u_ddiv_vec_0_q
  wire :u_stretch_cnt_vec_14_10_din, width: 5
  wire :u_stretch_cnt_vec_14_10_q, width: 5
  wire :u_stretch_cnt_vec_9_din
  wire :u_stretch_cnt_vec_9_q
  wire :u_stretch_cnt_vec_8_2_din, width: 7
  wire :u_stretch_cnt_vec_8_2_q, width: 7
  wire :u_stretch_cnt_vec_1_0_din, width: 2
  wire :u_stretch_cnt_vec_1_0_q, width: 2
  wire :u_cnt_ld_din
  wire :u_jtag_clsp_stop_id_vld_dly_din

  instance :u_dll0_ctu_ctrl, CtuSynchronizer
  port [:u_dll0_ctu_ctrl, :syncdata] => :dll0_ctu_ctrl_jl
  port :jbus_clk => [:u_dll0_ctu_ctrl, :clk]
  port :dll0_ctu_ctrl => [:u_dll0_ctu_ctrl, :presyncdata]

  instance :u_dll1_ctu_ctrl, CtuSynchronizer
  port [:u_dll1_ctu_ctrl, :syncdata] => :dll1_ctu_ctrl_jl
  port :jbus_clk => [:u_dll1_ctu_ctrl, :clk]
  port :dll1_ctu_ctrl => [:u_dll1_ctu_ctrl, :presyncdata]

  instance :u_dll2_ctu_ctrl, CtuSynchronizer
  port [:u_dll2_ctu_ctrl, :syncdata] => :dll2_ctu_ctrl_jl
  port :jbus_clk => [:u_dll2_ctu_ctrl, :clk]
  port :dll2_ctu_ctrl => [:u_dll2_ctu_ctrl, :presyncdata]

  instance :u_dll3_ctu_ctrl, CtuSynchronizer
  port [:u_dll3_ctu_ctrl, :syncdata] => :dll3_ctu_ctrl_jl
  port :jbus_clk => [:u_dll3_ctu_ctrl, :clk]
  port :dll3_ctu_ctrl => [:u_dll3_ctu_ctrl, :presyncdata]

  instance :u_ddr0_ctu_dll_lock, CtuSynchronizer177
  port [:u_ddr0_ctu_dll_lock, :syncdata] => :ddr0_dll_lock_jl
  port :jbus_clk => [:u_ddr0_ctu_dll_lock, :clk]
  port :ddr0_ctu_dll_lock => [:u_ddr0_ctu_dll_lock, :presyncdata]

  instance :u_ddr1_ctu_dll_lock, CtuSynchronizer177
  port [:u_ddr1_ctu_dll_lock, :syncdata] => :ddr1_dll_lock_jl
  port :jbus_clk => [:u_ddr1_ctu_dll_lock, :clk]
  port :ddr1_ctu_dll_lock => [:u_ddr1_ctu_dll_lock, :presyncdata]

  instance :u_ddr2_ctu_dll_lock, CtuSynchronizer177
  port [:u_ddr2_ctu_dll_lock, :syncdata] => :ddr2_dll_lock_jl
  port :jbus_clk => [:u_ddr2_ctu_dll_lock, :clk]
  port :ddr2_ctu_dll_lock => [:u_ddr2_ctu_dll_lock, :presyncdata]

  instance :u_ddr3_ctu_dll_lock, CtuSynchronizer177
  port [:u_ddr3_ctu_dll_lock, :syncdata] => :ddr3_dll_lock_jl
  port :jbus_clk => [:u_ddr3_ctu_dll_lock, :clk]
  port :ddr3_ctu_dll_lock => [:u_ddr3_ctu_dll_lock, :presyncdata]

  instance :u_ddr0_ctu_dll_overflow, CtuSynchronizer177
  port [:u_ddr0_ctu_dll_overflow, :syncdata] => :ddr0_dll_overflow_jl
  port :jbus_clk => [:u_ddr0_ctu_dll_overflow, :clk]
  port :ddr0_ctu_dll_overflow => [:u_ddr0_ctu_dll_overflow, :presyncdata]

  instance :u_ddr1_ctu_dll_overflow, CtuSynchronizer177
  port [:u_ddr1_ctu_dll_overflow, :syncdata] => :ddr1_dll_overflow_jl
  port :jbus_clk => [:u_ddr1_ctu_dll_overflow, :clk]
  port :ddr1_ctu_dll_overflow => [:u_ddr1_ctu_dll_overflow, :presyncdata]

  instance :u_ddr2_ctu_dll_overflow, CtuSynchronizer177
  port [:u_ddr2_ctu_dll_overflow, :syncdata] => :ddr2_dll_overflow_jl
  port :jbus_clk => [:u_ddr2_ctu_dll_overflow, :clk]
  port :ddr2_ctu_dll_overflow => [:u_ddr2_ctu_dll_overflow, :presyncdata]

  instance :u_ddr3_ctu_dll_overflow, CtuSynchronizer177
  port [:u_ddr3_ctu_dll_overflow, :syncdata] => :ddr3_dll_overflow_jl
  port :jbus_clk => [:u_ddr3_ctu_dll_overflow, :clk]
  port :ddr3_ctu_dll_overflow => [:u_ddr3_ctu_dll_overflow, :presyncdata]

  instance :u_jtag_clsp_stop_id_vld, CtuSynchronizer177
  port [:u_jtag_clsp_stop_id_vld, :syncdata] => :jtag_clsp_stop_id_vld_jl
  port :jbus_clk => [:u_jtag_clsp_stop_id_vld, :clk]
  port :jtag_clsp_stop_id_vld => [:u_jtag_clsp_stop_id_vld, :presyncdata]

  instance :u_bypclksel, CtuSynchronizer177
  port [:u_bypclksel, :syncdata] => :bypclksel_sync
  port :jbus_clk => [:u_bypclksel, :clk]
  port :bypclksel => [:u_bypclksel, :presyncdata]

  instance :u_clk_stretch_trig, DffrlAsyncNs, SIZE: 1
  port :u_clk_stretch_trig_din => [:u_clk_stretch_trig, :din]
  port :jbus_clk => [:u_clk_stretch_trig, :clk]
  port :io_pwron_rst_l => [:u_clk_stretch_trig, :rst_l]
  port [:u_clk_stretch_trig, :q] => :clk_stretch_trig

  instance :u_ucb_clsp_thr_id_in, DffrlAsyncNs178, SIZE: 6
  port :ucb_clsp_thr_id_in_nxt => [:u_ucb_clsp_thr_id_in, :din]
  port :jbus_clk => [:u_ucb_clsp_thr_id_in, :clk]
  port :io_pwron_rst_l => [:u_ucb_clsp_thr_id_in, :rst_l]
  port [:u_ucb_clsp_thr_id_in, :q] => :ucb_clsp_thr_id_in_reg

  instance :u_ucb_clsp_buf_id_in_reg, DffrlAsyncNs40, SIZE: 2
  port :ucb_clsp_buf_id_in_nxt => [:u_ucb_clsp_buf_id_in_reg, :din]
  port :jbus_clk => [:u_ucb_clsp_buf_id_in_reg, :clk]
  port :io_pwron_rst_l => [:u_ucb_clsp_buf_id_in_reg, :rst_l]
  port [:u_ucb_clsp_buf_id_in_reg, :q] => :ucb_clsp_buf_id_in_reg

  instance :u_ucb_clsp_rd_req_vld_tmp, DffrlAsyncNs, SIZE: 1
  port :ucb_clsp_rd_req_vld => [:u_ucb_clsp_rd_req_vld_tmp, :din]
  port :jbus_clk => [:u_ucb_clsp_rd_req_vld_tmp, :clk]
  port :io_pwron_rst_l => [:u_ucb_clsp_rd_req_vld_tmp, :rst_l]
  port [:u_ucb_clsp_rd_req_vld_tmp, :q] => :ucb_clsp_rd_req_vld_reg

  instance :u_ucb_clsp_data_in_tmp, DffrlAsyncNs179, SIZE: 64
  port :ucb_clsp_data_in_reg_nxt => [:u_ucb_clsp_data_in_tmp, :din]
  port :jbus_clk => [:u_ucb_clsp_data_in_tmp, :clk]
  port :io_pwron_rst_l => [:u_ucb_clsp_data_in_tmp, :rst_l]
  port [:u_ucb_clsp_data_in_tmp, :q] => :ucb_clsp_data_in_reg

  instance :u_ucb_clsp_addr_in_tmp, DffrlAsyncNs180, SIZE: 40
  port :ucb_clsp_addr_in_reg_nxt => [:u_ucb_clsp_addr_in_tmp, :din]
  port :jbus_clk => [:u_ucb_clsp_addr_in_tmp, :clk]
  port :io_pwron_rst_l => [:u_ucb_clsp_addr_in_tmp, :rst_l]
  port [:u_ucb_clsp_addr_in_tmp, :q] => :ucb_clsp_addr_in_reg

  instance :u_ucb_clsp_wr_req_vld_reg, DffrlAsyncNs, SIZE: 1
  port :ucb_clsp_wr_req_vld => [:u_ucb_clsp_wr_req_vld_reg, :din]
  port :jbus_clk => [:u_ucb_clsp_wr_req_vld_reg, :clk]
  port :io_pwron_rst_l => [:u_ucb_clsp_wr_req_vld_reg, :rst_l]
  port [:u_ucb_clsp_wr_req_vld_reg, :q] => :ucb_clsp_wr_req_vld_reg

  instance :u_clsp_wr_req_vld_ff, DffrlAsyncNs, SIZE: 1
  port :clsp_wr_req_nxt => [:u_clsp_wr_req_vld_ff, :din]
  port :jbus_clk => [:u_clsp_wr_req_vld_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_wr_req_vld_ff, :rst_l]
  port [:u_clsp_wr_req_vld_ff, :q] => :clsp_wr_req_vld

  instance :u_clsp_wr_req_vld_d, DffNs, SIZE: 1
  port :clsp_wr_req_vld => [:u_clsp_wr_req_vld_d, :din]
  port :jbus_clk => [:u_clsp_wr_req_vld_d, :clk]
  port [:u_clsp_wr_req_vld_d, :q] => :clsp_wr_req_vld_d

  instance :u_clsp_rd_req_vld_ff, DffrlAsyncNs, SIZE: 1
  port :clsp_rd_req_vld_nxt => [:u_clsp_rd_req_vld_ff, :din]
  port :jbus_clk => [:u_clsp_rd_req_vld_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_rd_req_vld_ff, :rst_l]
  port [:u_clsp_rd_req_vld_ff, :q] => :clsp_rd_req_vld

  instance :u_clsp_rd_req_vld_d_ff, DffrlAsyncNs, SIZE: 1
  port :clsp_rd_req_vld => [:u_clsp_rd_req_vld_d_ff, :din]
  port :jbus_clk => [:u_clsp_rd_req_vld_d_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_rd_req_vld_d_ff, :rst_l]
  port [:u_clsp_rd_req_vld_d_ff, :q] => :clsp_rd_req_vld_d

  instance :u_clsp_rd_nack_vld_ff, DffrlAsyncNs, SIZE: 1
  port :rd_nack_vld_nxt => [:u_clsp_rd_nack_vld_ff, :din]
  port :jbus_clk => [:u_clsp_rd_nack_vld_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_rd_nack_vld_ff, :rst_l]
  port [:u_clsp_rd_nack_vld_ff, :q] => :rd_nack_vld

  instance :u_clsp_rd_nack_vld_d_ff, DffrlAsyncNs, SIZE: 1
  port :rd_nack_vld => [:u_clsp_rd_nack_vld_d_ff, :din]
  port :jbus_clk => [:u_clsp_rd_nack_vld_d_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_rd_nack_vld_d_ff, :rst_l]
  port [:u_clsp_rd_nack_vld_d_ff, :q] => :rd_nack_vld_d

  instance :u_frq_chng_pending_jl_ff, DffrlAsyncNs, SIZE: 1
  port :frq_chng_pending_nxt => [:u_frq_chng_pending_jl_ff, :din]
  port :jbus_clk => [:u_frq_chng_pending_jl_ff, :clk]
  port :io_pwron_rst_l => [:u_frq_chng_pending_jl_ff, :rst_l]
  port [:u_frq_chng_pending_jl_ff, :q] => :frq_chng_pending_jl

  instance :u_reg_cdiv_4_3_ff, DffrlAsyncNs40, SIZE: 2
  port :u_reg_cdiv_4_3_ff_din => [:u_reg_cdiv_4_3_ff, :din]
  port :jbus_clk => [:u_reg_cdiv_4_3_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_cdiv_4_3_ff, :rst_l]
  port [:u_reg_cdiv_4_3_ff, :q] => :u_reg_cdiv_4_3_ff_q

  instance :u_reg_cdiv_2_ff, DffslAsyncNs169, SIZE: 1
  port :u_reg_cdiv_2_ff_din => [:u_reg_cdiv_2_ff, :din]
  port :jbus_clk => [:u_reg_cdiv_2_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_cdiv_2_ff, :set_l]
  port [:u_reg_cdiv_2_ff, :q] => :u_reg_cdiv_2_ff_q

  instance :u_reg_cdiv_1_0_ff, DffrlAsyncNs40, SIZE: 2
  port :u_reg_cdiv_1_0_ff_din => [:u_reg_cdiv_1_0_ff, :din]
  port :jbus_clk => [:u_reg_cdiv_1_0_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_cdiv_1_0_ff, :rst_l]
  port [:u_reg_cdiv_1_0_ff, :q] => :u_reg_cdiv_1_0_ff_q

  instance :u_reg_div_cmult_13_6_ff, DffrlAsyncNs181, SIZE: 8
  port :u_reg_div_cmult_13_6_ff_din => [:u_reg_div_cmult_13_6_ff, :din]
  port :jbus_clk => [:u_reg_div_cmult_13_6_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_div_cmult_13_6_ff, :rst_l]
  port [:u_reg_div_cmult_13_6_ff, :q] => :u_reg_div_cmult_13_6_ff_q

  instance :u_reg_div_cmult_5_ff, DffslAsyncNs169, SIZE: 1
  port :u_reg_div_cmult_5_ff_din => [:u_reg_div_cmult_5_ff, :din]
  port :jbus_clk => [:u_reg_div_cmult_5_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_div_cmult_5_ff, :set_l]
  port [:u_reg_div_cmult_5_ff, :q] => :u_reg_div_cmult_5_ff_q

  instance :u_reg_div_cmult_4_0_ff, DffrlAsyncNs33, SIZE: 5
  port :u_reg_div_cmult_4_0_ff_din => [:u_reg_div_cmult_4_0_ff, :din]
  port :jbus_clk => [:u_reg_div_cmult_4_0_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_div_cmult_4_0_ff, :rst_l]
  port [:u_reg_div_cmult_4_0_ff, :q] => :u_reg_div_cmult_4_0_ff_q

  instance :u_reg_div_dmult_9_4_ff, DffrlAsyncNs178, SIZE: 6
  port :u_reg_div_dmult_9_4_ff_din => [:u_reg_div_dmult_9_4_ff, :din]
  port :jbus_clk => [:u_reg_div_dmult_9_4_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_div_dmult_9_4_ff, :rst_l]
  port [:u_reg_div_dmult_9_4_ff, :q] => :u_reg_div_dmult_9_4_ff_q

  instance :u_reg_div_dmult_3_ff, DffslAsyncNs169, SIZE: 1
  port :u_reg_div_dmult_3_ff_din => [:u_reg_div_dmult_3_ff, :din]
  port :jbus_clk => [:u_reg_div_dmult_3_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_div_dmult_3_ff, :set_l]
  port [:u_reg_div_dmult_3_ff, :q] => :u_reg_div_dmult_3_ff_q

  instance :u_reg_div_dmult_2_0_ff, DffrlAsyncNs8, SIZE: 3
  port :u_reg_div_dmult_2_0_ff_din => [:u_reg_div_dmult_2_0_ff, :din]
  port :jbus_clk => [:u_reg_div_dmult_2_0_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_div_dmult_2_0_ff, :rst_l]
  port [:u_reg_div_dmult_2_0_ff, :q] => :u_reg_div_dmult_2_0_ff_q

  instance :u_reg_div_jmult_9_4_ff, DffrlAsyncNs178, SIZE: 6
  port :u_reg_div_jmult_9_4_ff_din => [:u_reg_div_jmult_9_4_ff, :din]
  port :jbus_clk => [:u_reg_div_jmult_9_4_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_div_jmult_9_4_ff, :rst_l]
  port [:u_reg_div_jmult_9_4_ff, :q] => :u_reg_div_jmult_9_4_ff_q

  instance :u_reg_div_jmult_3_ff, DffslAsyncNs169, SIZE: 1
  port :u_reg_div_jmult_3_ff_din => [:u_reg_div_jmult_3_ff, :din]
  port :jbus_clk => [:u_reg_div_jmult_3_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_div_jmult_3_ff, :set_l]
  port [:u_reg_div_jmult_3_ff, :q] => :u_reg_div_jmult_3_ff_q

  instance :u_reg_div_jmult_2_0_ff, DffrlAsyncNs8, SIZE: 3
  port :u_reg_div_jmult_2_0_ff_din => [:u_reg_div_jmult_2_0_ff, :din]
  port :jbus_clk => [:u_reg_div_jmult_2_0_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_div_jmult_2_0_ff, :rst_l]
  port [:u_reg_div_jmult_2_0_ff, :q] => :u_reg_div_jmult_2_0_ff_q

  instance :u_reg_jdiv_4_ff, DffslAsyncNs169, SIZE: 1
  port :u_reg_jdiv_4_ff_din => [:u_reg_jdiv_4_ff, :din]
  port :jbus_clk => [:u_reg_jdiv_4_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_jdiv_4_ff, :set_l]
  port [:u_reg_jdiv_4_ff, :q] => :u_reg_jdiv_4_ff_q

  instance :u_reg_jdiv_3_0_ff, DffrlAsyncNs182, SIZE: 4
  port :u_reg_jdiv_3_0_ff_din => [:u_reg_jdiv_3_0_ff, :din]
  port :jbus_clk => [:u_reg_jdiv_3_0_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_jdiv_3_0_ff, :rst_l]
  port [:u_reg_jdiv_3_0_ff, :q] => :u_reg_jdiv_3_0_ff_q

  instance :u_reg_ddiv_4_ff, DffslAsyncNs169, SIZE: 1
  port :u_reg_ddiv_4_ff_din => [:u_reg_ddiv_4_ff, :din]
  port :jbus_clk => [:u_reg_ddiv_4_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_ddiv_4_ff, :set_l]
  port [:u_reg_ddiv_4_ff, :q] => :u_reg_ddiv_4_ff_q

  instance :u_reg_ddiv_3_0_ff, DffrlAsyncNs182, SIZE: 4
  port :u_reg_ddiv_3_0_ff_din => [:u_reg_ddiv_3_0_ff, :din]
  port :jbus_clk => [:u_reg_ddiv_3_0_ff, :clk]
  port :io_pwron_rst_l => [:u_reg_ddiv_3_0_ff, :rst_l]
  port [:u_reg_ddiv_3_0_ff, :q] => :u_reg_ddiv_3_0_ff_q

  instance :u_update_clkctrl_reg, DffrlAsyncNs, SIZE: 1
  port :update_clkctrl_reg_nxt => [:u_update_clkctrl_reg, :din]
  port :jbus_clk => [:u_update_clkctrl_reg, :clk]
  port :io_pwron_rst_l => [:u_update_clkctrl_reg, :rst_l]
  port [:u_update_clkctrl_reg, :q] => :update_clkctrl_reg_jl

  instance :u_rd_ucb_clsp_data_in_reg, DffeNs57, SIZE: 64
  port :ucb_clsp_data_in_reg => [:u_rd_ucb_clsp_data_in_reg, :din]
  port :update_clkctrl_reg_nxt => [:u_rd_ucb_clsp_data_in_reg, :en]
  port :jbus_clk => [:u_rd_ucb_clsp_data_in_reg, :clk]
  port [:u_rd_ucb_clsp_data_in_reg, :q] => :clkctrl_data_in_reg

  instance :u_rd_clkctrl_reg, DffrlAsyncNs, SIZE: 1
  port :rd_clkctrl_reg_nxt => [:u_rd_clkctrl_reg, :din]
  port :jbus_clk => [:u_rd_clkctrl_reg, :clk]
  port :io_pwron_rst_l => [:u_rd_clkctrl_reg, :rst_l]
  port [:u_rd_clkctrl_reg, :q] => :rd_clkctrl_reg_jl

  instance :u_rd_clkctrl_reg_dly, DffrlAsyncNs, SIZE: 1
  port :rd_clkctrl_reg_jl => [:u_rd_clkctrl_reg_dly, :din]
  port :jbus_clk => [:u_rd_clkctrl_reg_dly, :clk]
  port :io_pwron_rst_l => [:u_rd_clkctrl_reg_dly, :rst_l]
  port [:u_rd_clkctrl_reg_dly, :q] => :rd_clkctrl_reg_dly

  instance :u_clsp_ctrl_rd_vld, DffrlAsyncNs, SIZE: 1
  port :rd_clkctrl_reg_dly => [:u_clsp_ctrl_rd_vld, :din]
  port :jbus_clk => [:u_clsp_ctrl_rd_vld, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_rd_vld, :rst_l]
  port [:u_clsp_ctrl_rd_vld, :q] => :clsp_ctrl_rd_vld

  instance :u_dbg_init_cnt, DffrlAsyncNs33, SIZE: 5
  port :dbg_init_cnt_nxt => [:u_dbg_init_cnt, :din]
  port :jbus_clk => [:u_dbg_init_cnt, :clk]
  port :io_pwron_rst_l => [:u_dbg_init_cnt, :rst_l]
  port [:u_dbg_init_cnt, :q] => :dbg_init_cnt

  instance :u_dbginit_rd_vld_window, DffrlAsyncNs, SIZE: 1
  port :dbginit_rd_vld_window_nxt => [:u_dbginit_rd_vld_window, :din]
  port :jbus_clk => [:u_dbginit_rd_vld_window, :clk]
  port :io_pwron_rst_l => [:u_dbginit_rd_vld_window, :rst_l]
  port [:u_dbginit_rd_vld_window, :q] => :dbginit_rd_vld_window

  instance :u_de_dbginit_jl, DffrlAsyncNs, SIZE: 1
  port :de_dbginit_jl_nxt => [:u_de_dbginit_jl, :din]
  port :jbus_clk => [:u_de_dbginit_jl, :clk]
  port :io_pwron_rst_l => [:u_de_dbginit_jl, :rst_l]
  port [:u_de_dbginit_jl, :q] => :de_dbginit_jl

  instance :u_a_dbginit_jl, DffrlAsyncNs, SIZE: 1
  port :a_dbginit_jl_nxt => [:u_a_dbginit_jl, :din]
  port :jbus_clk => [:u_a_dbginit_jl, :clk]
  port :io_pwron_rst_l => [:u_a_dbginit_jl, :rst_l]
  port [:u_a_dbginit_jl, :q] => :a_dbginit_jl

  instance :u_dbgtrig_dly_cnt_val, DffslAsyncNs183, SIZE: 5
  port :dbgtrig_dly_cnt_val_nxt => [:u_dbgtrig_dly_cnt_val, :din]
  port :jbus_clk => [:u_dbgtrig_dly_cnt_val, :clk]
  port :io_pwron_rst_l => [:u_dbgtrig_dly_cnt_val, :set_l]
  port [:u_dbgtrig_dly_cnt_val, :q] => :dbgtrig_dly_cnt_val

  instance :u_clk_stretch_cnt_val_6_ff, DffrlAsyncNs, SIZE: 1
  port :clk_stretch_cnt_val_6_nxt => [:u_clk_stretch_cnt_val_6_ff, :din]
  port :jbus_clk => [:u_clk_stretch_cnt_val_6_ff, :clk]
  port :io_pwron_rst_l => [:u_clk_stretch_cnt_val_6_ff, :rst_l]
  port [:u_clk_stretch_cnt_val_6_ff, :q] => :clk_stretch_cnt_val_6

  instance :u_clk_stretch_cnt_val_4_2_ff, DffrlAsyncNs8, SIZE: 3
  port :u_clk_stretch_cnt_val_4_2_ff_din => [:u_clk_stretch_cnt_val_4_2_ff, :din]
  port :jbus_clk => [:u_clk_stretch_cnt_val_4_2_ff, :clk]
  port :io_pwron_rst_l => [:u_clk_stretch_cnt_val_4_2_ff, :rst_l]
  port [:u_clk_stretch_cnt_val_4_2_ff, :q] => :u_clk_stretch_cnt_val_4_2_ff_q

  instance :u_clk_stretch_cnt_val_1_ff, DffslAsyncNs169, SIZE: 1
  port :u_clk_stretch_cnt_val_1_ff_din => [:u_clk_stretch_cnt_val_1_ff, :din]
  port :jbus_clk => [:u_clk_stretch_cnt_val_1_ff, :clk]
  port :io_pwron_rst_l => [:u_clk_stretch_cnt_val_1_ff, :set_l]
  port [:u_clk_stretch_cnt_val_1_ff, :q] => :u_clk_stretch_cnt_val_1_ff_q

  instance :u_clk_stretch_cnt_val_0_ff, DffrlAsyncNs, SIZE: 1
  port :u_clk_stretch_cnt_val_0_ff_din => [:u_clk_stretch_cnt_val_0_ff, :din]
  port :jbus_clk => [:u_clk_stretch_cnt_val_0_ff, :clk]
  port :io_pwron_rst_l => [:u_clk_stretch_cnt_val_0_ff, :rst_l]
  port [:u_clk_stretch_cnt_val_0_ff, :q] => :u_clk_stretch_cnt_val_0_ff_q

  instance :u_clsp_ddr3_dll_delay_2_ff, DffrlAsyncNs, SIZE: 1
  port :u_clsp_ddr3_dll_delay_2_ff_din => [:u_clsp_ddr3_dll_delay_2_ff, :din]
  port :jbus_clk => [:u_clsp_ddr3_dll_delay_2_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr3_dll_delay_2_ff, :rst_l]
  port [:u_clsp_ddr3_dll_delay_2_ff, :q] => :u_clsp_ddr3_dll_delay_2_ff_q

  instance :u_clsp_ddr3_dll_delay_1_0_ff, DffslAsyncNs184, SIZE: 2
  port :u_clsp_ddr3_dll_delay_1_0_ff_din => [:u_clsp_ddr3_dll_delay_1_0_ff, :din]
  port :jbus_clk => [:u_clsp_ddr3_dll_delay_1_0_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr3_dll_delay_1_0_ff, :set_l]
  port [:u_clsp_ddr3_dll_delay_1_0_ff, :q] => :u_clsp_ddr3_dll_delay_1_0_ff_q

  instance :u_clsp_ddr2_dll_delay_2_ff, DffrlAsyncNs, SIZE: 1
  port :u_clsp_ddr2_dll_delay_2_ff_din => [:u_clsp_ddr2_dll_delay_2_ff, :din]
  port :jbus_clk => [:u_clsp_ddr2_dll_delay_2_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr2_dll_delay_2_ff, :rst_l]
  port [:u_clsp_ddr2_dll_delay_2_ff, :q] => :u_clsp_ddr2_dll_delay_2_ff_q

  instance :u_clsp_ddr2_dll_delay_1_0_ff, DffslAsyncNs184, SIZE: 2
  port :u_clsp_ddr2_dll_delay_1_0_ff_din => [:u_clsp_ddr2_dll_delay_1_0_ff, :din]
  port :jbus_clk => [:u_clsp_ddr2_dll_delay_1_0_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr2_dll_delay_1_0_ff, :set_l]
  port [:u_clsp_ddr2_dll_delay_1_0_ff, :q] => :u_clsp_ddr2_dll_delay_1_0_ff_q

  instance :u_clsp_ddr1_dll_delay_2_ff, DffrlAsyncNs, SIZE: 1
  port :u_clsp_ddr1_dll_delay_2_ff_din => [:u_clsp_ddr1_dll_delay_2_ff, :din]
  port :jbus_clk => [:u_clsp_ddr1_dll_delay_2_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr1_dll_delay_2_ff, :rst_l]
  port [:u_clsp_ddr1_dll_delay_2_ff, :q] => :u_clsp_ddr1_dll_delay_2_ff_q

  instance :u_clsp_ddr1_dll_delay_1_0_ff, DffslAsyncNs184, SIZE: 2
  port :u_clsp_ddr1_dll_delay_1_0_ff_din => [:u_clsp_ddr1_dll_delay_1_0_ff, :din]
  port :jbus_clk => [:u_clsp_ddr1_dll_delay_1_0_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr1_dll_delay_1_0_ff, :set_l]
  port [:u_clsp_ddr1_dll_delay_1_0_ff, :q] => :u_clsp_ddr1_dll_delay_1_0_ff_q

  instance :u_clsp_ddr0_dll_delay_2_ff, DffrlAsyncNs, SIZE: 1
  port :u_clsp_ddr0_dll_delay_2_ff_din => [:u_clsp_ddr0_dll_delay_2_ff, :din]
  port :jbus_clk => [:u_clsp_ddr0_dll_delay_2_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr0_dll_delay_2_ff, :rst_l]
  port [:u_clsp_ddr0_dll_delay_2_ff, :q] => :u_clsp_ddr0_dll_delay_2_ff_q

  instance :u_clsp_ddr0_dll_delay_1_0_ff, DffslAsyncNs184, SIZE: 2
  port :u_clsp_ddr0_dll_delay_1_0_ff_din => [:u_clsp_ddr0_dll_delay_1_0_ff, :din]
  port :jbus_clk => [:u_clsp_ddr0_dll_delay_1_0_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr0_dll_delay_1_0_ff, :set_l]
  port [:u_clsp_ddr0_dll_delay_1_0_ff, :q] => :u_clsp_ddr0_dll_delay_1_0_ff_q

  instance :u_clsp_ddr3_dll_overflow_jl, DffrlAsyncNs, SIZE: 1
  port :ddr3_dll_overflow_nxt => [:u_clsp_ddr3_dll_overflow_jl, :din]
  port :jbus_clk => [:u_clsp_ddr3_dll_overflow_jl, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr3_dll_overflow_jl, :rst_l]
  port [:u_clsp_ddr3_dll_overflow_jl, :q] => :ddr3_dll_overflow

  instance :u_clsp_ddr2_dll_overflow_jl, DffrlAsyncNs, SIZE: 1
  port :ddr2_dll_overflow_nxt => [:u_clsp_ddr2_dll_overflow_jl, :din]
  port :jbus_clk => [:u_clsp_ddr2_dll_overflow_jl, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr2_dll_overflow_jl, :rst_l]
  port [:u_clsp_ddr2_dll_overflow_jl, :q] => :ddr2_dll_overflow

  instance :u_clsp_ddr1_dll_overflow_jl, DffrlAsyncNs, SIZE: 1
  port :ddr1_dll_overflow_nxt => [:u_clsp_ddr1_dll_overflow_jl, :din]
  port :jbus_clk => [:u_clsp_ddr1_dll_overflow_jl, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr1_dll_overflow_jl, :rst_l]
  port [:u_clsp_ddr1_dll_overflow_jl, :q] => :ddr1_dll_overflow

  instance :u_clsp_ddr0_dll_overflow_jl, DffrlAsyncNs, SIZE: 1
  port :ddr0_dll_overflow_nxt => [:u_clsp_ddr0_dll_overflow_jl, :din]
  port :jbus_clk => [:u_clsp_ddr0_dll_overflow_jl, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr0_dll_overflow_jl, :rst_l]
  port [:u_clsp_ddr0_dll_overflow_jl, :q] => :ddr0_dll_overflow

  instance :u_clsp_ddr3_dll_lock_jl, DffrlAsyncNs, SIZE: 1
  port :ddr3_dll_lock_nxt => [:u_clsp_ddr3_dll_lock_jl, :din]
  port :jbus_clk => [:u_clsp_ddr3_dll_lock_jl, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr3_dll_lock_jl, :rst_l]
  port [:u_clsp_ddr3_dll_lock_jl, :q] => :ddr3_dll_lock

  instance :u_clsp_ddr2_dll_lock_jl, DffrlAsyncNs, SIZE: 1
  port :ddr2_dll_lock_nxt => [:u_clsp_ddr2_dll_lock_jl, :din]
  port :jbus_clk => [:u_clsp_ddr2_dll_lock_jl, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr2_dll_lock_jl, :rst_l]
  port [:u_clsp_ddr2_dll_lock_jl, :q] => :ddr2_dll_lock

  instance :u_clsp_ddr1_dll_lock_jl, DffrlAsyncNs, SIZE: 1
  port :ddr1_dll_lock_nxt => [:u_clsp_ddr1_dll_lock_jl, :din]
  port :jbus_clk => [:u_clsp_ddr1_dll_lock_jl, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr1_dll_lock_jl, :rst_l]
  port [:u_clsp_ddr1_dll_lock_jl, :q] => :ddr1_dll_lock

  instance :u_clsp_ddr0_dll_lock_jl, DffrlAsyncNs, SIZE: 1
  port :ddr0_dll_lock_nxt => [:u_clsp_ddr0_dll_lock_jl, :din]
  port :jbus_clk => [:u_clsp_ddr0_dll_lock_jl, :clk]
  port :io_pwron_rst_l => [:u_clsp_ddr0_dll_lock_jl, :rst_l]
  port [:u_clsp_ddr0_dll_lock_jl, :q] => :ddr0_dll_lock

  instance :u_jsync_reg_rx2_1_ff, DffrlAsyncNs, SIZE: 1
  port :u_jsync_reg_rx2_1_ff_din => [:u_jsync_reg_rx2_1_ff, :din]
  port :jbus_clk => [:u_jsync_reg_rx2_1_ff, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_rx2_1_ff, :rst_l]
  port [:u_jsync_reg_rx2_1_ff, :q] => :u_jsync_reg_rx2_1_ff_q

  instance :u_jsync_reg_rx2_0_ff, DffslAsyncNs169, SIZE: 1
  port :u_jsync_reg_rx2_0_ff_din => [:u_jsync_reg_rx2_0_ff, :din]
  port :jbus_clk => [:u_jsync_reg_rx2_0_ff, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_rx2_0_ff, :set_l]
  port [:u_jsync_reg_rx2_0_ff, :q] => :u_jsync_reg_rx2_0_ff_q

  instance :u_jsync_reg_tx2_4_0_ff, DffrlAsyncNs33, SIZE: 5
  port :jsync_reg_tx2_nxt => [:u_jsync_reg_tx2_4_0_ff, :din]
  port :jbus_clk => [:u_jsync_reg_tx2_4_0_ff, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_tx2_4_0_ff, :rst_l]
  port [:u_jsync_reg_tx2_4_0_ff, :q] => :u_jsync_reg_tx2_4_0_ff_q

  instance :u_jsync_reg_rx1_1_ff, DffrlAsyncNs, SIZE: 1
  port :u_jsync_reg_rx1_1_ff_din => [:u_jsync_reg_rx1_1_ff, :din]
  port :jbus_clk => [:u_jsync_reg_rx1_1_ff, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_rx1_1_ff, :rst_l]
  port [:u_jsync_reg_rx1_1_ff, :q] => :u_jsync_reg_rx1_1_ff_q

  instance :u_jsync_reg_rx1_0_ff, DffslAsyncNs169, SIZE: 1
  port :u_jsync_reg_rx1_0_ff_din => [:u_jsync_reg_rx1_0_ff, :din]
  port :jbus_clk => [:u_jsync_reg_rx1_0_ff, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_rx1_0_ff, :set_l]
  port [:u_jsync_reg_rx1_0_ff, :q] => :u_jsync_reg_rx1_0_ff_q

  instance :u_jsync_reg_tx1_4_0_ff, DffrlAsyncNs33, SIZE: 5
  port :jsync_reg_tx1_nxt => [:u_jsync_reg_tx1_4_0_ff, :din]
  port :jbus_clk => [:u_jsync_reg_tx1_4_0_ff, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_tx1_4_0_ff, :rst_l]
  port [:u_jsync_reg_tx1_4_0_ff, :q] => :u_jsync_reg_tx1_4_0_ff_q

  instance :u_jsync_reg_rx0_1_ff, DffrlAsyncNs, SIZE: 1
  port :u_jsync_reg_rx0_1_ff_din => [:u_jsync_reg_rx0_1_ff, :din]
  port :jbus_clk => [:u_jsync_reg_rx0_1_ff, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_rx0_1_ff, :rst_l]
  port [:u_jsync_reg_rx0_1_ff, :q] => :u_jsync_reg_rx0_1_ff_q

  instance :u_jsync_reg_rx0_0_ff, DffslAsyncNs169, SIZE: 1
  port :u_jsync_reg_rx0_0_ff_din => [:u_jsync_reg_rx0_0_ff, :din]
  port :jbus_clk => [:u_jsync_reg_rx0_0_ff, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_rx0_0_ff, :set_l]
  port [:u_jsync_reg_rx0_0_ff, :q] => :u_jsync_reg_rx0_0_ff_q

  instance :u_jsync_reg_tx0_4_0_ff, DffrlAsyncNs33, SIZE: 5
  port :jsync_reg_tx0_nxt => [:u_jsync_reg_tx0_4_0_ff, :din]
  port :jbus_clk => [:u_jsync_reg_tx0_4_0_ff, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_tx0_4_0_ff, :rst_l]
  port [:u_jsync_reg_tx0_4_0_ff, :q] => :u_jsync_reg_tx0_4_0_ff_q

  instance :u_jsync_reg_4_3_init, DffrlAsyncNs8, SIZE: 3
  port :u_jsync_reg_4_3_init_din => [:u_jsync_reg_4_3_init, :din]
  port :jbus_clk => [:u_jsync_reg_4_3_init, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_4_3_init, :rst_l]
  port [:u_jsync_reg_4_3_init, :q] => :u_jsync_reg_4_3_init_q

  instance :u_jsync_reg_2_1_init, DffslAsyncNs169, SIZE: 1
  port :u_jsync_reg_2_1_init_din => [:u_jsync_reg_2_1_init, :din]
  port :jbus_clk => [:u_jsync_reg_2_1_init, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_2_1_init, :set_l]
  port [:u_jsync_reg_2_1_init, :q] => :u_jsync_reg_2_1_init_q

  instance :u_jsync_reg_0_init, DffrlAsyncNs, SIZE: 1
  port :u_jsync_reg_0_init_din => [:u_jsync_reg_0_init, :din]
  port :jbus_clk => [:u_jsync_reg_0_init, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_0_init, :rst_l]
  port [:u_jsync_reg_0_init, :q] => :u_jsync_reg_0_init_q

  instance :u_jsync_reg_4_2_period, DffrlAsyncNs8, SIZE: 3
  port :u_jsync_reg_4_2_period_din => [:u_jsync_reg_4_2_period, :din]
  port :jbus_clk => [:u_jsync_reg_4_2_period, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_4_2_period, :rst_l]
  port [:u_jsync_reg_4_2_period, :q] => :u_jsync_reg_4_2_period_q

  instance :u_jsync_reg_1_0_period, DffslAsyncNs184, SIZE: 2
  port :u_jsync_reg_1_0_period_din => [:u_jsync_reg_1_0_period, :din]
  port :jbus_clk => [:u_jsync_reg_1_0_period, :clk]
  port :io_pwron_rst_l => [:u_jsync_reg_1_0_period, :set_l]
  port [:u_jsync_reg_1_0_period, :q] => :u_jsync_reg_1_0_period_q

  instance :u_dsync_reg_rx2_1_ff, DffrlAsyncNs, SIZE: 1
  port :u_dsync_reg_rx2_1_ff_din => [:u_dsync_reg_rx2_1_ff, :din]
  port :jbus_clk => [:u_dsync_reg_rx2_1_ff, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_rx2_1_ff, :rst_l]
  port [:u_dsync_reg_rx2_1_ff, :q] => :u_dsync_reg_rx2_1_ff_q

  instance :u_dsync_reg_rx2_0_ff, DffslAsyncNs169, SIZE: 1
  port :u_dsync_reg_rx2_0_ff_din => [:u_dsync_reg_rx2_0_ff, :din]
  port :jbus_clk => [:u_dsync_reg_rx2_0_ff, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_rx2_0_ff, :set_l]
  port [:u_dsync_reg_rx2_0_ff, :q] => :u_dsync_reg_rx2_0_ff_q

  instance :u_dsync_reg_tx2_4_0_ff, DffrlAsyncNs33, SIZE: 5
  port :dsync_reg_tx2_nxt => [:u_dsync_reg_tx2_4_0_ff, :din]
  port :jbus_clk => [:u_dsync_reg_tx2_4_0_ff, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_tx2_4_0_ff, :rst_l]
  port [:u_dsync_reg_tx2_4_0_ff, :q] => :u_dsync_reg_tx2_4_0_ff_q

  instance :u_dsync_reg_rx1_1_ff, DffrlAsyncNs, SIZE: 1
  port :u_dsync_reg_rx1_1_ff_din => [:u_dsync_reg_rx1_1_ff, :din]
  port :jbus_clk => [:u_dsync_reg_rx1_1_ff, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_rx1_1_ff, :rst_l]
  port [:u_dsync_reg_rx1_1_ff, :q] => :u_dsync_reg_rx1_1_ff_q

  instance :u_dsync_reg_rx1_0_ff, DffslAsyncNs169, SIZE: 1
  port :u_dsync_reg_rx1_0_ff_din => [:u_dsync_reg_rx1_0_ff, :din]
  port :jbus_clk => [:u_dsync_reg_rx1_0_ff, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_rx1_0_ff, :set_l]
  port [:u_dsync_reg_rx1_0_ff, :q] => :u_dsync_reg_rx1_0_ff_q

  instance :u_dsync_reg_tx1_4_0_ff, DffrlAsyncNs33, SIZE: 5
  port :dsync_reg_tx1_nxt => [:u_dsync_reg_tx1_4_0_ff, :din]
  port :jbus_clk => [:u_dsync_reg_tx1_4_0_ff, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_tx1_4_0_ff, :rst_l]
  port [:u_dsync_reg_tx1_4_0_ff, :q] => :u_dsync_reg_tx1_4_0_ff_q

  instance :u_dsync_reg_rx0_1_ff, DffrlAsyncNs, SIZE: 1
  port :u_dsync_reg_rx0_1_ff_din => [:u_dsync_reg_rx0_1_ff, :din]
  port :jbus_clk => [:u_dsync_reg_rx0_1_ff, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_rx0_1_ff, :rst_l]
  port [:u_dsync_reg_rx0_1_ff, :q] => :u_dsync_reg_rx0_1_ff_q

  instance :u_dsync_reg_rx0_0_ff, DffslAsyncNs169, SIZE: 1
  port :u_dsync_reg_rx0_0_ff_din => [:u_dsync_reg_rx0_0_ff, :din]
  port :jbus_clk => [:u_dsync_reg_rx0_0_ff, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_rx0_0_ff, :set_l]
  port [:u_dsync_reg_rx0_0_ff, :q] => :u_dsync_reg_rx0_0_ff_q

  instance :u_dsync_reg_tx0_4_0_ff, DffrlAsyncNs33, SIZE: 5
  port :dsync_reg_tx0_nxt => [:u_dsync_reg_tx0_4_0_ff, :din]
  port :jbus_clk => [:u_dsync_reg_tx0_4_0_ff, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_tx0_4_0_ff, :rst_l]
  port [:u_dsync_reg_tx0_4_0_ff, :q] => :u_dsync_reg_tx0_4_0_ff_q

  instance :u_dsync_reg_4_2_init, DffrlAsyncNs8, SIZE: 3
  port :u_dsync_reg_4_2_init_din => [:u_dsync_reg_4_2_init, :din]
  port :jbus_clk => [:u_dsync_reg_4_2_init, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_4_2_init, :rst_l]
  port [:u_dsync_reg_4_2_init, :q] => :u_dsync_reg_4_2_init_q

  instance :u_dsync_reg_1_init, DffslAsyncNs169, SIZE: 1
  port :u_dsync_reg_1_init_din => [:u_dsync_reg_1_init, :din]
  port :jbus_clk => [:u_dsync_reg_1_init, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_1_init, :set_l]
  port [:u_dsync_reg_1_init, :q] => :u_dsync_reg_1_init_q

  instance :u_dsync_reg_0_init, DffrlAsyncNs, SIZE: 1
  port :u_dsync_reg_0_init_din => [:u_dsync_reg_0_init, :din]
  port :jbus_clk => [:u_dsync_reg_0_init, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_0_init, :rst_l]
  port [:u_dsync_reg_0_init, :q] => :u_dsync_reg_0_init_q

  instance :u_dsync_reg_4_2_period, DffrlAsyncNs8, SIZE: 3
  port :u_dsync_reg_4_2_period_din => [:u_dsync_reg_4_2_period, :din]
  port :jbus_clk => [:u_dsync_reg_4_2_period, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_4_2_period, :rst_l]
  port [:u_dsync_reg_4_2_period, :q] => :u_dsync_reg_4_2_period_q

  instance :u_dsync_reg_1_0_period, DffslAsyncNs184, SIZE: 2
  port :u_dsync_reg_1_0_period_din => [:u_dsync_reg_1_0_period, :din]
  port :jbus_clk => [:u_dsync_reg_1_0_period, :clk]
  port :io_pwron_rst_l => [:u_dsync_reg_1_0_period, :set_l]
  port [:u_dsync_reg_1_0_period, :q] => :u_dsync_reg_1_0_period_q

  instance :u_ctu_dll3_byp_l, DffslAsyncNs169, SIZE: 1
  port :ctu_dll3_byp_l_nxt => [:u_ctu_dll3_byp_l, :din]
  port :jbus_clk => [:u_ctu_dll3_byp_l, :clk]
  port :io_pwron_rst_l => [:u_ctu_dll3_byp_l, :set_l]
  port [:u_ctu_dll3_byp_l, :q] => :ctu_dll3_byp_l_jl

  instance :u_ctu_dll2_byp_l, DffslAsyncNs169, SIZE: 1
  port :ctu_dll2_byp_l_nxt => [:u_ctu_dll2_byp_l, :din]
  port :jbus_clk => [:u_ctu_dll2_byp_l, :clk]
  port :io_pwron_rst_l => [:u_ctu_dll2_byp_l, :set_l]
  port [:u_ctu_dll2_byp_l, :q] => :ctu_dll2_byp_l_jl

  instance :u_ctu_dll1_byp_l, DffslAsyncNs169, SIZE: 1
  port :ctu_dll1_byp_l_nxt => [:u_ctu_dll1_byp_l, :din]
  port :jbus_clk => [:u_ctu_dll1_byp_l, :clk]
  port :io_pwron_rst_l => [:u_ctu_dll1_byp_l, :set_l]
  port [:u_ctu_dll1_byp_l, :q] => :ctu_dll1_byp_l_jl

  instance :u_ctu_dll0_byp_l, DffslAsyncNs169, SIZE: 1
  port :ctu_dll0_byp_l_nxt => [:u_ctu_dll0_byp_l, :din]
  port :jbus_clk => [:u_ctu_dll0_byp_l, :clk]
  port :io_pwron_rst_l => [:u_ctu_dll0_byp_l, :set_l]
  port [:u_ctu_dll0_byp_l, :q] => :ctu_dll0_byp_l_jl

  instance :u_ctu_dll3_byp_val, DffrlAsyncNs33, SIZE: 5
  port :ctu_dll3_byp_val_nxt => [:u_ctu_dll3_byp_val, :din]
  port :jbus_clk => [:u_ctu_dll3_byp_val, :clk]
  port :io_pwron_rst_l => [:u_ctu_dll3_byp_val, :rst_l]
  port [:u_ctu_dll3_byp_val, :q] => :ctu_dll3_byp_val_jl

  instance :u_ctu_dll2_byp_val, DffrlAsyncNs33, SIZE: 5
  port :ctu_dll2_byp_val_nxt => [:u_ctu_dll2_byp_val, :din]
  port :jbus_clk => [:u_ctu_dll2_byp_val, :clk]
  port :io_pwron_rst_l => [:u_ctu_dll2_byp_val, :rst_l]
  port [:u_ctu_dll2_byp_val, :q] => :ctu_dll2_byp_val_jl

  instance :u_ctu_dll1_byp_val, DffrlAsyncNs33, SIZE: 5
  port :ctu_dll1_byp_val_nxt => [:u_ctu_dll1_byp_val, :din]
  port :jbus_clk => [:u_ctu_dll1_byp_val, :clk]
  port :io_pwron_rst_l => [:u_ctu_dll1_byp_val, :rst_l]
  port [:u_ctu_dll1_byp_val, :q] => :ctu_dll1_byp_val_jl

  instance :u_ctu_dll0_byp_val, DffrlAsyncNs33, SIZE: 5
  port :ctu_dll0_byp_val_nxt => [:u_ctu_dll0_byp_val, :din]
  port :jbus_clk => [:u_ctu_dll0_byp_val, :clk]
  port :io_pwron_rst_l => [:u_ctu_dll0_byp_val, :rst_l]
  port [:u_ctu_dll0_byp_val, :q] => :ctu_dll0_byp_val_jl

  instance :u_ucb_rd_ack_vld, DffrlAsyncNs, SIZE: 1
  port :ucb_rd_ack_vld_nxt => [:u_ucb_rd_ack_vld, :din]
  port :jbus_clk => [:u_ucb_rd_ack_vld, :clk]
  port :io_pwron_rst_l => [:u_ucb_rd_ack_vld, :rst_l]
  port [:u_ucb_rd_ack_vld, :q] => :ucb_rd_ack_vld

  instance :u_ucb_data_out_ff, DffrlAsyncNs179, SIZE: 64
  port :ucb_data_out_nxt => [:u_ucb_data_out_ff, :din]
  port :jbus_clk => [:u_ucb_data_out_ff, :clk]
  port :io_pwron_rst_l => [:u_ucb_data_out_ff, :rst_l]
  port [:u_ucb_data_out_ff, :q] => :u_ucb_data_out_ff_q

  instance :u_cdiv_vec_14_10, DffrlAsyncNs33, SIZE: 5
  port :u_cdiv_vec_14_10_din => [:u_cdiv_vec_14_10, :din]
  port :jbus_clk => [:u_cdiv_vec_14_10, :clk]
  port :io_pwron_rst_l => [:u_cdiv_vec_14_10, :rst_l]
  port [:u_cdiv_vec_14_10, :q] => :u_cdiv_vec_14_10_q

  instance :u_cdiv_vec_9, DffslAsyncNs169, SIZE: 1
  port :u_cdiv_vec_9_din => [:u_cdiv_vec_9, :din]
  port :jbus_clk => [:u_cdiv_vec_9, :clk]
  port :io_pwron_rst_l => [:u_cdiv_vec_9, :set_l]
  port [:u_cdiv_vec_9, :q] => :u_cdiv_vec_9_q

  instance :u_cdiv_vec_8, DffrlAsyncNs, SIZE: 1
  port :u_cdiv_vec_8_din => [:u_cdiv_vec_8, :din]
  port :jbus_clk => [:u_cdiv_vec_8, :clk]
  port :io_pwron_rst_l => [:u_cdiv_vec_8, :rst_l]
  port [:u_cdiv_vec_8, :q] => :u_cdiv_vec_8_q

  instance :u_cdiv_vec_7, DffslAsyncNs169, SIZE: 1
  port :u_cdiv_vec_7_din => [:u_cdiv_vec_7, :din]
  port :jbus_clk => [:u_cdiv_vec_7, :clk]
  port :io_pwron_rst_l => [:u_cdiv_vec_7, :set_l]
  port [:u_cdiv_vec_7, :q] => :u_cdiv_vec_7_q

  instance :u_cdiv_vec_6_4, DffrlAsyncNs8, SIZE: 3
  port :u_cdiv_vec_6_4_din => [:u_cdiv_vec_6_4, :din]
  port :jbus_clk => [:u_cdiv_vec_6_4, :clk]
  port :io_pwron_rst_l => [:u_cdiv_vec_6_4, :rst_l]
  port [:u_cdiv_vec_6_4, :q] => :u_cdiv_vec_6_4_q

  instance :u_cdiv_vec_3, DffslAsyncNs169, SIZE: 1
  port :u_cdiv_vec_3_din => [:u_cdiv_vec_3, :din]
  port :jbus_clk => [:u_cdiv_vec_3, :clk]
  port :io_pwron_rst_l => [:u_cdiv_vec_3, :set_l]
  port [:u_cdiv_vec_3, :q] => :u_cdiv_vec_3_q

  instance :u_cdiv_vec_2_0, DffrlAsyncNs8, SIZE: 3
  port :u_cdiv_vec_2_0_din => [:u_cdiv_vec_2_0, :din]
  port :jbus_clk => [:u_cdiv_vec_2_0, :clk]
  port :io_pwron_rst_l => [:u_cdiv_vec_2_0, :rst_l]
  port [:u_cdiv_vec_2_0, :q] => :u_cdiv_vec_2_0_q

  instance :u_jdiv_vec_14, DffrlAsyncNs, SIZE: 1
  port :u_jdiv_vec_14_din => [:u_jdiv_vec_14, :din]
  port :jbus_clk => [:u_jdiv_vec_14, :clk]
  port :io_pwron_rst_l => [:u_jdiv_vec_14, :rst_l]
  port [:u_jdiv_vec_14, :q] => :u_jdiv_vec_14_q

  instance :u_jdiv_vec_13_12, DffslAsyncNs184, SIZE: 2
  port :u_jdiv_vec_13_12_din => [:u_jdiv_vec_13_12, :din]
  port :jbus_clk => [:u_jdiv_vec_13_12, :clk]
  port :io_pwron_rst_l => [:u_jdiv_vec_13_12, :set_l]
  port [:u_jdiv_vec_13_12, :q] => :u_jdiv_vec_13_12_q

  instance :u_jdiv_vec_11_10, DffrlAsyncNs40, SIZE: 2
  port :u_jdiv_vec_11_10_din => [:u_jdiv_vec_11_10, :din]
  port :jbus_clk => [:u_jdiv_vec_11_10, :clk]
  port :io_pwron_rst_l => [:u_jdiv_vec_11_10, :rst_l]
  port [:u_jdiv_vec_11_10, :q] => :u_jdiv_vec_11_10_q

  instance :u_jdiv_vec_9, DffslAsyncNs169, SIZE: 1
  port :u_jdiv_vec_9_din => [:u_jdiv_vec_9, :din]
  port :jbus_clk => [:u_jdiv_vec_9, :clk]
  port :io_pwron_rst_l => [:u_jdiv_vec_9, :set_l]
  port [:u_jdiv_vec_9, :q] => :u_jdiv_vec_9_q

  instance :u_jdiv_vec_8_6, DffrlAsyncNs8, SIZE: 3
  port :u_jdiv_vec_8_6_din => [:u_jdiv_vec_8_6, :din]
  port :jbus_clk => [:u_jdiv_vec_8_6, :clk]
  port :io_pwron_rst_l => [:u_jdiv_vec_8_6, :rst_l]
  port [:u_jdiv_vec_8_6, :q] => :u_jdiv_vec_8_6_q

  instance :u_jdiv_vec_5, DffslAsyncNs169, SIZE: 1
  port :u_jdiv_vec_5_din => [:u_jdiv_vec_5, :din]
  port :jbus_clk => [:u_jdiv_vec_5, :clk]
  port :io_pwron_rst_l => [:u_jdiv_vec_5, :set_l]
  port [:u_jdiv_vec_5, :q] => :u_jdiv_vec_5_q

  instance :u_jdiv_vec_4_2, DffrlAsyncNs8, SIZE: 3
  port :u_jdiv_vec_4_2_din => [:u_jdiv_vec_4_2, :din]
  port :jbus_clk => [:u_jdiv_vec_4_2, :clk]
  port :io_pwron_rst_l => [:u_jdiv_vec_4_2, :rst_l]
  port [:u_jdiv_vec_4_2, :q] => :u_jdiv_vec_4_2_q

  instance :u_jdiv_vec_1, DffslAsyncNs169, SIZE: 1
  port :u_jdiv_vec_1_din => [:u_jdiv_vec_1, :din]
  port :jbus_clk => [:u_jdiv_vec_1, :clk]
  port :io_pwron_rst_l => [:u_jdiv_vec_1, :set_l]
  port [:u_jdiv_vec_1, :q] => :u_jdiv_vec_1_q

  instance :u_jdiv_vec_0, DffrlAsyncNs, SIZE: 1
  port :u_jdiv_vec_0_din => [:u_jdiv_vec_0, :din]
  port :jbus_clk => [:u_jdiv_vec_0, :clk]
  port :io_pwron_rst_l => [:u_jdiv_vec_0, :rst_l]
  port [:u_jdiv_vec_0, :q] => :u_jdiv_vec_0_q

  instance :u_ddiv_vec_14, DffrlAsyncNs, SIZE: 1
  port :u_ddiv_vec_14_din => [:u_ddiv_vec_14, :din]
  port :jbus_clk => [:u_ddiv_vec_14, :clk]
  port :io_pwron_rst_l => [:u_ddiv_vec_14, :rst_l]
  port [:u_ddiv_vec_14, :q] => :u_ddiv_vec_14_q

  instance :u_ddiv_vec_13_12, DffslAsyncNs184, SIZE: 2
  port :u_ddiv_vec_13_12_din => [:u_ddiv_vec_13_12, :din]
  port :jbus_clk => [:u_ddiv_vec_13_12, :clk]
  port :io_pwron_rst_l => [:u_ddiv_vec_13_12, :set_l]
  port [:u_ddiv_vec_13_12, :q] => :u_ddiv_vec_13_12_q

  instance :u_ddiv_vec_11_10, DffrlAsyncNs40, SIZE: 2
  port :u_ddiv_vec_11_10_din => [:u_ddiv_vec_11_10, :din]
  port :jbus_clk => [:u_ddiv_vec_11_10, :clk]
  port :io_pwron_rst_l => [:u_ddiv_vec_11_10, :rst_l]
  port [:u_ddiv_vec_11_10, :q] => :u_ddiv_vec_11_10_q

  instance :u_ddiv_vec_9, DffslAsyncNs169, SIZE: 1
  port :u_ddiv_vec_9_din => [:u_ddiv_vec_9, :din]
  port :jbus_clk => [:u_ddiv_vec_9, :clk]
  port :io_pwron_rst_l => [:u_ddiv_vec_9, :set_l]
  port [:u_ddiv_vec_9, :q] => :u_ddiv_vec_9_q

  instance :u_ddiv_vec_8_6, DffrlAsyncNs8, SIZE: 3
  port :u_ddiv_vec_8_6_din => [:u_ddiv_vec_8_6, :din]
  port :jbus_clk => [:u_ddiv_vec_8_6, :clk]
  port :io_pwron_rst_l => [:u_ddiv_vec_8_6, :rst_l]
  port [:u_ddiv_vec_8_6, :q] => :u_ddiv_vec_8_6_q

  instance :u_ddiv_vec_5, DffslAsyncNs169, SIZE: 1
  port :u_ddiv_vec_5_din => [:u_ddiv_vec_5, :din]
  port :jbus_clk => [:u_ddiv_vec_5, :clk]
  port :io_pwron_rst_l => [:u_ddiv_vec_5, :set_l]
  port [:u_ddiv_vec_5, :q] => :u_ddiv_vec_5_q

  instance :u_ddiv_vec_4_2, DffrlAsyncNs8, SIZE: 3
  port :u_ddiv_vec_4_2_din => [:u_ddiv_vec_4_2, :din]
  port :jbus_clk => [:u_ddiv_vec_4_2, :clk]
  port :io_pwron_rst_l => [:u_ddiv_vec_4_2, :rst_l]
  port [:u_ddiv_vec_4_2, :q] => :u_ddiv_vec_4_2_q

  instance :u_ddiv_vec_1, DffslAsyncNs169, SIZE: 1
  port :u_ddiv_vec_1_din => [:u_ddiv_vec_1, :din]
  port :jbus_clk => [:u_ddiv_vec_1, :clk]
  port :io_pwron_rst_l => [:u_ddiv_vec_1, :set_l]
  port [:u_ddiv_vec_1, :q] => :u_ddiv_vec_1_q

  instance :u_ddiv_vec_0, DffrlAsyncNs, SIZE: 1
  port :u_ddiv_vec_0_din => [:u_ddiv_vec_0, :din]
  port :jbus_clk => [:u_ddiv_vec_0, :clk]
  port :io_pwron_rst_l => [:u_ddiv_vec_0, :rst_l]
  port [:u_ddiv_vec_0, :q] => :u_ddiv_vec_0_q

  instance :u_stretch_cnt_vec_14_10, DffrlAsyncNs33, SIZE: 5
  port :u_stretch_cnt_vec_14_10_din => [:u_stretch_cnt_vec_14_10, :din]
  port :jbus_clk => [:u_stretch_cnt_vec_14_10, :clk]
  port :io_pwron_rst_l => [:u_stretch_cnt_vec_14_10, :rst_l]
  port [:u_stretch_cnt_vec_14_10, :q] => :u_stretch_cnt_vec_14_10_q

  instance :u_stretch_cnt_vec_9, DffslAsyncNs169, SIZE: 1
  port :u_stretch_cnt_vec_9_din => [:u_stretch_cnt_vec_9, :din]
  port :jbus_clk => [:u_stretch_cnt_vec_9, :clk]
  port :io_pwron_rst_l => [:u_stretch_cnt_vec_9, :set_l]
  port [:u_stretch_cnt_vec_9, :q] => :u_stretch_cnt_vec_9_q

  instance :u_stretch_cnt_vec_8_2, DffrlAsyncNs36, SIZE: 7
  port :u_stretch_cnt_vec_8_2_din => [:u_stretch_cnt_vec_8_2, :din]
  port :jbus_clk => [:u_stretch_cnt_vec_8_2, :clk]
  port :io_pwron_rst_l => [:u_stretch_cnt_vec_8_2, :rst_l]
  port [:u_stretch_cnt_vec_8_2, :q] => :u_stretch_cnt_vec_8_2_q

  instance :u_stretch_cnt_vec_1_0, DffslAsyncNs184, SIZE: 2
  port :u_stretch_cnt_vec_1_0_din => [:u_stretch_cnt_vec_1_0, :din]
  port :jbus_clk => [:u_stretch_cnt_vec_1_0, :clk]
  port :io_pwron_rst_l => [:u_stretch_cnt_vec_1_0, :set_l]
  port [:u_stretch_cnt_vec_1_0, :q] => :u_stretch_cnt_vec_1_0_q

  instance :u_cnt_ld, DffslNs, SIZE: 1
  port :u_cnt_ld_din => [:u_cnt_ld, :din]
  port :jbus_clk => [:u_cnt_ld, :clk]
  port :start_clk_early_jl => [:u_cnt_ld, :set_l]
  port [:u_cnt_ld, :q] => :cnt_ld

  instance :u_lcm_ff, DffrlNs185, SIZE: 10
  port :lcm_cnt_nxt => [:u_lcm_ff, :din]
  port :jbus_clk => [:u_lcm_ff, :clk]
  port :mult_rst_l => [:u_lcm_ff, :rst_l]
  port [:u_lcm_ff, :q] => :lcm_cnt

  instance :u_grst_en_window, DffrlNs20, SIZE: 1
  port :grst_en_window_nxt => [:u_grst_en_window, :din]
  port :jbus_clk => [:u_grst_en_window, :clk]
  port :start_clk_jl => [:u_grst_en_window, :rst_l]
  port [:u_grst_en_window, :q] => :grst_en_window

  instance :u_jbus_grst_jl_l, DffrlNs20, SIZE: 1
  port :jbus_grst_jl_l_nxt => [:u_jbus_grst_jl_l, :din]
  port :jbus_clk => [:u_jbus_grst_jl_l, :clk]
  port :start_clk_jl => [:u_jbus_grst_jl_l, :rst_l]
  port [:u_jbus_grst_jl_l, :q] => :jbus_grst_jl_l

  instance :u_dbginit_en_window, DffrlNs20, SIZE: 1
  port :dbginit_en_window_nxt => [:u_dbginit_en_window, :din]
  port :jbus_clk => [:u_dbginit_en_window, :clk]
  port :start_clk_jl => [:u_dbginit_en_window, :rst_l]
  port [:u_dbginit_en_window, :q] => :dbginit_en_window

  instance :u_jbus_dbginit_jl_l, DffrlNs20, SIZE: 1
  port :jbus_dbginit_jl_l_nxt => [:u_jbus_dbginit_jl_l, :din]
  port :jbus_clk => [:u_jbus_dbginit_jl_l, :clk]
  port :start_clk_jl => [:u_jbus_dbginit_jl_l, :rst_l]
  port [:u_jbus_dbginit_jl_l, :q] => :jbus_dbginit_jl_l

  instance :u_jtag_clsp_stop_id_vld_dly, DffrlAsyncNs, SIZE: 1
  port :u_jtag_clsp_stop_id_vld_dly_din => [:u_jtag_clsp_stop_id_vld_dly, :din]
  port :jbus_clk => [:u_jtag_clsp_stop_id_vld_dly, :clk]
  port :io_pwron_rst_l => [:u_jtag_clsp_stop_id_vld_dly, :rst_l]
  port [:u_jtag_clsp_stop_id_vld_dly, :q] => :jtag_clsp_stop_id_vld_jl_dly_l

  instance :u_stop_id_vld_dly, DffrlAsyncNs, SIZE: 1
  port :jtag_clsp_stop_id_vld_1sht => [:u_stop_id_vld_dly, :din]
  port :jbus_clk => [:u_stop_id_vld_dly, :clk]
  port :io_pwron_rst_l => [:u_stop_id_vld_dly, :rst_l]
  port [:u_stop_id_vld_dly, :q] => :stop_id_vld_dly

  instance :u_stop_id_vld_jl, DffrlAsyncNs, SIZE: 1
  port :stop_id_vld_dly => [:u_stop_id_vld_jl, :din]
  port :jbus_clk => [:u_stop_id_vld_jl, :clk]
  port :io_pwron_rst_l => [:u_stop_id_vld_jl, :rst_l]
  port [:u_stop_id_vld_jl, :q] => :stop_id_vld_jl

  instance :u_jtag_clsp_stop_vld, DffrlAsyncNs178, SIZE: 6
  port :new_id_nxt => [:u_jtag_clsp_stop_vld, :din]
  port :jbus_clk => [:u_jtag_clsp_stop_vld, :clk]
  port :io_pwron_rst_l => [:u_jtag_clsp_stop_vld, :rst_l]
  port [:u_jtag_clsp_stop_vld, :q] => :new_id

  instance :u_stop_id_decoded, DffrlAsyncNs186, SIZE: 31
  port :jtag_clsp_stop_id_decoded => [:u_stop_id_decoded, :din]
  port :jbus_clk => [:u_stop_id_decoded, :clk]
  port :io_pwron_rst_l => [:u_stop_id_decoded, :rst_l]
  port [:u_stop_id_decoded, :q] => :stop_id_decoded

  behavior do
    clsp_ucb_rd_ack_vld <= ucb_rd_ack_vld
    clsp_ucb_rd_nack_vld <= rd_nack_vld_1sht
    clsp_ucb_data_out <= ucb_data_out
    reg_cdiv_0 <= reg_cdiv[0]
    reg_jdiv_0 <= reg_jdiv[0]
    reg_ddiv_0 <= reg_ddiv[0]
    ctu_ddr0_dll_delayctr_jl <= clsp_ddr0_dll_delayctr_jl
    ctu_ddr1_dll_delayctr_jl <= clsp_ddr1_dll_delayctr_jl
    ctu_ddr2_dll_delayctr_jl <= clsp_ddr2_dll_delayctr_jl
    ctu_ddr3_dll_delayctr_jl <= clsp_ddr3_dll_delayctr_jl
    clsp_ucb_thr_id_out <= ucb_clsp_thr_id_in_reg
    clsp_ucb_buf_id_out <= ucb_clsp_buf_id_in_reg
    ucb_clsp_thr_id_in_nxt <= mux((ucb_clsp_rd_req_vld & rst_l), ucb_clsp_thr_id_in, ucb_clsp_thr_id_in_reg)
    ucb_clsp_buf_id_in_nxt <= mux((ucb_clsp_rd_req_vld & rst_l), ucb_clsp_buf_id_in, ucb_clsp_buf_id_in_reg)
    ucb_clsp_data_in_reg_nxt <= mux(((ucb_clsp_rd_req_vld | ucb_clsp_wr_req_vld) & rst_l), ucb_clsp_data_in, ucb_clsp_data_in_reg)
    ucb_clsp_addr_in_reg_nxt <= mux(((ucb_clsp_rd_req_vld | ucb_clsp_wr_req_vld) & rst_l), ucb_clsp_addr_in, ucb_clsp_addr_in_reg)
    clsp_upper_addr_vld <= (ucb_clsp_addr_in_reg[39..7] == lit(0x12c000000, width: 33))
    clsp_div_sel <= (ucb_clsp_addr_in_reg[6..0] == lit(0, width: 7))
    clsp_ctrl_sel <= (ucb_clsp_addr_in_reg[6..0] == lit(8, width: 7))
    clsp_dbg_init_sel <= (ucb_clsp_addr_in_reg[6..0] == lit(16, width: 7))
    clsp_dll_ctrl_sel <= (ucb_clsp_addr_in_reg[6..0] == lit(24, width: 7))
    clsp_jsync_sel <= (ucb_clsp_addr_in_reg[6..0] == lit(40, width: 7))
    clsp_dsync_sel <= (ucb_clsp_addr_in_reg[6..0] == lit(48, width: 7))
    clsp_dll_byp_sel <= (ucb_clsp_addr_in_reg[6..0] == lit(56, width: 7))
    clsp_version_sel <= (ucb_clsp_addr_in_reg[6..0] == lit(64, width: 7))
    _clsp_lower_addr_vld_1 = (((((clsp_div_sel | clsp_ctrl_sel) | clsp_dbg_init_sel) | clsp_dll_byp_sel) | clsp_version_sel) | clsp_dll_ctrl_sel)
    clsp_lower_addr_vld <= ((_clsp_lower_addr_vld_1 | clsp_jsync_sel) | clsp_dsync_sel)
    clsp_wr_req_nxt <= (clsp_upper_addr_vld & ucb_clsp_wr_req_vld_reg)
    clsp_rd_req_vld_nxt <= (clsp_upper_addr_vld & ucb_clsp_rd_req_vld_reg)
    clsp_rd_req_vld_1sht <= (clsp_rd_req_vld & (~clsp_rd_req_vld_d))
    rd_nack_vld_nxt <= (((~(clsp_upper_addr_vld & clsp_lower_addr_vld)) & ucb_clsp_rd_req_vld_reg) & rst_l)
    rd_nack_vld_1sht <= (rd_nack_vld & (~rd_nack_vld_d))
    reg_div_dmult_nxt <= mux(((clsp_div_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[61..52], reg_div_dmult)
    reg_div_jmult_nxt <= mux(((clsp_div_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[51..42], reg_div_jmult)
    reg_div_cmult_nxt <= mux(((clsp_div_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[41..28], reg_div_cmult)
    reg_ddiv_nxt <= mux(((clsp_div_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[20..16], reg_ddiv)
    reg_jdiv_nxt <= mux(((clsp_div_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[12..8], reg_jdiv)
    reg_cdiv_nxt <= mux(((clsp_div_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[4..0], reg_cdiv)
    frq_chng_pending_nxt <= mux((~rst_l), lit(0, width: 1), mux((clsp_div_sel & clsp_wr_req_vld_d), ucb_clsp_data_in_reg[26], frq_chng_pending_jl))
    clsp_div_rd_vld <= (clsp_rd_req_vld_1sht & clsp_div_sel)
    _clsp_div_rd_bus_2 = cat(
      lit(0, width: 2), reg_div_dmult, reg_div_jmult, reg_div_cmult, lit(0, width: 1),
      frq_chng_pending_jl, lit(0, width: 5), reg_ddiv, lit(0, width: 3), reg_jdiv, lit(0, width: 3),
      reg_cdiv
    )
    clsp_div_rd_bus <= (_clsp_div_rd_bus_2 & clsp_div_rd_vld.replicate(64))
    update_clkctrl_reg_nxt <= ((clsp_ctrl_sel & clsp_wr_req_vld_d) & rst_l)
    rd_clkctrl_reg_nxt <= ((clsp_rd_req_vld_1sht & clsp_ctrl_sel) & rst_l)
    clsp_ctrl_rd_bus <= (clsp_ctrl_rd_bus_cl & clsp_ctrl_rd_vld.replicate(64))
    dbginit_1sht <= (clsp_rd_req_vld_1sht & clsp_dbg_init_sel)
    dbg_init_cnt_plus1 <= (dbg_init_cnt + lit(1, width: 5)).resize(5)
    dbg_init_cnt_nxt <= mux(dbginit_1sht, lit(0, width: 5), mux((a_dbginit_jl & (~dbg_init_cnt_dn)), dbg_init_cnt_plus1, dbg_init_cnt))
    dbg_init_cnt_dn <= (dbg_init_cnt == lit(31, width: 5))
    _dbginit_rd_vld_window_nxt_3 = mux(((lcm_cnt_zero & de_dbginit_jl) & jbus_dbginit_jl_l), lit(0, width: 1), dbginit_rd_vld_window)
    dbginit_rd_vld_window_nxt <= mux(dbginit_1sht, lit(1, width: 1), _dbginit_rd_vld_window_nxt_3)
    dbginit_rd_vld <= (((dbginit_rd_vld_window & lcm_cnt_zero) & de_dbginit_jl) & jbus_dbginit_jl_l)
    de_dbginit_jl_nxt <= mux(dbginit_1sht, lit(0, width: 1), mux(dbg_init_cnt_dn, lit(1, width: 1), de_dbginit_jl))
    a_dbginit_jl_nxt <= mux(dbginit_1sht, lit(1, width: 1), mux(dbg_init_cnt_dn, lit(0, width: 1), a_dbginit_jl))
    dbgtrig_dly_cnt_val_nxt <= mux(((clsp_dll_ctrl_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[44..40], dbgtrig_dly_cnt_val)
    clk_stretch_cnt_val_6_nxt <= mux(((clsp_dll_ctrl_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[38], clk_stretch_cnt_val_6)
    clk_stretch_cnt_val_nxt <= mux(((clsp_dll_ctrl_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[36..32], clk_stretch_cnt_val)
    clk_stretch_cnt_val_odd <= u_clk_stretch_cnt_val_0_ff_q
    clsp_ddr3_dll_delay_nxt <= mux(((clsp_dll_ctrl_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[17..15], clsp_ddr3_dll_delayctr_jl)
    clsp_ddr2_dll_delay_nxt <= mux(((clsp_dll_ctrl_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[12..10], clsp_ddr2_dll_delayctr_jl)
    clsp_ddr1_dll_delay_nxt <= mux(((clsp_dll_ctrl_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[7..5], clsp_ddr1_dll_delayctr_jl)
    clsp_ddr0_dll_delay_nxt <= mux(((clsp_dll_ctrl_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[2..0], clsp_ddr0_dll_delayctr_jl)
    ddr3_dll_overflow_nxt <= mux(rst_l, ddr3_dll_overflow_jl, ddr3_dll_overflow)
    ddr2_dll_overflow_nxt <= mux(rst_l, ddr2_dll_overflow_jl, ddr2_dll_overflow)
    ddr1_dll_overflow_nxt <= mux(rst_l, ddr1_dll_overflow_jl, ddr1_dll_overflow)
    ddr0_dll_overflow_nxt <= mux(rst_l, ddr0_dll_overflow_jl, ddr0_dll_overflow)
    ddr3_dll_lock_nxt <= mux(rst_l, ddr3_dll_lock_jl, ddr3_dll_lock)
    ddr2_dll_lock_nxt <= mux(rst_l, ddr2_dll_lock_jl, ddr2_dll_lock)
    ddr1_dll_lock_nxt <= mux(rst_l, ddr1_dll_lock_jl, ddr1_dll_lock)
    ddr0_dll_lock_nxt <= mux(rst_l, ddr0_dll_lock_jl, ddr0_dll_lock)
    clsp_dll_ctrl_rd_vld <= (clsp_rd_req_vld_1sht & clsp_dll_ctrl_sel)
    _clsp_dll_ctrl_rd_bus_4 = cat(
      lit(0, width: 19), dbgtrig_dly_cnt_val, lit(0, width: 1), clk_stretch_cnt_val_6,
      lit(0, width: 1), clk_stretch_cnt_val, lit(0, width: 12), ddr3_dll_overflow, ddr3_dll_lock,
      ctu_ddr3_dll_delayctr_jl, ddr2_dll_overflow, ddr2_dll_lock, ctu_ddr2_dll_delayctr_jl,
      ddr1_dll_overflow, ddr1_dll_lock, ctu_ddr1_dll_delayctr_jl, ddr0_dll_overflow, ddr0_dll_lock,
      ctu_ddr0_dll_delayctr_jl
    )
    clsp_dll_ctrl_rd_bus <= (_clsp_dll_ctrl_rd_bus_4 & clsp_dll_ctrl_rd_vld.replicate(64))
    jsync_reg_rx2_nxt <= mux(((clsp_jsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[39..38], jsync_reg_rx2)
    jsync_reg_tx2_nxt <= mux(((clsp_jsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[36..32], jsync_reg_tx2)
    jsync_reg_rx1_nxt <= mux(((clsp_jsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[31..30], jsync_reg_rx1)
    jsync_reg_tx1_nxt <= mux(((clsp_jsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[28..24], jsync_reg_tx1)
    jsync_reg_rx0_nxt <= mux(((clsp_jsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[23..22], jsync_reg_rx0)
    jsync_reg_tx0_nxt <= mux(((clsp_jsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[20..16], jsync_reg_tx0)
    jsync_reg_init_nxt <= mux(((clsp_jsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[12..8], jsync_reg_init)
    jsync_reg_period_nxt <= mux(((clsp_jsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[4..0], jsync_reg_period)
    clsp_jsync_rd_vld <= (clsp_rd_req_vld_1sht & clsp_jsync_sel)
    _clsp_jsync_rd_bus_5 = cat(
      lit(0, width: 24), jsync_reg_rx2, lit(0, width: 1), jsync_reg_tx2, jsync_reg_rx1,
      lit(0, width: 1), jsync_reg_tx1, jsync_reg_rx0, lit(0, width: 1), jsync_reg_tx0,
      lit(0, width: 3), jsync_reg_init, lit(0, width: 3), jsync_reg_period
    )
    clsp_jsync_rd_bus <= (_clsp_jsync_rd_bus_5 & clsp_jsync_rd_vld.replicate(64))
    dsync_reg_rx2_nxt <= mux(((clsp_dsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[39..38], dsync_reg_rx2)
    dsync_reg_tx2_nxt <= mux(((clsp_dsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[36..32], dsync_reg_tx2)
    dsync_reg_rx1_nxt <= mux(((clsp_dsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[31..30], dsync_reg_rx1)
    dsync_reg_tx1_nxt <= mux(((clsp_dsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[28..24], dsync_reg_tx1)
    dsync_reg_rx0_nxt <= mux(((clsp_dsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[23..22], dsync_reg_rx0)
    dsync_reg_tx0_nxt <= mux(((clsp_dsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[20..16], dsync_reg_tx0)
    dsync_reg_init_nxt <= mux(((clsp_dsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[12..8], dsync_reg_init)
    dsync_reg_period_nxt <= mux(((clsp_dsync_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[4..0], dsync_reg_period)
    clsp_dsync_rd_vld <= (clsp_rd_req_vld_1sht & clsp_dsync_sel)
    _clsp_dsync_rd_bus_6 = cat(
      lit(0, width: 24), dsync_reg_rx2, lit(0, width: 1), dsync_reg_tx2, dsync_reg_rx1,
      lit(0, width: 1), dsync_reg_tx1, dsync_reg_rx0, lit(0, width: 1), dsync_reg_tx0,
      lit(0, width: 3), dsync_reg_init, lit(0, width: 3), dsync_reg_period
    )
    clsp_dsync_rd_bus <= (_clsp_dsync_rd_bus_6 & clsp_dsync_rd_vld.replicate(64))
    ctu_dll3_byp_l_nxt <= mux(((clsp_dll_byp_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[61], ctu_dll3_byp_l_jl)
    ctu_dll2_byp_l_nxt <= mux(((clsp_dll_byp_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[45], ctu_dll2_byp_l_jl)
    ctu_dll1_byp_l_nxt <= mux(((clsp_dll_byp_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[29], ctu_dll1_byp_l_jl)
    ctu_dll0_byp_l_nxt <= mux(((clsp_dll_byp_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[13], ctu_dll0_byp_l_jl)
    ctu_dll3_byp_val_nxt <= mux(((clsp_dll_byp_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[60..56], ctu_dll3_byp_val_jl)
    ctu_dll2_byp_val_nxt <= mux(((clsp_dll_byp_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[44..40], ctu_dll2_byp_val_jl)
    ctu_dll1_byp_val_nxt <= mux(((clsp_dll_byp_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[28..24], ctu_dll1_byp_val_jl)
    ctu_dll0_byp_val_nxt <= mux(((clsp_dll_byp_sel & clsp_wr_req_vld_d) & rst_l), ucb_clsp_data_in_reg[12..8], ctu_dll0_byp_val_jl)
    clsp_dll_byp_rd_vld <= (clsp_rd_req_vld_1sht & clsp_dll_byp_sel)
    _clsp_dll_byp_rd_bus_7 = cat(
      lit(0, width: 2), ctu_dll3_byp_l_jl, ctu_dll3_byp_val_jl, lit(0, width: 3), dll3_ctu_ctrl_jl,
      lit(0, width: 2), ctu_dll2_byp_l_jl, ctu_dll2_byp_val_jl, lit(0, width: 3), dll2_ctu_ctrl_jl,
      lit(0, width: 2), ctu_dll1_byp_l_jl, ctu_dll1_byp_val_jl, lit(0, width: 3), dll1_ctu_ctrl_jl,
      lit(0, width: 2), ctu_dll0_byp_l_jl, ctu_dll0_byp_val_jl, lit(0, width: 3), dll0_ctu_ctrl_jl
    )
    clsp_dll_byp_rd_bus <= (_clsp_dll_byp_rd_bus_7 & clsp_dll_byp_rd_vld.replicate(64))
    manufacture_code <= lit(62, width: 16)
    impl_code <= lit(35, width: 16)
    mask_id <= cat(mask_major_id, mask_minor_id)
    max_glb_reg <= lit(3, width: 3)
    max_trap_level <= lit(6, width: 8)
    max_cwp <= lit(7, width: 5)
    clsp_version_rd_vld <= (clsp_rd_req_vld_1sht & clsp_version_sel)
    _clsp_version_rd_bus_8 = cat(
      manufacture_code, impl_code, mask_id, lit(0, width: 5), max_glb_reg, max_trap_level,
      lit(0, width: 3), max_cwp
    )
    clsp_version_rd_bus <= (_clsp_version_rd_bus_8 & clsp_version_rd_vld.replicate(64))
    ctu_spc_const_maskid <= mask_id
    _data_out_9 = ((((clsp_div_rd_bus | clsp_ctrl_rd_bus) | clsp_jsync_rd_bus) | clsp_dll_ctrl_rd_bus) | clsp_dsync_rd_bus)
    data_out <= ((_data_out_9 | clsp_dll_byp_rd_bus) | clsp_version_rd_bus)
    _ucb_rd_ack_vld_nxt_10 = ((((clsp_div_rd_vld | clsp_ctrl_rd_vld) | clsp_dll_byp_rd_vld) | clsp_dll_ctrl_rd_vld) | clsp_version_rd_vld)
    ucb_rd_ack_vld_nxt <= ((((_ucb_rd_ack_vld_nxt_10 | clsp_jsync_rd_vld) | clsp_dsync_rd_vld) | dbginit_rd_vld) & rst_l)
    ucb_data_out_nxt <= mux(ucb_rd_ack_vld_nxt, data_out, ucb_data_out)
    cdiv_vec_nxt <= case_expr(reg_cdiv, {
      2 => lit(0x243, width: 15),
      3 => lit(0x4310, width: 15),
      4 => lit(0x288, width: 15),
      5 => lit(0x4304, width: 15),
      6 => lit(0x1284, width: 15),
      7 => lit(0x4302, width: 15),
      8 => lit(0x282, width: 15),
      9 => lit(0x4242, width: 15),
      10 => lit(0x242, width: 15),
      11 => lit(0x4822, width: 15),
      12 => lit(0x822, width: 15),
      13 => lit(0x6422, width: 15),
      14 => lit(0x2422, width: 15),
      15 => lit(0x7222, width: 15),
      16 => lit(0x3222, width: 15),
      17 => lit(0x6222, width: 15),
      18 => lit(0x2222, width: 15),
      19 => lit(0x4422, width: 15),
      20 => lit(0x422, width: 15),
      21 => lit(0x5222, width: 15),
      22 => lit(0x1222, width: 15),
      23 => lit(0x4222, width: 15)
    }, default: lit(0x222, width: 15), width: 15)
    jdiv_vec_nxt <= case_expr(reg_jdiv, {
      2 => lit(0x243, width: 15),
      3 => lit(0x4310, width: 15),
      4 => lit(0x288, width: 15),
      5 => lit(0x4304, width: 15),
      6 => lit(0x1284, width: 15),
      7 => lit(0x4302, width: 15),
      8 => lit(0x282, width: 15),
      9 => lit(0x4242, width: 15),
      10 => lit(0x242, width: 15),
      11 => lit(0x4822, width: 15),
      12 => lit(0x822, width: 15),
      13 => lit(0x6422, width: 15),
      14 => lit(0x2422, width: 15),
      15 => lit(0x7222, width: 15),
      16 => lit(0x3222, width: 15),
      17 => lit(0x6222, width: 15),
      18 => lit(0x2222, width: 15),
      19 => lit(0x4422, width: 15),
      20 => lit(0x422, width: 15),
      21 => lit(0x5222, width: 15),
      22 => lit(0x1222, width: 15),
      23 => lit(0x4222, width: 15)
    }, default: lit(0x222, width: 15), width: 15)
    ddiv_vec_nxt <= case_expr(reg_ddiv, {
      2 => lit(0x243, width: 15),
      3 => lit(0x4310, width: 15),
      4 => lit(0x288, width: 15),
      5 => lit(0x4304, width: 15),
      6 => lit(0x1284, width: 15),
      7 => lit(0x4302, width: 15),
      8 => lit(0x282, width: 15),
      9 => lit(0x4242, width: 15),
      10 => lit(0x242, width: 15),
      11 => lit(0x4822, width: 15),
      12 => lit(0x822, width: 15),
      13 => lit(0x6422, width: 15),
      14 => lit(0x2422, width: 15),
      15 => lit(0x7222, width: 15),
      16 => lit(0x3222, width: 15),
      17 => lit(0x6222, width: 15),
      18 => lit(0x2222, width: 15),
      19 => lit(0x4422, width: 15),
      20 => lit(0x422, width: 15),
      21 => lit(0x5222, width: 15),
      22 => lit(0x1222, width: 15),
      23 => lit(0x4222, width: 15)
    }, default: lit(0x222, width: 15), width: 15)
    stretch_cnt_vec_nxt <= case_expr(clk_stretch_cnt_val, {
      2 => lit(0x243, width: 15),
      3 => lit(0x4310, width: 15),
      4 => lit(0x288, width: 15),
      5 => lit(0x4304, width: 15),
      6 => lit(0x1284, width: 15),
      7 => lit(0x4302, width: 15),
      8 => lit(0x282, width: 15),
      9 => lit(0x4242, width: 15),
      10 => lit(0x242, width: 15),
      11 => lit(0x4822, width: 15),
      12 => lit(0x822, width: 15),
      13 => lit(0x6422, width: 15),
      14 => lit(0x2422, width: 15),
      15 => lit(0x7222, width: 15),
      16 => lit(0x3222, width: 15),
      17 => lit(0x6222, width: 15),
      18 => lit(0x2222, width: 15),
      19 => lit(0x4422, width: 15),
      20 => lit(0x422, width: 15),
      21 => lit(0x5222, width: 15),
      22 => lit(0x1222, width: 15),
      23 => lit(0x4222, width: 15)
    }, default: lit(0x222, width: 15), width: 15)
    se_bar <= (~se)
    stretch_cnt_vec <= (se_bar.replicate(15) & stretch_cnt_vec_pre)
    mult_rst_l <= mux(bypclksel_sync, jbus_mult_rst_l, start_clk_early_jl)
    lcm_cnt_minus_1 <= (lcm_cnt - lit(1, width: 10))
    lcm_cnt_nxt <= mux(cnt_ld, shadreg_div_jmult, mux(reduce_or(lcm_cnt[9..1]), lcm_cnt_minus_1, shadreg_div_jmult))
    lcm_cnt_zero <= (~reduce_or(lcm_cnt[9..1]))
    grst_en_window_nxt <= mux((de_grst_jsync_edge & lcm_cnt_zero), lit(1, width: 1), mux((lcm_cnt_zero & grst_en_window), lit(0, width: 1), grst_en_window))
    jbus_grst_jl_l_nxt <= mux(a_grst_jl, lit(0, width: 1), mux(((lcm_cnt == lit(3, width: 10)) & grst_en_window), lit(1, width: 1), jbus_grst_jl_l))
    dbginit_en_window_nxt <= mux((de_dbginit_jsync_edge & lcm_cnt_zero), lit(1, width: 1), mux((lcm_cnt_zero & dbginit_en_window), lit(0, width: 1), dbginit_en_window))
    jbus_dbginit_jl_l_nxt <= mux((a_dbginit_jl | a_grst_jl), lit(0, width: 1), mux(((lcm_cnt == lit(3, width: 10)) & dbginit_en_window), lit(1, width: 1), jbus_dbginit_jl_l))
    jtag_clsp_stop_id_vld_1sht <= ((jtag_clsp_stop_id_vld_jl & jtag_clsp_stop_id_vld_jl_dly_l) & start_clk_jl)
    new_id_nxt <= mux(jtag_clsp_stop_id_vld_1sht, jtag_clsp_stop_id, new_id)
    jtag_clsp_stop_id_decoded <= case_expr(new_id, {
      0 => lit(1, width: 31),
      1 => lit(2, width: 31),
      2 => lit(4, width: 31),
      3 => lit(8, width: 31),
      4 => lit(16, width: 31),
      5 => lit(32, width: 31),
      6 => lit(64, width: 31),
      7 => lit(128, width: 31),
      8 => lit(0x100, width: 31),
      9 => lit(0x200, width: 31),
      10 => lit(0x400, width: 31),
      11 => lit(0x800, width: 31),
      12 => lit(0x1000, width: 31),
      13 => lit(0x2000, width: 31),
      14 => lit(0x4000, width: 31),
      15 => lit(0x8000, width: 31),
      16 => lit(0x10000, width: 31),
      17 => lit(0x20000, width: 31),
      18 => lit(0x40000, width: 31),
      19 => lit(0x80000, width: 31),
      20 => lit(0x100000, width: 31),
      21 => lit(0x200000, width: 31),
      22 => lit(0x400000, width: 31),
      23 => lit(0x800000, width: 31),
      27 => lit(0x1000000, width: 31),
      30 => lit(0x4000000, width: 31),
      29 => lit(0x2000000, width: 31),
      31 => lit(0x8000000, width: 31),
      32 => lit(0x10000000, width: 31),
      33 => lit(0x20000000, width: 31),
      34 => lit(0x40000000, width: 31)
    }, default: lit(0, width: 31), width: 31)
    reg_cdiv <= mux(physical_accelerate, lit(2, width: 5), normal_reg_cdiv)
    reg_div_cmult <= mux(physical_accelerate, lit(168, width: 14), normal_reg_div_cmult)
    reg_cdiv_vec <= mux(physical_accelerate, lit(0x203, width: 15), normal_reg_cdiv_vec)
    reg_ddiv <= mux(physical_accelerate, lit(14, width: 5), normal_reg_ddiv)
    reg_div_dmult <= mux(physical_accelerate, lit(24, width: 10), normal_reg_div_dmult)
    reg_ddiv_vec <= mux(physical_accelerate, lit(0x2422, width: 15), normal_reg_ddiv_vec)
    reg_jdiv <= mux(physical_accelerate, lit(12, width: 5), normal_reg_jdiv)
    reg_div_jmult <= mux(physical_accelerate, lit(28, width: 10), normal_reg_div_jmult)
    reg_jdiv_vec <= mux(physical_accelerate, lit(0x822, width: 15), normal_reg_jdiv_vec)
    jsync_reg_init <= mux(physical_accelerate, lit(4, width: 5), normal_jsync_reg_init)
    jsync_reg_period <= mux(physical_accelerate, lit(5, width: 5), normal_jsync_reg_period)
    jsync_reg_tx0 <= mux(physical_accelerate, lit(2, width: 5), normal_jsync_reg_tx0)
    jsync_reg_tx1 <= mux(physical_accelerate, lit(2, width: 5), normal_jsync_reg_tx1)
    jsync_reg_tx2 <= mux(physical_accelerate, lit(2, width: 5), normal_jsync_reg_tx2)
    dsync_reg_init <= mux(physical_accelerate, lit(5, width: 5), normal_dsync_reg_init)
    dsync_reg_period <= mux(physical_accelerate, lit(6, width: 5), normal_dsync_reg_period)
    dsync_reg_tx0 <= mux(physical_accelerate, lit(1, width: 5), normal_dsync_reg_tx0)
    dsync_reg_tx1 <= mux(physical_accelerate, lit(1, width: 5), normal_dsync_reg_tx1)
    dsync_reg_tx2 <= mux(physical_accelerate, lit(1, width: 5), normal_dsync_reg_tx2)
    u_clk_stretch_trig_din <= (io_clk_stretch & start_clk_jl)
    u_reg_cdiv_4_3_ff_din <= reg_cdiv_nxt[4..3]
    u_reg_cdiv_2_ff_din <= reg_cdiv_nxt[2]
    u_reg_cdiv_1_0_ff_din <= reg_cdiv_nxt[1..0]
    u_reg_div_cmult_13_6_ff_din <= reg_div_cmult_nxt[13..6]
    u_reg_div_cmult_5_ff_din <= reg_div_cmult_nxt[5]
    u_reg_div_cmult_4_0_ff_din <= reg_div_cmult_nxt[4..0]
    u_reg_div_dmult_9_4_ff_din <= reg_div_dmult_nxt[9..4]
    u_reg_div_dmult_3_ff_din <= reg_div_dmult_nxt[3]
    u_reg_div_dmult_2_0_ff_din <= reg_div_dmult_nxt[2..0]
    u_reg_div_jmult_9_4_ff_din <= reg_div_jmult_nxt[9..4]
    u_reg_div_jmult_3_ff_din <= reg_div_jmult_nxt[3]
    u_reg_div_jmult_2_0_ff_din <= reg_div_jmult_nxt[2..0]
    u_reg_jdiv_4_ff_din <= reg_jdiv_nxt[4]
    u_reg_jdiv_3_0_ff_din <= reg_jdiv_nxt[3..0]
    u_reg_ddiv_4_ff_din <= reg_ddiv_nxt[4]
    u_reg_ddiv_3_0_ff_din <= reg_ddiv_nxt[3..0]
    u_clk_stretch_cnt_val_4_2_ff_din <= clk_stretch_cnt_val_nxt[4..2]
    u_clk_stretch_cnt_val_1_ff_din <= clk_stretch_cnt_val_nxt[1]
    u_clk_stretch_cnt_val_0_ff_din <= clk_stretch_cnt_val_nxt[0]
    u_clsp_ddr3_dll_delay_2_ff_din <= clsp_ddr3_dll_delay_nxt[2]
    u_clsp_ddr3_dll_delay_1_0_ff_din <= clsp_ddr3_dll_delay_nxt[1..0]
    u_clsp_ddr2_dll_delay_2_ff_din <= clsp_ddr2_dll_delay_nxt[2]
    u_clsp_ddr2_dll_delay_1_0_ff_din <= clsp_ddr2_dll_delay_nxt[1..0]
    u_clsp_ddr1_dll_delay_2_ff_din <= clsp_ddr1_dll_delay_nxt[2]
    u_clsp_ddr1_dll_delay_1_0_ff_din <= clsp_ddr1_dll_delay_nxt[1..0]
    u_clsp_ddr0_dll_delay_2_ff_din <= clsp_ddr0_dll_delay_nxt[2]
    u_clsp_ddr0_dll_delay_1_0_ff_din <= clsp_ddr0_dll_delay_nxt[1..0]
    u_jsync_reg_rx2_1_ff_din <= jsync_reg_rx2_nxt[1]
    u_jsync_reg_rx2_0_ff_din <= jsync_reg_rx2_nxt[0]
    normal_jsync_reg_tx2 <= u_jsync_reg_tx2_4_0_ff_q
    u_jsync_reg_rx1_1_ff_din <= jsync_reg_rx1_nxt[1]
    u_jsync_reg_rx1_0_ff_din <= jsync_reg_rx1_nxt[0]
    normal_jsync_reg_tx1 <= u_jsync_reg_tx1_4_0_ff_q
    u_jsync_reg_rx0_1_ff_din <= jsync_reg_rx0_nxt[1]
    u_jsync_reg_rx0_0_ff_din <= jsync_reg_rx0_nxt[0]
    normal_jsync_reg_tx0 <= u_jsync_reg_tx0_4_0_ff_q
    u_jsync_reg_4_3_init_din <= jsync_reg_init_nxt[4..2]
    u_jsync_reg_2_1_init_din <= jsync_reg_init_nxt[1]
    u_jsync_reg_0_init_din <= jsync_reg_init_nxt[0]
    u_jsync_reg_4_2_period_din <= jsync_reg_period_nxt[4..2]
    u_jsync_reg_1_0_period_din <= jsync_reg_period_nxt[1..0]
    u_dsync_reg_rx2_1_ff_din <= dsync_reg_rx2_nxt[1]
    u_dsync_reg_rx2_0_ff_din <= dsync_reg_rx2_nxt[0]
    normal_dsync_reg_tx2 <= u_dsync_reg_tx2_4_0_ff_q
    u_dsync_reg_rx1_1_ff_din <= dsync_reg_rx1_nxt[1]
    u_dsync_reg_rx1_0_ff_din <= dsync_reg_rx1_nxt[0]
    normal_dsync_reg_tx1 <= u_dsync_reg_tx1_4_0_ff_q
    u_dsync_reg_rx0_1_ff_din <= dsync_reg_rx0_nxt[1]
    u_dsync_reg_rx0_0_ff_din <= dsync_reg_rx0_nxt[0]
    normal_dsync_reg_tx0 <= u_dsync_reg_tx0_4_0_ff_q
    u_dsync_reg_4_2_init_din <= dsync_reg_init_nxt[4..2]
    u_dsync_reg_1_init_din <= dsync_reg_init_nxt[1]
    u_dsync_reg_0_init_din <= dsync_reg_init_nxt[0]
    u_dsync_reg_4_2_period_din <= dsync_reg_period_nxt[4..2]
    u_dsync_reg_1_0_period_din <= dsync_reg_period_nxt[1..0]
    ucb_data_out <= u_ucb_data_out_ff_q
    u_cdiv_vec_14_10_din <= cdiv_vec_nxt[14..10]
    u_cdiv_vec_9_din <= cdiv_vec_nxt[9]
    u_cdiv_vec_8_din <= cdiv_vec_nxt[8]
    u_cdiv_vec_7_din <= cdiv_vec_nxt[7]
    u_cdiv_vec_6_4_din <= cdiv_vec_nxt[6..4]
    u_cdiv_vec_3_din <= cdiv_vec_nxt[3]
    u_cdiv_vec_2_0_din <= cdiv_vec_nxt[2..0]
    u_jdiv_vec_14_din <= jdiv_vec_nxt[14]
    u_jdiv_vec_13_12_din <= jdiv_vec_nxt[13..12]
    u_jdiv_vec_11_10_din <= jdiv_vec_nxt[11..10]
    u_jdiv_vec_9_din <= jdiv_vec_nxt[9]
    u_jdiv_vec_8_6_din <= jdiv_vec_nxt[8..6]
    u_jdiv_vec_5_din <= jdiv_vec_nxt[5]
    u_jdiv_vec_4_2_din <= jdiv_vec_nxt[4..2]
    u_jdiv_vec_1_din <= jdiv_vec_nxt[1]
    u_jdiv_vec_0_din <= jdiv_vec_nxt[0]
    u_ddiv_vec_14_din <= ddiv_vec_nxt[14]
    u_ddiv_vec_13_12_din <= ddiv_vec_nxt[13..12]
    u_ddiv_vec_11_10_din <= ddiv_vec_nxt[11..10]
    u_ddiv_vec_9_din <= ddiv_vec_nxt[9]
    u_ddiv_vec_8_6_din <= ddiv_vec_nxt[8..6]
    u_ddiv_vec_5_din <= ddiv_vec_nxt[5]
    u_ddiv_vec_4_2_din <= ddiv_vec_nxt[4..2]
    u_ddiv_vec_1_din <= ddiv_vec_nxt[1]
    u_ddiv_vec_0_din <= ddiv_vec_nxt[0]
    u_stretch_cnt_vec_14_10_din <= stretch_cnt_vec_nxt[14..10]
    u_stretch_cnt_vec_9_din <= stretch_cnt_vec_nxt[9]
    u_stretch_cnt_vec_8_2_din <= stretch_cnt_vec_nxt[8..2]
    u_stretch_cnt_vec_1_0_din <= stretch_cnt_vec_nxt[1..0]
    u_cnt_ld_din <= lit(0, width: 1)
    u_jtag_clsp_stop_id_vld_dly_din <= (~jtag_clsp_stop_id_vld_jl)
    normal_reg_cdiv <= cat(u_reg_cdiv_4_3_ff_q, u_reg_cdiv_2_ff_q, u_reg_cdiv_1_0_ff_q)
    normal_reg_div_cmult <= cat(u_reg_div_cmult_13_6_ff_q, u_reg_div_cmult_5_ff_q, u_reg_div_cmult_4_0_ff_q)
    normal_reg_div_dmult <= cat(u_reg_div_dmult_9_4_ff_q, u_reg_div_dmult_3_ff_q, u_reg_div_dmult_2_0_ff_q)
    normal_reg_div_jmult <= cat(u_reg_div_jmult_9_4_ff_q, u_reg_div_jmult_3_ff_q, u_reg_div_jmult_2_0_ff_q)
    normal_reg_jdiv <= cat(u_reg_jdiv_4_ff_q, u_reg_jdiv_3_0_ff_q)
    normal_reg_ddiv <= cat(u_reg_ddiv_4_ff_q, u_reg_ddiv_3_0_ff_q)
    clk_stretch_cnt_val <= cat(u_clk_stretch_cnt_val_4_2_ff_q, u_clk_stretch_cnt_val_1_ff_q, u_clk_stretch_cnt_val_0_ff_q)
    clsp_ddr3_dll_delayctr_jl <= cat(u_clsp_ddr3_dll_delay_2_ff_q, u_clsp_ddr3_dll_delay_1_0_ff_q)
    clsp_ddr2_dll_delayctr_jl <= cat(u_clsp_ddr2_dll_delay_2_ff_q, u_clsp_ddr2_dll_delay_1_0_ff_q)
    clsp_ddr1_dll_delayctr_jl <= cat(u_clsp_ddr1_dll_delay_2_ff_q, u_clsp_ddr1_dll_delay_1_0_ff_q)
    clsp_ddr0_dll_delayctr_jl <= cat(u_clsp_ddr0_dll_delay_2_ff_q, u_clsp_ddr0_dll_delay_1_0_ff_q)
    jsync_reg_rx2 <= cat(u_jsync_reg_rx2_1_ff_q, u_jsync_reg_rx2_0_ff_q)
    jsync_reg_rx1 <= cat(u_jsync_reg_rx1_1_ff_q, u_jsync_reg_rx1_0_ff_q)
    jsync_reg_rx0 <= cat(u_jsync_reg_rx0_1_ff_q, u_jsync_reg_rx0_0_ff_q)
    normal_jsync_reg_init <= cat(u_jsync_reg_4_3_init_q, u_jsync_reg_2_1_init_q, u_jsync_reg_0_init_q)
    normal_jsync_reg_period <= cat(u_jsync_reg_4_2_period_q, u_jsync_reg_1_0_period_q)
    dsync_reg_rx2 <= cat(u_dsync_reg_rx2_1_ff_q, u_dsync_reg_rx2_0_ff_q)
    dsync_reg_rx1 <= cat(u_dsync_reg_rx1_1_ff_q, u_dsync_reg_rx1_0_ff_q)
    dsync_reg_rx0 <= cat(u_dsync_reg_rx0_1_ff_q, u_dsync_reg_rx0_0_ff_q)
    normal_dsync_reg_init <= cat(u_dsync_reg_4_2_init_q, u_dsync_reg_1_init_q, u_dsync_reg_0_init_q)
    normal_dsync_reg_period <= cat(u_dsync_reg_4_2_period_q, u_dsync_reg_1_0_period_q)
    normal_reg_cdiv_vec <= cat(
      u_cdiv_vec_14_10_q, u_cdiv_vec_9_q, u_cdiv_vec_8_q, u_cdiv_vec_7_q, u_cdiv_vec_6_4_q,
      u_cdiv_vec_3_q, u_cdiv_vec_2_0_q
    )
    normal_reg_jdiv_vec <= cat(
      u_jdiv_vec_14_q, u_jdiv_vec_13_12_q, u_jdiv_vec_11_10_q, u_jdiv_vec_9_q, u_jdiv_vec_8_6_q,
      u_jdiv_vec_5_q, u_jdiv_vec_4_2_q, u_jdiv_vec_1_q, u_jdiv_vec_0_q
    )
    normal_reg_ddiv_vec <= cat(
      u_ddiv_vec_14_q, u_ddiv_vec_13_12_q, u_ddiv_vec_11_10_q, u_ddiv_vec_9_q, u_ddiv_vec_8_6_q,
      u_ddiv_vec_5_q, u_ddiv_vec_4_2_q, u_ddiv_vec_1_q, u_ddiv_vec_0_q
    )
    stretch_cnt_vec_pre <= cat(
      u_stretch_cnt_vec_14_10_q, u_stretch_cnt_vec_9_q, u_stretch_cnt_vec_8_2_q,
      u_stretch_cnt_vec_1_0_q
    )
  end
end
