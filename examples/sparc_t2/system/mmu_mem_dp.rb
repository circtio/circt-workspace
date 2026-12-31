# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_mem_dp.v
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

# design/sys/iop/spc/mmu/rtl/mmu_mem_dp.v:35 (fixed configuration)
class MmuMemDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_mem_dp"
  end

  input :asi_error_inject
  input :asi_error_mask
  input :asi_mbist_ecc
  input :asi_mbist_run
  input :parity_in
  output :parity_out

  wire :mbist_run_
  wire :pre_error_inject_
  wire :pre_error_inject
  wire :error_inject
  wire :error_inject_
  wire :parity_in_
  wire :parity_mux_0
  wire :parity_mux_1
  wire :parity_mux_2
  wire :vss
  wire :vdd
  wire :pre_error_inject_b_nand_din0
  wire :error_inject_and_din1
  wire :error_inject_b_and_din1

  instance :mbist_run_b_inv, MmuMemDpInvMacroWidth1
  port :asi_mbist_run => [:mbist_run_b_inv, :din]
  port [:mbist_run_b_inv, :dout] => :mbist_run_

  instance :pre_error_inject_b_nand, MmuMemDpNandMacroPorts2Width1
  port :pre_error_inject_b_nand_din0 => [:pre_error_inject_b_nand, :din0]
  port :asi_error_mask => [:pre_error_inject_b_nand, :din1]
  port [:pre_error_inject_b_nand, :dout] => :pre_error_inject_

  instance :pre_error_inject_inv, MmuMemDpInvMacroWidth1
  port :pre_error_inject_ => [:pre_error_inject_inv, :din]
  port [:pre_error_inject_inv, :dout] => :pre_error_inject

  instance :error_inject_and, MmuMemDpAndMacroWidth1
  port :pre_error_inject => [:error_inject_and, :din0]
  port :error_inject_and_din1 => [:error_inject_and, :din1]
  port [:error_inject_and, :dout] => :error_inject

  instance :error_inject_b_and, MmuMemDpAndMacroWidth1
  port :pre_error_inject_ => [:error_inject_b_and, :din0]
  port :error_inject_b_and_din1 => [:error_inject_b_and, :din1]
  port [:error_inject_b_and, :dout] => :error_inject_

  instance :parity_in_b_inv, MmuMemDpInvMacroWidth1
  port :parity_in => [:parity_in_b_inv, :din]
  port [:parity_in_b_inv, :dout] => :parity_in_

  instance :parity_mux_0_nand, MmuMemDpNandMacroPorts2Width1
  port :asi_mbist_ecc => [:parity_mux_0_nand, :din0]
  port :asi_mbist_run => [:parity_mux_0_nand, :din1]
  port [:parity_mux_0_nand, :dout] => :parity_mux_0

  instance :parity_mux_1_nand, MmuMemDpNandMacroPorts2Width1
  port :parity_in => [:parity_mux_1_nand, :din0]
  port :error_inject_ => [:parity_mux_1_nand, :din1]
  port [:parity_mux_1_nand, :dout] => :parity_mux_1

  instance :parity_mux_2_nand, MmuMemDpNandMacroPorts2Width1
  port :parity_in_ => [:parity_mux_2_nand, :din0]
  port :error_inject => [:parity_mux_2_nand, :din1]
  port [:parity_mux_2_nand, :dout] => :parity_mux_2

  instance :parity_mux_nand, MmuMemDpNandMacroPorts3Width1
  port :parity_mux_0 => [:parity_mux_nand, :din0]
  port :parity_mux_1 => [:parity_mux_nand, :din1]
  port :parity_mux_2 => [:parity_mux_nand, :din2]
  port [:parity_mux_nand, :dout] => :parity_out

  behavior do
    pre_error_inject_b_nand_din0 <= asi_error_inject.replicate(1)
    error_inject_and_din1 <= mbist_run_.replicate(1)
    error_inject_b_and_din1 <= mbist_run_.replicate(1)
  end
end
