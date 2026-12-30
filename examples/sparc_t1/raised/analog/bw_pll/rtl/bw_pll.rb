# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_pll.v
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

# design/sys/iop/analog/bw_pll/rtl/bw_pll.v:45 (fixed configuration)
class BwPll < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_pll"
  end

  input :pll_raw_clock
  input :pll_vco_clock
  output :pll_feedback
  output :pll_bypassed
  output :pll_reset_n
  input :pll_sys_clk, width: 2
  input :pll_bypass
  input :pll_arst_l
  input :l2clk
  input :pll_clamp_fltr
  input :pll_div1, width: 6
  input :pll_div2, width: 6
  input :pll_div3, width: 6
  input :vdd_pll
  input :pll_char_in
  input :testmode
  input :vreg_seldb_l
  output :pll_raw_clk_out
  output :pll_vco_out
  output :pll_clk_out
  output :pll_clk_out_l
  output :pll_char_out, width: 2

  behavior do
    pll_feedback <= l2clk
    pll_reset_n <= pll_arst_l
    pll_bypassed <= pll_bypass
    pll_raw_clk_out <= pll_raw_clock
    pll_vco_out <= (pll_vco_clock & pll_arst_l)
    pll_clk_out <= mux(pll_bypass, pll_sys_clk[0], pll_vco_out)
    pll_clk_out_l <= (~pll_clk_out)
    pll_char_out <= cat((~pll_char_in), pll_char_in)
  end
end
