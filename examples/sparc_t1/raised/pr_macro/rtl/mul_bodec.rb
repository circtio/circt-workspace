# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: mul64.v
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

# design/sys/iop/pr_macro/rtl/mul64.v:2403 (fixed configuration)
class MulBodec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mul_bodec"
  end

  input :x
  input :b, width: 16
  output :b0, width: 3
  output :b1, width: 3
  output :b2, width: 3
  output :b3, width: 3
  output :b4, width: 3
  output :b5, width: 3
  output :b6, width: 3
  output :b7, width: 3

  wire :b0_0_0
  wire :b0_1_1
  wire :b0_2_2
  wire :b1_0_0
  wire :b1_1_1
  wire :b1_2_2
  wire :b2_0_0
  wire :b2_1_1
  wire :b2_2_2
  wire :b3_0_0
  wire :b3_1_1
  wire :b3_2_2
  wire :b4_0_0
  wire :b4_1_1
  wire :b4_2_2
  wire :b5_0_0
  wire :b5_1_1
  wire :b5_2_2
  wire :b6_0_0
  wire :b6_1_1
  wire :b6_2_2
  wire :b7_0_0
  wire :b7_1_1
  wire :b7_2_2

  behavior do
    b0_0_0 <= ((((~b[1]) & b[0]) & x) | ((b[1] & (~b[0])) & (~x)))
    b0_1_1 <= (~(((b[1] & b[0]) & x) | (((~b[1]) & (~b[0])) & (~x))))
    b0_2_2 <= b[1]
    b0 <= cat(b0_2_2, b0_1_1, b0_0_0)
    b1_0_0 <= ((((~b[3]) & b[2]) & b[1]) | ((b[3] & (~b[2])) & (~b[1])))
    b1_1_1 <= (~(((b[3] & b[2]) & b[1]) | (((~b[3]) & (~b[2])) & (~b[1]))))
    b1_2_2 <= b[3]
    b1 <= cat(b1_2_2, b1_1_1, b1_0_0)
    b2_0_0 <= ((((~b[5]) & b[4]) & b[3]) | ((b[5] & (~b[4])) & (~b[3])))
    b2_1_1 <= (~(((b[5] & b[4]) & b[3]) | (((~b[5]) & (~b[4])) & (~b[3]))))
    b2_2_2 <= b[5]
    b2 <= cat(b2_2_2, b2_1_1, b2_0_0)
    b3_0_0 <= ((((~b[7]) & b[6]) & b[5]) | ((b[7] & (~b[6])) & (~b[5])))
    b3_1_1 <= (~(((b[7] & b[6]) & b[5]) | (((~b[7]) & (~b[6])) & (~b[5]))))
    b3_2_2 <= b[7]
    b3 <= cat(b3_2_2, b3_1_1, b3_0_0)
    b4_0_0 <= ((((~b[9]) & b[8]) & b[7]) | ((b[9] & (~b[8])) & (~b[7])))
    b4_1_1 <= (~(((b[9] & b[8]) & b[7]) | (((~b[9]) & (~b[8])) & (~b[7]))))
    b4_2_2 <= b[9]
    b4 <= cat(b4_2_2, b4_1_1, b4_0_0)
    b5_0_0 <= ((((~b[11]) & b[10]) & b[9]) | ((b[11] & (~b[10])) & (~b[9])))
    b5_1_1 <= (~(((b[11] & b[10]) & b[9]) | (((~b[11]) & (~b[10])) & (~b[9]))))
    b5_2_2 <= b[11]
    b5 <= cat(b5_2_2, b5_1_1, b5_0_0)
    b6_0_0 <= ((((~b[13]) & b[12]) & b[11]) | ((b[13] & (~b[12])) & (~b[11])))
    b6_1_1 <= (~(((b[13] & b[12]) & b[11]) | (((~b[13]) & (~b[12])) & (~b[11]))))
    b6_2_2 <= b[13]
    b6 <= cat(b6_2_2, b6_1_1, b6_0_0)
    b7_0_0 <= ((((~b[15]) & b[14]) & b[13]) | ((b[15] & (~b[14])) & (~b[13])))
    b7_1_1 <= (~(((b[15] & b[14]) & b[13]) | (((~b[15]) & (~b[14])) & (~b[13]))))
    b7_2_2 <= b[15]
    b7 <= cat(b7_2_2, b7_1_1, b7_0_0)
  end
end
