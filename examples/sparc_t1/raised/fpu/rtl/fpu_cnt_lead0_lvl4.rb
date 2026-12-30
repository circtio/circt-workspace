# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_cnt_lead0_lvl4.v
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

# design/sys/iop/fpu/rtl/fpu_cnt_lead0_lvl4.v:27 (fixed configuration)
class FpuCntLead0Lvl4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_cnt_lead0_lvl4"
  end

  input :din_31_16_eq_0
  input :din_31_24_eq_0
  input :lead0_16b_2_hi
  input :lead0_16b_1_hi
  input :lead0_16b_0_hi
  input :din_15_0_eq_0
  input :din_15_8_eq_0
  input :lead0_16b_2_lo
  input :lead0_16b_1_lo
  input :lead0_16b_0_lo
  output :din_31_0_eq_0
  output :lead0_32b_3
  output :lead0_32b_2
  output :lead0_32b_1
  output :lead0_32b_0

  behavior do
    din_31_0_eq_0 <= (din_15_0_eq_0 & din_31_16_eq_0)
    lead0_32b_3 <= (((~din_31_16_eq_0) & din_31_24_eq_0) | (din_31_16_eq_0 & din_15_8_eq_0))
    lead0_32b_2 <= (((~din_31_16_eq_0) & lead0_16b_2_hi) | (din_31_16_eq_0 & lead0_16b_2_lo))
    lead0_32b_1 <= (((~din_31_16_eq_0) & lead0_16b_1_hi) | (din_31_16_eq_0 & lead0_16b_1_lo))
    lead0_32b_0 <= (((~din_31_16_eq_0) & lead0_16b_0_hi) | (din_31_16_eq_0 & lead0_16b_0_lo))
  end
end
