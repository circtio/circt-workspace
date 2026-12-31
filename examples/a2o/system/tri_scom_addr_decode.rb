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
# // *!****************************************************************
# // *! FILENAME    : tri_scom_addr_decode.vhdl
# // *! TITLE       :
# // *! DESCRIPTION : Generic SCOM address decoder
# // *!****************************************************************

# dev/verilog/trilib/tri_scom_addr_decode.v:39 (fixed configuration)
class TriScomAddrDecode < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_scom_addr_decode"
  end

  input :sc_addr, width: 6
  output :scaddr_dec, width: 64
  input :sc_req
  input :sc_r_nw
  output :scaddr_nvld
  output :sc_wr_nvld
  output :sc_rd_nvld
  input :vd
  input :gd

  wire :address, width: 64
  wire :address_0_0
  wire :address_1_1
  wire :address_2_2
  wire :address_3_3
  wire :address_4_4
  wire :address_7_7
  wire :address_8_8
  wire :address_9_9
  wire :address_10_10
  wire :address_11_11
  wire :address_12_12
  wire :address_13_13
  wire :address_14_14
  wire :address_15_15
  wire :address_16_16
  wire :address_17_17
  wire :address_18_18
  wire :address_19_19
  wire :address_20_20
  wire :address_21_21
  wire :address_22_22
  wire :address_23_23
  wire :address_35_35
  wire :address_36_36
  wire :address_37_37
  wire :address_39_39
  wire :address_40_40
  wire :address_41_41
  wire :address_42_42
  wire :address_43_43
  wire :address_44_44
  wire :address_45_45
  wire :address_46_46
  wire :address_47_47
  wire :address_49_49
  wire :address_50_50
  wire :address_51_51
  wire :address_52_52
  wire :address_53_53
  wire :address_54_54
  wire :address_55_55
  wire :address_56_56
  wire :address_57_57
  wire :address_58_58
  wire :address_59_59
  wire :address_60_60
  wire :address_61_61
  wire :address_62_62
  wire :address_63_63

  behavior do
    scaddr_dec <= address
    scaddr_nvld <= (sc_req & (~reduce_or(address)))
    sc_wr_nvld <= (((~reduce_or((address & lit(0xfbfeefb800ffff9f, width: 64)))) & sc_req) & (~sc_r_nw))
    sc_rd_nvld <= (((~reduce_or((address & lit(0x9e6699a000e7921f, width: 64)))) & sc_req) & sc_r_nw)
    address_0_0 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(63, width: 33))
    address_1_1 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(62, width: 33))
    address_2_2 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(61, width: 33))
    address_3_3 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(60, width: 33))
    address_4_4 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(59, width: 33))
    address_7_7 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(56, width: 33))
    address_8_8 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(55, width: 33))
    address_9_9 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(54, width: 33))
    address_10_10 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(53, width: 33))
    address_11_11 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(52, width: 33))
    address_12_12 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(51, width: 33))
    address_13_13 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(50, width: 33))
    address_14_14 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(49, width: 33))
    address_15_15 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(48, width: 33))
    address_16_16 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(47, width: 33))
    address_17_17 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(46, width: 33))
    address_18_18 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(45, width: 33))
    address_19_19 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(44, width: 33))
    address_20_20 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(43, width: 33))
    address_21_21 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(42, width: 33))
    address_22_22 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(41, width: 33))
    address_23_23 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(40, width: 33))
    address_35_35 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(28, width: 33))
    address_36_36 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(27, width: 33))
    address_37_37 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(26, width: 33))
    address_39_39 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(24, width: 33))
    address_40_40 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(23, width: 33))
    address_41_41 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(22, width: 33))
    address_42_42 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(21, width: 33))
    address_43_43 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(20, width: 33))
    address_44_44 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(19, width: 33))
    address_45_45 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(18, width: 33))
    address_46_46 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(17, width: 33))
    address_47_47 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(16, width: 33))
    address_49_49 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(14, width: 33))
    address_50_50 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(13, width: 33))
    address_51_51 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(12, width: 33))
    address_52_52 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(11, width: 33))
    address_53_53 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(10, width: 33))
    address_54_54 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(9, width: 33))
    address_55_55 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(8, width: 33))
    address_56_56 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(7, width: 33))
    address_57_57 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(6, width: 33))
    address_58_58 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(5, width: 33))
    address_59_59 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(4, width: 33))
    address_60_60 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(3, width: 33))
    address_61_61 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(2, width: 33))
    address_62_62 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(1, width: 33))
    address_63_63 <= (cat(lit(0, width: 1).replicate(27), sc_addr) == lit(0, width: 33))
    address <= cat(
      address_63_63, address_62_62, address_61_61, address_60_60, address_59_59, address_58_58,
      address_57_57, address_56_56, address_55_55, address_54_54, address_53_53, address_52_52,
      address_51_51, address_50_50, address_49_49, lit(0, width: 1), address_47_47, address_46_46,
      address_45_45, address_44_44, address_43_43, address_42_42, address_41_41, address_40_40,
      address_39_39, lit(0, width: 1), address_37_37, address_36_36, address_35_35, lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1),
      address_23_23, address_22_22, address_21_21, address_20_20, address_19_19, address_18_18,
      address_17_17, address_16_16, address_15_15, address_14_14, address_13_13, address_12_12,
      address_11_11, address_10_10, address_9_9, address_8_8, address_7_7, lit(0, width: 1),
      lit(0, width: 1), address_4_4, address_3_3, address_2_2, address_1_1, address_0_0
    )
  end
end
