# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_tel_dp.v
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

# design/sys/iop/spc/tlu/rtl/tlu_tel_dp.v:35 (fixed configuration)
class TluTelDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_tel_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :trl_tel_en
  input :asi_mbist_tel_en
  input :ted_syndrome, width: 16
  input :tsa_ecc, width: 16
  input :ted0_cecc_err
  input :ted0_uecc_err
  input :ted0_uecc_err_
  input :ted1_cecc_err
  input :ted1_uecc_err
  input :ted1_uecc_err_
  input :trl_tsacu_en_in, width: 4
  output :scan_out
  output :tel_syndrome, width: 16
  output :tel_ecc, width: 16
  output :tel_crit_ecc, width: 16
  output :tel_tsac
  output :tel_tsau
  output :tel_tsacu_exc, width: 4
  output :tel_tsac_exc, width: 4
  output :tel_tsau_exc, width: 4

  wire :pce_ov
  wire :clk
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :en
  wire :tsa_ecc_minbuf, width: 16
  wire :trl_tsacu_en_in_minbuf, width: 4
  wire :ecc_lat_scanin
  wire :ecc_lat_scanout
  wire :tsac_in
  wire :tsau_in
  wire :rd_ecc, width: 16
  wire :tsacu_en, width: 4
  wire :tsac
  wire :tsau
  wire :cecc_or_
  wire :tsac_exc_, width: 4
  wire :tsau_exc_, width: 4
  wire :vss
  wire :vdd
  wire :ecc_lat_minbuff_din, width: 20
  wire :ecc_lat_minbuff_dout, width: 20
  wire :ecc_lat_din, width: 38
  wire :ecc_lat_dout, width: 38
  wire :ecc_buf_dout, width: 16
  wire :tsac_exc_b_nand_din0, width: 4
  wire :tsac_exc_b_nand_dout, width: 4
  wire :tsau_exc_b_nand_din0, width: 4
  wire :tsau_exc_b_nand_dout, width: 4
  wire :tsac_exc_inv_dout, width: 4
  wire :tsau_exc_inv_dout, width: 4
  wire :tsacu_exc_nand_dout, width: 4

  instance :en_or, TluTelDpOrMacroPorts2Width1
  port :trl_tel_en => [:en_or, :din0]
  port :asi_mbist_tel_en => [:en_or, :din1]
  port [:en_or, :dout] => :en

  instance :ecc_lat_minbuff, TluTelDpBuffMacroMinbuff1Width20
  port :ecc_lat_minbuff_din => [:ecc_lat_minbuff, :din]
  port [:ecc_lat_minbuff, :dout] => :ecc_lat_minbuff_dout

  instance :ecc_lat, TluTelDpMsffMacroWidth38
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

  instance :ecc_buf, TluTelDpBuffMacroRep1Width16
  port :rd_ecc => [:ecc_buf, :din]
  port [:ecc_buf, :dout] => :ecc_buf_dout

  instance :tsau_in_nand, TluTelDpNandMacroPorts2Width1
  port :ted0_uecc_err_ => [:tsau_in_nand, :din0]
  port :ted1_uecc_err_ => [:tsau_in_nand, :din1]
  port [:tsau_in_nand, :dout] => :tsau_in

  instance :cecc_or_inv_nor, TluTelDpNorMacroPorts2Width1
  port :ted0_cecc_err => [:cecc_or_inv_nor, :din0]
  port :ted1_cecc_err => [:cecc_or_inv_nor, :din1]
  port [:cecc_or_inv_nor, :dout] => :cecc_or_

  instance :tsac_in_nor, TluTelDpNorMacroPorts3Width1
  port :cecc_or_ => [:tsac_in_nor, :din0]
  port :ted0_uecc_err => [:tsac_in_nor, :din1]
  port :ted1_uecc_err => [:tsac_in_nor, :din2]
  port [:tsac_in_nor, :dout] => :tsac_in

  instance :tsac_buf, TluTelDpBuffMacroRep1Width1
  port :tsac => [:tsac_buf, :din]
  port [:tsac_buf, :dout] => :tel_tsac

  instance :tsau_buf, TluTelDpBuffMacroRep1Width1
  port :tsau => [:tsau_buf, :din]
  port [:tsau_buf, :dout] => :tel_tsau

  instance :tsac_exc_b_nand, TluTelDpNandMacroPorts2Width4
  port :tsac_exc_b_nand_din0 => [:tsac_exc_b_nand, :din0]
  port :tsacu_en => [:tsac_exc_b_nand, :din1]
  port [:tsac_exc_b_nand, :dout] => :tsac_exc_b_nand_dout

  instance :tsau_exc_b_nand, TluTelDpNandMacroPorts2Width4
  port :tsau_exc_b_nand_din0 => [:tsau_exc_b_nand, :din0]
  port :tsacu_en => [:tsau_exc_b_nand, :din1]
  port [:tsau_exc_b_nand, :dout] => :tsau_exc_b_nand_dout

  instance :tsac_exc_inv, TluTelDpInvMacroWidth4
  port :tsac_exc_ => [:tsac_exc_inv, :din]
  port [:tsac_exc_inv, :dout] => :tsac_exc_inv_dout

  instance :tsau_exc_inv, TluTelDpInvMacroWidth4
  port :tsau_exc_ => [:tsau_exc_inv, :din]
  port [:tsau_exc_inv, :dout] => :tsau_exc_inv_dout

  instance :tsacu_exc_nand, TluTelDpNandMacroPorts2Width4
  port :tsac_exc_ => [:tsacu_exc_nand, :din0]
  port :tsau_exc_ => [:tsacu_exc_nand, :din1]
  port [:tsacu_exc_nand, :dout] => :tsacu_exc_nand_dout

  behavior do
    pce_ov <= tcu_pce_ov
    clk <= l2clk
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    tel_crit_ecc <= rd_ecc
    ecc_lat_scanin <= scan_in
    scan_out <= ecc_lat_scanout
    ecc_lat_minbuff_din <= cat(tsa_ecc, trl_tsacu_en_in)
    trl_tsacu_en_in_minbuf <= ecc_lat_minbuff_dout[3..0]
    tsa_ecc_minbuf <= ecc_lat_minbuff_dout[19..4]
    ecc_lat_din <= cat(tsa_ecc_minbuf, trl_tsacu_en_in_minbuf, tsac_in, tsau_in, ted_syndrome)
    tel_syndrome <= ecc_lat_dout[15..0]
    tsau <= ecc_lat_dout[16]
    tsac <= ecc_lat_dout[17]
    tsacu_en <= ecc_lat_dout[21..18]
    rd_ecc <= ecc_lat_dout[37..22]
    tel_ecc <= ecc_buf_dout
    tsac_exc_b_nand_din0 <= tsac.replicate(4)
    tsac_exc_ <= tsac_exc_b_nand_dout
    tsau_exc_b_nand_din0 <= tsau.replicate(4)
    tsau_exc_ <= tsau_exc_b_nand_dout
    tel_tsac_exc <= tsac_exc_inv_dout
    tel_tsau_exc <= tsau_exc_inv_dout
    tel_tsacu_exc <= tsacu_exc_nand_dout
  end
end
