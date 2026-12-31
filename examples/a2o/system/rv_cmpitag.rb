# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
#
# //  Description:  Mapped Itag Compare
# //
# //*****************************************************************************

# dev/verilog/work/rv_cmpitag.v:35 (fixed configuration)
class RvCmpitag < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_cmpitag"
  end

  input :vld
  input :itag, width: 7
  input :vld_ary, width: 7
  input :itag_ary, width: 49
  input :abort, width: 7
  output :hit_clear
  output :hit_abort

  wire :valid, width: 8
  wire :itag_xor, width: 64
  wire :itag_andl10_b, width: 4
  wire :itag_andl11_b, width: 4
  wire :itag_andl12_b, width: 4
  wire :itag_andl13_b, width: 4
  wire :itag_andl14_b, width: 4
  wire :itag_andl15_b, width: 4
  wire :itag_andl16_b, width: 4
  wire :itag_andl17_b, width: 4
  wire :itag_andl20, width: 2
  wire :itag_andl21, width: 2
  wire :itag_andl22, width: 2
  wire :itag_andl23, width: 2
  wire :itag_andl24, width: 2
  wire :itag_andl25, width: 2
  wire :itag_andl26, width: 2
  wire :itag_andl27, width: 2
  wire :itagc_andl3_b, width: 8
  wire :itagc_orl4, width: 4
  wire :itagc_orl5_b, width: 2
  wire :itagc_orl6
  wire :itaga_andl3_b, width: 8
  wire :itaga_orl4, width: 4
  wire :itaga_orl5_b, width: 2
  wire :itaga_orl6
  wire :itag_abort, width: 8
  wire :itag_abort_b, width: 8
  wire :unused
  wire :valid_1_1
  wire :valid_2_2
  wire :valid_3_3
  wire :valid_4_4
  wire :valid_5_5
  wire :valid_6_6
  wire :valid_7_7
  wire :itag_xor_15_8, width: 8
  wire :itag_xor_23_16, width: 8
  wire :itag_xor_31_24, width: 8
  wire :itag_xor_39_32, width: 8
  wire :itag_xor_47_40, width: 8
  wire :itag_xor_55_48, width: 8
  wire :itag_xor_63_56, width: 8
  wire :itag_abort_1_1
  wire :itag_abort_7_2, width: 6
  wire :itag_andl10_b_0_0
  wire :itag_andl10_b_1_1
  wire :itag_andl10_b_2_2
  wire :itag_andl10_b_3_3
  wire :itag_andl11_b_0_0
  wire :itag_andl11_b_1_1
  wire :itag_andl11_b_2_2
  wire :itag_andl11_b_3_3
  wire :itag_andl12_b_0_0
  wire :itag_andl12_b_1_1
  wire :itag_andl12_b_2_2
  wire :itag_andl12_b_3_3
  wire :itag_andl13_b_0_0
  wire :itag_andl13_b_1_1
  wire :itag_andl13_b_2_2
  wire :itag_andl13_b_3_3
  wire :itag_andl14_b_0_0
  wire :itag_andl14_b_1_1
  wire :itag_andl14_b_2_2
  wire :itag_andl14_b_3_3
  wire :itag_andl15_b_0_0
  wire :itag_andl15_b_1_1
  wire :itag_andl15_b_2_2
  wire :itag_andl15_b_3_3
  wire :itag_andl16_b_0_0
  wire :itag_andl16_b_1_1
  wire :itag_andl16_b_2_2
  wire :itag_andl16_b_3_3
  wire :itag_andl17_b_0_0
  wire :itag_andl17_b_1_1
  wire :itag_andl17_b_2_2
  wire :itag_andl17_b_3_3
  wire :itag_andl20_0_0
  wire :itag_andl20_1_1
  wire :itag_andl21_0_0
  wire :itag_andl21_1_1
  wire :itag_andl22_0_0
  wire :itag_andl22_1_1
  wire :itag_andl23_0_0
  wire :itag_andl23_1_1
  wire :itag_andl24_0_0
  wire :itag_andl24_1_1
  wire :itag_andl25_0_0
  wire :itag_andl25_1_1
  wire :itag_andl26_0_0
  wire :itag_andl26_1_1
  wire :itag_andl27_0_0
  wire :itag_andl27_1_1
  wire :itagc_andl3_b_0_0
  wire :itagc_andl3_b_1_1
  wire :itagc_andl3_b_2_2
  wire :itagc_andl3_b_3_3
  wire :itagc_andl3_b_4_4
  wire :itagc_andl3_b_5_5
  wire :itagc_andl3_b_6_6
  wire :itagc_andl3_b_7_7
  wire :itaga_andl3_b_0_0
  wire :itaga_andl3_b_1_1
  wire :itaga_andl3_b_2_2
  wire :itaga_andl3_b_3_3
  wire :itaga_andl3_b_4_4
  wire :itaga_andl3_b_5_5
  wire :itaga_andl3_b_6_6
  wire :itaga_andl3_b_7_7
  wire :itagc_orl4_0_0
  wire :itagc_orl4_1_1
  wire :itagc_orl4_2_2
  wire :itagc_orl4_3_3
  wire :itagc_orl5_b_0_0
  wire :itagc_orl5_b_1_1
  wire :itaga_orl4_0_0
  wire :itaga_orl4_1_1
  wire :itaga_orl4_2_2
  wire :itaga_orl4_3_3
  wire :itaga_orl5_b_0_0
  wire :itaga_orl5_b_1_1

  behavior do
    unused <= lit(0, width: 1)
    itag_abort_b <= (~itag_abort)
    itagc_orl6 <= (~(itagc_orl5_b_1_1 & itagc_orl5_b_0_0))
    hit_clear <= itagc_orl6
    itaga_orl6 <= (~(itaga_orl5_b_1_1 & itaga_orl5_b_0_0))
    hit_abort <= itaga_orl6
    valid_1_1 <= reduce_or((vld_ary[0] & vld))
    valid_2_2 <= reduce_or((vld_ary[1] & vld))
    valid_3_3 <= reduce_or((vld_ary[2] & vld))
    valid_4_4 <= reduce_or((vld_ary[3] & vld))
    valid_5_5 <= reduce_or((vld_ary[4] & vld))
    valid_6_6 <= reduce_or((vld_ary[5] & vld))
    valid_7_7 <= reduce_or((vld_ary[6] & vld))
    valid <= cat(
      valid_7_7, valid_6_6, valid_5_5, valid_4_4, valid_3_3, valid_2_2, valid_1_1, lit(0, width: 1)
    )
    itag_xor_15_8 <= cat((~(itag ^ itag_ary[6..0])), valid_1_1)
    itag_xor_23_16 <= cat((~(itag ^ itag_ary[13..7])), valid_2_2)
    itag_xor_31_24 <= cat((~(itag ^ itag_ary[20..14])), valid_3_3)
    itag_xor_39_32 <= cat((~(itag ^ itag_ary[27..21])), valid_4_4)
    itag_xor_47_40 <= cat((~(itag ^ itag_ary[34..28])), valid_5_5)
    itag_xor_55_48 <= cat((~(itag ^ itag_ary[41..35])), valid_6_6)
    itag_xor_63_56 <= cat((~(itag ^ itag_ary[48..42])), valid_7_7)
    itag_xor <= cat(
      itag_xor_63_56, itag_xor_55_48, itag_xor_47_40, itag_xor_39_32, itag_xor_31_24, itag_xor_23_16,
      itag_xor_15_8, lit(0, width: 8)
    )
    itag_abort_1_1 <= abort[0]
    itag_abort_7_2 <= abort[6..1]
    itag_abort <= cat(itag_abort_7_2, itag_abort_1_1, lit(0, width: 1))
    itag_andl10_b_0_0 <= (~((~(itag[0] ^ itag_ary[42])) & valid_7_7))
    itag_andl10_b_1_1 <= (~((~(itag[2] ^ itag_ary[44])) & (~(itag[1] ^ itag_ary[43]))))
    itag_andl10_b_2_2 <= (~((~(itag[4] ^ itag_ary[46])) & (~(itag[3] ^ itag_ary[45]))))
    itag_andl10_b_3_3 <= (~((~(itag[6] ^ itag_ary[48])) & (~(itag[5] ^ itag_ary[47]))))
    itag_andl10_b <= cat(itag_andl10_b_3_3, itag_andl10_b_2_2, itag_andl10_b_1_1, itag_andl10_b_0_0)
    itag_andl11_b_0_0 <= (~((~(itag[0] ^ itag_ary[35])) & valid_6_6))
    itag_andl11_b_1_1 <= (~((~(itag[2] ^ itag_ary[37])) & (~(itag[1] ^ itag_ary[36]))))
    itag_andl11_b_2_2 <= (~((~(itag[4] ^ itag_ary[39])) & (~(itag[3] ^ itag_ary[38]))))
    itag_andl11_b_3_3 <= (~((~(itag[6] ^ itag_ary[41])) & (~(itag[5] ^ itag_ary[40]))))
    itag_andl11_b <= cat(itag_andl11_b_3_3, itag_andl11_b_2_2, itag_andl11_b_1_1, itag_andl11_b_0_0)
    itag_andl12_b_0_0 <= (~((~(itag[0] ^ itag_ary[28])) & valid_5_5))
    itag_andl12_b_1_1 <= (~((~(itag[2] ^ itag_ary[30])) & (~(itag[1] ^ itag_ary[29]))))
    itag_andl12_b_2_2 <= (~((~(itag[4] ^ itag_ary[32])) & (~(itag[3] ^ itag_ary[31]))))
    itag_andl12_b_3_3 <= (~((~(itag[6] ^ itag_ary[34])) & (~(itag[5] ^ itag_ary[33]))))
    itag_andl12_b <= cat(itag_andl12_b_3_3, itag_andl12_b_2_2, itag_andl12_b_1_1, itag_andl12_b_0_0)
    itag_andl13_b_0_0 <= (~((~(itag[0] ^ itag_ary[21])) & valid_4_4))
    itag_andl13_b_1_1 <= (~((~(itag[2] ^ itag_ary[23])) & (~(itag[1] ^ itag_ary[22]))))
    itag_andl13_b_2_2 <= (~((~(itag[4] ^ itag_ary[25])) & (~(itag[3] ^ itag_ary[24]))))
    itag_andl13_b_3_3 <= (~((~(itag[6] ^ itag_ary[27])) & (~(itag[5] ^ itag_ary[26]))))
    itag_andl13_b <= cat(itag_andl13_b_3_3, itag_andl13_b_2_2, itag_andl13_b_1_1, itag_andl13_b_0_0)
    itag_andl14_b_0_0 <= (~((~(itag[0] ^ itag_ary[14])) & valid_3_3))
    itag_andl14_b_1_1 <= (~((~(itag[2] ^ itag_ary[16])) & (~(itag[1] ^ itag_ary[15]))))
    itag_andl14_b_2_2 <= (~((~(itag[4] ^ itag_ary[18])) & (~(itag[3] ^ itag_ary[17]))))
    itag_andl14_b_3_3 <= (~((~(itag[6] ^ itag_ary[20])) & (~(itag[5] ^ itag_ary[19]))))
    itag_andl14_b <= cat(itag_andl14_b_3_3, itag_andl14_b_2_2, itag_andl14_b_1_1, itag_andl14_b_0_0)
    itag_andl15_b_0_0 <= (~((~(itag[0] ^ itag_ary[7])) & valid_2_2))
    itag_andl15_b_1_1 <= (~((~(itag[2] ^ itag_ary[9])) & (~(itag[1] ^ itag_ary[8]))))
    itag_andl15_b_2_2 <= (~((~(itag[4] ^ itag_ary[11])) & (~(itag[3] ^ itag_ary[10]))))
    itag_andl15_b_3_3 <= (~((~(itag[6] ^ itag_ary[13])) & (~(itag[5] ^ itag_ary[12]))))
    itag_andl15_b <= cat(itag_andl15_b_3_3, itag_andl15_b_2_2, itag_andl15_b_1_1, itag_andl15_b_0_0)
    itag_andl16_b_0_0 <= (~((~(itag[0] ^ itag_ary[0])) & valid_1_1))
    itag_andl16_b_1_1 <= (~((~(itag[2] ^ itag_ary[2])) & (~(itag[1] ^ itag_ary[1]))))
    itag_andl16_b_2_2 <= (~((~(itag[4] ^ itag_ary[4])) & (~(itag[3] ^ itag_ary[3]))))
    itag_andl16_b_3_3 <= (~((~(itag[6] ^ itag_ary[6])) & (~(itag[5] ^ itag_ary[5]))))
    itag_andl16_b <= cat(itag_andl16_b_3_3, itag_andl16_b_2_2, itag_andl16_b_1_1, itag_andl16_b_0_0)
    itag_andl17_b_0_0 <= (~(lit(0, width: 1) & lit(0, width: 1)))
    itag_andl17_b_1_1 <= (~(lit(0, width: 1) & lit(0, width: 1)))
    itag_andl17_b_2_2 <= (~(lit(0, width: 1) & lit(0, width: 1)))
    itag_andl17_b_3_3 <= (~(lit(0, width: 1) & lit(0, width: 1)))
    itag_andl17_b <= cat(itag_andl17_b_3_3, itag_andl17_b_2_2, itag_andl17_b_1_1, itag_andl17_b_0_0)
    itag_andl20_0_0 <= (~(itag_andl10_b_1_1 | itag_andl10_b_0_0))
    itag_andl20_1_1 <= (~(itag_andl10_b_3_3 | itag_andl10_b_2_2))
    itag_andl20 <= cat(itag_andl20_1_1, itag_andl20_0_0)
    itag_andl21_0_0 <= (~(itag_andl11_b_1_1 | itag_andl11_b_0_0))
    itag_andl21_1_1 <= (~(itag_andl11_b_3_3 | itag_andl11_b_2_2))
    itag_andl21 <= cat(itag_andl21_1_1, itag_andl21_0_0)
    itag_andl22_0_0 <= (~(itag_andl12_b_1_1 | itag_andl12_b_0_0))
    itag_andl22_1_1 <= (~(itag_andl12_b_3_3 | itag_andl12_b_2_2))
    itag_andl22 <= cat(itag_andl22_1_1, itag_andl22_0_0)
    itag_andl23_0_0 <= (~(itag_andl13_b_1_1 | itag_andl13_b_0_0))
    itag_andl23_1_1 <= (~(itag_andl13_b_3_3 | itag_andl13_b_2_2))
    itag_andl23 <= cat(itag_andl23_1_1, itag_andl23_0_0)
    itag_andl24_0_0 <= (~(itag_andl14_b_1_1 | itag_andl14_b_0_0))
    itag_andl24_1_1 <= (~(itag_andl14_b_3_3 | itag_andl14_b_2_2))
    itag_andl24 <= cat(itag_andl24_1_1, itag_andl24_0_0)
    itag_andl25_0_0 <= (~(itag_andl15_b_1_1 | itag_andl15_b_0_0))
    itag_andl25_1_1 <= (~(itag_andl15_b_3_3 | itag_andl15_b_2_2))
    itag_andl25 <= cat(itag_andl25_1_1, itag_andl25_0_0)
    itag_andl26_0_0 <= (~(itag_andl16_b_1_1 | itag_andl16_b_0_0))
    itag_andl26_1_1 <= (~(itag_andl16_b_3_3 | itag_andl16_b_2_2))
    itag_andl26 <= cat(itag_andl26_1_1, itag_andl26_0_0)
    itag_andl27_0_0 <= (~(itag_andl17_b_1_1 | itag_andl17_b_0_0))
    itag_andl27_1_1 <= (~(itag_andl17_b_3_3 | itag_andl17_b_2_2))
    itag_andl27 <= cat(itag_andl27_1_1, itag_andl27_0_0)
    itagc_andl3_b_0_0 <= (~((itag_andl27_1_1 & itag_andl27_0_0) & itag_abort_b[0]))
    itagc_andl3_b_1_1 <= (~((itag_andl26_1_1 & itag_andl26_0_0) & itag_abort_b[1]))
    itagc_andl3_b_2_2 <= (~((itag_andl25_1_1 & itag_andl25_0_0) & itag_abort_b[2]))
    itagc_andl3_b_3_3 <= (~((itag_andl24_1_1 & itag_andl24_0_0) & itag_abort_b[3]))
    itagc_andl3_b_4_4 <= (~((itag_andl23_1_1 & itag_andl23_0_0) & itag_abort_b[4]))
    itagc_andl3_b_5_5 <= (~((itag_andl22_1_1 & itag_andl22_0_0) & itag_abort_b[5]))
    itagc_andl3_b_6_6 <= (~((itag_andl21_1_1 & itag_andl21_0_0) & itag_abort_b[6]))
    itagc_andl3_b_7_7 <= (~((itag_andl20_1_1 & itag_andl20_0_0) & itag_abort_b[7]))
    itagc_andl3_b <= cat(
      itagc_andl3_b_7_7, itagc_andl3_b_6_6, itagc_andl3_b_5_5, itagc_andl3_b_4_4, itagc_andl3_b_3_3,
      itagc_andl3_b_2_2, itagc_andl3_b_1_1, itagc_andl3_b_0_0
    )
    itaga_andl3_b_0_0 <= (~((itag_andl27_1_1 & itag_andl27_0_0) & lit(0, width: 1)))
    itaga_andl3_b_1_1 <= (~((itag_andl26_1_1 & itag_andl26_0_0) & itag_abort_1_1))
    itaga_andl3_b_2_2 <= (~((itag_andl25_1_1 & itag_andl25_0_0) & abort[1]))
    itaga_andl3_b_3_3 <= (~((itag_andl24_1_1 & itag_andl24_0_0) & abort[2]))
    itaga_andl3_b_4_4 <= (~((itag_andl23_1_1 & itag_andl23_0_0) & abort[3]))
    itaga_andl3_b_5_5 <= (~((itag_andl22_1_1 & itag_andl22_0_0) & abort[4]))
    itaga_andl3_b_6_6 <= (~((itag_andl21_1_1 & itag_andl21_0_0) & abort[5]))
    itaga_andl3_b_7_7 <= (~((itag_andl20_1_1 & itag_andl20_0_0) & abort[6]))
    itaga_andl3_b <= cat(
      itaga_andl3_b_7_7, itaga_andl3_b_6_6, itaga_andl3_b_5_5, itaga_andl3_b_4_4, itaga_andl3_b_3_3,
      itaga_andl3_b_2_2, itaga_andl3_b_1_1, itaga_andl3_b_0_0
    )
    itagc_orl4_0_0 <= (~(itagc_andl3_b_1_1 & itagc_andl3_b_0_0))
    itagc_orl4_1_1 <= (~(itagc_andl3_b_3_3 & itagc_andl3_b_2_2))
    itagc_orl4_2_2 <= (~(itagc_andl3_b_5_5 & itagc_andl3_b_4_4))
    itagc_orl4_3_3 <= (~(itagc_andl3_b_7_7 & itagc_andl3_b_6_6))
    itagc_orl4 <= cat(itagc_orl4_3_3, itagc_orl4_2_2, itagc_orl4_1_1, itagc_orl4_0_0)
    itagc_orl5_b_0_0 <= (~(itagc_orl4_1_1 | itagc_orl4_0_0))
    itagc_orl5_b_1_1 <= (~(itagc_orl4_3_3 | itagc_orl4_2_2))
    itagc_orl5_b <= cat(itagc_orl5_b_1_1, itagc_orl5_b_0_0)
    itaga_orl4_0_0 <= (~(itaga_andl3_b_1_1 & itaga_andl3_b_0_0))
    itaga_orl4_1_1 <= (~(itaga_andl3_b_3_3 & itaga_andl3_b_2_2))
    itaga_orl4_2_2 <= (~(itaga_andl3_b_5_5 & itaga_andl3_b_4_4))
    itaga_orl4_3_3 <= (~(itaga_andl3_b_7_7 & itaga_andl3_b_6_6))
    itaga_orl4 <= cat(itaga_orl4_3_3, itaga_orl4_2_2, itaga_orl4_1_1, itaga_orl4_0_0)
    itaga_orl5_b_0_0 <= (~(itaga_orl4_1_1 | itaga_orl4_0_0))
    itaga_orl5_b_1_1 <= (~(itaga_orl4_3_3 | itaga_orl4_2_2))
    itaga_orl5_b <= cat(itaga_orl5_b_1_1, itaga_orl5_b_0_0)
  end
end
