# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_tlb_tl_64x59_cust.v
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

# libs/n2sram/tlbs/n2_tlb_tl_64x59_cust_l/n2_tlb_tl_64x59_cust/rtl/n2_tlb_tl_64x59_cust.v:3014 (fixed configuration)
class N2TlbTl64x59ReplIndex < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_tlb_tl_64x59_repl_index"
  end

  input :l1clk
  input :used, width: 64
  input :valid, width: 64
  output :tlb_replacement_index, width: 6

  wire :nu_or_nv, width: 64
  wire :used_and_valid, width: 64
  wire :enc4_00, width: 2
  wire :sel4_00_b
  wire :enc4_01, width: 2
  wire :sel4_01_b
  wire :enc4_02, width: 2
  wire :sel4_02_b
  wire :enc4_03, width: 2
  wire :sel4_03_b
  wire :enc4_04, width: 2
  wire :sel4_04_b
  wire :enc4_05, width: 2
  wire :sel4_05_b
  wire :enc4_06, width: 2
  wire :sel4_06_b
  wire :enc4_07, width: 2
  wire :sel4_07_b
  wire :enc4_08, width: 2
  wire :sel4_08_b
  wire :enc4_09, width: 2
  wire :sel4_09_b
  wire :enc4_10, width: 2
  wire :sel4_10_b
  wire :enc4_11, width: 2
  wire :sel4_11_b
  wire :enc4_12, width: 2
  wire :sel4_12_b
  wire :enc4_13, width: 2
  wire :sel4_13_b
  wire :enc4_14, width: 2
  wire :sel4_14_b
  wire :enc4_15, width: 2
  wire :sel4_15_b
  wire :enc8_00, width: 3
  wire :sel8_00_b
  wire :enc8_01, width: 3
  wire :sel8_01_b
  wire :enc8_02, width: 3
  wire :sel8_02_b
  wire :enc8_03, width: 3
  wire :sel8_03_b
  wire :enc8_04, width: 3
  wire :sel8_04_b
  wire :enc8_05, width: 3
  wire :sel8_05_b
  wire :enc8_06, width: 3
  wire :sel8_06_b
  wire :enc8_07, width: 3
  wire :sel8_07_b
  wire :enc16_0, width: 4
  wire :sel16_0_b
  wire :enc16_1, width: 4
  wire :sel16_1_b
  wire :enc16_2, width: 4
  wire :sel16_2_b
  wire :enc16_3, width: 4
  wire :sel16_3_b
  wire :unused
  wire :enc16_l_0, width: 4
  wire :enc16_l_1, width: 4
  wire :enc16_l_2, width: 4
  wire :enc16_l_3, width: 4
  wire :sel16_l_0_b
  wire :sel16_l_1_b
  wire :sel16_l_2_b
  wire :sel16_l_3_b_unused
  wire :enc32_0, width: 5
  wire :sel32_0_b
  wire :enc32_1, width: 5
  wire :enc64_0, width: 6
  wire :vss
  wire :vdd
  wire :enc16_lat_din, width: 20
  wire :enc16_lat_scan_in
  wire :enc16_lat_siclk
  wire :enc16_lat_soclk
  wire :enc16_lat_dout, width: 20
  wire :enc4_00_0_0
  wire :enc4_00_1_1
  wire :enc4_01_0_0
  wire :enc4_01_1_1
  wire :enc4_02_0_0
  wire :enc4_02_1_1
  wire :enc4_03_0_0
  wire :enc4_03_1_1
  wire :enc4_04_0_0
  wire :enc4_04_1_1
  wire :enc4_05_0_0
  wire :enc4_05_1_1
  wire :enc4_06_0_0
  wire :enc4_06_1_1
  wire :enc4_07_0_0
  wire :enc4_07_1_1
  wire :enc4_08_0_0
  wire :enc4_08_1_1
  wire :enc4_09_0_0
  wire :enc4_09_1_1
  wire :enc4_10_0_0
  wire :enc4_10_1_1
  wire :enc4_11_0_0
  wire :enc4_11_1_1
  wire :enc4_12_0_0
  wire :enc4_12_1_1
  wire :enc4_13_0_0
  wire :enc4_13_1_1
  wire :enc4_14_0_0
  wire :enc4_14_1_1
  wire :enc4_15_0_0
  wire :enc4_15_1_1
  wire :enc8_00_1_0, width: 2
  wire :enc8_01_1_0, width: 2
  wire :enc8_02_1_0, width: 2
  wire :enc8_03_1_0, width: 2
  wire :enc8_04_1_0, width: 2
  wire :enc8_05_1_0, width: 2
  wire :enc8_06_1_0, width: 2
  wire :enc8_07_1_0, width: 2
  wire :enc16_0_2_0, width: 3
  wire :enc16_1_2_0, width: 3
  wire :enc16_2_2_0, width: 3
  wire :enc16_3_2_0, width: 3
  wire :enc32_0_3_0, width: 4
  wire :enc32_1_3_0, width: 4
  wire :enc64_0_4_0, width: 5

  instance :enc16_lat, N2TlbTl64x59CustMsffCtlMacroWidth20
  port :enc16_lat_din => [:enc16_lat, :din]
  port :l1clk => [:enc16_lat, :l1clk]
  port :enc16_lat_scan_in => [:enc16_lat, :scan_in]
  port :enc16_lat_siclk => [:enc16_lat, :siclk]
  port :enc16_lat_soclk => [:enc16_lat, :soclk]
  port [:enc16_lat, :dout] => :enc16_lat_dout
  port [:enc16_lat, :scan_out] => :unused

  behavior do
    nu_or_nv <= ((~valid) | (~used))
    used_and_valid <= (~nu_or_nv)
    sel4_00_b <= reduce_and(used_and_valid[3..0])
    sel4_01_b <= reduce_and(used_and_valid[7..4])
    sel4_02_b <= reduce_and(used_and_valid[11..8])
    sel4_03_b <= reduce_and(used_and_valid[15..12])
    sel4_04_b <= reduce_and(used_and_valid[19..16])
    sel4_05_b <= reduce_and(used_and_valid[23..20])
    sel4_06_b <= reduce_and(used_and_valid[27..24])
    sel4_07_b <= reduce_and(used_and_valid[31..28])
    sel4_08_b <= reduce_and(used_and_valid[35..32])
    sel4_09_b <= reduce_and(used_and_valid[39..36])
    sel4_10_b <= reduce_and(used_and_valid[43..40])
    sel4_11_b <= reduce_and(used_and_valid[47..44])
    sel4_12_b <= reduce_and(used_and_valid[51..48])
    sel4_13_b <= reduce_and(used_and_valid[55..52])
    sel4_14_b <= reduce_and(used_and_valid[59..56])
    sel4_15_b <= reduce_and(used_and_valid[63..60])
    sel8_00_b <= (sel4_00_b & sel4_01_b)
    sel8_01_b <= (sel4_02_b & sel4_03_b)
    sel8_02_b <= (sel4_04_b & sel4_05_b)
    sel8_03_b <= (sel4_06_b & sel4_07_b)
    sel8_04_b <= (sel4_08_b & sel4_09_b)
    sel8_05_b <= (sel4_10_b & sel4_11_b)
    sel8_06_b <= (sel4_12_b & sel4_13_b)
    sel8_07_b <= (sel4_14_b & sel4_15_b)
    sel16_0_b <= (sel8_00_b & sel8_01_b)
    sel16_1_b <= (sel8_02_b & sel8_03_b)
    sel16_2_b <= (sel8_04_b & sel8_05_b)
    sel16_3_b <= (sel8_06_b & sel8_07_b)
    sel32_0_b <= (sel16_l_0_b & sel16_l_1_b)
    tlb_replacement_index <= enc64_0
    enc16_lat_din <= cat(enc16_0, enc16_1, enc16_2, enc16_3, sel16_0_b, sel16_1_b, sel16_2_b, sel16_3_b)
    enc16_lat_scan_in <= lit(0, width: 1)
    enc16_lat_siclk <= lit(0, width: 1)
    enc16_lat_soclk <= lit(0, width: 1)
    sel16_l_3_b_unused <= enc16_lat_dout[0]
    sel16_l_2_b <= enc16_lat_dout[1]
    sel16_l_1_b <= enc16_lat_dout[2]
    sel16_l_0_b <= enc16_lat_dout[3]
    enc16_l_3 <= enc16_lat_dout[7..4]
    enc16_l_2 <= enc16_lat_dout[11..8]
    enc16_l_1 <= enc16_lat_dout[15..12]
    enc16_l_0 <= enc16_lat_dout[19..16]
    enc4_00_0_0 <= (used_and_valid[0] & ((~used_and_valid[1]) | used_and_valid[2]))
    enc4_00_1_1 <= (used_and_valid[0] & used_and_valid[1])
    enc4_00 <= cat(enc4_00_1_1, enc4_00_0_0)
    enc4_01_0_0 <= (used_and_valid[4] & ((~used_and_valid[5]) | used_and_valid[6]))
    enc4_01_1_1 <= (used_and_valid[4] & used_and_valid[5])
    enc4_01 <= cat(enc4_01_1_1, enc4_01_0_0)
    enc4_02_0_0 <= (used_and_valid[8] & ((~used_and_valid[9]) | used_and_valid[10]))
    enc4_02_1_1 <= (used_and_valid[8] & used_and_valid[9])
    enc4_02 <= cat(enc4_02_1_1, enc4_02_0_0)
    enc4_03_0_0 <= (used_and_valid[12] & ((~used_and_valid[13]) | used_and_valid[14]))
    enc4_03_1_1 <= (used_and_valid[12] & used_and_valid[13])
    enc4_03 <= cat(enc4_03_1_1, enc4_03_0_0)
    enc4_04_0_0 <= (used_and_valid[16] & ((~used_and_valid[17]) | used_and_valid[18]))
    enc4_04_1_1 <= (used_and_valid[16] & used_and_valid[17])
    enc4_04 <= cat(enc4_04_1_1, enc4_04_0_0)
    enc4_05_0_0 <= (used_and_valid[20] & ((~used_and_valid[21]) | used_and_valid[22]))
    enc4_05_1_1 <= (used_and_valid[20] & used_and_valid[21])
    enc4_05 <= cat(enc4_05_1_1, enc4_05_0_0)
    enc4_06_0_0 <= (used_and_valid[24] & ((~used_and_valid[25]) | used_and_valid[26]))
    enc4_06_1_1 <= (used_and_valid[24] & used_and_valid[25])
    enc4_06 <= cat(enc4_06_1_1, enc4_06_0_0)
    enc4_07_0_0 <= (used_and_valid[28] & ((~used_and_valid[29]) | used_and_valid[30]))
    enc4_07_1_1 <= (used_and_valid[28] & used_and_valid[29])
    enc4_07 <= cat(enc4_07_1_1, enc4_07_0_0)
    enc4_08_0_0 <= (used_and_valid[32] & ((~used_and_valid[33]) | used_and_valid[34]))
    enc4_08_1_1 <= (used_and_valid[32] & used_and_valid[33])
    enc4_08 <= cat(enc4_08_1_1, enc4_08_0_0)
    enc4_09_0_0 <= (used_and_valid[36] & ((~used_and_valid[37]) | used_and_valid[38]))
    enc4_09_1_1 <= (used_and_valid[36] & used_and_valid[37])
    enc4_09 <= cat(enc4_09_1_1, enc4_09_0_0)
    enc4_10_0_0 <= (used_and_valid[40] & ((~used_and_valid[41]) | used_and_valid[42]))
    enc4_10_1_1 <= (used_and_valid[40] & used_and_valid[41])
    enc4_10 <= cat(enc4_10_1_1, enc4_10_0_0)
    enc4_11_0_0 <= (used_and_valid[44] & ((~used_and_valid[45]) | used_and_valid[46]))
    enc4_11_1_1 <= (used_and_valid[44] & used_and_valid[45])
    enc4_11 <= cat(enc4_11_1_1, enc4_11_0_0)
    enc4_12_0_0 <= (used_and_valid[48] & ((~used_and_valid[49]) | used_and_valid[50]))
    enc4_12_1_1 <= (used_and_valid[48] & used_and_valid[49])
    enc4_12 <= cat(enc4_12_1_1, enc4_12_0_0)
    enc4_13_0_0 <= (used_and_valid[52] & ((~used_and_valid[53]) | used_and_valid[54]))
    enc4_13_1_1 <= (used_and_valid[52] & used_and_valid[53])
    enc4_13 <= cat(enc4_13_1_1, enc4_13_0_0)
    enc4_14_0_0 <= (used_and_valid[56] & ((~used_and_valid[57]) | used_and_valid[58]))
    enc4_14_1_1 <= (used_and_valid[56] & used_and_valid[57])
    enc4_14 <= cat(enc4_14_1_1, enc4_14_0_0)
    enc4_15_0_0 <= (used_and_valid[60] & ((~used_and_valid[61]) | used_and_valid[62]))
    enc4_15_1_1 <= (used_and_valid[60] & used_and_valid[61])
    enc4_15 <= cat(enc4_15_1_1, enc4_15_0_0)
    enc8_00_1_0 <= ((enc4_00 & (~sel4_00_b).replicate(2)) | (enc4_01 & sel4_00_b.replicate(2)))
    enc8_00 <= cat(sel4_00_b, enc8_00_1_0)
    enc8_01_1_0 <= ((enc4_02 & (~sel4_02_b).replicate(2)) | (enc4_03 & sel4_02_b.replicate(2)))
    enc8_01 <= cat(sel4_02_b, enc8_01_1_0)
    enc8_02_1_0 <= ((enc4_04 & (~sel4_04_b).replicate(2)) | (enc4_05 & sel4_04_b.replicate(2)))
    enc8_02 <= cat(sel4_04_b, enc8_02_1_0)
    enc8_03_1_0 <= ((enc4_06 & (~sel4_06_b).replicate(2)) | (enc4_07 & sel4_06_b.replicate(2)))
    enc8_03 <= cat(sel4_06_b, enc8_03_1_0)
    enc8_04_1_0 <= ((enc4_08 & (~sel4_08_b).replicate(2)) | (enc4_09 & sel4_08_b.replicate(2)))
    enc8_04 <= cat(sel4_08_b, enc8_04_1_0)
    enc8_05_1_0 <= ((enc4_10 & (~sel4_10_b).replicate(2)) | (enc4_11 & sel4_10_b.replicate(2)))
    enc8_05 <= cat(sel4_10_b, enc8_05_1_0)
    enc8_06_1_0 <= ((enc4_12 & (~sel4_12_b).replicate(2)) | (enc4_13 & sel4_12_b.replicate(2)))
    enc8_06 <= cat(sel4_12_b, enc8_06_1_0)
    enc8_07_1_0 <= ((enc4_14 & (~sel4_14_b).replicate(2)) | (enc4_15 & sel4_14_b.replicate(2)))
    enc8_07 <= cat(sel4_14_b, enc8_07_1_0)
    enc16_0_2_0 <= ((enc8_00 & (~sel8_00_b).replicate(3)) | (enc8_01 & sel8_00_b.replicate(3)))
    enc16_0 <= cat(sel8_00_b, enc16_0_2_0)
    enc16_1_2_0 <= ((enc8_02 & (~sel8_02_b).replicate(3)) | (enc8_03 & sel8_02_b.replicate(3)))
    enc16_1 <= cat(sel8_02_b, enc16_1_2_0)
    enc16_2_2_0 <= ((enc8_04 & (~sel8_04_b).replicate(3)) | (enc8_05 & sel8_04_b.replicate(3)))
    enc16_2 <= cat(sel8_04_b, enc16_2_2_0)
    enc16_3_2_0 <= ((enc8_06 & (~sel8_06_b).replicate(3)) | (enc8_07 & sel8_06_b.replicate(3)))
    enc16_3 <= cat(sel8_06_b, enc16_3_2_0)
    enc32_0_3_0 <= ((enc16_l_0 & (~sel16_l_0_b).replicate(4)) | (enc16_l_1 & sel16_l_0_b.replicate(4)))
    enc32_0 <= cat(sel16_l_0_b, enc32_0_3_0)
    enc32_1_3_0 <= ((enc16_l_2 & (~sel16_l_2_b).replicate(4)) | (enc16_l_3 & sel16_l_2_b.replicate(4)))
    enc32_1 <= cat(sel16_l_2_b, enc32_1_3_0)
    enc64_0_4_0 <= ((enc32_0 & (~sel32_0_b).replicate(5)) | (enc32_1 & sel32_0_b.replicate(5)))
    enc64_0 <= cat(sel32_0_b, enc64_0_4_0)
  end
end
