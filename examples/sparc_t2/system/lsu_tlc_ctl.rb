# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_tlc_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_tlc_ctl.v:35 (fixed configuration)
class LsuTlcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_tlc_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  input :mmu_dtlb_reload
  input :tld_demap_control0, width: 3
  input :tld_demap_control1, width: 4
  input :tld_use_secondary_context0
  input :tld_index_valid
  input :lsu_lsu_pmen_
  input :lsu_asi_error_inject_b31
  input :lsu_asi_error_inject_b27
  input :lsu_asi_error_inject_b26
  input :dcc_tlb_rw_index_e
  input :lbist_run
  input :mbi_run
  input :mbi_dtb_write_en
  input :mbi_repl_write
  input :mbi_dis_clr_ubit
  input :mbi_cambist_run
  input :mbi_dtb_demap_en
  input :mbi_demap_type, width: 2
  output :scan_out
  output :tlc_wr_u_en
  output :tlc_rw_index_vld
  output :tlc_demap
  output :tlc_demap_context
  output :tlc_demap_all
  output :tlc_demap_real
  output :tlc_sel_demap_tag_c0
  output :tlc_sel_demap_tag_c1
  output :tlc_sel_write_tag
  output :tlc_sel_dm_tag
  output :tlc_sel_wr_dm_bist
  output :tlc_sel_tte_tag
  output :tlc_use_primary_context_c0
  output :tlc_use_secondary_context_c0
  output :tlc_wr_or_demap
  output :tlc_write_next
  output :tlc_tte0_clken
  output :tlc_tte1_clken
  output :tlc_tag_error_inj
  output :tlc_data_error_inj
  output :tlc_mbi_run
  output :tlc_dis_clr_ubit
  output :lsu_sel_lsu_addr_e

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :reload0_latch_scanin
  wire :reload0_latch_scanout
  wire :reload0
  wire :reload1_latch_scanin
  wire :reload1_latch_scanout
  wire :reload1
  wire :demap_c0, width: 3
  wire :demap_c1, width: 4
  wire :wr_vld_in
  wire :sel_wr_dm_bist_next
  wire :dm_tag_in
  wire :wr_vld_latch_scanin
  wire :wr_vld_latch_scanout
  wire :wr_vld
  wire :demap_context
  wire :demap_all
  wire :demap_real
  wire :sel_demap_tag_d
  wire :override_context0
  wire :tag_error_inj
  wire :data_error_inj
  wire :error_inj_latch_scanin
  wire :error_inj_latch_scanout
  wire :bist_latch_scanin
  wire :bist_latch_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :clkgen_l1en
  wire :wr_vld_latch_din, width: 3
  wire :wr_vld_latch_dout, width: 3
  wire :error_inj_latch_din, width: 2
  wire :error_inj_latch_dout, width: 2

  instance :clkgen, LsuTlcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :reload0_latch, LsuTlcCtlMsffCtlMacroWidth1
  port :mmu_dtlb_reload => [:reload0_latch, :din]
  port :l1clk => [:reload0_latch, :l1clk]
  port :reload0_latch_scanin => [:reload0_latch, :scan_in]
  port :siclk => [:reload0_latch, :siclk]
  port :soclk => [:reload0_latch, :soclk]
  port [:reload0_latch, :dout] => :reload0
  port [:reload0_latch, :scan_out] => :reload0_latch_scanout

  instance :reload1_latch, LsuTlcCtlMsffCtlMacroWidth1
  port :reload0 => [:reload1_latch, :din]
  port :l1clk => [:reload1_latch, :l1clk]
  port :reload1_latch_scanin => [:reload1_latch, :scan_in]
  port :siclk => [:reload1_latch, :siclk]
  port :soclk => [:reload1_latch, :soclk]
  port [:reload1_latch, :dout] => :reload1
  port [:reload1_latch, :scan_out] => :reload1_latch_scanout

  instance :wr_vld_latch, LsuTlcCtlMsffCtlMacroWidth3
  port :wr_vld_latch_din => [:wr_vld_latch, :din]
  port :l1clk => [:wr_vld_latch, :l1clk]
  port :wr_vld_latch_scanin => [:wr_vld_latch, :scan_in]
  port :siclk => [:wr_vld_latch, :siclk]
  port :soclk => [:wr_vld_latch, :soclk]
  port [:wr_vld_latch, :dout] => :wr_vld_latch_dout
  port [:wr_vld_latch, :scan_out] => :wr_vld_latch_scanout

  instance :error_inj_latch, LsuTlcCtlMsffCtlMacroWidth2
  port :error_inj_latch_din => [:error_inj_latch, :din]
  port :l1clk => [:error_inj_latch, :l1clk]
  port :error_inj_latch_scanin => [:error_inj_latch, :scan_in]
  port :siclk => [:error_inj_latch, :siclk]
  port :soclk => [:error_inj_latch, :soclk]
  port [:error_inj_latch, :dout] => :error_inj_latch_dout
  port [:error_inj_latch, :scan_out] => :error_inj_latch_scanout

  instance :bist_latch, LsuTlcCtlMsffCtlMacroWidth1
  port :mbi_run => [:bist_latch, :din]
  port :l1clk => [:bist_latch, :l1clk]
  port :bist_latch_scanin => [:bist_latch, :scan_in]
  port :siclk => [:bist_latch, :siclk]
  port :soclk => [:bist_latch, :soclk]
  port [:bist_latch, :dout] => :tlc_mbi_run
  port [:bist_latch, :scan_out] => :bist_latch_scanout

  instance :spares, LsuTlcCtlSpareCtlMacroNum1
  port :l1clk => [:spares, :l1clk]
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
    demap_c0 <= tld_demap_control0
    demap_c1 <= tld_demap_control1
    wr_vld_in <= ((reload1 & (~demap_c1[2])) & (~tlc_mbi_run))
    tlc_write_next <= wr_vld_in
    sel_wr_dm_bist_next <= ((wr_vld_in | reload0) | tlc_mbi_run)
    dm_tag_in <= (~(wr_vld_in | tlc_mbi_run))
    lsu_sel_lsu_addr_e <= tlc_sel_wr_dm_bist
    demap_context <= (((reload1 & demap_c1[2]) & (~demap_c1[1])) & demap_c1[0])
    demap_all <= (((reload1 & demap_c1[2]) & demap_c1[1]) & (~demap_c1[0]))
    demap_real <= (((reload1 & demap_c1[2]) & demap_c1[1]) & demap_c1[0])
    sel_demap_tag_d <= (((reload1 & demap_c1[2]) & (~demap_c1[3])) | (((reload1 & (~demap_c1[2])) & (~demap_c1[1])) & (~demap_c1[0])))
    tlc_sel_demap_tag_c0 <= (((reload1 & demap_c1[2]) & demap_c1[3]) | ((reload1 & (~demap_c1[2])) & demap_c1[0]))
    tlc_sel_demap_tag_c1 <= (((reload1 & (~demap_c1[2])) & demap_c1[1]) & (~demap_c1[0]))
    tlc_sel_write_tag <= wr_vld
    tlc_sel_tte_tag <= ((wr_vld | sel_demap_tag_d) | tlc_mbi_run)
    override_context0 <= ((reload0 & (~demap_c0[2])) & (demap_c0[1] | demap_c0[0]))
    tlc_use_primary_context_c0 <= ((override_context0 & (~tld_use_secondary_context0)) | ((reload0 & demap_c0[2]) & (~tld_use_secondary_context0)))
    tlc_use_secondary_context_c0 <= ((override_context0 & tld_use_secondary_context0) | ((reload0 & demap_c0[2]) & tld_use_secondary_context0))
    tlc_demap <= mux(tlc_mbi_run, (mbi_cambist_run & mbi_dtb_demap_en), reload1)
    tlc_demap_context <= mux(tlc_mbi_run, ((mbi_cambist_run & mbi_dtb_demap_en) & (mbi_demap_type == lit(2, width: 2))), demap_context)
    tlc_demap_all <= mux(tlc_mbi_run, ((mbi_cambist_run & mbi_dtb_demap_en) & (mbi_demap_type == lit(3, width: 2))), demap_all)
    tlc_demap_real <= mux(tlc_mbi_run, ((mbi_cambist_run & mbi_dtb_demap_en) & (mbi_demap_type == lit(1, width: 2))), demap_real)
    tlc_wr_u_en <= mux(tlc_mbi_run, mbi_dtb_write_en, wr_vld)
    tlc_rw_index_vld <= (mux(tlc_mbi_run, (~mbi_repl_write), (dcc_tlb_rw_index_e | (wr_vld & tld_index_valid))) | lbist_run)
    tlc_wr_or_demap <= (reload0 | wr_vld_in)
    tlc_tte0_clken <= ((mmu_dtlb_reload | reload0) | lsu_lsu_pmen_)
    tlc_tte1_clken <= ((reload0 | reload1) | lsu_lsu_pmen_)
    tag_error_inj <= ((lsu_asi_error_inject_b31 & lsu_asi_error_inject_b26) & wr_vld_in)
    data_error_inj <= ((lsu_asi_error_inject_b31 & lsu_asi_error_inject_b27) & wr_vld_in)
    tlc_dis_clr_ubit <= (tlc_mbi_run & mbi_dis_clr_ubit)
    reload0_latch_scanin <= scan_in
    reload1_latch_scanin <= reload0_latch_scanout
    wr_vld_latch_scanin <= reload1_latch_scanout
    error_inj_latch_scanin <= wr_vld_latch_scanout
    bist_latch_scanin <= error_inj_latch_scanout
    spares_scanin <= bist_latch_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    wr_vld_latch_din <= cat(wr_vld_in, dm_tag_in, sel_wr_dm_bist_next)
    tlc_sel_wr_dm_bist <= wr_vld_latch_dout[0]
    tlc_sel_dm_tag <= wr_vld_latch_dout[1]
    wr_vld <= wr_vld_latch_dout[2]
    error_inj_latch_din <= cat(tag_error_inj, data_error_inj)
    tlc_data_error_inj <= error_inj_latch_dout[0]
    tlc_tag_error_inj <= error_inj_latch_dout[1]
  end
end
