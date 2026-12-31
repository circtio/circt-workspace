# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_eem_dp.v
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

# design/sys/iop/spc/mmu/rtl/mmu_eem_dp.v:35 (fixed configuration)
class MmuEemDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_eem_dp"
  end

  input :asi_error_inject
  input :asi_error_mask, width: 8
  input :asi_mbist_ecc_in, width: 8
  input :asi_mbist_run
  input :ecc_in, width: 8
  output :ecc_out, width: 8

  wire :mbist_run_
  wire :pre_error_inject_, width: 8
  wire :pre_error_inject, width: 8
  wire :error_inject, width: 8
  wire :error_inject_, width: 8
  wire :ecc_in_, width: 8
  wire :ecc_mux_0, width: 8
  wire :ecc_mux_1, width: 8
  wire :ecc_mux_2, width: 8
  wire :vss
  wire :vdd
  wire :pre_error_inject_b_and_din0, width: 8
  wire :pre_error_inject_b_and_dout, width: 8
  wire :pre_error_inject_inv_dout, width: 8
  wire :error_inject_and_din1, width: 8
  wire :error_inject_and_dout, width: 8
  wire :error_inject_b_and_din1, width: 8
  wire :error_inject_b_and_dout, width: 8
  wire :ecc_in_b_inv_dout, width: 8
  wire :ecc_mux_0_nand_dout, width: 8
  wire :ecc_mux_1_nand_dout, width: 8
  wire :ecc_mux_2_nand_din1, width: 8
  wire :ecc_mux_2_nand_dout, width: 8
  wire :ecc_mux_nand_dout, width: 8

  instance :mbist_run_b_inv, MmuEemDpInvMacroStack8rWidth1
  port :asi_mbist_run => [:mbist_run_b_inv, :din]
  port [:mbist_run_b_inv, :dout] => :mbist_run_

  instance :pre_error_inject_b_and, MmuEemDpNandMacroPorts2Stack8rWidth8
  port :pre_error_inject_b_and_din0 => [:pre_error_inject_b_and, :din0]
  port :asi_error_mask => [:pre_error_inject_b_and, :din1]
  port [:pre_error_inject_b_and, :dout] => :pre_error_inject_b_and_dout

  instance :pre_error_inject_inv, MmuEemDpInvMacroStack8rWidth8
  port :pre_error_inject_ => [:pre_error_inject_inv, :din]
  port [:pre_error_inject_inv, :dout] => :pre_error_inject_inv_dout

  instance :error_inject_and, MmuEemDpAndMacroStack8rWidth8
  port :pre_error_inject => [:error_inject_and, :din0]
  port :error_inject_and_din1 => [:error_inject_and, :din1]
  port [:error_inject_and, :dout] => :error_inject_and_dout

  instance :error_inject_b_and, MmuEemDpAndMacroStack8rWidth8
  port :pre_error_inject_ => [:error_inject_b_and, :din0]
  port :error_inject_b_and_din1 => [:error_inject_b_and, :din1]
  port [:error_inject_b_and, :dout] => :error_inject_b_and_dout

  instance :ecc_in_b_inv, MmuEemDpInvMacroStack8rWidth8
  port :ecc_in => [:ecc_in_b_inv, :din]
  port [:ecc_in_b_inv, :dout] => :ecc_in_b_inv_dout

  instance :ecc_mux_0_nand, MmuEemDpNandMacroPorts2Stack8rWidth8
  port :ecc_in => [:ecc_mux_0_nand, :din0]
  port :error_inject_ => [:ecc_mux_0_nand, :din1]
  port [:ecc_mux_0_nand, :dout] => :ecc_mux_0_nand_dout

  instance :ecc_mux_1_nand, MmuEemDpNandMacroPorts2Stack8rWidth8
  port :ecc_in_ => [:ecc_mux_1_nand, :din0]
  port :error_inject => [:ecc_mux_1_nand, :din1]
  port [:ecc_mux_1_nand, :dout] => :ecc_mux_1_nand_dout

  instance :ecc_mux_2_nand, MmuEemDpNandMacroPorts2Stack8rWidth8
  port :asi_mbist_ecc_in => [:ecc_mux_2_nand, :din0]
  port :ecc_mux_2_nand_din1 => [:ecc_mux_2_nand, :din1]
  port [:ecc_mux_2_nand, :dout] => :ecc_mux_2_nand_dout

  instance :ecc_mux_nand, MmuEemDpNandMacroPorts3Stack8rWidth8
  port :ecc_mux_0 => [:ecc_mux_nand, :din0]
  port :ecc_mux_1 => [:ecc_mux_nand, :din1]
  port :ecc_mux_2 => [:ecc_mux_nand, :din2]
  port [:ecc_mux_nand, :dout] => :ecc_mux_nand_dout

  behavior do
    pre_error_inject_b_and_din0 <= asi_error_inject.replicate(8)
    pre_error_inject_ <= pre_error_inject_b_and_dout
    pre_error_inject <= pre_error_inject_inv_dout
    error_inject_and_din1 <= mbist_run_.replicate(8)
    error_inject <= error_inject_and_dout
    error_inject_b_and_din1 <= mbist_run_.replicate(8)
    error_inject_ <= error_inject_b_and_dout
    ecc_in_ <= ecc_in_b_inv_dout
    ecc_mux_0 <= ecc_mux_0_nand_dout
    ecc_mux_1 <= ecc_mux_1_nand_dout
    ecc_mux_2_nand_din1 <= asi_mbist_run.replicate(8)
    ecc_mux_2 <= ecc_mux_2_nand_dout
    ecc_out <= ecc_mux_nand_dout
  end
end
