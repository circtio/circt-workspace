# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_ecl_cnt6.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_ecl_cnt6.v:26 (fixed configuration)
class SparcExuEclCnt6 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_ecl_cnt6"
  end

  output :cntr, width: 6
  input :reset
  input :clk
  input :se

  wire :next_cntr, width: 6
  wire :tog1
  wire :tog2
  wire :tog3
  wire :tog4
  wire :tog5
  wire :cntr_dff_q, width: 6
  wire :cntr_dff_si, width: 6
  wire :next_cntr_0_0
  wire :next_cntr_1_1
  wire :next_cntr_2_2
  wire :next_cntr_3_3
  wire :next_cntr_4_4
  wire :next_cntr_5_5

  instance :cntr_dff, DffS98, SIZE: 6
  port :next_cntr => [:cntr_dff, :din]
  port :clk => [:cntr_dff, :clk]
  port [:cntr_dff, :q] => :cntr_dff_q
  port :se => [:cntr_dff, :se]
  port :cntr_dff_si => [:cntr_dff, :si]

  behavior do
    tog1 <= cntr[0]
    tog2 <= (cntr[0] & cntr[1])
    tog3 <= ((cntr[0] & cntr[1]) & cntr[2])
    tog4 <= (((cntr[0] & cntr[1]) & cntr[2]) & cntr[3])
    tog5 <= ((((cntr[0] & cntr[1]) & cntr[2]) & cntr[3]) & cntr[4])
    cntr <= cntr_dff_q
    cntr_dff_si <= lit(0, width: 6)
    next_cntr_0_0 <= ((~reset) & (~cntr[0]))
    next_cntr_1_1 <= ((~reset) & (((~cntr[1]) & tog1) | (cntr[1] & (~tog1))))
    next_cntr_2_2 <= ((~reset) & (((~cntr[2]) & tog2) | (cntr[2] & (~tog2))))
    next_cntr_3_3 <= ((~reset) & (((~cntr[3]) & tog3) | (cntr[3] & (~tog3))))
    next_cntr_4_4 <= ((~reset) & (((~cntr[4]) & tog4) | (cntr[4] & (~tog4))))
    next_cntr_5_5 <= ((~reset) & (((~cntr[5]) & tog5) | (cntr[5] & (~tog5))))
    next_cntr <= cat(next_cntr_5_5, next_cntr_4_4, next_cntr_3_3, next_cntr_2_2, next_cntr_1_1, next_cntr_0_0)
  end
end
