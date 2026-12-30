# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_dir_in.v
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

# design/sys/iop/sctag/rtl/sctag_dir_in.v:21 (fixed configuration)
class SctagDirIn < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_dir_in"
  end

  output :lkup_wr_data_c5, width: 33
  output :rddata_out_c6, width: 32
  output :so
  input :lkup_wr_data_c4, width: 33
  input :rd_data1_out_c5, width: 32
  input :rd_data2_out_c5, width: 32
  input :rd_enable1_c5
  input :rclk
  input :si
  input :se
  input :sehold

  wire :rddata_out_c5, width: 32
  wire :clk_en
  wire :clk_buf_tmb_l
  wire :ff_lkup_wr_data_c5_q, width: 33
  wire :ff_lkup_wr_data_c5_si, width: 33
  wire :mux_rddata_out_c5_dout, width: 32
  wire :mux_rddata_out_c5_sel1
  wire :ff_rddata_out_c6_q, width: 32
  wire :ff_rddata_out_c6_si, width: 32

  instance :clk_buf, ClkenBuf
  port [:clk_buf, :clk] => :clk_en
  port :rclk => [:clk_buf, :rclk]
  port :sehold => [:clk_buf, :enb_l]
  port :clk_buf_tmb_l => [:clk_buf, :tmb_l]

  instance :ff_lkup_wr_data_c5, DffS167, SIZE: 33
  port :lkup_wr_data_c4 => [:ff_lkup_wr_data_c5, :din]
  port :clk_en => [:ff_lkup_wr_data_c5, :clk]
  port [:ff_lkup_wr_data_c5, :q] => :ff_lkup_wr_data_c5_q
  port :se => [:ff_lkup_wr_data_c5, :se]
  port :ff_lkup_wr_data_c5_si => [:ff_lkup_wr_data_c5, :si]

  instance :mux_rddata_out_c5, Mux2ds75, SIZE: 32
  port [:mux_rddata_out_c5, :dout] => :mux_rddata_out_c5_dout
  port :rd_data1_out_c5 => [:mux_rddata_out_c5, :in0]
  port :rd_data2_out_c5 => [:mux_rddata_out_c5, :in1]
  port :rd_enable1_c5 => [:mux_rddata_out_c5, :sel0]
  port :mux_rddata_out_c5_sel1 => [:mux_rddata_out_c5, :sel1]

  instance :ff_rddata_out_c6, DffS3, SIZE: 32
  port :rddata_out_c5 => [:ff_rddata_out_c6, :din]
  port :rclk => [:ff_rddata_out_c6, :clk]
  port [:ff_rddata_out_c6, :q] => :ff_rddata_out_c6_q
  port :se => [:ff_rddata_out_c6, :se]
  port :ff_rddata_out_c6_si => [:ff_rddata_out_c6, :si]

  behavior do
    clk_buf_tmb_l <= (~se)
    lkup_wr_data_c5 <= ff_lkup_wr_data_c5_q
    ff_lkup_wr_data_c5_si <= lit(0, width: 33)
    rddata_out_c5 <= mux_rddata_out_c5_dout
    mux_rddata_out_c5_sel1 <= (~rd_enable1_c5)
    rddata_out_c6 <= ff_rddata_out_c6_q
    ff_rddata_out_c6_si <= lit(0, width: 32)
    so <= lit(0, width: 1)
  end
end
