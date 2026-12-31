# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_cms_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_cms_ctl.v:35 (fixed configuration)
class IfuFtuCmsCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_cms_ctl"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :lsu_ic_enable, width: 8
  input :lsu_ifu_direct_map
  input :agd_direct_map_rep_way, width: 3
  input :ftp_curr_fetch_thr_f, width: 8
  input :ftu_agc_thr0_cmiss_c
  input :ftu_agc_thr1_cmiss_c
  input :ftu_agc_thr2_cmiss_c
  input :ftu_agc_thr3_cmiss_c
  input :ftu_agc_thr4_cmiss_c
  input :ftu_agc_thr5_cmiss_c
  input :ftu_agc_thr6_cmiss_c
  input :ftu_agc_thr7_cmiss_c
  input :cmu_ic_data_parity, width: 8
  input :ftu_paddr_unq, width: 3
  input :agc_any_invalidation_req_f
  input :itb_tte_cp_c
  input :itc_bypass_bf
  input :cmu_l2_err, width: 2
  input :tlu_cerer_icl2u
  input :tlu_cerer_icl2nd
  output :ftu_thrx_un_cacheable
  output :ftu_rep_way, width: 3
  output :cms_ic_modified_parity, width: 8
  output :ftu_paddr, width: 3
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk
  wire :itb_tte_cp_c_q
  wire :itb_bypass_c
  wire :ic_disabled_c
  wire :any_invalidation_req_c_l
  wire :flip_parity_ff
  wire :any_miss
  wire :rep_way_inc, width: 3
  wire :sel_miss
  wire :ifu_direct_map_ff
  wire :sel_direct_map
  wire :sel_hold
  wire :rep_way_in, width: 3
  wire :flip_parity
  wire :cerer_icl2u_ff
  wire :cerer_icl2nd_ff
  wire :any_invalidation_req_f_l
  wire :rep_way_reg_scanin
  wire :rep_way_reg_scanout
  wire :itb_bypass_f
  wire :ic_enable_reg_scanin
  wire :ic_enable_reg_scanout
  wire :cms_icache_enable, width: 8
  wire :ic_disabled_f
  wire :ic_disabled_reg_scanin
  wire :ic_disabled_reg_scanout
  wire :se
  wire :spares_scanin
  wire :spares_scanout
  wire :clkgen_l1en
  wire :rep_way_reg_din, width: 10
  wire :rep_way_reg_dout, width: 10
  wire :ic_enable_reg_dout, width: 8
  wire :rep_way_inc_0_0
  wire :rep_way_inc_1_1
  wire :rep_way_inc_2_2

  instance :clkgen, IfuFtuCmsCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :rep_way_reg, IfuFtuCmsCtlMsffCtlMacroWidth10
  port :rep_way_reg_din => [:rep_way_reg, :din]
  port :l1clk => [:rep_way_reg, :l1clk]
  port :rep_way_reg_scanin => [:rep_way_reg, :scan_in]
  port :siclk => [:rep_way_reg, :siclk]
  port :soclk => [:rep_way_reg, :soclk]
  port [:rep_way_reg, :dout] => :rep_way_reg_dout
  port [:rep_way_reg, :scan_out] => :rep_way_reg_scanout

  instance :ic_enable_reg, IfuFtuCmsCtlMsffCtlMacroWidth8
  port :lsu_ic_enable => [:ic_enable_reg, :din]
  port :l1clk => [:ic_enable_reg, :l1clk]
  port :ic_enable_reg_scanin => [:ic_enable_reg, :scan_in]
  port :siclk => [:ic_enable_reg, :siclk]
  port :soclk => [:ic_enable_reg, :soclk]
  port [:ic_enable_reg, :dout] => :ic_enable_reg_dout
  port [:ic_enable_reg, :scan_out] => :ic_enable_reg_scanout

  instance :ic_disabled_reg, IfuFtuCmsCtlMsffCtlMacroWidth1
  port :ic_disabled_f => [:ic_disabled_reg, :din]
  port :l1clk => [:ic_disabled_reg, :l1clk]
  port :ic_disabled_reg_scanin => [:ic_disabled_reg, :scan_in]
  port :siclk => [:ic_disabled_reg, :siclk]
  port :soclk => [:ic_disabled_reg, :soclk]
  port [:ic_disabled_reg, :dout] => :ic_disabled_c
  port [:ic_disabled_reg, :scan_out] => :ic_disabled_reg_scanout

  instance :spares, IfuFtuCmsCtlSpareCtlMacroNum1
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    itb_tte_cp_c_q <= (itb_tte_cp_c | itb_bypass_c)
    ftu_thrx_un_cacheable <= (((ftu_paddr[2] | ic_disabled_c) | (~itb_tte_cp_c_q)) & any_invalidation_req_c_l)
    cms_ic_modified_parity <= (cmu_ic_data_parity ^ flip_parity_ff.replicate(8))
    _any_miss_1 = ((((ftu_agc_thr7_cmiss_c | ftu_agc_thr6_cmiss_c) | ftu_agc_thr5_cmiss_c) | ftu_agc_thr4_cmiss_c) | ftu_agc_thr3_cmiss_c)
    any_miss <= (((_any_miss_1 | ftu_agc_thr2_cmiss_c) | ftu_agc_thr1_cmiss_c) | ftu_agc_thr0_cmiss_c)
    sel_miss <= (any_miss & (~ifu_direct_map_ff))
    sel_direct_map <= ifu_direct_map_ff
    sel_hold <= ((~any_miss) & (~ifu_direct_map_ff))
    _rep_way_in_2 = ((sel_miss.replicate(3) & rep_way_inc) | (sel_direct_map.replicate(3) & agd_direct_map_rep_way))
    rep_way_in <= (_rep_way_in_2 | (sel_hold.replicate(3) & ftu_rep_way))
    flip_parity <= (((cmu_l2_err[1] & (~cmu_l2_err[0])) & cerer_icl2u_ff) | ((cmu_l2_err[1] & cmu_l2_err[0]) & cerer_icl2nd_ff))
    any_invalidation_req_f_l <= (~agc_any_invalidation_req_f)
    ftu_paddr <= (ftu_paddr_unq & any_invalidation_req_c_l.replicate(3))
    _ic_disabled_f_3 = ((ftp_curr_fetch_thr_f[0] & (~cms_icache_enable[0])) | (ftp_curr_fetch_thr_f[1] & (~cms_icache_enable[1])))
    _ic_disabled_f_4 = ((_ic_disabled_f_3 | (ftp_curr_fetch_thr_f[2] & (~cms_icache_enable[2]))) | (ftp_curr_fetch_thr_f[3] & (~cms_icache_enable[3])))
    _ic_disabled_f_5 = ((_ic_disabled_f_4 | (ftp_curr_fetch_thr_f[4] & (~cms_icache_enable[4]))) | (ftp_curr_fetch_thr_f[5] & (~cms_icache_enable[5])))
    ic_disabled_f <= ((_ic_disabled_f_5 | (ftp_curr_fetch_thr_f[6] & (~cms_icache_enable[6]))) | (ftp_curr_fetch_thr_f[7] & (~cms_icache_enable[7])))
    se <= tcu_scan_en
    rep_way_reg_scanin <= scan_in
    ic_enable_reg_scanin <= rep_way_reg_scanout
    ic_disabled_reg_scanin <= ic_enable_reg_scanout
    spares_scanin <= ic_disabled_reg_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    rep_way_reg_din <= cat(
      rep_way_in, flip_parity, lsu_ifu_direct_map, itc_bypass_bf, itb_bypass_f,
      any_invalidation_req_f_l, tlu_cerer_icl2u, tlu_cerer_icl2nd
    )
    cerer_icl2nd_ff <= rep_way_reg_dout[0]
    cerer_icl2u_ff <= rep_way_reg_dout[1]
    any_invalidation_req_c_l <= rep_way_reg_dout[2]
    itb_bypass_c <= rep_way_reg_dout[3]
    itb_bypass_f <= rep_way_reg_dout[4]
    ifu_direct_map_ff <= rep_way_reg_dout[5]
    flip_parity_ff <= rep_way_reg_dout[6]
    ftu_rep_way <= rep_way_reg_dout[9..7]
    cms_icache_enable <= ic_enable_reg_dout
    rep_way_inc_0_0 <= (~ftu_rep_way[0])
    rep_way_inc_1_1 <= ((ftu_rep_way[1] & (~ftu_rep_way[0])) | ((~ftu_rep_way[1]) & ftu_rep_way[0]))
    _rep_way_inc_2_2_6 = ((((~ftu_rep_way[2]) & ftu_rep_way[1]) & ftu_rep_way[0]) | (ftu_rep_way[2] & (~ftu_rep_way[0])))
    rep_way_inc_2_2 <= (_rep_way_inc_2_2_6 | (ftu_rep_way[2] & (~ftu_rep_way[1])))
    rep_way_inc <= cat(rep_way_inc_2_2, rep_way_inc_1_1, rep_way_inc_0_0)
  end
end
