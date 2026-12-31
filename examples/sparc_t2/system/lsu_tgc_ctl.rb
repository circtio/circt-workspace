# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_tgc_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_tgc_ctl.v:35 (fixed configuration)
class LsuTgcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_tgc_ctl"
  end

  input :dva_valid_m, width: 16
  input :dva_valid2_m, width: 16
  input :lsu_va_m, width: 2
  input :lsu_va_b12to11_m, width: 2
  input :exu_lsu_address_e, width: 5
  input :dcc_ld_inst_vld_m
  input :dcc_dva_din_e
  input :dcc_dva_din2_e
  input :tgd_bist_compare
  output :tgc_cache_way_vld_m, width: 4
  output :tgc_cache_way_vld2_m, width: 4
  output :tgc_verr_b, width: 4
  output :tgc_way_sel_m, width: 2
  output :tgc_dva_rd_addr_e, width: 5
  output :tgc_dva_din, width: 32
  output :lsu_mbi_dva_fail
  output :lsu_mbi_dta_fail
  output :lsu_mbi_dtb_fail
  input :mbi_run
  input :mbi_cambist_run
  input :mbi_wdata, width: 8
  input :mbi_cmpsel, width: 2
  input :mbi_addr, width: 9
  input :mbi_dta_read_en
  input :mbi_dva_read_en
  input :mbi_dtb_read_en
  output :bist_wdata_1, width: 8
  output :bist_cmp_data, width: 8
  output :bist_cmpsel_1, width: 2
  output :bist_cmpsel_2
  output :bist_addr_1, width: 4
  output :bist_dta_cmp_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :lsu_lsu_pmen

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :ld_vld_m_clken
  wire :tgc_mbi_run
  wire :l1clk_pm1
  wire :verr_m, width: 4
  wire :dff_way_vld_scanin
  wire :dff_way_vld_scanout
  wire :local_bist_addr_1, width: 4
  wire :dva_fail
  wire :bist_dva_cmp_en
  wire :dta_fail
  wire :dtb_fail
  wire :bist_dtb_cmp_en
  wire :dff_bist_fail_scanin
  wire :dff_bist_fail_scanout
  wire :wdata_or_addr, width: 8
  wire :dff_bist_scanin
  wire :dff_bist_scanout
  wire :bist_dta_rd_1
  wire :dtb_read_en
  wire :bist_dtb_rd_1
  wire :cmp_data_in, width: 8
  wire :bist_dta_rd_2
  wire :bist_dtb_rd_2
  wire :bist_wdata_2, width: 8
  wire :spares_scanin
  wire :spares_scanout
  wire :dff_way_vld_dout, width: 4
  wire :dff_bist_fail_din, width: 3
  wire :dff_bist_fail_dout, width: 3
  wire :dff_bist_din, width: 38
  wire :dff_bist_dout, width: 38
  wire :verr_m_0_0
  wire :verr_m_1_1
  wire :verr_m_2_2
  wire :verr_m_3_3

  instance :clkgen0, LsuTgcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen0, :l2clk]
  port :ld_vld_m_clken => [:clkgen0, :l1en]
  port :pce_ov => [:clkgen0, :pce_ov]
  port :stop => [:clkgen0, :stop]
  port :se => [:clkgen0, :se]
  port [:clkgen0, :l1clk] => :l1clk_pm1

  instance :dff_way_vld, LsuTgcCtlMsffCtlMacroWidth4
  port :verr_m => [:dff_way_vld, :din]
  port :l1clk_pm1 => [:dff_way_vld, :l1clk]
  port :dff_way_vld_scanin => [:dff_way_vld, :scan_in]
  port :siclk => [:dff_way_vld, :siclk]
  port :soclk => [:dff_way_vld, :soclk]
  port [:dff_way_vld, :dout] => :dff_way_vld_dout
  port [:dff_way_vld, :scan_out] => :dff_way_vld_scanout

  instance :dff_bist_fail, LsuTgcCtlMsffCtlMacroWidth3
  port :dff_bist_fail_din => [:dff_bist_fail, :din]
  port :l1clk_pm1 => [:dff_bist_fail, :l1clk]
  port :dff_bist_fail_scanin => [:dff_bist_fail, :scan_in]
  port :siclk => [:dff_bist_fail, :siclk]
  port :soclk => [:dff_bist_fail, :soclk]
  port [:dff_bist_fail, :dout] => :dff_bist_fail_dout
  port [:dff_bist_fail, :scan_out] => :dff_bist_fail_scanout

  instance :dff_bist, LsuTgcCtlMsffCtlMacroWidth38
  port :dff_bist_din => [:dff_bist, :din]
  port :l1clk_pm1 => [:dff_bist, :l1clk]
  port :dff_bist_scanin => [:dff_bist, :scan_in]
  port :siclk => [:dff_bist, :siclk]
  port :soclk => [:dff_bist, :soclk]
  port [:dff_bist, :dout] => :dff_bist_dout
  port [:dff_bist, :scan_out] => :dff_bist_scanout

  instance :spares, LsuTgcCtlSpareCtlMacroNum1
  port :l1clk_pm1 => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    se <= tcu_scan_en
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    ld_vld_m_clken <= (((dcc_ld_inst_vld_m | mbi_run) | tgc_mbi_run) | (~lsu_lsu_pmen))
    _tgc_cache_way_vld_m_1 = (((lsu_va_m == lit(0, width: 2)).replicate(4) & dva_valid_m[3..0]) | ((lsu_va_m == lit(1, width: 2)).replicate(4) & dva_valid_m[7..4]))
    tgc_cache_way_vld_m <= ((_tgc_cache_way_vld_m_1 | ((lsu_va_m == lit(2, width: 2)).replicate(4) & dva_valid_m[11..8])) | ((lsu_va_m == lit(3, width: 2)).replicate(4) & dva_valid_m[15..12]))
    _tgc_cache_way_vld2_m_2 = (((lsu_va_m == lit(0, width: 2)).replicate(4) & dva_valid2_m[3..0]) | ((lsu_va_m == lit(1, width: 2)).replicate(4) & dva_valid2_m[7..4]))
    tgc_cache_way_vld2_m <= ((_tgc_cache_way_vld2_m_2 | ((lsu_va_m == lit(2, width: 2)).replicate(4) & dva_valid2_m[11..8])) | ((lsu_va_m == lit(3, width: 2)).replicate(4) & dva_valid2_m[15..12]))
    tgc_dva_din <= mux(tgc_mbi_run, mbi_wdata.replicate(4), cat(dcc_dva_din2_e.replicate(16), dcc_dva_din_e.replicate(16)))
    tgc_way_sel_m <= mux(tgc_mbi_run, local_bist_addr_1[3..2], lsu_va_b12to11_m)
    dva_fail <= (bist_dva_cmp_en & (cat(dva_valid_m, dva_valid2_m) != bist_wdata_1.replicate(4)))
    dta_fail <= (bist_dta_cmp_en & (~tgd_bist_compare))
    dtb_fail <= ((bist_dtb_cmp_en & (~tgd_bist_compare)) & (~mbi_cambist_run))
    tgc_dva_rd_addr_e <= mux(tgc_mbi_run, mbi_addr[4..0], exu_lsu_address_e)
    wdata_or_addr <= mux(mbi_cambist_run, mbi_addr[7..0], mbi_wdata)
    cmp_data_in <= mux(bist_dtb_rd_1, bist_wdata_2, bist_wdata_1)
    bist_addr_1 <= local_bist_addr_1
    bist_dta_cmp_en <= bist_dta_rd_2
    bist_dtb_cmp_en <= bist_dtb_rd_2
    dff_way_vld_scanin <= scan_in
    dff_bist_fail_scanin <= dff_way_vld_scanout
    dff_bist_scanin <= dff_bist_fail_scanout
    spares_scanin <= dff_bist_scanout
    scan_out <= spares_scanout
    tgc_verr_b <= dff_way_vld_dout
    dff_bist_fail_din <= cat(dta_fail, dtb_fail, dva_fail)
    lsu_mbi_dva_fail <= dff_bist_fail_dout[0]
    lsu_mbi_dtb_fail <= dff_bist_fail_dout[1]
    lsu_mbi_dta_fail <= dff_bist_fail_dout[2]
    dff_bist_din <= cat(
      mbi_run, mbi_dta_read_en, bist_dta_rd_1, mbi_dtb_read_en, dtb_read_en, bist_dtb_rd_1,
      mbi_dva_read_en, wdata_or_addr, bist_wdata_1, mbi_cmpsel, bist_cmpsel_1[0], mbi_addr[8..5],
      cmp_data_in
    )
    bist_cmp_data <= dff_bist_dout[7..0]
    local_bist_addr_1 <= dff_bist_dout[11..8]
    bist_cmpsel_2 <= dff_bist_dout[12]
    bist_cmpsel_1 <= dff_bist_dout[14..13]
    bist_wdata_2 <= dff_bist_dout[22..15]
    bist_wdata_1 <= dff_bist_dout[30..23]
    bist_dva_cmp_en <= dff_bist_dout[31]
    bist_dtb_rd_2 <= dff_bist_dout[32]
    bist_dtb_rd_1 <= dff_bist_dout[33]
    dtb_read_en <= dff_bist_dout[34]
    bist_dta_rd_2 <= dff_bist_dout[35]
    bist_dta_rd_1 <= dff_bist_dout[36]
    tgc_mbi_run <= dff_bist_dout[37]
    verr_m_0_0 <= (tgc_cache_way_vld_m[0] ^ tgc_cache_way_vld2_m[0])
    verr_m_1_1 <= (tgc_cache_way_vld_m[1] ^ tgc_cache_way_vld2_m[1])
    verr_m_2_2 <= (tgc_cache_way_vld_m[2] ^ tgc_cache_way_vld2_m[2])
    verr_m_3_3 <= (tgc_cache_way_vld_m[3] ^ tgc_cache_way_vld2_m[3])
    verr_m <= cat(verr_m_3_3, verr_m_2_2, verr_m_1_1, verr_m_0_0)
  end
end
