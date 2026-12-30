# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: tlu_prencoder16.v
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

# design/sys/iop/sparc/tlu/rtl/tlu_prencoder16.v:39 (fixed configuration)
class TluPrencoder16 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_prencoder16"
  end

  input :din, width: 15
  output :dout, width: 4

  wire :onehot, width: 15
  wire :onehot_0_0
  wire :onehot_1_1
  wire :onehot_2_2
  wire :onehot_3_3
  wire :onehot_4_4
  wire :onehot_5_5
  wire :onehot_6_6
  wire :onehot_7_7
  wire :onehot_8_8
  wire :onehot_9_9
  wire :onehot_10_10
  wire :onehot_11_11
  wire :onehot_12_12
  wire :onehot_13_13
  wire :onehot_14_14
  wire :dout_0_0
  wire :dout_1_1
  wire :dout_2_2
  wire :dout_3_3

  behavior do
    onehot_0_0 <= (din[0] & (~reduce_or(din[14..1])))
    onehot_1_1 <= (din[1] & (~reduce_or(din[14..2])))
    onehot_2_2 <= (din[2] & (~reduce_or(din[14..3])))
    onehot_3_3 <= (din[3] & (~reduce_or(din[14..4])))
    onehot_4_4 <= (din[4] & (~reduce_or(din[14..5])))
    onehot_5_5 <= (din[5] & (~reduce_or(din[14..6])))
    onehot_6_6 <= (din[6] & (~reduce_or(din[14..7])))
    onehot_7_7 <= (din[7] & (~reduce_or(din[14..8])))
    onehot_8_8 <= (din[8] & (~reduce_or(din[14..9])))
    onehot_9_9 <= (din[9] & (~reduce_or(din[14..10])))
    onehot_10_10 <= (din[10] & (~reduce_or(din[14..11])))
    onehot_11_11 <= (din[11] & (~reduce_or(din[14..12])))
    onehot_12_12 <= (din[12] & (~reduce_or(din[14..13])))
    onehot_13_13 <= (din[13] & (~din[14]))
    onehot_14_14 <= din[14]
    onehot <= cat(
      onehot_14_14, onehot_13_13, onehot_12_12, onehot_11_11, onehot_10_10, onehot_9_9, onehot_8_8,
      onehot_7_7, onehot_6_6, onehot_5_5, onehot_4_4, onehot_3_3, onehot_2_2, onehot_1_1, onehot_0_0
    )
    _dout_0_0_1 = ((((((onehot_0_0 | onehot_2_2) | onehot_4_4) | onehot_6_6) | onehot_8_8) | onehot_10_10) | onehot_12_12)
    dout_0_0 <= (_dout_0_0_1 | onehot_14_14)
    _dout_1_1_2 = ((reduce_or(cat(onehot_2_2, onehot_1_1)) | reduce_or(cat(onehot_6_6, onehot_5_5))) | reduce_or(cat(onehot_10_10, onehot_9_9)))
    dout_1_1 <= (_dout_1_1_2 | reduce_or(cat(onehot_14_14, onehot_13_13)))
    dout_2_2 <= (reduce_or(cat(onehot_6_6, onehot_5_5, onehot_4_4, onehot_3_3)) | reduce_or(cat(onehot_14_14, onehot_13_13, onehot_12_12, onehot_11_11)))
    _dout_3_3_3 = cat(
      onehot_14_14, onehot_13_13, onehot_12_12, onehot_11_11, onehot_10_10, onehot_9_9, onehot_8_8,
      onehot_7_7
    )
    dout_3_3 <= reduce_or(_dout_3_3_3)
    dout <= cat(dout_3_3, dout_2_2, dout_1_1, dout_0_0)
  end
end
