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

# design/sys/iop/ctu/common/rtl/bw_ctu_clk_sync_mux.v:308 (fixed configuration)
class BwCtuClkSyncMux < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_ctu_clk_sync_mux"
  end

  input :jbus_div0
  input :jbus_clk_mux_0
  input :tcu_sel_jbus
  input :jbus_div1
  input :dram_clk_mux_0
  input :dram_div0
  input :dram_div1
  input :tcu_sel_dram
  input :tcu_sel_cpu
  input :pll_clk_out
  input :cmp_div1
  input :cmp_div0
  input :cmp_clk_mux_0
  output :cmp_gclk_byp
  output :dram_gclk_byp
  output :jbus_gclk_byp
  input :pll_clk_out_l
  output :cmp_gclk_out
  output :dram_gclk_out
  output :jbus_gclk_out
  output :jbus_gclk_dup_byp
  output :jbus_gclk_dup_out
  input :jbus_gclk_dupl_mux_0
  input :jbus_dup_div0
  input :jbus_dup_div1
  input :tcu_sel_jbus_dup

  instance :x2, BwCtuClkSyncMux1path
  port :pll_clk_out_l => [:x2, :pll_clk_out_l]
  port :jbus_gclk_dupl_mux_0 => [:x2, :muxin0]
  port [:x2, :mux_out_l] => :jbus_gclk_dup_byp
  port :jbus_dup_div1 => [:x2, :in1]
  port :tcu_sel_jbus_dup => [:x2, :selg]
  port :jbus_dup_div0 => [:x2, :in0]
  port :pll_clk_out => [:x2, :pll_clk_out]
  port [:x2, :clk_out] => :jbus_gclk_dup_out

  instance :xcsm1, BwCtuClkSyncMux1path
  port :pll_clk_out_l => [:xcsm1, :pll_clk_out_l]
  port :cmp_clk_mux_0 => [:xcsm1, :muxin0]
  port [:xcsm1, :mux_out_l] => :cmp_gclk_byp
  port :cmp_div1 => [:xcsm1, :in1]
  port :tcu_sel_cpu => [:xcsm1, :selg]
  port :cmp_div0 => [:xcsm1, :in0]
  port :pll_clk_out => [:xcsm1, :pll_clk_out]
  port [:xcsm1, :clk_out] => :cmp_gclk_out

  instance :x0, BwCtuClkSyncMux1path
  port :pll_clk_out_l => [:x0, :pll_clk_out_l]
  port :dram_clk_mux_0 => [:x0, :muxin0]
  port [:x0, :mux_out_l] => :dram_gclk_byp
  port :dram_div1 => [:x0, :in1]
  port :tcu_sel_dram => [:x0, :selg]
  port :dram_div0 => [:x0, :in0]
  port :pll_clk_out => [:x0, :pll_clk_out]
  port [:x0, :clk_out] => :dram_gclk_out

  instance :x1, BwCtuClkSyncMux1path
  port :pll_clk_out_l => [:x1, :pll_clk_out_l]
  port :jbus_clk_mux_0 => [:x1, :muxin0]
  port [:x1, :mux_out_l] => :jbus_gclk_byp
  port :jbus_div1 => [:x1, :in1]
  port :tcu_sel_jbus => [:x1, :selg]
  port :jbus_div0 => [:x1, :in0]
  port :pll_clk_out => [:x1, :pll_clk_out]
  port [:x1, :clk_out] => :jbus_gclk_out
end
