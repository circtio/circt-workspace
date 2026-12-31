# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cpx_rep_dp.v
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

# design/sys/iop/ccx/rtl/cpx_rep_dp.v:263 (fixed configuration)
class CpxRepDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cpx_rep_dp"
  end

  output :mac0_rep_out, width: 5
  output :mac1_rep_out, width: 5
  output :mac2_rep_out, width: 5
  output :mac3_rep_out, width: 5
  output :mac4_rep_out, width: 5
  output :mac5_rep_out, width: 5
  output :mac6_rep_out, width: 5
  output :scan_rep_out
  input :mac0_rep_in, width: 5
  input :mac1_rep_in, width: 5
  input :mac2_rep_in, width: 5
  input :mac3_rep_in, width: 5
  input :mac4_rep_in, width: 5
  input :mac5_rep_in, width: 5
  input :mac6_rep_in, width: 5
  input :scan_rep_in

  wire :mac2_rep_0, width: 5
  wire :mac3_rep_0, width: 5
  wire :mac4_rep_0, width: 5
  wire :scan_rep7_out
  wire :scan_rep5_out
  wire :scan_rep3_out
  wire :scan_rep1_out
  wire :buf_mac0_dout, width: 5
  wire :buf_mac1_dout, width: 5
  wire :buf_mac2_0_dout, width: 5
  wire :buf_mac2_1_dout, width: 5
  wire :buf_mac3_0_dout, width: 5
  wire :buf_mac3_1_dout, width: 5
  wire :buf_mac4_0_dout, width: 5
  wire :buf_mac4_1_dout, width: 5
  wire :buf_mac5_dout, width: 5
  wire :buf_mac6_dout, width: 5

  instance :buf_mac0, BuffMacroDbuff32xStack6lWidth5
  port :mac0_rep_in => [:buf_mac0, :din]
  port [:buf_mac0, :dout] => :buf_mac0_dout

  instance :buf_mac1, BuffMacroDbuff32xStack6lWidth5
  port :mac1_rep_in => [:buf_mac1, :din]
  port [:buf_mac1, :dout] => :buf_mac1_dout

  instance :buf_mac2_0, BuffMacroDbuff32xStack6lWidth5
  port :mac2_rep_in => [:buf_mac2_0, :din]
  port [:buf_mac2_0, :dout] => :buf_mac2_0_dout

  instance :buf_mac2_1, BuffMacroDbuff32xStack6lWidth5
  port :mac2_rep_0 => [:buf_mac2_1, :din]
  port [:buf_mac2_1, :dout] => :buf_mac2_1_dout

  instance :buf_mac3_0, BuffMacroDbuff32xStack6lWidth5
  port :mac3_rep_in => [:buf_mac3_0, :din]
  port [:buf_mac3_0, :dout] => :buf_mac3_0_dout

  instance :buf_mac3_1, BuffMacroDbuff32xStack6lWidth5
  port :mac3_rep_0 => [:buf_mac3_1, :din]
  port [:buf_mac3_1, :dout] => :buf_mac3_1_dout

  instance :buf_mac4_0, BuffMacroDbuff32xStack6lWidth5
  port :mac4_rep_in => [:buf_mac4_0, :din]
  port [:buf_mac4_0, :dout] => :buf_mac4_0_dout

  instance :buf_mac4_1, BuffMacroDbuff32xStack6lWidth5
  port :mac4_rep_0 => [:buf_mac4_1, :din]
  port [:buf_mac4_1, :dout] => :buf_mac4_1_dout

  instance :buf_mac5, BuffMacroDbuff32xStack6lWidth5
  port :mac5_rep_in => [:buf_mac5, :din]
  port [:buf_mac5, :dout] => :buf_mac5_dout

  instance :buf_mac6, BuffMacroDbuff32xStack6lWidth5
  port :mac6_rep_in => [:buf_mac6, :din]
  port [:buf_mac6, :dout] => :buf_mac6_dout

  instance :buf_scan7, BuffMacroDbuff32xStackNoneWidth1
  port :scan_rep_in => [:buf_scan7, :din]
  port [:buf_scan7, :dout] => :scan_rep7_out

  instance :buf_scan5, BuffMacroDbuff32xStackNoneWidth1
  port :scan_rep7_out => [:buf_scan5, :din]
  port [:buf_scan5, :dout] => :scan_rep5_out

  instance :buf_scan3, BuffMacroDbuff32xStackNoneWidth1
  port :scan_rep5_out => [:buf_scan3, :din]
  port [:buf_scan3, :dout] => :scan_rep3_out

  instance :buf_scan1, BuffMacroDbuff32xStackNoneWidth1
  port :scan_rep3_out => [:buf_scan1, :din]
  port [:buf_scan1, :dout] => :scan_rep1_out

  instance :buf_scan8, BuffMacroDbuff32xStackNoneWidth1
  port :scan_rep1_out => [:buf_scan8, :din]
  port [:buf_scan8, :dout] => :scan_rep_out

  behavior do
    mac0_rep_out <= buf_mac0_dout
    mac1_rep_out <= buf_mac1_dout
    mac2_rep_0 <= buf_mac2_0_dout
    mac2_rep_out <= buf_mac2_1_dout
    mac3_rep_0 <= buf_mac3_0_dout
    mac3_rep_out <= buf_mac3_1_dout
    mac4_rep_0 <= buf_mac4_0_dout
    mac4_rep_out <= buf_mac4_1_dout
    mac5_rep_out <= buf_mac5_dout
    mac6_rep_out <= buf_mac6_dout
  end
end
