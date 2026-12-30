# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_in2_gt_in1_3to1.v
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

# design/sys/iop/fpu/rtl/fpu_in2_gt_in1_3to1.v:27 (fixed configuration)
class FpuIn2GtIn13to1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_in2_gt_in1_3to1"
  end

  input :din2_neq_din1_hi
  input :din2_gt_din1_hi
  input :din2_neq_din1_mid
  input :din2_gt_din1_mid
  input :din2_neq_din1_lo
  input :din2_gt_din1_lo
  output :din2_neq_din1
  output :din2_gt_din1

  behavior do
    din2_neq_din1 <= ((din2_neq_din1_hi | din2_neq_din1_mid) | din2_neq_din1_lo)
    _din2_gt_din1_1 = ((din2_neq_din1_hi & din2_gt_din1_hi) | (((~din2_neq_din1_hi) & din2_neq_din1_mid) & din2_gt_din1_mid))
    din2_gt_din1 <= (_din2_gt_din1_1 | (((~din2_neq_din1_hi) & (~din2_neq_din1_mid)) & din2_gt_din1_lo))
  end
end
