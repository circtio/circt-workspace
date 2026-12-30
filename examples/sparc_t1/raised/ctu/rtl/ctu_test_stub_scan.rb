# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_test_stub_scan.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/ctu/rtl/ctu_test_stub_scan.v:27 (fixed configuration)
class CtuTestStubScan < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_test_stub_scan"
  end

  output :se
  output :so_0
  input :global_shift_enable
  input :ctu_tst_scan_disable
  input :ctu_tst_short_chain
  input :long_chain_so_0
  input :short_chain_so_0

  wire :short_chain_select

  behavior do
    se <= ((~ctu_tst_scan_disable) & global_shift_enable)
    short_chain_select <= ctu_tst_short_chain
    so_0 <= mux(short_chain_select, short_chain_so_0, long_chain_so_0)
  end
end
