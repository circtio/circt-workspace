# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: flop_rptrs_xc4.v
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

# design/sys/iop/analog/bw_clk/rtl/flop_rptrs_xc4.v:22 (fixed configuration)
class FlopRptrsXc4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "flop_rptrs_xc4"
  end

  output :sparc_out, width: 6
  output :so
  output :jbussync2_out
  output :jbussync1_out
  output :grst_out
  output :gdbginit_out
  output :ddrsync2_out
  output :ddrsync1_out
  output :cken_out, width: 26
  input :spare_in, width: 6
  input :se
  input :sd
  input :jbussync2_in
  input :jbussync1_in
  input :grst_in
  input :gdbginit_in
  input :gclk
  input :ddrsync2_in
  input :ddrsync1_in
  input :cken_in, width: 26
  input :agrst_l
  input :adbginit_l

  wire :clk
  wire :scan_data_0
  wire :scan_data_1
  wire :scan_data_10
  wire :scan_data_11
  wire :scan_data_2
  wire :scan_data_3
  wire :scan_data_4
  wire :scan_data_5
  wire :scan_data_6
  wire :scan_data_7
  wire :scan_data_8
  wire :scan_data_9
  wire :spare_ff_5__q
  wire :spare_ff_5__d
  wire :spare_ff_5__s_l
  wire :spare_ff_4__q
  wire :spare_ff_4__d
  wire :spare_ff_4__s_l
  wire :spare_ff_3__q
  wire :spare_ff_3__d
  wire :spare_ff_3__s_l
  wire :spare_ff_2__q
  wire :spare_ff_2__d
  wire :spare_ff_2__s_l
  wire :spare_ff_1__q
  wire :spare_ff_1__d
  wire :spare_ff_1__s_l
  wire :spare_ff_0__q
  wire :spare_ff_0__d
  wire :spare_ff_0__s_l
  wire :cken_ff_25__q
  wire :cken_ff_25__d
  wire :cken_ff_25__s_l
  wire :cken_ff_25__se
  wire :cken_ff_25__sd
  wire :cken_ff_24__q
  wire :cken_ff_24__d
  wire :cken_ff_24__s_l
  wire :cken_ff_24__se
  wire :cken_ff_24__sd
  wire :cken_ff_23__q
  wire :cken_ff_23__d
  wire :cken_ff_23__s_l
  wire :cken_ff_23__se
  wire :cken_ff_23__sd
  wire :cken_ff_22__q
  wire :cken_ff_22__d
  wire :cken_ff_22__s_l
  wire :cken_ff_22__se
  wire :cken_ff_22__sd
  wire :cken_ff_21__q
  wire :cken_ff_21__d
  wire :cken_ff_21__s_l
  wire :cken_ff_21__se
  wire :cken_ff_21__sd
  wire :cken_ff_20__q
  wire :cken_ff_20__d
  wire :cken_ff_20__s_l
  wire :cken_ff_20__se
  wire :cken_ff_20__sd
  wire :cken_ff_19__q
  wire :cken_ff_19__d
  wire :cken_ff_19__s_l
  wire :cken_ff_19__se
  wire :cken_ff_19__sd
  wire :cken_ff_18__q
  wire :cken_ff_18__d
  wire :cken_ff_18__s_l
  wire :cken_ff_18__se
  wire :cken_ff_18__sd
  wire :cken_ff_17__q
  wire :cken_ff_17__d
  wire :cken_ff_17__s_l
  wire :cken_ff_17__se
  wire :cken_ff_17__sd
  wire :cken_ff_16__q
  wire :cken_ff_16__d
  wire :cken_ff_16__s_l
  wire :cken_ff_16__se
  wire :cken_ff_16__sd
  wire :cken_ff_15__q
  wire :cken_ff_15__d
  wire :cken_ff_15__s_l
  wire :cken_ff_15__se
  wire :cken_ff_15__sd
  wire :cken_ff_14__q
  wire :cken_ff_14__d
  wire :cken_ff_14__s_l
  wire :cken_ff_14__se
  wire :cken_ff_14__sd
  wire :cken_ff_13__q
  wire :cken_ff_13__d
  wire :cken_ff_13__s_l
  wire :cken_ff_13__se
  wire :cken_ff_13__sd
  wire :cken_ff_12__q
  wire :cken_ff_12__d
  wire :cken_ff_12__s_l
  wire :cken_ff_12__se
  wire :cken_ff_12__sd
  wire :cken_ff_11__q
  wire :cken_ff_11__d
  wire :cken_ff_11__s_l
  wire :cken_ff_11__se
  wire :cken_ff_11__sd
  wire :cken_ff_10__q
  wire :cken_ff_10__d
  wire :cken_ff_10__s_l
  wire :cken_ff_10__se
  wire :cken_ff_10__sd
  wire :cken_ff_9__q
  wire :cken_ff_9__d
  wire :cken_ff_9__s_l
  wire :cken_ff_9__se
  wire :cken_ff_9__sd
  wire :cken_ff_8__q
  wire :cken_ff_8__d
  wire :cken_ff_8__s_l
  wire :cken_ff_8__se
  wire :cken_ff_8__sd
  wire :cken_ff_7__q
  wire :cken_ff_7__d
  wire :cken_ff_7__s_l
  wire :cken_ff_7__se
  wire :cken_ff_7__sd
  wire :cken_ff_6__q
  wire :cken_ff_6__d
  wire :cken_ff_6__s_l
  wire :cken_ff_6__se
  wire :cken_ff_6__sd
  wire :cken_ff_5__q
  wire :cken_ff_5__d
  wire :cken_ff_5__s_l
  wire :cken_ff_5__se
  wire :cken_ff_5__sd
  wire :cken_ff_4__q
  wire :cken_ff_4__d
  wire :cken_ff_4__s_l
  wire :cken_ff_4__se
  wire :cken_ff_4__sd
  wire :cken_ff_3__q
  wire :cken_ff_3__d
  wire :cken_ff_3__s_l
  wire :cken_ff_3__se
  wire :cken_ff_3__sd
  wire :cken_ff_2__q
  wire :cken_ff_2__d
  wire :cken_ff_2__s_l
  wire :cken_ff_2__se
  wire :cken_ff_2__sd
  wire :cken_ff_1__q
  wire :cken_ff_1__d
  wire :cken_ff_1__s_l
  wire :cken_ff_1__se
  wire :cken_ff_1__sd
  wire :cken_ff_0__q
  wire :cken_ff_0__d
  wire :cken_ff_0__s_l
  wire :cken_ff_0__se
  wire :cken_ff_0__sd
  wire :ddrsync1_ff_s_l
  wire :ddrsync2_ff_s_l
  wire :jbussync1_ff_s_l
  wire :jbussync2_ff_s_l
  wire :gdbginit_ff_s_l
  wire :gclk_ff_s_l
  wire :scanout_latch_se

  instance :I73, BwU1Ckbuf33x
  port [:I73, :clk] => :clk
  port :gclk => [:I73, :rclk]

  instance :spare_ff_5_, BwU1Soffasr2x
  port [:spare_ff_5_, :q] => :spare_ff_5__q
  port [:spare_ff_5_, :so] => :scan_data_0
  port :clk => [:spare_ff_5_, :ck]
  port :spare_ff_5__d => [:spare_ff_5_, :d]
  port :agrst_l => [:spare_ff_5_, :r_l]
  port :spare_ff_5__s_l => [:spare_ff_5_, :s_l]
  port :se => [:spare_ff_5_, :se]
  port :sd => [:spare_ff_5_, :sd]

  instance :spare_ff_4_, BwU1Soffasr2x
  port [:spare_ff_4_, :q] => :spare_ff_4__q
  port [:spare_ff_4_, :so] => :scan_data_1
  port :clk => [:spare_ff_4_, :ck]
  port :spare_ff_4__d => [:spare_ff_4_, :d]
  port :agrst_l => [:spare_ff_4_, :r_l]
  port :spare_ff_4__s_l => [:spare_ff_4_, :s_l]
  port :se => [:spare_ff_4_, :se]
  port :scan_data_0 => [:spare_ff_4_, :sd]

  instance :spare_ff_3_, BwU1Soffasr2x
  port [:spare_ff_3_, :q] => :spare_ff_3__q
  port [:spare_ff_3_, :so] => :scan_data_2
  port :clk => [:spare_ff_3_, :ck]
  port :spare_ff_3__d => [:spare_ff_3_, :d]
  port :agrst_l => [:spare_ff_3_, :r_l]
  port :spare_ff_3__s_l => [:spare_ff_3_, :s_l]
  port :se => [:spare_ff_3_, :se]
  port :scan_data_1 => [:spare_ff_3_, :sd]

  instance :spare_ff_2_, BwU1Soffasr2x
  port [:spare_ff_2_, :q] => :spare_ff_2__q
  port [:spare_ff_2_, :so] => :scan_data_3
  port :clk => [:spare_ff_2_, :ck]
  port :spare_ff_2__d => [:spare_ff_2_, :d]
  port :agrst_l => [:spare_ff_2_, :r_l]
  port :spare_ff_2__s_l => [:spare_ff_2_, :s_l]
  port :se => [:spare_ff_2_, :se]
  port :scan_data_2 => [:spare_ff_2_, :sd]

  instance :spare_ff_1_, BwU1Soffasr2x
  port [:spare_ff_1_, :q] => :spare_ff_1__q
  port [:spare_ff_1_, :so] => :scan_data_4
  port :clk => [:spare_ff_1_, :ck]
  port :spare_ff_1__d => [:spare_ff_1_, :d]
  port :agrst_l => [:spare_ff_1_, :r_l]
  port :spare_ff_1__s_l => [:spare_ff_1_, :s_l]
  port :se => [:spare_ff_1_, :se]
  port :scan_data_3 => [:spare_ff_1_, :sd]

  instance :spare_ff_0_, BwU1Soffasr2x
  port [:spare_ff_0_, :q] => :spare_ff_0__q
  port [:spare_ff_0_, :so] => :scan_data_5
  port :clk => [:spare_ff_0_, :ck]
  port :spare_ff_0__d => [:spare_ff_0_, :d]
  port :agrst_l => [:spare_ff_0_, :r_l]
  port :spare_ff_0__s_l => [:spare_ff_0_, :s_l]
  port :se => [:spare_ff_0_, :se]
  port :scan_data_4 => [:spare_ff_0_, :sd]

  instance :cken_ff_25_, BwU1Soffasr2x
  port [:cken_ff_25_, :q] => :cken_ff_25__q
  port :clk => [:cken_ff_25_, :ck]
  port :cken_ff_25__d => [:cken_ff_25_, :d]
  port :agrst_l => [:cken_ff_25_, :r_l]
  port :cken_ff_25__s_l => [:cken_ff_25_, :s_l]
  port :cken_ff_25__se => [:cken_ff_25_, :se]
  port :cken_ff_25__sd => [:cken_ff_25_, :sd]

  instance :cken_ff_24_, BwU1Soffasr2x
  port [:cken_ff_24_, :q] => :cken_ff_24__q
  port :clk => [:cken_ff_24_, :ck]
  port :cken_ff_24__d => [:cken_ff_24_, :d]
  port :agrst_l => [:cken_ff_24_, :r_l]
  port :cken_ff_24__s_l => [:cken_ff_24_, :s_l]
  port :cken_ff_24__se => [:cken_ff_24_, :se]
  port :cken_ff_24__sd => [:cken_ff_24_, :sd]

  instance :cken_ff_23_, BwU1Soffasr2x
  port [:cken_ff_23_, :q] => :cken_ff_23__q
  port :clk => [:cken_ff_23_, :ck]
  port :cken_ff_23__d => [:cken_ff_23_, :d]
  port :agrst_l => [:cken_ff_23_, :r_l]
  port :cken_ff_23__s_l => [:cken_ff_23_, :s_l]
  port :cken_ff_23__se => [:cken_ff_23_, :se]
  port :cken_ff_23__sd => [:cken_ff_23_, :sd]

  instance :cken_ff_22_, BwU1Soffasr2x
  port [:cken_ff_22_, :q] => :cken_ff_22__q
  port :clk => [:cken_ff_22_, :ck]
  port :cken_ff_22__d => [:cken_ff_22_, :d]
  port :agrst_l => [:cken_ff_22_, :r_l]
  port :cken_ff_22__s_l => [:cken_ff_22_, :s_l]
  port :cken_ff_22__se => [:cken_ff_22_, :se]
  port :cken_ff_22__sd => [:cken_ff_22_, :sd]

  instance :cken_ff_21_, BwU1Soffasr2x
  port [:cken_ff_21_, :q] => :cken_ff_21__q
  port :clk => [:cken_ff_21_, :ck]
  port :cken_ff_21__d => [:cken_ff_21_, :d]
  port :agrst_l => [:cken_ff_21_, :r_l]
  port :cken_ff_21__s_l => [:cken_ff_21_, :s_l]
  port :cken_ff_21__se => [:cken_ff_21_, :se]
  port :cken_ff_21__sd => [:cken_ff_21_, :sd]

  instance :cken_ff_20_, BwU1Soffasr2x
  port [:cken_ff_20_, :q] => :cken_ff_20__q
  port :clk => [:cken_ff_20_, :ck]
  port :cken_ff_20__d => [:cken_ff_20_, :d]
  port :agrst_l => [:cken_ff_20_, :r_l]
  port :cken_ff_20__s_l => [:cken_ff_20_, :s_l]
  port :cken_ff_20__se => [:cken_ff_20_, :se]
  port :cken_ff_20__sd => [:cken_ff_20_, :sd]

  instance :cken_ff_19_, BwU1Soffasr2x
  port [:cken_ff_19_, :q] => :cken_ff_19__q
  port :clk => [:cken_ff_19_, :ck]
  port :cken_ff_19__d => [:cken_ff_19_, :d]
  port :agrst_l => [:cken_ff_19_, :r_l]
  port :cken_ff_19__s_l => [:cken_ff_19_, :s_l]
  port :cken_ff_19__se => [:cken_ff_19_, :se]
  port :cken_ff_19__sd => [:cken_ff_19_, :sd]

  instance :cken_ff_18_, BwU1Soffasr2x
  port [:cken_ff_18_, :q] => :cken_ff_18__q
  port :clk => [:cken_ff_18_, :ck]
  port :cken_ff_18__d => [:cken_ff_18_, :d]
  port :agrst_l => [:cken_ff_18_, :r_l]
  port :cken_ff_18__s_l => [:cken_ff_18_, :s_l]
  port :cken_ff_18__se => [:cken_ff_18_, :se]
  port :cken_ff_18__sd => [:cken_ff_18_, :sd]

  instance :cken_ff_17_, BwU1Soffasr2x
  port [:cken_ff_17_, :q] => :cken_ff_17__q
  port :clk => [:cken_ff_17_, :ck]
  port :cken_ff_17__d => [:cken_ff_17_, :d]
  port :agrst_l => [:cken_ff_17_, :r_l]
  port :cken_ff_17__s_l => [:cken_ff_17_, :s_l]
  port :cken_ff_17__se => [:cken_ff_17_, :se]
  port :cken_ff_17__sd => [:cken_ff_17_, :sd]

  instance :cken_ff_16_, BwU1Soffasr2x
  port [:cken_ff_16_, :q] => :cken_ff_16__q
  port :clk => [:cken_ff_16_, :ck]
  port :cken_ff_16__d => [:cken_ff_16_, :d]
  port :agrst_l => [:cken_ff_16_, :r_l]
  port :cken_ff_16__s_l => [:cken_ff_16_, :s_l]
  port :cken_ff_16__se => [:cken_ff_16_, :se]
  port :cken_ff_16__sd => [:cken_ff_16_, :sd]

  instance :cken_ff_15_, BwU1Soffasr2x
  port [:cken_ff_15_, :q] => :cken_ff_15__q
  port :clk => [:cken_ff_15_, :ck]
  port :cken_ff_15__d => [:cken_ff_15_, :d]
  port :agrst_l => [:cken_ff_15_, :r_l]
  port :cken_ff_15__s_l => [:cken_ff_15_, :s_l]
  port :cken_ff_15__se => [:cken_ff_15_, :se]
  port :cken_ff_15__sd => [:cken_ff_15_, :sd]

  instance :cken_ff_14_, BwU1Soffasr2x
  port [:cken_ff_14_, :q] => :cken_ff_14__q
  port :clk => [:cken_ff_14_, :ck]
  port :cken_ff_14__d => [:cken_ff_14_, :d]
  port :agrst_l => [:cken_ff_14_, :r_l]
  port :cken_ff_14__s_l => [:cken_ff_14_, :s_l]
  port :cken_ff_14__se => [:cken_ff_14_, :se]
  port :cken_ff_14__sd => [:cken_ff_14_, :sd]

  instance :cken_ff_13_, BwU1Soffasr2x
  port [:cken_ff_13_, :q] => :cken_ff_13__q
  port :clk => [:cken_ff_13_, :ck]
  port :cken_ff_13__d => [:cken_ff_13_, :d]
  port :agrst_l => [:cken_ff_13_, :r_l]
  port :cken_ff_13__s_l => [:cken_ff_13_, :s_l]
  port :cken_ff_13__se => [:cken_ff_13_, :se]
  port :cken_ff_13__sd => [:cken_ff_13_, :sd]

  instance :cken_ff_12_, BwU1Soffasr2x
  port [:cken_ff_12_, :q] => :cken_ff_12__q
  port :clk => [:cken_ff_12_, :ck]
  port :cken_ff_12__d => [:cken_ff_12_, :d]
  port :agrst_l => [:cken_ff_12_, :r_l]
  port :cken_ff_12__s_l => [:cken_ff_12_, :s_l]
  port :cken_ff_12__se => [:cken_ff_12_, :se]
  port :cken_ff_12__sd => [:cken_ff_12_, :sd]

  instance :cken_ff_11_, BwU1Soffasr2x
  port [:cken_ff_11_, :q] => :cken_ff_11__q
  port :clk => [:cken_ff_11_, :ck]
  port :cken_ff_11__d => [:cken_ff_11_, :d]
  port :agrst_l => [:cken_ff_11_, :r_l]
  port :cken_ff_11__s_l => [:cken_ff_11_, :s_l]
  port :cken_ff_11__se => [:cken_ff_11_, :se]
  port :cken_ff_11__sd => [:cken_ff_11_, :sd]

  instance :cken_ff_10_, BwU1Soffasr2x
  port [:cken_ff_10_, :q] => :cken_ff_10__q
  port :clk => [:cken_ff_10_, :ck]
  port :cken_ff_10__d => [:cken_ff_10_, :d]
  port :agrst_l => [:cken_ff_10_, :r_l]
  port :cken_ff_10__s_l => [:cken_ff_10_, :s_l]
  port :cken_ff_10__se => [:cken_ff_10_, :se]
  port :cken_ff_10__sd => [:cken_ff_10_, :sd]

  instance :cken_ff_9_, BwU1Soffasr2x
  port [:cken_ff_9_, :q] => :cken_ff_9__q
  port :clk => [:cken_ff_9_, :ck]
  port :cken_ff_9__d => [:cken_ff_9_, :d]
  port :agrst_l => [:cken_ff_9_, :r_l]
  port :cken_ff_9__s_l => [:cken_ff_9_, :s_l]
  port :cken_ff_9__se => [:cken_ff_9_, :se]
  port :cken_ff_9__sd => [:cken_ff_9_, :sd]

  instance :cken_ff_8_, BwU1Soffasr2x
  port [:cken_ff_8_, :q] => :cken_ff_8__q
  port :clk => [:cken_ff_8_, :ck]
  port :cken_ff_8__d => [:cken_ff_8_, :d]
  port :agrst_l => [:cken_ff_8_, :r_l]
  port :cken_ff_8__s_l => [:cken_ff_8_, :s_l]
  port :cken_ff_8__se => [:cken_ff_8_, :se]
  port :cken_ff_8__sd => [:cken_ff_8_, :sd]

  instance :cken_ff_7_, BwU1Soffasr2x
  port [:cken_ff_7_, :q] => :cken_ff_7__q
  port :clk => [:cken_ff_7_, :ck]
  port :cken_ff_7__d => [:cken_ff_7_, :d]
  port :agrst_l => [:cken_ff_7_, :r_l]
  port :cken_ff_7__s_l => [:cken_ff_7_, :s_l]
  port :cken_ff_7__se => [:cken_ff_7_, :se]
  port :cken_ff_7__sd => [:cken_ff_7_, :sd]

  instance :cken_ff_6_, BwU1Soffasr2x
  port [:cken_ff_6_, :q] => :cken_ff_6__q
  port :clk => [:cken_ff_6_, :ck]
  port :cken_ff_6__d => [:cken_ff_6_, :d]
  port :agrst_l => [:cken_ff_6_, :r_l]
  port :cken_ff_6__s_l => [:cken_ff_6_, :s_l]
  port :cken_ff_6__se => [:cken_ff_6_, :se]
  port :cken_ff_6__sd => [:cken_ff_6_, :sd]

  instance :cken_ff_5_, BwU1Soffasr2x
  port [:cken_ff_5_, :q] => :cken_ff_5__q
  port :clk => [:cken_ff_5_, :ck]
  port :cken_ff_5__d => [:cken_ff_5_, :d]
  port :agrst_l => [:cken_ff_5_, :r_l]
  port :cken_ff_5__s_l => [:cken_ff_5_, :s_l]
  port :cken_ff_5__se => [:cken_ff_5_, :se]
  port :cken_ff_5__sd => [:cken_ff_5_, :sd]

  instance :cken_ff_4_, BwU1Soffasr2x
  port [:cken_ff_4_, :q] => :cken_ff_4__q
  port :clk => [:cken_ff_4_, :ck]
  port :cken_ff_4__d => [:cken_ff_4_, :d]
  port :agrst_l => [:cken_ff_4_, :r_l]
  port :cken_ff_4__s_l => [:cken_ff_4_, :s_l]
  port :cken_ff_4__se => [:cken_ff_4_, :se]
  port :cken_ff_4__sd => [:cken_ff_4_, :sd]

  instance :cken_ff_3_, BwU1Soffasr2x
  port [:cken_ff_3_, :q] => :cken_ff_3__q
  port :clk => [:cken_ff_3_, :ck]
  port :cken_ff_3__d => [:cken_ff_3_, :d]
  port :agrst_l => [:cken_ff_3_, :r_l]
  port :cken_ff_3__s_l => [:cken_ff_3_, :s_l]
  port :cken_ff_3__se => [:cken_ff_3_, :se]
  port :cken_ff_3__sd => [:cken_ff_3_, :sd]

  instance :cken_ff_2_, BwU1Soffasr2x
  port [:cken_ff_2_, :q] => :cken_ff_2__q
  port :clk => [:cken_ff_2_, :ck]
  port :cken_ff_2__d => [:cken_ff_2_, :d]
  port :agrst_l => [:cken_ff_2_, :r_l]
  port :cken_ff_2__s_l => [:cken_ff_2_, :s_l]
  port :cken_ff_2__se => [:cken_ff_2_, :se]
  port :cken_ff_2__sd => [:cken_ff_2_, :sd]

  instance :cken_ff_1_, BwU1Soffasr2x
  port [:cken_ff_1_, :q] => :cken_ff_1__q
  port :clk => [:cken_ff_1_, :ck]
  port :cken_ff_1__d => [:cken_ff_1_, :d]
  port :agrst_l => [:cken_ff_1_, :r_l]
  port :cken_ff_1__s_l => [:cken_ff_1_, :s_l]
  port :cken_ff_1__se => [:cken_ff_1_, :se]
  port :cken_ff_1__sd => [:cken_ff_1_, :sd]

  instance :cken_ff_0_, BwU1Soffasr2x
  port [:cken_ff_0_, :q] => :cken_ff_0__q
  port :clk => [:cken_ff_0_, :ck]
  port :cken_ff_0__d => [:cken_ff_0_, :d]
  port :agrst_l => [:cken_ff_0_, :r_l]
  port :cken_ff_0__s_l => [:cken_ff_0_, :s_l]
  port :cken_ff_0__se => [:cken_ff_0_, :se]
  port :cken_ff_0__sd => [:cken_ff_0_, :sd]

  instance :ddrsync1_ff, BwU1Soffasr2x
  port [:ddrsync1_ff, :q] => :ddrsync1_out
  port [:ddrsync1_ff, :so] => :scan_data_9
  port :clk => [:ddrsync1_ff, :ck]
  port :ddrsync1_in => [:ddrsync1_ff, :d]
  port :agrst_l => [:ddrsync1_ff, :r_l]
  port :ddrsync1_ff_s_l => [:ddrsync1_ff, :s_l]
  port :se => [:ddrsync1_ff, :se]
  port :scan_data_8 => [:ddrsync1_ff, :sd]

  instance :ddrsync2_ff, BwU1Soffasr2x
  port [:ddrsync2_ff, :q] => :ddrsync2_out
  port [:ddrsync2_ff, :so] => :scan_data_8
  port :clk => [:ddrsync2_ff, :ck]
  port :ddrsync2_in => [:ddrsync2_ff, :d]
  port :agrst_l => [:ddrsync2_ff, :r_l]
  port :ddrsync2_ff_s_l => [:ddrsync2_ff, :s_l]
  port :se => [:ddrsync2_ff, :se]
  port :scan_data_7 => [:ddrsync2_ff, :sd]

  instance :jbussync1_ff, BwU1Soffasr2x
  port [:jbussync1_ff, :q] => :jbussync1_out
  port [:jbussync1_ff, :so] => :scan_data_7
  port :clk => [:jbussync1_ff, :ck]
  port :jbussync1_in => [:jbussync1_ff, :d]
  port :agrst_l => [:jbussync1_ff, :r_l]
  port :jbussync1_ff_s_l => [:jbussync1_ff, :s_l]
  port :se => [:jbussync1_ff, :se]
  port :scan_data_6 => [:jbussync1_ff, :sd]

  instance :jbussync2_ff, BwU1Soffasr2x
  port [:jbussync2_ff, :q] => :jbussync2_out
  port [:jbussync2_ff, :so] => :scan_data_6
  port :clk => [:jbussync2_ff, :ck]
  port :jbussync2_in => [:jbussync2_ff, :d]
  port :agrst_l => [:jbussync2_ff, :r_l]
  port :jbussync2_ff_s_l => [:jbussync2_ff, :s_l]
  port :se => [:jbussync2_ff, :se]
  port :scan_data_5 => [:jbussync2_ff, :sd]

  instance :gdbginit_ff, BwU1Soffasr2x
  port [:gdbginit_ff, :q] => :gdbginit_out
  port [:gdbginit_ff, :so] => :scan_data_10
  port :clk => [:gdbginit_ff, :ck]
  port :gdbginit_in => [:gdbginit_ff, :d]
  port :adbginit_l => [:gdbginit_ff, :r_l]
  port :gdbginit_ff_s_l => [:gdbginit_ff, :s_l]
  port :se => [:gdbginit_ff, :se]
  port :scan_data_9 => [:gdbginit_ff, :sd]

  instance :gclk_ff, BwU1Soffasr2x
  port [:gclk_ff, :q] => :grst_out
  port [:gclk_ff, :so] => :scan_data_11
  port :clk => [:gclk_ff, :ck]
  port :grst_in => [:gclk_ff, :d]
  port :agrst_l => [:gclk_ff, :r_l]
  port :gclk_ff_s_l => [:gclk_ff, :s_l]
  port :se => [:gclk_ff, :se]
  port :scan_data_10 => [:gclk_ff, :sd]

  instance :scanout_latch, BwU1Scanlg2x
  port [:scanout_latch, :so] => :so
  port :scan_data_11 => [:scanout_latch, :sd]
  port :clk => [:scanout_latch, :ck]
  port :scanout_latch_se => [:scanout_latch, :se]

  behavior do
    spare_ff_5__d <= spare_in[5]
    spare_ff_5__s_l <= lit(1, width: 1)
    spare_ff_4__d <= spare_in[4]
    spare_ff_4__s_l <= lit(1, width: 1)
    spare_ff_3__d <= spare_in[3]
    spare_ff_3__s_l <= lit(1, width: 1)
    spare_ff_2__d <= spare_in[2]
    spare_ff_2__s_l <= lit(1, width: 1)
    spare_ff_1__d <= spare_in[1]
    spare_ff_1__s_l <= lit(1, width: 1)
    spare_ff_0__d <= spare_in[0]
    spare_ff_0__s_l <= lit(1, width: 1)
    cken_ff_25__d <= cken_in[25]
    cken_ff_25__s_l <= lit(1, width: 1)
    cken_ff_25__se <= lit(0, width: 1)
    cken_ff_25__sd <= lit(0, width: 1)
    cken_ff_24__d <= cken_in[24]
    cken_ff_24__s_l <= lit(1, width: 1)
    cken_ff_24__se <= lit(0, width: 1)
    cken_ff_24__sd <= lit(0, width: 1)
    cken_ff_23__d <= cken_in[23]
    cken_ff_23__s_l <= lit(1, width: 1)
    cken_ff_23__se <= lit(0, width: 1)
    cken_ff_23__sd <= lit(0, width: 1)
    cken_ff_22__d <= cken_in[22]
    cken_ff_22__s_l <= lit(1, width: 1)
    cken_ff_22__se <= lit(0, width: 1)
    cken_ff_22__sd <= lit(0, width: 1)
    cken_ff_21__d <= cken_in[21]
    cken_ff_21__s_l <= lit(1, width: 1)
    cken_ff_21__se <= lit(0, width: 1)
    cken_ff_21__sd <= lit(0, width: 1)
    cken_ff_20__d <= cken_in[20]
    cken_ff_20__s_l <= lit(1, width: 1)
    cken_ff_20__se <= lit(0, width: 1)
    cken_ff_20__sd <= lit(0, width: 1)
    cken_ff_19__d <= cken_in[19]
    cken_ff_19__s_l <= lit(1, width: 1)
    cken_ff_19__se <= lit(0, width: 1)
    cken_ff_19__sd <= lit(0, width: 1)
    cken_ff_18__d <= cken_in[18]
    cken_ff_18__s_l <= lit(1, width: 1)
    cken_ff_18__se <= lit(0, width: 1)
    cken_ff_18__sd <= lit(0, width: 1)
    cken_ff_17__d <= cken_in[17]
    cken_ff_17__s_l <= lit(1, width: 1)
    cken_ff_17__se <= lit(0, width: 1)
    cken_ff_17__sd <= lit(0, width: 1)
    cken_ff_16__d <= cken_in[16]
    cken_ff_16__s_l <= lit(1, width: 1)
    cken_ff_16__se <= lit(0, width: 1)
    cken_ff_16__sd <= lit(0, width: 1)
    cken_ff_15__d <= cken_in[15]
    cken_ff_15__s_l <= lit(1, width: 1)
    cken_ff_15__se <= lit(0, width: 1)
    cken_ff_15__sd <= lit(0, width: 1)
    cken_ff_14__d <= cken_in[14]
    cken_ff_14__s_l <= lit(1, width: 1)
    cken_ff_14__se <= lit(0, width: 1)
    cken_ff_14__sd <= lit(0, width: 1)
    cken_ff_13__d <= cken_in[13]
    cken_ff_13__s_l <= lit(1, width: 1)
    cken_ff_13__se <= lit(0, width: 1)
    cken_ff_13__sd <= lit(0, width: 1)
    cken_ff_12__d <= cken_in[12]
    cken_ff_12__s_l <= lit(1, width: 1)
    cken_ff_12__se <= lit(0, width: 1)
    cken_ff_12__sd <= lit(0, width: 1)
    cken_ff_11__d <= cken_in[11]
    cken_ff_11__s_l <= lit(1, width: 1)
    cken_ff_11__se <= lit(0, width: 1)
    cken_ff_11__sd <= lit(0, width: 1)
    cken_ff_10__d <= cken_in[10]
    cken_ff_10__s_l <= lit(1, width: 1)
    cken_ff_10__se <= lit(0, width: 1)
    cken_ff_10__sd <= lit(0, width: 1)
    cken_ff_9__d <= cken_in[9]
    cken_ff_9__s_l <= lit(1, width: 1)
    cken_ff_9__se <= lit(0, width: 1)
    cken_ff_9__sd <= lit(0, width: 1)
    cken_ff_8__d <= cken_in[8]
    cken_ff_8__s_l <= lit(1, width: 1)
    cken_ff_8__se <= lit(0, width: 1)
    cken_ff_8__sd <= lit(0, width: 1)
    cken_ff_7__d <= cken_in[7]
    cken_ff_7__s_l <= lit(1, width: 1)
    cken_ff_7__se <= lit(0, width: 1)
    cken_ff_7__sd <= lit(0, width: 1)
    cken_ff_6__d <= cken_in[6]
    cken_ff_6__s_l <= lit(1, width: 1)
    cken_ff_6__se <= lit(0, width: 1)
    cken_ff_6__sd <= lit(0, width: 1)
    cken_ff_5__d <= cken_in[5]
    cken_ff_5__s_l <= lit(1, width: 1)
    cken_ff_5__se <= lit(0, width: 1)
    cken_ff_5__sd <= lit(0, width: 1)
    cken_ff_4__d <= cken_in[4]
    cken_ff_4__s_l <= lit(1, width: 1)
    cken_ff_4__se <= lit(0, width: 1)
    cken_ff_4__sd <= lit(0, width: 1)
    cken_ff_3__d <= cken_in[3]
    cken_ff_3__s_l <= lit(1, width: 1)
    cken_ff_3__se <= lit(0, width: 1)
    cken_ff_3__sd <= lit(0, width: 1)
    cken_ff_2__d <= cken_in[2]
    cken_ff_2__s_l <= lit(1, width: 1)
    cken_ff_2__se <= lit(0, width: 1)
    cken_ff_2__sd <= lit(0, width: 1)
    cken_ff_1__d <= cken_in[1]
    cken_ff_1__s_l <= lit(1, width: 1)
    cken_ff_1__se <= lit(0, width: 1)
    cken_ff_1__sd <= lit(0, width: 1)
    cken_ff_0__d <= cken_in[0]
    cken_ff_0__s_l <= lit(1, width: 1)
    cken_ff_0__se <= lit(0, width: 1)
    cken_ff_0__sd <= lit(0, width: 1)
    ddrsync1_ff_s_l <= lit(1, width: 1)
    ddrsync2_ff_s_l <= lit(1, width: 1)
    jbussync1_ff_s_l <= lit(1, width: 1)
    jbussync2_ff_s_l <= lit(1, width: 1)
    gdbginit_ff_s_l <= lit(1, width: 1)
    gclk_ff_s_l <= lit(1, width: 1)
    scanout_latch_se <= lit(1, width: 1)
    sparc_out <= cat(spare_ff_5__q, spare_ff_4__q, spare_ff_3__q, spare_ff_2__q, spare_ff_1__q, spare_ff_0__q)
    cken_out <= cat(
      cken_ff_25__q, cken_ff_24__q, cken_ff_23__q, cken_ff_22__q, cken_ff_21__q, cken_ff_20__q,
      cken_ff_19__q, cken_ff_18__q, cken_ff_17__q, cken_ff_16__q, cken_ff_15__q, cken_ff_14__q,
      cken_ff_13__q, cken_ff_12__q, cken_ff_11__q, cken_ff_10__q, cken_ff_9__q, cken_ff_8__q,
      cken_ff_7__q, cken_ff_6__q, cken_ff_5__q, cken_ff_4__q, cken_ff_3__q, cken_ff_2__q,
      cken_ff_1__q, cken_ff_0__q
    )
  end
end
