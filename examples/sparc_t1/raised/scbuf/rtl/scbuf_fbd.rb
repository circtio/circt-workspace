# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: scbuf_fbd.v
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

# design/sys/iop/scbuf/rtl/scbuf_fbd.v:24 (fixed configuration)
class ScbufFbd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "scbuf_fbd"
  end

  output :so
  output :sctag_scbuf_fbrd_en_c3_v1
  output :sctag_scbuf_fbrd_en_c3_v2
  output :sctag_scbuf_fbrd_en_c3_v3
  output :sctag_scbuf_fbrd_en_c3_v4
  output :sctag_scbuf_fbrd_wl_c3_v1, width: 3
  output :sctag_scbuf_fbrd_wl_c3_v2, width: 3
  output :sctag_scbuf_fbrd_wl_c3_v3, width: 3
  output :sctag_scbuf_fbrd_wl_c3_v4, width: 3
  output :sctag_scbuf_fbwr_wen_r3, width: 16
  output :sctag_scbuf_fbwr_wren_r3_v4
  output :sctag_scbuf_fbwr_wren_r3_v3
  output :sctag_scbuf_fbwr_wren_r3_v2
  output :sctag_scbuf_fbwr_wren_r3_v1
  output :sctag_scbuf_fbwr_wl_r3_v1, width: 3
  output :sctag_scbuf_fbwr_wl_r3_v2, width: 3
  output :sctag_scbuf_fbwr_wl_r3_v3, width: 3
  output :sctag_scbuf_fbwr_wl_r3_v4, width: 3
  output :fb_array_din, width: 624
  input :rclk
  input :se
  input :si
  input :sctag_scbuf_fbrd_en_c3
  input :sctag_scbuf_fbrd_wl_c3, width: 3
  input :sctag_scbuf_fbwr_wen_r2, width: 16
  input :sctag_scbuf_fbwr_wl_r2, width: 3
  input :sctag_scbuf_fbd_stdatasel_c3
  input :sctag_scbuf_stdecc_c3, width: 78
  input :dram_scbuf_data_r2, width: 128
  input :dram_scbuf_ecc_r2, width: 28

  wire :sctag_scdata_stdecc_c4, width: 78
  wire :btu_scbuf_decc_r2, width: 156
  wire :btu_scbuf_decc_r3, width: 156
  wire :ram_decc, width: 624
  wire :sctag_decc, width: 624
  wire :sctag_scbuf_fbwr_wl_r3, width: 3
  wire :sctag_scbuf_fbd_stdatasel_c4
  wire :ff_fbwr_wen_r3_q, width: 16
  wire :ff_fbwr_wen_r3_se
  wire :ff_fbwr_wen_r3_si, width: 16
  wire :ff_fbwr_wl_r3_q, width: 3
  wire :ff_fbwr_wl_r3_se
  wire :ff_fbwr_wl_r3_si, width: 3
  wire :ff_sctag_scdata_stdecc_c4_q, width: 78
  wire :ff_sctag_scdata_stdecc_c4_se
  wire :ff_sctag_scdata_stdecc_c4_si, width: 78
  wire :ff_btu_scbuf_decc_r3_q, width: 156
  wire :ff_btu_scbuf_decc_r3_se
  wire :ff_btu_scbuf_decc_r3_si, width: 156
  wire :ff_fbd_stdatasel_c4_se
  wire :ff_fbd_stdatasel_c4_si
  wire :mux_fb_array_din_dout, width: 624
  wire :mux_fb_array_din_sel0

  instance :ff_fbwr_wen_r3, DffS66, SIZE: 16
  port :sctag_scbuf_fbwr_wen_r2 => [:ff_fbwr_wen_r3, :din]
  port :rclk => [:ff_fbwr_wen_r3, :clk]
  port [:ff_fbwr_wen_r3, :q] => :ff_fbwr_wen_r3_q
  port :ff_fbwr_wen_r3_se => [:ff_fbwr_wen_r3, :se]
  port :ff_fbwr_wen_r3_si => [:ff_fbwr_wen_r3, :si]

  instance :ff_fbwr_wl_r3, DffS67, SIZE: 3
  port :sctag_scbuf_fbwr_wl_r2 => [:ff_fbwr_wl_r3, :din]
  port :rclk => [:ff_fbwr_wl_r3, :clk]
  port [:ff_fbwr_wl_r3, :q] => :ff_fbwr_wl_r3_q
  port :ff_fbwr_wl_r3_se => [:ff_fbwr_wl_r3, :se]
  port :ff_fbwr_wl_r3_si => [:ff_fbwr_wl_r3, :si]

  instance :ff_sctag_scdata_stdecc_c4, DffS68, SIZE: 78
  port :sctag_scbuf_stdecc_c3 => [:ff_sctag_scdata_stdecc_c4, :din]
  port :rclk => [:ff_sctag_scdata_stdecc_c4, :clk]
  port [:ff_sctag_scdata_stdecc_c4, :q] => :ff_sctag_scdata_stdecc_c4_q
  port :ff_sctag_scdata_stdecc_c4_se => [:ff_sctag_scdata_stdecc_c4, :se]
  port :ff_sctag_scdata_stdecc_c4_si => [:ff_sctag_scdata_stdecc_c4, :si]

  instance :ff_btu_scbuf_decc_r3, DffS69, SIZE: 156
  port :btu_scbuf_decc_r2 => [:ff_btu_scbuf_decc_r3, :din]
  port :rclk => [:ff_btu_scbuf_decc_r3, :clk]
  port [:ff_btu_scbuf_decc_r3, :q] => :ff_btu_scbuf_decc_r3_q
  port :ff_btu_scbuf_decc_r3_se => [:ff_btu_scbuf_decc_r3, :se]
  port :ff_btu_scbuf_decc_r3_si => [:ff_btu_scbuf_decc_r3, :si]

  instance :ff_fbd_stdatasel_c4, DffS0, SIZE: 1
  port :sctag_scbuf_fbd_stdatasel_c3 => [:ff_fbd_stdatasel_c4, :din]
  port :rclk => [:ff_fbd_stdatasel_c4, :clk]
  port [:ff_fbd_stdatasel_c4, :q] => :sctag_scbuf_fbd_stdatasel_c4
  port :ff_fbd_stdatasel_c4_se => [:ff_fbd_stdatasel_c4, :se]
  port :ff_fbd_stdatasel_c4_si => [:ff_fbd_stdatasel_c4, :si]

  instance :mux_fb_array_din, Mux2ds70, SIZE: 624
  port [:mux_fb_array_din, :dout] => :mux_fb_array_din_dout
  port :ram_decc => [:mux_fb_array_din, :in0]
  port :sctag_decc => [:mux_fb_array_din, :in1]
  port :mux_fb_array_din_sel0 => [:mux_fb_array_din, :sel0]
  port :sctag_scbuf_fbd_stdatasel_c4 => [:mux_fb_array_din, :sel1]

  behavior do
    sctag_scbuf_fbrd_en_c3_v1 <= sctag_scbuf_fbrd_en_c3
    sctag_scbuf_fbrd_en_c3_v2 <= sctag_scbuf_fbrd_en_c3
    sctag_scbuf_fbrd_en_c3_v3 <= sctag_scbuf_fbrd_en_c3
    sctag_scbuf_fbrd_en_c3_v4 <= sctag_scbuf_fbrd_en_c3
    sctag_scbuf_fbrd_wl_c3_v1 <= sctag_scbuf_fbrd_wl_c3
    sctag_scbuf_fbrd_wl_c3_v2 <= sctag_scbuf_fbrd_wl_c3
    sctag_scbuf_fbrd_wl_c3_v3 <= sctag_scbuf_fbrd_wl_c3
    sctag_scbuf_fbrd_wl_c3_v4 <= sctag_scbuf_fbrd_wl_c3
    sctag_scbuf_fbwr_wren_r3_v4 <= (((sctag_scbuf_fbwr_wen_r3[6] | sctag_scbuf_fbwr_wen_r3[4]) | sctag_scbuf_fbwr_wen_r3[2]) | sctag_scbuf_fbwr_wen_r3[0])
    sctag_scbuf_fbwr_wren_r3_v3 <= (((sctag_scbuf_fbwr_wen_r3[7] | sctag_scbuf_fbwr_wen_r3[5]) | sctag_scbuf_fbwr_wen_r3[3]) | sctag_scbuf_fbwr_wen_r3[1])
    sctag_scbuf_fbwr_wren_r3_v2 <= (((sctag_scbuf_fbwr_wen_r3[14] | sctag_scbuf_fbwr_wen_r3[12]) | sctag_scbuf_fbwr_wen_r3[10]) | sctag_scbuf_fbwr_wen_r3[8])
    sctag_scbuf_fbwr_wren_r3_v1 <= (((sctag_scbuf_fbwr_wen_r3[15] | sctag_scbuf_fbwr_wen_r3[13]) | sctag_scbuf_fbwr_wen_r3[11]) | sctag_scbuf_fbwr_wen_r3[9])
    sctag_scbuf_fbwr_wl_r3_v1 <= sctag_scbuf_fbwr_wl_r3
    sctag_scbuf_fbwr_wl_r3_v2 <= sctag_scbuf_fbwr_wl_r3
    sctag_scbuf_fbwr_wl_r3_v3 <= sctag_scbuf_fbwr_wl_r3
    sctag_scbuf_fbwr_wl_r3_v4 <= sctag_scbuf_fbwr_wl_r3
    sctag_decc <= sctag_scdata_stdecc_c4.replicate(8)
    btu_scbuf_decc_r2 <= cat(
      dram_scbuf_data_r2[127..96], dram_scbuf_ecc_r2[27..21], dram_scbuf_data_r2[95..64],
      dram_scbuf_ecc_r2[20..14], dram_scbuf_data_r2[63..32], dram_scbuf_ecc_r2[13..7],
      dram_scbuf_data_r2[31..0], dram_scbuf_ecc_r2[6..0]
    )
    ram_decc <= btu_scbuf_decc_r3.replicate(4)
    sctag_scbuf_fbwr_wen_r3 <= ff_fbwr_wen_r3_q
    ff_fbwr_wen_r3_se <= lit(0, width: 1)
    ff_fbwr_wen_r3_si <= lit(0, width: 16)
    sctag_scbuf_fbwr_wl_r3 <= ff_fbwr_wl_r3_q
    ff_fbwr_wl_r3_se <= lit(0, width: 1)
    ff_fbwr_wl_r3_si <= lit(0, width: 3)
    sctag_scdata_stdecc_c4 <= ff_sctag_scdata_stdecc_c4_q
    ff_sctag_scdata_stdecc_c4_se <= lit(0, width: 1)
    ff_sctag_scdata_stdecc_c4_si <= lit(0, width: 78)
    btu_scbuf_decc_r3 <= ff_btu_scbuf_decc_r3_q
    ff_btu_scbuf_decc_r3_se <= lit(0, width: 1)
    ff_btu_scbuf_decc_r3_si <= lit(0, width: 156)
    ff_fbd_stdatasel_c4_se <= lit(0, width: 1)
    ff_fbd_stdatasel_c4_si <= lit(0, width: 1)
    fb_array_din <= mux_fb_array_din_dout
    mux_fb_array_din_sel0 <= (~sctag_scbuf_fbd_stdatasel_c4)
    so <= lit(0, width: 1)
  end
end
