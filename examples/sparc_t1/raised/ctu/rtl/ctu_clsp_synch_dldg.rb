# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_synch_dldg.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_synch_dldg.v:28 (fixed configuration)
class CtuClspSynchDldg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_synch_dldg"
  end

  output :start_clk_dg
  output :ctu_ddr0_dram_cken_dg
  output :ctu_ddr1_dram_cken_dg
  output :ctu_ddr2_dram_cken_dg
  output :ctu_ddr3_dram_cken_dg
  output :ctu_dram02_dram_cken_dg
  output :ctu_dram13_dram_cken_dg
  output :a_grst_dg
  output :a_dbginit_dg
  output :de_grst_dsync_edge_dg
  output :de_dbginit_dsync_edge_dg
  input :io_pwron_rst_l
  input :cmp_gclk
  input :ctu_ddr0_dram_cken_dl
  input :ctu_ddr1_dram_cken_dl
  input :ctu_ddr2_dram_cken_dl
  input :ctu_ddr3_dram_cken_dl
  input :ctu_dram02_dram_cken_dl
  input :ctu_dram13_dram_cken_dl
  input :start_clk_dl
  input :a_grst_dl
  input :a_dbginit_dl
  input :de_grst_dsync_edge_dl
  input :de_dbginit_dsync_edge_dl

  instance :u_start_clk_dg, DffrlAsyncNs, SIZE: 1
  port :start_clk_dl => [:u_start_clk_dg, :din]
  port :cmp_gclk => [:u_start_clk_dg, :clk]
  port :io_pwron_rst_l => [:u_start_clk_dg, :rst_l]
  port [:u_start_clk_dg, :q] => :start_clk_dg

  instance :u_ctu_ddr0_dram_cken_dg, DffNs, SIZE: 1
  port :ctu_ddr0_dram_cken_dl => [:u_ctu_ddr0_dram_cken_dg, :din]
  port :cmp_gclk => [:u_ctu_ddr0_dram_cken_dg, :clk]
  port [:u_ctu_ddr0_dram_cken_dg, :q] => :ctu_ddr0_dram_cken_dg

  instance :u_ctu_ddr1_dram_cken_dg, DffNs, SIZE: 1
  port :ctu_ddr1_dram_cken_dl => [:u_ctu_ddr1_dram_cken_dg, :din]
  port :cmp_gclk => [:u_ctu_ddr1_dram_cken_dg, :clk]
  port [:u_ctu_ddr1_dram_cken_dg, :q] => :ctu_ddr1_dram_cken_dg

  instance :u_ctu_ddr2_dram_cken_dg, DffNs, SIZE: 1
  port :ctu_ddr2_dram_cken_dl => [:u_ctu_ddr2_dram_cken_dg, :din]
  port :cmp_gclk => [:u_ctu_ddr2_dram_cken_dg, :clk]
  port [:u_ctu_ddr2_dram_cken_dg, :q] => :ctu_ddr2_dram_cken_dg

  instance :u_ctu_ddr3_dram_cken_dg, DffNs, SIZE: 1
  port :ctu_ddr3_dram_cken_dl => [:u_ctu_ddr3_dram_cken_dg, :din]
  port :cmp_gclk => [:u_ctu_ddr3_dram_cken_dg, :clk]
  port [:u_ctu_ddr3_dram_cken_dg, :q] => :ctu_ddr3_dram_cken_dg

  instance :u_ctu_dram02_dram_cken_dg, DffNs, SIZE: 1
  port :ctu_dram02_dram_cken_dl => [:u_ctu_dram02_dram_cken_dg, :din]
  port :cmp_gclk => [:u_ctu_dram02_dram_cken_dg, :clk]
  port [:u_ctu_dram02_dram_cken_dg, :q] => :ctu_dram02_dram_cken_dg

  instance :u_ctu_dram13_dram_cken_dg, DffNs, SIZE: 1
  port :ctu_dram13_dram_cken_dl => [:u_ctu_dram13_dram_cken_dg, :din]
  port :cmp_gclk => [:u_ctu_dram13_dram_cken_dg, :clk]
  port [:u_ctu_dram13_dram_cken_dg, :q] => :ctu_dram13_dram_cken_dg

  instance :u_a_grst_dg, DffNs, SIZE: 1
  port :a_grst_dl => [:u_a_grst_dg, :din]
  port :cmp_gclk => [:u_a_grst_dg, :clk]
  port [:u_a_grst_dg, :q] => :a_grst_dg

  instance :u_a_dbginit_dl, DffNs, SIZE: 1
  port :a_dbginit_dl => [:u_a_dbginit_dl, :din]
  port :cmp_gclk => [:u_a_dbginit_dl, :clk]
  port [:u_a_dbginit_dl, :q] => :a_dbginit_dg

  instance :u_de_grst_dsync_edge_dl, DffNs, SIZE: 1
  port :de_grst_dsync_edge_dl => [:u_de_grst_dsync_edge_dl, :din]
  port :cmp_gclk => [:u_de_grst_dsync_edge_dl, :clk]
  port [:u_de_grst_dsync_edge_dl, :q] => :de_grst_dsync_edge_dg

  instance :u_de_dbginit_dsync_edge_dl, DffNs, SIZE: 1
  port :de_dbginit_dsync_edge_dl => [:u_de_dbginit_dsync_edge_dl, :din]
  port :cmp_gclk => [:u_de_dbginit_dsync_edge_dl, :clk]
  port [:u_de_dbginit_dsync_edge_dl, :q] => :de_dbginit_dsync_edge_dg
end
