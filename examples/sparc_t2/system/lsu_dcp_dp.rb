# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_dcp_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_dcp_dp.v:35 (fixed configuration)
class LsuDcpDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dcp_dp"
  end

  input :lmd_fill_data_e, width: 128
  input :dcc_parity_invert, width: 8
  input :mbi_run
  input :mbi_wdata, width: 8
  output :dcp_fill_data_e, width: 128
  output :dcp_parity, width: 16

  wire :parity, width: 16
  wire :parity_e, width: 16
  wire :bist_dmux0_din0, width: 64
  wire :bist_dmux0_din1, width: 64
  wire :bist_dmux0_dout, width: 64
  wire :bist_dmux1_din0, width: 64
  wire :bist_dmux1_din1, width: 64
  wire :bist_dmux1_dout, width: 64
  wire :prty_b00_din, width: 8
  wire :prty_b00_dout
  wire :prty_b01_din, width: 8
  wire :prty_b01_dout
  wire :prty_b02_din, width: 8
  wire :prty_b02_dout
  wire :prty_b03_din, width: 8
  wire :prty_b03_dout
  wire :prty_b04_din, width: 8
  wire :prty_b04_dout
  wire :prty_b05_din, width: 8
  wire :prty_b05_dout
  wire :prty_b06_din, width: 8
  wire :prty_b06_dout
  wire :prty_b07_din, width: 8
  wire :prty_b07_dout
  wire :prty_b08_din, width: 8
  wire :prty_b08_dout
  wire :prty_b09_din, width: 8
  wire :prty_b09_dout
  wire :prty_b10_din, width: 8
  wire :prty_b10_dout
  wire :prty_b11_din, width: 8
  wire :prty_b11_dout
  wire :prty_b12_din, width: 8
  wire :prty_b12_dout
  wire :prty_b13_din, width: 8
  wire :prty_b13_dout
  wire :prty_b14_din, width: 8
  wire :prty_b14_dout
  wire :prty_b15_din, width: 8
  wire :prty_b15_dout
  wire :error_inj_din1, width: 16
  wire :error_inj_dout, width: 16
  wire :bist_pmux_din0, width: 16
  wire :bist_pmux_dout, width: 16

  instance :bist_dmux0, LsuDcpDpMuxMacroDmux32xMuxPgpePorts2Width64
  port :bist_dmux0_din0 => [:bist_dmux0, :din0]
  port :bist_dmux0_din1 => [:bist_dmux0, :din1]
  port :mbi_run => [:bist_dmux0, :sel0]
  port [:bist_dmux0, :dout] => :bist_dmux0_dout

  instance :bist_dmux1, LsuDcpDpMuxMacroDmux32xMuxPgpePorts2Width64
  port :bist_dmux1_din0 => [:bist_dmux1, :din0]
  port :bist_dmux1_din1 => [:bist_dmux1, :din1]
  port :mbi_run => [:bist_dmux1, :sel0]
  port [:bist_dmux1, :dout] => :bist_dmux1_dout

  instance :prty_b00, LsuDcpDpPrtyMacroWidth8
  port :prty_b00_din => [:prty_b00, :din]
  port [:prty_b00, :dout] => :prty_b00_dout

  instance :prty_b01, LsuDcpDpPrtyMacroWidth8
  port :prty_b01_din => [:prty_b01, :din]
  port [:prty_b01, :dout] => :prty_b01_dout

  instance :prty_b02, LsuDcpDpPrtyMacroWidth8
  port :prty_b02_din => [:prty_b02, :din]
  port [:prty_b02, :dout] => :prty_b02_dout

  instance :prty_b03, LsuDcpDpPrtyMacroWidth8
  port :prty_b03_din => [:prty_b03, :din]
  port [:prty_b03, :dout] => :prty_b03_dout

  instance :prty_b04, LsuDcpDpPrtyMacroWidth8
  port :prty_b04_din => [:prty_b04, :din]
  port [:prty_b04, :dout] => :prty_b04_dout

  instance :prty_b05, LsuDcpDpPrtyMacroWidth8
  port :prty_b05_din => [:prty_b05, :din]
  port [:prty_b05, :dout] => :prty_b05_dout

  instance :prty_b06, LsuDcpDpPrtyMacroWidth8
  port :prty_b06_din => [:prty_b06, :din]
  port [:prty_b06, :dout] => :prty_b06_dout

  instance :prty_b07, LsuDcpDpPrtyMacroWidth8
  port :prty_b07_din => [:prty_b07, :din]
  port [:prty_b07, :dout] => :prty_b07_dout

  instance :prty_b08, LsuDcpDpPrtyMacroWidth8
  port :prty_b08_din => [:prty_b08, :din]
  port [:prty_b08, :dout] => :prty_b08_dout

  instance :prty_b09, LsuDcpDpPrtyMacroWidth8
  port :prty_b09_din => [:prty_b09, :din]
  port [:prty_b09, :dout] => :prty_b09_dout

  instance :prty_b10, LsuDcpDpPrtyMacroWidth8
  port :prty_b10_din => [:prty_b10, :din]
  port [:prty_b10, :dout] => :prty_b10_dout

  instance :prty_b11, LsuDcpDpPrtyMacroWidth8
  port :prty_b11_din => [:prty_b11, :din]
  port [:prty_b11, :dout] => :prty_b11_dout

  instance :prty_b12, LsuDcpDpPrtyMacroWidth8
  port :prty_b12_din => [:prty_b12, :din]
  port [:prty_b12, :dout] => :prty_b12_dout

  instance :prty_b13, LsuDcpDpPrtyMacroWidth8
  port :prty_b13_din => [:prty_b13, :din]
  port [:prty_b13, :dout] => :prty_b13_dout

  instance :prty_b14, LsuDcpDpPrtyMacroWidth8
  port :prty_b14_din => [:prty_b14, :din]
  port [:prty_b14, :dout] => :prty_b14_dout

  instance :prty_b15, LsuDcpDpPrtyMacroWidth8
  port :prty_b15_din => [:prty_b15, :din]
  port [:prty_b15, :dout] => :prty_b15_dout

  instance :error_inj, LsuDcpDpXorMacroStack16lWidth16
  port :parity => [:error_inj, :din0]
  port :error_inj_din1 => [:error_inj, :din1]
  port [:error_inj, :dout] => :error_inj_dout

  instance :bist_pmux, LsuDcpDpMuxMacroDmux32xMuxPgpePorts2Stack16lWidth16
  port :bist_pmux_din0 => [:bist_pmux, :din0]
  port :parity_e => [:bist_pmux, :din1]
  port :mbi_run => [:bist_pmux, :sel0]
  port [:bist_pmux, :dout] => :bist_pmux_dout

  behavior do
    bist_dmux0_din0 <= mbi_wdata.replicate(8)
    bist_dmux0_din1 <= lmd_fill_data_e[127..64]
    bist_dmux1_din0 <= mbi_wdata.replicate(8)
    bist_dmux1_din1 <= lmd_fill_data_e[63..0]
    prty_b00_din <= lmd_fill_data_e[7..0]
    prty_b01_din <= lmd_fill_data_e[15..8]
    prty_b02_din <= lmd_fill_data_e[23..16]
    prty_b03_din <= lmd_fill_data_e[31..24]
    prty_b04_din <= lmd_fill_data_e[39..32]
    prty_b05_din <= lmd_fill_data_e[47..40]
    prty_b06_din <= lmd_fill_data_e[55..48]
    prty_b07_din <= lmd_fill_data_e[63..56]
    prty_b08_din <= lmd_fill_data_e[71..64]
    prty_b09_din <= lmd_fill_data_e[79..72]
    prty_b10_din <= lmd_fill_data_e[87..80]
    prty_b11_din <= lmd_fill_data_e[95..88]
    prty_b12_din <= lmd_fill_data_e[103..96]
    prty_b13_din <= lmd_fill_data_e[111..104]
    prty_b14_din <= lmd_fill_data_e[119..112]
    prty_b15_din <= lmd_fill_data_e[127..120]
    error_inj_din1 <= cat(dcc_parity_invert, dcc_parity_invert)
    parity_e <= error_inj_dout
    bist_pmux_din0 <= mbi_wdata.replicate(2)
    dcp_parity <= bist_pmux_dout
    dcp_fill_data_e <= cat(bist_dmux0_dout, bist_dmux1_dout)
    parity <= cat(
      prty_b15_dout, prty_b14_dout, prty_b13_dout, prty_b12_dout, prty_b11_dout, prty_b10_dout,
      prty_b09_dout, prty_b08_dout, prty_b07_dout, prty_b06_dout, prty_b05_dout, prty_b04_dout,
      prty_b03_dout, prty_b02_dout, prty_b01_dout, prty_b00_dout
    )
  end
end
