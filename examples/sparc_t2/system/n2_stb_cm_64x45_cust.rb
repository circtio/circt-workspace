# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: n2_stb_cm_64x45_cust.v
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

# libs/n2sram/cams/n2_stb_cm_64x45_cust_l/n2_stb_cm_64x45_cust/rtl/n2_stb_cm_64x45_cust.v:35 (fixed configuration)
class N2StbCm64x45Cust < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "n2_stb_cm_64x45_cust"
  end

  input :stb_cam_rw_ptr, width: 3
  input :stb_cam_rw_tid, width: 3
  input :stb_cam_wptr_vld
  input :stb_cam_rptr_vld
  input :stb_camwr_data, width: 45
  input :stb_cam_vld
  input :stb_cam_cm_tid, width: 3
  input :stb_cam_line_en, width: 8
  input :stb_quad_ld_cam
  output :stb_rdata_ramc, width: 45
  output :stb_ld_partial_raw
  output :stb_cam_hit_ptr, width: 3
  output :stb_cam_hit
  output :stb_cam_mhit
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_scan_en
  input :tcu_se_scancollar_in
  input :tcu_se_scancollar_out
  input :tcu_array_wr_inhibit
  input :pce
  output :scan_out

  wire :l1clk_in
  wire :l1clk_out
  wire :l1clk_free
  wire :stb_rdata, width: 45
  wire :stb_rdata_, width: 45
  wire :stb_rdata_ramc_, width: 45
  wire :dff_out_mask_scanin
  wire :dff_out_mask_scanout
  wire :mo_din_scanin
  wire :mo_din_scanout
  wire :cam_rw_tid, width: 3
  wire :cam_rw_ptr, width: 3
  wire :rptr_vld
  wire :wptr_vld
  wire :mo_din_q_unused, width: 8
  wire :mo_din_q_l_unused, width: 8
  wire :mo_din_mq_l_unused, width: 8
  wire :cam_vld_din_scanin
  wire :cam_vld_din_scanout
  wire :cam_vld
  wire :cam_vld_din_q_unused
  wire :cam_vld_din_q_l_unused
  wire :cam_tid_din_scanin
  wire :cam_tid_din_scanout
  wire :cam_cm_tid, width: 3
  wire :dff_out_addr_scanin
  wire :dff_out_addr_scanout
  wire :camwr_din_scanin, width: 46
  wire :camwr_din_scanout, width: 46
  wire :camwr_data, width: 45
  wire :cam_ldq
  wire :camwr_din_q_unused, width: 46
  wire :camwr_din_q_l_unused, width: 46
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :i, width: 32
  wire :l, width: 32
  wire :vss
  wire :vdd
  wire :rdata_in_inv_dout, width: 45
  wire :rdata_out_inv_dout, width: 45
  wire :dff_out_mask_din, width: 8
  wire :dff_out_mask_dout, width: 8
  wire :mo_din_d, width: 8
  wire :mo_din_mq, width: 8
  wire :mo_din_mq_l, width: 8
  wire :mo_din_q, width: 8
  wire :mo_din_q_l, width: 8
  wire :cam_tid_din_dout, width: 3
  wire :dff_out_addr_din, width: 37
  wire :dff_out_addr_dout, width: 37
  wire :camwr_din_d, width: 46
  wire :camwr_din_latout, width: 46
  wire :camwr_din_scan_out, width: 46
  wire :camwr_din_q, width: 46
  wire :camwr_din_q_l, width: 46
  wire :cam_array_stb_rdata, width: 45
  wire :cam_array_stb_cam_hit_ptr, width: 3
  wire :camwr_din_scanin_1_1
  wire :camwr_din_scanin_2_2
  wire :camwr_din_scanin_3_3
  wire :camwr_din_scanin_4_4
  wire :camwr_din_scanin_5_5
  wire :camwr_din_scanin_6_6
  wire :camwr_din_scanin_7_7
  wire :camwr_din_scanin_8_8
  wire :camwr_din_scanin_9_9
  wire :camwr_din_scanin_10_10
  wire :camwr_din_scanin_11_11
  wire :camwr_din_scanin_12_12
  wire :camwr_din_scanin_13_13
  wire :camwr_din_scanin_14_14
  wire :camwr_din_scanin_15_15
  wire :camwr_din_scanin_16_16
  wire :camwr_din_scanin_17_17
  wire :camwr_din_scanin_18_18
  wire :camwr_din_scanin_19_19
  wire :camwr_din_scanin_20_20
  wire :camwr_din_scanin_21_21
  wire :camwr_din_scanin_22_22
  wire :camwr_din_scanin_23_23
  wire :camwr_din_scanin_24_24
  wire :camwr_din_scanin_25_25
  wire :camwr_din_scanin_26_26
  wire :camwr_din_scanin_27_27
  wire :camwr_din_scanin_28_28
  wire :camwr_din_scanin_29_29
  wire :camwr_din_scanin_30_30
  wire :camwr_din_scanin_31_31
  wire :camwr_din_scanin_32_32
  wire :camwr_din_scanin_33_33
  wire :camwr_din_scanin_34_34
  wire :camwr_din_scanin_35_35
  wire :camwr_din_scanin_36_36
  wire :camwr_din_scanin_37_37
  wire :camwr_din_scanin_38_38
  wire :camwr_din_scanin_39_39
  wire :camwr_din_scanin_40_40
  wire :camwr_din_scanin_41_41
  wire :camwr_din_scanin_42_42
  wire :camwr_din_scanin_43_43
  wire :camwr_din_scanin_44_44
  wire :camwr_din_scanin_45_45

  instance :l1ch_in, N2StbCm64x45CustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_in, :l2clk]
  port :pce => [:l1ch_in, :l1en]
  port :pce_ov => [:l1ch_in, :pce_ov]
  port :stop => [:l1ch_in, :stop]
  port :tcu_se_scancollar_in => [:l1ch_in, :se]
  port [:l1ch_in, :l1clk] => :l1clk_in

  instance :l1ch_out, N2StbCm64x45CustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_out, :l2clk]
  port :pce => [:l1ch_out, :l1en]
  port :pce_ov => [:l1ch_out, :pce_ov]
  port :stop => [:l1ch_out, :stop]
  port :tcu_se_scancollar_out => [:l1ch_out, :se]
  port [:l1ch_out, :l1clk] => :l1clk_out

  instance :l1ch_free, N2StbCm64x45CustL1clkhdrCtlMacro
  port :l2clk => [:l1ch_free, :l2clk]
  port :pce => [:l1ch_free, :l1en]
  port :pce_ov => [:l1ch_free, :pce_ov]
  port :stop => [:l1ch_free, :stop]
  port :tcu_scan_en => [:l1ch_free, :se]
  port [:l1ch_free, :l1clk] => :l1clk_free

  instance :rdata_in_inv, N2StbCm64x45CustInvMacroWidth45
  port :stb_rdata => [:rdata_in_inv, :din]
  port [:rdata_in_inv, :dout] => :rdata_in_inv_dout

  instance :rdata_out_inv, N2StbCm64x45CustInvMacroWidth45
  port :stb_rdata_ramc_ => [:rdata_out_inv, :din]
  port [:rdata_out_inv, :dout] => :rdata_out_inv_dout

  instance :dff_out_mask, N2StbCm64x45CustMsffCtlMacroWidth8
  port :dff_out_mask_din => [:dff_out_mask, :din]
  port :l1clk_out => [:dff_out_mask, :l1clk]
  port :dff_out_mask_scanin => [:dff_out_mask, :scan_in]
  port :siclk => [:dff_out_mask, :siclk]
  port :soclk => [:dff_out_mask, :soclk]
  port [:dff_out_mask, :dout] => :dff_out_mask_dout
  port [:dff_out_mask, :scan_out] => :dff_out_mask_scanout

  instance :mo_din, N2StbCm64x45CustSramMsffMoMacroWidth8
  port :mo_din_d => [:mo_din, :d]
  port :mo_din_scanin => [:mo_din, :scan_in]
  port :l1clk_in => [:mo_din, :l1clk]
  port :l1clk_free => [:mo_din, :and_clk]
  port :siclk => [:mo_din, :siclk]
  port :soclk => [:mo_din, :soclk]
  port [:mo_din, :mq] => :mo_din_mq
  port [:mo_din, :mq_l] => :mo_din_mq_l
  port [:mo_din, :scan_out] => :mo_din_scanout
  port [:mo_din, :q] => :mo_din_q
  port [:mo_din, :q_l] => :mo_din_q_l

  instance :cam_vld_din, N2StbCm64x45CustScmMsffLatMacroWidth1
  port :stb_cam_vld => [:cam_vld_din, :d]
  port :cam_vld_din_scanin => [:cam_vld_din, :scan_in]
  port :l1clk_in => [:cam_vld_din, :l1clk]
  port :siclk => [:cam_vld_din, :siclk]
  port :soclk => [:cam_vld_din, :soclk]
  port [:cam_vld_din, :latout] => :cam_vld
  port [:cam_vld_din, :scan_out] => :cam_vld_din_scanout
  port [:cam_vld_din, :q] => :cam_vld_din_q_unused
  port [:cam_vld_din, :q_l] => :cam_vld_din_q_l_unused

  instance :cam_tid_din, N2StbCm64x45CustMsffCtlMacroWidth3
  port :stb_cam_cm_tid => [:cam_tid_din, :din]
  port :l1clk_in => [:cam_tid_din, :l1clk]
  port :cam_tid_din_scanin => [:cam_tid_din, :scan_in]
  port :siclk => [:cam_tid_din, :siclk]
  port :soclk => [:cam_tid_din, :soclk]
  port [:cam_tid_din, :dout] => :cam_tid_din_dout
  port [:cam_tid_din, :scan_out] => :cam_tid_din_scanout

  instance :dff_out_addr, N2StbCm64x45CustMsffCtlMacroWidth37
  port :dff_out_addr_din => [:dff_out_addr, :din]
  port :l1clk_out => [:dff_out_addr, :l1clk]
  port :dff_out_addr_scanin => [:dff_out_addr, :scan_in]
  port :siclk => [:dff_out_addr, :siclk]
  port :soclk => [:dff_out_addr, :soclk]
  port [:dff_out_addr, :dout] => :dff_out_addr_dout
  port [:dff_out_addr, :scan_out] => :dff_out_addr_scanout

  instance :camwr_din, N2StbCm64x45CustScmMsffLatMacroFs1Width46
  port :camwr_din_d => [:camwr_din, :d]
  port :camwr_din_scanin => [:camwr_din, :scan_in]
  port :l1clk_in => [:camwr_din, :l1clk]
  port :siclk => [:camwr_din, :siclk]
  port :soclk => [:camwr_din, :soclk]
  port [:camwr_din, :latout] => :camwr_din_latout
  port [:camwr_din, :scan_out] => :camwr_din_scan_out
  port [:camwr_din, :q] => :camwr_din_q
  port [:camwr_din, :q_l] => :camwr_din_q_l

  instance :cam_array, N2StbCm64x45Array
  port :cam_rw_ptr => [:cam_array, :cam_rw_ptr]
  port :cam_rw_tid => [:cam_array, :cam_rw_tid]
  port :wptr_vld => [:cam_array, :wptr_vld]
  port :rptr_vld => [:cam_array, :rptr_vld]
  port :camwr_data => [:cam_array, :camwr_data]
  port :cam_vld => [:cam_array, :cam_vld]
  port :cam_cm_tid => [:cam_array, :cam_cm_tid]
  port :stb_cam_line_en => [:cam_array, :cam_line_en]
  port :cam_ldq => [:cam_array, :cam_ldq]
  port [:cam_array, :stb_rdata] => :cam_array_stb_rdata
  port [:cam_array, :stb_ld_partial_raw] => :stb_ld_partial_raw
  port [:cam_array, :stb_cam_hit_ptr] => :cam_array_stb_cam_hit_ptr
  port [:cam_array, :stb_cam_hit] => :stb_cam_hit
  port [:cam_array, :stb_cam_mhit] => :stb_cam_mhit
  port :l1clk_free => [:cam_array, :clk]
  port :tcu_array_wr_inhibit => [:cam_array, :tcu_array_wr_inhibit]
  port :siclk => [:cam_array, :siclk]

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= tcu_aclk
    soclk <= tcu_bclk
    dff_out_mask_scanin <= scan_in
    mo_din_scanin <= dff_out_mask_scanout
    cam_vld_din_scanin <= mo_din_scanout
    cam_tid_din_scanin <= cam_vld_din_scanout
    dff_out_addr_scanin <= cam_tid_din_scanout
    scan_out <= camwr_din_scanout[8]
    stb_rdata_ <= rdata_in_inv_dout
    stb_rdata_ramc <= rdata_out_inv_dout
    dff_out_mask_din <= stb_rdata_[7..0]
    mo_din_d <= cat(stb_cam_rw_tid, stb_cam_rw_ptr, stb_cam_rptr_vld, stb_cam_wptr_vld)
    wptr_vld <= mo_din_mq[0]
    rptr_vld <= mo_din_mq[1]
    cam_rw_ptr <= mo_din_mq[4..2]
    cam_rw_tid <= mo_din_mq[7..5]
    mo_din_mq_l_unused <= mo_din_mq_l
    mo_din_q_unused <= mo_din_q
    mo_din_q_l_unused <= mo_din_q_l
    cam_cm_tid <= cam_tid_din_dout
    dff_out_addr_din <= stb_rdata_[44..8]
    camwr_din_d <= cat(stb_camwr_data, stb_quad_ld_cam)
    cam_ldq <= camwr_din_latout[0]
    camwr_data <= camwr_din_latout[45..1]
    camwr_din_scanout <= camwr_din_scan_out
    camwr_din_q_unused <= camwr_din_q
    camwr_din_q_l_unused <= camwr_din_q_l
    stb_rdata <= cam_array_stb_rdata
    stb_cam_hit_ptr <= cam_array_stb_cam_hit_ptr
    camwr_din_scanin_1_1 <= camwr_din_scanout[45]
    camwr_din_scanin_2_2 <= camwr_din_scanout[1]
    camwr_din_scanin_3_3 <= camwr_din_scanout[2]
    camwr_din_scanin_4_4 <= camwr_din_scanout[3]
    camwr_din_scanin_5_5 <= camwr_din_scanout[4]
    camwr_din_scanin_6_6 <= camwr_din_scanout[5]
    camwr_din_scanin_7_7 <= camwr_din_scanout[6]
    camwr_din_scanin_8_8 <= camwr_din_scanout[7]
    camwr_din_scanin_9_9 <= camwr_din_scanout[0]
    camwr_din_scanin_10_10 <= camwr_din_scanout[9]
    camwr_din_scanin_11_11 <= camwr_din_scanout[10]
    camwr_din_scanin_12_12 <= camwr_din_scanout[11]
    camwr_din_scanin_13_13 <= camwr_din_scanout[12]
    camwr_din_scanin_14_14 <= camwr_din_scanout[13]
    camwr_din_scanin_15_15 <= camwr_din_scanout[14]
    camwr_din_scanin_16_16 <= camwr_din_scanout[15]
    camwr_din_scanin_17_17 <= camwr_din_scanout[16]
    camwr_din_scanin_18_18 <= camwr_din_scanout[17]
    camwr_din_scanin_19_19 <= camwr_din_scanout[18]
    camwr_din_scanin_20_20 <= camwr_din_scanout[19]
    camwr_din_scanin_21_21 <= camwr_din_scanout[20]
    camwr_din_scanin_22_22 <= camwr_din_scanout[21]
    camwr_din_scanin_23_23 <= camwr_din_scanout[22]
    camwr_din_scanin_24_24 <= camwr_din_scanout[23]
    camwr_din_scanin_25_25 <= camwr_din_scanout[24]
    camwr_din_scanin_26_26 <= camwr_din_scanout[25]
    camwr_din_scanin_27_27 <= camwr_din_scanout[26]
    camwr_din_scanin_28_28 <= camwr_din_scanout[27]
    camwr_din_scanin_29_29 <= camwr_din_scanout[28]
    camwr_din_scanin_30_30 <= camwr_din_scanout[29]
    camwr_din_scanin_31_31 <= camwr_din_scanout[30]
    camwr_din_scanin_32_32 <= camwr_din_scanout[31]
    camwr_din_scanin_33_33 <= camwr_din_scanout[32]
    camwr_din_scanin_34_34 <= camwr_din_scanout[33]
    camwr_din_scanin_35_35 <= camwr_din_scanout[34]
    camwr_din_scanin_36_36 <= camwr_din_scanout[35]
    camwr_din_scanin_37_37 <= camwr_din_scanout[36]
    camwr_din_scanin_38_38 <= camwr_din_scanout[37]
    camwr_din_scanin_39_39 <= camwr_din_scanout[38]
    camwr_din_scanin_40_40 <= camwr_din_scanout[39]
    camwr_din_scanin_41_41 <= camwr_din_scanout[40]
    camwr_din_scanin_42_42 <= camwr_din_scanout[41]
    camwr_din_scanin_43_43 <= camwr_din_scanout[42]
    camwr_din_scanin_44_44 <= camwr_din_scanout[43]
    camwr_din_scanin_45_45 <= camwr_din_scanout[44]
    camwr_din_scanin <= cat(
      camwr_din_scanin_45_45, camwr_din_scanin_44_44, camwr_din_scanin_43_43, camwr_din_scanin_42_42,
      camwr_din_scanin_41_41, camwr_din_scanin_40_40, camwr_din_scanin_39_39, camwr_din_scanin_38_38,
      camwr_din_scanin_37_37, camwr_din_scanin_36_36, camwr_din_scanin_35_35, camwr_din_scanin_34_34,
      camwr_din_scanin_33_33, camwr_din_scanin_32_32, camwr_din_scanin_31_31, camwr_din_scanin_30_30,
      camwr_din_scanin_29_29, camwr_din_scanin_28_28, camwr_din_scanin_27_27, camwr_din_scanin_26_26,
      camwr_din_scanin_25_25, camwr_din_scanin_24_24, camwr_din_scanin_23_23, camwr_din_scanin_22_22,
      camwr_din_scanin_21_21, camwr_din_scanin_20_20, camwr_din_scanin_19_19, camwr_din_scanin_18_18,
      camwr_din_scanin_17_17, camwr_din_scanin_16_16, camwr_din_scanin_15_15, camwr_din_scanin_14_14,
      camwr_din_scanin_13_13, camwr_din_scanin_12_12, camwr_din_scanin_11_11, camwr_din_scanin_10_10,
      camwr_din_scanin_9_9, camwr_din_scanin_8_8, camwr_din_scanin_7_7, camwr_din_scanin_6_6,
      camwr_din_scanin_5_5, camwr_din_scanin_4_4, camwr_din_scanin_3_3, camwr_din_scanin_2_2,
      camwr_din_scanin_1_1, dff_out_addr_scanout
    )
    stb_rdata_ramc_ <= cat(dff_out_addr_dout, dff_out_mask_dout)
  end
end
