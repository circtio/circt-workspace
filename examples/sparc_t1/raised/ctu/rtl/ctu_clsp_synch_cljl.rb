# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_synch_cljl.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_synch_cljl.v:28 (fixed configuration)
class CtuClspSynchCljl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_synch_cljl"
  end

  output :jbi_ctu_tr_jl
  output :iob_ctu_tr_jl
  output :iob_ctu_l2_tr_jl
  output :dram13_ctu_tr_jl
  output :dram02_ctu_tr_jl
  output :ctu_misc_cken_jl
  output :ctu_jbusr_cken_jl
  output :ctu_jbusl_cken_jl
  output :ctu_jbi_cken_jl
  output :ctu_iob_cken_jl
  output :ctu_efc_cken_jl
  output :ctu_dram13_cken_jl
  output :ctu_dram02_cken_jl
  output :ctu_dbg_cken_jl
  output :clsp_ctrl_srarm_jl
  input :jbus_clk
  input :jbi_ctu_tr
  input :iob_ctu_tr
  input :iob_ctu_l2_tr
  input :io_pwron_rst_l
  input :dram13_ctu_tr
  input :dram02_ctu_tr
  input :ctu_jbi_cken_pre_jl
  input :ctu_iob_cken_pre_jl
  input :ctu_efc_cken_pre_jl
  input :ctu_dram13_cken_pre_jl
  input :ctu_dram02_cken_pre_jl
  input :clsp_ctrl_srarm_pre_jl
  input :start_clk_jl
  input :ctu_jbusl_cken_pre_jl
  input :ctu_jbusr_cken_pre_jl
  input :ctu_misc_cken_pre_jl
  input :ctu_dbg_cken_pre_jl

  wire :ctu_jbusl_cken_jl_nxt
  wire :ctu_jbusr_cken_jl_nxt
  wire :ctu_misc_cken_jl_nxt
  wire :ctu_dbg_cken_jl_nxt

  instance :u_clsp_ctrl_srarm_jl, DffrlNs20, SIZE: 1
  port :clsp_ctrl_srarm_pre_jl => [:u_clsp_ctrl_srarm_jl, :din]
  port :jbus_clk => [:u_clsp_ctrl_srarm_jl, :clk]
  port :start_clk_jl => [:u_clsp_ctrl_srarm_jl, :rst_l]
  port [:u_clsp_ctrl_srarm_jl, :q] => :clsp_ctrl_srarm_jl

  instance :u_ctu_dram02_cken_jl, DffrlNs20, SIZE: 1
  port :ctu_dram02_cken_pre_jl => [:u_ctu_dram02_cken_jl, :din]
  port :jbus_clk => [:u_ctu_dram02_cken_jl, :clk]
  port :start_clk_jl => [:u_ctu_dram02_cken_jl, :rst_l]
  port [:u_ctu_dram02_cken_jl, :q] => :ctu_dram02_cken_jl

  instance :u_ctu_dram13_cken_jl, DffrlNs20, SIZE: 1
  port :ctu_dram13_cken_pre_jl => [:u_ctu_dram13_cken_jl, :din]
  port :jbus_clk => [:u_ctu_dram13_cken_jl, :clk]
  port :start_clk_jl => [:u_ctu_dram13_cken_jl, :rst_l]
  port [:u_ctu_dram13_cken_jl, :q] => :ctu_dram13_cken_jl

  instance :u_ctu_iob_cken_jl, DffrlNs20, SIZE: 1
  port :ctu_iob_cken_pre_jl => [:u_ctu_iob_cken_jl, :din]
  port :jbus_clk => [:u_ctu_iob_cken_jl, :clk]
  port :start_clk_jl => [:u_ctu_iob_cken_jl, :rst_l]
  port [:u_ctu_iob_cken_jl, :q] => :ctu_iob_cken_jl

  instance :u_ctu_efc_cken_jl, DffrlNs20, SIZE: 1
  port :ctu_efc_cken_pre_jl => [:u_ctu_efc_cken_jl, :din]
  port :jbus_clk => [:u_ctu_efc_cken_jl, :clk]
  port :start_clk_jl => [:u_ctu_efc_cken_jl, :rst_l]
  port [:u_ctu_efc_cken_jl, :q] => :ctu_efc_cken_jl

  instance :u_ctu_jbusl_cken_jl, DffslAsyncNs169, SIZE: 1
  port :ctu_jbusl_cken_jl_nxt => [:u_ctu_jbusl_cken_jl, :din]
  port :jbus_clk => [:u_ctu_jbusl_cken_jl, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbusl_cken_jl, :set_l]
  port [:u_ctu_jbusl_cken_jl, :q] => :ctu_jbusl_cken_jl

  instance :u_ctu_jbusr_cken_jl, DffslAsyncNs169, SIZE: 1
  port :ctu_jbusr_cken_jl_nxt => [:u_ctu_jbusr_cken_jl, :din]
  port :jbus_clk => [:u_ctu_jbusr_cken_jl, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbusr_cken_jl, :set_l]
  port [:u_ctu_jbusr_cken_jl, :q] => :ctu_jbusr_cken_jl

  instance :u_ctu_jbi_cken_jl, DffrlNs20, SIZE: 1
  port :ctu_jbi_cken_pre_jl => [:u_ctu_jbi_cken_jl, :din]
  port :jbus_clk => [:u_ctu_jbi_cken_jl, :clk]
  port :start_clk_jl => [:u_ctu_jbi_cken_jl, :rst_l]
  port [:u_ctu_jbi_cken_jl, :q] => :ctu_jbi_cken_jl

  instance :u_ctu_dbg_cken_jl, DffslAsyncNs169, SIZE: 1
  port :ctu_dbg_cken_jl_nxt => [:u_ctu_dbg_cken_jl, :din]
  port :jbus_clk => [:u_ctu_dbg_cken_jl, :clk]
  port :io_pwron_rst_l => [:u_ctu_dbg_cken_jl, :set_l]
  port [:u_ctu_dbg_cken_jl, :q] => :ctu_dbg_cken_jl

  instance :u_ctu_misc_cken_jl, DffslAsyncNs169, SIZE: 1
  port :ctu_misc_cken_jl_nxt => [:u_ctu_misc_cken_jl, :din]
  port :jbus_clk => [:u_ctu_misc_cken_jl, :clk]
  port :io_pwron_rst_l => [:u_ctu_misc_cken_jl, :set_l]
  port [:u_ctu_misc_cken_jl, :q] => :ctu_misc_cken_jl

  instance :u_iob_ctu_l2_tr_jl, DffNs, SIZE: 1
  port :iob_ctu_l2_tr => [:u_iob_ctu_l2_tr_jl, :din]
  port :jbus_clk => [:u_iob_ctu_l2_tr_jl, :clk]
  port [:u_iob_ctu_l2_tr_jl, :q] => :iob_ctu_l2_tr_jl

  instance :u_iob_ctu_tr_jl, DffNs, SIZE: 1
  port :iob_ctu_tr => [:u_iob_ctu_tr_jl, :din]
  port :jbus_clk => [:u_iob_ctu_tr_jl, :clk]
  port [:u_iob_ctu_tr_jl, :q] => :iob_ctu_tr_jl

  instance :u_jbi_ctu_tr_jl, DffNs, SIZE: 1
  port :jbi_ctu_tr => [:u_jbi_ctu_tr_jl, :din]
  port :jbus_clk => [:u_jbi_ctu_tr_jl, :clk]
  port [:u_jbi_ctu_tr_jl, :q] => :jbi_ctu_tr_jl

  instance :u_dram02_ctu_tr_jl, DffNs, SIZE: 1
  port :dram02_ctu_tr => [:u_dram02_ctu_tr_jl, :din]
  port :jbus_clk => [:u_dram02_ctu_tr_jl, :clk]
  port [:u_dram02_ctu_tr_jl, :q] => :dram02_ctu_tr_jl

  instance :u_dram13_ctu_tr_jl, DffNs, SIZE: 1
  port :dram13_ctu_tr => [:u_dram13_ctu_tr_jl, :din]
  port :jbus_clk => [:u_dram13_ctu_tr_jl, :clk]
  port [:u_dram13_ctu_tr_jl, :q] => :dram13_ctu_tr_jl

  behavior do
    ctu_jbusl_cken_jl_nxt <= mux(start_clk_jl, ctu_jbusl_cken_pre_jl, lit(1, width: 1))
    ctu_jbusr_cken_jl_nxt <= mux(start_clk_jl, ctu_jbusr_cken_pre_jl, lit(1, width: 1))
    ctu_dbg_cken_jl_nxt <= mux(start_clk_jl, ctu_dbg_cken_pre_jl, lit(1, width: 1))
    ctu_misc_cken_jl_nxt <= mux(start_clk_jl, ctu_misc_cken_pre_jl, lit(1, width: 1))
  end
end
