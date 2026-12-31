# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_tlb_tl_128x59_cust.v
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

# libs/n2sram/tlbs/n2_tlb_tl_128x59_cust_l/n2_tlb_tl_128x59_cust/rtl/n2_tlb_tl_128x59_cust.v:2601 (fixed configuration)
class N2TlbTl128x59Multihit < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_tlb_tl_128x59_multihit"
  end

  input :ram_rwl, width: 128
  input :tlb_bypass
  output :tlb_cam_mhit
  output :force_data_to_x

  wire :sum, width: 8
  wire :multiple_match
  wire :unused
  wire :vss
  wire :vdd

  behavior do
    _sum_1 = (cat(lit(0, width: 1).replicate(7), ram_rwl[0]) + cat(lit(0, width: 1).replicate(7), ram_rwl[1])).resize(8)
    _sum_2 = ((_sum_1 + cat(lit(0, width: 1).replicate(7), ram_rwl[2])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[3])).resize(8)
    _sum_3 = ((_sum_2 + cat(lit(0, width: 1).replicate(7), ram_rwl[4])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[5])).resize(8)
    _sum_4 = ((_sum_3 + cat(lit(0, width: 1).replicate(7), ram_rwl[6])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[7])).resize(8)
    _sum_5 = ((_sum_4 + cat(lit(0, width: 1).replicate(7), ram_rwl[8])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[9])).resize(8)
    _sum_6 = ((_sum_5 + cat(lit(0, width: 1).replicate(7), ram_rwl[10])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[11])).resize(8)
    _sum_7 = ((_sum_6 + cat(lit(0, width: 1).replicate(7), ram_rwl[12])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[13])).resize(8)
    _sum_8 = ((_sum_7 + cat(lit(0, width: 1).replicate(7), ram_rwl[14])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[15])).resize(8)
    _sum_9 = ((_sum_8 + cat(lit(0, width: 1).replicate(7), ram_rwl[16])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[17])).resize(8)
    _sum_10 = ((_sum_9 + cat(lit(0, width: 1).replicate(7), ram_rwl[18])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[19])).resize(8)
    _sum_11 = ((_sum_10 + cat(lit(0, width: 1).replicate(7), ram_rwl[20])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[21])).resize(8)
    _sum_12 = ((_sum_11 + cat(lit(0, width: 1).replicate(7), ram_rwl[22])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[23])).resize(8)
    _sum_13 = ((_sum_12 + cat(lit(0, width: 1).replicate(7), ram_rwl[24])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[25])).resize(8)
    _sum_14 = ((_sum_13 + cat(lit(0, width: 1).replicate(7), ram_rwl[26])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[27])).resize(8)
    _sum_15 = ((_sum_14 + cat(lit(0, width: 1).replicate(7), ram_rwl[28])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[29])).resize(8)
    _sum_16 = ((_sum_15 + cat(lit(0, width: 1).replicate(7), ram_rwl[30])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[31])).resize(8)
    _sum_17 = ((_sum_16 + cat(lit(0, width: 1).replicate(7), ram_rwl[32])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[33])).resize(8)
    _sum_18 = ((_sum_17 + cat(lit(0, width: 1).replicate(7), ram_rwl[34])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[35])).resize(8)
    _sum_19 = ((_sum_18 + cat(lit(0, width: 1).replicate(7), ram_rwl[36])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[37])).resize(8)
    _sum_20 = ((_sum_19 + cat(lit(0, width: 1).replicate(7), ram_rwl[38])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[39])).resize(8)
    _sum_21 = ((_sum_20 + cat(lit(0, width: 1).replicate(7), ram_rwl[40])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[41])).resize(8)
    _sum_22 = ((_sum_21 + cat(lit(0, width: 1).replicate(7), ram_rwl[42])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[43])).resize(8)
    _sum_23 = ((_sum_22 + cat(lit(0, width: 1).replicate(7), ram_rwl[44])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[45])).resize(8)
    _sum_24 = ((_sum_23 + cat(lit(0, width: 1).replicate(7), ram_rwl[46])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[47])).resize(8)
    _sum_25 = ((_sum_24 + cat(lit(0, width: 1).replicate(7), ram_rwl[48])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[49])).resize(8)
    _sum_26 = ((_sum_25 + cat(lit(0, width: 1).replicate(7), ram_rwl[50])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[51])).resize(8)
    _sum_27 = ((_sum_26 + cat(lit(0, width: 1).replicate(7), ram_rwl[52])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[53])).resize(8)
    _sum_28 = ((_sum_27 + cat(lit(0, width: 1).replicate(7), ram_rwl[54])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[55])).resize(8)
    _sum_29 = ((_sum_28 + cat(lit(0, width: 1).replicate(7), ram_rwl[56])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[57])).resize(8)
    _sum_30 = ((_sum_29 + cat(lit(0, width: 1).replicate(7), ram_rwl[58])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[59])).resize(8)
    _sum_31 = ((_sum_30 + cat(lit(0, width: 1).replicate(7), ram_rwl[60])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[61])).resize(8)
    _sum_32 = ((_sum_31 + cat(lit(0, width: 1).replicate(7), ram_rwl[62])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[63])).resize(8)
    _sum_33 = ((_sum_32 + cat(lit(0, width: 1).replicate(7), ram_rwl[64])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[65])).resize(8)
    _sum_34 = ((_sum_33 + cat(lit(0, width: 1).replicate(7), ram_rwl[66])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[67])).resize(8)
    _sum_35 = ((_sum_34 + cat(lit(0, width: 1).replicate(7), ram_rwl[68])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[69])).resize(8)
    _sum_36 = ((_sum_35 + cat(lit(0, width: 1).replicate(7), ram_rwl[70])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[71])).resize(8)
    _sum_37 = ((_sum_36 + cat(lit(0, width: 1).replicate(7), ram_rwl[72])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[73])).resize(8)
    _sum_38 = ((_sum_37 + cat(lit(0, width: 1).replicate(7), ram_rwl[74])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[75])).resize(8)
    _sum_39 = ((_sum_38 + cat(lit(0, width: 1).replicate(7), ram_rwl[76])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[77])).resize(8)
    _sum_40 = ((_sum_39 + cat(lit(0, width: 1).replicate(7), ram_rwl[78])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[79])).resize(8)
    _sum_41 = ((_sum_40 + cat(lit(0, width: 1).replicate(7), ram_rwl[80])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[81])).resize(8)
    _sum_42 = ((_sum_41 + cat(lit(0, width: 1).replicate(7), ram_rwl[82])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[83])).resize(8)
    _sum_43 = ((_sum_42 + cat(lit(0, width: 1).replicate(7), ram_rwl[84])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[85])).resize(8)
    _sum_44 = ((_sum_43 + cat(lit(0, width: 1).replicate(7), ram_rwl[86])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[87])).resize(8)
    _sum_45 = ((_sum_44 + cat(lit(0, width: 1).replicate(7), ram_rwl[88])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[89])).resize(8)
    _sum_46 = ((_sum_45 + cat(lit(0, width: 1).replicate(7), ram_rwl[90])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[91])).resize(8)
    _sum_47 = ((_sum_46 + cat(lit(0, width: 1).replicate(7), ram_rwl[92])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[93])).resize(8)
    _sum_48 = ((_sum_47 + cat(lit(0, width: 1).replicate(7), ram_rwl[94])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[95])).resize(8)
    _sum_49 = ((_sum_48 + cat(lit(0, width: 1).replicate(7), ram_rwl[96])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[97])).resize(8)
    _sum_50 = ((_sum_49 + cat(lit(0, width: 1).replicate(7), ram_rwl[98])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[99])).resize(8)
    _sum_51 = ((_sum_50 + cat(lit(0, width: 1).replicate(7), ram_rwl[100])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[101])).resize(8)
    _sum_52 = ((_sum_51 + cat(lit(0, width: 1).replicate(7), ram_rwl[102])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[103])).resize(8)
    _sum_53 = ((_sum_52 + cat(lit(0, width: 1).replicate(7), ram_rwl[104])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[105])).resize(8)
    _sum_54 = ((_sum_53 + cat(lit(0, width: 1).replicate(7), ram_rwl[106])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[107])).resize(8)
    _sum_55 = ((_sum_54 + cat(lit(0, width: 1).replicate(7), ram_rwl[108])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[109])).resize(8)
    _sum_56 = ((_sum_55 + cat(lit(0, width: 1).replicate(7), ram_rwl[110])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[111])).resize(8)
    _sum_57 = ((_sum_56 + cat(lit(0, width: 1).replicate(7), ram_rwl[112])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[113])).resize(8)
    _sum_58 = ((_sum_57 + cat(lit(0, width: 1).replicate(7), ram_rwl[114])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[115])).resize(8)
    _sum_59 = ((_sum_58 + cat(lit(0, width: 1).replicate(7), ram_rwl[116])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[117])).resize(8)
    _sum_60 = ((_sum_59 + cat(lit(0, width: 1).replicate(7), ram_rwl[118])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[119])).resize(8)
    _sum_61 = ((_sum_60 + cat(lit(0, width: 1).replicate(7), ram_rwl[120])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[121])).resize(8)
    _sum_62 = ((_sum_61 + cat(lit(0, width: 1).replicate(7), ram_rwl[122])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[123])).resize(8)
    _sum_63 = ((_sum_62 + cat(lit(0, width: 1).replicate(7), ram_rwl[124])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[125])).resize(8)
    sum <= ((_sum_63 + cat(lit(0, width: 1).replicate(7), ram_rwl[126])).resize(8) + cat(lit(0, width: 1).replicate(7), ram_rwl[127])).resize(8)
    force_data_to_x <= reduce_or(sum[7..1])
    multiple_match <= (reduce_or(sum[7..1]) & (~tlb_bypass))
    unused <= sum[0]
    tlb_cam_mhit <= multiple_match
  end
end
