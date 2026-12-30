# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_dir_ctl.v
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

# design/sys/iop/sctag/rtl/sctag_dir_ctl.v:21 (fixed configuration)
class SctagDirCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_dir_ctl"
  end

  output :so
  output :rd_data_en_c4, width: 4
  output :wr_data_en_c4, width: 4
  output :cam_en_c4, width: 4
  output :rw_entry_c4, width: 6
  output :inval_mask_c4, width: 8
  output :warm_rst_c4
  output :rd_data_sel0_c5
  output :rd_data_sel1_c5
  output :rd_data_sel_right_c6
  output :rd_data_sel_left_c6
  input :lkup_en_c4_buf, width: 4
  input :inval_mask_c4_buf, width: 8
  input :rw_dec_c4_buf, width: 4
  input :rd_en_c4_buf
  input :wr_en_c4_buf
  input :rw_entry_c4_buf, width: 6
  input :dir_clear_c4_buf
  input :rclk
  input :si
  input :se
  input :sehold

  wire :rd_data_sel_left_c5
  wire :rd_data_sel_right_c5
  wire :rd_data_en_c5, width: 4
  wire :ff_rd_data_en_c5_en_din, width: 2
  wire :ff_rd_data_en_c5_en_en
  wire :ff_rd_data_en_c5_en_q, width: 2
  wire :ff_rd_data_en_c5_en_si, width: 2
  wire :ff_rd_data_en_c5_din, width: 2
  wire :ff_rd_data_en_c5_q, width: 2
  wire :ff_rd_data_en_c5_si, width: 2
  wire :ff_rd_data_sel_left_c6_si
  wire :ff_rd_data_sel_right_c6_si

  instance :ff_rd_data_en_c5_en, DffeS166, SIZE: 2
  port :ff_rd_data_en_c5_en_din => [:ff_rd_data_en_c5_en, :din]
  port :ff_rd_data_en_c5_en_en => [:ff_rd_data_en_c5_en, :en]
  port :rclk => [:ff_rd_data_en_c5_en, :clk]
  port [:ff_rd_data_en_c5_en, :q] => :ff_rd_data_en_c5_en_q
  port :se => [:ff_rd_data_en_c5_en, :se]
  port :ff_rd_data_en_c5_en_si => [:ff_rd_data_en_c5_en, :si]

  instance :ff_rd_data_en_c5, DffS76, SIZE: 2
  port :ff_rd_data_en_c5_din => [:ff_rd_data_en_c5, :din]
  port :rclk => [:ff_rd_data_en_c5, :clk]
  port [:ff_rd_data_en_c5, :q] => :ff_rd_data_en_c5_q
  port :se => [:ff_rd_data_en_c5, :se]
  port :ff_rd_data_en_c5_si => [:ff_rd_data_en_c5, :si]

  instance :ff_rd_data_sel_left_c6, DffS0, SIZE: 1
  port :rd_data_sel_left_c5 => [:ff_rd_data_sel_left_c6, :din]
  port :rclk => [:ff_rd_data_sel_left_c6, :clk]
  port [:ff_rd_data_sel_left_c6, :q] => :rd_data_sel_left_c6
  port :se => [:ff_rd_data_sel_left_c6, :se]
  port :ff_rd_data_sel_left_c6_si => [:ff_rd_data_sel_left_c6, :si]

  instance :ff_rd_data_sel_right_c6, DffS0, SIZE: 1
  port :rd_data_sel_right_c5 => [:ff_rd_data_sel_right_c6, :din]
  port :rclk => [:ff_rd_data_sel_right_c6, :clk]
  port [:ff_rd_data_sel_right_c6, :q] => :rd_data_sel_right_c6
  port :se => [:ff_rd_data_sel_right_c6, :se]
  port :ff_rd_data_sel_right_c6_si => [:ff_rd_data_sel_right_c6, :si]

  behavior do
    warm_rst_c4 <= dir_clear_c4_buf
    rd_data_en_c4 <= (rd_en_c4_buf.replicate(4) & rw_dec_c4_buf)
    wr_data_en_c4 <= ((wr_en_c4_buf & (~warm_rst_c4)).replicate(4) & rw_dec_c4_buf)
    rd_data_sel0_c5 <= ff_rd_data_en_c5_en_q[0]
    rd_data_sel1_c5 <= ff_rd_data_en_c5_en_q[1]
    rd_data_sel_left_c5 <= (ff_rd_data_en_c5_en_q[0] | ff_rd_data_en_c5_q[0])
    rd_data_sel_right_c5 <= (ff_rd_data_en_c5_en_q[1] | ff_rd_data_en_c5_q[1])
    cam_en_c4 <= lkup_en_c4_buf
    inval_mask_c4 <= inval_mask_c4_buf
    rw_entry_c4 <= rw_entry_c4_buf
    ff_rd_data_en_c5_en_din <= rd_data_en_c4[1..0]
    ff_rd_data_en_c5_en_en <= (~sehold)
    ff_rd_data_en_c5_en_si <= lit(0, width: 2)
    ff_rd_data_en_c5_din <= rd_data_en_c4[3..2]
    ff_rd_data_en_c5_si <= lit(0, width: 2)
    ff_rd_data_sel_left_c6_si <= lit(0, width: 1)
    ff_rd_data_sel_right_c6_si <= lit(0, width: 1)
    rd_data_en_c5 <= cat(ff_rd_data_en_c5_q, ff_rd_data_en_c5_en_q)
    so <= lit(0, width: 1)
  end
end
