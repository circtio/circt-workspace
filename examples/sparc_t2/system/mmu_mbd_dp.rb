# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: mmu_mbd_dp.v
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

# design/sys/iop/spc/mmu/rtl/mmu_mbd_dp.v:35 (fixed configuration)
class MmuMbdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmu_mbd_dp"
  end

  input :asi_mbd_scp_data, width: 32
  input :asi_compare_data, width: 8
  input :asi_mbd_sel_scp
  input :ase_mbd_mbist_data, width: 32
  output :mbd_compare

  wire :read_data, width: 32
  wire :read_data_mux_dout, width: 32
  wire :mbist_cmp_din1, width: 32

  instance :read_data_mux, MmuMbdDpMuxMacroMuxAopePorts2Stack32rWidth32
  port :asi_mbd_scp_data => [:read_data_mux, :din0]
  port :ase_mbd_mbist_data => [:read_data_mux, :din1]
  port :asi_mbd_sel_scp => [:read_data_mux, :sel0]
  port [:read_data_mux, :dout] => :read_data_mux_dout

  instance :mbist_cmp, MmuMbdDpCmpMacroWidth32
  port :read_data => [:mbist_cmp, :din0]
  port :mbist_cmp_din1 => [:mbist_cmp, :din1]
  port [:mbist_cmp, :dout] => :mbd_compare

  behavior do
    read_data <= read_data_mux_dout
    mbist_cmp_din1 <= asi_compare_data.replicate(4)
  end
end
