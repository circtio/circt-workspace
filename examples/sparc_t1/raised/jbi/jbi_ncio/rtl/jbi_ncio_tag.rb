# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_ncio_tag.v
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

# design/sys/iop/jbi/jbi_ncio/rtl/jbi_ncio_tag.v:39 (fixed configuration)
class JbiNcioTag < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_ncio_tag"
  end

  output :j_tag_byps_out
  input :clk
  input :rst_l
  input :cpu_clk
  input :cpu_rst_l
  input :cpu_rx_en
  input :cpu_tx_en
  input :min_oldest_wri_tag, width: 8
  input :tag_byps_in
  input :tag_in, width: 8
  input :csn_wr
  input :waddr, width: 4
  input :raddr, width: 4

  wire :tag_byps_ff, width: 16
  wire :tag0_ff, width: 8
  wire :tag1_ff, width: 8
  wire :tag2_ff, width: 8
  wire :tag3_ff, width: 8
  wire :tag4_ff, width: 8
  wire :tag5_ff, width: 8
  wire :tag6_ff, width: 8
  wire :tag7_ff, width: 8
  wire :tag8_ff, width: 8
  wire :tag9_ff, width: 8
  wire :tag10_ff, width: 8
  wire :tag11_ff, width: 8
  wire :tag12_ff, width: 8
  wire :tag13_ff, width: 8
  wire :tag14_ff, width: 8
  wire :tag15_ff, width: 8
  wire :next_tag_byps_ff, width: 16
  wire :next_tag0_ff, width: 8
  wire :next_tag1_ff, width: 8
  wire :next_tag2_ff, width: 8
  wire :next_tag3_ff, width: 8
  wire :next_tag4_ff, width: 8
  wire :next_tag5_ff, width: 8
  wire :next_tag6_ff, width: 8
  wire :next_tag7_ff, width: 8
  wire :next_tag8_ff, width: 8
  wire :next_tag9_ff, width: 8
  wire :next_tag10_ff, width: 8
  wire :next_tag11_ff, width: 8
  wire :next_tag12_ff, width: 8
  wire :next_tag13_ff, width: 8
  wire :next_tag14_ff, width: 8
  wire :next_tag15_ff, width: 8
  wire :comp_tag_byps_ff, width: 16
  wire :tag0_ff_en
  wire :tag1_ff_en
  wire :tag2_ff_en
  wire :tag3_ff_en
  wire :tag4_ff_en
  wire :tag5_ff_en
  wire :tag6_ff_en
  wire :tag7_ff_en
  wire :tag8_ff_en
  wire :tag9_ff_en
  wire :tag10_ff_en
  wire :tag11_ff_en
  wire :tag12_ff_en
  wire :tag13_ff_en
  wire :tag14_ff_en
  wire :tag15_ff_en
  wire :tag_byps_in_ff
  wire :tag_in_ff, width: 8
  wire :csn_wr_ff
  wire :raddr_ff, width: 4
  wire :waddr_ff, width: 4
  wire :c_tag_byps_in
  wire :c_tag_in, width: 8
  wire :c_csn_wr
  wire :c_waddr, width: 4
  wire :c_raddr, width: 4
  wire :c_tag_byps_out
  wire :next_c_tag_byps_out
  wire :tx_tag_byps_out

  instance :u_dffrl_raddr_ff, DffrlNs, SIZE: 4
  port :raddr => [:u_dffrl_raddr_ff, :din]
  port :clk => [:u_dffrl_raddr_ff, :clk]
  port :rst_l => [:u_dffrl_raddr_ff, :rst_l]
  port [:u_dffrl_raddr_ff, :q] => :raddr_ff

  instance :u_dffrle_c_raddr, DffrleNs50, SIZE: 4
  port :raddr_ff => [:u_dffrle_c_raddr, :din]
  port :cpu_rst_l => [:u_dffrle_c_raddr, :rst_l]
  port :cpu_rx_en => [:u_dffrle_c_raddr, :en]
  port :cpu_clk => [:u_dffrle_c_raddr, :clk]
  port [:u_dffrle_c_raddr, :q] => :c_raddr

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

  instance :u_dffrle_tx_tag_byps_out, DffrleNs28, SIZE: 1
  port :c_tag_byps_out => [:u_dffrle_tx_tag_byps_out, :din]
  port :cpu_rst_l => [:u_dffrle_tx_tag_byps_out, :rst_l]
  port :cpu_tx_en => [:u_dffrle_tx_tag_byps_out, :en]
  port :cpu_clk => [:u_dffrle_tx_tag_byps_out, :clk]
  port [:u_dffrle_tx_tag_byps_out, :q] => :tx_tag_byps_out

  instance :u_dffrl_j_tag_byps_out, DffrlNs20, SIZE: 1
  port :tx_tag_byps_out => [:u_dffrl_j_tag_byps_out, :din]
  port :clk => [:u_dffrl_j_tag_byps_out, :clk]
  port :rst_l => [:u_dffrl_j_tag_byps_out, :rst_l]
  port [:u_dffrl_j_tag_byps_out, :q] => :j_tag_byps_out

  instance :u_dffrl_c_tag_byps_out, DffNs, SIZE: 1
  port :next_c_tag_byps_out => [:u_dffrl_c_tag_byps_out, :din]
  port :cpu_clk => [:u_dffrl_c_tag_byps_out, :clk]
  port [:u_dffrl_c_tag_byps_out, :q] => :c_tag_byps_out

  instance :u_dffrl_tag_byps_ff, DffrlNs63, SIZE: 16
  port :next_tag_byps_ff => [:u_dffrl_tag_byps_ff, :din]
  port :cpu_clk => [:u_dffrl_tag_byps_ff, :clk]
  port :cpu_rst_l => [:u_dffrl_tag_byps_ff, :rst_l]
  port [:u_dffrl_tag_byps_ff, :q] => :tag_byps_ff

  instance :u_dffrle_tag0_ff, DffrleNs215, SIZE: 8
  port :next_tag0_ff => [:u_dffrle_tag0_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag0_ff, :rst_l]
  port :tag0_ff_en => [:u_dffrle_tag0_ff, :en]
  port :cpu_clk => [:u_dffrle_tag0_ff, :clk]
  port [:u_dffrle_tag0_ff, :q] => :tag0_ff

  instance :u_dffrle_tag1_ff, DffrleNs215, SIZE: 8
  port :next_tag1_ff => [:u_dffrle_tag1_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag1_ff, :rst_l]
  port :tag1_ff_en => [:u_dffrle_tag1_ff, :en]
  port :cpu_clk => [:u_dffrle_tag1_ff, :clk]
  port [:u_dffrle_tag1_ff, :q] => :tag1_ff

  instance :u_dffrle_tag2_ff, DffrleNs215, SIZE: 8
  port :next_tag2_ff => [:u_dffrle_tag2_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag2_ff, :rst_l]
  port :tag2_ff_en => [:u_dffrle_tag2_ff, :en]
  port :cpu_clk => [:u_dffrle_tag2_ff, :clk]
  port [:u_dffrle_tag2_ff, :q] => :tag2_ff

  instance :u_dffrle_tag3_ff, DffrleNs215, SIZE: 8
  port :next_tag3_ff => [:u_dffrle_tag3_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag3_ff, :rst_l]
  port :tag3_ff_en => [:u_dffrle_tag3_ff, :en]
  port :cpu_clk => [:u_dffrle_tag3_ff, :clk]
  port [:u_dffrle_tag3_ff, :q] => :tag3_ff

  instance :u_dffrle_tag4_ff, DffrleNs215, SIZE: 8
  port :next_tag4_ff => [:u_dffrle_tag4_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag4_ff, :rst_l]
  port :tag4_ff_en => [:u_dffrle_tag4_ff, :en]
  port :cpu_clk => [:u_dffrle_tag4_ff, :clk]
  port [:u_dffrle_tag4_ff, :q] => :tag4_ff

  instance :u_dffrle_tag5_ff, DffrleNs215, SIZE: 8
  port :next_tag5_ff => [:u_dffrle_tag5_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag5_ff, :rst_l]
  port :tag5_ff_en => [:u_dffrle_tag5_ff, :en]
  port :cpu_clk => [:u_dffrle_tag5_ff, :clk]
  port [:u_dffrle_tag5_ff, :q] => :tag5_ff

  instance :u_dffrle_tag6_ff, DffrleNs215, SIZE: 8
  port :next_tag6_ff => [:u_dffrle_tag6_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag6_ff, :rst_l]
  port :tag6_ff_en => [:u_dffrle_tag6_ff, :en]
  port :cpu_clk => [:u_dffrle_tag6_ff, :clk]
  port [:u_dffrle_tag6_ff, :q] => :tag6_ff

  instance :u_dffrle_tag7_ff, DffrleNs215, SIZE: 8
  port :next_tag7_ff => [:u_dffrle_tag7_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag7_ff, :rst_l]
  port :tag7_ff_en => [:u_dffrle_tag7_ff, :en]
  port :cpu_clk => [:u_dffrle_tag7_ff, :clk]
  port [:u_dffrle_tag7_ff, :q] => :tag7_ff

  instance :u_dffrle_tag8_ff, DffrleNs215, SIZE: 8
  port :next_tag8_ff => [:u_dffrle_tag8_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag8_ff, :rst_l]
  port :tag8_ff_en => [:u_dffrle_tag8_ff, :en]
  port :cpu_clk => [:u_dffrle_tag8_ff, :clk]
  port [:u_dffrle_tag8_ff, :q] => :tag8_ff

  instance :u_dffrle_tag9_ff, DffrleNs215, SIZE: 8
  port :next_tag9_ff => [:u_dffrle_tag9_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag9_ff, :rst_l]
  port :tag9_ff_en => [:u_dffrle_tag9_ff, :en]
  port :cpu_clk => [:u_dffrle_tag9_ff, :clk]
  port [:u_dffrle_tag9_ff, :q] => :tag9_ff

  instance :u_dffrle_tag10_ff, DffrleNs215, SIZE: 8
  port :next_tag10_ff => [:u_dffrle_tag10_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag10_ff, :rst_l]
  port :tag10_ff_en => [:u_dffrle_tag10_ff, :en]
  port :cpu_clk => [:u_dffrle_tag10_ff, :clk]
  port [:u_dffrle_tag10_ff, :q] => :tag10_ff

  instance :u_dffrle_tag11_ff, DffrleNs215, SIZE: 8
  port :next_tag11_ff => [:u_dffrle_tag11_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag11_ff, :rst_l]
  port :tag11_ff_en => [:u_dffrle_tag11_ff, :en]
  port :cpu_clk => [:u_dffrle_tag11_ff, :clk]
  port [:u_dffrle_tag11_ff, :q] => :tag11_ff

  instance :u_dffrle_tag12_ff, DffrleNs215, SIZE: 8
  port :next_tag12_ff => [:u_dffrle_tag12_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag12_ff, :rst_l]
  port :tag12_ff_en => [:u_dffrle_tag12_ff, :en]
  port :cpu_clk => [:u_dffrle_tag12_ff, :clk]
  port [:u_dffrle_tag12_ff, :q] => :tag12_ff

  instance :u_dffrle_tag13_ff, DffrleNs215, SIZE: 8
  port :next_tag13_ff => [:u_dffrle_tag13_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag13_ff, :rst_l]
  port :tag13_ff_en => [:u_dffrle_tag13_ff, :en]
  port :cpu_clk => [:u_dffrle_tag13_ff, :clk]
  port [:u_dffrle_tag13_ff, :q] => :tag13_ff

  instance :u_dffrle_tag14_ff, DffrleNs215, SIZE: 8
  port :next_tag14_ff => [:u_dffrle_tag14_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag14_ff, :rst_l]
  port :tag14_ff_en => [:u_dffrle_tag14_ff, :en]
  port :cpu_clk => [:u_dffrle_tag14_ff, :clk]
  port [:u_dffrle_tag14_ff, :q] => :tag14_ff

  instance :u_dffrle_tag15_ff, DffrleNs215, SIZE: 8
  port :next_tag15_ff => [:u_dffrle_tag15_ff, :din]
  port :cpu_rst_l => [:u_dffrle_tag15_ff, :rst_l]
  port :tag15_ff_en => [:u_dffrle_tag15_ff, :en]
  port :cpu_clk => [:u_dffrle_tag15_ff, :clk]
  port [:u_dffrle_tag15_ff, :q] => :tag15_ff

  behavior do
    _comp_tag_byps_ff_1 = mux((tag0_ff == min_oldest_wri_tag), lit(1, width: 16), cat(lit(0, width: 15), tag_byps_ff[0]))[15..2]
    _comp_tag_byps_ff_2 = mux((tag0_ff == min_oldest_wri_tag), lit(1, width: 16), cat(lit(0, width: 15), tag_byps_ff[0]))[0]
    _comp_tag_byps_ff_3 = mux((tag1_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_1, lit(1, width: 1), _comp_tag_byps_ff_2), cat(_comp_tag_byps_ff_1, tag_byps_ff[1], _comp_tag_byps_ff_2))
    _comp_tag_byps_ff_4 = mux((tag2_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_3[15..3], lit(1, width: 1), _comp_tag_byps_ff_3[1..0]), cat(_comp_tag_byps_ff_3[15..3], tag_byps_ff[2], _comp_tag_byps_ff_3[1..0]))
    _comp_tag_byps_ff_5 = mux((tag3_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_4[15..4], lit(1, width: 1), _comp_tag_byps_ff_4[2..0]), cat(_comp_tag_byps_ff_4[15..4], tag_byps_ff[3], _comp_tag_byps_ff_4[2..0]))
    _comp_tag_byps_ff_6 = mux((tag4_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_5[15..5], lit(1, width: 1), _comp_tag_byps_ff_5[3..0]), cat(_comp_tag_byps_ff_5[15..5], tag_byps_ff[4], _comp_tag_byps_ff_5[3..0]))
    _comp_tag_byps_ff_7 = mux((tag5_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_6[15..6], lit(1, width: 1), _comp_tag_byps_ff_6[4..0]), cat(_comp_tag_byps_ff_6[15..6], tag_byps_ff[5], _comp_tag_byps_ff_6[4..0]))
    _comp_tag_byps_ff_8 = mux((tag6_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_7[15..7], lit(1, width: 1), _comp_tag_byps_ff_7[5..0]), cat(_comp_tag_byps_ff_7[15..7], tag_byps_ff[6], _comp_tag_byps_ff_7[5..0]))
    _comp_tag_byps_ff_9 = mux((tag7_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_8[15..8], lit(1, width: 1), _comp_tag_byps_ff_8[6..0]), cat(_comp_tag_byps_ff_8[15..8], tag_byps_ff[7], _comp_tag_byps_ff_8[6..0]))
    _comp_tag_byps_ff_10 = mux((tag8_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_9[15..9], lit(1, width: 1), _comp_tag_byps_ff_9[7..0]), cat(_comp_tag_byps_ff_9[15..9], tag_byps_ff[8], _comp_tag_byps_ff_9[7..0]))
    _comp_tag_byps_ff_11 = mux((tag9_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_10[15..10], lit(1, width: 1), _comp_tag_byps_ff_10[8..0]), cat(_comp_tag_byps_ff_10[15..10], tag_byps_ff[9], _comp_tag_byps_ff_10[8..0]))
    _comp_tag_byps_ff_12 = mux((tag10_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_11[15..11], lit(1, width: 1), _comp_tag_byps_ff_11[9..0]), cat(_comp_tag_byps_ff_11[15..11], tag_byps_ff[10], _comp_tag_byps_ff_11[9..0]))
    _comp_tag_byps_ff_13 = mux((tag11_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_12[15..12], lit(1, width: 1), _comp_tag_byps_ff_12[10..0]), cat(_comp_tag_byps_ff_12[15..12], tag_byps_ff[11], _comp_tag_byps_ff_12[10..0]))
    _comp_tag_byps_ff_14 = mux((tag12_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_13[15..13], lit(1, width: 1), _comp_tag_byps_ff_13[11..0]), cat(_comp_tag_byps_ff_13[15..13], tag_byps_ff[12], _comp_tag_byps_ff_13[11..0]))
    _comp_tag_byps_ff_15 = mux((tag13_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_14[15..14], lit(1, width: 1), _comp_tag_byps_ff_14[12..0]), cat(_comp_tag_byps_ff_14[15..14], tag_byps_ff[13], _comp_tag_byps_ff_14[12..0]))
    _comp_tag_byps_ff_16 = mux((tag14_ff == min_oldest_wri_tag), cat(_comp_tag_byps_ff_15[15], lit(1, width: 1), _comp_tag_byps_ff_15[13..0]), cat(_comp_tag_byps_ff_15[15], tag_byps_ff[14], _comp_tag_byps_ff_15[13..0]))
    comp_tag_byps_ff <= mux((tag15_ff == min_oldest_wri_tag), cat(lit(1, width: 1), _comp_tag_byps_ff_16[14..0]), cat(tag_byps_ff[15], _comp_tag_byps_ff_16[14..0]))
    _next_tag_byps_ff_17 = ((comp_tag_byps_ff & (~(lit(1, width: 16) << c_waddr))) | (c_tag_byps_in.resize(16) << c_waddr))
    next_tag_byps_ff <= mux((~c_csn_wr), _next_tag_byps_ff_17, comp_tag_byps_ff)
    tag0_ff_en <= ((~c_csn_wr) & (c_waddr == lit(0, width: 4)))
    tag1_ff_en <= ((~c_csn_wr) & (c_waddr == lit(1, width: 4)))
    tag2_ff_en <= ((~c_csn_wr) & (c_waddr == lit(2, width: 4)))
    tag3_ff_en <= ((~c_csn_wr) & (c_waddr == lit(3, width: 4)))
    tag4_ff_en <= ((~c_csn_wr) & (c_waddr == lit(4, width: 4)))
    tag5_ff_en <= ((~c_csn_wr) & (c_waddr == lit(5, width: 4)))
    tag6_ff_en <= ((~c_csn_wr) & (c_waddr == lit(6, width: 4)))
    tag7_ff_en <= ((~c_csn_wr) & (c_waddr == lit(7, width: 4)))
    tag8_ff_en <= ((~c_csn_wr) & (c_waddr == lit(8, width: 4)))
    tag9_ff_en <= ((~c_csn_wr) & (c_waddr == lit(9, width: 4)))
    tag10_ff_en <= ((~c_csn_wr) & (c_waddr == lit(10, width: 4)))
    tag11_ff_en <= ((~c_csn_wr) & (c_waddr == lit(11, width: 4)))
    tag12_ff_en <= ((~c_csn_wr) & (c_waddr == lit(12, width: 4)))
    tag13_ff_en <= ((~c_csn_wr) & (c_waddr == lit(13, width: 4)))
    tag14_ff_en <= ((~c_csn_wr) & (c_waddr == lit(14, width: 4)))
    tag15_ff_en <= ((~c_csn_wr) & (c_waddr == lit(15, width: 4)))
    next_tag0_ff <= c_tag_in
    next_tag1_ff <= c_tag_in
    next_tag2_ff <= c_tag_in
    next_tag3_ff <= c_tag_in
    next_tag4_ff <= c_tag_in
    next_tag5_ff <= c_tag_in
    next_tag6_ff <= c_tag_in
    next_tag7_ff <= c_tag_in
    next_tag8_ff <= c_tag_in
    next_tag9_ff <= c_tag_in
    next_tag10_ff <= c_tag_in
    next_tag11_ff <= c_tag_in
    next_tag12_ff <= c_tag_in
    next_tag13_ff <= c_tag_in
    next_tag14_ff <= c_tag_in
    next_tag15_ff <= c_tag_in
    next_c_tag_byps_out <= (tag_byps_ff >> c_raddr)[0]
  end
end
