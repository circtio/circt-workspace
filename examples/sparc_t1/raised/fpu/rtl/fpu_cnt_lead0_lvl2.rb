# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_cnt_lead0_lvl2.v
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

# design/sys/iop/fpu/rtl/fpu_cnt_lead0_lvl2.v:27 (fixed configuration)
class FpuCntLead0Lvl2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_cnt_lead0_lvl2"
  end

  input :din_7_4_eq_0
  input :din_7_6_eq_0
  input :lead0_4b_0_hi
  input :din_3_0_eq_0
  input :din_3_2_eq_0
  input :lead0_4b_0_lo
  output :din_7_0_eq_0
  output :lead0_8b_1
  output :lead0_8b_0

  behavior do
    din_7_0_eq_0 <= (din_3_0_eq_0 & din_7_4_eq_0)
    lead0_8b_1 <= (((~din_7_4_eq_0) & din_7_6_eq_0) | (din_7_4_eq_0 & din_3_2_eq_0))
    lead0_8b_0 <= (((~din_7_4_eq_0) & lead0_4b_0_hi) | (din_7_4_eq_0 & lead0_4b_0_lo))
  end
end
