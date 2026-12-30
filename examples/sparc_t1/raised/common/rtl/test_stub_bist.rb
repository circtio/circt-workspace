# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: test_stub_bist.v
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

# design/sys/iop/common/rtl/test_stub_bist.v:29 (fixed configuration)
class TestStubBist < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "test_stub_bist"
  end

  output :mux_drive_disable
  output :mem_write_disable
  output :sehold
  output :se
  output :testmode_l
  output :mem_bypass
  output :so_0
  output :so_1
  output :so_2
  output :so
  output :tst_ctu_mbist_done
  output :tst_ctu_mbist_fail
  output :bist_ctl_reg_out, width: 11
  output :mbist_bisi_mode
  output :mbist_stop_on_next_fail
  output :mbist_stop_on_fail
  output :mbist_loop_mode
  output :mbist_loop_on_addr
  output :mbist_data_mode
  output :mbist_start
  input :ctu_tst_pre_grst_l
  input :arst_l
  input :cluster_grst_l
  input :global_shift_enable
  input :ctu_tst_scan_disable
  input :ctu_tst_scanmode
  input :ctu_tst_macrotest
  input :ctu_tst_short_chain
  input :long_chain_so_0
  input :short_chain_so_0
  input :long_chain_so_1
  input :short_chain_so_1
  input :long_chain_so_2
  input :short_chain_so_2
  input :si
  input :ctu_tst_mbist_enable
  input :rclk
  input :bist_ctl_reg_in, width: 7
  input :bist_ctl_reg_wr_en
  input :mbist_done
  input :mbist_err, width: 3

  wire :csr_write
  wire :mbist_enable_d1
  wire :mbist_enable_d2
  wire :mbist_stop_serial_in
  wire :bist_diag_mode, width: 7
  wire :mbist_done_delayed
  wire :clr_mbist_ctl_l
  wire :mbist_fail_flag
  wire :serial_setup_mode
  wire :serial_setup_mode_ctl
  wire :serial_setup_start
  wire :serial_setup_enable
  wire :serial_setup_stop
  wire :serial_setup_valid
  wire :bist_ctl_reg_10_7_din, width: 4
  wire :bist_ctl_reg_10_7_q, width: 4
  wire :bist_ctl_reg_6_din
  wire :bist_ctl_reg_6_q
  wire :bist_ctl_reg_5_1_din, width: 5
  wire :bist_ctl_reg_5_1_q, width: 5
  wire :bist_ctl_reg_0_din
  wire :bist_ctl_reg_0_q
  wire :serial_setup_valid_reg_din
  wire :bist_diag_mode_0_0
  wire :bist_diag_mode_5_1, width: 5
  wire :bist_diag_mode_6_6

  instance :scan_ctls, TestStubScan
  port [:scan_ctls, :mux_drive_disable] => :mux_drive_disable
  port [:scan_ctls, :mem_write_disable] => :mem_write_disable
  port [:scan_ctls, :sehold] => :sehold
  port [:scan_ctls, :se] => :se
  port [:scan_ctls, :testmode_l] => :testmode_l
  port [:scan_ctls, :mem_bypass] => :mem_bypass
  port [:scan_ctls, :so_0] => :so_0
  port [:scan_ctls, :so_1] => :so_1
  port [:scan_ctls, :so_2] => :so_2
  port :ctu_tst_pre_grst_l => [:scan_ctls, :ctu_tst_pre_grst_l]
  port :arst_l => [:scan_ctls, :arst_l]
  port :global_shift_enable => [:scan_ctls, :global_shift_enable]
  port :ctu_tst_scan_disable => [:scan_ctls, :ctu_tst_scan_disable]
  port :ctu_tst_scanmode => [:scan_ctls, :ctu_tst_scanmode]
  port :ctu_tst_macrotest => [:scan_ctls, :ctu_tst_macrotest]
  port :ctu_tst_short_chain => [:scan_ctls, :ctu_tst_short_chain]
  port :long_chain_so_0 => [:scan_ctls, :long_chain_so_0]
  port :short_chain_so_0 => [:scan_ctls, :short_chain_so_0]
  port :long_chain_so_1 => [:scan_ctls, :long_chain_so_1]
  port :short_chain_so_1 => [:scan_ctls, :short_chain_so_1]
  port :long_chain_so_2 => [:scan_ctls, :long_chain_so_2]
  port :short_chain_so_2 => [:scan_ctls, :short_chain_so_2]

  instance :bist_ctl_reg_10_7, DffrlNs, SIZE: 4
  port :bist_ctl_reg_10_7_din => [:bist_ctl_reg_10_7, :din]
  port :rclk => [:bist_ctl_reg_10_7, :clk]
  port :cluster_grst_l => [:bist_ctl_reg_10_7, :rst_l]
  port [:bist_ctl_reg_10_7, :q] => :bist_ctl_reg_10_7_q

  instance :bist_ctl_reg_6, DffrleNs28, SIZE: 1
  port :bist_ctl_reg_6_din => [:bist_ctl_reg_6, :din]
  port :clr_mbist_ctl_l => [:bist_ctl_reg_6, :rst_l]
  port :csr_write => [:bist_ctl_reg_6, :en]
  port :rclk => [:bist_ctl_reg_6, :clk]
  port [:bist_ctl_reg_6, :q] => :bist_ctl_reg_6_q

  instance :bist_ctl_reg_5_1, DffrleNs30, SIZE: 5
  port :bist_ctl_reg_5_1_din => [:bist_ctl_reg_5_1, :din]
  port :clr_mbist_ctl_l => [:bist_ctl_reg_5_1, :rst_l]
  port :csr_write => [:bist_ctl_reg_5_1, :en]
  port :rclk => [:bist_ctl_reg_5_1, :clk]
  port [:bist_ctl_reg_5_1, :q] => :bist_ctl_reg_5_1_q

  instance :bist_ctl_reg_0, DffrleNs28, SIZE: 1
  port :bist_ctl_reg_0_din => [:bist_ctl_reg_0, :din]
  port :clr_mbist_ctl_l => [:bist_ctl_reg_0, :rst_l]
  port :csr_write => [:bist_ctl_reg_0, :en]
  port :rclk => [:bist_ctl_reg_0, :clk]
  port [:bist_ctl_reg_0, :q] => :bist_ctl_reg_0_q

  instance :tst_ctu_mbist_fail_reg, DffNs, SIZE: 1
  port :mbist_fail_flag => [:tst_ctu_mbist_fail_reg, :din]
  port :rclk => [:tst_ctu_mbist_fail_reg, :clk]
  port [:tst_ctu_mbist_fail_reg, :q] => :tst_ctu_mbist_fail

  instance :mbist_enable_d1_reg, DffNs, SIZE: 1
  port :ctu_tst_mbist_enable => [:mbist_enable_d1_reg, :din]
  port :rclk => [:mbist_enable_d1_reg, :clk]
  port [:mbist_enable_d1_reg, :q] => :mbist_enable_d1

  instance :mbist_enable_d2_reg, DffNs, SIZE: 1
  port :mbist_enable_d1 => [:mbist_enable_d2_reg, :din]
  port :rclk => [:mbist_enable_d2_reg, :clk]
  port [:mbist_enable_d2_reg, :q] => :mbist_enable_d2

  instance :serial_setup_valid_reg, DffNs, SIZE: 1
  port :serial_setup_valid_reg_din => [:serial_setup_valid_reg, :din]
  port :rclk => [:serial_setup_valid_reg, :clk]
  port [:serial_setup_valid_reg, :q] => :serial_setup_valid

  instance :serial_setup_mode_reg, DffrlNs20, SIZE: 1
  port :serial_setup_enable => [:serial_setup_mode_reg, :din]
  port :rclk => [:serial_setup_mode_reg, :clk]
  port :serial_setup_stop => [:serial_setup_mode_reg, :rst_l]
  port [:serial_setup_mode_reg, :q] => :serial_setup_mode

  behavior do
    csr_write <= (bist_ctl_reg_wr_en | serial_setup_mode)
    mbist_done_delayed <= bist_ctl_reg_10_7_q[3]
    clr_mbist_ctl_l <= (cluster_grst_l & (~serial_setup_start))
    mbist_start <= bist_ctl_reg_0_q
    mbist_data_mode <= bist_ctl_reg_5_1_q[0]
    mbist_loop_on_addr <= bist_ctl_reg_5_1_q[1]
    mbist_loop_mode <= bist_ctl_reg_5_1_q[2]
    mbist_stop_on_fail <= bist_ctl_reg_5_1_q[3]
    mbist_stop_on_next_fail <= bist_ctl_reg_5_1_q[4]
    mbist_bisi_mode <= bist_ctl_reg_6_q
    tst_ctu_mbist_done <= mbist_done_delayed
    mbist_fail_flag <= reduce_or(mbist_err)
    serial_setup_start <= ((mbist_enable_d1 & (~mbist_enable_d2)) & (~serial_setup_mode))
    serial_setup_stop <= (cluster_grst_l & (~serial_setup_valid))
    serial_setup_enable <= (serial_setup_start | serial_setup_mode)
    bist_ctl_reg_10_7_din <= cat(mbist_done, mbist_err)
    bist_ctl_reg_6_din <= bist_diag_mode_6_6
    bist_ctl_reg_5_1_din <= bist_diag_mode_5_1
    bist_ctl_reg_0_din <= bist_diag_mode_0_0
    serial_setup_valid_reg_din <= bist_ctl_reg_6_q
    bist_diag_mode_0_0 <= mux(serial_setup_mode, (bist_ctl_reg_6_q & serial_setup_valid), bist_ctl_reg_in[0])
    bist_diag_mode_5_1 <= mux(serial_setup_mode, cat(mbist_enable_d2, bist_ctl_reg_5_1_q[4..1]), bist_ctl_reg_in[5..1])
    bist_diag_mode_6_6 <= mux(serial_setup_mode, bist_ctl_reg_5_1_q[0], bist_ctl_reg_in[6])
    bist_diag_mode <= cat(bist_diag_mode_6_6, bist_diag_mode_5_1, bist_diag_mode_0_0)
    bist_ctl_reg_out <= cat(bist_ctl_reg_10_7_q, bist_ctl_reg_6_q, bist_ctl_reg_5_1_q, bist_ctl_reg_0_q)
    so <= lit(0, width: 1)
  end
end
