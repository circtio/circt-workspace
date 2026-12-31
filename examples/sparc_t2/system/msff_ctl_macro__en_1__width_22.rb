# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_efuhdr1_ctl.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# libs/rtl/n2_efuhdr1_ctl.v:581 (fixed configuration)
class MsffCtlMacroEn1Width22 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "msff_ctl_macro__en_1__width_22"
  end

  input :din, width: 22
  input :en
  input :l1clk
  input :scan_in
  input :siclk
  input :soclk
  output :dout, width: 22
  output :scan_out

  wire :fdin, width: 22
  wire :sout, width: 21
  wire :d0_0_q
  wire :d0_0_d
  wire :d0_0_si
  wire :d0_1_q
  wire :d0_1_so
  wire :d0_1_d
  wire :d0_1_si
  wire :d0_2_q
  wire :d0_2_so
  wire :d0_2_d
  wire :d0_2_si
  wire :d0_3_q
  wire :d0_3_so
  wire :d0_3_d
  wire :d0_3_si
  wire :d0_4_q
  wire :d0_4_so
  wire :d0_4_d
  wire :d0_4_si
  wire :d0_5_q
  wire :d0_5_so
  wire :d0_5_d
  wire :d0_5_si
  wire :d0_6_q
  wire :d0_6_so
  wire :d0_6_d
  wire :d0_6_si
  wire :d0_7_q
  wire :d0_7_so
  wire :d0_7_d
  wire :d0_7_si
  wire :d0_8_q
  wire :d0_8_so
  wire :d0_8_d
  wire :d0_8_si
  wire :d0_9_q
  wire :d0_9_so
  wire :d0_9_d
  wire :d0_9_si
  wire :d0_10_q
  wire :d0_10_so
  wire :d0_10_d
  wire :d0_10_si
  wire :d0_11_q
  wire :d0_11_so
  wire :d0_11_d
  wire :d0_11_si
  wire :d0_12_q
  wire :d0_12_so
  wire :d0_12_d
  wire :d0_12_si
  wire :d0_13_q
  wire :d0_13_so
  wire :d0_13_d
  wire :d0_13_si
  wire :d0_14_q
  wire :d0_14_so
  wire :d0_14_d
  wire :d0_14_si
  wire :d0_15_q
  wire :d0_15_so
  wire :d0_15_d
  wire :d0_15_si
  wire :d0_16_q
  wire :d0_16_so
  wire :d0_16_d
  wire :d0_16_si
  wire :d0_17_q
  wire :d0_17_so
  wire :d0_17_d
  wire :d0_17_si
  wire :d0_18_q
  wire :d0_18_so
  wire :d0_18_d
  wire :d0_18_si
  wire :d0_19_q
  wire :d0_19_so
  wire :d0_19_d
  wire :d0_19_si
  wire :d0_20_q
  wire :d0_20_so
  wire :d0_20_d
  wire :d0_20_si
  wire :d0_21_q
  wire :d0_21_so
  wire :d0_21_d

  instance :d0_0, ClSc1Msff4x
  port [:d0_0, :q] => :d0_0_q
  port [:d0_0, :so] => :scan_out
  port :d0_0_d => [:d0_0, :d]
  port :l1clk => [:d0_0, :l1clk]
  port :d0_0_si => [:d0_0, :si]
  port :siclk => [:d0_0, :siclk]
  port :soclk => [:d0_0, :soclk]

  instance :d0_1, ClSc1Msff4x
  port [:d0_1, :q] => :d0_1_q
  port [:d0_1, :so] => :d0_1_so
  port :d0_1_d => [:d0_1, :d]
  port :l1clk => [:d0_1, :l1clk]
  port :d0_1_si => [:d0_1, :si]
  port :siclk => [:d0_1, :siclk]
  port :soclk => [:d0_1, :soclk]

  instance :d0_2, ClSc1Msff4x
  port [:d0_2, :q] => :d0_2_q
  port [:d0_2, :so] => :d0_2_so
  port :d0_2_d => [:d0_2, :d]
  port :l1clk => [:d0_2, :l1clk]
  port :d0_2_si => [:d0_2, :si]
  port :siclk => [:d0_2, :siclk]
  port :soclk => [:d0_2, :soclk]

  instance :d0_3, ClSc1Msff4x
  port [:d0_3, :q] => :d0_3_q
  port [:d0_3, :so] => :d0_3_so
  port :d0_3_d => [:d0_3, :d]
  port :l1clk => [:d0_3, :l1clk]
  port :d0_3_si => [:d0_3, :si]
  port :siclk => [:d0_3, :siclk]
  port :soclk => [:d0_3, :soclk]

  instance :d0_4, ClSc1Msff4x
  port [:d0_4, :q] => :d0_4_q
  port [:d0_4, :so] => :d0_4_so
  port :d0_4_d => [:d0_4, :d]
  port :l1clk => [:d0_4, :l1clk]
  port :d0_4_si => [:d0_4, :si]
  port :siclk => [:d0_4, :siclk]
  port :soclk => [:d0_4, :soclk]

  instance :d0_5, ClSc1Msff4x
  port [:d0_5, :q] => :d0_5_q
  port [:d0_5, :so] => :d0_5_so
  port :d0_5_d => [:d0_5, :d]
  port :l1clk => [:d0_5, :l1clk]
  port :d0_5_si => [:d0_5, :si]
  port :siclk => [:d0_5, :siclk]
  port :soclk => [:d0_5, :soclk]

  instance :d0_6, ClSc1Msff4x
  port [:d0_6, :q] => :d0_6_q
  port [:d0_6, :so] => :d0_6_so
  port :d0_6_d => [:d0_6, :d]
  port :l1clk => [:d0_6, :l1clk]
  port :d0_6_si => [:d0_6, :si]
  port :siclk => [:d0_6, :siclk]
  port :soclk => [:d0_6, :soclk]

  instance :d0_7, ClSc1Msff4x
  port [:d0_7, :q] => :d0_7_q
  port [:d0_7, :so] => :d0_7_so
  port :d0_7_d => [:d0_7, :d]
  port :l1clk => [:d0_7, :l1clk]
  port :d0_7_si => [:d0_7, :si]
  port :siclk => [:d0_7, :siclk]
  port :soclk => [:d0_7, :soclk]

  instance :d0_8, ClSc1Msff4x
  port [:d0_8, :q] => :d0_8_q
  port [:d0_8, :so] => :d0_8_so
  port :d0_8_d => [:d0_8, :d]
  port :l1clk => [:d0_8, :l1clk]
  port :d0_8_si => [:d0_8, :si]
  port :siclk => [:d0_8, :siclk]
  port :soclk => [:d0_8, :soclk]

  instance :d0_9, ClSc1Msff4x
  port [:d0_9, :q] => :d0_9_q
  port [:d0_9, :so] => :d0_9_so
  port :d0_9_d => [:d0_9, :d]
  port :l1clk => [:d0_9, :l1clk]
  port :d0_9_si => [:d0_9, :si]
  port :siclk => [:d0_9, :siclk]
  port :soclk => [:d0_9, :soclk]

  instance :d0_10, ClSc1Msff4x
  port [:d0_10, :q] => :d0_10_q
  port [:d0_10, :so] => :d0_10_so
  port :d0_10_d => [:d0_10, :d]
  port :l1clk => [:d0_10, :l1clk]
  port :d0_10_si => [:d0_10, :si]
  port :siclk => [:d0_10, :siclk]
  port :soclk => [:d0_10, :soclk]

  instance :d0_11, ClSc1Msff4x
  port [:d0_11, :q] => :d0_11_q
  port [:d0_11, :so] => :d0_11_so
  port :d0_11_d => [:d0_11, :d]
  port :l1clk => [:d0_11, :l1clk]
  port :d0_11_si => [:d0_11, :si]
  port :siclk => [:d0_11, :siclk]
  port :soclk => [:d0_11, :soclk]

  instance :d0_12, ClSc1Msff4x
  port [:d0_12, :q] => :d0_12_q
  port [:d0_12, :so] => :d0_12_so
  port :d0_12_d => [:d0_12, :d]
  port :l1clk => [:d0_12, :l1clk]
  port :d0_12_si => [:d0_12, :si]
  port :siclk => [:d0_12, :siclk]
  port :soclk => [:d0_12, :soclk]

  instance :d0_13, ClSc1Msff4x
  port [:d0_13, :q] => :d0_13_q
  port [:d0_13, :so] => :d0_13_so
  port :d0_13_d => [:d0_13, :d]
  port :l1clk => [:d0_13, :l1clk]
  port :d0_13_si => [:d0_13, :si]
  port :siclk => [:d0_13, :siclk]
  port :soclk => [:d0_13, :soclk]

  instance :d0_14, ClSc1Msff4x
  port [:d0_14, :q] => :d0_14_q
  port [:d0_14, :so] => :d0_14_so
  port :d0_14_d => [:d0_14, :d]
  port :l1clk => [:d0_14, :l1clk]
  port :d0_14_si => [:d0_14, :si]
  port :siclk => [:d0_14, :siclk]
  port :soclk => [:d0_14, :soclk]

  instance :d0_15, ClSc1Msff4x
  port [:d0_15, :q] => :d0_15_q
  port [:d0_15, :so] => :d0_15_so
  port :d0_15_d => [:d0_15, :d]
  port :l1clk => [:d0_15, :l1clk]
  port :d0_15_si => [:d0_15, :si]
  port :siclk => [:d0_15, :siclk]
  port :soclk => [:d0_15, :soclk]

  instance :d0_16, ClSc1Msff4x
  port [:d0_16, :q] => :d0_16_q
  port [:d0_16, :so] => :d0_16_so
  port :d0_16_d => [:d0_16, :d]
  port :l1clk => [:d0_16, :l1clk]
  port :d0_16_si => [:d0_16, :si]
  port :siclk => [:d0_16, :siclk]
  port :soclk => [:d0_16, :soclk]

  instance :d0_17, ClSc1Msff4x
  port [:d0_17, :q] => :d0_17_q
  port [:d0_17, :so] => :d0_17_so
  port :d0_17_d => [:d0_17, :d]
  port :l1clk => [:d0_17, :l1clk]
  port :d0_17_si => [:d0_17, :si]
  port :siclk => [:d0_17, :siclk]
  port :soclk => [:d0_17, :soclk]

  instance :d0_18, ClSc1Msff4x
  port [:d0_18, :q] => :d0_18_q
  port [:d0_18, :so] => :d0_18_so
  port :d0_18_d => [:d0_18, :d]
  port :l1clk => [:d0_18, :l1clk]
  port :d0_18_si => [:d0_18, :si]
  port :siclk => [:d0_18, :siclk]
  port :soclk => [:d0_18, :soclk]

  instance :d0_19, ClSc1Msff4x
  port [:d0_19, :q] => :d0_19_q
  port [:d0_19, :so] => :d0_19_so
  port :d0_19_d => [:d0_19, :d]
  port :l1clk => [:d0_19, :l1clk]
  port :d0_19_si => [:d0_19, :si]
  port :siclk => [:d0_19, :siclk]
  port :soclk => [:d0_19, :soclk]

  instance :d0_20, ClSc1Msff4x
  port [:d0_20, :q] => :d0_20_q
  port [:d0_20, :so] => :d0_20_so
  port :d0_20_d => [:d0_20, :d]
  port :l1clk => [:d0_20, :l1clk]
  port :d0_20_si => [:d0_20, :si]
  port :siclk => [:d0_20, :siclk]
  port :soclk => [:d0_20, :soclk]

  instance :d0_21, ClSc1Msff4x
  port [:d0_21, :q] => :d0_21_q
  port [:d0_21, :so] => :d0_21_so
  port :d0_21_d => [:d0_21, :d]
  port :l1clk => [:d0_21, :l1clk]
  port :scan_in => [:d0_21, :si]
  port :siclk => [:d0_21, :siclk]
  port :soclk => [:d0_21, :soclk]

  behavior do
    fdin <= ((din & en.replicate(22)) | (dout & (~en.replicate(22))))
    d0_0_d <= fdin[0]
    d0_0_si <= d0_1_so
    d0_1_d <= fdin[1]
    d0_1_si <= d0_2_so
    d0_2_d <= fdin[2]
    d0_2_si <= d0_3_so
    d0_3_d <= fdin[3]
    d0_3_si <= d0_4_so
    d0_4_d <= fdin[4]
    d0_4_si <= d0_5_so
    d0_5_d <= fdin[5]
    d0_5_si <= d0_6_so
    d0_6_d <= fdin[6]
    d0_6_si <= d0_7_so
    d0_7_d <= fdin[7]
    d0_7_si <= d0_8_so
    d0_8_d <= fdin[8]
    d0_8_si <= d0_9_so
    d0_9_d <= fdin[9]
    d0_9_si <= d0_10_so
    d0_10_d <= fdin[10]
    d0_10_si <= d0_11_so
    d0_11_d <= fdin[11]
    d0_11_si <= d0_12_so
    d0_12_d <= fdin[12]
    d0_12_si <= d0_13_so
    d0_13_d <= fdin[13]
    d0_13_si <= d0_14_so
    d0_14_d <= fdin[14]
    d0_14_si <= d0_15_so
    d0_15_d <= fdin[15]
    d0_15_si <= d0_16_so
    d0_16_d <= fdin[16]
    d0_16_si <= d0_17_so
    d0_17_d <= fdin[17]
    d0_17_si <= d0_18_so
    d0_18_d <= fdin[18]
    d0_18_si <= d0_19_so
    d0_19_d <= fdin[19]
    d0_19_si <= d0_20_so
    d0_20_d <= fdin[20]
    d0_20_si <= d0_21_so
    d0_21_d <= fdin[21]
    dout <= cat(
      d0_21_q, d0_20_q, d0_19_q, d0_18_q, d0_17_q, d0_16_q, d0_15_q, d0_14_q, d0_13_q, d0_12_q,
      d0_11_q, d0_10_q, d0_9_q, d0_8_q, d0_7_q, d0_6_q, d0_5_q, d0_4_q, d0_3_q, d0_2_q, d0_1_q,
      d0_0_q
    )
    sout <= cat(
      d0_21_so, d0_20_so, d0_19_so, d0_18_so, d0_17_so, d0_16_so, d0_15_so, d0_14_so, d0_13_so,
      d0_12_so, d0_11_so, d0_10_so, d0_9_so, d0_8_so, d0_7_so, d0_6_so, d0_5_so, d0_4_so, d0_3_so,
      d0_2_so, d0_1_so
    )
  end
end
