# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_cmpgif.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_cmpgif.v:28 (fixed configuration)
class CtuClspCmpgif < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_cmpgif"
  end

  output :cmp_grst_out_l
  output :cmp_arst_l
  output :cmp_gdbginit_out_l
  output :cmp_adbginit_l
  output :ctu_dram_tx_sync_out
  output :ctu_dram_rx_sync_out
  output :ctu_jbus_tx_sync_out
  output :ctu_jbus_rx_sync_out
  output :ctu_ccx_cmp_cken
  output :ctu_dram02_cmp_cken
  output :ctu_dram13_cmp_cken
  output :ctu_fpu_cmp_cken
  output :ctu_iob_cmp_cken
  output :ctu_jbi_cmp_cken
  output :ctu_scdata0_cmp_cken
  output :ctu_scdata1_cmp_cken
  output :ctu_scdata2_cmp_cken
  output :ctu_scdata3_cmp_cken
  output :ctu_sctag0_cmp_cken
  output :ctu_sctag1_cmp_cken
  output :ctu_sctag2_cmp_cken
  output :ctu_sctag3_cmp_cken
  output :ctu_sparc0_cmp_cken
  output :ctu_sparc1_cmp_cken
  output :ctu_sparc2_cmp_cken
  output :ctu_sparc3_cmp_cken
  output :ctu_sparc4_cmp_cken
  output :ctu_sparc5_cmp_cken
  output :ctu_sparc6_cmp_cken
  output :ctu_sparc7_cmp_cken
  input :io_pwron_rst_l
  input :cmp_gclk
  input :start_clk_cl
  input :cmp_grst_cl_l
  input :cmp_dbginit_cl_l
  input :ctu_dram_tx_sync_cl
  input :ctu_dram_rx_sync_cl
  input :ctu_jbus_tx_sync_cl
  input :ctu_jbus_rx_sync_cl
  input :ctu_ccx_cmp_cken_cg
  input :ctu_dram02_cmp_cken_cg
  input :ctu_dram13_cmp_cken_cg
  input :ctu_fpu_cmp_cken_cg
  input :ctu_iob_cmp_cken_cg
  input :ctu_jbi_cmp_cken_cg
  input :ctu_scdata0_cmp_cken_cg
  input :ctu_scdata1_cmp_cken_cg
  input :ctu_scdata2_cmp_cken_cg
  input :ctu_scdata3_cmp_cken_cg
  input :ctu_sctag0_cmp_cken_cg
  input :ctu_sctag1_cmp_cken_cg
  input :ctu_sctag2_cmp_cken_cg
  input :ctu_sctag3_cmp_cken_cg
  input :ctu_sparc0_cmp_cken_cg
  input :ctu_sparc1_cmp_cken_cg
  input :ctu_sparc2_cmp_cken_cg
  input :ctu_sparc3_cmp_cken_cg
  input :ctu_sparc4_cmp_cken_cg
  input :ctu_sparc5_cmp_cken_cg
  input :ctu_sparc6_cmp_cken_cg
  input :ctu_sparc7_cmp_cken_cg

  wire :start_clk_cg
  wire :u_cmp_grst_l_din
  wire :u_cmp_dbginit_l_din

  instance :u_start_clk_cg, DffrlAsyncNs, SIZE: 1
  port :start_clk_cl => [:u_start_clk_cg, :din]
  port :cmp_gclk => [:u_start_clk_cg, :clk]
  port :io_pwron_rst_l => [:u_start_clk_cg, :rst_l]
  port [:u_start_clk_cg, :q] => :start_clk_cg

  instance :u_cmp_grst_l, DffrlAsyncNs, SIZE: 1
  port :u_cmp_grst_l_din => [:u_cmp_grst_l, :din]
  port :cmp_gclk => [:u_cmp_grst_l, :clk]
  port :io_pwron_rst_l => [:u_cmp_grst_l, :rst_l]
  port [:u_cmp_grst_l, :q] => :cmp_grst_out_l

  instance :u_cmp_dbginit_l, DffrlAsyncNs, SIZE: 1
  port :u_cmp_dbginit_l_din => [:u_cmp_dbginit_l, :din]
  port :cmp_gclk => [:u_cmp_dbginit_l, :clk]
  port :io_pwron_rst_l => [:u_cmp_dbginit_l, :rst_l]
  port [:u_cmp_dbginit_l, :q] => :cmp_gdbginit_out_l

  instance :u_ctu_dram_rx_sync_cl, DffrlAsyncNs, SIZE: 1
  port :ctu_dram_rx_sync_cl => [:u_ctu_dram_rx_sync_cl, :din]
  port :cmp_gclk => [:u_ctu_dram_rx_sync_cl, :clk]
  port :io_pwron_rst_l => [:u_ctu_dram_rx_sync_cl, :rst_l]
  port [:u_ctu_dram_rx_sync_cl, :q] => :ctu_dram_rx_sync_out

  instance :u_ctu_dram_tx_sync_cl, DffrlAsyncNs, SIZE: 1
  port :ctu_dram_tx_sync_cl => [:u_ctu_dram_tx_sync_cl, :din]
  port :cmp_gclk => [:u_ctu_dram_tx_sync_cl, :clk]
  port :io_pwron_rst_l => [:u_ctu_dram_tx_sync_cl, :rst_l]
  port [:u_ctu_dram_tx_sync_cl, :q] => :ctu_dram_tx_sync_out

  instance :u_ctu_jbus_rx_sync_cl, DffrlAsyncNs, SIZE: 1
  port :ctu_jbus_rx_sync_cl => [:u_ctu_jbus_rx_sync_cl, :din]
  port :cmp_gclk => [:u_ctu_jbus_rx_sync_cl, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbus_rx_sync_cl, :rst_l]
  port [:u_ctu_jbus_rx_sync_cl, :q] => :ctu_jbus_rx_sync_out

  instance :u_ctu_jbus_tx_sync_cl, DffrlAsyncNs, SIZE: 1
  port :ctu_jbus_tx_sync_cl => [:u_ctu_jbus_tx_sync_cl, :din]
  port :cmp_gclk => [:u_ctu_jbus_tx_sync_cl, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbus_tx_sync_cl, :rst_l]
  port [:u_ctu_jbus_tx_sync_cl, :q] => :ctu_jbus_tx_sync_out

  instance :u_ctu_sparc0_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sparc0_cmp_cken_cg => [:u_ctu_sparc0_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sparc0_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sparc0_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sparc0_cmp_cken_nsr, :q] => :ctu_sparc0_cmp_cken

  instance :u_ctu_sparc1_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sparc1_cmp_cken_cg => [:u_ctu_sparc1_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sparc1_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sparc1_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sparc1_cmp_cken_nsr, :q] => :ctu_sparc1_cmp_cken

  instance :u_ctu_sparc2_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sparc2_cmp_cken_cg => [:u_ctu_sparc2_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sparc2_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sparc2_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sparc2_cmp_cken_nsr, :q] => :ctu_sparc2_cmp_cken

  instance :u_ctu_sparc3_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sparc3_cmp_cken_cg => [:u_ctu_sparc3_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sparc3_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sparc3_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sparc3_cmp_cken_nsr, :q] => :ctu_sparc3_cmp_cken

  instance :u_ctu_sparc4_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sparc4_cmp_cken_cg => [:u_ctu_sparc4_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sparc4_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sparc4_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sparc4_cmp_cken_nsr, :q] => :ctu_sparc4_cmp_cken

  instance :u_ctu_sparc5_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sparc5_cmp_cken_cg => [:u_ctu_sparc5_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sparc5_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sparc5_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sparc5_cmp_cken_nsr, :q] => :ctu_sparc5_cmp_cken

  instance :u_ctu_sparc6_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sparc6_cmp_cken_cg => [:u_ctu_sparc6_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sparc6_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sparc6_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sparc6_cmp_cken_nsr, :q] => :ctu_sparc6_cmp_cken

  instance :u_ctu_sparc7_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sparc7_cmp_cken_cg => [:u_ctu_sparc7_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sparc7_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sparc7_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sparc7_cmp_cken_nsr, :q] => :ctu_sparc7_cmp_cken

  instance :u_ctu_scdata0_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_scdata0_cmp_cken_cg => [:u_ctu_scdata0_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_scdata0_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_scdata0_cmp_cken_nsr, :rst_l]
  port [:u_ctu_scdata0_cmp_cken_nsr, :q] => :ctu_scdata0_cmp_cken

  instance :u_ctu_scdata1_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_scdata1_cmp_cken_cg => [:u_ctu_scdata1_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_scdata1_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_scdata1_cmp_cken_nsr, :rst_l]
  port [:u_ctu_scdata1_cmp_cken_nsr, :q] => :ctu_scdata1_cmp_cken

  instance :u_ctu_scdata2_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_scdata2_cmp_cken_cg => [:u_ctu_scdata2_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_scdata2_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_scdata2_cmp_cken_nsr, :rst_l]
  port [:u_ctu_scdata2_cmp_cken_nsr, :q] => :ctu_scdata2_cmp_cken

  instance :u_ctu_scdata3_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_scdata3_cmp_cken_cg => [:u_ctu_scdata3_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_scdata3_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_scdata3_cmp_cken_nsr, :rst_l]
  port [:u_ctu_scdata3_cmp_cken_nsr, :q] => :ctu_scdata3_cmp_cken

  instance :u_ctu_sctag0_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sctag0_cmp_cken_cg => [:u_ctu_sctag0_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sctag0_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sctag0_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sctag0_cmp_cken_nsr, :q] => :ctu_sctag0_cmp_cken

  instance :u_ctu_sctag1_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sctag1_cmp_cken_cg => [:u_ctu_sctag1_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sctag1_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sctag1_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sctag1_cmp_cken_nsr, :q] => :ctu_sctag1_cmp_cken

  instance :u_ctu_sctag2_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sctag2_cmp_cken_cg => [:u_ctu_sctag2_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sctag2_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sctag2_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sctag2_cmp_cken_nsr, :q] => :ctu_sctag2_cmp_cken

  instance :u_ctu_sctag3_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_sctag3_cmp_cken_cg => [:u_ctu_sctag3_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_sctag3_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_sctag3_cmp_cken_nsr, :rst_l]
  port [:u_ctu_sctag3_cmp_cken_nsr, :q] => :ctu_sctag3_cmp_cken

  instance :u_ctu_ccx_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_ccx_cmp_cken_cg => [:u_ctu_ccx_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_ccx_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_ccx_cmp_cken_nsr, :rst_l]
  port [:u_ctu_ccx_cmp_cken_nsr, :q] => :ctu_ccx_cmp_cken

  instance :u_ctu_fpu_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_fpu_cmp_cken_cg => [:u_ctu_fpu_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_fpu_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_fpu_cmp_cken_nsr, :rst_l]
  port [:u_ctu_fpu_cmp_cken_nsr, :q] => :ctu_fpu_cmp_cken

  instance :u_ctu_iob_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_iob_cmp_cken_cg => [:u_ctu_iob_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_iob_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_iob_cmp_cken_nsr, :rst_l]
  port [:u_ctu_iob_cmp_cken_nsr, :q] => :ctu_iob_cmp_cken

  instance :u_ctu_jbi_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_jbi_cmp_cken_cg => [:u_ctu_jbi_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_jbi_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbi_cmp_cken_nsr, :rst_l]
  port [:u_ctu_jbi_cmp_cken_nsr, :q] => :ctu_jbi_cmp_cken

  instance :u_ctu_dram02_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_dram02_cmp_cken_cg => [:u_ctu_dram02_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_dram02_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_dram02_cmp_cken_nsr, :rst_l]
  port [:u_ctu_dram02_cmp_cken_nsr, :q] => :ctu_dram02_cmp_cken

  instance :u_ctu_dram13_cmp_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_dram13_cmp_cken_cg => [:u_ctu_dram13_cmp_cken_nsr, :din]
  port :cmp_gclk => [:u_ctu_dram13_cmp_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_dram13_cmp_cken_nsr, :rst_l]
  port [:u_ctu_dram13_cmp_cken_nsr, :q] => :ctu_dram13_cmp_cken

  behavior do
    cmp_arst_l <= io_pwron_rst_l
    cmp_adbginit_l <= io_pwron_rst_l
    u_cmp_grst_l_din <= (cmp_grst_cl_l & start_clk_cg)
    u_cmp_dbginit_l_din <= (cmp_dbginit_cl_l & start_clk_cg)
  end
end
