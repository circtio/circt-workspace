# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: test_stub_scan.v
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

# design/sys/iop/common/rtl/test_stub_scan.v:29 (fixed configuration)
class TestStubScan < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "test_stub_scan"
  end

  output :mux_drive_disable
  output :mem_write_disable
  output :sehold
  output :se
  output :testmode_l
  output :mem_bypass
  output :so_0
  output :so_1
  output :so_2
  input :ctu_tst_pre_grst_l
  input :arst_l
  input :global_shift_enable
  input :ctu_tst_scan_disable
  input :ctu_tst_scanmode
  input :ctu_tst_macrotest
  input :ctu_tst_short_chain
  input :long_chain_so_0
  input :short_chain_so_0
  input :long_chain_so_1
  input :short_chain_so_1
  input :long_chain_so_2
  input :short_chain_so_2

  wire :pin_based_scan
  wire :short_chain_en
  wire :short_chain_select

  behavior do
    mux_drive_disable <= (((~ctu_tst_pre_grst_l) | short_chain_select) | se)
    mem_write_disable <= ((~ctu_tst_pre_grst_l) | se)
    sehold <= (ctu_tst_macrotest & (~se))
    se <= global_shift_enable
    testmode_l <= (~ctu_tst_scanmode)
    mem_bypass <= ((~ctu_tst_macrotest) & (~testmode_l))
    pin_based_scan <= ctu_tst_scan_disable
    short_chain_en <= (~(pin_based_scan & se))
    short_chain_select <= ((ctu_tst_short_chain & (~testmode_l)) & short_chain_en)
    so_0 <= mux(short_chain_select, short_chain_so_0, long_chain_so_0)
    so_1 <= mux(short_chain_select, short_chain_so_1, long_chain_so_1)
    so_2 <= mux(short_chain_select, short_chain_so_2, long_chain_so_2)
  end
end
