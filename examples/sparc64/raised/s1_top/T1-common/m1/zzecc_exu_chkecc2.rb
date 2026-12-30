# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: m1.behV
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

# T1-common/m1/m1.V:370 (fixed configuration)
class ZzeccExuChkecc2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "zzecc_exu_chkecc2"
  end

  output :q, width: 7
  output :ce
  output :ue
  output :ne
  input :d, width: 64
  input :p, width: 8
  input :vld

  wire :parity
  wire :q_0_0
  wire :q_1_1
  wire :q_2_2
  wire :q_3_3
  wire :q_4_4
  wire :q_5_5
  wire :q_6_6

  behavior do
    ce <= (vld & parity)
    ue <= ((vld & (~parity)) & ((((((q_6_6 | q_5_5) | q_4_4) | q_3_3) | q_2_2) | q_1_1) | q_0_0))
    ne <= ((~vld) | (~(((((((parity | q_6_6) | q_5_5) | q_4_4) | q_3_3) | q_2_2) | q_1_1) | q_0_0)))
    _parity_1 = (((((((((((d[0] ^ d[1]) ^ d[2]) ^ d[3]) ^ d[4]) ^ d[5]) ^ d[6]) ^ d[7]) ^ d[8]) ^ d[9]) ^ d[10]) ^ d[11])
    _parity_2 = (((((((((_parity_1 ^ d[12]) ^ d[13]) ^ d[14]) ^ d[15]) ^ d[16]) ^ d[17]) ^ d[18]) ^ d[19]) ^ d[20])
    _parity_3 = (((((((((_parity_2 ^ d[21]) ^ d[22]) ^ d[23]) ^ d[24]) ^ d[25]) ^ d[26]) ^ d[27]) ^ d[28]) ^ d[29])
    _parity_4 = (((((((((_parity_3 ^ d[30]) ^ d[31]) ^ d[32]) ^ d[33]) ^ d[34]) ^ d[35]) ^ d[36]) ^ d[37]) ^ d[38])
    _parity_5 = (((((((((_parity_4 ^ d[39]) ^ d[40]) ^ d[41]) ^ d[42]) ^ d[43]) ^ d[44]) ^ d[45]) ^ d[46]) ^ d[47])
    _parity_6 = (((((((((_parity_5 ^ d[48]) ^ d[49]) ^ d[50]) ^ d[51]) ^ d[52]) ^ d[53]) ^ d[54]) ^ d[55]) ^ d[56])
    _parity_7 = (((((((((_parity_6 ^ d[57]) ^ d[58]) ^ d[59]) ^ d[60]) ^ d[61]) ^ d[62]) ^ d[63]) ^ p[0]) ^ p[1])
    parity <= ((((((_parity_7 ^ p[2]) ^ p[3]) ^ p[4]) ^ p[5]) ^ p[6]) ^ p[7])
    _q_0_0_8 = ((((((((((d[0] ^ d[1]) ^ d[3]) ^ d[4]) ^ d[6]) ^ d[8]) ^ d[10]) ^ d[11]) ^ d[13]) ^ d[15]) ^ d[17])
    _q_0_0_9 = (((((((((_q_0_0_8 ^ d[19]) ^ d[21]) ^ d[23]) ^ d[25]) ^ d[26]) ^ d[28]) ^ d[30]) ^ d[32]) ^ d[34])
    _q_0_0_10 = (((((((((_q_0_0_9 ^ d[36]) ^ d[38]) ^ d[40]) ^ d[42]) ^ d[44]) ^ d[46]) ^ d[48]) ^ d[50]) ^ d[52])
    q_0_0 <= (((((((_q_0_0_10 ^ d[54]) ^ d[56]) ^ d[57]) ^ d[59]) ^ d[61]) ^ d[63]) ^ p[0])
    _q_1_1_11 = ((((((((((d[0] ^ d[2]) ^ d[3]) ^ d[5]) ^ d[6]) ^ d[9]) ^ d[10]) ^ d[12]) ^ d[13]) ^ d[16]) ^ d[17])
    _q_1_1_12 = (((((((((_q_1_1_11 ^ d[20]) ^ d[21]) ^ d[24]) ^ d[25]) ^ d[27]) ^ d[28]) ^ d[31]) ^ d[32]) ^ d[35])
    _q_1_1_13 = (((((((((_q_1_1_12 ^ d[36]) ^ d[39]) ^ d[40]) ^ d[43]) ^ d[44]) ^ d[47]) ^ d[48]) ^ d[51]) ^ d[52])
    q_1_1 <= (((((((_q_1_1_13 ^ d[55]) ^ d[56]) ^ d[58]) ^ d[59]) ^ d[62]) ^ d[63]) ^ p[1])
    _q_2_2_14 = ((((((((((d[1] ^ d[2]) ^ d[3]) ^ d[7]) ^ d[8]) ^ d[9]) ^ d[10]) ^ d[14]) ^ d[15]) ^ d[16]) ^ d[17])
    _q_2_2_15 = (((((((((_q_2_2_14 ^ d[22]) ^ d[23]) ^ d[24]) ^ d[25]) ^ d[29]) ^ d[30]) ^ d[31]) ^ d[32]) ^ d[37])
    _q_2_2_16 = (((((((((_q_2_2_15 ^ d[38]) ^ d[39]) ^ d[40]) ^ d[45]) ^ d[46]) ^ d[47]) ^ d[48]) ^ d[53]) ^ d[54])
    q_2_2 <= (((((((_q_2_2_16 ^ d[55]) ^ d[56]) ^ d[60]) ^ d[61]) ^ d[62]) ^ d[63]) ^ p[2])
    _q_3_3_17 = ((((((((((d[4] ^ d[5]) ^ d[6]) ^ d[7]) ^ d[8]) ^ d[9]) ^ d[10]) ^ d[18]) ^ d[19]) ^ d[20]) ^ d[21])
    _q_3_3_18 = (((((((((_q_3_3_17 ^ d[22]) ^ d[23]) ^ d[24]) ^ d[25]) ^ d[33]) ^ d[34]) ^ d[35]) ^ d[36]) ^ d[37])
    _q_3_3_19 = (((((((((_q_3_3_18 ^ d[38]) ^ d[39]) ^ d[40]) ^ d[49]) ^ d[50]) ^ d[51]) ^ d[52]) ^ d[53]) ^ d[54])
    q_3_3 <= (((_q_3_3_19 ^ d[55]) ^ d[56]) ^ p[3])
    _q_4_4_20 = ((((((((((d[11] ^ d[12]) ^ d[13]) ^ d[14]) ^ d[15]) ^ d[16]) ^ d[17]) ^ d[18]) ^ d[19]) ^ d[20]) ^ d[21])
    _q_4_4_21 = (((((((((_q_4_4_20 ^ d[22]) ^ d[23]) ^ d[24]) ^ d[25]) ^ d[41]) ^ d[42]) ^ d[43]) ^ d[44]) ^ d[45])
    _q_4_4_22 = (((((((((_q_4_4_21 ^ d[46]) ^ d[47]) ^ d[48]) ^ d[49]) ^ d[50]) ^ d[51]) ^ d[52]) ^ d[53]) ^ d[54])
    q_4_4 <= (((_q_4_4_22 ^ d[55]) ^ d[56]) ^ p[4])
    _q_5_5_23 = ((((((((((d[26] ^ d[27]) ^ d[28]) ^ d[29]) ^ d[30]) ^ d[31]) ^ d[32]) ^ d[33]) ^ d[34]) ^ d[35]) ^ d[36])
    _q_5_5_24 = (((((((((_q_5_5_23 ^ d[37]) ^ d[38]) ^ d[39]) ^ d[40]) ^ d[41]) ^ d[42]) ^ d[43]) ^ d[44]) ^ d[45])
    _q_5_5_25 = (((((((((_q_5_5_24 ^ d[46]) ^ d[47]) ^ d[48]) ^ d[49]) ^ d[50]) ^ d[51]) ^ d[52]) ^ d[53]) ^ d[54])
    q_5_5 <= (((_q_5_5_25 ^ d[55]) ^ d[56]) ^ p[5])
    q_6_6 <= (((((((d[57] ^ d[58]) ^ d[59]) ^ d[60]) ^ d[61]) ^ d[62]) ^ d[63]) ^ p[6])
    q <= cat(q_6_6, q_5_5, q_4_4, q_3_3, q_2_2, q_1_1, q_0_0)
  end
end
