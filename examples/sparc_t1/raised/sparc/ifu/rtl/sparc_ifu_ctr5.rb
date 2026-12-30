# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_ctr5.v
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

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_ctr5.v:28 (fixed configuration)
class SparcIfuCtr5 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_ctr5"
  end

  output :limit
  output :so
  input :clk
  input :se
  input :si
  input :rst_ctr_l

  wire :count, width: 5
  wire :count_nxt, width: 5
  wire :sum, width: 5
  wire :cnt_reg_si, width: 5
  wire :sum_0_0
  wire :sum_1_1
  wire :sum_2_2
  wire :sum_3_3
  wire :sum_4_4

  instance :cnt_reg, DffS101, SIZE: 5
  port :count_nxt => [:cnt_reg, :din]
  port :clk => [:cnt_reg, :clk]
  port [:cnt_reg, :q] => :count
  port :se => [:cnt_reg, :se]
  port :cnt_reg_si => [:cnt_reg, :si]

  behavior do
    count_nxt <= (sum & rst_ctr_l.replicate(5))
    limit <= (count[4] & count[3])
    cnt_reg_si <= lit(0, width: 5)
    sum_0_0 <= (~count[0])
    sum_1_1 <= (count[1] ^ count[0])
    sum_2_2 <= (count[2] ^ (count[1] & count[0]))
    sum_3_3 <= (count[3] ^ ((count[2] & count[1]) & count[0]))
    sum_4_4 <= (count[4] ^ (((count[3] & count[2]) & count[1]) & count[0]))
    sum <= cat(sum_4_4, sum_3_3, sum_2_2, sum_1_1, sum_0_0)
    so <= lit(0, width: 1)
  end
end
