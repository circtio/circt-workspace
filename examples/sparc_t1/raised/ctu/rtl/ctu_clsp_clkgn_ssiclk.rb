# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn_ssiclk.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn_ssiclk.v:28 (fixed configuration)
class CtuClspClkgnSsiclk < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn_ssiclk"
  end

  output :ctu_jbi_ssiclk
  input :io_pwron_rst_l
  input :jbus_clk
  input :ssiclk_enable

  wire :jbus_clk_stage1_nxt
  wire :jbus_clk_stage1

  instance :u_ctu_jbi_ssiclk_d1, DffrlAsyncNs, SIZE: 1
  port :jbus_clk_stage1_nxt => [:u_ctu_jbi_ssiclk_d1, :din]
  port :jbus_clk => [:u_ctu_jbi_ssiclk_d1, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbi_ssiclk_d1, :rst_l]
  port [:u_ctu_jbi_ssiclk_d1, :q] => :jbus_clk_stage1

  instance :u_ctu_jbi_ssiclk_d2, DffrlAsyncNs, SIZE: 1
  port :jbus_clk_stage1 => [:u_ctu_jbi_ssiclk_d2, :din]
  port :jbus_clk => [:u_ctu_jbi_ssiclk_d2, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbi_ssiclk_d2, :rst_l]
  port [:u_ctu_jbi_ssiclk_d2, :q] => :ctu_jbi_ssiclk

  behavior do
    jbus_clk_stage1_nxt <= mux((jbus_clk_stage1 | ctu_jbi_ssiclk), (~ctu_jbi_ssiclk), ((~ctu_jbi_ssiclk) & ssiclk_enable))
  end
end
