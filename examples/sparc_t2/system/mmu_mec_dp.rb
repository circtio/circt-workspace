# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_mec_dp.v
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

# design/sys/iop/spc/mmu/rtl/mmu_mec_dp.v:35 (fixed configuration)
class MmuMecDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_mec_dp"
  end

  input :data_in, width: 41
  input :parity_in
  output :parity_out
  output :parity_err

  wire :d, width: 41
  wire :p
  wire :check_bus, width: 42
  wire :check_4
  wire :check_3
  wire :check_2
  wire :check_1
  wire :check_0
  wire :vss
  wire :vdd
  wire :check_4_pty_din, width: 8
  wire :check_3_pty_din, width: 8
  wire :check_2_pty_din, width: 8
  wire :check_1_pty_din, width: 8
  wire :check_0_pty_din, width: 8
  wire :check_pty_din, width: 8

  instance :check_4_pty, MmuMecDpPrtyMacroWidth8
  port :check_4_pty_din => [:check_4_pty, :din]
  port [:check_4_pty, :dout] => :check_4

  instance :check_3_pty, MmuMecDpPrtyMacroWidth8
  port :check_3_pty_din => [:check_3_pty, :din]
  port [:check_3_pty, :dout] => :check_3

  instance :check_2_pty, MmuMecDpPrtyMacroWidth8
  port :check_2_pty_din => [:check_2_pty, :din]
  port [:check_2_pty, :dout] => :check_2

  instance :check_1_pty, MmuMecDpPrtyMacroWidth8
  port :check_1_pty_din => [:check_1_pty, :din]
  port [:check_1_pty, :dout] => :check_1

  instance :check_0_pty, MmuMecDpPrtyMacroWidth8
  port :check_0_pty_din => [:check_0_pty, :din]
  port [:check_0_pty, :dout] => :check_0

  instance :check_pty, MmuMecDpPrtyMacroWidth8
  port :check_pty_din => [:check_pty, :din]
  port [:check_pty, :dout] => :parity_out

  behavior do
    d <= data_in
    p <= parity_in
    check_bus <= cat(p, d)
    parity_err <= parity_out
    check_4_pty_din <= check_bus[39..32]
    check_3_pty_din <= check_bus[31..24]
    check_2_pty_din <= check_bus[23..16]
    check_1_pty_din <= check_bus[15..8]
    check_0_pty_din <= check_bus[7..0]
    check_pty_din <= cat(lit(0, width: 1), check_bus[41..40], check_4, check_3, check_2, check_1, check_0)
  end
end
