# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_stb_ctldp.v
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

# T1-CPU/lsu/lsu_stb_ctldp.v:27 (fixed configuration)
class LsuStbCtldp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_stb_ctldp"
  end

  output :so
  output :stb_state_si_0, width: 2
  output :stb_state_si_1, width: 2
  output :stb_state_si_2, width: 2
  output :stb_state_si_3, width: 2
  output :stb_state_si_4, width: 2
  output :stb_state_si_5, width: 2
  output :stb_state_si_6, width: 2
  output :stb_state_si_7, width: 2
  output :stb_state_rtype_0, width: 2
  output :stb_state_rtype_1, width: 2
  output :stb_state_rtype_2, width: 2
  output :stb_state_rtype_3, width: 2
  output :stb_state_rtype_4, width: 2
  output :stb_state_rtype_5, width: 2
  output :stb_state_rtype_6, width: 2
  output :stb_state_rtype_7, width: 2
  output :stb_state_rmo, width: 8
  input :rclk
  input :si
  input :se
  input :stb_clk_en_l, width: 8
  input :lsu_stb_va_m, width: 2
  input :lsu_st_rq_type_m, width: 2
  input :lsu_st_rmo_m

  wire :stb_clk, width: 8
  wire :clk
  wire :ff_spec_write_0_din, width: 5
  wire :ff_spec_write_0_en
  wire :ff_spec_write_0_q, width: 5
  wire :ff_spec_write_0_si, width: 5
  wire :ff_spec_write_1_din, width: 5
  wire :ff_spec_write_1_en
  wire :ff_spec_write_1_q, width: 5
  wire :ff_spec_write_1_si, width: 5
  wire :ff_spec_write_2_din, width: 5
  wire :ff_spec_write_2_en
  wire :ff_spec_write_2_q, width: 5
  wire :ff_spec_write_2_si, width: 5
  wire :ff_spec_write_3_din, width: 5
  wire :ff_spec_write_3_en
  wire :ff_spec_write_3_q, width: 5
  wire :ff_spec_write_3_si, width: 5
  wire :ff_spec_write_4_din, width: 5
  wire :ff_spec_write_4_en
  wire :ff_spec_write_4_q, width: 5
  wire :ff_spec_write_4_si, width: 5
  wire :ff_spec_write_5_din, width: 5
  wire :ff_spec_write_5_en
  wire :ff_spec_write_5_q, width: 5
  wire :ff_spec_write_5_si, width: 5
  wire :ff_spec_write_6_din, width: 5
  wire :ff_spec_write_6_en
  wire :ff_spec_write_6_q, width: 5
  wire :ff_spec_write_6_si, width: 5
  wire :ff_spec_write_7_din, width: 5
  wire :ff_spec_write_7_en
  wire :ff_spec_write_7_q, width: 5
  wire :ff_spec_write_7_si, width: 5
  wire :stb_state_rmo_0_0
  wire :stb_state_rmo_1_1
  wire :stb_state_rmo_2_2
  wire :stb_state_rmo_3_3
  wire :stb_state_rmo_4_4
  wire :stb_state_rmo_5_5
  wire :stb_state_rmo_6_6
  wire :stb_state_rmo_7_7

  instance :ff_spec_write_0, DffeS89, SIZE: 5
  port :ff_spec_write_0_din => [:ff_spec_write_0, :din]
  port :ff_spec_write_0_en => [:ff_spec_write_0, :en]
  port :clk => [:ff_spec_write_0, :clk]
  port [:ff_spec_write_0, :q] => :ff_spec_write_0_q
  port :se => [:ff_spec_write_0, :se]
  port :ff_spec_write_0_si => [:ff_spec_write_0, :si]

  instance :ff_spec_write_1, DffeS89, SIZE: 5
  port :ff_spec_write_1_din => [:ff_spec_write_1, :din]
  port :ff_spec_write_1_en => [:ff_spec_write_1, :en]
  port :clk => [:ff_spec_write_1, :clk]
  port [:ff_spec_write_1, :q] => :ff_spec_write_1_q
  port :se => [:ff_spec_write_1, :se]
  port :ff_spec_write_1_si => [:ff_spec_write_1, :si]

  instance :ff_spec_write_2, DffeS89, SIZE: 5
  port :ff_spec_write_2_din => [:ff_spec_write_2, :din]
  port :ff_spec_write_2_en => [:ff_spec_write_2, :en]
  port :clk => [:ff_spec_write_2, :clk]
  port [:ff_spec_write_2, :q] => :ff_spec_write_2_q
  port :se => [:ff_spec_write_2, :se]
  port :ff_spec_write_2_si => [:ff_spec_write_2, :si]

  instance :ff_spec_write_3, DffeS89, SIZE: 5
  port :ff_spec_write_3_din => [:ff_spec_write_3, :din]
  port :ff_spec_write_3_en => [:ff_spec_write_3, :en]
  port :clk => [:ff_spec_write_3, :clk]
  port [:ff_spec_write_3, :q] => :ff_spec_write_3_q
  port :se => [:ff_spec_write_3, :se]
  port :ff_spec_write_3_si => [:ff_spec_write_3, :si]

  instance :ff_spec_write_4, DffeS89, SIZE: 5
  port :ff_spec_write_4_din => [:ff_spec_write_4, :din]
  port :ff_spec_write_4_en => [:ff_spec_write_4, :en]
  port :clk => [:ff_spec_write_4, :clk]
  port [:ff_spec_write_4, :q] => :ff_spec_write_4_q
  port :se => [:ff_spec_write_4, :se]
  port :ff_spec_write_4_si => [:ff_spec_write_4, :si]

  instance :ff_spec_write_5, DffeS89, SIZE: 5
  port :ff_spec_write_5_din => [:ff_spec_write_5, :din]
  port :ff_spec_write_5_en => [:ff_spec_write_5, :en]
  port :clk => [:ff_spec_write_5, :clk]
  port [:ff_spec_write_5, :q] => :ff_spec_write_5_q
  port :se => [:ff_spec_write_5, :se]
  port :ff_spec_write_5_si => [:ff_spec_write_5, :si]

  instance :ff_spec_write_6, DffeS89, SIZE: 5
  port :ff_spec_write_6_din => [:ff_spec_write_6, :din]
  port :ff_spec_write_6_en => [:ff_spec_write_6, :en]
  port :clk => [:ff_spec_write_6, :clk]
  port [:ff_spec_write_6, :q] => :ff_spec_write_6_q
  port :se => [:ff_spec_write_6, :se]
  port :ff_spec_write_6_si => [:ff_spec_write_6, :si]

  instance :ff_spec_write_7, DffeS89, SIZE: 5
  port :ff_spec_write_7_din => [:ff_spec_write_7, :din]
  port :ff_spec_write_7_en => [:ff_spec_write_7, :en]
  port :clk => [:ff_spec_write_7, :clk]
  port [:ff_spec_write_7, :q] => :ff_spec_write_7_q
  port :se => [:ff_spec_write_7, :se]
  port :ff_spec_write_7_si => [:ff_spec_write_7, :si]

  behavior do
    clk <= rclk
    ff_spec_write_0_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_0_en <= (~stb_clk_en_l[0])
    stb_state_rtype_0 <= ff_spec_write_0_q[2..1]
    stb_state_si_0 <= ff_spec_write_0_q[4..3]
    ff_spec_write_0_si <= lit(0, width: 5)
    ff_spec_write_1_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_1_en <= (~stb_clk_en_l[1])
    stb_state_rtype_1 <= ff_spec_write_1_q[2..1]
    stb_state_si_1 <= ff_spec_write_1_q[4..3]
    ff_spec_write_1_si <= lit(0, width: 5)
    ff_spec_write_2_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_2_en <= (~stb_clk_en_l[2])
    stb_state_rtype_2 <= ff_spec_write_2_q[2..1]
    stb_state_si_2 <= ff_spec_write_2_q[4..3]
    ff_spec_write_2_si <= lit(0, width: 5)
    ff_spec_write_3_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_3_en <= (~stb_clk_en_l[3])
    stb_state_rtype_3 <= ff_spec_write_3_q[2..1]
    stb_state_si_3 <= ff_spec_write_3_q[4..3]
    ff_spec_write_3_si <= lit(0, width: 5)
    ff_spec_write_4_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_4_en <= (~stb_clk_en_l[4])
    stb_state_rtype_4 <= ff_spec_write_4_q[2..1]
    stb_state_si_4 <= ff_spec_write_4_q[4..3]
    ff_spec_write_4_si <= lit(0, width: 5)
    ff_spec_write_5_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_5_en <= (~stb_clk_en_l[5])
    stb_state_rtype_5 <= ff_spec_write_5_q[2..1]
    stb_state_si_5 <= ff_spec_write_5_q[4..3]
    ff_spec_write_5_si <= lit(0, width: 5)
    ff_spec_write_6_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_6_en <= (~stb_clk_en_l[6])
    stb_state_rtype_6 <= ff_spec_write_6_q[2..1]
    stb_state_si_6 <= ff_spec_write_6_q[4..3]
    ff_spec_write_6_si <= lit(0, width: 5)
    ff_spec_write_7_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_7_en <= (~stb_clk_en_l[7])
    stb_state_rtype_7 <= ff_spec_write_7_q[2..1]
    stb_state_si_7 <= ff_spec_write_7_q[4..3]
    ff_spec_write_7_si <= lit(0, width: 5)
    stb_state_rmo_0_0 <= ff_spec_write_0_q[0]
    stb_state_rmo_1_1 <= ff_spec_write_1_q[0]
    stb_state_rmo_2_2 <= ff_spec_write_2_q[0]
    stb_state_rmo_3_3 <= ff_spec_write_3_q[0]
    stb_state_rmo_4_4 <= ff_spec_write_4_q[0]
    stb_state_rmo_5_5 <= ff_spec_write_5_q[0]
    stb_state_rmo_6_6 <= ff_spec_write_6_q[0]
    stb_state_rmo_7_7 <= ff_spec_write_7_q[0]
    stb_state_rmo <= cat(
      stb_state_rmo_7_7, stb_state_rmo_6_6, stb_state_rmo_5_5, stb_state_rmo_4_4, stb_state_rmo_3_3,
      stb_state_rmo_2_2, stb_state_rmo_1_1, stb_state_rmo_0_0
    )
    so <= lit(0, width: 1)
  end
end
