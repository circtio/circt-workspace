# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ccx_tstg.v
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

# design/sys/iop/ccx/rtl/ccx_tstg.v:35 (fixed configuration)
class CcxTstg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_tstg"
  end

  output :dout, width: 160
  input :din, width: 160
  input :l2clk
  input :scan_in
  output :scan_out
  input :tcu_aclk
  input :tcu_bclk
  input :tcu_scan_en
  input :tcu_pce_ov
  input :local_stop

  wire :scan_out0
  wire :scan_out1
  wire :scan_out2
  wire :scan_out3
  wire :scan_out4
  wire :scan_out5
  wire :scan_out6
  wire :scan_out7
  wire :scan_out8
  wire :i0_data_out, width: 16
  wire :i0_data_in, width: 16
  wire :i1_data_out, width: 16
  wire :i1_data_in, width: 16
  wire :i2_data_out, width: 16
  wire :i2_data_in, width: 16
  wire :i3_data_out, width: 16
  wire :i3_data_in, width: 16
  wire :i4_data_out, width: 16
  wire :i4_data_in, width: 16
  wire :i5_data_out, width: 16
  wire :i5_data_in, width: 16
  wire :i6_data_out, width: 16
  wire :i6_data_in, width: 16
  wire :i7_data_out, width: 16
  wire :i7_data_in, width: 16
  wire :i8_data_out, width: 16
  wire :i8_data_in, width: 16
  wire :i9_data_out, width: 16
  wire :i9_data_in, width: 16

  instance :i0, N2FlopBankCust
  port :l2clk => [:i0, :l2clk]
  port :scan_in => [:i0, :scan_in]
  port [:i0, :scan_out] => :scan_out0
  port :tcu_aclk => [:i0, :tcu_aclk]
  port :tcu_bclk => [:i0, :tcu_bclk]
  port :tcu_scan_en => [:i0, :tcu_scan_en]
  port :tcu_pce_ov => [:i0, :tcu_pce_ov]
  port :local_stop => [:i0, :local_stop]
  port [:i0, :data_out] => :i0_data_out
  port :i0_data_in => [:i0, :data_in]

  instance :i1, N2FlopBankCust
  port :l2clk => [:i1, :l2clk]
  port :scan_out0 => [:i1, :scan_in]
  port [:i1, :scan_out] => :scan_out1
  port :tcu_aclk => [:i1, :tcu_aclk]
  port :tcu_bclk => [:i1, :tcu_bclk]
  port :tcu_scan_en => [:i1, :tcu_scan_en]
  port :tcu_pce_ov => [:i1, :tcu_pce_ov]
  port :local_stop => [:i1, :local_stop]
  port [:i1, :data_out] => :i1_data_out
  port :i1_data_in => [:i1, :data_in]

  instance :i2, N2FlopBankCust
  port :l2clk => [:i2, :l2clk]
  port :scan_out1 => [:i2, :scan_in]
  port [:i2, :scan_out] => :scan_out2
  port :tcu_aclk => [:i2, :tcu_aclk]
  port :tcu_bclk => [:i2, :tcu_bclk]
  port :tcu_scan_en => [:i2, :tcu_scan_en]
  port :tcu_pce_ov => [:i2, :tcu_pce_ov]
  port :local_stop => [:i2, :local_stop]
  port [:i2, :data_out] => :i2_data_out
  port :i2_data_in => [:i2, :data_in]

  instance :i3, N2FlopBankCust
  port :l2clk => [:i3, :l2clk]
  port :scan_out2 => [:i3, :scan_in]
  port [:i3, :scan_out] => :scan_out3
  port :tcu_aclk => [:i3, :tcu_aclk]
  port :tcu_bclk => [:i3, :tcu_bclk]
  port :tcu_scan_en => [:i3, :tcu_scan_en]
  port :tcu_pce_ov => [:i3, :tcu_pce_ov]
  port :local_stop => [:i3, :local_stop]
  port [:i3, :data_out] => :i3_data_out
  port :i3_data_in => [:i3, :data_in]

  instance :i4, N2FlopBankCust
  port :l2clk => [:i4, :l2clk]
  port :scan_out3 => [:i4, :scan_in]
  port [:i4, :scan_out] => :scan_out4
  port :tcu_aclk => [:i4, :tcu_aclk]
  port :tcu_bclk => [:i4, :tcu_bclk]
  port :tcu_scan_en => [:i4, :tcu_scan_en]
  port :tcu_pce_ov => [:i4, :tcu_pce_ov]
  port :local_stop => [:i4, :local_stop]
  port [:i4, :data_out] => :i4_data_out
  port :i4_data_in => [:i4, :data_in]

  instance :i5, N2FlopBankCust
  port :l2clk => [:i5, :l2clk]
  port :scan_out4 => [:i5, :scan_in]
  port [:i5, :scan_out] => :scan_out5
  port :tcu_aclk => [:i5, :tcu_aclk]
  port :tcu_bclk => [:i5, :tcu_bclk]
  port :tcu_scan_en => [:i5, :tcu_scan_en]
  port :tcu_pce_ov => [:i5, :tcu_pce_ov]
  port :local_stop => [:i5, :local_stop]
  port [:i5, :data_out] => :i5_data_out
  port :i5_data_in => [:i5, :data_in]

  instance :i6, N2FlopBankCust
  port :l2clk => [:i6, :l2clk]
  port :scan_out5 => [:i6, :scan_in]
  port [:i6, :scan_out] => :scan_out6
  port :tcu_aclk => [:i6, :tcu_aclk]
  port :tcu_bclk => [:i6, :tcu_bclk]
  port :tcu_scan_en => [:i6, :tcu_scan_en]
  port :tcu_pce_ov => [:i6, :tcu_pce_ov]
  port :local_stop => [:i6, :local_stop]
  port [:i6, :data_out] => :i6_data_out
  port :i6_data_in => [:i6, :data_in]

  instance :i7, N2FlopBankCust
  port :l2clk => [:i7, :l2clk]
  port :scan_out6 => [:i7, :scan_in]
  port [:i7, :scan_out] => :scan_out7
  port :tcu_aclk => [:i7, :tcu_aclk]
  port :tcu_bclk => [:i7, :tcu_bclk]
  port :tcu_scan_en => [:i7, :tcu_scan_en]
  port :tcu_pce_ov => [:i7, :tcu_pce_ov]
  port :local_stop => [:i7, :local_stop]
  port [:i7, :data_out] => :i7_data_out
  port :i7_data_in => [:i7, :data_in]

  instance :i8, N2FlopBankCust
  port :l2clk => [:i8, :l2clk]
  port :scan_out7 => [:i8, :scan_in]
  port [:i8, :scan_out] => :scan_out8
  port :tcu_aclk => [:i8, :tcu_aclk]
  port :tcu_bclk => [:i8, :tcu_bclk]
  port :tcu_scan_en => [:i8, :tcu_scan_en]
  port :tcu_pce_ov => [:i8, :tcu_pce_ov]
  port :local_stop => [:i8, :local_stop]
  port [:i8, :data_out] => :i8_data_out
  port :i8_data_in => [:i8, :data_in]

  instance :i9, N2FlopBankCust
  port :l2clk => [:i9, :l2clk]
  port :scan_out8 => [:i9, :scan_in]
  port [:i9, :scan_out] => :scan_out
  port :tcu_aclk => [:i9, :tcu_aclk]
  port :tcu_bclk => [:i9, :tcu_bclk]
  port :tcu_scan_en => [:i9, :tcu_scan_en]
  port :tcu_pce_ov => [:i9, :tcu_pce_ov]
  port :local_stop => [:i9, :local_stop]
  port [:i9, :data_out] => :i9_data_out
  port :i9_data_in => [:i9, :data_in]

  behavior do
    i0_data_in <= din[15..0]
    i1_data_in <= din[31..16]
    i2_data_in <= din[47..32]
    i3_data_in <= din[63..48]
    i4_data_in <= din[79..64]
    i5_data_in <= din[95..80]
    i6_data_in <= din[111..96]
    i7_data_in <= din[127..112]
    i8_data_in <= din[143..128]
    i9_data_in <= din[159..144]
    dout <= cat(
      i9_data_out, i8_data_out, i7_data_out, i6_data_out, i5_data_out, i4_data_out, i3_data_out,
      i2_data_out, i1_data_out, i0_data_out
    )
  end
end
