# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_mel_dp.v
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

# design/sys/iop/spc/mmu/rtl/mmu_mel_dp.v:35 (fixed configuration)
class MmuMelDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_mel_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tlu_cerer_mrau
  input :tlu_cerer_hwtwmu
  input :mra_parity, width: 2
  input :med0_parity_err
  input :med1_parity_err
  output :scan_out
  output :mel_crit_parity, width: 2
  output :mel_parity, width: 2
  output :mel_parity_err
  output :mel_htc_parity_err

  wire :pce_ov
  wire :clk
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :en
  wire :ecc_lat_scanin
  wire :ecc_lat_scanout
  wire :parity_err_in
  wire :parity_err_for_htc_in
  wire :rd_parity, width: 2
  wire :parity_err
  wire :parity_err_for_htc
  wire :cerer_mrau_
  wire :cerer_hwtwmu_
  wire :pparity_err_
  wire :vss
  wire :vdd
  wire :ecc_lat_din, width: 4
  wire :ecc_lat_dout, width: 4
  wire :parity_buf_dout, width: 2

  instance :ecc_lat, MmuMelDpMsffMacroWidth4
  port :ecc_lat_din => [:ecc_lat, :din]
  port :clk => [:ecc_lat, :clk]
  port :en => [:ecc_lat, :en]
  port :se => [:ecc_lat, :se]
  port :ecc_lat_scanin => [:ecc_lat, :scan_in]
  port :siclk => [:ecc_lat, :siclk]
  port :soclk => [:ecc_lat, :soclk]
  port :pce_ov => [:ecc_lat, :pce_ov]
  port :stop => [:ecc_lat, :stop]
  port [:ecc_lat, :dout] => :ecc_lat_dout
  port [:ecc_lat, :scan_out] => :ecc_lat_scanout

  instance :parity_buf, MmuMelDpBuffMacroRep1Width2
  port :rd_parity => [:parity_buf, :din]
  port [:parity_buf, :dout] => :parity_buf_dout

  instance :cerer_mrau_inv, MmuMelDpInvMacroWidth1
  port :tlu_cerer_mrau => [:cerer_mrau_inv, :din]
  port [:cerer_mrau_inv, :dout] => :cerer_mrau_

  instance :cerer_hwtwmu_inv, MmuMelDpInvMacroWidth1
  port :tlu_cerer_hwtwmu => [:cerer_hwtwmu_inv, :din]
  port [:cerer_hwtwmu_inv, :dout] => :cerer_hwtwmu_

  instance :parity_err_inv_nor, MmuMelDpNorMacroPorts2Width1
  port :med0_parity_err => [:parity_err_inv_nor, :din0]
  port :med1_parity_err => [:parity_err_inv_nor, :din1]
  port [:parity_err_inv_nor, :dout] => :pparity_err_

  instance :mrau_in_nor, MmuMelDpNorMacroPorts2Width1
  port :pparity_err_ => [:mrau_in_nor, :din0]
  port :cerer_mrau_ => [:mrau_in_nor, :din1]
  port [:mrau_in_nor, :dout] => :parity_err_in

  instance :parity_err_for_htc_in_nor, MmuMelDpNorMacroPorts2Width1
  port :pparity_err_ => [:parity_err_for_htc_in_nor, :din0]
  port :cerer_hwtwmu_ => [:parity_err_for_htc_in_nor, :din1]
  port [:parity_err_for_htc_in_nor, :dout] => :parity_err_for_htc_in

  behavior do
    pce_ov <= tcu_pce_ov
    clk <= l2clk
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    en <= lit(1, width: 1)
    mel_crit_parity <= rd_parity
    mel_parity_err <= parity_err
    mel_htc_parity_err <= parity_err_for_htc
    ecc_lat_scanin <= scan_in
    scan_out <= ecc_lat_scanout
    ecc_lat_din <= cat(mra_parity, parity_err_in, parity_err_for_htc_in)
    parity_err_for_htc <= ecc_lat_dout[0]
    parity_err <= ecc_lat_dout[1]
    rd_parity <= ecc_lat_dout[3..2]
    mel_parity <= parity_buf_dout
  end
end
