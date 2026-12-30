# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_jid_to_yid_pool.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_jid_to_yid_pool.v:36 (fixed configuration)
class JbiJidToYidPool < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_jid_to_yid_pool"
  end

  output :jid_is_avail
  output :jid, width: 4
  output :trans_valid0
  output :trans_valid1
  input :remove
  input :add0
  input :add_jid0, width: 4
  input :add1
  input :add_jid1, width: 4
  input :trans_jid0, width: 4
  input :trans_jid1, width: 4
  input :clk
  input :rst_l

  wire :last_avail_jid_en
  wire :next_last_avail_jid, width: 4
  wire :last_avail_jid, width: 4
  wire :used_jids, width: 16
  wire :next_used_jids, width: 16
  wire :used_jids_en, width: 16
  wire :next_used_jids_clr, width: 16
  wire :next_used_jids_set, width: 16
  wire :unused_jids, width: 16
  wire :unused_jids_reordered, width: 16
  wire :avail_jids_reordered, width: 16
  wire :decoded_jid, width: 16
  wire :used_jids_reg00_din
  wire :used_jids_reg00_en
  wire :used_jids_reg00_q
  wire :used_jids_reg01_din
  wire :used_jids_reg01_en
  wire :used_jids_reg01_q
  wire :used_jids_reg02_din
  wire :used_jids_reg02_en
  wire :used_jids_reg02_q
  wire :used_jids_reg03_din
  wire :used_jids_reg03_en
  wire :used_jids_reg03_q
  wire :used_jids_reg04_din
  wire :used_jids_reg04_en
  wire :used_jids_reg04_q
  wire :used_jids_reg05_din
  wire :used_jids_reg05_en
  wire :used_jids_reg05_q
  wire :used_jids_reg06_din
  wire :used_jids_reg06_en
  wire :used_jids_reg06_q
  wire :used_jids_reg07_din
  wire :used_jids_reg07_en
  wire :used_jids_reg07_q
  wire :used_jids_reg08_din
  wire :used_jids_reg08_en
  wire :used_jids_reg08_q
  wire :used_jids_reg09_din
  wire :used_jids_reg09_en
  wire :used_jids_reg09_q
  wire :used_jids_reg10_din
  wire :used_jids_reg10_en
  wire :used_jids_reg10_q
  wire :used_jids_reg11_din
  wire :used_jids_reg11_en
  wire :used_jids_reg11_q
  wire :used_jids_reg12_din
  wire :used_jids_reg12_en
  wire :used_jids_reg12_q
  wire :used_jids_reg13_din
  wire :used_jids_reg13_en
  wire :used_jids_reg13_q
  wire :used_jids_reg14_din
  wire :used_jids_reg14_en
  wire :used_jids_reg14_q
  wire :used_jids_reg15_din
  wire :used_jids_reg15_en
  wire :used_jids_reg15_q
  wire :next_used_jids_clr_0_0
  wire :next_used_jids_clr_1_1
  wire :next_used_jids_clr_2_2
  wire :next_used_jids_clr_3_3
  wire :next_used_jids_clr_4_4
  wire :next_used_jids_clr_5_5
  wire :next_used_jids_clr_6_6
  wire :next_used_jids_clr_7_7
  wire :next_used_jids_clr_8_8
  wire :next_used_jids_clr_9_9
  wire :next_used_jids_clr_10_10
  wire :next_used_jids_clr_11_11
  wire :next_used_jids_clr_12_12
  wire :next_used_jids_clr_13_13
  wire :next_used_jids_clr_14_14
  wire :next_used_jids_clr_15_15
  wire :next_used_jids_set_0_0
  wire :next_used_jids_set_1_1
  wire :next_used_jids_set_2_2
  wire :next_used_jids_set_3_3
  wire :next_used_jids_set_4_4
  wire :next_used_jids_set_5_5
  wire :next_used_jids_set_6_6
  wire :next_used_jids_set_7_7
  wire :next_used_jids_set_8_8
  wire :next_used_jids_set_9_9
  wire :next_used_jids_set_10_10
  wire :next_used_jids_set_11_11
  wire :next_used_jids_set_12_12
  wire :next_used_jids_set_13_13
  wire :next_used_jids_set_14_14
  wire :next_used_jids_set_15_15

  instance :used_jids_reg00, DffrleNs28, SIZE: 1
  port :used_jids_reg00_din => [:used_jids_reg00, :din]
  port :rst_l => [:used_jids_reg00, :rst_l]
  port :used_jids_reg00_en => [:used_jids_reg00, :en]
  port :clk => [:used_jids_reg00, :clk]
  port [:used_jids_reg00, :q] => :used_jids_reg00_q

  instance :used_jids_reg01, DffrleNs28, SIZE: 1
  port :used_jids_reg01_din => [:used_jids_reg01, :din]
  port :rst_l => [:used_jids_reg01, :rst_l]
  port :used_jids_reg01_en => [:used_jids_reg01, :en]
  port :clk => [:used_jids_reg01, :clk]
  port [:used_jids_reg01, :q] => :used_jids_reg01_q

  instance :used_jids_reg02, DffrleNs28, SIZE: 1
  port :used_jids_reg02_din => [:used_jids_reg02, :din]
  port :rst_l => [:used_jids_reg02, :rst_l]
  port :used_jids_reg02_en => [:used_jids_reg02, :en]
  port :clk => [:used_jids_reg02, :clk]
  port [:used_jids_reg02, :q] => :used_jids_reg02_q

  instance :used_jids_reg03, DffrleNs28, SIZE: 1
  port :used_jids_reg03_din => [:used_jids_reg03, :din]
  port :rst_l => [:used_jids_reg03, :rst_l]
  port :used_jids_reg03_en => [:used_jids_reg03, :en]
  port :clk => [:used_jids_reg03, :clk]
  port [:used_jids_reg03, :q] => :used_jids_reg03_q

  instance :used_jids_reg04, DffrleNs28, SIZE: 1
  port :used_jids_reg04_din => [:used_jids_reg04, :din]
  port :rst_l => [:used_jids_reg04, :rst_l]
  port :used_jids_reg04_en => [:used_jids_reg04, :en]
  port :clk => [:used_jids_reg04, :clk]
  port [:used_jids_reg04, :q] => :used_jids_reg04_q

  instance :used_jids_reg05, DffrleNs28, SIZE: 1
  port :used_jids_reg05_din => [:used_jids_reg05, :din]
  port :rst_l => [:used_jids_reg05, :rst_l]
  port :used_jids_reg05_en => [:used_jids_reg05, :en]
  port :clk => [:used_jids_reg05, :clk]
  port [:used_jids_reg05, :q] => :used_jids_reg05_q

  instance :used_jids_reg06, DffrleNs28, SIZE: 1
  port :used_jids_reg06_din => [:used_jids_reg06, :din]
  port :rst_l => [:used_jids_reg06, :rst_l]
  port :used_jids_reg06_en => [:used_jids_reg06, :en]
  port :clk => [:used_jids_reg06, :clk]
  port [:used_jids_reg06, :q] => :used_jids_reg06_q

  instance :used_jids_reg07, DffrleNs28, SIZE: 1
  port :used_jids_reg07_din => [:used_jids_reg07, :din]
  port :rst_l => [:used_jids_reg07, :rst_l]
  port :used_jids_reg07_en => [:used_jids_reg07, :en]
  port :clk => [:used_jids_reg07, :clk]
  port [:used_jids_reg07, :q] => :used_jids_reg07_q

  instance :used_jids_reg08, DffrleNs28, SIZE: 1
  port :used_jids_reg08_din => [:used_jids_reg08, :din]
  port :rst_l => [:used_jids_reg08, :rst_l]
  port :used_jids_reg08_en => [:used_jids_reg08, :en]
  port :clk => [:used_jids_reg08, :clk]
  port [:used_jids_reg08, :q] => :used_jids_reg08_q

  instance :used_jids_reg09, DffrleNs28, SIZE: 1
  port :used_jids_reg09_din => [:used_jids_reg09, :din]
  port :rst_l => [:used_jids_reg09, :rst_l]
  port :used_jids_reg09_en => [:used_jids_reg09, :en]
  port :clk => [:used_jids_reg09, :clk]
  port [:used_jids_reg09, :q] => :used_jids_reg09_q

  instance :used_jids_reg10, DffrleNs28, SIZE: 1
  port :used_jids_reg10_din => [:used_jids_reg10, :din]
  port :rst_l => [:used_jids_reg10, :rst_l]
  port :used_jids_reg10_en => [:used_jids_reg10, :en]
  port :clk => [:used_jids_reg10, :clk]
  port [:used_jids_reg10, :q] => :used_jids_reg10_q

  instance :used_jids_reg11, DffrleNs28, SIZE: 1
  port :used_jids_reg11_din => [:used_jids_reg11, :din]
  port :rst_l => [:used_jids_reg11, :rst_l]
  port :used_jids_reg11_en => [:used_jids_reg11, :en]
  port :clk => [:used_jids_reg11, :clk]
  port [:used_jids_reg11, :q] => :used_jids_reg11_q

  instance :used_jids_reg12, DffrleNs28, SIZE: 1
  port :used_jids_reg12_din => [:used_jids_reg12, :din]
  port :rst_l => [:used_jids_reg12, :rst_l]
  port :used_jids_reg12_en => [:used_jids_reg12, :en]
  port :clk => [:used_jids_reg12, :clk]
  port [:used_jids_reg12, :q] => :used_jids_reg12_q

  instance :used_jids_reg13, DffrleNs28, SIZE: 1
  port :used_jids_reg13_din => [:used_jids_reg13, :din]
  port :rst_l => [:used_jids_reg13, :rst_l]
  port :used_jids_reg13_en => [:used_jids_reg13, :en]
  port :clk => [:used_jids_reg13, :clk]
  port [:used_jids_reg13, :q] => :used_jids_reg13_q

  instance :used_jids_reg14, DffrleNs28, SIZE: 1
  port :used_jids_reg14_din => [:used_jids_reg14, :din]
  port :rst_l => [:used_jids_reg14, :rst_l]
  port :used_jids_reg14_en => [:used_jids_reg14, :en]
  port :clk => [:used_jids_reg14, :clk]
  port [:used_jids_reg14, :q] => :used_jids_reg14_q

  instance :used_jids_reg15, DffrleNs28, SIZE: 1
  port :used_jids_reg15_din => [:used_jids_reg15, :din]
  port :rst_l => [:used_jids_reg15, :rst_l]
  port :used_jids_reg15_en => [:used_jids_reg15, :en]
  port :clk => [:used_jids_reg15, :clk]
  port [:used_jids_reg15, :q] => :used_jids_reg15_q

  instance :last_avail_jid_reg, DffrleNs50, SIZE: 4
  port :next_last_avail_jid => [:last_avail_jid_reg, :din]
  port :rst_l => [:last_avail_jid_reg, :rst_l]
  port :last_avail_jid_en => [:last_avail_jid_reg, :en]
  port :clk => [:last_avail_jid_reg, :clk]
  port [:last_avail_jid_reg, :q] => :last_avail_jid

  behavior do
    used_jids_en <= (next_used_jids_set | next_used_jids_clr)
    next_used_jids <= next_used_jids_set
    trans_valid0 <= case_expr(trans_jid0, {
      0 => used_jids_reg00_q,
      1 => used_jids_reg01_q,
      2 => used_jids_reg02_q,
      3 => used_jids_reg03_q,
      4 => used_jids_reg04_q,
      5 => used_jids_reg05_q,
      6 => used_jids_reg06_q,
      7 => used_jids_reg07_q,
      8 => used_jids_reg08_q,
      9 => used_jids_reg09_q,
      10 => used_jids_reg10_q,
      11 => used_jids_reg11_q,
      12 => used_jids_reg12_q,
      13 => used_jids_reg13_q,
      14 => used_jids_reg14_q
    }, default: used_jids_reg15_q, width: 1)
    trans_valid1 <= case_expr(trans_jid1, {
      0 => used_jids_reg00_q,
      1 => used_jids_reg01_q,
      2 => used_jids_reg02_q,
      3 => used_jids_reg03_q,
      4 => used_jids_reg04_q,
      5 => used_jids_reg05_q,
      6 => used_jids_reg06_q,
      7 => used_jids_reg07_q,
      8 => used_jids_reg08_q,
      9 => used_jids_reg09_q,
      10 => used_jids_reg10_q,
      11 => used_jids_reg11_q,
      12 => used_jids_reg12_q,
      13 => used_jids_reg13_q,
      14 => used_jids_reg14_q
    }, default: used_jids_reg15_q, width: 1)
    jid_is_avail <= (used_jids != lit(0xffff, width: 16))
    next_last_avail_jid <= jid
    last_avail_jid_en <= remove
    unused_jids <= (~used_jids)
    _unused_jids_reordered_1 = mux((last_avail_jid == lit(15, width: 4)), cat(unused_jids[14..0], unused_jids[15]), lit(0, width: 16))
    _unused_jids_reordered_2 = (mux((last_avail_jid == lit(0, width: 4)), unused_jids, lit(0, width: 16)) | _unused_jids_reordered_1)
    _unused_jids_reordered_3 = mux((last_avail_jid == lit(14, width: 4)), cat(unused_jids[13..0], unused_jids[15..14]), lit(0, width: 16))
    _unused_jids_reordered_4 = mux((last_avail_jid == lit(13, width: 4)), cat(unused_jids[12..0], unused_jids[15..13]), lit(0, width: 16))
    _unused_jids_reordered_5 = mux((last_avail_jid == lit(12, width: 4)), cat(unused_jids[11..0], unused_jids[15..12]), lit(0, width: 16))
    _unused_jids_reordered_6 = (((_unused_jids_reordered_2 | _unused_jids_reordered_3) | _unused_jids_reordered_4) | _unused_jids_reordered_5)
    _unused_jids_reordered_7 = mux((last_avail_jid == lit(11, width: 4)), cat(unused_jids[10..0], unused_jids[15..11]), lit(0, width: 16))
    _unused_jids_reordered_8 = mux((last_avail_jid == lit(10, width: 4)), cat(unused_jids[9..0], unused_jids[15..10]), lit(0, width: 16))
    _unused_jids_reordered_9 = mux((last_avail_jid == lit(9, width: 4)), cat(unused_jids[8..0], unused_jids[15..9]), lit(0, width: 16))
    _unused_jids_reordered_10 = (((_unused_jids_reordered_6 | _unused_jids_reordered_7) | _unused_jids_reordered_8) | _unused_jids_reordered_9)
    _unused_jids_reordered_11 = mux((last_avail_jid == lit(8, width: 4)), cat(unused_jids[7..0], unused_jids[15..8]), lit(0, width: 16))
    _unused_jids_reordered_12 = mux((last_avail_jid == lit(7, width: 4)), cat(unused_jids[6..0], unused_jids[15..7]), lit(0, width: 16))
    _unused_jids_reordered_13 = mux((last_avail_jid == lit(6, width: 4)), cat(unused_jids[5..0], unused_jids[15..6]), lit(0, width: 16))
    _unused_jids_reordered_14 = (((_unused_jids_reordered_10 | _unused_jids_reordered_11) | _unused_jids_reordered_12) | _unused_jids_reordered_13)
    _unused_jids_reordered_15 = mux((last_avail_jid == lit(5, width: 4)), cat(unused_jids[4..0], unused_jids[15..5]), lit(0, width: 16))
    _unused_jids_reordered_16 = mux((last_avail_jid == lit(4, width: 4)), cat(unused_jids[3..0], unused_jids[15..4]), lit(0, width: 16))
    _unused_jids_reordered_17 = mux((last_avail_jid == lit(3, width: 4)), cat(unused_jids[2..0], unused_jids[15..3]), lit(0, width: 16))
    _unused_jids_reordered_18 = (((_unused_jids_reordered_14 | _unused_jids_reordered_15) | _unused_jids_reordered_16) | _unused_jids_reordered_17)
    _unused_jids_reordered_19 = mux((last_avail_jid == lit(2, width: 4)), cat(unused_jids[1..0], unused_jids[15..2]), lit(0, width: 16))
    _unused_jids_reordered_20 = mux((last_avail_jid == lit(1, width: 4)), cat(unused_jids[0], unused_jids[15..1]), lit(0, width: 16))
    unused_jids_reordered <= ((_unused_jids_reordered_18 | _unused_jids_reordered_19) | _unused_jids_reordered_20)
    avail_jids_reordered <= cat(
      unused_jids_reordered[15],
      (unused_jids_reordered[14] & (~reduce_or(unused_jids_reordered[15]))),
      (unused_jids_reordered[13] & (~reduce_or(unused_jids_reordered[15..14]))),
      (unused_jids_reordered[12] & (~reduce_or(unused_jids_reordered[15..13]))),
      (unused_jids_reordered[11] & (~reduce_or(unused_jids_reordered[15..12]))),
      (unused_jids_reordered[10] & (~reduce_or(unused_jids_reordered[15..11]))),
      (unused_jids_reordered[9] & (~reduce_or(unused_jids_reordered[15..10]))),
      (unused_jids_reordered[8] & (~reduce_or(unused_jids_reordered[15..9]))),
      (unused_jids_reordered[7] & (~reduce_or(unused_jids_reordered[15..8]))),
      (unused_jids_reordered[6] & (~reduce_or(unused_jids_reordered[15..7]))),
      (unused_jids_reordered[5] & (~reduce_or(unused_jids_reordered[15..6]))),
      (unused_jids_reordered[4] & (~reduce_or(unused_jids_reordered[15..5]))),
      (unused_jids_reordered[3] & (~reduce_or(unused_jids_reordered[15..4]))),
      (unused_jids_reordered[2] & (~reduce_or(unused_jids_reordered[15..3]))),
      (unused_jids_reordered[1] & (~reduce_or(unused_jids_reordered[15..2]))),
      (unused_jids_reordered[0] & (~reduce_or(unused_jids_reordered[15..1])))
    )
    _decoded_jid_21 = mux((last_avail_jid == lit(15, width: 4)), cat(avail_jids_reordered[0], avail_jids_reordered[15..1]), lit(0, width: 16))
    _decoded_jid_22 = (mux((last_avail_jid == lit(0, width: 4)), avail_jids_reordered, lit(0, width: 16)) | _decoded_jid_21)
    _decoded_jid_23 = mux((last_avail_jid == lit(14, width: 4)), cat(avail_jids_reordered[1..0], avail_jids_reordered[15..2]), lit(0, width: 16))
    _decoded_jid_24 = mux((last_avail_jid == lit(13, width: 4)), cat(avail_jids_reordered[2..0], avail_jids_reordered[15..3]), lit(0, width: 16))
    _decoded_jid_25 = mux((last_avail_jid == lit(12, width: 4)), cat(avail_jids_reordered[3..0], avail_jids_reordered[15..4]), lit(0, width: 16))
    _decoded_jid_26 = mux((last_avail_jid == lit(11, width: 4)), cat(avail_jids_reordered[4..0], avail_jids_reordered[15..5]), lit(0, width: 16))
    _decoded_jid_27 = mux((last_avail_jid == lit(10, width: 4)), cat(avail_jids_reordered[5..0], avail_jids_reordered[15..6]), lit(0, width: 16))
    _decoded_jid_28 = (((((_decoded_jid_22 | _decoded_jid_23) | _decoded_jid_24) | _decoded_jid_25) | _decoded_jid_26) | _decoded_jid_27)
    _decoded_jid_29 = mux((last_avail_jid == lit(9, width: 4)), cat(avail_jids_reordered[6..0], avail_jids_reordered[15..7]), lit(0, width: 16))
    _decoded_jid_30 = mux((last_avail_jid == lit(8, width: 4)), cat(avail_jids_reordered[7..0], avail_jids_reordered[15..8]), lit(0, width: 16))
    _decoded_jid_31 = mux((last_avail_jid == lit(7, width: 4)), cat(avail_jids_reordered[8..0], avail_jids_reordered[15..9]), lit(0, width: 16))
    _decoded_jid_32 = mux((last_avail_jid == lit(6, width: 4)), cat(avail_jids_reordered[9..0], avail_jids_reordered[15..10]), lit(0, width: 16))
    _decoded_jid_33 = mux((last_avail_jid == lit(5, width: 4)), cat(avail_jids_reordered[10..0], avail_jids_reordered[15..11]), lit(0, width: 16))
    _decoded_jid_34 = (((((_decoded_jid_28 | _decoded_jid_29) | _decoded_jid_30) | _decoded_jid_31) | _decoded_jid_32) | _decoded_jid_33)
    _decoded_jid_35 = mux((last_avail_jid == lit(4, width: 4)), cat(avail_jids_reordered[11..0], avail_jids_reordered[15..12]), lit(0, width: 16))
    _decoded_jid_36 = mux((last_avail_jid == lit(3, width: 4)), cat(avail_jids_reordered[12..0], avail_jids_reordered[15..13]), lit(0, width: 16))
    _decoded_jid_37 = mux((last_avail_jid == lit(2, width: 4)), cat(avail_jids_reordered[13..0], avail_jids_reordered[15..14]), lit(0, width: 16))
    _decoded_jid_38 = mux((last_avail_jid == lit(1, width: 4)), cat(avail_jids_reordered[14..0], avail_jids_reordered[15]), lit(0, width: 16))
    decoded_jid <= ((((_decoded_jid_34 | _decoded_jid_35) | _decoded_jid_36) | _decoded_jid_37) | _decoded_jid_38)
    _jid_39 = mux((lit(1, width: 1) == decoded_jid[2]), lit(2, width: 4), mux((lit(1, width: 1) == decoded_jid[1]), lit(1, width: 4), lit(0, width: 4)))
    _jid_40 = mux((lit(1, width: 1) == decoded_jid[4]), lit(4, width: 4), mux((lit(1, width: 1) == decoded_jid[3]), lit(3, width: 4), _jid_39))
    _jid_41 = mux((lit(1, width: 1) == decoded_jid[6]), lit(6, width: 4), mux((lit(1, width: 1) == decoded_jid[5]), lit(5, width: 4), _jid_40))
    _jid_42 = mux((lit(1, width: 1) == decoded_jid[8]), lit(8, width: 4), mux((lit(1, width: 1) == decoded_jid[7]), lit(7, width: 4), _jid_41))
    _jid_43 = mux((lit(1, width: 1) == decoded_jid[10]), lit(10, width: 4), mux((lit(1, width: 1) == decoded_jid[9]), lit(9, width: 4), _jid_42))
    _jid_44 = mux((lit(1, width: 1) == decoded_jid[12]), lit(12, width: 4), mux((lit(1, width: 1) == decoded_jid[11]), lit(11, width: 4), _jid_43))
    _jid_45 = mux((lit(1, width: 1) == decoded_jid[14]), lit(14, width: 4), mux((lit(1, width: 1) == decoded_jid[13]), lit(13, width: 4), _jid_44))
    jid <= mux((lit(1, width: 1) == decoded_jid[15]), lit(15, width: 4), _jid_45)
    used_jids_reg00_din <= next_used_jids[0]
    used_jids_reg00_en <= used_jids_en[0]
    used_jids_reg01_din <= next_used_jids[1]
    used_jids_reg01_en <= used_jids_en[1]
    used_jids_reg02_din <= next_used_jids[2]
    used_jids_reg02_en <= used_jids_en[2]
    used_jids_reg03_din <= next_used_jids[3]
    used_jids_reg03_en <= used_jids_en[3]
    used_jids_reg04_din <= next_used_jids[4]
    used_jids_reg04_en <= used_jids_en[4]
    used_jids_reg05_din <= next_used_jids[5]
    used_jids_reg05_en <= used_jids_en[5]
    used_jids_reg06_din <= next_used_jids[6]
    used_jids_reg06_en <= used_jids_en[6]
    used_jids_reg07_din <= next_used_jids[7]
    used_jids_reg07_en <= used_jids_en[7]
    used_jids_reg08_din <= next_used_jids[8]
    used_jids_reg08_en <= used_jids_en[8]
    used_jids_reg09_din <= next_used_jids[9]
    used_jids_reg09_en <= used_jids_en[9]
    used_jids_reg10_din <= next_used_jids[10]
    used_jids_reg10_en <= used_jids_en[10]
    used_jids_reg11_din <= next_used_jids[11]
    used_jids_reg11_en <= used_jids_en[11]
    used_jids_reg12_din <= next_used_jids[12]
    used_jids_reg12_en <= used_jids_en[12]
    used_jids_reg13_din <= next_used_jids[13]
    used_jids_reg13_en <= used_jids_en[13]
    used_jids_reg14_din <= next_used_jids[14]
    used_jids_reg14_en <= used_jids_en[14]
    used_jids_reg15_din <= next_used_jids[15]
    used_jids_reg15_en <= used_jids_en[15]
    next_used_jids_clr_0_0 <= ((add0 & (add_jid0 == lit(0, width: 4))) | (add1 & (add_jid1 == lit(0, width: 4))))
    next_used_jids_clr_1_1 <= ((add0 & (add_jid0 == lit(1, width: 4))) | (add1 & (add_jid1 == lit(1, width: 4))))
    next_used_jids_clr_2_2 <= ((add0 & (add_jid0 == lit(2, width: 4))) | (add1 & (add_jid1 == lit(2, width: 4))))
    next_used_jids_clr_3_3 <= ((add0 & (add_jid0 == lit(3, width: 4))) | (add1 & (add_jid1 == lit(3, width: 4))))
    next_used_jids_clr_4_4 <= ((add0 & (add_jid0 == lit(4, width: 4))) | (add1 & (add_jid1 == lit(4, width: 4))))
    next_used_jids_clr_5_5 <= ((add0 & (add_jid0 == lit(5, width: 4))) | (add1 & (add_jid1 == lit(5, width: 4))))
    next_used_jids_clr_6_6 <= ((add0 & (add_jid0 == lit(6, width: 4))) | (add1 & (add_jid1 == lit(6, width: 4))))
    next_used_jids_clr_7_7 <= ((add0 & (add_jid0 == lit(7, width: 4))) | (add1 & (add_jid1 == lit(7, width: 4))))
    next_used_jids_clr_8_8 <= ((add0 & (add_jid0 == lit(8, width: 4))) | (add1 & (add_jid1 == lit(8, width: 4))))
    next_used_jids_clr_9_9 <= ((add0 & (add_jid0 == lit(9, width: 4))) | (add1 & (add_jid1 == lit(9, width: 4))))
    next_used_jids_clr_10_10 <= ((add0 & (add_jid0 == lit(10, width: 4))) | (add1 & (add_jid1 == lit(10, width: 4))))
    next_used_jids_clr_11_11 <= ((add0 & (add_jid0 == lit(11, width: 4))) | (add1 & (add_jid1 == lit(11, width: 4))))
    next_used_jids_clr_12_12 <= ((add0 & (add_jid0 == lit(12, width: 4))) | (add1 & (add_jid1 == lit(12, width: 4))))
    next_used_jids_clr_13_13 <= ((add0 & (add_jid0 == lit(13, width: 4))) | (add1 & (add_jid1 == lit(13, width: 4))))
    next_used_jids_clr_14_14 <= ((add0 & (add_jid0 == lit(14, width: 4))) | (add1 & (add_jid1 == lit(14, width: 4))))
    next_used_jids_clr_15_15 <= ((add0 & (add_jid0 == lit(15, width: 4))) | (add1 & (add_jid1 == lit(15, width: 4))))
    next_used_jids_clr <= cat(
      next_used_jids_clr_15_15, next_used_jids_clr_14_14, next_used_jids_clr_13_13,
      next_used_jids_clr_12_12, next_used_jids_clr_11_11, next_used_jids_clr_10_10,
      next_used_jids_clr_9_9, next_used_jids_clr_8_8, next_used_jids_clr_7_7, next_used_jids_clr_6_6,
      next_used_jids_clr_5_5, next_used_jids_clr_4_4, next_used_jids_clr_3_3, next_used_jids_clr_2_2,
      next_used_jids_clr_1_1, next_used_jids_clr_0_0
    )
    next_used_jids_set_0_0 <= (remove & (jid == lit(0, width: 4)))
    next_used_jids_set_1_1 <= (remove & (jid == lit(1, width: 4)))
    next_used_jids_set_2_2 <= (remove & (jid == lit(2, width: 4)))
    next_used_jids_set_3_3 <= (remove & (jid == lit(3, width: 4)))
    next_used_jids_set_4_4 <= (remove & (jid == lit(4, width: 4)))
    next_used_jids_set_5_5 <= (remove & (jid == lit(5, width: 4)))
    next_used_jids_set_6_6 <= (remove & (jid == lit(6, width: 4)))
    next_used_jids_set_7_7 <= (remove & (jid == lit(7, width: 4)))
    next_used_jids_set_8_8 <= (remove & (jid == lit(8, width: 4)))
    next_used_jids_set_9_9 <= (remove & (jid == lit(9, width: 4)))
    next_used_jids_set_10_10 <= (remove & (jid == lit(10, width: 4)))
    next_used_jids_set_11_11 <= (remove & (jid == lit(11, width: 4)))
    next_used_jids_set_12_12 <= (remove & (jid == lit(12, width: 4)))
    next_used_jids_set_13_13 <= (remove & (jid == lit(13, width: 4)))
    next_used_jids_set_14_14 <= (remove & (jid == lit(14, width: 4)))
    next_used_jids_set_15_15 <= (remove & (jid == lit(15, width: 4)))
    next_used_jids_set <= cat(
      next_used_jids_set_15_15, next_used_jids_set_14_14, next_used_jids_set_13_13,
      next_used_jids_set_12_12, next_used_jids_set_11_11, next_used_jids_set_10_10,
      next_used_jids_set_9_9, next_used_jids_set_8_8, next_used_jids_set_7_7, next_used_jids_set_6_6,
      next_used_jids_set_5_5, next_used_jids_set_4_4, next_used_jids_set_3_3, next_used_jids_set_2_2,
      next_used_jids_set_1_1, next_used_jids_set_0_0
    )
    used_jids <= cat(
      used_jids_reg15_q, used_jids_reg14_q, used_jids_reg13_q, used_jids_reg12_q, used_jids_reg11_q,
      used_jids_reg10_q, used_jids_reg09_q, used_jids_reg08_q, used_jids_reg07_q, used_jids_reg06_q,
      used_jids_reg05_q, used_jids_reg04_q, used_jids_reg03_q, used_jids_reg02_q, used_jids_reg01_q,
      used_jids_reg00_q
    )
  end
end
