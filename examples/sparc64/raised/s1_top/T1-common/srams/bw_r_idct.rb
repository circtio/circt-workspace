# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_idct.v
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

# T1-common/srams/bw_r_idct.v:52 (fixed configuration)
class BwRIdct < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "bw_r_idct"
  end

  output :rdtag_w0_y, width: 33
  output :rdtag_w1_y, width: 33
  output :rdtag_w2_y, width: 33
  output :rdtag_w3_y, width: 33
  output :so
  input :rclk
  input :se
  input :si
  input :reset_l
  input :sehold
  input :rst_tri_en
  input :index0_x, width: 7
  input :index1_x, width: 7
  input :index_sel_x
  input :dec_wrway_x, width: 4
  input :rdreq_x
  input :wrreq_x
  input :wrtag_w0_y, width: 33
  input :wrtag_w1_y, width: 33
  input :wrtag_w2_y, width: 33
  input :wrtag_w3_y, width: 33
  input :adj, width: 4

  wire :clk
  wire :index_y, width: 7
  wire :rdreq_y
  wire :wrreq_y
  wire :dec_wrway_y, width: 4
  wire :index_x, width: 7
  wire :we, width: 4
  wire :rdtag_sa_y, width: 132
  wire :ictag_ary_00_we
  wire :ictag_ary_00_way, width: 2
  wire :ictag_ary_01_we
  wire :ictag_ary_01_way, width: 2
  wire :ictag_ary_10_we
  wire :ictag_ary_10_way, width: 2
  wire :ictag_ary_11_we
  wire :ictag_ary_11_way, width: 2

  instance :ictag_ary_00, BwRIdctArray
  port :ictag_ary_00_we => [:ictag_ary_00, :we]
  port :clk => [:ictag_ary_00, :clk]
  port [:ictag_ary_00, :rd_data] => :rdtag_w0_y
  port :wrtag_w0_y => [:ictag_ary_00, :wr_data]
  port :index_y => [:ictag_ary_00, :addr]
  port :dec_wrway_y => [:ictag_ary_00, :dec_wrway_y]
  port :ictag_ary_00_way => [:ictag_ary_00, :way]

  instance :ictag_ary_01, BwRIdctArray
  port :ictag_ary_01_we => [:ictag_ary_01, :we]
  port :clk => [:ictag_ary_01, :clk]
  port [:ictag_ary_01, :rd_data] => :rdtag_w1_y
  port :wrtag_w1_y => [:ictag_ary_01, :wr_data]
  port :index_y => [:ictag_ary_01, :addr]
  port :dec_wrway_y => [:ictag_ary_01, :dec_wrway_y]
  port :ictag_ary_01_way => [:ictag_ary_01, :way]

  instance :ictag_ary_10, BwRIdctArray
  port :ictag_ary_10_we => [:ictag_ary_10, :we]
  port :clk => [:ictag_ary_10, :clk]
  port [:ictag_ary_10, :rd_data] => :rdtag_w2_y
  port :wrtag_w2_y => [:ictag_ary_10, :wr_data]
  port :index_y => [:ictag_ary_10, :addr]
  port :dec_wrway_y => [:ictag_ary_10, :dec_wrway_y]
  port :ictag_ary_10_way => [:ictag_ary_10, :way]

  instance :ictag_ary_11, BwRIdctArray
  port :ictag_ary_11_we => [:ictag_ary_11, :we]
  port :clk => [:ictag_ary_11, :clk]
  port [:ictag_ary_11, :rd_data] => :rdtag_w3_y
  port :wrtag_w3_y => [:ictag_ary_11, :wr_data]
  port :index_y => [:ictag_ary_11, :addr]
  port :dec_wrway_y => [:ictag_ary_11, :dec_wrway_y]
  port :ictag_ary_11_way => [:ictag_ary_11, :way]

  sequential clock: :clk do
    rdreq_y <= mux((~sehold), rdreq_x, rdreq_y)
    wrreq_y <= mux((~sehold), wrreq_x, wrreq_y)
    index_y <= mux((~sehold), index_x, index_y)
    dec_wrway_y <= mux((~sehold), dec_wrway_x, dec_wrway_y)
  end

  behavior do
    clk <= rclk
    index_x <= mux(index_sel_x, index1_x, index0_x)
    we <= (((wrreq_y & reset_l) & (~rst_tri_en)).replicate(4) & dec_wrway_y)
    ictag_ary_00_we <= we[0]
    ictag_ary_00_way <= lit(0, width: 2)
    ictag_ary_01_we <= we[1]
    ictag_ary_01_way <= lit(1, width: 2)
    ictag_ary_10_we <= we[2]
    ictag_ary_10_way <= lit(2, width: 2)
    ictag_ary_11_we <= we[3]
    ictag_ary_11_way <= lit(3, width: 2)
    so <= lit(0, width: 1)
  end
end
