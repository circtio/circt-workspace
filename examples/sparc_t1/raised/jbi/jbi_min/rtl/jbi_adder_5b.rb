# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_wrtrk_ptag_sum.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_wrtrk_ptag_sum.v:689 (fixed configuration)
class JbiAdder5b < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_adder_5b"
  end

  output :sum, width: 5
  output :cout
  input :oper1, width: 5
  input :oper2, width: 5
  input :cin

  wire :gen, width: 5
  wire :prop, width: 5
  wire :carry, width: 6
  wire :carry_1_1
  wire :carry_2_2
  wire :carry_3_3
  wire :carry_4_4
  wire :carry_5_5
  wire :gen_0_0
  wire :gen_1_1
  wire :gen_2_2
  wire :gen_3_3
  wire :gen_4_4
  wire :prop_0_0
  wire :prop_1_1
  wire :prop_2_2
  wire :prop_3_3
  wire :prop_4_4
  wire :sum_0_0
  wire :sum_1_1
  wire :sum_2_2
  wire :sum_3_3
  wire :sum_4_4

  behavior do
    cout <= carry_5_5
    carry_1_1 <= ((cin & prop_0_0) | gen_0_0)
    carry_2_2 <= ((((cin & prop_0_0) & prop_1_1) | (gen_0_0 & prop_1_1)) | gen_1_1)
    _carry_3_3_1 = (((((cin & prop_0_0) & prop_1_1) & prop_2_2) | ((gen_0_0 & prop_1_1) & prop_2_2)) | (gen_1_1 & prop_2_2))
    carry_3_3 <= (_carry_3_3_1 | gen_2_2)
    _carry_4_4_2 = (((((cin & prop_0_0) & prop_1_1) & prop_2_2) & prop_3_3) | (((gen_0_0 & prop_1_1) & prop_2_2) & prop_3_3))
    carry_4_4 <= (((_carry_4_4_2 | ((gen_1_1 & prop_2_2) & prop_3_3)) | (gen_2_2 & prop_3_3)) | gen_3_3)
    _carry_5_5_3 = ((((((cin & prop_0_0) & prop_1_1) & prop_2_2) & prop_3_3) & prop_4_4) | ((((gen_0_0 & prop_1_1) & prop_2_2) & prop_3_3) & prop_4_4))
    _carry_5_5_4 = ((_carry_5_5_3 | (((gen_1_1 & prop_2_2) & prop_3_3) & prop_4_4)) | ((gen_2_2 & prop_3_3) & prop_4_4))
    carry_5_5 <= ((_carry_5_5_4 | (gen_3_3 & prop_4_4)) | gen_4_4)
    carry <= cat(carry_5_5, carry_4_4, carry_3_3, carry_2_2, carry_1_1, cin)
    gen_0_0 <= (oper1[0] & oper2[0])
    gen_1_1 <= (oper1[1] & oper2[1])
    gen_2_2 <= (oper1[2] & oper2[2])
    gen_3_3 <= (oper1[3] & oper2[3])
    gen_4_4 <= (oper1[4] & oper2[4])
    gen <= cat(gen_4_4, gen_3_3, gen_2_2, gen_1_1, gen_0_0)
    prop_0_0 <= (oper1[0] | oper2[0])
    prop_1_1 <= (oper1[1] | oper2[1])
    prop_2_2 <= (oper1[2] | oper2[2])
    prop_3_3 <= (oper1[3] | oper2[3])
    prop_4_4 <= (oper1[4] | oper2[4])
    prop <= cat(prop_4_4, prop_3_3, prop_2_2, prop_1_1, prop_0_0)
    sum_0_0 <= ((oper1[0] ^ oper2[0]) ^ cin)
    sum_1_1 <= ((oper1[1] ^ oper2[1]) ^ carry_1_1)
    sum_2_2 <= ((oper1[2] ^ oper2[2]) ^ carry_2_2)
    sum_3_3 <= ((oper1[3] ^ oper2[3]) ^ carry_3_3)
    sum_4_4 <= ((oper1[4] ^ oper2[4]) ^ carry_4_4)
    sum <= cat(sum_4_4, sum_3_3, sum_2_2, sum_1_1, sum_0_0)
  end
end
