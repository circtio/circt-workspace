# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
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

# design/sys/iop/sparc/lsu/rtl/lsu_stb_ctldp.v:27 (fixed configuration)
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
  wire :stb0_clkbuf_clk
  wire :stb0_clkbuf_enb_l
  wire :stb0_clkbuf_tmb_l
  wire :stb1_clkbuf_clk
  wire :stb1_clkbuf_enb_l
  wire :stb1_clkbuf_tmb_l
  wire :stb2_clkbuf_clk
  wire :stb2_clkbuf_enb_l
  wire :stb2_clkbuf_tmb_l
  wire :stb3_clkbuf_clk
  wire :stb3_clkbuf_enb_l
  wire :stb3_clkbuf_tmb_l
  wire :stb4_clkbuf_clk
  wire :stb4_clkbuf_enb_l
  wire :stb4_clkbuf_tmb_l
  wire :stb5_clkbuf_clk
  wire :stb5_clkbuf_enb_l
  wire :stb5_clkbuf_tmb_l
  wire :stb6_clkbuf_clk
  wire :stb6_clkbuf_enb_l
  wire :stb6_clkbuf_tmb_l
  wire :stb7_clkbuf_clk
  wire :stb7_clkbuf_enb_l
  wire :stb7_clkbuf_tmb_l
  wire :ff_spec_write_0_din, width: 5
  wire :ff_spec_write_0_clk
  wire :ff_spec_write_0_q, width: 5
  wire :ff_spec_write_0_si, width: 5
  wire :ff_spec_write_1_din, width: 5
  wire :ff_spec_write_1_clk
  wire :ff_spec_write_1_q, width: 5
  wire :ff_spec_write_1_si, width: 5
  wire :ff_spec_write_2_din, width: 5
  wire :ff_spec_write_2_clk
  wire :ff_spec_write_2_q, width: 5
  wire :ff_spec_write_2_si, width: 5
  wire :ff_spec_write_3_din, width: 5
  wire :ff_spec_write_3_clk
  wire :ff_spec_write_3_q, width: 5
  wire :ff_spec_write_3_si, width: 5
  wire :ff_spec_write_4_din, width: 5
  wire :ff_spec_write_4_clk
  wire :ff_spec_write_4_q, width: 5
  wire :ff_spec_write_4_si, width: 5
  wire :ff_spec_write_5_din, width: 5
  wire :ff_spec_write_5_clk
  wire :ff_spec_write_5_q, width: 5
  wire :ff_spec_write_5_si, width: 5
  wire :ff_spec_write_6_din, width: 5
  wire :ff_spec_write_6_clk
  wire :ff_spec_write_6_q, width: 5
  wire :ff_spec_write_6_si, width: 5
  wire :ff_spec_write_7_din, width: 5
  wire :ff_spec_write_7_clk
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

  instance :stb0_clkbuf, ClkenBuf
  port [:stb0_clkbuf, :clk] => :stb0_clkbuf_clk
  port :clk => [:stb0_clkbuf, :rclk]
  port :stb0_clkbuf_enb_l => [:stb0_clkbuf, :enb_l]
  port :stb0_clkbuf_tmb_l => [:stb0_clkbuf, :tmb_l]

  instance :stb1_clkbuf, ClkenBuf
  port [:stb1_clkbuf, :clk] => :stb1_clkbuf_clk
  port :clk => [:stb1_clkbuf, :rclk]
  port :stb1_clkbuf_enb_l => [:stb1_clkbuf, :enb_l]
  port :stb1_clkbuf_tmb_l => [:stb1_clkbuf, :tmb_l]

  instance :stb2_clkbuf, ClkenBuf
  port [:stb2_clkbuf, :clk] => :stb2_clkbuf_clk
  port :clk => [:stb2_clkbuf, :rclk]
  port :stb2_clkbuf_enb_l => [:stb2_clkbuf, :enb_l]
  port :stb2_clkbuf_tmb_l => [:stb2_clkbuf, :tmb_l]

  instance :stb3_clkbuf, ClkenBuf
  port [:stb3_clkbuf, :clk] => :stb3_clkbuf_clk
  port :clk => [:stb3_clkbuf, :rclk]
  port :stb3_clkbuf_enb_l => [:stb3_clkbuf, :enb_l]
  port :stb3_clkbuf_tmb_l => [:stb3_clkbuf, :tmb_l]

  instance :stb4_clkbuf, ClkenBuf
  port [:stb4_clkbuf, :clk] => :stb4_clkbuf_clk
  port :clk => [:stb4_clkbuf, :rclk]
  port :stb4_clkbuf_enb_l => [:stb4_clkbuf, :enb_l]
  port :stb4_clkbuf_tmb_l => [:stb4_clkbuf, :tmb_l]

  instance :stb5_clkbuf, ClkenBuf
  port [:stb5_clkbuf, :clk] => :stb5_clkbuf_clk
  port :clk => [:stb5_clkbuf, :rclk]
  port :stb5_clkbuf_enb_l => [:stb5_clkbuf, :enb_l]
  port :stb5_clkbuf_tmb_l => [:stb5_clkbuf, :tmb_l]

  instance :stb6_clkbuf, ClkenBuf
  port [:stb6_clkbuf, :clk] => :stb6_clkbuf_clk
  port :clk => [:stb6_clkbuf, :rclk]
  port :stb6_clkbuf_enb_l => [:stb6_clkbuf, :enb_l]
  port :stb6_clkbuf_tmb_l => [:stb6_clkbuf, :tmb_l]

  instance :stb7_clkbuf, ClkenBuf
  port [:stb7_clkbuf, :clk] => :stb7_clkbuf_clk
  port :clk => [:stb7_clkbuf, :rclk]
  port :stb7_clkbuf_enb_l => [:stb7_clkbuf, :enb_l]
  port :stb7_clkbuf_tmb_l => [:stb7_clkbuf, :tmb_l]

  instance :ff_spec_write_0, DffS101, SIZE: 5
  port :ff_spec_write_0_din => [:ff_spec_write_0, :din]
  port :ff_spec_write_0_clk => [:ff_spec_write_0, :clk]
  port [:ff_spec_write_0, :q] => :ff_spec_write_0_q
  port :se => [:ff_spec_write_0, :se]
  port :ff_spec_write_0_si => [:ff_spec_write_0, :si]

  instance :ff_spec_write_1, DffS101, SIZE: 5
  port :ff_spec_write_1_din => [:ff_spec_write_1, :din]
  port :ff_spec_write_1_clk => [:ff_spec_write_1, :clk]
  port [:ff_spec_write_1, :q] => :ff_spec_write_1_q
  port :se => [:ff_spec_write_1, :se]
  port :ff_spec_write_1_si => [:ff_spec_write_1, :si]

  instance :ff_spec_write_2, DffS101, SIZE: 5
  port :ff_spec_write_2_din => [:ff_spec_write_2, :din]
  port :ff_spec_write_2_clk => [:ff_spec_write_2, :clk]
  port [:ff_spec_write_2, :q] => :ff_spec_write_2_q
  port :se => [:ff_spec_write_2, :se]
  port :ff_spec_write_2_si => [:ff_spec_write_2, :si]

  instance :ff_spec_write_3, DffS101, SIZE: 5
  port :ff_spec_write_3_din => [:ff_spec_write_3, :din]
  port :ff_spec_write_3_clk => [:ff_spec_write_3, :clk]
  port [:ff_spec_write_3, :q] => :ff_spec_write_3_q
  port :se => [:ff_spec_write_3, :se]
  port :ff_spec_write_3_si => [:ff_spec_write_3, :si]

  instance :ff_spec_write_4, DffS101, SIZE: 5
  port :ff_spec_write_4_din => [:ff_spec_write_4, :din]
  port :ff_spec_write_4_clk => [:ff_spec_write_4, :clk]
  port [:ff_spec_write_4, :q] => :ff_spec_write_4_q
  port :se => [:ff_spec_write_4, :se]
  port :ff_spec_write_4_si => [:ff_spec_write_4, :si]

  instance :ff_spec_write_5, DffS101, SIZE: 5
  port :ff_spec_write_5_din => [:ff_spec_write_5, :din]
  port :ff_spec_write_5_clk => [:ff_spec_write_5, :clk]
  port [:ff_spec_write_5, :q] => :ff_spec_write_5_q
  port :se => [:ff_spec_write_5, :se]
  port :ff_spec_write_5_si => [:ff_spec_write_5, :si]

  instance :ff_spec_write_6, DffS101, SIZE: 5
  port :ff_spec_write_6_din => [:ff_spec_write_6, :din]
  port :ff_spec_write_6_clk => [:ff_spec_write_6, :clk]
  port [:ff_spec_write_6, :q] => :ff_spec_write_6_q
  port :se => [:ff_spec_write_6, :se]
  port :ff_spec_write_6_si => [:ff_spec_write_6, :si]

  instance :ff_spec_write_7, DffS101, SIZE: 5
  port :ff_spec_write_7_din => [:ff_spec_write_7, :din]
  port :ff_spec_write_7_clk => [:ff_spec_write_7, :clk]
  port [:ff_spec_write_7, :q] => :ff_spec_write_7_q
  port :se => [:ff_spec_write_7, :se]
  port :ff_spec_write_7_si => [:ff_spec_write_7, :si]

  behavior do
    clk <= rclk
    stb0_clkbuf_enb_l <= stb_clk_en_l[0]
    stb0_clkbuf_tmb_l <= (~se)
    stb1_clkbuf_enb_l <= stb_clk_en_l[1]
    stb1_clkbuf_tmb_l <= (~se)
    stb2_clkbuf_enb_l <= stb_clk_en_l[2]
    stb2_clkbuf_tmb_l <= (~se)
    stb3_clkbuf_enb_l <= stb_clk_en_l[3]
    stb3_clkbuf_tmb_l <= (~se)
    stb4_clkbuf_enb_l <= stb_clk_en_l[4]
    stb4_clkbuf_tmb_l <= (~se)
    stb5_clkbuf_enb_l <= stb_clk_en_l[5]
    stb5_clkbuf_tmb_l <= (~se)
    stb6_clkbuf_enb_l <= stb_clk_en_l[6]
    stb6_clkbuf_tmb_l <= (~se)
    stb7_clkbuf_enb_l <= stb_clk_en_l[7]
    stb7_clkbuf_tmb_l <= (~se)
    ff_spec_write_0_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_0_clk <= stb0_clkbuf_clk
    stb_state_rtype_0 <= ff_spec_write_0_q[2..1]
    stb_state_si_0 <= ff_spec_write_0_q[4..3]
    ff_spec_write_0_si <= lit(0, width: 5)
    ff_spec_write_1_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_1_clk <= stb1_clkbuf_clk
    stb_state_rtype_1 <= ff_spec_write_1_q[2..1]
    stb_state_si_1 <= ff_spec_write_1_q[4..3]
    ff_spec_write_1_si <= lit(0, width: 5)
    ff_spec_write_2_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_2_clk <= stb2_clkbuf_clk
    stb_state_rtype_2 <= ff_spec_write_2_q[2..1]
    stb_state_si_2 <= ff_spec_write_2_q[4..3]
    ff_spec_write_2_si <= lit(0, width: 5)
    ff_spec_write_3_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_3_clk <= stb3_clkbuf_clk
    stb_state_rtype_3 <= ff_spec_write_3_q[2..1]
    stb_state_si_3 <= ff_spec_write_3_q[4..3]
    ff_spec_write_3_si <= lit(0, width: 5)
    ff_spec_write_4_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_4_clk <= stb4_clkbuf_clk
    stb_state_rtype_4 <= ff_spec_write_4_q[2..1]
    stb_state_si_4 <= ff_spec_write_4_q[4..3]
    ff_spec_write_4_si <= lit(0, width: 5)
    ff_spec_write_5_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_5_clk <= stb5_clkbuf_clk
    stb_state_rtype_5 <= ff_spec_write_5_q[2..1]
    stb_state_si_5 <= ff_spec_write_5_q[4..3]
    ff_spec_write_5_si <= lit(0, width: 5)
    ff_spec_write_6_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_6_clk <= stb6_clkbuf_clk
    stb_state_rtype_6 <= ff_spec_write_6_q[2..1]
    stb_state_si_6 <= ff_spec_write_6_q[4..3]
    ff_spec_write_6_si <= lit(0, width: 5)
    ff_spec_write_7_din <= cat(lsu_stb_va_m, lsu_st_rq_type_m, lsu_st_rmo_m)
    ff_spec_write_7_clk <= stb7_clkbuf_clk
    stb_state_rtype_7 <= ff_spec_write_7_q[2..1]
    stb_state_si_7 <= ff_spec_write_7_q[4..3]
    ff_spec_write_7_si <= lit(0, width: 5)
    stb_clk <= cat(
      stb7_clkbuf_clk, stb6_clkbuf_clk, stb5_clkbuf_clk, stb4_clkbuf_clk, stb3_clkbuf_clk,
      stb2_clkbuf_clk, stb1_clkbuf_clk, stb0_clkbuf_clk
    )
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
