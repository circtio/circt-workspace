# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_dir_out.v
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

# design/sys/iop/sctag/rtl/sctag_dir_out.v:21 (fixed configuration)
class SctagDirOut < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_dir_out"
  end

  output :parity_vld_out, width: 3
  output :so
  output :parity_vld
  input :rddata_out_c6_top, width: 32
  input :rddata_out_c6_bottom, width: 32
  input :rd_data_sel_c6_top
  input :rd_data_sel_c6_bottom
  input :parity_vld_in, width: 3
  input :rclk
  input :si
  input :se

  wire :rddata_out_c6, width: 32
  wire :row1_parity
  wire :row2_parity
  wire :parity_vld_prev
  wire :mux_rddata_out_c6_dout, width: 32
  wire :mux_rddata_out_c6_sel1
  wire :par_row1_parity_d, width: 16
  wire :par_row2_parity_d, width: 16
  wire :ff_parity_vld_si

  instance :mux_rddata_out_c6, Mux2ds75, SIZE: 32
  port [:mux_rddata_out_c6, :dout] => :mux_rddata_out_c6_dout
  port :rddata_out_c6_top => [:mux_rddata_out_c6, :in0]
  port :rddata_out_c6_bottom => [:mux_rddata_out_c6, :in1]
  port :rd_data_sel_c6_top => [:mux_rddata_out_c6, :sel0]
  port :mux_rddata_out_c6_sel1 => [:mux_rddata_out_c6, :sel1]

  instance :par_row1_parity, Zzpar16
  port [:par_row1_parity, :z] => :row1_parity
  port :par_row1_parity_d => [:par_row1_parity, :d]

  instance :par_row2_parity, Zzpar16
  port [:par_row2_parity, :z] => :row2_parity
  port :par_row2_parity_d => [:par_row2_parity, :d]

  instance :ff_parity_vld, DffS0, SIZE: 1
  port :parity_vld_prev => [:ff_parity_vld, :din]
  port :rclk => [:ff_parity_vld, :clk]
  port [:ff_parity_vld, :q] => :parity_vld
  port :se => [:ff_parity_vld, :se]
  port :ff_parity_vld_si => [:ff_parity_vld, :si]

  behavior do
    parity_vld_prev <= (((row1_parity ^ row2_parity) & rddata_out_c6[0]) & (rd_data_sel_c6_top | rd_data_sel_c6_bottom))
    parity_vld_out <= parity_vld_in
    rddata_out_c6 <= mux_rddata_out_c6_dout
    mux_rddata_out_c6_sel1 <= (~rd_data_sel_c6_top)
    par_row1_parity_d <= cat(
      lit(0, width: 1), rddata_out_c6[30], rddata_out_c6[28], rddata_out_c6[26], rddata_out_c6[24],
      rddata_out_c6[22], rddata_out_c6[20], rddata_out_c6[18], rddata_out_c6[16], rddata_out_c6[14],
      rddata_out_c6[12], rddata_out_c6[10], rddata_out_c6[8], rddata_out_c6[6], rddata_out_c6[4],
      rddata_out_c6[2]
    )
    par_row2_parity_d <= cat(
      rddata_out_c6[31], rddata_out_c6[29], rddata_out_c6[27], rddata_out_c6[25], rddata_out_c6[23],
      rddata_out_c6[21], rddata_out_c6[19], rddata_out_c6[17], rddata_out_c6[15], rddata_out_c6[13],
      rddata_out_c6[11], rddata_out_c6[9], rddata_out_c6[7], rddata_out_c6[5], rddata_out_c6[3],
      rddata_out_c6[1]
    )
    ff_parity_vld_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end
