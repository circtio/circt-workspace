# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_rq_tag.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_rq_tag.v:40 (fixed configuration)
class JbiMinRqTag < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_rq_tag"
  end

  output :c_tag_byps_out
  input :clk
  input :rst_l
  input :cpu_clk
  input :cpu_rst_l
  input :cpu_rx_en
  input :wrtrk_oldest_wri_tag, width: 8
  input :raddr, width: 4
  input :tag_byps_in
  input :tag_in, width: 8
  input :csn_wr
  input :waddr, width: 4

  wire :tag0_byps_ff
  wire :tag1_byps_ff
  wire :tag2_byps_ff
  wire :tag3_byps_ff
  wire :tag4_byps_ff
  wire :tag5_byps_ff
  wire :tag6_byps_ff
  wire :tag7_byps_ff
  wire :tag8_byps_ff
  wire :tag9_byps_ff
  wire :tag10_byps_ff
  wire :tag11_byps_ff
  wire :tag12_byps_ff
  wire :tag13_byps_ff
  wire :tag14_byps_ff
  wire :tag15_byps_ff
  wire :tag0_cs_wr
  wire :tag1_cs_wr
  wire :tag2_cs_wr
  wire :tag3_cs_wr
  wire :tag4_cs_wr
  wire :tag5_cs_wr
  wire :tag6_cs_wr
  wire :tag7_cs_wr
  wire :tag8_cs_wr
  wire :tag9_cs_wr
  wire :tag10_cs_wr
  wire :tag11_cs_wr
  wire :tag12_cs_wr
  wire :tag13_cs_wr
  wire :tag14_cs_wr
  wire :tag15_cs_wr
  wire :tag_byps_in_ff
  wire :tag_in_ff, width: 8
  wire :csn_wr_ff
  wire :waddr_ff, width: 4
  wire :c_tag_byps_in
  wire :c_tag_in, width: 8
  wire :c_csn_wr
  wire :c_waddr, width: 4

  instance :u_rq_tag0, JbiMinRqTagSlice
  port [:u_rq_tag0, :tag_byps_ff] => :tag0_byps_ff
  port :cpu_clk => [:u_rq_tag0, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag0, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag0, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag0, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag0, :c_tag_in]
  port :tag0_cs_wr => [:u_rq_tag0, :tag_cs_wr]

  instance :u_rq_tag1, JbiMinRqTagSlice
  port [:u_rq_tag1, :tag_byps_ff] => :tag1_byps_ff
  port :cpu_clk => [:u_rq_tag1, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag1, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag1, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag1, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag1, :c_tag_in]
  port :tag1_cs_wr => [:u_rq_tag1, :tag_cs_wr]

  instance :u_rq_tag2, JbiMinRqTagSlice
  port [:u_rq_tag2, :tag_byps_ff] => :tag2_byps_ff
  port :cpu_clk => [:u_rq_tag2, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag2, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag2, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag2, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag2, :c_tag_in]
  port :tag2_cs_wr => [:u_rq_tag2, :tag_cs_wr]

  instance :u_rq_tag3, JbiMinRqTagSlice
  port [:u_rq_tag3, :tag_byps_ff] => :tag3_byps_ff
  port :cpu_clk => [:u_rq_tag3, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag3, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag3, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag3, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag3, :c_tag_in]
  port :tag3_cs_wr => [:u_rq_tag3, :tag_cs_wr]

  instance :u_rq_tag4, JbiMinRqTagSlice
  port [:u_rq_tag4, :tag_byps_ff] => :tag4_byps_ff
  port :cpu_clk => [:u_rq_tag4, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag4, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag4, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag4, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag4, :c_tag_in]
  port :tag4_cs_wr => [:u_rq_tag4, :tag_cs_wr]

  instance :u_rq_tag5, JbiMinRqTagSlice
  port [:u_rq_tag5, :tag_byps_ff] => :tag5_byps_ff
  port :cpu_clk => [:u_rq_tag5, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag5, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag5, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag5, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag5, :c_tag_in]
  port :tag5_cs_wr => [:u_rq_tag5, :tag_cs_wr]

  instance :u_rq_tag6, JbiMinRqTagSlice
  port [:u_rq_tag6, :tag_byps_ff] => :tag6_byps_ff
  port :cpu_clk => [:u_rq_tag6, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag6, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag6, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag6, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag6, :c_tag_in]
  port :tag6_cs_wr => [:u_rq_tag6, :tag_cs_wr]

  instance :u_rq_tag7, JbiMinRqTagSlice
  port [:u_rq_tag7, :tag_byps_ff] => :tag7_byps_ff
  port :cpu_clk => [:u_rq_tag7, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag7, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag7, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag7, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag7, :c_tag_in]
  port :tag7_cs_wr => [:u_rq_tag7, :tag_cs_wr]

  instance :u_rq_tag8, JbiMinRqTagSlice
  port [:u_rq_tag8, :tag_byps_ff] => :tag8_byps_ff
  port :cpu_clk => [:u_rq_tag8, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag8, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag8, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag8, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag8, :c_tag_in]
  port :tag8_cs_wr => [:u_rq_tag8, :tag_cs_wr]

  instance :u_rq_tag9, JbiMinRqTagSlice
  port [:u_rq_tag9, :tag_byps_ff] => :tag9_byps_ff
  port :cpu_clk => [:u_rq_tag9, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag9, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag9, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag9, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag9, :c_tag_in]
  port :tag9_cs_wr => [:u_rq_tag9, :tag_cs_wr]

  instance :u_rq_tag10, JbiMinRqTagSlice
  port [:u_rq_tag10, :tag_byps_ff] => :tag10_byps_ff
  port :cpu_clk => [:u_rq_tag10, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag10, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag10, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag10, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag10, :c_tag_in]
  port :tag10_cs_wr => [:u_rq_tag10, :tag_cs_wr]

  instance :u_rq_tag11, JbiMinRqTagSlice
  port [:u_rq_tag11, :tag_byps_ff] => :tag11_byps_ff
  port :cpu_clk => [:u_rq_tag11, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag11, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag11, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag11, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag11, :c_tag_in]
  port :tag11_cs_wr => [:u_rq_tag11, :tag_cs_wr]

  instance :u_rq_tag12, JbiMinRqTagSlice
  port [:u_rq_tag12, :tag_byps_ff] => :tag12_byps_ff
  port :cpu_clk => [:u_rq_tag12, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag12, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag12, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag12, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag12, :c_tag_in]
  port :tag12_cs_wr => [:u_rq_tag12, :tag_cs_wr]

  instance :u_rq_tag13, JbiMinRqTagSlice
  port [:u_rq_tag13, :tag_byps_ff] => :tag13_byps_ff
  port :cpu_clk => [:u_rq_tag13, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag13, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag13, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag13, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag13, :c_tag_in]
  port :tag13_cs_wr => [:u_rq_tag13, :tag_cs_wr]

  instance :u_rq_tag14, JbiMinRqTagSlice
  port [:u_rq_tag14, :tag_byps_ff] => :tag14_byps_ff
  port :cpu_clk => [:u_rq_tag14, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag14, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag14, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag14, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag14, :c_tag_in]
  port :tag14_cs_wr => [:u_rq_tag14, :tag_cs_wr]

  instance :u_rq_tag15, JbiMinRqTagSlice
  port [:u_rq_tag15, :tag_byps_ff] => :tag15_byps_ff
  port :cpu_clk => [:u_rq_tag15, :cpu_clk]
  port :cpu_rst_l => [:u_rq_tag15, :cpu_rst_l]
  port :wrtrk_oldest_wri_tag => [:u_rq_tag15, :wrtrk_oldest_wri_tag]
  port :c_tag_byps_in => [:u_rq_tag15, :c_tag_byps_in]
  port :c_tag_in => [:u_rq_tag15, :c_tag_in]
  port :tag15_cs_wr => [:u_rq_tag15, :tag_cs_wr]

  instance :u_dffrl_waddr_ff, DffrlNs, SIZE: 4
  port :waddr => [:u_dffrl_waddr_ff, :din]
  port :clk => [:u_dffrl_waddr_ff, :clk]
  port :rst_l => [:u_dffrl_waddr_ff, :rst_l]
  port [:u_dffrl_waddr_ff, :q] => :waddr_ff

  instance :u_dffrle_c_waddr, DffrleNs50, SIZE: 4
  port :waddr_ff => [:u_dffrle_c_waddr, :din]
  port :cpu_rst_l => [:u_dffrle_c_waddr, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_waddr, :en]
  port :cpu_clk => [:u_dffrle_c_waddr, :clk]
  port [:u_dffrle_c_waddr, :q] => :c_waddr

  instance :u_dffrl_csn_wr_ff, DffrlNs20, SIZE: 1
  port :csn_wr => [:u_dffrl_csn_wr_ff, :din]
  port :clk => [:u_dffrl_csn_wr_ff, :clk]
  port :rst_l => [:u_dffrl_csn_wr_ff, :rst_l]
  port [:u_dffrl_csn_wr_ff, :q] => :csn_wr_ff

  instance :u_dffrle_c_csn_wr, DffrleNs28, SIZE: 1
  port :csn_wr_ff => [:u_dffrle_c_csn_wr, :din]
  port :cpu_rst_l => [:u_dffrle_c_csn_wr, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_csn_wr, :en]
  port :cpu_clk => [:u_dffrle_c_csn_wr, :clk]
  port [:u_dffrle_c_csn_wr, :q] => :c_csn_wr

  instance :u_dffrl_tag_in_ff, DffrlNs209, SIZE: 8
  port :tag_in => [:u_dffrl_tag_in_ff, :din]
  port :clk => [:u_dffrl_tag_in_ff, :clk]
  port :rst_l => [:u_dffrl_tag_in_ff, :rst_l]
  port [:u_dffrl_tag_in_ff, :q] => :tag_in_ff

  instance :u_dffrle_c_tag_in, DffrleNs215, SIZE: 8
  port :tag_in_ff => [:u_dffrle_c_tag_in, :din]
  port :cpu_rst_l => [:u_dffrle_c_tag_in, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_tag_in, :en]
  port :cpu_clk => [:u_dffrle_c_tag_in, :clk]
  port [:u_dffrle_c_tag_in, :q] => :c_tag_in

  instance :u_dffrl_tag_byps_in_ff, DffrlNs20, SIZE: 1
  port :tag_byps_in => [:u_dffrl_tag_byps_in_ff, :din]
  port :clk => [:u_dffrl_tag_byps_in_ff, :clk]
  port :rst_l => [:u_dffrl_tag_byps_in_ff, :rst_l]
  port [:u_dffrl_tag_byps_in_ff, :q] => :tag_byps_in_ff

  instance :u_dffrle_c_tag_byps_in, DffrleNs28, SIZE: 1
  port :tag_byps_in_ff => [:u_dffrle_c_tag_byps_in, :din]
  port :cpu_rst_l => [:u_dffrle_c_tag_byps_in, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_tag_byps_in, :en]
  port :cpu_clk => [:u_dffrle_c_tag_byps_in, :clk]
  port [:u_dffrle_c_tag_byps_in, :q] => :c_tag_byps_in

  behavior do
    tag0_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(0, width: 4)))
    tag1_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(1, width: 4)))
    tag2_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(2, width: 4)))
    tag3_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(3, width: 4)))
    tag4_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(4, width: 4)))
    tag5_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(5, width: 4)))
    tag6_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(6, width: 4)))
    tag7_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(7, width: 4)))
    tag8_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(8, width: 4)))
    tag9_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(9, width: 4)))
    tag10_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(10, width: 4)))
    tag11_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(11, width: 4)))
    tag12_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(12, width: 4)))
    tag13_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(13, width: 4)))
    tag14_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(14, width: 4)))
    tag15_cs_wr <= ((~c_csn_wr) & (c_waddr == lit(15, width: 4)))
    c_tag_byps_out <= case_expr(raddr, {
      0 => tag0_byps_ff,
      1 => tag1_byps_ff,
      2 => tag2_byps_ff,
      3 => tag3_byps_ff,
      4 => tag4_byps_ff,
      5 => tag5_byps_ff,
      6 => tag6_byps_ff,
      7 => tag7_byps_ff,
      8 => tag8_byps_ff,
      9 => tag9_byps_ff,
      10 => tag10_byps_ff,
      11 => tag11_byps_ff,
      12 => tag12_byps_ff,
      13 => tag13_byps_ff,
      14 => tag14_byps_ff,
      15 => tag15_byps_ff
    }, default: lit(0, width: 1), width: 1)
  end
end
