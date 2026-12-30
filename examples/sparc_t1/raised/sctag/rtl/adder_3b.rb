# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_mbctl.v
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

# design/sys/iop/sctag/rtl/sctag_mbctl.v:3814 (fixed configuration)
class Adder3b < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "adder_3b"
  end

  output :sum, width: 3
  output :cout
  input :oper1, width: 3
  input :oper2, width: 3
  input :cin

  wire :gen, width: 3
  wire :prop, width: 3
  wire :carry, width: 4
  wire :carry_1_1
  wire :carry_2_2
  wire :carry_3_3
  wire :gen_0_0
  wire :gen_1_1
  wire :gen_2_2
  wire :prop_0_0
  wire :prop_1_1
  wire :prop_2_2
  wire :sum_0_0
  wire :sum_1_1
  wire :sum_2_2

  behavior do
    cout <= carry_3_3
    carry_1_1 <= ((cin & prop_0_0) | gen_0_0)
    carry_2_2 <= ((((cin & prop_0_0) & prop_1_1) | (gen_0_0 & prop_1_1)) | gen_1_1)
    _carry_3_3_1 = (((((cin & prop_0_0) & prop_1_1) & prop_2_2) | ((gen_0_0 & prop_1_1) & prop_2_2)) | (gen_1_1 & prop_2_2))
    carry_3_3 <= (_carry_3_3_1 | gen_2_2)
    carry <= cat(carry_3_3, carry_2_2, carry_1_1, cin)
    gen_0_0 <= (oper1[0] & oper2[0])
    gen_1_1 <= (oper1[1] & oper2[1])
    gen_2_2 <= (oper1[2] & oper2[2])
    gen <= cat(gen_2_2, gen_1_1, gen_0_0)
    prop_0_0 <= (oper1[0] | oper2[0])
    prop_1_1 <= (oper1[1] | oper2[1])
    prop_2_2 <= (oper1[2] | oper2[2])
    prop <= cat(prop_2_2, prop_1_1, prop_0_0)
    sum_0_0 <= ((oper1[0] ^ oper2[0]) ^ cin)
    sum_1_1 <= ((oper1[1] ^ oper2[1]) ^ carry_1_1)
    sum_2_2 <= ((oper1[2] ^ oper2[2]) ^ carry_2_2)
    sum <= cat(sum_2_2, sum_1_1, sum_0_0)
  end
end
