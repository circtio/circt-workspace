# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_lib.v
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

# design/sys/iop/ctu/common/rtl/ctu_lib.v:227 (fixed configuration)
class CtuSynchronizer207 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_synchronizer_207"
  end

  output :syncdata, width: 12
  input :clk
  input :presyncdata, width: 12

  wire :presyncdata_tmp, width: 12
  wire :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_1_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_1_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_1_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_1_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_2_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_2_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_2_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_2_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_3_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_3_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_3_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_3_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_4_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_4_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_4_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_4_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_5_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_5_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_5_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_5_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_6_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_6_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_6_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_6_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_7_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_7_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_7_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_7_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_8_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_8_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_8_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_8_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_9_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_9_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_9_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_9_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_10_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_10_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_10_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_10_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_syncff_11_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_11_u_synchronizer_syncff_d
  wire :gen_u_synchronizer_syncff_11_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_11_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_ff_0_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_0_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_0_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_0_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_1_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_1_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_1_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_1_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_2_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_2_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_2_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_2_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_3_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_3_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_3_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_3_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_4_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_4_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_4_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_4_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_5_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_5_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_5_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_5_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_6_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_6_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_6_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_6_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_7_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_7_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_7_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_7_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_8_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_8_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_8_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_8_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_9_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_9_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_9_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_9_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_10_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_10_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_10_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_10_u_synchronizer_ff_sd
  wire :gen_u_synchronizer_ff_11_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_11_u_synchronizer_ff_d
  wire :gen_u_synchronizer_ff_11_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_11_u_synchronizer_ff_sd

  instance :gen_u_synchronizer_syncff_0_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_0_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_0_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_0_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_0_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_0_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_1_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_1_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_1_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_1_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_1_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_1_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_1_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_1_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_1_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_1_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_2_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_2_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_2_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_2_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_2_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_2_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_2_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_2_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_2_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_2_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_3_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_3_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_3_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_3_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_3_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_3_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_3_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_3_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_3_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_3_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_4_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_4_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_4_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_4_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_4_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_4_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_4_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_4_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_4_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_4_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_5_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_5_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_5_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_5_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_5_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_5_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_5_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_5_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_5_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_5_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_6_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_6_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_6_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_6_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_6_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_6_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_6_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_6_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_6_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_6_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_7_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_7_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_7_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_7_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_7_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_7_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_7_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_7_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_7_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_7_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_8_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_8_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_8_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_8_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_8_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_8_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_8_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_8_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_8_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_8_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_9_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_9_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_9_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_9_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_9_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_9_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_9_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_9_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_9_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_9_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_10_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_10_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_10_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_10_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_10_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_10_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_10_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_10_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_10_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_10_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_syncff_11_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_11_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_11_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_11_u_synchronizer_syncff, :ck]
  port :gen_u_synchronizer_syncff_11_u_synchronizer_syncff_d => [:gen_u_synchronizer_syncff_11_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_11_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_11_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_11_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_11_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_ff_0_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_0_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_0_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_0_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_0_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_0_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_0_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_0_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_0_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_0_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_1_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_1_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_1_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_1_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_1_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_1_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_1_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_1_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_1_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_1_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_2_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_2_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_2_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_2_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_2_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_2_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_2_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_2_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_2_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_2_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_3_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_3_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_3_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_3_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_3_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_3_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_3_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_3_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_3_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_3_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_4_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_4_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_4_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_4_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_4_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_4_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_4_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_4_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_4_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_4_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_5_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_5_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_5_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_5_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_5_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_5_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_5_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_5_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_5_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_5_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_6_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_6_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_6_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_6_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_6_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_6_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_6_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_6_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_6_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_6_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_7_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_7_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_7_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_7_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_7_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_7_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_7_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_7_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_7_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_7_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_8_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_8_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_8_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_8_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_8_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_8_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_8_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_8_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_8_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_8_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_9_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_9_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_9_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_9_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_9_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_9_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_9_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_9_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_9_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_9_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_10_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_10_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_10_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_10_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_10_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_10_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_10_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_10_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_10_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_10_u_synchronizer_ff, :sd]

  instance :gen_u_synchronizer_ff_11_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_11_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_11_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_11_u_synchronizer_ff, :ck]
  port :gen_u_synchronizer_ff_11_u_synchronizer_ff_d => [:gen_u_synchronizer_ff_11_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_11_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_11_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_11_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_11_u_synchronizer_ff, :sd]

  behavior do
    gen_u_synchronizer_syncff_0_u_synchronizer_syncff_d <= presyncdata[0]
    gen_u_synchronizer_syncff_0_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_0_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_1_u_synchronizer_syncff_d <= presyncdata[1]
    gen_u_synchronizer_syncff_1_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_1_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_2_u_synchronizer_syncff_d <= presyncdata[2]
    gen_u_synchronizer_syncff_2_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_2_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_3_u_synchronizer_syncff_d <= presyncdata[3]
    gen_u_synchronizer_syncff_3_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_3_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_4_u_synchronizer_syncff_d <= presyncdata[4]
    gen_u_synchronizer_syncff_4_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_4_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_5_u_synchronizer_syncff_d <= presyncdata[5]
    gen_u_synchronizer_syncff_5_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_5_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_6_u_synchronizer_syncff_d <= presyncdata[6]
    gen_u_synchronizer_syncff_6_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_6_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_7_u_synchronizer_syncff_d <= presyncdata[7]
    gen_u_synchronizer_syncff_7_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_7_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_8_u_synchronizer_syncff_d <= presyncdata[8]
    gen_u_synchronizer_syncff_8_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_8_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_9_u_synchronizer_syncff_d <= presyncdata[9]
    gen_u_synchronizer_syncff_9_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_9_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_10_u_synchronizer_syncff_d <= presyncdata[10]
    gen_u_synchronizer_syncff_10_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_10_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_syncff_11_u_synchronizer_syncff_d <= presyncdata[11]
    gen_u_synchronizer_syncff_11_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_11_u_synchronizer_syncff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_0_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_0_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_0_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_0_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_1_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_1_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_1_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_1_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_2_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_2_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_2_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_2_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_3_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_3_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_3_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_3_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_4_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_4_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_4_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_4_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_5_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_5_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_5_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_5_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_6_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_6_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_6_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_6_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_7_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_7_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_7_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_7_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_8_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_8_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_8_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_8_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_9_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_9_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_9_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_9_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_10_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_10_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_10_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_10_u_synchronizer_ff_sd <= lit(0, width: 1)
    gen_u_synchronizer_ff_11_u_synchronizer_ff_d <= gen_u_synchronizer_syncff_11_u_synchronizer_syncff_q
    gen_u_synchronizer_ff_11_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_11_u_synchronizer_ff_sd <= lit(0, width: 1)
    presyncdata_tmp <= cat(
      gen_u_synchronizer_syncff_11_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_10_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_9_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_8_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_7_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_6_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_5_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_4_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_3_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_2_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_1_u_synchronizer_syncff_q,
      gen_u_synchronizer_syncff_0_u_synchronizer_syncff_q
    )
    syncdata <= cat(
      gen_u_synchronizer_ff_11_u_synchronizer_ff_q, gen_u_synchronizer_ff_10_u_synchronizer_ff_q,
      gen_u_synchronizer_ff_9_u_synchronizer_ff_q, gen_u_synchronizer_ff_8_u_synchronizer_ff_q,
      gen_u_synchronizer_ff_7_u_synchronizer_ff_q, gen_u_synchronizer_ff_6_u_synchronizer_ff_q,
      gen_u_synchronizer_ff_5_u_synchronizer_ff_q, gen_u_synchronizer_ff_4_u_synchronizer_ff_q,
      gen_u_synchronizer_ff_3_u_synchronizer_ff_q, gen_u_synchronizer_ff_2_u_synchronizer_ff_q,
      gen_u_synchronizer_ff_1_u_synchronizer_ff_q, gen_u_synchronizer_ff_0_u_synchronizer_ff_q
    )
  end
end
