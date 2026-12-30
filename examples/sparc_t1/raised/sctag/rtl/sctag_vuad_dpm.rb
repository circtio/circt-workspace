# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_vuad_dpm.v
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

# design/sys/iop/sctag/rtl/sctag_vuad_dpm.v:21 (fixed configuration)
class SctagVuadDpm < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_vuad_dpm"
  end

  output :so
  output :bistordiag_ua_data, width: 26
  output :bistordiag_vd_data, width: 26
  output :vuad_dp_diag_data_c7, width: 26
  output :vuad_syndrome_c9, width: 4
  output :parity_c4, width: 4
  input :rclk
  input :si
  input :se
  input :diag_rd_ua_out, width: 26
  input :diag_rd_vd_out, width: 26
  input :arbctl_acc_ua_c2
  input :valid_rd_parity_c2
  input :dirty_rd_parity_c2
  input :used_rd_parity_c2
  input :alloc_rd_parity_c2
  input :arbdata_wr_data_c2, width: 26
  input :bist_vuad_data_in, width: 8
  input :sel_diag1_data_wr_c3
  input :sel_diag0_data_wr_c3

  wire :diag_out_c2, width: 26
  wire :diag_out_c3, width: 26
  wire :diag_out_c4, width: 26
  wire :diag_out_c5, width: 26
  wire :diag_out_c6, width: 26
  wire :diag_out_c7, width: 26
  wire :diag_out_c8, width: 26
  wire :parity_c3, width: 4
  wire :parity_c5, width: 4
  wire :parity_c6, width: 4
  wire :vuad_syndrome_c7, width: 4
  wire :vuad_syndrome_c8, width: 4
  wire :bist_data_c3, width: 26
  wire :arbdata_wr_data_c3, width: 26
  wire :bistordiag_ua_data_in, width: 26
  wire :bistordiag_vd_data_in, width: 26
  wire :mux_diag_out_c2_dout, width: 26
  wire :mux_diag_out_c2_sel1
  wire :ff_diag_out_c3_q, width: 26
  wire :ff_diag_out_c3_si, width: 26
  wire :ff_diag_out_c4_q, width: 26
  wire :ff_diag_out_c4_si, width: 26
  wire :ff_diag_out_c5_q, width: 26
  wire :ff_diag_out_c5_si, width: 26
  wire :ff_diag_out_c6_q, width: 26
  wire :ff_diag_out_c6_si, width: 26
  wire :ff_diag_out_c7_q, width: 26
  wire :ff_diag_out_c7_si, width: 26
  wire :ff_diag_out_c8_q, width: 26
  wire :ff_diag_out_c8_si, width: 26
  wire :ff_parity_c3_din, width: 4
  wire :ff_parity_c3_q, width: 4
  wire :ff_parity_c3_si, width: 4
  wire :ff_parity_c4_q, width: 4
  wire :ff_parity_c4_si, width: 4
  wire :ff_parity_c5_q, width: 4
  wire :ff_parity_c5_si, width: 4
  wire :ff_parity_c6_q, width: 4
  wire :ff_parity_c6_si, width: 4
  wire :ff_vuad_syndrome_c7_q, width: 4
  wire :ff_vuad_syndrome_c7_si, width: 4
  wire :ff_vuad_syndrome_c8_q, width: 4
  wire :ff_vuad_syndrome_c8_si, width: 4
  wire :ff_vuad_syndrome_c9_q, width: 4
  wire :ff_vuad_syndrome_c9_si, width: 4
  wire :ff_arbdata_wr_data_c3_q, width: 26
  wire :ff_arbdata_wr_data_c3_si, width: 26
  wire :mux_lhs_bistordiag_data_dout, width: 26
  wire :mux_lhs_bistordiag_data_in0, width: 26
  wire :mux_lhs_bistordiag_data_in1, width: 26
  wire :mux_lhs_bistordiag_data_sel1
  wire :ff_bistordiag_ua_data_q, width: 26
  wire :ff_bistordiag_ua_data_si, width: 26
  wire :mux_rhs_bistordiag_data_dout, width: 26
  wire :mux_rhs_bistordiag_data_in0, width: 26
  wire :mux_rhs_bistordiag_data_in1, width: 26
  wire :mux_rhs_bistordiag_data_sel1
  wire :ff_bistordiag_vd_data_q, width: 26
  wire :ff_bistordiag_vd_data_si, width: 26

  instance :mux_diag_out_c2, Mux2ds85, SIZE: 26
  port [:mux_diag_out_c2, :dout] => :mux_diag_out_c2_dout
  port :diag_rd_ua_out => [:mux_diag_out_c2, :in0]
  port :diag_rd_vd_out => [:mux_diag_out_c2, :in1]
  port :arbctl_acc_ua_c2 => [:mux_diag_out_c2, :sel0]
  port :mux_diag_out_c2_sel1 => [:mux_diag_out_c2, :sel1]

  instance :ff_diag_out_c3, DffS86, SIZE: 26
  port :diag_out_c2 => [:ff_diag_out_c3, :din]
  port :rclk => [:ff_diag_out_c3, :clk]
  port [:ff_diag_out_c3, :q] => :ff_diag_out_c3_q
  port :se => [:ff_diag_out_c3, :se]
  port :ff_diag_out_c3_si => [:ff_diag_out_c3, :si]

  instance :ff_diag_out_c4, DffS86, SIZE: 26
  port :diag_out_c3 => [:ff_diag_out_c4, :din]
  port :rclk => [:ff_diag_out_c4, :clk]
  port [:ff_diag_out_c4, :q] => :ff_diag_out_c4_q
  port :se => [:ff_diag_out_c4, :se]
  port :ff_diag_out_c4_si => [:ff_diag_out_c4, :si]

  instance :ff_diag_out_c5, DffS86, SIZE: 26
  port :diag_out_c4 => [:ff_diag_out_c5, :din]
  port :rclk => [:ff_diag_out_c5, :clk]
  port [:ff_diag_out_c5, :q] => :ff_diag_out_c5_q
  port :se => [:ff_diag_out_c5, :se]
  port :ff_diag_out_c5_si => [:ff_diag_out_c5, :si]

  instance :ff_diag_out_c6, DffS86, SIZE: 26
  port :diag_out_c5 => [:ff_diag_out_c6, :din]
  port :rclk => [:ff_diag_out_c6, :clk]
  port [:ff_diag_out_c6, :q] => :ff_diag_out_c6_q
  port :se => [:ff_diag_out_c6, :se]
  port :ff_diag_out_c6_si => [:ff_diag_out_c6, :si]

  instance :ff_diag_out_c7, DffS86, SIZE: 26
  port :diag_out_c6 => [:ff_diag_out_c7, :din]
  port :rclk => [:ff_diag_out_c7, :clk]
  port [:ff_diag_out_c7, :q] => :ff_diag_out_c7_q
  port :se => [:ff_diag_out_c7, :se]
  port :ff_diag_out_c7_si => [:ff_diag_out_c7, :si]

  instance :ff_diag_out_c8, DffS86, SIZE: 26
  port :diag_out_c7 => [:ff_diag_out_c8, :din]
  port :rclk => [:ff_diag_out_c8, :clk]
  port [:ff_diag_out_c8, :q] => :ff_diag_out_c8_q
  port :se => [:ff_diag_out_c8, :se]
  port :ff_diag_out_c8_si => [:ff_diag_out_c8, :si]

  instance :ff_parity_c3, DffS73, SIZE: 4
  port :ff_parity_c3_din => [:ff_parity_c3, :din]
  port :rclk => [:ff_parity_c3, :clk]
  port [:ff_parity_c3, :q] => :ff_parity_c3_q
  port :se => [:ff_parity_c3, :se]
  port :ff_parity_c3_si => [:ff_parity_c3, :si]

  instance :ff_parity_c4, DffS73, SIZE: 4
  port :parity_c3 => [:ff_parity_c4, :din]
  port :rclk => [:ff_parity_c4, :clk]
  port [:ff_parity_c4, :q] => :ff_parity_c4_q
  port :se => [:ff_parity_c4, :se]
  port :ff_parity_c4_si => [:ff_parity_c4, :si]

  instance :ff_parity_c5, DffS73, SIZE: 4
  port :parity_c4 => [:ff_parity_c5, :din]
  port :rclk => [:ff_parity_c5, :clk]
  port [:ff_parity_c5, :q] => :ff_parity_c5_q
  port :se => [:ff_parity_c5, :se]
  port :ff_parity_c5_si => [:ff_parity_c5, :si]

  instance :ff_parity_c6, DffS73, SIZE: 4
  port :parity_c5 => [:ff_parity_c6, :din]
  port :rclk => [:ff_parity_c6, :clk]
  port [:ff_parity_c6, :q] => :ff_parity_c6_q
  port :se => [:ff_parity_c6, :se]
  port :ff_parity_c6_si => [:ff_parity_c6, :si]

  instance :ff_vuad_syndrome_c7, DffS73, SIZE: 4
  port :parity_c6 => [:ff_vuad_syndrome_c7, :din]
  port :rclk => [:ff_vuad_syndrome_c7, :clk]
  port [:ff_vuad_syndrome_c7, :q] => :ff_vuad_syndrome_c7_q
  port :se => [:ff_vuad_syndrome_c7, :se]
  port :ff_vuad_syndrome_c7_si => [:ff_vuad_syndrome_c7, :si]

  instance :ff_vuad_syndrome_c8, DffS73, SIZE: 4
  port :vuad_syndrome_c7 => [:ff_vuad_syndrome_c8, :din]
  port :rclk => [:ff_vuad_syndrome_c8, :clk]
  port [:ff_vuad_syndrome_c8, :q] => :ff_vuad_syndrome_c8_q
  port :se => [:ff_vuad_syndrome_c8, :se]
  port :ff_vuad_syndrome_c8_si => [:ff_vuad_syndrome_c8, :si]

  instance :ff_vuad_syndrome_c9, DffS73, SIZE: 4
  port :vuad_syndrome_c8 => [:ff_vuad_syndrome_c9, :din]
  port :rclk => [:ff_vuad_syndrome_c9, :clk]
  port [:ff_vuad_syndrome_c9, :q] => :ff_vuad_syndrome_c9_q
  port :se => [:ff_vuad_syndrome_c9, :se]
  port :ff_vuad_syndrome_c9_si => [:ff_vuad_syndrome_c9, :si]

  instance :ff_arbdata_wr_data_c3, DffS86, SIZE: 26
  port :arbdata_wr_data_c2 => [:ff_arbdata_wr_data_c3, :din]
  port :rclk => [:ff_arbdata_wr_data_c3, :clk]
  port [:ff_arbdata_wr_data_c3, :q] => :ff_arbdata_wr_data_c3_q
  port :se => [:ff_arbdata_wr_data_c3, :se]
  port :ff_arbdata_wr_data_c3_si => [:ff_arbdata_wr_data_c3, :si]

  instance :mux_lhs_bistordiag_data, Mux2ds85, SIZE: 26
  port [:mux_lhs_bistordiag_data, :dout] => :mux_lhs_bistordiag_data_dout
  port :mux_lhs_bistordiag_data_in0 => [:mux_lhs_bistordiag_data, :in0]
  port :mux_lhs_bistordiag_data_in1 => [:mux_lhs_bistordiag_data, :in1]
  port :sel_diag1_data_wr_c3 => [:mux_lhs_bistordiag_data, :sel0]
  port :mux_lhs_bistordiag_data_sel1 => [:mux_lhs_bistordiag_data, :sel1]

  instance :ff_bistordiag_ua_data, DffS86, SIZE: 26
  port :bistordiag_ua_data_in => [:ff_bistordiag_ua_data, :din]
  port :rclk => [:ff_bistordiag_ua_data, :clk]
  port [:ff_bistordiag_ua_data, :q] => :ff_bistordiag_ua_data_q
  port :se => [:ff_bistordiag_ua_data, :se]
  port :ff_bistordiag_ua_data_si => [:ff_bistordiag_ua_data, :si]

  instance :mux_rhs_bistordiag_data, Mux2ds85, SIZE: 26
  port [:mux_rhs_bistordiag_data, :dout] => :mux_rhs_bistordiag_data_dout
  port :mux_rhs_bistordiag_data_in0 => [:mux_rhs_bistordiag_data, :in0]
  port :mux_rhs_bistordiag_data_in1 => [:mux_rhs_bistordiag_data, :in1]
  port :sel_diag0_data_wr_c3 => [:mux_rhs_bistordiag_data, :sel0]
  port :mux_rhs_bistordiag_data_sel1 => [:mux_rhs_bistordiag_data, :sel1]

  instance :ff_bistordiag_vd_data, DffS86, SIZE: 26
  port :bistordiag_vd_data_in => [:ff_bistordiag_vd_data, :din]
  port :rclk => [:ff_bistordiag_vd_data, :clk]
  port [:ff_bistordiag_vd_data, :q] => :ff_bistordiag_vd_data_q
  port :se => [:ff_bistordiag_vd_data, :se]
  port :ff_bistordiag_vd_data_si => [:ff_bistordiag_vd_data, :si]

  behavior do
    vuad_dp_diag_data_c7 <= diag_out_c8
    bist_data_c3 <= cat(bist_vuad_data_in[1..0], bist_vuad_data_in.replicate(3))
    diag_out_c2 <= mux_diag_out_c2_dout
    mux_diag_out_c2_sel1 <= (~arbctl_acc_ua_c2)
    diag_out_c3 <= ff_diag_out_c3_q
    ff_diag_out_c3_si <= lit(0, width: 26)
    diag_out_c4 <= ff_diag_out_c4_q
    ff_diag_out_c4_si <= lit(0, width: 26)
    diag_out_c5 <= ff_diag_out_c5_q
    ff_diag_out_c5_si <= lit(0, width: 26)
    diag_out_c6 <= ff_diag_out_c6_q
    ff_diag_out_c6_si <= lit(0, width: 26)
    diag_out_c7 <= ff_diag_out_c7_q
    ff_diag_out_c7_si <= lit(0, width: 26)
    diag_out_c8 <= ff_diag_out_c8_q
    ff_diag_out_c8_si <= lit(0, width: 26)
    ff_parity_c3_din <= cat(valid_rd_parity_c2, dirty_rd_parity_c2, used_rd_parity_c2, alloc_rd_parity_c2)
    parity_c3 <= ff_parity_c3_q
    ff_parity_c3_si <= lit(0, width: 4)
    parity_c4 <= ff_parity_c4_q
    ff_parity_c4_si <= lit(0, width: 4)
    parity_c5 <= ff_parity_c5_q
    ff_parity_c5_si <= lit(0, width: 4)
    parity_c6 <= ff_parity_c6_q
    ff_parity_c6_si <= lit(0, width: 4)
    vuad_syndrome_c7 <= ff_vuad_syndrome_c7_q
    ff_vuad_syndrome_c7_si <= lit(0, width: 4)
    vuad_syndrome_c8 <= ff_vuad_syndrome_c8_q
    ff_vuad_syndrome_c8_si <= lit(0, width: 4)
    vuad_syndrome_c9 <= ff_vuad_syndrome_c9_q
    ff_vuad_syndrome_c9_si <= lit(0, width: 4)
    arbdata_wr_data_c3 <= ff_arbdata_wr_data_c3_q
    ff_arbdata_wr_data_c3_si <= lit(0, width: 26)
    bistordiag_ua_data_in <= mux_lhs_bistordiag_data_dout
    mux_lhs_bistordiag_data_in0 <= cat(
      arbdata_wr_data_c3[25], arbdata_wr_data_c3[23..12], arbdata_wr_data_c3[24],
      arbdata_wr_data_c3[11..0]
    )
    mux_lhs_bistordiag_data_in1 <= cat(bist_data_c3[25], bist_data_c3[23..12], bist_data_c3[24], bist_data_c3[11..0])
    mux_lhs_bistordiag_data_sel1 <= (~sel_diag1_data_wr_c3)
    bistordiag_ua_data <= ff_bistordiag_ua_data_q
    ff_bistordiag_ua_data_si <= lit(0, width: 26)
    bistordiag_vd_data_in <= mux_rhs_bistordiag_data_dout
    mux_rhs_bistordiag_data_in0 <= cat(
      arbdata_wr_data_c3[25], arbdata_wr_data_c3[23..12], arbdata_wr_data_c3[24],
      arbdata_wr_data_c3[11..0]
    )
    mux_rhs_bistordiag_data_in1 <= cat(bist_data_c3[25], bist_data_c3[23..12], bist_data_c3[24], bist_data_c3[11..0])
    mux_rhs_bistordiag_data_sel1 <= (~sel_diag0_data_wr_c3)
    bistordiag_vd_data <= ff_bistordiag_vd_data_q
    ff_bistordiag_vd_data_si <= lit(0, width: 26)
    so <= lit(0, width: 1)
  end
end
