# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: fpu_in2_gt_in1_3b.v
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

# design/sys/iop/fpu/rtl/fpu_in2_gt_in1_3b.v:27 (fixed configuration)
class FpuIn2GtIn13b < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fpu_in2_gt_in1_3b"
  end

  input :din1, width: 3
  input :din2, width: 3
  output :din2_neq_din1
  output :din2_gt_din1

  wire :din2_eq_din1, width: 3

  behavior do
    din2_eq_din1 <= (~(din1 ^ din2))
    din2_neq_din1 <= (~reduce_and(din2_eq_din1))
    din2_gt_din1 <= ((((~din1[2]) & din2[2]) | ((din2_eq_din1[2] & (~din1[1])) & din2[1])) | ((reduce_and(din2_eq_din1[2..1]) & (~din1[0])) & din2[0]))
  end
end
