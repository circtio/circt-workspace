# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkgn_ddiv.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkgn_ddiv.v:44 (fixed configuration)
class CtuClspClkgnDdiv < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkgn_ddiv"
  end

  output :dom_div0
  output :align_edge
  output :align_edge_b
  output :dom_div1
  output :so
  input :pll_clk_out
  input :pll_clk_out_l
  input :rst_l
  input :rst_b_l
  input :div_dec, width: 15
  input :stretch_l
  input :stretch_b_l
  input :se
  input :si

  wire :pos_si
  wire :neg_si

  instance :pos, CtuClspClkgn1div
  port [:pos, :dom_div] => :dom_div0
  port [:pos, :align_edge] => :align_edge
  port [:pos, :align_edge_b] => :align_edge_b
  port :pll_clk_out => [:pos, :pll_clk]
  port :pll_clk_out_l => [:pos, :pll_clk_l]
  port :rst_l => [:pos, :init_l]
  port :div_dec => [:pos, :div_dec]
  port :stretch_l => [:pos, :stretch_l]
  port :se => [:pos, :se]
  port :pos_si => [:pos, :si]

  instance :neg, CtuClspClkgn1div
  port [:neg, :dom_div] => :dom_div1
  port :pll_clk_out_l => [:neg, :pll_clk]
  port :pll_clk_out => [:neg, :pll_clk_l]
  port :rst_b_l => [:neg, :init_l]
  port :div_dec => [:neg, :div_dec]
  port :stretch_b_l => [:neg, :stretch_l]
  port :se => [:neg, :se]
  port :neg_si => [:neg, :si]

  behavior do
    pos_si <= lit(0, width: 1)
    neg_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end
