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
# //  Description:  XU Rotate - Insert Component
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_rot_ins.v:35 (fixed configuration)
class TriStRotIns < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_rot_ins"
  end

  input :ins_log_fcn, width: 4
  input :ins_cmp_byt
  input :ins_sra_wd
  input :ins_sra_dw
  input :ins_xtd_byte
  input :ins_xtd_half
  input :ins_xtd_wd
  input :ins_prtyw
  input :ins_prtyd
  input :data0_i, width: 64
  input :data1_i, width: 64
  output :mrg_byp_log, width: 64
  output :res_ins, width: 64

  wire :mrg_byp_log_b, width: 64
  wire :res_log, width: 64
  wire :byt_cmp, width: 8
  wire :byt_cmp_b, width: 8
  wire :byt_cmp_bus, width: 64
  wire :sign_xtd_bus, width: 64
  wire :xtd_byte_bus, width: 64
  wire :xtd_half_bus, width: 64
  wire :xtd_wd_bus, width: 64
  wire :sra_dw_bus, width: 64
  wire :sra_wd_bus, width: 64
  wire :res_ins0_b, width: 64
  wire :res_ins1_b, width: 64
  wire :res_ins2_b, width: 64
  wire :res_log0_b, width: 64
  wire :res_log1_b, width: 64
  wire :res_log2_b, width: 64
  wire :res_log3_b, width: 64
  wire :res_log_o0, width: 64
  wire :res_log_o1, width: 64
  wire :res_log_b, width: 64
  wire :res_log2, width: 64
  wire :byt0_cmp2_b, width: 4
  wire :byt1_cmp2_b, width: 4
  wire :byt2_cmp2_b, width: 4
  wire :byt3_cmp2_b, width: 4
  wire :byt4_cmp2_b, width: 4
  wire :byt5_cmp2_b, width: 4
  wire :byt6_cmp2_b, width: 4
  wire :byt7_cmp2_b, width: 4
  wire :byt0_cmp4, width: 2
  wire :byt1_cmp4, width: 2
  wire :byt2_cmp4, width: 2
  wire :byt3_cmp4, width: 2
  wire :byt4_cmp4, width: 2
  wire :byt5_cmp4, width: 2
  wire :byt6_cmp4, width: 2
  wire :byt7_cmp4, width: 2
  wire :sel_cmp_byt, width: 64
  wire :sel_cmp_byt_b, width: 64
  wire :data0_b, width: 64
  wire :data1_b, width: 64
  wire :data0, width: 64
  wire :data1, width: 64
  wire :prtyhw0
  wire :prtyhw1
  wire :prtyhw2
  wire :prtyhw3
  wire :prtyw0
  wire :prtyw1
  wire :prtyd
  wire :prty0
  wire :prty1
  wire :res_log2_0_0
  wire :res_log2_31_1, width: 31
  wire :res_log2_32_32
  wire :res_log2_63_33, width: 31
  wire :byt0_cmp2_b_0_0
  wire :byt0_cmp2_b_1_1
  wire :byt0_cmp2_b_2_2
  wire :byt0_cmp2_b_3_3
  wire :byt1_cmp2_b_0_0
  wire :byt1_cmp2_b_1_1
  wire :byt1_cmp2_b_2_2
  wire :byt1_cmp2_b_3_3
  wire :byt2_cmp2_b_0_0
  wire :byt2_cmp2_b_1_1
  wire :byt2_cmp2_b_2_2
  wire :byt2_cmp2_b_3_3
  wire :byt3_cmp2_b_0_0
  wire :byt3_cmp2_b_1_1
  wire :byt3_cmp2_b_2_2
  wire :byt3_cmp2_b_3_3
  wire :byt4_cmp2_b_0_0
  wire :byt4_cmp2_b_1_1
  wire :byt4_cmp2_b_2_2
  wire :byt4_cmp2_b_3_3
  wire :byt5_cmp2_b_0_0
  wire :byt5_cmp2_b_1_1
  wire :byt5_cmp2_b_2_2
  wire :byt5_cmp2_b_3_3
  wire :byt6_cmp2_b_0_0
  wire :byt6_cmp2_b_1_1
  wire :byt6_cmp2_b_2_2
  wire :byt6_cmp2_b_3_3
  wire :byt7_cmp2_b_0_0
  wire :byt7_cmp2_b_1_1
  wire :byt7_cmp2_b_2_2
  wire :byt7_cmp2_b_3_3
  wire :byt0_cmp4_0_0
  wire :byt0_cmp4_1_1
  wire :byt1_cmp4_0_0
  wire :byt1_cmp4_1_1
  wire :byt2_cmp4_0_0
  wire :byt2_cmp4_1_1
  wire :byt3_cmp4_0_0
  wire :byt3_cmp4_1_1
  wire :byt4_cmp4_0_0
  wire :byt4_cmp4_1_1
  wire :byt5_cmp4_0_0
  wire :byt5_cmp4_1_1
  wire :byt6_cmp4_0_0
  wire :byt6_cmp4_1_1
  wire :byt7_cmp4_0_0
  wire :byt7_cmp4_1_1
  wire :byt_cmp_b_0_0
  wire :byt_cmp_b_1_1
  wire :byt_cmp_b_2_2
  wire :byt_cmp_b_3_3
  wire :byt_cmp_b_4_4
  wire :byt_cmp_b_5_5
  wire :byt_cmp_b_6_6
  wire :byt_cmp_b_7_7
  wire :byt_cmp_0_0
  wire :byt_cmp_1_1
  wire :byt_cmp_2_2
  wire :byt_cmp_3_3
  wire :byt_cmp_4_4
  wire :byt_cmp_5_5
  wire :byt_cmp_6_6
  wire :byt_cmp_7_7
  wire :byt_cmp_bus_7_0, width: 8
  wire :byt_cmp_bus_15_8, width: 8
  wire :byt_cmp_bus_23_16, width: 8
  wire :byt_cmp_bus_31_24, width: 8
  wire :byt_cmp_bus_39_32, width: 8
  wire :byt_cmp_bus_47_40, width: 8
  wire :byt_cmp_bus_55_48, width: 8
  wire :byt_cmp_bus_63_56, width: 8

  behavior do
    data0_b <= (~data0_i)
    data1_b <= (~data1_i)
    data0 <= (~data0_b)
    data1 <= (~data1_b)
    prtyhw0 <= (data0_i[56] ^ data0_i[48])
    prtyhw1 <= (data0_i[40] ^ data0_i[32])
    prtyhw2 <= (data0_i[24] ^ data0_i[16])
    prtyhw3 <= (data0_i[8] ^ data0_i[0])
    prtyw0 <= (prtyhw0 ^ prtyhw1)
    prtyw1 <= (prtyhw2 ^ prtyhw3)
    prtyd <= (prtyw0 ^ prtyw1)
    prty1 <= ((prtyw1 & ins_prtyw) | (prtyd & ins_prtyd))
    prty0 <= (prtyw0 & ins_prtyw)
    res_log0_b <= (~((ins_log_fcn[3].replicate(64) & data0_b) & data1_b))
    res_log1_b <= (~((ins_log_fcn[2].replicate(64) & data0_b) & data1))
    res_log2_b <= (~((ins_log_fcn[1].replicate(64) & data0) & data1_b))
    res_log3_b <= (~((ins_log_fcn[0].replicate(64) & data0) & data1))
    res_log_o0 <= (~(res_log0_b & res_log1_b))
    res_log_o1 <= (~(res_log2_b & res_log3_b))
    res_log_b <= (~(res_log_o0 | res_log_o1))
    res_log <= (~res_log_b)
    mrg_byp_log_b <= (~res_log)
    mrg_byp_log <= (~mrg_byp_log_b)
    xtd_byte_bus <= cat(data0[7].replicate(57), data0[6..0])
    xtd_half_bus <= cat(data0[15].replicate(49), data0[14..0])
    xtd_wd_bus <= cat(data0[31].replicate(33), data0[30..0])
    sra_wd_bus <= data0[31].replicate(64)
    sra_dw_bus <= data0[63].replicate(64)
    _sign_xtd_bus_1 = (((ins_xtd_byte.replicate(64) & xtd_byte_bus) | (ins_xtd_half.replicate(64) & xtd_half_bus)) | (ins_xtd_wd.replicate(64) & xtd_wd_bus))
    sign_xtd_bus <= ((_sign_xtd_bus_1 | (ins_sra_wd.replicate(64) & sra_wd_bus)) | (ins_sra_dw.replicate(64) & sra_dw_bus))
    sel_cmp_byt <= ins_cmp_byt.replicate(64)
    sel_cmp_byt_b <= (~ins_cmp_byt.replicate(64))
    res_ins0_b <= (~(sel_cmp_byt & byt_cmp_bus))
    res_ins1_b <= (~(sel_cmp_byt_b & res_log2))
    res_ins2_b <= (~sign_xtd_bus)
    res_ins <= (~((res_ins0_b & res_ins1_b) & res_ins2_b))
    res_log2_0_0 <= (res_log[0] | prty1)
    res_log2_31_1 <= res_log[31..1]
    res_log2_32_32 <= (res_log[32] | prty0)
    res_log2_63_33 <= res_log[63..33]
    res_log2 <= cat(res_log2_63_33, res_log2_32_32, res_log2_31_1, res_log2_0_0)
    byt0_cmp2_b_0_0 <= (~(res_log[57] & res_log[56]))
    byt0_cmp2_b_1_1 <= (~(res_log[59] & res_log[58]))
    byt0_cmp2_b_2_2 <= (~(res_log[61] & res_log[60]))
    byt0_cmp2_b_3_3 <= (~(res_log[63] & res_log[62]))
    byt0_cmp2_b <= cat(byt0_cmp2_b_3_3, byt0_cmp2_b_2_2, byt0_cmp2_b_1_1, byt0_cmp2_b_0_0)
    byt1_cmp2_b_0_0 <= (~(res_log[49] & res_log[48]))
    byt1_cmp2_b_1_1 <= (~(res_log[51] & res_log[50]))
    byt1_cmp2_b_2_2 <= (~(res_log[53] & res_log[52]))
    byt1_cmp2_b_3_3 <= (~(res_log[55] & res_log[54]))
    byt1_cmp2_b <= cat(byt1_cmp2_b_3_3, byt1_cmp2_b_2_2, byt1_cmp2_b_1_1, byt1_cmp2_b_0_0)
    byt2_cmp2_b_0_0 <= (~(res_log[41] & res_log[40]))
    byt2_cmp2_b_1_1 <= (~(res_log[43] & res_log[42]))
    byt2_cmp2_b_2_2 <= (~(res_log[45] & res_log[44]))
    byt2_cmp2_b_3_3 <= (~(res_log[47] & res_log[46]))
    byt2_cmp2_b <= cat(byt2_cmp2_b_3_3, byt2_cmp2_b_2_2, byt2_cmp2_b_1_1, byt2_cmp2_b_0_0)
    byt3_cmp2_b_0_0 <= (~(res_log[33] & res_log[32]))
    byt3_cmp2_b_1_1 <= (~(res_log[35] & res_log[34]))
    byt3_cmp2_b_2_2 <= (~(res_log[37] & res_log[36]))
    byt3_cmp2_b_3_3 <= (~(res_log[39] & res_log[38]))
    byt3_cmp2_b <= cat(byt3_cmp2_b_3_3, byt3_cmp2_b_2_2, byt3_cmp2_b_1_1, byt3_cmp2_b_0_0)
    byt4_cmp2_b_0_0 <= (~(res_log[25] & res_log[24]))
    byt4_cmp2_b_1_1 <= (~(res_log[27] & res_log[26]))
    byt4_cmp2_b_2_2 <= (~(res_log[29] & res_log[28]))
    byt4_cmp2_b_3_3 <= (~(res_log[31] & res_log[30]))
    byt4_cmp2_b <= cat(byt4_cmp2_b_3_3, byt4_cmp2_b_2_2, byt4_cmp2_b_1_1, byt4_cmp2_b_0_0)
    byt5_cmp2_b_0_0 <= (~(res_log[17] & res_log[16]))
    byt5_cmp2_b_1_1 <= (~(res_log[19] & res_log[18]))
    byt5_cmp2_b_2_2 <= (~(res_log[21] & res_log[20]))
    byt5_cmp2_b_3_3 <= (~(res_log[23] & res_log[22]))
    byt5_cmp2_b <= cat(byt5_cmp2_b_3_3, byt5_cmp2_b_2_2, byt5_cmp2_b_1_1, byt5_cmp2_b_0_0)
    byt6_cmp2_b_0_0 <= (~(res_log[9] & res_log[8]))
    byt6_cmp2_b_1_1 <= (~(res_log[11] & res_log[10]))
    byt6_cmp2_b_2_2 <= (~(res_log[13] & res_log[12]))
    byt6_cmp2_b_3_3 <= (~(res_log[15] & res_log[14]))
    byt6_cmp2_b <= cat(byt6_cmp2_b_3_3, byt6_cmp2_b_2_2, byt6_cmp2_b_1_1, byt6_cmp2_b_0_0)
    byt7_cmp2_b_0_0 <= (~(res_log[1] & res_log[0]))
    byt7_cmp2_b_1_1 <= (~(res_log[3] & res_log[2]))
    byt7_cmp2_b_2_2 <= (~(res_log[5] & res_log[4]))
    byt7_cmp2_b_3_3 <= (~(res_log[7] & res_log[6]))
    byt7_cmp2_b <= cat(byt7_cmp2_b_3_3, byt7_cmp2_b_2_2, byt7_cmp2_b_1_1, byt7_cmp2_b_0_0)
    byt0_cmp4_0_0 <= (~(byt0_cmp2_b_1_1 | byt0_cmp2_b_0_0))
    byt0_cmp4_1_1 <= (~(byt0_cmp2_b_3_3 | byt0_cmp2_b_2_2))
    byt0_cmp4 <= cat(byt0_cmp4_1_1, byt0_cmp4_0_0)
    byt1_cmp4_0_0 <= (~(byt1_cmp2_b_1_1 | byt1_cmp2_b_0_0))
    byt1_cmp4_1_1 <= (~(byt1_cmp2_b_3_3 | byt1_cmp2_b_2_2))
    byt1_cmp4 <= cat(byt1_cmp4_1_1, byt1_cmp4_0_0)
    byt2_cmp4_0_0 <= (~(byt2_cmp2_b_1_1 | byt2_cmp2_b_0_0))
    byt2_cmp4_1_1 <= (~(byt2_cmp2_b_3_3 | byt2_cmp2_b_2_2))
    byt2_cmp4 <= cat(byt2_cmp4_1_1, byt2_cmp4_0_0)
    byt3_cmp4_0_0 <= (~(byt3_cmp2_b_1_1 | byt3_cmp2_b_0_0))
    byt3_cmp4_1_1 <= (~(byt3_cmp2_b_3_3 | byt3_cmp2_b_2_2))
    byt3_cmp4 <= cat(byt3_cmp4_1_1, byt3_cmp4_0_0)
    byt4_cmp4_0_0 <= (~(byt4_cmp2_b_1_1 | byt4_cmp2_b_0_0))
    byt4_cmp4_1_1 <= (~(byt4_cmp2_b_3_3 | byt4_cmp2_b_2_2))
    byt4_cmp4 <= cat(byt4_cmp4_1_1, byt4_cmp4_0_0)
    byt5_cmp4_0_0 <= (~(byt5_cmp2_b_1_1 | byt5_cmp2_b_0_0))
    byt5_cmp4_1_1 <= (~(byt5_cmp2_b_3_3 | byt5_cmp2_b_2_2))
    byt5_cmp4 <= cat(byt5_cmp4_1_1, byt5_cmp4_0_0)
    byt6_cmp4_0_0 <= (~(byt6_cmp2_b_1_1 | byt6_cmp2_b_0_0))
    byt6_cmp4_1_1 <= (~(byt6_cmp2_b_3_3 | byt6_cmp2_b_2_2))
    byt6_cmp4 <= cat(byt6_cmp4_1_1, byt6_cmp4_0_0)
    byt7_cmp4_0_0 <= (~(byt7_cmp2_b_1_1 | byt7_cmp2_b_0_0))
    byt7_cmp4_1_1 <= (~(byt7_cmp2_b_3_3 | byt7_cmp2_b_2_2))
    byt7_cmp4 <= cat(byt7_cmp4_1_1, byt7_cmp4_0_0)
    byt_cmp_b_0_0 <= (~(byt7_cmp4_1_1 & byt7_cmp4_0_0))
    byt_cmp_b_1_1 <= (~(byt6_cmp4_1_1 & byt6_cmp4_0_0))
    byt_cmp_b_2_2 <= (~(byt5_cmp4_1_1 & byt5_cmp4_0_0))
    byt_cmp_b_3_3 <= (~(byt4_cmp4_1_1 & byt4_cmp4_0_0))
    byt_cmp_b_4_4 <= (~(byt3_cmp4_1_1 & byt3_cmp4_0_0))
    byt_cmp_b_5_5 <= (~(byt2_cmp4_1_1 & byt2_cmp4_0_0))
    byt_cmp_b_6_6 <= (~(byt1_cmp4_1_1 & byt1_cmp4_0_0))
    byt_cmp_b_7_7 <= (~(byt0_cmp4_1_1 & byt0_cmp4_0_0))
    byt_cmp_b <= cat(
      byt_cmp_b_7_7, byt_cmp_b_6_6, byt_cmp_b_5_5, byt_cmp_b_4_4, byt_cmp_b_3_3, byt_cmp_b_2_2,
      byt_cmp_b_1_1, byt_cmp_b_0_0
    )
    byt_cmp_0_0 <= (~byt_cmp_b_0_0)
    byt_cmp_1_1 <= (~byt_cmp_b_1_1)
    byt_cmp_2_2 <= (~byt_cmp_b_2_2)
    byt_cmp_3_3 <= (~byt_cmp_b_3_3)
    byt_cmp_4_4 <= (~byt_cmp_b_4_4)
    byt_cmp_5_5 <= (~byt_cmp_b_5_5)
    byt_cmp_6_6 <= (~byt_cmp_b_6_6)
    byt_cmp_7_7 <= (~byt_cmp_b_7_7)
    byt_cmp <= cat(
      byt_cmp_7_7, byt_cmp_6_6, byt_cmp_5_5, byt_cmp_4_4, byt_cmp_3_3, byt_cmp_2_2, byt_cmp_1_1,
      byt_cmp_0_0
    )
    byt_cmp_bus_7_0 <= byt_cmp_0_0.replicate(8)
    byt_cmp_bus_15_8 <= byt_cmp_1_1.replicate(8)
    byt_cmp_bus_23_16 <= byt_cmp_2_2.replicate(8)
    byt_cmp_bus_31_24 <= byt_cmp_3_3.replicate(8)
    byt_cmp_bus_39_32 <= byt_cmp_4_4.replicate(8)
    byt_cmp_bus_47_40 <= byt_cmp_5_5.replicate(8)
    byt_cmp_bus_55_48 <= byt_cmp_6_6.replicate(8)
    byt_cmp_bus_63_56 <= byt_cmp_7_7.replicate(8)
    byt_cmp_bus <= cat(
      byt_cmp_bus_63_56, byt_cmp_bus_55_48, byt_cmp_bus_47_40, byt_cmp_bus_39_32, byt_cmp_bus_31_24,
      byt_cmp_bus_23_16, byt_cmp_bus_15_8, byt_cmp_bus_7_0
    )
  end
end
