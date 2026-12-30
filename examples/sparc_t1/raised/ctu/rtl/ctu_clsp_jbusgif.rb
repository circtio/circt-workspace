# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_jbusgif.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_jbusgif.v:28 (fixed configuration)
class CtuClspJbusgif < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_jbusgif"
  end

  output :ctu_dram02_jbus_cken
  output :ctu_dram13_jbus_cken
  output :ctu_jbi_jbus_cken
  output :ctu_iob_jbus_cken
  output :ctu_jbusl_jbus_cken
  output :ctu_jbusr_jbus_cken
  output :ctu_misc_jbus_cken
  output :ctu_efc_jbus_cken
  output :ctu_dbg_jbus_cken
  output :jbus_grst_out_l
  output :jbus_arst_l
  output :jbus_gdbginit_out_l
  output :jbus_adbginit_l
  input :io_pwron_rst_l
  input :start_clk_jl
  input :testmode_l
  input :jbus_gclk
  input :jbus_grst_jl_l
  input :jbus_dbginit_jl_l
  input :ctu_dram02_cken_jl
  input :ctu_dram13_cken_jl
  input :ctu_iob_cken_jl
  input :ctu_efc_cken_jl
  input :ctu_dbg_cken_jl
  input :ctu_jbusl_cken_jl
  input :ctu_jbusr_cken_jl
  input :ctu_jbi_cken_jl
  input :ctu_misc_cken_jl
  input :jtag_clsp_force_cken_jbus

  wire :ctu_dram02_cken_muxed
  wire :ctu_dram13_cken_muxed
  wire :ctu_iob_cken_muxed
  wire :ctu_efc_cken_muxed
  wire :ctu_dbg_cken_muxed
  wire :ctu_jbusl_cken_muxed
  wire :ctu_jbusr_cken_muxed
  wire :ctu_jbi_cken_muxed
  wire :ctu_misc_cken_muxed
  wire :force_cken
  wire :u_dram_dbginit_l_din
  wire :u_jbus_grst_l_din

  instance :u_dram_dbginit_l, DffrlAsyncNs, SIZE: 1
  port :u_dram_dbginit_l_din => [:u_dram_dbginit_l, :din]
  port :jbus_gclk => [:u_dram_dbginit_l, :clk]
  port :io_pwron_rst_l => [:u_dram_dbginit_l, :rst_l]
  port [:u_dram_dbginit_l, :q] => :jbus_gdbginit_out_l

  instance :u_jbus_grst_l, DffrlAsyncNs, SIZE: 1
  port :u_jbus_grst_l_din => [:u_jbus_grst_l, :din]
  port :jbus_gclk => [:u_jbus_grst_l, :clk]
  port :io_pwron_rst_l => [:u_jbus_grst_l, :rst_l]
  port [:u_jbus_grst_l, :q] => :jbus_grst_out_l

  instance :u_ctu_dram02_jbus_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_dram02_cken_muxed => [:u_ctu_dram02_jbus_cken_nsr, :din]
  port :jbus_gclk => [:u_ctu_dram02_jbus_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_dram02_jbus_cken_nsr, :rst_l]
  port [:u_ctu_dram02_jbus_cken_nsr, :q] => :ctu_dram02_jbus_cken

  instance :u_ctu_dram13_jbus_cken_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_dram13_cken_muxed => [:u_ctu_dram13_jbus_cken_nsr, :din]
  port :jbus_gclk => [:u_ctu_dram13_jbus_cken_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_dram13_jbus_cken_nsr, :rst_l]
  port [:u_ctu_dram13_jbus_cken_nsr, :q] => :ctu_dram13_jbus_cken

  instance :u_ctu_iob_cken_muxed_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_iob_cken_muxed => [:u_ctu_iob_cken_muxed_nsr, :din]
  port :jbus_gclk => [:u_ctu_iob_cken_muxed_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_iob_cken_muxed_nsr, :rst_l]
  port [:u_ctu_iob_cken_muxed_nsr, :q] => :ctu_iob_jbus_cken

  instance :u_ctu_jbi_cken_muxed_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_jbi_cken_muxed => [:u_ctu_jbi_cken_muxed_nsr, :din]
  port :jbus_gclk => [:u_ctu_jbi_cken_muxed_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbi_cken_muxed_nsr, :rst_l]
  port [:u_ctu_jbi_cken_muxed_nsr, :q] => :ctu_jbi_jbus_cken

  instance :u_ctu_jbusr_cken_muxed_nsr, DffslAsyncNs169, SIZE: 1
  port :ctu_jbusr_cken_muxed => [:u_ctu_jbusr_cken_muxed_nsr, :din]
  port :jbus_gclk => [:u_ctu_jbusr_cken_muxed_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbusr_cken_muxed_nsr, :set_l]
  port [:u_ctu_jbusr_cken_muxed_nsr, :q] => :ctu_jbusr_jbus_cken

  instance :u_ctu_jbusl_cken_muxed_nsr, DffslAsyncNs169, SIZE: 1
  port :ctu_jbusl_cken_muxed => [:u_ctu_jbusl_cken_muxed_nsr, :din]
  port :jbus_gclk => [:u_ctu_jbusl_cken_muxed_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbusl_cken_muxed_nsr, :set_l]
  port [:u_ctu_jbusl_cken_muxed_nsr, :q] => :ctu_jbusl_jbus_cken

  instance :u_ctu_efc_cken_muxed_nsr, DffrlAsyncNs, SIZE: 1
  port :ctu_efc_cken_muxed => [:u_ctu_efc_cken_muxed_nsr, :din]
  port :jbus_gclk => [:u_ctu_efc_cken_muxed_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_efc_cken_muxed_nsr, :rst_l]
  port [:u_ctu_efc_cken_muxed_nsr, :q] => :ctu_efc_jbus_cken

  instance :u_ctu_dbg_cken_muxed_nsr, DffslAsyncNs169, SIZE: 1
  port :ctu_dbg_cken_muxed => [:u_ctu_dbg_cken_muxed_nsr, :din]
  port :jbus_gclk => [:u_ctu_dbg_cken_muxed_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_dbg_cken_muxed_nsr, :set_l]
  port [:u_ctu_dbg_cken_muxed_nsr, :q] => :ctu_dbg_jbus_cken

  instance :u_ctu_misc_cken_muxed_nsr, DffslAsyncNs169, SIZE: 1
  port :ctu_misc_cken_muxed => [:u_ctu_misc_cken_muxed_nsr, :din]
  port :jbus_gclk => [:u_ctu_misc_cken_muxed_nsr, :clk]
  port :io_pwron_rst_l => [:u_ctu_misc_cken_muxed_nsr, :set_l]
  port [:u_ctu_misc_cken_muxed_nsr, :q] => :ctu_misc_jbus_cken

  behavior do
    jbus_arst_l <= io_pwron_rst_l
    jbus_adbginit_l <= io_pwron_rst_l
    force_cken <= (jtag_clsp_force_cken_jbus | (~testmode_l))
    ctu_dram02_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_dram02_cken_jl & start_clk_jl))
    ctu_dram13_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_dram13_cken_jl & start_clk_jl))
    ctu_iob_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_iob_cken_jl & start_clk_jl))
    ctu_jbi_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_jbi_cken_jl & start_clk_jl))
    ctu_efc_cken_muxed <= mux(force_cken, lit(1, width: 1), (ctu_efc_cken_jl & start_clk_jl))
    ctu_jbusr_cken_muxed <= mux(force_cken, lit(1, width: 1), ((start_clk_jl & ctu_jbusr_cken_jl) | (~start_clk_jl)))
    ctu_jbusl_cken_muxed <= mux(force_cken, lit(1, width: 1), ((start_clk_jl & ctu_jbusl_cken_jl) | (~start_clk_jl)))
    ctu_dbg_cken_muxed <= mux(force_cken, lit(1, width: 1), ((start_clk_jl & ctu_dbg_cken_jl) | (~start_clk_jl)))
    ctu_misc_cken_muxed <= mux(force_cken, lit(1, width: 1), ((start_clk_jl & ctu_misc_cken_jl) | (~start_clk_jl)))
    u_dram_dbginit_l_din <= (jbus_dbginit_jl_l & start_clk_jl)
    u_jbus_grst_l_din <= (jbus_grst_jl_l & start_clk_jl)
  end
end
