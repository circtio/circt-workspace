# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_dcd_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_dcd_dp.v:35 (fixed configuration)
class LsuDcdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dcd_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :dca_ld_data_b, width: 64
  input :dac_byte_one_extend, width: 7
  input :dac_byte_sel_data, width: 7
  input :dac_swap7_byte0_l
  input :dac_swap7_byte3_l
  input :dac_swap7_byte4_l
  input :dac_swap7_byte7_l
  input :dac_swap6_byte1_l
  input :dac_swap6_byte2_l
  input :dac_swap6_byte5_l
  input :dac_swap6_byte6_l
  input :dac_swap5_byte1_l
  input :dac_swap5_byte2_l
  input :dac_swap5_byte5_l
  input :dac_swap5_byte6_l
  input :dac_swap4_byte0_l
  input :dac_swap4_byte3_l
  input :dac_swap4_byte4_l
  input :dac_swap4_byte7_l
  input :dac_swap3_byte0_r
  input :dac_swap3_byte3_r
  input :dac_swap3_byte4_r
  input :dac_swap3_byte7_r
  input :dac_swap2_byte1_r
  input :dac_swap2_byte2_r
  input :dac_swap2_byte5_r
  input :dac_swap2_byte6_r
  input :dac_swap1_byte0_r
  input :dac_swap1_byte1_r
  input :dac_swap1_byte2_r
  input :dac_swap1_byte3_r
  input :dac_swap1_byte4_r
  input :dac_swap1_byte5_r
  input :dac_swap1_byte6_r
  input :dac_swap1_byte7_r
  input :dac_swap0_byte0_r
  input :dac_swap0_byte1_r
  input :dac_swap0_byte2_r
  input :dac_swap0_byte3_r
  input :dac_swap0_byte4_r
  input :dac_swap0_byte5_r
  input :dac_swap0_byte6_r
  input :dac_swap0_byte7_r
  output :lsu_exu_ld_data_b, width: 64
  output :lsu_fgu_fld_data_b, width: 64
  input :bist_cmp_data, width: 8
  output :dcd_dca_data_compare, width: 2
  input :dcs_memref_m
  input :lsu_mmu_va_m, width: 48
  output :lsu_mmu_va_b, width: 48

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :clk
  wire :prealign_load_data, width: 64
  wire :byte7, width: 8
  wire :byte6, width: 8
  wire :byte5, width: 8
  wire :byte4, width: 8
  wire :byte3, width: 8
  wire :byte2, width: 8
  wire :byte1, width: 8
  wire :byte0, width: 8
  wire :align_byte0, width: 8
  wire :final_data, width: 64
  wire :align_byte1, width: 8
  wire :align_byte2, width: 8
  wire :align_byte3, width: 8
  wire :align_byte4, width: 8
  wire :align_byte5, width: 8
  wire :align_byte6, width: 8
  wire :align_byte7, width: 8
  wire :data_compare, width: 2
  wire :bist_cmp_data_local, width: 8
  wire :mmu_va_b_lat_scanin
  wire :mmu_va_b_lat_scanout
  wire :va_b, width: 48
  wire :i_swap_byte0_dout, width: 8
  wire :i_swap_byte1_dout, width: 8
  wire :sext_byte1_sel0
  wire :sext_byte1_din1, width: 8
  wire :sext_byte1_sel1
  wire :sext_byte1_dout, width: 8
  wire :i_swap_byte2_dout, width: 8
  wire :sext_byte2_sel0
  wire :sext_byte2_din1, width: 8
  wire :sext_byte2_sel1
  wire :sext_byte2_dout, width: 8
  wire :i_swap_byte3_dout, width: 8
  wire :sext_byte3_sel0
  wire :sext_byte3_din1, width: 8
  wire :sext_byte3_sel1
  wire :sext_byte3_dout, width: 8
  wire :i_swap_byte4_dout, width: 8
  wire :sext_byte4_sel0
  wire :sext_byte4_din1, width: 8
  wire :sext_byte4_sel1
  wire :sext_byte4_dout, width: 8
  wire :i_swap_byte5_dout, width: 8
  wire :sext_byte5_sel0
  wire :sext_byte5_din1, width: 8
  wire :sext_byte5_sel1
  wire :sext_byte5_dout, width: 8
  wire :i_swap_byte6_dout, width: 8
  wire :sext_byte6_sel0
  wire :sext_byte6_din1, width: 8
  wire :sext_byte6_sel1
  wire :sext_byte6_dout, width: 8
  wire :i_swap_byte7_dout, width: 8
  wire :sext_byte7_sel0
  wire :sext_byte7_din1, width: 8
  wire :sext_byte7_sel1
  wire :sext_byte7_dout, width: 8
  wire :exu_data_dout, width: 64
  wire :fgu_data_din, width: 64
  wire :fgu_data_dout, width: 64
  wire :cmp_buff_din, width: 10
  wire :cmp_buff_dout, width: 10
  wire :bist_cmp0_din0, width: 32
  wire :bist_cmp0_din1, width: 32
  wire :bist_cmp0_dout
  wire :bist_cmp1_din0, width: 32
  wire :bist_cmp1_din1, width: 32
  wire :bist_cmp1_dout
  wire :mmu_va_b_lat_dout, width: 48
  wire :mmu_va_b_buf_dout, width: 48

  instance :i_swap_byte0, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts8Stack8cWidth8
  port :byte0 => [:i_swap_byte0, :din0]
  port :dac_swap0_byte0_r => [:i_swap_byte0, :sel0]
  port :byte1 => [:i_swap_byte0, :din1]
  port :dac_swap0_byte1_r => [:i_swap_byte0, :sel1]
  port :byte2 => [:i_swap_byte0, :din2]
  port :dac_swap0_byte2_r => [:i_swap_byte0, :sel2]
  port :byte3 => [:i_swap_byte0, :din3]
  port :dac_swap0_byte3_r => [:i_swap_byte0, :sel3]
  port :byte4 => [:i_swap_byte0, :din4]
  port :dac_swap0_byte4_r => [:i_swap_byte0, :sel4]
  port :byte5 => [:i_swap_byte0, :din5]
  port :dac_swap0_byte5_r => [:i_swap_byte0, :sel5]
  port :byte6 => [:i_swap_byte0, :din6]
  port :dac_swap0_byte6_r => [:i_swap_byte0, :sel6]
  port :byte7 => [:i_swap_byte0, :din7]
  port :dac_swap0_byte7_r => [:i_swap_byte0, :sel7]
  port [:i_swap_byte0, :dout] => :i_swap_byte0_dout

  instance :i_swap_byte1, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts8Stack8cWidth8
  port :byte0 => [:i_swap_byte1, :din0]
  port :dac_swap1_byte0_r => [:i_swap_byte1, :sel0]
  port :byte1 => [:i_swap_byte1, :din1]
  port :dac_swap1_byte1_r => [:i_swap_byte1, :sel1]
  port :byte2 => [:i_swap_byte1, :din2]
  port :dac_swap1_byte2_r => [:i_swap_byte1, :sel2]
  port :byte3 => [:i_swap_byte1, :din3]
  port :dac_swap1_byte3_r => [:i_swap_byte1, :sel3]
  port :byte4 => [:i_swap_byte1, :din4]
  port :dac_swap1_byte4_r => [:i_swap_byte1, :sel4]
  port :byte5 => [:i_swap_byte1, :din5]
  port :dac_swap1_byte5_r => [:i_swap_byte1, :sel5]
  port :byte6 => [:i_swap_byte1, :din6]
  port :dac_swap1_byte6_r => [:i_swap_byte1, :sel6]
  port :byte7 => [:i_swap_byte1, :din7]
  port :dac_swap1_byte7_r => [:i_swap_byte1, :sel7]
  port [:i_swap_byte1, :dout] => :i_swap_byte1_dout

  instance :sext_byte1, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts2Stack8cWidth8
  port :align_byte1 => [:sext_byte1, :din0]
  port :sext_byte1_sel0 => [:sext_byte1, :sel0]
  port :sext_byte1_din1 => [:sext_byte1, :din1]
  port :sext_byte1_sel1 => [:sext_byte1, :sel1]
  port [:sext_byte1, :dout] => :sext_byte1_dout

  instance :i_swap_byte2, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts4Stack8cWidth8
  port :byte1 => [:i_swap_byte2, :din0]
  port :dac_swap2_byte1_r => [:i_swap_byte2, :sel0]
  port :byte2 => [:i_swap_byte2, :din1]
  port :dac_swap2_byte2_r => [:i_swap_byte2, :sel1]
  port :byte5 => [:i_swap_byte2, :din2]
  port :dac_swap2_byte5_r => [:i_swap_byte2, :sel2]
  port :byte6 => [:i_swap_byte2, :din3]
  port :dac_swap2_byte6_r => [:i_swap_byte2, :sel3]
  port [:i_swap_byte2, :dout] => :i_swap_byte2_dout

  instance :sext_byte2, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts2Stack8cWidth8
  port :align_byte2 => [:sext_byte2, :din0]
  port :sext_byte2_sel0 => [:sext_byte2, :sel0]
  port :sext_byte2_din1 => [:sext_byte2, :din1]
  port :sext_byte2_sel1 => [:sext_byte2, :sel1]
  port [:sext_byte2, :dout] => :sext_byte2_dout

  instance :i_swap_byte3, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts4Stack8cWidth8
  port :byte0 => [:i_swap_byte3, :din0]
  port :dac_swap3_byte0_r => [:i_swap_byte3, :sel0]
  port :byte3 => [:i_swap_byte3, :din1]
  port :dac_swap3_byte3_r => [:i_swap_byte3, :sel1]
  port :byte4 => [:i_swap_byte3, :din2]
  port :dac_swap3_byte4_r => [:i_swap_byte3, :sel2]
  port :byte7 => [:i_swap_byte3, :din3]
  port :dac_swap3_byte7_r => [:i_swap_byte3, :sel3]
  port [:i_swap_byte3, :dout] => :i_swap_byte3_dout

  instance :sext_byte3, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts2Stack8cWidth8
  port :align_byte3 => [:sext_byte3, :din0]
  port :sext_byte3_sel0 => [:sext_byte3, :sel0]
  port :sext_byte3_din1 => [:sext_byte3, :din1]
  port :sext_byte3_sel1 => [:sext_byte3, :sel1]
  port [:sext_byte3, :dout] => :sext_byte3_dout

  instance :i_swap_byte4, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts4Stack8cWidth8
  port :byte0 => [:i_swap_byte4, :din0]
  port :dac_swap4_byte0_l => [:i_swap_byte4, :sel0]
  port :byte3 => [:i_swap_byte4, :din1]
  port :dac_swap4_byte3_l => [:i_swap_byte4, :sel1]
  port :byte4 => [:i_swap_byte4, :din2]
  port :dac_swap4_byte4_l => [:i_swap_byte4, :sel2]
  port :byte7 => [:i_swap_byte4, :din3]
  port :dac_swap4_byte7_l => [:i_swap_byte4, :sel3]
  port [:i_swap_byte4, :dout] => :i_swap_byte4_dout

  instance :sext_byte4, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts2Stack8cWidth8
  port :align_byte4 => [:sext_byte4, :din0]
  port :sext_byte4_sel0 => [:sext_byte4, :sel0]
  port :sext_byte4_din1 => [:sext_byte4, :din1]
  port :sext_byte4_sel1 => [:sext_byte4, :sel1]
  port [:sext_byte4, :dout] => :sext_byte4_dout

  instance :i_swap_byte5, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts4Stack8cWidth8
  port :byte1 => [:i_swap_byte5, :din0]
  port :dac_swap5_byte1_l => [:i_swap_byte5, :sel0]
  port :byte2 => [:i_swap_byte5, :din1]
  port :dac_swap5_byte2_l => [:i_swap_byte5, :sel1]
  port :byte5 => [:i_swap_byte5, :din2]
  port :dac_swap5_byte5_l => [:i_swap_byte5, :sel2]
  port :byte6 => [:i_swap_byte5, :din3]
  port :dac_swap5_byte6_l => [:i_swap_byte5, :sel3]
  port [:i_swap_byte5, :dout] => :i_swap_byte5_dout

  instance :sext_byte5, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts2Stack8cWidth8
  port :align_byte5 => [:sext_byte5, :din0]
  port :sext_byte5_sel0 => [:sext_byte5, :sel0]
  port :sext_byte5_din1 => [:sext_byte5, :din1]
  port :sext_byte5_sel1 => [:sext_byte5, :sel1]
  port [:sext_byte5, :dout] => :sext_byte5_dout

  instance :i_swap_byte6, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts4Stack8cWidth8
  port :byte1 => [:i_swap_byte6, :din0]
  port :dac_swap6_byte1_l => [:i_swap_byte6, :sel0]
  port :byte2 => [:i_swap_byte6, :din1]
  port :dac_swap6_byte2_l => [:i_swap_byte6, :sel1]
  port :byte5 => [:i_swap_byte6, :din2]
  port :dac_swap6_byte5_l => [:i_swap_byte6, :sel2]
  port :byte6 => [:i_swap_byte6, :din3]
  port :dac_swap6_byte6_l => [:i_swap_byte6, :sel3]
  port [:i_swap_byte6, :dout] => :i_swap_byte6_dout

  instance :sext_byte6, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts2Stack8cWidth8
  port :align_byte6 => [:sext_byte6, :din0]
  port :sext_byte6_sel0 => [:sext_byte6, :sel0]
  port :sext_byte6_din1 => [:sext_byte6, :din1]
  port :sext_byte6_sel1 => [:sext_byte6, :sel1]
  port [:sext_byte6, :dout] => :sext_byte6_dout

  instance :i_swap_byte7, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts4Stack8cWidth8
  port :byte0 => [:i_swap_byte7, :din0]
  port :dac_swap7_byte0_l => [:i_swap_byte7, :sel0]
  port :byte3 => [:i_swap_byte7, :din1]
  port :dac_swap7_byte3_l => [:i_swap_byte7, :sel1]
  port :byte4 => [:i_swap_byte7, :din2]
  port :dac_swap7_byte4_l => [:i_swap_byte7, :sel2]
  port :byte7 => [:i_swap_byte7, :din3]
  port :dac_swap7_byte7_l => [:i_swap_byte7, :sel3]
  port [:i_swap_byte7, :dout] => :i_swap_byte7_dout

  instance :sext_byte7, LsuDcdDpMuxMacroBuffselNoneMuxAonpePorts2Stack8cWidth8
  port :align_byte7 => [:sext_byte7, :din0]
  port :sext_byte7_sel0 => [:sext_byte7, :sel0]
  port :sext_byte7_din1 => [:sext_byte7, :din1]
  port :sext_byte7_sel1 => [:sext_byte7, :sel1]
  port [:sext_byte7, :dout] => :sext_byte7_dout

  instance :exu_data, LsuDcdDpBuffMacroDbuff32xRep1Width64
  port :final_data => [:exu_data, :din]
  port [:exu_data, :dout] => :exu_data_dout

  instance :fgu_data, LsuDcdDpBuffMacroDbuff32xRep1Width64
  port :fgu_data_din => [:fgu_data, :din]
  port [:fgu_data, :dout] => :fgu_data_dout

  instance :cmp_buff, LsuDcdDpBuffMacroWidth10
  port :cmp_buff_din => [:cmp_buff, :din]
  port [:cmp_buff, :dout] => :cmp_buff_dout

  instance :bist_cmp0, LsuDcdDpCmpMacroWidth32
  port :bist_cmp0_din0 => [:bist_cmp0, :din0]
  port :bist_cmp0_din1 => [:bist_cmp0, :din1]
  port [:bist_cmp0, :dout] => :bist_cmp0_dout

  instance :bist_cmp1, LsuDcdDpCmpMacroWidth32
  port :bist_cmp1_din0 => [:bist_cmp1, :din0]
  port :bist_cmp1_din1 => [:bist_cmp1, :din1]
  port [:bist_cmp1, :dout] => :bist_cmp1_dout

  instance :mmu_va_b_lat, LsuDcdDpMsffMacroMinbuff1Stack48cWidth48
  port :lsu_mmu_va_m => [:mmu_va_b_lat, :din]
  port :clk => [:mmu_va_b_lat, :clk]
  port :dcs_memref_m => [:mmu_va_b_lat, :en]
  port :se => [:mmu_va_b_lat, :se]
  port :mmu_va_b_lat_scanin => [:mmu_va_b_lat, :scan_in]
  port :siclk => [:mmu_va_b_lat, :siclk]
  port :soclk => [:mmu_va_b_lat, :soclk]
  port :pce_ov => [:mmu_va_b_lat, :pce_ov]
  port :stop => [:mmu_va_b_lat, :stop]
  port [:mmu_va_b_lat, :dout] => :mmu_va_b_lat_dout
  port [:mmu_va_b_lat, :scan_out] => :mmu_va_b_lat_scanout

  instance :mmu_va_b_buf, LsuDcdDpBuffMacroDbuff32xStack48cWidth48
  port :va_b => [:mmu_va_b_buf, :din]
  port [:mmu_va_b_buf, :dout] => :mmu_va_b_buf_dout

  behavior do
    se <= tcu_scan_en
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    clk <= l2clk
    prealign_load_data <= dca_ld_data_b
    byte7 <= prealign_load_data[63..56]
    byte6 <= prealign_load_data[55..48]
    byte5 <= prealign_load_data[47..40]
    byte4 <= prealign_load_data[39..32]
    byte3 <= prealign_load_data[31..24]
    byte2 <= prealign_load_data[23..16]
    byte1 <= prealign_load_data[15..8]
    byte0 <= prealign_load_data[7..0]
    mmu_va_b_lat_scanin <= scan_in
    scan_out <= mmu_va_b_lat_scanout
    align_byte0 <= i_swap_byte0_dout
    align_byte1 <= i_swap_byte1_dout
    sext_byte1_sel0 <= dac_byte_sel_data[0]
    sext_byte1_din1 <= lit(255, width: 8)
    sext_byte1_sel1 <= dac_byte_one_extend[0]
    align_byte2 <= i_swap_byte2_dout
    sext_byte2_sel0 <= dac_byte_sel_data[1]
    sext_byte2_din1 <= lit(255, width: 8)
    sext_byte2_sel1 <= dac_byte_one_extend[1]
    align_byte3 <= i_swap_byte3_dout
    sext_byte3_sel0 <= dac_byte_sel_data[2]
    sext_byte3_din1 <= lit(255, width: 8)
    sext_byte3_sel1 <= dac_byte_one_extend[2]
    align_byte4 <= i_swap_byte4_dout
    sext_byte4_sel0 <= dac_byte_sel_data[3]
    sext_byte4_din1 <= lit(255, width: 8)
    sext_byte4_sel1 <= dac_byte_one_extend[3]
    align_byte5 <= i_swap_byte5_dout
    sext_byte5_sel0 <= dac_byte_sel_data[4]
    sext_byte5_din1 <= lit(255, width: 8)
    sext_byte5_sel1 <= dac_byte_one_extend[4]
    align_byte6 <= i_swap_byte6_dout
    sext_byte6_sel0 <= dac_byte_sel_data[5]
    sext_byte6_din1 <= lit(255, width: 8)
    sext_byte6_sel1 <= dac_byte_one_extend[5]
    align_byte7 <= i_swap_byte7_dout
    sext_byte7_sel0 <= dac_byte_sel_data[6]
    sext_byte7_din1 <= lit(255, width: 8)
    sext_byte7_sel1 <= dac_byte_one_extend[6]
    lsu_exu_ld_data_b <= exu_data_dout
    fgu_data_din <= cat(
      align_byte7, align_byte6, align_byte5, align_byte4, align_byte3, align_byte2, align_byte1,
      align_byte0
    )
    lsu_fgu_fld_data_b <= fgu_data_dout
    cmp_buff_din <= cat(data_compare, bist_cmp_data)
    bist_cmp_data_local <= cmp_buff_dout[7..0]
    dcd_dca_data_compare <= cmp_buff_dout[9..8]
    bist_cmp0_din0 <= bist_cmp_data_local.replicate(4)
    bist_cmp0_din1 <= dca_ld_data_b[63..32]
    bist_cmp1_din0 <= bist_cmp_data_local.replicate(4)
    bist_cmp1_din1 <= dca_ld_data_b[31..0]
    va_b <= mmu_va_b_lat_dout
    lsu_mmu_va_b <= mmu_va_b_buf_dout
    final_data <= cat(
      sext_byte7_dout, sext_byte6_dout, sext_byte5_dout, sext_byte4_dout, sext_byte3_dout,
      sext_byte2_dout, sext_byte1_dout, align_byte0
    )
    data_compare <= cat(bist_cmp1_dout, bist_cmp0_dout)
  end
end
