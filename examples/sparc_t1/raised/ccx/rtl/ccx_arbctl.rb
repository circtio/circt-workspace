# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ccx_arbctl.v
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

# design/sys/iop/ccx/rtl/ccx_arbctl.v:46 (fixed configuration)
class CcxArbctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_arbctl"
  end

  output :scan_out
  output :arbctl_atom, width: 8
  output :reset_d1
  output :direction
  output :wrptr_l, width: 16
  output :rdptr, width: 16
  output :fifo_sel15_12
  output :fifo_sel11_8
  output :fifo_sel7_4
  output :fifo_sel3_0
  output :fifo_bypass
  output :fifo_bypass_l
  output :fifo_valid
  output :qfull, width: 8
  output :input_req_sel
  output :input_req_sel_d1
  output :fifo_req_sel
  output :current_req_sel
  output :stall_a
  output :ccx_dest_data_rdy_x
  output :ccx_dest_atom_x
  output :arb_dp_q0_hold_a, width: 8
  output :arb_dp_qsel0_a, width: 8
  output :arb_dp_qsel1_a, width: 8
  output :arb_dp_shift_x, width: 8
  input :src7_arb_atom_q
  input :src6_arb_atom_q
  input :src5_arb_atom_q
  input :src4_arb_atom_q
  input :src3_arb_atom_q
  input :src2_arb_atom_q
  input :src1_arb_atom_q
  input :src0_arb_atom_q
  input :src7_arb_req_q
  input :src6_arb_req_q
  input :src5_arb_req_q
  input :src4_arb_req_q
  input :src3_arb_req_q
  input :src2_arb_req_q
  input :src1_arb_req_q
  input :src0_arb_req_q
  input :stall1_q
  input :stall2_q
  input :ccx_dest_data_rdy_a
  input :ccx_dest_atom_a
  input :grant_a, width: 8
  input :req_pkt_empty
  input :inreg_req_vld_d1
  input :reset_l
  input :rclk
  input :adbginit_l
  input :se

  wire :reset
  wire :dbginit
  wire :fifo_rd_vld_d1
  wire :fifo_wr_vld_d1
  wire :fifo_empty_d1
  wire :fifo_empty_d1_l
  wire :fifo_empty_d2
  wire :fifo_bypass_d1
  wire :rdptr_mux, width: 5
  wire :rdptr_d1, width: 5
  wire :rdptr_inc, width: 5
  wire :rdptr_inc_d1, width: 5
  wire :wrptr, width: 5
  wire :wrptr_d1, width: 5
  wire :wrptr_inc, width: 5
  wire :wr_en
  wire :wr_en_d1
  wire :rd_en
  wire :rd_en_d1
  wire :wrptr_dcd, width: 16
  wire :current_req_sel_d1
  wire :fifo_req_sel_d1
  wire :direction_in
  wire :stall1_a
  wire :stall2_a
  wire :wrap_wren
  wire :rdptr_dcd_3
  wire :rdptr_dcd_7
  wire :rdptr_dcd_11
  wire :rdptr_dcd_15
  wire :atom_a, width: 8
  wire :ctl_qsel0_a, width: 8
  wire :ctl_qsel1_a_l, width: 8
  wire :ctl_shift_a, width: 8
  wire :ccx_reset_l_d1
  wire :ccx_reset2_l_d1
  wire :dbginit_d1
  wire :ff_rstl_si
  wire :ff_rstl2_si
  wire :dff_ccx_com_dir_se
  wire :dff_ccx_com_dir_si
  wire :dff_ccx_com_dr_se
  wire :dff_ccx_com_dr_si
  wire :dff_ccx_atom_dr_se
  wire :dff_ccx_atom_dr_si
  wire :dff_ccx_arb_stall1_se
  wire :dff_ccx_arb_stall1_si
  wire :dff_ccx_arb_stall2_se
  wire :dff_ccx_arb_stall2_si
  wire :dff_ccx_arb_inpsel_se
  wire :dff_ccx_arb_inpsel_si
  wire :dff_ccx_com_fifo_wrptrd1_q, width: 5
  wire :dff_ccx_com_fifo_wrptrd1_se
  wire :dff_ccx_com_fifo_wrptrd1_si, width: 5
  wire :dff_ccx_com_fifo_rdptrd1_q, width: 5
  wire :dff_ccx_com_fifo_rdptrd1_se
  wire :dff_ccx_com_fifo_rdptrd1_si, width: 5
  wire :dff_ccx_com_fifo_wrend1_se
  wire :dff_ccx_com_fifo_wrend1_si
  wire :dff_ccx_com_fifo_rdend1_se
  wire :dff_ccx_com_fifo_rdend1_si
  wire :dff_ccx_com_fifo_emptyd1_se
  wire :dff_ccx_com_fifo_emptyd1_si
  wire :dff_ccx_com_fifo_bypassd1_se
  wire :dff_ccx_com_fifo_bypassd1_si
  wire :dff_ccx_com_fifo_fifoseld1_se
  wire :dff_ccx_com_fifo_fifoseld1_si
  wire :dff_ccx_com_fifo_currseld1_se
  wire :dff_ccx_com_fifo_currseld1_si
  wire :dff_ccx_rdptr_incd1_q, width: 5
  wire :dff_ccx_rdptr_incd1_se
  wire :dff_ccx_rdptr_incd1_si, width: 5
  wire :q0_qfull
  wire :q0_qsel0
  wire :q0_qsel1
  wire :q0_shift_x
  wire :q0_ctl_qsel0_a
  wire :q0_ctl_qsel1_a_l
  wire :q0_ctl_shift_a
  wire :q0_q0_hold_a
  wire :q0_atom_a
  wire :q0_grant_a
  wire :q1_qfull
  wire :q1_qsel0
  wire :q1_qsel1
  wire :q1_shift_x
  wire :q1_ctl_qsel0_a
  wire :q1_ctl_qsel1_a_l
  wire :q1_ctl_shift_a
  wire :q1_q0_hold_a
  wire :q1_atom_a
  wire :q1_grant_a
  wire :q2_qfull
  wire :q2_qsel0
  wire :q2_qsel1
  wire :q2_shift_x
  wire :q2_ctl_qsel0_a
  wire :q2_ctl_qsel1_a_l
  wire :q2_ctl_shift_a
  wire :q2_q0_hold_a
  wire :q2_atom_a
  wire :q2_grant_a
  wire :q3_qfull
  wire :q3_qsel0
  wire :q3_qsel1
  wire :q3_shift_x
  wire :q3_ctl_qsel0_a
  wire :q3_ctl_qsel1_a_l
  wire :q3_ctl_shift_a
  wire :q3_q0_hold_a
  wire :q3_atom_a
  wire :q3_grant_a
  wire :q4_qfull
  wire :q4_qsel0
  wire :q4_qsel1
  wire :q4_shift_x
  wire :q4_ctl_qsel0_a
  wire :q4_ctl_qsel1_a_l
  wire :q4_ctl_shift_a
  wire :q4_q0_hold_a
  wire :q4_atom_a
  wire :q4_grant_a
  wire :q5_qfull
  wire :q5_qsel0
  wire :q5_qsel1
  wire :q5_shift_x
  wire :q5_ctl_qsel0_a
  wire :q5_ctl_qsel1_a_l
  wire :q5_ctl_shift_a
  wire :q5_q0_hold_a
  wire :q5_atom_a
  wire :q5_grant_a
  wire :q6_qfull
  wire :q6_qsel0
  wire :q6_qsel1
  wire :q6_shift_x
  wire :q6_ctl_qsel0_a
  wire :q6_ctl_qsel1_a_l
  wire :q6_ctl_shift_a
  wire :q6_q0_hold_a
  wire :q6_atom_a
  wire :q6_grant_a
  wire :q7_qfull
  wire :q7_qsel0
  wire :q7_qsel1
  wire :q7_shift_x
  wire :q7_ctl_qsel0_a
  wire :q7_ctl_qsel1_a_l
  wire :q7_ctl_shift_a
  wire :q7_q0_hold_a
  wire :q7_atom_a
  wire :q7_grant_a
  wire :atomq0_q0_dataout
  wire :atomq0_ctl_qsel1_a_l
  wire :atomq0_ctl_qsel0_a
  wire :atomq0_ctl_shift_a
  wire :atomq0_atom_a
  wire :atomq1_q0_dataout
  wire :atomq1_ctl_qsel1_a_l
  wire :atomq1_ctl_qsel0_a
  wire :atomq1_ctl_shift_a
  wire :atomq1_atom_a
  wire :atomq2_q0_dataout
  wire :atomq2_ctl_qsel1_a_l
  wire :atomq2_ctl_qsel0_a
  wire :atomq2_ctl_shift_a
  wire :atomq2_atom_a
  wire :atomq3_q0_dataout
  wire :atomq3_ctl_qsel1_a_l
  wire :atomq3_ctl_qsel0_a
  wire :atomq3_ctl_shift_a
  wire :atomq3_atom_a
  wire :atomq4_q0_dataout
  wire :atomq4_ctl_qsel1_a_l
  wire :atomq4_ctl_qsel0_a
  wire :atomq4_ctl_shift_a
  wire :atomq4_atom_a
  wire :atomq5_q0_dataout
  wire :atomq5_ctl_qsel1_a_l
  wire :atomq5_ctl_qsel0_a
  wire :atomq5_ctl_shift_a
  wire :atomq5_atom_a
  wire :atomq6_q0_dataout
  wire :atomq6_ctl_qsel1_a_l
  wire :atomq6_ctl_qsel0_a
  wire :atomq6_ctl_shift_a
  wire :atomq6_atom_a
  wire :atomq7_q0_dataout
  wire :atomq7_ctl_qsel1_a_l
  wire :atomq7_ctl_qsel0_a
  wire :atomq7_ctl_shift_a
  wire :atomq7_atom_a
  wire :rdptr_inc_0_0
  wire :rdptr_inc_1_1
  wire :rdptr_inc_2_2
  wire :rdptr_inc_3_3
  wire :rdptr_inc_4_4
  wire :wrptr_inc_0_0
  wire :wrptr_inc_1_1
  wire :wrptr_inc_2_2
  wire :wrptr_inc_3_3
  wire :wrptr_inc_4_4
  wire :wrptr_dcd_0_0
  wire :wrptr_dcd_1_1
  wire :wrptr_dcd_2_2
  wire :wrptr_dcd_3_3
  wire :wrptr_dcd_4_4
  wire :wrptr_dcd_5_5
  wire :wrptr_dcd_6_6
  wire :wrptr_dcd_7_7
  wire :wrptr_dcd_8_8
  wire :wrptr_dcd_9_9
  wire :wrptr_dcd_10_10
  wire :wrptr_dcd_11_11
  wire :wrptr_dcd_12_12
  wire :wrptr_dcd_13_13
  wire :wrptr_dcd_14_14
  wire :wrptr_dcd_15_15
  wire :rdptr_0_0
  wire :rdptr_1_1
  wire :rdptr_2_2
  wire :rdptr_3_3
  wire :rdptr_4_4
  wire :rdptr_5_5
  wire :rdptr_6_6
  wire :rdptr_7_7
  wire :rdptr_8_8
  wire :rdptr_9_9
  wire :rdptr_10_10
  wire :rdptr_11_11
  wire :rdptr_12_12
  wire :rdptr_13_13
  wire :rdptr_14_14
  wire :rdptr_15_15

  instance :ff_rstl, DffrlAsync, SIZE: 1
  port :reset_l => [:ff_rstl, :din]
  port :rclk => [:ff_rstl, :clk]
  port :adbginit_l => [:ff_rstl, :rst_l]
  port [:ff_rstl, :q] => :ccx_reset_l_d1
  port :se => [:ff_rstl, :se]
  port :ff_rstl_si => [:ff_rstl, :si]

  instance :ff_rstl2, DffrlAsync, SIZE: 1
  port :reset_l => [:ff_rstl2, :din]
  port :rclk => [:ff_rstl2, :clk]
  port :adbginit_l => [:ff_rstl2, :rst_l]
  port [:ff_rstl2, :q] => :ccx_reset2_l_d1
  port :se => [:ff_rstl2, :se]
  port :ff_rstl2_si => [:ff_rstl2, :si]

  instance :dff_ccx_com_dir, DffS0, SIZE: 1
  port :direction_in => [:dff_ccx_com_dir, :din]
  port :rclk => [:dff_ccx_com_dir, :clk]
  port [:dff_ccx_com_dir, :q] => :direction
  port :dff_ccx_com_dir_se => [:dff_ccx_com_dir, :se]
  port :dff_ccx_com_dir_si => [:dff_ccx_com_dir, :si]

  instance :dff_ccx_com_dr, DffS0, SIZE: 1
  port :ccx_dest_data_rdy_a => [:dff_ccx_com_dr, :din]
  port :rclk => [:dff_ccx_com_dr, :clk]
  port [:dff_ccx_com_dr, :q] => :ccx_dest_data_rdy_x
  port :dff_ccx_com_dr_se => [:dff_ccx_com_dr, :se]
  port :dff_ccx_com_dr_si => [:dff_ccx_com_dr, :si]

  instance :dff_ccx_atom_dr, DffS0, SIZE: 1
  port :ccx_dest_atom_a => [:dff_ccx_atom_dr, :din]
  port :rclk => [:dff_ccx_atom_dr, :clk]
  port [:dff_ccx_atom_dr, :q] => :ccx_dest_atom_x
  port :dff_ccx_atom_dr_se => [:dff_ccx_atom_dr, :se]
  port :dff_ccx_atom_dr_si => [:dff_ccx_atom_dr, :si]

  instance :dff_ccx_arb_stall1, DffS0, SIZE: 1
  port :stall1_q => [:dff_ccx_arb_stall1, :din]
  port :rclk => [:dff_ccx_arb_stall1, :clk]
  port [:dff_ccx_arb_stall1, :q] => :stall1_a
  port :dff_ccx_arb_stall1_se => [:dff_ccx_arb_stall1, :se]
  port :dff_ccx_arb_stall1_si => [:dff_ccx_arb_stall1, :si]

  instance :dff_ccx_arb_stall2, DffS0, SIZE: 1
  port :stall2_q => [:dff_ccx_arb_stall2, :din]
  port :rclk => [:dff_ccx_arb_stall2, :clk]
  port [:dff_ccx_arb_stall2, :q] => :stall2_a
  port :dff_ccx_arb_stall2_se => [:dff_ccx_arb_stall2, :se]
  port :dff_ccx_arb_stall2_si => [:dff_ccx_arb_stall2, :si]

  instance :dff_ccx_arb_inpsel, DffS0, SIZE: 1
  port :input_req_sel => [:dff_ccx_arb_inpsel, :din]
  port :rclk => [:dff_ccx_arb_inpsel, :clk]
  port [:dff_ccx_arb_inpsel, :q] => :input_req_sel_d1
  port :dff_ccx_arb_inpsel_se => [:dff_ccx_arb_inpsel, :se]
  port :dff_ccx_arb_inpsel_si => [:dff_ccx_arb_inpsel, :si]

  instance :dff_ccx_com_fifo_wrptrd1, DffS101, SIZE: 5
  port :wrptr => [:dff_ccx_com_fifo_wrptrd1, :din]
  port :rclk => [:dff_ccx_com_fifo_wrptrd1, :clk]
  port [:dff_ccx_com_fifo_wrptrd1, :q] => :dff_ccx_com_fifo_wrptrd1_q
  port :dff_ccx_com_fifo_wrptrd1_se => [:dff_ccx_com_fifo_wrptrd1, :se]
  port :dff_ccx_com_fifo_wrptrd1_si => [:dff_ccx_com_fifo_wrptrd1, :si]

  instance :dff_ccx_com_fifo_rdptrd1, DffS101, SIZE: 5
  port :rdptr_mux => [:dff_ccx_com_fifo_rdptrd1, :din]
  port :rclk => [:dff_ccx_com_fifo_rdptrd1, :clk]
  port [:dff_ccx_com_fifo_rdptrd1, :q] => :dff_ccx_com_fifo_rdptrd1_q
  port :dff_ccx_com_fifo_rdptrd1_se => [:dff_ccx_com_fifo_rdptrd1, :se]
  port :dff_ccx_com_fifo_rdptrd1_si => [:dff_ccx_com_fifo_rdptrd1, :si]

  instance :dff_ccx_com_fifo_wrend1, DffS0, SIZE: 1
  port :wr_en => [:dff_ccx_com_fifo_wrend1, :din]
  port :rclk => [:dff_ccx_com_fifo_wrend1, :clk]
  port [:dff_ccx_com_fifo_wrend1, :q] => :wr_en_d1
  port :dff_ccx_com_fifo_wrend1_se => [:dff_ccx_com_fifo_wrend1, :se]
  port :dff_ccx_com_fifo_wrend1_si => [:dff_ccx_com_fifo_wrend1, :si]

  instance :dff_ccx_com_fifo_rdend1, DffS0, SIZE: 1
  port :rd_en => [:dff_ccx_com_fifo_rdend1, :din]
  port :rclk => [:dff_ccx_com_fifo_rdend1, :clk]
  port [:dff_ccx_com_fifo_rdend1, :q] => :rd_en_d1
  port :dff_ccx_com_fifo_rdend1_se => [:dff_ccx_com_fifo_rdend1, :se]
  port :dff_ccx_com_fifo_rdend1_si => [:dff_ccx_com_fifo_rdend1, :si]

  instance :dff_ccx_com_fifo_emptyd1, DffS0, SIZE: 1
  port :fifo_empty_d1 => [:dff_ccx_com_fifo_emptyd1, :din]
  port :rclk => [:dff_ccx_com_fifo_emptyd1, :clk]
  port [:dff_ccx_com_fifo_emptyd1, :q] => :fifo_empty_d2
  port :dff_ccx_com_fifo_emptyd1_se => [:dff_ccx_com_fifo_emptyd1, :se]
  port :dff_ccx_com_fifo_emptyd1_si => [:dff_ccx_com_fifo_emptyd1, :si]

  instance :dff_ccx_com_fifo_bypassd1, DffS0, SIZE: 1
  port :fifo_bypass => [:dff_ccx_com_fifo_bypassd1, :din]
  port :rclk => [:dff_ccx_com_fifo_bypassd1, :clk]
  port [:dff_ccx_com_fifo_bypassd1, :q] => :fifo_bypass_d1
  port :dff_ccx_com_fifo_bypassd1_se => [:dff_ccx_com_fifo_bypassd1, :se]
  port :dff_ccx_com_fifo_bypassd1_si => [:dff_ccx_com_fifo_bypassd1, :si]

  instance :dff_ccx_com_fifo_fifoseld1, DffS0, SIZE: 1
  port :fifo_req_sel => [:dff_ccx_com_fifo_fifoseld1, :din]
  port :rclk => [:dff_ccx_com_fifo_fifoseld1, :clk]
  port [:dff_ccx_com_fifo_fifoseld1, :q] => :fifo_req_sel_d1
  port :dff_ccx_com_fifo_fifoseld1_se => [:dff_ccx_com_fifo_fifoseld1, :se]
  port :dff_ccx_com_fifo_fifoseld1_si => [:dff_ccx_com_fifo_fifoseld1, :si]

  instance :dff_ccx_com_fifo_currseld1, DffS0, SIZE: 1
  port :current_req_sel => [:dff_ccx_com_fifo_currseld1, :din]
  port :rclk => [:dff_ccx_com_fifo_currseld1, :clk]
  port [:dff_ccx_com_fifo_currseld1, :q] => :current_req_sel_d1
  port :dff_ccx_com_fifo_currseld1_se => [:dff_ccx_com_fifo_currseld1, :se]
  port :dff_ccx_com_fifo_currseld1_si => [:dff_ccx_com_fifo_currseld1, :si]

  instance :dff_ccx_rdptr_incd1, DffS101, SIZE: 5
  port :rdptr_inc => [:dff_ccx_rdptr_incd1, :din]
  port :rclk => [:dff_ccx_rdptr_incd1, :clk]
  port [:dff_ccx_rdptr_incd1, :q] => :dff_ccx_rdptr_incd1_q
  port :dff_ccx_rdptr_incd1_se => [:dff_ccx_rdptr_incd1, :se]
  port :dff_ccx_rdptr_incd1_si => [:dff_ccx_rdptr_incd1, :si]

  instance :q0, CcxArbSrcq
  port [:q0, :qfull] => :q0_qfull
  port [:q0, :qsel0] => :q0_qsel0
  port [:q0, :qsel1] => :q0_qsel1
  port [:q0, :shift_x] => :q0_shift_x
  port [:q0, :ctl_qsel0_a] => :q0_ctl_qsel0_a
  port [:q0, :ctl_qsel1_a_l] => :q0_ctl_qsel1_a_l
  port [:q0, :ctl_shift_a] => :q0_ctl_shift_a
  port [:q0, :q0_hold_a] => :q0_q0_hold_a
  port [:q0, :atom_a] => :q0_atom_a
  port :src0_arb_req_q => [:q0, :req_q]
  port :src0_arb_atom_q => [:q0, :atom_q]
  port :q0_grant_a => [:q0, :grant_a]
  port :rclk => [:q0, :rclk]
  port :reset_d1 => [:q0, :reset_d1]

  instance :q1, CcxArbSrcq
  port [:q1, :qfull] => :q1_qfull
  port [:q1, :qsel0] => :q1_qsel0
  port [:q1, :qsel1] => :q1_qsel1
  port [:q1, :shift_x] => :q1_shift_x
  port [:q1, :ctl_qsel0_a] => :q1_ctl_qsel0_a
  port [:q1, :ctl_qsel1_a_l] => :q1_ctl_qsel1_a_l
  port [:q1, :ctl_shift_a] => :q1_ctl_shift_a
  port [:q1, :q0_hold_a] => :q1_q0_hold_a
  port [:q1, :atom_a] => :q1_atom_a
  port :src1_arb_req_q => [:q1, :req_q]
  port :src1_arb_atom_q => [:q1, :atom_q]
  port :q1_grant_a => [:q1, :grant_a]
  port :rclk => [:q1, :rclk]
  port :reset_d1 => [:q1, :reset_d1]

  instance :q2, CcxArbSrcq
  port [:q2, :qfull] => :q2_qfull
  port [:q2, :qsel0] => :q2_qsel0
  port [:q2, :qsel1] => :q2_qsel1
  port [:q2, :shift_x] => :q2_shift_x
  port [:q2, :ctl_qsel0_a] => :q2_ctl_qsel0_a
  port [:q2, :ctl_qsel1_a_l] => :q2_ctl_qsel1_a_l
  port [:q2, :ctl_shift_a] => :q2_ctl_shift_a
  port [:q2, :q0_hold_a] => :q2_q0_hold_a
  port [:q2, :atom_a] => :q2_atom_a
  port :src2_arb_req_q => [:q2, :req_q]
  port :src2_arb_atom_q => [:q2, :atom_q]
  port :q2_grant_a => [:q2, :grant_a]
  port :rclk => [:q2, :rclk]
  port :reset_d1 => [:q2, :reset_d1]

  instance :q3, CcxArbSrcq
  port [:q3, :qfull] => :q3_qfull
  port [:q3, :qsel0] => :q3_qsel0
  port [:q3, :qsel1] => :q3_qsel1
  port [:q3, :shift_x] => :q3_shift_x
  port [:q3, :ctl_qsel0_a] => :q3_ctl_qsel0_a
  port [:q3, :ctl_qsel1_a_l] => :q3_ctl_qsel1_a_l
  port [:q3, :ctl_shift_a] => :q3_ctl_shift_a
  port [:q3, :q0_hold_a] => :q3_q0_hold_a
  port [:q3, :atom_a] => :q3_atom_a
  port :src3_arb_req_q => [:q3, :req_q]
  port :src3_arb_atom_q => [:q3, :atom_q]
  port :q3_grant_a => [:q3, :grant_a]
  port :rclk => [:q3, :rclk]
  port :reset_d1 => [:q3, :reset_d1]

  instance :q4, CcxArbSrcq
  port [:q4, :qfull] => :q4_qfull
  port [:q4, :qsel0] => :q4_qsel0
  port [:q4, :qsel1] => :q4_qsel1
  port [:q4, :shift_x] => :q4_shift_x
  port [:q4, :ctl_qsel0_a] => :q4_ctl_qsel0_a
  port [:q4, :ctl_qsel1_a_l] => :q4_ctl_qsel1_a_l
  port [:q4, :ctl_shift_a] => :q4_ctl_shift_a
  port [:q4, :q0_hold_a] => :q4_q0_hold_a
  port [:q4, :atom_a] => :q4_atom_a
  port :src4_arb_req_q => [:q4, :req_q]
  port :src4_arb_atom_q => [:q4, :atom_q]
  port :q4_grant_a => [:q4, :grant_a]
  port :rclk => [:q4, :rclk]
  port :reset_d1 => [:q4, :reset_d1]

  instance :q5, CcxArbSrcq
  port [:q5, :qfull] => :q5_qfull
  port [:q5, :qsel0] => :q5_qsel0
  port [:q5, :qsel1] => :q5_qsel1
  port [:q5, :shift_x] => :q5_shift_x
  port [:q5, :ctl_qsel0_a] => :q5_ctl_qsel0_a
  port [:q5, :ctl_qsel1_a_l] => :q5_ctl_qsel1_a_l
  port [:q5, :ctl_shift_a] => :q5_ctl_shift_a
  port [:q5, :q0_hold_a] => :q5_q0_hold_a
  port [:q5, :atom_a] => :q5_atom_a
  port :src5_arb_req_q => [:q5, :req_q]
  port :src5_arb_atom_q => [:q5, :atom_q]
  port :q5_grant_a => [:q5, :grant_a]
  port :rclk => [:q5, :rclk]
  port :reset_d1 => [:q5, :reset_d1]

  instance :q6, CcxArbSrcq
  port [:q6, :qfull] => :q6_qfull
  port [:q6, :qsel0] => :q6_qsel0
  port [:q6, :qsel1] => :q6_qsel1
  port [:q6, :shift_x] => :q6_shift_x
  port [:q6, :ctl_qsel0_a] => :q6_ctl_qsel0_a
  port [:q6, :ctl_qsel1_a_l] => :q6_ctl_qsel1_a_l
  port [:q6, :ctl_shift_a] => :q6_ctl_shift_a
  port [:q6, :q0_hold_a] => :q6_q0_hold_a
  port [:q6, :atom_a] => :q6_atom_a
  port :src6_arb_req_q => [:q6, :req_q]
  port :src6_arb_atom_q => [:q6, :atom_q]
  port :q6_grant_a => [:q6, :grant_a]
  port :rclk => [:q6, :rclk]
  port :reset_d1 => [:q6, :reset_d1]

  instance :q7, CcxArbSrcq
  port [:q7, :qfull] => :q7_qfull
  port [:q7, :qsel0] => :q7_qsel0
  port [:q7, :qsel1] => :q7_qsel1
  port [:q7, :shift_x] => :q7_shift_x
  port [:q7, :ctl_qsel0_a] => :q7_ctl_qsel0_a
  port [:q7, :ctl_qsel1_a_l] => :q7_ctl_qsel1_a_l
  port [:q7, :ctl_shift_a] => :q7_ctl_shift_a
  port [:q7, :q0_hold_a] => :q7_q0_hold_a
  port [:q7, :atom_a] => :q7_atom_a
  port :src7_arb_req_q => [:q7, :req_q]
  port :src7_arb_atom_q => [:q7, :atom_q]
  port :q7_grant_a => [:q7, :grant_a]
  port :rclk => [:q7, :rclk]
  port :reset_d1 => [:q7, :reset_d1]

  instance :atomq0, CcxArbAtomq
  port [:atomq0, :q0_dataout] => :atomq0_q0_dataout
  port :atomq0_ctl_qsel1_a_l => [:atomq0, :ctl_qsel1_a_l]
  port :atomq0_ctl_qsel0_a => [:atomq0, :ctl_qsel0_a]
  port :atomq0_ctl_shift_a => [:atomq0, :ctl_shift_a]
  port :atomq0_atom_a => [:atomq0, :atom_a]
  port :rclk => [:atomq0, :rclk]
  port :reset_d1 => [:atomq0, :reset_d1]

  instance :atomq1, CcxArbAtomq
  port [:atomq1, :q0_dataout] => :atomq1_q0_dataout
  port :atomq1_ctl_qsel1_a_l => [:atomq1, :ctl_qsel1_a_l]
  port :atomq1_ctl_qsel0_a => [:atomq1, :ctl_qsel0_a]
  port :atomq1_ctl_shift_a => [:atomq1, :ctl_shift_a]
  port :atomq1_atom_a => [:atomq1, :atom_a]
  port :rclk => [:atomq1, :rclk]
  port :reset_d1 => [:atomq1, :reset_d1]

  instance :atomq2, CcxArbAtomq
  port [:atomq2, :q0_dataout] => :atomq2_q0_dataout
  port :atomq2_ctl_qsel1_a_l => [:atomq2, :ctl_qsel1_a_l]
  port :atomq2_ctl_qsel0_a => [:atomq2, :ctl_qsel0_a]
  port :atomq2_ctl_shift_a => [:atomq2, :ctl_shift_a]
  port :atomq2_atom_a => [:atomq2, :atom_a]
  port :rclk => [:atomq2, :rclk]
  port :reset_d1 => [:atomq2, :reset_d1]

  instance :atomq3, CcxArbAtomq
  port [:atomq3, :q0_dataout] => :atomq3_q0_dataout
  port :atomq3_ctl_qsel1_a_l => [:atomq3, :ctl_qsel1_a_l]
  port :atomq3_ctl_qsel0_a => [:atomq3, :ctl_qsel0_a]
  port :atomq3_ctl_shift_a => [:atomq3, :ctl_shift_a]
  port :atomq3_atom_a => [:atomq3, :atom_a]
  port :rclk => [:atomq3, :rclk]
  port :reset_d1 => [:atomq3, :reset_d1]

  instance :atomq4, CcxArbAtomq
  port [:atomq4, :q0_dataout] => :atomq4_q0_dataout
  port :atomq4_ctl_qsel1_a_l => [:atomq4, :ctl_qsel1_a_l]
  port :atomq4_ctl_qsel0_a => [:atomq4, :ctl_qsel0_a]
  port :atomq4_ctl_shift_a => [:atomq4, :ctl_shift_a]
  port :atomq4_atom_a => [:atomq4, :atom_a]
  port :rclk => [:atomq4, :rclk]
  port :reset_d1 => [:atomq4, :reset_d1]

  instance :atomq5, CcxArbAtomq
  port [:atomq5, :q0_dataout] => :atomq5_q0_dataout
  port :atomq5_ctl_qsel1_a_l => [:atomq5, :ctl_qsel1_a_l]
  port :atomq5_ctl_qsel0_a => [:atomq5, :ctl_qsel0_a]
  port :atomq5_ctl_shift_a => [:atomq5, :ctl_shift_a]
  port :atomq5_atom_a => [:atomq5, :atom_a]
  port :rclk => [:atomq5, :rclk]
  port :reset_d1 => [:atomq5, :reset_d1]

  instance :atomq6, CcxArbAtomq
  port [:atomq6, :q0_dataout] => :atomq6_q0_dataout
  port :atomq6_ctl_qsel1_a_l => [:atomq6, :ctl_qsel1_a_l]
  port :atomq6_ctl_qsel0_a => [:atomq6, :ctl_qsel0_a]
  port :atomq6_ctl_shift_a => [:atomq6, :ctl_shift_a]
  port :atomq6_atom_a => [:atomq6, :atom_a]
  port :rclk => [:atomq6, :rclk]
  port :reset_d1 => [:atomq6, :reset_d1]

  instance :atomq7, CcxArbAtomq
  port [:atomq7, :q0_dataout] => :atomq7_q0_dataout
  port :atomq7_ctl_qsel1_a_l => [:atomq7, :ctl_qsel1_a_l]
  port :atomq7_ctl_qsel0_a => [:atomq7, :ctl_qsel0_a]
  port :atomq7_ctl_shift_a => [:atomq7, :ctl_shift_a]
  port :atomq7_atom_a => [:atomq7, :atom_a]
  port :rclk => [:atomq7, :rclk]
  port :reset_d1 => [:atomq7, :reset_d1]

  behavior do
    dbginit_d1 <= (~ccx_reset2_l_d1)
    reset_d1 <= (~ccx_reset_l_d1)
    direction_in <= ((~direction) | dbginit_d1)
    current_req_sel <= ((~req_pkt_empty) & (~reset_d1))
    fifo_req_sel <= ((req_pkt_empty & (fifo_valid & (~input_req_sel_d1))) & (~reset_d1))
    input_req_sel <= ((req_pkt_empty & (~(fifo_valid & (~input_req_sel_d1)))) | reset_d1)
    stall_a <= (stall1_a | stall2_a)
    fifo_rd_vld_d1 <= ((rd_en_d1 & (~fifo_bypass_d1)) & fifo_req_sel_d1)
    fifo_wr_vld_d1 <= (wr_en_d1 & (~(fifo_bypass_d1 & fifo_req_sel_d1)))
    fifo_empty_d1 <= reduce_and((~(wrptr ^ rdptr_mux)))
    fifo_empty_d1_l <= (~fifo_empty_d1)
    fifo_bypass <= (inreg_req_vld_d1 & fifo_empty_d1)
    fifo_bypass_l <= (~fifo_bypass)
    fifo_valid <= (inreg_req_vld_d1 | fifo_empty_d1_l)
    wrptr <= mux(((fifo_empty_d2 & (~fifo_wr_vld_d1)) | reset_d1), lit(0, width: 5), mux(fifo_wr_vld_d1, wrptr_inc, wrptr_d1))
    wrptr_l <= (~wrptr_dcd)
    rdptr_mux <= mux(((fifo_empty_d2 & (~fifo_wr_vld_d1)) | reset_d1), lit(0, width: 5), mux(fifo_rd_vld_d1, rdptr_inc_d1, rdptr_d1))
    rdptr_dcd_3 <= ((((~rdptr_mux[3]) & (~rdptr_mux[2])) & rdptr_mux[1]) & rdptr_mux[0])
    rdptr_dcd_7 <= ((((~rdptr_mux[3]) & rdptr_mux[2]) & rdptr_mux[1]) & rdptr_mux[0])
    rdptr_dcd_11 <= (((rdptr_mux[3] & (~rdptr_mux[2])) & rdptr_mux[1]) & rdptr_mux[0])
    rdptr_dcd_15 <= (((rdptr_mux[3] & rdptr_mux[2]) & rdptr_mux[1]) & rdptr_mux[0])
    fifo_sel15_12 <= reduce_or(cat(rdptr_dcd_15, cat(rdptr_14_14, rdptr_13_13, rdptr_12_12)))
    fifo_sel11_8 <= reduce_or(cat(rdptr_dcd_11, cat(rdptr_10_10, rdptr_9_9, rdptr_8_8)))
    fifo_sel7_4 <= reduce_or(cat(rdptr_dcd_7, cat(rdptr_6_6, rdptr_5_5, rdptr_4_4)))
    fifo_sel3_0 <= reduce_or(cat(rdptr_dcd_3, cat(rdptr_2_2, rdptr_1_1, rdptr_0_0)))
    wrap_wren <= ((~(reduce_and((~(wrptr[3..0] ^ rdptr_mux[3..0]))) & (wrptr_inc_4_4 ^ rdptr_inc_4_4))) | fifo_empty_d1)
    wr_en <= (((inreg_req_vld_d1 & (fifo_req_sel_d1 | current_req_sel_d1)) & wrap_wren) & (~reset_d1))
    rd_en <= (fifo_empty_d1_l & (~reset_d1))
    ff_rstl_si <= lit(0, width: 1)
    ff_rstl2_si <= lit(0, width: 1)
    dff_ccx_com_dir_se <= lit(0, width: 1)
    dff_ccx_com_dir_si <= lit(0, width: 1)
    dff_ccx_com_dr_se <= lit(0, width: 1)
    dff_ccx_com_dr_si <= lit(0, width: 1)
    dff_ccx_atom_dr_se <= lit(0, width: 1)
    dff_ccx_atom_dr_si <= lit(0, width: 1)
    dff_ccx_arb_stall1_se <= lit(0, width: 1)
    dff_ccx_arb_stall1_si <= lit(0, width: 1)
    dff_ccx_arb_stall2_se <= lit(0, width: 1)
    dff_ccx_arb_stall2_si <= lit(0, width: 1)
    dff_ccx_arb_inpsel_se <= lit(0, width: 1)
    dff_ccx_arb_inpsel_si <= lit(0, width: 1)
    wrptr_d1 <= dff_ccx_com_fifo_wrptrd1_q
    dff_ccx_com_fifo_wrptrd1_se <= lit(0, width: 1)
    dff_ccx_com_fifo_wrptrd1_si <= lit(0, width: 5)
    rdptr_d1 <= dff_ccx_com_fifo_rdptrd1_q
    dff_ccx_com_fifo_rdptrd1_se <= lit(0, width: 1)
    dff_ccx_com_fifo_rdptrd1_si <= lit(0, width: 5)
    dff_ccx_com_fifo_wrend1_se <= lit(0, width: 1)
    dff_ccx_com_fifo_wrend1_si <= lit(0, width: 1)
    dff_ccx_com_fifo_rdend1_se <= lit(0, width: 1)
    dff_ccx_com_fifo_rdend1_si <= lit(0, width: 1)
    dff_ccx_com_fifo_emptyd1_se <= lit(0, width: 1)
    dff_ccx_com_fifo_emptyd1_si <= lit(0, width: 1)
    dff_ccx_com_fifo_bypassd1_se <= lit(0, width: 1)
    dff_ccx_com_fifo_bypassd1_si <= lit(0, width: 1)
    dff_ccx_com_fifo_fifoseld1_se <= lit(0, width: 1)
    dff_ccx_com_fifo_fifoseld1_si <= lit(0, width: 1)
    dff_ccx_com_fifo_currseld1_se <= lit(0, width: 1)
    dff_ccx_com_fifo_currseld1_si <= lit(0, width: 1)
    rdptr_inc_d1 <= dff_ccx_rdptr_incd1_q
    dff_ccx_rdptr_incd1_se <= lit(0, width: 1)
    dff_ccx_rdptr_incd1_si <= lit(0, width: 5)
    q0_grant_a <= grant_a[0]
    q1_grant_a <= grant_a[1]
    q2_grant_a <= grant_a[2]
    q3_grant_a <= grant_a[3]
    q4_grant_a <= grant_a[4]
    q5_grant_a <= grant_a[5]
    q6_grant_a <= grant_a[6]
    q7_grant_a <= grant_a[7]
    atomq0_ctl_qsel1_a_l <= q0_ctl_qsel1_a_l
    atomq0_ctl_qsel0_a <= q0_ctl_qsel0_a
    atomq0_ctl_shift_a <= q0_ctl_shift_a
    atomq0_atom_a <= q0_atom_a
    atomq1_ctl_qsel1_a_l <= q1_ctl_qsel1_a_l
    atomq1_ctl_qsel0_a <= q1_ctl_qsel0_a
    atomq1_ctl_shift_a <= q1_ctl_shift_a
    atomq1_atom_a <= q1_atom_a
    atomq2_ctl_qsel1_a_l <= q2_ctl_qsel1_a_l
    atomq2_ctl_qsel0_a <= q2_ctl_qsel0_a
    atomq2_ctl_shift_a <= q2_ctl_shift_a
    atomq2_atom_a <= q2_atom_a
    atomq3_ctl_qsel1_a_l <= q3_ctl_qsel1_a_l
    atomq3_ctl_qsel0_a <= q3_ctl_qsel0_a
    atomq3_ctl_shift_a <= q3_ctl_shift_a
    atomq3_atom_a <= q3_atom_a
    atomq4_ctl_qsel1_a_l <= q4_ctl_qsel1_a_l
    atomq4_ctl_qsel0_a <= q4_ctl_qsel0_a
    atomq4_ctl_shift_a <= q4_ctl_shift_a
    atomq4_atom_a <= q4_atom_a
    atomq5_ctl_qsel1_a_l <= q5_ctl_qsel1_a_l
    atomq5_ctl_qsel0_a <= q5_ctl_qsel0_a
    atomq5_ctl_shift_a <= q5_ctl_shift_a
    atomq5_atom_a <= q5_atom_a
    atomq6_ctl_qsel1_a_l <= q6_ctl_qsel1_a_l
    atomq6_ctl_qsel0_a <= q6_ctl_qsel0_a
    atomq6_ctl_shift_a <= q6_ctl_shift_a
    atomq6_atom_a <= q6_atom_a
    atomq7_ctl_qsel1_a_l <= q7_ctl_qsel1_a_l
    atomq7_ctl_qsel0_a <= q7_ctl_qsel0_a
    atomq7_ctl_shift_a <= q7_ctl_shift_a
    atomq7_atom_a <= q7_atom_a
    rdptr_inc_0_0 <= (~rdptr_mux[0])
    rdptr_inc_1_1 <= (rdptr_mux[1] ^ rdptr_mux[0])
    rdptr_inc_2_2 <= (~((~reduce_and(rdptr_mux[1..0])) ^ rdptr_mux[2]))
    rdptr_inc_3_3 <= (~((~reduce_and(rdptr_mux[2..0])) ^ rdptr_mux[3]))
    rdptr_inc_4_4 <= (~((~reduce_and(rdptr_mux[3..0])) ^ rdptr_mux[4]))
    rdptr_inc <= cat(rdptr_inc_4_4, rdptr_inc_3_3, rdptr_inc_2_2, rdptr_inc_1_1, rdptr_inc_0_0)
    wrptr_inc_0_0 <= (~wrptr_d1[0])
    wrptr_inc_1_1 <= (wrptr_d1[1] ^ wrptr_d1[0])
    wrptr_inc_2_2 <= (~((~reduce_and(wrptr_d1[1..0])) ^ wrptr_d1[2]))
    wrptr_inc_3_3 <= (~((~reduce_and(wrptr_d1[2..0])) ^ wrptr_d1[3]))
    wrptr_inc_4_4 <= (~((~reduce_and(wrptr_d1[3..0])) ^ wrptr_d1[4]))
    wrptr_inc <= cat(wrptr_inc_4_4, wrptr_inc_3_3, wrptr_inc_2_2, wrptr_inc_1_1, wrptr_inc_0_0)
    wrptr_dcd_0_0 <= ((((~wrptr[3]) & (~wrptr[2])) & (~wrptr[1])) & (~wrptr[0]))
    wrptr_dcd_1_1 <= ((((~wrptr[3]) & (~wrptr[2])) & (~wrptr[1])) & wrptr[0])
    wrptr_dcd_2_2 <= ((((~wrptr[3]) & (~wrptr[2])) & wrptr[1]) & (~wrptr[0]))
    wrptr_dcd_3_3 <= ((((~wrptr[3]) & (~wrptr[2])) & wrptr[1]) & wrptr[0])
    wrptr_dcd_4_4 <= ((((~wrptr[3]) & wrptr[2]) & (~wrptr[1])) & (~wrptr[0]))
    wrptr_dcd_5_5 <= ((((~wrptr[3]) & wrptr[2]) & (~wrptr[1])) & wrptr[0])
    wrptr_dcd_6_6 <= ((((~wrptr[3]) & wrptr[2]) & wrptr[1]) & (~wrptr[0]))
    wrptr_dcd_7_7 <= ((((~wrptr[3]) & wrptr[2]) & wrptr[1]) & wrptr[0])
    wrptr_dcd_8_8 <= (((wrptr[3] & (~wrptr[2])) & (~wrptr[1])) & (~wrptr[0]))
    wrptr_dcd_9_9 <= (((wrptr[3] & (~wrptr[2])) & (~wrptr[1])) & wrptr[0])
    wrptr_dcd_10_10 <= (((wrptr[3] & (~wrptr[2])) & wrptr[1]) & (~wrptr[0]))
    wrptr_dcd_11_11 <= (((wrptr[3] & (~wrptr[2])) & wrptr[1]) & wrptr[0])
    wrptr_dcd_12_12 <= (((wrptr[3] & wrptr[2]) & (~wrptr[1])) & (~wrptr[0]))
    wrptr_dcd_13_13 <= (((wrptr[3] & wrptr[2]) & (~wrptr[1])) & wrptr[0])
    wrptr_dcd_14_14 <= (((wrptr[3] & wrptr[2]) & wrptr[1]) & (~wrptr[0]))
    wrptr_dcd_15_15 <= (((wrptr[3] & wrptr[2]) & wrptr[1]) & wrptr[0])
    wrptr_dcd <= cat(
      wrptr_dcd_15_15, wrptr_dcd_14_14, wrptr_dcd_13_13, wrptr_dcd_12_12, wrptr_dcd_11_11,
      wrptr_dcd_10_10, wrptr_dcd_9_9, wrptr_dcd_8_8, wrptr_dcd_7_7, wrptr_dcd_6_6, wrptr_dcd_5_5,
      wrptr_dcd_4_4, wrptr_dcd_3_3, wrptr_dcd_2_2, wrptr_dcd_1_1, wrptr_dcd_0_0
    )
    rdptr_0_0 <= ((((~rdptr_mux[3]) & (~rdptr_mux[2])) & (~rdptr_mux[1])) & (~rdptr_mux[0]))
    rdptr_1_1 <= ((((~rdptr_mux[3]) & (~rdptr_mux[2])) & (~rdptr_mux[1])) & rdptr_mux[0])
    rdptr_2_2 <= ((((~rdptr_mux[3]) & (~rdptr_mux[2])) & rdptr_mux[1]) & (~rdptr_mux[0]))
    rdptr_3_3 <= (~reduce_or(cat(rdptr_2_2, rdptr_1_1, rdptr_0_0)))
    rdptr_4_4 <= ((((~rdptr_mux[3]) & rdptr_mux[2]) & (~rdptr_mux[1])) & (~rdptr_mux[0]))
    rdptr_5_5 <= ((((~rdptr_mux[3]) & rdptr_mux[2]) & (~rdptr_mux[1])) & rdptr_mux[0])
    rdptr_6_6 <= ((((~rdptr_mux[3]) & rdptr_mux[2]) & rdptr_mux[1]) & (~rdptr_mux[0]))
    rdptr_7_7 <= (~reduce_or(cat(rdptr_6_6, rdptr_5_5, rdptr_4_4)))
    rdptr_8_8 <= (((rdptr_mux[3] & (~rdptr_mux[2])) & (~rdptr_mux[1])) & (~rdptr_mux[0]))
    rdptr_9_9 <= (((rdptr_mux[3] & (~rdptr_mux[2])) & (~rdptr_mux[1])) & rdptr_mux[0])
    rdptr_10_10 <= (((rdptr_mux[3] & (~rdptr_mux[2])) & rdptr_mux[1]) & (~rdptr_mux[0]))
    rdptr_11_11 <= (~reduce_or(cat(rdptr_10_10, rdptr_9_9, rdptr_8_8)))
    rdptr_12_12 <= (((rdptr_mux[3] & rdptr_mux[2]) & (~rdptr_mux[1])) & (~rdptr_mux[0]))
    rdptr_13_13 <= (((rdptr_mux[3] & rdptr_mux[2]) & (~rdptr_mux[1])) & rdptr_mux[0])
    rdptr_14_14 <= (((rdptr_mux[3] & rdptr_mux[2]) & rdptr_mux[1]) & (~rdptr_mux[0]))
    rdptr_15_15 <= (~reduce_or(cat(rdptr_14_14, rdptr_13_13, rdptr_12_12)))
    rdptr <= cat(
      rdptr_15_15, rdptr_14_14, rdptr_13_13, rdptr_12_12, rdptr_11_11, rdptr_10_10, rdptr_9_9,
      rdptr_8_8, rdptr_7_7, rdptr_6_6, rdptr_5_5, rdptr_4_4, rdptr_3_3, rdptr_2_2, rdptr_1_1,
      rdptr_0_0
    )
    qfull <= cat(q7_qfull, q6_qfull, q5_qfull, q4_qfull, q3_qfull, q2_qfull, q1_qfull, q0_qfull)
    arb_dp_qsel0_a <= cat(q7_qsel0, q6_qsel0, q5_qsel0, q4_qsel0, q3_qsel0, q2_qsel0, q1_qsel0, q0_qsel0)
    arb_dp_qsel1_a <= cat(q7_qsel1, q6_qsel1, q5_qsel1, q4_qsel1, q3_qsel1, q2_qsel1, q1_qsel1, q0_qsel1)
    arb_dp_shift_x <= cat(
      q7_shift_x, q6_shift_x, q5_shift_x, q4_shift_x, q3_shift_x, q2_shift_x, q1_shift_x, q0_shift_x
    )
    ctl_qsel0_a <= cat(
      q7_ctl_qsel0_a, q6_ctl_qsel0_a, q5_ctl_qsel0_a, q4_ctl_qsel0_a, q3_ctl_qsel0_a, q2_ctl_qsel0_a,
      q1_ctl_qsel0_a, q0_ctl_qsel0_a
    )
    ctl_qsel1_a_l <= cat(
      q7_ctl_qsel1_a_l, q6_ctl_qsel1_a_l, q5_ctl_qsel1_a_l, q4_ctl_qsel1_a_l, q3_ctl_qsel1_a_l,
      q2_ctl_qsel1_a_l, q1_ctl_qsel1_a_l, q0_ctl_qsel1_a_l
    )
    ctl_shift_a <= cat(
      q7_ctl_shift_a, q6_ctl_shift_a, q5_ctl_shift_a, q4_ctl_shift_a, q3_ctl_shift_a, q2_ctl_shift_a,
      q1_ctl_shift_a, q0_ctl_shift_a
    )
    arb_dp_q0_hold_a <= cat(
      q7_q0_hold_a, q6_q0_hold_a, q5_q0_hold_a, q4_q0_hold_a, q3_q0_hold_a, q2_q0_hold_a,
      q1_q0_hold_a, q0_q0_hold_a
    )
    atom_a <= cat(q7_atom_a, q6_atom_a, q5_atom_a, q4_atom_a, q3_atom_a, q2_atom_a, q1_atom_a, q0_atom_a)
    arbctl_atom <= cat(
      atomq7_q0_dataout, atomq6_q0_dataout, atomq5_q0_dataout, atomq4_q0_dataout, atomq3_q0_dataout,
      atomq2_q0_dataout, atomq1_q0_dataout, atomq0_q0_dataout
    )
    scan_out <= lit(0, width: 1)
  end
end
