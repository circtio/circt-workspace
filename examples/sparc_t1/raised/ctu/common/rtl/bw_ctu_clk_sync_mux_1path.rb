# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_ctu_clk_sync_mux.v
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

# design/sys/iop/ctu/common/rtl/bw_ctu_clk_sync_mux.v:211 (fixed configuration)
class BwCtuClkSyncMux1path < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_ctu_clk_sync_mux_1path"
  end

  input :pll_clk_out_l
  input :muxin0
  output :mux_out_l
  input :in1
  input :selg
  input :in0
  input :pll_clk_out
  output :clk_out

  wire :fout0_l
  wire :fout1_l
  wire :gclk_mux_l
  wire :net22
  wire :net28
  wire :clk_out_l
  wire :gclk_mux
  wire :gclk
  wire :xf0_se
  wire :xf0_sd
  wire :xf1_se
  wire :xf1_sd

  instance :xf0, BwU1Soffi4x
  port [:xf0, :q_l] => :fout0_l
  port :pll_clk_out => [:xf0, :ck]
  port :in0 => [:xf0, :d]
  port :xf0_se => [:xf0, :se]
  port :xf0_sd => [:xf0, :sd]

  instance :xf1, BwU1Soffi4x
  port [:xf1, :q_l] => :fout1_l
  port :pll_clk_out_l => [:xf1, :ck]
  port :in1 => [:xf1, :d]
  port :xf1_se => [:xf1, :se]
  port :xf1_sd => [:xf1, :sd]

  instance :xmux, BwU1Muxi214x
  port [:xmux, :z] => :gclk
  port :muxin0 => [:xmux, :d0]
  port :gclk_mux_l => [:xmux, :d1]
  port :selg => [:xmux, :s]

  behavior do
    gclk_mux <= (~(fout1_l & fout0_l))
    gclk_mux_l <= (~gclk_mux)
    mux_out_l <= (~gclk_mux)
    clk_out <= (~clk_out_l)
    clk_out_l <= (~gclk)
    xf0_se <= lit(0, width: 1)
    xf0_sd <= lit(0, width: 1)
    xf1_se <= lit(0, width: 1)
    xf1_sd <= lit(0, width: 1)
  end
end
